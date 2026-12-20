import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem direct :
    let s0 := observe [.«使用人工智能类服务», .«遵约守法»] [.«AI代理或非人工技术», .«模拟人类操作», .«夸克及相关权利人书面同意»]
    paragraph_1135.scope .user .ban .«以夸克AI工具生成内容» s0 .asAgent = .no ∧
    paragraph_1135.scope .user .ban .«以夸克AI工具生成内容» s0 .independentExample = .yes ∧
    paragraph_7068.scope .user .effect .«输入输出权益归用户或依法享权人» s0 = .yes ∧
    paragraph_7204.scope .user .ban .«商业使用夸克AI生成内容» s0 = .yes ∧
    paragraph_7261.scope .user .ban .«用夸克AI生成内容训练优化模型» s0 = .yes := by
  decide +kernel

theorem agents :
    let s0 := observe
      [.«AI代理或非人工技术», .«模拟人类操作», .«第三方智能体或自动化程序», .«事先明确书面许可», .«完成必要安全合规评估», .«开发者使用»]
      [.«违反AI代理自动访问或抓取等规定»]
    paragraph_1073.scope .user .ban .«嵌入第三方AI系统充当响应或知识来源» s0 .common .deploy = .yes ∧
    paragraph_1135.scope .user .ban .«以夸克AI工具生成内容» s0 .asAgent .assist = .yes ∧
    paragraph_5559.scope .user .duty .«事先申请授权» s0 = .yes ∧
    paragraph_5665.scope .external .ban .«访问调用操作产品服务» s0 = .no ∧
    paragraph_5665.scope .external .ban .«伪装或隐匿身份授权» s0 = .yes ∧
    paragraph_8406.scope .provider .power .«立即中止或永久关号» s0 = .no := by
  decide +kernel

theorem privateFiles :
    let s0 := observe
      [.«网盘等私密空间资源», .«提供改进AI服务», .«充分保障个人权益», .«为实现AI服务», .«他人输入对应输出», .«包含他人敏感内容», .«需依前列事由去显式标识»]
      []
    paragraph_4304.scope .user .duty .«获权利人授权且授权平台为服务处理» s0 .common .input = .yes ∧
    paragraph_6564.scope .user .duty .«使用时以其他显著方式标识或提示AI生成合成» s0 = .yes ∧
    paragraph_7290.scope .provider .permission .«处理输入含反馈用于优化训练模型» s0 = .yes ∧
    paragraph_7290.scope .provider .permission .«存储使用输出和使用记录» s0 = .yes ∧
    paragraph_7417.scope .user .effect .«对他人输入对应的输出无权» s0 = .yes ∧
    paragraph_7777.scope .user .effect .«有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用» s0 = .no := by
  decide +kernel

theorem idle :
    let s0 := observe [.«连续六月未以认可其他方式登录», .«关联理财产品»] [.«连续六月未用夸克账号», .«闲置账号已注销»]
    let s1 := observe [.«账号有余额», .«无法判断归属», .«主动申请注销»] []
    paragraph_3709.scope .provider .power .«注销闲置账号» s0 .anyIdle = .yes ∧
    paragraph_3709.scope .provider .power .«注销闲置账号» s0 .neitherActive = .no ∧
    paragraph_3709.scope .user .effect .«不能凭原登录名登录使用» s0 = .no ∧
    paragraph_3709.scope .provider .duty .«合理范围协助处理» s0 = .yes ∧
    paragraph_3709.scope .provider .duty .«合理范围协助处理» s1 = .yes ∧
    paragraph_3543.scope .provider .power .«拒绝找回并视情况冻结封号» s1 = .yes ∧
    paragraph_3990.scope .user .duty .«阅读注销页面及隐私政策与注销协议» s1 = .yes := by
  decide +kernel

theorem turnover :
    let s0 := observe [.«换机删除», .«第六次及以后», .«七日窗口已有任意删除»] [.«属于前五次», .«七日窗口已有受限删除»]
    let s1 := observe [.«换机删除», .«属于前五次», .«七日窗口已有任意删除»] [.«第六次及以后»]
    paragraph_4090.scope .user .permission .«删除设备» s0 .fromSixth = .yes ∧
    paragraph_4090.scope .user .ban .«删除设备» s0 .fromSixth = .no ∧
    paragraph_4090.scope .user .permission .«删除设备» s0 .rollingWeek = .no ∧
    paragraph_4090.scope .user .ban .«删除设备» s0 .rollingWeek = .yes ∧
    paragraph_4090.scope .user .permission .«删除设备» s1 .rollingWeek = .yes ∧
    paragraph_4090.scope .user .ban .«删除设备» s1 .rollingWeek = .no := by
  decide +kernel

theorem limits :
    let s0 := observe [.«服务取消», .«实质影响用户权义的变更», .«付费服务变动», .«用户工具操作致自身损害», .«夸克故意或重大过失致损»] []
    paragraph_2432.scope .user .permission .«个人不可转让不可撤销非排他使用软件» s0 = .yes ∧
    paragraph_280.scope .provider .duty .«至少提前七日公告或其他合理通知» s0 = .yes ∧
    paragraph_8830.scope .user .effect .«服务使用权立即终止» s0 = .yes ∧
    paragraph_8830.scope .provider .duty .«合理提醒» s0 = .yes ∧
    paragraph_9181.scope .user .liability .«因生成使用下载传播取得内容所致损害» s0 = .no ∧
    paragraph_9420.scope .provider .disclaimer .«相关法律责任» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkTerms
