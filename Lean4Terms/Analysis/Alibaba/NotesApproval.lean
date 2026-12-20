import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Permissions.Observed20261220Hb544534b.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.SDK.Observed20261220H43a20afd.Agreement

namespace Lean4Terms.Analysis.Alibaba.NotesApproval
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
  (paragraph_9297 paragraph_9661 paragraph_10730)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
  (paragraph_3214 paragraph_3460 paragraph_3124 paragraph_1679 paragraph_7549
   paragraph_4581 paragraph_3757)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b
  (paragraph_572 paragraph_769 paragraph_979 paragraph_1347)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_3796)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Permissions.Observed20261220Hb544534b
  (paragraph_1277 paragraph_1814 paragraph_2503 paragraph_4051)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.SDK.Observed20261220H43a20afd
  (paragraph_2804 paragraph_911 paragraph_647 paragraph_1651 paragraph_1411)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Same recording of another speaker, a separate lawful basis is
    assumed. Possessing a file and uploading it are separate actions. -/
def recording (consent : Truth) (upload : Bool) : Evidence := fun
  | .«相关人同意» => consent
  | .«含他人权益内容的录音» | .«有其他合法基础» => .yes
  | .«上传录音» => if upload then .yes else .no
  | .«录制» | .«转写» | .«标注» | .«分享录音» => .no
  | _ => .unknown

theorem upload (consent : Truth) (move : Bool) :
    let s := recording consent move
    paragraph_9297.scope .user .ban .«处理含他人权益内容的录音» s .recordingBoth =
      invert consent ∧
    paragraph_9297.scope .user .ban .«处理含他人权益内容的录音» s .recordingEither = .no ∧
    paragraph_9661.scope .parties .effect .«隐私政策为协议重要部分» s = .yes ∧
    paragraph_3214.scope .user .duty .«事先取得全部相关当事人同意» s =
      (if move then .yes else .no) := by
  cases consent <;> cases move <;> decide +kernel

theorem split (personal : Truth) :
    let meeting : Evidence := fun
      | .«本人主动开启声纹» => personal
      | .«组织或团队已开启声纹» | .«声纹识别» | .«明确开启听记» | .«听记单独授权» => .yes
      | _ => .unknown
    let voice := observe [.«语音输入», .«实时处理已返回»] []
    let valid := observe [.«主动开启声纹», .«启用声纹服务», .«适用录音场景»,
      .«有权查看纪要», .«可分享协作文档»] []
    paragraph_3460.scope .provider .ban .«处理听记相关信息» meeting = .no ∧
    paragraph_572.scope .user .permission .«使用声纹识别» meeting = personal ∧
    paragraph_3124.scope .provider .duty .«开启前单独征得同意并依声纹规则处理» meeting = .yes ∧
    paragraph_1679.scope .provider .ban .«处理其他数据或另作声纹等目的» voice = .yes ∧
    paragraph_1679.scope .provider .duty .«停止使用语音数据» voice = .yes ∧
    paragraph_3796.scope .provider .duty .«按声纹规则处理保护» valid = .yes ∧
    paragraph_769.scope .provider .possibility .«在本人或他人录音会议纪要中比对» valid = .yes ∧
    paragraph_979.scope .otherUser .effect .«可见发言人标注» valid = .yes := by
  cases personal <;> decide +kernel

theorem withdrawal :
    let live := observe [.«使用千问办公听记», .«启用声纹服务», .«手动标记发言人有异议»] []
    let withdrawn := observe [.«已撤回声纹授权», .«可分享协作文档»] [.«已解除听记关联»]
    paragraph_10730.scope .provider .effect .«同步录音转写纪要热词声纹及标注至另一端» live = .yes ∧
    paragraph_1347.scope .provider .duty .«为本目的定期更新声纹» live = .yes ∧
    paragraph_572.scope .user .permission .«联系所有者修改» live = .yes ∧
    paragraph_1347.scope .provider .duty .«删除声纹特征» withdrawn = .yes ∧
    paragraph_1347.scope .parties .effect .«不影响既往基于同意的处理» withdrawn = .yes ∧
    paragraph_7549.scope .provider .duty .«停止新数据同步» withdrawn = .no ∧
    paragraph_979.scope .otherUser .effect .«可见发言人标注» withdrawn = .unknown := by
  decide +kernel

theorem location :
    let android := observe [.«安卓», .«进入位置设置»] []
    let apple := observe [.«苹果系统», .«进入位置设置», .«定位首次点开启»] []
    let harmony := observe [.«鸿蒙», .«从系统设置返回»] [.«已获定位权限», .«首次进入位置管理页»]
    let off := observe [.«关闭定位», .«已撤回权限», .«应用启动»] [.«定位单独同意»]
    paragraph_1277.scope .provider .effect .«查定位状态转系统不直接申请» android = .yes ∧
    paragraph_1814.scope .provider .effect .«申请使用期间定位» apple = .yes ∧
    paragraph_2503.scope .provider .effect .«补发一次定位请求» harmony = .yes ∧
    paragraph_4051.scope .parties .effect .«依据九月十七日宿主核对不含听记SDK内部权限或全部SDK启动处理且非完整安装包权限»
      off = .yes ∧
    paragraph_4581.scope .provider .duty .«停止收集对应权限信息» off = .yes ∧
    paragraph_3757.scope .provider .ban .«收集精确地理位置» off = .yes ∧
    paragraph_3757.scope .provider .effect .«依IP推粗略位置» off = .yes ∧
    paragraph_2804.scope .external .duty .«停止录音定位收集» off = .yes ∧
    paragraph_911.scope .external .effect .«淘宝UT收集» off = .yes ∧
    paragraph_647.scope .parties .effect .«统计含设备标识进程外存权限重力陀螺运营网络IP应用无线及位置» off = .yes ∧
    paragraph_1651.scope .external .effect .«阿里安全收集» off = .yes ∧
    paragraph_1411.scope .parties .effect .«安全含设备标识系统传感剪贴板位置无线运营麦克风相机权限进程» off = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.NotesApproval
