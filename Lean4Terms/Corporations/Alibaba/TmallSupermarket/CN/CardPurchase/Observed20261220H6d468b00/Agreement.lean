import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardPurchase.Observed20261220H6d468b00

open Lean4Terms.Agreements

-- 纳入 · 用户对应的效果为已接受章程购卡流程及公示规则
def paragraph_26 : Clause :=
  clause 26 "1.1" "0b5bf6bf0bc4bbd2" [
    express .user .effect .provider [.«已接受章程购卡流程及公示规则»]] (needs := ["享淘卡章程@ATJZ", "购买流程及其他规则"])

-- 签署 · 用户对应的效果为确认购卡目的已读理解接受协议
def paragraph_110 : Clause :=
  clause 110 "1.2" "95c8cad5f02f5f12" [
    express .user .effect .provider [.«确认购卡目的已读理解接受协议»]]

-- 变更 · 平台有权合理变更并在相关页公布
def paragraph_159 : Clause :=
  clause 159 "1.3" "6e8437a093d07a4a" [
    express .provider .power .user [.«合理变更并在相关页公布»],
    express .provider .noDuty .user [.«另行特别通知»],
    express .user .effect .provider [.«视为理解接受变更»] { required := [.«公告后继续购买»] },
    express .user .duty .provider [.«立即停止购卡»] { required := [.«不同意公示变更»] }]

-- 单用途 · 平台对应的效果为发行实体或虚拟预付凭证限特许体系商品服务
def paragraph_309 : Clause :=
  clause 309 "2.1" "7fe90190fd8d220c" [
    express .provider .effect .user [.«发行实体或虚拟预付凭证限特许体系商品服务»]]

-- 关联 · 已填信息且同意协议且完成注册时，用户对应的效果为注册取得淘宝账号
def paragraph_473 : Clause :=
  clause 473 "2.2" "2acc4bcce75f468d" [
    express .user .effect .provider [.«注册取得淘宝账号»] { required := [.«已填信息», .«同意协议», .«完成注册»] },
    express .user .permission .provider [.«关联淘宝账户购买特许体系商品服务»]
      { required := [.«已激活»] }]
    (needs := ["淘宝账号@T"])

-- 购买人 · 单位或个人用货币购卡时，用户对应的效果为属购买人
def paragraph_584 : Clause :=
  clause 584 "2.3" "64bffbd37ea0079a" [
    express .user .effect .provider [.«属购买人»] { required := [.«单位或个人用货币购卡»] }]

-- 激活人 · 持卡并以密码开启兑付时，用户对应的效果为属激活人
def paragraph_612 : Clause :=
  clause 612 "2.4" "0f450dfadd03c1e6" [
    express .user .effect .provider [.«属激活人»] { required := [.«持卡并以密码开启兑付»] }]

-- 持卡人 · 实际用已激活卡购买商品服务时，用户对应的效果为属持卡人
def paragraph_650 : Clause :=
  clause 650 "2.5" "a4da5e16e43998f3" [
    express .user .effect .provider [.«属持卡人»] { required := [.«实际用已激活卡购买商品服务»] }]

-- 激活 · 以激活密码实际启动兑付时，用户对应的效果为完成激活
def paragraph_691 : Clause :=
  clause 691 "2.6" "3e08a0c5509fcecc" [
    express .user .effect .provider [.«完成激活»] { required := [.«以激活密码实际启动兑付»] }]

-- 限制 · 平台对应的效果为无记名、单卡面值最高千元、无透支和卡外结算功能
def paragraph_736 : Clause :=
  clause 736 "3.1" "a15db2901744f3a0" [
    express .provider .effect .user [.«无记名», .«单卡面值最高千元», .«无透支和卡外结算功能»],
    express .user .ban .provider [.«直接或变相取现»]]

-- 大额 · 超过与括号含在等额处不同
def paragraph_818 : Clause :=
  clause 818 "3.2" "c130e105c8bc6e45" [
    express .provider .power .user [.«要求出示有效身份证件», .«留存本人或代理姓名单位证件号码联系方式等»]
      { required := [.«一次购卡至少一万元»] } (reading := .thresholdInclusive),
    express .provider .power .user [.«要求出示有效身份证件», .«留存本人或代理姓名单位证件号码联系方式等»]
      { required := [.«一次购卡超一万元»] } (reading := .thresholdStrict),
    express .provider .power .user [.«拒绝购卡»] { required := [.«达到查验标准», .«无法出示所需资料»] }]

-- 转账 · 单位单次至少五千元或个人单次至少五万元或非现场购卡时，用户应银行转账
def paragraph_1068 : Clause :=
  clause 1068 "3.3" "8087b7c2c5f5b6ed" [
    express .user .duty .provider [.«银行转账»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购卡»] },
    express .user .ban .provider [.«现金支付»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购卡»] },
    express .provider .duty .user [.«逐笔登记双方账户名称号码金额等»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购卡»] }]

-- 支付 · 用户应按购买时公示或出示规则及要求支付
def paragraph_1180 : Clause :=
  clause 1180 "3.4" "9127642e2c300e31" [
    express .user .duty .provider [.«按购买时公示或出示规则及要求支付»]] (needs := ["购卡支付规则"])

-- 范围 · 用户不得兑付天猫供应链销售范围外商品服务
def paragraph_1226 : Clause :=
  clause 1226 "3.5" "68766df26b719b3d" [
    express .user .ban .provider [.«兑付天猫供应链销售范围外商品服务»],
    express .provider .power .user [.«调整商品服务范围和购买规则»] { alternatives := [.«市场变化», .«经营需要»] },
    express .provider .duty .user [.«在相关页公布»] { required := [.«已调整购买范围规则»] },
    express .provider .noDuty .user [.«另行特别通知»] { required := [.«已调整购买范围规则»] }]

-- 付款 · 用户应经线上或银行转账等支付
def paragraph_1323 : Clause :=
  clause 1323 "3.6" "75de98d37dd0dba6" [
    express .user .duty .provider [.«经线上或银行转账等支付»]]

-- 发票 · 购卡时时，用户可选择是否开票
def paragraph_1354 : Clause :=
  clause 1354 "3.7" "e7f9354ae638e805" [
    express .user .permission .provider [.«选择是否开票»] { required := [.«购卡时»] },
    express .provider .duty .user [.«提供增值税普通电子发票»] { required := [.«购卡时», .«选择开票»] },
    express .group .noDuty .user [.«另开发票»] { required := [.«已用卡兑付»] },
    express .group .permission .user [.«另开保修相关票据»] { required := [.«已用卡兑付», .«随附保修»] }]

-- 拒退 · 提交购卡订单且购卡已付款，排除协议章程另有规定时，平台对应的效果为不接受退换卡和取消订单
def paragraph_1539 : Clause :=
  clause 1539 "3.8" "348f4b8434b37fe2" [
    express .provider .effect .user [.«不接受退换卡和取消订单»]
      { required := [.«提交购卡订单», .«购卡已付款»],
        excluded := [.«协议章程另有规定»] }]
    (needs := ["第五条退卡条件", "享淘卡章程@ATJZ"])

-- 激活 · 本人或授权第三人已激活时，平台对应的效果为获得兑付功能
def paragraph_1618 : Clause :=
  clause 1618 "3.9" "d5067820121d7ff4" [
    express .provider .effect .user [.«获得兑付功能»] { required := [.«本人或授权第三人已激活»] },
    express .provider .effect .user [.«不提供代激活»],
    express .userOrThird .duty .provider [.«立即电话咨询»]
      { excluded := [.«本人或授权人自身原因»],
        alternatives := [.«激活失败», .«激活后余额不符»] },
    express .user .liability .provider [.«承担全部损失和后果»]
      { required := [.«本人或授权人保管卡或密码不善», .«因此丢失灭失不能激活或无法正常使用»] }]

-- 挂失 · 卡已售出时，用户不得兑换现金
def paragraph_1866 : Clause :=
  clause 1866 "3.10" "2b48ae721c70a8b7" [
    express .user .ban .provider [.«兑换现金»] { required := [.«卡已售出»] },
    express .provider .effect .user [.«遗失不挂失»] { required := [.«卡已售出», .«卡遗失»] }]

-- 账户 · 平台对应的效果为仅凭账号密码识别、账号操作视为本人真意
def paragraph_1910 : Clause :=
  clause 1910 "4.1" "a4da7d4a0caa80fe" [
    express .provider .effect .user [.«仅凭账号密码识别», .«账号操作视为本人真意»],
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .liability .provider [.«承担账号密码全部责任»]]

-- 商户 · 特许经营商户且已用卡兑付时，第三方承担的责任为就兑付商品服务依法担责
def paragraph_1993 : Clause :=
  clause 1993 "4.2" "615178312dbb530a" [
    express .external .liability .user [.«就兑付商品服务依法担责»] { required := [.«特许经营商户», .«已用卡兑付»] }]

-- 期限 · 已激活且激活后未满三十六个月，排除法令政策变化或另约有效期时，用户可激活后三十六个月内使用
def paragraph_2042 : Clause :=
  clause 2042 "4.3" "b478fa7f50993f67" [
    express .user .permission .provider [.«激活后三十六个月内使用»]
      { required := [.«已激活», .«激活后未满三十六个月»],
        excluded := [.«法令政策变化或另约有效期»] },
    express .provider .priority .user [.«适用特别有效期»]
      { required := [.«法令政策变化或另约有效期»] }
      (takesPriority := ["通常三十六个月"]),
    express .provider .effect .user [.«具体期限见卡面或售卡说明»]] (needs := ["通常三十六个月", "售卡使用说明"])

-- 续期 · 已逾期无效且仍有余额且有效证件与购卡时一致时，用户可凭有效身份证申请续期
def paragraph_2130 : Clause :=
  clause 2130 "4.4" "2343e7324516d8a6" [
    express .user .permission .provider [.«凭有效身份证申请续期»]
      { required := [.«已逾期无效», .«仍有余额», .«有效证件与购卡时一致»] }]

-- 恢复 · 本人或经授权第三方且不能正常激活或使用，发行人故意所致或发行人重大过失所致时，用户或第三人可请求要求立即采取措施直至恢复
def paragraph_2184 : Clause :=
  clause 2184 "4.5" "bae6fe3eeaa05816" [
    express .userOrThird .claim .provider [.«要求立即采取措施直至恢复»]
      { required := [.«本人或经授权第三方», .«不能正常激活或使用»],
        alternatives := [.«发行人故意所致», .«发行人重大过失所致»] }]

-- 退货 · 已用卡兑付且退换货导致全部或部分货款返还时，平台应退款至购卡原始账户
def paragraph_2256 : Clause :=
  clause 2256 "4.6" "d8d5918c7d4b846c" [
    express .provider .duty .user [.«退款至购卡原始账户»] { required := [.«已用卡兑付», .«退换货导致全部或部分货款返还»] }]

-- 退卡 · 购买成功且满足第五条第一款全部条件时，用户可申请退卡
def paragraph_2333 : Clause :=
  clause 2333 "5.1" "f475a5609065aabc" [
    express .user .permission .provider [.«申请退卡»] { required := [.«购买成功», .«满足第五条第一款全部条件»] }]

-- 权益 · 申请退卡时，用户应退回卡及所附免费优惠权益
def paragraph_2367 : Clause :=
  clause 2367 "5.1.1" "a8392414f57ca8d2" [
    express .user .duty .provider [.«退回卡及所附免费优惠权益»] { required := [.«申请退卡»] }] (sources := [2333])

-- 本人 · 申请退卡且本人购卡时，用户对应的效果为满足退卡人要求
def paragraph_2414 : Clause :=
  clause 2414 "5.1.2" "4b53b6d0a482ccea" [
    express .user .effect .provider [.«满足退卡人要求»]
      { required := [.«申请退卡», .«本人购卡»] }] (sources := [2333])

-- 身份 · 申请退卡且有身份证件时，用户应提供与原购买人一致的有效身份证
def paragraph_2432 : Clause :=
  clause 2432 "5.1.3" "9f90fe855495fa56" [
    express .user .duty .provider [.«提供与原购买人一致的有效身份证»] { required := [.«申请退卡», .«有身份证件»] },
    express .organization .duty .provider [.«提供盖章退卡申请及单位证件»]
      { required := [.«单位申请退卡»] }] (sources := [2333])

-- 交还 · 申请退卡且有卡可交时，用户应交还所退卡
def paragraph_2490 : Clause :=
  clause 2490 "5.1.4" "e34eb1a236d64663" [
    express .user .duty .provider [.«交还所退卡»] { required := [.«申请退卡», .«有卡可交»] }] (sources := [2333])

-- 材料 · 申请退卡时，用户应提供购卡账户信息及订单号
def paragraph_2521 : Clause :=
  clause 2521 "5.1.5" "fe4a3dd0df9bc15c" [
    express .user .duty .provider [.«提供购卡账户信息及订单号»] { required := [.«申请退卡»] },
    express .user .duty .provider [.«提供发票原件»] { required := [.«申请退卡»] } (reading := .invoiceAlways),
    express .user .duty .provider [.«提供发票原件»]
      { required := [.«申请退卡», .«已开发票»] } (reading := .invoiceIfIssued),
    express .provider .duty .user [.«部分退费换开发票»] { required := [.«退费占发票部分»] },
    express .provider .duty .user [.«系统冲红原电子发票»] { required := [.«办理退卡», .«购卡开电子发票»] },
    express .provider .duty .user [.«按实际消费重开电子发票»]
      { required := [.«部分退款», .«购卡开电子发票»] }] (sources := [2333])

-- 其他 · 申请退卡时，用户应满足依协议或章程所定其他要求
def paragraph_2692 : Clause :=
  clause 2692 "5.1.6" "d6126128b7bb47c4" [
    express .user .duty .provider [.«满足依协议或章程所定其他要求»]
      { required := [.«申请退卡»] }] (sources := [2333])
    (needs := ["享淘卡章程@ATJZ", "其他退卡要求"])

-- 协商 · 发生退卡运输费时，用户承担的责任为承担退卡运输费
def paragraph_2723 : Clause :=
  clause 2723 "5.2" "cbcacf976c7908de" [
    express .user .liability .provider [.«承担退卡运输费»] { required := [.«发生退卡运输费»] },
    express .user .duty .provider [.«另获发行人同意», .«满足第五条第一款同等条件»]
      { required := [.«其他退卡情形»] }] (sources := [2333])

-- 费用 · 符合第五条第一款退卡且发生合理运输费时，平台承担的责任为承担合理退卡运输费
def paragraph_2824 : Clause :=
  clause 2824 "5.3.1" "3e6672c0badb7445" [
    express .provider .liability .user [.«承担合理退卡运输费»] { required := [.«符合第五条第一款退卡», .«发生合理运输费»] },
    express .user .duty .provider [.«先垫运输费»] { required := [.«符合第五条第一款退卡», .«发生合理运输费»] },
    express .provider .duty .user [.«将合理垫付运费及应退购卡费一并退至购卡账户»]
      { required := [.«符合第五条第一款退卡», .«已垫合理运输费», .«已退卡»] }] (sources := [2333])

-- 退费 · 符合第五条第二款退卡且已退卡时，平台应应退购卡费返还购卡原始账户
def paragraph_2954 : Clause :=
  clause 2954 "5.3.2" "43a0c31d83b1b3b2" [
    express .provider .duty .user [.«应退购卡费返还购卡原始账户»] { required := [.«符合第五条第二款退卡», .«已退卡»] },
    express .user .liability .provider [.«自担含运输的退卡费用»]
      { required := [.«符合第五条第二款退卡», .«发生退卡费用»] }] (sources := [2723])

-- 核验 · 平台有权要求三类人遵守购卡激活规则、要求提交证件如有及其他购买信息
def paragraph_3077 : Clause :=
  clause 3077 "6.1.1" "ac7c73f8d21b2ca0" [
    express .provider .power .user [.«要求三类人遵守购卡激活规则», .«要求提交证件如有及其他购买信息»]] (needs := ["激活规则"])

-- 违规 · 违反购卡协议或违反享淘卡章程时，平台有权暂停或终止使用功能
def paragraph_3146 : Clause :=
  clause 3146 "6.1.2" "729c64d7d179a4b0" [
    express .provider .power .user [.«暂停或终止使用功能»]
      { alternatives := [.«违反购卡协议», .«违反享淘卡章程»] } (reading := .anyViolation),
    express .provider .power .user [.«暂停或终止使用功能»]
      { required := [.«违反购卡协议», .«违反享淘卡章程»] } (reading := .jointViolation)]
    (needs := ["享淘卡章程@ATJZ"])

-- 赠益 · 平台有权随时单方终止随卡免费或优惠服务
def paragraph_3196 : Clause :=
  clause 3196 "6.1.3" "84642ac97160d75f" [
    express .provider .power .user [.«随时单方终止随卡免费或优惠服务»],
    express .provider .noDuty .user [.«事先取得三类人同意»]]

-- 暂停 · 断电网络通讯等意外或不可抗力时，平台有权暂停激活使用等服务
def paragraph_3263 : Clause :=
  clause 3263 "6.1.4" "702fd52c9e23ae04" [
    express .provider .power .user [.«暂停激活使用等服务»] { alternatives := [.«断电网络通讯等意外», .«不可抗力»] }]

-- 非法 · 非法窃卡或三类人利用卡非法行为交易时，平台有权随时终止卡账户权限功能、追究有关责任
def paragraph_3315 : Clause :=
  clause 3315 "6.1.5" "c943dffbb09d141c" [
    express .provider .power .user [.«随时终止卡账户权限功能», .«追究有关责任»]
      { alternatives := [.«非法窃卡», .«三类人利用卡非法行为交易»] },
    express .provider .disclaimer .user [.«终止责任»] { alternatives := [.«非法窃卡», .«三类人利用卡非法行为交易»] }]

-- 解释 · 平台有权解释说明及依法修改购卡协议
def paragraph_3428 : Clause :=
  clause 3428 "6.1.6" "1e0cadacc9eafb6f" [
    express .provider .power .user [.«解释说明及依法修改购卡协议»]]

-- 出示 · 平台应向购买人公示或出示章程激活程序等资料
def paragraph_3475 : Clause :=
  clause 3475 "6.2.1" "2e294d5a73719b2a" [
    express .provider .duty .user [.«向购买人公示或出示章程激活程序等资料»]]

-- 帮助 · 平台应向三类人提供购卡激活使用咨询帮助
def paragraph_3520 : Clause :=
  clause 3520 "6.2.2" "5e15e8145ff8ba8f" [
    express .provider .duty .user [.«向三类人提供购卡激活使用咨询帮助»]]

-- 保密 · 平台应保护购买人信息秘密
def paragraph_3559 : Clause :=
  clause 3559 "6.2.3" "46543368aa4d3556" [
    express .provider .duty .user [.«保护购买人信息秘密»],
    express .provider .ban .user [.«擅自披露购买人资料»] { excluded := [.«当事人同意», .«法律法规另有规定», .«双方另有约定»] }]

-- 停兑 · 发行人终止未到期卡兑付时，平台应向持卡人免费退卡、至少提前三十个自然日在指定媒体公示
def paragraph_3622 : Clause :=
  clause 3622 "6.2.4" "f09931c44b3d7168" [
    express .provider .duty .user [.«向持卡人免费退卡», .«至少提前三十个自然日在指定媒体公示»]
      { required := [.«发行人终止未到期卡兑付»] }]

-- 使用 · 属购买人且有效期内时，用户可有效期内使用
def paragraph_3713 : Clause :=
  clause 3713 "6.3.1" "a9782a11505de12a" [
    express .user .permission .provider [.«有效期内使用»] { required := [.«属购买人», .«有效期内»] }]

-- 客服 · 属购买人时，用户可请求要求解释说明及客服
def paragraph_3731 : Clause :=
  clause 3731 "6.3.2" "9f14d8940e1fbc13" [
    express .user .claim .provider [.«要求解释说明及客服»] { required := [.«属购买人»] }]

-- 瑕疵 · 属购买人，证实卡瑕疵或证实使用权瑕疵时，用户可请求要求更换或补救
def paragraph_3766 : Clause :=
  clause 3766 "6.3.3" "46db9fa8c4140db0" [
    express .user .claim .provider [.«要求更换或补救»]
      { required := [.«属购买人»],
        alternatives := [.«证实卡瑕疵», .«证实使用权瑕疵»] }]

-- 身份 · 有身份信息时，用户应提供真实有效身份信息及证明
def paragraph_3810 : Clause :=
  clause 3810 "6.4.1" "3cb1e846117798da" [
    express .user .duty .provider [.«提供真实有效身份信息及证明»] { required := [.«有身份信息»] },
    express .user .ban .provider [.«冒名或使用伪造变造证明»]]

-- 管理 · 未妥善管理且因此发生责任或损失时，用户承担的责任为自担责任损失
def paragraph_3862 : Clause :=
  clause 3862 "6.4.2" "d06cd398854b5434" [
    express .user .liability .provider [.«自担责任损失»] { required := [.«未妥善管理», .«因此发生责任或损失»] }]

-- 赔偿 · 利用卡或账户非法交易行为且致发行人损失时，用户承担的责任为赔偿发行人含罚款商誉的全部损失
def paragraph_3895 : Clause :=
  clause 3895 "6.4.3" "9d900265c0fcf2f5" [
    express .user .liability .provider [.«赔偿发行人含罚款商誉的全部损失»]
      { required := [.«利用卡或账户非法交易行为», .«致发行人损失»] }]

-- 违规 · 未按章程或使用规则操作且因此发生损失时，用户承担的责任为自担损失
def paragraph_3960 : Clause :=
  clause 3960 "6.4.4" "d1d1fa3359c4cc9c" [
    express .user .liability .provider [.«自担损失»] { required := [.«未按章程或使用规则操作», .«因此发生损失»] }]

-- 操作 · 用户对应的效果为成功注册账户全部操作归购买人
def paragraph_4006 : Clause :=
  clause 4006 "6.4.5" "bbf892689da31590" [
    express .user .effect .provider [.«成功注册账户全部操作归购买人»],
    express .user .liability .provider [.«承担账户行为全部法律责任或后果»] { required := [.«注册成功账户有操作»] }]

-- 补救 · 排除协议章程另有约定，未依协议或法律提供服务或服务不合约定时，用户可请求要求及时补救
def paragraph_4080 : Clause :=
  clause 4080 "7.1" "574f1ffd5ce83930" [
    express .user .claim .provider [.«要求及时补救»]
      { excluded := [.«协议章程另有约定»],
        alternatives := [.«未依协议或法律提供服务», .«服务不合约定»] }]

-- 赔偿 · 未按协议或法律合理使用且致发行人或第三人损失，排除协议章程另有约定时，用户承担的责任为赔偿相关损失
def paragraph_4157 : Clause :=
  clause 4157 "7.2" "ff085fbce37ac3e6" [
    express .user .liability .provider [.«赔偿相关损失»]
      { required := [.«未按协议或法律合理使用», .«致发行人或第三人损失»],
        excluded := [.«协议章程另有约定»] }]

-- 争议 · 购售卡争议时，双方应诚信协商
def paragraph_4224 : Clause :=
  clause 4224 "7.3" "bd838e449225912c" [
    express .parties .duty .provider [.«诚信协商»] { required := [.«购售卡争议»] },
    express .parties .duty .provider [.«提交天猫供应链所在地法院诉讼»] { required := [.«购售卡争议», .«协商不成»] }]

-- 法律 · 双方对应的效果为协议效力解释变更执行争议适用中国法
def paragraph_4294 : Clause :=
  clause 4294 "7.4" "23eae616faa95c47" [
    express .parties .effect .provider [.«协议效力解释变更执行争议适用中国法»]]

-- 反贿赂 · 双方应严守中国反商业贿赂规定
def paragraph_4344 : Clause :=
  clause 4344 "8.1" "b7c506cbd52524d7" [
    express .parties .duty .provider [.«严守中国反商业贿赂规定»],
    express .parties .effect .provider [.«确认贿赂贪渎会受处罚»]]

-- 利益 · 排除约定合法销售返利或约定以享淘卡兑付合法销售返利时，双方不得向对方及相关人员索取收受或提供约外利益
def paragraph_4413 : Clause :=
  clause 4413 "8.2" "d5db5b4c773db653" [
    express .parties .ban .provider [.«向对方及相关人员索取收受或提供约外利益»]
      { excluded := [.«约定合法销售返利», .«约定以享淘卡兑付合法销售返利»] },
    express .parties .duty .provider [.«另签补充协议明示»]
      { required := [.«属行业惯例利益»] }]
    (needs := ["行业惯例补充协议"])

-- 经办 · 属经办人时，第三方不得商业贿赂
def paragraph_4586 : Clause :=
  clause 4586 "8.3" "cab9f43a8b1748d7" [
    express .external .ban .provider [.«商业贿赂»] { required := [.«属经办人»] }]

-- 第三人 · 平台被建议避免本人或经办人为本约目的与第三方作所列行为
def paragraph_4613 : Clause :=
  clause 4613 "8.4" "705b7daab4a9ca40" [
    express .provider .advice .user [.«避免本人或经办人为本约目的与第三方作所列行为»],
    express .provider .effect .user [.«警示所列行为违法受惩»]] (sources := [4413])

-- 赔偿 · 一方或经办人违反本条且致对方损失时，双方承担的责任为承担损害赔偿
def paragraph_4708 : Clause :=
  clause 4708 "8.5" "81687d3d10bbbced" [
    express .parties .liability .provider [.«承担损害赔偿»] { required := [.«一方或经办人违反本条», .«致对方损失»] }]

-- 相关人 · 经办人以外与本约有直接或间接利益时，第三方对应的效果为属相关人员
def paragraph_4758 : Clause :=
  clause 4758 "8.6" "a7b9bd1c4b37170f" [
    express .external .effect .provider [.«属相关人员»] { required := [.«经办人以外与本约有直接或间接利益»] }]

-- 生效 · 购卡时点同意接受时，双方对应的效果为接受并生效
def paragraph_4830 : Clause :=
  clause 4830 "9.1" "48e37dde5499d226" [
    express .parties .effect .provider [.«接受并生效»] { required := [.«购卡时点同意接受»] },
    express .user .ban .provider [.«点击同意接受»] { required := [.«不同意协议»] },
    express .user .duty .provider [.«立即停止申请购卡»] { required := [.«不同意协议»] }]

-- 终止 · 具备所列任一终止事由时，双方对应的效果为协议终止
def paragraph_4941 : Clause :=
  clause 4941 "9.2" "6782dccd89e2832e" [
    express .parties .effect .provider [.«协议终止»] { required := [.«具备所列任一终止事由»] }]

-- 更正 · 购卡信息不实或不全，无其他联系途径或其他方式通知后三工作日仍未更正时，双方对应的效果为协议终止
def paragraph_4961 : Clause :=
  clause 4961 "9.2.1" "6346ffde57de3add" [
    express .parties .effect .provider [.«协议终止»]
      { required := [.«购卡信息不实或不全»],
        alternatives := [.«无其他联系途径», .«其他方式通知后三工作日仍未更正»] }] (sources := [4941])

-- 拒变 · 变更时明示并通知不接受时，双方对应的效果为协议终止
def paragraph_5048 : Clause :=
  clause 5048 "9.2.2" "450bf1f2acf46326" [
    express .parties .effect .provider [.«协议终止»]
      { required := [.«变更时明示并通知不接受»] }] (sources := [4941])

-- 销号 · 卡账户终止注销或用户账号终止注销时，双方对应的效果为协议终止
def paragraph_5081 : Clause :=
  clause 5081 "9.2.3" "0d5e4330efe9daa1" [
    express .parties .effect .provider [.«协议终止»] { alternatives := [.«卡账户终止注销», .«用户账号终止注销»] },
    express .provider .noDuty .user [.«为本人或指定人保留披露对应账户资料»]
      { alternatives := [.«卡账户终止注销», .«用户账号终止注销»] }] (sources := [4941])

-- 裁量 · 发行人认定其他应终止情况时，双方对应的效果为协议终止
def paragraph_5162 : Clause :=
  clause 5162 "9.2.4" "bb74103627686be2" [
    express .parties .effect .provider [.«协议终止»]
      { required := [.«发行人认定其他应终止情况»] }] (sources := [4941])

-- 重大变化 · 履约中发生可能影响履行重大变化时，用户应及时书面通知
def paragraph_5198 : Clause :=
  clause 5198 "10.1" "bf29adebdfb70049" [
    express .user .duty .provider [.«及时书面通知»] { required := [.«履约中发生可能影响履行重大变化»] }]

-- 转让 · 排除对方书面同意时，双方不得部分或全部转让协议给第三人
def paragraph_5281 : Clause :=
  clause 5281 "10.2" "c70001037ab2235a" [
    express .parties .ban .provider [.«部分或全部转让协议给第三人»] { excluded := [.«对方书面同意»] }]

def agreement : Agreement where
  version := "alibaba-tmallsupermarket-cardpurchase-cn-6d468b00cd5de681"
  operator := "浙江天猫供应链管理有限公司"
  clauses := [
    paragraph_26, paragraph_110, paragraph_159, paragraph_309,
    paragraph_473, paragraph_584, paragraph_612, paragraph_650,
    paragraph_691, paragraph_736, paragraph_818, paragraph_1068,
    paragraph_1180, paragraph_1226, paragraph_1323, paragraph_1354,
    paragraph_1539, paragraph_1618, paragraph_1866, paragraph_1910,
    paragraph_1993, paragraph_2042, paragraph_2130, paragraph_2184,
    paragraph_2256, paragraph_2333, paragraph_2367, paragraph_2414,
    paragraph_2432, paragraph_2490, paragraph_2521, paragraph_2692,
    paragraph_2723, paragraph_2824, paragraph_2954, paragraph_3077,
    paragraph_3146, paragraph_3196, paragraph_3263, paragraph_3315,
    paragraph_3428, paragraph_3475, paragraph_3520, paragraph_3559,
    paragraph_3622, paragraph_3713, paragraph_3731, paragraph_3766,
    paragraph_3810, paragraph_3862, paragraph_3895, paragraph_3960,
    paragraph_4006, paragraph_4080, paragraph_4157, paragraph_4224,
    paragraph_4294, paragraph_4344, paragraph_4413, paragraph_4586,
    paragraph_4613, paragraph_4708, paragraph_4758, paragraph_4830,
    paragraph_4941, paragraph_4961, paragraph_5048, paragraph_5081,
    paragraph_5162, paragraph_5198, paragraph_5281]

end Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardPurchase.Observed20261220H6d468b00
