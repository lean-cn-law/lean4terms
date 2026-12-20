import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaReturns.Effective20260113H81c6d8ab

open Lean4Terms.Agreements

-- 阅读 · 用户应接受前阅读理解含免责限制条款
def paragraph_44 : Clause :=
  clause 44 "@44" "839801290e2ef72a" [
    express .user .duty .provider [.«接受前阅读理解含免责限制条款»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] }]

-- 接受 · 已按提示阅读点击同意且继续购票付款时，用户对应的效果为视为接受协议
def paragraph_156 : Clause :=
  clause 156 "@156" "264fc50f0b45dee0" [
    express .user .effect .provider [.«视为接受协议»] { required := [.«已按提示阅读点击同意», .«继续购票付款»] },
    express .user .duty .provider [.«立即停止后续操作»] { required := [.«不同意任一项»] }]

-- 目的 · 细化电影票退改服务规则
def paragraph_287 : Clause :=
  clause 287 "1" "50294faba3076c96" [] (reason := "细化电影票退改服务规则")

-- 范围 · 电影票已购且放映前，自身原因无法前往或不可抗力无法前往或拟调整安排时，双方对应的效果为适用退改协议
def paragraph_336 : Clause :=
  clause 336 "2" "c4fa59c8131485b8" [
    express .parties .effect .provider [.«适用退改协议»]
      { required := [.«电影票已购», .«放映前»],
        alternatives := [.«自身原因无法前往», .«不可抗力无法前往», .«拟调整安排»] }]

-- 定义 · 平台对应的效果为退改签服务限符合协议和影院规则者
def paragraph_391 : Clause :=
  clause 391 "3" "2954d33e1f7050e7" [
    express .provider .effect .user [.«退改签服务限符合协议和影院规则者»]] (needs := ["影院规则"])

-- 定义 · 排除另有约定时，双方对应的效果为定义同主协议
def paragraph_452 : Clause :=
  clause 452 "4" "4c106310026ef8d9" [
    express .parties .effect .provider [.«定义同主协议»]
      { excluded := [.«另有约定»] }]
    (needs := ["淘票票用户服务协议@ATPQ"])

-- 平台 · 平台对应的效果为提供独立交易场所撮合及信息服务
def paragraph_501 : Clause :=
  clause 501 "1@501" "1d75233b5a3efe79" [
    express .provider .effect .user [.«提供独立交易场所撮合及信息服务»]]

-- 自助 · 电影票已购且不能前往或需改期且影院规定时限内且符合影院政策且符合本协议条件，排除已取票时，平台应提供线上自助退票服务
def paragraph_587 : Clause :=
  clause 587 "2@587" "3ad1c27e50b65031" [
    express .provider .duty .user [.«提供线上自助退票服务»]
      { required := [.«电影票已购», .«不能前往或需改期», .«影院规定时限内», .«符合影院政策», .«符合本协议条件»],
        excluded := [.«已取票»] },
    express .provider .duty .user [.«提供线上自助改签服务»]
      { required := [.«电影票已购», .«不能前往或需改期», .«影院规定时限内», .«符合影院政策», .«符合本协议条件»],
        excluded := [.«已取票», .«淘票票微信小程序», .«淘票票抖音小程序»] },
    express .provider .effect .user [.«暂不支持线上改签»] { alternatives := [.«淘票票微信小程序», .«淘票票抖音小程序»] },
    express .user .advice .provider [.«咨询客服处理改签»]
      { required := [.«需改签», .«符合影院政策»],
        alternatives := [.«淘票票微信小程序», .«淘票票抖音小程序»] }]
    (needs := ["影院规则"])

-- 标记 · 影院可退标记，排除特殊场次不退时，第三方对应的效果为支持退票
def paragraph_755 : Clause :=
  clause 755 "3@755" "5f99464235f68e8d" [
    express .external .effect .provider [.«支持退票»]
      { required := [.«影院可退标记»],
        excluded := [.«特殊场次不退»] },
    express .external .effect .provider [.«支持改签»]
      { required := [.«影院可改标记»],
        excluded := [.«特殊场次不改»] },
    express .external .possibility .provider [.«特殊场次不支持退改»] { required := [.«影院要求»] },
    express .user .duty .provider [.«下单页查看再决定»]] (needs := ["退改签详情"])

-- 流程 · 使用退改时，用户应遵守平台流程与规则及影院规则
def paragraph_890 : Clause :=
  clause 890 "4@890" "060e0895348bb5df" [
    express .user .duty .provider [.«遵守平台流程与规则及影院规则»] { required := [.«使用退改»] },
    express .external .effect .provider [.«影院制定解释规则»],
    express .user .permission .external [.«咨询影院政策»]] (needs := ["确认订单页"])

-- 费用 · 使用退改且影院支持时，平台可能收取退改服务费
def paragraph_1070 : Clause :=
  clause 1070 "1@1070" "0d61f7b39e2e2917" [
    express .provider .possibility .user [.«收取退改服务费»] { required := [.«使用退改», .«影院支持»] },
    express .provider .priority .user [.«退改服务费»] (takesPriority := ["影院规则"]),
    express .user .advice .provider [.«查看退改签详情»]] (needs := ["影院规则"])

-- 次数 · 用户对应的效果为跨所有渠道每自然月快速自助退改各两次
def paragraph_1154 : Clause :=
  clause 1154 "2@1154" "bf3923312a06fd10" [
    express .user .effect .provider [.«跨所有渠道每自然月快速自助退改各两次»],
    express .provider .priority .user [.«会员升级权益»]
      { required := [.«淘麦VIP会员»] }
      (takesPriority := ["淘麦VIP中心"]),
    express .user .effect .provider [.«每月快速自助退票最多两次»] { required := [.«淘票票抖音小程序»] },
    express .user .permission .provider [.«请求客服协助沟通»]
      { alternatives := [.«快速退次数已超», .«快速改次数已超», .«超过渠道次数»] },
    express .provider .priority .user [.«超次退改»]
      { alternatives := [.«快速退次数已超», .«快速改次数已超», .«超过渠道次数»] }
      (takesPriority := ["影院规则"])]
    (needs := ["淘麦VIP中心", "影院规则"])

-- 跨端 · 同一淘票票账号时，用户对应的效果为跨渠道按同一用户合计月次数
def paragraph_1356 : Clause :=
  clause 1356 "3@1356" "3f8686d1ea718a77" [
    express .user .effect .provider [.«跨渠道按同一用户合计月次数»] { required := [.«同一淘票票账号»] },
    express .provider .priority .user [.«影院退改政策»]
      (takesPriority := ["各渠道具体政策"])]
    (needs := ["各渠道具体政策"])

-- 同人 · 任一身份关联信息相同或任一身份关联信息相似或标记形成批量信息或身份信息其他不真实有效或排查合理判断淘支账户同一实控人时，用户对应的效果为视为同一用户
def paragraph_1463 : Clause :=
  clause 1463 "4@1463" "2d38f2e77bd24efb" [
    express .user .effect .provider [.«视为同一用户»]
      { alternatives := [.«任一身份关联信息相同», .«任一身份关联信息相似», .«标记形成批量信息», .«身份信息其他不真实有效», .«排查合理判断淘支账户同一实控人»] }]

-- 时间 · 影院规定时限内，排除已取票时，平台对应的效果为具备退改时间取票前提
def paragraph_1601 : Clause :=
  clause 1601 "5" "cd5db033ae4245b0" [
    express .provider .effect .user [.«具备退改时间取票前提»]
      { required := [.«影院规定时限内»],
        excluded := [.«已取票»] },
    express .provider .priority .user [.«开场前退改期限»]
      (takesPriority := ["影院规则"])]
    (needs := ["影院规则", "退改签须知"])

-- 整单 · 快速自助时，平台对应的效果为快速自助限整单退改
def paragraph_1696 : Clause :=
  clause 1696 "6" "5a8d19553c0dd23c" [
    express .provider .effect .user [.«快速自助限整单退改»] { required := [.«快速自助»] },
    express .provider .effect .user [.«不支持单座退改»] { required := [.«快速自助», .«单座部分申请»] },
    express .user .permission .provider [.«重新下单»] { required := [.«退票后需重选场次影院»] }]

-- 优惠 · 确认退改时，用户可能失去优惠或活动资格
def paragraph_1763 : Clause :=
  clause 1763 "7" "db3464718811ebaf" [
    express .user .possibility .provider [.«失去优惠或活动资格»] { required := [.«确认退改»] },
    express .user .effect .provider [.«仍计一次购票优惠»] { required := [.«退改后», .«原用影城卡特权»] },
    express .provider .effect .user [.«自动退回电影券代金券兑换券»] { required := [.«退改后», .«原用电影券代金券兑换券»] },
    express .provider .priority .user [.«其他优惠退回»]
      { required := [.«退改后», .«原用支付宝银行优惠»] }
      (takesPriority := ["支付宝银行规则"])]
    (needs := ["支付宝银行规则"])

-- 不当行为 · 发现不正当退改时，平台有权取消后续退改资格、追究责任
def paragraph_1968 : Clause :=
  clause 1968 "8" "10cd6b28994d2fd6" [
    express .provider .power .user [.«取消后续退改资格», .«追究责任»] { required := [.«发现不正当退改»] }]

-- 应急 · 用户授权同意或法定范围时，平台可分析购票相关数据
def paragraph_2073 : Clause :=
  clause 2073 "9" "72dcfd087acb6f63" [
    express .provider .permission .user [.«分析购票相关数据»] { alternatives := [.«用户授权同意», .«法定范围»] },
    express .provider .power .user [.«启动应急预案», .«临时局部关闭退改», .«向主管机关报告»]
      { alternatives := [.«虚假购票场次», .«大量集中或恶意退改», .«其他异常购票情形»] }]
    (needs := ["淘票票隐私政策", "淘票票用户服务协议@ATPQ"])

-- 退回 · 退票成功，排除实付低于退票服务费时，平台应成功后七工作日内原路退实付减费至支付宝
def paragraph_2298 : Clause :=
  clause 2298 "1@2298" "a7923558cf4fb853" [
    express .provider .duty .user [.«成功后七工作日内原路退实付减费至支付宝»]
      { required := [.«退票成功»],
        excluded := [.«实付低于退票服务费»] },
    express .provider .effect .user [.«不支持退票»] { required := [.«实付低于退票服务费»] }]

-- 搭售 · 退票且原单同时开卡时，平台对应的效果为同单新开影城卡不可退
def paragraph_2395 : Clause :=
  clause 2395 "2@2395" "af7d069285078df5" [
    express .provider .effect .user [.«同单新开影城卡不可退»] { required := [.«退票», .«原单同时开卡»] },
    express .provider .duty .user [.«实付商品款随票款退支付宝»] { required := [.«退票», .«原单购买小食等»] }]

-- 改签 · 符合影院政策且符合本协议条件，排除已经改签或淘票票微信小程序或淘票票抖音小程序时，用户可每人每单快速自助改签一次
def paragraph_2483 : Clause :=
  clause 2483 "1@2483" "799be8f87ca35d7e" [
    express .user .permission .provider [.«每人每单快速自助改签一次»]
      { required := [.«符合影院政策», .«符合本协议条件»],
        excluded := [.«已经改签», .«淘票票微信小程序», .«淘票票抖音小程序»] },
    express .provider .effect .user [.«不支持再次改签或退票»] { required := [.«已经改签»] }] (sources := [587])

-- 差额 · 扣改签费后改签金额高于原实付时，用户应补交差额
def paragraph_2548 : Clause :=
  clause 2548 "2@2548" "d8b576cf9260fe10" [
    express .user .duty .provider [.«补交差额»] { required := [.«扣改签费后改签金额高于原实付»] },
    express .provider .duty .user [.«生效后七工作日内原路退差额到支付宝»]
      { required := [.«扣改签费后改签金额低于原实付», .«改签生效»] }]

-- 食品 · 改签且原单购买小食等，排除影院系统退商品时，平台对应的效果为保留商品不支持更换
def paragraph_2673 : Clause :=
  clause 2673 "3@2673" "b68b8a7a64add90e" [
    express .provider .effect .user [.«保留商品不支持更换»]
      { required := [.«改签», .«原单购买小食等»],
        excluded := [.«影院系统退商品»] },
    express .external .possibility .provider [.«商品退单»]
      { required := [.«改签», .«原单购买小食等», .«影院系统退商品»] },
    express .provider .effect .user [.«赠品收回不再赠送»]
      { required := [.«改签», .«原单附赠商品»] }]
    (needs := ["退改签须知"])

-- 咨询 · 用户可随时电话咨询退改问题
def paragraph_2804 : Clause :=
  clause 2804 "1@2804" "95a47a41537ce796" [
    express .user .permission .provider [.«随时电话咨询退改问题»],
    express .provider .effort .user [.«协助与影院沟通»] { required := [.«涉及影院规则»] },
    express .user .permission .external [.«咨询影院政策»] { required := [.«涉及影院规则»] }]

-- 修订 · 运营管理修订退改规则时，平台应提前七日公示
def paragraph_2906 : Clause :=
  clause 2906 "2@2906" "988a6f23e98dbb45" [
    express .provider .duty .user [.«提前七日公示»] { required := [.«运营管理修订退改规则»] },
    express .provider .noDuty .user [.«单独通知»] { required := [.«运营管理修订退改规则»] },
    express .user .permission .provider [.«立即停止使用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变动后继续用»] },
    express .user .advice .provider [.«及时查阅»]]

def agreement : Agreement where
  version := "alibaba-taopiaopiao-cinemareturns-cn-81c6d8ab9e90e792"
  operator := "上海淘票票影视文化有限公司"
  clauses := [
    paragraph_44, paragraph_156, paragraph_287, paragraph_336,
    paragraph_391, paragraph_452, paragraph_501, paragraph_587,
    paragraph_755, paragraph_890, paragraph_1070, paragraph_1154,
    paragraph_1356, paragraph_1463, paragraph_1601, paragraph_1696,
    paragraph_1763, paragraph_1968, paragraph_2073, paragraph_2298,
    paragraph_2395, paragraph_2483, paragraph_2548, paragraph_2673,
    paragraph_2804, paragraph_2906]

end Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaReturns.Effective20260113H81c6d8ab
