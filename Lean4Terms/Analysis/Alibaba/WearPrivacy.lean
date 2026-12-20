import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem health :
    let s0 := observe [.«首次进入健康中心相关功能», .«同意隐私政策», .«处理敏感信息», .«开启体征监测»] [.«健康单独同意», .«已授权同步此类别»]
    let s1 := observe [.«开启体征监测», .«已授权同步此类别», .«健康云同步开启», .«健康单独同意»] []
    paragraph_551.scope .provider .effect .«不视为单独同意附加或非必要» s0 = .yes ∧
    paragraph_551.scope .provider .duty .«依法据实单独征同意» s0 = .yes ∧
    paragraph_11013.scope .provider .effect .«默认开启» s0 = .yes ∧
    paragraph_9151.scope .provider .ban .«收用敏感健康信息» s0 = .yes ∧
    paragraph_9808.scope .provider .effect .«间隔采心率血氧变异压力时间与异常记录作趋势提醒» s0 = .no ∧
    paragraph_10796.scope .provider .effect .«按类别同步云存并AI解读» s0 = .no ∧
    paragraph_9808.scope .provider .effect .«间隔采心率血氧变异压力时间与异常记录作趋势提醒» s1 = .yes ∧
    paragraph_10796.scope .provider .effect .«按类别同步云存并AI解读» s1 = .yes := by
  decide +kernel

theorem delete :
    let s0 := observe
      [.«已清除云端数据», .«有历史本地缓存», .«选择清除个人云端数据», .«二次确认清除»]
      [.«法定强制留存», .«提出健康数据删除请求», .«技术上难立即删除»]
    let s1 := observe [.«提出健康数据删除请求»] [.«法定强制留存», .«技术上难立即删除»]
    let s2 := observe [.«提出健康数据删除请求», .«技术上难立即删除»] [.«法定强制留存»]
    paragraph_21551.scope .provider .duty .«清除账号全部运动健康云数据并关同步» s0 = .yes ∧
    paragraph_21551.scope .provider .effect .«展示缓存历史» s0 = .yes ∧
    paragraph_21551.scope .provider .ban .«展示增量» s0 = .yes ∧
    paragraph_21382.scope .provider .duty .«及时删健康数据含本地云端副本» s0 = .no ∧
    paragraph_21382.scope .provider .duty .«及时删健康数据含本地云端副本» s1 = .yes ∧
    paragraph_21382.scope .provider .duty .«限存储与必要安全保护» s2 = .yes ∧
    paragraph_21382.scope .provider .duty .«及时删健康数据含本地云端副本» s2 = .no := by
  decide +kernel

theorem consent :
    let s0 := observe
      [.«使用录音», .«使用录音纪要», .«语音唤起支付», .«已去标识化», .«不愿用于学习训练优化»]
      [.«无法识别身份», .«用户确认支付»]
    let s1 := observe [.«已去标识化», .«无法识别身份»] []
    paragraph_6821.scope .external .effect .«调支付接口» s0 (toward := some .user) = .no ∧
    paragraph_6897.scope .provider .effect .«收语音识别解析发令人» s0 = .yes ∧
    paragraph_7525.scope .provider .ban .«收集声纹信息» s0 = .yes ∧
    paragraph_7525.scope .provider .possibility .«借第三方生成服务算法转写总结» s0 = .yes ∧
    paragraph_13552.scope .provider .effect .«用通信通话等记录内容训练客服模型» s0 = .no ∧
    paragraph_15689.scope .user .claim .«经文末联系方式要求撤回训练优化使用» s0 = .yes ∧
    paragraph_13552.scope .provider .effect .«用通信通话等记录内容训练客服模型» s1 = .yes := by
  decide +kernel

theorem outside :
    let s0 := observe
      [.«已注销穿戴账号», .«已注销账号», .«主动注销账号», .«技术上难删除», .«与千问健康打通», .«用户主动跨境行为»]
      [.«法规另定», .«拟向独立第三方供健康数据»]
    paragraph_18846.scope .provider .effect .«视作内部使用非第三方共享» s0 = .yes ∧
    paragraph_19007.scope .provider .duty .«另行告知获单独同意并如实公示» s0 = .no ∧
    paragraph_20476.scope .user .effect .«同步注销千问账号» s0 = .yes ∧
    paragraph_20535.scope .provider .duty .«匿名或限存储和必要安全措施» s0 = .yes ∧
    paragraph_21106.scope .provider .ban .«向境外提供个人信息» s0 = .no ∧
    paragraph_11316.scope .provider .ban .«健康数据向境外提供» s0 = .yes ∧
    paragraph_21382.scope .provider .duty .«删除或匿名化健康数据» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearPrivacy
