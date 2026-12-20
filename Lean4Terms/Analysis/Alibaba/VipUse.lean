import Lean4Terms.Corporations.Alibaba.Tmall.CN.UniversalCoupons.Observed20261220H484620df.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb.Agreement
import Lean4Terms.Corporations.Alibaba.Tmall.CN.Marketing.Observed20261220H02679041.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipUpgrade.Observed20261220Hc766ac70.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipUse
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Tmall.CN.UniversalCoupons.Observed20261220H484620df
  (paragraph_157 paragraph_359 paragraph_952 paragraph_530)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e
  (paragraph_2528 paragraph_2654 paragraph_2705 paragraph_2821 paragraph_3387
   paragraph_1488 paragraph_2213 paragraph_2343 paragraph_7419 paragraph_7763
   paragraph_7902 paragraph_8082 paragraph_699 paragraph_4416 paragraph_4355
   paragraph_6896 paragraph_1076)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb
  (paragraph_583 paragraph_726 paragraph_846 paragraph_1070)
open Lean4Terms.Corporations.Alibaba.Tmall.CN.Marketing.Observed20261220H02679041
  (paragraph_681 paragraph_403 paragraph_247)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519
  (paragraph_3947 paragraph_4201 paragraph_3002 paragraph_3114)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703
  (paragraph_2518 paragraph_2637)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipUpgrade.Observed20261220Hc766ac70
  (paragraph_626 paragraph_95 paragraph_780 paragraph_340)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem packet :
    let s := observe [.«获通用红包», .«与通用红包通用规则不一致», .«与活动特殊规则不一致»,
      .«有红包套餐», .«服务有效期内», .«达到门槛», .«红包退回», .«适用展期», .«展期内退回»,
      .«红包在原期限后一天内退回»] []
    paragraph_157.scope .user .permission .«无门槛购物抵扣红包面额» s = .yes ∧
    paragraph_359.scope .user .permission .«拆分红包多次使用» s = .yes ∧
    paragraph_2528.scope .user .permission .«两应用实物购物满二元零一分用红包» s = .yes ∧
    paragraph_2654.scope .provider .effect .«每日零点自动发至卡券包» s = .yes ∧
    paragraph_2705.scope .user .ban .«提现转赠拆分红包» s = .yes ∧
    paragraph_2821.scope .provider .priority .«本规则优先» s = .yes ∧
    paragraph_952.scope .provider .priority .«活动特殊规则优先» s = .yes ∧
    paragraph_530.scope .user .permission .«在展期内使用» s = .yes ∧
    paragraph_3387.scope .provider .effect .«原期限后一天内有效» s = .yes := by decide +kernel

/-- A positive shared discount cap is assumed. Compare entries in the month
    originally debited, not cash or transferable points. -/
def posted := observe [.«交易成功后发起退款», .«上月折扣交易成功», .«本月发起并完成退款»,
  .«购物月卡有效期内», .«部分共享月限额商品商家», .«服务有效期内»] [.«交易成功前已退款成功»]

theorem expired :
    paragraph_583.scope .user .permission .«享受折上九五折» posted = .yes ∧
    paragraph_1488.scope .provider .effect .«共用每月五百元上限» posted = .yes ∧
    paragraph_2213.scope .provider .effect .«不回补优惠额度» posted = .yes ∧
    paragraph_2343.scope .provider .effect .«回补扣减当月额度» posted = .yes ∧
    paragraph_2343.scope .provider .effect .«原月额度已过期不能再用» posted = .yes := by decide +kernel

theorem observable (used : Nat) :
    let entitled := paragraph_583.scope .user .permission .«享受折上九五折» posted
    let noCredit := paragraph_2213.scope .provider .effect .«不回补优惠额度» posted
    let credit := paragraph_2343.scope .provider .effect .«回补扣减当月额度» posted
    let lost := paragraph_2343.scope .provider .effect .«原月额度已过期不能再用» posted
    let a := if entitled = .yes ∧ noCredit = .yes then 0 else used
    let b := if entitled = .yes ∧ credit = .yes then used else 0
    (a ≠ b ↔ 0 < used) ∧ a = (if lost = .yes then 0 else b) := by
  change (0 ≠ used ↔ 0 < used) ∧ (0 : Nat) = 0
  omega

theorem identification :
    let s := observe [.«任一身份相关字段相同», .«任一身份行为字段相同», .«同一用户»,
      .«参加营销或经工具获取使用权益», .«注册持有使用或控制多个淘宝账号»]
      [.«合理判定现有或曾有不当行为», .«因用户不当行为采取处理措施», .«获取使用权益违规»,
       .«合理怀疑任一所列失信情形», .«有合理理由怀疑不当使用»]
    let t := observe [.«参加营销或经工具获取使用权益», .«合理怀疑有失信行为»,
      .«合理怀疑任一所列失信情形»]
      [.«获利或非法获利», .«转让或转移权益», .«非本人使用», .«合理怀疑不当使用优惠工具权益»]
    paragraph_726.scope .provider .effect .«认定同一用户» s = .yes ∧
    paragraph_7419.scope .provider .effect .«认定同一用户» s = .yes ∧
    paragraph_681.scope .user .effect .«列入失信情形» s = .yes ∧
    paragraph_3947.scope .provider .effect .«取消资格并回收已发权益» s = .no ∧
    paragraph_846.scope .provider .power .«终止权益资格» s = .no ∧
    paragraph_7763.scope .provider .power .«终止或中止服务» s = .no ∧
    paragraph_7902.scope .provider .effect .«不予退还已付会员费» s = .no ∧
    paragraph_4201.scope .provider .possibility .«终止或中止已开通服务» t = .yes ∧
    paragraph_403.scope .provider .possibility .«限制部分或全部优惠权益获取及使用» t = .yes ∧
    paragraph_247.scope .provider .effect .«取消优惠权益资格» t = .no := by decide +kernel

theorem partner :
    let s := observe [.«该权益须激活或绑定», .«未操作导致无法使用», .«购买会员获第三方服务»,
      .«用于联名资格判断提醒或发放», .«不愿三方取得资料», .«购物月卡用户», .«适用所列酒店权益»]
      [.«收到三方停传通知», .«三方协议具体授权»]
    paragraph_2518.scope .provider .noDuty .«退费或服务补偿» s = .yes ∧
    paragraph_2637.scope .provider .disclaimer .«三方服务稳定持续有效保证» s = .yes ∧
    paragraph_8082.scope .provider .disclaimer .«第三方会员服务» s = .yes ∧
    paragraph_1070.scope .user .effect .«首次开卡后三百六十五天内仅一次申领机会» s = .yes ∧
    paragraph_3002.scope .provider .duty .«向页面所列伙伴提供开通状态和时间» s = .yes ∧
    paragraph_3114.scope .provider .duty .«向第三方提供有限相关信息» s = .no ∧
    paragraph_3114.scope .provider .duty .«停止向第三方传递信息» s = .no := by decide +kernel

theorem upgrade :
    let s := observe [.«开通购物月卡», .«购物月卡有效期内», .«服务有效期内»]
      [.«购物月卡体验卡», .«已用升级机会»]
    let t := observe [.«已升级», .«从购物月卡升级到年卡», .«月卡升年卡», .«属于年卡»] []
    paragraph_699.scope .user .permission .«依页面补差价升级» s = .yes ∧
    paragraph_626.scope .user .permission .«补差价升任一年卡一次» s = .yes ∧
    paragraph_95.scope .provider .effect .«新期限从原开通日起算» t = .yes ∧
    paragraph_780.scope .provider .effect .«原权益立即失效新权益升级日生效» t = .yes ∧
    paragraph_4416.scope .provider .effect .«每月至多十八元» s = .yes ∧
    paragraph_4355.scope .provider .effect .«每单至多二十五每月至多五十每卡程至多二百八十八元» t = .yes ∧
    paragraph_6896.scope .provider .effect .«从年卡全年及首月额度扣除月卡已用额度» t = .yes := by
  decide +kernel

def locks (paid close : Truth) :=
  let s : Evidence := fun
    | .«下期续费已付» => paid
    | .«距本期到期二十四小时内» => close
    | _ => .unknown
  let pair (c : Clause) :=
    (c.scope .provider .effect .«暂不支持升级及切换下期套餐» s .eitherLock,
     c.scope .provider .effect .«暂不支持升级及切换下期套餐» s .bothLocks)
  (pair paragraph_340, pair paragraph_1076)

theorem changeWindow (paid close : Truth) :
    let p := locks paid close
    p.1 = p.2 ∧ p.1 = (either paid close, both paid close) ∧
    (p.1.1 ≠ p.1.2 ↔ paid ≠ close) := by
  cases paid <;> cases close <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.VipUse
