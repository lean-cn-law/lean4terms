import Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21.Agreement
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f.Agreement

namespace Lean4Terms.Analysis.ByteDance.FeishuExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21
  (paragraph_4045 paragraph_7158 paragraph_8760 paragraph_679 paragraph_8578)
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f
  (paragraph_1414 paragraph_4769 paragraph_11680 paragraph_1651)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def revoke (s : Evidence) : Truth :=
  paragraph_4045.scope .provider .duty .«收回相关产品访问权限» s

def buffer (s : Evidence) : Truth :=
  paragraph_7158.scope .provider .duty .«设置必要离职缓冲期» s

def resources (s : Evidence) : Truth :=
  paragraph_8760.scope .provider .effect .«文档日程群组应用等依设置转交主管或按规则删停» s

def transfer (s : Evidence) : Truth :=
  paragraph_1414.scope .provider .power .«转移身份下内容» s

def loginLoss (s : Evidence) : Truth :=
  paragraph_4769.scope .provider .effect .«对应飞书不能登录使用» s

/-- One authorized role has actually ended. Remaining facts concern the
    same role, not a different personal account with the same phone number. -/
def removed (departure instruction : Truth) : Evidence
  | .«企业账号» | .«被企业移除» | .«失去授权身份» | .«同手机号» | .«双身份» => .yes
  | .«企业账号注销» | .«统一账号已注销» => .no
  | .«离职» => departure
  | .«企业处置指示» => instruction
  | _ => .unknown

theorem removalProfile (departure instruction : Truth) :
    let s := removed departure instruction
    revoke s = .yes ∧ buffer s = .yes ∧ resources s = departure ∧
    transfer s = instruction ∧ loginLoss s = .no := by
  cases departure <;> cases instruction <;> decide +kernel

/-- No table keyed only by access revocation and the buffer obligation
    recovers the two independent content rules, even on this small family. -/
theorem accessAloneCannotRoute :
    ¬ ∃ route : Truth → Truth → Truth × Truth, ∀ s : Evidence,
      route (revoke s) (buffer s) = (resources s, transfer s) := by
  rintro ⟨route, h⟩
  have showResult (d i : Truth) : route .yes .yes = (d, i) := by
    obtain ⟨a, b, c, e, _⟩ := removalProfile d i
    simpa only [a, b, c, e] using h (removed d i)
  have hbad := (showResult .no .yes).symm.trans (showResult .yes .no)
  cases hbad

/-- Candidate record for the access desk. A positive flag sends the
    corresponding rule to review. It does not execute any content action. -/
structure Flags where
  cutoff : Truth
  reviewResources : Truth
  reviewTransfer : Truth
  accountDisabled : Truth
  deriving DecidableEq

def flags (s : Evidence) : Flags := ⟨revoke s, resources s, transfer s, loginLoss s⟩

theorem preservesUnresolvedSignals (departure instruction : Truth) :
    flags (removed departure instruction) = ⟨.yes, departure, instruction, .no⟩ := by
  cases departure <;> cases instruction <;> decide +kernel

theorem sharedPhoneDoesNotMergeRoles :
    let company := removed .no .yes
    let personal := observe [.«同手机号», .«双身份», .«个人账号»]
      [.«企业账号», .«失去授权身份», .«统一账号已注销»]
    paragraph_679.scope .provider .possibility .«同时关联个人和企业账号» company = .yes ∧
    paragraph_679.scope .provider .effect .«个人与企业分别适用相应规则» personal = .yes ∧
    flags company = ⟨.yes, .no, .yes, .no⟩ ∧
    flags personal = ⟨.no, .no, .no, .no⟩ := by decide +kernel

theorem ordinaryDeparture :
    let s := observe [.«企业账号», .«离职», .«失去授权身份»]
      [.«企业处置指示», .«统一账号已注销»]
    flags s = ⟨.yes, .yes, .no, .no⟩ ∧
    paragraph_1414.scope .provider .power .«删除身份下内容» s = .no := by decide +kernel

theorem cancelledPersonalAccount :
    let s := observe [.«统一账号已注销», .«个人账号», .«账号已注销», .«法定留存要求»,
      .«从服务中删除用户内容»] []
    loginLoss s = .yes ∧
    paragraph_4769.scope .provider .duty .«依约依法届期删除对应文件数据» s = .yes ∧
    paragraph_8578.scope .provider .duty .«删除或匿名化账号信息» s = .no ∧
    paragraph_8578.scope .provider .duty .«单独存储法定留存信息» s = .yes ∧
    paragraph_8578.scope .provider .ban .«日常业务使用留存信息» s = .yes ∧
    paragraph_11680.scope .otherUser .possibility .«继续使用或允许他人使用副本» s = .yes := by
  decide +kernel

theorem priorityRequiresEvidence :
    let s := observe [.«授权用户», .«企业账号», .«被企业移除», .«失去授权身份»,
      .«企业处置指示», .«同一事项冲突»] []
    revoke s = .yes ∧ transfer s = .yes ∧
    paragraph_1651.preference .«企业另约优先» s ⟨1651, "企业另约", "", .unknown⟩ = .unknown ∧
    paragraph_1651.preference .«企业另约优先» s ⟨1651, "企业另约", "synthetic", .yes⟩ = .yes := by
  decide +kernel

end Lean4Terms.Analysis.ByteDance.FeishuExit
