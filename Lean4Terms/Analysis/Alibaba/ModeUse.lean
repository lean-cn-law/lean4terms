import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b.Agreement

namespace Lean4Terms.Analysis.Alibaba.ModeUse
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c
  (paragraph_660 paragraph_813 paragraph_6875 paragraph_14469 paragraph_1054
   paragraph_16198 paragraph_1130 paragraph_3563 paragraph_2954 paragraph_4176
   paragraph_13391 paragraph_11851)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b
  (paragraph_2202 paragraph_24206 paragraph_50790 paragraph_3535 paragraph_3700
   paragraph_4525 paragraph_12344 paragraph_10147 paragraph_13826 paragraph_44733
   paragraph_45086 paragraph_47266 paragraph_41883 paragraph_46908)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Same fact, two readings of the negation. These are tests of clause
    1.2(c) only. Other restrictions remain independently applicable. -/
def access (r : Reading) (role : Truth) : Truth :=
  paragraph_660.scope .user .ban .«接受条款» (fun | .«企业或专业身份» => role | _ => .unknown) r

theorem polarity (role : Truth) :
    let s := observe [.«个人订阅», .«平台提供译文»] [.«商业用途»]
    access .literalRole role = role ∧
    access .omittedNot role = paragraph_2202.scope .user .ban .«接受条款» (fun | .«企业或专业身份» => role | _ => .unknown) ∧
    (access .omittedNot role = access .literalRole role ↔ role = .unknown) ∧
    paragraph_813.scope .parties .priority .«使用访问以英文为准» s = .yes ∧
    paragraph_6875.scope .user .ban .«个人消费或个人用途使用» s = .yes ∧
    paragraph_24206.scope .user .ban .«使用网站服务» s = .yes ∧
    paragraph_14469.scope .user .duty .«先创账户按指引完成订阅» s = .yes ∧
    paragraph_50790.scope .user .duty .«先创账户按指引完成订阅» s = .yes := by
  cases role <;> decide +kernel

theorem counterpart :
    let s := observe [.«付费服务»] []
    paragraph_1054.scope .parties .effect .«Accio公司或杭州海外信息技术或两者签约» s = .yes ∧
    paragraph_16198.scope .parties .effect
      .«完整协议含条款使用隐私附件其他政策且相对方为Accio公司或杭州国际信息技术或两者» s = .yes ∧
    paragraph_3535.scope .parties .effect .«Accio公司或杭州国际信息技术或两者签约» s = .yes ∧
    paragraph_1130.scope .provider .power .«不预告限制付费者访问使用或另设条件» s = .yes ∧
    paragraph_3700.scope .provider .power .«不预告限付费者或另设条件» s = .yes ∧
    paragraph_4525.scope .provider .ban .«实质不利影响付费享用» s = .yes := by decide +kernel

theorem products :
    let s := observe [.«传输披露非个人信息», .«法律允许», .«执行用户指示»]
      [.«发布展示用户内容»]
    let displayed := observe [.«发布展示用户内容», .«法律允许»]
      [.«直接间接有利平台运营服务或用户业务»]
    let notice := observe [.«停用第三方服务», .«接获上述举报», .«已审通知»,
      .«已提通知», .«获告决定后六个月内»] [.«通知含电子联系方式»]
    paragraph_12344.scope .parties .effect .«上传提交不转移权利» s = .yes ∧
    paragraph_3563.scope .provider .permission .«使用非个人信息» s = .yes ∧
    paragraph_2954.scope .provider .permission .«移除部分含水印标记» s = .no ∧
    paragraph_2954.scope .provider .permission .«移除部分含水印标记» displayed = .yes ∧
    paragraph_10147.scope .provider .permission .«移除部分含水印标记» displayed = .no ∧
    paragraph_13826.scope .provider .duty .«停止向该第三方传输信息» notice = .yes ∧
    paragraph_4176.scope .provider .duty .«及时受理处理并反馈» notice = .yes ∧
    paragraph_44733.scope .provider .duty .«确认收件» notice = .no ∧
    paragraph_44733.scope .provider .duty .«告知决定和可能救济» notice = .yes ∧
    paragraph_45086.scope .user .permission .«经帮助中心投诉» notice = .yes := by decide +kernel

def panel (cents : Nat) : Truth × Truth :=
  let s : Evidence := fun
    | .«依本条仲裁» => .yes
    | .«争议额超过一百万美元» => if 100000000 < cents then .yes else .no
    | _ => .unknown
  (paragraph_13391.scope .parties .effect .«独任仲裁» s, paragraph_47266.scope .parties .effect .«三名仲裁员» s)

theorem threshold (cents : Nat) :
    panel cents = (if 100000000 < cents then (.no, .yes) else (.yes, .no)) ∧
    panel 100000000 = (.yes, .no) ∧ panel 100000001 = (.no, .yes) ∧
    (let s := observe [.«向平台法律通知», .«第十四条定义争议»] [.«依指定方式平台收到»]
     paragraph_11851.scope .user .duty .«书面面交快递或挂号寄香港指定法务地址» s = .yes ∧
     paragraph_41883.scope .parties .effect .«对平台通知生效» s = .no ∧
     paragraph_46908.scope .parties .effect .«仲裁为唯一救济» s = .yes ∧
     paragraph_47266.scope .parties .duty .«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁» s = .unknown) := by
  refine ⟨?_, by decide +kernel⟩
  unfold panel
  by_cases h : 100000000 < cents
  · simp only [h, ite_true]; rfl
  · simp only [h, ite_false]; rfl

end Lean4Terms.Analysis.Alibaba.ModeUse
