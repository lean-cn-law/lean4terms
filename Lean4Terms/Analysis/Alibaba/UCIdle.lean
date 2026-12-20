import Lean4Terms.Corporations.Alibaba.UC.CN.Account.Effective20241216Hdad4f710.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCIdle
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.UC.CN.Account.Effective20241216Hdad4f710
  (paragraph_2307 paragraph_1756 paragraph_1124 paragraph_1975 paragraph_2508)
open Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
  (paragraph_16274 paragraph_16875 paragraph_16569 paragraph_17299 paragraph_3251
   paragraph_10167)
open Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1
  (paragraph_11473 paragraph_9047 paragraph_981 paragraph_1217 paragraph_10894)
open Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273
  (paragraph_1591 paragraph_1992 paragraph_2320 paragraph_2529 paragraph_5935)
open Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842
  (paragraph_3357)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One registered account. In these histories there is no login or use
    during d whole days. m is the length of the relevant six calendar months. -/
def later (days cutoff : Nat) : Truth := if cutoff < days then .yes else .no

def history (day month : Truth) : Evidence
  | .«账号已注册» | .«电子书面通知发送成功» => .yes
  | .«连续超一百八十日未登录» | .«连续超一百八十日未使用»
  | .«连续超一百八十日未同时登录使用» => day
  | .«连续超六历月未登录» | .«连续超六历月未使用»
  | .«连续超六历月未同时登录使用» => month
  | _ => .unknown

def served (day month : Truth) (view : Reading) :=
  let s := history day month
  both (paragraph_2307.scope .provider .power .«冻结或收回» s view)
    (paragraph_16274.scope .provider .effect .«电子书面通知视为送达» s)

def available (d m : Nat) := served (later d 180) (later d m)

theorem difference (d m : Nat) :
    (available d m .idleDaysNeither = .yes ∧ available d m .idleMonthsNeither = .no)
      ↔ 180 < d ∧ d ≤ m := by
  have a : ∀ x y, served x y .idleDaysNeither = x ∧ served x y .idleMonthsNeither = y := by
    intro x y
    cases x <;> cases y <;> decide +kernel
  unfold available
  rw [(a _ _).1, (a _ _).2]
  unfold later
  split <;> split <;> simp_all <;> omega

theorem clocks :
    let s := observe [.«账号已注册», .«连续超一百八十日未登录», .«连续超一百八十日未同时登录使用»]
      [.«连续超一百八十日未使用»]
    available 180 181 .idleDaysJoint = .no ∧
    available 181 181 .idleDaysNeither = .yes ∧
    available 181 181 .idleMonthsNeither = .no ∧
    available 182 181 .idleMonthsJoint = .yes ∧
    paragraph_11473.scope .user .permission .«免注册登录使用浏览器» s = .yes ∧
    paragraph_2307.scope .provider .power .«冻结或收回» s .idleDaysNeither = .no ∧
    paragraph_2307.scope .provider .power .«冻结或收回» s .idleDaysJoint = .yes := by
  decide +kernel

/-- Given a lapsed response window. Effective service of the electronic
    notice is fixed. Whether it counts as receipt remains a separate input. -/
def warned (received : Truth) : Evidence
  | .«满足闲置条件» | .«未按提示按时操作» | .«即将闲置冻结» | .«电子书面通知发送成功» => .yes
  | .«收到相关提示» => received
  | _ => .unknown

def next (received : Truth) :=
  let s := warned received
  both (paragraph_16274.scope .provider .effect .«电子书面通知视为送达» s)
    (both (paragraph_2307.scope .provider .duty .«事前适当提示» s)
      (paragraph_2307.scope .provider .effect .«冻结或收回» s))

theorem receipt (received : Truth) : next received = received := by
  cases received <;> decide +kernel

theorem stages :
    let blocked := observe [.«账号丢失», .«申诉找回», .«无法自助注销»]
      [.«账号被收回», .«通过网站注销账号», .«依主协议或账号协议实际注销等清理»]
    let final := observe [.«账号被收回», .«依主协议或账号协议实际注销等清理», .«协议终止»]
      [.«法律明定»]
    paragraph_1756.scope .user .permission .«按申诉途径及时找回» blocked = .yes ∧
    paragraph_1756.scope .provider .effect .«只识别验证资料是否与记录一致且无法识别真实所有人» blocked = .yes ∧
    paragraph_2307.scope .user .effect .«无法找回登录使用且信息及使用记录无法恢复» blocked = .no ∧
    paragraph_16875.scope .provider .power .«通知终止协议» blocked = .no ∧
    paragraph_9047.scope .user .permission .«联系客服申请注销» blocked = .yes ∧
    paragraph_16569.scope .user .power .«终止协议» blocked = .no ∧
    paragraph_2307.scope .user .effect .«无法找回登录使用且信息及使用记录无法恢复» final = .yes ∧
    paragraph_16875.scope .provider .power .«通知终止协议» final = .yes ∧
    paragraph_17299.scope .provider .noDuty .«披露账号信息给用户或指定第三方» final = .yes := by
  decide +kernel

theorem guestAndShare :
    let guest := observe [.«游客模式», .«深度清理», .«UC公司过错», .«拒绝注册资料»] []
    let reader := observe [.«点击第三方网盘分享链接», .«第三方账号登录»]
      [.«文件分享», .«设置文件访问密码», .«其他需验证功能»]
    let writer := observe [.«第三方账号登录», .«文件分享»] []
    paragraph_981.scope .user .permission .«浏览搜索» guest = .yes ∧
    paragraph_3251.scope .user .possibility .«丢失付费充值记录和衍生品» guest = .yes ∧
    paragraph_10167.scope .user .liability .«账号含游客号全部行为结果» guest = .no ∧
    paragraph_1591.scope .user .effect .«视为开通UC网盘» reader = .yes ∧
    paragraph_1992.scope .user .duty .«提供手机号完成账号核验» reader = .no ∧
    paragraph_1124.scope .user .duty .«保密并保障账号密码安全» writer = .yes ∧
    paragraph_1992.scope .user .duty .«提供手机号完成账号核验» writer = .yes ∧
    paragraph_1217.scope .provider .effect .«收集手机号核验» writer = .yes := by
  decide +kernel

theorem phone :
    let s := observe [.«UC公司许可», .«停用关联手机号», .«停用前换绑», .«停用后新机主登录致资料损害»] []
    paragraph_1975.scope .user .ban .«赠借租转售账号或许可他人使用» s = .no ∧
    paragraph_2320.scope .user .ban .«有偿无偿供第三人使用账号或网盘» s = .yes ∧
    paragraph_3357.scope .user .ban .«提供会员账号给他人使用» s = .yes ∧
    paragraph_2529.scope .user .duty .«移动设备累计不超三台含手机最多两台与一台iPad» s = .yes ∧
    paragraph_2508.scope .user .duty .«主动登录按指引解绑» s = .yes ∧
    paragraph_10894.scope .user .permission .«自助解换绑召回密码申诉投诉举报» s = .yes ∧
    paragraph_5935.scope .user .liability .«新机主登录窃取篡改删除资料的损害» s = .no := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.UCIdle
