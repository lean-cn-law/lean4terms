import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d.Agreement

namespace Lean4Terms.Analysis.Alibaba.TmallGlobalRules
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem afterHour :
    let s0 := observe [.«付款后», .«付款一小时后»] [.«商品标一小时可退», .«需卖家确认订单»]
    let s1 := observe [.«付款后», .«付款一小时后», .«商品标一小时可退»] []
    let s2 := observe [.«付款后», .«需卖家确认订单», .«物流显示订单已确认»] [.«付款一小时后»]
    paragraph_13669.scope .user .permission .«申请退款» s0 = .yes ∧
    paragraph_12451.scope .provider .effect .«不支持买家退款» s0 .allRefunds = .yes ∧
    paragraph_12451.scope .provider .effect .«不支持买家退款» s0 .markedRefunds = .no ∧
    paragraph_12451.scope .provider .effect .«不支持买家退款» s1 .markedRefunds = .yes ∧
    paragraph_13669.scope .user .permission .«申请退款» s1 = .yes ∧
    paragraph_12451.scope .provider .effect .«不支持买家退款» s2 .markedRefunds = .yes ∧
    paragraph_12451.scope .provider .effect .«不支持买家退款» s2 .allRefunds = .yes := by
  decide +kernel

theorem sellerResponse :
    let s0 := observe [.«发货前申请退款», .«申请起二十四小时内仍未发货»] [.«申请起二十四小时内未处理退款»]
    let s1 := observe [.«发货前申请退款», .«申请起二十四小时内仍未发货», .«申请起二十四小时内未处理退款»] []
    let s2 := observe [.«发货前申请退款»] [.«申请起二十四小时内仍未发货», .«申请起二十四小时内未处理退款»]
    paragraph_13669.scope .provider .duty .«通知支付宝向买家退款» s0 .shipAndHandle = .yes ∧
    paragraph_13669.scope .provider .duty .«通知支付宝向买家退款» s0 .shipOrHandle = .no ∧
    paragraph_13669.scope .provider .duty .«通知支付宝向买家退款» s1 .shipOrHandle = .yes ∧
    paragraph_13669.scope .provider .duty .«通知支付宝向买家退款» s2 .shipAndHandle = .no := by
  decide +kernel

theorem noScan :
    let s0 := observe [.«保税进口», .«发货满三十天», .«三十天内无物流或未显示签收»] [.«买家申请退款», .«买家点击确认收货», .«非保税跨境零售»]
    let s1 := observe [.«保税进口», .«发货满三十天», .«三十天内无物流或未显示签收», .«买家申请退款»] [.«买家点击确认收货»]
    let s2 := observe [.«非保税跨境零售», .«发货满九十天», .«九十天内无物流或未显示签收»] [.«买家申请退款», .«买家点击确认收货»]
    let s3 := observe [.«非保税跨境零售», .«点击发货后物流显示破损无法发货»] []
    paragraph_16152.scope .provider .effect .«点击发货满三十天自动确认收货» s0 = .yes ∧
    paragraph_16152.scope .provider .duty .«通知支付宝付款给卖家» s0 = .yes ∧
    paragraph_16486.scope .provider .duty .«通知支付宝付款给卖家» s0 = .no ∧
    paragraph_16152.scope .provider .effect .«点击发货满三十天自动确认收货» s1 = .no ∧
    paragraph_16152.scope .provider .duty .«通知支付宝付款给卖家» s1 = .no ∧
    paragraph_16486.scope .provider .effect .«点击发货满九十天自动确认收货» s2 = .yes ∧
    paragraph_16611.scope .provider .duty .«通知支付宝向买家退款» s3 = .yes := by
  decide +kernel

theorem refundOnly :
    let s0 := observe [.«适用仅退款流程», .«申请起四十八小时内同意退款»] [.«申请起四十八小时内未处理»]
    let s1 := observe [.«适用仅退款流程», .«申请起四十八小时内未处理»] [.«申请起四十八小时内同意退款», .«适用退货流程»]
    let s2 := observe [.«适用退货流程», .«申请起四十八小时内未处理»] [.«申请起四十八小时内同意退货», .«适用仅退款流程»]
    paragraph_16948.scope .provider .duty .«通知支付宝向买家退款» s0 .noReplyOrApproval = .yes ∧
    paragraph_16948.scope .provider .duty .«通知支付宝向买家退款» s0 .neitherReplyNorApproval = .no ∧
    paragraph_16948.scope .provider .duty .«通知支付宝向买家退款» s1 .noReplyOrApproval = .yes ∧
    paragraph_16948.scope .provider .duty .«通知支付宝向买家退款» s1 .neitherReplyNorApproval = .yes ∧
    paragraph_17737.scope .provider .effect .«默认同意并通知买家退货» s1 .noReplyOrApproval = .no ∧
    paragraph_17737.scope .provider .effect .«默认同意并通知买家退货» s2 .noReplyOrApproval = .yes ∧
    paragraph_17737.scope .provider .effect .«默认同意并通知买家退货» s2 .neitherReplyNorApproval = .yes ∧
    paragraph_16948.scope .provider .duty .«通知支付宝向买家退款» s2 .noReplyOrApproval = .no := by
  decide +kernel

theorem pickup :
    let s0 := observe [.«买家发起上门取件», .«取件公司回传物流», .«适用退货流程»] [.«取件后续已取消», .«预约取件时退货请求已超时终止»]
    paragraph_18664.scope .provider .effect .«发起时停止原计时» s0 = .yes ∧
    paragraph_18664.scope .provider .effect .«进入第四项计时» s0 = .yes ∧
    paragraph_18781.scope .provider .effect .«进入第四项计时» s0 = .no ∧
    paragraph_18664.scope .provider .effect .«关闭退款流程» s0 = .no ∧
    paragraph_19198.scope .provider .duty .«通知支付宝向买家退款» s0 = .unknown := by
  decide +kernel

theorem separateRefusal :
    let s0 := observe [.«适用退货流程», .«商家拒绝退货», .«拒绝起一百二十小时内未操作»] [.«商家拒绝退款»]
    let s1 := observe [.«适用退货流程», .«买家已退货», .«商家拒绝退款», .«拒绝起一百二十小时内未修改退款协议»] []
    paragraph_18009.scope .user .power .«修改退款协议» s0 = .yes ∧
    paragraph_18009.scope .provider .effect .«关闭退款流程并正常交易» s0 = .no ∧
    paragraph_18070.scope .provider .effect .«关闭退款流程并正常交易» s0 = .yes ∧
    paragraph_19541.scope .provider .effect .«关闭退款流程并正常交易» s1 = .yes := by
  decide +kernel

theorem reviewClock :
    let s0 := observe [.«已评店铺», .«交易成功起一百八十天内含当日», .«评价投诉超期»] []
    let s1 := observe [.«会员可能即将危及交易或账户安全», .«已依本条采取临时管控»] [.«平台确认风险基本可控»]
    let s2 := observe [.«已依本条采取临时管控», .«平台确认风险基本可控»] []
    paragraph_21091.scope .user .permission .«追加评论» s0 = .yes ∧
    paragraph_24196.scope .provider .effect .«不受理投诉» s0 = .yes ∧
    paragraph_28855.scope .provider .duty .«按行为紧急严重程度临时管控» s1 = .yes ∧
    paragraph_28855.scope .provider .duty .«部分或全部解除管控» s1 = .no ∧
    paragraph_28855.scope .provider .duty .«部分或全部解除管控» s2 = .yes := by
  decide +kernel

theorem merchantScope :
    let s0 := observe [.«销往中国大陆», .«严重违规扣分达四十八分»] []
    let s1 := observe [.«违反商品发布规定», .«行业标准或发布规范另定措施»] []
    paragraph_8169.scope .external .duty .«提供大陆指定退货地点» s0 = .yes ∧
    paragraph_8169.scope .user .duty .«提供大陆指定退货地点» s0 = .unknown ∧
    paragraph_11164.scope .provider .power .«清退商家» s0 = .yes ∧
    paragraph_32311.scope .provider .duty .«下架违规商品并单品搜索降权三天» s1 = .no ∧
    paragraph_32311.scope .provider .priority .«行业标准或发布规范措施优先» s1 = .yes := by
  decide +kernel


/-- Whole elapsed hours. The checkpoint is just after the indicated period.
    No return details were ever entered. The request is timely, and the
    cancellation has already occurred. No other closure branch is included. -/
def missedAt (old new : Truth) : Evidence
  | .«适用退货流程» | .«商家同意退货» | .«买家发起上门取件» | .«取件后续已取消» => .yes
  | .«同意起一百六十八小时内未填退货信息» => old
  | .«取消起一百六十八小时内未填退货信息» => new
  | _ => .unknown

def elapsed (agreed canceled check : Nat) :=
  missedAt (if agreed + 168 ≤ check then .yes else .no)
    (if canceled + 168 ≤ check then .yes else .no)

theorem restarted (agreed canceled check : Nat) :
    let s := elapsed agreed canceled check
    paragraph_18332.scope .provider .effect .«关闭退款流程并正常交易» s = .no ∧
    (paragraph_18664.scope .provider .effect .«关闭退款流程» s = .yes ↔
      canceled + 168 ≤ check) ∧
    (s .«同意起一百六十八小时内未填退货信息» = .yes ∧
      paragraph_18664.scope .provider .effect .«关闭退款流程» s = .no ↔
      agreed + 168 ≤ check ∧ check < canceled + 168) := by
  have h (a b : Truth) :
      paragraph_18332.scope .provider .effect .«关闭退款流程并正常交易» (missedAt a b) = .no ∧
      paragraph_18664.scope .provider .effect .«关闭退款流程» (missedAt a b) = b ∧
      missedAt a b .«同意起一百六十八小时内未填退货信息» = a := by
    cases a <;> cases b <;> decide +kernel
  simp only [elapsed, (h _ _).1, (h _ _).2.1, (h _ _).2.2]
  split <;> split <;> simp_all <;> omega

theorem restartExample :
    let s := elapsed 0 40 168
    s .«同意起一百六十八小时内未填退货信息» = .yes ∧
    paragraph_18332.scope .provider .effect .«关闭退款流程并正常交易» s = .no ∧
    paragraph_18664.scope .provider .effect .«关闭退款流程» s = .no ∧
    paragraph_18664.scope .provider .effect .«关闭退款流程» (elapsed 0 40 208) = .yes ∧
    paragraph_18664.scope .provider .effect .«关闭退款流程» (missedAt .yes .unknown) = .unknown := by
  decide +kernel

/-- Fix the return route. Each coordinate records whether a complete log
    establishes the absence of that actor's confirmation within the window. -/
def parcel (seller buyer : Truth) : Evidence
  | .«适用退货流程» | .«买家已填退货信息» | .«快递退货» | .«服务规则中英文有歧义» => .yes
  | .«平邮退货» => .no
  | .«填写起二百四十小时内商家未确认收货» => seller
  | .«填写起二百四十小时内买家未确认收货» => buyer
  | _ => .unknown

def notice (s : Evidence) :=
  paragraph_19198.scope .provider .duty .«通知支付宝向买家退款» s

def remittance (s : Evidence) :=
  paragraph_19262.scope .provider .duty .«经支付宝向买家退款» s

def chinese (s : Evidence) (linked : Truth) :=
  paragraph_33219.preference .«以服务规则中文版为准» s
    ⟨33219, "本规则英文版", "alibaba-tmallglobal-servicerules-cn-70aa173daecda5f0", linked⟩

/-- Compare only trigger status. The two prescribed actions are different. -/
theorem actorSwitch (seller buyer : Truth) :
    let s := parcel seller buyer
    (notice s ≠ remittance s ↔ seller ≠ buyer) ∧
    notice s = seller ∧ remittance s = buyer ∧
    chinese s .yes = .yes ∧ chinese s .unknown = .unknown := by
  cases seller <;> cases buyer <;> decide +kernel

/-- Proposed English cross-reference: use the same seller log and require
    a notice. Do not infer a transfer from either the instruction or silence. -/
def proposed (s : Evidence) : Truth :=
  both (both (s .«适用退货流程») (s .«买家已填退货信息»))
    (both (s .«填写起二百四十小时内商家未确认收货»)
          (either (s .«快递退货») (s .«平邮退货»)))

theorem triggerPreservation (seller buyer : Truth) :
    let s := parcel seller buyer
    proposed s = notice s ∧ (proposed s = remittance s ↔ seller = buyer) ∧
    (proposed s = .unknown ↔ seller = .unknown) := by
  cases seller <;> cases buyer <;> decide +kernel

theorem reverseAndUnknown :
    let surface := observe [.«适用退货流程», .«买家已填退货信息», .«平邮退货»,
      .«填写起二百四十小时内商家未确认收货»] [.«快递退货», .«填写起二百四十小时内买家未确认收货»]
    let blank := observe [.«适用退货流程», .«平邮退货»] []
    let walkIn := observe [.«适用退货流程», .«买家已填退货信息»] [.«快递退货», .«平邮退货»]
    notice surface = .yes ∧ remittance surface = .no ∧ proposed surface = .yes ∧
    notice (parcel .no .yes) = .no ∧ remittance (parcel .no .yes) = .yes ∧
    notice blank = .unknown ∧ proposed blank = .unknown ∧
    notice walkIn = .no ∧ proposed walkIn = .no ∧ chinese surface .yes = .unknown := by
  decide +kernel

/-- For a fixed complete return log, compare the end of the filing window
    with a subsequent refusal. This is a timing question, with no assumption
    that both procedures remain open once one takes effect. -/
def afterReturn (due refused : Truth) : Evidence
  | .«适用退货流程» | .«买家已填退货信息» | .«快递退货» | .«买家已退货» | .«商家拒绝退款» => .yes
  | .«填写起二百四十小时内商家未确认收货» => due
  | .«拒绝起一百二十小时内未修改退款协议» => refused
  | _ => .unknown

def closed (s : Evidence) :=
  paragraph_19541.scope .provider .effect .«关闭退款流程并正常交易» s

def afterDeadlines (filed refusal check : Nat) :=
  afterReturn (if filed + 240 ≤ check then .yes else .no)
    (if refusal + 120 ≤ check then .yes else .no)

theorem earlierClosure (filed refusal : Nat) :
    (∃ check, let s := afterDeadlines filed refusal check
              closed s = .yes ∧ notice s = .no) ↔ refusal < filed + 120 := by
  have key (d r : Truth) : (closed (afterReturn d r) = .yes ∧ notice (afterReturn d r) = .no) ↔
      (r = .yes ∧ d = .no) := by cases d <;> cases r <;> decide +kernel
  simp only [afterDeadlines, key]
  constructor
  · rintro ⟨check, h, j⟩
    split at h <;> split at j <;> first | contradiction | omega
  · intro h
    refine ⟨refusal + 120, ?_⟩
    simp [show ¬filed + 240 ≤ refusal + 120 by omega]

theorem relativeDates :
    closed (afterDeadlines 0 60 180) = .yes ∧ notice (afterDeadlines 0 60 180) = .no ∧
    closed (afterDeadlines 0 120 240) = .yes ∧ notice (afterDeadlines 0 120 240) = .yes ∧
    closed (afterDeadlines 0 125 240) = .no ∧ notice (afterDeadlines 0 125 240) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TmallGlobalRules
