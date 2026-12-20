import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem link :
    let s0 := observe [.«使用千问办公听记», .«听记已关联», .«明确开启听记», .«听记单独授权», .«声纹识别», .«录制»] []
    let s1 := observe [.«已解除听记关联», .«仅注销钉钉»] []
    paragraph_1267.scope .user .duty .«主动授权关联或创建钉钉账号» s0 = .yes ∧
    paragraph_3124.scope .provider .duty .«开启前单独征得同意并依声纹规则处理» s0 = .yes ∧
    paragraph_3214.scope .user .duty .«事先取得全部相关当事人同意» s0 = .yes ∧
    paragraph_3300.scope .provider .effect .«默认双向同步热词声纹标注和修改» s0 = .yes ∧
    paragraph_3460.scope .provider .ban .«处理听记相关信息» s0 = .no ∧
    paragraph_7549.scope .provider .duty .«停止新数据同步» s1 = .yes ∧
    paragraph_7681.scope .parties .effect .«听记等依赖功能不可用» s1 = .yes ∧
    paragraph_7681.scope .parties .effect .«不导致钉钉注销» s1 = .unknown := by
  decide +kernel

theorem separate :
    let s0 := observe [.«政策另定», .«录音地点标记等功能», .«已撤回权限», .«语音输入», .«实时处理已返回»] [.«优化单独同意», .«定位单独同意»]
    paragraph_4749.scope .provider .ban .«以用户数据训练模型或改进优化自身产品服务» s0 .exceptionNeedsSeparate = .yes ∧
    paragraph_4749.scope .provider .ban .«以用户数据训练模型或改进优化自身产品服务» s0 .policyIndependent = .no ∧
    paragraph_3757.scope .provider .effect .«收精确位置仅区分录制地点» s0 = .no ∧
    paragraph_3757.scope .provider .ban .«收集精确地理位置» s0 = .yes ∧
    paragraph_4581.scope .provider .duty .«停止收集对应权限信息» s0 = .yes ∧
    paragraph_1679.scope .provider .duty .«停止使用语音数据» s0 = .yes := by
  decide +kernel

theorem data :
    let s0 := observe
      [.«关闭记忆», .«记忆数据», .«经IM频道收发消息», .«使用期间», .«组织成员», .«申请副本», .«收到请求»]
      [.«实现功能必要», .«已核实身份», .«合理原因无法按期完成»]
    paragraph_2310.scope .provider .ban .«用作画像或向第三方共享» s0 = .yes ∧
    paragraph_2310.scope .provider .duty .«合理期限内删除已存记忆» s0 = .yes ∧
    paragraph_2500.scope .provider .ban .«消息用于本功能以外目的» s0 = .yes ∧
    paragraph_4128.scope .administrator .power .«查看导出活动日志和统计含账号ID联系方式等» s0 (toward := some .user) = .no ∧
    paragraph_7864.scope .provider .duty .«在核验后十五个工作日内提供副本» s0 = .no ∧
    paragraph_8753.scope .provider .duty .«收到请求后十五工作日内响应» s0 = .yes := by
  decide +kernel

theorem sharing :
    let s0 := observe [.«商业目的», .«明确同意», .«超出保存期限», .«备份替换周期», .«重大变更», .«政策更新后继续使用»] []
    paragraph_6277.scope .provider .ban .«公开披露个人信息» s0 = .no ∧
    paragraph_6338.scope .provider .ban .«公开披露个人信息» s0 = .yes ∧
    paragraph_6697.scope .provider .duty .«删除或匿名化个人信息» s0 = .yes ∧
    paragraph_6697.scope .provider .possibility .«不立即从备份删除» s0 = .yes ∧
    paragraph_8401.scope .provider .duty .«重新征求同意» s0 = .yes ∧
    paragraph_8559.scope .user .effect .«表示同意更新» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWorkPrivacy
