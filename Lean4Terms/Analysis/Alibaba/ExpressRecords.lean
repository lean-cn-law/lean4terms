import Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressRecords
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3
  (paragraph_30033 paragraph_42863 paragraph_35953 paragraph_9569 paragraph_9988
   paragraph_10260 paragraph_10653)
open Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d
  (paragraph_9324 paragraph_3230 paragraph_3719)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce
  (paragraph_23025 paragraph_47251 paragraph_48202 paragraph_44826 paragraph_68701
   paragraph_68982 paragraph_15314)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8
  (paragraph_50117 paragraph_48983)
open Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f
  (paragraph_14198)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3
  (paragraph_11476 paragraph_48368 paragraph_13394)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem afterExit :
    let s := observe [.«退出平台», .«终止或删除账户», .«注册会员», .«争议需要»,
      .«受数据保护法保护», .«美国居民», .«请求被拒», .«适用法例外»] []
    let backup := observe [.«暂不能删除或匿名化»] [.«持续正当业务需要»]
    paragraph_30033.scope .provider .power .«退出后保留身份信息» s = .yes ∧
    paragraph_9324.scope .provider .power .«保留标的支付物流退换售后记录» s = .yes ∧
    paragraph_42863.scope .provider .duty .«仅依法使用保存» s = .yes ∧
    paragraph_23025.scope .provider .effect .«终止或删除账户后保留部分数据» s = .yes ∧
    paragraph_23025.scope .provider .duty .«删除或匿名化» backup = .no ∧
    paragraph_23025.scope .provider .duty .«安全保存隔离至可删除» backup = .yes ∧
    paragraph_47251.scope .user .claim .«请求删除本人提供或被取得的数据» s = .no ∧
    paragraph_48202.scope .user .permission .«经隐私中心其他问题表单或电邮申诉» s = .yes := by decide +kernel

theorem separateCopies :
    let s := observe [.«美国居民», .«位于美国», .«卖方», .«交易或服务终止», .«法定义务必要»]
      [.«交易必要», .«已公开», .«后非因违反保密而公开»]
    paragraph_44826.scope .provider .effect .«数据存于美国» s = .yes ∧
    paragraph_68701.scope .provider .effect .«存于美国及新加坡» s = .yes ∧
    paragraph_68982.scope .provider .effect .«给部分境外员工安全受限远程访问» s = .unknown ∧
    paragraph_50117.scope .user .duty .«持续独立合规含直销与响应个人权利请求» s = .yes ∧
    paragraph_48983.scope .parties .effect .«其他会员平台及关联方所供资料视为保密» s = .yes ∧
    paragraph_14198.scope .user .duty .«立即删除保密信息» s .anyEnd = .yes ∧
    paragraph_14198.scope .user .duty .«立即删除保密信息» s .continuedNeed = .no := by decide +kernel

theorem review :
    let s := observe [.«法律允许», .«发布展示用户内容», .«发布内容», .«受数据保护法保护»,
      .«美国居民», .«买方», .«仅自动处理决定»] [.«直接间接有利平台运营服务推广或用户业务»]
    paragraph_11476.scope .provider .permission .«移除部分含水印标记» s = .no ∧
    paragraph_35953.scope .provider .permission .«永久全球免版税不可撤销非独占多层再许可» s = .yes ∧
    paragraph_48368.scope .provider .effect .«享有衍生作品全部权益» s = .unknown ∧
    paragraph_13394.scope .provider .duty .«仅依法使用保存» s = .yes ∧
    paragraph_15314.scope .user .claim .«要求人工复核» s = .yes ∧
    paragraph_44826.scope .otherUser .effect .«卖方为购买及往来资料独立控制者» s = .yes := by decide +kernel

theorem separateLogin :
    let s := observe [.«完成注册», .«注册时大陆IP», .«获支付宝用户名»]
      [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站», .«使用服务欺诈»]
    paragraph_9569.scope .provider .effect .«加发支付宝用户名» s = .yes ∧
    paragraph_9988.scope .user .possibility .«用支付宝用户名登录所列阿里网站» s = .yes ∧
    paragraph_3230.scope .user .permission .«用支付宝用户名登录所列阿里网站» s = .yes ∧
    paragraph_10260.scope .provider .permission .«为快捷访问向所列阿里站提供全部会员号关联信息» s = .yes ∧
    paragraph_10653.scope .provider .disclaimer .«暂停或终止相关损失» s = .unknown ∧
    paragraph_3719.scope .provider .power .«不预告暂停限制拒绝支付宝用户名及跨站服务» s = .no := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.ExpressRecords
