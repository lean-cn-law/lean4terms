import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliyunDrive.CN.Services.Observed20261219Hff0f6fac

open Lean4Terms.Agreements

-- 欢迎 · 指向云盘服务
def paragraph_19 : Clause :=
  clause 19 "@19" "cbe08f49dfb0346a" [] (reason := "指向云盘服务")

-- 审阅 · 使用前时，用户应阅读遵守协议及隐私政策、重点阅读限责免责争议及法律条款
def paragraph_31 : Clause :=
  clause 31 "@31" "b8c1737df90a5faa" [
    express .user .duty .provider [.«阅读遵守协议及隐私政策», .«重点阅读限责免责争议及法律条款»] { required := [.«使用前»] },
    express .provider .possibility .user [.«以粗体标识限责免责»]] (needs := ["阿里云盘隐私权政策"])

-- 效力 · 依提示填写阅读同意并完成注册或以其他允许方式实际使用时，用户对应的效果为视为已阅读理解接受且协议生效
def paragraph_163 : Clause :=
  clause 163 "@163" "5b84d496e65da5d4" [
    express .user .effect .provider [.«视为已阅读理解接受且协议生效»]
      { alternatives := [.«依提示填写阅读同意并完成注册», .«以其他允许方式实际使用»] },
    express .user .duty .provider [.«遵守协议»],
    express .user .ban .provider [.«以未阅读或未获解答主张无效或撤销»] { required := [.«已接受本协议»] },
    express .user .advice .provider [.«由法定监护人陪同阅读判断»] { excluded := [.«完全民事行为能力»] }]

-- 缔约 · 双方对应的效果为短趣公司与个人用户缔约
def paragraph_390 : Clause :=
  clause 390 "@390" "7b9410a101da5ace" [
    express .parties .effect .provider [.«短趣公司与个人用户缔约»]]

-- 构成 · 双方对应的效果为已发和将发规则均不可分且同等效力
def paragraph_511 : Clause :=
  clause 511 "2.1" "87906949bb31df37" [
    express .parties .effect .provider [.«已发和将发规则均不可分且同等效力»]] (needs := ["阿里云盘系列规则"])

-- 修订 · 平台有权按需制定修改协议及规则
def paragraph_609 : Clause :=
  clause 609 "2.2" "25b82e31d643413b" [
    express .provider .power .user [.«按需制定修改协议及规则»],
    express .provider .duty .user [.«在云盘官网公告»] { required := [.«协议或规则变更»] },
    express .user .advice .provider [.«自行备份重要数据后停用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«接受修订»] { required := [.«变更后继续使用»] }]

-- 空间 · 平台对应的效果为提供存储同步管理分享、不自行上传下载复制分享提供或修改编辑内容
def paragraph_740 : Clause :=
  clause 740 "3.1" "5fff064eb500c05b" [
    express .provider .effect .user [.«提供存储同步管理分享», .«不自行上传下载复制分享提供或修改编辑内容»],
    express .provider .possibility .user [.«优化修改»]
      { alternatives := [.«用户需求变化», .«版本不同», .«单方判断»] },
    express .provider .possibility .user [.«暂停功能进行维护»] { required := [.«产品维护»] }]

-- 终端 · 平台对应的效果为服务含各终端及集成于关联方的云盘服务、本协议自动适用于全部版本
def paragraph_903 : Clause :=
  clause 903 "3.2" "87a6e28f88a6c42d" [
    express .provider .effect .user [.«服务含各终端及集成于关联方的云盘服务», .«本协议自动适用于全部版本»],
    express .user .permission .provider [.«同一账号使用其他形式»]
      { required := [.«已注册使用任一形式»] }]
    (needs := ["集成服务自身条款"])

-- 许可 · 依协议隐私政策及适用规则时，用户可不可转让非独占使用软件及元素
def paragraph_1080 : Clause :=
  clause 1080 "3.3" "63af16ca9d9f43c6" [
    express .user .permission .provider [.«不可转让非独占使用软件及元素»] { required := [.«依协议隐私政策及适用规则»] },
    express .user .permission .provider [.«制作一个软件副本»] { required := [.«仅作备份»] },
    express .user .duty .provider [.«在备份中保留全部著作权信息»] { required := [.«制作备份»] },
    express .provider .effect .user [.«保留全部未明示授权权利»],
    express .user .duty .provider [.«另取书面许可»] { required := [.«拟行使未明示授权权利»] },
    express .provider .effect .user [.«不构成放弃权利»]
      { required := [.«未行使权利»] }]
    (needs := ["阿里云盘隐私政策", "其他适用规则"])

-- 调整 · 平台有权自行变更升级修改转移全部或部分服务及软件
def paragraph_1276 : Clause :=
  clause 1276 "3.4" "12e19f5d30ad5214" [
    express .provider .power .user [.«自行变更升级修改转移全部或部分服务及软件»],
    express .provider .duty .user [.«在云盘官网公告»] { required := [.«调整服务功能或软件»] }]

-- 资格 · 完成注册或其他允许方式实际使用时，用户应具有完全民事权利能力及相应行为能力的自然人资格
def paragraph_1366 : Clause :=
  clause 1366 "4.1" "12abf4a7b1aaa5c8" [
    express .user .duty .provider [.«具有完全民事权利能力及相应行为能力的自然人资格»]
      { alternatives := [.«完成注册», .«其他允许方式实际使用»] },
    express .user .duty .provider [.«使用前取得监护人同意»] { excluded := [.«具备上述主体资格»] }]

-- 目的 · 用户应仅为个人目的使用
def paragraph_1472 : Clause :=
  clause 1472 "4.2" "8890c01d44d734d0" [
    express .user .duty .provider [.«仅为个人目的使用»],
    express .user .ban .provider [.«代表组织等主体注册或使用»]]

-- 注册 · 注册云盘时，用户应提交真实准确身份及相关信息、阅读并勾选云盘协议及隐私政策
def paragraph_1526 : Clause :=
  clause 1526 "4.3" "de417c6261d16e81" [
    express .user .duty .provider [.«提交真实准确身份及相关信息», .«阅读并勾选云盘协议及隐私政策»] { required := [.«注册云盘»] },
    express .provider .effect .user [.«自动分配云盘账号», .«短趣拥有账号所有权»] { required := [.«云盘注册完成»] },
    express .user .permission .provider [.«仅取得云盘账号使用权»]
      { required := [.«云盘注册完成»] }]
    (needs := ["阿里云盘隐私权政策"])

-- 资料 · 用户可设置昵称头像等资料
def paragraph_1648 : Clause :=
  clause 1648 "4.4" "0d74057959221e73" [
    express .user .permission .provider [.«设置昵称头像等资料»],
    express .user .ban .provider [.«设置违法不良信息», .«冒用身份注册», .«以可能引起误认方式设置信息», .«使用可能侵权的昵称头像»],
    express .user .ban .provider [.«代他人注册»] { excluded := [.«获许可»] }]

-- 限制 · 用户不得超过设备数量限制、出借云盘账号、转让云盘账号供他人使用
def paragraph_1796 : Clause :=
  clause 1796 "4.5" "f8ab96967fdc0b71" [
    express .user .ban .provider [.«超过设备数量限制», .«出借云盘账号», .«转让云盘账号供他人使用»],
    express .user .effect .provider [.«仅初始注册人享有使用权»],
    express .provider .power .user [.«冻结或收回账号»] { required := [.«违反本条账号使用限制»] },
    express .user .liability .provider [.«承担因此损失»]
      { required := [.«违反本条账号使用限制»] }]
    (needs := ["设备数量限制"])

-- 身份 · 云盘注册成功时，平台应以身份要素识别并提供授权登录分享找回等
def paragraph_1917 : Clause :=
  clause 1917 "4.6" "185f27c830e3dad5" [
    express .provider .duty .user [.«以身份要素识别并提供授权登录分享找回等»] { required := [.«云盘注册成功»] },
    express .provider .possibility .user [.«依设备服务习惯采用不同验证»],
    express .user .duty .provider [.«保管终端账号密码等»],
    express .user .liability .provider [.«承担一切相关活动责任»] { required := [.«使用账号密码或身份信息进行活动»] },
    express .user .duty .provider [.«立即通知»] { alternatives := [.«密码或账户未经授权使用», .«发生其他安全问题»] },
    express .provider .disclaimer .user [.«未授权使用或安全问题直接间接损害»]
      { required := [.«未授权使用或安全问题致损»],
        excluded := [.«法律另有规定»] },
    express .user .ban .provider [.«转让赠与继承账号密码»] { excluded := [.«账户相关财产权益», .«法律规定», .«司法裁定»] },
    express .user .ban .provider [.«转让赠与继承账号密码»] { excluded := [.«账户相关财产权益», .«云盘同意»] }]

-- 空间限制 · 通知分支比限制分支多出不符规则情形
def paragraph_2317 : Clause :=
  clause 2317 "4.7" "925ecf6622ebd030" [
    express .user .duty .provider [.«遵守期限及文件与大小等使用规则»],
    express .provider .duty .user [.«弹窗站内信等通知»] { alternatives := [.«期限到期», .«使用超容», .«已不符合规则»] },
    express .provider .power .user [.«限制浏览播放传输分享或冻结»]
      { alternatives := [.«超期使用», .«使用超容»] }]
    (needs := ["云盘使用及存储规则"])

-- 调整容量 · 基于业务发展需要时，平台有权调整免费或收费容量
def paragraph_2520 : Clause :=
  clause 2520 "4.8" "0f6c5b6ee791cb2a" [
    express .provider .power .user [.«调整免费或收费容量»] { required := [.«基于业务发展需要»] },
    express .provider .ban .user [.«因容量调整强删既有超额数据»] { required := [.«云盘调整容量», .«已有数据超调整后容量»] }]

-- 闲置 · 超过一年按登录和服务任一、两项均无、或第二项从未使用分别读。终止事由与超月未依规申请分开
def paragraph_2606 : Clause :=
  clause 2606 "4.9" "c774c018cfe7334f" [
    express .provider .duty .user [.«依约发送闲置通知»]
      { required := [.«免费云盘服务»],
        alternatives := [.«云盘超一年未登录», .«超一年未用任何云盘服务»] } (reading := .separateIdle),
    express .provider .power .user [.«暂时冻结云盘服务»]
      { required := [.«免费云盘服务»],
        alternatives := [.«云盘超一年未登录», .«超一年未用任何云盘服务»] } (reading := .separateIdle),
    express .provider .duty .user [.«依约发送闲置通知»]
      { required := [.«免费云盘服务», .«云盘超一年未登录», .«超一年未用任何云盘服务»] } (reading := .jointIdle),
    express .provider .power .user [.«暂时冻结云盘服务»]
      { required := [.«免费云盘服务», .«云盘超一年未登录», .«超一年未用任何云盘服务»] } (reading := .jointIdle),
    express .provider .duty .user [.«依约发送闲置通知»]
      { required := [.«免费云盘服务»],
        alternatives := [.«云盘超一年未登录», .«从未使用过云盘服务»] } (reading := .neverUsed),
    express .provider .power .user [.«暂时冻结云盘服务»]
      { required := [.«免费云盘服务»],
        alternatives := [.«云盘超一年未登录», .«从未使用过云盘服务»] } (reading := .neverUsed),
    express .provider .duty .user [.«免费延长一个月备份»] { required := [.«免费云盘服务», .«已依闲置条款冻结», .«有已存文件»] },
    express .user .permission .provider [.«恢复使用免费服务»]
      { required := [.«免费云盘服务», .«已依闲置条款冻结», .«冻结后一个月内», .«登录云盘», .«进入云盘服务界面», .«依指定方式申请解冻»] },
    express .provider .power .user [.«回收存储容量»] { required := [.«免费云盘服务», .«符合相关终止条件»] },
    express .provider .power .user [.«回收存储容量»]
      { required := [.«免费云盘服务», .«冻结超过一个月»],
        excluded := [.«依指定方式申请解冻»] },
    express .provider .effect .user [.«文件丢失与数据清空»]
      { required := [.«实际回收存储容量»] }]
    (needs := ["本协议相关终止条件", "约定通知方式"])

-- 退出 · 拟注销云盘或拟停止使用云盘时，用户应事先处理数据并确保账号安全
def paragraph_2901 : Clause :=
  clause 2901 "4.10" "51c80575e66dbaa5" [
    express .user .duty .provider [.«事先处理数据并确保账号安全»] { alternatives := [.«拟注销云盘», .«拟停止使用云盘»] }]

-- 自负 · 用户承担的责任为承担全部使用行为及结果、承担他人不当行为信息风险
def paragraph_2960 : Clause :=
  clause 2960 "5.1" "5e2d3f1a7d9bd500" [
    express .user .liability .provider [.«承担全部使用行为及结果», .«承担他人不当行为信息风险»],
    express .user .duty .provider [.«自行判断及行动»]]

-- 用途 · 排除另有说明时，用户不得商业使用
def paragraph_3077 : Clause :=
  clause 3077 "5.2" "552f538403a4954e" [
    express .user .ban .provider [.«商业使用»] { excluded := [.«另有说明»] }]

-- 标准 · 用户应遵守期限容量速度收费等规则
def paragraph_3107 : Clause :=
  clause 3107 "5.3" "112282e1a4be67ac" [
    express .user .duty .provider [.«遵守期限容量速度收费等规则»]] (needs := ["服务使用规则"])

-- 总则 · 用户不得利用云盘违法或不当活动
def paragraph_3165 : Clause :=
  clause 3165 "5.4" "c370f8cb920a6ac8" [
    express .user .ban .provider [.«利用云盘违法或不当活动»]]

-- 内容 · 以下列举适用于制作、上传、传送、存储、下载和分享
def paragraph_3204 : Clause :=
  clause 3204 "5.4.1" "a52440c569ad5069" [] (sources := [3165]) (reason := "以下列举适用于制作、上传、传送、存储、下载和分享")

-- 宪法 · 用户不得反对宪法基本原则的信息
def paragraph_3240 : Clause :=
  clause 3240 "5.4.1.(a)" "5a5ced2ad6e0cff8" [
    express .user .ban .provider [.«反对宪法基本原则的信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 安全 · 用户不得危害国家安全泄密颠覆分裂信息
def paragraph_3259 : Clause :=
  clause 3259 "5.4.1.(b)" "651bb4badd90f7ed" [
    express .user .ban .provider [.«危害国家安全泄密颠覆分裂信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 荣誉 · 用户不得损害国家荣誉和利益的信息
def paragraph_3293 : Clause :=
  clause 3293 "5.4.1.(c)" "d95edd3fd46f7299" [
    express .user .ban .provider [.«损害国家荣誉和利益的信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_3309 : Clause :=
  clause 3309 "5.4.1.(d)" "4255c7de01cc895c" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教迷信信息
def paragraph_3334 : Clause :=
  clause 3334 "5.4.1.(e)" "da440d93ce0ffd81" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 秩序 · 用户不得谣言扰序破坏稳定信息
def paragraph_3359 : Clause :=
  clause 3359 "5.4.1.(f)" "e7ad43fc80e803d1" [
    express .user .ban .provider [.«谣言扰序破坏稳定信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 违法 · 用户不得淫秽赌博暴力恐怖或教唆犯罪信息
def paragraph_3384 : Clause :=
  clause 3384 "5.4.1.(g)" "03e041c49cae5f37" [
    express .user .ban .provider [.«淫秽赌博暴力恐怖或教唆犯罪信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 名誉 · 用户不得丑化侮辱诽谤侵害名誉肖像等信息
def paragraph_3414 : Clause :=
  clause 3414 "5.4.1.(h)" "f06b15473edfea8d" [
    express .user .ban .provider [.«丑化侮辱诽谤侵害名誉肖像等信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 其他侵害 · 用户不得虚假诈骗有害隐私骚扰粗俗等信息
def paragraph_3449 : Clause :=
  clause 3449 "5.4.1.(i)" "178de9434917d851" [
    express .user .ban .provider [.«虚假诈骗有害隐私骚扰粗俗等信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 限制 · 用户不得中国或所在国有效规范限制禁止信息
def paragraph_3504 : Clause :=
  clause 3504 "5.4.1.(j)" "c9d9a12dba65eef1" [
    express .user .ban .provider [.«中国或所在国有效规范限制禁止信息»] (ways := [.make, .upload, .transmit, .store, .download, .share])] (sources := [3204])

-- 身份 · 用户不得冒充或虚称与人或机构有关
def paragraph_3565 : Clause :=
  clause 3565 "5.4.2" "e4501d84d8cf89cf" [
    express .user .ban .provider [.«冒充或虚称与人或机构有关»],
    express .user .ban .provider [.«获取他人的云盘访问权»]
      { excluded := [.«他人授权», .«明确同意»] }] (sources := [3165])

-- 凭据 · 用户不得索取获取滥用他人验证凭据
def paragraph_3639 : Clause :=
  clause 3639 "5.4.3" "3045736958760f52" [
    express .user .ban .provider [.«索取获取滥用他人验证凭据»],
    express .user .ban .provider [.«向他人泄露用户信息»] { excluded := [.«原始用户同意»] }] (sources := [3165])

-- 来源 · 用户不得操控识别资料使误认平台或关联方传送
def paragraph_3714 : Clause :=
  clause 3714 "5.4.4" "4ef3355f42515aa0" [
    express .user .ban .provider [.«操控识别资料使误认平台或关联方传送»]] (sources := [3165])

-- 资料 · 依法或约定等知悉时，用户不得上传传播分享下载无权传送资料
def paragraph_3763 : Clause :=
  clause 3763 "5.4.5" "e605b2d2abaf2c02" [
    express .user .ban .provider [.«上传传播分享下载无权传送资料»]
      { required := [.«依法或约定等知悉»] }] (sources := [3165])

-- 权利 · 用户不得直接或处理权利声明后上传传播分享下载涉嫌侵权内容
def paragraph_3847 : Clause :=
  clause 3847 "5.4.6" "c48f3074ac918409" [
    express .user .ban .provider [.«直接或处理权利声明后上传传播分享下载涉嫌侵权内容»]] (sources := [3165])

-- 运行 · 用户不得妨碍平台运行及系统安全、过量消耗计算存储与网络资源、妨害数据安全和系统更新、恶意规避认证保护或抵抗安全管理
def paragraph_3952 : Clause :=
  clause 3952 "5.4.7" "44c4f16738d7b50e" [
    express .user .ban .provider [.«妨碍平台运行及系统安全», .«过量消耗计算存储与网络资源», .«妨害数据安全和系统更新», .«恶意规避认证保护或抵抗安全管理»]] (sources := [3165])

-- 变动 · 用户不得篡改指令数据改变功能效果、运营或公开传播相关软件方法
def paragraph_4270 : Clause :=
  clause 4270 "5.4.8" "8b7654690f790de5" [
    express .user .ban .provider [.«篡改指令数据改变功能效果», .«运营或公开传播相关软件方法»]] (sources := [3165])

-- 第三方 · 用户不得通过非官方且未授权工具登录使用或代理身份凭据、制作发布传播该类工具
def paragraph_4359 : Clause :=
  clause 4359 "5.4.9" "a2cd56e28a68d893" [
    express .user .ban .provider [.«通过非官方且未授权工具登录使用或代理身份凭据», .«制作发布传播该类工具»]] (sources := [3165])

-- 跟踪 · 用户不得跟踪查看操作他人访问使用行为
def paragraph_4445 : Clause :=
  clause 4445 "5.4.10" "47264a9655890728" [
    express .user .ban .provider [.«跟踪查看操作他人访问使用行为»] (ways := [.direct, .authorize, .useSoftware])] (sources := [3165])

-- 公开地址 · 通过第三方软件或技术手段时，用户不得获取并公开传播下载地址使他人据以下载
def paragraph_4502 : Clause :=
  clause 4502 "5.4.11" "bdbda0466581081b" [
    express .user .ban .provider [.«获取并公开传播下载地址使他人据以下载»]
      { required := [.«通过第三方软件或技术手段»] }] (sources := [3165])

-- 下载 · 禁止的下载渠道是否也受未经许可的技术手段限制分别读
def paragraph_4580 : Clause :=
  clause 4580 "5.4.12" "6a8664b9020fc7c6" [
    express .user .ban .provider [.«获取文件下载地址»] { required := [.«使用未经许可技术手段»] },
    express .user .ban .provider [.«在非官方且未经授权客户端进行文件下载»] (reading := .separateDownload),
    express .user .ban .provider [.«在非官方且未经授权客户端进行文件下载»]
      { required := [.«使用未经许可技术手段»] } (reading := .commonMethod)] (sources := [3165])

-- 底线 · 用户不得违反七条底线
def paragraph_4691 : Clause :=
  clause 4691 "5.4.13" "bcf2a8b0eead824f" [
    express .user .ban .provider [.«违反七条底线»]] (sources := [3165])

-- 规范 · 用户不得违反中国法令政策规范
def paragraph_4757 : Clause :=
  clause 4757 "5.4.14" "478c06428da4d382" [
    express .user .ban .provider [.«违反中国法令政策规范»]] (sources := [3165])

-- 核查 · 平台不得非法或未经授权访问使用改变披露用户文件
def paragraph_4794 : Clause :=
  clause 4794 "5.5" "7b034d424928d947" [
    express .provider .ban .user [.«非法或未经授权访问使用改变披露用户文件»],
    express .provider .power .user [.«主动或依举报审查监督»] { required := [.«依法规监管文件», .«经云盘传输或分享»] },
    express .provider .power .user [.«独立判断并立即终止部分或全部服务»] { required := [.«使用不符合协议»] },
    express .provider .noDuty .user [.«事先通知»] { required := [.«使用不符合协议»] },
    express .provider .possibility .user [.«系统记录用于举证»] { required := [.«传播所列违法信息»] },
    express .user .liability .provider [.«承担全部责任»] { required := [.«上传传播违规内容致第三方索赔或损害»] }]

-- 举报 · 本页止于第十五条，第十六条指引未核定，另有产品举报功能
def paragraph_5088 : Clause :=
  clause 5088 "5.6" "4039e66c044d1ec6" [
    express .user .permission .provider [.«使用举报功能或按所引第十六条举报»]
      { required := [.«非利益相关方», .«认为存在所列违规内容»] }]
    (needs := ["正文所引第十六条"])

-- 分类 · 平台对应的效果为分为免费和会员增值、不因当前免费放弃收费权
def paragraph_5176 : Clause :=
  clause 5176 "6.1" "96b7f131ba4bb53f" [
    express .provider .effect .user [.«分为免费和会员增值», .«不因当前免费放弃收费权»]]

-- 会员 · 用户可购买增值服务、到指定页面取消收费服务
def paragraph_5236 : Clause :=
  clause 5236 "6.2" "d50d27975d42dad8" [
    express .user .permission .provider [.«购买增值服务», .«到指定页面取消收费服务»],
    express .provider .possibility .user [.«空间文件数传输等不同»],
    express .provider .duty .user [.«依页面展示标准方式权益»],
    express .user .advice .provider [.«充分阅读并理解收费内容»] { required := [.«拟使用收费服务»] },
    express .user .effect .provider [.«仅可使用免费服务»] { required := [.«取消收费服务成功»] },
    express .user .duty .provider [.«自行依规处理超额内容»] { required := [.«取消收费服务成功», .«使用超容»] },
    express .user .liability .provider [.«自负损失»]
      { required := [.«取消收费服务成功», .«未依规处理超额内容致损»] }]
    (needs := ["云盘增值服务页面"])

-- 收费变化 · 平台可能按业务市场等修改免费容量收费标准与方式
def paragraph_5492 : Clause :=
  clause 5492 "6.3" "dcd93cc55f266839" [
    express .provider .possibility .user [.«按业务市场等修改免费容量收费标准与方式»],
    express .provider .duty .user [.«官网或客户端公示»] { required := [.«免费容量或收费调整»] }]

-- 超容 · 第一处编号6.4，暂不推定合理期限的长度
def paragraph_5575 : Clause :=
  clause 5575 "6.4" "7baf4973c20967ab" [
    express .user .duty .provider [.«及时付费转收费服务或移除超量内容后继续免费»] { required := [.«使用超容»] },
    express .provider .power .user [.«限制浏览播放或下载速率»]
      { required := [.«使用超容», .«合理期限未及时处理超容»] }]
    (needs := ["届时收费标准及方式"])

-- 通信 · 第二处同号6.4单独定位
def paragraph_5787 : Clause :=
  clause 5787 "6.4@5787" "411a8c9438465e34" [
    express .user .duty .external [.«自付上网及第三方费用»] { required := [.«产生相关费用»] }]

-- 隐私 · 使用云盘时，平台可依公布政策收集存储使用披露保护个人信息
def paragraph_5844 : Clause :=
  clause 5844 "@5844" "005c3157763e5160" [
    express .provider .permission .user [.«依公布政策收集存储使用披露保护个人信息»] { required := [.«使用云盘»] },
    express .user .advice .provider [.«阅读全部隐私政策»]] (needs := ["阿里云盘隐私权政策"])

-- 权属 · 排除云盘另有声明或用户自行上传下载保存制作复制分享的数据时，相关主体对应的效果为云盘产品技术数据等相关权利归公司或关联方
def paragraph_6003 : Clause :=
  clause 6003 "8.1" "3064b0f68c4ff9a3" [
    express .group .effect .provider [.«云盘产品技术数据等相关权利归公司或关联方»]
      { excluded := [.«云盘另有声明», .«用户自行上传下载保存制作复制分享的数据»] }]

-- 使用 · 属前款平台权利，排除云盘书面授权时，用户不得出租出借出售散布复制修改转载汇编发表出版、还原汇编编译等探知源代码
def paragraph_6176 : Clause :=
  clause 6176 "8.2" "e82f2ac40f32bb87" [
    express .user .ban .provider [.«出租出借出售散布复制修改转载汇编发表出版», .«还原汇编编译等探知源代码»]
      { required := [.«属前款平台权利»],
        excluded := [.«云盘书面授权»] } (ways := [.direct, .allow])] (sources := [6003])

-- 标识 · 相关主体对应的效果为公司及关联方享有标识相关权利
def paragraph_6289 : Clause :=
  clause 6289 "8.3" "d2b2f2e69fc77414" [
    express .group .effect .provider [.«公司及关联方享有标识相关权利»],
    express .anyone .ban .provider [.«展示使用等处理云盘标识», .«表示有权处理云盘标识»] { excluded := [.«短趣书面授权»] }]

-- 组件 · 平台对应的效果为产品服务技术程序组件及名称知识产权归短趣或权利人
def paragraph_6471 : Clause :=
  clause 6471 "8.4" "6dbda2d0a25d8eb5" [
    express .provider .effect .user [.«产品服务技术程序组件及名称知识产权归短趣或权利人»]]

-- 权利保证 · 使用云盘处理数据时，用户应确保权利完整或获明确授权并不侵害他人
def paragraph_6539 : Clause :=
  clause 6539 "9.1" "be257853a50d6aed" [
    express .user .duty .provider [.«确保权利完整或获明确授权并不侵害他人»] { required := [.«使用云盘处理数据»] }]

-- 内容处置 · 内容违规或侵权，法律法规依据或第三方合格侵权通知时，平台有权独立判断处置、屏蔽断链禁止分享冻结访问删除内容限制账号、采取防止重复侵权政策限制或禁用功能
def paragraph_6656 : Clause :=
  clause 6656 "9.2" "d12ce1df64e8f9eb" [
    express .provider .power .user [.«独立判断处置», .«屏蔽断链禁止分享冻结访问删除内容限制账号», .«采取防止重复侵权政策限制或禁用功能»]
      { required := [.«内容违规或侵权»],
        alternatives := [.«法律法规依据», .«第三方合格侵权通知»] }]

-- 反通知 · 保留条文所引第十六条，另有投诉政策
def paragraph_6827 : Clause :=
  clause 6827 "9.3" "dd14372899192da3" [
    express .user .duty .provider [.«立即删除或禁访侵权内容», .«联系平台了解详情»] { required := [.«收到侵权通知»] },
    express .user .permission .provider [.«提交书面反通知要求恢复内容或链接»]
      { required := [.«认为未侵权»],
        alternatives := [.«被删除», .«被屏蔽», .«链接被断开»] }]
    (needs := ["阿里云盘侵权投诉政策", "正文所引第十六条"])

-- 通知 · 认为云盘内容侵权时，用户可提交书面权利通知
def paragraph_6976 : Clause :=
  clause 6976 "9.4" "56431dce5acf65ac" [
    express .user .permission .provider [.«提交书面权利通知»] { required := [.«认为云盘内容侵权»] },
    express .provider .duty .user [.«依法尽快处理»]
      { required := [.«收到权利人合格通知»] }]
    (needs := ["阿里云盘侵权投诉政策"])

-- 调整 · 平台有权变更服务内容
def paragraph_7076 : Clause :=
  clause 7076 "10.1" "97c14556bece6624" [
    express .provider .power .user [.«变更服务内容»],
    express .provider .possibility .user [.«中断中止终止部分或全部免费收费服务»],
    express .provider .duty .user [.«在云盘官网公告»] { required := [.«调整中断中止或终止服务»] },
    express .provider .disclaimer .user [.«对用户或第三方的相应责任»]
      { required := [.«调整中断中止或终止服务»],
        excluded := [.«法律明确规定»] }]

-- 维护 · 平台可能定期或不定期维护检修
def paragraph_7208 : Clause :=
  clause 7208 "10.2" "2532858cd0d352bb" [
    express .provider .possibility .user [.«定期或不定期维护检修»],
    express .provider .duty .user [.«事先在官网公告»] { required := [.«维护致收费服务在合理时间内中止»] },
    express .provider .disclaimer .user [.«维护中止责任»]
      { required := [.«维护致收费服务在合理时间内中止»],
        excluded := [.«法律明确规定»] }]

-- 终止 · 以下五项各自构成事由
def paragraph_7327 : Clause :=
  clause 7327 "10.3" "366b64764db87d8f" [] (reason := "以下五项各自构成事由")

-- 注册 · 违反第四条时，平台有权立即中止或终止部分或全部服务、保留追赔权
def paragraph_7390 : Clause :=
  clause 7390 "10.3.1" "677ff2b5ad605f35" [
    express .provider .power .user [.«立即中止或终止部分或全部服务», .«保留追赔权»]
      { required := [.«违反第四条»] }] (sources := [7327])

-- 欠费 · 未按规定支付收费服务费时，平台有权立即中止或终止部分或全部服务、保留追赔权
def paragraph_7415 : Clause :=
  clause 7415 "10.3.2" "6d1b0703d7e612bd" [
    express .provider .power .user [.«立即中止或终止部分或全部服务», .«保留追赔权»]
      { required := [.«未按规定支付收费服务费»] }] (sources := [7327])

-- 使用 · 违反第五条时，平台有权立即中止或终止部分或全部服务、保留追赔权
def paragraph_7443 : Clause :=
  clause 7443 "10.3.3" "d7078103ea1f0a96" [
    express .provider .power .user [.«立即中止或终止部分或全部服务», .«保留追赔权»]
      { required := [.«违反第五条»] }] (sources := [7327])

-- 知产 · 违反第八条时，平台有权立即中止或终止部分或全部服务、保留追赔权
def paragraph_7467 : Clause :=
  clause 7467 "10.3.4" "f0dd714e7220f2f6" [
    express .provider .power .user [.«立即中止或终止部分或全部服务», .«保留追赔权»]
      { required := [.«违反第八条»] }] (sources := [7327])

-- 侵权 · 违反第九条时，平台有权立即中止或终止部分或全部服务、保留追赔权
def paragraph_7493 : Clause :=
  clause 7493 "10.3.5" "a953e946a39d25e4" [
    express .provider .power .user [.«立即中止或终止部分或全部服务», .«保留追赔权»]
      { required := [.«违反第九条»] }] (sources := [7327])

-- 现状 · 平台对应的效果为按现状与可得状态提供
def paragraph_7523 : Clause :=
  clause 7523 "11.1" "a4cd92daadaa6b34" [
    express .provider .effect .user [.«按现状与可得状态提供»],
    express .provider .noDuty .user [.«保证可用无误连续准确可靠或适用特定用途»]]

-- 技术 · 平台无须保证技术与信息有效准确可靠稳定完整及时
def paragraph_7643 : Clause :=
  clause 7643 "11.2" "0b16bd64bd928012" [
    express .provider .noDuty .user [.«保证技术与信息有效准确可靠稳定完整及时»]]

-- 服务障碍 · 不能或延迟服务，排除法律明确规定，网络系统或电力故障或罢工劳争骚乱或产能资料不足或火灾洪水风暴爆炸或其他不可抗力或战争政府行为法院命令或第三方不作为时，平台声明免于承担不能或延迟服务责任
def paragraph_7705 : Clause :=
  clause 7705 "11.3" "ee07f5979480e79c" [
    express .provider .disclaimer .user [.«不能或延迟服务责任»]
      { required := [.«不能或延迟服务»],
        excluded := [.«法律明确规定»],
        alternatives := [.«网络系统或电力故障», .«罢工劳争骚乱或产能资料不足», .«火灾洪水风暴爆炸或其他不可抗力», .«战争政府行为法院命令或第三方不作为»] }]

-- 损害 · 以下事由造成的各类损害包括资料灭失，不区分能否预见，保留法律明确规定
def paragraph_7860 : Clause :=
  clause 7860 "11.4" "e1bcd6efc882647f" [] (reason := "以下事由造成的各类损害包括资料灭失，不区分能否预见，保留法律明确规定")

-- 服务 · 使用或不能使用产品服务致损，排除法律明确规定时，平台声明免于承担包括资料灭失在内的损害
def paragraph_7979 : Clause :=
  clause 7979 "11.4.1" "3556513f2355f537" [
    express .provider .disclaimer .user [.«包括资料灭失在内的损害»]
      { required := [.«使用或不能使用产品服务致损»],
        excluded := [.«法律明确规定»] }] (sources := [7860])

-- 交易 · 交易获取产品数据或替代行为费用致损，排除法律明确规定时，平台声明免于承担包括资料灭失在内的损害
def paragraph_8000 : Clause :=
  clause 8000 "11.4.2" "162638f30c0e9c20" [
    express .provider .disclaimer .user [.«包括资料灭失在内的损害»]
      { required := [.«交易获取产品数据或替代行为费用致损»],
        excluded := [.«法律明确规定»] }] (sources := [7860])

-- 数据 · 未授权存取修改传输致损，排除法律明确规定时，平台声明免于承担包括资料灭失在内的损害
def paragraph_8060 : Clause :=
  clause 8060 "11.4.3" "0cc634e59d1ab98a" [
    express .provider .disclaimer .user [.«包括资料灭失在内的损害»]
      { required := [.«未授权存取修改传输致损»],
        excluded := [.«法律明确规定»] }] (sources := [7860])

-- 他人 · 第三方陈述行为致损，排除法律明确规定时，平台声明免于承担包括资料灭失在内的损害
def paragraph_8087 : Clause :=
  clause 8087 "11.4.4" "4df9cc6d6c5c046d" [
    express .provider .disclaimer .user [.«包括资料灭失在内的损害»]
      { required := [.«第三方陈述行为致损»],
        excluded := [.«法律明确规定»] }] (sources := [7860])

-- 其他 · 疏忽等其他相关事件致损，排除法律明确规定时，平台声明免于承担包括资料灭失在内的损害
def paragraph_8114 : Clause :=
  clause 8114 "11.4.5" "9eb90cd4674a6fdc" [
    express .provider .disclaimer .user [.«包括资料灭失在内的损害»]
      { required := [.«疏忽等其他相关事件致损»],
        excluded := [.«法律明确规定»] }] (sources := [7860])

-- 分享 · 用户分享信息时，用户可能信息被复制篡改或非法使用
def paragraph_8148 : Clause :=
  clause 8148 "11.5" "05411496608ad1be" [
    express .user .possibility .provider [.«信息被复制篡改或非法使用»] { required := [.«用户分享信息»] },
    express .user .liability .provider [.«承担分享信息被滥用风险»] { required := [.«用户分享信息»] },
    express .provider .disclaimer .user [.«分享信息被滥用责任»]
      { required := [.«用户分享信息»],
        excluded := [.«法律明确规定»] }]

-- 他人风险 · 用户承担的责任为自担他人威胁诽谤非法内容侵权和冒名信息等风险
def paragraph_8277 : Clause :=
  clause 8277 "11.6" "4d591ced78e4a8d3" [
    express .user .liability .provider [.«自担他人威胁诽谤非法内容侵权和冒名信息等风险»],
    express .provider .disclaimer .user [.«他人不当内容行为侵权或冒名信息风险责任»] { excluded := [.«法律明确规定»] }]

-- 处置 · 举报即足够或还要违约属实分开
def paragraph_8429 : Clause :=
  clause 8429 "12.1" "1c988e2e1a0422ff" [
    express .provider .power .user [.«不经通知删除屏蔽限制暂停终止账号与服务或追责»]
      { alternatives := [.«发现违约», .«收到违约举报»] } (reading := .reportSuffices),
    express .provider .power .user [.«不经通知删除屏蔽限制暂停终止账号与服务或追责»]
      { required := [.«违约属实»],
        alternatives := [.«发现违约», .«收到违约举报»] } (reading := .violationRequired)]

-- 赔偿 · 用户信息或功能使用违约或侵权所致，第三人向公司或关联方索赔或公司或关联方损失时，用户应足额赔偿含合理律师费并保障公司不受损
def paragraph_8546 : Clause :=
  clause 8546 "12.2" "4bffc74395608577" [
    express .user .duty .group [.«足额赔偿含合理律师费并保障公司不受损»]
      { required := [.«用户信息或功能使用违约或侵权所致»],
        alternatives := [.«第三人向公司或关联方索赔», .«公司或关联方损失»] }]

-- 发送 · 平台可通过邮件公告站内信弹窗短信等通知
def paragraph_8739 : Clause :=
  clause 8739 "13.1" "42b536f469d4aeed" [
    express .provider .permission .user [.«通过邮件公告站内信弹窗短信等通知»],
    express .provider .effect .user [.«发出之日视为送达或生效»] { required := [.«平台已发出通知»] }]

-- 用户发出 · 第十六条指引未核，保留公布和认可方式
def paragraph_8821 : Clause :=
  clause 8821 "13.2" "832e6d81b01dd459" [
    express .user .duty .provider [.«使用正式公布或所引告知或认可方式送达»]
      { required := [.«发通知给云盘»] }]
    (needs := ["正文所引第十六条"])

-- 退订 · 平台可能向注册手机号发送商业信息
def paragraph_8895 : Clause :=
  clause 8895 "13.3" "aa8441958232bf3c" [
    express .provider .possibility .user [.«向注册手机号发送商业信息»],
    express .user .permission .provider [.«通过短信所列方式退订»] { required := [.«不愿接收»] },
    express .provider .duty .user [.«停止此类信息»] { required := [.«商业信息退订成功»] }]

-- 争议 · 双方对应的效果为适用中华人民共和国法律
def paragraph_9012 : Clause :=
  clause 9012 "14.1" "33228074b628e2d7" [
    express .parties .effect .provider [.«适用中华人民共和国法律»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或执行争议»] },
    express .parties .permission .authority [.«向被告所在地有管辖权法院起诉»]
      { required := [.«协议内容或执行争议», .«协商不成»] }]

-- 分割 · 条款无效或条款不可执行时，双方对应的效果为可分且其余条款有效
def paragraph_9116 : Clause :=
  clause 9116 "14.2" "791da3786768021a" [
    express .parties .effect .provider [.«可分且其余条款有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 弃权 · 已就过失或违约弃权时，平台对应的效果为不代表放弃其他或以后同类行为权利
def paragraph_9165 : Clause :=
  clause 9165 "14.3" "79ad6f47f7c8710b" [
    express .provider .effect .user [.«不代表放弃其他或以后同类行为权利»] { required := [.«已就过失或违约弃权»] }]

-- 整合 · 同一事项且双方此前有约定时，平台适用顺序为本协议取代此前同事项约定
def paragraph_9224 : Clause :=
  clause 9224 "14.4" "7a427a6be7935ab9" [
    express .provider .priority .user [.«本协议取代此前同事项约定»]
      { required := [.«同一事项», .«双方此前有约定»] }
      (takesPriority := ["此前口头书面协议及沟通"])]
    (needs := ["此前口头书面协议及沟通"])

-- 转让 · 平台有权自主制定经营策略
def paragraph_9270 : Clause :=
  clause 9270 "14.5" "4f2a2aa556b2a0dd" [
    express .provider .power .user [.«自主制定经营策略»],
    express .provider .power .user [.«向关联公司一并转让全部权义»] { required := [.«根据业务调整»] },
    express .provider .duty .user [.«依约通知»] { required := [.«已转让权义»] }]

-- 联系 · 疑问或意见时，用户可以移动端网页端反馈或邮件联系
def paragraph_9353 : Clause :=
  clause 9353 "@9353" "30a9fbb28cab6a7d" [
    express .user .permission .provider [.«以移动端网页端反馈或邮件联系»] { alternatives := [.«疑问», .«意见»] }]

def agreement : Agreement where
  version := "alibaba-aliyundrive-services-cn-ff0f6fac91347eb0"
  operator := "杭州短趣网络传媒技术有限公司"
  clauses := [
    paragraph_19, paragraph_31, paragraph_163, paragraph_390,
    paragraph_511, paragraph_609, paragraph_740, paragraph_903,
    paragraph_1080, paragraph_1276, paragraph_1366, paragraph_1472,
    paragraph_1526, paragraph_1648, paragraph_1796, paragraph_1917,
    paragraph_2317, paragraph_2520, paragraph_2606, paragraph_2901,
    paragraph_2960, paragraph_3077, paragraph_3107, paragraph_3165,
    paragraph_3204, paragraph_3240, paragraph_3259, paragraph_3293,
    paragraph_3309, paragraph_3334, paragraph_3359, paragraph_3384,
    paragraph_3414, paragraph_3449, paragraph_3504, paragraph_3565,
    paragraph_3639, paragraph_3714, paragraph_3763, paragraph_3847,
    paragraph_3952, paragraph_4270, paragraph_4359, paragraph_4445,
    paragraph_4502, paragraph_4580, paragraph_4691, paragraph_4757,
    paragraph_4794, paragraph_5088, paragraph_5176, paragraph_5236,
    paragraph_5492, paragraph_5575, paragraph_5787, paragraph_5844,
    paragraph_6003, paragraph_6176, paragraph_6289, paragraph_6471,
    paragraph_6539, paragraph_6656, paragraph_6827, paragraph_6976,
    paragraph_7076, paragraph_7208, paragraph_7327, paragraph_7390,
    paragraph_7415, paragraph_7443, paragraph_7467, paragraph_7493,
    paragraph_7523, paragraph_7643, paragraph_7705, paragraph_7860,
    paragraph_7979, paragraph_8000, paragraph_8060, paragraph_8087,
    paragraph_8114, paragraph_8148, paragraph_8277, paragraph_8429,
    paragraph_8546, paragraph_8739, paragraph_8821, paragraph_8895,
    paragraph_9012, paragraph_9116, paragraph_9165, paragraph_9224,
    paragraph_9270, paragraph_9353]

end Lean4Terms.Corporations.Alibaba.AliyunDrive.CN.Services.Observed20261219Hff0f6fac
