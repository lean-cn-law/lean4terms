import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa.Agreement

namespace Lean4Terms.Analysis.Alibaba.ZaodianPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem withdraw :
    let s0 := observe
      [.«不愿数据用于训练优化», .«安全加密», .«严格去标识化», .«无法重新识别特定个人», .«信息权利请求或投诉», .«通过所列途径提出相关请求»]
      []
    let s1 := observe [.«已撤回授权», .«已登录»] [.«主动注销完成»]
    paragraph_5651.scope .provider .possibility .«随机抽取部分收集信息作机器学习训练分析改善体验辅助决策» s0 = .yes ∧
    paragraph_5651.scope .user .permission .«依第八条联系要求撤回训练优化» s0 = .yes ∧
    paragraph_8701.scope .provider .ban .«继续处理对应个人信息» s0 = .unknown ∧
    paragraph_9181.scope .provider .duty .«及时响应并十五天内回复» s0 = .yes ∧
    paragraph_11472.scope .provider .duty .«及时响应且十五天内回复» s0 = .yes ∧
    paragraph_8701.scope .provider .ban .«继续处理对应个人信息» s1 = .yes ∧
    paragraph_8701.scope .user .effect .«不影响此前获授权处理» s1 = .yes ∧
    paragraph_8012.scope .user .permission .«查删AI创作记录» s1 = .yes ∧
    paragraph_8929.scope .provider .duty .«依法删除或匿名化» s1 = .no := by
  decide +kernel

theorem upload :
    let s0 := observe [.«上传图片», .«使用AI生图», .«网站选择Midjourney模型», .«委托处理»] [.«发布至灵感社区»]
    paragraph_2013.scope .provider .effect .«服务端把图片转译为形状色彩数值等» s0 = .yes ∧
    paragraph_2013.scope .provider .ban .«提取存储人脸特征» s0 = .yes ∧
    paragraph_2190.scope .provider .effect .«公开昵称头像关注粉丝获赞用量点赞记录» s0 = .no ∧
    paragraph_6151.scope .provider .effect .«将文本参考图预置指令供小船创意造图» s0 = .yes ∧
    paragraph_6151.scope .provider .duty .«仅限定目的委托且约束不得超范围» s0 = .yes ∧
    paragraph_6151.scope .external .duty .«另获用户同意» s0 (toward := some .user) = .unknown := by
  decide +kernel

theorem order :
    let s0 := observe [.«购买积分创作权益», .«完成支付», .«联合活动»] [.«已获同意», .«参加运营活动»]
    paragraph_2505.scope .user .noDuty .«提供活动资料» s0 = .yes ∧
    paragraph_2671.scope .provider .effect .«收集订单完成支付» s0 = .yes ∧
    paragraph_3549.scope .provider .effect .«与合办方共享必要信息或绑账号或同步进度» s0 = .no ∧
    paragraph_6557.scope .provider .effect .«安全共享部分账号支付安全设备及反洗钱必要信息» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ZaodianPrivacy
