SELECT
  coas~aufnr,
  coas~ktext,
  coas~zzaufex
FROM coas AS coas
WHERE EXISTS (
  SELECT 1
    FROM vbap
    WHERE vbap~vkorg_ana LIKE '3%'
      AND vbap~vkorg_ana NOT LIKE '39%'
      AND vbap~zzweight <> ''

      AND (
            "—— 不带 '-' → 按 AUFNR 匹配
            ( vbap~zzweight NOT LIKE '%-%'
              AND coas~aufnr =
                  lpad( vbap~zzweight, 12, '0' ) )

         OR "—— 带 '-' → 按 ZZAUFEX 匹配
            ( vbap~zzweight LIKE '%-%'
              AND coas~zzaufex = vbap~zzweight )
          )
).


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



