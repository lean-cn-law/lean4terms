import Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Vision.Observed20261220H10b397e4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Algorithms.Updated20260420H39efa183.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Complaints.Updated20260420H4a2292fc.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearVisionFlow
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724
  (paragraph_9733)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
  (paragraph_9894 paragraph_9982 paragraph_10355 paragraph_10473 paragraph_8066
   paragraph_22607)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Vision.Observed20261220H10b397e4
  (paragraph_1288 paragraph_1731 paragraph_286 paragraph_1542 paragraph_1424
   paragraph_734 paragraph_1051 paragraph_384 paragraph_857 paragraph_603
   paragraph_2484 paragraph_2016)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90
  (paragraph_11741 paragraph_10481 paragraph_19093 paragraph_12001 paragraph_7525
   paragraph_7746 paragraph_23667 paragraph_20743)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc
  (paragraph_7650 paragraph_7720)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Algorithms.Updated20260420H39efa183
  (paragraph_1519)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Complaints.Updated20260420H4a2292fc
  (paragraph_1240 paragraph_1164 paragraph_852 paragraph_899)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Same location in two linked versions. A preconfigured task does not
    by itself establish a current authorization for a second person. -/
theorem links :
    let first := observe [.«首次开启视觉总开关», .«开启环境视觉感知»,
      .«拟拍录含他人画面或声音», .«触发条件达成»] []
    paragraph_9733.scope .provider .effect .«主动执行相应操作» first = .yes ∧
    paragraph_9733.scope .provider .effect .«画集默认开» first = .unknown ∧
    paragraph_9894.scope .provider .ban .«默认开启感知» first = .yes ∧
    paragraph_9982.scope .provider .effect .«画集默认开» first = .yes ∧
    paragraph_1288.scope .user .duty .«主动勾选授权后才可开启» first = .yes ∧
    paragraph_11741.scope .provider .effect .«画集默认开» first = .yes ∧
    paragraph_10481.needs.contains "用户服务协议@AQDL" = true ∧
    paragraph_11741.needs.contains "用户服务协议@AQD" = true ∧
    paragraph_1731.scope .user .duty .«事先告知在场人员并获同意尊重拒绝» first = .yes ∧
    paragraph_19093.scope .user .duty .«事先告知在场人员并获同意» first
      (toward := some .otherUser) = .yes := by decide +kernel

def returning := observe [.«视觉总开关关闭», .«选择关总开关», .«已确认关闭»] []

theorem reopen :
    let later := observe [.«首次已确认», .«再次开启感知», .«开启视觉总开关»,
        .«开启环境视觉感知»] [.«首次开启视觉总开关»]
    let pause := observe [.«临时关闭感知»] []
    paragraph_286.scope .provider .effect .«停全部感知子功能并保留其状态» returning = .yes ∧
    paragraph_1542.scope .provider .effect .«停传感器» returning = .yes ∧
    paragraph_1288.scope .user .noDuty .«重复确认» later = .yes ∧
    paragraph_1424.scope .provider .effect .«画集默认开» later .firstDefault = .no ∧
    paragraph_1424.scope .provider .effect .«画集默认开» later .resetDefault = .yes ∧
    paragraph_9982.scope .provider .effect .«画集默认开» later = .yes ∧
    paragraph_734.scope .provider .ban .«采灰度或触发任务» pause = .yes ∧
    paragraph_734.scope .provider .effect .«不影响授权与任务设置» pause = .yes := by decide +kernel

def room := observe [.«视觉感知运行», .«编排并激活场景任务», .«识别命中»,
      .«场景任务已设», .«触发会议室纪要任务», .«仅关闭画集», .«任务涉及摄像录音位置等敏感信息»]
      [.«手动上传彩照», .«画集开启»]

/-- A session state in a proposed interface. start models a successful
    activation of a matching task. The explicit exit event is an input. -/
def recordingAfter (exit : Truth) :=
  let start := paragraph_1051.scope .provider .effect .«开录音生成记录» room
  let separate := paragraph_10355.scope .provider .effect .«仅拉起不主动关闭»
    (observe [.«持续性服务任务»] [])
  both (both start separate) (invert exit)

theorem continuing (exit : Truth) :
    let off := observe [.«视觉总开关关闭», .«持续性服务任务», .«正在录音», .«任务关闭»]
      [.«视觉感知运行»]
    paragraph_384.scope .provider .ban .«再拍彩照或记录画集» room = .yes ∧
    paragraph_857.scope .provider .ban .«灰度上传或云处理» room = .yes ∧
    paragraph_603.scope .provider .effect .«自动触发对应任务» room = .yes ∧
    paragraph_12001.scope .provider .effect .«免逐次确认执行» room = .yes ∧
    paragraph_12001.scope .provider .duty .«取得单独同意» room = .yes ∧
    paragraph_12001.scope .provider .duty .«同步停监测相应触发条件» off = .yes ∧
    paragraph_10473.scope .provider .effect .«停全部感知含画集与场景服务» off = .yes ∧
    paragraph_2484.scope .user .duty .«明确指令退出» off = .yes ∧
    paragraph_2016.scope .provider .effect .«指示灯等对外提示» off = .yes ∧
    recordingAfter exit = invert exit ∧ recordingAfter .no = .yes ∧
    recordingAfter .unknown = .unknown ∧ recordingAfter .yes = .no := by
  cases exit <;> decide +kernel

theorem channels :
    let s := observe [.«触发会议室纪要任务», .«开录音麦克风», .«使用录音纪要», .«使用录音»]
      [.«开启人声增强», .«使用AI听记», .«录音转写总结», .«对话翻译»]
    let cloud := observe [.«录音转写总结», .«使用AI听记», .«通义千问模型»] []
    paragraph_1051.scope .provider .effect .«开录音生成记录» s = .yes ∧
    paragraph_8066.scope .provider .effect .«记录周边录音传存手机» s = .yes ∧
    paragraph_8066.scope .provider .effect .«上传录音云端算法处理回传» s = .no ∧
    paragraph_7525.scope .provider .ban .«收集声纹信息» s = .yes ∧
    paragraph_7525.scope .provider .possibility .«借第三方生成服务算法转写总结» s = .yes ∧
    paragraph_7746.scope .provider .effect .«录音上云转文字回传存手机» s = .no ∧
    paragraph_7650.scope .provider .effect .«向阿里云传去标识语音及用户对话内容» s = .no ∧
    paragraph_7746.scope .provider .effect .«录音上云转文字回传存手机» cloud = .yes ∧
    paragraph_1519.scope .provider .effect .«列意图分类问答翻译纪要转写» cloud = .yes ∧
    paragraph_7650.scope .provider .effect .«向阿里云传去标识语音及用户对话内容» cloud = .yes ∧
    paragraph_7720.scope .provider .effect .«服务端接口传输» cloud = .yes := by decide +kernel

theorem complaint :
    let other := observe [.«收到有效通知», .«初步权属证明», .«其他形式有效通知»,
      .«认为其他问题有必要反映», .«已反映»] []
    let written := observe [.«书面通知», .«非本人投诉», .«合格投诉», .«已进入处理流程»,
      .«本人监护人近亲属或其他有权主体提出相关请求»] []
    paragraph_22607.scope .provider .duty .«及时受理处理并反馈» other = .yes ∧
    paragraph_23667.scope .provider .duty .«依法及时采取必要措施并反馈» other = .yes ∧
    paragraph_1240.scope .provider .disclaimer .«上述时间处理完毕保证» other = .yes ∧
    paragraph_1164.scope .provider .duty .«进入流程后五至十工作日内处理完并反馈» other = .unknown ∧
    paragraph_852.scope .user .duty .«提供获取路径及产品中具体位置等» written = .yes ∧
    paragraph_899.scope .user .duty .«另附投诉方身份证明及签章授权文件» written = .yes ∧
    paragraph_1164.scope .provider .duty .«进入流程后五至十工作日内处理完并反馈» written = .yes ∧
    paragraph_20743.scope .provider .duty .«十五天内答复» written = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.WearVisionFlow
