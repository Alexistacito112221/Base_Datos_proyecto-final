USE barberia_el_puerto;

-- R1: Citas atendidas en los últimos 7 días: cliente, barbero, servicio y precio cobrado.
SELECT
    c.id_cita,
    cl.nombre AS cliente,
    b.nombre AS barbero,
    s.nombre AS servicio,
    cs.precio_cobrado
FROM Citas AS c
INNER JOIN Clientes AS cl ON cl.id_cliente = c.id_cliente
INNER JOIN Barberos AS b ON b.id_barbero = c.id_barbero
INNER JOIN CitaServicio AS cs ON cs.id_cita = c.id_cita
INNER JOIN Servicios AS s ON s.id_servicio = cs.id_servicio
WHERE c.estado = 'atendida'
  AND c.fecha_hora >= NOW() - INTERVAL 7 DAY
  AND c.fecha_hora < CURDATE() + INTERVAL 1 DAY
ORDER BY c.fecha_hora DESC, c.id_cita;

-- R2: Todos los clientes con la fecha de su última cita atendida; los que nunca han venido muestran “Sin visitas”.
SELECT
    cl.id_cliente,
    cl.nombre AS cliente,
    COALESCE(DATE_FORMAT(MAX(c.fecha_hora), '%Y-%m-%d'), 'Sin visitas') AS ultima_cita_atendida
FROM Clientes AS cl
LEFT JOIN Citas AS c
    ON c.id_cliente = cl.id_cliente
   AND c.estado = 'atendida'
GROUP BY cl.id_cliente, cl.nombre
ORDER BY cl.nombre;

-- R3: Clientes que cumplen años este mes: edad que cumplen y días que faltan (o “Ya pasó”).
SELECT
    cl.id_cliente,
    cl.nombre AS cliente,
    YEAR(CURDATE()) - YEAR(cl.fecha_nacimiento) AS edad_que_cumple,
    CASE
        WHEN DATE_ADD(
            DATE_FORMAT(CURDATE(), '%Y-%m-01'),
            INTERVAL (LEAST(DAY(cl.fecha_nacimiento), DAY(LAST_DAY(CURDATE()))) - 1) DAY
        ) < CURDATE() THEN 'Ya pasó'
        WHEN DATE_ADD(
            DATE_FORMAT(CURDATE(), '%Y-%m-01'),
            INTERVAL (LEAST(DAY(cl.fecha_nacimiento), DAY(LAST_DAY(CURDATE()))) - 1) DAY
        ) = CURDATE() THEN 'Hoy'
        ELSE CONCAT(
            DATEDIFF(
                DATE_ADD(
                    DATE_FORMAT(CURDATE(), '%Y-%m-01'),
                    INTERVAL (LEAST(DAY(cl.fecha_nacimiento), DAY(LAST_DAY(CURDATE()))) - 1) DAY
                ),
                CURDATE()
            ),
            ' días'
        )
    END AS tiempo_para_cumpleanos
FROM Clientes AS cl
WHERE cl.fecha_nacimiento IS NOT NULL
  AND MONTH(cl.fecha_nacimiento) = MONTH(CURDATE())
ORDER BY DAY(cl.fecha_nacimiento), cl.nombre;

-- R4: Barberos con más de 10 citas atendidas en los últimos 2 meses: ingreso por servicios y comisión ganada.
SELECT
    b.id_barbero,
    b.nombre AS barbero,
    COUNT(DISTINCT c.id_cita) AS citas_atendidas,
    SUM(cs.precio_cobrado) AS ingreso_por_servicios,
    ROUND(SUM(cs.precio_cobrado) * b.porcentaje_comision / 100, 2) AS comision_ganada
FROM Barberos AS b
INNER JOIN Citas AS c ON c.id_barbero = b.id_barbero
INNER JOIN CitaServicio AS cs ON cs.id_cita = c.id_cita
WHERE c.estado = 'atendida'
  AND c.fecha_hora >= CURDATE() - INTERVAL 2 MONTH
  AND c.fecha_hora < CURDATE() + INTERVAL 1 DAY
GROUP BY b.id_barbero, b.nombre, b.porcentaje_comision
HAVING COUNT(DISTINCT c.id_cita) > 10
ORDER BY citas_atendidas DESC;

-- R5: Clientes por frecuencia en los últimos 6 meses: Sin visitas (0), Ocasional (1–2), Frecuente (3–5), Leal (6+).
SELECT
    cl.id_cliente,
    cl.nombre AS cliente,
    COUNT(DISTINCT c.id_cita) AS visitas_ultimos_6_meses,
    CASE
        WHEN COUNT(DISTINCT c.id_cita) = 0 THEN 'Sin visitas'
        WHEN COUNT(DISTINCT c.id_cita) <= 2 THEN 'Ocasional'
        WHEN COUNT(DISTINCT c.id_cita) <= 5 THEN 'Frecuente'
        ELSE 'Leal'
    END AS frecuencia
FROM Clientes AS cl
LEFT JOIN Citas AS c
    ON c.id_cliente = cl.id_cliente
   AND c.estado = 'atendida'
   AND c.fecha_hora >= CURDATE() - INTERVAL 6 MONTH
   AND c.fecha_hora < CURDATE() + INTERVAL 1 DAY
GROUP BY cl.id_cliente, cl.nombre
ORDER BY visitas_ultimos_6_meses DESC, cl.nombre;

-- R6: Veces que se realizó cada servicio en el mes en curso, mostrando 0 para los que no se realizaron.
SELECT
    s.id_servicio,
    s.nombre AS servicio,
    COUNT(c.id_cita) AS veces_realizado
FROM Servicios AS s
LEFT JOIN CitaServicio AS cs ON cs.id_servicio = s.id_servicio
LEFT JOIN Citas AS c
    ON c.id_cita = cs.id_cita
   AND c.estado = 'atendida'
   AND c.fecha_hora >= DATE_FORMAT(CURDATE(), '%Y-%m-01')
   AND c.fecha_hora < DATE_FORMAT(CURDATE() + INTERVAL 1 MONTH, '%Y-%m-01')
GROUP BY s.id_servicio, s.nombre
ORDER BY veces_realizado, s.nombre;

-- R7: Citas cuyo total supera el promedio de las citas del mismo barbero (subconsulta correlacionada).
WITH TotalesCita AS (
    SELECT
        c.id_cita,
        c.id_barbero,
        c.fecha_hora,
        COALESCE((
            SELECT SUM(cs.precio_cobrado)
            FROM CitaServicio AS cs
            WHERE cs.id_cita = c.id_cita
        ), 0) +
        COALESCE((
            SELECT SUM(vp.cantidad * vp.precio_cobrado)
            FROM VentaProducto AS vp
            WHERE vp.id_cita = c.id_cita
        ), 0) AS total_cita
    FROM Citas AS c
    WHERE c.estado = 'atendida'
)
SELECT
    t.id_cita,
    b.nombre AS barbero,
    t.fecha_hora,
    t.total_cita
FROM TotalesCita AS t
INNER JOIN Barberos AS b ON b.id_barbero = t.id_barbero
WHERE t.total_cita > (
    SELECT AVG(t2.total_cita)
    FROM TotalesCita AS t2
    WHERE t2.id_barbero = t.id_barbero
)
ORDER BY b.nombre, t.total_cita DESC;

-- R8: Por barbero: porcentaje de citas “no asistió” sobre su total y minutos trabajados (suma de duraciones).
WITH Asistencia AS (
    SELECT
        b.id_barbero,
        COUNT(c.id_cita) AS total_citas,
        SUM(CASE WHEN c.estado = 'no asistió' THEN 1 ELSE 0 END) AS no_asistio
    FROM Barberos AS b
    LEFT JOIN Citas AS c ON c.id_barbero = b.id_barbero
    GROUP BY b.id_barbero
),
Minutos AS (
    SELECT
        b.id_barbero,
        COALESCE(SUM(s.duracion_minutos), 0) AS minutos_trabajados
    FROM Barberos AS b
    LEFT JOIN Citas AS c
        ON c.id_barbero = b.id_barbero
       AND c.estado = 'atendida'
    LEFT JOIN CitaServicio AS cs ON cs.id_cita = c.id_cita
    LEFT JOIN Servicios AS s ON s.id_servicio = cs.id_servicio
    GROUP BY b.id_barbero
)
SELECT
    b.id_barbero,
    b.nombre AS barbero,
    CASE
        WHEN a.total_citas = 0 THEN 0
        ELSE ROUND(a.no_asistio * 100.0 / a.total_citas, 2)
    END AS porcentaje_no_asistio,
    m.minutos_trabajados
FROM Barberos AS b
INNER JOIN Asistencia AS a ON a.id_barbero = b.id_barbero
INNER JOIN Minutos AS m ON m.id_barbero = b.id_barbero
ORDER BY b.nombre;
