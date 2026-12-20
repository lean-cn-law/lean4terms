import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Personal.Effective20230707H5e03c134.Agreement
import Lean4Terms.Corporations.Alibaba.AliyunDrive.CN.Services.Observed20261219Hff0f6fac.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingDrive
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Personal.Effective20230707H5e03c134
  (paragraph_1230 paragraph_1404 paragraph_1480 paragraph_1715)
open Lean4Terms.Corporations.Alibaba.AliyunDrive.CN.Services.Observed20261219Hff0f6fac
  (paragraph_1526 paragraph_163 paragraph_903 paragraph_2606 paragraph_8739
   paragraph_2520 paragraph_2317 paragraph_5575)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_3514 paragraph_15072 paragraph_7615 paragraph_10168)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The checkboxes are separate observations. A duty to create and link
    is distinct from both a completed registration and a compliant one. -/
theorem beforeBinding :
    let s := observe [.«勾选同意个人版协议», .«拟勾选个人版协议», .«注册云盘»]
      [.«该手机号已注册云盘», .«已接受云盘协议及隐私政策»]
    paragraph_1230.scope .provider .duty .«免费创建云盘账号» s = .yes ∧
    paragraph_1230.scope .user .duty .«事先阅读并同意云盘协议及隐私政策» s = .yes ∧
    paragraph_1404.scope .provider .duty .«绑定云盘账号» s = .no ∧
    paragraph_1526.scope .user .duty .«阅读并勾选云盘协议及隐私政策» s = .yes ∧
    paragraph_1526.scope .provider .effect .«自动分配云盘账号» s = .unknown ∧
    paragraph_163.scope .user .effect .«视为已阅读理解接受且协议生效» s = .unknown := by decide +kernel

theorem alreadyRegistered :
    let s := observe [.«勾选同意个人版协议», .«该手机号已注册云盘», .«已注册使用任一形式»,
      .«个人域服务», .«个人版服务»] [.«已绑定云盘»]
    paragraph_1230.scope .provider .duty .«免费创建云盘账号» s = .no ∧
    paragraph_1404.scope .provider .duty .«绑定云盘账号» s = .yes ∧
    paragraph_1480.scope .user .permission .«直接备份至云盘» s = .no ∧
    paragraph_903.scope .user .permission .«同一账号使用其他形式» s = .yes ∧
    paragraph_3514.scope .user .permission .«将收发文件资料存入实际提供的免费空间» s = .yes := by
  decide +kernel

def freePath (login page : Truth) : Evidence
  | .«已解绑云盘» | .«免费云盘服务» | .«已依闲置条款冻结» | .«有已存文件»
  | .«冻结后一个月内» | .«依指定方式申请解冻» | .«个人版服务» => .yes
  | .«已绑定云盘» | .«冻结超过一个月» | .«符合相关终止条件» => .no
  | .«登录云盘» => login
  | .«进入云盘服务界面» => page
  | _ => .unknown

theorem routeOnly (login page : Truth) :
    let s := freePath login page
    paragraph_1715.scope .user .effect .«失去钉钉直接备份读取路径» s = .yes ∧
    paragraph_1480.scope .user .permission .«直接备份至云盘» s = .no ∧
    paragraph_2606.scope .provider .duty .«免费延长一个月备份» s = .yes ∧
    paragraph_2606.scope .user .permission .«恢复使用免费服务» s = both login page := by
  cases login <;> cases page <;> decide +kernel

theorem frozenAfterExit :
    let s := observe [.«已解绑云盘», .«免费云盘服务», .«云盘超一年未登录», .«平台已发出通知»,
      .«冻结超过一个月»] [.«依指定方式申请解冻», .«符合相关终止条件», .«超一年未用任何云盘服务»]
    paragraph_1715.scope .user .effect .«失去个人版直接使用云盘路径» s = .yes ∧
    paragraph_8739.scope .provider .effect .«发出之日视为送达或生效» s = .yes ∧
    paragraph_15072.scope .provider .effect .«发送日起七天内视为送达或生效» s = .yes ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s .jointIdle = .no ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s .separateIdle = .yes ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s = .yes ∧
    paragraph_2606.scope .provider .effect .«文件丢失与数据清空» s = .unknown := by decide +kernel

theorem accountAndStorage :
    let s := observe [.«手机注册钉钉账号», .«连续超过十二个月未登录钉钉», .«无组织身份个人»,
      .«已解绑云盘», .«免费云盘服务»] [.«云盘超一年未登录», .«超一年未用任何云盘服务»,
        .«冻结超过一个月», .«符合相关终止条件»]
    paragraph_7615.scope .provider .power .«回收钉钉账号» s = .yes ∧
    paragraph_10168.scope .provider .power .«删除账号相关内容信息» s = .unknown ∧
    paragraph_1715.scope .user .effect .«失去钉钉直接备份读取路径» s = .yes ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s .separateIdle = .no ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s = .no := by decide +kernel

theorem otherGrounds :
    let s := observe [.«已解绑云盘», .«云盘调整容量», .«已有数据超调整后容量», .«使用超容»,
      .«免费云盘服务», .«符合相关终止条件»] [.«合理期限未及时处理超容», .«冻结超过一个月»]
    paragraph_1715.scope .user .effect .«失去个人版直接使用云盘路径» s = .yes ∧
    paragraph_2520.scope .provider .ban .«因容量调整强删既有超额数据» s = .yes ∧
    paragraph_2317.scope .provider .power .«限制浏览播放传输分享或冻结» s = .yes ∧
    paragraph_5575.scope .provider .power .«限制浏览播放或下载速率» s = .no ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s = .yes := by decide +kernel

/-- Proposed extra safeguard for the expired-window ground only. When a
    DingTalk link is lost, verify a separate channel. Under either link
    state, require a usable window. Keep a separate termination ground. -/
def opportunity (s : Evidence) (direct full : Truth) :=
  both full (either direct (invert (paragraph_1715.scope .user .effect .«失去个人版直接使用云盘路径» s)))

def afterWindow (s : Evidence) (direct full : Truth) :=
  both (paragraph_2606.scope .provider .power .«回收存储容量» s)
    (either (s .«符合相关终止条件») (opportunity s direct full))

theorem guardOnly (s : Evidence) (direct full : Truth) :
    let current := paragraph_2606.scope .provider .power .«回收存储容量» s
    (afterWindow s direct full = .yes ↔ current = .yes ∧
      (s .«符合相关终止条件» = .yes ∨ opportunity s direct full = .yes)) := by
  unfold afterWindow
  cases paragraph_2606.scope .provider .power .«回收存储容量» s <;>
    cases s .«符合相关终止条件» <;> cases opportunity s direct full <;> decide +kernel

theorem priceOfGuard :
    let missed := observe [.«已解绑云盘», .«免费云盘服务», .«冻结超过一个月»]
      [.«依指定方式申请解冻», .«符合相关终止条件»]
    let answered := observe [.«已解绑云盘», .«免费云盘服务», .«冻结超过一个月», .«依指定方式申请解冻»]
      [.«符合相关终止条件»]
    let other := observe [.«已解绑云盘», .«免费云盘服务», .«符合相关终止条件»] []
    paragraph_2606.scope .provider .power .«回收存储容量» missed = .yes ∧
    afterWindow missed .no .yes = .no ∧ afterWindow missed .yes .no = .no ∧
    afterWindow missed .unknown .yes = .unknown ∧ afterWindow missed .yes .yes = .yes ∧
    afterWindow answered .yes .yes = .no ∧ afterWindow other .no .no = .yes := by decide +kernel

/-- A concrete access failure does not assume a completed application.
    The later observation is a different time, after a full month. -/
theorem accessFailure :
    let early := observe [.«已解绑云盘», .«免费云盘服务», .«已依闲置条款冻结», .«冻结后一个月内»]
      [.«登录云盘», .«进入云盘服务界面», .«依指定方式申请解冻», .«冻结超过一个月», .«符合相关终止条件»]
    let later := observe [.«已解绑云盘», .«免费云盘服务», .«已依闲置条款冻结», .«冻结超过一个月»]
      [.«登录云盘», .«进入云盘服务界面», .«依指定方式申请解冻», .«符合相关终止条件»]
    paragraph_1715.scope .user .effect .«失去钉钉直接备份读取路径» early = .yes ∧
    paragraph_2606.scope .user .permission .«恢复使用免费服务» early = .no ∧
    paragraph_2606.scope .provider .power .«回收存储容量» early = .no ∧
    paragraph_2606.scope .provider .power .«回收存储容量» later = .yes ∧
    afterWindow later .no .no = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.DingDrive
