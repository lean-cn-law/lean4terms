import Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21.Agreement
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Agreement
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f.Agreement

namespace Lean4Terms.Analysis.ByteDance.FeishuFlows
open Lean4Terms.Agreements
open Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21
  (paragraph_5450 paragraph_3784 paragraph_3670 paragraph_3488 paragraph_679
   paragraph_4045 paragraph_8578 paragraph_4343)
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff
  (paragraph_16071 paragraph_15604 paragraph_1255 paragraph_16848 paragraph_16960
   paragraph_24501 paragraph_24103 paragraph_23987 paragraph_20865 paragraph_8082
   paragraph_17260)
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f
  (paragraph_1414 paragraph_4769 paragraph_13846 paragraph_6427 paragraph_12730)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def byAccount (s : Evidence) :=
  paragraph_5450.scope .provider .effect .«默认不因账号服务跨产品同步使用信息» s

def byFeature (s : Evidence) :=
  paragraph_16071.scope .provider .effect .«与豆包等同步飞书内相应个人信息文档消息等» s

/-- Same item in a workplace. The account may also have been used with
    another listed product even when Doubao has never been used. -/
def item (use need right : Truth) : Evidence
  | .«授权用户» | .«企业账号» | .«体系内产品使用信息» | .«登录所列企业产品»
  | .«统一登录身份或权限管理需要» => .yes
  | .«企业账号登录使用豆包等» => use
  | .«服务需要» => need
  | .«有权处理该数据» => right
  | _ => .unknown

theorem featureConditions (use need right : Truth) :
    let s := item use need right
    byAccount s = .yes ∧
    paragraph_3784.scope .provider .effect .«按需同步企业账号身份及管理数据» s = .yes ∧
    byFeature s = both (both use need) right := by
  cases use <;> cases need <;> cases right <;> decide +kernel

theorem noAccountShortcut :
    ¬ ∃ decideFlow : Truth → Truth, ∀ s : Evidence,
      decideFlow (byAccount s) = byFeature s := by
  rintro ⟨decideFlow, h⟩
  have step (v : Truth) : decideFlow .yes = v := by
    obtain ⟨a, _, b⟩ := featureConditions .yes .yes v
    rw [← a, h, b]
    cases v <;> rfl
  cases (step .yes).symm.trans (step .no)

theorem personalOffice :
    let s := observe [.«个人账号», .«个人账号登录飞书», .«同一设备», .«同一浏览器»,
      .«已登录任一体系网页端», .«特定关联功能必需», .«所列办公数据»] [.«另行同意»]
    paragraph_3670.scope .provider .effect .«同步网页登录态» s = .yes ∧
    paragraph_3488.scope .provider .effect .«默认不因账号服务跨产品同步使用信息» s = .no ∧
    paragraph_15604.scope .group .effect .«豆包和飞书同步展示和处理办公数据» s = .yes := by
  decide +kernel

theorem identifiers :
    let s := observe [.«同手机号», .«双身份», .«加入不同组织», .«使用相同登录凭证»] []
    paragraph_679.scope .provider .effect .«个人与企业分别适用相应规则» s = .yes ∧
    paragraph_1255.scope .user .effect .«生成不同统一账号» s = .yes ∧
    paragraph_16848.scope .provider .effect .«体系内视为同一账号» s = .yes := by decide +kernel

theorem removalWithoutDisabling :
    let s := observe [.«企业账号», .«离职», .«失去授权身份»]
        [.«导致统一账号无法再使用», .«企业处置指示»]
    paragraph_4045.scope .provider .duty .«收回相关产品访问权限» s = .yes ∧
    paragraph_16960.scope .provider .effect .«对应产品账号状态同步变化» s = .no ∧
    paragraph_1414.scope .provider .power .«转移身份下内容» s = .no := by decide +kernel

theorem exportRequests :
    let s := observe [.«授权用户», .«复制或导出组织处理信息», .«组织作为处理者»,
        .«企业处理的个人信息», .«无法经功能行使权利», .«收到个人信息权利请求»]
        [.«已验证身份»]
    paragraph_1414.scope .organization .duty .«说明政策惯例及访问限制» s = .yes ∧
    paragraph_24501.scope .user .permission .«向管理员提交权利主张» s = .yes ∧
    paragraph_24103.scope .user .duty .«联系企业或管理员» s = .yes ∧
    paragraph_23987.scope .provider .duty .«十五个工作日内回复» s = .no := by decide +kernel

theorem distinctRecords :
    let s := observe [.«统一账号已注销», .«账号已注销», .«个人账号», .«财务审计争议等需合理延长»]
      [.«法定留存要求»]
    paragraph_4769.scope .provider .duty .«依约依法届期删除对应文件数据» s = .yes ∧
    paragraph_20865.scope .provider .duty .«合理期限依法删除或匿名化个人信息» s = .no ∧
    paragraph_8578.scope .provider .duty .«删除或匿名化账号信息» s = .yes := by decide +kernel

def feedback (s : Evidence) :=
  paragraph_8082.scope .provider .effect .«收集反馈和相关输入输出改进功能» s

def improve (s : Evidence) :=
  paragraph_13846.scope .provider .permission .«使用企业数据分析提升飞书AI» s

theorem feedbackAlignment (s : Evidence) :
    paragraph_6427.scope .provider .effect .«收集反馈和相关输入输出改进功能» s = feedback s := rfl

theorem personalFeedback :
    let s := observe [.«主动提交AI反馈», .«含个人或授权用户个人信息», .«收到停止改进要求»]
      [.«含授权用户个人信息», .«飞书已确认»]
    paragraph_6427.scope .provider .duty .«匿名化反馈涉及的个人信息» s = .yes ∧
    paragraph_8082.scope .provider .duty .«匿名化反馈涉及的个人信息» s = .no ∧
    paragraph_17260.scope .provider .duty .«停止为上述目的使用» s = .no := by decide +kernel

def ai (basic sent : Truth) : Evidence
  | .«授权用户使用飞书AI» | .«该次上传产生的企业数据» | .«分析提升飞书AI目的»
  | .«企业用户数据» => .yes
  | .«基础版企业» => basic
  | .«主动提交AI反馈» => sent
  | _ => .unknown

theorem separateRoutes (basic sent : Truth) :
    let s := ai basic sent
    improve s = basic ∧ feedback s = sent ∧
    paragraph_13846.scope .provider .effect .«本目的不使用非基础版企业数据» s = invert basic := by
  cases basic <;> cases sent <;> decide +kernel

/-- Draft change for data known to be enterprise data collected in this
    interaction. It would subject this feedback use to the plan restriction.
    It does not recast the separate input analysis grant as an opt-in. -/
def enterpriseFeedback (s : Evidence) := both (improve s) (feedback s)

theorem combinedGate (basic sent : Truth) :
    enterpriseFeedback (ai basic sent) = both basic sent ∧
    improve (ai basic sent) = basic := by
  obtain ⟨h, k, _⟩ := separateRoutes basic sent
  exact ⟨by unfold enterpriseFeedback; rw [h, k], h⟩

/-- One enterprise-controlled item containing the authorized member's data.
    The account operator and Feishu have separate commitments. Only the
    condition is common, with no transfer of consent between actors. -/
def restriction (s : Evidence) :=
  paragraph_12730.scope .provider .ban .«共享企业控制数据» s

theorem sameRestriction (s : Evidence) :
    restriction s = paragraph_4343.scope .provider .ban .«共享企业控制数据» s := rfl

inductive Step where
  | noFeature | verify | blocked | passThisTest
  deriving DecidableEq

/-- Proposed check of this one ground. No inference to overall permission.
    Unclassified flows can pass when the relevant consent is proved. -/
def classify (feature restricted : Truth) : Step :=
  match feature, restricted with
  | .no, _ => .noFeature
  | .yes, .yes => .blocked
  | .yes, .no => .passThisTest
  | _, _ => .verify

def route (s : Evidence) (isSharing : Truth) :=
  classify (byFeature s) (both isSharing (restriction s))

theorem exactScreen (s : Evidence) (isSharing : Truth) :
    (route s isSharing = .passThisTest ↔
      byFeature s = .yes ∧ (isSharing = .no ∨ restriction s = .no)) ∧
    (route s isSharing = .blocked ↔
      byFeature s = .yes ∧ isSharing = .yes ∧ restriction s = .yes) := by
  unfold route
  cases byFeature s <;> cases isSharing <;> cases restriction s <;> decide +kernel

def sharingCase (consent : Truth) : Evidence
  | .«管理员同意» => consent
  | x => item .yes .yes .yes x

theorem contestedTransfer :
    let s := sharingCase .no
    byAccount s = .yes ∧ byFeature s = .yes ∧ restriction s = .yes ∧
    route s .yes = .blocked ∧ route s .no = .passThisTest ∧
    route s .unknown = .verify ∧ route (sharingCase .unknown) .yes = .verify ∧
    route (sharingCase .yes) .yes = .passThisTest ∧
    route (item .no .yes .yes) .yes = .noFeature := by decide +kernel

end Lean4Terms.Analysis.ByteDance.FeishuFlows
