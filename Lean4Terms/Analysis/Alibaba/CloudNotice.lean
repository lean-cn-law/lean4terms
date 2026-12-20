import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudNotice
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_33869 paragraph_3040 paragraph_8772 paragraph_23266 paragraph_34134
   paragraph_34344)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
  (paragraph_1891 paragraph_20814 paragraph_21169 paragraph_21370)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_19293)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_28223 paragraph_28580 paragraph_23509)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Three distinct trigger words: after the effective date, after written
    notification, and notice sent. A delivery record can be missing. -/
theorem assent (afterEffective afterWritten : Truth) :
    let s : Evidence := fun
      | .«向账号发通知邮件» => .yes
      | .«生效后继续使用» => afterEffective
      | .«收到书面变更通知后继续使用相关产品服务» |
        .«收到SLA书面变更通知后继续使用服务» => afterWritten
      | _ => .unknown
    paragraph_33869.scope .provider .effect .«邮件发出时视为生效» s = .yes ∧
    paragraph_1891.scope .user .effect .«接受修订重述» s = afterEffective ∧
    paragraph_3040.scope .user .effect .«接受修订重述» s = afterWritten ∧
    paragraph_8772.scope .user .effect .«接受新SLA» s = afterWritten ∧
    paragraph_19293.scope .user .effect .«接受修订重述» s = afterWritten := by
  cases afterEffective <;> cases afterWritten <;> decide +kernel

theorem differentClocks (newFeature : Truth) :
    let s : Evidence := fun
      | .«重大修订» | .«不利SLA修订» | .«费用税款条款更新» | .«重大修改附录» |
        .«政策修改» | .«重大政策变动» => .yes
      | .«另有说明» | .«适用新服务» | .«遵法需要» => .no
      | .«适用新功能» => newFeature
      | _ => .unknown
    paragraph_1891.scope .provider .effect .«发布十五天后生效» s = invert newFeature ∧
    paragraph_3040.scope .provider .effect .«发布十五天后生效» s = invert newFeature ∧
    paragraph_3040.scope .provider .effect .«即时或指定日生效» s = newFeature ∧
    paragraph_23266.scope .provider .effect .«更新发布即生效» s = .yes ∧
    paragraph_8772.scope .provider .duty .«至少提前十五日书面通知» s = .yes ∧
    paragraph_19293.scope .provider .duty .«至少提前十五日书面通知可平台或账号展示» s = .yes ∧
    paragraph_28223.scope .provider .effect .«发布即生效或指定日期生效» s = .yes ∧
    paragraph_28580.scope .provider .duty .«生效前以账号电邮或网站通知» s = .yes := by
  cases newFeature <;> decide +kernel

/-- Discrete event positions with strict "before".
    Implementation proposal: wait until both sources allow effectiveness. -/
def later (posted informed : Nat) := max posted (informed + 1)

theorem earliest (posted informed : Nat) :
    let s := observe [.«政策修改», .«重大政策变动», .«向账号发通知邮件», .«适用新功能»] []
    paragraph_28223.scope .provider .effect .«发布即生效或指定日期生效» s = .yes ∧
    paragraph_28580.scope .provider .duty .«生效前以账号电邮或网站通知» s = .yes ∧
    paragraph_33869.scope .provider .effect .«邮件发出时视为生效» s = .yes ∧
    paragraph_3040.scope .provider .effect .«即时或指定日生效» s = .yes ∧
    (later posted informed = posted ↔ informed < posted) ∧
    (∀ effective, posted ≤ effective ∧ informed < effective ↔
      later posted informed ≤ effective) ∧
    later 8 8 = 9 ∧ later 8 7 = 8 := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, rfl, rfl⟩
  · unfold later
    omega
  · intro effective
    unfold later
    omega

theorem returningMail (english : Truth) :
    let s : Evidence := fun
      | .«向平台发通知» | .«挂号发出通知» | .«认为作品被侵权复制» |
        .«符合版权法其他适用法及条款» | .«已先发侵权通知» => .yes
      | .«英文通知» => english
      | .«已给充分移除机会» => .no
      | _ => .unknown
    paragraph_34134.scope .user .duty .«向指定地址亲送隔夜快递或挂号邮寄» s = .yes ∧
    paragraph_34344.scope .user .effect .«发后一个工作日生效» s = .yes ∧
    paragraph_20814.scope .user .permission .«以法定完整详情书面通知指定代表» s = .yes ∧
    paragraph_21169.scope .provider .effect .«拒绝不合通知» s = invert english ∧
    paragraph_21370.scope .user .ban .«对平台就侵权材料采取法律行动或救济» s = .yes ∧
    paragraph_23509.scope .user .permission .«向国际数据保护邮箱申请访问更正删除» s = .yes := by
  cases english <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudNotice
