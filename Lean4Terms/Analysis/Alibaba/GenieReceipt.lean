import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieReceipt
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d
  (paragraph_11181 paragraph_2717 paragraph_11264 paragraph_11305 paragraph_11355
   paragraph_11755 paragraph_7180 paragraph_3065)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3
  (paragraph_6785 paragraph_6839 paragraph_7027 paragraph_7168 paragraph_3197
   paragraph_3353 paragraph_4220 paragraph_3900)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One completed, received order, no other orders. The first argument is
    the two 15-day waits taken together. This is eligibility before exit. -/
def before (mature pending need : Truth) : Evidence
  | .«完成订单» | .«确认收货» | .«指定商品» => .yes
  | .«未完订单» => .no
  | .«未完售后» => pending
  | .«两者后满十五天» => mature
  | .«需开发票» => need
  | _ => .unknown

def eligible (mature pending : Truth) :=
  paragraph_11181.scope .user .permission .«正常注销商城» (before mature pending .unknown)

def needsOrder (need : Truth) :=
  let s := before .unknown .no need
  both (paragraph_6785.scope .user .permission .«经平台申请电子普票或纸质专票» s)
    (both (paragraph_6839.scope .user .duty .«订单完成后三十日内在订单勾选填写» s)
      (paragraph_2717.scope .user .duty .«提供抬头税号及收件邮箱» s))

theorem twoTests (mature pending need : Truth) :
    eligible mature pending = both mature (invert pending) ∧
    needsOrder need = need := by
  cases mature <;> cases pending <;> cases need <;> decide +kernel

/-- A completed exit is a separate event. This tests the documented
    in-order route only. Time is measured in elapsed days on each clock. -/
def afterExit :=
  let s := observe [.«主动注销商城», .«商城订单»] []
  both (paragraph_11264.scope .user .effect .«不能再登录查看含未付款订单» s)
    (paragraph_11305.scope .user .effect .«自动退出且重注册仍不能查原订单» s)

def exposed (completion receipt : Nat) (pending need : Truth) :=
  let mature := if 15 ≤ completion ∧ 15 ≤ receipt then Truth.yes else .no
  let inTime := if completion ≤ 30 then Truth.yes else .no
  both (eligible mature pending) (both (needsOrder need) (both inTime afterExit))

theorem interval (completion receipt : Nat) (pending need : Truth) :
    exposed completion receipt pending need = .yes ↔
      15 ≤ completion ∧ completion ≤ 30 ∧ 15 ≤ receipt ∧ pending = .no ∧ need = .yes := by
  have yes : ∀ a b, both a b = .yes ↔ a = .yes ∧ b = .yes := by
    intro a b
    cases a <;> cases b <;> decide
  have ok : invert pending = .yes ↔ pending = .no := by cases pending <;> decide
  have a : afterExit = .yes := by decide +kernel
  unfold exposed
  simp only [(twoTests _ pending need).1, (twoTests .yes pending need).2, a, yes, ok]
  split <;> split <;> simp_all <;> omega

theorem boundaries :
    let s := observe [.«主动注销商城», .«商城订单», .«平台过错致不能抵扣», .«发票信息变化»]
      [.«开票前», .«收票未核验»]
    exposed 15 14 .no .yes = .no ∧ exposed 14 15 .no .yes = .no ∧
    exposed 15 15 .no .yes = .yes ∧ exposed 30 24 .no .yes = .yes ∧
    exposed 31 25 .no .yes = .no ∧ exposed 19 25 .yes .yes = .no ∧
    exposed 19 25 .unknown .yes = .unknown ∧
    paragraph_11355.scope .provider .duty .«依法保存订单数据三年» s = .yes ∧
    paragraph_11755.scope .provider .duty .«至少保存订单信息三年» s = .yes ∧
    paragraph_7027.scope .user .permission .«联系客服修改» s = .no ∧
    paragraph_7168.scope .user .duty .«收到发票十天内通知寄回» s = .yes := by decide +kernel

/-- Proposed independent intake. It uses a receipt and an identity check,
    preserves the exit decision and does not promise issuance. -/
def residual (c r : Nat) (pending need receiptProof verified : Truth) :=
  both (exposed c r pending need) (invert (both receiptProof verified))

theorem alternative (c r : Nat) (p n : Truth) :
    residual c r p n .yes .yes = .no ∧
    residual c r p n .no .yes = exposed c r p n ∧
    residual c r p n .yes .no = exposed c r p n ∧
    residual 17 18 .no .yes .yes .unknown = .unknown ∧
    residual 17 18 .no .no .no .no = .no ∧ eligible .yes .no = .yes := by
  unfold residual
  cases exposed c r p n <;> decide +kernel

theorem severalPeople :
    let dispatched := observe [.«代付», .«代买», .«收件人非本人», .«商城收到订单»,
      .«该件实际出库直接发运», .«尚未妥投», .«符合法规», .«符合异常情形»] []
    let missing := observe [.«商城收到订单», .«缺货», .«已付款»]
      [.«该件实际出库直接发运», .«订单取消»]
    paragraph_7180.scope .user .duty .«提供代付人支付宝或手机号» dispatched = .yes ∧
    paragraph_3065.scope .user .duty .«提供收件资料并确保获同意» dispatched = .yes ∧
    paragraph_3197.scope .user .liability .«收件人行为及意思法律后果连带责任» dispatched = .yes ∧
    paragraph_3353.scope .user .effect .«就该件与精灵或商家成立合同» dispatched = .yes ∧
    paragraph_4220.scope .provider .power .«单方取消并退款到支付账户» dispatched = .yes ∧
    paragraph_3353.scope .user .effect .«就该件与精灵或商家成立合同» missing = .no ∧
    paragraph_3900.scope .provider .duty .«办理退款» missing .paidShortage = .yes ∧
    paragraph_3900.scope .provider .duty .«办理退款» missing .uponCancellation = .no := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.GenieReceipt
