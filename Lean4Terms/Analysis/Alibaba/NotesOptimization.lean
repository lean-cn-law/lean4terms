import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49.Agreement

namespace Lean4Terms.Analysis.Alibaba.NotesOptimization
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
  (paragraph_2765 paragraph_4749 paragraph_2658)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0
  (paragraph_654 paragraph_754 paragraph_603)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_3459 paragraph_3530 paragraph_3208 paragraph_8851 paragraph_9055)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
  (paragraph_7508 paragraph_6509 paragraph_1525)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da
  (paragraph_2230)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747
  (paragraph_662 paragraph_1215)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49
  (paragraph_3756 paragraph_3857 paragraph_5511)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem rating (unrecoverable : Truth) :
    let s : Evidence := fun
      | .«不可复原匿名统计» => unrecoverable
      | .«点击负面反馈» | .«只点正面或负面反馈» | .«反映转写纪要不准» => .yes
      | .«主动选择服务优化» | .«主动授权听记优化» | .«规定目的必要技术日志» => .no
      | _ => .unknown
    paragraph_2765.scope .provider .duty .«按反馈规则处理相关反馈» s = .yes ∧
    paragraph_654.scope .provider .duty .«只作匿名统计» s = .yes ∧
    paragraph_3459.scope .provider .ban .«使用听记内容优化服务» s = .yes ∧
    paragraph_654.scope .provider .ban .«使用听记内容优化服务» s = .yes ∧
    paragraph_754.scope .parties .effect .«不影响钉钉听记其他功能» s = .yes ∧
    paragraph_7508.scope .parties .effect .«不视为本条训练改进优化使用» s = unrecoverable := by
  cases unrecoverable <;> decide +kernel

/-- For the same non-anonymous material, can separate consent by
    itself remove both prohibitions? Assume no statutory exception. -/
def joint (policy consent : Truth) : Evidence := fun
  | .«政策另定» => policy
  | .«优化单独同意» => consent
  | .«规定目的必要技术日志» | .«不可复原匿名统计» | .«法律另定» => .no
  | _ => .unknown

def ban (r : Reading) (policy consent : Truth) : Truth :=
  let s := joint policy consent
  either (paragraph_7508.scope .provider .ban .«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品» s)
    (paragraph_4749.scope .provider .ban .«以用户数据训练模型或改进优化自身产品服务» s r)

theorem combined (policy consent : Truth) :
    let s := joint policy consent
    paragraph_4749.scope .provider .ban .«以用户数据训练模型或改进优化自身产品服务» s
      .exceptionNeedsSeparate = invert (both policy consent) ∧
    paragraph_4749.scope .provider .ban .«以用户数据训练模型或改进优化自身产品服务» s
      .policyIndependent = invert policy ∧
    ban .exceptionNeedsSeparate policy consent = .yes ∧
    ban .policyIndependent policy consent = .yes ∧
    paragraph_6509.scope .parties .effect .«许可不转让用户内容知产且不含使用内容训练模型或改进优化产品» s = .yes := by
  cases policy <;> cases consent <;> decide +kernel

theorem elective (priority : Truth) :
    let s : Evidence := fun
      | .«平台明确指定优先» => priority
      | .«主动选择服务优化» | .«同意反馈规则» | .«主动授权听记优化» | .«使用听记优化服务» |
        .«单独同意服务优化» | .«听记生成服务» | .«其他文件不一致» | .«提供服务所必需受托方» => .yes
      | .«订单另约» | .«企业采购另约» | .«规定目的必要技术日志» | .«不可复原匿名统计» => .no
      | _ => .unknown
    paragraph_3530.scope .provider .duty .«仅将所选转录修改音视频会议与参会人发起人标识设备参数等用于评估改进转写总结»
      s = .yes ∧
    paragraph_603.scope .provider .effect .«依第三条处理个人信息供听记质量优化» s = .yes ∧
    paragraph_754.scope .provider .effect .«自行或委托合作模型方经模型处理» s = .yes ∧
    paragraph_2658.scope .parties .priority .«听记生成处理依所称钉钉AI服务个人信息处理规则» s = .yes ∧
    paragraph_1525.scope .parties .priority .«其他文件依明确指定优先» s = priority ∧
    paragraph_7508.scope .external .ban .«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品» s = .yes := by
  cases priority <;> decide +kernel

theorem input (training : Truth) :
    let meeting : Evidence := fun
      | .«单独授权模型训练» | .«用户单独同意训练» => training
      | .«钉钉AI服务» | .«受托模型提供方» => .yes
      | .«经炼丹炉自建AI» | .«经炼丹炉委托定制AI» | .«市场第三方AI» => .no
      | _ => .unknown
    let custom := observe [.«经炼丹炉自建AI», .«训练数据经前述处理», .«加入新数据训练微调开发»]
      [.«已单独授权»]
    paragraph_3208.scope .provider .ban .«用会议内容训练模型» meeting = invert training ∧
    paragraph_8851.scope .provider .ban .«将数据用于模型训练» meeting = invert training ∧
    paragraph_2230.scope .user .advice .«查个人信息处理规则» meeting = .yes ∧
    paragraph_9055.scope .provider .priority .«钉钉AI信息处理以专项规则为准» meeting = .yes ∧
    paragraph_662.scope .parties .effect .«本规则不适用» meeting = .no ∧
    paragraph_1215.scope .provider .ban .«输入用于模型训练优化» meeting = .yes ∧
    paragraph_1215.scope .external .ban .«输入用于模型训练优化» meeting = .yes ∧
    paragraph_662.scope .parties .effect .«本规则不适用» custom = .yes ∧
    paragraph_3756.scope .provider .ban .«留存相关训练数据» custom = .yes ∧
    paragraph_3857.scope .provider .permission .«查看下载编辑授权模型或数据» custom = .no ∧
    paragraph_5511.scope .user .liability .«自担责任» custom = .yes := by
  cases training <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.NotesOptimization
