import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Agreement
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b.Agreement

namespace Lean4Terms.Analysis.Office.Channels
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
  (paragraph_2500 paragraph_4581 paragraph_3214 paragraph_3300)
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff
  (paragraph_18552 paragraph_9244 paragraph_22901 paragraph_22616 paragraph_4875
   paragraph_4805 paragraph_6116 paragraph_4174 paragraph_4608 paragraph_4695
   paragraph_5324 paragraph_5732 paragraph_5789)
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f
  (paragraph_10230 paragraph_10670 paragraph_11442)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_2838 paragraph_3053 paragraph_3843)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b
  (paragraph_1347 paragraph_979)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Channel configuration is not itself a Feishu grant. The second
    platform is not assumed to be a listed marketplace app or a native bot. -/
theorem distinct (grant sent : Truth) :
    let receiver : Evidence := fun
      | .«使用IM频道» => .yes
      | .«经IM频道收发消息» => sent
      | _ => .unknown
    let sender : Evidence := fun
      | .«已授权» => grant
      | .«使用开放或第三方产品» | .«管理员获企业授权» | .«拟开通并提供成员个人信息» => .yes
      | _ => .unknown
    paragraph_2500.scope .provider .effect .«读取配置的钉钉微信飞书等渠道连接信息» receiver = .yes ∧
    paragraph_2500.scope .provider .ban .«消息用于本功能以外目的» receiver = sent ∧
    paragraph_2500.scope .provider .duty .«消息仅用于保障正常运行» receiver = sent ∧
    paragraph_18552.scope .provider .effect .«依授权提供服务必要信息» sender = grant ∧
    paragraph_10230.scope .provider .effect .«向第三方传输供调用的相关数据» sender = .unknown ∧
    paragraph_10670.scope .organization .duty .«充分说明并取得成员明确同意» sender = .yes ∧
    paragraph_9244.scope .provider .effect .«处理入群后消息文档用于群内任务» sender = .unknown := by
  cases grant <;> cases sent <;> decide +kernel

/-- A proposed two-receipt check, scoped to an installation with two
    independently revocable routes. Each receipt certifies actual loss of
    effective access on its own route, not just sending a request. -/
def paths (feishu channel : Bool) : Bool × Bool :=
  let s := observe [.«使用开放平台产品后»] []
  (paragraph_22901.scope .user .permission .«在相应产品中撤回授权» s == .yes && feishu,
    paragraph_2500.scope .user .permission .«随时删除已配IM频道» s == .yes && channel)

theorem receipts (f q : Bool) :
    (let p := paths f q
     (p.1 && p.2) = true ↔ f = true ∧ q = true) ∧
    paths true false = (true, false) ∧ paths false true = (false, true) ∧
    (let revoked := observe [.«撤回同意或授权», .«特定功能依赖该信息», .«授权用户»] []
     let disconnected := observe [] [.«已撤回权限»]
     paragraph_22616.scope .provider .ban .«继续处理相应信息» revoked = .yes ∧
     paragraph_22616.scope .provider .effect .«不影响既往授权处理» revoked = .yes ∧
     paragraph_11442.scope .organization .power .«启停访问或第三方服务» revoked = .yes ∧
     paragraph_4581.scope .provider .duty .«停止收集对应权限信息» disconnected = .no) := by
  cases f <;> cases q <;> decide +kernel

theorem roles (host initiator : Truth) :
    let f : Evidence := fun
      | .«主持人» => host
      | .«已开启会议录制» | .«录制他人» | .«授权用户» | .«管理员开启» | .«内部会议录制» => .yes
      | _ => .unknown
    let d : Evidence := fun
      | .«会议发起人» => initiator
      | .«转写成功» | .«参会人» | .«开启会议听记» | .«云录制» => .yes
      | _ => .unknown
    let phone := observe [.«主动开启语音通话纪要»] []
    let upload := observe [.«上传录音»] []
    paragraph_4875.scope .user .permission .«共享给参会或相关人员» f = host ∧
    paragraph_4875.scope .user .effect .«主持人为文件所有者» f = .yes ∧
    paragraph_4805.scope .provider .effect .«内部会议录制均适用妙记» f = .yes ∧
    paragraph_6116.scope .user .duty .«事前依法取得充分明确有效同意» f = .yes ∧
    paragraph_2838.scope .user .permission .«共享录制文件给参会人或相关人» d .allRecordingFiles =
      initiator ∧
    paragraph_2838.scope .user .permission .«共享录制文件给参会人或相关人» d .cloudRecordingOnly =
      initiator ∧
    paragraph_3053.scope .user .effect .«会议发起人拥有听记文件» d = initiator ∧
    paragraph_3053.scope .user .effect .«收到听记开启提醒» d = .yes ∧
    paragraph_3843.scope .user .duty .«事先取得通话对方同意» phone = .yes ∧
    paragraph_3214.scope .user .duty .«事先取得全部相关当事人同意» upload = .yes := by
  cases host <;> cases initiator <;> decide +kernel

theorem labels (removed : Truth) :
    let cluster := observe [.«妙记», .«上传音视频», .«妙记声纹处理», .«完成说话人区分»] []
    let avoid := observe [.«说话人不同意声纹处理», .«不使用上传»] []
    let named : Evidence := fun
      | .«已删除该标注» | .«主动删除» => removed
      | .«本人标注或确认» | .«录音标注处理» | .«已有自动标注» => .yes
      | .«期限届满» => .no
      | _ => .unknown
    let linked : Evidence := fun
      | .«已撤回声纹授权» => removed
      | .«使用千问办公听记» | .«可分享协作文档» => .yes
      | _ => .unknown
    paragraph_4174.scope .provider .effect .«按声纹特征聚类» cluster = .yes ∧
    paragraph_4608.scope .provider .ban .«保留备份声纹特征» cluster = .yes ∧
    paragraph_4695.scope .user .permission .«不使用上传功能» avoid = .yes ∧
    paragraph_5324.scope .provider .effect .«将音频聚类与标注绑定» named = .yes ∧
    paragraph_5732.scope .provider .effect .«停止依据该标注自动匹配» named = removed ∧
    paragraph_5732.scope .user .permission .«批量清除既有自动标注» named = .yes ∧
    paragraph_5789.scope .provider .duty .«去标识化或删除相关音频及特征» named = removed ∧
    paragraph_1347.scope .provider .duty .«删除声纹特征» linked = removed ∧
    paragraph_979.scope .parties .effect .«纪要可见依所有者及分享设置» linked = .yes ∧
    paragraph_3300.scope .provider .effect .«默认双向同步热词声纹标注和修改» linked = .yes := by
  cases removed <;> decide +kernel

end Lean4Terms.Analysis.Office.Channels
