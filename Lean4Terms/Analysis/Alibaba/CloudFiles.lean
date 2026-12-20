import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudFiles
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_3612 paragraph_3678 paragraph_6012 paragraph_6183 paragraph_4919)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
  (paragraph_964 paragraph_1032 paragraph_863 paragraph_1096)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_12058 paragraph_11146 paragraph_11183 paragraph_11259 paragraph_11470
   paragraph_10048 paragraph_10299 paragraph_10389 paragraph_15388 paragraph_14375
   paragraph_14068)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Each object is considered separately. For this comparison, a statutory
    requirement counts as a separate provision under the privacy policy.
    The regulator flag records an additional industry rule. -/
theorem retention (required regulator : Truth) :
    let s : Evidence := fun
      | .«主动注销完成» | .«账号已注销» => .yes
      | .«法律法规另有要求» | .«法律法规另规» => required
      | .«行业监管规则另规» => regulator
      | _ => .unknown
    paragraph_3612.scope .provider .ban .«继续收存使用信息数据» s = invert required ∧
    paragraph_964.scope .provider .ban .«继续收存使用信息数据» s = invert required ∧
    paragraph_12058.scope .provider .duty .«停供并删除或匿名化个人信息» s =
      both (invert required) (invert regulator) ∧
    paragraph_3678.scope .provider .duty .«依法保障日常业务系统中数据不可检索访问» s = .yes ∧
    paragraph_1032.scope .provider .duty .«依法保障日常业务系统中数据不可检索访问» s = .yes := by
  cases required <;> cases regulator <;> decide +kernel

theorem backup :
    let s := observe [.«主动注销完成», .«本人或平台协助删除后», .«备份尚在», .«适用法和技术限制»]
      [.«可以清除备份», .«可实现匿名化», .«法律法规另规», .«行业监管规则另规»]
    paragraph_11146.scope .user .permission .«经第五章第一条路径查询后复制个资» s = .yes ∧
    paragraph_11183.scope .user .permission .«服务中心客服或热线联系查询后复制平台内个资» s = .yes ∧
    paragraph_11259.scope .user .permission .«申请注销账户以删除全部信息» s = .yes ∧
    paragraph_12058.scope .provider .duty .«停供并删除或匿名化个人信息» s = .yes ∧
    paragraph_11470.scope .provider .possibility .«不能立即从备份系统删除» s = .yes ∧
    paragraph_11470.scope .provider .duty .«安全存储并限制进一步处理» s = .yes ∧
    paragraph_863.scope .user .effect .«无法找回个人交易业务历史等资料» s = .yes ∧
    paragraph_1096.scope .provider .noDuty .«展示披露相关信息或恢复找回数据或其他服务» s = .yes := by
  decide +kernel

/-- The two exceptions are to different obligations. An absence of the
    prohibition is not a positive right to publish the data. -/
theorem business (required : Truth) :
    let s : Evidence := fun
      | .«经云服务生成加工存储上传下载分发等处理» | .«处理业务数据» |
        .«存储业务数据» | .«提供所请求服务所必需» => .yes
      | .«执行明确法规要求» => required
      | .«协商一致» | .«用户公开分享的信息» => .no
      | _ => .unknown
    paragraph_6012.scope .provider .ban .«向第三方披露用户信息» s = .no ∧
    paragraph_6183.scope .provider .effect .«保密披露例外» s = .yes ∧
    paragraph_10048.scope .user .effect .«用户完全控制业务数据» s = .yes ∧
    paragraph_10048.scope .provider .ban .«未授权使用披露业务数据» s = invert required ∧
    paragraph_10048.scope .provider .permission .«未授权使用披露业务数据» s = .unknown ∧
    paragraph_10299.scope .provider .duty .«按协商一致在选定数据中心存放业务数据» s = .yes ∧
    paragraph_10389.scope .anyone .effect .«无论是否用云均可查看访问» s = .no := by
  cases required <;> decide +kernel

theorem offshore (individual : Truth) :
    let s : Evidence := fun
      | .«购买境外产品或服务» | .«提供服务所必需» | .«收到相关请求» |
        .«依用户指示业务数据出境» | .«完全控制业务数据» |
        .«单独同意要求适用» => .yes
      | .«跨境传输用户信息» => individual
      | _ => .unknown
    paragraph_4919.scope .provider .possibility .«安排境外顾问对接需求» s = .yes ∧
    paragraph_4919.scope .provider .duty .«十五日内回复相关请求» s = .yes ∧
    paragraph_15388.scope .provider .duty .«十五天内回复» s = .yes ∧
    paragraph_14375.scope .user .duty .«承担相应合规义务» s = .yes ∧
    paragraph_14375.scope .provider .duty .«充分保护业务数据安全» s = .yes ∧
    paragraph_14068.scope .provider .duty .«取得单独同意» s = individual := by
  cases individual <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudFiles
