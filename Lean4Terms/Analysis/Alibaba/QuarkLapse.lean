import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.DriveReference.Effective20230606H94605c5f.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkLapse
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_3709 paragraph_3364)
open Lean4Terms.Corporations.Alibaba.Quark.CN.DriveReference.Effective20230606H94605c5f
  (paragraph_2108)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d
  (paragraph_1753)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
  (paragraph_1634 paragraph_1556 paragraph_6432 paragraph_1820 paragraph_1272
   paragraph_1356 paragraph_6072)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1
  (paragraph_1864 paragraph_1784 paragraph_2050 paragraph_6843)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Same user and same account, a free drive. The endpoint fragments
    are compared as alternatives, without imposing cross-version priority. -/
def activity (direct other : Truth) : Evidence
  | .«连续六月未用夸克账号» => direct
  | .«连续六月未以认可其他方式登录» => other
  | _ => .unknown

def idle (s : Evidence) (view : Reading) :=
  both (paragraph_3709.scope .provider .power .«注销闲置账号» s view)
    (both (paragraph_2108.scope .provider .power .«注销闲置账号» s view)
      (paragraph_1753.scope .provider .power .«注销闲置账号» s view))

theorem routes (a b : Truth) :
    idle (activity a b) .anyIdle = either a b ∧
    idle (activity a b) .neitherActive = both a b := by
  cases a <;> cases b <;> decide +kernel

theorem assets :
    let sub := observe [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录», .«关联会员资产»]
      [.«待处理交易», .«账号有余额», .«关联理财产品», .«免费网盘», .«闲置账号已注销»]
    let fund := observe [.«关联理财产品»] [.«待处理交易», .«账号有余额», .«关联会员资产»]
    let order := observe [.«待处理交易»] []
    idle sub .neitherActive = .yes ∧
    paragraph_3364.scope .provider .effect .«账号关联全部登录使用服务的会员状态和资产» sub = .yes ∧
    paragraph_1753.scope .provider .duty .«合理范围协助处理» sub = .yes ∧
    paragraph_3709.scope .provider .duty .«合理范围协助处理» sub = .no ∧
    paragraph_2108.scope .provider .duty .«合理范围协助处理» fund = .yes ∧
    paragraph_1753.scope .provider .duty .«合理范围协助处理» fund = .no ∧
    paragraph_1753.scope .provider .duty .«合理范围协助处理» order = .yes ∧
    paragraph_3709.scope .provider .duty .«合理范围协助处理» order = .yes ∧
    paragraph_3709.scope .user .effect .«不能凭原登录名登录使用» sub = .no ∧
    paragraph_1634.scope .provider .duty .«免费网盘暂冻» sub = .no ∧
    paragraph_1864.scope .provider .duty .«免费网盘暂冻» sub = .no := by decide +kernel

theorem clocks :
    let start := observe [.«点击第三方分享网盘链接»] []
    let middle := observe [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录», .«免费网盘»]
      [.«超一年未登录夸克», .«超一年未用任一网盘服务»]
    let late := observe [.«免费网盘», .«超一年未用任一网盘服务», .«已发送通知»]
      [.«超一年未登录夸克»]
    paragraph_1556.scope .user .effect .«视为开通网盘» start = .yes ∧
    paragraph_1784.scope .user .effect .«视为成为网盘用户» start = .yes ∧
    idle middle .neitherActive = .yes ∧
    paragraph_1634.scope .provider .duty .«免费网盘暂冻» middle = .no ∧
    paragraph_1634.scope .provider .duty .«免费网盘暂冻» late = .yes ∧
    paragraph_1864.scope .provider .duty .«依约通知» late = .yes ∧
    paragraph_6432.scope .provider .effect .«发送日视为送达» late = .yes := by decide +kernel

/-- The account may have been retired long before the user tries
    to reach the drive. A successful request is a separate event. -/
def attempt (gone : Truth) : Evidence
  | .«免费网盘已冻结» | .«冻结一月内» => .yes
  | .«闲置账号已注销» => gone
  | .«登录夸克» | .«进入网盘界面» => invert gone
  | _ => .unknown

def window (gone : Truth) :=
  let s := attempt gone
  both (paragraph_1634.scope .provider .duty .«免费延长一月备份» s)
    (both (paragraph_1864.scope .user .permission .«申请解冻继续免费使用» s)
      (invert (paragraph_2108.scope .user .effect .«不能凭原登录名登录使用» s)))

theorem access (gone : Truth) : window gone = invert gone := by
  cases gone <;> decide +kernel

/-- Draft: pause idle reclamation until a full accessible window is
    documented. Keep the serious-breach ground independent. -/
def reclaim (breach requested : Truth) :=
  let s : Evidence := fun
    | .«冻结超一月» => .yes
    | .«严重违反网盘协议» => breach
    | .«指定方式申请解冻» => requested
    | _ => .unknown
  both (paragraph_1820.scope .provider .effect .«回收存储容量» s)
    (paragraph_2050.scope .provider .effect .«回收存储容量» s)

def revised (breach requested full : Truth) :=
  both (reclaim breach requested) (either breach full)

theorem protection (requested full : Truth) :
    revised .no requested .no = .no ∧
    revised .no requested .yes = reclaim .no requested ∧
    revised .yes requested full = .yes ∧
    revised .no .no full = full ∧ revised .no .yes full = .no := by
  cases requested <;> cases full <;> decide +kernel

theorem sequence :
    let s := observe [.«因容量调整超额», .«超容量»] [.«服务终止», .«服务取消»]
    let ended := observe [.«服务终止»] [.«因容量调整超额»]
    window .yes = .no ∧ window .no = .yes ∧
    reclaim .no .no = .yes ∧ revised .no .no .no = .no ∧
    revised .no .no .unknown = .unknown ∧
    paragraph_1272.scope .provider .ban .«强制删除已有超额数据» s = .yes ∧
    paragraph_1356.scope .provider .power .«限制浏览播放上传下载速率分享等» s = .yes ∧
    paragraph_6843.scope .user .possibility .«资产消失无法恢复» s = .no ∧
    paragraph_1272.scope .provider .ban .«强制删除已有超额数据» ended = .no ∧
    paragraph_6072.scope .provider .noDuty .«理由或通知» ended = .yes ∧
    paragraph_6843.scope .user .possibility .«资产消失无法恢复» ended = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkLapse
