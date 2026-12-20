import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344

open Lean4Terms.Agreements

-- 主体 · 双方对应的效果为由企业组织用户和两家钉钉公司签于杭州余杭
def paragraph_42 : Clause :=
  clause 42 "@42" "93fc3f1a37237096" [
    express .parties .effect .provider [.«由企业组织用户和两家钉钉公司签于杭州余杭»]]

-- 数据 · “您方向甲方提供服务”主语照录定位，未补定甲方
def paragraph_153 : Clause :=
  clause 153 "1.1" "86bf272caf4e8228" [
    express .parties .effect .provider [.«涵盖提供服务时处理的全部数据包括个人信息»]]

-- 控制 · 双方对应的效果为涉及企业及其成员使用服务提交产生的组织控制数据
def paragraph_261 : Clause :=
  clause 261 "1.2" "998452bc40204faa" [
    express .parties .effect .provider [.«涉及企业及其成员使用服务提交产生的组织控制数据»]] (needs := ["钉钉隐私权政策@ADPZ"])

-- 个人 · 关联已识别或可识别自然人，排除已匿名化时，双方对应的效果为属委托处理的个人信息
def paragraph_431 : Clause :=
  clause 431 "1.3" "2299371005f6a03f" [
    express .parties .effect .provider [.«属委托处理的个人信息»]
      { required := [.«关联已识别或可识别自然人»],
        excluded := [.«已匿名化»] }]

-- 敏感 · 含受托处理生物识别等高风险或不满十四周岁者信息时，双方对应的效果为属敏感个人信息
def paragraph_501 : Clause :=
  clause 501 "1.4" "f65b421bc7479e24" [
    express .parties .effect .provider [.«属敏感个人信息»] { required := [.«含受托处理生物识别等高风险或不满十四周岁者信息»] }]

-- 角色 · 组织移动办公沟通协同时，组织对应的效果为组织为个人信息处理者
def paragraph_626 : Clause :=
  clause 626 "1.5" "cad211509ac0a347" [
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«组织移动办公沟通协同»] },
    express .provider .effect .organization [.«依管理员指令受托处理组织控制数据»] { required := [.«组织移动办公沟通协同»] }]

-- 法律 · 数据保护法律包含适用法、替代修订和衍生规定
def paragraph_867 : Clause :=
  clause 867 "1.6" "47575cf1aa5b1480" [] (reason := "数据保护法律包含适用法、替代修订和衍生规定")

-- 国标 · 排除与数据保护法律冲突时，双方对应的效果为安全规范包含不时修订部分
def paragraph_1062 : Clause :=
  clause 1062 "1.7" "cd912596dead79f0" [
    express .parties .effect .provider [.«安全规范包含不时修订部分»] { excluded := [.«与数据保护法律冲突»] }]

-- 处理 · 包含收存用、传输提供、公开删除等系列操作
def paragraph_1193 : Clause :=
  clause 1193 "1.8" "1ca0f368e097cec6" [] (reason := "包含收存用、传输提供、公开删除等系列操作")

-- 企业 · 经组织授权的管理员创建架构并配置使用时，组织对应的效果为含认证与未认证企业及政府个体户等
def paragraph_1262 : Clause :=
  clause 1262 "1.9" "0da00d00be4f2916" [
    express .organization .effect .provider [.«含认证与未认证企业及政府个体户等»]
      { required := [.«经组织授权的管理员创建架构并配置使用»] }]

-- 认证 · 符合条件并在线提交资料时，组织可申请企业认证
def paragraph_1460 : Clause :=
  clause 1460 "1.10" "c7c397f9968b7524" [
    express .organization .permission .provider [.«申请企业认证»] { required := [.«符合条件并在线提交资料»] },
    express .provider .power .organization [.«自行或委托审核决定认证»] { required := [.«组织申请认证»] }]

-- 变更 · 通过组织认证时，平台对应的效果为确认认证名称身份和标识及开通权益
def paragraph_1618 : Clause :=
  clause 1618 "1.11" "6e0f293e30188409" [
    express .provider .effect .organization [.«确认认证名称身份和标识及开通权益»] { required := [.«通过组织认证»] },
    express .provider .power .organization [.«要求年审或重新认证»] { required := [.«通过组织认证»] },
    express .organization .duty .provider [.«申请变更认证»] { required := [.«已认证组织信息变更»] }]

-- 代表 · 获组织授权或指定的成员时，管理员有权管理通讯录成员及子管理员、代表组织开通管理应用并签约或注销组织
def paragraph_1861 : Clause :=
  clause 1861 "1.12" "e030d0f9e275f1a7" [
    express .administrator .power .organization [.«管理通讯录成员及子管理员», .«代表组织开通管理应用并签约或注销组织»]
      { required := [.«获组织授权或指定的成员»] }]

-- 加入 · 加入钉钉认证组织，管理员邀请且本人同意或主动申请且管理员同意或成员邀请且管理员和本人同意时，用户对应的效果为属认证组织最终用户
def paragraph_2062 : Clause :=
  clause 2062 "1.13" "07e59705899c77b7" [
    express .user .effect .provider [.«属认证组织最终用户»]
      { required := [.«加入钉钉认证组织»],
        alternatives := [.«管理员邀请且本人同意», .«主动申请且管理员同意», .«成员邀请且管理员和本人同意»] },
    express .user .permission .organization [.«自选是否加入»] { required := [.«受邀加入组织»] }]

-- 转委托 · 转委托处理者代表钉钉协助履约，可为组织或个人
def paragraph_2189 : Clause :=
  clause 2189 "1.14" "d37bbc0b1e88f110" [] (reason := "转委托处理者代表钉钉协助履约，可为组织或个人")

-- 去标识 · 双方对应的效果为去标识化指不借额外信息不可识别
def paragraph_2235 : Clause :=
  clause 2235 "1.15" "de83a85c56dd98a1" [
    express .parties .effect .provider [.«去标识化指不借额外信息不可识别»]]

-- 匿名 · 双方对应的效果为匿名化须无法识别且不可复原
def paragraph_2286 : Clause :=
  clause 2286 "1.16" "d645b8d310ce96ed" [
    express .parties .effect .provider [.«匿名化须无法识别且不可复原»]]

-- 受托 · 实现钉钉服务时，组织对应的效果为组织为个人信息处理者
def paragraph_2342 : Clause :=
  clause 2342 "2.1" "f4b17ee65ac9b5a6" [
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«实现钉钉服务»] },
    express .provider .duty .organization [.«按管理员操作和配置受托自动处理组织控制数据»]
      { required := [.«认证用户及管理员使用服务»] },
    express .provider .ban .organization [.«在管理员配置与服务功能以外受托处理»] { required := [.«组织控制数据»] }]

-- 目的 · 在管理员开通办公沟通协同目的内，订立履行合同所必需或依法制定的劳动规章及依法签订的集体合同下人资管理所必需时，组织可作为处理者处理并委托钉钉合理必要处理
def paragraph_2686 : Clause :=
  clause 2686 "2.2" "0cad75f10f740fed" [
    express .organization .permission .user [.«作为处理者处理并委托钉钉合理必要处理»]
      { required := [.«在管理员开通办公沟通协同目的内»],
        alternatives := [.«订立履行合同所必需», .«依法制定的劳动规章及依法签订的集体合同下人资管理所必需»] }]

-- 限制 · 组织控制数据时，平台不得超出数字化办公目的处理、超出组织存续期间处理、超出服务实现方式处理
def paragraph_2996 : Clause :=
  clause 2996 "3.1" "f5e0c73052a89b70" [
    express .provider .ban .organization [.«超出数字化办公目的处理», .«超出组织存续期间处理», .«超出服务实现方式处理»]
      { required := [.«组织控制数据»] },
    express .provider .ban .organization [.«转委托处理组织数据及成员信息»]
      { required := [.«组织控制数据»],
        excluded := [.«组织书面同意», .«管理员交互授权»] }]

-- 记录 · 平台应依法电子详记处理方式目的期限种类及保护措施、相关网络日志依法至少留六个月
def paragraph_3147 : Clause :=
  clause 3147 "3.2" "0565e7078e6fab0d" [
    express .provider .duty .organization [.«依法电子详记处理方式目的期限种类及保护措施», .«相关网络日志依法至少留六个月»],
    express .provider .duty .organization [.«给出合理必要记录»]
      { required := [.«组织正当合理要求»] }]
    (needs := ["处理活动附录"])

-- 范围 · 平台应依约依法按强制行业标准处理
def paragraph_3351 : Clause :=
  clause 3351 "4.1.1" "cface16ae369c763" [
    express .provider .duty .organization [.«依约依法按强制行业标准处理»],
    express .provider .ban .organization [.«在代表组织的管理员指令外处理», .«为其他目的处理»]
      { excluded := [.«数据保护法律要求»] },
    express .provider .duty .organization [.«书面告知合法必要专业处理方式»] { required := [.«特殊情形无法按书面约定处理»] }]

-- 安全 · 平台应委任数据保护官、按技术成本性质背景范围目的与风险落实充分保障
def paragraph_3656 : Clause :=
  clause 3656 "4.1.2" "c29dbbf7121ee7df" [
    express .provider .duty .organization [.«委任数据保护官», .«按技术成本性质背景范围目的与风险落实充分保障»]]

-- 物理 · 平台应采取措施防未授权物理访问
def paragraph_3831 : Clause :=
  clause 3831 "1)" "cac1e6cb2e05b604" [
    express .provider .duty .organization [.«采取措施防未授权物理访问»]] (sources := [3656])

-- 最少 · 平台应控制访问人数和信息量最少、仅必要且授权员工可访问
def paragraph_3916 : Clause :=
  clause 3916 "2)" "a4b91c50cbacecf9" [
    express .provider .duty .organization [.«控制访问人数和信息量最少», .«仅必要且授权员工可访问»],
    express .anyone .ban .provider [.«物理或逻辑访问委托数据及系统»] { excluded := [.«有授权»] }] (sources := [3656])

-- 可用 · 平台应防损丢与确保中断可恢复故障报告、业务连续远存与防护
def paragraph_4013 : Clause :=
  clause 4013 "3)" "1fa41264414019bf" [
    express .provider .duty .organization [.«防损丢与确保中断可恢复故障报告», .«业务连续远存与防护»]] (sources := [3656])

-- 加密 · 平台应保护密码并匿名化处理
def paragraph_4138 : Clause :=
  clause 4138 "4)" "e7d912dc62b6c24d" [
    express .provider .duty .organization [.«保护密码并匿名化处理»],
    express .provider .duty .organization [.«使用行业标准加密»]
      { alternatives := [.«存敏感个人信息», .«存关键信息基础设施相关信息», .«存重要数据»] }] (sources := [3656])

-- 培训 · 平台应培训相关员工、授权员工处理前签保密协议覆盖全过程与信息
def paragraph_4244 : Clause :=
  clause 4244 "5)" "b8063973f3a57e84" [
    express .provider .duty .organization [.«培训相关员工», .«授权员工处理前签保密协议覆盖全过程与信息»]] (sources := [3656])

-- 责任 · 平台应明确责任部门及人员并充分配备资源、任命个人信息保护负责人及机构参与保障决策
def paragraph_4356 : Clause :=
  clause 4356 "6)" "c4fbb08eb3830db5" [
    express .provider .duty .organization [.«明确责任部门及人员并充分配备资源», .«任命个人信息保护负责人及机构参与保障决策»]] (sources := [3656])

-- 评估 · 平台应全力协助配合个人信息安全影响评估并积极整改
def paragraph_4476 : Clause :=
  clause 4476 "4.1.3" "8f9d2a72f8f4f8c6" [
    express .provider .duty .organization [.«全力协助配合个人信息安全影响评估并积极整改»]]

-- 保密 · 平台应维护安全制度、必要人员仅访问合理必要信息并承担保密义务
def paragraph_4538 : Clause :=
  clause 4538 "4.1.4" "3e6d11018a6e64bc" [
    express .provider .duty .organization [.«维护安全制度», .«必要人员仅访问合理必要信息并承担保密义务»]]

-- 资质 · 平台应具备并维持所需法定资质至协议期满
def paragraph_4603 : Clause :=
  clause 4603 "4.1.5" "62f1ab5c90a17995" [
    express .provider .duty .organization [.«具备并维持所需法定资质至协议期满»]]

-- 监督 · 为依法监督审计钉钉及成员处理行为时，组织可通过既有接口报表和产品功能访问控制导出审计组织控制数据
def paragraph_4672 : Clause :=
  clause 4672 "4.1.6" "3cc806f544476d50" [
    express .organization .permission .provider [.«通过既有接口报表和产品功能访问控制导出审计组织控制数据»]
      { required := [.«为依法监督审计钉钉及成员处理行为»] }]

-- 转委托 · 书面约定与依法必要的连接范围分读，不排除其他法定义务
def paragraph_4828 : Clause :=
  clause 4828 "4.1.7" "7ba563c09e71127a" [
    express .provider .duty .organization [.«事先取得处理者同意», .«评估转委托者并施加相同保护义务», .«记录保存评估及聘用信息»]
      { required := [.«转委托处理»] },
    express .provider .duty .organization [.«应要求提供必要信息»] { required := [.«转委托处理», .«组织提出要求»] },
    express .provider .noDuty .organization [.«另获组织同意»]
      { required := [.«实现服务合理必要共享», .«已在共享清单展示»] },
    express .parties .duty .provider [.«补充协议或产品交互获管理员授权»]
      { required := [.«扩大转委托范围»],
        excluded := [.«清单内合理必要共享»] },
    express .provider .ban .organization [.«向第三方提供或公开受托数据»]
      { excluded := [.«书面约定», .«活动必要且符合保护法律»] } (reading := .agreementOrNecessaryCompliant),
    express .provider .ban .organization [.«向第三方提供或公开受托数据»]
      { excluded := [.«书面约定», .«处理活动所必需»] } (reading := .complianceAlways),
    express .provider .ban .organization [.«向第三方提供或公开受托数据»]
      { excluded := [.«符合适用保护法律»] } (reading := .complianceAlways),
    express .provider .ban .organization [.«导致数据提供方违反保护法律义务的处理»]] (needs := ["钉钉共享个人信息清单@ADPS"])

-- 权利 · 平台应维持技术组织手段响应正当必要的查阅复制转移更正删除撤回等权利请求
def paragraph_5306 : Clause :=
  clause 5306 "4.1.8" "3bb2fda4d07372f1" [
    express .provider .duty .organization [.«维持技术组织手段响应正当必要的查阅复制转移更正删除撤回等权利请求»],
    express .provider .duty .organization [.«完整记录并书面转告组织权利请求及必要信息»]
      { required := [.«组织控制数据所涉个人信息权利请求»] },
    express .provider .duty .organization [.«依组织指示及服务实现协助处理»]
      { required := [.«组织控制数据所涉个人信息权利请求», .«已有组织指示»] }]

-- 询问 · 监管询问且组织要求并授权时，平台应立即提供处理活动及转委托披露安全记录、协助回复
def paragraph_5697 : Clause :=
  clause 5697 "4.1.9" "6e31fbd88fe23e97" [
    express .provider .duty .organization [.«立即提供处理活动及转委托披露安全记录», .«协助回复»]
      { required := [.«监管询问», .«组织要求并授权»] },
    express .provider .duty .organization [.«书面答复监管询问»]
      { required := [.«监管询问», .«组织要求并授权», .«组织指示书面答复»] }]

-- 删除 · 平台应依法依商务协议及其他双方确认安排在目的所需期内存储
def paragraph_5921 : Clause :=
  clause 5921 "4.1.10" "c9d05f27eac581bc" [
    express .provider .duty .organization [.«依法依商务协议及其他双方确认安排在目的所需期内存储»],
    express .provider .duty .organization [.«删除或匿名化组织控制数据及相关个人信息含备份»]
      { required := [.«组织终止使用钉钉», .«注销钉钉企业组织架构»] }]
    (needs := ["商务协议及双方确认的存储安排"])

-- 跨境 · 排除组织事先明确书面许可或适用必要跨境办公例外时，平台不得向境外提供或在境外处理个人信息
def paragraph_6095 : Clause :=
  clause 6095 "4.1.11" "de5630fdc6f1686e" [
    express .provider .ban .organization [.«向境外提供或在境外处理个人信息»]
      { excluded := [.«组织事先明确书面许可», .«适用必要跨境办公例外»] },
    express .parties .effect .provider [.«不构成本款所指违规跨境»]
      { required := [.«人资协同等需要», .«必要范围向组织关联方提供等合理必要成员信息»],
        alternatives := [.«境外员工使用», .«境内员工境外差旅使用致跨境»] }]

-- 事故 · 发现或发生约定安全事件时，平台应启动预案补救并及时详报风险原因危害与措施
def paragraph_6324 : Clause :=
  clause 6324 "4.1.12" "3c49a1d94c52395e" [
    express .provider .duty .organization [.«启动预案补救并及时详报风险原因危害与措施»]
      { required := [.«发现或发生约定安全事件»] } (reading := .detectedAlone),
    express .provider .duty .organization [.«启动预案补救并及时详报风险原因危害与措施»]
      { required := [.«发现或发生约定安全事件», .«组织书面要求»] } (reading := .writtenTrigger)]

-- 配合 · 组织书面指示且因签约需报备审批评估认证或审计时，平台应按书面指示提供合理必要信息并配合
def paragraph_6602 : Clause :=
  clause 6602 "4.1.13" "18657024d90543a6" [
    express .provider .duty .organization [.«按书面指示提供合理必要信息并配合»]
      { required := [.«组织书面指示», .«因签约需报备审批评估认证或审计»] }]

-- 告知 · 组织应合法收用上传传存成员信息
def paragraph_6769 : Clause :=
  clause 6769 "4.2.1" "624a6aba2bfb15ac" [
    express .organization .duty .provider [.«合法收用上传传存成员信息»],
    express .organization .duty .user [.«事先取得授权同意或签订约定共享必要人资信息的协议», .«充分告知目的范围方式»]
      { required := [.«管理员上传成员个人信息创建组织»] }]

-- 合法 · 提供数据供自动处理时，组织不得违法违约或侵犯第三方权益
def paragraph_6985 : Clause :=
  clause 6985 "4.2.2" "5988dcbac6cf7522" [
    express .organization .ban .provider [.«违法违约或侵犯第三方权益»] { required := [.«提供数据供自动处理»] }]

-- 成员 · 组织应依法保护成员个人信息并限于服务目的、建立安全制度合理授权并教育提醒成员
def paragraph_7064 : Clause :=
  clause 7064 "4.2.3" "51110045d00d5803" [
    express .organization .duty .user [.«依法保护成员个人信息并限于服务目的», .«建立安全制度合理授权并教育提醒成员»],
    express .organization .duty .user [.«即时响应成员个人信息权利请求»] { required := [.«收到最终用户权利请求»] }]

-- 归属 · 按管理员指令处理成员使用钉钉提交产生的办公数据，排除法律法规另有规定时，组织对应的效果为组织控制数据归组织
def paragraph_7335 : Clause :=
  clause 7335 "@7335" "667d84b10cfe1cad" [
    express .organization .effect .user [.«组织控制数据归组织»]
      { required := [.«按管理员指令处理成员使用钉钉提交产生的办公数据»],
        excluded := [.«法律法规另有规定»] }]

-- 审计 · 组织要求审计时，平台应提供合理必要信息协助审计
def paragraph_7483 : Clause :=
  clause 7483 "6.1" "e8b79a95f31baa1a" [
    express .provider .duty .organization [.«提供合理必要信息协助审计»] { required := [.«组织要求审计»] },
    express .organization .duty .provider [.«保密审计所得信息»],
    express .parties .duty .provider [.«审计前书面确认范围»],
    express .organization .ban .provider [.«妨碍正常办公运营», .«审计服务器物理环境源码二进制等核心秘密»]]

-- 鉴证 · 平台应不定期引入权威第三方鉴证安全隐私
def paragraph_7678 : Clause :=
  clause 7678 "6.2" "41f7a3bf8054cafc" [
    express .provider .duty .organization [.«不定期引入权威第三方鉴证安全隐私»],
    express .provider .duty .organization [.«提供安全鉴证证书信息»] { required := [.«组织要求»] }]

-- 变更 · 收购兼并重组破产等变更适用下列分项
def paragraph_7782 : Clause :=
  clause 7782 "@7782" "d54de6971da1131d" [] (reason := "收购兼并重组破产等变更适用下列分项")

-- 通知 · 钉钉发生主体变更时，平台应书面告知有关情况
def paragraph_7804 : Clause :=
  clause 7804 "1)@7804" "80668e1c59b2b035" [
    express .provider .duty .organization [.«书面告知有关情况»]
      { required := [.«钉钉发生主体变更»] }] (sources := [7782])

-- 承继 · 钉钉发生主体变更时，平台应促成变更后主体承继权义并继续履责
def paragraph_7823 : Clause :=
  clause 7823 "2)@7823" "200ec48e97b4fa74" [
    express .provider .duty .organization [.«促成变更后主体承继权义并继续履责»]
      { required := [.«钉钉发生主体变更»] }] (sources := [7782])

-- 破产 · 钉钉破产且无承接方时，平台应返还或删除或销毁组织数据及成员个人信息
def paragraph_7867 : Clause :=
  clause 7867 "3)@7867" "ab15a49ac87560f3" [
    express .provider .duty .organization [.«返还或删除或销毁组织数据及成员个人信息»]
      { required := [.«钉钉破产», .«无承接方»] }] (sources := [7782])

-- 中止 · 组织发现并有证据，未按约处理或未有效保护或安全事件未立即纠正或未采取组织要求的有效补救时，组织有权视情节要求中止委托处理或终止本协议
def paragraph_7937 : Clause :=
  clause 7937 "8.1" "a74fbbb68fb58dd3" [
    express .organization .power .provider [.«视情节要求中止委托处理或终止本协议»]
      { required := [.«组织发现并有证据»],
        alternatives := [.«未按约处理», .«未有效保护», .«安全事件未立即纠正», .«未采取组织要求的有效补救»] }]

-- 违约 · 组织发现并有证据证明违反相关数据保护和网络安全条款时，平台对应的效果为构成违约
def paragraph_8121 : Clause :=
  clause 8121 "8.2" "a41967681b0deded" [
    express .provider .effect .organization [.«构成违约»]
      { required := [.«组织发现并有证据证明违反相关数据保护和网络安全条款»] },
    express .organization .power .provider [.«终止本协议»]
      { required := [.«组织发现并有证据证明违反相关数据保护和网络安全条款»] }]

-- 赔偿 · 受托违约或安全事件致约定损害且依法及最终判决认定赔偿时，平台应赔偿所担责任全部实际损失及合理费用
def paragraph_8206 : Clause :=
  clause 8206 "8.3" "1993b4a0aa054b93" [
    express .provider .duty .organization [.«赔偿所担责任全部实际损失及合理费用»]
      { required := [.«受托违约或安全事件致约定损害», .«依法及最终判决认定赔偿»] },
    express .provider .duty .user [.«赔偿所担责任全部实际损失及合理费用»]
      { required := [.«受托违约或安全事件致约定损害», .«依法及最终判决认定赔偿»] },
    express .organization .effect .provider [.«无本款特殊附带间接及后果性经济损害赔偿请求权»]]

-- 争议 · 双方对应的效果为适用中国法杭州余杭区人民法院一审
def paragraph_8424 : Clause :=
  clause 8424 "9.1" "ff76d7eb39a76fe8" [
    express .parties .effect .provider [.«适用中国法杭州余杭区人民法院一审»]]

-- 分割 · 条款无效或条款不可执行时，双方对应的效果为可分离且其余仍有效
def paragraph_8491 : Clause :=
  clause 8491 "9.2" "c9388f6d57b088b5" [
    express .parties .effect .provider [.«可分离且其余仍有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 优先 · 双方对应的效果为为三文件的组成部分、未约定事项适用三文件相关约定
def paragraph_8540 : Clause :=
  clause 8540 "9.3" "b892e07c124f08f2" [
    express .parties .effect .provider [.«为三文件的组成部分», .«未约定事项适用三文件相关约定»],
    express .parties .priority .provider [.«委托协议相关约定优先»]
      { required := [.«与钉钉服务协议冲突»] }
      (takesPriority := ["第9条第3款"])]
    (needs := ["第9条第3款", "钉钉服务协议@ADD", "钉钉认证企业组织服务协议@ADCT", "钉钉隐私政策@ADPZ"])

def agreement : Agreement where
  version := "alibaba-dingtalk-entrustment-cn-cbe20344ea38c11b"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司与开通使用服务的企业组织用户。按标题和委托事项核实组织身份"
  clauses := [
    paragraph_42, paragraph_153, paragraph_261, paragraph_431,
    paragraph_501, paragraph_626, paragraph_867, paragraph_1062,
    paragraph_1193, paragraph_1262, paragraph_1460, paragraph_1618,
    paragraph_1861, paragraph_2062, paragraph_2189, paragraph_2235,
    paragraph_2286, paragraph_2342, paragraph_2686, paragraph_2996,
    paragraph_3147, paragraph_3351, paragraph_3656, paragraph_3831,
    paragraph_3916, paragraph_4013, paragraph_4138, paragraph_4244,
    paragraph_4356, paragraph_4476, paragraph_4538, paragraph_4603,
    paragraph_4672, paragraph_4828, paragraph_5306, paragraph_5697,
    paragraph_5921, paragraph_6095, paragraph_6324, paragraph_6602,
    paragraph_6769, paragraph_6985, paragraph_7064, paragraph_7335,
    paragraph_7483, paragraph_7678, paragraph_7782, paragraph_7804,
    paragraph_7823, paragraph_7867, paragraph_7937, paragraph_8121,
    paragraph_8206, paragraph_8424, paragraph_8491, paragraph_8540]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344
