import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.CloudHealth.Observed20261220H86de532a.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearHealthFlow
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90
  (paragraph_9151 paragraph_551 paragraph_11013 paragraph_10796 paragraph_11227
   paragraph_11127 paragraph_21551 paragraph_21382 paragraph_22569)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.CloudHealth.Observed20261220H86de532a
  (paragraph_38 paragraph_808 paragraph_295 paragraph_679 paragraph_1292
   paragraph_1028 paragraph_920 paragraph_166 paragraph_1345 paragraph_1496
   paragraph_764)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
  (paragraph_12387 paragraph_12610 paragraph_21737 paragraph_12488 paragraph_21595
   paragraph_21839)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724
  (paragraph_11489)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The service switch, category authorization and separate consent
    record are independent pieces of evidence. -/
def first (consent category : Truth) : Evidence
  | .«处理敏感信息» | .«同意隐私政策» | .«敏感健康信息» | .«上传健康信息»
  | .«首次进入健康中心相关功能» | .«健康云同步开启» => .yes
  | .«健康单独同意» => consent
  | .«已授权同步此类别» => category
  | _ => .unknown

/-- Suggested preflight check for a new sample. The three-valued output
    represents the evidence supporting dispatch, never actual collection. -/
def fresh (consent category : Truth) :=
  let s := first consent category
  both (invert (paragraph_9151.scope .provider .ban .«收用敏感健康信息» s))
    (paragraph_38.scope .provider .effect .«云存用于多设备查看连续分析» s)

theorem consentRecord (consent category : Truth) :
    let s := first consent category
    paragraph_12387.scope .provider .duty .«取得单独同意» s = .yes ∧
    paragraph_551.scope .provider .effect .«不视为单独同意附加或非必要» s = .yes ∧
    paragraph_11013.scope .provider .duty .«显著告知处理规则范围影响» s = .yes ∧
    paragraph_808.scope .provider .effect .«默认开启» s = .yes ∧
    paragraph_295.scope .provider .effect .«不提供只上云免解读或逐项拆分» s = .yes ∧
    paragraph_295.scope .provider .possibility .«为服务及相关模型优化» s = .yes ∧
    paragraph_10796.scope .provider .effect .«按类别同步云存并AI解读» s = category ∧
    fresh consent category = both consent category ∧
    (fresh consent category = .yes ↔ consent = .yes ∧ category = .yes) ∧
    fresh .unknown .yes = .unknown ∧ fresh .no .yes = .no ∧ fresh .yes .yes = .yes := by
  cases consent <;> cases category <;> decide +kernel

/-- A cached sample, acquired with the then current permissions.
    The switch evidence may later be missing or show withdrawal. -/
def atReconnect (active : Truth) : Evidence
  | .«断连时暂存» | .«已重连» | .«采集时同步及该类开启» => .yes
  | .«当前同步及该类开启» => active
  | _ => .unknown

def upload (active : Truth) (r : Reading) :=
  paragraph_679.scope .provider .effect .«重连自动上传» (atReconnect active) r

theorem cached (active : Truth) :
    let s := atReconnect active
    let stop := observe [.«健康云同步已关», .«关闭该类别»] []
    paragraph_12610.scope .provider .effect .«重连后上传» s = .yes ∧
    paragraph_21737.scope .provider .effect .«重连后上传» s = .yes ∧
    paragraph_11227.scope .provider .effect .«重连自动上传» s = .yes ∧
    paragraph_1292.scope .provider .ban .«上传增量健康数据» stop = .yes ∧
    paragraph_11127.scope .provider .ban .«上传相应数据» stop = .yes ∧
    paragraph_1028.scope .provider .effect .«该类仅留本地» stop = .yes ∧
    upload active .currentSwitch = active ∧ upload active .collectionSwitch = .yes ∧
    (upload active .currentSwitch = upload active .collectionSwitch ↔ active = .yes) ∧
    upload .no .currentSwitch = .no ∧ upload .unknown .currentSwitch = .unknown := by
  cases active <;> decide +kernel

theorem erase :
    let stop := observe [.«欲关健康云同步», .«健康云同步已关», .«发出相关语音指令»]
      [.«健康云同步开启», .«选择清除个人云端数据», .«运动健康关闭»]
    let clear := observe [.«二次确认清除», .«选择清除个人云端数据», .«已清除云端数据»,
      .«有历史本地缓存»] [.«提出健康数据删除请求», .«法定强制留存»]
    let request := observe [.«提出健康数据删除请求»] [.«法定强制留存», .«技术上难立即删除»]
    paragraph_11489.scope .provider .duty .«停为运动健康采相关信息» stop = .no ∧
    paragraph_920.scope .user .duty .«二次确认» stop = .yes ∧
    paragraph_166.scope .provider .duty .«停止新增健康记忆» stop = .yes ∧
    paragraph_12488.scope .provider .ban .«因未开云限制其他基础功能» stop = .yes ∧
    paragraph_1345.scope .provider .effect .«语音拒答引导开云服务» stop = .yes ∧
    paragraph_1496.scope .provider .duty .«清除账号全部运动健康云数据并关同步» stop = .no ∧
    paragraph_1496.scope .provider .duty .«清除账号全部运动健康云数据并关同步» clear = .yes ∧
    paragraph_21551.scope .provider .effect .«展示缓存历史» clear = .yes ∧
    paragraph_21382.scope .provider .duty .«及时删健康数据含本地云端副本» clear = .no ∧
    paragraph_21382.scope .provider .duty .«及时删健康数据含本地云端副本» request = .yes := by
  decide +kernel

theorem responsibility :
    let loss := observe [.«故意或重大过失致损», .«平台存在过错», .«因协议或使用致损»,
      .«因遗失损坏超期或清除等未上传或丢失», .«防护设施遭破坏», .«致未授权访问披露篡改毁坏»,
      .«合法权益受损»] [.«生效司法裁判»]
    let accident := observe [.«因遗失损坏超期或清除等未上传或丢失»]
      [.«平台存在过错», .«故意或重大过失致损», .«依法不得排除限制»]
    paragraph_21595.scope .provider .disclaimer .«因协议或使用所致数据丢失泄露及各类赔偿责任» loss = .yes ∧
    paragraph_21737.scope .provider .disclaimer .«无过错范围内无法上传或丢失责任» loss = .no ∧
    paragraph_21839.scope .provider .liability .«依法担责» loss = .yes ∧
    paragraph_22569.scope .provider .liability .«相应法律责任» loss = .yes ∧
    paragraph_764.scope .provider .duty .«传输存储加密等保护» loss = .yes ∧
    paragraph_12610.scope .provider .disclaimer .«无过错范围内无法上传或丢失责任» accident = .yes ∧
    paragraph_21839.scope .provider .liability .«依法担责» accident = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.WearHealthFlow
