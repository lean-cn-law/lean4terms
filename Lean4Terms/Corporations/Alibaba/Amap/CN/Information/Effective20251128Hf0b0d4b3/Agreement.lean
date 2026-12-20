import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Information.Effective20251128Hf0b0d4b3

open Lean4Terms.Agreements

-- 主体 · 双方对应的效果为与北京高德云信科技有限公司签署信息服务条款
def paragraph_62 : Clause :=
  clause 62 "@62" "f6b63741b5e71efe" [
    express .parties .effect .provider [.«与北京高德云信科技有限公司签署信息服务条款»]]

-- 体系 · 用户应同守高德服务基本隐私和扩展处理规则
def paragraph_133 : Clause :=
  clause 133 "@133" "bd9ddeadbe7c443f" [
    express .user .duty .provider [.«同守高德服务基本隐私和扩展处理规则»],
    express .provider .priority .user [.«服务主条款优先»]
      { required := [.«两组条款冲突», .«主条款发布更晚»] }
      (takesPriority := ["信息服务条款"]),
    express .provider .priority .user [.«信息服务条款优先»]
      { required := [.«两组条款冲突»],
        alternatives := [.«信息服务条款发布更晚», .«发布时间相同»] }
      (takesPriority := ["高德服务条款@AGD"]),
    express .provider .priority .user [.«服务主条款补充»]
      { required := [.«信息服务条款待明确有歧义或未规定»] }
      (takesPriority := ["信息服务条款"]),
    express .provider .effect .user [.«场景条款规则及提示并入»]]
    (needs := ["信息服务条款", "高德服务条款@AGD", "高德地图基本功能隐私政策@AGP", "扩展功能个人信息处理规则", "具体场景条款"])

-- 修订 · 法规变化或服务变化或为提升服务质量时，平台有权必要时修订相关条款规则
def paragraph_393 : Clause :=
  clause 393 "@393" "17cedbb98c000b48" [
    express .provider .power .user [.«必要时修订相关条款规则»]
      { alternatives := [.«法规变化», .«服务变化», .«为提升服务质量»] },
    express .provider .duty .user [.«经公告界面邮件短信信件等合理醒目提前通知»] { required := [.«修订相关条款规则»] },
    express .parties .effect .provider [.«按更新说明日期实施通常不短于发布后七自然日»] { required := [.«修订相关条款规则»] },
    express .user .power .provider [.«生效日前联系反馈»] { required := [.«不同意变更»] },
    express .provider .duty .user [.«酌情调整变更»] { required := [.«反馈获采纳»] }] (needs := ["实际更新说明"])

-- 定义 · 平台对应的效果为为交易咨询提供在线浏览与信息技术服务、不直接参与具体交易咨询
def paragraph_622 : Clause :=
  clause 622 "1" "93fb62e87404b38a" [
    express .provider .effect .user [.«为交易咨询提供在线浏览与信息技术服务», .«不直接参与具体交易咨询»]]

-- 服务方 · 第三方对应的效果为合作并经高德提供交易咨询的个人法人组织为服务方
def paragraph_785 : Clause :=
  clause 785 "2" "ecbe071908cab62e" [
    express .external .effect .provider [.«合作并经高德提供交易咨询的个人法人组织为服务方»]]

-- 关联 · 相关主体对应的效果为直接间接控制被控制或同一主体控制为关联
def paragraph_904 : Clause :=
  clause 904 "3" "8e66b7aa60e44064" [
    express .group .effect .provider [.«直接间接控制被控制或同一主体控制为关联»]]

-- 投票 · 直接间接持有过半投票权时，相关主体对应的效果为构成控制
def paragraph_1027 : Clause :=
  clause 1027 "3(1)" "3ad7485c296163fe" [
    express .group .effect .provider [.«构成控制»] { required := [.«直接间接持有过半投票权»] }] (sources := [904])

-- 利润 · 直接间接享有过半可分配利润时，相关主体对应的效果为构成控制
def paragraph_1046 : Clause :=
  clause 1046 "3(2)" "bdd67c0616163403" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接享有过半可分配利润»] }] (sources := [904])

-- 董事 · 直接间接控制董事会半数以上成员组成时，相关主体对应的效果为构成控制
def paragraph_1067 : Clause :=
  clause 1067 "3(3)" "6ea0228fae618593" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接控制董事会半数以上成员组成»] }] (sources := [904])

-- 资本 · 直接间接持有过半注册资本时，相关主体对应的效果为构成控制
def paragraph_1091 : Clause :=
  clause 1091 "3(4)" "2aa0da67a622c9e4" [
    express .group .effect .provider [.«构成控制»] { required := [.«直接间接持有过半注册资本»] }] (sources := [904])

-- 账号 · 用户可注册或登录高德号使用
def paragraph_1119 : Clause :=
  clause 1119 "1@1119" "20d44416b32a79df" [
    express .user .permission .provider [.«注册或登录高德号使用»],
    express .user .duty .provider [.«遵守服务条款及账号信息规则»]
      { required := [.«使用高德账号»] }]
    (needs := ["高德服务条款@AGD", "高德账号服务个人信息处理规则@AGH"])

-- 委托 · 使用高德信息服务时，平台对应的效果为北京高德图强委托高德云信处理个人信息
def paragraph_1194 : Clause :=
  clause 1194 "2@1194" "fd1b35939524a701" [
    express .provider .effect .user [.«北京高德图强委托高德云信处理个人信息»] { required := [.«使用高德信息服务»] },
    express .provider .permission .user [.«按隐私政策及处理规则收集使用共享»] { required := [.«使用高德信息服务»] },
    express .provider .ban .user [.«超范围收集»]] (needs := ["高德隐私权政策", "个人信息处理规则"])

-- 未成年 · 未成年人应监护人细读同意后才使用或提供信息
def paragraph_1319 : Clause :=
  clause 1319 "3@1319" "b970377425ed7908" [
    express .minor .duty .provider [.«监护人细读同意后才使用或提供信息»]]

-- 营销 · 平台可能依据联系方式或订单发送广告促销等
def paragraph_1393 : Clause :=
  clause 1393 "4" "4c2632776a69463d" [
    express .provider .possibility .user [.«依据联系方式或订单发送广告促销等»],
    express .user .power .provider [.«按提供方式退订»] { required := [.«不愿接收商业信息»] }]

-- 更新 · 向服务方下单或咨询时，用户应保证资料真实完整准确
def paragraph_1493 : Clause :=
  clause 1493 "5" "e8560758de53f859" [
    express .user .duty .provider [.«保证资料真实完整准确»] { required := [.«向服务方下单或咨询»] },
    express .user .duty .provider [.«及时更新通知高德或服务方»] { required := [.«资料变更»] },
    express .provider .power .user [.«通知更正更新或停终服务»] { required := [.«检测抽查发现信息错假失效不全»] }]

-- 自主 · 用户可自选服务方购买或接受服务
def paragraph_1627 : Clause :=
  clause 1627 "6" "455ea2434a83c350" [
    express .user .permission .provider [.«自选服务方购买或接受服务»],
    express .provider .ban .user [.«强制购买»]]

-- 规范 · 使用信息服务时，用户应遵守法律法规
def paragraph_1668 : Clause :=
  clause 1668 "7" "8f44d45ee5dfbd1f" [
    express .user .duty .provider [.«遵守法律法规»] { required := [.«使用信息服务»] },
    express .user .ban .provider [.«违法干扰侵权及其他不当行为»] { required := [.«使用信息服务»] }]

-- 版权 · 使用信息服务时，用户不得擅自破解传播下载复制第三方软件等侵权
def paragraph_1746 : Clause :=
  clause 1746 "1)" "f6cdbc2003425b12" [
    express .user .ban .provider [.«擅自破解传播下载复制第三方软件等侵权»]
      { required := [.«使用信息服务»] }] (sources := [1668])

-- 干扰 · 使用信息服务时，用户不得侵权刷单作弊攻击套现刷信誉机器注册等进行交易或参加活动
def paragraph_1795 : Clause :=
  clause 1795 "2)" "d1b121b578dcb282" [
    express .user .ban .provider [.«侵权刷单作弊攻击套现刷信誉机器注册等进行交易或参加活动»]
      { required := [.«使用信息服务»] }] (sources := [1668])

-- 广告 · 使用信息服务时，用户不得私自传播广告
def paragraph_1891 : Clause :=
  clause 1891 "3)" "fa33d8fdd0b893e0" [
    express .user .ban .provider [.«私自传播广告»] { required := [.«使用信息服务»] }] (sources := [1668])

-- 评价 · 使用信息服务时，用户不得刷单帮提评价或借评价威胁敲诈
def paragraph_1904 : Clause :=
  clause 1904 "4)" "55b8d6a96ce58115" [
    express .user .ban .provider [.«刷单帮提评价或借评价威胁敲诈»]
      { required := [.«使用信息服务»] }] (sources := [1668])

-- 交易 · 使用信息服务时，用户不得超生活需要购买或恶买假分享倒卖虚假交易囤货等
def paragraph_1950 : Clause :=
  clause 1950 "5)" "5828f9d9be695327" [
    express .user .ban .provider [.«超生活需要购买或恶买假分享倒卖虚假交易囤货等»]
      { required := [.«使用信息服务»] }] (sources := [1668])

-- 工具 · 使用信息服务时，用户不得用爬虫工具等访问抓取储存缓存检索索引
def paragraph_2022 : Clause :=
  clause 2022 "6)" "62ad43802c33a267" [
    express .user .ban .provider [.«用爬虫工具等访问抓取储存缓存检索索引»]
      { required := [.«使用信息服务»] }] (sources := [1668])

-- 诚信 · 使用信息服务时，用户不得其他违背诚实信用行为
def paragraph_2101 : Clause :=
  clause 2101 "7)" "60d8bf6221f6a656" [
    express .user .ban .provider [.«其他违背诚实信用行为»] { required := [.«使用信息服务»] }] (sources := [1668])

-- 处置 · 存在上述不当行为且产生法律后果时，用户承担的责任为独担法律责任
def paragraph_2119 : Clause :=
  clause 2119 "8" "383ed097f14c7604" [
    express .user .liability .provider [.«独担法律责任»] { required := [.«存在上述不当行为», .«产生法律后果»] },
    express .provider .power .user [.«依法关单限制登录活动订购资格及收益提现回收收益封号等»] { required := [.«存在上述不当行为»] },
    express .provider .power .user [.«综合注册登录行为交易习惯行业惯例常识判定并依结果处理»],
    express .user .liability .provider [.«全赔财产名誉及合理维权费用»]
      { required := [.«此类不当行为致高德损失»] }] (sources := [1668])
    (needs := ["高德服务条款@AGD"])

-- 审核 · 平台应依法审慎审核服务方证照等并记录保存商品服务和交易资料
def paragraph_2540 : Clause :=
  clause 2540 "1@2540" "ed086e9bc5bc18b8" [
    express .provider .duty .user [.«依法审慎审核服务方证照等并记录保存商品服务和交易资料»],
    express .provider .effort .user [.«尽可能保障合法权益和体验»],
    express .provider .disclaimer .user [.«逐项审查保证质量安全合法真实准确»],
    express .user .duty .provider [.«谨慎判断»]]

-- 主体 · 平台对应的效果为仅协助非产销或服务提供者
def paragraph_2749 : Clause :=
  clause 2749 "2@2749" "2cda49931190f284" [
    express .provider .effect .user [.«仅协助非产销或服务提供者»],
    express .external .effect .user [.«提供所列商品信息订单服务及报销凭证»],
    express .provider .priority .user [.«按服务方反馈确定咨询订购结果»] (takesPriority := ["平台展示"]),
    express .user .duty .external [.«自行处理与服务方纠纷»] { required := [.«购买咨询争议»] },
    express .provider .effort .user [.«尽力协助»] { required := [.«购买咨询争议»] }] (needs := ["平台展示"])

-- 网络 · 通过接口或链接展示且网络原因时，平台可能接口更新延迟
def paragraph_2944 : Clause :=
  clause 2944 "3@2944" "77a3aeb719c0f6bc" [
    express .provider .possibility .user [.«接口更新延迟»] { required := [.«通过接口或链接展示», .«网络原因»] },
    express .provider .disclaimer .user [.«质量实时准确可用保证»] { required := [.«通过接口或链接展示»] }]

-- 纠纷 · 购买或咨询时，用户应细读介绍预订取消政策服务协议自主决定
def paragraph_3111 : Clause :=
  clause 3111 "4@3111" "8eee07e9a25b7279" [
    express .user .duty .provider [.«细读介绍预订取消政策服务协议自主决定»] { required := [.«购买或咨询»] },
    express .provider .disclaimer .user [.«生产销售服务方责任»] { required := [.«购买咨询争议», .«法律允许»] },
    express .provider .effort .user [.«协助沟通解决»] { required := [.«购买咨询争议»] },
    express .user .permission .provider [.«反映或投诉»] { required := [.«发现平台所列商品服务信息违法»] },
    express .provider .duty .user [.«核实处理»] { required := [.«收到所述反映投诉»] }] (needs := ["服务方说明及规则"])

-- 活动 · 平台可能提供折扣优惠活动
def paragraph_3416 : Clause :=
  clause 3416 "5@3416" "5cb91a90a75a924e" [
    express .provider .possibility .user [.«提供折扣优惠活动»],
    express .user .power .provider [.«自主决定参与»],
    express .user .duty .provider [.«遵守活动规则»] { required := [.«选择参加»] },
    express .provider .power .user [.«设定活动规则»],
    express .provider .disclaimer .user [.«保证均能参加或享受»],
    express .provider .priority .user [.«按活动规则判断资格»]
      (takesPriority := ["一般参加条件"])]
    (needs := ["一般参加条件", "相应活动规则"])

-- 选择 · 用户可在线浏览自主选择商品服务下单或咨询
def paragraph_3581 : Clause :=
  clause 3581 "1)@3581" "99527978a11e8b8e" [
    express .user .permission .provider [.«在线浏览自主选择商品服务下单或咨询»]]

-- 阅读 · 浏览商品服务信息时，用户应细读全部内容特别留意期限预约退款条件
def paragraph_3650 : Clause :=
  clause 3650 "2)@3650" "0918f2720f988c31" [
    express .user .duty .provider [.«细读全部内容特别留意期限预约退款条件»] { required := [.«浏览商品服务信息»] },
    express .user .duty .provider [.«全部接受后才下单或咨询»] { required := [.«下单或咨询»] }]

-- 成立 · 点击提交订单且系统确认成功时，用户对应的效果为与服务方合同成立
def paragraph_3820 : Clause :=
  clause 3820 "3)@3820" "7a4510a0621d91e0" [
    express .user .effect .provider [.«与服务方合同成立»] { required := [.«点击提交订单», .«系统确认成功»] },
    express .parties .effect .provider [.«服务方发布信息及确认订单构成合同»],
    express .user .effect .provider [.«视为知晓并接受合同»] { required := [.«提交订单»] },
    express .user .duty .external [.«依约履行»] { required := [.«合同成立»] },
    express .external .duty .user [.«依约履行»] { required := [.«合同成立»] },
    express .user .effect .provider [.«另须服务方确认才生效»] { required := [.«部分预订订单»] },
    express .provider .priority .user [.«确认结果以短信通知为准»]
      { required := [.«部分预订订单»] }
      (takesPriority := ["其他订单展示"]),
    express .provider .effect .user [.«已付款项原路退回»]
      { required := [.«订单未生效», .«已支付价款»] }]
    (needs := ["其他订单展示"])

-- 生效 · 下单且合同成立时，用户应按付款页通过第三方支付平台向服务方付款
def paragraph_4012 : Clause :=
  clause 4012 "1)@4012" "c23ee4bb455ab4ec" [
    express .user .duty .external [.«按付款页通过第三方支付平台向服务方付款»] { required := [.«下单», .«合同成立»] },
    express .external .effect .user [.«用户选定第三方平台提供支付»],
    express .user .effect .provider [.«支付成功方可生效»] { required := [.«下单», .«合同成立»] },
    express .user .effect .provider [.«无权要求提供团购商品服务»]
      { required := [.«下单»],
        excluded := [.«支付成功»] }]
    (needs := ["付款页提示"])

-- 金额 · 在线支付订单时，平台适用顺序为服务内容按页面展示
def paragraph_4152 : Clause :=
  clause 4152 "2)@4152" "12681a66234634f7" [
    express .provider .priority .user [.«服务内容按页面展示»]
      { required := [.«在线支付订单»] }
      (takesPriority := ["一般服务描述"]),
    express .provider .ban .user [.«另收其他费用»]
      { required := [.«在线支付订单»] }]
    (needs := ["一般服务描述", "订单页面"])

-- 凭证 · 合同生效时，用户可凭订单或核销码二维码获商品服务
def paragraph_4213 : Clause :=
  clause 4213 "1)@4213" "8d879f03dcbe0aa8" [
    express .user .permission .external [.«凭订单或核销码二维码获商品服务»] { required := [.«合同生效»] },
    express .user .duty .provider [.«按合同使用»],
    express .user .possibility .provider [.«凭证异常或无效»] { excluded := [.«按合同使用»] }]

-- 保管 · 用户应妥善保管订单或核销凭证
def paragraph_4307 : Clause :=
  clause 4307 "2)@4307" "d827c3cda304d278" [
    express .user .duty .provider [.«妥善保管订单或核销凭证»],
    express .user .liability .provider [.«自担未消费已核销等后果»] { required := [.«保管不善等致凭证泄露并造成后果»] }]

-- 有效 · 用户应约定期限内使用凭证
def paragraph_4412 : Clause :=
  clause 4412 "3)@4412" "7d818c8c14a3faad" [
    express .user .duty .provider [.«约定期限内使用凭证»],
    express .user .effect .provider [.«不能凭证要求提供商品服务»] { required := [.«已过有效期»] }]

-- 提供 · 为第三方设备核销时，平台可向第三方核销服务商提供券码
def paragraph_4480 : Clause :=
  clause 4480 "4)@4480" "ba655cfea71def17" [
    express .provider .permission .external [.«向第三方核销服务商提供券码»] { required := [.«为第三方设备核销»] }]

-- 解约 · 核实无法提供且不属特殊取消政策订单或特殊原因需变更且用户拒绝或其他明示可退情形时，用户对应的效果为与服务方合同解除
def paragraph_4542 : Clause :=
  clause 4542 "1)@4542" "fec6811c760fc3c1" [
    express .user .effect .provider [.«与服务方合同解除»]
      { alternatives := [.«核实无法提供且不属特殊取消政策订单», .«特殊原因需变更且用户拒绝», .«其他明示可退情形»] },
    express .user .claim .external [.«要求服务方退款»]
      { alternatives := [.«核实无法提供且不属特殊取消政策订单», .«特殊原因需变更且用户拒绝», .«其他明示可退情形»] }]

-- 障碍 · 不可抗力或服务方原因无法提供且高德核实属实，排除酒店等有特殊取消政策订单时，用户可请求要求服务方退款
def paragraph_4580 : Clause :=
  clause 4580 "1).a)" "f1433b13cc9e7912" [
    express .user .claim .external [.«要求服务方退款»]
      { required := [.«不可抗力或服务方原因无法提供», .«高德核实属实»],
        excluded := [.«酒店等有特殊取消政策订单»] },
    express .user .effect .provider [.«与服务方合同解除»]
      { required := [.«不可抗力或服务方原因无法提供», .«高德核实属实»],
        excluded := [.«酒店等有特殊取消政策订单»] }] (sources := [4542])

-- 变更 · 客观变化页面错误系统故障等需修改合同且拒绝变更时，用户可请求要求服务方退款
def paragraph_4641 : Clause :=
  clause 4641 "1).b)" "8e696d18174bcf55" [
    express .user .claim .external [.«要求服务方退款»] { required := [.«客观变化页面错误系统故障等需修改合同», .«拒绝变更»] },
    express .user .effect .provider [.«与服务方合同解除»]
      { required := [.«客观变化页面错误系统故障等需修改合同», .«拒绝变更»] }] (sources := [4542])

-- 明示 · 其他明示可退情形时，用户可请求要求服务方退款
def paragraph_4702 : Clause :=
  clause 4702 "1).c)" "a57757ab48e6eec4" [
    express .user .claim .external [.«要求服务方退款»] { required := [.«其他明示可退情形»] },
    express .user .effect .provider [.«与服务方合同解除»] { required := [.«其他明示可退情形»] }] (sources := [4542])

-- 费用 · 该分目写可能收费，不能据此直接加入独立退款事由
def paragraph_4721 : Clause :=
  clause 4721 "1).d)" "0d2c3780b3001ba6" [
    express .user .possibility .provider [.«产生取消或退款费用»] { required := [.«部分预订订单», .«政策允许收费»] },
    express .provider .priority .user [.«具体收费按订单»]
      { required := [.«部分预订订单»] }
      (takesPriority := ["一般费用说明"])] (sources := [4542])
    (needs := ["一般费用说明", "订单载明的取消及退款政策"])

-- 拒绝 · 已实际消费后要求退款，排除提供服务时违法或严重质量问题时，第三方有权原则上拒绝退款
def paragraph_4767 : Clause :=
  clause 4767 "2)@4767" "c485ea89f5eb8b52" [
    express .external .power .user [.«原则上拒绝退款»]
      { required := [.«已实际消费后要求退款»],
        excluded := [.«提供服务时违法», .«严重质量问题»] },
    express .user .duty .external [.«先联系服务方»] { required := [.«消费时有其他特殊情况需退款»] },
    express .provider .possibility .user [.«视情帮助联系服务方»] { required := [.«消费时有其他特殊情况需退款»] },
    express .provider .disclaimer .user [.«代服务方承担责任»] { required := [.«消费时有其他特殊情况需退款»] }]

-- 原路 · 仅就有明确返还条件的通常情形，异常可能延时不视作永久拒绝
def paragraph_4949 : Clause :=
  clause 4949 "3)@4949" "2de6152dc5c1e030" [
    express .provider .effect .user [.«退款沿支付原路退至支付账户»]
      { required := [.«申请符合退款条件»],
        excluded := [.«已消费且缺充分证据证明实质瑕疵或不符», .«明示不支持退款», .«不合服务方取消或退款政策», .«存在高频大额退款等异常»] }]

-- 消费 · 已消费，排除充分证据证明实质瑕疵或不符时，平台对应的效果为排除一般原路退款条款
def paragraph_5000 : Clause :=
  clause 5000 "3).a)" "644cf6ea911e6eb4" [
    express .provider .effect .user [.«排除一般原路退款条款»]
      { required := [.«已消费»],
        excluded := [.«充分证据证明实质瑕疵或不符»] }] (sources := [4949])

-- 政策 · 明示不支持退款或不合服务方取消或退款政策时，平台对应的效果为排除一般原路退款条款
def paragraph_5059 : Clause :=
  clause 5059 "3).b)" "08a810f50a790cce" [
    express .provider .effect .user [.«排除一般原路退款条款»]
      { alternatives := [.«明示不支持退款», .«不合服务方取消或退款政策»] }] (sources := [4949])
    (needs := ["服务方取消退款政策"])

-- 异常 · 存在高频大额退款等异常时，平台有权排查并基于交易风控延长退款时间等、视情要求解释及充分抗辩证据
def paragraph_5093 : Clause :=
  clause 5093 "3).c)" "492e2aa04251f201" [
    express .provider .power .user [.«排查并基于交易风控延长退款时间等», .«视情要求解释及充分抗辩证据»]
      { required := [.«存在高频大额退款等异常»] }] (sources := [4949])

-- 提示 · 依性质不可退时，第三方应声明不接受退款
def paragraph_5190 : Clause :=
  clause 5190 "4)@5190" "d926b3db96fad111" [
    express .external .duty .provider [.«声明不接受退款»] { required := [.«依性质不可退»] },
    express .user .effect .provider [.«视为确认不宜退货退款»] { required := [.«依性质不可退», .«点击购买»] },
    express .user .duty .provider [.«遵守协议和商品说明»] { required := [.«退款进行中»] }] (needs := ["商品服务信息"])

-- 退券 · 使用优惠券支付且发生退款时，平台适用顺序为依页面确认券能否退回重用
def paragraph_5301 : Clause :=
  clause 5301 "5).a)" "9fe05e2ebb5dccd3" [
    express .provider .priority .user [.«依页面确认券能否退回重用»]
      { required := [.«使用优惠券支付», .«发生退款»] }
      (takesPriority := ["一般退券规则"])]
    (needs := ["一般退券规则", "退款页面"])

-- 扣券 · 使用优惠券支付且发生退款时，平台对应的效果为退款总额先扣券额余下依流程退
def paragraph_5350 : Clause :=
  clause 5350 "5).b)" "0ef74c6aa5fda5d2" [
    express .provider .effect .user [.«退款总额先扣券额余下依流程退»] { required := [.«使用优惠券支付», .«发生退款»] }]

-- 数据 · 平台对应的效果为自研运营页面系统及提供技术支持
def paragraph_5398 : Clause :=
  clause 5398 "1@5398" "8ffd69ebf698a509" [
    express .provider .effect .user [.«自研运营页面系统及提供技术支持»],
    express .group .effect .provider [.«高德及关联公司享有过程中全部数据信息权利»]]

-- 技术 · 相关主体对应的效果为高德及关联公司享有相关技术商标形象等权利
def paragraph_5470 : Clause :=
  clause 5470 "2@5470" "630c0390fdee9747" [
    express .group .effect .provider [.«高德及关联公司享有相关技术商标形象等权利»]]

-- 保障 · 平台尽力尽最大努力用必要技术管理措施保障运行可靠交易秩序
def paragraph_5562 : Clause :=
  clause 5562 "1@5562" "04d1e81129102303" [
    express .provider .effort .user [.«尽最大努力用必要技术管理措施保障运行可靠交易秩序»],
    express .provider .power .user [.«无须特别通知修改中断服务»] { required := [.«为优化交易秩序环境»] },
    express .provider .disclaimer .user [.«网络中断及缺陷责任»]
      { alternatives := [.«不可抗力致网络中断缺陷», .«非高德原因致网络中断缺陷»] }]

-- 场外 · 排除通过高德和服务方交易或咨询时，平台对应的效果为不属平台交易咨询
def paragraph_5703 : Clause :=
  clause 5703 "2@5703" "abc138fe2e5ab8fc" [
    express .provider .effect .user [.«不属平台交易咨询»] { excluded := [.«通过高德和服务方交易或咨询»] },
    express .provider .disclaimer .user [.«平台外交易咨询责任»] { excluded := [.«通过高德和服务方交易或咨询»] }]

-- 担保 · 法律许可范围时，平台声明免于承担信息内容材料商品服务明示默示保证
def paragraph_5778 : Clause :=
  clause 5778 "3@5778" "4f70a13aa85aa3db" [
    express .provider .disclaimer .user [.«信息内容材料商品服务明示默示保证»] { required := [.«法律许可范围»] },
    express .provider .disclaimer .user [.«自身第三方原因致财产人身等损失»]
      { required := [.«用户或第三方原因导致»],
        excluded := [.«法律另有规定»] }]

-- 转托 · 排除影响正常使用时，平台可授权第三方提供原有服务
def paragraph_5933 : Clause :=
  clause 5933 "4@5933" "18b32bb6726ae80d" [
    express .provider .permission .user [.«授权第三方提供原有服务»] { excluded := [.«影响正常使用»] },
    express .provider .disclaimer .user [.«变更服务责任»]
      { required := [.«已授权第三方提供原服务»],
        excluded := [.«影响正常使用»] }]

-- 错误 · 商品信息或订单明显错误时，平台可能依诚信公平取消拒绝预订调整或退预付金额
def paragraph_6005 : Clause :=
  clause 6005 "5@6005" "c87ef54bee3f7ab1" [
    express .provider .possibility .user [.«依诚信公平取消拒绝预订调整或退预付金额»] { required := [.«商品信息或订单明显错误»] }]

-- 安全 · 用户被建议保护信息账号资产、勿买卖租借提供凭证
def paragraph_6117 : Clause :=
  clause 6117 "6@6117" "00a7f7364d571f3f" [
    express .user .advice .provider [.«保护信息账号资产», .«勿买卖租借提供凭证»],
    express .provider .disclaimer .user [.«手机故障欠费丢失借盗用或其他非自身原因损失»]
      { alternatives := [.«手机异常等致被他人使用服务而损失», .«其他非高德原因损失»] },
    express .user .advice .provider [.«及时报警并通知服务方»] { required := [.«受电信诈骗致损»] },
    express .provider .duty .user [.«积极配合调查处理»] { required := [.«遭遇所述诈骗»] },
    express .provider .power .user [.«追究违法人员责任»] { required := [.«遭遇所述诈骗»] }]

-- 协商 · 平台声明免于承担服务方交易咨询保证
def paragraph_6349 : Clause :=
  clause 6349 "1@6349" "bfef75e3cdafa0d8" [
    express .provider .disclaimer .user [.«服务方交易咨询保证»],
    express .user .duty .external [.«自行与服务方确定权责解决争议»] { required := [.«购买咨询争议»] },
    express .provider .permission .user [.«依法协助协商调解»] { required := [.«购买咨询争议»] },
    express .provider .power .user [.«电话站内信邮件等向双方了解情况并必要通知对方»] { required := [.«购买咨询争议»] },
    express .user .claim .provider [.«经司法执法机关要求提供相关资料»] { required := [.«购买咨询争议»] },
    express .provider .noDuty .user [.«承担与服务方争议责任»] { required := [.«购买咨询争议»] }]

-- 争议 · 排除前述服务方争议时，双方对应的效果为中国法且不计冲突法
def paragraph_6584 : Clause :=
  clause 6584 "2@6584" "a386a8d6f8420088" [
    express .parties .effect .provider [.«中国法且不计冲突法»] { excluded := [.«前述服务方争议»] },
    express .parties .duty .provider [.«友好协商»]
      { required := [.«使用条款或执行争议»],
        excluded := [.«前述服务方争议»] },
    express .parties .duty .provider [.«提交被告住所地法院»]
      { required := [.«使用条款或执行争议», .«协商不成»],
        excluded := [.«前述服务方争议»] }] (sources := [6349])

-- 联系 · 可经下列方式提意见建议
def paragraph_6718 : Clause :=
  clause 6718 "1@6718" "2bd5532265d213c8" [] (reason := "可经下列方式提意见建议")

-- 电话 · 用户可通过客服电话提意见建议
def paragraph_6758 : Clause :=
  clause 6758 "1@6758" "30bffdf8db6c0f80" [
    express .user .permission .provider [.«通过客服电话提意见建议»]] (sources := [6718])

-- 邮箱 · 用户可发客服邮件提意见建议
def paragraph_6776 : Clause :=
  clause 6776 "1@6776" "9d04977297fae24a" [
    express .user .permission .provider [.«发客服邮件提意见建议»]] (sources := [6718])

-- 历史 · 平台应专页存档历史版本供查阅
def paragraph_6807 : Clause :=
  clause 6807 "2@6807" "601e189368e422f9" [
    express .provider .duty .user [.«专页存档历史版本供查阅»]]

-- 救援 · 引用道路救援服务条款
def paragraph_6849 : Clause :=
  clause 6849 "1@6849" "abe55cc3b9cd5cce" [] (needs := ["道路救援服务条款"]) (reason := "引用道路救援服务条款")

-- 估值 · 引用车辆估值服务条款
def paragraph_6862 : Clause :=
  clause 6862 "2@6862" "fb06b4ee1283327b" [] (needs := ["车辆估值服务条款"]) (reason := "引用车辆估值服务条款")

-- 订座 · 引用代订座用户授权
def paragraph_6875 : Clause :=
  clause 6875 "3@6875" "85b8964e49d69ee3" [] (needs := ["代订座服务用户授权协议"]) (reason := "引用代订座用户授权")

-- 订票 · 引用交通票务第三方服务
def paragraph_6891 : Clause :=
  clause 6891 "4@6891" "f3762504e7931b03" [] (needs := ["机票火车票客车票用户服务协议@AGZ"]) (reason := "引用交通票务第三方服务")

-- 后付 · 引用先享后付服务
def paragraph_6910 : Clause :=
  clause 6910 "5@6910" "719fdcf407e9cae5" [] (needs := ["先享后付服务条款"]) (reason := "引用先享后付服务")

def agreement : Agreement where
  version := "alibaba-amap-information-cn-f0b0d4b3c09c30bb"
  operator := "北京高德云信科技有限公司"
  clauses := [
    paragraph_62, paragraph_133, paragraph_393, paragraph_622,
    paragraph_785, paragraph_904, paragraph_1027, paragraph_1046,
    paragraph_1067, paragraph_1091, paragraph_1119, paragraph_1194,
    paragraph_1319, paragraph_1393, paragraph_1493, paragraph_1627,
    paragraph_1668, paragraph_1746, paragraph_1795, paragraph_1891,
    paragraph_1904, paragraph_1950, paragraph_2022, paragraph_2101,
    paragraph_2119, paragraph_2540, paragraph_2749, paragraph_2944,
    paragraph_3111, paragraph_3416, paragraph_3581, paragraph_3650,
    paragraph_3820, paragraph_4012, paragraph_4152, paragraph_4213,
    paragraph_4307, paragraph_4412, paragraph_4480, paragraph_4542,
    paragraph_4580, paragraph_4641, paragraph_4702, paragraph_4721,
    paragraph_4767, paragraph_4949, paragraph_5000, paragraph_5059,
    paragraph_5093, paragraph_5190, paragraph_5301, paragraph_5350,
    paragraph_5398, paragraph_5470, paragraph_5562, paragraph_5703,
    paragraph_5778, paragraph_5933, paragraph_6005, paragraph_6117,
    paragraph_6349, paragraph_6584, paragraph_6718, paragraph_6758,
    paragraph_6776, paragraph_6807, paragraph_6849, paragraph_6862,
    paragraph_6875, paragraph_6891, paragraph_6910]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Information.Effective20251128Hf0b0d4b3
