import Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingRoutes
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf
  (paragraph_1569 paragraph_46313 paragraph_44082 paragraph_23217)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca
  (paragraph_13869 paragraph_3337 paragraph_7610 paragraph_16335 paragraph_17281
   paragraph_12000 paragraph_2468)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_15512 paragraph_2838 paragraph_3053)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c
  (paragraph_1485 paragraph_10634)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_10168)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Region, registration route and interoperation are separate observations.
    In this scenario the parties actually communicate across versions. -/
theorem routes (restriction : Truth) :
    let outside : Evidence := fun
      | .«邮箱注册并使用» | .«使用国际服务» | .«与大陆钉钉用户互动» |
        .«与境内钉钉用户互动» | .«与境内钉钉用户互通» => .yes
      | .«以加86号码注册» => .no
      | .«互动可能导致对方违反大陆版协议及适用法» => restriction
      | _ => .unknown
    let inside := observe [.«以加86号码注册», .«与国际版用户跨境沟通协作»] []
    paragraph_1569.scope .parties .effect .«适用国际版服务条款» outside = .yes ∧
    paragraph_1569.scope .parties .effect .«适用国际版服务条款» inside = .no ∧
    paragraph_46313.scope .user .effect .«同意并受国际隐私政策约束» outside = .yes ∧
    paragraph_44082.scope .provider .duty .«必要限度向钉钉共享信息» outside
      (toward := some .external) = .yes ∧
    paragraph_13869.scope .provider .duty .«在互通必要范围与钉钉共享信息» outside = .yes ∧
    paragraph_13869.scope .user .effect .«受境内钉钉协议及政策约束» outside = .yes ∧
    paragraph_15512.scope .otherUser .effect .«可访问身份标识会话记录内容群信息成员列表» inside
      (toward := some .user) = .yes ∧
    paragraph_44082.scope .external .power .«自行限制互通» outside = restriction ∧
    paragraph_1485.scope .provider .priority .«简体中文优先» outside = .unknown := by
  cases restriction <;> decide +kernel

/-- Two groups on a registered account. Closing an enterprise subscription,
    disbanding the organization and stopping all service are distinct acts. -/
theorem leave (stop : Truth) :
    let account : Evidence := fun
      | .«停止使用国际服务» | .«停止使用钉钉服务» => stop
      | .«注销账户» | .«因违法或违反协议被暂停或终止账号» | .«注销钉钉» => .no
      | .«无组织身份个人» | .«组织管理员决定终止服务» => .yes
      | _ => .unknown
    let g := observe [.«使用普通群», .«离开组织»] []
    let e := observe [.«离开组织», .«已是群成员», .«外群»] []
    let work := observe [.«企业账号终止», .«企业终止付费订阅»] []
    paragraph_3337.scope .parties .effect .«不影响普通群使用» g = .yes ∧
    paragraph_7610.scope .user .effect .«自动移出群» e = .yes ∧
    paragraph_16335.scope .provider .duty .«保留个人账号» account = .yes ∧
    paragraph_17281.scope .parties .effect .«不影响独立个人账号» work = .yes ∧
    paragraph_17281.scope .provider .duty .«依法按企业指令处理相关数据» work
      (toward := some .organization) = .yes ∧
    paragraph_23217.scope .provider .power .«永久删除全部账号内容数据» account = stop ∧
    paragraph_23217.scope .provider .noDuty .«为用户找回数据» account = stop ∧
    paragraph_10168.scope .provider .power .«删除账号相关内容信息» account = stop := by
  cases stop <;> decide +kernel

/-- The general sharing sentence and the named interoperability clause can
    address the same transfer even when a separate consent is unproven. -/
theorem transfer (consent : Truth) :
    let s : Evidence := fun
      | .«本人已同意共享» => consent
      | .«本节列明的共享场合» | .«与境内钉钉用户互动» | .«跨钉钉互通» |
        .«与大陆钉钉用户互动» => .yes
      | .«本人已同意出售» => .no
      | _ => .unknown
    paragraph_44082.scope .provider .duty .«必要限度向钉钉共享信息» s = .yes ∧
    paragraph_13869.scope .provider .duty .«在互通必要范围与钉钉共享信息» s = .yes ∧
    paragraph_12000.scope .provider .ban .«向第三方共享个人数据» s .allThirdParties =
      invert consent ∧
    paragraph_12000.scope .provider .ban .«向第三方共享个人数据» s .listedSharingExceptions =
      .no ∧
    paragraph_12000.scope .provider .ban .«向非关联方共享转移披露个人数据» s = .no ∧
    paragraph_12000.scope .provider .ban .«向第三方出售个人数据» s = .yes := by
  cases consent <;> decide +kernel

theorem recording (host organizer : Truth) :
    let s : Evidence := fun
      | .«主持人» => host
      | .«会议发起人» => organizer
      | .«使用会议录制» | .«云录制» | .«转写成功» => .yes
      | _ => .unknown
    paragraph_2468.scope .user .permission .«选择共享录制文件» s = host ∧
    paragraph_2468.scope .user .effect .«会议发起人拥有录制文件» s = .unknown ∧
    paragraph_10634.scope .user .permission .«共享录制文件给参会人或相关人» s = organizer ∧
    paragraph_2838.scope .user .permission .«共享录制文件给参会人或相关人» s .allRecordingFiles =
      organizer ∧
    paragraph_2838.scope .user .permission .«共享录制文件给参会人或相关人» s .cloudRecordingOnly =
      organizer ∧
    paragraph_3053.scope .user .effect .«会议发起人拥有听记文件» s = organizer := by
  cases host <;> cases organizer <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.DingRoutes
