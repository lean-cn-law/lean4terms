import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Rewards.Effective20251002H59fa208c.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Coins.Updated20240119H1e1ae996.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCRewardsExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
  (paragraph_771 paragraph_15776 paragraph_17483 paragraph_7852 paragraph_14548)
open Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273
  (paragraph_649)
open Lean4Terms.Corporations.Alibaba.UC.CN.Rewards.Effective20251002H59fa208c
  (paragraph_761 paragraph_940 paragraph_3426 paragraph_1540 paragraph_573
   paragraph_1271 paragraph_1705 paragraph_3089)
open Lean4Terms.Corporations.Alibaba.UC.CN.Coins.Updated20240119H1e1ae996
  (paragraph_3190 paragraph_2704 paragraph_967 paragraph_1376)
open Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842
  (paragraph_5189)
open Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1
  (paragraph_6211)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem attribution :
    let s := observe [.«任一身份相关信息相同或相似», .«同设备多账号»]
      [.«同一身份认证信息», .«排查认定多号多设备同一控制人», .«不正当或舞弊参与»,
       .«同一用户名下至少一号违约», .«多号多设备恶意搬运或刷量»]
    paragraph_771.scope .user .effect .«视为同一用户» s = .no ∧
    paragraph_649.scope .user .effect .«视为同一用户» s = .no ∧
    paragraph_761.scope .user .effect .«视为同一用户» s = .yes ∧
    paragraph_761.scope .user .effect .«新用户» s = .unknown ∧
    paragraph_940.scope .provider .effect .«视为敏感行为» s .countMany = .yes ∧
    paragraph_940.scope .provider .effect .«视为敏感行为» s .countExcess = .unknown ∧
    paragraph_940.scope .provider .duty .«撤销参与资格» s = .no ∧
    paragraph_3426.scope .user .effect .«属不正当或舞弊» s = .unknown ∧
    paragraph_15776.scope .provider .power .«取消部分或全部账号» s = .no := by decide +kernel

/-- Withdrawal requested during the permitted time. The order already
    exists, the main agreement has ended. This checks the exposure of
    a permitted withdrawal to closure, not the actual closure. -/
def request (shared linked : Truth) : Evidence
  | .«无门槛奖励» | .«在可申请时间已申请» | .«提现有效期内»
  | .«协议终止» | .«存续期间产生订单» => .yes
  | .«已按指示向好友分享链接» => shared
  | .«已绑支付宝» => linked
  | _ => .unknown

def exposure (shared linked : Truth) (view : Reading) :=
  let s := request shared linked
  both (paragraph_1540.scope .user .permission .«一次性提至支付宝» s view)
    (paragraph_17483.scope .provider .power .«关闭交易订单» s)

theorem sharing (shared linked : Truth) :
    exposure shared linked .noThresholdAmount = both shared linked ∧
    exposure shared linked .noExtraSteps = linked := by
  cases shared <;> cases linked <;> decide +kernel

theorem promise :
    let s := observe [.«AI自动非真实承诺», .«参与具体活动», .«此前已绑支付宝»,
      .«已发起提现申请», .«发生特殊延迟», .«发布或上传内容», .«参与活动作品»] []
    paragraph_7852.scope .provider .effect .«不履行非真实承诺» s = .yes ∧
    paragraph_573.scope .organizer .effect .«按承诺提供虚拟物品权益或现金奖励» s = .unknown ∧
    paragraph_1271.scope .user .ban .«提现至其他支付宝» s = .yes ∧
    paragraph_1705.scope .provider .effect .«通常三十分钟内到账» s = .yes ∧
    paragraph_1705.scope .provider .duty .«两至七工作日内到账周末法定假日顺延» s = .yes ∧
    paragraph_14548.scope .provider .permission .«在浏览器服务内合理使用含肖像表演音乐声音等权利元素» s = .yes ∧
    paragraph_3089.scope .user .effect
      .«有权并同意授予主办方和关联方全球永久不可撤销免费可转授权使用存储发布传播表演展示等»
      s .common .upload = .yes := by decide +kernel

theorem sanction :
    let early := observe [.«违反充值或相关平台协议规则», .«同一用户名下至少一号违约»]
      [.«账号已封禁», .«其他UC产品违规导致UC账号被封禁», .«协议终止»]
    let late := observe [.«账号已封禁», .«其他UC产品违规导致UC账号被封禁»]
      [.«已解禁», .«协议终止»]
    paragraph_15776.scope .provider .power .«中止终止部分或全部账号服务» early = .yes ∧
    paragraph_3190.scope .provider .power .«视性质程度暂时或永久封禁» early = .yes ∧
    paragraph_3190.scope .provider .effect .«暂冻或全扣剩余U币» early = .no ∧
    paragraph_5189.scope .provider .power .«不退剩余会员等增值服务费用» early = .no ∧
    paragraph_3190.scope .provider .effect .«暂冻或全扣剩余U币» late = .yes ∧
    paragraph_3190.scope .provider .effect .«不退购币现金价值» late = .yes ∧
    paragraph_5189.scope .provider .power .«不退剩余会员等增值服务费用» late = .yes ∧
    paragraph_17483.scope .provider .power .«关闭交易订单» late = .no := by decide +kernel

theorem review :
    let adult := observe [.«成年误充值打赏», .«自身账号金额操作错误或不明计费等致损»,
      .«核实通过», .«处理退款请求»] [.«未成年人误充», .«发现处理错误»]
    let error := observe [.«发现处理错误», .«已确认处理错误», .«纠正措施导致少收»] []
    paragraph_2704.scope .user .duty .«经未成年人误充退款入口提交证明» adult .literalAdult = .yes ∧
    paragraph_2704.scope .provider .duty .«十五工作日内返还未成年人误充金额» adult = .no ∧
    paragraph_967.scope .provider .effect .«不补偿或赔偿» adult = .yes ∧
    paragraph_6211.scope .provider .possibility .«向苹果提供必要记录协助评估» adult = .yes ∧
    paragraph_1376.scope .provider .power .«纠正任何原因处理错误» adult = .no ∧
    paragraph_1376.scope .provider .power .«纠正任何原因处理错误» error = .yes ∧
    paragraph_1376.scope .provider .duty .«尽快补足账户差额» error = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.UCRewardsExit
