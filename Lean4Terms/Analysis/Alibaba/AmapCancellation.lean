import Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapCancellation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem gates :
    let s0 := observe
      [.«通过账号安全验证», .«交易已完成», .«关联资产权益均已结清退款清空或自愿放弃», .«打车订单全部完结», .«未绑定任何车企账号», .«未开通或已关闭智慧停车», .«两处均未绑定商户», .«账号无任何纠纷», .«全部服务完成或已自愿放弃», .«从未开通或已先取消自动续费», .«账号违反法规或平台规则»]
      []
    let s1 := observe [.«继续注销高德账号», .«曾开通自动续费»] [.«从未开通或已先取消自动续费»]
    paragraph_301.scope .user .effect .«满足须知第一部分所列注销条件» s0 = .yes ∧
    paragraph_1184.scope .provider .power .«拒绝注销申请» s0 = .yes ∧
    paragraph_578.scope .user .duty .«先取消自动续费» s1 = .yes ∧
    paragraph_301.scope .user .effect .«满足须知第一部分所列注销条件» s1 = .no := by
  decide +kernel

theorem oneWay :
    let s0 := observe
      [.«已提交高德账号注销申请», .«注销处理期间», .«账号发生争议纠纷含投诉举报诉讼仲裁或调查», .«注销完成前取得财产性利益»]
      [.«高德账号注销完成»]
    let s1 := observe [.«高德账号注销完成», .«注销完成前取得财产性利益»] []
    paragraph_2077.scope .user .ban .«要求高德撤销申请» s0 = .yes ∧
    paragraph_1899.scope .provider .power .«自行决定是否终止注销» s0 = .yes ∧
    paragraph_1899.scope .provider .noDuty .«另取用户同意» s0 = .yes ∧
    paragraph_1032.scope .user .effect .«视为放弃且不得继续提现使用处分» s0 = .no ∧
    paragraph_1032.scope .user .effect .«视为放弃且不得继续提现使用处分» s1 = .yes ∧
    paragraph_824.scope .provider .effect .«作废并删除余额奖励收益实名交易记录银行卡绑定等信息» s1 = .yes := by
  decide +kernel

theorem reuse :
    let s0 := observe
      [.«允许注销的违规账号», .«高德账号注销完成», .«保留期内同号重新注册», .«注销后合理期限内», .«注销须知另有说明», .«原号处置尚未完成»]
      [.«新号违法违规»]
    let s1 := observe [.«允许注销的违规账号», .«高德账号注销完成»] [.«保留期内同号重新注册»]
    paragraph_1317.scope .provider .duty .«依法依约保留手机号及处罚记录» s0 = .yes ∧
    paragraph_195.scope .provider .duty .«删除或匿名化个人信息» s0 = .no ∧
    paragraph_1566.scope .provider .effect .«未完成处置在新号生效» s0 = .yes ∧
    paragraph_1566.scope .group .power .«依法依规限制部分全部功能等» s0 = .no ∧
    paragraph_1566.scope .user .effect .«原账号违规或处置延续至新号» s1 = .no ∧
    paragraph_1995.scope .user .effect .«原行为与责任不因此免减» s1 = .yes := by
  decide +kernel

theorem merchant :
    let s0 := observe [.«高德账号注销完成», .«曾绑高德商家平台账户», .«改绑新高德号»] [.«绑定关系存续»]
    let s1 := observe [.«高德账号注销完成», .«曾绑高德商家平台账户», .«绑定关系存续»] [.«改绑新高德号», .«商家账户申请删除商户全部信息»]
    paragraph_1416.scope .provider .duty .«随即删除或匿名化绑定信息» s0 = .yes ∧
    paragraph_1416.scope .provider .duty .«为商家账户找回保留绑定手机号及校验关系» s0 = .no ∧
    paragraph_1416.scope .provider .duty .«为商家账户找回保留绑定手机号及校验关系» s1 = .yes ∧
    paragraph_1416.scope .provider .duty .«随即删除或匿名化绑定信息» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapCancellation
