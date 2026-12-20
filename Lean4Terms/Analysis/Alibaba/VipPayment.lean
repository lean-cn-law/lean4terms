import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipOpening.Observed20261220H9951875d.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipPayment
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipOpening.Observed20261220H9951875d
  (paragraph_118 paragraph_134 paragraph_204 paragraph_222)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703
  (paragraph_1687 paragraph_1985 paragraph_5290 paragraph_5840 paragraph_4659)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a
  (paragraph_1682 paragraph_1485 paragraph_2206 paragraph_2320 paragraph_1067
   paragraph_2527 paragraph_2748 paragraph_448)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325
  (paragraph_585 paragraph_300 paragraph_1934 paragraph_1808 paragraph_1105
   paragraph_1476 paragraph_2304 paragraph_1332)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e
  (paragraph_8819)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519
  (paragraph_5183 paragraph_5725 paragraph_4552)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem linkedAcceptance :
    let a := observe [.«通过支付宝支付», .«开通年卡», .«申请开通», .«开通付款授权时»]
      [.«开通月卡», .«依授权执行划款»]
    let b := observe [.«通过支付宝支付», .«开通月卡», .«依授权执行划款»] [.«开通年卡»]
    paragraph_118.scope .user .duty .«阅读同意年卡会员服务协议» a = .yes ∧
    paragraph_134.scope .user .duty .«阅读同意付款授权服务协议» a = .yes ∧
    paragraph_204.scope .user .duty .«阅读同意月卡会员服务协议» b = .yes ∧
    paragraph_222.scope .user .duty .«阅读同意付款授权服务协议» b = .yes ∧
    paragraph_1687.scope .provider .power .«指示收取服务费» a = .yes ∧
    paragraph_1682.scope .user .duty .«依页签付款授权协议» b = .yes ∧
    paragraph_585.scope .user .duty .«按提示完成必要身份和交易验证» a = .yes ∧
    paragraph_300.scope .user .noDuty .«再输密码短信等验证» a = .no ∧
    paragraph_300.scope .user .noDuty .«再输密码短信等验证» b = .yes := by decide +kernel

/-- A new debit attempt under the express reminder route. Ordinary channel,
    otherwise valid authorization and membership. Positive hours to expiry.
    Prices are transaction prices in the same minor unit. -/
def trialLog (rise received cancelled : Truth) : Evidence
  | .«自动续费协议有效» | .«本期即将到期» | .«指定期内符合会员资格»
      | .«账户已同意自动续费扣款» | .«购物月卡体验卡» => .yes
  | .«收到续费提示» => received
  | .«收到后已取消自动续费» => cancelled
  | .«续费时或之前续费价高于当期开通购买价» => rise
  | _ => .unknown

def prices (before next : Nat) :=
  trialLog (if before < next then .yes else .no)

def candidate (s : Evidence) :=
  let agreement := paragraph_1485.scope .provider .power
    .«通知指定支付机构到期前二十四小时内扣下期费用» s
  let reminder := paragraph_2206.scope .provider .power .«按约通知扣下周期费用» s
  let veto := paragraph_2320.scope .provider .effect .«不执行自动扣款» s
  let transition := paragraph_8819.scope .user .effect .«体验首月三十一天后自动续购物年卡» s
  both transition (both agreement (both reminder (invert veto)))

def attempt (hours : Nat) (s : Evidence) :=
  if 0 < hours ∧ hours ≤ 24 then candidate s else .no

theorem trialPrice (before next hours : Nat) :
    attempt hours (prices before next .yes .no) = .yes ↔
    0 < hours ∧ hours ≤ 24 ∧ next ≤ before := by
  have h : ∀ v : Truth, candidate (trialLog v .yes .no) = invert v := by
    intro v
    cases v <;> decide +kernel
  simp only [attempt, prices, h]
  split
  · split <;> simp [invert] <;> omega
  · simp
    omega

theorem newPrice :
    let s := prices 100 101 .yes .no
    let t := observe [.«到期续费», .«新价已生效»] []
    paragraph_8819.scope .user .effect .«体验首月三十一天后自动续购物年卡» s = .yes ∧
    paragraph_2320.scope .provider .effect .«不执行自动扣款» s = .yes ∧
    paragraph_1687.scope .user .duty .«按生效新价付费» t = .yes ∧
    attempt 24 s = .no ∧ attempt 24 (prices 100 100 .yes .no) = .yes ∧
    attempt 25 (prices 100 100 .yes .no) = .no ∧
    attempt 2 (prices 100 100 .unknown .no) = .unknown ∧
    attempt 2 (prices 100 100 .yes .yes) = .no := by decide +kernel

theorem refundRequest :
    let s := observe [.«当期届满前提前完成续费», .«下一周期未正式生效», .«已选择自动续费»,
      .«按约自动扣费成功», .«自动续费成功», .«取消前已有委托扣款指令», .«依该指令扣费»]
      [.«本续费协议未涉及»]
    let t := observe [.«当期届满前提前完成续费», .«下一周期未正式生效»]
      [.«已选择自动续费», .«取消前已有委托扣款指令»]
    paragraph_1985.scope .user .permission .«随时申请续费部分退款» s = .yes ∧
    paragraph_1067.scope .provider .duty .«当期满后开通下一周期» s = .yes ∧
    paragraph_2527.scope .provider .effect .«不支持已划会员服务费退款» s = .yes ∧
    paragraph_2748.scope .provider .effect .«不退该指令已划费用» s = .yes ∧
    paragraph_448.scope .provider .priority .«按套餐对应开通协议处理» s = .no ∧
    paragraph_1985.scope .user .permission .«随时申请续费部分退款» t = .yes ∧
    paragraph_2527.scope .provider .effect .«不支持已划会员服务费退款» t = .no ∧
    paragraph_2748.scope .provider .effect .«不退该指令已划费用» t = .no := by decide +kernel

/-- Following successful cancellation on the merchant side. A standing
    mandate, an outstanding instruction and confirmed payment are distinct. -/
def cancellation (old valid restricted : Truth) (stopped : Truth := .yes) : Evidence
  | .«收到续费提示» => .yes
  | .«按路径成功取消» | .«收到后已取消自动续费» | .«申请撤回特定第三方付款授权» => stopped
  | .«取消前已有委托扣款指令» => old
  | .«限制支付账户功能» => restricted
  | .«付款授权尚未终止» => valid
  | _ => .unknown

theorem residual :
    let s := cancellation .yes .yes .yes
    let t := cancellation .no .no .yes
    paragraph_2748.scope .provider .effect .«当期已生效权益不受影响» s = .yes ∧
    paragraph_2748.scope .provider .effect .«权益到期不再自动续费» s = .yes ∧
    paragraph_2748.scope .provider .effect .«原委托扣款指令仍有效» s = .yes ∧
    paragraph_2206.scope .provider .power .«按约通知扣下周期费用» s = .no ∧
    paragraph_1934.scope .provider .possibility .«继续执行相关授权指令» s = .yes ∧
    Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325.paragraph_2527.scope .provider .effect .«属停止服务事由» s = .yes ∧
    paragraph_1808.scope .provider .disclaimer .«本服务损失» s = .unknown ∧
    paragraph_2748.scope .provider .effect .«原委托扣款指令仍有效» t = .no ∧
    paragraph_1934.scope .provider .possibility .«继续执行相关授权指令» t = .no := by decide +kernel

/-- A proposed stop on submitting or retrying an unconfirmed instruction
    after a cancellation. Keep the separate settlement path for posted items. -/
inductive Review where
  | reconcile | withdrawn | investigate | process
  deriving DecidableEq

def instruction (old posted stopped : Truth) :=
  let s := cancellation old .yes .yes stopped
  let linked := both (paragraph_2748.scope .provider .effect .«原委托扣款指令仍有效» s)
    (paragraph_1934.scope .provider .possibility .«继续执行相关授权指令» s)
  match posted, stopped, linked with
  | .yes, _, _ => Review.reconcile
  | .no, .yes, _ => .withdrawn
  | .no, .no, .yes => .process
  | _, _, _ => .investigate

theorem stop (old posted stopped : Truth) :
    (instruction old posted stopped = .reconcile ↔ posted = .yes) ∧
    (instruction old posted stopped = .withdrawn ↔ posted = .no ∧ stopped = .yes) ∧
    (instruction old posted stopped = .process ↔
        posted = .no ∧ stopped = .no ∧ old = .yes) := by
  cases old <;> cases posted <;> cases stopped <;> decide +kernel

theorem cost :
    instruction .yes .no .yes = .withdrawn ∧
    instruction .yes .yes .yes = .reconcile ∧
    instruction .yes .no .unknown = .investigate ∧
    instruction .yes .unknown .yes = .investigate ∧
    instruction .unknown .no .no = .investigate ∧
    instruction .yes .no .no = .process := by decide +kernel

theorem balances :
    let s := observe [.«通过支付宝支付», .«单渠道资金或额度不足», .«产品支持组合»,
      .«周期性扣款等除外场景», .«扣款涉及交易»]
      [.«已设置支付顺序», .«因余额不足或账户限制等续费失败»]
    let t := observe [.«通过支付宝支付», .«单渠道资金或额度不足», .«已设置支付顺序»,
      .«因余额不足或账户限制等续费失败», .«扣款失败»] [.«产品支持组合»]
    paragraph_1682.scope .user .liability .«自担续费失败相关责任» s = .no ∧
    paragraph_1105.scope .provider .permission .«按付款习惯组合多渠道扣款» s = .yes ∧
    paragraph_1476.scope .provider .effect .«一般每日交易不超过一千元» s = .no ∧
    paragraph_2304.scope .group .duty .«经客户端账单短信等展示交易» s = .yes ∧
    paragraph_1682.scope .user .liability .«自担续费失败相关责任» t = .yes ∧
    paragraph_1105.scope .provider .permission .«按设定顺序组合多渠道扣款» t = .no ∧
    paragraph_1332.scope .provider .duty .«按用户所设支付顺序提供服务» t = .no := by decide +kernel

theorem termination :
    let s := observe [.«业务调整等无法继续供给», .«淘宝自身原因无法继续服务»,
      .«淘宝原因», .«会员服务不可用»] [.«服务有效期届满»]
    paragraph_5290.scope .provider .duty .«至少提前三十天通知终止» s = .yes ∧
    paragraph_5183.scope .provider .duty .«提前通知终止» s = .yes ∧
    paragraph_5290.scope .provider .duty .«按剩余整月比例退款» s = .yes ∧
    paragraph_5183.scope .provider .duty .«按剩余天数比例退款» s = .yes ∧
    paragraph_5840.scope .provider .effect .«赔偿上限为本约实际收取相关服务费总额» s = .yes ∧
    paragraph_5725.scope .provider .effect .«赔偿上限为本约实际收取相关服务费总额» s = .yes ∧
    paragraph_4552.scope .provider .effect .«会员服务终止及对应权益失效» s = .no ∧
    paragraph_4659.scope .provider .effect .«会员服务终止及对应权益失效» s = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.VipPayment
