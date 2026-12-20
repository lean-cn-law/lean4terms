import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Algorithms.Observed20261220Hcf2a8782.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingTraining
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_8851 paragraph_7660 paragraph_18934 paragraph_14627 paragraph_14700)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970
  (paragraph_900 paragraph_927)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Algorithms.Observed20261220Hcf2a8782
  (paragraph_2306 paragraph_1932)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
  (paragraph_5141 paragraph_4937 paragraph_2418 paragraph_4576 paragraph_6072)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0
  (paragraph_603 paragraph_754)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_4336)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747
  (paragraph_1215)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741
  (paragraph_10906 paragraph_10820)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A sample can be unidentifiable in the training environment without
    establishing that reversal is impossible. The separate gate asks
    whether the sample is still "your data" in the general promise. -/
def estimate (reversible authorized : Truth) : Truth :=
  let s : Evidence := fun
    | .«单独授权模型训练» => authorized
    | _ => .unknown
  both reversible (paragraph_8851.scope .provider .ban .«将数据用于模型训练» s)

theorem consultation (reversible authorized : Truth) :
    let s : Evidence := fun
      | .«经客服咨询» | .«客服沟通» | .«已去标识化» | .«无法识别用户身份» |
        .«使用智能客服» => .yes
      | .«单独授权模型训练» => authorized
      | _ => .unknown
    paragraph_900.scope .provider .possibility .«收账号工单内容联系方式沟通记录» s = .yes ∧
    paragraph_927.scope .parties .effect .«用于客服服务» s = .yes ∧
    paragraph_7660.scope .provider .possibility .«为提供改进服务的合理需要使用客服信息问卷答复等» s =
      .yes ∧
    paragraph_2306.scope .provider .duty .«显著提示» s = .yes ∧
    paragraph_2306.scope .provider .effect .«按问题抽样用于智能客服模型训练» s = .yes ∧
    paragraph_2306.scope .provider .permission .«将数据用于模型训练» s = .unknown ∧
    paragraph_18934.scope .parties .effect .«匿名化须无法识别且不可复原» s = .yes ∧
    paragraph_8851.scope .provider .ban .«将数据用于模型训练» s = invert authorized ∧
    estimate reversible authorized = both reversible (invert authorized) := by
  cases reversible <;> cases authorized <;> decide +kernel

/-- Candidate check for a narrow "your data" reading. Block unknown
    provenance from automatic reuse, preserve an explicit way to proceed.
    A broader reading needs authority even if anonymization is shown. -/
def allowSample (reversible authorized : Truth) : Bool :=
  reversible == .no || authorized == .yes

theorem proposed (reversible authorized : Truth) :
    let s : Evidence := fun
      | .«经客服咨询» | .«已去标识化» | .«无法识别用户身份» => .yes
      | .«单独授权模型训练» => authorized
      | _ => .unknown
    paragraph_2306.scope .provider .effect .«按问题抽样用于智能客服模型训练» s = .yes ∧
    paragraph_5141.scope .parties .effect .«与钉钉共用算法» s = .yes ∧
    paragraph_4937.scope .provider .ban .«将数据用于模型训练» s = invert authorized ∧
    (allowSample reversible authorized = true ↔ estimate reversible authorized = .no) ∧
    allowSample .unknown .unknown = false ∧ allowSample .yes .yes = true ∧
    allowSample .no .no = true ∧ estimate .yes .no = .yes := by
  cases reversible <;> cases authorized <;> decide +kernel

theorem separateModels (training : Truth) :
    let s : Evidence := fun
      | .«主动选择服务优化» | .«同意反馈规则» | .«使用听记优化服务» |
        .«主动授权听记优化» | .«使用生成式智能服务» |
        .«接受钉钉委托处理» | .«受托模型提供方» => .yes
      | .«用户单独同意训练» => training
      | _ => .unknown
    paragraph_603.scope .provider .effect .«依第三条处理个人信息供听记质量优化» s = .yes ∧
    paragraph_754.scope .provider .effect .«自行或委托合作模型方经模型处理» s = .yes ∧
    paragraph_2418.scope .provider .ban .«使用内容数据进行模型训练» s = invert training ∧
    paragraph_4336.scope .provider .ban .«使用内容数据训练或优化AI模型» s = .yes ∧
    paragraph_4576.scope .provider .priority .«AI信息处理依钉钉专项规则» s = .yes ∧
    paragraph_6072.scope .external .ban .«使用输入内容训练优化模型» s = .yes ∧
    paragraph_1215.scope .provider .ban .«输入用于模型训练优化» s = .yes ∧
    paragraph_1215.scope .external .ban .«输入用于模型训练优化» s = .yes := by
  cases training <;> decide +kernel

theorem human (high impact : Truth) :
    let s : Evidence := fun
      | .«高置信度» => high
      | .«低置信度» => invert high
      | .«纯自动决定影响合法权益» => impact
      | .«经指定渠道提出上述请求» => .yes
      | _ => .unknown
    paragraph_1932.scope .provider .effect .«算法直接完成审核» s = high ∧
    paragraph_1932.scope .provider .effect .«引入人工审核» s = invert high ∧
    paragraph_14627.scope .user .permission .«联系客服» s = impact ∧
    paragraph_14700.scope .provider .duty .«十五天内答复» s = .yes ∧
    paragraph_10906.scope .provider .duty .«及时受理处置反馈» s = .yes ∧
    paragraph_10820.scope .provider .duty .«立即处置保存记录» s = .unknown := by
  cases high <;> cases impact <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.DingTraining
