import Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioGlobal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem role :
    let s0 := observe [.«注册地中国大陆», .«平台提供译文»] [.«企业或专业身份»]
    let s1 := observe [.«企业或专业身份»] [.«商业用途», .«注册地中国大陆»]
    paragraph_4567.scope .parties .effect .«本文不适用另适用境内协议» s0 = .yes ∧
    paragraph_2454.scope .user .ban .«接受条款» s0 = .yes ∧
    paragraph_3524.scope .parties .priority .«译本仅便利使用访问以英文为准» s0 = .yes ∧
    paragraph_4567.scope .parties .effect .«本文不适用另适用境内协议» s1 = .no ∧
    paragraph_2454.scope .user .ban .«接受条款» s1 = .no ∧
    paragraph_31429.scope .user .ban .«使用产品» s1 = .yes := by
  decide +kernel

theorem rights :
    let s0 := observe [.«法律允许事先通知», .«适用法明许»] [.«已提前书面通知»]
    let s1 := observe [.«适用法明许», .«已提前书面通知»] []
    paragraph_10687.scope .user .ban .«抓取逆向反编译干扰尝试访问底层模型机制软件等» s0 = .yes ∧
    paragraph_10687.scope .user .ban .«抓取逆向反编译干扰尝试访问底层模型机制软件等» s1 = .no ∧
    paragraph_10180.scope .user .ban .«复制转载下载再发布售卖传播转售服务内容» s1 = .yes ∧
    paragraph_11436.scope .user .ban .«自动或人工系统检索直接间接建库» s1 = .unknown := by
  decide +kernel

theorem scopeFilter :
    let s0 := observe
      [.«生成合成内容», .«生成处理构成所定义深度伪造», .«属于部署者»]
      [.«在欧盟设立», .«在欧盟生成内容», .«在欧盟传播内容», .«欧盟附加条文适用», .«在韩国设立», .«在韩国生成内容», .«在韩国传播内容», .«韩国附加条文适用»]
    paragraph_45417.scope .parties .effect .«第十章第七节适用» s0 = .no ∧
    paragraph_45952.scope .user .duty .«披露人工生成或操纵» s0 = .no ∧
    paragraph_47312.scope .parties .effect .«第十章第八节追加适用» s0 = .no ∧
    paragraph_48246.scope .user .duty .«确保清楚标明披露人工生成» s0 = .no ∧
    paragraph_42734.scope .provider .duty .«在文件元数据嵌入隐式标识以溯源» s0 = .yes := by
  decide +kernel

theorem limits :
    let s0 := observe [.«会员违约», .«政府监管执法或受害方要求», .«收到关联协议违约通知», .«合理怀疑涉及不诚实欺诈»] [.«法律政策允许»]
    paragraph_35670.scope .provider .power .«限制降级暂停终止订阅及当前未来访问使用» s0 = .yes ∧
    paragraph_36393.scope .provider .permission .«披露身份联系账户交易活动提示本地文件浏览查询输出工作流日志» s0 = .no ∧
    paragraph_37271.scope .provider .power .«合理裁量无责限制暂停或终止产品使用» s0 = .yes ∧
    paragraph_37271.scope .provider .noDuty .«调查或要求会员确认» s0 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe
      [.«依所列电邮收到书面通知», .«第十六条定义争议», .«已提通知», .«获告决定后六个月内», .«依本条仲裁»]
      [.«依指定实体方式收到», .«争议额超过一百万美元»]
    paragraph_61253.scope .parties .effect .«对平台通知生效» s0 .listedAddresses = .yes ∧
    paragraph_61253.scope .parties .effect .«对平台通知生效» s0 .listedMethods = .no ∧
    paragraph_64137.scope .user .permission .«经指定邮箱投诉» s0 = .yes ∧
    paragraph_66253.scope .parties .duty .«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁» s0 = .unknown ∧
    paragraph_66253.scope .parties .effect .«独任仲裁» s0 = .yes ∧
    paragraph_67185.scope .parties .priority .«本条仲裁协议适用香港法» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioGlobal
