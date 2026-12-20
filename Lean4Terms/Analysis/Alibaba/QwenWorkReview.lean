import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkReview
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3
  (paragraph_9851 paragraph_9734 paragraph_2564 paragraph_9992 paragraph_3233
   paragraph_7274 paragraph_11543 paragraph_11424 paragraph_11665 paragraph_436
   paragraph_1904)
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce
  (paragraph_5695)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
  (paragraph_14338 paragraph_13415 paragraph_14117)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da
  (paragraph_4803)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49
  (paragraph_8035 paragraph_4775)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa
  (paragraph_1598)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def stop (view : Reading) (elapsed administrative judicial : Truth) : Truth :=
  let s : Evidence := fun
    | .«投诉人收声明后十五日届满» => elapsed
    | .«十五日内行政投诉» => administrative
    | .«十五日内起诉» => judicial
    | _ => .unknown
  paragraph_9851.scope .provider .duty .«及时终止所采取措施» s view

theorem alternative (elapsed administrative judicial : Truth) :
    let hub := observe [.«因投诉下架删除技能», .«提交反通知及证据»] []
    stop .neitherChallenge elapsed administrative judicial =
      both elapsed (invert (either administrative judicial)) ∧
    stop .oneMissingChallenge elapsed administrative judicial =
      both elapsed (invert (both administrative judicial)) ∧
    paragraph_5695.scope .provider .power .«决定是否恢复» hub = .yes ∧
    paragraph_5695.scope .provider .duty .«及时终止所采取措施» hub = .unknown := by
  cases elapsed <;> cases administrative <;> cases judicial <;> decide +kernel

/-- At the close of a day. Origin is platform receipt. No government
    complaint or lawsuit. A proposed notice to both parties records the
    complainant's actual receipt, keeping an absent delivery unknown. -/
def byDay (day : Nat) : Option Nat → Truth
  | none => stop .neitherChallenge .unknown .no .no
  | some receipt =>
    stop .neitherChallenge (if receipt + 15 ≤ day then .yes else .no) .no .no

theorem receipt (day delay : Nat) :
    ((byDay day (some 0) = .yes ∧ byDay day (some delay) = .no) ↔
      15 ≤ day ∧ day < delay + 15) ∧
    (byDay 15 (some 1) = .no ∧ byDay 16 (some 1) = .yes ∧ byDay 16 none = .unknown) ∧
    (let s := observe [.«收到合格通知», .«收到不侵权声明», .«无法提供资质证明»,
       .«因投诉下架删除技能», .«同一开发者累计认定侵权至少三次»] [.«涉及官方能力»]
     paragraph_9734.scope .provider .duty .«合理期内下架屏蔽断链等必要措施并通知开发者陈述申辩» s = .yes ∧
     paragraph_9851.scope .provider .duty .«转送投诉人» s = .yes ∧
     paragraph_2564.scope .provider .power .«下架能力» s = .yes ∧
     paragraph_9992.scope .provider .power .«冻结或注销» s = .yes ∧
     paragraph_5695.scope .user .permission .«提交反通知及不侵权证据» s = .yes) := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  have on (d : Nat) : byDay day (some d) = .yes ↔ d + 15 ≤ day := by
    simp only [byDay]
    split
    · exact ⟨fun _ => by assumption, fun _ => by decide +kernel⟩
    · exact ⟨fun impossible => False.elim (by revert impossible; decide +kernel),
        fun impossible => False.elim (by omega)⟩
  have off (d : Nat) : byDay day (some d) = .no ↔ day < d + 15 := by
    simp only [byDay]
    split
    · exact ⟨fun impossible => False.elim (by revert impossible; decide +kernel),
        fun impossible => False.elim (by omega)⟩
    · exact ⟨fun _ => by omega, fun _ => by decide +kernel⟩
  rw [on, off]

theorem copies (installed : Truth) :
    let s : Evidence := fun
      | .«已安装» | .«下架前已合法分发至使用者终端» => installed
      | .«开发者» | .«能力已下架» | .«争议确需继续保存» => .yes
      | .«平台决定终止开放平台服务» => .no
      | _ => .unknown
    let endAll := observe [.«平台决定终止开放平台服务», .«协议终止», .«服务终止»,
      .«与通用协议冲突», .«开放平台服务», .«平台规则已公布», .«规则与正文不一致»] [.«法律另定»]
    paragraph_3233.scope .parties .effect .«运营许可对该副本继续有效» s = installed ∧
    paragraph_7274.scope .user .duty .«依不低于承诺和法定标准删除匿名或停止处理终端用户数据» s = .yes ∧
    paragraph_7274.scope .user .duty .«严格限权限必要范围» s = .yes ∧
    paragraph_11543.scope .parties .effect .«未安装终端用户无法再浏览安装» s = invert installed ∧
    paragraph_11543.scope .provider .permission .«安排继续使用更新或其他合理处理» s = installed ∧
    paragraph_11424.scope .provider .duty .«合理期提供导出已上传能力及相关数据便利» s = .no ∧
    paragraph_11424.scope .provider .duty .«合理期提供导出已上传能力及相关数据便利» endAll = .yes ∧
    paragraph_14338.scope .provider .noDuty .«恢复导出或保留数据» endAll = .yes ∧
    paragraph_11665.scope .parties .effect .«知产授权数据合规保密违约责任限制与争议等继续有效» endAll =
      .yes ∧
    paragraph_436.scope .parties .priority .«本协议优先于通用协议» endAll = .yes ∧
    paragraph_1904.scope .parties .priority .«以规则为准» endAll = .unknown := by
  cases installed <;> decide +kernel

theorem allegation (confirmed : Truth) :
    let s : Evidence := fun
      | .«已有违约» | .«核实认定违规或违反本规则» | .«确认违反本协议» |
        .«确定侵权陈述属实» => confirmed
      | .«收到违约举报» | .«收到举报» | .«收到他人举报或投诉» | .«收到知产权利人合格通知» |
        .«合理怀疑风险滥用欺诈侵权违法或投诉争议» => .yes
      | _ => .unknown
    paragraph_13415.scope .provider .power .«免通知删除屏蔽内容限停终账号与服务及追责» s
      .reportSuffices = .yes ∧
    paragraph_13415.scope .provider .power .«免通知删除屏蔽内容限停终账号与服务及追责» s
      .violationRequired = confirmed ∧
    paragraph_14117.scope .provider .power .«无需事先通知立即限停终访问使用» s = .yes ∧
    paragraph_4803.scope .provider .power .«处置账号» s = confirmed ∧
    paragraph_8035.scope .provider .power .«随时无通知删除» s = confirmed ∧
    paragraph_4775.scope .provider .duty .«删除或禁用相关内容» s = confirmed ∧
    paragraph_1598.scope .provider .duty .«依法尽快处理» s = .yes := by
  cases confirmed <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenWorkReview
