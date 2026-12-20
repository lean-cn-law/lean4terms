import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteServices
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem sync :
    let s0 := observe [.«首次手机登录», .«有关联钉钉账号», .«更改本端头像或昵称», .«在任一端修改热词声纹或声纹标注»] []
    paragraph_1604.scope .provider .effect .«默认取关联账号头像昵称» s0 = .yes ∧
    paragraph_1604.scope .parties .effect .«仅本端生效不反向同步» s0 = .yes ∧
    paragraph_1925.scope .provider .effect .«向另一端同步» s0 = .yes ∧
    paragraph_1816.scope .parties .effect .«与钉钉听记默认同步且不能单独关闭» s0 = .yes := by
  decide +kernel

theorem raw :
    let s0 := observe [.«QwenNote品牌硬件录入», .«转写完成»] [.«主动选择无痕模式»]
    let s1 := observe [.«QwenNote品牌硬件录入», .«转写完成», .«主动选择无痕模式»] []
    paragraph_2187.scope .provider .duty .«物理删除原始录音» s0 .modeOnly = .no ∧
    paragraph_2187.scope .provider .duty .«物理删除原始录音» s0 .brandAlways = .yes ∧
    paragraph_2187.scope .provider .duty .«物理删除原始录音» s1 .modeOnly = .yes ∧
    paragraph_2187.scope .provider .duty .«物理删除原始录音» s1 .brandAlways = .yes := by
  decide +kernel

theorem deletion :
    let s0 := observe [.«服务期内», .«为提供本服务», .«注销登录用钉钉账号», .«技术删除困难»] [.«法律法规另有规定»]
    paragraph_3830.scope .user .ban .«撤销数据处理许可» s0 = .yes ∧
    paragraph_3900.scope .user .permission .«随时通过产品内功能删除用户数据» s0 = .yes ∧
    paragraph_3415.scope .provider .duty .«删除相关信息» s0 = .no ∧
    paragraph_3415.scope .provider .duty .«匿名化或仅存储并作必要安全保护» s0 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«客户端通知», .«违反第七条», .«平台重大过失致损»] [.«官网公告»]
    paragraph_6759.scope .provider .duty .«提前七天通知» s0 .advanceOnBoth = .yes ∧
    paragraph_6759.scope .provider .duty .«提前七天通知» s0 .noticeOnWeb = .no ∧
    paragraph_5361.scope .provider .noDuty .«退还已收费用» s0 = .yes ∧
    paragraph_7272.scope .provider .power .«立即中止终止并要求赔偿» s0 = .yes ∧
    paragraph_6519.scope .parties .effect .«赔偿总额上限为相关服务实际支付总额» s0 = .no := by
  decide +kernel

theorem modes :
    let s0 := observe [] []
    paragraph_4777.scope .user .ban .«处理侮辱诽谤侵犯人格知识产权商业秘密等内容» s0 .common .upload = .yes ∧
    paragraph_4777.scope .user .ban .«处理侮辱诽谤侵犯人格知识产权商业秘密等内容» s0 .common .copy = .yes ∧
    paragraph_4777.scope .user .ban .«处理侮辱诽谤侵犯人格知识产权商业秘密等内容» s0 .common .store = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteServices
