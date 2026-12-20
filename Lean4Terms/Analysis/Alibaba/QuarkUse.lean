import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkUse
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
  (paragraph_2526)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1
  (paragraph_4464 paragraph_2985 paragraph_3682 paragraph_1876 paragraph_1791)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4
  (paragraph_4168 paragraph_1612 paragraph_4408)
open Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366
  (paragraph_3469 paragraph_2767 paragraph_1665)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b
  (paragraph_830)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One physical user, two owned phones already bound, no third
    phone, no simultaneous session and no sharing. Both phones did
    log in and use the paid service in a single 24-hour period. -/
def handover : Evidence := observe
  [.«已开通会员», .«移动网盘», .«发现同号二十四小时内至少两手机登录使用»]
  [.«超出同时两手机», .«同时用多个设备», .«会员账号给他人使用»,
   .«发现同号二十四小时内超过两手机登录使用», .«发现同号二十四小时内至少三设备登录使用»,
   .«发现同号二十四小时内超过三设备登录使用»]

theorem twoPhones :
    paragraph_2526.scope .user .ban .«超两台手机» handover = .yes ∧
    paragraph_4464.scope .provider .effect .«视情况限制服务» handover = .no ∧
    paragraph_2985.scope .provider .power .«中止或终止服务» handover = .no ∧
    paragraph_3682.scope .provider .power .«自行判断决定中止或终止并保留进一步措施»
      handover .atLeastTwoPhones = .yes ∧
    paragraph_3682.scope .provider .power .«自行判断决定中止或终止并保留进一步措施»
      handover .moreThanTwoPhones = .no ∧
    paragraph_4168.scope .provider .power .«自行判断决定中止或终止并保留进一步措施»
      handover .atLeastThreeDevices = .no := by decide +kernel

theorem sessions :
    let s := observe [.«已开通会员», .«成为学习会员», .«发现同号二十四小时内至少三设备登录使用»]
      [.«同时用多个设备», .«超出同时两手机», .«发现同号二十四小时内超过三设备登录使用»]
    paragraph_1612.scope .user .effect .«学习与网盘会员独立且只获学习会员权限» s = .yes ∧
    paragraph_3682.scope .user .ban .«同一账号同时登录多个设备» s .multiLogin = .yes ∧
    paragraph_3682.scope .user .ban .«同一账号同时登录多个设备» s .oneDeviceOneSession = .no ∧
    paragraph_4464.scope .provider .effect .«视情况限制服务» s = .no ∧
    paragraph_4168.scope .user .ban .«同一账号同时登录多个设备» s = .yes ∧
    paragraph_4168.scope .provider .power .«自行判断决定中止或终止并保留进一步措施»
      s .atLeastThreeDevices = .yes ∧
    paragraph_4168.scope .provider .power .«自行判断决定中止或终止并保留进一步措施»
      s .moreThanThreeDevices = .no ∧
    paragraph_3469.scope .user .effect .«充值记录视频数据不得跨号转移赠售租享» s = .yes := by
  decide +kernel

/-- Proposed review shield limited to the two-phone ground. Compare the separate shared-account ground in both paid products. An exception is accepted only if
    personal handover and non-overlap are both verified. -/
def reviewed (selfOnly overlap shared : Truth) :=
  let sharing : Evidence := fun
    | .«发现同号二十四小时内至少两手机登录使用» => .yes
    | .«会员账号给他人使用» => shared
    | _ => .unknown
  let byCount := paragraph_3682.scope .provider .power
    .«自行判断决定中止或终止并保留进一步措施» sharing .atLeastTwoPhones
  let security := both (paragraph_2985.scope .provider .power .«中止或终止服务» sharing)
    (paragraph_2767.scope .provider .power .«中止或终止服务» sharing)
  (both byCount (invert (both selfOnly (invert overlap))), security)

theorem independence (shared : Truth) :
    reviewed .yes .no shared = (.no, shared) ∧
    reviewed .yes .unknown shared = (.unknown, shared) ∧
    reviewed .yes .yes shared = (.yes, shared) ∧
    reviewed .no .no shared = (.yes, shared) := by
  cases shared <;> decide +kernel

theorem verification :
    let issue := observe [.«无法完成验证», .«凭据泄露遗失被盗等», .«夸克法定过错导致»,
      .«账号密码被未经授权使用», .«立即通知»] [.«验证通过»]
    let solved := observe [.«验证通过»] [.«无法完成验证», .«无正当理由拒绝验证»]
    paragraph_1665.scope .provider .power .«合理怀疑异常或被盗并中止服务或进一步处理» issue = .yes ∧
    paragraph_1665.scope .provider .duty .«进一步提供会员服务» solved = .yes ∧
    paragraph_1876.scope .provider .duty .«进一步提供会员服务» solved = .unknown ∧
    paragraph_1791.scope .user .liability .«凭据泄露遗失被盗等损失» issue = .no ∧
    paragraph_4408.scope .user .effect .«视为本人行为» issue = .no ∧
    paragraph_830.scope .user .duty .«立即通知» issue = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkUse
