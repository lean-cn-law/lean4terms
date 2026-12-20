import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.SellerPrivacy.Effective20251027Hd6888925.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.MinutesFeedback.Effective20250821H509b1db1.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.Voiceprint.Effective20250828Hd7ebc6ae.Agreement

namespace Lean4Terms.Analysis.Alibaba.SellerCopies
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.SellerPrivacy.Effective20251027Hd6888925
  (paragraph_8638 paragraph_8789 paragraph_14187 paragraph_13548 paragraph_13626
   paragraph_15337)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e
  (paragraph_21840 paragraph_30622)
open Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc
  (paragraph_6188 paragraph_6443)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_10168 paragraph_6194)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c
  (paragraph_47054 paragraph_12114)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.MinutesFeedback.Effective20250821H509b1db1
  (paragraph_1889 paragraph_2518 paragraph_2900)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_8851)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Voiceprint.Effective20250828Hd7ebc6ae
  (paragraph_4096)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Like-for-like service channels in three different contractual
    settings. No identity between customers or databases is assumed. -/
theorem channels (chat video : Truth) :
    let s : Evidence := fun
      | .«与买家即时通信» | .«使用国际站即时通信» | .«使用Accio即时通信» => chat
      | .«与买家音视频通信» | .«提供国际站音视频会议» => video
      | _ => .unknown
    paragraph_8638.scope .provider .permission .«从钉钉收集聊天副本» s = chat ∧
    paragraph_21840.scope .external .effect .«钉钉收聊天及设备信息并共享聊天副本» s = chat ∧
    paragraph_6188.scope .provider .effect .«从钉钉接收本人或与他人聊天信息» s = chat ∧
    paragraph_6443.scope .external .effect .«钉钉先收聊天再共享副本» s = chat ∧
    paragraph_8789.scope .provider .ban .«从阿里云获取用户信息» s = video ∧
    paragraph_30622.scope .external .ban .«向国际站共享所收个人信息» s = video := by
  cases chat <;> cases video <;> decide +kernel

/-- A registered seller ends marketplace service. Other stores are tracked
    separately, including a possible independent authorization. -/
theorem independentExit (authorized stop : Truth) :
    let market : Evidence := fun
      | .«用户已注销账户» | .«决定响应删除请求» | .«已删除相关信息» |
        .«备份待清除或匿名» | .«法定强制留存» => .yes
      | .«法律另有规定» => .no
      | .«接收方独立获授权» => authorized
      | _ => .unknown
    let personal : Evidence := fun
      | .«无组织身份个人» => .yes
      | .«注销钉钉» => .no
      | .«停止使用钉钉服务» => stop
      | _ => .unknown
    let work := observe [.«组织控制数据»] []
    paragraph_14187.scope .provider .duty .«依法删除或匿名化个人信息» market = .yes ∧
    paragraph_13548.scope .provider .effort .«同时通知接收方并要求及时删除» market =
      invert authorized ∧
    paragraph_13626.scope .provider .ban .«存储必要安全措施以外处理» market = .yes ∧
    paragraph_15337.scope .provider .ban .«超目的必要期限留存» market = .no ∧
    paragraph_10168.scope .provider .power .«删除账号相关内容信息» personal = stop ∧
    paragraph_6194.scope .provider .effect .«按组织和管理员指令自动化受托处理» work
      (toward := some .organization) = .yes ∧
    paragraph_47054.scope .provider .ban .«超管理员委托指令处理» work
      (toward := some .organization) = .yes := by
  cases authorized <;> cases stop <;> decide +kernel

/-- For this extra check the goal is erasure at *both* stores, with an
    independently verified outcome for each. This is stronger than sending
    a request or anonymizing an account. -/
def complete (account original : Bool) : Bool :=
  let s := observe [.«用户已注销账户», .«无组织身份个人», .«注销钉钉»] []
  paragraph_14187.scope .provider .duty .«依法删除或匿名化个人信息» s == .yes &&
  paragraph_10168.scope .provider .power .«删除账号相关内容信息» s == .yes &&
  account && original

theorem receipts (account original : Bool) :
    complete true false = false ∧ complete false true = false ∧ complete true true = true ∧
    (complete account original = true ↔ account = true ∧ original = true) := by
  cases account <;> cases original <;> decide +kernel

theorem minutes (selected training : Truth) :
    let s : Evidence := fun
      | .«点击负面反馈» | .«同意反馈规则» | .«主动反馈听记结果不准» |
        .«已撤回声纹授权» => .yes
      | .«主动选择服务优化» | .«主动授权听记优化» | .«使用听记优化服务» => selected
      | .«用户单独同意训练» | .«单独授权模型训练» => training
      | _ => .unknown
    paragraph_21840.scope .parties .effect .«钉钉科技与钉钉中国为即时通信控制方» s = .yes ∧
    paragraph_6443.scope .parties .effect .«钉钉科技与钉钉中国为即时通信控制方» s = .yes ∧
    paragraph_12114.scope .provider .duty .«依听记反馈规则处理保护» s = .yes ∧
    paragraph_1889.scope .provider .effect .«依第三条处理个人信息供听记质量优化» s = selected ∧
    paragraph_2518.scope .provider .ban .«使用听记内容优化服务» s = invert selected ∧
    paragraph_2900.scope .provider .effect .«自行或委托合作模型方经模型处理» s = selected ∧
    paragraph_12114.scope .provider .ban .«用会议内容训练模型» s = invert training ∧
    paragraph_8851.scope .provider .ban .«将数据用于模型训练» s = invert training ∧
    paragraph_4096.scope .provider .duty .«删除声纹特征» s = .yes := by
  cases selected <;> cases training <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.SellerCopies
