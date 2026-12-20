import Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkScanner
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem closure :
    let s0 := observe
      [.«用户申请», .«审核通过», .«账号正常», .«无纠纷争议», .«无机关限制», .«无未完成交易», .«无余额», .«无未到期服务权益», .«无因注销而生纠纷»]
      [.«有其他可能影响注销情况»]
    let s1 := observe [.«注销中», .«涉及纠纷争议»] [.«无纠纷争议»]
    paragraph_4098.scope .user .permission .«注销账号» s0 .otherPresent = .no ∧
    paragraph_4098.scope .user .permission .«注销账号» s0 .otherAbsent = .yes ∧
    paragraph_4217.scope .user .effect .«满足权益条件» s0 = .yes ∧
    paragraph_4275.scope .user .effect .«满足其他条件» s0 .otherPresent = .no ∧
    paragraph_4275.scope .user .effect .«满足其他条件» s0 .otherAbsent = .yes ∧
    paragraph_4098.scope .user .permission .«注销账号» s1 .otherPresent = .no ∧
    paragraph_4098.scope .user .permission .«注销账号» s1 .otherAbsent = .no ∧
    paragraph_4294.scope .provider .power .«无须另同意中止或终止注销» s1 = .yes := by
  decide +kernel

theorem ordinary :
    let s0 := observe
      [.«使用扫描王», .«登录夸克账号», .«同意导入», .«上传至服务端», .«收到授权异议»]
      [.«使用扫描王生成式图片处理», .«另有书面约定»]
    let s1 := observe [.«使用扫描王»] [.«上传至服务端», .«使用扫描王生成式图片处理»]
    paragraph_1433.scope .user .permission .«不可转让可撤销非排他使用软件服务» s0 = .yes ∧
    paragraph_1433.scope .user .ban .«商业安装使用运行软件服务» s0 = .yes ∧
    paragraph_1944.scope .user .ban .«侮辱诽谤侵害名誉隐私等权益» s0 .common .convert = .yes ∧
    paragraph_3692.scope .provider .effect .«导入信息存储到夸克服务器» s0 = .yes ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s0 .onlyImageEdits = .no ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s0 .anyServerUpload = .yes ∧
    paragraph_2865.scope .provider .duty .«及时处理» s0 = .yes ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s1 .onlyImageEdits = .no ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s1 .anyServerUpload = .no := by
  decide +kernel

theorem orders :
    let s0 := observe [.«提交订单信息», .«促销»] [.«支付成功», .«合同已成立生效»]
    let s1 := observe [.«提交订单信息», .«支付成功», .«合同已成立生效», .«异常价格致继续履行显失公平»] [.«已协商一致»]
    paragraph_3234.scope .parties .effect .«买卖合同成立生效» s0 = .no ∧
    paragraph_3234.scope .parties .power .«取消订单» s0 = .yes ∧
    paragraph_3349.scope .provider .effect .«不提供保价或退款» s0 = .yes ∧
    paragraph_3234.scope .parties .effect .«买卖合同成立生效» s1 = .yes ∧
    paragraph_3234.scope .parties .power .«取消订单» s1 = .no ∧
    paragraph_3438.scope .provider .power .«解除并返还已付款» s1 = .no := by
  decide +kernel

theorem sync :
    let s0 := observe [.«已登录», .«本机直接修改», .«误删本机信息致丢失»] [.«服务终止», .«服务取消», .«停止使用»]
    let s1 := observe [.«注销完成», .«服务终止»] [.«法定期限届满»]
    paragraph_3739.scope .provider .possibility .«按最后修改结果在本机与服务器同步» s0 = .yes ∧
    paragraph_3865.scope .user .permission .«登录账号恢复» s0 = .yes ∧
    paragraph_3865.scope .provider .disclaimer .«成功恢复保证» s0 = .yes ∧
    paragraph_4859.scope .provider .power .«永久删除服务器数据» s0 = .no ∧
    paragraph_4381.scope .provider .effect .«删除或匿名且无法恢复» s1 = .no ∧
    paragraph_4859.scope .provider .power .«永久删除服务器数据» s1 = .yes := by
  decide +kernel

theorem risk :
    let s0 := observe [.«自动访问或尝试», .«发现账号密码被冒用盗用»] [.«单方判断可能危害国安公安公益或合法权益等»]
    paragraph_1290.scope .user .duty .«立即有效通知并要求暂停» s0 = .yes ∧
    paragraph_2411.scope .user .effect .«属风险列举» s0 = .yes ∧
    paragraph_1998.scope .provider .power .«不通知限制冻结注销账户暂停终止服务并删除数据» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkScanner
