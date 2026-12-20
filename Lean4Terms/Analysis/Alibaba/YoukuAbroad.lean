import Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.US.VIP.Effective20231116Hda51d8eb.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuAbroad
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e
  (paragraph_4298 paragraph_5679 paragraph_4565 paragraph_4977 paragraph_5395
   paragraph_5999 paragraph_19956 paragraph_20354 paragraph_19556 paragraph_21986
   paragraph_22123 paragraph_22290 paragraph_15786 paragraph_14215 paragraph_16097)
open Lean4Terms.Corporations.Alibaba.Youku.US.VIP.Effective20231116Hda51d8eb
  (paragraph_9083 paragraph_16124 paragraph_7888 paragraph_13727 paragraph_14393
   paragraph_18450 paragraph_1749 paragraph_18818 paragraph_19300 paragraph_13457)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A former subscriber with an outstanding renewal instruction, or a
    cancellation already recorded. Other local restrictions are absent. -/
def status (off clear : Truth) : Evidence
  | .«本人账号» | .«无待处理交易» | .«曾开启自动续费» | .«申请注销»
  | .«连续六十日未用账号» | .«当前周期届满前» => .yes
  | .«未开续费» | .«适用法规限制» | .«本协议另约» | .«另有指明» => .no
  | .«已关闭续费» | .«已停续费» => off
  | .«已开自动续费» => invert off
  | .«无未决争议或程序» => clear
  | _ => .unknown

theorem stopFirst (off clear : Truth) :
    let s := status off clear
    paragraph_4298.scope .provider .power .«暂停或永久终止账户» s = .yes ∧
    paragraph_5679.scope .user .duty .«事先关闭续费» s = .yes ∧
    paragraph_4565.scope .user .permission .«随时无因邮件注销» s = both off clear ∧
    paragraph_9083.scope .provider .effect .«订阅期满终止服务» s = off ∧
    paragraph_16124.scope .provider .permission .«委托渠道到期日或紧接期后扣下期费» s = invert off := by
  cases off <;> cases clear <;> decide +kernel

theorem waiver :
    let now := status .yes .yes
    let after := observe [.«注销成功», .«会员账号注销», .«已付订阅费»]
      [.«适用法规另有要求», .«监管另有要求», .«平台重大违约», .«双方另有约定», .«法律要求退款»]
    let preserved := observe [.«注销成功», .«监管另有要求», .«法律要求退款»] []
    paragraph_4565.scope .user .permission .«随时无因邮件注销» now = .yes ∧
    paragraph_4977.scope .user .effect .«自动放弃现有将来未用权益» now = .unknown ∧
    paragraph_4977.scope .user .effect .«自动放弃现有将来未用权益» after = .yes ∧
    paragraph_5395.scope .user .effect .«无法恢复账号» after = .yes ∧
    paragraph_5999.scope .user .effect .«不豁免既往服务使用责任» after = .yes ∧
    paragraph_7888.scope .user .effect .«不能继续使用会员» after = .yes ∧
    paragraph_13727.scope .provider .effect .«不退款» after = .yes ∧
    paragraph_4977.scope .user .effect .«自动放弃现有将来未用权益» preserved = .no ∧
    paragraph_13727.scope .provider .effect .«不退款» preserved = .no := by decide +kernel

theorem notice :
    let small := observe [.«美国用户», .«修订协议»] [.«权益实质变化»]
    let major := observe [.«美国用户», .«修订协议», .«权益实质变化», .«不同意修订»] []
    paragraph_14393.scope .provider .effect .«排除中国大陆订阅服务» small = .yes ∧
    paragraph_19956.scope .provider .duty .«按第九条通知更新» small = .yes ∧
    paragraph_20354.scope .provider .permission .«站内文书通信私信系统弹窗推送等通知» small = .yes ∧
    paragraph_19556.scope .provider .duty .«弹窗通知» small = .no ∧
    paragraph_18450.scope .provider .duty .«弹窗通知» small = .no ∧
    paragraph_19556.scope .provider .duty .«弹窗通知» major = .yes ∧
    paragraph_18450.scope .user .duty .«立即退订» major = .yes ∧
    paragraph_1749.scope .parties .priority .«国际会员服务» major = .unknown := by decide +kernel

theorem law :
    let s := observe [.«当地强行法另定», .«与国际主协议冲突», .«服务争议», .«依约仲裁»]
      [.«另有规定»]
    paragraph_21986.scope .parties .effect .«适用香港法律排除冲突规则» s = .yes ∧
    paragraph_1749.scope .parties .priority .«国际会员服务» s = .yes ∧
    paragraph_18818.scope .parties .effect .«适用香港法律» s = .no ∧
    paragraph_18818.scope .parties .priority .«全部或特定权义依据» s = .yes ∧
    paragraph_22123.scope .parties .duty .«首先尝试善意协商» s = .yes ∧
    paragraph_22290.scope .parties .noDuty .«将友好协商作为仲裁先决条件» s = .yes ∧
    paragraph_19300.scope .parties .effect .«香港仲裁中文程序裁决终局有约束» s = .yes := by
  decide +kernel

/-- Subscription is the only purchase. Whole USD, not a conversion. The
    predicate asks about compatibility with the ceiling, not entitlement. -/
def ceiling (price proposed : Nat) (s : Evidence) (r : Reading) :=
  let applies := paragraph_15786.scope .provider .effect .«总额上限为十美元与购买价较高者» s r
  let paid := paragraph_13457.scope .provider .effect .«对应网络虚拟商品而非预付存款定金储值卡等» s
  withinCap (both paid applies) (some (max 10 price)) (some proposed)

def ordinary := observe [.«相关责任成立», .«适用金额上限»]
  [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»]

theorem bound (price proposed : Nat) :
    ceiling price proposed ordinary .carveOutAll = .yes ↔ proposed ≤ 10 ∨ proposed ≤ price := by
  have a : (paragraph_15786.scope .provider .effect .«总额上限为十美元与购买价较高者»
      ordinary .carveOutAll) = .yes := by decide +kernel
  have b : (paragraph_13457.scope .provider .effect .«对应网络虚拟商品而非预付存款定金储值卡等»
      ordinary) = .yes := by decide +kernel
  simp [ceiling, a, b, withinCap, both]
  <;> omega

theorem capReadings :
    let s := observe [.«相关责任成立», .«适用金额上限», .«故意或重大过失致损»,
      .«使用或不能使用服务», .«法律允许免责», .«平台不遵约», .«平台重大违约»,
      .«因违约或未尽合理谨慎技能受损», .«显然将发生», .«已付订阅费»] [.«间接损失»]
    paragraph_14215.scope .group .disclaimer .«合同侵权等直接间接损失» s = .no ∧
    paragraph_16097.scope .provider .liability .«直接可预见损失» s = .yes ∧
    paragraph_13727.scope .provider .effect .«不退款» s = .no ∧
    ceiling 6 11 s .carveOutAll = .unknown ∧
    ceiling 6 11 s .carveOutDisclaimer = .no ∧
    ceiling 12 11 ordinary .carveOutAll = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.YoukuAbroad
