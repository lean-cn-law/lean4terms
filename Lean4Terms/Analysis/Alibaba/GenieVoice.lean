import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Algorithms.Updated20231020Hf107bc48.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieVoice
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Algorithms.Updated20231020Hf107bc48
  (paragraph_934 paragraph_1689 paragraph_1318)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced
  (paragraph_7705 paragraph_23244 paragraph_9277 paragraph_10093 paragraph_15614
   paragraph_6980 paragraph_18853)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d
  (paragraph_3691 paragraph_843 paragraph_6226)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60
  (paragraph_7109 paragraph_7357 paragraph_7321 paragraph_10776 paragraph_11255
   paragraph_16765)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Distinct switches and separate purposes. The last flag is a request
    to delete recommendation data, not a completed deletion. -/
def toggles (audio support request : Truth) : Evidence
  | .«关闭个性化推荐» | .«唤醒设备» | .«使用智能客服» | .«沟通记录去标识化»
  | .«不能识别身份» | .«同轮对话» | .«收集语音素材» | .«使用生成聊天» => .yes
  | .«已关闭语音训练» => audio
  | .«关闭客服训练开关» => support
  | .«提出删除请求» => request
  | _ => .unknown

theorem switches (audio support request : Truth) :
    let s := toggles audio support request
    paragraph_934.scope .user .permission .«通过关于天猫精灵的设置关闭个性化推荐» s = .yes ∧
    paragraph_7705.scope .provider .duty .«联系技术人员删除相关信息» s = request ∧
    paragraph_23244.scope .provider .effect .«启麦自动记录会话音频并执行指令» s = .yes ∧
    paragraph_23244.scope .provider .possibility .«以语音素材训练改进模型» s = invert audio ∧
    paragraph_9277.scope .provider .effect .«用沟通记录内容训练客服模型» s = invert support ∧
    paragraph_9277.scope .provider .possibility .«同轮用上下文回答» s = .yes ∧
    paragraph_1689.scope .provider .effect .«具上下文记忆生成反馈文本» s = .yes := by
  cases audio <;> cases support <;> cases request <;> decide +kernel

theorem twoHelpdesks :
    let s := observe [.«使用智能客服», .«关闭客服训练开关», .«沟通记录去标识化», .«不能识别身份»]
      [.«无法重新识别»]
    paragraph_9277.scope .provider .duty .«停用上述信息训练» s = .yes ∧
    paragraph_3691.scope .provider .effect .«用沟通记录内容训练客服模型» s = .yes ∧
    paragraph_3691.scope .provider .duty .«停用上述信息训练» s = .unknown ∧
    paragraph_843.scope .parties .priority .«商城隐私» s = .unknown ∧
    paragraph_6226.scope .provider .effect .«用于机器学习训练分析辅助产品体验及商业决策» s = .no ∧
    paragraph_10093.scope .provider .effect .«用于机器学习训练分析辅助产品体验及商业决策» s = .no := by
  decide +kernel

theorem material :
    let s := observe [.«遵约守法», .«使用人工智能服务», .«提供改进智能服务», .«充分保障个人权益»,
      .«实现智能服务目的», .«发布或传播非真实生成信息», .«属语音素材», .«已关闭语音训练»]
      [.«平台及权利人书面同意»]
    let log := observe [.«调试完成», .«排除故障»] [.«属语音素材»]
    paragraph_7109.scope .user .effect .«输入及相应输出权益归用户或合法权利人» s = .yes ∧
    paragraph_7357.scope .provider .permission .«处理输入及反馈训练优化模型» s = .yes ∧
    paragraph_7357.scope .provider .permission .«存储使用输出及使用记录» s = .yes ∧
    paragraph_7321.scope .user .ban .«用生成结果训练或优化模型» s = .yes ∧
    paragraph_10776.scope .user .duty .«依法显著标识» s = .yes ∧
    paragraph_23244.scope .provider .duty .«停止用音频文件训练» s = .yes ∧
    paragraph_15614.scope .provider .duty .«语音素材最长保存一百八十日» s = .yes ∧
    paragraph_15614.scope .provider .duty .«语音素材最长保存一百八十日» log = .no ∧
    paragraph_6980.scope .provider .duty .«二十四小时内删除系统日志» log = .yes := by decide +kernel

def scrutiny (confirmed reason : Truth) : Evidence
  | .«接获违法违规举报» | .«接获举报或投诉» | .«低置信度»
  | .«自动决定显著影响合法权益» => .yes
  | .«侵害其他用户权益» | .«侵害公共利益» => .no
  | .«确认违反协议» => confirmed
  | .«侵害商业秘密» => reason
  | _ => .unknown

theorem scrutinySteps (confirmed reason : Truth) :
    let s := scrutiny confirmed reason
    paragraph_1318.scope .provider .effect .«引入人工审核» s = .yes ∧
    paragraph_11255.scope .provider .power .«不经通知删屏内容» s = .yes ∧
    paragraph_16765.scope .provider .power .«不经通知删除并警告限功暂停封禁关闭账号» s = confirmed ∧
    paragraph_18853.scope .user .claim .«要求解释» s = .yes ∧
    paragraph_18853.scope .provider .duty .«提供申诉方法» s = invert reason := by
  cases confirmed <;> cases reason <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.GenieVoice
