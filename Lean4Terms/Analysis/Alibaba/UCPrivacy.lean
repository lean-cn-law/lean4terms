import Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem privateMode :
    let s0 := observe [.«使用无痕模式», .«退出无痕模式», .«搜索», .«已登录»] [.«开启书签云同步», .«关闭书签云同步», .«用户同意»]
    paragraph_1673.scope .provider .effect .«清除本地搜索浏览史缓存及Cookie并不展示» s0 = .yes ∧
    paragraph_1673.scope .provider .effect .«仍收设备与服务日志并用于优化» s0 = .yes ∧
    paragraph_1546.scope .provider .effect .«自动收集设备及日志用于识别适配展示与运营» s0 = .yes ∧
    paragraph_1850.scope .provider .effect .«同步书签到服务器» s0 = .no ∧
    paragraph_1850.scope .user .permission .«删除云端书签» s0 = .no ∧
    paragraph_2320.scope .provider .ban .«向第三方广告平台分享搜索记录作跨平台推荐» s0 = .yes := by
  decide +kernel

theorem training :
    let s0 := observe [.«已去标识化», .«无法识别身份», .«严格去标识化», .«改变收集特定目的»] [.«已安全加密»]
    paragraph_3983.scope .provider .effect .«用沟通资料训练智能客服» s0 = .yes ∧
    paragraph_5440.scope .provider .effect .«机器学习模型训练分析挖掘用于优化研发决策» s0 = .no ∧
    paragraph_5385.scope .provider .duty .«事先获同意» s0 = .yes := by
  decide +kernel

theorem afterRequest :
    let s0 := observe [.«无法自助注销», .«信息权利请求或投诉», .«适用所举电商法义务»] [.«主动注销完成»]
    let s1 := observe
      [.«主动注销完成», .«技术难以删除», .«已删相关信息», .«暂不能清除备份», .«决定响应删除请求», .«接收方独立获授权»]
      [.«法规另定»]
    paragraph_9047.scope .user .permission .«联系客服申请注销» s0 = .yes ∧
    paragraph_9047.scope .provider .duty .«停止服务» s0 = .no ∧
    paragraph_9316.scope .provider .duty .«十五天内答复» s0 = .yes ∧
    paragraph_9429.scope .provider .possibility .«先验证身份再处理» s0 = .yes ∧
    paragraph_9676.scope .provider .duty .«自交易完成至少保存三年商品服务及交易信息» s0 = .yes ∧
    paragraph_9047.scope .provider .duty .«匿名化或仅存储保护» s1 = .yes ∧
    paragraph_8381.scope .provider .duty .«安全存储限制其他处理至备份可清或匿名化» s1 = .yes ∧
    paragraph_8303.scope .provider .effort .«同时通知接收主体要求及时删除» s1 = .no := by
  decide +kernel

theorem transfer :
    let s0 := observe [.«境内产生或收集», .«为履行用户合同», .«按要求缔约履约必要», .«接收转移信息», .«改变处理方式»] [.«单独同意»]
    paragraph_9939.scope .provider .duty .«境内服务器存储» s0 = .yes ∧
    paragraph_9939.scope .provider .ban .«向境外提供个人信息» s0 = .no ∧
    paragraph_7379.scope .external .noDuty .«合作方使用需授权同意» s0 (toward := some .user) = .yes ∧
    paragraph_6882.scope .external .duty .«重新获同意» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCPrivacy
