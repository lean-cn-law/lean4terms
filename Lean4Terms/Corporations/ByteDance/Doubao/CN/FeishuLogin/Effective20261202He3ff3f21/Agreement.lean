import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21

open Lean4Terms.Agreements

-- 页首 · 页面简题，正文题名另列
def paragraph_0 : Clause :=
  clause 0 "@0" "b8299b576b83efe0" [] (reason := "页面简题，正文题名另列")

-- 须知 · 正文名称区别于网页简题
def paragraph_9 : Clause :=
  clause 9 "@9" "7c149f6fd8ac0f5c" [] (reason := "正文名称区别于网页简题")

-- 服务范围 · 账号类型决定提供方，支持清单中包含飞书
def paragraph_54 : Clause :=
  clause 54 "@54" "7b833775522d3895" [
    express .provider .effect .user [.«春田知韵或关联方提供个人账号»] { required := [.«个人账号»] },
    express .provider .effect .user [.«飞书或关联方提供企业账号»] { required := [.«企业账号»] },
    express .provider .effect .user [.«支持豆包飞书及所列产品作为通行范围»]]

-- 角色 · 引出个人、授权和企业用户
def paragraph_344 : Clause :=
  clause 344 "@344" "ea7c06d508018dc5" [] (reason := "引出个人、授权和企业用户")

-- 个人身份 · 个人账号用户一律按个人身份
def paragraph_376 : Clause :=
  clause 376 "@376" "53dfc886cf475c05" [
    express .user .effect .provider [.«属个人用户»]
      { required := [.«个人身份注册使用的自然人»],
        excluded := [.«以企业授权名义»] },
    express .user .effect .provider [.«属个人用户»] { required := [.«个人账号»] }] (sources := [344])

-- 授权身份 · 创建人与管理员都在授权用户内
def paragraph_440 : Clause :=
  clause 440 "@440" "2b41243e713aa098" [
    express .user .effect .provider [.«属授权用户»] { required := [.«自然人», .«获组织授权或邀请加入», .«使用»] },
    express .user .effect .provider [.«属授权用户»] { required := [.«企业账号»] },
    express .user .effect .provider [.«属管理员»] { required := [.«企业指定授权配置后台»] },
    express .user .effect .provider [.«属创建人»] { required := [.«最初代表组织创建企业租户»] }] (sources := [344])

-- 组织身份 · 由组织授权创建并搭建管理架构
def paragraph_590 : Clause :=
  clause 590 "@590" "7b5202584b49c979" [
    express .organization .effect .provider [.«属企业用户»] { required := [.«组织授权创建企业账号并搭建管理架构»] },
    express .organization .permission .user [.«邀请自然人加入»]
      { required := [.«企业用户»] }] (sources := [344])

-- 双重身份 · 共享联系方式仅表示可关联，各产品规则仍适用
def paragraph_679 : Clause :=
  clause 679 "@679" "f73706eaaef98a77" [
    express .provider .possibility .user [.«同时关联个人和企业账号»] { alternatives := [.«同手机号», .«同邮箱»] },
    express .provider .effect .user [.«个人与企业分别适用相应规则»] { required := [.«双身份»] },
    express .organization .power .user [.«管理控制账号信息及账号数据»] { required := [.«企业账号»] },
    express .user .duty .organization [.«遵守账号须知与组织规定»] { required := [.«企业账号»] },
    express .user .effect .provider [.«产品功能和业务数据适用各产品规则»]
      { required := [.«使用体系内产品»] }]
    (needs := ["组织管理规定", "体系内产品用户协议及隐私政策"])

-- 阅读提示 · 重要条款加粗
def paragraph_847 : Clause :=
  clause 847 "@847" "ffd89ce3ad8c9d07" [
    express .provider .effect .user [.«重要权益条款加粗提示»],
    express .user .advice .provider [.«关注加粗条款»]]

-- 接受 · 使用构成接受，异议可停用
def paragraph_924 : Clause :=
  clause 924 "@924" "4bcc02fc25238bf2" [
    express .user .duty .provider [.«事先阅读并理解须知及相关协议»],
    express .user .permission .provider [.«停止使用»] { alternatives := [.«不同意», .«不同意修改»] },
    express .user .effect .provider [.«视为接受须知和相关协议»] { required := [.«使用»] }] (needs := ["相关协议"])

-- 账号入口 · 以下区分手机号、企业邀请、已有账号
def paragraph_1145 : Clause :=
  clause 1145 "1.1" "758ef502ad5292ed" [] (reason := "以下区分手机号、企业邀请、已有账号")

-- 手机注册 · 密码能否使用依具体产品
def paragraph_1158 : Clause :=
  clause 1158 "1.1.a" "9e0d172cb623ffd8" [
    express .user .permission .provider [.«手机号注册»],
    express .provider .effect .user [.«手机号为网络实名必要信息»],
    express .user .advice .provider [.«提供有效手机号»],
    express .provider .effect .user [.«短信验证码确认身份»] { required := [.«手机号注册»] },
    express .user .permission .provider [.«设置头像昵称等资料»] { required := [.«注册成功»] },
    express .user .permission .provider [.«设置密码用于特定产品登录»] { required := [.«手机号注册», .«产品支持密码登录»] }]

-- 组织激活 · 受邀和主动申请为不同路径
def paragraph_1340 : Clause :=
  clause 1340 "1.1.b" "c61a2a81beb48718" [
    express .user .permission .provider [.«创建企业并开通服务»] { required := [.«企业授权»] },
    express .organization .permission .user [.«发送或委托发送邀请»] { required := [.«企业已开通服务»] },
    express .user .permission .provider [.«凭邀请加入组织»] { required := [.«受邀»] },
    express .organization .possibility .provider [.«预先提供手机号»] { required := [.«已发送邀请»] },
    express .provider .effect .user [.«组织身份激活»] { required := [.«受邀», .«确认接受邀请», .«已登录该组织身份»] },
    express .provider .effect .user [.«组织身份创建»] { required := [.«主动申请», .«申请获准»] },
    express .provider .effect .user [.«组织身份激活»] { required := [.«主动申请», .«申请获准», .«已登录该组织身份»] }]

-- 组织认证 · 地区可自选，进一步认证须补证
def paragraph_1585 : Clause :=
  clause 1585 "1.1@1585" "7dbd1c541343d7eb" [
    express .user .duty .provider [.«提供企业名称行业规模», .«确认已获企业充分授权»] { required := [.«代表企业注册»] },
    express .provider .effect .user [.«按IP辅助定位组织地区»] { required := [.«代表企业注册»] },
    express .user .permission .provider [.«手选地区»] { required := [.«代表企业注册»] },
    express .user .duty .provider [.«提供主体证照管理者信息及授权等»] { required := [.«申请更多企业权益»] }]

-- 火山开通 · 仅为创建认证租户
def paragraph_1785 : Clause :=
  clause 1785 "1.1@1785" "03881ebe17ae8fae" [
    express .provider .permission .user [.«获取企业及管理者创建人订单权益状态信息»]
      { required := [.«火山引擎注册下单并创建开通企业服务», .«创建认证租户目的»] }]

-- 一键登录 · 拒绝不影响其他方式与功能
def paragraph_1928 : Clause :=
  clause 1928 "1.1.c" "8fae6f7d0c33fac9" [
    express .provider .effect .user [.«与运营商处理手机号码»] { required := [.«使用一键登录», .«已同意»] },
    express .user .permission .provider [.«采用其他注册登录方式»] { required := [.«拒绝一键登录处理»] },
    express .provider .effect .user [.«不影响其他功能»] { required := [.«拒绝一键登录处理»] }]

-- 苹果登录 · 绑手机为建议
def paragraph_2069 : Clause :=
  clause 2069 "1.1.d" "46d4af895c3728cf" [
    express .user .permission .provider [.«经苹果账号登录注册»] { required := [.«个人账号»] },
    express .user .advice .provider [.«进一步绑定手机号»] { required := [.«经苹果账号注册登录»] }]

-- 抖音授权 · 绑定可从任一端解除
def paragraph_2143 : Clause :=
  clause 2143 "1.1.e" "8c0d52e9b68b3baa" [
    express .user .permission .provider [.«使用抖音登录并绑定»] { required := [.«个人账号»] },
    express .provider .permission .user [.«获取抖音公开资料并绑定»]
      { required := [.«个人账号», .«抖音授权登录», .«已同意»] },
    express .user .power .provider [.«从个人账号或抖音设置解绑»] { required := [.«已绑定抖音»] }]

-- 验证流向 · 个人账号在飞书登录和企业账号在其他端登录方向相反
def paragraph_2254 : Clause :=
  clause 2254 "1.1.f" "585d00b6b8ede92e" [
    express .user .effect .provider [.«视为授权展示和管理登录资料»] { required := [.«在体系产品确认手机号登录»] },
    express .provider .effect .user [.«向豆包传输资料验证»] { required := [.«在体系产品确认手机号登录», .«在飞书登录个人账号»] },
    express .provider .effect .user [.«向飞书传输资料验证»] { required := [.«在体系产品确认手机号登录», .«在豆包等登录企业账号»] }]

-- 企业认证 · 只涉及登录验证
def paragraph_2493 : Clause :=
  clause 2493 "1.1.g" "81434e75a045159f" [
    express .user .permission .provider [.«通过企业邮箱单点登录或扫码登录»] { required := [.«企业账号»] },
    express .provider .effect .user [.«收集处理企业邮箱及单点登录等认证信息»] { required := [.«企业账号», .«完成登录需要»] }]

-- 安全 · 以下列举号码风险、身份验证及组织要求
def paragraph_2597 : Clause :=
  clause 2597 "1.2" "8bacc67959417c66" [] (reason := "以下列举号码风险、身份验证及组织要求")

-- 二次放号 · 风险识别不等同于确认换号
def paragraph_2606 : Clause :=
  clause 2606 "1.2.a" "29fa55947d71a8ea" [
    express .provider .effect .user [.«向运营商提供号码及验证时间查验»] { required := [.«识别二次放号风险»] }]

-- 验证方式 · 受验证条件及产品接入限制
def paragraph_2695 : Clause :=
  clause 2695 "1.2.b" "61d01eb36c30044c" [
    express .provider .effect .user [.«提供可选方式核验账号»]
      { required := [.«可满足验证条件», .«具体产品已接入»],
        alternatives := [.«识别异常登录风险», .«依法需认证»] }]
    (needs := ["豆包飞书账号人脸信息处理规则"])

-- 企业控制 · 管理验证方式不免除组织要求
def paragraph_2954 : Clause :=
  clause 2954 "1.2.c" "064620a3281c10a0" [
    express .user .duty .organization [.«按企业要求完成验证»] { required := [.«企业账号», .«已配置账号保护»] },
    express .user .permission .provider [.«查看管理可用验证方式»] { required := [.«企业账号»] },
    express .user .ban .otherUser [.«分享邀请信息»] { excluded := [.«接收人为邀请企业工作人员»] }]

-- 设备管理 · 以下规定登录观察和退出
def paragraph_3112 : Clause :=
  clause 3112 "1.3" "3ff7ff5f4fecfbef" [] (reason := "以下规定登录观察和退出")

-- 退出延迟 · 仅部分操作有十分钟延迟，企业成员另受策略约束
def paragraph_3123 : Clause :=
  clause 3123 "1.3@3123" "c5e483463d82f7e7" [
    express .provider .effect .user [.«收集体系内产品登录情况»],
    express .user .permission .provider [.«查看设备产品及最近活跃时间», .«自行退出登录»],
    express .provider .effect .user [.«退出十分钟后生效»] { required := [.«属延迟退出操作», .«已发起退出»] },
    express .user .effect .provider [.«设备管理另受企业策略约束»]
      { required := [.«企业账号»] }]
    (needs := ["企业设备管理策略"])

-- 跨端使用 · 区分基本信息、业务信息及网页登录状态
def paragraph_3338 : Clause :=
  clause 3338 "1.4" "762fea691551bb28" [] (reason := "区分基本信息、业务信息及网页登录状态")

-- 个人账号同步 · 真实身份信息条件更严
def paragraph_3350 : Clause :=
  clause 3350 "1.4.a" "2c585e200a98a146" [
    express .provider .possibility .user [.«在体系内共享使用基本信息»] { required := [.«个人账号»] },
    express .provider .effect .user [.«共同处理基本信息»] { required := [.«个人账号», .«提供账号服务目的»] },
    express .provider .permission .user [.«同步真实身份信息»]
      { required := [.«个人账号», .«特定必要目的», .«必要时机和范围»],
        alternatives := [.«法规要求», .«已同意»] }]

-- 业务信息 · 例外排除默认保障，不证明发生传输
def paragraph_3488 : Clause :=
  clause 3488 "1.4.b" "738376f6aaac9c66" [
    express .provider .effect .user [.«各产品依本产品政策独立处理使用信息»]
      { required := [.«个人账号»],
        excluded := [.«个人账号服务必需», .«法规另定»] },
    express .provider .effect .user [.«默认不因账号服务跨产品同步使用信息»]
      { required := [.«个人账号»],
        excluded := [.«另行同意», .«特定关联功能必需»] }]
    (needs := ["各产品隐私政策"])

-- 网页登录 · 限同一设备同一浏览器
def paragraph_3670 : Clause :=
  clause 3670 "1.4.c" "345dd6f4ef2f0087" [
    express .provider .effect .user [.«同步网页登录态», .«其他体系网页免重复登录»]
      { required := [.«同一设备», .«同一浏览器», .«已登录任一体系网页端»] }]

-- 企业同步 · 身份权限与产品内业务信息分开
def paragraph_3784 : Clause :=
  clause 3784 "1.4.d" "34dbea20274b0d61" [
    express .provider .effect .user [.«按需同步企业账号身份及管理数据»]
      { required := [.«企业账号», .«登录所列企业产品», .«统一登录身份或权限管理需要»] },
    express .provider .effect .user [.«默认不因账号服务跨产品同步使用信息»] { required := [.«企业账号», .«登录所列企业产品»] }]

-- 生命周期 · 以下针对企业账号
def paragraph_4027 : Clause :=
  clause 4027 "1.5" "be56aefe8494a1ca" [] (reason := "以下针对企业账号")

-- 组织退出 · 权限收回与实际注销不同，缓冲期未定长
def paragraph_4045 : Clause :=
  clause 4045 "1.5.a" "db89c63d9426ba0d" [
    express .provider .duty .user [.«同步企业账号状态», .«及时停用并退出登录», .«收回相关产品访问权限»]
      { required := [.«企业账号»],
        alternatives := [.«离职», .«被企业移除», .«账号被冻结», .«账号被封禁», .«账号已注销»] },
    express .provider .duty .user [.«依法处理注销并设置必要离职缓冲期»] { required := [.«企业账号», .«注销处理»] }]

-- 数据安全 · 以下限企业数据
def paragraph_4156 : Clause :=
  clause 4156 "1.6" "884e8320f6b80667" [] (reason := "以下限企业数据")

-- 控制范围 · 只取企业控制数据内授权用户信息
def paragraph_4173 : Clause :=
  clause 4173 "1.6.a" "29b2a9b02635a3f3" [] (reason := "只取企业控制数据内授权用户信息")

-- 委托依据 · 合同或依法进行人力管理必要
def paragraph_4218 : Clause :=
  clause 4218 "1.6(1)" "263ecf835ab4e53d" [
    express .organization .permission .user [.«作为处理者处理授权用户信息»]
      { alternatives := [.«订立履行合同必要», .«依法依规依劳动合同人事管理必要»] },
    express .organization .permission .provider [.«委托处理成员信息»]
      { required := [.«实现功能服务所需»],
        alternatives := [.«订立履行合同必要», .«依法依规依劳动合同人事管理必要»] }] (sources := [4173])

-- 处理边界 · 管理员同意为共享必要条件
def paragraph_4343 : Clause :=
  clause 4343 "1.6(2)" "234ec88e4390a882" [
    express .provider .ban .organization [.«收集存储处理传输企业控制数据»] { excluded := [.«企业数字化办公目的»] },
    express .provider .ban .organization [.«收集存储处理传输企业控制数据»] { excluded := [.«合理范围»] },
    express .provider .ban .organization [.«收集存储处理传输企业控制数据»] { excluded := [.«基于服务实现方式»] },
    express .provider .ban .organization [.«共享企业控制数据»]
      { excluded := [.«管理员同意»] }] (sources := [4173])

-- 外部应用 · 限企业自建和非体系产品第三方服务
def paragraph_4438 : Clause :=
  clause 4438 "1.6(3)" "3f4815ab514dd501" [
    express .organization .effect .user [.«企业为最终用户信息处理者»]
      { alternatives := [.«企业自建应用», .«非体系内第三方应用»] },
    express .provider .effect .organization [.«提供平台技术服务»]
      { alternatives := [.«企业自建应用», .«非体系内第三方应用»] },
    express .provider .disclaimer .user [.«第三方应用处理成员信息的连带责任»]
      { required := [.«非体系内第三方应用»] }] (sources := [4173])

-- 企业流转 · 依登录或开通场景判断对应产品与账号间流转
def paragraph_4548 : Clause :=
  clause 4548 "1.6(4)" "1dd4030a2eb420b9" [
    express .organization .permission .provider [.«授权流转相应身份及管理等控制数据»]
      { required := [.«满足企业和授权用户使用目的»],
        alternatives := [.«企业登录体系内产品», .«企业开通成员登录体系内产品»] }] (sources := [4173])

-- 信息来源 · 既有授权是企业陈述，不能据此确认实际授权
def paragraph_4805 : Clause :=
  clause 4805 "1.6(5)" "20aa1c8306b4274a" [
    express .organization .effect .provider [.«提供功能服务必要个人信息并按实更新»] { required := [.«授权用户»] },
    express .provider .effect .user [.«依企业指示处理成员资料»] { required := [.«企业提供资料»] },
    express .organization .effect .user [.«保证事前明确授权及充分告知目的范围和方式»] { required := [.«企业提供资料»] },
    express .user .advice .provider [.«停用并向组织确认»] { required := [.«无法确认事前授权告知»] },
    express .user .permission .provider [.«联系服务方»] { required := [.«无法确认事前授权告知»] },
    express .provider .effort .user [.«能力内配合处理»] { required := [.«收到授权核查联系»] }] (sources := [4173])

-- 企业控制 · 三项处理条件并列
def paragraph_5153 : Clause :=
  clause 5153 "1.6(6)" "d4b843073fde4375" [
    express .provider .effect .user [.«企业控制企业账号产生的数据»] { required := [.«授权用户», .«使用企业账号»] },
    express .organization .permission .user [.«收集处理企业登录使用个人信息»]
      { required := [.«企业账号»],
        alternatives := [.«订立履行合同必要», .«依法人事管理必要»] },
    express .provider .ban .organization [.«处理企业成员个人信息»]
      { required := [.«企业账号»],
        excluded := [.«企业处理指令»] },
    express .provider .ban .organization [.«处理企业成员个人信息»]
      { required := [.«企业账号»],
        excluded := [.«企业协议依据»] },
    express .provider .ban .organization [.«处理企业成员个人信息»]
      { required := [.«企业账号»],
        excluded := [.«提供服务与功能目的»] }] (sources := [4173])
    (needs := ["企业协议"])

-- 组织资料 · 列举身份和组织关系
def paragraph_5337 : Clause :=
  clause 5337 "1.6(6).a" "0147cd404969f3cd" [
    express .provider .effect .user [.«姓名头像联系资料及组织关系属于处理示例»]
      { required := [.«企业账号»] }] (sources := [5153])

-- 安全日志 · 员工管理与安全目的
def paragraph_5379 : Clause :=
  clause 5379 "1.6(6).b" "d3475a120cf28074" [
    express .organization .effect .user [.«收集系统网络设备与服务日志»]
      { required := [.«企业账号», .«员工管理与网络数据安全目的»] }] (sources := [5153])

-- 产品使用 · 消息文档智能体和AI产物均列为业务数据
def paragraph_5450 : Clause :=
  clause 5450 "1.6(6).c" "7782606ce5a587d2" [
    express .provider .effect .user [.«由体系内各产品处理相应内容», .«默认不因账号服务跨产品同步使用信息»]
      { required := [.«企业账号», .«体系内产品使用信息»] }] (sources := [5153])

-- 行权窗口 · 授权用户可联系组织或管理员
def paragraph_5546 : Clause :=
  clause 5546 "1.6@5546" "8349178c469039e4" [
    express .organization .duty .user [.«告知收集使用目的方式范围及存储地点»] { required := [.«企业用户使用数据»] },
    express .user .permission .organization [.«联系企业或管理员处理»]
      { alternatives := [.«有疑问», .«主张个人信息权益»] }]

-- 合作方 · 本节指向使用数据的合作方
def paragraph_5672 : Clause :=
  clause 5672 "2.1" "ea0233a2e7cf1c0d" [] (reason := "本节指向使用数据的合作方")

-- 合作原则 · 分列合法、必要与安全评估
def paragraph_5690 : Clause :=
  clause 5690 "2.1.1" "0475a7d5cf15a689" [] (reason := "分列合法、必要与安全评估")

-- 合法性 · 条件消失应停止，重新取得后另查
def paragraph_5699 : Clause :=
  clause 5699 "2.1.1.a" "f4a7398977b1d8f7" [
    express .provider .duty .user [.«保证合法目的和合法基础»] { required := [.«合作使用数据»] },
    express .external .ban .user [.«继续使用个人信息»] { required := [.«合作使用数据»], excluded := [.«具合法性基础»] }]

-- 必要性 · 目的和范围应同时满足
def paragraph_5795 : Clause :=
  clause 5795 "2.1.1.b" "3ffe1d44e33ac9b6" [
    express .provider .duty .user [.«保证正当目的», .«以达成目的所需为限»] { required := [.«合作使用数据»] }]

-- 评估 · 签约不替代评估
def paragraph_5833 : Clause :=
  clause 5833 "2.1.1.c" "6e4fec9179f4c5f2" [
    express .provider .duty .user [.«审慎评估使用目的», .«评估合作方保障能力», .«要求遵守合作协议»]
      { required := [.«合作使用数据»] }]
    (needs := ["合作法律协议"])

-- 合作范围 · 包含关联方与第三方
def paragraph_5895 : Clause :=
  clause 5895 "2.1.2" "44d912d6ee54ae76" [
    express .provider .effect .user [.«关联方与第三方纳入合作方»] { required := [.«所涉功能由其提供»] }]

-- 共同处理 · 分配权利义务
def paragraph_5948 : Clause :=
  clause 5948 "2.1.3" "088360501fe1d7f0" [
    express .provider .duty .user [.«依法签约明确权义并保护数据»]
      { required := [.«共同处理个人信息»] }]
    (needs := ["共同处理协议"])

-- 委托监督 · 签约与监督并列
def paragraph_6037 : Clause :=
  clause 6037 "2.1.4" "8c1d9cccf9ee9acb" [
    express .provider .duty .user [.«依法签订处理协议», .«监督受托方»]
      { required := [.«委托处理个人信息»] }]
    (needs := ["委托处理协议"])

-- 安全分析 · 保留原编号2.1.6，正文未见2.1.5
def paragraph_6103 : Clause :=
  clause 6103 "2.1.6" "72d2aad6edc6ba5a" [] (reason := "保留原编号2.1.6，正文未见2.1.5")

-- 使用安全 · 仅限必要资料
def paragraph_6124 : Clause :=
  clause 6124 "2.1.6@6124" "c6685b98867ae4cd" [
    express .external .possibility .user [.«使用必要设备账号与日志信息»] { required := [.«保障账号和财产安全»] }]

-- 转移 · 以下区分企业变动和处理目的变动
def paragraph_6208 : Clause :=
  clause 6208 "2.2" "48877a6cdfa7c73f" [] (reason := "以下区分企业变动和处理目的变动")

-- 继受义务 · 变更目的或方式需重新征求同意
def paragraph_6215 : Clause :=
  clause 6215 "2.2@6215" "05a69309085e5142" [
    express .provider .possibility .user [.«转移个人信息»] { alternatives := [.«合并», .«收购», .«资产转让»] },
    express .provider .duty .user [.«要求继受方依法按不低于原标准履责»] { required := [.«发生所列企业变更»] },
    express .provider .duty .user [.«要求继受方重新取得授权同意»]
      { required := [.«存在继受方»],
        alternatives := [.«变更处理目的», .«变更处理方式»] }]

-- 公开 · 以下区别一般披露与处罚公告
def paragraph_6357 : Clause :=
  clause 6357 "2.3" "f154192f8f6124cb" [] (reason := "以下区别一般披露与处罚公告")

-- 公开保护 · 任一例外仅排除不公开承诺
def paragraph_6364 : Clause :=
  clause 6364 "2.3.a" "6e147efa7e724147" [
    express .provider .ban .user [.«公开个人信息»] { excluded := [.«遵循法规规定», .«已同意»] },
    express .provider .duty .user [.«采用行业标准安全措施»] { required := [.«公开个人信息»] }]

-- 处罚公告 · 仅相关账号信息
def paragraph_6430 : Clause :=
  clause 6430 "2.3.b" "07c94cd1fffc4437" [
    express .provider .effect .user [.«披露相关账号信息»] { required := [.«公告处罚违规账号或欺诈行为»] }]

-- 同意豁免 · 下列情形并不排除其他义务
def paragraph_6465 : Clause :=
  clause 6465 "2.4" "9e0ca415e2b1afdb" [] (reason := "下列情形并不排除其他义务")

-- 法定基础 · 须按法规与国家标准判断
def paragraph_6488 : Clause :=
  clause 6488 "2.4@6488" "9fd6019560c65e79" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»] { required := [.«法规和标准适用», .«具备所列豁免情形»] }]

-- 订约履约 · 法规和标准适用且依用户要求订立或履行合同必要时，平台无须就提供或公开信息取得同意
def paragraph_6541 : Clause :=
  clause 6541 "2.4.a" "73bc32159c9891a5" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«依用户要求订立或履行合同必要»] }] (sources := [6488])

-- 法定义务 · 法规和标准适用且履行法定职责义务必要时，平台无须就提供或公开信息取得同意
def paragraph_6561 : Clause :=
  clause 6561 "2.4.b" "23c6c8411b35c939" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«履行法定职责义务必要»] }] (sources := [6488])

-- 安全 · 法规和标准适用且直接相关国家或国防安全时，平台无须就提供或公开信息取得同意
def paragraph_6581 : Clause :=
  clause 6581 "2.4.c" "908548c8f5326ac3" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«直接相关国家或国防安全»] }] (sources := [6488])

-- 刑事程序 · 法规和标准适用且直接相关刑事司法程序时，平台无须就提供或公开信息取得同意
def paragraph_6600 : Clause :=
  clause 6600 "2.4.d" "05979ce8429d3c2b" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«直接相关刑事司法程序»] }] (sources := [6488])

-- 紧急事件 · 法规和标准适用，应对突发公共卫生事件或紧急保护自然人生命健康财产必要时，平台无须就提供或公开信息取得同意
def paragraph_6626 : Clause :=
  clause 6626 "2.4.e" "19bcdded82037e0a" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用»],
        alternatives := [.«应对突发公共卫生事件», .«紧急保护自然人生命健康财产必要»] }] (sources := [6488])

-- 公益使用 · 法规和标准适用且公共利益报道或监督且合理范围时，平台无须就提供或公开信息取得同意
def paragraph_6668 : Clause :=
  clause 6668 "2.4.f" "c0bce76404098c27" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«公共利益报道或监督», .«合理范围»] }] (sources := [6488])

-- 公开信息 · 法规和标准适用且依法处理自行或其他合法公开信息时，平台无须就提供或公开信息取得同意
def paragraph_6705 : Clause :=
  clause 6705 "2.4.g" "41a8975cae4a2e06" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«依法处理自行或其他合法公开信息»] }] (sources := [6488])

-- 公开来源 · 法规和标准适用且从合法公开中收集时，平台无须就提供或公开信息取得同意
def paragraph_6739 : Clause :=
  clause 6739 "2.4.h" "dd3bb01df4598484" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«从合法公开中收集»] }] (sources := [6488])

-- 其他豁免 · 法规和标准适用且法律行政法规规定的其他情形时，平台无须就提供或公开信息取得同意
def paragraph_6761 : Clause :=
  clause 6761 "2.4.i" "823f80026c8dd9f6" [
    express .provider .noDuty .user [.«就提供或公开信息取得同意»]
      { required := [.«法规和标准适用», .«法律行政法规规定的其他情形»] }] (sources := [6488])

-- 存储地点 · 当前境内存储，未来传输另查
def paragraph_6793 : Clause :=
  clause 6793 "3.1" "64b2081bc6eb0ec5" [
    express .provider .duty .user [.«依法境内存储»] { required := [.«境内运营收集生成»] },
    express .provider .effect .user [.«目前不向境外传输»] { required := [.«境内运营收集生成»] },
    express .provider .duty .user [.«遵守中国法律监管及相应规定或征得同意»] { required := [.«将来向境外传输»] }]

-- 必要期限 · 以豆包服务所需为限
def paragraph_6914 : Clause :=
  clause 6914 "3.2" "3c73b46115b7b6f5" [
    express .provider .ban .user [.«超出必要期限留存个人信息»],
    express .provider .effect .user [.«持续保留手机号码»] { required := [.«手机号注册登录», .«提供服务查询客诉或安全所需»] }]

-- 删除例外 · 删除和匿名化择一，企业情形另定
def paragraph_7053 : Clause :=
  clause 7053 "3.2@7053" "704d73e89f1fc3fd" [
    express .provider .duty .user [.«删除或匿名化个人信息»]
      { alternatives := [.«账号已注销», .«主动删除个人信息», .«超出必要期限»],
        excluded := [.«法定留存要求», .«财务审计争议等合理延期», .«企业退出情形»] }]

-- 法定留存 · 法规要求是例外
def paragraph_7109 : Clause :=
  clause 7109 "3.2.a" "89c03a9d2f3fbd48" [
    express .provider .effect .user [.«一般清理承诺例外»] { required := [.«法定留存要求»] }] (sources := [7053])

-- 合理延长 · 须证明合理延期需要
def paragraph_7129 : Clause :=
  clause 7129 "3.2.b" "712ea08a93df49e0" [
    express .provider .effect .user [.«一般清理承诺例外»]
      { required := [.«财务审计争议等合理延期»] }] (sources := [7053])

-- 企业退出 · 区别账号数据和企业业务数据及资源
def paragraph_7158 : Clause :=
  clause 7158 "3.2.C" "10bb8879f0021ed5" [
    express .provider .duty .user [.«依设置约定法规停用删除或匿名化», .«设置必要离职缓冲期»]
      { required := [.«企业账号»],
        alternatives := [.«离职», .«被企业移除», .«企业账号注销», .«企业解散»] },
    express .provider .effect .user [.«企业业务资源依设置及产品协议规则处理»]
      { required := [.«企业账号»],
        alternatives := [.«离职», .«被企业移除», .«企业账号注销», .«企业解散»] }] (sources := [7053])
    (needs := ["企业设置和约定", "相应产品协议及规则"])

-- 安全原则 · 合理努力
def paragraph_7302 : Clause :=
  clause 7302 "4.1" "a5956fa6785d003e" [
    express .provider .effort .user [.«采取技术管理措施避免滥用及未授权损害»]]

-- 技术防护 · 有行业比较限定
def paragraph_7405 : Clause :=
  clause 7405 "4.2" "34cf8af733eb7f78" [
    express .provider .duty .user [.«以不低于同行的加密等措施及安全机制保护信息»]]

-- 内部控制 · 审计时点另核
def paragraph_7476 : Clause :=
  clause 7476 "4.3" "ab5f2c679042a004" [
    express .provider .duty .user [.«设置安全部门管理制度和流程», .«限制访问为获授权人员», .«适时安全审计»]]

-- 残余风险 · 无绝对安全保证
def paragraph_7570 : Clause :=
  clause 7570 "4.4" "1c6bc7dc8daf4dbd" [
    express .provider .disclaimer .user [.«绝对信息安全保证»],
    express .provider .effort .user [.«保护个人信息安全»]]

-- 主动防护 · 用户措施属建议
def paragraph_7697 : Clause :=
  clause 7697 "4.5" "bd39d08da2655e32" [
    express .provider .possibility .user [.«外部因素引起系统通信异常»],
    express .user .advice .provider [.«使用复杂密码定期更换并避免泄露»]]

-- 事件响应 · 个别告知困难时公告，报告监管仍另计
def paragraph_7816 : Clause :=
  clause 7816 "4.6" "f70b110c1a2742f6" [
    express .provider .duty .user [.«制定预案»],
    express .provider .duty .user [.«立即启动应急预案»] { required := [.«信息安全事件»] },
    express .provider .effort .user [.«避免影响扩大»] { required := [.«信息安全事件»] },
    express .provider .duty .user [.«及时告知情况影响措施防范建议与补救»]
      { required := [.«信息安全事件»],
        excluded := [.«难以逐一告知»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«信息安全事件», .«难以逐一告知»] },
    express .provider .duty .authority [.«依监管要求上报处置»] { required := [.«信息安全事件», .«监管要求»] }]

-- 信息管理 · 保护权利是尽力承诺
def paragraph_8080 : Clause :=
  clause 8080 "@8080" "bedd1a5e79ed80fe" [
    express .provider .effort .user [.«保护查阅复制更正补充删除注销和隐私设置权»]]

-- 个人信息管理 · 适用于个人账号
def paragraph_8161 : Clause :=
  clause 8161 "5.1" "79064e7d8dbd3335" [] (reason := "适用于个人账号")

-- 信息入口 · 个人身份使用设置页
def paragraph_8175 : Clause :=
  clause 8175 "5.1@8175" "8ebab41c5828e9ca" [
    express .user .permission .provider [.«在设置管理账号信息»] { required := [.«个人账号»] }]

-- 账号状态 · 包括应用登录
def paragraph_8219 : Clause :=
  clause 8219 "5.1.a" "c1265b028d9ec69b" [
    express .user .permission .provider [.«查看管理基本资料及设备和应用登录状态»]
      { required := [.«个人账号»] }] (sources := [8175])

-- 换绑方式 · 豆包各端提供
def paragraph_8282 : Clause :=
  clause 8282 "5.1.b" "889745d2cbeaf554" [
    express .user .permission .provider [.«修改头像昵称», .«解除或更换手机苹果抖音绑定»]
      { required := [.«个人账号»] }] (sources := [8175])

-- 企业管理 · 授权用户自助范围与管理员权限不同
def paragraph_8359 : Clause :=
  clause 8359 "5.2" "88e017079b1a1c8c" [] (reason := "授权用户自助范围与管理员权限不同")

-- 信息更正 · 查询、修改、申请更正的对象不同
def paragraph_8376 : Clause :=
  clause 8376 "5.2@8376" "d3cffbb1c7ec48b0" [
    express .user .permission .provider [.«查阅头像姓名别名公司设备等», .«修改头像并看设备及应用登录»]
      { required := [.«授权用户»] },
    express .user .permission .organization [.«提交其他配置更正申请»] { required := [.«授权用户»] },
    express .organization .duty .user [.«由管理员处理更正申请»] { required := [.«已提交企业配置更正申请»] },
    express .organization .power .user [.«决定留存策略及发起删除»] { required := [.«授权用户», .«组织需要»] }]

-- 注销 · 两类账号办理主体和后果不同
def paragraph_8569 : Clause :=
  clause 8569 "5.3" "3f050dc04427c3fb" [] (reason := "两类账号办理主体和后果不同")

-- 个人注销 · 法定留存的信息要单独保管，不能用于日常业务
def paragraph_8578 : Clause :=
  clause 8578 "5.3@8578" "f7f27cec21098397" [
    express .user .power .provider [.«经设置注销个人账号»] { required := [.«个人账号», .«满足注销协议»] },
    express .provider .duty .user [.«注销前验证身份安全状态和设备»] { required := [.«个人账号», .«申请注销»] },
    express .provider .effect .user [.«注销不可逆», .«停止提供服务»] { required := [.«个人账号», .«账号已注销»] },
    express .provider .duty .user [.«删除或匿名化账号信息»]
      { required := [.«个人账号», .«账号已注销»],
        excluded := [.«法定留存要求»] },
    express .provider .duty .user [.«单独存储法定留存信息»] { required := [.«个人账号», .«账号已注销», .«法定留存要求»] },
    express .provider .ban .user [.«日常业务使用留存信息»]
      { required := [.«个人账号», .«账号已注销», .«法定留存要求»] }]
    (needs := ["账号注销协议"])

-- 企业注销 · 仅离职和企业账号注销触发所列资源处理，不能将一切移除等同离职
def paragraph_8760 : Clause :=
  clause 8760 "5.3@8760" "364a36d911637e34" [
    express .organization .power .user [.«管理成员注销停用», .«整体注销或解散租户»] { required := [.«企业账号»] },
    express .provider .effect .user [.«文档日程群组应用等依设置转交主管或按规则删停»]
      { required := [.«企业账号»],
        alternatives := [.«离职», .«企业账号注销»] },
    express .provider .effect .user [.«TRAE等资源依设置及产品协议转移或删除»]
      { required := [.«企业账号»],
        alternatives := [.«离职», .«企业账号注销»] },
    express .user .power .provider [.«经设置注销企业账号»]
      { required := [.«授权用户», .«企业同意», .«满足注销协议»] }]
    (needs := ["账号注销协议", "企业设置及相应产品规则"])

-- 注册行为 · 产品级限制按各产品规则
def paragraph_8974 : Clause :=
  clause 8974 "6.1" "87a42d6e60c00326" [
    express .user .ban .provider [.«设置违法违规账号或不良资料», .«恶意频繁批量注册», .«危害国家企业个人权益或违背道德»],
    express .user .ban .provider [.«冒名或混淆开户»] { excluded := [.«获他人许可»] },
    express .provider .power .user [.«审核提交信息»],
    express .user .duty .provider [.«注册使用遵守法规»],
    express .provider .effect .user [.«产品使用及限制依相应产品规则»]] (needs := ["产品使用规则"])

-- 身份资料 · 有理由怀疑也可拒绝提供功能
def paragraph_9262 : Clause :=
  clause 9262 "6.2" "0b3396e022bc20e6" [
    express .user .duty .provider [.«使用真实准确合法有效证明和必要信息»],
    express .provider .power .user [.«拒绝提供相关功能»] { alternatives := [.«信息不准不实不规范», .«有理由怀疑错误不实违法»] },
    express .user .possibility .provider [.«服务不可用或受限»]
      { alternatives := [.«信息不准不实不规范», .«有理由怀疑错误不实违法»] }]

-- 账号专用 · 书面同意条件与实际使用人审查分列
def paragraph_9449 : Clause :=
  clause 9449 "6.3" "c924d1ef75550e3c" [
    express .user .effect .provider [.«账号仅本人使用»],
    express .user .ban .provider [.«赠借租转售或许可他人使用账号»] { excluded := [.«平台书面同意»] },
    express .provider .power .user [.«立即暂停或终止服务», .«永久禁用账号»]
      { alternatives := [.«发现非原注册人使用», .«合理怀疑非原注册人使用»] }]

-- 凭据安全 · 含验证码
def paragraph_9582 : Clause :=
  clause 9582 "6.4" "ecb2ea33d7110a02" [
    express .user .duty .provider [.«维护账号密码验证码安全保密»],
    express .user .ban .provider [.«向他人透露凭据»],
    express .user .liability .provider [.«承担注册账号名义下活动责任»],
    express .user .duty .provider [.«立即通知平台»] { alternatives := [.«发现未授权使用», .«发现其他安全漏洞»] }]

-- 处理与申诉 · 申请复核不等于恢复
def paragraph_9709 : Clause :=
  clause 9709 "6.5" "11fe5f557435744b" [
    express .provider .power .user [.«警示限权终止或永久关号», .«公告结果»] { required := [.«违反账号须知»] },
    express .provider .disclaimer .user [.«账号服务或资产权益无法正常取得»] { required := [.«依违反须知处置致损»] },
    express .user .permission .provider [.«账号申诉»] { required := [.«违反须知被处理»] },
    express .provider .power .user [.«决定是否恢复账号»] { required := [.«违反须知被处理»] },
    express .provider .power .user [.«不恢复已删内容»] { required := [.«已删除内容»] },
    express .provider .duty .user [.«保存有关记录»] { required := [.«涉嫌违法犯罪或违反法规»] },
    express .provider .power .user [.«依法报告配合调查或报案»] { required := [.«涉嫌违法犯罪或违反法规»] }]

-- 企业使用 · 适用账号与禁止行为的对象不同
def paragraph_9959 : Clause :=
  clause 9959 "6.6" "6e692151f916dd58" [] (reason := "适用账号与禁止行为的对象不同")

-- 企业资产 · 个人账号同样不能越权获取
def paragraph_9972 : Clause :=
  clause 9972 "6.6.a" "aeae32787de8025b" [
    express .user .ban .provider [.«超出成员本人授权范围使用», .«用于授权无关目的»] { required := [.«企业账号»] },
    express .user .ban .organization [.«违规获取访问企业商业资料秘密或AI额度»]] (sources := [9959])

-- 未成年人 · 企业账号有明确年龄限制
def paragraph_10058 : Clause :=
  clause 10058 "6.6.b" "a2aa6bd7fb70afeb" [
    express .provider .effect .user [.«企业账号不面向未成年人»],
    express .organization .ban .minor [.«为未成年人开通企业账号»]] (sources := [9959])

-- 管理权责 · 分列权限来源与保证
def paragraph_10096 : Clause :=
  clause 10096 "6.7" "1184d752a7476e7b" [] (reason := "分列权限来源与保证")

-- 代表权 · 组织协议争议另行处理
def paragraph_10110 : Clause :=
  clause 10110 "6.7(1)" "b83ed9a466e645f0" [
    express .user .duty .provider [.«确保充分授权并代表组织»] { required := [.«管理员»] },
    express .provider .effect .user [.«推定管理员受组织协议约束»] { required := [.«管理员»] },
    express .provider .noDuty .user [.«解决组织协议纠纷»] { required := [.«因组织协议争议»] },
    express .provider .disclaimer .user [.«组织协议纠纷责任»]
      { required := [.«因组织协议争议»] }]
    (needs := ["组织协议及隐私政策"])

-- 操作权限 · 默认代表企业意志
def paragraph_10241 : Clause :=
  clause 10241 "6.7(2)" "fe392ea5e95e6a30" [
    express .user .power .organization [.«管理成员与权限及通讯录», .«管理企业账号授权»] { required := [.«管理员»] },
    express .user .effect .provider [.«推定操作代表企业»] { required := [.«管理员», .«发出操作指令»] }]

-- 管理声明 · 依后列两项核查
def paragraph_10323 : Clause :=
  clause 10323 "6.7(3)" "fbd32e66bda277c8" [] (reason := "依后列两项核查")

-- 邀请依据 · 合同或人事必要性只是举例
def paragraph_10336 : Clause :=
  clause 10336 "①" "52f8810f4949d48b" [
    express .user .duty .otherUser [.«充分说明加入组织依据»]
      { required := [.«管理员», .«邀请成员加入»] }] (sources := [10323])

-- 安全赔偿 · 变更后果也由行为人承担
def paragraph_10394 : Clause :=
  clause 10394 "②" "a945f24f2ed6f353" [
    express .user .duty .organization [.«确保管理账号保密及工作台安全»] { required := [.«管理员»] },
    express .user .liability .provider [.«承担操作及相应服务后果»] { required := [.«管理员»] },
    express .user .duty .provider [.«赔偿平台损失»] { required := [.«管理员», .«行为致平台损失»] },
    express .user .duty .otherUser [.«赔偿他人损失»]
      { required := [.«管理员», .«行为致他人损失»] }] (sources := [10323])

-- 组织权限 · 规定组织内授权用户的账号处置
def paragraph_10490 : Clause :=
  clause 10490 "6.8" "8630f438af47c8b6" [] (reason := "规定组织内授权用户的账号处置")

-- 开通前提 · 下列情形须授权用户开通并使用企业账号服务
def paragraph_10505 : Clause :=
  clause 10505 "6.8@10505" "4898cc5a1be83c23" [] (reason := "下列情形须授权用户开通并使用企业账号服务")

-- 组织责任 · 仅及企业下行为
def paragraph_10534 : Clause :=
  clause 10534 "6.8@10534" "3711df3feec2ef1b" [
    express .organization .liability .user [.«负责管理授权用户行为»]
      { required := [.«企业下授权用户开通使用»] }] (sources := [10505])

-- 管理员权限 · 企业控制账号，管理员可以代表企业行使
def paragraph_10563 : Clause :=
  clause 10563 "6.8(1)" "2b6f25090363c550" [
    express .organization .power .user [.«管控授权账号»] { required := [.«企业下授权用户开通使用»] },
    express .user .power .otherUser [.«配置成员账号», .«查看登录和安全信息», .«单方停用授权账号», .«封禁授权账号», .«注销授权账号»]
      { required := [.«企业下授权用户开通使用», .«管理员代表企业»] }] (sources := [10505])

-- 安全措施 · 授权与执行分开
def paragraph_10660 : Clause :=
  clause 10660 "6.8(2)" "14830d09a43dc4ef" [
    express .organization .power .user [.«自建应用强化管控», .«发布安全制度», .«授权管理员执行安全制度»]
      { required := [.«企业下授权用户开通使用»] },
    express .organization .power .user [.«限制或撤回发布», .«限制或撤销添加», .«禁止截图下载», .«限制登录», .«冻结授权账号», .«限制功能»]
      { required := [.«企业下授权用户开通使用», .«依违规违纪程度采取措施»] }] (sources := [10505])

-- 内容处置 · 发现和投诉为备选条件
def paragraph_10839 : Clause :=
  clause 10839 "6.8(3)" "7ca47062def5023a" [
    express .organization .power .user [.«管理授权身份内容»] { required := [.«企业下授权用户开通使用»] },
    express .organization .power .user [.«不预告删除组织内容», .«不预告屏蔽组织内容», .«视情节处置授权账号»]
      { required := [.«企业下授权用户开通使用»],
        alternatives := [.«发现违规内容», .«收到组织内违规内容投诉»] }] (sources := [10505])

-- 信息处理 · 两种必要性依据
def paragraph_10989 : Clause :=
  clause 10989 "6.8(4)" "f39eecfc5c89b42e" [
    express .organization .permission .user [.«收集处理登录使用信息», .«委托平台处理企业数据与授权用户信息»]
      { required := [.«企业下授权用户开通使用»],
        alternatives := [.«履行合同必要», .«人力资源管理必要»] }] (sources := [10505])

-- 企业级处理 · 预告例外不直接消灭申诉或剩余权益安排
def paragraph_11069 : Clause :=
  clause 11069 "6.9" "4fc56cc6f7c72a04" [
    express .provider .power .user [.«警示限权暂停或封停», .«公告结果»] { required := [.«企业账号违规»] },
    express .provider .duty .organization [.«事先通知企业管理员», .«给予合理整改期»]
      { required := [.«企业账号违规», .«企业级处置»],
        excluded := [.«涉嫌违法», .«紧急安全风险»] },
    express .provider .duty .organization [.«妥善处理剩余订阅点数等权益»] { required := [.«企业账号违规», .«企业级处置»] },
    express .user .permission .provider [.«申请复核»] { required := [.«企业账号处理结果有异议»] },
    express .organization .permission .provider [.«申请复核»] { required := [.«企业账号处理结果有异议»] }]

-- 效力 · 以中国法为约定
def paragraph_11233 : Clause :=
  clause 11233 "7.1" "a5523557bc5d06d8" [
    express .provider .effect .user [.«适用中华人民共和国法律»],
    express .parties .effect .provider [.«依法接近原意解释适用», .«其余条款不受影响»]
      { required := [.«因抵触中国法无效或不可执行»] }]

-- 争议 · 海淀区为签订地
def paragraph_11368 : Clause :=
  clause 11368 "7.2" "be9e151dfbff4514" [
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«发生争议»] },
    express .user .effect .provider [.«同意提交海淀区人民法院»] { required := [.«协商不成»] }]

-- 修订 · 继续登录也算接受，未在本段设具体天数
def paragraph_11451 : Clause :=
  clause 11451 "7.3" "2e81aa98fcb63bf7" [
    express .provider .effect .user [.«适时修订并纳入须知»] { required := [.«改善服务或规范技术功能变化»] },
    express .user .permission .provider [.«查阅最新须知»],
    express .user .duty .provider [.«立即停止登录使用»] { required := [.«对修订有异议»] },
    express .user .effect .provider [.«视为接受修订»]
      { required := [.«须知修订后»],
        alternatives := [.«继续登录», .«继续使用»] }]

-- 反馈 · 企业问题另有管理员渠道
def paragraph_11647 : Clause :=
  clause 11647 "7.4" "a0a9efcb828daa31" [
    express .user .permission .provider [.«通过反馈邮箱提出疑问建议投诉»],
    express .provider .duty .user [.«及时反馈»] { required := [.«收到问题», .«核查并验证身份»] },
    express .user .permission .organization [.«联系管理员»] { required := [.«企业账号相关问题»] }]

def agreement : Agreement where
  version := "doubao-feishu-cn-e3ff3f21b1e1b9cb"
  operator := "个人账号由北京春田知韵科技有限公司及／或其关联公司提供，企业账号由北京飞书科技有限公司及／或其关联公司提供"
  clauses := [
    paragraph_0, paragraph_9, paragraph_54, paragraph_344,
    paragraph_376, paragraph_440, paragraph_590, paragraph_679,
    paragraph_847, paragraph_924, paragraph_1145, paragraph_1158,
    paragraph_1340, paragraph_1585, paragraph_1785, paragraph_1928,
    paragraph_2069, paragraph_2143, paragraph_2254, paragraph_2493,
    paragraph_2597, paragraph_2606, paragraph_2695, paragraph_2954,
    paragraph_3112, paragraph_3123, paragraph_3338, paragraph_3350,
    paragraph_3488, paragraph_3670, paragraph_3784, paragraph_4027,
    paragraph_4045, paragraph_4156, paragraph_4173, paragraph_4218,
    paragraph_4343, paragraph_4438, paragraph_4548, paragraph_4805,
    paragraph_5153, paragraph_5337, paragraph_5379, paragraph_5450,
    paragraph_5546, paragraph_5672, paragraph_5690, paragraph_5699,
    paragraph_5795, paragraph_5833, paragraph_5895, paragraph_5948,
    paragraph_6037, paragraph_6103, paragraph_6124, paragraph_6208,
    paragraph_6215, paragraph_6357, paragraph_6364, paragraph_6430,
    paragraph_6465, paragraph_6488, paragraph_6541, paragraph_6561,
    paragraph_6581, paragraph_6600, paragraph_6626, paragraph_6668,
    paragraph_6705, paragraph_6739, paragraph_6761, paragraph_6793,
    paragraph_6914, paragraph_7053, paragraph_7109, paragraph_7129,
    paragraph_7158, paragraph_7302, paragraph_7405, paragraph_7476,
    paragraph_7570, paragraph_7697, paragraph_7816, paragraph_8080,
    paragraph_8161, paragraph_8175, paragraph_8219, paragraph_8282,
    paragraph_8359, paragraph_8376, paragraph_8569, paragraph_8578,
    paragraph_8760, paragraph_8974, paragraph_9262, paragraph_9449,
    paragraph_9582, paragraph_9709, paragraph_9959, paragraph_9972,
    paragraph_10058, paragraph_10096, paragraph_10110, paragraph_10241,
    paragraph_10323, paragraph_10336, paragraph_10394, paragraph_10490,
    paragraph_10505, paragraph_10534, paragraph_10563, paragraph_10660,
    paragraph_10839, paragraph_10989, paragraph_11069, paragraph_11233,
    paragraph_11368, paragraph_11451, paragraph_11647]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21
