import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardCharter.Effective20160328H19cec621

open Lean4Terms.Agreements

-- 宗旨 · 规范单用途预付卡业务和服务
def paragraph_18 : Clause :=
  clause 18 "1.1" "fbbb62a7551d7862" [] (reason := "规范单用途预付卡业务和服务")

-- 发行 · 平台对应的效果为发行实体或虚拟预付凭证限特许体系商品服务
def paragraph_82 : Clause :=
  clause 82 "1.2" "07a8d97e663c2380" [
    express .provider .effect .user [.«发行实体或虚拟预付凭证限特许体系商品服务»]]

-- 限制 · 平台对应的效果为无记名、无透支和卡外结算功能
def paragraph_267 : Clause :=
  clause 267 "1.3" "898039033cd3a5ae" [
    express .provider .effect .user [.«无记名», .«无透支和卡外结算功能»],
    express .user .ban .provider [.«直接或变相取现»]]

-- 定义 · 以下逐项识别持卡和购卡主体
def paragraph_324 : Clause :=
  clause 324 "2.1" "4e409413ab04561c" [] (reason := "以下逐项识别持卡和购卡主体")

-- 购买人 · 单位或个人用货币购卡时，用户对应的效果为属购买人
def paragraph_346 : Clause :=
  clause 346 "2.1@346" "8c87b1406c4cd540" [
    express .user .effect .provider [.«属购买人»] { required := [.«单位或个人用货币购卡»] }] (sources := [324])

-- 激活人 · 持卡并以密码开启兑付时，用户对应的效果为属激活人
def paragraph_370 : Clause :=
  clause 370 "2.1@370" "a3f5c2f4875f2a59" [
    express .user .effect .provider [.«属激活人»] { required := [.«持卡并以密码开启兑付»] }] (sources := [324])

-- 持卡人 · 实际用已激活卡购买商品服务时，用户对应的效果为属持卡人
def paragraph_404 : Clause :=
  clause 404 "2.1@404" "8244d6010f40645d" [
    express .user .effect .provider [.«属持卡人»] { required := [.«实际用已激活卡购买商品服务»] }] (sources := [324])

-- 激活 · 以激活密码实际启动兑付时，用户对应的效果为完成激活
def paragraph_441 : Clause :=
  clause 441 "2.1@441" "02f7e10552a20c77" [
    express .user .effect .provider [.«完成激活»] { required := [.«以激活密码实际启动兑付»] }] (sources := [324])

-- 店铺 · 平台对应的效果为天猫供应链指指定电商零售店铺
def paragraph_475 : Clause :=
  clause 475 "2.1@475" "d323ef1328894c4f" [
    express .provider .effect .user [.«天猫供应链指指定电商零售店铺»]] (sources := [324])

-- 关联 · 已填信息且同意协议且完成注册时，用户对应的效果为注册取得淘宝账号
def paragraph_517 : Clause :=
  clause 517 "2.1@517" "792ae82c9187d70b" [
    express .user .effect .provider [.«注册取得淘宝账号»] { required := [.«已填信息», .«同意协议», .«完成注册»] },
    express .user .permission .provider [.«关联淘宝账户购买特许体系商品服务»]
      { required := [.«已激活»] }] (sources := [324])
    (needs := ["淘宝账号@T"])

-- 主体 · 用户对应的效果为购买激活持卡角色可以相同或不同
def paragraph_627 : Clause :=
  clause 627 "2.2" "3691861c09d4b792" [
    express .user .effect .provider [.«购买激活持卡角色可以相同或不同»]]

-- 归属 · 卡已售出时，用户对应的效果为卡附权益仅归购买人
def paragraph_664 : Clause :=
  clause 664 "2.3" "03a36e2b7aa255cd" [
    express .user .effect .provider [.«卡附权益仅归购买人»] { required := [.«卡已售出»] }]

-- 授权 · 卡已售出且三类人为不同主体时，用户对应的效果为激活人与持卡人使用视为合法授权
def paragraph_710 : Clause :=
  clause 710 "2.4" "87fbebc4930bc475" [
    express .user .effect .provider [.«激活人与持卡人使用视为合法授权»] { required := [.«卡已售出», .«三类人为不同主体»] }]

-- 责任 · 属购买人或合法授权激活人或合法授权持卡人时，平台承担的责任为对用卡承担法律和章程责任
def paragraph_776 : Clause :=
  clause 776 "2.5" "e2df98a85ffc884c" [
    express .provider .liability .user [.«对用卡承担法律和章程责任»]
      { alternatives := [.«属购买人», .«合法授权激活人», .«合法授权持卡人»] }]

-- 申请 · 同意章程且完全民事行为能力时，用户可依流程申请购卡
def paragraph_840 : Clause :=
  clause 840 "3.1" "c7fc86fdbc2a8064" [
    express .user .permission .provider [.«依流程申请购卡»] { required := [.«同意章程», .«完全民事行为能力»] }]

-- 面值 · 平台对应的效果为单卡面值最高千元
def paragraph_885 : Clause :=
  clause 885 "3.2" "ad88670eed700cdc" [
    express .provider .effect .user [.«单卡面值最高千元»]]

-- 查验 · 与购卡协议查验权对照
def paragraph_923 : Clause :=
  clause 923 "3.3" "d2bfe63b120ab92f" [
    express .userOrThird .duty .provider [.«先出示有效身份证件»]
      { required := [.«一次购卡至少一万元»] } (reading := .thresholdInclusive),
    express .userOrThird .duty .provider [.«先出示有效身份证件»]
      { required := [.«一次购卡超一万元»] } (reading := .thresholdStrict),
    express .provider .effect .user [.«留存姓名或单位名证件号联系方式等»] { required := [.«达到查验标准»] },
    express .provider .power .user [.«拒绝购卡»] { required := [.«达到查验标准», .«无法出示所需资料»] }]

-- 支付 · 用户应遵守支付要求
def paragraph_1035 : Clause :=
  clause 1035 "3.4" "0ec99b6b177fd7c0" [
    express .user .duty .provider [.«遵守支付要求»]] (needs := ["购卡支付规则"])

-- 激活 · 属激活人时，用户应以密码按程序激活
def paragraph_1074 : Clause :=
  clause 1074 "4.1" "d77aa058abad1a76" [
    express .user .duty .provider [.«以密码按程序激活»] { required := [.«属激活人»] }] (needs := ["激活程序"])

-- 故障 · 属激活人，排除三类人自身原因，激活失败或激活后余额不符时，用户应立即电话咨询
def paragraph_1107 : Clause :=
  clause 1107 "4.2" "08153a85a6b93e38" [
    express .user .duty .provider [.«立即电话咨询»]
      { required := [.«属激活人»],
        excluded := [.«三类人自身原因»],
        alternatives := [.«激活失败», .«激活后余额不符»] }]

-- 期限 · 已激活且激活后未满三十六个月，排除法令政策变化或另约有效期时，用户可激活后三十六个月内使用
def paragraph_1241 : Clause :=
  clause 1241 "5.1" "00d9e8efb5275d33" [
    express .user .permission .provider [.«激活后三十六个月内使用»]
      { required := [.«已激活», .«激活后未满三十六个月»],
        excluded := [.«法令政策变化或另约有效期»] },
    express .provider .priority .user [.«适用特别有效期»]
      { required := [.«法令政策变化或另约有效期»] }
      (takesPriority := ["通常三十六个月"])]
    (needs := ["通常三十六个月"])

-- 延期 · 有效期已满且已绑定且仍有余额，排除该卡已延期过时，平台可为持卡人延期六个月
def paragraph_1303 : Clause :=
  clause 1303 "5.2" "b18067f4829091a9" [
    express .provider .permission .user [.«为持卡人延期六个月»]
      { required := [.«有效期已满», .«已绑定», .«仍有余额»],
        excluded := [.«该卡已延期过»] },
    express .provider .effect .user [.«每卡延期仅一次»]]

-- 续期 · 属购买人且已逾期无效且仍有余额且购买凭证与购卡时一致时，用户可凭购买凭证申请续期
def paragraph_1369 : Clause :=
  clause 1369 "5.3" "1937d294cd891e56" [
    express .user .permission .provider [.«凭购买凭证申请续期»]
      { required := [.«属购买人», .«已逾期无效», .«仍有余额», .«购买凭证与购卡时一致»] }]

-- 商户 · 特许经营商户且已用卡兑付时，第三方承担的责任为就兑付商品服务依法担责
def paragraph_1423 : Clause :=
  clause 1423 "5.4" "cf55f1387b7940d5" [
    express .external .liability .user [.«就兑付商品服务依法担责»] { required := [.«特许经营商户», .«已用卡兑付»] }]

-- 退货 · 已用卡兑付且依法及按规则退货时，平台应直接退至所用卡对应账户
def paragraph_1474 : Clause :=
  clause 1474 "5.5" "9a3a1339be60589d" [
    express .provider .duty .user [.«直接退至所用卡对应账户»]
      { required := [.«已用卡兑付», .«依法及按规则退货»] }]
    (needs := ["天猫供应链退货规则"])

-- 恢复 · 属购买激活或持卡人且不能正常激活或使用，发行人故意所致或发行人重大过失所致时，用户可请求要求立即采取措施直至恢复
def paragraph_1555 : Clause :=
  clause 1555 "5.6" "2eb481c03178effc" [
    express .user .claim .provider [.«要求立即采取措施直至恢复»]
      { required := [.«属购买激活或持卡人», .«不能正常激活或使用»],
        alternatives := [.«发行人故意所致», .«发行人重大过失所致»] }]

-- 挂失 · 卡已售出时，用户不得兑换现金
def paragraph_1626 : Clause :=
  clause 1626 "5.7" "f2a67df75a502146" [
    express .user .ban .provider [.«兑换现金»] { required := [.«卡已售出»] },
    express .provider .effect .user [.«遗失不挂失»] { required := [.«卡已售出», .«卡遗失»] }]

-- 保管 · 三类人保管不善且因此丢失灭失不能激活或无法正常使用时，用户承担的责任为承担全部损失和后果
def paragraph_1653 : Clause :=
  clause 1653 "5.8" "d7317877bcbea12b" [
    express .user .liability .provider [.«承担全部损失和后果»]
      { required := [.«三类人保管不善», .«因此丢失灭失不能激活或无法正常使用»] }]

-- 退卡 · 属购买人且违反第五点六未及时采取措施且满足第六条第一款所列全部条件时，用户可申请退卡
def paragraph_1762 : Clause :=
  clause 1762 "6.1" "8baa8e82e4d5b227" [
    express .user .permission .provider [.«申请退卡»]
      { required := [.«属购买人», .«违反第五点六未及时采取措施», .«满足第六条第一款所列全部条件»] }] (sources := [1555])

-- 激活 · 申请退卡且余额为零，排除已激活时，用户对应的效果为满足未激活零余额要求
def paragraph_1809 : Clause :=
  clause 1809 "6.1.1" "e24c5b9977133099" [
    express .user .effect .provider [.«满足未激活零余额要求»]
      { required := [.«申请退卡», .«余额为零»],
        excluded := [.«已激活»] }] (sources := [1762])

-- 权益 · 申请退卡时，用户应退回卡及所附免费优惠权益
def paragraph_1842 : Clause :=
  clause 1842 "6.1.2" "ef1d6e9169e6f813" [
    express .user .duty .provider [.«退回卡及所附免费优惠权益»] { required := [.«申请退卡»] }] (sources := [1762])

-- 身份 · 申请退卡时，用户应出示购卡时相符有效证件原件等
def paragraph_1889 : Clause :=
  clause 1889 "6.1.3" "da6af4fd17253f34" [
    express .user .duty .provider [.«出示购卡时相符有效证件原件等»] { required := [.«申请退卡»] },
    express .organization .duty .provider [.«出示单位证明»]
      { required := [.«单位申请退卡»] }] (sources := [1762])

-- 本人 · 申请退卡且本人购卡时，用户对应的效果为满足退卡人要求
def paragraph_1929 : Clause :=
  clause 1929 "6.1.4" "ce7aa31dbea8b7a4" [
    express .user .effect .provider [.«满足退卡人要求»]
      { required := [.«申请退卡», .«本人购卡»] }] (sources := [1762])

-- 交还 · 申请退卡时，用户应交还所退卡
def paragraph_1947 : Clause :=
  clause 1947 "6.1.5" "f0703b7db4351583" [
    express .user .duty .provider [.«交还所退卡»] { required := [.«申请退卡»] }] (sources := [1762])

-- 材料 · 申请退卡时，用户应提供购卡账户信息及订单号
def paragraph_1975 : Clause :=
  clause 1975 "6.1.6" "4e6e10a544d2ee57" [
    express .user .duty .provider [.«提供购卡账户信息及订单号»] { required := [.«申请退卡»] },
    express .user .duty .provider [.«提供发票原件»] { required := [.«申请退卡»] } (reading := .invoiceAlways),
    express .user .duty .provider [.«提供发票原件»]
      { required := [.«申请退卡», .«已开发票»] } (reading := .invoiceIfIssued),
    express .provider .duty .user [.«部分退费换开发票»] { required := [.«退费占发票部分»] },
    express .provider .duty .user [.«系统冲红原电子发票»] { required := [.«办理退卡», .«购卡开电子发票»] },
    express .provider .duty .user [.«按实际消费重开电子发票»]
      { required := [.«部分退款», .«购卡开电子发票»] }] (sources := [1762])

-- 其他 · 申请退卡时，用户应满足购卡协议或卡规则其他要求
def paragraph_2147 : Clause :=
  clause 2147 "6.1.7" "72d17f6163c76598" [
    express .user .duty .provider [.«满足购卡协议或卡规则其他要求»]
      { required := [.«申请退卡»] }] (sources := [1762])
    (needs := ["享淘卡购卡协议@ATP", "其他卡规则"])

-- 协商 · 其他退卡情形时，用户应另获发行人同意、满足第六条第一款同等条件
def paragraph_2178 : Clause :=
  clause 2178 "6.2" "f6702056638992ce" [
    express .user .duty .provider [.«另获发行人同意», .«满足第六条第一款同等条件»]
      { required := [.«其他退卡情形»] }] (sources := [1762])

-- 费用 · 符合第六条第一款退卡且发生合理运输费时，平台承担的责任为承担合理退卡运输费
def paragraph_2255 : Clause :=
  clause 2255 "6.3.1" "bd71f002f8695608" [
    express .provider .liability .user [.«承担合理退卡运输费»] { required := [.«符合第六条第一款退卡», .«发生合理运输费»] },
    express .user .duty .provider [.«先垫运输费»] { required := [.«符合第六条第一款退卡», .«发生合理运输费»] },
    express .provider .duty .user [.«将合理垫付运费及应退购卡费一并退至购卡账户»]
      { required := [.«符合第六条第一款退卡», .«已垫合理运输费», .«已退卡»] }] (sources := [1762])

-- 退费 · 符合第六条第二款退卡且已退卡时，平台应应退购卡费返还购卡原始账户
def paragraph_2385 : Clause :=
  clause 2385 "6.3.2" "38802cba91b2ecde" [
    express .provider .duty .user [.«应退购卡费返还购卡原始账户»] { required := [.«符合第六条第二款退卡», .«已退卡»] },
    express .user .liability .provider [.«自担含运输的退卡费用»]
      { required := [.«符合第六条第二款退卡», .«发生退卡费用»] }] (sources := [2178])

-- 核验 · 平台有权要求三类人遵守购卡激活规则、要求提交证件及其他购买信息
def paragraph_2505 : Clause :=
  clause 2505 "7.1.1" "580df9588a11e209" [
    express .provider .power .user [.«要求三类人遵守购卡激活规则», .«要求提交证件及其他购买信息»]] (needs := ["激活规则"])

-- 违规 · 违反享淘卡章程时，平台有权暂停或终止使用功能
def paragraph_2570 : Clause :=
  clause 2570 "7.1.2" "b7a9760db627bd44" [
    express .provider .power .user [.«暂停或终止使用功能»] { required := [.«违反享淘卡章程»] }]

-- 赠益 · 平台有权随时单方终止随卡免费或优惠服务
def paragraph_2617 : Clause :=
  clause 2617 "7.1.3" "736ae7286867bb58" [
    express .provider .power .user [.«随时单方终止随卡免费或优惠服务»],
    express .provider .noDuty .user [.«事先取得三类人同意»]]

-- 暂停 · 断电网络通讯等意外或不可抗力或系统维护优化升级时，平台有权暂停激活使用等服务
def paragraph_2684 : Clause :=
  clause 2684 "7.1.4" "d23b215d19975ff2" [
    express .provider .power .user [.«暂停激活使用等服务»]
      { alternatives := [.«断电网络通讯等意外», .«不可抗力», .«系统维护优化升级»] }]

-- 非法 · 非法窃卡或三类人利用卡非法行为交易时，平台有权随时终止卡使用权限功能、追究有关责任
def paragraph_2752 : Clause :=
  clause 2752 "7.1.5" "03e30f57c9ca7544" [
    express .provider .power .user [.«随时终止卡使用权限功能», .«追究有关责任»]
      { alternatives := [.«非法窃卡», .«三类人利用卡非法行为交易»] },
    express .provider .disclaimer .user [.«终止责任»] { alternatives := [.«非法窃卡», .«三类人利用卡非法行为交易»] }]

-- 解释 · 平台有权解释说明及依法修改章程
def paragraph_2863 : Clause :=
  clause 2863 "7.1.6" "6965b893db56bccc" [
    express .provider .power .user [.«解释说明及依法修改章程»]]

-- 出示 · 平台应向购买人公示或出示章程激活程序等资料
def paragraph_2910 : Clause :=
  clause 2910 "7.2.1" "44cb5bc3c013cb2b" [
    express .provider .duty .user [.«向购买人公示或出示章程激活程序等资料»]]

-- 帮助 · 平台应向三类人提供购卡激活使用咨询帮助
def paragraph_2956 : Clause :=
  clause 2956 "7.2.2" "dae13c28a22db95c" [
    express .provider .duty .user [.«向三类人提供购卡激活使用咨询帮助»]]

-- 保密 · 平台应保护购买人信息秘密
def paragraph_2995 : Clause :=
  clause 2995 "7.2.3" "0a0c8cc4857fab23" [
    express .provider .duty .user [.«保护购买人信息秘密»],
    express .provider .ban .user [.«擅自披露购买人资料»] { excluded := [.«当事人同意», .«法律法规另有规定», .«双方另有约定»] }]

-- 使用 · 属购买人且有效期内时，用户可有效期内使用
def paragraph_3069 : Clause :=
  clause 3069 "7.3.1" "c1119a90c9a2d370" [
    express .user .permission .provider [.«有效期内使用»] { required := [.«属购买人», .«有效期内»] }]

-- 客服 · 属购买人时，用户可请求要求解释说明及客服
def paragraph_3087 : Clause :=
  clause 3087 "7.3.2" "3c1eca308c7dc782" [
    express .user .claim .provider [.«要求解释说明及客服»] { required := [.«属购买人»] }]

-- 瑕疵 · 属购买人，证实卡瑕疵或证实使用权瑕疵时，用户可请求要求更换或补救
def paragraph_3122 : Clause :=
  clause 3122 "7.3.3" "e0c5555e7f9ca8e3" [
    express .user .claim .provider [.«要求更换或补救»]
      { required := [.«属购买人»],
        alternatives := [.«证实卡瑕疵», .«证实使用权瑕疵»] }]

-- 身份 · 用户应提供真实有效身份信息及证明
def paragraph_3166 : Clause :=
  clause 3166 "7.4.1" "f237117d797230f8" [
    express .user .duty .provider [.«提供真实有效身份信息及证明»],
    express .user .ban .provider [.«冒名或使用伪造变造证明»]]

-- 管理 · 未妥善管理且因此发生责任或损失时，用户承担的责任为自担责任损失
def paragraph_3216 : Clause :=
  clause 3216 "7.4.2" "0a8044ed13b93cb7" [
    express .user .liability .provider [.«自担责任损失»] { required := [.«未妥善管理», .«因此发生责任或损失»] }]

-- 赔偿 · 致发行人损失，用卡非法行为交易或其他违法违规时，用户承担的责任为赔偿发行人含罚款商誉的全部损失
def paragraph_3249 : Clause :=
  clause 3249 "7.4.3" "07db5303f9a4c620" [
    express .user .liability .provider [.«赔偿发行人含罚款商誉的全部损失»]
      { required := [.«致发行人损失»],
        alternatives := [.«用卡非法行为交易», .«其他违法违规»] }]

-- 违规 · 未按章程或使用规则操作且因此发生损失时，用户承担的责任为自担损失
def paragraph_3319 : Clause :=
  clause 3319 "7.4.4" "b8bfa29bcc7a55e7" [
    express .user .liability .provider [.«自担损失»] { required := [.«未按章程或使用规则操作», .«因此发生损失»] }]

-- 操作 · 用户对应的效果为成功注册账户全部操作归购买人
def paragraph_3364 : Clause :=
  clause 3364 "7.4.5" "0fa34c16f8cdd56b" [
    express .user .effect .provider [.«成功注册账户全部操作归购买人»],
    express .user .liability .provider [.«承担账户行为全部法律责任或后果»] { required := [.«注册成功账户有操作»] }]

-- 补救 · 未依章程或法律提供服务，排除章程另有约定时，用户可请求要求及时补救
def paragraph_3436 : Clause :=
  clause 3436 "8.1" "2f631c46f9b51850" [
    express .user .claim .provider [.«要求及时补救»]
      { required := [.«未依章程或法律提供服务»],
        excluded := [.«章程另有约定»] }]

-- 赔偿 · 未按章程或法律合理使用且致发行人或第三人损失，排除章程另有约定时，用户承担的责任为赔偿相关损失
def paragraph_3502 : Clause :=
  clause 3502 "8.2" "9a9efc2801f23f40" [
    express .user .liability .provider [.«赔偿相关损失»]
      { required := [.«未按章程或法律合理使用», .«致发行人或第三人损失»],
        excluded := [.«章程另有约定»] }]

-- 争议 · 享淘卡争议时，双方应协商
def paragraph_3569 : Clause :=
  clause 3569 "8.3" "742838631b62f87e" [
    express .parties .duty .provider [.«协商»] { required := [.«享淘卡争议»] },
    express .parties .duty .provider [.«提交天猫供应链所在地法院诉讼»] { required := [.«享淘卡争议», .«协商不成»] }]

-- 未尽 · 章程未尽事宜，排除双方另约时，双方对应的效果为按法律法规及行业惯例执行
def paragraph_3636 : Clause :=
  clause 3636 "9.1" "84c9062cd9f7ad81" [
    express .parties .effect .provider [.«按法律法规及行业惯例执行»]
      { required := [.«章程未尽事宜»],
        excluded := [.«双方另约»] },
    express .provider .priority .user [.«按双方另约执行»]
      { required := [.«章程未尽事宜», .«双方另约»] } (reading := .gapOnly)
      (takesPriority := ["缺省处理"]),
    express .provider .priority .user [.«按双方另约执行»]
      { required := [.«双方另约»] } (reading := .generalOverride)
      (takesPriority := ["缺省处理", "章程已规定事项"])]
    (needs := ["缺省处理", "章程已规定事项"])

-- 生效 · 平台对应的效果为由发行人制定修改解释
def paragraph_3689 : Clause :=
  clause 3689 "9.2" "d4e688f90510cb4b" [
    express .provider .effect .user [.«由发行人制定修改解释»],
    express .provider .effect .user [.«章程修改生效»] { alternatives := [.«向购买人公布», .«向购买人出示»] }]

-- 实施 · 平台对应的效果为二零一六年三月二十八日起施行
def paragraph_3736 : Clause :=
  clause 3736 "9.3" "258edae1838c258b" [
    express .provider .effect .user [.«二零一六年三月二十八日起施行»]]

def agreement : Agreement where
  version := "alibaba-tmallsupermarket-cardcharter-cn-19cec6219bfdbd72"
  operator := "浙江天猫供应链管理有限公司，区分购买人、激活人、持卡人"
  clauses := [
    paragraph_18, paragraph_82, paragraph_267, paragraph_324,
    paragraph_346, paragraph_370, paragraph_404, paragraph_441,
    paragraph_475, paragraph_517, paragraph_627, paragraph_664,
    paragraph_710, paragraph_776, paragraph_840, paragraph_885,
    paragraph_923, paragraph_1035, paragraph_1074, paragraph_1107,
    paragraph_1241, paragraph_1303, paragraph_1369, paragraph_1423,
    paragraph_1474, paragraph_1555, paragraph_1626, paragraph_1653,
    paragraph_1762, paragraph_1809, paragraph_1842, paragraph_1889,
    paragraph_1929, paragraph_1947, paragraph_1975, paragraph_2147,
    paragraph_2178, paragraph_2255, paragraph_2385, paragraph_2505,
    paragraph_2570, paragraph_2617, paragraph_2684, paragraph_2752,
    paragraph_2863, paragraph_2910, paragraph_2956, paragraph_2995,
    paragraph_3069, paragraph_3087, paragraph_3122, paragraph_3166,
    paragraph_3216, paragraph_3249, paragraph_3319, paragraph_3364,
    paragraph_3436, paragraph_3502, paragraph_3569, paragraph_3636,
    paragraph_3689, paragraph_3736]

end Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardCharter.Effective20160328H19cec621
