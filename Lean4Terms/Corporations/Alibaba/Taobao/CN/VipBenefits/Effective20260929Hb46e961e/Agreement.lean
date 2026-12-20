import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e

open Lean4Terms.Agreements

-- 生效 · 权益规则生效日期
def paragraph_24 : Clause :=
  clause 24 "@24" "66dabd8f427119e1" [] (reason := "权益规则生效日期")

-- 套餐 · 平台对应的效果为分生活购物全能年卡及购物月卡
def paragraph_54 : Clause :=
  clause 54 "(一)" "2909b2a03edae7a3" [
    express .provider .effect .user [.«分生活购物全能年卡及购物月卡»],
    express .provider .priority .user [.«开通时会员中心发布权益为准»]
      (takesPriority := ["权益概览"])]
    (needs := ["权益概览", "开通时会员中心"])

-- 生活 · 开通生活卡时，用户对应的效果为属生活年卡套餐
def paragraph_148 : Clause :=
  clause 148 "1" "9aacdfbc45ad4f2b" [
    express .user .effect .provider [.«属生活年卡套餐»] { required := [.«开通生活卡»] }] (sources := [54])

-- 折扣 · 开通生活卡时，用户对应的效果为包括折上九五折
def paragraph_154 : Clause :=
  clause 154 "①" "b0836136e92e650d" [
    express .user .effect .provider [.«包括折上九五折»] { required := [.«开通生活卡»] }] (sources := [148])

-- 联名 · 开通生活卡时，用户对应的效果为包括依页面视频音乐外卖等联名资格
def paragraph_164 : Clause :=
  clause 164 "②" "c0e765cd28bd8ae7" [
    express .user .effect .provider [.«包括依页面视频音乐外卖等联名资格»]
      { required := [.«开通生活卡»] }] (sources := [148])
    (needs := ["会员中心"])

-- 运费 · 开通生活卡时，用户对应的效果为包括退货包运费
def paragraph_215 : Clause :=
  clause 215 "③" "5da87b8d76759e45" [
    express .user .effect .provider [.«包括退货包运费»] { required := [.«开通生活卡»] }] (sources := [148])

-- 购物 · 开通购物年卡时，用户对应的效果为属购物年卡套餐
def paragraph_223 : Clause :=
  clause 223 "2" "32d2b88c4dcaf0f8" [
    express .user .effect .provider [.«属购物年卡套餐»] { required := [.«开通购物年卡»] }] (sources := [54])

-- 折扣 · 开通购物年卡时，用户对应的效果为包括折上九五折
def paragraph_229 : Clause :=
  clause 229 "①@229" "b0836136e92e650d" [
    express .user .effect .provider [.«包括折上九五折»] { required := [.«开通购物年卡»] }] (sources := [223])

-- 红包 · 开通购物年卡时，用户对应的效果为包括天天红包
def paragraph_239 : Clause :=
  clause 239 "②@239" "13620f18dfe7bf49" [
    express .user .effect .provider [.«包括天天红包»] { required := [.«开通购物年卡»] }] (sources := [223])

-- 运费 · 开通购物年卡时，用户对应的效果为包括退货包运费
def paragraph_245 : Clause :=
  clause 245 "③@245" "beeb0d30e5e5324d" [
    express .user .effect .provider [.«包括退货包运费»] { required := [.«开通购物年卡»] }] (sources := [223])

-- 保障 · 开通购物年卡时，用户对应的效果为包括售后保障包
def paragraph_252 : Clause :=
  clause 252 "④" "05476c8844f66c8a" [
    express .user .effect .provider [.«包括售后保障包»] { required := [.«开通购物年卡»] },
    express .provider .effect .user [.«新三包指天天红包运费及售后保障»]] (sources := [223])

-- 联名 · 开通购物年卡且会员中心列有联名会员时，用户对应的效果为包括联名会员
def paragraph_293 : Clause :=
  clause 293 "⑤" "5cbebc483d95d792" [
    express .user .effect .provider [.«包括联名会员»]
      { required := [.«开通购物年卡», .«会员中心列有联名会员»] }] (sources := [223])
    (needs := ["会员中心"])

-- 全能 · 开通全能卡时，用户对应的效果为属全能年卡套餐
def paragraph_326 : Clause :=
  clause 326 "3" "628f2ac05e0e8f0a" [
    express .user .effect .provider [.«属全能年卡套餐»] { required := [.«开通全能卡»] }] (sources := [54])

-- 折扣 · 开通全能卡时，用户对应的效果为包括折上九五折
def paragraph_332 : Clause :=
  clause 332 "①@332" "b0836136e92e650d" [
    express .user .effect .provider [.«包括折上九五折»] { required := [.«开通全能卡»] }] (sources := [326])

-- 联名 · 开通全能卡时，用户对应的效果为包括依页面视频音乐外卖等联名资格
def paragraph_342 : Clause :=
  clause 342 "②@342" "d99ee843f169ffb7" [
    express .user .effect .provider [.«包括依页面视频音乐外卖等联名资格»]
      { required := [.«开通全能卡»] }] (sources := [326])
    (needs := ["会员中心"])

-- 红包 · 开通全能卡时，用户对应的效果为包括天天红包
def paragraph_393 : Clause :=
  clause 393 "③@393" "6f1dbbbce3536dd3" [
    express .user .effect .provider [.«包括天天红包»] { required := [.«开通全能卡»] }] (sources := [326])

-- 运费 · 开通全能卡时，用户对应的效果为包括退货包运费
def paragraph_399 : Clause :=
  clause 399 "④@399" "1063a58daf13306f" [
    express .user .effect .provider [.«包括退货包运费»] { required := [.«开通全能卡»] }] (sources := [326])

-- 保障 · 开通全能卡时，用户对应的效果为包括售后保障包
def paragraph_406 : Clause :=
  clause 406 "⑤@406" "051036267e2cb1c4" [
    express .user .effect .provider [.«包括售后保障包»] { required := [.«开通全能卡»] }] (sources := [326])

-- 口径 · 排除另行说明时，平台对应的效果为购物卡指年卡
def paragraph_414 : Clause :=
  clause 414 "4" "74fe9962b4e17392" [
    express .provider .effect .user [.«购物卡指年卡»] { excluded := [.«另行说明»] },
    express .provider .effect .user [.«月卡依文末购物月卡规则»]] (sources := [54])

-- 年限 · 已开通且属于年卡时，平台对应的效果为开通当日起算三百六十五天
def paragraph_487 : Clause :=
  clause 487 "4.(二)" "73bc651f73638bff" [
    express .provider .effect .user [.«开通当日起算三百六十五天»] { required := [.«已开通», .«属于年卡»] },
    express .provider .possibility .user [.«单项权益设特殊效期»],
    express .provider .priority .user [.«按权益规则确定特殊效期»]
      { required := [.«有权益特殊效期规则»] }
      (takesPriority := ["会员通用期间"])]
    (needs := ["会员通用期间", "权益使用规则"])

-- 试点 · 购物月卡测试期时，用户对应的效果为仅部分受邀者可试开
def paragraph_607 : Clause :=
  clause 607 "@607" "2f11eea69b580603" [
    express .user .effect .provider [.«仅部分受邀者可试开»] { required := [.«购物月卡测试期»] }]

-- 选择 · 符合开通条件时，用户可选择任一年卡套餐
def paragraph_649 : Clause :=
  clause 649 "2@649" "4a7d61a2658dedd6" [
    express .user .permission .provider [.«选择任一年卡套餐»] { required := [.«符合开通条件»] }]

-- 升级 · 服务有效期内，排除购物月卡体验卡，开通生活卡或开通购物年卡或开通购物月卡时，用户可依页面补差价升级
def paragraph_699 : Clause :=
  clause 699 "3@699" "0e815e7ff32f062c" [
    express .user .permission .provider [.«依页面补差价升级»]
      { required := [.«服务有效期内»],
        excluded := [.«购物月卡体验卡»],
        alternatives := [.«开通生活卡», .«开通购物年卡», .«开通购物月卡»] },
    express .provider .effect .user [.«新期限从原开通日起算», .«新权益自升级生效»] { required := [.«已升级»] },
    express .user .ban .provider [.«本年度有效期切回生活购物年卡或购物月卡»]
      { required := [.«已升级»] }]
    (needs := ["会员套餐升级规则@AVG"])

-- 切换 · 排除升级规则另定时，用户可按页面提前续费或开通自动续费
def paragraph_884 : Clause :=
  clause 884 "4@884" "6318142947380dbe" [
    express .user .permission .provider [.«按页面提前续费或开通自动续费»] { excluded := [.«升级规则另定»] },
    express .user .permission .provider [.«变更切换下一周期套餐»]
      { required := [.«下一周期未生效»],
        excluded := [.«升级规则另定»] },
    express .provider .effect .user [.«按原预续或自动续费选择续下期»]
      { excluded := [.«升级规则另定», .«主动切换», .«升级前已开自动续费»],
        alternatives := [.«已提前续费», .«已开自动续费»] },
    express .provider .effect .user [.«按升级后套餐续下期»]
      { required := [.«升级前已开自动续费», .«已升级»],
        excluded := [.«升级规则另定», .«主动切换»] }]
    (needs := ["会员套餐升级规则@AVG"])

-- 限制 · 下期续费已付或距本期到期二十四小时内时，平台对应的效果为暂不支持升级及切换下期套餐
def paragraph_1076 : Clause :=
  clause 1076 "5" "fd7ed8d714354346" [
    express .provider .effect .user [.«暂不支持升级及切换下期套餐»]
      { alternatives := [.«下期续费已付», .«距本期到期二十四小时内»] } (reading := .eitherLock),
    express .provider .effect .user [.«暂不支持升级及切换下期套餐»]
      { required := [.«下期续费已付», .«距本期到期二十四小时内»] } (reading := .bothLocks)]

-- 折扣 · 开通会员且支持商家或渠道且标识权益商品且满足折扣条件时，用户可享受折上九五折
def paragraph_1211 : Clause :=
  clause 1211 "@1211" "292569b73585564b" [
    express .user .permission .provider [.«享受折上九五折»]
      { required := [.«开通会员», .«支持商家或渠道», .«标识权益商品», .«满足折扣条件»] }]

-- 范围 · 平台对应的效果为支持商家内仍有新品秒杀定向等例外
def paragraph_1355 : Clause :=
  clause 1355 "@1355" "9a71637c5888ae80" [
    express .provider .effect .user [.«支持商家内仍有新品秒杀定向等例外»],
    express .user .advice .provider [.«注意标识»]]

-- 期限 · 平台对应的效果为折扣有效期等于对应套餐服务有效期
def paragraph_1445 : Clause :=
  clause 1445 "2(1)" "db9281177a959e79" [
    express .provider .effect .user [.«折扣有效期等于对应套餐服务有效期»]]

-- 限额 · 服务有效期内，排除部分共享月限额商品商家时，平台对应的效果为折扣总额无限制
def paragraph_1488 : Clause :=
  clause 1488 "2(2)" "b46e5e181e7af8b5" [
    express .provider .effect .user [.«折扣总额无限制»]
      { required := [.«服务有效期内»],
        excluded := [.«部分共享月限额商品商家»] },
    express .provider .effect .user [.«共用每月五百元上限»] { required := [.«服务有效期内», .«部分共享月限额商品商家»] },
    express .user .ban .provider [.«共享赠予该折扣», .«使用该折扣为他人付款»]]

-- 同时 · 用户对应的效果为可用折扣须同时满足下列条件
def paragraph_1586 : Clause :=
  clause 1586 "2(3)" "ea8275dc20b82929" [
    express .user .effect .provider [.«可用折扣须同时满足下列条件»]]

-- 商品 · 用户对应的效果为仅限指定渠道部分标识商品且受展示时间库存限制
def paragraph_1614 : Clause :=
  clause 1614 "①@1614" "5cd1f6398d126caa" [
    express .user .effect .provider [.«仅限指定渠道部分标识商品且受展示时间库存限制»]] (sources := [1586])
    (needs := ["商品详情页"])

-- 期限 · 用户对应的效果为须在会员服务有效期内
def paragraph_1741 : Clause :=
  clause 1741 "②@1741" "c590a82ae40a463b" [
    express .user .effect .provider [.«须在会员服务有效期内»]] (sources := [1586])

-- 动态 · 平台适用顺序为以订单确认页所示可用性金额及上限为准
def paragraph_1758 : Clause :=
  clause 1758 "②(4)" "011f238c5ef4b68e" [
    express .provider .priority .user [.«以订单确认页所示可用性金额及上限为准»] (takesPriority := ["一般折扣说明"]),
    express .user .advice .provider [.«查订单页面信息及标识»]] (needs := ["一般折扣说明", "订单确认页"])

-- 选择 · 买权益商品时，用户有权确认页选择是否使用
def paragraph_1896 : Clause :=
  clause 1896 "②(5)" "03658b24f21f7c75" [
    express .user .power .provider [.«确认页选择是否使用»] { required := [.«买权益商品»] }]

-- 预售 · 平台对应的效果为运费税费等非货款不打折
def paragraph_1938 : Clause :=
  clause 1938 "②(6)" "8ae4999acfb6e3b1" [
    express .provider .effect .user [.«运费税费等非货款不打折»],
    express .provider .effect .user [.«定金阶段不打折», .«尾款按含定金预售价计算»]
      { required := [.«预售权益商品»],
        excluded := [.«预售另约»] },
    express .provider .priority .user [.«适用活动另定»]
      { required := [.«预售权益商品», .«预售另约»] }
      (takesPriority := ["一般预售折扣"])]
    (needs := ["一般预售折扣", "预售活动规则"])

-- 计价 · 用折扣买权益商品时，平台对应的效果为按不含税运商品额减去全部优惠后金额的百分之九十五购买
def paragraph_2034 : Clause :=
  clause 2034 "②(7)" "798ff9b6d2aaf200" [
    express .provider .effect .user [.«按不含税运商品额减去全部优惠后金额的百分之九十五购买»] { required := [.«用折扣买权益商品»] }]

-- 付款 · 用户应下单后按正常交易时限付清
def paragraph_2174 : Clause :=
  clause 2174 "②(8)" "6495f093277c1011" [
    express .user .duty .provider [.«下单后按正常交易时限付清»],
    express .provider .effect .user [.«自动关闭订单»] { required := [.«逾期未付»] }] (needs := ["正常交易订单期限"])

-- 回补 · 买权益商品时，平台对应的效果为下单后扣减月度优惠额
def paragraph_2213 : Clause :=
  clause 2213 "②(9)" "ba1570cf55ad58a0" [
    express .provider .effect .user [.«下单后扣减月度优惠额»] { required := [.«买权益商品»] },
    express .provider .effect .user [.«回补扣减当月额度»] { required := [.«交易成功前已退款成功»] },
    express .provider .effect .user [.«不回补优惠额度»] { required := [.«交易成功后发起退款»] }]

-- 跨月 · 上月折扣交易成功且本月发起并完成退款时，平台对应的效果为回补扣减当月额度
def paragraph_2343 : Clause :=
  clause 2343 "②@2343" "ad1e2b1c3b14d142" [
    express .provider .effect .user [.«回补扣减当月额度»] { required := [.«上月折扣交易成功», .«本月发起并完成退款»] },
    express .provider .effect .user [.«原月额度已过期不能再用»] { required := [.«上月折扣交易成功», .«本月发起并完成退款»] }]

-- 排除 · 开通生活卡时，平台对应的效果为不含天天红包
def paragraph_2437 : Clause :=
  clause 2437 "1@2437" "54ab87f45aef9019" [
    express .provider .effect .user [.«不含天天红包»] { required := [.«开通生活卡»] }]

-- 红包 · 开通购物年卡或开通全能卡或开通购物月卡时，用户可支持渠道使用天天红包
def paragraph_2456 : Clause :=
  clause 2456 "1@2456" "fdcd159bd07d2425" [
    express .user .permission .provider [.«支持渠道使用天天红包»]
      { alternatives := [.«开通购物年卡», .«开通全能卡», .«开通购物月卡»] }]

-- 日额 · 有红包套餐且服务有效期内时，用户对应的效果为每天一个两元红包
def paragraph_2528 : Clause :=
  clause 2528 "2(1)@2528" "bf1095eb855542ff" [
    express .user .effect .provider [.«每天一个两元红包»] { required := [.«有红包套餐», .«服务有效期内»] },
    express .user .permission .provider [.«两应用实物购物满二元零一分用红包»]
      { required := [.«有红包套餐», .«服务有效期内», .«达到门槛»] }]

-- 发放 · 有红包套餐且服务有效期内时，平台对应的效果为每日零点自动发至卡券包
def paragraph_2654 : Clause :=
  clause 2654 "2(2)@2654" "6b82f872ff91357a" [
    express .provider .effect .user [.«每日零点自动发至卡券包»] { required := [.«有红包套餐», .«服务有效期内»] },
    express .user .permission .provider [.«经淘宝应用查看红包»]] (sources := [2528])

-- 限制 · 平台对应的效果为红包有效二十四小时、未用过期失效
def paragraph_2705 : Clause :=
  clause 2705 "2(3)@2705" "eb4c01bc71d24ec9" [
    express .provider .effect .user [.«红包有效二十四小时», .«未用过期失效»],
    express .user .ban .provider [.«提现转赠拆分红包», .«使用红包为他人付款»]]

-- 选择 · 用户有权确认页选择是否用红包
def paragraph_2755 : Clause :=
  clause 2755 "2(4)" "54f94fa6b9227d8e" [
    express .user .power .provider [.«确认页选择是否用红包»]]

-- 不适用 · 平台对应的效果为排除通用红包不支持的类目商品特殊交易及场景
def paragraph_2791 : Clause :=
  clause 2791 "2(5)" "a9a5eeb2668fef63" [
    express .provider .effect .user [.«排除通用红包不支持的类目商品特殊交易及场景»]]

-- 顺位 · 使用会员所得红包时，用户应遵守通用红包通用规则
def paragraph_2821 : Clause :=
  clause 2821 "①@2821" "156af6db5731ba75" [
    express .user .duty .provider [.«遵守通用红包通用规则»] { required := [.«使用会员所得红包»] },
    express .provider .priority .user [.«本规则优先»]
      { required := [.«与通用红包通用规则不一致»] }
      (takesPriority := ["通用红包通用规则"])] (sources := [2791])
    (needs := ["通用红包通用规则", "通用红包通用规则@AVP"])

-- 用途 · 用户可抵扣含税商品款
def paragraph_2884 : Clause :=
  clause 2884 "②@2884" "827bd735d3a27c20" [
    express .user .permission .provider [.«抵扣含税商品款»],
    express .user .ban .provider [.«抵扣运费运费险或服务费»]] (sources := [2791])

-- 排除 · 下列三组列举和平台综合判断
def paragraph_2924 : Clause :=
  clause 2924 "③@2924" "78d4eef74fa39d30" [] (sources := [2791]) (reason := "下列三组列举和平台综合判断")

-- 类目 · 网游或通信充值等虚拟类或景点票或投资贵金属或另列禁用类目时，平台对应的效果为不支持天天红包
def paragraph_2950 : Clause :=
  clause 2950 "③.A" "ba55c5211c736aa7" [
    express .provider .effect .user [.«不支持天天红包»]
      { alternatives := [.«网游或通信充值等虚拟类», .«景点票», .«投资贵金属», .«另列禁用类目»] }] (sources := [2924])
    (needs := ["禁用类目页面"])

-- 特殊 · 拍卖专用或二手数码或盒马闲鱼优品口碑饿了么或教育培训医疗健康休闲旅行或天猫零售线上线下或阿里云云市场或菜鸟驿站生活店或钉钉电商或装潢设计施工监理或全屋定制或新车二手车时，平台对应的效果为不支持天天红包
def paragraph_3057 : Clause :=
  clause 3057 "③.B" "8a883ed75c613b65" [
    express .provider .effect .user [.«不支持天天红包»]
      { alternatives := [.«拍卖专用或二手数码», .«盒马闲鱼优品口碑饿了么», .«教育培训医疗健康休闲旅行», .«天猫零售线上线下或阿里云云市场», .«菜鸟驿站生活店或钉钉电商», .«装潢设计施工监理或全屋定制», .«新车二手车»] }] (sources := [2924])

-- 交易 · 店铺违规限红包工具或二手拍卖秒杀或天猫国际代购或货到付款或无卡或游戏视频一键支付或影视会员或车秒贷或卖全球外部商户独立担保或淘宝买菜或指定淘鲜达类目时，平台对应的效果为不支持天天红包
def paragraph_3175 : Clause :=
  clause 3175 "③.C" "1c602397a6d99b86" [
    express .provider .effect .user [.«不支持天天红包»]
      { alternatives := [.«店铺违规限红包工具», .«二手拍卖秒杀或天猫国际代购», .«货到付款», .«无卡或游戏视频一键支付», .«影视会员或车秒贷», .«卖全球外部商户独立担保», .«淘宝买菜或指定淘鲜达类目»] },
    express .provider .effect .user [.«不支持天天红包»]
      { required := [.«多阶段付款»],
        excluded := [.«预售»] }] (sources := [2924])

-- 综合 · 平台综合经营违规安全竞争等判断不支持时，平台对应的效果为不支持天天红包
def paragraph_3328 : Clause :=
  clause 3328 "③.D" "2d8ef9ca6b63d516" [
    express .provider .effect .user [.«不支持天天红包»]
      { required := [.«平台综合经营违规安全竞争等判断不支持»] }] (sources := [2924])

-- 退款 · 用红包订单退款时，平台适用顺序为退款页决定金额与红包面额
def paragraph_3387 : Clause :=
  clause 3387 "③(6)" "362eacc131b9f1f1" [
    express .provider .priority .user [.«退款页决定金额与红包面额»]
      { required := [.«用红包订单退款»] }
      (takesPriority := ["一般红包面额"]),
    express .provider .effect .user [.«仅原期内使用»] { required := [.«红包在原有效期内退回»] },
    express .provider .effect .user [.«原期限后一天内有效»] { required := [.«红包在原期限后一天内退回»] },
    express .provider .effect .user [.«红包直接失效»]
      { required := [.«红包超过原期限一天后退回»] }]
    (needs := ["一般红包面额", "消费者退款页"])

-- 异常 · 用户被建议正确合理使用红包
def paragraph_3528 : Clause :=
  clause 3528 "③(7)" "9bb9ec6f8635dc7f" [
    express .user .advice .provider [.«正确合理使用红包»],
    express .user .liability .provider [.«自担损失»] { required := [.«异常购买致个人损失»] },
    express .provider .disclaimer .user [.«个人损失»] { required := [.«异常购买致个人损失»] }]

-- 排除 · 开通生活卡时，平台对应的效果为不含售后保障包
def paragraph_3612 : Clause :=
  clause 3612 "1@3612" "54ab87f45aef9019" [
    express .provider .effect .user [.«不含售后保障包»] { required := [.«开通生活卡»] }]

-- 售后 · 有保障包套餐且淘宝天猫购物商品问题且已提供有效凭证且商家未积极解决时，用户可请求专属客服跟进
def paragraph_3631 : Clause :=
  clause 3631 "1@3631" "1970d95c0b0c2b95" [
    express .user .claim .provider [.«专属客服跟进»]
      { required := [.«有保障包套餐», .«淘宝天猫购物商品问题», .«已提供有效凭证», .«商家未积极解决»] },
    express .user .claim .provider [.«二十四小时内处理完结»]
      { required := [.«有保障包套餐», .«淘宝天猫购物商品问题», .«已提供有效凭证», .«商家未积极解决»],
        excluded := [.«特殊情形»] },
    express .provider .duty .user [.«核实后依情况提供保障»] { required := [.«有保障包套餐», .«客服审核属实»] }]

-- 举证 · 反馈破损缺件瑕疵质量不符假冒等问题时，用户应提供对应凭证
def paragraph_3778 : Clause :=
  clause 3778 "2(1)@3778" "a3af5c37cab83796" [
    express .user .duty .provider [.«提供对应凭证»] { required := [.«反馈破损缺件瑕疵质量不符假冒等问题»] }]

-- 图片 · 反馈破损缺件瑕疵质量不符假冒等问题时，用户应提供实物照片
def paragraph_3847 : Clause :=
  clause 3847 "①@3847" "01e2519d8a895a4c" [
    express .user .duty .provider [.«提供实物照片»]
      { required := [.«反馈破损缺件瑕疵质量不符假冒等问题»] }] (sources := [3778])

-- 原样 · 反馈破损缺件瑕疵质量不符假冒等问题时，用户应保持原始凭证
def paragraph_3867 : Clause :=
  clause 3867 "②@3867" "53a3cba6b2d7c696" [
    express .user .duty .provider [.«保持原始凭证»] { required := [.«反馈破损缺件瑕疵质量不符假冒等问题»] },
    express .provider .effect .user [.«视为无效凭证»] { required := [.«存在涂改增删编辑痕迹»] }] (sources := [3778])

-- 补证 · 反馈破损缺件瑕疵质量不符假冒等问题时，用户应提供判定解决所需其他有效凭证
def paragraph_3902 : Clause :=
  clause 3902 "③@3902" "6501b5bd86426711" [
    express .user .duty .provider [.«提供判定解决所需其他有效凭证»]
      { required := [.«反馈破损缺件瑕疵质量不符假冒等问题»] }] (sources := [3778])

-- 时限 · 平台对应的效果为主动识别买卖双方退款
def paragraph_3924 : Clause :=
  clause 3924 "③(2)" "0eb92409993f8071" [
    express .provider .effect .user [.«主动识别买卖双方退款»],
    express .provider .duty .user [.«二十四小时内跟进给结果»]
      { required := [.«有保障包套餐», .«商家未积极解决»],
        excluded := [.«特殊情形»] }]

-- 类目 · 个别特殊类目时，平台对应的效果为属时限例外
def paragraph_4004 : Clause :=
  clause 4004 "①@4004" "6265b4ced754becf" [
    express .provider .effect .user [.«属时限例外»] { required := [.«个别特殊类目»] }] (sources := [3924])

-- 场景 · 平台大促等特殊场景或天气等客观原因延长时效时，平台对应的效果为属时限例外
def paragraph_4012 : Clause :=
  clause 4012 "②@4012" "6df53ca47ff19d77" [
    express .provider .effect .user [.«属时限例外»]
      { alternatives := [.«平台大促等特殊场景», .«天气等客观原因延长时效»] }] (sources := [3924])

-- 实际 · 换修补发等无法二十四小时内实际解决时，平台对应的效果为属时限例外
def paragraph_4055 : Clause :=
  clause 4055 "③@4055" "bd358816c53cfe52" [
    express .provider .effect .user [.«属时限例外»]
      { required := [.«换修补发等无法二十四小时内实际解决»] }] (sources := [3924])

-- 救济 · 有保障包套餐且核实凭证有效，排除个别特殊类目或虚拟类目时，平台应依场景和争议规则提供仅退款或退货退款等
def paragraph_4083 : Clause :=
  clause 4083 "③(3)" "d39d8ed024eea25e" [
    express .provider .duty .user [.«依场景和争议规则提供仅退款或退货退款等»]
      { required := [.«有保障包套餐», .«核实凭证有效»],
        excluded := [.«个别特殊类目», .«虚拟类目»] }]
    (needs := ["争议处理规则"])

-- 取消 · 核实存在牟利恶意虚假或其他所列不诚信行为时，平台有权取消售后资格
def paragraph_4152 : Clause :=
  clause 4152 "③(4)" "87127a6cda942a70" [
    express .provider .power .user [.«取消售后资格»] { required := [.«核实存在牟利恶意虚假或其他所列不诚信行为»] }]

-- 补贴 · 开通会员且退换货且符合权益条件时，用户可限额内抵扣退换货运费
def paragraph_4258 : Clause :=
  clause 4258 "@4258" "aa2d2eee9a62c8c3" [
    express .user .permission .provider [.«限额内抵扣退换货运费»]
      { required := [.«开通会员», .«退换货», .«符合权益条件»] }]

-- 年度 · 属于年卡时，平台对应的效果为每单至多二十五每月至多五十每卡程至多二百八十八元
def paragraph_4355 : Clause :=
  clause 4355 "1(1)" "ee611f6098728e4f" [
    express .provider .effect .user [.«每单至多二十五每月至多五十每卡程至多二百八十八元»]
      { required := [.«属于年卡»] }] (sources := [4258])

-- 月额 · 开通购物月卡时，平台对应的效果为每月至多十八元
def paragraph_4416 : Clause :=
  clause 4416 "1(2)" "0fd5e859db524733" [
    express .provider .effect .user [.«每月至多十八元»] { required := [.«开通购物月卡»] }] (sources := [4258])

-- 取得 · 开通会员时，平台对应的效果为开通会员后自动生效
def paragraph_4450 : Clause :=
  clause 4450 "2(1)@4450" "43f6095f505a013d" [
    express .provider .effect .user [.«开通会员后自动生效»] { required := [.«开通会员»] },
    express .user .permission .provider [.«获取及使用退货运费权益»]
      { required := [.«服务有效期内»],
        excluded := [.«判为异常或风险用户»] }]

-- 记录 · 用户可经淘宝会员中心查看运费权益使用
def paragraph_4527 : Clause :=
  clause 4527 "2(2)@4527" "f2e7dc9a90e15ea8" [
    express .user .permission .provider [.«经淘宝会员中心查看运费权益使用»]]

-- 渠道 · 用户对应的效果为限淘宝天猫指定方式退换抵扣且排除特殊订单
def paragraph_4593 : Clause :=
  clause 4593 "3(1)" "a16961269a75bac5" [
    express .user .effect .provider [.«限淘宝天猫指定方式退换抵扣且排除特殊订单»]]

-- 上门 · 淘宝官方上门取件时，用户对应的效果为属运费指定方式
def paragraph_4667 : Clause :=
  clause 4667 "3(1)@4667" "17b64d623d8c2c4e" [
    express .user .effect .provider [.«属运费指定方式»] { required := [.«淘宝官方上门取件»] }] (sources := [4593])

-- 自寄 · 自行寄件且官方上门取件未覆盖时，用户对应的效果为属运费指定方式
def paragraph_4679 : Clause :=
  clause 4679 "3(2)" "d4af00a0532ffca1" [
    express .user .effect .provider [.«属运费指定方式»]
      { required := [.«自行寄件», .«官方上门取件未覆盖»] }] (sources := [4593])

-- 区域 · 列明境外地区官方退货时，用户对应的效果为属运费指定方式
def paragraph_4710 : Clause :=
  clause 4710 "3(3)" "20c37a287b9c369a" [
    express .user .effect .provider [.«属运费指定方式»]
      { required := [.«列明境外地区官方退货»] }] (sources := [4593])

-- 地区 · 列明境外地区官方退货时，平台对应的效果为含列明本地退及港跨境驿站台跨境超商、实际抵减按页面
def paragraph_4751 : Clause :=
  clause 4751 "@4751" "2375e56d48af3efa" [
    express .provider .effect .user [.«含列明本地退及港跨境驿站台跨境超商», .«实际抵减按页面»]
      { required := [.«列明境外地区官方退货»] },
    express .user .duty .provider [.«垫付后向客服申请»] { required := [.«列明五地收货», .«自寄退货»] },
    express .provider .effect .user [.«补贴以购物红包按所示期限发放»]
      { required := [.«列明五地收货», .«自寄退货», .«已获补贴»] }] (sources := [4710])
    (needs := ["地区服务页面"])

-- 叠加 · 有可叠加其他退货权益时，用户对应的效果为必须先用其他可叠加退货权益且仍有待支付运费
def paragraph_4972 : Clause :=
  clause 4972 "3(2)@4972" "4fcadc8baea8e15f" [
    express .user .effect .provider [.«必须先用其他可叠加退货权益且仍有待支付运费»]
      { required := [.«有可叠加其他退货权益»] }]
    (needs := ["其他权益及实际展示"])

-- 超额 · 超单次限额或超月限额或超年限额时，用户应自付超出部分
def paragraph_5067 : Clause :=
  clause 5067 "3(3)@5067" "46e7848ef20473ea" [
    express .user .duty .provider [.«自付超出部分»] { alternatives := [.«超单次限额», .«超月限额», .«超年限额»] }]

-- 额外 · 用户指定快递费用或增值升级费用时，平台对应的效果为不支持使用运费权益
def paragraph_5109 : Clause :=
  clause 5109 "3(4)" "d5c9e29b01859a4e" [
    express .provider .effect .user [.«不支持使用运费权益»] { alternatives := [.«用户指定快递费用», .«增值升级费用»] }]

-- 期间 · 用户对应的效果为运费支付须在退货发起后三个月内
def paragraph_5150 : Clause :=
  clause 5150 "3(5)" "698747769d357f27" [
    express .user .effect .provider [.«运费支付须在退货发起后三个月内»],
    express .user .permission .provider [.«自寄垫付后申请红包补贴»]
      { required := [.«官方上门取件未覆盖», .«自行寄件已垫付», .«发起退货三个月内申请»] },
    express .provider .effect .user [.«不支持自寄补贴»]
      { required := [.«自行寄件已垫付»],
        excluded := [.«发起退货三个月内申请»] }]

-- 周期 · 自行寄件已垫付时，用户应同会员周期进线申请
def paragraph_5314 : Clause :=
  clause 5314 "3(6)" "c8385598987f7405" [
    express .user .duty .provider [.«同会员周期进线申请»] { required := [.«自行寄件已垫付»] },
    express .provider .effect .user [.«不支持自寄补贴»]
      { required := [.«自行寄件已垫付»],
        excluded := [.«申请与退货发起同会员周期»] }]

-- 例示 · 适用所举周期和退货日时，用户对应的效果为所列八月末发起须九月一日深夜到期前进线出示付款凭证
def paragraph_5384 : Clause :=
  clause 5384 "@5384" "b86c829b602a8468" [
    express .user .effect .provider [.«所列八月末发起须九月一日深夜到期前进线出示付款凭证»]
      { required := [.«适用所举周期和退货日»] }] (sources := [5314])

-- 范围 · 平台对应的效果为只抵扣退货运费不含包装等附加费
def paragraph_5483 : Clause :=
  clause 5483 "3(7)" "5c6651adf0caa7dd" [
    express .provider .effect .user [.«只抵扣退货运费不含包装等附加费»]]

-- 服务方 · 符合上门协议相应条件且选择菜鸟裹裹时，第三方对应的效果为杭州菜鸟供应链实际提供上门服务
def paragraph_5524 : Clause :=
  clause 5524 "3(8)" "18f70e83da3a107b" [
    express .external .effect .user [.«杭州菜鸟供应链实际提供上门服务»] { required := [.«符合上门协议相应条件», .«选择菜鸟裹裹»] },
    express .external .effect .user [.«淘天物流科技实际提供上门服务»]
      { required := [.«符合上门协议相应条件», .«选择淘宝平台上门»] },
    express .user .permission .provider [.«按页填单预约保价选增值预估下单评价»] { required := [.«选择上门服务»] },
    express .user .permission .provider [.«在线支付服务费»] { required := [.«选择上门服务», .«承接确认揽收»] },
    express .external .power .user [.«实际提供人按页面调整服务»]] (needs := ["上门取件物流综合服务协议@ACN", "退货上门取件服务协议"])

-- 履约 · 使用上门取件时，用户对应的效果为与对应物流方签约并按上门协议处理赔付禁限等
def paragraph_5850 : Clause :=
  clause 5850 "3(9)" "21b261f8093dbf99" [
    express .user .effect .provider [.«与对应物流方签约并按上门协议处理赔付禁限等»] { required := [.«使用上门取件»] },
    express .provider .priority .user [.«实际服务时签署内容优先»]
      { required := [.«使用上门取件», .«上门协议有变化»] }
      (takesPriority := ["此前上门约定"])]
    (needs := ["此前上门约定", "上门取件物流综合服务协议@ACN", "退货上门取件服务协议"])

-- 支付 · 平台适用顺序为以运费支付页抵扣信息为准
def paragraph_6026 : Clause :=
  clause 6026 "3(10)" "9d57e441aa833553" [
    express .provider .priority .user [.«以运费支付页抵扣信息为准»] (takesPriority := ["一般可用性"]),
    express .user .duty .provider [.«支付前核对», .«及时付运费»],
    express .user .permission .provider [.«联系客服核实»] { required := [.«无法使用»] },
    express .provider .effect .user [.«不可再使用运费权益»]
      { required := [.«付款时失去会员身份»] }]
    (needs := ["一般可用性", "支付运费页面"])

-- 计算 · 选择上门服务时，平台对应的效果为系统自动计算合格抵扣按页面金额
def paragraph_6145 : Clause :=
  clause 6145 "3(11)" "325cf44d450ffa1d" [
    express .provider .effect .user [.«系统自动计算合格抵扣按页面金额»]
      { required := [.«选择上门服务»] }]
    (needs := ["抵扣页面"])

-- 处分 · 用户不得提现折现转赠运费权益、用运费权益替他人付款
def paragraph_6195 : Clause :=
  clause 6195 "3(12)" "f44f09132f046b87" [
    express .user .ban .provider [.«提现折现转赠运费权益», .«用运费权益替他人付款»]]

-- 商责 · 因商家责任退货时，用户可联系商家或客服
def paragraph_6235 : Clause :=
  clause 6235 "3(13)" "e7a0365a5daf2c8e" [
    express .user .permission .provider [.«联系商家或客服»] { required := [.«因商家责任退货»] },
    express .provider .effect .user [.«不支持使用运费权益»] { required := [.«因商家责任退货»] }]

-- 订单 · 平台对应的效果为限淘宝天猫普通交易订单
def paragraph_6276 : Clause :=
  clause 6276 "3(14)" "aa24abdc3ca3be2e" [
    express .provider .effect .user [.«限淘宝天猫普通交易订单»],
    express .provider .effect .user [.«不支持使用运费权益»]
      { alternatives := [.«飞猪饿了么一六八八盒马闲鱼阿里拍卖等其他平台», .«淘鲜达或送礼物等特殊场景»] },
    express .provider .effect .user [.«不支持使用运费权益»]
      { excluded := [.«列明五地收货»],
        alternatives := [.«大陆境外发货», .«大陆境外收货»] },
    express .provider .possibility .user [.«支持使用运费权益»] { required := [.«列明五地收货», .«退货»] },
    express .provider .priority .user [.«按运费支付页抵扣信息为准»] (takesPriority := ["订单类别说明"]),
    express .provider .priority .user [.«天猫超市另约优先»]
      { required := [.«天猫超市退货另约»] }
      (takesPriority := ["通用运费补贴"])]
    (needs := ["订单类别说明", "通用运费补贴", "超市退货权益另约", "支付运费页面"])

-- 场景 · 平台对应的效果为仅支持退货换货
def paragraph_6477 : Clause :=
  clause 6477 "3(15)" "9c15d5d56b3320df" [
    express .provider .effect .user [.«仅支持退货换货»],
    express .provider .effect .user [.«不支持使用运费权益»] { required := [.«维修»] }]

-- 自寄 · 自行寄件已垫付且官方上门取件未覆盖且符合权益条件时，用户可联络专属客服提供凭证
def paragraph_6512 : Clause :=
  clause 6512 "3(16)" "64a1d3d8357dbf3c" [
    express .user .permission .provider [.«联络专属客服提供凭证»]
      { required := [.«自行寄件已垫付», .«官方上门取件未覆盖», .«符合权益条件»] },
    express .provider .duty .user [.«以购物红包返还垫付运费并以展示为期»]
      { required := [.«自行寄件已垫付», .«官方上门取件未覆盖», .«符合权益条件», .«核实完毕»] }] (sources := [4679, 5150, 5314])
    (needs := ["红包页面"])

-- 申请 · 排除淘宝或天猫应用内发起退换时，平台对应的效果为不支持使用运费权益
def paragraph_6661 : Clause :=
  clause 6661 "3(17)" "281c017f169189f7" [
    express .provider .effect .user [.«不支持使用运费权益»] { excluded := [.«淘宝或天猫应用内发起退换»] },
    express .provider .effect .user [.«不支持使用运费权益»] { excluded := [.«符合权益条件»] }]

-- 周期 · 属于年卡且月度用完且年度尚有额度时，平台对应的效果为次月额度自动生效
def paragraph_6724 : Clause :=
  clause 6724 "3(18)" "7c3f240b167b8e70" [
    express .provider .effect .user [.«次月额度自动生效»] { required := [.«属于年卡», .«月度用完», .«年度尚有额度»] },
    express .provider .effect .user [.«月按三十一天末月二十四天合计三百六十五天»] { required := [.«属于年卡»] },
    express .provider .effect .user [.«运费权益周期与月卡服务期一致»] { required := [.«开通购物月卡»] },
    express .user .permission .provider [.«会员中心查看周期额度»]]

-- 升级 · 从购物月卡升级到年卡时，平台对应的效果为从年卡全年及首月额度扣除月卡已用额度
def paragraph_6896 : Clause :=
  clause 6896 "3(19)" "7964053c18d14278" [
    express .provider .effect .user [.«从年卡全年及首月额度扣除月卡已用额度»] { required := [.«从购物月卡升级到年卡»] }]

-- 调整 · 平台可能不定期新增优惠
def paragraph_6982 : Clause :=
  clause 6982 "3(20)" "b137df69d83e3597" [
    express .provider .possibility .user [.«不定期新增优惠»],
    express .provider .priority .user [.«依会员中心或订单页面确定内容规则»]
      (takesPriority := ["通常优惠说明"])]
    (needs := ["通常优惠说明", "会员中心和订单页"])

-- 诚信 · 用户应获取使用遵守公平诚信
def paragraph_7046 : Clause :=
  clause 7046 "1@7046" "e9d0f55348547cc7" [
    express .user .duty .provider [.«获取使用遵守公平诚信»],
    express .user .ban .provider [.«损害淘宝或其他用户合法权益»]]

-- 活动 · 用户不得不正当或失信参与活动包括作弊
def paragraph_7112 : Clause :=
  clause 7112 "1(1)@7112" "a2dacbd91435647c" [
    express .user .ban .provider [.«不正当或失信参与活动包括作弊»]] (sources := [7046])

-- 交易 · 用户不得不正当或失信达成交易包括虚假交易
def paragraph_7207 : Clause :=
  clause 7207 "1(2)@7207" "429620857fc68d7c" [
    express .user .ban .provider [.«不正当或失信达成交易包括虚假交易»]] (sources := [7046])

-- 获利 · 用户不得非个人或家庭合理消费、利用权益为他人取得商品服务并获利
def paragraph_7314 : Clause :=
  clause 7314 "1(3)" "10c512cd018ea866" [
    express .user .ban .provider [.«非个人或家庭合理消费», .«利用权益为他人取得商品服务并获利»]] (sources := [7046])

-- 退货 · 欠缺交易意愿时，用户不得恶意购买退货多次退款或重复退换等
def paragraph_7355 : Clause :=
  clause 7355 "1(4)" "24d42891dad69b87" [
    express .user .ban .provider [.«恶意购买退货多次退款或重复退换等»]
      { required := [.«欠缺交易意愿»] }] (sources := [7046])

-- 滥用 · 用户不得变卖转让出借权益、短时异常频率消耗
def paragraph_7419 : Clause :=
  clause 7419 "1(5)" "871350a0c9d4a75f" [
    express .user .ban .provider [.«变卖转让出借权益», .«短时异常频率消耗»],
    express .user .ban .provider [.«以多个淘宝账号取得使用权益»] { required := [.«同一用户»] },
    express .provider .effect .user [.«认定同一用户»]
      { alternatives := [.«任一身份行为字段相同», .«任一身份行为字段相似», .«标记批量分析多项相似或相同»] }] (sources := [7046])

-- 其他 · 用户不得其他违反公平诚信及平台约定行为
def paragraph_7645 : Clause :=
  clause 7645 "1(6)" "5ac1581a24898231" [
    express .user .ban .provider [.«其他违反公平诚信及平台约定行为»]] (sources := [7046])

-- 风控 · 平台有权经风控和大数据综合分析判定所列不当行为
def paragraph_7674 : Clause :=
  clause 7674 "1@7674" "f64f2a62329d289a" [
    express .provider .power .user [.«经风控和大数据综合分析判定所列不当行为»]] (sources := [7046])

-- 处置 · 合理判定现有或曾有不当行为时，平台有权取消申请资格、终止或中止服务、取消或撤回已取用权益含撤销交易
def paragraph_7763 : Clause :=
  clause 7763 "1@7763" "d8bb3a7473945be8" [
    express .provider .power .user [.«取消申请资格», .«终止或中止服务», .«取消或撤回已取用权益含撤销交易»]
      { required := [.«合理判定现有或曾有不当行为»] }] (sources := [7046])

-- 退款 · 因用户不当行为采取处理措施时，平台对应的效果为不予退还已付会员费
def paragraph_7902 : Clause :=
  clause 7902 "1@7902" "a0e755c4d1fe5c62" [
    express .provider .effect .user [.«不予退还已付会员费»] { required := [.«因用户不当行为采取处理措施»] },
    express .provider .noDuty .user [.«就此赔偿或补偿»]
      { required := [.«因用户不当行为采取处理措施»] }] (sources := [7763])

-- 临时 · 淘宝已提前公示，不可抗力或情势变更时，平台对应的效果为服务或权益临时中止或终止
def paragraph_7961 : Clause :=
  clause 7961 "2@7961" "2112503e33047a8c" [
    express .provider .effect .user [.«服务或权益临时中止或终止»]
      { required := [.«淘宝已提前公示»],
        alternatives := [.«不可抗力», .«情势变更»] },
    express .provider .power .user [.«依法主张免责»]
      { required := [.«淘宝已提前公示»],
        alternatives := [.«不可抗力», .«情势变更»] }]

-- 联名 · 平台对应的效果为持续更新权益
def paragraph_8082 : Clause :=
  clause 8082 "3@8082" "4ee014703ca764cc" [
    express .provider .effect .user [.«持续更新权益»],
    express .provider .power .user [.«按更新调整规则»] { required := [.«法律允许范围»] },
    express .provider .duty .user [.«在会员中心公布或适时通知»] { required := [.«规则调整»] },
    express .provider .priority .user [.«依页面及实际提供人规则协议»]
      { required := [.«本规则未明确»] }
      (takesPriority := ["本规则未尽事项"]),
    express .user .duty .provider [.«先了解内容及获取使用规则»] { required := [.«获取使用联名权益前»] },
    express .provider .disclaimer .user [.«第三方会员服务»] { alternatives := [.«购买联合会员», .«购买会员获第三方服务»] },
    express .external .effect .user [.«由第三方执行解释自身权益使用收费规则»],
    express .user .permission .external [.«到三方平台查规则»]] (needs := ["本规则未尽事项", "会员中心页面", "实际权益提供方规则"])

-- 身份 · 失去会员身份时，平台对应的效果为同步失去会员权益
def paragraph_8448 : Clause :=
  clause 8448 "3@8448" "7dccf322081035f4" [
    express .provider .effect .user [.«同步失去会员权益»] { required := [.«失去会员身份»] }]

-- 其他 · 获取使用会员权益时，用户应同时遵守天猫官方营销通用用户规则
def paragraph_8537 : Clause :=
  clause 8537 "5@8537" "322cc6aba92d0844" [
    express .user .duty .provider [.«同时遵守天猫官方营销通用用户规则»]
      { required := [.«获取使用会员权益»] }]
    (needs := ["天猫官方营销活动通用用户规则@AVU"])

-- 活动 · 平台对应的效果为二零二四年四月二十日起分批上线限时活动
def paragraph_8659 : Clause :=
  clause 8659 "@8659" "f8bceab52ebbc7a2" [
    express .provider .effect .user [.«二零二四年四月二十日起分批上线限时活动»]] (needs := ["活动公告"])

-- 邀请 · 平台对应的效果为测试期受邀限普通或体验一种按开卡页面确定
def paragraph_8741 : Clause :=
  clause 8741 "@8741" "e37e4317acc5f585" [
    express .provider .effect .user [.«测试期受邀限普通或体验一种按开卡页面确定»]] (needs := ["开卡页面"])

-- 体验 · 购物月卡体验卡时，用户对应的效果为体验首月三十一天后自动续购物年卡
def paragraph_8819 : Clause :=
  clause 8819 "@8819" "55c01ef8dc125a65" [
    express .user .effect .provider [.«体验首月三十一天后自动续购物年卡»]
      { required := [.«购物月卡体验卡»] }]
    (needs := ["续费协议@AVR"])

-- 开通 · 被邀请且符合开通条件时，用户可按列明路径访问开通
def paragraph_8907 : Clause :=
  clause 8907 "@8907" "525d017980d6ceea" [
    express .user .permission .provider [.«按列明路径访问开通»] { required := [.«被邀请», .«符合开通条件»] }]

-- 淘宝 · 被邀请且符合开通条件时，用户可从淘宝我的淘宝会员中心进入
def paragraph_8949 : Clause :=
  clause 8949 "@8949" "586b1bd2dff8ff45" [
    express .user .permission .provider [.«从淘宝我的淘宝会员中心进入»]
      { required := [.«被邀请», .«符合开通条件»] }] (sources := [8907])

-- 天猫 · 被邀请且符合开通条件时，用户可从天猫我会员中心进入
def paragraph_8972 : Clause :=
  clause 8972 "@8972" "61b956cbbc2d8df2" [
    express .user .permission .provider [.«从天猫我会员中心进入»]
      { required := [.«被邀请», .«符合开通条件»] }] (sources := [8907])

-- 签约 · 开通月卡时，用户应先读开通相关协议权益规则及本规则
def paragraph_8993 : Clause :=
  clause 8993 "@8993" "3a31936d159a46a8" [
    express .user .duty .provider [.«先读开通相关协议权益规则及本规则»] { required := [.«开通月卡»] },
    express .user .permission .provider [.«咨询淘宝客服»]
      { required := [.«疑问»] }]
    (needs := ["会员服务协议@AVY", "自动续费服务协议@AVR"])

-- 期间 · 首次开通时，平台对应的效果为首开次日起算三十一天
def paragraph_9100 : Clause :=
  clause 9100 "@9100" "5f24712536c69c93" [
    express .provider .effect .user [.«首开次日起算三十一天»] { required := [.«首次开通»] },
    express .provider .effect .user [.«自动续费扣费次日起算三十一天»] { required := [.«自动续费成功»] },
    express .provider .effect .user [.«首月后依所签续费约定续开购物年卡»]
      { required := [.«购物月卡体验卡», .«首月体验完成»] }]
    (needs := ["续费协议@AVR"])

-- 月卡 · 购物月卡有效期内时，用户可享受折上九五折、天天红包、售后保障包、退货包运费
def paragraph_9273 : Clause :=
  clause 9273 "@9273" "ce870194e72cc74e" [
    express .user .permission .provider [.«享受折上九五折», .«天天红包», .«售后保障包», .«退货包运费»]
      { required := [.«购物月卡有效期内»] }]

-- 关系 · 双方对应的效果为文末月卡规则补充并纳入会员权益规则
def paragraph_9370 : Clause :=
  clause 9370 "1@9370" "099db8627be9f7a3" [
    express .parties .effect .provider [.«文末月卡规则补充并纳入会员权益规则»],
    express .user .duty .provider [.«同时遵守会员权益规则»] { required := [.«使用或获取月卡权益»] }]

-- 酒店 · 购物月卡用户且适用所列酒店权益时，用户对应的效果为首次开卡后三百六十五天内仅一次申领机会
def paragraph_9471 : Clause :=
  clause 9471 "2@9471" "ec4b21a6f9adba23" [
    express .user .effect .provider [.«首次开卡后三百六十五天内仅一次申领机会»]
      { required := [.«购物月卡用户», .«适用所列酒店权益»] }]

def agreement : Agreement where
  version := "alibaba-taobao-vipbenefits-cn-b46e961e78445faf"
  operator := "淘宝为会员权益规则所称平台，物流、联名及其他具体权益另核实际提供人"
  clauses := [
    paragraph_24, paragraph_54, paragraph_148, paragraph_154,
    paragraph_164, paragraph_215, paragraph_223, paragraph_229,
    paragraph_239, paragraph_245, paragraph_252, paragraph_293,
    paragraph_326, paragraph_332, paragraph_342, paragraph_393,
    paragraph_399, paragraph_406, paragraph_414, paragraph_487,
    paragraph_607, paragraph_649, paragraph_699, paragraph_884,
    paragraph_1076, paragraph_1211, paragraph_1355, paragraph_1445,
    paragraph_1488, paragraph_1586, paragraph_1614, paragraph_1741,
    paragraph_1758, paragraph_1896, paragraph_1938, paragraph_2034,
    paragraph_2174, paragraph_2213, paragraph_2343, paragraph_2437,
    paragraph_2456, paragraph_2528, paragraph_2654, paragraph_2705,
    paragraph_2755, paragraph_2791, paragraph_2821, paragraph_2884,
    paragraph_2924, paragraph_2950, paragraph_3057, paragraph_3175,
    paragraph_3328, paragraph_3387, paragraph_3528, paragraph_3612,
    paragraph_3631, paragraph_3778, paragraph_3847, paragraph_3867,
    paragraph_3902, paragraph_3924, paragraph_4004, paragraph_4012,
    paragraph_4055, paragraph_4083, paragraph_4152, paragraph_4258,
    paragraph_4355, paragraph_4416, paragraph_4450, paragraph_4527,
    paragraph_4593, paragraph_4667, paragraph_4679, paragraph_4710,
    paragraph_4751, paragraph_4972, paragraph_5067, paragraph_5109,
    paragraph_5150, paragraph_5314, paragraph_5384, paragraph_5483,
    paragraph_5524, paragraph_5850, paragraph_6026, paragraph_6145,
    paragraph_6195, paragraph_6235, paragraph_6276, paragraph_6477,
    paragraph_6512, paragraph_6661, paragraph_6724, paragraph_6896,
    paragraph_6982, paragraph_7046, paragraph_7112, paragraph_7207,
    paragraph_7314, paragraph_7355, paragraph_7419, paragraph_7645,
    paragraph_7674, paragraph_7763, paragraph_7902, paragraph_7961,
    paragraph_8082, paragraph_8448, paragraph_8537, paragraph_8659,
    paragraph_8741, paragraph_8819, paragraph_8907, paragraph_8949,
    paragraph_8972, paragraph_8993, paragraph_9100, paragraph_9273,
    paragraph_9370, paragraph_9471]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e
