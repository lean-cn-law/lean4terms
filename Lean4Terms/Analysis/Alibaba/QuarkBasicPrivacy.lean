import Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkBasicPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem privateState :
    let s0 := observe [.«使用无痕模式», .«网页浏览», .«本地识别出夸克相关指令», .«接收分享»] [.«用户同意»]
    paragraph_1738.scope .provider .ban .«本地记录展示搜索浏览历史及Cookie» s0 = .yes ∧
    paragraph_1738.scope .provider .possibility .«仍收设备信息及服务日志» s0 = .yes ∧
    paragraph_1891.scope .provider .effect .«自动收集设备及日志用于识别适配展示与运营» s0 = .yes ∧
    paragraph_2313.scope .provider .ban .«分享浏览记录予第三方广告平台跨平台推荐» s0 = .yes ∧
    paragraph_3957.scope .provider .ban .«上传剪贴板内容» s0 = .no ∧
    paragraph_3957.scope .provider .ban .«收集全部剪贴板» s0 = .yes := by
  decide +kernel

theorem offline :
    let s0 := observe [.«使用扫描工具», .«开启离线扫描», .«iOS网盘播放器», .«启用护眼模式»] []
    paragraph_2717.scope .provider .possibility .«文件图片按提示存云文档» s0 = .no ∧
    paragraph_2717.scope .provider .effect .«仅在本地处理» s0 = .yes ∧
    paragraph_2717.scope .provider .ban .«上传扫描文件图片至云文档» s0 = .yes ∧
    paragraph_3080.scope .provider .ban .«上传面部信息到服务器» s0 = .yes ∧
    paragraph_3080.scope .provider .ban .«用于人脸识别身份核验等无关用途» s0 = .yes := by
  decide +kernel

theorem choice :
    let s0 := observe [.«不愿数据用于训练优化», .«信息权利请求或投诉», .«安全加密», .«严格去标识化», .«履行法定义务必要»] []
    let s1 := observe [.«无法自助注销», .«已撤回授权»] [.«主动注销完成»]
    paragraph_5135.scope .provider .possibility .«部分输入使用等信息用于机器学习训练分析改进模型体验辅助决策» s0 = .unknown ∧
    paragraph_5135.scope .user .permission .«依第八条联系要求撤回训练优化» s0 = .yes ∧
    paragraph_8372.scope .provider .possibility .«可能无法响应改授权请求» s0 = .yes ∧
    paragraph_8372.scope .provider .ban .«继续处理对应个人信息» s0 = .unknown ∧
    paragraph_8886.scope .provider .duty .«及时响应并十五天内回复» s0 = .yes ∧
    paragraph_8372.scope .provider .ban .«继续处理对应个人信息» s1 = .yes ∧
    paragraph_8372.scope .user .effect .«不影响此前获授权处理» s1 = .yes ∧
    paragraph_8635.scope .user .permission .«联系客服申请注销» s1 = .yes ∧
    paragraph_8635.scope .provider .duty .«停止服务» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkBasicPrivacy
