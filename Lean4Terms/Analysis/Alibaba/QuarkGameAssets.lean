import Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b.Agreement
import Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkGameAssets
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b
  (paragraph_11326 paragraph_12419 paragraph_12077 paragraph_14129 paragraph_4062
   paragraph_12611 paragraph_3065 paragraph_3488 paragraph_3763 paragraph_15436
   paragraph_4519 paragraph_14674 paragraph_14743 paragraph_14958 paragraph_15615
   paragraph_16077)
open Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a
  (paragraph_10404)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_880)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
  (paragraph_1140 paragraph_1919)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49
  (paragraph_5795 paragraph_5925 paragraph_6122)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare the consequence of missing evidence under two readings.
    Only the marketplace term expressly imposes the duty queried below. -/
def anomaly (proof explanation : Truth) : Evidence
  | .«用户数据异常» | .«游戏数据异常» | .«游戏数据和表现异常» => .yes
  | .«影响公平» => .no
  | .«充分举证» => proof
  | .«合理解释» => explanation
  | _ => .unknown

theorem answers (proof explanation : Truth) :
    let s := anomaly proof explanation
    paragraph_11326.scope .user .effect .«属七点四行为» s = .no ∧
    paragraph_12419.scope .provider .power .«依数据和表现异常判断外挂或作弊硬件» s = .yes ∧
    paragraph_12077.scope .provider .power .«暂时或永久封游戏账号» s = .unknown ∧
    paragraph_14129.scope .user .permission .«充分举证» s = .yes ∧
    paragraph_14129.scope .user .duty .«充分举证» s = .unknown ∧
    paragraph_10404.scope .user .duty .«充分举证» s = .yes ∧
    paragraph_14129.scope .user .effect .«被认定违约» s .eitherResponseMissing =
      either (invert proof) (invert explanation) ∧
    paragraph_14129.scope .user .effect .«被认定违约» s .bothResponsesMissing =
      both (invert proof) (invert explanation) ∧
    paragraph_10404.scope .user .effect .«被认定违约» s .bothResponsesMissing =
      paragraph_14129.scope .user .effect .«被认定违约» s .bothResponsesMissing := by
  cases proof <;> cases explanation <;> decide +kernel

/-- Hypothetical unappealed suspension. No account cancellation was requested.
    A single item with positive remaining life reaches its deadline on day n.
    A day at the deadline counts as expired. No tolling is assumed. -/
def lost (expired : Truth) : Evidence
  | .«封号期间道具已过期» | .«道具等有效期满» => expired
  | .«解封后» => .yes
  | .«不可抗力» | .«可归责夸克» | .«注销完成» | .«申请注销» => .no
  | _ => .unknown

def withoutClosure (elapsed life : Nat) :=
  let s := lost (if life ≤ elapsed then .yes else .no)
  both (paragraph_4062.scope .user .effect .«期满自动失效» s)
    (both (paragraph_12611.scope .user .effect .«无法使用已过期道具» s)
      (invert (paragraph_880.scope .provider .power .«清除全部财产性权益» s .applicationWaiver)))

theorem deadline (elapsed life : Nat) :
    (withoutClosure elapsed life = .yes ↔ life ≤ elapsed) ∧
    withoutClosure 6 7 = .no ∧ withoutClosure 7 7 = .yes ∧
    withoutClosure 8 7 = .yes := by
  refine ⟨?_, by decide +kernel⟩
  unfold withoutClosure
  split
  · exact iff_of_true (by decide +kernel) (by assumption)
  · exact iff_of_false (by decide +kernel) (by assumption)

/-- Adding back a completely unusable interval preserves every positive
    life, but cannot revive a benefit already expired at the start. -/
theorem toll (elapsed life : Nat) :
    (withoutClosure elapsed (life + elapsed) = .yes ↔ life = 0) ∧
    withoutClosure 7 (7 + 7) = .no ∧ withoutClosure 7 (0 + 7) = .yes := by
  refine ⟨?_, by decide +kernel⟩
  rw [(deadline elapsed (life + elapsed)).1]
  omega

theorem ledger :
    let s := observe [.«申请注销», .«财产权益未处理», .«法币购买或兑换币道具物品或增值服务»,
      .«参加营销活动», .«存续期产生的订单»]
      [.«另有法律强制规定», .«注销完成», .«已注销夸克账号», .«协议终止»]
    let later := observe [.«已注销夸克账号», .«仍有游戏收益», .«协议终止», .«存续期产生的订单»] []
    paragraph_1140.scope .provider .power .«清除全部财产性权益» s .applicationWaiver = .yes ∧
    paragraph_880.scope .provider .power .«清除全部财产性权益» s .completedWaiver = .no ∧
    paragraph_1919.scope .user .effect .«视为自愿放弃财产权» s = .yes ∧
    paragraph_3065.scope .user .effect .«清除游戏数据及相关收益» s = .no ∧
    paragraph_3488.scope .user .effect .«不可退还或兑法币» s = .yes ∧
    paragraph_3763.scope .user .possibility .«获得可提现奖励» s = .yes ∧
    paragraph_15436.scope .provider .power .«关闭存续期订单» s = .no ∧
    paragraph_3065.scope .provider .power .«清除包括成长虚拟物品预期等全部游戏收益» later = .yes ∧
    paragraph_15436.scope .provider .power .«依终止事由自行决定退回未耗费用或扣相关费用为违约金»
      later = .yes ∧
    paragraph_4519.scope .provider .power .«后续增加时优先扣不足部分»
      (observe [.«充值购买兑换交易取消», .«虚拟币不足», .«后续增加»] []) = .yes := by
  decide +kernel

theorem channel :
    let s := observe [.«司法机关发至指定联系方式», .«司法多方式送达», .«任一平台终止情形»,
      .«不满意回复»] [.«发送成功», .«按所给地址交邮后第五自然日», .«协商不成»]
    paragraph_14674.scope .provider .effect .«注册或绑定淘宝支付宝时生成的账号含子账号可作有效联系方式» s = .yes ∧
    paragraph_14743.scope .user .duty .«及时关注通知» s = .yes ∧
    paragraph_14958.scope .provider .power .«依第十一条方式通知终止» s = .yes ∧
    paragraph_5795.scope .provider .effect .«电子书面通知视为送达» s = .no ∧
    paragraph_5925.scope .user .effect .«法律文书视为送达» s = .yes ∧
    paragraph_6122.scope .user .effect .«最先送达为准» s = .yes ∧
    paragraph_15615.scope .parties .permission .«向广州市互联网法院起诉» s = .no ∧
    paragraph_16077.scope .user .permission .«向广州互联网法院起诉» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkGameAssets
