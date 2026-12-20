import Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressIdentity
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3
  (paragraph_3785 paragraph_16468 paragraph_29428 paragraph_65429 paragraph_30726
   paragraph_29019 paragraph_28236 paragraph_32633)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3
  (paragraph_1947 paragraph_1650 paragraph_3467 paragraph_3639 paragraph_3945)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce
  (paragraph_1862 paragraph_44826 paragraph_917)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8
  (paragraph_10549 paragraph_25105)
open Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d
  (paragraph_563 paragraph_14157 paragraph_14895)
open Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f
  (paragraph_3653 paragraph_16648)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem counterparts :
    let s := observe [.«来自美国», .«来自大陆境外», .«买方», .«注册买家», .«美国居民»]
      [.«俄等指定地区用户», .«卖方»]
    let visiting := observe [.«来自美国», .«访客»] [.«注册买家», .«俄等指定地区用户»]
    paragraph_3785.scope .parties .effect .«速卖通One签约» s .expressUSLiteral = .unknown ∧
    paragraph_3785.scope .parties .effect .«速卖通One签约» s .expressUSContext = .yes ∧
    paragraph_1947.scope .parties .effect .«速卖通One签约» visiting = .yes ∧
    paragraph_1862.scope .parties .effect .«速卖通One签约» visiting = .no ∧
    paragraph_44826.scope .parties .effect .«速卖通One为控制者» s = .yes ∧
    paragraph_10549.scope .parties .effect .«阿里新加坡电商签约» s = .yes := by decide +kernel

theorem mainland :
    let s := observe [.«来自中国大陆», .«杭州阿里巴巴广告签约»]
      [.«俄等指定地区用户», .«推广服务», .«适用法另有规定»]
    let ads := observe [.«来自中国大陆», .«推广服务»] [.«俄等指定地区用户»]
    paragraph_563.scope .parties .effect .«杭州阿里巴巴广告签约» s = .yes ∧
    paragraph_1650.scope .parties .effect .«阿里新加坡电商签约» ads = .yes ∧
    paragraph_14157.scope .parties .effect .«中国法及杭州互联网法院专属管辖» s .sameNumber = .unknown ∧
    paragraph_14157.scope .parties .effect .«中国法及杭州互联网法院专属管辖» s .crossReference = .yes ∧
    paragraph_14895.scope .parties .priority .«英文本优先» s = .unknown ∧
    paragraph_3653.scope .parties .effect .«新加坡电商与中国技术共同签约» s = .yes ∧
    paragraph_16648.scope .parties .effect .«香港法排除冲突规则» s = .yes := by decide +kernel

theorem entry :
    let s := observe [.«使用服务», .«完成注册», .«注册会员», .«按6条2款处分»] [.«已激活账户»]
    let reservedRights := observe [.«按6条2款处分», .«依法享有消费者权利», .«争议条款与强行法冲突»] []
    paragraph_3467.scope .user .effect .«表示接受下列条件» s = .yes ∧
    paragraph_3639.scope .user .effect .«同意会员使用上架隐私各条款» s = .yes ∧
    paragraph_3945.scope .parties .effect .«免费会员协议尚不生效» s = .yes ∧
    paragraph_16468.scope .user .duty .«保证仅为商业目的访问使用» s = .yes ∧
    paragraph_917.scope .parties .effect .«平台连接商业卖家与消费者买家» s = .yes ∧
    paragraph_29428.scope .provider .ban .«妨碍限制行使法定消费者权利» s = .unknown ∧
    paragraph_29428.scope .provider .ban .«妨碍限制行使法定消费者权利» reservedRights = .yes ∧
    paragraph_65429.scope .parties .effect .«冲突条文最小修改其余继续有效» reservedRights = .yes := by
  decide +kernel

/-- Explicit bridge from the return rule to the contractual breach predicate.
    Test the known trigger only. Independent grounds stay unknown. -/
def sanctions (s : Evidence) :=
  let feed : Evidence := fun
    | .«会员违约» => paragraph_30726.scope .user .effect .«视为会员违约» s
    | k => s k
  (paragraph_29019.scope .provider .power .«取消或关闭会员订单» feed,
   paragraph_29019.scope .provider .duty .«取消或关闭会员订单» feed,
   paragraph_25105.scope .provider .noDuty .«拒绝或取消在线交易» s)

theorem suspectedReturn :
    let s := observe [.«在线交易», .«合理怀疑退款退货欺诈滥用»] []
    let t := observe [.«收到关联协议违约通知»] [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»]
    sanctions s = (.yes, .unknown, .yes) ∧
    sanctions (observe [.«在线交易»] []) = (.unknown, .unknown, .yes) ∧
    paragraph_28236.scope .provider .power .«暂停或终止本账户及平台裁定相关账户»
      (observe [.«有合理理由认为会员违约»] []) = .yes ∧
    paragraph_32633.scope .provider .power .«合理裁量无责限制暂停或终止网站服务» t = .no ∧
    paragraph_32633.scope .provider .noDuty .«调查或要求会员确认» t = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.ExpressIdentity
