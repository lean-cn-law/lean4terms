import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e

open Lean4Terms.Agreements

-- 服务 · 平台对应的效果为提供线上现场演出赛事展览及衍生品券卡等订购
def paragraph_53 : Clause :=
  clause 53 "@53" "0eaa596da665047a" [
    express .provider .effect .user [.«提供线上现场演出赛事展览及衍生品券卡等订购»]]

-- 确认 · 用户应阅读订票条款注意下划线
def paragraph_194 : Clause :=
  clause 194 "@194" "f8307a8e555c3415" [
    express .user .duty .provider [.«阅读订票条款注意下划线»],
    express .parties .effect .provider [.«确认接受更新同主协议»]] (needs := ["大麦用户服务协议@ADM"])

-- 咨询 · 有疑问时，用户可电话或在线咨询
def paragraph_310 : Clause :=
  clause 310 "@310" "240943800f7fbf77" [
    express .user .permission .provider [.«电话或在线咨询»] { required := [.«有疑问»] }]

-- 基本信息 · 平台应提供项目基本信息
def paragraph_409 : Clause :=
  clause 409 "1" "47792c98bde50599" [
    express .provider .duty .user [.«提供项目基本信息»],
    express .provider .possibility .user [.«列明名称时间地点注意事项退票等»]]

-- 提交 · 提交订单前时，用户应阅读了解认同项目页所有信息
def paragraph_503 : Clause :=
  clause 503 "2" "15a31436f5528ef7" [
    express .user .duty .provider [.«阅读了解认同项目页所有信息»] { required := [.«提交订单前»] }]

-- 成立 · 成功提交订单时，双方对应的效果为订单成立
def paragraph_549 : Clause :=
  clause 549 "3" "7a5c7a307e24ca06" [
    express .parties .effect .provider [.«订单成立»] { required := [.«成功提交订单»] },
    express .parties .effect .provider [.«订单生效»] { required := [.«成功提交订单», .«完成付款»] },
    express .user .advice .provider [.«再确认不合意放弃支付»]
      { required := [.«成功提交订单»],
        excluded := [.«完成付款»] },
    express .provider .effect .user [.«订单自动取消»]
      { required := [.«成功提交订单», .«规定期限已过»],
        excluded := [.«按时付清»] },
    express .parties .disclaimer .provider [.«超时自动取消责任»]
      { required := [.«成功提交订单», .«规定期限已过»],
        excluded := [.«按时付清»] }]
    (needs := ["页面期限一般十五分钟"])

-- 异常订单 · 异常订购，订单成立或订单已生效时，平台有权取消订单
def paragraph_701 : Clause :=
  clause 701 "4" "90b5081e7212d7eb" [
    express .provider .power .user [.«取消订单»]
      { required := [.«异常订购»],
        alternatives := [.«订单成立», .«订单已生效»] }]

-- 超限 · 同一ID超限购张数时，用户对应的效果为构成异常订购
def paragraph_765 : Clause :=
  clause 765 "4(1)" "95d0be07a83d6d6d" [
    express .user .effect .provider [.«构成异常订购»] { required := [.«同一ID超限购张数»] }] (sources := [701])

-- 非真消费 · 合理判断非真实消费者时，用户对应的效果为构成异常订购
def paragraph_786 : Clause :=
  clause 786 "4(2)" "5e0ee369946cbf41" [
    express .user .effect .provider [.«构成异常订购»] { required := [.«合理判断非真实消费者»] },
    express .user .possibility .provider [.«纳入非真实消费判断»]
      { required := [.«批量相同或虚构信息超限购»] }] (sources := [701])

-- 非票 · 非票商品服务时，双方对应的效果为适用第一和第七条
def paragraph_873 : Clause :=
  clause 873 "5" "472d920413a9ec59" [
    express .parties .effect .provider [.«适用第一和第七条»] { required := [.«非票商品服务»] },
    express .provider .priority .user [.«非票内容信息规则»]
      { required := [.«非票商品服务»] }
      (takesPriority := ["销售页面"])]
    (needs := ["销售页面"])

-- 票种 · 平台适用顺序为纸票或电子票
def paragraph_961 : Clause :=
  clause 961 "1@961" "a0483aacedf625c8" [
    express .provider .priority .user [.«纸票或电子票»] (takesPriority := ["项目展示页"])] (needs := ["项目展示页"])

-- 纸票 · 纸票时，用户可选择快递或自取
def paragraph_1017 : Clause :=
  clause 1017 "1.1" "d02c88ee765f0a9e" [
    express .user .permission .provider [.«选择快递或自取»] { required := [.«纸票»] },
    express .user .effect .provider [.«委托平台安排快递»] { required := [.«纸票», .«选择快递»] },
    express .user .duty .provider [.«签收前核对»] { required := [.«纸票», .«选择快递»] },
    express .user .duty .provider [.«拒收并立即联系核实»] { required := [.«纸票», .«选择快递», .«不符订单»] },
    express .user .duty .provider [.«现场核对不符当场提出»] { required := [.«纸票», .«自取»] },
    express .user .effect .provider [.«视为认可与订单一致»]
      { required := [.«纸票»],
        alternatives := [.«自取未当场异议», .«快递已签收»] }]

-- 电子 · 电子票时，用户应备好凭证及可用软硬件
def paragraph_1229 : Clause :=
  clause 1229 "1.2" "54b632ec3f14abe9" [
    express .user .duty .provider [.«备好凭证及可用软硬件»] { required := [.«电子票»] },
    express .user .effect .provider [.«二维码入场»] { required := [.«普通电子票未登记身份证»] },
    express .user .effect .provider [.«身份证入场»] { required := [.«身份证电子票»] },
    express .user .duty .provider [.«期限内换纸票»] { required := [.«电子票需兑换»] },
    express .provider .duty .user [.«告知期限地点方法»] { required := [.«电子票需兑换»] },
    express .user .permission .provider [.«询问客服»] { required := [.«电子票需兑换»] }]

-- 线上 · 线上项目时，第三方对应的效果为提供播出
def paragraph_1443 : Clause :=
  clause 1443 "1.2@1443" "cb3ebcd31ec4d900" [
    express .external .effect .provider [.«提供播出»] { required := [.«线上项目»] },
    express .provider .priority .user [.«凭证转赠退票»]
      { required := [.«线上项目»] }
      (takesPriority := ["项目展示页"])]
    (needs := ["项目展示页"])

-- 保管 · 排除明示实名制时，平台对应的效果为通常不记名
def paragraph_1507 : Clause :=
  clause 1507 "2@1507" "05e2dc79a652b24f" [
    express .provider .effect .user [.«通常不记名»] { excluded := [.«明示实名制»] },
    express .provider .effect .user [.«无法补票»] { alternatives := [.«已签收», .«自取完成»] },
    express .user .effect .provider [.«无法入场»] { excluded := [.«持有门票»] },
    express .user .duty .provider [.«妥善保管门票»]]

-- 发票 · 票品时，第三方应主办方提供发票
def paragraph_1583 : Clause :=
  clause 1583 "3@1583" "6e11ca6ddd8bf92b" [
    express .external .duty .user [.«主办方提供发票»] { required := [.«票品»] }] (needs := ["展示页基本信息"])

-- 变动 · 不可预见因素时，平台可能项目取消或延期
def paragraph_1645 : Clause :=
  clause 1645 "@1645" "8816275e98d26328" [
    express .provider .possibility .user [.«项目取消或延期»] { required := [.«不可预见因素»] }]

-- 不可抗力 · 不可抗力取消项目时，平台有权取消订单
def paragraph_1682 : Clause :=
  clause 1682 "1@1682" "a6790a39846ee522" [
    express .provider .power .user [.«取消订单»] { required := [.«不可抗力取消项目»] },
    express .provider .duty .user [.«退实付票款不含快递»]
      { required := [.«不可抗力取消项目», .«收到主办方退票款», .«取消订单»] }] (sources := [1645])
    (needs := ["主办方方案"])

-- 延期续用 · 不可抗力延期且主办方确认延期时，用户可延期后继续使用
def paragraph_1771 : Clause :=
  clause 1771 "1(1)" "d6b17df2867c03ad" [
    express .user .permission .provider [.«延期后继续使用»]
      { required := [.«不可抗力延期», .«主办方确认延期»] }] (sources := [1682])

-- 延期退票 · 不可抗力延期且主办方确认延期时，用户可按第三条退票
def paragraph_1790 : Clause :=
  clause 1790 "1(2)" "084f16efcd79cdaa" [
    express .user .permission .provider [.«按第三条退票»] { required := [.«不可抗力延期», .«主办方确认延期»] },
    express .user .effect .provider [.«视为同意自动换延期票»]
      { required := [.«不可抗力延期», .«主办方确认延期», .«通知期限届满»],
        excluded := [.«限期内办理退票»] }] (sources := [1682])

-- 主办方 · 主办方原因取消项目时，平台有权取消订单
def paragraph_1841 : Clause :=
  clause 1841 "2@1841" "84f54b2d9717755c" [
    express .provider .power .user [.«取消订单»] { required := [.«主办方原因取消项目»] },
    express .provider .duty .user [.«全退含快递»]
      { required := [.«主办方原因取消项目», .«收到主办方退票款», .«收到主办方退快递费», .«取消订单»] }] (sources := [1645])
    (needs := ["主办方方案"])

-- 延期续用 · 主办方原因延期且主办方确认延期时，用户可延期后继续使用
def paragraph_1940 : Clause :=
  clause 1940 "2(1)" "d6b17df2867c03ad" [
    express .user .permission .provider [.«延期后继续使用»]
      { required := [.«主办方原因延期», .«主办方确认延期»] }] (sources := [1841])

-- 延期退票 · 主办方原因延期且主办方确认延期时，用户可按第三条退票
def paragraph_1959 : Clause :=
  clause 1959 "2(2)" "084f16efcd79cdaa" [
    express .user .permission .provider [.«按第三条退票»] { required := [.«主办方原因延期», .«主办方确认延期»] },
    express .user .effect .provider [.«视为同意自动换延期票»]
      { required := [.«主办方原因延期», .«主办方确认延期», .«通知期限届满»],
        excluded := [.«限期内办理退票»] }] (sources := [1841])

-- 方案 · 项目取消或项目延期时，平台应依主办方通知方案办理退换
def paragraph_2010 : Clause :=
  clause 2010 "3@2010" "65e0d7f646336e64" [
    express .provider .duty .user [.«依主办方通知方案办理退换»] { alternatives := [.«项目取消», .«项目延期»] },
    express .provider .disclaimer .user [.«项目取消延期违约赔偿»]
      { alternatives := [.«项目取消», .«项目延期»] }]
    (needs := ["主办方通知方案"])

-- 不支持退 · 标不支持退且用户原因时，平台对应的效果为不适用七天无理由
def paragraph_2094 : Clause :=
  clause 2094 "1@2094" "39d60e39cb280e82" [
    express .provider .effect .user [.«不适用七天无理由»] { required := [.«标不支持退», .«用户原因»] }]

-- 七天 · 用户原因，排除第四条第二款例外时，平台对应的效果为不适用七天无理由
def paragraph_2129 : Clause :=
  clause 2129 "1@2129" "751357985723c33b" [
    express .provider .effect .user [.«不适用七天无理由»]
      { required := [.«用户原因»],
        excluded := [.«第四条第二款例外»] },
    express .provider .effect .user [.«不支持退票»] { required := [.«标不支持退», .«用户原因»] },
    express .user .advice .provider [.«自行按需处理»]
      { required := [.«标不支持退», .«无法使用»] }] (sources := [2094])

-- 例外 · 用户原因且主办方支持且符合条件时，平台可能支持用户原因退票
def paragraph_2290 : Clause :=
  clause 2290 "@2290" "d82a9e5a27957eb9" [
    express .provider .possibility .user [.«支持用户原因退票»] { required := [.«用户原因», .«主办方支持且符合条件»] },
    express .provider .priority .user [.«新增退票情形»]
      { required := [.«新增情形»] }
      (takesPriority := ["页面信息"])]
    (needs := ["页面信息"])

-- 无忧退 · 票页无忧退时，平台对应的效果为适用无忧退
def paragraph_2359 : Clause :=
  clause 2359 "1.1@2359" "daf987fb0ca74c1c" [
    express .provider .effect .user [.«适用无忧退»] { required := [.«票页无忧退»] }] (sources := [2290])

-- 整单 · 票页无忧退且整单均未用时，用户可无忧整单退
def paragraph_2389 : Clause :=
  clause 2389 "1.1@2389" "04b0c757985784d1" [
    express .user .permission .provider [.«无忧整单退»] { required := [.«票页无忧退», .«整单均未用»] },
    express .provider .effect .user [.«剩余票不能无忧退»]
      { required := [.«票页无忧退», .«同订单有票用过»] }] (sources := [2359])

-- 退款 · 票页无忧退且整单均未用且完成付款时，用户可随时在线申请整单退
def paragraph_2466 : Clause :=
  clause 2466 "1.1@2466" "0784a1a073be2024" [
    express .user .permission .provider [.«随时在线申请整单退»]
      { required := [.«票页无忧退», .«整单均未用», .«完成付款»] },
    express .provider .duty .user [.«流程结束后七工作日内原路退实付款»]
      { required := [.«票页无忧退», .«退票流程结束», .«原渠道支持退款»] },
    express .provider .duty .user [.«联系取得新渠道»] { required := [.«需退款»], excluded := [.«原渠道支持退款»] },
    express .provider .effect .user [.«按新渠道定时间路径»]
      { required := [.«已提供新退款渠道»],
        excluded := [.«原渠道支持退款»] }] (sources := [2389])

-- 改期 · 票页无忧退且需要改期时，用户应先整单申请退票待款退后重订
def paragraph_2601 : Clause :=
  clause 2601 "1.1@2601" "ecd6799825ce62f5" [
    express .user .duty .provider [.«先整单申请退票待款退后重订»]
      { required := [.«票页无忧退», .«需要改期»] }] (sources := [2389])

-- 条件退 · 票页条件退时，平台对应的效果为适用条件退
def paragraph_2632 : Clause :=
  clause 2632 "1.2@2632" "e658e2f04c3fc007" [
    express .provider .effect .user [.«适用条件退»] { required := [.«票页条件退»] }] (sources := [2290])

-- 收费 · 票页条件退且用户原因且申请距开演大于三日且符合其余条件，排除项目另定时，平台应按申请日扣实付不含运费的比例手续费后退票
def paragraph_2660 : Clause :=
  clause 2660 "1.2@2660" "725286b220b9a3f1" [
    express .provider .duty .user [.«按申请日扣实付不含运费的比例手续费后退票»]
      { required := [.«票页条件退», .«用户原因», .«申请距开演大于三日», .«符合其余条件»],
        excluded := [.«项目另定»] },
    express .provider .effect .user [.«不支持退票»]
      { required := [.«票页条件退», .«用户原因»],
        excluded := [.«申请距开演大于三日», .«项目另定»] }] (sources := [2632])

-- 日期界定 · 以下分纸票与未兑换电子票确定申请日期
def paragraph_2765 : Clause :=
  clause 2765 "1.2@2765" "951c034d4fa9fd12" [] (sources := [2660]) (reason := "以下分纸票与未兑换电子票确定申请日期")

-- 纸票 · 以意向提出时的配送状态选日期。未配送退款起点原文有倒字，暂按受理理解
def paragraph_2774 : Clause :=
  clause 2774 "1.2(1)" "b07262b0162845d0" [
    express .provider .effect .user [.«以电话告知日为申请日»]
      { required := [.«票页条件退», .«纸票», .«电话告知客服»],
        excluded := [.«告知时已进配送»] },
    express .provider .duty .user [.«受理起七工作日内原路退款节假日顺延»]
      { required := [.«票页条件退», .«纸票», .«符合退款条件», .«申请已受理», .«原渠道支持退款»],
        excluded := [.«告知时已进配送»] },
    express .user .duty .provider [.«按提示尽早寄回指定地址»] { required := [.«票页条件退», .«纸票», .«告知时已进配送»] },
    express .provider .effect .user [.«以回寄签收单日期为申请日»]
      { required := [.«票页条件退», .«纸票», .«告知时已进配送», .«平台收到退票»] },
    express .provider .duty .user [.«签收日起七工作日内原路退款节假日顺延»]
      { required := [.«票页条件退», .«纸票», .«告知时已进配送», .«平台收到退票», .«符合退款条件», .«原渠道支持退款»] }] (sources := [2765, 2466])

-- 电子票 · 票页条件退且电子票且正式提交退票，排除已兑纸票时，平台对应的效果为以正式提交日为申请日
def paragraph_3016 : Clause :=
  clause 3016 "1.2(2)" "d0a2a3219dfc4758" [
    express .provider .effect .user [.«以正式提交日为申请日»]
      { required := [.«票页条件退», .«电子票», .«正式提交退票»],
        excluded := [.«已兑纸票»] },
    express .provider .effect .user [.«按纸票流程退»] { required := [.«票页条件退», .«电子票», .«已兑纸票»] },
    express .provider .duty .user [.«流程结束后七工作日内原路退实付款»]
      { required := [.«票页条件退», .«电子票», .«退票流程结束», .«原渠道支持退款»] }] (sources := [2765, 2774, 2466])

-- 附图费率 · 正文后图表单独核读。按申请距开演日数分档，不将不退等同实际扣款
def paragraph_3119 : Clause :=
  clause 3119 "1.2@3119" "f5f2f3c29331de23" [
    express .provider .effect .user [.«手续费免收»]
      { required := [.«票页条件退», .«距开演大于九十天»],
        excluded := [.«项目另定»] },
    express .provider .effect .user [.«手续费三成»]
      { required := [.«票页条件退», .«距开演超过六十至九十天»],
        excluded := [.«项目另定»] },
    express .provider .effect .user [.«手续费五成»]
      { required := [.«票页条件退», .«距开演超过三十至六十天»],
        excluded := [.«项目另定»] },
    express .provider .effect .user [.«手续费八成»]
      { required := [.«票页条件退», .«距开演超过三至三十天»],
        excluded := [.«项目另定»] },
    express .provider .effect .user [.«不支持退票并列百分之百»]
      { required := [.«票页条件退»],
        excluded := [.«申请距开演大于三日», .«项目另定»] },
    express .provider .power .user [.«不办理退票»]
      { required := [.«票页条件退», .«异常订购»],
        excluded := [.«项目另定»] }] (sources := [2660])
    (needs := ["条件退款标准图1754034514110_12796"])

-- 项目调整 · 主办方要求时，平台可能调整手续费
def paragraph_3133 : Clause :=
  clause 3133 "1.2@3133" "02dcaf8d873016ae" [
    express .provider .possibility .user [.«调整手续费»] { required := [.«主办方要求»] },
    express .provider .priority .user [.«退票规则»]
      { required := [.«项目另定»] }
      (takesPriority := ["购票时项目详情页"])] (sources := [3119])
    (needs := ["购票时项目详情页"])

-- 限时换 · 票页限时换时，平台对应的效果为适用两小时换票
def paragraph_3196 : Clause :=
  clause 3196 "1.2@3196" "5fae36e9a9e81a7c" [
    express .provider .effect .user [.«适用两小时换票»] { required := [.«票页限时换»] }]

-- 双期限 · 票页限时换且误购需换票时，用户应付款成功两小时内联系并按客服指导换票
def paragraph_3228 : Clause :=
  clause 3228 "1.2@3228" "640438a43b7d2c85" [
    express .user .duty .provider [.«付款成功两小时内联系并按客服指导换票»] { required := [.«票页限时换», .«误购需换票»] },
    express .user .effect .provider [.«不能换票»] { required := [.«票页限时换»], excluded := [.«付款两小时内联系»] },
    express .user .liability .provider [.«逾期换票损失»]
      { required := [.«票页限时换»],
        excluded := [.«付款两小时内联系»] },
    express .user .permission .provider [.«申请限时换»]
      { required := [.«票页限时换», .«误购需换票», .«付款两小时内联系», .«同一项目», .«有库存», .«提出距举办超过三天»] } (reading := .strictlyEarlier),
    express .user .permission .provider [.«申请限时换»]
      { required := [.«票页限时换», .«误购需换票», .«付款两小时内联系», .«同一项目», .«有库存»],
        alternatives := [.«提出距举办超过三天», .«提出距举办正好三天»] } (reading := .exactlyThreeIncluded),
    express .user .ban .provider [.«擅自操作换票»] { required := [.«票页限时换»] }] (sources := [3196])

-- 转赠 · 支持转赠电子票且其他大麦注册用户且转赠功能开放，排除已兑纸票或同票同持有人发起过时，用户可票夹转赠
def paragraph_3417 : Clause :=
  clause 3417 "1@3417" "e10798c435232420" [
    express .user .permission .provider [.«票夹转赠»]
      { required := [.«支持转赠电子票», .«其他大麦注册用户», .«转赠功能开放»],
        excluded := [.«已兑纸票», .«同票同持有人发起过»] },
    express .provider .effect .user [.«举办前二十四小时关闭转赠»]
      { required := [.«支持转赠电子票»],
        excluded := [.«特殊项目»] },
    express .provider .priority .user [.«特殊项目转赠»]
      { required := [.«特殊项目»] }
      (takesPriority := ["项目展示页"]),
    express .user .duty .provider [.«关闭前完成转赠»]
      { required := [.«需转赠»] }]
    (needs := ["项目展示页", "第五条第四项"])

-- 确认 · 发起转赠且受赠人票夹确认时，双方对应的效果为转赠完成
def paragraph_3534 : Clause :=
  clause 3534 "2@3534" "597acb831c4e3d1f" [
    express .parties .effect .provider [.«转赠完成»] { required := [.«发起转赠», .«受赠人票夹确认»] },
    express .user .permission .provider [.«撤回转赠»]
      { required := [.«发起转赠»],
        excluded := [.«受赠人票夹确认»] }]

-- 退回 · 逐级退回与主办方主动取消自动作废并列，分读是否仍需转回
def paragraph_3593 : Clause :=
  clause 3593 "3@3593" "3fab04bf83a1debc" [
    express .user .effect .provider [.«仅原始订票人有退换收款权»] { required := [.«电子票»] },
    express .user .duty .provider [.«沿原路径逐级转回原始订票人»]
      { required := [.«转赠完成», .«需退票»] } (reading := .returnAlways),
    express .user .duty .provider [.«沿原路径逐级转回原始订票人»]
      { required := [.«转赠完成», .«需退票»],
        excluded := [.«主办方主动取消»] } (reading := .hostVoids),
    express .user .duty .provider [.«凭票及订单按流程退票退款»] { required := [.«原始订票人», .«已逐级转回», .«需退票»] },
    express .provider .effect .user [.«受赠票自动作废»] { required := [.«转赠完成», .«主办方主动取消»] },
    express .provider .duty .user [.«退款退至原始订票人账户»] { required := [.«转赠完成», .«主办方主动取消»] }]

-- 转赠次数 · 电子票时，用户对应的效果为同票同持有人只可发起一次
def paragraph_3765 : Clause :=
  clause 3765 "4@3765" "f1b27d6def5db328" [
    express .user .effect .provider [.«同票同持有人只可发起一次»] { required := [.«电子票»] },
    express .provider .effect .user [.«适用纸票规则不能再转赠退票需寄回»] { required := [.«已兑纸票»] }]

-- 无偿 · 使用转赠时，用户不得涉款支付
def paragraph_3851 : Clause :=
  clause 3851 "5@3851" "3158f75099cf797c" [
    express .user .ban .provider [.«涉款支付»] { required := [.«使用转赠»] },
    express .provider .power .user [.«暂停服务或冻结账号»] { required := [.«使用转赠», .«涉及支付»] },
    express .provider .duty .user [.«按要求举报»] { required := [.«使用转赠», .«涉及支付», .«违法违规», .«收到举报要求»] },
    express .user .liability .provider [.«平台及权利人全部相关损失»] { required := [.«使用转赠», .«涉及支付»] }]

-- 预售风险 · 预售标签时，平台对应的效果为数量座位尚未确定
def paragraph_3971 : Clause :=
  clause 3971 "1@3971" "e1a427ec45166b18" [
    express .provider .effect .user [.«数量座位尚未确定»] { required := [.«预售标签»] },
    express .provider .effect .user [.«正式售票后配票»]
      { required := [.«预售标签», .«主办方场馆确定数量座位», .«已正式售票»] },
    express .user .possibility .provider [.«无法获票»] { required := [.«预售标签», .«票量不足»] }]

-- 预售规则 · 预售付款时，用户对应的效果为视为同意预订规则
def paragraph_4119 : Clause :=
  clause 4119 "2@4119" "b171a7eb8961c4f4" [
    express .user .effect .provider [.«视为同意预订规则»] { required := [.«预售付款»] },
    express .user .ban .provider [.«因实收座位区域不理想申请退票»] { required := [.«预售付款»] },
    express .provider .priority .user [.«预售退票»]
      { required := [.«预售标签»] }
      (takesPriority := ["预售页退票提示"])]
    (needs := ["预售页退票提示"])

-- 缺票 · 预售缺票未获订票时，平台应第一时间通知、取消预订、返还已付订票款
def paragraph_4212 : Clause :=
  clause 4212 "3@4212" "64067cb4363669dd" [
    express .provider .duty .user [.«第一时间通知», .«取消预订», .«返还已付订票款»] { required := [.«预售缺票未获订票»] },
    express .provider .disclaimer .user [.«缺票违约赔偿»] { required := [.«预售缺票未获订票»] },
    express .external .disclaimer .user [.«缺票违约赔偿»] { required := [.«预售缺票未获订票»] }]

-- 补充 · 双方对应的效果为与主协议同效、未约定依主协议
def paragraph_4300 : Clause :=
  clause 4300 "@4300" "cf037ea7ea80d644" [
    express .parties .effect .provider [.«与主协议同效», .«未约定依主协议»]] (needs := ["大麦用户服务协议@ADM"])

def agreement : Agreement where
  version := "alibaba-damai-showtickets-cn-ba30193ec54a8ff5"
  operator := "北京大麦文化传媒发展有限公司"
  clauses := [
    paragraph_53, paragraph_194, paragraph_310, paragraph_409,
    paragraph_503, paragraph_549, paragraph_701, paragraph_765,
    paragraph_786, paragraph_873, paragraph_961, paragraph_1017,
    paragraph_1229, paragraph_1443, paragraph_1507, paragraph_1583,
    paragraph_1645, paragraph_1682, paragraph_1771, paragraph_1790,
    paragraph_1841, paragraph_1940, paragraph_1959, paragraph_2010,
    paragraph_2094, paragraph_2129, paragraph_2290, paragraph_2359,
    paragraph_2389, paragraph_2466, paragraph_2601, paragraph_2632,
    paragraph_2660, paragraph_2765, paragraph_2774, paragraph_3016,
    paragraph_3119, paragraph_3133, paragraph_3196, paragraph_3228,
    paragraph_3417, paragraph_3534, paragraph_3593, paragraph_3765,
    paragraph_3851, paragraph_3971, paragraph_4119, paragraph_4212,
    paragraph_4300]

end Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e
