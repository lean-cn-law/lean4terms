import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaFees.Observed20261220Hc2799598

open Lean4Terms.Agreements

-- 阅读 · 用户应使用前阅读理解并关注粗体下划线
def paragraph_19 : Clause :=
  clause 19 "@19" "af3c4701275c2727" [
    express .user .duty .provider [.«使用前阅读理解并关注粗体下划线»],
    express .user .permission .provider [.«客服咨询»] { required := [.«有疑问»] }]

-- 定义 · 排除有特别说明时，双方对应的效果为适用本说明定义
def paragraph_201 : Clause :=
  clause 201 "@201" "c67445def304ae78" [
    express .parties .effect .provider [.«适用本说明定义»] { excluded := [.«有特别说明»] }]

-- 原价 · 平台对应的效果为选座优惠前全部价款为原价
def paragraph_223 : Clause :=
  clause 223 "1" "596e1181fee418e3" [
    express .provider .effect .user [.«选座优惠前全部价款为原价»],
    express .provider .possibility .user [.«原价含票价及影院平台代收费用»]]

-- 服务费 · 平台对应的效果为服务费含平台及代收合作方影院系统维护费
def paragraph_344 : Clause :=
  clause 344 "2" "0c0736b08d552ff6" [
    express .provider .effect .user [.«服务费含平台及代收合作方影院系统维护费»]] (needs := ["服务费部分"])

-- 实付 · 平台对应的效果为原价优惠后在线应付为实付
def paragraph_450 : Clause :=
  clause 450 "3" "dbf091950d67e215" [
    express .provider .effect .user [.«原价优惠后在线应付为实付»]]

-- 收费 · 在线选座购票时，平台对应的效果为收取及代收服务费用
def paragraph_515 : Clause :=
  clause 515 "1@515" "ad1d374c90b21e18" [
    express .provider .effect .user [.«收取及代收服务费用»] { required := [.«在线选座购票»] }]

-- 构成 · 在线选座购票时，平台可能收取代收维护费包括列举项目
def paragraph_677 : Clause :=
  clause 677 "2@677" "15d3bf47ab5256c8" [
    express .provider .possibility .user [.«收取代收维护费包括列举项目»] { required := [.«在线选座购票»] }]

-- 便捷 · 在线选座购票时，平台可能提前选座购票服务费
def paragraph_745 : Clause :=
  clause 745 "2(1)" "128246e4f47ae61d" [
    express .provider .possibility .user [.«提前选座购票服务费»]
      { required := [.«在线选座购票»] }] (sources := [677])

-- 对接 · 在线选座购票时，平台可能系统对接维护费
def paragraph_793 : Clause :=
  clause 793 "2(2)" "e9c7a593ea162f94" [
    express .provider .possibility .user [.«系统对接维护费»]
      { required := [.«在线选座购票»] }] (sources := [677])

-- 取票 · 在线选座购票时，平台可能自助机管理维护费
def paragraph_818 : Clause :=
  clause 818 "2(3)" "4dcba2b8820df04b" [
    express .provider .possibility .user [.«自助机管理维护费»]
      { required := [.«在线选座购票»] }] (sources := [677])

-- 运营 · 在线选座购票时，平台可能网站软件运营维护费
def paragraph_839 : Clause :=
  clause 839 "2(4)" "65e1e95d0d956ae8" [
    express .provider .possibility .user [.«网站软件运营维护费»]
      { required := [.«在线选座购票»] }] (sources := [677])

-- 支付 · 在线选座购票且第三方支付时，平台可能合作方支付手续费
def paragraph_864 : Clause :=
  clause 864 "2(5)" "e09ce0d29c19ef82" [
    express .provider .possibility .user [.«合作方支付手续费»]
      { required := [.«在线选座购票», .«第三方支付»] }] (sources := [677])

-- 影院 · 在线选座购票时，平台可能影院观影服务费
def paragraph_906 : Clause :=
  clause 906 "2(6)" "c88c739b937da2a2" [
    express .provider .possibility .user [.«影院观影服务费»]
      { required := [.«在线选座购票»] }] (sources := [677])

-- 其他 · 在线选座购票时，平台可能其他必要相关服务费
def paragraph_934 : Clause :=
  clause 934 "2(7)" "738f519fcfe6d8d8" [
    express .provider .possibility .user [.«其他必要相关服务费»]
      { required := [.«在线选座购票»] }] (sources := [677])

-- 选择 · 平台对应的效果为所选影院场次等决定费用范围
def paragraph_950 : Clause :=
  clause 950 "3@950" "86aa5b06e82c3ac1" [
    express .provider .effect .user [.«所选影院场次等决定费用范围»],
    express .provider .possibility .user [.«含部分或全部列举费用»] { required := [.«在线选座购票»] }]

-- 展示 · 在线选座购票时，平台应结算页打包展示服务费总额
def paragraph_1094 : Clause :=
  clause 1094 "1@1094" "e5ef66711a19893e" [
    express .provider .duty .user [.«结算页打包展示服务费总额»] { required := [.«在线选座购票»] }]

-- 线上 · 在线选座购票时，用户可确认或购买成功界面了解服务费
def paragraph_1198 : Clause :=
  clause 1198 "1(1)" "2e951b625e67273b" [
    express .user .permission .provider [.«确认或购买成功界面了解服务费»]
      { required := [.«在线选座购票»] }] (sources := [1094])

-- 自助机 · 自助机取票时，用户可查看正式影票服务费
def paragraph_1234 : Clause :=
  clause 1234 "1(2)" "9cc8e34a0350fb60" [
    express .user .permission .provider [.«查看正式影票服务费»] { required := [.«自助机取票»] },
    express .provider .possibility .user [.«票面不显示或差异展示»] { required := [.«设备系统影院设置差异»] },
    express .provider .priority .user [.«服务费展示»]
      (takesPriority := ["在线订单页服务费", "影院系统设置方规定"])] (sources := [1094])
    (needs := ["在线订单页服务费", "影院系统设置方规定"])

-- 减免 · 合作约定或营销需要或优惠回馈时，平台可能减免服务费或代担部分全部票务成本
def paragraph_1358 : Clause :=
  clause 1358 "2@1358" "26055b69decafaaf" [
    express .provider .possibility .user [.«减免服务费或代担部分全部票务成本»]
      { alternatives := [.«合作约定», .«营销需要», .«优惠回馈»] },
    express .user .possibility .provider [.«低费或免费兑换资格»] { required := [.«有相应优惠»] },
    express .provider .priority .user [.«优惠»]
      (takesPriority := ["活动说明", "平台页面"])]
    (needs := ["活动说明", "平台页面"])

-- 总价 · 平台对应的效果为总价通常含影院价和自收代收费用
def paragraph_1481 : Clause :=
  clause 1481 "3@1481" "6f3e786d5a206a30" [
    express .provider .effect .user [.«总价通常含影院价和自收代收费用»],
    express .provider .possibility .user [.«纸质影票与线上明细不同»] { required := [.«影院系统差异»] },
    express .provider .priority .user [.«总价明细»]
      (takesPriority := ["线上总价与实付", "影院与系统展示标准"])]
    (needs := ["线上总价与实付", "影院与系统展示标准"])

-- 关系 · 双方对应的效果为补充与正文同效
def paragraph_1672 : Clause :=
  clause 1672 "四" "f7b40da84b586a30" [
    express .parties .effect .provider [.«补充与正文同效»],
    express .provider .priority .user [.«收费说明»]
      { alternatives := [.«说明与主协议冲突», .«主协议未说明»] }
      (takesPriority := ["本说明"]),
    express .provider .priority .user [.«收费说明»]
      { required := [.«本说明没有约定»] }
      (takesPriority := ["淘票票用户服务协议@ATPP"])]
    (needs := ["本说明", "淘票票用户服务协议@ATPP"])

def agreement : Agreement where
  version := "alibaba-taopiaopiao-cinemafees-cn-c279959806bc9d07"
  operator := "淘票票电影在线购票服务提供者，适用淘票票用户服务协议"
  clauses := [
    paragraph_19, paragraph_201, paragraph_223, paragraph_344,
    paragraph_450, paragraph_515, paragraph_677, paragraph_745,
    paragraph_793, paragraph_818, paragraph_839, paragraph_864,
    paragraph_906, paragraph_934, paragraph_950, paragraph_1094,
    paragraph_1198, paragraph_1234, paragraph_1358, paragraph_1481,
    paragraph_1672]

end Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaFees.Observed20261220Hc2799598
