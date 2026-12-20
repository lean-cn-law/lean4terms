import Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkAI
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem request :
    let s0 := observe [.«接受智能协议», .«撤销优化授权»] [.«另行授予优化授权», .«已撤回优化授权»]
    let s1 := observe [.«已撤回优化授权», .«接受智能协议», .«另行授予优化授权»] []
    paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验» s0 .requestGrant = .no ∧
    paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验» s0 .impliedGrant = .yes ∧
    paragraph_9471.scope .user .duty .«依第十二条第三项联系» s0 .contactAsPrinted = .yes ∧
    paragraph_9471.scope .user .duty .«类推第十三条第三项联系» s0 .complaintByAnalogy = .yes ∧
    paragraph_12771.scope .user .permission .«经我的设置客服咨询反馈» s0 = .yes ∧
    paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验» s1 .requestGrant = .no ∧
    paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验» s1 .impliedGrant = .no := by
  decide +kernel

theorem labels :
    let s0 := observe [.«特定合法应用场景», .«同意特殊约定», .«申请无显式标识内容», .«另行申请移除显式标识»] [.«取得无显式标识内容»]
    let s1 := observe
      [.«申请无显式标识内容», .«取得无显式标识内容», .«生成图片或视频», .«夸克智能展示生成或输出»]
      [.«法规要求标识», .«行业规范要求标识», .«平台场景要求标识»]
    paragraph_10322.scope .user .permission .«申请无显式标识内容» s0 = .yes ∧
    paragraph_9855.scope .provider .duty .«为所有生成内容添加显隐标识» s0 = .no ∧
    paragraph_10783.scope .provider .duty .«依法记录申请人信息与相关操作日志并至少保存六个月» s0 = .yes ∧
    paragraph_10416.scope .user .effect .«成为后续使用传播责任主体» s0 = .no ∧
    paragraph_10416.scope .user .effect .«成为后续使用传播责任主体» s1 = .yes ∧
    paragraph_10487.scope .user .duty .«自行按要求加标识使最终用户知晓AI生成» s1 = .no ∧
    paragraph_10867.scope .provider .effect .«文件元数据仍含溯源隐式标识» s1 = .yes ∧
    paragraph_1850.scope .user .duty .«同时显著标识或披露AI生成并附本规范风险提示和连接» s1 .common .distribute = .yes ∧
    paragraph_10071.scope .provider .duty .«文件元数据嵌入隐式标识» s1 = .yes := by
  decide +kernel

theorem study :
    let s0 := observe [.«自然人», .«自己或亲友需要», .«教育学习交流», .«非商业», .«夸克内信息», .«已扫描文件»] [.«平台保留内容»]
    paragraph_4036.scope .user .permission .«使用生成演示文稿» s0 = .yes ∧
    paragraph_4036.scope .anyone .ban .«生成演示文稿用于销售广告营销等商业目的» s0 = .yes ∧
    paragraph_4267.scope .user .permission .«编辑删除选择复制扫描文字图片» s0 = .yes ∧
    paragraph_8397.scope .anyone .ban .«盗取监视复制传播展示镜像上传下载使用夸克信息内容» s0 .allServiceData = .yes ∧
    paragraph_8397.scope .anyone .ban .«盗取监视复制传播展示镜像上传下载使用夸克信息内容» s0 .reservedData = .no := by
  decide +kernel

theorem assist :
    let s0 := observe [.«使用AI听记», .«网盘智能搜索», .«使用AI文档总结»] [.«授权»]
    paragraph_5640.scope .provider .effect .«处理音频识别声纹区分说话人并显示» s0 = .no ∧
    paragraph_5640.scope .provider .ban .«将声纹特征关联身份信息» s0 = .yes ∧
    paragraph_5803.scope .provider .ban .«读取存储个人和隐私信息» s0 = .yes ∧
    paragraph_5943.scope .provider .effect .«收集处理所选文档特征并生成摘要提纲等» s0 = .no := by
  decide +kernel

theorem notice :
    let s0 := observe [.«使用夸克智能», .«提交书面通知», .«作品或智能体遭侵权投诉», .«不认可处理结果», .«本协议有约定»] []
    paragraph_1452.scope .provider .priority .«本协议优先» s0 = .yes ∧
    paragraph_12460.scope .user .permission .«依指引和本协议反馈» s0 = .yes ∧
    paragraph_12460.scope .provider .duty .«按权利人合理请求处理» s0 = .yes ∧
    paragraph_12655.scope .user .duty .«列涉嫌侵权内容网络具体位置» s0 = .yes ∧
    paragraph_12729.scope .organization .duty .«签署时盖公章» s0 = .unknown ∧
    paragraph_7358.scope .user .ban .«侵害夸克或第三方知识产权商业秘密等权利» s0 .common .shoot = .yes ∧
    paragraph_7706.scope .user .ban .«可能引发未成年人模仿不安全不道德行为或诱导不良嗜好» s0 .common .make = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkAI
