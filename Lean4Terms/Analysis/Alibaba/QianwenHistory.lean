import Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Model.Observed20261220H1c72df91.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Memory.Updated20260731H6cf7ece7.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Theater.Observed20261220H1ad707f5.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenHistory
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393
  (paragraph_9517 paragraph_2537 paragraph_7324 paragraph_8408 paragraph_8318
   paragraph_8006 paragraph_1527)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787
  (paragraph_1891 paragraph_2042 paragraph_12333 paragraph_12759 paragraph_3058
   paragraph_2787 paragraph_3677 paragraph_3827 paragraph_3296 paragraph_2462)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Model.Observed20261220H1c72df91
  (paragraph_1852 paragraph_2021)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Memory.Updated20260731H6cf7ece7
  (paragraph_545 paragraph_657 paragraph_1053 paragraph_806)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Theater.Observed20261220H1ad707f5
  (paragraph_551 paragraph_1081 paragraph_848 paragraph_1020 paragraph_1220
   paragraph_509)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02
  (paragraph_544 paragraph_328)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare the same utterance stored in two different objects. A model
    training rule does not automatically apply to saved memory. -/
def sample (masked anonymous : Truth) : Evidence
  | .«安全加密处理» | .«不希望用于训练» | .«不希望其他输入用于评测优化» => .yes
  | .«严格去标识» | .«输入已去标识» => masked
  | .«无法重新识别特定个人» => anonymous
  | _ => .unknown

theorem background (masked anonymous : Truth) :
    let s := sample masked anonymous
    paragraph_9517.scope .provider .permission .«为提供维护开发改进服务使用内容» s = both masked anonymous ∧
    paragraph_1891.scope .provider .possibility .«随机抽取少量输入及上下文用于产品分析模型评测算法优化»
      s = both masked anonymous ∧
    paragraph_1852.scope .provider .possibility .«用主动输入及对应回复训练» s = both masked anonymous ∧
    paragraph_2042.scope .provider .ban .«已保存记忆用于模型训练» s = .yes ∧
    paragraph_1852.scope .user .permission .«联系平台» s = .yes ∧
    paragraph_12333.scope .user .permission .«客服在线提交撤回或依九条联系» s = .yes ∧
    paragraph_12759.scope .provider .duty .«停止基于该同意的处理» s = .unknown := by
  cases masked <;> cases anonymous <;> decide +kernel

theorem resurfacing :
    let off := observe [.«记忆已关», .«相应模式历史参考已关»] [.«记忆开启»]
    let onAgain := observe [.«重新开启记忆», .«该记忆未删除», .«相应模式历史参考已关»] []
    let gone := observe [.«记忆被删除», .«删除该段历史对话», .«已撤回同意»] []
    paragraph_2042.scope .provider .effect .«已存记忆仅作个性化回复» off = .yes ∧
    paragraph_545.scope .provider .ban .«基于已有记忆回复» off = .yes ∧
    paragraph_657.scope .provider .effect .«不自动删除已存记忆» off = .yes ∧
    paragraph_657.scope .user .permission .«逐条删除或对话要求忘记» off = .no ∧
    paragraph_545.scope .provider .effect .«重新参考» onAgain = .yes ∧
    paragraph_1053.scope .provider .ban .«该模式参考历史生成回复» onAgain = .yes ∧
    paragraph_657.scope .provider .possibility .«停止参考可能延迟» gone = .yes ∧
    paragraph_806.scope .provider .effect .«停止参考存在延迟» gone = .yes ∧
    paragraph_12759.scope .provider .duty .«停止基于该同意的处理» gone = .yes := by decide +kernel

theorem remake :
    let s := observe [.«选择公开发布小剧场视频», .«使用小剧场视频生成», .«小剧场视频生成完毕»,
      .«他人用本人分身生成内容», .«调整形象权限», .«形象权限设为仅自己»]
      [.«用户明确授权», .«选择删除生成记录»]
    paragraph_2537.needs.contains "小剧场须知@AQG" = true ∧
    paragraph_551.scope .provider .duty .«自动删除面部特征数据» s = .yes ∧
    paragraph_3058.scope .provider .duty .«删除且不另存临时面部特征数据» s = .yes ∧
    paragraph_1081.scope .otherUser .permission .«翻拍该公开视频» s = .yes ∧
    paragraph_848.scope .provider .duty .«及时消息通知» s = .yes ∧
    paragraph_1020.scope .provider .effect .«不影响已生成视频» s = .yes ∧
    paragraph_1220.scope .provider .effect .«已发布视频不再支持他人翻拍» s = .yes ∧
    paragraph_2787.scope .provider .duty .«同步删除对应内容» s = .no ∧
    paragraph_1220.scope .provider .effect .«已发布视频不再支持他人翻拍»
      (observe [.«删除已录制分身»] []) = .unknown := by decide +kernel

theorem watermark :
    let s := observe [.«已申请移除显式标识», .«已获无显式标识内容»,
      .«已申请并获取无显式标识内容», .«发布AI生成合成内容», .«平台或场景要求标识»] []
    paragraph_7324.scope .provider .duty .«添加隐式标识» s .bothMarks = .no ∧
    paragraph_7324.scope .provider .duty .«添加隐式标识» s .visibleOnly = .yes ∧
    paragraph_8408.scope .provider .effect .«文件仍含溯源隐标» s = .yes ∧
    paragraph_8318.scope .provider .duty .«至少保存六个月» s = .yes ∧
    paragraph_8006.scope .user .duty .«自加合规标识使最终用户知晓» s = .yes ∧
    paragraph_544.scope .user .duty .«主动声明并用传播平台标识功能标注» s = .yes ∧
    paragraph_2021.scope .anyone .ban .«技术删除篡改隐匿深度合成标识» s = .yes ∧
    paragraph_509.scope .user .ban .«技术去除视频自动显隐标识» s = .yes := by decide +kernel

theorem sensitive :
    let s := observe [.«绑定第三方健康应用», .«单独授权同意», .«导入运动健康数据», .«咨询健康»,
      .«解绑健康应用», .«App通话», .«纪要转写完成»] [.«改进音视频通话开关开启»]
    paragraph_328.scope .user .ban .«本人或他人敏感个人信息» s .common .input = .yes ∧
    paragraph_3677.scope .provider .effect .«从绑定健康应用读取导入运动健康数据建档问答» s = .yes ∧
    paragraph_3827.scope .provider .ban .«用于画像营销或超授权访问» s = .yes ∧
    paragraph_3827.scope .provider .duty .«停止导入新数据» s = .yes ∧
    paragraph_1527.scope .user .ban .«作为医疗决策依据» s = .yes ∧
    paragraph_3296.scope .provider .effect .«抽取语音及画面去标识后训练或优化» s = .no ∧
    paragraph_2462.scope .provider .duty .«自动删除声纹特征» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QianwenHistory
