import Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkCarbonExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1
  (paragraph_646 paragraph_765)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49
  (paragraph_386 paragraph_1133 paragraph_2230 paragraph_1844 paragraph_6476
   paragraph_6855 paragraph_6954 paragraph_7022)
open Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af
  (paragraph_1612 paragraph_1693 paragraph_2177 paragraph_2402 paragraph_6903
   paragraph_6989 paragraph_6497 paragraph_7479)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_880 paragraph_543)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem scopeOfLink :
    let s := observe [.«使用碳账户», .«按提示签约», .«注册碳账户», .«首次第三方授权登录»,
      .«登录碳账户», .«开启低碳空间», .«参与减碳», .«已统计汇总», .«兑换权益»]
      [.«绑定第三方账户»]
    paragraph_646.needs.contains "碳账户协议@AKCO" = true ∧
    paragraph_765.needs.contains "碳账户隐私@AKCP" = true ∧
    paragraph_386.scope .user .effect .«视为同意补充协议» s = .yes ∧
    paragraph_1133.scope .user .permission .«开通碳账户» s = .yes ∧
    paragraph_1612.scope .user .duty .«提供手机号» s = .yes ∧
    paragraph_1693.scope .user .duty .«绑定手机号» s = .yes ∧
    paragraph_2230.scope .provider .duty .«依合意与隐私政策收集第三方日志并统计汇总» s = .no ∧
    paragraph_2177.scope .provider .effect .«收集开通日起日志含时间状态减碳量供发放统计展示» s = .yes ∧
    paragraph_2230.scope .provider .duty .«减碳量一比一转为积分» s = .yes ∧
    paragraph_2402.scope .provider .possibility .«收集夸克账户ID» s = .yes := by decide +kernel

/-- A linked service is in use. The first component describes only the
    carbon service. No transition to closure of the whole account is presumed. -/
def request (outstanding confirmed : Truth) : Evidence
  | .«提交关闭申请» | .«已登录» | .«拟申请关闭» => .yes
  | .«仍有未用积分» => outstanding
  | .«已确认无未用积分» => confirmed
  | .«已关闭碳账户服务» | .«主动注销完成» | .«申请注销» => .no
  | _ => .unknown

theorem independent (outstanding confirmed : Truth) :
    let s := request outstanding confirmed
    paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s .positiveBalance = outstanding ∧
    paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s .unconfirmedBalance = invert confirmed ∧
    paragraph_1844.scope .user .effect .«碳账户同步注销» s = .no ∧
    paragraph_1693.scope .user .permission .«经碳账户更多我的绑定账号解绑第三方» s = .yes ∧
    paragraph_6903.scope .user .permission .«经夸克我的头像账号与安全提交注销申请» s = .yes ∧
    paragraph_6989.scope .provider .duty .«依法删除或匿名化» s = .no ∧
    paragraph_880.scope .user .effect .«同意放弃未耗权益和未来预期利益» s = .no := by
  cases outstanding <;> cases confirmed <;> decide +kernel

/-- A proposed preview beside the unlink action requires verified zero before automatic
    closure. Other applications can still be referred to a person. -/
def automatic (outstanding confirmed : Truth) :=
  let s := request outstanding confirmed
  both (paragraph_1844.scope .user .permission .«按提示申请关闭碳账户» s)
    (both (invert (paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s .positiveBalance))
      (invert (paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s .unconfirmedBalance)))

theorem preview (outstanding confirmed : Truth) :
    (automatic outstanding confirmed = .yes ↔ outstanding = .no ∧ confirmed = .yes) ∧
    automatic .no .unknown = .unknown ∧ automatic .yes .no = .no ∧
    automatic .no .yes = .yes ∧
    paragraph_1693.scope .user .permission .«经碳账户更多我的绑定账号解绑第三方»
      (request outstanding confirmed) = .yes := by
  cases outstanding <;> cases confirmed <;> decide +kernel

theorem residue :
    let s := observe [.«已关闭碳账户服务», .«满足注销条件», .«自助注销碳账户», .«协议终止»,
      .«主动注销完成», .«已删相关信息», .«暂不能清除备份», .«过往违约», .«适用所举电商法义务»] []
    paragraph_1844.scope .user .effect .«碳账户同步注销» s = .yes ∧
    paragraph_1844.scope .provider .duty .«清空碳账户信息» s = .yes ∧
    paragraph_6476.scope .user .power .«终止协议» s = .yes ∧
    paragraph_6855.scope .provider .noDuty .«向用户或指定第三人披露账号信息» (observe [.«协议终止»] []) = .unknown ∧
    paragraph_6954.scope .provider .power .«按法定期限方式继续保存其他内容信息» s = .yes ∧
    paragraph_7022.scope .provider .power .«依约追究既往违约» s = .yes ∧
    paragraph_6989.scope .provider .duty .«依法删除或匿名化» s = .yes ∧
    paragraph_6497.scope .provider .duty .«安全存储限制其他处理至备份可清或匿名化» s = .yes ∧
    paragraph_7479.scope .provider .duty .«自交易完成至少保存三年商品服务及交易信息» s = .yes ∧
    paragraph_543.scope .provider .duty .«删除或匿名处理账号信息» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkCarbonExit
