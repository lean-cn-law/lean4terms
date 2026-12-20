import Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af.Agreement
import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.HelpAgreement.Effective20240326H4a34e1bc.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.US.Website.Effective20201118H43cfa8e0.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226.Agreement

namespace Lean4Terms.Analysis.Alibaba.TicketRoutes
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e
  (paragraph_549 paragraph_1583 paragraph_194 paragraph_2129 paragraph_2010
   paragraph_1682 paragraph_1841 paragraph_1790 paragraph_1959 paragraph_3534
   paragraph_3765 paragraph_3417 paragraph_3593)
open Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af
  (paragraph_7266 paragraph_884 paragraph_7136 paragraph_582 paragraph_8787
   paragraph_2279)
open Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637
  (paragraph_3450 paragraph_5221 paragraph_3684 paragraph_5647)
open Lean4Terms.Corporations.Alibaba.Damai.CN.HelpAgreement.Effective20240326H4a34e1bc
  (paragraph_5611 paragraph_6111)
open Lean4Terms.Corporations.Alibaba.Damai.US.Website.Effective20201118H43cfa8e0
  (paragraph_17751 paragraph_2633 paragraph_19933)
open Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226
  (paragraph_1268 paragraph_15147)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem seller :
    let paid := observe [.«演出票销售», .«演出票开票需求», .«票品», .«成功提交订单», .«确认订单», .«完成付款»] []
    let held := observe [.«成功提交订单», .«确认订单»] [.«完成付款»]
    paragraph_549.scope .parties .effect .«订单成立» held = .yes ∧
    paragraph_549.scope .parties .effect .«订单生效» held = .no ∧
    paragraph_7266.scope .user .effect .«接受订单内容并与服务方订立购买合同» held = .no ∧
    paragraph_7266.scope .user .effect .«接受订单内容并与服务方订立购买合同» paid = .yes ∧
    paragraph_3450.scope .user .effect .«接受全部内容并与影院或主办方成立购买合同» paid = .yes ∧
    paragraph_5221.scope .external .duty .«大麦和主办方负责发布销售售后» paid = .yes ∧
    paragraph_3684.scope .user .permission .«按大麦或主办方规则开票» paid = .yes ∧
    paragraph_1583.scope .external .duty .«主办方提供发票» paid = .yes := by decide +kernel

theorem assistance :
    let s := observe [.«实际消费发生问题», .«接到消费问题通知», .«价格争议», .«演出票交易服务争议»,
                       .«与主办方出现争议»] []
    paragraph_884.scope .provider .permission .«提供必要信息协商协助» s = .yes ∧
    paragraph_7136.scope .provider .duty .«依法提供必要信息和协助» s = .yes ∧
    paragraph_5647.scope .provider .permission .«提供必要信息协助解决争议» s = .yes ∧
    paragraph_5647.scope .provider .duty .«提供必要信息协助解决争议» s = .unknown ∧
    paragraph_5221.scope .external .liability .«大麦和主办方负责演出票争议» s = .yes ∧
    paragraph_5611.scope .provider .effort .«协调保障利益» s = .yes ∧
    paragraph_17751.scope .provider .effect .«无权处理争议» s = .yes := by decide +kernel

theorem entry :
    let s := observe [.«已发变更通知», .«协商不成»] [.«首次确认新版»]
    paragraph_194.scope .parties .effect .«确认接受更新同主协议» s = .yes ∧
    paragraph_1268.scope .parties .effect .«确认接受更新同主协议» s = .yes ∧
    paragraph_582.scope .parties .effect .«自首次确认同意日起生效» s = .no ∧
    paragraph_2633.scope .parties .effect .«通知后七日生效» s = .yes ∧
    paragraph_8787.scope .parties .permission .«向北京互联网法院起诉» s = .yes ∧
    paragraph_6111.scope .parties .permission .«向北京东城区人民法院起诉» s = .yes ∧
    paragraph_19933.scope .parties .permission .«向北京东城区人民法院起诉» s = .yes := by decide +kernel

theorem freight :
    let force := observe [.«不可抗力取消项目», .«项目取消», .«取消订单», .«收到主办方退票款»,
      .«标不支持退»] [.«用户原因», .«主办方原因取消项目», .«收到主办方退快递费»]
    let host := observe [.«主办方原因取消项目», .«取消订单», .«收到主办方退票款»] []
    let late := observe [.«主办方确认延期», .«主办方原因延期», .«通知期限届满»]
      [.«限期内办理退票», .«不可抗力延期»]
    paragraph_2279.scope .provider .priority .«演出电影演旅等退换改» force = .unknown ∧
    paragraph_2129.scope .provider .effect .«不支持退票» force = .no ∧
    paragraph_2010.scope .provider .duty .«依主办方通知方案办理退换» force = .yes ∧
    paragraph_1682.scope .provider .duty .«退实付票款不含快递» force = .yes ∧
    paragraph_1841.scope .provider .duty .«全退含快递» force = .no ∧
    paragraph_1841.scope .provider .duty .«全退含快递» host = .unknown ∧
    paragraph_1790.scope .user .effect .«视为同意自动换延期票» late = .no ∧
    paragraph_1959.scope .user .effect .«视为同意自动换延期票» late = .yes := by decide +kernel

theorem transfer :
    let s := observe [.«发起转赠», .«受赠人票夹确认», .«转赠完成», .«主办方主动取消», .«需退票»,
      .«支持转赠电子票», .«电子票», .«其他大麦注册用户», .«同票同持有人发起过»] [.«已兑纸票»]
    paragraph_3534.scope .parties .effect .«转赠完成» s = .yes ∧
    paragraph_3765.scope .user .effect .«同票同持有人只可发起一次» s = .yes ∧
    paragraph_3417.scope .user .permission .«票夹转赠» s = .no ∧
    paragraph_3593.scope .provider .effect .«受赠票自动作废» s = .yes ∧
    paragraph_3593.scope .user .duty .«沿原路径逐级转回原始订票人» s .returnAlways = .yes ∧
    paragraph_3593.scope .user .duty .«沿原路径逐级转回原始订票人» s .hostVoids = .no ∧
    paragraph_3593.scope .provider .duty .«退款退至原始订票人账户» s = .yes ∧
    paragraph_15147.scope .user .duty .«沿原路径转回原始订票人» s = .yes ∧
    paragraph_15147.scope .provider .effect .«受赠票自动作废» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.Alibaba.TicketRoutes
