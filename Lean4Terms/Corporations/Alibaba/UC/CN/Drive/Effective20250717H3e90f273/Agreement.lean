import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273

open Lean4Terms.Agreements

-- 欢迎 · UC网盘服务
def paragraph_80 : Clause :=
  clause 80 "@80" "2f292187f027c3cb" [] (reason := "UC网盘服务")

-- 签约 · 用户应阅读并遵守网盘服务协议
def paragraph_96 : Clause :=
  clause 96 "@96" "01a78c8c7aabf595" [
    express .user .duty .provider [.«阅读并遵守网盘服务协议»]]

-- 提示 · 用户应审慎理解含免责权利限制和争议条款
def paragraph_188 : Clause :=
  clause 188 "@188" "b2d52fa8b9b20da6" [
    express .user .duty .provider [.«审慎理解含免责权利限制和争议条款»],
    express .provider .possibility .user [.«加粗或标记提示»]]

-- 陪同 · 未满十八岁或因智力精神健康不具完全能力时，用户应监护指导陪同阅读并获同意陪同使用
def paragraph_286 : Clause :=
  clause 286 "@286" "37c35c573b8242fd" [
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 订约 · 使用任一网盘服务时，用户对应的效果为视为读懂同意签约及更新
def paragraph_375 : Clause :=
  clause 375 "@375" "62e6cc7a73d4d16b" [
    express .user .effect .provider [.«视为读懂同意签约及更新»] { required := [.«使用任一网盘服务»] },
    express .user .permission .provider [.«沟通疑问投诉建议»]]

-- 形态 · 平台对应的效果为网站客户端电视小程序特版应用及未来形态均涵盖
def paragraph_486 : Clause :=
  clause 486 "1.1" "465aa6d30f715b3e" [
    express .provider .effect .user [.«网站客户端电视小程序特版应用及未来形态均涵盖»]]

-- 主体 · 平台对应的效果为广州市动景及关联公司单称或合称
def paragraph_590 : Clause :=
  clause 590 "1.2" "1a830fc608bd5416" [
    express .provider .effect .user [.«广州市动景及关联公司单称或合称»]]

-- 范围 · 用户对应的效果为包含浏览下载安装注册登录等用户
def paragraph_649 : Clause :=
  clause 649 "1.3" "7f76a6e694f29ea9" [
    express .user .effect .provider [.«包含浏览下载安装注册登录等用户»],
    express .user .effect .provider [.«视为同一用户»]
      { alternatives := [.«同一身份认证信息», .«排查认定多号多设备同一控制人»] }]

-- 关联 · 相关主体对应的效果为以集团最新上市年报披露界定关联公司
def paragraph_757 : Clause :=
  clause 757 "1.4" "5600755754c9cb74" [
    express .group .effect .provider [.«以集团最新上市年报披露界定关联公司»]] (needs := ["阿里巴巴集团最新上市年报"])

-- 存储 · 平台对应的效果为提供存储下载同步管理分享不直接提供上传或改编内容
def paragraph_853 : Clause :=
  clause 853 "2.1.1" "debc2b6c9fd7ba22" [
    express .provider .effect .user [.«提供存储下载同步管理分享不直接提供上传或改编内容»]]

-- 调整 · 平台有权自行变更升级修改转移服务功能或软件
def paragraph_944 : Clause :=
  clause 944 "2.1.2" "30ac1d290fe45461" [
    express .provider .power .user [.«自行变更升级修改转移服务功能或软件»],
    express .provider .duty .user [.«适当公示通知»] { required := [.«网盘服务变更升级修改转移»] }]

-- 成本 · 用户应负担设备和接入费用
def paragraph_1023 : Clause :=
  clause 1023 "2.2.1" "a57515f4c692cacd" [
    express .user .duty .provider [.«负担设备和接入费用»]]

-- 会员 · 平台对应的效果为区分免费和收费
def paragraph_1141 : Clause :=
  clause 1141 "2.2.2" "59d1be49106c3e0a" [
    express .provider .effect .user [.«区分免费和收费»],
    express .user .duty .provider [.«先合法有效使用免费服务再另开会员»]
      { required := [.«欲使用收费服务»] }]
    (needs := ["UC网盘会员服务使用条款@AUV"])

-- 收费 · 平台可能按经营规划改收费及条款或将部分服务收费
def paragraph_1210 : Clause :=
  clause 1210 "2.2.3" "d275485dbbfb7755" [
    express .provider .possibility .user [.«按经营规划改收费及条款或将部分服务收费»],
    express .provider .duty .user [.«服务页展示收费等变更»] { required := [.«变更收费服务标准或条款»] },
    express .provider .duty .user [.«事前公告或合理通知»] { required := [.«变更实质影响权义»] },
    express .user .effect .provider [.«不能继续使用相关服务»] { required := [.«已开始收费», .«拒绝支付»] },
    express .user .duty .provider [.«提前了解收费信息»] { required := [.«欲用收费服务»] }]

-- 容量 · 业务发展需要时，平台有权调整免费及收费容量
def paragraph_1462 : Clause :=
  clause 1462 "2.2.4" "57f1536c5d185b68" [
    express .provider .power .user [.«调整免费及收费容量»] { required := [.«业务发展需要»] },
    express .provider .duty .user [.«至少提前七日公示»] { required := [.«容量调整»] },
    express .provider .ban .user [.«强删超出新限额的原存数据»] { required := [.«容量调整», .«原存储超出调整后容量»] }]

-- 开通 · 进入网盘入口或点击第三方网盘分享链接或购买网盘收费服务或使用任一网盘服务时，用户对应的效果为视为开通UC网盘
def paragraph_1591 : Clause :=
  clause 1591 "@1591" "71fa373721d05c25" [
    express .user .effect .provider [.«视为开通UC网盘»]
      { alternatives := [.«进入网盘入口», .«点击第三方网盘分享链接», .«购买网盘收费服务», .«使用任一网盘服务»] }]

-- 隐私 · 使用任一网盘服务时，平台应依法按浏览器基本隐私政策处理
def paragraph_1676 : Clause :=
  clause 1676 "2.4.1" "660bb5ce024e4786" [
    express .provider .duty .user [.«依法按浏览器基本隐私政策处理»]
      { required := [.«使用任一网盘服务»] }]
    (needs := ["UC浏览器基本功能隐私政策@AUP"])

-- 授权 · 用户可更改撤回个人信息收集处理范围、设置备份文件类型目录及访问密码指纹、管理人脸分类相册推荐和文字搜索
def paragraph_1750 : Clause :=
  clause 1750 "2.4.2" "c3ac4db8483fa670" [
    express .user .permission .provider [.«更改撤回个人信息收集处理范围», .«设置备份文件类型目录及访问密码指纹», .«管理人脸分类相册推荐和文字搜索»],
    express .provider .priority .user [.«具体设置»] (takesPriority := ["产品页面"])] (needs := ["产品页面"])

-- 核验 · 第三方账号登录，文件分享或设置文件访问密码或其他需验证功能时，用户应提供手机号完成账号核验
def paragraph_1992 : Clause :=
  clause 1992 "2.4.3" "072c117b9f41a866" [
    express .user .duty .provider [.«提供手机号完成账号核验»]
      { required := [.«第三方账号登录»],
        alternatives := [.«文件分享», .«设置文件访问密码», .«其他需验证功能»] }]

-- 风控 · 平台可能使用行为设备日志和合作方资料评估风险核身并依法处置
def paragraph_2087 : Clause :=
  clause 2087 "2.4.4" "9384543aad44d7aa" [
    express .provider .possibility .user [.«使用行为设备日志和合作方资料评估风险核身并依法处置»]]

-- 回收 · 平台对应的效果为网盘所有权归公司并从属于UC账号
def paragraph_2320 : Clause :=
  clause 2320 "3.1" "f3e089f3d88c07eb" [
    express .provider .effect .user [.«网盘所有权归公司并从属于UC账号»],
    express .user .effect .provider [.«开通后取得个人使用权»] { required := [.«已开通网盘»] },
    express .user .ban .provider [.«滥用服务», .«有偿无偿供第三人使用账号或网盘»],
    express .provider .power .user [.«收回网盘使用权»] { required := [.«发现使用者非初始注册人»] },
    express .provider .noDuty .user [.«事先通知»] { required := [.«发现使用者非初始注册人», .«收回网盘使用权»] },
    express .provider .disclaimer .userOrThird [.«回收使用权责任»]
      { required := [.«发现使用者非初始注册人», .«收回网盘使用权»] },
    express .user .liability .provider [.«包括资料清空损失»] { required := [.«因非本人使用收回»] }]

-- 设备 · 用户应保管网盘及账号使用权、移动设备累计不超三台含手机最多两台与一台iPad、加强个人资料保护
def paragraph_2529 : Clause :=
  clause 2529 "3.2" "61487fbd0eb43315" [
    express .user .duty .provider [.«保管网盘及账号使用权», .«移动设备累计不超三台含手机最多两台与一台iPad», .«加强个人资料保护»],
    express .user .liability .provider [.«账号及网盘全部活动»],
    express .user .duty .provider [.«立即通知»] { required := [.«发现未经许可使用网盘»] }]

-- 权利 · 用户应保证数据权利完整或获明确授权且不侵权
def paragraph_2701 : Clause :=
  clause 2701 "3.3" "2e5a1f287f8da475" [
    express .user .duty .provider [.«保证数据权利完整或获明确授权且不侵权»] (ways := [.upload, .download, .store, .make, .copy, .share]),
    express .provider .effect .user [.«仅存储且无法逐一审查»],
    express .user .possibility .provider [.«信息风险瑕疵»],
    express .user .duty .provider [.«谨慎判断»]]

-- 合规 · 遵约守法时，用户可享有网盘服务
def paragraph_2976 : Clause :=
  clause 2976 "3.4" "026ccae9b630709d" [
    express .user .permission .provider [.«享有网盘服务»] { required := [.«遵约守法»] }]

-- 借用 · 排除UC书面同意时，用户不得擅用租借网盘、获取他人认证访问权、代理凭据自动登录
def paragraph_3028 : Clause :=
  clause 3028 "3.4.1" "634a4244d4ee597a" [
    express .user .ban .provider [.«擅用租借网盘», .«获取他人认证访问权», .«代理凭据自动登录»]
      { excluded := [.«UC书面同意»] }] (sources := [2976])

-- 内容 · 限发表传送传播储存四类行为
def paragraph_3131 : Clause :=
  clause 3131 "3.4.2" "fd4716130df1fe61" [] (sources := [2976]) (reason := "限发表传送传播储存四类行为")

-- 原则 · 用户不得反宪法原则信息
def paragraph_3169 : Clause :=
  clause 3169 "3.4.2(1)" "1b2a6ce5c30141c4" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_3187 : Clause :=
  clause 3187 "3.4.2(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 国家 · 用户不得损害国家荣誉利益信息
def paragraph_3220 : Clause :=
  clause 3220 "3.4.2(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«损害国家荣誉利益信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 民族 · 用户不得民族仇恨歧视破坏团结信息
def paragraph_3235 : Clause :=
  clause 3235 "3.4.2(4)" "89c43779fa84807d" [
    express .user .ban .provider [.«民族仇恨歧视破坏团结信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 宗教 · 用户不得破坏宗教政策或邪教封建迷信内容
def paragraph_3259 : Clause :=
  clause 3259 "3.4.2(5)" "39bedea9f18dda29" [
    express .user .ban .provider [.«破坏宗教政策或邪教封建迷信内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 谣言 · 用户不得谣言扰乱社会秩序稳定信息
def paragraph_3283 : Clause :=
  clause 3283 "3.4.2(6)" "5e3a2540737cb6bf" [
    express .user .ban .provider [.«谣言扰乱社会秩序稳定信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 暴力 · 用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪信息
def paragraph_3307 : Clause :=
  clause 3307 "3.4.2(7)" "9f6c22ae6cf959f3" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 人格 · 用户不得侮辱诽谤侵权内容
def paragraph_3338 : Clause :=
  clause 3338 "3.4.2(8)" "6dd7529273399d5a" [
    express .user .ban .provider [.«侮辱诽谤侵权内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 其他 · 用户不得其他法律行政法规禁止内容
def paragraph_3361 : Clause :=
  clause 3361 "3.4.2(9)" "61c5c988c6725a1d" [
    express .user .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3131])

-- 知产 · 用户不得侵平台或第三方知识产权商业秘密等内容
def paragraph_3383 : Clause :=
  clause 3383 "3.4.3" "75bbf1560b6e9bb6" [
    express .user .ban .provider [.«侵平台或第三方知识产权商业秘密等内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [2976])

-- 广告 · 排除UC公司同意时，用户不得广告及垃圾信息
def paragraph_3440 : Clause :=
  clause 3440 "3.4.4" "8639534d12cba831" [
    express .user .ban .provider [.«广告及垃圾信息»]
      { excluded := [.«UC公司同意»] } (ways := [.publish, .transmit, .distribute])] (sources := [2976])

-- 数据 · 用户不得篡改指令数据等增减改变网盘服务内容效果
def paragraph_3483 : Clause :=
  clause 3483 "3.4.5" "96bd6ea57beebc1c" [
    express .user .ban .provider [.«篡改指令数据等增减改变网盘服务内容效果»]] (sources := [2976])

-- 干扰 · 用户不得干扰或企图声称干扰服务、避开或企图声称避开保护或计量
def paragraph_3544 : Clause :=
  clause 3544 "3.4.6" "c072b57f2e0d4224" [
    express .user .ban .provider [.«干扰或企图声称干扰服务», .«避开或企图声称避开保护或计量»]] (sources := [2976])

-- 下载 · 用户不得以技术工具取下载地址并公开传播供第三人下载
def paragraph_3624 : Clause :=
  clause 3624 "3.4.7" "4fb0b7c990dd59aa" [
    express .user .ban .provider [.«以技术工具取下载地址并公开传播供第三人下载»]] (sources := [2976])

-- 冒用 · 用户不得冒充个人机构或虚构关系
def paragraph_3701 : Clause :=
  clause 3701 "3.4.8" "90c1a79920bfaf3f" [
    express .user .ban .provider [.«冒充个人机构或虚构关系»],
    express .user .ban .provider [.«获取他人网盘访问权»] { excluded := [.«授权或明确同意»] }] (sources := [2976])

-- 其他 · 用户不得其他违法违约方式或非法用途使用
def paragraph_3775 : Clause :=
  clause 3775 "3.4.9" "b7453233bbba0576" [
    express .user .ban .provider [.«其他违法违约方式或非法用途使用»]] (sources := [2976])

-- 终止 · 发现使用网盘违约时，平台有权独立判断并立即终止部分或全部服务
def paragraph_3837 : Clause :=
  clause 3837 "3.5" "39135d739483c875" [
    express .provider .power .user [.«独立判断并立即终止部分或全部服务»] { required := [.«发现使用网盘违约»] },
    express .provider .noDuty .user [.«事先通知»] { required := [.«发现使用网盘违约», .«立即终止服务»] },
    express .provider .possibility .user [.«系统记录作为违法证据»] { required := [.«发现传播违法内容»] },
    express .user .liability .provider [.«全部责任»] { required := [.«上传或传播上述违法内容致索赔损失»] }]

-- 恢复 · 平台尽力依使用改善服务体验
def paragraph_4047 : Clause :=
  clause 4047 "3.6" "3ac429703f0a2f54" [
    express .provider .effort .user [.«依使用改善服务体验»],
    express .provider .power .user [.«要求改正或采取必要措施含删改暂停终止公示账号»] { required := [.«发现使用网盘违约»] }]

-- 责任 · 违法或违反网盘约定导致限制且暂时或永久不能使用时，用户承担的责任为资料增值服务清空停用等后果损失
def paragraph_4260 : Clause :=
  clause 4260 "3.7" "80662867192a85f4" [
    express .user .liability .provider [.«资料增值服务清空停用等后果损失»]
      { required := [.«违法或违反网盘约定导致限制», .«暂时或永久不能使用»] }]

-- 工具 · 用户应独立判断选择使用工具
def paragraph_4402 : Clause :=
  clause 4402 "3.8" "9846eca84441e6b2" [
    express .user .duty .provider [.«独立判断选择使用工具»],
    express .provider .disclaimer .user [.«因工具使用行为致本人或第三方损害责任»]]

-- 权利 · 平台对应的效果为网盘及相关内容知识产权受保护
def paragraph_4619 : Clause :=
  clause 4619 "4.1" "9d71857b2e240c36" [
    express .provider .effect .user [.«网盘及相关内容知识产权受保护»],
    express .provider .effect .user [.«享有网盘及内容知识产权»] { excluded := [.«第三方授权软件技术»] }]

-- 利用 · 排除UC公司书面同意时，用户不得实施利用转让上述知识产权
def paragraph_4818 : Clause :=
  clause 4818 "4.2" "17d60e9a6d8775aa" [
    express .user .ban .provider [.«实施利用转让上述知识产权»]
      { excluded := [.«UC公司书面同意»] } (ways := [.direct, .authorize]),
    express .provider .power .user [.«追究责任»] { required := [.«未经许可使用上述知识产权»] }] (sources := [4619])

-- 软件 · 排除UC公司书面同意时，用户不得反向工程反编译或反汇编
def paragraph_4905 : Clause :=
  clause 4905 "4.3" "6e113dec20221e14" [
    express .user .ban .provider [.«反向工程反编译或反汇编»] { excluded := [.«UC公司书面同意»] },
    express .provider .power .user [.«追究责任»] { required := [.«未经许可逆向»] }]

-- 发布 · 上传内容允许他人访问或分发时，用户应保证发布及相关行为符合知识产权版权政策
def paragraph_5008 : Clause :=
  clause 5008 "4.4" "21355551aa7abeda" [
    express .user .duty .provider [.«保证发布及相关行为符合知识产权版权政策»] { required := [.«上传内容允许他人访问或分发»] }]

-- 通知 · 上传内容允许他人访问或分发且收到侵权通知时，用户应立即删除或阻断访问、同时联系通知人
def paragraph_5093 : Clause :=
  clause 5093 "4.4.1" "c7e587208f685e77" [
    express .user .duty .provider [.«立即删除或阻断访问», .«同时联系通知人»]
      { required := [.«上传内容允许他人访问或分发», .«收到侵权通知»] }] (sources := [5008])

-- 合格 · 上传内容允许他人访问或分发且收到合格侵权通知时，平台应依法处理且按要求删除或阻断访问
def paragraph_5150 : Clause :=
  clause 5150 "4.4.2" "9de67791ca7ee4b5" [
    express .provider .duty .user [.«依法处理且按要求删除或阻断访问»]
      { required := [.«上传内容允许他人访问或分发», .«收到合格侵权通知»] },
    express .provider .duty .user [.«采用实施防重复侵权政策»]] (sources := [5008])

-- 外力 · 不可抗力有实质影响时，平台有权随时变更中断终止部分全部网络服务
def paragraph_5252 : Clause :=
  clause 5252 "5.1" "34580c398c743152" [
    express .provider .power .user [.«随时变更中断终止部分全部网络服务»] { required := [.«不可抗力有实质影响»] },
    express .provider .noDuty .user [.«通知»] { required := [.«不可抗力有实质影响», .«免费服务», .«变更中断或终止服务»] },
    express .provider .disclaimer .userOrThird [.«变更中断或终止服务责任»]
      { required := [.«不可抗力有实质影响», .«免费服务», .«变更中断或终止服务»] },
    express .provider .effort .user [.«商业合理措施保障权益»] { required := [.«不可抗力有实质影响»] }]

-- 风险 · 平台声明免于承担满足需求和材料符合期望保证
def paragraph_5455 : Clause :=
  clause 5455 "5.2" "edc68c9974978320" [
    express .provider .disclaimer .user [.«满足需求和材料符合期望保证»],
    express .user .liability .provider [.«所得资料使用风险», .«系统损坏资料利润商誉损失等»] { required := [.«使用所得资料»] }]

-- 维护 · 检修维护致收费服务合理时间内中断时，平台声明免于承担付费服务中断责任
def paragraph_5632 : Clause :=
  clause 5632 "5.3" "71804d5627fcd57e" [
    express .provider .disclaimer .user [.«付费服务中断责任»] { required := [.«检修维护致收费服务合理时间内中断»] },
    express .provider .effort .user [.«事前通知»] { required := [.«检修维护致收费服务合理时间内中断»] }]

-- 停止 · 平台有权随时变更或删除部分功能、随时取消或终止网盘服务
def paragraph_5737 : Clause :=
  clause 5737 "5.4" "8105c0574a3587be" [
    express .provider .power .user [.«随时变更或删除部分功能», .«随时取消或终止网盘服务»],
    express .provider .noDuty .user [.«提供理由或通知用户»] { alternatives := [.«取消网盘服务», .«终止网盘服务»] },
    express .user .effect .provider [.«服务权利立即终止»] { required := [.«取消网盘服务»] },
    express .user .possibility .provider [.«存储信息无法恢复»] { alternatives := [.«取消网盘服务», .«终止网盘服务»] }]

-- 第三方 · 用户承担的责任为授权第三方访问使用空间致纠纷损失
def paragraph_5870 : Clause :=
  clause 5870 "5.5" "3b66b810719dd27f" [
    express .user .liability .provider [.«授权第三方访问使用空间致纠纷损失»],
    express .provider .disclaimer .user [.«该类纠纷损失责任»] { required := [.«授权第三方访问使用空间致纠纷损失»] }]

-- 换号 · 将停用绑定手机号时，用户应停号前审慎处理账户资产信息
def paragraph_5935 : Clause :=
  clause 5935 "5.6" "697c51974338b3af" [
    express .user .duty .provider [.«停号前审慎处理账户资产信息»] { required := [.«将停用绑定手机号»] },
    express .user .liability .provider [.«新机主登录窃取篡改删除资料的损害»]
      { required := [.«停用后新机主登录致资料损害»],
        excluded := [.«停用前换绑», .«停用前解绑», .«停用前销号»] },
    express .provider .disclaimer .user [.«新机主登录致资料损害责任»]
      { required := [.«停用后新机主登录致资料损害»],
        excluded := [.«停用前换绑», .«停用前解绑», .«停用前销号»] }]

-- 送达 · 平台可站内信公告邮件短信或其他有效方式通知
def paragraph_6099 : Clause :=
  clause 6099 "6.1" "32f51372bc5b1afa" [
    express .provider .permission .user [.«站内信公告邮件短信或其他有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«发出网盘通知»] }]

-- 管辖 · 双方对应的效果为适用中国法并由中国法院管辖
def paragraph_6177 : Clause :=
  clause 6177 "6.2" "542ea1ba9427ae26" [
    express .parties .effect .provider [.«适用中国法并由中国法院管辖»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或执行争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«协议内容或执行争议», .«协商不成»] }]

-- 分割 · 部分条款废止无效或不可执行时，双方对应的效果为其余条款有效可执行
def paragraph_6277 : Clause :=
  clause 6277 "6.3" "1622f9a5bc6df512" [
    express .parties .effect .provider [.«其余条款有效可执行»] { required := [.«部分条款废止无效或不可执行»] }]

-- 联系 · 用户可通过所列支持邮箱联系
def paragraph_6339 : Clause :=
  clause 6339 "6.4" "2c4cc35f9acb628b" [
    express .user .permission .provider [.«通过所列支持邮箱联系»]]

def agreement : Agreement where
  version := "alibaba-uc-drive-cn-3e90f273325169e9"
  operator := "广州市动景计算机科技有限公司及其关联公司"
  clauses := [
    paragraph_80, paragraph_96, paragraph_188, paragraph_286,
    paragraph_375, paragraph_486, paragraph_590, paragraph_649,
    paragraph_757, paragraph_853, paragraph_944, paragraph_1023,
    paragraph_1141, paragraph_1210, paragraph_1462, paragraph_1591,
    paragraph_1676, paragraph_1750, paragraph_1992, paragraph_2087,
    paragraph_2320, paragraph_2529, paragraph_2701, paragraph_2976,
    paragraph_3028, paragraph_3131, paragraph_3169, paragraph_3187,
    paragraph_3220, paragraph_3235, paragraph_3259, paragraph_3283,
    paragraph_3307, paragraph_3338, paragraph_3361, paragraph_3383,
    paragraph_3440, paragraph_3483, paragraph_3544, paragraph_3624,
    paragraph_3701, paragraph_3775, paragraph_3837, paragraph_4047,
    paragraph_4260, paragraph_4402, paragraph_4619, paragraph_4818,
    paragraph_4905, paragraph_5008, paragraph_5093, paragraph_5150,
    paragraph_5252, paragraph_5455, paragraph_5632, paragraph_5737,
    paragraph_5870, paragraph_5935, paragraph_6099, paragraph_6177,
    paragraph_6277, paragraph_6339]

end Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273
