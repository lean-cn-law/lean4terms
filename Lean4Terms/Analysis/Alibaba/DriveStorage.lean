import Lean4Terms.Corporations.Alibaba.AliyunDrive.CN.Services.Observed20261219Hff0f6fac.Agreement

namespace Lean4Terms.Analysis.Alibaba.DriveStorage
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliyunDrive.CN.Services.Observed20261219Hff0f6fac

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem independentLicense :
    let s0 := observe [.«仅作备份», .«制作备份», .«属前款平台权利»] [.«云盘书面授权»]
    let s1 := observe [.«用户自行上传下载保存制作复制分享的数据»] []
    paragraph_1080.scope .user .permission .«制作一个软件副本» s0 = .yes ∧
    paragraph_1080.scope .user .duty .«在备份中保留全部著作权信息» s0 = .yes ∧
    paragraph_6176.scope .user .ban .«出租出借出售散布复制修改转载汇编发表出版» s0 .common .allow = .yes ∧
    paragraph_6003.scope .group .effect .«云盘产品技术数据等相关权利归公司或关联方» s1 = .no := by
  decide +kernel

theorem transferRestrictions :
    let s0 := observe [.«法律规定», .«云盘同意»] [.«账户相关财产权益»]
    let s1 := observe [.«司法裁定»] [.«账户相关财产权益», .«云盘同意»]
    let s2 := observe [.«账户相关财产权益»] []
    paragraph_1917.scope .user .ban .«转让赠与继承账号密码» s0 = .no ∧
    paragraph_1796.scope .user .ban .«转让云盘账号供他人使用» s0 = .yes ∧
    paragraph_1917.scope .user .ban .«转让赠与继承账号密码» s1 = .yes ∧
    paragraph_1917.scope .user .ban .«转让赠与继承账号密码» s2 = .no ∧
    paragraph_1917.scope .user .permission .«转让赠与继承账号密码» s2 = .unknown := by
  decide +kernel

theorem storedButConstrained :
    let s0 := observe [.«云盘调整容量», .«已有数据超调整后容量», .«使用超容»] [.«合理期限未及时处理超容»]
    let s1 := observe [.«使用超容», .«合理期限未及时处理超容»] []
    let s2 := observe [.«已不符合规则»] [.«使用超容», .«超期使用»]
    paragraph_2520.scope .provider .ban .«因容量调整强删既有超额数据» s0 = .yes ∧
    paragraph_2317.scope .provider .duty .«弹窗站内信等通知» s0 = .yes ∧
    paragraph_2317.scope .provider .power .«限制浏览播放传输分享或冻结» s0 = .yes ∧
    paragraph_5575.scope .provider .power .«限制浏览播放或下载速率» s0 = .no ∧
    paragraph_5575.scope .provider .power .«限制浏览播放或下载速率» s1 = .yes ∧
    paragraph_2317.scope .provider .duty .«弹窗站内信等通知» s2 = .yes ∧
    paragraph_2317.scope .provider .power .«限制浏览播放传输分享或冻结» s2 = .no := by
  decide +kernel

theorem freeAfterCancellation :
    let s0 := observe [.«取消收费服务成功», .«使用超容»] []
    let s1 := observe [.«免费云盘服务», .«超一年未用任何云盘服务»] [.«云盘超一年未登录», .«从未使用过云盘服务»]
    paragraph_5236.scope .user .effect .«仅可使用免费服务» s0 = .yes ∧
    paragraph_5236.scope .user .duty .«自行依规处理超额内容» s0 = .yes ∧
    paragraph_5575.scope .user .duty .«及时付费转收费服务或移除超量内容后继续免费» s0 = .yes ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s0 .separateIdle = .unknown ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s1 .separateIdle = .yes ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s1 .jointIdle = .no ∧
    paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s1 .neverUsed = .no := by
  decide +kernel

theorem remedyWindow :
    let s0 := observe
      [.«免费云盘服务», .«已依闲置条款冻结», .«有已存文件», .«冻结后一个月内», .«登录云盘», .«进入云盘服务界面», .«依指定方式申请解冻»]
      [.«符合相关终止条件», .«冻结超过一个月»]
    let s1 := observe [.«免费云盘服务», .«冻结超过一个月», .«依指定方式申请解冻»] [.«符合相关终止条件»]
    let s2 := observe [.«免费云盘服务», .«冻结超过一个月»] [.«依指定方式申请解冻», .«符合相关终止条件»]
    let s3 := observe [.«实际回收存储容量»] []
    paragraph_2606.scope .provider .duty .«免费延长一个月备份» s0 = .yes ∧
    paragraph_2606.scope .user .permission .«恢复使用免费服务» s0 = .yes ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s0 = .no ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s1 = .no ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s2 = .yes ∧
    paragraph_2606.scope .provider .effect .«文件丢失与数据清空» s2 = .unknown ∧
    paragraph_2606.scope .provider .effect .«文件丢失与数据清空» s3 = .yes := by
  decide +kernel

theorem independentTermination :
    let s0 := observe
      [.«免费云盘服务», .«符合相关终止条件», .«冻结后一个月内», .«登录云盘», .«已依闲置条款冻结», .«进入云盘服务界面», .«依指定方式申请解冻»]
      []
    let s1 := observe [.«违反第四条»] []
    paragraph_2606.scope .user .permission .«恢复使用免费服务» s0 = .yes ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s0 = .yes ∧
    paragraph_7390.scope .provider .power .«立即中止或终止部分或全部服务» s1 = .yes ∧
    paragraph_2606.scope .provider .power .«回收存储容量» s1 = .unknown := by
  decide +kernel

theorem handlingRisk :
    let s0 := observe [.«通过第三方软件或技术手段»] [.«使用未经许可技术手段»]
    paragraph_3449.scope .user .ban .«虚假诈骗有害隐私骚扰粗俗等信息» s0 .common .store = .yes ∧
    paragraph_4502.scope .user .ban .«获取并公开传播下载地址使他人据以下载» s0 = .yes ∧
    paragraph_4580.scope .user .ban .«在非官方且未经授权客户端进行文件下载» s0 .separateDownload = .yes ∧
    paragraph_4580.scope .user .ban .«在非官方且未经授权客户端进行文件下载» s0 .commonMethod = .no ∧
    paragraph_4580.scope .user .ban .«获取文件下载地址» s0 = .no := by
  decide +kernel

theorem allegationAndRemedy :
    let s0 := observe [.«收到违约举报»] [.«违约属实»]
    let s1 := observe [.«收到侵权通知», .«被屏蔽», .«认为未侵权»] []
    paragraph_8429.scope .provider .power .«不经通知删除屏蔽限制暂停终止账号与服务或追责» s0 .reportSuffices = .yes ∧
    paragraph_8429.scope .provider .power .«不经通知删除屏蔽限制暂停终止账号与服务或追责» s0 .violationRequired = .no ∧
    paragraph_6827.scope .user .duty .«立即删除或禁访侵权内容» s1 = .yes ∧
    paragraph_6827.scope .user .permission .«提交书面反通知要求恢复内容或链接» s1 = .yes ∧
    paragraph_6827.scope .provider .duty .«恢复被删除内容» s1 = .unknown ∧
    paragraph_6976.scope .provider .duty .«依法尽快处理» s1 = .unknown := by
  decide +kernel

theorem lawException :
    let s0 := observe [.«使用或不能使用产品服务致损», .«法律明确规定»] []
    let s1 := observe [.«使用或不能使用产品服务致损»] [.«法律明确规定»]
    let s2 := observe [.«维护致收费服务在合理时间内中止», .«法律明确规定»] []
    paragraph_7979.scope .provider .disclaimer .«包括资料灭失在内的损害» s0 = .no ∧
    paragraph_7979.scope .provider .disclaimer .«包括资料灭失在内的损害» s1 = .yes ∧
    paragraph_7208.scope .provider .disclaimer .«维护中止责任» s2 = .no ∧
    paragraph_7208.scope .provider .duty .«事先在官网公告» s2 = .yes := by
  decide +kernel


/-- The two forms of activity are observed separately. A login might
    itself count as activity in some implementations. -/
def inactivity (l u : Truth) : Evidence
  | .«免费云盘服务» => .yes
  | .«云盘超一年未登录» => l
  | .«超一年未用任何云盘服务» => u
  | _ => .unknown

theorem exactIdle (l u : Truth) :
    let s := inactivity l u
    let eitherIdle := paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s .separateIdle
    let bothIdle := paragraph_2606.scope .provider .power .«暂时冻结云盘服务» s .jointIdle
    (eitherIdle ≠ bothIdle ↔ l ≠ u) ∧
    paragraph_2606.scope .provider .duty .«依约发送闲置通知» s .separateIdle = eitherIdle ∧
    paragraph_2606.scope .provider .duty .«依约发送闲置通知» s .jointIdle = bothIdle := by
  cases l <;> cases u <;> decide +kernel

/-- Evaluated at the proposed recovery time. The application flag records
    a qualifying application, not a request through some other channel. -/
def recoveryLog (other past applied : Truth) : Evidence
  | .«免费云盘服务» => .yes
  | .«符合相关终止条件» => other
  | .«冻结超过一个月» => past
  | .«依指定方式申请解冻» => applied
  | _ => .unknown

theorem exactGrounds (other past applied : Truth) :
    let s := recoveryLog other past applied
    let power := paragraph_2606.scope .provider .power .«回收存储容量» s
    (power = .yes ↔ other = .yes ∨ past = .yes ∧ applied = .no) ∧
    (power = .no ↔ other = .no ∧ (past = .no ∨ applied = .yes)) := by
  cases other <;> cases past <;> cases applied <;> decide +kernel

/-- Distinguish a logged reason from an established outcome. -/
theorem unresolvedTermination :
    let s := recoveryLog .unknown .no .yes
    paragraph_2606.scope .provider .power .«回收存储容量» s = .unknown ∧
    paragraph_2606.scope .provider .effect .«文件丢失与数据清空» s = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DriveStorage
