import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieLicense
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3
  (paragraph_5168 paragraph_5426 paragraph_5520 paragraph_5315 paragraph_7569
   paragraph_7722 paragraph_7850 paragraph_9282 paragraph_8810 paragraph_9632)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60
  (paragraph_3178 paragraph_11454 paragraph_13491 paragraph_13640 paragraph_16031
   paragraph_15306 paragraph_16945)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d
  (paragraph_13190 paragraph_11399)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced
  (paragraph_19259)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Restrict to the same store item. The embedded voice software has a
    separate licence. "Needed" concerns normal installation, not commercial
    reuse, modification, extraction, or other third-party permissions. -/
def item (own needed : Truth) : Evidence
  | .«所售产品服务» | .«通过内置设备使用助手» => .yes
  | .«仅平台组成部分» => .no
  | .«本人所有移动设备» => own
  | .«正常安装所必需» => needed
  | _ => .unknown

def download (s : Evidence) :=
  paragraph_5168.scope .user .permission .«下载» s

def restriction (s : Evidence) (r : Reading) :=
  paragraph_5426.scope .user .ban .«下载» s r

theorem installed (own needed : Truth) :
    let s := item own needed
    download s = own ∧ restriction s .allDownloads = .yes ∧
    restriction s .licensedInstall = invert (both own needed) ∧
    paragraph_3178.scope .user .ban .«复制或另装助手软件» s = .yes := by
  cases own <;> cases needed <;> decide +kernel

def effects (c : Clause) (r : Reading) (event : Truth) :=
  let rs := c.rules.filter fun rule ↦ rule.actor == .user &&
    rule.action == .«下载» && rule.reading == r
  rs.map fun rule ↦ rule.assess (item .yes .yes) event

theorem performance :
    let s := item .yes .no
    effects paragraph_5168 .common .yes = [.applicable] ∧
    effects paragraph_5168 .common .no = [.applicable] ∧
    effects paragraph_5426 .allDownloads .yes = [.breached] ∧
    effects paragraph_5426 .allDownloads .no = [.fulfilled] ∧
    download s = .yes ∧ restriction s .licensedInstall = .yes ∧
    paragraph_5520.scope .user .ban .«反向工程反汇编反编译或其他方式试图获取源码» s = .yes ∧
    paragraph_3178.scope .user .permission .«限当前内置设备有限非独占不可转让使用助手» s =
      .unknown := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Proposal: specify the same exception in both clauses. No resolution
    is assumed for software that is also restricted platform content. -/
def revised (s : Evidence) := both (download s) (s .«正常安装所必需»)

theorem pairedEdit (own needed : Truth) :
    let s := item own needed
    restriction s .licensedInstall = invert (revised s) ∧
    (revised s = .yes ↔ own = .yes ∧ needed = .yes) ∧
    revised (item .yes .unknown) = .unknown ∧
    paragraph_5315.scope .user .ban .«许可出售出租转让发行等商用平台内容或所售产品服务» s = .yes ∧
    paragraph_3178.scope .user .ban .«复制或另装助手软件» s = .yes := by
  cases own <;> cases needed <;> decide +kernel

theorem copyBeforeExit :
    let s := observe [.«平台自创委托或获许可内容», .«属运营数据»]
      [.«平台事先书面同意», .«平台事先书面授权», .«法律明定»]
    paragraph_11454.scope .user .duty .«备份数据» s = .yes ∧
    paragraph_11454.scope .provider .noDuty .«备份数据» s = .yes ∧
    paragraph_13491.scope .user .ban .«保存备份使用相关内容» s = .yes ∧
    paragraph_7569.scope .user .ban .«保存备份使用相关内容» s = .yes ∧
    paragraph_13640.scope .user .ban .«保存备份使用运营数据» s .common .authorize = .yes ∧
    paragraph_7722.scope .user .ban .«保存备份使用运营数据» s .common .authorize = .yes ∧
    paragraph_7850.scope .anyone .ban .«抓取复制监视服务及内容» s = .yes := by decide +kernel

/-- If advance notice runs from contractual service, mailing is day
    zero. The provisions do not decide the premise of this calculation. -/
def notice (a b : Truth) : Evidence
  | .«按所供地址交邮» | .«依约发出商城通知» | .«业务重大调整» => .yes
  | .«提前十五天合理告知» => a
  | .«提前十五天书面通知» => b
  | _ => .unknown

theorem post (day : Nat) :
    let s := notice (if 5 + 15 ≤ day then .yes else .no) (if 15 ≤ day then .yes else .no)
    paragraph_16031.scope .provider .effect .«交邮后第五自然日视为送达» s = .yes ∧
    paragraph_9282.scope .provider .effect .«发送日视为送达» s = .yes ∧
    ((paragraph_15306.scope .provider .power .«终止服务及协议» s = .no ∧
      paragraph_8810.scope .provider .power .«终止协议» s = .yes) ↔ 15 ≤ day ∧ day < 20) := by
  have step : ∀ a b : Truth,
      let t := notice a b
      paragraph_16031.scope .provider .effect .«交邮后第五自然日视为送达» t = .yes ∧
      paragraph_9282.scope .provider .effect .«发送日视为送达» t = .yes ∧
      paragraph_15306.scope .provider .power .«终止服务及协议» t = a ∧
      paragraph_8810.scope .provider .power .«终止协议» t = b := by
    intro a b
    cases a <;> cases b <;> decide +kernel
  have h := step (if 5 + 15 ≤ day then .yes else .no) (if 15 ≤ day then .yes else .no)
  refine ⟨h.1, h.2.1, ?_⟩
  rw [h.2.2.1, h.2.2.2]
  split <;> split <;> simp <;> omega

theorem venues :
    let s := observe [.«签订履行解释争议», .«协商不成», .«收到权利请求», .«不满意答复»] []
    paragraph_16945.scope .parties .permission .«向被告住所地法院起诉» s = .yes ∧
    paragraph_9632.scope .parties .permission .«向天猫精灵所在地法院起诉» s = .yes ∧
    paragraph_13190.scope .user .permission .«向被告住所地有管辖权法院起诉» s = .yes ∧
    paragraph_19259.scope .provider .duty .«十五工作日内回复» s = .yes ∧
    paragraph_11399.scope .provider .duty .«十五天内答复» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.GenieLicense
