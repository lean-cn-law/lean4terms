import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Tmall.CN.UniversalCoupons.Observed20261220H484620df

open Lean4Terms.Agreements

-- 定义 · 获通用红包时，用户可无门槛购物抵扣红包面额
def paragraph_157 : Clause :=
  clause 157 "@157" "3dfed0c07f9fd18b" [
    express .user .permission .provider [.«无门槛购物抵扣红包面额»] { required := [.«获通用红包»] }]

-- 平台 · 用户对应的效果为限指定客户端及指定平台实物购物
def paragraph_230 : Clause :=
  clause 230 "1" "2f2aee4e9c290410" [
    express .user .effect .provider [.«限指定客户端及指定平台实物购物»],
    express .provider .priority .user [.«依发放规则及券面确定平台客户端»]
      (takesPriority := ["一般范围"])]
    (needs := ["一般范围", "发放规则及券面", "第四条排除项"])

-- 期限 · 平台适用顺序为券面决定有效期
def paragraph_326 : Clause :=
  clause 326 "2" "383792e764b2f259" [
    express .provider .priority .user [.«券面决定有效期»]
      (takesPriority := ["一般期限"])]
    (needs := ["一般期限", "券面"])

-- 组合 · 用户可拆分红包多次使用、叠加红包
def paragraph_359 : Clause :=
  clause 359 "3" "2e036ceea20a28ca" [
    express .user .permission .provider [.«拆分红包多次使用», .«叠加红包»],
    express .provider .effect .user [.«叠加上限十个»] { excluded := [.«拥堵临时调限»] },
    express .provider .possibility .user [.«临时调整叠加上限»] { required := [.«服务器拥堵»] }]

-- 顺位 · 各项要求满足时，用户可叠加优惠券和购物券
def paragraph_411 : Clause :=
  clause 411 "4" "385f5df05c4b47bd" [
    express .user .permission .provider [.«叠加优惠券和购物券»] { required := [.«各项要求满足»] },
    express .provider .priority .user [.«优惠券优于购物券优于红包»]
      { required := [.«叠加使用»] }
      (takesPriority := ["一般抵扣"]),
    express .provider .effect .user [.«系统自动计算抵扣合格红包»] { required := [.«下单支付»] }] (needs := ["一般抵扣"])

-- 限制 · 用户不得提现转赠红包、使用红包为他人付款
def paragraph_496 : Clause :=
  clause 496 "5" "e4a2f9860bced9aa" [
    express .user .ban .provider [.«提现转赠红包», .«使用红包为他人付款»]]

-- 退款 · 用红包订单退款时，平台适用顺序为退款页决定金额与红包面额
def paragraph_530 : Clause :=
  clause 530 "@530" "2db95b25847ecf8e" [
    express .provider .priority .user [.«退款页决定金额与红包面额»]
      { required := [.«用红包订单退款»] }
      (takesPriority := ["一般红包面额"]),
    express .provider .effect .user [.«原期及使用条件原则不变»]
      { required := [.«红包退回»],
        excluded := [.«适用展期»] },
    express .provider .possibility .user [.«展至指定时点或天数»] { required := [.«属可展期红包»] },
    express .user .permission .provider [.«在展期内使用»]
      { required := [.«适用展期», .«展期内退回»] }]
    (needs := ["一般红包面额", "消费者退款页"])

-- 排除 · 网游或通信充值等虚拟类或景点票或投资贵金属或另列禁用类目时，平台对应的效果为红包不可用
def paragraph_674 : Clause :=
  clause 674 "1@674" "99dcb12839e7b79a" [
    express .provider .effect .user [.«红包不可用»]
      { alternatives := [.«网游或通信充值等虚拟类», .«景点票», .«投资贵金属», .«另列禁用类目»] }]
    (needs := ["禁用类目详情"])

-- 特殊 · 二手拍卖秒杀或货到付款或无卡或游戏视频一键支付或影视会员或车秒贷或卖全球外部商户独立担保时，平台对应的效果为红包不可用
def paragraph_781 : Clause :=
  clause 781 "2@781" "0323d782ff616f03" [
    express .provider .effect .user [.«红包不可用»]
      { alternatives := [.«二手拍卖秒杀», .«货到付款», .«无卡或游戏视频一键支付», .«影视会员或车秒贷», .«卖全球外部商户独立担保»] },
    express .provider .effect .user [.«红包不可用»] { required := [.«多阶段付款»], excluded := [.«预售»] }]

-- 查看 · 用户可经手机天猫红包卡券查看
def paragraph_885 : Clause :=
  clause 885 "1@885" "55bc094106574e29" [
    express .user .permission .provider [.«经手机天猫红包卡券查看»]]

-- 查看 · 用户可经淘宝应用查看红包
def paragraph_913 : Clause :=
  clause 913 "2@913" "23bc87f5596ac70c" [
    express .user .permission .provider [.«经淘宝应用查看红包»]]

-- 顺位 · 与活动特殊规则不一致时，平台适用顺序为活动特殊规则优先
def paragraph_952 : Clause :=
  clause 952 "1@952" "dba2ae71b5d7fe8c" [
    express .provider .priority .user [.«活动特殊规则优先»]
      { required := [.«与活动特殊规则不一致»] }
      (takesPriority := ["通用红包通用规则"])]
    (needs := ["通用红包通用规则", "活动特殊规则"])

-- 免责 · 不可抗力或情势变更时，平台有权依法主张免责
def paragraph_1020 : Clause :=
  clause 1020 "2@1020" "0712000a5a514266" [
    express .provider .power .user [.«依法主张免责»] { alternatives := [.«不可抗力», .«情势变更»] }]

-- 处罚 · 申请领取赔付红包时违规时，平台有权取消领取资格、撤销违规交易、收回红包
def paragraph_1115 : Clause :=
  clause 1115 "3@1115" "7efdc19f03030bca" [
    express .provider .power .user [.«取消领取资格», .«撤销违规交易», .«收回红包»] { required := [.«申请领取赔付红包时违规»] },
    express .provider .power .user [.«追究法律责任»] { required := [.«申请领取赔付红包时违规», .«有必要»] }]

-- 查封 · 消费者账号被查封时，平台对应的效果为账号内红包不可再用
def paragraph_1203 : Clause :=
  clause 1203 "4@1203" "442bef9cf56b5ad3" [
    express .provider .effect .user [.«账号内红包不可再用»] { required := [.«消费者账号被查封»] }]

def agreement : Agreement where
  version := "alibaba-tmall-universalcoupons-cn-484620dfb10fe767"
  operator := "天猫，具体红包适用平台和发放方另按活动与券面识别"
  clauses := [
    paragraph_157, paragraph_230, paragraph_326, paragraph_359,
    paragraph_411, paragraph_496, paragraph_530, paragraph_674,
    paragraph_781, paragraph_885, paragraph_913, paragraph_952,
    paragraph_1020, paragraph_1115, paragraph_1203]

end Lean4Terms.Corporations.Alibaba.Tmall.CN.UniversalCoupons.Observed20261220H484620df
