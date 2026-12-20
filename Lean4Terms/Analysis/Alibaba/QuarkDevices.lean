import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Biometrics.Effective20230606H0a64decb.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDevices
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_4090 paragraph_3709 paragraph_280 paragraph_2432 paragraph_8830
   paragraph_4960)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d
  (paragraph_2123 paragraph_1905 paragraph_1425 paragraph_185 paragraph_1287
   paragraph_5664)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1
  (paragraph_2756)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
  (paragraph_2526 paragraph_6266)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Biometrics.Effective20230606H0a64decb
  (paragraph_1011 paragraph_276 paragraph_1268 paragraph_1699 paragraph_1832)
open Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1
  (paragraph_31)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- n earlier removals. d whole days since the latest such removal,
    when there was one. Use a half-open seven-day lookback and an
    ordered history, without assuming anything about successful login. -/
def turnover (first recent restricted : Truth) : Evidence
  | .«换机删除» => .yes
  | .«属于前五次» => first
  | .«第六次及以后» => invert first
  | .«七日窗口已有任意删除» => recent
  | .«七日窗口已有受限删除» => restricted
  | _ => .unknown

def record (n d : Nat) : Evidence :=
  turnover (if n < 5 then .yes else .no)
    (if 0 < n ∧ d < 7 then .yes else .no)
    (if 5 < n ∧ d < 7 then .yes else .no)

def remove (s : Evidence) (view : Reading) :=
  both (paragraph_4090.scope .user .permission .«删除设备» s view)
    (both (paragraph_2123.scope .user .permission .«删除设备» s view)
      (paragraph_2756.scope .user .permission .«删除设备» s view))

def blocked (s : Evidence) (view : Reading) :=
  both (paragraph_4090.scope .user .ban .«删除设备» s view)
    (both (paragraph_2123.scope .user .ban .«删除设备» s view)
      (paragraph_2756.scope .user .ban .«删除设备» s view))

theorem boundary (n d : Nat) :
    (remove (record n d) .fromSixth = .yes ∧ blocked (record n d) .rollingWeek = .yes)
      ↔ n = 5 ∧ d < 7 := by
  unfold record
  split <;> split <;> split <;>
    first
    | omega
    | exact iff_of_false (by decide +kernel) (by omega)
    | exact iff_of_true (by decide +kernel) (by omega)

theorem platforms :
    let mobile := observe [.«移动网盘»] [.«电脑端网盘»]
    let desktop := observe [.«电脑端网盘», .«电脑端网盘设备限制»] [.«移动网盘»]
    remove (record 4 0) .rollingWeek = .yes ∧
    blocked (record 5 6) .fromSixth = .no ∧
    blocked (record 5 6) .rollingWeek = .yes ∧
    remove (record 5 7) .rollingWeek = .yes ∧
    blocked (record 6 6) .fromSixth = .yes ∧
    blocked (record 6 6) .rollingWeek = .yes ∧
    paragraph_2526.scope .user .ban .«超两台手机» mobile = .yes ∧
    paragraph_2526.scope .user .ban .«超一台安卓平板» desktop = .no ∧
    paragraph_1905.scope .user .ban .«累计绑定超过四台两系统合计» mobile = .no ∧
    paragraph_2756.scope .user .ban .«累计绑定超过四台两系统合计» desktop = .yes ∧
    paragraph_1905.scope .provider .effect .«不限制其他产品正常使用» desktop = .yes := by
  decide +kernel

theorem fallback :
    let phone := observe [.«更换设备», .«停用关联手机号», .«停用绑定手机号»,
      .«已换绑», .«终止生物识别服务»] [.«已开通相应登录», .«协议更新»]
    let prior := observe [.«已录他人生物识别信息», .«设备通过生物识别发操作指令»] [.«已禁用或清除»]
    paragraph_1011.scope .user .duty .«重新开通并确认协议» phone = .yes ∧
    paragraph_276.scope .user .permission .«免密码直登加密空间» phone = .no ∧
    paragraph_1268.scope .user .effect .«视为本人意愿» prior = .yes ∧
    paragraph_1699.scope .provider .noDuty .«事先通知» phone = .yes ∧
    paragraph_1832.scope .provider .duty .«公告客户端短信弹窗等通知» phone = .no ∧
    paragraph_3709.scope .user .duty .«主动登录按指引解绑» phone = .yes ∧
    paragraph_6266.scope .user .liability .«新机主登录窃取篡改删除文件致损» phone = .no ∧
    paragraph_1425.scope .user .permission .«手机号或手机扫码登录» phone = .yes := by
  decide +kernel

theorem permissionAndAccess :
    let s := observe [.«既有用户», .«变更日或之后», .«服务取消», .«实质影响用户权义的变更»,
      .«付费服务变动»] [.«仅本次主体变更», .«上传发布违法违约内容»]
    paragraph_31.scope .provider .effect .«不影响已有服务和权益» s = .no ∧
    paragraph_280.scope .provider .duty .«至少提前七日公告或其他合理通知» s = .yes ∧
    paragraph_185.scope .provider .duty .«至少提前七日公告或其他合理通知» s = .unknown ∧
    paragraph_2432.scope .user .permission .«个人不可转让不可撤销非排他使用软件» s = .yes ∧
    paragraph_1287.scope .user .permission .«个人不可转让非排他使用软件» s = .yes ∧
    paragraph_8830.scope .user .effect .«服务使用权立即终止» s = .yes ∧
    paragraph_4960.scope .provider .power
      .«自行判断不预告停止生成传输屏蔽删除暂停许可警示优化训练限服停服等» s = .no ∧
    paragraph_5664.scope .provider .power .«永久删除服务器数据» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkDevices
