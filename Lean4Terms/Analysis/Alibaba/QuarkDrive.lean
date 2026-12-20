import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDrive
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem free :
    let s0 := observe [.«点击第三方分享网盘链接», .«免费网盘», .«超一年未用任一网盘服务», .«已发送通知»] [.«超一年未登录夸克»]
    let s1 := observe [.«免费网盘已冻结», .«冻结一月内», .«登录夸克»] [.«进入网盘界面», .«严重违反网盘协议», .«冻结超一月»]
    let s2 := observe [.«冻结超一月»] [.«指定方式申请解冻»]
    paragraph_1556.scope .user .effect .«视为开通网盘» s0 = .yes ∧
    paragraph_1634.scope .provider .duty .«免费网盘暂冻» s0 = .yes ∧
    paragraph_1634.scope .provider .duty .«依约通知» s0 = .yes ∧
    paragraph_6432.scope .provider .effect .«发送日视为送达» s0 = .yes ∧
    paragraph_1634.scope .provider .duty .«免费延长一月备份» s1 = .yes ∧
    paragraph_1634.scope .user .permission .«申请解冻继续免费使用» s1 = .no ∧
    paragraph_1820.scope .provider .effect .«回收存储容量» s1 = .no ∧
    paragraph_1820.scope .provider .effect .«回收存储容量» s2 = .yes := by
  decide +kernel

theorem quota :
    let s0 := observe [.«因容量调整超额», .«超容量», .«超一年未登录夸克»] [.«免费网盘», .«冻结超一月», .«严重违反网盘协议»]
    let s1 := observe [.«已不符合其他规则»] [.«使用或存储到期», .«超期使用», .«超容量»]
    paragraph_1272.scope .provider .ban .«强制删除已有超额数据» s0 = .yes ∧
    paragraph_1356.scope .provider .duty .«通知超期超容或不符规则» s0 = .yes ∧
    paragraph_1356.scope .provider .power .«限制浏览播放上传下载速率分享等» s0 = .yes ∧
    paragraph_1634.scope .provider .duty .«免费网盘暂冻» s0 = .no ∧
    paragraph_1820.scope .provider .effect .«回收存储容量» s0 = .no ∧
    paragraph_1356.scope .provider .duty .«通知超期超容或不符规则» s1 = .yes ∧
    paragraph_1356.scope .provider .power .«限制浏览播放上传下载速率分享等» s1 = .no := by
  decide +kernel

theorem tools :
    let s0 := observe [.«实现所选工具功能技术必要», .«第三方智能体或自动化程序», .«完成必要安全合规评估»] [.«事先明确书面许可», .«夸克公司书面同意»]
    paragraph_771.scope .provider .ban .«修改编辑传输内容» s0 = .yes ∧
    paragraph_4441.scope .provider .possibility .«仅为优化体验作技术必要格式转换» s0 = .yes ∧
    paragraph_4621.scope .external .ban .«访问调用操作产品服务» s0 = .yes ∧
    paragraph_3051.scope .user .ban .«为用户自动登录代理身份凭据» s0 = .yes ∧
    paragraph_3506.scope .user .ban .«未经同意的广告及垃圾信息» s0 .common .store = .unknown ∧
    paragraph_3451.scope .user .ban .«侵害公司或第三方知产商业秘密等权利内容» s0 .common .store = .yes := by
  decide +kernel

theorem number :
    let s0 := observe [.«停用绑定手机号», .«新机主登录破坏致损», .«已解绑», .«服务取消»] []
    let s1 := observe [.«停用绑定手机号», .«新机主登录破坏致损»] [.«已解绑», .«已换绑», .«已注销»]
    paragraph_6266.scope .user .liability .«新机主登录窃取篡改删除文件致损» s0 = .no ∧
    paragraph_6072.scope .provider .noDuty .«理由或通知» s0 = .yes ∧
    paragraph_6072.scope .user .possibility .«储存信息无法恢复» s0 = .yes ∧
    paragraph_6266.scope .user .liability .«新机主登录窃取篡改删除文件致损» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDrive
