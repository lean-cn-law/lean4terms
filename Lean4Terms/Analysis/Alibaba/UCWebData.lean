import Lean4Terms.Corporations.Alibaba.UC.US.Privacy.Updated20261029H389ed5a6.Agreement
import Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCWebData
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.UC.US.Privacy.Updated20261029H389ed5a6
  (paragraph_752 paragraph_13768 paragraph_13444 paragraph_4307 paragraph_8111
   paragraph_12370 paragraph_3170 paragraph_1434 paragraph_10058 paragraph_13109)
open Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92
  (paragraph_22190 paragraph_2959 paragraph_4590 paragraph_21638 paragraph_13057
   paragraph_11474 paragraph_24476 paragraph_9249)
open Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1
  (paragraph_1673 paragraph_1850 paragraph_3983 paragraph_5440)
open Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
  (paragraph_8097 paragraph_6961)
open Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842
  (paragraph_5505)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem signedOut :
    let s := observe [.«平台认定长期未登录», .«技术上无法判断是否停用»]
      [.«长期未使用服务», .«已通知UCWeb»]
    let t := observe [.«长期未使用服务», .«移动应用技术上无法判断是否卸载»,
      .«已终止使用», .«已通知UCWeb»] []
    paragraph_752.scope .user .permission .«自选创建账号或无需登录使用浏览器服务» s = .yes ∧
    paragraph_22190.scope .provider .power .«删除账号» s = .yes ∧
    paragraph_13768.scope .provider .power .«移除账号与提交资料» s = .no ∧
    paragraph_2959.scope .user .permission .«随时删除账号» s = .no ∧
    paragraph_2959.scope .user .permission .«随时删除账号» t = .yes ∧
    paragraph_13768.scope .provider .power .«移除账号与提交资料» t = .yes ∧
    paragraph_13444.scope .provider .possibility .«依法仍需存储信息» t = .yes := by decide +kernel

theorem avatar :
    let s := observe [.«头像», .«向平台提供材料», .«同意本协议», .«以谷歌登录»,
      .«使用服务», .«基于同意处理»] [.«属于保密信息»]
    paragraph_4590.scope .provider .effect .«不属保密信息» s = .yes ∧
    paragraph_4590.scope .provider .effect .«不视为保密个人敏感或专有资料» s = .yes ∧
    paragraph_21638.scope .parties .effect .«隐私政策为协议组成并受协议约束» s = .yes ∧
    paragraph_752.scope .user .effect .«授权收账号凭据邮箱头像等资料» s = .yes ∧
    paragraph_4307.scope .provider .possibility .«按授权页获取邮箱头像等» s = .yes ∧
    paragraph_8111.scope .user .permission .«随时联系撤回同意» s = .yes ∧
    paragraph_12370.scope .user .effect .«同意数据转往居住国以外» s = .yes := by decide +kernel

theorem browserStorage :
    let cn := observe [.«使用无痕模式», .«退出无痕模式», .«关闭书签云同步»] []
    let enSite := observe [.«使用无痕模式»] []
    paragraph_1673.scope .provider .effect .«清除本地搜索浏览史缓存及Cookie并不展示» cn = .yes ∧
    paragraph_1673.scope .provider .effect .«仍收设备与服务日志并用于优化» cn = .yes ∧
    paragraph_1850.scope .user .permission .«删除云端书签» cn = .yes ∧
    paragraph_3170.scope .provider .effect .«设备不记搜索史和访问网站» enSite = .yes ∧
    paragraph_3170.scope .external .possibility .«运营商仍可见IP及浏览史» enSite = .yes ∧
    paragraph_13057.scope .provider .disclaimer .«完全隐匿身份位置活动保证» enSite = .yes := by
  decide +kernel

theorem recording :
    let notes := observe [.«自选使用AI笔记», .«受托处理AI笔记»] [.«使用AI角色聊天»]
    let chat := observe [.«使用AI角色聊天»] [.«自选使用AI笔记», .«受托处理AI笔记»]
    let supportDesk := observe [.«已去标识化», .«无法识别身份»] [.«已安全加密»]
    let cn := observe [.«AI生成输出», .«存在相关权益»] [.«UC公司允许»]
    paragraph_1434.scope .provider .effect .«收集录制上传音频和生成文本用于转写摘要等» notes = .yes ∧
    paragraph_10058.scope .provider .effect .«委托新加坡阿里云在新加坡处理录音内容» notes = .yes ∧
    paragraph_13109.scope .external .ban .«使用笔记信息训练AI模型» notes = .yes ∧
    paragraph_13109.scope .external .ban .«使用笔记信息训练AI模型» chat = .no ∧
    paragraph_11474.scope .provider .effect .«不授予输出任何权利» chat .noGrant = .yes ∧
    paragraph_11474.scope .provider .possibility .«不授予输出任何权利» chat .uncertainGrant = .yes ∧
    paragraph_3983.scope .provider .effect .«用沟通资料训练智能客服» supportDesk = .yes ∧
    paragraph_5440.scope .provider .effect .«机器学习模型训练分析挖掘用于优化研发决策» supportDesk = .no ∧
    paragraph_8097.scope .user .effect .«与公司之间输出权益归用户» cn = .yes ∧
    paragraph_6961.scope .user .ban .«将AI服务及输出用于商业化» cn = .yes := by decide +kernel

/-- Separate accounts in the English and mainland services. Money in whole
    USD for the former. No conversion of the mainland cap is assumed. -/
def upper (paid relevant : Truth) (amount : Option Nat) (ask : Nat) (view : Reading) :=
  let s : Evidence := fun
    | .«付过费用» => paid
    | .«付过相关软件费» => relevant
    | _ => .unknown
  let cap := paragraph_24476.scope .provider .effect .«累计责任上限五百美元» s view
  let exactFee := paragraph_24476.scope .provider .effect .«累计责任上限为向公司就引发请求的软件所付金额» s
  if cap == .yes then withinCap cap (some 500) (some ask)
  else withinCap exactFee amount (some ask)

theorem caps :
    let s := observe [.«公司原因导致不可用»] [.«明确同意费用和条款»]
    paragraph_9249.scope .provider .ban .«提供付费会员服务» s = .yes ∧
    upper .no .no none 500 .anyPayment = .yes ∧
    upper .no .no none 501 .sameSoftware = .no ∧
    upper .yes .yes (some 8) 9 .sameSoftware = .no ∧
    upper .yes .no none 9 .anyPayment = .unknown ∧
    upper .yes .no none 9 .sameSoftware = .yes ∧
    withinCap (paragraph_5505.scope .provider .effect .«赔偿最高为实际收取的相关服务费总额» s)
      none (some 9) = .unknown := by decide +kernel

end Lean4Terms.Analysis.Alibaba.UCWebData
