import Lean4Terms.Corporations.Alibaba.AliHealth.CN.Benefits.Effective20261030H97701617.Agreement

namespace Lean4Terms.Analysis.Alibaba.HealthBenefits
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliHealth.CN.Benefits.Effective20261030H97701617

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem upgrade :
    let s0 := observe [.«免费升级年卡成功付款», .«免费升级年卡»] []
    paragraph_679.scope .user .effect .«十二个月叠加免费剩余期» s0 = .yes ∧
    paragraph_1928.scope .provider .effect .«原五百外叠加一千» s0 = .yes ∧
    paragraph_5900.scope .user .permission .«继续用未用到店权益» s0 = .yes ∧
    paragraph_5900.scope .provider .effect .«已用服务不重复发» s0 = .yes := by
  decide +kernel

theorem sharedWithLimits :
    let s0 := observe [.«会籍有效», .«付费年卡», .«主卡或家庭成员账户», .«指定闪购药交易成功», .«产生报销», .«页面指定商品»] [.«主卡账户»]
    paragraph_1523.scope .user .effect .«报销可共享» s0 = .yes ∧
    paragraph_2690.scope .user .possibility .«按实付最高百分之十五获积分报销» s0 = .yes ∧
    paragraph_2912.scope .provider .duty .«统一发到主卡守护金账户» s0 = .yes ∧
    paragraph_3161.scope .user .effect .«报销家庭共享且共同占用十万积分等限额» s0 = .yes ∧
    paragraph_2286.scope .user .permission .«用守护金下单抵扣» s0 = .no ∧
    paragraph_1510.scope .user .effect .«守护金使用不共享» s0 = .yes := by
  decide +kernel

theorem exitWithOrder :
    let s0 := observe [.«成员退出», .«该成员下单仍在履约», .«会籍到期», .«已下专享订单»] []
    paragraph_1245.scope .user .effect .«共享权益即时终止» s0 = .yes ∧
    paragraph_1245.scope .user .effect .«该成员已下单且履约中订单不受影响» s0 = .yes ∧
    paragraph_4027.scope .user .effect .«既有专享价订单不受影响» s0 = .yes ∧
    paragraph_4027.scope .user .effect .«不可再参与专享场次» s0 = .yes := by
  decide +kernel

theorem pointsReversal :
    let s0 := observe
      [.«订单逆向处理退款完成», .«已用守护金», .«订单已发积分», .«发生退货退款等逆向流程», .«可报销订单退货退款»]
      [.«已发积分已消耗且无法回收»]
    let s1 := observe [.«会籍到期», .«报销取得»] [.«已续费»]
    paragraph_2455.scope .provider .duty .«退款完成后一工作日内将已用积分全退主卡» s0 = .yes ∧
    paragraph_2455.scope .provider .effect .«回收相应已发积分» s0 = .yes ∧
    paragraph_2455.scope .provider .power .«自相应退款扣积分» s0 = .no ∧
    paragraph_3115.scope .provider .power .«追回或扣除该单已报销守护金» s0 = .yes ∧
    paragraph_2561.scope .provider .effect .«清零且不补发非报销积分» s1 = .no ∧
    paragraph_3211.scope .user .effect .«不能产生新报销» s1 = .yes := by
  decide +kernel

theorem delayedDelivery :
    let s0 := observe [.«使用一对一急送», .«配送超时», .«仅用户原因导致迟延或无法送达»] []
    let s1 := observe [.«使用一对一急送», .«配送超时»] [.«仅用户原因导致迟延或无法送达»]
    paragraph_4121.scope .provider .effect .«急送超时不赔付» s0 = .yes ∧
    paragraph_4446.scope .provider .duty .«一工作日内退急送次数» s0 = .yes ∧
    paragraph_4480.scope .provider .noDuty .«退款赔付或退还急送次数» s0 = .yes ∧
    paragraph_4446.scope .provider .duty .«一工作日内退急送次数» s1 = .yes ∧
    paragraph_4480.scope .provider .noDuty .«退款赔付或退还急送次数» s1 = .no ∧
    paragraph_5042.scope .provider .duty .«一工作日内退顺丰次数» s1 = .unknown := by
  decide +kernel

theorem storeUnavailable :
    let s0 := observe [.«致权益无法履约», .«未按预约到店», .«门店原因无法接待»] []
    let s1 := observe [.«致权益无法履约», .«自行放弃»] [.«门店原因无法接待»]
    paragraph_5775.scope .user .effect .«视为已用且不补发退还折现» s0 = .no ∧
    paragraph_5547.scope .provider .effect .«不补发或退差价» s0 = .unknown ∧
    paragraph_5775.scope .user .effect .«视为已用且不补发退还折现» s1 = .yes := by
  decide +kernel

theorem notAutomaticallySanctioned :
    let s0 := observe [.«账户支付收货联系方式网络日志订单等任一信息相同相似»] []
    let s1 := observe [.«合理判定现在或曾有不当行为»] [.«因不当行为已采取处理»]
    paragraph_6680.scope .provider .effect .«按同一会员认定» s0 = .yes ∧
    paragraph_7064.scope .provider .power .«采取一项或多项处理» s0 = .unknown ∧
    paragraph_7306.scope .provider .power .«对成员共享资格或家庭账户采取相同措施» s0 = .unknown ∧
    paragraph_7261.scope .provider .power .«取消撤回已获或已用权益含撤销相关交易» s1 = .yes ∧
    paragraph_7306.scope .provider .effect .«不退已付会费» s1 = .no := by
  decide +kernel


/-- Calendar day zero is order completion and receipt on that day.
    A timely application and the generation of a new benefit are separate. -/
def days (a b c : Truth) : Evidence
  | .«已启用自动报销» => .no
  | .«完单次日起九十日内» => a
  | .«含完单日共九十日内» => b
  | .«完单当日至次日起第九十日» => c
  | _ => .unknown

def manual (n : Nat) := days (if 0 < n ∧ n ≤ 90 then .yes else .no)
    (if n < 90 then .yes else .no) (if n ≤ 90 then .yes else .no)

def accepts (s : Evidence) (r : Reading) :=
  paragraph_3055.scope .user .permission .«申请手动报销» s r

theorem boundaryDays (n : Nat) :
    let s := manual n
    (accepts s .fromNextDay ≠ accepts s .includingCompletion ↔ n = 0 ∨ n = 90) ∧
    (accepts s .includeBothEnds = .yes ↔
      accepts s .fromNextDay = .yes ∨ accepts s .includingCompletion = .yes) := by
  have h (x y z : Truth) : accepts (days x y z) .fromNextDay = x ∧
      accepts (days x y z) .includingCompletion = y ∧
      accepts (days x y z) .includeBothEnds = z := by
    cases x <;> cases y <;> cases z <;> decide +kernel
  simp only [manual, (h _ _ _).1, (h _ _ _).2.1, (h _ _ _).2.2]
  split <;> split <;> split <;> simp <;> omega

theorem expiryAndFiling :
    let s := observe [.«会籍到期», .«完单次日起九十日内», .«含完单日共九十日内»]
        [.«已启用自动报销»]
    accepts s .fromNextDay = .yes ∧ accepts s .includingCompletion = .yes ∧
    paragraph_3211.scope .user .effect .«不能产生新报销» s = .yes ∧
    accepts (observe [.«已启用自动报销»] []) .includeBothEnds = .no := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HealthBenefits
