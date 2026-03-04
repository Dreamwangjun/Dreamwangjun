SELECT
        "rowNo  ,  "  凭证行项目
        matdoc~aufnr  ,  "工单
        matdoc~mblnr  ,  "  物料凭证
        matdoc~zeile  ,  "  凭证行项目
        matdoc~matnr  ,  "  物料
        makt~maktx  ,  "  物料描述
        matdoc~menge AS qty  ,  "  数量
        matdoc~meins AS unitcode  ,  "  基本单位
        t006a~mseht AS unitname  ,  "  单位名称
        matdoc~charg  ,  "  批次
        matdoc~bwart  ,  "  移动类型
        matdoc~lgort  ,  "  地点
        t001l~lgobe  ,  "  存储地点描述
        matdoc~budat  ,  "  过账日期
        matdoc~sobkz  ,  "  特殊库存标识
        matdoc~kunnr_sid  ,  "  客户
        matdoc~sgtxt  ,  "  文本
        matdoc~mjahr  ,  "  物料凭证的年份
        matdoc~usnam  ,  "  用户名
        user_addrp~name_last  ,  "  完整名称
        matdoc~zzmesid  ,  "  MESID
        zppt008a~zperq  ,  "  投料日期
        zppt008a~zpesj  ,  "  投料时间
        matdoc~lifnr  ,  "  供应商
        qals~pastrterm  ,  "  检验开始日期
        qals~pastrzeit  ,  "  检验开始时间
        qals~paendterm  ,  "  检验完成日期
        qals~paendzeit  ,  "  检验完成时间
        qave~vdatum  AS zzqdate    "  检验日期
        FROM matdoc
        INNER JOIN makt ON matdoc~matnr = makt~matnr AND makt~spras = '1'
        INNER JOIN t006a ON matdoc~meins = t006a~msehi AND t006a~spras = '1'
        INNER JOIN user_addrp ON matdoc~usnam = user_addrp~bname
        INNER JOIN qals ON matdoc~matnr = qals~matnr AND matdoc~werks = qals~werk AND matdoc~charg_sid = qals~charg
        INNER JOIN qave ON qals~prueflos = qave~prueflos
        INNER JOIN t001l ON matdoc~werks = t001l~werks AND matdoc~lgort = t001l~lgort
        LEFT JOIN zppt008a ON matdoc~zzmesid = zppt008a~msgid AND matdoc~aufnr = zppt008a~aufnr
  where 
      matdoc~aufnr = '001000211052'
  AND 
      matdoc~matnr = '000000001000008676'  
  AND 
      matdoc~mblnr = '4901061840'    
  AND 
      matdoc~bwart IN ( '261', '262','Z09','Z10','Z05','Z06','531','532','Z61','Z62' )   
 // 根据检验单日期取最新的检验单       
  AND 
     qave~vdatum = ( SELECT MAX( qave2~vdatum )
      FROM qals AS qals2
      INNER JOIN qave AS qave2
        ON qals2~prueflos = qave2~prueflos
     WHERE qals2~matnr = matdoc~matnr
       AND qals2~werk  = matdoc~werks
       AND qals2~charg = matdoc~charg_sid )    