import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c.Agreement

namespace Lean4Terms.Analysis.Alibaba.ModeLink
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7
  (paragraph_4274 paragraph_5143 paragraph_5345 paragraph_6707 paragraph_374
   paragraph_3951 paragraph_6002 paragraph_2276)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b
  (paragraph_58094 paragraph_721 paragraph_53377)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c
  (paragraph_3912 paragraph_240 paragraph_16448)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The switch is withdrawal of the joint-processing authorization.
    The other two inputs concern billing and the distinct third-party feed. -/
def switches (withdraw cancel stopThird : Bool) : Truth × Truth × Truth :=
  let s : Evidence := fun
    | .«同意互联授权» | .«任一端用点或查余额» => .yes
    | .«已撤回互联授权» => if withdraw then .yes else .no
    | .«用户明确取消自动续订» => if cancel then .yes else .no
    | .«停用第三方服务» => if stopThird then .yes else .no
    | _ => .unknown
  (paragraph_4274.scope .provider .permission .«同步展示点数信息» s,
   paragraph_58094.scope .parties .effect .«每计费期末自动续订» s,
   paragraph_3912.scope .provider .duty .«停止向该第三方传输信息» s)

theorem independent (w c t : Bool) :
    switches w c t = (if w then .no else .yes, if c then .no else .yes,
      if t then .yes else .no) ∧
    switches true false false = (.no, .yes, .no) ∧
    switches false true false = (.yes, .no, .no) ∧
    switches false false true = (.yes, .yes, .yes) ∧
    (let s := observe [.«已撤回互联授权», .«撤回前已处理», .«与其他协议冲突»] [.«互联服务目的»]
     paragraph_5143.scope .user .permission .«随时向Accio指定邮箱请求撤回» s = .yes ∧
     paragraph_5345.scope .provider .duty .«停止共同处理信息» s = .yes ∧
     paragraph_5345.scope .parties .effect .«既往信息仍依各自隐私政策» s = .yes ∧
     paragraph_6707.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s = .no) := by
  cases w <;> cases c <;> cases t <;> decide +kernel

theorem created :
    let s := observe [.«同意互联授权», .«遵守授权协议», .«用国际站凭据注册Accio»,
      .«用国际站凭据注册并关联Accio», .«国际站助手已激活», .«互联服务目的»,
      .«使用对应平台相关功能», .«为理解需要支持功能或互联»] [.«已有对应Accio账户», .«已撤回互联授权»]
    let credentials := observe [.«用国际站凭据注册Accio»] []
    paragraph_374.scope .provider .effect .«用国际站信息开户并关联» s = .yes ∧
    paragraph_374.scope .provider .effect .«在对应Accio账户启用助手插件» s = .yes ∧
    paragraph_3951.scope .provider .permission .«取显关联账户功能信息» s = .yes ∧
    paragraph_6002.scope .user .ban .«与未获授权第三人共享凭据» s = .yes ∧
    paragraph_240.scope .user .duty .«同意遵守用户授权协议» s = .yes ∧
    paragraph_721.scope .user .permission .«用国际站凭据注册并关联Accio» s = .yes ∧
    paragraph_53377.scope .parties .effect .«两账户自动关联» credentials = .yes ∧
    paragraph_2276.scope .provider .permission .«在列明类别目的场景内共同处理» credentials = .unknown
    := by decide +kernel

/-- Proposed fallback: expose a separate cancellation channel after
    withdrawal only if billing continues and there is no original path.
    Here a channel is actionable only when it is usable, not merely listed. -/
def provide (withdraw cancel old : Bool) : Bool :=
  let s : Evidence := fun
    | .«已撤回互联授权» => if withdraw then .yes else .no
    | .«用户明确取消自动续订» => if cancel then .yes else .no
    | _ => .unknown
  paragraph_5345.scope .provider .duty .«停止共同处理信息» s == .yes &&
    paragraph_16448.scope .parties .effect .«每计费期末自动续订» s == .yes && !old

theorem alternative (withdraw cancel old : Bool) :
    (provide withdraw cancel old = true ↔ withdraw ∧ ¬cancel ∧ ¬old) ∧
    (withdraw → ¬cancel → (old || provide withdraw cancel old) = true) ∧
    provide true false false = true ∧ provide true false true = false ∧
    provide false false false = false := by
  cases withdraw <;> cases cancel <;> cases old <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.ModeLink
