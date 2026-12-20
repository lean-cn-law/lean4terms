import Lean4Terms.Corporations.Alibaba.Quark.CN.DriveReference.Effective20230606H94605c5f.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkLinked
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.DriveReference.Effective20230606H94605c5f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem writ :
    let s0 := observe [.«书面投诉», .«认为权益被侵犯»] [.«依法成立组织»]
    paragraph_6278.scope .user .duty .«提供书面通知» s0 = .yes ∧
    paragraph_6333.scope .user .duty .«提交权利人姓名联系方式地址» s0 = .yes ∧
    paragraph_6355.scope .user .duty .«提交权属证明» s0 = .yes ∧
    paragraph_6373.scope .user .duty .«说明涉嫌侵权具体情况» s0 = .yes ∧
    paragraph_6386.scope .user .duty .«提供网络具体位置» s0 = .yes ∧
    paragraph_6408.scope .user .duty .«加入真实准确完整担责声明» s0 = .yes ∧
    paragraph_6460.scope .organization .duty .«签署加盖公章» s0 = .no ∧
    paragraph_6492.scope .user .duty .«按地址书面寄送上述材料» s0 = .yes := by
  decide +kernel

theorem output :
    let s0 := observe
      [.«公开上传发布作品», .«使用人工智能类服务», .«遵约守法», .«第八点四AI服务», .«夸克故意或重大过失致损»]
      [.«网盘等私密空间资源», .«法规另定», .«双方另有约定»]
    paragraph_3852.scope .user .effect .«输入输出权益归用户或依法享权人» s0 = .yes ∧
    paragraph_4415.scope .user .effect .«有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用» s0 = .yes ∧
    paragraph_6031.scope .user .liability .«因生成使用下载传播取得内容所致损害» s0 = .no := by
  decide +kernel

theorem capacity :
    let s0 := observe [.«成人不具完全民事行为能力», .«连续六月未用夸克账号», .«连续六月未以认可其他方式登录», .«关联理财产品»] []
    paragraph_2108.scope .provider .power .«注销闲置账号» s0 .neitherActive = .yes ∧
    paragraph_2108.scope .provider .duty .«合理范围协助处理» s0 = .yes ∧
    paragraph_5043.scope .user .effect .«参照未成年人使用约定» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkLinked
