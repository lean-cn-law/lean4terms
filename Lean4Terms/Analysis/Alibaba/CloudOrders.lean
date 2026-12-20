import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudOrders
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_505 paragraph_8301 paragraph_328 paragraph_1512 paragraph_4077)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_14948 paragraph_15071 paragraph_19096 paragraph_3688 paragraph_15060
   paragraph_15040 paragraph_2438 paragraph_26997 paragraph_102700 paragraph_30377
   paragraph_104888 paragraph_106149 paragraph_5695 paragraph_5813 paragraph_65339
   paragraph_65426 paragraph_5020)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A lower-ranking provision cannot identify an absent order page.
    Hold fixed a hypothesized conflict involving this product. -/
theorem hierarchy (page : Truth) :
    let s : Evidence := fun
      | .«文件不一致» | .«专用条款或附件适用» | .«全局事务» | .«先付费» |
        .«使用或购买具体云服务» | .«下单满三日» | .«下单未立即付费» => .yes
      | .«已付服务费» | .«七日届满仍未付费» | .«七日内售罄» => .no
      | .«相关页面适用» => page
      | _ => .unknown
    let b : Binding := ⟨15060, "通用条款",
      "alibaba-alibabacloud-productservices-cn-e3ba8c85edd8c4f2", .yes⟩
    let higher : Binding := { b with start := 15040, reference := "专用条款和附件" }
    paragraph_505.scope .user .possibility .«另行确认云服务条款» s = .yes ∧
    paragraph_8301.scope .parties .effect .«条款网页规范服务说明操作文档及点击确认条件共同约束且可互释» s = .yes ∧
    paragraph_14948.scope .parties .priority .«依所列层级处理不一致» s = .yes ∧
    paragraph_15071.scope .parties .effect .«通用条款列第三» s = .yes ∧
    paragraph_19096.scope .parties .effect .«订单失效» s = .yes ∧
    paragraph_3688.scope .parties .effect .«订单及服务合意失效» s = .no ∧
    paragraph_15060.preference .«专用条款和附件优于通用条款» s b (actor := .parties) = .yes ∧
    paragraph_15040.preference .«服务说明价格说明其他订购页优先» s higher (actor := .parties) = page ∧
    paragraph_15040.preference .«服务说明价格说明其他订购页优先» s
        { higher with version := "" } (actor := .parties) = both page .unknown := by
  cases page <;> decide +kernel

/-- Compare reserved capacity, continued use, and a separately retained
    snapshot on the same account. A website visit is not service use. -/
theorem resources (use released : Truth) :
    let s : Evidence := fun
      | .«资源包到期» | .«有后付费服务» | .«云服务器快照» | .«预付资源包到期» |
        .«NAT网关» | .«固期或资源包» | .«到期未及时续订» | .«音视频通信» |
        .«对象存储OSS» | .«云备份» | .«阿里云大陆网站» => .yes
      | .«法定例外» | .«双方另约» | .«续订资源包» | .«阿里云国际站» => .no
      | .«继续使用» => use
      | .«自行释放快照» => released
      | _ => .unknown
    paragraph_328.scope .parties .effect .«适用浏览注册等网站服务» s = .yes ∧
    paragraph_2438.scope .provider .effect .«转后付费持续计费并扣款» s = use ∧
    paragraph_26997.scope .provider .effect .«转后付费持续计费并扣款» s = use ∧
    paragraph_102700.scope .provider .effect .«视为按量续用持续计费» s = invert released ∧
    paragraph_30377.scope .provider .effect .«不自动开通创建按量服务» s = .yes ∧
    paragraph_104888.scope .provider .effect .«视为按量续用持续计费» s .gatewayDeemed = .yes ∧
    paragraph_104888.scope .provider .effect .«视为按量续用持续计费» s .gatewayContinued = use ∧
    paragraph_106149.scope .parties .effect .«服务终止» s = .yes ∧
    paragraph_106149.scope .provider .effect .«视为按量续用持续计费» s .gatewayContinued = use := by
  cases use <;> cases released <;> decide +kernel

/-- Same debtor. Written notice for offsetting a matured debt and the
    all-account threshold do not control one another. -/
theorem otherAccount (notice short : Truth) :
    let s : Evidence := fun
      | .«未按时付费» | .«平台或关联方负有到期债务» | .«同人多云账号» | .«部分账号欠费» |
        .«认定同一主体拥有多账号» | .«同名多账户» => .yes
      | .«已书面通知用户» => notice
      | .«合计资金不足抵欠费及其他应付款» => short
      | .«违法违规违约致已有账号被冻结或注销» => .no
      | _ => .unknown
    paragraph_1512.scope .provider .power .«统一处理多账号» s = .yes ∧
    paragraph_4077.scope .provider .power .«冻结或注销其他全部或部分账户» s = .no ∧
    paragraph_5695.scope .group .power .«以到期债务直接抵应付费用» s (toward := some .user) =
        notice ∧
    paragraph_5813.scope .parties .effect .«各账号独立计费» s = .yes ∧
    paragraph_5813.scope .provider .power .«以预缴未耗资金抵其他账号欠费及应付款» s = .yes ∧
    paragraph_5813.scope .provider .power .«拒绝和终止全部账号服务» s = short := by
  cases notice <;> cases short <;> decide +kernel

/-- A failure of a DataV renewal may result from the cloud balance
    even if the separate Alipay requirement is observed. -/
def chargeable (cloud due : Nat) := decide (due ≤ cloud)

theorem wallet (alipay cloud due : Nat) :
    let s : Evidence := fun
      | .«DataV» | .«购买服务» | .«勾选自动续费» | .«已设自动续费» | .«服务到期» => .yes
      | .«绑定云账号余额足» | .«可用余额足够» => if chargeable cloud due then .yes else .no
      | .«独立活动另有约定» => .no
      | _ => .unknown
    paragraph_1512.scope .user .permission .«各账号独立活动» s = .yes ∧
    paragraph_65339.scope .user .duty .«确保付款云账号余额足» s = .yes ∧
    paragraph_65426.scope .user .duty .«到期前三十日内确保支付宝余额足» s = .yes ∧
    (paragraph_65426.scope .provider .effect .«自动扣绑定云账号余额作新期费用» s = .yes ↔
      due ≤ cloud) ∧
    (paragraph_5020.scope .provider .effect .«自动扣下一续费周期费用» s = .no ∧ due ≤ alipay ↔
      cloud < due ∧ due ≤ alipay) ∧
    chargeable 20 30 = false ∧ chargeable 30 30 = true := by
  by_cases h : due ≤ cloud
  · have hc : chargeable cloud due = true := decide_eq_true h
    simp only [hc, ↓reduceIte]
    exact ⟨rfl, rfl, rfl, ⟨fun _ => h, fun _ => rfl⟩,
      ⟨fun ⟨hf, _⟩ => by contradiction, fun ⟨lt, _⟩ => by omega⟩, rfl, rfl⟩
  · have hc : chargeable cloud due = false := decide_eq_false h
    simp only [hc, Bool.false_eq_true, ↓reduceIte]
    exact ⟨rfl, rfl, rfl, ⟨fun hf => by contradiction, fun h' => (h h').elim⟩,
      ⟨fun ⟨_, n⟩ => ⟨by omega, n⟩, fun ⟨_, n⟩ => ⟨rfl, n⟩⟩, rfl, rfl⟩

end Lean4Terms.Analysis.Alibaba.CloudOrders
