import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement
import Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a.Agreement
import Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1.Agreement
import Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4.Agreement

namespace Lean4Terms.Analysis.Alibaba.DebitScope
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_9668 paragraph_9315 paragraph_9593 paragraph_9816)
open Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a
  (paragraph_10966 paragraph_10740 paragraph_13758 paragraph_11274)
open Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e
  (paragraph_10098 paragraph_9541 paragraph_10013 paragraph_10287)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1
  (paragraph_8620)
open Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd
  (paragraph_6996)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a
  (paragraph_7305 paragraph_5775)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4
  (paragraph_5546 paragraph_4706)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One disputed amount at a time. The three purposes are independent inputs,
    not an inference from client status or the kind of loss. -/
def facts (harm defaulted common others consumers : Truth) : Evidence
  | .«用户行为致第三方损失» => harm
  | .«怠于履行调处决定» => defaulted
  | .«为保护社会公共利益» => common
  | .«为保护其他用户合法权益» => others
  | .«为保护消费者权益» => consumers
  | _ => .unknown

def variants (harm defaulted common : Truth) :=
  let s := facts harm defaulted common .unknown .unknown
  let pair (c : Clause) :=
    (c.scope .provider .power .«指示支付宝划扣相应款项» s .independentGrounds,
     c.scope .provider .power .«指示支付宝划扣相应款项» s .publicInterestRequired)
  (pair paragraph_9668, pair paragraph_10966)

theorem ambiguity (harm defaulted common : Truth) :
    let v := variants harm defaulted common
    let event := either harm defaulted
    v.1 = v.2 ∧
    v.1 = (either event common, both event common) ∧
    (v.1.1 = v.1.2 ↔ event = common) ∧
    (v.1 = (.yes, .no) ↔
      (event = .yes ∧ common = .no) ∨ (event = .no ∧ common = .yes)) ∧
    (v.1.2 = .yes → v.1.1 = .yes) := by
  cases harm <;> cases defaulted <;> cases common <;> decide +kernel

theorem affiliate :
    let s := observe [.«为保护社会公共利益», .«属相应关联公司»]
      [.«用户行为致第三方损失», .«怠于履行调处决定»]
    let t := observe [.«为保护社会公共利益», .«用户行为致第三方损失»] [.«属相应关联公司»]
    paragraph_9668.scope .group .power .«指示支付宝划扣相应款项» s .independentGrounds = .yes ∧
    paragraph_10966.scope .group .power .«指示支付宝划扣相应款项» s .publicInterestRequired = .no ∧
    paragraph_9668.scope .group .power .«指示支付宝划扣相应款项» t .independentGrounds = .no ∧
    paragraph_10966.scope .group .power .«指示支付宝划扣相应款项» t .publicInterestRequired = .no := by
  decide +kernel

def business (s : Evidence) :=
  paragraph_10098.scope .provider .power .«指示支付宝划扣相应款项» s

def parcel (s : Evidence) :=
  paragraph_8620.scope .provider .power .«指示支付宝划扣相应款项» s

theorem purposes (harm defaulted common special : Truth) :
    let s := facts harm defaulted common special special
    business s = parcel s ∧
    business s = both (either harm defaulted) (either common special) := by
  cases harm <;> cases defaulted <;> cases common <;> cases special <;> decide +kernel

theorem differentPurposes :
    let a := facts .yes .no .no .yes .no
    let b := facts .no .yes .no .no .yes
    let c := facts .no .no .yes .yes .yes
    let d := facts .yes .no .no .no .unknown
    (business a, parcel a) = (.yes, .no) ∧
    (business b, parcel b) = (.no, .yes) ∧
    (business c, parcel c) = (.no, .no) ∧
    (business d, parcel d) = (.no, .unknown) ∧
    (variants .yes .no .no).1 = (.yes, .no) ∧
    (variants .no .no .yes).2 = (.yes, .no) ∧
    (variants .yes .no .unknown).1 = (.yes, .unknown) := by decide +kernel

theorem stopAndNotify :
    let s := observe [.«危及他人交易安全风险», .«本协议有效期内»]
      [.«发生违约», .«支付宝收到相应风险信息», .«依约收到浙江闲鱼指示»]
    let t := observe [.«支付宝收到相应风险信息», .«本协议有效期内»] [.«依约收到浙江闲鱼指示»]
    let u := observe [.«本协议有效期内», .«依约收到浙江闲鱼指示»] []
    paragraph_9315.scope .provider .duty .«按风险程度指示取消收款止付等» s = .yes ∧
    paragraph_9541.scope .provider .duty .«按风险程度指示取消收款止付等» s = .yes ∧
    paragraph_10740.scope .provider .duty .«依法按风险程度传递相应信息» s = .yes ∧
    paragraph_10740.scope .external .power .«自行决定取消收款止付等措施» s = .no ∧
    paragraph_10740.scope .external .power .«自行决定取消收款止付等措施» t = .yes ∧
    paragraph_13758.scope .external .permission .«支付账户余额及待结算款» t = .no ∧
    paragraph_13758.scope .external .permission .«支付账户余额及待结算款» u = .yes := by decide +kernel

theorem shortfall :
    let s := observe [.«符合本项支付条件», .«余额或保证金不足», .«支付宝余额不足»]
      [.«平台已垫付»]
    let t := observe [.«平台已垫付»] []
    paragraph_9668.scope .provider .permission .«代付相应款项» s = .yes ∧
    paragraph_8620.scope .provider .permission .«代付相应款项» s = .yes ∧
    paragraph_10966.scope .provider .power .«自行决定是否垫付» s = .yes ∧
    paragraph_10098.scope .provider .permission .«代付相应款项» s = .yes ∧
    paragraph_10098.scope .provider .noDuty .«代付相应款项» s = .yes ∧
    paragraph_9668.scope .user .duty .«返还垫款并赔偿平台全部损失» s = .no ∧
    paragraph_8620.scope .user .duty .«返还垫款并赔偿平台全部损失» s = .no ∧
    paragraph_10966.scope .user .duty .«返还垫款并赔偿平台全部损失» t = .yes ∧
    paragraph_10098.scope .user .duty .«返还垫款并赔偿平台全部损失» t = .yes := by decide +kernel

theorem thirdParty (assumed : Truth) :
    let s : Evidence := fun
      | .«因用户行为受第三人主张» | .«用户行为致第三方主张» => .yes
      | .«已对第三人承担给付等义务» | .«已向第三方承担给付等义务» => assumed
      | _ => .unknown
    paragraph_9593.scope .provider .claim .«追偿全部损失» s = assumed ∧
    paragraph_10013.scope .provider .claim .«追偿全部损失» s = assumed ∧
    paragraph_6996.scope .provider .claim .«追偿全部损失» s = assumed ∧
    paragraph_8620.scope .provider .claim .«追偿全部损失» s = assumed := by
  cases assumed <;> decide +kernel

theorem elsewhere (due short : Truth) :
    let s : Evidence := fun
      | .«应支付所述赔偿» => due
      | .«支付宝款项不足» => short
      | _ => .unknown
    paragraph_9816.scope .provider .power .«指示支付宝划扣赔偿款» s = due ∧
    paragraph_9816.scope .provider .power .«抵减本方或关联方其他协议权益» s = both due short ∧
    paragraph_11274.scope .provider .power .«抵减本方或关联方其他协议权益» s = both due short ∧
    paragraph_10287.scope .provider .power .«抵减其他协议款项及权益» s = both due short ∧
    paragraph_8620.scope .provider .power .«抵减在菜鸟其他协议下权益» s = both due short ∧
    paragraph_8620.scope .provider .power .«继续追偿» s = both due short := by
  cases due <;> cases short <;> decide +kernel

def funds (s : Evidence) :=
  (paragraph_7305.scope .provider .power .«从阿里体系内发现的有资金账号抵扣用户应付物流费» s,
   paragraph_5546.scope .provider .power .«从阿里体系内发现的有资金账号抵扣用户应付物流费» s)

def fromAward (s : Evidence) :=
  (paragraph_5775.scope .provider .power .«从应赔用户款项扣未足费用及损失» s,
   paragraph_4706.scope .provider .power .«从应赔用户款项扣未足费用及损失» s)

def owed := observe [.«有应付物流费», .«发现体系内有资金账号», .«避免菜鸟损失»,
  .«未及时付清», .«客诉判定菜鸟应向用户赔付»] [.«应支付所述赔偿»]

theorem feeRoutes :
    let s := observe [.«有应付物流费», .«发现体系内有资金账号», .«避免菜鸟损失»]
      [.«客诉判定菜鸟应向用户赔付»]
    let t := observe [.«有应付物流费», .«未及时付清», .«客诉判定菜鸟应向用户赔付»]
      [.«发现体系内有资金账号»]
    funds s = (.yes, .yes) ∧ fromAward s = (.no, .no) ∧
    funds t = (.no, .no) ∧ fromAward t = (.yes, .yes) ∧
    funds owed = (.yes, .yes) ∧ fromAward owed = (.yes, .yes) ∧
    paragraph_8620.scope .provider .power .«抵减在菜鸟其他协议下权益» owed = .no := by
  decide +kernel

/-- Suggested ledger for the same, confirmed, unpaid freight amount. Units
    may be cents. No other losses, refunds, concurrent writes or legal
    overrides. Debit the second source only after confirming the first. -/
def staged (demand available award : Nat) (account claim : Truth) : Nat × Nat :=
  let first := if account = .yes then min demand available else 0
  let next := if claim = .yes then min (demand - first) award else 0
  (first, next)

def totals (demand available award : Nat) (s : Evidence) :=
  let f := funds s
  let c := fromAward s
  (staged demand available award f.1 c.1, staged demand available award f.2 c.2)

theorem limitRecovery (demand available award : Nat) :
    let p := totals demand available award owed
    p.1 = p.2 ∧
    p.1.1 ≤ available ∧ p.1.2 ≤ award ∧
    p.1.1 + p.1.2 = min demand (available + award) ∧
    (p.1.1 + p.1.2 < demand ↔ available + award < demand) := by
  have h : funds owed = (.yes, .yes) := by decide +kernel
  have k : fromAward owed = (.yes, .yes) := by decide +kernel
  simp only [totals, h, k, staged, ite_true]
  exact ⟨trivial, by omega, by omega, by omega, by omega⟩

theorem reconciliation :
    let s := observe [.«有应付物流费», .«未及时付清»] []
    let fromClaim := observe [.«有应付物流费», .«未及时付清», .«客诉判定菜鸟应向用户赔付»]
      [.«发现体系内有资金账号»]
    totals 60 40 50 owed = ((40, 20), (40, 20)) ∧
    min 60 40 + min 60 50 > 60 ∧
    totals 60 40 50 s = ((0, 0), (0, 0)) ∧
    totals 60 40 50 fromClaim = ((0, 50), (0, 50)) ∧
    totals 60 40 10 owed = ((40, 10), (40, 10)) ∧
    totals 0 40 50 owed = ((0, 0), (0, 0)) := by decide +kernel

end Lean4Terms.Analysis.Alibaba.DebitScope
