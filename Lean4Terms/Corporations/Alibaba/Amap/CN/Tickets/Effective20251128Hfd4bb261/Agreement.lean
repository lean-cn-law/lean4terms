import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Tickets.Effective20251128Hfd4bb261

open Lean4Terms.Agreements

-- 主体 · 双方对应的效果为用户与北京易行出行旅游有限公司就门票签约
def paragraph_62 : Clause :=
  clause 62 "@62" "dc1ae547776c7b65" [
    express .parties .effect .provider [.«用户与北京易行出行旅游有限公司就门票签约»]]

-- 体系 · 用户应遵守高德服务条款基本功能隐私及酒旅处理规则
def paragraph_142 : Clause :=
  clause 142 "@142" "6a9c72f50ffbc8ba" [
    express .user .duty .provider [.«遵守高德服务条款基本功能隐私及酒旅处理规则»],
    express .provider .priority .user [.«服务主条款优先»]
      { required := [.«两组条款冲突», .«主条款发布更晚»] }
      (takesPriority := ["门票条款"]),
    express .provider .priority .user [.«门票条款优先»]
      { required := [.«两组条款冲突»],
        alternatives := [.«门票条款发布更晚», .«发布时间相同»] }
      (takesPriority := ["高德服务条款@AGD"]),
    express .provider .priority .user [.«服务主条款补充»]
      { required := [.«门票条款待明确有歧义或未规定»] }
      (takesPriority := ["门票条款"])]
    (needs := ["门票条款", "高德服务条款@AGD", "高德地图基本功能隐私政策@AGP", "酒旅服务个人信息处理规则"])

-- 修订 · 法规变化或服务变化或为提升服务质量时，平台有权必要时修订相关条款规则
def paragraph_314 : Clause :=
  clause 314 "@314" "5f6e8fdb606ce9f0" [
    express .provider .power .user [.«必要时修订相关条款规则»]
      { alternatives := [.«法规变化», .«服务变化», .«为提升服务质量»] },
    express .provider .duty .user [.«经公告界面邮件短信信件等合理醒目提前通知»] { required := [.«修订相关条款规则»] },
    express .parties .effect .provider [.«按更新说明日期实施通常不短于发布后七自然日»] { required := [.«修订相关条款规则»] },
    express .user .power .provider [.«生效日前联系反馈»] { required := [.«不同意变更»] },
    express .provider .duty .user [.«酌情调整变更»] { required := [.«反馈获采纳»] }] (needs := ["实际更新说明"])

-- 平台 · 平台对应的效果为门票包括旅游频道公众号小程序等
def paragraph_543 : Clause :=
  clause 543 "1" "907d047d666a930e" [
    express .provider .effect .user [.«门票包括旅游频道公众号小程序等»]]

-- 服务 · 平台对应的效果为包括经互联网各种形态含未来服务
def paragraph_630 : Clause :=
  clause 630 "2" "5ca9a1bb01a2a629" [
    express .provider .effect .user [.«包括经互联网各种形态含未来服务»]]

-- 商家 · 第三方对应的效果为与高德门票方合作发布旅行产品信息或直接提供预订的第三方
def paragraph_722 : Clause :=
  clause 722 "3" "3fb7dedeeba84c88" [
    express .external .effect .provider [.«与高德门票方合作发布旅行产品信息或直接提供预订的第三方»]]

-- 关联 · 相关主体对应的效果为有能力以表决权合约等直接或间接控制或被控制或受共同控制为关联
def paragraph_794 : Clause :=
  clause 794 "4" "69d5f9880d6d964b" [
    express .group .effect .provider [.«有能力以表决权合约等直接或间接控制或被控制或受共同控制为关联»]]

-- 账号 · 用户可注册或登录高德号使用
def paragraph_993 : Clause :=
  clause 993 "1@993" "8a4d09abc92f136e" [
    express .user .permission .provider [.«注册或登录高德号使用»],
    express .user .duty .provider [.«遵守服务条款及账号信息规则»]
      { required := [.«使用高德账号»] }]
    (needs := ["高德服务条款@AGD", "高德账号服务个人信息处理规则@AGH"])

-- 委托 · 原文仍称使用信息服务，保留触发字面范围
def paragraph_1068 : Clause :=
  clause 1068 "2@1068" "13a94bdd3e85bfcf" [
    express .provider .effect .user [.«高德图强委托易行出行处理个人信息»] { required := [.«使用信息服务»] },
    express .provider .permission .user [.«按隐私政策及酒旅处理规则收集使用和共享»]
      { required := [.«使用信息服务»] }]
    (needs := ["高德隐私权政策", "酒旅服务个人信息处理规则"])

-- 未成年 · 未成年人应监护人细读同意后才使用或提供信息
def paragraph_1187 : Clause :=
  clause 1187 "3@1187" "b970377425ed7908" [
    express .minor .duty .provider [.«监护人细读同意后才使用或提供信息»]]

-- 营销 · 平台可能依据联系方式或订单发送广告促销等
def paragraph_1261 : Clause :=
  clause 1261 "4@1261" "4c2632776a69463d" [
    express .provider .possibility .user [.«依据联系方式或订单发送广告促销等»],
    express .user .power .provider [.«按提供方式退订»] { required := [.«不愿接收商业信息»] }]

-- 更新 · 下单时，用户应保证资料真实完整准确
def paragraph_1361 : Clause :=
  clause 1361 "5" "c34ea7430d8e6801" [
    express .user .duty .provider [.«保证资料真实完整准确»] { required := [.«下单»] },
    express .user .duty .provider [.«及时更新并通知»] { required := [.«资料变更»] },
    express .provider .power .user [.«通知更正更新或停终服务»] { required := [.«检测抽查发现信息错假失效不全»] }]

-- 自主 · 用户可自选商家购买或接受服务
def paragraph_1478 : Clause :=
  clause 1478 "6" "7bb217a76fe5eebb" [
    express .user .permission .provider [.«自选商家购买或接受服务»],
    express .provider .ban .user [.«强制购买»]]

-- 规范 · 使用高德门票服务时，用户应遵守法律法规
def paragraph_1518 : Clause :=
  clause 1518 "7" "65cbd2dd1ae6ca6c" [
    express .user .duty .provider [.«遵守法律法规»] { required := [.«使用高德门票服务»] },
    express .user .ban .provider [.«违法干扰侵权及其他不当行为»] { required := [.«使用高德门票服务»] }]

-- 版权 · 使用高德门票服务时，用户不得擅自破解传播下载复制第三方软件等侵权
def paragraph_1598 : Clause :=
  clause 1598 "1)" "29f775e95b8ad3dd" [
    express .user .ban .provider [.«擅自破解传播下载复制第三方软件等侵权»]
      { required := [.«使用高德门票服务»] }] (sources := [1518])

-- 干扰 · 使用高德门票服务时，用户不得侵权刷单作弊攻击套现刷信誉机器注册等进行交易或参加活动
def paragraph_1649 : Clause :=
  clause 1649 "2)" "b5bf65dd8b8c7404" [
    express .user .ban .provider [.«侵权刷单作弊攻击套现刷信誉机器注册等进行交易或参加活动»]
      { required := [.«使用高德门票服务»] }] (sources := [1518])

-- 广告 · 使用高德门票服务时，用户不得私自传播广告
def paragraph_1747 : Clause :=
  clause 1747 "3)" "ff9a551a8558f5c6" [
    express .user .ban .provider [.«私自传播广告»] { required := [.«使用高德门票服务»] }] (sources := [1518])

-- 评价 · 使用高德门票服务时，用户不得刷单帮提评价或借评价威胁敲诈
def paragraph_1762 : Clause :=
  clause 1762 "4)" "6b1345abf7427be4" [
    express .user .ban .provider [.«刷单帮提评价或借评价威胁敲诈»]
      { required := [.«使用高德门票服务»] }] (sources := [1518])

-- 交易 · 使用高德门票服务时，用户不得超生活需要购票或恶买假分享倒卖虚假交易作弊囤票等
def paragraph_1810 : Clause :=
  clause 1810 "5)" "5ce4abb9a0b5c2fd" [
    express .user .ban .provider [.«超生活需要购票或恶买假分享倒卖虚假交易作弊囤票等»]
      { required := [.«使用高德门票服务»] }] (sources := [1518])

-- 诚信 · 使用高德门票服务时，用户不得其他违背诚实信用行为
def paragraph_1878 : Clause :=
  clause 1878 "6)" "b0c67da7bb92a703" [
    express .user .ban .provider [.«其他违背诚实信用行为»] { required := [.«使用高德门票服务»] }] (sources := [1518])

-- 处置 · 存在上述不当行为且产生法律后果时，用户承担的责任为独担法律责任
def paragraph_1896 : Clause :=
  clause 1896 "8" "7ea5b0b116f07dac" [
    express .user .liability .provider [.«独担法律责任»] { required := [.«存在上述不当行为», .«产生法律后果»] },
    express .provider .power .user [.«依法关单限制登录活动订购资格及收益提现回收收益封号等»] { required := [.«存在上述不当行为»] },
    express .provider .power .user [.«综合注册登录行为交易习惯行业惯例常识判定并依结果处理»],
    express .user .liability .provider [.«全赔财产名誉及合理维权费用»]
      { required := [.«此类不当行为致高德损失»] }] (sources := [1518])
    (needs := ["高德服务条款@AGD"])

-- 审核 · 平台应依法审慎审核商家证照等并记录保存商品服务和交易资料
def paragraph_2317 : Clause :=
  clause 2317 "1@2317" "7a63ebb7fd4ecc03" [
    express .provider .duty .user [.«依法审慎审核商家证照等并记录保存商品服务和交易资料»],
    express .provider .effort .user [.«尽可能保障合法权益和体验»],
    express .provider .disclaimer .user [.«逐项审查保证质量安全合法真实准确»],
    express .user .duty .provider [.«谨慎判断»]]

-- 主体 · 用户可浏览并自主选择商家商品服务下单
def paragraph_2527 : Clause :=
  clause 2527 "2@2527" "60437cef43bcaeac" [
    express .user .permission .provider [.«浏览并自主选择商家商品服务下单»],
    express .provider .effect .user [.«仅协助非产销或服务提供者»]]

-- 成立 · 购买门票商品服务时，用户应细读产品退票预订取消政策等
def paragraph_2654 : Clause :=
  clause 2654 "3@2654" "53854d3b85c41561" [
    express .user .duty .provider [.«细读产品退票预订取消政策等»] { required := [.«购买门票商品服务»] },
    express .user .effect .provider [.«与商家合同成立»] { required := [.«点击提交订单», .«系统确认成功»] },
    express .parties .effect .provider [.«商家发布信息及确认订单构成合同»],
    express .user .effect .provider [.«视为知晓并接受合同»] { required := [.«提交订单»] },
    express .user .duty .external [.«依约履行»] { required := [.«合同成立»] },
    express .external .duty .user [.«依约履行»] { required := [.«合同成立»] },
    express .user .effect .provider [.«另须商家确认才生效»] { required := [.«部分预订订单»] },
    express .provider .priority .user [.«确认结果以短信或电话通知为准»]
      { required := [.«部分预订订单»] }
      (takesPriority := ["其他订单展示"]),
    express .provider .effect .user [.«已付款项原路退回»]
      { required := [.«订单未生效», .«已支付价款»] }]
    (needs := ["其他订单展示", "商家预订取消规则等"])

-- 生效 · 下单且合同成立时，用户应按付款页通过第三方支付平台向商家付款
def paragraph_2901 : Clause :=
  clause 2901 "4@2901" "e287886a0e9b631f" [
    express .user .duty .external [.«按付款页通过第三方支付平台向商家付款»] { required := [.«下单», .«合同成立»] },
    express .external .effect .user [.«用户选定第三方平台提供支付»],
    express .user .effect .provider [.«支付成功方可生效»] { required := [.«下单», .«合同成立»] },
    express .user .effect .provider [.«无权要求提供团购商品服务»]
      { required := [.«下单»],
        excluded := [.«支付成功»] },
    express .provider .priority .user [.«服务内容按页面展示»]
      { required := [.«在线支付订单»] }
      (takesPriority := ["一般服务描述"]),
    express .provider .ban .user [.«另收其他费用»]
      { required := [.«在线支付订单»] }]
    (needs := ["一般服务描述", "订单页面"])

-- 原路 · 费用和风控属例外，保留普通路径结论的边界并分别建模
def paragraph_3086 : Clause :=
  clause 3086 "5@3086" "fbb508054371c7c2" [
    express .provider .effect .user [.«退款沿支付原路退至支付账户»]
      { required := [.«申请符合退款条件»],
        excluded := [.«已消费且缺充分证据证明实质瑕疵或不符», .«明示不支持退款», .«不合商家退票预订取消政策», .«适用取消退款费用», .«存在高频大额退款等异常»] }]

-- 消费 · 已消费，排除充分证据证明实质瑕疵或不符时，平台对应的效果为排除一般原路退款条款
def paragraph_3135 : Clause :=
  clause 3135 "1)@3135" "403d194e961326ac" [
    express .provider .effect .user [.«排除一般原路退款条款»]
      { required := [.«已消费»],
        excluded := [.«充分证据证明实质瑕疵或不符»] }] (sources := [3086])

-- 政策 · 明示不支持退款或不合商家退票预订取消政策时，平台对应的效果为排除一般原路退款条款
def paragraph_3191 : Clause :=
  clause 3191 "2)@3191" "e39ccb7363872fe8" [
    express .provider .effect .user [.«排除一般原路退款条款»]
      { alternatives := [.«明示不支持退款», .«不合商家退票预订取消政策»] }] (sources := [3086])
    (needs := ["商家退票及预订取消政策"])

-- 费用 · 部分场景且政策允许收费时，用户可能产生取消或退款费用
def paragraph_3226 : Clause :=
  clause 3226 "3)@3226" "44c160a637280250" [
    express .user .possibility .provider [.«产生取消或退款费用»] { required := [.«部分场景», .«政策允许收费»] },
    express .provider .priority .user [.«具体收费按订单»]
      { required := [.«部分场景»] }
      (takesPriority := ["一般费用说明"])] (sources := [3086])
    (needs := ["一般费用说明", "订单载明的取消及退款政策"])

-- 异常 · 存在高频大额退款等异常时，平台有权排查并基于交易风控延长退款时间等、视情要求解释及充分抗辩证据
def paragraph_3262 : Clause :=
  clause 3262 "4)@3262" "b99841ca87c53c7e" [
    express .provider .power .user [.«排查并基于交易风控延长退款时间等», .«视情要求解释及充分抗辩证据»]
      { required := [.«存在高频大额退款等异常»] }] (sources := [3086])

-- 退券 · 使用优惠券支付且发生退款时，平台适用顺序为依页面确认券能否退回重用
def paragraph_3370 : Clause :=
  clause 3370 "1)@3370" "082f9e4ca3816c29" [
    express .provider .priority .user [.«依页面确认券能否退回重用»]
      { required := [.«使用优惠券支付», .«发生退款»] }
      (takesPriority := ["一般退券规则"])]
    (needs := ["一般退券规则", "退款页面"])

-- 扣券 · 使用优惠券支付且发生退款时，平台对应的效果为退款总额先扣券额余下依流程退
def paragraph_3419 : Clause :=
  clause 3419 "2)@3419" "8b83046f41c53f19" [
    express .provider .effect .user [.«退款总额先扣券额余下依流程退»] { required := [.«使用优惠券支付», .«发生退款»] }]

-- 提示 · 平台对应的效果为仅协助非产销或服务提供者
def paragraph_3459 : Clause :=
  clause 3459 "7@3459" "d1ee65c5487a38dd" [
    express .provider .effect .user [.«仅协助非产销或服务提供者»],
    express .user .duty .provider [.«细读产品退票预订取消政策等»]
      { required := [.«购买门票商品服务»] }]
    (needs := ["商家规则"])

-- 代订 · 代订时，平台对应的效果为仅受托按要求向商家或第三方购买、不直接提供商品或服务
def paragraph_3589 : Clause :=
  clause 3589 "8@3589" "0b08a941f85b78dc" [
    express .provider .effect .user [.«仅受托按要求向商家或第三方购买», .«不直接提供商品或服务»] { required := [.«代订»] },
    express .user .duty .provider [.«下单前细读说明»] { required := [.«代订»] }]

-- 更新 · 市场突变或不可抗力等致信息不准或滞后时，平台尽力协助与商家沟通解决
def paragraph_3724 : Clause :=
  clause 3724 "9" "03a0dce668f0a210" [
    express .provider .effort .user [.«协助与商家沟通解决»] { required := [.«市场突变或不可抗力等致信息不准或滞后»] },
    express .provider .duty .user [.«按安心订保障约定处理»]
      { required := [.«市场突变或不可抗力等致信息不准或滞后», .«满足安心订条件»] }]
    (needs := ["安心订保障"])

-- 争议 · 使用高德门票服务时，用户应细读预订取消政策等并独立判断预订
def paragraph_3832 : Clause :=
  clause 3832 "10" "534fb67443f74cef" [
    express .user .duty .provider [.«细读预订取消政策等并独立判断预订»] { required := [.«使用高德门票服务»] },
    express .external .effect .user [.«由景区提供游览服务»],
    express .user .permission .provider [.«反映或投诉»] { required := [.«发现平台所列商品服务信息违法»] },
    express .provider .duty .user [.«核实处理»] { required := [.«收到所述反映投诉»] }] (needs := ["商家景区介绍及规则"])

-- 活动 · 平台可能提供折扣优惠活动
def paragraph_3986 : Clause :=
  clause 3986 "11" "294919314bb44aa8" [
    express .provider .possibility .user [.«提供折扣优惠活动»],
    express .user .power .provider [.«自主决定参与»],
    express .user .duty .provider [.«遵守活动规则»] { required := [.«选择参加»] },
    express .provider .power .user [.«设定活动规则»],
    express .provider .disclaimer .user [.«保证均能参加或享受»],
    express .provider .priority .user [.«按活动规则判断资格»]
      (takesPriority := ["一般参加条件"])]
    (needs := ["一般参加条件", "相应活动规则"])

-- 产权 · 平台对应的效果为自研运营系统并享有全部运营数据及软件专利商标形象标识技术等权利
def paragraph_4147 : Clause :=
  clause 4147 "1@4147" "0402f8ffb7586d18" [
    express .provider .effect .user [.«自研运营系统并享有全部运营数据及软件专利商标形象标识技术等权利»]]

-- 内容 · 平台发表体验讨论图片等及衍生品时，双方对应的效果为适用主条款的产权及所有权约定
def paragraph_4294 : Clause :=
  clause 4294 "2@4294" "f02798843622ad15" [
    express .parties .effect .provider [.«适用主条款的产权及所有权约定»]
      { required := [.«平台发表体验讨论图片等及衍生品»] }]
    (needs := ["高德服务条款@AGD"])

-- 保障 · 平台尽力尽最大努力用必要技术管理措施保障运行可靠交易秩序
def paragraph_4373 : Clause :=
  clause 4373 "1@4373" "c266b5bae3813eb5" [
    express .provider .effort .user [.«尽最大努力用必要技术管理措施保障运行可靠交易秩序»],
    express .provider .power .user [.«无须特别通知修改中断服务»] { required := [.«为优化交易秩序环境»] },
    express .provider .disclaimer .user [.«网络中断及缺陷责任»]
      { alternatives := [.«不可抗力致网络中断缺陷», .«非高德原因致网络中断缺陷»] }]

-- 场外 · 排除通过高德门票交易时，平台对应的效果为不属平台交易
def paragraph_4522 : Clause :=
  clause 4522 "2@4522" "489a843225f82898" [
    express .provider .effect .user [.«不属平台交易»] { excluded := [.«通过高德门票交易»] },
    express .provider .disclaimer .user [.«平台外交易责任»] { excluded := [.«通过高德门票交易»] }]

-- 担保 · 法律许可范围时，平台声明免于承担信息内容材料商品服务明示默示保证
def paragraph_4595 : Clause :=
  clause 4595 "3@4595" "c58d75d8c4400d1c" [
    express .provider .disclaimer .user [.«信息内容材料商品服务明示默示保证»] { required := [.«法律许可范围»] },
    express .provider .disclaimer .user [.«自身第三方原因致财产人身等损失»]
      { required := [.«用户或第三方原因导致»],
        excluded := [.«法律另有规定»] }]

-- 转托 · 排除影响正常使用时，平台可授权第三方提供原有服务
def paragraph_4721 : Clause :=
  clause 4721 "4@4721" "5c0907f346f9a387" [
    express .provider .permission .user [.«授权第三方提供原有服务»] { excluded := [.«影响正常使用»] },
    express .provider .disclaimer .user [.«变更服务责任»]
      { required := [.«已授权第三方提供原服务»],
        excluded := [.«影响正常使用»] }]

-- 恶意 · 利用退款规则取消订单，同时段重复下单或多次下单且不可能履约或其他恶意下单时，平台有权要求消除影响并赔偿损失
def paragraph_4797 : Clause :=
  clause 4797 "5@4797" "a84f4e70fc96d71e" [
    express .provider .power .user [.«要求消除影响并赔偿损失»]
      { required := [.«利用退款规则取消订单»],
        alternatives := [.«同时段重复下单», .«多次下单且不可能履约», .«其他恶意下单»] }]

-- 身份 · 购买门票商品服务时，用户应细读身份要求
def paragraph_4887 : Clause :=
  clause 4887 "6@4887" "f70b91240e1be45a" [
    express .user .duty .provider [.«细读身份要求»] { required := [.«购买门票商品服务»] },
    express .user .liability .provider [.«自担无法使用后果»] { required := [.«身份证明未及时提供或错误致不能使用»] }]

-- 保险 · 门票方或商家等为用户投保时，用户应细读保险合同尤其免责条款
def paragraph_4979 : Clause :=
  clause 4979 "7@4979" "38cf24e3cd0242d7" [
    express .user .duty .provider [.«细读保险合同尤其免责条款»] { required := [.«门票方或商家等为用户投保»] },
    express .user .duty .external [.«与保险公司协商处理»] { required := [.«保险履行纠纷»] },
    express .provider .disclaimer .user [.«保险责任»]]

-- 付款 · 提交订单，排除订单明确说明线下向商家直付时，用户应通过高德门票向商家支付
def paragraph_5095 : Clause :=
  clause 5095 "8@5095" "baa3f18e6f23d68f" [
    express .user .duty .external [.«通过高德门票向商家支付»]
      { required := [.«提交订单»],
        excluded := [.«订单明确说明线下向商家直付»] },
    express .user .duty .external [.«依与商家约定按时支付»] { required := [.«提交订单»] },
    express .provider .disclaimer .user [.«订单取消或无法履行责任»] { required := [.«延付或未成功付款致取消或不能履行»] }]

-- 履约 · 支付成功时，用户对应的效果为视为与商家合同成立
def paragraph_5251 : Clause :=
  clause 5251 "9@5251" "7a87f23dc73d9ccc" [
    express .user .effect .provider [.«视为与商家合同成立»] { required := [.«支付成功»] },
    express .user .duty .external [.«依约使用»] { required := [.«支付成功»] },
    express .user .duty .external [.«自行处理交易纠纷»] { required := [.«因购买与商家或第三方有纠纷»] },
    express .provider .effort .user [.«尽力协助»] { required := [.«因购买与商家或第三方有纠纷»] }]

-- 错误 · 商品信息或订单明显错误时，平台可能依诚信公平取消拒绝预订调整或退预付金额
def paragraph_5360 : Clause :=
  clause 5360 "10@5360" "93b2497bcceb2123" [
    express .provider .possibility .user [.«依诚信公平取消拒绝预订调整或退预付金额»] { required := [.«商品信息或订单明显错误»] }]

-- 安全 · 用户被建议保护信息账号资产
def paragraph_5468 : Clause :=
  clause 5468 "11@5468" "a63f044e83cd0f1e" [
    express .user .advice .provider [.«保护信息账号资产»],
    express .provider .disclaimer .user [.«手机故障欠费丢失借盗用或其他非自身原因损失»]
      { alternatives := [.«手机异常等被他人使用高德信息服务致损», .«其他非高德原因损失»] }]

-- 防诈 · 用户被建议勿买卖出租出借提供密码验证码核销码二维码等
def paragraph_5559 : Clause :=
  clause 5559 "12" "578a96b53a5866f9" [
    express .user .advice .provider [.«勿买卖出租出借提供密码验证码核销码二维码等»],
    express .user .advice .provider [.«及时报警并通知商家»] { required := [.«受电信诈骗致损»] },
    express .provider .duty .user [.«积极配合调查处理»] { required := [.«遭遇所述诈骗»] },
    express .provider .power .user [.«追究违法人员责任»] { required := [.«遭遇所述诈骗»] }]

-- 争议 · 双方对应的效果为中国法且不计冲突法
def paragraph_5702 : Clause :=
  clause 5702 "@5702" "466e691a59f9f32f" [
    express .parties .effect .provider [.«中国法且不计冲突法»],
    express .parties .duty .provider [.«友好协商»] { required := [.«使用条款或执行争议»] },
    express .parties .duty .provider [.«提交被告住所地法院»] { required := [.«使用条款或执行争议», .«协商不成»] }]

-- 联系 · 可经下列方式提意见建议
def paragraph_5820 : Clause :=
  clause 5820 "1@5820" "2158faf9afa529e1" [] (reason := "可经下列方式提意见建议")

-- 电话 · 用户可通过客服电话提意见建议
def paragraph_5860 : Clause :=
  clause 5860 "1@5860" "30bffdf8db6c0f80" [
    express .user .permission .provider [.«通过客服电话提意见建议»]] (sources := [5820])

-- 邮箱 · 用户可发客服邮件提意见建议
def paragraph_5878 : Clause :=
  clause 5878 "1@5878" "9d04977297fae24a" [
    express .user .permission .provider [.«发客服邮件提意见建议»]] (sources := [5820])

-- 历史 · 平台应专页存档历史版本供查阅
def paragraph_5909 : Clause :=
  clause 5909 "2@5909" "601e189368e422f9" [
    express .provider .duty .user [.«专页存档历史版本供查阅»]]

-- 提示 · 本附录均记录平台对游客的要求或提示，未评价任何医疗措施
def paragraph_5946 : Clause :=
  clause 5946 "@5946" "efeb742715388f61" [
    express .user .duty .provider [.«选票前读安全须知并游玩时遵守», .«另读景区页面和现场安全提示»],
    express .user .advice .provider [.«根据身体和医嘱判断»]
      { required := [.«另有未列疾病»] }]
    (needs := ["景区预订及安全提示"])

-- 出行 · 患病或怀孕或行动不便时，用户被建议行前体检遵医嘱谨慎出行
def paragraph_6148 : Clause :=
  clause 6148 "一.(一)" "a02618abde809eda" [
    express .user .advice .provider [.«行前体检遵医嘱谨慎出行»] { alternatives := [.«患病», .«怀孕», .«行动不便»] }]

-- 示例 · 列举传染性疾病
def paragraph_6201 : Clause :=
  clause 6201 "1@6201" "c4e5f8eec55b199a" [] (sources := [6148]) (reason := "列举传染性疾病")

-- 示例 · 列举心血管疾病
def paragraph_6234 : Clause :=
  clause 6234 "2@6234" "e9c5166b28643eec" [] (sources := [6148]) (reason := "列举心血管疾病")

-- 示例 · 列举脑血管疾病
def paragraph_6271 : Clause :=
  clause 6271 "3@6271" "982796ce31e5052c" [] (sources := [6148]) (reason := "列举脑血管疾病")

-- 示例 · 列举呼吸系统疾病
def paragraph_6298 : Clause :=
  clause 6298 "4@6298" "6e759cabda2cfb97" [] (sources := [6148]) (reason := "列举呼吸系统疾病")

-- 示例 · 原文归类仅作示例记录
def paragraph_6322 : Clause :=
  clause 6322 "5@6322" "a813d44476f28a6e" [] (sources := [6148]) (reason := "原文归类仅作示例记录")

-- 示例 · 列举严重贫血
def paragraph_6342 : Clause :=
  clause 6342 "6@6342" "43da0270b8752231" [] (sources := [6148]) (reason := "列举严重贫血")

-- 示例 · 指向大中型手术恢复期
def paragraph_6373 : Clause :=
  clause 6373 "7@6373" "12425f22c23d0add" [] (sources := [6148]) (reason := "指向大中型手术恢复期")

-- 示例 · 包括孕妇和行动不便者
def paragraph_6389 : Clause :=
  clause 6389 "8@6389" "9e087e48759e77a7" [] (sources := [6148]) (reason := "包括孕妇和行动不便者")

-- 老人 · 老年游客时，用户被建议谨慎选目的地
def paragraph_6401 : Clause :=
  clause 6401 "8.(二)" "4271de972b54c730" [
    express .user .advice .provider [.«谨慎选目的地»] { required := [.«老年游客»] },
    express .user .duty .provider [.«携带必需物品并遵守其他安全须知»] { required := [.«老年游客»] }]

-- 目的 · 老年游客时，用户被建议尽选古迹或休闲度假地
def paragraph_6501 : Clause :=
  clause 6501 "1@6501" "cb60a73e778627cd" [
    express .user .advice .provider [.«尽选古迹或休闲度假地»] { required := [.«老年游客»] }] (sources := [6401])

-- 体力 · 老年游客时，用户被建议尽选轻松观光类并慎选耗体力或危险活动
def paragraph_6538 : Clause :=
  clause 6538 "2@6538" "9abaf01c223dd23d" [
    express .user .advice .provider [.«尽选轻松观光类并慎选耗体力或危险活动»]
      { required := [.«老年游客»] }] (sources := [6401])

-- 准备 · 老年游客时，用户应带必要药品或急救器械
def paragraph_6614 : Clause :=
  clause 6614 "3@6614" "2d45a417c5e300ab" [
    express .user .duty .provider [.«带必要药品或急救器械»] { required := [.«老年游客»] }] (sources := [6401])

-- 慢病 · 老年游客且患所述慢性病时，用户被建议携带必要慢病药品
def paragraph_6632 : Clause :=
  clause 6632 "3(1)" "988237b1ea12ad7a" [
    express .user .advice .provider [.«携带必要慢病药品»]
      { required := [.«老年游客», .«患所述慢性病»] }] (sources := [6614])

-- 常备 · 举例常见病用药物品
def paragraph_6673 : Clause :=
  clause 6673 "3(2)" "6d79608587a9825d" [] (sources := [6614]) (reason := "举例常见病用药物品")

-- 衣物 · 老年游客时，用户应按天气带足衣物雨具
def paragraph_6753 : Clause :=
  clause 6753 "4@6753" "09da9ff55b385444" [
    express .user .duty .provider [.«按天气带足衣物雨具»] { required := [.«老年游客»] },
    express .user .advice .provider [.«选合脚柔软透气鞋»] { required := [.«老年游客»] }] (sources := [6401])

-- 陪伴 · 老年游客时，用户应家人陪同结伴照应
def paragraph_6816 : Clause :=
  clause 6816 "5@6816" "0f6bf2a0e9d782b4" [
    express .user .duty .provider [.«家人陪同结伴照应»] { required := [.«老年游客»] },
    express .user .advice .provider [.«不宜独行»] { required := [.«老年游客»] }] (sources := [6401])

-- 活动 · 老年游客时，用户被建议避免攀高跳跃及高速剧烈活动、带辅助用品
def paragraph_6854 : Clause :=
  clause 6854 "6@6854" "96e89414b1fa9ff4" [
    express .user .advice .provider [.«避免攀高跳跃及高速剧烈活动», .«带辅助用品»] { required := [.«老年游客»] },
    express .user .advice .provider [.«依提示及时就诊»]
      { required := [.«老年游客», .«发生意外»] }] (sources := [6401])

-- 儿童 · 未成年人被建议家属陪同游玩
def paragraph_6933 : Clause :=
  clause 6933 "6.(三)" "63e7121e8d5ddd12" [
    express .minor .advice .provider [.«家属陪同游玩»],
    express .minor .duty .provider [.«遵守其他及本节安全须知»]]

-- 目的 · 带儿童游览时，监护人应选择卫生条件好的地区
def paragraph_7037 : Clause :=
  clause 7037 "1@7037" "fb9f2883ba7d3ddf" [
    express .guardian .duty .provider [.«选择卫生条件好的地区»] { required := [.«带儿童游览»] },
    express .guardian .duty .provider [.«紧急送医»] { required := [.«儿童出现相关病症»] }] (sources := [6933])

-- 准备 · 带儿童游览时，监护人应备所列药品并了解应急措施
def paragraph_7092 : Clause :=
  clause 7092 "2@7092" "e2ff6327375cb97b" [
    express .guardian .duty .provider [.«备所列药品并了解应急措施»]
      { required := [.«带儿童游览»] }] (sources := [6933])

-- 陪伴 · 带儿童游览时，监护人应全程紧跟
def paragraph_7157 : Clause :=
  clause 7157 "3@7157" "53d9fa7645105db2" [
    express .guardian .duty .provider [.«全程紧跟»] { required := [.«带儿童游览»] },
    express .guardian .ban .provider [.«让儿童离开视野或触及范围»]
      { required := [.«带儿童游览»] }] (sources := [6933])

-- 活动 · 游览中时，未成年人不得私自攀高或水上高速剧烈活动
def paragraph_7193 : Clause :=
  clause 7193 "4@7193" "07c5c2a2cc0f3047" [
    express .minor .ban .provider [.«私自攀高或水上高速剧烈活动»] { required := [.«游览中»] }] (sources := [6933])

-- 意外 · 儿童发生所列运动伤害时，监护人应四十八小时内依附录处理
def paragraph_7242 : Clause :=
  clause 7242 "5@7242" "3ae5c5c622388cae" [
    express .guardian .duty .provider [.«四十八小时内依附录处理»]
      { required := [.«儿童发生所列运动伤害»] }] (sources := [6933])

-- 高危 · 选择高危项目时，用户被建议谨慎按自身情况选择并考虑高风险意外险
def paragraph_7331 : Clause :=
  clause 7331 "@7331" "893155eeb8a9308b" [
    express .user .advice .provider [.«谨慎按自身情况选择并考虑高风险意外险»] { required := [.«选择高危项目»] },
    express .user .ban .provider [.«参加高危活动»] { required := [.«饮酒»] },
    express .user .duty .provider [.«事前细读提示并在指定区活动»] { required := [.«参加高危项目»] }]

-- 漂流 · 患漂流所列疾病或饮酒或怀孕或身高一点二米以下儿童或五十五岁以上老人或漂流管理人员建议不宜时，用户不得参与漂流
def paragraph_7412 : Clause :=
  clause 7412 "二.(一)" "566511885c794137" [
    express .user .ban .provider [.«参与漂流»]
      { alternatives := [.«患漂流所列疾病», .«饮酒», .«怀孕», .«身高一点二米以下儿童», .«五十五岁以上老人», .«漂流管理人员建议不宜»] }] (sources := [7331])

-- 携带 · 漂流时，用户不得携带易碎玻璃或易燃易爆品进入河道
def paragraph_7524 : Clause :=
  clause 7524 "1@7524" "7e87c767ea303164" [
    express .user .ban .provider [.«携带易碎玻璃或易燃易爆品进入河道»] { required := [.«漂流»] }] (sources := [7412])

-- 着装 · 漂流时，用户被建议提前穿漂流服或泳装及软底鞋
def paragraph_7551 : Clause :=
  clause 7551 "2@7551" "dca94a64bbef2abc" [
    express .user .advice .provider [.«提前穿漂流服或泳装及软底鞋»] { required := [.«漂流»] }] (sources := [7412])

-- 装备 · 漂流时，用户被建议正确穿帽和救生衣并看标志
def paragraph_7589 : Clause :=
  clause 7589 "3@7589" "50016bf15e2262ae" [
    express .user .advice .provider [.«正确穿帽和救生衣并看标志»] { required := [.«漂流»] }] (sources := [7412])

-- 过程 · 引出漂流时的五项提示
def paragraph_7621 : Clause :=
  clause 7621 "4@7621" "09f5c4238d75baf1" [] (sources := [7412]) (reason := "引出漂流时的五项提示")

-- 嬉戏 · 漂流时，用户被建议避免过度打水仗嬉戏
def paragraph_7630 : Clause :=
  clause 7630 "4(1)" "f89844c8493b6d92" [
    express .user .advice .provider [.«避免过度打水仗嬉戏»] { required := [.«漂流»] }] (sources := [7621])

-- 游泳 · 漂流时，用户被建议避免进河游玩
def paragraph_7645 : Clause :=
  clause 7645 "4(2)" "3349750fcb7fda71" [
    express .user .advice .provider [.«避免进河游玩»] { required := [.«漂流»] }] (sources := [7621])

-- 防具 · 漂流时，用户不得脱下安全帽救生衣
def paragraph_7668 : Clause :=
  clause 7668 "4(3)" "bd4c79860849284d" [
    express .user .ban .provider [.«脱下安全帽救生衣»] { required := [.«漂流»] }] (sources := [7621])

-- 保管 · 漂流时，用户被建议勿随意转交丢弃艇帽
def paragraph_7684 : Clause :=
  clause 7684 "4(4)" "0f550b4c992244a0" [
    express .user .advice .provider [.«勿随意转交丢弃艇帽»] { required := [.«漂流»] }] (sources := [7621])

-- 兜底 · 漂流时，用户应注意其他事项
def paragraph_7710 : Clause :=
  clause 7710 "4(5)" "6a5e952212b89b63" [
    express .user .duty .provider [.«注意其他事项»]
      { required := [.«漂流»] }] (sources := [7621])
    (needs := ["其他漂流注意事项"])

-- 离艇 · 漂流时，用户不得离艇玩耍或独去危险地带
def paragraph_7723 : Clause :=
  clause 7723 "5@7723" "4bab9cae7ee7da5d" [
    express .user .ban .provider [.«离艇玩耍或独去危险地带»] { required := [.«漂流»] }] (sources := [7412])

-- 浮潜 · 饮酒或患浮潜条所列疾病或儿童未满十岁时，用户不得参加潜水
def paragraph_7750 : Clause :=
  clause 7750 "5.(二)" "a58f2fba4c1f3f42" [
    express .user .ban .provider [.«参加潜水»]
      { alternatives := [.«饮酒», .«患浮潜条所列疾病», .«儿童未满十岁»] }] (sources := [7331])

-- 器材 · 浮潜时，用户应备合格潜具等
def paragraph_7845 : Clause :=
  clause 7845 "1@7845" "c29f4a425dc93e7d" [
    express .user .duty .provider [.«备合格潜具等»] { required := [.«浮潜»] }] (sources := [7750])

-- 区域 · 浮潜时，用户应在指定区有教练或人员陪同并听指示
def paragraph_7877 : Clause :=
  clause 7877 "2@7877" "9ced9e74b8adcba7" [
    express .user .duty .provider [.«在指定区有教练或人员陪同并听指示»] { required := [.«浮潜»] }] (sources := [7750])

-- 时长 · 浮潜时，用户被建议按教练建议适量
def paragraph_7918 : Clause :=
  clause 7918 "3@7918" "8bb278972789f6b5" [
    express .user .advice .provider [.«按教练建议适量»] { required := [.«浮潜»] }] (sources := [7750])

-- 求助 · 浮潜且有紧急情况时，用户被建议立即就近求援
def paragraph_7946 : Clause :=
  clause 7946 "4@7946" "098d6a57f57a65f7" [
    express .user .advice .provider [.«立即就近求援»]
      { required := [.«浮潜», .«有紧急情况»] }] (sources := [7750])

-- 救援 · 浮潜且他人遇险时，用户被建议先评估能力
def paragraph_7965 : Clause :=
  clause 7965 "5@7965" "d0115afb13697fd6" [
    express .user .advice .provider [.«先评估能力»] { required := [.«浮潜», .«他人遇险»] },
    express .user .advice .provider [.«先呼救传浮具»]
      { required := [.«浮潜», .«他人遇险»],
        excluded := [.«有救援能力»] },
    express .user .advice .provider [.«尽带浮具»] { required := [.«浮潜», .«前往救援»] },
    express .user .duty .provider [.«先评估能力勿贸然救援»]
      { required := [.«浮潜», .«两人均在深水»] }] (sources := [7750])

-- 快艇 · 饮酒或患快艇条所列疾病时，用户不得参与快艇
def paragraph_8077 : Clause :=
  clause 8077 "5.(三)" "d148c58fc1d35d69" [
    express .user .ban .provider [.«参与快艇»]
      { alternatives := [.«饮酒», .«患快艇条所列疾病»] }] (sources := [7331])

-- 危品 · 快艇时，用户被建议勿带危险品
def paragraph_8143 : Clause :=
  clause 8143 "1@8143" "fac0aeb0f54b24de" [
    express .user .advice .provider [.«勿带危险品»] { required := [.«快艇»] }] (sources := [8077])

-- 救生 · 快艇时，用户应穿救生衣找安全绳
def paragraph_8173 : Clause :=
  clause 8173 "2@8173" "1a874891c4473b34" [
    express .user .duty .provider [.«穿救生衣找安全绳»] { required := [.«快艇»] },
    express .user .advice .provider [.«配合驾驶员救护»]
      { required := [.«快艇», .«翻艇落水»] }] (sources := [8077])

-- 上艇 · 上快艇时，用户被建议勿站缆绳附近且勿伸头手出艇
def paragraph_8220 : Clause :=
  clause 8220 "3@8220" "10f941d8116d37f4" [
    express .user .advice .provider [.«勿站缆绳附近且勿伸头手出艇»] { required := [.«上快艇»] }] (sources := [8077])

-- 船头 · 快艇，老年游客或儿童游客时，用户被建议勿坐船头
def paragraph_8270 : Clause :=
  clause 8270 "4@8270" "4b260f6ca4ae8cb7" [
    express .user .advice .provider [.«勿坐船头»]
      { required := [.«快艇»],
        alternatives := [.«老年游客», .«儿童游客»] }] (sources := [8077])

-- 下水 · 快艇，排除获准离艇时，用户不得途中离艇下水
def paragraph_8302 : Clause :=
  clause 8302 "5@8302" "acead01762d2d99b" [
    express .user .ban .provider [.«途中离艇下水»]
      { required := [.«快艇»],
        excluded := [.«获准离艇»] }] (sources := [8077])

-- 滑雪 · 患滑雪所列疾病或饮酒或怀孕或身高一点二米以下儿童或五十五岁以上老人或滑雪管理人员建议不宜时，用户不得参与滑雪
def paragraph_8326 : Clause :=
  clause 8326 "5.(四)" "bb6df2cd1267427d" [
    express .user .ban .provider [.«参与滑雪»]
      { alternatives := [.«患滑雪所列疾病», .«饮酒», .«怀孕», .«身高一点二米以下儿童», .«五十五岁以上老人», .«滑雪管理人员建议不宜»] }] (sources := [7331])

-- 保暖 · 滑雪时，用户应重点保暖易冻伤部位
def paragraph_8436 : Clause :=
  clause 8436 "1@8436" "e4dd28f463e2ece0" [
    express .user .duty .provider [.«重点保暖易冻伤部位»] { required := [.«滑雪»] }] (sources := [8326])

-- 准备 · 滑雪时，用户应事先热身
def paragraph_8497 : Clause :=
  clause 8497 "2@8497" "04378aa0f6cf55d9" [
    express .user .duty .provider [.«事先热身»] { required := [.«滑雪»] }] (sources := [8326])

-- 场地 · 滑雪时，用户应了解雪场设施标志遵从规定和指示
def paragraph_8523 : Clause :=
  clause 8523 "3@8523" "beca948be888627d" [
    express .user .duty .provider [.«了解雪场设施标志遵从规定和指示»] { required := [.«滑雪»] }] (sources := [8326])

-- 器材 · 滑雪时，用户应选合格器材且事先检查
def paragraph_8598 : Clause :=
  clause 8598 "4@8598" "b0a72ac0214c7300" [
    express .user .duty .provider [.«选合格器材且事先检查»] { required := [.«滑雪»] },
    express .user .advice .provider [.«停用器材»] { required := [.«滑雪», .«器材异常»] }] (sources := [8326])

-- 线路 · 滑雪时，用户应选安全路线
def paragraph_8667 : Clause :=
  clause 8667 "5@8667" "9426bd94966ab753" [
    express .user .duty .provider [.«选安全路线»] { required := [.«滑雪»] },
    express .user .ban .provider [.«擅离雪场或营地»] { required := [.«滑雪»] },
    express .user .duty .provider [.«用向导»] { required := [.«滑雪», .«雪区陌生»] }] (sources := [8326])

-- 间距 · 滑雪时，用户应熟悉规则且保持间距
def paragraph_8707 : Clause :=
  clause 8707 "6@8707" "edfd1cb868ad378f" [
    express .user .duty .provider [.«熟悉规则且保持间距»] { required := [.«滑雪»] },
    express .user .advice .provider [.«离开雪道»] { required := [.«滑雪», .«需休息»] }] (sources := [8326])

-- 滑草 · 患滑草条所列疾病或饮酒或怀孕或身高一点二米以下儿童时，用户被建议不宜参与滑草滑沙
def paragraph_8761 : Clause :=
  clause 8761 "6.(五)" "2273ab26c9d38501" [
    express .user .advice .provider [.«不宜参与滑草滑沙»]
      { alternatives := [.«患滑草条所列疾病», .«饮酒», .«怀孕», .«身高一点二米以下儿童»] }] (sources := [7331])

-- 护具 · 滑草滑沙时，用户被建议穿戴护具或专用器具
def paragraph_8840 : Clause :=
  clause 8840 "1@8840" "49b785176d190a90" [
    express .user .advice .provider [.«穿戴护具或专用器具»] { required := [.«滑草滑沙»] }] (sources := [8761])

-- 姿势 · 滑草滑沙时，用户应按要求踏板扶把前倾
def paragraph_8863 : Clause :=
  clause 8863 "2@8863" "4a0f543843c20e22" [
    express .user .duty .provider [.«按要求踏板扶把前倾»] { required := [.«滑草滑沙»] }] (sources := [8761])

-- 平衡 · 滑草滑沙时，用户被建议不乱动
def paragraph_8894 : Clause :=
  clause 8894 "3@8894" "de89a7aa67b2b41d" [
    express .user .advice .provider [.«不乱动»] { required := [.«滑草滑沙»] },
    express .user .duty .provider [.«转弯控制平衡»] { required := [.«滑草滑沙»] }] (sources := [8761])

-- 指示 · 滑草滑沙时，用户应严格听从工作人员指示
def paragraph_8937 : Clause :=
  clause 8937 "4@8937" "f6d53200b9e60bef" [
    express .user .duty .provider [.«严格听从工作人员指示»] { required := [.«滑草滑沙»] }] (sources := [8761])

-- 温泉 · 饮酒或过度疲劳或怀孕或生理期或术后未愈或患温泉条所列疾病时，用户被建议不宜参与温泉活动
def paragraph_8959 : Clause :=
  clause 8959 "4.(六)" "a05f28e6dc2e0071" [
    express .user .advice .provider [.«不宜参与温泉活动»]
      { alternatives := [.«饮酒», .«过度疲劳», .«怀孕», .«生理期», .«术后未愈», .«患温泉条所列疾病»] }] (sources := [7331])

-- 饮水 · 泡温泉时，用户应按附录要求前后补水
def paragraph_9074 : Clause :=
  clause 9074 "1@9074" "df85173e00551cc4" [
    express .user .duty .provider [.«按附录要求前后补水»] { required := [.«泡温泉»] }] (sources := [8959])

-- 间隔 · 饥饿或饭后时，用户被建议不宜浸泡温泉
def paragraph_9099 : Clause :=
  clause 9099 "2@9099" "bdcc4b0844c72f69" [
    express .user .advice .provider [.«不宜浸泡温泉»] { alternatives := [.«饥饿», .«饭后»] },
    express .user .advice .provider [.«餐后按提示间隔»]
      { required := [.«饭后», .«泡温泉»] }] (sources := [8959])

-- 饰品 · 泡温泉时，用户应入池摘贵重金属饰品
def paragraph_9127 : Clause :=
  clause 9127 "3@9127" "050287f40c5a76c0" [
    express .user .duty .provider [.«入池摘贵重金属饰品»] { required := [.«泡温泉»] }] (sources := [8959])

-- 时长 · 泡温泉时，用户被建议按提示限制每次浸泡时长
def paragraph_9149 : Clause :=
  clause 9149 "4@9149" "a0ff398834ff8fd1" [
    express .user .advice .provider [.«按提示限制每次浸泡时长»] { required := [.«泡温泉»] },
    express .user .duty .provider [.«依提示停止浸泡»]
      { required := [.«泡温泉», .«出现所列不适»] }] (sources := [8959])

-- 高空 · 患高空条所列疾病或怀孕或高龄老人或儿童游客或饮酒或身心不适应刺激时，用户被建议不宜参加高空项目
def paragraph_9197 : Clause :=
  clause 9197 "4.(七)" "100f6b316a1eee36" [
    express .user .advice .provider [.«不宜参加高空项目»]
      { alternatives := [.«患高空条所列疾病», .«怀孕», .«高龄老人», .«儿童游客», .«饮酒», .«身心不适应刺激»] },
    express .user .duty .provider [.«按身体情况选择»] { required := [.«高空游玩»] }] (sources := [7331])

-- 滑翔 · 初学滑翔时，用户应避开山坡
def paragraph_9329 : Clause :=
  clause 9329 "1(1)" "99ca2ffb25ec26c4" [
    express .user .duty .provider [.«避开山坡»] { required := [.«初学滑翔»] },
    express .user .advice .provider [.«在无遮挡宽平安全区练习»] { required := [.«初学滑翔»] }] (sources := [9197])

-- 天气 · 滑翔时，用户应关注气象并避开恶劣天气
def paragraph_9371 : Clause :=
  clause 9371 "1(2)" "b46325135b89219d" [
    express .user .duty .provider [.«关注气象并避开恶劣天气»] { required := [.«滑翔»] }] (sources := [9197])

-- 器材 · 滑翔时，用户应选合格用具避免随意改造
def paragraph_9404 : Clause :=
  clause 9404 "1(3)" "7473ebf444db20af" [
    express .user .duty .provider [.«选合格用具避免随意改造»] { required := [.«滑翔»] },
    express .user .duty .provider [.«试飞员试验后使用»]
      { required := [.«滑翔», .«改造器具»] }] (sources := [9197])

-- 咨询 · 滑翔时，用户应事先问当地飞行员
def paragraph_9443 : Clause :=
  clause 9443 "1(4)" "9c60cb4d547cd58c" [
    express .user .duty .provider [.«事先问当地飞行员»] { required := [.«滑翔»] }] (sources := [9197])

-- 饰品 · 乘坐过山车时，用户应事先取下易飞出易折断物品
def paragraph_9473 : Clause :=
  clause 9473 "2(1)" "cefbf7dccde2163f" [
    express .user .duty .provider [.«事先取下易飞出易折断物品»] { required := [.«乘坐过山车»] }] (sources := [9197])

-- 防护 · 乘坐过山车时，用户被建议乘坐中佩戴护具
def paragraph_9527 : Clause :=
  clause 9527 "2(2)" "e414b79c3a91777c" [
    express .user .advice .provider [.«乘坐中佩戴护具»] { required := [.«乘坐过山车»] }] (sources := [9197])

-- 气球 · 乘热气球时，用户被建议按所列时段选择避免大风季节
def paragraph_9573 : Clause :=
  clause 9573 "3(1)@9573" "ac3224d362c4ec98" [
    express .user .advice .provider [.«按所列时段选择避免大风季节»]
      { required := [.«乘热气球»] }] (sources := [9197])

-- 服装 · 乘热气球时，用户被建议选择所列衣帽长衣裤运动鞋
def paragraph_9631 : Clause :=
  clause 9631 "3(2)@9631" "fc39d22f57ca51a2" [
    express .user .advice .provider [.«选择所列衣帽长衣裤运动鞋»] { required := [.«乘热气球»] }] (sources := [9197])

-- 熄火 · 乘热气球且突然熄火时，用户应听飞行员指挥等待降落
def paragraph_9692 : Clause :=
  clause 9692 "3(3)" "328f040c662821ff" [
    express .user .duty .provider [.«听飞行员指挥等待降落»]
      { required := [.«乘热气球», .«突然熄火»] }] (sources := [9197])

-- 骑马 · 患骑马条所列疾病或饮酒或怀孕或六十岁以上身体状况不佳老人或骑马管理人员建议不宜时，用户不得参与骑马
def paragraph_9757 : Clause :=
  clause 9757 "3(3).(八)" "4020ef7aaf6546ee" [
    express .user .ban .provider [.«参与骑马»]
      { alternatives := [.«患骑马条所列疾病», .«饮酒», .«怀孕», .«六十岁以上身体状况不佳老人», .«骑马管理人员建议不宜»] }] (sources := [7331])

-- 指示 · 骑马时，用户应事先听马倌讲解安排
def paragraph_9861 : Clause :=
  clause 9861 "1@9861" "c431b47c91633d55" [
    express .user .duty .provider [.«事先听马倌讲解安排»] { required := [.«骑马»] }] (sources := [9757])

-- 进场 · 骑马时，用户被建议勿打伞或近马剧烈动作
def paragraph_9881 : Clause :=
  clause 9881 "2@9881" "e1a6c064229f554f" [
    express .user .advice .provider [.«勿打伞或近马剧烈动作»] { required := [.«骑马»] }] (sources := [9757])

-- 装备 · 骑马时，用户应戴头盔穿紧凑衣鞋
def paragraph_9922 : Clause :=
  clause 9922 "3@9922" "49a80f77504cd7c5" [
    express .user .duty .provider [.«戴头盔穿紧凑衣鞋»] { required := [.«骑马»] }] (sources := [9757])

-- 马镫 · 骑马时，用户应前脚掌踩镫握缰
def paragraph_9946 : Clause :=
  clause 9946 "4@9946" "f85afc70609bd047" [
    express .user .duty .provider [.«前脚掌踩镫握缰»] { required := [.«骑马»] },
    express .user .advice .provider [.«避免整脚入镫»] { required := [.«骑马»] }] (sources := [9757])

-- 攀岩 · 分目题称爬山，禁令正文限攀岩
def paragraph_10001 : Clause :=
  clause 10001 "4.(九)" "c1761f6bc2607fa1" [
    express .user .ban .provider [.«参与攀岩»]
      { alternatives := [.«患攀岩条所列疾病», .«饮酒», .«怀孕», .«六十岁以上身体状况不佳老人», .«攀岩管理人员建议不宜»] }] (sources := [7331])

-- 护具 · 攀岩时，用户应穿弹力衣防滑鞋戴护具
def paragraph_10105 : Clause :=
  clause 10105 "1@10105" "171c3d39f10e27ee" [
    express .user .duty .provider [.«穿弹力衣防滑鞋戴护具»] { required := [.«攀岩»] }] (sources := [10001])

-- 准备 · 攀岩时，用户应热身放松量力而行
def paragraph_10150 : Clause :=
  clause 10150 "2@10150" "5b89e2f87a3a9e56" [
    express .user .duty .provider [.«热身放松量力而行»] { required := [.«攀岩»] }] (sources := [10001])

-- 器材 · 攀岩时，用户应选合格用具并预检
def paragraph_10192 : Clause :=
  clause 10192 "3@10192" "4d5d73aa48523809" [
    express .user .duty .provider [.«选合格用具并预检»] { required := [.«攀岩»] }] (sources := [10001])

-- 高原 · 患高原条所列疾病或七岁以下儿童或六十五岁以上老人时，用户不得进入高原
def paragraph_10246 : Clause :=
  clause 10246 "@10246" "0f582d5106c6df04" [
    express .user .ban .provider [.«进入高原»]
      { alternatives := [.«患高原条所列疾病», .«七岁以下儿童», .«六十五岁以上老人»] },
    express .user .advice .provider [.«先严格体检»] { required := [.«拟进入高原»] }]

-- 准备 · 高原出游时，用户尽力尽量按医嘱备所列物品
def paragraph_10467 : Clause :=
  clause 10467 "1@10467" "8d0391d332d2bcef" [
    express .user .effort .provider [.«尽量按医嘱备所列物品»] { required := [.«高原出游»] },
    express .user .duty .provider [.«备所列其他药物»] { required := [.«高原出游»] }] (sources := [10246])

-- 衣物 · 高原出游时，用户应备防寒衣物及防紫外线用品
def paragraph_10546 : Clause :=
  clause 10546 "2@10546" "47316a0e4d1feec3" [
    express .user .duty .provider [.«备防寒衣物及防紫外线用品»] { required := [.«高原出游»] }] (sources := [10246])

-- 饮食 · 高原出游时，用户应保证睡眠避免油腻食物及酒
def paragraph_10591 : Clause :=
  clause 10591 "3@10591" "14e5f8fdeb6c04d4" [
    express .user .duty .provider [.«保证睡眠避免油腻食物及酒»] { required := [.«高原出游»] },
    express .user .advice .provider [.«选附录建议饮食»] { required := [.«高原出游»] }] (sources := [10246])

-- 升高 · 汽车或火车进入高原时，用户应按提示逐级控制日升高
def paragraph_10640 : Clause :=
  clause 10640 "4@10640" "731b4da85aaa7b01" [
    express .user .duty .provider [.«按提示逐级控制日升高»]
      { required := [.«汽车或火车进入高原»] }] (sources := [10246])

-- 活动 · 进高原途中或进入高原后时，用户被建议减少体力活动避免剧烈运动及情绪激动
def paragraph_10728 : Clause :=
  clause 10728 "5@10728" "c44168d689420963" [
    express .user .advice .provider [.«减少体力活动避免剧烈运动及情绪激动»]
      { alternatives := [.«进高原途中», .«进入高原后»] }] (sources := [10246])

-- 洗浴 · 初到高原数日时，用户被建议避免频繁洗浴
def paragraph_10766 : Clause :=
  clause 10766 "6@10766" "6afc3b0a28810937" [
    express .user .advice .provider [.«避免频繁洗浴»] { required := [.«初到高原数日»] }] (sources := [10246])

-- 应对 · 高原有较重反应时，用户应按所列提示及时处理并遵医嘱
def paragraph_10824 : Clause :=
  clause 10824 "7@10824" "418aae291fc57ffa" [
    express .user .duty .provider [.«按所列提示及时处理并遵医嘱»] { required := [.«高原有较重反应»] },
    express .user .duty .provider [.«依提示及时就医或转移»]
      { required := [.«高原出现所列严重症状»] }] (sources := [10246])

-- 投保 · 高原出游时，用户被建议考虑投保高原险
def paragraph_10955 : Clause :=
  clause 10955 "8@10955" "26c117f710574600" [
    express .user .advice .provider [.«考虑投保高原险»] { required := [.«高原出游»] }] (sources := [10246])

def agreement : Agreement where
  version := "alibaba-amap-tickets-cn-fd4bb26123cba7a3"
  operator := "北京易行出行旅游有限公司"
  clauses := [
    paragraph_62, paragraph_142, paragraph_314, paragraph_543,
    paragraph_630, paragraph_722, paragraph_794, paragraph_993,
    paragraph_1068, paragraph_1187, paragraph_1261, paragraph_1361,
    paragraph_1478, paragraph_1518, paragraph_1598, paragraph_1649,
    paragraph_1747, paragraph_1762, paragraph_1810, paragraph_1878,
    paragraph_1896, paragraph_2317, paragraph_2527, paragraph_2654,
    paragraph_2901, paragraph_3086, paragraph_3135, paragraph_3191,
    paragraph_3226, paragraph_3262, paragraph_3370, paragraph_3419,
    paragraph_3459, paragraph_3589, paragraph_3724, paragraph_3832,
    paragraph_3986, paragraph_4147, paragraph_4294, paragraph_4373,
    paragraph_4522, paragraph_4595, paragraph_4721, paragraph_4797,
    paragraph_4887, paragraph_4979, paragraph_5095, paragraph_5251,
    paragraph_5360, paragraph_5468, paragraph_5559, paragraph_5702,
    paragraph_5820, paragraph_5860, paragraph_5878, paragraph_5909,
    paragraph_5946, paragraph_6148, paragraph_6201, paragraph_6234,
    paragraph_6271, paragraph_6298, paragraph_6322, paragraph_6342,
    paragraph_6373, paragraph_6389, paragraph_6401, paragraph_6501,
    paragraph_6538, paragraph_6614, paragraph_6632, paragraph_6673,
    paragraph_6753, paragraph_6816, paragraph_6854, paragraph_6933,
    paragraph_7037, paragraph_7092, paragraph_7157, paragraph_7193,
    paragraph_7242, paragraph_7331, paragraph_7412, paragraph_7524,
    paragraph_7551, paragraph_7589, paragraph_7621, paragraph_7630,
    paragraph_7645, paragraph_7668, paragraph_7684, paragraph_7710,
    paragraph_7723, paragraph_7750, paragraph_7845, paragraph_7877,
    paragraph_7918, paragraph_7946, paragraph_7965, paragraph_8077,
    paragraph_8143, paragraph_8173, paragraph_8220, paragraph_8270,
    paragraph_8302, paragraph_8326, paragraph_8436, paragraph_8497,
    paragraph_8523, paragraph_8598, paragraph_8667, paragraph_8707,
    paragraph_8761, paragraph_8840, paragraph_8863, paragraph_8894,
    paragraph_8937, paragraph_8959, paragraph_9074, paragraph_9099,
    paragraph_9127, paragraph_9149, paragraph_9197, paragraph_9329,
    paragraph_9371, paragraph_9404, paragraph_9443, paragraph_9473,
    paragraph_9527, paragraph_9573, paragraph_9631, paragraph_9692,
    paragraph_9757, paragraph_9861, paragraph_9881, paragraph_9922,
    paragraph_9946, paragraph_10001, paragraph_10105, paragraph_10150,
    paragraph_10192, paragraph_10246, paragraph_10467, paragraph_10546,
    paragraph_10591, paragraph_10640, paragraph_10728, paragraph_10766,
    paragraph_10824, paragraph_10955]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Tickets.Effective20251128Hfd4bb261
