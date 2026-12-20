import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.BasicPrivacy.Effective20240612H74164545.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.US.Privacy.Effective20230403H6a2f7b0d.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoRecords
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1
  (paragraph_3062 paragraph_4194 paragraph_8319)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.BasicPrivacy.Effective20240612H74164545
  (paragraph_1360 paragraph_9715 paragraph_10291 paragraph_10846 paragraph_13097
   paragraph_9785 paragraph_9870 paragraph_1154)
open Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c
  (paragraph_6411 paragraph_9191 paragraph_30825)
open Lean4Terms.Corporations.Alibaba.Cainiao.US.Privacy.Effective20230403H6a2f7b0d
  (paragraph_3395 paragraph_10782 paragraph_1747 paragraph_2501 paragraph_21882
   paragraph_23207 paragraph_24865)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem linkedLogin :
    let s := observe [.«第三方账号登录», .«支付宝直接登录», .«使用服务»] [.«需另行标准注册»]
    let t := observe [.«第三方账号登录», .«使用速卖通等阿里账号», .«使用服务»] []
    paragraph_3062.scope .user .possibility .«仍需标准注册菜鸟号» s = .yes ∧
    paragraph_3062.scope .provider .power .«取得并使用第三方账号相关信息» s = .yes ∧
    paragraph_1360.scope .user .noDuty .«另行按标准流程设置菜鸟账号» s = .yes ∧
    paragraph_1360.scope .provider .effect .«向支付宝收集证件号和电话匹配已有账号用于绑定» s = .yes ∧
    paragraph_6411.scope .user .duty .«申请注册本人账号» t = .yes ∧
    paragraph_9191.scope .provider .permission .«向第三方共享部分用户提供或形成的信息» t = .yes ∧
    paragraph_3395.scope .user .permission .«无须另建菜鸟专号用速卖通等阿里号登录使用» t = .yes ∧
    paragraph_3395.scope .provider .permission .«取账号店铺公司信息及寄收件人含地址交易支付物流资料» t = .yes := by
  decide +kernel

theorem requestRoutes :
    let s := observe [.«不再使用菜鸟服务», .«协议终止», .«申请注销», .«有权主体提出个人信息要求»,
      .«经第十二条直接联系», .«依所列方式提出请求»]
      [.«客户端有自助注销», .«注销完成», .«法律明确要求»]
    paragraph_4194.scope .provider .duty .«进行账号核查及身份核验» s = .yes ∧
    paragraph_8319.scope .provider .noDuty .«向用户或指定方披露账号内信息» s = .yes ∧
    paragraph_9715.scope .user .permission .«依所列第十三条联系申请删除» s = .yes ∧
    paragraph_10291.scope .user .permission .«直接向所列邮箱申请注销» s = .yes ∧
    paragraph_10291.scope .provider .duty .«停供产品服务并依法删除或匿名化» s = .no ∧
    paragraph_10846.needs.contains "第十三条联系方式未定位" = true ∧
    paragraph_10846.scope .provider .duty .«十五工作日内答复» s .printedReference = .unknown ∧
    paragraph_10846.scope .provider .duty .«十五工作日内答复» s .currentParagraph = .yes ∧
    paragraph_13097.scope .provider .duty .«十五工作日内答复» s = .yes := by decide +kernel

theorem backups :
    let s := observe [.«协议终止», .«注销完成», .«决定响应删除», .«接收者独立获得授权»,
      .«备份不能立即清除», .«已无处理必要», .«删除匿名均暂不可行»] [.«法律明确另有要求»]
    paragraph_8319.scope .provider .possibility .«继续保存第八条信息» s = .unknown ∧
    paragraph_10291.scope .provider .duty .«停供产品服务并依法删除或匿名化» s = .yes ∧
    paragraph_9785.scope .provider .effort .«通知接收主体并要求及时删除» s = .no ∧
    paragraph_9870.scope .provider .duty .«安全存储隔离后续处理直至可清除或匿名» s = .yes ∧
    paragraph_30825.scope .provider .power .«保留提交的各类信息» s = .yes ∧
    paragraph_10782.scope .provider .duty .«安全存储隔离进一步处理直至能删除» s = .yes := by
  decide +kernel

theorem geography :
    let s := observe [.«处理适用大陆外法律», .«使用门户或服务», .«加州居民», .«数据依据CCPA处理»,
      .«本自然年已请求»] [.«从大陆使用», .«从另列地区使用»]
    let t := observe [.«使用门户或服务»] [.«加州居民», .«从大陆使用», .«从另列地区使用»]
    paragraph_1154.scope .provider .duty .«按国际政策处理个人信息» s = .yes ∧
    paragraph_1747.scope .parties .effect .«使用地落入国际政策范围» s = .yes ∧
    paragraph_2501.scope .parties .effect .«相应地域附录并入适用» s = .yes ∧
    paragraph_21882.scope .parties .effect .«加州补充披露适用» s = .yes ∧
    paragraph_23207.scope .user .claim .«请求披露收用情况及访问» s = .yes ∧
    paragraph_24865.scope .user .permission .«每自然年一次请求为营销披露特定数据的第三方名单» s = .no ∧
    paragraph_1747.scope .parties .effect .«使用地落入国际政策范围» t = .yes ∧
    paragraph_21882.scope .parties .effect .«加州补充披露适用» t = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.CainiaoRecords
