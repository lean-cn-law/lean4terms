import Lean4Terms.Corporations.Alibaba.Youku.US.VIP.Effective20231116Hda51d8eb.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuGlobalVip
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.US.VIP.Effective20231116Hda51d8eb

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem device :
    let s0 := observe [.«第三台同时播放», .«已关闭第三台视频»] [.«改密码并重登»]
    let s1 := observe [.«第三台同时播放», .«已关闭第三台视频», .«改密码并重登»] []
    paragraph_6789.scope .user .effect .«会员权益暂时不可用» s0 = .yes ∧
    paragraph_6789.scope .user .permission .«恢复权益» s0 = .no ∧
    paragraph_6789.scope .user .permission .«恢复权益» s1 = .yes := by
  decide +kernel

theorem content :
    let s0 := observe [.«异地登录», .«内容下线», .«平台暂停或下架部分内容», .«已付订阅费»] [.«平台重大违约», .«法律要求退款», .«双方另有约定»]
    let s1 := observe [.«平台重大违约», .«已付订阅费»] []
    paragraph_14393.scope .user .possibility .«部分或全部不可用» s0 = .yes ∧
    paragraph_8552.scope .user .possibility .«缓存下载仍无法观看» s0 = .yes ∧
    paragraph_9083.scope .provider .effect .«不延长订阅» s0 = .yes ∧
    paragraph_13727.scope .provider .effect .«不退款» s0 = .yes ∧
    paragraph_13727.scope .provider .effect .«不退款» s1 = .no := by
  decide +kernel

theorem law :
    let s0 := observe [.«当地强行法另定», .«与国际主协议冲突», .«服务争议»] [.«另有规定»]
    paragraph_1749.scope .parties .priority .«国际会员服务» s0 = .yes ∧
    paragraph_18818.scope .parties .effect .«适用香港法律» s0 = .no ∧
    paragraph_18818.scope .parties .priority .«全部或特定权义依据» s0 = .yes ∧
    paragraph_19300.scope .parties .permission .«提交香港国际仲裁中心按其规则仲裁» s0 = .yes := by
  decide +kernel

theorem changes :
    let s0 := observe [.«权益实质变化», .«不同意修订», .«当前周期届满前», .«安卓用户»] []
    paragraph_18450.scope .provider .duty .«弹窗通知» s0 = .yes ∧
    paragraph_18450.scope .user .duty .«立即退订» s0 = .yes ∧
    paragraph_9083.scope .user .power .«单方停止续订» s0 = .yes ∧
    paragraph_16967.scope .user .permission .«在谷歌商店订阅设置取消» s0 = .yes := by
  decide +kernel

theorem renewal :
    let s0 := observe [.«已停续费»] [.«已开自动续费», .«会员账号注销»]
    paragraph_16124.scope .provider .permission .«委托渠道到期日或紧接期后扣下期费» s0 = .no ∧
    paragraph_9083.scope .provider .effect .«订阅期满终止服务» s0 = .yes ∧
    paragraph_7888.scope .user .effect .«不能继续使用会员» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuGlobalVip
