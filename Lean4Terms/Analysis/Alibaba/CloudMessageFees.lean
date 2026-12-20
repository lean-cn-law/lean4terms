import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudMessageFees
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_12657 paragraph_22738 paragraph_30139 paragraph_27326)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_51400 paragraph_49608 paragraph_51826 paragraph_112947 paragraph_110094
   paragraph_110143 paragraph_113684 paragraph_114552 paragraph_100584 paragraph_112383
   paragraph_112480 paragraph_112731)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A lawfully subscribed recipient does not guarantee delivery.
    Contrast an ordinary failure and a refusal under the product clause. -/
theorem undelivered (lowQuality : Truth) :
    let s : Evidence := fun
      | .«DirectMail» | .«使用相关服务» => .yes
      | .«平台认为可能滥用或低质» => lowQuality
      | .«授权经销分销客户或终端用户» => .no
      | _ => .unknown
    paragraph_12657.scope .user .ban .«分发发送或协助发送未经请求的商业电子消息» s = .yes ∧
    paragraph_51400.scope .user .duty .«限向已订阅者发送» s = .yes ∧
    paragraph_51400.scope .user .duty .«每封正文载明退订途径及其他法定信息» s = .yes ∧
    paragraph_49608.scope .provider .power .«拒发邮件» s = lowQuality ∧
    paragraph_51826.scope .user .duty .«不论阻止延迟拦截仍付费» s = .yes ∧
    paragraph_22738.scope .user .duty .«以支持方式支付适用服务费» s = .yes := by
  cases lowQuality <;> decide +kernel

/-- One actual instruction to message one Viber app user. Neither a
    missing record nor a ban on unsolicited mail creates a payment demand. -/
def sent (opted prohibited : Truth) : Evidence := fun
  | .«ChatApp» | .«法律允许» | .«Viber网络» | .«收件人同意» => .yes
  | .«主动选择接收» => opted
  | .«指示向未选择接收的应用终端用户发送» => invert opted
  | .«该消息内容违反产品或网络条款或法律» => prohibited
  | _ => .unknown

def event (opted prohibited : Truth) : Truth :=
  paragraph_112947.scope .parties .effect .«构成垃圾事件» (sent opted prohibited)

def demanded (opted prohibited demand : Truth) : Truth :=
  let s : Evidence := fun
    | .«发生垃圾事件» => event opted prohibited
    | .«平台酌定要求支付» => demand
    | f => sent opted prohibited f
  paragraph_112947.scope .user .duty .«每次按请求支付不退五千欧元约定赔偿» s

theorem trigger (opted prohibited demand : Truth) :
    let s := sent opted prohibited
    paragraph_110094.scope .user .ban .«指示向未同意者传输» s = .no ∧
    paragraph_110143.scope .user .ban .«指示向未主动选择者传输» s = invert opted ∧
    paragraph_12657.scope .user .ban .«违法滥发消息» s = .yes ∧
    event opted prohibited = either (invert opted) prohibited ∧
    (demanded opted prohibited demand = .yes ↔
      (opted = .no ∨ prohibited = .yes) ∧ demand = .yes) ∧
    demanded .unknown .no .yes = .unknown ∧ demanded .no .no .no = .no := by
  cases opted <;> cases prohibited <;> cases demand <;> decide +kernel

/-- Sensitivity to event counting, not a statement that double recovery
    is available. All counts below refer to confirmed and requested events. -/
def onePerMessage (onlyOpt onlyContent overlap : Nat) :=
  5000 * (onlyOpt + onlyContent + overlap)
def onePerGround (onlyOpt onlyContent overlap : Nat) :=
  5000 * (onlyOpt + onlyContent + 2 * overlap)

theorem counting (a b bothGrounds : Nat) :
    let s := sent .no .yes
    demanded .no .yes .yes = .yes ∧
    paragraph_113684.scope .provider .power .«随时经通知立即暂停或终止服务» s = .yes ∧
    paragraph_114552.scope .user .duty .«为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费» s =
      .unknown ∧
    paragraph_30139.scope .user .duty .«抗辩赔偿保护所列主体» s = .unknown ∧
    onePerGround a b bothGrounds =
      onePerMessage a b bothGrounds + 5000 * bothGrounds ∧
    (onePerGround a b bothGrounds = onePerMessage a b bothGrounds ↔ bothGrounds = 0) ∧
    onePerMessage 0 0 1 = 5000 ∧ onePerGround 0 0 1 = 10000 := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, rfl, rfl⟩ <;>
    unfold onePerGround onePerMessage <;> omega

theorem discovery (found notified : Truth) :
    let s : Evidence := fun
      | .«ChatApp» | .«法律允许» | .«Viber网络» | .«怀疑违反四点四十四» |
        .«平台认定会员违约» => .yes
      | .«发现已指示传输非请求流量» => found
      | .«收到暂停或终止通知» | .«已通知用户» => notified
      | _ => .unknown
    paragraph_100584.scope .user .duty .«立即通知平台» s = .yes ∧
    paragraph_112383.scope .user .duty .«立即且发现后二十四小时内通知平台» s = found ∧
    paragraph_112480.scope .provider .permission .«向相应供应商披露与消息有关的所有信息» s = found ∧
    paragraph_112731.scope .provider .power .«立即终止全部ChatApp使用或访问含其他网络» s = found ∧
    paragraph_113684.scope .user .duty .«立即停止一切使用和访问» s = notified ∧
    paragraph_27326.scope .provider .power .«即时暂停终止限制使用服务» s = notified := by
  cases found <;> cases notified <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudMessageFees
