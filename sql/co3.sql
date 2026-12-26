SELECT
    pz.id AS zone_id,
    pz.name AS name,
    COUNT(ps.id) AS totalspace,
    COUNT(*) FILTER (WHERE ps.occupied = FALSE) AS freespaces
FROM parking_zones AS pz
LEFT JOIN parking_slots AS ps
    ON pz.id = ps.zone_id
GROUP BY pz.id, pz.name
ORDER BY pz.id;