import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea

open Lean4Terms.Agreements

-- 阅读 · 开发者与平台签约
def paragraph_86 : Clause :=
  clause 86 "@86" "c99dec51ed681f3e" [
    express .user .duty .provider [.«注册认证或使用前仔细读懂全部内容»]]

-- 接受 · 点击确认或其他方式选择接受时，用户对应的效果为视为充分阅读理解并同意全部
def paragraph_187 : Clause :=
  clause 187 "@187" "40e2115752c31c59" [
    express .user .effect .provider [.«视为充分阅读理解并同意全部»] { alternatives := [.«点击确认», .«其他方式选择接受»] },
    express .user .ban .provider [.«注册或使用»] { required := [.«不同意任一内容»] }]

-- 附加 · 平台可能特定服务适用附加条款
def paragraph_262 : Clause :=
  clause 262 "@262" "f2461168a9b91816" [
    express .provider .possibility .user [.«特定服务适用附加条款»],
    express .provider .duty .user [.«同步提供附加条款»] { required := [.«适用附加条款»] },
    express .parties .effect .provider [.«附加条款纳入协议»] { required := [.«适用附加条款», .«使用相关服务»] },
    express .parties .priority .provider [.«服务范围内附加条款优先»]
      { required := [.«适用附加条款», .«使用相关服务», .«与主协议冲突»] }
      (takesPriority := ["相应服务附加条款"])]
    (needs := ["相应服务附加条款", "开放平台隐私政策", "专业版SDK隐私声明", "专业版SDK合规使用指南", "应用开发与上架规范", "商户结算协议"])

-- 代理 · 代表他方接受时，用户应声明确保有权约束雇主或实体
def paragraph_509 : Clause :=
  clause 509 "@509" "cb66ee7661becab2" [
    express .user .duty .provider [.«声明确保有权约束雇主或实体»] { required := [.«代表他方接受»] }]

-- 定义 · 另有约定除外
def paragraph_574 : Clause :=
  clause 574 "@574" "e6f319bd6e51e199" [] (reason := "另有约定除外")

-- 主体 · 上海智信普惠科技为签约方
def paragraph_601 : Clause :=
  clause 601 "1.1" "ebcda8b0a7ab5df5" [] (reason := "上海智信普惠科技为签约方")

-- 平台 · 技能与行业两子平台，通过网站控制台及对接系统供能力工具分发
def paragraph_641 : Clause :=
  clause 641 "1.2" "274b678d2b237e35" [] (reason := "技能与行业两子平台，通过网站控制台及对接系统供能力工具分发")

-- 硬件 · 千问AI眼镜与后续AI穿戴终端
def paragraph_757 : Clause :=
  clause 757 "1.3" "45662e2fec5737a4" [] (reason := "千问AI眼镜与后续AI穿戴终端")

-- 技能 · 基本应用单元，语音等交互
def paragraph_801 : Clause :=
  clause 801 "1.4" "31922b51e8dfe0bf" [
    express .user .permission .provider [.«对话模板或空白文档创建技能»]]

-- 插件 · 可被技能或平台调用的资源库扩展组件
def paragraph_926 : Clause :=
  clause 926 "1.5" "80637f5f72fb7a76" [] (reason := "可被技能或平台调用的资源库扩展组件")

-- 接口 · 标准网络接口取外部数据服务
def paragraph_982 : Clause :=
  clause 982 "1.5(1)" "66aa84e4f2b6593f" [] (sources := [926]) (reason := "标准网络接口取外部数据服务")

-- 上下文 · 模型上下文协议管理上下文及调用工具
def paragraph_1038 : Clause :=
  clause 1038 "1.5(2)" "6a133f00436219c7" [] (sources := [926]) (reason := "模型上下文协议管理上下文及调用工具")

-- 智能体 · 自主决策多步任务编排
def paragraph_1117 : Clause :=
  clause 1117 "1.5(3)" "3175b2307605685f" [] (sources := [926]) (reason := "自主决策多步任务编排")

-- 产品 · 技能与插件，亦称应用
def paragraph_1166 : Clause :=
  clause 1166 "1.6" "f2609513e35c13f2" [] (reason := "技能与插件，亦称应用")

-- 能力 · 面向开发者的能力集合
def paragraph_1198 : Clause :=
  clause 1198 "1.7" "38d01e52ac8e88cb" [] (reason := "面向开发者的能力集合")

-- 端侧 · 语音影像渲染及传感器
def paragraph_1227 : Clause :=
  clause 1227 "1.7(1)" "e61121a0974b6d8a" [] (sources := [1198]) (reason := "语音影像渲染及传感器")

-- 云端 · 推理推送及认证
def paragraph_1346 : Clause :=
  clause 1346 "1.7(2)" "131ed3ec4b2a6db8" [] (sources := [1198]) (reason := "推理推送及认证")

-- 生态 · 接口上下文协议与智能体接入
def paragraph_1389 : Clause :=
  clause 1389 "1.7(3)" "bbcfa42286b06acc" [] (sources := [1198]) (reason := "接口上下文协议与智能体接入")

-- 工具 · 安卓与苹果原生SDK
def paragraph_1431 : Clause :=
  clause 1431 "1.8" "edc7418f0f580aec" [
    express .user .duty .provider [.«同守专业版隐私与合规要求»]
      { required := [.«使用SDK»] }]
    (needs := ["专业版SDK隐私声明", "专业版SDK合规使用指南"])

-- 接口 · 平台应用程序开放接口
def paragraph_1549 : Clause :=
  clause 1549 "1.9" "de17f9b6531b7379" [] (reason := "平台应用程序开放接口")

-- 框架 · 技能脚手架调试部署工具
def paragraph_1578 : Clause :=
  clause 1578 "1.10" "96a3af30a1b0e9ee" [] (reason := "技能脚手架调试部署工具")

-- 控制 · 项目资源设备管理互动答疑后台
def paragraph_1638 : Clause :=
  clause 1638 "1.11" "0670833ef8b38bba" [] (reason := "项目资源设备管理互动答疑后台")

-- 凭证 · 创建后生成用于接口身份验证的应用标识
def paragraph_1730 : Clause :=
  clause 1730 "1.12" "accd6638473a07a7" [] (reason := "创建后生成用于接口身份验证的应用标识")

-- 账号 · 通过千问登录实名后注册的开发者账号
def paragraph_1814 : Clause :=
  clause 1814 "1.13" "6e89560cdfffa269" [] (reason := "通过千问登录实名后注册的开发者账号")

-- 终端 · 以下他方用户指自用硬件与应用且非转分发转售的自然人
def paragraph_1856 : Clause :=
  clause 1856 "1.14" "c4a30384a2913e62" [] (reason := "以下他方用户指自用硬件与应用且非转分发转售的自然人")

-- 信息 · 应用相关内容描述及营销资料等
def paragraph_1908 : Clause :=
  clause 1908 "1.15" "1eb79d98be1ae65d" [] (reason := "应用相关内容描述及营销资料等")

-- 关联 · 直接间接控制受控共同受控，选任管理者投票权至少一半
def paragraph_1968 : Clause :=
  clause 1968 "1.16" "5bf73703e9c86142" [] (reason := "直接间接控制受控共同受控，选任管理者投票权至少一半")

-- 个人 · 自然人已识别或可识别相关记录
def paragraph_2087 : Clause :=
  clause 2087 "1.17" "934966a08278f191" [] (needs := ["个人信息保护法"]) (reason := "自然人已识别或可识别相关记录")

-- 创建 · 使用平台服务时，用户应先创建开发者账号、在线实名认证开通
def paragraph_2159 : Clause :=
  clause 2159 "2.1" "1252e1dfe466aedd" [
    express .user .duty .provider [.«先创建开发者账号», .«在线实名认证开通»] { required := [.«使用平台服务»] }]

-- 分支 · 个人三项和组织两项分支择一，不从首登推得开通
def paragraph_2218 : Clause :=
  clause 2218 "2.2" "c4bda81032a8a332" [
    express .user .duty .provider [.«满足个人三项或组织两项方能开通»] { required := [.«申请开通开发者账号»] }]

-- 年龄 · 个人申请开通时，用户应达到订约法定年龄境内年满十八
def paragraph_2273 : Clause :=
  clause 2273 "2.2(1)" "a35ba56bc144b3da" [
    express .user .duty .provider [.«达到订约法定年龄境内年满十八»]
      { required := [.«个人申请开通»] }] (sources := [2218])

-- 禁令 · 个人申请开通时，用户应未被适用法律禁止接受服务
def paragraph_2316 : Clause :=
  clause 2316 "2.2(2)" "06db3a12264d7399" [
    express .user .duty .provider [.«未被适用法律禁止接受服务»] { required := [.«个人申请开通»] }] (sources := [2218])

-- 责任 · 个人申请开通时，用户应有订约能力且能负违约责任
def paragraph_2338 : Clause :=
  clause 2338 "2.2(3)" "f25d4cbf86409cfd" [
    express .user .duty .provider [.«有订约能力且能负违约责任»] { required := [.«个人申请开通»] }] (sources := [2218])

-- 或 · 后两项属于另一分支
def paragraph_2369 : Clause :=
  clause 2369 "2.2@2369" "cfe59e3d4acbc7e2" [] (sources := [2218]) (reason := "后两项属于另一分支")

-- 组织 · 组织申请开通时，组织应系合法成立独立法人或其他组织
def paragraph_2371 : Clause :=
  clause 2371 "2.2(4)" "4a76c4382e1fc448" [
    express .organization .duty .provider [.«系合法成立独立法人或其他组织»]
      { required := [.«组织申请开通»] }] (sources := [2218])

-- 资质 · 组织申请开通时，组织应具备订约所需资质许可
def paragraph_2391 : Clause :=
  clause 2391 "2.2(5)" "25fb850c78a12b86" [
    express .organization .duty .provider [.«具备订约所需资质许可»]
      { required := [.«组织申请开通»] }] (sources := [2218])

-- 审查 · 平台有权审查注册条件
def paragraph_2416 : Clause :=
  clause 2416 "2.3" "ab21e0430ea1d0d2" [
    express .provider .power .user [.«审查注册条件»],
    express .user .duty .provider [.«配合提供必要材料»]]

-- 首次 · 用户应用本人合法持有千问账号登录
def paragraph_2462 : Clause :=
  clause 2462 "2.4" "34184d63f832f3e6" [
    express .user .duty .provider [.«用本人合法持有千问账号登录»],
    express .provider .effect .user [.«自动创建开发者账号»] { required := [.«首次登录»] }]

-- 更新 · 用户应实名及签约材料真实准确完整
def paragraph_2516 : Clause :=
  clause 2516 "2.5" "22373f433b4a4cc0" [
    express .user .duty .provider [.«实名及签约材料真实准确完整»],
    express .user .duty .provider [.«变更后三工作日内修改并经控制台或邮件通知审核»] { required := [.«信息变化»] },
    express .user .liability .provider [.«平台一切损失责任惩罚»] { required := [.«认证不准或更新迟延导致»] },
    express .provider .power .user [.«随时中止或终止服务»] { required := [.«认证不准或更新迟延»] }]

-- 凭证 · 用户不得与任何第三方分享账号密码应用凭证
def paragraph_2686 : Clause :=
  clause 2686 "2.6" "37f2c73abc62cdcb" [
    express .user .ban .provider [.«与任何第三方分享账号密码应用凭证»],
    express .user .duty .provider [.«妥善保管账号密码应用凭证»],
    express .user .liability .provider [.«开发者账号全部活动»]]

-- 团队 · 用户可建团队纳成员账号、授权成员共同管理使用
def paragraph_2760 : Clause :=
  clause 2760 "2.7" "62ea053e93c97add" [
    express .user .permission .provider [.«建团队纳成员账号», .«授权成员共同管理使用»],
    express .user .duty .provider [.«告知团队平台与成员账号不直接合作»] { required := [.«建立团队»] },
    express .user .liability .provider [.«团队成员全部行为»] { required := [.«团队成员账号活动»] }]

-- 失权 · 不再有权接受履约时，用户应立即通知并移除产品
def paragraph_2906 : Clause :=
  clause 2906 "2.8" "ab28c7216b12e5fb" [
    express .user .duty .provider [.«立即通知并移除产品»] { required := [.«不再有权接受履约»] },
    express .provider .power .user [.«暂停或终止服务»] { required := [.«不再有权接受履约»] }]

-- 再注 · 用户不得违宗旨挪用账号
def paragraph_2985 : Clause :=
  clause 2985 "2.9" "65d02405b765e417" [
    express .user .ban .provider [.«违宗旨挪用账号»],
    express .user .ban .provider [.«重新注册»]
      { required := [.«因违约被停服或删号»],
        excluded := [.«平台事先书面同意»] }]

-- 承诺 · 下列为开发者陈述保证承诺
def paragraph_3076 : Clause :=
  clause 3076 "3.1" "e2c095a2325d825c" [] (reason := "下列为开发者陈述保证承诺")

-- 权源 · 用户应确保具足权利授权且订立履约不违反他约不侵权守法
def paragraph_3095 : Clause :=
  clause 3095 "3.1(1)" "a5aa3c04bf6dc6ca" [
    express .user .duty .provider [.«确保具足权利授权且订立履约不违反他约不侵权守法»]] (sources := [3076])

-- 合规 · 用户应活动服务使用产品推广及内容守适用法规政策行业惯例地域指南且不侵权
def paragraph_3168 : Clause :=
  clause 3168 "3.1(2)" "3465726caf74471e" [
    express .user .duty .provider [.«活动服务使用产品推广及内容守适用法规政策行业惯例地域指南且不侵权»]] (sources := [3076])

-- 安全 · 用户应遵守适用网络安全规定
def paragraph_3312 : Clause :=
  clause 3312 "3.1(3)" "30143f76c359dbd4" [
    express .user .duty .provider [.«遵守适用网络安全规定»],
    express .user .ban .provider [.«从事参与干扰中断破坏或未授权访问平台第三方财产服务»]] (sources := [3076])

-- 运营 · 用户不得干扰或试图干扰正常运营
def paragraph_3392 : Clause :=
  clause 3392 "3.1(4)" "c095e7f3cd8891a6" [
    express .user .ban .provider [.«干扰或试图干扰正常运营»]] (sources := [3076])

-- 规避 · 用户不得越过尝试或声称能越过保护或分析工具、故意误导用户以为直接与平台互动
def paragraph_3413 : Clause :=
  clause 3413 "3.1(5)" "f017cfa4d6c346cb" [
    express .user .ban .provider [.«越过尝试或声称能越过保护或分析工具», .«故意误导用户以为直接与平台互动»]] (sources := [3076])

-- 政策 · 用户应持续遵守协议管理政策指南规则
def paragraph_3480 : Clause :=
  clause 3480 "3.1(6)" "7928a0dfda782260" [
    express .user .duty .provider [.«持续遵守协议管理政策指南规则»]] (sources := [3076])

-- 牵连 · 用户不得参与涉及违法致平台违法或被罚制裁限制担责活动
def paragraph_3530 : Clause :=
  clause 3530 "3.1(7)" "23adc1fe6ac1ac73" [
    express .user .ban .provider [.«参与涉及违法致平台违法或被罚制裁限制担责活动»]] (sources := [3076])

-- 体验 · 兼容适配或违规致体验舆情追责问询时，用户应解决并回复用户或第三方
def paragraph_3631 : Clause :=
  clause 3631 "3.1(8)" "867cc75db6125fe0" [
    express .user .duty .provider [.«解决并回复用户或第三方»] { required := [.«兼容适配或违规致体验舆情追责问询»] },
    express .user .ban .provider [.«以任何方式引导至平台»] { required := [.«兼容适配或违规致体验舆情追责问询»] },
    express .provider .power .user [.«暂停分发运营», .«回收降级能力», .«披露真正责任方», .«进一步追责»]
      { required := [.«违反体验处置义务»] }] (sources := [3076])

-- 披露 · 拟向第三方披露公司品牌商标协议等时，用户应先获平台书面许可
def paragraph_3864 : Clause :=
  clause 3864 "3.2" "1da7dbad2efcad6b" [
    express .user .duty .provider [.«先获平台书面许可»] { required := [.«拟向第三方披露公司品牌商标协议等»] },
    express .user .ban .provider [.«公开表达暗示合作», .«声称获赞助认可»] { excluded := [.«平台事先明确书面同意»] },
    express .user .duty .provider [.«解决纠纷消除不利»] { required := [.«违规披露致第三方主张或平台不利»] }]

-- 许可 · 遵守平台协议指南安全要求时，用户可有限非独占不可转让不可转授权可撤销地访问使用服务
def paragraph_4112 : Clause :=
  clause 4112 "3.3" "feaab260046e412d" [
    express .user .permission .provider [.«有限非独占不可转让不可转授权可撤销地访问使用服务»]
      { required := [.«遵守平台协议指南安全要求»] },
    express .user .liability .provider [.«自负损失»] { required := [.«安全措施不足致损»] },
    express .user .duty .group [.«赔偿平台和终端用户»] { required := [.«安全措施不足致平台和终端用户损失»] }]

-- 违反 · 发现开发者违反承诺保证约定时，平台有权合理选一种或多种不妨其他救济、随时删信息或终止分发推广运营、要求替换修改违法侵权内容、停止服务、暂时中止履约含付款、删开发者账号
def paragraph_4244 : Clause :=
  clause 4244 "3.4" "4a186c094290084f" [
    express .provider .power .user [.«合理选一种或多种不妨其他救济», .«随时删信息或终止分发推广运营», .«要求替换修改违法侵权内容», .«停止服务», .«暂时中止履约含付款», .«删开发者账号»]
      { required := [.«发现开发者违反承诺保证约定»] }]

-- 续项 · 发现开发者违反承诺保证约定时，平台有权暂停或终止协议
def paragraph_4414 : Clause :=
  clause 4414 "⑥" "a5851e2bbbe7528b" [
    express .provider .power .user [.«暂停或终止协议»] { required := [.«发现开发者违反承诺保证约定»] },
    express .user .liability .provider [.«自担开发者或终端用户损失»]
      { required := [.«前项处置致损»] }] (sources := [4244])

-- 调试 · 使用云调试时，用户不得在测试设备留个人信息
def paragraph_4451 : Clause :=
  clause 4451 "3.5" "b1f13ed1a2e08101" [
    express .user .ban .provider [.«在测试设备留个人信息»] { required := [.«使用云调试»] },
    express .user .liability .provider [.«全部后果责任»] { required := [.«违规留存个人信息»] },
    express .provider .duty .user [.«删除测试设备上传包应用测试数据»] { required := [.«停用云调试»] }]

-- 支持 · 平台无须提供支持升级改进修改
def paragraph_4588 : Clause :=
  clause 4588 "3.6" "8a6eb5fd87a0f325" [
    express .provider .noDuty .user [.«提供支持升级改进修改»],
    express .provider .power .user [.«随时无预告停止支持»] { required := [.«已决定提供支持»] }]

-- 服务 · 以下列举开发者服务
def paragraph_4682 : Clause :=
  clause 4682 "4.1" "d29f90effcd73b12" [] (reason := "以下列举开发者服务")

-- 文档 · 平台对应的效果为提供接口与工具文档指南示例
def paragraph_4701 : Clause :=
  clause 4701 "4.1(1)" "6e0e1f69e6c8eb33" [
    express .provider .effect .user [.«提供接口与工具文档指南示例»]] (sources := [4682])

-- 控制 · 平台对应的效果为项目资源插件设备及互动自助管理
def paragraph_4743 : Clause :=
  clause 4743 "4.1(2)" "83776147f2a1f6a9" [
    express .provider .effect .user [.«项目资源插件设备及互动自助管理»]] (sources := [4682])

-- 调用 · 平台对应的效果为开放端云能力语音影像渲染传感推理双端SDK及生态接入
def paragraph_4824 : Clause :=
  clause 4824 "4.1(3)" "4f0d8897e00b97a8" [
    express .provider .effect .user [.«开放端云能力语音影像渲染传感推理双端SDK及生态接入»]] (sources := [4682])

-- 框架 · 平台对应的效果为技能创建调试验证审核上线管理
def paragraph_4906 : Clause :=
  clause 4906 "4.1(4)" "b58c0cc2d860a20c" [
    express .provider .effect .user [.«技能创建调试验证审核上线管理»]] (sources := [4682])

-- 发布 · 平台对应的效果为提供审核发布更新
def paragraph_4982 : Clause :=
  clause 4982 "4.1(5)" "0c26e970af379d1f" [
    express .provider .effect .user [.«提供审核发布更新»],
    express .provider .effect .user [.«自动发布供终端语音使用»]
      { required := [.«测试通过», .«审核通过»] }] (sources := [4682])

-- 社区 · 平台对应的效果为提供技术交流互助经验分享
def paragraph_5052 : Clause :=
  clause 5052 "4.1(6)" "d2eedfda7d4533b9" [
    express .provider .effect .user [.«提供技术交流互助经验分享»]] (sources := [4682])

-- 定制 · 企业开发者时，平台对应的效果为行业定制镜云应用及专属机
def paragraph_5082 : Clause :=
  clause 5082 "4.1(7)" "9e69fa56ac11a319" [
    express .provider .effect .organization [.«行业定制镜云应用及专属机»]
      { required := [.«企业开发者»] }] (sources := [4682])

-- 其他 · 平台对应的效果为提供不时发布的其他开发者服务
def paragraph_5140 : Clause :=
  clause 5140 "4.1(8)" "a4ce588f8d7ad8e3" [
    express .provider .effect .user [.«提供不时发布的其他开发者服务»]] (sources := [4682])

-- 调整 · 业务发展需要时，平台有权增调或终止服务
def paragraph_5160 : Clause :=
  clause 5160 "4.2" "03a20b13ed2801ae" [
    express .provider .power .user [.«增调或终止服务»] { required := [.«业务发展需要»] },
    express .provider .duty .user [.«提前公告站内信等通知»] { required := [.«调整服务»] },
    express .parties .effect .provider [.«新增服务适用本协议»]
      { required := [.«新增服务»],
        excluded := [.«特别声明»] }]

-- 付费 · 平台可能区分收费免费
def paragraph_5243 : Clause :=
  clause 5243 "4.3" "ba4890d34a5cc26f" [
    express .provider .possibility .user [.«区分收费免费»],
    express .parties .duty .provider [.«另约具体内容计费支付条款»] { required := [.«收费服务»] },
    express .provider .duty .user [.«平台公示»] { required := [.«收费服务»] }]

-- 反向 · 用户对应的效果为授予平台及关联方下列非独占免费不可撤销权利
def paragraph_5314 : Clause :=
  clause 5314 "5.1" "41369608f10cb244" [
    express .user .effect .provider [.«授予平台及关联方下列非独占免费不可撤销权利»]]

-- 分发 · 排除已移除且不再提供时，相关主体可所选国家地区向终端用户提供产品
def paragraph_5352 : Clause :=
  clause 5352 "5.1(1)" "d5098198e30f834c" [
    express .group .permission .user [.«所选国家地区向终端用户提供产品»] { excluded := [.«已移除且不再提供»] },
    express .group .effect .user [.«分发提供权立即终止»] { required := [.«已移除且不再提供»] }] (sources := [5314])

-- 推广 · 开发者使用服务期间，提供服务或分发推广产品或推广改进平台服务或推广平台及关联方时，相关主体可用测分析存展复制包装产品及信息
def paragraph_5414 : Clause :=
  clause 5414 "5.1(2)" "f6de20b38db4fadb" [
    express .group .permission .user [.«用测分析存展复制包装产品及信息»]
      { required := [.«开发者使用服务期间»],
        alternatives := [.«提供服务», .«分发推广产品», .«推广改进平台服务», .«推广平台及关联方»] }] (sources := [5314])

-- 争议 · 仅为可能的产品争议纠纷诉讼时，相关主体可全球留一个或多个电子副本
def paragraph_5519 : Clause :=
  clause 5519 "5.1(3)" "c28ef4371ae04f05" [
    express .group .permission .user [.«全球留一个或多个电子副本»]
      { required := [.«仅为可能的产品争议纠纷诉讼»] }] (sources := [5314])

-- 转许 · 履行本协议且受许人为服务方或代表时，相关主体有权分授第五章第一条第二项平台相关权利
def paragraph_5584 : Clause :=
  clause 5584 "5.2" "8076a30dc0751c15" [
    express .group .power .user [.«分授第五章第一条第二项平台相关权利»]
      { required := [.«履行本协议», .«受许人为服务方或代表»] }] (sources := [5414])

-- 平台 · 相关主体对应的效果为享品牌平台工具框架接口软件等全部知识产权
def paragraph_5660 : Clause :=
  clause 5660 "5.3" "74f1132acf8fbc00" [
    express .group .effect .user [.«享品牌平台工具框架接口软件等全部知识产权»],
    express .user .duty .provider [.«获事先明确书面许可方可使用»] { required := [.«开发推广中需用平台内容或知识产权»] }]

-- 使用 · 排除事先书面许可时，用户不得用复制出版发行修改转载翻译传播分发平台内容
def paragraph_5866 : Clause :=
  clause 5866 "5.3(1)" "6d78c2f34b2615ac" [
    express .user .ban .provider [.«用复制出版发行修改转载翻译传播分发平台内容»]
      { excluded := [.«事先书面许可»] } (ways := [.direct, .assist])] (sources := [5660])

-- 处分 · 排除事先书面许可时，用户不得租借出售再许可转让等处分平台内容及权利
def paragraph_5910 : Clause :=
  clause 5910 "5.3(2)" "6620495f3ceac97c" [
    express .user .ban .provider [.«租借出售再许可转让等处分平台内容及权利»]
      { excluded := [.«事先书面许可»] } (ways := [.direct, .assist])] (sources := [5660])

-- 逆向 · 排除平台书面许可时，用户不得对软件安全组件复制逆向探源作衍生
def paragraph_5964 : Clause :=
  clause 5964 "5.4" "d9d1b2f737547d57" [
    express .user .ban .provider [.«对软件安全组件复制逆向探源作衍生»]
      { excluded := [.«平台书面许可»] } (ways := [.direct, .assist, .encourage])]

-- 产品 · 独立开发，排除平台享有权利的基础组件时，用户对应的效果为享自研开发者产品知识产权
def paragraph_6068 : Clause :=
  clause 6068 "5.5" "ae53263e282795f5" [
    express .user .effect .provider [.«享自研开发者产品知识产权»]
      { required := [.«独立开发»],
        excluded := [.«平台享有权利的基础组件»] }]

-- 侵权 · 用户应保证产品及素材不侵第三方知识产权
def paragraph_6146 : Clause :=
  clause 6146 "5.6" "e67d57c5880dee12" [
    express .user .duty .provider [.«保证产品及素材不侵第三方知识产权»],
    express .user .duty .provider [.«全赔平台损失»] { required := [.«知产侵权致平台损失担责»] }]

-- 开源 · 平台可能提供开源组件
def paragraph_6243 : Clause :=
  clause 6243 "5.7" "52cf8759f6a5266f" [
    express .provider .possibility .user [.«提供开源组件»],
    express .user .duty .provider [.«依适用开源许可»] { required := [.«使用开源组件»] }]

-- 保持 · 排除另有明确书面约定时，双方对应的效果为各方知识产权所有权不转移
def paragraph_6302 : Clause :=
  clause 6302 "5.8" "8504a3c0a9d46aac" [
    express .parties .effect .provider [.«各方知识产权所有权不转移»] { excluded := [.«另有明确书面约定»] }]

-- 保密 · 协议有效期且接收非公开信息时，双方应严格保密限履约使用、合理保护不弱于自身、确保必要接触人员义务不弱于本条
def paragraph_6350 : Clause :=
  clause 6350 "6.1" "97d0e91015461a33" [
    express .parties .duty .provider [.«严格保密限履约使用», .«合理保护不弱于自身», .«确保必要接触人员义务不弱于本条»]
      { required := [.«协议有效期», .«接收非公开信息»] },
    express .parties .ban .provider [.«向第三方披露»]
      { required := [.«协议有效期», .«接收非公开信息»],
        excluded := [.«披露方事先书面同意»] }]

-- 返还 · 协议终止或披露方要求，排除履约必要保留或法律强制保留或应诉必要保留或保护自己及第三方权利必要保留时，双方应立即返还全部保密信息及副本
def paragraph_6594 : Clause :=
  clause 6594 "6.2" "f2afdfb6e1d0af60" [
    express .parties .duty .provider [.«立即返还全部保密信息及副本»]
      { alternatives := [.«协议终止», .«披露方要求»],
        excluded := [.«履约必要保留», .«法律强制保留», .«应诉必要保留», .«保护自己及第三方权利必要保留»] },
    express .parties .duty .provider [.«告知理由范围并持续保护»] { required := [.«例外保留保密信息»] },
    express .parties .effort .provider [.«合理限制披露范围»] { required := [.«例外保留保密信息»] }]

-- 隐私 · 开发者信息另见隐私政策
def paragraph_6758 : Clause :=
  clause 6758 "7.1" "e19bc3e7705cf7fd" [] (needs := ["千问AI硬件开放平台隐私政策"]) (reason := "开发者信息另见隐私政策")

-- 终端 · 用户应尊重终端隐私遵守分发地保护法规
def paragraph_6814 : Clause :=
  clause 6814 "7.2" "2a88575769365744" [
    express .user .duty .provider [.«尊重终端隐私遵守分发地保护法规»]]

-- 收集 · 需采终端用户个人信息时，用户应遵守合法正当必要诚信且以自己名义发布隐私政策
def paragraph_6878 : Clause :=
  clause 6878 "7.2(1)" "cd1c1b8fd170ea5f" [
    express .user .duty .provider [.«遵守合法正当必要诚信且以自己名义发布隐私政策»] { required := [.«需采终端用户个人信息»] },
    express .user .duty .otherUser [.«告知目的方式范围并获明示同意»]
      { required := [.«需采终端用户个人信息»] }] (sources := [6814])

-- 敏感 · 采终端用户敏感信息时，用户应取得单独同意
def paragraph_7004 : Clause :=
  clause 7004 "7.2(2)" "a12122d81cc1eb01" [
    express .user .duty .otherUser [.«取得单独同意»] { required := [.«采终端用户敏感信息»] },
    express .user .duty .provider [.«依法开展个人信息保护影响评估»]
      { required := [.«采终端用户敏感信息»] }] (sources := [6814])

-- 改用 · 有用户界面时，用户应显著展示隐私政策
def paragraph_7082 : Clause :=
  clause 7082 "7.2(3)" "c307a07f2501e74d" [
    express .user .duty .otherUser [.«显著展示隐私政策»] { required := [.«有用户界面»] },
    express .user .ban .provider [.«改变已收数据用途»] { excluded := [.«终端用户授权»] }] (sources := [6814])

-- 标识 · 唯一识别设备或终端用户目的时，用户不得采持久设备标识衍生数据或从设备取任何数据
def paragraph_7151 : Clause :=
  clause 7151 "7.2(4)" "a8023b3c027c7ae4" [
    express .user .ban .provider [.«采持久设备标识衍生数据或从设备取任何数据»]
      { required := [.«唯一识别设备或终端用户目的»] }] (sources := [6814])

-- 禁止 · 用户不得非法跟踪泄露破坏等侵犯个人数据隐私
def paragraph_7232 : Clause :=
  clause 7232 "7.2(5)" "d1bd6b83a53cea0e" [
    express .user .ban .provider [.«非法跟踪泄露破坏等侵犯个人数据隐私»]] (sources := [6814])

-- 行权 · 用户应提供便捷查复制改删注销等路径
def paragraph_7281 : Clause :=
  clause 7281 "7.2(6)" "871b56cc3cd62138" [
    express .user .duty .otherUser [.«提供便捷查复制改删注销等路径»]] (sources := [6814])

-- 合规 · 下列为SDK义务
def paragraph_7327 : Clause :=
  clause 7327 "7.3" "46f805cb019daa3f" [] (reason := "下列为SDK义务")

-- 规则 · 使用SDK时，用户应守隐私与合规指南含告知采集类型适配并及时跟版
def paragraph_7340 : Clause :=
  clause 7340 "7.3(1)" "20fd1816f35cdbae" [
    express .user .duty .provider [.«守隐私与合规指南含告知采集类型适配并及时跟版»]
      { required := [.«使用SDK»] }] (sources := [7327])
    (needs := ["专业版SDK隐私声明", "专业版SDK合规使用指南"])

-- 集成 · 自有应用集成SDK时，用户应在隐私政策如实披露SDK名称提供方数据范围及目的
def paragraph_7466 : Clause :=
  clause 7466 "7.3(2)" "6f78f7ed0efe8289" [
    express .user .duty .otherUser [.«在隐私政策如实披露SDK名称提供方数据范围及目的»]
      { required := [.«自有应用集成SDK»] }] (sources := [7327])

-- 保护 · 用户不得逆向修改篡改SDK或绕隐私安全机制
def paragraph_7530 : Clause :=
  clause 7530 "7.3(3)" "d8477e95da94244a" [
    express .user .ban .provider [.«逆向修改篡改SDK或绕隐私安全机制»]] (sources := [7327])

-- 更新 · SDK隐私声明更新或合规指南更新时，用户应通知的合理期限内完成适配
def paragraph_7574 : Clause :=
  clause 7574 "7.3(4)" "2c55b14ecd8d242c" [
    express .user .duty .provider [.«通知的合理期限内完成适配»]
      { alternatives := [.«SDK隐私声明更新», .«合规指南更新»] }] (sources := [7327])

-- 限制 · 下列针对经平台获得数据
def paragraph_7651 : Clause :=
  clause 7651 "7.4" "ba275c5cd7c479d9" [] (reason := "下列针对经平台获得数据")

-- 目的 · 用户应仅用于产品功能实现必要范围
def paragraph_7663 : Clause :=
  clause 7663 "7.4(1)" "7e7f5e42a5770418" [
    express .user .duty .provider [.«仅用于产品功能实现必要范围»],
    express .user .ban .provider [.«超声明用途或用于无关目的»]] (sources := [7651])

-- 第三方 · 排除平台书面授权时，用户不得向第三方传享售或提供平台数据
def paragraph_7757 : Clause :=
  clause 7757 "7.4(2)" "9a682dc942ebc3a1" [
    express .user .ban .provider [.«向第三方传享售或提供平台数据»] { excluded := [.«平台书面授权»] },
    express .user .ban .provider [.«向第三方传享售或提供平台数据»]
      { excluded := [.«终端用户明示同意»] }] (sources := [7651])

-- 画像 · 用户不得利用开放能力未经授权作画像自动决定或歧视服务
def paragraph_7819 : Clause :=
  clause 7819 "7.4(3)" "9578b9cc4220bfe2" [
    express .user .ban .provider [.«利用开放能力未经授权作画像自动决定或歧视服务»]] (sources := [7651])

-- 安全 · 下列为数据安全义务
def paragraph_7866 : Clause :=
  clause 7866 "7.5" "a73f798ba7333cbf" [] (reason := "下列为数据安全义务")

-- 防护 · 用户应必要技术管理措施防泄露篡改丢失
def paragraph_7878 : Clause :=
  clause 7878 "7.5(1)" "5e99b1dc9f791cb8" [
    express .user .duty .provider [.«必要技术管理措施防泄露篡改丢失»]] (sources := [7866])

-- 日志 · 用户应依法保存日志至少六个月
def paragraph_7921 : Clause :=
  clause 7921 "7.5(2)" "2874a9e172e1840e" [
    express .user .duty .provider [.«依法保存日志至少六个月»]] (sources := [7866])

-- 事件 · 已发生终端用户数据泄露或可能发生终端用户数据泄露时，用户应立即补救、二十四小时内通知
def paragraph_7956 : Clause :=
  clause 7956 "7.5(3)" "7c72335c706f2207" [
    express .user .duty .provider [.«立即补救», .«二十四小时内通知»]
      { alternatives := [.«已发生终端用户数据泄露», .«可能发生终端用户数据泄露»] },
    express .user .duty .otherUser [.«二十四小时内通知受影响用户»]
      { alternatives := [.«已发生终端用户数据泄露», .«可能发生终端用户数据泄露»] }] (sources := [7866])

-- 地区 · 取得境内终端用户相关个人信息或重要数据时，用户应境内存储
def paragraph_8013 : Clause :=
  clause 8013 "7.6" "5c9677d8e47bcba8" [
    express .user .duty .provider [.«境内存储»] { required := [.«取得境内终端用户相关个人信息或重要数据»] },
    express .user .duty .provider [.«依法循安全评估认证标准合同等路径»]
      { required := [.«取得境内终端用户相关个人信息或重要数据», .«确需出境»] }]

-- 纠纷 · 基于开发者产品发生隐私安全问题时，用户应负责与用户解决
def paragraph_8130 : Clause :=
  clause 8130 "7.7" "542833c36ca6d306" [
    express .user .duty .otherUser [.«负责与用户解决»] { required := [.«基于开发者产品发生隐私安全问题»] },
    express .provider .disclaimer .user [.«开发者产品与用户隐私安全问题»],
    express .provider .power .user [.«提解决建议»],
    express .provider .noDuty .user [.«提解决建议»],
    express .provider .power .user [.«解约且不影响其他救济»] { required := [.«违反第七章»] }]

-- 模型 · 调用语音交互云推理智能体等模型能力时，用户应遵守第八章
def paragraph_8283 : Clause :=
  clause 8283 "8.1" "518df357044eca23" [
    express .user .duty .provider [.«遵守第八章»] { required := [.«调用语音交互云推理智能体等模型能力»] }]

-- 规范 · 模型能力的使用条件
def paragraph_8350 : Clause :=
  clause 8350 "8.2" "e164d50462c49955" [] (reason := "模型能力的使用条件")

-- 生成 · 用户不得用模型生成违法违公德或侵权内容
def paragraph_8364 : Clause :=
  clause 8364 "8.2(1)" "fd2ed05cb0ca14bc" [
    express .user .ban .provider [.«用模型生成违法违公德或侵权内容»]] (sources := [8350])

-- 告知 · 使用AI，排除法规另定时，用户应界面或交互适当告知用AI
def paragraph_8407 : Clause :=
  clause 8407 "8.2(2)" "e0c5efc7e9042bae" [
    express .user .duty .otherUser [.«界面或交互适当告知用AI»]
      { required := [.«使用AI»],
        excluded := [.«法规另定»] },
    express .user .ban .provider [.«使终端用户误以为真人交互»]
      { required := [.«使用AI»],
        excluded := [.«法规另定»] }] (sources := [8350])

-- 标识 · 深度合成内容时，用户应依法显著标识
def paragraph_8489 : Clause :=
  clause 8489 "8.2(3)" "fa236f1ef51b09d0" [
    express .user .duty .provider [.«依法显著标识»]
      { required := [.«深度合成内容»] }] (sources := [8350])
    (needs := ["互联网信息服务深度合成管理规定", "生成式人工智能服务管理暂行办法", "人工智能生成合成内容标识办法"])

-- 权责 · 处理AI输出的责任
def paragraph_8595 : Clause :=
  clause 8595 "8.3" "e7465339feb4ae58" [] (reason := "处理AI输出的责任")

-- 行为 · 据开发者输入提示生成时，用户承担的责任为内容生成发布使用的法律责任
def paragraph_8609 : Clause :=
  clause 8609 "8.3(1)" "e844e865cf8670e8" [
    express .user .liability .provider [.«内容生成发布使用的法律责任»]
      { required := [.«据开发者输入提示生成»] }] (sources := [8595])

-- 保证 · 平台声明免于承担生成内容准确完整合法明示默示保证
def paragraph_8664 : Clause :=
  clause 8664 "8.3(2)" "a8fe41eaa5c6f8ef" [
    express .provider .disclaimer .user [.«生成内容准确完整合法明示默示保证»]] (sources := [8595])

-- 过滤 · AI生成内容时，用户应必要审核过滤确保合法不侵权
def paragraph_8705 : Clause :=
  clause 8705 "8.3(3)" "ef2f3f57fe872d09" [
    express .user .duty .provider [.«必要审核过滤确保合法不侵权»]
      { required := [.«AI生成内容»] }] (sources := [8595])

-- 人工 · 对外向终端用户提供服务时，用户应建健全审核机制并有效人工审核干预
def paragraph_8755 : Clause :=
  clause 8755 "8.3(4)" "7bddb03cbdfcffc6" [
    express .user .duty .provider [.«建健全审核机制并有效人工审核干预»]
      { required := [.«对外向终端用户提供服务»] }] (sources := [8595])

-- 算法 · 算法合规条件
def paragraph_8808 : Clause :=
  clause 8808 "8.4" "65928ac10a23a73d" [] (reason := "算法合规条件")

-- 服务 · 提供个性推荐搜索排序等算法服务时，用户应遵守推荐管理要求含备案标签管理用户选择
def paragraph_8818 : Clause :=
  clause 8818 "8.4(1)" "29c96ed6d852fb2b" [
    express .user .duty .provider [.«遵守推荐管理要求含备案标签管理用户选择»]
      { required := [.«提供个性推荐搜索排序等算法服务»] }] (sources := [8808])
    (needs := ["互联网信息服务算法推荐管理规定"])

-- 评估 · 用户应定期评估产品AI安全合规
def paragraph_8912 : Clause :=
  clause 8912 "8.4(2)" "bee915e2a16eda5e" [
    express .user .duty .provider [.«定期评估产品AI安全合规»]] (sources := [8808])

-- 能力 · 下列为调用限制
def paragraph_8961 : Clause :=
  clause 8961 "9.1" "eedf994836abbb23" [] (reason := "下列为调用限制")

-- 开放 · 用户应仅调正式开放且文档公开说明的能力
def paragraph_8973 : Clause :=
  clause 8973 "9.1(1)" "22eec8cff1893416" [
    express .user .duty .provider [.«仅调正式开放且文档公开说明的能力»],
    express .user .ban .provider [.«尝试调未公开接口或突破安全边界»]] (sources := [8961])

-- 授权 · 调用涉隐私设备能力时，用户应调用前确保获明确授权
def paragraph_9033 : Clause :=
  clause 9033 "9.1(2)" "bf454546056fa16f" [
    express .user .duty .otherUser [.«调用前确保获明确授权»]
      { required := [.«调用涉隐私设备能力»] }] (sources := [8961])

-- 限制 · 用户不得绕频率权限校验安全保护
def paragraph_9085 : Clause :=
  clause 9085 "9.1(3)" "1b4057111ef1b9d6" [
    express .user .ban .provider [.«绕频率权限校验安全保护»]] (sources := [8961])

-- 安全 · 产品设计与设备风险要求
def paragraph_9126 : Clause :=
  clause 9126 "9.2" "4ca21fbb4e7a30e2" [] (reason := "产品设计与设备风险要求")

-- 程序 · 用户不得含恶意代码病毒木马等危害设备用户程序
def paragraph_9138 : Clause :=
  clause 9138 "9.2(1)" "6076085d55fe2c45" [
    express .user .ban .provider [.«含恶意代码病毒木马等危害设备用户程序»]] (sources := [9126])

-- 运行 · 用户应确保不致过热耗电异常崩溃等影响正常使用
def paragraph_9185 : Clause :=
  clause 9185 "9.2(2)" "724f3f5dafbfaa49" [
    express .user .duty .provider [.«确保不致过热耗电异常崩溃等影响正常使用»]] (sources := [9126])

-- 注意 · 用户应充分考虑行走驾驶等场景避免分心风险交互
def paragraph_9236 : Clause :=
  clause 9236 "9.2(3)" "04f08bf36285b620" [
    express .user .duty .provider [.«充分考虑行走驾驶等场景避免分心风险交互»]] (sources := [9126])

-- 视野 · 镜端渲染技能且可能干扰视野安全时，用户不得强显遮挡内容
def paragraph_9300 : Clause :=
  clause 9300 "9.2(4)" "447f691783a140d0" [
    express .user .ban .provider [.«强显遮挡内容»]
      { required := [.«镜端渲染技能», .«可能干扰视野安全»] }] (sources := [9126])

-- 资源 · 适用系统资源规定
def paragraph_9346 : Clause :=
  clause 9346 "9.3" "cf694a848b5ac021" [] (reason := "适用系统资源规定")

-- 配额 · 用户应合理用计算存储网络遵守配额
def paragraph_9358 : Clause :=
  clause 9358 "9.3(1)" "37145df616a7f645" [
    express .user .duty .provider [.«合理用计算存储网络遵守配额»]] (sources := [9346])

-- 后台 · 技能后台运行时，用户应主动释放非必要资源
def paragraph_9399 : Clause :=
  clause 9399 "9.3(2)" "c4edc8b02c55597c" [
    express .user .duty .provider [.«主动释放非必要资源»] { required := [.«技能后台运行»] },
    express .user .ban .provider [.«常驻后台无理耗资源»]] (sources := [9346])

-- 上架 · 用户应经开发测试审核通过才发布
def paragraph_9454 : Clause :=
  clause 9454 "10.1" "6e186e1e47220d2f" [
    express .user .duty .provider [.«经开发测试审核通过才发布»],
    express .provider .power .user [.«据法规协议规则定审核标准»]]

-- 标准 · 以下为非穷尽审核条件
def paragraph_9554 : Clause :=
  clause 9554 "10.2" "79ff6e4ee6924435" [] (reason := "以下为非穷尽审核条件")

-- 内容 · 提交审核时，用户应不含违法违反公序良俗内容
def paragraph_9571 : Clause :=
  clause 9571 "10.2(1)" "7f412ea21dbaaf6b" [
    express .user .duty .provider [.«不含违法违反公序良俗内容»] { required := [.«提交审核»] }] (sources := [9554])

-- 安全 · 提交审核时，用户应无恶意漏洞安全隐患
def paragraph_9598 : Clause :=
  clause 9598 "10.2(2)" "296e419de1049ba2" [
    express .user .duty .provider [.«无恶意漏洞安全隐患»] { required := [.«提交审核»] }] (sources := [9554])

-- 隐私 · 提交审核时，用户应告知同意及政策完整合规
def paragraph_9635 : Clause :=
  clause 9635 "10.2(3)" "98124c51aa38d884" [
    express .user .duty .provider [.«告知同意及政策完整合规»] { required := [.«提交审核»] }] (sources := [9554])

-- 体验 · 提交审核时，用户应交互合理无严重体验缺陷
def paragraph_9670 : Clause :=
  clause 9670 "10.2(4)" "2049dc3d281c8df6" [
    express .user .duty .provider [.«交互合理无严重体验缺陷»] { required := [.«提交审核»] }] (sources := [9554])

-- 质量 · 提交审核时，用户应运行正常无严重错误崩溃
def paragraph_9701 : Clause :=
  clause 9701 "10.2(5)" "9aeef9e6538adcf8" [
    express .user .duty .provider [.«运行正常无严重错误崩溃»] { required := [.«提交审核»] }] (sources := [9554])

-- 依据 · 双方适用顺序为具体审核标准以上架规范为准
def paragraph_9729 : Clause :=
  clause 9729 "10.2(6)" "200f892f4786426e" [
    express .parties .priority .provider [.«具体审核标准以上架规范为准»]
      (takesPriority := ["应用开发与上架规范"])] (sources := [9554])
    (needs := ["应用开发与上架规范"])

-- 撤下 · 以下任一授权下架或暂停及酌情限权
def paragraph_9754 : Clause :=
  clause 9754 "10.3" "af58f19979be789c" [] (reason := "以下任一授权下架或暂停及酌情限权")

-- 违法 · 产品含违法内容行为时，平台有权下架或暂停并依情节限权
def paragraph_9809 : Clause :=
  clause 9809 "10.3(1)" "cb2df110a256b71c" [
    express .provider .power .user [.«下架或暂停并依情节限权»]
      { required := [.«产品含违法内容行为»] }] (sources := [9754])

-- 侵权 · 产品侵犯第三方权益时，平台有权下架或暂停并依情节限权
def paragraph_9833 : Clause :=
  clause 9833 "10.3(2)" "cc0f15717f54741d" [
    express .provider .power .user [.«下架或暂停并依情节限权»]
      { required := [.«产品侵犯第三方权益»] }] (sources := [9754])

-- 风险 · 产品安全风险可能危及设备或用户时，平台有权下架或暂停并依情节限权
def paragraph_9864 : Clause :=
  clause 9864 "10.3(3)" "4333327fecaa6644" [
    express .provider .power .user [.«下架或暂停并依情节限权»]
      { required := [.«产品安全风险可能危及设备或用户»] }] (sources := [9754])

-- 通知 · 有权机关通知要求下架时，平台有权下架或暂停并依情节限权
def paragraph_9894 : Clause :=
  clause 9894 "10.3(4)" "a05c336b2a08f0df" [
    express .provider .power .user [.«下架或暂停并依情节限权»]
      { required := [.«有权机关通知要求下架»] }] (sources := [9754])

-- 其他 · 其他违反协议或规则时，平台有权下架或暂停并依情节限权
def paragraph_9912 : Clause :=
  clause 9912 "10.3(5)" "93708b9a3ebf38aa" [
    express .provider .power .user [.«下架或暂停并依情节限权»]
      { required := [.«其他违反协议或规则»] }] (sources := [9754])

-- 申诉 · 拟下架或暂停产品，排除紧急情况时，平台应下架或暂停前站内信等通知开发者
def paragraph_9935 : Clause :=
  clause 9935 "10.4" "5982bb3a3716e557" [
    express .provider .duty .user [.«下架或暂停前站内信等通知开发者»]
      { required := [.«拟下架或暂停产品»],
        excluded := [.«紧急情况»] },
    express .user .permission .provider [.«申诉»] { required := [.«已收到下架或暂停通知»] }]

-- 赔偿 · 以下集团受益人含平台及关联公司、人员、代理、伙伴、分包商、许可方等
def paragraph_10008 : Clause :=
  clause 10008 "11.1" "1f313fddfbe461d9" [] (reason := "以下集团受益人含平台及关联公司、人员、代理、伙伴、分包商、许可方等")

-- 违约 · 适用法允许范围且索赔诉讼主张涉及违约时，用户应为平台关联主体辩护保护并赔偿
def paragraph_10134 : Clause :=
  clause 10134 "11.1(1)" "360e5db9320a756c" [
    express .user .duty .group [.«为平台关联主体辩护保护并赔偿»]
      { required := [.«适用法允许范围», .«索赔诉讼主张涉及违约»] }] (sources := [10008])

-- 保证 · 适用法允许范围且索赔诉讼主张涉及违反陈述保证承诺时，用户应为平台关联主体辩护保护并赔偿
def paragraph_10151 : Clause :=
  clause 10151 "11.1(2)" "100f363df8f7043f" [
    express .user .duty .group [.«为平台关联主体辩护保护并赔偿»]
      { required := [.«适用法允许范围», .«索赔诉讼主张涉及违反陈述保证承诺»] }] (sources := [10008])

-- 侵权 · 适用法允许范围且索赔诉讼主张涉及开发者或产品侵权时，用户应为平台关联主体辩护保护并赔偿
def paragraph_10172 : Clause :=
  clause 10172 "11.1(3)" "c7a0e9a291b43d4e" [
    express .user .duty .group [.«为平台关联主体辩护保护并赔偿»]
      { required := [.«适用法允许范围», .«索赔诉讼主张涉及开发者或产品侵权»] }] (sources := [10008])

-- 违法 · 适用法允许范围且索赔诉讼主张涉及开发者或产品违法时，用户应为平台关联主体辩护保护并赔偿
def paragraph_10210 : Clause :=
  clause 10210 "11.1(4)" "1b3b2d6ed75c188f" [
    express .user .duty .group [.«为平台关联主体辩护保护并赔偿»]
      { required := [.«适用法允许范围», .«索赔诉讼主张涉及开发者或产品违法»] }] (sources := [10008])

-- 争议 · 适用法允许范围且索赔诉讼主张涉及与终端用户争议时，用户应为平台关联主体辩护保护并赔偿
def paragraph_10233 : Clause :=
  clause 10233 "11.1(5)" "89753dcd293b17a9" [
    express .user .duty .group [.«为平台关联主体辩护保护并赔偿»]
      { required := [.«适用法允许范围», .«索赔诉讼主张涉及与终端用户争议»] }] (sources := [10008])

-- 辩护 · 适用前条赔偿时，用户承担的责任为责任处罚损害费用含诉讼费合理律师费
def paragraph_10251 : Clause :=
  clause 10251 "11.2" "db28bf6037d23aa9" [
    express .user .liability .group [.«责任处罚损害费用含诉讼费合理律师费»] { required := [.«适用前条赔偿»] },
    express .user .duty .group [.«立即全力协助配合辩护»] { required := [.«关联主体合理要求»] },
    express .provider .power .user [.«自费独立辩护全权处理»] { required := [.«本章事宜»] }]

-- 免责 · 适用法允许范围时，相关主体声明免于承担适销适用准确不侵权等明示默示保证
def paragraph_10404 : Clause :=
  clause 10404 "11.3" "98cc9697b4771fd2" [
    express .group .disclaimer .user [.«适销适用准确不侵权等明示默示保证»] { required := [.«适用法允许范围»] },
    express .provider .effect .user [.«按现状现有提供»]]

-- 中断 · 适用法允许范围时，平台声明免于承担不中断不错保证
def paragraph_10520 : Clause :=
  clause 10520 "①" "a4695a20e77772ee" [
    express .provider .disclaimer .user [.«不中断不错保证»]
      { required := [.«适用法允许范围»] }] (sources := [10404])

-- 输出 · 适用法允许范围时，平台声明免于承担开放能力输出准确完整可靠保证
def paragraph_10537 : Clause :=
  clause 10537 "②" "69cc39eff5645233" [
    express .provider .disclaimer .user [.«开放能力输出准确完整可靠保证»]
      { required := [.«适用法允许范围»] }] (sources := [10404])

-- 需求 · 适用法允许范围时，平台声明免于承担满足全部需求保证
def paragraph_10574 : Clause :=
  clause 10574 "③" "e66daf43714dd3cf" [
    express .provider .disclaimer .user [.«满足全部需求保证»] { required := [.«适用法允许范围»] },
    express .user .liability .provider [.«下载获得访问内容信息风险»]] (sources := [10404])

-- 第三方 · 签署第三方条款时，用户对应的效果为受与第三方所签许可使用条款约束
def paragraph_10629 : Clause :=
  clause 10629 "11.4" "ac2f3d73cc946f52" [
    express .user .effect .provider [.«受与第三方所签许可使用条款约束»] { required := [.«签署第三方条款»] },
    express .external .effect .user [.«独立提供软件产品»],
    express .provider .disclaimer .user [.«第三方选择质量使用责任»]] (needs := ["第三方许可使用条款"])

-- 上限 · 适用法允许范围时，用户承担的责任为访问使用风险
def paragraph_10748 : Clause :=
  clause 10748 "11.5" "d8a7ddf0d4bd4acf" [
    express .user .liability .provider [.«访问使用风险»] { required := [.«适用法允许范围»] },
    express .group .effect .user [.«仅以实际损失为基础且不超两者较高额»]
      { required := [.«适用法允许范围», .«使用或无法使用平台或第三方服务致损»] }]

-- 定额 · 平台对应的效果为固定比较项为四千元
def paragraph_10953 : Clause :=
  clause 10953 "①@10953" "8b0f3a3184fcffb7" [
    express .provider .effect .user [.«固定比较项为四千元»]] (sources := [10748])

-- 变额 · 平台对应的效果为另一比较项为事发前十二个月对应服务付费
def paragraph_10970 : Clause :=
  clause 10970 "②@10970" "f6c692a32e725041" [
    express .provider .effect .user [.«另一比较项为事发前十二个月对应服务付费»],
    express .provider .disclaimer .user [.«人身意外数据利润业务商誉中断及间接附带特殊衍生惩罚等损害»]
      { required := [.«适用法允许范围»] }] (sources := [10748])

-- 保留 · 双方不得限制排除依法不得排限责任
def paragraph_11114 : Clause :=
  clause 11114 "11.6" "1dfa36f281785da9" [
    express .parties .ban .provider [.«限制排除依法不得排限责任»]]

-- 纠纷 · 因平台服务与终端用户或第三方纠纷时，用户应自行解决
def paragraph_11157 : Clause :=
  clause 11157 "11.7" "d07737d557fc6dcf" [
    express .user .duty .provider [.«自行解决»] { required := [.«因平台服务与终端用户或第三方纠纷»] },
    express .provider .disclaimer .user [.«连带责任»] { required := [.«因平台服务与终端用户或第三方纠纷»] },
    express .provider .power .user [.«采取必要措施»] { alternatives := [.«法规要求», .«保护用户权益»] }]

-- 措施 · 开发者违约时，平台有权按程度选一或多项
def paragraph_11247 : Clause :=
  clause 11247 "12.1" "09fe153ce56473f0" [
    express .provider .power .user [.«按程度选一或多项»] { required := [.«开发者违约»] }]

-- 警告 · 开发者违约时，平台有权发警告通知
def paragraph_11291 : Clause :=
  clause 11291 "12.1(1)" "e33543668722cc92" [
    express .provider .power .user [.«发警告通知»] { required := [.«开发者违约»] }] (sources := [11247])

-- 限制 · 开发者违约时，平台有权限功能如暂停接口或新建
def paragraph_11302 : Clause :=
  clause 11302 "12.1(2)" "0989af86ba4c9845" [
    express .provider .power .user [.«限功能如暂停接口或新建»] { required := [.«开发者违约»] }] (sources := [11247])

-- 下架 · 开发者违约时，平台有权下架违规产品
def paragraph_11338 : Clause :=
  clause 11338 "12.1(3)" "eefe645ed45e3c09" [
    express .provider .power .user [.«下架违规产品»] { required := [.«开发者违约»] }] (sources := [11247])

-- 暂停 · 开发者违约时，平台有权暂停开发者账号
def paragraph_11352 : Clause :=
  clause 11352 "12.1(4)" "0c354c9c481478b9" [
    express .provider .power .user [.«暂停开发者账号»] { required := [.«开发者违约»] }] (sources := [11247])

-- 永封 · 开发者违约时，平台有权永久封禁开发者账号
def paragraph_11364 : Clause :=
  clause 11364 "12.1(5)" "795e962b2a11fa96" [
    express .provider .power .user [.«永久封禁开发者账号»] { required := [.«开发者违约»] }] (sources := [11247])

-- 分成 · 开发者违约时，平台有权扣减冻结或不付相关分成费用
def paragraph_11378 : Clause :=
  clause 11378 "12.1(6)" "f03ef99445ebfe3a" [
    express .provider .power .user [.«扣减冻结或不付相关分成费用»]
      { required := [.«开发者违约»] }] (sources := [11247])

-- 追究 · 开发者违约时，平台有权追究法律责任
def paragraph_11400 : Clause :=
  clause 11400 "12.1(7)" "eec0912d256849ff" [
    express .provider .power .user [.«追究法律责任»] { required := [.«开发者违约»] }] (sources := [11247])

-- 赔偿 · 违约致平台或第三方损失时，用户承担的责任为赔偿含直接损失诉讼及合理律师费
def paragraph_11411 : Clause :=
  clause 11411 "12.2" "46ae1fc7ce71a9b8" [
    express .user .liability .group [.«赔偿含直接损失诉讼及合理律师费»] { required := [.«违约致平台或第三方损失»] }]

-- 守约 · 下列均由守约方向违约方发书面通知后行使
def paragraph_11480 : Clause :=
  clause 11480 "13.1" "c17ccde2c169f76f" [] (reason := "下列均由守约方向违约方发书面通知后行使")

-- 补救 · 已发书面通知且重大违约，明确拒绝救济或收书面要求起不少于三十天规定期内无法救济时，双方有权守约方立即暂停全部服务或终止
def paragraph_11543 : Clause :=
  clause 11543 "13.1(1)" "c10dcbd5ac6bbb23" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知», .«重大违约»],
        alternatives := [.«明确拒绝救济», .«收书面要求起不少于三十天规定期内无法救济»] },
    express .parties .duty .provider [.«所定期限自收到救济书面通知起至少三十天»]
      { required := [.«规定救济期限»] }] (sources := [11480])

-- 停业 · 已发书面通知，停止业务运营或威胁停止业务运营时，双方有权守约方立即暂停全部服务或终止
def paragraph_11631 : Clause :=
  clause 11631 "13.1(2)" "b53603022cfab964" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知»],
        alternatives := [.«停止业务运营», .«威胁停止业务运营»] }] (sources := [11480])

-- 接管 · 已发书面通知且资产或业务被指定接管时，双方有权守约方立即暂停全部服务或终止
def paragraph_11647 : Clause :=
  clause 11647 "13.1(3)" "3b0b1aaa7fb308c0" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知», .«资产或业务被指定接管»] }] (sources := [11480])

-- 债权 · 已发书面通知且做出保护债权人安排时，双方有权守约方立即暂停全部服务或终止
def paragraph_11679 : Clause :=
  clause 11679 "13.1(4)" "ec5ac7d488f03026" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知», .«做出保护债权人安排»] }] (sources := [11480])

-- 清算 · 已发书面通知且进入清算，排除合并或重组目的时，双方有权守约方立即暂停全部服务或终止
def paragraph_11698 : Clause :=
  clause 11698 "13.1(5)" "c65bbd0079c5ec8b" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知», .«进入清算»],
        excluded := [.«合并或重组目的»] }] (sources := [11480])

-- 个人 · 已发书面通知且个人开发者宣告破产时，平台有权守约方立即暂停全部服务或终止
def paragraph_11723 : Clause :=
  clause 11723 "13.1(6)" "4688c811843d4e4d" [
    express .provider .power .user [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知», .«个人开发者宣告破产»] }] (sources := [11480])

-- 禁令 · 已发书面通知，业务被政府禁止或业务违法时，双方有权守约方立即暂停全部服务或终止
def paragraph_11739 : Clause :=
  clause 11739 "13.1(7)" "7e5aa7246049c2b6" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知»],
        alternatives := [.«业务被政府禁止», .«业务违法»] }] (sources := [11480])

-- 违法 · 已发书面通知，违法或导致守约方违法或导致守约方受罚制裁限制或担责时，双方有权守约方立即暂停全部服务或终止
def paragraph_11764 : Clause :=
  clause 11764 "13.1(8)" "415334b689e1683b" [
    express .parties .power .provider [.«守约方立即暂停全部服务或终止»]
      { required := [.«已发书面通知»],
        alternatives := [.«违法», .«导致守约方违法», .«导致守约方受罚制裁限制或担责»] }] (sources := [11480])

-- 无因 · 提前至少六十天通知时，双方有权无需说明原因单方终止
def paragraph_11824 : Clause :=
  clause 11824 "13.2" "f43046b7c79ec8f3" [
    express .parties .power .provider [.«无需说明原因单方终止»] { required := [.«提前至少六十天通知»] }]

-- 闲置 · 连续十二个月未使用平台时，平台有权单方终止协议
def paragraph_11874 : Clause :=
  clause 11874 "13.3" "a06e8a770c094c29" [
    express .provider .power .user [.«单方终止协议»] { required := [.«连续十二个月未使用平台»] }]

-- 主动 · 想终止协议时，用户应停止使用全部平台服务
def paragraph_11916 : Clause :=
  clause 11916 "13.4" "0591d0dd8a2e98cd" [
    express .user .duty .provider [.«停止使用全部平台服务»] { required := [.«想终止协议»] }]

-- 终止 · 下列为协议终止后的后果
def paragraph_11956 : Clause :=
  clause 11956 "13.5" "673f25fdf759025a" [] (reason := "下列为协议终止后的后果")

-- 停用 · 协议终止时，用户应立即停全部服务和开放能力
def paragraph_11968 : Clause :=
  clause 11968 "13.5(1)" "f7cde0f446c4aa7d" [
    express .user .duty .provider [.«立即停全部服务和开放能力»] { required := [.«协议终止»] }] (sources := [11956])

-- 下架 · 协议终止时，平台有权下架开发者全部产品
def paragraph_11996 : Clause :=
  clause 11996 "13.5(2)" "50e59f415f1c3284" [
    express .provider .power .user [.«下架开发者全部产品»] { required := [.«协议终止»] }] (sources := [11956])

-- 清理 · 协议终止，排除法规要求保留时，用户应三十日内删除或销毁取得的SDK文档和数据
def paragraph_12019 : Clause :=
  clause 12019 "13.5(3)" "8b835f3658188277" [
    express .user .duty .provider [.«三十日内删除或销毁取得的SDK文档和数据»]
      { required := [.«协议终止»],
        excluded := [.«法规要求保留»] }] (sources := [11956])

-- 存续 · 协议终止时，双方对应的效果为知产保密赔偿限责违约争议等明示或性质应存续条款持续有效
def paragraph_12074 : Clause :=
  clause 12074 "13.5(4)" "762b7c90d2ae71eb" [
    express .parties .effect .provider [.«知产保密赔偿限责违约争议等明示或性质应存续条款持续有效»]
      { required := [.«协议终止»] }] (sources := [11956])

-- 不可抗力 · 不可抗力影响履行时，双方对应的效果为不视为违约
def paragraph_12171 : Clause :=
  clause 12171 "1" "db7673e774c0f00b" [
    express .parties .effect .provider [.«不视为违约»] { required := [.«不可抗力影响履行»] },
    express .parties .duty .provider [.«受影响方及时通知»] { required := [.«不可抗力影响履行»] },
    express .parties .effort .provider [.«商业合理最大努力减轻补救影响»] { required := [.«不可抗力影响履行»] }]

-- 自然 · 所列自然灾害流行病等时，双方对应的效果为属不可抗力
def paragraph_12269 : Clause :=
  clause 12269 "1(1)" "03ecaa0aa6aafc13" [
    express .parties .effect .provider [.«属不可抗力»]
      { required := [.«所列自然灾害流行病等»] }] (sources := [12171])

-- 社会 · 政府战争公敌恐怖暴乱暴动或非劳资纠纷罢工时，双方对应的效果为属不可抗力
def paragraph_12330 : Clause :=
  clause 12330 "1(2)" "14b741ee526d9540" [
    express .parties .effect .provider [.«属不可抗力»]
      { alternatives := [.«政府战争公敌恐怖暴乱暴动», .«非劳资纠纷罢工»] }] (sources := [12171])

-- 基础 · 大规模网络攻击或基础设施中断时，双方对应的效果为属不可抗力
def paragraph_12372 : Clause :=
  clause 12372 "1(3)" "4b70ce2fe19c7b43" [
    express .parties .effect .provider [.«属不可抗力»]
      { alternatives := [.«大规模网络攻击», .«基础设施中断»] }] (sources := [12171])

-- 法规 · 法规重大变化致无法续供时，双方对应的效果为属不可抗力
def paragraph_12391 : Clause :=
  clause 12391 "1(4)" "832a8841c36d70fa" [
    express .parties .effect .provider [.«属不可抗力»]
      { required := [.«法规重大变化致无法续供»] }] (sources := [12171])

-- 出口 · 用户应自费获法定必要授权许可
def paragraph_12422 : Clause :=
  clause 12422 "@12422" "a7efc780c4e93015" [
    express .user .duty .provider [.«自费获法定必要授权许可»],
    express .user .ban .provider [.«用于出口管制禁止用途», .«上传同步传输受出口管制软件技术资料»],
    express .provider .ban .user [.«接受受控资料»],
    express .user .possibility .provider [.«违法受罚»] { required := [.«违反出口承诺»] },
    express .provider .disclaimer .user [.«违反出口承诺责任»] { required := [.«违反出口承诺», .«适用法允许范围»] }]

-- 通知 · 平台可公告站内信注册邮箱短信等通知
def paragraph_12622 : Clause :=
  clause 12622 "16.1" "1d0994c9282687fc" [
    express .provider .permission .user [.«公告站内信注册邮箱短信等通知»],
    express .provider .effect .user [.«发送即视为送达»] { required := [.«已发协议相关通知»] }]

-- 退订 · 用户对应的效果为同意收平台及关联方邮件消息
def paragraph_12703 : Clause :=
  clause 12703 "16.2" "33ac3664f40d5c73" [
    express .user .effect .provider [.«同意收平台及关联方邮件消息»],
    express .user .permission .provider [.«控制台退订营销促销邮件»],
    express .user .effect .provider [.«无法退订或拒收协议相关通知»]]

-- 文书 · 相关纠纷时，平台可各司法阶段电子或邮寄文书
def paragraph_12809 : Clause :=
  clause 12809 "16.3" "f4b9d2393eb965d5" [
    express .provider .permission .user [.«各司法阶段电子或邮寄文书»] { required := [.«相关纠纷»] },
    express .authority .permission .user [.«各司法阶段电子或邮寄文书»] { required := [.«相关纠纷»] },
    express .provider .effect .user [.«发送视为送达»] { required := [.«平台或机关向最新账号邮箱法定或最新有效地址发文书»] }]

-- 联系 · 用户应保证联系方式准确有效实时更新
def paragraph_13016 : Clause :=
  clause 13016 "16.4" "b074c3fd82dede0f" [
    express .user .duty .provider [.«保证联系方式准确有效实时更新»],
    express .user .liability .provider [.«未达或迟达法律后果»] { required := [.«联系不准或迟更所致»] }]

-- 修改 · 平台有权酌情变更选择方式
def paragraph_13119 : Clause :=
  clause 13119 "16.5" "8f8ab7d511753d58" [
    express .provider .power .user [.«酌情变更选择方式»],
    express .provider .duty .user [.«通知并提供拒绝续用机会»] { required := [.«修改协议»] },
    express .user .advice .provider [.«定期查阅»],
    express .user .effect .provider [.«认可下列两方式获取同意»]]

-- 公示 · 注意原文在生效前三十天内，未承诺足额三十天提前量
def paragraph_13216 : Clause :=
  clause 13216 "16.5(1)" "80e0ae92a0565958" [
    express .provider .permission .user [.«生效前三十天内发布»] { required := [.«公示变更方式»] },
    express .user .duty .provider [.«在该三十天内停用»] { required := [.«公示变更方式», .«拒绝变更»] },
    express .user .effect .provider [.«视作知悉同意并遵守»]
      { required := [.«公示变更方式», .«三十天期满后续用»] }] (sources := [13119])

-- 登录 · 平台可登录时取同意
def paragraph_13328 : Clause :=
  clause 13328 "16.5(2)" "e3bab189c222eea2" [
    express .provider .permission .user [.«登录时取同意»],
    express .parties .effect .provider [.«即时生效»]
      { required := [.«登录时取得变更同意»] }] (sources := [13119])

-- 境内 · 签约上海智信普惠时，双方对应的效果为中国法及杭州签约
def paragraph_13378 : Clause :=
  clause 13378 "17.1" "fb937fa8d6eb7c0d" [
    express .parties .effect .provider [.«中国法及杭州签约»] { required := [.«签约上海智信普惠»] },
    express .parties .duty .provider [.«杭州有管辖权法院诉讼»]
      { required := [.«签约上海智信普惠», .«履行或接受服务争议», .«协商不成»] }]

-- 境外 · 境外签约主体时，双方对应的效果为依所在地法律及指定法院或仲裁机构
def paragraph_13509 : Clause :=
  clause 13509 "17.2" "5639b37f7eaf4955" [
    express .parties .effect .provider [.«依所在地法律及指定法院或仲裁机构»]
      { required := [.«境外签约主体»] }]
    (needs := ["当地版本"])

-- 协商 · 协议争议时，双方应先友好协商
def paragraph_13606 : Clause :=
  clause 13606 "17.3" "328a7ae384aa32c6" [
    express .parties .duty .provider [.«先友好协商»] { required := [.«协议争议»] },
    express .parties .duty .provider [.«依前述诉讼或仲裁»] { required := [.«协议争议», .«协商不成»] }]

-- 附件 · 用户应遵守廉洁附则
def paragraph_13667 : Clause :=
  clause 13667 "@13667" "80c17889e9ebb3e0" [
    express .user .duty .provider [.«遵守廉洁附则»]] (needs := ["附件A"])

-- 附件 · 用户应遵守品牌附则
def paragraph_13705 : Clause :=
  clause 13705 "@13705" "46dcfe421f6c7ca0" [
    express .user .duty .provider [.«遵守品牌附则»]] (needs := ["附件B"])

-- 完整 · 双方对应的效果为完全替代既有平台服务协议
def paragraph_13738 : Clause :=
  clause 13738 "20.1" "dc7b58af93000070" [
    express .parties .effect .provider [.«完全替代既有平台服务协议»]]

-- 分离 · 有权法院判一项无效时，双方对应的效果为其余不受影响且依法继续约束可执行
def paragraph_13808 : Clause :=
  clause 13808 "20.2" "ab05dba8ce02a39d" [
    express .parties .effect .provider [.«其余不受影响且依法继续约束可执行»] { required := [.«有权法院判一项无效»] }]

-- 弃权 · 未行权或迟延，排除协议另定时，双方对应的效果为不解释为弃权
def paragraph_13876 : Clause :=
  clause 13876 "20.3" "9f9b1fedc93ba563" [
    express .parties .effect .provider [.«不解释为弃权»]
      { required := [.«未行权或迟延»],
        excluded := [.«协议另定»] }]

-- 标题 · 双方对应的效果为标题无独立法律或协议效力
def paragraph_13927 : Clause :=
  clause 13927 "20.4" "5ad9acd5de8e2a34" [
    express .parties .effect .provider [.«标题无独立法律或协议效力»]]

-- 开发者 · 用户不得分包义务、分包转让转授权权利
def paragraph_13960 : Clause :=
  clause 13960 "20.5" "a5a1d0923dc041d7" [
    express .user .ban .provider [.«分包义务», .«分包转让转授权权利»]]

-- 平台 · 已书面通知时，平台有权转权义予关联公司或业务承继方
def paragraph_13998 : Clause :=
  clause 13998 "20.6" "9edf72c82a15bd4e" [
    express .provider .power .user [.«转权义予关联公司或业务承继方»] { required := [.«已书面通知»] }]

-- 语言 · 上海智信普惠签约且译本冲突时，双方适用顺序为中文优先
def paragraph_14054 : Clause :=
  clause 14054 "20.7" "421150f45460ce18" [
    express .parties .priority .provider [.«中文优先»]
      { required := [.«上海智信普惠签约», .«译本冲突»] }
      (takesPriority := ["标准中文本"])]
    (needs := ["标准中文本"])

-- 签名 · 双方可电子媒介签约
def paragraph_14139 : Clause :=
  clause 14139 "20.8" "fa308c6db13fe749" [
    express .parties .permission .provider [.«电子媒介签约»],
    express .parties .effect .provider [.«电子接受与手写同效»],
    express .user .permission .provider [.«打印另存»]] (needs := ["电子签名法", "电子商务法"])

-- 附则 · 双方对应的效果为附件附则为协议组成部分且同效
def paragraph_14260 : Clause :=
  clause 14260 "20.9" "20f8a11cda60ee25" [
    express .parties .effect .provider [.«附件附则为协议组成部分且同效»]]
    (needs := ["开放平台隐私政策", "专业版SDK隐私声明", "专业版SDK合规使用指南", "应用开发与上架规范"])

-- 伙伴 · 含使用者个人法人等，未另定沿正文定义
def paragraph_14402 : Clause :=
  clause 14402 "附录1.1" "918437dc4dcb5696" [] (reason := "含使用者个人法人等，未另定沿正文定义")

-- 原则 · 倡公平公开正直透明反商业失德
def paragraph_14471 : Clause :=
  clause 14471 "附录2.1" "e6d59cbece018aa1" [] (reason := "倡公平公开正直透明反商业失德")

-- 廉洁 · 双方应遵守公平交易廉洁反腐规定
def paragraph_14610 : Clause :=
  clause 14610 "附录3.1" "7942154fe6a71d7f" [
    express .parties .duty .provider [.«遵守公平交易廉洁反腐规定»]]

-- 贿赂 · 用户不得伙伴或其人员以任何方式贿赂员工
def paragraph_14656 : Clause :=
  clause 14656 "附录3.2" "828ea058d16744d9" [
    express .user .ban .provider [.«伙伴或其人员以任何方式贿赂员工»]]

-- 馈赠 · 用户不得向员工或直系亲属送现金证券贵重物品等或供回扣岗位旅游宴请等利益
def paragraph_14691 : Clause :=
  clause 14691 "附录3.2(1)" "c058df6700b91166" [
    express .user .ban .provider [.«向员工或直系亲属送现金证券贵重物品等或供回扣岗位旅游宴请等利益»]] (sources := [14656])

-- 活动 · 排除平台事先书面同意或费用由平台承担时，用户不得组织员工旅游高消费娱乐旅游会议
def paragraph_14834 : Clause :=
  clause 14834 "附录3.2(2)" "a95073c24d53d661" [
    express .user .ban .provider [.«组织员工旅游高消费娱乐旅游会议»]
      { excluded := [.«平台事先书面同意», .«费用由平台承担»] }] (sources := [14656])

-- 中介 · 用户不得经代理商等变相贿赂
def paragraph_14902 : Clause :=
  clause 14902 "附录3.2(3)" "653634d348e4e52d" [
    express .user .ban .provider [.«经代理商等变相贿赂»]] (sources := [14656])

-- 岗位 · 用户不得直接间接给员工提供全职兼职含顾问董事股东
def paragraph_14962 : Clause :=
  clause 14962 "附录3.2(4)" "826035e4c14d326b" [
    express .user .ban .provider [.«直接间接给员工提供全职兼职含顾问董事股东»]] (sources := [14656])

-- 利益 · 用户不得经员工输送不当利益、拉拢员工参与利益分配
def paragraph_14999 : Clause :=
  clause 14999 "附录3.2(5)" "e269d337a38d5744" [
    express .user .ban .provider [.«经员工输送不当利益», .«拉拢员工参与利益分配»],
    express .user .duty .provider [.«拒绝并实名投诉»]
      { required := [.«员工或亲属主动要求参与利益输送分配»] }] (sources := [14656])

-- 索贿 · 邮箱字段为待提供，未推出可用地址
def paragraph_15102 : Clause :=
  clause 15102 "附录3.3" "5ff7e47e29a19331" [
    express .user .duty .provider [.«拒绝并立即向内部主管部门投诉»] { required := [.«遇员工索贿»] },
    express .user .liability .provider [.«视作贿赂并担责»]
      { required := [.«遇员工索贿», .«未拒绝», .«未申报», .«满足要求»] }]

-- 关联 · 用户应按要求主动申报与员工关联并及时有效清理
def paragraph_15252 : Clause :=
  clause 15252 "附录3.4" "7f9c7f55437364d0" [
    express .user .duty .provider [.«按要求主动申报与员工关联并及时有效清理»]]

-- 廉洁 · 用户应商业活动禁贿赂腐败敲诈挪用公款、交易透明账目准确
def paragraph_15317 : Clause :=
  clause 15317 "附录3.5" "a18806c54d37ed16" [
    express .user .duty .provider [.«商业活动禁贿赂腐败敲诈挪用公款», .«交易透明账目准确»]]

-- 违规 · 以下为伙伴或人员违规时的措施
def paragraph_15398 : Clause :=
  clause 15398 "@15398" "73b77ec3ed112c41" [] (reason := "以下为伙伴或人员违规时的措施")

-- 解约 · 伙伴或人员违反廉洁附则时，平台有权单方终止相关合同不担违约、列不良记录、依法追责
def paragraph_15424 : Clause :=
  clause 15424 "附录4(1)" "ca709fdf405788d9" [
    express .provider .power .user [.«单方终止相关合同不担违约», .«列不良记录», .«依法追责»]
      { required := [.«伙伴或人员违反廉洁附则»] }] (sources := [15398])

-- 取消 · 伙伴或人员违反廉洁附则时，平台有权取消认证和各项授权
def paragraph_15486 : Clause :=
  clause 15486 "附录4(2)" "d4d4e49cde9ec714" [
    express .provider .power .user [.«取消认证和各项授权»]
      { required := [.«伙伴或人员违反廉洁附则»] }] (sources := [15398])

-- 限制 · 伙伴或人员违反廉洁附则时，平台有权限制或终止合作
def paragraph_15511 : Clause :=
  clause 15511 "附录4(3)" "ee3a84e984a3ee15" [
    express .provider .power .user [.«限制或终止合作»] { required := [.«伙伴或人员违反廉洁附则»] },
    express .provider .effect .user [.«管控新业务份额等级推广»]
      { required := [.«合作限制终止期间»] }] (sources := [15398])

-- 评级 · 以金额划四档，端点按两闭或归上档或归下档三种测试口径
def paragraph_15559 : Clause :=
  clause 15559 "附录4.2" "4da100b1cb215237" [] (reason := "以金额划四档，端点按两闭或归上档或归下档三种测试口径")

-- 表头 · 金额列
def paragraph_15577 : Clause :=
  clause 15577 "附录4.2@15577" "e83ee4eafa6e417f" [] (sources := [15559]) (reason := "金额列")

-- 表头 · 分级列
def paragraph_15582 : Clause :=
  clause 15582 "附录4.2@15582" "fe7b532c1abc29ee" [] (sources := [15559]) (reason := "分级列")

-- 金额 · 三万元以下的等号按口径
def paragraph_15585 : Clause :=
  clause 15585 "附录4.2@15585" "b3042d1d6dfac36c" [] (sources := [15577]) (reason := "三万元以下的等号按口径")

-- 一级 · 不足三万元或等于三万元时，平台对应的效果为低档
def paragraph_15591 : Clause :=
  clause 15591 "附录4.2@15591" "0536efe60b45240d" [
    express .provider .effect .user [.«低档»]
      { alternatives := [.«不足三万元», .«等于三万元»] } (reading := .closedBands),
    express .provider .effect .user [.«低档»] { required := [.«不足三万元»] } (reading := .upperBand),
    express .provider .effect .user [.«低档»]
      { alternatives := [.«不足三万元», .«等于三万元»] } (reading := .lowerBand)] (sources := [15585])

-- 金额 · 三万元到二十万元
def paragraph_15596 : Clause :=
  clause 15596 "附录4.2@15596" "53c2c76a00236ee4" [] (sources := [15577]) (reason := "三万元到二十万元")

-- 二级 · 等于三万元或三万与二十万之间或等于二十万元时，平台对应的效果为较大档
def paragraph_15605 : Clause :=
  clause 15605 "附录4.2@15605" "7a5aa4c6f5bc0a6f" [
    express .provider .effect .user [.«较大档»]
      { alternatives := [.«等于三万元», .«三万与二十万之间», .«等于二十万元»] } (reading := .closedBands),
    express .provider .effect .user [.«较大档»]
      { alternatives := [.«等于三万元», .«三万与二十万之间»] } (reading := .upperBand),
    express .provider .effect .user [.«较大档»]
      { alternatives := [.«三万与二十万之间», .«等于二十万元»] } (reading := .lowerBand)] (sources := [15596])

-- 金额 · 二十万元到一百万元
def paragraph_15612 : Clause :=
  clause 15612 "附录4.2@15612" "2ed098d97c3cfbfa" [] (sources := [15577]) (reason := "二十万元到一百万元")

-- 三级 · 等于二十万元或二十万与百万之间或等于一百万元时，平台对应的效果为巨大档
def paragraph_15623 : Clause :=
  clause 15623 "附录4.2@15623" "311b63be68918c24" [
    express .provider .effect .user [.«巨大档»]
      { alternatives := [.«等于二十万元», .«二十万与百万之间», .«等于一百万元»] } (reading := .closedBands),
    express .provider .effect .user [.«巨大档»]
      { alternatives := [.«等于二十万元», .«二十万与百万之间»] } (reading := .upperBand),
    express .provider .effect .user [.«巨大档»]
      { alternatives := [.«二十万与百万之间», .«等于一百万元»] } (reading := .lowerBand)] (sources := [15612])

-- 金额 · 百万元以上的等号按口径
def paragraph_15631 : Clause :=
  clause 15631 "附录4.2@15631" "c8a83254978d3d04" [] (sources := [15577]) (reason := "百万元以上的等号按口径")

-- 四级 · 等于一百万元或超过一百万元时，平台对应的效果为特别巨大档
def paragraph_15639 : Clause :=
  clause 15639 "附录4.2@15639" "8105be122faaff80" [
    express .provider .effect .user [.«特别巨大档»]
      { alternatives := [.«等于一百万元», .«超过一百万元»] } (reading := .closedBands),
    express .provider .effect .user [.«特别巨大档»]
      { alternatives := [.«等于一百万元», .«超过一百万元»] } (reading := .upperBand),
    express .provider .effect .user [.«特别巨大档»]
      { required := [.«超过一百万元»] } (reading := .lowerBand)] (sources := [15631])

-- 赔偿 · 原文最高不低于三万元或相应倍数，倍数和确定公式未知
def paragraph_15648 : Clause :=
  clause 15648 "附录4.2@15648" "f1f4616dcb8c12b1" [
    express .provider .power .user [.«结合严重程度配合态度按级处置并主张赔偿»]
      { required := [.«伙伴或人员违反廉洁附则»] }] (sources := [15559])

-- 扣款 · 有附则赔偿且有尚未支付款时，平台有权从未付费用分成代收等优先直扣赔偿
def paragraph_15729 : Clause :=
  clause 15729 "附录4.3" "eee845e9df63e514" [
    express .provider .power .user [.«从未付费用分成代收等优先直扣赔偿»]
      { required := [.«有附则赔偿», .«有尚未支付款»] }] (sources := [15648])

-- 保留 · 合作变更或解除时，平台对应的效果为追责索赔权不受影响
def paragraph_15773 : Clause :=
  clause 15773 "附录4.4" "c1cfb38cb2c01a1c" [
    express .provider .effect .user [.«追责索赔权不受影响»] { required := [.«合作变更或解除»] }]

-- 期间 · 双方对应的效果为主协议生效起长期有效、约束签后行为及签前未主动披露贿赂、对继承方持续有效
def paragraph_15828 : Clause :=
  clause 15828 "附录5.1" "e1239d8654a0f432" [
    express .parties .effect .provider [.«主协议生效起长期有效», .«约束签后行为及签前未主动披露贿赂», .«对继承方持续有效»]]

-- 品牌 · 含全球注册与未注册各类商业识别符号，列千问及穿戴和眼镜名称标识
def paragraph_15919 : Clause :=
  clause 15919 "附录1.1@15919" "ae66ae1a85dbc4e4" [] (reason := "含全球注册与未注册各类商业识别符号，列千问及穿戴和眼镜名称标识")

-- 人格 · 使用品牌时，用户不得侵犯或试图侵犯员工及相关人员人格权
def paragraph_16065 : Clause :=
  clause 16065 "附录1.2" "77e0f5c311e9ae4b" [
    express .user .ban .provider [.«侵犯或试图侵犯员工及相关人员人格权»] { required := [.«使用品牌»] },
    express .user .ban .provider [.«外部商业擅用员工代言人及相关人员形象姓名»] { excluded := [.«平台事先书面同意»] }]

-- 保护 · 用户应确保发布真实合法有权遵品牌指南
def paragraph_16203 : Clause :=
  clause 16203 "附录1.3" "81c9ed42cb60878e" [
    express .user .duty .provider [.«确保发布真实合法有权遵品牌指南»],
    express .user .ban .provider [.«发布虚假误导», .«移遮改设备标识编号声明标签», .«在平台商品加第三方标记», .«变更带品牌包装产品»],
    express .user .ban .provider [.«使用推广关键词»] { excluded := [.«平台事先书面同意»] },
    express .user .ban .provider [.«侵害第三方权利»] { required := [.«使用推广关键词»] }]

-- 范围 · 用户不得非法非约定或越权使用品牌
def paragraph_16430 : Clause :=
  clause 16430 "附录1.4" "24fd3afcffb76ca3" [
    express .user .ban .provider [.«非法非约定或越权使用品牌»]]

-- 无关 · 用户不得用于无关产品服务
def paragraph_16492 : Clause :=
  clause 16492 "附录1.4(1)" "16280f2b5b38f50b" [
    express .user .ban .provider [.«用于无关产品服务»]] (sources := [16430])

-- 场景 · 原文列办公室招牌等后接未授权场景之外，保留用词疑点
def paragraph_16517 : Clause :=
  clause 16517 "附录1.4(2)" "05f1b44c3ed840c2" [
    express .user .ban .provider [.«超授权场景使用品牌»]] (sources := [16430])

-- 同意 · 下列须获平台同意
def paragraph_16566 : Clause :=
  clause 16566 "附录1.4(3)" "60163dcd3f66132e" [] (sources := [16430]) (reason := "下列须获平台同意")

-- 关键词 · 排除平台同意时，用户不得品牌作搜索关键词
def paragraph_16582 : Clause :=
  clause 16582 "附录①" "9dbf814a8b013a59" [
    express .user .ban .provider [.«品牌作搜索关键词»] { excluded := [.«平台同意»] }] (sources := [16566])

-- 竞排 · 排除平台同意时，用户不得品牌设置竞争排名
def paragraph_16591 : Clause :=
  clause 16591 "附录②" "2101ad3b4d328214" [
    express .user .ban .provider [.«品牌设置竞争排名»] { excluded := [.«平台同意»] }] (sources := [16566])

-- 域名 · 排除平台同意时，用户不得品牌作域名或网址一部分
def paragraph_16599 : Clause :=
  clause 16599 "附录③" "8fa17f53ac631f32" [
    express .user .ban .provider [.«品牌作域名或网址一部分»] { excluded := [.«平台同意»] }] (sources := [16566])

-- 申请 · 用户应书面申请并获明确批准后才用品牌
def paragraph_16616 : Clause :=
  clause 16616 "附录③@16616" "60184968f6d801b5" [
    express .user .duty .provider [.«书面申请并获明确批准后才用品牌»]]

-- 联合 · 获授权联名营销时，用户应依类型规范使用并准确标关系
def paragraph_16649 : Clause :=
  clause 16649 "附录1.5" "48d9666b8e7ca666" [
    express .user .duty .provider [.«依类型规范使用并准确标关系»] { required := [.«获授权联名营销»] },
    express .user .duty .provider [.«先获平台书面授权»] { required := [.«联合用商标»] },
    express .user .effort .provider [.«适当呈现避免误认»] { required := [.«联合用商标»] }]

-- 注册 · 下列覆盖全球申请
def paragraph_16797 : Clause :=
  clause 16797 "附录1.6" "8eb016d0d6bbcc1c" [] (reason := "下列覆盖全球申请")

-- 品牌 · 排除平台事先书面同意时，用户不得申请注册平台品牌
def paragraph_16837 : Clause :=
  clause 16837 "附录1.6(1)" "6f572b8fcca975de" [
    express .user .ban .provider [.«申请注册平台品牌»] { excluded := [.«平台事先书面同意»] }] (sources := [16797])

-- 包含 · 排除平台事先书面同意时，用户不得注册含全部或部分品牌的商标商号名称账号域名图形设计符号词序或作品
def paragraph_16846 : Clause :=
  clause 16846 "附录1.6(2)" "ee790efbbedd9077" [
    express .user .ban .provider [.«注册含全部或部分品牌的商标商号名称账号域名图形设计符号词序或作品»]
      { excluded := [.«平台事先书面同意»] }] (sources := [16797])

-- 相似 · 排除平台事先书面同意时，用户不得申请注册相似或易混淆标记
def paragraph_16907 : Clause :=
  clause 16907 "附录1.6(3)" "4c4acd0cb7f4338d" [
    express .user .ban .provider [.«申请注册相似或易混淆标记»]
      { excluded := [.«平台事先书面同意»] }] (sources := [16797])

-- 判断 · 平台有权自定商标申请是否近似要求立即自费做部分或全部行动
def paragraph_16931 : Clause :=
  clause 16931 "附录1.6@16931" "acefc71d38f792d0" [
    express .provider .power .user [.«自定商标申请是否近似要求立即自费做部分或全部行动»]]

-- 转让 · 平台认定近似时，平台可请求立即自费转让注册商标给平台
def paragraph_16979 : Clause :=
  clause 16979 "附录1.6(1)@16979" "097798f6e8cb6687" [
    express .provider .claim .user [.«立即自费转让注册商标给平台»]
      { required := [.«平台认定近似»] }] (sources := [16931])

-- 撤回 · 平台认定近似时，平台可请求立即自费撤回或取消申请
def paragraph_16995 : Clause :=
  clause 16995 "附录1.6(2)@16995" "dfc17700cf9b155a" [
    express .provider .claim .user [.«立即自费撤回或取消申请»]
      { required := [.«平台认定近似»] }] (sources := [16931])

-- 程序 · 平台认定近似时，平台可请求立即自费发起转让注销商标权或保护品牌程序
def paragraph_17012 : Clause :=
  clause 17012 "附录1.6(3)@17012" "bfca53b6f9d173a2" [
    express .provider .claim .user [.«立即自费发起转让注销商标权或保护品牌程序»]
      { required := [.«平台认定近似»] }] (sources := [16931])

-- 通知 · 发现第三方涉嫌侵害或不当用品牌时，用户应立即通知并书面详述
def paragraph_17041 : Clause :=
  clause 17041 "附录1.7" "e15753646e5d6b49" [
    express .user .duty .provider [.«立即通知并书面详述»] { required := [.«发现第三方涉嫌侵害或不当用品牌»] },
    express .user .ban .provider [.«自行进一步行动»]
      { required := [.«发现第三方涉嫌侵害或不当用品牌»],
        excluded := [.«平台书面同意»] }]

-- 救济 · 确保品牌附则遵守执行时，平台可援引适用法本协议及开发者其他签约协议一切权利救济
def paragraph_17119 : Clause :=
  clause 17119 "附录1.8" "586c9006d612a30c" [
    express .provider .permission .user [.«援引适用法本协议及开发者其他签约协议一切权利救济»]
      { required := [.«确保品牌附则遵守执行»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-developer-cn-4a6592ea76290f43"
  operator := "上海智信普惠科技有限公司"
  clauses := [
    paragraph_86, paragraph_187, paragraph_262, paragraph_509,
    paragraph_574, paragraph_601, paragraph_641, paragraph_757,
    paragraph_801, paragraph_926, paragraph_982, paragraph_1038,
    paragraph_1117, paragraph_1166, paragraph_1198, paragraph_1227,
    paragraph_1346, paragraph_1389, paragraph_1431, paragraph_1549,
    paragraph_1578, paragraph_1638, paragraph_1730, paragraph_1814,
    paragraph_1856, paragraph_1908, paragraph_1968, paragraph_2087,
    paragraph_2159, paragraph_2218, paragraph_2273, paragraph_2316,
    paragraph_2338, paragraph_2369, paragraph_2371, paragraph_2391,
    paragraph_2416, paragraph_2462, paragraph_2516, paragraph_2686,
    paragraph_2760, paragraph_2906, paragraph_2985, paragraph_3076,
    paragraph_3095, paragraph_3168, paragraph_3312, paragraph_3392,
    paragraph_3413, paragraph_3480, paragraph_3530, paragraph_3631,
    paragraph_3864, paragraph_4112, paragraph_4244, paragraph_4414,
    paragraph_4451, paragraph_4588, paragraph_4682, paragraph_4701,
    paragraph_4743, paragraph_4824, paragraph_4906, paragraph_4982,
    paragraph_5052, paragraph_5082, paragraph_5140, paragraph_5160,
    paragraph_5243, paragraph_5314, paragraph_5352, paragraph_5414,
    paragraph_5519, paragraph_5584, paragraph_5660, paragraph_5866,
    paragraph_5910, paragraph_5964, paragraph_6068, paragraph_6146,
    paragraph_6243, paragraph_6302, paragraph_6350, paragraph_6594,
    paragraph_6758, paragraph_6814, paragraph_6878, paragraph_7004,
    paragraph_7082, paragraph_7151, paragraph_7232, paragraph_7281,
    paragraph_7327, paragraph_7340, paragraph_7466, paragraph_7530,
    paragraph_7574, paragraph_7651, paragraph_7663, paragraph_7757,
    paragraph_7819, paragraph_7866, paragraph_7878, paragraph_7921,
    paragraph_7956, paragraph_8013, paragraph_8130, paragraph_8283,
    paragraph_8350, paragraph_8364, paragraph_8407, paragraph_8489,
    paragraph_8595, paragraph_8609, paragraph_8664, paragraph_8705,
    paragraph_8755, paragraph_8808, paragraph_8818, paragraph_8912,
    paragraph_8961, paragraph_8973, paragraph_9033, paragraph_9085,
    paragraph_9126, paragraph_9138, paragraph_9185, paragraph_9236,
    paragraph_9300, paragraph_9346, paragraph_9358, paragraph_9399,
    paragraph_9454, paragraph_9554, paragraph_9571, paragraph_9598,
    paragraph_9635, paragraph_9670, paragraph_9701, paragraph_9729,
    paragraph_9754, paragraph_9809, paragraph_9833, paragraph_9864,
    paragraph_9894, paragraph_9912, paragraph_9935, paragraph_10008,
    paragraph_10134, paragraph_10151, paragraph_10172, paragraph_10210,
    paragraph_10233, paragraph_10251, paragraph_10404, paragraph_10520,
    paragraph_10537, paragraph_10574, paragraph_10629, paragraph_10748,
    paragraph_10953, paragraph_10970, paragraph_11114, paragraph_11157,
    paragraph_11247, paragraph_11291, paragraph_11302, paragraph_11338,
    paragraph_11352, paragraph_11364, paragraph_11378, paragraph_11400,
    paragraph_11411, paragraph_11480, paragraph_11543, paragraph_11631,
    paragraph_11647, paragraph_11679, paragraph_11698, paragraph_11723,
    paragraph_11739, paragraph_11764, paragraph_11824, paragraph_11874,
    paragraph_11916, paragraph_11956, paragraph_11968, paragraph_11996,
    paragraph_12019, paragraph_12074, paragraph_12171, paragraph_12269,
    paragraph_12330, paragraph_12372, paragraph_12391, paragraph_12422,
    paragraph_12622, paragraph_12703, paragraph_12809, paragraph_13016,
    paragraph_13119, paragraph_13216, paragraph_13328, paragraph_13378,
    paragraph_13509, paragraph_13606, paragraph_13667, paragraph_13705,
    paragraph_13738, paragraph_13808, paragraph_13876, paragraph_13927,
    paragraph_13960, paragraph_13998, paragraph_14054, paragraph_14139,
    paragraph_14260, paragraph_14402, paragraph_14471, paragraph_14610,
    paragraph_14656, paragraph_14691, paragraph_14834, paragraph_14902,
    paragraph_14962, paragraph_14999, paragraph_15102, paragraph_15252,
    paragraph_15317, paragraph_15398, paragraph_15424, paragraph_15486,
    paragraph_15511, paragraph_15559, paragraph_15577, paragraph_15582,
    paragraph_15585, paragraph_15591, paragraph_15596, paragraph_15605,
    paragraph_15612, paragraph_15623, paragraph_15631, paragraph_15639,
    paragraph_15648, paragraph_15729, paragraph_15773, paragraph_15828,
    paragraph_15919, paragraph_16065, paragraph_16203, paragraph_16430,
    paragraph_16492, paragraph_16517, paragraph_16566, paragraph_16582,
    paragraph_16591, paragraph_16599, paragraph_16616, paragraph_16649,
    paragraph_16797, paragraph_16837, paragraph_16846, paragraph_16907,
    paragraph_16931, paragraph_16979, paragraph_16995, paragraph_17012,
    paragraph_17041, paragraph_17119]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea
