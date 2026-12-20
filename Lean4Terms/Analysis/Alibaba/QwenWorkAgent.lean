import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkAgent
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
  (paragraph_2553 paragraph_3394 paragraph_3114 paragraph_9426 paragraph_3004
   paragraph_6668 paragraph_2330 paragraph_2222)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3
  (paragraph_6176 paragraph_8889 paragraph_3805)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
  (paragraph_1865)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa
  (paragraph_730 paragraph_571)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Test a resource operation that nobody stopped. No prior enabling,
    configuration, or confirmation. Authorization remains an independent input. -/
def facts (room permitted : Truth) : Evidence := fun
  | .«有合理制止机会» => room
  | .«已授权» | .«终端用户授权» => permitted
  | .«已启用» | .«已配置» | .«已确认» | .«平台基于用户指令操作» => .no
  | .«环境资源操作» | .«未及时制止» | .«终端用户知情» | .«能力含高风险操作» => .yes
  | _ => .unknown

def attributed (r : Reading) (room permitted : Truth) : Truth :=
  paragraph_2553.scope .user .effect .«视作本人发起或许可» (facts room permitted) r

def forbidden (room permitted : Truth) : Truth :=
  paragraph_6176.scope .user .ban .«自动执行高风险操作» (facts room permitted)

theorem omission (room permitted : Truth) :
    attributed .literalOmission room permitted = .yes ∧
    attributed .stopOpportunity room permitted = either permitted room ∧
    forbidden room permitted = invert permitted ∧
    paragraph_8889.scope .user .ban .«自动执行高风险操作» (facts room permitted) =
      invert permitted ∧
    paragraph_2553.scope .user .liability .«负全部风险后果责任» (facts room permitted)
      .stopOpportunity = either permitted room ∧
    paragraph_3394.scope .user .effect .«视为用户操作延伸» (facts room permitted) = .no := by
  cases room <;> cases permitted <;> decide +kernel

/-- Proposed intervention window, measured from actual notice. A delay
    includes the time to deliver the stop request. Equality counts as timely.
    It protects the attribution decision, not the separate authorization gate. -/
def window (received delay sent : Nat) : Truth :=
  if received + delay ≤ sent then .yes else .no

theorem cutoff (received delay sent : Nat) :
    let room := window received delay sent
    (attributed .stopOpportunity room .no = .yes ↔ received + delay ≤ sent) ∧
    attributed .literalOmission room .no = .yes ∧
    forbidden room .no = .yes ∧ attributed .stopOpportunity room .yes = .yes ∧
    (attributed .stopOpportunity (window 10 2 11) .no = .no ∧
     attributed .stopOpportunity (window 10 2 12) .no = .yes) := by
  dsimp only
  by_cases h : received + delay ≤ sent
  · rw [show window received delay sent = .yes from ite_eq_left h, show (received + delay ≤ sent) = True from propext (iff_true_intro h)]
    decide +kernel
  · rw [show window received delay sent = .no from ite_eq_right h, show (received + delay ≤ sent) = False from propext (iff_false_intro h)]
    decide +kernel

theorem layered (lawful : Truth) :
    let s : Evidence := fun
      | .«法律允许» => lawful
      | .«代理高风险操作» | .«文件操作» | .«能力含可能现实影响或不可逆操作» |
        .«能力含高风险操作» | .«充分人类监督» | .«冗余控制» | .«专业保障» |
        .«终端用户授权» | .«终端用户知情» | .«鉴权失败» |
        .«数据删除篡改损坏覆盖不可恢复误传误公开或丢失» => .yes
      | _ => .unknown
    paragraph_3114.scope .user .duty .«建维隔离最小权限人工复核高风险双确认限额备份等必要措施» s = .yes ∧
    paragraph_1865.scope .user .advice .«事先人工确认» s = .yes ∧
    paragraph_9426.scope .user .ban .«用于高风险伤害重大财损环境损害或关键业务中断场景» s =
      invert lawful ∧
    paragraph_6176.scope .user .ban .«自动执行高风险操作» s = .no ∧
    paragraph_6176.scope .user .ban .«强行执行» s = .yes ∧
    paragraph_6176.scope .user .duty .«按说明提供降级路径» s = .yes ∧
    paragraph_8889.scope .user .duty .«设置清晰提示权限控制和必要确认机制» s = .yes ∧
    paragraph_3004.scope .parties .possibility .«因误解上下文幻觉故障等误删改覆盖发送或不可恢复丢失» s =
      .yes ∧
    paragraph_6668.scope .provider .noDuty .«恢复数据» s = .yes := by
  cases lawful <;> decide +kernel

/-- Three different actions: a documented call, a separately licensed external agent outside that interface, and an unlicensed assessment. -/
theorem interface (evaluated : Truth) :
    let call := observe [.«依约依接入规则文档调用接口使用数据»] []
    let test := observe [] [.«事先书面同意», .«平台或关联方许可»]
    let s : Evidence := fun
      | .«完成必要安全合规评估» => evaluated
      | .«事前明确书面许可» |
        .«平台事先书面许可» | .«第三方智能体或自动程序» => .yes
      | .«依协议用平台提供允许方式能力» => .no
      | _ => .unknown
    paragraph_3805.scope .parties .effect .«不视作违反本条» call = .yes ∧
    paragraph_730.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s
      .bothChecks = invert evaluated ∧
    paragraph_730.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s
      .writtenException = .no ∧
    paragraph_571.scope .anyone .ban .«扫描探测系统或以自动方式等擅取用内容» test
      .common .assist = .yes ∧
    paragraph_2330.scope .user .ban .«基准压力公开评测或披露测试结果» test = .yes ∧
    paragraph_2222.scope .user .ban .«绕过破坏测试探测规避削弱访问限流安全过滤使用或计费机制» test = .yes := by
  cases evaluated <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenWorkAgent
