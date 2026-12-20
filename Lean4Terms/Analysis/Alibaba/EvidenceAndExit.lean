import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement
import Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd.Agreement
import Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a.Agreement
import Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e.Agreement
import Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.AccountBinding.Updated20260318H2b8e0d69.Agreement

namespace Lean4Terms.Analysis.Alibaba.EvidenceAndExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_8993 paragraph_11609 paragraph_4290)
open Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd
  (paragraph_6547 paragraph_7231 paragraph_7189 paragraph_7665 paragraph_2900
   paragraph_4077)
open Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a
  (paragraph_10404)
open Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e
  (paragraph_9141)
open Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.AccountBinding.Updated20260318H2b8e0d69
  (paragraph_2631 paragraph_2558 paragraph_2200)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def finding (c : Clause) (s : Evidence) (r : Reading := .eitherResponseMissing) : Truth :=
  c.scope .user .effect .«被认定违约» s r

def taobao (s : Evidence) := finding paragraph_8993 s
def instant (s : Evidence) := finding paragraph_6547 s

theorem sameConsequence (s : Evidence) :
    taobao s = instant s ∧ instant s = finding paragraph_10404 s ∧
    instant s = finding paragraph_9141 s := ⟨rfl, rfl, rfl⟩

theorem differentForces :
    let s := observe [.«用户数据异常», .«合理解释»] [.«充分举证»]
    paragraph_8993.scope .user .duty .«充分举证» s = .yes ∧
    paragraph_6547.scope .user .permission .«充分举证» s = .yes ∧
    paragraph_6547.scope .user .duty .«充分举证» s = .unknown ∧
    taobao s = .yes ∧ instant s = .yes := by decide +kernel

/-- The two responses are evaluated separately. A missing record is not
    evidence of non-performance. No positive ground from this test cancels
    another ground, and the proposal makes no final factual determination. -/
def reply (proof explanation : Truth) : Evidence
  | .«用户数据异常» => .yes
  | .«充分举证» => proof
  | .«合理解释» => explanation
  | _ => .unknown

theorem incompleteRecords :
    taobao (reply .unknown .yes) = .unknown ∧ instant (reply .unknown .yes) = .unknown ∧
    taobao (reply .unknown .no) = .yes ∧ instant (reply .unknown .no) = .yes ∧
    taobao (reply .yes .yes) = .no ∧ instant (reply .yes .yes) = .no := by decide +kernel

inductive Review where
  | closeGround | hold | refer
  deriving DecidableEq

/-- Proposed screen. No corroboration or no verifiable opportunity to
    respond means keeping the case open without using this adverse ground. -/
def screen (ground opportunity corroboration : Truth) : Review :=
  match ground, opportunity, corroboration with
  | .no, _, _ => .closeGround
  | .yes, .yes, .yes => .refer
  | _, _, _ => .hold

theorem exactReferral (s : Evidence) (notice check : Truth) :
    screen (instant s) notice check = .refer ↔
      taobao s = .yes ∧ notice = .yes ∧ check = .yes := by
  change screen (taobao s) notice check = .refer ↔ _
  cases taobao s <;> cases notice <;> cases check <;> decide +kernel

theorem costAndControls :
    let failed := reply .no .yes
    let answered := reply .yes .yes
    screen (taobao failed) .no .yes = .hold ∧
    screen (instant failed) .yes .unknown = .hold ∧
    screen (instant failed) .yes .yes = .refer ∧
    screen (taobao answered) .yes .yes = .closeGround ∧
    screen (instant (reply .unknown .yes)) .yes .yes = .hold := by decide +kernel

theorem rejectionIsNotUnbinding :
    let s := observe [.«变更生效前», .«停止使用», .«明示拒绝变更», .«已绑定», .«不同意修订版»]
      [.«绑定已解除»]
    paragraph_11609.scope .user .power .«终止协议» s = .yes ∧
    paragraph_7231.scope .user .power .«终止协议» s = .yes ∧
    paragraph_2631.scope .user .duty .«在生效前解除绑定» s = .yes ∧
    paragraph_2558.scope .provider .duty .«停止按绑定协议共享信息» s = .no := by decide +kernel

theorem cancellationAndRetention :
    let s := observe [.«满足公示注销条件», .«闪购账户注销», .«此前互绑», .«绑定已解除»,
      .«协议终止», .«符合法定期限方式»] []
    paragraph_7189.scope .user .power .«终止协议» s = .yes ∧
    paragraph_2200.scope .provider .effect .«自动解除绑定» s = .yes ∧
    paragraph_2558.scope .provider .duty .«停止按绑定协议共享信息» s = .yes ∧
    paragraph_7665.scope .provider .permission .«继续保存其他内容信息» s = .yes := by decide +kernel

theorem refundGrounds :
    let s := observe [.«已支付», .«运力不足或不可抗力等致履约不能»] [.«平台已按本条关闭订单»]
    paragraph_2900.scope .user .claim .«要求商家退款» s = .yes ∧
    (∀ v : Evidence, paragraph_4290.scope .provider .effect .«款项原路退回» v =
      paragraph_4077.scope .provider .effect .«款项原路退回» v) ∧
    paragraph_4077.scope .provider .effect .«款项原路退回» s = .no :=
  ⟨by decide +kernel, fun _ => rfl, by decide +kernel⟩

/-- Under either textual reading the four adverse grounds coincide.
    The duty to submit evidence remains a separate query. -/
theorem alternativeConsequence (s : Evidence) :
    let r := Reading.bothResponsesMissing
    finding paragraph_8993 s r = finding paragraph_6547 s r ∧
    finding paragraph_6547 s r = finding paragraph_10404 s r ∧
    finding paragraph_6547 s r = finding paragraph_9141 s r := ⟨rfl, rfl, rfl⟩

theorem exactDisagreement (proof explanation : Truth) :
    let s := reply proof explanation
    (taobao s ≠ finding paragraph_6547 s .bothResponsesMissing ↔ proof ≠ explanation) ∧
    taobao s = either (invert proof) (invert explanation) ∧
    finding paragraph_6547 s .bothResponsesMissing = both (invert proof) (invert explanation) := by
  cases proof <;> cases explanation <;> decide +kernel

theorem contestedReply :
    let s := reply .no .yes
    screen (taobao s) .yes .yes = .refer ∧
    screen (finding paragraph_6547 s .bothResponsesMissing) .yes .yes = .closeGround ∧
    screen (taobao (reply .no .no)) .yes .yes = .refer ∧
    screen (finding paragraph_6547 (reply .no .no) .bothResponsesMissing) .yes .yes = .refer := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.EvidenceAndExit
