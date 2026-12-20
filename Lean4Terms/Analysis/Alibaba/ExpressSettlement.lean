import Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressSettlement
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8
  (paragraph_31771 paragraph_32982 paragraph_17263 paragraph_25105 paragraph_22557
   paragraph_22630 paragraph_56652 paragraph_23793 paragraph_26674 paragraph_59666
   paragraph_59867 paragraph_55114)
open Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f
  (paragraph_10445 paragraph_6976 paragraph_7269 paragraph_16787 paragraph_17160
   paragraph_8556)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3
  (paragraph_25890 paragraph_27809 paragraph_28527 paragraph_48756)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3
  (paragraph_38261 paragraph_48728 paragraph_49583 paragraph_50126 paragraph_50259)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem paid :
    let s := observe [.«买方», .«支付宝或平台账户收到全款», .«使用支付宝服务»,
      .«会员提前终止», .«会员注册终止», .«仍有有效在线交易», .«买卖争议», .«未提供所需交易资料»]
      [.«按双方同意本约及支付协议», .«使用补充服务», .«该会员引起交易风险»]
    paragraph_31771.scope .user .effect .«付款义务完全履行» s = .yes ∧
    paragraph_32982.scope .external .ban .«处置交易资金» s = .yes ∧
    paragraph_10445.scope .provider .ban .«处置交易资金» s = .no ∧
    paragraph_17263.scope .user .effect .«无交易服务使用资格» s = .yes ∧
    paragraph_17263.scope .provider .power .«酌定全部部分退买方或放款卖方» s = .yes ∧
    paragraph_25105.scope .provider .noDuty .«决定争议» s = .yes ∧
    paragraph_25890.scope .provider .power .«从会员账户扣相关成本费用» s = .no ∧
    paragraph_38261.scope .provider .power .«无责暂停或终止账户» s = .yes := by decide +kernel

theorem plan :
    let a := observe [.«卖方订购计划»] [.«购买落入保障范围»]
    let b := observe [.«卖方订购计划», .«购买落入保障范围», .«计划内交易»,
      .«召回», .«厂商或机关召回», .«机关指明健康安全风险»] []
    paragraph_6976.scope .parties .effect .«交易适用买方保护» a = .no ∧
    paragraph_6976.scope .parties .effect .«交易适用买方保护» b = .yes ∧
    paragraph_22557.scope .parties .effect .«支付宝服务协议3点4不适用» b = .yes ∧
    paragraph_22630.scope .parties .effect .«补充服务协议3点4不适用» b = .yes ∧
    paragraph_7269.scope .provider .permission .«与卖方不另通知买方增加担保» b = .yes ∧
    paragraph_27809.scope .user .duty .«及时移除全部上架» b = .yes ∧
    paragraph_28527.scope .user .liability .«自身平台及关联方全部相关成本含退销退款仓储维修清算配送» b =
      .yes := by decide +kernel

/-- Elapsed calendar days after separate receipts. Assume both filings
    are observed. No exception from mandatory law in this experiment. -/
def late (buyer seller : Nat) : Evidence := fun
  | .«买卖争议» => .yes
  | .«买方二十日未申请» => if buyer ≤ 20 then .no else .yes
  | .«卖方二十日未申请» => if seller ≤ 20 then .no else .yes
  | _ => .unknown

def status (buyer seller : Nat) :=
  (paragraph_16787.scope .parties .effect .«视为同意平台决定终局且有约束»
      (late buyer seller) .onePartyLate,
   paragraph_56652.scope .parties .effect .«视为同意平台决定终局且有约束»
      (late buyer seller) .bothPartiesLate)

theorem filing (buyer seller : Nat) :
    (status buyer seller = (.yes, .no) ↔
      buyer ≤ 20 ∧ 20 < seller ∨ seller ≤ 20 ∧ 20 < buyer) ∧
    status 20 20 = (.no, .no) ∧ status 20 21 = (.yes, .no) ∧
    status 21 20 = (.yes, .no) ∧ status 21 21 = (.yes, .yes) := by
  refine ⟨?_, by decide +kernel⟩
  unfold status late
  by_cases b : buyer ≤ 20 <;> by_cases s : seller ≤ 20 <;>
    simp only [b, s, ite_true, ite_false, true_and, false_and, false_or, or_false]
  · exact iff_of_false (by decide +kernel) (by omega)
  · exact iff_of_true (by decide +kernel) (by omega)
  · exact iff_of_true (by decide +kernel) (by omega)
  · exact iff_of_false (by decide +kernel) (fun h => h)

theorem forums :
    let s := observe [.«买卖争议», .«不服平台决定», .«已受理买卖争议», .«在线交易争议»,
      .«仲裁前», .«事由发生超过一年»] [.«法律禁止», .«适用法另有规定», .«与平台争议»]
    let other := observe [.«与平台争议», .«协商未解», .«贷款争议»] [.«适用法另有规定»]
    paragraph_23793.scope .provider .power .«酌定接受驳回支持文件» s = .yes ∧
    paragraph_26674.scope .parties .priority .«平台记录优先且终局» s = .yes ∧
    paragraph_56652.scope .user .duty .«收决定后二十日内提请HKIAC并通知平台» s = .yes ∧
    paragraph_17160.scope .parties .duty .«提交HKIAC终局仲裁» s = .no ∧
    paragraph_17160.scope .parties .duty .«提交HKIAC终局仲裁» other = .yes ∧
    paragraph_8556.scope .provider .noDuty .«解决或协助解决» other = .yes ∧
    paragraph_59666.scope .user .ban .«按本协议向平台或关联方提主张» s = .yes ∧
    paragraph_59867.scope .parties .permission .«向有管辖权法院寻求禁令或其他衡平救济» s = .yes := by
  decide +kernel

theorem addresses :
    let s := observe [.«向平台法律通知», .«用户启动非正式程序», .«平台能证明向该用户发出实体或电子沟通»,
      .«最新资料电邮发出满二十四小时», .«获知邮箱无效», .«免费公开区域公告»]
      [.«邮寄后第五天», .«CIS收件», .«俄罗斯控股收件», .«另有明文», .«依指定方式平台收到»]
    paragraph_48728.scope .user .duty .«书面面交快递或挂号寄香港指定法务地址» s = .yes ∧
    paragraph_49583.scope .parties .effect .«对平台通知生效» s = .no ∧
    paragraph_50126.scope .user .effect .«视为收到通知» s = .yes ∧
    paragraph_50259.scope .user .effect .«视为收到通知» s = .yes ∧
    paragraph_55114.scope .user .duty .«面交快递或挂号寄香港26楼法务» s = .yes ∧
    paragraph_55114.scope .user .effect .«视为收到通知» s = .no ∧
    paragraph_48756.scope .user .duty .«向指定客服邮箱或网站更新指定渠道提交书面争议通知» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.ExpressSettlement
