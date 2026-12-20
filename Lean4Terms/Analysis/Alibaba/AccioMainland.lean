import Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioMainland
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem professional :
    let s0 := observe [.«企业或专业身份», .«以国际站凭据注册登录»] [.«企业或企业代表», .«商业用途»]
    let s1 := observe [.«订购付费服务»] [.«企业或专业身份»]
    paragraph_810.scope .user .ban .«接受条款» s0 = .no ∧
    paragraph_9341.scope .user .ban .«使用产品» s0 = .yes ∧
    paragraph_507.scope .user .effect .«另受授权协议约束» s0 = .yes ∧
    paragraph_1546.scope .user .effect .«使用另受订阅协议约束» s1 = .yes ∧
    paragraph_810.scope .user .ban .«访问使用产品» s1 = .yes := by
  decide +kernel

theorem localAccess :
    let s0 := observe
      [.«注册会员», .«已授本地资源访问权限», .«不再希望访问本地资源», .«以提交同步授权访问等方式提供内容», .«直接间接有利平台运营服务或用户业务», .«法律允许», .«受数据保护法保护»]
      [.«第三方条款允许»]
    let s1 := observe [.«法律允许», .«启用集成连接器或第三方服务», .«第三方条款允许», .«服务必要», .«停用第三方服务»] []
    paragraph_7868.scope .user .duty .«确保访问获准且本地第三方数据可合法用于服务» s0 = .yes ∧
    paragraph_8298.scope .user .duty .«及时撤销本地权限» s0 = .yes ∧
    paragraph_3880.scope .provider .permission .«全球永久免费不可撤销多层再许可» s0 = .yes ∧
    paragraph_3880.scope .provider .duty .«仅依法使用保存» s0 = .yes ∧
    paragraph_4857.scope .provider .permission .«访问处理传输使用第三方来源信息» s0 = .no ∧
    paragraph_5150.scope .provider .duty .«停止向该第三方传输信息» s0 = .unknown ∧
    paragraph_4857.scope .provider .permission .«访问处理传输使用第三方来源信息» s1 = .yes ∧
    paragraph_5150.scope .provider .duty .«停止向该第三方传输信息» s1 = .yes := by
  decide +kernel

theorem marks :
    let s0 := observe [.«生成合成内容», .«非产品方式使显式标识消失», .«行业要求标识»] [.«产品提供方式», .«导致投诉诉讼索赔或处罚调查»]
    let s1 := observe [.«产品提供方式»] [.«非产品方式使显式标识消失»]
    paragraph_12102.scope .provider .duty .«依法加显式及隐式标识» s0 = .yes ∧
    paragraph_12344.scope .provider .duty .«在文件元数据嵌入隐式标识以溯源» s0 = .yes ∧
    paragraph_12528.scope .user .ban .«移除遮挡裁切篡改隐藏或尝试规避任一标识» s0 = .yes ∧
    paragraph_12678.scope .user .liability .«承担输出使用全部法律责任» s0 = .yes ∧
    paragraph_12704.scope .user .duty .«自行合规标识告知最终用户» s0 = .yes ∧
    paragraph_12880.scope .user .liability .«赔平台关联方全部损失» s0 = .no ∧
    paragraph_12528.scope .user .ban .«移除遮挡裁切篡改隐藏或尝试规避任一标识» s1 = .no ∧
    paragraph_12704.scope .user .duty .«自行合规标识告知最终用户» s1 = .no := by
  decide +kernel

theorem denied :
    let s0 := observe
      [.«有合理理由认为会员违约», .«已提通知», .«获告决定后六个月内», .«已审通知», .«本协议相关争议»]
      [.«协商不成», .«通知含电子联系方式»]
    paragraph_10281.scope .provider .power .«暂停或终止本账户及平台裁定相关账户» s0 = .yes ∧
    paragraph_10486.scope .provider .power .«禁用设备访问工作流集成智能体撤权停同步» s0 = .yes ∧
    paragraph_17283.scope .provider .duty .«确认收件» s0 = .no ∧
    paragraph_17283.scope .provider .duty .«告知决定和可能救济» s0 = .yes ∧
    paragraph_17381.scope .user .permission .«经指定邮箱投诉» s0 = .yes ∧
    paragraph_17800.scope .parties .duty .«交杭州地网住所地法院» s0 = .no ∧
    paragraph_17800.scope .parties .duty .«先友好协商» s0 = .yes := by
  decide +kernel

theorem problem :
    let s0 := observe [.«使用技能», .«法律允许», .«撤销权限», .«访问使用索赔», .«使用索赔»] []
    paragraph_5906.scope .provider .disclaimer .«相关问题» s0 = .yes ∧
    paragraph_14058.scope .provider .disclaimer .«任何技能准确可靠安全合法适用担保及使用损失» s0 = .yes ∧
    paragraph_15510.scope .parties .priority .«尽管前述仍适用年度上限» s0 = .yes ∧
    paragraph_15665.scope .user .duty .«证明实际损害» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioMainland
