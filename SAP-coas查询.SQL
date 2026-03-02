SELECT
  vbap~vbeln,
  vbap~posnr,
  vbap~zzweight,

  CASE
    WHEN coas~aufnr IS NULL THEN '未匹配'
    ELSE '已匹配'
  END AS match_status

FROM vbap AS vbap
LEFT JOIN coas AS coas
  ON (
        ( vbap~zzweight NOT LIKE '%-%'
          AND coas~aufnr =
              lpad( vbap~zzweight, 12, '0' ) )

     OR ( vbap~zzweight LIKE '%-%'
          AND coas~zzaufex = vbap~zzweight )
     )

WHERE vbap~vkorg_ana LIKE '3%'
  AND vbap~vkorg_ana NOT LIKE '39%'
  AND vbap~zzweight <> ''.


SELECT 
COAS~aufnr,
COAS~ktext,
COAS~zzaufex
FROM 
COAS AS COAS
WHERE 
COAS~AUFNR in ( SELECT
LPAD( VBAP~ZZWEIGHT, 12, '0' )
FROM 
VBAP
WHERE 
VBAP~vkorg_ana LIKE '3%'
AND
VBAP~vkorg_ana NOT LIKE '39%'
AND 
VBAP~zzweight <> '' ).



