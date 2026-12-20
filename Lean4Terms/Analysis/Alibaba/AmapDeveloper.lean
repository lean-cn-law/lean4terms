import Lean4Terms.Corporations.Alibaba.Amap.CN.OpenPlatform.Updated20251203He3fee4ea.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapDeveloper
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.OpenPlatform.Updated20251203He3fee4ea

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem quota :
    let s0 := observe
      [.«自然人», .«个人研究学习», .«个人认证开发者», .«已签平台协议», .«属于基础服务», .«每秒并发超限»]
      [.«超免费月额度», .«调用量超限», .«超额部分得到服务»]
    let s1 := observe [.«自然人», .«个人认证开发者», .«应用非自然人运营»] [.«个人研究学习»]
    let s2 := observe
      [.«自然人», .«个人研究学习», .«个人认证开发者», .«已签平台协议», .«属于基础服务», .«超免费月额度», .«使用应付费服务», .«未按时足额付费»]
      []
    paragraph_4802.scope .user .permission .«免费使用每月额度内基础服务» s0 = .yes ∧
    paragraph_4802.scope .user .duty .«付费购买» s0 = .no ∧
    paragraph_6516.scope .provider .power .«拒绝超限部分» s0 = .yes ∧
    paragraph_6516.scope .provider .effect .«超额请求无效或无返回» s0 = .yes ∧
    paragraph_6516.scope .provider .power .«要求按官网价格付超限使用费用» s0 .countRequests = .yes ∧
    paragraph_6516.scope .provider .power .«要求按官网价格付超限使用费用» s0 .countService = .no ∧
    paragraph_4802.scope .user .permission .«免费使用每月额度内基础服务» s1 = .no ∧
    paragraph_4802.scope .user .permission .«工单联系付费许可» s1 = .yes ∧
    paragraph_8405.scope .provider .power .«要求按企业标准付费» s1 = .yes ∧
    paragraph_4802.scope .user .duty .«付费购买» s2 = .yes ∧
    paragraph_22366.scope .provider .power .«要求每日按未付费用万分之五违约金» s2 = .yes := by
  decide +kernel

theorem noImplicitGrant :
    let s0 := observe [.«已买技术服务许可», .«本协议明确许可»] [.«获专门明确书面许可», .«法律法规允许», .«高德事先书面许可»]
    let s1 := observe [.«法律法规允许», .«已买技术服务许可»] [.«高德事先书面许可»]
    paragraph_5981.scope .user .ban .«用于模型算法训练或构建相关数据集» s0 = .yes ∧
    paragraph_12280.scope .user .ban .«复制模仿翻译修改衍生含数据库或传播公开展示等» s0 .common .assist = .no ∧
    paragraph_12391.scope .user .ban .«使任何人能下载或取得相关内容» s0 .common .assist = .yes ∧
    paragraph_21618.scope .user .duty .«赔二千万元违约金» s0 = .unknown ∧
    paragraph_11878.scope .user .ban .«工具访问抓取预读存储缓存截图检索索引等» s1 .common .consent = .no ∧
    paragraph_12154.scope .user .ban .«收费或其他直接间接获利提供本服务» s1 .common .instruct = .no ∧
    paragraph_12631.scope .user .ban .«渗透压力测试等可能影响线上稳定行为» s1 .common .authorize = .no ∧
    paragraph_6146.scope .user .ban .«直接存储缓存或技术抓取使用内部数据图片等» s1 = .yes := by
  decide +kernel

theorem missingReference :
    let s0 := observe [.«已通知补充», .«及时补充»] [.«未及时补充», .«明确拒绝补充»]
    let s1 := observe [.«已通知补充», .«未及时补充»] [.«及时补充», .«明确拒绝补充»]
    let s2 := observe [.«已通知补充», .«明确拒绝补充»] []
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s0 .timelySubmission = .yes ∧
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s0 .missedSubmission = .no ∧
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s1 .timelySubmission = .no ∧
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s1 .missedSubmission = .yes ∧
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s2 .timelySubmission = .yes ∧
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s2 .missedSubmission = .yes := by
  decide +kernel

theorem signage :
    let s0 := observe [.«使用服务期限内», .«仅为表明使用本服务», .«应用展示调用的地图页», .«向第三方披露», .«另签合同相反约定»] [.«高德同意»]
    let s1 := observe [.«使用高德标志», .«在地图图片内显示», .«高德同意», .«向第三方披露»] []
    paragraph_15576.scope .user .permission .«在应用标高德地图字样非排他不可转或再授权» s0 = .yes ∧
    paragraph_16353.scope .user .duty .«适当位置显示来源高德地图并要求客户同样遵守» s0 = .yes ∧
    paragraph_16598.scope .user .ban .«披露使用服务情况及合作事实内容» s0 = .yes ∧
    paragraph_16802.scope .provider .priority .«第七点一至七点八优先» s0 = .yes ∧
    paragraph_15943.scope .user .ban .«作应用最大标记» s1 = .no ∧
    paragraph_16598.scope .user .ban .«披露使用服务情况及合作事实内容» s1 = .no := by
  decide +kernel

theorem reportOnly :
    let s0 := observe [.«收到可能或已违法违约侵权举报投诉反馈»] [.«违反第四点十二条», .«同主体多次违法违规», .«关联主体单独或合计多次违法违规»]
    let s1 := observe [.«关联主体单独或合计多次违法违规», .«违反第四点十二条»] []
    paragraph_21618.scope .provider .power .«要求服务费违约金损害赔偿及追责» s0 = .yes ∧
    paragraph_21618.scope .user .duty .«赔二千万元违约金» s0 = .no ∧
    paragraph_21301.scope .provider .power .«不再提供申诉渠道» s0 = .no ∧
    paragraph_21301.scope .provider .power .«不再提供申诉渠道» s1 = .yes ∧
    paragraph_21618.scope .user .duty .«赔二千万元违约金» s1 = .yes := by
  decide +kernel

theorem ordinaryExit :
    let s0 := observe
      [.«不再使用平台服务», .«个人开发者», .«使用平台关闭服务功能», .«用户单方终止服务»]
      [.«协议终止», .«服务终止», .«双方另约»]
    let s1 := observe [.«协议终止», .«服务终止», .«已经平台申请或购买», .«自己或关联方具指定测绘资质»] [.«另有书面约定»]
    paragraph_20946.scope .user .permission .«依页面提交信息按风险提示确认关闭相应服务» s0 = .yes ∧
    paragraph_18125.scope .provider .effect .«为安全要求补手机号身份证信息» s0 = .yes ∧
    paragraph_24950.scope .parties .power .«无须理由单方终止协议» s0 = .yes ∧
    paragraph_24950.scope .user .duty .«先移除服务并从应用服务器等删除全部取得内容数据标识» s0 = .yes ∧
    paragraph_21051.scope .provider .power .«保留或删除账号及服务器全部数据含未完成数据» s0 = .no ∧
    paragraph_21051.scope .provider .effect .«服务费不退» s1 = .yes ∧
    paragraph_25785.scope .provider .power .«终止相应服务并退还相应费用» s1 = .yes ∧
    paragraph_25071.scope .user .ban .«继续使用服务内容数据标识» s1 = .yes ∧
    paragraph_25146.scope .parties .effect .«知识产权保密隐私赔偿违约免责限责适法争议继续有效» s1 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«永久终止提供本服务», .«多渠道通知», .«网站公告», .«挂号信»] [.«另有书面约定»]
    paragraph_20181.scope .provider .duty .«提前在平台网站公告» s0 = .yes ∧
    paragraph_20181.scope .provider .noDuty .«单独通知» s0 = .yes ∧
    paragraph_24252.scope .provider .effect .«公告发布日送达» s0 = .yes ∧
    paragraph_24252.scope .provider .effect .«寄出后第七工作日送达» s0 = .yes ∧
    paragraph_24252.scope .provider .priority .«取最早送达日» s0 = .yes := by
  decide +kernel

theorem territory :
    let s0 := observe [.«服务器在大陆外», .«在大陆外使用平台服务», .«九十日内协商不成»] [.«高德事先书面许可»]
    paragraph_25455.scope .user .duty .«书面通知详情» s0 = .yes ∧
    paragraph_25455.scope .provider .power .«决定是否提供服务» s0 = .yes ∧
    paragraph_25455.scope .user .liability .«自担风险后果责任并赔损» s0 = .yes ∧
    paragraph_25367.scope .parties .duty .«向被告住所或合同履行地法院诉讼» s0 = .yes := by
  decide +kernel


/-- The unlocated cross-reference is not a list of remedies. -/
theorem reviewUnresolved :
    let s := observe [.«已通知补充», .«及时补充», .«审核或使用中»]
      [.«未及时补充», .«明确拒绝补充», .«发现违法或违约», .«监管调查下架或要求停运»,
       .«判断应用不合约且限期内未纠正», .«开发者认证未过且限期内仍未通过»]
    paragraph_8734.needs.contains "本协议4.15条未定位" = true ∧
    paragraph_8734.scope .provider .power .«依第四点十五条处置» s .timelySubmission = .yes ∧
    paragraph_13865.scope .provider .power .«暂停终止收权限配额收证封号» s = .no := by
  decide +kernel

def aboveLimit (rate total served : Truth) : Evidence
  | .«每秒并发超限» => rate
  | .«调用量超限» => total
  | .«超额部分得到服务» => served
  | _ => .unknown

def feeDemand (s : Evidence) (r : Reading) :=
  paragraph_6516.scope .provider .power .«要求按官网价格付超限使用费用» s r

/-- Change only when an excess request counts for charging, keep the
    independently specified right to limit requests. -/
theorem chargeDifference (rate total served : Truth) :
    let s := aboveLimit rate total served
    (feeDemand s .countRequests = .yes ∧ feeDemand s .countService = .no ↔
      (rate = .yes ∨ total = .yes) ∧ served = .no) ∧
    (feeDemand s .countService = .yes ↔
      (rate = .yes ∨ total = .yes) ∧ served = .yes) ∧
    paragraph_6516.scope .provider .power .«拒绝超限部分» s = either rate total := by
  cases rate <;> cases total <;> cases served <;> decide +kernel

theorem chargeCost :
    feeDemand (aboveLimit .yes .no .unknown) .countService = .unknown ∧
    feeDemand (aboveLimit .yes .no .no) .countService = .no ∧
    feeDemand (aboveLimit .yes .no .yes) .countService = .yes ∧
    feeDemand (aboveLimit .no .no .yes) .countService = .no := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapDeveloper
