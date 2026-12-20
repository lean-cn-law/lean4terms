import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearAccount
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
  (paragraph_2727 paragraph_17633 paragraph_3476 paragraph_3627 paragraph_2092
   paragraph_3842 paragraph_22175 paragraph_22255 paragraph_9515 paragraph_9610)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90
  (paragraph_3080 paragraph_16639 paragraph_20476 paragraph_20535 paragraph_8716
   paragraph_21707 paragraph_21838)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa
  (paragraph_757)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724
  (paragraph_2718 paragraph_3826 paragraph_20557)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787
  (paragraph_12828 paragraph_2462)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393
  (paragraph_11117)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
  (paragraph_2355)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_221)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_9186 paragraph_10079)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A successful pairing is represented separately from the user's first
    request to disconnect. No cloud upload is assumed. -/
def afterUnlink (paired : Truth) : Evidence
  | .«已解除绑定» | .«拟解绑» => .yes
  | .«再绑定其他设备» => paired
  | .«已注销穿戴账号» | .«已注销千问账号» | .«主动启本地相册云同步并提供内容» => .no
  | _ => .unknown

theorem pair (paired : Truth) :
    let s := afterUnlink paired
    paragraph_2727.scope .user .duty .«解绑前保存或备份全部数据» s = .yes ∧
    paragraph_17633.scope .provider .noDuty .«提供备份» s = .yes ∧
    paragraph_3080.scope .provider .effect .«采设备照片视频上传云端传夸克网盘» s = .no ∧
    paragraph_16639.scope .provider .effect .«向夸克网盘传绑定信息及设备照片视频相应位置» s = .unknown ∧
    paragraph_757.scope .user .permission .«手机端眼镜设置电话关闭语音通话并删除通讯录信息» s = .yes ∧
    paragraph_3476.scope .user .effect .«同步注销千问账号» s = .no ∧
    paragraph_2718.scope .provider .effect .«自动恢复出厂并删除原设备数据» s = paired ∧
    paragraph_2727.scope .provider .effect .«自动恢复出厂并删除原设备数据» s = paired := by
  cases paired <;> decide +kernel

def fromWear (completed : Truth) : Truth :=
  let s : Evidence := fun
    | .«已注销穿戴账号» => completed
    | _ => .unknown
  paragraph_3476.scope .user .effect .«同步注销千问账号» s

def fromQwen (completed : Truth) : Truth :=
  let s : Evidence := fun
    | .«已注销千问账号» => completed
    | _ => .unknown
  paragraph_3627.scope .user .effect .«同步注销关联穿戴账号且不可恢复» s

theorem cascade (completed : Truth) :
    let s := observe [.«已注销穿戴账号», .«主动注销账号», .«技术上难删除»] [.«法规另定»]
    let request := observe [.«已提交注销申请»] []
    paragraph_2092.scope .provider .effect .«关联千问登录各服务功能的会员及资产» s = .yes ∧
    paragraph_20476.scope .user .effect .«同步注销千问账号» s = .yes ∧
    paragraph_20535.scope .provider .duty .«匿名或限存储和必要安全措施» s = .yes ∧
    paragraph_12828.scope .provider .duty .«提交后十五日内处理完成» request = .yes ∧
    paragraph_11117.scope .user .power .«终止本协议» request = .unknown ∧
    fromWear completed = completed ∧ fromQwen completed = completed ∧
    fromQwen (fromWear completed) = completed ∧ fromWear .unknown = .unknown := by
  cases completed <;> decide +kernel

theorem missingVersion :
    let gap := observe [.«千问账号事项», .«本协议未约定», .«已提交注销申请»] []
    let covered := observe [.«千问账号事项»] [.«本协议未约定»]
    paragraph_3842.scope .parties .priority .«依千问用户协议和夸克账号注销协议» gap = .yes ∧
    paragraph_3826.scope .parties .priority .«依千问用户协议和夸克账号注销协议» covered = .no ∧
    paragraph_2355.scope .provider .duty .«提供七自然日锁定期» gap = .yes ∧
    paragraph_221.scope .provider .duty .«提供十四自然日锁定期» gap = .yes ∧
    paragraph_12828.scope .provider .duty .«提交后十五日内处理完成» gap = .yes ∧
    paragraph_3842.scope .provider .duty .«提供七自然日锁定期» gap = .unknown ∧
    paragraph_3842.scope .provider .duty .«提供十四自然日锁定期» gap = .unknown := by decide +kernel

def serviceStopped (actual : Truth) : Evidence
  | .«构成根本违约» => .yes
  | .«违反淘宝规定被淘宝终止服务» => actual
  | .«违反支付宝规定被支付宝终止服务» => .no
  | _ => .unknown

theorem propagation (actual : Truth) :
    let s := serviceStopped actual
    paragraph_9186.scope .provider .power .«终止提供服务» s = .yes ∧
    paragraph_10079.scope .provider .power .«中止或终止其他协议合作» s = .unknown ∧
    paragraph_22175.scope .provider .power .«立即终止并按平台规则惩罚» s = actual ∧
    paragraph_20557.scope .provider .power .«立即终止并按平台规则惩罚» s = actual ∧
    paragraph_22255.scope .provider .noDuty .«继续提供服务» s = .unknown := by
  cases actual <;> decide +kernel

theorem timeOrigin :
    let s := observe [.«申请删除克隆音色», .«属政策个人信息», .«纪要转写完成»]
        [.«已删除克隆音色», .«已注销账号», .«法定强制留存»]
    paragraph_8716.scope .provider .duty .«九十日内清样本特征» s = .yes ∧
    paragraph_9515.scope .provider .duty .«九十日内清相关声纹» s = .no ∧
    paragraph_9610.scope .provider .ban .«用于声纹识别身份验证» s = .yes ∧
    paragraph_21707.scope .provider .duty .«按所称诉讼时效要求至少存三年» s = .yes ∧
    paragraph_21838.scope .provider .effect .«考虑其他特别约定或法律规定» s = .yes ∧
    paragraph_2462.scope .provider .duty .«自动删除声纹特征» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.WearAccount
