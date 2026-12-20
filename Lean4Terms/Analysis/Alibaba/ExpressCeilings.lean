import Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressCeilings
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3
  (paragraph_44405 paragraph_44743 paragraph_44893 paragraph_3078)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3
  (paragraph_41845 paragraph_43866)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8
  (paragraph_52952 paragraph_14851 paragraph_53681 paragraph_15367 paragraph_15837
   paragraph_44882)
open Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f
  (paragraph_15651 paragraph_5131 paragraph_13463)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Assume a single calendar year and amounts in whole HKD. If the maximum
    permitted under law has not been determined, the first cap is unknown. -/
def annual (fees : Nat) (legal : Option Nat) : Option Nat × Option Nat :=
  let s := observe [.«访问使用索赔»] []
  let general := paragraph_44405.scope .provider .effect
    .«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责» s
  let member := paragraph_41845.scope .provider .effect .«每会员每自然年总责上限港币一百» s
  (if general == .yes then legal.map (max fees) else none,
   if member == .yes then some 100 else none)

theorem ceilings (fees law : Nat) :
    ((annual fees (some law)).1 = (annual fees (some law)).2 ↔
      (fees = 100 ∧ law ≤ 100) ∨ (law = 100 ∧ fees ≤ 100)) ∧
    annual 0 none = (none, some 100) ∧
    annual 0 (some 1000) = (some 1000, some 100) ∧
    annual 250 (some 100) = (some 250, some 100) ∧
    paragraph_44743.scope .parties .effect .«第一比较项为本自然年实付访问使用费» (observe [] []) = .yes ∧
    paragraph_44893.scope .user .duty .«证明实际损害» (observe [.«使用索赔»] []) = .yes := by
  refine ⟨?_, by decide +kernel⟩
  change some (max fees law) = some 100 ↔ _
  rw [Option.some.injEq]
  omega

/-- USD only. Neither HKD amount is added to this value. -/
def orderLimit (fee : Nat) : Option Nat :=
  let s := observe [.«在线交易服务索赔»] []
  if paragraph_52952.scope .provider .effect .«有关交易服务总责至服务费与一千美元较高者含关联方代理» s
        == .yes then some (max fee 1000) else none

theorem lossType (fee : Nat) :
    (orderLimit fee = some 1000 ↔ fee ≤ 1000) ∧
    orderLimit 1400 = some 1400 ∧
    (let s := observe [.«提供译文», .«法律允许», .«使用交易服务», .«当地禁止限制附带或衍生责任»]
        [.«法律禁止»]
     paragraph_15651.scope .provider .disclaimer .«直接损害» s = .yes ∧
     paragraph_52952.scope .provider .disclaimer .«直接损害» s = .unknown ∧
     paragraph_52952.scope .provider .disclaimer .«间接损害» s = .yes ∧
     paragraph_14851.scope .parties .priority .«交易及相关约定英文为准» s = .yes ∧
     paragraph_53681.scope .provider .possibility .«前述排除限制部分全部不适用» s = .yes) := by
  refine ⟨?_, by decide +kernel⟩
  change some (max fee 1000) = some 1000 ↔ _
  rw [Option.some.injEq]
  omega

theorem priority :
    let s := observe [.«提供译文», .«法律禁止», .«税款应由平台支付»] [.«平台依法计算征收或缴纳»]
    let c := observe [.«附加协议与条款冲突», .«附加条款冲突»] [.«本协议或相关服务协议另约»]
    paragraph_43866.scope .parties .effect .«本协议与使用条款共同构成完整约定替代同事项先前口头书面协议»
      s = .yes ∧
    paragraph_3078.scope .parties .priority .«仅有关服务功能优先附加协议» s = .unknown ∧
    paragraph_3078.scope .parties .priority .«仅有关服务功能优先附加协议» c = .yes ∧
    paragraph_15367.scope .parties .priority .«相关类别交易服务或交易适用附加条款» c = .yes ∧
    paragraph_15837.scope .parties .effect .«不影响与平台或关联方订用会员服务协议» c = .yes ∧
    paragraph_5131.scope .parties .priority .«交易及相关约定英文为准» s = .no ∧
    paragraph_44882.scope .user .duty .«自缴交易标的相关税关税征费等» s = .no ∧
    paragraph_13463.scope .user .duty .«自缴交易标的相关税关税征费等» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.ExpressCeilings
