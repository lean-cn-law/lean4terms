import Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCDriveExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842
  (paragraph_1646 paragraph_5597 paragraph_5316 paragraph_1728 paragraph_5505
   paragraph_5438)
open Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c
  (paragraph_3060 paragraph_2983 paragraph_2118 paragraph_2290 paragraph_2915
   paragraph_1659 paragraph_1809 paragraph_1949 paragraph_1292 paragraph_3547
   paragraph_3281)
open Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273
  (paragraph_6099 paragraph_1462 paragraph_5737 paragraph_5632)
open Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
  (paragraph_9985 paragraph_17072 paragraph_17194 paragraph_17483)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Hours remaining to expiry, for one authorized renewal and an instruction
    already entrusted before the choice. The debit, if made, is at hour 24.
    An interval starts before it may finish, so finish ≤ choice. -/
def ahead (hours : Nat) : Truth := if 24 ≤ hours then .yes else .no

def record (choice finish : Truth) : Evidence
  | .«已开通续费» | .«选择终止前已有扣款委托» | .«会员费扣款成功»
  | .«通过指定账户扣除下期费用» | .«委托自动扣款已扣费» => .yes
  | .«至少提前二十四小时选择取消» => choice
  | .«至少提前二十四小时完成取消» => finish
  | .«据指令在取消完成前扣费» => invert finish
  | _ => .unknown

def withCharge (choice finish : Truth) :=
  let s := record choice finish
  both (paragraph_1646.scope .provider .duty .«即时提供服务» s)
    (both (paragraph_3060.scope .provider .duty .«记入支付记录并同时延长会员期» s)
      (both (invert (paragraph_3060.scope .provider .effect .«按服务自动续订并扣款» s .cancelChosen))
        (both (paragraph_3060.scope .provider .effect .«按服务自动续订并扣款» s .cancelCompleted)
          (paragraph_2983.scope .provider .effect .«不退不补完成取消前所扣费用» s))))

theorem disputed (choice finish : Nat) :
    withCharge (ahead choice) (ahead finish) = .yes ↔ 24 ≤ choice ∧ finish < 24 := by
  unfold ahead
  split <;> split
  · exact iff_of_false (by decide +kernel) (by omega)
  · exact iff_of_true (by decide +kernel) (by omega)
  · exact iff_of_false (by decide +kernel) (by omega)
  · exact iff_of_false (by decide +kernel) (by omega)

theorem crossing :
    let s := observe [.«已选择取消», .«选择终止前已有扣款委托», .«已开通续费»] []
    let done := observe [.«已取消自动续费», .«委托自动扣款已扣费»] []
    withCharge (ahead 25) (ahead 23) = .yes ∧
    withCharge (ahead 24) (ahead 23) = .yes ∧
    withCharge (ahead 25) (ahead 24) = .no ∧
    withCharge (ahead 23) (ahead 22) = .no ∧
    withCharge .yes .unknown = .unknown ∧
    paragraph_2118.scope .provider .permission .«扣款尝试» s = .no ∧
    paragraph_2983.scope .provider .effect .«先前委托扣款指令仍有效» s = .yes ∧
    paragraph_2290.scope .provider .effect .«不退已支付费用» done = .yes ∧
    paragraph_2915.scope .user .effect .«取消不影响当期权益» done = .yes ∧
    paragraph_2915.scope .provider .duty .«会员到期后不再自动续费» done = .yes := by
  decide +kernel

/-- Draft mitigation. Flag only disputed charges supported by a verifiable
    choice receipt. It leaves the question of repayment for review. -/
def flag (choice finish saved : Truth) := both (withCharge choice finish) saved

theorem receiptTest (choice finish : Truth) :
    flag choice finish .yes = withCharge choice finish ∧
    flag choice finish .no = .no ∧ flag .yes .no .unknown = .unknown ∧
    flag .no .no .yes = .no ∧ flag .yes .yes .yes = .no := by
  cases choice <;> cases finish <;> decide +kernel

theorem twoBalances :
    let s := observe [.«已开通续费», .«已卸载浏览器», .«发出网盘通知», .«发出网盘会员通知»,
      .«普通一次性会员有效期与续费并存»] []
    let endOfPlan := observe [.«余额不足等致续费失败», .«续费服务终止»,
      .«仍有一次性会员余额», .«会员变更或终止»] []
    paragraph_1659.scope .provider .duty .«会员到期前五日以短信站内信系统通知等显著提醒» s = .yes ∧
    paragraph_1809.scope .user .possibility .«无法及时收到续费提示» s = .yes ∧
    paragraph_6099.scope .provider .effect .«发送日视为送达» s = .yes ∧
    paragraph_5597.scope .provider .effect .«发送日视为送达» s = .yes ∧
    paragraph_1949.scope .provider .duty .«优先自动续费并暂停普通会员时长» s = .yes ∧
    paragraph_1292.scope .provider .effect .«续费服务和相关会员终止» endOfPlan = .yes ∧
    paragraph_1949.scope .provider .duty .«继续消耗一次性会员» endOfPlan = .yes ∧
    paragraph_5316.scope .provider .noDuty .«确保收到特别提示或通知» endOfPlan = .yes := by
  decide +kernel

theorem pricing :
    let afterDebit := observe [.«续费时或之前调价», .«调价生效前开通», .«已公布会员调价»,
      .«到期续费», .«调价生效», .«扣费出问题», .«双方过错不等致损»]
      [.«扣款时或之前调价», .«无法区分各方过错»]
    paragraph_2118.scope .provider .duty .«按当时有效价格收下期费用» afterDebit = .yes ∧
    paragraph_3547.scope .provider .duty .«按当时有效价格收下期费用» afterDebit = .no ∧
    paragraph_1728.scope .user .effect .«原已开通服务不受调价影响» afterDebit = .yes ∧
    paragraph_1728.scope .user .duty .«按新生效收费标准支付» afterDebit = .yes ∧
    paragraph_3281.scope .provider .duty .«配合查明原因» afterDebit = .yes ∧
    paragraph_3281.scope .parties .liability .«按过错程度担责» afterDebit = .yes ∧
    paragraph_3281.scope .parties .liability .«均摊责任» afterDebit = .no := by
  decide +kernel

theorem severalChanges :
    let endService := observe [.«付费功能或服务», .«终止服务», .«终止网盘服务»,
      .«需要停运», .«标明永久长期等消费服务»] [.«因违规个别终止或中止», .«容量调整»]
    let quota := observe [.«容量调整», .«原存储超出调整后容量»] []
    let gap := observe [.«检修维护致收费服务合理时间内中断»] [.«需要停运»]
    paragraph_1462.scope .provider .ban .«强删超出新限额的原存数据» quota = .yes ∧
    paragraph_1462.scope .provider .ban .«强删超出新限额的原存数据» endService = .no ∧
    paragraph_5737.scope .provider .noDuty .«提供理由或通知用户» endService = .yes ∧
    paragraph_5737.scope .user .possibility .«存储信息无法恢复» endService = .yes ∧
    paragraph_9985.scope .provider .duty .«合理提醒» endService = .yes ∧
    paragraph_17072.scope .provider .duty .«依法处理保障权益并提前六十日公告» endService = .yes ∧
    paragraph_17194.scope .provider .effect .«使用期限最迟截至停服日» endService = .yes ∧
    paragraph_5632.scope .provider .effort .«事前通知» gap = .yes ∧
    paragraph_17072.scope .provider .duty .«依法处理保障权益并提前六十日公告» gap = .no := by
  decide +kernel

theorem orders :
    let s := observe [.«协议终止», .«存续期间产生订单», .«会员变更或终止», .«在途交易»,
      .«公司原因导致不可用», .«会员费扣款成功»] []
    let cap := paragraph_5505.scope .provider .effect .«赔偿最高为实际收取的相关服务费总额» s
    paragraph_17483.scope .provider .power .«关闭交易订单» s = .yes ∧
    paragraph_1646.scope .provider .effect .«相关费用不退» s = .yes ∧
    paragraph_5438.scope .provider .duty .«合理判断继续或终止交易» s = .yes ∧
    paragraph_5438.scope .provider .power .«决定是否退费或扣费用为违约金» s = .yes ∧
    withinCap cap (some 12) (some 13) = .no ∧
    withinCap cap none (some 13) = .unknown := by decide +kernel

end Lean4Terms.Analysis.Alibaba.UCDriveExit
