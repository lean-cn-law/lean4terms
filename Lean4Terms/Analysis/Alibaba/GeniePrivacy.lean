import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced.Agreement

namespace Lean4Terms.Analysis.Alibaba.GeniePrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem voice :
    let s0 := observe [.«唤醒设备», .«收集语音素材», .«已关闭语音训练», .«已收音频», .«属语音素材»] []
    let s1 := observe [.«近场模式», .«已松开»] [.«持续按住开麦键»]
    paragraph_23244.scope .provider .effect .«启麦自动记录会话音频并执行指令» s0 = .yes ∧
    paragraph_23244.scope .provider .possibility .«以语音素材训练改进模型» s0 = .no ∧
    paragraph_23244.scope .provider .duty .«停止用音频文件训练» s0 = .yes ∧
    paragraph_15614.scope .provider .duty .«语音素材最长保存一百八十日» s0 = .yes ∧
    paragraph_23839.scope .provider .ban .«收集语音» s1 = .yes ∧
    paragraph_23839.scope .user .effect .«无法获得语音服务» s1 = .yes := by
  decide +kernel

theorem help :
    let s0 := observe [.«关闭客服训练开关», .«同轮对话», .«沟通记录去标识化», .«不能识别身份»] []
    paragraph_9277.scope .provider .effect .«用沟通记录内容训练客服模型» s0 = .no ∧
    paragraph_9277.scope .provider .duty .«停用上述信息训练» s0 = .yes ∧
    paragraph_9277.scope .provider .possibility .«同轮用上下文回答» s0 = .yes := by
  decide +kernel

theorem device :
    let s0 := observe [.«单独注销精灵», .«应用至少六点三点一», .«申请单独注销精灵»] [.«已注销淘宝»]
    let s1 := observe [.«天猫精灵车机版»] []
    paragraph_18302.scope .user .permission .«申请单独注销精灵» s0 = .yes ∧
    paragraph_18333.scope .user .noDuty .«注销淘宝» s0 = .yes ∧
    paragraph_18399.scope .user .effect .«三日内无法重新注册精灵» s0 = .yes ∧
    paragraph_18624.scope .user .effect .«绑定精灵账号同步注销不可单独恢复数据权益» s0 = .no ∧
    paragraph_18791.scope .provider .effect .«暂不支持直接注销» s1 = .yes ∧
    paragraph_18791.scope .user .permission .«退出登录解绑当前设备» s1 = .yes := by
  decide +kernel

theorem identity :
    let s0 := observe [.«使用快捷验证», .«物联产品有识别功能», .«识别到被标注人脸»] []
    paragraph_28271.scope .provider .ban .«收集生物信息» s0 = .yes ∧
    paragraph_27749.scope .external .effect .«设备方负责收用人脸信息» s0 = .yes ∧
    paragraph_27830.scope .provider .effect .«标记并推送消息» s0 = .yes := by
  decide +kernel

theorem tied :
    let s0 := observe [.«同业务实体控制», .«体验一致目的», .«共享敏感个人信息»] [.«安全管理水平不变»]
    paragraph_8250.scope .provider .possibility .«汇聚不同产品信息并加工标签用于相关服务» s0 = .no ∧
    paragraph_13401.scope .provider .duty .«再征授权同意» s0 = .yes := by
  decide +kernel

theorem review :
    let s0 := observe [.«自动决定显著影响合法权益», .«涉及商业秘密», .«侵害商业秘密»] []
    paragraph_18853.scope .user .claim .«要求解释» s0 = .yes ∧
    paragraph_18853.scope .provider .duty .«提供申诉方法» s0 = .no ∧
    paragraph_19632.scope .provider .effect .«无法响应请求» s0 = .yes := by
  decide +kernel

theorem closing :
    let s0 := observe [.«关闭个性化推荐», .«关闭权限», .«基本功能必需»] [.«提出删除请求»]
    paragraph_7705.scope .provider .effect .«不再按兴趣习惯推荐» s0 = .yes ∧
    paragraph_7705.scope .provider .duty .«联系技术人员删除相关信息» s0 = .no ∧
    paragraph_18043.scope .provider .effect .«无法响应调整» s0 = .yes ∧
    paragraph_22803.scope .provider .duty .«停止依对应权限收用» s0 = .yes := by
  decide +kernel

theorem guards :
    let s0 := observe [.«淘宝购生态设备», .«同意闪电连», .«已通电»] [.«在连接范围»]
    let s1 := observe [.«设备故障», .«开发调试需要», .«明确授权»] [.«确认上传», .«排除故障»]
    paragraph_25745.scope .provider .permission .«获取当前淘宝订单信息» s0 = .yes ∧
    paragraph_25745.scope .provider .effect .«自动连接» s0 = .no ∧
    paragraph_6980.scope .provider .permission .«发起上传申请» s1 = .yes ∧
    paragraph_6980.scope .provider .ban .«主动收集系统日志» s1 = .yes ∧
    paragraph_6980.scope .provider .duty .«二十四小时内删除系统日志» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.GeniePrivacy
