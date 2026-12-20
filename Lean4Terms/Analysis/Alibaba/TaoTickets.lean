import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaoTickets
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem header :
    let s0 := observe [.«登录使用», .«按提示阅读确认同意», .«确认订单»] [.«完成付款»]
    let s1 := observe [.«确认订单», .«完成付款», .«演出票销售», .«演出票开票需求»] []
    paragraph_249.scope .user .effect .«视为接受整套协议» s0 = .yes ∧
    paragraph_3450.scope .user .effect .«接受全部内容并与影院或主办方成立购买合同» s0 = .no ∧
    paragraph_3450.scope .user .effect .«接受全部内容并与影院或主办方成立购买合同» s1 = .yes ∧
    paragraph_5221.scope .external .duty .«大麦和主办方负责发布销售售后» s1 = .yes ∧
    paragraph_3684.scope .user .permission .«按大麦或主办方规则开票» s1 = .yes := by
  decide +kernel

theorem control :
    let s0 := observe [.«任一身份关联信息相似», .«违反协议», .«同一用户多个淘票票账号»] [.«违反公示规则»]
    paragraph_767.scope .user .effect .«视为同一用户» s0 = .yes ∧
    paragraph_6553.scope .provider .power .«处置同一用户其他账号» s0 = .yes ∧
    paragraph_7739.scope .provider .power .«终止协议» s0 .anyViolation = .yes ∧
    paragraph_7739.scope .provider .power .«终止协议» s0 .jointViolation = .no := by
  decide +kernel

theorem content :
    let s0 := observe [.«发布内容»] [.«淘票票事先同意»]
    let s1 := observe [.«发布内容», .«淘票票事先同意»] []
    paragraph_1175.scope .group .permission .«全球免费可转授分授使用» s0 = .yes ∧
    paragraph_4185.scope .user .ban .«自行授权第三方使用发布内容» s0 = .yes ∧
    paragraph_4185.scope .user .ban .«自行授权第三方使用发布内容» s1 = .no ∧
    paragraph_4185.scope .user .permission .«自行授权第三方使用发布内容» s1 = .unknown := by
  decide +kernel

theorem seating :
    let s0 := observe [.«影院系统服务器故障等特殊情况», .«系统商致异常换座»] [.«法律明确规定»]
    let s1 := observe [.«系统商致异常换座», .«法律明确规定»] []
    paragraph_5515.scope .provider .power .«调换座位场次影院» s0 = .yes ∧
    paragraph_6269.scope .provider .disclaimer .«异常换座» s0 = .yes ∧
    paragraph_6269.scope .provider .disclaimer .«异常换座» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaoTickets
