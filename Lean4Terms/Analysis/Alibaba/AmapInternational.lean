import Lean4Terms.Corporations.Alibaba.Amap.US.OpenPlatform.Updated20261028H5fb1b971.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapInternational
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.US.OpenPlatform.Updated20261028H5fb1b971

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem naturalUser :
    let s0 := observe [.«达居住国法定年龄», .«有约束客户的法定权限», .«访问平台»] [.«声明方为组织», .«居住地或访问地等适用法禁止»]
    let s1 := observe [.«声明方为组织»] []
    paragraph_3168.scope .parties .effect .«协议生效» s0 = .yes ∧
    paragraph_3616.scope .user .ban .«接受或访问使用服务» s0 = .no ∧
    paragraph_3674.scope .user .ban .«接受或访问使用服务» s0 = .no ∧
    paragraph_3743.scope .user .ban .«接受或访问使用服务» s0 = .no ∧
    paragraph_27044.scope .parties .duty .«保证依法成立且存续良好» s0 .allCustomers = .yes ∧
    paragraph_27044.scope .parties .duty .«保证依法成立且存续良好» s0 .entityWarranties = .no ∧
    paragraph_27146.scope .parties .duty .«保证具有签署履行全部公司授权» s0 .allCustomers = .yes ∧
    paragraph_27146.scope .parties .duty .«保证具有签署履行全部公司授权» s0 .entityWarranties = .no ∧
    paragraph_17159.scope .provider .possibility .«部分地区不可用或无法访问» s0 = .yes ∧
    paragraph_27044.scope .parties .duty .«保证依法成立且存续良好» s1 .entityWarranties = .yes := by
  decide +kernel

theorem projection :
    let s0 := observe [.«仅将移动屏幕投射车载显示», .«依约合规», .«已付适用费用», .«协议期限内»] [.«另有书面协议允许»]
    let s1 := observe [.«另有书面协议允许», .«集成车载设备»] []
    paragraph_5680.scope .user .permission .«仅为开发应用并集成SDK及接口使用» s0 = .yes ∧
    paragraph_5814.scope .user .permission .«直接间接向最终用户提供分发客户应用» s0 = .yes ∧
    paragraph_6993.scope .user .ban .«销售转售分许可转让分发服务» s0 .common .allow = .yes ∧
    paragraph_9114.scope .provider .effect .«单纯投屏不算集成» s0 = .yes ∧
    paragraph_9114.scope .user .ban .«集成进车辆或组件含陆空载人无人系统» s0 = .no ∧
    paragraph_9693.scope .user .ban .«用于或关联车辆自动控制系统功能» s0 = .yes ∧
    paragraph_10157.scope .user .ban .«用于机器学习或人工智能优化训练含数据外推» s0 = .yes ∧
    paragraph_9114.scope .user .ban .«集成进车辆或组件含陆空载人无人系统» s1 = .no ∧
    paragraph_7093.scope .user .ban .«为高风险活动访问使用» s1 = .yes ∧
    paragraph_7767.scope .user .ban .«在平台服务外缓存存储公司内容» s1 = .yes := by
  decide +kernel

theorem orders :
    let s0 := observe [.«提前三十天书面通知», .«不致不合理干扰», .«相关费用到期后三年内», .«检查确认少付», .«开展检查», .«逾期欠款»] []
    let s1 := observe [.«开展检查»] [.«检查确认少付», .«相关费用到期后三年内»]
    paragraph_19224.scope .provider .permission .«到场检查记录» s0 = .yes ∧
    paragraph_19224.scope .provider .liability .«承担检查费用» s0 = .no ∧
    paragraph_19224.scope .user .duty .«检查结束三十日内补差额利息及检查成本» s0 = .yes ∧
    paragraph_18411.scope .provider .power .«暂停服务» s0 = .yes ∧
    paragraph_19224.scope .provider .permission .«到场检查记录» s1 = .no ∧
    paragraph_19224.scope .provider .liability .«承担检查费用» s1 = .yes := by
  decide +kernel

theorem transferRule :
    let s0 := observe [.«依约合规», .«在应用使用服务», .«服务取得且匿名并聚合», .«法律允许», .«为改进优化服务»] [.«单独附件或协议允许»]
    let s1 := observe [.«单独附件或协议允许», .«同意转移个人数据», .«最终用户数据处理冲突», .«协议文件冲突»] []
    paragraph_13031.scope .user .ban .«直接或经应用向公司传输最终用户个人数据» s0 = .yes ∧
    paragraph_13805.scope .user .duty .«遵守隐私法并落实安全保护含有效传输告知» s0 = .yes ∧
    paragraph_14471.scope .group .effect .«本协议不限制公司及关联方统计使用地理数据» s0 = .yes ∧
    paragraph_13031.scope .user .ban .«直接或经应用向公司传输最终用户个人数据» s1 = .no ∧
    paragraph_13031.scope .provider .priority .«数据处理协议优先» s1 = .yes ∧
    paragraph_35669.scope .provider .priority .«本协议先于链接条款» s1 = .yes := by
  decide +kernel

theorem partialExit :
    let s0 := observe [.«部分订阅届满或终止», .«部分订阅终止», .«订阅或协议届满终止», .«未花充值款»] [.«协议届满或终止», .«提前三个月书面通知»]
    let s1 := observe [.«协议届满或终止», .«订阅或协议届满终止», .«提前三个月书面通知»] [.«未花充值款»]
    paragraph_25137.scope .parties .power .«随时终止协议或部分订阅» s0 = .no ∧
    paragraph_25666.scope .user .effect .«相应许可立即自动终止并失去访问» s0 = .yes ∧
    paragraph_25666.scope .parties .effect .«未终止订阅及本协议继续适用» s0 = .yes ∧
    paragraph_26209.scope .user .duty .«三十日内停用停发终止服务及相关标志» s0 = .yes ∧
    paragraph_26442.scope .user .duty .«三十日内卸载删除销毁全部相关软件备份及公司提供的其他材料» s0 = .yes ∧
    paragraph_26577.scope .provider .noDuty .«退还此前付款» s0 = .no ∧
    paragraph_25137.scope .parties .power .«随时终止协议或部分订阅» s1 = .yes ∧
    paragraph_26577.scope .provider .noDuty .«退还此前付款» s1 = .yes ∧
    paragraph_35168.scope .parties .effect .«许可限制数据费用记录审计产权反馈保密终止后果免责赔偿责任杂项定义存续» s1 = .yes := by
  decide +kernel

theorem rightsClaim :
    let s0 := observe
      [.«第三方指控公司依约服务侵犯其知识产权», .«赔偿程序条件满足», .«适用本条索赔», .«基于应用», .«完全基于服务»]
      [.«第十一点五条例外», .«因索赔最终裁给», .«赔偿方事先书面同意»]
    let s1 := observe [.«基于应用», .«第十一点五条例外», .«第三方指控公司依约服务侵犯其知识产权»] [.«完全基于服务»]
    paragraph_29289.scope .provider .duty .«为客户及关联方抗辩» s0 = .yes ∧
    paragraph_29536.scope .provider .duty .«赔付并使免受最终裁给的损害律师费成本» s0 = .no ∧
    paragraph_30000.scope .parties .ban .«受偿方和解或认责» s0 = .yes ∧
    paragraph_30000.scope .parties .permission .«受偿方自费选律师监督参与» s0 = .yes ∧
    paragraph_31468.scope .provider .noDuty .«承担第十一条责任义务» s0 = .no ∧
    paragraph_31468.scope .provider .noDuty .«承担第十一条责任义务» s1 = .yes ∧
    paragraph_29289.scope .provider .duty .«为客户及关联方抗辩» s1 = .no := by
  decide +kernel

theorem notice :
    let s0 := observe [.«已发至联系邮箱», .«地址变更», .«协议下争议», .«未就仲裁员达成一致»] []
    paragraph_32466.scope .parties .effect .«发送时视为收到» s0 = .yes ∧
    paragraph_32466.scope .parties .duty .«地址变更无不当迟延地通知» s0 = .yes ∧
    paragraph_32762.scope .parties .duty .«用英文发法律通知» s0 = .yes ∧
    paragraph_34586.scope .parties .duty .«依当时港仲规则香港英语单人约束仲裁» s0 = .yes ∧
    paragraph_34586.scope .external .effect .«由港仲首席执行官指定» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapInternational
