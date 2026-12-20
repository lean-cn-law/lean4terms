import Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.CN.VIP.Effective20260714H4f4d6cd6.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.CN.Closure.Observed20261220H7b656597.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.CN.VipClosure.Observed20261220Hbe284017.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8
  (paragraph_2294 paragraph_12046 paragraph_2491 paragraph_12632 paragraph_13126
   paragraph_13228)
open Lean4Terms.Corporations.Alibaba.Youku.CN.VIP.Effective20260714H4f4d6cd6
  (paragraph_6118 paragraph_5843 paragraph_10570 paragraph_10914 paragraph_4352
   paragraph_6139 paragraph_11060 paragraph_7094 paragraph_7275 paragraph_11029
   paragraph_11113 paragraph_5004 paragraph_8236 paragraph_987)
open Lean4Terms.Corporations.Alibaba.Youku.CN.Closure.Observed20261220H7b656597
  (paragraph_619 paragraph_807 paragraph_406)
open Lean4Terms.Corporations.Alibaba.Youku.CN.VipClosure.Observed20261220Hbe284017
  (paragraph_611 paragraph_820 paragraph_399)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The proposed hold applies only to the inactivity ground, leaving the
    other termination grounds intact. A separate delivery assumption does
    not follow from sending the notice. -/
def cleanup (s : Evidence) (r : Reading) :=
  paragraph_2294.scope .provider .power .«清理注销» s r

def attention (s : Evidence) (r : Reading) (received : Truth) :=
  both (cleanup s r) (both (s .«无未到期有效业务»)
    (both (paragraph_2294.scope .provider .duty .«清理前通知» s) received))

def idleAnnual (long : Truth) : Evidence
  | .«长期未登录优酷» => long
  | .«无未到期有效业务» => .no
  | .«连续六个月未登录任一优酷平台» | .«年度会员» | .«未使用»
  | .«拟不活跃清理» => .yes
  | _ => .unknown

theorem liveAnnual (long received : Truth) :
    let s := idleAnnual long
    paragraph_6118.scope .provider .effect .«开通起三百六十五天» s = .yes ∧
    paragraph_5843.scope .provider .effect .«不延长会员期限» s = .yes ∧
    cleanup s .jointIdle = long ∧ cleanup s .separateIdle = .yes ∧
    attention s .jointIdle received = .no ∧ attention s .separateIdle received = .no := by
  cases long <;> cases received <;> decide +kernel

theorem delivery :
    let s := observe [.«拟不活跃清理», .«未绑定实名账号», .«无未到期有效业务»,
      .«连续六个月未登录任一优酷平台», .«电子书面通知发送成功», .«会员通知发出»] []
    let after := observe [.«中止或终止会员服务后»] []
    paragraph_12046.scope .provider .effect .«电子书面通知视为送达» s = .yes ∧
    paragraph_10570.scope .provider .effect .«发送日视为送达» s = .yes ∧
    paragraph_10914.scope .provider .noDuty .«确保收到特别提示通知» after = .yes ∧
    attention s .jointIdle .yes = .yes ∧ attention s .jointIdle .no = .no ∧
    attention s .jointIdle .unknown = .unknown := by decide +kernel

theorem sameComplaint :
    let s := observe [.«注销期间», .«被投诉», .«申请注销时», .«需要核查», .«有必要»]
      [.«平台依法依约注销», .«自行注销完成», .«会员账号注销»]
    paragraph_2491.scope .user .permission .«在线或经客服申请注销» s = .yes ∧
    paragraph_4352.scope .user .permission .«在线客服或公示方式注销» s = .yes ∧
    paragraph_619.scope .provider .power .«暂停注销» s = .yes ∧
    paragraph_619.scope .provider .power .«自行终止注销» s = .unknown ∧
    paragraph_611.scope .provider .power .«自行终止注销» s = .yes ∧
    paragraph_807.scope .provider .power .«继续冻结账号或全部部分资金» s = .yes ∧
    paragraph_820.scope .provider .power .«继续冻结账号或全部部分资金» s = .yes ∧
    paragraph_820.scope .provider .permission .«举报欺诈或非法行为» s
      (toward := some .authority) = .yes ∧
    paragraph_807.scope .provider .permission .«举报欺诈或非法行为» s
      (toward := some .authority) = .unknown ∧
    paragraph_4352.scope .user .effect .«不能继续使用会员» s = .no := by decide +kernel

theorem threeStops :
    let first := observe [.«连续包月», .«取消续订»]
      [.«经网站注销», .«会员账号注销», .«自行注销完成»]
    let later := observe [.«会员账号注销», .«自行注销完成», .«满足公示清理条件»,
      .«经网站注销», .«有未用会员»] []
    let distinct := observe [.«中止或终止会员服务后», .«协议终止»] [.«会员账号注销»]
    paragraph_6139.scope .user .effect .«取消不影响当期权益» first = .yes ∧
    paragraph_12632.scope .user .power .«终止协议» first = .no ∧
    paragraph_406.scope .user .possibility .«未用会员作废不退费» first = .no ∧
    paragraph_12632.scope .user .power .«终止协议» later = .yes ∧
    paragraph_4352.scope .user .effect .«不能继续使用会员» later = .yes ∧
    paragraph_406.scope .user .possibility .«未用会员作废不退费» later = .yes ∧
    paragraph_399.scope .user .possibility .«未用会员作废不退费» later = .yes ∧
    paragraph_807.scope .user .effect .«不减免原行为责任» later = .yes ∧
    paragraph_11060.scope .provider .duty .«合理期内保留相关视频数据信息» distinct = .yes ∧
    paragraph_13126.scope .provider .permission .«按法定期限方式保存其他内容信息» distinct = .yes ∧
    paragraph_4352.scope .provider .duty .«删除或匿名化本号使用的优酷及关联公司产品数据» distinct = .no := by
  decide +kernel

/-- Continuous defect, lost contractual purpose, a submitted claim, and no
    other grounds. Confirmation is the only unresolved material fact. -/
def confirmed (v : Truth) : Evidence
  | .«经优酷核实由此核心服务完全不能使用» => v
  | .«持续重大缺陷» | .«合同目的不能实现» | .«已申请退款» => .yes
  | .«双方另有约定» => .no
  | _ => .unknown

def claim (v : Truth) :=
  paragraph_7094.scope .user .permission .«申请退款» (confirmed v)

def filed (v : Truth) : Evidence
  | .«满足任一退费事由» | .«本会员协议另定» => claim v
  | .«中止或终止会员服务后» | .«协议终止» | .«存续期内发生订单»
  | .«有在途交易» => .yes
  | .«法律另定» => .no
  | key => confirmed v key

theorem refundNotAmount (v : Truth) :
    let s := filed v
    claim v = v ∧
    paragraph_7275.scope .provider .duty .«核实后按使用情况等独立核算并安排退款» s = v ∧
    paragraph_7275.scope .provider .duty .«原则原路退还付款人» s = v ∧
    paragraph_11029.scope .provider .effect .«不退已收费用» s = invert v ∧
    paragraph_11113.scope .provider .power .«决定退费或扣作违约金» s = .yes ∧
    paragraph_13228.scope .provider .power .«退回费用» s = .yes ∧
    paragraph_13228.scope .provider .duty .«退回费用» s = .unknown := by
  cases v <;> decide +kernel

theorem singleTitle :
    let s := observe [.«内容下线», .«限期加购», .«单项期满», .«已开通会员»]
      [.«合同目的不能实现», .«中止或终止会员服务后», .«协议终止»]
    paragraph_5004.scope .user .possibility .«缓存下载仍无法观看» s = .yes ∧
    paragraph_7094.scope .user .permission .«申请退款» s = .no ∧
    paragraph_8236.scope .provider .effect .«期满不论用完与否不退款» s = .yes ∧
    paragraph_11029.scope .provider .effect .«不退已收费用» s = .no ∧
    paragraph_13228.scope .provider .power .«退回费用» s = .no ∧
    paragraph_987.scope .parties .priority .«会员服务» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.Alibaba.YoukuExit
