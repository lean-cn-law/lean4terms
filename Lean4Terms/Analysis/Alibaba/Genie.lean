import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60.Agreement

namespace Lean4Terms.Analysis.Alibaba.Genie
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem complaint :
    let s0 := observe [.«接获违法违规举报», .«接获举报或投诉», .«收到符合情形的反映»] [.«确认违反协议»]
    let s1 := observe [.«接获举报或投诉», .«确认违反协议», .«违规情节严重»] []
    paragraph_11255.scope .provider .power .«不经通知删屏内容» s0 = .yes ∧
    paragraph_16765.scope .provider .power .«不经通知删除并警告限功暂停封禁关闭账号» s0 = .no ∧
    paragraph_16463.scope .provider .duty .«及时受理处理反馈结果» s0 = .yes ∧
    paragraph_16765.scope .provider .power .«不经通知删除并警告限功暂停封禁关闭账号» s1 = .yes ∧
    paragraph_13889.scope .provider .duty .«一并追究法律责任» s1 = .yes := by
  decide +kernel

theorem transfer :
    let s0 := observe
      [.«合法占有使用内置设备», .«完全守约», .«通过内置设备使用助手», .«转让终端所有权», .«内置设备», .«使用语音助手»]
      [.«自有精灵设备»]
    paragraph_3178.scope .user .permission .«限当前内置设备有限非独占不可转让使用助手» s0 = .yes ∧
    paragraph_3178.scope .user .ban .«复制或另装助手软件» s0 = .yes ∧
    paragraph_9985.scope .user .liability .«转让引发的风险后果» s0 = .yes ∧
    paragraph_5630.scope .user .duty .«绑定内置设备相关账号与精灵账号» s0 = .yes ∧
    paragraph_5630.scope .parties .effect .«第三条前四款登录配网适用» s0 = .no := by
  decide +kernel

theorem sharing :
    let s0 := observe [.«自有精灵设备», .«主子同意绑定», .«绑定成功», .«家庭或非本人使用», .«授权用户使用», .«天猫精灵明显过错»] []
    paragraph_4529.scope .provider .effect .«主账号名设备和交互信息同步给子号» s0 = .yes ∧
    paragraph_5286.scope .user .duty .«保证家人及其他使用者知悉并同意签约» s0 = .yes ∧
    paragraph_5286.scope .user .liability .«授权用户行为后果全部责任» s0 = .no ∧
    paragraph_5104.scope .user .liability .«通过账户进行的全部活动» s0 = .yes := by
  decide +kernel

theorem intellectual :
    let s0 := observe [.«遵约守法», .«使用人工智能服务», .«提供改进智能服务»] [.«平台及权利人书面同意», .«充分保障个人权益»]
    let s1 := observe [.«平台及权利人书面同意», .«充分保障个人权益», .«提供改进智能服务»] []
    paragraph_7109.scope .user .effect .«输入及相应输出权益归用户或合法权利人» s0 = .yes ∧
    paragraph_7321.scope .user .ban .«用生成结果训练或优化模型» s0 = .yes ∧
    paragraph_7357.scope .provider .permission .«处理输入及反馈训练优化模型» s0 = .no ∧
    paragraph_7321.scope .user .ban .«用生成结果训练或优化模型» s1 = .no ∧
    paragraph_7357.scope .provider .permission .«处理输入及反馈训练优化模型» s1 = .yes := by
  decide +kernel

theorem termination :
    let s0 := observe
      [.«业务重大调整», .«已注销淘宝», .«已绑定淘宝», .«自有精灵设备»]
      [.«提前十五天合理告知», .«违规被淘宝终止服务», .«违规被支付宝终止服务»]
    paragraph_15306.scope .provider .power .«终止服务及协议» s0 = .no ∧
    paragraph_15567.scope .provider .power .«立即终止协议并依规处罚» s0 = .no ∧
    paragraph_4161.scope .user .effect .«绑定精灵账号同步注销不可单独恢复数据权益» s0 = .yes := by
  decide +kernel

theorem thirdParty :
    let s0 := observe [.«同时使用第三方技能», .«与第三方服务争议», .«天猫精灵过错导致»] [.«法律明定»]
    paragraph_12860.scope .provider .permission .«传递交互指令相关信息» s0 (toward := some .external) = .yes ∧
    paragraph_12762.scope .provider .disclaimer .«第三方服务争议责任» s0 = .no ∧
    paragraph_12972.scope .provider .effort .«协调争议» s0 = .yes ∧
    paragraph_12972.scope .provider .disclaimer .«协调效果保证» s0 = .yes := by
  decide +kernel

theorem tech :
    let s0 := observe [.«拥有精灵硬件和适配物联设备», .«自动发现开启», .«自动连接开启», .«确认合法拥有设备»] [.«已授权连接»]
    paragraph_3642.scope .provider .duty .«自动寻找并请求授权» s0 = .yes ∧
    paragraph_3642.scope .user .permission .«语音或应用授权» s0 = .yes ∧
    paragraph_3642.scope .provider .duty .«自动连接对应设备» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Genie
