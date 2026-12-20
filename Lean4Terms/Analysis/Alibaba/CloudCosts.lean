import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudCosts
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_39554 paragraph_39920 paragraph_40420 paragraph_41671 paragraph_42017
   paragraph_42131 paragraph_38759 paragraph_38920 paragraph_43207 paragraph_42446
   paragraph_42868)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_22738 paragraph_27595)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Synthetic ledger in arbitrary units. The base and ECS charges are
    incurred. Storage is added only for a separately confirmed order. -/
def ledger (base ecs storage : Nat) (ordered : Bool) :=
  base + ecs + if ordered then storage else 0

theorem bundle (base ecs storage : Nat) (ordered : Bool) :
    let s : Evidence := fun
      | .«EMapReduce» | .«使用相关服务» => .yes
      | .«授权经销分销客户或终端用户» => .no
      | .«另订OSS» => if ordered then .yes else .no
      | _ => .unknown
    paragraph_39554.scope .user .effect .«同订ECS» s = .yes ∧
    paragraph_39554.scope .user .duty .«另付ECS费用» s = .yes ∧
    paragraph_39554.scope .user .permission .«选择另订OSS» s = .yes ∧
    paragraph_39554.scope .user .duty .«另付OSS费用» s = (if ordered then .yes else .no) ∧
    paragraph_39920.scope .user .duty .«不论结果支付使用所生全部费用» s = .yes ∧
    paragraph_22738.scope .user .duty .«以支持方式支付适用服务费» s = .yes ∧
    ledger base ecs storage true - ledger base ecs storage false = storage ∧
    ledger 5 3 2 false = 8 ∧ ledger 5 3 2 true = 10 := by
  cases ordered <;> refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, rfl, rfl⟩ <;>
    simp [ledger]

theorem paused (suspension continued : Truth) :
    let s : Evidence := fun
      | .«EMapReduce» | .«认定作业影响本项或其他产品组件性能» => .yes
      | .«发生服务使用权暂停» => suspension
      | .«仍可访问该服务» => continued
      | .«仍有权使用该服务» | .«授权经销分销客户或终端用户» => .no
      | _ => .unknown
    paragraph_40420.scope .provider .power .«暂停或终止计算任务» s = .yes ∧
    paragraph_39920.scope .user .duty .«不论结果支付使用所生全部费用» s = .yes ∧
    paragraph_27595.scope .user .duty .«承担至暂停日的既发费用» s = suspension ∧
    paragraph_27595.scope .user .duty .«承担仍可访问或有权使用服务的费用» s =
      both suspension continued := by
  cases suspension <;> cases continued <;> decide +kernel

theorem resources (threshold otherPayment : Truth) :
    let s : Evidence := fun
      | .«资源编排» | .«上传模板» | .«使用示例» | .«自动伸缩» | .«已配置» |
        .«使用相关服务» => .yes
      | .«授权经销分销客户或终端用户» | .«市场增补另约» | .«平台书面同意另约» => .no
      | .«符合所设条件» => threshold
      | .«产品条款另约» => otherPayment
      | _ => .unknown
    paragraph_41671.scope .user .liability .«示例模板使用风险» s = .yes ∧
    paragraph_42017.scope .provider .permission .«存储所传模板及参数» s = .yes ∧
    paragraph_42131.scope .user .effect .«确认购买模板所列资源» s = .yes ∧
    paragraph_42131.scope .user .duty .«不论编排整体结果付所生全部资源费» s = .yes ∧
    paragraph_38759.scope .provider .power .«按用户设置增开或终止ECS实例» s = threshold ∧
    paragraph_38920.scope .user .duty .«配置后确保资金充足» s = .yes ∧
    paragraph_38920.scope .user .duty .«不论结果支付使用所生全部费用» s = .yes ∧
    paragraph_22738.scope .user .duty .«按当期支付税费条款支付» s = invert otherPayment := by
  cases threshold <;> cases otherPayment <;> decide +kernel

/-- Proposed check for the separate MaxCompute line. Metering evidence
    does not establish either subscription or the agreed rate. -/
def supported (subscription metered price : Truth) :=
  both subscription (both metered price)

theorem compute (subscription metered price : Truth) :
    let s := observe [.«DataIDE», .«MaxCompute», .«使用相关服务»]
      [.«授权经销分销客户或终端用户», .«用户原因不能使用»]
    paragraph_43207.scope .user .duty .«先订MaxCompute» s = .yes ∧
    paragraph_43207.scope .user .duty .«另付MaxCompute费用» s = .yes ∧
    paragraph_42446.scope .user .duty .«不论结果支付使用所生全部费用» s = .yes ∧
    paragraph_42446.scope .provider .disclaimer .«因用户原因不能使用的责任» s = .no ∧
    paragraph_42868.scope .provider .permission .«收集计算作业处理器内存读写性能错误等信息» s = .yes ∧
    paragraph_22738.scope .user .duty .«以支持方式支付适用服务费» s = .yes ∧
    (supported subscription metered price = .yes ↔
      subscription = .yes ∧ metered = .yes ∧ price = .yes) ∧
    supported .yes .unknown .yes = .unknown ∧ supported .yes .yes .yes = .yes ∧
    supported .no .yes .yes = .no := by
  cases subscription <;> cases metered <;> cases price <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudCosts
