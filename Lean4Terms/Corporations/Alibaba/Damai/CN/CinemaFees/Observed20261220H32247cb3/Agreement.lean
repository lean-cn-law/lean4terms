import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaFees.Observed20261220H32247cb3

open Lean4Terms.Agreements

-- 阅读 · 用户应使用前阅读理解并关注粗体下划线
def paragraph_41 : Clause :=
  clause 41 "@41" "a8e078d93babd958" [
    express .user .duty .provider [.«使用前阅读理解并关注粗体下划线»],
    express .user .permission .provider [.«客服咨询»] { required := [.«有疑问»] }]

-- 定义 · 排除有特别说明时，双方对应的效果为适用本说明定义
def paragraph_223 : Clause :=
  clause 223 "@223" "c67445def304ae78" [
    express .parties .effect .provider [.«适用本说明定义»] { excluded := [.«有特别说明»] }]

-- 原价 · 平台对应的效果为选座优惠前全部价款为原价
def paragraph_245 : Clause :=
  clause 245 "1" "9bcaba76e11b24a1" [
    express .provider .effect .user [.«选座优惠前全部价款为原价»],
    express .provider .possibility .user [.«原价含票价及影院平台代收费用»]]

-- 服务费 · 平台对应的效果为服务费含平台及代收合作方影院系统维护费
def paragraph_362 : Clause :=
  clause 362 "2" "2db16132500273dc" [
    express .provider .effect .user [.«服务费含平台及代收合作方影院系统维护费»]] (needs := ["服务费部分"])

-- 实付 · 平台对应的效果为原价优惠后在线应付为实付
def paragraph_465 : Clause :=
  clause 465 "3" "6bc5d3468ff84e89" [
    express .provider .effect .user [.«原价优惠后在线应付为实付»]]

-- 收费 · 在线选座购票时，平台对应的效果为收取及代收服务费用
def paragraph_528 : Clause :=
  clause 528 "1@528" "d11c7d6c2fd7d409" [
    express .provider .effect .user [.«收取及代收服务费用»] { required := [.«在线选座购票»] }]

-- 构成 · 在线选座购票时，平台可能收取代收维护费包括列举项目
def paragraph_686 : Clause :=
  clause 686 "2@686" "44a7c6650f13a0c9" [
    express .provider .possibility .user [.«收取代收维护费包括列举项目»] { required := [.«在线选座购票»] }]

-- 便捷 · 在线选座购票时，平台可能提前选座购票服务费
def paragraph_751 : Clause :=
  clause 751 "2(1)" "a23205915770be9c" [
    express .provider .possibility .user [.«提前选座购票服务费»]
      { required := [.«在线选座购票»] }] (sources := [686])

-- 对接 · 在线选座购票时，平台可能系统对接维护费
def paragraph_798 : Clause :=
  clause 798 "2(2)" "ff24fecd8b67ed89" [
    express .provider .possibility .user [.«系统对接维护费»]
      { required := [.«在线选座购票»] }] (sources := [686])

-- 取票 · 在线选座购票时，平台可能自助机管理维护费
def paragraph_822 : Clause :=
  clause 822 "2(3)" "88d840665209ed70" [
    express .provider .possibility .user [.«自助机管理维护费»]
      { required := [.«在线选座购票»] }] (sources := [686])

-- 运营 · 在线选座购票时，平台可能网站软件运营维护费
def paragraph_842 : Clause :=
  clause 842 "2(4)" "cb9184c787513e50" [
    express .provider .possibility .user [.«网站软件运营维护费»]
      { required := [.«在线选座购票»] }] (sources := [686])

-- 支付 · 在线选座购票且第三方支付时，平台可能合作方支付手续费
def paragraph_865 : Clause :=
  clause 865 "2(5)" "4540771694fcfc75" [
    express .provider .possibility .user [.«合作方支付手续费»]
      { required := [.«在线选座购票», .«第三方支付»] }] (sources := [686])

-- 影院 · 在线选座购票时，平台可能影院观影服务费
def paragraph_906 : Clause :=
  clause 906 "2(6)" "290b91dd9b2a1482" [
    express .provider .possibility .user [.«影院观影服务费»]
      { required := [.«在线选座购票»] }] (sources := [686])

-- 其他 · 在线选座购票时，平台可能其他必要相关服务费
def paragraph_933 : Clause :=
  clause 933 "2(7)" "ac561273ea9092ce" [
    express .provider .possibility .user [.«其他必要相关服务费»]
      { required := [.«在线选座购票»] }] (sources := [686])

-- 选择 · 平台对应的效果为所选影院场次等决定费用范围
def paragraph_948 : Clause :=
  clause 948 "3@948" "3cff6dde76ff4537" [
    express .provider .effect .user [.«所选影院场次等决定费用范围»],
    express .provider .possibility .user [.«含部分或全部列举费用»] { required := [.«在线选座购票»] }]

-- 展示 · 在线选座购票时，平台应结算页打包展示服务费总额
def paragraph_1089 : Clause :=
  clause 1089 "1@1089" "830aa535ea2e583c" [
    express .provider .duty .user [.«结算页打包展示服务费总额»] { required := [.«在线选座购票»] }]

-- 线上 · 在线选座购票时，用户可确认或购买成功界面了解服务费
def paragraph_1192 : Clause :=
  clause 1192 "1(1)" "5f6f0cecbd90797d" [
    express .user .permission .provider [.«确认或购买成功界面了解服务费»]
      { required := [.«在线选座购票»] }] (sources := [1089])

-- 自助机 · 自助机取票时，用户可查看正式影票服务费
def paragraph_1227 : Clause :=
  clause 1227 "1(2)" "831cddce89b2406d" [
    express .user .permission .provider [.«查看正式影票服务费»] { required := [.«自助机取票»] },
    express .provider .possibility .user [.«票面不显示或差异展示»] { required := [.«设备系统影院设置差异»] },
    express .provider .priority .user [.«服务费展示»]
      (takesPriority := ["在线订单页服务费", "影院系统设置方规定"])] (sources := [1089])
    (needs := ["在线订单页服务费", "影院系统设置方规定"])

-- 减免 · 合作约定或营销需要或优惠回馈时，平台可能减免服务费或代担部分全部票务成本
def paragraph_1350 : Clause :=
  clause 1350 "2@1350" "e37ee53430e1d404" [
    express .provider .possibility .user [.«减免服务费或代担部分全部票务成本»]
      { alternatives := [.«合作约定», .«营销需要», .«优惠回馈»] },
    express .user .possibility .provider [.«低费或免费兑换资格»] { required := [.«有相应优惠»] },
    express .provider .priority .user [.«优惠»]
      (takesPriority := ["活动说明", "平台页面"])]
    (needs := ["活动说明", "平台页面"])

-- 总价 · 平台对应的效果为总价通常含影院价和自收代收费用
def paragraph_1470 : Clause :=
  clause 1470 "3@1470" "3adedd663ee292ec" [
    express .provider .effect .user [.«总价通常含影院价和自收代收费用»],
    express .provider .possibility .user [.«纸质影票与线上明细不同»] { required := [.«影院系统差异»] },
    express .provider .priority .user [.«总价明细»]
      (takesPriority := ["线上总价与实付", "影院与系统展示标准"])]
    (needs := ["线上总价与实付", "影院与系统展示标准"])

-- 关系 · 双方对应的效果为补充与正文同效
def paragraph_1657 : Clause :=
  clause 1657 "四" "7ed6e52cef2fe3e7" [
    express .parties .effect .provider [.«补充与正文同效»],
    express .provider .priority .user [.«收费说明»]
      { alternatives := [.«说明与主协议冲突», .«主协议未说明»] }
      (takesPriority := ["本说明"]),
    express .provider .priority .user [.«收费说明»]
      { required := [.«本说明没有约定»] }
      (takesPriority := ["大麦用户服务协议@ADM"])]
    (needs := ["本说明", "大麦用户服务协议@ADM"])

def agreement : Agreement where
  version := "alibaba-damai-cinemafees-cn-32247cb3b64dc6e1"
  operator := "大麦电影在线购票服务提供者，适用大麦用户服务协议"
  clauses := [
    paragraph_41, paragraph_223, paragraph_245, paragraph_362,
    paragraph_465, paragraph_528, paragraph_686, paragraph_751,
    paragraph_798, paragraph_822, paragraph_842, paragraph_865,
    paragraph_906, paragraph_933, paragraph_948, paragraph_1089,
    paragraph_1192, paragraph_1227, paragraph_1350, paragraph_1470,
    paragraph_1657]

end Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaFees.Observed20261220H32247cb3
