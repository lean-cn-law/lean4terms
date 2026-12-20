import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c

open Lean4Terms.Agreements

-- 日期 · 明示生效日期
def paragraph_34 : Clause :=
  clause 34 "@34" "f70b8e8e7a72fe56" [] (reason := "明示生效日期")

-- 欢迎 · 提示接受菜鸟产品和服务
def paragraph_65 : Clause :=
  clause 65 "@65" "4df477f5256d0512" [] (reason := "提示接受菜鸟产品和服务")

-- 发布 · 双方对应的效果为发布日立即生效、索引关键词不影响解释
def paragraph_135 : Clause :=
  clause 135 "@135" "30c143e5cc5cee73" [
    express .parties .effect .provider [.«发布日立即生效», .«索引关键词不影响解释»],
    express .user .advice .provider [.«细读各条»]]

-- 接受 · 完成账号注册或开始使用服务时，用户对应的效果为视为同意协议
def paragraph_589 : Clause :=
  clause 589 "@589" "2720089650d99f3d" [
    express .user .effect .provider [.«视为同意协议»] { alternatives := [.«完成账号注册», .«开始使用服务»] },
    express .user .duty .provider [.«使用注册前仔细阅读尤其免责限责及争议条款»],
    express .provider .effect .user [.«下划线粗体标识重点»],
    express .user .permission .provider [.«咨询客服或所列联系方式»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«用户就条款咨询»] },
    express .user .permission .provider [.«拒绝使用任一服务»]
      { required := [.«不接受任一约定»] }]
    (needs := ["第十五条联系"])

-- 主体 · 服务用户与提供所用服务的香港公司或关联方
def paragraph_1565 : Clause :=
  clause 1565 "@1565" "ab0234bea3321d74" [] (reason := "服务用户与提供所用服务的香港公司或关联方")

-- 合意 · 下列两途径按较早日确定约束
def paragraph_1835 : Clause :=
  clause 1835 "@1835" "12b1f36ae25b677e" [] (reason := "下列两途径按较早日确定约束")

-- 点选 · 界面提供接受选项且点击接受或同意时，用户对应的效果为受协议约束
def paragraph_1873 : Clause :=
  clause 1873 "(a)" "0321131afc91890a" [
    express .user .effect .provider [.«受协议约束»]
      { required := [.«界面提供接受选项», .«点击接受或同意»] }] (sources := [1835])

-- 行为 · 开始使用服务或完成账号注册时，用户对应的效果为受协议约束
def paragraph_2023 : Clause :=
  clause 2023 "(b)" "1d1762954e5ac881" [
    express .user .effect .provider [.«受协议约束»]
      { alternatives := [.«开始使用服务», .«完成账号注册»] }] (sources := [1835])

-- 先后 · 有多个接受日期时，双方适用顺序为按较早日受约束
def paragraph_2304 : Clause :=
  clause 2304 "@2304" "299db24e6828ea82" [
    express .parties .priority .provider [.«按较早日受约束»]
      { required := [.«有多个接受日期»] }
      (takesPriority := ["较晚接受日"])] (sources := [1835, 1873, 2023])
    (needs := ["较晚接受日"])

-- 范围 · 排除第三方提供的服务时，双方对应的效果为适用菜鸟及关联站点软件服务
def paragraph_2353 : Clause :=
  clause 2353 "1.1" "989b8de4d31a6441" [
    express .parties .effect .provider [.«适用菜鸟及关联站点软件服务»] { excluded := [.«第三方提供的服务»] },
    express .parties .effect .provider [.«不适用第三方服务»] { required := [.«第三方提供的服务»] },
    express .user .possibility .provider [.«另受第三方条款隐私规则约束»] { required := [.«第三方提供的服务»] },
    express .user .duty .provider [.«使用前阅读理解接受第三方规则»]
      { required := [.«拟用第三方服务», .«有第三方规则»] }]
    (needs := ["第三方协议和隐私政策"])

-- 合意 · 双方对应的效果为用户和菜鸟受合同约束
def paragraph_3026 : Clause :=
  clause 3026 "1.2" "75e8aae2c73dadef" [
    express .parties .effect .provider [.«用户和菜鸟受合同约束»]]

-- 关联 · 相关主体可子公司或关联实体代表菜鸟提供服务
def paragraph_3126 : Clause :=
  clause 3126 "1.3" "8ed67ecfa90a3cc3" [
    express .group .permission .user [.«子公司或关联实体代表菜鸟提供服务»]]

-- 转让 · 菜鸟业务变动时，平台有权自行转让全部或部分权利义务
def paragraph_3480 : Clause :=
  clause 3480 "1.4" "4acd93c6f39c1844" [
    express .provider .power .user [.«自行转让全部或部分权利义务»] { required := [.«菜鸟业务变动»] },
    express .external .duty .user [.«履行协议并提供服务»] { required := [.«转让完成»] },
    express .parties .effect .provider [.«不影响用户利益»] { required := [.«转让完成»] }]

-- 补充 · 平台有权自定新增条件修改条款
def paragraph_3843 : Clause :=
  clause 3843 "1.5" "45e48e0b1c091440" [
    express .provider .power .user [.«自定新增条件修改条款»],
    express .parties .effect .provider [.«补充条款并入同效»],
    express .parties .priority .provider [.«补充条款优先»]
      { required := [.«与补充条款冲突»] }
      (takesPriority := ["本使用条款"])]
    (needs := ["本使用条款", "补充条款"])

-- 资格 · 用户应保证持续具所在地法律要求的完全订约能力
def paragraph_4606 : Clause :=
  clause 4606 "2.1" "175d59f4d8041b6f" [
    express .user .duty .provider [.«保证持续具所在地法律要求的完全订约能力»],
    express .user .duty .provider [.«立即停止注册及任何使用»] { required := [.«不具订约能力»] }]

-- 代理 · 作为法人雇员或代表法人时，用户应保证法人合法设立持续合格履约合法及事先与持续代表授权
def paragraph_4998 : Clause :=
  clause 4998 "2.2" "e358cd55cd7ddc0e" [
    express .user .duty .provider [.«保证法人合法设立持续合格履约合法及事先与持续代表授权»]
      { alternatives := [.«作为法人雇员», .«代表法人»] },
    express .user .duty .provider [.«立即停止注册及任何使用»] { required := [.«违反代表企业保证»] },
    express .user .liability .provider [.«依法承担注册使用全部后果»] { required := [.«违反代表企业保证», .«继续注册或使用»] },
    express .organization .liability .provider [.«依法承担注册使用全部后果»]
      { required := [.«违反代表企业保证», .«继续注册或使用»] }]

-- 限制 · 用户应保证不受制裁贸易或其他法律限制
def paragraph_6058 : Clause :=
  clause 6058 "2.3" "ab749723c36a987d" [
    express .user .duty .provider [.«保证不受制裁贸易或其他法律限制»],
    express .user .effect .provider [.«无法完成注册或使用服务»] { required := [.«属贸易限制制裁等受限对象»] }]

-- 注册 · 使用服务时，用户应申请注册本人账号
def paragraph_6411 : Clause :=
  clause 6411 "3.1" "bd05f9410921ef0b" [
    express .user .duty .provider [.«申请注册本人账号»] { required := [.«使用服务»] },
    express .user .permission .provider [.«手机或获准的其他信息验证注册», .«经管理员取得账号»],
    express .user .possibility .provider [.«需另守菜鸟追加条款»] { required := [.«管理者分配»] },
    express .administrator .possibility .user [.«访问或停用账号»] { required := [.«管理者分配»] },
    express .user .duty .provider [.«保证注册资料持续真实准确完整不隐瞒»],
    express .provider .possibility .user [.«分配用户名»] { required := [.«处理注册»] }] (needs := ["附加条款"])

-- 信息 · 用户不得设置违法冒犯或冒充他人的账号信息、违反适用法律和菜鸟账号要求、未经同意代注册、使用与他号易混淆或可能侵权的菜鸟号
def paragraph_7489 : Clause :=
  clause 7489 "3.2" "3c2d4a22bdeede64" [
    express .user .ban .provider [.«设置违法冒犯或冒充他人的账号信息», .«违反适用法律和菜鸟账号要求», .«未经同意代注册», .«使用与他号易混淆或可能侵权的菜鸟号»],
    express .provider .power .user [.«拒绝注册», .«终止服务», .«取消账号»] { required := [.«违反第三点二»] },
    express .user .liability .provider [.«独担由此全部损失»]
      { required := [.«违反第三点二», .«因此产生损失»] }]
    (needs := ["账号管理规定"])

-- 数量 · 用户对应的效果为通常只准一号
def paragraph_8583 : Clause :=
  clause 8583 "3.3" "a4c505cde60b4884" [
    express .user .effect .provider [.«通常只准一号»],
    express .provider .power .user [.«拒绝注册», .«冻结或关闭账号», .«暂停使用服务»]
      { alternatives := [.«有证据不当注册或使用多号», .«合理怀疑不当注册或使用多号»] },
    express .user .liability .provider [.«赔偿平台及相关方损失»] { required := [.«不当注册或使用多号致损»] }]

-- 关联 · 提供该功能时，用户可能关联第三方账号或以其登录
def paragraph_9191 : Clause :=
  clause 9191 "3.4" "d7961c8077492030" [
    express .user .possibility .provider [.«关联第三方账号或以其登录»] { required := [.«提供该功能»] },
    express .provider .permission .user [.«从第三方取得部分个人信息», .«向第三方共享部分用户提供或形成的信息»]
      { alternatives := [.«关联第三方账号», .«第三方账号登录»] }]

-- 限制 · 用户可能满足依法认证等准入要求方可使用
def paragraph_9799 : Clause :=
  clause 9799 "3.5" "3ca11d16f639b784" [
    express .user .possibility .provider [.«满足依法认证等准入要求方可使用»],
    express .provider .power .user [.«限制账号»]
      { alternatives := [.«基于认证情况», .«基于与菜鸟关系»] }]
    (needs := ["第四点五"])

-- 号码 · 用户应绑定手机号
def paragraph_10258 : Clause :=
  clause 10258 "3.6" "3dfd601a426d853b" [
    express .user .duty .provider [.«绑定手机号»],
    express .user .effect .provider [.«通常一号码限一号»],
    express .user .duty .provider [.«及时登录更换绑定»] { required := [.«手机号变化»] },
    express .user .advice .provider [.«妥管通讯设备»]]

-- 登录 · 注册成功时，用户可密码或绑定手机加验证码登录
def paragraph_11018 : Clause :=
  clause 11018 "4.1" "4ecb0685a39be13c" [
    express .user .permission .provider [.«密码或绑定手机加验证码登录»] { required := [.«注册成功»] },
    express .provider .permission .user [.«不时验证账号含新设备»] { required := [.«提供登录信息»] }]

-- 使用 · 限本人使用，另对转让分享等的例外检验法律要求和书面同意是否须兼具
def paragraph_11571 : Clause :=
  clause 11571 "4.2" "8bc87adcf89af5e4" [
    express .user .effect .provider [.«账号限本人使用»],
    express .user .ban .provider [.«让与转移共享账号密码或许他人使用»]
      { excluded := [.«法律另有要求»] } (reading := .lawAndConsent),
    express .user .ban .provider [.«让与转移共享账号密码或许他人使用»]
      { excluded := [.«菜鸟书面同意»] } (reading := .lawAndConsent),
    express .user .ban .provider [.«让与转移共享账号密码或许他人使用»]
      { excluded := [.«法律另有要求», .«菜鸟书面同意»] } (reading := .lawOrConsent),
    express .user .liability .provider [.«独担披露攻击诈骗致损»]
      { alternatives := [.«账号披露致损», .«经账号攻击诈骗致损»] },
    express .user .effect .provider [.«账号相关行为视为本人所为»],
    express .user .liability .provider [.«对账号全部行为负责»],
    express .provider .power .user [.«拒绝服务», .«暂停或终止账号»] { required := [.«判断使用可能危及账号或服务安全»] }]

-- 保管 · 平台有权要求遵循访问安全程序
def paragraph_12687 : Clause :=
  clause 12687 "4.3" "c3b3b68bac786512" [
    express .provider .power .user [.«要求遵循访问安全程序»],
    express .user .duty .provider [.«确保设备及账号密码登录信息保密安全», .«离开前登出»],
    express .user .liability .provider [.«对凭账号密码或身份信息进行的全部活动负责»],
    express .user .duty .provider [.«立即通知菜鸟»] { alternatives := [.«发现未授权使用», .«账号失陷或有未授权访问风险»] },
    express .provider .effect .user [.«采取行动需要合理时间»],
    express .provider .disclaimer .user [.«未授权访问使用账号产生的后果»] { required := [.«法律允许免责»] }]

-- 取消 · 未遵第四点五认证要求时，平台有权取消账号
def paragraph_13842 : Clause :=
  clause 13842 "4.4" "ee6cc5f39d3bc700" [
    express .provider .power .user [.«取消账号»] { required := [.«未遵第四点五认证要求»] },
    express .provider .power .user [.«取消账号»]
      { required := [.«连续六个月未登录菜鸟服务»],
        excluded := [.«账号下有在办业务»] },
    express .provider .disclaimer .user [.«由取消引起的损失»] { required := [.«依据第四点四已取消»] },
    express .user .effect .provider [.«无法登录且相关服务同步终止»] { required := [.«依据第四点四已取消»] }]

-- 未认证 · 未遵第四点五认证要求时，平台有权取消账号
def paragraph_14212 : Clause :=
  clause 14212 "4.4.(a)" "862da4ac7eb3a20f" [
    express .provider .power .user [.«取消账号»]
      { required := [.«未遵第四点五认证要求»] }] (sources := [13842])
    (needs := ["第四点五"])

-- 未登录 · 连续六个月未登录菜鸟服务，排除账号下有在办业务时，平台有权取消账号
def paragraph_14343 : Clause :=
  clause 14343 "4.4.(b)" "5ce3793968d04a0d" [
    express .provider .power .user [.«取消账号»]
      { required := [.«连续六个月未登录菜鸟服务»],
        excluded := [.«账号下有在办业务»] }] (sources := [13842])

-- 验证 · 运营管理需要能否独立触发，保留开头条件与独立触发两读
def paragraph_14494 : Clause :=
  clause 14494 "4.5" "1fa6a14203a36b36" [
    express .provider .power .user [.«要求身份或资格验证»]
      { required := [.«法律要求认证», .«改善使用且保障账号安全»] } (reading := .legalTrigger),
    express .provider .power .user [.«要求身份或资格验证»]
      { required := [.«法律要求认证», .«改善使用且保障账号安全»] } (reading := .managementTrigger),
    express .provider .power .user [.«要求身份或资格验证»]
      { required := [.«实际运营管理需要»] } (reading := .managementTrigger),
    express .user .duty .provider [.«依要求完成身份或资格验证»] { required := [.«已提出认证要求»] },
    express .user .possibility .provider [.«无法访问或使用服务»]
      { required := [.«已提出认证要求»],
        excluded := [.«按要求完成认证»] }]

-- 注销 · 用户可用站内功能或联系菜鸟注销账号
def paragraph_15213 : Clause :=
  clause 15213 "4.6" "2a3cc6b80358d67f" [
    express .user .permission .provider [.«用站内功能或联系菜鸟注销账号»],
    express .user .effect .provider [.«账号操作不可恢复»] { required := [.«注销完成»] },
    express .provider .duty .user [.«进行账号核查及身份核验»] { required := [.«申请注销»] },
    express .provider .effort .user [.«保障安全并确保剩余权利义务妥善处理»] { required := [.«申请注销»] }]

-- 安装 · 用户可依约在移动通信设备上安装和使用服务的个人有限非独占许可
def paragraph_15904 : Clause :=
  clause 15904 "5.1" "045678cd17133410" [
    express .user .permission .provider [.«依约在移动通信设备上安装和使用服务的个人有限非独占许可»],
    express .user .ban .provider [.«转让或分许可»],
    express .provider .effect .user [.«保留所有未明示权利»],
    express .user .duty .provider [.«行使保留权利先获书面同意»],
    express .user .effect .provider [.«许可不移转知识产权», .«取得账号不保证能用全部服务»]]

-- 收费 · 排除明示收费服务时，平台对应的效果为目前免费
def paragraph_16696 : Clause :=
  clause 16696 "5.2" "77854c80bda3ee51" [
    express .provider .effect .user [.«目前免费»] { excluded := [.«明示收费服务»] },
    express .provider .duty .user [.«依第十二条提前合理时间通知保障选择»] { required := [.«未来收取合理费用»] }]

-- 规则 · 用户应遵守不时发布的通知指南和运营规则政策
def paragraph_17229 : Clause :=
  clause 17229 "5.3" "426093f2b8cd781c" [
    express .user .duty .provider [.«遵守不时发布的通知指南和运营规则政策»],
    express .user .effect .provider [.«认可通知充分»]
      { alternatives := [.«邮件发送», .«在菜鸟站点公布», .«其他指定方式»] }]
    (needs := ["服务通知指南运营规则和政策"])

-- 限制 · 用户不得用于非法或不当目的
def paragraph_17687 : Clause :=
  clause 17687 "5.4" "a5cce607ef84a2ea" [
    express .user .ban .provider [.«用于非法或不当目的»] (ways := [.direct, .allow])]

-- 再用 · 用户不得复制销售转售让与许可分发传输公开展示出租出借出口按次提供发布或重制任何部分
def paragraph_17864 : Clause :=
  clause 17864 "5.4.(a)" "615d71fd4f631532" [
    express .user .ban .provider [.«复制销售转售让与许可分发传输公开展示出租出借出口按次提供发布或重制任何部分»] (ways := [.direct, .allow])] (sources := [17687])

-- 修改 · 用户不得改编修改反编译反汇编本地化移植或逆向工程
def paragraph_18140 : Clause :=
  clause 18140 "5.4.(b)" "c69154e57c22a86f" [
    express .user .ban .provider [.«改编修改反编译反汇编本地化移植或逆向工程»] (ways := [.direct, .allow])] (sources := [17687])

-- 标识 · 用户不得移除遮挡毁损菜鸟或关联方权利和保密标记
def paragraph_18278 : Clause :=
  clause 18278 "5.4.(c)" "0a0cf6d25f0be619" [
    express .user .ban .provider [.«移除遮挡毁损菜鸟或关联方权利和保密标记»] (ways := [.direct, .allow])] (sources := [17687])

-- 衍生 · 用户不得制作开发基于服务的衍生作品
def paragraph_18478 : Clause :=
  clause 18478 "5.4.(d)" "22cc48b353acff3c" [
    express .user .ban .provider [.«制作开发基于服务的衍生作品»] (ways := [.direct, .allow])] (sources := [17687])

-- 身份 · 用户不得冒充他人或组织或虚构关联
def paragraph_18550 : Clause :=
  clause 18550 "5.4.(e)" "f9c379dd58bd3aa0" [
    express .user .ban .provider [.«冒充他人或组织或虚构关联»] (ways := [.direct, .allow])] (sources := [17687])

-- 未授权 · 用户不得上传传送分享依法依约知悉而无权提供的信息
def paragraph_18705 : Clause :=
  clause 18705 "5.4.(f)" "89aace72ea0a69ba" [
    express .user .ban .provider [.«上传传送分享依法依约知悉而无权提供的信息»] (ways := [.direct, .allow])] (sources := [17687])

-- 侵权 · 用户不得上传传送分享侵害隐私个人信息知识产权等权益的信息
def paragraph_19040 : Clause :=
  clause 19040 "5.4.(g)" "259add1d91953dae" [
    express .user .ban .provider [.«上传传送分享侵害隐私个人信息知识产权等权益的信息»] (ways := [.direct, .allow])] (sources := [17687])

-- 骚扰 · 用户不得跟踪或骚扰他人
def paragraph_19222 : Clause :=
  clause 19222 "5.4.(h)" "e42b339b9b00c05a" [
    express .user .ban .provider [.«跟踪或骚扰他人»] (ways := [.direct, .allow])] (sources := [17687])

-- 营销 · 用户不得上传传送分享广告营销促销垃圾链式直销招揽材料
def paragraph_19291 : Clause :=
  clause 19291 "5.4.(i)" "c95287b6a4b55699" [
    express .user .ban .provider [.«上传传送分享广告营销促销垃圾链式直销招揽材料»] (ways := [.direct, .allow])] (sources := [17687])

-- 政策 · 用户不得违反菜鸟政策和适用法规含录音录像同意要求
def paragraph_19479 : Clause :=
  clause 19479 "5.4.(j)" "096d30d61658494a" [
    express .user .ban .provider [.«违反菜鸟政策和适用法规含录音录像同意要求»] (ways := [.direct, .allow])] (sources := [17687])
    (needs := ["适用政策与法律"])

-- 提取 · 用户不得为数据提取或复制而使用抓取等技术
def paragraph_19817 : Clause :=
  clause 19817 "5.4.(k)" "0421faa7e6d0c4a4" [
    express .user .ban .provider [.«为数据提取或复制而使用抓取等技术»] (ways := [.direct, .allow])] (sources := [17687])

-- 有害 · 用户不得传播损害或限制软硬件通信设备功能的病毒代码文件程序
def paragraph_19945 : Clause :=
  clause 19945 "5.4.(l)" "98aa1b6cc0829f43" [
    express .user .ban .provider [.«传播损害或限制软硬件通信设备功能的病毒代码文件程序»] (ways := [.direct, .allow])] (sources := [17687])

-- 网络 · 用户不得损害干扰服务或相连服务器网络或违反网络规程政策
def paragraph_20177 : Clause :=
  clause 20177 "5.4.(m)" "3f6bfffed376af2f" [
    express .user .ban .provider [.«损害干扰服务或相连服务器网络或违反网络规程政策»] (ways := [.direct, .allow])] (sources := [17687])

-- 工具 · 用户不得使用或制作发布传播非菜鸟开发或授权的第三方登录使用工具
def paragraph_20396 : Clause :=
  clause 20396 "5.4.(n)" "20fdc14d64adda26" [
    express .user .ban .provider [.«使用或制作发布传播非菜鸟开发或授权的第三方登录使用工具»] (ways := [.direct, .allow])] (sources := [17687])

-- 干扰 · 用户不得自行或授权他人或借第三方软件干扰服务及组件模块数据
def paragraph_20600 : Clause :=
  clause 20600 "5.4.(o)" "66965eb8e7ca96ea" [
    express .user .ban .provider [.«自行或授权他人或借第三方软件干扰服务及组件模块数据»] (ways := [.direct, .allow])] (sources := [17687])

-- 目的 · 用户不得超出协议允许目的使用
def paragraph_20747 : Clause :=
  clause 20747 "5.4.(p)" "a38955a4b40dd63a" [
    express .user .ban .provider [.«超出协议允许目的使用»] (ways := [.direct, .allow])] (sources := [17687])

-- 保证 · 用户应保证享有合法权利、保证所供或形成信息无下列内容
def paragraph_20832 : Clause :=
  clause 20832 "5.5" "c40d9789787f6190" [
    express .user .duty .provider [.«保证享有合法权利», .«保证所供或形成信息无下列内容»],
    express .provider .power .user [.«依法依约删除或屏蔽»] { required := [.«违反信息保证»] }]

-- 违法 · 用户不得提供形成法令禁止信息
def paragraph_21238 : Clause :=
  clause 21238 "5.5.(a)" "0818240ded4644bf" [
    express .user .ban .provider [.«提供形成法令禁止信息»]] (sources := [20832])

-- 宣传 · 用户不得提供形成政治宣传淫秽色情赌博暴恐教唆等信息
def paragraph_21334 : Clause :=
  clause 21334 "5.5.(b)" "9632fa9d2190903f" [
    express .user .ban .provider [.«提供形成政治宣传淫秽色情赌博暴恐教唆等信息»]] (sources := [20832])

-- 虚假 · 用户不得提供形成欺诈虚假不准确或误导信息
def paragraph_21465 : Clause :=
  clause 21465 "5.5.(c)" "388897e2c59aa95b" [
    express .user .ban .provider [.«提供形成欺诈虚假不准确或误导信息»]] (sources := [20832])

-- 权利 · 用户不得提供形成侵害知识产权或涉及第三方秘密专有权信息
def paragraph_21575 : Clause :=
  clause 21575 "5.5.(d)" "81ff349261a680c6" [
    express .user .ban .provider [.«提供形成侵害知识产权或涉及第三方秘密专有权信息»]] (sources := [20832])

-- 侵害 · 用户不得提供形成侮辱诽谤恐吓侵犯隐私等侵权信息
def paragraph_21733 : Clause :=
  clause 21733 "5.5.(e)" "118d7dc4019b273c" [
    express .user .ban .provider [.«提供形成侮辱诽谤恐吓侵犯隐私等侵权信息»]] (sources := [20832])

-- 有害 · 用户不得提供形成含可能破坏系统或越权获取数据的恶意程序信息
def paragraph_21879 : Clause :=
  clause 21879 "5.5.(f)" "034e6ce26ee31183" [
    express .user .ban .provider [.«提供形成含可能破坏系统或越权获取数据的恶意程序信息»]] (sources := [20832])

-- 其他 · 用户不得提供形成违背公益公德或依法依约不宜发布的信息
def paragraph_22171 : Clause :=
  clause 22171 "5.5.(g)" "5024df1ace18ef5a" [
    express .user .ban .provider [.«提供形成违背公益公德或依法依约不宜发布的信息»]] (sources := [20832])

-- 权属 · 排除菜鸟另行书面声明时，相关主体对应的效果为菜鸟或许可方享有服务相关材料全球权利
def paragraph_22390 : Clause :=
  clause 22390 "6.1" "f68c21525982ddf1" [
    express .group .effect .provider [.«菜鸟或许可方享有服务相关材料全球权利»] { excluded := [.«菜鸟另行书面声明»] },
    express .anyone .ban .provider [.«使用含机器监视复制传播展示镜像上传下载»] { excluded := [.«菜鸟明确书面授权»] },
    express .user .effect .provider [.«访问使用不取得内容权利»],
    express .user .ban .provider [.«使用服务信息内容资料»] { excluded := [.«权利人书面许可», .«法律许可»] }]

-- 商标 · 平台对应的效果为所示标识及服务名称等为菜鸟商标
def paragraph_23837 : Clause :=
  clause 23837 "6.2" "d4c94eab3f83b606" [
    express .provider .effect .user [.«所示标识及服务名称等为菜鸟商标»],
    express .user .ban .provider [.«展示使用申请注册或处理标识及宣称有权»] { excluded := [.«菜鸟事先明确书面授权»] },
    express .user .effect .provider [.«协议未授商标权»]]

-- 侵权 · 认为涉嫌侵权时，用户被建议依文末信息联系菜鸟
def paragraph_25031 : Clause :=
  clause 25031 "6.3" "6b6cc68d5ff105d4" [
    express .user .advice .provider [.«依文末信息联系菜鸟»]
      { required := [.«认为涉嫌侵权»] }]
    (needs := ["第十五条联系"])

-- 信息许可 · 次句列举使用方式是否同受服务目的限制分读
def paragraph_25378 : Clause :=
  clause 25378 "6.4" "884caf4a27c73b20" [
    express .provider .permission .user [.«取得免费全球可再许可使用权»]
      { required := [.«注册或使用中提供形成», .«为提供菜鸟服务»] },
    express .provider .permission .user [.«取证起诉或应诉»] { required := [.«注册或使用中提供形成»] },
    express .provider .permission .user [.«存用复制修订编辑发布展示翻译分发及制作衍生作品», .«以现有或后续形式媒体技术编入其他作品»]
      { required := [.«注册或使用中提供形成», .«为提供菜鸟服务»] } (reading := .purposeLimited),
    express .provider .permission .user [.«存用复制修订编辑发布展示翻译分发及制作衍生作品», .«以现有或后续形式媒体技术编入其他作品»]
      { required := [.«注册或使用中提供形成»] } (reading := .eitherLicense)]

-- 隐私 · 用户被建议参查并完整阅读适用隐私政策
def paragraph_26189 : Clause :=
  clause 26189 "7.1" "c367fdcdf611c597" [
    express .user .advice .provider [.«参查并完整阅读适用隐私政策»]]
    (needs := ["官网国际隐私政策@ACUE", "服务具体适用隐私政策及个人信息处理条件"])

-- 用户终止 · 下列三条为替代途径
def paragraph_26647 : Clause :=
  clause 26647 "8.1" "b812d18e269d9050" [] (reason := "下列三条为替代途径")

-- 停用 · 依约或可用方式停止使用账号时，用户有权终止协议
def paragraph_26684 : Clause :=
  clause 26684 "8.1.(a)" "c75cb829399a012f" [
    express .user .power .provider [.«终止协议»]
      { required := [.«依约或可用方式停止使用账号»] }] (sources := [26647])

-- 拒绝 · 变更生效前且停止使用账号且明确拒绝变更且书面表示时，用户有权终止协议
def paragraph_26806 : Clause :=
  clause 26806 "8.1.(b)" "9fa17a06945e6410" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用账号», .«明确拒绝变更», .«书面表示»] }] (sources := [26647])

-- 明示 · 明示不愿继续使用且书面表示且符合菜鸟终止条件时，用户有权终止协议
def paragraph_27045 : Clause :=
  clause 27045 "8.1.(c)" "7863f2234d1527f9" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«书面表示», .«符合菜鸟终止条件»] }] (sources := [26647])
    (needs := ["菜鸟终止条件"])

-- 停服 · 法律允许时，平台有权随时因任何理由暂停或终止或促成暂停终止全部或部分服务
def paragraph_27218 : Clause :=
  clause 27218 "8.2" "e7dd38bb69590dc2" [
    express .provider .power .user [.«随时因任何理由暂停或终止或促成暂停终止全部或部分服务»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«事先通知停服»] { required := [.«法律允许»] }]

-- 维护 · 平台可定期或不定期维护
def paragraph_27480 : Clause :=
  clause 27480 "8.3" "ae335120bfff4f01" [
    express .provider .permission .user [.«定期或不定期维护»],
    express .provider .disclaimer .user [.«付费或免费服务因维护中断责任»] { required := [.«维护致合理时间内中断»] },
    express .provider .possibility .user [.«在站点提前公告»] { required := [.«预先发布合理»] }]

-- 违约 · 第八点四所列事由时，平台有权依第十二条通知立即终止协议并要求赔偿损失
def paragraph_27905 : Clause :=
  clause 27905 "8.4" "7a2f0f390aec5427" [
    express .provider .power .user [.«依第十二条通知立即终止协议并要求赔偿损失»]
      { required := [.«第八点四所列事由»] }]
    (needs := ["第十二条"])

-- 违反 · 服务使用中违反法律或违反协议含补充协议时，平台有权依第十二条通知立即终止协议并要求赔偿损失
def paragraph_28104 : Clause :=
  clause 28104 "8.4.(a)" "e713f02bb51ee847" [
    express .provider .power .user [.«依第十二条通知立即终止协议并要求赔偿损失»]
      { alternatives := [.«服务使用中违反法律», .«违反协议含补充协议»] }] (sources := [27905, 3843])

-- 行为 · 欺诈未经授权用他号骗财售假扰序或不当谋利或可能危及服务或他人账号安全时，平台有权依第十二条通知立即终止协议并要求赔偿损失
def paragraph_28283 : Clause :=
  clause 28283 "8.4.(b)" "3bb7545722fd6a55" [
    express .provider .power .user [.«依第十二条通知立即终止协议并要求赔偿损失»]
      { alternatives := [.«欺诈未经授权用他号骗财售假扰序或不当谋利», .«可能危及服务或他人账号安全»] }] (sources := [27905])

-- 滥用 · 滥用服务时，平台有权依第十二条通知立即终止协议并要求赔偿损失
def paragraph_28670 : Clause :=
  clause 28670 "8.4.(c)" "c9fd424e8d810c14" [
    express .provider .power .user [.«依第十二条通知立即终止协议并要求赔偿损失»]
      { required := [.«滥用服务»] }] (sources := [27905])

-- 取消 · 依据第四点四已取消时，平台有权依第十二条通知立即终止协议并要求赔偿损失
def paragraph_28877 : Clause :=
  clause 28877 "8.4.(d)" "ee201f730ee050bd" [
    express .provider .power .user [.«依第十二条通知立即终止协议并要求赔偿损失»]
      { required := [.«依据第四点四已取消»] }] (sources := [27905, 13842])

-- 其他 · 菜鸟认为其他应终止情形时，平台有权依第十二条通知立即终止协议并要求赔偿损失
def paragraph_28967 : Clause :=
  clause 28967 "8.4.(e)" "df68f55c018cfaa9" [
    express .provider .power .user [.«依第十二条通知立即终止协议并要求赔偿损失»]
      { required := [.«菜鸟认为其他应终止情形»] }] (sources := [27905])

-- 认定 · 平台有权自行判定第八点四所列事由
def paragraph_29057 : Clause :=
  clause 29057 "8.5" "8385e3f3b1d5d63d" [
    express .provider .power .user [.«自行判定第八点四所列事由»],
    express .user .duty .provider [.«配合举证并合理解释»] { required := [.«要求解释账号异常»] },
    express .provider .effect .user [.«视为第八点四情形»]
      { required := [.«要求解释账号异常»],
        excluded := [.«配合举证解释»] },
    express .provider .power .user [.«依第八点四终止协议»]
      { required := [.«要求解释账号异常»],
        excluded := [.«配合举证解释»] }] (sources := [27905])

-- 既有 · 协议终止且终止前交易时，平台有权视交易对方意愿决定是否终止交易
def paragraph_29564 : Clause :=
  clause 29564 "8.6" "b935a3a78279fa1a" [
    express .provider .power .user [.«视交易对方意愿决定是否终止交易»] { required := [.«协议终止», .«终止前交易»] },
    express .user .duty .otherUser [.«继续履行协议和交易»] { required := [.«协议终止», .«终止前交易», .«对方愿继续交易»] },
    express .user .liability .otherUser [.«承担额外费用和损失»]
      { required := [.«协议终止», .«终止前交易», .«对方愿继续交易»] }]

-- 存续 · 协议终止时，双方对应的效果为依性质存续含知识产权免责赔偿限责
def paragraph_30069 : Clause :=
  clause 30069 "8.7" "606efbd64250c8e6" [
    express .parties .effect .provider [.«依性质存续含知识产权免责赔偿限责»] { required := [.«协议终止»] },
    express .provider .power .user [.«立即冻结账号», .«暂停或终止含补充条款服务»]
      { required := [.«依第八点四终止»] }] (sources := [27905])

-- 披露 · 协议终止，排除法律明确要求时，平台无须向用户或指定方披露账号内信息
def paragraph_30679 : Clause :=
  clause 30679 "8.7.(i)" "f5a9a0835f14da1b" [
    express .provider .noDuty .user [.«向用户或指定方披露账号内信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明确要求»] }] (sources := [30069])

-- 留存 · 协议终止，排除法律明确另有要求时，平台有权保留提交的各类信息
def paragraph_30825 : Clause :=
  clause 30825 "8.7.(ii)" "ed96592383ea365b" [
    express .provider .power .user [.«保留提交的各类信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明确另有要求»] }] (sources := [30069])

-- 追责 · 协议终止且既往第八点四事由，排除法律明确另有要求时，平台有权追究既往责任
def paragraph_30930 : Clause :=
  clause 30930 "8.7.(iii)" "04d32706a328a3b3" [
    express .provider .power .user [.«追究既往责任»]
      { required := [.«协议终止», .«既往第八点四事由»],
        excluded := [.«法律明确另有要求»] },
    express .provider .power .user [.«在站点或运营的门户公布违约处理及生效文书确认的违法信息»]] (sources := [30069])

-- 现状 · 平台对应的效果为按现状和可用性提供服务
def paragraph_31386 : Clause :=
  clause 31386 "9.1" "a180b3363d4c04ef" [
    express .provider .effect .user [.«按现状和可用性提供服务»],
    express .provider .disclaimer .user [.«服务及所供信息产品材料的明示默示法定保证含权属不侵权适销品质特定用途无恶意代码»]]

-- 保证 · 下列五项不缩减前款一般性
def paragraph_31930 : Clause :=
  clause 31930 "9.2" "a33947bab3186709" [] (sources := [31386]) (reason := "下列五项不缩减前款一般性")

-- 质量 · 平台声明免于承担准确及时充分完整保证
def paragraph_32014 : Clause :=
  clause 32014 "9.2.(i)" "77d7cedbbe1dbd27" [
    express .provider .disclaimer .user [.«准确及时充分完整保证»]] (sources := [31930])

-- 连续 · 平台声明免于承担访问使用运行连续安全无遗漏及修复缺陷保证
def paragraph_32090 : Clause :=
  clause 32090 "9.2.(ii)" "e64fa84ba8aa51f1" [
    express .provider .disclaimer .user [.«访问使用运行连续安全无遗漏及修复缺陷保证»]] (sources := [31930])

-- 满足 · 平台声明免于承担满足需求或无恶意代码保证
def paragraph_32297 : Clause :=
  clause 32297 "9.2.(iii)" "ad80a47884b6ca91" [
    express .provider .disclaimer .user [.«满足需求或无恶意代码保证»]] (sources := [31930])

-- 他权 · 平台声明免于承担使用不侵犯第三方权利保证
def paragraph_32480 : Clause :=
  clause 32480 "9.2.(iv)" "38756c1eed2e60d6" [
    express .provider .disclaimer .user [.«使用不侵犯第三方权利保证»]] (sources := [31930])

-- 地域 · 平台声明免于承担当地适用或可用保证
def paragraph_32567 : Clause :=
  clause 32567 "9.2.(v)" "2da23e4f91d0b98f" [
    express .provider .disclaimer .user [.«当地适用或可用保证»],
    express .user .duty .provider [.«立即停止访问相关内容»] { required := [.«当地法禁止访问»] },
    express .user .duty .provider [.«遵守相应访问限制»] { required := [.«当地法限制访问»] }] (sources := [31930])

-- 安全 · 平台声明免于承担收发信息安全保证
def paragraph_32974 : Clause :=
  clause 32974 "9.3" "e0760d965fb55ce7" [
    express .provider .disclaimer .user [.«收发信息安全保证»],
    express .user .effect .provider [.«接受未授权访问或被向冒充者披露风险»]]

-- 中断 · 网络设备系统电力故障致中断或罢工争议暴动或生产资源短缺致中断或自然灾害战争不可抗力等致中断或政府行为或国内外法院命令致中断或第三方不作为致中断时，平台声明免于承担延迟或未能供服务责任
def paragraph_33450 : Clause :=
  clause 33450 "10.1" "45717c110ebe9046" [
    express .provider .disclaimer .user [.«延迟或未能供服务责任»]
      { alternatives := [.«网络设备系统电力故障致中断», .«罢工争议暴动或生产资源短缺致中断», .«自然灾害战争不可抗力等致中断», .«政府行为或国内外法院命令致中断», .«第三方不作为致中断»] }]

-- 免责 · 法律允许免责且第十点二所列关联损失时，平台声明免于承担任何直接间接特别后果性经济损失即使预知
def paragraph_33912 : Clause :=
  clause 33912 "10.2" "6c8a11138755483e" [
    express .provider .disclaimer .user [.«任何直接间接特别后果性经济损失即使预知»]
      { required := [.«法律允许免责», .«第十点二所列关联损失»] }]

-- 中断 · 法律允许免责时，平台声明免于承担访问使用或不能访问使用含维护故障损失
def paragraph_34230 : Clause :=
  clause 34230 "10.2.(a)" "ac22cb80a74c2f7f" [
    express .provider .disclaimer .user [.«访问使用或不能访问使用含维护故障损失»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 误用 · 法律允许免责时，平台声明免于承担使用或误用损失
def paragraph_34422 : Clause :=
  clause 34422 "10.2.(b)" "3cbe43a19be061b1" [
    express .provider .disclaimer .user [.«使用或误用损失»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 缺陷 · 法律允许免责时，平台声明免于承担服务内容及相关服务缺陷错误不准确致损
def paragraph_34466 : Clause :=
  clause 34466 "10.2.(c)" "e0f9cc04f7788e90" [
    express .provider .disclaimer .user [.«服务内容及相关服务缺陷错误不准确致损»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 遗漏 · 法律允许免责时，平台声明免于承担服务错误或遗漏致损
def paragraph_34592 : Clause :=
  clause 34592 "10.2.(d)" "ee6785032a77ef73" [
    express .provider .disclaimer .user [.«服务错误或遗漏致损»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 拒绝 · 法律允许免责时，平台声明免于承担使用访问或被拒绝访问的损失
def paragraph_34637 : Clause :=
  clause 34637 "10.2.(e)" "a144b60444e321da" [
    express .provider .disclaimer .user [.«使用访问或被拒绝访问的损失»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 故障 · 法律允许免责时，平台声明免于承担系统传输消息中断故障延迟设备问题或恶意代码损失
def paragraph_34712 : Clause :=
  clause 34712 "10.2.(f)" "54c3b82b912e515f" [
    express .provider .disclaimer .user [.«系统传输消息中断故障延迟设备问题或恶意代码损失»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 支出 · 法律允许免责时，平台声明免于承担购买取得产品样品数据或交易及替代行为费用
def paragraph_35096 : Clause :=
  clause 35096 "10.2.(g)" "1455d09705a8886d" [
    express .provider .disclaimer .user [.«购买取得产品样品数据或交易及替代行为费用»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 数据 · 法律允许免责时，平台声明免于承担未经授权存改传数据致损
def paragraph_35268 : Clause :=
  clause 35268 "10.2.(h)" "b733728c262d3a8c" [
    express .provider .disclaimer .user [.«未经授权存改传数据致损»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 材料 · 法律允许免责时，平台声明免于承担经由服务或使用信赖服务内容而获服务产品软件材料致损
def paragraph_35332 : Clause :=
  clause 35332 "10.2.(i)" "4b0f956446c133fe" [
    express .provider .disclaimer .user [.«经由服务或使用信赖服务内容而获服务产品软件材料致损»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 第三方 · 法律允许免责时，平台声明免于承担第三方通过服务陈述行动致损
def paragraph_35537 : Clause :=
  clause 35537 "10.2.(j)" "2a536783a4d20376" [
    express .provider .disclaimer .user [.«第三方通过服务陈述行动致损»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 兜底 · 法律允许免责时，平台声明免于承担服务相关其他事项含疏忽致损
def paragraph_35624 : Clause :=
  clause 35624 "10.2.(k)" "a36279bdcb3e42c2" [
    express .provider .disclaimer .user [.«服务相关其他事项含疏忽致损»]
      { required := [.«法律允许免责»] }] (sources := [33912])

-- 转载 · 分享信息或个人资料时，用户承担的责任为自担被非法复制转发修改使用风险
def paragraph_35712 : Clause :=
  clause 35712 "10.3" "ed51153b5e283677" [
    express .user .liability .provider [.«自担被非法复制转发修改使用风险»] { required := [.«分享信息或个人资料»] },
    express .provider .disclaimer .user [.«上述信息被滥用责任»] { required := [.«分享信息或个人资料»] }]

-- 风险 · 用户承担的责任为自担使用风险所致全部损失含他人威胁诽谤匿名等
def paragraph_36150 : Clause :=
  clause 36150 "10.4" "5c944b42d81b6f9d" [
    express .user .liability .provider [.«自担使用风险所致全部损失含他人威胁诽谤匿名等»]]

-- 赔偿 · 第十点五直接或间接关联时，用户应足额赔偿菜鸟并使免于全部损失费用损害罚金
def paragraph_36537 : Clause :=
  clause 36537 "10.5" "af5d51e4462886ef" [
    express .user .duty .provider [.«足额赔偿菜鸟并使免于全部损失费用损害罚金»] { required := [.«第十点五直接或间接关联»] }]

-- 访问 · 用户访问使用相关或他人经用户账号使用相关时，用户应足额赔偿菜鸟并使免于全部损失费用损害罚金
def paragraph_36833 : Clause :=
  clause 36833 "10.5.(a)" "63aa2d821ea7da42" [
    express .user .duty .provider [.«足额赔偿菜鸟并使免于全部损失费用损害罚金»]
      { alternatives := [.«用户访问使用相关», .«他人经用户账号使用相关»] }] (sources := [36537])

-- 组织 · 可访问管理员账号且组织成员服务相关作为或不作为引起或关联时，用户应足额赔偿菜鸟并使免于全部损失费用损害罚金
def paragraph_37068 : Clause :=
  clause 37068 "10.5.(b)" "c6b3310992f89f9b" [
    express .user .duty .provider [.«足额赔偿菜鸟并使免于全部损失费用损害罚金»]
      { required := [.«可访问管理员账号», .«组织成员服务相关作为或不作为引起或关联»] }] (sources := [36537])

-- 违约 · 本人违反任何条款相关或可经该账号使用的他方违约相关时，用户应足额赔偿菜鸟并使免于全部损失费用损害罚金
def paragraph_37226 : Clause :=
  clause 37226 "10.5.(c)" "4fb15c2cdf1a61c5" [
    express .user .duty .provider [.«足额赔偿菜鸟并使免于全部损失费用损害罚金»]
      { alternatives := [.«本人违反任何条款相关», .«可经该账号使用的他方违约相关»] }] (sources := [36537])

-- 变更 · 平台有权不时修改本协议及补充协议
def paragraph_37525 : Clause :=
  clause 37525 "11.1" "31717333f9ff76ad" [
    express .provider .power .user [.«不时修改本协议及补充协议»],
    express .provider .duty .user [.«站点或适用服务公布»] { required := [.«变更协议或补充协议»] },
    express .user .duty .provider [.«定期查看协议»],
    express .user .effect .provider [.«充分理解接受修订»] { required := [.«修订后继续使用任何部分»] },
    express .user .permission .provider [.«拒绝使用服务»] { required := [.«不同意变更»] }]

-- 通知 · 平台可使用一种或多种方式通知
def paragraph_38488 : Clause :=
  clause 38488 "12.1" "02b523db65666a79" [
    express .provider .permission .user [.«使用一种或多种方式通知»],
    express .user .advice .provider [.«及时关注通知»]]

-- 联系 · 平台可依所给邮箱电话地址等联系
def paragraph_38800 : Clause :=
  clause 38800 "12.1.1" "30418ac09b618681" [
    express .provider .permission .user [.«依所给邮箱电话地址等联系»],
    express .user .duty .provider [.«确保联系信息准确真实有效», .«保持可联系»],
    express .user .duty .provider [.«及时更新»] { required := [.«联系方式变更»] },
    express .user .liability .provider [.«自担因此未达迟达责任»]
      { required := [.«不准无效不全导致未达迟达»] }] (sources := [38488])

-- 账号 · 平台对应的效果为账号含子账号可收站内系统弹窗即时消息
def paragraph_39464 : Clause :=
  clause 39464 "12.1.2" "0a83c81bf5c90c84" [
    express .provider .effect .user [.«账号含子账号可收站内系统弹窗即时消息»]] (sources := [38488])

-- 送达 · 电子通知交付时视为送达，不自行等同发出
def paragraph_39650 : Clause :=
  clause 39650 "12.2" "d61606d68af7d63e" [
    express .provider .effect .user [.«视为送达»] { required := [.«电子书面通知», .«电子通知已交付»] },
    express .provider .effect .user [.«交邮后第五自然日视为送达»]
      { required := [.«纸质通知», .«按提供地址交邮»] }] (sources := [38488, 38800, 39464])

-- 贿赂 · 向菜鸟或关联方员工顾问提供利益，超通常商务范围或超法律许可时，平台对应的效果为视为商业贿赂
def paragraph_40217 : Clause :=
  clause 40217 "13.1" "b67d2ce21bda2c8d" [
    express .provider .effect .user [.«视为商业贿赂»]
      { required := [.«向菜鸟或关联方员工顾问提供利益»],
        alternatives := [.«超通常商务范围», .«超法律许可»] },
    express .provider .power .user [.«立即终止本协议及与用户或其单位其他协议»] { required := [.«商业贿赂»] },
    express .user .duty .provider [.«全赔含菜鸟与关联方相关损失费用罚金»] { required := [.«商业贿赂»] }]

-- 适法 · 双方对应的效果为协议及使用适用使用地法且排除冲突法原则
def paragraph_41038 : Clause :=
  clause 41038 "14.1" "922f14b43e1eb7a7" [
    express .parties .effect .provider [.«协议及使用适用使用地法且排除冲突法原则»]]

-- 仲裁 · 协议相关争议含非合同义务时，双方应提交仲裁终局解决
def paragraph_41267 : Clause :=
  clause 41267 "14.2" "dbba5d27c3862c95" [
    express .parties .duty .provider [.«提交仲裁终局解决»] { required := [.«协议相关争议含非合同义务»] }]

-- 仲裁地 · 依本协议仲裁时，双方对应的效果为香港为仲裁地且由港仲依届时规则管理
def paragraph_41613 : Clause :=
  clause 41613 "14.2.1" "407e1d61df6c7a2d" [
    express .parties .effect .provider [.«香港为仲裁地且由港仲依届时规则管理»]
      { required := [.«依本协议仲裁»] }] (sources := [41267])
    (needs := ["届时HKIAC机构仲裁规则"])

-- 仲裁法 · 双方对应的效果为仲裁条款适用香港法
def paragraph_41841 : Clause :=
  clause 41841 "14.2.2" "706a8ca6fe67fa73" [
    express .parties .effect .provider [.«仲裁条款适用香港法»]] (sources := [41267])

-- 语言 · 依本协议仲裁时，双方对应的效果为仲裁用英语
def paragraph_41907 : Clause :=
  clause 41907 "14.2.3" "79d0527754ae5b72" [
    express .parties .effect .provider [.«仲裁用英语»] { required := [.«依本协议仲裁»] }] (sources := [41267])

-- 裁决 · 已有仲裁裁决时，双方对应的效果为裁决终局有约束力
def paragraph_41982 : Clause :=
  clause 41982 "14.2.4" "4e498b532bf8b0f1" [
    express .parties .effect .provider [.«裁决终局有约束力»]
      { required := [.«已有仲裁裁决»] }] (sources := [41267])

-- 执行 · 已有仲裁裁决时，双方可在有当事人或资产管辖权法院登记执行裁决
def paragraph_42081 : Clause :=
  clause 42081 "14.2.5" "0c70f31821e69f32" [
    express .parties .permission .provider [.«在有当事人或资产管辖权法院登记执行裁决»] { required := [.«已有仲裁裁决»] },
    express .parties .effect .provider [.«无条件不可撤销接受有权法院管辖并放弃执行抗辩»]
      { required := [.«为执行裁决»] }] (sources := [41267])

-- 分割 · 条款无效或不可执行时，双方对应的效果为可分离且其余有效
def paragraph_42479 : Clause :=
  clause 42479 "14.3" "bb205c082805df7a" [
    express .parties .effect .provider [.«可分离且其余有效»] { required := [.«条款无效或不可执行»] }]

-- 让与 · 排除菜鸟事先书面同意时，用户不得转让合同权利
def paragraph_42659 : Clause :=
  clause 42659 "14.4" "6251c540f2fa67f6" [
    express .user .ban .provider [.«转让合同权利»] { excluded := [.«菜鸟事先书面同意»] },
    express .provider .power .user [.«自行向第三方让与全部权利义务»],
    express .parties .effect .provider [.«约束双方及菜鸟继受人受让人»],
    express .user .effect .provider [.«名称组织变更或合并后仍受约束»]]

-- 保留 · 平台对应的效果为未行使或迟延不放弃不影响强制执行
def paragraph_43267 : Clause :=
  clause 43267 "14.5" "2d369ca4e4d3216d" [
    express .provider .effect .user [.«未行使或迟延不放弃不影响强制执行»],
    express .provider .effect .user [.«单次放弃不及其他或后续同类违约»]]

-- 语言 · 同一协议多语冲突时，双方适用顺序为英文版优先
def paragraph_43662 : Clause :=
  clause 43662 "14.6" "af06aecb4fd336d7" [
    express .parties .priority .provider [.«英文版优先»]
      { required := [.«同一协议多语冲突»] }
      (takesPriority := ["其他语言版本"])]
    (needs := ["其他语言版本"])

-- 联系 · 用户可通过客服或邮件联系菜鸟
def paragraph_43834 : Clause :=
  clause 43834 "15.1" "253815bd0c86cb0d" [
    express .user .permission .provider [.«通过客服或邮件联系菜鸟»]]

-- 邮箱 · 指列示的法律与合规部门邮箱
def paragraph_43968 : Clause :=
  clause 43968 "15.1@43968" "13f1b0a05051dfa3" [] (sources := [43834]) (reason := "指列示的法律与合规部门邮箱")

def agreement : Agreement where
  version := "alibaba-cainiao-terms-us-a4856d6c7899af78"
  operator := "Cainiao Smart Logistics Network (Hong Kong) Limited 或依所用服务确定的关联方"
  clauses := [
    paragraph_34, paragraph_65, paragraph_135, paragraph_589,
    paragraph_1565, paragraph_1835, paragraph_1873, paragraph_2023,
    paragraph_2304, paragraph_2353, paragraph_3026, paragraph_3126,
    paragraph_3480, paragraph_3843, paragraph_4606, paragraph_4998,
    paragraph_6058, paragraph_6411, paragraph_7489, paragraph_8583,
    paragraph_9191, paragraph_9799, paragraph_10258, paragraph_11018,
    paragraph_11571, paragraph_12687, paragraph_13842, paragraph_14212,
    paragraph_14343, paragraph_14494, paragraph_15213, paragraph_15904,
    paragraph_16696, paragraph_17229, paragraph_17687, paragraph_17864,
    paragraph_18140, paragraph_18278, paragraph_18478, paragraph_18550,
    paragraph_18705, paragraph_19040, paragraph_19222, paragraph_19291,
    paragraph_19479, paragraph_19817, paragraph_19945, paragraph_20177,
    paragraph_20396, paragraph_20600, paragraph_20747, paragraph_20832,
    paragraph_21238, paragraph_21334, paragraph_21465, paragraph_21575,
    paragraph_21733, paragraph_21879, paragraph_22171, paragraph_22390,
    paragraph_23837, paragraph_25031, paragraph_25378, paragraph_26189,
    paragraph_26647, paragraph_26684, paragraph_26806, paragraph_27045,
    paragraph_27218, paragraph_27480, paragraph_27905, paragraph_28104,
    paragraph_28283, paragraph_28670, paragraph_28877, paragraph_28967,
    paragraph_29057, paragraph_29564, paragraph_30069, paragraph_30679,
    paragraph_30825, paragraph_30930, paragraph_31386, paragraph_31930,
    paragraph_32014, paragraph_32090, paragraph_32297, paragraph_32480,
    paragraph_32567, paragraph_32974, paragraph_33450, paragraph_33912,
    paragraph_34230, paragraph_34422, paragraph_34466, paragraph_34592,
    paragraph_34637, paragraph_34712, paragraph_35096, paragraph_35268,
    paragraph_35332, paragraph_35537, paragraph_35624, paragraph_35712,
    paragraph_36150, paragraph_36537, paragraph_36833, paragraph_37068,
    paragraph_37226, paragraph_37525, paragraph_38488, paragraph_38800,
    paragraph_39464, paragraph_39650, paragraph_40217, paragraph_41038,
    paragraph_41267, paragraph_41613, paragraph_41841, paragraph_41907,
    paragraph_41982, paragraph_42081, paragraph_42479, paragraph_42659,
    paragraph_43267, paragraph_43662, paragraph_43834, paragraph_43968]

end Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c
