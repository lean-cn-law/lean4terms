import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieStorePrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem fifteen :
    let s0 := observe [.«完成订单», .«确认收货», .«两者后满十五天», .«未完售后»] [.«未完订单»]
    let s1 := observe [.«完成订单», .«确认收货», .«两者后满十五天»] [.«未完订单», .«未完售后»]
    paragraph_11181.scope .user .effect .«不能注销商城» s0 = .yes ∧
    paragraph_11181.scope .user .permission .«正常注销商城» s0 = .no ∧
    paragraph_11181.scope .user .effect .«不能注销商城» s1 = .no ∧
    paragraph_11181.scope .user .permission .«正常注销商城» s1 = .yes := by
  decide +kernel

theorem archive :
    let s0 := observe [.«主动注销商城», .«商城订单», .«技术上难以删除»] [.«法规另定»]
    paragraph_11013.scope .provider .duty .«匿名化或仅存储及必要安全处理» s0 = .yes ∧
    paragraph_11264.scope .user .effect .«不能再登录查看含未付款订单» s0 = .yes ∧
    paragraph_11355.scope .provider .duty .«依法保存订单数据三年» s0 = .yes ∧
    paragraph_11755.scope .provider .duty .«至少保存订单信息三年» s0 = .yes := by
  decide +kernel

theorem purpose :
    let s0 := observe [.«沟通记录去标识化», .«不能识别身份»] [.«无法重新识别»]
    paragraph_3691.scope .provider .effect .«用沟通记录内容训练客服模型» s0 = .yes ∧
    paragraph_6226.scope .provider .effect .«用于机器学习训练分析辅助产品体验及商业决策» s0 = .no := by
  decide +kernel

theorem rating :
    let s0 := observe [.«评价交易», .«匿名评价», .«评论其他用户内容»] []
    paragraph_3859.scope .provider .effect .«公开展示内容及头像» s0 = .no ∧
    paragraph_3859.scope .provider .duty .«不公开头像和评价内容» s0 = .yes ∧
    paragraph_3962.scope .provider .effect .«公开头像昵称及内容» s0 = .yes := by
  decide +kernel

theorem withdraw :
    let s0 := observe [.«关闭权限», .«撤回授权», .«基本功能必需», .«下游独立获权»] []
    paragraph_5532.scope .provider .duty .«停止依对应权限收用» s0 = .yes ∧
    paragraph_10749.scope .provider .possibility .«无法响应调整» s0 = .yes ∧
    paragraph_10499.scope .provider .effort .«通知接收者要求及时删除» s0 = .no := by
  decide +kernel

theorem shipping :
    let s0 := observe [.«交付商品服务», .«代买»] [.«售后争议所需»]
    paragraph_7337.scope .provider .effect .«披露订单配送信息给浙江菜鸟供应链管理有限公司» s0 = .yes ∧
    paragraph_7503.scope .provider .permission .«向物流方收集交付进度» s0 = .no ∧
    paragraph_3065.scope .user .duty .«提供收件资料并确保获同意» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.GenieStorePrivacy
