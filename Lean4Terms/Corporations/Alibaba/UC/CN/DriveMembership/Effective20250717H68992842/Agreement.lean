import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842

open Lean4Terms.Agreements

-- 欢迎 · UC网盘会员
def paragraph_90 : Clause :=
  clause 90 "@90" "3ff8eec60c9b26c4" [] (reason := "UC网盘会员")

-- 组成 · 双方对应的效果为相关协议政策不可分且不时发布的规范为组成
def paragraph_105 : Clause :=
  clause 105 "@105" "9b1b96f6ce73503c" [
    express .parties .effect .provider [.«相关协议政策不可分且不时发布的规范为组成»],
    express .user .duty .provider [.«阅读且遵守会员条款及相关协议政策规范»]]
    (needs := ["UC浏览器协议@AUN", "UC网盘协议@AUW", "UC浏览器基本功能隐私政策@AUP", "会员规范"])

-- 提示 · 用户应审慎理解含免责权利限制和争议条款
def paragraph_329 : Clause :=
  clause 329 "@329" "69064f023b4538ef" [
    express .user .duty .provider [.«审慎理解含免责权利限制和争议条款»],
    express .provider .possibility .user [.«加粗或标记提示»],
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 同意 · 点击同意或开通会员或使用会员服务时，用户对应的效果为视为读懂同意签约及更新
def paragraph_506 : Clause :=
  clause 506 "@506" "247ee1f49ff622ca" [
    express .user .effect .provider [.«视为读懂同意签约及更新»]
      { alternatives := [.«点击同意», .«开通会员», .«使用会员服务»] },
    express .provider .power .user [.«修改条款»] { required := [.«必要时»] },
    express .user .permission .provider [.«查最新版本并沟通反馈»],
    express .user .effect .provider [.«视为接受修改»] { required := [.«修订后继续使用»] }]

-- 权益 · 支付指定费用或接受赠送或满足其他条件时，用户可享会员特色权益
def paragraph_714 : Clause :=
  clause 714 "@714" "4dd46ef2a479e9d0" [
    express .user .permission .provider [.«享会员特色权益»]
      { alternatives := [.«支付指定费用», .«接受赠送», .«满足其他条件»] },
    express .provider .effect .user [.«超级及至臻会员权益有别»],
    express .provider .priority .user [.«具体内容»] (takesPriority := ["特权介绍页面"]),
    express .provider .power .user [.«全部或部分增减调整会员服务»]
      { required := [.«根据市场情况»] }]
    (needs := ["特权介绍页面"])

-- 开通 · 需要会员时，用户应注册并登录有合法使用权账号并开通网盘
def paragraph_945 : Clause :=
  clause 945 "1.2.1(1)" "c2215fd9e70b8a46" [
    express .user .duty .provider [.«注册并登录有合法使用权账号并开通网盘»] { required := [.«需要会员»] },
    express .user .effect .provider [.«享相应会员服务»]
      { required := [.«合法注册登录», .«已开通网盘»],
        alternatives := [.«充值», .«接受赠送»] },
    express .provider .priority .user [.«服务体验»] (takesPriority := ["服务页面及实际提供"]),
    express .provider .power .user [.«变更会员权益»] { required := [.«业务发展需要»] },
    express .provider .duty .user [.«更新展示权益»] { required := [.«会员权益调整»] },
    express .user .permission .provider [.«查询最新权益»]] (needs := ["服务页面及实际提供"])

-- 禁止 · 自己或为他人开通获赠均受限
def paragraph_1189 : Clause :=
  clause 1189 "1.2.1(2)" "d48bcf89375da17e" [] (reason := "自己或为他人开通获赠均受限")

-- 经营 · 非个人使用目的时，用户不得开通获赠会员
def paragraph_1219 : Clause :=
  clause 1219 "1.2.1(2).i" "13e2ae1d8fb2f4d4" [
    express .user .ban .provider [.«开通获赠会员»] { required := [.«非个人使用目的»] }] (sources := [1189])

-- 程序 · 用户不得经机器人等程序软件开通获赠会员
def paragraph_1248 : Clause :=
  clause 1248 "1.2.1(2).ii" "2297d66a64f50bd7" [
    express .user .ban .provider [.«经机器人等程序软件开通获赠会员»]] (sources := [1189])

-- 诚信 · 用户不得不正当或违反诚信开通获赠会员
def paragraph_1298 : Clause :=
  clause 1298 "1.2.1(2).iii" "c19d92031883bcf6" [
    express .user .ban .provider [.«不正当或违反诚信开通获赠会员»]] (sources := [1189])

-- 渠道 · 用户不得非指定方式开通获赠会员
def paragraph_1337 : Clause :=
  clause 1337 "1.2.1(2).iv" "d28d1dad234bedb4" [
    express .user .ban .provider [.«非指定方式开通获赠会员»]] (sources := [1189])

-- 权利 · 用户不得侵害公司或他人权益开通获赠会员
def paragraph_1365 : Clause :=
  clause 1365 "1.2.1(2).v" "820bd020a7915675" [
    express .user .ban .provider [.«侵害公司或他人权益开通获赠会员»]] (sources := [1189])

-- 法律 · 用户不得其他违法违策开通获赠会员
def paragraph_1398 : Clause :=
  clause 1398 "1.2.1(2).vi" "668d7ccc60d8e194" [
    express .user .ban .provider [.«其他违法违策开通获赠会员»]] (sources := [1189])

-- 列举 · 变更或终止的非穷尽事由
def paragraph_1444 : Clause :=
  clause 1444 "1.2.2(1)" "eda289435d3d1714" [] (reason := "变更或终止的非穷尽事由")

-- 自主 · 已注销UC账号或到期未续费时，用户对应的效果为属主动变更或终止
def paragraph_1464 : Clause :=
  clause 1464 "1.2.2(1).i" "d0ad8c124c2fec8f" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«已注销UC账号», .«到期未续费»] }] (sources := [1444])

-- 违约 · 因违约公司主动变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1501 : Clause :=
  clause 1501 "1.2.2(1).ii" "fbc33c8f4419158f" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违约公司主动变更终止»] }] (sources := [1444])

-- 外力 · 需要变更或终止，不可抗力或情势变更时，平台对应的效果为属变更或终止情形
def paragraph_1531 : Clause :=
  clause 1531 "1.2.2(1).iii" "44605cd621736778" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«需要变更或终止»],
        alternatives := [.«不可抗力», .«情势变更»] }] (sources := [1444])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1609 : Clause :=
  clause 1609 "1.2.2(1).iv" "ad48b1f776e8905f" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1444])

-- 当即 · 原文由第1项直接跳至第3项
def paragraph_1646 : Clause :=
  clause 1646 "1.2.2(3)" "a6f0365bf6367f24" [
    express .provider .duty .user [.«即时提供服务»] { required := [.«会员费扣款成功»] },
    express .provider .effect .user [.«相关费用不退»] { required := [.«会员费扣款成功»] }]

-- 价格 · 平台可能改收费或提供收费增值服务
def paragraph_1728 : Clause :=
  clause 1728 "1.3.1(1)" "8799c45a689b00ba" [
    express .provider .possibility .user [.«改收费或提供收费增值服务»],
    express .provider .duty .user [.«展示修改»] { required := [.«会员收费变更»] },
    express .user .duty .provider [.«提前了解收费信息»] { required := [.«欲用会员服务»] },
    express .provider .effect .user [.«会员调价公布日生效»] { required := [.«已公布会员调价»] },
    express .user .effect .provider [.«原已开通服务不受调价影响»] { required := [.«调价生效前开通»] },
    express .user .duty .provider [.«按新生效收费标准支付»] { required := [.«到期续费», .«调价生效»] },
    express .provider .duty .user [.«收费前通知具体标准»] { required := [.«增值服务收费»] },
    express .user .permission .provider [.«拒绝收费增值项目»]] (needs := ["UC网盘协议@AUW"])

-- 自动 · 用户可按指引申请并阅读规则后决定是否开通自动续费
def paragraph_2042 : Clause :=
  clause 2042 "1.3.1(2)" "e31bf86fbd3c945f" [
    express .user .permission .provider [.«按指引申请并阅读规则后决定是否开通自动续费»]] (needs := ["UC网盘会员自动续费规则@AUR"])

-- 周期 · 双方对应的效果为服务期为计费周期
def paragraph_2154 : Clause :=
  clause 2154 "1.3.2(1)" "281dcdeaeb449d1a" [
    express .parties .effect .provider [.«服务期为计费周期»],
    express .provider .priority .user [.«服务期限»] (takesPriority := ["开通页选择并支付的期限"]),
    express .user .permission .provider [.«登录相应页面查询»]] (needs := ["开通页选择并支付的期限"])

-- 中止 · 依法律法规或依双方约定或其他必要情形时，平台可能中止或终止服务
def paragraph_2233 : Clause :=
  clause 2233 "1.3.2(2)" "8af62f355c4d433f" [
    express .provider .possibility .user [.«中止或终止服务»]
      { alternatives := [.«依法律法规», .«依双方约定», .«其他必要情形»] },
    express .provider .duty .user [.«依法保护合法权益»] { required := [.«会员中止或终止»] }]

-- 管理 · 用户应承担网盘用户义务
def paragraph_2338 : Clause :=
  clause 2338 "@2338" "8e791949e9c77293" [
    express .user .duty .provider [.«承担网盘用户义务»],
    express .provider .effect .user [.«不时发布修订守则等», .«遵守守则活动公告通知在线FAQ等会员义务为持续服务条件之一»]]
    (needs := ["UC网盘协议@AUW", "会员守则及活动规则等"])

-- 验证 · 平台可定期或不定期检查核身验证及改密等
def paragraph_2473 : Clause :=
  clause 2473 "@2473" "84f2ede9d3efbff6" [
    express .provider .permission .user [.«定期或不定期检查核身验证及改密等»],
    express .provider .power .user [.«合理怀疑异常被盗并中止服务或进一步处置»]
      { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] }]

-- 终端 · 用户应限浏览器及极速版网盘官网文件传输助手电视电脑端使用
def paragraph_2639 : Clause :=
  clause 2639 "2.3(1)" "944047b82ba8c26f" [
    express .user .duty .provider [.«限浏览器及极速版网盘官网文件传输助手电视电脑端使用»],
    express .provider .priority .user [.«各端权益»] (takesPriority := ["对应产品界面"]),
    express .provider .effect .user [.«不属于本会员服务»] { required := [.«非法分离网盘服务»] },
    express .provider .power .user [.«追责索赔»] { required := [.«非法分离网盘服务»] }] (needs := ["对应产品界面"])

-- 非法 · 盗用漏洞或非官方非授权获得会员或恶意利用或破坏活动获得会员时，用户对应的效果为不受保护且自担损失责任
def paragraph_2849 : Clause :=
  clause 2849 "2.3(2)" "55a35347471fedc1" [
    express .user .effect .provider [.«不受保护且自担损失责任»]
      { alternatives := [.«盗用漏洞或非官方非授权获得会员», .«恶意利用或破坏活动获得会员»] },
    express .provider .power .user [.«取消或不提供会员服务»]
      { alternatives := [.«盗用漏洞或非官方非授权获得会员», .«恶意利用或破坏活动获得会员»] }]

-- 途径 · 用户应经官方或授权方式使用会员或参加活动
def paragraph_2991 : Clause :=
  clause 2991 "2.3(3)" "fbb306ccecf9fb81" [
    express .user .duty .provider [.«经官方或授权方式使用会员或参加活动»],
    express .user .effect .provider [.«不受保护且自担损失责任»] { required := [.«非法获取会员或福利»] },
    express .provider .power .user [.«立即删取消清零或其他账号措施»] { required := [.«发现非法获取会员或福利»] },
    express .provider .effect .user [.«不赔偿不退费»] { required := [.«处置非法会员或福利»] }]

-- 活动 · 参加会员活动时，用户应合法依规则且不损害主办方
def paragraph_3235 : Clause :=
  clause 3235 "2.3(4)" "57e7f6f99eb0829d" [
    express .user .duty .provider [.«合法依规则且不损害主办方»] { required := [.«参加会员活动»] },
    express .user .effect .provider [.«不受保护且自担损失责任»] { required := [.«利用漏洞缺陷或滥用会员等获益»] },
    express .provider .power .user [.«采取措施»] { required := [.«利用漏洞缺陷或滥用会员等获益»] }]

-- 私用 · 遵约守法时，用户可个人不可转让非排他使用会员
def paragraph_3357 : Clause :=
  clause 3357 "2.3(5)" "fcf7b437b3d54d26" [
    express .user .permission .provider [.«个人不可转让非排他使用会员»] { required := [.«遵约守法»] },
    express .user .ban .provider [.«非私人或商业目的使用会员», .«提供会员账号给他人使用»],
    express .user .liability .provider [.«全部法律后果及责任»] { required := [.«违反会员使用限制»] },
    express .provider .power .user [.«中止或终止会员»] { required := [.«违反会员使用限制»] }]

-- 违约 · 使用中的违约行为
def paragraph_3576 : Clause :=
  clause 3576 "3.1" "35ee8ae7cd64e5b0" [] (reason := "使用中的违约行为")

-- 条款 · 用户不得违反会员条款
def paragraph_3601 : Clause :=
  clause 3601 "3.1(1)" "4c0bc3401881930f" [
    express .user .ban .provider [.«违反会员条款»]] (sources := [3576])

-- 法律 · 用户不得违反法律及有效规范
def paragraph_3614 : Clause :=
  clause 3614 "3.1(2)" "fac892c505682e11" [
    express .user .ban .provider [.«违反法律及有效规范»]] (sources := [3576])

-- 他人 · 用户不得影响向第三方提供服务
def paragraph_3648 : Clause :=
  clause 3648 "3.1(3)" "a91ab0897846df51" [
    express .user .ban .provider [.«影响向第三方提供服务»]] (sources := [3576])

-- 安全 · 用户不得危害计算机网络安全
def paragraph_3673 : Clause :=
  clause 3673 "3.1(4)" "a57b3bee1489d298" [
    express .user .ban .provider [.«危害计算机网络安全»]] (sources := [3576])

-- 影响 · 用户不得影响服务侵害公司或其他用户权益
def paragraph_3692 : Clause :=
  clause 3692 "3.1(5)" "3ae14d8e5142f3c2" [
    express .user .ban .provider [.«影响服务侵害公司或其他用户权益»]] (sources := [3576])

-- 侵权 · 用户不得经有权机构认定侵害第三人权益
def paragraph_3733 : Clause :=
  clause 3733 "3.1(6)" "97d0054434fe5d65" [
    express .user .ban .provider [.«经有权机构认定侵害第三人权益»]] (sources := [3576])

-- 非法 · 用户不得转售转授权等牟非法利益
def paragraph_3758 : Clause :=
  clause 3758 "3.1(7)" "e21b6d33010eca24" [
    express .user .ban .provider [.«转售转授权等牟非法利益»]] (sources := [3576])

-- 作弊 · 用户不得非法扩容或干扰威胁网盘运行
def paragraph_3801 : Clause :=
  clause 3801 "3.1(8)" "c436a204121dd0d1" [
    express .user .ban .provider [.«非法扩容或干扰威胁网盘运行»]] (sources := [3576])

-- 判断 · 区分发现与收到举报即可研判处置和须违反两读
def paragraph_3861 : Clause :=
  clause 3861 "3.2" "69994679efa30038" [
    express .provider .power .user [.«独立判断采取一项或多项措施»]
      { alternatives := [.«发现会员违规», .«收到会员违规举报»] } (reading := .reportSuffices),
    express .provider .power .user [.«独立判断采取一项或多项措施»]
      { required := [.«会员确有违规»],
        alternatives := [.«发现会员违规», .«收到会员违规举报»] } (reading := .violationRequired)]

-- 信息 · 会员处置条件成立时，平台有权立即删屏断开相关信息
def paragraph_3926 : Clause :=
  clause 3926 "3.2(1)" "c141f61aa714218e" [
    express .provider .power .user [.«立即删屏断开相关信息»]
      { required := [.«会员处置条件成立»] }] (sources := [3861])
    (needs := ["相应规则"])

-- 服务 · 会员处置条件成立时，平台有权中止或终止部分或全部会员
def paragraph_3952 : Clause :=
  clause 3952 "3.2(2)" "5d3532cd8e083e4d" [
    express .provider .power .user [.«中止或终止部分或全部会员»]
      { required := [.«会员处置条件成立»] }] (sources := [3861])

-- 时长 · 会员处置条件成立时，平台有权扣除违约期间会员时长
def paragraph_3981 : Clause :=
  clause 3981 "3.2(3)" "57016bfcf1a3e525" [
    express .provider .power .user [.«扣除违约期间会员时长»]
      { required := [.«会员处置条件成立»] }] (sources := [3861])

-- 限制 · 会员处置条件成立时，平台有权限制上传下载播放分享存储等
def paragraph_4009 : Clause :=
  clause 4009 "3.2(4)" "9df44ef1bcc41c24" [
    express .provider .power .user [.«限制上传下载播放分享存储等»]
      { required := [.«会员处置条件成立»] }] (sources := [3861])

-- 后果 · 已采取会员违约处置时，平台无须退还任何费用
def paragraph_4040 : Clause :=
  clause 4040 "3.2(5)" "4e9edf0f6829fac6" [
    express .provider .noDuty .user [.«退还任何费用»] { required := [.«已采取会员违约处置»] },
    express .provider .effect .user [.«未用服务费用归公司作违约金»] { required := [.«已采取会员违约处置»] },
    express .user .liability .provider [.«相关损失»] { required := [.«已采取会员违约处置»] },
    express .user .duty .provider [.«独立担责并赔偿»] { required := [.«会员违约致平台损失»] },
    express .user .duty .external [.«独立担责并赔偿»] { required := [.«会员违约致第三方损失»] },
    express .provider .power .user [.«追偿全部损失»]
      { required := [.«用户行为使平台遭第三人主张权利», .«已对第三方承担金钱给付等义务»] }] (sources := [3861])

-- 文件 · 会员处置条件成立且作弊扩容或影响威胁网盘运行时，平台有权封禁账号或删除文件等
def paragraph_4227 : Clause :=
  clause 4227 "3.2(6)" "aab57d48ce8b504e" [
    express .provider .power .user [.«封禁账号或删除文件等»]
      { required := [.«会员处置条件成立», .«作弊扩容或影响威胁网盘运行»] }] (sources := [3861])

-- 虚拟 · 平台对应的效果为不支持退费使用中转套餐兑现金
def paragraph_4340 : Clause :=
  clause 4340 "4.1" "68d4e45a7a605bd5" [
    express .provider .effect .user [.«不支持退费使用中转套餐兑现金»],
    express .user .ban .provider [.«在商业领域使用会员权益»],
    express .user .effect .provider [.«非官方取得的会员及衍生服务不受保护»],
    express .provider .power .user [.«中止或终止会员»] { required := [.«非官方途径取得服务»] }]

-- 支付 · 第一处4.2
def paragraph_4471 : Clause :=
  clause 4471 "4.2" "6f92b1f72aa09ddb" [
    express .user .possibility .provider [.«第三方支付充值可能致经济损失»],
    express .provider .liability .user [.«仅法定情况范围内责任»] { required := [.«充分履行条款义务», .«符合法律规定»] }]

-- 暂停 · 第二处4.2
def paragraph_4683 : Clause :=
  clause 4683 "4.2@4683" "3a46028fbcc8098c" [
    express .provider .effect .user [.«不另补偿»] { required := [.«基于合理事由暂停服务», .«所需时间合理»] }]

-- 责任 · 用户承担的责任为账号行为含内容发布后果
def paragraph_4766 : Clause :=
  clause 4766 "4.3" "bf05aa1d505df236" [
    express .user .liability .provider [.«账号行为含内容发布后果»],
    express .provider .disclaimer .user [.«以上内容准确真实可用安全完整正当性责任»]]

-- 差异 · 官方渠道开通时，平台可能因版本设备系统或第三方原因具体可用服务有别
def paragraph_4908 : Clause :=
  clause 4908 "4.4" "51e5863c6fb03c2f" [
    express .provider .possibility .user [.«因版本设备系统或第三方原因具体可用服务有别»] { required := [.«官方渠道开通»] },
    express .user .effect .provider [.«不追责或豁免责任»] { required := [.«因版本设备系统或第三方原因差异不便»] }]

-- 外因 · 非公司原因导致，排除法规另定时，用户承担的责任为自担人身财产损害
def paragraph_5019 : Clause :=
  clause 5019 "4.5" "9a625263d677dc48" [
    express .user .liability .provider [.«自担人身财产损害»]
      { required := [.«非公司原因导致»],
        excluded := [.«法规另定»] }]

-- 共享 · 转让出租账号或泄露共享账号密码等致损时，用户承担的责任为个人资料泄露等损失
def paragraph_5124 : Clause :=
  clause 5124 "4.6" "0afebaa9b3706f04" [
    express .user .liability .provider [.«个人资料泄露等损失»] { required := [.«转让出租账号或泄露共享账号密码等致损»] }]

-- 跨端 · 其他UC产品违规导致UC账号被封禁时，用户对应的效果为无法继续使用会员服务
def paragraph_5189 : Clause :=
  clause 5189 "4.7" "9f3173a372d97322" [
    express .user .effect .provider [.«无法继续使用会员服务»] { required := [.«其他UC产品违规导致UC账号被封禁»] },
    express .provider .power .user [.«不退剩余会员等增值服务费用»] { required := [.«其他UC产品违规导致UC账号被封禁»] }]

-- 提示 · 第二个4.7处理变更或终止后事项
def paragraph_5316 : Clause :=
  clause 5316 "4.7(1)" "acc37cd680fe5462" [
    express .provider .permission .user [.«确保收到特别提示或通知»] { required := [.«会员变更或终止»] },
    express .provider .noDuty .user [.«确保收到特别提示或通知»] { required := [.«会员变更或终止»] },
    express .user .permission .provider [.«咨询在线客服»] { required := [.«不能登录或享受服务»] }]

-- 免责 · 会员中止或终止，排除法规另定或规则另约时，平台声明免于承担会员中止终止责任
def paragraph_5383 : Clause :=
  clause 5383 "4.7(2)" "525a9e4b2a070e09" [
    express .provider .disclaimer .userOrThird [.«会员中止终止责任»]
      { required := [.«会员中止或终止»],
        excluded := [.«法规另定», .«规则另约»] }]

-- 在途 · 会员变更或终止且在途交易时，平台应合理判断继续或终止交易
def paragraph_5438 : Clause :=
  clause 5438 "4.7(3)" "8826cf0aeacdb14e" [
    express .provider .duty .user [.«合理判断继续或终止交易»] { required := [.«会员变更或终止», .«在途交易»] },
    express .provider .power .user [.«决定是否退费或扣费用为违约金»] { required := [.«会员变更或终止», .«在途交易»] }]

-- 上限 · 公司原因导致不正常中断或公司原因导致不可用时，平台对应的效果为赔偿最高为实际收取的相关服务费总额
def paragraph_5505 : Clause :=
  clause 5505 "4.7(4)" "bc13107492dc1cf3" [
    express .provider .effect .user [.«赔偿最高为实际收取的相关服务费总额»]
      { alternatives := [.«公司原因导致不正常中断», .«公司原因导致不可用»] }]

-- 通知 · 平台可公告邮件短信等有效通知
def paragraph_5597 : Clause :=
  clause 5597 "5.1" "17097609191f2699" [
    express .provider .permission .user [.«公告邮件短信等有效通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«发出网盘会员通知»] }]

-- 管辖 · 双方对应的效果为适用中国法并由中国法院管辖
def paragraph_5668 : Clause :=
  clause 5668 "5.2" "6883b68adcbaa1a0" [
    express .parties .effect .provider [.«适用中国法并由中国法院管辖»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或执行争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«协议内容或执行争议», .«协商不成»] }]

-- 解释 · 法规允许时，平台有权解释本条款
def paragraph_5765 : Clause :=
  clause 5765 "5.3" "826740f66013f806" [
    express .provider .power .user [.«解释本条款»] { required := [.«法规允许»] }]

def agreement : Agreement where
  version := "alibaba-uc-drivemembership-cn-68992842a17a2198"
  operator := "广州市动景计算机科技有限公司及其关联公司"
  clauses := [
    paragraph_90, paragraph_105, paragraph_329, paragraph_506,
    paragraph_714, paragraph_945, paragraph_1189, paragraph_1219,
    paragraph_1248, paragraph_1298, paragraph_1337, paragraph_1365,
    paragraph_1398, paragraph_1444, paragraph_1464, paragraph_1501,
    paragraph_1531, paragraph_1609, paragraph_1646, paragraph_1728,
    paragraph_2042, paragraph_2154, paragraph_2233, paragraph_2338,
    paragraph_2473, paragraph_2639, paragraph_2849, paragraph_2991,
    paragraph_3235, paragraph_3357, paragraph_3576, paragraph_3601,
    paragraph_3614, paragraph_3648, paragraph_3673, paragraph_3692,
    paragraph_3733, paragraph_3758, paragraph_3801, paragraph_3861,
    paragraph_3926, paragraph_3952, paragraph_3981, paragraph_4009,
    paragraph_4040, paragraph_4227, paragraph_4340, paragraph_4471,
    paragraph_4683, paragraph_4766, paragraph_4908, paragraph_5019,
    paragraph_5124, paragraph_5189, paragraph_5316, paragraph_5383,
    paragraph_5438, paragraph_5505, paragraph_5597, paragraph_5668,
    paragraph_5765]

end Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842
