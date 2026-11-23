UPDATE `bs_spr-spis-values`
SET active = 1
WHERE id_spis = 6 AND value IN ('ФІНАЛ 1 Коло', 'ФІНАЛ 2 Коло');

INSERT INTO `bs_spr-spis-values` (id_spis, value, active)
SELECT 6, names.value, 1
FROM (SELECT 'ФІНАЛ 1 Коло' AS value UNION ALL SELECT 'ФІНАЛ 2 Коло') AS names
WHERE NOT EXISTS (
    SELECT 1 FROM `bs_spr-spis-values` AS existing
    WHERE existing.id_spis = 6 AND existing.value = names.value
);
