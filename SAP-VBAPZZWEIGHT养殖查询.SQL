SELECT
VBAP~vbeln,
VBAP~posnr,
vbap~vkorg_ana,
vbap~kunnr_ana,
VBAP~ZZWEIGHT,
LPAD( VBAP~ZZWEIGHT, 12, '0' ) as ZZWEIGHTB
FROM 
VBAP
WHERE 
VBAP~vkorg_ana LIKE '3%'
AND
VBAP~vkorg_ana NOT LIKE '39%'
AND 
VBAP~zzweight <> ''