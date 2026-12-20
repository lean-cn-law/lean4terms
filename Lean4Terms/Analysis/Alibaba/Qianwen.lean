import Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393.Agreement

namespace Lean4Terms.Analysis.Alibaba.Qianwen
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem coverage :
    let s0 := observe [.«使用千问或相关服务», .«自动生成输出», .«识别联网意图», .«已标来源», .«涉及个人的输出»] [.«人工审核»]
    paragraph_3019.scope .parties .effect .«隐私使用政策模块条款及单独规则组成协议并同效» s0 = .yes ∧
    paragraph_3019.scope .user .effect .«视为同意全部协议» s0 = .yes ∧
    paragraph_5358.scope .provider .effect .«不构成对用户或第三方有约束力的要约或承诺» s0 = .yes ∧
    paragraph_1911.scope .provider .effect .«显示参考来源及相关内容» s0 = .yes ∧
    paragraph_1911.scope .provider .possibility .«回复有误» s0 = .yes ∧
    paragraph_1393.scope .user .ban .«用于对该人有潜在法律或实质影响的决策» s0 = .yes ∧
    paragraph_5358.scope .provider .effect .«不兑现» s0 = .unknown := by
  decide +kernel

theorem identity :
    let s0 := observe
      [.«使用同一身份认证», .«同一用户», .«名下至少一账号违反本协议», .«数据异常», .«针对个别违规的停服»]
      [.«需要停运», .«根本违约»]
    paragraph_1130.scope .user .effect .«视为同一用户» s0 = .yes ∧
    paragraph_9916.scope .user .permission .«充分举证» s0 = .yes ∧
    paragraph_10356.scope .provider .power .«取消部分或全部账号» s0 = .yes ∧
    paragraph_10155.scope .provider .power .«查封并终止服务» s0 = .no ∧
    paragraph_11452.scope .provider .duty .«依十四条提前通知» s0 = .no ∧
    paragraph_4382.scope .provider .power .«回收账号» s0 = .unknown := by
  decide +kernel

theorem marks :
    let s0 := observe [.«已申请移除显式标识», .«已获无显式标识内容», .«已申请并获取无显式标识内容», .«平台或场景要求标识»] []
    paragraph_7324.scope .provider .duty .«添加显式标识» s0 = .no ∧
    paragraph_7324.scope .provider .duty .«添加隐式标识» s0 .visibleOnly = .yes ∧
    paragraph_7324.scope .provider .duty .«添加隐式标识» s0 .bothMarks = .no ∧
    paragraph_7741.scope .user .ban .«移除遮挡篡改隐藏或试图规避默认显隐标识» s0 = .yes ∧
    paragraph_8006.scope .user .duty .«自加合规标识使最终用户知晓» s0 = .yes ∧
    paragraph_8318.scope .provider .duty .«至少保存六个月» s0 = .yes ∧
    paragraph_8408.scope .provider .effect .«文件仍含溯源隐标» s0 = .yes := by
  decide +kernel

theorem control :
    let s0 := observe [.«安全加密处理», .«严格去标识», .«输出存在相应权益»] [.«无法重新识别特定个人», .«公司书面许可»]
    let s1 := observe [.«安全加密处理», .«严格去标识», .«无法重新识别特定个人», .«公司书面许可»] []
    paragraph_9517.scope .user .effect .«双方间归用户» s0 = .yes ∧
    paragraph_9517.scope .provider .permission .«为提供维护开发改进服务使用内容» s0 = .no ∧
    paragraph_6001.scope .userOrThird .ban .«自动工具接入收集或处理» s0 = .yes ∧
    paragraph_6124.scope .userOrThird .ban .«控制访问读取干扰软件组件数据» s0 .common .authorize = .yes ∧
    paragraph_9517.scope .provider .permission .«为提供维护开发改进服务使用内容» s1 = .yes ∧
    paragraph_6333.scope .userOrThird .ban .«利用服务与生成内容研发竞争产品和模型» s1 = .no := by
  decide +kernel

theorem depart :
    let s0 := observe [.«电子书面通知», .«发送成功», .«反对已生效变更», .«自生效日起停用»] [.«生效前明示不接受», .«生效后继续使用»]
    let s1 := observe [.«生效前停止使用», .«生效前明示不接受»] []
    paragraph_10823.scope .provider .effect .«视为送达» s0 = .yes ∧
    paragraph_3351.scope .user .effect .«变更不生效力» s0 = .yes ∧
    paragraph_3351.scope .user .effect .«视为同意变更» s0 = .no ∧
    paragraph_11146.scope .user .power .«终止本协议» s0 = .no ∧
    paragraph_11117.scope .user .power .«终止本协议» s0 = .unknown ∧
    paragraph_11146.scope .user .power .«终止本协议» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Qianwen
