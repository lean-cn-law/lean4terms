import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126

open Lean4Terms.Agreements

-- 适用 · 支付订阅费时，用户对应的效果为确认受订阅协议使用条款隐私政策约束
def paragraph_74 : Clause :=
  clause 74 "@74" "7f635900d8e94ab7" [
    express .user .effect .provider [.«确认受订阅协议使用条款隐私政策约束»]
      { required := [.«支付订阅费»] }]
    (needs := ["海外使用条款@ADX", "海外隐私政策@ADXP"])

-- 步骤 · 个人订阅时，用户应先创账户按指引完成订阅
def paragraph_354 : Clause :=
  clause 354 "@354" "06ee0ea76f4e8b4b" [
    express .user .duty .provider [.«先创账户按指引完成订阅»] { required := [.«个人订阅»] }]

-- 加购 · 个人加购时，用户应先为有效付费订户按指引加购
def paragraph_515 : Clause :=
  clause 515 "@515" "f120f5d07ea7a82b" [
    express .user .duty .provider [.«先为有效付费订户按指引加购»] { required := [.«个人加购»] }]

-- 说明 · 平台应订购时说明内容功能服务和期限
def paragraph_764 : Clause :=
  clause 764 "@764" "51f26bff0d65405a" [
    express .provider .duty .user [.«订购时说明内容功能服务和期限»],
    express .provider .power .user [.«变更内容功能服务»],
    express .provider .disclaimer .user [.«持续提供特定内容功能服务»]]

-- 加购 · 平台应下单时说明内容功能服务及加购有效期
def paragraph_1151 : Clause :=
  clause 1151 "@1151" "7c2aa999628b8c68" [
    express .provider .duty .user [.«下单时说明内容功能服务及加购有效期»],
    express .provider .power .user [.«更新加购服务»],
    express .provider .disclaimer .user [.«有效期内特定功能服务持续可用»]]

-- 月度 · 双方对应的效果为套餐月度积分不结转
def paragraph_1533 : Clause :=
  clause 1533 "@1533" "df737c192b81b075" [
    express .parties .effect .provider [.«套餐月度积分不结转»]] (needs := ["附件A"])

-- 费用 · 用户可能访问服务功能可能收费
def paragraph_1747 : Clause :=
  clause 1747 "@1747" "1727087e12fb65bc" [
    express .user .possibility .provider [.«访问服务功能可能收费»],
    express .user .duty .provider [.«付附录A适用费用»] { excluded := [.«另有平台书面通知»] },
    express .provider .effect .user [.«费外依法计税按账户姓名地址定税务供应地»],
    express .user .duty .provider [.«全额支付不扣政府征费»] { excluded := [.«依法扣缴»] },
    express .user .duty .provider [.«补足净收到发票金额»] { required := [.«依法扣缴»] }]

-- 账单 · 购买访问权限时，用户应提供完整准确账单信息
def paragraph_2607 : Clause :=
  clause 2607 "@2607" "f122152f84b38a83" [
    express .user .duty .provider [.«提供完整准确账单信息»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«向付款方式收取费用和税»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«定期收取费用和税»] { alternatives := [.«周期收费», .«按用量收费»] }]

-- 经销 · 经销商订阅时，用户应向应用经销商付款
def paragraph_3099 : Clause :=
  clause 3099 "@3099" "a1aa3e3c9b44e479" [
    express .user .duty .external [.«向应用经销商付款»] { required := [.«经销商订阅»] },
    express .parties .priority .provider [.«经销商支付账单退款规则取代本条款»]
      { required := [.«经销商订阅»] }
      (takesPriority := ["订阅协议第5条"]),
    express .parties .effect .provider [.«付款不可退»] { excluded := [.«条款明确例外», .«法律要求退款», .«经销商订阅»] },
    express .user .advice .provider [.«下单前核对参阅定价»]] (needs := ["订阅协议第5条", "经销商支付账单退款条款"])

-- 管理 · 用户可经Accio工作端修改含续订取消终止升降级
def paragraph_3702 : Clause :=
  clause 3702 "@3702" "f12aa97d95c3f32b" [
    express .user .permission .provider [.«经Accio工作端修改含续订取消终止升降级»],
    express .parties .effect .provider [.«两账户自动关联»] { required := [.«用国际站凭据注册Accio»] },
    express .parties .effect .provider [.«修改自动同时适用于Accio与关联的国际站人工智能功能含AI模式和智能助手»]
      { required := [.«用国际站凭据注册Accio», .«订阅已修改»] },
    express .parties .effect .provider [.«共享含积分的套餐权益»] { required := [.«用国际站凭据注册Accio»] }]

-- 变价 · 订阅或加购时，用户应每期开始预付订阅或加购费
def paragraph_4395 : Clause :=
  clause 4395 "@4395" "ca5ebe32478df204" [
    express .user .duty .provider [.«每期开始预付订阅或加购费»] { alternatives := [.«订阅», .«加购»] },
    express .provider .power .user [.«调整订阅和加购费»]]

-- 订阅 · 平台不得改变当前期内适用费用
def paragraph_4700 : Clause :=
  clause 4700 "@4700" "07212e8805f3e5d0" [
    express .provider .ban .user [.«改变当前期内适用费用»],
    express .provider .duty .user [.«提前通知»] { required := [.«涨价»] },
    express .user .effect .provider [.«同意涨价»]
      { required := [.«涨价»],
        excluded := [.«涨价续期前依第十一及十二条取消»] }] (sources := [4395])

-- 加购 · 加购时，双方对应的效果为按下单支付成功时实时价且该批用完前不受后续调整
def paragraph_5271 : Clause :=
  clause 5271 "@5271" "d2bd1303c136841b" [
    express .parties .effect .provider [.«按下单支付成功时实时价且该批用完前不受后续调整»] { required := [.«加购»] },
    express .provider .effect .user [.«先用月度积分耗尽再用加购»] { excluded := [.«另有约定»] }] (sources := [4395])

-- 附费 · 平台有权提高费用或提供付费附加功能
def paragraph_5927 : Clause :=
  clause 5927 "@5927" "e328b2a946146c53" [
    express .provider .power .user [.«提高费用或提供付费附加功能»],
    express .provider .duty .user [.«扣前提供审查接受机会»] { required := [.«收取附加费»] },
    express .provider .power .user [.«终止服务功能访问»] { required := [.«不接受附加费»] }]

-- 差错 · 平台声明免于承担第三方支付处理技术错误迟延等问题
def paragraph_6360 : Clause :=
  clause 6360 "@6360" "6be5473ffd2c158c" [
    express .provider .disclaimer .user [.«第三方支付处理技术错误迟延等问题»]]

-- 续订 · 付费订阅，排除已取消订阅时，双方对应的效果为平台或经销商预定日扣费等长连续续订
def paragraph_6540 : Clause :=
  clause 6540 "@6540" "91280120dd019d41" [
    express .parties .effect .provider [.«平台或经销商预定日扣费等长连续续订»]
      { required := [.«付费订阅»],
        excluded := [.«已取消订阅»] },
    express .provider .duty .user [.«订购时告知»] { required := [.«有最低期限»] },
    express .user .advice .provider [.«查阅定价政策»]]

-- 取消 · 末日前二十四小时与示例次月起点前二十四小时分读
def paragraph_7267 : Clause :=
  clause 7267 "@7267" "b584a85f2d326bf1" [
    express .user .duty .provider [.«末日起点前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .lastDayStart),
    express .user .duty .provider [.«到期前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .termExpiry),
    express .parties .effect .provider [.«不退费且已付期内保持访问»] { required := [.«取消付费订阅»] }]

-- 渠道 · 网站订阅时，用户可通过提供方式无理由取消
def paragraph_7887 : Clause :=
  clause 7887 "@7887" "075564bdd5f797b7" [
    express .user .permission .provider [.«通过提供方式无理由取消»] { required := [.«网站订阅»] },
    express .user .duty .provider [.«依经销商条款经经销商取消»] { required := [.«经销商订阅», .«拟取消订阅»] },
    express .user .advice .provider [.«查经销商官方说明»] { required := [.«经销商订阅»] }] (needs := ["应用经销商条款"])

-- 管辖 · 原文Terms ou Use按所引协议解读
def paragraph_8341 : Clause :=
  clause 8341 "@8341" "726308563ffb6f36" [
    express .parties .effect .provider [.«管辖争议依使用条款»]] (needs := ["海外使用条款@ADX"])

-- 完整 · 双方对应的效果为智能体完整协议含正文附录使用隐私其他政策对方为Accio全球科技
def paragraph_8543 : Clause :=
  clause 8543 "@8543" "287ce74042af9cea" [
    express .parties .effect .provider [.«智能体完整协议含正文附录使用隐私其他政策对方为Accio全球科技»],
    express .parties .effect .provider [.«并入各项仍有效»] { excluded := [.«订阅协议明文取代修改废止»] },
    express .parties .duty .provider [.«在明文内尽量作有效可执行解释»]
      { required := [.«订阅约定与完整协议冲突»] }]
    (needs := ["海外使用条款@ADX", "海外隐私政策@ADXP", "其他平台政策"])

-- 续订 · 排除用户明确取消自动续订时，双方对应的效果为每计费期末自动续订
def paragraph_9378 : Clause :=
  clause 9378 "@9378" "91d97435a7786e9b" [
    express .parties .effect .provider [.«每计费期末自动续订»] { excluded := [.«用户明确取消自动续订»] }]

-- 取消 · 提出取消时，双方对应的效果为周期结束后取消生效、剩余不退款
def paragraph_9534 : Clause :=
  clause 9534 "@9534" "66b4ac0077963150" [
    express .parties .effect .provider [.«周期结束后取消生效», .«剩余不退款»] { required := [.«提出取消»] }]

-- 定价 · 双方对应的效果为套餐资费依链接公示
def paragraph_9678 : Clause :=
  clause 9678 "附录3" "3d27ae26e4201f9c" [
    express .parties .effect .provider [.«套餐资费依链接公示»]]

-- 地址 · 海外定价网址
def paragraph_9786 : Clause :=
  clause 9786 "附录3@9786" "407c7ac1b56a9a8d" [] (sources := [9678]) (needs := ["Accio海外定价页"]) (reason := "海外定价网址")

-- 次数 · 用户不得同账户多次试用
def paragraph_9833 : Clause :=
  clause 9833 "@9833" "bf11de2f87fd00e2" [
    express .user .ban .provider [.«同账户多次试用»]]

-- 试用 · 试用中退免费时，双方对应的效果为订阅立即终止未用权限没收
def paragraph_9886 : Clause :=
  clause 9886 "@9886" "d647c389b769da21" [
    express .parties .effect .provider [.«订阅立即终止未用权限没收»] { required := [.«试用中退免费»] }]

-- 升降 · 试用中切换升降级时，双方对应的效果为试用立即终止
def paragraph_10068 : Clause :=
  clause 10068 "@10068" "3c0e11617489fd9d" [
    express .parties .effect .provider [.«试用立即终止»] { required := [.«试用中切换升降级»] }]

-- 月度 · 双方对应的效果为月度积分限本周期有效未用期末清零不结转
def paragraph_10231 : Clause :=
  clause 10231 "@10231" "a2f3b6ee0abaa755" [
    express .parties .effect .provider [.«月度积分限本周期有效未用期末清零不结转»],
    express .user .ban .provider [.«月度积分兑现金或抵费»]]

-- 奖励 · 双方对应的效果为首次赠送点数期限依官网
def paragraph_10579 : Clause :=
  clause 10579 "@10579" "e39ab1c7ecb474f0" [
    express .parties .effect .provider [.«首次赠送点数期限依官网»]]

-- 每日 · 双方对应的效果为每日积分自发放起二十四小时有效逾期失效
def paragraph_10699 : Clause :=
  clause 10699 "@10699" "ebaae3503154165b" [
    express .parties .effect .provider [.«每日积分自发放起二十四小时有效逾期失效»]]

-- 生效 · 付费成功且系统确认时，双方对应的效果为加购立即生效
def paragraph_10859 : Clause :=
  clause 10859 "@10859" "7fd3624ff87e369a" [
    express .parties .effect .provider [.«加购立即生效»] { required := [.«付费成功», .«系统确认»] }]

-- 期限 · 双方对应的效果为加购积分自购买当日起六个月有效
def paragraph_10970 : Clause :=
  clause 10970 "@10970" "7e7bf8976f77b7d1" [
    express .parties .effect .provider [.«加购积分自购买当日起六个月有效»],
    express .parties .effect .provider [.«清零且不延长恢复»] { required := [.«超过加购六个月», .«加购有余额»] }]

-- 顺序 · 平台对应的效果为先用月度积分
def paragraph_11277 : Clause :=
  clause 11277 "@11277" "bed8f7f56bf97c2c" [
    express .provider .effect .user [.«先用月度积分»],
    express .provider .effect .user [.«自动启用加购»] { alternatives := [.«月度耗尽», .«月度过期»] }]

-- 退款 · 加购成功，排除法律要求退款时，双方对应的效果为不支持退订退款中途取消
def paragraph_11597 : Clause :=
  clause 11597 "@11597" "950147e311fb97f0" [
    express .parties .effect .provider [.«不支持退订退款中途取消»]
      { required := [.«加购成功»],
        excluded := [.«法律要求退款»] }]

-- 限制 · 用户不得加购兑现金转让或换外部等值凭证
def paragraph_11851 : Clause :=
  clause 11851 "@11851" "1564da5cecd8a3e8" [
    express .user .ban .provider [.«加购兑现金转让或换外部等值凭证»],
    express .parties .effect .provider [.«加购仅限本账户»]]

-- 定价 · 双方适用顺序为资费优惠以下单页面实时展示为准
def paragraph_12175 : Clause :=
  clause 12175 "@12175" "4a1526d6a86183f4" [
    express .parties .priority .provider [.«资费优惠以下单页面实时展示为准»]
      (takesPriority := ["附录A加购资费"])]
    (needs := ["附录A加购资费"])

-- 表头 · 档位名称
def paragraph_12402 : Clause :=
  clause 12402 "@12402" "d8e1e0d759474d7d" [] (reason := "档位名称")

-- 表头 · 包内积分
def paragraph_12407 : Clause :=
  clause 12407 "@12407" "bdc638b718444d75" [] (reason := "包内积分")

-- 表头 · 美元基准价格
def paragraph_12424 : Clause :=
  clause 12424 "@12424" "b57da03f0991f1a0" [] (reason := "美元基准价格")

-- 档位 · 双方对应的效果为首档轻量
def paragraph_12445 : Clause :=
  clause 12445 "@12445" "749d3ce8db1ff87f" [
    express .parties .effect .provider [.«首档轻量»]] (sources := [12402])

-- 积分 · 双方对应的效果为轻量两千积分
def paragraph_12457 : Clause :=
  clause 12457 "@12457" "50ba4b24f15e2713" [
    express .parties .effect .provider [.«轻量两千积分»]] (sources := [12407, 12445])

-- 价格 · 双方对应的效果为轻量基准十四美元九十九美分
def paragraph_12471 : Clause :=
  clause 12471 "@12471" "860530f068178329" [
    express .parties .effect .provider [.«轻量基准十四美元九十九美分»]] (sources := [12424, 12445])

-- 档位 · 双方对应的效果为第二档热门
def paragraph_12481 : Clause :=
  clause 12481 "@12481" "b8b045dd89e552b2" [
    express .parties .effect .provider [.«第二档热门»]] (sources := [12402])

-- 积分 · 双方对应的效果为热门五千积分
def paragraph_12495 : Clause :=
  clause 12495 "@12495" "079cb3aa1db2318a" [
    express .parties .effect .provider [.«热门五千积分»]] (sources := [12407, 12481])

-- 价格 · 双方对应的效果为热门基准三十四美元九十九美分
def paragraph_12509 : Clause :=
  clause 12509 "@12509" "5542e8810111bbbb" [
    express .parties .effect .provider [.«热门基准三十四美元九十九美分»]] (sources := [12424, 12481])

-- 档位 · 双方对应的效果为第三档更高需求
def paragraph_12519 : Clause :=
  clause 12519 "@12519" "e035a9a5219b6722" [
    express .parties .effect .provider [.«第三档更高需求»]] (sources := [12402])

-- 积分 · 双方对应的效果为更高需求一万五千积分
def paragraph_12531 : Clause :=
  clause 12531 "@12531" "c56712ac7cd2e3dc" [
    express .parties .effect .provider [.«更高需求一万五千积分»]] (sources := [12407, 12519])

-- 价格 · 双方对应的效果为更高基准八十九美元九十九美分
def paragraph_12546 : Clause :=
  clause 12546 "@12546" "f6f4e6fe659684bd" [
    express .parties .effect .provider [.«更高基准八十九美元九十九美分»]] (sources := [12424, 12519])

def agreement : Agreement where
  version := "alibaba-accio-subscription-us-990a2126ab2f0265"
  operator := "Accio Global Technology Pte. Ltd."
  clauses := [
    paragraph_74, paragraph_354, paragraph_515, paragraph_764,
    paragraph_1151, paragraph_1533, paragraph_1747, paragraph_2607,
    paragraph_3099, paragraph_3702, paragraph_4395, paragraph_4700,
    paragraph_5271, paragraph_5927, paragraph_6360, paragraph_6540,
    paragraph_7267, paragraph_7887, paragraph_8341, paragraph_8543,
    paragraph_9378, paragraph_9534, paragraph_9678, paragraph_9786,
    paragraph_9833, paragraph_9886, paragraph_10068, paragraph_10231,
    paragraph_10579, paragraph_10699, paragraph_10859, paragraph_10970,
    paragraph_11277, paragraph_11597, paragraph_11851, paragraph_12175,
    paragraph_12402, paragraph_12407, paragraph_12424, paragraph_12445,
    paragraph_12457, paragraph_12471, paragraph_12481, paragraph_12495,
    paragraph_12509, paragraph_12519, paragraph_12531, paragraph_12546]

end Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126
