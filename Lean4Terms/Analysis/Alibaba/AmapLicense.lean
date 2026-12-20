import Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.OpenPlatform.Updated20251203He3fee4ea.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.US.OpenPlatform.Updated20261028H5fb1b971.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapLicense
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17
  (paragraph_3034)
open Lean4Terms.Corporations.Alibaba.Amap.CN.OpenPlatform.Updated20251203He3fee4ea
  (paragraph_4802 paragraph_5981 paragraph_17219 paragraph_17361 paragraph_24950
   paragraph_21051 paragraph_25785 paragraph_22815 paragraph_24252 paragraph_25367)
open Lean4Terms.Corporations.Alibaba.Amap.US.OpenPlatform.Updated20261028H5fb1b971
  (paragraph_5680 paragraph_9114 paragraph_9693 paragraph_10157 paragraph_13805
   paragraph_13031 paragraph_14471 paragraph_25137 paragraph_25666 paragraph_26442
   paragraph_18866 paragraph_35168 paragraph_26577 paragraph_32308 paragraph_32133
   paragraph_31902 paragraph_32466 paragraph_32762 paragraph_34586)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare independent contract offers, not simultaneous rights. -/
theorem differentGrants :
    let s := observe [.«遵守条款», .«自然人», .«个人研究学习», .«个人认证开发者»,
      .«已签平台协议», .«属于基础服务», .«依约合规», .«已付适用费用», .«协议期限内»,
      .«仅将移动屏幕投射车载显示»]
      [.«超免费月额度», .«获专门明确书面许可», .«另有书面协议允许»]
    paragraph_3034.scope .user .permission .«个人学习研究欣赏生活娱乐使用高德AI» s = .yes ∧
    paragraph_4802.scope .user .permission .«免费使用每月额度内基础服务» s = .yes ∧
    paragraph_5981.scope .user .ban .«应用于车载含投射» s = .yes ∧
    paragraph_5981.scope .user .ban .«用于模型算法训练或构建相关数据集» s = .yes ∧
    paragraph_5680.scope .user .permission .«仅为开发应用并集成SDK及接口使用» s = .yes ∧
    paragraph_9114.scope .user .ban .«集成进车辆或组件含陆空载人无人系统» s = .no ∧
    paragraph_9693.scope .user .ban .«用于或关联车辆自动控制系统功能» s = .yes ∧
    paragraph_10157.scope .user .ban .«用于机器学习或人工智能优化训练含数据外推» s = .yes := by
  decide +kernel

theorem consentOnly :
    let s := observe [.«通过平台获取最终用户设备位置等必要数据»,
      .«使用涉及高德收集个人信息的产品», .«在应用使用服务», .«法律允许», .«为改进优化服务»]
      [.«单独附件或协议允许», .«服务取得且匿名并聚合»]
    paragraph_17219.scope .user .duty .«向最终用户披露并确保知情授权» s = .yes ∧
    paragraph_17361.scope .user .duty .«确保最终用户充分知情并明示授权及高德合法获取必要信息» s = .yes ∧
    paragraph_13805.scope .user .duty .«遵守隐私法并落实安全保护含有效传输告知» s = .yes ∧
    paragraph_13031.scope .user .ban .«直接或经应用向公司传输最终用户个人数据» s = .yes ∧
    paragraph_14471.scope .group .effect .«本协议不限制公司及关联方统计使用地理数据» s = .no := by
  decide +kernel

theorem separateDeletion :
    let s := observe [.«用户单方终止协议»] [.«双方另约», .«提前三个月书面通知»]
    let t := observe [.«协议终止», .«协议届满或终止»] []
    paragraph_24950.scope .parties .power .«无须理由单方终止协议» s = .yes ∧
    paragraph_24950.scope .user .duty .«先移除服务并从应用服务器等删除全部取得内容数据标识» s = .yes ∧
    paragraph_25137.scope .parties .power .«随时终止协议或部分订阅» s = .no ∧
    paragraph_21051.scope .user .duty .«自行备份并处理与最终用户事项» t = .yes ∧
    paragraph_25666.scope .user .effect .«相应许可立即自动终止并失去访问» t = .yes ∧
    paragraph_26442.scope .user .duty .«三十日内卸载删除销毁全部相关软件备份及公司提供的其他材料» t = .yes ∧
    paragraph_18866.scope .user .duty .«保存足证使用范围的资料三年» t = .yes ∧
    paragraph_35168.scope .parties .effect .«许可限制数据费用记录审计产权反馈保密终止后果免责赔偿责任杂项定义存续» t = .yes := by
  decide +kernel

theorem exceptionAndDiscretion :
    let s := observe [.«自己或关联方具指定测绘资质», .«已经平台申请或购买», .«服务终止»]
      [.«另有书面约定»]
    let t := observe [.«订阅或协议届满终止», .«未花充值款», .«协议付款义务»] []
    paragraph_21051.scope .provider .effect .«服务费不退» s = .yes ∧
    paragraph_25785.scope .provider .power .«终止相应服务并退还相应费用» s = .yes ∧
    paragraph_25785.scope .user .claim .«终止相应服务并退还相应费用» s = .unknown ∧
    paragraph_26577.scope .provider .noDuty .«退还此前付款» t = .no ∧
    paragraph_26577.scope .parties .effect .«到期终止不影响已发生付款义务» t = .yes ∧
    paragraph_32308.scope .parties .effect .«不得排除或限制责任» t = .yes := by decide +kernel

def exposure (paidService paidAll sought : Option Nat) (payment : Truth) :=
  let s := observe [.«法律允许限责»] []
  let t : Evidence := fun
    | .«协议付款义务» => payment
    | .«侵犯对方知识产权» | .«法律禁止排除或限制» => .no
    | _ => .unknown
  let exceptionScope := paragraph_32133.scope .parties .effect .«不得排除或限制责任» t
  let u : Evidence := fun
    | .«第十二点二条例外» => exceptionScope
    | _ => .unknown
  (withinCap (paragraph_22815.scope .provider .effect .«高德赔偿不超违约前十二个月该服务总实付» s)
      paidService sought,
   withinCap (paragraph_31902.scope .parties .effect .«双方损害赔偿合计不超事发前十二个月协议总实付» u)
      paidAll sought)

theorem twoLedgers :
    exposure (some 0) (some 60) (some 30) .no = (.no, .yes) ∧
    exposure (some 0) (some 60) (some 30) .yes = (.no, .unknown) ∧
    exposure none (some 60) (some 0) .unknown = (.unknown, .unknown) ∧
    exposure (some 0) (some 0) (some 0) .no = (.yes, .yes) := by decide +kernel

theorem boundary (one allFees sought : Nat) :
    exposure (some one) (some allFees) (some sought) .no = (.no, .yes) ↔
      one < sought ∧ sought ≤ allFees := by
  change ((if sought ≤ one then Truth.yes else .no),
          (if sought ≤ allFees then Truth.yes else .no)) = (.no, .yes) ↔ _
  split <;> split <;> simp <;> omega

theorem noticeAndForum :
    let s := observe [.«电子邮件», .«已发至联系邮箱», .«九十日内协商不成», .«协议下争议»] []
    paragraph_24252.scope .provider .effect .«进入指定邮件系统时送达» s = .yes ∧
    paragraph_32466.scope .parties .effect .«发送时视为收到» s = .yes ∧
    paragraph_32762.scope .parties .duty .«用英文发法律通知» s = .yes ∧
    paragraph_25367.scope .parties .duty .«向被告住所或合同履行地法院诉讼» s = .yes ∧
    paragraph_34586.scope .parties .duty .«依当时港仲规则香港英语单人约束仲裁» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.AmapLicense
