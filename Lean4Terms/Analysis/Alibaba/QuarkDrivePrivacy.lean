import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDrivePrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem agent :
    let s0 := observe [.«部署使用网盘技能», .«代理调用命令行», .«支持自定义或编辑调用规则»] [.«向命令行传递提问»]
    let s1 := observe [.«部署使用网盘技能», .«代理调用命令行»] [.«支持自定义或编辑调用规则»]
    paragraph_3073.scope .user .permission .«配置不传提问» s0 = .yes ∧
    paragraph_3073.scope .provider .effect .«提问不是命令执行必需信息» s0 = .yes ∧
    paragraph_3073.scope .provider .possibility .«经命令行收集当前提问» s0 = .no ∧
    paragraph_3073.scope .provider .possibility .«经命令行收集会话源设备环境工作目录等质量信息» s0 = .yes ∧
    paragraph_3073.scope .provider .ban .«将质量信息用于具体网盘命令执行或分析排错改进外用途» s0 = .yes ∧
    paragraph_3073.scope .user .permission .«配置不传提问» s1 = .no ∧
    paragraph_3073.scope .provider .possibility .«经命令行收集当前提问» s1 = .unknown := by
  decide +kernel

theorem copy :
    let s0 := observe [.«请求副本», .«符合相关法律要求», .«已登录», .«信息权利请求或投诉»] [.«技术可行», .«主动注销完成»]
    let s1 := observe [.«请求副本», .«技术可行», .«符合相关法律要求», .«多次超出合理限度»] []
    paragraph_9097.scope .user .claim .«获取个人信息副本» s0 = .yes ∧
    paragraph_9097.scope .provider .duty .«提供个人信息副本» s0 = .no ∧
    paragraph_9969.scope .user .permission .«设置下客服咨询注销» s0 = .yes ∧
    paragraph_10002.scope .provider .duty .«停止服务» s0 = .no ∧
    paragraph_10143.scope .provider .duty .«十五天内答复» s0 = .yes ∧
    paragraph_9097.scope .provider .duty .«提供个人信息副本» s1 = .yes ∧
    paragraph_10336.scope .provider .power .«酌收费用» s1 = .yes := by
  decide +kernel

theorem access :
    let s0 := observe [.«取消媒体影音读写权限», .«使用隐私空间», .«安卓应用», .«备份应用»] []
    paragraph_1414.scope .user .effect .«无法继续上传下载但不影响不依赖功能» s0 = .yes ∧
    paragraph_2550.scope .user .possibility .«无法继续播放阅读» s0 = .yes ∧
    paragraph_1582.scope .provider .effect .«收集单独访问密码» s0 = .yes ∧
    paragraph_1582.scope .provider .ban .«收集存储指纹生物信息» s0 = .yes ∧
    paragraph_6271.scope .provider .ban .«上传应用列表» s0 = .yes := by
  decide +kernel

theorem record :
    let s0 := observe [.«使用录音纪要», .«使用AI视频总结», .«iOS网盘播放器», .«启用护眼模式»] [.«另行同意», .«实现功能所必需»]
    paragraph_2223.scope .provider .effect .«加密上传音频至服务端识别转写分析摘要» s0 = .yes ∧
    paragraph_2223.scope .provider .ban .«超出功能所需处理音频» s0 = .yes ∧
    paragraph_2391.scope .provider .ban .«提取人脸场景等生物特征或敏感信息» s0 = .yes ∧
    paragraph_2805.scope .provider .ban .«上传面部信息到服务器» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDrivePrivacy
