import Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem noRegistration :
    let s0 := observe [.«不同意本隐私政策», .«只需浏览搜索», .«浏览模式»] [.«登录盒马应用»]
    paragraph_624.scope .user .permission .«进入浏览模式» s0 = .yes ∧
    paragraph_624.scope .provider .effect .«仅提供非个性化商品详情浏览» s0 = .yes ∧
    paragraph_1197.scope .user .noDuty .«注册会员及提供上述注册资料» s0 = .yes ∧
    paragraph_2848.scope .provider .ban .«推荐兴趣商品或展示个性化信息» s0 = .yes ∧
    paragraph_438.scope .user .effect .«仅同意基本功能必要信息处理不含非必要信息» s0 = .unknown := by
  decide +kernel

theorem notAllData :
    let s0 := observe [.«同意本隐私政策», .«扩展功能收集个人信息», .«授权以淘宝支付宝或其他允许账号登录»] [.«单独同意对外共享», .«单独同意从第三方获取»]
    paragraph_438.scope .provider .duty .«具体使用时另征同意» s0 = .yes ∧
    paragraph_1197.scope .provider .effect .«获取登录名昵称头像及登录状态» s0 = .yes ∧
    paragraph_1516.scope .provider .possibility .«对外共享头像昵称等实现登录权益互通» s0 = .no ∧
    paragraph_1516.scope .provider .possibility .«自第三方取得并绑定账户信息实现登录权益互通» s0 = .no := by
  decide +kernel

theorem clipboard :
    let s0 := observe [.«分享接收或参与活动等», .«系统要求另行授权»] [.«用户已允许粘贴», .«本地识别为盒马跳转分享活动指令»]
    let s1 := observe [.«分享接收或参与活动等», .«系统要求另行授权», .«用户已允许粘贴»] [.«本地识别为盒马跳转分享活动指令»]
    paragraph_5314.scope .provider .effect .«读取剪贴板识别分享码链接等» s0 = .no ∧
    paragraph_5465.scope .provider .ban .«上传剪贴板内容» s0 = .yes ∧
    paragraph_5314.scope .provider .effect .«读取剪贴板识别分享码链接等» s1 = .yes ∧
    paragraph_5465.scope .provider .ban .«上传剪贴板内容» s1 = .yes := by
  decide +kernel

theorem training :
    let s0 := observe [.«沟通记录已去标识», .«无法识别用户», .«特定目的所收资料改作其他用途»] []
    paragraph_4175.scope .provider .effect .«将沟通内容用于智能客服算法训练» s0 = .yes ∧
    paragraph_7399.scope .provider .effect .«将数据用于机器学习训练或分析挖掘以改进体验辅助决策» s0 = .unknown ∧
    paragraph_7342.scope .provider .duty .«事先获得同意» s0 = .yes := by
  decide +kernel

theorem stayLocal :
    let s0 := observe [.«同意本政策进入首页», .«拒开相关系统权限», .«关闭对应权限», .«关闭个性化推荐»] []
    paragraph_2926.scope .user .permission .«手动选城市输入地址匹配附近门店» s0 = .yes ∧
    paragraph_6667.scope .user .effect .«基本服务不受影响» s0 = .yes ∧
    paragraph_6667.scope .provider .ban .«再基于对应权限收集使用» s0 = .yes ∧
    paragraph_2701.scope .provider .effect .«仍展示同量商品服务信息且改用通用排序» s0 = .yes := by
  decide +kernel

theorem deletion :
    let s0 := observe [.«已撤回授权», .«下游独立取得授权», .«决定响应删除请求», .«已删除相关信息», .«备份暂无法删除»] []
    paragraph_11197.scope .provider .ban .«继续处理相应信息» s0 = .yes ∧
    paragraph_10936.scope .provider .effort .«尽可能同时通知下游并要求及时删除» s0 = .no ∧
    paragraph_11014.scope .provider .duty .«安全存储限制进一步处理至可清除或匿名化» s0 = .yes ∧
    paragraph_12313.scope .provider .duty .«依法删除或匿名化个人信息» s0 = .unknown := by
  decide +kernel

theorem timing :
    let s0 := observe [.«登录盒马应用», .«应用路径注销申请成功»] [.«客服路径注销申请成功»]
    let s1 := observe [.«主动注销盒马服务», .«技术上难以删除»] [.«法规另有规定»]
    let s2 := observe [.«主动注销账号», .«技术上难以删除», .«法规另有规定», .«法定强制留存»] []
    paragraph_11421.scope .user .effect .«申请成功即时生效» s0 = .yes ∧
    paragraph_11475.scope .user .effect .«申请成功后十五天内生效» s0 = .no ∧
    paragraph_11511.scope .provider .duty .«停止提供盒马产品和服务» s1 = .yes ∧
    paragraph_11511.scope .provider .duty .«匿名化或仅保留存储和必要安全处理» s1 = .yes ∧
    paragraph_11511.scope .provider .duty .«匿名化或仅保留存储和必要安全处理» s2 = .no ∧
    paragraph_12080.scope .provider .duty .«限于实现目的所需期限留存» s2 = .no := by
  decide +kernel

theorem request :
    let s0 := observe [.«自动决定影响合法权益», .«收到个人信息权利请求», .«有疑问意见建议»] []
    let s1 := observe [.«重大变更», .«不同意隐私政策变更»] [.«用户明确同意»]
    paragraph_11651.scope .user .permission .«经客服提出问题» s0 = .yes ∧
    paragraph_11726.scope .provider .duty .«十五天内答复用户监护人近亲属或有权人请求» s0 = .yes ∧
    paragraph_11839.scope .provider .possibility .«先验证身份含书面要求再处理» s0 = .yes ∧
    paragraph_11920.scope .provider .possibility .«拒绝请求» s0 = .unknown ∧
    paragraph_13668.scope .user .effect .«不影响现有业务功能» s1 = .yes ∧
    paragraph_13565.scope .provider .ban .«限制本政策下权利» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HemaPrivacy
