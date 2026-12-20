import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioHubPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem identity :
    let s0 := observe [.«同意隐私政策», .«处理敏感信息», .«验证完成», .«受托实名验证»] [.«持有工作端账号», .«主动触发复制等操作»]
    paragraph_86.scope .parties .effect .«引言指杭州地网制定本政策» s0 = .yes ∧
    paragraph_683.scope .parties .effect .«第一部分指杭州阿里巴巴海外数字商业提供大陆技术服务» s0 = .yes ∧
    paragraph_455.scope .provider .duty .«依实际使用单独征求同意» s0 = .yes ∧
    paragraph_1027.scope .user .effect .«无法正常使用Hub服务» s0 = .yes ∧
    paragraph_2149.scope .provider .ban .«使用剪贴板» s0 = .yes ∧
    paragraph_2606.scope .group .duty .«遵守安全规定并验证后留六个月删除» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem request :
    let s0 := observe [.«属政策或权利相关», .«经第四部分举例渠道申请», .«个人信息权利申请», .«收到权利请求»] [.«经第八部分渠道联系»]
    let s1 := observe [.«属政策或权利相关», .«经第八部分渠道联系»] []
    paragraph_4139.scope .user .permission .«经报告邮箱或在线客服提出申请» s0 = .yes ∧
    paragraph_4263.scope .provider .power .«先验证身份含账户核验书面请求再处理» s0 = .yes ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s0 .articleEightOnly = .no ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s0 .crossReferencedContacts = .yes ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s1 .articleEightOnly = .yes ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s1 .crossReferencedContacts = .yes := by
  decide +kernel

theorem storage :
    let s0 := observe [.«目的实现», .«用户已注销账户», .«法定强制留存», .«单独同意出境»] [.«已履行法定义务»]
    paragraph_3795.scope .user .permission .«向客服请求删除信息» s0 = .yes ∧
    paragraph_3948.scope .user .permission .«注销撤回全部持续收集授权» s0 = .yes ∧
    paragraph_3991.scope .provider .duty .«依法删除或匿名化个人信息» s0 = .yes ∧
    paragraph_4502.scope .provider .ban .«超目的必要期限留存» s0 = .no ∧
    paragraph_4721.scope .provider .effect .«向境外实体提供» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioHubPrivacy
