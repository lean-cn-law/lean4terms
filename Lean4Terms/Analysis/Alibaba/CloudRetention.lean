import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudRetention
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_10048)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_10101 paragraph_18838 paragraph_18909 paragraph_7374 paragraph_5517
   paragraph_5566 paragraph_6012 paragraph_10418 paragraph_17080 paragraph_17180
   paragraph_17769 paragraph_20441 paragraph_33286 paragraph_33374 paragraph_104767
   paragraph_104661 paragraph_6181)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
  (paragraph_493 paragraph_863 paragraph_1032)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_2663)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A right over the record, a frozen interface and continued storage
    can all hold for one user at once. Receivables require separate evidence. -/
theorem frozenMessages (unpaid : Truth) :
    let s : Evidence := fun
      | .«经云服务生成加工存储上传下载分发等处理» | .«消息队列» | .«暂停服务或技术支持» |
        .«服务暂停» | .«有业务数据» | .«正在自动核查» => .yes
      | .«法规另规» | .«主管部门要求» | .«双方另约» | .«暂停满七日» | .«特别约定» |
        .«发现未履行完毕合同» | .«发现税款未缴» | .«发现其他法定义务未履行» => .no
      | .«发现费用未结清» => unpaid
      | _ => .unknown
    paragraph_10048.scope .user .effect .«用户完全控制业务数据» s = .yes ∧
    paragraph_10101.scope .user .effect .«完全拥有经服务加工存取传输等业务数据» s = .yes ∧
    paragraph_18838.scope .user .effect .«无法经控制台接口或其他途径访问实例消息» s = .yes ∧
    paragraph_18909.scope .provider .duty .«暂停后七自然日留存业务数据» s = .yes ∧
    paragraph_18909.scope .provider .effect .«释放实例及永久删除关联数据缓存备份» s = .no ∧
    paragraph_7374.scope .provider .noDuty .«配置备份功能工具» s = .yes ∧
    paragraph_493.scope .provider .effect .«提示错误自动终止且不自动恢复» s = unpaid := by
  cases unpaid <;> decide +kernel

/-- Names of the triggers matter even if all three event records
    mention the same account. -/
theorem beforeTermination (ended : Truth) :
    let s : Evidence := fun
      | .«欠费» | .«未依约付清» | .«有业务数据» => .yes
      | .«服务期届满» | .«法规明确规定» | .«主管部门要求» | .«双方另约» |
        .«冻结账号» => .no
      | .«因欠费终止服务或技术支持» | .«因未付清终止服务或技术支持» | .«服务提前终止» => ended
      | _ => .unknown
    paragraph_5517.scope .provider .possibility .«合理提示或催告» s = .yes ∧
    paragraph_5566.scope .provider .power .«拒绝或终止服务或技术支持» s = .yes ∧
    paragraph_5566.scope .provider .duty .«必要通知» s = ended ∧
    paragraph_2663.scope .provider .duty .«邮件站内信短信电话等通知» s = .no ∧
    paragraph_6012.scope .provider .duty .«仅在产品约定缓冲期存储业务数据» s = ended ∧
    paragraph_10418.scope .provider .duty .«仅在产品约定缓冲期存储业务数据» s .arrearsOnly = .yes ∧
    paragraph_10418.scope .provider .duty .«仅在产品约定缓冲期存储业务数据» s
      .arrearsTermination = ended := by
  cases ended <;> decide +kernel

/-- Time origin is first non-payment, with 24 hours of continued service.
    Compare product provisions; each row governs a different data object. -/
theorem sevenDays (afterPause : Truth) :
    let s : Evidence := fun
      | .«日志服务» | .«开放搜索» | .«数据总线» | .«云解析PrivateZone» |
        .«后付按量» | .«首欠满二十四小时» | .«实际欠费满七日» | .«首欠满七日» => .yes
      | .«暂停满七日同刻» | .«暂停满七日» => afterPause
      | .«充值足够清欠» | .«成功付费足以清欠» | .«七日内补清全部欠费» |
        .«主动注销完成» => .no
      | _ => .unknown
    paragraph_17080.scope .provider .effect .«暂停冻结操作并存储计费» s = .yes ∧
    paragraph_17180.scope .provider .effect .«终止停供及不可逆清空日志全部数据» s = afterPause ∧
    paragraph_17769.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s = .yes ∧
    paragraph_20441.scope .provider .effect .«终止并清空配置» s = .yes ∧
    paragraph_33286.scope .provider .effect .«暂停并存储数据持续计费» s = .yes ∧
    paragraph_33374.scope .provider .effect .«终止停供及不可逆清空总线全部数据» s = afterPause ∧
    paragraph_863.scope .user .effect .«无法找回个人交易业务历史等资料» s = .no := by
  cases afterPause <;> decide +kernel

/-- Proposed rule for an unpaid OSS object: require positive evidence
    that both candidate clocks have run out. No permission to keep or
    access the data beyond that follows from this decision procedure. -/
def expired (debt paused : Truth) : Evidence := fun
  | .«对象存储OSS» | .«按量付费» | .«有业务数据» => .yes
  | .«首欠满十五日» => debt
  | .«暂停满十五日同刻» => paused
  | .«十五日内付清欠费» | .«暂停起十五日内付清欠费» | .«主动注销完成» => .no
  | _ => .unknown

def proposed (debt paused : Truth) : Truth :=
  let s := expired debt paused
  both (paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
      s .windowOnDebt)
    (paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
      s .windowOnPause)

theorem conservative (debt paused : Truth) :
    let s := expired debt paused
    (proposed debt paused = .yes ↔ debt = .yes ∧ paused = .yes) ∧
    (debt = paused → proposed debt paused = debt) ∧
    proposed .yes .unknown = .unknown ∧ proposed .yes .no = .no ∧
    paragraph_1032.scope .provider .duty .«依法保障日常业务系统中数据不可检索访问» s = .no ∧
    paragraph_104661.scope .provider .effect .«暂停冻结操作并存储计费» s = .unknown ∧
    paragraph_6181.scope .parties .effect .«删除后不可恢复» s = .unknown := by
  cases debt <;> cases paused <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudRetention
