import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudReturn
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_38060 paragraph_39680 paragraph_28454 paragraph_40186 paragraph_28013
   paragraph_28792 paragraph_28638 paragraph_19468 paragraph_22094)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_276 paragraph_8544 paragraph_569 paragraph_4107)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_30440)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0
  (paragraph_7418 paragraph_7690 paragraph_6470)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Test the processor attachment on its own terms, separately from
    a disclosure made in the platform's capacity as a business. -/
theorem gate (law processor data : Truth) :
    let s : Evidence := fun
      | .«数据保护法要求» => law
      | .«平台作为处理者» | .«平台代客处理» => processor
      | .«个人数据在会员内容中或由其产生» => data
      | _ => .unknown
    paragraph_38060.scope .parties .effect .«数据处理附录候选涵盖全部用户» s = .yes ∧
    paragraph_39680.scope .parties .effect .«处理附录补充或替代会员约定» s =
      paragraph_276.scope .parties .effect .«处理附录适用» s ∧
    paragraph_276.scope .parties .effect .«处理附录适用» s = both (both law processor) data ∧
    (processor = .yes →
      paragraph_30440.scope .parties .effect .«加州附录不适用» s = .yes) := by
  cases law <;> cases processor <;> cases data <;> decide +kernel

/-- The same surviving content can be inaccessible in the normal account
    while a separate delivery remains due. No assumption that the day-to-day
    interface is the only way to deliver a processor's return. -/
theorem separateChannel (allowed archive : Truth) :
    let s : Evidence := fun
      | .«平台占有或控制数据» | .«协议终止» | .«会员协议终止» |
        .«主动注销完成» | .«处理附录适用» | .«与协议或条款冲突» |
        .«其他协议及附录或双方有关数据协议冲突» => .yes
      | .«法律要求留存» => .no
      | .«法律允许留存» => allowed
      | .«备份归档» => archive
      | _ => .unknown
    paragraph_8544.scope .provider .duty .«依用户选择删除或返还全部数据» s =
        invert (either allowed archive) ∧
    paragraph_8544.scope .provider .duty .«安全隔离保护» s = either allowed archive ∧
    paragraph_28454.scope .user .effect .«失去会员内容访问权» s = .yes ∧
    paragraph_7418.scope .provider .duty .«依法保障日常业务系统中数据不可检索访问» s = .yes ∧
    paragraph_7690.scope .provider .noDuty .«展示披露相关信息或恢复找回数据或其他服务» s = .yes ∧
    paragraph_569.scope .parties .priority .«处理附录仅冲突范围优先» s = .yes ∧
    paragraph_40186.scope .parties .priority .«处理附录仅冲突范围优先» s = .yes := by
  cases allowed <;> cases archive <;> decide +kernel

/-- If the only proposed return channel is protected by the lost account,
    it cannot be used after closure. A second channel must be authenticated.
    This is a design test, with a return chosen and no retention exception. -/
def route (before viaAccount separate verified : Bool) : Prop :=
  (before = true ∧ viaAccount = true) ∨ (separate = true ∧ verified = true)

theorem handoff (console alt verified : Bool) :
    let s := observe [.«主动注销完成», .«会员协议终止», .«平台占有或控制数据», .«协议终止»]
      [.«法律要求留存», .«法律允许留存», .«备份归档»]
    paragraph_8544.scope .provider .duty .«依用户选择删除或返还全部数据» s = .yes ∧
    paragraph_28454.scope .user .effect .«失去会员内容访问权» s = .yes ∧
    paragraph_6470.scope .user .effect .«无法访问控制面板» s = .yes ∧
    (route false console alt verified ↔ alt = true ∧ verified = true) ∧
    route true true false false ∧ ¬ route false true true false ∧
    route false false true true := by
  refine ⟨rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩ <;> simp [route]

theorem continuingLicense (earlier : Truth) :
    let s : Evidence := fun
      | .«会员协议终止» | .«该服务终止» | .«平台占有或控制数据» |
        .«平台或列明关联主体面对现实或潜在索赔» => .yes
      | .«另有第四点一条所述授权» => earlier
      | .«维护或提供服务必要» | .«遵守适用法规必要» | .«适用法另有要求» => .no
      | _ => .unknown
    paragraph_28013.scope .user .effect .«因使用服务获得的许可权立即终止» s = .yes ∧
    paragraph_28792.scope .parties .effect .«第二点七及第四五八九十十一十三章继续有效» s = .yes ∧
    paragraph_28638.scope .provider .effect .«使用会员内容许可继续» s .continuationOnly = earlier ∧
    paragraph_28638.scope .provider .effect .«使用会员内容许可继续» s .impliedLimitedLicense = .yes ∧
    paragraph_19468.scope .provider .permission .«访问或使用会员内容» s .impliedLimitedLicense = .no ∧
    paragraph_19468.scope .provider .ban .«访问或使用会员内容» s = .yes ∧
    paragraph_22094.scope .provider .power .«访问披露或移除提交发布内容含会员内容» s = .yes ∧
    paragraph_4107.scope .provider .duty .«仅按书面记录指示处理» s = .yes := by
  cases earlier <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudReturn
