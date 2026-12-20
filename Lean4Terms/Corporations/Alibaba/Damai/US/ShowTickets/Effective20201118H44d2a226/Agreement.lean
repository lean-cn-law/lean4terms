import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226

open Lean4Terms.Agreements

-- 服务 · 平台对应的效果为提供线上现场演出赛事展览及衍生品券卡等订购
def paragraph_867 : Clause :=
  clause 867 "@867" "32b03f3d9c9b6bff" [
    express .provider .effect .user [.«提供线上现场演出赛事展览及衍生品券卡等订购»]]

-- 确认 · 用户应阅读订票条款注意下划线
def paragraph_1268 : Clause :=
  clause 1268 "@1268" "8032eb1921f85c23" [
    express .user .duty .provider [.«阅读订票条款注意下划线»],
    express .parties .effect .provider [.«确认接受更新同主协议»]] (needs := ["英文会员协议@ADME"])

-- 咨询 · 有疑问时，用户可电话或在线咨询
def paragraph_1650 : Clause :=
  clause 1650 "@1650" "8655c2632d622fbd" [
    express .user .permission .provider [.«电话或在线咨询»] { required := [.«有疑问»] }]

-- 基本信息 · 平台应提供项目基本信息
def paragraph_1894 : Clause :=
  clause 1894 "1" "9e6931a91aa81a12" [
    express .provider .duty .user [.«提供项目基本信息»],
    express .provider .possibility .user [.«列明名称时间地点注意事项退票等»]]

-- 提交 · 提交订单前时，用户应阅读了解认同项目页所有信息
def paragraph_2222 : Clause :=
  clause 2222 "2" "0b14ae62f06aec07" [
    express .user .duty .provider [.«阅读了解认同项目页所有信息»] { required := [.«提交订单前»] }]

-- 成立 · 成功提交订单时，双方对应的效果为订单成立
def paragraph_2398 : Clause :=
  clause 2398 "3" "3292a1174c10970b" [
    express .parties .effect .provider [.«订单成立»] { required := [.«成功提交订单»] },
    express .parties .effect .provider [.«订单生效»] { required := [.«成功提交订单», .«完成付款»] },
    express .user .advice .provider [.«再确认是否合意»] { required := [.«成功提交订单»], excluded := [.«完成付款»] },
    express .provider .effect .user [.«订单自动取消»]
      { required := [.«成功提交订单», .«规定期限已过»],
        excluded := [.«按时付清»] },
    express .parties .disclaimer .provider [.«超时自动取消责任»]
      { required := [.«成功提交订单», .«规定期限已过»],
        excluded := [.«按时付清»] },
    express .user .permission .provider [.«放弃支付»]
      { required := [.«订单不合意»] }]
    (needs := ["页面期限一般十五分钟"])

-- 异常订单 · 发现异常订购，订单成立或订单已生效时，平台有权取消订单
def paragraph_2955 : Clause :=
  clause 2955 "4" "f2dd36510fbd6405" [
    express .provider .power .user [.«取消订单»]
      { required := [.«发现异常订购»],
        alternatives := [.«订单成立», .«订单已生效»] }]

-- 超限 · 同一ID超限购张数时，用户对应的效果为构成异常订购
def paragraph_3186 : Clause :=
  clause 3186 "4(1)" "16f02e427e09f10e" [
    express .user .effect .provider [.«构成异常订购»] { required := [.«同一ID超限购张数»] }] (sources := [2955])

-- 非真消费 · 合理判断非真实消费者时，用户对应的效果为构成异常订购
def paragraph_3260 : Clause :=
  clause 3260 "4(2)" "3555b7a4c0b70ba8" [
    express .user .effect .provider [.«构成异常订购»] { required := [.«合理判断非真实消费者»] },
    express .user .possibility .provider [.«纳入非真实消费判断»]
      { required := [.«相同或虚构信息超限购»] }] (sources := [2955])

-- 非票 · 原文指第一和第六条，第六条为预售
def paragraph_3585 : Clause :=
  clause 3585 "5" "68279131e826a2a8" [
    express .parties .effect .provider [.«适用第一及第六条»] { required := [.«非票商品服务»] },
    express .provider .duty .user [.«在销售页列明非票内容及规则»] { required := [.«非票商品服务»] }] (needs := ["销售页"])

-- 票种 · 平台适用顺序为纸票或电子票
def paragraph_3923 : Clause :=
  clause 3923 "1@3923" "ae90108316a69c9e" [
    express .provider .priority .user [.«纸票或电子票»] (takesPriority := ["项目展示页"])] (needs := ["项目展示页"])

-- 纸票 · 纸票时，用户可选择快递或自取
def paragraph_4114 : Clause :=
  clause 4114 "1.1" "233fc152b8865cc5" [
    express .user .permission .provider [.«选择快递或自取»] { required := [.«纸票»] },
    express .user .effect .provider [.«委托平台安排快递»] { required := [.«纸票», .«选择快递»] },
    express .user .duty .provider [.«签收前核对»] { required := [.«纸票», .«选择快递»] },
    express .user .permission .provider [.«拒收并立即联系核实»] { required := [.«纸票», .«选择快递», .«不符订单»] },
    express .user .duty .provider [.«现场核对不符当场提出»] { required := [.«纸票», .«自取»] },
    express .user .effect .provider [.«视为认可与订单一致»]
      { required := [.«纸票»],
        alternatives := [.«自取未当场异议», .«快递已签收»] }]

-- 电子 · 电子票时，用户应备好凭证及可用软硬件
def paragraph_4963 : Clause :=
  clause 4963 "1.2" "537cdb1be685ae64" [
    express .user .duty .provider [.«备好凭证及可用软硬件»] { required := [.«电子票»] },
    express .user .effect .provider [.«二维码入场»] { required := [.«普通电子票未登记身份证»] },
    express .user .effect .provider [.«身份证入场»] { required := [.«身份证电子票»] },
    express .user .duty .provider [.«期限内换纸票»] { required := [.«电子票需兑换»] },
    express .provider .duty .user [.«告知期限地点方法»] { required := [.«电子票需兑换»] },
    express .user .permission .provider [.«询问客服»] { required := [.«电子票需兑换»] }]

-- 线上 · 线上项目时，第三方对应的效果为提供播出
def paragraph_5777 : Clause :=
  clause 5777 "1.2@5777" "50995571ddf50f60" [
    express .external .effect .provider [.«提供播出»] { required := [.«线上项目»] },
    express .provider .duty .user [.«项目页展示使用转赠退票规则»] { required := [.«线上项目»] }]

-- 保管 · 排除明示实名制时，平台对应的效果为通常不记名
def paragraph_5990 : Clause :=
  clause 5990 "2@5990" "9b82c77fb9dc5ab2" [
    express .provider .effect .user [.«通常不记名»] { excluded := [.«明示实名制»] },
    express .provider .effect .user [.«无法补票»] { alternatives := [.«已签收», .«自取完成»] },
    express .user .effect .provider [.«无法入场»] { excluded := [.«持有门票»] },
    express .user .duty .provider [.«妥善保管门票»]]

-- 发票 · 票品时，第三方应主办方提供发票
def paragraph_6338 : Clause :=
  clause 6338 "3@6338" "91b3fa11823d4d4f" [
    express .external .duty .user [.«主办方提供发票»] { required := [.«票品»] }] (needs := ["展示页基本信息"])

-- 变动 · 不可预见因素时，平台可能项目取消或延期
def paragraph_6524 : Clause :=
  clause 6524 "@6524" "d5424316de721f79" [
    express .provider .possibility .user [.«项目取消或延期»] { required := [.«不可预见因素»] }]

-- 不可抗力 · 不可抗力取消项目时，平台有权取消订单
def paragraph_6636 : Clause :=
  clause 6636 "1@6636" "394b3daca0403338" [
    express .provider .power .user [.«取消订单»] { required := [.«不可抗力取消项目»] },
    express .provider .duty .user [.«退实付票款不含快递»]
      { required := [.«不可抗力取消项目», .«收到主办方退票款», .«取消订单»] }] (sources := [6524])
    (needs := ["主办方方案"])

-- 延期续用 · 不可抗力延期且主办方确认延期时，用户可延期后继续使用
def paragraph_6985 : Clause :=
  clause 6985 "1(1)" "4c3c555db1c3f02f" [
    express .user .permission .provider [.«延期后继续使用»]
      { required := [.«不可抗力延期», .«主办方确认延期»] }] (sources := [6636])

-- 延期退票 · 不可抗力延期且主办方确认延期时，用户可按第三条退票
def paragraph_7049 : Clause :=
  clause 7049 "1(2)" "32a6c58bb4abee68" [
    express .user .permission .provider [.«按第三条退票»] { required := [.«不可抗力延期», .«主办方确认延期»] },
    express .user .effect .provider [.«视为同意自动换延期票»]
      { required := [.«不可抗力延期», .«主办方确认延期», .«通知期限届满»],
        excluded := [.«限期内办理退票»] }] (sources := [6636])

-- 主办方 · 主办方原因取消项目时，平台有权取消订单
def paragraph_7326 : Clause :=
  clause 7326 "2@7326" "0960e2770c28228b" [
    express .provider .power .user [.«取消订单»] { required := [.«主办方原因取消项目»] },
    express .provider .duty .user [.«全退含快递»]
      { required := [.«主办方原因取消项目», .«收到主办方退票款», .«收到主办方退快递费», .«取消订单»] }] (sources := [6524])
    (needs := ["主办方方案"])

-- 延期续用 · 主办方原因延期且主办方确认延期时，用户可延期后继续使用
def paragraph_7691 : Clause :=
  clause 7691 "2(1)" "4c3c555db1c3f02f" [
    express .user .permission .provider [.«延期后继续使用»]
      { required := [.«主办方原因延期», .«主办方确认延期»] }] (sources := [7326])

-- 延期退票 · 主办方原因延期且主办方确认延期时，用户可按第三条退票
def paragraph_7755 : Clause :=
  clause 7755 "2(2)" "d781d2b79c554dd3" [
    express .user .permission .provider [.«按第三条退票»] { required := [.«主办方原因延期», .«主办方确认延期»] },
    express .user .effect .provider [.«视为同意自动换延期票»]
      { required := [.«主办方原因延期», .«主办方确认延期», .«通知期限届满»],
        excluded := [.«限期内办理退票»] }] (sources := [7326])

-- 方案 · 项目取消或项目延期时，平台应依主办方通知方案办理退换
def paragraph_8014 : Clause :=
  clause 8014 "3@8014" "665e9ea6ad20f32d" [
    express .provider .duty .user [.«依主办方通知方案办理退换»] { alternatives := [.«项目取消», .«项目延期»] },
    express .provider .disclaimer .user [.«项目取消延期违约赔偿»]
      { alternatives := [.«项目取消», .«项目延期»] }]
    (needs := ["主办方通知方案"])

-- 不支持退 · 标不支持退且用户原因时，平台对应的效果为不适用七天无理由
def paragraph_8376 : Clause :=
  clause 8376 "1@8376" "0e9944f0fdfed1fe" [
    express .provider .effect .user [.«不适用七天无理由»] { required := [.«标不支持退», .«用户原因»] }]

-- 七天 · 用户原因，排除第四条第二款例外时，平台对应的效果为不适用七天无理由
def paragraph_8508 : Clause :=
  clause 8508 "1@8508" "9d9e7b28ad23e7ff" [
    express .provider .effect .user [.«不适用七天无理由»]
      { required := [.«用户原因»],
        excluded := [.«第四条第二款例外»] },
    express .provider .effect .user [.«不支持退票»] { required := [.«标不支持退», .«用户原因»] },
    express .user .duty .provider [.«自行按需处理»]
      { required := [.«标不支持退», .«无法使用»] }] (sources := [8376])

-- 例外 · 用户原因且主办方支持且符合条件时，平台可能支持用户原因退票
def paragraph_9098 : Clause :=
  clause 9098 "@9098" "904bb663b911c10f" [
    express .provider .possibility .user [.«支持用户原因退票»] { required := [.«用户原因», .«主办方支持且符合条件»] },
    express .provider .priority .user [.«新增退票情形»]
      { required := [.«新增情形»] }
      (takesPriority := ["页面信息"])]
    (needs := ["页面信息"])

-- 无忧退 · 票页无忧退时，平台对应的效果为适用无忧退
def paragraph_9295 : Clause :=
  clause 9295 "1.1@9295" "9da06a0232363d29" [
    express .provider .effect .user [.«适用无忧退»] { required := [.«票页无忧退»] }] (sources := [9098])

-- 整单 · 票页无忧退且整单均未用时，用户可无忧整单退
def paragraph_9376 : Clause :=
  clause 9376 "1.1@9376" "187e4e2eb1fde385" [
    express .user .permission .provider [.«无忧整单退»] { required := [.«票页无忧退», .«整单均未用»] },
    express .provider .effect .user [.«剩余票不能无忧退»]
      { required := [.«票页无忧退», .«同订单有票用过»] }] (sources := [9295])

-- 退款 · 票页无忧退且整单均未用且完成付款时，用户可随时在线申请整单退
def paragraph_9735 : Clause :=
  clause 9735 "1.1@9735" "ee011ad97593917a" [
    express .user .permission .provider [.«随时在线申请整单退»]
      { required := [.«票页无忧退», .«整单均未用», .«完成付款»] },
    express .provider .duty .user [.«流程结束后七工作日内原路退实付款»]
      { required := [.«票页无忧退», .«退票流程结束»] }] (sources := [9376])

-- 改期 · 票页无忧退且需要改期时，用户应先整单申请退票再重订
def paragraph_10061 : Clause :=
  clause 10061 "1.1@10061" "d620e62445542b97" [
    express .user .duty .provider [.«先整单申请退票再重订»]
      { required := [.«票页无忧退», .«需要改期»] }] (sources := [9376])

-- 条件退 · 票页条件退时，平台对应的效果为适用条件退
def paragraph_10190 : Clause :=
  clause 10190 "1.2@10190" "acc52f37f8ddde31" [
    express .provider .effect .user [.«适用条件退»] { required := [.«票页条件退»] }] (sources := [9098])

-- 收费 · 票页条件退且用户原因且申请距开演大于三日且符合其余条件，排除项目另定时，平台应按申请日扣实付不含运费的比例手续费后退票
def paragraph_10270 : Clause :=
  clause 10270 "1.2@10270" "ff10ca619127623e" [
    express .provider .duty .user [.«按申请日扣实付不含运费的比例手续费后退票»]
      { required := [.«票页条件退», .«用户原因», .«申请距开演大于三日», .«符合其余条件»],
        excluded := [.«项目另定»] },
    express .provider .effect .user [.«不支持退票»]
      { required := [.«票页条件退», .«用户原因»],
        excluded := [.«申请距开演大于三日», .«项目另定»] }] (sources := [10190])

-- 日期界定 · 以下分纸票与未兑换电子票确定申请日期
def paragraph_10674 : Clause :=
  clause 10674 "1.2@10674" "ca2afb810cbd759c" [] (sources := [10270]) (reason := "以下分纸票与未兑换电子票确定申请日期")

-- 纸票 · 未交付可按未发运或未送达理解，第二分句明确在配送流程
def paragraph_10701 : Clause :=
  clause 10701 "1.2(1)" "76bada5cf21442c3" [
    express .provider .effect .user [.«以电话告知日为申请日»]
      { required := [.«票页条件退», .«纸票», .«电话告知客服»],
        excluded := [.«告知时已进配送»] } (reading := .beforeDispatch),
    express .provider .effect .user [.«以电话告知日为申请日»]
      { required := [.«票页条件退», .«纸票», .«电话告知客服»],
        excluded := [.«告知时已送达»] } (reading := .beforeDelivery),
    express .provider .duty .user [.«受理起七工作日内原路退款节假日顺延»]
      { required := [.«票页条件退», .«纸票», .«符合退款条件», .«申请已受理»],
        excluded := [.«告知时已进配送»] } (reading := .beforeDispatch),
    express .provider .duty .user [.«受理起七工作日内原路退款节假日顺延»]
      { required := [.«票页条件退», .«纸票», .«符合退款条件», .«申请已受理»],
        excluded := [.«告知时已送达»] } (reading := .beforeDelivery),
    express .user .duty .provider [.«按提示尽早寄回指定地址»] { required := [.«票页条件退», .«纸票», .«告知时已进配送»] },
    express .provider .effect .user [.«以回寄签收单日期为申请日»]
      { required := [.«票页条件退», .«纸票», .«告知时已进配送», .«平台收到退票»] },
    express .provider .duty .user [.«签收日起七工作日内原路退款节假日顺延»]
      { required := [.«票页条件退», .«纸票», .«告知时已进配送», .«平台收到退票», .«符合退款条件»] }] (sources := [10674])

-- 电子票 · 票页条件退且电子票且正式通知退票，排除已兑纸票时，平台对应的效果为以正式通知日为申请日
def paragraph_11846 : Clause :=
  clause 11846 "1.2(2)" "ea341d1944d8ccc7" [
    express .provider .effect .user [.«以正式通知日为申请日»]
      { required := [.«票页条件退», .«电子票», .«正式通知退票»],
        excluded := [.«已兑纸票»] },
    express .provider .effect .user [.«按纸票流程退»] { required := [.«票页条件退», .«电子票», .«已兑纸票»] },
    express .provider .duty .user [.«流程结束后七工作日内原路退实付款»]
      { required := [.«票页条件退», .«电子票», .«退票流程结束»] }] (sources := [10674, 10701])

-- 附表 · 以下各单元分别对应时距、可退性、费率和例外
def paragraph_12304 : Clause :=
  clause 12304 "1.2@12304" "ec677dd3cee087bf" [] (reason := "以下各单元分别对应时距、可退性、费率和例外")

-- 费率表 · 条件退手续费标准
def paragraph_12368 : Clause :=
  clause 12368 "1.2@12368" "5e3ee77a2929197b" [] (sources := [12304]) (reason := "条件退手续费标准")

-- 日期 · 列首为申请日期相对开演日的距离
def paragraph_12413 : Clause :=
  clause 12413 "1.2@12413" "d53a1e9f7d9354b9" [] (sources := [12368]) (reason := "列首为申请日期相对开演日的距离")

-- 可退 · 列首为是否可退
def paragraph_12437 : Clause :=
  clause 12437 "1.2@12437" "94802ee422ab2e7c" [] (sources := [12368]) (reason := "列首为是否可退")

-- 费率 · 列首为手续费比例
def paragraph_12465 : Clause :=
  clause 12465 "1.2@12465" "d765efeff0aa461f" [] (sources := [12368]) (reason := "列首为手续费比例")

-- 说明 · 附表特别说明
def paragraph_12492 : Clause :=
  clause 12492 "1.2@12492" "f8db535fe9f4a9f5" [] (sources := [12368]) (reason := "附表特别说明")

-- 首档 · 距开演大于九十天时，平台对应的效果为英文首档
def paragraph_12507 : Clause :=
  clause 12507 "1.2@12507" "a8116cc186eafd43" [
    express .provider .effect .user [.«英文首档»] { required := [.«距开演大于九十天»] }] (sources := [12413])

-- 可退 · 票页条件退且距开演大于九十天，排除异常订购或项目另定时，平台对应的效果为支持退票
def paragraph_12557 : Clause :=
  clause 12557 "1.2@12557" "ce456ae0ad4d042a" [
    express .provider .effect .user [.«支持退票»]
      { required := [.«票页条件退», .«距开演大于九十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [12507, 12437])

-- 免费 · 票页条件退且距开演大于九十天，排除异常订购或项目另定时，平台对应的效果为手续费免收
def paragraph_12567 : Clause :=
  clause 12567 "1.2@12567" "19d2a273c432df65" [
    express .provider .effect .user [.«手续费免收»]
      { required := [.«票页条件退», .«距开演大于九十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [12507, 12465])

-- 异常 · 票页条件退且异常订购，排除项目另定时，平台对应的效果为不支持退票
def paragraph_12579 : Clause :=
  clause 12579 "1.2@12579" "c446c9be93a266d1" [
    express .provider .effect .user [.«不支持退票»]
      { required := [.«票页条件退», .«异常订购»],
        excluded := [.«项目另定»] }] (sources := [12492])

-- 举例 · 票页条件退且六月三十开演，排除项目另定时，平台对应的效果为六月二十七至三十日申请不退
def paragraph_12636 : Clause :=
  clause 12636 "2@12636" "1e208fe9dc5137ae" [
    express .provider .effect .user [.«六月二十七至三十日申请不退»]
      { required := [.«票页条件退», .«六月三十开演»],
        excluded := [.«项目另定»] }] (sources := [12492])

-- 次档 · 英文只写上端点含，按不重叠区间取下界开
def paragraph_12845 : Clause :=
  clause 12845 "2@12845" "f23283b6feb1e5bc" [
    express .provider .effect .user [.«英文次档»] { required := [.«距开演超过六十至九十天»] }] (sources := [12413])

-- 可退 · 票页条件退且距开演超过六十至九十天，排除异常订购或项目另定时，平台对应的效果为支持退票
def paragraph_12912 : Clause :=
  clause 12912 "2@12912" "ce456ae0ad4d042a" [
    express .provider .effect .user [.«支持退票»]
      { required := [.«票页条件退», .«距开演超过六十至九十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [12845, 12437])

-- 费率 · 票页条件退且距开演超过六十至九十天，排除异常订购或项目另定时，平台对应的效果为手续费三成
def paragraph_12922 : Clause :=
  clause 12922 "2@12922" "0c4d92ba60dcc55f" [
    express .provider .effect .user [.«手续费三成»]
      { required := [.«票页条件退», .«距开演超过六十至九十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [12845, 12465])

-- 第三档 · 依上端点含下界开解释
def paragraph_12927 : Clause :=
  clause 12927 "2@12927" "d225f4f5f11275df" [
    express .provider .effect .user [.«英文第三档»]
      { required := [.«距开演超过三十至六十天»] }] (sources := [12413])

-- 可退 · 票页条件退且距开演超过三十至六十天，排除异常订购或项目另定时，平台对应的效果为支持退票
def paragraph_12995 : Clause :=
  clause 12995 "2@12995" "ce456ae0ad4d042a" [
    express .provider .effect .user [.«支持退票»]
      { required := [.«票页条件退», .«距开演超过三十至六十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [12927, 12437])

-- 费率 · 票页条件退且距开演超过三十至六十天，排除异常订购或项目另定时，平台对应的效果为手续费五成
def paragraph_13005 : Clause :=
  clause 13005 "2@13005" "c9b203194befc3af" [
    express .provider .effect .user [.«手续费五成»]
      { required := [.«票页条件退», .«距开演超过三十至六十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [12927, 12465])

-- 第四档 · 结合不退示例取三天不含
def paragraph_13010 : Clause :=
  clause 13010 "2@13010" "3d9c1f072a276f17" [
    express .provider .effect .user [.«英文第四档»] { required := [.«距开演超过三至三十天»] }] (sources := [12413])

-- 可退 · 票页条件退且距开演超过三至三十天，排除异常订购或项目另定时，平台对应的效果为支持退票
def paragraph_13077 : Clause :=
  clause 13077 "2@13077" "ce456ae0ad4d042a" [
    express .provider .effect .user [.«支持退票»]
      { required := [.«票页条件退», .«距开演超过三至三十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [13010, 12437])

-- 费率 · 票页条件退且距开演超过三至三十天，排除异常订购或项目另定时，平台对应的效果为手续费八成
def paragraph_13087 : Clause :=
  clause 13087 "2@13087" "827f63b562a7a6b6" [
    express .provider .effect .user [.«手续费八成»]
      { required := [.«票页条件退», .«距开演超过三至三十天»],
        excluded := [.«异常订购», .«项目另定»] }] (sources := [13010, 12465])

-- 末档 · 结合示例含当天及整三天
def paragraph_13092 : Clause :=
  clause 13092 "2@13092" "f02b2334c0f440e3" [
    express .provider .effect .user [.«英文末档»] { excluded := [.«申请距开演大于三日»] }] (sources := [12413])

-- 不退 · 票页条件退，排除申请距开演大于三日或项目另定时，平台对应的效果为不支持退票
def paragraph_13174 : Clause :=
  clause 13174 "2@13174" "5a6f5892972bae52" [
    express .provider .effect .user [.«不支持退票»]
      { required := [.«票页条件退»],
        excluded := [.«申请距开演大于三日», .«项目另定»] }] (sources := [13092, 12437])

-- 费率 · 票页条件退，排除申请距开演大于三日或项目另定时，平台对应的效果为不支持退票并列百分之百
def paragraph_13188 : Clause :=
  clause 13188 "2@13188" "dfbb1c67dc4b61ba" [
    express .provider .effect .user [.«不支持退票并列百分之百»]
      { required := [.«票页条件退»],
        excluded := [.«申请距开演大于三日», .«项目另定»] }] (sources := [13092, 12465])

-- 项目调整 · 主办方要求时，平台可能调整手续费
def paragraph_13193 : Clause :=
  clause 13193 "2@13193" "5b8527583940493e" [
    express .provider .possibility .user [.«调整手续费»] { required := [.«主办方要求»] },
    express .provider .priority .user [.«退票规则»]
      { required := [.«项目另定»] }
      (takesPriority := ["购票时项目详情页"])] (sources := [12304, 12368])
    (needs := ["购票时项目详情页"])

-- 限时换 · 票页限时换时，平台对应的效果为适用两小时换票
def paragraph_13493 : Clause :=
  clause 13493 "3@13493" "3e634e396cb63ea2" [
    express .provider .effect .user [.«适用两小时换票»] { required := [.«票页限时换»] }]

-- 双期限 · 票页限时换且误购需换票时，用户可付款成功两小时内联系
def paragraph_13643 : Clause :=
  clause 13643 "3@13643" "40ebad10a68767d3" [
    express .user .permission .provider [.«付款成功两小时内联系»] { required := [.«票页限时换», .«误购需换票»] },
    express .user .effect .provider [.«不能换票»] { required := [.«票页限时换»], excluded := [.«付款两小时内联系»] },
    express .user .liability .provider [.«逾期换票损失»]
      { required := [.«票页限时换»],
        excluded := [.«付款两小时内联系»] },
    express .user .permission .provider [.«申请限时换»]
      { required := [.«票页限时换», .«误购需换票», .«付款两小时内联系», .«同一项目», .«有库存», .«提出距举办超过三天»] } (reading := .strictlyEarlier),
    express .user .permission .provider [.«申请限时换»]
      { required := [.«票页限时换», .«误购需换票», .«付款两小时内联系», .«同一项目», .«有库存»],
        alternatives := [.«提出距举办超过三天», .«提出距举办正好三天»] } (reading := .exactlyThreeIncluded),
    express .user .ban .provider [.«擅自操作换票»] { required := [.«票页限时换»] }] (sources := [13493])

-- 转赠 · 支持转赠电子票且其他大麦注册用户且转赠功能开放，排除已兑纸票或同票同持有人发起过时，用户可票夹转赠
def paragraph_14433 : Clause :=
  clause 14433 "1@14433" "2120591c6173d533" [
    express .user .permission .provider [.«票夹转赠»]
      { required := [.«支持转赠电子票», .«其他大麦注册用户», .«转赠功能开放»],
        excluded := [.«已兑纸票», .«同票同持有人发起过»] },
    express .provider .effect .user [.«举办前二十四小时关闭转赠»]
      { required := [.«支持转赠电子票»],
        excluded := [.«特殊项目»] },
    express .provider .priority .user [.«特殊项目转赠»]
      { required := [.«特殊项目»] }
      (takesPriority := ["项目展示页"]),
    express .user .duty .provider [.«关闭前完成转赠»] { required := [.«需转赠»] }] (needs := ["项目展示页", "V.4"])

-- 确认 · 发起转赠且受赠人票夹确认时，双方对应的效果为转赠完成
def paragraph_14853 : Clause :=
  clause 14853 "2@14853" "7ae15c6f7ae058df" [
    express .parties .effect .provider [.«转赠完成»] { required := [.«发起转赠», .«受赠人票夹确认»] },
    express .user .permission .provider [.«撤回转赠»]
      { required := [.«发起转赠»],
        excluded := [.«受赠人票夹确认»] }]

-- 转回 · 电子票时，用户对应的效果为仅原始订票人有退票收款权
def paragraph_15147 : Clause :=
  clause 15147 "3@15147" "e347623a30e320a4" [
    express .user .effect .provider [.«仅原始订票人有退票收款权»] { required := [.«电子票»] },
    express .user .duty .provider [.«沿原路径转回原始订票人»] { required := [.«转赠完成», .«需退票»] },
    express .user .duty .provider [.«凭票及订单按流程退票退款»] { required := [.«原始订票人», .«已原路转回», .«需退票»] }]

-- 转赠次数 · 电子票时，用户对应的效果为同票同持有人只可发起一次
def paragraph_15672 : Clause :=
  clause 15672 "4@15672" "4aa4bdf480899b38" [
    express .user .effect .provider [.«同票同持有人只可发起一次»] { required := [.«电子票»] },
    express .provider .effect .user [.«适用纸票规则不能再转赠退票需寄回»] { required := [.«已兑纸票»] }]

-- 无偿 · 使用转赠时，用户不得涉款支付
def paragraph_16027 : Clause :=
  clause 16027 "5@16027" "fbffce0f311dc1e9" [
    express .user .ban .provider [.«涉款支付»] { required := [.«使用转赠»] },
    express .user .liability .provider [.«平台及权利人全部相关损失»] { required := [.«使用转赠», .«涉及支付»] }]

-- 预售 · 预售标签时，平台对应的效果为数量座位尚未确定
def paragraph_16285 : Clause :=
  clause 16285 "1@16285" "bf7c3b611a1fb78d" [
    express .provider .effect .user [.«数量座位尚未确定»] { required := [.«预售标签»] },
    express .provider .effect .user [.«确认数量座位后正式售票»] { required := [.«预售标签», .«主办方场馆确定数量座位»] },
    express .user .possibility .provider [.«无法获票»] { required := [.«预售标签», .«票量不足»] }]

-- 预售规则 · 预售已付预订金时，用户对应的效果为视为同意预订规则
def paragraph_16837 : Clause :=
  clause 16837 "2@16837" "882804981d5bc75f" [
    express .user .effect .provider [.«视为同意预订规则»] { required := [.«预售已付预订金»] },
    express .user .ban .provider [.«因实收座位区域不理想申请退票»] { required := [.«预售已付预订金»] },
    express .provider .priority .user [.«预售退票»]
      { required := [.«预售标签»] }
      (takesPriority := ["预售页退票提示"])]
    (needs := ["预售页退票提示"])

-- 缺票 · 预售缺票未获订票时，平台应第一时间通知、取消预订、返还已付预订金
def paragraph_17265 : Clause :=
  clause 17265 "3@17265" "13e80d428ea6217f" [
    express .provider .duty .user [.«第一时间通知», .«取消预订», .«返还已付预订金»] { required := [.«预售缺票未获订票»] },
    express .provider .disclaimer .user [.«缺票违约赔偿»] { required := [.«预售缺票未获订票»] },
    express .external .disclaimer .user [.«缺票违约赔偿»] { required := [.«预售缺票未获订票»] }]

-- 补充 · 双方对应的效果为与主协议同效、未约定依主协议
def paragraph_17625 : Clause :=
  clause 17625 "@17625" "dcc002c04ec70d92" [
    express .parties .effect .provider [.«与主协议同效», .«未约定依主协议»]] (needs := ["英文会员协议@ADME"])

def agreement : Agreement where
  version := "alibaba-damai-showtickets-us-44d2a22616b85c04"
  operator := "Beijing Damai Cultural Media Development Co., Ltd. 及其关联方（英文订票入口）"
  clauses := [
    paragraph_867, paragraph_1268, paragraph_1650, paragraph_1894,
    paragraph_2222, paragraph_2398, paragraph_2955, paragraph_3186,
    paragraph_3260, paragraph_3585, paragraph_3923, paragraph_4114,
    paragraph_4963, paragraph_5777, paragraph_5990, paragraph_6338,
    paragraph_6524, paragraph_6636, paragraph_6985, paragraph_7049,
    paragraph_7326, paragraph_7691, paragraph_7755, paragraph_8014,
    paragraph_8376, paragraph_8508, paragraph_9098, paragraph_9295,
    paragraph_9376, paragraph_9735, paragraph_10061, paragraph_10190,
    paragraph_10270, paragraph_10674, paragraph_10701, paragraph_11846,
    paragraph_12304, paragraph_12368, paragraph_12413, paragraph_12437,
    paragraph_12465, paragraph_12492, paragraph_12507, paragraph_12557,
    paragraph_12567, paragraph_12579, paragraph_12636, paragraph_12845,
    paragraph_12912, paragraph_12922, paragraph_12927, paragraph_12995,
    paragraph_13005, paragraph_13010, paragraph_13077, paragraph_13087,
    paragraph_13092, paragraph_13174, paragraph_13188, paragraph_13193,
    paragraph_13493, paragraph_13643, paragraph_14433, paragraph_14853,
    paragraph_15147, paragraph_15672, paragraph_16027, paragraph_16285,
    paragraph_16837, paragraph_17265, paragraph_17625]

end Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226
