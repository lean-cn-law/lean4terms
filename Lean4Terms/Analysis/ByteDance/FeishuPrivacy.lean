import Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Agreement

namespace Lean4Terms.Analysis.ByteDance.FeishuPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem beforeSending :
    let s0 := observe [.«输入消息», .«本地选择待发图片», .«已临时加载图片», .«取消发送»] [.«已发送消息»]
    paragraph_2533.scope .provider .effect .«发送前临时加载图片至服务器» s0 = .yes ∧
    paragraph_2533.scope .provider .duty .«立即删除相关图片» s0 = .yes ∧
    paragraph_2829.scope .provider .effect .«阶段发送输入内容到服务端纠错» s0 = .yes ∧
    paragraph_2829.scope .provider .ban .«服务端存储待发纠错内容» s0 = .yes := by
  decide +kernel

theorem documentLog :
    let s0 := observe [.«浏览文档», .«本人关闭访问展示»] []
    let s1 := observe [.«浏览文档», .«管理员已关闭访问记录»] [.«本人关闭访问展示»]
    paragraph_3603.scope .otherUser .effect .«无法查看本人访问记录» s0 = .yes ∧
    paragraph_3603.scope .provider .effect .«访问仍计入总数» s0 = .yes ∧
    paragraph_3890.scope .provider .effect .«记录操作并展示给文档管理者» s0 = .yes ∧
    paragraph_3603.scope .user .effect .«文档信息中无法看访问记录» s1 = .yes ∧
    paragraph_3890.scope .provider .effect .«记录操作并展示给文档管理者» s1 = .yes := by
  decide +kernel

theorem recordingLayers :
    let s0 := observe [.«妙记声纹处理», .«完成说话人区分», .«本人标注或确认», .«录音标注处理»] [.«主动删除», .«期限届满»]
    let s1 := observe [.«已删除该标注», .«已有自动标注», .«录音标注处理», .«主动删除»] []
    paragraph_4608.scope .provider .duty .«自动删除声纹特征» s0 = .yes ∧
    paragraph_5625.scope .provider .effect .«只提取区分用声音特征并与标注关联» s0 = .yes ∧
    paragraph_5789.scope .provider .duty .«去标识化或删除相关音频及特征» s0 = .no ∧
    paragraph_5732.scope .provider .effect .«停止依据该标注自动匹配» s1 = .yes ∧
    paragraph_5732.scope .user .permission .«批量清除既有自动标注» s1 = .yes ∧
    paragraph_5789.scope .provider .duty .«去标识化或删除相关音频及特征» s1 = .yes := by
  decide +kernel

theorem hardwareCopy :
    let s0 := observe [.«解除录音硬件绑定», .«已连接录音硬件并录制»] []
    paragraph_11542.scope .provider .effect .«自动上传录制文件至飞书云端» s0 = .yes ∧
    paragraph_11542.scope .provider .effect .«自动删除硬件录制文件» s0 = .yes ∧
    paragraph_20865.scope .provider .duty .«合理期限依法删除或匿名化个人信息» s0 = .unknown := by
  decide +kernel

theorem voluntaryFeedback :
    let s0 := observe [.«已匿名化», .«政策所收集数据», .«收到停止改进要求»] [.«主动提交AI反馈», .«飞书已确认»]
    let s1 := observe [.«收到停止改进要求», .«飞书已确认»] []
    paragraph_8082.scope .provider .effect .«收集反馈和相关输入输出改进功能» s0 = .no ∧
    paragraph_17260.scope .provider .possibility .«用于改进优化分析» s0 = .yes ∧
    paragraph_17260.scope .provider .duty .«停止为上述目的使用» s0 = .no ∧
    paragraph_17260.scope .provider .duty .«停止为上述目的使用» s1 = .yes := by
  decide +kernel

theorem location :
    let s0 := observe [.«使用位置服务»] [.«拒绝位置提供»]
    let s1 := observe [.«拒绝位置提供», .«管理员»] [.«已授权通讯录»]
    paragraph_19072.scope .external .possibility .«高德通过SDK等使用位置及设备信息» s0 = .yes ∧
    paragraph_19072.scope .provider .effect .«只影响位置服务» s1 = .yes ∧
    paragraph_2117.scope .provider .effect .«上传邮箱电话哈希匹配好友» s1 = .no := by
  decide +kernel

theorem scopeOfWithdrawal :
    let s0 := observe [.«撤回同意或授权», .«已撤回系统权限», .«特定功能依赖该信息»] []
    paragraph_22616.scope .provider .effect .«不影响既往授权处理» s0 = .yes ∧
    paragraph_22616.scope .provider .ban .«继续处理相应信息» s0 = .yes ∧
    paragraph_22790.scope .provider .ban .«继续收集相应权限信息» s0 = .yes := by
  decide +kernel

theorem requestAndRefusal :
    let s0 := observe [.«收到个人信息权利请求», .«已验证身份», .«无端重复»] []
    let s1 := observe [.«收到个人信息权利请求»] [.«已验证身份»]
    paragraph_23987.scope .provider .duty .«十五个工作日内回复» s0 = .yes ∧
    paragraph_25743.scope .provider .possibility .«拒绝请求» s0 = .yes ∧
    paragraph_23987.scope .provider .duty .«十五个工作日内回复» s1 = .no := by
  decide +kernel

theorem cessation :
    let s0 := observe [.«停止运营», .«法定留存要求»] []
    let s1 := observe [.«账号已注销»] [.«停止运营», .«法定留存要求», .«财务审计争议等需合理延长», .«企业处理者另有处理需求»]
    paragraph_20865.scope .provider .duty .«合理期限依法删除或匿名化个人信息» s0 = .no ∧
    paragraph_25146.scope .provider .duty .«删除或匿名化持有个人信息» s0 = .yes ∧
    paragraph_20865.scope .provider .duty .«合理期限依法删除或匿名化个人信息» s1 = .yes ∧
    paragraph_25146.scope .provider .duty .«删除或匿名化持有个人信息» s1 = .no := by
  decide +kernel

theorem dismissal :
    let s0 := observe [.«离职»] [.«导致统一账号无法再使用»]
    let s1 := observe [.«离职», .«导致统一账号无法再使用»] []
    paragraph_16960.scope .provider .effect .«对应产品账号状态同步变化» s0 = .no ∧
    paragraph_16960.scope .provider .effect .«对应产品账号状态同步变化» s1 = .yes ∧
    paragraph_17045.scope .provider .possibility .«对应账号停用或不能继续登录» s1 = .unknown := by
  decide +kernel

theorem dataProcessing :
    let s0 := observe [.«中国境内运营收集产生个人信息», .«与Lark用户协作»] []
    paragraph_20458.scope .provider .effect .«境内存储» s0 = .yes ∧
    paragraph_20510.scope .provider .effect .«基本和场景信息加密出境或从境外访问» s0 = .yes ∧
    paragraph_20510.scope .provider .duty .«要求接收方履行保护且仅为协作处理» s0 = .yes := by
  decide +kernel

theorem updates :
    let s0 := observe [.«政策已更新», .«继续使用»] [.«明确同意»]
    paragraph_25403.scope .user .effect .«视为接受更新» s0 = .yes ∧
    paragraph_25293.scope .provider .ban .«削减现行政策权利» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.FeishuPrivacy
