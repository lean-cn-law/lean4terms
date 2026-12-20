import Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioRefund
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d
  (paragraph_3472 paragraph_3677 paragraph_3381 paragraph_4012 paragraph_4061
   paragraph_1352 paragraph_3899 paragraph_3968 paragraph_4838 paragraph_4372)
open Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126
  (paragraph_9534 paragraph_3099 paragraph_7887 paragraph_11597 paragraph_11851
   paragraph_9886)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Restrict the question to an annual order with future months. The user
    asks only for those months. Keep the requested interval distinct from
    the subscription period. No statutory or channel exception in this test. -/
def review (r : Reading) (past future : Truth) : Truth :=
  let s : Evidence := fun
    | .«年付» | .«有未开始月份» => .yes
    | .«本单期耗用本单套餐积分» => either past future
    | .«所请范围内套餐积分已用» => future
    | .«本单权益已发已用» | .«所请范围内权益已发已用» | .«加油包» |
      .«不符条件历史周期» | .«法律不支持退款» | .«渠道不支持退款» => .no
    | _ => .unknown
  both (paragraph_3472.scope .user .permission .«就未开始月份申请退款» s)
    (invert (paragraph_3677.scope .parties .effect .«本项退款不适用» s r))

theorem annual (used : Truth) :
    review .wholeSubscription used .no = invert used ∧
    review .futureMonths used .no = .yes ∧
    review .wholeSubscription .no .no = .yes ∧
    review .wholeSubscription .yes .no = .no ∧
    review .futureMonths .yes .unknown = .unknown ∧
    paragraph_9534.scope .parties .effect .«剩余不退款» (observe [.«提出取消»] []) = .yes := by
  cases used <;> decide +kernel

theorem request (points other : Bool) :
    let s : Evidence := fun
      | .«订阅成功起七日内» | .«申请退款» => .yes
      | .«本单期耗用本单套餐积分» => if points then .yes else .no
      | .«本单其他权益已用» => if other then .yes else .no
      | .«苹果订阅» => .no
      | _ => .unknown
    paragraph_3472.scope .user .permission .«申请七日退款» s =
      (if points || other then .no else .yes) ∧
    paragraph_3381.scope .parties .effect .«订阅原则不退» s = .unknown ∧
    paragraph_4012.scope .user .permission .«经指定邮箱提交退款申请» s = .yes ∧
    paragraph_4061.scope .provider .duty .«合理期内按订单状态积分渠道风险法律审核» s = .yes ∧
    paragraph_4061.scope .provider .duty .«按月份及权益发放使用定额扣实际不可退支付手续费原路退» s = .unknown ∧
    paragraph_3099.scope .parties .effect .«付款不可退» s = .unknown := by
  cases points <;> cases other <;> decide +kernel

theorem channel :
    let app := observe [.«第三方渠道订阅», .«申请退款», .«苹果订阅», .«经销商订阅»,
      .«拟取消订阅»] [.«安卓订阅»]
    let direct := observe [.«审核同意退款»] [.«苹果订阅»]
    paragraph_1352.scope .parties .priority .«第三方支付账单退款流程规则优先» app = .yes ∧
    paragraph_3899.scope .user .duty .«经苹果渠道申请» app = .yes ∧
    paragraph_3968.scope .user .duty .«联系安卓客服按指引提交» app = .no ∧
    paragraph_4061.scope .parties .priority .«苹果规则和审核结果优先» app = .yes ∧
    paragraph_4061.scope .provider .duty .«按月份及权益发放使用定额扣实际不可退支付手续费原路退» app = .no ∧
    paragraph_4061.scope .provider .duty .«按月份及权益发放使用定额扣实际不可退支付手续费原路退» direct = .yes ∧
    paragraph_3099.scope .parties .priority .«经销商支付账单退款规则取代本条款» app = .yes ∧
    paragraph_7887.scope .user .duty .«依经销商条款经经销商取消» app = .yes := by decide +kernel

theorem topUp :
    let s := observe [.«加购成功», .«加油包», .«法律要求退款», .«试用中退免费»] []
    paragraph_4838.scope .parties .effect .«不支持退订退款中途取消» s = .yes ∧
    paragraph_3677.scope .parties .effect .«本项退款不适用» s .futureMonths = .yes ∧
    paragraph_11597.scope .parties .effect .«不支持退订退款中途取消» s = .no ∧
    paragraph_11851.scope .user .ban .«加购兑现金转让或换外部等值凭证» s = .yes ∧
    paragraph_4372.scope .parties .effect .«订阅立即终止未用权限没收» s = .yes ∧
    paragraph_9886.scope .parties .effect .«订阅立即终止未用权限没收» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioRefund
