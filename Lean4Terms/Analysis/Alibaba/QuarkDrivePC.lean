import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDrivePC
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem principals :
    let s0 := observe [.«使用网盘», .«使用录音纪要», .«使用智能搜索», .«使用视频总结课件服务», .«网盘知识问答»] [.«用户授权», .«用户指令»]
    let s1 := observe [.«用户授权», .«使用文档总结», .«用户指令», .«网盘知识问答»] []
    paragraph_855.scope .user .effect .«视为同意遵守相应规则» s0 = .yes ∧
    paragraph_5644.scope .provider .effect .«读取视频特征并输出总结课件导图等» s0 = .no ∧
    paragraph_5782.scope .provider .effect .«处理音频声纹仅区分说话人并显示» s0 = .no ∧
    paragraph_5782.scope .provider .ban .«声纹关联身份信息» s0 = .yes ∧
    paragraph_5944.scope .provider .ban .«读取存储个人和隐私信息» s0 = .yes ∧
    paragraph_6219.scope .provider .effect .«持续追踪链接及整理相簿证件发票等» s0 = .no ∧
    paragraph_6083.scope .provider .effect .«读取文档文本图像等输出摘要大纲导图等» s1 = .yes ∧
    paragraph_6219.scope .provider .effect .«持续追踪链接及整理相簿证件发票等» s1 = .yes := by
  decide +kernel

theorem computers :
    let s0 := observe [.«电脑端网盘», .«换机删除», .«第六次及以后», .«七日窗口已有任意删除»] [.«七日窗口已有受限删除», .«属于前五次»]
    paragraph_2756.scope .user .ban .«累计绑定超过四台两系统合计» s0 = .yes ∧
    paragraph_2756.scope .user .permission .«删除设备» s0 .fromSixth = .yes ∧
    paragraph_2756.scope .user .ban .«删除设备» s0 .rollingWeek = .yes := by
  decide +kernel

theorem storage :
    let s0 := observe [.«免费网盘», .«超一年未登录夸克», .«服务终止»] [.«超一年未用任一网盘服务»]
    let s1 := observe [.«免费网盘已冻结», .«冻结一月内», .«登录夸克», .«进入网盘界面», .«指定方式申请解冻»] [.«严重违反网盘协议»]
    paragraph_1864.scope .provider .duty .«免费网盘暂冻» s0 = .yes ∧
    paragraph_6843.scope .user .possibility .«资产消失无法恢复» s0 = .yes ∧
    paragraph_1864.scope .user .permission .«申请解冻继续免费使用» s1 = .yes ∧
    paragraph_2050.scope .provider .effect .«回收存储容量» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDrivePC
