import Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.GoogleConnector.Updated20261217H0b6f5261.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Cookies.Updated20260917Ha4510d4a.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenFeedback
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066
  (paragraph_10147 paragraph_11705)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa
  (paragraph_8803 paragraph_8960 paragraph_9648 paragraph_944)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c
  (paragraph_3253 paragraph_7706 paragraph_15052 paragraph_29808 paragraph_13853
   paragraph_16398 paragraph_16644 paragraph_22168 paragraph_17825 paragraph_27057
   paragraph_29439)
open Lean4Terms.Corporations.Alibaba.Qwen.US.GoogleConnector.Updated20261217H0b6f5261
  (paragraph_3884 paragraph_261 paragraph_3643 paragraph_9638 paragraph_8558
   paragraph_8887 paragraph_9180 paragraph_7224 paragraph_4249 paragraph_5274)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Cookies.Updated20260917Ha4510d4a
  (paragraph_3476 paragraph_5902 paragraph_5483)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem previous :
    let s := observe [.«提供反馈», .«点击赞踩评价输出», .«提供内容反馈», .«对特定输出反馈»,
      .«已退出训练», .«已去标识», .«无法合理关联个人»] []
    paragraph_10147.scope .provider .ban .«输入或输出用于模型训练» s = .yes ∧
    paragraph_11705.scope .user .effect .«转让全部反馈权益» s = .yes ∧
    paragraph_8803.scope .provider .permission .«为训练使用内容» s = .yes ∧
    paragraph_8960.scope .provider .ban .«普通内容用于训练» s = .yes ∧
    paragraph_8960.scope .provider .effect .«内容反馈仍用于训练» s = .yes ∧
    paragraph_8960.scope .provider .effect .«对应对话随反馈用于训练» s .feedbackIncludesConversation = .yes ∧
    paragraph_8960.scope .provider .ban .«对应对话随反馈用于训练» s .feedbackOnly = .yes ∧
    paragraph_9648.scope .provider .effect .«保留对应对话并作为反馈组成存储» s = .yes ∧
    paragraph_3253.scope .provider .effect .«存相关对话作为反馈组成» s = .yes ∧
    paragraph_7706.scope .provider .possibility .«使用去标识内容与反馈训练改进» s = .yes ∧
    paragraph_15052.scope .provider .ban .«原始输入直接训练» s = .yes := by decide +kernel

/-- Check the general permission separately. A connector rule is
    compared to the policy, not assigned priority over the contract. -/
def rating (viaGoogle derived : Truth) : Evidence
  | .«连接谷歌服务» | .«与隐私政策不一致» | .«已去标识» | .«无法合理关联个人»
  | .«提供反馈» | .«授权任务» => .yes
  | .«数据来自谷歌接口» => viaGoogle
  | .«来自该接口数据的衍生数据» => derived
  | .«经谷歌连接器取得数据» => either viaGoogle derived
  | _ => .unknown

def trainingBlock (s : Evidence) :=
  paragraph_3884.scope .provider .ban .«用于创建训练微调评测改进通用模型» s

theorem lineage (viaGoogle derived : Truth) :
    let s := rating viaGoogle derived
    paragraph_9648.scope .provider .permission .«自行选择方式使用反馈» s = .yes ∧
    paragraph_944.scope .parties .effect .«隐私政策不组成协议» s = .yes ∧
    paragraph_7706.scope .provider .possibility .«使用去标识内容与反馈训练改进» s = .yes ∧
    paragraph_29808.scope .parties .effect .«接口数据适用额外处理条款和限制» s = .yes ∧
    paragraph_261.scope .parties .priority .«连接须知仅在不一致范围优先» s = either viaGoogle derived ∧
    paragraph_3643.scope .provider .possibility .«模型推理理解生成与执行» s = .yes ∧
    trainingBlock s = either viaGoogle derived ∧
    paragraph_9638.scope .provider .duty .«同样适用于聚合匿名等衍生数据» s = .yes := by
  cases viaGoogle <;> cases derived <;> decide +kernel

/-- Proposed screening only for the data-origin restriction. Passing is
    not a positive training entitlement. -/
def cleared (s : Evidence) :=
  both (paragraph_7706.scope .provider .possibility .«使用去标识内容与反馈训练改进» s)
    (invert (trainingBlock s))

theorem excludeUnknown (viaGoogle derived : Truth) :
    (cleared (rating viaGoogle derived) = .yes ↔ viaGoogle = .no ∧ derived = .no) ∧
    cleared (rating .no .unknown) = .unknown ∧
    cleared (rating .no .yes) = .no ∧ cleared (rating .no .no) = .yes := by
  cases viaGoogle <;> cases derived <;> decide +kernel

theorem repositories :
    let s := observe [.«使用AI功能», .«生成完成», .«模型接口推理», .«云基础设施托管»,
      .«已断开谷歌服务», .«进入对话历史»] [.«收谷歌数据删除请求»]
    let later := observe [.«已删除账号», .«投诉诉讼监管事项», .«收谷歌数据删除请求»] []
    paragraph_13853.scope .external .effect .«作为受托人在新加坡按指示处理输入» s = .yes ∧
    paragraph_16398.scope .provider .effect .«用阿里云新加坡存处理用户输入账户等» s = .yes ∧
    paragraph_16644.scope .external .duty .«及时删除相关输入» s = .yes ∧
    paragraph_22168.scope .provider .effect .«仍保留» later = .yes ∧
    paragraph_8558.scope .provider .duty .«停止经该授权取新数据» s = .yes ∧
    paragraph_8887.scope .provider .possibility .«旧对话或输出仍在» s = .yes ∧
    paragraph_9180.scope .provider .effect .«不删除谷歌原始数据» s = .yes ∧
    paragraph_9180.scope .provider .duty .«依适用法谷歌政策与保留要求删除或另处理» s = .no ∧
    paragraph_9180.scope .provider .duty .«依适用法谷歌政策与保留要求删除或另处理» later = .yes ∧
    paragraph_7224.scope .provider .possibility .«依保留设置删除机制及谷歌要求保存» s = .yes := by
  decide +kernel

theorem separateControls :
    let s := observe [.«使用营销Cookie», .«符合法律要求», .«列为必要»] []
    paragraph_4249.scope .provider .ban .«用于广告衡量商业画像信用评估或借贷» s = .yes ∧
    paragraph_5274.scope .provider .ban .«向广告网络数据经纪与转售者披露» s = .yes ∧
    paragraph_3476.scope .provider .effect .«跟踪浏览并与广告主共享用于定向及衡量» s = .yes ∧
    paragraph_5902.scope .user .duty .«逐设备逐浏览器设置偏好» s = .yes ∧
    paragraph_5483.scope .user .effect .«无法禁用» s = .yes ∧
    paragraph_17825.scope .provider .possibility .«向推广分析伙伴共享部分自动采集设备数据作推广衡量» s = .yes ∧
    paragraph_27057.scope .user .permission .«据第十一节行权» s .contactAsPrinted = .yes ∧
    paragraph_29439.scope .user .permission .«经隐私邮箱联系» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenFeedback
