import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为本服务含千问办公网站软件应用与相关服务
def paragraph_55 : Clause :=
  clause 55 "@55" "49ba767cf9148d2c" [
    express .parties .effect .provider [.«本服务含千问办公网站软件应用与相关服务»]]

-- 注意 · 用户应使用含配置调用连接前读懂全部尤其免责费用赔偿终止与争议
def paragraph_101 : Clause :=
  clause 101 "@101" "acaf7a74bd65ce47" [
    express .user .duty .provider [.«使用含配置调用连接前读懂全部尤其免责费用赔偿终止与争议»],
    express .user .duty .provider [.«立即停止访问下载安装注册使用»] { required := [.«不同意任一条款»] }]

-- 接受 · 访问或下载或安装或注册或登录或其他方式使用服务时，用户对应的效果为视为读懂同意受约束
def paragraph_293 : Clause :=
  clause 293 "@293" "49699de6b1922437" [
    express .user .effect .provider [.«视为读懂同意受约束»]
      { alternatives := [.«访问», .«下载», .«安装», .«注册», .«登录», .«其他方式使用服务»] },
    express .parties .effect .provider [.«协议约束双方»],
    express .user .duty .provider [.«保证有权使实体受约束»] { required := [.«代表实体接受并使用»] },
    express .user .liability .provider [.«承担无权代表全部后果»]
      { required := [.«代表实体接受并使用»],
        excluded := [.«有充分授权»] }]

-- 定义 · 双方对应的效果为两家钉钉及关联方提供对话生成自动操作插件集成听记与硬件联动等含更新
def paragraph_450 : Clause :=
  clause 450 "1.1" "5676e122b4dda9f3" [
    express .parties .effect .provider [.«两家钉钉及关联方提供对话生成自动操作插件集成听记与硬件联动等含更新»]]

-- 用户 · 双方对应的效果为涵盖访问配置购买管理使用等个人法人组织及代表
def paragraph_676 : Clause :=
  clause 676 "1.2" "058ab434510a7e3e" [
    express .parties .effect .provider [.«涵盖访问配置购买管理使用等个人法人组织及代表»]]

-- 输入 · 双方对应的效果为含提供同步粘贴授权访问等命令账户密钥文件数据库及各媒体信息
def paragraph_739 : Clause :=
  clause 739 "1.3" "e1edc4097cc29ada" [
    express .parties .effect .provider [.«含提供同步粘贴授权访问等命令账户密钥文件数据库及各媒体信息»]]

-- 输出 · 双方对应的效果为含生成建议执行传输调用促成的操作文件变更消息请求等结果
def paragraph_850 : Clause :=
  clause 850 "1.4" "fb1e97172c7fb7cf" [
    express .parties .effect .provider [.«含生成建议执行传输调用促成的操作文件变更消息请求等结果»]]

-- 内容 · 双方对应的效果为输入输出合称用户内容
def paragraph_958 : Clause :=
  clause 958 "1.5" "a51b597ccd06a915" [
    express .parties .effect .provider [.«输入输出合称用户内容»]] (sources := [739, 850])

-- 外部 · 双方对应的效果为包括第三方模型接口插件技能支付云通信设备认证等
def paragraph_984 : Clause :=
  clause 984 "1.6" "5a9e462fc8d50c49" [
    express .parties .effect .provider [.«包括第三方模型接口插件技能支付云通信设备认证等»]]

-- 账号 · 双方对应的效果为注册取得绑定的身份凭证
def paragraph_1087 : Clause :=
  clause 1087 "1.7" "9893def93bf098f3" [
    express .parties .effect .provider [.«注册取得绑定的身份凭证»]]

-- 标准 · 双方对应的效果为标准为公有云软件服务含免费个人标准个人高级及企业标准
def paragraph_1126 : Clause :=
  clause 1126 "1.8" "0daeaa669ecd5ed9" [
    express .parties .effect .provider [.«标准为公有云软件服务含免费个人标准个人高级及企业标准»]]

-- 旗舰 · 双方对应的效果为旗舰为公有云企业专网独立实例
def paragraph_1194 : Clause :=
  clause 1194 "1.9" "413dcfd8f7040356" [
    express .parties .effect .provider [.«旗舰为公有云企业专网独立实例»]]

-- 部署 · 双方对应的效果为客户版在组织控制设施主要经内网访问
def paragraph_1252 : Clause :=
  clause 1252 "1.10" "8f4dfe011758d1d8" [
    express .parties .effect .provider [.«客户版在组织控制设施主要经内网访问»],
    express .parties .priority .provider [.«客户版交付支持及权义依订单交付文件»]
      { required := [.«客户环境部署版»] }
      (takesPriority := ["第1章定义第10项"])]
    (needs := ["第1章定义第10项"])

-- 硬件 · 双方对应的效果为联动录音等硬件品牌型号规格支持功能依官方展示
def paragraph_1333 : Clause :=
  clause 1333 "1.11" "294fe9cc1f9f721e" [
    express .parties .effect .provider [.«联动录音等硬件品牌型号规格支持功能依官方展示»]]

-- 订单 · 双方对应的效果为含用户或组织与服务方或授权销售签认的采购订单说明清单附件补充等
def paragraph_1401 : Clause :=
  clause 1401 "1.12" "1b197237250a7c2e" [
    express .parties .effect .provider [.«含用户或组织与服务方或授权销售签认的采购订单说明清单附件补充等»]]

-- 协议 · 双方对应的效果为构成双方使用服务完整协议
def paragraph_1494 : Clause :=
  clause 1494 "2.1" "a4da781505647e27" [
    express .parties .effect .provider [.«构成双方使用服务完整协议»]]

-- 层次 · 双方对应的效果为法律声明隐私及订阅计费说明文档指南使用页面采购补充等共同组成规则
def paragraph_1525 : Clause :=
  clause 1525 "2.2" "4cb5b414ef6c3854" [
    express .parties .effect .provider [.«法律声明隐私及订阅计费说明文档指南使用页面采购补充等共同组成规则»],
    express .parties .priority .provider [.«订单采购约定优先»]
      { alternatives := [.«订单另约», .«企业采购另约»] }
      (takesPriority := ["第2章第2项"]),
    express .parties .effect .provider [.«适用本协议和相关规则»] { excluded := [.«订单另约», .«企业采购另约»] },
    express .parties .priority .provider [.«其他文件依明确指定优先»]
      { required := [.«其他文件不一致», .«平台明确指定优先»],
        excluded := [.«订单另约», .«企业采购另约»] }
      (takesPriority := ["第2章第2项"])]
    (needs := ["第2章第2项", "千问办公隐私政策@AQWOP", "法律声明@AQWOL", "订单及相关规则"])

-- 修改 · 法律监管需要或业务发展或产品调整或风险控制或安全治理或技术更新或商业安排时，平台有权随时修改协议及规则
def paragraph_1719 : Clause :=
  clause 1719 "2.3" "79d68d9a4c95fcab" [
    express .provider .power .user [.«随时修改协议及规则»]
      { alternatives := [.«法律监管需要», .«业务发展», .«产品调整», .«风险控制», .«安全治理», .«技术更新», .«商业安排»] },
    express .provider .permission .user [.«以公告弹窗邮件控制台官网等合理通知»],
    express .parties .effect .provider [.«自公布或通知日生效»] { excluded := [.«另有明确说明»] }]

-- 同意 · 修订后继续使用时，用户对应的效果为视为接受修订
def paragraph_1849 : Clause :=
  clause 1849 "2.4" "ad6025d9c01d4462" [
    express .user .effect .provider [.«视为接受修订»] { required := [.«修订后继续使用»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意修订»] },
    express .provider .noDuty .user [.«就变更单独补偿»]]

-- 提供 · 双方对应的效果为钉钉科技及钉钉中国与关联公司提供
def paragraph_1938 : Clause :=
  clause 1938 "3.1" "039152f1d934b474" [
    express .parties .effect .provider [.«钉钉科技及钉钉中国与关联公司提供»]]

-- 许可 · 遵守协议时，用户可授权范围有限可撤非独占不可转让及再许可使用
def paragraph_1979 : Clause :=
  clause 1979 "3.2" "bc4dbcc495c62136" [
    express .user .permission .provider [.«授权范围有限可撤非独占不可转让及再许可使用»] { required := [.«遵守协议»] }]

-- 保留 · 双方对应的效果为服务全部知产改进衍生权益归平台或权利人并保留未授权益
def paragraph_2045 : Clause :=
  clause 2045 "3.3" "6f75280020ba0724" [
    express .parties .effect .provider [.«服务全部知产改进衍生权益归平台或权利人并保留未授权益»]]

-- 禁止 · 下列禁止针对服务和输出中相应内容
def paragraph_2119 : Clause :=
  clause 2119 "3.4" "b16ba56edf8645f9" [] (reason := "下列禁止针对服务和输出中相应内容")

-- 处分 · 用户不得出售出租出借转让分发再许可服务
def paragraph_2128 : Clause :=
  clause 2128 "3.4(1)" "1a83ab950e920aaf" [
    express .user .ban .provider [.«出售出租出借转让分发再许可服务»]] (sources := [2119])

-- 复制 · 用户不得复制修改改编翻译逆向反编译反汇编或试取源码参数提示策略架构接口安全机制
def paragraph_2155 : Clause :=
  clause 2155 "3.4(2)" "c070e5fcb29fa1f5" [
    express .user .ban .provider [.«复制修改改编翻译逆向反编译反汇编或试取源码参数提示策略架构接口安全机制»]] (sources := [2119])

-- 防护 · 用户不得绕过破坏测试探测规避削弱访问限流安全过滤使用或计费机制
def paragraph_2222 : Clause :=
  clause 2222 "3.4(3)" "ffc2ee68d1f5b8ae" [
    express .user .ban .provider [.«绕过破坏测试探测规避削弱访问限流安全过滤使用或计费机制»]] (sources := [2119])

-- 竞争 · 用户不得用服务开发训练优化蒸馏增强或验证竞争产品模型服务数据集
def paragraph_2280 : Clause :=
  clause 2280 "3.4(4)" "11307ef42e408036" [
    express .user .ban .provider [.«用服务开发训练优化蒸馏增强或验证竞争产品模型服务数据集»]] (sources := [2119])

-- 测评 · 排除事先书面同意时，用户不得基准压力公开评测或披露测试结果
def paragraph_2330 : Clause :=
  clause 2330 "3.4(5)" "d677f8851595e529" [
    express .user .ban .provider [.«基准压力公开评测或披露测试结果»]
      { excluded := [.«事先书面同意»] }] (sources := [2119])

-- 声明 · 用户不得删除掩盖修改服务或输出版权商标专利免责等声明
def paragraph_2378 : Clause :=
  clause 2378 "3.4(6)" "3075b5f139346653" [
    express .user .ban .provider [.«删除掩盖修改服务或输出版权商标专利免责等声明»]] (sources := [2119])

-- 原理 · 平台可能据输入状态权限插件外部等自动生成指令脚本与操作结果
def paragraph_2447 : Clause :=
  clause 2447 "4.1" "224a436c9f36ecaa" [
    express .provider .possibility .user [.«据输入状态权限插件外部等自动生成指令脚本与操作结果»]]

-- 归属 · 未及时制止按字面或要求有合理干预机会分读
def paragraph_2553 : Clause :=
  clause 2553 "4.2" "03eed1d66b34233a" [
    express .provider .possibility .user [.«访问设备文件浏览器会话网络第三方账户接口数据库云等»],
    express .user .effect .provider [.«视作本人发起或许可»]
      { required := [.«环境资源操作»],
        alternatives := [.«已启用», .«已授权», .«已确认», .«已配置»] },
    express .user .liability .provider [.«负全部风险后果责任»]
      { required := [.«环境资源操作»],
        alternatives := [.«已启用», .«已授权», .«已确认», .«已配置»] },
    express .user .effect .provider [.«视作本人发起或许可»]
      { required := [.«环境资源操作», .«未及时制止»] } (reading := .literalOmission),
    express .user .liability .provider [.«负全部风险后果责任»]
      { required := [.«环境资源操作», .«未及时制止»] } (reading := .literalOmission),
    express .user .effect .provider [.«视作本人发起或许可»]
      { required := [.«环境资源操作», .«未及时制止», .«有合理制止机会»] } (reading := .stopOpportunity),
    express .user .liability .provider [.«负全部风险后果责任»]
      { required := [.«环境资源操作», .«未及时制止», .«有合理制止机会»] } (reading := .stopOpportunity)]

-- 限制 · 以下列举人工智能及代理自动化固有风险
def paragraph_2728 : Clause :=
  clause 2728 "4.3" "66a4544018109c25" [] (reason := "以下列举人工智能及代理自动化固有风险")

-- 重复 · 双方可能误解幻觉错误重复执行与超支等
def paragraph_2764 : Clause :=
  clause 2764 "4.3(1)" "656459790f8d4173" [
    express .parties .possibility .provider [.«误解幻觉错误重复执行与超支等»]] (sources := [2728])

-- 错误 · 双方可能输出错误遗漏不当误导或缺上下文
def paragraph_2801 : Clause :=
  clause 2801 "4.3(2)" "70ea0f404773f561" [
    express .parties .possibility .provider [.«输出错误遗漏不当误导或缺上下文»]] (sources := [2728])

-- 感知 · 双方可能有限创造情感情境能力可致输出模式化重复误读
def paragraph_2854 : Clause :=
  clause 2854 "4.3(3)" "e4d1e436e58a2761" [
    express .parties .possibility .provider [.«有限创造情感情境能力可致输出模式化重复误读»]] (sources := [2728])

-- 偏见 · 双方可能输出体现训练集历史社会偏见
def paragraph_2918 : Clause :=
  clause 2918 "4.3(4)" "8028ea029e3b3c24" [
    express .parties .possibility .provider [.«输出体现训练集历史社会偏见»]] (sources := [2728])

-- 变化 · 双方可能同输入随时间环境模型得不同输出
def paragraph_2970 : Clause :=
  clause 2970 "4.3(5)" "4b527cac329684a4" [
    express .parties .possibility .provider [.«同输入随时间环境模型得不同输出»]] (sources := [2728])

-- 文件 · 文件操作或系统配置或代码运行或外部通信时，双方可能因误解上下文幻觉故障等误删改覆盖发送或不可恢复丢失
def paragraph_3004 : Clause :=
  clause 3004 "4.3(6)" "69d6aeac57ddb2af" [
    express .parties .possibility .provider [.«因误解上下文幻觉故障等误删改覆盖发送或不可恢复丢失»]
      { alternatives := [.«文件操作», .«系统配置», .«代码运行», .«外部通信»] }] (sources := [2728])

-- 措施 · 用户应建维隔离最小权限人工复核高风险双确认限额备份等必要措施
def paragraph_3114 : Clause :=
  clause 3114 "4.4" "f13cda556fedff96" [
    express .user .duty .provider [.«建维隔离最小权限人工复核高风险双确认限额备份等必要措施»],
    express .user .liability .provider [.«自担损失»]
      { alternatives := [.«缺必要措施致损», .«未隔离导致泄露损坏误删或不可恢复丢失»] },
    express .user .advice .provider [.«尽量隔离且避免直连重要文件核心目录或生产环境»],
    express .user .duty .provider [.«负责部署环境及设施网络安全权限备份日常运行»] { required := [.«用户控制部署环境»] },
    express .organization .duty .provider [.«负责部署环境及设施网络安全权限备份日常运行»] { required := [.«组织控制部署环境»] }]

-- 延伸 · 平台基于用户指令操作时，用户对应的效果为视为用户操作延伸、控制并负责记录及结果
def paragraph_3394 : Clause :=
  clause 3394 "4.5" "9a62819cd6f3306d" [
    express .user .effect .provider [.«视为用户操作延伸», .«控制并负责记录及结果»] { required := [.«平台基于用户指令操作»] },
    express .provider .possibility .user [.«提供安全确认告警建议风控限制»],
    express .provider .disclaimer .user [.«辅助措施保证安全合法准确适用无害或承担使用后果»]]

-- 判断 · 法律财务等重大个人影响场景时，用户不得依赖服务代替独立判断或专家咨询
def paragraph_3626 : Clause :=
  clause 3626 "4.6" "4ec4abe4077f70d4" [
    express .user .ban .provider [.«依赖服务代替独立判断或专家咨询»] { required := [.«法律财务等重大个人影响场景»] },
    express .user .duty .provider [.«咨询专业人士»] { required := [.«拟将输出用于重大决定»] }]

-- 承诺 · 输出含承诺赔偿保证和解道歉退款等时，双方对应的效果为模型内容不代表真实意思且不约束平台
def paragraph_3776 : Clause :=
  clause 3776 "4.7" "f805e2824e0dd0b3" [
    express .parties .effect .provider [.«模型内容不代表真实意思且不约束平台»] { required := [.«输出含承诺赔偿保证和解道歉退款等»] },
    express .user .ban .provider [.«据模型内容主张权利或要求平台履约»] { required := [.«输出含承诺赔偿保证和解道歉退款等»] },
    express .user .liability .provider [.«负全部决策行为风险»] { required := [.«基于输出行动»] }]

-- 身份 · 使用服务时，用户应注册账号或绑定所列凭证并确保资料真实准确完整及时更新
def paragraph_3941 : Clause :=
  clause 3941 "5.1" "83e0c23ea2dbdf13" [
    express .user .duty .provider [.«注册账号或绑定所列凭证并确保资料真实准确完整及时更新»] { required := [.«使用服务»] }]

-- 凭证 · 用户承担的责任为各类账号密钥及认证信息保管全责
def paragraph_4012 : Clause :=
  clause 4012 "5.2" "ef28c58a2178cb8b" [
    express .user .liability .provider [.«各类账号密钥及认证信息保管全责»],
    express .provider .disclaimer .user [.«账号凭证或数据泄露盗用滥用超额计费非法访问等损失»]
      { alternatives := [.«保管不善», .«共享», .«授权不当», .«配置错误», .«环境泄露», .«恶意软件攻击», .«社工攻击», .«第三方原因»] }]

-- 账号 · 排除平台书面同意时，用户应限本人或合法授权内部人员使用
def paragraph_4167 : Clause :=
  clause 4167 "5.3" "cbf0f1556bdc837f" [
    express .user .duty .provider [.«限本人或合法授权内部人员使用»] { excluded := [.«平台书面同意»] },
    express .user .ban .provider [.«出借出租出售转让账号或允许未经授权第三方使用»]]

-- 处置 · 安全合规或风控或计费原因或异常活动或滥用或投诉或涉嫌违法违规或其他合理原因时，平台有权核验身份、限制功能、暂停访问、冻结、注销、拒绝服务或采取其他措施
def paragraph_4239 : Clause :=
  clause 4239 "5.4" "06f739fdec50ee66" [
    express .provider .power .user [.«核验身份», .«限制功能», .«暂停访问», .«冻结», .«注销», .«拒绝服务或采取其他措施»]
      { alternatives := [.«安全合规或风控», .«计费原因», .«异常活动», .«滥用», .«投诉», .«涉嫌违法违规», .«其他合理原因»] },
    express .provider .disclaimer .user [.«上述账号措施责任»]
      { alternatives := [.«安全合规或风控», .«计费原因», .«异常活动», .«滥用», .«投诉», .«涉嫌违法违规», .«其他合理原因»] }]

-- 组织 · 用户可代表组织买计划建空间邀成员
def paragraph_4335 : Clause :=
  clause 4335 "5.5" "4d4bff441a8a5ff3" [
    express .user .permission .provider [.«代表组织买计划建空间邀成员»],
    express .user .effect .provider [.«声明已获授权»]
      { alternatives := [.«代表组织购买», .«代表组织加入», .«作为成员加入组织»] },
    express .organization .liability .provider [.«对所有关联用户无论授权否的活动费用与数据合规全责»]
      { alternatives := [.«代表组织购买», .«代表组织加入»] },
    express .user .effect .provider [.«同意向管理员披露账户信息与活动数据并接受暂停限制配额等操作»]
      { required := [.«作为成员加入组织»] },
    express .user .liability .provider [.«与组织连带承担账户活动和费用»] { required := [.«作为成员加入组织»] }]

-- 关联 · 特定服务时，用户可能须依指引注册或关联阿里云账号
def paragraph_4538 : Clause :=
  clause 4538 "5.6" "d74464fb6cea2f3a" [
    express .user .possibility .provider [.«须依指引注册或关联阿里云账号»] { required := [.«特定服务»] },
    express .user .duty .provider [.«同守云服务协议»] { required := [.«关联后使用阿里云账号和服务»] },
    express .provider .possibility .user [.«必要范围内与阿里云等交换账号标识订阅状态计费信息»] { required := [.«已关联阿里云»] },
    express .provider .effect .user [.«收用相关操作功能数据用于运营计费核验风控与不可复原匿名统计»]
      { required := [.«处于云账户关联场景»] }]
    (needs := ["阿里云服务协议"])

-- 听记 · 使用千问办公听记时，用户应关联或创建钉钉账号
def paragraph_4746 : Clause :=
  clause 4746 "5.7" "f89b909ca05566f4" [
    express .user .duty .provider [.«关联或创建钉钉账号»] { required := [.«使用千问办公听记»] },
    express .provider .duty .user [.«关联前取得主动授权»] { required := [.«办理听记关联»] },
    express .provider .effect .user [.«核验后关联»] { required := [.«办理听记关联», .«已注册钉钉», .«主动授权»] },
    express .provider .effect .user [.«生成仅供该功能未激活账号且不自动成为钉钉客户端用户»]
      { required := [.«办理听记关联», .«主动授权»],
        excluded := [.«已注册钉钉»] },
    express .provider .duty .user [.«仅在核验创建匹配展示中处理手机验证码钉钉标识头像昵称»] { required := [.«办理听记关联»] },
    express .provider .effect .user [.«同步录音转写纪要热词等至钉钉听记»] { required := [.«听记已关联»] },
    express .parties .effect .provider [.«两端听记同一主体»]] (needs := ["第10章第7项", "千问办公隐私政策@AQWOP"])

-- 年龄 · 双方对应的效果为主要面向成年人
def paragraph_5021 : Clause :=
  clause 5021 "5.8" "84d5088f612c9b61" [
    express .parties .effect .provider [.«主要面向成年人»],
    express .minor .duty .provider [.«监护陪同指导阅读并同意后使用», .«指导下谨慎使用听记»] { required := [.«未满十八岁»] }]

-- 定价 · 双方可能服务含免费及收费
def paragraph_5156 : Clause :=
  clause 5156 "6.1" "097343137bd3f8ea" [
    express .parties .possibility .provider [.«服务含免费及收费»],
    express .parties .priority .provider [.«收费权益价以官方公布订购时有效标准为准»]
      (takesPriority := ["第6章第1项"])]
    (needs := ["第6章第1项"])

-- 积分 · 双方适用顺序为套餐积分增减余额结算依界面系统记录
def paragraph_5229 : Clause :=
  clause 5229 "6.2" "ffb3de33c649ded2" [
    express .parties .priority .provider [.«套餐积分增减余额结算依界面系统记录»] (takesPriority := ["第6章第2项"]),
    express .parties .effect .provider [.«效期依产品页或订单»],
    express .parties .effect .provider [.«未用权益积分清零不延退或换»] { required := [.«到期»] },
    express .user .duty .provider [.«效期内及时使用»]] (needs := ["第6章第2项"])

-- 停供 · 未按约付款或套餐到期或积分不足或耗尽时，平台有权停止服务
def paragraph_5389 : Clause :=
  clause 5389 "6.3" "16bf963500c82131" [
    express .provider .power .user [.«停止服务»] { alternatives := [.«未按约付款», .«套餐到期», .«积分不足或耗尽»] },
    express .provider .claim .user [.«追究欠费责任»] { required := [.«欠费»] }]

-- 优惠 · 平台可能按活动规则一次折扣赠积分等
def paragraph_5458 : Clause :=
  clause 5458 "6.4" "ad4f27e45461ec1f" [
    express .provider .possibility .user [.«按活动规则一次折扣赠积分等»],
    express .provider .disclaimer .user [.«保证享受»],
    express .user .permission .provider [.«享受优惠»] { required := [.«期间新购»] },
    express .user .effect .provider [.«已购不返差价»] { required := [.«优惠前已购»] },
    express .user .liability .provider [.«自负提前终止后果»] { required := [.«用户操作导致优惠提前终止»] }]

-- 调整 · 用户被建议到期前及时续费
def paragraph_5606 : Clause :=
  clause 5606 "6.5" "b1e8b96f96344be4" [
    express .user .advice .provider [.«到期前及时续费»],
    express .provider .power .user [.«调整服务内容产品体系»],
    express .provider .duty .user [.«提前经官网消息邮件等通知»] { required := [.«调整服务产品»] },
    express .parties .duty .provider [.«按新标准履行»] { required := [.«续费时调整已生效»] },
    express .user .effect .provider [.«视为同意调整»] { required := [.«调整后继续使用»] },
    express .user .duty .provider [.«停止使用»] { required := [.«不同意调整»] }]

-- 退费 · 排除平台明确书面另诺或订单另约或法律另定时，双方对应的效果为已付不退且已用资源积分不补发折现
def paragraph_5745 : Clause :=
  clause 5745 "6.6" "9b3df8a7333b09b9" [
    express .parties .effect .provider [.«已付不退且已用资源积分不补发折现»]
      { excluded := [.«平台明确书面另诺», .«订单另约», .«法律另定»] },
    express .user .duty .provider [.«支付已发生费用»]
      { alternatives := [.«调用执行任务效果不如预期», .«第三方限制环境故障误操作模型偏差致损»] },
    express .parties .effect .provider [.«不退补已用套餐积分»]
      { alternatives := [.«调用执行任务效果不如预期», .«第三方限制环境故障误操作模型偏差致损»] }]

-- 预算 · 用户应自设预算限额监控
def paragraph_5912 : Clause :=
  clause 5912 "6.7" "b47376fb699657d5" [
    express .user .duty .provider [.«自设预算限额监控»],
    express .provider .disclaimer .user [.«超额费用资源耗尽中断或经济损失»]
      { alternatives := [.«未设或未妥管额度权限密钥致损», .«自动任务或循环调用致损»] }]

-- 条件 · 用户应自备维持设备系统网络防护等并负担费用
def paragraph_6000 : Clause :=
  clause 6000 "6.8" "1da674b29cb7513b" [
    express .user .duty .provider [.«自备维持设备系统网络防护等并负担费用»]]

-- 听记 · 双方对应的效果为听记含免费及付费功能
def paragraph_6058 : Clause :=
  clause 6058 "6.9" "7346afb7b1173ce7" [
    express .parties .effect .provider [.«听记含免费及付费功能»],
    express .parties .priority .provider [.«听记收费价格权益依购买页或另行公示»]
      (takesPriority := ["第6章第9项"])]
    (needs := ["第6章第9项"])

-- 输入 · 用户承担的责任为独担输入及使用行为全责
def paragraph_6142 : Clause :=
  clause 6142 "7.1" "e62c0577952827af" [
    express .user .liability .provider [.«独担输入及使用行为全责»],
    express .user .duty .provider [.«作出下列保证»]]

-- 权利 · 用户应保证有权或获充分必要有效授权
def paragraph_6181 : Clause :=
  clause 6181 "7.1(1)" "5ca7822f3df05667" [
    express .user .duty .provider [.«保证有权或获充分必要有效授权»]] (sources := [6142])

-- 合法 · 用户应保证提交处理共享授权访问等不违法违约违反保密或侵权
def paragraph_6214 : Clause :=
  clause 6214 "7.1(2)" "ef60786c51483b31" [
    express .user .duty .provider [.«保证提交处理共享授权访问等不违法违约违反保密或侵权»]] (sources := [6142])

-- 合规 · 输入涉及个人信息等受监管数据时，用户应自行完成必要通知同意授权评估备案和合规措施
def paragraph_6293 : Clause :=
  clause 6293 "7.1(3)" "7798b61f8ae55e00" [
    express .user .duty .provider [.«自行完成必要通知同意授权评估备案和合规措施»]
      { required := [.«输入涉及个人信息等受监管数据»] }] (sources := [6142])

-- 备份 · 用户应建立维持备份机制定期备份重要数据文件配置
def paragraph_6392 : Clause :=
  clause 6392 "7.1(4)" "e229bf0838784ce5" [
    express .user .duty .provider [.«建立维持备份机制定期备份重要数据文件配置»],
    express .parties .possibility .provider [.«操作中因技术或误解幻觉等误删改覆盖丢失»]] (sources := [6142])

-- 授权 · 用于提供维护安全排障执行生成计费审计投诉滥用检测合规之一且订单政策与法律允许且必要范围时，平台可必要处理输入输出及相关使用数据
def paragraph_6509 : Clause :=
  clause 6509 "7.2" "1a401549bb049fc9" [
    express .provider .permission .user [.«必要处理输入输出及相关使用数据»]
      { required := [.«用于提供维护安全排障执行生成计费审计投诉滥用检测合规之一», .«订单政策与法律允许», .«必要范围»] },
    express .external .permission .user [.«必要处理输入输出及相关使用数据»]
      { required := [.«提供服务所必需受托方», .«用于提供维护安全排障执行生成计费审计投诉滥用检测合规之一», .«订单政策与法律允许», .«必要范围»] },
    express .parties .effect .provider [.«许可不转让用户内容知产且不含使用内容训练模型或改进优化产品»]]

-- 灭失 · 用户应自备重要数据
def paragraph_6668 : Clause :=
  clause 6668 "7.3" "135a5a65fe105dc3" [
    express .user .duty .provider [.«自备重要数据»],
    express .provider .noDuty .user [.«恢复数据»] { required := [.«数据删除篡改损坏覆盖不可恢复误传误公开或丢失»] },
    express .provider .disclaimer .user [.«赔偿»] { required := [.«数据删除篡改损坏覆盖不可恢复误传误公开或丢失»] }]

-- 复查 · 用户应对输出及全部执行结果独立充分及时人工审核验证判断
def paragraph_6767 : Clause :=
  clause 6767 "7.4" "ebd4830987ef015a" [
    express .user .duty .provider [.«对输出及全部执行结果独立充分及时人工审核验证判断»]]

-- 排除 · 下列不保证事项涉及输出内容及执行结果
def paragraph_6928 : Clause :=
  clause 6928 "7.5" "209f3e454a37a53b" [] (reason := "下列不保证事项涉及输出内容及执行结果")

-- 真实 · 平台声明免于承担准确真实完整可靠最新无误保证
def paragraph_6948 : Clause :=
  clause 6948 "7.5(1)" "21636b6676c2562f" [
    express .provider .disclaimer .user [.«准确真实完整可靠最新无误保证»]] (sources := [6928])

-- 用途 · 平台声明免于承担符合目的场景预期或行业规范保证
def paragraph_6970 : Clause :=
  clause 6970 "7.5(2)" "d883d13a4fb27cbf" [
    express .provider .disclaimer .user [.«符合目的场景预期或行业规范保证»]] (sources := [6928])

-- 风险 · 平台声明免于承担无风险错误损失争议监管或安全事件保证
def paragraph_6992 : Clause :=
  clause 6992 "7.5(3)" "b87039bf33321d6f" [
    express .provider .disclaimer .user [.«无风险错误损失争议监管或安全事件保证»]] (sources := [6928])

-- 专业 · 平台声明免于承担适合作为法律医疗金融等专业意见依据保证
def paragraph_7024 : Clause :=
  clause 7024 "7.5(4)" "9c34724ae5afbc13" [
    express .provider .disclaimer .user [.«适合作为法律医疗金融等专业意见依据保证»]] (sources := [6928])

-- 标识 · 生成合成内容且功能技术支持时，平台应依法依标添加生成标识
def paragraph_7066 : Clause :=
  clause 7066 "7.6" "e9f06df7fbe3cfbd" [
    express .provider .duty .user [.«依法依标添加生成标识»] { required := [.«生成合成内容», .«功能技术支持»] },
    express .user .duty .provider [.«显著标识或提示人工生成合成»] { required := [.«使用发布传播生成内容»] },
    express .user .ban .provider [.«删除篡改隐匿标识»] { excluded := [.«另有约定»] },
    express .user .duty .provider [.«另以显著方式标识提示»] { required := [.«特定场景需去显式标识», .«传播或使用»] },
    express .user .liability .provider [.«自负未标识所生使用责任»] { required := [.«未履行标识义务»] }]

-- 听记 · 使用千问办公听记时，双方可能录音受环境噪音网络设备影响
def paragraph_7302 : Clause :=
  clause 7302 "7.7" "823e8cb6a39a64e0" [
    express .parties .possibility .provider [.«录音受环境噪音网络设备影响»] { required := [.«使用千问办公听记»] },
    express .parties .effect .provider [.«转写纪要问答仅参考不代表完整准确记录»] { required := [.«使用千问办公听记»] },
    express .user .duty .provider [.«核对原始录音»] { required := [.«听记涉及重要事项»] },
    express .user .ban .provider [.«仅凭转写或纪要决策»] { required := [.«听记涉及重要事项»] },
    express .user .permission .provider [.«通过所列联系方式反馈»] { required := [.«认为相关生成内容违法违规»] },
    express .provider .duty .user [.«依规处理»] { required := [.«收到听记违规反馈»] }]

-- 训练 · 排除规定目的必要技术日志或不可复原匿名统计时，平台不得使用用户内容或相关使用数据训练改进优化己方或第三方模型产品
def paragraph_7508 : Clause :=
  clause 7508 "7.8" "cff29fa9af18ab0a" [
    express .provider .ban .user [.«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品»]
      { excluded := [.«规定目的必要技术日志», .«不可复原匿名统计»] },
    express .external .ban .user [.«使用用户内容或相关使用数据训练改进优化己方或第三方模型产品»]
      { required := [.«提供服务所必需受托方»],
        excluded := [.«规定目的必要技术日志», .«不可复原匿名统计»] },
    express .parties .effect .provider [.«不视为本条训练改进优化使用»]
      { alternatives := [.«规定目的必要技术日志», .«不可复原匿名统计»] }]

-- 工具 · 平台可能使用自有或指定服务商模型、允许接入调用使用第三方插件技能脚本等
def paragraph_7661 : Clause :=
  clause 7661 "8.1" "9ef27fa6ec5e3263" [
    express .provider .possibility .user [.«使用自有或指定服务商模型», .«允许接入调用使用第三方插件技能脚本等»],
    express .organization .possibility .provider [.«自配模型密钥端点或自部署模型»] { required := [.«特定企业产品版本»] },
    express .user .duty .provider [.«查阅遵守能力广场协议»]
      { required := [.«使用扩展能力广场»] }]
    (needs := ["千问办公扩展能力广场服务协议所链开放平台版本@AQWOS"])

-- 自选 · 用户或组织自选配置启用第三方服务时，平台对应的效果为仅提供技术兼容连接或展示入口
def paragraph_7881 : Clause :=
  clause 7881 "8.2" "424290b69b959145" [
    express .provider .effect .user [.«仅提供技术兼容连接或展示入口»] { required := [.«用户或组织自选配置启用第三方服务»] },
    express .provider .effect .user [.«非提供者代理担保或共同责任人»]
      { required := [.«用户或组织自选配置启用第三方服务»],
        excluded := [.«平台明确书面另说»] }]

-- 三方 · 用户应自查遵守第三方条款政策许可收费规范安全要求
def paragraph_7975 : Clause :=
  clause 7975 "8.3" "f58e649ce82447c5" [
    express .user .duty .provider [.«自查遵守第三方条款政策许可收费规范安全要求»],
    express .user .liability .provider [.«承担第三方服务问题所致损失索赔纠纷责任»]] (needs := ["第三方服务相关协议"])

-- 扩展 · 双方可能第三方扩展有恶意内容等安全隐患
def paragraph_8116 : Clause :=
  clause 8116 "8.4" "41fc3799284f767d" [
    express .parties .possibility .provider [.«第三方扩展有恶意内容等安全隐患»],
    express .user .duty .provider [.«充分审查代码权限检测安全验证来源评估风险»],
    express .user .liability .provider [.«自担扩展所致损失»] { required := [.«安装启用授权或使用插件技能脚本致损»] }]

-- 接入 · 用户自配接入资源时，用户应自选授权付费评估流向确保合法来源保密限权守法
def paragraph_8266 : Clause :=
  clause 8266 "8.5" "c98a14ae9f5f3772" [
    express .user .duty .provider [.«自选授权付费评估流向确保合法来源保密限权守法»] { required := [.«用户自配接入资源»] },
    express .user .liability .provider [.«承担自配风险与责任»] { required := [.«用户自配接入资源»] },
    express .organization .duty .provider [.«自选授权付费评估流向确保合法来源保密限权守法»] { required := [.«组织自配接入资源»] },
    express .organization .liability .provider [.«承担自配风险与责任»] { required := [.«组织自配接入资源»] }]

-- 争议 · 法律允许且使用第三方服务产生争议时，双方对应的效果为用户与第三方直接争议
def paragraph_8438 : Clause :=
  clause 8438 "8.6" "12b578f9ee9c15f5" [
    express .parties .effect .provider [.«用户与第三方直接争议»] { required := [.«法律允许», .«使用第三方服务产生争议»] },
    express .user .effect .provider [.«不可撤销免平台相关索赔罚款赔偿等责任»]
      { required := [.«法律允许», .«使用第三方服务产生争议»] }]

-- 内容 · 下列制作复制发布禁止涵盖违法信息与外部链接
def paragraph_8562 : Clause :=
  clause 8562 "9.1" "c20746d39628d088" [] (reason := "下列制作复制发布禁止涵盖违法信息与外部链接")

-- 原则 · 用户不得反基本原则违法信息或外链
def paragraph_8615 : Clause :=
  clause 8615 "9.1(1)" "b0fcab1697ac203e" [
    express .user .ban .provider [.«反基本原则违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 国安 · 用户不得危国安泄密颠覆分裂违法信息或外链
def paragraph_8634 : Clause :=
  clause 8634 "9.1(2)" "533a49dead3df309" [
    express .user .ban .provider [.«危国安泄密颠覆分裂违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 荣誉 · 用户不得损害国家荣誉利益违法信息或外链
def paragraph_8668 : Clause :=
  clause 8668 "9.1(3)" "b9fcdd0c55b48cca" [
    express .user .ban .provider [.«损害国家荣誉利益违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 英烈 · 用户不得歪曲亵渎等侵害英烈人格权益违法信息或外链
def paragraph_8684 : Clause :=
  clause 8684 "9.1(4)" "df294360f60d407b" [
    express .user .ban .provider [.«歪曲亵渎等侵害英烈人格权益违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 恐怖 · 用户不得宣扬煽动恐怖极端违法信息或外链
def paragraph_8742 : Clause :=
  clause 8742 "9.1(5)" "a9f7ba791e2baf4a" [
    express .user .ban .provider [.«宣扬煽动恐怖极端违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 民族 · 用户不得煽恨歧视破坏民族团结违法信息或外链
def paragraph_8777 : Clause :=
  clause 8777 "9.1(6)" "5dc9af2a9db35208" [
    express .user .ban .provider [.«煽恨歧视破坏民族团结违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教迷信违法信息或外链
def paragraph_8802 : Clause :=
  clause 8802 "9.1(7)" "5a3ff4abc4404bde" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 谣言 · 用户不得造谣扰序违法信息或外链
def paragraph_8827 : Clause :=
  clause 8827 "9.1(8)" "b78eb5138098f448" [
    express .user .ban .provider [.«造谣扰序违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 淫秽 · 用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪违法信息或外链
def paragraph_8850 : Clause :=
  clause 8850 "9.1(9)" "6eb83522f7524a41" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 侵权 · 用户不得侮辱诽谤侵害隐私名誉等权益违法信息或外链
def paragraph_8882 : Clause :=
  clause 8882 "9.1(10)" "9049341e0f12e6c3" [
    express .user .ban .provider [.«侮辱诽谤侵害隐私名誉等权益违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 流量 · 用户不得数据流量造假刷量炒作违法信息或外链
def paragraph_8915 : Clause :=
  clause 8915 "9.1(11)" "2d0d34f90d311589" [
    express .user .ban .provider [.«数据流量造假刷量炒作违法信息或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 其他 · 用户不得其他法律行政法规禁止内容或外链
def paragraph_8945 : Clause :=
  clause 8945 "9.1(12)" "19c60b48765bc412" [
    express .user .ban .provider [.«其他法律行政法规禁止内容或外链»] (ways := [.make, .copy, .publish])] (sources := [8562])

-- 活动 · 用户不得使用服务进行非法侵权欺诈骚扰滥用破坏误导等不当活动
def paragraph_8966 : Clause :=
  clause 8966 "9.2" "3438e33af377bfcc" [
    express .user .ban .provider [.«使用服务进行非法侵权欺诈骚扰滥用破坏误导等不当活动»] (ways := [.direct, .instruct, .induce, .allow])]

-- 访问 · 用户不得越权访问干扰控制监控第三方系统数据设备等
def paragraph_9051 : Clause :=
  clause 9051 "9.2(1)" "8ca241cd9d028732" [
    express .user .ban .provider [.«越权访问干扰控制监控第三方系统数据设备等»]] (sources := [8966])

-- 绕过 · 用户不得绕过验证访问认证支付反爬限流技术措施
def paragraph_9115 : Clause :=
  clause 9115 "9.2(2)" "0553c90a5fe89ab4" [
    express .user .ban .provider [.«绕过验证访问认证支付反爬限流技术措施»]] (sources := [8966])

-- 操纵 · 用户不得批量操作刷量刷单等平台操纵
def paragraph_9161 : Clause :=
  clause 9161 "9.2(3)" "3f03248312883554" [
    express .user .ban .provider [.«批量操作刷量刷单等平台操纵»]] (sources := [8966])

-- 消息 · 用户不得发送垃圾钓鱼恶意营销骚扰虚假冒充信息
def paragraph_9216 : Clause :=
  clause 9216 "9.2(4)" "03476110e3ac1a16" [
    express .user .ban .provider [.«发送垃圾钓鱼恶意营销骚扰虚假冒充信息»]] (sources := [8966])

-- 秘密 · 用户不得处理收集传输披露无权处理的个人敏感秘密机密信息
def paragraph_9255 : Clause :=
  clause 9255 "9.2(5)" "a51df16cb6fb4702" [
    express .user .ban .provider [.«处理收集传输披露无权处理的个人敏感秘密机密信息»]] (sources := [8966])

-- 录音 · 覆盖录制、上传、转写、标注、存储或分享，按欠缺任一要件或没有任何依据分读
def paragraph_9297 : Clause :=
  clause 9297 "9.2(6)" "5b87a3222aa06340" [
    express .user .ban .provider [.«处理含他人权益内容的录音»]
      { required := [.«含他人权益内容的录音»],
        excluded := [.«相关人同意»] } (reading := .recordingBoth),
    express .user .ban .provider [.«处理含他人权益内容的录音»]
      { required := [.«含他人权益内容的录音»],
        excluded := [.«有其他合法基础»] } (reading := .recordingBoth),
    express .user .ban .provider [.«处理含他人权益内容的录音»]
      { required := [.«含他人权益内容的录音»],
        excluded := [.«相关人同意», .«有其他合法基础»] } (reading := .recordingEither),
    express .user .ban .provider [.«利用服务侵犯他人隐私个人信息权益»]] (sources := [8966])

-- 危害 · 用户不得生成传播执行有害程序
def paragraph_9388 : Clause :=
  clause 9388 "9.2(7)" "4e3624f537480982" [
    express .user .ban .provider [.«生成传播执行有害程序»]] (sources := [8966])

-- 风险 · 排除充分人类监督时，用户不得用于高风险伤害重大财损环境损害或关键业务中断场景
def paragraph_9426 : Clause :=
  clause 9426 "9.2(8)" "28eeb8429ac52299" [
    express .user .ban .provider [.«用于高风险伤害重大财损环境损害或关键业务中断场景»] { excluded := [.«充分人类监督»] },
    express .user .ban .provider [.«用于高风险伤害重大财损环境损害或关键业务中断场景»] { excluded := [.«冗余控制»] },
    express .user .ban .provider [.«用于高风险伤害重大财损环境损害或关键业务中断场景»] { excluded := [.«专业保障»] },
    express .user .ban .provider [.«用于高风险伤害重大财损环境损害或关键业务中断场景»]
      { excluded := [.«法律允许»] }] (sources := [8966])

-- 权益 · 用户不得侵犯知产人格隐私名誉数据等权益
def paragraph_9513 : Clause :=
  clause 9513 "9.2(9)" "3dfe60af01a594d5" [
    express .user .ban .provider [.«侵犯知产人格隐私名誉数据等权益»]] (sources := [8966])

-- 损害 · 用户不得任何方式损害平台或第三方合法权益
def paragraph_9554 : Clause :=
  clause 9554 "9.2(10)" "7612aafa207ad3b7" [
    express .user .ban .provider [.«任何方式损害平台或第三方合法权益»]] (sources := [8966])

-- 输入 · 用户不得提交含注入或意图可能规避控制或致非预期运行的输入
def paragraph_9584 : Clause :=
  clause 9584 "9.2(11)" "8aca62d95c1b69b5" [
    express .user .ban .provider [.«提交含注入或意图可能规避控制或致非预期运行的输入»]] (sources := [8966])

-- 隐私 · 平台应依法依隐私政策处理个人数据
def paragraph_9661 : Clause :=
  clause 9661 "10.1" "2d290792ac14aa26" [
    express .provider .duty .user [.«依法依隐私政策处理个人数据»],
    express .parties .effect .provider [.«隐私政策为协议重要部分»]] (needs := ["千问办公隐私政策@AQWOP"])

-- 委托 · 组织企业或其他数据责任主体时，用户应决定目的方式充分通知取得必要同意或其他合法基础
def paragraph_9715 : Clause :=
  clause 9715 "10.2" "b25fb4e119f54c17" [
    express .user .duty .provider [.«决定目的方式充分通知取得必要同意或其他合法基础»] { required := [.«组织企业或其他数据责任主体»] },
    express .parties .effect .provider [.«委托目的方式种类依功能配置订单且原则期限为使用期和法定必要保留期»]
      { required := [.«受托处理个人信息»] },
    express .provider .duty .user [.«仅据合法指示处理依法履责保障安全合理协助行权事件与监督»] { required := [.«受托处理个人信息»] },
    express .provider .liability .user [.«依法承担自身必要处理责任»]
      { alternatives := [.«账号管理», .«计费必要», .«安全风控», .«投诉处理», .«自身法定义务»] },
    express .provider .disclaimer .user [.«满足特定行业地区业务全部合规要求承诺»]]

-- 存储 · 平台对应的效果为原则境内存储
def paragraph_10058 : Clause :=
  clause 10058 "10.3" "0558985d905a9fb1" [
    express .provider .effect .user [.«原则境内存储»],
    express .parties .possibility .provider [.«可能存于客户自控环境»] { required := [.«依据产品版本»] },
    express .provider .possibility .user [.«必要输入上下文运行信息传相应环境»] { required := [.«启用平台或指定模型»] },
    express .external .possibility .provider [.«依第三方规则存储处理»] { required := [.«自配模型或其他三方服务»] },
    express .parties .priority .provider [.«范围地点期限方式依配置双方及协议约定»]
      (takesPriority := ["第10章第3项"])]
    (needs := ["第10章第3项"])

-- 风控 · 保护服务用户第三方或公共利益时，平台有权自动人工监测审查记录分析过滤拦截限制报告使用活动和风险信息
def paragraph_10272 : Clause :=
  clause 10272 "10.4" "93b263508a8229f2" [
    express .provider .power .user [.«自动人工监测审查记录分析过滤拦截限制报告使用活动和风险信息»]
      { required := [.«保护服务用户第三方或公共利益»] },
    express .provider .power .user [.«暂停任务阻断请求禁插件限权重验撤密钥停服务保全证据提供必要信息»]
      { required := [.«可疑行为», .«平台认为必要»] }]

-- 安全 · 平台尽力采取商业合理安全措施
def paragraph_10451 : Clause :=
  clause 10451 "10.5" "22b2a2cd6600210f" [
    express .provider .effort .user [.«采取商业合理安全措施»],
    express .provider .disclaimer .user [.«绝对安全持续可用无漏洞中断攻击保证»],
    express .provider .disclaimer .user [.«安全泄露损坏中断等损害»]
      { required := [.«法律允许»],
        excluded := [.«平台故意违约直接导致»] }]

-- 第三方 · 通过服务用第三方时，用户应依第三方服务协议与隐私等处理数据
def paragraph_10649 : Clause :=
  clause 10649 "10.6" "1f165b1d7f24a221" [
    express .user .duty .provider [.«依第三方服务协议与隐私等处理数据»] { required := [.«通过服务用第三方»] },
    express .provider .disclaimer .user [.«第三方数据处理行为»] { excluded := [.«平台依法应担义务»] }]

-- 同步 · 使用千问办公听记时，平台对应的效果为同步录音转写纪要热词声纹及标注至另一端、默认开启同步且不可单关
def paragraph_10730 : Clause :=
  clause 10730 "10.7" "ea2a772e61d30a44" [
    express .provider .effect .user [.«同步录音转写纪要热词声纹及标注至另一端», .«默认开启同步且不可单关»]
      { required := [.«使用千问办公听记»] },
    express .parties .effect .provider [.«同一处理者内部处理不构成本约第三方提供共享»] { required := [.«使用千问办公听记»] }]

-- 订阅 · 用户可为所属组织买用企业或团队订阅
def paragraph_10917 : Clause :=
  clause 10917 "11.1" "933e4695e0bb5b13" [
    express .user .permission .provider [.«为所属组织买用企业或团队订阅»],
    express .user .permission .provider [.«创建组织标识邀请共享»] { required := [.«购组织订阅»] }]

-- 资格 · 买组织订阅或用组织订阅时，用户应保证有权代表使组织受约束
def paragraph_11011 : Clause :=
  clause 11011 "11.2" "7d1f8788f0c54aff" [
    express .user .duty .provider [.«保证有权代表使组织受约束»] { alternatives := [.«买组织订阅», .«用组织订阅»] },
    express .organization .duty .provider [.«确保关联用户遵守条款», .«提供资料前对委托处理完成告知同意或合法基础»]
      { alternatives := [.«买组织订阅», .«用组织订阅»] },
    express .organization .liability .provider [.«负关联用户活动费用责任»]
      { alternatives := [.«买组织订阅», .«用组织订阅»] }]

-- 加入 · 用户可经邀请验证或其他获准方式加入组织
def paragraph_11237 : Clause :=
  clause 11237 "11.3" "9917800e5d7f6161" [
    express .user .permission .provider [.«经邀请验证或其他获准方式加入组织»],
    express .user .effect .provider [.«声明有权加入», .«接受管理员暂停限制等操作»] { required := [.«作为成员加入组织»] },
    express .administrator .permission .user [.«查阅账号活动与相关个人信息»]
      { required := [.«作为成员加入组织», .«管理必要»] },
    express .provider .disclaimer .user [.«管理员依权限查阅或操作»] { required := [.«法律允许», .«管理员依权限行为»] },
    express .user .liability .provider [.«与组织连带承担账户活动和费用»] { required := [.«作为成员加入组织»] },
    express .parties .possibility .provider [.«管理规则限制协议权利»] { required := [.«作为成员加入组织»] },
    express .parties .effect .provider [.«法定权利不受影响»] { required := [.«作为成员加入组织»] }]

-- 管理 · 组织可指定一或多名管理员
def paragraph_11471 : Clause :=
  clause 11471 "11.4" "9be15ebb107cfede" [
    express .organization .permission .provider [.«指定一或多名管理员»],
    express .administrator .power .user [.«邀请移除成员», .«配置成员权限», .«其他管理功能»]
      { required := [.«本组织范围»] },
    express .administrator .power .user [.«查看使用及消耗数据»] { required := [.«本组织范围», .«管理必要»] }]

-- 责任 · 法律允许且管理员权限范围时，平台声明免于承担管理员权限内作为或不作为
def paragraph_11567 : Clause :=
  clause 11567 "11.5" "4c1e9cd07d1f11c2" [
    express .provider .disclaimer .user [.«管理员权限内作为或不作为»] { required := [.«法律允许», .«管理员权限范围»] },
    express .administrator .liability .user [.«负使用管理功能全责»] { required := [.«管理员使用管理功能»] },
    express .organization .liability .user [.«负使用管理功能全责»] { required := [.«管理员使用管理功能»] }]

-- 退出 · 用户可按条款法律退出组织
def paragraph_11647 : Clause :=
  clause 11647 "11.6" "7fda6ab053cdd81c" [
    express .user .permission .provider [.«按条款法律退出组织»],
    express .provider .effect .user [.«依管理员指示及适用法处理成员期间数据»] { required := [.«已退出组织»] },
    express .user .claim .provider [.«依法要求删除或转移相关个人信息»] { required := [.«已退出组织»] }]

-- 平台 · 双方对应的效果为软件代码界面模板架构服务等知产归平台或权利人
def paragraph_11744 : Clause :=
  clause 11744 "12.1" "23c945eadc65d45b" [
    express .parties .effect .provider [.«软件代码界面模板架构服务等知产归平台或权利人»]]

-- 输入 · 依法享有输入权利，排除法律另有强制规定或双方书面另约时，用户对应的效果为保留既有合法输入权利
def paragraph_11818 : Clause :=
  clause 11818 "12.2" "924fee28ed94e4ac" [
    express .user .effect .provider [.«保留既有合法输入权利»]
      { required := [.«依法享有输入权利»],
        excluded := [.«法律另有强制规定», .«双方书面另约»] }]

-- 输出 · 法律允许时，平台对应的效果为不主张自动取得用户可能享有的输出权利
def paragraph_11874 : Clause :=
  clause 11874 "12.3" "b10480a9e5c638fd" [
    express .provider .effect .user [.«不主张自动取得用户可能享有的输出权利»] { required := [.«法律允许»] }]

-- 重复 · 双方可能输出可能与他人相同相似
def paragraph_11938 : Clause :=
  clause 11938 "12.3(1)" "9f0b6a7d5b5df453" [
    express .parties .possibility .provider [.«输出可能与他人相同相似»]] (sources := [11874])

-- 保护 · 双方可能输出可能无法受知产保护
def paragraph_11966 : Clause :=
  clause 11966 "12.3(2)" "72a81933fea98f49" [
    express .parties .possibility .provider [.«输出可能无法受知产保护»]] (sources := [11874])

-- 纠纷 · 双方可能输出可能含第三方权利或引起侵权争议
def paragraph_11992 : Clause :=
  clause 11992 "12.3(3)" "77dba4b9fed0ff1a" [
    express .parties .possibility .provider [.«输出可能含第三方权利或引起侵权争议»]] (sources := [11874])

-- 风险 · 用户应自行判断
def paragraph_12020 : Clause :=
  clause 12020 "12.3(4)" "8b935cd6a2fbf5fc" [
    express .user .duty .provider [.«自行判断»],
    express .user .liability .provider [.«负使用输出全部风险»]] (sources := [11874])

-- 边界 · 平台对应的效果为不主张输入输出知产
def paragraph_12046 : Clause :=
  clause 12046 "12.3@12046" "32c3bd63634237a3" [
    express .provider .effect .user [.«不主张输入输出知产»],
    express .parties .effect .provider [.«平台已有知产不受减损»] { excluded := [.«本协议另约»] },
    express .parties .effect .provider [.«其中平台权利仍归平台»] { required := [.«输入输出含平台知产»] },
    express .user .duty .provider [.«自判输出保护及权属»],
    express .user .liability .provider [.«承担使用法律风险»] { required := [.«使用输出»] },
    express .provider .disclaimer .user [.«使用输出损失»]]

-- 许可 · 提供运营维护管理服务目的且订单政策与法律允许且必要范围时，平台可非独占必要处理存储传输展示输入输出及相关使用数据、必要生成使用临时文件缓存索引和日志
def paragraph_12201 : Clause :=
  clause 12201 "12.4" "849e1f0916b84cfa" [
    express .provider .permission .user [.«非独占必要处理存储传输展示输入输出及相关使用数据», .«必要生成使用临时文件缓存索引和日志»]
      { required := [.«提供运营维护管理服务目的», .«订单政策与法律允许», .«必要范围»] }]

-- 侵权 · 发现内容侵权时，用户应经指定渠道发送书面通知
def paragraph_12344 : Clause :=
  clause 12344 "12.5" "2ee7ceac6a4a53ab" [
    express .user .duty .provider [.«经指定渠道发送书面通知»] { required := [.«发现内容侵权»] },
    express .user .duty .provider [.«附身份代理证明描述定位权利类型初证和详细联系方式», .«保证材料陈述真实有效合法»]
      { required := [.«提交侵权通知»] },
    express .user .liability .provider [.«承担处理处罚致被诉方与平台损失和法律责任»]
      { required := [.«提交侵权通知», .«投诉处理或处罚致损»] }]

-- 现状 · 平台对应的效果为按现状可用提供
def paragraph_12524 : Clause :=
  clause 12524 "13.1" "d68c7ebe62f035ca" [
    express .provider .effect .user [.«按现状可用提供»],
    express .provider .disclaimer .user [.«适销特定用途非侵权稳定连续准确安全兼容结果可靠等任何保证»] { required := [.«法律允许»] }]

-- 具体 · 以下特别不保证
def paragraph_12663 : Clause :=
  clause 12663 "13.2" "7286b4d24c046d8c" [] (reason := "以下特别不保证")

-- 可用 · 平台声明免于承担始终可用不中断无延迟失败错误保证
def paragraph_12691 : Clause :=
  clause 12691 "13.2(1)" "2e63d012a5271fbd" [
    express .provider .disclaimer .user [.«始终可用不中断无延迟失败错误保证»]] (sources := [12663])

-- 识别 · 平台声明免于承担识别阻止避免全部恶意插件提示错误指令越权或安全事件保证
def paragraph_12718 : Clause :=
  clause 12718 "13.2(2)" "1973d8bdd8084913" [
    express .provider .disclaimer .user [.«识别阻止避免全部恶意插件提示错误指令越权或安全事件保证»]] (sources := [12663])

-- 误动 · 平台声明免于承担文件设备账户交易通信等不被误操作删改发送公开保证
def paragraph_12763 : Clause :=
  clause 12763 "13.2(3)" "e65eb516f5f86a87" [
    express .provider .disclaimer .user [.«文件设备账户交易通信等不被误操作删改发送公开保证»]] (sources := [12663])

-- 兼容 · 平台声明免于承担第三方服务持续兼容稳定合法可访问保证
def paragraph_12823 : Clause :=
  clause 12823 "13.2(4)" "3440cefdb6453d15" [
    express .provider .disclaimer .user [.«第三方服务持续兼容稳定合法可访问保证»]] (sources := [12663])

-- 环境 · 排除订单明定或产品说明明定或服务水平约定明定时，平台声明免于承担适合特定生产关键或无人值守环境保证
def paragraph_12848 : Clause :=
  clause 12848 "13.2(5)" "26b61e2f1caf5383" [
    express .provider .disclaimer .user [.«适合特定生产关键或无人值守环境保证»]
      { excluded := [.«订单明定», .«产品说明明定», .«服务水平约定明定»] }] (sources := [12663])

-- 内容 · 平台声明免于承担服务输出准确可靠完整或使用符合适用法及第三方权利保证
def paragraph_12904 : Clause :=
  clause 12904 "13.2(6)" "42b972198e6f9142" [
    express .provider .disclaimer .user [.«服务输出准确可靠完整或使用符合适用法及第三方权利保证»]] (sources := [12663])

-- 坚持 · 缺充分监督隔离限权日志审计应急回滚时，双方对应的效果为特别不适合敏感关键不可逆场景
def paragraph_12949 : Clause :=
  clause 12949 "13.3" "2c4b4e9c7e6af995" [
    express .parties .effect .provider [.«特别不适合敏感关键不可逆场景»] { required := [.«缺充分监督隔离限权日志审计应急回滚»] },
    express .user .effect .provider [.«视作自担全部风险»]
      { required := [.«坚持用于敏感关键不可逆场景», .«缺充分监督隔离限权日志审计应急回滚»] }]

-- 上限 · 法律允许且协议服务等相关损失时，平台对应的效果为累责不超事发前十二个月向平台或授权销售实付相关服务费用
def paragraph_13060 : Clause :=
  clause 13060 "14.1" "f8fef26a21777db4" [
    express .provider .effect .user [.«累责不超事发前十二个月向平台或授权销售实付相关服务费用»]
      { required := [.«法律允许», .«协议服务等相关损失»] }]

-- 排除 · 法律允许时，平台声明免于承担已否预知均排除间接附带特殊惩罚示范后果损失含数据机会替代采购等
def paragraph_13203 : Clause :=
  clause 13203 "14.2" "d5b53395f0d58f98" [
    express .provider .disclaimer .user [.«已否预知均排除间接附带特殊惩罚示范后果损失含数据机会替代采购等»]
      { required := [.«法律允许»] }]

-- 例外 · 法律不准排除或限制某些责任时，平台对应的效果为限至法许最大范围
def paragraph_13354 : Clause :=
  clause 13354 "14.3" "67477aa525e73eeb" [
    express .provider .effect .user [.«限至法许最大范围»] { required := [.«法律不准排除或限制某些责任»] }]

-- 举报 · 收到举报与查明违反两读
def paragraph_13415 : Clause :=
  clause 13415 "15.1" "7b3125aa52444b97" [
    express .provider .power .user [.«免通知删除屏蔽内容限停终账号与服务及追责»]
      { alternatives := [.«查明违约», .«收到违约举报»] } (reading := .reportSuffices),
    express .provider .power .user [.«免通知删除屏蔽内容限停终账号与服务及追责»]
      { required := [.«已有违约»],
        alternatives := [.«平台发现», .«收到违约举报»] } (reading := .violationRequired)]

-- 赔偿 · 由信息传播或使用服务或违约或侵权引发第三人索赔请求或平台关联方损失时，用户应足额赔含合理律师费
def paragraph_13524 : Clause :=
  clause 13524 "15.2" "d406e8b25e43cee7" [
    express .user .duty .provider [.«足额赔含合理律师费»]
      { required := [.«由信息传播或使用服务或违约或侵权引发第三人索赔请求或平台关联方损失»] }]

-- 措施 · 违反上述约定时，平台有权视情警告限功停用封号关户
def paragraph_13653 : Clause :=
  clause 13653 "15.3" "4e0954568edb24a7" [
    express .provider .power .user [.«视情警告限功停用封号关户»] { required := [.«违反上述约定»] },
    express .user .liability .provider [.«独负全部法律责任»] { required := [.«违规致其他用户平台或伙伴受损»] },
    express .user .possibility .provider [.«承担刑事责任»] { required := [.«违规致其他用户平台或伙伴受损», .«情节严重»] }]

-- 权益 · 法律允许且保护合法权益，合理认为违规违约违法或合理认为欺诈滥用不当或损害行为时，平台有权采取合理措施含限停终访问使用、拒发取消追回权益、寻求其他救济
def paragraph_13771 : Clause :=
  clause 13771 "15.4" "7fe1f20a04bb7817" [
    express .provider .power .user [.«采取合理措施含限停终访问使用», .«拒发取消追回权益», .«寻求其他救济»]
      { required := [.«法律允许», .«保护合法权益»],
        alternatives := [.«合理认为违规违约违法», .«合理认为欺诈滥用不当或损害行为»] }]

-- 终止 · 平台有权随时更新修改限制暂停中止下架终止服务及方案支持等
def paragraph_13972 : Clause :=
  clause 13972 "16.1" "d02e752ba46d253b" [
    express .provider .power .user [.«随时更新修改限制暂停中止下架终止服务及方案支持等»],
    express .provider .disclaimer .user [.«前述服务调整责任»] { excluded := [.«强制法另定»] },
    express .provider .duty .user [.«依法律订单或届时公示规则处理未履行部分»]
      { required := [.«平台主动终止收费服务»],
        excluded := [.«因用户原因»] }]

-- 即时 · 违反协议或规则或合理怀疑风险滥用欺诈侵权违法或投诉争议或未按时付款或套餐或积分到期或耗尽或第三方中断终止授权或要求限制或法律或公权机关或仲裁机构要求或业务调整迁移下线不可抗力或平台认为必要时，平台有权无需事先通知立即限停终访问使用
def paragraph_14117 : Clause :=
  clause 14117 "16.2" "ec5078d64c959f76" [
    express .provider .power .user [.«无需事先通知立即限停终访问使用»]
      { alternatives := [.«违反协议或规则», .«合理怀疑风险滥用欺诈侵权违法或投诉争议», .«未按时付款», .«套餐或积分到期或耗尽», .«第三方中断终止授权或要求限制», .«法律或公权机关或仲裁机构要求», .«业务调整迁移下线不可抗力或平台认为必要»] }]

-- 违反 · 违反协议或规则时，双方对应的效果为属立即处置事由
def paragraph_14165 : Clause :=
  clause 14165 "16.2(1)" "5a7dafa6098e2bc5" [
    express .parties .effect .provider [.«属立即处置事由»]
      { required := [.«违反协议或规则»] }] (sources := [14117])

-- 怀疑 · 合理怀疑风险滥用欺诈侵权违法或投诉争议时，双方对应的效果为属立即处置事由
def paragraph_14181 : Clause :=
  clause 14181 "16.2(2)" "5ab611de6e7dffa2" [
    express .parties .effect .provider [.«属立即处置事由»]
      { required := [.«合理怀疑风险滥用欺诈侵权违法或投诉争议»] }] (sources := [14117])

-- 费用 · 未按时付款或套餐或积分到期或耗尽时，双方对应的效果为属立即处置事由
def paragraph_14217 : Clause :=
  clause 14217 "16.2(3)" "bdd5778926c581f6" [
    express .parties .effect .provider [.«属立即处置事由»]
      { alternatives := [.«未按时付款», .«套餐或积分到期或耗尽»] }] (sources := [14117])

-- 外部 · 第三方中断终止授权或要求限制时，双方对应的效果为属立即处置事由
def paragraph_14249 : Clause :=
  clause 14249 "16.2(4)" "f41e642b477d6c65" [
    express .parties .effect .provider [.«属立即处置事由»]
      { required := [.«第三方中断终止授权或要求限制»] }] (sources := [14117])

-- 公权 · 法律或公权机关或仲裁机构要求时，双方对应的效果为属立即处置事由
def paragraph_14277 : Clause :=
  clause 14277 "16.2(5)" "503d747770710a91" [
    express .parties .effect .provider [.«属立即处置事由»]
      { required := [.«法律或公权机关或仲裁机构要求»] }] (sources := [14117])

-- 业务 · 业务调整迁移下线不可抗力或平台认为必要时，双方对应的效果为属立即处置事由
def paragraph_14302 : Clause :=
  clause 14302 "16.2(6)" "e5728ed88aa19a9a" [
    express .parties .effect .provider [.«属立即处置事由»]
      { required := [.«业务调整迁移下线不可抗力或平台认为必要»] }] (sources := [14117])

-- 后续 · 服务终止时，平台可依法律隐私订单内部制度删除匿名保留或必要处理
def paragraph_14338 : Clause :=
  clause 14338 "16.3" "3e2686f2d907dd2c" [
    express .provider .permission .user [.«依法律隐私订单内部制度删除匿名保留或必要处理»] { required := [.«服务终止»] },
    express .user .duty .provider [.«自管处置自控数据»] { required := [.«服务终止», .«用户存控数据»] },
    express .organization .duty .provider [.«自管处置自控数据»] { required := [.«服务终止», .«组织存控数据»] },
    express .provider .noDuty .user [.«恢复导出或保留数据»] { required := [.«服务终止»], excluded := [.«法律另定»] }]

-- 存续 · 协议终止或协议到期时，双方对应的效果为第7及12至16及18至19章继续有效约束用户
def paragraph_14467 : Clause :=
  clause 14467 "16.4" "69611cf591fb0078" [
    express .parties .effect .provider [.«第7及12至16及18至19章继续有效约束用户»]
      { alternatives := [.«协议终止», .«协议到期»] }]

-- 发出 · 平台可用邮件产品消息控制台官网短信等通知
def paragraph_14616 : Clause :=
  clause 14616 "17.1" "39b5d4079d6eda62" [
    express .provider .permission .user [.«用邮件产品消息控制台官网短信等通知»],
    express .parties .effect .provider [.«发出或发布视为送达»] { alternatives := [.«平台已发送通知», .«平台已发布通知»] }]

-- 维护 · 用户应确保联系资料准确有效并更新
def paragraph_14689 : Clause :=
  clause 14689 "17.2" "58a6094ad2024ca1" [
    express .user .duty .provider [.«确保联系资料准确有效并更新»],
    express .user .liability .provider [.«自负后果»] { alternatives := [.«未及时更新联系资料致后果», .«未及时查收致后果»] }]

-- 接收 · 向平台发协议通知请求沟通时，用户应以指定方式书面提出
def paragraph_14750 : Clause :=
  clause 14750 "17.3" "cac8f92c821f6085" [
    express .user .duty .provider [.«以指定方式书面提出»] { required := [.«向平台发协议通知请求沟通»] },
    express .parties .effect .provider [.«视为平台已收»] { required := [.«向平台发协议通知请求沟通», .«平台实际收到»] }]

-- 法律 · 双方对应的效果为适用中国大陆法律排除冲突规则
def paragraph_14832 : Clause :=
  clause 14832 "18.1" "3ebc20e3514efb59" [
    express .parties .effect .provider [.«适用中国大陆法律排除冲突规则»]]

-- 诉讼 · 协议或服务争议时，双方应先善意协商
def paragraph_14902 : Clause :=
  clause 14902 "18.2" "ee1336f8d317ae66" [
    express .parties .duty .provider [.«先善意协商»] { required := [.«协议或服务争议»] },
    express .parties .duty .provider [.«提交杭州余杭法院诉讼»] { required := [.«协议或服务争议», .«争议发生起三十日协商未解»] }]

-- 分割 · 个别无效违法不可执行时，双方对应的效果为其他款有效可执行不受影响、法许范围依最接近原意解释执行
def paragraph_15047 : Clause :=
  clause 15047 "19.1" "3753c44cf07b3cf2" [
    express .parties .effect .provider [.«其他款有效可执行不受影响», .«法许范围依最接近原意解释执行»]
      { required := [.«个别无效违法不可执行»] }]

-- 放弃 · 双方对应的效果为未行迟行权不视为放弃
def paragraph_15119 : Clause :=
  clause 15119 "19.2" "329d1ac5a30c17a1" [
    express .parties .effect .provider [.«未行迟行权不视为放弃»]]

-- 转让 · 排除事先书面同意时，用户不得转让条款权利义务
def paragraph_15156 : Clause :=
  clause 15156 "19.3" "4b990745c00a901c" [
    express .user .ban .provider [.«转让条款权利义务»] { excluded := [.«事先书面同意»] },
    express .provider .permission .user [.«无须事先同意转让全部或部分权义给关联继承并购或承接方»]]

-- 标题 · 双方对应的效果为标题方便阅读不影响解释
def paragraph_15243 : Clause :=
  clause 15243 "19.4" "a7e61e46867c40aa" [
    express .parties .effect .provider [.«标题方便阅读不影响解释»]]

-- 取代 · 双方对应的效果为主协议与声明隐私订单说明交付及并入文件构成完整协议取代同主题先前约定沟通谅解
def paragraph_15271 : Clause :=
  clause 15271 "19.5" "cf7bd95d4365b2c1" [
    express .parties .effect .provider [.«主协议与声明隐私订单说明交付及并入文件构成完整协议取代同主题先前约定沟通谅解»]]

-- 保密 · 收到非公开信息时，用户应保密且只用于履行义务
def paragraph_15389 : Clause :=
  clause 15389 "19.6" "00199b67c696a5f4" [
    express .user .duty .provider [.«保密且只用于履行义务»] { required := [.«收到非公开信息»] },
    express .user .ban .provider [.«对外披露»]
      { required := [.«收到非公开信息»],
        excluded := [.«必要知悉且受保密约束雇员代理», .«依法或有权法院命令须披露», .«平台事先书面批准», .«非因故意过失已普遍知悉»] }]

-- 内部 · 必要知悉且受保密约束雇员代理时，双方对应的效果为例外允许披露
def paragraph_15490 : Clause :=
  clause 15490 "19.6(1)" "8ddb3c71062c6950" [
    express .parties .effect .provider [.«例外允许披露»]
      { required := [.«必要知悉且受保密约束雇员代理»] }] (sources := [15389])

-- 法律 · 依法或有权法院命令须披露时，双方对应的效果为例外允许披露
def paragraph_15531 : Clause :=
  clause 15531 "19.6(2)" "e24d67f6df390149" [
    express .parties .effect .provider [.«例外允许披露»]
      { required := [.«依法或有权法院命令须披露»] }] (sources := [15389])

-- 批准 · 平台事先书面批准时，双方对应的效果为例外允许披露
def paragraph_15556 : Clause :=
  clause 15556 "19.6(3)" "d3f5a946cb049aa3" [
    express .parties .effect .provider [.«例外允许披露»]
      { required := [.«平台事先书面批准»] }] (sources := [15389])

-- 公众 · 非因故意过失已普遍知悉时，双方对应的效果为例外允许披露
def paragraph_15572 : Clause :=
  clause 15572 "19.6(4)" "d2d854f12016c4a6" [
    express .parties .effect .provider [.«例外允许披露»]
      { required := [.«非因故意过失已普遍知悉»] }] (sources := [15389])

-- 联系 · 问题或投诉或通知或建议时，用户被建议经产品客服或所列渠道联系
def paragraph_15612 : Clause :=
  clause 15612 "@15612" "cf01595b4c9191a2" [
    express .user .advice .provider [.«经产品客服或所列渠道联系»]
      { alternatives := [.«问题», .«投诉», .«通知», .«建议»] }]

-- 邮箱 · 双方对应的效果为提供钉钉团队联络邮箱
def paragraph_15665 : Clause :=
  clause 15665 "@15665" "d95acf2bb9eb308f" [
    express .parties .effect .provider [.«提供钉钉团队联络邮箱»]] (sources := [15612])

-- 地址 · 双方对应的效果为提供杭州余杭联系地址
def paragraph_15702 : Clause :=
  clause 15702 "@15702" "d50a8cffcb7dd082" [
    express .parties .effect .provider [.«提供杭州余杭联系地址»]] (sources := [15612])

def agreement : Agreement where
  version := "alibaba-qwenwork-services-cn-3f27ede443b582de"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司及其关联公司"
  clauses := [
    paragraph_55, paragraph_101, paragraph_293, paragraph_450,
    paragraph_676, paragraph_739, paragraph_850, paragraph_958,
    paragraph_984, paragraph_1087, paragraph_1126, paragraph_1194,
    paragraph_1252, paragraph_1333, paragraph_1401, paragraph_1494,
    paragraph_1525, paragraph_1719, paragraph_1849, paragraph_1938,
    paragraph_1979, paragraph_2045, paragraph_2119, paragraph_2128,
    paragraph_2155, paragraph_2222, paragraph_2280, paragraph_2330,
    paragraph_2378, paragraph_2447, paragraph_2553, paragraph_2728,
    paragraph_2764, paragraph_2801, paragraph_2854, paragraph_2918,
    paragraph_2970, paragraph_3004, paragraph_3114, paragraph_3394,
    paragraph_3626, paragraph_3776, paragraph_3941, paragraph_4012,
    paragraph_4167, paragraph_4239, paragraph_4335, paragraph_4538,
    paragraph_4746, paragraph_5021, paragraph_5156, paragraph_5229,
    paragraph_5389, paragraph_5458, paragraph_5606, paragraph_5745,
    paragraph_5912, paragraph_6000, paragraph_6058, paragraph_6142,
    paragraph_6181, paragraph_6214, paragraph_6293, paragraph_6392,
    paragraph_6509, paragraph_6668, paragraph_6767, paragraph_6928,
    paragraph_6948, paragraph_6970, paragraph_6992, paragraph_7024,
    paragraph_7066, paragraph_7302, paragraph_7508, paragraph_7661,
    paragraph_7881, paragraph_7975, paragraph_8116, paragraph_8266,
    paragraph_8438, paragraph_8562, paragraph_8615, paragraph_8634,
    paragraph_8668, paragraph_8684, paragraph_8742, paragraph_8777,
    paragraph_8802, paragraph_8827, paragraph_8850, paragraph_8882,
    paragraph_8915, paragraph_8945, paragraph_8966, paragraph_9051,
    paragraph_9115, paragraph_9161, paragraph_9216, paragraph_9255,
    paragraph_9297, paragraph_9388, paragraph_9426, paragraph_9513,
    paragraph_9554, paragraph_9584, paragraph_9661, paragraph_9715,
    paragraph_10058, paragraph_10272, paragraph_10451, paragraph_10649,
    paragraph_10730, paragraph_10917, paragraph_11011, paragraph_11237,
    paragraph_11471, paragraph_11567, paragraph_11647, paragraph_11744,
    paragraph_11818, paragraph_11874, paragraph_11938, paragraph_11966,
    paragraph_11992, paragraph_12020, paragraph_12046, paragraph_12201,
    paragraph_12344, paragraph_12524, paragraph_12663, paragraph_12691,
    paragraph_12718, paragraph_12763, paragraph_12823, paragraph_12848,
    paragraph_12904, paragraph_12949, paragraph_13060, paragraph_13203,
    paragraph_13354, paragraph_13415, paragraph_13524, paragraph_13653,
    paragraph_13771, paragraph_13972, paragraph_14117, paragraph_14165,
    paragraph_14181, paragraph_14217, paragraph_14249, paragraph_14277,
    paragraph_14302, paragraph_14338, paragraph_14467, paragraph_14616,
    paragraph_14689, paragraph_14750, paragraph_14832, paragraph_14902,
    paragraph_15047, paragraph_15119, paragraph_15156, paragraph_15243,
    paragraph_15271, paragraph_15389, paragraph_15490, paragraph_15531,
    paragraph_15556, paragraph_15572, paragraph_15612, paragraph_15665,
    paragraph_15702]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
