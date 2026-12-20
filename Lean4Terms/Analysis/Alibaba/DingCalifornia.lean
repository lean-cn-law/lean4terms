import Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingCalifornia
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca
  (paragraph_41551 paragraph_40453 paragraph_42029 paragraph_26027 paragraph_28390
   paragraph_43520 paragraph_43689 paragraph_23423 paragraph_28630 paragraph_24106
   paragraph_15967 paragraph_26412 paragraph_21634)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf
  (paragraph_23217 paragraph_46313)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c
  (paragraph_54374 paragraph_65337)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_14700)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- In this scenario, treat the retention exception as a conflict with
    the assumed general deletion duty exactly when that exception applies.
    This is the listed public research ground alone. In particular no
    other service, legal or security ground is assumed to be active. -/
def research (need harm consent : Truth) : Truth :=
  let s : Evidence := fun
    | .«附件二适用» | .«公开或同行评议的公益科学历史统计研究» |
      .«遵守伦理和隐私法» => .yes
    | .«平台或服务商保留必要» => need
    | .«删除可能致无法完成或严重损害研究» => harm
    | .«此前已有知情同意» => consent
    | _ => .no
  paragraph_41551.scope .parties .effect .«加州列举的必要留存例外» s

def request (exception : Truth) : Evidence := fun
  | .«附件二适用» | .«已收并核验删除请求» | .«收到适用的删除请求» |
    .«位于相应地区» => .yes
  | .«附件与一般条款冲突» => exception
  | .«加州列举的必要留存例外» => exception
  | .«法定必须保留» => .no
  | _ => .unknown

theorem researchException (need harm consent : Truth) :
    let answer := research need harm consent
    let s := request answer
    answer = both (both need harm) consent ∧
    paragraph_40453.scope .provider .power .«拒绝删除» s = answer ∧
    paragraph_42029.scope .provider .duty .«删除或去标识并指示服务商采取类似行动» s =
      invert answer ∧
    paragraph_26027.scope .provider .duty .«删除个人数据» s = .yes ∧
    paragraph_28390.scope .parties .priority .«附件优先» s = answer ∧
    paragraph_23217.scope .provider .power .«永久删除全部账号内容数据» s = .unknown := by
  cases need <;> cases harm <;> cases consent <;> decide +kernel

/-- Receipt is established. Being verifiable is an input, not inferred
    from delivery. Use separate observations for the linked China policy. -/
theorem distinctClocks (verifiable : Truth) :
    let ca : Evidence := fun
      | .«附件二适用» | .«收到知情或删除请求» | .«收到行权请求» => .yes
      | .«收到可核验知情或删除请求» => verifiable
      | _ => .unknown
    let cn := observe [.«经指定渠道提出上述请求», .«按下列渠道提出请求»] []
    paragraph_43520.scope .provider .duty .«十五工作日内确认收件» ca = .yes ∧
    paragraph_43689.scope .provider .effort .«收到起四十五日内实质答复» ca = verifiable ∧
    paragraph_43689.scope .provider .duty .«收到起四十五日内实质答复» ca = .unknown ∧
    paragraph_23423.scope .provider .effort .«尽快原则一个月内答复» ca = .yes ∧
    paragraph_54374.scope .provider .duty .«十五天内联系» cn = .yes ∧
    paragraph_65337.scope .provider .duty .«十五天内回复请求» cn = .yes ∧
    paragraph_14700.scope .provider .duty .«十五天内答复» cn = .yes := by
  cases verifiable <;> decide +kernel

/-- The calendar comparison only covers the expressed 45-day target.
    It does not convert working days to calendar days or an effort to a debt. -/
theorem extension (arrival extra result : Nat) (h : extra ≤ 45) :
    let ca := observe [.«附件二适用», .«收到知情或删除请求»,
      .«收到可核验知情或删除请求», .«需要更多时间», .«知情或删除请求需延长»] []
    let cn := observe [.«经指定渠道提出上述请求»] []
    paragraph_43689.scope .provider .possibility .«再延长最多四十五日» ca = .yes ∧
    paragraph_43689.scope .provider .duty .«书面告知延期理由与期限» ca = .yes ∧
    paragraph_43520.scope .provider .duty .«十五工作日内确认收件» ca = .yes ∧
    paragraph_54374.scope .provider .duty .«十五天内联系» cn = .yes ∧
    (result ≤ arrival + 45 + extra → result ≤ arrival + 90) ∧
    (arrival + 90 ≤ arrival + 45 + 45) ∧ ¬ (arrival + 91 ≤ arrival + 45 + extra) := by
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by omega, by omega, by omega⟩

theorem controller (holds : Truth) :
    let s : Evidence := fun
      | .«组织分配企业账号登录» | .«由钉钉为企业受托处理» | .«位于相应地区» |
        .«请求导出或删除» | .«企业无法解决» | .«就企业控制者义务有冲突» => .yes
      | .«平台优先法定留存义务» => holds
      | _ => .unknown
    paragraph_28630.scope .organization .duty .«承担附件控制者义务» s = .yes ∧
    paragraph_24106.scope .user .permission .«联系平台» s = .yes ∧
    paragraph_15967.scope .provider .duty .«依法按企业指令协助答复» s = .yes ∧
    paragraph_26412.scope .provider .duty .«依企业指令保留或删除» s = invert holds ∧
    paragraph_21634.scope .parties .priority .«企业政策优先» s = .yes ∧
    paragraph_46313.scope .user .effect .«同意并受国际隐私政策约束»
      (observe [.«使用国际服务»] []) = .yes := by
  cases holds <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.DingCalifornia
