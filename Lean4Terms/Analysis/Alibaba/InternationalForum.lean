import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Terms.Effective20260317H35fa2155.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalForum
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014
  (paragraph_12460 paragraph_59724 paragraph_66817 paragraph_72078 paragraph_72741)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Terms.Effective20260317H35fa2155
  (paragraph_5529 paragraph_50998 paragraph_63352 paragraph_58793 paragraph_5313)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2
  (paragraph_9294 paragraph_49709 paragraph_50229 paragraph_50912 paragraph_56027
   paragraph_51890 paragraph_53765 paragraph_56724 paragraph_8943 paragraph_51276)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f
  (paragraph_16778 paragraph_15892)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656
  (paragraph_2989 paragraph_13823)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Vary only which of the two Singapore companies is on the contract.
    Forward the electronic company finding, preserving missing evidence about the first. -/
def account (electronic supply : Truth) : Evidence :=
  let s : Evidence := fun
    | .«注册会员» | .«来自大陆以外» => .yes
    | .«选定电商公司» => electronic
    | .«选定全球供应商服务» => supply
    | _ => .unknown
  fun
    | .«阿里新加坡电商签约» => paragraph_12460.scope .parties .effect .«阿里新加坡电商签约» s
    | .«杭州阿里巴巴广告签约» | .«来自中国大陆» => .no
    | .«向平台法律通知» | .«第十二条定义争议» | .«法律允许» => .yes
    | k => s k

theorem company (electronic supply : Truth) :
    (let s := account electronic supply
     paragraph_5529.scope .parties .effect .«阿里新加坡电商签约» s = .yes ∧
     paragraph_12460.scope .parties .effect .«全球供应商服务签约» s = supply ∧
     paragraph_59724.scope .user .duty .«书面面交快递或挂号信寄新加坡指定地址» s = electronic ∧
     paragraph_66817.scope .parties .duty .«仲裁解决争议» s = electronic ∧
     paragraph_72078.scope .parties .effect .«香港法排除冲突规则» s = electronic ∧
     paragraph_72741.scope .parties .duty .«个别解决» s = .yes) := by
  cases electronic <;> cases supply <;> decide +kernel

theorem separatePapers :
    let s := account .no .yes
    let chosen : Evidence := fun
      | .«阿里新加坡电商签约» => paragraph_9294.scope .parties .effect .«阿里新加坡电商签约» s
      | .«第九条定义争议» => .yes
      | k => s k
    paragraph_12460.scope .parties .effect .«全球供应商服务签约» s = .yes ∧
    paragraph_66817.scope .parties .duty .«仲裁解决争议» s = .no ∧
    paragraph_49709.scope .parties .effect .«通知款平台指称涵盖香港新加坡电商与杭州三公司» chosen = .yes ∧
    paragraph_50229.scope .parties .duty .«仲裁解决争议» chosen = .yes ∧
    paragraph_16778.scope .parties .effect .«香港法院专属管辖» chosen = .unknown ∧
    paragraph_15892.scope .user .duty .«书面面交快递或挂号寄香港指定法务地址» chosen = .yes ∧
    paragraph_50998.scope .user .duty .«书面面交快递或挂号信寄新加坡指定地址» chosen = .yes := by decide +kernel

/-- A claim on the merits covered by the membership arbitration clause.
    The court reading is varied without changing the statutory exception. -/
def overlap (r : Reading) (merits exception : Bool) : Truth :=
  let s : Evidence := fun
    | .«阿里新加坡电商签约» => .yes
    | .«第九条定义争议» => if merits then .yes else .no
    | .«适用法另定» => if exception then .yes else .no
    | _ => .unknown
  both (paragraph_50912.scope .parties .effect .«仲裁为唯一救济» s)
    (paragraph_56027.scope .parties .effect .«香港法院专属管辖» s r)

theorem residual (merits exception : Bool) :
    (overlap .courtAll merits exception = .yes ↔ merits = true ∧ exception = false) ∧
    overlap .courtResidual merits exception = .no ∧
    (let s := observe [.«阿里新加坡电商签约», .«第十二条定义争议», .«本条仲裁裁决»,
         .«法律允许», .«仲裁条款分割», .«英文与其他语言版冲突»] []
     paragraph_63352.scope .parties .duty .«依第十二条仲裁» s = .yes ∧
     paragraph_58793.scope .parties .effect .«仲裁为唯一救济» s = .yes ∧
     paragraph_51890.scope .parties .permission .«向有管辖权法院申请执行» s = .yes ∧
     paragraph_53765.scope .parties .effect .«九条四和十条八仍完全有效» s = .yes ∧
     paragraph_56724.scope .parties .priority .«英文本优先» s = .yes) := by
  cases merits <;> cases exception <;> decide +kernel

theorem promotion :
    let ads := observe [.«注册会员», .«来自中国大陆», .«推广服务», .«阿里香港公司签约»,
      .«第九条定义争议»] [.«俄等速卖通指定用户», .«适用法另定»]
    let ordinary := observe [.«注册会员», .«来自中国大陆», .«杭州阿里巴巴广告签约»]
      [.«推广服务», .«俄等速卖通指定用户», .«阿里香港公司签约», .«阿里新加坡电商签约»]
    paragraph_2989.scope .parties .effect .«阿里香港公司签约» ads = .yes ∧
    paragraph_8943.scope .parties .effect .«阿里香港公司签约» ads = .yes ∧
    paragraph_51276.scope .parties .duty .«先尝试协商» ads = .yes ∧
    paragraph_13823.scope .parties .effect .«香港法院专属管辖» ads = .yes ∧
    paragraph_8943.scope .parties .effect .«杭州阿里巴巴广告签约» ordinary = .yes ∧
    paragraph_5313.scope .parties .effect .«杭州阿里巴巴广告签约» ordinary = .yes ∧
    paragraph_63352.scope .parties .effect .«中国法与杭州余杭基层法院专属管辖» ordinary = .yes ∧
    paragraph_56027.scope .parties .effect .«中国法和中国法院专属管辖» ordinary = .yes ∧
    paragraph_51276.scope .parties .duty .«先尝试协商» ordinary = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.InternationalForum
