import Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8.Agreement

namespace Lean4Terms.Analysis.Alibaba.Youku
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem idle :
    let s0 := observe [.«连续六个月未登录任一优酷平台»] [.«无未到期有效业务», .«长期未登录优酷»]
    let s1 := observe [.«长期未登录优酷»] [.«无未到期有效业务», .«拟不活跃清理»]
    let s2 := observe [.«未绑定实名账号», .«连续六个月未登录任一优酷平台», .«无未到期有效业务», .«拟不活跃清理»] []
    paragraph_2294.scope .provider .power .«清理注销» s0 .jointIdle = .no ∧
    paragraph_2294.scope .provider .power .«清理注销» s0 .separateIdle = .yes ∧
    paragraph_2294.scope .provider .power .«清理注销» s1 .jointIdle = .yes ∧
    paragraph_2294.scope .provider .duty .«清理前通知» s1 = .no ∧
    paragraph_2294.scope .provider .power .«清理注销» s2 .jointIdle = .yes ∧
    paragraph_2294.scope .provider .duty .«清理前通知» s2 = .yes ∧
    paragraph_2294.scope .provider .effect .«终止相应服务» s2 = .unknown := by
  decide +kernel

theorem license :
    let s0 := observe [.«上传内容», .«先行告知», .«已征求明示同意», .«请求平台下线该视频»] [.«双方另有约定», .«取得明示同意»]
    let s1 := observe [.«传输内容»] [.«上传内容», .«发布内容», .«双方另有约定»]
    paragraph_5075.scope .provider .permission .«商业开发» s0 = .yes ∧
    paragraph_5075.scope .provider .effect .«使用许可期限永久» s0 = .no ∧
    paragraph_5075.scope .provider .permission .«再授权第三方相同使用» s0 .consentRequested = .yes ∧
    paragraph_5075.scope .provider .permission .«再授权第三方相同使用» s0 .consentSecured = .no ∧
    paragraph_5075.scope .provider .permission .«商业开发» s1 = .no ∧
    paragraph_5075.scope .provider .permission .«制作衍生作品传播表演展示» s1 = .yes := by
  decide +kernel

theorem label :
    let s0 := observe [.«属生成合成», .«已申请去显式», .«生成图片视频等文件», .«平台默认已加»] []
    paragraph_8110.scope .provider .duty .«自动加显式标识» s0 = .no ∧
    paragraph_8110.scope .provider .duty .«自动加隐式标识» s0 .bothMarks = .no ∧
    paragraph_8110.scope .provider .duty .«自动加隐式标识» s0 .visibleOnly = .yes ∧
    paragraph_8305.scope .provider .duty .«在元数据嵌入隐式标识» s0 = .yes ∧
    paragraph_8457.scope .user .ban .«移除遮挡篡改隐藏规避显隐标识» s0 = .yes := by
  decide +kernel

theorem account :
    let s0 := observe [.«已实名», .«符合转让流程», .«司法裁定»] [.«平台同意»]
    paragraph_1957.scope .user .permission .«转让账号» s0 = .yes ∧
    paragraph_3437.scope .user .ban .«转租借售分享账号供他人使用» s0 = .yes ∧
    paragraph_2143.scope .provider .power .«停止使用账户» s0 = .no ∧
    paragraph_1710.scope .user .effect .«第三人使用授权无效» s0 .common .authorize = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«不接受变更», .«变更生效前停用», .«电子书面通知发送成功»] [.«明示拒绝变更»]
    paragraph_11534.scope .user .duty .«自新规生效日停用» s0 = .yes ∧
    paragraph_12671.scope .user .power .«终止协议» s0 = .no ∧
    paragraph_12046.scope .provider .effect .«电子书面通知视为送达» s0 = .yes := by
  decide +kernel

theorem report :
    let s0 := observe [.«用户数据异常», .«充分举证», .«行为违约», .«外部行为影响平台及用户»] [.«合理解释», .«根本违约»]
    paragraph_10356.scope .user .permission .«充分举证» s0 = .yes ∧
    paragraph_10356.scope .user .effect .«被认定违约» s0 .eitherResponseMissing = .yes ∧
    paragraph_10356.scope .user .effect .«被认定违约» s0 .bothResponsesMissing = .no ∧
    paragraph_10607.scope .provider .power .«扣划违约金» s0 = .yes ∧
    paragraph_10607.scope .provider .power .«查封账户终止服务» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Youku
