import Lean4Terms.Corporations.Alibaba.AliHealth.CN.FamilyCard.Effective20261029H8ef05ce0.Agreement
import Lean4Terms.Corporations.Alibaba.AliHealth.CN.Benefits.Effective20261030H97701617.Agreement
import Lean4Terms.Corporations.Alibaba.AliHealth.CN.Prepaid.Effective20261029Hdc65fcd4.Agreement

namespace Lean4Terms.Analysis.Alibaba.HealthExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AliHealth.CN.FamilyCard.Effective20261029H8ef05ce0
  (paragraph_1593 paragraph_1438 paragraph_2508 paragraph_6859 paragraph_1742
   paragraph_1992 paragraph_6167 paragraph_3518)
open Lean4Terms.Corporations.Alibaba.AliHealth.CN.Benefits.Effective20261030H97701617
  (paragraph_2690 paragraph_2912 paragraph_2286 paragraph_1245 paragraph_3529
   paragraph_3573 paragraph_2455 paragraph_3115 paragraph_6047 paragraph_8001
   paragraph_6253 paragraph_1763)
open Lean4Terms.Corporations.Alibaba.AliHealth.CN.Prepaid.Effective20261029Hdc65fcd4
  (paragraph_1654 paragraph_3567 paragraph_3728 paragraph_1477 paragraph_1072
   paragraph_1580 paragraph_2134)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Earned on a family order, received by the principal member. -/
theorem separateWallets :
    let earned := observe [.«主卡已邀请», .«成员已确认», .«会籍有效», .«主卡或家庭成员账户»,
      .«指定闪购药交易成功», .«付费年卡», .«产生报销», .«页面指定商品», .«指定交易场景»]
      [.«主卡账户»]
    let left := observe [.«成员退出», .«该成员下单仍在履约»] []
    paragraph_1593.scope .user .effect .«授权成员绑定后消耗共享权益» earned = .yes ∧
    paragraph_2690.scope .user .possibility .«按实付最高百分之十五获积分报销» earned = .yes ∧
    paragraph_2912.scope .provider .duty .«统一发到主卡守护金账户» earned = .yes ∧
    paragraph_2286.scope .user .permission .«用守护金下单抵扣» earned = .no ∧
    paragraph_1438.scope .user .permission .«抵扣符合条件商品价款» earned = .no ∧
    paragraph_1245.scope .user .effect .«该成员已下单且履约中订单不受影响» left = .yes ∧
    paragraph_1245.scope .user .effect .«后续订单不再共享» left = .yes := by decide +kernel

/-- A request, loss of membership and an executed refund are different events. -/
theorem providerExit :
    let s := observe [.«已付会员费», .«供方自身原因无法续供», .«获全家卡额外赠金»]
      [.«依全家卡协议实际退款退卡», .«申请退充值卡»]
    let done := observe [.«获全家卡额外赠金», .«依全家卡协议实际退款退卡»] []
    paragraph_2508.scope .provider .effect .«不支持退会员费» s = .yes ∧
    paragraph_6859.scope .provider .duty .«依已核销权益及剩余期限按比例退款» s = .yes ∧
    paragraph_1654.scope .provider .power .«收回全家卡额外赠金» s = .no ∧
    paragraph_3567.scope .provider .effect .«退额取剩余本金扣已用充值赠金的非负部分» s = .no ∧
    paragraph_1654.scope .provider .power .«收回全家卡额外赠金» done = .yes ∧
    paragraph_3728.scope .provider .duty .«三十个工作日内退至购卡支付账户» done = .unknown := by
  decide +kernel

theorem bonusTimeline :
    let credited := observe [.«付费年卡», .«会籍有效», .«家庭成员», .«绑定家庭成员账户»,
      .«特定会籍有效期内», .«指定自营店合格充值», .«全家卡额外赠金到账»]
        [.«到账后实耗任意赠金»]
    let later := observe [.«全家卡额外赠金到账», .«到账后实耗任意赠金», .«会籍到期»,
      .«膨胀金已到账»] []
    paragraph_1742.scope .user .permission .«获得额外充值膨胀金» credited = .yes ∧
    paragraph_3529.scope .user .permission .«共享充值加赠» credited = .yes ∧
    paragraph_1654.scope .user .effect .«视为使用全家卡权益» credited = .no ∧
    paragraph_1654.scope .user .effect .«视为使用全家卡权益» later = .yes ∧
    paragraph_1992.scope .user .effect .«既有加赠按充值规则使用或失效» later = .yes ∧
    paragraph_3573.scope .user .effect .«到期不再获新加赠» later = .yes ∧
    paragraph_1477.scope .user .effect .«充值赠金到账起365自然日有效且无息» later = .yes := by
  decide +kernel

/-- The right to reclaim an award and the duty to restore spent credits
    have different objects. Do not collapse them into a cash transfer. -/
theorem orderReversal :
    let points := observe [.«可报销订单退货退款», .«订单逆向处理退款完成», .«已用守护金»] []
    let prepaid := observe [.«用本金兑付», .«用充值赠金兑付», .«商品退货退款»]
      [.«申请退充值卡», .«触发赠金的订单退款»]
    paragraph_2455.scope .provider .duty .«退款完成后一工作日内将已用积分全退主卡» points = .yes ∧
    paragraph_3115.scope .provider .power .«追回或扣除该单已报销守护金» points = .yes ∧
    paragraph_1072.scope .provider .duty .«本金应退额回资产账户且沿原有效期» prepaid = .yes ∧
    paragraph_1580.scope .provider .duty .«充值赠金退资产账户且沿原有效期» prepaid = .yes ∧
    paragraph_2134.scope .provider .effect .«从原订单退款扣已用活动赠金» prepaid = .no ∧
    paragraph_3567.scope .provider .effect .«退额取剩余本金扣已用充值赠金的非负部分» prepaid = .no := by
  decide +kernel

def elapsed (special inside : Truth) : Evidence
  | .«会籍到期» | .«已领取到店权益» => .yes
  | .«已续费» | .«已重开» | .«违规取消会员» | .«暂停或终止会员» | .«其他失去会员身份» => .no
  | .«发放时另有说明» => special
  | .«到店领取九十日内» => inside
  | _ => .unknown

theorem twoEndDates (special inside : Truth) :
    let s := elapsed special inside
    paragraph_6167.scope .user .effect .«会员服务终止» s = .yes ∧
    paragraph_6167.scope .user .effect .«对应会员权益失效» s = invert special ∧
    paragraph_6047.scope .user .permission .«继续使用到店权益» s = inside ∧
    paragraph_8001.scope .user .effect .«会员权益同步失效» s = .yes ∧
    paragraph_6253.scope .user .effect .«到期不得再用问诊» s = .yes := by
  cases special <;> cases inside <;> decide +kernel

theorem priorityNeedsEvidence :
    let s := elapsed .yes .yes
    let noPage := Binding.mk 1763 "本权益规则" "" .unknown
    let issued := Binding.mk 6167 "期满一般失效" "4.1" .yes
    paragraph_6167.preference .«采用发放时具体权益说明» s issued = .yes ∧
    paragraph_3518.preference .«特殊权益使用规则优先» s ⟨3518, "本会员协议一般约定", "4.1", .yes⟩ =
      .unknown ∧
    paragraph_1763.preference .«页面展示优先» s noPage = .unknown ∧
    paragraph_6047.scope .user .permission .«继续使用到店权益» s = .yes := by decide +kernel

/-- Proposed specification for ordinary expiry only. Check the particular
    service and keep sanctions independent. Missing overrides stay open. -/
def expiryAfter (s : Evidence) : Truth :=
  let old := paragraph_8001.scope .user .effect .«会员权益同步失效» s
  let ends := paragraph_6167.scope .user .effect .«会员服务终止» s
  let live := paragraph_6047.scope .user .permission .«继续使用到店权益» s
  let other := either (s .«违规取消会员») (either (s .«暂停或终止会员») (s .«其他失去会员身份»))
  both old (either other (invert (both ends live)))

theorem ordinaryExpiry (special inside : Truth) :
    expiryAfter (elapsed special inside) = invert inside := by
  cases special <;> cases inside <;> decide +kernel

theorem repairCost :
    let penalty := observe [.«违规取消会员», .«已领取到店权益», .«到店领取九十日内»] []
    let late := observe [.«会籍到期»] [.«已领取到店权益», .«已续费», .«已重开»]
    expiryAfter penalty = .yes ∧ expiryAfter late = .yes ∧
    expiryAfter (elapsed .no .yes) = .no ∧ expiryAfter (elapsed .yes .unknown) = .unknown ∧
    expiryAfter (elapsed .yes .no) = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.HealthExit
