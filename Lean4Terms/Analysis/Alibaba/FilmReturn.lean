import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaReturns.Effective20260113H81c6d8ab.Agreement
import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.ReturnsReference.Effective20200527He76cfcfc.Agreement
import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637.Agreement
import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaFees.Observed20261220Hc2799598.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaFees.Observed20261220H32247cb3.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaReturns.Effective20251226H5098545d.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b.Agreement

namespace Lean4Terms.Analysis.Alibaba.FilmReturn
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaReturns.Effective20260113H81c6d8ab
  (paragraph_452 paragraph_1154 paragraph_1356 paragraph_1463 paragraph_587
   paragraph_2483 paragraph_2804 paragraph_2298 paragraph_2395 paragraph_1763
   paragraph_2673)
open Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.ReturnsReference.Effective20200527He76cfcfc
  (paragraph_3359 paragraph_4228)
open Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637
  (paragraph_3450 paragraph_3684 paragraph_4954)
open Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaFees.Observed20261220Hc2799598
  (paragraph_1094)
open Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaFees.Observed20261220H32247cb3
  (paragraph_1089)
open Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af
  (paragraph_1983)
open Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaReturns.Effective20251226H5098545d
  (paragraph_1079 paragraph_1218 paragraph_1303 paragraph_2314 paragraph_2645
   paragraph_2129 paragraph_2226 paragraph_1601 paragraph_2514)
open Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b
  (paragraph_1196)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem counters :
    let s := observe [.«需开发票», .«消费时», .«确认订单», .«完成付款», .«在线购票», .«在线选座购票»,
                       .«影院系统差异»] [.«另有约定»]
    paragraph_452.scope .parties .effect .«定义同主协议» s = .yes ∧
    paragraph_3359.scope .user .effect .«接受全部内容并与合作影院成立购买合同» s = .yes ∧
    paragraph_3359.scope .user .duty .«向实际观影影院索要发票» s = .yes ∧
    paragraph_3450.scope .user .effect .«接受全部内容并与影院或主办方成立购买合同» s = .yes ∧
    paragraph_3684.scope .user .permission .«向相应服务方索取发票及凭证» s = .yes ∧
    paragraph_4228.scope .provider .duty .«披露总票价和包含的服务费等具体构成» s = .yes ∧
    paragraph_4954.scope .provider .possibility .«披露原价所含服务费» s = .yes ∧
    paragraph_1094.scope .provider .duty .«结算页打包展示服务费总额» s = .yes ∧
    paragraph_1089.scope .provider .duty .«结算页打包展示服务费总额» s = .yes ∧
    paragraph_1983.scope .provider .possibility .«纸质影票与线上明细不同» s = .yes := by decide +kernel

theorem quota :
    let s := observe [.«同一大麦账号», .«同一淘票票账号», .«任一身份关联信息相似»,
      .«快速退次数已超», .«计算会员进度», .«已绑定大麦淘票票», .«已授权交易信息»] []
    paragraph_1079.scope .user .effect .«每自然月快速自助退改各两次» s = .yes ∧
    paragraph_1154.scope .user .effect .«跨所有渠道每自然月快速自助退改各两次» s = .yes ∧
    paragraph_1218.scope .user .effect .«跨渠道按同一用户合计月次数» s = .yes ∧
    paragraph_1356.scope .user .effect .«跨渠道按同一用户合计月次数» s = .yes ∧
    paragraph_1303.scope .user .effect .«视为同一用户» s = .yes ∧
    paragraph_1463.scope .user .effect .«视为同一用户» s = .yes ∧
    paragraph_1196.scope .provider .permission .«共享交易信息» s = .yes ∧
    paragraph_1196.scope .user .effect .«跨渠道按同一用户合计月次数» s = .unknown ∧
    paragraph_1079.scope .user .permission .«请求客服协助沟通» s = .yes ∧
    paragraph_1154.scope .user .permission .«请求客服协助沟通» s = .yes := by decide +kernel

theorem channel :
    let s := observe [.«大麦微信小程序», .«淘票票微信小程序», .«需改签», .«符合影院政策»,
      .«符合本协议条件», .«涉及影院规则», .«超过渠道次数»] [.«已经改签»]
    paragraph_2314.scope .provider .effect .«不支持改签» s = .yes ∧
    paragraph_587.scope .provider .effect .«暂不支持线上改签» s = .yes ∧
    paragraph_587.scope .user .advice .«咨询客服处理改签» s = .yes ∧
    paragraph_2483.scope .user .permission .«每人每单快速自助改签一次» s = .no ∧
    paragraph_1154.scope .user .permission .«请求客服协助沟通» s = .yes ∧
    paragraph_2645.scope .provider .effort .«协助与影院沟通» s = .yes ∧
    paragraph_2804.scope .provider .effort .«协助与影院沟通» s = .yes := by decide +kernel

def exclusion (lt : Truth) :=
  let s := fun (f : Fact) => if f == .«实付低于退票服务费» then lt else Truth.unknown
  (paragraph_2129.scope .provider .effect .«不支持退票» s,
   paragraph_2298.scope .provider .effect .«不支持退票» s)

def shortfall (paid fee : Nat) := exclusion (if paid < fee then .yes else .no)

theorem zeroCredit (paid fee : Nat) :
    (shortfall paid fee = (.no, .no) ∧ paid - fee = 0 ↔ paid = fee) ∧
    (shortfall paid fee = (.yes, .yes) ↔ paid < fee) ∧
    exclusion .unknown = (.unknown, .unknown) := by
  have h : ∀ x, exclusion x = (x, x) := by intro x; cases x <;> decide +kernel
  simp only [shortfall, h]
  split <;> simp <;> omega

theorem items :
    let cancel := observe [.«退票成功», .«退票», .«退改后», .«原单同时开卡», .«原单购买小食等»,
      .«原用影城卡特权», .«原用电影券代金券兑换券»] [.«实付低于退票服务费»]
    let change := observe [.«改签», .«原单购买小食等», .«原单附赠商品»] [.«影院系统退商品»]
    paragraph_2129.scope .provider .duty .«成功后七工作日内原路退实付减费至支付宝» cancel = .yes ∧
    paragraph_2298.scope .provider .duty .«成功后七工作日内原路退实付减费至支付宝» cancel = .yes ∧
    paragraph_2395.scope .provider .effect .«同单新开影城卡不可退» cancel = .yes ∧
    paragraph_2226.scope .provider .duty .«实付商品款随票款退支付宝» cancel = .yes ∧
    paragraph_1601.scope .user .effect .«仍计一次购票优惠» cancel = .yes ∧
    paragraph_1763.scope .provider .effect .«自动退回电影券代金券兑换券» cancel = .yes ∧
    paragraph_2673.scope .provider .effect .«赠品收回不再赠送» change = .yes ∧
    paragraph_2514.scope .provider .effect .«保留商品不支持更换» change = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.FilmReturn
