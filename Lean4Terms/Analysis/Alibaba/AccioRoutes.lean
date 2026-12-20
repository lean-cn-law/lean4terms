import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioRoutes
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce
  (paragraph_82 paragraph_595 paragraph_5577 paragraph_5812)
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61
  (paragraph_86 paragraph_683 paragraph_869 paragraph_4620 paragraph_4139
   paragraph_5757 paragraph_5862 paragraph_5948 paragraph_4344)
open Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3
  (paragraph_13096 paragraph_10293)
open Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b
  (paragraph_61253 paragraph_66253 paragraph_60871 paragraph_61178 paragraph_63795
   paragraph_64137)
open Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126
  (paragraph_8341)
open Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc
  (paragraph_16423 paragraph_17800 paragraph_17283 paragraph_17381)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem providers :
    let s := observe [.«注册地大陆以外»] [.«本政策明示收用活动»]
    paragraph_82.scope .parties .effect .«使用Hub服务与杭州地网订立协议» s = .yes ∧
    paragraph_595.scope .parties .effect .«另发Hub隐私政策构成本协议一部分» s = .yes ∧
    paragraph_86.scope .parties .effect .«引言指杭州地网制定本政策» s = .yes ∧
    paragraph_683.scope .parties .effect .«第一部分指杭州阿里巴巴海外数字商业提供大陆技术服务» s = .yes ∧
    paragraph_869.scope .parties .effect .«本政策不适用» s = .yes ∧
    paragraph_4620.scope .parties .effect .«服务仅面向中国大陆且原则大陆服务器存储» s = .yes ∧
    paragraph_13096.scope .parties .effect .«提供者为杭州地网与杭州阿里巴巴海外信息技术» s = .yes := by
  decide +kernel

theorem clock (listed : Truth) :
    let s : Evidence := fun
      | .«经第八部分渠道联系» => listed
      | .«经第四部分举例渠道申请» | .«属政策或权利相关» | .«收到反馈» |
        .«个人信息权利申请» | .«技术负担过重» => .yes
      | _ => .unknown
    paragraph_4139.scope .user .permission .«经报告邮箱或在线客服提出申请» s = .yes ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s .articleEightOnly = listed ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s .crossReferencedContacts = .yes ∧
    paragraph_5862.scope .user .permission .«经客户邮箱联系保护部门» s = .yes ∧
    paragraph_5948.scope .provider .possibility .«不予回复» s = .no ∧
    paragraph_4344.scope .provider .power .«拒绝请求» s = .yes ∧
    paragraph_10293.scope .provider .duty .«十五天内完成身份核验和处理响应» s = .unknown ∧
    paragraph_5577.scope .provider .duty .«合理期限内处理» s = .yes := by
  cases listed <;> decide +kernel

/-- A written dispute notice sent to the email address in section
    15.1.1. Whether it was received there is an independent input. -/
def forum (r : Reading) (mail physical days : Truth) : Truth :=
  let incoming : Evidence := fun
    | .«依指定实体方式收到» => physical
    | .«依所列电邮收到书面通知» => mail
    | _ => .unknown
  let valid := paragraph_61253.scope .parties .effect .«对平台通知生效» incoming r
  let s : Evidence := fun
    | .«第十六条定义争议» => .yes
    | .«依十五条送达书面争议通知后三十天未解» => both valid days
    | _ => .unknown
  paragraph_66253.scope .parties .duty .«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁» s

theorem mailOnly (mail days : Truth) :
    forum .listedMethods mail .no days = .no ∧
    forum .listedAddresses mail .no days = both mail days ∧
    forum .listedAddresses .yes .no .yes = .yes ∧
    forum .listedMethods .unknown .yes .yes = .yes ∧
    (let s := observe [.«向平台法律通知», .«本协议相关争议»] [.«依指定方式平台收到», .«协商不成»]
     paragraph_60871.scope .user .duty .«书面面交快递或挂号寄指定法务地址» s .listedMethods = .yes ∧
     paragraph_61178.scope .parties .effect .«法律通知段列客户邮箱» s = .yes ∧
     paragraph_8341.scope .parties .effect .«管辖争议依使用条款» s = .yes ∧
     paragraph_16423.scope .parties .effect .«对平台通知生效» s = .no ∧
     paragraph_5812.scope .parties .permission .«向平台所在地有管辖权法院起诉» s = .no ∧
     paragraph_17800.scope .parties .duty .«交杭州地网住所地法院» s = .no) := by
  cases mail <;> cases days <;> decide +kernel

theorem procedures :
    let s := observe [.«通知含电子联系方式», .«已审通知», .«已提通知», .«获告决定后六个月内»,
      .«已投诉», .«频繁明显无据投诉或通知»] [.«事先警告»]
    paragraph_63795.scope .provider .duty .«确认收件» s = .yes ∧
    paragraph_64137.scope .provider .duty .«告知投诉决定和庭外等救济» s = .yes ∧
    paragraph_64137.scope .provider .power .«暂停受理通知投诉» s = .no ∧
    paragraph_61253.scope .parties .effect .«对平台通知生效» s .listedAddresses = .unknown ∧
    paragraph_17283.scope .provider .duty .«告知决定和可能救济» s = .yes ∧
    paragraph_17381.scope .user .permission .«经指定邮箱投诉» s = .yes ∧
    paragraph_5757.scope .provider .duty .«十五天内回复» s .crossReferencedContacts = .unknown := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioRoutes
