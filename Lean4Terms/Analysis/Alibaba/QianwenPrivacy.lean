import Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem orders :
    let s0 := observe [.«千问内闪购下单», .«订履合同必要共享», .«已撤回同意»] [.«明确同意共享»]
    paragraph_10126.scope .provider .effect .«分享账号用于绑定下单» s0 = .no ∧
    paragraph_10307.scope .provider .effect .«按选择向闪购大麦及支付宝共享必要订单信息» s0 = .yes ∧
    paragraph_12759.scope .provider .duty .«停止基于该同意的处理» s0 = .yes ∧
    paragraph_12759.scope .provider .effect .«不影响撤回前处理» s0 = .yes ∧
    paragraph_12596.scope .user .permission .«账号管理开关淘宝支付宝登录绑定» s0 = .yes ∧
    paragraph_12643.scope .user .permission .«应用授权管理开关淘宝闪购飞猪支付宝及AI支付大麦授权» s0 = .yes := by
  decide +kernel

theorem consent :
    let s0 := observe
      [.«输入已去标识», .«App通话», .«改进音视频通话开关开启», .«不希望其他输入用于评测优化»]
      [.«无法重新识别特定个人», .«支持该设置版本»]
    paragraph_1891.scope .provider .possibility .«随机抽取少量输入及上下文用于产品分析模型评测算法优化» s0 = .no ∧
    paragraph_2042.scope .provider .ban .«已保存记忆用于模型训练» s0 = .yes ∧
    paragraph_3296.scope .provider .effect .«抽取语音及画面去标识后训练或优化» s0 = .yes ∧
    paragraph_12333.scope .user .permission .«客服在线提交撤回或依九条联系» s0 = .yes ∧
    paragraph_12333.scope .user .permission .«模型改进计划设置撤回» s0 = .no ∧
    paragraph_12759.scope .provider .duty .«停止基于该同意的处理» s0 = .unknown := by
  decide +kernel

theorem screens :
    let s0 := observe [.«开启读屏», .«发起屏幕或应用共享», .«每次开启屏幕共享», .«苹果或安卓», .«已连接本地电脑»] [.«主动指令或请求»]
    let s1 := observe [.«开启读屏», .«发起屏幕或应用共享», .«主动指令或请求»] []
    paragraph_4889.scope .provider .effect .«截取当时共享画面理解响应» s0 = .no ∧
    paragraph_4889.scope .provider .ban .«基于读屏截图» s0 = .yes ∧
    paragraph_8692.scope .user .duty .«每次单独授权» s0 = .yes ∧
    paragraph_5093.scope .provider .effect .«指令传电脑本机执行动作进度结果回传» s0 = .yes ∧
    paragraph_5093.scope .user .permission .«随时断开电脑连接» s0 = .yes ∧
    paragraph_4889.scope .provider .effect .«截取当时共享画面理解响应» s1 = .yes ∧
    paragraph_4889.scope .provider .ban .«基于读屏截图» s1 = .no := by
  decide +kernel

theorem erase :
    let s0 := observe [.«已提交注销申请», .«权利请求», .«涉及商业秘密»] [.«完成核验», .«已主动注销»]
    let s1 := observe [.«已主动注销», .«技术上难删除», .«信息已删», .«备份未清除未匿名化»] [.«法律法规另有规定»]
    paragraph_12828.scope .provider .duty .«提交后十五日内处理完成» s0 = .yes ∧
    paragraph_12928.scope .provider .duty .«停止提供产品服务» s0 = .no ∧
    paragraph_13063.scope .provider .duty .«请求起十五日内回复» s0 .requestClock = .yes ∧
    paragraph_13063.scope .provider .duty .«核验后十五日内回复» s0 .verificationClock = .no ∧
    paragraph_13631.scope .provider .power .«不响应权利请求» s0 = .yes ∧
    paragraph_12928.scope .provider .duty .«匿名化或仅存储及必要安全处理» s1 = .yes ∧
    paragraph_12213.scope .provider .duty .«安全存储限制进一步处理» s1 = .yes := by
  decide +kernel

theorem close :
    let s0 := observe [.«关闭位置权限», .«拒绝开启权限», .«关闭通知权限», .«已关闭对应权限»] []
    paragraph_7945.scope .user .effect .«AI对话无法调用高德闪购大麦规划路径外卖下单或购票» s0 = .yes ∧
    paragraph_7035.scope .user .effect .«不影响基本功能» s0 = .yes ∧
    paragraph_8166.scope .user .possibility .«无法及时接收推送» s0 = .yes ∧
    paragraph_8718.scope .provider .ban .«继续基于对应权限收集使用» s0 = .yes ∧
    paragraph_3827.scope .provider .duty .«停止导入新数据» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenPrivacy
