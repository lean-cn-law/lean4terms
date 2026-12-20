import Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkOptimization
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e
  (paragraph_9471 paragraph_12771 paragraph_10783)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa
  (paragraph_8701 paragraph_5651 paragraph_11472 paragraph_11546 paragraph_2013
   paragraph_6151 paragraph_2190 paragraph_8012)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3
  (paragraph_9077 paragraph_9400 paragraph_9234 paragraph_2720 paragraph_11441
   paragraph_8067)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0
  (paragraph_254 paragraph_1599)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795
  (paragraph_5135 paragraph_11265 paragraph_11342 paragraph_8372 paragraph_2117)
open Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a
  (paragraph_1431 paragraph_3171)
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_7290 paragraph_7777)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The platform's licence and the user's data choices are assessed separately.
    The example concerns new processing of identifiable content that was typed
    as input. A request is not itself a successful withdrawal. -/
def later (grant ended : Truth) : Evidence
  | .«接受智能协议» | .«不愿数据用于训练优化» | .«优化产品服务及模型»
  | .«撤销个人信息供模型优化» | .«收到个人信息权利请求» => .yes
  | .«另行授予优化授权» => grant
  | .«已撤回优化授权» | .«已撤回授权» => ended
  | _ => .unknown

theorem consent (grant ended : Truth) :
    let s := later grant ended
    paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验»
      s .requestGrant = both grant (invert ended) ∧
    paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验»
      s .impliedGrant = invert ended ∧
    paragraph_8701.scope .provider .ban .«继续处理对应个人信息» s = ended ∧
    paragraph_9077.scope .provider .permission .«免费全球永久非独占可转让分许可再许可使用信息»
      s .common .input = .yes := by
  cases grant <;> cases ended <;> decide +kernel

/-- A proposed limit: only a positive grant with no effective withdrawal
    can support continued optimization of the same personal information.
    No rule here determines the treatment of anonymous statistics. -/
def prospective (grant ended : Truth) :=
  let s := later grant ended
  both (paragraph_9077.scope .provider .permission .«免费全球永久非独占可转让分许可再许可使用信息»
    s .common .input)
    (both (paragraph_9471.scope .provider .permission .«免费全球长期使用输入输出优化模型体验»
      s .requestGrant) (invert (paragraph_8701.scope .provider .ban .«继续处理对应个人信息» s)))

theorem limit (grant ended : Truth) :
    (prospective grant ended = .yes ↔ grant = .yes ∧ ended = .no) ∧
    prospective .yes .unknown = .unknown ∧ prospective .yes .yes = .no ∧
    prospective .yes .no = .yes := by
  cases grant <;> cases ended <;> decide +kernel

theorem request :
    let s := observe [.«撤销优化授权», .«不愿数据用于训练优化», .«撤销个人信息供模型优化»,
      .«收到个人信息权利请求», .«通过所列途径提出相关请求», .«联系保护负责人»] []
    paragraph_9471.scope .user .duty .«依第十二条第三项联系» s .contactAsPrinted = .yes ∧
    paragraph_12771.scope .user .permission .«经我的设置客服咨询反馈» s = .yes ∧
    paragraph_254.scope .user .permission .«依隐私政策第八条联系要求撤回» s = .yes ∧
    paragraph_1599.scope .user .permission .«经公示隐私邮箱联系» s = .yes ∧
    paragraph_1599.scope .provider .duty .«及时响应并十五天内回复» s = .yes ∧
    paragraph_5135.scope .user .permission .«依第八条联系要求撤回训练优化» s = .yes ∧
    paragraph_11265.scope .provider .duty .«及时响应且十五天内回复» s = .yes ∧
    paragraph_11342.scope .user .duty .«注明与夸克有关并说明具体事实» s = .yes ∧
    paragraph_5651.scope .user .permission .«依第八条联系要求撤回训练优化» s = .yes ∧
    paragraph_11472.scope .provider .duty .«及时响应且十五天内回复» s = .yes ∧
    paragraph_11546.scope .user .duty .«注明与造点产品应用有关并说明事实» s = .yes ∧
    paragraph_8701.scope .provider .ban .«继续处理对应个人信息» s = .unknown := by
  decide +kernel

def secured (irreversible : Truth) : Evidence
  | .«安全加密» | .«严格去标识化» | .«已收集交互资料» | .«为实现AI服务»
  | .«使用拍照答疑» | .«使用夸克智能» | .«已撤回授权» => .yes
  | .«无法重新识别特定个人» => irreversible
  | _ => .unknown

theorem dataClasses (irreversible : Truth) :
    let s := secured irreversible
    paragraph_5651.scope .provider .possibility .«随机抽取部分收集信息作机器学习训练分析改善体验辅助决策»
      s = irreversible ∧
    paragraph_5135.scope .provider .possibility .«部分输入使用等信息用于机器学习训练分析改进模型体验辅助决策»
      s = irreversible ∧
    paragraph_254.scope .provider .possibility .«利用所收数据及对应模型回复训练优化模型» s = irreversible ∧
    paragraph_1431.scope .provider .ban .«将历史主动输入用于其他目的» s = .yes ∧
    paragraph_3171.scope .provider .ban .«将排错信息用于其他目的» s = .yes ∧
    paragraph_7290.scope .provider .permission .«存储使用输出和使用记录» s = .yes ∧
    paragraph_8372.scope .user .effect .«不影响此前获授权处理» s = .yes := by
  cases irreversible <;> decide +kernel

theorem audience :
    let s := observe [.«已上传», .«上传图片», .«使用AI生图», .«网站选择Midjourney模型»,
      .«优化产品服务及模型», .«第八点四AI服务»]
      [.«上传且发布», .«已发布», .«发布至灵感社区», .«公开上传发布作品»]
    paragraph_2013.scope .provider .effect .«服务端把图片转译为形状色彩数值等» s = .yes ∧
    paragraph_6151.scope .provider .effect .«将文本参考图预置指令供小船创意造图» s = .yes ∧
    paragraph_2190.scope .provider .effect .«公开昵称头像关注粉丝获赞用量点赞记录» s = .no ∧
    paragraph_9077.scope .provider .permission .«免费全球永久非独占可转让分许可再许可使用信息»
      s .common .input = .yes ∧
    paragraph_9400.scope .provider .permission .«跨产品自行或许可第三方宣传营销研究使用开发»
      s .postedOnly = .no ∧
    paragraph_9400.scope .provider .permission .«跨产品自行或许可第三方宣传营销研究使用开发»
      s .followsUpload = .yes ∧
    paragraph_9234.scope .otherUser .permission .«用上传发布内容在造点创作发布» s = .no ∧
    paragraph_7777.scope .user .effect .«有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用»
      s = .no := by decide +kernel

theorem deletion :
    let s := observe [.«已登录», .«已撤回授权», .«申请无显式标识内容»]
      [.«账号注销删除», .«协议终止»]
    paragraph_8012.scope .user .permission .«查删AI创作记录» s = .yes ∧
    paragraph_8701.scope .provider .ban .«继续处理对应个人信息» s = .yes ∧
    paragraph_2720.scope .provider .duty .«删除或匿名化账号内信息» s = .no ∧
    paragraph_11441.scope .provider .noDuty .«向用户或指定第三方披露账户信息» s = .no ∧
    paragraph_2117.scope .user .permission .«手动删除生成记录» s = .yes ∧
    paragraph_10783.scope .provider .duty .«依法记录申请人信息与相关操作日志并至少保存六个月» s = .yes ∧
    paragraph_8067.scope .provider .duty .«依法记录申请人信息与相关操作日志并至少保存六个月» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkOptimization
