import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff

open Lean4Terms.Agreements

-- 覆盖 · 双方对应的效果为适用国际站与国际市场访问使用及注册用户购买使用云服务未定义词沿用协议
def paragraph_455 : Clause :=
  clause 455 "@455" "a10434b445327335" [
    express .parties .effect .provider [.«适用国际站与国际市场访问使用及注册用户购买使用云服务未定义词沿用协议»]]
    (needs := ["使用条款@ACW", "会员协议@ACU"])

-- 导言 · 处理本人及所交客户和下游个人数据的范围并说明所在地和选择
def paragraph_1350 : Clause :=
  clause 1350 "@1350" "3532e89996316b57" [] (reason := "处理本人及所交客户和下游个人数据的范围并说明所在地和选择")

-- 组织 · 用组织电邮注册并购买或使用云服务时，组织可能监控或控制账号及访问处理控制个人数据通信文件
def paragraph_1754 : Clause :=
  clause 1754 "@1754" "0ec333b5a3962f26" [
    express .organization .possibility .user [.«监控或控制账号及访问处理控制个人数据通信文件»]
      { required := [.«用组织电邮注册并购买或使用云服务»] },
    express .external .possibility .user [.«域名持有人监控控制账号或访问处理控制个人数据通信文件»]
      { required := [.«用组织电邮注册并购买或使用云服务»] },
    express .user .duty .administrator [.«向组织管理员咨询»] { required := [.«组织内部规则隐私问题»] },
    express .provider .disclaimer .user [.«组织隐私或安全做法»]] (needs := ["组织规则"])

-- 委托 · 客户使用云开发托管下游服务产品时，平台对应的效果为代控制收用的客户处理与下游无直接关系
def paragraph_2570 : Clause :=
  clause 2570 "@2570" "04b6e9a97a734a91" [
    express .provider .effect .user [.«代控制收用的客户处理与下游无直接关系»] { required := [.«客户使用云开发托管下游服务产品»] },
    express .otherUser .advice .user [.«向客户咨询或行权»] { required := [.«平台代客处理»] },
    express .provider .disclaimer .user [.«客户隐私安全做法»]] (needs := ["处理附录@ACUD"])

-- 年龄 · 未满十八岁时，未成年人不得为任何目的使用平台及云服务
def paragraph_3272 : Clause :=
  clause 3272 "@3272" "2f2a9a65078cfe9e" [
    express .minor .ban .provider [.«为任何目的使用平台及云服务»] { required := [.«未满十八岁»] }]

-- 注册 · 注册或购买，个人或组织代表时，用户可能须填电邮手机国家语言姓名地址昵称等资料
def paragraph_3499 : Clause :=
  clause 3499 "1" "dc40e1919c6f646a" [
    express .user .possibility .provider [.«须填电邮手机国家语言姓名地址昵称等资料»]
      { required := [.«注册或购买»],
        alternatives := [.«个人», .«组织代表»] },
    express .user .permission .provider [.«补充子账号邮箱及电话等可选资料»]]

-- 交易 · 使用平台或特定服务时，平台对应的效果为出于法律或业务记录活动
def paragraph_4062 : Clause :=
  clause 4062 "2" "ec3de68173565692" [
    express .provider .effect .user [.«出于法律或业务记录活动»] { required := [.«使用平台或特定服务»] },
    express .provider .effect .user [.«收集规格价格争议投诉等交易资料»] { required := [.«在线购买或交易»] }]

-- 沟通 · 联系客服销售等时，平台可能为安全客服记录沟通及收取更多核身资料
def paragraph_4567 : Clause :=
  clause 4567 "3" "0f4105671320bf36" [
    express .provider .possibility .user [.«为安全客服记录沟通及收取更多核身资料»] { required := [.«联系客服销售等»] }]

-- 支付 · 在线购买云服务时，用户可能须直接向支付方提供卡等支付工具信息
def paragraph_4774 : Clause :=
  clause 4774 "4" "7658748f4b419ab0" [
    express .user .possibility .provider [.«须直接向支付方提供卡等支付工具信息»] { required := [.«在线购买云服务»] }]

-- 必填 · 平台应收集时指定必需类别
def paragraph_5178 : Clause :=
  clause 5178 "5" "772ca4e76af91915" [
    express .provider .duty .user [.«收集时指定必需类别»],
    express .provider .possibility .user [.«无法完成注册或供云服务»] { required := [.«未足量提供必填信息»] }]

-- 访问 · 平台对应的效果为记录IP购买浏览并自动收集访客环境访问等统计
def paragraph_5577 : Clause :=
  clause 5577 "6" "3285cfd9aac72bd4" [
    express .provider .effect .user [.«记录IP购买浏览并自动收集访客环境访问等统计»]]

-- 地区 · 选择中国大陆服务器时，平台对应的效果为为核身收证件或企业注册文件
def paragraph_6089 : Clause :=
  clause 6089 "7" "1b229ead7e17673b" [
    express .provider .effect .user [.«为核身收证件或企业注册文件»] { required := [.«选择中国大陆服务器»] },
    express .provider .possibility .user [.«用上述证件风控反欺诈合规»] { required := [.«选择中国大陆服务器»] },
    express .provider .possibility .user [.«合并第三方支付资料作风控防欺诈»]]

-- 目的 · 以下为收集保留使用披露目的
def paragraph_6883 : Clause :=
  clause 6883 "@6883" "7b17405f9ed4a990" [] (reason := "以下为收集保留使用披露目的")

-- 注册 · 平台对应的效果为处理注册提供ID并维护管理注册
def paragraph_6962 : Clause :=
  clause 6962 "1@6962" "5d2d79847caffcde" [
    express .provider .effect .user [.«处理注册提供ID并维护管理注册»]] (sources := [6883])

-- 客服 · 平台对应的效果为客服及响应提问反馈索赔争议
def paragraph_7113 : Clause :=
  clause 7113 "2@7113" "aba68e4663d1210b" [
    express .provider .effect .user [.«客服及响应提问反馈索赔争议»]] (sources := [6883])

-- 服务 · 平台对应的效果为为本人或下游提供云服务
def paragraph_7214 : Clause :=
  clause 7214 "3@7214" "cdfeae66eecc76a6" [
    express .provider .effect .user [.«为本人或下游提供云服务»]] (sources := [6883])

-- 市场 · 平台对应的效果为处理国际市场购买订阅
def paragraph_7276 : Clause :=
  clause 7276 "4@7276" "9e0cce3ecf463ce0" [
    express .provider .effect .user [.«处理国际市场购买订阅»]] (sources := [6883])

-- 分析 · 平台对应的效果为按订单个性化沟通和研究统计改进
def paragraph_7360 : Clause :=
  clause 7360 "5@7360" "83c302d194133a61" [
    express .provider .effect .user [.«按订单个性化沟通和研究统计改进»]] (sources := [6883])

-- 发布 · 平台对应的效果为发布用户自愿经工具提交拟公开的信息含照片个资
def paragraph_7537 : Clause :=
  clause 7537 "6@7537" "2fb3ea692a7adf80" [
    express .provider .effect .user [.«发布用户自愿经工具提交拟公开的信息含照片个资»]] (sources := [6883])

-- 合规 · 平台对应的效果为遵守法律程序合法政府要求及应对平台所列关联方现实或潜在索赔
def paragraph_7820 : Clause :=
  clause 7820 "7@7820" "d9c4cbfcd3b5d4f0" [
    express .provider .effect .user [.«遵守法律程序合法政府要求及应对平台所列关联方现实或潜在索赔»]] (sources := [6883])

-- 筛查 · 平台对应的效果为风控合规及制裁筛查
def paragraph_8033 : Clause :=
  clause 8033 "8" "5c25754dda2bd605" [
    express .provider .effect .user [.«风控合规及制裁筛查»]] (sources := [6883])

-- 检查 · 平台对应的效果为筛查违法欺诈欺骗恶意活动
def paragraph_8107 : Clause :=
  clause 8107 "9" "80258a8750b1fdd6" [
    express .provider .effect .user [.«筛查违法欺诈欺骗恶意活动»]] (sources := [6883])

-- 订约 · 购买云服务或平台在线交易时，平台可能新加坡平台方需向相应签约方共享签约身份联系方式发票等资料
def paragraph_8203 : Clause :=
  clause 8203 "9@8203" "40e28fa2b2cc98dd" [
    express .provider .possibility .user [.«新加坡平台方需向相应签约方共享签约身份联系方式发票等资料»]
      { required := [.«购买云服务或平台在线交易»] },
    express .provider .effect .user [.«相应签约方控制该签约资料»],
    express .provider .duty .user [.«按所列订履约必要或正当利益法定义务同意等基础处理»]
      { required := [.«作为签约方处理相关资料»] }]
    (needs := ["会员协议@ACU"])

-- 推广 · 特定同意或当地法另许时，平台可能以姓名电话住址邮箱传真提供通知调研推广产品提示等
def paragraph_9411 : Clause :=
  clause 9411 "9@9411" "ce92bf6facbeec68" [
    express .provider .possibility .user [.«以姓名电话住址邮箱传真提供通知调研推广产品提示等»]
      { alternatives := [.«特定同意», .«当地法另许»] }]

-- 地域 · 欧洲经济区及英国处理依据
def paragraph_9846 : Clause :=
  clause 9846 "9@9846" "e3007b28b8307602" [] (reason := "欧洲经济区及英国处理依据")

-- 依据 · 欧洲经济区或英国用户时，平台对应的效果为按合同法律正当利益和同意等基础处理
def paragraph_9949 : Clause :=
  clause 9949 "9@9949" "35de8aa7cae3b933" [
    express .provider .effect .user [.«按合同法律正当利益和同意等基础处理»] { required := [.«欧洲经济区或英国用户»] },
    express .user .permission .provider [.«链接随时撤回且不影响此前合法性»]
      { required := [.«欧洲经济区或英国用户»] }] (sources := [9846])

-- 服务 · 平台可能向境内外受聘服务商披露以协助客服推广风控支付等
def paragraph_10917 : Clause :=
  clause 10917 "1@10917" "cdf3ca9d27eaf004" [
    express .provider .possibility .user [.«向境内外受聘服务商披露以协助客服推广风控支付等»],
    express .provider .effect .user [.«服务商受合规约定或适当保密义务约束»],
    express .external .ban .provider [.«超出B节目的或为自身使用个人数据»]
      { alternatives := [.«受聘服务商», .«其分包服务商»] },
    express .external .possibility .provider [.«再委托服务组件»] { required := [.«受聘服务商»] },
    express .external .duty .external [.«对上级服务商保密»] { required := [.«其分包服务商»] }]

-- 交易 · 购买或订阅该厂商市场产品时，平台可能为处理购买订阅向第三方厂商提供个资
def paragraph_12125 : Clause :=
  clause 12125 "2@12125" "6db111dcc3197f88" [
    express .provider .possibility .user [.«为处理购买订阅向第三方厂商提供个资»] { required := [.«购买或订阅该厂商市场产品»] },
    express .user .possibility .provider [.«需另向厂商提交个资»] { required := [.«使用市场产品»] },
    express .parties .effect .provider [.«政策不适用厂商收用披露且平台不控制所交资料»] { required := [.«第三方厂商处理»] },
    express .user .advice .provider [.«交付前阅读第三方厂商政策»]] (needs := ["第三方厂商政策"])

-- 关联 · 平台可能为B节目的向关联公司或其指定服务商共享
def paragraph_13175 : Clause :=
  clause 13175 "3@13175" "5f68bb55ed8f23f3" [
    express .provider .possibility .user [.«为B节目的向关联公司或其指定服务商共享»],
    express .provider .effect .user [.«与关联方有适当共享外包协议»],
    express .external .duty .provider [.«按合规保密条款限B节目的使用»]
      { alternatives := [.«关联方指定服务商», .«其下处理者»] }]

-- 统计 · 平台可能对外提供汇总匿名化资料
def paragraph_13896 : Clause :=
  clause 13896 "4@13896" "d347983ae5b18a19" [
    express .provider .possibility .user [.«对外提供汇总匿名化资料»],
    express .provider .duty .user [.«以去识别且不识别本人形式提供»] { required := [.«对外提供汇总匿名化资料»] }]

-- 联名 · 平台对应的效果为提供第三方及联名链接
def paragraph_14074 : Clause :=
  clause 14074 "5@14074" "0f64dd6221f73f7c" [
    express .provider .effect .user [.«提供第三方及联名链接»],
    express .user .possibility .provider [.«需提交个人资料以注册或申请»] { required := [.«第三方或联名网站»] },
    express .parties .effect .provider [.«本政策不适用且平台不控制提交信息»] { required := [.«第三方或联名网站»] },
    express .user .advice .provider [.«回应要约前阅读相关政策»]] (needs := ["联名或第三方政策"])

-- 论坛 · 公开论坛提供资料时，第三方可能全球他人访问读取收集使用
def paragraph_15107 : Clause :=
  clause 15107 "6@15107" "c16d2e124e5ddecc" [
    express .external .possibility .user [.«全球他人访问读取收集使用»] { required := [.«公开论坛提供资料»] },
    express .user .permission .provider [.«通过国际数据保护邮箱申请移除论坛个资»]]

-- 跨境 · 平台可能为账号管理及供应服务等需跨境传输且当地保护可能较低
def paragraph_15424 : Clause :=
  clause 15424 "@15424" "b5d26eb65ace4cab" [
    express .provider .possibility .user [.«为账号管理及供应服务等需跨境传输且当地保护可能较低»],
    express .user .advice .provider [.«参阅欧英附录»] { required := [.«位于欧洲经济区或英国»] }]

-- 框架 · 仅涉及相应框架下的个人数据
def paragraph_16294 : Clause :=
  clause 16294 "@16294" "4471839f3d5554a2" [] (reason := "仅涉及相应框架下的个人数据")

-- 声明 · 记录两家美国实体关于自身认证的陈述，未在此核证
def paragraph_16383 : Clause :=
  clause 16383 "@16383" "537e7550f9b5fd0d" [
    express .provider .effect .user [.«声明遵循欧盟美国框架英国扩展及瑞士美国框架并已认证»],
    express .parties .priority .provider [.«相关框架原则优先»]
      { required := [.«相应框架数据», .«与本政策冲突»] }
      (takesPriority := ["本政策"])] (sources := [16294])
    (needs := ["本政策", "对应DPF原则"])

-- 承诺 · 相应框架数据时，平台应使依框架接收的欧英瑞个人数据受相应原则约束
def paragraph_17473 : Clause :=
  clause 17473 "@17473" "4b922c6bdb567552" [
    express .provider .duty .user [.«使依框架接收的欧英瑞个人数据受相应原则约束»] { required := [.«相应框架数据»] },
    express .user .permission .provider [.«到框架网站核查认证»]] (sources := [16294])

-- 转送 · 相应框架数据且第三方代处理不符框架，排除证明对致损事件无责时，平台承担的责任为美国两实体承担再传输责任
def paragraph_17855 : Clause :=
  clause 17855 "@17855" "d8e6d71706bb6908" [
    express .provider .liability .user [.«美国两实体承担再传输责任»]
      { required := [.«相应框架数据», .«第三方代处理不符框架»],
        excluded := [.«证明对致损事件无责»] },
    express .provider .duty .user [.«遵循再传输含责任原则»] { required := [.«相应框架数据»] }] (sources := [16294])

-- 监管 · 相应框架数据时，平台对应的效果为受美国FTC调查执法
def paragraph_18555 : Clause :=
  clause 18555 "@18555" "fab05fa9b035dccf" [
    express .provider .effect .user [.«受美国FTC调查执法»] { required := [.«相应框架数据»] },
    express .provider .possibility .user [.«须响应公权力合法请求披露»]
      { required := [.«相关安全或执法等要求»] }] (sources := [16294])

-- 投诉 · 相应框架投诉时，平台应美国两实体处理框架收用投诉
def paragraph_18975 : Clause :=
  clause 18975 "@18975" "64e9b6e60f8a9565" [
    express .provider .duty .user [.«美国两实体处理框架收用投诉»] { required := [.«相应框架投诉»] },
    express .user .advice .provider [.«先联系国际数据保护邮箱»] { required := [.«欧英瑞个人», .«相应框架投诉»] },
    express .provider .duty .user [.«将未决框架投诉交TRUSTe»] { required := [.«框架投诉未解决»] },
    express .user .permission .provider [.«免费求助TRUSTe»]
      { required := [.«相应框架投诉»],
        alternatives := [.«未及时确认», .«处理不满意»] }] (sources := [16294])

-- 仲裁 · 框架投诉其他机制均未解决且满足相关条件时，用户可能可启动有约束力仲裁
def paragraph_20181 : Clause :=
  clause 20181 "@20181" "41d0a39b906afb55" [
    express .user .possibility .provider [.«可启动有约束力仲裁»]
      { required := [.«框架投诉其他机制均未解决», .«满足相关条件»] }] (sources := [16294])
    (needs := ["DPF附件一"])

-- 保护 · 平台尽力商业合理保护所提供个资
def paragraph_20513 : Clause :=
  clause 20513 "@20513" "09e8478bd4a4bb41" [
    express .provider .effort .user [.«商业合理保护所提供个资»],
    express .provider .effect .user [.«用SSL等传输保护及身份凭据访问管理并按需限制访问»]]

-- 免责 · 平台声明免于承担个人数据传输及平台云服务安全保证
def paragraph_21122 : Clause :=
  clause 21122 "@21122" "1c7a9bae36208c6f" [
    express .provider .disclaimer .user [.«个人数据传输及平台云服务安全保证»],
    express .user .liability .provider [.«传输个人数据风险»]]

-- 保存 · 账号尚存或提供服务产品需要或解决争议需要或研究统计目的或法律要求留存或法律允许留存时，平台对应的效果为留存个人数据
def paragraph_21525 : Clause :=
  clause 21525 "@21525" "4883f6972047c9c7" [
    express .provider .effect .user [.«留存个人数据»]
      { alternatives := [.«账号尚存», .«提供服务产品需要», .«解决争议需要», .«研究统计目的», .«法律要求留存», .«法律允许留存»] }]

-- 期限 · 有持续正当业务需要时，平台对应的效果为按所列目的留存
def paragraph_21859 : Clause :=
  clause 21859 "@21859" "3c60e80e133394ac" [
    express .provider .effect .user [.«按所列目的留存»] { required := [.«有持续正当业务需要»] },
    express .provider .effect .user [.«关系终结后仍须保留»] { required := [.«存在法律理由»] },
    express .parties .effect .provider [.«期限取决于资料性质目的及法律要求»]]

-- 终局 · 排除有持续正当业务需要或存在法律理由或无法删除且无法匿名化时，平台应删除或匿名化个人信息
def paragraph_22400 : Clause :=
  clause 22400 "@22400" "5ce092fee0355a72" [
    express .provider .duty .user [.«删除或匿名化个人信息»]
      { excluded := [.«有持续正当业务需要», .«存在法律理由», .«无法删除且无法匿名化»] },
    express .provider .duty .user [.«安全存储隔离直至可删除»]
      { required := [.«无法删除且无法匿名化»],
        excluded := [.«有持续正当业务需要», .«存在法律理由»] }]

-- 删除 · 删除个资时，平台应以商业合理措施令基本无法恢复复制
def paragraph_22735 : Clause :=
  clause 22735 "@22735" "cd3cc21136e9f6bb" [
    express .provider .duty .user [.«以商业合理措施令基本无法恢复复制»] { required := [.«删除个资»] },
    express .provider .duty .user [.«技术处理至基本无法找回或不再可识别»] { required := [.«删除电子资料»] },
    express .provider .duty .user [.«粉碎或焚毁»] { required := [.«删除非电子资料»] }]

-- 行权 · 用户可向国际数据保护邮箱申请访问更正删除
def paragraph_23509 : Clause :=
  clause 23509 "@23509" "b3313133be0e52b1" [
    express .user .permission .provider [.«向国际数据保护邮箱申请访问更正删除»],
    express .provider .duty .user [.«应请求说明是否持有并在合理时间回应»] { required := [.«收到行权请求»] },
    express .provider .effect .user [.«个资不能删除»] { required := [.«其他法规规定必须收集», .«申请修改或删除»] },
    express .user .permission .provider [.«邮箱或链接反对限制及请求移植»] { required := [.«欧洲经济区或英国用户»] }]

-- 角色 · 平台代客处理时，平台对应的效果为与本人无直接关系
def paragraph_24506 : Clause :=
  clause 24506 "@24506" "9e95cf55460ded12" [
    express .provider .effect .user [.«与本人无直接关系»] { required := [.«平台代客处理»] },
    express .user .advice .provider [.«向作为控制者的云客户提出访问更正删除请求»]
      { required := [.«平台代客处理»] }]
    (needs := ["处理附录@ACUD"])

-- 退订 · 不愿收电子通讯时，用户可邮件退订链接或会员资料中改偏好
def paragraph_24793 : Clause :=
  clause 24793 "@24793" "1717f44766811c02" [
    express .user .permission .provider [.«邮件退订链接或会员资料中改偏好»] { required := [.«不愿收电子通讯»] }]

-- 年龄 · 平台不得明知收集未满十八岁人士个资
def paragraph_25021 : Clause :=
  clause 25021 "@25021" "465834f1bc7a5b9b" [
    express .provider .ban .user [.«明知收集未满十八岁人士个资»],
    express .guardian .permission .provider [.«代请求停止进一步收用披露并删除»] { required := [.«未成年人已提供个资»] }]

-- 联系 · 隐私政策问题或行使数据相关权利时，用户可书面咨询或行权
def paragraph_25376 : Clause :=
  clause 25376 "@25376" "0dee0d59536506f9" [
    express .user .permission .provider [.«书面咨询或行权»] { alternatives := [.«隐私政策问题», .«行使数据相关权利»] }]

-- 地域 · 欧洲经济区个人及相关处理
def paragraph_25632 : Clause :=
  clause 25632 "@25632" "280b0bd1c329c23b" [] (reason := "欧洲经济区个人及相关处理")

-- 联系 · 欧洲经济区个人客户或荷兰公司或其代表处理时，用户被建议联系荷兰数据保护官
def paragraph_25663 : Clause :=
  clause 25663 "@25663" "e91265225c646679" [
    express .user .advice .provider [.«联系荷兰数据保护官»]
      { alternatives := [.«欧洲经济区个人客户», .«荷兰公司或其代表处理»] }]

-- 部门 · 指定数据保护官
def paragraph_25806 : Clause :=
  clause 25806 "@25806" "c200bdc6bbb1e324" [] (sources := [25663]) (reason := "指定数据保护官")

-- 地址 · 阿姆斯特丹地址
def paragraph_25841 : Clause :=
  clause 25841 "@25841" "143df0b2cd9d7a49" [] (sources := [25663]) (reason := "阿姆斯特丹地址")

-- 电邮 · 国际数据保护邮箱
def paragraph_25897 : Clause :=
  clause 25897 "@25897" "989f0afbf525e9ae" [] (sources := [25663]) (reason := "国际数据保护邮箱")

-- 控制 · 欧洲经济区个人客户时，平台对应的效果为荷兰公司为相应控制者
def paragraph_25939 : Clause :=
  clause 25939 "@25939" "3e8645e2e9dfab54" [
    express .provider .effect .user [.«荷兰公司为相应控制者»] { required := [.«欧洲经济区个人客户»] }]

-- 地域 · 英国及经济区外欧洲
def paragraph_26082 : Clause :=
  clause 26082 "@26082" "d336bd0bcebec8f3" [] (reason := "英国及经济区外欧洲")

-- 联系 · 英国及经济区外欧洲个人客户或欧洲公司或其代表处理时，用户被建议联系欧洲公司数据保护官
def paragraph_26128 : Clause :=
  clause 26128 "@26128" "c097bfe48791a1db" [
    express .user .advice .provider [.«联系欧洲公司数据保护官»]
      { alternatives := [.«英国及经济区外欧洲个人客户», .«欧洲公司或其代表处理»] }]

-- 部门 · 指定数据保护官
def paragraph_26309 : Clause :=
  clause 26309 "@26309" "c200bdc6bbb1e324" [] (sources := [26128]) (reason := "指定数据保护官")

-- 地址 · 伦敦地址
def paragraph_26344 : Clause :=
  clause 26344 "@26344" "3a01f7acf349adb3" [] (sources := [26128]) (reason := "伦敦地址")

-- 电邮 · 国际数据保护邮箱
def paragraph_26455 : Clause :=
  clause 26455 "@26455" "989f0afbf525e9ae" [] (sources := [26128]) (reason := "国际数据保护邮箱")

-- 控制 · 英国及经济区外欧洲个人客户时，平台对应的效果为欧洲公司为相应控制者
def paragraph_26497 : Clause :=
  clause 26497 "@26497" "0b2c6d0b8d8200b3" [
    express .provider .effect .user [.«欧洲公司为相应控制者»] { required := [.«英国及经济区外欧洲个人客户»] }]

-- 地域 · 非欧洲地区
def paragraph_26631 : Clause :=
  clause 26631 "@26631" "07bfe66cae7128bf" [] (reason := "非欧洲地区")

-- 联系 · 马来西亚个人客户或马来西亚公司或其代表处理时，用户被建议联系马来西亚公司数据保护官
def paragraph_26662 : Clause :=
  clause 26662 "@26662" "dd1bef1d3c69d789" [
    express .user .advice .provider [.«联系马来西亚公司数据保护官»]
      { alternatives := [.«马来西亚个人客户», .«马来西亚公司或其代表处理»] }]

-- 部门 · 指定数据保护官
def paragraph_26813 : Clause :=
  clause 26813 "@26813" "c200bdc6bbb1e324" [] (sources := [26662]) (reason := "指定数据保护官")

-- 地址 · 香港地址
def paragraph_26848 : Clause :=
  clause 26848 "@26848" "c4c5fc3d78180c25" [] (sources := [26662]) (reason := "香港地址")

-- 电邮 · 国际数据保护邮箱
def paragraph_26927 : Clause :=
  clause 26927 "@26927" "989f0afbf525e9ae" [] (sources := [26662]) (reason := "国际数据保护邮箱")

-- 控制 · 马来西亚个人客户时，平台对应的效果为马来西亚公司为相应控制者
def paragraph_26969 : Clause :=
  clause 26969 "@26969" "e083ed922015c459" [
    express .provider .effect .user [.«马来西亚公司为相应控制者»] { required := [.«马来西亚个人客户»] }]

-- 其他 · 以下用于其他未单列情形
def paragraph_27076 : Clause :=
  clause 27076 "@27076" "629d9562fe8e64dc" [] (reason := "以下用于其他未单列情形")

-- 联系 · 非前列地域或处理情形时，用户被建议联系新加坡公司数据保护官
def paragraph_27112 : Clause :=
  clause 27112 "@27112" "a3e486eb78e6c126" [
    express .user .advice .provider [.«联系新加坡公司数据保护官»]
      { required := [.«非前列地域或处理情形»] }] (sources := [27076])

-- 电邮 · 国际数据保护邮箱
def paragraph_27251 : Clause :=
  clause 27251 "@27251" "989f0afbf525e9ae" [] (sources := [27076]) (reason := "国际数据保护邮箱")

-- 申诉 · 隐私或使用问题处理不满意时，用户可免费联系第三方争议解决机构
def paragraph_27293 : Clause :=
  clause 27293 "@27293" "4596b311266ed619" [
    express .user .permission .provider [.«免费联系第三方争议解决机构»] { required := [.«隐私或使用问题处理不满意»] }]

-- 链接 · 使用第三方链接有困难时，用户可通过邮箱或线上提交
def paragraph_27512 : Clause :=
  clause 27512 "@27512" "b867bdeb385a5b27" [
    express .user .permission .provider [.«通过邮箱或线上提交»] { required := [.«使用第三方链接有困难»] }]

-- 跟踪 · 平台对应的效果为与伙伴用Cookie等收用个资实现基本增强个性化分析广告
def paragraph_27723 : Clause :=
  clause 27723 "@27723" "be49398d346d5ffc" [
    express .provider .effect .user [.«与伙伴用Cookie等收用个资实现基本增强个性化分析广告»],
    express .user .permission .provider [.«参阅Cookie说明»]] (needs := ["国际站Cookies通知"])

-- 改版 · 政策修改时，平台应在平台发布修订版本
def paragraph_28223 : Clause :=
  clause 28223 "@28223" "9c1cda69f104f147" [
    express .provider .duty .user [.«在平台发布修订版本»] { required := [.«政策修改»] },
    express .provider .effect .user [.«发布即生效或指定日期生效»] { required := [.«政策修改»] },
    express .provider .possibility .user [.«另行通知»] { required := [.«政策修改»] }]

-- 重大 · 重大政策变动时，平台应生效前以账号电邮或网站通知
def paragraph_28580 : Clause :=
  clause 28580 "@28580" "cd0d76915826abb3" [
    express .provider .duty .user [.«生效前以账号电邮或网站通知»] { required := [.«重大政策变动»] },
    express .provider .effect .user [.«新版适用于持有的变更前后资料»]]

-- 退出 · 实质不同目的使用或以政策未说明方式向非代理第三方披露时，平台应美国两实体提供选择退出机会
def paragraph_29051 : Clause :=
  clause 29051 "@29051" "4f23e3efe188abd9" [
    express .provider .duty .user [.«美国两实体提供选择退出机会»]
      { alternatives := [.«实质不同目的使用», .«以政策未说明方式向非代理第三方披露»] }]

-- 继续 · 用户被建议定期到平台查阅
def paragraph_29407 : Clause :=
  clause 29407 "@29407" "d8fb1e791fbceef7" [
    express .user .advice .provider [.«定期到平台查阅»],
    express .user .effect .provider [.«接受隐私变动»] { alternatives := [.«继续使用平台», .«继续使用云服务»] }]

-- 澳洲 · 位于澳洲时，平台对应的效果为新加坡公司受澳洲原则约束
def paragraph_29675 : Clause :=
  clause 29675 "@29675" "c1c98c33c1d294f0" [
    express .provider .effect .user [.«新加坡公司受澳洲原则约束»] { required := [.«位于澳洲»] },
    express .provider .duty .user [.«审查投诉并合理期间答复»] { required := [.«位于澳洲», .«收到相关投诉»] },
    express .user .permission .provider [.«联系澳洲信息专员办公室»] { required := [.«位于澳洲», .«处理不满意»] }]

-- 地址 · 悉尼投诉地址
def paragraph_30287 : Clause :=
  clause 30287 "@30287" "e030bb5e2d1658f1" [] (sources := [29675]) (reason := "悉尼投诉地址")

-- 电话 · 澳洲投诉电话
def paragraph_30367 : Clause :=
  clause 30367 "@30367" "0ceea228ab6ba6ba" [] (sources := [29675]) (reason := "澳洲投诉电话")

-- 邮箱 · 澳洲投诉邮箱
def paragraph_30391 : Clause :=
  clause 30391 "@30391" "cc1e64dbd403c878" [] (sources := [29675]) (reason := "澳洲投诉邮箱")

-- 加州 · 排除按加州法作为企业处理时，双方对应的效果为加州附录不适用
def paragraph_30440 : Clause :=
  clause 30440 "@30440" "bc1b3ccd61eb36c0" [
    express .parties .effect .provider [.«加州附录不适用»] { excluded := [.«按加州法作为企业处理»] },
    express .parties .effect .provider [.«加州附录不适用»] { required := [.«平台代客处理»] }]

-- 类别 · 加州附录适用时，平台对应的效果为披露过去十二月收用或对外提供A节类别含标识交易录音活动及推断
def paragraph_30733 : Clause :=
  clause 30733 "@30733" "78a4e16b37656570" [
    express .provider .effect .user [.«披露过去十二月收用或对外提供A节类别含标识交易录音活动及推断»] { required := [.«加州附录适用»] }]

-- 销售 · 加州附录适用时，平台对应的效果为声明不出售但按政策共享
def paragraph_31292 : Clause :=
  clause 31292 "@31292" "48f6de16c6cdc5d7" [
    express .provider .effect .user [.«声明不出售但按政策共享»] { required := [.«加州附录适用»] }]

-- 权利 · 加州附录适用时，平台应按州法提供H节部分权利
def paragraph_31400 : Clause :=
  clause 31400 "@31400" "33a6198409c921ba" [
    express .provider .duty .user [.«按州法提供H节部分权利»] { required := [.«加州附录适用»] },
    express .provider .ban .user [.«差别价格或服务质量»]
      { required := [.«加州附录适用»],
        excluded := [.«差异与信息相关», .«法律另许»] },
    express .user .advice .provider [.«发国际数据保护邮箱请求»] { required := [.«加州附录适用»] },
    express .provider .possibility .user [.«要求足够核身资料含使用情况验证»]
      { required := [.«加州附录适用», .«收到行权请求»] },
    express .provider .possibility .user [.«要求委托书或有效书面授权证明»]
      { required := [.«加州附录适用», .«选择加州注册代理行权»] }]

-- 欧洲 · 位于欧洲经济区英国或区外欧洲时，双方对应的效果为欧洲补充说明仅适用于欧洲经济区英国及区外欧洲
def paragraph_32286 : Clause :=
  clause 32286 "@32286" "358714d770fe36ab" [
    express .parties .effect .provider [.«欧洲补充说明仅适用于欧洲经济区英国及区外欧洲»]
      { required := [.«位于欧洲经济区英国或区外欧洲»] }]

-- 角色 · 欧洲补充适用时，平台对应的效果为收集且决定处理目的方式时为控制者含注册客服情形
def paragraph_32462 : Clause :=
  clause 32462 "@32462" "2b8df0b57eb5ee00" [
    express .provider .effect .user [.«收集且决定处理目的方式时为控制者含注册客服情形»] { required := [.«欧洲补充适用»] },
    express .provider .effect .user [.«对客户自行托管服务数据担任处理者»]
      { required := [.«欧洲补充适用»] }] (sources := [32286])

-- 转移 · 欧洲补充适用时，平台可能转至欧洲经济区或英国以外等保护可能较低地区
def paragraph_32918 : Clause :=
  clause 32918 "@32918" "531cc0ceec79cf22" [
    express .provider .possibility .user [.«转至欧洲经济区或英国以外等保护可能较低地区»] { required := [.«欧洲补充适用»] },
    express .provider .effort .user [.«采取适当措施保证充分保护»] { required := [.«欧洲补充适用»] },
    express .provider .effect .user [.«依GDPR采取书面标准条款等措施»] { required := [.«欧洲补充适用»] },
    express .user .permission .provider [.«联系索取条款副本»]
      { required := [.«欧洲补充适用»] }] (sources := [32286])

-- 投诉 · 欧洲补充适用且认为处理违法时，用户可向监管机关投诉
def paragraph_33547 : Clause :=
  clause 33547 "@33547" "3ae7b69623e55431" [
    express .user .permission .authority [.«向监管机关投诉»]
      { required := [.«欧洲补充适用», .«认为处理违法»] }] (sources := [32286])

-- 菲律宾 · 菲律宾数据主体时，双方对应的效果为菲律宾附录与政策并读
def paragraph_33711 : Clause :=
  clause 33711 "@33711" "55ef0adcd34ec648" [
    express .parties .effect .provider [.«菲律宾附录与政策并读»] { required := [.«菲律宾数据主体»] }]

-- 位置 · 菲律宾数据主体时，平台对应的效果为在新加坡存储
def paragraph_33979 : Clause :=
  clause 33979 "@33979" "20a7d9fcfb56bcdf" [
    express .provider .effect .user [.«在新加坡存储»] { required := [.«菲律宾数据主体»] },
    express .provider .possibility .user [.«转给其他司法辖区人员代理服务商及关联方等或由其访问»]
      { required := [.«菲律宾数据主体»] }] (sources := [33711])

-- 权利 · 原文称F部分权利，该版F为保留期限，H才列一般权利
def paragraph_34409 : Clause :=
  clause 34409 "@34409" "1e720b700bf5aaca" [
    express .user .claim .provider [.«获知处理及取得电子或结构化个资副本»] { required := [.«菲律宾数据主体»] },
    express .user .permission .provider [.«反对处理»] { required := [.«菲律宾数据主体»] },
    express .user .possibility .provider [.«须停止使用»] { required := [.«菲律宾数据主体», .«提出反对»] },
    express .user .claim .provider [.«因所列不实过时非法获取未授权使用等求赔»]
      { required := [.«菲律宾数据主体», .«所列情形导致损害»] },
    express .user .permission .authority [.«向菲律宾隐私机关投诉»]
      { required := [.«菲律宾数据主体», .«认为权利受损»] }] (sources := [33711])

-- 咨询 · 菲律宾数据主体时，用户可经指定数据保护官提问行权
def paragraph_35169 : Clause :=
  clause 35169 "@35169" "6b7a824cdfec79dd" [
    express .user .permission .provider [.«经指定数据保护官提问行权»]
      { required := [.«菲律宾数据主体»] }] (sources := [33711])

-- 联系 · 数据保护官
def paragraph_35692 : Clause :=
  clause 35692 "@35692" "3b948f32a38e3dc7" [] (sources := [35169]) (reason := "数据保护官")

-- 部门 · 新加坡公司法律部门
def paragraph_35707 : Clause :=
  clause 35707 "@35707" "830e2fd3d9e39b40" [] (sources := [35169]) (reason := "新加坡公司法律部门")

-- 地址 · 新加坡联系地址
def paragraph_35776 : Clause :=
  clause 35776 "@35776" "a3c3c821117b3c14" [] (sources := [35169]) (reason := "新加坡联系地址")

-- 邮箱 · 国际数据保护邮箱
def paragraph_35836 : Clause :=
  clause 35836 "@35836" "6582b0946da971b5" [] (sources := [35169]) (reason := "国际数据保护邮箱")

-- 韩国 · 韩国数据主体时，双方对应的效果为韩国附录与政策并读
def paragraph_35900 : Clause :=
  clause 35900 "@35900" "fc7d1746e5e3c00a" [
    express .parties .effect .provider [.«韩国附录与政策并读»] { required := [.«韩国数据主体»] }]

-- 儿童 · 韩国数据主体且未满十四岁时，平台不得明知收集儿童个人资料
def paragraph_36126 : Clause :=
  clause 36126 "@36126" "6b9e5a3099282934" [
    express .provider .ban .user [.«明知收集儿童个人资料»] { required := [.«韩国数据主体», .«未满十四岁»] },
    express .minor .ban .provider [.«注册使用或提供自身信息»]
      { required := [.«韩国数据主体», .«未满十四岁»] }] (sources := [35900])

-- 同意 · 以下为基于同意处理类别
def paragraph_36473 : Clause :=
  clause 36473 "1@36473" "37adbf88f0371abb" [] (sources := [35900]) (reason := "以下为基于同意处理类别")

-- 依据 · 韩国数据主体且取得相关同意时，平台对应的效果为依韩国个人信息保护法所列依据经同意处理
def paragraph_36553 : Clause :=
  clause 36553 "1@36553" "6e2ddbc14a8edbb8" [
    express .provider .effect .user [.«依韩国个人信息保护法所列依据经同意处理»]
      { required := [.«韩国数据主体», .«取得相关同意»] }] (sources := [36473])

-- 分类 · 韩国表格类别栏
def paragraph_36734 : Clause :=
  clause 36734 "1@36734" "9576adf4401d42fd" [] (reason := "韩国表格类别栏")

-- 目的 · 韩国表格收集目的栏
def paragraph_36749 : Clause :=
  clause 36749 "1@36749" "e29530d7783b25b2" [] (reason := "韩国表格收集目的栏")

-- 项目 · 韩国表格收集事项栏
def paragraph_36771 : Clause :=
  clause 36771 "1@36771" "918efbca29d4618b" [] (reason := "韩国表格收集事项栏")

-- 保存 · 韩国表格保留期限栏
def paragraph_36793 : Clause :=
  clause 36793 "1@36793" "cd4aa7d9ccbde848" [] (reason := "韩国表格保留期限栏")

-- 注册 · 韩国数据主体且注册国际站时，用户应注册时须同意
def paragraph_36810 : Clause :=
  clause 36810 "1@36810" "336010859444df68" [
    express .user .duty .provider [.«注册时须同意»]
      { required := [.«韩国数据主体», .«注册国际站»] }] (sources := [36553])

-- 目的 · 韩国注册同意时，平台对应的效果为注册提供ID及管理
def paragraph_36895 : Clause :=
  clause 36895 "1@36895" "d223b9a723bb194a" [
    express .provider .effect .user [.«注册提供ID及管理»] { required := [.«韩国注册同意»] }] (sources := [36810])

-- 目的 · 韩国注册同意时，平台对应的效果为客服及处理查询反馈索赔争议
def paragraph_37042 : Clause :=
  clause 37042 "1@37042" "4d6d1400a3dfd7f7" [
    express .provider .effect .user [.«客服及处理查询反馈索赔争议»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 目的 · 韩国注册同意时，平台对应的效果为发布主动提交拟公开信息
def paragraph_37139 : Clause :=
  clause 37139 "1@37139" "89e024e9d03e75d3" [
    express .provider .effect .user [.«发布主动提交拟公开信息»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 目的 · 韩国注册同意时，平台对应的效果为遵法响应程序政府及处理关联索赔
def paragraph_37326 : Clause :=
  clause 37326 "1@37326" "912351167c8773ff" [
    express .provider .effect .user [.«遵法响应程序政府及处理关联索赔»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 目的 · 韩国注册同意时，平台对应的效果为风控合规及制裁筛查
def paragraph_37535 : Clause :=
  clause 37535 "1@37535" "bf9e87d7f99b681f" [
    express .provider .effect .user [.«风控合规及制裁筛查»] { required := [.«韩国注册同意»] }] (sources := [36810])

-- 目的 · 韩国注册同意时，平台对应的效果为检查违法欺诈欺骗恶意活动
def paragraph_37601 : Clause :=
  clause 37601 "1@37601" "2dcb695276e933fd" [
    express .provider .effect .user [.«检查违法欺诈欺骗恶意活动»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 项目 · 韩国注册同意时，平台对应的效果为收集联系地域语言姓名昵称及密码
def paragraph_37693 : Clause :=
  clause 37693 "1@37693" "29aaee506c77a102" [
    express .provider .effect .user [.«收集联系地域语言姓名昵称及密码»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 项目 · 韩国注册同意时，平台对应的效果为收集与客服销售等部门沟通
def paragraph_37808 : Clause :=
  clause 37808 "1@37808" "82133a582552825d" [
    express .provider .effect .user [.«收集与客服销售等部门沟通»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 项目 · 韩国注册同意时，平台对应的效果为收集IP浏览购买模式软硬件访问会话统计等
def paragraph_37873 : Clause :=
  clause 37873 "1@37873" "ca0eccdbb78551bc" [
    express .provider .effect .user [.«收集IP浏览购买模式软硬件访问会话统计等»]
      { required := [.«韩国注册同意»] }] (sources := [36810])

-- 期限 · 韩国注册同意，排除法定留存时，平台对应的效果为保留使用至账号注销
def paragraph_38075 : Clause :=
  clause 38075 "1@38075" "241903fd0fa03a85" [
    express .provider .effect .user [.«保留使用至账号注销»]
      { required := [.«韩国注册同意»],
        excluded := [.«法定留存»] }] (sources := [36810])

-- 购买 · 韩国数据主体且经平台购买云服务时，用户应购买时须同意
def paragraph_38272 : Clause :=
  clause 38272 "1@38272" "2a677ae3530ed14b" [
    express .user .duty .provider [.«购买时须同意»]
      { required := [.«韩国数据主体», .«经平台购买云服务»] }] (sources := [36553])

-- 目的 · 韩国购买同意时，平台对应的效果为处理云服务购买订阅
def paragraph_38356 : Clause :=
  clause 38356 "1@38356" "6249f8559709ed99" [
    express .provider .effect .user [.«处理云服务购买订阅»] { required := [.«韩国购买同意»] }] (sources := [38272])

-- 目的 · 韩国购买同意时，平台对应的效果为处理国际市场购买订阅
def paragraph_38422 : Clause :=
  clause 38422 "1@38422" "0cde41afe83b5d59" [
    express .provider .effect .user [.«处理国际市场购买订阅»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 目的 · 韩国购买同意时，平台对应的效果为向本人或下游提供云服务
def paragraph_38502 : Clause :=
  clause 38502 "1@38502" "e64f2b00b8910a6c" [
    express .provider .effect .user [.«向本人或下游提供云服务»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 目的 · 韩国购买同意时，平台对应的效果为按订单个性化沟通和研究统计改进
def paragraph_38560 : Clause :=
  clause 38560 "1@38560" "03c4e69eb80dfd9b" [
    express .provider .effect .user [.«按订单个性化沟通和研究统计改进»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 目的 · 韩国购买同意时，平台对应的效果为遵法及响应程序政府要求
def paragraph_38733 : Clause :=
  clause 38733 "1@38733" "e8912a1c5ef3dc4b" [
    express .provider .effect .user [.«遵法及响应程序政府要求»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 目的 · 韩国购买同意时，平台对应的效果为风控合规及制裁筛查
def paragraph_38807 : Clause :=
  clause 38807 "1@38807" "bf9e87d7f99b681f" [
    express .provider .effect .user [.«风控合规及制裁筛查»] { required := [.«韩国购买同意»] }] (sources := [38272])

-- 目的 · 韩国购买同意时，平台对应的效果为检查违法欺诈欺骗恶意活动
def paragraph_38873 : Clause :=
  clause 38873 "1@38873" "2dcb695276e933fd" [
    express .provider .effect .user [.«检查违法欺诈欺骗恶意活动»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 项目 · 韩国购买同意时，平台对应的效果为收集联系地域语言姓名昵称
def paragraph_38965 : Clause :=
  clause 38965 "1@38965" "2bad0bb691decff1" [
    express .provider .effect .user [.«收集联系地域语言姓名昵称»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 项目 · 韩国购买同意时，平台对应的效果为收集支付工具资料
def paragraph_39067 : Clause :=
  clause 39067 "1@39067" "0bbe091183a34b2c" [
    express .provider .effect .user [.«收集支付工具资料»] { required := [.«韩国购买同意»] }] (sources := [38272])

-- 项目 · 韩国购买同意时，平台对应的效果为收集活动规格价格争议投诉记录
def paragraph_39240 : Clause :=
  clause 39240 "1@39240" "da357328536fa0ec" [
    express .provider .effect .user [.«收集活动规格价格争议投诉记录»]
      { required := [.«韩国购买同意»] }] (sources := [38272])

-- 项目 · 韩国购买同意时，平台对应的效果为收集支付验证等资料
def paragraph_39438 : Clause :=
  clause 39438 "1@39438" "0467f9e4cf58261d" [
    express .provider .effect .user [.«收集支付验证等资料»] { required := [.«韩国购买同意»] }] (sources := [38272])

-- 期限 · 韩国购买同意，排除法定留存时，平台对应的效果为保留使用至账号注销
def paragraph_39499 : Clause :=
  clause 39499 "1@39499" "241903fd0fa03a85" [
    express .provider .effect .user [.«保留使用至账号注销»]
      { required := [.«韩国购买同意»],
        excluded := [.«法定留存»] }] (sources := [38272])

-- 核验 · 韩国数据主体且核验风控时，用户应账号核验风控须同意
def paragraph_39696 : Clause :=
  clause 39696 "1@39696" "24978d81f92da780" [
    express .user .duty .provider [.«账号核验风控须同意»]
      { required := [.«韩国数据主体», .«核验风控»] }] (sources := [36553])

-- 目的 · 韩国核验同意且选择中国大陆服务器时，平台对应的效果为用证件或企业资料依法核实账号
def paragraph_39754 : Clause :=
  clause 39754 "1@39754" "b1276a6bc38acfaa" [
    express .provider .effect .user [.«用证件或企业资料依法核实账号»]
      { required := [.«韩国核验同意», .«选择中国大陆服务器»] }] (sources := [39696])

-- 目的 · 韩国核验同意时，平台对应的效果为风控合规及制裁筛查
def paragraph_40056 : Clause :=
  clause 40056 "1@40056" "bf9e87d7f99b681f" [
    express .provider .effect .user [.«风控合规及制裁筛查»] { required := [.«韩国核验同意»] }] (sources := [39696])

-- 项目 · 韩国核验同意时，平台对应的效果为证件遮蔽居民登记号及姓名地址护照号
def paragraph_40122 : Clause :=
  clause 40122 "1@40122" "671c4c5a5fe385d2" [
    express .provider .effect .user [.«证件遮蔽居民登记号及姓名地址护照号»]
      { required := [.«韩国核验同意»] }] (sources := [39696])

-- 期限 · 韩国核验同意，排除法定留存时，平台对应的效果为保留使用至账号注销
def paragraph_40240 : Clause :=
  clause 40240 "1@40240" "241903fd0fa03a85" [
    express .provider .effect .user [.«保留使用至账号注销»]
      { required := [.«韩国核验同意»],
        excluded := [.«法定留存»] }] (sources := [39696])

-- 营销 · 韩国数据主体，注册国际站或购买云服务时，用户可可选营销同意
def paragraph_40437 : Clause :=
  clause 40437 "1@40437" "913f7a637a369425" [
    express .user .permission .provider [.«可选营销同意»]
      { required := [.«韩国数据主体»],
        alternatives := [.«注册国际站», .«购买云服务»] }] (sources := [36553])

-- 目的 · 韩国营销同意时，平台对应的效果为销售营销活动沟通
def paragraph_40548 : Clause :=
  clause 40548 "1@40548" "0b9af0a401199088" [
    express .provider .effect .user [.«销售营销活动沟通»] { required := [.«韩国营销同意»] }] (sources := [40437])

-- 项目 · 韩国营销同意时，平台对应的效果为姓名电话住址邮箱
def paragraph_40624 : Clause :=
  clause 40624 "1@40624" "d1518be355bdfff5" [
    express .provider .effect .user [.«姓名电话住址邮箱»] { required := [.«韩国营销同意»] }] (sources := [40437])

-- 期限 · 韩国营销同意，排除法定留存时，平台应至撤回或注销先到为止保留营销资料
def paragraph_40683 : Clause :=
  clause 40683 "1@40683" "9a0dd9bcd8028d19" [
    express .provider .duty .user [.«至撤回或注销先到为止保留营销资料»]
      { required := [.«韩国营销同意»],
        excluded := [.«法定留存»] }] (sources := [40437])

-- 顾问 · 通过联系页面询问商务顾问
def paragraph_40939 : Clause :=
  clause 40939 "1@40939" "ca4e8e2c288f7dbf" [] (sources := [36553]) (reason := "通过联系页面询问商务顾问")

-- 目的 · 韩国联络顾问时，平台对应的效果为回复咨询提供信息服务协助沟通
def paragraph_41032 : Clause :=
  clause 41032 "1@41032" "20eb8a2cee56df57" [
    express .provider .effect .user [.«回复咨询提供信息服务协助沟通»]
      { required := [.«韩国联络顾问»] }] (sources := [40939])

-- 项目 · 韩国联络顾问时，平台对应的效果为收集姓名电话电邮公司及职位
def paragraph_41164 : Clause :=
  clause 41164 "1@41164" "e26dd55e59381c66" [
    express .provider .effect .user [.«收集姓名电话电邮公司及职位»]
      { required := [.«韩国联络顾问»] }] (sources := [40939])

-- 期限 · 韩国联络顾问，排除法定留存时，平台对应的效果为保留使用最长五年
def paragraph_41226 : Clause :=
  clause 41226 "1@41226" "3b3d59573a9d6754" [
    express .provider .effect .user [.«保留使用最长五年»]
      { required := [.«韩国联络顾问»],
        excluded := [.«法定留存»] }] (sources := [40939])

-- 保留 · 韩国数据主体时，平台应在法定或同意且政策规定期限内处理保留
def paragraph_41447 : Clause :=
  clause 41447 "@41447" "f0fb3f9e40c73731" [
    express .provider .duty .user [.«在法定或同意且政策规定期限内处理保留»] { required := [.«韩国数据主体»] },
    express .provider .effect .user [.«法律原因可在关系结束后留存»]
      { required := [.«韩国数据主体»] }] (sources := [35900])

-- 特殊 · 韩国数据主体且列明留存事项时，平台对应的效果为处理留存至所列情形结束
def paragraph_41848 : Clause :=
  clause 41848 "@41848" "ac450ec21fd70f53" [
    express .provider .effect .user [.«处理留存至所列情形结束»]
      { required := [.«韩国数据主体», .«列明留存事项»] }] (sources := [35900])

-- 交易 · 韩国电子商务法交易记录
def paragraph_41965 : Clause :=
  clause 41965 "1)" "88718cb8a4910c62" [] (sources := [41848]) (reason := "韩国电子商务法交易记录")

-- 期限 · 韩国电商记录时，平台对应的效果为合同或要约取消支付供货等记录五年
def paragraph_42216 : Clause :=
  clause 42216 "1)@42216" "60e31e4479ae96b0" [
    express .provider .effect .user [.«合同或要约取消支付供货等记录五年»]
      { required := [.«韩国电商记录»] }] (sources := [41965])

-- 期限 · 韩国电商记录时，平台对应的效果为消费投诉争议解决记录三年
def paragraph_42309 : Clause :=
  clause 42309 "1)@42309" "c716142588bf5009" [
    express .provider .effect .user [.«消费投诉争议解决记录三年»]
      { required := [.«韩国电商记录»] }] (sources := [41965])

-- 期限 · 韩国电商记录时，平台对应的效果为标识广告记录六个月
def paragraph_42387 : Clause :=
  clause 42387 "1)@42387" "e1fd51078be4bfdc" [
    express .provider .effect .user [.«标识广告记录六个月»] { required := [.«韩国电商记录»] }] (sources := [41965])

-- 税务 · 韩国税务账簿保存法源
def paragraph_42439 : Clause :=
  clause 42439 "2)" "8a52060cc9c6b86b" [] (sources := [41848]) (reason := "韩国税务账簿保存法源")

-- 期限 · 韩国税法规定记录时，平台对应的效果为交易账簿及证明五年
def paragraph_42533 : Clause :=
  clause 42533 "2)@42533" "02e240fc2c20b65c" [
    express .provider .effect .user [.«交易账簿及证明五年»]
      { required := [.«韩国税法规定记录»] }] (sources := [42439])

-- 金融 · 韩国电子金融交易记录法源
def paragraph_42632 : Clause :=
  clause 42632 "3)" "e951072f5b0a1c11" [] (sources := [41848]) (reason := "韩国电子金融交易记录法源")

-- 期限 · 韩国电子金融交易记录时，平台对应的效果为电子金融交易记录五年
def paragraph_42776 : Clause :=
  clause 42776 "3)@42776" "e675d76dfaff0230" [
    express .provider .effect .user [.«电子金融交易记录五年»]
      { required := [.«韩国电子金融交易记录»] }] (sources := [42632])

-- 行权 · 韩国数据主体时，用户可经安全合规部门申请访问删除撤回及停处理
def paragraph_42849 : Clause :=
  clause 42849 "@42849" "d0b01ad58841c144" [
    express .user .permission .provider [.«经安全合规部门申请访问删除撤回及停处理»] { required := [.«韩国数据主体»] },
    express .user .permission .provider [.«请求更正»] { required := [.«韩国数据主体», .«信息错误»] },
    express .provider .duty .user [.«合理期间回应»] { required := [.«韩国数据主体», .«收到行权请求»] },
    express .provider .duty .user [.«十日内答复»]
      { required := [.«韩国数据主体», .«收到访问请求»] }] (sources := [35900])

-- 例外 · 韩国数据主体且适用所列法律限制时，用户可能访问及暂停请求权受限
def paragraph_43346 : Clause :=
  clause 43346 "@43346" "6778434a799f0eec" [
    express .user .possibility .provider [.«访问及暂停请求权受限»] { required := [.«韩国数据主体», .«适用所列法律限制»] },
    express .provider .effect .user [.«个资不能删除»]
      { required := [.«韩国数据主体», .«申请修改或删除», .«其他法规规定必须收集»] }] (sources := [35900])

-- 外供 · 韩国数据主体时，平台可能按政策向关联方及下列第三方供数
def paragraph_43777 : Clause :=
  clause 43777 "@43777" "d1285177c75a2399" [
    express .provider .possibility .user [.«按政策向关联方及下列第三方供数»]
      { required := [.«韩国数据主体»] }] (sources := [35900])

-- 接收 · 韩国第三方名称栏
def paragraph_43925 : Clause :=
  clause 43925 "@43925" "3bf246e979adf469" [] (reason := "韩国第三方名称栏")

-- 信息 · 韩国第三方个资项目栏
def paragraph_43943 : Clause :=
  clause 43943 "@43943" "6b9ae2b336472a68" [] (reason := "韩国第三方个资项目栏")

-- 目的 · 韩国第三方用途栏
def paragraph_43975 : Clause :=
  clause 43975 "@43975" "f1b5637a1f5bb205" [] (reason := "韩国第三方用途栏")

-- 期限 · 韩国第三方留存使用期间栏
def paragraph_44002 : Clause :=
  clause 44002 "@44002" "9e6cb7e8b7d700f1" [] (reason := "韩国第三方留存使用期间栏")

-- 接收 · 韩国收件方Bankware
def paragraph_44043 : Clause :=
  clause 44043 "@44043" "3a9f4afc4b8a84eb" [] (sources := [43777]) (reason := "韩国收件方Bankware")

-- 信息 · 韩国向Bankware供数时，平台对应的效果为提供姓名公司电邮手机区域及联系地址
def paragraph_44069 : Clause :=
  clause 44069 "@44069" "8920c45fbbb0064f" [
    express .provider .effect .user [.«提供姓名公司电邮手机区域及联系地址»]
      { required := [.«韩国向Bankware供数»] }] (sources := [44043])

-- 用途 · 韩国向Bankware供数时，第三方对应的效果为销售沟通营销支持
def paragraph_44158 : Clause :=
  clause 44158 "@44158" "7fd3eac11a3abcd4" [
    express .external .effect .provider [.«销售沟通营销支持»]
      { required := [.«韩国向Bankware供数»] }] (sources := [44043])

-- 保存 · 韩国向Bankware供数且接收方与平台合同终止时，第三方应合同终止起三十日内删除
def paragraph_44222 : Clause :=
  clause 44222 "@44222" "b3084b6dbbe55b0c" [
    express .external .duty .provider [.«合同终止起三十日内删除»]
      { required := [.«韩国向Bankware供数», .«接收方与平台合同终止»] }] (sources := [44043])

-- 接收 · 韩国收件方Megazone
def paragraph_44374 : Clause :=
  clause 44374 "@44374" "317a67e0d8027dbe" [] (sources := [43777]) (reason := "韩国收件方Megazone")

-- 信息 · 韩国向Megazone供数时，平台对应的效果为提供姓名公司电邮手机区域及联系地址
def paragraph_44400 : Clause :=
  clause 44400 "@44400" "8920c45fbbb0064f" [
    express .provider .effect .user [.«提供姓名公司电邮手机区域及联系地址»]
      { required := [.«韩国向Megazone供数»] }] (sources := [44374])

-- 用途 · 韩国向Megazone供数时，第三方对应的效果为销售沟通营销支持
def paragraph_44489 : Clause :=
  clause 44489 "@44489" "7fd3eac11a3abcd4" [
    express .external .effect .provider [.«销售沟通营销支持»]
      { required := [.«韩国向Megazone供数»] }] (sources := [44374])

-- 保存 · 韩国向Megazone供数且接收方与平台合同终止时，第三方应合同终止起三十日内删除
def paragraph_44553 : Clause :=
  clause 44553 "@44553" "b3084b6dbbe55b0c" [
    express .external .duty .provider [.«合同终止起三十日内删除»]
      { required := [.«韩国向Megazone供数», .«接收方与平台合同终止»] }] (sources := [44374])

-- 接收 · 韩国收件方LASCOM
def paragraph_44705 : Clause :=
  clause 44705 "@44705" "29363660fe96646e" [] (sources := [43777]) (reason := "韩国收件方LASCOM")

-- 信息 · 韩国向LASCOM供数时，平台对应的效果为提供姓名公司电邮手机区域及联系地址
def paragraph_44722 : Clause :=
  clause 44722 "@44722" "8920c45fbbb0064f" [
    express .provider .effect .user [.«提供姓名公司电邮手机区域及联系地址»]
      { required := [.«韩国向LASCOM供数»] }] (sources := [44705])

-- 用途 · 韩国向LASCOM供数时，第三方对应的效果为销售沟通营销支持
def paragraph_44811 : Clause :=
  clause 44811 "@44811" "7fd3eac11a3abcd4" [
    express .external .effect .provider [.«销售沟通营销支持»]
      { required := [.«韩国向LASCOM供数»] }] (sources := [44705])

-- 保存 · 韩国向LASCOM供数且接收方与平台合同终止时，第三方应合同终止起三十日内删除
def paragraph_44875 : Clause :=
  clause 44875 "@44875" "b3084b6dbbe55b0c" [
    express .external .duty .provider [.«合同终止起三十日内删除»]
      { required := [.«韩国向LASCOM供数», .«接收方与平台合同终止»] }] (sources := [44705])

-- 接收 · 韩国收件方SamsungSDS
def paragraph_45027 : Clause :=
  clause 45027 "@45027" "fddb53c2e324ab38" [] (sources := [43777]) (reason := "韩国收件方SamsungSDS")

-- 信息 · 韩国向SamsungSDS供数时，平台对应的效果为提供姓名公司电邮手机区域及联系地址
def paragraph_45049 : Clause :=
  clause 45049 "@45049" "8920c45fbbb0064f" [
    express .provider .effect .user [.«提供姓名公司电邮手机区域及联系地址»]
      { required := [.«韩国向SamsungSDS供数»] }] (sources := [45027])

-- 用途 · 韩国向SamsungSDS供数时，第三方对应的效果为销售沟通营销支持
def paragraph_45138 : Clause :=
  clause 45138 "@45138" "7fd3eac11a3abcd4" [
    express .external .effect .provider [.«销售沟通营销支持»]
      { required := [.«韩国向SamsungSDS供数»] }] (sources := [45027])

-- 保存 · 韩国向SamsungSDS供数且接收方与平台合同终止时，第三方应合同终止起三十日内删除
def paragraph_45202 : Clause :=
  clause 45202 "@45202" "b3084b6dbbe55b0c" [
    express .external .duty .provider [.«合同终止起三十日内删除»]
      { required := [.«韩国向SamsungSDS供数», .«接收方与平台合同终止»] }] (sources := [45027])

-- 接收 · 韩国收件方ETECH
def paragraph_45354 : Clause :=
  clause 45354 "@45354" "e21ed14538211d9c" [] (sources := [43777]) (reason := "韩国收件方ETECH")

-- 信息 · 韩国向ETECH供数时，平台对应的效果为提供姓名公司电邮手机区域及职级部门
def paragraph_45376 : Clause :=
  clause 45376 "@45376" "529fb5c7df370103" [
    express .provider .effect .user [.«提供姓名公司电邮手机区域及职级部门»]
      { required := [.«韩国向ETECH供数»] }] (sources := [45354])

-- 用途 · 韩国向ETECH供数时，第三方对应的效果为销售沟通营销支持
def paragraph_45469 : Clause :=
  clause 45469 "@45469" "7fd3eac11a3abcd4" [
    express .external .effect .provider [.«销售沟通营销支持»]
      { required := [.«韩国向ETECH供数»] }] (sources := [45354])

-- 保存 · 韩国向ETECH供数且接收方与平台合同终止时，第三方应合同终止起三十日内删除
def paragraph_45533 : Clause :=
  clause 45533 "@45533" "b3084b6dbbe55b0c" [
    express .external .duty .provider [.«合同终止起三十日内删除»]
      { required := [.«韩国向ETECH供数», .«接收方与平台合同终止»] }] (sources := [45354])

-- 接收 · 韩国收件方CloIT
def paragraph_45685 : Clause :=
  clause 45685 "@45685" "30b174f2c021e9a5" [] (sources := [43777]) (reason := "韩国收件方CloIT")

-- 信息 · 韩国向CloIT供数时，平台对应的效果为提供姓名公司电邮手机区域及职级部门
def paragraph_45699 : Clause :=
  clause 45699 "@45699" "529fb5c7df370103" [
    express .provider .effect .user [.«提供姓名公司电邮手机区域及职级部门»]
      { required := [.«韩国向CloIT供数»] }] (sources := [45685])

-- 用途 · 韩国向CloIT供数时，第三方对应的效果为销售沟通营销支持
def paragraph_45792 : Clause :=
  clause 45792 "@45792" "7fd3eac11a3abcd4" [
    express .external .effect .provider [.«销售沟通营销支持»]
      { required := [.«韩国向CloIT供数»] }] (sources := [45685])

-- 保存 · 韩国向CloIT供数且接收方与平台合同终止时，第三方应合同终止起三十日内删除
def paragraph_45856 : Clause :=
  clause 45856 "@45856" "b3084b6dbbe55b0c" [
    express .external .duty .provider [.«合同终止起三十日内删除»]
      { required := [.«韩国向CloIT供数», .«接收方与平台合同终止»] }] (sources := [45685])

-- 委托 · 韩国数据主体时，平台对应的效果为向关联及下列受托方委托按目的处理
def paragraph_46050 : Clause :=
  clause 46050 "@46050" "dc97a20741223423" [
    express .provider .effect .user [.«向关联及下列受托方委托按目的处理»]
      { required := [.«韩国数据主体»] }] (sources := [35900])

-- 受托 · 韩国受托方栏
def paragraph_46260 : Clause :=
  clause 46260 "@46260" "fb052fd75457ac8e" [] (reason := "韩国受托方栏")

-- 范围 · 韩国委托服务栏
def paragraph_46270 : Clause :=
  clause 46270 "@46270" "5712bf0d5b69e584" [] (reason := "韩国委托服务栏")

-- 支付 · 支付宝新加坡电子商务公司
def paragraph_46304 : Clause :=
  clause 46304 "@46304" "95e5efdafda01052" [] (sources := [46050]) (reason := "支付宝新加坡电子商务公司")

-- 事项 · 韩国委托支付宝新加坡时，第三方对应的效果为处理支付工具
def paragraph_46348 : Clause :=
  clause 46348 "@46348" "6e55142a68383f2d" [
    express .external .effect .provider [.«处理支付工具»]
      { required := [.«韩国委托支付宝新加坡»] }] (sources := [46304])

-- 代理 · 韩国本地代理机构
def paragraph_46378 : Clause :=
  clause 46378 "@46378" "d9cd87fcfadb5de5" [] (sources := [46050]) (reason := "韩国本地代理机构")

-- 事项 · 韩国委托DRAJU时，第三方对应的效果为国内代理
def paragraph_46391 : Clause :=
  clause 46391 "@46391" "7cc9a444db55a440" [
    express .external .effect .provider [.«国内代理»]
      { required := [.«韩国委托DRAJU»] }] (sources := [46378])

-- 跨境 · 韩国数据主体时，平台对应的效果为存于新加坡至实现政策目的并按需联网传输
def paragraph_46441 : Clause :=
  clause 46441 "@46441" "aab54b3c638150d5" [
    express .provider .effect .user [.«存于新加坡至实现政策目的并按需联网传输»] { required := [.«韩国数据主体»] },
    express .provider .possibility .user [.«必要时联网或API向境外关联方及按列明规则向境外第三方传输»]
      { required := [.«韩国数据主体»] }] (sources := [35900])

-- 主体 · 韩国跨境接收方联系栏
def paragraph_46959 : Clause :=
  clause 46959 "@46959" "6bbde9072d2df235" [] (reason := "韩国跨境接收方联系栏")

-- 地点 · 韩国目的地栏
def paragraph_47014 : Clause :=
  clause 47014 "@47014" "07d267f01f0f135f" [] (reason := "韩国目的地栏")

-- 时间 · 韩国时间方式栏
def paragraph_47066 : Clause :=
  clause 47066 "@47066" "c10d1b6885a82c48" [] (reason := "韩国时间方式栏")

-- 项目 · 韩国传输个资栏
def paragraph_47094 : Clause :=
  clause 47094 "@47094" "327ac442af267ef2" [] (reason := "韩国传输个资栏")

-- 目的 · 韩国接收方使用目的栏
def paragraph_47135 : Clause :=
  clause 47135 "@47135" "d3a7031e0bdbfcbb" [] (reason := "韩国接收方使用目的栏")

-- 期限 · 韩国接收方保留使用期限栏
def paragraph_47165 : Clause :=
  clause 47165 "@47165" "a72add125c51b13e" [] (reason := "韩国接收方保留使用期限栏")

-- 主体 · 阿里云新加坡公司联系方式
def paragraph_47205 : Clause :=
  clause 47205 "@47205" "903606e5fa9cba0a" [] (sources := [46441]) (reason := "阿里云新加坡公司联系方式")

-- 地点 · 韩国向阿里云新加坡传输时，平台对应的效果为传至新加坡
def paragraph_47291 : Clause :=
  clause 47291 "@47291" "ca9f6563c7614c5e" [
    express .provider .effect .user [.«传至新加坡»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 方式 · 韩国向阿里云新加坡传输时，平台对应的效果为按需通过网络传输
def paragraph_47301 : Clause :=
  clause 47301 "@47301" "a6518cc056215d6d" [
    express .provider .effect .user [.«按需通过网络传输»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 项目 · 韩国向阿里云新加坡传输时，平台对应的效果为联系地域语言姓名昵称密码公司职位
def paragraph_47360 : Clause :=
  clause 47360 "@47360" "e6298322968e1995" [
    express .provider .effect .user [.«联系地域语言姓名昵称密码公司职位»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 项目 · 韩国向阿里云新加坡传输时，平台对应的效果为活动规格价格争议投诉记录
def paragraph_47496 : Clause :=
  clause 47496 "@47496" "da357328536fa0ec" [
    express .provider .effect .user [.«活动规格价格争议投诉记录»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 项目 · 韩国向阿里云新加坡传输时，平台对应的效果为客服销售等沟通记录
def paragraph_47694 : Clause :=
  clause 47694 "@47694" "82133a582552825d" [
    express .provider .effect .user [.«客服销售等沟通记录»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 项目 · 韩国向阿里云新加坡传输时，平台对应的效果为支付工具资料
def paragraph_47759 : Clause :=
  clause 47759 "@47759" "0bbe091183a34b2c" [
    express .provider .effect .user [.«支付工具资料»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 项目 · 韩国向阿里云新加坡传输时，平台对应的效果为浏览购买IP软硬件访问及统计
def paragraph_47932 : Clause :=
  clause 47932 "@47932" "ca0eccdbb78551bc" [
    express .provider .effect .user [.«浏览购买IP软硬件访问及统计»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 项目 · 韩国向阿里云新加坡传输时，平台对应的效果为支付验证等信息
def paragraph_48134 : Clause :=
  clause 48134 "@48134" "0467f9e4cf58261d" [
    express .provider .effect .user [.«支付验证等信息»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 目的 · 韩国向阿里云新加坡传输时，平台对应的效果为数据主体同意的收用目的
def paragraph_48195 : Clause :=
  clause 48195 "@48195" "18d0eb5ebfa6dd61" [
    express .provider .effect .user [.«数据主体同意的收用目的»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 期间 · 韩国向阿里云新加坡传输时，平台对应的效果为至客户账号注销
def paragraph_48281 : Clause :=
  clause 48281 "@48281" "c3e87ad5214d1592" [
    express .provider .effect .user [.«至客户账号注销»]
      { required := [.«韩国向阿里云新加坡传输»] }] (sources := [47205])

-- 主体 · 支付宝新加坡电子商务公司联系方式
def paragraph_48336 : Clause :=
  clause 48336 "@48336" "6c87187abc6aecc2" [] (sources := [46441]) (reason := "支付宝新加坡电子商务公司联系方式")

-- 地点 · 韩国向支付宝新加坡传输时，平台对应的效果为传至新加坡
def paragraph_48421 : Clause :=
  clause 48421 "@48421" "ca9f6563c7614c5e" [
    express .provider .effect .user [.«传至新加坡»]
      { required := [.«韩国向支付宝新加坡传输»] }] (sources := [48336])

-- 方式 · 韩国向支付宝新加坡传输时，平台对应的效果为按需通过网络传输
def paragraph_48431 : Clause :=
  clause 48431 "@48431" "a6518cc056215d6d" [
    express .provider .effect .user [.«按需通过网络传输»]
      { required := [.«韩国向支付宝新加坡传输»] }] (sources := [48336])

-- 项目 · 韩国向支付宝新加坡传输时，平台对应的效果为支付工具机构号码安全码及到期日
def paragraph_48490 : Clause :=
  clause 48490 "@48490" "e811e44b5496dae4" [
    express .provider .effect .user [.«支付工具机构号码安全码及到期日»]
      { required := [.«韩国向支付宝新加坡传输»] }] (sources := [48336])

-- 目的 · 韩国向支付宝新加坡传输时，第三方对应的效果为处理支付工具
def paragraph_48607 : Clause :=
  clause 48607 "@48607" "6e55142a68383f2d" [
    express .external .effect .provider [.«处理支付工具»]
      { required := [.«韩国向支付宝新加坡传输»] }] (sources := [48336])

-- 期间 · 韩国向支付宝新加坡传输时，第三方对应的效果为至接收方合同终止或到期
def paragraph_48637 : Clause :=
  clause 48637 "@48637" "fc94364b5529e7e1" [
    express .external .effect .user [.«至接收方合同终止或到期»]
      { required := [.«韩国向支付宝新加坡传输»] }] (sources := [48336])

-- 拒绝 · 韩国数据主体时，用户可联系数据保护邮箱拒绝跨境传输
def paragraph_48692 : Clause :=
  clause 48692 "@48692" "55a5716e70055dc1" [
    express .user .permission .provider [.«联系数据保护邮箱拒绝跨境传输»] { required := [.«韩国数据主体»] },
    express .user .possibility .provider [.«无法使用云服务»]
      { required := [.«韩国数据主体», .«拒绝跨境传输»] }] (sources := [46441])

-- 追加 · 韩国数据主体时，平台可能谨慎考虑法律同意影响安全等后合理相关范围额外使用或提供
def paragraph_49050 : Clause :=
  clause 49050 "@49050" "5c23a04d155d1302" [
    express .provider .possibility .user [.«谨慎考虑法律同意影响安全等后合理相关范围额外使用或提供»]
      { required := [.«韩国数据主体»] }] (sources := [35900])

-- 关联 · 韩国额外使用提供时，平台应考察与原目的相关性
def paragraph_49958 : Clause :=
  clause 49958 "@49958" "9a1d96a57366f4f4" [
    express .provider .duty .user [.«考察与原目的相关性»] { required := [.«韩国额外使用提供»] }] (sources := [49050])

-- 预见 · 韩国额外使用提供时，平台应考察按收集情境实践是否可预见
def paragraph_50048 : Clause :=
  clause 50048 "@50048" "dfc26a5ef2491efb" [
    express .provider .duty .user [.«考察按收集情境实践是否可预见»]
      { required := [.«韩国额外使用提供»] }] (sources := [49050])

-- 不利 · 韩国额外使用提供时，平台应考察有无不公平侵害
def paragraph_50206 : Clause :=
  clause 50206 "@50206" "9d3ad270ac84d392" [
    express .provider .duty .user [.«考察有无不公平侵害»] { required := [.«韩国额外使用提供»] }] (sources := [49050])

-- 安全 · 韩国额外使用提供时，平台应考察假名加密等必要措施
def paragraph_50303 : Clause :=
  clause 50303 "@50303" "63abbe4de98b927f" [
    express .provider .duty .user [.«考察假名加密等必要措施»]
      { required := [.«韩国额外使用提供»] }] (sources := [49050])

-- 安全 · 以下列明韩国安全措施
def paragraph_50439 : Clause :=
  clause 50439 "@50439" "9de70fcbced00f8a" [] (sources := [35900]) (reason := "以下列明韩国安全措施")

-- 管理 · 韩国数据主体时，平台对应的效果为内部管理方案专责组织定期培训
def paragraph_50511 : Clause :=
  clause 50511 "@50511" "a3e866a24020d47f" [
    express .provider .effect .user [.«内部管理方案专责组织定期培训»]
      { required := [.«韩国数据主体»] }] (sources := [50439])

-- 技术 · 韩国数据主体时，平台对应的效果为权限管理访问控制加密及安全程序更新
def paragraph_50674 : Clause :=
  clause 50674 "@50674" "477225dbe4d9cbe1" [
    express .provider .effect .user [.«权限管理访问控制加密及安全程序更新»]
      { required := [.«韩国数据主体»] }] (sources := [50439])

-- 物理 · 韩国数据主体时，平台对应的效果为管控机房存储室等访问
def paragraph_50884 : Clause :=
  clause 50884 "@50884" "95c4906aaf171008" [
    express .provider .effect .user [.«管控机房存储室等访问»]
      { required := [.«韩国数据主体»] }] (sources := [50439])

-- 联系 · 韩国数据主体，疑问意见或报告问题或行使信息权利时，用户被建议联系隐私官或主管部门
def paragraph_50968 : Clause :=
  clause 50968 "@50968" "4520e1fe8bf5e9f4" [
    express .user .advice .provider [.«联系隐私官或主管部门»]
      { required := [.«韩国数据主体»],
        alternatives := [.«疑问意见», .«报告问题», .«行使信息权利»] }] (sources := [35900])

-- 部门 · 安全与合规部门
def paragraph_51358 : Clause :=
  clause 51358 "@51358" "bd4e16a90124c79a" [] (sources := [50968]) (reason := "安全与合规部门")

-- 电话 · 韩国联系电话
def paragraph_51402 : Clause :=
  clause 51402 "@51402" "205feb8fc31d8943" [] (sources := [50968]) (reason := "韩国联系电话")

-- 电邮 · 国际数据保护邮箱
def paragraph_51436 : Clause :=
  clause 51436 "@51436" "42e732585fe5e4cf" [] (sources := [50968]) (reason := "国际数据保护邮箱")

-- 代理 · 韩国境内代理联络资料
def paragraph_51502 : Clause :=
  clause 51502 "@51502" "038aa5c6f6862218" [] (sources := [35900]) (reason := "韩国境内代理联络资料")

-- 名称 · 代理公司及代表
def paragraph_51562 : Clause :=
  clause 51562 "@51562" "347e03d2501c189e" [] (sources := [51502]) (reason := "代理公司及代表")

-- 地址 · 首尔联系地址
def paragraph_51626 : Clause :=
  clause 51626 "@51626" "71abeb40606de63a" [] (sources := [51502]) (reason := "首尔联系地址")

-- 电话 · 韩国代理电话
def paragraph_51712 : Clause :=
  clause 51712 "@51712" "205feb8fc31d8943" [] (sources := [51502]) (reason := "韩国代理电话")

-- 电邮 · 韩国代理邮箱
def paragraph_51746 : Clause :=
  clause 51746 "@51746" "620320b1844af01f" [] (sources := [51502]) (reason := "韩国代理邮箱")

-- 侵害 · 韩国数据主体且个资侵害问题时，用户被建议向所列机构报告咨询
def paragraph_51780 : Clause :=
  clause 51780 "@51780" "6ae5534f04d08aa3" [
    express .user .advice .provider [.«向所列机构报告咨询»]
      { required := [.«韩国数据主体», .«个资侵害问题»] }] (sources := [35900])

-- 举报 · 个人信息侵害举报中心
def paragraph_51871 : Clause :=
  clause 51871 "@51871" "f492a62d57a352c4" [] (sources := [51780]) (reason := "个人信息侵害举报中心")

-- 调解 · 个人信息争议调解委员会
def paragraph_51961 : Clause :=
  clause 51961 "@51961" "e386e9d10f8fec78" [] (sources := [51780]) (reason := "个人信息争议调解委员会")

-- 检察 · 韩国检察机关
def paragraph_52056 : Clause :=
  clause 52056 "@52056" "8f62427d88f6ee9a" [] (sources := [51780]) (reason := "韩国检察机关")

-- 警方 · 网络调查部门
def paragraph_52122 : Clause :=
  clause 52122 "@52122" "a620179af2f9f5fe" [] (sources := [51780]) (reason := "网络调查部门")

-- 日期 · 正文末尾标示二〇二六年八月二十七日生效，紧随韩国附录，与页首更新日分记
def paragraph_52226 : Clause :=
  clause 52226 "@52226" "1b464b3f76947cd7" [] (reason := "正文末尾标示二〇二六年八月二十七日生效，紧随韩国附录，与页首更新日分记")

-- 更新 · 历史更新日期栏
def paragraph_52286 : Clause :=
  clause 52286 "@52286" "fd7c9467451cbab7" [] (reason := "历史更新日期栏")

-- 链接 · 历史版本链接栏
def paragraph_52301 : Clause :=
  clause 52301 "@52301" "2faad6b86589f4f2" [] (reason := "历史版本链接栏")

-- 序号 · 历史第一项
def paragraph_52331 : Clause :=
  clause 52331 "@52331" "0fc5165686190ca8" [] (reason := "历史第一项")

-- 历史 · 二〇二二年十二月三十一日
def paragraph_52333 : Clause :=
  clause 52333 "@52333" "a7843085e0258863" [] (reason := "二〇二二年十二月三十一日")

-- 链接 · 对应历史第一项
def paragraph_52351 : Clause :=
  clause 52351 "@52351" "db2d2e4007aa949c" [] (reason := "对应历史第一项")

-- 序号 · 历史第二项
def paragraph_52358 : Clause :=
  clause 52358 "@52358" "5749fdd6b67e4204" [] (reason := "历史第二项")

-- 历史 · 二〇二三年七月二十七日
def paragraph_52360 : Clause :=
  clause 52360 "@52360" "f7c718fc63a90644" [] (reason := "二〇二三年七月二十七日")

-- 链接 · 对应历史第二项
def paragraph_52374 : Clause :=
  clause 52374 "@52374" "db2d2e4007aa949c" [] (reason := "对应历史第二项")

-- 序号 · 历史第三项
def paragraph_52381 : Clause :=
  clause 52381 "@52381" "70d25f2c1428def1" [] (reason := "历史第三项")

-- 历史 · 二〇二三年十二月七日
def paragraph_52383 : Clause :=
  clause 52383 "@52383" "c556e1606b1d9758" [] (reason := "二〇二三年十二月七日")

-- 链接 · 对应历史第三项
def paragraph_52400 : Clause :=
  clause 52400 "@52400" "db2d2e4007aa949c" [] (reason := "对应历史第三项")

-- 序号 · 历史第四项
def paragraph_52407 : Clause :=
  clause 52407 "@52407" "0b0bd7ca2acebad2" [] (reason := "历史第四项")

-- 历史 · 二〇二四年八月三十日
def paragraph_52409 : Clause :=
  clause 52409 "@52409" "edc04e65a282231d" [] (reason := "二〇二四年八月三十日")

-- 链接 · 对应历史第四项
def paragraph_52425 : Clause :=
  clause 52425 "@52425" "db2d2e4007aa949c" [] (reason := "对应历史第四项")

-- 序号 · 历史第五项
def paragraph_52432 : Clause :=
  clause 52432 "@52432" "aec400e3e65dc09b" [] (reason := "历史第五项")

-- 历史 · 二〇二五年三月二十五日
def paragraph_52434 : Clause :=
  clause 52434 "@52434" "d9cf1c5c7b366bcc" [] (reason := "二〇二五年三月二十五日")

-- 链接 · 对应历史第五项
def paragraph_52449 : Clause :=
  clause 52449 "@52449" "db2d2e4007aa949c" [] (reason := "对应历史第五项")

-- 序号 · 历史第六项
def paragraph_52456 : Clause :=
  clause 52456 "@52456" "29399af043bbf069" [] (reason := "历史第六项")

-- 历史 · 二〇二五年九月四日
def paragraph_52458 : Clause :=
  clause 52458 "@52458" "a465a9826521b6e9" [] (reason := "二〇二五年九月四日")

-- 链接 · 对应历史第六项
def paragraph_52476 : Clause :=
  clause 52476 "@52476" "db2d2e4007aa949c" [] (reason := "对应历史第六项")

-- 序号 · 历史第七项
def paragraph_52483 : Clause :=
  clause 52483 "@52483" "c69b33366ea0bcfb" [] (reason := "历史第七项")

-- 历史 · 二〇二六年四月二十三日
def paragraph_52485 : Clause :=
  clause 52485 "@52485" "15d301216d2c2bb3" [] (reason := "二〇二六年四月二十三日")

-- 链接 · 对应历史第七项
def paragraph_52500 : Clause :=
  clause 52500 "@52500" "db2d2e4007aa949c" [] (reason := "对应历史第七项")

def agreement : Agreement where
  version := "alibaba-alibabacloud-privacy-us-d2435eff4ce954f8"
  operator := "网站提供者及按会员协议确定的签约方。区分自行处理、代客处理与各地区附录"
  clauses := [
    paragraph_455, paragraph_1350, paragraph_1754, paragraph_2570,
    paragraph_3272, paragraph_3499, paragraph_4062, paragraph_4567,
    paragraph_4774, paragraph_5178, paragraph_5577, paragraph_6089,
    paragraph_6883, paragraph_6962, paragraph_7113, paragraph_7214,
    paragraph_7276, paragraph_7360, paragraph_7537, paragraph_7820,
    paragraph_8033, paragraph_8107, paragraph_8203, paragraph_9411,
    paragraph_9846, paragraph_9949, paragraph_10917, paragraph_12125,
    paragraph_13175, paragraph_13896, paragraph_14074, paragraph_15107,
    paragraph_15424, paragraph_16294, paragraph_16383, paragraph_17473,
    paragraph_17855, paragraph_18555, paragraph_18975, paragraph_20181,
    paragraph_20513, paragraph_21122, paragraph_21525, paragraph_21859,
    paragraph_22400, paragraph_22735, paragraph_23509, paragraph_24506,
    paragraph_24793, paragraph_25021, paragraph_25376, paragraph_25632,
    paragraph_25663, paragraph_25806, paragraph_25841, paragraph_25897,
    paragraph_25939, paragraph_26082, paragraph_26128, paragraph_26309,
    paragraph_26344, paragraph_26455, paragraph_26497, paragraph_26631,
    paragraph_26662, paragraph_26813, paragraph_26848, paragraph_26927,
    paragraph_26969, paragraph_27076, paragraph_27112, paragraph_27251,
    paragraph_27293, paragraph_27512, paragraph_27723, paragraph_28223,
    paragraph_28580, paragraph_29051, paragraph_29407, paragraph_29675,
    paragraph_30287, paragraph_30367, paragraph_30391, paragraph_30440,
    paragraph_30733, paragraph_31292, paragraph_31400, paragraph_32286,
    paragraph_32462, paragraph_32918, paragraph_33547, paragraph_33711,
    paragraph_33979, paragraph_34409, paragraph_35169, paragraph_35692,
    paragraph_35707, paragraph_35776, paragraph_35836, paragraph_35900,
    paragraph_36126, paragraph_36473, paragraph_36553, paragraph_36734,
    paragraph_36749, paragraph_36771, paragraph_36793, paragraph_36810,
    paragraph_36895, paragraph_37042, paragraph_37139, paragraph_37326,
    paragraph_37535, paragraph_37601, paragraph_37693, paragraph_37808,
    paragraph_37873, paragraph_38075, paragraph_38272, paragraph_38356,
    paragraph_38422, paragraph_38502, paragraph_38560, paragraph_38733,
    paragraph_38807, paragraph_38873, paragraph_38965, paragraph_39067,
    paragraph_39240, paragraph_39438, paragraph_39499, paragraph_39696,
    paragraph_39754, paragraph_40056, paragraph_40122, paragraph_40240,
    paragraph_40437, paragraph_40548, paragraph_40624, paragraph_40683,
    paragraph_40939, paragraph_41032, paragraph_41164, paragraph_41226,
    paragraph_41447, paragraph_41848, paragraph_41965, paragraph_42216,
    paragraph_42309, paragraph_42387, paragraph_42439, paragraph_42533,
    paragraph_42632, paragraph_42776, paragraph_42849, paragraph_43346,
    paragraph_43777, paragraph_43925, paragraph_43943, paragraph_43975,
    paragraph_44002, paragraph_44043, paragraph_44069, paragraph_44158,
    paragraph_44222, paragraph_44374, paragraph_44400, paragraph_44489,
    paragraph_44553, paragraph_44705, paragraph_44722, paragraph_44811,
    paragraph_44875, paragraph_45027, paragraph_45049, paragraph_45138,
    paragraph_45202, paragraph_45354, paragraph_45376, paragraph_45469,
    paragraph_45533, paragraph_45685, paragraph_45699, paragraph_45792,
    paragraph_45856, paragraph_46050, paragraph_46260, paragraph_46270,
    paragraph_46304, paragraph_46348, paragraph_46378, paragraph_46391,
    paragraph_46441, paragraph_46959, paragraph_47014, paragraph_47066,
    paragraph_47094, paragraph_47135, paragraph_47165, paragraph_47205,
    paragraph_47291, paragraph_47301, paragraph_47360, paragraph_47496,
    paragraph_47694, paragraph_47759, paragraph_47932, paragraph_48134,
    paragraph_48195, paragraph_48281, paragraph_48336, paragraph_48421,
    paragraph_48431, paragraph_48490, paragraph_48607, paragraph_48637,
    paragraph_48692, paragraph_49050, paragraph_49958, paragraph_50048,
    paragraph_50206, paragraph_50303, paragraph_50439, paragraph_50511,
    paragraph_50674, paragraph_50884, paragraph_50968, paragraph_51358,
    paragraph_51402, paragraph_51436, paragraph_51502, paragraph_51562,
    paragraph_51626, paragraph_51712, paragraph_51746, paragraph_51780,
    paragraph_51871, paragraph_51961, paragraph_52056, paragraph_52122,
    paragraph_52226, paragraph_52286, paragraph_52301, paragraph_52331,
    paragraph_52333, paragraph_52351, paragraph_52358, paragraph_52360,
    paragraph_52374, paragraph_52381, paragraph_52383, paragraph_52400,
    paragraph_52407, paragraph_52409, paragraph_52425, paragraph_52432,
    paragraph_52434, paragraph_52449, paragraph_52456, paragraph_52458,
    paragraph_52476, paragraph_52483, paragraph_52485, paragraph_52500]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
