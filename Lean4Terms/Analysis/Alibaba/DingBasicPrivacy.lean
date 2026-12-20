import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingBasicPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem consent :
    let s0 := observe [.«同意基本功能政策», .«使用收集个人信息的拓展功能», .«钉钉工作台入口访问千问办公»] []
    paragraph_288.scope .provider .effect .«不代表拓展收集同意» s0 = .yes ∧
    paragraph_288.scope .provider .duty .«另行征求同意» s0 = .yes ∧
    paragraph_1493.scope .user .effect .«同意千问办公协议及政策» s0 = .yes ∧
    paragraph_1325.scope .provider .effect .«基于钉钉账号开通千问办公账号» s0 = .unknown := by
  decide +kernel

theorem request :
    let s0 := observe [.«撤回同意», .«技术删除困难», .«经指定渠道提出上述请求», .«涉及商业秘密»] []
    let s1 := observe [.«撤回同意»] [.«技术删除困难», .«法定保存期未满»]
    paragraph_13840.scope .user .permission .«联系客服请求删除» s0 = .yes ∧
    paragraph_13840.scope .provider .duty .«主动删除个人信息» s0 = .no ∧
    paragraph_13975.scope .provider .ban .«存储及必要安全措施以外处理» s0 = .yes ∧
    paragraph_14700.scope .provider .duty .«十五天内答复» s0 = .yes ∧
    paragraph_15214.scope .provider .effect .«无法响应请求» s0 = .yes ∧
    paragraph_13840.scope .provider .duty .«主动删除个人信息» s1 = .yes := by
  decide +kernel

theorem mobile :
    let s0 := observe [] [.«个人用户»]
    let s1 := observe [.«个人用户», .«主动注销账号»] []
    paragraph_14397.scope .organization .permission .«手机工作台或网页后台依提示解散企业» s0 = .yes ∧
    paragraph_14543.scope .provider .effect .«仅支持手机发起注销» s0 .mobileAll = .yes ∧
    paragraph_14543.scope .provider .effect .«仅支持手机发起注销» s0 .mobilePersonal = .no ∧
    paragraph_14543.scope .provider .effect .«仅支持手机发起注销» s1 .mobilePersonal = .yes ∧
    paragraph_14543.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» s1 = .yes := by
  decide +kernel

theorem attendance :
    let s0 := observe [.«防考勤作弊», .«本人打卡», .«属组织管理员», .«点击打卡»] []
    paragraph_5500.scope .administrator .permission .«查看是否疑似作弊» s0 (toward := some .user) = .yes ∧
    paragraph_5500.scope .provider .ban .«向管理员或第三方提供前述设备数据» s0 = .yes ∧
    paragraph_5500.scope .provider .effect .«采集系统交互事件判断自动化» s0 = .yes := by
  decide +kernel

theorem localOnly :
    let s0 := observe [.«会议发起人», .«本地录制»] [.«云录制»]
    let s1 := observe [.«会议发起人», .«云录制»] []
    paragraph_2838.scope .user .effect .«会议发起人拥有录制文件» s0 .allRecordingFiles = .yes ∧
    paragraph_2838.scope .user .effect .«会议发起人拥有录制文件» s0 .cloudRecordingOnly = .no ∧
    paragraph_2838.scope .user .effect .«会议发起人拥有录制文件» s1 .allRecordingFiles = .yes ∧
    paragraph_2838.scope .user .effect .«会议发起人拥有录制文件» s1 .cloudRecordingOnly = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingBasicPrivacy
