import Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e.Agreement

namespace Lean4Terms.Analysis.Alibaba.Ali1688Services
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem customerAndChannel :
    let s0 := observe [.«用户来自大陆», .«采购»] []
    let s1 := observe [.«用户来自大陆以外», .«完成注册»] []
    paragraph_58.scope .parties .effect .«适用境内服务条款» s0 = .yes ∧
    paragraph_3834.scope .user .permission .«询价采购评价» s0 = .yes ∧
    paragraph_4866.scope .user .duty .«基于真实贸易需求» s0 = .yes ∧
    paragraph_251.scope .provider .priority .«境外使用条款取代本协议» s1 = .yes ∧
    paragraph_251.scope .user .effect .«视为同意境外条款» s1 = .yes := by
  decide +kernel

theorem loginAndRecovery :
    let s0 := observe [.«在1688注册成功», .«早于2013年3月18日注册»] []
    let s1 := observe [.«未按法律及平台要求通过实名», .«连续六个月未以认可方式登录1688», .«无未到期有效业务»] []
    let s2 := observe [.«未按法律及平台要求通过实名», .«连续六个月未以认可方式登录1688», .«连续六个月未登录其他阿里平台», .«无未到期有效业务»] []
    let s3 := observe [.«因闲置实际注销支付宝登录名»] []
    paragraph_2231.scope .user .permission .«取得支付宝登录名» s0 = .yes ∧
    paragraph_2231.scope .user .effect .«登录功能不默认立即开通» s0 = .yes ∧
    paragraph_2231.scope .user .permission .«无需另设账户直登支付宝及支持平台» s0 = .unknown ∧
    paragraph_2809.scope .provider .possibility .«注销支付宝登录名» s1 = .unknown ∧
    paragraph_2809.scope .provider .possibility .«注销支付宝登录名» s2 = .yes ∧
    paragraph_2809.scope .provider .effect .«所有阿里平台服务终止» s2 = .unknown ∧
    paragraph_2809.scope .provider .effect .«所有阿里平台服务终止» s3 = .yes := by
  decide +kernel

theorem temporaryClosure :
    let s0 := observe [.«下架全部产品暂时关停», .«关停前达成交易»] []
    let s1 := observe [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] []
    paragraph_4054.scope .user .duty .«继续发货并处理纠纷投诉等» s0 = .yes ∧
    paragraph_13472.scope .user .duty .«继续履行协议及订单» s0 = .unknown ∧
    paragraph_13472.scope .user .duty .«继续履行协议及订单» s1 = .yes := by
  decide +kernel

theorem inputAuthorization :
    let s0 := observe [.«使用智能导购», .«隐私政策授权», .«使用合法»] []
    let s1 := observe [.«使用智能导购», .«隐私政策授权», .«使用合法», .«用户单独授权», .«直接或间接使用平台智能生成合成内容»] []
    paragraph_6234.scope .provider .permission .«使用已收集的个人信息生成匹配内容商品服务» s0 = .unknown ∧
    paragraph_6234.scope .provider .permission .«使用已收集的个人信息生成匹配内容商品服务» s1 = .yes ∧
    paragraph_6806.scope .user .ban .«利用输出训练算法» s1 .common .allow = .yes := by
  decide +kernel

theorem ordinaryFault :
    let s0 := observe [.«账户下有行为», .«阿里巴巴存在过错»] []
    paragraph_3581.scope .user .liability .«负责账号下所有行为结果» s0 = .no ∧
    paragraph_7945.scope .user .liability .«负责账号下所有行为结果» s0 = .yes := by
  decide +kernel

theorem termsAndClaims :
    let s0 := observe [.«非个人信息», .«提供发布或服务中形成», .«法律允许», .«法定保护期内»] [.«另有明确说明»]
    let s1 := observe [.«非个人信息», .«提供发布或服务中形成», .«法律允许»] [.«法定保护期内», .«另有明确说明»]
    paragraph_8650.scope .provider .permission .«再许可第三方» s0 = .yes ∧
    paragraph_8650.scope .provider .permission .«再许可第三方» s1 = .no ∧
    paragraph_8650.scope .user .effect .«信息权利不因上传发布转移» s1 = .yes := by
  decide +kernel

theorem fundingDiscretion :
    let s0 := observe [.«怠于履行调处决定»] [.«为保护社会公共利益», .«为保护其他用户合法权益»]
    let s1 := observe [.«怠于履行调处决定», .«为保护其他用户合法权益», .«符合本项支付条件», .«余额或保证金不足»] []
    paragraph_10098.scope .provider .power .«指示支付宝划扣相应款项» s0 = .no ∧
    paragraph_10098.scope .provider .power .«指示支付宝划扣相应款项» s1 = .yes ∧
    paragraph_10098.scope .provider .permission .«代付相应款项» s1 = .yes ∧
    paragraph_10098.scope .provider .noDuty .«代付相应款项» s1 = .yes ∧
    paragraph_10098.scope .user .duty .«返还垫款并赔偿平台全部损失» s1 = .unknown := by
  decide +kernel

theorem independentConditions :
    let s0 := observe [.«事先明确书面许可», .«完成必要安全合规评估»] [.«完成技术对接»]
    let s1 := observe [.«事先明确书面许可», .«完成必要安全合规评估», .«完成技术对接», .«第三方智能体或自动化程序», .«触发安全校验»] []
    paragraph_11160.scope .user .ban .«第三方智能体或自动化程序访问调用操作产品服务» s0 .common .allow = .yes ∧
    paragraph_11160.scope .user .ban .«第三方智能体或自动化程序访问调用操作产品服务» s1 .common .allow = .no ∧
    paragraph_11160.scope .user .permission .«第三方智能体或自动化程序访问调用操作产品服务» s1 = .unknown ∧
    paragraph_11160.scope .external .duty .«如实配合响应» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Ali1688Services
