import Lean4Terms.Corporations.Alibaba.Taobao.CN.SoftwareLicense.Updated20251204H741fdeeb.Agreement
import Lean4Terms.Corporations.Alibaba.Xianyu.CN.SoftwareLicense.Observed20261219H4879498e.Agreement
import Lean4Terms.Corporations.Alibaba.Ali1688.CN.SoftwareLicense.Updated20260104H16b39d82.Agreement
import Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement
import Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e.Agreement

namespace Lean4Terms.Analysis.Alibaba.ChannelAndPurpose
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Taobao.CN.SoftwareLicense.Updated20251204H741fdeeb
  (paragraph_666)
open Lean4Terms.Corporations.Alibaba.Xianyu.CN.SoftwareLicense.Observed20261219H4879498e
  (paragraph_1435 paragraph_3003 paragraph_5504)
open Lean4Terms.Corporations.Alibaba.Ali1688.CN.SoftwareLicense.Updated20260104H16b39d82
  (paragraph_706)
open Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a
  (paragraph_3957 paragraph_7132 paragraph_1260 paragraph_13758)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_5276)
open Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e
  (paragraph_4866 paragraph_3834)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- These three queries concern the specific commercial-operation ban.
    They do not return the separate general non-commercial scope clause. -/
def taobaoBan (s : Evidence) := paragraph_666.scope .user .ban .«商业运营使用» s
def marketBan (s : Evidence) := paragraph_1435.scope .user .ban .«商业运营使用» s
def wholesaleBan (s : Evidence) := paragraph_706.scope .user .ban .«商业运营使用» s

theorem exceptionIsLocal (s : Evidence) :
    taobaoBan s = marketBan s ∧
    marketBan s = both (wholesaleBan s) (invert (s .«另获许可»)) := by
  have law (x y : Truth) :
      either .no (both (both (both .yes x) (both .yes (invert y))) .yes) =
        both (either .no (both (both (both .yes x) .yes) .yes)) (invert y) := by
    cases x <;> cases y <;> rfl
  exact ⟨rfl, law (s .«商业运营目的») (s .«另获许可»)⟩

def activity (s : Evidence) := paragraph_3957.scope .user .permission .«开展相关运营» s
def charge (s : Evidence) :=
  paragraph_3003.scope .provider .effect .«实时划扣基础软件服务费及软件服务费» s

/-- Certified seller, same service and fee scope. A fee trigger cannot tell
    whether an additional software license was given. -/
def seller (licensed : Truth) : Evidence
  | .«卖家用户» | .«使用关联互联网信息服务的软件服务» | .«在收费范围»
  | .«已开放特色服务类别» | .«完成必要认证» | .«商业运营目的» | .«商业目的» => .yes
  | .«另获许可» => licensed
  | _ => .unknown

theorem sellerProfile (lic : Truth) :
    let s := seller lic
    activity s = .yes ∧ charge s = .yes ∧ marketBan s = invert lic ∧
    paragraph_1435.scope .user .ban .«超出非商业合理自用范围» s .permitOnlySpecificUse = .yes := by
  cases lic <;> decide +kernel

theorem feeAndFeatureDoNotDetermineBan :
    ¬ ∃ f : Truth → Truth → Truth, ∀ s : Evidence, f (activity s) (charge s) = marketBan s := by
  rintro ⟨f, h⟩
  have specialize (lic : Truth) : f .yes .yes = invert lic := by
    obtain ⟨a, c, b, _⟩ := sellerProfile lic
    simpa only [a, b, c] using h (seller lic)
  have bad := (specialize .yes).symm.trans (specialize .no)
  cases bad

theorem ordinaryResale :
    let s := observe [.«在淘宝平台购买商品», .«淘宝购买后闲置», .«个人消费合理自用»]
      [.«商业目的», .«商业运营目的», .«另获许可»]
    paragraph_5276.scope .user .permission .«一键转卖闲置商品» s = .yes ∧
    paragraph_3957.scope .user .permission .«一键转卖发布并转让» s = .yes ∧
    taobaoBan s = .no ∧ marketBan s = .no ∧
    paragraph_666.scope .user .permission .«个人消费合理自用软件» s = .yes ∧
    paragraph_1435.scope .user .permission .«个人消费合理自用软件» s = .yes := by
  decide +kernel

theorem separateConsents :
    let s := seller .yes
    let a := observe [.«商业运营目的», .«商业化用途», .«闲鱼事先书面许可»] [.«另获许可»]
    activity s = .yes ∧ marketBan s = .no ∧
    paragraph_7132.scope .user .ban .«商业化使用闲鱼智能输出» s = .unknown ∧
    marketBan a = .yes ∧
    paragraph_7132.scope .user .ban .«商业化使用闲鱼智能输出» a = .no := by decide +kernel

def trade (s : Evidence) :=
  paragraph_4866.scope .user .duty .«基于真实贸易需求» s

/-- Triage for one act. Channel means this act uses the licensed client.
    Unknown channel stays unknown whenever the missing observation matters. -/
def checkClient (channel : Truth) (s : Evidence) : Truth :=
  both (trade s) (both channel (wholesaleBan s))

def buyer (purpose : Truth) : Evidence
  | .«采购» => .yes
  | .«商业运营目的» => purpose
  | _ => .unknown

theorem clientFilter (channel purpose : Truth) :
    checkClient channel (buyer purpose) = both channel purpose := by
  cases channel <;> cases purpose <;> decide +kernel

theorem channelMatters :
    paragraph_3834.scope .user .permission .«询价采购评价» (buyer .yes) = .yes ∧
    trade (buyer .yes) = .yes ∧
    checkClient .yes (buyer .yes) = .yes ∧
    checkClient .no (buyer .yes) = .no ∧
    checkClient .unknown (buyer .yes) = .unknown ∧
    checkClient .yes (buyer .unknown) = .unknown := by decide +kernel

theorem differentInstructions :
    let community := observe [.«已按约通知支付机构打款», .«卖家用户», .«本协议有效期内»,
      .«依约收到浙江闲鱼指示»] [.«已实际结算或提现到用户支付账户», .«依约收到杭州闲鱼指示»]
    let client := observe [.«卖家用户», .«本协议有效期内», .«依约收到杭州闲鱼指示»]
      [.«依约收到浙江闲鱼指示»]
    paragraph_1260.scope .user .effect .«处于待结算状态» community = .yes ∧
    paragraph_13758.scope .external .permission .«止付支付账户余额及待结算款» community = .yes ∧
    paragraph_5504.scope .external .permission .«止付支付宝余额及待结算款» community = .no ∧
    paragraph_13758.scope .external .permission .«止付支付账户余额及待结算款» client = .no ∧
    paragraph_5504.scope .external .permission .«止付支付宝余额及待结算款» client = .yes := by
  decide +kernel

def limits (c : Clause) (s : Evidence) (r : Reading) :=
  c.scope .user .ban .«超出非商业合理自用范围» s r

/-- Reading the second sentence as qualifying both sentences only helps
    for the commercial operation covered by the permission. -/
theorem licenseReadings (lic : Truth) :
    let s := seller lic
    activity s = .yes ∧
    limits paragraph_666 s .permitOnlySpecificUse = .yes ∧
    limits paragraph_1435 s .permitOnlySpecificUse = .yes ∧
    limits paragraph_666 s .permitAlsoExtendsScope = invert lic ∧
    limits paragraph_1435 s .permitAlsoExtendsScope = invert lic ∧
    marketBan s = invert lic := by
  cases lic <;> decide +kernel

theorem scopeControls :
    let privateUse := observe [.«个人消费合理自用»] [.«商业目的», .«商业运营目的»]
    let unrelated := observe [.«商业目的», .«另获许可»] [.«商业运营目的»]
    limits paragraph_666 privateUse .permitAlsoExtendsScope = .no ∧
    limits paragraph_1435 privateUse .permitOnlySpecificUse = .no ∧
    limits paragraph_666 unrelated .permitAlsoExtendsScope = .yes ∧
    limits paragraph_1435 unrelated .permitAlsoExtendsScope = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.ChannelAndPurpose
