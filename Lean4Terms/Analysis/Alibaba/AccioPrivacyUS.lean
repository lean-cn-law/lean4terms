import Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioPrivacyUS
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem california :
    let s0 := observe
      [.«美国居民», .«加州居民», .«适用州法且无例外», .«已选择退出售享», .«检测到GPC等选择信号», .«法律要求», .«未采取行动»]
      [.«事前肯定同意», .«韩国用户», .«欧英用户»]
    paragraph_20540.scope .provider .ban .«收集敏感信息» s0 = .yes ∧
    paragraph_23887.scope .provider .ban .«以所定义定向广告或售享方式使用披露提供相应资料» s0 = .yes ∧
    paragraph_23887.scope .parties .effect .«不追溯先前售享及不停止全部兴趣广告» s0 = .yes ∧
    paragraph_25381.scope .user .permission .«经第十六节申诉» s0 = .yes ∧
    paragraph_25699.scope .provider .effort .«依法合理努力尊重GPC等信号» s0 = .yes ∧
    paragraph_26145.scope .provider .effect .«不响应DNT信号» s0 = .yes ∧
    paragraph_26572.scope .user .claim .«每年一次免费索取上一自然年特定第三方直销披露资料» s0 = .yes ∧
    paragraph_44599.scope .provider .duty .«十天内按请求采取行动» s0 = .no ∧
    paragraph_29468.scope .parties .effect .«所列可用依据含同意» s0 = .no := by
  decide +kernel

theorem collected :
    let s0 := observe
      [.«使用Accio即时通信», .«用于分析改进训练等», .«涉及个人信息», .«已撤回同意», .«持续正当业务需要含服务争议安全守法»]
      [.«韩国用户», .«法律另有要求»]
    let s1 := observe [.«输出含本人不实信息», .«已请求更正»] [.«持续正当业务需要含服务争议安全守法»]
    paragraph_6188.scope .provider .effect .«从钉钉接收本人或与他人聊天信息» s0 = .yes ∧
    paragraph_6443.scope .external .effect .«钉钉先收聊天再共享副本» s0 (toward := some .user) = .yes ∧
    paragraph_8573.scope .provider .duty .«事前汇总或去标识化» s0 = .yes ∧
    paragraph_8573.scope .provider .ban .«尝试重新识别» s0 = .yes ∧
    paragraph_13184.scope .provider .duty .«删除或匿名化信息» s0 = .no ∧
    paragraph_16323.scope .parties .effect .«不影响撤回前处理合法性或依据其他合法基础的处理» s0 = .yes ∧
    paragraph_40378.scope .parties .effect .«转往中国大陆» s0 = .no ∧
    paragraph_13184.scope .provider .duty .«删除或匿名化信息» s1 = .yes ∧
    paragraph_15378.scope .provider .effort .«更正输出涉及的本人信息» s1 = .yes := by
  decide +kernel

theorem regions :
    let s0 := observe [.«韩国用户», .«请求注销或删除账户», .«争议未结束», .«网站应用访问史», .«电子金融交易记录»] [.«美国居民»]
    paragraph_44599.scope .provider .duty .«十天内按请求采取行动» s0 = .yes ∧
    paragraph_44599.scope .provider .ban .«开始删除流程» s0 = .yes ∧
    paragraph_43698.scope .parties .effect .«三个月» s0 = .yes ∧
    paragraph_44081.scope .parties .effect .«最长五年» s0 = .yes ∧
    paragraph_26145.scope .provider .effect .«不响应DNT信号» s0 = .no := by
  decide +kernel

theorem processor :
    let s0 := observe [.«代其他公司受托处理», .«重大变更», .«降低既往信息保护», .«已通知»] [.«通知另有说明»]
    paragraph_1371.scope .parties .effect .«本政策不适用改由委托公司控制并依其隐私条款» s0 = .yes ∧
    paragraph_46551.scope .parties .effect .«通知即生效» s0 = .yes ∧
    paragraph_46551.scope .provider .duty .«取得同意» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioPrivacyUS
