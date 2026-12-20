import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f

open Lean4Terms.Agreements

-- 运营者 · 仅部分服务同属豆包系列
def paragraph_39 : Clause :=
  clause 39 "1.1" "8e711092755b2c15" [
    express .provider .effect .user [.«飞书运营主体为北京飞书及关联方», .«部分服务归入豆包系列»]]

-- 统一凭证 · 更名原则上不换服务与处理主体，体系内各产品另有要求
def paragraph_155 : Clause :=
  clause 155 "1.2" "999477e593db88f9" [
    express .user .permission .provider [.«用统一账号登录飞书»] { alternatives := [.«已有飞书账号», .«已有豆包账号»] },
    express .provider .effect .user [.«原飞书账号改名»] { required := [.«已有飞书账号»] },
    express .provider .effect .user [.«运营与数据处理主体维持»]
      { required := [.«账号更名»],
        excluded := [.«协议另定»] },
    express .user .duty .provider [.«遵守统一账号须知»] { required := [.«使用统一账号»] },
    express .user .duty .provider [.«遵守各自产品要求»]
      { required := [.«使用体系内产品»] }]
    (needs := ["豆包飞书账号服务须知@DB", "各产品使用要求"])

-- 资格 · 下载、安装、登录等都纳入使用
def paragraph_556 : Clause :=
  clause 556 "1.3" "a2a789af6f6dc8b3" [
    express .user .effect .provider [.«确认成年且具完全民事能力»] { required := [.«自然人», .«使用»] },
    express .user .ban .provider [.«使用飞书»] { required := [.«自然人»], excluded := [.«成年且具完全民事能力»] }]

-- 重点提示 · 责任限制提示不代替阅读
def paragraph_687 : Clause :=
  clause 687 "1.4" "4746b34f563aad69" [
    express .user .duty .provider [.«事先充分阅读理解», .«重点阅读免责限责项»],
    express .provider .duty .user [.«加粗提示重要事项»]]

-- 身份 · 引出三种身份，依本次使用区分
def paragraph_759 : Clause :=
  clause 759 "2.1" "f71731268a908258" [] (reason := "引出三种身份，依本次使用区分")

-- 个人身份 · 以本次使用名义判断
def paragraph_797 : Clause :=
  clause 797 "2.1(1)" "c23f59e4ea56312a" [
    express .user .effect .provider [.«属飞书个人用户»]
      { required := [.«自然人», .«以个人名义注册使用»],
        excluded := [.«代表组织使用»] }] (sources := [759])

-- 授权身份 · 管理员与创建人均可处于授权身份
def paragraph_844 : Clause :=
  clause 844 "2.1(2)" "1900036241487e5b" [
    express .user .effect .provider [.«属飞书授权用户»] { required := [.«自然人», .«使用», .«获组织授权或邀请加入»] },
    express .user .effect .provider [.«属管理员»] { required := [.«获企业指定配置后台»] },
    express .user .effect .provider [.«属创建人»] { required := [.«最初代表组织建队»] }] (sources := [759])

-- 企业身份 · 法人或组织通过获授权管理员建号组队
def paragraph_985 : Clause :=
  clause 985 "2.1(3)" "43796c6369271542" [
    express .organization .effect .provider [.«属企业用户»] { required := [.«组织经授权管理员建号组队行使管理权»] },
    express .organization .permission .user [.«邀请个人加入组织»]
      { required := [.«企业用户»] }] (sources := [759])

-- 个人内容 · 个人用途和资料操作的条件不同
def paragraph_1057 : Clause :=
  clause 1057 "2.2" "82e2a8f3e3b1f76c" [
    express .user .permission .provider [.«个人用途使用飞书»] { required := [.«个人用户», .«已注册个人账号»] },
    express .user .permission .provider [.«上传个人内容或个人信息», .«查阅个人内容或个人信息», .«删除个人内容或个人信息»]
      { required := [.«个人用户», .«已登录», .«法律及协议允许»] }]

-- 组织邀请 · 邀请信息可分享对象限邀请方工作人员
def paragraph_1133 : Clause :=
  clause 1133 "2.3" "1c97ac10ed56b8b3" [
    express .organization .permission .user [.«发送或委托发送邀请»] { required := [.«企业用户»] },
    express .user .ban .otherUser [.«分享邀请信息»] { excluded := [.«接收人为邀请企业工作人员»] },
    express .organization .possibility .provider [.«共享受邀人信息»] { required := [.«满足部分功能需要»] },
    express .organization .duty .provider [.«依法收集使用共享»] { required := [.«处理受邀人信息»] },
    express .provider .ban .user [.«处理受邀人信息»] { excluded := [.«组织要求»] },
    express .provider .disclaimer .user [.«企业处理行为责任»]
      { required := [.«企业处理受邀人信息»] }]
    (needs := ["飞书隐私政策@FP", "豆包飞书账号服务须知@DB"])

-- 失去身份 · 要区分企业管理权和飞书依指示处置资料的权力
def paragraph_1414 : Clause :=
  clause 1414 "2.4" "b0c806b9ed930ccc" [
    express .organization .power .user [.«增删授权身份», .«调整权益与权限», .«限制服务内容»] { required := [.«授权用户»] },
    express .user .duty .organization [.«按组织授权范围规范使用»] { required := [.«授权用户»] },
    express .provider .power .user [.«删除身份下内容», .«转移身份下内容»] { required := [.«失去授权身份», .«企业处置指示»] },
    express .organization .duty .user [.«说明政策惯例及访问限制»] { required := [.«授权用户»] },
    express .provider .disclaimer .user [.«组织告知责任»] { required := [.«授权用户»] }]

-- 职场使用 · 外包厂商也须注意工具用途限定
def paragraph_1651 : Clause :=
  clause 1651 "2.5" "44a8134ee0720c82" [
    express .provider .priority .user [.«企业另约优先»]
      { required := [.«授权用户», .«同一事项冲突»] }
      (takesPriority := ["企业另约"]),
    express .provider .effect .user [.«主协议及账号须知补足»] { required := [.«授权用户», .«企业另约未规定»] },
    express .user .effect .provider [.«属职场工具使用»]
      { alternatives := [.«授权用户», .«外包身份»] }]
    (needs := ["企业另约", "豆包飞书账号服务须知@DB"])

-- 缔约关系 · 企业另约的优先范围限冲突事项
def paragraph_1804 : Clause :=
  clause 1804 "2.6" "a680782d4077c807" [
    express .provider .effect .user [.«飞书与三类用户共同缔约»],
    express .provider .priority .user [.«企业另约优先»]
      { required := [.«企业用户另订协议», .«同一事项冲突»] }
      (takesPriority := ["企业另约"]),
    express .provider .effect .user [.«主协议及账号须知补足»]
      { required := [.«企业另约未规定»] }]
    (needs := ["企业另约", "豆包飞书账号服务须知@DB"])

-- 注册 · 本节区分自建账号、已有凭证与免登录服务
def paragraph_1934 : Clause :=
  clause 1934 "3.1" "446a6dd5e8d0eaf1" [] (reason := "本节区分自建账号、已有凭证与免登录服务")

-- 账号设置 · 账号口令兼作相应服务的凭证
def paragraph_1946 : Clause :=
  clause 1946 "3.1.1" "484c0f75e33a6dd7" [
    express .user .permission .provider [.«经统一注册页或其他指定软件注册»],
    express .user .permission .provider [.«设置账号名»] { required := [.«字符合法且合规»] },
    express .user .permission .provider [.«自设密码»] { required := [.«达到安全要求»] },
    express .provider .effect .user [.«账号密码作为登录凭证»],
    express .user .duty .provider [.«维护更新数据并保证完整准确»]]

-- 外部登录 · 第三方限制可阻断登录，绑定只限相关授权信息
def paragraph_2129 : Clause :=
  clause 2129 "3.1.2" "6018cfe1fed164c0" [
    express .user .permission .provider [.«通过已有账号登录»]
      { required := [.«支持且获准的登录途径»],
        excluded := [.«第三方限制或禁止»] },
    express .user .duty .provider [.«确保实名登记»] { required := [.«已有账号登录»] },
    express .provider .permission .user [.«获取授权公开信息绑定账号»]
      { required := [.«已有账号登录», .«登录绑定用途»] }]
    (needs := ["第三方平台限制"])

-- 无账号访问 · 免登录服务仍受约束
def paragraph_2343 : Clause :=
  clause 2343 "3.1.3" "229d6b3b922ce031" [
    express .user .permission .provider [.«免账号访问»] { required := [.«属免账号服务»] },
    express .user .duty .provider [.«遵守本协议»] { required := [.«使用免账号服务»] }]

-- 统一登录 · 注册时也有资料展示安排
def paragraph_2383 : Clause :=
  clause 2383 "3.1.4" "62b2cf5dcb51edd9" [
    express .user .permission .provider [.«用统一账号注册飞书», .«用统一账号登录飞书»],
    express .provider .permission .user [.«展示使用账号相关信息»]
      { alternatives := [.«统一账号注册飞书», .«统一账号登录飞书»] }]

-- 产品互通 · 凭证共用，账号数据处理另循须知
def paragraph_2468 : Clause :=
  clause 2468 "3.1.5" "fd1affbe64764d8e" [
    express .user .permission .provider [.«登录使用体系内产品»] { required := [.«已有本账号»] },
    express .provider .duty .user [.«依须知处理相关账号数据»]
      { required := [.«登录体系内产品»] }]
    (needs := ["豆包飞书账号服务须知@DB"])

-- 企业AI · 限可访问数据和指定产品AI场景
def paragraph_2572 : Clause :=
  clause 2572 "3.1.6" "cfafbd1836cf5cc2" [
    express .user .effect .provider [.«视为同意向豆包或豆包工作传输供处理»]
      { required := [.«企业账号», .«在豆包或豆包工作用AI», .«有权访问的飞书数据»] }]

-- 使用安全 · 以下区分个人与企业身份
def paragraph_2675 : Clause :=
  clause 2675 "3.2" "d530938316ec37e0" [] (reason := "以下区分个人与企业身份")

-- 必要同步 · 仅在飞书使用企业账号时升级不换主体
def paragraph_2685 : Clause :=
  clause 2685 "3.2.1" "2f2a974dc7ae01e6" [
    express .provider .effect .user [.«账号服务同步设备权限等数据»] { required := [.«统一账号登录飞书», .«提供服务所必需»] },
    express .provider .effect .user [.«处理主体不因升级变更»]
      { required := [.«企业账号», .«仅在飞书使用», .«账号升级»] }]
    (needs := ["飞书隐私政策@FP"])

-- 账号责任 · 将内容依赖与账号控制分开核查
def paragraph_2844 : Clause :=
  clause 2844 "3.2.2" "f2db61ffd7b08b3e" [
    express .user .liability .provider [.«承担账号行为及后果»],
    express .user .duty .provider [.«自行判断接触内容»],
    express .user .liability .provider [.«承担内容使用风险»] { required := [.«使用内容»] },
    express .provider .disclaimer .user [.«内容风险损失»] { required := [.«内容风险致损»] }]

-- 信息更正 · 初始及验证资料可能另受限制
def paragraph_2998 : Clause :=
  clause 2998 "3.2.3" "d7c3ae624c6ec9b4" [
    express .user .permission .provider [.«浏览修改个人身份资料»] { required := [.«个人用户», .«完成注册登录和验证»] },
    express .user .duty .provider [.«经管理员修改身份信息»]
      { required := [.«授权用户», .«完成注册登录和验证»],
        excluded := [.«管理例外»] },
    express .user .possibility .provider [.«无法修改初始或验证资料»] { required := [.«安全识别需要»] }]

-- 管理员 · 以下列举账号权力及义务
def paragraph_3174 : Clause :=
  clause 3174 "3.2.4" "86f53691753fcaa4" [] (reason := "以下列举账号权力及义务")

-- 代表权 · 管理员须确认已经充分授权
def paragraph_3190 : Clause :=
  clause 3190 "3.2.4(1)" "10e38208a0464b08" [
    express .user .duty .provider [.«确保充分授权并代表组织»] { required := [.«管理员»] },
    express .provider .effect .user [.«推定管理员受组织协议约束»] { required := [.«管理员»] },
    express .provider .noDuty .user [.«解决组织协议纠纷»] { required := [.«因组织协议争议»] },
    express .provider .disclaimer .user [.«组织协议纠纷责任»]
      { required := [.«因组织协议争议»] }]
    (needs := ["组织协议及隐私政策"])

-- 管理权限 · 默认代表企业意志
def paragraph_3324 : Clause :=
  clause 3324 "3.2.4(2)" "675f1ad698e01036" [
    express .user .power .organization [.«管理成员与权限及通讯录», .«管理企业账号授权»] { required := [.«管理员»] },
    express .user .effect .provider [.«推定操作代表企业»] { required := [.«管理员», .«发出操作指令»] }]

-- 保证 · 以下四项由管理员作出
def paragraph_3406 : Clause :=
  clause 3406 "3.2.4(3)" "46558a9d667e3132" [] (reason := "以下四项由管理员作出")

-- 邀请告知 · 合同与人力资源必要性只是举例
def paragraph_3419 : Clause :=
  clause 3419 "①" "03cb5a25425df172" [
    express .user .duty .otherUser [.«充分说明加入组织依据»]
      { required := [.«管理员», .«邀请成员加入»] }] (sources := [3406])

-- 保密 · 同时保护企业与授权成员
def paragraph_3477 : Clause :=
  clause 3477 "②" "bd046094b5cdbd2c" [
    express .user .duty .organization [.«保守企业秘密»] { required := [.«管理员»] },
    express .user .duty .otherUser [.«保护授权用户信息隐私权益»] { required := [.«管理员»] }] (sources := [3406])

-- 账号安全 · 涵盖工作台信息
def paragraph_3521 : Clause :=
  clause 3521 "③" "00cb3a76cf947c10" [
    express .user .duty .organization [.«确保管理账号保密及工作台安全»]
      { required := [.«管理员»] }] (sources := [3406])

-- 行为责任 · 包括由管理员行为引起的服务变更后果
def paragraph_3549 : Clause :=
  clause 3549 "④" "f7c9376c633dbdde" [
    express .user .liability .provider [.«承担操作及相应服务后果»] { required := [.«管理员»] },
    express .user .duty .provider [.«赔偿飞书损失»] { required := [.«管理员», .«行为致飞书损失»] },
    express .user .duty .otherUser [.«赔偿他人损失»]
      { required := [.«管理员», .«行为致他人损失»] }] (sources := [3406])

-- 企业管控 · 原文从3.2.4跳到3.2.7，未补两款
def paragraph_3621 : Clause :=
  clause 3621 "3.2.7" "8bdf88bc76bd03f7" [] (reason := "原文从3.2.4跳到3.2.7，未补两款")

-- 开通条件 · 以下情形要求授权用户开通并使用服务
def paragraph_3638 : Clause :=
  clause 3638 "3.2.7@3638" "4139d1e66c48249f" [] (reason := "以下情形要求授权用户开通并使用服务")

-- 企业责任 · 仅限企业下的使用行为
def paragraph_3664 : Clause :=
  clause 3664 "3.2.7@3664" "ad32c4d174d87428" [
    express .organization .liability .user [.«负责管理授权用户行为»]
      { required := [.«企业下授权用户开通使用»] }] (sources := [3638])

-- 账号控制 · 管理员代表企业操作，处置对象为授权账号
def paragraph_3693 : Clause :=
  clause 3693 "3.2.7(1)" "0758a2c6acf322fc" [
    express .organization .power .user [.«管控授权账号及其数据»] { required := [.«企业下授权用户开通使用»] },
    express .user .power .otherUser [.«配置成员账号», .«查看登录和安全信息», .«单方停用授权账号», .«封禁授权账号», .«注销授权账号»]
      { required := [.«企业下授权用户开通使用», .«管理员代表企业»] }] (sources := [3638])

-- 信息安全 · 发布制度、授权管理和实际限制分开
def paragraph_3804 : Clause :=
  clause 3804 "3.2.7(2)" "a528137a0468b0a0" [
    express .organization .power .user [.«自建应用强化管控», .«发布安全制度», .«授权管理员执行安全制度»]
      { required := [.«企业下授权用户开通使用»] },
    express .organization .power .user [.«限制或撤回发布», .«限制或撤销添加», .«禁止截图下载», .«限制登录», .«冻结授权账号», .«限制功能»]
      { required := [.«企业下授权用户开通使用», .«依违规违纪程度采取措施»] }] (sources := [3638])

-- 组织内容 · 自行发现或被投诉的内容问题可能引来即时处置
def paragraph_3983 : Clause :=
  clause 3983 "3.2.7(3)" "76c78f28e04e86a8" [
    express .organization .power .user [.«管理授权身份内容»] { required := [.«企业下授权用户开通使用»] },
    express .organization .power .user [.«不预告删除组织内容», .«不预告屏蔽组织内容», .«视情节处置授权账号»]
      { required := [.«企业下授权用户开通使用»],
        alternatives := [.«发现违规内容», .«收到组织内违规内容投诉»] }] (sources := [3638])

-- 必要处理 · 仅取合同与人力资源两项依据
def paragraph_4133 : Clause :=
  clause 4133 "3.2.7(4)" "acf3d92e17761440" [
    express .organization .permission .user [.«收集处理登录使用信息», .«委托飞书处理企业数据与授权用户信息»]
      { required := [.«企业下授权用户开通使用»],
        alternatives := [.«履行合同必要», .«人力资源管理必要»] }] (sources := [3638])

-- 跨端限制 · 限于对应账号，影响范围可以只是部分
def paragraph_4213 : Clause :=
  clause 4213 "3.2.8" "29fb4ef994f06148" [
    express .user .duty .provider [.«遵守豆包账号要求»] { required := [.«统一账号登录飞书»] },
    express .provider .effect .user [.«对应飞书全部或部分不可用»]
      { required := [.«统一账号登录飞书»],
        alternatives := [.«统一账号被冻结», .«统一账号被封禁», .«统一账号已注销»] }]
    (needs := ["豆包飞书账号使用须知（链接至服务须知）@DB"])

-- 冻结 · 以下列出多种可能原因
def paragraph_4343 : Clause :=
  clause 4343 "3.3" "16efd09200904eae" [] (reason := "以下列出多种可能原因")

-- 风险限制 · 冻结和功能受限均属可能结果，转款限制仅为示例
def paragraph_4352 : Clause :=
  clause 4352 "3.3@4352" "dc9c095c0de92bd4" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«具备下列冻结事由»] }]

-- 规范违反 · 含法律文书
def paragraph_4411 : Clause :=
  clause 4411 "3.3(1)" "eb1fbade87125c3c" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«违反适用法令政策或文书»] }] (sources := [4352])

-- 有权机关 · 以实际冻结要求为条件
def paragraph_4438 : Clause :=
  clause 4438 "3.3(2)" "db5eb35d29f60ac9" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«有权机关要求冻结»] }] (sources := [4352])

-- 交易安全 · 风险、尝试和误导关联均可入围
def paragraph_4478 : Clause :=
  clause 4478 "3.3(3)" "f8686e272f04f865" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«运行交易安全需要»],
        alternatives := [.«已破坏交易秩序», .«可能破坏交易秩序», .«试图破坏交易秩序», .«误导性使用品牌», .«意图暗示关联»] }] (sources := [4352])

-- 投诉举证 · 不能省略对方证据和本人反证环节
def paragraph_4611 : Clause :=
  clause 4611 "3.3(4)" "9174ff336311c22d" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«被投诉», .«投诉方已举证»],
        excluded := [.«按要求提供反证»] }] (sources := [4352])

-- 操作异常 · 需有合理分析判断
def paragraph_4654 : Clause :=
  clause 4654 "3.3(5)" "82e79bdd895c5c1d" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«合理判断操作收益或兑换异常»] }] (sources := [4352])

-- 归属争议 · 不要求争议已有裁决
def paragraph_4687 : Clause :=
  clause 4687 "3.3(6)" "514b68455bd59e26" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«账号归属争议»] }] (sources := [4352])

-- 违反约定 · 同时涉及关联规则
def paragraph_4701 : Clause :=
  clause 4701 "3.3(7)" "0250ec9f3d2e1305" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号»],
        alternatives := [.«违反协议», .«违反规则», .«违反其他相关协议»] }] (sources := [4352])
    (needs := ["相关协议及规则"])

-- 类似风险 · 仍需合理判断
def paragraph_4723 : Clause :=
  clause 4723 "3.3(8)" "f010ccc5925ff83f" [
    express .provider .possibility .user [.«冻结或限制全部或部分功能»]
      { required := [.«飞书内使用账号», .«合理判断同类行为或风险»] }] (sources := [4352])

-- 注销 · 按留存编号直接进入3.4.3
def paragraph_4762 : Clause :=
  clause 4762 "3.4" "35b939b65ae0bd01" [] (reason := "按留存编号直接进入3.4.3")

-- 注销与删除 · 不能登录和届期删除分开，违规处置另列
def paragraph_4769 : Clause :=
  clause 4769 "3.4.3" "6c7cbc1e8be0bd97" [
    express .provider .effect .user [.«对应飞书不能登录使用»] { required := [.«统一账号已注销»] },
    express .provider .duty .user [.«依约依法届期删除对应文件数据»] { required := [.«统一账号已注销»] },
    express .provider .power .user [.«要求冻结或注销对应适用服务», .«删除或匿名化存储数据»]
      { alternatives := [.«违反适用法律法规», .«违反协议»] },
    express .provider .disclaimer .user [.«违规处置责任»] { required := [.«违规处置»] },
    express .user .liability .provider [.«承担违规处置所致数据损失»] { required := [.«违规处置导致数据损失»] }]

-- AI范围 · 限飞书提供的语义理解与内容生成等服务
def paragraph_5007 : Clause :=
  clause 5007 "4.1" "a12c15300b074e94" [
    express .provider .effect .user [.«飞书AI属于本服务»]] (needs := ["飞书算法及模型使用须知"])

-- 输入权源 · 提示词也须核对
def paragraph_5192 : Clause :=
  clause 5192 "4.2" "02a9f929ff1cb0a7" [
    express .user .duty .provider [.«确保内容自有知识产权或合法授权», .«保证输入合法不侵权且符合公序良俗»]
      { required := [.«使用飞书AI»] },
    express .user .ban .provider [.«诱导侵权或违背公序良俗»] { required := [.«使用飞书AI»] }]

-- AI行为 · 区分内容处置与账号处置
def paragraph_5377 : Clause :=
  clause 5377 "4.3" "e7eeab7b613354c3" [
    express .user .duty .provider [.«遵守适用法规»] { required := [.«使用飞书AI»] },
    express .user .ban .provider [.«违法不当侵权或违约活动», .«发布输入输出传播违约内容», .«制作复制发布传播虚假信息»]
      { required := [.«使用飞书AI»] },
    express .provider .power .user [.«停止生成传输», .«屏蔽或删除内容», .«视情节警告限用封禁直至注销», .«保存记录», .«向主管部门报告»]
      { required := [.«违反AI行为约定»] }]

-- 标识 · 用户外发标识限法定情形
def paragraph_5598 : Clause :=
  clause 5598 "4.4" "86c5196d06438452" [
    express .user .duty .provider [.«显著标识或提示»] { required := [.«对外提供发布传播AI编辑制作内容», .«依法应标识»] },
    express .user .duty .provider [.«阅读理解标识规定»] { required := [.«使用飞书AI»] },
    express .user .ban .provider [.«制作发布传播虚假侵权等违法信息»] { required := [.«使用生成式技术»] },
    express .provider .power .user [.«添加AI标识»] { required := [.«AI生成合成», .«法规要求»] },
    express .user .ban .provider [.«删除篡改伪造或误导修改AI标识»] { required := [.«平台已加标识»] }]

-- 输出责任 · 不主张权利未授予商业用途
def paragraph_5883 : Clause :=
  clause 5883 "4.5" "a076567f4da5cd89" [
    express .provider .duty .user [.«遵守法律和公德»] { required := [.«使用飞书AI»] },
    express .provider .effort .user [.«提升输出准确可靠性»],
    express .provider .effect .user [.«输出不代表平台观点», .«不主张输出权利»],
    express .provider .disclaimer .user [.«输出及用户使用或违规责任»],
    express .user .duty .provider [.«审查判断输出»] { required := [.«使用飞书AI»] },
    express .user .liability .provider [.«承担账号行为与内容责任»],
    express .user .ban .provider [.«因输出不准或不适用追责»]]

-- 真实性 · 对外传播的责任条件
def paragraph_6091 : Clause :=
  clause 6091 "4.6" "9df58f2cfb143815" [
    express .user .liability .provider [.«对真实性负责»] { alternatives := [.«对外发布指令输出», .«对外传播指令输出»] }]

-- 相似输出 · 技术相似不足以确权
def paragraph_6147 : Clause :=
  clause 6147 "4.7" "aa98f8f442d98514" [
    express .provider .possibility .user [.«不同用户输出相似»],
    express .provider .effect .user [.«不因相似取得他人输出权属»] { required := [.«输出相似»] }]

-- 参考限制 · 重大事项咨询为建议
def paragraph_6230 : Clause :=
  clause 6230 "4.8" "eb5c05c716816694" [
    express .user .ban .provider [.«将输出作为专业建议», .«商用输出», .«参考以外目的使用输出»],
    express .user .advice .provider [.«咨询权威机构»] { required := [.«可能产生重大影响»] },
    express .user .liability .provider [.«承担依赖后果及风险»] { alternatives := [.«依据输出判断», .«依据输出行动»] }]

-- 反馈改进 · 主动评价触发特定处理，不能外推到所有输入
def paragraph_6427 : Clause :=
  clause 6427 "4.9" "7645ebc4534920b1" [
    express .user .permission .provider [.«主动评价AI输出»],
    express .provider .effect .user [.«收集反馈和相关输入输出改进功能»] { required := [.«主动提交AI反馈»] },
    express .provider .duty .user [.«匿名化反馈涉及的个人信息»] { required := [.«主动提交AI反馈», .«含个人或授权用户个人信息»] },
    express .user .advice .provider [.«避免主动反馈»] { required := [.«不希望用于改进»] },
    express .user .duty .provider [.«遵守AI功能协议与须知»]
      { required := [.«使用飞书AI»] }]
    (needs := ["AI功能协议及使用须知"])

-- 提供方 · 排除产品内明确由飞书提供者
def paragraph_6639 : Clause :=
  clause 6639 "4.10" "6151ad166033e9ad" [
    express .external .effect .user [.«豆包等相应服务由春田知韵或第三方提供»]
      { required := [.«豆包或其他第三方相关服务»],
        excluded := [.«飞书内明确由飞书提供»] },
    express .provider .disclaimer .user [.«第三方相应责任义务»]
      { required := [.«豆包或其他第三方相关服务»],
        excluded := [.«飞书内明确由飞书提供»] }]

-- 有限许可 · 服务访问、飞书内容与再利用有别
def paragraph_6795 : Clause :=
  clause 6795 "5.1" "31ee081c606bf9d3" [
    express .user .permission .provider [.«访问使用飞书»]
      { required := [.«条款范围内»],
        excluded := [.«许可已撤销»] },
    express .user .permission .provider [.«访问飞书内容»]
      { required := [.«条款范围内», .«经本服务»],
        excluded := [.«许可已撤销»] },
    express .user .effect .provider [.«非独占有限许可»],
    express .provider .power .user [.«撤销许可»],
    express .user .ban .provider [.«转让许可», .«分许可», .«绕过服务访问飞书内容»],
    express .user .ban .provider [.«复制改编重制», .«分发传送广播展示», .«销售授权», .«垂直搜索镜像», .«其他未经授权访问使用»]
      { alternatives := [.«本服务», .«飞书内容»],
        excluded := [.«飞书或授权方事先书面同意»] },
    express .provider .effect .user [.«保留服务和飞书内容权利»]]

-- 试用服务 · 不能从试用推出发售义务
def paragraph_7017 : Clause :=
  clause 7017 "5.2" "0230f7c215c2e197" [
    express .provider .possibility .organization [.«提供试用»] { required := [.«企业用户»] },
    express .provider .effect .organization [.«试用按现状可用提供»] { required := [.«试用服务»] },
    express .provider .possibility .organization [.«有限或不提供技术支持»] { required := [.«试用服务», .«法律允许»] },
    express .provider .possibility .organization [.«不另通知变更或停止试用»] { required := [.«试用服务»] },
    express .provider .noDuty .organization [.«最终发布发售或组合提供试用产品»] { required := [.«试用服务»] }]

-- 供应差异 · 部分功能可能限群体或需付费
def paragraph_7199 : Clause :=
  clause 7199 "5.3" "b5f94892fd9774f0" [
    express .provider .possibility .user [.«仅向部分用户或以特定方式提供»],
    express .provider .effect .user [.«功能以实际提供为准»]]

-- 更新维护 · 非常规维护有事后尽力通知条款
def paragraph_7284 : Clause :=
  clause 7284 "5.4" "57fb9c674d3b336f" [
    express .provider .power .user [.«更新修改迁移增减功能或引入第三方», .«检修维护»]
      { alternatives := [.«提升体验», .«新需求», .«安全稳定需要», .«法律监管要求»] },
    express .provider .possibility .user [.«合理时间中断暂停»] { required := [.«更新或维护»] },
    express .provider .disclaimer .user [.«合理中断责任»] { required := [.«更新维护致合理中断»] },
    express .provider .effort .user [.«事后合理通知»] { required := [.«非常规维护因不可抗力或运营商等»] }]

-- 测试版 · 服务水平与安全性不保证
def paragraph_7515 : Clause :=
  clause 7515 "5.5" "37e0efe52b483f09" [
    express .provider .disclaimer .user [.«保证可用性水平安全性»] { required := [.«测试版»] }]

-- 跨境协作 · 境外访问和传输是两条路径
def paragraph_7577 : Clause :=
  clause 7577 "5.6" "99c1975b8dfb17dd" [
    express .user .permission .provider [.«通过Lark跨境协作»] { required := [.«授权用户», .«境外协作对象符合条件»] },
    express .organization .effect .provider [.«委托加密传至境外或由境外访问»]
      { required := [.«授权用户与Lark用户协作», .«企业管理数据»] }]

-- 行为要求 · 下列内容包括配置、备份和行为限制
def paragraph_7729 : Clause :=
  clause 7729 "6.1" "63eb65ed97870e02" [] (reason := "下列内容包括配置、备份和行为限制")

-- 接入安全 · 内容引发与违约引发的责任分别可查
def paragraph_7738 : Clause :=
  clause 7738 "6.1@7738" "746da850e5fda4ab" [
    express .user .duty .provider [.«正确配置使用», .«保护并备份自己内容»],
    express .user .duty .provider [.«保证所接入对象安全稳定有效», .«保证无其他程序及有害特征», .«避免损害系统及数据»]
      { required := [.«接入算法模型数据产品或服务»] },
    express .user .liability .provider [.«承担安全漏洞责任»] { alternatives := [.«自身内容致漏洞», .«违约使用致漏洞»] }]

-- 禁止事项 · 以下各款适用于服务使用
def paragraph_8000 : Clause :=
  clause 8000 "6.1@8000" "854b94a60af8963b" [] (reason := "以下各款适用于服务使用")

-- 干扰运行 · 包括自动化采集及造成严重负荷
def paragraph_8010 : Clause :=
  clause 8010 "6.1.1" "82a50e25512290d0" [
    express .user .ban .provider [.«借工具干扰破坏修改运行», .«借自动化脚本采集互动», .«大量占用资源影响通畅»]
      { excluded := [.«飞书授权或许可»] }] (sources := [8000])

-- 网络安全 · 限利用或针对本服务的行为
def paragraph_8172 : Clause :=
  clause 8172 "6.1.2" "6feb4c60775d3a72" [
    express .user .ban .provider [.«危害计算机网络安全»] { required := [.«利用或针对本服务»] }] (sources := [8000])

-- 非法侵入 · 利用或针对本服务时，用户不得非法侵入干扰或窃取网络数据
def paragraph_8211 : Clause :=
  clause 8211 "6.1.2(1)" "1546ffe0d7075212" [
    express .user .ban .provider [.«非法侵入干扰或窃取网络数据»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 专用工具 · 利用或针对本服务时，用户不得提供危害网络安全专用工具
def paragraph_8248 : Clause :=
  clause 8248 "6.1.2(2)" "4e237ac7e8c4bb85" [
    express .user .ban .provider [.«提供危害网络安全专用工具»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 明知帮助 · 利用或针对本服务且明知危害网络安全时，用户不得提供技术推广结算等帮助
def paragraph_8301 : Clause :=
  clause 8301 "6.1.2(3)" "61eab5260068843d" [
    express .user .ban .otherUser [.«提供技术推广结算等帮助»]
      { required := [.«利用或针对本服务», .«明知危害网络安全»] }] (sources := [8172])

-- 无权访问 · 利用或针对本服务，排除获许可时，用户不得使用数据或进入服务器账号
def paragraph_8344 : Clause :=
  clause 8344 "6.1.2(4)" "a4c9518330d9aeb3" [
    express .user .ban .provider [.«使用数据或进入服务器账号»]
      { required := [.«利用或针对本服务»],
        excluded := [.«获许可»] }] (sources := [8172])

-- 非法改动 · 利用或针对本服务，排除获许可时，用户不得进入网络系统并增删改存储信息
def paragraph_8372 : Clause :=
  clause 8372 "6.1.2(5)" "ecd81c6ea2b9a48e" [
    express .user .ban .provider [.«进入网络系统并增删改存储信息»]
      { required := [.«利用或针对本服务»],
        excluded := [.«获许可»] }] (sources := [8172])

-- 未许测试 · 利用或针对本服务，排除获许可时，用户不得试图探测测试系统网络弱点或破坏安全
def paragraph_8412 : Clause :=
  clause 8412 "6.1.2(6)" "9b5e1ce4b1679372" [
    express .user .ban .provider [.«试图探测测试系统网络弱点或破坏安全»]
      { required := [.«利用或针对本服务»],
        excluded := [.«获许可»] }] (sources := [8172])

-- 破坏运行 · 利用或针对本服务时，用户不得试图干扰破坏运行、故意传播恶意程序或病毒
def paragraph_8457 : Clause :=
  clause 8457 "6.1.2(7)" "02658a67c6f5685c" [
    express .user .ban .provider [.«试图干扰破坏运行», .«故意传播恶意程序或病毒»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 数据包 · 利用或针对本服务时，用户不得伪造数据包全部或部分名称
def paragraph_8513 : Clause :=
  clause 8513 "6.1.2(8)" "b8398d9d186ef483" [
    express .user .ban .provider [.«伪造数据包全部或部分名称»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 服务再用 · 本款未重述第5.1款的书面同意条件
def paragraph_8536 : Clause :=
  clause 8536 "6.1.2(9)" "4fd676162bf8fe3f" [
    express .user .ban .provider [.«复制模仿修改翻译改编服务», .«出借出售转许可传播转让服务», .«逆向工程反汇编编译或尝试发现源码»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 账号注册 · 利用或针对本服务时，用户不得恶意注册含频繁批量注册
def paragraph_8624 : Clause :=
  clause 8624 "6.1.2(10)" "762cca7cb836d057" [
    express .user .ban .provider [.«恶意注册含频繁批量注册»] { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 商业信息 · 利用或针对本服务时，用户不得自动获取第三方商业信息、侵犯商业秘密或知识产权
def paragraph_8654 : Clause :=
  clause 8654 "6.1.2(11)" "00d78a676bb8f40b" [
    express .user .ban .provider [.«自动获取第三方商业信息», .«侵犯商业秘密或知识产权»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 其他限制 · 利用或针对本服务时，用户不得其他违反法规协议规则或侵权行为
def paragraph_8708 : Clause :=
  clause 8708 "6.1.2(12)" "e91e4137633731ea" [
    express .user .ban .provider [.«其他违反法规协议规则或侵权行为»]
      { required := [.«利用或针对本服务»] }] (sources := [8172])

-- 目的限制 · 个人用途仍需核对企业管理或办公协作目的
def paragraph_8746 : Clause :=
  clause 8746 "6.1.3" "58478395b8da2174" [
    express .user .ban .provider [.«使用飞书»] { excluded := [.«企业管理或办公协作目的»] },
    express .user .ban .provider [.«以其他目的宣传推销或经营服务»]
      { required := [.«非服务原有目的»] }] (sources := [8000])

-- 访问措施 · 用户不得规避访问限制
def paragraph_8829 : Clause :=
  clause 8829 "6.1.4" "6f6ca92c4bdc07f7" [
    express .user .ban .provider [.«规避访问限制»]] (sources := [8000])

-- 嵌入 · 用户不得将全部或部分服务纳入其他程序产品
def paragraph_8859 : Clause :=
  clause 8859 "6.1.5" "bf8aff7960ad80ae" [
    express .user .ban .provider [.«将全部或部分服务纳入其他程序产品»]] (sources := [8000])

-- 身份陈述 · 用户不得冒充人或组织、不当陈述身份关系或误导内容来源
def paragraph_8888 : Clause :=
  clause 8888 "6.1.6" "8cf195c195f86cdf" [
    express .user .ban .provider [.«冒充人或组织», .«不当陈述身份关系或误导内容来源»]] (sources := [8000])

-- 他人账号 · 排除飞书授权或许可时，用户不得使用或试用他人账号服务系统
def paragraph_8976 : Clause :=
  clause 8976 "6.1.7" "8b6892209fae0170" [
    express .user .ban .provider [.«使用或试用他人账号服务系统»] { excluded := [.«飞书授权或许可»] },
    express .user .ban .provider [.«创建虚假身份»]] (sources := [8000])

-- 好友关系 · 超出正常沟通交流目的时，用户不得添加或诱导添加好友
def paragraph_9023 : Clause :=
  clause 9023 "6.1.8" "4b98d1031d5bb6a9" [
    express .user .ban .provider [.«添加或诱导添加好友»] { required := [.«超出正常沟通交流目的»] }] (sources := [8000])

-- 高风险用途 · 免责主张以所列后果为条件
def paragraph_9115 : Clause :=
  clause 9115 "6.1.9" "cfe0329c77db45fd" [
    express .user .ban .provider [.«高风险或所列特定用途使用»],
    express .provider .disclaimer .user [.«高风险使用所致伤亡财损环境破坏»]
      { required := [.«高风险用途致所列损害»] }] (sources := [8000])

-- 其他违规 · 用户不得其他违反法规协议规则或侵权行为
def paragraph_9219 : Clause :=
  clause 9219 "6.1.10" "333bdd2ae1a248dd" [
    express .user .ban .provider [.«其他违反法规协议规则或侵权行为»]] (sources := [8000])

-- 内容规范 · 下列限制包括未公开上传的内容
def paragraph_9262 : Clause :=
  clause 9262 "6.2" "9ae9ddf6e871f36b" [] (reason := "下列限制包括未公开上传的内容")

-- 守法义务 · 非公开内容也受限制
def paragraph_9273 : Clause :=
  clause 9273 "6.2.1" "b3649de4a2277a28" [
    express .user .duty .provider [.«确保开发利用上传评论存储分享等内容合法»],
    express .provider .power .user [.«立即采取相应措施»] { required := [.«内容违法»] }]

-- 宪法原则 · 用户不得违反宪法基本原则
def paragraph_9394 : Clause :=
  clause 9394 "6.2.1(1)" "32a4772ed4e99b65" [
    express .user .ban .provider [.«违反宪法基本原则»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储违反宪法基本原则信息»]] (sources := [9273])

-- 国家安全 · 用户不得危害国家安全泄密
def paragraph_9411 : Clause :=
  clause 9411 "6.2.1(2)" "eff8caa93c525fd6" [
    express .user .ban .provider [.«危害国家安全泄密»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储危安泄密信息»]] (sources := [9273])

-- 国家统一 · 用户不得颠覆政权或分裂国家等
def paragraph_9430 : Clause :=
  clause 9430 "6.2.1(3)" "f57c59279765fae1" [
    express .user .ban .provider [.«颠覆政权或分裂国家等»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储颠覆分裂信息»]] (sources := [9273])

-- 国家荣誉 · 用户不得损害国家荣誉利益
def paragraph_9465 : Clause :=
  clause 9465 "6.2.1(4)" "8599ac2e4e166579" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储损害国家荣誉利益信息»]] (sources := [9273])

-- 极端主义 · 用户不得宣扬恐怖主义或极端主义
def paragraph_9480 : Clause :=
  clause 9480 "6.2.1(5)" "779c7ffb197fb378" [
    express .user .ban .provider [.«宣扬恐怖主义或极端主义»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储恐怖极端宣传信息»]] (sources := [9273])

-- 民族团结 · 用户不得民族仇恨歧视破坏团结
def paragraph_9497 : Clause :=
  clause 9497 "6.2.1(6)" "583e2a5c8dfdf339" [
    express .user .ban .provider [.«民族仇恨歧视破坏团结»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储民族仇恨歧视信息»]] (sources := [9273])

-- 地域仇恨 · 用户不得煽动地域歧视仇恨
def paragraph_9521 : Clause :=
  clause 9521 "6.2.1(7)" "a076e553913da331" [
    express .user .ban .provider [.«煽动地域歧视仇恨»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储煽动地域歧视仇恨信息»]] (sources := [9273])

-- 宗教政策 · 用户不得破坏宗教政策或宣扬邪教迷信
def paragraph_9538 : Clause :=
  clause 9538 "6.2.1(8)" "166d7140b729aac4" [
    express .user .ban .provider [.«破坏宗教政策或宣扬邪教迷信»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储破坏宗教政策或邪教迷信信息»]] (sources := [9273])

-- 谣言 · 用户不得编造散布谣言虚假信息扰乱秩序
def paragraph_9562 : Clause :=
  clause 9562 "6.2.1(9)" "5c9b4daace2656e1" [
    express .user .ban .provider [.«编造散布谣言虚假信息扰乱秩序»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储扰序谣言虚假信息»]] (sources := [9273])

-- 违法内容 · 用户不得涉黄赌暴恐或教唆犯罪
def paragraph_9599 : Clause :=
  clause 9599 "6.2.1(10)" "b3370b3114e5a991" [
    express .user .ban .provider [.«涉黄赌暴恐或教唆犯罪»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储涉黄赌暴恐或教唆犯罪信息»]] (sources := [9273])

-- 网络安全 · 用户不得危害网络或国家安全荣誉利益
def paragraph_9634 : Clause :=
  clause 9634 "6.2.1(11)" "b8fed3dedcbb2a7d" [
    express .user .ban .provider [.«危害网络或国家安全荣誉利益»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储危害网络或国家安全荣誉利益信息»]] (sources := [9273])

-- 侮辱诽谤 · 用户不得侮辱诽谤侵权
def paragraph_9666 : Clause :=
  clause 9666 "6.2.1(12)" "0c6da53bcfe9868b" [
    express .user .ban .provider [.«侮辱诽谤侵权»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储侮辱诽谤侵权信息»]] (sources := [9273])

-- 恐吓威胁 · 用户不得恐吓威胁人肉搜索
def paragraph_9690 : Clause :=
  clause 9690 "6.2.1(13)" "271ab69b762458cc" [
    express .user .ban .provider [.«恐吓威胁人肉搜索»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储恐吓威胁人肉搜索信息»]] (sources := [9273])

-- 英烈保护 · 用户不得歪曲英烈事迹或侵害英烈权益
def paragraph_9716 : Clause :=
  clause 9716 "6.2.1(14)" "557e2998d83eb249" [
    express .user .ban .provider [.«歪曲英烈事迹或侵害英烈权益»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储侵害英烈信息»]] (sources := [9273])

-- 公序良俗 · 用户不得粗俗语言损害公序良俗
def paragraph_9774 : Clause :=
  clause 9774 "6.2.1(15)" "ee49971959ef4afa" [
    express .user .ban .provider [.«粗俗语言损害公序良俗»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储粗俗有损公序信息»]] (sources := [9273])

-- 侵权 · 用户不得侵犯隐私人格或知识产权等
def paragraph_9796 : Clause :=
  clause 9796 "6.2.1(16)" "e85d7b8d215178d8" [
    express .user .ban .provider [.«侵犯隐私人格或知识产权等»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储侵犯他人合法权益信息»]] (sources := [9273])

-- 招揽内容 · 须另核双方同意关系和垃圾邮件定义
def paragraph_9830 : Clause :=
  clause 9830 "6.2.1(17)" "f32a40390b38c6cf" [
    express .user .ban .provider [.«广告垃圾消息或其他招揽»]
      { excluded := [.«已取得条款所需同意»] } (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储广告垃圾消息或其他招揽»]
      { excluded := [.«已取得条款所需同意»] }] (sources := [9273])
    (needs := ["飞书企业邮箱反垃圾邮件规范"])

-- 未成年人 · 保护对象并不表明其有服务使用资格
def paragraph_9917 : Clause :=
  clause 9917 "6.2.1(18)" "c7c95d0e5dd8e525" [
    express .user .ban .provider [.«侵害未成年人权益或健康»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储侵害未成年人权益或健康信息»]] (sources := [9273])

-- 其他信息 · 用户不得其他违法违背公序干扰运营或侵权信息
def paragraph_9946 : Clause :=
  clause 9946 "6.2.1(19)" "7fb63015b6637b4e" [
    express .user .ban .provider [.«其他违法违背公序干扰运营或侵权信息»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«存储其他违法违背公序干扰运营或侵权信息»]] (sources := [9273])

-- 投诉与处理 · 事前不通知和事后告知处理结果区分
def paragraph_10007 : Clause :=
  clause 10007 "6.3" "88e92ec8e84208b3" [
    express .provider .power .user [.«不预告删除或屏蔽内容»] { alternatives := [.«发现违法违约», .«收到违法违约举报投诉»] },
    express .provider .power .user [.«视情节和要求警告限用封禁直至注销»]
      { required := [.«违规账号»],
        alternatives := [.«发现违法违约», .«收到违法违约举报投诉»] },
    express .provider .duty .user [.«告知处理结果»] { required := [.«已依本款处置»] }]

-- 企业责任 · 以组织授权的使用为限
def paragraph_10153 : Clause :=
  clause 10153 "6.4" "94e092f3b792451d" [
    express .organization .duty .provider [.«确保授权用户依法依约使用»],
    express .organization .liability .provider [.«承担授权用户违规责任»] { required := [.«授权用户违法或违约»] }]

-- 第三方应用 · 直接入口也可能由第三方提供
def paragraph_10230 : Clause :=
  clause 10230 "7.1" "edf9c406495c6fe0" [
    express .provider .permission .external [.«允许第三方接入开放平台»],
    express .user .permission .provider [.«经工作台或内置入口使用第三方服务»],
    express .user .advice .provider [.«辨明提供者»],
    express .user .duty .provider [.«遵守本协议和第三方条款»] { required := [.«使用第三方服务»] },
    express .provider .disclaimer .user [.«第三方服务责任»]
      { required := [.«使用第三方服务»],
        excluded := [.«法规或本条款另定»] },
    express .provider .effect .user [.«向第三方传输供调用的相关数据»]
      { required := [.«使用第三方服务», .«满足使用目的»] }]
    (needs := ["第三方用户协议与隐私政策"])

-- 调整后果 · 可能停供或受限
def paragraph_10557 : Clause :=
  clause 10557 "7.2" "1bc3a21fb6ae126d" [
    express .provider .possibility .user [.«调整第三方政策或服务», .«调整影响相关服务»],
    express .provider .disclaimer .user [.«调整影响责任»]
      { required := [.«第三方政策服务调整»],
        excluded := [.«法律明确另定»] }]

-- 开通前提 · 管理员有组织授权仍需涉及成员明确同意
def paragraph_10670 : Clause :=
  clause 10670 "7.3" "e01a8b088d2d3e57" [
    express .user .duty .provider [.«先了解第三方功能协议隐私政策»] { required := [.«拟选择第三方服务»] },
    express .organization .duty .otherUser [.«充分说明并取得成员明确同意»]
      { required := [.«管理员获企业授权», .«拟开通并提供成员个人信息»] },
    express .user .duty .otherUser [.«充分说明并取得成员明确同意»]
      { required := [.«管理员获企业授权», .«拟开通并提供成员个人信息»] },
    express .user .duty .organization [.«先确认组织安全合规要求»]
      { required := [.«授权用户», .«拟选择第三方服务»] }]
    (needs := ["组织安全合规规定", "第三方协议及隐私政策"])

-- 外链 · 外链不代表认可安全合法性
def paragraph_10925 : Clause :=
  clause 10925 "7.4" "9e9068843bd89ec5" [
    express .provider .effect .user [.«不因链接认可合法或安全»],
    express .user .effect .provider [.«受第三方约定约束»]
      { required := [.«使用第三方链接资源»],
        excluded := [.«协议另定»] },
    express .provider .disclaimer .user [.«使用第三方链接资源行为»]
      { required := [.«使用第三方链接资源»],
        excluded := [.«协议另定»] }]
    (needs := ["第三方资源协议"])

-- 用户材料 · 包括上传制作发送和平台附加元素
def paragraph_11104 : Clause :=
  clause 11104 "8.1" "4262250662979004" [
    express .user .permission .provider [.«上传创作或发送数字材料», .«添加平台图案贴纸头像»],
    express .user .duty .provider [.«确保必要权利或合法授权», .«保证平台使用展示保留合法不侵权»]
      { alternatives := [.«上传内容», .«存储内容», .«共享内容»] },
    express .provider .disclaimer .user [.«用户内容及他人上传存储共享责任»]]

-- 分享许可 · 明示限制仅约束分享双方
def paragraph_11293 : Clause :=
  clause 11293 "8.2" "df99c826d8d5a38f" [
    express .otherUser .permission .user [.«免费无限制使用分享内容»]
      { required := [.«分享给该用户»],
        excluded := [.«向对方明确说明限制»] },
    express .user .effect .provider [.«限制只约束分享双方»] { required := [.«分享给该用户», .«向对方明确说明限制»] },
    express .user .duty .provider [.«确保愿意且能授予相应权利»] { required := [.«上传传播提供或分享内容»] }]

-- 内容控制 · 权属、组织权限和实际处置分开
def paragraph_11442 : Clause :=
  clause 11442 "8.3" "262128344ffeb111" [
    express .provider .effect .user [.«不主张用户内容所有权»],
    express .provider .duty .organization [.«提供使用控制选项»] { required := [.«授权用户»] },
    express .organization .power .user [.«启停访问或第三方服务», .«管理许可保留和外传设置»] { required := [.«授权用户»] },
    express .organization .possibility .provider [.«访问使用披露修改限制或删除用户内容»]
      { required := [.«授权用户», .«组织作出相应决定»] },
    express .organization .duty .user [.«事前充分说明并取得明确同意»] { required := [.«代表企业使用»] }]

-- 备份与留存 · 保有副本的可能性不证明有权继续用
def paragraph_11680 : Clause :=
  clause 11680 "8.4" "b2426b49ba21630f" [
    express .provider .effect .user [.«不提供内容备份»],
    express .otherUser .possibility .user [.«继续使用或允许他人使用副本»] { required := [.«从服务中删除用户内容»] }]

-- 提交责任 · 内容和传播后果均在内
def paragraph_11823 : Clause :=
  clause 11823 "8.5" "27ce557ba3b20437" [
    express .user .liability .provider [.«承担内容及提交传播后果»],
    express .user .ban .provider [.«提交违法材料»]]

-- 举报申诉 · 投诉与反证均有处理渠道
def paragraph_11904 : Clause :=
  clause 11904 "8.6" "9dacefc71ab0af17" [
    express .user .permission .provider [.«经公示渠道或邮件举报»],
    express .user .duty .provider [.«提供初步证明»] { required := [.«投诉举报»] },
    express .provider .duty .user [.«依法及时受理处理»] { required := [.«收到投诉举报»] },
    express .user .permission .provider [.«提交相反权利证明申诉»] { required := [.«被权利人投诉»] },
    express .provider .duty .user [.«依法及时处理申诉»] { required := [.«收到申诉»] }]

-- 查阅限制 · 另查分享时是否已有明示同意
def paragraph_12124 : Clause :=
  clause 12124 "8.7" "bf4c06753493a80f" [
    express .user .duty .provider [.«自行判断他人内容»] { required := [.«查看他人内容»] },
    express .user .liability .provider [.«承担查看风险»] { required := [.«查看他人内容»] },
    express .user .ban .provider [.«使用复制转载传播播放展示出售或许可他人内容»]
      { required := [.«他人提供的内容»],
        excluded := [.«权利人明示同意»] }]

-- 隐私接受 · 监护阅读程序与1.3资格限制分别判断
def paragraph_12235 : Clause :=
  clause 12235 "9.1" "8480f6d26d311f8b" [
    express .user .effect .provider [.«视为接受隐私政策»] { required := [.«使用»] },
    express .minor .duty .provider [.«在监护指导下共同阅读同意隐私政策»]
      { required := [.«未满十八岁», .«拟使用»] }]
    (needs := ["飞书隐私政策@FP"])

-- 隐私更新 · 继续访问亦属接受条件
def paragraph_12338 : Clause :=
  clause 12338 "9.2" "f198618f7af4ad80" [
    express .provider .possibility .user [.«调整隐私政策»] { alternatives := [.«规范变化», .«服务变化»] },
    express .user .effect .provider [.«视为接受隐私更新»]
      { required := [.«隐私政策已更新»],
        alternatives := [.«继续访问», .«继续使用»] }]
    (needs := ["飞书隐私政策@FP"])

-- 安全努力 · 传输安全不作保证
def paragraph_12447 : Clause :=
  clause 12447 "9.3" "6a6bcb3a04ba446e" [
    express .provider .effort .user [.«在商业合理范围保护个人信息»],
    express .provider .disclaimer .user [.«保证网络传输安全保密»]]

-- 委托处理 · 以下限企业控制数据内的成员及管理员信息
def paragraph_12555 : Clause :=
  clause 12555 "9.4" "6d7275e0e2c9d74b" [] (reason := "以下限企业控制数据内的成员及管理员信息")

-- 必要授权 · 合同必要性及依法管理人事的必要性为备选
def paragraph_12605 : Clause :=
  clause 12605 "9.4(1)" "fbfb0e89609eb348" [
    express .organization .permission .user [.«作为处理者处理授权用户信息»]
      { alternatives := [.«订立履行合同必要», .«依法依规依劳动合同人事管理必要»] },
    express .organization .permission .provider [.«委托飞书处理成员信息»]
      { required := [.«实现功能服务所需»],
        alternatives := [.«订立履行合同必要», .«依法依规依劳动合同人事管理必要»] }] (sources := [12555])

-- 处理范围 · 共享另查管理员同意，不能由合理范围推得
def paragraph_12730 : Clause :=
  clause 12730 "9.4(2)" "2c087123c345eff7" [
    express .provider .ban .organization [.«收集存储处理传输企业控制数据»] { excluded := [.«企业数字化办公目的»] },
    express .provider .ban .organization [.«收集存储处理传输企业控制数据»] { excluded := [.«合理范围»] },
    express .provider .ban .organization [.«收集存储处理传输企业控制数据»] { excluded := [.«基于飞书服务实现方式»] },
    express .provider .ban .organization [.«共享企业控制数据»]
      { excluded := [.«管理员同意»] }] (sources := [12555])

-- 应用角色 · 第三方与平台分别承担角色
def paragraph_12827 : Clause :=
  clause 12827 "9.4(3)" "37708e755cb2b5ed" [
    express .organization .effect .user [.«企业为最终用户信息处理者»] { alternatives := [.«企业自建应用», .«第三方应用»] },
    express .provider .effect .organization [.«飞书提供平台技术服务»]
      { alternatives := [.«企业自建应用», .«第三方应用»] },
    express .provider .disclaimer .user [.«第三方应用处理成员信息的连带责任»]
      { required := [.«第三方应用»] }] (sources := [12555])

-- 处理者 · 具体分工依委托文件
def paragraph_12930 : Clause :=
  clause 12930 "9.5" "8cc84635329a166f" [
    express .organization .effect .user [.«企业作为个人信息处理者»]
      { required := [.«实现飞书服务目的»] }]
    (needs := ["飞书企业用户数据委托处理协议"])

-- 企业数据 · 后续区分数据、支持数据、客服数据与意见
def paragraph_13039 : Clause :=
  clause 13039 "9.6" "323b607c44e95d6e" [] (reason := "后续区分数据、支持数据、客服数据与意见")

-- 定义 · 明列个人信息，数据形式不限
def paragraph_13050 : Clause :=
  clause 13050 "9.6.1" "e8ceb13f17beffd5" [
    express .provider .effect .user [.«构成企业用户数据»] { required := [.«客户或授权用户», .«使用中上传存储处理或另行提供数据»] }]

-- 基础版调整 · 修改前须通知，停止使用后也非立即删除
def paragraph_13144 : Clause :=
  clause 13144 "9.6.2" "b89ffc11c2da4f60" [
    express .provider .effect .organization [.«企业或原权利主体保有权利»] { required := [.«企业用户数据»] },
    express .provider .duty .organization [.«依约定范围方式目的处理»] { required := [.«企业用户数据»] },
    express .provider .power .organization [.«调整存储期限空间等权益»] { required := [.«基础版企业», .«运营情况需要»] },
    express .provider .duty .organization [.«调整前适当通知»] { required := [.«基础版企业», .«拟调整权益»] },
    express .provider .power .organization [.«依法或已发布规则处理»]
      { required := [.«基础版企业», .«拟调整权益»],
        alternatives := [.«合理努力后联系不上», .«无正当理由拒绝配合»] },
    express .organization .permission .provider [.«停止使用»] { required := [.«不同意权益调整»] },
    express .provider .duty .organization [.«依据约定运营法律限期删除企业数据»]
      { required := [.«因异议停用»] }]
    (needs := ["企业另约", "飞书服务平台已发布规则"])

-- 控制保证 · 被授权方还含提供商、许可方及分包商
def paragraph_13542 : Clause :=
  clause 13542 "9.6.3" "c849eb18ad183c0c" [
    express .organization .duty .provider [.«保证为控制方或其代理»],
    express .organization .effect .provider [.«代表授权用户向飞书及所列受托方授权»]]

-- 依令处理 · 访问与处理都需指令
def paragraph_13622 : Clause :=
  clause 13622 "9.6.3.(i)" "b9ff0cd5530c4d7e" [
    express .provider .permission .organization [.«访问处理企业数据»] { required := [.«企业处理指令»] },
    express .external .permission .organization [.«访问处理企业数据»]
      { required := [.«列明受托方», .«企业处理指令»] }] (sources := [13542])

-- 依法披露 · 接收方为执法或政府机构
def paragraph_13646 : Clause :=
  clause 13646 "9.6.3.(ii)" "5c52712b8ed7f50a" [
    express .provider .permission .authority [.«披露企业数据或开放访问»] { required := [.«依法向机关提供»] },
    express .external .permission .authority [.«披露企业数据或开放访问»]
      { required := [.«列明受托方», .«依法向机关提供»] }] (sources := [13542])

-- 服务目的 · 以下事由为非穷尽列举，具体处理方式逐项判断
def paragraph_13706 : Clause :=
  clause 13706 "9.6.3.(iii)" "c1b31f0327e52f0e" [] (reason := "以下事由为非穷尽列举，具体处理方式逐项判断")

-- 安全保障 · 排障以提供服务为目的
def paragraph_13739 : Clause :=
  clause 13739 "9.6.3.(a)" "0d1c4161c3ffaac5" [
    express .provider .permission .organization [.«访问处理企业数据»]
      { required := [.«提供飞书服务», .«排除安全故障或威胁»] },
    express .external .permission .organization [.«访问处理企业数据»]
      { required := [.«列明受托方», .«提供飞书服务», .«排除安全故障或威胁»] }] (sources := [13542, 13706])

-- 运维保障 · 限运营问题
def paragraph_13760 : Clause :=
  clause 13760 "9.6.3.(b)" "04b328a071e896f8" [
    express .provider .permission .organization [.«访问处理企业数据»]
      { required := [.«提供飞书服务», .«预防查找修复运营问题»] },
    express .external .permission .organization [.«访问处理企业数据»]
      { required := [.«列明受托方», .«提供飞书服务», .«预防查找修复运营问题»] }] (sources := [13542, 13706])

-- 威胁防御 · 限安全功能改进
def paragraph_13783 : Clause :=
  clause 13783 "9.6.3.(c)" "d7a07567f9d303eb" [
    express .provider .permission .organization [.«访问处理企业数据»]
      { required := [.«提供飞书服务», .«改进威胁查防功能»] },
    express .external .permission .organization [.«访问处理企业数据»]
      { required := [.«列明受托方», .«提供飞书服务», .«改进威胁查防功能»] }] (sources := [13542, 13706])

-- 违规识别 · 包括安全事件检测防范
def paragraph_13813 : Clause :=
  clause 13813 "9.6.3.(d)" "1d9ba875064b7ea6" [
    express .provider .permission .organization [.«访问处理企业数据»]
      { required := [.«提供飞书服务»],
        alternatives := [.«识别违规», .«检测防范安全事件»] },
    express .external .permission .organization [.«访问处理企业数据»]
      { required := [.«列明受托方», .«提供飞书服务»],
        alternatives := [.«识别违规», .«检测防范安全事件»] }] (sources := [13542, 13706])

-- AI改进 · 仅基础版企业，须核对数据形成时点与用途，个人信息仍受隐私政策约束
def paragraph_13846 : Clause :=
  clause 13846 "9.6.3.(e)" "a962cd4eeff09892" [
    express .provider .permission .organization [.«使用企业数据分析提升飞书AI»]
      { required := [.«基础版企业», .«授权用户使用飞书AI», .«该次上传产生的企业数据», .«分析提升飞书AI目的»] },
    express .external .permission .organization [.«使用企业数据分析提升飞书AI»]
      { required := [.«列明受托方», .«基础版企业», .«授权用户使用飞书AI», .«该次上传产生的企业数据», .«分析提升飞书AI目的»] },
    express .provider .effect .organization [.«本目的不使用非基础版企业数据»]
      { required := [.«企业用户数据», .«分析提升飞书AI目的»],
        excluded := [.«基础版企业»] },
    express .provider .effect .user [.«适用隐私政策»]
      { required := [.«涉及授权用户个人信息»] }] (sources := [13542, 13706])
    (needs := ["飞书隐私政策@FP"])

-- 权源保证 · 企业应先取得充分授权
def paragraph_13960 : Clause :=
  clause 13960 "9.6.4" "e84ada7a4124752c" [
    express .organization .liability .provider [.«承担企业数据内容及依约处理责任»],
    express .organization .duty .provider [.«取得含成员许可的必要充分授权», .«确保访问处理不侵权且不使飞书承担相应义务责任»]]

-- 对外披露 · 三项例外仅排除本项不披露承诺，强制披露另查通知
def paragraph_14129 : Clause :=
  clause 14129 "9.6.5" "201be5a7f8aa3af7" [
    express .provider .ban .organization [.«向第三方披露企业数据»]
      { excluded := [.«企业披露指示», .«协议授权披露», .«法律法规依据»] },
    express .provider .duty .organization [.«商业可行方式事先通知»]
      { required := [.«被强制向第三方披露»],
        excluded := [.«法律禁止通知»] },
    express .provider .permission .external [.«转介企业并提供基本联系方式»] { required := [.«第三方就企业使用提出投诉»] }]

-- 有限外包 · 受聘公司仅为受聘服务获取处理
def paragraph_14325 : Clause :=
  clause 14325 "9.6.6" "732fb33170d27676" [
    express .provider .effect .organization [.«聘请其他公司代供有限服务»],
    express .external .permission .organization [.«取得并处理企业数据»] { required := [.«受聘公司», .«履行受聘服务»] }]

-- 支持数据 · 运营数据与企业资料另查
def paragraph_14397 : Clause :=
  clause 14397 "9.6.7" "27aa2b70fb62e095" [
    express .provider .possibility .organization [.«收集运营数据»] { required := [.«向企业提供服务»] },
    express .provider .permission .organization [.«优化改善飞书服务»] { required := [.«所收运营数据»] }]

-- 客服数据 · 涵盖求助时提供的内容、个人信息和沟通记录
def paragraph_14459 : Clause :=
  clause 14459 "9.6.8" "8d11a9da66e4e360" [
    express .provider .effect .user [.«存储保留客服数据»] { required := [.«企业或授权用户求助提供数据»] },
    express .provider .duty .user [.«匿名化后用于合理改善服务»] { required := [.«企业或授权用户求助提供数据»] }]

-- 企业反馈 · 限企业提供的建议意见
def paragraph_14565 : Clause :=
  clause 14565 "9.6.9" "84fe6c3978f3ce25" [
    express .provider .permission .organization [.«不受限使用或披露意见»] { required := [.«企业用户提供反馈»] }]

-- 飞书内容 · 保留他方依法享权及另行说明的例外
def paragraph_14653 : Clause :=
  clause 14653 "10.1" "0139c6ca142ad5bc" [
    express .provider .effect .user [.«飞书或关联方享有知识产权»]
      { required := [.«飞书内容»],
        excluded := [.«另有说明», .«他人依法享权»] },
    express .user .ban .provider [.«使用飞书内容»]
      { required := [.«飞书内容»],
        excluded := [.«飞书或权利人书面同意»] } (ways := [.direct, .allow])]

-- 权利尊重 · 包括未经同意上传分享他人材料
def paragraph_14933 : Clause :=
  clause 14933 "10.2" "64aa9d65bb67aaf8" [
    express .parties .duty .provider [.«尊重知识产权»],
    express .user .ban .provider [.«侵犯任何主体知识产权»] { required := [.«使用»] }]

-- 幻灯片图库 · 图库许可有独立文件
def paragraph_15026 : Clause :=
  clause 15026 "10.3" "3ea59135b5bfc9c6" [
    express .user .ban .provider [.«在飞书以外平台或作其他用途使用图库图片»],
    express .user .effect .provider [.«同意图片许可»]
      { required := [.«使用幻灯片图库»] }]
    (needs := ["图片许可使用协议"])

-- 违约与恢复 · 违规不必然封号，恢复和返还仍有裁量
def paragraph_15099 : Clause :=
  clause 15099 "11.1" "fa9dce9f9cb0496f" [
    express .provider .power .user [.«不预告合理警示限用暂停终止», .«屏蔽删除所提供内容», .«冻结或永久关闭账号»]
      { required := [.«违反协议法规条款或规则»] },
    express .user .liability .provider [.«承担违规处置损失»] { required := [.«违规处置»] },
    express .provider .power .user [.«公告结果», .«决定是否恢复账号»] { required := [.«违规处置»] },
    express .provider .power .user [.«不恢复或返还已删除内容»] { required := [.«违规处置已删内容»] },
    express .provider .duty .user [.«保存有关记录»] { required := [.«涉嫌违法犯罪或违反法规»] },
    express .provider .power .user [.«依法报告配合调查或报案»] { required := [.«涉嫌违法犯罪或违反法规»] }]

-- 第三方追索 · 须区分引发投诉和实际损失
def paragraph_15381 : Clause :=
  clause 15381 "11.2" "0580be8819b348f0" [
    express .user .duty .provider [.«自行处理并承担法律责任»] { required := [.«违反协议法规条款或规则», .«引发第三方投诉诉讼索赔»] },
    express .user .duty .provider [.«足额赔偿含律师费等损失»] { required := [.«违法或违约致飞书关联方合作方损失或处罚»] }]

-- 现状服务 · 尽力维持不代表承诺无中断
def paragraph_15521 : Clause :=
  clause 15521 "12.1" "98fda53e905236d9" [
    express .provider .effect .user [.«按现有技术条件提供»],
    express .provider .effort .user [.«最大努力维持连贯安全»]]

-- 需求 · 平台声明免于承担保证完全满足需要
def paragraph_15621 : Clause :=
  clause 15621 "12.1(1)" "f887a5adaddef8d9" [
    express .provider .disclaimer .user [.«保证完全满足需要»]] (sources := [15521])

-- 可靠性 · 平台声明免于承担保证连续即时安全无误
def paragraph_15641 : Clause :=
  clause 15641 "12.1(2)" "6538d521e63ccb0d" [
    express .provider .disclaimer .user [.«保证连续即时安全无误»]] (sources := [15521])

-- 错误修复 · 平台声明免于承担保证纠正所有错误
def paragraph_15664 : Clause :=
  clause 15664 "12.1(3)" "39cb7398bed5c175" [
    express .provider .disclaimer .user [.«保证纠正所有错误»]] (sources := [15521])

-- 兼容性 · 平台声明免于承担保证兼容用户内容或第三方软硬件服务数据
def paragraph_15684 : Clause :=
  clause 15684 "12.1(4)" "608b2804f724bc5d" [
    express .provider .disclaimer .user [.«保证兼容用户内容或第三方软硬件服务数据»]] (sources := [15521])

-- 运营变更 · 明文保证另计
def paragraph_15725 : Clause :=
  clause 15725 "12.2" "0efe00947e14c2b4" [
    express .provider .disclaimer .user [.«明文以外保证担保承诺»]
      { required := [.«法律允许»],
        excluded := [.«协议明文保证»] },
    express .provider .possibility .user [.«不通知变更中止撤回限制功能»] { required := [.«商业或运营需要»] }]

-- 风险与已付服务 · 努力修复与已交付部分的付款并存
def paragraph_15817 : Clause :=
  clause 15817 "12.3" "33893eab888980b2" [
    express .provider .effort .user [.«最大努力维持安全稳定»],
    express .provider .possibility .user [.«中断丢失或使用异常»] { required := [.«所列技术外部等风险»] },
    express .provider .effort .user [.«尽早修复»] { required := [.«所列风险致异常», .«条件允许»] },
    express .provider .disclaimer .user [.«所列风险所致损失»] { required := [.«所列风险致损»] },
    express .user .duty .provider [.«支付已提供部分费用»]
      { required := [.«已提供有偿服务»],
        alternatives := [.«发生列明风险», .«因风险取消终止»] },
    express .user .duty .provider [.«自行配置设备网络程序与防毒措施»]]

-- 企业职责 · 本节分配飞书和企业对授权用户的职责
def paragraph_16157 : Clause :=
  clause 16157 "12.4" "bb2baac3b77768e8" [] (reason := "本节分配飞书和企业对授权用户的职责")

-- 政策告知 · 可能影响即纳入
def paragraph_16194 : Clause :=
  clause 16194 "12.4(1)" "613fb5a578460f33" [
    express .organization .duty .user [.«告知可能影响使用的企业政策»]
      { required := [.«授权用户»] }] (sources := [16157])

-- 权益授权 · 必要性为条件
def paragraph_16222 : Clause :=
  clause 16222 "12.4(2)" "01780fd6ca374d02" [
    express .organization .duty .user [.«获取权益和使用相关授权»]
      { required := [.«授权用户», .«需要授权»] }] (sources := [16157])

-- 内容转移 · 组织管理所需的特定内容
def paragraph_16255 : Clause :=
  clause 16255 "12.4(3)" "69ceba1fe4c49836" [
    express .organization .liability .user [.«负责转移处理特定用户内容»]
      { required := [.«授权用户», .«组织管理需要»] }] (sources := [16157])

-- 争议解决 · 包含企业履约争议
def paragraph_16287 : Clause :=
  clause 16287 "12.4(4)" "bb91a518afeff7b8" [
    express .organization .duty .user [.«回复解决成员信息或企业履约争议»]
      { required := [.«授权用户», .«成员信息或企业履约争议»] }] (sources := [16157])

-- 责任范围 · 无论是否预见，均保留法律允许的限定
def paragraph_16353 : Clause :=
  clause 16353 "13.1" "ffc096784a55c9b6" [
    express .provider .effect .user [.«下列免责不以预见为条件»] { required := [.«法律允许»] }]

-- 损失与上限 · 损失月和违约月可能不同，不能推定上限即赔款
def paragraph_16412 : Clause :=
  clause 16412 "13.1.1" "a6022453f62a2a83" [
    express .provider .disclaimer .user [.«间接偶然衍生惩罚特殊等损失»] { required := [.«法律允许», .«所列损失类型»] },
    express .provider .effect .user [.«上限为损失或违约当月已付服务费»]
      { required := [.«法律允许», .«发生损失赔偿责任»],
        excluded := [.«法律明确另定»] }] (sources := [16353])

-- 其他免责 · 引出四项致损原因
def paragraph_16596 : Clause :=
  clause 16596 "13.1.2" "86b54291f1bfb966" [] (reason := "引出四项致损原因")

-- 第三方 · 法律允许且使用第三方致损时，平台声明免于承担第三方产品服务致损
def paragraph_16623 : Clause :=
  clause 16623 "13.1.2(1)" "38e058df5a5fc027" [
    express .provider .disclaimer .user [.«第三方产品服务致损»]
      { required := [.«法律允许», .«使用第三方致损»] }] (sources := [16353, 16596])

-- 服务调整 · 法律允许且修改暂停致损时，平台声明免于承担修改暂停服务或功能所致损失
def paragraph_16646 : Clause :=
  clause 16646 "13.1.2(2)" "b63aca6d74e2e454" [
    express .provider .disclaimer .user [.«修改暂停服务或功能所致损失»]
      { required := [.«法律允许», .«修改暂停致损»] }] (sources := [16353, 16596])

-- 账号过失 · 法律允许，信息不准致损或未保护密码致损时，平台声明免于承担账号信息与密码安全致损
def paragraph_16678 : Clause :=
  clause 16678 "13.1.2(3)" "8c01ae17150a9cf8" [
    express .provider .disclaimer .user [.«账号信息与密码安全致损»]
      { required := [.«法律允许»],
        alternatives := [.«信息不准致损», .«未保护密码致损»] }] (sources := [16353, 16596])

-- 其他违约 · 法律允许且其他用户违约行为致损时，平台声明免于承担其他违约所致损失
def paragraph_16719 : Clause :=
  clause 16719 "13.1.2(4)" "0e8b2422010f0dc2" [
    express .provider .disclaimer .user [.«其他违约所致损失»]
      { required := [.«法律允许», .«其他用户违约行为致损»] }] (sources := [16353, 16596])

-- 第三方纠纷 · 仅限使用服务引起的争议
def paragraph_16744 : Clause :=
  clause 16744 "13.2" "354d1bc1ac23fc16" [
    express .user .duty .provider [.«排除飞书就争议的一切责任损失»] { required := [.«与第三方因使用产生争议», .«法律允许»] }]

-- 通信成本 · 漫游可能增加费率
def paragraph_16873 : Clause :=
  clause 16873 "14.1" "b33c50e3a91920ba" [
    express .user .possibility .provider [.«产生通信流量费»] { required := [.«移动应用使用»] },
    express .user .possibility .provider [.«增加通信费»] { required := [.«国际漫游»] },
    express .user .liability .provider [.«承担通信流量费用»] { required := [.«实际产生通信等费用»] },
    express .user .duty .provider [.«使用前咨询运营方»] { required := [.«不确定费用»] }]

-- 试用收费 · 区分保留收费权和已经收费
def paragraph_16970 : Clause :=
  clause 16970 "14.2" "f9ce1b20309f64b0" [
    express .provider .effect .user [.«不放弃后续收费权»] { alternatives := [.«试用服务», .«暂不收费»] },
    express .provider .power .user [.«适当方式通知收费及变更»] { required := [.«依据运营情况»] },
    express .user .permission .provider [.«停止使用»] { required := [.«不接受变更或付费»] }]

-- 修约 · 以修订生效后的继续使用为接受条件
def paragraph_17100 : Clause :=
  clause 17100 "15.1" "ffb0c0aa98c4ebb4" [
    express .provider .effect .user [.«现有及将来发布政策规则通知与正文同效»],
    express .provider .effect .user [.«适时修订并纳入协议»] { required := [.«改善服务或规范技术功能变化»] },
    express .provider .duty .user [.«适当提醒更新内容»] { required := [.«协议更新»] },
    express .user .permission .provider [.«在首页或设置查阅新版»],
    express .user .permission .provider [.«立即停用»] { required := [.«对修订有异议»] },
    express .user .effect .provider [.«视为接受修订»]
      { required := [.«修订已生效», .«生效后继续使用»] }]
    (needs := ["飞书隐私政策@FP", "飞书其他规则及通知"])

-- 法律适用 · 无效部分依法接近原意解释
def paragraph_17392 : Clause :=
  clause 17392 "15.2" "95b444d3a78d6aa7" [
    express .provider .effect .user [.«适用中国大陆法律»],
    express .parties .effect .provider [.«其余条款不受影响»] { required := [.«条款被裁判无效»] },
    express .parties .effect .provider [.«依法接近原意重新解释适用»] { required := [.«条款被裁判无效», .«不违反法律»] }]

-- 争议解决 · 签订地为海淀区
def paragraph_17524 : Clause :=
  clause 17524 "15.3" "f705d3d575b06238" [
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«协议争议»] },
    express .user .effect .provider [.«同意提交海淀区有管辖权法院»] { required := [.«协商不成»] }]

-- 移转 · 双方转移条件不对称
def paragraph_17607 : Clause :=
  clause 17607 "15.4" "c10f2e8215e89dbb" [
    express .user .ban .provider [.«转让协议权利或义务»] { excluded := [.«事先书面同意»] },
    express .provider .power .user [.«向关联公司或其他法律主体整体转移权义»] { required := [.«业务调整»] },
    express .provider .noDuty .user [.«征得用户同意»] { required := [.«业务调整整体移转»] },
    express .provider .effort .user [.«合理方式通知»] { required := [.«业务调整整体移转»] }]

-- 出口管制 · 改变须适用于本协议
def paragraph_17749 : Clause :=
  clause 17749 "15.5" "58c185aec5a3014f" [
    express .user .duty .provider [.«遵守适用出口管制规定»],
    express .provider .power .user [.«补充贸易合规义务»] { required := [.«出口规定变化且适用»] }]

-- 未执行 · 暂不主张不导致放弃
def paragraph_17849 : Clause :=
  clause 17849 "15.6" "398d4982e239b522" [
    express .provider .effect .user [.«不视为豁免或放弃»] { required := [.«暂未主张或执行»] }]

-- 语言优先 · 仅在文本冲突时优先
def paragraph_17897 : Clause :=
  clause 17897 "15.7" "d5607f23cd2a5b2a" [
    express .provider .priority .user [.«简体中文优先»]
      { required := [.«不同语言版本冲突»] }
      (takesPriority := ["其他语言版本"])]
    (needs := ["其他语言版本"])

-- 标题 · 不以标题限制规范
def paragraph_17951 : Clause :=
  clause 17951 "15.8" "fe21c4aa24b601ef" [
    express .provider .effect .user [.«标题不影响解释»]]

def agreement : Agreement where
  version := "feishu-services-cn-4aa7e86feb75c4ac"
  operator := "北京飞书科技有限公司及其关联方"
  clauses := [
    paragraph_39, paragraph_155, paragraph_556, paragraph_687,
    paragraph_759, paragraph_797, paragraph_844, paragraph_985,
    paragraph_1057, paragraph_1133, paragraph_1414, paragraph_1651,
    paragraph_1804, paragraph_1934, paragraph_1946, paragraph_2129,
    paragraph_2343, paragraph_2383, paragraph_2468, paragraph_2572,
    paragraph_2675, paragraph_2685, paragraph_2844, paragraph_2998,
    paragraph_3174, paragraph_3190, paragraph_3324, paragraph_3406,
    paragraph_3419, paragraph_3477, paragraph_3521, paragraph_3549,
    paragraph_3621, paragraph_3638, paragraph_3664, paragraph_3693,
    paragraph_3804, paragraph_3983, paragraph_4133, paragraph_4213,
    paragraph_4343, paragraph_4352, paragraph_4411, paragraph_4438,
    paragraph_4478, paragraph_4611, paragraph_4654, paragraph_4687,
    paragraph_4701, paragraph_4723, paragraph_4762, paragraph_4769,
    paragraph_5007, paragraph_5192, paragraph_5377, paragraph_5598,
    paragraph_5883, paragraph_6091, paragraph_6147, paragraph_6230,
    paragraph_6427, paragraph_6639, paragraph_6795, paragraph_7017,
    paragraph_7199, paragraph_7284, paragraph_7515, paragraph_7577,
    paragraph_7729, paragraph_7738, paragraph_8000, paragraph_8010,
    paragraph_8172, paragraph_8211, paragraph_8248, paragraph_8301,
    paragraph_8344, paragraph_8372, paragraph_8412, paragraph_8457,
    paragraph_8513, paragraph_8536, paragraph_8624, paragraph_8654,
    paragraph_8708, paragraph_8746, paragraph_8829, paragraph_8859,
    paragraph_8888, paragraph_8976, paragraph_9023, paragraph_9115,
    paragraph_9219, paragraph_9262, paragraph_9273, paragraph_9394,
    paragraph_9411, paragraph_9430, paragraph_9465, paragraph_9480,
    paragraph_9497, paragraph_9521, paragraph_9538, paragraph_9562,
    paragraph_9599, paragraph_9634, paragraph_9666, paragraph_9690,
    paragraph_9716, paragraph_9774, paragraph_9796, paragraph_9830,
    paragraph_9917, paragraph_9946, paragraph_10007, paragraph_10153,
    paragraph_10230, paragraph_10557, paragraph_10670, paragraph_10925,
    paragraph_11104, paragraph_11293, paragraph_11442, paragraph_11680,
    paragraph_11823, paragraph_11904, paragraph_12124, paragraph_12235,
    paragraph_12338, paragraph_12447, paragraph_12555, paragraph_12605,
    paragraph_12730, paragraph_12827, paragraph_12930, paragraph_13039,
    paragraph_13050, paragraph_13144, paragraph_13542, paragraph_13622,
    paragraph_13646, paragraph_13706, paragraph_13739, paragraph_13760,
    paragraph_13783, paragraph_13813, paragraph_13846, paragraph_13960,
    paragraph_14129, paragraph_14325, paragraph_14397, paragraph_14459,
    paragraph_14565, paragraph_14653, paragraph_14933, paragraph_15026,
    paragraph_15099, paragraph_15381, paragraph_15521, paragraph_15621,
    paragraph_15641, paragraph_15664, paragraph_15684, paragraph_15725,
    paragraph_15817, paragraph_16157, paragraph_16194, paragraph_16222,
    paragraph_16255, paragraph_16287, paragraph_16353, paragraph_16412,
    paragraph_16596, paragraph_16623, paragraph_16646, paragraph_16678,
    paragraph_16719, paragraph_16744, paragraph_16873, paragraph_16970,
    paragraph_17100, paragraph_17392, paragraph_17524, paragraph_17607,
    paragraph_17749, paragraph_17849, paragraph_17897, paragraph_17951]

end Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f
