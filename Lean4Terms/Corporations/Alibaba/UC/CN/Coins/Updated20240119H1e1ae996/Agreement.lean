import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.Coins.Updated20240119H1e1ae996

open Lean4Terms.Agreements

-- 签约 · 所引协议简称不同，另核实际指向版本
def paragraph_32 : Clause :=
  clause 32 "@32" "c2df0c946552a55a" [
    express .user .duty .provider [.«充值前仔细阅读含重点权益内容»],
    express .parties .effect .provider [.«相关规则及不时发布的规则为组成部分»],
    express .user .effect .provider [.«视为接受遵守相关条款»] { required := [.«使用充值服务»] },
    express .user .duty .provider [.«停止充值并按约联系»]
      { alternatives := [.«有疑问», .«不同意协议»] }]
    (needs := ["UC浏览器软件许可协议", "UC账号服务协议@AUG", "UC隐私政策", "平台其他规则"])

-- 监护 · 平台被建议不鼓励未成年人充值
def paragraph_373 : Clause :=
  clause 373 "@373" "49e4696423f1c577" [
    express .provider .advice .user [.«不鼓励未成年人充值»],
    express .minor .ban .provider [.«使用充值服务»] { excluded := [.«委托监护人操作», .«监护人明示同意»] }]

-- 虚拟 · 用户可在直播短剧等指定功能消费U币
def paragraph_438 : Clause :=
  clause 438 "1" "e072b8465659363c" [
    express .user .permission .provider [.«在直播短剧等指定功能消费U币»],
    express .provider .priority .user [.«可购买内容»]
      (takesPriority := ["产品服务页面"])]
    (needs := ["产品服务页面"])

-- 范围 · 用户可能其他虚拟币不能跨业务使用
def paragraph_519 : Clause :=
  clause 519 "2" "637caf9dd439f889" [
    express .user .possibility .provider [.«其他虚拟币不能跨业务使用»],
    express .user .ban .provider [.«在非指定功能使用U币», .«交易或转让U币»],
    express .provider .power .user [.«采取冻结注销等适当措施»] { alternatives := [.«超范围使用U币», .«交易或转让U币»] },
    express .provider .noDuty .user [.«事先通知»] { alternatives := [.«超范围使用U币», .«交易或转让U币»] }]

-- 比例 · 平台适用顺序为充值规则含兑换比例
def paragraph_687 : Clause :=
  clause 687 "3" "1ac8f86e23b79f01" [
    express .provider .priority .user [.«充值规则含兑换比例»] (takesPriority := ["充值时即时公示"]),
    express .provider .power .user [.«单方变更调整中止终止充值规则»]
      { alternatives := [.«依法规或主管要求», .«渠道手续费或业务等需要»] },
    express .user .permission .provider [.«即时终止购买»],
    express .user .effect .provider [.«视为同意充值规则及变更中止终止等»]
      { excluded := [.«即时终止购买»] }]
    (needs := ["充值时即时公示"])

-- 费用 · 平台对应的效果为由平台或指定方收款
def paragraph_858 : Clause :=
  clause 858 "4" "be42bdf6017f19b2" [
    express .provider .effect .user [.«由平台或指定方收款»],
    express .external .possibility .provider [.«按渠道标准收费»] { required := [.«充值»] },
    express .user .duty .provider [.«注意手续费并按需选渠道»]]

-- 误充 · 用户应按需购币并核对账号手机金额等
def paragraph_967 : Clause :=
  clause 967 "5" "2ad88f6861061f1c" [
    express .user .duty .provider [.«按需购币并核对账号手机金额等»],
    express .user .liability .provider [.«误充损失»] { required := [.«自身账号金额操作错误或不明计费等致损»] },
    express .provider .effect .user [.«不补偿或赔偿»] { required := [.«自身账号金额操作错误或不明计费等致损»] }]

-- 途径 · 用户应使用指定官方渠道
def paragraph_1185 : Clause :=
  clause 1185 "6" "1638d983eecde363" [
    express .user .duty .provider [.«使用指定官方渠道»],
    express .provider .disclaimer .user [.«顺利正确完成保证»] { required := [.«非指定或非法充值»] },
    express .user .liability .provider [.«自行处理承担责任»] { required := [.«非指定或非法充值致自己或第三人损失»] },
    express .provider .effect .user [.«不补偿或赔偿»] { required := [.«非指定或非法充值致自己或第三人损失»] },
    express .provider .power .user [.«随时中止权限冻结余额封禁或禁止充值»] { required := [.«非指定或非法充值»] }]

-- 纠正 · 发现处理错误时，平台有权纠正任何原因处理错误
def paragraph_1376 : Clause :=
  clause 1376 "7" "e1c0f46dc0be07e0" [
    express .provider .power .user [.«纠正任何原因处理错误»] { required := [.«发现处理错误»] },
    express .provider .duty .user [.«尽快补足账户差额»] { required := [.«已确认处理错误», .«纠正措施导致少收»] },
    express .provider .power .user [.«直接扣除账户差额»] { required := [.«错误导致多收»] }]

-- 限制 · 平台有权基于安全策略惯例等设限额次数等限制和提醒
def paragraph_1564 : Clause :=
  clause 1564 "1@1564" "867707c82d93512e" [
    express .provider .power .user [.«基于安全策略惯例等设限额次数等限制和提醒»]]

-- 第三方 · 涉第三方服务时，用户应同时同意遵守第三方协议规则
def paragraph_1637 : Clause :=
  clause 1637 "2@1637" "786678429dc75874" [
    express .user .duty .provider [.«同时同意遵守第三方协议规则»] { required := [.«涉第三方服务»] },
    express .user .duty .external [.«自行解决第三方争议»] { required := [.«发生第三方服务争议»] },
    express .provider .disclaimer .userOrThird [.«第三方服务争议责任»]] (needs := ["第三方协议"])

-- 本人 · 自身原因致购买失败或出错时，用户承担的责任为自身原因购买失败或出错损失责任
def paragraph_1755 : Clause :=
  clause 1755 "3@1755" "5f31391d6466e9a5" [
    express .user .liability .provider [.«自身原因购买失败或出错损失责任»] { required := [.«自身原因致购买失败或出错»] },
    express .provider .disclaimer .user [.«购买失败或出错责任»] { required := [.«自身原因致购买失败或出错»] }]

-- 账号 · 账号失效丢失或封停致损时，用户对应的效果为属自身原因
def paragraph_1835 : Clause :=
  clause 1835 "3(1)" "737ffd75cc2da6f5" [
    express .user .effect .provider [.«属自身原因»] { required := [.«账号失效丢失或封停致损»] }] (sources := [1755])

-- 支付 · 绑定支付或银行账户原因致损时，用户对应的效果为属自身原因
def paragraph_1854 : Clause :=
  clause 1854 "3(2)" "3580962ac1eb5ddf" [
    express .user .effect .provider [.«属自身原因»]
      { required := [.«绑定支付或银行账户原因致损»] }] (sources := [1755])

-- 密码 · 密码告知他人致损时，用户对应的效果为属自身原因
def paragraph_1923 : Clause :=
  clause 1923 "3(3)" "f6e2c9d037fc39a7" [
    express .user .effect .provider [.«属自身原因»] { required := [.«密码告知他人致损»] }] (sources := [1755])

-- 过错 · 故意或重大过失致损时，用户对应的效果为属自身原因
def paragraph_1943 : Clause :=
  clause 1943 "3(4)" "b1cd9f54ea179403" [
    express .user .effect .provider [.«属自身原因»] { required := [.«故意或重大过失致损»] }] (sources := [1755])

-- 免责 · 以下列举不能充值或虚拟财产丢失情形
def paragraph_1968 : Clause :=
  clause 1968 "4@1968" "df898fcc4393bc1f" [] (reason := "以下列举不能充值或虚拟财产丢失情形")

-- 维护 · 公告的停机维护升级调整致不能充值或丢失虚拟财产时，平台声明免于承担损害赔偿责任
def paragraph_2032 : Clause :=
  clause 2032 "4(1)" "f8429d275d71a087" [
    express .provider .disclaimer .user [.«损害赔偿责任»]
      { required := [.«公告的停机维护升级调整致不能充值或丢失虚拟财产»] }] (sources := [1968])

-- 通讯 · 通讯设备故障不能传输致不能充值或丢失虚拟财产时，平台声明免于承担损害赔偿责任
def paragraph_2058 : Clause :=
  clause 2058 "4(2)" "01b5820e1b87cd5f" [
    express .provider .disclaimer .user [.«损害赔偿责任»]
      { required := [.«通讯设备故障不能传输致不能充值或丢失虚拟财产»] }] (sources := [1968])

-- 外力 · 不可抗力致系统不能执行业务且无法充值或丢失虚拟财产时，平台声明免于承担损害赔偿责任
def paragraph_2083 : Clause :=
  clause 2083 "4(3)" "453cb786a2771202" [
    express .provider .disclaimer .user [.«损害赔偿责任»]
      { required := [.«不可抗力致系统不能执行业务», .«无法充值或丢失虚拟财产»] }] (sources := [1968])

-- 中断 · 攻击电信升级第三方等致中断迟延且无法充值或丢失虚拟财产时，平台声明免于承担损害赔偿责任
def paragraph_2141 : Clause :=
  clause 2141 "4(4)" "3bad05c216efdbdd" [
    express .provider .disclaimer .user [.«损害赔偿责任»]
      { required := [.«攻击电信升级第三方等致中断迟延», .«无法充值或丢失虚拟财产»] }] (sources := [1968])

-- 资金 · 用户应保证资金均合法收入且有充分使用权
def paragraph_2193 : Clause :=
  clause 2193 "5@2193" "6b3f605849da5cf7" [
    express .user .duty .provider [.«保证资金均合法收入且有充分使用权»],
    express .user .liability .provider [.«解决争议并承担全部后果»] { required := [.«违反资金要求»] },
    express .provider .power .user [.«限制币使用暂停终止充值或进一步管理»] { required := [.«发现违反资金要求»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«违反资金要求致平台损失»] },
    express .provider .power .authority [.«保存信息并报告»] { required := [.«发现违反资金要求»] }]

-- 专户 · 使用专属充值账号时，用户应遵守反洗钱等法律、确保身份资料真实有效并配合监管调查
def paragraph_2433 : Clause :=
  clause 2433 "6@2433" "ea5a735b1092088b" [
    express .user .duty .provider [.«遵守反洗钱等法律», .«确保身份资料真实有效并配合监管调查»] { required := [.«使用专属充值账号»] },
    express .user .ban .provider [.«利用专户非法活动或接受他人非法要求»],
    express .provider .power .user [.«依法或依监管要求暂停调查等»] { required := [.«专户发生异常交易»] },
    express .provider .disclaimer .user [.«相应损害责任»] { required := [.«因专户异常被采取措施»] }]

-- 误充 · 原文先称成年误充，后称未成年退款，两读只改变提交入口事由
def paragraph_2704 : Clause :=
  clause 2704 "7@2704" "d6a3edd96cbf57d3" [
    express .minor .ban .provider [.«买币在直播平台充值消费»],
    express .guardian .duty .provider [.«妥管支付资料并正确引导»],
    express .user .duty .provider [.«经未成年人误充退款入口提交证明»]
      { required := [.«成年误充值打赏»] } (reading := .literalAdult),
    express .guardian .duty .provider [.«经未成年人误充退款入口提交证明»]
      { required := [.«未成年人误充值打赏»] } (reading := .intendedMinor),
    express .provider .duty .user [.«十五工作日内返还未成年人误充金额»]
      { required := [.«核实通过», .«未成年人误充»] }]
    (needs := ["平台退款流程"])

-- 责任 · 平台声明免于承担间接后果惩罚偶然特殊等损害责任
def paragraph_2896 : Clause :=
  clause 2896 "8" "49bd9155739c282b" [
    express .provider .disclaimer .user [.«间接后果惩罚偶然特殊等损害责任»],
    express .provider .effect .user [.«总责任不超过使用充值服务所付费用»]]

-- 停止 · 充值处罚事由成立时，平台有权随时中断或终止充值服务
def paragraph_3007 : Clause :=
  clause 3007 "1@3007" "4a63732ef964d468" [
    express .provider .power .user [.«随时中断或终止充值服务»] { required := [.«充值处罚事由成立»] },
    express .provider .noDuty .user [.«另行单独通知»] { required := [.«依充值处罚中断终止»] },
    express .provider .disclaimer .userOrThird [.«中断或终止充值损失责任»] { required := [.«依充值处罚中断终止»] }]

-- 资料 · 个人资料不真实时，用户对应的效果为充值处罚事由成立
def paragraph_3095 : Clause :=
  clause 3095 "1(1)" "a290a26c472f26a0" [
    express .user .effect .provider [.«充值处罚事由成立»] { required := [.«个人资料不真实»] }] (sources := [3007])

-- 违规 · 违反充值或相关平台协议规则时，用户对应的效果为充值处罚事由成立
def paragraph_3111 : Clause :=
  clause 3111 "1(2)" "a4568a59bdb7b16b" [
    express .user .effect .provider [.«充值处罚事由成立»]
      { required := [.«违反充值或相关平台协议规则»] }] (sources := [3007, 32])

-- 目的 · 非法目的购币或用币时，用户对应的效果为充值处罚事由成立
def paragraph_3170 : Clause :=
  clause 3170 "1(3)" "6e19f8e34af30f77" [
    express .user .effect .provider [.«充值处罚事由成立»]
      { required := [.«非法目的购币或用币»] }] (sources := [3007])

-- 封禁 · 使用充值涉嫌犯罪或使用充值违法违规或违反道德风尚或违反充值或相关平台协议规则时，平台有权视性质程度暂时或永久封禁
def paragraph_3190 : Clause :=
  clause 3190 "2@3190" "6452a9f6bc24b5e5" [
    express .provider .power .user [.«视性质程度暂时或永久封禁»]
      { alternatives := [.«使用充值涉嫌犯罪», .«使用充值违法违规或违反道德风尚», .«违反充值或相关平台协议规则»] },
    express .provider .effect .user [.«暂冻或全扣剩余U币», .«不退购币现金价值»]
      { required := [.«账号已封禁»],
        excluded := [.«已解禁»] },
    express .user .effect .provider [.«不能继续用余额消费»] { required := [.«账号已封禁»], excluded := [.«已解禁»] }]

-- 修改 · 提升服务或法规业务等变化时，平台应适时修订并在平台发更新版
def paragraph_3414 : Clause :=
  clause 3414 "1@3414" "34d9d6ecc848b9c5" [
    express .provider .duty .user [.«适时修订并在平台发更新版»] { required := [.«提升服务或法规业务等变化»] },
    express .provider .effect .user [.«公布即生效»] { required := [.«已公布修订»] },
    express .user .permission .provider [.«从充值页查最新版本»],
    express .user .effect .provider [.«视为接受最新修订»] { required := [.«修订后继续充值»] },
    express .user .duty .provider [.«立即停止充值»] { excluded := [.«接受修订»] }]

-- 风险 · 平台对应的效果为按现状提供
def paragraph_3593 : Clause :=
  clause 3593 "2@3593" "0e5d635d62f79ba7" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«保障连续安全»],
    express .provider .possibility .user [.«风险所致中断不可用和其他损失»],
    express .provider .power .user [.«随时中断中止终止充值»] { required := [.«除上述风险外交易安全或运营等需要»] },
    express .provider .duty .user [.«公告或适当通知»] { required := [.«依安全运营等决定中断中止终止»] },
    express .provider .noDuty .user [.«另行单独通知»] { required := [.«依安全运营等决定中断中止终止»] }]

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_3850 : Clause :=
  clause 3850 "3@3850" "933055c3e6511b7b" [
    express .parties .effect .provider [.«适用中华人民共和国法律»],
    express .parties .duty .provider [.«合法前提尽量依原意重释且其余条款仍有效»]
      { required := [.«抵触法律或被法院认定无效或不可执行»] }]

-- 管辖 · 双方对应的效果为签订地广州天河区
def paragraph_3989 : Clause :=
  clause 3989 "4@3989" "7c93a267bf5c6af5" [
    express .parties .effect .provider [.«签订地广州天河区»],
    express .parties .duty .provider [.«协商»] { required := [.«协议相关争议»] },
    express .parties .permission .provider [.«向签订地法院起诉»] { required := [.«协议相关争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-uc-coins-cn-1e1ae996b6849c5d"
  operator := "广州市动景计算机科技有限公司及其关联公司"
  clauses := [
    paragraph_32, paragraph_373, paragraph_438, paragraph_519,
    paragraph_687, paragraph_858, paragraph_967, paragraph_1185,
    paragraph_1376, paragraph_1564, paragraph_1637, paragraph_1755,
    paragraph_1835, paragraph_1854, paragraph_1923, paragraph_1943,
    paragraph_1968, paragraph_2032, paragraph_2058, paragraph_2083,
    paragraph_2141, paragraph_2193, paragraph_2433, paragraph_2704,
    paragraph_2896, paragraph_3007, paragraph_3095, paragraph_3111,
    paragraph_3170, paragraph_3190, paragraph_3414, paragraph_3593,
    paragraph_3850, paragraph_3989]

end Lean4Terms.Corporations.Alibaba.UC.CN.Coins.Updated20240119H1e1ae996
