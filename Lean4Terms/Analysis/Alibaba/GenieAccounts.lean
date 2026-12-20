import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieAccounts
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced
  (paragraph_7186 paragraph_5681 paragraph_18791 paragraph_26965 paragraph_1113
   paragraph_12016 paragraph_18624 paragraph_18302 paragraph_18399)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60
  (paragraph_8027 paragraph_4161 paragraph_5630 paragraph_5286 paragraph_4529
   paragraph_15567)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d
  (paragraph_843)
open Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3
  (paragraph_1748 paragraph_1988)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_2273 paragraph_11529)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Common evidence of a client purchase. Test "以上" at the Android
    boundary in both readings, holding the store task constant. -/
def handset (voice : Truth) : Evidence
  | .«安卓至少七点四点七» | .«客户端商城» | .«已绑定精灵账号» => .yes
  | .«语音购» => voice
  | .«苹果至少七点四点五» | .«安卓高于七点四点七» | .«苹果高于七点四点五»
  | .«内容消费» | .«会员权益消费» => .no
  | _ => .unknown

def channels (s : Evidence) (r : Reading) :=
  (paragraph_7186.scope .provider .effect .«商城由精灵提供» s r,
   paragraph_7186.scope .external .effect .«交易由淘宝提供» s r)

theorem boundary (voice : Truth) :
    let s := handset voice
    let fresh := observe [.«首次注册商城», .«独立官网或微信等使用商城»]
      [.«同号码已有精灵账号»]
    channels s .thresholdInclusive = (invert voice, voice) ∧
    channels s .thresholdStrict = (.no, .yes) ∧
    paragraph_8027.scope .user .permission .«在内嵌入口使用商城» s = .yes ∧
    paragraph_843.scope .provider .effect .«涵盖官网客户端内嵌微信小程序及未来商城形态» fresh = .yes ∧
    paragraph_8027.scope .user .duty .«经手机号或指定方式单独注册» fresh = .yes ∧
    paragraph_1748.scope .provider .effect .«自动注册精灵账号» fresh = .yes := by
  cases voice <;> decide +kernel

theorem importedPhone :
    let s := observe [.«自有精灵设备», .«淘宝快捷首次登录», .«精灵首次登录», .«淘宝已绑手机»] []
    let car := observe [.«内置设备», .«天猫精灵车机版», .«使用语音助手»] [.«自有精灵设备»]
    paragraph_4161.scope .user .duty .«单独绑定手机号» s = .yes ∧
    paragraph_5681.scope .user .noDuty .«重复绑定手机» s = .yes ∧
    paragraph_5681.scope .provider .permission .«取得淘宝绑定手机号» s = .yes ∧
    paragraph_5630.scope .parties .effect .«第三条前四款登录配网适用» car = .no ∧
    paragraph_5630.scope .user .duty .«绑定内置设备相关账号与精灵账号» car = .yes ∧
    paragraph_18791.scope .user .permission .«退出登录解绑当前设备» car = .yes ∧
    paragraph_18791.scope .provider .effect .«暂不支持直接注销» car = .yes := by decide +kernel

theorem deviceAccess :
    let shared := observe [.«已获设备分享», .«家庭或非本人使用», .«自有精灵设备»]
      [.«主子同意绑定», .«直接或间接授权»]
    let linked := observe [.«主子同意绑定», .«绑定成功», .«自有精灵设备»] []
    let lent := observe [.«直接或间接授权»] [.«平台同意»]
    paragraph_26965.scope .otherUser .permission .«控制已分享设备» shared = .yes ∧
    paragraph_5286.scope .user .duty .«保证家人及其他使用者知悉并同意签约» shared = .yes ∧
    paragraph_1113.scope .user .duty .«保证家庭成员或其他用户知悉并同意本政策» shared = .yes ∧
    paragraph_4529.scope .provider .effect .«主账号名设备和交互信息同步给子号» shared = .no ∧
    paragraph_4529.scope .provider .effect .«主账号名设备和交互信息同步给子号» linked = .yes ∧
    paragraph_12016.scope .provider .effect .«子号名与交互信息同步给主号» linked = .yes ∧
    paragraph_1988.scope .user .effect .«第三方使用或取信息授权无效» shared = .no ∧
    paragraph_1988.scope .user .effect .«第三方使用或取信息授权无效» lent = .yes ∧
    paragraph_2273.scope .user .effect .«第三方使用或取信息授权无效» lent = .yes := by decide +kernel

theorem directions :
    let application := observe [.«满足公示注销条件», .«自助注销账户», .«自有精灵设备»,
      .«已绑定淘宝»] [.«已注销淘宝»]
    let complete := observe [.«已注销淘宝», .«已绑定淘宝», .«自有精灵设备»]
      [.«违规被淘宝终止服务», .«违规被支付宝终止服务»]
    let separate := observe [.«应用至少六点三点一», .«自有精灵设备», .«单独注销精灵»]
      [.«已注销淘宝»]
    paragraph_11529.scope .user .power .«终止协议» application = .yes ∧
    paragraph_4161.scope .user .effect .«绑定精灵账号同步注销不可单独恢复数据权益» application = .no ∧
    paragraph_4161.scope .user .effect .«绑定精灵账号同步注销不可单独恢复数据权益» complete = .yes ∧
    paragraph_18624.scope .user .effect .«绑定精灵账号同步注销不可单独恢复数据权益» complete = .yes ∧
    paragraph_15567.scope .provider .power .«立即终止协议并依规处罚» complete = .no ∧
    paragraph_18302.scope .user .permission .«申请单独注销精灵» separate = .yes ∧
    paragraph_18399.scope .user .effect .«三日内无法重新注册精灵» separate = .yes ∧
    paragraph_4161.scope .user .effect .«不影响淘宝其他产品使用» separate = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.GenieAccounts
