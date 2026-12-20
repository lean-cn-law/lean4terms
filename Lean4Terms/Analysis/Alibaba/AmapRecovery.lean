import Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.AccountPrivacy.Effective20260907Hd6769f45.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapRecovery
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17
  (paragraph_11410 paragraph_69 paragraph_12509)
open Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd
  (paragraph_10880 paragraph_588 paragraph_470 paragraph_19344)
open Lean4Terms.Corporations.Alibaba.Amap.CN.AccountPrivacy.Effective20260907Hd6769f45
  (paragraph_2175)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57
  (paragraph_63 paragraph_2077 paragraph_1899 paragraph_1032)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The log is shared across the two hypothetical applications, not
    inferred from the ability to sign in. Complete verification is fixed. -/
def evidence (recent original history : Truth) : Evidence
  | .«有预留最新注册资料» => recent
  | .«有预留初始注册资料» => original
  | .«有高德服务使用记录» => history
  | .«个人原因账号无法使用» | .«需要找回» | .«按指引完成验证» => .yes
  | _ => .unknown

def current (s : Evidence) := paragraph_11410.scope .user .permission .«申请找回高德账号» s
def initial (s : Evidence) := paragraph_10880.scope .user .permission .«申请找回高德账号» s

theorem requestConditions (recent original history : Truth) :
    let s := evidence recent original history
    current s = either recent history ∧ initial s = either original history ∧
    (current s = .yes ∧ initial s = .no ↔ recent = .yes ∧ original = .no ∧ history = .no) ∧
    (current s = .no ∧ initial s = .yes ↔ recent = .no ∧ original = .yes ∧ history = .no) := by
  cases recent <;> cases original <;> cases history <;> decide +kernel

theorem noGuaranteedRestoration :
    let s := observe [.«个人原因账号无法使用», .«需要找回», .«按指引完成验证»,
      .«有高德服务使用记录», .«使用申诉找回», .«账号存在安全风险»]
      [.«有预留初始注册资料», .«有预留最新注册资料», .«找回成功»]
    current s = .yes ∧ initial s = .yes ∧
    paragraph_2175.scope .provider .permission .«以手机号实名信息经第三方认证核实身份号码» s = .yes ∧
    paragraph_11410.scope .provider .power .«拒绝找回并视情冻结或封禁» s = .yes ∧
    paragraph_10880.scope .provider .power .«拒绝找回并视情冻结或封禁» s = .yes ∧
    paragraph_11410.scope .provider .power .«解绑第三方账号或免密支付等» s = .no := by
  decide +kernel

theorem recordBeforeSwitch :
    let s := observe [.«经大陆外应用分发平台获取», .«大陆手机号注册登录或绑定后使用»,
      .«下载身份与登录身份不一致»] []
    let before := observe [.«境外用户含港澳台», .«与英文翻译冲突»] []
    paragraph_588.scope .user .effect .«境外用户判据成立» s = .yes ∧
    paragraph_588.scope .user .effect .«境内用户判据成立» s = .yes ∧
    paragraph_588.scope .user .effect .«转换自系统记录之日生效» s = .unknown ∧
    paragraph_69.scope .parties .effect .«本版不适用改按境外版» s = .unknown ∧
    paragraph_69.scope .parties .effect .«本版不适用改按境外版» before = .yes ∧
    paragraph_470.scope .parties .effect .«适用高德境外版» before = .yes ∧
    paragraph_19344.scope .provider .priority .«中文服务条款优先» before = .yes := by decide +kernel

/-- Proposed review intake only. All existing refusal grounds remain intact. -/
def jointIntake (s : Evidence) := either (current s) (initial s)

theorem sharedIntake (recent original history : Truth) :
    let s := evidence recent original history
    (jointIntake s = .yes ↔ recent = .yes ∨ original = .yes ∨ history = .yes) ∧
    (jointIntake s = .no ↔ recent = .no ∧ original = .no ∧ history = .no) := by
  cases recent <;> cases original <;> cases history <;> decide +kernel

theorem addedReview :
    let s := observe [.«个人原因账号无法使用», .«需要找回», .«有预留初始注册资料»,
      .«按指引完成验证», .«账号存在安全风险»] [.«有高德服务使用记录», .«有预留最新注册资料»]
    let unverified := observe [.«有预留最新注册资料»] [.«按指引完成验证»]
    current s = .no ∧ jointIntake s = .yes ∧
    paragraph_11410.scope .provider .power .«拒绝找回并视情冻结或封禁» s = .yes ∧
    jointIntake unverified = .no ∧ jointIntake (evidence .unknown .no .no) = .unknown := by
  decide +kernel

theorem threeLosses :
    let banned := observe [.«高德账号已封禁»] [.«高德账号已回收», .«高德账号注销完成»]
    let pending := observe [.«已提交高德账号注销申请», .«注销处理期间»,
      .«账号发生争议纠纷含投诉举报诉讼仲裁或调查», .«注销完成前取得财产性利益»]
      [.«高德账号注销完成»]
    let done := observe [.«高德账号注销完成», .«注销完成前取得财产性利益»]
      [.«高德账号已回收»]
    paragraph_12509.scope .user .effect .«无法登录及使用» banned = .yes ∧
    paragraph_12509.scope .provider .effect .«删除账号内上传存储的所有相关信息文件» banned = .no ∧
    paragraph_63.scope .user .effect .«操作不可恢复且不能再登录使用或找回信息和权益» banned = .no ∧
    paragraph_2077.scope .user .ban .«要求高德撤销申请» pending = .yes ∧
    paragraph_1899.scope .provider .power .«自行决定是否终止注销» pending = .yes ∧
    paragraph_1032.scope .user .effect .«视为放弃且不得继续提现使用处分» pending = .no ∧
    paragraph_1032.scope .user .effect .«视为放弃且不得继续提现使用处分» done = .yes ∧
    paragraph_12509.scope .provider .effect .«删除账号内上传存储的所有相关信息文件» done = .no := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.AmapRecovery
