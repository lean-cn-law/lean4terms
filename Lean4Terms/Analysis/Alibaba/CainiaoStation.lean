import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Station.Observed20261220Hced57cc1.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoStation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.CN.Station.Observed20261220Hced57cc1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem custody :
    let s0 := observe [.«转交物流商之前», .«站点保管不当致丢失少件破损», .«驿站重大过失»] [.«物流企业原因致丢失少件破损»]
    let s1 := observe [.«物流企业原因致丢失少件破损»] [.«转交物流商之前»]
    let s2 := observe [.«转交物流商之前», .«站点保管不当致丢失少件破损»] [.«驿站故意», .«驿站重大过失»]
    paragraph_1486.scope .station .duty .«赔偿寄件损失» s0 = .yes ∧
    paragraph_1486.scope .carrier .duty .«赔偿寄件损失» s0 = .no ∧
    paragraph_1486.scope .provider .duty .«赔偿寄件损失» s0 = .unknown ∧
    paragraph_1060.scope .provider .disclaimer .«对驿站或物流商与用户权利义务担保或连带责任» s0 = .yes ∧
    paragraph_1486.scope .station .duty .«赔偿寄件损失» s1 = .no ∧
    paragraph_1486.scope .carrier .duty .«赔偿寄件损失» s1 = .yes ∧
    paragraph_1486.scope .user .duty .«直接向物流商主张» s1 = .yes ∧
    paragraph_1486.scope .station .duty .«赔偿寄件损失» s2 = .no ∧
    paragraph_1486.scope .carrier .duty .«赔偿寄件损失» s2 = .unknown := by
  decide +kernel

theorem box :
    let s0 := observe [.«普通包裹», .«收件时外包装明显破损»] [.«最长边超过五十五厘米», .«三边合计超一百一十厘米», .«圆卷», .«未按正常流程生成订单»]
    let s1 := observe [.«圆卷», .«最长边超过五十五厘米»] [.«长超九十厘米», .«直径加长超一百一十厘米», .«普通包裹»]
    let s2 := observe [.«圆卷», .«直径加长超一百一十厘米»] []
    paragraph_1159.scope .station .power .«拒收» s0 = .no ∧
    paragraph_1298.scope .station .power .«拒收» s0 .distinctShapes = .no ∧
    paragraph_1391.scope .station .power .«拒收» s0 = .yes ∧
    paragraph_1298.scope .station .power .«拒收» s1 .distinctShapes = .no ∧
    paragraph_1298.scope .station .power .«拒收» s1 .allShapes = .yes ∧
    paragraph_1298.scope .station .power .«拒收» s2 .distinctShapes = .yes ∧
    paragraph_1298.scope .station .power .«拒收» s2 .allShapes = .yes := by
  decide +kernel

theorem handover :
    let s0 := observe [.«选择代寄站点», .«到站实际委托», .«点选同意»] [.«提前五工作日通知»]
    paragraph_544.scope .user .effect .«视为授权代寄» s0 = .yes ∧
    paragraph_900.scope .provider .effect .«菜鸟不参与寄递关系不因官方合作标识改变» s0 = .yes ∧
    paragraph_1766.scope .parties .priority .«依所选物流商收费标准» s0 = .yes ∧
    paragraph_4443.scope .parties .effect .«点选同意后生效» s0 = .yes ∧
    paragraph_4483.scope .provider .power .«转让本协议权利义务给第三方» s0 = .no := by
  decide +kernel

theorem identity :
    let s0 := observe [.«录入与预留不一致», .«现场核验不符», .«配合采集正确信息»] [.«实名虚假», .«实名无效», .«实名不完整», .«与寄件人不符»]
    let s1 := observe [.«现场核验不符»] [.«配合采集正确信息»]
    let s2 := observe [.«寄递禁寄品», .«国家禁止寄递»] []
    paragraph_2558.scope .provider .permission .«将预留信息脱敏展示供现场核验» s0 = .yes ∧
    paragraph_2558.scope .provider .power .«拒绝代寄» s0 = .no ∧
    paragraph_2558.scope .carrier .power .«拒绝寄递» s0 = .no ∧
    paragraph_2558.scope .provider .power .«拒绝代寄» s1 = .yes ∧
    paragraph_2558.scope .carrier .power .«拒绝寄递» s1 = .yes ∧
    paragraph_3050.scope .station .power .«拒绝揽收并依法报告» s2 = .yes ∧
    paragraph_3050.scope .carrier .power .«验视后依能力决定揽收» s2 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoStation
