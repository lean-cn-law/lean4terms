import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWork
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem intervene :
    let s0 := observe
      [.«环境资源操作», .«未及时制止», .«文件操作», .«数据删除篡改损坏覆盖不可恢复误传误公开或丢失»]
      [.«已启用», .«已授权», .«已确认», .«已配置», .«有合理制止机会», .«平台基于用户指令操作»]
    let s1 := observe [.«环境资源操作», .«已确认»] []
    paragraph_2553.scope .user .effect .«视作本人发起或许可» s0 .literalOmission = .yes ∧
    paragraph_2553.scope .user .effect .«视作本人发起或许可» s0 .stopOpportunity = .no ∧
    paragraph_3004.scope .parties .possibility .«因误解上下文幻觉故障等误删改覆盖发送或不可恢复丢失» s0 = .yes ∧
    paragraph_3394.scope .user .effect .«视为用户操作延伸» s0 = .no ∧
    paragraph_6668.scope .provider .noDuty .«恢复数据» s0 = .yes ∧
    paragraph_2553.scope .user .effect .«视作本人发起或许可» s1 .stopOpportunity = .yes := by
  decide +kernel

theorem order :
    let s0 := observe
      [.«订单另约», .«调用执行任务效果不如预期», .«自动任务或循环调用致损», .«平台主动终止收费服务», .«输出含承诺赔偿保证和解道歉退款等»]
      [.«因用户原因»]
    paragraph_1525.scope .parties .priority .«订单采购约定优先» s0 = .yes ∧
    paragraph_3776.scope .user .ban .«据模型内容主张权利或要求平台履约» s0 = .yes ∧
    paragraph_5745.scope .parties .effect .«已付不退且已用资源积分不补发折现» s0 = .no ∧
    paragraph_5745.scope .user .duty .«支付已发生费用» s0 = .yes ∧
    paragraph_5912.scope .provider .disclaimer .«超额费用资源耗尽中断或经济损失» s0 = .yes ∧
    paragraph_13972.scope .provider .duty .«依法律订单或届时公示规则处理未履行部分» s0 = .yes := by
  decide +kernel

theorem membership :
    let s0 := observe [.«作为成员加入组织», .«已退出组织», .«服务终止», .«协议终止»] [.«管理必要», .«法律另定»]
    paragraph_4335.scope .user .liability .«与组织连带承担账户活动和费用» s0 = .yes ∧
    paragraph_11237.scope .administrator .permission .«查阅账号活动与相关个人信息» s0 (toward := some .user) = .no ∧
    paragraph_11647.scope .user .claim .«依法要求删除或转移相关个人信息» s0 = .yes ∧
    paragraph_14338.scope .provider .noDuty .«恢复导出或保留数据» s0 = .yes ∧
    paragraph_14467.scope .parties .effect .«第7及12至16及18至19章继续有效约束用户» s0 = .yes := by
  decide +kernel

theorem notes :
    let s0 := observe
      [.«使用千问办公听记», .«办理听记关联», .«主动授权», .«含他人权益内容的录音», .«有其他合法基础», .«听记涉及重要事项»]
      [.«已注册钉钉», .«相关人同意»]
    paragraph_4746.scope .provider .effect .«生成仅供该功能未激活账号且不自动成为钉钉客户端用户» s0 = .yes ∧
    paragraph_7302.scope .user .duty .«核对原始录音» s0 = .yes ∧
    paragraph_9297.scope .user .ban .«处理含他人权益内容的录音» s0 .recordingBoth = .yes ∧
    paragraph_9297.scope .user .ban .«处理含他人权益内容的录音» s0 .recordingEither = .no ∧
    paragraph_10730.scope .provider .effect .«默认开启同步且不可单关» s0 = .yes := by
  decide +kernel

theorem control :
    let s0 := observe
      [.«充分人类监督», .«冗余控制», .«专业保障», .«法律允许», .«收到违约举报», .«平台已发布通知», .«向平台发协议通知请求沟通»]
      [.«已有违约», .«平台实际收到»]
    let s1 := observe [.«充分人类监督», .«专业保障», .«法律允许»] [.«冗余控制»]
    paragraph_9426.scope .user .ban .«用于高风险伤害重大财损环境损害或关键业务中断场景» s0 = .no ∧
    paragraph_13415.scope .provider .power .«免通知删除屏蔽内容限停终账号与服务及追责» s0 .reportSuffices = .yes ∧
    paragraph_13415.scope .provider .power .«免通知删除屏蔽内容限停终账号与服务及追责» s0 .violationRequired = .no ∧
    paragraph_14616.scope .parties .effect .«发出或发布视为送达» s0 = .yes ∧
    paragraph_14750.scope .parties .effect .«视为平台已收» s0 = .no ∧
    paragraph_9426.scope .user .ban .«用于高风险伤害重大财损环境损害或关键业务中断场景» s1 = .yes := by
  decide +kernel

theorem training :
    let s0 := observe [.«提供服务所必需受托方»] [.«规定目的必要技术日志», .«不可复原匿名统计»]
    let s1 := observe [.«不可复原匿名统计»] []
    paragraph_7508.scope .provider .ban .«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品» s0 = .yes ∧
    paragraph_7508.scope .external .ban .«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品» s0 (toward := some .user) = .yes ∧
    paragraph_7508.scope .provider .ban .«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品» s1 = .no ∧
    paragraph_7508.scope .parties .effect .«不视为本条训练改进优化使用» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWork
