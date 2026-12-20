import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteSync
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_1418 paragraph_1733 paragraph_858 paragraph_1816 paragraph_1604
   paragraph_1925 paragraph_3628 paragraph_3830 paragraph_3900 paragraph_3415)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
  (paragraph_1207 paragraph_1559 paragraph_7732 paragraph_2583 paragraph_1964
   paragraph_2119 paragraph_1758 paragraph_7547 paragraph_7336 paragraph_7471
   paragraph_7572)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
  (paragraph_3300)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b
  (paragraph_1347)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Model phone verification, binding a recorder and becoming a DingTalk
    client user as separate events. Evidence of one does not supply another. -/
theorem account (existing bound : Truth) :
    let phone : Evidence := fun
      | .«手机登录并完成验证» | .«使用核心功能» => .yes
      | .«手机登录且该号已注册钉钉» | .«此前已注册钉钉» => existing
      | .«仅获未激活账号» => invert existing
      | .«已绑定配套硬件» => bound
      | _ => .unknown
    paragraph_1418.scope .provider .effect .«自动关联已有钉钉账号» phone = existing ∧
    paragraph_1207.scope .provider .effect .«注册未激活钉钉账号» phone = invert existing ∧
    paragraph_1207.scope .parties .effect .«不自动成为钉钉应用用户且不获服务外账号权益» phone =
      invert existing ∧
    paragraph_1559.scope .user .duty .«绑定至少一台配套硬件» phone = .yes ∧
    paragraph_1733.scope .user .permission .«使用转写辨人纪要问答内容管理» phone = bound ∧
    paragraph_7732.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» phone = .unknown := by
  cases existing <;> cases bound <;> decide +kernel

theorem directions (brand : Truth) :
    let device : Evidence := fun
      | .«经配套硬件录入» | .«为提供一致体验» | .«对服务数据作修改删除标注等操作» => .yes
      | .«QwenNote品牌硬件录入» => brand
      | _ => .unknown
    let profile := observe [.«更改本端头像或昵称», .«在任一端修改热词声纹或声纹标注»,
      .«使用千问办公听记»] []
    let other := observe [] [.«经配套硬件录入»]
    paragraph_858.scope .parties .effect .«硬件含配套设备配件及QwenNote品牌和钉钉A1及A2系列» device =
      .yes ∧
    paragraph_1418.scope .provider .effect .«初始同步头像昵称并同步音频原文纪要及另授权资料» device =
      .yes ∧
    paragraph_1816.scope .provider .effect .«双端同步内容修改删除标注等» device = .yes ∧
    paragraph_2583.scope .provider .effect .«双端同步硬件录入内容» device = .yes ∧
    paragraph_2583.scope .provider .ban .«双端同步原始录音» device = brand ∧
    paragraph_2583.scope .provider .permission .«双端同步原始录音» device = .unknown ∧
    paragraph_2583.scope .provider .ban .«向独立应用同步非配套硬件录入的听记内容» other = .yes ∧
    paragraph_1604.scope .parties .effect .«仅本端生效不反向同步» profile = .yes ∧
    paragraph_1925.scope .provider .effect .«向另一端同步» profile = .yes ∧
    paragraph_3300.scope .provider .effect .«默认双向同步热词声纹标注和修改» profile = .yes := by
  cases brand <;> decide +kernel

theorem labels (withdrawn : Truth) :
    let s : Evidence := fun
      | .«用硬件录制» | .«涉及第三方个人信息» | .«上传的录音纪要文件所有者» |
        .«重命名发言人» | .«主动开启声纹» | .«转写完成» => .yes
      | .«已撤回声纹授权» => withdrawn
      | _ => .unknown
    paragraph_3628.scope .user .duty .«事先取得合法授权或同意并确保合法使用» s
      (toward := some .otherUser) = .yes ∧
    paragraph_1964.scope .user .duty .«事先取得全部录音当事人同意» s = .yes ∧
    paragraph_2119.scope .user .duty .«事先取得被改名全体发言人同意» s = .yes ∧
    paragraph_1758.scope .provider .duty .«物理删除原始录音» s = .yes ∧
    paragraph_2119.scope .provider .effect .«不随原始录音删除声纹» s = .yes ∧
    paragraph_7547.scope .user .permission .«在我的设备解绑撤回授权» s = .yes ∧
    paragraph_1347.scope .provider .duty .«删除声纹特征» s = withdrawn := by
  cases withdrawn <;> decide +kernel

theorem layers (technical : Truth) :
    let live := observe [.«服务期内», .«为提供本服务»] [.«服务终止»]
    let cancel : Evidence := fun
      | .«注销登录用钉钉账号» | .«主动注销账号» | .«撤回同意» | .«撤回授权» => .yes
      | .«法律法规另有规定» | .«法定保存期未满» => .no
      | .«技术删除困难» => technical
      | _ => .unknown
    paragraph_3830.scope .user .ban .«撤销数据处理许可» live = .yes ∧
    paragraph_3900.scope .user .permission .«随时通过产品内功能删除用户数据» live = .yes ∧
    paragraph_3415.scope .provider .duty .«删除相关信息» cancel = invert technical ∧
    paragraph_3415.scope .provider .duty .«匿名化或仅存储并作必要安全保护» cancel = technical ∧
    paragraph_7336.scope .provider .duty .«主动删除个人信息» cancel = invert technical ∧
    paragraph_7471.scope .provider .ban .«存储及必要安全措施以外处理» cancel = technical ∧
    paragraph_7572.scope .provider .ban .«继续处理对应个人信息» cancel = .yes ∧
    paragraph_7732.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» cancel = .yes := by
  cases technical <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenNoteSync
