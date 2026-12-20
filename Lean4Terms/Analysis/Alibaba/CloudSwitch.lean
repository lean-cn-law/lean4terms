import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudSwitch
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_500 paragraph_16076 paragraph_28454 paragraph_36771 paragraph_26683)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
  (paragraph_496 paragraph_25692)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_8203)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0
  (paragraph_4095 paragraph_6470 paragraph_8159 paragraph_5438 paragraph_8925
   paragraph_1955 paragraph_9134)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Normalize a pair of jurisdiction tests. The rows are independent,
    not an if-else chain. "Elsewhere" excludes both the US and the EEA. -/
inductive Area where
  | us | eea | elsewhere

def location (resident billing : Area) : Evidence := fun
  | .«居于美国» => match resident with | .us => .yes | _ => .no
  | .«注册账单地址在美国» => match billing with | .us => .yes | _ => .no
  | .«居于欧洲经济区» => match resident with | .eea => .yes | _ => .no
  | .«注册账单地址在欧洲经济区» => match billing with | .eea => .yes | _ => .no
  | _ => .unknown

theorem competingLocations (r b : Area) :
    let s := location r b
    (paragraph_500.scope .parties .effect .«美国公司签约» s = .yes ∧
      paragraph_500.scope .parties .effect .«荷兰公司签约» s = .yes ↔
      (r = .us ∧ b = .eea) ∨ (r = .eea ∧ b = .us)) ∧
    paragraph_496.scope .parties .effect .«访问使用国际站及国际云市场受约束» s = .yes ∧
    paragraph_8203.scope .provider .effect .«相应签约方控制该签约资料» s = .yes := by
  cases r <;> cases b <;> simp <;> decide +kernel

/-- Evaluate the transfer request only after resolving the contracting
    entity. End-of-transition dates have to be supplied separately. -/
def switchRequest (dutch notice : Truth) : Truth :=
  let s : Evidence := fun
    | .«荷兰公司签约» => dutch
    | .«提前一个月通过工单书面通知» => notice
    | .«声明切换云商» => .yes
    | _ => .unknown
  paragraph_4095.scope .user .claim .«取得迁移合理协助及过渡期后完成注销终止承诺» s

theorem transition (dutch notice : Truth) :
    let qualified := switchRequest dutch notice
    let s : Evidence := fun
      | .«按本条合格迁移» => qualified
      | .«过渡结束后三十自然日内» | .«主动注销完成» | .«符合用例» => .yes
      | .«产品页提供费率» => .no
      | _ => .unknown
    switchRequest (paragraph_500.scope .parties .effect .«荷兰公司签约»
      (location .us .us)) .yes = .no ∧
    qualified = both dutch notice ∧
    paragraph_6470.scope .user .effect .«无法找回个人交易业务历史等资料» s = .yes ∧
    paragraph_8159.scope .parties .priority .«迁移后取回规则优先» s = qualified ∧
    paragraph_8159.scope .user .permission .«取回可导出数据及数字资产» s = qualified ∧
    paragraph_5438.scope .user .claim .«适用降低的数据传输费率» s = .no := by
  cases dutch <;> cases notice <;> decide +kernel

theorem defaultErasure :
    let s := observe [.«荷兰公司签约», .«已发前述书面通知», .«会员协议终止»,
      .«按本条明示或推定抹除»] [.«已声明意向», .«按本条合格迁移»]
    paragraph_4095.scope .user .effect .«推定意在抹除» s = .yes ∧
    paragraph_4095.scope .parties .effect .«条款于一个月通知期末终止» s = .yes ∧
    paragraph_8159.scope .user .permission .«取回可导出数据及数字资产» s = .no ∧
    paragraph_16076.scope .user .duty .«主动妥善安全保护及备份会员内容» s = .yes ∧
    paragraph_28454.scope .user .effect .«失去会员内容访问权» s = .yes := by
  decide +kernel

/-- Assume the same dispute reaches both instruments. Whether the
    cancellation agreement was entered into separately and later remains input. -/
theorem forum (earlier confirmed : Truth) :
    let s : Evidence := fun
      | .«网站条款相关争议含存效终止» | .«条款相关争议含存效终止» |
        .«注销协议争议» | .«收到注销申请» => .yes
      | .«与双方此前订立其他协议冲突» => earlier
      | .«确认符合全部注销条件» => confirmed
      | _ => .unknown
    paragraph_25692.scope .parties .duty .«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁» s = .yes ∧
    paragraph_36771.scope .parties .duty .«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁» s = .yes ∧
    paragraph_26683.scope .parties .effect .«纳入国际站会员账号注销协议» s = .yes ∧
    paragraph_8925.scope .parties .duty .«接受新加坡法院专属管辖» s = .yes ∧
    both (paragraph_1955.scope .parties .effect .«注销协议生效» s)
      (paragraph_9134.scope .parties .priority .«注销协议优先» s) =
        both confirmed earlier := by
  cases earlier <;> cases confirmed <;> decide +kernel

/-- The identified membership edition is supplied explicitly. A bare
    catalogue match does not prove it was executed earlier for this dispute. -/
theorem boundInstrument :
    let s := observe [.«与双方此前订立其他协议冲突», .«条款相关争议含存效终止»] []
    let b : Binding := ⟨9134, "双方此前订立的其他协议",
      "alibaba-alibabacloud-membership-us-ce079a7c9a3b1cc4", .yes⟩
    paragraph_36771.scope .parties .duty .«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁» s = .yes ∧
    paragraph_9134.preference .«注销协议优先» s b (actor := .parties) = .yes ∧
    paragraph_9134.preference .«注销协议优先» s { b with verifiedScope := .unknown }
      (actor := .parties) = .unknown ∧
    paragraph_9134.preference .«注销协议优先» s { b with reference := "网站条款" }
      (actor := .parties) = .unknown ∧
    paragraph_9134.preference .«注销协议优先» s b (actor := .provider) = .unknown := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudSwitch
