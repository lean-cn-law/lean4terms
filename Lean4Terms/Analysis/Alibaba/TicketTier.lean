import Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af.Agreement
import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaReturns.Effective20251226H5098545d.Agreement

namespace Lean4Terms.Analysis.Alibaba.TicketTier
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b
  (paragraph_2482 paragraph_1869 paragraph_1196 paragraph_3001 paragraph_3566
   paragraph_3774 paragraph_2297 paragraph_2214 paragraph_2334 paragraph_4886
   paragraph_1481)
open Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af
  (paragraph_7266)
open Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637
  (paragraph_3450 paragraph_767)
open Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e
  (paragraph_2632 paragraph_2359 paragraph_2660)
open Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaReturns.Effective20251226H5098545d
  (paragraph_1303)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def earned := observe [.«观影演出已完成», .«实付为正», .«电影订单», .«计成长值»,
  .«购买场次结束», .«确认订单», .«完成付款», .«已绑定大麦淘票票», .«已授权交易信息»,
  .«计算会员进度»] [.«已退票», .«延期计入项目»]

def separated := observe [.«完成撤回», .«解绑完成»] []

def goldAt (x : Nat) :=
  let s : Evidence := fun
    | .«近三百六十五天成长至少一百六十» => if 160 ≤ x then .yes else .no
    | _ => .unknown
  paragraph_2482.scope .user .effect .«可达黄金» s

/-- One completed film order on each platform. Units are whole yuan, the
    completed orders are within the rolling year, and neither is reversed.
    No paid tier, migration guarantee, duplicates or earlier credits. -/
def compareTiers (d t : Nat) :=
  let a := paragraph_7266.scope .user .effect .«接受订单内容并与服务方订立购买合同» earned
  let b := paragraph_3450.scope .user .effect .«接受全部内容并与影院或主办方成立购买合同» earned
  let r := paragraph_1869.scope .provider .effect .«成长值按实付百分之百» earned
  let share := paragraph_1196.scope .provider .permission .«共享交易信息» earned
  let split := paragraph_3001.scope .provider .duty .«各端按订单重算身份» separated
  (both (both (both a b) (both r share)) (goldAt (d+t)),
   both (both a (both r split)) (goldAt d), both (both b (both r split)) (goldAt t))

theorem loss (d t : Nat) :
    compareTiers d t = (.yes, .no, .no) ↔ d + t ≥ 160 ∧ d < 160 ∧ t < 160 := by
  have g : ∀ x, goldAt x = (if 160 ≤ x then .yes else .no) := by
    intro x
    by_cases h : 160 ≤ x <;> simp only [goldAt, h, ite_true, ite_false] <;> decide +kernel
  have h : compareTiers d t = (goldAt (d+t), goldAt d, goldAt t) := by
    have f : ∀ a : Truth, both .yes a = a := by intro a; cases a <;> rfl
    change (both .yes _, both .yes _, both .yes _) = _
    simp only [f]
  simp only [h, g]
  split <;> split <;> split <;> simp <;> omega

theorem thresholds :
    let keep := observe [.«速通卡周期内», .«自然定级»] []
    compareTiers 80 80 = (.yes, .no, .no) ∧ compareTiers 80 79 = (.no, .no, .no) ∧
    compareTiers 160 1 = (.yes, .yes, .no) ∧
    paragraph_1869.scope .provider .effect .«视为完成观影演出» earned = .yes ∧
    paragraph_1869.scope .provider .effect .«成长值向下取整至个位» earned = .yes ∧
    paragraph_3001.scope .provider .duty .«停止共享» separated = .yes ∧
    paragraph_3001.scope .user .possibility .«含保级身份变化或失效» separated = .yes ∧
    paragraph_3566.scope .provider .effect .«取得或升级起保级至次年末» keep = .yes ∧
    paragraph_3774.scope .provider .effect .«年度重定不影响卡内身份权益» keep = .yes := by
  decide +kernel

theorem clocks :
    let s := observe [.«演出演艺或景点门票», .«支持条件退», .«票页条件退», .«延期计入项目»,
      .«购买场次结束», .«实付为正», .«用户原因»] [.«计入前已退», .«申请距开演大于三日», .«项目另定»]
    let later := observe [.«部分退票», .«成长值已入账或发放», .«扣回后滚动累计变化»] []
    paragraph_2632.scope .provider .effect .«适用条件退» s = .yes ∧
    paragraph_2359.scope .provider .effect .«适用无忧退» s = .unknown ∧
    paragraph_2660.scope .provider .effect .«不支持退票» s = .yes ∧
    paragraph_2297.scope .provider .effect .«延期计入» s = .yes ∧
    paragraph_2214.scope .provider .duty .«场次结束后第四十六日计入并发放» s = .yes ∧
    paragraph_1869.scope .provider .effect .«完成观影演出后发放» s = .no ∧
    paragraph_2334.scope .provider .effect .«相应扣回成长值» later = .yes ∧
    paragraph_2334.scope .provider .duty .«按规则重算等级调整身份及权益» later = .yes := by decide +kernel

theorem purposes :
    let s := observe [.«任一身份关联信息相似», .«参与消费», .«停用第三方服务», .«已绑定大麦淘票票»,
      .«已授权交易信息»] [.«大麦VIP会员», .«计算会员进度», .«享有兑换积分», .«完成撤回»]
    paragraph_767.scope .user .effect .«视为同一用户» s = .yes ∧
    paragraph_1303.scope .user .effect .«视为同一用户» s = .yes ∧
    paragraph_1196.scope .provider .ban .«共享数据另用» s = .yes ∧
    paragraph_4886.scope .provider .duty .«停止向第三方传信息» s = .yes ∧
    paragraph_3001.scope .provider .duty .«停止共享» s = .no ∧
    paragraph_1481.scope .user .permission .«按规则获取积分» s = .yes ∧
    paragraph_1481.scope .user .effect .«无法使用积分» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.TicketTier
