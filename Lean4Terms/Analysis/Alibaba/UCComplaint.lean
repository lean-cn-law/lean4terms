import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Infringement.Observed20261220He6d09723.Agreement
import Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCComplaint
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
  (paragraph_9838 paragraph_12952)
open Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273
  (paragraph_5093 paragraph_5150)
open Lean4Terms.Corporations.Alibaba.UC.CN.Infringement.Observed20261220He6d09723
  (paragraph_3335 paragraph_3522 paragraph_3557 paragraph_599 paragraph_720
   paragraph_2835 paragraph_3716 paragraph_3823)
open Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92
  (paragraph_16071 paragraph_16962)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Same disputed file accessible to others. Both the user and the
    provider receive notice. Competence and clarity are additional facts. -/
def file (qualified clear : Truth) : Evidence
  | .«收到投诉举报» | .«收到侵权投诉» | .«收到侵权通知» | .«网盘»
  | .«上传内容允许他人访问或分发» | .«收到投诉» => .yes
  | .«收到合格侵权通知» => qualified
  | .«收到不合格投诉» => invert qualified
  | .«已补正» => .no
  | .«有理由确信明显侵权» => clear
  | _ => .unknown

theorem incoming (qualified clear : Truth) :
    let s := file qualified clear
    paragraph_9838.scope .provider .noDuty .«处理违规违法内容» s = .yes ∧
    paragraph_12952.scope .provider .duty .«及时受理和处理» s = .yes ∧
    paragraph_12952.scope .provider .duty .«依法及时处理» s = .yes ∧
    paragraph_5093.scope .user .duty .«立即删除或阻断访问» s = .yes ∧
    paragraph_5093.scope .user .duty .«同时联系通知人» s = .yes ∧
    paragraph_5150.scope .provider .duty .«依法处理且按要求删除或阻断访问» s = qualified ∧
    paragraph_3335.scope .provider .duty .«尽快依法删除或断链等必要处理» s = qualified ∧
    paragraph_3522.scope .provider .power .«补正前暂不处理» s = invert qualified ∧
    paragraph_3557.scope .provider .power .«不事前通知直接处理» s = clear := by
  cases qualified <;> cases clear <;> decide +kernel

theorem twoSides :
    let s := observe [.«网盘», .«前述业务走其他渠道», .«处理投诉», .«被投诉人依法提交反通知»,
      .«认为未侵权», .«收到反通知申诉», .«权利人异议»] []
    let other := observe [.«其他业务投诉», .«直播侵权投诉»] []
    paragraph_599.scope .provider .effect .«投诉平台支持» s = .yes ∧
    paragraph_720.scope .provider .effect .«影响结果及反馈时长» s = .yes ∧
    paragraph_599.scope .user .duty .«经应用在线客服反馈» other = .yes ∧
    paragraph_2835.scope .user .duty .«提交直播链接时间点及截图或录屏» other = .yes ∧
    paragraph_3716.scope .provider .permission .«依法转送投诉通知» s (toward := some .otherUser) = .yes ∧
    paragraph_3716.scope .provider .duty .«转送反通知给权利人» s (toward := some .user) = .yes ∧
    paragraph_3716.scope .user .duty .«通过行政司法程序直接处理争议» s = .yes ∧
    paragraph_3823.scope .otherUser .permission .«经法务邮箱申请恢复链接或账号» s = .yes ∧
    paragraph_3823.scope .provider .duty .«依法及时处理» s (toward := some .otherUser) = .yes ∧
    paragraph_3823.scope .provider .duty .«依法及时处理» s (toward := some .user) = .unknown ∧
    paragraph_5150.scope .provider .duty .«采用实施防重复侵权政策» s = .yes := by decide +kernel

theorem twoEditions :
    let cn := file .yes .unknown
    let early := observe [.«收到合格侵权通知», .«已给合格侵权通知», .«平台应本人通知移除»]
      [.«随后拒绝删除», .«合理期内未移除», .«重大违约», .«否则平台将担责», .«否则损及服务他人能力»]
    let late := observe [.«已给合格侵权通知», .«已给充分删除机会», .«随后拒绝删除»] []
    paragraph_5150.scope .provider .duty .«依法处理且按要求删除或阻断访问» cn = .yes ∧
    paragraph_3335.scope .provider .duty .«尽快依法删除或断链等必要处理» cn = .yes ∧
    paragraph_16071.scope .provider .duty .«评估合格通知» early = .yes ∧
    paragraph_16071.scope .provider .power .«自行决定行动含移除» early = .yes ∧
    paragraph_16071.scope .user .effect .«放弃就移除前出现的该材料诉权» early = .yes ∧
    paragraph_16071.scope .user .ban .«就侵权材料向公司寻求法律救济» early = .yes ∧
    paragraph_16071.scope .user .ban .«就侵权材料向公司寻求法律救济» late = .no ∧
    paragraph_16962.scope .provider .power .«暂停或终止服务访问» early = .unknown := by
  decide +kernel

/-- A draft intake offers review for incomplete but apparently clear
    complaints. It does not change the uploader's obligations or make
    removal obligatory merely because the complaint was filed. -/
def refer (q c : Truth) :=
  let s := file q c
  both (paragraph_5093.scope .user .duty .«立即删除或阻断访问» s)
    (both (paragraph_3522.scope .provider .power .«补正前暂不处理» s)
      (paragraph_3557.scope .provider .power .«不事前通知直接处理» s))

theorem triage (q c : Truth) :
    refer q c = both (invert q) c ∧ refer .no .yes = .yes ∧
    refer .yes c = .no ∧ refer .unknown .yes = .unknown ∧
    refer q .no = .no := by cases q <;> cases c <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.UCComplaint
