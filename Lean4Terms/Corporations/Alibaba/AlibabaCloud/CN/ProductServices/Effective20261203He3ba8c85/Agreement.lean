import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85

open Lean4Terms.Agreements

-- 更新 · 版本更新日为二〇二六年十一月二十六日
def paragraph_37 : Clause :=
  clause 37 "@37" "9cfa17bd38f7d1e0" [] (reason := "版本更新日为二〇二六年十一月二十六日")

-- 生效 · 版本生效日为二〇二六年十二月三日
def paragraph_56 : Clause :=
  clause 56 "@56" "7cda9ac1d7eda261" [] (reason := "版本生效日为二〇二六年十二月三日")

-- 邀约 · 签约入口将阿里云计算有限公司简称为阿里云，具体提供者另核
def paragraph_79 : Clause :=
  clause 79 "@79" "1ae2b17d16c4e2fb" [] (reason := "签约入口将阿里云计算有限公司简称为阿里云，具体提供者另核")

-- 提示 · 用户应同意前认真阅读通用及专用条款并重点阅读重大事项
def paragraph_149 : Clause :=
  clause 149 "@149" "b4fdd0b94a0cb5ac" [
    express .user .duty .provider [.«同意前认真阅读通用及专用条款并重点阅读重大事项»],
    express .provider .effect .user [.«加粗下划线标识重大影响条款»],
    express .user .permission .provider [.«联系咨询»] { required := [.«有疑问»] }]

-- 成立 · 阅读勾选点击同意或以实际使用等方式接受时，用户对应的效果为充分阅读理解接受全部内容
def paragraph_330 : Clause :=
  clause 330 "1.1" "d524835257d89e2e" [
    express .user .effect .provider [.«充分阅读理解接受全部内容»]
      { alternatives := [.«阅读勾选点击同意», .«以实际使用等方式接受»] },
    express .parties .effect .provider [.«自确认或其他接受日起成立»]
      { alternatives := [.«点击注册确认或同意», .«以实际使用等方式接受»] }]

-- 拒绝 · 不同意任一条款时，用户不得签约或实际使用
def paragraph_452 : Clause :=
  clause 452 "1.1@452" "74e4829efd104871" [
    express .user .ban .provider [.«签约或实际使用»] { required := [.«不同意任一条款»] }]

-- 接口 · 经API或类似集成开通，排除另有约定时，用户应遵守本协议
def paragraph_499 : Clause :=
  clause 499 "1.2" "4bca2ebdde34afeb" [
    express .user .duty .provider [.«遵守本协议»]
      { required := [.«经API或类似集成开通»],
        excluded := [.«另有约定»] },
    express .user .advice .provider [.«不定期或接通知后登录官网查更新»] { required := [.«经API或类似集成开通»] }]

-- 主体 · 列举阿里云计算、北京公司、通义云启及其他服务关联方
def paragraph_623 : Clause :=
  clause 623 "@623" "9d79b4df1e99dd71" [] (reason := "列举阿里云计算、北京公司、通义云启及其他服务关联方")

-- 主体 · 平台可能独立或与关联方共同或由其独立供给
def paragraph_692 : Clause :=
  clause 692 "2.1.1" "3b7fd09c688adf1a" [
    express .provider .possibility .user [.«独立或与关联方共同或由其独立供给»],
    express .parties .effect .provider [.«以专用说明或购买页所示提供者为准»]] (needs := ["产品购买页"])

-- 渠道 · 平台可能仅提供销售渠道
def paragraph_801 : Clause :=
  clause 801 "2.1.2" "5f72543b4ca1411d" [
    express .provider .possibility .user [.«仅提供销售渠道»],
    express .external .duty .user [.«签约供给并承担产品服务责任»] { required := [.«合作伙伴单独供给»] },
    express .parties .effect .provider [.«按下单或开通页协议»] { required := [.«合作伙伴单独供给»] },
    express .user .duty .provider [.«遵守特别约定»]
      { required := [.«提供方有特别条款»] }]
    (needs := ["下单开通页服务协议"])

-- 组成 · 双方对应的效果为纳入已发及未来业务规则和服务等级协议并与正文同效
def paragraph_972 : Clause :=
  clause 972 "@972" "7a1417c8fc889db3" [
    express .parties .effect .provider [.«纳入已发及未来业务规则和服务等级协议并与正文同效»],
    express .user .permission .provider [.«官网查阅规则与服务等级协议»]] (needs := ["官网业务规则", "产品服务等级协议"])

-- 对象 · 官网或客户端展示且用户申请订购且平台同意提供时，双方对应的效果为以实际提供的服务为准
def paragraph_1134 : Clause :=
  clause 1134 "@1134" "63c2faf8c282c50f" [
    express .parties .effect .provider [.«以实际提供的服务为准»]
      { required := [.«官网或客户端展示», .«用户申请订购», .«平台同意提供»] }]

-- 开通 · 用户可自行选购
def paragraph_1244 : Clause :=
  clause 1244 "3.2.1" "235e0f44b80e17eb" [
    express .user .permission .provider [.«自行选购»],
    express .user .permission .provider [.«按指定方式申请使用»] { required := [.«提供公测»] },
    express .user .duty .provider [.«遵守服务使用限制和法律及使用安全规则»]
      { required := [.«使用云服务»] }]
    (needs := ["服务使用规则", "安全管控规则"])

-- 说明 · 用户应使用前阅读遵守理解指引及后果、使用中依指引操作
def paragraph_1394 : Clause :=
  clause 1394 "3.2.2" "60b3f45fc1e8a707" [
    express .user .duty .provider [.«使用前阅读遵守理解指引及后果», .«使用中依指引操作»],
    express .user .liability .provider [.«违规操作后果»] { required := [.«违反指引致后果»] },
    express .provider .disclaimer .user [.«违规操作后果»] { required := [.«违反指引致后果»] },
    express .user .advice .provider [.«谨慎操作»]] (needs := ["页面说明及技术文档"])

-- 对接 · 经API或类似集成开通时，用户应定期或购买前查阅更新并确保知晓含义
def paragraph_1554 : Clause :=
  clause 1554 "3.2.3" "893fb97e422c69f9" [
    express .user .duty .provider [.«定期或购买前查阅更新并确保知晓含义»]
      { required := [.«经API或类似集成开通»] }] (sources := [1394])

-- 角色 · 控制台搜索展示或账单展示时，平台可创建服务关联角色访问云产品获取管理元数据
def paragraph_1654 : Clause :=
  clause 1654 "3.2.4" "bd0a9d888e2a141a" [
    express .provider .permission .user [.«创建服务关联角色访问云产品获取管理元数据»]
      { alternatives := [.«控制台搜索展示», .«账单展示»] }]
    (needs := ["资源中心服务关联角色"])

-- 支持 · 服务期内时，平台应提供售后支持
def paragraph_1848 : Clause :=
  clause 1848 "@1848" "b9f6a5b4b567ce96" [
    express .provider .duty .user [.«提供售后支持»] { required := [.«服务期内»] }]

-- 咨询 · 服务期内时，平台应全天候电话和在线工单咨询解答
def paragraph_1869 : Clause :=
  clause 1869 "3.3.1" "f0643d49dcfc59bf" [
    express .provider .duty .user [.«全天候电话和在线工单咨询解答»] { required := [.«服务期内»] }] (sources := [1848])

-- 故障 · 出现故障时，用户应在线工单报障
def paragraph_1913 : Clause :=
  clause 1913 "3.3.2" "7e18c2acf65ba0ba" [
    express .user .duty .provider [.«在线工单报障»] { required := [.«出现故障»] },
    express .provider .duty .user [.«及时提供故障支持»]
      { required := [.«服务期内», .«非人为操作故障»],
        excluded := [.«本人原因», .«不可抗力», .«平台不可控事由»] }] (sources := [1848])

-- 付费 · 服务期内时，用户可获取其他付费售后
def paragraph_2008 : Clause :=
  clause 2008 "3.3.3" "5669b96963347c3e" [
    express .user .permission .provider [.«获取其他付费售后»]
      { required := [.«服务期内»] }] (sources := [1848])
    (needs := ["收费售后页面"])

-- 开通 · 先付费且已付款时，平台对应的效果为付款后即开通
def paragraph_2090 : Clause :=
  clause 2090 "3.4.1(1)" "cc16d619668175b3" [
    express .provider .effect .user [.«付款后即开通»] { required := [.«先付费», .«已付款»] },
    express .user .effect .provider [.«取得密钥口令即可使用»] { required := [.«先付费», .«已开通», .«已获登录凭据»] },
    express .parties .effect .provider [.«期限自开通而非收到凭据起算»] { required := [.«先付费», .«已开通»] }]

-- 期限 · 先付费且固定期限时，双方对应的效果为至订购期限届满
def paragraph_2175 : Clause :=
  clause 2175 "3.4.1(2)" "877c1f1c643317ca" [
    express .parties .effect .provider [.«至订购期限届满»] { required := [.«先付费», .«固定期限»] },
    express .parties .effect .provider [.«期限至到期或用完先到者»] { required := [.«先付费», .«资源包»] },
    express .provider .power .user [.«依页面订单恢复官网价或收违约金或退订退款手续费»]
      { required := [.«先付费», .«期满前无理由擅自退订»] }]
    (needs := ["官网展示页及订单"])

-- 作废 · 资源包时，用户应期限内用完资源包
def paragraph_2366 : Clause :=
  clause 2366 "3.4.1(3)" "94ca756e860bdc0a" [
    express .user .duty .provider [.«期限内用完资源包»] { required := [.«资源包»] },
    express .provider .effect .user [.«未用部分作废且不予替代补充»] { required := [.«资源包到期», .«有未用数量»] }]

-- 转付 · 订购资源包时，平台对应的效果为优先消耗资源包
def paragraph_2438 : Clause :=
  clause 2438 "3.4.1(4)" "1d3b42e07a28b23e" [
    express .provider .effect .user [.«优先消耗资源包»] { required := [.«订购资源包»] },
    express .provider .effect .user [.«转后付费持续计费并扣款»]
      { required := [.«继续使用», .«有后付费服务»],
        excluded := [.«法定例外», .«双方另约», .«续订资源包»],
        alternatives := [.«资源包用尽», .«资源包到期»] }]

-- 余额 · 后付费且已开通，排除另有约定或其他应付款未结清时，用户可开通即用
def paragraph_2588 : Clause :=
  clause 2588 "@2588" "ca92cb8cc8c70fec" [
    express .user .permission .provider [.«开通即用»]
      { required := [.«后付费», .«已开通»],
        excluded := [.«另有约定», .«其他应付款未结清»] },
    express .user .duty .provider [.«保持余额足够至终止条件出现»] { required := [.«后付费»] }]

-- 维护 · 改善体验完善内容时，平台有权升级巡检维护
def paragraph_2671 : Clause :=
  clause 2671 "3.4.3" "5f7d6fe6e7bc5c70" [
    express .provider .power .user [.«升级巡检维护»] { required := [.«改善体验完善内容»] },
    express .provider .possibility .user [.«短时中断或暂停»]
      { required := [.«升级巡检维护»],
        excluded := [.«影响正常使用»] },
    express .provider .disclaimer .user [.«短时中断或暂停责任»]
      { required := [.«升级巡检维护», .«短时中断或暂停»],
        excluded := [.«影响正常使用»] },
    express .provider .duty .user [.«合理时间提前通知»] { required := [.«升级巡检维护», .«将有短时中断或暂停»] }]

-- 提前 · 总句写提前终止，下列权力项保留触发即终与行使后终两种衔接读法
def paragraph_2812 : Clause :=
  clause 2812 "3.4.4" "87b6d81bb7455cfe" [
    express .parties .effect .provider [.«服务期限提前终止»]
      { required := [.«具备列明提前终止事由»] } (reading := .cloudTrigger),
    express .parties .effect .provider [.«服务期限提前终止»]
      { required := [.«具备列明提前终止事由», .«已达相应终止条件或行权»] } (reading := .cloudExercise)]

-- 合意 · 协商一致提前终止时，双方对应的效果为服务期限提前终止
def paragraph_2839 : Clause :=
  clause 2839 "3.4.4(1)" "27ca0c31625b0175" [
    express .parties .effect .provider [.«服务期限提前终止»]
      { required := [.«协商一致提前终止»] }] (sources := [2812])

-- 违约 · 严重违反协议时，平台有权提前终止服务直至清除全部数据
def paragraph_2856 : Clause :=
  clause 2856 "3.4.4(2)" "b8e66d49ad82226c" [
    express .provider .power .user [.«提前终止服务直至清除全部数据»] { required := [.«严重违反协议»] },
    express .parties .effect .provider [.«服务期限提前终止»]
      { required := [.«严重违反协议»] } (reading := .cloudTrigger),
    express .parties .effect .provider [.«服务期限提前终止»]
      { required := [.«严重违反协议», .«已决定提前终止»] } (reading := .cloudExercise)] (sources := [2812])

-- 风险 · 网站遭网络危害，危及平台或其他网络服务器或影响网络通畅联系时，平台有权暂停或终止服务
def paragraph_2929 : Clause :=
  clause 2929 "3.4.4(3)" "79d8ac29158933df" [
    express .provider .power .user [.«暂停或终止服务»]
      { required := [.«网站遭网络危害»],
        alternatives := [.«危及平台或其他网络服务器», .«影响网络通畅联系»] },
    express .provider .duty .user [.«按实供月份不足月按日结算»] { required := [.«因此网络危害终止»] },
    express .provider .duty .user [.«退还余款»]
      { required := [.«因此网络危害终止», .«有余款»] }] (sources := [2812])

-- 障碍 · 不可控事由不能供给或续供导致任一方违法违规时，双方对应的效果为服务期限提前终止
def paragraph_3213 : Clause :=
  clause 3213 "3.4.4(4)" "56d2d62e54bc3843" [
    express .parties .effect .provider [.«服务期限提前终止»]
      { alternatives := [.«不可控事由不能供给», .«续供导致任一方违法违规»] }] (sources := [2812])

-- 停供 · 平台有权不时修改或终止服务
def paragraph_3278 : Clause :=
  clause 3278 "3.4.4(5)" "7f09bd5373ea177a" [
    express .provider .power .user [.«不时修改或终止服务»],
    express .provider .duty .user [.«提前三十日公告站内或其他书面通知»] { required := [.«将终止正在使用的服务或功能»] },
    express .provider .duty .user [.«未消费预付款退回云账号»] { required := [.«已终止正在使用的服务或功能», .«有未消费预付款»] },
    express .user .effect .provider [.«其他服务仍须遵约»]
      { required := [.«部分产品或功能终止»] }] (sources := [2812])

-- 升级 · 技术或体系升级或策略调整或配合国家重大技术或政策法规变化时，平台无须永久提供某服务
def paragraph_3445 : Clause :=
  clause 3445 "3.4.5" "8e58c4a35a0e1cd6" [
    express .provider .noDuty .user [.«永久提供某服务»]
      { alternatives := [.«技术或体系升级», .«策略调整», .«配合国家重大技术或政策法规变化»] },
    express .provider .power .user [.«变更服务形式规格价格或计费等»]
      { alternatives := [.«技术或体系升级», .«策略调整», .«配合国家重大技术或政策法规变化»] },
    express .provider .effort .user [.«以公告站内信邮件短信等提前通知»] { required := [.«将因升级策略或政策等变更或终止»] }]

-- 公示 · 平台应订购页公示费用
def paragraph_3616 : Clause :=
  clause 3616 "4.1" "98c2074c9b2740a4" [
    express .provider .duty .user [.«订购页公示费用»],
    express .user .permission .provider [.«选择具体服务并按列价支付», .«选择预付或后付»]]

-- 订单 · 先付费时，平台对应的效果为付款后才开始供给
def paragraph_3688 : Clause :=
  clause 3688 "4.2.1" "ca17a389bf7c9897" [
    express .provider .effect .user [.«付款后才开始供给»] { required := [.«先付费»] },
    express .provider .effect .user [.«保留订单七日»] { required := [.«先付费»], excluded := [.«下单立即付费»] },
    express .parties .effect .provider [.«订单及服务合意失效»]
      { required := [.«先付费», .«下单未立即付费»],
        alternatives := [.«七日届满仍未付费», .«七日内售罄»] }]

-- 续费 · “至少”与“前七日内”的界限分别建模
def paragraph_3788 : Clause :=
  clause 3788 "4.2.2" "1b8a2c9b1472721f" [
    express .user .duty .provider [.«至少提前七日支付续费»]
      { required := [.«双方愿意续期», .«先付费»] } (reading := .renewBySeventh),
    express .user .duty .provider [.«到期前七日内支付续费»]
      { required := [.«双方愿意续期», .«先付费»] } (reading := .renewWithinSeven)]

-- 后付 · 后付费时，用户可先使用后付费
def paragraph_3850 : Clause :=
  clause 3850 "@3850" "e91bae5ebce2e3e5" [
    express .user .permission .provider [.«先使用后付费»] { required := [.«后付费»] },
    express .parties .effect .provider [.«按页面当时有效计费模式标准扣费»]
      { required := [.«后付费»] }]
    (needs := ["后付费计费页"])

-- 优惠 · 平台可能不定期推出优惠活动或政策
def paragraph_3907 : Clause :=
  clause 3907 "4.4" "25bc7985043b65fd" [
    express .provider .possibility .user [.«不定期推出优惠活动或政策»]]

-- 赠项 · 赠送服务项目或优惠活动时，双方对应的效果为正常价外一次特别优惠且不可折价抵价
def paragraph_4021 : Clause :=
  clause 4021 "4.4.1" "7af45583f74402bd" [
    express .parties .effect .provider [.«正常价外一次特别优惠且不可折价抵价»]
      { alternatives := [.«赠送服务项目», .«优惠活动»] }] (sources := [3907])

-- 追收 · 时长或用量承诺优惠且无理由擅自退订时，平台有权依展示或订单恢复原价收违约金手续费或已用券等值款可并用
def paragraph_4103 : Clause :=
  clause 4103 "4.4.2" "420a582bb37ae99c" [
    express .provider .power .user [.«依展示或订单恢复原价收违约金手续费或已用券等值款可并用»]
      { required := [.«时长或用量承诺优惠», .«无理由擅自退订»] }] (sources := [3907])
    (needs := ["官网展示页及订单"])

-- 叠加 · 排除产品服务明确另约或双方书面明确另约时，用户不得叠加使用多项优惠
def paragraph_4244 : Clause :=
  clause 4244 "4.4.3" "349cab6046d397ce" [
    express .user .ban .provider [.«叠加使用多项优惠»]
      { excluded := [.«产品服务明确另约», .«双方书面明确另约»] }] (sources := [3907])

-- 保密 · 享受优惠时，用户应对所享优惠保密
def paragraph_4307 : Clause :=
  clause 4307 "4.4.4" "3cdabbe5ae2a66a7" [
    express .user .duty .provider [.«对所享优惠保密»] { required := [.«享受优惠»] },
    express .provider .power .user [.«取消优惠», .«决定是否暂停或终止服务»]
      { required := [.«发现违反优惠保密义务»] }] (sources := [3907])

-- 预览 · 平台可能以邀测公测等免费或限额免费供给、日后收费
def paragraph_4388 : Clause :=
  clause 4388 "4.5" "e0c4c19566b1facb" [
    express .provider .possibility .user [.«以邀测公测等免费或限额免费供给», .«日后收费»],
    express .user .noDuty .provider [.«支付相应产品服务费用»] { alternatives := [.«免费期内», .«免费额度内»] },
    express .provider .duty .user [.«提前十自然日公告或站内等公布政策规范»] { required := [.«原免费服务转收费»] },
    express .user .duty .provider [.«按届时有效政策支付后续费用»] { required := [.«收费期开始后仍使用»] },
    express .user .duty .provider [.«同步遵守预览版条款»]
      { alternatives := [.«使用标为邀测的产品», .«使用标为公测的产品»] }]
    (needs := ["阿里云预览版产品使用条款"])

-- 调价 · 平台有权调整付费服务价格
def paragraph_4651 : Clause :=
  clause 4651 "4.6" "8db4ca3ade3d2708" [
    express .provider .power .user [.«调整付费服务价格»],
    express .provider .duty .user [.«提前三十日合理通知»] { required := [.«调整付费服务价格»] },
    express .user .effect .provider [.«已购服务不受影响»] { required := [.«调价前已购»] },
    express .user .duty .provider [.«接受新价才可续购»] { required := [.«新价生效后继续购买»] },
    express .user .permission .provider [.«停止购买»] { excluded := [.«接受新价»] }]

-- 付款 · 用户被建议采用支持的付款方式
def paragraph_4763 : Clause :=
  clause 4763 "4.7" "6a2b73b13c483afb" [
    express .user .advice .provider [.«采用支持的付款方式»],
    express .user .duty .provider [.«付款人与注册或实名名称一致»],
    express .user .liability .provider [.«相应后果»] { required := [.«主体不一致致金融合规风险»] }]

-- 账单 · 平台可能依约及采购情况结算发账单
def paragraph_4844 : Clause :=
  clause 4844 "4.8" "132d52d6d2c8b561" [
    express .provider .possibility .user [.«依约及采购情况结算发账单»],
    express .user .duty .provider [.«收到账单后五工作日内提出异议»]
      { required := [.«对账单有异议»],
        excluded := [.«另有约定»] },
    express .user .effect .provider [.«视为无异议»] { required := [.«逾期未提出»], excluded := [.«另有约定»] },
    express .parties .duty .provider [.«友好协商»] { required := [.«按期异议»] },
    express .user .duty .provider [.«先付无异议部分»] { required := [.«账单协商期间»] },
    express .parties .effect .provider [.«以平台系统数据为准»]
      { required := [.«账单协商不成»],
        excluded := [.«用户有充分依据»] }]

-- 自动 · 支持自动续费时，用户可设置自动续费
def paragraph_5020 : Clause :=
  clause 5020 "4.9" "d60b4924ed417ff9" [
    express .user .permission .provider [.«设置自动续费»] { required := [.«支持自动续费»] },
    express .provider .effect .user [.«自动扣下一续费周期费用»]
      { required := [.«已设自动续费», .«服务到期», .«可用余额足够»] },
    express .parties .effect .provider [.«自动续费按扣费时价格»]
      { required := [.«自动续费扣款»],
        excluded := [.«另有明确约定»] }]

-- 开票 · 平台应依法开合规增值税发票
def paragraph_5143 : Clause :=
  clause 5143 "4.10" "1b45690cdb24f678" [
    express .provider .duty .user [.«依法开合规增值税发票»],
    express .user .duty .provider [.«退回发票或提供红字专票必要资料»] { required := [.«需重开或开红字票»] }]

-- 当月 · 当月退票，排除已税务认证抵扣时，用户对应的效果为退票即可
def paragraph_5257 : Clause :=
  clause 5257 "4.10.1" "fbfd7607c113cd5a" [
    express .user .effect .provider [.«退票即可»]
      { required := [.«当月退票»],
        excluded := [.«已税务认证抵扣»] }] (sources := [5143])

-- 资料 · 退票，已税务认证抵扣或超过开票当月时，用户应提供红字发票必要资料
def paragraph_5300 : Clause :=
  clause 5300 "4.10.2" "ecb1dc93dfc9a1d9" [
    express .user .duty .provider [.«提供红字发票必要资料»]
      { required := [.«退票»],
        alternatives := [.«已税务认证抵扣», .«超过开票当月»] }] (sources := [5143])

-- 未交 · 尚未开票或已开未交付时，用户无须提供发票资料
def paragraph_5379 : Clause :=
  clause 5379 "4.10.3" "7731cc1df44c737a" [
    express .user .noDuty .provider [.«提供发票资料»]
      { alternatives := [.«尚未开票», .«已开未交付»] }] (sources := [5143])

-- 重开 · 满足并完成相应开票操作时，用户可按实际付款应付款申请重开
def paragraph_5425 : Clause :=
  clause 5425 "4.10.3@5425" "909ba3daebcb39fa" [
    express .user .permission .provider [.«按实际付款应付款申请重开»] { required := [.«满足并完成相应开票操作»] },
    express .parties .effect .provider [.«办理相应退款»] { required := [.«满足并完成相应开票操作»] },
    express .user .effect .provider [.«无法重开退款»] { excluded := [.«满足并完成相应开票操作»] },
    express .provider .disclaimer .user [.«无法重开退款责任»]
      { excluded := [.«满足并完成相应开票操作»] }] (sources := [5143, 5257, 5300, 5379])

-- 欠费 · 用户应及时足额付款
def paragraph_5517 : Clause :=
  clause 5517 "5.1" "2bea86ac1b3a359b" [
    express .user .duty .provider [.«及时足额付款»],
    express .provider .possibility .user [.«合理提示或催告»] { required := [.«欠费»] }]

-- 停服 · 未依约付清时，平台有权拒绝或终止服务或技术支持
def paragraph_5566 : Clause :=
  clause 5566 "5.2" "f0e64b6697c99ea7" [
    express .provider .power .user [.«拒绝或终止服务或技术支持»] { required := [.«未依约付清»] },
    express .provider .duty .user [.«必要通知»] { required := [.«因未付清终止服务或技术支持»] },
    express .provider .power .user [.«请求按日万分之五违约金并追究其他责任»] { required := [.«欠费»] }]

-- 到期 · 未按时付费且平台或关联方负有到期债务时，相关主体有权暂停支付到期债务
def paragraph_5695 : Clause :=
  clause 5695 "5.3" "eb967c8e50eec102" [
    express .group .power .user [.«暂停支付到期债务»] { required := [.«未按时付费», .«平台或关联方负有到期债务»] },
    express .group .power .user [.«以到期债务直接抵应付费用»]
      { required := [.«未按时付费», .«平台或关联方负有到期债务», .«已书面通知用户»] },
    express .user .liability .provider [.«未清偿部分责任»] { required := [.«抵销后仍有未清偿»] }]

-- 合并 · 同人多云账号时，双方对应的效果为各账号独立计费
def paragraph_5813 : Clause :=
  clause 5813 "5.4" "49444c509cd824e6" [
    express .parties .effect .provider [.«各账号独立计费»] { required := [.«同人多云账号»] },
    express .provider .possibility .user [.«不影响尚未欠费账号»] { required := [.«同人多云账号», .«部分账号欠费»] },
    express .provider .power .user [.«合并处置所有账号费用», .«以预缴未耗资金抵其他账号欠费及应付款»]
      { required := [.«同人多云账号», .«部分账号欠费»] },
    express .provider .power .user [.«拒绝和终止全部账号服务»] { required := [.«同人多云账号», .«合计资金不足抵欠费及其他应付款»] }]

-- 缓冲 · 因欠费终止服务或技术支持且有业务数据，排除法规明确规定或主管部门要求或双方另约时，平台应仅在产品约定缓冲期存储业务数据
def paragraph_6012 : Clause :=
  clause 6012 "5.5" "17145a2b05111558" [
    express .provider .duty .user [.«仅在产品约定缓冲期存储业务数据»]
      { required := [.«因欠费终止服务或技术支持», .«有业务数据»],
        excluded := [.«法规明确规定», .«主管部门要求», .«双方另约»] },
    express .provider .effect .user [.«删除全部业务数据及缓存备份»]
      { required := [.«因欠费终止服务或技术支持», .«有业务数据», .«缓冲期届满»],
        excluded := [.«法规明确规定», .«主管部门要求», .«双方另约»] }]
    (needs := ["产品专用条款及文档"])

-- 恢复 · 业务数据已删除时，双方对应的效果为删除后不可恢复
def paragraph_6181 : Clause :=
  clause 6181 "5.6" "03c3424a8f3ef1f0" [
    express .parties .effect .provider [.«删除后不可恢复»] { required := [.«业务数据已删除»] },
    express .user .liability .provider [.«删除后果和责任»] { required := [.«业务数据已删除»] },
    express .provider .noDuty .user [.«继续保留导出或返还业务数据»]
      { required := [.«业务数据已删除»] }] (sources := [6012])

-- 边界 · 用户应落实网络数据与隐私管理要求、运营管理所建网络应用及系统上层、按需选择配置使用云产品
def paragraph_6269 : Clause :=
  clause 6269 "6.1" "2ac9990706106f18" [
    express .user .duty .provider [.«落实网络数据与隐私管理要求», .«运营管理所建网络应用及系统上层», .«按需选择配置使用云产品»],
    express .provider .duty .user [.«负责底层及平台提供软件运维»],
    express .user .advice .provider [.«谨慎自行升级系统»],
    express .user .possibility .provider [.«自行升级造成宕机»] { required := [.«自行升级操作系统»] }]

-- 风险 · 用户应制定云上安全策略并配置防范监测处置
def paragraph_6600 : Clause :=
  clause 6600 "6.2" "04b87355538d6208" [
    express .user .duty .provider [.«制定云上安全策略并配置防范监测处置»],
    express .provider .possibility .user [.«依约告知安全风险»] { alternatives := [.«掌握风险信息», .«收到监管指令»] },
    express .user .duty .provider [.«及时处置安全风险»] { required := [.«收到风险告知»] }]

-- 配置 · 用户应查阅文档并按自身安全合规要求配置
def paragraph_6753 : Clause :=
  clause 6753 "6.3" "4b3fee903b98b1b3" [
    express .user .duty .provider [.«查阅文档并按自身安全合规要求配置»],
    express .user .permission .provider [.«自购安全服务»],
    express .provider .duty .user [.«依所购安全服务协议规则保护»] { required := [.«购买安全服务»] },
    express .user .duty .provider [.«评估保护是否符合自身需要»]
      { required := [.«购买安全服务»] }]
    (needs := ["安全产品协议及规则"])

-- 履约 · 订购成功时，用户可请求依约及服务说明技术规范等提供服务
def paragraph_6984 : Clause :=
  clause 6984 "7.1.1" "9ddf5118c7371be4" [
    express .user .claim .provider [.«依约及服务说明技术规范等提供服务»] { required := [.«订购成功»] }]

-- 售后 · 订购服务时，用户可享受免费售后
def paragraph_7049 : Clause :=
  clause 7049 "7.1.2" "578b05a496db50f0" [
    express .user .permission .provider [.«享受免费售后»] { required := [.«订购服务»] },
    express .provider .effect .user [.«另供付费技术服务»]]

-- 支付 · 用户应按网站提示和本协议付服务费
def paragraph_7100 : Clause :=
  clause 7100 "7.1.3" "c49faa058dd07b8a" [
    express .user .duty .provider [.«按网站提示和本协议付服务费»]]

-- 凭据 · 用户应保障数据口令密码完整保密
def paragraph_7140 : Clause :=
  clause 7140 "7.1.4" "10eb137de98f2031" [
    express .user .duty .provider [.«保障数据口令密码完整保密»],
    express .user .liability .provider [.«遗失或泄露损失后果»] { required := [.«维护或保密不当致遗失泄露»] }]

-- 日志 · 自有网站时，用户应依法留存含发布信息时间地址域名的网站访问日志
def paragraph_7247 : Clause :=
  clause 7247 "7.1.5" "a2520886dee87080" [
    express .user .duty .provider [.«依法留存含发布信息时间地址域名的网站访问日志»] { required := [.«自有网站»] },
    express .user .duty .authority [.«配合提供日志»] { required := [.«国家机关依法查询»] },
    express .user .liability .provider [.«相应法律责任»] { required := [.«未按规定留存记录»] }]

-- 备份 · 用户应负责数据备份及操作
def paragraph_7374 : Clause :=
  clause 7374 "7.1.6" "0c0b53e76916bed3" [
    express .user .duty .provider [.«负责数据备份及操作»],
    express .provider .possibility .user [.«配置备份功能工具»],
    express .provider .noDuty .user [.«配置备份功能工具»] { excluded := [.«特别约定»] }] (needs := ["具体服务约定"])

-- 来源 · 用户应对业务数据来源内容负责
def paragraph_7475 : Clause :=
  clause 7475 "7.1.7" "5431befd78a04a5e" [
    express .user .duty .provider [.«对业务数据来源内容负责»],
    express .user .advice .provider [.«慎判合法性»],
    express .user .liability .provider [.«相应结果责任»] { required := [.«业务数据内容违反规定政策»] }]

-- 保证 · 引出合法性与授权的并列要求
def paragraph_7568 : Clause :=
  clause 7568 "7.1.8" "54ad572a86900b74" [] (reason := "引出合法性与授权的并列要求")

-- 合法 · 用户应确保业务数据获取使用处理传输等合法
def paragraph_7581 : Clause :=
  clause 7581 "7.1.8(1)" "36a68dad03a9b6f6" [
    express .user .duty .provider [.«确保业务数据获取使用处理传输等合法»]] (sources := [7568])

-- 授权 · 用户应确保处理有合法有效充分必要授权且不侵权、审查数据与处理是否合规并承担全部责任
def paragraph_7628 : Clause :=
  clause 7628 "7.1.8(2)" "9a33c66ba0fed2ae" [
    express .user .duty .provider [.«确保处理有合法有效充分必要授权且不侵权», .«审查数据与处理是否合规并承担全部责任»],
    express .provider .disclaimer .user [.«数据或处理违反前述约定的责任»]
      { required := [.«数据或处理违反前述约定»] }] (sources := [7568])

-- 秘密 · 用户应保守国家秘密遵守保密规定
def paragraph_7773 : Clause :=
  clause 7773 "7.1.9" "6992d2a2180d71c2" [
    express .user .duty .provider [.«保守国家秘密遵守保密规定»],
    express .user .ban .provider [.«危害国家秘密安全»]]

-- 操作 · 用户应阅读遵守说明规范及操作指引
def paragraph_7869 : Clause :=
  clause 7869 "7.1.10" "f2d59c354160c53c" [
    express .user .duty .provider [.«阅读遵守说明规范及操作指引»],
    express .user .liability .provider [.«违规操作后果»] { required := [.«违反指引致后果»] },
    express .user .advice .provider [.«谨慎操作»]]

-- 许可 · 用户应遵守适用法规政策标准
def paragraph_7991 : Clause :=
  clause 7991 "7.1.11" "16ffdaba5c5393c3" [
    express .user .duty .provider [.«遵守适用法规政策标准»],
    express .user .duty .provider [.«及时获得许可批准»] { required := [.«活动需许可或批准»] }]

-- 代购 · 用户对应的效果为原则上仅限自用
def paragraph_8086 : Clause :=
  clause 8086 "7.1.12" "af082c29a777fb50" [
    express .user .effect .provider [.«原则上仅限自用»],
    express .user .duty .provider [.«事先告知并要求第三方遵约»]
      { required := [.«平台同意或认可»],
        alternatives := [.«代第三方购买», .«交第三方实际使用»] },
    express .external .effect .provider [.«受协议约束»]
      { required := [.«平台同意或认可»],
        alternatives := [.«代第三方购买», .«交第三方实际使用»] },
    express .user .liability .provider [.«对第三方一切行为后果连带担责即使平台知悉»]
      { required := [.«平台同意或认可»],
        alternatives := [.«代第三方购买», .«交第三方实际使用»] }]

-- 供给 · 平台应依约提供服务
def paragraph_8290 : Clause :=
  clause 8290 "7.2.1" "ed9b9f3d00dd08e0" [
    express .provider .duty .user [.«依约提供服务»]]

-- 运维 · 平台应负责底层及平台提供软件运维
def paragraph_8311 : Clause :=
  clause 8311 "7.2.2" "1d78f87f31303152" [
    express .provider .duty .user [.«负责底层及平台提供软件运维»],
    express .user .duty .provider [.«负责系统以上部分»],
    express .user .advice .provider [.«谨慎自行升级系统»],
    express .user .possibility .provider [.«自行升级造成宕机»] { required := [.«自行升级操作系统»] }]

-- 瑕疵 · 平台无须保证服务无瑕或绝对安全
def paragraph_8438 : Clause :=
  clause 8438 "7.2.3" "e805d3ef9d205921" [
    express .provider .noDuty .user [.«保证服务无瑕或绝对安全»],
    express .provider .duty .user [.«不断提升服务质量水平»],
    express .provider .effect .user [.«不视为平台违约»] { required := [.«当时行业技术无法避免的瑕疵»] },
    express .user .duty .provider [.«配合解决瑕疵»] { required := [.«当时行业技术无法避免的瑕疵»] }]

-- 迁移 · 必要时时，平台可能迁移或改造底层物理设备
def paragraph_8589 : Clause :=
  clause 8589 "7.2.4" "bab7bf1af2ee4e02" [
    express .provider .possibility .user [.«迁移或改造底层物理设备»] { required := [.«必要时»] },
    express .provider .duty .user [.«提前通知»]
      { required := [.«机房迁移或改造»],
        alternatives := [.«可能业务中断», .«需要用户配合»] },
    express .user .duty .provider [.«按时修改DNS至指定IP或调整其他配置»] { required := [.«接到配置调整通知»] },
    express .user .liability .provider [.«无法访问等后果»] { required := [.«未按通知调整致问题»] }]

-- 授权 · 具备账户授权管理功能时，用户可授一个或多个账号全部或部分操作权
def paragraph_8785 : Clause :=
  clause 8785 "7.2.5" "909980dc9bae551b" [
    express .user .permission .provider [.«授一个或多个账号全部或部分操作权»] { required := [.«具备账户授权管理功能»] },
    express .user .effect .provider [.«视为本人账号行为»] { required := [.«被授权账号操作»] },
    express .user .liability .provider [.«相应责任及服务费用»] { required := [.«被授权账号操作»] }]

-- 防护 · 平台应对部分服务提供防护及管理监控
def paragraph_8915 : Clause :=
  clause 8915 "7.2.6" "aa24129ac1c41ecd" [
    express .provider .duty .user [.«对部分服务提供防护及管理监控»],
    express .provider .noDuty .user [.«保证完全兼容及准确»],
    express .user .duty .provider [.«立即关闭或停用功能并及时联系支持»] { alternatives := [.«出现不兼容», .«出现软件错误»] }]

-- 免费 · 免费试用期内或免费额度内时，平台应支撑可用性可靠性
def paragraph_9090 : Clause :=
  clause 9090 "7.2.7" "c960d3e73c78de0d" [
    express .provider .duty .user [.«支撑可用性可靠性»] { alternatives := [.«免费试用期内», .«免费额度内»] },
    express .provider .noDuty .user [.«承诺可用性可靠性»] { alternatives := [.«免费试用期内», .«免费额度内»] },
    express .provider .disclaimer .user [.«使用或不能使用的工作结果»] { alternatives := [.«免费试用期内», .«免费额度内»] },
    express .provider .possibility .user [.«日后收费»],
    express .provider .duty .user [.«收费前另行通知»] { required := [.«原免费服务转收费»] }]

-- 衍生 · 履约或依法必须掌握，网络数据安全或技术支持或统计结算或改善运营等需要时，平台可使用交付运行产生的日志身份配置计费等衍生数据
def paragraph_9257 : Clause :=
  clause 9257 "7.2.8" "a856e90987e8c8cc" [
    express .provider .permission .user [.«使用交付运行产生的日志身份配置计费等衍生数据»]
      { required := [.«履约或依法必须掌握»],
        alternatives := [.«网络数据安全», .«技术支持», .«统计结算», .«改善运营等需要»] }]

-- 组件 · 与组件许可冲突时，双方适用顺序为第三方组件许可仅在解决冲突所需范围优先
def paragraph_9461 : Clause :=
  clause 9461 "8.1" "202faa885a46887a" [
    express .parties .priority .provider [.«第三方组件许可仅在解决冲突所需范围优先»]
      { required := [.«与组件许可冲突»] }
      (takesPriority := ["组件单独许可"]),
    express .parties .effect .provider [.«版权属对应声明指定所有者»]
      { required := [.«产品含第三方组件»] }]
    (needs := ["组件单独许可", "随附通知及组件文档"])

-- 源码 · 用户对应的效果为第八条不授通过反编译等访问使用编译解释源码的权利
def paragraph_9621 : Clause :=
  clause 9621 "8.2" "dedf0ae56f5e7168" [
    express .user .effect .provider [.«第八条不授通过反编译等访问使用编译解释源码的权利»]]

-- 开源 · 用户不得以可能使产品全部或部分受开源许可约束的方式使用部署
def paragraph_9696 : Clause :=
  clause 9696 "8.3" "c4c0fc626d512392" [
    express .user .ban .provider [.«以可能使产品全部或部分受开源许可约束的方式使用部署»]] (needs := ["相应开源许可"])

-- 披露 · 以源码披露或分发为条件时，双方对应的效果为属所列开源约束例
def paragraph_9791 : Clause :=
  clause 9791 "8.3.(i)" "a4f0e0dc4a350f94" [
    express .parties .effect .provider [.«属所列开源约束例»]
      { required := [.«以源码披露或分发为条件»] }] (sources := [9696])

-- 衍生 · 以许可制作衍生作品为条件时，双方对应的效果为属所列开源约束例
def paragraph_9807 : Clause :=
  clause 9807 "8.3.(ii)" "36944b3512be1422" [
    express .parties .effect .provider [.«属所列开源约束例»]
      { required := [.«以许可制作衍生作品为条件»] }] (sources := [9696])

-- 分发 · 以允许免费再分发为条件时，双方对应的效果为属所列开源约束例
def paragraph_9826 : Clause :=
  clause 9826 "8.3.(iii)" "e9ccb6558b271323" [
    express .parties .effect .provider [.«属所列开源约束例»]
      { required := [.«以允许免费再分发为条件»] }] (sources := [9696])

-- 软件 · 附独立第三方软件时，双方对应的效果为独立非必需软件适用随附许可
def paragraph_9840 : Clause :=
  clause 9840 "8.4" "6fa41f33c4b757c7" [
    express .parties .effect .provider [.«独立非必需软件适用随附许可»] { required := [.«附独立第三方软件»] },
    express .user .possibility .provider [.«无法安装或使用第三方软件»] { excluded := [.«接受相应许可»] },
    express .provider .noDuty .user [.«保证第三方软件合法安全准确»],
    express .provider .disclaimer .user [.«第三方软件引发损害»]] (needs := ["随附第三方软件许可"])

-- 账号 · 使用云产品服务时，用户应注册并实名
def paragraph_10019 : Clause :=
  clause 10019 "@10019" "d7e6c9fb2949e969" [
    express .user .duty .provider [.«注册并实名»] { required := [.«使用云产品服务»] },
    express .parties .duty .provider [.«账号数据收用遵守用户协议»]] (needs := ["阿里云用户协议@ACL"])

-- 归属 · 用户对应的效果为完全拥有经服务加工存取传输等业务数据
def paragraph_10101 : Clause :=
  clause 10101 "9.2.1" "cf4913bc48c6c5de" [
    express .user .effect .provider [.«完全拥有经服务加工存取传输等业务数据»]]

-- 授权 · 排除执行用户服务要求或有关机关依法查询调阅或另行协商一致时，平台不得未经授权使用或披露业务数据
def paragraph_10183 : Clause :=
  clause 10183 "9.2.2" "5b627395457e777d" [
    express .provider .ban .user [.«未经授权使用或披露业务数据»]
      { excluded := [.«执行用户服务要求», .«有关机关依法查询调阅», .«另行协商一致»] }]

-- 调阅 · 有关机关依法查询调阅时，平台应依规定配合并向第三方或行政司法等机构披露
def paragraph_10237 : Clause :=
  clause 10237 "9.2.2(1)" "359f8317fd3f757a" [
    express .provider .duty .authority [.«依规定配合并向第三方或行政司法等机构披露»]
      { required := [.«有关机关依法查询调阅»] }] (sources := [10183])

-- 合意 · 另行协商一致时，双方对应的效果为未授权使用披露限制例外
def paragraph_10310 : Clause :=
  clause 10310 "9.2.2(2)" "db5322b5752534fa" [
    express .parties .effect .provider [.«未授权使用披露限制例外»]
      { required := [.«另行协商一致»] }] (sources := [10183])

-- 删除 · 用户可自行删除更改业务数据
def paragraph_10327 : Clause :=
  clause 10327 "9.2.3" "de1b5fb95a4294a1" [
    express .user .permission .provider [.«自行删除更改业务数据»],
    express .provider .duty .user [.«按指令删除不再保留»] { alternatives := [.«用户释放服务», .«用户删除数据»] },
    express .user .advice .provider [.«谨慎删除更改»]]

-- 缓冲 · 第五条的交叉指引可能指欠费事实或指因欠费终止服务。期限要回到所购产品
def paragraph_10418 : Clause :=
  clause 10418 "9.2.4" "54acae3bd01a8907" [
    express .provider .duty .user [.«仅在产品约定缓冲期存储业务数据»]
      { required := [.«有业务数据»],
        excluded := [.«法规明确规定», .«主管部门要求», .«双方另约»],
        alternatives := [.«服务期届满», .«服务提前终止», .«欠费»] } (reading := .arrearsOnly),
    express .provider .duty .user [.«仅在产品约定缓冲期存储业务数据»]
      { required := [.«有业务数据»],
        excluded := [.«法规明确规定», .«主管部门要求», .«双方另约»],
        alternatives := [.«服务期届满», .«服务提前终止», .«因欠费终止服务或技术支持»] } (reading := .arrearsTermination),
    express .provider .effect .user [.«删除全部业务数据及缓存备份»]
      { required := [.«有业务数据», .«缓冲期届满»],
        excluded := [.«法规明确规定», .«主管部门要求», .«双方另约»],
        alternatives := [.«服务期届满», .«服务提前终止», .«欠费»] } (reading := .arrearsOnly),
    express .provider .effect .user [.«删除全部业务数据及缓存备份»]
      { required := [.«有业务数据», .«缓冲期届满»],
        excluded := [.«法规明确规定», .«主管部门要求», .«双方另约»],
        alternatives := [.«服务期届满», .«服务提前终止», .«因欠费终止服务或技术支持»] } (reading := .arrearsTermination),
    express .parties .effect .provider [.«删除后不可恢复»] { required := [.«业务数据已删除»] },
    express .user .liability .provider [.«删除后果和责任»] { required := [.«业务数据已删除»] },
    express .provider .noDuty .user [.«继续保留导出或返还业务数据»]
      { required := [.«业务数据已删除»] }] (sources := [6012])
    (needs := ["产品专用条款及文档"])

-- 出境 · 同段含第九点二点五及第九点二点六条
def paragraph_10693 : Clause :=
  clause 10693 "9.2.5" "c4060fc462937911" [
    express .provider .duty .user [.«存储于用户选定中心»] { required := [.«双方协商一致»] },
    express .provider .duty .user [.«依法保护数据中心数据»],
    express .user .possibility .provider [.«业务数据出境»] { required := [.«选境外中心存储处理»] },
    express .user .duty .provider [.«履行申报签约等相应出境合规义务»] { required := [.«完全控制业务数据», .«业务数据出境»] }]

-- 权属 · 双方对应的效果为所供资料技术软件服务知识产权归提供者或合法权利人
def paragraph_10903 : Clause :=
  clause 10903 "10.1" "028d34ac19cb07bd" [
    express .parties .effect .provider [.«所供资料技术软件服务知识产权归提供者或合法权利人»],
    express .parties .ban .provider [.«复制传播转让许可或供他人使用对方成果»]
      { excluded := [.«提供者明示同意», .«合法权利人明示同意»] },
    express .parties .liability .provider [.«相应责任»] { required := [.«未经同意使用对方成果»] }]

-- 不侵权 · 用户应保证提交素材服务使用及成果不侵犯第三方权益
def paragraph_11022 : Clause :=
  clause 11022 "10.2" "97fd67082da4620f" [
    express .user .duty .provider [.«保证提交素材服务使用及成果不侵犯第三方权益»],
    express .provider .duty .user [.«保证所供服务不侵犯第三方权益»]]

-- 成果 · 用户享知识产权，排除用户同意或协议另约时，平台不得使用修改复制传播改变散布发行发表用户成果
def paragraph_11105 : Clause :=
  clause 11105 "10.3" "7ba3ea8ebd69ef7a" [
    express .provider .ban .user [.«使用修改复制传播改变散布发行发表用户成果»]
      { required := [.«用户享知识产权»],
        excluded := [.«用户同意», .«协议另约»] }]

-- 品牌 · 排除另行说明时，双方对应的效果为站点标识服务名文档等知识产权含更新扩展恢复归平台及关联方
def paragraph_11184 : Clause :=
  clause 11184 "10.4" "f337ea68265aa9a4" [
    express .parties .effect .provider [.«站点标识服务名文档等知识产权含更新扩展恢复归平台及关联方»] { excluded := [.«另行说明»] }]

-- 禁止 · 用户不得攻击官网、修改改编翻译软件技术材料、反向工程等取得云服务源码
def paragraph_11351 : Clause :=
  clause 11351 "10.5" "c62f42c757e3f2c3" [
    express .user .ban .provider [.«攻击官网», .«修改改编翻译软件技术材料», .«反向工程等取得云服务源码»],
    express .user .liability .provider [.«全部法律后果»] { required := [.«违反官网或软件禁令»] },
    express .provider .power .user [.«依法追责»] { required := [.«违反官网或软件禁令»] }]

-- 保护 · 用户应尊重平台第三方权益
def paragraph_11465 : Clause :=
  clause 11465 "10.6" "7a8594d27bea3607" [
    express .user .duty .provider [.«尊重平台第三方权益»],
    express .user .duty .provider [.«保护平台雇员股东伙伴等免受影响损失»] { required := [.«发生侵权违法事件»] },
    express .provider .power .user [.«终止服务且不退款»] { alternatives := [.«侵犯平台合法权益», .«侵犯第三方合法权益»] }]

-- 投诉 · 第三方质疑投诉素材权属或第三方质疑投诉服务权属时，双方应出具权属证明并配合处理
def paragraph_11600 : Clause :=
  clause 11600 "10.7" "fb08ffad07a143e1" [
    express .parties .duty .provider [.«出具权属证明并配合处理»]
      { alternatives := [.«第三方质疑投诉素材权属», .«第三方质疑投诉服务权属»] },
    express .parties .duty .provider [.«违约方解决并承担费用损失使对方免责»]
      { required := [.«因权属争议涉索赔或现实潜在诉讼», .«有违约方»] }]

-- 定义 · 双方对应的效果为对方提供知悉或履约产生的应保密资料不论形式载体及标识均涵盖
def paragraph_11770 : Clause :=
  clause 11770 "11.1" "4807e69d723eb063" [
    express .parties .effect .provider [.«对方提供知悉或履约产生的应保密资料不论形式载体及标识均涵盖»]]

-- 保管 · 对方提供保密信息，排除保密限制例外时，双方应妥存且不低于保护自身秘密的审慎程度
def paragraph_12011 : Clause :=
  clause 12011 "11.2" "7189e117acc1378d" [
    express .parties .duty .provider [.«妥存且不低于保护自身秘密的审慎程度»]
      { required := [.«对方提供保密信息»],
        excluded := [.«保密限制例外»] },
    express .parties .ban .provider [.«用于合同外目的»] { required := [.«保密信息»], excluded := [.«保密限制例外»] }]

-- 人员 · 保密信息，排除保密限制例外时，双方应仅限相关负责人雇员知悉并约束员工保密
def paragraph_12094 : Clause :=
  clause 12094 "11.3" "af8c9d484f42a79b" [
    express .parties .duty .provider [.«仅限相关负责人雇员知悉并约束员工保密»]
      { required := [.«保密信息»],
        excluded := [.«保密限制例外»] }]

-- 例外 · 保密限制例外时，双方对应的效果为上述保密限制不适用
def paragraph_12160 : Clause :=
  clause 12160 "11.4" "86251f8cce2eb4d7" [
    express .parties .effect .provider [.«上述保密限制不适用»] { required := [.«保密限制例外»] }]

-- 已有 · 签署时或此前合法拥有时，双方对应的效果为保密限制例外
def paragraph_12184 : Clause :=
  clause 12184 "11.4(1)" "71e445e7b5fc8cf4" [
    express .parties .effect .provider [.«保密限制例外»]
      { required := [.«签署时或此前合法拥有»] }] (sources := [12160])

-- 公开 · 通知接受方时已公开或可公开取得时，双方对应的效果为保密限制例外
def paragraph_12219 : Clause :=
  clause 12219 "11.4(2)" "711611dce25ebc89" [
    express .parties .effect .provider [.«保密限制例外»]
      { required := [.«通知接受方时已公开或可公开取得»] }] (sources := [12160])

-- 三方 · 自无保密义务第三方获得时，双方对应的效果为保密限制例外
def paragraph_12251 : Clause :=
  clause 12251 "11.4(3)" "caa812eadc7b0b9f" [
    express .parties .effect .provider [.«保密限制例外»]
      { required := [.«自无保密义务第三方获得»] }] (sources := [12160])

-- 此后 · 已公开或可公开取得，排除违反本协议责任时，双方对应的效果为保密限制例外
def paragraph_12285 : Clause :=
  clause 12285 "11.4(4)" "d81424677fb64055" [
    express .parties .effect .provider [.«保密限制例外»]
      { required := [.«已公开或可公开取得»],
        excluded := [.«违反本协议责任»] }] (sources := [12160])

-- 独立 · 接受方或关联附属方独立开发，排除从通知方或其关联附属方信息获益时，双方对应的效果为保密限制例外
def paragraph_12325 : Clause :=
  clause 12325 "11.4(5)" "562b30640543a6be" [
    express .parties .effect .provider [.«保密限制例外»]
      { required := [.«接受方或关联附属方独立开发»],
        excluded := [.«从通知方或其关联附属方信息获益»] }] (sources := [12160])

-- 要求 · 应法院或法律行政部门要求透露时，双方对应的效果为保密限制例外
def paragraph_12378 : Clause :=
  clause 12378 "11.4(6)" "bafc656ca136cff0" [
    express .parties .effect .provider [.«保密限制例外»]
      { required := [.«应法院或法律行政部门要求透露»] }] (sources := [12160])

-- 资质 · 为资质认定标准认证需要向有关机构披露时，双方对应的效果为保密限制例外
def paragraph_12447 : Clause :=
  clause 12447 "11.4(7)" "f93c4a8810d2aaba" [
    express .parties .effect .provider [.«保密限制例外»] { required := [.«为资质认定标准认证需要向有关机构披露»] },
    express .parties .duty .provider [.«必要最少披露并要求机构按不低于本协议标准保密»]
      { required := [.«为资质认定标准认证需要向有关机构披露»] }] (sources := [12160])

-- 泄露 · 保密信息时，双方尽力防止保密信息泄露
def paragraph_12583 : Clause :=
  clause 12583 "11.5" "b7f6598cd8775085" [
    express .parties .effort .provider [.«防止保密信息泄露»] { required := [.«保密信息»] },
    express .parties .duty .provider [.«合作采取一切合理措施减损»] { required := [.«发现泄露»] },
    express .parties .duty .provider [.«赔偿对方直接经济损失»] { required := [.«泄露致对方损失»] }]

-- 处置 · 违反本协议任一内容或平台判断使用异常时，平台有权视情独立单方采取一种或多种措施
def paragraph_12698 : Clause :=
  clause 12698 "12.1" "c9a330cfcd8a39f4" [
    express .provider .power .user [.«视情独立单方采取一种或多种措施»]
      { alternatives := [.«违反本协议任一内容», .«平台判断使用异常»] }]

-- 限制 · 违反本协议任一内容或平台判断使用异常时，平台有权限制或中止使用服务
def paragraph_12774 : Clause :=
  clause 12774 "12.1(1)" "1ec7f938756a09ad" [
    express .provider .power .user [.«限制或中止使用服务»]
      { alternatives := [.«违反本协议任一内容», .«平台判断使用异常»] }] (sources := [12698])

-- 终止 · 违反本协议任一内容或平台判断使用异常时，平台有权终止服务及协议
def paragraph_12789 : Clause :=
  clause 12789 "12.1(2)" "2402695ac9c6ef31" [
    express .provider .power .user [.«终止服务及协议»]
      { alternatives := [.«违反本协议任一内容», .«平台判断使用异常»] }] (sources := [12698])

-- 追责 · 违反本协议任一内容或平台判断使用异常时，平台有权追究法律责任
def paragraph_12807 : Clause :=
  clause 12807 "12.1(3)" "e573454fa8c69c4e" [
    express .provider .power .user [.«追究法律责任»]
      { alternatives := [.«违反本协议任一内容», .«平台判断使用异常»] }] (sources := [12698])

-- 其他 · 违反本协议任一内容或平台判断使用异常时，平台有权采取认为适合的其他处理措施
def paragraph_12821 : Clause :=
  clause 12821 "12.1(4)" "1060862574a39a13" [
    express .provider .power .user [.«采取认为适合的其他处理措施»]
      { alternatives := [.«违反本协议任一内容», .«平台判断使用异常»] }] (sources := [12698])

-- 损失 · 因依十二点一条采取措施受损时，用户承担的责任为自身损失
def paragraph_12841 : Clause :=
  clause 12841 "12.1@12841" "753b5849ac758c89" [
    express .user .liability .provider [.«自身损失»]
      { required := [.«因依十二点一条采取措施受损»] }] (sources := [12698])

-- 赔偿 · 违反法规协议或规则，致平台损失或致平台遭索赔或致平台受行政处罚时，用户应全额赔偿平台其他用户或第三方实际损失含合理维权费
def paragraph_12881 : Clause :=
  clause 12881 "12.2" "38e3b17db0d8c6d5" [
    express .user .duty .provider [.«全额赔偿平台其他用户或第三方实际损失含合理维权费»]
      { required := [.«违反法规协议或规则»],
        alternatives := [.«致平台损失», .«致平台遭索赔», .«致平台受行政处罚»] }]

-- 不违约 · 下两项仅约定不构成违约
def paragraph_13007 : Clause :=
  clause 13007 "12.3" "5569e0962adb5b47" [] (reason := "下两项仅约定不构成违约")

-- 中断 · 配置维护升级需短时中断时，平台对应的效果为不属平台违约
def paragraph_13048 : Clause :=
  clause 13048 "12.3(1)" "851a1c4e4e1ab8e1" [
    express .provider .effect .user [.«不属平台违约»]
      { required := [.«配置维护升级需短时中断»] }] (sources := [13007])

-- 网速 · 互联网通路阻塞致网站降速时，平台对应的效果为不属平台违约
def paragraph_13085 : Clause :=
  clause 13085 "12.3(2)" "bb9301e1620d4951" [
    express .provider .effect .user [.«不属平台违约»]
      { required := [.«互联网通路阻塞致网站降速»] }] (sources := [13007])

-- 退出 · 平台原因且连续七十二小时不能正常使用，排除平台不可控原因时，用户有权终止接受服务
def paragraph_13118 : Clause :=
  clause 13118 "12.4" "ee8c351943cbeed2" [
    express .user .power .provider [.«终止接受服务»]
      { required := [.«平台原因», .«连续七十二小时不能正常使用»],
        excluded := [.«平台不可控原因»] }]

-- 补偿 · 平台过错致产品服务不可用时，平台应按相应SLA补偿
def paragraph_13179 : Clause :=
  clause 13179 "12.5" "2a9bf6b5ceff3cb2" [
    express .provider .duty .user [.«按相应SLA补偿»]
      { required := [.«平台过错致产品服务不可用»] }]
    (needs := ["产品服务等级协议"])

-- 限额 · 平台声明免于承担间接后果惩戒偶然特殊损害含利润损失即使已告知
def paragraph_13242 : Clause :=
  clause 13242 "12.6" "6e27aaf7fc30fb38" [
    express .provider .disclaimer .user [.«间接后果惩戒偶然特殊损害含利润损失即使已告知»],
    express .provider .effect .user [.«赔偿不超违约前该服务十二个月实缴总额»] { required := [.«法律允许限额»] }]

-- 管制 · 双方应遵守中国及其他适用出口管制制裁规定
def paragraph_13397 : Clause :=
  clause 13397 "@13397" "a4d3c9e72ec178e8" [
    express .parties .duty .provider [.«遵守中国及其他适用出口管制制裁规定»],
    express .user .ban .provider [.«用于军事或大规模杀伤性武器相关用户用途», .«用于法规禁止用途»],
    express .user .ban .provider [.«向禁止对象提供受管控产品技术软件服务»] { excluded := [.«主管机关许可»] },
    express .external .ban .provider [.«向禁止对象提供受管控产品技术软件服务»]
      { required := [.«授权使用者»],
        excluded := [.«主管机关许可»] }]

-- 联系 · 用户应提供真实有效联系方式并及时更新保持可联系
def paragraph_13636 : Clause :=
  clause 13636 "14.1.1" "0f8a0bc3b787631d" [
    express .user .duty .provider [.«提供真实有效联系方式并及时更新保持可联系»],
    express .organization .duty .provider [.«提供管理人员联系方式»] { required := [.«非自然人»] },
    express .parties .effect .provider [.«收站内信系统消息账号含子账号为有效联系方式»]]

-- 送达 · 平台应选一种或多种所列联系方式送达通知
def paragraph_13816 : Clause :=
  clause 13816 "14.1.2" "3dac649d6a1508c4" [
    express .provider .duty .user [.«选一种或多种所列联系方式送达通知»],
    express .user .advice .provider [.«及时关注通知»]] (sources := [13636])

-- 时点 · 电子书面通知且发送成功时，平台对应的效果为成功发送即视为送达
def paragraph_13896 : Clause :=
  clause 13896 "14.1.3" "00cf439235ffd8fc" [
    express .provider .effect .user [.«成功发送即视为送达»] { required := [.«电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«交邮后第五自然日视为送达»]
      { required := [.«纸质书面通知», .«按所给地址交邮»] }] (sources := [13636])

-- 更新 · 用户应保证联系方式准确有效实时更新
def paragraph_14046 : Clause :=
  clause 14046 "14.1.4" "18090fb49e1162e4" [
    express .user .duty .provider [.«保证联系方式准确有效实时更新»],
    express .user .liability .provider [.«法律文书送达失败或迟延的可能法律后果»]
      { required := [.«联系不准或未及时告知变更致送达问题»] }]

-- 免责 · 不可抗力或意外事件，履行不可能或履行不必要或履行无意义时，双方声明免于承担受影响方不担责
def paragraph_14157 : Clause :=
  clause 14157 "14.2.1" "b9196e74b1ecbe23" [
    express .parties .disclaimer .provider [.«受影响方不担责»]
      { required := [.«不可抗力或意外事件»],
        alternatives := [.«履行不可能», .«履行不必要», .«履行无意义»] }]

-- 定义 · 不可预见且发生及后果不能克服且发生及后果不能避免且客观情况时，双方对应的效果为属不可抗力或意外事件
def paragraph_14224 : Clause :=
  clause 14224 "14.2.2" "a51ead16c0af4a1e" [
    express .parties .effect .provider [.«属不可抗力或意外事件»]
      { required := [.«不可预见», .«发生及后果不能克服», .«发生及后果不能避免», .«客观情况»] }]

-- 自然 · 自然灾害时，双方对应的效果为所列自然灾害属于举例
def paragraph_14288 : Clause :=
  clause 14288 "14.2.2(1)" "5981b5bbc79f2055" [
    express .parties .effect .provider [.«所列自然灾害属于举例»]
      { required := [.«自然灾害»] }] (sources := [14224])

-- 政府 · 政府行为，致不能履行或继续履行可能重大不利时，双方对应的效果为所列政府行为属于举例
def paragraph_14314 : Clause :=
  clause 14314 "14.2.2(2)" "5531c6369ec142f7" [
    express .parties .effect .provider [.«所列政府行为属于举例»]
      { required := [.«政府行为»],
        alternatives := [.«致不能履行», .«继续履行可能重大不利»] }] (sources := [14224])

-- 社会 · 社会异常，排除内部劳资纠纷时，双方对应的效果为社会异常属于举例
def paragraph_14402 : Clause :=
  clause 14402 "14.2.2(3)" "a6fd733990ba5dc2" [
    express .parties .effect .provider [.«社会异常属于举例»]
      { required := [.«社会异常»],
        excluded := [.«内部劳资纠纷»] },
    express .parties .effect .provider [.«视为不可抗力»]
      { alternatives := [.«电信主干线中断», .«黑客攻击», .«病毒», .«网络堵塞», .«电信技术调整等类似情形»] }] (sources := [14224])

-- 减损 · 受不可抗力影响时，双方应受影响方减消影响并尽快复履、立即通知对方、发生后十五日内交合理必要证明及解释
def paragraph_14490 : Clause :=
  clause 14490 "14.2.3" "10aabdafad4ed568" [
    express .parties .duty .provider [.«受影响方减消影响并尽快复履», .«立即通知对方», .«发生后十五日内交合理必要证明及解释»]
      { required := [.«受不可抗力影响»] }]

-- 协商 · 不可抗力致部分或全部不能履行持续满六十日时，双方应协商续履条件或终止
def paragraph_14629 : Clause :=
  clause 14629 "14.2.4" "875e42b4ad1cfbed" [
    express .parties .duty .provider [.«协商续履条件或终止»] { required := [.«不可抗力致部分或全部不能履行持续满六十日»] },
    express .parties .power .provider [.«立即发终止通知»]
      { required := [.«不可抗力致部分或全部不能履行持续满六十日», .«协商起三十日内未就续履达成一致»] }]

-- 签约 · 双方对应的效果为签订地杭州西湖区
def paragraph_14771 : Clause :=
  clause 14771 "14.3.1" "39965ced2aace0ae" [
    express .parties .effect .provider [.«签订地杭州西湖区»]]

-- 法律 · 双方对应的效果为适用中国大陆法排除冲突法
def paragraph_14805 : Clause :=
  clause 14805 "14.3.2" "dc4348bb95dd13d8" [
    express .parties .effect .provider [.«适用中国大陆法排除冲突法»]]

-- 争议 · 与云服务有关的争议时，双方应协商解决
def paragraph_14866 : Clause :=
  clause 14866 "14.3.3" "4c69b966cb77a451" [
    express .parties .duty .provider [.«协商解决»] { required := [.«与云服务有关的争议»] },
    express .parties .permission .provider [.«向杭州西湖区法院起诉»] { required := [.«与云服务有关的争议», .«协商不成»] }]

-- 组成 · 双方对应的效果为附件说明价格及确认同意订购页为协议组成部分
def paragraph_14948 : Clause :=
  clause 14948 "14.4.1" "880c4554a0eb1796" [
    express .parties .effect .provider [.«附件说明价格及确认同意订购页为协议组成部分»],
    express .parties .priority .provider [.«依所列层级处理不一致»]
      { required := [.«文件不一致»] }
      (takesPriority := ["说明及订购页", "专用条款和附件", "通用条款"])]
    (needs := ["说明及订购页", "专用条款和附件", "通用条款"])

-- 首层 · 文件不一致且相关页面适用时，双方适用顺序为服务说明价格说明其他订购页优先
def paragraph_15040 : Clause :=
  clause 15040 "14.4.1(1)" "e26864bb266fc4e8" [
    express .parties .priority .provider [.«服务说明价格说明其他订购页优先»]
      { required := [.«文件不一致», .«相关页面适用»] }
      (takesPriority := ["专用条款和附件", "通用条款"])] (sources := [14948])
    (needs := ["专用条款和附件", "通用条款"])

-- 次层 · 文件不一致且专用条款或附件适用时，双方适用顺序为专用条款和附件优于通用条款
def paragraph_15060 : Clause :=
  clause 15060 "14.4.1(2)" "207ee6d32ea13d7d" [
    express .parties .priority .provider [.«专用条款和附件优于通用条款»]
      { required := [.«文件不一致», .«专用条款或附件适用»] }
      (takesPriority := ["通用条款"])] (sources := [14948])
    (needs := ["通用条款"])

-- 末层 · 文件不一致时，双方对应的效果为通用条款列第三
def paragraph_15071 : Clause :=
  clause 15071 "14.4.1(3)" "3ced0a1428f47f30" [
    express .parties .effect .provider [.«通用条款列第三»]
      { required := [.«文件不一致»] }] (sources := [14948, 15040, 15060])

-- 修改 · 平台有权调整协议和业务规则
def paragraph_15090 : Clause :=
  clause 15090 "14.4.2" "0b7230cd3a759a48" [
    express .provider .power .user [.«调整协议和业务规则»],
    express .provider .possibility .user [.«官网发布或登录时等提前通知»],
    express .parties .effect .provider [.«按公告于通知公布时或指定日生效»]
      { required := [.«已通知或公布变更»],
        excluded := [.«法规或监管强制另规»] },
    express .user .power .provider [.«停用»] { required := [.«不同意变更»] },
    express .user .duty .provider [.«通知终止并自行迁出业务数据»] { required := [.«因不同意变更停用»] },
    express .provider .duty .user [.«及时结算服务费»] { required := [.«因不同意变更停用», .«有服务费»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«继续使用云服务»] }]

-- 转让 · 合并分立经营调整等时，平台有权转让部分或全部权义给关联方或指定第三方
def paragraph_15344 : Clause :=
  clause 15344 "14.4.3" "b1acd61e37da2316" [
    express .provider .power .user [.«转让部分或全部权义给关联方或指定第三方»] { required := [.«合并分立经营调整等»] },
    express .provider .duty .user [.«提前通知»] { required := [.«因合并分立等转让»] },
    express .provider .effort .user [.«确保不对所用服务产生不利影响»] { required := [.«因合并分立等转让»] },
    express .user .permission .provider [.«收到通知后三十日内异议»] { required := [.«因合并分立等转让», .«有异议»] }]

-- 转移 · 已提前通知时，平台有权转让部分或全部权义给关联方
def paragraph_15465 : Clause :=
  clause 15465 "14.4.4" "7371bab3e7ae6c22" [
    express .provider .power .user [.«转让部分或全部权义给关联方»] { required := [.«已提前通知»] },
    express .user .ban .provider [.«转让全部或部分给第三方含关联方»] { excluded := [.«平台事先书面同意»] }]

-- 弃权 · 平台就本次过失或违约弃权时，平台对应的效果为不视为放弃对其他或以后同类过失违约的权利
def paragraph_15561 : Clause :=
  clause 15561 "14.4.5" "20fd7e20ca72c127" [
    express .provider .effect .user [.«不视为放弃对其他或以后同类过失违约的权利»] { required := [.«平台就本次过失或违约弃权»] }]

-- 分割 · 条款废止或条款无效或条款不可执行时，双方对应的效果为可分且不影响其余条款效力与执行
def paragraph_15618 : Clause :=
  clause 15618 "14.4.6" "e6ea22f60ff9fa01" [
    express .parties .effect .provider [.«可分且不影响其余条款效力与执行»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 存续 · 协议终止时，双方对应的效果为知识产权保密法律及争议等条款继续有效
def paragraph_15678 : Clause :=
  clause 15678 "14.4.7" "85b70219e7192aaa" [
    express .parties .effect .provider [.«知识产权保密法律及争议等条款继续有效»] { required := [.«协议终止»] }]

-- 索引 · 双方对应的效果为索引关键词不影响或限制条款含义解释
def paragraph_15732 : Clause :=
  clause 15732 "14.4.8" "07f411cbf0edaa23" [
    express .parties .effect .provider [.«索引关键词不影响或限制条款含义解释»],
    express .user .advice .provider [.«仔细阅读条款»]]

-- 咨询 · 有疑问时，用户被建议通过支持与服务联系
def paragraph_15814 : Clause :=
  clause 15814 "14.4.9" "423d9aa8ea014f50" [
    express .user .advice .provider [.«通过支持与服务联系»] { required := [.«有疑问»] }]

-- 展示 · 信息展示或市场推广或商务机会谈判等时，平台可向潜在客户展示用户名称商标等商业标识及项目作案例
def paragraph_15854 : Clause :=
  clause 15854 "14.4.10" "10c74dfb95b7b2c0" [
    express .provider .permission .user [.«向潜在客户展示用户名称商标等商业标识及项目作案例»]
      { alternatives := [.«信息展示», .«市场推广», .«商务机会谈判等»] },
    express .provider .ban .user [.«违反知识产权与保密约定»] { required := [.«案例展示»] }]

-- 廉洁 · 双方应遵守适用反贿赂反腐法规公约并保证相关人员过去将来不行贿
def paragraph_15966 : Clause :=
  clause 15966 "14.4.11" "952b70f23e34fe3d" [
    express .parties .duty .provider [.«遵守适用反贿赂反腐法规公约并保证相关人员过去将来不行贿»],
    express .parties .ban .provider [.«任何形式贿赂腐败含经关联人员间接提供利益»]]

-- 独立 · 双方对应的效果为独立缔约不设合伙合资代理雇佣
def paragraph_16185 : Clause :=
  clause 16185 "14.4.12" "6e57f29dcb35711a" [
    express .parties .effect .provider [.«独立缔约不设合伙合资代理雇佣»]]

-- 日期 · 排除另有说明时，双方对应的效果为本文附件日天为自然日
def paragraph_16228 : Clause :=
  clause 16228 "14.4.13" "19383e4420212d9b" [
    express .parties .effect .provider [.«本文附件日天为自然日»] { excluded := [.«另有说明»] }]

-- 云通信 · 订购或使用云通信时，用户应知悉理解接受通信能力技术服务协议
def paragraph_16306 : Clause :=
  clause 16306 "1.1@16306" "ac58ec8b89b7a588" [
    express .user .duty .provider [.«知悉理解接受通信能力技术服务协议»]
      { required := [.«订购或使用云通信»] }]
    (needs := ["通信能力技术服务协议"])

-- 云服务器 · 订购或使用ECS时，用户应知悉理解接受云服务器服务协议
def paragraph_16363 : Clause :=
  clause 16363 "1.2@16363" "1ca3ac8197e90a55" [
    express .user .duty .provider [.«知悉理解接受云服务器服务协议»]
      { required := [.«订购或使用ECS»] }]
    (needs := ["阿里云云服务器服务协议"])

-- 绿网 · ECS服务且初次开通云服务器，排除曾关闭绿网时，平台对应的效果为默认开通绿网
def paragraph_16428 : Clause :=
  clause 16428 "1.2.1" "096f4e7f903245ea" [
    express .provider .effect .user [.«默认开通绿网»]
      { required := [.«ECS服务», .«初次开通云服务器»],
        excluded := [.«曾关闭绿网»] },
    express .provider .duty .user [.«提示公开内容不合规或疑似情形»]
      { required := [.«ECS服务», .«已开绿网», .«有相应公开内容»] },
    express .user .permission .provider [.«控制台关闭绿网»] { required := [.«ECS服务»] },
    express .provider .effect .user [.«既有及后购服务器均不再默认开通或享有绿网»] { required := [.«ECS服务», .«关闭绿网»] },
    express .user .duty .provider [.«确保内容合法合规»] { required := [.«ECS服务»] },
    express .user .duty .provider [.«自行处理并依法担责»]
      { required := [.«ECS服务», .«遭不合规举报»] }] (sources := [16363])

-- 镜像 · ECS服务时，用户可分享镜像或取得他人镜像安装
def paragraph_16680 : Clause :=
  clause 16680 "1.2.2" "0517f7ac8a705797" [
    express .user .permission .provider [.«分享镜像或取得他人镜像安装»] { required := [.«ECS服务»] },
    express .provider .effect .user [.«仅供平台并非镜像提供者»] { required := [.«ECS服务»] },
    express .user .advice .provider [.«分享使用前评估公开风险安全适用性»] { required := [.«ECS服务»] },
    express .parties .effect .provider [.«提供者与使用者自行解决与平台无关»]
      { required := [.«ECS服务», .«镜像分享争议»] }] (sources := [16363])

-- 安全 · ECS服务且选择开通服务器安全服务时，用户应遵守云安全中心相应条款
def paragraph_16827 : Clause :=
  clause 16827 "1.2.3" "34814b166309eb3e" [
    express .user .duty .provider [.«遵守云安全中心相应条款»]
      { required := [.«ECS服务», .«选择开通服务器安全服务»] }] (sources := [16363])
    (needs := ["云安全中心条款"])

-- 用途 · ECS服务时，用户不得用作虚拟服务器或出租磁盘空间或作非法代理
def paragraph_16886 : Clause :=
  clause 16886 "1.2.4" "f787e4eda0aa023e" [
    express .user .ban .provider [.«用作虚拟服务器或出租磁盘空间或作非法代理»]
      { required := [.«ECS服务»] }] (sources := [16363])

-- 邮件 · ECS服务，排除事先报备许可时，用户不得连接SMTP发送邮件
def paragraph_16941 : Clause :=
  clause 16941 "1.2.5" "4ea1ac74372caa4f" [
    express .user .ban .provider [.«连接SMTP发送邮件»]
      { required := [.«ECS服务»],
        excluded := [.«事先报备许可»] },
    express .provider .effect .user [.«默认禁止用于SMTP»]
      { required := [.«ECS服务»] }] (sources := [16363])
    (needs := ["云平台安全规则"])

-- 存储 · 订购或使用存储时，用户应知悉理解接受存储服务协议
def paragraph_17015 : Clause :=
  clause 17015 "1.3" "394da170b86b4c7e" [
    express .user .duty .provider [.«知悉理解接受存储服务协议»]
      { required := [.«订购或使用存储»] }]
    (needs := ["阿里云存储服务协议"])

-- 欠费 · 日志服务且首次欠费时，用户可首次欠费起继续使用二十四小时
def paragraph_17080 : Clause :=
  clause 17080 "2.1" "278e2ccb6b2e3f00" [
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»] { required := [.«日志服务», .«首次欠费»] },
    express .provider .effect .user [.«暂停冻结操作并存储计费»]
      { required := [.«日志服务», .«首欠满二十四小时»],
        excluded := [.«充值足够清欠»] }]

-- 删除 · 日志服务且暂停满七日同刻，排除充值足够清欠时，平台对应的效果为终止停供及不可逆清空日志全部数据
def paragraph_17180 : Clause :=
  clause 17180 "2.2" "0bbabfad22b3a161" [
    express .provider .effect .user [.«终止停供及不可逆清空日志全部数据»]
      { required := [.«日志服务», .«暂停满七日同刻»],
        excluded := [.«充值足够清欠»] }] (sources := [17080])

-- 价格 · 开放搜索时，平台对应的效果为预后付按应用实例对租用与LCU及存储分别计费
def paragraph_17322 : Clause :=
  clause 17322 "3.1" "40e1c590c4b83ac2" [
    express .provider .effect .user [.«预后付按应用实例对租用与LCU及存储分别计费»] { required := [.«开放搜索»] }]

-- 预付 · 开放搜索且先付费时，用户应包年包月先付费
def paragraph_17395 : Clause :=
  clause 17395 "3.1.1" "46e8d82681f22eb8" [
    express .user .duty .provider [.«包年包月先付费»] { required := [.«开放搜索», .«先付费»] },
    express .user .duty .provider [.«提前续费»] { required := [.«开放搜索», .«先付费», .«需要继续使用»] },
    express .user .permission .provider [.«无理由退款»] { required := [.«开放搜索», .«先付费», .«支付成功后五日内»] },
    express .provider .effect .user [.«不支持退款»] { required := [.«开放搜索», .«先付费», .«支付成功超过五日»] }]

-- 按量 · 开放搜索且后付费时，平台对应的效果为按使用时长每小时出账按生成订单时规格扣费
def paragraph_17476 : Clause :=
  clause 17476 "3.1.2" "b3df052f7132422f" [
    express .provider .effect .user [.«按使用时长每小时出账按生成订单时规格扣费»] { required := [.«开放搜索», .«后付费»] },
    express .provider .duty .user [.«延续二十四小时且第十二和二十三小时提醒»] { required := [.«开放搜索», .«后付费», .«欠费»] }]

-- 暂停 · 开放搜索且欠费后二十四小时内充足缴清时，平台对应的效果为不停服
def paragraph_17598 : Clause :=
  clause 17598 "3.2" "cf4fb04c628ad8dc" [
    express .provider .effect .user [.«不停服»] { required := [.«开放搜索», .«欠费后二十四小时内充足缴清»] },
    express .provider .effect .user [.«暂停部分功能并留实例计租»] { required := [.«开放搜索», .«欠费超过二十四小时»] },
    express .user .permission .provider [.«查看删除应用»] { required := [.«开放搜索», .«部分停服中»] },
    express .user .effect .provider [.«不能暂停应用上传搜索测试或重建索引»] { required := [.«开放搜索», .«部分停服中»] },
    express .user .effect .provider [.«充值缴清才可恢复全部功能»] { required := [.«开放搜索», .«部分停服中»] }]

-- 清空 · 开放搜索且实际欠费满七日，排除七日内补清全部欠费时，平台对应的效果为终止停供及不可逆清空所存全部数据
def paragraph_17769 : Clause :=
  clause 17769 "3.3" "afa401182440ae4e" [
    express .provider .effect .user [.«终止停供及不可逆清空所存全部数据»]
      { required := [.«开放搜索», .«实际欠费满七日»],
        excluded := [.«七日内补清全部欠费»] }]

-- 授权 · 开放搜索时，用户应确保数据自有或获授权且平台依指令处理不侵权
def paragraph_17864 : Clause :=
  clause 17864 "3.4" "d52b2c9fed1f00dd" [
    express .user .duty .provider [.«确保数据自有或获授权且平台依指令处理不侵权»] { required := [.«开放搜索»] },
    express .user .duty .provider [.«处理纠纷承担后果使平台免责»] { required := [.«开放搜索», .«第三方主张未经授权处理»] }]

-- 编排 · 资源编排时，用户无须支付当前编排服务费用
def paragraph_18005 : Clause :=
  clause 18005 "4.1@18005" "9bc0ff727f7ca8f0" [
    express .user .noDuty .provider [.«支付当前编排服务费用»] { required := [.«资源编排»] },
    express .user .duty .provider [.«按时价付其他服务费含编排失败前成功部分释放前费用», .«遵守相应条款»]
      { required := [.«资源编排», .«获得使用其他付费服务»],
        excluded := [.«双方另约»] }]
    (needs := ["被编排服务条款"])

-- 权属 · 性能测试时，用户应拥有目标服务器系统或获充分授权
def paragraph_18174 : Clause :=
  clause 18174 "5.1@18174" "ff1d1e704122f59c" [
    express .user .duty .provider [.«拥有目标服务器系统或获充分授权»] { required := [.«性能测试»] },
    express .user .liability .provider [.«第三方损失及一切后果全责»]
      { required := [.«性能测试»],
        excluded := [.«完全拥有», .«获充分授权»] }]

-- 压力 · 性能测试时，平台可能测试压力致目标不能正常运转
def paragraph_18257 : Clause :=
  clause 18257 "5.2@18257" "0c7dad595ecc9634" [
    express .provider .possibility .user [.«测试压力致目标不能正常运转»] { required := [.«性能测试»] },
    express .provider .disclaimer .user [.«测试压力致目标异常后果»] { required := [.«性能测试»] },
    express .user .advice .provider [.«慎选测试目标»] { required := [.«性能测试»] }]

-- 结果 · 性能测试时，双方对应的效果为结果为按指令测试记录
def paragraph_18348 : Clause :=
  clause 18348 "5.3@18348" "0b7d58f8bd06d045" [
    express .parties .effect .provider [.«结果为按指令测试记录»] { required := [.«性能测试»] },
    express .provider .disclaimer .user [.«依测试数据开展工作及结果»] { required := [.«性能测试»] }]

-- 按量 · 性能测试且按量付费时，用户应及时充值
def paragraph_18434 : Clause :=
  clause 18434 "5.4@18434" "5898ce54500e1389" [
    express .user .duty .provider [.«及时充值»] { required := [.«性能测试», .«按量付费»] },
    express .user .permission .provider [.«首欠起续用一小时»] { required := [.«性能测试», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«停止供给»]
      { required := [.«性能测试», .«按量付费», .«首欠满一小时»],
        excluded := [.«充值并清偿»] }]

-- 预付 · 消息队列且预付实例时，用户被建议到期前及时续费
def paragraph_18575 : Clause :=
  clause 18575 "@18575" "2d7576bb89727f71" [
    express .user .advice .provider [.«到期前及时续费»] { required := [.«消息队列», .«预付实例»] },
    express .provider .effect .user [.«暂停服务或技术支持»]
      { required := [.«消息队列», .«预付实例»],
        alternatives := [.«未及时续费», .«自动续费失败»] }]

-- 按量 · 消息队列且按量付费且余额不足支付已出账单时，双方对应的效果为进入欠费
def paragraph_18646 : Clause :=
  clause 18646 "@18646" "698367bb80e54b03" [
    express .parties .effect .provider [.«进入欠费»] { required := [.«消息队列», .«按量付费», .«余额不足支付已出账单»] },
    express .provider .duty .user [.«依延停权益继续供给且正常计费»]
      { required := [.«消息队列», .«按量付费», .«欠费», .«享有延停权益»] },
    express .provider .effect .user [.«暂停服务或技术支持»]
      { required := [.«消息队列», .«按量付费», .«持续欠费», .«适用的延停权益已届满»] }]

-- 访问 · 消息队列且暂停服务或技术支持，排除法规另规或主管部门要求或双方另约时，用户对应的效果为无法经控制台接口或其他途径访问实例消息
def paragraph_18838 : Clause :=
  clause 18838 "@18838" "85b39da0a18d5be1" [
    express .user .effect .provider [.«无法经控制台接口或其他途径访问实例消息»]
      { required := [.«消息队列», .«暂停服务或技术支持»],
        excluded := [.«法规另规», .«主管部门要求», .«双方另约»] }]

-- 保留 · 消息队列且服务暂停且有业务数据时，平台应暂停后七自然日留存业务数据
def paragraph_18909 : Clause :=
  clause 18909 "@18909" "b09e945002201915" [
    express .provider .duty .user [.«暂停后七自然日留存业务数据»] { required := [.«消息队列», .«服务暂停», .«有业务数据»] },
    express .provider .effect .user [.«释放实例及永久删除关联数据缓存备份»]
      { required := [.«消息队列», .«暂停满七日»],
        excluded := [.«期限内续费或付清»] }]

-- 服务 · 消息队列时，双方对应的效果为以上覆盖全部队列服务含六项列举
def paragraph_19012 : Clause :=
  clause 19012 "6.4" "fb05557632350010" [
    express .parties .effect .provider [.«以上覆盖全部队列服务含六项列举»]
      { required := [.«消息队列»] }] (sources := [18575, 18646, 18838, 18909])

-- 订单 · 全局事务且先付费且已付服务费时，平台对应的效果为付款后供给
def paragraph_19096 : Clause :=
  clause 19096 "7.1" "0a6a668ddca5a880" [
    express .provider .effect .user [.«付款后供给»] { required := [.«全局事务», .«先付费», .«已付服务费»] },
    express .parties .effect .provider [.«订单失效»]
      { required := [.«全局事务», .«先付费», .«下单满三日»],
        excluded := [.«已付服务费»] }]

-- 到期 · 全局事务且先付费且服务到期时，双方对应的效果为服务到期终止
def paragraph_19153 : Clause :=
  clause 19153 "7.2" "bb37fa08d58fc3a7" [
    express .parties .effect .provider [.«服务到期终止»] { required := [.«全局事务», .«先付费», .«服务到期»] },
    express .user .advice .provider [.«及时续费»] { required := [.«全局事务», .«先付费», .«需继续使用»] },
    express .provider .effort .user [.«合理提醒续费»] { required := [.«全局事务», .«先付费», .«需继续使用»] },
    express .provider .effect .user [.«释放分组配置信息»]
      { required := [.«全局事务», .«先付费», .«到期满七日»],
        excluded := [.«续费»] }]

-- 范围 · 固定期限项目到期的处理
def paragraph_19260 : Clause :=
  clause 19260 "8.1@19260" "e74d0413deac8585" [] (reason := "固定期限项目到期的处理")

-- 续费 · 流计算且固定期限且到期后继续使用时，用户应及时续费
def paragraph_19283 : Clause :=
  clause 19283 "8.1.1" "90c377e11c0aef07" [
    express .user .duty .provider [.«及时续费»]
      { required := [.«流计算», .«固定期限», .«到期后继续使用»] }] (sources := [19260])

-- 暂停 · 流计算且固定期限且到期，排除续费时，平台对应的效果为暂停操作并保留项目数据七日
def paragraph_19317 : Clause :=
  clause 19317 "8.1.2" "de4ec57e77596e75" [
    express .provider .effect .user [.«暂停操作并保留项目数据七日»]
      { required := [.«流计算», .«固定期限», .«到期»],
        excluded := [.«续费»] },
    express .provider .effect .user [.«释放项目删除数据»]
      { required := [.«流计算», .«固定期限», .«到期满七日»],
        excluded := [.«续费»] }] (sources := [19260])

-- 期限 · 云监控且收费固定期限且服务到期时，双方对应的效果为服务到期终止
def paragraph_19412 : Clause :=
  clause 19412 "9.1" "f79ebe191643daab" [
    express .parties .effect .provider [.«服务到期终止»] { required := [.«云监控», .«收费固定期限», .«服务到期»] },
    express .user .duty .provider [.«及时续费»] { required := [.«云监控», .«收费固定期限», .«需继续使用»] },
    express .provider .effect .user [.«停止操作权限»]
      { required := [.«云监控», .«收费固定期限», .«服务到期»],
        excluded := [.«续费»] },
    express .provider .effect .user [.«删除自定义监控时间序列»]
      { required := [.«云监控», .«收费固定期限», .«停服满七日»],
        excluded := [.«续费»] }]

-- 统一 · 云监控且开通免费云监控时，平台可在监控界面统一展示服务使用情况
def paragraph_19530 : Clause :=
  clause 19530 "9.2" "1b706eeff3608926" [
    express .provider .permission .user [.«在监控界面统一展示服务使用情况»] { required := [.«云监控», .«开通免费云监控»] }]

-- 备份 · 云监控时，平台无须存储监控数据
def paragraph_19625 : Clause :=
  clause 19625 "9.3" "413751742fcfe47f" [
    express .provider .noDuty .user [.«存储监控数据»] { required := [.«云监控»] },
    express .provider .effect .user [.«按过期规则展示最新数据»] { required := [.«云监控»] },
    express .user .permission .provider [.«自设特定结果过期规则»] { required := [.«云监控»] },
    express .provider .possibility .user [.«额外收费»] { required := [.«云监控», .«自设过期规则»] },
    express .user .duty .provider [.«监控报告过期前迁出或备份»]
      { required := [.«云监控»] }]
    (needs := ["确认页面及官网说明"])

-- 节点 · 云监控时，平台可能变更探测节点
def paragraph_19788 : Clause :=
  clause 19788 "9.4" "229748beb43ec810" [
    express .provider .possibility .user [.«变更探测节点»] { required := [.«云监控»] },
    express .provider .noDuty .user [.«承诺全部探测点持续供给»] { required := [.«云监控»] },
    express .user .advice .provider [.«选择多个探测点»] { required := [.«云监控»] }]

-- 时延 · 云监控时，双方对应的效果为拨测时延仅供参考
def paragraph_19858 : Clause :=
  clause 19858 "9.5" "7580058458f7da57" [
    express .parties .effect .provider [.«拨测时延仅供参考»] { required := [.«云监控»] },
    express .user .advice .provider [.«结合真实请求日志等判断»] { required := [.«云监控», .«需更准确时延»] },
    express .user .liability .provider [.«自担监控数据决策结果»] { required := [.«云监控»] }]

-- 费用 · 数据集成时，平台对应的效果为按小时收前一小时费用
def paragraph_20018 : Clause :=
  clause 20018 "10.1@20018" "f0925364dbff1e39" [
    express .provider .effect .user [.«按小时收前一小时费用»] { required := [.«数据集成»] },
    express .user .permission .provider [.«续用二十四小时»] { required := [.«数据集成», .«欠费»] },
    express .provider .effect .user [.«停服并立即终止已开始任务»]
      { required := [.«数据集成», .«欠费满二十四小时»],
        excluded := [.«续费并付清»] }]

-- 权限 · 数据集成时，用户应确保集成合法合规具备数据操作权限
def paragraph_20117 : Clause :=
  clause 20117 "10.2@20117" "50307a14c4fa5f19" [
    express .user .duty .provider [.«确保集成合法合规具备数据操作权限»] { required := [.«数据集成»] }]

-- 存储 · 数据集成时，平台对应的效果为不提供存储空间
def paragraph_20174 : Clause :=
  clause 20174 "10.3@20174" "19ab35cdc9d160a5" [
    express .provider .effect .user [.«不提供存储空间»] { required := [.«数据集成»] },
    express .user .duty .provider [.«自行存储备份数据»] { required := [.«数据集成»] }]

-- 期满 · 自然语言处理且包月包年时，用户应期限内用完
def paragraph_20237 : Clause :=
  clause 20237 "11.1@20237" "2e66d70bce058f73" [
    express .user .duty .provider [.«期限内用完»] { required := [.«自然语言处理», .«包月包年»] },
    express .parties .effect .provider [.«到期终止即使余量未耗完»]
      { required := [.«自然语言处理», .«包月包年», .«服务到期»] }]

-- 建议 · 自然语言处理时，平台应勤勉服务
def paragraph_20303 : Clause :=
  clause 20303 "11.2@20303" "e0172ac7f39dade2" [
    express .provider .duty .user [.«勤勉服务»] { required := [.«自然语言处理»] },
    express .parties .effect .provider [.«技术成果仅为当时建议»] { required := [.«自然语言处理»] },
    express .user .liability .provider [.«是否采纳及采纳过程结果»] { required := [.«自然语言处理»] }]

-- 欠费 · 云解析PrivateZone且后付按量时，用户应及时充值
def paragraph_20441 : Clause :=
  clause 20441 "12.1@20441" "a752c17c807c9977" [
    express .user .duty .provider [.«及时充值»] { required := [.«云解析PrivateZone», .«后付按量»] },
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»]
      { required := [.«云解析PrivateZone», .«后付按量», .«首次欠费»] },
    express .provider .effect .user [.«暂停并保留配置»]
      { required := [.«云解析PrivateZone», .«后付按量», .«首欠满二十四小时»],
        excluded := [.«充值足够清欠»] },
    express .provider .effect .user [.«终止并清空配置»]
      { required := [.«云解析PrivateZone», .«后付按量», .«首欠满七日»],
        excluded := [.«充值足够清欠»] }]

-- 限制 · 云解析PrivateZone时，用户应遵守云解析限制
def paragraph_20655 : Clause :=
  clause 20655 "12.2@20655" "6fa409c74b8b4e4e" [
    express .user .duty .provider [.«遵守云解析限制»] { required := [.«云解析PrivateZone»] },
    express .provider .power .user [.«暂停或终止服务»]
      { required := [.«云解析PrivateZone», .«违反云解析规定»] }]
    (needs := ["云解析限制性规定"])

-- 预付 · 图形工作站且包年包月，期限届满或使用量耗完时，双方对应的效果为服务终止
def paragraph_20741 : Clause :=
  clause 20741 "13.1" "780f07654e86f3ff" [
    express .parties .effect .provider [.«服务终止»]
      { required := [.«图形工作站», .«包年包月»],
        alternatives := [.«期限届满», .«使用量耗完»] },
    express .provider .effect .user [.«释放实例清数据»]
      { required := [.«图形工作站», .«包年包月», .«终止满七日»],
        excluded := [.«续费»] },
    express .user .advice .provider [.«到期七日前续费»] { required := [.«图形工作站», .«包年包月», .«需继续使用»] }]

-- 按量 · 图形工作站且按量付费时，用户应及时充值
def paragraph_20872 : Clause :=
  clause 20872 "13.2" "9645ac461f3a0b0a" [
    express .user .duty .provider [.«及时充值»] { required := [.«图形工作站», .«按量付费»] },
    express .user .permission .provider [.«首欠起续用一小时»] { required := [.«图形工作站», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«停止供给»]
      { required := [.«图形工作站», .«按量付费», .«首欠满一小时»],
        excluded := [.«充值并清偿»] },
    express .provider .effect .user [.«释放实例清数据»] { required := [.«图形工作站», .«按量付费», .«停服满七日»] }]

-- 水平 · 图形工作站时，平台应依图形工作站SLA供给
def paragraph_21025 : Clause :=
  clause 21025 "13.3" "eb0d5d65dbc0f1fb" [
    express .provider .duty .user [.«依图形工作站SLA供给»]
      { required := [.«图形工作站»] }]
    (needs := ["图形工作站服务等级协议"])

-- 按量 · 密钥管理且按量付费时，用户应及时充值
def paragraph_21081 : Clause :=
  clause 21081 "14.1" "4c0e1ea76df46dca" [
    express .user .duty .provider [.«及时充值»] { required := [.«密钥管理», .«按量付费»] },
    express .user .effect .provider [.«首欠起不能新建»] { required := [.«密钥管理», .«按量付费», .«首次欠费»] },
    express .user .permission .provider [.«已创建服务续用七日»] { required := [.«密钥管理», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«停止供给»]
      { required := [.«密钥管理», .«按量付费», .«首欠满七日»],
        excluded := [.«充值并清偿»] }]

-- 删除 · 密钥管理且不再使用相应密钥时，用户被建议及时登录控制台删除密钥信息
def paragraph_21219 : Clause :=
  clause 21219 "14.2" "c70da14fbfa0a09f" [
    express .user .advice .provider [.«及时登录控制台删除密钥信息»] { required := [.«密钥管理», .«不再使用相应密钥»] }]

-- 视频 · 直播或点播且包年包月或资源包，服务到期或资源包用尽时，双方对应的效果为到期或资源包用尽即终止
def paragraph_21324 : Clause :=
  clause 21324 "15.1" "36168c14193c55b4" [
    express .parties .effect .provider [.«到期或资源包用尽即终止»]
      { required := [.«直播或点播», .«包年包月或资源包»],
        alternatives := [.«服务到期», .«资源包用尽»] }]

-- 直播 · 视频直播且按量付费时，用户应及时充值
def paragraph_21389 : Clause :=
  clause 21389 "15.2" "94c368944ea048f2" [
    express .user .duty .provider [.«及时充值»] { required := [.«视频直播», .«按量付费»] },
    express .provider .power .user [.«立即停服»] { required := [.«视频直播», .«按量付费», .«首次欠费»] },
    express .provider .duty .user [.«恢复并继续供给»] { required := [.«视频直播», .«按量付费», .«已停服», .«充值并清偿»] }]

-- 任务 · 媒体处理且后付按量且余额不足支付账单时，双方对应的效果为进入欠费
def paragraph_21513 : Clause :=
  clause 21513 "16.1" "5450c635a01a9680" [
    express .parties .effect .provider [.«进入欠费»] { required := [.«媒体处理», .«后付按量», .«余额不足支付账单»] },
    express .provider .effect .user [.«二十四小时内暂停并停收新作业及不处理队列作业»]
      { required := [.«媒体处理», .«后付按量», .«欠费»] },
    express .provider .effect .user [.«执行中作业继续至结束»] { required := [.«媒体处理», .«后付按量», .«欠费»] },
    express .provider .effect .user [.«恢复服务»] { required := [.«媒体处理», .«后付按量», .«欠费起十五日内补足»] },
    express .provider .effect .user [.«释放待执行作业且数据不可恢复»]
      { required := [.«媒体处理», .«后付按量», .«欠费超过十五日»] }]

-- 结果 · 媒体处理时，平台应按用户设定规则转码
def paragraph_21722 : Clause :=
  clause 21722 "16.2" "dd3f74e744494a09" [
    express .provider .duty .user [.«按用户设定规则转码»] { required := [.«媒体处理»] },
    express .provider .noDuty .user [.«存储备份多媒体文件»] { required := [.«媒体处理»] },
    express .user .duty .provider [.«及时接收并在销毁前存储备份»] { required := [.«媒体处理»] },
    express .provider .effect .user [.«释放销毁结果不可恢复»] { required := [.«媒体处理», .«任务完成»] },
    express .user .liability .provider [.«数据销毁后果»] { required := [.«媒体处理», .«未及时存储备份», .«数据已销毁»] }]

-- 欠费 · MaxCompute且可用余额不足付上周期账单时，双方对应的效果为进入欠费
def paragraph_21935 : Clause :=
  clause 21935 "17.1" "c9f19449e93e5153" [
    express .parties .effect .provider [.«进入欠费»] { required := [.«MaxCompute», .«可用余额不足付上周期账单»] }]

-- 暂停 · MaxCompute且欠费时，平台有权即时暂停
def paragraph_22029 : Clause :=
  clause 22029 "17.1.1" "42495197e35a92ab" [
    express .provider .power .user [.«即时暂停»] { required := [.«MaxCompute», .«欠费»] },
    express .provider .effect .user [.«继续保留存储数据»] { required := [.«MaxCompute», .«因欠费暂停»] },
    express .user .effect .provider [.«充值缴清才可恢复»]
      { required := [.«MaxCompute», .«因欠费暂停»] }] (sources := [21935])

-- 延停 · MaxCompute且延停期间时，用户可继续使用相关服务
def paragraph_22115 : Clause :=
  clause 22115 "17.1.2" "c8b2e3014d671b6e" [
    express .user .permission .provider [.«继续使用相关服务»] { required := [.«MaxCompute», .«延停期间»] },
    express .user .duty .provider [.«按正常标准付费»] { required := [.«MaxCompute», .«延停期间»] },
    express .provider .effect .user [.«暂停冻结操作»]
      { required := [.«MaxCompute», .«延停期满»],
        excluded := [.«付清欠费»] }] (sources := [21935])

-- 额度 · MaxCompute时，平台有权按消费信用等评定调整延停权益
def paragraph_22250 : Clause :=
  clause 22250 "17.1.3" "cd239f6d51638a44" [
    express .provider .power .user [.«按消费信用等评定调整延停权益»] { required := [.«MaxCompute»] },
    express .parties .effect .provider [.«以控制台实际展示为准»] { required := [.«MaxCompute»] },
    express .user .permission .provider [.«自行关延停额度或经工作人员关时长»] { required := [.«MaxCompute»] },
    express .provider .effect .user [.«自欠费且关闭延停时暂停»]
      { required := [.«MaxCompute», .«欠费», .«关闭延停权益»] }] (sources := [21935])
    (needs := ["用户控制台"])

-- 删除 · 存储自暂停计十五日，终止另提实际欠费满十五日。对仍未付的观察期保留两种起点
def paragraph_22372 : Clause :=
  clause 22372 "17.1.4" "3ece2a5f2bd5e934" [
    express .provider .duty .user [.«暂停起十五日内存储并计算存储费»] { required := [.«MaxCompute», .«暂停起十五日内»] },
    express .provider .effect .user [.«终止并不可恢复清空所存全部数据»]
      { required := [.«MaxCompute», .«实际欠费满十五日», .«自欠费起十五日内未付清»] } (reading := .windowOnDebt),
    express .provider .effect .user [.«终止并不可恢复清空所存全部数据»]
      { required := [.«MaxCompute», .«实际欠费满十五日», .«自暂停起十五日内未付清»] } (reading := .windowOnPause)] (sources := [21935])

-- 回收 · MaxCompute时，用户应开通后及时使用
def paragraph_22501 : Clause :=
  clause 22501 "17.2" "06947beb670b0ce2" [
    express .user .duty .provider [.«开通后及时使用»] { required := [.«MaxCompute»] },
    express .provider .power .user [.«回收资源»]
      { required := [.«MaxCompute», .«占用未实际使用»],
        excluded := [.«已付任何服务费»] }]

-- 期满 · 机器翻译且包月包年含资源包时，用户应期限内用完
def paragraph_22571 : Clause :=
  clause 22571 "18.1" "c56b106c1f564e98" [
    express .user .duty .provider [.«期限内用完»] { required := [.«机器翻译», .«包月包年含资源包»] },
    express .parties .effect .provider [.«到期终止即使余量未耗完»]
      { required := [.«机器翻译», .«包月包年含资源包», .«服务到期»] }]

-- 建议 · 机器翻译时，平台应勤勉服务
def paragraph_22639 : Clause :=
  clause 22639 "18.2" "112540e55a3077b2" [
    express .provider .duty .user [.«勤勉服务»] { required := [.«机器翻译»] },
    express .parties .effect .provider [.«技术成果仅为当时建议»] { required := [.«机器翻译»] },
    express .user .liability .provider [.«是否采纳及采纳过程结果»] { required := [.«机器翻译»] }]

-- 错误 · 机器翻译时，平台无须保证译文准确合法
def paragraph_22755 : Clause :=
  clause 22755 "18.3" "23296922d4af8ad7" [
    express .provider .noDuty .user [.«保证译文准确合法»] { required := [.«机器翻译»] },
    express .provider .disclaimer .user [.«错误遗漏表达不当引起责任»] { required := [.«机器翻译»] },
    express .user .liability .provider [.«译文使用风险»] { required := [.«机器翻译»] }]

-- 输入 · 机器翻译时，双方对应的效果为自动生成不代表平台或关联方认同输入和译文
def paragraph_22824 : Clause :=
  clause 22824 "18.4" "5bc1d678ee036a53" [
    express .parties .effect .provider [.«自动生成不代表平台或关联方认同输入和译文»] { required := [.«机器翻译»] },
    express .provider .disclaimer .user [.«输入或结果引发侵权违法纠纷损失»] { required := [.«机器翻译»] }]

-- 使用 · 鹿班时，用户对应的效果为付费后才可使用获取图片
def paragraph_22964 : Clause :=
  clause 22964 "19.1" "efe8959d00b6ce55" [
    express .user .effect .provider [.«付费后才可使用获取图片»] { required := [.«鹿班»] },
    express .user .permission .provider [.«经SDK用资源包»] { required := [.«鹿班»] },
    express .user .duty .provider [.«期限内用完资源包»] { required := [.«鹿班», .«资源包»] },
    express .parties .effect .provider [.«到期终止即使余量未耗完»] { required := [.«鹿班», .«资源包到期»] }]

-- 素材 · 鹿班时，平台应素材仅用于提供服务
def paragraph_23087 : Clause :=
  clause 23087 "19.2" "3b1d5d566d3ce07f" [
    express .provider .duty .user [.«素材仅用于提供服务»] { required := [.«鹿班»] },
    express .provider .noDuty .user [.«存储素材及成果»] { required := [.«鹿班»] },
    express .user .advice .provider [.«自行存储备份»] { required := [.«鹿班»] }]

-- 保证 · 鹿班时，用户应确保素材图片等原创或获充分授权且不侵权
def paragraph_23170 : Clause :=
  clause 23170 "19.3" "92e032112cd1b6e7" [
    express .user .duty .provider [.«确保素材图片等原创或获充分授权且不侵权»] { required := [.«鹿班»] },
    express .provider .disclaimer .user [.«用户素材侵权违法纠纷损失»] { required := [.«鹿班»] }]

-- 授权 · 鹿班且通过鹿班取得作品授权时，用户应依合法授权使用作品并就超范围使用另取许可
def paragraph_23324 : Clause :=
  clause 23324 "19.4" "07de9211dc4ac4ca" [
    express .user .duty .provider [.«依合法授权使用作品并就超范围使用另取许可»] { required := [.«鹿班», .«通过鹿班取得作品授权»] }]

-- 限制 · 鹿班时，用户不得复制翻译修改适应增强反编译拆卸出售转租或商业利用鹿班
def paragraph_23410 : Clause :=
  clause 23410 "19.5" "dba1f3ded6d617be" [
    express .user .ban .provider [.«复制翻译修改适应增强反编译拆卸出售转租或商业利用鹿班»] { required := [.«鹿班»] },
    express .user .duty .provider [.«约束相关雇员代理顾问遵约»] { required := [.«鹿班»] },
    express .user .liability .provider [.«相关人员违反视同自身违约»] { required := [.«鹿班», .«相关人员违反»] }]

-- 付费 · 商品微电影且生成微电影时，用户应支付生成服务费
def paragraph_23590 : Clause :=
  clause 23590 "20.1" "66d4eb09686e6573" [
    express .user .duty .provider [.«支付生成服务费»] { required := [.«商品微电影», .«生成微电影»] },
    express .user .effect .provider [.«付费后方可下载使用»] { required := [.«商品微电影»] }]

-- 权属 · 商品微电影时，平台对应的效果为除技术外仅提供可选音乐
def paragraph_23661 : Clause :=
  clause 23661 "20.2" "569e53c5c58f7d56" [
    express .provider .effect .user [.«除技术外仅提供可选音乐»] { required := [.«商品微电影»] },
    express .user .duty .provider [.«自供其他素材»] { required := [.«商品微电影»] },
    express .user .permission .provider [.«选中音乐用于微电影»] { required := [.«商品微电影», .«点击选择»] },
    express .parties .effect .provider [.«音乐知识产权归平台或相应权利方»] { required := [.«商品微电影»] },
    express .provider .effect .user [.«要求或实施停止使用音乐»] { required := [.«商品微电影», .«平台授权到期»] },
    express .user .effect .provider [.«享有除音乐外微电影著作权»] { required := [.«商品微电影»] }]

-- 元素 · 商品微电影时，用户不得单独使用微电影设计元素含音乐
def paragraph_23804 : Clause :=
  clause 23804 "20.3" "86fc51203845d405" [
    express .user .ban .provider [.«单独使用微电影设计元素含音乐»] { required := [.«商品微电影»] },
    express .provider .power .user [.«要求停止使用»] { required := [.«商品微电影», .«单独使用设计元素»] },
    express .provider .power .user [.«要求赔偿»] { required := [.«商品微电影», .«单独使用设计元素», .«致平台损失»] }]

-- 下载 · 商品微电影，排除已付费时，用户可生成微电影
def paragraph_23941 : Clause :=
  clause 23941 "20.4" "017e3e7dffec8d43" [
    express .user .permission .provider [.«生成微电影»] { required := [.«商品微电影»], excluded := [.«已付费»] },
    express .user .effect .provider [.«付费后方可下载使用»] { required := [.«商品微电影»] },
    express .provider .effect .user [.«要求停止使用服务»]
      { required := [.«商品微电影», .«另行取得视频并使用»],
        excluded := [.«已付费»] },
    express .provider .effect .user [.«要求赔偿损失»]
      { required := [.«商品微电影», .«另行取得视频并使用», .«致平台损失»],
        excluded := [.«已付费»] }]

-- 存储 · 商品微电影时，平台可能存储微电影
def paragraph_24045 : Clause :=
  clause 24045 "20.5" "d03ffd40c405749e" [
    express .provider .possibility .user [.«存储微电影»] { required := [.«商品微电影»] },
    express .provider .noDuty .user [.«存储或备份»] { required := [.«商品微电影»] },
    express .user .duty .provider [.«及时存储备份»] { required := [.«商品微电影»] }]

-- 素材 · 商品微电影时，平台声明免于承担用户素材侵权违法纠纷损失
def paragraph_24114 : Clause :=
  clause 24114 "20.6" "2d274f8539e721a6" [
    express .provider .disclaimer .user [.«用户素材侵权违法纠纷损失»] { required := [.«商品微电影»] }]

-- 计费 · DataLakeAnalytics时，用户可开通后先用
def paragraph_24200 : Clause :=
  clause 24200 "21.1" "2a20a0c339938ebb" [
    express .user .permission .provider [.«开通后先用»] { required := [.«DataLakeAnalytics»] },
    express .provider .effect .user [.«按用量每小时收前小时费用»] { required := [.«DataLakeAnalytics»] }]

-- 余额 · 下列停止安排仅及余额不足
def paragraph_24283 : Clause :=
  clause 24283 "21.2" "9fa36c55b106f86a" [] (reason := "下列停止安排仅及余额不足")

-- 任务 · DataLakeAnalytics且余额不足扣前小时费用时，双方对应的效果为进入欠费
def paragraph_24313 : Clause :=
  clause 24313 "21.2.1" "e07517b29591962e" [
    express .parties .effect .provider [.«进入欠费»]
      { required := [.«DataLakeAnalytics», .«余额不足扣前小时费用»] },
    express .user .permission .provider [.«续用二十四小时»] { required := [.«DataLakeAnalytics», .«欠费»] },
    express .provider .effect .user [.«停服»]
      { required := [.«DataLakeAnalytics», .«欠费满二十四小时»],
        excluded := [.«充值并付足»] },
    express .provider .effect .user [.«执行中任务继续至完成»]
      { required := [.«DataLakeAnalytics», .«停服时有执行中任务»] },
    express .user .duty .provider [.«继续支付执行中任务费用»]
      { required := [.«DataLakeAnalytics», .«停服时有执行中任务»] }] (sources := [24283])

-- 队列 · 恢复执行与欠费丢弃两句未明是否指同一批异步请求。区分恢复时仍排队及欠费时即在队列两种取样
def paragraph_24481 : Clause :=
  clause 24481 "21.2.2" "481923b831541296" [
    express .provider .effect .user [.«恢复后续执行»]
      { required := [.«DataLakeAnalytics», .«充值恢复服务», .«恢复时仍在队列»] } (reading := .queueAtRecovery),
    express .provider .effect .user [.«恢复后续执行»]
      { required := [.«DataLakeAnalytics», .«充值恢复服务», .«欠费时异步排队»] } (reading := .queueAtArrears),
    express .provider .effect .user [.«丢弃请求»] { required := [.«DataLakeAnalytics», .«欠费时异步排队»] },
    express .user .effect .provider [.«丢弃后须重交方能续执行»]
      { required := [.«DataLakeAnalytics», .«请求被丢弃»] }] (sources := [24283])

-- 备份 · DataLakeAnalytics时，平台无须存储任务与处理结果
def paragraph_24572 : Clause :=
  clause 24572 "21.3" "c35834e0aa44837b" [
    express .provider .noDuty .user [.«存储任务与处理结果»] { required := [.«DataLakeAnalytics»] },
    express .user .duty .provider [.«及时存储备份»] { required := [.«DataLakeAnalytics»] }]

-- 等级 · DataLakeAnalytics且已购买时，平台应按官网SLA供给
def paragraph_24643 : Clause :=
  clause 24643 "21.4" "fdf1447dfeecd0db" [
    express .provider .duty .user [.«按官网SLA供给»]
      { required := [.«DataLakeAnalytics», .«已购买»] }]
    (needs := ["DataLakeAnalytics服务等级协议"])

-- 期满 · 区块链服务且服务到期，排除及时续费时，平台对应的效果为到期停服
def paragraph_24736 : Clause :=
  clause 24736 "22.1" "770671ce6ab05f39" [
    express .provider .effect .user [.«到期停服»]
      { required := [.«区块链服务», .«服务到期»],
        excluded := [.«及时续费»] }]

-- 组织 · 区块链服务且组织型Fabric且服务到期，排除及时续费时，平台对应的效果为到期停服
def paragraph_24782 : Clause :=
  clause 24782 "22.1.1" "d528748ea0eeb018" [
    express .provider .effect .user [.«到期停服»]
      { required := [.«区块链服务», .«组织型Fabric», .«服务到期»],
        excluded := [.«及时续费»] },
    express .provider .effect .user [.«释放实例并不可逆清除业务数据»]
      { required := [.«区块链服务», .«组织型Fabric», .«到期七日内未续»] },
    express .provider .effect .user [.«移出联盟»]
      { required := [.«区块链服务», .«组织型Fabric», .«到期七日内未续», .«组织已加入联盟»] }] (sources := [24736])

-- 联盟 · 区块链服务且联盟型Fabric且服务到期，排除及时续费时，平台对应的效果为到期停服
def paragraph_24894 : Clause :=
  clause 24894 "22.1.2" "a8578cb1cac13ddc" [
    express .provider .effect .user [.«到期停服»]
      { required := [.«区块链服务», .«联盟型Fabric», .«服务到期»],
        excluded := [.«及时续费»] },
    express .provider .effect .user [.«释放联盟管控数据»]
      { required := [.«区块链服务», .«联盟型Fabric», .«到期七日内未续»] },
    express .provider .effect .user [.«保留组织»]
      { required := [.«区块链服务», .«联盟型Fabric», .«到期七日内未续», .«加入组织», .«组织未到期»] },
    express .user .permission .provider [.«只读»]
      { required := [.«区块链服务», .«联盟型Fabric», .«到期七日内未续», .«加入组织», .«组织未到期»] },
    express .user .ban .provider [.«写入实例»]
      { required := [.«区块链服务», .«联盟型Fabric», .«到期七日内未续», .«加入组织», .«组织未到期»] }] (sources := [24736])

-- 蚂蚁 · 区块链服务且蚂蚁链资源且服务到期，排除及时续费时，平台对应的效果为到期停服
def paragraph_25024 : Clause :=
  clause 25024 "22.1.3" "35a4d597b1be88ff" [
    express .provider .effect .user [.«到期停服»]
      { required := [.«区块链服务», .«蚂蚁链资源», .«服务到期»],
        excluded := [.«及时续费»] },
    express .provider .effect .user [.«释放实例并不可逆清除业务数据»]
      { required := [.«区块链服务», .«蚂蚁链资源», .«到期七日内未续»] }] (sources := [24736])

-- 身份 · 区块链服务且分布式身份时，平台对应的效果为仅技术支持不参与认证创建颁发核验或用户业务
def paragraph_25095 : Clause :=
  clause 25095 "22.1.4" "a70c4802936f2c76" [
    express .provider .effect .user [.«仅技术支持不参与认证创建颁发核验或用户业务»] { required := [.«区块链服务», .«分布式身份»] },
    express .provider .noDuty .user [.«核验或担保原始及取得数据真实合法»] { required := [.«区块链服务», .«分布式身份»] },
    express .provider .effect .user [.«停接口禁上传查看核验并保留已上传数据»]
      { required := [.«区块链服务», .«分布式身份»],
        alternatives := [.«服务到期», .«提前停服», .«协议提前终止», .«欠费»] }] (sources := [24736])

-- 事项 · 引出用途申报及数字作品要求
def paragraph_25422 : Clause :=
  clause 25422 "22.2" "b54a2c1392f995d6" [] (reason := "引出用途申报及数字作品要求")

-- 申报 · 区块链服务且订购BaaS时，用户应使用前按页面申报并仅在范围内使用含以后购买
def paragraph_25445 : Clause :=
  clause 25445 "22.2.1" "33ab1c79d0118a01" [
    express .user .duty .provider [.«使用前按页面申报并仅在范围内使用含以后购买»] { required := [.«区块链服务», .«订购BaaS»] },
    express .user .liability .provider [.«申报结果»] { required := [.«区块链服务», .«订购BaaS»] },
    express .provider .power .user [.«暂时或永久停服并部分全部清除或解约»] { required := [.«区块链服务», .«发现超申报用途»] },
    express .provider .disclaimer .user [.«因此处置责任»]
      { required := [.«区块链服务», .«发现超申报用途»] }] (sources := [25422])
    (needs := ["申报页面"])

-- 作品 · 区块链服务且涉及链上记录发行确权数字作品活动时，用户应事前协商
def paragraph_25628 : Clause :=
  clause 25628 "22.2.2" "a106b618b333acdd" [
    express .user .duty .provider [.«事前协商»] { required := [.«区块链服务», .«涉及链上记录发行确权数字作品活动»] },
    express .provider .power .user [.«暂时或永久停服并部分全部清除或解约»]
      { required := [.«区块链服务», .«NFT活动可能影响消费者或公共利益»] },
    express .provider .disclaimer .user [.«因此处置责任»]
      { required := [.«区块链服务», .«NFT活动可能影响消费者或公共利益»] }] (sources := [25422])

-- 禁令 · 引出虚拟货币与积分用途禁令
def paragraph_25912 : Clause :=
  clause 25912 "22.3" "de430a9ebd8cae6b" [] (reason := "引出虚拟货币与积分用途禁令")

-- 货币 · 区块链服务时，用户不得非法或变相从事虚拟币发行业务交易融资储存等、非法集资炒作或兑换、提供虚拟币定价中介技术营销等支持
def paragraph_25935 : Clause :=
  clause 25935 "22.3.1" "0b58e9025ce5fb1f" [
    express .user .ban .provider [.«非法或变相从事虚拟币发行业务交易融资储存等», .«非法集资炒作或兑换», .«提供虚拟币定价中介技术营销等支持»]
      { required := [.«区块链服务»] }] (sources := [25912])

-- 积分 · 区块链服务时，用户不得可与主权货币互兑或无兑换场景流通积分、提供与实际营销费用无关积分或用于用户间结算、允许跨工作室积分或提供持有收益
def paragraph_26120 : Clause :=
  clause 26120 "22.3.2" "74efd1aa4d0c56b5" [
    express .user .ban .provider [.«可与主权货币互兑或无兑换场景流通积分», .«提供与实际营销费用无关积分或用于用户间结算», .«允许跨工作室积分或提供持有收益»]
      { required := [.«区块链服务»] }] (sources := [25912])

-- 计费 · 弹性容器实例时，用户可先开通后使用
def paragraph_26273 : Clause :=
  clause 26273 "23.1" "12f6f996c873f308" [
    express .user .permission .provider [.«先开通后使用»] { required := [.«弹性容器实例»] },
    express .provider .effect .user [.«按小时扣前一小时费用»] { required := [.«弹性容器实例»] }]

-- 新建 · 弹性容器实例且余额不足欠费时，用户对应的效果为不能创建新实例
def paragraph_26325 : Clause :=
  clause 26325 "23.2" "7a10f4e2fb6f3692" [
    express .user .effect .provider [.«不能创建新实例»] { required := [.«弹性容器实例», .«余额不足欠费»] },
    express .user .permission .provider [.«欠费起续用已建实例七日»] { required := [.«弹性容器实例», .«余额不足欠费»] },
    express .provider .effect .user [.«续用期间持续计费»] { required := [.«弹性容器实例», .«欠费续用已建实例»] }]

-- 释放 · 弹性容器实例且欠费满七日，排除补缴全部账单时，平台对应的效果为终止释放实例并不可逆删除数据
def paragraph_26405 : Clause :=
  clause 26405 "23.3" "7d55c562e6730c75" [
    express .provider .effect .user [.«终止释放实例并不可逆删除数据»]
      { required := [.«弹性容器实例», .«欠费满七日»],
        excluded := [.«补缴全部账单»] }]

-- 到期 · 码栈时，双方对应的效果为包年包月先付后用
def paragraph_26495 : Clause :=
  clause 26495 "24.1" "fe1cedad4ba43257" [
    express .parties .effect .provider [.«包年包月先付后用»] { required := [.«码栈»] },
    express .user .duty .provider [.«及时续费»] { required := [.«码栈», .«到期后继续使用»] },
    express .provider .effect .user [.«到期停服»]
      { required := [.«码栈», .«服务到期»],
        excluded := [.«选择续费»] }]

-- 备份 · 码栈时，平台无须存储业务数据
def paragraph_26595 : Clause :=
  clause 26595 "24.2" "299204092a6ff548" [
    express .provider .noDuty .user [.«存储业务数据»] { required := [.«码栈»] },
    express .user .duty .provider [.«自存备份输入与结果»] { required := [.«码栈»] }]

-- 资源 · 码栈且企业版时，用户应自备运行程序资源
def paragraph_26652 : Clause :=
  clause 26652 "24.3" "8d40c8ef2fdeb623" [
    express .user .duty .provider [.«自备运行程序资源»] { required := [.«码栈», .«企业版»] }]

-- 操作 · 码栈时，用户应用前掌握功能审慎阅读说明期限并依指引使用
def paragraph_26694 : Clause :=
  clause 26694 "24.4" "27d6a9062d4b075d" [
    express .user .duty .provider [.«用前掌握功能审慎阅读说明期限并依指引使用»] { required := [.«码栈»] },
    express .user .liability .provider [.«行为全部后果»] { required := [.«码栈»] },
    express .user .duty .provider [.«全额赔偿平台或第三方支出损失含合理律师费»] { required := [.«码栈», .«使用码栈致其担责»] }]

-- 风险 · 码栈时，用户应自行判断服务内容
def paragraph_26874 : Clause :=
  clause 26874 "24.5" "440921eaf1bf99ac" [
    express .user .duty .provider [.«自行判断服务内容»] { required := [.«码栈»] },
    express .user .liability .provider [.«使用及依赖风险»] { required := [.«码栈»] },
    express .provider .disclaimer .user [.«该风险所致损害»]
      { required := [.«码栈»],
        excluded := [.«平台故意», .«平台重大过失»] }]

-- 到期 · 音视频通信且包年包月或资源包，服务到期或资源包用尽时，双方对应的效果为到期或资源包用尽即终止
def paragraph_26997 : Clause :=
  clause 26997 "25.1" "3dba5d1acf884a22" [
    express .parties .effect .provider [.«到期或资源包用尽即终止»]
      { required := [.«音视频通信», .«包年包月或资源包»],
        alternatives := [.«服务到期», .«资源包用尽»] },
    express .provider .effect .user [.«优先消耗资源包»] { required := [.«音视频通信», .«订购资源包»] },
    express .provider .effect .user [.«转后付费持续计费并扣款»]
      { required := [.«音视频通信», .«继续使用», .«有后付费服务»],
        excluded := [.«法定例外», .«双方另约», .«续订资源包»],
        alternatives := [.«资源包用尽», .«资源包到期»] }]

-- 终端 · 音视频通信且后付按量且余额不足欠费时，用户对应的效果为不能新增终端
def paragraph_27189 : Clause :=
  clause 27189 "25.2" "d7136d5d3d72e427" [
    express .user .effect .provider [.«不能新增终端»] { required := [.«音视频通信», .«后付按量», .«余额不足欠费»] },
    express .provider .effect .user [.«停止服务含新终端和运行任务»]
      { required := [.«音视频通信», .«后付按量», .«欠费满二十四小时»],
        excluded := [.«充值并结清»] },
    express .provider .effect .user [.«进行中通信及服务继续至结束»]
      { required := [.«音视频通信», .«后付按量», .«欠费二十四小时内», .«已在运行»] }]

-- 付费 · 云存储网关且按量付费时，用户应及时缴费
def paragraph_27372 : Clause :=
  clause 27372 "26.1" "029fef1213d84137" [
    express .user .duty .provider [.«及时缴费»] { required := [.«云存储网关», .«按量付费»] }]

-- 本地 · 云存储网关且本地部署且按量付费且首次欠费时，用户可首次欠费起继续使用二十四小时
def paragraph_27424 : Clause :=
  clause 27424 "26.1.1" "1b236940ad41c63e" [
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»]
      { required := [.«云存储网关», .«本地部署», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«停服冻结并保留本地缓存但不可读»]
      { required := [.«云存储网关», .«本地部署», .«按量付费», .«首欠满二十四小时»],
        excluded := [.«充值足够清欠»] },
    express .user .permission .provider [.«经网关继续访问本地缓存»]
      { required := [.«云存储网关», .«本地部署», .«按量付费», .«已付清欠费»] }] (sources := [27372])

-- 云上 · 云存储网关且阿里云部署且按量付费且首次欠费时，用户可首次欠费起继续使用二十四小时
def paragraph_27599 : Clause :=
  clause 27599 "26.1.2" "929a3666737c72fe" [
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»]
      { required := [.«云存储网关», .«阿里云部署», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«暂停冻结保留缓存并计费»]
      { required := [.«云存储网关», .«阿里云部署», .«按量付费», .«首欠满二十四小时»],
        excluded := [.«充值足够清欠»] },
    express .provider .effect .user [.«停服并不可逆删除缓存»]
      { required := [.«云存储网关», .«阿里云部署», .«按量付费», .«首欠满十五日»],
        excluded := [.«十五日内付清欠费»] }] (sources := [27372])

-- 转付 · “按照通用条款”是否带入持续使用条件与例外，及“视为继续订购、使用”的独立效果分别查验
def paragraph_27821 : Clause :=
  clause 27821 "26.2" "afbd1a0c14dfeae0" [
    express .provider .effect .user [.«视为续订使用按量网关并计费»]
      { required := [.«云存储网关», .«固期或资源包»],
        excluded := [.«续购固期或资源包»],
        alternatives := [.«服务用尽», .«服务到期»] } (reading := .gatewayDeemed),
    express .provider .effect .user [.«视为续订使用按量网关并计费»]
      { required := [.«云存储网关», .«固期或资源包», .«继续使用», .«有后付费服务»],
        excluded := [.«法定例外», .«双方另约», .«续购固期或资源包»],
        alternatives := [.«服务用尽», .«服务到期»] } (reading := .gatewayContinued)] (sources := [2438])

-- 对象 · 云存储网关且通过网关使用OSS时，用户应开通订购并另付对象存储费用
def paragraph_27930 : Clause :=
  clause 27930 "26.3" "f3be382ebbfa2706" [
    express .user .duty .provider [.«开通订购并另付对象存储费用»] { required := [.«云存储网关», .«通过网关使用OSS»] },
    express .provider .duty .user [.«依对象存储条款和SLA提供OSS»]
      { required := [.«云存储网关», .«通过网关使用OSS»] }]
    (needs := ["对象存储服务条款", "对象存储SLA"])

-- 转换 · 云存储网关时，平台对应的效果为提供协议转换
def paragraph_28017 : Clause :=
  clause 28017 "26.4" "ad9d532faf3d4130" [
    express .provider .effect .user [.«提供协议转换»] { required := [.«云存储网关»] },
    express .provider .noDuty .user [.«存储用户数据»] { required := [.«云存储网关»] },
    express .user .duty .provider [.«妥善存储»] { required := [.«云存储网关»] },
    express .user .advice .provider [.«按需备份»] { required := [.«云存储网关»] }]

-- 对象 · 服务含官网所示专家分析诊断和相关技术网络支持
def paragraph_28100 : Clause :=
  clause 28100 "27.1" "93e7874e894ffd58" [] (reason := "服务含官网所示专家分析诊断和相关技术网络支持")

-- 授权 · 数据库专家时，用户应授必要数据库权限
def paragraph_28248 : Clause :=
  clause 28248 "27.2" "22e4b5c25480b21b" [
    express .user .duty .provider [.«授必要数据库权限»] { required := [.«数据库专家»] },
    express .provider .duty .user [.«依约提供服务»] { required := [.«数据库专家»] },
    express .provider .ban .user [.«将采集数据用于未授权许可用途»] { required := [.«数据库专家»] }]

-- 实例 · 数据库专家时，用户应仅用有权限实例
def paragraph_28330 : Clause :=
  clause 28330 "27.3" "c1a5bbd351e38301" [
    express .user .duty .provider [.«仅用有权限实例»] { required := [.«数据库专家»] },
    express .provider .power .user [.«立即终止使用»] { required := [.«数据库专家», .«所用实例无权限»] },
    express .user .liability .provider [.«平台及任何第三方全部损失»] { required := [.«数据库专家», .«所用实例无权限致损»] }]

-- 建议 · 数据库专家时，平台应勤勉服务
def paragraph_28438 : Clause :=
  clause 28438 "27.4" "da86af1fe0774959" [
    express .provider .duty .user [.«勤勉服务»] { required := [.«数据库专家»] },
    express .parties .effect .provider [.«技术成果仅为当时建议»] { required := [.«数据库专家»] },
    express .provider .noDuty .user [.«保证成果准确有效可持续»] { required := [.«数据库专家»] }]

-- 实例 · 智能推荐且包年包月时，双方对应的效果为先付后用
def paragraph_28609 : Clause :=
  clause 28609 "28.1" "f03cdd1bd8d6d9aa" [
    express .parties .effect .provider [.«先付后用»] { required := [.«智能推荐», .«包年包月»] },
    express .provider .effect .user [.«停服禁获取结果和修改升级»] { required := [.«智能推荐», .«包年包月», .«实例到期»] },
    express .provider .effect .user [.«保留实例并收租»] { required := [.«智能推荐», .«包年包月», .«到期七日内»] },
    express .user .duty .provider [.«支付实例租费»] { required := [.«智能推荐», .«包年包月», .«到期七日内»] },
    express .provider .effect .user [.«恢复服务»] { required := [.«智能推荐», .«包年包月», .«到期七日内续费»] },
    express .provider .effect .user [.«清空实例释放相关数据»]
      { required := [.«智能推荐», .«包年包月», .«到期满七日»],
        excluded := [.«续费»] }]

-- 免费 · 云解析DNS且免费版且适用法律允许时，平台声明免于承担使用不能使用免费版的个人商业及经济损害风险
def paragraph_28817 : Clause :=
  clause 28817 "29.1" "f7d2e5990fa07bba" [
    express .provider .disclaimer .user [.«使用不能使用免费版的个人商业及经济损害风险»]
      { required := [.«云解析DNS», .«免费版», .«适用法律允许»] }]

-- 接口 · 云解析DNS且通过云解析API使用时，用户应遵守相关API规则
def paragraph_28961 : Clause :=
  clause 28961 "29.2" "5cdd40675640632a" [
    express .user .duty .provider [.«遵守相关API规则»]
      { required := [.«云解析DNS», .«通过云解析API使用»] }]
    (needs := ["云解析API使用规则"])

-- 降级 · 云解析DNS且付费版时，双方对应的效果为包年包月付费后开通
def paragraph_29015 : Clause :=
  clause 29015 "29.3" "d9faa7e494f94b73" [
    express .parties .effect .provider [.«包年包月付费后开通»] { required := [.«云解析DNS», .«付费版»] },
    express .user .duty .provider [.«及时续费»] { required := [.«云解析DNS», .«付费版», .«需继续使用»] },
    express .user .permission .provider [.«到期六自然日内正常使用»]
      { required := [.«云解析DNS», .«付费版», .«服务到期»] },
    express .provider .effect .user [.«第七自然日自动降级免费并释放实例保留付费集群数据»]
      { required := [.«云解析DNS», .«付费版», .«六自然日内未续»] },
    express .provider .effect .user [.«释放日后第七自然日内删除付费集群数据»]
      { required := [.«云解析DNS», .«付费版实例已释放»] }]

-- 免费 · 系统运维管理时，平台对应的效果为目前不收费
def paragraph_29230 : Clause :=
  clause 29230 "30.1" "86e6d9f952a2565c" [
    express .provider .effect .user [.«目前不收费»] { required := [.«系统运维管理»] },
    express .provider .possibility .user [.«日后收费»] { required := [.«系统运维管理»] },
    express .provider .duty .user [.«收费前提前通知»] { required := [.«系统运维管理», .«将商业收费»] }]

-- 自行 · 系统运维管理且执行所列操作时，用户对应的效果为自动化编排及补丁修复重启视为自行操作并自担后果
def paragraph_29314 : Clause :=
  clause 29314 "30.2" "64e52249bb276695" [
    express .user .effect .provider [.«自动化编排及补丁修复重启视为自行操作并自担后果»]
      { required := [.«系统运维管理», .«执行所列操作»] }]

-- 模板 · 系统运维管理且平台按设定创建修改管理释放服务时，用户对应的效果为平台按用户设置进行服务管理视为自行操作并自担后果
def paragraph_29413 : Clause :=
  clause 29413 "30.2.1" "179c0dc7607deeb6" [
    express .user .effect .provider [.«平台按用户设置进行服务管理视为自行操作并自担后果»]
      { required := [.«系统运维管理», .«平台按设定创建修改管理释放服务»] }] (sources := [29314])

-- 关联 · 系统运维管理且获得使用其他付费服务，排除双方另约时，用户应按时价付其他服务费并遵守相应条款
def paragraph_29503 : Clause :=
  clause 29503 "30.2.2" "d18f9fe7987f7117" [
    express .user .duty .provider [.«按时价付其他服务费并遵守相应条款»]
      { required := [.«系统运维管理», .«获得使用其他付费服务»],
        excluded := [.«双方另约»] }]
    (needs := ["相关付费服务条款"])

-- 接口 · 系统运维管理且确认服务条款时，平台可使用用户开放API提供指定运维
def paragraph_29607 : Clause :=
  clause 29607 "30.2.3" "7b41228d43fe8c98" [
    express .provider .permission .user [.«使用用户开放API提供指定运维»] { required := [.«系统运维管理», .«确认服务条款»] }]

-- 实例 · 视频监控且后付按量且余额不足支付账单时，用户可续用二十四小时
def paragraph_29697 : Clause :=
  clause 29697 "31.1" "868db60da6078f92" [
    express .user .permission .provider [.«续用二十四小时»]
      { required := [.«视频监控», .«后付按量», .«余额不足支付账单»] },
    express .provider .effect .user [.«停服仍存实例信息»]
      { required := [.«视频监控», .«后付按量», .«欠费满二十四小时»],
        excluded := [.«充值并结清»] },
    express .provider .effect .user [.«删除实例»]
      { required := [.«视频监控», .«后付按量», .«欠费满七日»],
        excluded := [.«充值并结清»] }]

-- 计费 · Serverless应用引擎时，用户可先开通后使用
def paragraph_29843 : Clause :=
  clause 29843 "32.1" "a8a009db7dd7a7cd" [
    express .user .permission .provider [.«先开通后使用»] { required := [.«Serverless应用引擎»] },
    express .provider .effect .user [.«按小时扣前一小时费用»] { required := [.«Serverless应用引擎»] }]

-- 实例 · Serverless应用引擎且余额不足欠费时，用户对应的效果为不能新建扩容或对现有实例部署重启改规格
def paragraph_29901 : Clause :=
  clause 29901 "32.2" "8b94b009d6fe8dd1" [
    express .user .effect .provider [.«不能新建扩容或对现有实例部署重启改规格»]
      { required := [.«Serverless应用引擎», .«余额不足欠费»] },
    express .user .permission .provider [.«欠费起续用已建实例七日»]
      { required := [.«Serverless应用引擎», .«余额不足欠费»] },
    express .provider .effect .user [.«续用期间持续计费»] { required := [.«Serverless应用引擎», .«欠费续用已建实例»] }]

-- 释放 · Serverless应用引擎且欠费满七日，排除补缴全部账单时，平台对应的效果为终止释放实例并不可逆删除数据
def paragraph_29993 : Clause :=
  clause 29993 "32.3" "48e02ebc652d02f8" [
    express .provider .effect .user [.«终止释放实例并不可逆删除数据»]
      { required := [.«Serverless应用引擎», .«欠费满七日»],
        excluded := [.«补缴全部账单»] }]

-- 流程 · 云工作流且后付按量且余额不足支付账单时，用户可续用二十四小时
def paragraph_30089 : Clause :=
  clause 30089 "33.1" "d7253aaf5884e457" [
    express .user .permission .provider [.«续用二十四小时»]
      { required := [.«云工作流», .«后付按量», .«余额不足支付账单»] },
    express .provider .effect .user [.«停止新建或执行新流程»]
      { required := [.«云工作流», .«后付按量», .«欠费满二十四小时»],
        excluded := [.«充值并结清»] },
    express .provider .effect .user [.«第七日起终止进行中流程»]
      { required := [.«云工作流», .«后付按量», .«欠费七日内未结清»] },
    express .provider .effect .user [.«不再存储流程与执行信息»]
      { required := [.«云工作流», .«后付按量», .«欠费三十日后»],
        excluded := [.«充值并结清»] }]

-- 实例 · NAT网关且固期或资源包且到期未及时续订时，用户对应的效果为不能继续使用
def paragraph_30273 : Clause :=
  clause 30273 "34.1" "b39d423a76f98e9b" [
    express .user .effect .provider [.«不能继续使用»] { required := [.«NAT网关», .«固期或资源包», .«到期未及时续订»] },
    express .provider .effect .user [.«释放实例»]
      { required := [.«NAT网关», .«包月或资源包», .«到期满七日»],
        excluded := [.«续费»] }]

-- 自动 · NAT网关且固期或资源包且到期未及时续订时，平台对应的效果为不自动开通创建按量服务
def paragraph_30377 : Clause :=
  clause 30377 "34.2" "5f1124f3743d2243" [
    express .provider .effect .user [.«不自动开通创建按量服务»]
      { required := [.«NAT网关», .«固期或资源包», .«到期未及时续订»] },
    express .user .advice .provider [.«及时续订或开通按量服务»] { required := [.«NAT网关», .«固期或资源包»] }]

-- 按量 · NAT网关且按量付费且首次欠费时，用户可首次欠费起继续使用二十四小时
def paragraph_30496 : Clause :=
  clause 30496 "34.3.1" "6a7ef790e2283825" [
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»]
      { required := [.«NAT网关», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«暂停并保留实例»]
      { required := [.«NAT网关», .«按量付费», .«首欠满二十四小时»],
        excluded := [.«充值足够清欠»] }]

-- 释放 · NAT网关且按量付费且首欠满七日，排除充值足够清欠时，平台对应的效果为释放实例
def paragraph_30586 : Clause :=
  clause 30586 "34.3.2" "21a4bfb4d1c08ff5" [
    express .provider .effect .user [.«释放实例»]
      { required := [.«NAT网关», .«按量付费», .«首欠满七日»],
        excluded := [.«充值足够清欠»] }]

-- 等级 · NAT网关且已购买时，平台应按官网SLA供给
def paragraph_30650 : Clause :=
  clause 30650 "34.4" "ab5a8d204198e44c" [
    express .provider .duty .user [.«按官网SLA供给»]
      { required := [.«NAT网关», .«已购买»] }]
    (needs := ["NAT网关服务等级协议"])

-- 升级 · NAT网关时，平台可能升级含新版本替代并停止旧版
def paragraph_30720 : Clause :=
  clause 30720 "34.5.1" "307b61308df545b4" [
    express .provider .possibility .user [.«升级含新版本替代并停止旧版»] { required := [.«NAT网关»] },
    express .provider .duty .user [.«提前至少七天公告或其他书面通知»] { required := [.«NAT网关», .«将升级NAT»] }]

-- 权限 · NAT网关且NAT升级，排除用户同意时，平台不得增加义务或减少权利
def paragraph_30837 : Clause :=
  clause 30837 "34.5.2" "7fc5dca1a3b7a885" [
    express .provider .ban .user [.«增加义务或减少权利»]
      { required := [.«NAT网关», .«NAT升级»],
        excluded := [.«用户同意»] },
    express .provider .possibility .user [.«经创建服务关联角色等取得其他资源访问权»]
      { required := [.«NAT网关», .«NAT升级»] },
    express .provider .duty .user [.«仅用于升级配置必要操作且不影响其他资源不另收费»]
      { required := [.«NAT网关», .«NAT升级取得权限»] },
    express .provider .duty .user [.«每次以公告站内信短信邮件等通知»] { required := [.«NAT网关», .«升级需获取权限»] }]

-- 企业 · 容器镜像且包年包月且企业版时，双方对应的效果为先付费后使用
def paragraph_31075 : Clause :=
  clause 31075 "35.1" "eb43656b86515a6a" [
    express .parties .effect .provider [.«先付费后使用»] { required := [.«容器镜像», .«包年包月», .«企业版»] },
    express .user .duty .provider [.«及时续费»] { required := [.«容器镜像», .«包年包月», .«企业版», .«需要继续使用»] }]

-- 到期 · 容器镜像且包年包月且到期未续费时，平台对应的效果为到期停止操作权限
def paragraph_31133 : Clause :=
  clause 31133 "35.2" "10c30448178a4b21" [
    express .provider .effect .user [.«到期停止操作权限»] { required := [.«容器镜像», .«包年包月», .«到期未续费»] },
    express .provider .effect .user [.«释放企业版实例»]
      { required := [.«容器镜像», .«包年包月», .«企业版», .«到期未续费», .«欠费满七日»] }]

-- 同步 · “并承担”的主语按紧邻阿里云或前句违约用户分别处理
def paragraph_31197 : Clause :=
  clause 31197 "35.3" "568eea7555455376" [
    express .user .duty .provider [.«镜像同步仅自用且遵守出口管制等法规»] { required := [.«容器镜像», .«使用镜像同步»] },
    express .user .ban .provider [.«非法目的或为第三方业务提供服务»] { required := [.«容器镜像», .«使用镜像同步»] },
    express .provider .power .user [.«立即终止使用»] { required := [.«容器镜像», .«违反同步用途约定»] },
    express .provider .liability .user [.«承担平台或第三方全部损失»]
      { required := [.«容器镜像», .«违反同步用途约定致损»] } (reading := .lossBySubject),
    express .user .liability .provider [.«承担平台或第三方全部损失»]
      { required := [.«容器镜像», .«违反同步用途约定致损»] } (reading := .lossByBreach)]

-- 预付 · 机器学习PAI且先付费，到期未续费或续费失败时，平台对应的效果为暂停服务
def paragraph_31361 : Clause :=
  clause 31361 "36.1" "6df8ebcdf8a4db41" [
    express .provider .effect .user [.«暂停服务»]
      { required := [.«机器学习PAI», .«先付费»],
        alternatives := [.«到期未续费», .«续费失败»] },
    express .provider .duty .user [.«恢复服务»] { required := [.«机器学习PAI», .«先付费», .«到期十五自然日内续费成功»] },
    express .provider .permission .user [.«期间继续保留数据»]
      { required := [.«机器学习PAI», .«先付费», .«到期十五自然日内»] },
    express .provider .effect .user [.«终止并不可逆清除全部数据»]
      { required := [.«机器学习PAI», .«先付费», .«到期满十五自然日»],
        excluded := [.«到期十五自然日内续费成功»] }]

-- 后付 · 机器学习PAI且后付费且已开通时，平台对应的效果为开通起按使用时长分周期计费扣款
def paragraph_31565 : Clause :=
  clause 31565 "36.2" "41a9e5c83922654a" [
    express .provider .effect .user [.«开通起按使用时长分周期计费扣款»]
      { required := [.«机器学习PAI», .«后付费», .«已开通»] },
    express .user .duty .provider [.«保持可用余额至少为上周期账单金额»] { required := [.«机器学习PAI», .«后付费»] },
    express .parties .effect .provider [.«进入欠费»]
      { required := [.«机器学习PAI», .«后付费», .«可用余额不足付上周期账单»] },
    express .provider .effect .user [.«暂停服务»] { required := [.«机器学习PAI», .«后付费», .«欠费超过二十四小时»] },
    express .provider .duty .user [.«恢复服务»] { required := [.«机器学习PAI», .«后付费», .«欠费起十五自然日内续费成功»] },
    express .provider .permission .user [.«期间继续保留数据»]
      { required := [.«机器学习PAI», .«后付费», .«欠费起十五自然日内»] },
    express .provider .effect .user [.«终止并不可逆清除全部数据»]
      { required := [.«机器学习PAI», .«后付费», .«实际欠费满十五自然日»],
        excluded := [.«欠费起十五自然日内续费成功»] },
    express .user .advice .provider [.«及时停用以结束计费»] { required := [.«机器学习PAI», .«后付费», .«不再需要使用»] },
    express .user .liability .provider [.«未停用所生费用»]
      { required := [.«机器学习PAI», .«后付费», .«不再需要使用»],
        excluded := [.«已停用»] }]

-- 合成 · 涉深度合成及大模型能力的下列提醒
def paragraph_31862 : Clause :=
  clause 31862 "36.3" "4c6e15d19df2be11" [] (reason := "涉深度合成及大模型能力的下列提醒")

-- 应用 · 机器学习PAI，自行开发模型或应用或对外提供服务时，用户应依技术支持或服务者身份遵守相关法规
def paragraph_31907 : Clause :=
  clause 31907 "36.3.1" "fc8cb6509b590dfb" [
    express .user .duty .provider [.«依技术支持或服务者身份遵守相关法规»]
      { required := [.«机器学习PAI»],
        alternatives := [.«自行开发模型或应用», .«对外提供服务»] },
    express .user .duty .provider [.«依法安全评估备案及算法备案»]
      { required := [.«机器学习PAI», .«提供的服务有舆论属性或动员能力»] }] (sources := [31862])

-- 三方 · 机器学习PAI且拟使用三方模型或技术服务时，用户应正式使用前阅读评估并同意第三方协议
def paragraph_32064 : Clause :=
  clause 32064 "36.3.2" "dfbe87570a83dc4e" [
    express .user .duty .provider [.«正式使用前阅读评估并同意第三方协议»]
      { required := [.«机器学习PAI», .«拟使用三方模型或技术服务»] },
    express .user .duty .provider [.«赔偿平台»]
      { required := [.«机器学习PAI», .«违反第三方协议致平台或关联方涉诉担责»] }] (sources := [31862])
    (needs := ["第三方服务协议及开源许可"])

-- 备案 · 机器学习PAI且平台内第三方模型服务时，平台对应的效果为声明非深度合成生成式服务或技术支持者
def paragraph_32297 : Clause :=
  clause 32297 "36.3.3" "dfda84750765bf4c" [
    express .provider .effect .user [.«声明非深度合成生成式服务或技术支持者»]
      { required := [.«机器学习PAI», .«平台内第三方模型服务»] },
    express .provider .duty .user [.«对托管内容作安全合规基础形式审查»]
      { required := [.«机器学习PAI», .«托管第三方模型代码技术»] },
    express .provider .noDuty .user [.«承诺第三方服务及输出时效可用安全合规»] { required := [.«机器学习PAI»] },
    express .user .duty .provider [.«自判担险并核查备案»] { required := [.«机器学习PAI», .«使用第三方模型»] },
    express .user .effect .provider [.«仅可调用作内部研究及测试»]
      { required := [.«机器学习PAI», .«使用第三方模型»],
        excluded := [.«第三方模型备案完成»] },
    express .user .duty .provider [.«依法另行履行监管备案»]
      { required := [.«机器学习PAI», .«第三方模型备案完成», .«开发应用向公众提供服务», .«涉及用户备案»] }] (sources := [31862])

-- 精调 · 机器学习PAI且优化调试训练或精调模型时，双方对应的效果为精调权属按说明公告或三方许可
def paragraph_32646 : Clause :=
  clause 32646 "36.3.4" "0d1a72b2f703f0ad" [
    express .parties .effect .provider [.«精调权属按说明公告或三方许可»]
      { required := [.«机器学习PAI», .«优化调试训练或精调模型»] },
    express .user .permission .provider [.«联系协商»]
      { required := [.«机器学习PAI», .«优化调试训练或精调模型»],
        excluded := [.«明确权属»] }] (sources := [31862])
    (needs := ["服务说明", "网站公告", "三方模型许可"])

-- 下架 · 机器学习PAI，监管要求或商业考虑时，平台有权无需事前通知中止关停下架三方服务
def paragraph_32766 : Clause :=
  clause 32766 "36.3.5" "e3e07e510381a887" [
    express .provider .power .user [.«无需事前通知中止关停下架三方服务»]
      { required := [.«机器学习PAI»],
        alternatives := [.«监管要求», .«商业考虑»] },
    express .provider .duty .user [.«合理时间事后通知»]
      { required := [.«机器学习PAI», .«已中止关停下架三方服务»] }] (sources := [31862])

-- 支持 · 机器学习PAI时，平台无须提供三方模型技术服务客服
def paragraph_32851 : Clause :=
  clause 32851 "36.3.6" "6ecfdd4191b6b51a" [
    express .provider .noDuty .user [.«提供三方模型技术服务客服»] { required := [.«机器学习PAI»] },
    express .user .advice .provider [.«直接联系第三方»]
      { required := [.«机器学习PAI», .«需三方支持»] }] (sources := [31862])

-- 代码 · 所列风险属平台说明，禁令不以实际链接为条件
def paragraph_32913 : Clause :=
  clause 32913 "36.4" "85fbd739e01bec09" [
    express .user .ban .provider [.«以任何方式使用AGPL许可代码模型等内容»]
      { required := [.«机器学习PAI»] }]
    (needs := ["AGPL许可"])

-- 绘图 · 机器学习PAI且使用PAIArtlab时，用户应阅读并遵守Artlab协议
def paragraph_33226 : Clause :=
  clause 33226 "36.5" "73f5ea18c34d86b6" [
    express .user .duty .provider [.«阅读并遵守Artlab协议»]
      { required := [.«机器学习PAI», .«使用PAIArtlab»] }]
    (needs := ["PAIArtlab服务协议"])

-- 暂停 · 数据总线且首次欠费时，用户可首次欠费起继续使用二十四小时
def paragraph_33286 : Clause :=
  clause 33286 "37.1" "f5cbee2648dae8fb" [
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»] { required := [.«数据总线», .«首次欠费»] },
    express .provider .effect .user [.«暂停并存储数据持续计费»]
      { required := [.«数据总线», .«首欠满二十四小时»],
        excluded := [.«成功付费足以清欠»] }]

-- 删除 · 数据总线且暂停满七日，排除充值足够清欠时，平台对应的效果为终止停供及不可逆清空总线全部数据
def paragraph_33374 : Clause :=
  clause 33374 "37.2" "2293a17d11ea4c4b" [
    express .provider .effect .user [.«终止停供及不可逆清空总线全部数据»]
      { required := [.«数据总线», .«暂停满七日»],
        excluded := [.«充值足够清欠»] }]

-- 交付 · 按特定组织登录与所选SOW区分付费副本、自购底座、增值服务和第三方应用。升级须取得允许以后免再同意的同意
def paragraph_33485 : Clause :=
  clause 33485 "38.1" "f1270e4b2bfe0d0d" [
    express .parties .effect .provider [.«功能按SOW不含另购资源集成增值及第三方应用等»] { required := [.«专属钉钉»] },
    express .organization .ban .provider [.«在应用市场发行或向企业外分发专属包»]
      { required := [.«专属钉钉», .«开通专属APP»] },
    express .provider .duty .organization [.«一年最多四次同时提供四种系统独立打包»]
      { required := [.«专属钉钉», .«开通专属APP», .«不影响用户功能»] },
    express .organization .duty .provider [.«取得最终用户同意钉钉可免另行同意升级»]
      { required := [.«专属钉钉», .«开通专属APP»] },
    express .organization .duty .provider [.«确保具备密级评定或商密资质并保证第三方依法协查履行义务»]
      { required := [.«专属钉钉», .«自主加密»] },
    express .provider .power .organization [.«要求出示资质»] { required := [.«专属钉钉», .«自主加密»] },
    express .provider .effect .user [.«仅平台接入技术由客户或第三方提供相关服务»] { required := [.«专属钉钉», .«自主加密»] },
    express .organization .ban .provider [.«就自主加密向提供者主张责任»]
      { required := [.«专属钉钉», .«自主加密»] }]
    (needs := ["所选服务SOW"])

-- 许可 · 专属钉钉时，双方对应的效果为钉钉中国或关联方有所有权知识产权并保留未授权益
def paragraph_34277 : Clause :=
  clause 34277 "38.2" "6bb4f09a25155e3e" [
    express .parties .effect .provider [.«钉钉中国或关联方有所有权知识产权并保留未授权益»] { required := [.«专属钉钉»] },
    express .organization .permission .provider [.«合作范围内非独占限量使用»]
      { required := [.«专属钉钉», .«购买的最终客户»] },
    express .organization .ban .provider [.«转授权或转让»] { required := [.«专属钉钉», .«购买的最终客户»] },
    express .organization .duty .provider [.«确保自身及终客不反向转换提取源码等», .«确保自身及终端用户不改删通知标识»]
      { required := [.«专属钉钉»] },
    express .user .duty .provider [.«使用前确认同意钉钉服务隐私声明及其他专属规则»]
      { required := [.«专属钉钉», .«最终用户»] }]
    (needs := ["钉钉服务协议", "钉钉隐私政策", "法律声明及其他规则"])

-- 类型 · 预付与后付两类
def paragraph_34702 : Clause :=
  clause 34702 "39.1" "6855020af482117c" [] (reason := "预付与后付两类")

-- 预付 · 跨指第三十八条第二款对应专属钉钉权益，并未在本段解释引用偏移
def paragraph_34735 : Clause :=
  clause 34735 "39.1.1" "d5089c2946a3abc3" [
    express .parties .effect .provider [.«包年包月先付费到期自动释放»] { required := [.«DataWorks», .«先付费»] },
    express .user .duty .provider [.«提前续费»]
      { required := [.«DataWorks», .«先付费», .«需继续使用»] }] (sources := [34702])
    (needs := ["第38点2条"])

-- 后付 · DataWorks且后付费时，平台对应的效果为按时长分周期开账扣费
def paragraph_34809 : Clause :=
  clause 34809 "39.1.2" "c30ee4eb3508a924" [
    express .provider .effect .user [.«按时长分周期开账扣费»] { required := [.«DataWorks», .«后付费»] },
    express .provider .duty .user [.«延续二十四小时且第十二和二十三小时提醒»]
      { required := [.«DataWorks», .«后付费», .«欠费»] },
    express .provider .effect .user [.«停用»]
      { required := [.«DataWorks», .«后付费», .«欠费超过二十四小时»] }] (sources := [34702])

-- 规则 · DataWorks且先付费时，用户可设置自动不续或手动续费
def paragraph_34931 : Clause :=
  clause 34931 "39.2" "57c9bb5ecf4a17c1" [
    express .user .permission .provider [.«设置自动不续或手动续费»] { required := [.«DataWorks», .«先付费»] }]

-- 增值 · DataWorks且增值版本时，平台应提前七三一日向主账号手机邮箱等发到期通知
def paragraph_34973 : Clause :=
  clause 34973 "39.3" "e66b725edda04d63" [
    express .provider .duty .user [.«提前七三一日向主账号手机邮箱等发到期通知»] { required := [.«DataWorks», .«增值版本»] },
    express .provider .effect .user [.«到期立即停特有功能并降基础版保留实体»]
      { required := [.«DataWorks», .«增值版本», .«到期前未续费»] },
    express .user .effect .provider [.«再使用需重新购买»]
      { required := [.«DataWorks», .«增值版本», .«已降级»] }]
    (needs := ["降级功能变化清单"])

-- 独享 · DataWorks且独享资源时，平台应提前七三一日向主账号手机邮箱等发到期通知
def paragraph_35202 : Clause :=
  clause 35202 "39.4" "5ee6493f510dd688" [
    express .provider .duty .user [.«提前七三一日向主账号手机邮箱等发到期通知»] { required := [.«DataWorks», .«独享资源»] },
    express .provider .effect .user [.«到期立即停订单资源服务并保留七日»]
      { required := [.«DataWorks», .«独享资源», .«到期前未续费»] },
    express .provider .effect .user [.«释放实例»] { required := [.«DataWorks», .«独享资源», .«到期七日内未续»] }]

-- 占用 · DataWorks时，用户应开通后及时使用
def paragraph_35332 : Clause :=
  clause 35332 "39.5" "531d77cf1363e3b9" [
    express .user .duty .provider [.«开通后及时使用»] { required := [.«DataWorks»] },
    express .provider .power .user [.«回收资源»]
      { required := [.«DataWorks», .«占用未实际使用»],
        excluded := [.«已付任何服务费»] }]

-- 分析 · DataWorks时，平台对应的效果为分析任务日志访问记录等并提供参考结果
def paragraph_35396 : Clause :=
  clause 35396 "39.6" "b3a722b0b2cde7dd" [
    express .provider .effect .user [.«分析任务日志访问记录等并提供参考结果»] { required := [.«DataWorks»] },
    express .provider .noDuty .user [.«保证百分百准确»] { required := [.«DataWorks»] },
    express .user .advice .provider [.«按实际调整不良行为»] { required := [.«DataWorks»] },
    express .provider .disclaimer .user [.«依分析进一步行为引起损失»] { required := [.«DataWorks»] }]

-- 计算 · DataWorks且安全管理识别扫描时，平台可使用用户计算资源
def paragraph_35547 : Clause :=
  clause 35547 "39.7" "073119c88bc3db62" [
    express .provider .permission .user [.«使用用户计算资源»] { required := [.«DataWorks», .«安全管理识别扫描»] }]

-- 样例 · DataWorks且提供识别结果辅助判断时，平台可暂存一条识别结果作样例
def paragraph_35593 : Clause :=
  clause 35593 "39.8" "7c93d1a2b56c5c38" [
    express .provider .permission .user [.«暂存一条识别结果作样例»]
      { required := [.«DataWorks», .«提供识别结果辅助判断»] }]

-- 结构 · DataWorks且提供数据管理安全等服务时，平台可使用表结构与访问记录
def paragraph_35658 : Clause :=
  clause 35658 "39.9" "03f730e8e9a87793" [
    express .provider .permission .user [.«使用表结构与访问记录»]
      { required := [.«DataWorks», .«提供数据管理安全等服务»] }]

-- 限制 · DataWorks时，平台对应的效果为仅分析部分安全层面
def paragraph_35713 : Clause :=
  clause 35713 "39.10" "04981e9d0c84fc1a" [
    express .provider .effect .user [.«仅分析部分安全层面»] { required := [.«DataWorks»] },
    express .provider .noDuty .user [.«为所有安全行为兜底»] { required := [.«DataWorks»] }]

-- 资源 · DataWorks时，用户可接入自有计算作调度或同步资源组
def paragraph_35765 : Clause :=
  clause 35765 "39.11" "cad3ab4c2f408de6" [
    express .user .permission .provider [.«接入自有计算作调度或同步资源组»] { required := [.«DataWorks»] },
    express .provider .noDuty .user [.«保证任务执行和数据保存导入导出正确»]
      { required := [.«DataWorks», .«自定义资源组»] },
    express .provider .disclaimer .user [.«资源组自身或相关网络故障责任»]
      { required := [.«DataWorks», .«自定义资源组»] },
    express .provider .power .user [.«追偿»] { required := [.«DataWorks», .«自定义资源组致连带事故»] }]

-- 访问 · DataWorks时，平台可经指定开放白名单访问使用计算资源
def paragraph_35977 : Clause :=
  clause 35977 "39.12" "61f40f3ab138c5ae" [
    express .provider .permission .user [.«经指定开放白名单访问使用计算资源»] { required := [.«DataWorks»] },
    express .provider .disclaimer .user [.«白名单引擎故障责任»]
      { required := [.«DataWorks»],
        excluded := [.«平台或DataWorks造成»] }]

-- 来源 · DataWorks时，平台对应的效果为仅提供技术服务
def paragraph_36078 : Clause :=
  clause 36078 "39.13" "7ebe6a3f1a8e0388" [
    express .provider .effect .user [.«仅提供技术服务»] { required := [.«DataWorks»] },
    express .user .duty .provider [.«确认来源处理合法并有充分授权»] { required := [.«DataWorks», .«处理数据»] },
    express .user .liability .provider [.«独立承担数据处理责任»] { required := [.«DataWorks», .«处理数据»] }]

-- 对象 · 本段自称第三十九条，定义的对象仍指专属集群及技术网络支持
def paragraph_36209 : Clause :=
  clause 36209 "40.1" "cb1389eee944925d" [] (reason := "本段自称第三十九条，定义的对象仍指专属集群及技术网络支持")

-- 运维 · CDDC时，平台应负责数据库以下及所供软件运维
def paragraph_36333 : Clause :=
  clause 36333 "40.2" "873049f02c26cdac" [
    express .provider .duty .user [.«负责数据库以下及所供软件运维»] { required := [.«CDDC»] },
    express .user .duty .provider [.«负责数据库之上应用运维»] { required := [.«CDDC»] }]

-- 到期 · 本段引用第三十九条第四款，所指正文是DataWorks独享资源，未自行修补编号
def paragraph_36421 : Clause :=
  clause 36421 "40.3" "7d7ca0c3cf36fd2e" [
    express .parties .effect .provider [.«预付到期自动释放»] { required := [.«CDDC»] },
    express .user .duty .provider [.«提前续费»]
      { required := [.«CDDC», .«需继续使用»] }]
    (needs := ["第39点4条"])

-- 选择 · CDDC时，用户可设置自动不续或手动续费
def paragraph_36484 : Clause :=
  clause 36484 "40.4" "bd93589422aa5bc8" [
    express .user .permission .provider [.«设置自动不续或手动续费»] { required := [.«CDDC»] }]

-- 未续 · 区分所有未续费均处理与排除书面停用两种读法
def paragraph_36526 : Clause :=
  clause 36526 "40.4.1" "29d4aba18ae78d85" [
    express .provider .effect .user [.«暂停冻结仍存储计费»]
      { required := [.«CDDC», .«到期前未续费»] } (reading := .clusterParallel),
    express .provider .effect .user [.«暂停冻结仍存储计费»]
      { required := [.«CDDC», .«到期前未续费»],
        excluded := [.«到期前书面通知不再使用»] } (reading := .writtenSwitch),
    express .provider .effect .user [.«终止停供及不可逆清空所存全部数据»]
      { required := [.«CDDC», .«暂停满七日»],
        excluded := [.«续费且足以支付欠费»] }] (sources := [36484])

-- 停用 · CDDC时，用户可到期前书面通知不再使用
def paragraph_36673 : Clause :=
  clause 36673 "40.4.2" "5ab19dec7e1c452b" [
    express .user .permission .provider [.«到期前书面通知不再使用»] { required := [.«CDDC»] },
    express .provider .effect .user [.«到期后不存不计费并终止不可逆清空数据»]
      { required := [.«CDDC», .«到期前书面通知不再使用», .«服务到期»] }] (sources := [36484])

-- 个资 · 地址标准化时，平台不得故意识别提取收集或单独存储业务数据中个人信息、与平台其他数据关联融合
def paragraph_36798 : Clause :=
  clause 36798 "41.1" "8e41c32837581da2" [
    express .provider .ban .user [.«故意识别提取收集或单独存储业务数据中个人信息», .«与平台其他数据关联融合»]
      { required := [.«地址标准化»] },
    express .provider .effect .user [.«含个资业务数据仅用于改进优化»] { required := [.«地址标准化»] }]

-- 采集 · VR成像仪时，用户应仅限约定营业场所采集空间商品数据
def paragraph_36948 : Clause :=
  clause 36948 "42.1" "3aaddf32022ddd2d" [
    express .user .duty .provider [.«仅限约定营业场所采集空间商品数据»] { required := [.«VR成像仪»] },
    express .user .ban .provider [.«移动或个人信息采集及公共区域采集»] { required := [.«VR成像仪»] },
    express .user .liability .provider [.«风险后果及平台全部损失»] { required := [.«VR成像仪», .«违反采集限制»] }]

-- 限制 · VR成像仪时，用户不得复制翻译修改适应增强反编译拆卸出售转租或商业利用成像仪
def paragraph_37091 : Clause :=
  clause 37091 "42.2" "a630a1089f1ed32c" [
    express .user .ban .provider [.«复制翻译修改适应增强反编译拆卸出售转租或商业利用成像仪»] { required := [.«VR成像仪»] },
    express .user .duty .provider [.«约束相关雇员代理遵约»] { required := [.«VR成像仪»] },
    express .user .liability .provider [.«相关人员违反视同自身违约»] { required := [.«VR成像仪», .«相关人员违反»] }]

-- 自用 · 末句损失负担主语保留紧邻与违约方两读
def paragraph_37235 : Clause :=
  clause 37235 "42.3" "bcd2bdf797957db3" [
    express .user .duty .provider [.«仅自用并遵守适用出口管制等法律»] { required := [.«VR成像仪»] },
    express .user .ban .provider [.«非法目的或为第三方业务提供服务»] { required := [.«VR成像仪»] },
    express .provider .power .user [.«立即终止使用»] { required := [.«VR成像仪», .«违反成像仪约定»] },
    express .provider .liability .user [.«承担平台或第三方全部损失»]
      { required := [.«VR成像仪», .«违反成像仪约定致损»] } (reading := .lossBySubject),
    express .user .liability .provider [.«承担平台或第三方全部损失»]
      { required := [.«VR成像仪», .«违反成像仪约定致损»] } (reading := .lossByBreach)]

-- 按量 · 数据湖构建时，平台对应的效果为按小时扣前一小时费用
def paragraph_37383 : Clause :=
  clause 37383 "43.1" "1552f3ddbaae25c0" [
    express .provider .effect .user [.«按小时扣前一小时费用»] { required := [.«数据湖构建»] },
    express .user .duty .provider [.«确保余额充足»] { required := [.«数据湖构建»] }]

-- 停服 · 数据湖构建且余额不足支付账单时，双方对应的效果为进入欠费
def paragraph_37455 : Clause :=
  clause 37455 "43.2" "6142ff3a9145a74f" [
    express .parties .effect .provider [.«进入欠费»] { required := [.«数据湖构建», .«余额不足支付账单»] },
    express .provider .effect .user [.«停止部分或全部服务且未停服务持续计费»] { required := [.«数据湖构建», .«欠费»] }]

-- 元数据 · 数据湖构建且欠费时，用户可欠费起七日内使用元数据服务
def paragraph_37523 : Clause :=
  clause 37523 "43.2.1" "844cf74d58daffa2" [
    express .user .permission .provider [.«欠费起七日内使用元数据服务»] { required := [.«数据湖构建», .«欠费»] },
    express .provider .effect .user [.«停止元数据服务»]
      { required := [.«数据湖构建», .«欠费满七日»],
        excluded := [.«补缴全部账单»] }] (sources := [37455])

-- 作业 · 数据湖构建且欠费时，用户对应的效果为不能执行新入湖作业
def paragraph_37605 : Clause :=
  clause 37605 "43.2.2" "a80c2245e49ac366" [
    express .user .effect .provider [.«不能执行新入湖作业»] { required := [.«数据湖构建», .«欠费»] },
    express .user .permission .provider [.«已运行入湖作业续行七天»] { required := [.«数据湖构建», .«欠费»] },
    express .provider .effect .user [.«停止所有入湖作业»]
      { required := [.«数据湖构建», .«欠费满七日»],
        excluded := [.«补缴全部账单»] }] (sources := [37455])

-- 模板 · 数据湖构建且欠费时，用户对应的效果为不能新建入湖模板
def paragraph_37695 : Clause :=
  clause 37695 "43.2.3" "0228c24340d1fec6" [
    express .user .effect .provider [.«不能新建入湖模板»] { required := [.«数据湖构建», .«欠费»] },
    express .provider .effect .user [.«清空全部入湖模板»]
      { required := [.«数据湖构建», .«欠费满三十日»],
        excluded := [.«补缴全部账单»] }] (sources := [37455])

-- 主体 · 含智能外呼、联络、对话及分析、语音和催收等，区分所购功能
def paragraph_37774 : Clause :=
  clause 37774 "44.1" "a81d30365151c0d6" [
    express .parties .effect .provider [.«依具体功能由通义云启或阿里巴巴云计算北京提供»] { required := [.«伶鹊»] },
    express .user .duty .provider [.«遵守本节»] { required := [.«伶鹊», .«开通使用»] }]

-- 指示 · 伶鹊，排除履行法定义务或监管明确指令时，平台应仅依用户指示分析处理
def paragraph_37998 : Clause :=
  clause 37998 "44.2" "81f9ffd00dae5a2b" [
    express .provider .duty .user [.«仅依用户指示分析处理»]
      { required := [.«伶鹊»],
        excluded := [.«履行法定义务», .«监管明确指令»] },
    express .user .effect .provider [.«上传提供发布传输记录信息为业务数据并遵守相应规则»] { required := [.«伶鹊»] }]

-- 权利 · 伶鹊时，用户应确保数据真实全面源自自身合法拥有资源并有相应权利
def paragraph_38115 : Clause :=
  clause 38115 "44.2.1" "b8a084035523fc7c" [
    express .user .duty .provider [.«确保数据真实全面源自自身合法拥有资源并有相应权利»] { required := [.«伶鹊»] },
    express .user .duty .provider [.«确保收用合法且收用及委托获充分授权»]
      { required := [.«伶鹊», .«业务数据含个人信息»] }] (sources := [37998])

-- 受托 · 伶鹊时，相关主体应平台受托关联方及授权伙伴限下列方式处理业务数据
def paragraph_38307 : Clause :=
  clause 38307 "44.2.2" "129163223fa90d4b" [
    express .group .duty .user [.«平台受托关联方及授权伙伴限下列方式处理业务数据»]
      { required := [.«伶鹊»] }] (sources := [37998])

-- 必要 · 伶鹊且提供服务所必需时，相关主体可为提供服务必要的处理
def paragraph_38359 : Clause :=
  clause 38359 "44.2.2(1)" "f5fe1409d5a5c34b" [
    express .group .permission .user [.«为提供服务必要的处理»]
      { required := [.«伶鹊», .«提供服务所必需»] }] (sources := [38307])

-- 记录 · 伶鹊且有文件记录指示时，相关主体可依约及有记录进一步指示处理
def paragraph_38384 : Clause :=
  clause 38384 "44.2.2(2)" "0a94fcd1203b8869" [
    express .group .permission .user [.«依约及有记录进一步指示处理»] { required := [.«伶鹊», .«有文件记录指示»] },
    express .group .ban .user [.«为自身目的处理»] { required := [.«伶鹊», .«依约依指示处理»] }] (sources := [38307])

-- 法定 · 伶鹊，落实法规要求或主管部门指示时，相关主体可处理业务数据
def paragraph_38430 : Clause :=
  clause 38430 "44.2.2(3)" "77cf7a3e38466ea0" [
    express .group .permission .user [.«处理业务数据»]
      { required := [.«伶鹊»],
        alternatives := [.«落实法规要求», .«主管部门指示»] }] (sources := [38307])

-- 训练 · 伶鹊，排除执行用户服务要求时，平台不得未经授权使用或披露业务数据
def paragraph_38473 : Clause :=
  clause 38473 "44.2.3" "c2b3ccf1744b109d" [
    express .provider .ban .user [.«未经授权使用或披露业务数据»]
      { required := [.«伶鹊»],
        excluded := [.«执行用户服务要求»] },
    express .provider .ban .user [.«用于训练平台模型»] { required := [.«伶鹊»], excluded := [.«明确授权训练»] },
    express .user .permission .provider [.«自行删除更改业务数据»] { required := [.«伶鹊»] },
    express .provider .duty .user [.«依指令同步处置»] { required := [.«伶鹊», .«用户删除或更改»] },
    express .user .advice .provider [.«谨慎删除更改»] { required := [.«伶鹊»] },
    express .provider .possibility .user [.«无法立即删除备份»] { required := [.«伶鹊», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储个资并限处理至备份可删或匿名化»] { required := [.«伶鹊», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«伶鹊»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }] (sources := [37998])

-- 语音 · 伶鹊时，平台可能接入第三方语音识别合成技术
def paragraph_38735 : Clause :=
  clause 38735 "44.2.4" "a737560ff69cc03a" [
    express .provider .possibility .user [.«接入第三方语音识别合成技术»] { required := [.«伶鹊»] },
    express .external .permission .user [.«处理必要范围业务数据»]
      { required := [.«伶鹊», .«接入第三方语音服务», .«实现相应功能»] }] (sources := [37998])

-- 范围 · 部分功能涉及深度合成和生成式服务，含文本图像音视频等能力
def paragraph_38830 : Clause :=
  clause 38830 "44.3" "54172938efe91b67" [] (reason := "部分功能涉及深度合成和生成式服务，含文本图像音视频等能力")

-- 对象 · 制作含上传复制存储发布传播及头像名称、音色和记录等
def paragraph_38965 : Clause :=
  clause 38965 "44.3.1" "ca3ebf1c7217d657" [] (sources := [38830]) (reason := "制作含上传复制存储发布传播及头像名称、音色和记录等")

-- 审核 · 伶鹊时，用户应行为合规遵守公序良俗
def paragraph_39087 : Clause :=
  clause 39087 "44.3.1(1)" "b96fcb794f92abca" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«伶鹊»] },
    express .user .ban .provider [.«输入生成反动色情暴力冒犯侮辱等不良信息»] { required := [.«伶鹊»] },
    express .provider .power .user [.«技术人工审核输入输出»] { required := [.«伶鹊»] },
    express .user .liability .provider [.«注册账号全部行为»] { required := [.«伶鹊»] }] (sources := [38965])

-- 授权 · 伶鹊时，用户应确保处理内容自有或获授权及依指示处理生成不侵权
def paragraph_39209 : Clause :=
  clause 39209 "44.3.1(2)" "675901c33b3fffed" [
    express .user .duty .provider [.«确保处理内容自有或获授权及依指示处理生成不侵权»]
      { required := [.«伶鹊»] }] (sources := [38965])

-- 标识 · 伶鹊时，用户应充分阅读理解并遵守生成合成标识要求
def paragraph_39331 : Clause :=
  clause 39331 "44.3.1(3)" "fdc5b5c3c5ffe127" [
    express .user .duty .provider [.«充分阅读理解并遵守生成合成标识要求»] { required := [.«伶鹊»] },
    express .user .liability .provider [.«后果及法律责任»] { required := [.«伶鹊», .«未依法标识致混淆误认»] },
    express .user .liability .provider [.«全部法律责任»]
      { required := [.«伶鹊», .«违反本条致平台或第三方损失»] }] (sources := [38965])

-- 删除 · 伶鹊时，用户承担的责任为所发布上传提供的内容
def paragraph_39491 : Clause :=
  clause 39491 "44.3.1(4)" "1e34f89261db47a7" [
    express .user .liability .provider [.«所发布上传提供的内容»] { required := [.«伶鹊»] },
    express .provider .disclaimer .user [.«创建传输内容公开显示或使用责任»] { required := [.«伶鹊», .«法律允许»] },
    express .provider .power .user [.«删除内容»]
      { required := [.«伶鹊»],
        alternatives := [.«平台认为违反法规协议政策», .«监管认为违反法规协议政策»] }] (sources := [38965])

-- 输出 · 伶鹊且深度合成或生成服务且享有上传内容合法知识产权，排除另有约定或法律法规另规时，用户对应的效果为享有输出知识产权
def paragraph_39616 : Clause :=
  clause 39616 "44.3.2" "21e8f8a710286870" [
    express .user .effect .provider [.«享有输出知识产权»]
      { required := [.«伶鹊», .«深度合成或生成服务», .«享有上传内容合法知识产权»],
        excluded := [.«另有约定», .«法律法规另规»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«伶鹊»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«伶鹊»] },
    express .provider .effect .user [.«原有成分权利不转移»]
      { required := [.«伶鹊»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }] (sources := [38830])

-- 依赖 · 伶鹊时，平台无须保证生成内容合规准确完整
def paragraph_39859 : Clause :=
  clause 39859 "44.3.3" "dc93864e04f6639e" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»] { required := [.«伶鹊»] },
    express .provider .effect .user [.«生成不代表平台观点且可能近似»] { required := [.«伶鹊»] },
    express .user .advice .provider [.«避免依赖并在商用前评估侵权风险»] { required := [.«伶鹊»] },
    express .provider .disclaimer .user [.«依赖致用户及下游损害»] { required := [.«伶鹊»] },
    express .user .duty .provider [.«确保输入输出合法»] { required := [.«伶鹊»] },
    express .user .liability .provider [.«自担输入输出后果»] { required := [.«伶鹊»] },
    express .user .duty .provider [.«赔偿平台及关联方»] { required := [.«伶鹊», .«因此造成损失»] },
    express .user .effect .provider [.«放弃向平台和其他客户提出相似索赔»]
      { required := [.«伶鹊», .«其他客户取得近似内容»] }] (sources := [38830])

-- 录音 · 伶鹊且使用录音时，用户应确保录音合规并获相关方合法授权
def paragraph_40240 : Clause :=
  clause 40240 "44.4" "45e018ec995dd6d6" [
    express .user .duty .provider [.«确保录音合规并获相关方合法授权»] { required := [.«伶鹊», .«使用录音»] },
    express .user .liability .provider [.«法律责任与经济损失»] { required := [.«伶鹊», .«违反录音要求引发不利影响»] },
    express .provider .disclaimer .user [.«违规录音责任»] { required := [.«伶鹊», .«违反录音要求引发不利影响»] }]

-- 用途 · 伶鹊时，用户应遵守法规监管及第三点二点一项
def paragraph_40393 : Clause :=
  clause 40393 "44.5" "979a05c287cee36a" [
    express .user .duty .provider [.«遵守法规监管及第三点二点一项»] { required := [.«伶鹊»] },
    express .user .ban .provider [.«恶意骚扰违法犯罪等禁止用途或侵害第三方权益»]
      { required := [.«伶鹊»] }] (sources := [1244])

-- 模板 · 伶鹊时，平台有权审核外发模板及单方判断是否违约
def paragraph_40530 : Clause :=
  clause 40530 "44.6" "e5d0ce299a84b121" [
    express .provider .power .user [.«审核外发模板及单方判断是否违约»] { required := [.«伶鹊»] },
    express .provider .noDuty .user [.«审核外发模板»] { required := [.«伶鹊»] },
    express .provider .effect .user [.«技术限制使用»] { required := [.«伶鹊», .«模板未通过审核»] },
    express .provider .power .user [.«拒绝发送»] { required := [.«伶鹊», .«信息违反法规监管或协议»] },
    express .provider .effect .user [.«不表示认可»] { required := [.«伶鹊», .«模板审核通过»] },
    express .provider .disclaimer .user [.«模板或所发信息责任»] { required := [.«伶鹊»] }]

-- 催收 · 仅指伶鹊智能催收的附加限制
def paragraph_40739 : Clause :=
  clause 40739 "44.7" "3da7766f572eb181" [] (reason := "仅指伶鹊智能催收的附加限制")

-- 建议 · 伶鹊且使用智能催收时，平台可能提供策略话术等辅助参考
def paragraph_40770 : Clause :=
  clause 40770 "44.7.1" "428055482013e5fb" [
    express .provider .possibility .user [.«提供策略话术等辅助参考»] { required := [.«伶鹊», .«使用智能催收»] },
    express .parties .effect .provider [.«不构成最终决定或征信服务»] { required := [.«伶鹊», .«使用智能催收»] },
    express .user .duty .provider [.«自行决定是否采纳调整执行»] { required := [.«伶鹊», .«使用智能催收»] },
    express .user .ban .provider [.«将输出作为信贷审批授信信用评估等依据»]
      { required := [.«伶鹊», .«使用智能催收»] }] (sources := [40739])

-- 行为 · 伶鹊且使用智能催收时，用户不得暴力威胁恐吓骚扰无关人员等非法催收
def paragraph_41046 : Clause :=
  clause 41046 "44.7.2" "cb3fa057ba3140f2" [
    express .user .ban .provider [.«暴力威胁恐吓骚扰无关人员等非法催收»] { required := [.«伶鹊», .«使用智能催收»] },
    express .user .duty .provider [.«遵守法规监管行业及频次时间限制»] { required := [.«伶鹊», .«使用智能催收»] },
    express .user .liability .provider [.«相关活动及后果»]
      { required := [.«伶鹊», .«使用智能催收»] }] (sources := [40739])

-- 处置 · 伶鹊，发现违规或有理由怀疑违规时，平台有权限改限功能冻结注销暂停终止或依法报送
def paragraph_41173 : Clause :=
  clause 41173 "44.8" "f40202f35fb52de7" [
    express .provider .power .user [.«限改限功能冻结注销暂停终止或依法报送»]
      { required := [.«伶鹊»],
        alternatives := [.«发现违规», .«有理由怀疑违规»] },
    express .user .duty .provider [.«积极说明举证等处理以避免减轻影响»]
      { required := [.«伶鹊», .«违约违法侵权致平台或伙伴受不利影响»] },
    express .user .duty .provider [.«依法相应赔偿»] { required := [.«伶鹊», .«违约违法侵权致平台或伙伴损失»] }]

-- 范围 · 数据安全中心且为提供服务且在授权范围内时，平台可扫描分类打标审计指定资产
def paragraph_41555 : Clause :=
  clause 41555 "45.1" "4efd48b207e676d7" [
    express .provider .permission .user [.«扫描分类打标审计指定资产»]
      { required := [.«数据安全中心», .«为提供服务», .«在授权范围内»] },
    express .user .advice .provider [.«注意授权范围有疑问联系客服»] { required := [.«数据安全中心»] },
    express .provider .duty .user [.«依设定出分析报告»] { required := [.«数据安全中心», .«已开通并授权»] },
    express .user .power .provider [.«指定页取消勾选授权范围终止服务»]
      { required := [.«数据安全中心», .«已开通使用», .«不再继续使用»] }]
    (needs := ["授权范围页面"])

-- 参考 · 数据安全中心时，平台应勤勉服务
def paragraph_41774 : Clause :=
  clause 41774 "45.2" "2599163a62bf8d0e" [
    express .provider .duty .user [.«勤勉服务»] { required := [.«数据安全中心»] },
    express .provider .noDuty .user [.«保证结果准确有效可持续或满足需要»] { required := [.«数据安全中心»] },
    express .parties .effect .provider [.«仅作业务风控参考»] { required := [.«数据安全中心»] },
    express .user .liability .provider [.«据结果行为的后果责任»] { required := [.«数据安全中心»] }]

-- 管理 · 终端访问控制系统时，组织应仅用于企业网络系统资源访问控制并确保管理对象合法授权
def paragraph_41965 : Clause :=
  clause 41965 "46.1" "3a82ff00822c597b" [
    express .organization .duty .provider [.«仅用于企业网络系统资源访问控制并确保管理对象合法授权»]
      { required := [.«终端访问控制系统»] },
    express .provider .power .organization [.«随时终止服务»]
      { required := [.«终端访问控制系统»],
        excluded := [.«获终端管理对象合法授权»] }]

-- 控制 · 办公安全平台时，组织应仅用于终端网络行为及企业资源访问控制并确保管理对象合法授权
def paragraph_42081 : Clause :=
  clause 42081 "47.1" "ab40ac3adfb98682" [
    express .organization .duty .provider [.«仅用于终端网络行为及企业资源访问控制并确保管理对象合法授权»]
      { required := [.«办公安全平台»] },
    express .provider .power .organization [.«随时终止服务»]
      { required := [.«办公安全平台»],
        excluded := [.«获终端管理对象合法授权»] }]

-- 内容 · 办公安全平台时，组织应负责管理对象发布内容合法并存访问日志
def paragraph_42192 : Clause :=
  clause 42192 "47.2" "4f0c16909c7b611d" [
    express .organization .duty .provider [.«负责管理对象发布内容合法并存访问日志»] { required := [.«办公安全平台»] },
    express .organization .liability .provider [.«相应结果和责任»]
      { required := [.«办公安全平台», .«管理对象发布违法违规内容»] }]

-- 软件 · 无影云电脑且预装或中心下载的第三方软件时，第三方应提供服务及技术支持
def paragraph_42304 : Clause :=
  clause 42304 "48.1" "51bc4cd03001086d" [
    express .external .duty .user [.«提供服务及技术支持»] { required := [.«无影云电脑», .«预装或中心下载的第三方软件»] },
    express .provider .disclaimer .user [.«第三方软件可用安全售后责任»]
      { required := [.«无影云电脑», .«预装或中心下载的第三方软件»] },
    express .user .duty .external [.«遵守第三方软件规则»] { required := [.«无影云电脑», .«使用第三方软件»] },
    express .user .duty .external [.«自行支付许可费»]
      { required := [.«无影云电脑», .«软件需付许可费方可使用»] }]
    (needs := ["第三方软件规则"])

-- 资源 · 无影云电脑或云应用且使用云资源时，用户应按对应标准支付云资源费
def paragraph_42486 : Clause :=
  clause 42486 "48.2" "a75e486e1a408efb" [
    express .user .duty .provider [.«按对应标准支付云资源费»] { required := [.«无影云电脑或云应用», .«使用云资源»] }]

-- 投诉 · 无影云电脑或云应用时，用户应确保上传应用及内容授权充分有效且不侵权
def paragraph_42543 : Clause :=
  clause 42543 "48.3" "a3c6d9deb5de8ac0" [
    express .user .duty .provider [.«确保上传应用及内容授权充分有效且不侵权»] { required := [.«无影云电脑或云应用»] },
    express .provider .duty .user [.«通知用户»] { required := [.«无影云电脑或云应用», .«第三方质疑投诉上传应用»] },
    express .user .duty .provider [.«按时说明举证»] { required := [.«无影云电脑或云应用», .«第三方质疑投诉上传应用»] },
    express .provider .power .user [.«提前终止服务»]
      { required := [.«无影云电脑或云应用», .«第三方质疑投诉上传应用»],
        alternatives := [.«未提供相反证据», .«逾期未反馈»] }]

-- 甄别 · 无影云电脑或云应用时，用户应甄别上传应用安全稳定合规并自担责任
def paragraph_42720 : Clause :=
  clause 42720 "48.4" "1e0c5cdb04918073" [
    express .user .duty .provider [.«甄别上传应用安全稳定合规并自担责任»] { required := [.«无影云电脑或云应用»] },
    express .provider .noDuty .user [.«保证上传应用安全稳定合规»] { required := [.«无影云电脑或云应用»] }]

-- 更新 · 无影云电脑或云应用时，平台有权不时更新组件服务版本
def paragraph_42802 : Clause :=
  clause 42802 "48.5" "fb43d5cce77706b7" [
    express .provider .power .user [.«不时更新组件服务版本»] { required := [.«无影云电脑或云应用»] },
    express .provider .duty .user [.«预先向用户或最终用户告知内容预计时间和必要指导»]
      { required := [.«无影云电脑或云应用», .«将更新»] },
    express .user .duty .provider [.«及时安装使用最新版»] { required := [.«无影云电脑或云应用»] },
    express .provider .disclaimer .user [.«功能异常责任»] { required := [.«无影云电脑或云应用», .«未及时更新致功能异常»] }]

-- 额度 · 无影云电脑或云应用时，平台对应的效果为依规格资源套餐按订购页收费
def paragraph_43043 : Clause :=
  clause 43043 "48.6" "7413d44eedef47a5" [
    express .provider .effect .user [.«依规格资源套餐按订购页收费»] { required := [.«无影云电脑或云应用»] },
    express .provider .possibility .user [.«启动消耗特定额度»] { required := [.«无影云电脑或云应用»] },
    express .user .advice .provider [.«购买前关注启动额度»]
      { required := [.«无影云电脑或云应用»] }]
    (needs := ["产品订购页"])

-- 微软 · 本节微软产品指所供镜像操作系统和桌面应用
def paragraph_43169 : Clause :=
  clause 43169 "48.7" "496a6cafaceeb6a1" [] (reason := "本节微软产品指所供镜像操作系统和桌面应用")

-- 权属 · 无影云电脑或云应用且微软产品时，双方对应的效果为微软关联方授许可且权属微软或其供应商不因访问使用转移
def paragraph_43216 : Clause :=
  clause 43216 "48.7.1" "870d2dc4d6f42a05" [
    express .parties .effect .provider [.«微软关联方授许可且权属微软或其供应商不因访问使用转移»]
      { required := [.«无影云电脑或云应用», .«微软产品»] },
    express .user .ban .provider [.«删除修改隐匿专有权声明»]
      { required := [.«无影云电脑或云应用», .«微软产品»] }] (sources := [43169])

-- 绑定 · 无影云电脑或云应用且微软产品时，用户应就所供无影云电脑使用所供微软产品
def paragraph_43455 : Clause :=
  clause 43455 "48.7.2" "1ffa0e883590b965" [
    express .user .duty .provider [.«就所供无影云电脑使用所供微软产品»]
      { required := [.«无影云电脑或云应用», .«微软产品»] }] (sources := [43169])

-- 副本 · 无影云电脑或云应用且微软产品时，用户不得制作微软产品副本
def paragraph_43497 : Clause :=
  clause 43497 "48.7.3" "1652f0280c30e265" [
    express .user .ban .provider [.«制作微软产品副本»]
      { required := [.«无影云电脑或云应用», .«微软产品»] }] (sources := [43169])

-- 例外 · 无影云电脑或云应用且微软产品，排除适用法明示允许时，用户不得反向工程反向编译反汇编微软产品
def paragraph_43521 : Clause :=
  clause 43521 "48.7.4" "bcc60721c5c13152" [
    express .user .ban .provider [.«反向工程反向编译反汇编微软产品»]
      { required := [.«无影云电脑或云应用», .«微软产品»],
        excluded := [.«适用法明示允许»] }] (sources := [43169])

-- 出租 · 无影云电脑或云应用且微软产品时，用户不得出租出借质押直接间接转让分发、允许任何第三方访问使用功能
def paragraph_43597 : Clause :=
  clause 43597 "48.7.5" "33b3fad7f3123186" [
    express .user .ban .provider [.«出租出借质押直接间接转让分发», .«允许任何第三方访问使用功能»]
      { required := [.«无影云电脑或云应用», .«微软产品»] }] (sources := [43169])

-- 免责 · 无影云电脑或云应用且微软产品且适用法律允许时，相关主体无须提供微软及平台保证
def paragraph_43670 : Clause :=
  clause 43670 "48.7.6" "626c379045cbe8e5" [
    express .group .noDuty .user [.«提供微软及平台保证»] { required := [.«无影云电脑或云应用», .«微软产品», .«适用法律允许»] },
    express .group .disclaimer .user [.«微软或供应商及平台直接间接后果赔偿补偿责任»]
      { required := [.«无影云电脑或云应用», .«微软产品», .«适用法律允许»] }] (sources := [43169])

-- 支持 · 无影云电脑或云应用且微软产品时，双方对应的效果为由平台或受托伙伴提供支持而非微软及其供应关联各方
def paragraph_43765 : Clause :=
  clause 43765 "48.7.7" "7419715d56b187cb" [
    express .parties .effect .provider [.«由平台或受托伙伴提供支持而非微软及其供应关联各方»]
      { required := [.«无影云电脑或云应用», .«微软产品»] }] (sources := [43169])

-- 风险 · 无影云电脑或云应用且微软产品时，双方对应的效果为非容错且不保无错或不中断
def paragraph_43836 : Clause :=
  clause 43836 "48.7.8" "410b6d4616c0c087" [
    express .parties .effect .provider [.«非容错且不保无错或不中断»] { required := [.«无影云电脑或云应用», .«微软产品»] },
    express .user .ban .provider [.«用于故障可能致死重伤或严重物理环境损害情形»]
      { required := [.«无影云电脑或云应用», .«微软产品»] }] (sources := [43169])

-- 终止 · 无影云电脑或云应用且微软产品且违反第四十八点七条时，平台有权终止使用微软产品权利
def paragraph_43946 : Clause :=
  clause 43946 "48.7.9" "4579677d37ee1db0" [
    express .provider .power .user [.«终止使用微软产品权利»]
      { required := [.«无影云电脑或云应用», .«微软产品», .«违反第四十八点七条»] }] (sources := [43169])

-- 执行 · 无影云电脑或云应用且微软产品时，第三方可请求由微软直接要求履行第四十八点七条
def paragraph_43989 : Clause :=
  clause 43989 "48.7.10" "2b5b94a7b3962d9d" [
    express .external .claim .user [.«由微软直接要求履行第四十八点七条»] { required := [.«无影云电脑或云应用», .«微软产品»] },
    express .user .liability .external [.«直接对微软承担法律责任»]
      { required := [.«无影云电脑或云应用», .«微软产品», .«违反第四十八点七条»] }] (sources := [43169])

-- 适用 · 开通并使用云电脑AI时，用户应额外遵守下列条款
def paragraph_44055 : Clause :=
  clause 44055 "48.8" "929e1f3aa5cb5ae1" [
    express .user .duty .provider [.«额外遵守下列条款»] { required := [.«开通并使用云电脑AI»] },
    express .otherUser .duty .provider [.«额外遵守下列条款»] { required := [.«开通并使用云电脑AI», .«最终用户»] }]

-- 业务 · 开通并使用云电脑AI时，双方对应的效果为处理数据均属用户业务数据适用相应规则
def paragraph_44096 : Clause :=
  clause 44096 "48.8.1" "c5a40d869ef48ba1" [
    express .parties .effect .provider [.«处理数据均属用户业务数据适用相应规则»] { required := [.«开通并使用云电脑AI»] },
    express .user .duty .provider [.«确保自行及委托处理合法事先有授权不侵权»]
      { required := [.«开通并使用云电脑AI»] }] (sources := [44055])

-- 训练 · 开通并使用云电脑AI，排除法律法规另规或提供本服务所必需时，平台不得用业务数据训练模型
def paragraph_44268 : Clause :=
  clause 44268 "48.8.2" "6a2b17946dc66555" [
    express .provider .ban .user [.«用业务数据训练模型»]
      { required := [.«开通并使用云电脑AI»],
        excluded := [.«法律法规另规», .«提供本服务所必需»] },
    express .user .permission .provider [.«删除更改业务数据»] { required := [.«开通并使用云电脑AI», .«在服务支持范围内»] },
    express .provider .duty .user [.«按指令不再保留»]
      { required := [.«开通并使用云电脑AI»],
        alternatives := [.«用户释放服务», .«用户删除数据»] },
    express .provider .possibility .user [.«无法立即删除备份»]
      { required := [.«开通并使用云电脑AI», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储并限处理至备份可删或匿名化»]
      { required := [.«开通并使用云电脑AI», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«开通并使用云电脑AI»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }] (sources := [44055])

-- 审核 · 开通并使用云电脑AI时，用户应遵守协议法规政策公序良俗
def paragraph_44480 : Clause :=
  clause 44480 "48.8.3" "0aebcba0e218c1d3" [
    express .user .duty .provider [.«遵守协议法规政策公序良俗»] { required := [.«开通并使用云电脑AI»] },
    express .user .ban .provider [.«输入生成传播违法不良内容或编传虚假信息»] { required := [.«开通并使用云电脑AI»] },
    express .user .liability .provider [.«发布上传链接取得提供展示操作等内容»] { required := [.«开通并使用云电脑AI»] },
    express .provider .power .user [.«技术人工审核相关内容»] { required := [.«开通并使用云电脑AI»] },
    express .provider .power .user [.«拒供删除或其他必要处置»]
      { required := [.«开通并使用云电脑AI»],
        alternatives := [.«监管认为内容指令违规», .«平台认为内容指令违规»] }] (sources := [44055])

-- 代理 · 开通并使用云电脑AI且使用Agent时，平台可能按指令自主规划决策操作并调用工具技能等
def paragraph_44724 : Clause :=
  clause 44724 "48.8.4" "4733d64ea5237425" [
    express .provider .possibility .user [.«按指令自主规划决策操作并调用工具技能等»]
      { required := [.«开通并使用云电脑AI», .«使用Agent»] }] (sources := [44055])

-- 保证 · 开通并使用云电脑AI且使用Agent时，平台可能输出有误或受限
def paragraph_44802 : Clause :=
  clause 44802 "48.8.4(1)" "ce6219b49353c0ac" [
    express .provider .possibility .user [.«输出有误或受限»] { required := [.«开通并使用云电脑AI», .«使用Agent»] },
    express .provider .noDuty .user [.«保证真实准确完整及时适用»]
      { required := [.«开通并使用云电脑AI», .«使用Agent»],
        excluded := [.«法规另规», .«双方明确另约»] }] (sources := [44724])

-- 复核 · 开通并使用云电脑AI且使用Agent时，双方对应的效果为输出非专业建议
def paragraph_44903 : Clause :=
  clause 44903 "48.8.4(2)" "3edd2ffe672b2281" [
    express .parties .effect .provider [.«输出非专业建议»] { required := [.«开通并使用云电脑AI», .«使用Agent»] },
    express .user .duty .provider [.«采纳使用对外提供前必要核验»] { required := [.«开通并使用云电脑AI», .«使用Agent»] },
    express .user .duty .provider [.«由有能力及必要资质者依风险人工审核»]
      { required := [.«开通并使用云电脑AI», .«使用Agent»],
        alternatives := [.«重要事项», .«专业事项»] },
    express .user .ban .provider [.«仅凭输出决策或执行»]
      { required := [.«开通并使用云电脑AI», .«使用Agent»],
        alternatives := [.«重要事项», .«专业事项»] }] (sources := [44724])

-- 执行 · 开通并使用云电脑AI，调用工具或自动执行时，平台可能误解指令或非预期操作
def paragraph_45022 : Clause :=
  clause 45022 "48.8.4(3)" "d253de46757e041c" [
    express .provider .possibility .user [.«误解指令或非预期操作»]
      { required := [.«开通并使用云电脑AI»],
        alternatives := [.«调用工具», .«自动执行»] },
    express .user .duty .provider [.«可控范围内合理监控并按最小必要配置权限»]
      { required := [.«开通并使用云电脑AI»],
        alternatives := [.«调用工具», .«自动执行»] },
    express .user .duty .provider [.«执行前完成人工核验确认»] { required := [.«开通并使用云电脑AI», .«可能产生重大影响的操作»] },
    express .user .duty .provider [.«及时停止任务撤销授权等可行措施»] { required := [.«开通并使用云电脑AI», .«发现异常»] },
    express .provider .disclaimer .user [.«因用户违反本条产生的损失»]
      { required := [.«开通并使用云电脑AI», .«用户违反本条致损», .«法律允许»] }] (sources := [44724])

-- 三方 · 涵盖集成或自配第三方模型工具插件技能框架接口
def paragraph_45205 : Clause :=
  clause 45205 "48.8.5" "d4156768a0b599c7" [] (sources := [44055]) (reason := "涵盖集成或自配第三方模型工具插件技能框架接口")

-- 优先 · 开通并使用云电脑AI且使用第三方服务时，用户应遵守第三方协议
def paragraph_45318 : Clause :=
  clause 45318 "48.8.5.1" "e68667786a7dc09f" [
    express .user .duty .external [.«遵守第三方协议»] { required := [.«开通并使用云电脑AI», .«使用第三方服务»] },
    express .parties .priority .provider [.«仅最小必要范围第三方协议优先»]
      { required := [.«开通并使用云电脑AI», .«与第三方协议冲突»] }
      (takesPriority := ["第三方服务相关协议"]),
    express .parties .effect .provider [.«其他条款完整有效»]
      { required := [.«开通并使用云电脑AI», .«与第三方协议冲突»] }] (sources := [45205])
    (needs := ["第三方服务相关协议"])

-- 共享 · 开通并使用云电脑AI且使用第三方服务时，平台可能为使用向第三方供应商共享用户内容
def paragraph_45467 : Clause :=
  clause 45467 "48.8.5.2" "7a794e82984ace10" [
    express .provider .possibility .user [.«为使用向第三方供应商共享用户内容»]
      { required := [.«开通并使用云电脑AI», .«使用第三方服务»] },
    express .external .possibility .user [.«收用披露处理数据含个人数据»]
      { required := [.«开通并使用云电脑AI», .«使用第三方服务»] }] (sources := [45205])
    (needs := ["供应商隐私政策及适用政策"])

-- 责任 · 开通并使用云电脑AI时，平台声明免于承担第三方服务含理解使用输出责任
def paragraph_45583 : Clause :=
  clause 45583 "48.8.5.3" "49eb493491cff992" [
    express .provider .disclaimer .user [.«第三方服务含理解使用输出责任»] { required := [.«开通并使用云电脑AI»] },
    express .user .advice .provider [.«接入前充分评估来源安全合规»]
      { required := [.«开通并使用云电脑AI», .«自行配置第三方服务»] },
    express .user .duty .provider [.«赔偿平台或第三方»]
      { required := [.«开通并使用云电脑AI», .«自配致损»] }] (sources := [45205])

-- 输出 · 开通并使用云电脑AI且深度合成或生成服务且享有上传内容合法知识产权，排除另有约定或法律法规另规时，用户对应的效果为享有输出知识产权
def paragraph_45757 : Clause :=
  clause 45757 "48.8.6" "f425503cb3e9a161" [
    express .user .effect .provider [.«享有输出知识产权»]
      { required := [.«开通并使用云电脑AI», .«深度合成或生成服务», .«享有上传内容合法知识产权»],
        excluded := [.«另有约定», .«法律法规另规»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«开通并使用云电脑AI»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«开通并使用云电脑AI»] },
    express .provider .effect .user [.«原有成分权利不转移»]
      { required := [.«开通并使用云电脑AI»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }] (sources := [44055])

-- 隐私 · 无影云电脑或云应用时，平台对应的效果为提供访问客户端
def paragraph_45998 : Clause :=
  clause 45998 "48.9" "690e1c885a785c84" [
    express .provider .effect .user [.«提供访问客户端»] { required := [.«无影云电脑或云应用»] },
    express .user .duty .provider [.«阅读遵守相应版本隐私政策»] { required := [.«无影云电脑或云应用», .«用户为相应使用人»] },
    express .otherUser .duty .provider [.«阅读遵守相应版本隐私政策»]
      { required := [.«无影云电脑或云应用», .«最终用户为相应使用人»] }]
    (needs := ["相应版本隐私政策"])

-- 晓颖 · 无影云电脑或云应用且用户使用无影晓颖时，用户应阅读遵守应用服务协议与隐私政策
def paragraph_46076 : Clause :=
  clause 46076 "48.10" "0e0f1411ef98ed83" [
    express .user .duty .provider [.«阅读遵守应用服务协议与隐私政策»] { required := [.«无影云电脑或云应用», .«用户使用无影晓颖»] },
    express .otherUser .duty .provider [.«阅读遵守应用服务协议与隐私政策»]
      { required := [.«无影云电脑或云应用», .«最终用户使用无影晓颖»] }]
    (needs := ["无影晓颖应用服务协议", "无影晓颖应用服务隐私政策"])

-- 预付 · 微服务引擎且预付实例且服务到期时，平台对应的效果为暂停服务
def paragraph_46165 : Clause :=
  clause 46165 "49.1" "09a3fa615d020e25" [
    express .provider .effect .user [.«暂停服务»] { required := [.«微服务引擎», .«预付实例», .«服务到期»] },
    express .provider .effect .user [.«自动释放实例和数据不可恢复»]
      { required := [.«微服务引擎», .«预付实例», .«到期十五天内未续»] }]

-- 后付 · 微服务引擎且后付费且余额不足欠费时，平台对应的效果为暂停服务
def paragraph_46227 : Clause :=
  clause 46227 "49.2" "b7329a69acc60600" [
    express .provider .effect .user [.«暂停服务»] { required := [.«微服务引擎», .«后付费», .«余额不足欠费»] },
    express .provider .effect .user [.«自动释放实例和数据不可恢复»]
      { required := [.«微服务引擎», .«后付费», .«欠费十五天内未充足以清欠»] }]

-- 节点 · 网络分析与监控时，平台可能变更探测节点
def paragraph_46346 : Clause :=
  clause 46346 "50.1" "682d5f8cbbd0cc6c" [
    express .provider .possibility .user [.«变更探测节点»] { required := [.«网络分析与监控»] },
    express .provider .noDuty .user [.«承诺全部探测点持续供给»] { required := [.«网络分析与监控»] },
    express .user .advice .provider [.«选择多个探测点»] { required := [.«网络分析与监控»] }]

-- 时延 · 网络分析与监控时，双方对应的效果为拨测时延仅供参考
def paragraph_46417 : Clause :=
  clause 46417 "50.2" "8611c642629ea89b" [
    express .parties .effect .provider [.«拨测时延仅供参考»] { required := [.«网络分析与监控»] },
    express .user .advice .provider [.«结合真实请求日志等判断»] { required := [.«网络分析与监控», .«需更准确时延»] },
    express .user .liability .provider [.«自担监控数据决策结果»] { required := [.«网络分析与监控»] }]

-- 保存 · 保留用暂停起算，终点另用停止表述
def paragraph_46580 : Clause :=
  clause 46580 "51.1" "af2a841661783629" [
    express .provider .effect .user [.«存储持续计费并冻结全部操作»]
      { required := [.«智能媒体管理», .«欠费暂停起三十日内»],
        excluded := [.«法定例外», .«双方另约»] },
    express .provider .effect .user [.«不再保留数据»]
      { required := [.«智能媒体管理», .«欠费停止起三十日届满»],
        excluded := [.«法定例外», .«双方另约»] },
    express .user .liability .provider [.«销毁数据引发的后果»]
      { required := [.«智能媒体管理», .«欠费停服数据销毁»],
        excluded := [.«法定例外», .«双方另约»] }]

-- 实例 · 无影云手机时，双方对应的效果为预付后付均按实例计费
def paragraph_46714 : Clause :=
  clause 46714 "52.1" "f9bd292853adc53d" [
    express .parties .effect .provider [.«预付后付均按实例计费»] { required := [.«无影云手机»] },
    express .user .duty .provider [.«使用前支付并按需提前续费»] { required := [.«无影云手机», .«包年包月»] },
    express .user .duty .provider [.«及时充值缴费»] { required := [.«无影云手机», .«后付按量»] },
    express .provider .effect .user [.«暂停实例操作仍保留实例数据十五日»]
      { required := [.«无影云手机»],
        alternatives := [.«到期未续费», .«首次欠费»] },
    express .provider .effect .user [.«释放实例并删除实例数据»]
      { required := [.«无影云手机», .«暂停满十五日»],
        excluded := [.«续费»] }]

-- 更新 · 无影云手机时，平台有权不时更新组件服务版本
def paragraph_46951 : Clause :=
  clause 46951 "52.2" "7b7ab8bb146f8adf" [
    express .provider .power .user [.«不时更新组件服务版本»] { required := [.«无影云手机»] },
    express .provider .duty .user [.«预先向用户或最终用户告知内容预计时间和必要指导»] { required := [.«无影云手机», .«将更新»] },
    express .user .duty .provider [.«及时安装使用最新版»] { required := [.«无影云手机»] },
    express .provider .disclaimer .user [.«功能异常责任»] { required := [.«无影云手机», .«未及时更新致功能异常»] }]

-- 隐私 · 无影云手机时，平台对应的效果为提供访问客户端
def paragraph_47166 : Clause :=
  clause 47166 "52.3" "e68f45debe2026ab" [
    express .provider .effect .user [.«提供访问客户端»] { required := [.«无影云手机»] },
    express .user .duty .provider [.«阅读遵守无影云手机隐私政策»] { required := [.«无影云手机», .«用户为相应使用人»] },
    express .otherUser .duty .provider [.«阅读遵守无影云手机隐私政策»]
      { required := [.«无影云手机», .«最终用户为相应使用人»] }]
    (needs := ["无影云手机隐私政策"])

-- 购买 · Prometheus监控时，用户可选择预付或后付
def paragraph_47242 : Clause :=
  clause 47242 "53.1" "72980242fc3b6bf1" [
    express .user .permission .provider [.«选择预付或后付»] { required := [.«Prometheus监控»] }]

-- 预付 · Prometheus监控且先付费时，用户可设置自动不续或手动续费
def paragraph_47266 : Clause :=
  clause 47266 "53.2" "408a40d7804f1d35" [
    express .user .permission .provider [.«设置自动不续或手动续费»] { required := [.«Prometheus监控», .«先付费»] },
    express .user .duty .provider [.«提前续费»] { required := [.«Prometheus监控», .«先付费», .«需继续使用»] },
    express .provider .effect .user [.«暂停操作保留实例继续上报七日»]
      { required := [.«Prometheus监控», .«先付费»],
        alternatives := [.«到期未续费», .«续费失败»] },
    express .provider .effect .user [.«释放实例停上报仅可看约定有效期内历史»]
      { required := [.«Prometheus监控», .«先付费», .«暂停满七日»],
        excluded := [.«续费»] }]

-- 后付 · Prometheus监控且后付费时，用户应及时充值缴费
def paragraph_47428 : Clause :=
  clause 47428 "53.3" "79e601a6dcf38afd" [
    express .user .duty .provider [.«及时充值缴费»] { required := [.«Prometheus监控», .«后付费»] },
    express .provider .effect .user [.«暂停账号全部按量服务操作仍留实例上报七日»]
      { required := [.«Prometheus监控», .«后付费», .«首次欠费»] },
    express .provider .effect .user [.«释放欠费实例停上报仅可看约定有效期内历史»]
      { required := [.«Prometheus监控», .«后付费», .«首欠满七日»],
        excluded := [.«充值足够清欠»] }]

-- 到期 · 灵骏时，用户应确保余额充足
def paragraph_47623 : Clause :=
  clause 47623 "54.1" "d2f79b2318b30eba" [
    express .user .duty .provider [.«确保余额充足»] { required := [.«灵骏»] },
    express .provider .effect .user [.«暂停全部或部分仍存实例数据十五日未停持续计费»]
      { required := [.«灵骏»],
        alternatives := [.«到期未续费», .«首次欠费»] },
    express .provider .effect .user [.«不可逆释放实例删除全部实例数据»]
      { required := [.«灵骏», .«暂停满十五日»],
        excluded := [.«续费»] }]

-- 关闭 · 网络智能NIS时，用户有权选择是否启用流量分析
def paragraph_47787 : Clause :=
  clause 47787 "55.1" "0f218684573f94f8" [
    express .user .power .provider [.«选择是否启用流量分析»] { required := [.«网络智能NIS»] },
    express .provider .permission .user [.«采集分析展示流数据»] { required := [.«网络智能NIS», .«已开通流量分析»] },
    express .user .power .provider [.«随时关闭流量分析»] { required := [.«网络智能NIS», .«已开通流量分析»] },
    express .provider .duty .user [.«同步删除采集分析流数据»] { required := [.«网络智能NIS», .«关闭流量分析»] }]

-- 阅读 · DMS智能数据助手时，用户应用前阅读遵守使用规则及须知
def paragraph_47907 : Clause :=
  clause 47907 "56.1" "67cd1584286538cc" [
    express .user .duty .provider [.«用前阅读遵守使用规则及须知»]
      { required := [.«DMS智能数据助手»] }]
    (needs := ["相关使用规则"])

-- 制作 · 服务制作含头像账户信息及输入生成等内容
def paragraph_48045 : Clause :=
  clause 48045 "56.1.1" "25b3ac232d5e992e" [] (sources := [47907]) (reason := "服务制作含头像账户信息及输入生成等内容")

-- 审核 · DMS智能数据助手时，用户应行为合规遵守公序良俗
def paragraph_48162 : Clause :=
  clause 48162 "56.1.1(1)" "b114d0b088ae2eeb" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«DMS智能数据助手»] },
    express .user .ban .provider [.«输入生成反动色情暴力冒犯侮辱等不良信息»] { required := [.«DMS智能数据助手»] },
    express .provider .power .user [.«技术人工审核输入及合成结果»] { required := [.«DMS智能数据助手»] },
    express .user .liability .provider [.«注册账号全部行为»]
      { required := [.«DMS智能数据助手»] }] (sources := [48045])

-- 授权 · DMS智能数据助手时，用户应确保处理内容自有或获授权及依指示处理生成不侵权
def paragraph_48283 : Clause :=
  clause 48283 "56.1.1(2)" "123e292e4b1dafd6" [
    express .user .duty .provider [.«确保处理内容自有或获授权及依指示处理生成不侵权»]
      { required := [.«DMS智能数据助手»] }] (sources := [48045])

-- 虚假 · DMS智能数据助手时，用户不得编造传播虚假信息
def paragraph_48389 : Clause :=
  clause 48389 "56.1.1(3)" "e21bf3bdc59c8c2f" [
    express .user .ban .provider [.«编造传播虚假信息»] { required := [.«DMS智能数据助手»] },
    express .user .duty .provider [.«依法显著标识»] { required := [.«DMS智能数据助手», .«发布传播生成的非真实信息»] },
    express .provider .duty .user [.«依法留记录并报网信等部门»]
      { required := [.«DMS智能数据助手», .«非法编造传播虚假信息»] }] (sources := [48045])

-- 删除 · DMS智能数据助手时，用户承担的责任为所上传内容
def paragraph_48525 : Clause :=
  clause 48525 "56.1.1(4)" "5d71709edf712083" [
    express .user .liability .provider [.«所上传内容»] { required := [.«DMS智能数据助手»] },
    express .provider .disclaimer .user [.«创建上传内容责任»] { required := [.«DMS智能数据助手», .«法律允许»] },
    express .provider .power .user [.«协助主管机构删除»]
      { required := [.«DMS智能数据助手», .«主管机构认为违反法律协议或政策»] }] (sources := [48045])

-- 权属 · DMS智能数据助手时，用户应确保上传资料权属或授权且内容和使用无现实潜在争议
def paragraph_48641 : Clause :=
  clause 48641 "56.1.1(5)" "8789c7e316f3e26f" [
    express .user .duty .provider [.«确保上传资料权属或授权且内容和使用无现实潜在争议»]
      { required := [.«DMS智能数据助手»] }] (sources := [48045])

-- 依赖 · DMS智能数据助手时，平台无须保证生成内容合规准确完整
def paragraph_48719 : Clause :=
  clause 48719 "56.1.2" "b4bd4790c9f052d0" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»] { required := [.«DMS智能数据助手»] },
    express .provider .effect .user [.«输出不代表平台观点»] { required := [.«DMS智能数据助手»] },
    express .user .advice .provider [.«避免依赖生成内容»] { required := [.«DMS智能数据助手»] },
    express .provider .disclaimer .user [.«因依赖造成损失»] { required := [.«DMS智能数据助手»] }]

-- 禁止 · DMS智能数据助手时，用户不得反向工程汇编编译或其他方式试图发现源码
def paragraph_48849 : Clause :=
  clause 48849 "56.1.3" "aece7d1cb976236e" [
    express .user .ban .provider [.«反向工程汇编编译或其他方式试图发现源码»] { required := [.«DMS智能数据助手»] }]

-- 处置 · DMS智能数据助手时，平台声明免于承担用户违反以上约定承诺所致法律责任风险
def paragraph_48900 : Clause :=
  clause 48900 "56.1.4" "d67cde55e0065a30" [
    express .provider .disclaimer .user [.«用户违反以上约定承诺所致法律责任风险»] { required := [.«DMS智能数据助手»] },
    express .user .duty .provider [.«积极举证回应等使平台伙伴免责或尽快脱困»]
      { required := [.«DMS智能数据助手», .«违反须知侵权导致平台或伙伴遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«名誉财产等直接间接全部损失»]
      { required := [.«DMS智能数据助手», .«因此致平台或伙伴损失»] }]

-- 用户 · DMS智能数据助手时，平台应依法律声明及隐私政策保障用户信息及业务数据安全且限下列用途
def paragraph_49094 : Clause :=
  clause 49094 "56.1.5" "68b29ca59518c683" [
    express .provider .duty .user [.«依法律声明及隐私政策保障用户信息及业务数据安全且限下列用途»]
      { required := [.«DMS智能数据助手»] }]
    (needs := ["阿里云法律声明及隐私权政策"])

-- 上下文 · DMS智能数据助手时，双方对应的效果为上传生成由用户完全控制且SQL能力依赖描述及上下文
def paragraph_49187 : Clause :=
  clause 49187 "56.1.5(1)" "0f8c6f36ef9c04a7" [
    express .parties .effect .provider [.«上传生成由用户完全控制且SQL能力依赖描述及上下文»]
      { required := [.«DMS智能数据助手»] },
    express .provider .ban .user [.«用于未获授权的其他场景»]
      { required := [.«DMS智能数据助手»],
        excluded := [.«属于所列场景及目的»] }] (sources := [49094])

-- 评价 · DMS智能数据助手时，用户可评价反馈生成回复
def paragraph_49301 : Clause :=
  clause 49301 "56.1.5(2)" "47be860f7c78a156" [
    express .user .permission .provider [.«评价反馈生成回复»] { required := [.«DMS智能数据助手»] },
    express .provider .effect .user [.«收集评价反馈改进对话与体验»]
      { required := [.«DMS智能数据助手», .«用户已评价反馈», .«已去标识化», .«无法重新识别特定个人»] }] (sources := [49094])

-- 法定 · DMS智能数据助手，依法规要求或监管明确要求时，平台可能处理用户信息及业务数据
def paragraph_49405 : Clause :=
  clause 49405 "56.1.5(3)" "256f8fa014f02067" [
    express .provider .possibility .user [.«处理用户信息及业务数据»]
      { required := [.«DMS智能数据助手»],
        alternatives := [.«依法规要求», .«监管明确要求»] }] (sources := [49094])

-- 规则 · 阿里云认证时，双方对应的效果为下单页和考试页规则组成协议且同效
def paragraph_49459 : Clause :=
  clause 49459 "57.1" "15f4871d2f38284a" [
    express .parties .effect .provider [.«下单页和考试页规则组成协议且同效»]
      { required := [.«阿里云认证»] }]
    (needs := ["认证下单规则", "考试规则"])

-- 身份 · 该等场景按查出不实或已取消资格分读
def paragraph_49532 : Clause :=
  clause 49532 "57.2" "81b7c2a134bc3017" [
    express .user .duty .provider [.«报名前阅读规则并提供真实有效身份»] { required := [.«阿里云认证»] },
    express .provider .power .user [.«核实身份»] { required := [.«阿里云认证»] },
    express .provider .power .user [.«取消认证资格»] { required := [.«阿里云认证», .«发现与真实身份不符»] },
    express .provider .effect .user [.«不退考试费»]
      { required := [.«阿里云认证», .«发现与真实身份不符»] } (reading := .certificateFinding),
    express .provider .effect .user [.«不退考试费»]
      { required := [.«阿里云认证», .«发现与真实身份不符», .«已取消资格»] } (reading := .certificateDecision)]

-- 复核 · 阿里云认证时，平台对应的效果为不提供分数明细查询及复核
def paragraph_49659 : Clause :=
  clause 49659 "57.3" "05cfe8f0e617cc8b" [
    express .provider .effect .user [.«不提供分数明细查询及复核»] { required := [.«阿里云认证»] }]

-- 禁令 · 阿里云认证时，用户不得线上线下损害品牌或公信力及其他违法行为
def paragraph_49685 : Clause :=
  clause 49685 "57.4" "de633cd1fe3a6366" [
    express .user .ban .provider [.«线上线下损害品牌或公信力及其他违法行为»] { required := [.«阿里云认证»] }]

-- 材料 · 阿里云认证时，用户不得发布传播伪造变造证书题库答案等材料
def paragraph_49776 : Clause :=
  clause 49776 "57.4(1)" "25dbb8dda064e507" [
    express .user .ban .provider [.«发布传播伪造变造证书题库答案等材料»]
      { required := [.«阿里云认证»] }] (sources := [49685])

-- 误导 · 阿里云认证时，用户不得宣传提供保过代考等虚假欺诈误导信息
def paragraph_49817 : Clause :=
  clause 49817 "57.4(2)" "539be9a8419dffb3" [
    express .user .ban .provider [.«宣传提供保过代考等虚假欺诈误导信息»]
      { required := [.«阿里云认证»] }] (sources := [49685])

-- 贬损 · 阿里云认证时，用户不得公开诋毁认证权威公正或品牌商誉
def paragraph_49867 : Clause :=
  clause 49867 "57.4(3)" "7dbc8d6d3bb341fe" [
    express .user .ban .provider [.«公开诋毁认证权威公正或品牌商誉»]
      { required := [.«阿里云认证»] }] (sources := [49685])

-- 诚信 · 阿里云认证时，用户不得协助诱导参加作弊代考泄题等行为
def paragraph_49901 : Clause :=
  clause 49901 "57.4(4)" "32dcb69b36da7f9d" [
    express .user .ban .provider [.«协助诱导参加作弊代考泄题等行为»]
      { required := [.«阿里云认证»] }] (sources := [49685])

-- 其他 · 阿里云认证时，用户不得其他平台认为有损其权益的行为
def paragraph_49940 : Clause :=
  clause 49940 "57.4(5)" "3da5779afd81c697" [
    express .user .ban .provider [.«其他平台认为有损其权益的行为»]
      { required := [.«阿里云认证»] }] (sources := [49685])

-- 权力 · 阿里云认证且发生第五十七点四任一违规时，平台有权采取下列认证处置
def paragraph_49962 : Clause :=
  clause 49962 "57.5" "e4e2ee7e03d917b8" [
    express .provider .power .user [.«采取下列认证处置»]
      { required := [.«阿里云认证», .«发生第五十七点四任一违规»] }] (sources := [49685])

-- 终止 · 阿里云认证且发生第五十七点四任一违规时，平台有权立即终止全部或部分认证服务含考券资格授权码
def paragraph_49987 : Clause :=
  clause 49987 "57.5(1)" "94794e5b33b0672f" [
    express .provider .power .user [.«立即终止全部或部分认证服务含考券资格授权码»]
      { required := [.«阿里云认证», .«发生第五十七点四任一违规»] }] (sources := [49962])

-- 失效 · 阿里云认证且发生第五十七点四任一违规时，平台有权宣布已有认证无效并在官网及合作平台公示
def paragraph_50033 : Clause :=
  clause 50033 "57.5(2)" "c97a578d26ae9d41" [
    express .provider .power .user [.«宣布已有认证无效并在官网及合作平台公示»]
      { required := [.«阿里云认证», .«发生第五十七点四任一违规»] }] (sources := [49962])

-- 退费 · 阿里云认证且发生第五十七点四任一违规时，平台有权不退授权码及其他相关费用
def paragraph_50071 : Clause :=
  clause 50071 "57.5(3)" "96366c00a58e3554" [
    express .provider .power .user [.«不退授权码及其他相关费用»]
      { required := [.«阿里云认证», .«发生第五十七点四任一违规»] }] (sources := [49962])

-- 作废 · 阿里云认证且发生第五十七点四任一违规时，平台有权作废全部关联未用考券且无补偿
def paragraph_50101 : Clause :=
  clause 50101 "57.5(4)" "2fc1f8bb52f09b5c" [
    express .provider .power .user [.«作废全部关联未用考券且无补偿»] { required := [.«阿里云认证», .«发生第五十七点四任一违规»] },
    express .user .duty .provider [.«赔偿平台损失»]
      { required := [.«阿里云认证», .«发生第五十七点四任一违规», .«致平台损失»] }] (sources := [49962])

-- 解释 · 阿里云认证且法律允许且协议允许时，平台有权最终解释考试结果
def paragraph_50156 : Clause :=
  clause 50156 "57.6" "7e06e96b62ebae5b" [
    express .provider .power .user [.«最终解释考试结果»] { required := [.«阿里云认证», .«法律允许», .«协议允许»] }]

-- 证书 · 数字证书管理时，平台对应的效果为免费开通
def paragraph_50205 : Clause :=
  clause 50205 "58.1" "8bd17eb91d167f0d" [
    express .provider .effect .user [.«免费开通»] { required := [.«数字证书管理»] },
    express .user .permission .provider [.«退款»]
      { required := [.«数字证书管理», .«购买起三十日内»],
        excluded := [.«提交审核申请»] },
    express .parties .effect .provider [.«有效期自通过审核起至法定约定终止»] { required := [.«数字证书管理»] },
    express .provider .duty .user [.«联合伙伴协助部署»] { required := [.«数字证书管理», .«证书技术支持»] },
    express .user .duty .provider [.«安装远程支持软件并授权伙伴收用必要密钥地址用户名协助部署»]
      { required := [.«数字证书管理», .«证书技术支持»] }]

-- 适配 · 数字证书管理时，用户应阅读服务说明自行判断适配
def paragraph_50472 : Clause :=
  clause 50472 "58.2" "e99b2f6e841bde43" [
    express .user .duty .provider [.«阅读服务说明自行判断适配»] { required := [.«数字证书管理»] }]

-- 操作 · 数字证书管理时，用户应依指引操作
def paragraph_50552 : Clause :=
  clause 50552 "58.3" "5cb060daf3cc8f1d" [
    express .user .duty .provider [.«依指引操作»] { required := [.«数字证书管理»] },
    express .user .liability .provider [.«手动设置及结果»] { required := [.«数字证书管理»] },
    express .user .advice .provider [.«谨慎操作»] { required := [.«数字证书管理»] }]

-- 说明 · 转引技术支持须知
def paragraph_50628 : Clause :=
  clause 50628 "58.4" "077f9e411adad986" [] (needs := ["证书技术支持服务须知"]) (reason := "转引技术支持须知")

-- 机构 · 数字证书管理且选GlobalSign时，用户应向平台和机构提供姓名电话邮箱单位部门代码地址等
def paragraph_50658 : Clause :=
  clause 50658 "58.5" "a8ea41b8ae33412e" [
    express .user .duty .provider [.«向平台和机构提供姓名电话邮箱单位部门代码地址等»]
      { required := [.«数字证书管理», .«选GlobalSign»] },
    express .provider .effect .user [.«材料传输新加坡»] { required := [.«数字证书管理», .«选GlobalSign»] },
    express .external .duty .user [.«签发前审核材料»] { required := [.«数字证书管理», .«选GlobalSign»] },
    express .external .possibility .user [.«依法和为服务需要委托名单机构处理信息»]
      { required := [.«数字证书管理», .«选GlobalSign»] },
    express .user .permission .provider [.«查阅隐私及委托协议并联系平台»]
      { required := [.«数字证书管理», .«选GlobalSign»] }]
    (needs := ["GlobalSign隐私政策", "委托名单及协议", "阿里云隐私政策"])

-- 范围 · 仅指四款RDS场景下所供微软镜像操作系统
def paragraph_51089 : Clause :=
  clause 51089 "59.1" "825b0832a6d717d5" [] (reason := "仅指四款RDS场景下所供微软镜像操作系统")

-- 权属 · 所列四版RDS且微软产品时，双方对应的效果为微软关联方授许可且权属微软或其供应商不因访问使用转移
def paragraph_51137 : Clause :=
  clause 51137 "59.1.1" "ec82cbd5ebcdff64" [
    express .parties .effect .provider [.«微软关联方授许可且权属微软或其供应商不因访问使用转移»]
      { required := [.«所列四版RDS», .«微软产品»] },
    express .user .ban .provider [.«删除修改隐匿专有权声明»]
      { required := [.«所列四版RDS», .«微软产品»] }] (sources := [51089])

-- 使用 · 所列四版RDS且微软产品时，用户应就平台软件服务使用安装所供微软产品
def paragraph_51370 : Clause :=
  clause 51370 "59.1.2" "22056b9f3dd6e04b" [
    express .user .duty .provider [.«就平台软件服务使用安装所供微软产品»]
      { required := [.«所列四版RDS», .«微软产品»] }] (sources := [51089])

-- 副本 · 所列四版RDS且微软产品时，用户不得制作微软产品副本
def paragraph_51412 : Clause :=
  clause 51412 "59.1.3" "00765718265713ed" [
    express .user .ban .provider [.«制作微软产品副本»]
      { required := [.«所列四版RDS», .«微软产品»] }] (sources := [51089])

-- 例外 · 所列四版RDS且微软产品，排除适用法明示允许时，用户不得反向工程反向编译反汇编微软产品
def paragraph_51436 : Clause :=
  clause 51436 "59.1.4" "da852bca022a7627" [
    express .user .ban .provider [.«反向工程反向编译反汇编微软产品»]
      { required := [.«所列四版RDS», .«微软产品»],
        excluded := [.«适用法明示允许»] }] (sources := [51089])

-- 出租 · 所列四版RDS且微软产品时，用户不得出租出借质押直接间接转让分发、允许任何第三方访问使用功能
def paragraph_51512 : Clause :=
  clause 51512 "59.1.5" "7dbe667159f1daf3" [
    express .user .ban .provider [.«出租出借质押直接间接转让分发», .«允许任何第三方访问使用功能»]
      { required := [.«所列四版RDS», .«微软产品»] }] (sources := [51089])

-- 免责 · 所列四版RDS且微软产品且适用法律允许时，相关主体无须提供微软及平台保证
def paragraph_51585 : Clause :=
  clause 51585 "59.1.6" "e322920f557819a3" [
    express .group .noDuty .user [.«提供微软及平台保证»] { required := [.«所列四版RDS», .«微软产品», .«适用法律允许»] },
    express .group .disclaimer .user [.«微软或供应商及平台直接间接后果赔偿补偿责任»]
      { required := [.«所列四版RDS», .«微软产品», .«适用法律允许»] }] (sources := [51089])

-- 支持 · 所列四版RDS且微软产品时，双方对应的效果为由平台或受托伙伴提供支持而非微软及其供应关联各方
def paragraph_51680 : Clause :=
  clause 51680 "59.1.7" "29481aba9f7f5858" [
    express .parties .effect .provider [.«由平台或受托伙伴提供支持而非微软及其供应关联各方»]
      { required := [.«所列四版RDS», .«微软产品»] }] (sources := [51089])

-- 风险 · 所列四版RDS且微软产品时，双方对应的效果为非容错且不保无错或不中断
def paragraph_51751 : Clause :=
  clause 51751 "59.1.8" "6456cbd6a2ebb2e9" [
    express .parties .effect .provider [.«非容错且不保无错或不中断»] { required := [.«所列四版RDS», .«微软产品»] },
    express .user .ban .provider [.«用于故障可能致死重伤或严重物理环境损害情形»]
      { required := [.«所列四版RDS», .«微软产品»] }] (sources := [51089])

-- 终止 · 所列四版RDS且微软产品且违反第五十九点一条时，平台有权终止使用微软产品权利
def paragraph_51861 : Clause :=
  clause 51861 "59.1.9" "acddee2953b08726" [
    express .provider .power .user [.«终止使用微软产品权利»]
      { required := [.«所列四版RDS», .«微软产品», .«违反第五十九点一条»] }] (sources := [51089])

-- 执行 · 所列四版RDS且微软产品时，第三方可请求由微软直接要求履行第五十九点一条
def paragraph_51904 : Clause :=
  clause 51904 "59.1.10" "33576b4a2387216f" [
    express .external .claim .user [.«由微软直接要求履行第五十九点一条»] { required := [.«所列四版RDS», .«微软产品»] },
    express .user .liability .external [.«直接对微软承担法律责任»]
      { required := [.«所列四版RDS», .«微软产品», .«违反第五十九点一条»] }] (sources := [51089])

-- 范围 · 就MySQL、SQL Server、PPAS、PostgreSQL所列版限包年包月
def paragraph_51981 : Clause :=
  clause 51981 "59.2.1" "1413ca9feaab43e6" [] (reason := "就MySQL、SQL Server、PPAS、PostgreSQL所列版限包年包月")

-- 到期 · 所列四版RDS且包年包月且到期未续费时，平台对应的效果为冻结操作仍保留数据库存储数据
def paragraph_51996 : Clause :=
  clause 51996 "59.2.1(1)" "c470f6262ffe37b0" [
    express .provider .effect .user [.«冻结操作仍保留数据库存储数据»]
      { required := [.«所列四版RDS», .«包年包月», .«到期未续费»] }] (sources := [51981])

-- 离线 · 所列四版RDS且包年包月且到期七日届满前未续时，平台对应的效果为释放数据库并删除在线数据
def paragraph_52042 : Clause :=
  clause 52042 "59.2.1(2)" "7883955f4dc93568" [
    express .provider .effect .user [.«释放数据库并删除在线数据»]
      { required := [.«所列四版RDS», .«包年包月», .«到期七日届满前未续»] },
    express .provider .effect .user [.«第十四日届满删除离线备份»]
      { required := [.«所列四版RDS», .«包年包月», .«到期七日届满前未续»] }] (sources := [51981])

-- 范围 · 高性能时序库包年包月的到期处理
def paragraph_52146 : Clause :=
  clause 52146 "60.1" "646c8769586d3e91" [] (reason := "高性能时序库包年包月的到期处理")

-- 到期 · HiTSDB且包年包月且到期未续费时，平台对应的效果为冻结操作仍保留数据库存储数据
def paragraph_52159 : Clause :=
  clause 52159 "60.1.1" "2e3332c173ed8374" [
    express .provider .effect .user [.«冻结操作仍保留数据库存储数据»]
      { required := [.«HiTSDB», .«包年包月», .«到期未续费»] }] (sources := [52146])

-- 删除 · HiTSDB且包年包月且到期七日届满前未续时，平台对应的效果为释放数据库并删除相关数据
def paragraph_52209 : Clause :=
  clause 52209 "60.1.2" "ae194684728ec9b1" [
    express .provider .effect .user [.«释放数据库并删除相关数据»]
      { required := [.«HiTSDB», .«包年包月», .«到期七日届满前未续»] }] (sources := [52146])

-- 备份 · 数据库备份时，平台应提供数据库备份服务
def paragraph_52277 : Clause :=
  clause 52277 "61.1" "2795b130927df9e8" [
    express .provider .duty .user [.«提供数据库备份服务»] { required := [.«数据库备份»] },
    express .user .duty .provider [.«自行操作备份»] { required := [.«数据库备份»] }]

-- 期限 · 数据库备份时，双方对应的效果为周期按月
def paragraph_52315 : Clause :=
  clause 52315 "61.2" "d9a28bf249e85c18" [
    express .parties .effect .provider [.«周期按月»] { required := [.«数据库备份»] },
    express .user .effect .provider [.«不能继续使用备份»]
      { required := [.«数据库备份», .«周期届满»],
        excluded := [.«届满后续订»] }]

-- 额度 · 数据库备份且周期内额度耗尽，排除期满前使用按量额度或升级规格时，用户对应的效果为不能继续使用备份
def paragraph_52392 : Clause :=
  clause 52392 "61.3" "7fe21c0c33fa8345" [
    express .user .effect .provider [.«不能继续使用备份»]
      { required := [.«数据库备份», .«周期内额度耗尽»],
        excluded := [.«期满前使用按量额度», .«升级规格»] }]

-- 按量 · 数据库备份且期满前使用按量额度时，双方对应的效果为耗尽后不能续用的例外
def paragraph_52456 : Clause :=
  clause 52456 "61.3.1" "9711c6ad421eb01a" [
    express .parties .effect .provider [.«耗尽后不能续用的例外»]
      { required := [.«数据库备份», .«期满前使用按量额度»] }] (sources := [52392])

-- 升级 · 数据库备份且升级规格时，双方对应的效果为耗尽后不能续用的例外
def paragraph_52495 : Clause :=
  clause 52495 "61.3.2" "c37984b1a7da7da2" [
    express .parties .effect .provider [.«耗尽后不能续用的例外»] { required := [.«数据库备份», .«升级规格»] },
    express .parties .effect .provider [.«费用按官网展示»]
      { required := [.«数据库备份», .«升级规格»] }] (sources := [52392])
    (needs := ["官网升级费用"])

-- 扣费 · 数据库备份且使用按量额度时，用户可先使用后付费
def paragraph_52546 : Clause :=
  clause 52546 "61.3.2@52546" "55a02dbd4400592f" [
    express .user .permission .provider [.«先使用后付费»] { required := [.«数据库备份», .«使用按量额度»] },
    express .provider .effect .user [.«按小时扣前一小时费用»] { required := [.«数据库备份», .«使用按量额度»] },
    express .provider .effect .user [.«停止备份服务»]
      { required := [.«数据库备份», .«使用按量额度», .«余额不足支付服务费»] }] (sources := [52456])

-- 范围 · 数据仓库MySQL版本使用问题助手，可能涉及深度合成和大模型
def paragraph_52664 : Clause :=
  clause 52664 "62.1" "160408b53b23e3bb" [] (reason := "数据仓库MySQL版本使用问题助手，可能涉及深度合成和大模型")

-- 提问 · ADBMySQL智能助手时，用户应仅就该版本使用问题提问
def paragraph_52764 : Clause :=
  clause 52764 "62.1.1" "3a2365c93da69e6d" [
    express .user .duty .provider [.«仅就该版本使用问题提问»] { required := [.«ADBMySQL智能助手»] },
    express .provider .power .user [.«拒绝回复»]
      { required := [.«ADBMySQL智能助手»],
        excluded := [.«属于该版本使用问题»] }] (sources := [52664])

-- 审核 · ADBMySQL智能助手时，用户应行为合规遵守公序良俗
def paragraph_52835 : Clause :=
  clause 52835 "62.1.2" "9e5f37197198bd41" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«ADBMySQL智能助手»] },
    express .user .ban .provider [.«输入不良或可能侵权信息及诱导输出»] { required := [.«ADBMySQL智能助手»] },
    express .provider .power .user [.«技术人工审核输入及合成结果»] { required := [.«ADBMySQL智能助手»] },
    express .user .liability .provider [.«注册账号全部行为»]
      { required := [.«ADBMySQL智能助手»] }] (sources := [52664])

-- 内容 · ADBMySQL智能助手时，用户承担的责任为所上传内容
def paragraph_52991 : Clause :=
  clause 52991 "62.1.3" "1c7c061013eef112" [
    express .user .liability .provider [.«所上传内容»] { required := [.«ADBMySQL智能助手»] },
    express .provider .disclaimer .user [.«创建上传内容责任»] { required := [.«ADBMySQL智能助手», .«法律允许»] },
    express .provider .power .user [.«协助主管机构删除»]
      { required := [.«ADBMySQL智能助手», .«主管机构认为违反法律协议或政策»] }] (sources := [52664])

-- 依赖 · ADBMySQL智能助手时，平台无须保证生成内容合规准确完整
def paragraph_53111 : Clause :=
  clause 53111 "62.1.4" "4505a318ab7dc26f" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»] { required := [.«ADBMySQL智能助手»] },
    express .provider .effect .user [.«输出不代表平台观点»] { required := [.«ADBMySQL智能助手»] },
    express .user .advice .provider [.«避免依赖生成内容»] { required := [.«ADBMySQL智能助手»] },
    express .provider .disclaimer .user [.«因依赖造成损失»]
      { required := [.«ADBMySQL智能助手»] }] (sources := [52664])

-- 责任 · ADBMySQL智能助手时，平台声明免于承担用户违反以上约定承诺所致法律责任风险
def paragraph_53241 : Clause :=
  clause 53241 "62.1.5" "25eb9adaae0d05b0" [
    express .provider .disclaimer .user [.«用户违反以上约定承诺所致法律责任风险»] { required := [.«ADBMySQL智能助手»] },
    express .user .duty .provider [.«积极举证回应等使平台伙伴免责或尽快脱困»]
      { required := [.«ADBMySQL智能助手», .«违反条款侵权导致平台或伙伴遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«名誉财产等直接间接全部损失»]
      { required := [.«ADBMySQL智能助手», .«因此致平台或伙伴损失»] }] (sources := [52664])

-- 禁止 · ADBMySQL智能助手时，用户不得对智能助手反向工程汇编编译或尝试发现源码
def paragraph_53435 : Clause :=
  clause 53435 "62.2" "80d4e96c84bb9570" [
    express .user .ban .provider [.«对智能助手反向工程汇编编译或尝试发现源码»] { required := [.«ADBMySQL智能助手»] }]

-- 信息 · ADBMySQL智能助手时，平台应按协议及隐私政策保护用户信息限列明目的场景使用信息及数据
def paragraph_53486 : Clause :=
  clause 53486 "62.3" "4bac610016a2e689" [
    express .provider .duty .user [.«按协议及隐私政策保护用户信息限列明目的场景使用信息及数据»]
      { required := [.«ADBMySQL智能助手»] }]
    (needs := ["阿里云法律声明及隐私权政策"])

-- 描述 · ADBMySQL智能助手且理解解答问题时，平台对应的效果为处理输入需求描述
def paragraph_53586 : Clause :=
  clause 53586 "62.3.1" "35ec9f2bad1473ce" [
    express .provider .effect .user [.«处理输入需求描述»] { required := [.«ADBMySQL智能助手», .«理解解答问题»] },
    express .user .effect .provider [.«完全控制上传生成内容»] { required := [.«ADBMySQL智能助手»] },
    express .provider .ban .user [.«用于未获授权的其他场景»]
      { required := [.«ADBMySQL智能助手»],
        excluded := [.«属于所列场景及目的»] }] (sources := [53486])

-- 法定 · ADBMySQL智能助手，依法规要求或监管明确要求时，平台可能处理用户信息及业务数据
def paragraph_53685 : Clause :=
  clause 53685 "62.3.2" "b19b355ced6535a7" [
    express .provider .possibility .user [.«处理用户信息及业务数据»]
      { required := [.«ADBMySQL智能助手»],
        alternatives := [.«依法规要求», .«监管明确要求»] }] (sources := [53486])

-- 区域 · 数据传输服务且数据跨域操作时，平台对应的效果为传输至所选或部署区域
def paragraph_53743 : Clause :=
  clause 53743 "63.1" "c8d2da426d0b2508" [
    express .provider .effect .user [.«传输至所选或部署区域»] { required := [.«数据传输服务», .«数据跨域操作»] },
    express .user .duty .provider [.«确保处置权安全防护及传输合规不含限制禁止内容»]
      { required := [.«数据传输服务», .«数据跨域操作»] }]

-- 跨境 · 数据传输服务且可能跨境传输时，用户被建议事前咨询专业人员
def paragraph_53886 : Clause :=
  clause 53886 "63.2" "8f0bf06e2a6e76b2" [
    express .user .advice .provider [.«事前咨询专业人员»] { required := [.«数据传输服务», .«可能跨境传输»] },
    express .user .duty .provider [.«确保跨境合规含适用授权签约备案评估»] { required := [.«数据传输服务», .«跨境传输»] },
    express .user .liability .provider [.«相应法律后果»] { required := [.«数据传输服务», .«未守声明保证跨域操作»] },
    express .user .duty .provider [.«赔偿平台及关联方»] { required := [.«数据传输服务», .«违反跨域保证致损»] }]

-- 恢复 · 数据传输服务且使用运维助手且出现报错时，相关主体对应的效果为处理报错给恢复建议
def paragraph_54116 : Clause :=
  clause 54116 "63.3" "0ea0b2ec88d939db" [
    express .group .effect .user [.«处理报错给恢复建议»] { required := [.«数据传输服务», .«使用运维助手», .«出现报错»] },
    express .group .permission .user [.«必要范围处理错误信息»]
      { required := [.«数据传输服务», .«使用运维助手», .«生成恢复建议»] },
    express .user .duty .provider [.«审慎参考恢复建议»] { required := [.«数据传输服务»] },
    express .provider .disclaimer .user [.«建议真实准确可靠责任»] { required := [.«数据传输服务»] },
    express .user .advice .provider [.«有问题及时联系»] { required := [.«数据传输服务»] }]

-- 服务 · 专家技术服务时，用户可按需选购官网各专家项目
def paragraph_54392 : Clause :=
  clause 54392 "64.1.1" "49e6b340a56baec7" [
    express .user .permission .provider [.«按需选购官网各专家项目»] { required := [.«专家技术服务»] }]

-- 费用 · 专家技术服务时，用户应按官网时间预付
def paragraph_54478 : Clause :=
  clause 54478 "64.2.1" "01abb2eaefd81354" [
    express .user .duty .provider [.«按官网时间预付»] { required := [.«专家技术服务»] },
    express .provider .duty .user [.«提供服务»] { required := [.«专家技术服务», .«已付清全部费用»] },
    express .provider .power .user [.«拒绝或终止服务或技术支持»]
      { required := [.«专家技术服务», .«未依约付清»] }]
    (needs := ["官网付款时间"])

-- 支持 · 专家技术服务时，平台应按规格SLA以电话钉钉邮件等供给
def paragraph_54612 : Clause :=
  clause 54612 "64.3.1" "3cbc47b0050cd2fb" [
    express .provider .duty .user [.«按规格SLA以电话钉钉邮件等供给»] { required := [.«专家技术服务»] },
    express .provider .effect .user [.«不视为违约»]
      { required := [.«专家技术服务», .«未满足超出规格或SLA的需求»] }]
    (needs := ["相应服务等级承诺"])

-- 人员 · 专家技术服务时，用户应经工作人员申请发指令咨询沟通等
def paragraph_54715 : Clause :=
  clause 54715 "64.3.2" "a217032d1a7f30e8" [
    express .user .duty .provider [.«经工作人员申请发指令咨询沟通等»] { required := [.«专家技术服务»] },
    express .user .liability .provider [.«人员权限离职清退及安全手机等管理风险»] { required := [.«专家技术服务»] }]

-- 申请 · 下列流程区分购买申请与履约申请
def paragraph_54845 : Clause :=
  clause 54845 "64.3.3" "1490f7c192699312" [] (reason := "下列流程区分购买申请与履约申请")

-- 申请 · 专家技术服务时，用户应至少提前十个工作日申请
def paragraph_54868 : Clause :=
  clause 54868 "64.3.3(1)" "4ea1ba603efd7037" [
    express .user .duty .provider [.«至少提前十个工作日申请»] { required := [.«专家技术服务»] },
    express .provider .duty .user [.«按需求评估可行性»] { required := [.«专家技术服务», .«收到申请»] },
    express .user .duty .provider [.«官网下单支付»]
      { required := [.«专家技术服务», .«通过可行性评估»] }] (sources := [54845])

-- 履约 · 专家技术服务且订单生效时，用户应发起履约申请
def paragraph_54953 : Clause :=
  clause 54953 "64.3.3(2)" "4482e8809ee380f3" [
    express .user .duty .provider [.«发起履约申请»] { required := [.«专家技术服务», .«订单生效»] },
    express .provider .duty .user [.«收到需求五工作日内开始服务»]
      { required := [.«专家技术服务», .«订单生效», .«收到履约需求»] }] (sources := [54845])

-- 方案 · 专家技术服务且属定制项目时，平台应按需定制并于实施时提供技术支持
def paragraph_55001 : Clause :=
  clause 55001 "64.3.3(3)" "73b3b0e2637afee5" [
    express .provider .duty .user [.«按需定制并于实施时提供技术支持»] { required := [.«专家技术服务», .«属定制项目»] },
    express .user .advice .provider [.«在线确认及变更及时沟通»] { required := [.«专家技术服务», .«属定制项目»] },
    express .user .duty .provider [.«严按确认方案实施»] { required := [.«专家技术服务», .«方案已确认»] },
    express .provider .disclaimer .user [.«不能继续或验收不达标责任»]
      { required := [.«专家技术服务», .«无法实施或未达验收»],
        alternatives := [.«未按方案实施», .«业务场景变更等原因»] },
    express .user .duty .provider [.«另购超出部分»]
      { required := [.«专家技术服务», .«变更方案超出原服务范围»] }] (sources := [54845])

-- 权限 · 专家技术服务时，用户应提供所需资料授权必要系统权限及远程通道、维护更新安全信息
def paragraph_55193 : Clause :=
  clause 55193 "64.3.3(4)" "80b29b8738ce138f" [
    express .user .duty .provider [.«提供所需资料授权必要系统权限及远程通道», .«维护更新安全信息»] { required := [.«专家技术服务»] },
    express .provider .possibility .user [.«登录服务器或工单信息交互»] { required := [.«专家技术服务», .«为提供服务»] },
    express .provider .duty .user [.«严依明确授权范围时间操作»] { required := [.«专家技术服务»] },
    express .provider .disclaimer .user [.«安全信息保管不善致损»]
      { required := [.«专家技术服务»],
        excluded := [.«法律另规», .«双方另约»] }] (sources := [54845])

-- 验收 · 专家技术服务且服务完成时，平台应在线发起验收
def paragraph_55409 : Clause :=
  clause 55409 "64.3.4" "0f5cdf66b8328c28" [
    express .provider .duty .user [.«在线发起验收»] { required := [.«专家技术服务», .«服务完成»] },
    express .user .duty .provider [.«在线确认验收»] { required := [.«专家技术服务», .«发起验收»] },
    express .parties .effect .provider [.«视为验收通过»]
      { required := [.«专家技术服务», .«已发起验收», .«五个工作日内未确认»] }]

-- 期满 · 专家技术服务且到期未续费时，平台对应的效果为不再供给
def paragraph_55475 : Clause :=
  clause 55475 "64.3.5" "7d0720b16c0a3f22" [
    express .provider .effect .user [.«不再供给»] { required := [.«专家技术服务», .«到期未续费»] },
    express .user .duty .provider [.«提前防控自身数据风险»] { required := [.«专家技术服务»] }]

-- 范围 · 支持计划的专门场景
def paragraph_55548 : Clause :=
  clause 55548 "64.3.6" "eeb39db08a9a53f0" [] (reason := "支持计划的专门场景")

-- 定义 · 官网所示不同级别支持计划保障云上业务稳定
def paragraph_55571 : Clause :=
  clause 55571 "64.3.6(1)" "4e200c2beaeffa13" [] (sources := [55548]) (reason := "官网所示不同级别支持计划保障云上业务稳定")

-- 分级 · 支持计划时，平台有权调整基础企业顶级分级及项目
def paragraph_55674 : Clause :=
  clause 55674 "64.3.6(2)" "4e22248da3579ea8" [
    express .provider .power .user [.«调整基础企业顶级分级及项目»] { required := [.«支持计划»] },
    express .parties .effect .provider [.«服务项目按下单时页面»] { required := [.«支持计划»] },
    express .user .advice .provider [.«按智能巡检等需求选择»]
      { required := [.«支持计划»] }] (sources := [55548])
    (needs := ["购买页面"])

-- 账号 · 支持计划且实名账号购买时，双方对应的效果为所有同人实名账号含期内新增均接受条款享对应等级
def paragraph_55830 : Clause :=
  clause 55830 "64.3.6(3)" "d362cacb73cd243e" [
    express .parties .effect .provider [.«所有同人实名账号含期内新增均接受条款享对应等级»]
      { required := [.«支持计划», .«实名账号购买»] },
    express .user .effect .provider [.«视为本人账号行为»] { required := [.«支持计划», .«被授权账号操作»] },
    express .user .liability .provider [.«相应责任及服务费用»] { required := [.«支持计划», .«被授权账号操作»] },
    express .user .duty .provider [.«保证注册实名等有充分正式授权»] { required := [.«支持计划»] },
    express .provider .power .user [.«立即终止并保留追责权»] { required := [.«支持计划», .«发现核实注册实名授权瑕疵或不足»] },
    express .user .liability .provider [.«全部责任»]
      { required := [.«支持计划», .«虚假不准不全致注册失败不能使用或平台损失»] }] (sources := [55548])

-- 转让 · 支持计划且计划期内购入账号主体变更时，第三方应新主体重签明确授权账号范围
def paragraph_56214 : Clause :=
  clause 56214 "64.3.6(4)" "ad169fe90e212815" [
    express .external .duty .provider [.«新主体重签明确授权账号范围»]
      { required := [.«支持计划», .«计划期内购入账号主体变更»] }] (sources := [55548])

-- 分析 · 支持计划且使用支持计划时，平台可取得所有同人实名账号必要权限及通道并在授权内巡检分析监控
def paragraph_56300 : Clause :=
  clause 56300 "64.3.6(5)" "a64cd83f6fcd152b" [
    express .provider .permission .user [.«取得所有同人实名账号必要权限及通道并在授权内巡检分析监控»]
      { required := [.«支持计划», .«使用支持计划»] },
    express .provider .duty .user [.«定期提供服务报告»] { required := [.«支持计划», .«使用支持计划»] },
    express .user .advice .provider [.«关注范围有疑问联系客服»]
      { required := [.«支持计划»] }] (sources := [55548])
    (needs := ["授权页面"])

-- 分享 · 支持计划且在购买等级范围内时，用户可共享支持配额给关联主体
def paragraph_56508 : Clause :=
  clause 56508 "64.3.6(6)" "617363bb81b7bb0e" [
    express .user .permission .provider [.«共享支持配额给关联主体»] { required := [.«支持计划», .«在购买等级范围内»] },
    express .external .duty .provider [.«经实名云账号签条款授权服务»]
      { required := [.«支持计划», .«获授权共享»] }] (sources := [55548])

-- 钉群 · 支持计划且购买已生效时，平台应通过专属企业钉群提供服务
def paragraph_56613 : Clause :=
  clause 56613 "64.3.6(7)" "507c51432a178d83" [
    express .provider .duty .user [.«通过专属企业钉群提供服务»] { required := [.«支持计划», .«购买已生效»] },
    express .user .duty .provider [.«确保入群人员获充分合法有效授权»]
      { required := [.«支持计划», .«入群参与服务收处信息»] }] (sources := [55548])

-- 顾问 · 分开取消分析范围与取消开通，或把退订视为同一取消的必要步骤
def paragraph_56717 : Clause :=
  clause 56717 "64.3.6(8)" "4444212e8939a7d0" [
    express .provider .permission .user [.«开通智能顾问并分析既有服务信息用量以建议»]
      { required := [.«支持计划», .«开通支持计划»] },
    express .user .power .provider [.«取消勾选终止顾问服务»]
      { required := [.«支持计划», .«已用顾问», .«不再希望继续»] } (reading := .separateAdvisor),
    express .user .power .provider [.«取消勾选终止顾问服务»]
      { required := [.«支持计划», .«已用顾问», .«不再希望继续», .«退订支持计划»] } (reading := .planRequired),
    express .user .effect .provider [.«需退订支持计划才能取消开通授权»] { required := [.«支持计划»] },
    express .user .advice .provider [.«不明时取消前沟通»] { required := [.«支持计划»] },
    express .provider .effect .user [.«群及相关服务受影响»]
      { required := [.«支持计划», .«授权终止»] }] (sources := [55548])

-- 范围 · 顾问分析及可选的代巡检
def paragraph_57032 : Clause :=
  clause 57032 "64.3.7" "a053082bf2aef72a" [] (reason := "顾问分析及可选的代巡检")

-- 报告 · 智能顾问时，用户对应的效果为授权基本信息及使用情况分析是使用前提
def paragraph_57064 : Clause :=
  clause 57064 "64.3.7(1)" "8b19d57d022c5f68" [
    express .user .effect .provider [.«授权基本信息及使用情况分析是使用前提»] { required := [.«智能顾问»] },
    express .provider .duty .user [.«仅在授权内分析并提供报告»] { required := [.«智能顾问», .«已开通并授权»] },
    express .user .advice .provider [.«关注授权范围有疑问联系客服»] { required := [.«智能顾问»] },
    express .user .permission .provider [.«另授平台及专家代巡检权»]
      { required := [.«智能顾问», .«订阅支持计划期间», .«特定场景»] }] (sources := [57032])
    (needs := ["服务授权页面"])

-- 场景 · 智能顾问且月度服务报告时，双方对应的效果为特定场景
def paragraph_57325 : Clause :=
  clause 57325 "64.3.7(1).(a)" "4edc3cf8dbee165b" [
    express .parties .effect .provider [.«特定场景»]
      { required := [.«智能顾问», .«月度服务报告»] }] (sources := [57064])

-- 护航 · 智能顾问且业务护航时，双方对应的效果为特定场景
def paragraph_57336 : Clause :=
  clause 57336 "64.3.7(1).(b)" "4954e22edcf084e7" [
    express .parties .effect .provider [.«特定场景»]
      { required := [.«智能顾问», .«业务护航»] }] (sources := [57064])

-- 应急 · 智能顾问且故障及风险应急时，双方对应的效果为特定场景
def paragraph_57345 : Clause :=
  clause 57345 "64.3.7(1).(c)" "f34b3592acf0e788" [
    express .parties .effect .provider [.«特定场景»]
      { required := [.«智能顾问», .«故障及风险应急»] }] (sources := [57064])

-- 咨询 · 智能顾问且架构优化和搬栈咨询时，双方对应的效果为特定场景
def paragraph_57359 : Clause :=
  clause 57359 "64.3.7(1).(d)" "affad29b4d4cfaa4" [
    express .parties .effect .provider [.«特定场景»] { required := [.«智能顾问», .«架构优化和搬栈咨询»] },
    express .provider .permission .user [.«代巡检查询分析给风险指导»]
      { required := [.«智能顾问», .«订阅支持计划期间», .«特定场景», .«已授权代巡检»] },
    express .user .power .provider [.«随时在权限页调整代巡检授权»]
      { required := [.«智能顾问»] }] (sources := [57064, 57325, 57336, 57345])

-- 修复 · 智能顾问时，平台尽力商业合理努力并勤勉提供顾问服务
def paragraph_57445 : Clause :=
  clause 57445 "64.3.7(2)" "42a10c69ca3657f7" [
    express .provider .effort .user [.«商业合理努力并勤勉提供顾问服务»] { required := [.«智能顾问»] },
    express .provider .noDuty .user [.«巡检范围频率结果服务等级承诺», .«默认限时主动修复或进一步处理»]
      { required := [.«智能顾问»] },
    express .user .advice .provider [.«通过工单在线热线或已签专属钉群咨询»]
      { required := [.«智能顾问», .«有处理需求»] }] (sources := [57032])

-- 范围 · 原文作第六十三点三点八，位于专家技术服务小节
def paragraph_57695 : Clause :=
  clause 57695 "63.3.8" "d6069988252e17e7" [] (reason := "原文作第六十三点三点八，位于专家技术服务小节")

-- 定义 · 按业务峰值等定制保障与高可用架构
def paragraph_57717 : Clause :=
  clause 57717 "63.3.8(1)" "b539e901b01c5dc8" [] (sources := [57695]) (reason := "按业务峰值等定制保障与高可用架构")

-- 调整 · 云上稳定性保障时，用户可按需购买综合及专项服务
def paragraph_57822 : Clause :=
  clause 57822 "63.3.8(2)" "ac4717af5d746f8f" [
    express .user .permission .provider [.«按需购买综合及专项服务»] { required := [.«云上稳定性保障»] },
    express .parties .effect .provider [.«服务项目按下单时页面»] { required := [.«云上稳定性保障»] },
    express .provider .power .user [.«调整具体项目»]
      { required := [.«云上稳定性保障»] }] (sources := [57695])
    (needs := ["购买页面"])

-- 权限 · 云上稳定性保障时，用户应授权读取分析资源应用使用情况
def paragraph_58029 : Clause :=
  clause 58029 "63.3.8(3)" "957a6c4f59b87511" [
    express .user .duty .provider [.«授权读取分析资源应用使用情况»]
      { required := [.«云上稳定性保障»] }] (sources := [57695])

-- 移动 · 云上稳定性保障，客户端优化或全链路优化时，双方对应的效果为优化仅适用平台mPaaS
def paragraph_58088 : Clause :=
  clause 58088 "63.3.8(4)" "911e7de4dd793178" [
    express .parties .effect .provider [.«优化仅适用平台mPaaS»]
      { required := [.«云上稳定性保障»],
        alternatives := [.«客户端优化», .«全链路优化»] },
    express .user .advice .provider [.«购买前确认开通mPaaS»]
      { required := [.«云上稳定性保障»],
        alternatives := [.«客户端优化», .«全链路优化»] }] (sources := [57695])

-- 范围 · 应用高可用免费版
def paragraph_58163 : Clause :=
  clause 58163 "64.3.9" "0e2e079e6e331d1f" [] (reason := "应用高可用免费版")

-- 免费 · AHAS免费版时，平台对应的效果为免费架构感知故障演练及每日五节点限流降级
def paragraph_58190 : Clause :=
  clause 58190 "64.3.9(1)" "4423deec6e1c1a07" [
    express .provider .effect .user [.«免费架构感知故障演练及每日五节点限流降级»]
      { required := [.«AHAS免费版»] }] (sources := [58163])

-- 限制 · AHAS免费版且每日限流降级连接超过五节点时，平台对应的效果为不存储分析超出部分
def paragraph_58244 : Clause :=
  clause 58244 "64.3.9(2)" "f4cd68ddec9876c6" [
    express .provider .effect .user [.«不存储分析超出部分»] { required := [.«AHAS免费版», .«每日限流降级连接超过五节点»] },
    express .user .permission .provider [.«升级专业版»]
      { required := [.«AHAS免费版», .«需超过五节点»] }] (sources := [58163])

-- 范围 · 容器化交付的专门场景
def paragraph_58356 : Clause :=
  clause 58356 "64.3.10" "d62c3238e1f75922" [] (reason := "容器化交付的专门场景")

-- 定义 · 官网咨询改造含架构设计、治理和可观测性等
def paragraph_58377 : Clause :=
  clause 58377 "64.3.10(1)" "e79dcab1c55620e8" [] (sources := [58356]) (reason := "官网咨询改造含架构设计、治理和可观测性等")

-- 分级 · 容器化交付时，平台有权调整标准升级版分级及具体项目
def paragraph_58517 : Clause :=
  clause 58517 "64.3.10(2)" "6ca21181f8875b5a" [
    express .provider .power .user [.«调整标准升级版分级及具体项目»] { required := [.«容器化交付»] },
    express .parties .effect .provider [.«服务项目按下单时页面»]
      { required := [.«容器化交付»] }] (sources := [58356])
    (needs := ["购买页面"])

-- 范围 · 面向云市场合作伙伴的服务
def paragraph_58625 : Clause :=
  clause 58625 "64.3.11" "369425cd56a355ee" [] (reason := "面向云市场合作伙伴的服务")

-- 定义 · 运维、技术支持、培训、工具协助合作伙伴服务最终用户
def paragraph_58648 : Clause :=
  clause 58648 "64.3.11(1)" "9dadf86b05a9c47d" [] (sources := [58625]) (reason := "运维、技术支持、培训、工具协助合作伙伴服务最终用户")

-- 工单 · 本计划中的技术工单环节
def paragraph_58782 : Clause :=
  clause 58782 "64.3.11(2)" "da7b4497fd591293" [] (sources := [58625]) (reason := "本计划中的技术工单环节")

-- 响应 · 伙伴服务助力计划且技术工单服务时，平台应按SLA响应跟进
def paragraph_58819 : Clause :=
  clause 58819 "A" "d2d6e431b2c68390" [
    express .provider .duty .organization [.«按SLA响应跟进»] { required := [.«伙伴服务助力计划», .«技术工单服务»] },
    express .parties .effect .provider [.«解决时间视具体条件»]
      { required := [.«伙伴服务助力计划», .«技术工单服务»] }] (sources := [58782])
    (needs := ["技术工单SLA"])

-- 范围 · 伙伴服务助力计划且技术工单服务时，平台应按约定范围提供工单服务
def paragraph_58890 : Clause :=
  clause 58890 "B" "99e2663af5954456" [
    express .provider .duty .organization [.«按约定范围提供工单服务»] { required := [.«伙伴服务助力计划», .«技术工单服务»] },
    express .provider .effect .user [.«无法处理超范围需求»]
      { required := [.«伙伴服务助力计划», .«技术工单服务», .«需求超出服务范围»] }] (sources := [58782])

-- 平台 · 伙伴服务助力计划且技术工单服务时，双方对应的效果为易提作基础支撑暂不单售
def paragraph_58978 : Clause :=
  clause 58978 "C" "bcf321c3c8ed9500" [
    express .parties .effect .provider [.«易提作基础支撑暂不单售»] { required := [.«伙伴服务助力计划», .«技术工单服务»] },
    express .organization .permission .provider [.«多工单包培训叠加购买»]
      { required := [.«伙伴服务助力计划», .«技术工单服务»] }] (sources := [58782])

-- 范围 · 云迁移中心试用及后续转收费
def paragraph_59078 : Clause :=
  clause 59078 "64.3.12" "e9095757bbee5ceb" [] (reason := "云迁移中心试用及后续转收费")

-- 可靠 · 云迁移中心免费试用时，平台应提供可用可靠性支撑
def paragraph_59103 : Clause :=
  clause 59103 "64.3.12(1)" "ef61465d3e3476af" [
    express .provider .duty .user [.«提供可用可靠性支撑»] { required := [.«云迁移中心免费试用»] },
    express .provider .noDuty .user [.«承诺可用性可靠性»] { required := [.«云迁移中心免费试用»] },
    express .provider .disclaimer .user [.«使用所做工作或结果»]
      { required := [.«云迁移中心免费试用»] }] (sources := [59078])

-- 收费 · 云迁移中心免费试用时，用户无须当前支付开通使用费用
def paragraph_59200 : Clause :=
  clause 59200 "64.3.12(2)" "f5aed318777bbd90" [
    express .user .noDuty .provider [.«当前支付开通使用费用»] { required := [.«云迁移中心免费试用»] },
    express .provider .possibility .user [.«日后收费»] { required := [.«云迁移中心免费试用»] },
    express .provider .duty .user [.«提前十自然日公告或站内等公布政策规范»]
      { required := [.«云迁移中心免费试用», .«原免费服务转收费»] },
    express .user .duty .provider [.«依新政策付费遵守有效条款»] { required := [.«云迁移中心免费试用», .«收费后继续使用»] },
    express .provider .power .user [.«不再提供服务及保留业务数据»]
      { required := [.«云迁移中心免费试用», .«收费后拒付»] }] (sources := [59078])

-- 联系 · 专家技术服务时，用户应提交联系人及管理名单联系方式并提供协助
def paragraph_59442 : Clause :=
  clause 59442 "64.4.1(1)" "edcae4f286dd1141" [
    express .user .duty .provider [.«提交联系人及管理名单联系方式并提供协助»] { required := [.«专家技术服务»] },
    express .user .duty .provider [.«在线更新并及时通知»] { required := [.«专家技术服务», .«人员变动»] },
    express .user .liability .provider [.«人员信息不实不准不全或人员行为不作为后果»] { required := [.«专家技术服务»] }]

-- 软件 · 专家技术服务时，用户不得安装使用盗版软件
def paragraph_59585 : Clause :=
  clause 59585 "64.4.1(2)" "669169508f488e8c" [
    express .user .ban .provider [.«安装使用盗版软件»] { required := [.«专家技术服务»] },
    express .provider .power .user [.«拒绝部署»] { required := [.«专家技术服务», .«使用盗版软件的相关应用系统»] },
    express .user .liability .provider [.«自行安装操作等后果»] { required := [.«专家技术服务»] },
    express .user .duty .provider [.«澄清举证等一切合理措施保证平台免责»]
      { required := [.«专家技术服务», .«版权人就自行安装软件对平台提出主张»] }]

-- 质疑 · 专家技术服务且发现违反上述约定时，平台有权立即删除信息中止或终止等
def paragraph_59797 : Clause :=
  clause 59797 "64.4.1(3)" "0a988efc4fd2efab" [
    express .provider .power .user [.«立即删除信息中止或终止等»] { required := [.«专家技术服务», .«发现违反上述约定»] },
    express .provider .duty .user [.«通知用户»] { required := [.«专家技术服务», .«第三方质疑投诉»] },
    express .user .duty .provider [.«限期说明举证»] { required := [.«专家技术服务», .«第三方质疑投诉»] },
    express .user .effect .provider [.«视为逾期未反馈»] { required := [.«专家技术服务», .«联系未更新或错误致失联»] },
    express .provider .effect .user [.«采取删除信息中止终止等措施»]
      { required := [.«专家技术服务», .«第三方质疑投诉»],
        alternatives := [.«未提供相反证据», .«逾期未反馈»] },
    express .user .liability .provider [.«全部后果责任»] { required := [.«专家技术服务», .«因此被处置»] },
    express .provider .possibility .user [.«记录依法用作指证违规证据»] { required := [.«专家技术服务»] }]

-- 依据 · 专家技术服务时，平台应按产品协议本条款及相应工作说明供给
def paragraph_60076 : Clause :=
  clause 60076 "64.4.2(1)" "c669b959e252e67c" [
    express .provider .duty .user [.«按产品协议本条款及相应工作说明供给»]
      { required := [.«专家技术服务»] }]
    (needs := ["相应工作说明书"])

-- 限制 · 专家技术服务时，平台可能依特性规格限制方式范围功能
def paragraph_60116 : Clause :=
  clause 60116 "64.4.2(2)" "2a0ab7ced329da0b" [
    express .provider .possibility .user [.«依特性规格限制方式范围功能»] { required := [.«专家技术服务»] },
    express .user .duty .provider [.«阅读文档理解遵守限制»] { required := [.«专家技术服务»] }] (needs := ["使用文档"])

-- 范围 · 以下适用于实人认证使用方
def paragraph_60217 : Clause :=
  clause 60217 "@60217" "b9012ea26e790d25" [] (reason := "以下适用于实人认证使用方")

-- 保护 · 实人认证时，用户应采取合理设备技术措施组织保护信息防滥用丢失泄露及非法改删
def paragraph_60234 : Clause :=
  clause 60234 "65.1" "a77646b30d7812ee" [
    express .user .duty .provider [.«采取合理设备技术措施组织保护信息防滥用丢失泄露及非法改删»]
      { required := [.«实人认证»] }] (sources := [60217])

-- 保密 · 实人认证时，用户应确保可接触处理的雇员顾问外包服务方永久保密
def paragraph_60315 : Clause :=
  clause 60315 "65.2" "1e5ffe0028448809" [
    express .user .duty .provider [.«确保可接触处理的雇员顾问外包服务方永久保密»]
      { required := [.«实人认证»] }] (sources := [60217])

-- 内控 · 实人认证时，用户应至少建立下列内控制度
def paragraph_60376 : Clause :=
  clause 60376 "65.3" "7be30b4774944826" [
    express .user .duty .provider [.«至少建立下列内控制度»] { required := [.«实人认证»] }] (sources := [60217])

-- 权限 · 实人认证时，用户应仅为需接触人员开权限并依权处理
def paragraph_60413 : Clause :=
  clause 60413 "65.3(1)" "05284b5677c52db7" [
    express .user .duty .provider [.«仅为需接触人员开权限并依权处理»]
      { required := [.«实人认证»] }] (sources := [60376])

-- 信息 · 实人认证时，用户不得明文存储敏感隐私信息
def paragraph_60459 : Clause :=
  clause 60459 "65.3(2)" "1bdfbf77155e4c5e" [
    express .user .ban .provider [.«明文存储敏感隐私信息»] { required := [.«实人认证»] },
    express .user .duty .provider [.«传输采用合理加密»] { required := [.«实人认证»] }] (sources := [60376])

-- 记录 · 实人认证时，用户应建审查跟踪机制记录访问使用复制处理对象身份时间用途
def paragraph_60500 : Clause :=
  clause 60500 "65.3(3)" "f0b753cef4d4d43e" [
    express .user .duty .provider [.«建审查跟踪机制记录访问使用复制处理对象身份时间用途»]
      { required := [.«实人认证»] }] (sources := [60376])

-- 检查 · 实人认证时，用户应勤勉审慎检查信息安全并留记录
def paragraph_60567 : Clause :=
  clause 60567 "65.3(4)" "c29a33770241c9d3" [
    express .user .duty .provider [.«勤勉审慎检查信息安全并留记录»]
      { required := [.«实人认证»] }] (sources := [60376])

-- 货币 · 实人认证时，用户不得非法或变相从事虚拟币发行业务交易融资储存等、非法集资炒作或兑换、提供虚拟币定价中介技术营销等支持
def paragraph_60610 : Clause :=
  clause 60610 "65.4" "527aff4a3a634df3" [
    express .user .ban .provider [.«非法或变相从事虚拟币发行业务交易融资储存等», .«非法集资炒作或兑换», .«提供虚拟币定价中介技术营销等支持»]
      { required := [.«实人认证»] }] (sources := [60217])

-- 积分 · 实人认证时，用户不得可与主权货币互兑或无兑换场景流通积分、提供与实际营销费用无关积分或用于用户间结算、允许跨工作室积分或提供持有收益
def paragraph_60802 : Clause :=
  clause 60802 "65.5" "72700d29a44e069b" [
    express .user .ban .provider [.«可与主权货币互兑或无兑换场景流通积分», .«提供与实际营销费用无关积分或用于用户间结算», .«允许跨工作室积分或提供持有收益»]
      { required := [.«实人认证»] }] (sources := [60217])

-- 主体 · 信息核验时，双方对应的效果为江苏智能科技公司提供以实际订购为准的核验且商户含个人团队组织
def paragraph_60961 : Clause :=
  clause 60961 "66.1" "b8ae203cc8a32f84" [
    express .parties .effect .provider [.«江苏智能科技公司提供以实际订购为准的核验且商户含个人团队组织»]
      { required := [.«信息核验»] },
    express .user .possibility .provider [.«向多家公司分别付款»] { required := [.«信息核验», .«购买多项云产品»] },
    express .parties .effect .provider [.«本人提交身份供核验的自然人为信息主体»] { required := [.«信息核验»] }]

-- 授权 · 信息核验时，用户应交付前取得信息主体合法有效授权至少覆盖以下四项
def paragraph_61205 : Clause :=
  clause 61205 "66.2" "1669484ae0260d2d" [
    express .user .duty .provider [.«交付前取得信息主体合法有效授权至少覆盖以下四项»] { required := [.«信息核验»] }]

-- 传输 · 信息核验时，用户应取得向平台传身份信息作认证的同意
def paragraph_61275 : Clause :=
  clause 61275 "66.2(1)" "676132105051288d" [
    express .user .duty .provider [.«取得向平台传身份信息作认证的同意»]
      { required := [.«信息核验»] }] (sources := [61205])

-- 比对 · 信息核验时，用户应取得平台向合法留存机构核对必要信息的同意
def paragraph_61308 : Clause :=
  clause 61308 "66.2(2)" "83b1afe195410aaa" [
    express .user .duty .provider [.«取得平台向合法留存机构核对必要信息的同意»]
      { required := [.«信息核验»] }] (sources := [61205])

-- 查询 · 信息核验时，用户应取得提供手机号设备号向合法留存机构核实作弊欺诈的同意
def paragraph_61343 : Clause :=
  clause 61343 "66.2(3)" "af1437db249a4c6e" [
    express .user .duty .provider [.«取得提供手机号设备号向合法留存机构核实作弊欺诈的同意»]
      { required := [.«信息核验»] }] (sources := [61205])

-- 返回 · 信息核验时，用户应取得返回核实结果的同意
def paragraph_61394 : Clause :=
  clause 61394 "66.2(4)" "156e143060aad895" [
    express .user .duty .provider [.«取得返回核实结果的同意»] { required := [.«信息核验»] },
    express .provider .power .user [.«核实授权情况»] { required := [.«信息核验»] },
    express .user .duty .provider [.«必要协助含提供页面合同截图»] { required := [.«信息核验», .«核实授权情况»] },
    express .user .effect .provider [.«不因检查或结论免除保证义务责任»]
      { required := [.«信息核验»] }] (sources := [61205])

-- 赔偿 · 信息核验且未获必要授权且平台收受提供处理信息致损时，用户应赔偿平台损失
def paragraph_61528 : Clause :=
  clause 61528 "66.3" "8ddef6a093b38b7b" [
    express .user .duty .provider [.«赔偿平台损失»] { required := [.«信息核验», .«未获必要授权», .«平台收受提供处理信息致损»] }]

-- 禁令 · 下列十一类禁止用途
def paragraph_61626 : Clause :=
  clause 61626 "66.4" "66ec1586caa36c8c" [] (reason := "下列十一类禁止用途")

-- 货币 · 信息核验时，用户不得非法或变相从事虚拟币发行业务交易融资储存等
def paragraph_61640 : Clause :=
  clause 61640 "66.4(1)" "7cb07e0f31241409" [
    express .user .ban .provider [.«非法或变相从事虚拟币发行业务交易融资储存等»]
      { required := [.«信息核验»] }] (sources := [61626])

-- 集资 · 信息核验时，用户不得非法虚拟币集资炒作
def paragraph_61730 : Clause :=
  clause 61730 "66.4(2)" "335edfe07736d478" [
    express .user .ban .provider [.«非法虚拟币集资炒作»] { required := [.«信息核验»] }] (sources := [61626])

-- 兑换 · 信息核验时，用户不得非法法币代币虚拟币兑换
def paragraph_61753 : Clause :=
  clause 61753 "66.4(3)" "0e75e9163268ed74" [
    express .user .ban .provider [.«非法法币代币虚拟币兑换»] { required := [.«信息核验»] }] (sources := [61626])

-- 中介 · 信息核验时，用户不得提供虚拟币定价中介
def paragraph_61782 : Clause :=
  clause 61782 "66.4(4)" "37d91dee0e1adc0c" [
    express .user .ban .provider [.«提供虚拟币定价中介»] { required := [.«信息核验»] }] (sources := [61626])

-- 支持 · 信息核验时，用户不得提供虚拟币技术营销等支持
def paragraph_61803 : Clause :=
  clause 61803 "66.4(5)" "6ca6a84957d90cae" [
    express .user .ban .provider [.«提供虚拟币技术营销等支持»] { required := [.«信息核验»] }] (sources := [61626])

-- 积分 · 信息核验时，用户不得提供可与主权货币互兑积分
def paragraph_61833 : Clause :=
  clause 61833 "66.4(6)" "9fdb7eb462feaf00" [
    express .user .ban .provider [.«提供可与主权货币互兑积分»] { required := [.«信息核验»] }] (sources := [61626])

-- 流通 · 信息核验时，用户不得提供无兑换场景积分转账交易流通
def paragraph_61867 : Clause :=
  clause 61867 "66.4(7)" "4cfd35c454aa3262" [
    express .user .ban .provider [.«提供无兑换场景积分转账交易流通»]
      { required := [.«信息核验»] }] (sources := [61626])

-- 结算 · 信息核验时，用户不得提供与实际营销费用无关积分或用于用户间结算
def paragraph_61894 : Clause :=
  clause 61894 "66.4(8)" "0806173e91ec5e94" [
    express .user .ban .provider [.«提供与实际营销费用无关积分或用于用户间结算»]
      { required := [.«信息核验»] }] (sources := [61626])

-- 跨界 · 信息核验时，用户不得允许服务商提供跨工作室积分
def paragraph_61935 : Clause :=
  clause 61935 "66.4(9)" "f342da85e1176b26" [
    express .user .ban .provider [.«允许服务商提供跨工作室积分»] { required := [.«信息核验»] }] (sources := [61626])

-- 收益 · 信息核验时，用户不得给持有积分提供附加收益
def paragraph_61954 : Clause :=
  clause 61954 "66.4(10)" "3c1254fff9d759c4" [
    express .user .ban .provider [.«给持有积分提供附加收益»] { required := [.«信息核验»] }] (sources := [61626])

-- 其他 · 信息核验时，用户不得其他违法违规违约行为
def paragraph_61980 : Clause :=
  clause 61980 "66.4(11)" "f4111ea28a025c3d" [
    express .user .ban .provider [.«其他违法违规违约行为»] { required := [.«信息核验»] }] (sources := [61626])

-- 投诉 · 信息核验且第三方质疑投诉时，平台应通知用户
def paragraph_62002 : Clause :=
  clause 62002 "66.5" "80440751546c9be5" [
    express .provider .duty .user [.«通知用户»] { required := [.«信息核验», .«第三方质疑投诉»] },
    express .user .duty .provider [.«限期说明举证»] { required := [.«信息核验», .«第三方质疑投诉»] },
    express .provider .effect .user [.«采取删除信息中止终止等措施»]
      { required := [.«信息核验», .«第三方质疑投诉»],
        alternatives := [.«未提供相反证据», .«逾期未反馈»] },
    express .user .liability .provider [.«损失责任»] { required := [.«信息核验», .«因此被处置»] },
    express .user .effect .provider [.«视为逾期未反馈»] { required := [.«信息核验», .«联系未更新或错误致失联»] }]

-- 转让 · 信息核验，排除平台事先书面同意时，用户不得委托代理转包等移转全部部分权义给第三方
def paragraph_62174 : Clause :=
  clause 62174 "66.6" "b43b339ade612981" [
    express .user .ban .provider [.«委托代理转包等移转全部部分权义给第三方»]
      { required := [.«信息核验»],
        excluded := [.«平台事先书面同意»] },
    express .user .duty .provider [.«发书面通知后五工作日内支付五十万元违约金»]
      { required := [.«信息核验», .«未经书面同意转让», .«平台已发书面通知»] },
    express .user .duty .provider [.«补足损失»] { required := [.«信息核验», .«未经书面同意转让», .«违约金不足补损»] },
    express .provider .power .user [.«中止或提前终止协议»] { required := [.«信息核验», .«未经书面同意转让»] },
    express .user .liability .provider [.«提前终止给任何第三方造成的损失»]
      { required := [.«信息核验», .«因违规转让提前终止致第三方损失»] }]

-- 定义 · 以官网显示的容器及技术网络支持为范围
def paragraph_62362 : Clause :=
  clause 62362 "67.1" "f51bf90ec534f7e1" [] (reason := "以官网显示的容器及技术网络支持为范围")

-- 操作 · 容器服务时，用户承担的责任为自行判断及操作结果
def paragraph_62423 : Clause :=
  clause 62423 "67.2" "2dc477c2f8528642" [
    express .user .liability .provider [.«自行判断及操作结果»] { required := [.«容器服务»] }]

-- 适配 · 容器服务时，用户应判断软硬件适配性
def paragraph_62487 : Clause :=
  clause 62487 "67.2.1" "fa4b487881c0814b" [
    express .user .duty .provider [.«判断软硬件适配性»] { required := [.«容器服务»] }] (sources := [62423])

-- 部署 · 容器服务且安装部署时，用户应确保指定产品操作权
def paragraph_62531 : Clause :=
  clause 62531 "67.2.2" "42fc58168af15d84" [
    express .user .duty .provider [.«确保指定产品操作权»] { required := [.«容器服务», .«安装部署»] },
    express .user .effect .provider [.«平台依指令操作视为已授权»] { required := [.«容器服务», .«平台依指令操作»] },
    express .user .liability .provider [.«全部操作及后果»]
      { required := [.«容器服务», .«平台依指令操作»] }] (sources := [62423])

-- 编写 · 容器服务时，用户承担的责任为自行编写代码设置业务逻辑等后果
def paragraph_62646 : Clause :=
  clause 62646 "67.2.3" "cce43e91d1487259" [
    express .user .liability .provider [.«自行编写代码设置业务逻辑等后果»]
      { required := [.«容器服务»] }] (sources := [62423])

-- 应用 · 容器服务时，用户应负责所部署软件应用版权安全
def paragraph_62682 : Clause :=
  clause 62682 "67.3" "935c8789418b9863" [
    express .user .duty .provider [.«负责所部署软件应用版权安全»] { required := [.«容器服务»] }]

-- 集群 · 容器服务且已开通时，用户可开通即使用
def paragraph_62726 : Clause :=
  clause 62726 "67.4" "98ab1043b0560a25" [
    express .user .permission .provider [.«开通即使用»] { required := [.«容器服务», .«已开通»] },
    express .provider .effect .user [.«停供容器服务»] { required := [.«容器服务», .«删除所有集群»] }]

-- 治理 · 访问控制且使用身份权限治理功能时，用户应授权访问分析配置及访问标识状态时点作持续检测
def paragraph_62789 : Clause :=
  clause 62789 "68.1" "60b8ea0ee7f6fdcf" [
    express .user .duty .provider [.«授权访问分析配置及访问标识状态时点作持续检测»]
      { required := [.«访问控制», .«使用身份权限治理功能»] }]

-- 预装 · 弹性高性能计算时，双方对应的效果为预装开源软件由社区提供
def paragraph_62961 : Clause :=
  clause 62961 "69.1" "06a943d75c6811db" [
    express .parties .effect .provider [.«预装开源软件由社区提供»] { required := [.«弹性高性能计算»] },
    express .provider .noDuty .user [.«保证预装开源软件安全可用»] { required := [.«弹性高性能计算»] },
    express .provider .disclaimer .user [.«开源软件缺陷致数据损失»] { required := [.«弹性高性能计算»] }]

-- 显卡 · 弹性高性能计算且选择GPU系列时，用户应遵守英伟达软件许可以及CUDA许可
def paragraph_63056 : Clause :=
  clause 63056 "69.1.1" "8882578ccdab13a5" [
    express .user .duty .provider [.«遵守英伟达软件许可以及CUDA许可»]
      { required := [.«弹性高性能计算», .«选择GPU系列»] }] (sources := [62961])
    (needs := ["NVIDIA软件用户使用许可", "CUDA最终用户许可协议"])

-- 工具 · 弹性高性能计算且选OneAPI时，用户应遵守英特尔开发工具终端许可
def paragraph_63118 : Clause :=
  clause 63118 "69.1.2" "2a5f9d5d81b1bea2" [
    express .user .duty .provider [.«遵守英特尔开发工具终端许可»]
      { required := [.«弹性高性能计算», .«选OneAPI»] }] (sources := [62961])
    (needs := ["Intel开发工具许可"])

-- 续费 · 弹性高性能计算且集群即将欠费时，用户应及时续费
def paragraph_63198 : Clause :=
  clause 63198 "69.2" "9b84e7b5718348f2" [
    express .user .duty .provider [.«及时续费»] { required := [.«弹性高性能计算», .«集群即将欠费»] },
    express .provider .power .user [.«停止服务»]
      { required := [.«弹性高性能计算», .«集群即将欠费»],
        excluded := [.«及时续费»] },
    express .provider .noDuty .user [.«继续存储数据»]
      { required := [.«弹性高性能计算», .«集群即将欠费»],
        excluded := [.«及时续费»] }]

-- 余额 · 弹性高性能计算且按量付费时，用户应保持扣款渠道充足
def paragraph_63256 : Clause :=
  clause 63256 "69.2.1" "33b8aaf54414d87f" [
    express .user .duty .provider [.«保持扣款渠道充足»]
      { required := [.«弹性高性能计算», .«按量付费»] }] (sources := [63198])

-- 暂停 · 弹性高性能计算且按量付费且扣款渠道不足欠费时，平台有权即时暂停并冻结操作
def paragraph_63349 : Clause :=
  clause 63349 "69.2.1(1)" "ed86409e63bcb335" [
    express .provider .power .user [.«即时暂停并冻结操作»]
      { required := [.«弹性高性能计算», .«按量付费», .«扣款渠道不足欠费»] }] (sources := [63256])

-- 延停 · 弹性高性能计算且按量付费且延停期间时，用户可继续使用相关服务
def paragraph_63386 : Clause :=
  clause 63386 "69.2.1(2)" "0f3c90da89697adc" [
    express .user .permission .provider [.«继续使用相关服务»]
      { required := [.«弹性高性能计算», .«按量付费», .«延停期间»] },
    express .user .duty .provider [.«按正常标准付费»] { required := [.«弹性高性能计算», .«按量付费», .«延停期间»] },
    express .provider .effect .user [.«暂停冻结操作»]
      { required := [.«弹性高性能计算», .«按量付费», .«延停期满»],
        excluded := [.«付清欠费»] }] (sources := [63256])

-- 额度 · 弹性高性能计算且按量付费时，平台有权按消费信用等评定调整延停权益
def paragraph_63517 : Clause :=
  clause 63517 "69.2.1(3)" "b2623cd5b8f6e5e0" [
    express .provider .power .user [.«按消费信用等评定调整延停权益»] { required := [.«弹性高性能计算», .«按量付费»] },
    express .parties .effect .provider [.«以控制台实际展示为准»] { required := [.«弹性高性能计算», .«按量付费»] },
    express .user .permission .provider [.«自行关延停额度或经工作人员关时长»] { required := [.«弹性高性能计算», .«按量付费»] },
    express .provider .effect .user [.«自欠费且关闭延停时暂停»]
      { required := [.«弹性高性能计算», .«按量付费», .«欠费», .«关闭延停权益»] }] (sources := [63256])
    (needs := ["用户控制台"])

-- 宽限 · 弹性高性能计算且按量付费且暂停起宽限期内时，平台应存储数据并持续计存储费
def paragraph_63636 : Clause :=
  clause 63636 "69.2.1(4)" "e7e6b67331052769" [
    express .provider .duty .user [.«存储数据并持续计存储费»]
      { required := [.«弹性高性能计算», .«按量付费», .«暂停起宽限期内»] },
    express .provider .effect .user [.«停供及不可逆清空所存全部数据»]
      { required := [.«弹性高性能计算», .«按量付费», .«宽限期满»],
        excluded := [.«付清欠费»] }] (sources := [63256])

-- 伸缩 · 弹性高性能计算且使用自动伸缩时，用户应使用前阅读理解指引后果并依指引操作
def paragraph_63749 : Clause :=
  clause 63749 "69.3" "579dc04bd26e0fdd" [
    express .user .duty .provider [.«使用前阅读理解指引后果并依指引操作»] { required := [.«弹性高性能计算», .«使用自动伸缩»] },
    express .user .advice .provider [.«谨慎操作»] { required := [.«弹性高性能计算», .«使用自动伸缩»] },
    express .user .liability .provider [.«自行判断结果»] { required := [.«弹性高性能计算», .«使用自动伸缩»] }]

-- 设置 · 弹性高性能计算且自行设置时，用户承担的责任为自定伸缩规则行为及后果
def paragraph_63925 : Clause :=
  clause 63925 "69.3.1" "ed500988f29a857d" [
    express .user .liability .provider [.«自定伸缩规则行为及后果»]
      { required := [.«弹性高性能计算», .«自行设置»] }] (sources := [63749])

-- 释放 · 弹性高性能计算且平台按所选伸缩规则创建释放时，用户对应的效果为按所选规则创建释放视为本人操作并自担后果
def paragraph_63996 : Clause :=
  clause 63996 "69.3.2" "cd1d60f296def718" [
    express .user .effect .provider [.«按所选规则创建释放视为本人操作并自担后果»]
      { required := [.«弹性高性能计算», .«平台按所选伸缩规则创建释放»] }] (sources := [63749])

-- 费用 · 弹性高性能计算且经自动伸缩获得使用云服务器时，用户应按时价缴费并遵守云服务器协议
def paragraph_64069 : Clause :=
  clause 64069 "69.3.3" "02ba95cf14c2b84a" [
    express .user .duty .provider [.«按时价缴费并遵守云服务器协议»]
      { required := [.«弹性高性能计算», .«经自动伸缩获得使用云服务器»] }] (sources := [63749])
    (needs := ["云服务器服务协议"])

-- 接受 · 云行情且订购或使用云行情时，用户对应的效果为知悉理解接受下列条件
def paragraph_64167 : Clause :=
  clause 64167 "@64167" "d1f73783e9121297" [
    express .user .effect .provider [.«知悉理解接受下列条件»] { required := [.«云行情», .«订购或使用云行情»] }]

-- 前提 · 云行情时，用户应开通前获数据方书面同意
def paragraph_64205 : Clause :=
  clause 64205 "70.1" "0212e0004cef37a6" [
    express .user .duty .provider [.«开通前获数据方书面同意»] { required := [.«云行情»] }] (sources := [64167])

-- 确认 · 云行情时，用户应按格式申请邮件并抄指定确认邮箱
def paragraph_64244 : Clause :=
  clause 64244 "70.2" "b44d07ee490990ce" [
    express .user .duty .provider [.«按格式申请邮件并抄指定确认邮箱»] { required := [.«云行情»] },
    express .provider .permission .user [.«读取解析确认邮箱中用户邮件»]
      { required := [.«云行情», .«核对书面同意»] }] (sources := [64167])

-- 报备 · 云行情时，用户应依规定时间项目及时准确报备人员数类别等
def paragraph_64384 : Clause :=
  clause 64384 "70.3" "712a687f21d9bda0" [
    express .user .duty .provider [.«依规定时间项目及时准确报备人员数类别等»] { required := [.«云行情»] },
    express .user .liability .provider [.«罚金审计调查停用等责任»]
      { required := [.«云行情», .«报备不及时或不准确»] }] (sources := [64167])
    (needs := ["报备页面"])

-- 提供 · 云行情时，平台可向数据方提供报备信息
def paragraph_64582 : Clause :=
  clause 64582 "70.4" "0c9ab312518cf5c4" [
    express .provider .permission .user [.«向数据方提供报备信息»]
      { required := [.«云行情»] }] (sources := [64167])

-- 外供 · 云行情，排除另有约定时，用户不得对第三方提供透露数据资料或据此对外提供SaaS
def paragraph_64625 : Clause :=
  clause 64625 "70.5" "d8a39b480d3cbabc" [
    express .user .ban .provider [.«对第三方提供透露数据资料或据此对外提供SaaS»]
      { required := [.«云行情»],
        excluded := [.«另有约定»] }] (sources := [64167])

-- 合同 · 云行情时，用户应遵守与数据方所签协议
def paragraph_64702 : Clause :=
  clause 64702 "70.6" "d68fdc72e366a708" [
    express .user .duty .external [.«遵守与数据方所签协议»] { required := [.«云行情»] },
    express .external .claim .user [.«追究相应责任»]
      { required := [.«云行情», .«违反数据方协议»] }] (sources := [64167])
    (needs := ["数据方书面协议"])

-- 现状 · 云行情时，平台尽力商业合理努力及时准确提供服务信息
def paragraph_64763 : Clause :=
  clause 64763 "70.7" "fd7ea9102ebb4011" [
    express .provider .effort .user [.«商业合理努力及时准确提供服务信息»] { required := [.«云行情»] },
    express .parties .effect .provider [.«依现状提供服务及相关信息材料»] { required := [.«云行情»] },
    express .provider .noDuty .user [.«明示以外保证»] { required := [.«云行情»] }] (sources := [64167])

-- 原因 · 云行情且数据方致无法及时准确提供时，平台对应的效果为不视为违约
def paragraph_64909 : Clause :=
  clause 64909 "70.8" "148bd60013a4ebe2" [
    express .provider .effect .user [.«不视为违约»] { required := [.«云行情», .«数据方致无法及时准确提供»] },
    express .provider .disclaimer .user [.«未及时准确供给责任»]
      { required := [.«云行情», .«数据方致无法及时准确提供»] }] (sources := [64167])

-- 用户 · DataV时，双方对应的效果为用户含个人团队公司组织等
def paragraph_65002 : Clause :=
  clause 65002 "71.1.1" "e6f8751e5561fc01" [
    express .parties .effect .provider [.«用户含个人团队公司组织等»] { required := [.«DataV»] }]

-- 服务 · 平台独立研发自有权利网络服务，详见订购页
def paragraph_65063 : Clause :=
  clause 65063 "71.1.2" "3616ac9cf270d671" [] (needs := ["产品说明"]) (reason := "平台独立研发自有权利网络服务，详见订购页")

-- 网站 · 数加网站指data.aliyun.com
def paragraph_65128 : Clause :=
  clause 65128 "71.1.3" "5c3d9e5bb5996caf" [] (reason := "数加网站指data.aliyun.com")

-- 计费 · DataV时，平台应数加公布计费模式价格并依时价计费
def paragraph_65172 : Clause :=
  clause 65172 "71.2.1" "3b4bfa8592151a33" [
    express .provider .duty .user [.«数加公布计费模式价格并依时价计费»] { required := [.«DataV»] },
    express .provider .power .user [.«调整费用标准及收费方式»] { required := [.«DataV»] },
    express .provider .duty .user [.«订购页公示»]
      { required := [.«DataV», .«调整计费»] }]
    (needs := ["数加网站公告及订购页面"])

-- 退款 · DataV且同意开通使用权限后时，平台对应的效果为不退已付服务费
def paragraph_65288 : Clause :=
  clause 65288 "71.2.2" "d368fd4db98c57d0" [
    express .provider .effect .user [.«不退已付服务费»] { required := [.«DataV», .«同意开通使用权限后»] }]

-- 购买 · DataV且购买服务时，用户应确保付款云账号余额足
def paragraph_65339 : Clause :=
  clause 65339 "71.2.3" "5f09d9b07b6376ea" [
    express .user .duty .provider [.«确保付款云账号余额足»] { required := [.«DataV», .«购买服务»] },
    express .provider .effect .user [.«从绑定云账号自动扣款»] { required := [.«DataV», .«购买服务»] },
    express .provider .effect .user [.«支付成功自动开通»] { required := [.«DataV», .«支付成功»] }]

-- 续费 · DataV且勾选自动续费时，用户应到期前三十日内确保支付宝余额足
def paragraph_65426 : Clause :=
  clause 65426 "71.2.4" "7d8f483e79fb0113" [
    express .user .duty .provider [.«到期前三十日内确保支付宝余额足»] { required := [.«DataV», .«勾选自动续费»] },
    express .provider .effect .user [.«自动扣绑定云账号余额作新期费用»]
      { required := [.«DataV», .«勾选自动续费», .«绑定云账号余额足»] },
    express .user .liability .provider [.«自动续费失败后果»]
      { required := [.«DataV», .«勾选自动续费», .«云账号余额不足致自动续费失败»] }]

-- 优惠 · DataV时，平台有权按推广需要推出优惠
def paragraph_65559 : Clause :=
  clause 65559 "71.2.5" "e5f67848add2cf12" [
    express .provider .power .user [.«按推广需要推出优惠»] { required := [.«DataV»] },
    express .parties .effect .provider [.«一次性且不含赠项修改更新维护费并不可折价抵价»] { required := [.«DataV»] }]

-- 账号 · DataV时，用户应仅经账号密码登录且限内部使用
def paragraph_65691 : Clause :=
  clause 65691 "71.2.6(1)" "3186e1b8b1e6c3e6" [
    express .user .duty .provider [.«仅经账号密码登录且限内部使用»] { required := [.«DataV»] },
    express .provider .effect .user [.«仅据登录账号确认用户»] { required := [.«DataV»] },
    express .user .ban .provider [.«转售出租出借等移转账号»] { required := [.«DataV»] }]

-- 限制 · DataV且服务期内且注册方限制登录时，平台对应的效果为限用且服务期不中断
def paragraph_65817 : Clause :=
  clause 65817 "71.2.6(2)" "d4314ee186683f5e" [
    express .provider .effect .user [.«限用且服务期不中断»] { required := [.«DataV», .«服务期内», .«注册方限制登录»] },
    express .user .permission .provider [.«继续用至期满»] { required := [.«DataV», .«服务期内», .«注册方解除限制»] }]

-- 终止 · DataV且服务期内且注册方永久禁登时，平台对应的效果为随之终止服务
def paragraph_65956 : Clause :=
  clause 65956 "71.2.6(3)" "bdbd584ce4a06785" [
    express .provider .effect .user [.«随之终止服务»] { required := [.«DataV», .«服务期内», .«注册方永久禁登»] }]

-- 费用 · DataV且因登录限制暂停或终止时，平台对应的效果为不退已收服务费
def paragraph_66028 : Clause :=
  clause 66028 "71.2.6(4)" "9091c812dbbfce0a" [
    express .provider .effect .user [.«不退已收服务费»] { required := [.«DataV», .«因登录限制暂停或终止»] },
    express .provider .disclaimer .user [.«因登录处置停用的直接间接损失»]
      { required := [.«DataV», .«因登录限制暂停或终止»] }] (sources := [65817, 65956])

-- 变更 · DataV时，用户应遵守协议及展示页规范流程
def paragraph_66120 : Clause :=
  clause 66120 "71.3.1" "da91094c75cf56a3" [
    express .user .duty .provider [.«遵守协议及展示页规范流程»] { required := [.«DataV»] },
    express .provider .duty .user [.«提前三十天在数加网站公告修改»] { required := [.«DataV», .«本服务协议内容变更»] },
    express .user .power .provider [.«停止使用»] { required := [.«DataV», .«不同意变更»] },
    express .provider .duty .user [.«结算服务费»] { required := [.«DataV», .«因不同意变更停用», .«有服务费»] },
    express .user .duty .provider [.«迁出业务数据»] { required := [.«DataV», .«因不同意变更停用»] },
    express .user .effect .provider [.«视为接受修改»]
      { required := [.«DataV», .«继续使用DataV»] }]
    (needs := ["数加网站"])

-- 支付 · DataV时，用户应按页面提示及协议缴费
def paragraph_66343 : Clause :=
  clause 66343 "71.3.2" "13f4445cd21817d1" [
    express .user .duty .provider [.«按页面提示及协议缴费»] { required := [.«DataV»] }]

-- 数据 · DataV时，用户应仅用正常合法商业科研等数据并守国家地方要求
def paragraph_66381 : Clause :=
  clause 66381 "71.3.3" "921c62146e3d7430" [
    express .user .duty .provider [.«仅用正常合法商业科研等数据并守国家地方要求»] { required := [.«DataV»] },
    express .user .duty .provider [.«取得相关许可批准»] { required := [.«DataV», .«必要时»] }]

-- 限制 · 对上传运行的数据程序禁止直接或间接含下列目的功能组件
def paragraph_66475 : Clause :=
  clause 66475 "71.3.4" "715058b4c8d0b746" [] (reason := "对上传运行的数据程序禁止直接或间接含下列目的功能组件")

-- 保护 · DataV时，用户不得含规避或尝试规避安全机制防御工具系统配置的目的功能组件
def paragraph_66532 : Clause :=
  clause 66532 "71.3.4(1)" "78353cf880e78c21" [
    express .user .ban .provider [.«含规避或尝试规避安全机制防御工具系统配置的目的功能组件»]
      { required := [.«DataV»] }] (sources := [66475])

-- 有害 · DataV时，用户不得含可能不利的病毒破坏数据程序
def paragraph_66581 : Clause :=
  clause 66581 "71.3.4(2)" "56563bce3f6f9a21" [
    express .user .ban .provider [.«含可能不利的病毒破坏数据程序»]
      { required := [.«DataV»] }] (sources := [66475])

-- 干扰 · DataV时，用户不得干扰或试图干扰功能正常运行
def paragraph_66618 : Clause :=
  clause 66618 "71.3.4(3)" "8bd79bbb2266f46c" [
    express .user .ban .provider [.«干扰或试图干扰功能正常运行»] { required := [.«DataV»] }] (sources := [66475])

-- 负面 · DataV时，用户不得可能削弱损害服务或平台的使用
def paragraph_66656 : Clause :=
  clause 66656 "71.3.4(4)" "4b7622c3ad6b98f0" [
    express .user .ban .provider [.«可能削弱损害服务或平台的使用»]
      { required := [.«DataV»] }] (sources := [66475])

-- 软件 · DataV时，用户不得安装使用盗版软件
def paragraph_66696 : Clause :=
  clause 66696 "71.3.5" "9594800b0354ef9e" [
    express .user .ban .provider [.«安装使用盗版软件»] { required := [.«DataV»] },
    express .user .liability .provider [.«自行安装操作等后果»] { required := [.«DataV»] }]

-- 指引 · DataV时，用户应阅读说明依指引操作含按规范编写代码
def paragraph_66762 : Clause :=
  clause 66762 "71.3.6" "81b2ec304cda0f1a" [
    express .user .duty .provider [.«阅读说明依指引操作含按规范编写代码»]
      { required := [.«DataV»] }]
    (needs := ["数加服务说明"])

-- 上传 · DataV时，用户应自行上传所需数据
def paragraph_66864 : Clause :=
  clause 66864 "71.3.7" "aefaac8673b92cb7" [
    express .user .duty .provider [.«自行上传所需数据»] { required := [.«DataV»] },
    express .user .liability .provider [.«因自身原因上传中泄漏丢失等风险»] { required := [.«DataV»] }]

-- 终止 · DataV，未依约履行付款义务或严重违反承诺或严重违法或其他严重违反本协议时，平台有权单方终止且不退已付费用
def paragraph_66939 : Clause :=
  clause 66939 "71.3.8" "30d154885b0fd4b4" [
    express .provider .power .user [.«单方终止且不退已付费用»]
      { required := [.«DataV»],
        alternatives := [.«未依约履行付款义务», .«严重违反承诺», .«严重违法», .«其他严重违反本协议»] }]

-- 软件 · 甲方所供软件含框架工具硬件系统各形式代码及调试更新，本节以甲方为提供者乙方为被许可使用者
def paragraph_67089 : Clause :=
  clause 67089 "72.1.1" "c2ef25c8f914b12e" [] (reason := "甲方所供软件含框架工具硬件系统各形式代码及调试更新，本节以甲方为提供者乙方为被许可使用者")

-- 目的 · 机器人流程自动化时，双方对应的效果为限乙方设备内部开发测试评估等用途
def paragraph_67222 : Clause :=
  clause 67222 "72.1.2" "d5be2bf7db9e9c67" [
    express .parties .effect .provider [.«限乙方设备内部开发测试评估等用途»] { required := [.«机器人流程自动化»] }]

-- 许可 · 机器人流程自动化时，双方对应的效果为限期为约定目的非独占可撤销不可分许可
def paragraph_67277 : Clause :=
  clause 67277 "72.1.3" "41c7498884469ffa" [
    express .parties .effect .provider [.«限期为约定目的非独占可撤销不可分许可»] { required := [.«机器人流程自动化»] }]

-- 开源 · 下列要求按软件自身、集成衍生及共同发布的软件判断
def paragraph_67333 : Clause :=
  clause 67333 "72.1.4" "6fd49c23cda1cfe0" [] (reason := "下列要求按软件自身、集成衍生及共同发布的软件判断")

-- 披露 · 机器人流程自动化且源码披露或发布条件时，双方对应的效果为开源软件定义条件
def paragraph_67384 : Clause :=
  clause 67384 "72.1.4(1)" "f523a1580f2d041e" [
    express .parties .effect .provider [.«开源软件定义条件»]
      { required := [.«机器人流程自动化», .«源码披露或发布条件»] }] (sources := [67333])

-- 衍生 · 机器人流程自动化且衍生生成或发布需授权第三方时，双方对应的效果为开源软件定义条件
def paragraph_67398 : Clause :=
  clause 67398 "72.1.4(2)" "90cdccc0c526e355" [
    express .parties .effect .provider [.«开源软件定义条件»]
      { required := [.«机器人流程自动化», .«衍生生成或发布需授权第三方»] }] (sources := [67333])

-- 分发 · 机器人流程自动化且以免费再发布为使用修改发布条件时，双方对应的效果为开源软件定义条件
def paragraph_67431 : Clause :=
  clause 67431 "72.1.4(3)" "fc0a456558492b55" [
    express .parties .effect .provider [.«开源软件定义条件»]
      { required := [.«机器人流程自动化», .«以免费再发布为使用修改发布条件»] }] (sources := [67333])

-- 三方 · 机器人流程自动化时，双方对应的效果为第三方技术系须另行取得第三方授权的软硬件
def paragraph_67454 : Clause :=
  clause 67454 "72.1.5" "7b7b3c8fe532ee13" [
    express .parties .effect .provider [.«第三方技术系须另行取得第三方授权的软硬件»] { required := [.«机器人流程自动化»] }]

-- 权利 · 知识产权含作者人格财产及邻接、标识秘密、工业产权域名软件等及相关申请续展
def paragraph_67506 : Clause :=
  clause 67506 "72.1.6" "e196894ec5d4bf14" [] (reason := "知识产权含作者人格财产及邻接、标识秘密、工业产权域名软件等及相关申请续展")

-- 秘密 · 商业秘密包括非公开技术商业与计划模型等，无须与本协议有关
def paragraph_67714 : Clause :=
  clause 67714 "72.1.7" "f4bef732f31e4301" [] (reason := "商业秘密包括非公开技术商业与计划模型等，无须与本协议有关")

-- 功能 · 机器人流程自动化且许可期内且约定内部目的时，用户可使用软件可用功能
def paragraph_67885 : Clause :=
  clause 67885 "72.2" "658747314c74871e" [
    express .user .permission .provider [.«使用软件可用功能»]
      { required := [.«机器人流程自动化», .«许可期内», .«约定内部目的»] }] (sources := [67222, 67277])

-- 有效 · 机器人流程自动化且协议已生效时，平台应提供约定软件
def paragraph_67913 : Clause :=
  clause 67913 "72.3" "0cc13ee57e17062d" [
    express .provider .duty .user [.«提供约定软件»] { required := [.«机器人流程自动化», .«协议已生效»] },
    express .parties .effect .provider [.«许可有效至通知撤回»] { required := [.«机器人流程自动化»] }]

-- 位置 · 机器人流程自动化时，用户应仅在自身办公场所且自控服务器上使用存储
def paragraph_67978 : Clause :=
  clause 67978 "72.4.1" "18996e09a61ac435" [
    express .user .duty .provider [.«仅在自身办公场所且自控服务器上使用存储»] { required := [.«机器人流程自动化»] }]

-- 限制 · 以下两项限于协议期限内并保留另约
def paragraph_68017 : Clause :=
  clause 68017 "72.4.2" "6560262558e8b733" [] (reason := "以下两项限于协议期限内并保留另约")

-- 转移 · 机器人流程自动化且协议期内，排除本协议另约时，用户不得转让授权转租分再许可软件及修改衍生或令第三方接触
def paragraph_68046 : Clause :=
  clause 68046 "72.4.2(1)" "da2464bfeedc8308" [
    express .user .ban .provider [.«转让授权转租分再许可软件及修改衍生或令第三方接触»]
      { required := [.«机器人流程自动化», .«协议期内»],
        excluded := [.«本协议另约»] }] (sources := [68017])

-- 还原 · 机器人流程自动化且协议期内，排除本协议另约时，用户不得反编译反汇编工程拆卸或其他试图获得源码
def paragraph_68096 : Clause :=
  clause 68096 "72.4.2(2)" "5066f4c173c12208" [
    express .user .ban .provider [.«反编译反汇编工程拆卸或其他试图获得源码»]
      { required := [.«机器人流程自动化», .«协议期内»],
        excluded := [.«本协议另约»] }] (sources := [68017])

-- 开源 · 机器人流程自动化时，平台可能软件内含开源软件
def paragraph_68142 : Clause :=
  clause 68142 "72.4.3" "a4570e821d42a0d7" [
    express .provider .possibility .user [.«软件内含开源软件»] { required := [.«机器人流程自动化»] },
    express .user .duty .provider [.«遵守下列开源要求»] { required := [.«机器人流程自动化», .«使用其中开源软件»] }]

-- 优先 · 机器人流程自动化且使用其中开源软件时，用户应遵守相应开源协议
def paragraph_68188 : Clause :=
  clause 68188 "72.4.3(1)" "673cb134a083c2a4" [
    express .user .duty .provider [.«遵守相应开源协议»] { required := [.«机器人流程自动化», .«使用其中开源软件»] },
    express .parties .priority .provider [.«开源协议优先»]
      { required := [.«机器人流程自动化», .«使用其中开源软件»] }
      (takesPriority := ["相应开源协议"])] (sources := [68142])
    (needs := ["相应开源协议"])

-- 声明 · 机器人流程自动化且使用其中开源软件时，用户应保留原许可及版权专利商标等标识
def paragraph_68219 : Clause :=
  clause 68219 "72.4.3(2)" "86d185477bbf91cc" [
    express .user .duty .provider [.«保留原许可及版权专利商标等标识»]
      { required := [.«机器人流程自动化», .«使用其中开源软件»] }] (sources := [68142])

-- 保护 · 机器人流程自动化时，用户不得使非开源部分面临强制开源风险
def paragraph_68251 : Clause :=
  clause 68251 "72.4.3(3)" "31c590d875856a0b" [
    express .user .ban .provider [.«使非开源部分面临强制开源风险»]
      { required := [.«机器人流程自动化»] }] (sources := [68142])

-- 独立 · 机器人流程自动化时，用户对应的效果为未获第三方部分或技术许可
def paragraph_68290 : Clause :=
  clause 68290 "72.4.4" "f2e3159b875b5519" [
    express .user .effect .provider [.«未获第三方部分或技术许可»] { required := [.«机器人流程自动化»] },
    express .user .duty .provider [.«自行取得必要授权»] { required := [.«机器人流程自动化», .«使用需第三方技术»] },
    express .user .duty .provider [.«遵守第三方所有相关条款»]
      { required := [.«机器人流程自动化», .«需第三方技术»],
        excluded := [.«取得必要授权»] }]
    (needs := ["第三方技术许可"])

-- 更新 · 机器人流程自动化且协议期内时，平台可能发布更新
def paragraph_68451 : Clause :=
  clause 68451 "72.4.5" "b4d7728e620172bf" [
    express .provider .possibility .user [.«发布更新»] { required := [.«机器人流程自动化», .«协议期内»] },
    express .provider .power .user [.«视情况通知提供更新»] { required := [.«机器人流程自动化», .«协议期内»] },
    express .provider .noDuty .user [.«提供更新维护支持»] { required := [.«机器人流程自动化»] }]

-- 所有 · 机器人流程自动化时，平台对应的效果为甲方软件及权利归甲方
def paragraph_68523 : Clause :=
  clause 68523 "72.5" "449d2588faed3976" [
    express .provider .effect .user [.«甲方软件及权利归甲方»] { required := [.«机器人流程自动化»] },
    express .user .ban .provider [.«删除版权等声明通知»] { required := [.«机器人流程自动化»] }]

-- 用户 · 含标准、尊享、集团、钉钉融合、国产化金融级、混合、微服务等
def paragraph_68607 : Clause :=
  clause 68607 "@68607" "af5ce276ec2085f9" [
    express .user .effect .provider [.«已理解接受条款»] { required := [.«企业邮箱», .«订购或使用»] },
    express .user .duty .provider [.«向最终用户提供条款并确保其理解接受后使用»] { required := [.«企业邮箱»] }]

-- 归属 · 企业邮箱时，双方对应的效果为合法使用权默认归初购云账号所有人
def paragraph_68773 : Clause :=
  clause 68773 "73.1" "4823b19377deee05" [
    express .parties .effect .provider [.«合法使用权默认归初购云账号所有人»] { required := [.«企业邮箱»] },
    express .provider .power .user [.«自行判断采取适当措施»] { required := [.«企业邮箱», .«使用权争议»] },
    express .provider .noDuty .user [.«自行判断采取适当措施»] { required := [.«企业邮箱», .«使用权争议»] }]

-- 域名 · 企业邮箱时，用户应绑定自持且平台同意的域名
def paragraph_68868 : Clause :=
  clause 68868 "73.2" "5e5deffca18dc945" [
    express .user .duty .provider [.«绑定自持且平台同意的域名»] { required := [.«企业邮箱»] }]

-- 权属 · 企业邮箱时，用户应保证合法使用并能持有管理域名
def paragraph_68920 : Clause :=
  clause 68920 "73.2.1" "7490fff5887286e8" [
    express .user .duty .provider [.«保证合法使用并能持有管理域名»] { required := [.«企业邮箱»] },
    express .provider .disclaimer .user [.«域名无法正常使用影响服务责任»]
      { required := [.«企业邮箱»],
        alternatives := [.«政策法规致域名不可用», .«第三方致域名不可用», .«技术原因致域名不可用»] }] (sources := [68868])

-- 解析 · 企业邮箱时，用户应正确配置域名解析记录
def paragraph_69033 : Clause :=
  clause 69033 "73.2.2" "04a6682013217823" [
    express .user .duty .provider [.«正确配置域名解析记录»] { required := [.«企业邮箱»] },
    express .provider .disclaimer .user [.«邮箱无法正常使用责任»]
      { required := [.«企业邮箱»],
        alternatives := [.«未正确配置所致», .«后续错误修改所致», .«过期失效未及时换绑所致»] }] (sources := [68868])

-- 纠正 · 企业邮箱且绑定存在不正当行为时，平台有权合理纠正包括解除错误绑定
def paragraph_69143 : Clause :=
  clause 69143 "73.2.3" "7353a76f5affa474" [
    express .provider .power .user [.«合理纠正包括解除错误绑定»]
      { required := [.«企业邮箱», .«绑定存在不正当行为»] }] (sources := [68868])

-- 安全 · 企业邮箱时，平台应行业通用管理技术措施保障安全可用
def paragraph_69226 : Clause :=
  clause 69226 "73.3" "187c25c88d8de115" [
    express .provider .duty .user [.«行业通用管理技术措施保障安全可用»] { required := [.«企业邮箱»] },
    express .provider .noDuty .user [.«保证绝对安全»] { required := [.«企业邮箱»] },
    express .user .duty .provider [.«保持密码复杂定期演练备份», .«启用增强安全关注通知并及时采取措施»] { required := [.«企业邮箱»] }]

-- 密码 · 企业邮箱时，用户应保障管理使用口令完整保密
def paragraph_69436 : Clause :=
  clause 69436 "73.4" "cc11fc5cd0489fa6" [
    express .user .duty .provider [.«保障管理使用口令完整保密»] { required := [.«企业邮箱»] },
    express .user .liability .provider [.«遗失或泄露损失后果»] { required := [.«企业邮箱», .«维护或保密不当致遗失泄露»] }]

-- 欠续 · 企业邮箱时，用户应到期前及时付费
def paragraph_69518 : Clause :=
  clause 69518 "73.5" "47ee5fbaa27a1d20" [
    express .user .duty .provider [.«到期前及时付费»] { required := [.«企业邮箱»] },
    express .provider .effect .user [.«到期终止并关闭账号»]
      { required := [.«企业邮箱», .«服务到期»],
        excluded := [.«及时续费»] },
    express .provider .power .user [.«删除账号全部数据»] { required := [.«企业邮箱», .«关闭日起十日内未续»] },
    express .parties .effect .provider [.«删除不可恢复»] { required := [.«企业邮箱», .«邮箱数据已删»] },
    express .user .liability .provider [.«邮箱数据删除后果»] { required := [.«企业邮箱», .«邮箱数据已删»] }]

-- 邮件 · 企业邮箱时，用户不得大量散发不受欢迎未经请求或有害邮件广告
def paragraph_69657 : Clause :=
  clause 69657 "73.6" "b5338ebd994a88f6" [
    express .user .ban .provider [.«大量散发不受欢迎未经请求或有害邮件广告»] { required := [.«企业邮箱»] },
    express .provider .power .user [.«限制部分或全部功能»] { required := [.«企业邮箱», .«发现违反垃圾邮件禁令»] },
    express .user .liability .provider [.«限用损失»] { required := [.«企业邮箱», .«因垃圾邮件限用»] }]

-- 补偿 · 企业邮箱且平台原因不能正常服务时，平台应依企业邮箱SLA赔偿
def paragraph_69772 : Clause :=
  clause 69772 "73.7" "30a44bf85547254a" [
    express .provider .duty .user [.«依企业邮箱SLA赔偿»]
      { required := [.«企业邮箱», .«平台原因不能正常服务»] }]
    (needs := ["企业邮箱服务等级协议"])

-- 协议 · 移动研发EMAS且订购或使用时，用户应知悉理解接受服务协议及隐私政策
def paragraph_69841 : Clause :=
  clause 69841 "74.1" "9d7f0df1770e1be5" [
    express .user .duty .provider [.«知悉理解接受服务协议及隐私政策»]
      { required := [.«移动研发EMAS», .«订购或使用»] }]
    (needs := ["移动研发平台EMAS服务协议", "EMAS隐私权政策"])

-- 规则 · 宜搭时，双方对应的效果为钉钉为低代码服务原厂方
def paragraph_69936 : Clause :=
  clause 69936 "75.1" "5a591e4435137c7e" [
    express .parties .effect .provider [.«钉钉为低代码服务原厂方»] { required := [.«宜搭»] },
    express .user .duty .provider [.«遵守平台协议规则及宜搭使用规则»]
      { required := [.«宜搭»] }]
    (needs := ["宜搭服务使用规则"])

-- 阅读 · 信息查询服务时，用户应购买前阅读理解确认
def paragraph_70038 : Clause :=
  clause 70038 "@70038" "022fa6f648f51f00" [
    express .user .duty .provider [.«购买前阅读理解确认»] { required := [.«信息查询服务»] }]

-- 订单 · 信息查询服务时，平台应按生效订单供给
def paragraph_70112 : Clause :=
  clause 70112 "76.1" "4d5de1bd4c1b7168" [
    express .provider .duty .user [.«按生效订单供给»] { required := [.«信息查询服务»] },
    express .parties .effect .provider [.«内容费用结算以生效订单文档等为准»]
      { required := [.«信息查询服务»] }]
    (needs := ["生效订单及产品文档"])

-- 防护 · 信息查询服务，排除平台许可时，用户不得与含关联方第三方共享调用标识或分享给未授权开发者应用
def paragraph_70184 : Clause :=
  clause 70184 "76.2" "21b016c142f5ca59" [
    express .user .ban .provider [.«与含关联方第三方共享调用标识或分享给未授权开发者应用»]
      { required := [.«信息查询服务»],
        excluded := [.«平台许可»] },
    express .user .duty .provider [.«防非法使用保管接口密码确保终端网络安全»] { required := [.«信息查询服务»] },
    express .user .effect .provider [.«经接口账号密码行为视为本人»] { required := [.«信息查询服务»] },
    express .user .liability .provider [.«凭据丢失被盗及网络不安全后果»] { required := [.«信息查询服务»] }]

-- 合规 · 信息查询服务时，用户应使用及成果利用合法合规不侵权并有数据处置权含事先同意
def paragraph_70379 : Clause :=
  clause 70379 "76.3" "edfc07a2f422b51c" [
    express .user .duty .provider [.«使用及成果利用合法合规不侵权并有数据处置权含事先同意»] { required := [.«信息查询服务»] },
    express .user .duty .provider [.«立即停用并及时反馈»]
      { required := [.«信息查询服务», .«所获信息涉嫌违规»] }]
    (needs := ["服务使用规则", "安全管控规则"])

-- 许可 · 信息查询服务，提供信息查询服务或改进信息查询服务时，平台可永久不可撤销免费非专有地使用存储复制改编修改衍生所传信息
def paragraph_70619 : Clause :=
  clause 70619 "76.4" "d5e226e0f17aa449" [
    express .provider .permission .user [.«永久不可撤销免费非专有地使用存储复制改编修改衍生所传信息»]
      { required := [.«信息查询服务»],
        alternatives := [.«提供信息查询服务», .«改进信息查询服务»] },
    express .provider .ban .user [.«超出提供改进目的使用所传信息»] { required := [.«信息查询服务»] },
    express .provider .possibility .user [.«集成第三方或嵌入入口并委托处理»]
      { required := [.«信息查询服务», .«为更好提供服务»] },
    express .provider .duty .user [.«签必要协议保障合规»] { required := [.«信息查询服务», .«委托第三方处理»] }]

-- 开发 · 信息查询服务且集成用于开发时，用户应具备开发和应用供给资质
def paragraph_70858 : Clause :=
  clause 70858 "76.5" "e2e8329eb8007b56" [
    express .user .duty .provider [.«具备开发和应用供给资质»] { required := [.«信息查询服务», .«集成用于开发»] },
    express .user .liability .provider [.«自身行为及客户间权责»] { required := [.«信息查询服务»] },
    express .user .permission .provider [.«独立开发运营集成产品»] { required := [.«信息查询服务», .«集成用于开发»] },
    express .user .liability .provider [.«集成产品独立对外责任»] { required := [.«信息查询服务», .«集成用于开发»] }]

-- 限制 · 信息查询服务时，用户不得恶意滥用含自动程序等访问检索复制抓取索引、超授权使用接口
def paragraph_70995 : Clause :=
  clause 70995 "76.6" "44fe9716cc4626bb" [
    express .user .ban .provider [.«恶意滥用含自动程序等访问检索复制抓取索引», .«超授权使用接口»] { required := [.«信息查询服务»] }]

-- 参考 · 信息查询服务时，双方对应的效果为现状提供仅供参考
def paragraph_71090 : Clause :=
  clause 71090 "76.7" "8a31e06af2b32ab9" [
    express .parties .effect .provider [.«现状提供仅供参考»] { required := [.«信息查询服务»] },
    express .provider .noDuty .user [.«保证信息可用与结果»] { required := [.«信息查询服务»] }]

-- 风险 · 信息查询服务时，平台尽力尽最大努力供给并确保连贯安全
def paragraph_71191 : Clause :=
  clause 71191 "76.8" "dcbb1a4aec1385a4" [
    express .provider .effort .user [.«尽最大努力供给并确保连贯安全»] { required := [.«信息查询服务»] },
    express .provider .noDuty .user [.«保证无瑕及随时预见防范法律技术风险»] { required := [.«信息查询服务»] }]

-- 开通 · 云安全中心时，用户对应的效果为正常开通须已开云服务器及负载均衡
def paragraph_71363 : Clause :=
  clause 71363 "77.1" "4ce449068d74455e" [
    express .user .effect .provider [.«正常开通须已开云服务器及负载均衡»] { required := [.«云安全中心»] }]

-- 插件 · 云安全中心且为提供安全功能时，平台可经插件收集文件进程登录日志等安全特征上传分析
def paragraph_71428 : Clause :=
  clause 71428 "77.2" "906af5fd58eeb9db" [
    express .provider .permission .user [.«经插件收集文件进程登录日志等安全特征上传分析»]
      { required := [.«云安全中心», .«为提供安全功能»] },
    express .user .power .provider [.«控制台开关部分或全部功能»] { required := [.«云安全中心»] },
    express .provider .effect .user [.«停止对应安全服务»]
      { required := [.«云安全中心», .«关闭相关功能»] }]
    (needs := ["云安全中心检测范围说明"])

-- 范围 · 云安全中心且已开通时，平台可收集分析开通账号全部云服务器和负载均衡访问数据
def paragraph_71647 : Clause :=
  clause 71647 "77.3" "de098ce0c2497634" [
    express .provider .permission .user [.«收集分析开通账号全部云服务器和负载均衡访问数据»]
      { required := [.«云安全中心», .«已开通»] }]

-- 体检 · 云安全中心且已开通时，平台对应的效果为自动开启体检并提示风险
def paragraph_71767 : Clause :=
  clause 71767 "77.4" "0b6d1aa90fea31d6" [
    express .provider .effect .user [.«自动开启体检并提示风险»] { required := [.«云安全中心», .«已开通»] },
    express .provider .duty .user [.«仅取脱敏网址不含会话及提交内容仅作安全检测»] { required := [.«云安全中心», .«进行安全体检»] }]

-- 提示 · 云安全中心时，平台应推送计算匹配的威胁情报作为预警
def paragraph_71965 : Clause :=
  clause 71965 "77.5" "9ab2b7a8781a0375" [
    express .provider .duty .user [.«推送计算匹配的威胁情报作为预警»] { required := [.«云安全中心»] }]

-- 兼容 · 云安全中心时，平台无须保证插件与全部系统兼容
def paragraph_72080 : Clause :=
  clause 72080 "77.6" "80d2bc07cb0a40a8" [
    express .provider .noDuty .user [.«保证插件与全部系统兼容»] { required := [.«云安全中心»] },
    express .provider .possibility .user [.«资源占用显著升高或宕机»] { required := [.«云安全中心», .«不兼容»] },
    express .provider .disclaimer .user [.«兼容性所致问题»] { required := [.«云安全中心»] }]

-- 限制 · 云安全中心时，用户不得复制翻译修改反编译反汇编工程拆卸或改拆代码功能
def paragraph_72196 : Clause :=
  clause 72196 "77.7" "23ec03d9c1656403" [
    express .user .ban .provider [.«复制翻译修改反编译反汇编工程拆卸或改拆代码功能»] { required := [.«云安全中心»] }]

-- 三方 · 智作工坊且拟使用三方模型或技术服务时，组织应正式使用前阅读评估并同意第三方协议
def paragraph_72308 : Clause :=
  clause 72308 "78.1" "a1532a5d9a426f47" [
    express .organization .duty .provider [.«正式使用前阅读评估并同意第三方协议»]
      { required := [.«智作工坊», .«拟使用三方模型或技术服务»] },
    express .provider .disclaimer .organization [.«三方服务使用争议责任»] { required := [.«智作工坊»] },
    express .organization .duty .provider [.«赔偿平台»]
      { required := [.«智作工坊», .«违反第三方协议致平台或关联方涉诉担责»] }]
    (needs := ["第三方服务协议及开源许可"])

-- 审查 · 智作工坊且平台内第三方模型服务时，平台对应的效果为声明非深度合成生成式服务或技术支持者
def paragraph_72561 : Clause :=
  clause 72561 "78.2" "cbb33e3cf7c89642" [
    express .provider .effect .user [.«声明非深度合成生成式服务或技术支持者»]
      { required := [.«智作工坊», .«平台内第三方模型服务»] },
    express .provider .duty .organization [.«对托管内容作安全合规基础形式审查»]
      { required := [.«智作工坊», .«托管第三方模型代码技术»] },
    express .provider .noDuty .organization [.«承诺第三方服务及输出时效可用安全合规»] { required := [.«智作工坊»] },
    express .organization .liability .provider [.«三方服务判断及风险»] { required := [.«智作工坊», .«使用第三方模型»] }]

-- 备案 · 智作工坊时，组织应核查展示模型备案
def paragraph_72824 : Clause :=
  clause 72824 "78.3" "b435e1294428378b" [
    express .organization .duty .provider [.«核查展示模型备案»] { required := [.«智作工坊»] },
    express .organization .effect .provider [.«仅可调用作内部研究及测试»]
      { required := [.«智作工坊», .«使用第三方模型»],
        excluded := [.«第三方模型备案完成»] },
    express .organization .duty .provider [.«依法另行履行监管备案»]
      { required := [.«智作工坊», .«第三方模型备案完成», .«开发应用向公众提供服务», .«涉及用户备案»] }]

-- 下架 · 智作工坊，监管要求或商业考虑时，平台有权无需事前通知中止关停下架三方服务
def paragraph_72951 : Clause :=
  clause 72951 "78.4" "7443d4734f6d1c15" [
    express .provider .power .organization [.«无需事前通知中止关停下架三方服务»]
      { required := [.«智作工坊»],
        alternatives := [.«监管要求», .«商业考虑»] },
    express .provider .duty .organization [.«合理时间事后通知»] { required := [.«智作工坊», .«已中止关停下架三方服务»] }]

-- 通义 · 智作工坊且使用工坊内通义大模型时，双方对应的效果为由通义云启提供
def paragraph_73034 : Clause :=
  clause 73034 "78.5" "5800566576783117" [
    express .parties .effect .provider [.«由通义云启提供»] { required := [.«智作工坊», .«使用工坊内通义大模型»] },
    express .organization .duty .provider [.«同时遵守百炼协议»]
      { required := [.«智作工坊», .«使用工坊内通义大模型»] }]
    (needs := ["阿里云百炼服务协议"])

-- 工具 · 无影AgentBay时，平台对应的效果为仅供执行工具环境不提供创建生成模型服务
def paragraph_73120 : Clause :=
  clause 73120 "79.1" "b41bea932169d0b5" [
    express .provider .effect .user [.«仅供执行工具环境不提供创建生成模型服务»] { required := [.«无影AgentBay»] },
    express .user .duty .provider [.«自行合规并独立负责»] { required := [.«无影AgentBay», .«对外提供自建模型服务»] }]

-- 指令 · 无影AgentBay时，双方对应的效果为所处理数据属用户业务数据适用相应条款
def paragraph_73386 : Clause :=
  clause 73386 "79.2" "9c48865b5ac16550" [
    express .parties .effect .provider [.«所处理数据属用户业务数据适用相应条款»] { required := [.«无影AgentBay»] },
    express .provider .permission .user [.«按指令调用云资源处理业务数据»]
      { required := [.«无影AgentBay», .«使用服务含开通或接口集成»] },
    express .user .duty .provider [.«确保自行及委托处理合法事先有授权不侵权»] { required := [.«无影AgentBay»] }]

-- 标识 · 无影AgentBay时，用户应遵守通用第三点二点一及法规政策公序良俗
def paragraph_73677 : Clause :=
  clause 73677 "79.3" "f9d7154dae65d202" [
    express .user .duty .provider [.«遵守通用第三点二点一及法规政策公序良俗»] { required := [.«无影AgentBay»] },
    express .user .ban .provider [.«输入生成传播违法不良内容或编传虚假信息»] { required := [.«无影AgentBay»] },
    express .user .duty .provider [.«依法显著标识»]
      { required := [.«无影AgentBay», .«发布传播生成的非真实信息»] }] (sources := [1244])

-- 处置 · 无影AgentBay时，用户承担的责任为发布上传链接取得提供展示操作等内容
def paragraph_73834 : Clause :=
  clause 73834 "79.4" "0be3a892c2431417" [
    express .user .liability .provider [.«发布上传链接取得提供展示操作等内容»] { required := [.«无影AgentBay»] },
    express .provider .disclaimer .user [.«相关内容公开显示使用责任»] { required := [.«无影AgentBay», .«法律允许»] },
    express .provider .power .user [.«拒供并在可控范围删除»]
      { required := [.«无影AgentBay»],
        alternatives := [.«监管认为内容指令违规», .«平台认为内容指令违规»] }]

-- 开源 · 无影AgentBay时，用户应遵守内置组件许可使用规范
def paragraph_74014 : Clause :=
  clause 74014 "79.5" "63e2308850db46dd" [
    express .user .duty .provider [.«遵守内置组件许可使用规范»] { required := [.«无影AgentBay»] },
    express .user .liability .provider [.«超许可限制使用全部后果»] { required := [.«无影AgentBay», .«超出第三方许可»] },
    express .user .duty .provider [.«赔偿平台直接间接全部损失»]
      { required := [.«无影AgentBay», .«超许可使用致平台损失»] }]
    (needs := ["无影AgentBay第三方开源软件清单"])

-- 下架 · 无影AgentBay，监管要求或商业考虑时，平台有权无需事前通知中止关停下架三方服务
def paragraph_74198 : Clause :=
  clause 74198 "79.6" "8ecee9a8d21672bc" [
    express .provider .power .user [.«无需事前通知中止关停下架三方服务»]
      { required := [.«无影AgentBay»],
        alternatives := [.«监管要求», .«商业考虑»] },
    express .provider .duty .user [.«合理时间事后通知»] { required := [.«无影AgentBay», .«已中止关停下架三方服务»] }]

-- 工具 · 无影AgentBay时，用户可创建自定义插件或工具
def paragraph_74281 : Clause :=
  clause 74281 "79.7" "eff528f6dee29909" [
    express .user .permission .provider [.«创建自定义插件或工具»] { required := [.«无影AgentBay»] },
    express .user .liability .provider [.«自定义插件工具可用安全合规»]
      { required := [.«无影AgentBay», .«自定义插件或工具»] },
    express .user .duty .provider [.«赔偿平台或关联方»] { required := [.«无影AgentBay», .«因自定义插件工具造成损失»] }]

-- 境外 · 境内产生收集原则境内存。必要例外是否覆盖采取法定措施的合同前提分读，均不判断法定义务是否免除
def paragraph_74370 : Clause :=
  clause 74370 "79.8" "af6465661499caaa" [
    express .provider .effect .user [.«原则境内存储»] { required := [.«无影AgentBay», .«境内业务产生或收集»] },
    express .provider .duty .user [.«传输前采取法定措施»]
      { required := [.«无影AgentBay», .«拟向境外传个人或业务数据»],
        excluded := [.«提供本服务所必需»] } (reading := .necessaryTransfer),
    express .provider .duty .user [.«传输前采取法定措施»]
      { required := [.«无影AgentBay», .«拟向境外传个人或业务数据»] } (reading := .allSafeguards),
    express .provider .effect .user [.«依同意或配置选择传输»]
      { required := [.«无影AgentBay», .«拟向境外传个人或业务数据», .«已采取法定措施»],
        excluded := [.«提供本服务所必需»],
        alternatives := [.«获得用户同意», .«依用户配置»] }]

-- 风险 · 无影AgentBay时，平台应依行业实践服务
def paragraph_74497 : Clause :=
  clause 74497 "79.9" "d4865c9aa67f797c" [
    express .provider .duty .user [.«依行业实践服务»] { required := [.«无影AgentBay»] },
    express .provider .noDuty .user [.«完全保证安全可靠可用稳定及识别操作准确完整»] { required := [.«无影AgentBay»] },
    express .provider .effect .user [.«不视为违约»] { required := [.«无影AgentBay», .«所列技术局限出现»] },
    express .user .duty .provider [.«合作解决问题»] { required := [.«无影AgentBay», .«所列技术局限出现»] }]

-- 接口 · OpenAPIExplorer时，用户应谨慎选择调用
def paragraph_74689 : Clause :=
  clause 74689 "80.1" "0e3bc5044fc45721" [
    express .user .duty .provider [.«谨慎选择调用»] { required := [.«OpenAPIExplorer»] },
    express .user .duty .provider [.«遵守本协议及对应云服务协议»]
      { required := [.«OpenAPIExplorer», .«经接口创建调用使用服务»] }]
    (needs := ["对应云服务协议"])

-- MCP · 下列仅及OpenAPI的MCP服务
def paragraph_74829 : Clause :=
  clause 74829 "80.2" "065a0eb65d52f408" [] (reason := "下列仅及OpenAPI的MCP服务")

-- 模型 · OpenAPIExplorer且使用MCP服务时，平台对应的效果为未创建提供生成模型服务
def paragraph_74892 : Clause :=
  clause 74892 "80.2.1" "a4dcc46db210e32a" [
    express .provider .effect .user [.«未创建提供生成模型服务»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务»] },
    express .user .duty .provider [.«自行合规并独立负责»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«对外提供自建模型服务»] }] (sources := [74829])

-- 后果 · OpenAPIExplorer且使用MCP服务且创建MCP调用OpenAPI时，平台对应的效果为依所选接口在用户账号内创建变更删除或读访
def paragraph_75117 : Clause :=
  clause 75117 "80.2.2" "211d720fb2da2738" [
    express .provider .effect .user [.«依所选接口在用户账号内创建变更删除或读访»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«创建MCP调用OpenAPI»] },
    express .user .duty .provider [.«理解后果并谨慎选接口»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«创建MCP调用OpenAPI»] },
    express .provider .disclaimer .user [.«自建MCP调用行为责任»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«创建MCP调用OpenAPI»] }] (sources := [74829])

-- 标识 · OpenAPIExplorer且使用MCP服务时，用户应遵守通用第三点二点一及法规政策公序良俗
def paragraph_75276 : Clause :=
  clause 75276 "80.2.3" "b2149c3e2f5a10a2" [
    express .user .duty .provider [.«遵守通用第三点二点一及法规政策公序良俗»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务»] },
    express .user .ban .provider [.«输入生成传播违法不良内容或编传虚假信息»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务»] },
    express .user .duty .provider [.«依法显著标识»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«发布传播生成的非真实信息»] }] (sources := [1244, 74829])

-- 处置 · OpenAPIExplorer且使用MCP服务时，用户承担的责任为发布上传链接取得提供展示操作等内容
def paragraph_75441 : Clause :=
  clause 75441 "80.2.4" "24c2fae840a5f951" [
    express .user .liability .provider [.«发布上传链接取得提供展示操作等内容»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务»] },
    express .provider .disclaimer .user [.«相关内容公开显示使用责任»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«法律允许»] },
    express .provider .power .user [.«拒供Explorer和MCP并在可控范围删除»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务»],
        alternatives := [.«监管认为内容指令违规», .«平台认为内容指令违规»] }] (sources := [74829])

-- 风险 · OpenAPIExplorer且使用MCP服务时，平台应依行业实践服务
def paragraph_75646 : Clause :=
  clause 75646 "80.2.5" "44dce8772510bebf" [
    express .provider .duty .user [.«依行业实践服务»] { required := [.«OpenAPIExplorer», .«使用MCP服务»] },
    express .provider .noDuty .user [.«完全保证安全可靠可用稳定及识别操作准确完整»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务»] },
    express .provider .effect .user [.«不视为违约»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«所列技术局限出现»] },
    express .user .duty .provider [.«合作解决问题»]
      { required := [.«OpenAPIExplorer», .«使用MCP服务», .«所列技术局限出现»] }] (sources := [74829])

-- 系统 · 基于Anolis OS，用户及最终用户各自阅读遵守
def paragraph_75844 : Clause :=
  clause 75844 "81.1" "cad761b8ba78cc05" [
    express .user .duty .provider [.«阅读并遵守终端许可»] { required := [.«AlibabaCloudLinux», .«使用操作系统»] },
    express .otherUser .duty .provider [.«阅读并遵守终端许可»]
      { required := [.«AlibabaCloudLinux», .«最终用户使用操作系统»] },
    express .user .effect .provider [.«视为接受且许可立即生效»]
      { required := [.«AlibabaCloudLinux»],
        alternatives := [.«首次安装», .«首次部署»] }]
    (needs := ["AlibabaCloudLinux最终用户使用许可协议"])

-- 现状 · AlibabaCloudLinux，排除双方另约时，平台对应的效果为按现状提供
def paragraph_76042 : Clause :=
  clause 76042 "81.2.1" "17a9e9f0f864aa39" [
    express .provider .effect .user [.«按现状提供»]
      { required := [.«AlibabaCloudLinux»],
        excluded := [.«双方另约»] },
    express .provider .noDuty .user [.«提供明示默示法定等担保»]
      { required := [.«AlibabaCloudLinux»],
        excluded := [.«双方另约»] }]

-- 瑕疵 · AlibabaCloudLinux时，平台无须保证不中断无错误或纠正全部瑕疵
def paragraph_76097 : Clause :=
  clause 76097 "81.2.2" "3535bb01e5d01da0" [
    express .provider .noDuty .user [.«保证不中断无错误或纠正全部瑕疵»] { required := [.«AlibabaCloudLinux»] }]

-- 限制 · 下列损失的免责限法律允许的最大范围
def paragraph_76150 : Clause :=
  clause 76150 "81.2.3" "ef29c0f69b349a76" [] (reason := "下列损失的免责限法律允许的最大范围")

-- 类型 · AlibabaCloudLinux且法律允许时，平台声明免于承担特殊偶发惩罚或间接损害
def paragraph_76177 : Clause :=
  clause 76177 "81.2.3.(I)" "f5bd568d26e2c0a5" [
    express .provider .disclaimer .user [.«特殊偶发惩罚或间接损害»]
      { required := [.«AlibabaCloudLinux», .«法律允许»] }] (sources := [76150])

-- 经济 · AlibabaCloudLinux且法律允许时，平台声明免于承担利润使用数据或商誉损失
def paragraph_76203 : Clause :=
  clause 76203 "81.2.3.(A)" "142bc8311ed46456" [
    express .provider .disclaimer .user [.«利润使用数据或商誉损失»]
      { required := [.«AlibabaCloudLinux», .«法律允许»] }] (sources := [76150])

-- 替代 · AlibabaCloudLinux且法律允许时，平台声明免于承担替代产品采购成本不论诉因
def paragraph_76231 : Clause :=
  clause 76231 "81.2.3.(B)" "d9915b33db616cb4" [
    express .provider .disclaimer .user [.«替代产品采购成本不论诉因»]
      { required := [.«AlibabaCloudLinux», .«法律允许»] },
    express .user .liability .provider [.«软件使用结果»] { required := [.«AlibabaCloudLinux»] },
    express .provider .disclaimer .user [.«使用结果责任即使已获风险通知»]
      { required := [.«AlibabaCloudLinux»] }] (sources := [76150])

-- 中断 · 以下中断受阻免责以法律允许为限
def paragraph_76376 : Clause :=
  clause 76376 "81.3.1" "60ebc6a59bc48cf3" [] (reason := "以下中断受阻免责以法律允许为限")

-- 数据 · AlibabaCloudLinux且法律允许且使用更新丢失损坏数据所致时，平台声明免于承担服务中断受阻
def paragraph_76418 : Clause :=
  clause 76418 "81.3.1.(a)" "7dca97ce9cd5261c" [
    express .provider .disclaimer .user [.«服务中断受阻»]
      { required := [.«AlibabaCloudLinux», .«法律允许», .«使用更新丢失损坏数据所致»] }] (sources := [76376])

-- 故障 · AlibabaCloudLinux且法律允许，用户所致或第三方产品故障所致或网络或服务器故障等所致时，平台声明免于承担服务中断受阻
def paragraph_76444 : Clause :=
  clause 76444 "81.3.1.(b)" "0627253bce3c0ae8" [
    express .provider .disclaimer .user [.«服务中断受阻»]
      { required := [.«AlibabaCloudLinux», .«法律允许»],
        alternatives := [.«用户所致», .«第三方产品故障所致», .«网络或服务器故障等所致»] }] (sources := [76376])

-- 破坏 · AlibabaCloudLinux且法律允许且恶意程序或攻击破坏所致时，平台声明免于承担服务中断受阻
def paragraph_76485 : Clause :=
  clause 76485 "81.3.1.(c)" "60d363d7e0a4ecf4" [
    express .provider .disclaimer .user [.«服务中断受阻»]
      { required := [.«AlibabaCloudLinux», .«法律允许», .«恶意程序或攻击破坏所致»] }] (sources := [76376])

-- 使用 · AlibabaCloudLinux且法律允许且未许可方式使用所致时，平台声明免于承担服务中断受阻
def paragraph_76516 : Clause :=
  clause 76516 "81.3.1.(d)" "52a13bbfe6a88038" [
    express .provider .disclaimer .user [.«服务中断受阻»]
      { required := [.«AlibabaCloudLinux», .«法律允许», .«未许可方式使用所致»] }] (sources := [76376])

-- 其他 · AlibabaCloudLinux且法律允许且其他无法合理预见控制事由所致时，平台声明免于承担服务中断受阻
def paragraph_76538 : Clause :=
  clause 76538 "81.3.1.(e)" "25f488cb36ab1579" [
    express .provider .disclaimer .user [.«服务中断受阻»]
      { required := [.«AlibabaCloudLinux», .«法律允许», .«其他无法合理预见控制事由所致»] }] (sources := [76376])

-- 经济 · AlibabaCloudLinux时，平台声明免于承担特殊附带间接或后果性经济损害含利润节省损失即使已告知
def paragraph_76560 : Clause :=
  clause 76560 "81.3.2" "e8e66b090055c2f7" [
    express .provider .disclaimer .user [.«特殊附带间接或后果性经济损害含利润节省损失即使已告知»]
      { required := [.«AlibabaCloudLinux»] }]

-- 特定 · AlibabaCloudLinux时，双方对应的效果为非为核设施军事等特定用途设计
def paragraph_76633 : Clause :=
  clause 76633 "81.3.3" "d1765b6b8ae89b39" [
    express .parties .effect .provider [.«非为核设施军事等特定用途设计»] { required := [.«AlibabaCloudLinux»] },
    express .provider .disclaimer .user [.«人身财产环境等损害责任»]
      { required := [.«AlibabaCloudLinux», .«该等用途因软件服务操作失败»] }]

-- 范围 · 开源大数据平台的辅助问答与运维
def paragraph_76760 : Clause :=
  clause 76760 "82.1" "f6fe5f713e492e09" [] (reason := "开源大数据平台的辅助问答与运维")

-- 提问 · EMR助手时，用户应只就EMR使用问题提问
def paragraph_76900 : Clause :=
  clause 76900 "82.1.1" "518f0896510d51a4" [
    express .user .duty .provider [.«只就EMR使用问题提问»] { required := [.«EMR助手»] },
    express .provider .power .user [.«拒绝回复»]
      { required := [.«EMR助手»],
        excluded := [.«属于EMR使用问题»] }] (sources := [76760])

-- 审核 · EMR助手时，用户应行为合规遵守公序良俗
def paragraph_76964 : Clause :=
  clause 76964 "82.1.2" "f8be9aedd739f797" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«EMR助手»] },
    express .user .ban .provider [.«输入不良或可能侵权信息及诱导输出»] { required := [.«EMR助手»] },
    express .provider .power .user [.«技术人工审核输入及合成结果»] { required := [.«EMR助手»] },
    express .provider .noDuty .user [.«技术人工审核输入及合成结果»] { required := [.«EMR助手»] },
    express .provider .disclaimer .user [.«审核或未审核责任»] { required := [.«EMR助手»] },
    express .user .liability .provider [.«注册账号全部行为»]
      { required := [.«EMR助手»] }] (sources := [76760])

-- 内容 · EMR助手时，用户承担的责任为所上传内容
def paragraph_77162 : Clause :=
  clause 77162 "82.1.3" "e330118e77217861" [
    express .user .liability .provider [.«所上传内容»] { required := [.«EMR助手»] },
    express .provider .disclaimer .user [.«创建上传内容责任»] { required := [.«EMR助手», .«法律允许»] },
    express .provider .power .user [.«移除内容»]
      { required := [.«EMR助手», .«违反适用法律协议或政策»] }] (sources := [76760])

-- 结果 · EMR助手时，平台无须完全保证安全可靠可用稳定及输出合规完整准确
def paragraph_77279 : Clause :=
  clause 77279 "82.1.4" "b7e08c9f25d82f51" [
    express .provider .noDuty .user [.«完全保证安全可靠可用稳定及输出合规完整准确»] { required := [.«EMR助手»] },
    express .provider .effect .user [.«输出不代表平台观点»] { required := [.«EMR助手»] },
    express .provider .duty .user [.«不断提升质量»] { required := [.«EMR助手»] },
    express .provider .disclaimer .user [.«使用结果责任»] { required := [.«EMR助手»] },
    express .user .advice .provider [.«慎判不过度依赖»] { required := [.«EMR助手»] },
    express .user .liability .provider [.«全部责任后果»]
      { required := [.«EMR助手», .«依输出判断行为导致损害»] }] (sources := [76760])

-- 诊断 · EMR助手且使用诊断功能时，平台对应的效果为收集系统版本指标事件日志关键错误等诊断数据
def paragraph_77493 : Clause :=
  clause 77493 "82.1.5" "fe78816eeb8e0d2f" [
    express .provider .effect .user [.«收集系统版本指标事件日志关键错误等诊断数据»]
      { required := [.«EMR助手», .«使用诊断功能»] },
    express .provider .ban .user [.«收集业务信息或敏感个人信息»]
      { required := [.«EMR助手», .«使用诊断功能»] }] (sources := [76760])

-- 责任 · EMR助手时，平台声明免于承担用户违反以上约定承诺所致法律责任风险
def paragraph_77582 : Clause :=
  clause 77582 "82.1.6" "c5327030be4f7882" [
    express .provider .disclaimer .user [.«用户违反以上约定承诺所致法律责任风险»] { required := [.«EMR助手»] },
    express .user .duty .provider [.«积极举证回应等使平台伙伴免责或尽快脱困»]
      { required := [.«EMR助手», .«违反条款侵权导致平台或伙伴遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«名誉财产等直接间接全部损失»]
      { required := [.«EMR助手», .«因此致平台或伙伴损失»] }] (sources := [76760])

-- 禁止 · EMR助手时，用户不得复制翻译修改增强反编译提取转换拆卸出售转租或商业利用助手
def paragraph_77775 : Clause :=
  clause 77775 "82.2" "64feff45a58255d2" [
    express .user .ban .provider [.«复制翻译修改增强反编译提取转换拆卸出售转租或商业利用助手»] { required := [.«EMR助手»] }]

-- 数据 · EMR助手时，平台应按协议及隐私政策保护用户信息限列明目的场景使用个资及业务数据
def paragraph_77890 : Clause :=
  clause 77890 "82.3" "70621d64999b8db8" [
    express .provider .duty .user [.«按协议及隐私政策保护用户信息限列明目的场景使用个资及业务数据»]
      { required := [.«EMR助手»] }]
    (needs := ["阿里云法律声明及隐私权政策"])

-- 需求 · EMR助手且理解解答问题时，平台对应的效果为处理输入需求描述
def paragraph_77989 : Clause :=
  clause 77989 "82.3.1" "f9364f7c25505046" [
    express .provider .effect .user [.«处理输入需求描述»] { required := [.«EMR助手», .«理解解答问题»] },
    express .user .effect .provider [.«完全控制上传生成内容»] { required := [.«EMR助手»] },
    express .provider .ban .user [.«用于未获授权的其他场景»]
      { required := [.«EMR助手»],
        excluded := [.«属于所列场景及目的»] }] (sources := [77890])

-- 法定 · EMR助手，依法规要求或监管要求时，平台对应的效果为处理个资及业务数据
def paragraph_78091 : Clause :=
  clause 78091 "82.3.2" "8a02cb3a08b5cc49" [
    express .provider .effect .user [.«处理个资及业务数据»]
      { required := [.«EMR助手»],
        alternatives := [.«依法规要求», .«监管要求»] }] (sources := [77890])

-- 训练 · 睿呼宝时，用户应确保所供或授权训练信息来源合法内容合规不侵权
def paragraph_78142 : Clause :=
  clause 78142 "83.1" "3779f319daee2cd7" [
    express .user .duty .provider [.«确保所供或授权训练信息来源合法内容合规不侵权»] { required := [.«睿呼宝»] },
    express .user .liability .provider [.«信息引发纠纷索赔行政处罚»] { required := [.«睿呼宝»] },
    express .provider .power .user [.«技术人工审核输入及合成结果»] { required := [.«睿呼宝»] },
    express .user .liability .provider [.«注册账号全部行为»] { required := [.«睿呼宝»] }]

-- 外呼 · 睿呼宝且训练含客户或终端用户个人信息或生成内容时，用户应获明确有效授权并履行必要告知
def paragraph_78356 : Clause :=
  clause 78356 "83.2" "9ae3dde102092edc" [
    express .user .duty .provider [.«获明确有效授权并履行必要告知»]
      { required := [.«睿呼宝», .«训练含客户或终端用户个人信息或生成内容»] },
    express .user .duty .provider [.«上传前就外呼获单独明示同意且合规»] { required := [.«睿呼宝», .«控制台上传外呼数据»] }]

-- 模型 · 睿呼宝时，平台对应的效果为取得基于所供语料训练模型全部知识产权含权重参数衍生版本
def paragraph_78553 : Clause :=
  clause 78553 "83.3" "834a1c14f067b5e7" [
    express .provider .effect .user [.«取得基于所供语料训练模型全部知识产权含权重参数衍生版本»] { required := [.«睿呼宝»] },
    express .user .ban .provider [.«主张模型所有知识产权收益权», .«为非授权用途反向工程解构提取内部逻辑»] { required := [.«睿呼宝»] }]

-- 拒绝 · 睿呼宝时，用户应确保对象未明确拒绝
def paragraph_78692 : Clause :=
  clause 78692 "83.4" "cc6c971e815423c3" [
    express .user .duty .provider [.«确保对象未明确拒绝»] { required := [.«睿呼宝»] },
    express .user .ban .provider [.«再次外呼»] { required := [.«睿呼宝», .«对方已有效明确拒绝»] },
    express .user .liability .provider [.«法律责任经济损失»] { required := [.«睿呼宝», .«违规重复外呼致不利后果»] },
    express .provider .disclaimer .user [.«违规重复外呼责任»] { required := [.«睿呼宝», .«违规重复外呼致不利后果»] }]

-- 委托 · 睿呼宝时，双方对应的效果为用户为处理者委托方平台为受托方
def paragraph_78844 : Clause :=
  clause 78844 "83.5" "e0a217dcd6174cae" [
    express .parties .effect .provider [.«用户为处理者委托方平台为受托方»] { required := [.«睿呼宝»] },
    express .provider .duty .user [.«仅依指示目的处理个人数据»] { required := [.«睿呼宝»] },
    express .user .duty .provider [.«确保来源合法处理获授权合规不侵权»] { required := [.«睿呼宝»] }]

-- 追偿 · 睿呼宝时，平台声明免于承担用户违反以上约定承诺所致法律责任风险
def paragraph_78990 : Clause :=
  clause 78990 "83.6" "e5326829934584e7" [
    express .provider .disclaimer .user [.«用户违反以上约定承诺所致法律责任风险»] { required := [.«睿呼宝»] },
    express .user .duty .provider [.«积极举证回应等使平台伙伴免责或尽快脱困»]
      { required := [.«睿呼宝», .«违反条款侵权导致平台或伙伴遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«名誉财产等直接间接全部损失»] { required := [.«睿呼宝», .«因此致平台或伙伴损失»] }]

-- 主体 · 万相数字人时，双方对应的效果为通义云启杭州提供服务
def paragraph_79198 : Clause :=
  clause 79198 "84.1" "da2f54081b72d59e" [
    express .parties .effect .provider [.«通义云启杭州提供服务»] { required := [.«万相数字人»] }]

-- 信息 · 万相数字人，排除履行法定义务或监管明确指令时，平台应仅依用户指示分析处理
def paragraph_79255 : Clause :=
  clause 79255 "84.2" "786ffb23729b1eae" [
    express .provider .duty .user [.«仅依用户指示分析处理»]
      { required := [.«万相数字人»],
        excluded := [.«履行法定义务», .«监管明确指令»] },
    express .user .effect .provider [.«上传信息为业务数据并遵守相应规则»] { required := [.«万相数字人»] },
    express .user .duty .provider [.«确保数据真实全面源自自身合法拥有资源并有相应权利»] { required := [.«万相数字人»] },
    express .user .duty .provider [.«确保收用合法且收用及委托获充分授权»] { required := [.«万相数字人», .«业务数据含个人信息»] }]

-- 受托 · 万相数字人时，相关主体应平台受托关联方及授权伙伴限下列方式处理业务数据
def paragraph_79548 : Clause :=
  clause 79548 "84.3" "1a5f1a5e9eb11e79" [
    express .group .duty .user [.«平台受托关联方及授权伙伴限下列方式处理业务数据»] { required := [.«万相数字人»] }]

-- 必要 · 万相数字人且提供服务所必需时，相关主体可为提供服务必要的处理
def paragraph_79598 : Clause :=
  clause 79598 "84.3(1)" "f5fe1409d5a5c34b" [
    express .group .permission .user [.«为提供服务必要的处理»]
      { required := [.«万相数字人», .«提供服务所必需»] }] (sources := [79548])

-- 记录 · 万相数字人且有文件记录指示时，相关主体可依约及有记录进一步指示处理
def paragraph_79623 : Clause :=
  clause 79623 "84.3(2)" "0a94fcd1203b8869" [
    express .group .permission .user [.«依约及有记录进一步指示处理»] { required := [.«万相数字人», .«有文件记录指示»] },
    express .group .ban .user [.«为自身目的处理»]
      { required := [.«万相数字人», .«依约依指示处理»] }] (sources := [79548])

-- 法定 · 万相数字人，落实法规要求或主管部门指示时，相关主体可处理业务数据
def paragraph_79669 : Clause :=
  clause 79669 "84.3(3)" "77cf7a3e38466ea0" [
    express .group .permission .user [.«处理业务数据»]
      { required := [.«万相数字人»],
        alternatives := [.«落实法规要求», .«主管部门指示»] }] (sources := [79548])

-- 训练 · 万相数字人，排除执行用户服务要求时，平台不得未经授权使用或披露业务数据
def paragraph_79712 : Clause :=
  clause 79712 "84.4" "ced8100a0d2b78ff" [
    express .provider .ban .user [.«未经授权使用或披露业务数据»]
      { required := [.«万相数字人»],
        excluded := [.«执行用户服务要求»] },
    express .provider .ban .user [.«用于训练平台模型»] { required := [.«万相数字人»], excluded := [.«明确授权训练»] },
    express .user .permission .provider [.«自行删除更改业务数据»] { required := [.«万相数字人»] },
    express .provider .duty .user [.«依指令同步处置»] { required := [.«万相数字人», .«用户删除或更改»] },
    express .user .advice .provider [.«谨慎删除更改»] { required := [.«万相数字人»] },
    express .provider .possibility .user [.«无法立即删除备份»] { required := [.«万相数字人», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储个资并限处理至备份可删或匿名化»] { required := [.«万相数字人», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«万相数字人»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }]

-- 合成 · 万相数字人时，用户应用前阅读遵守使用规则与协议
def paragraph_79972 : Clause :=
  clause 79972 "84.5" "8f130b0b0ef1097d" [
    express .user .duty .provider [.«用前阅读遵守使用规则与协议»]
      { required := [.«万相数字人»] }]
    (needs := ["服务使用规则"])

-- 制作 · 上传复制生成存储发布传播含账户信息和输入输出等
def paragraph_80135 : Clause :=
  clause 80135 "84.5.1" "a458e7831669294b" [] (sources := [79972]) (reason := "上传复制生成存储发布传播含账户信息和输入输出等")

-- 审核 · 万相数字人时，用户应行为合规遵守公序良俗
def paragraph_80253 : Clause :=
  clause 80253 "84.5.1(1)" "03d661c0a0692644" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«万相数字人»] },
    express .user .ban .provider [.«输入生成反动色情暴力冒犯侮辱等不良信息»] { required := [.«万相数字人»] },
    express .provider .power .user [.«技术人工审核输入及合成结果»] { required := [.«万相数字人»] },
    express .user .liability .provider [.«注册账号全部行为»] { required := [.«万相数字人»] },
    express .user .advice .provider [.«加强输出审核及应急»]
      { required := [.«万相数字人», .«自负输出安全»],
        alternatives := [.«未用平台审核», .«要求降低审核门槛»] },
    express .user .liability .provider [.«由此全部经济法律责任»]
      { required := [.«万相数字人», .«自负输出安全»],
        alternatives := [.«未用平台审核», .«要求降低审核门槛»] }] (sources := [80135])

-- 授权 · 万相数字人时，用户应确保处理内容自有或获授权及依指示处理生成不侵权
def paragraph_80487 : Clause :=
  clause 80487 "84.5.1(2)" "54316fcf90082c8e" [
    express .user .duty .provider [.«确保处理内容自有或获授权及依指示处理生成不侵权»]
      { required := [.«万相数字人»] }] (sources := [80135])

-- 标识 · 万相数字人时，用户不得编造传播虚假信息
def paragraph_80594 : Clause :=
  clause 80594 "84.5.1(3)" "3efffe29f202fc98" [
    express .user .ban .provider [.«编造传播虚假信息»] { required := [.«万相数字人»] },
    express .user .duty .provider [.«依法显著标识»] { required := [.«万相数字人», .«发布传播生成的非真实信息»] },
    express .provider .duty .user [.«依法留记录并报网信等部门»]
      { required := [.«万相数字人», .«非法编造传播虚假信息»] }] (sources := [80135])

-- 删除 · 万相数字人时，用户承担的责任为所上传内容
def paragraph_80731 : Clause :=
  clause 80731 "84.5.1(4)" "39e7dbb1c5f9da14" [
    express .user .liability .provider [.«所上传内容»] { required := [.«万相数字人»] },
    express .provider .disclaimer .user [.«创建上传内容公开显示使用责任»] { required := [.«万相数字人», .«法律允许»] },
    express .provider .power .user [.«删除内容»]
      { required := [.«万相数字人»],
        alternatives := [.«平台认为违反法规协议政策», .«监管认为违反法规协议政策»] }] (sources := [80135])

-- 应用 · 万相数字人，自行开发应用或对外提供服务时，用户应自行遵守相关法律法规
def paragraph_80860 : Clause :=
  clause 80860 "84.5.2" "fbf5d687bcdecf8a" [
    express .user .duty .provider [.«自行遵守相关法律法规»]
      { required := [.«万相数字人»],
        alternatives := [.«自行开发应用», .«对外提供服务»] }] (sources := [79972])

-- 合成 · 万相数字人且深度合成或生成服务且享有上传内容合法知识产权，排除另有约定或法律法规另规时，用户对应的效果为享有合成内容知识产权
def paragraph_81012 : Clause :=
  clause 81012 "84.5.3" "edb5124234d9a58b" [
    express .user .effect .provider [.«享有合成内容知识产权»]
      { required := [.«万相数字人», .«深度合成或生成服务», .«享有上传内容合法知识产权»],
        excluded := [.«另有约定», .«法律法规另规»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«万相数字人»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«万相数字人»] },
    express .provider .effect .user [.«原有成分权利不转移»]
      { required := [.«万相数字人»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }] (sources := [79972])

-- 处理 · 万相数字人，发现违法有害行为或有理由怀疑违法有害行为时，平台有权立即冻结注销报备等
def paragraph_81233 : Clause :=
  clause 81233 "84.5.4" "8a01530140510ead" [
    express .provider .power .user [.«立即冻结注销报备等»]
      { required := [.«万相数字人»],
        alternatives := [.«发现违法有害行为», .«有理由怀疑违法有害行为»] },
    express .provider .power .user [.«追偿全部损失»] { required := [.«万相数字人», .«违法有害使用致损»] },
    express .user .duty .provider [.«积极举证回应等使平台伙伴免责或尽快脱困»]
      { required := [.«万相数字人», .«违反条款侵权导致平台或伙伴遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«名誉财产等直接间接全部损失»]
      { required := [.«万相数字人», .«因此致平台或伙伴损失»] }] (sources := [79972])

-- 依赖 · 万相数字人时，平台无须保证生成内容合规准确完整
def paragraph_81525 : Clause :=
  clause 81525 "84.5.5" "747318ce38d7933c" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»] { required := [.«万相数字人»] },
    express .provider .effect .user [.«生成不代表平台观点且可能近似»] { required := [.«万相数字人»] },
    express .user .advice .provider [.«避免依赖并在商用前评估侵权风险»] { required := [.«万相数字人»] },
    express .provider .disclaimer .user [.«依赖致用户及下游损害»] { required := [.«万相数字人»] },
    express .user .duty .provider [.«确保输入输出合法»] { required := [.«万相数字人»] },
    express .user .liability .provider [.«自担输入输出后果»] { required := [.«万相数字人»] },
    express .user .duty .provider [.«赔偿平台及关联方»] { required := [.«万相数字人», .«因此造成损失»] },
    express .user .effect .provider [.«放弃向平台和其他客户提出相似索赔»]
      { required := [.«万相数字人», .«其他客户取得近似内容»] }] (sources := [79972])

-- 百炼 · 订购或使用百炼时，用户应知悉理解接受百炼服务协议
def paragraph_81916 : Clause :=
  clause 81916 "85.1" "09319773ae64fcbd" [
    express .user .duty .provider [.«知悉理解接受百炼服务协议»]
      { required := [.«订购或使用百炼»] }]
    (needs := ["阿里云百炼服务协议"])

-- 范围 · 无影Agentic Computer面向企业提供专属云电脑构建托管
def paragraph_81995 : Clause :=
  clause 81995 "86.1" "e3faaad3a0dd62b7" [] (reason := "无影Agentic Computer面向企业提供专属云电脑构建托管")

-- 业务 · 无影AgenticComputer时，双方对应的效果为处理数据均属用户业务数据适用相应规则
def paragraph_82071 : Clause :=
  clause 82071 "86.2" "34cedf6fc4c722ed" [
    express .parties .effect .provider [.«处理数据均属用户业务数据适用相应规则»]
      { required := [.«无影AgenticComputer»] },
    express .organization .duty .provider [.«确保自行及委托处理合法事先有授权不侵权»]
      { required := [.«无影AgenticComputer»] }] (sources := [81995])

-- 训练 · 无影AgenticComputer，排除法律法规另规或提供本服务所必需时，平台不得用业务数据训练模型
def paragraph_82241 : Clause :=
  clause 82241 "86.3" "0c3f75b305eb6760" [
    express .provider .ban .organization [.«用业务数据训练模型»]
      { required := [.«无影AgenticComputer»],
        excluded := [.«法律法规另规», .«提供本服务所必需»] },
    express .organization .permission .provider [.«删除更改业务数据»]
      { required := [.«无影AgenticComputer», .«在服务支持范围内»] },
    express .provider .duty .organization [.«按指令不再保留»]
      { required := [.«无影AgenticComputer»],
        alternatives := [.«用户释放服务», .«用户删除数据»] },
    express .provider .possibility .organization [.«无法立即删除备份»]
      { required := [.«无影AgenticComputer», .«法律或安全技术限制»] },
    express .provider .duty .organization [.«安全存储并限处理至备份可删或匿名化»]
      { required := [.«无影AgenticComputer», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«无影AgenticComputer»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }] (sources := [81995])

-- 记忆 · 无影AgenticComputer时，组织可同步本地Agent记忆
def paragraph_82451 : Clause :=
  clause 82451 "86.4" "58bd99f86de8a786" [
    express .organization .permission .provider [.«同步本地Agent记忆»]
      { required := [.«无影AgenticComputer»] },
    express .organization .duty .provider [.«对同步合法性负责并确保充分必要授权»]
      { required := [.«无影AgenticComputer», .«同步本地记忆»] }]

-- 审核 · 无影AgenticComputer时，组织应遵守协议法规政策公序良俗
def paragraph_82519 : Clause :=
  clause 82519 "86.5" "51279ef1348bf712" [
    express .organization .duty .provider [.«遵守协议法规政策公序良俗»] { required := [.«无影AgenticComputer»] },
    express .organization .ban .provider [.«输入生成传播违法不良内容或编传虚假信息»]
      { required := [.«无影AgenticComputer»] },
    express .organization .liability .provider [.«发布上传链接取得提供展示操作等内容»]
      { required := [.«无影AgenticComputer»] },
    express .provider .power .organization [.«技术人工审核相关内容»] { required := [.«无影AgenticComputer»] },
    express .provider .power .organization [.«拒供删除或其他必要处置»]
      { required := [.«无影AgenticComputer»],
        alternatives := [.«监管认为内容指令违规», .«平台认为内容指令违规»] }] (sources := [81995])

-- 代理 · 无影AgenticComputer且使用Agent时，平台可能按指令自主规划决策操作并调用工具技能等
def paragraph_82761 : Clause :=
  clause 82761 "86.6" "101680ef76f7e368" [
    express .provider .possibility .organization [.«按指令自主规划决策操作并调用工具技能等»]
      { required := [.«无影AgenticComputer», .«使用Agent»] }] (sources := [81995])

-- 保证 · 无影AgenticComputer且使用Agent时，平台可能输出有误或受限
def paragraph_82836 : Clause :=
  clause 82836 "86.6(1)" "ce6219b49353c0ac" [
    express .provider .possibility .organization [.«输出有误或受限»]
      { required := [.«无影AgenticComputer», .«使用Agent»] },
    express .provider .noDuty .organization [.«保证真实准确完整及时适用»]
      { required := [.«无影AgenticComputer», .«使用Agent»],
        excluded := [.«法规另规», .«双方明确另约»] }] (sources := [82761])

-- 复核 · 无影AgenticComputer且使用Agent时，双方对应的效果为输出非专业建议
def paragraph_82937 : Clause :=
  clause 82937 "86.6(2)" "3edd2ffe672b2281" [
    express .parties .effect .provider [.«输出非专业建议»]
      { required := [.«无影AgenticComputer», .«使用Agent»] },
    express .organization .duty .provider [.«采纳使用对外提供前必要核验»]
      { required := [.«无影AgenticComputer», .«使用Agent»] },
    express .organization .duty .provider [.«由有能力及必要资质者依风险人工审核»]
      { required := [.«无影AgenticComputer», .«使用Agent»],
        alternatives := [.«重要事项», .«专业事项»] },
    express .organization .ban .provider [.«仅凭输出决策或执行»]
      { required := [.«无影AgenticComputer», .«使用Agent»],
        alternatives := [.«重要事项», .«专业事项»] }] (sources := [82761])

-- 执行 · 无影AgenticComputer，调用工具或自动执行时，平台可能误解指令或非预期操作
def paragraph_83056 : Clause :=
  clause 83056 "86.6(3)" "d253de46757e041c" [
    express .provider .possibility .organization [.«误解指令或非预期操作»]
      { required := [.«无影AgenticComputer»],
        alternatives := [.«调用工具», .«自动执行»] },
    express .organization .duty .provider [.«可控范围内合理监控并按最小必要配置权限»]
      { required := [.«无影AgenticComputer»],
        alternatives := [.«调用工具», .«自动执行»] },
    express .organization .duty .provider [.«执行前完成人工核验确认»]
      { required := [.«无影AgenticComputer», .«可能产生重大影响的操作»] },
    express .organization .duty .provider [.«及时停止任务撤销授权等可行措施»]
      { required := [.«无影AgenticComputer», .«发现异常»] },
    express .provider .disclaimer .organization [.«因用户违反本条产生的损失»]
      { required := [.«无影AgenticComputer», .«用户违反本条致损», .«法律允许»] }] (sources := [82761])

-- 三方 · 涵盖集成或自配第三方模型工具插件技能框架接口
def paragraph_83239 : Clause :=
  clause 83239 "86.7" "eda70b324f4eb897" [] (sources := [81995]) (reason := "涵盖集成或自配第三方模型工具插件技能框架接口")

-- 优先 · 无影AgenticComputer且使用第三方服务时，组织应遵守第三方协议
def paragraph_83349 : Clause :=
  clause 83349 "86.7.1" "b721e240884d39ea" [
    express .organization .duty .external [.«遵守第三方协议»]
      { required := [.«无影AgenticComputer», .«使用第三方服务»] },
    express .parties .priority .provider [.«仅最小必要范围第三方协议优先»]
      { required := [.«无影AgenticComputer», .«与第三方协议冲突»] }
      (takesPriority := ["第三方服务相关协议"]),
    express .parties .effect .provider [.«其他条款完整有效»]
      { required := [.«无影AgenticComputer», .«与第三方协议冲突»] }] (sources := [83239])
    (needs := ["第三方服务相关协议"])

-- 共享 · 无影AgenticComputer且使用第三方服务时，平台可能为使用向第三方供应商共享用户内容
def paragraph_83496 : Clause :=
  clause 83496 "86.7.2" "fb4122462e3a7859" [
    express .provider .possibility .organization [.«为使用向第三方供应商共享用户内容»]
      { required := [.«无影AgenticComputer», .«使用第三方服务»] },
    express .external .possibility .organization [.«收用披露处理数据含个人数据»]
      { required := [.«无影AgenticComputer», .«使用第三方服务»] }] (sources := [83239])
    (needs := ["供应商隐私政策及适用政策"])

-- 责任 · 无影AgenticComputer时，平台声明免于承担第三方服务含理解使用输出责任
def paragraph_83610 : Clause :=
  clause 83610 "86.7.3" "4a43d9a30317246c" [
    express .provider .disclaimer .organization [.«第三方服务含理解使用输出责任»]
      { required := [.«无影AgenticComputer»] },
    express .organization .advice .provider [.«接入前充分评估来源安全合规»]
      { required := [.«无影AgenticComputer», .«自行配置第三方服务»] },
    express .organization .duty .provider [.«赔偿平台或第三方»]
      { required := [.«无影AgenticComputer», .«自配致损»] }] (sources := [83239])

-- 输出 · 无影AgenticComputer且深度合成或生成服务且享有上传内容合法知识产权，排除另有约定或法律法规另规时，组织对应的效果为享有输出知识产权
def paragraph_83782 : Clause :=
  clause 83782 "86.8" "c3a943a1f472f33b" [
    express .organization .effect .provider [.«享有输出知识产权»]
      { required := [.«无影AgenticComputer», .«深度合成或生成服务», .«享有上传内容合法知识产权»],
        excluded := [.«另有约定», .«法律法规另规»] },
    express .organization .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«无影AgenticComputer»] },
    express .provider .disclaimer .organization [.«由权利判断造成的损失»]
      { required := [.«无影AgenticComputer»] },
    express .provider .effect .organization [.«原有成分权利不转移»]
      { required := [.«无影AgenticComputer»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }] (sources := [81995])

-- 信息 · 无影AgenticComputer时，组织应遵守相应隐私政策
def paragraph_84021 : Clause :=
  clause 84021 "86.9" "b986a6dada68db5d" [
    express .organization .duty .provider [.«遵守相应隐私政策»] { required := [.«无影AgenticComputer»] },
    express .otherUser .duty .provider [.«遵守相应隐私政策»]
      { required := [.«无影AgenticComputer», .«最终用户»] }]
    (needs := ["无影AgenticComputer隐私政策"])

-- 主体 · 开析时，双方对应的效果为通义云启杭州提供服务
def paragraph_84084 : Clause :=
  clause 84084 "87.1" "433d20e45adf4dd0" [
    express .parties .effect .provider [.«通义云启杭州提供服务»] { required := [.«开析»] }]

-- 集成 · 开析时，用户可通过API等调用并按预期集成向内外终端用户供给
def paragraph_84161 : Clause :=
  clause 84161 "87.2" "9e84688689acbede" [
    express .user .permission .provider [.«通过API等调用并按预期集成向内外终端用户供给»] { required := [.«开析»] }]

-- 许可 · 开析且已订购且许可期内，内部使用或自有产品内供最终用户调用时，用户可从开通起限期非排他使用
def paragraph_84304 : Clause :=
  clause 84304 "87.3" "7035f20e76ed3a17" [
    express .user .permission .provider [.«从开通起限期非排他使用»]
      { required := [.«开析», .«已订购», .«许可期内»],
        alternatives := [.«内部使用», .«自有产品内供最终用户调用»] },
    express .user .ban .provider [.«转让分许可转许可», .«向第三方单独提供含销售转租出借等»] { required := [.«开析»] }]

-- 下游 · 开析时，双方对应的效果为仅中立基础搜索技术不决定最终用途
def paragraph_84481 : Clause :=
  clause 84481 "87.4" "20ed019c68b2a2cd" [
    express .parties .effect .provider [.«仅中立基础搜索技术不决定最终用途»] { required := [.«开析»] },
    express .user .duty .provider [.«对下游负责并与终端用户约定权责管理使用»] { required := [.«开析», .«下游提供运营者»] }]

-- 要求 · 开析时，用户应用前阅读遵守使用规则与协议
def paragraph_84627 : Clause :=
  clause 84627 "87.5" "b51b1c61a1b9d23a" [
    express .user .duty .provider [.«用前阅读遵守使用规则与协议»] { required := [.«开析»] }] (needs := ["服务使用规则"])

-- 制作 · 覆盖上传复制生成存储发布传播等内容
def paragraph_84790 : Clause :=
  clause 84790 "87.5.1" "87c6bbcc6d3c85eb" [] (sources := [84627]) (reason := "覆盖上传复制生成存储发布传播等内容")

-- 审核 · 开析时，用户应行为合规遵守公序良俗
def paragraph_84890 : Clause :=
  clause 84890 "87.5.1(1)" "0f2cb20df284f81f" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«开析»] },
    express .user .ban .provider [.«输入生成反动色情暴力冒犯侮辱等不良信息»] { required := [.«开析»] },
    express .provider .power .user [.«技术人工审核输入输出»] { required := [.«开析»] },
    express .user .liability .provider [.«注册账号全部行为»] { required := [.«开析»] }] (sources := [84790])

-- 授权 · 开析时，用户应确保处理内容自有或获授权及依指示处理生成不侵权
def paragraph_85011 : Clause :=
  clause 85011 "87.5.1(2)" "7ea4d2fc5e26085e" [
    express .user .duty .provider [.«确保处理内容自有或获授权及依指示处理生成不侵权»]
      { required := [.«开析»] }] (sources := [84790])

-- 标识 · 开析时，用户应阅读理解标识管理要求
def paragraph_85132 : Clause :=
  clause 85132 "87.5.1(3)" "29af05b0cb9dee72" [
    express .user .duty .provider [.«阅读理解标识管理要求»] { required := [.«开析»] },
    express .user .ban .provider [.«删除篡改伪造隐匿标识及用于违法»] { required := [.«开析», .«平台已依法加标识»] },
    express .user .permission .provider [.«申请无显式标识内容»]
      { required := [.«开析», .«特定场景»] }] (sources := [84790])

-- 提示 · 开析且申请无显式标识内容时，用户应阅读理解标识法规及强标
def paragraph_85305 : Clause :=
  clause 85305 "87.5.1(3).(a)" "580c528eb6c18068" [
    express .user .duty .provider [.«阅读理解标识法规及强标»] { required := [.«开析», .«申请无显式标识内容»] },
    express .user .duty .provider [.«显著标识或提示为人工智能生成合成»]
      { required := [.«开析», .«发布或传播该无显式标识内容»] }] (sources := [85132])

-- 虚假 · 开析且申请无显式标识内容时，用户不得利用内容传假或违法
def paragraph_85381 : Clause :=
  clause 85381 "87.5.1(3).(b)" "c1de8c754c324f2f" [
    express .user .ban .provider [.«利用内容传假或违法»]
      { required := [.«开析», .«申请无显式标识内容»] }] (sources := [85132])

-- 后果 · 开析且申请无显式标识内容时，用户应遵守其他法规
def paragraph_85407 : Clause :=
  clause 85407 "87.5.1(3).(c)" "ee51321d03106a27" [
    express .user .duty .provider [.«遵守其他法规»] { required := [.«开析», .«申请无显式标识内容»] },
    express .user .liability .provider [.«后果及法律责任»] { required := [.«开析», .«未依法加显式标识致公众混淆误认»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«开析», .«违反本条致平台或第三方损失»] },
    express .provider .power .user [.«依法留记录并报网信等部门»]
      { required := [.«开析», .«编造传播虚假信息»] }] (sources := [85132])

-- 删除 · 开析时，用户承担的责任为所上传内容
def paragraph_85563 : Clause :=
  clause 85563 "87.5.1(4)" "6160129130e9e330" [
    express .user .liability .provider [.«所上传内容»] { required := [.«开析»] },
    express .provider .disclaimer .user [.«创建上传内容公开显示使用责任»] { required := [.«开析», .«法律允许»] },
    express .provider .power .user [.«删除内容»]
      { required := [.«开析»],
        alternatives := [.«平台认为违反法规协议政策», .«监管认为违反法规协议政策»] }] (sources := [84790])

-- 下游 · 开析，自行开发应用或对外提供服务时，用户应合规含落实网络安全及生成标识
def paragraph_85691 : Clause :=
  clause 85691 "87.5.2" "d3d54b88348b4f55" [
    express .user .duty .provider [.«合规含落实网络安全及生成标识»]
      { required := [.«开析»],
        alternatives := [.«自行开发应用», .«对外提供服务»] },
    express .user .duty .provider [.«安全评估算法备案及适用审批许可等»] { required := [.«开析», .«服务有舆论属性或社会动员能力»] },
    express .user .duty .provider [.«按法规标识生成内容»] { required := [.«开析», .«有生成内容»] },
    express .user .duty .provider [.«依法取得资质»]
      { required := [.«开析», .«所供服务需资质»] }] (sources := [84627])

-- 数据 · 开析时，用户应确保数据真实全面源自自身合法拥有资源并有相应权利
def paragraph_85987 : Clause :=
  clause 85987 "87.6" "7b37c7e0d1cf58f2" [
    express .user .duty .provider [.«确保数据真实全面源自自身合法拥有资源并有相应权利»] { required := [.«开析»] },
    express .user .duty .provider [.«确保收用合法且收用及委托获充分授权»] { required := [.«开析», .«业务数据含个人信息»] }]

-- 训练 · 对“除非”能否延至训练承诺分读
def paragraph_86176 : Clause :=
  clause 86176 "87.7" "10b7e7b2823269be" [
    express .provider .duty .user [.«依指示处理业务数据»] { required := [.«开析»] },
    express .provider .ban .user [.«未经授权使用或披露业务数据»]
      { required := [.«开析»],
        excluded := [.«法律法规另规», .«依协议及产品规则», .«应要求排障协助»] },
    express .provider .ban .user [.«用于训练平台模型»]
      { required := [.«开析»],
        excluded := [.«明确授权训练»] } (reading := .trainExpress),
    express .provider .ban .user [.«用于训练平台模型»]
      { required := [.«开析»],
        excluded := [.«明确授权训练», .«法律法规另规», .«依协议及产品规则», .«应要求排障协助»] } (reading := .trainCarveout),
    express .group .duty .user [.«平台及受托授权伙伴限下列方式处理»] { required := [.«开析»] }] (needs := ["产品规则"])

-- 必要 · 开析且提供服务所必需时，相关主体可为提供服务必要的处理
def paragraph_86348 : Clause :=
  clause 86348 "87.7(1)" "91f9cedeba40e373" [
    express .group .permission .user [.«为提供服务必要的处理»]
      { required := [.«开析», .«提供服务所必需»] }] (sources := [86176])

-- 指示 · 开析且有文件记录指示时，相关主体可依约及有记录进一步指示处理
def paragraph_86372 : Clause :=
  clause 86372 "87.7(2)" "20a7292715d4cdeb" [
    express .group .permission .user [.«依约及有记录进一步指示处理»] { required := [.«开析», .«有文件记录指示»] },
    express .group .ban .user [.«为自身目的处理»] { required := [.«开析», .«依约依指示处理»] }] (sources := [86176])

-- 法定 · 开析，落实法规要求或主管部门指示时，相关主体可处理业务数据
def paragraph_86417 : Clause :=
  clause 86417 "87.7(3)" "7c49833078d5ef14" [
    express .group .permission .user [.«处理业务数据»]
      { required := [.«开析»],
        alternatives := [.«落实法规要求», .«主管部门指示»] }] (sources := [86176])

-- 删除 · 开析时，用户可自行删除更改业务数据
def paragraph_86450 : Clause :=
  clause 86450 "87.8" "4504f388f76ba36b" [
    express .user .permission .provider [.«自行删除更改业务数据»] { required := [.«开析»] },
    express .provider .duty .user [.«按指令删除不再保留»]
      { required := [.«开析»],
        alternatives := [.«用户释放服务», .«用户删除数据»] },
    express .user .advice .provider [.«谨慎删除更改»] { required := [.«开析»] },
    express .provider .possibility .user [.«无法立即删除备份»] { required := [.«开析», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储个资并限处理至备份可删或匿名化»] { required := [.«开析», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«开析»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }]

-- 角色 · 开析且开发供给产品服务并收集终端用户个资时，双方对应的效果为用户为处理者平台受托按指示协议或服务等目的处理
def paragraph_86657 : Clause :=
  clause 86657 "87.9" "e4ecc9ea84c983d1" [
    express .parties .effect .provider [.«用户为处理者平台受托按指示协议或服务等目的处理»]
      { required := [.«开析», .«开发供给产品服务并收集终端用户个资»] },
    express .user .duty .provider [.«依法处理收用全责并另订隐私文件»]
      { required := [.«开析», .«开发供给产品服务并收集终端用户个资»] }]

-- 输出 · 开析，排除违反法规或协议另约时，双方对应的效果为业务数据知识产权归用户或合法权利人
def paragraph_86832 : Clause :=
  clause 86832 "87.10" "a75ea529d108ae71" [
    express .parties .effect .provider [.«业务数据知识产权归用户或合法权利人»]
      { required := [.«开析»],
        excluded := [.«违反法规», .«协议另约»] },
    express .user .effect .provider [.«享有输出知识产权»]
      { required := [.«开析», .«深度合成或生成服务», .«享有上传内容合法知识产权»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«开析»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«开析»] },
    express .provider .effect .user [.«原有成分权利不转移»]
      { required := [.«开析»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }]

-- 来源 · 开析且输出含联网全文搜索结果时，平台对应的效果为已标识来源
def paragraph_87087 : Clause :=
  clause 87087 "87.11" "5fa4363857e80693" [
    express .provider .effect .user [.«已标识来源»] { required := [.«开析», .«输出含联网全文搜索结果»] },
    express .provider .disclaimer .user [.«搜索结果内容责任»] { required := [.«开析»] }]

-- 境外 · 开析且协商选Global版时，平台可能导致客户业务数据出境
def paragraph_87153 : Clause :=
  clause 87153 "87.12" "a0ab1209d86fd66f" [
    express .provider .possibility .user [.«导致客户业务数据出境»] { required := [.«开析», .«协商选Global版»] },
    express .user .duty .provider [.«提交前自行匿名化»] { required := [.«开析», .«协商选Global版»] },
    express .user .duty .provider [.«自行履行告知同意影响评估申报等并承担合规责任»]
      { required := [.«开析», .«协商选Global版»],
        alternatives := [.«传输仍含个资», .«传输仍含重要数据»] },
    express .user .effect .provider [.«同意其余业务数据仍跨境»] { required := [.«开析», .«协商选Global版»] },
    express .user .advice .provider [.«选择CN等不跨境版»]
      { required := [.«开析»],
        excluded := [.«接受业务数据出境»] }]

-- 处置 · 开析，用户或最终用户违法违约或访问使用扰乱或严重威胁服务时，平台有权无需通知独立警示限用暂停删除锁号等
def paragraph_87410 : Clause :=
  clause 87410 "87.13" "0b1644a21069b57b" [
    express .provider .power .user [.«无需通知独立警示限用暂停删除锁号等»]
      { required := [.«开析»],
        alternatives := [.«用户或最终用户违法违约», .«访问使用扰乱或严重威胁服务»] },
    express .user .liability .provider [.«终端引发安全舆情风险及滥用传播不当利用责任»] { required := [.«开析»] },
    express .user .duty .provider [.«承担相应责任»] { required := [.«开析», .«因此致平台损失»] }]

-- 结果 · 开析时，平台无须完全保证安全可靠可用稳定及输出合规完整准确
def paragraph_87642 : Clause :=
  clause 87642 "87.14" "875038d50e0711c4" [
    express .provider .noDuty .user [.«完全保证安全可靠可用稳定及输出合规完整准确»] { required := [.«开析»] },
    express .provider .effect .user [.«不构成对终端用户的承诺保证或意思表示且不代表平台立场»] { required := [.«开析»] },
    express .provider .disclaimer .user [.«使用结果及依赖致下游损害»] { required := [.«开析»] },
    express .user .advice .provider [.«慎判不过度依赖»] { required := [.«开析»] }]

-- 主体 · Aidge时，双方对应的效果为通义云启杭州提供服务
def paragraph_87878 : Clause :=
  clause 87878 "88.1" "f07aac1f6ee739b5" [
    express .parties .effect .provider [.«通义云启杭州提供服务»] { required := [.«Aidge»] }]

-- 集成 · Aidge时，用户可经网页API等使用跨境电商生成辅助代理等能力并集成供终端使用
def paragraph_87944 : Clause :=
  clause 87944 "88.2" "aa814b4983022d95" [
    express .user .permission .provider [.«经网页API等使用跨境电商生成辅助代理等能力并集成供终端使用»]
      { required := [.«Aidge»] }]

-- 许可 · Aidge且许可期内且依约合法活动时，用户可非排他限期使用
def paragraph_88088 : Clause :=
  clause 88088 "88.3" "0d92a500396fb425" [
    express .user .permission .provider [.«非排他限期使用»] { required := [.«Aidge», .«许可期内», .«依约合法活动»] },
    express .user .ban .provider [.«转让转租分许可转许可使用权»] { required := [.«Aidge»] }]

-- 要求 · Aidge时，用户应用前阅读遵守使用规则与协议
def paragraph_88189 : Clause :=
  clause 88189 "88.4" "e22d40e4f71aecfb" [
    express .user .duty .provider [.«用前阅读遵守使用规则与协议»]
      { required := [.«Aidge»] }]
    (needs := ["服务使用规则"])

-- 审核 · Aidge时，用户应行为合规遵守公序良俗
def paragraph_88459 : Clause :=
  clause 88459 "88.4(1)" "0f2cb20df284f81f" [
    express .user .duty .provider [.«行为合规遵守公序良俗»] { required := [.«Aidge»] },
    express .user .ban .provider [.«输入生成反动色情暴力冒犯侮辱等不良信息»] { required := [.«Aidge»] },
    express .provider .power .user [.«技术人工审核输入输出»] { required := [.«Aidge»] },
    express .user .liability .provider [.«注册账号全部行为»]
      { required := [.«Aidge»] }] (sources := [88189])

-- 授权 · Aidge时，用户应确保处理内容自有或获授权及依指示处理生成不侵权
def paragraph_88580 : Clause :=
  clause 88580 "88.4(2)" "7ea4d2fc5e26085e" [
    express .user .duty .provider [.«确保处理内容自有或获授权及依指示处理生成不侵权»]
      { required := [.«Aidge»] }] (sources := [88189])

-- 标识 · Aidge时，用户应阅读理解标识管理要求
def paragraph_88701 : Clause :=
  clause 88701 "88.4(3)" "cb9f9ca65f8b3f00" [
    express .user .duty .provider [.«阅读理解标识管理要求»] { required := [.«Aidge»] },
    express .provider .duty .user [.«依法为生成合成内容加相应标识»] { required := [.«Aidge»] },
    express .user .ban .provider [.«删除篡改伪造隐匿标识及用于违法»] { required := [.«Aidge», .«平台已依法加标识»] },
    express .user .permission .provider [.«申请无显式标识内容»]
      { required := [.«Aidge», .«特定场景»] }] (sources := [88189])

-- 提示 · Aidge且申请无显式标识内容时，用户应阅读理解标识法规及强标
def paragraph_88875 : Clause :=
  clause 88875 "88.4(3).(a)" "580c528eb6c18068" [
    express .user .duty .provider [.«阅读理解标识法规及强标»] { required := [.«Aidge», .«申请无显式标识内容»] },
    express .user .duty .provider [.«显著标识或提示为人工智能生成合成»]
      { required := [.«Aidge», .«发布或传播该无显式标识内容»] }] (sources := [88701])

-- 虚假 · Aidge且申请无显式标识内容时，用户不得利用内容传假或违法
def paragraph_88951 : Clause :=
  clause 88951 "88.4(3).(b)" "c1de8c754c324f2f" [
    express .user .ban .provider [.«利用内容传假或违法»]
      { required := [.«Aidge», .«申请无显式标识内容»] }] (sources := [88701])

-- 后果 · Aidge且申请无显式标识内容时，用户应遵守其他法规
def paragraph_88977 : Clause :=
  clause 88977 "88.4(3).(c)" "ad4bd14fdda667cc" [
    express .user .duty .provider [.«遵守其他法规»] { required := [.«Aidge», .«申请无显式标识内容»] },
    express .user .liability .provider [.«后果及法律责任»] { required := [.«Aidge», .«未依法加显式标识致公众混淆误认»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«Aidge», .«违反本条致平台或第三方损失»] },
    express .provider .power .user [.«依法留记录并报网信等部门»]
      { required := [.«Aidge», .«编造传播虚假信息»] }] (sources := [88701])

-- 删除 · Aidge时，用户承担的责任为所上传内容
def paragraph_89134 : Clause :=
  clause 89134 "88.4(4)" "6160129130e9e330" [
    express .user .liability .provider [.«所上传内容»] { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«创建上传内容公开显示使用责任»] { required := [.«Aidge», .«法律允许»] },
    express .provider .power .user [.«删除内容»]
      { required := [.«Aidge»],
        alternatives := [.«平台认为违反法规协议政策», .«监管认为违反法规协议政策»] }] (sources := [88189])

-- 输出 · Aidge且深度合成或生成服务且享有上传内容合法知识产权，排除另有约定或法律法规另规时，用户对应的效果为享有输出知识产权
def paragraph_89262 : Clause :=
  clause 89262 "88.5" "9f84109b459f92b9" [
    express .user .effect .provider [.«享有输出知识产权»]
      { required := [.«Aidge», .«深度合成或生成服务», .«享有上传内容合法知识产权»],
        excluded := [.«另有约定», .«法律法规另规»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«Aidge»] },
    express .provider .effect .user [.«原有成分权利不转移»]
      { required := [.«Aidge»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }]

-- 下游 · Aidge且API开发或对外服务时，双方对应的效果为为中立技术不决定最终用途
def paragraph_89501 : Clause :=
  clause 89501 "88.6" "b4ced276df9cbef5" [
    express .parties .effect .provider [.«为中立技术不决定最终用途»] { required := [.«Aidge», .«API开发或对外服务»] },
    express .user .duty .provider [.«对下游负责并与终端用户约定权责管理使用», .«落实安全及生成标识»]
      { required := [.«Aidge», .«API开发或对外服务»] },
    express .user .duty .provider [.«安全评估算法备案及适用审批许可等»]
      { required := [.«Aidge», .«API开发或对外服务», .«服务有舆论属性或社会动员能力»] },
    express .user .duty .provider [.«依法取得资质»] { required := [.«Aidge», .«API开发或对外服务», .«所供服务需资质»] }]

-- 数据 · Aidge，排除履行法定义务或监管明确指令时，平台应仅依用户指示分析处理
def paragraph_89942 : Clause :=
  clause 89942 "88.7" "0124a9cdfa3c9477" [
    express .provider .duty .user [.«仅依用户指示分析处理»]
      { required := [.«Aidge»],
        excluded := [.«履行法定义务», .«监管明确指令»] },
    express .user .effect .provider [.«上传信息为业务数据并遵守相应规则»] { required := [.«Aidge»] },
    express .user .duty .provider [.«确保数据真实全面源自自身合法拥有资源并有相应权利»] { required := [.«Aidge»] },
    express .user .duty .provider [.«确保收用合法且收用及委托获充分授权»] { required := [.«Aidge», .«业务数据含个人信息»] }]

-- 受托 · Aidge时，相关主体应平台受托关联方及授权伙伴限下列方式处理业务数据
def paragraph_90234 : Clause :=
  clause 90234 "88.8" "07215c4a8e3c875b" [
    express .group .duty .user [.«平台受托关联方及授权伙伴限下列方式处理业务数据»] { required := [.«Aidge»] }]

-- 必要 · Aidge且提供服务所必需时，相关主体可为提供服务必要的处理
def paragraph_90284 : Clause :=
  clause 90284 "88.8(1)" "f5fe1409d5a5c34b" [
    express .group .permission .user [.«为提供服务必要的处理»]
      { required := [.«Aidge», .«提供服务所必需»] }] (sources := [90234])

-- 指示 · Aidge且有文件记录指示时，相关主体可依约及有记录进一步指示处理
def paragraph_90309 : Clause :=
  clause 90309 "88.8(2)" "0a94fcd1203b8869" [
    express .group .permission .user [.«依约及有记录进一步指示处理»] { required := [.«Aidge», .«有文件记录指示»] },
    express .group .ban .user [.«为自身目的处理»]
      { required := [.«Aidge», .«依约依指示处理»] }] (sources := [90234])

-- 法定 · Aidge，落实法规要求或主管部门指示时，相关主体可处理业务数据
def paragraph_90355 : Clause :=
  clause 90355 "88.8(3)" "7c49833078d5ef14" [
    express .group .permission .user [.«处理业务数据»]
      { required := [.«Aidge»],
        alternatives := [.«落实法规要求», .«主管部门指示»] }] (sources := [90234])

-- 角色 · Aidge且使用或开发供给时收集终端用户个资时，双方对应的效果为用户为处理者平台受托按指示协议或服务等目的处理
def paragraph_90388 : Clause :=
  clause 90388 "88.9" "958e0e67c2a139e7" [
    express .parties .effect .provider [.«用户为处理者平台受托按指示协议或服务等目的处理»]
      { required := [.«Aidge», .«使用或开发供给时收集终端用户个资»] },
    express .user .duty .provider [.«依法处理收用全责并另订隐私文件»]
      { required := [.«Aidge», .«使用或开发供给时收集终端用户个资»] }]

-- 创新 · 许可宾语有残缺，按输入或段首上传产生数据分别读。后句代词暂按提供方，不能据此补足创作对象或推出训练授权
def paragraph_90570 : Clause :=
  clause 90570 "88.10" "966929f691fc5ec7" [
    express .provider .effect .user [.«执行用户要求处理数据»] { required := [.«Aidge»] },
    express .provider .permission .user [.«全球非独占免费可转授使用复制处理修改分析存储展示»]
      { required := [.«Aidge», .«适用法律允许», .«符合隐私政策», .«用于本服务Agent创新», .«输入内容»] } (reading := .innovationInput),
    express .provider .permission .user [.«全球非独占免费可转授使用复制处理修改分析存储展示»]
      { required := [.«Aidge», .«适用法律允许», .«符合隐私政策», .«上传或产生的业务数据», .«用于本服务Agent创新»] } (reading := .innovationData),
    express .provider .ban .user [.«用于训练平台模型»] { required := [.«Aidge»], excluded := [.«明确授权训练»] },
    express .user .permission .provider [.«自行删除更改业务数据»] { required := [.«Aidge»] },
    express .provider .duty .user [.«按指令删除不再保留»]
      { required := [.«Aidge»],
        alternatives := [.«用户释放服务», .«用户删除数据»] },
    express .user .advice .provider [.«谨慎删除更改»] { required := [.«Aidge»] },
    express .provider .possibility .user [.«无法立即删除备份»] { required := [.«Aidge», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储个资并限处理至备份可删或匿名化»] { required := [.«Aidge», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«Aidge»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }]

-- 处置 · Aidge，发现或有理由怀疑用户或终端违法违约或发现或有理由怀疑扰乱或严重威胁服务或发现或有理由怀疑违法有害行为时，平台有权立即冻结注销报备等
def paragraph_90937 : Clause :=
  clause 90937 "88.11" "ae436768d6b4d805" [
    express .provider .power .user [.«立即冻结注销报备等»]
      { required := [.«Aidge»],
        alternatives := [.«发现或有理由怀疑用户或终端违法违约», .«发现或有理由怀疑扰乱或严重威胁服务», .«发现或有理由怀疑违法有害行为»] },
    express .provider .power .user [.«追偿全部损失»] { required := [.«Aidge», .«因此致平台损失»] },
    express .user .duty .provider [.«积极举证回应等使平台伙伴免责或尽快脱困»]
      { required := [.«Aidge», .«违反条款侵权导致平台或伙伴遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«名誉财产等直接间接全部损失»] { required := [.«Aidge», .«因此致平台或伙伴损失»] }]

-- 代理 · Aidge且使用Agent时，平台可能自主规划多步并调用集成工具及三方服务
def paragraph_91316 : Clause :=
  clause 91316 "88.12.1" "85ec5755ad219769" [
    express .provider .possibility .user [.«自主规划多步并调用集成工具及三方服务»]
      { required := [.«Aidge», .«使用Agent»] }]

-- 创建 · Aidge且功能页面支持时，用户可使用已有自建或接入本地代理
def paragraph_91465 : Clause :=
  clause 91465 "88.12.2" "3d4f2ca7c745d07e" [
    express .user .permission .provider [.«使用已有自建或接入本地代理»] { required := [.«Aidge», .«功能页面支持»] },
    express .user .permission .provider [.«将自建代理限个人»] { required := [.«Aidge», .«自建代理»] },
    express .user .permission .provider [.«发布到企业空间供成员互动»]
      { required := [.«Aidge», .«自建代理», .«符合协议»] },
    express .user .duty .provider [.«创建发布分发操作使用全程合法»] { required := [.«Aidge»] },
    express .provider .power .user [.«不预告独立警示限制停连停服追责等»] { required := [.«Aidge», .«认为违法或违约»] },
    express .provider .disclaimer .user [.«上述处置责任»]
      { required := [.«Aidge», .«认为违法或违约»] }]
    (needs := ["实际功能页面"])

-- 通知 · Aidge时，双方对应的效果为自建代理访问或使用人均为最终用户
def paragraph_91765 : Clause :=
  clause 91765 "88.12.3" "75757f7e80213952" [
    express .parties .effect .provider [.«自建代理访问或使用人均为最终用户»] { required := [.«Aidge»] },
    express .user .duty .provider [.«依法通知并获同意»] { required := [.«Aidge», .«自建代理有最终用户»] },
    express .user .duty .provider [.«收用前明确通知并获必要同意»] { required := [.«Aidge», .«将收用最终用户信息»] }]

-- 偏差 · Aidge且使用Agent时，平台可能同令异果或有障碍尝试未经明示的替代路径
def paragraph_91883 : Clause :=
  clause 91883 "88.12.4" "bf3d41a81154097b" [
    express .provider .possibility .user [.«同令异果或有障碍尝试未经明示的替代路径»]
      { required := [.«Aidge», .«使用Agent»] },
    express .user .advice .provider [.«明示禁止或收紧授权»] { required := [.«Aidge», .«不希望替代执行»] },
    express .provider .possibility .user [.«外部接口等致失败或结果差异»] { required := [.«Aidge», .«使用Agent»] }]

-- 归责 · Aidge且直接发指令并授权执行时，用户对应的效果为视为本人发起并授权
def paragraph_92098 : Clause :=
  clause 92098 "88.12.5" "a462873e8ea13142" [
    express .user .effect .provider [.«视为本人发起并授权»] { required := [.«Aidge», .«直接发指令并授权执行»] },
    express .provider .effect .user [.«按指令自主规划决策操作»] { required := [.«Aidge», .«直接发指令并授权执行»] },
    express .user .liability .provider [.«登录浏览读写运营发信等法律后果»] { required := [.«Aidge», .«基于授权的操作»] },
    express .user .advice .provider [.«谨慎操作»] { required := [.«Aidge»] }]

-- 暂停 · Aidge且通过代理执行重要操作时，平台对应的效果为自动暂停任务
def paragraph_92269 : Clause :=
  clause 92269 "88.12.6" "fe35f9c5003b8880" [
    express .provider .effect .user [.«自动暂停任务»] { required := [.«Aidge», .«通过代理执行重要操作»] },
    express .user .effect .provider [.«需额外确认»] { required := [.«Aidge», .«通过代理执行重要操作»] },
    express .user .duty .provider [.«及时终止任务»] { required := [.«Aidge», .«通过代理执行重要操作», .«发现执行错误»] }]

-- 资金 · Aidge，资金转移或支付含订阅扣费或虚拟资产交易转移时，双方对应的效果为属重要操作
def paragraph_92362 : Clause :=
  clause 92362 "88.12.6(1)" "5ffe68e36c21809d" [
    express .parties .effect .provider [.«属重要操作»]
      { required := [.«Aidge»],
        alternatives := [.«资金转移», .«支付含订阅扣费», .«虚拟资产交易转移»] }] (sources := [92269])

-- 身份 · Aidge，身份认证含登录或授权同意或协议确认时，双方对应的效果为属重要操作
def paragraph_92445 : Clause :=
  clause 92445 "88.12.6(2)" "c2b696e45ec601de" [
    express .parties .effect .provider [.«属重要操作»]
      { required := [.«Aidge»],
        alternatives := [.«身份认证含登录», .«授权同意或协议确认»] }] (sources := [92269])

-- 账号 · Aidge，注册注销或永久删除或修改密码密保等核心设置时，双方对应的效果为属重要操作
def paragraph_92531 : Clause :=
  clause 92531 "88.12.6(3)" "1019f321fb15889e" [
    express .parties .effect .provider [.«属重要操作»]
      { required := [.«Aidge»],
        alternatives := [.«注册注销或永久删除», .«修改密码密保等核心设置»] }] (sources := [92269])

-- 店铺 · Aidge且店铺商品投流等执行操作时，双方对应的效果为属重要操作
def paragraph_92582 : Clause :=
  clause 92582 "88.12.6(4)" "2117a772cb23ca04" [
    express .parties .effect .provider [.«属重要操作»]
      { required := [.«Aidge», .«店铺商品投流等执行操作»] }] (sources := [92269])

-- 手动 · Aidge且暂停要求手动输入点击确认时，用户应核对意图金额范围及风险
def paragraph_92624 : Clause :=
  clause 92624 "88.12.6@92624" "dbdf7656546c8c0a" [
    express .user .duty .provider [.«核对意图金额范围及风险»] { required := [.«Aidge», .«暂停要求手动输入点击确认»] },
    express .user .effect .provider [.«视为本人真实意思表示»]
      { required := [.«Aidge», .«已手动确认»] }] (sources := [92269])

-- 偏差 · Aidge时，平台无须保证完全理解本人或授权外部代理指令及执行符合预期
def paragraph_92714 : Clause :=
  clause 92714 "88.12.7" "b0033ba4a93b5269" [
    express .provider .noDuty .user [.«保证完全理解本人或授权外部代理指令及执行符合预期»] { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«执行失败或非预期结果赔偿责任»]
      { required := [.«Aidge», .«歧义理解偏差接口变更等所致»],
        excluded := [.«平台重大过错»] }]

-- 三方 · 第三方代理技能模型及本地云端非本方服务由各第三方提供
def paragraph_92865 : Clause :=
  clause 92865 "88.13.1" "d0fece2f1fef7826" [] (reason := "第三方代理技能模型及本地云端非本方服务由各第三方提供")

-- 凭据 · Aidge且使用第三方服务时，用户应确保合法注册充分授权资质并妥存第三方凭据
def paragraph_92966 : Clause :=
  clause 92966 "88.13.1(1)" "4bb42060ecc20643" [
    express .user .duty .provider [.«确保合法注册充分授权资质并妥存第三方凭据»] { required := [.«Aidge», .«使用第三方服务»] },
    express .user .liability .provider [.«安全问题»]
      { required := [.«Aidge», .«保管不善所致»] }] (sources := [92865])

-- 技能 · Aidge且引入三方插件技能时，用户应完成代码安全来源权限及风险审查
def paragraph_93073 : Clause :=
  clause 93073 "88.13.1(2)" "f9e5dce9c88e7b44" [
    express .user .duty .provider [.«完成代码安全来源权限及风险审查»] { required := [.«Aidge», .«引入三方插件技能»] },
    express .user .liability .provider [.«安装启用授权使用三方插件技能脚本损失»]
      { required := [.«Aidge»] }] (sources := [92865])

-- 条件 · Aidge且使用第三方服务时，用户应遵守第三方附加条件
def paragraph_93213 : Clause :=
  clause 93213 "88.13.1(3)" "a0745fb3929476ce" [
    express .user .duty .external [.«遵守第三方附加条件»] { required := [.«Aidge», .«使用第三方服务»] },
    express .external .possibility .user [.«限制阻断或处罚自动操作»]
      { required := [.«Aidge»],
        alternatives := [.«违反第三方规则», .«第三方检出且不允许自动操作»] },
    express .provider .disclaimer .user [.«第三方处置后果»] { required := [.«Aidge»] },
    express .user .liability .provider [.«处罚责任损失»]
      { required := [.«Aidge», .«遭第三方处罚»] }] (sources := [92865])
    (needs := ["第三方相关附加条款"])

-- 共享 · Aidge且使用第三方服务时，平台可能为使用向第三方供应商共享用户内容
def paragraph_93487 : Clause :=
  clause 93487 "88.13.1(4)" "552c9d823883a53a" [
    express .provider .possibility .user [.«为使用向第三方供应商共享用户内容»]
      { required := [.«Aidge», .«使用第三方服务»] },
    express .external .possibility .user [.«收用披露处理数据含个人数据»] { required := [.«Aidge», .«使用第三方服务»] },
    express .user .duty .provider [.«确保必要授权并授予所需操作及数据访问许可»]
      { required := [.«Aidge», .«使用第三方服务»] }] (sources := [92865])
    (needs := ["第三方隐私及适用政策"])

-- 接入 · Aidge时，平台对应的效果为仅基础技术接入
def paragraph_93654 : Clause :=
  clause 93654 "88.13.1(5)" "a6b5af7da8437ab7" [
    express .provider .effect .user [.«仅基础技术接入»] { required := [.«Aidge»] },
    express .provider .noDuty .user [.«保证第三方可用准确合法稳定安全», .«预筛监控审查编辑三方输出»]
      { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«使用第三方服务后果»] { required := [.«Aidge»] },
    express .user .duty .provider [.«确保自行接入来源合法内容场景合规»] { required := [.«Aidge»] },
    express .user .liability .provider [.«自处纠纷索赔处罚第三人损失及相应责任»]
      { required := [.«Aidge», .«自行接入或使用致争议损失»] },
    express .user .duty .provider [.«赔偿平台»]
      { required := [.«Aidge», .«自配致损»] }] (sources := [92865])

-- 内容 · 以下三项是删除限制访问的选择事由
def paragraph_93919 : Clause :=
  clause 93919 "88.13.2" "54a07170745f6f00" [] (reason := "以下三项是删除限制访问的选择事由")

-- 权利 · Aidge且发现第三方内容侵权时，双方对应的效果为第三方内容处置事由
def paragraph_93946 : Clause :=
  clause 93946 "88.13.2.(i)" "79d480cc83a6e065" [
    express .parties .effect .provider [.«第三方内容处置事由»]
      { required := [.«Aidge», .«发现第三方内容侵权»] }] (sources := [93919])

-- 违规 · Aidge且发现第三方内容违反条款时，双方对应的效果为第三方内容处置事由
def paragraph_93958 : Clause :=
  clause 93958 "88.13.2.(ii)" "cb892b37dcb6da2d" [
    express .parties .effect .provider [.«第三方内容处置事由»]
      { required := [.«Aidge», .«发现第三方内容违反条款»] }] (sources := [93919])

-- 损害 · Aidge，发现第三方内容侵权或发现第三方内容违反条款或发现第三方内容可能损害平台用户或第三方时，平台有权删除内容或部分全部限访
def paragraph_93970 : Clause :=
  clause 93970 "88.13.2.(iii)" "49046f48f33e3f49" [
    express .provider .power .user [.«删除内容或部分全部限访»]
      { required := [.«Aidge»],
        alternatives := [.«发现第三方内容侵权», .«发现第三方内容违反条款», .«发现第三方内容可能损害平台用户或第三方»] }] (sources := [93919, 93946, 93958])

-- 源码 · Aidge时，用户对应的效果为本协议不授通过反编译等访问使用编译解释源码的权利
def paragraph_94029 : Clause :=
  clause 94029 "88.13.3" "7bb41a58ec02e350" [
    express .user .effect .provider [.«本协议不授通过反编译等访问使用编译解释源码的权利»] { required := [.«Aidge»] }]

-- 开源 · Aidge时，用户不得以可能使产品全部或部分受开源许可约束的方式使用部署
def paragraph_94103 : Clause :=
  clause 94103 "88.13.4" "bb5d899ebaaba10a" [
    express .user .ban .provider [.«以可能使产品全部或部分受开源许可约束的方式使用部署»]
      { required := [.«Aidge»] }]
    (needs := ["相应开源许可"])

-- 披露 · Aidge且以源码披露或分发为条件时，双方对应的效果为属所列开源约束例
def paragraph_94201 : Clause :=
  clause 94201 "88.13.4.(i)" "a4f0e0dc4a350f94" [
    express .parties .effect .provider [.«属所列开源约束例»]
      { required := [.«Aidge», .«以源码披露或分发为条件»] }] (sources := [94103])

-- 衍生 · Aidge且以许可制作衍生作品为条件时，双方对应的效果为属所列开源约束例
def paragraph_94217 : Clause :=
  clause 94217 "88.13.4.(ii)" "36944b3512be1422" [
    express .parties .effect .provider [.«属所列开源约束例»]
      { required := [.«Aidge», .«以许可制作衍生作品为条件»] }] (sources := [94103])

-- 分发 · Aidge且以允许免费再分发为条件时，双方对应的效果为属所列开源约束例
def paragraph_94236 : Clause :=
  clause 94236 "88.13.4.(iii)" "e9ccb6558b271323" [
    express .parties .effect .provider [.«属所列开源约束例»]
      { required := [.«Aidge», .«以允许免费再分发为条件»] }] (sources := [94103])

-- 软件 · Aidge且附独立第三方软件时，双方对应的效果为独立非必需软件适用随附许可
def paragraph_94250 : Clause :=
  clause 94250 "88.13.5" "f899196df05b83bd" [
    express .parties .effect .provider [.«独立非必需软件适用随附许可»] { required := [.«Aidge», .«附独立第三方软件»] },
    express .user .possibility .provider [.«无法安装或使用第三方软件»]
      { required := [.«Aidge»],
        excluded := [.«接受相应许可»] },
    express .provider .noDuty .user [.«保证第三方软件合法安全准确»] { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«第三方软件引发损害»]
      { required := [.«Aidge»] }]
    (needs := ["随附第三方软件许可"])

-- 空间 · Aidge时，用户可代表企业购买功能邀请成员共享配置协作
def paragraph_94427 : Clause :=
  clause 94427 "88.14.1" "dcaa3d959b1e941a" [
    express .user .permission .provider [.«代表企业购买功能邀请成员共享配置协作»] { required := [.«Aidge»] },
    express .user .effect .provider [.«声明确已开通且获授权»] { required := [.«Aidge», .«购买并邀请成员»] },
    express .user .liability .provider [.«受邀者全部活动费用及数据合规不论有无授权»]
      { required := [.«Aidge», .«购买并邀请成员»] },
    express .user .duty .provider [.«确保个资披露处理具备权利同意通知及承担空间费»]
      { required := [.«Aidge», .«购买并邀请成员»] },
    express .user .effect .provider [.«同意向管理员披露账号活动并接受暂停限制配额等»]
      { required := [.«Aidge», .«应邀加入企业空间»] },
    express .user .liability .provider [.«与管理员连带担责»] { required := [.«Aidge», .«应邀加入企业空间»] },
    express .user .possibility .provider [.«合同权受限不影响法定权»] { required := [.«Aidge», .«应邀加入企业空间»] }]

-- 成员 · “有权独自负责”按专属权限与告知义务分读
def paragraph_94767 : Clause :=
  clause 94767 "88.14.2" "b634b55b7d9b6605" [
    express .user .duty .provider [.«按管理员授权规范使用»] { required := [.«Aidge», .«空间成员»] },
    express .provider .power .user [.«依空间指示删除或转移身份相关内容»]
      { required := [.«Aidge», .«丧失成员资格», .«空间已指示»] },
    express .administrator .power .user [.«说明用户政策及影响服务数据设置»]
      { required := [.«Aidge», .«空间管理员»] } (reading := .spaceNoticePower),
    express .administrator .duty .user [.«说明用户政策及影响服务数据设置»]
      { required := [.«Aidge», .«空间管理员»] } (reading := .spaceNoticeDuty),
    express .provider .disclaimer .user [.«该告知责任»] { required := [.«Aidge»] }]

-- 监督 · Aidge且空间管理员时，管理员应管理账号权限席位及合理监督
def paragraph_94956 : Clause :=
  clause 94956 "88.14.3" "55fe2315ced12740" [
    express .administrator .duty .provider [.«管理账号权限席位及合理监督»] { required := [.«Aidge», .«空间管理员»] },
    express .administrator .liability .provider [.«授权范围内管理责任»]
      { required := [.«Aidge», .«成员在授权内活动»] },
    express .provider .power .user [.«单独处置或整体限制»] { required := [.«Aidge», .«成员违规»] },
    express .provider .effort .user [.«合理期内提前通知»] { required := [.«Aidge», .«因成员违规处置»] }]

-- 信息 · Aidge且为提供企业空间时，平台可能收集用户名邮箱及使用产生等必要数据
def paragraph_95115 : Clause :=
  clause 95115 "88.14.4" "64ef53d3eb661502" [
    express .provider .possibility .user [.«收集用户名邮箱及使用产生等必要数据»]
      { required := [.«Aidge», .«为提供企业空间»] },
    express .parties .effect .provider [.«空间账号方为个人信息处理者»] { required := [.«Aidge»] }]

-- 基础 · Aidge且空间个资处理者时，用户应确保收用有明确同意等合法基础
def paragraph_95216 : Clause :=
  clause 95216 "88.14.4.(a)" "b20f66d9eb57138a" [
    express .user .duty .provider [.«确保收用有明确同意等合法基础»]
      { required := [.«Aidge», .«空间个资处理者»] }] (sources := [95115])

-- 告知 · Aidge且空间个资处理者时，用户应告知成员收集范围目的使用方式
def paragraph_95252 : Clause :=
  clause 95252 "88.14.4.(b)" "402b9c426670469e" [
    express .user .duty .otherUser [.«告知成员收集范围目的使用方式»]
      { required := [.«Aidge», .«空间个资处理者»] }] (sources := [95115])

-- 权利 · Aidge且空间个资处理者时，用户应采取安全措施防泄漏毁损丢失
def paragraph_95278 : Clause :=
  clause 95278 "88.14.4.(c)" "cfa59deb830ed093" [
    express .user .duty .provider [.«采取安全措施防泄漏毁损丢失»] { required := [.«Aidge», .«空间个资处理者»] },
    express .otherUser .claim .user [.«向处理者请求查阅更正删除»] { required := [.«Aidge», .«空间成员»] },
    express .user .duty .otherUser [.«合理期限响应配合»]
      { required := [.«Aidge», .«空间个资处理者», .«成员行权»] }] (sources := [95115])

-- 授权 · Aidge且空间个资处理者时，用户应取必要充分授权确保平台处理不侵权不新增责任
def paragraph_95356 : Clause :=
  clause 95356 "88.14.4.(d)" "4e1b9afb492bfcb8" [
    express .user .duty .provider [.«取必要充分授权确保平台处理不侵权不新增责任»] { required := [.«Aidge», .«空间个资处理者»] },
    express .user .liability .provider [.«全部赔偿»]
      { required := [.«Aidge»],
        alternatives := [.«违反个保法规致损», .«未得成员有效授权致损»] }] (sources := [95115])

-- 争议 · Aidge且成员间争议时，用户应与成员协商自担责任
def paragraph_95502 : Clause :=
  clause 95502 "88.14.5" "21421056ef7a1821" [
    express .user .duty .provider [.«与成员协商自担责任»] { required := [.«Aidge», .«成员间争议»] },
    express .user .duty .provider [.«赔偿平台»] { required := [.«Aidge», .«成员争议致平台损失»] }]

-- 访问 · Aidge，订购账号欠费或订购账号过期或订购账号退订或订购账号删除或注销时，平台有权暂停停止空间服务及成员访问
def paragraph_95610 : Clause :=
  clause 95610 "88.14.6" "a139fa386af3fc94" [
    express .provider .power .user [.«暂停停止空间服务及成员访问»]
      { required := [.«Aidge»],
        alternatives := [.«订购账号欠费», .«订购账号过期», .«订购账号退订», .«订购账号删除或注销»] },
    express .user .duty .provider [.«终止前处理费用结算和争议»] { required := [.«Aidge»] },
    express .user .liability .provider [.«中断费用损失»] { required := [.«Aidge», .«未及时处理所致»] }]

-- 依赖 · Aidge时，平台无须保证生成内容合规准确完整
def paragraph_95730 : Clause :=
  clause 95730 "88.15" "8b30e224623ea78a" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»] { required := [.«Aidge»] },
    express .provider .effect .user [.«生成不代表平台观点且可能近似»] { required := [.«Aidge»] },
    express .user .advice .provider [.«避免依赖并在商用前评估侵权风险»] { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«依赖致用户及下游损害»] { required := [.«Aidge»] },
    express .user .duty .provider [.«确保输入输出合法»] { required := [.«Aidge»] },
    express .user .liability .provider [.«自担输入输出后果»] { required := [.«Aidge»] },
    express .user .duty .provider [.«赔偿平台及关联方»] { required := [.«Aidge», .«因此造成损失»] },
    express .user .effect .provider [.«放弃向平台和其他客户提出相似索赔»] { required := [.«Aidge», .«其他客户取得近似内容»] }]

-- 移动 · 订购或使用AgenticMobile时，用户应阅读理解同意服务协议与SDK隐私政策
def paragraph_96133 : Clause :=
  clause 96133 "89.1" "8c37b9141339eff1" [
    express .user .duty .provider [.«阅读理解同意服务协议与SDK隐私政策»]
      { required := [.«订购或使用AgenticMobile»] }]
    (needs := ["AgenticMobile服务协议", "MobileAgentSDK隐私政策"])

-- 主体 · 无人零售货柜订单识别时，双方对应的效果为通义云启杭州提供服务
def paragraph_96247 : Clause :=
  clause 96247 "90.1" "f67ab794e7418ff8" [
    express .parties .effect .provider [.«通义云启杭州提供服务»] { required := [.«无人零售货柜订单识别»] }]

-- 集成 · 无人零售货柜订单识别时，用户可通过API等调用并按预期集成向内外终端用户供给
def paragraph_96319 : Clause :=
  clause 96319 "90.2" "00c597c24f7c6e42" [
    express .user .permission .provider [.«通过API等调用并按预期集成向内外终端用户供给»]
      { required := [.«无人零售货柜订单识别»] }]

-- 许可 · 无人零售货柜订单识别且已订购且许可期内，内部使用或自有产品内供最终用户调用时，用户可从开通起限期非排他使用
def paragraph_96461 : Clause :=
  clause 96461 "90.3" "01ff37690078dacd" [
    express .user .permission .provider [.«从开通起限期非排他使用»]
      { required := [.«无人零售货柜订单识别», .«已订购», .«许可期内»],
        alternatives := [.«内部使用», .«自有产品内供最终用户调用»] },
    express .user .ban .provider [.«转让分许可转许可», .«向第三方单独提供含销售转租出借等»] { required := [.«无人零售货柜订单识别»] }]

-- 技术 · 无人零售货柜订单识别时，双方对应的效果为仅中立基础技术不决定最终用途
def paragraph_96639 : Clause :=
  clause 96639 "90.4" "376b6ad3a4e07ce6" [
    express .parties .effect .provider [.«仅中立基础技术不决定最终用途»] { required := [.«无人零售货柜订单识别»] },
    express .user .duty .provider [.«对下游负责并与终端用户约定权责管理使用»]
      { required := [.«无人零售货柜订单识别», .«下游提供运营者»] }]

-- 应用 · 无人零售货柜订单识别，自行开发应用或对外提供服务时，用户应合规含落实网络安全及个人信息保护
def paragraph_96783 : Clause :=
  clause 96783 "90.5" "11f0e065a29823ff" [
    express .user .duty .provider [.«合规含落实网络安全及个人信息保护»]
      { required := [.«无人零售货柜订单识别»],
        alternatives := [.«自行开发应用», .«对外提供服务»] },
    express .user .duty .provider [.«依法取得资质»] { required := [.«无人零售货柜订单识别», .«所供服务需资质»] }]

-- 来源 · 无人零售货柜订单识别时，用户应确保数据真实全面源自自身合法拥有资源并有相应权利
def paragraph_96950 : Clause :=
  clause 96950 "90.6" "6bb2ef2fa67fbf9f" [
    express .user .duty .provider [.«确保数据真实全面源自自身合法拥有资源并有相应权利»] { required := [.«无人零售货柜订单识别»] }]

-- 处理 · 无人零售货柜订单识别时，平台应依指示处理业务数据
def paragraph_97059 : Clause :=
  clause 97059 "90.7" "ac9c712bcbc1bfb0" [
    express .provider .duty .user [.«依指示处理业务数据»] { required := [.«无人零售货柜订单识别»] },
    express .provider .ban .user [.«用于服务外目的»]
      { required := [.«无人零售货柜订单识别»],
        excluded := [.«法律法规另规»] },
    express .group .duty .user [.«平台及受托授权伙伴限下列方式处理»] { required := [.«无人零售货柜订单识别»] }]

-- 必要 · 无人零售货柜订单识别且提供服务所必需时，相关主体可为提供服务必要的处理
def paragraph_97169 : Clause :=
  clause 97169 "90.7(1)" "91f9cedeba40e373" [
    express .group .permission .user [.«为提供服务必要的处理»]
      { required := [.«无人零售货柜订单识别», .«提供服务所必需»] }] (sources := [97059])

-- 指示 · 无人零售货柜订单识别且有文件记录指示时，相关主体可依约及有记录进一步指示处理
def paragraph_97193 : Clause :=
  clause 97193 "90.7(2)" "20a7292715d4cdeb" [
    express .group .permission .user [.«依约及有记录进一步指示处理»] { required := [.«无人零售货柜订单识别», .«有文件记录指示»] },
    express .group .ban .user [.«为自身目的处理»]
      { required := [.«无人零售货柜订单识别», .«依约依指示处理»] }] (sources := [97059])

-- 法定 · 无人零售货柜订单识别，落实法规要求或主管部门指示时，相关主体可处理业务数据
def paragraph_97238 : Clause :=
  clause 97238 "90.7(3)" "7c49833078d5ef14" [
    express .group .permission .user [.«处理业务数据»]
      { required := [.«无人零售货柜订单识别»],
        alternatives := [.«落实法规要求», .«主管部门指示»] }] (sources := [97059])

-- 删除 · 无人零售货柜订单识别时，用户可自行删除更改业务数据
def paragraph_97271 : Clause :=
  clause 97271 "90.8" "110f1198a95adb6c" [
    express .user .permission .provider [.«自行删除更改业务数据»] { required := [.«无人零售货柜订单识别»] },
    express .provider .duty .user [.«按指令删除不再保留»]
      { required := [.«无人零售货柜订单识别»],
        alternatives := [.«用户释放服务», .«用户删除数据»] },
    express .user .advice .provider [.«谨慎删除更改»] { required := [.«无人零售货柜订单识别»] },
    express .provider .possibility .user [.«无法立即删除备份»]
      { required := [.«无人零售货柜订单识别», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储个资并限处理至备份可删或匿名化»]
      { required := [.«无人零售货柜订单识别», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«无人零售货柜订单识别»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }]

-- 角色 · 无人零售货柜订单识别且开发供给产品服务并收集终端用户个资时，双方对应的效果为用户为处理者平台受托按指示协议或服务等目的处理
def paragraph_97478 : Clause :=
  clause 97478 "90.9" "6b8a1a907523afe7" [
    express .parties .effect .provider [.«用户为处理者平台受托按指示协议或服务等目的处理»]
      { required := [.«无人零售货柜订单识别», .«开发供给产品服务并收集终端用户个资»] },
    express .user .duty .provider [.«依法处理收用全责并另订隐私文件»]
      { required := [.«无人零售货柜订单识别», .«开发供给产品服务并收集终端用户个资»] }]

-- 权属 · 无人零售货柜订单识别，排除违反法规或协议另约时，双方对应的效果为业务数据及输出权归用户或原始权利人
def paragraph_97653 : Clause :=
  clause 97653 "90.10" "cac6aaa79c22e66c" [
    express .parties .effect .provider [.«业务数据及输出权归用户或原始权利人»]
      { required := [.«无人零售货柜订单识别»],
        excluded := [.«违反法规», .«协议另约»] },
    express .provider .effect .user [.«原有成分权利不转移»]
      { required := [.«无人零售货柜订单识别»],
        alternatives := [.«输入含平台权益成分», .«输出含平台权益成分»] }]

-- 处置 · 无人零售货柜订单识别，用户或最终用户违法违约或访问使用扰乱或严重威胁服务时，平台有权无需通知独立警示限用暂停删除锁号等
def paragraph_97795 : Clause :=
  clause 97795 "90.11" "50867a93b9fec4c6" [
    express .provider .power .user [.«无需通知独立警示限用暂停删除锁号等»]
      { required := [.«无人零售货柜订单识别»],
        alternatives := [.«用户或最终用户违法违约», .«访问使用扰乱或严重威胁服务»] },
    express .user .liability .provider [.«终端引发安全舆情风险及滥用传播不当利用责任»] { required := [.«无人零售货柜订单识别»] },
    express .user .duty .provider [.«承担相应责任»] { required := [.«无人零售货柜订单识别», .«因此致平台损失»] }]

-- 结算 · 无人零售货柜订单识别时，平台无须保证全部情形安全可靠可用稳定输出
def paragraph_98027 : Clause :=
  clause 98027 "90.12" "0628ef0203c61694" [
    express .provider .noDuty .user [.«保证全部情形安全可靠可用稳定输出»] { required := [.«无人零售货柜订单识别»] },
    express .parties .effect .provider [.«输出仅供参考»] { required := [.«无人零售货柜订单识别»] },
    express .user .duty .provider [.«负责最终结算决策»] { required := [.«无人零售货柜订单识别»] },
    express .user .duty .provider [.«作为责任方自行处理»] { required := [.«无人零售货柜订单识别», .«识别不准引发结算争议»] }]

-- 主体 · 睿译宝时，双方对应的效果为通义云启杭州提供服务
def paragraph_98172 : Clause :=
  clause 98172 "91.1" "63c001f608d273f1" [
    express .parties .effect .provider [.«通义云启杭州提供服务»] { required := [.«睿译宝»] }]

-- 规格 · 睿译宝时，用户可依文档选择极致或Auto等版本
def paragraph_98227 : Clause :=
  clause 98227 "91.2" "a1296999d51e7bd2" [
    express .user .permission .provider [.«依文档选择极致或Auto等版本»] { required := [.«睿译宝»] },
    express .provider .power .user [.«合理调服务内容功能规格»] { required := [.«睿译宝», .«业务发展需要»] },
    express .provider .duty .user [.«提前公告或站内等告知»]
      { required := [.«睿译宝», .«调整服务内容功能规格»] }]
    (needs := ["产品文档"])

-- 数据 · 睿译宝时，双方对应的效果为输入输出等为业务数据
def paragraph_98341 : Clause :=
  clause 98341 "91.3" "735ee92b41e401ea" [
    express .parties .effect .provider [.«输入输出等为业务数据»] { required := [.«睿译宝»] },
    express .provider .duty .user [.«遵守业务数据条款»] { required := [.«睿译宝»] }]

-- 内容 · 睿译宝时，用户应确保来源合法内容合规不侵权
def paragraph_98456 : Clause :=
  clause 98456 "91.3(1)" "928bc85736a43142" [
    express .user .duty .provider [.«确保来源合法内容合规不侵权»] { required := [.«睿译宝»] },
    express .provider .power .user [.«合规审核输入及生成结果»] { required := [.«睿译宝»] },
    express .user .liability .provider [.«账号一切行为及数据争议索赔处罚»] { required := [.«睿译宝»] },
    express .provider .power .user [.«拒供或限制»]
      { required := [.«睿译宝», .«输入涉嫌违规违约»] }] (sources := [98341])

-- 个资 · 睿译宝且涉及个人信息时，用户应确保同意等合法依据不超范围并采取必要安全措施
def paragraph_98631 : Clause :=
  clause 98631 "91.3(2)" "411733527379eae2" [
    express .user .duty .provider [.«确保同意等合法依据不超范围并采取必要安全措施»] { required := [.«睿译宝», .«涉及个人信息»] },
    express .provider .power .user [.«经功能实现授权确认»] { required := [.«睿译宝», .«涉及个人信息»] },
    express .provider .possibility .user [.«功能无法实现或受限»] { required := [.«睿译宝», .«个人拒绝授权»] },
    express .user .liability .provider [.«自担服务限制»]
      { required := [.«睿译宝», .«个人拒绝授权»] }] (sources := [98341])

-- 视频 · 睿译宝且使用视频翻译上传生成或存储时，平台对应的效果为默认存储三个月超期自动清理不可恢复
def paragraph_98785 : Clause :=
  clause 98785 "91.3(3)" "c949f2422dc1e36e" [
    express .provider .effect .user [.«默认存储三个月超期自动清理不可恢复»]
      { required := [.«睿译宝», .«使用视频翻译上传生成或存储»] },
    express .user .advice .provider [.«存期届满前自行备份»] { required := [.«睿译宝», .«使用视频翻译上传生成或存储»] },
    express .user .permission .provider [.«主动请求删除»] { required := [.«睿译宝», .«使用视频翻译上传生成或存储»] },
    express .provider .duty .user [.«二十四小时内清理»]
      { required := [.«睿译宝», .«使用视频翻译上传生成或存储», .«收到删除请求»] }] (sources := [98341])

-- 出境 · 睿译宝且极致版时，平台可能业务数据传至中国境外
def paragraph_98903 : Clause :=
  clause 98903 "91.4" "ca73e406917b0031" [
    express .provider .possibility .user [.«业务数据传至中国境外»] { required := [.«睿译宝», .«极致版»] },
    express .user .advice .provider [.«提交前自行匿名化»] { required := [.«睿译宝», .«极致版»] },
    express .provider .effect .user [.«扫描过滤减少可识别个资传输其他业务数据仍跨境»] { required := [.«睿译宝», .«极致版»] },
    express .provider .duty .user [.«依法采取传输及访问安全措施»] { required := [.«睿译宝», .«极致版»] },
    express .user .advice .provider [.«选择Auto等不跨境版本»]
      { required := [.«睿译宝»],
        excluded := [.«接受业务数据出境»] }]

-- 输出 · 睿译宝且享有上传内容合法知识产权，排除另有约定或法律法规另规时，用户对应的效果为享有输出知识产权
def paragraph_99160 : Clause :=
  clause 99160 "91.5" "746e1b1e1fc0f90a" [
    express .user .effect .provider [.«享有输出知识产权»]
      { required := [.«睿译宝», .«享有上传内容合法知识产权»],
        excluded := [.«另有约定», .«法律法规另规»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«睿译宝»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«睿译宝»] }]

-- 商用 · 睿译宝时，用户被建议商用前充分评估侵权风险
def paragraph_99268 : Clause :=
  clause 99268 "91.6" "c5593f4f1c6df1cc" [
    express .user .advice .provider [.«商用前充分评估侵权风险»] { required := [.«睿译宝»] },
    express .provider .disclaimer .user [.«因使用产生的纠纷»] { required := [.«睿译宝»] }]

-- 核验 · 睿译宝时，平台无须保证生成内容合规准确完整
def paragraph_99373 : Clause :=
  clause 99373 "91.7" "9617258312a68ca8" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»] { required := [.«睿译宝»] },
    express .provider .effect .user [.«输出不代表平台观点»] { required := [.«睿译宝»] },
    express .user .advice .provider [.«慎判不过度依赖»] { required := [.«睿译宝»] },
    express .provider .disclaimer .user [.«因依赖造成损失»] { required := [.«睿译宝»] },
    express .user .advice .provider [.«人工核验»] { required := [.«睿译宝», .«重要场景»] }]

-- 处置 · 睿译宝，制作复制发布传播有害虚假信息或实施协助电信网络诈骗或其他违反法规时，平台有权立即冻结注销报备等
def paragraph_99505 : Clause :=
  clause 99505 "91.8" "186d8094b7060789" [
    express .provider .power .user [.«立即冻结注销报备等»]
      { required := [.«睿译宝»],
        alternatives := [.«制作复制发布传播有害虚假信息», .«实施协助电信网络诈骗», .«其他违反法规»] },
    express .provider .power .user [.«追偿»] { required := [.«睿译宝», .«列举行为造成损失»] }]

-- 虚假 · 睿译宝且制作复制发布传播有害虚假信息时，双方对应的效果为属可立即处置事由
def paragraph_99568 : Clause :=
  clause 99568 "91.8(1)" "17705c9ba8106fb8" [
    express .parties .effect .provider [.«属可立即处置事由»]
      { required := [.«睿译宝», .«制作复制发布传播有害虚假信息»] }] (sources := [99505])

-- 欺诈 · 睿译宝且实施协助电信网络诈骗时，双方对应的效果为属可立即处置事由
def paragraph_99589 : Clause :=
  clause 99589 "91.8(2)" "ae9c6facd498aae0" [
    express .parties .effect .provider [.«属可立即处置事由»]
      { required := [.«睿译宝», .«实施协助电信网络诈骗»] }] (sources := [99505])

-- 违法 · 睿译宝且其他违反法规时，双方对应的效果为属可立即处置事由
def paragraph_99604 : Clause :=
  clause 99604 "91.8(3)" "7cc4768bd47b317c" [
    express .parties .effect .provider [.«属可立即处置事由»]
      { required := [.«睿译宝», .«其他违反法规»] }] (sources := [99505])

-- 定义 · 上传或仓库联动静态及软件成分分析，提供安全辅助
def paragraph_99644 : Clause :=
  clause 99644 "@99644" "bd7143f0b2c7b0c9" [] (reason := "上传或仓库联动静态及软件成分分析，提供安全辅助")

-- 参考 · 代码安全时，双方对应的效果为扫描仅作参考
def paragraph_99761 : Clause :=
  clause 99761 "@99761" "a5437456777e5216" [
    express .parties .effect .provider [.«扫描仅作参考»] { required := [.«代码安全»] },
    express .provider .noDuty .user [.«保证扫描准确完整»] { required := [.«代码安全»] }]

-- 范围 · 代码安全且为提供本服务时，平台可收集扫描分析所交代码并出报告
def paragraph_99834 : Clause :=
  clause 99834 "@99834" "ffe147e07a391032" [
    express .provider .permission .user [.«收集扫描分析所交代码并出报告»] { required := [.«代码安全», .«为提供本服务»] }]

-- 限制 · 代码安全时，平台应勤勉处理代码
def paragraph_99883 : Clause :=
  clause 99883 "@99883" "956fe6b12a92588b" [
    express .provider .duty .user [.«勤勉处理代码»] { required := [.«代码安全»] },
    express .provider .ban .user [.«将代码用于其他用途»]
      { required := [.«代码安全»],
        excluded := [.«为提供本服务», .«法律法规另规»] }]

-- 来源 · 代码安全时，用户应对提交代码来源合法性负责
def paragraph_99962 : Clause :=
  clause 99962 "@99962" "e92233f172364cf2" [
    express .user .duty .provider [.«对提交代码来源合法性负责»] { required := [.«代码安全»] }]

-- 权属 · 代码安全时，用户应确保权利或必要授权且不侵权
def paragraph_99989 : Clause :=
  clause 99989 "92.3(1)" "f0b560681842dd3d" [
    express .user .duty .provider [.«确保权利或必要授权且不侵权»] { required := [.«代码安全»] }] (sources := [99962])

-- 合法 · 代码安全时，用户应确保提交行为合法
def paragraph_100039 : Clause :=
  clause 100039 "92.3(2)" "88c6157ead04f41e" [
    express .user .duty .provider [.«确保提交行为合法»] { required := [.«代码安全»] }] (sources := [99962])

-- 争议 · 代码安全且代码权属或合法性争议时，用户承担的责任为全部责任
def paragraph_100068 : Clause :=
  clause 100068 "92.3(3)" "195630f1b9440fc2" [
    express .user .liability .provider [.«全部责任»] { required := [.«代码安全», .«代码权属或合法性争议»] },
    express .provider .disclaimer .user [.«争议责任»]
      { required := [.«代码安全», .«代码权属或合法性争议»] }] (sources := [99962])

-- 模型 · 代码安全且使用本服务时，平台可使用AI模型分析处理提交代码
def paragraph_100136 : Clause :=
  clause 100136 "@100136" "559360551dc8bc9e" [
    express .provider .permission .user [.«使用AI模型分析处理提交代码»] { required := [.«代码安全», .«使用本服务»] }]

-- 扫描 · 代码安全时，平台应勤勉提供扫描服务
def paragraph_100249 : Clause :=
  clause 100249 "@100249" "a692aa80e17115fc" [
    express .provider .duty .user [.«勤勉提供扫描服务»] { required := [.«代码安全»] }]

-- 遗漏 · 代码安全时，平台声明免于承担漏扫责任
def paragraph_100296 : Clause :=
  clause 100296 "92.5(1)" "f926b04ac2b1c8bd" [
    express .provider .disclaimer .user [.«漏扫责任»] { required := [.«代码安全»] }] (sources := [100249])

-- 误判 · 代码安全时，平台声明免于承担误扫责任
def paragraph_100319 : Clause :=
  clause 100319 "92.5(2)" "9651d97f0ba5b150" [
    express .provider .disclaimer .user [.«误扫责任»] { required := [.«代码安全»] }] (sources := [100249])

-- 依赖 · 代码安全时，平台声明免于承担据扫描结果决策行为后果
def paragraph_100341 : Clause :=
  clause 100341 "92.5(3)" "4a9560bf2ca6d38f" [
    express .provider .disclaimer .user [.«据扫描结果决策行为后果»]
      { required := [.«代码安全»] }] (sources := [100249])

-- 责任 · 代码安全时，双方对应的效果为仅风险评估参考无安全保证
def paragraph_100366 : Clause :=
  clause 100366 "@100366" "2eef0de08821a0cd" [
    express .parties .effect .provider [.«仅风险评估参考无安全保证»] { required := [.«代码安全»] },
    express .user .liability .provider [.«据结果行为的后果责任»] { required := [.«代码安全»] }]

-- 主体 · ModelX时，双方对应的效果为通义云启提供底层模型适用百炼约定
def paragraph_100466 : Clause :=
  clause 100466 "93.1" "658d20f0606cea58" [
    express .parties .effect .provider [.«通义云启提供底层模型适用百炼约定»]
      { required := [.«ModelX»] }]
    (needs := ["阿里云百炼服务协议"])

-- 决策 · ModelX时，平台无须保证产出准确完整
def paragraph_100542 : Clause :=
  clause 100542 "93.2" "7208db5d3cc18826" [
    express .provider .noDuty .user [.«保证产出准确完整»] { required := [.«ModelX»] },
    express .provider .effect .user [.«不代表平台观点不构成投资经营建议不替代专业判断»] { required := [.«ModelX»] },
    express .user .liability .provider [.«自主决策全部责任»] { required := [.«ModelX»] },
    express .user .duty .provider [.«建立内部管理制度确保行业合规»] { required := [.«ModelX»] }]

-- 数据 · ModelX时，用户对应的效果为享有经产品处理业务数据完整权利
def paragraph_100785 : Clause :=
  clause 100785 "93.3(1)" "a0bbf37bd9151595" [
    express .user .effect .provider [.«享有经产品处理业务数据完整权利»] { required := [.«ModelX»] }]

-- 来源 · ModelX时，用户应对业务数据来源内容负责
def paragraph_100853 : Clause :=
  clause 100853 "93.3(2)" "81338f33cc39ca00" [
    express .user .duty .provider [.«对业务数据来源内容负责»] { required := [.«ModelX»] }]

-- 内容 · ModelX时，用户应确保合法合规不侵权
def paragraph_100885 : Clause :=
  clause 100885 "93.3(2).(a)" "a3233d3b9023d127" [
    express .user .duty .provider [.«确保合法合规不侵权»] { required := [.«ModelX»] }] (sources := [100853])

-- 个资 · ModelX且业务数据含个人信息时，用户应遵守法规及第九十三点四条
def paragraph_100913 : Clause :=
  clause 100913 "93.3(2).(b)" "31e8deaeb41312ad" [
    express .user .duty .provider [.«遵守法规及第九十三点四条»]
      { required := [.«ModelX», .«业务数据含个人信息»] }] (sources := [100853])

-- 日志 · ModelX，排除执行用户服务指令时，平台不得未经授权使用或披露业务数据
def paragraph_100952 : Clause :=
  clause 100952 "93.3(3)" "57b46c9e0910b256" [
    express .provider .ban .user [.«未经授权使用或披露业务数据»]
      { required := [.«ModelX»],
        excluded := [.«执行用户服务指令»] },
    express .provider .ban .user [.«将业务数据用于运维分析模型训练或其他自用»] { required := [.«ModelX»] },
    express .provider .duty .user [.«交互日志留存使用仅限功能优化»] { required := [.«ModelX»] }]

-- 删除 · ModelX时，用户有权随时删除上传数据及历史交互
def paragraph_101082 : Clause :=
  clause 101082 "93.3(4)" "74b47337a06484f5" [
    express .user .power .provider [.«随时删除上传数据及历史交互»] { required := [.«ModelX»] },
    express .provider .duty .user [.«依指令同步删除»] { required := [.«ModelX», .«用户指示删除»] },
    express .provider .possibility .user [.«无法立即删除备份»] { required := [.«ModelX», .«法律或安全技术限制»] },
    express .provider .duty .user [.«安全存储个资并限处理至备份可删或匿名化»]
      { required := [.«ModelX», .«备份暂不能立即删除»] },
    express .parties .effect .provider [.«删除或匿名化后不可恢复»]
      { required := [.«ModelX»],
        alternatives := [.«业务数据已删除», .«业务数据已匿名化»] }]

-- 前提 · 下列承诺限业务数据包含个人信息
def paragraph_101249 : Clause :=
  clause 101249 "93.4" "a42e3330369f20c0" [] (reason := "下列承诺限业务数据包含个人信息")

-- 角色 · ModelX且业务数据含个人信息时，双方对应的效果为用户为处理者独立决定目的方式平台及第三方数据方受托
def paragraph_101284 : Clause :=
  clause 101284 "93.4.(a)" "5fc59b73b4c494b2" [
    express .parties .effect .provider [.«用户为处理者独立决定目的方式平台及第三方数据方受托»]
      { required := [.«ModelX», .«业务数据含个人信息»] },
    express .group .duty .user [.«仅按具体指令及授权范围处理»] { required := [.«ModelX», .«业务数据含个人信息»] },
    express .group .ban .user [.«越权使用或对外提供»]
      { required := [.«ModelX», .«业务数据含个人信息»] }] (sources := [101249])

-- 同意 · ModelX且业务数据含个人信息时，用户应取得单独同意并充分告知目的方式种类期限权利
def paragraph_101416 : Clause :=
  clause 101416 "93.4.(b)" "1453f3b8aab2ac31" [
    express .user .duty .provider [.«取得单独同意并充分告知目的方式种类期限权利»]
      { required := [.«ModelX», .«业务数据含个人信息»] },
    express .user .duty .provider [.«另满足必要性要求»]
      { required := [.«ModelX», .«业务数据含个人信息», .«涉敏感个人信息»] }] (sources := [101249])

-- 响应 · ModelX且业务数据含个人信息时，用户应建查阅复制更正补充删除撤同意响应机制
def paragraph_101520 : Clause :=
  clause 101520 "93.4.(c)" "09c43620c9450939" [
    express .user .duty .provider [.«建查阅复制更正补充删除撤同意响应机制»] { required := [.«ModelX», .«业务数据含个人信息»] },
    express .user .duty .provider [.«经产品功能或书面通知提出»]
      { required := [.«ModelX», .«业务数据含个人信息», .«需平台或数据方配合»] },
    express .group .duty .user [.«合理期限配合»]
      { required := [.«ModelX», .«业务数据含个人信息», .«收到权利协助请求»] }] (sources := [101249])

-- 数据 · ModelX且业务数据含个人信息时，平台可能为特定功能接入第三方数据方
def paragraph_101633 : Clause :=
  clause 101633 "93.4.(d)" "07b3976688406ef7" [
    express .provider .possibility .user [.«为特定功能接入第三方数据方»]
      { required := [.«ModelX», .«业务数据含个人信息»] }] (sources := [101249])

-- 委托 · ModelX且业务数据含个人信息且接入第三方数据方时，第三方应仅在授权范围使用数据
def paragraph_101685 : Clause :=
  clause 101685 "93.4.(i)" "c39c1aeff5c46163" [
    express .external .duty .user [.«仅在授权范围使用数据»]
      { required := [.«ModelX», .«业务数据含个人信息», .«接入第三方数据方»] }] (sources := [101633])

-- 责任 · ModelX且业务数据含个人信息且用户指令致第三方违规处理时，用户承担的责任为相应责任
def paragraph_101711 : Clause :=
  clause 101711 "93.4.(ii)" "1fe56b085cb3d968" [
    express .user .liability .provider [.«相应责任»]
      { required := [.«ModelX», .«业务数据含个人信息», .«用户指令致第三方违规处理»] }] (sources := [101633])

-- 停止 · ModelX且业务数据含个人信息，服务终止或停止使用时，用户应及时删除产品中个人信息
def paragraph_101750 : Clause :=
  clause 101750 "93.4.(e)" "24cc8811efd6e80d" [
    express .user .duty .provider [.«及时删除产品中个人信息»]
      { required := [.«ModelX», .«业务数据含个人信息»],
        alternatives := [.«服务终止», .«停止使用»] },
    express .provider .duty .user [.«依法定期限保留或删除个人信息»]
      { required := [.«ModelX», .«业务数据含个人信息», .«服务终止»] }] (sources := [101249])

-- 地域 · ModelX时，平台对应的效果为全部推理服务部署境内
def paragraph_101828 : Clause :=
  clause 101828 "93.5" "896da503488959c6" [
    express .provider .effect .user [.«全部推理服务部署境内»] { required := [.«ModelX»] },
    express .provider .ban .user [.«全流程传至境外服务器或存储节点»] { required := [.«ModelX»] }]

-- 产出 · ModelX且输入部分有合法知识产权，排除第三方享有知识产权时，用户对应的效果为享有产出物相关部分知识产权
def paragraph_101911 : Clause :=
  clause 101911 "93.6" "66efdc01bfcd86b2" [
    express .user .effect .provider [.«享有产出物相关部分知识产权»]
      { required := [.«ModelX», .«输入部分有合法知识产权»],
        excluded := [.«第三方享有知识产权»] },
    express .user .duty .provider [.«自判处理输出权利存在与归属»] { required := [.«ModelX»] },
    express .provider .disclaimer .user [.«由权利判断造成的损失»] { required := [.«ModelX»] }]

-- 千问 · 订购或使用千问智能时，用户应充分阅读理解同意千问智能协议
def paragraph_102102 : Clause :=
  clause 102102 "94.1" "240aadb51715234c" [
    express .user .duty .provider [.«充分阅读理解同意千问智能协议»]
      { required := [.«订购或使用千问智能»] }]
    (needs := ["QwenIntelligence服务协议"])

-- 建站 · 订购或使用万小智智能建站时，用户应阅读理解同意智能建站协议
def paragraph_102216 : Clause :=
  clause 102216 "95.1" "49d3ec0bb71c7193" [
    express .user .duty .provider [.«阅读理解同意智能建站协议»] { required := [.«订购或使用万小智智能建站»] },
    express .user .advice .provider [.«关注消耗并按需提前续费或购资源»] { required := [.«万小智智能建站»] },
    express .provider .possibility .user [.«无法提交或访问»]
      { required := [.«万小智智能建站», .«订阅或资源耗尽»] }]
    (needs := ["阿里云万小智智能建站服务协议"])

-- 建站 · 名称含重复文字，按小节标题和所引协议保留AI建站分支
def paragraph_102366 : Clause :=
  clause 102366 "95.2" "e4fb6cbd9f02b6e1" [
    express .user .duty .provider [.«阅读理解同意AI建站协议»] { required := [.«订购或使用万小智AI建站»] },
    express .user .advice .provider [.«关注消耗并按需提前续费或购资源»] { required := [.«万小智AI建站»] },
    express .provider .possibility .user [.«无法提交或访问»]
      { required := [.«万小智AI建站», .«订阅或资源耗尽»] }]
    (needs := ["阿里云万小智AI建站服务协议"])

-- 投研 · 订购或使用万睿研见时，用户应阅读理解同意Qovest协议
def paragraph_102539 : Clause :=
  clause 102539 "96.1" "1a420020b6a9feff" [
    express .user .duty .provider [.«阅读理解同意Qovest协议»]
      { required := [.«订购或使用万睿研见»] }]
    (needs := ["Qovest产品服务协议"])

-- 续费 · 云服务器快照时，双方对应的效果为属云服务器服务部分
def paragraph_102616 : Clause :=
  clause 102616 "@102616" "fdcaf25d45fe67a1" [
    express .parties .effect .provider [.«属云服务器服务部分»] { required := [.«云服务器快照»] },
    express .user .duty .provider [.«及时续费»]
      { required := [.«云服务器快照»],
        alternatives := [.«快照到期», .«快照欠费»] },
    express .provider .power .user [.«停服»]
      { required := [.«云服务器快照»],
        excluded := [.«及时续费»],
        alternatives := [.«快照到期», .«快照欠费»] },
    express .provider .noDuty .user [.«继续存储快照数据»]
      { required := [.«云服务器快照»],
        excluded := [.«及时续费»],
        alternatives := [.«快照到期», .«快照欠费»] }]

-- 转付 · 云服务器快照且预付资源包到期，排除续订资源包或自行释放快照时，平台对应的效果为视为按量续用持续计费
def paragraph_102700 : Clause :=
  clause 102700 "97.1" "159f2c5209047e65" [
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«云服务器快照», .«预付资源包到期»],
        excluded := [.«续订资源包», .«自行释放快照»] }] (sources := [2438])

-- 按量 · 云服务器快照且按量付费时，用户应及时缴费
def paragraph_102794 : Clause :=
  clause 102794 "97.2" "604870b4ae44538b" [
    express .user .duty .provider [.«及时缴费»] { required := [.«云服务器快照», .«按量付费»] }]

-- 保留 · 首个同号分项处理首次欠费
def paragraph_102839 : Clause :=
  clause 102839 "97.2.1" "5ed4bd21b8178e04" [
    express .provider .effect .user [.«暂停仍存储计费»]
      { required := [.«云服务器快照», .«按量付费», .«首次欠费»] }] (sources := [102794])

-- 删除 · 次个同号分项同时写首次欠费和暂停两个起点
def paragraph_102883 : Clause :=
  clause 102883 "97.2.1@102883" "662a4302b9574316" [
    express .provider .effect .user [.«删除快照数据»]
      { required := [.«云服务器快照», .«按量付费», .«首欠满十五日»],
        excluded := [.«充值足够清欠»] } (reading := .windowOnDebt),
    express .provider .effect .user [.«删除快照数据»]
      { required := [.«云服务器快照», .«按量付费», .«暂停满十五日同刻»],
        excluded := [.«充值足够清欠»] } (reading := .windowOnPause)] (sources := [102794, 102839])

-- 范围 · 涵盖云服务器及其他产品所供微软镜像系统
def paragraph_102984 : Clause :=
  clause 102984 "@102984" "c22d6f4ab68ebdf2" [] (reason := "涵盖云服务器及其他产品所供微软镜像系统")

-- 权属 · 云服务器或其他产品所供微软镜像时，双方对应的效果为微软及关联方许可且权属微软或其供应商不因访问使用转移
def paragraph_103031 : Clause :=
  clause 103031 "98.1" "7b536c6686dd8e86" [
    express .parties .effect .provider [.«微软及关联方许可且权属微软或其供应商不因访问使用转移»]
      { required := [.«云服务器或其他产品所供微软镜像»] },
    express .user .ban .provider [.«删除修改隐匿专有权声明»]
      { required := [.«云服务器或其他产品所供微软镜像»] }] (sources := [102984])

-- 安装 · 云服务器或其他产品所供微软镜像时，用户应安装使用所供微软产品以使用软件服务
def paragraph_103262 : Clause :=
  clause 103262 "98.2" "27a0f673fcd9e71d" [
    express .user .duty .provider [.«安装使用所供微软产品以使用软件服务»]
      { required := [.«云服务器或其他产品所供微软镜像»] }] (sources := [102984])

-- 副本 · 云服务器或其他产品所供微软镜像时，用户不得制作微软产品副本
def paragraph_103304 : Clause :=
  clause 103304 "98.3" "24a7975db6c7d6a7" [
    express .user .ban .provider [.«制作微软产品副本»]
      { required := [.«云服务器或其他产品所供微软镜像»] }] (sources := [102984])

-- 例外 · 云服务器或其他产品所供微软镜像，排除适用法明示允许时，用户不得反向工程反向编译反汇编微软产品
def paragraph_103327 : Clause :=
  clause 103327 "98.4" "9f8c36d1ebded5c8" [
    express .user .ban .provider [.«反向工程反向编译反汇编微软产品»]
      { required := [.«云服务器或其他产品所供微软镜像»],
        excluded := [.«适用法明示允许»] }] (sources := [102984])

-- 租赁 · 云服务器或其他产品所供微软镜像时，用户不得出租出借质押转让或分发微软产品、允许任何第三方访问使用功能
def paragraph_103395 : Clause :=
  clause 103395 "98.5" "ee5ca5551458d826" [
    express .user .ban .provider [.«出租出借质押转让或分发微软产品», .«允许任何第三方访问使用功能»]
      { required := [.«云服务器或其他产品所供微软镜像»] }] (sources := [102984])

-- 免责 · 与另外两处近似句的句号位置不同，保留法律允许范围是否仅及保证的两读
def paragraph_103461 : Clause :=
  clause 103461 "98.6" "f63e6ce6ea261839" [
    express .group .noDuty .user [.«提供微软及平台保证»] { required := [.«云服务器或其他产品所供微软镜像», .«适用法律允许»] },
    express .group .disclaimer .user [.«微软或供应商及平台直接间接后果赔偿补偿责任»]
      { required := [.«云服务器或其他产品所供微软镜像», .«适用法律允许»] } (reading := .mirrorCapWhole),
    express .group .disclaimer .user [.«微软或供应商及平台直接间接后果赔偿补偿责任»]
      { required := [.«云服务器或其他产品所供微软镜像»] } (reading := .mirrorCapWarranty)] (sources := [102984])

-- 支持 · 云服务器或其他产品所供微软镜像时，双方对应的效果为由平台或受托伙伴提供支持而非微软及其供应关联各方
def paragraph_103553 : Clause :=
  clause 103553 "98.7" "ddeba19bafcdd3a0" [
    express .parties .effect .provider [.«由平台或受托伙伴提供支持而非微软及其供应关联各方»]
      { required := [.«云服务器或其他产品所供微软镜像»] }] (sources := [102984])

-- 风险 · 云服务器或其他产品所供微软镜像时，双方对应的效果为非容错且不保无错或不中断
def paragraph_103622 : Clause :=
  clause 103622 "98.8" "c61770979d714557" [
    express .parties .effect .provider [.«非容错且不保无错或不中断»] { required := [.«云服务器或其他产品所供微软镜像»] },
    express .user .ban .provider [.«用于故障可能致死重伤或严重物理环境损害情形»]
      { required := [.«云服务器或其他产品所供微软镜像»] }] (sources := [102984])

-- 选购 · 抢占式实例时，平台对应的效果为不时提供优惠实例以官网为准
def paragraph_103745 : Clause :=
  clause 103745 "99.1" "b2df2eb3fb61c9ef" [
    express .provider .effect .user [.«不时提供优惠实例以官网为准»] { required := [.«抢占式实例»] },
    express .user .permission .provider [.«另购包年包月或按量实例»]
      { required := [.«抢占式实例»],
        excluded := [.«提供抢占式实例»] }]
    (needs := ["官网说明"])

-- 定价 · 抢占式实例时，平台对应的效果为按出价资源池实时定调价
def paragraph_103844 : Clause :=
  clause 103844 "99.2" "7abce307ac5759f4" [
    express .provider .effect .user [.«按出价资源池实时定调价»] { required := [.«抢占式实例»] },
    express .provider .power .user [.«据出价决定供给或续供»] { required := [.«抢占式实例»] }]

-- 回收 · 抢占式实例且出价低于现价且已持续使用满一小时时，平台对应的效果为进入待回收状态
def paragraph_103919 : Clause :=
  clause 103919 "99.3" "d45ac6391440751e" [
    express .provider .effect .user [.«进入待回收状态»]
      { required := [.«抢占式实例», .«出价低于现价», .«已持续使用满一小时»] },
    express .provider .effect .user [.«收回并立即释放清数据»] { required := [.«抢占式实例», .«待回收满五分钟»] },
    express .user .power .provider [.«随时关闭终止»] { required := [.«抢占式实例»], excluded := [.«已收回»] }]

-- 查询 · 抢占式实例时，用户应通过接口或元数据关注待回收状态以便迁出备份或重新出价
def paragraph_104062 : Clause :=
  clause 104062 "99.4" "767220b703ade6c2" [
    express .user .duty .provider [.«通过接口或元数据关注待回收状态以便迁出备份或重新出价»] { required := [.«抢占式实例»] }]

-- 备份 · 抢占式实例时，用户应自行迁出备份
def paragraph_104170 : Clause :=
  clause 104170 "99.5" "95a6d51a93f714c4" [
    express .user .duty .provider [.«自行迁出备份»] { required := [.«抢占式实例»] }]

-- 费用 · 抢占式实例，排除依低价条款收回时，平台对应的效果为按小时扣前一小时费用
def paragraph_104212 : Clause :=
  clause 104212 "99.6" "62fe289bf47fe8ad" [
    express .provider .effect .user [.«按小时扣前一小时费用»]
      { required := [.«抢占式实例»],
        excluded := [.«依低价条款收回»] },
    express .user .permission .provider [.«首欠起续用一小时»]
      { required := [.«抢占式实例», .«服务费用不足»],
        excluded := [.«依低价条款收回»] },
    express .provider .effect .user [.«立即终止释放及清数据»]
      { required := [.«抢占式实例», .«欠费满一小时»],
        excluded := [.«依低价条款收回», .«已付欠费»] },
    express .user .permission .provider [.«继续使用»]
      { required := [.«抢占式实例», .«一小时届满前付清»],
        excluded := [.«依低价条款收回»] }] (sources := [103919])

-- 承诺 · 抢占式实例时，平台无须承诺可用性可靠性
def paragraph_104377 : Clause :=
  clause 104377 "99.7" "a9394709d8463298" [
    express .provider .noDuty .user [.«承诺可用性可靠性»] { required := [.«抢占式实例»] }]

-- 风险 · 抢占式实例时，用户被建议使用前阅读确认无承诺并慎判适用性
def paragraph_104430 : Clause :=
  clause 104430 "99.8" "9a0eabef35b6aad8" [
    express .user .advice .provider [.«使用前阅读确认无承诺并慎判适用性»] { required := [.«抢占式实例»] }]

-- 认证 · 保留原拼写FGPA，不据此校正类型
def paragraph_104539 : Clause :=
  clause 104539 "@104539" "d592c23f1e22ba86" [
    express .provider .effect .user [.«声明通过可信云认证»]
      { required := [.«云服务器»],
        excluded := [.«GPU类型», .«FGPA类型»] }]
    (needs := ["可信云"])

-- 按量 · 对象存储OSS且按量付费时，用户应及时缴费
def paragraph_104617 : Clause :=
  clause 104617 "@104617" "a25579b9897d4955" [
    express .user .duty .provider [.«及时缴费»] { required := [.«对象存储OSS», .«按量付费»] }]

-- 暂停 · 对象存储OSS且按量付费且首次欠费时，用户可首次欠费起继续使用二十四小时
def paragraph_104661 : Clause :=
  clause 104661 "101.1.1" "040feac7370416fb" [
    express .user .permission .provider [.«首次欠费起继续使用二十四小时»]
      { required := [.«对象存储OSS», .«按量付费», .«首次欠费»] },
    express .provider .effect .user [.«暂停冻结操作并存储计费»]
      { required := [.«对象存储OSS», .«按量付费», .«首欠满二十四小时»],
        excluded := [.«充值足够清欠»] }] (sources := [104617])

-- 删除 · 主句首欠时点与括注暂停时点分开，未支付分别到各自届满时核对
def paragraph_104767 : Clause :=
  clause 104767 "101.1.2" "d96343aa98f70d35" [
    express .provider .effect .user [.«终止停供及不可逆清空所存全部数据»]
      { required := [.«对象存储OSS», .«按量付费», .«首欠满十五日»],
        excluded := [.«十五日内付清欠费»] } (reading := .windowOnDebt),
    express .provider .effect .user [.«终止停供及不可逆清空所存全部数据»]
      { required := [.«对象存储OSS», .«按量付费», .«暂停满十五日同刻»],
        excluded := [.«暂停起十五日内付清欠费»] } (reading := .windowOnPause)] (sources := [104617, 104661])

-- 续用 · 对象存储OSS，排除续订资源包，资源包到期或资源包用尽时，平台对应的效果为视为按量续用持续计费
def paragraph_104888 : Clause :=
  clause 104888 "101.2" "ced7faa312628844" [
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«对象存储OSS»],
        excluded := [.«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] } (reading := .gatewayDeemed),
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«对象存储OSS», .«继续使用», .«有后付费服务»],
        excluded := [.«法定例外», .«双方另约», .«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] } (reading := .gatewayContinued)] (sources := [2438])

-- 服务 · 对象存储OSS且已购买时，平台应按官网SLA供给
def paragraph_104964 : Clause :=
  clause 104964 "101.3" "3057ee1e56530fdd" [
    express .provider .duty .user [.«按官网SLA供给»]
      { required := [.«对象存储OSS», .«已购买»] }]
    (needs := ["对象存储服务等级协议"])

-- 共享 · 网盘与相册PDS且需要分享或共享时，用户应绑定已备案自有域名
def paragraph_105041 : Clause :=
  clause 105041 "102.1" "e6469ce8923656bd" [
    express .user .duty .provider [.«绑定已备案自有域名»] { required := [.«网盘与相册PDS», .«需要分享或共享»] },
    express .provider .power .user [.«立即终止并追究违约»]
      { required := [.«网盘与相册PDS», .«使用分享或共享»],
        excluded := [.«绑定已备案自有域名»] }]

-- 暂停 · 网盘与相册PDS且企业网盘包年包月到期未续时，平台对应的效果为立即停服且企业用户无法正常登录
def paragraph_105146 : Clause :=
  clause 105146 "@105146" "ded048144a816531" [
    express .provider .effect .user [.«立即停服且企业用户无法正常登录»]
      { required := [.«网盘与相册PDS», .«企业网盘包年包月到期未续»] },
    express .provider .effect .user [.«立即停服»] { required := [.«网盘与相册PDS», .«开发者版欠费»] },
    express .provider .effect .user [.«暂停AI但不影响基础存储访问»] { required := [.«网盘与相册PDS», .«CDE额度耗尽»] },
    express .user .effect .provider [.«视为主动放弃»] { required := [.«网盘与相册PDS», .«服务停止超过十五日»] },
    express .provider .effect .user [.«不再保留数据且删除不可恢复»] { required := [.«网盘与相册PDS», .«服务停止超过十五日»] }]

-- 训练 · 网盘与相册PDS时，平台应指定空间内存储及受控就地处理不移出原件
def paragraph_105307 : Clause :=
  clause 105307 "102.3" "4444ed8ad6ce0276" [
    express .provider .duty .user [.«指定空间内存储及受控就地处理不移出原件»] { required := [.«网盘与相册PDS»] },
    express .provider .ban .user [.«使用上传存储处理数据训练AI»]
      { required := [.«网盘与相册PDS», .«使用AI服务»],
        excluded := [.«另行明确同意训练»] }]

-- 生成 · 网盘与相册PDS时，双方对应的效果为自动产出可能不准不全不构成陈述保证建议
def paragraph_105420 : Clause :=
  clause 105420 "102.4" "790f114ae22e27ac" [
    express .parties .effect .provider [.«自动产出可能不准不全不构成陈述保证建议»] { required := [.«网盘与相册PDS»] },
    express .user .duty .provider [.«自行审核判断后使用»] { required := [.«网盘与相册PDS»] },
    express .user .liability .provider [.«依赖后果»] { required := [.«网盘与相册PDS»] }]

-- 按量 · 文件存储且按量付费时，用户应及时缴费
def paragraph_105545 : Clause :=
  clause 105545 "@105545" "88366cd154d7bd27" [
    express .user .duty .provider [.«及时缴费»] { required := [.«文件存储», .«按量付费»] }]

-- 额度 · 文件存储且按量付费且欠费且延停额度内时，平台对应的效果为不停服
def paragraph_105619 : Clause :=
  clause 105619 "103.1.1" "3f20c9556689136f" [
    express .provider .effect .user [.«不停服»] { required := [.«文件存储», .«按量付费», .«欠费», .«延停额度内»] },
    express .provider .effect .user [.«暂停冻结操作并存储计费»]
      { required := [.«文件存储», .«按量付费», .«欠费», .«超延停额度»] }] (sources := [105545])

-- 普通 · 文件存储且按量付费且暂停满十五日同刻，HDFS版或通用型NAS时，平台对应的效果为终止停供及不可逆清空所存全部数据
def paragraph_105711 : Clause :=
  clause 105711 "103.1.2" "0525e99be44df3c7" [
    express .provider .effect .user [.«终止停供及不可逆清空所存全部数据»]
      { required := [.«文件存储», .«按量付费», .«暂停满十五日同刻»],
        alternatives := [.«HDFS版», .«通用型NAS»] }] (sources := [105545])

-- 极速 · 文件存储且按量付费且暂停满七日同刻，极速型NAS或CPFS时，平台对应的效果为终止停供及不可逆清空所存全部数据
def paragraph_105835 : Clause :=
  clause 105835 "103.1.3" "276eea89c1ff1f31" [
    express .provider .effect .user [.«终止停供及不可逆清空所存全部数据»]
      { required := [.«文件存储», .«按量付费», .«暂停满七日同刻»],
        alternatives := [.«极速型NAS», .«CPFS»] }] (sources := [105545])

-- 资源 · 文件存储，排除续订资源包，资源包到期或资源包用尽时，平台对应的效果为视为按量续用持续计费
def paragraph_105956 : Clause :=
  clause 105956 "103.2" "d73bf4037352ecfd" [
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«文件存储»],
        excluded := [.«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] } (reading := .gatewayDeemed),
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«文件存储», .«继续使用», .«有后付费服务»],
        excluded := [.«法定例外», .«双方另约», .«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] } (reading := .gatewayContinued)] (sources := [2438])

-- 欠费 · 云备份且按量付费时，用户应及时缴费
def paragraph_106044 : Clause :=
  clause 106044 "104.1" "a24abf0ecea23e5c" [
    express .user .duty .provider [.«及时缴费»] { required := [.«云备份», .«按量付费»] },
    express .provider .effect .user [.«终止服务»]
      { required := [.«云备份», .«按量付费», .«欠费», .«适用缓冲期已满或无缓冲期»] },
    express .provider .effect .user [.«不再保留数据»] { required := [.«云备份», .«按量付费», .«终止满十五日»] },
    express .parties .effect .provider [.«删除不可恢复»] { required := [.«云备份», .«备份数据已删»] }]

-- 转付 · 云备份，排除续订资源包，资源包到期或资源包用尽时，双方对应的效果为服务终止
def paragraph_106149 : Clause :=
  clause 106149 "104.2" "df9d680999106d3a" [
    express .parties .effect .provider [.«服务终止»]
      { required := [.«云备份»],
        excluded := [.«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] },
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«云备份»],
        excluded := [.«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] } (reading := .gatewayDeemed),
    express .provider .effect .user [.«视为按量续用持续计费»]
      { required := [.«云备份», .«继续使用», .«有后付费服务»],
        excluded := [.«法定例外», .«双方另约», .«续订资源包»],
        alternatives := [.«资源包到期», .«资源包用尽»] } (reading := .gatewayContinued)] (sources := [2438])

-- 操作 · 云备份且服务已开通时，用户应依需求和文档自行备份
def paragraph_106231 : Clause :=
  clause 106231 "104.3" "59f5391f28d07e59" [
    express .user .duty .provider [.«依需求和文档自行备份»]
      { required := [.«云备份», .«服务已开通»] }]
    (needs := ["操作文档"])

-- 比对 · AI实人认证且人证一致性比对时，平台可能调用第三方模型传输身份照片人脸等必要数据
def paragraph_106306 : Clause :=
  clause 106306 "105.1" "4316c790e118c9f1" [
    express .provider .possibility .user [.«调用第三方模型传输身份照片人脸等必要数据»]
      { required := [.«AI实人认证», .«人证一致性比对»] },
    express .external .duty .provider [.«仅依指示及约定处理且模型仅用于一致性比对»]
      { required := [.«AI实人认证», .«受托第三方模型方»] }]

-- 个资 · AI实人认证且业务数据含用户个资时，用户应确保合法基础充分告知及必要授权同意含转委托
def paragraph_106532 : Clause :=
  clause 106532 "105.2" "a1a5b4ad424dc8a5" [
    express .user .duty .provider [.«确保合法基础充分告知及必要授权同意含转委托»]
      { required := [.«AI实人认证», .«业务数据含用户个资»] },
    express .user .duty .provider [.«取得单独同意»]
      { required := [.«AI实人认证», .«业务数据含用户个资», .«法律法规要求单独同意»] }]

-- 同意 · AI实人认证且人证一致性比对时，平台可转委托第三方模型方处理相关业务数据
def paragraph_106703 : Clause :=
  clause 106703 "105.3" "5f11a725e1a420b4" [
    express .provider .permission .user [.«转委托第三方模型方处理相关业务数据»]
      { required := [.«AI实人认证», .«人证一致性比对»] }]

def agreement : Agreement where
  version := "alibaba-alibabacloud-productservices-cn-e3ba8c85edd8c4f2"
  operator := "阿里云计算有限公司、阿里巴巴云计算（北京）有限公司、通义云启（杭州）信息技术有限公司等。分产品核专用说明、购买页、合作方及实际签约角色"
  clauses := [
    paragraph_37, paragraph_56, paragraph_79, paragraph_149,
    paragraph_330, paragraph_452, paragraph_499, paragraph_623,
    paragraph_692, paragraph_801, paragraph_972, paragraph_1134,
    paragraph_1244, paragraph_1394, paragraph_1554, paragraph_1654,
    paragraph_1848, paragraph_1869, paragraph_1913, paragraph_2008,
    paragraph_2090, paragraph_2175, paragraph_2366, paragraph_2438,
    paragraph_2588, paragraph_2671, paragraph_2812, paragraph_2839,
    paragraph_2856, paragraph_2929, paragraph_3213, paragraph_3278,
    paragraph_3445, paragraph_3616, paragraph_3688, paragraph_3788,
    paragraph_3850, paragraph_3907, paragraph_4021, paragraph_4103,
    paragraph_4244, paragraph_4307, paragraph_4388, paragraph_4651,
    paragraph_4763, paragraph_4844, paragraph_5020, paragraph_5143,
    paragraph_5257, paragraph_5300, paragraph_5379, paragraph_5425,
    paragraph_5517, paragraph_5566, paragraph_5695, paragraph_5813,
    paragraph_6012, paragraph_6181, paragraph_6269, paragraph_6600,
    paragraph_6753, paragraph_6984, paragraph_7049, paragraph_7100,
    paragraph_7140, paragraph_7247, paragraph_7374, paragraph_7475,
    paragraph_7568, paragraph_7581, paragraph_7628, paragraph_7773,
    paragraph_7869, paragraph_7991, paragraph_8086, paragraph_8290,
    paragraph_8311, paragraph_8438, paragraph_8589, paragraph_8785,
    paragraph_8915, paragraph_9090, paragraph_9257, paragraph_9461,
    paragraph_9621, paragraph_9696, paragraph_9791, paragraph_9807,
    paragraph_9826, paragraph_9840, paragraph_10019, paragraph_10101,
    paragraph_10183, paragraph_10237, paragraph_10310, paragraph_10327,
    paragraph_10418, paragraph_10693, paragraph_10903, paragraph_11022,
    paragraph_11105, paragraph_11184, paragraph_11351, paragraph_11465,
    paragraph_11600, paragraph_11770, paragraph_12011, paragraph_12094,
    paragraph_12160, paragraph_12184, paragraph_12219, paragraph_12251,
    paragraph_12285, paragraph_12325, paragraph_12378, paragraph_12447,
    paragraph_12583, paragraph_12698, paragraph_12774, paragraph_12789,
    paragraph_12807, paragraph_12821, paragraph_12841, paragraph_12881,
    paragraph_13007, paragraph_13048, paragraph_13085, paragraph_13118,
    paragraph_13179, paragraph_13242, paragraph_13397, paragraph_13636,
    paragraph_13816, paragraph_13896, paragraph_14046, paragraph_14157,
    paragraph_14224, paragraph_14288, paragraph_14314, paragraph_14402,
    paragraph_14490, paragraph_14629, paragraph_14771, paragraph_14805,
    paragraph_14866, paragraph_14948, paragraph_15040, paragraph_15060,
    paragraph_15071, paragraph_15090, paragraph_15344, paragraph_15465,
    paragraph_15561, paragraph_15618, paragraph_15678, paragraph_15732,
    paragraph_15814, paragraph_15854, paragraph_15966, paragraph_16185,
    paragraph_16228, paragraph_16306, paragraph_16363, paragraph_16428,
    paragraph_16680, paragraph_16827, paragraph_16886, paragraph_16941,
    paragraph_17015, paragraph_17080, paragraph_17180, paragraph_17322,
    paragraph_17395, paragraph_17476, paragraph_17598, paragraph_17769,
    paragraph_17864, paragraph_18005, paragraph_18174, paragraph_18257,
    paragraph_18348, paragraph_18434, paragraph_18575, paragraph_18646,
    paragraph_18838, paragraph_18909, paragraph_19012, paragraph_19096,
    paragraph_19153, paragraph_19260, paragraph_19283, paragraph_19317,
    paragraph_19412, paragraph_19530, paragraph_19625, paragraph_19788,
    paragraph_19858, paragraph_20018, paragraph_20117, paragraph_20174,
    paragraph_20237, paragraph_20303, paragraph_20441, paragraph_20655,
    paragraph_20741, paragraph_20872, paragraph_21025, paragraph_21081,
    paragraph_21219, paragraph_21324, paragraph_21389, paragraph_21513,
    paragraph_21722, paragraph_21935, paragraph_22029, paragraph_22115,
    paragraph_22250, paragraph_22372, paragraph_22501, paragraph_22571,
    paragraph_22639, paragraph_22755, paragraph_22824, paragraph_22964,
    paragraph_23087, paragraph_23170, paragraph_23324, paragraph_23410,
    paragraph_23590, paragraph_23661, paragraph_23804, paragraph_23941,
    paragraph_24045, paragraph_24114, paragraph_24200, paragraph_24283,
    paragraph_24313, paragraph_24481, paragraph_24572, paragraph_24643,
    paragraph_24736, paragraph_24782, paragraph_24894, paragraph_25024,
    paragraph_25095, paragraph_25422, paragraph_25445, paragraph_25628,
    paragraph_25912, paragraph_25935, paragraph_26120, paragraph_26273,
    paragraph_26325, paragraph_26405, paragraph_26495, paragraph_26595,
    paragraph_26652, paragraph_26694, paragraph_26874, paragraph_26997,
    paragraph_27189, paragraph_27372, paragraph_27424, paragraph_27599,
    paragraph_27821, paragraph_27930, paragraph_28017, paragraph_28100,
    paragraph_28248, paragraph_28330, paragraph_28438, paragraph_28609,
    paragraph_28817, paragraph_28961, paragraph_29015, paragraph_29230,
    paragraph_29314, paragraph_29413, paragraph_29503, paragraph_29607,
    paragraph_29697, paragraph_29843, paragraph_29901, paragraph_29993,
    paragraph_30089, paragraph_30273, paragraph_30377, paragraph_30496,
    paragraph_30586, paragraph_30650, paragraph_30720, paragraph_30837,
    paragraph_31075, paragraph_31133, paragraph_31197, paragraph_31361,
    paragraph_31565, paragraph_31862, paragraph_31907, paragraph_32064,
    paragraph_32297, paragraph_32646, paragraph_32766, paragraph_32851,
    paragraph_32913, paragraph_33226, paragraph_33286, paragraph_33374,
    paragraph_33485, paragraph_34277, paragraph_34702, paragraph_34735,
    paragraph_34809, paragraph_34931, paragraph_34973, paragraph_35202,
    paragraph_35332, paragraph_35396, paragraph_35547, paragraph_35593,
    paragraph_35658, paragraph_35713, paragraph_35765, paragraph_35977,
    paragraph_36078, paragraph_36209, paragraph_36333, paragraph_36421,
    paragraph_36484, paragraph_36526, paragraph_36673, paragraph_36798,
    paragraph_36948, paragraph_37091, paragraph_37235, paragraph_37383,
    paragraph_37455, paragraph_37523, paragraph_37605, paragraph_37695,
    paragraph_37774, paragraph_37998, paragraph_38115, paragraph_38307,
    paragraph_38359, paragraph_38384, paragraph_38430, paragraph_38473,
    paragraph_38735, paragraph_38830, paragraph_38965, paragraph_39087,
    paragraph_39209, paragraph_39331, paragraph_39491, paragraph_39616,
    paragraph_39859, paragraph_40240, paragraph_40393, paragraph_40530,
    paragraph_40739, paragraph_40770, paragraph_41046, paragraph_41173,
    paragraph_41555, paragraph_41774, paragraph_41965, paragraph_42081,
    paragraph_42192, paragraph_42304, paragraph_42486, paragraph_42543,
    paragraph_42720, paragraph_42802, paragraph_43043, paragraph_43169,
    paragraph_43216, paragraph_43455, paragraph_43497, paragraph_43521,
    paragraph_43597, paragraph_43670, paragraph_43765, paragraph_43836,
    paragraph_43946, paragraph_43989, paragraph_44055, paragraph_44096,
    paragraph_44268, paragraph_44480, paragraph_44724, paragraph_44802,
    paragraph_44903, paragraph_45022, paragraph_45205, paragraph_45318,
    paragraph_45467, paragraph_45583, paragraph_45757, paragraph_45998,
    paragraph_46076, paragraph_46165, paragraph_46227, paragraph_46346,
    paragraph_46417, paragraph_46580, paragraph_46714, paragraph_46951,
    paragraph_47166, paragraph_47242, paragraph_47266, paragraph_47428,
    paragraph_47623, paragraph_47787, paragraph_47907, paragraph_48045,
    paragraph_48162, paragraph_48283, paragraph_48389, paragraph_48525,
    paragraph_48641, paragraph_48719, paragraph_48849, paragraph_48900,
    paragraph_49094, paragraph_49187, paragraph_49301, paragraph_49405,
    paragraph_49459, paragraph_49532, paragraph_49659, paragraph_49685,
    paragraph_49776, paragraph_49817, paragraph_49867, paragraph_49901,
    paragraph_49940, paragraph_49962, paragraph_49987, paragraph_50033,
    paragraph_50071, paragraph_50101, paragraph_50156, paragraph_50205,
    paragraph_50472, paragraph_50552, paragraph_50628, paragraph_50658,
    paragraph_51089, paragraph_51137, paragraph_51370, paragraph_51412,
    paragraph_51436, paragraph_51512, paragraph_51585, paragraph_51680,
    paragraph_51751, paragraph_51861, paragraph_51904, paragraph_51981,
    paragraph_51996, paragraph_52042, paragraph_52146, paragraph_52159,
    paragraph_52209, paragraph_52277, paragraph_52315, paragraph_52392,
    paragraph_52456, paragraph_52495, paragraph_52546, paragraph_52664,
    paragraph_52764, paragraph_52835, paragraph_52991, paragraph_53111,
    paragraph_53241, paragraph_53435, paragraph_53486, paragraph_53586,
    paragraph_53685, paragraph_53743, paragraph_53886, paragraph_54116,
    paragraph_54392, paragraph_54478, paragraph_54612, paragraph_54715,
    paragraph_54845, paragraph_54868, paragraph_54953, paragraph_55001,
    paragraph_55193, paragraph_55409, paragraph_55475, paragraph_55548,
    paragraph_55571, paragraph_55674, paragraph_55830, paragraph_56214,
    paragraph_56300, paragraph_56508, paragraph_56613, paragraph_56717,
    paragraph_57032, paragraph_57064, paragraph_57325, paragraph_57336,
    paragraph_57345, paragraph_57359, paragraph_57445, paragraph_57695,
    paragraph_57717, paragraph_57822, paragraph_58029, paragraph_58088,
    paragraph_58163, paragraph_58190, paragraph_58244, paragraph_58356,
    paragraph_58377, paragraph_58517, paragraph_58625, paragraph_58648,
    paragraph_58782, paragraph_58819, paragraph_58890, paragraph_58978,
    paragraph_59078, paragraph_59103, paragraph_59200, paragraph_59442,
    paragraph_59585, paragraph_59797, paragraph_60076, paragraph_60116,
    paragraph_60217, paragraph_60234, paragraph_60315, paragraph_60376,
    paragraph_60413, paragraph_60459, paragraph_60500, paragraph_60567,
    paragraph_60610, paragraph_60802, paragraph_60961, paragraph_61205,
    paragraph_61275, paragraph_61308, paragraph_61343, paragraph_61394,
    paragraph_61528, paragraph_61626, paragraph_61640, paragraph_61730,
    paragraph_61753, paragraph_61782, paragraph_61803, paragraph_61833,
    paragraph_61867, paragraph_61894, paragraph_61935, paragraph_61954,
    paragraph_61980, paragraph_62002, paragraph_62174, paragraph_62362,
    paragraph_62423, paragraph_62487, paragraph_62531, paragraph_62646,
    paragraph_62682, paragraph_62726, paragraph_62789, paragraph_62961,
    paragraph_63056, paragraph_63118, paragraph_63198, paragraph_63256,
    paragraph_63349, paragraph_63386, paragraph_63517, paragraph_63636,
    paragraph_63749, paragraph_63925, paragraph_63996, paragraph_64069,
    paragraph_64167, paragraph_64205, paragraph_64244, paragraph_64384,
    paragraph_64582, paragraph_64625, paragraph_64702, paragraph_64763,
    paragraph_64909, paragraph_65002, paragraph_65063, paragraph_65128,
    paragraph_65172, paragraph_65288, paragraph_65339, paragraph_65426,
    paragraph_65559, paragraph_65691, paragraph_65817, paragraph_65956,
    paragraph_66028, paragraph_66120, paragraph_66343, paragraph_66381,
    paragraph_66475, paragraph_66532, paragraph_66581, paragraph_66618,
    paragraph_66656, paragraph_66696, paragraph_66762, paragraph_66864,
    paragraph_66939, paragraph_67089, paragraph_67222, paragraph_67277,
    paragraph_67333, paragraph_67384, paragraph_67398, paragraph_67431,
    paragraph_67454, paragraph_67506, paragraph_67714, paragraph_67885,
    paragraph_67913, paragraph_67978, paragraph_68017, paragraph_68046,
    paragraph_68096, paragraph_68142, paragraph_68188, paragraph_68219,
    paragraph_68251, paragraph_68290, paragraph_68451, paragraph_68523,
    paragraph_68607, paragraph_68773, paragraph_68868, paragraph_68920,
    paragraph_69033, paragraph_69143, paragraph_69226, paragraph_69436,
    paragraph_69518, paragraph_69657, paragraph_69772, paragraph_69841,
    paragraph_69936, paragraph_70038, paragraph_70112, paragraph_70184,
    paragraph_70379, paragraph_70619, paragraph_70858, paragraph_70995,
    paragraph_71090, paragraph_71191, paragraph_71363, paragraph_71428,
    paragraph_71647, paragraph_71767, paragraph_71965, paragraph_72080,
    paragraph_72196, paragraph_72308, paragraph_72561, paragraph_72824,
    paragraph_72951, paragraph_73034, paragraph_73120, paragraph_73386,
    paragraph_73677, paragraph_73834, paragraph_74014, paragraph_74198,
    paragraph_74281, paragraph_74370, paragraph_74497, paragraph_74689,
    paragraph_74829, paragraph_74892, paragraph_75117, paragraph_75276,
    paragraph_75441, paragraph_75646, paragraph_75844, paragraph_76042,
    paragraph_76097, paragraph_76150, paragraph_76177, paragraph_76203,
    paragraph_76231, paragraph_76376, paragraph_76418, paragraph_76444,
    paragraph_76485, paragraph_76516, paragraph_76538, paragraph_76560,
    paragraph_76633, paragraph_76760, paragraph_76900, paragraph_76964,
    paragraph_77162, paragraph_77279, paragraph_77493, paragraph_77582,
    paragraph_77775, paragraph_77890, paragraph_77989, paragraph_78091,
    paragraph_78142, paragraph_78356, paragraph_78553, paragraph_78692,
    paragraph_78844, paragraph_78990, paragraph_79198, paragraph_79255,
    paragraph_79548, paragraph_79598, paragraph_79623, paragraph_79669,
    paragraph_79712, paragraph_79972, paragraph_80135, paragraph_80253,
    paragraph_80487, paragraph_80594, paragraph_80731, paragraph_80860,
    paragraph_81012, paragraph_81233, paragraph_81525, paragraph_81916,
    paragraph_81995, paragraph_82071, paragraph_82241, paragraph_82451,
    paragraph_82519, paragraph_82761, paragraph_82836, paragraph_82937,
    paragraph_83056, paragraph_83239, paragraph_83349, paragraph_83496,
    paragraph_83610, paragraph_83782, paragraph_84021, paragraph_84084,
    paragraph_84161, paragraph_84304, paragraph_84481, paragraph_84627,
    paragraph_84790, paragraph_84890, paragraph_85011, paragraph_85132,
    paragraph_85305, paragraph_85381, paragraph_85407, paragraph_85563,
    paragraph_85691, paragraph_85987, paragraph_86176, paragraph_86348,
    paragraph_86372, paragraph_86417, paragraph_86450, paragraph_86657,
    paragraph_86832, paragraph_87087, paragraph_87153, paragraph_87410,
    paragraph_87642, paragraph_87878, paragraph_87944, paragraph_88088,
    paragraph_88189, paragraph_88459, paragraph_88580, paragraph_88701,
    paragraph_88875, paragraph_88951, paragraph_88977, paragraph_89134,
    paragraph_89262, paragraph_89501, paragraph_89942, paragraph_90234,
    paragraph_90284, paragraph_90309, paragraph_90355, paragraph_90388,
    paragraph_90570, paragraph_90937, paragraph_91316, paragraph_91465,
    paragraph_91765, paragraph_91883, paragraph_92098, paragraph_92269,
    paragraph_92362, paragraph_92445, paragraph_92531, paragraph_92582,
    paragraph_92624, paragraph_92714, paragraph_92865, paragraph_92966,
    paragraph_93073, paragraph_93213, paragraph_93487, paragraph_93654,
    paragraph_93919, paragraph_93946, paragraph_93958, paragraph_93970,
    paragraph_94029, paragraph_94103, paragraph_94201, paragraph_94217,
    paragraph_94236, paragraph_94250, paragraph_94427, paragraph_94767,
    paragraph_94956, paragraph_95115, paragraph_95216, paragraph_95252,
    paragraph_95278, paragraph_95356, paragraph_95502, paragraph_95610,
    paragraph_95730, paragraph_96133, paragraph_96247, paragraph_96319,
    paragraph_96461, paragraph_96639, paragraph_96783, paragraph_96950,
    paragraph_97059, paragraph_97169, paragraph_97193, paragraph_97238,
    paragraph_97271, paragraph_97478, paragraph_97653, paragraph_97795,
    paragraph_98027, paragraph_98172, paragraph_98227, paragraph_98341,
    paragraph_98456, paragraph_98631, paragraph_98785, paragraph_98903,
    paragraph_99160, paragraph_99268, paragraph_99373, paragraph_99505,
    paragraph_99568, paragraph_99589, paragraph_99604, paragraph_99644,
    paragraph_99761, paragraph_99834, paragraph_99883, paragraph_99962,
    paragraph_99989, paragraph_100039, paragraph_100068, paragraph_100136,
    paragraph_100249, paragraph_100296, paragraph_100319, paragraph_100341,
    paragraph_100366, paragraph_100466, paragraph_100542, paragraph_100785,
    paragraph_100853, paragraph_100885, paragraph_100913, paragraph_100952,
    paragraph_101082, paragraph_101249, paragraph_101284, paragraph_101416,
    paragraph_101520, paragraph_101633, paragraph_101685, paragraph_101711,
    paragraph_101750, paragraph_101828, paragraph_101911, paragraph_102102,
    paragraph_102216, paragraph_102366, paragraph_102539, paragraph_102616,
    paragraph_102700, paragraph_102794, paragraph_102839, paragraph_102883,
    paragraph_102984, paragraph_103031, paragraph_103262, paragraph_103304,
    paragraph_103327, paragraph_103395, paragraph_103461, paragraph_103553,
    paragraph_103622, paragraph_103745, paragraph_103844, paragraph_103919,
    paragraph_104062, paragraph_104170, paragraph_104212, paragraph_104377,
    paragraph_104430, paragraph_104539, paragraph_104617, paragraph_104661,
    paragraph_104767, paragraph_104888, paragraph_104964, paragraph_105041,
    paragraph_105146, paragraph_105307, paragraph_105420, paragraph_105545,
    paragraph_105619, paragraph_105711, paragraph_105835, paragraph_105956,
    paragraph_106044, paragraph_106149, paragraph_106231, paragraph_106306,
    paragraph_106532, paragraph_106703]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
