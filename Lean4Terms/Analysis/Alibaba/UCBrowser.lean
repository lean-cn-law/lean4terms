import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCBrowser
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem guest :
    let s0 := observe [.«适用游客版本», .«游客模式», .«深度清理»] [.«UC公司过错», .«游客账号丢失»]
    paragraph_3251.scope .user .possibility .«丢失付费充值记录和衍生品» s0 = .yes ∧
    paragraph_3251.scope .user .effect .«无法跨设备登录» s0 = .yes ∧
    paragraph_3251.scope .provider .disclaimer .«游客账号丢失损失赔偿» s0 = .no ∧
    paragraph_10167.scope .user .liability .«账号含游客号全部行为结果» s0 = .yes := by
  decide +kernel

theorem accept :
    let s0 := observe [.«不同意变更», .«变更生效前», .«停止使用»] [.«明示拒绝变更»]
    let s1 := observe [.«仍不同意已生效变更», .«自生效日起停用»] [.«变更生效前»]
    paragraph_1520.scope .user .permission .«生效前联系反馈» s0 = .yes ∧
    paragraph_16607.scope .user .power .«终止协议» s0 = .no ∧
    paragraph_1520.scope .user .effect .«变更不生效» s1 = .yes ∧
    paragraph_16607.scope .user .power .«终止协议» s1 = .no := by
  decide +kernel

theorem written :
    let s0 := observe
      [.«第三方智能体或自动化程序», .«事先明确书面许可», .«触发安全校验», .«公司书面许可», .«商业运营目的»]
      [.«完成必要安全合规评估»]
    paragraph_2550.scope .external .ban .«访问调用操作产品服务» s0 = .yes ∧
    paragraph_2550.scope .external .duty .«如实响应配合» s0 = .yes ∧
    paragraph_10858.scope .userOrThird .ban .«自动化接入服务或收集处理内容» s0 = .no ∧
    paragraph_11452.scope .userOrThird .ban .«商业使用或为第三方利益使用» s0 = .no ∧
    paragraph_1997.scope .user .ban .«安装使用运行产品» s0 = .yes := by
  decide +kernel

theorem prompt :
    let s0 := observe
      [.«AI生成输出», .«平台自身AI功能生成», .«存在相关权益», .«上传内容», .«发布内容», .«技术核验»]
      [.«UC公司允许», .«用户声明»]
    let s1 := observe [.«输出安全筛选通过»] [.«输入安全筛选通过»]
    paragraph_8097.scope .user .effect .«与公司之间输出权益归用户» s0 = .yes ∧
    paragraph_6961.scope .user .ban .«将AI服务及输出用于商业化» s0 = .yes ∧
    paragraph_7429.scope .provider .duty .«在交互界面显著提示AI生成» s0 = .yes ∧
    paragraph_7429.scope .user .duty .«主动如实声明是否含AI生成信息» s0 = .yes ∧
    paragraph_7429.scope .provider .power .«标含或疑似含AI» s0 = .yes ∧
    paragraph_7429.scope .provider .possibility .«在文件元数据嵌入传播信息» s0 = .yes ∧
    paragraph_6095.scope .provider .effect .«不生成且返回安全兜底结果» s1 = .yes ∧
    paragraph_6144.scope .provider .effect .«按指令生成相应模态数据» s1 = .no ∧
    paragraph_6209.scope .provider .effect .«返回结果» s1 = .no := by
  decide +kernel

theorem proof :
    let s0 := observe [.«数据异常», .«充分举证», .«在平台内»] [.«合理解释», .«所发信息违约»]
    paragraph_15290.scope .user .effect .«认定为违约» s0 .eitherResponseMissing = .yes ∧
    paragraph_15290.scope .user .effect .«认定为违约» s0 .bothResponsesMissing = .no ∧
    paragraph_15440.scope .provider .power .«立即删屏或暂停查封注销账号» s0 = .no ∧
    paragraph_15554.scope .provider .power .«扣划违约金» s0 = .unknown := by
  decide +kernel

theorem service :
    let s0 := observe
      [.«维护等影响付费服务», .«维护等致短期不能正常使用», .«设备系统维护故障或安全因素致未满足要求», .«付费功能或服务»]
      [.«已尽善意管理», .«修改服务», .«终止服务»]
    let s1 := observe [.«付费功能或服务», .«终止服务», .«因违规个别终止或中止»] []
    paragraph_9299.scope .provider .disclaimer .«中断删除存储失败瑕疵延后等违约责任» s0 = .no ∧
    paragraph_9736.scope .provider .disclaimer .«短期不能使用责任» s0 = .yes ∧
    paragraph_9736.scope .provider .effort .«事前通知» s0 = .yes ∧
    paragraph_9985.scope .provider .duty .«合理提醒» s0 = .no ∧
    paragraph_9985.scope .provider .duty .«合理提醒» s1 = .yes ∧
    paragraph_16973.scope .provider .effect .«不属于停运» s1 = .yes ∧
    paragraph_17072.scope .provider .duty .«依法处理保障权益并提前六十日公告» s1 = .no := by
  decide +kernel

theorem content :
    let s0 := observe [.«已获权内容被侵权», .«发布或上传内容», .«平台要求代维权材料», .«收到投诉举报»] []
    paragraph_14548.scope .provider .permission .«在浏览器服务内合理使用含肖像表演音乐声音等权利元素» s0 = .yes ∧
    paragraph_14672.scope .provider .power .«独立决定并实施维权» s0 = .yes ∧
    paragraph_14672.scope .user .duty .«配合出具书面证明文件» s0 = .yes ∧
    paragraph_12952.scope .provider .duty .«及时受理和处理» s0 = .yes ∧
    paragraph_9838.scope .provider .noDuty .«处理违规违法内容» s0 = .yes ∧
    paragraph_11982.scope .user .ban .«邪教迷信信息» s0 .common .distribute = .yes := by
  decide +kernel

theorem closure :
    let s0 := observe [.«协议终止», .«存续期间产生订单», .«法律明定»] []
    paragraph_17299.scope .provider .noDuty .«披露账号信息给用户或指定第三方» s0 = .no ∧
    paragraph_17362.scope .provider .power .«追究既往违约责任» s0 = .yes ∧
    paragraph_17483.scope .provider .power .«关闭交易订单» s0 = .yes ∧
    paragraph_17483.scope .provider .duty .«关闭交易订单» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCBrowser
