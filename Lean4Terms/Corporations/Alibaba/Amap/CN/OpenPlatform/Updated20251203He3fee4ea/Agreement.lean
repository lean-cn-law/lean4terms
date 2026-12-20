import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.OpenPlatform.Updated20251203He3fee4ea

open Lean4Terms.Agreements

-- 条款 · 用户应细读理解遵守平台协议主条款隐私政策单独协议业务规则及适用服务等级协议
def paragraph_2200 : Clause :=
  clause 2200 "1.1" "993ecfdf1ad15dcc" [
    express .user .duty .provider [.«细读理解遵守平台协议主条款隐私政策单独协议业务规则及适用服务等级协议»],
    express .parties .effect .provider [.«所列文件和将来业务规则均并入同效»]]
    (needs := ["高德服务条款@AGD", "高德地图基本功能隐私政策@AGP", "高德地图开放平台隐私权政策", "单独协议业务规则", "服务等级协议"])

-- 处理 · 使用开放平台服务时，平台对应的效果为按服务需要收用开发者和最终用户个人信息
def paragraph_2593 : Clause :=
  clause 2593 "1.2" "519302c490b9e871" [
    express .provider .effect .user [.«按服务需要收用开发者和最终用户个人信息»] { required := [.«使用开放平台服务»] },
    express .user .duty .provider [.«细读理解两份隐私政策»]] (needs := ["高德地图基本功能隐私政策@AGP", "高德地图开放平台隐私权政策"])

-- 接受 · 有疑问时，用户可工单询问
def paragraph_2727 : Clause :=
  clause 2727 "1.3" "920e24b5de2aa16f" [
    express .user .permission .provider [.«工单询问»] { required := [.«有疑问»] },
    express .user .advice .provider [.«勿使用»] { alternatives := [.«不同意协议», .«无法理解»] },
    express .user .effect .provider [.«已理解同意全部内容并认可提示说明履行»]
      { alternatives := [.«勾选同意», .«其他方式接受»] }]

-- 代理 · 用户应确保有充分权能同意履行
def paragraph_2863 : Clause :=
  clause 2863 "1.4" "812a2cbd0dfc6886" [
    express .user .duty .provider [.«确保有充分权能同意履行»],
    express .user .effect .provider [.«声明获充分授权可约束雇主客户»] { required := [.«代表雇主或客户同意»] }]

-- 修订 · 平台有权随业务调整不定期修订
def paragraph_2962 : Clause :=
  clause 2962 "1.5" "62c759458caeaa22" [
    express .provider .power .user [.«随业务调整不定期修订»],
    express .provider .duty .user [.«官网公布并经消息弹窗邮件短信等通知说明更新», .«生效前预留合理考虑期»]
      { required := [.«平台协议变动»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意修订»] },
    express .parties .effect .provider [.«修订有溯及力»],
    express .user .effect .provider [.«视为同意修订»] { required := [.«修订生效后继续使用任一部分»] }]

-- 服务 · 平台对应的效果为可由高德图强高德软件等单独或共同供给、按现状提供通用接口与开发包等
def paragraph_3239 : Clause :=
  clause 3239 "2.1" "ab6e913b2e796dd4" [
    express .provider .effect .user [.«可由高德图强高德软件等单独或共同供给», .«按现状提供通用接口与开发包等»],
    express .parties .effect .provider [.«北京朝阳履行»],
    express .user .permission .provider [.«在开发运营应用实现地图定位搜索路线导航等»] { required := [.«接受平台及单独协议»] },
    express .provider .priority .user [.«具体内容技术流程按网站»]
      (takesPriority := ["一般说明"])]
    (needs := ["一般说明"])

-- 内容 · 含自制或第三方地图影像数据模型代码文档等
def paragraph_3577 : Clause :=
  clause 3577 "2.2" "cbabe180ffb7be8d" [] (reason := "含自制或第三方地图影像数据模型代码文档等")

-- 参考 · 平台尽力持续快速更新
def paragraph_3842 : Clause :=
  clause 3842 "2.3" "7123dc9e1c9f60e9" [
    express .provider .effort .user [.«持续快速更新»],
    express .provider .possibility .user [.«内容不符现实不完全准确»],
    express .provider .effect .user [.«仅供参考»],
    express .user .duty .provider [.«事先书面告知不准确风险及勿作唯一依据»] { required := [.«有最终用户»] },
    express .group .duty .provider [.«不作唯一依据按实际守交通法规尽安全义务»] { required := [.«开发者或最终用户出行»] },
    express .provider .disclaimer .user [.«事故处罚损失责任»]
      { required := [.«不按实际道路或交通规则致损»],
        excluded := [.«法规明确要求»] },
    express .user .duty .provider [.«及时反馈»] { required := [.«发现此类问题»] }]

-- 更新 · 平台有权发新版并要求使用最新版
def paragraph_4289 : Clause :=
  clause 4289 "2.4" "3e8ba9e5343cfa69" [
    express .provider .power .user [.«发新版并要求使用最新版»],
    express .provider .noDuty .user [.«承诺更新»],
    express .parties .effect .provider [.«升级更新受本协议约束»] { excluded := [.«本协议另有明文»] }]

-- 收费 · 用户可选服务依页面标价购买
def paragraph_4380 : Clause :=
  clause 4380 "2.5" "9ae44450af63d660" [
    express .user .permission .provider [.«选服务依页面标价购买»],
    express .provider .possibility .user [.«变更收费标准方式或对部分免费项收费»],
    express .provider .duty .user [.«改价或起收前网站主页或服务页通知公告»] { required := [.«拟变更或开始收费»] },
    express .user .duty .provider [.«停用对应服务»]
      { alternatives := [.«不同意收费变更», .«不同意付费使用»] }]
    (needs := ["平台购买页"])

-- 支持 · 依约有权使用平台服务时，平台应提供下列支持
def paragraph_4571 : Clause :=
  clause 4571 "2.6" "2fae910dc951fbaf" [
    express .provider .duty .user [.«提供下列支持»] { required := [.«依约有权使用平台服务»] }]

-- 工单 · 依约有权使用平台服务时，平台应法定工作日五天每天八小时工单答疑
def paragraph_4609 : Clause :=
  clause 4609 "2.6.1" "b607f138373e48de" [
    express .provider .duty .user [.«法定工作日五天每天八小时工单答疑»]
      { required := [.«依约有权使用平台服务»] }] (sources := [4571])

-- 故障 · 发生故障时，用户应在线工单申报故障
def paragraph_4652 : Clause :=
  clause 4652 "2.6.2" "1203432d890c86ae" [
    express .user .duty .provider [.«在线工单申报故障»] { required := [.«发生故障»] },
    express .provider .duty .user [.«提供故障支持»]
      { required := [.«依约有权使用平台服务», .«非人为操作故障»],
        excluded := [.«用户人为原因», .«不可抗力», .«非高德控制事项»] }] (sources := [4571])

-- 其他 · 免费支持具体项目留待许可页面核对
def paragraph_4740 : Clause :=
  clause 4740 "2.6.3" "1e96435021e74aa0" [
    express .provider .effect .user [.«免费其他服务支持»]
      { required := [.«已买技术服务许可»] }] (sources := [4571])
    (needs := ["技术服务许可页面"])

-- 学习 · 自然人且个人研究学习且个人认证开发者且已签平台协议且属于基础服务，排除超免费月额度时，用户可免费使用每月额度内基础服务
def paragraph_4802 : Clause :=
  clause 4802 "3.1" "fae86578f7567fe1" [
    express .user .permission .provider [.«免费使用每月额度内基础服务»]
      { required := [.«自然人», .«个人研究学习», .«个人认证开发者», .«已签平台协议», .«属于基础服务»],
        excluded := [.«超免费月额度»] },
    express .user .duty .provider [.«付费购买»]
      { required := [.«自然人», .«个人研究学习», .«个人认证开发者», .«已签平台协议», .«属于基础服务», .«超免费月额度»] },
    express .user .permission .provider [.«工单联系付费许可»]
      { required := [.«自然人»],
        excluded := [.«个人研究学习»] }]
    (needs := ["平台基础服务定价和更新版"])

-- 组织 · 法人或非法人组织时，组织应事前购买技术服务许可
def paragraph_5004 : Clause :=
  clause 5004 "3.2" "68b748e0e12facf7" [
    express .organization .duty .provider [.«事前购买技术服务许可»] { required := [.«法人或非法人组织»] }]

-- 自用 · 组织自行用含收费投标内管或获益时，组织应事前购买技术服务许可
def paragraph_5038 : Clause :=
  clause 5038 "3.2.1" "eb609af4e7f51743" [
    express .organization .duty .provider [.«事前购买技术服务许可»]
      { required := [.«组织自行用含收费投标内管或获益»] }] (sources := [5004])

-- 开发 · 组织为第三方开发含委托合作非自营或获益时，组织应事前购买技术服务许可
def paragraph_5173 : Clause :=
  clause 5173 "3.2.2" "16adaf78bac7a616" [
    express .organization .duty .provider [.«事前购买技术服务许可»] { required := [.«组织为第三方开发含委托合作非自营或获益»] },
    express .external .duty .provider [.«第三方系统运营方事前购买技术服务许可»]
      { required := [.«组织为第三方开发含委托合作非自营或获益»] }] (sources := [5004])

-- 转让 · 组织不得转让转借转授权技术服务许可
def paragraph_5323 : Clause :=
  clause 5323 "3.2.3" "5cc3d99efdc210b7" [
    express .organization .ban .provider [.«转让转借转授权技术服务许可»]] (sources := [5004])

-- 额度 · 已买技术服务许可且属于基础服务，排除超免费月额度时，组织可免费使用每月额度内基础服务
def paragraph_5357 : Clause :=
  clause 5357 "3.2.4" "9c3ce3aca2603474" [
    express .organization .permission .provider [.«免费使用每月额度内基础服务»]
      { required := [.«已买技术服务许可», .«属于基础服务»],
        excluded := [.«超免费月额度»] },
    express .organization .duty .provider [.«付费购买»]
      { required := [.«已买技术服务许可», .«属于基础服务», .«超免费月额度»] }] (sources := [5004])
    (needs := ["平台基础服务定价和更新版"])

-- 合作 · 非商业目的时，组织可工单提交证明申请评估合作
def paragraph_5496 : Clause :=
  clause 5496 "3.2.5" "9083edac8f30dab9" [
    express .organization .permission .provider [.«工单提交证明申请评估合作»]
      { required := [.«非商业目的»] }] (sources := [5004])

-- 许可 · 已买技术服务许可且有特定目的申请时，平台有权评估后给开发者及第三方运营者许可书
def paragraph_5540 : Clause :=
  clause 5540 "3.3" "5b9172b2d6955229" [
    express .provider .power .user [.«评估后给开发者及第三方运营者许可书»] { required := [.«已买技术服务许可», .«有特定目的申请»] },
    express .provider .effect .user [.«期限内有效仅证明基础服务范围许可»] { required := [.«已发许可书»] },
    express .user .ban .provider [.«转让转借转授权许可书»] { excluded := [.«高德事先书面同意»] },
    express .user .duty .provider [.«为合法正当目的用证», .«避免使人误认有其他授权代理经销关系且限定范围期限»]
      { required := [.«使用许可书»] },
    express .user .duty .provider [.«自行并确保第三方运营方遵守平台及技术许可协议»] { required := [.«商业目的使用»] },
    express .provider .power .user [.«限期购买暂停终止全部或部分使用»]
      { required := [.«商业目的使用»],
        excluded := [.«已买技术服务许可»] },
    express .provider .disclaimer .user [.«相应处置责任»]
      { required := [.«商业目的使用»],
        excluded := [.«已买技术服务许可»] }]
    (needs := ["高德地图开放平台技术服务使用许可协议"])

-- 特殊 · 排除获专门明确书面许可时，用户不得应用于车载含投射、用于模型算法训练或构建相关数据集
def paragraph_5981 : Clause :=
  clause 5981 "3.4" "5c13e10396a46f9e" [
    express .user .ban .provider [.«应用于车载含投射», .«用于模型算法训练或构建相关数据集»] { excluded := [.«获专门明确书面许可»] },
    express .user .duty .provider [.«另商许可»] { alternatives := [.«有车载需求», .«有训练或数据集需求»] },
    express .provider .priority .user [.«按另签书面约定»]
      { required := [.«有特殊场景需求»] }
      (takesPriority := ["一般功能许可"])]
    (needs := ["一般功能许可"])

-- 数据 · 用户应限官方文档列明开放功能展示结果
def paragraph_6146 : Clause :=
  clause 6146 "3.5" "6103d720a07713ab" [
    express .user .duty .provider [.«限官方文档列明开放功能展示结果»],
    express .user .ban .provider [.«直接存储缓存或技术抓取使用内部数据图片等»],
    express .user .permission .provider [.«向最终用户提供其他信息时用本服务获相关数据»] { required := [.«接受平台协议»] },
    express .user .permission .provider [.«工单咨询合作»] { required := [.«需脱离服务使用相关内容»] },
    express .provider .duty .user [.«评估合作»] { required := [.«通过工单咨询脱离服务使用»] }] (needs := ["相应官方文档"])

-- 委托 · 用户对应的效果为原则上限自用
def paragraph_6329 : Clause :=
  clause 6329 "3.6" "50bf74fac925ea92" [
    express .user .effect .provider [.«原则上限自用»],
    express .user .permission .provider [.«允许自然人用户通过应用使用»] { required := [.«SDK产品»] },
    express .user .duty .provider [.«事前告知并要求第三方遵守全部协议»] { required := [.«经高德认可交第三方实际使用»] },
    express .external .effect .provider [.«受本协议约束»] { required := [.«经高德认可交第三方实际使用»] },
    express .user .liability .provider [.«连带承担第三方行为及后果»] { required := [.«经高德认可交第三方实际使用»] }]

-- 配额 · 平台有权调整账号次数并发等限制
def paragraph_6516 : Clause :=
  clause 6516 "3.7" "759b1bf95354ca14" [
    express .provider .power .user [.«调整账号次数并发等限制»],
    express .user .duty .provider [.«查看控制次数并发在配额内»],
    express .provider .power .user [.«拒绝超限部分»] { alternatives := [.«每秒并发超限», .«调用量超限»] },
    express .provider .effect .user [.«超额请求无效或无返回»] { alternatives := [.«每秒并发超限», .«调用量超限»] },
    express .user .duty .provider [.«联系获同意»] { required := [.«需取消限制»] },
    express .provider .power .user [.«限期技术降量», .«要求采取措施控制使用»]
      { alternatives := [.«每秒并发超限», .«调用量超限»] },
    express .provider .power .user [.«要求按官网价格付超限使用费用»]
      { alternatives := [.«每秒并发超限», .«调用量超限»] } (reading := .countRequests),
    express .provider .power .user [.«要求按官网价格付超限使用费用»]
      { required := [.«超额部分得到服务»],
        alternatives := [.«每秒并发超限», .«调用量超限»] } (reading := .countService)]
    (needs := ["次数并发限制与定价页面"])

-- 保留 · 平台对应的效果为未明授权仍归高德且无默示授予
def paragraph_6898 : Clause :=
  clause 6898 "3.8" "197fdd01bb692902" [
    express .provider .effect .user [.«未明授权仍归高德且无默示授予»],
    express .user .duty .provider [.«另签书面协议或事前取得书面许可»] { required := [.«使用其他权利»] },
    express .provider .effect .user [.«未行权不放弃»]]

-- 资格 · 用户应保证为应用合法所有开发经营者或获完整合法授权
def paragraph_7024 : Clause :=
  clause 7024 "4.1" "ea4519677fb14176" [
    express .user .duty .provider [.«保证为应用合法所有开发经营者或获完整合法授权»],
    express .user .duty .provider [.«立即停用»] { excluded := [.«具应用权利或授权»] },
    express .provider .power .user [.«随时终止提供»] { excluded := [.«具应用权利或授权»] }]

-- 权限 · 排除高德明确书面许可时，用户不得转让使用许可或设担保或转让全部部分使用权
def paragraph_7103 : Clause :=
  clause 7103 "4.2" "c3db62f68fe54160" [
    express .user .ban .provider [.«转让使用许可或设担保或转让全部部分使用权»] { excluded := [.«高德明确书面许可»] }]

-- 下游 · 使用服务并许可或提供应用给他人时，用户应充分明确告知注意事项
def paragraph_7200 : Clause :=
  clause 7200 "4.3" "b296a49f59b5278b" [
    express .user .duty .provider [.«充分明确告知注意事项»] { required := [.«使用服务并许可或提供应用给他人»] },
    express .user .liability .provider [.«自处理并承担全部责任»] { required := [.«第三方或最终用户使用应用产生问题事故纠纷»] }]

-- 操作 · 用户被建议按需求选合适类型并谨慎操作
def paragraph_7309 : Clause :=
  clause 7309 "4.4" "b8d82a180e016d42" [
    express .user .advice .provider [.«按需求选合适类型并谨慎操作»],
    express .user .duty .provider [.«细读理解遵守网站说明指南规范示例等按指引操作»],
    express .user .possibility .provider [.«无法正常使用»] { excluded := [.«按指引操作»] },
    express .user .liability .provider [.«自负违规后果»] { required := [.«违反操作指引»] },
    express .user .permission .provider [.«查常见问题»] { required := [.«使用遇问题»] },
    express .user .permission .provider [.«工单反馈或联系人员»]
      { required := [.«问题未解决»] }]
    (needs := ["各项平台指南与手册"])

-- 密钥 · 排除平台另有说明时，用户应每应用单独申请密钥且一钥一应用
def paragraph_7601 : Clause :=
  clause 7601 "4.5" "8189b6df604ac60f" [
    express .user .duty .provider [.«每应用单独申请密钥且一钥一应用»] { excluded := [.«平台另有说明»] },
    express .user .duty .provider [.«妥善保管密钥»],
    express .user .ban .provider [.«向第三方转租借披露泄露密钥»],
    express .user .liability .provider [.«自负数据泄露费用及其他损失»] { required := [.«未妥管密钥致损»] },
    express .user .duty .provider [.«立即通知»] { alternatives := [.«密钥被擅用», .«其他安全问题»] }]

-- 数据 · 平台对应的效果为享有开发者及用户与服务器交互的所有相关数据
def paragraph_7802 : Clause :=
  clause 7802 "4.6" "894d1470fe76da58" [
    express .provider .effect .user [.«享有开发者及用户与服务器交互的所有相关数据»]]

-- 费用 · 用户应自负设备连接设备及费用
def paragraph_7854 : Clause :=
  clause 7854 "4.7" "4be46578883769ac" [
    express .user .duty .provider [.«自负设备连接设备及费用»]]

-- 注册 · 使用开放平台服务时，用户应注册账号并依提示完成开发者认证
def paragraph_7956 : Clause :=
  clause 7956 "4.8" "c8034c46f7291b54" [
    express .user .duty .provider [.«注册账号并依提示完成开发者认证»] { required := [.«使用开放平台服务»] },
    express .provider .power .user [.«限制拒绝使用平台或服务»] { alternatives := [.«未完成开发者认证», .«认证复审未通过»] },
    express .user .permission .provider [.«以高德账号登录»] { required := [.«已有高德账号»] },
    express .user .permission .provider [.«授权第三方登录»],
    express .user .duty .provider [.«依要求注册»] { excluded := [.«已有高德账号»] }]

-- 个人 · 基于自然人需求使用时，用户应认证为个人开发者
def paragraph_8146 : Clause :=
  clause 8146 "4.8.1" "fd206fc757cef115" [
    express .user .duty .provider [.«认证为个人开发者»] { required := [.«基于自然人需求使用»] }] (sources := [7956])

-- 企业 · 注册用于组织需求时，组织应认证企业开发者并用企业公用手机号
def paragraph_8180 : Clause :=
  clause 8180 "4.8.2" "74ff3c512c0ab053" [
    express .organization .duty .provider [.«认证企业开发者并用企业公用手机号»] { required := [.«注册用于组织需求»] },
    express .group .liability .provider [.«相关个人企业自负不利后果»] { required := [.«以个人号码或账号注册认证企业导致不利»] },
    express .provider .effort .user [.«合理配合处理»] { required := [.«以个人号码或账号注册认证企业导致不利»] },
    express .provider .disclaimer .user [.«相关责任»]
      { required := [.«以个人号码或账号注册认证企业导致不利»] }] (sources := [7956])

-- 改类 · 个人认证开发者，应用非自然人运营或其他资料表明用于组织需求时，平台有权要求变更认证、要求按企业标准付费、依约采取必要措施
def paragraph_8405 : Clause :=
  clause 8405 "4.8.3" "10a1238b70629e1f" [
    express .provider .power .user [.«要求变更认证», .«要求按企业标准付费», .«依约采取必要措施»]
      { required := [.«个人认证开发者»],
        alternatives := [.«应用非自然人运营», .«其他资料表明用于组织需求»] }] (sources := [7956])

-- 资料 · 开发者注册或认证时，用户应按类型及页面提供资料
def paragraph_8542 : Clause :=
  clause 8542 "4.8.4" "142217a2c36b953e" [
    express .user .duty .provider [.«按类型及页面提供资料»] { required := [.«开发者注册或认证»] }] (sources := [7956])

-- 主体 · 排除高德事先许可时，用户不得转受让出租借用账号及改认证主体
def paragraph_8590 : Clause :=
  clause 8590 "4.8.5" "678d9ba12525b4f8" [
    express .user .ban .provider [.«转受让出租借用账号及改认证主体»] { excluded := [.«高德事先许可»] },
    express .user .effect .provider [.«视为本人行为»]
      { required := [.«本人或第三方经本号使用平台服务»] }] (sources := [7956])

-- 补充 · 双方对应的效果为账号其他事项适用主条款
def paragraph_8680 : Clause :=
  clause 8680 "4.8.6" "e7e50a1ac55a5bd0" [
    express .parties .effect .provider [.«账号其他事项适用主条款»]] (sources := [7956])
    (needs := ["高德服务条款@AGD"])

-- 复审 · 原文写及时补充且指向未定位的第四点十五条，另测遗漏否定词假设
def paragraph_8734 : Clause :=
  clause 8734 "4.9" "7d69ce3e79b9a841" [
    express .user .duty .provider [.«确保资料真实准确完整最新并配合审核补充», .«妥管账号密码密钥及资料», .«合理用权限配额»],
    express .user .duty .provider [.«及时更新并通知»] { required := [.«资料变动»] },
    express .provider .power .user [.«随时重审并通知补充»],
    express .provider .power .user [.«依第四点十五条处置»]
      { required := [.«已通知补充»],
        alternatives := [.«及时补充», .«明确拒绝补充»] } (reading := .timelySubmission),
    express .provider .power .user [.«依第四点十五条处置»]
      { required := [.«已通知补充»],
        alternatives := [.«未及时补充», .«明确拒绝补充»] } (reading := .missedSubmission),
    express .user .liability .provider [.«对账号全部事件和失管损害担责»],
    express .user .ban .provider [.«随意出借转让权限配额», .«多号为应用获取更高配额或更多权益»]] (needs := ["本协议4.15条未定位"])

-- 规范 · 用户应确保应用及使用行为目的合规守约
def paragraph_9179 : Clause :=
  clause 9179 "4.10" "d3741e46dca27960" [
    express .user .duty .provider [.«确保应用及使用行为目的合规守约»],
    express .user .ban .provider [.«实施下列禁止行为»] (ways := [.direct, .consent, .authorize, .instruct, .assist])]

-- 违法 · 用户不得利用服务违反安全法规危害国家社会诈骗虚假误导侮辱淫暴及其他违法
def paragraph_9376 : Clause :=
  clause 9376 "4.10.1" "e363bf8ede824a1b" [
    express .user .ban .provider [.«利用服务违反安全法规危害国家社会诈骗虚假误导侮辱淫暴及其他违法»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 破坏 · 用户不得利用服务宣传违法伤害或传播破坏性内容
def paragraph_9582 : Clause :=
  clause 9582 "4.10.2" "945e89f2063e943b" [
    express .user .ban .provider [.«利用服务宣传违法伤害或传播破坏性内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 侵权 · 用户不得利用服务侵害人身财产知识产权商业秘密等
def paragraph_9660 : Clause :=
  clause 9660 "4.10.3" "00550ce74d7dd2c0" [
    express .user .ban .provider [.«利用服务侵害人身财产知识产权商业秘密等»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 安全 · 用户不得利用服务不利影响网络或系统安全运行
def paragraph_9703 : Clause :=
  clause 9703 "4.10.4" "fcd8820a2fa634ac" [
    express .user .ban .provider [.«利用服务不利影响网络或系统安全运行»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 追踪 · 用户不得制作发布传播跟踪窃取信息财产等产品服务、为未经授权目的处理个人信息
def paragraph_9845 : Clause :=
  clause 9845 "4.10.5" "c1038bc69be4cca7" [
    express .user .ban .provider [.«制作发布传播跟踪窃取信息财产等产品服务», .«为未经授权目的处理个人信息»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 测绘 · 用户不得违反测绘地理信息地图等法律规则使用服务
def paragraph_9941 : Clause :=
  clause 9941 "4.10.6" "7ce5fcec4fae7f5f" [
    express .user .ban .provider [.«违反测绘地理信息地图等法律规则使用服务»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 标注 · 用户不得删除遮挡版权商标所有权声明
def paragraph_10134 : Clause :=
  clause 10134 "4.10.7" "7a6f1a3ba6142fa8" [
    express .user .ban .provider [.«删除遮挡版权商标所有权声明»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 妨碍 · 用户不得限制其他用户使用服务产品
def paragraph_10174 : Clause :=
  clause 10174 "4.10.8" "0d7392531b4396cf" [
    express .user .ban .provider [.«限制其他用户使用服务产品»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 中断 · 用户不得削弱损害干扰中断服务服务器网络或违反所连网络要求
def paragraph_10210 : Clause :=
  clause 10210 "4.10.9" "06a9e1e14ae172a2" [
    express .user .ban .provider [.«削弱损害干扰中断服务服务器网络或违反所连网络要求»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 误导 · 用户不得错称应用属高德或获其赞助认可
def paragraph_10484 : Clause :=
  clause 10484 "4.10.10" "871b226616e26c54" [
    express .user .ban .provider [.«错称应用属高德或获其赞助认可»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 损害 · 用户不得不利于客户用户高德关联方伙伴
def paragraph_10519 : Clause :=
  clause 10519 "4.10.11" "bd8dd3b53c36364f" [
    express .user .ban .provider [.«不利于客户用户高德关联方伙伴»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 接口 · 用户不得借接口发违约内容
def paragraph_10562 : Clause :=
  clause 10562 "4.10.12" "c9e0e06d8c8dd6a5" [
    express .user .ban .provider [.«借接口发违约内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 其他 · 用户不得其他违法目的方式或违约使用
def paragraph_10606 : Clause :=
  clause 10606 "4.10.13" "6141057ca5905f73" [
    express .user .ban .provider [.«其他违法目的方式或违约使用»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [9179])

-- 内容 · 上传存储展示发布分享内容时，用户对应的效果为个人行为不代表高德
def paragraph_10655 : Clause :=
  clause 10655 "4.11" "f4a379bc6662e7d1" [
    express .user .effect .provider [.«个人行为不代表高德»] { required := [.«上传存储展示发布分享内容»] },
    express .user .liability .provider [.«自担全部责任后果»] { required := [.«上传存储展示发布分享内容»] },
    express .user .duty .provider [.«保证合规合法及时真实完整准确有权不侵权»] { required := [.«上传存储展示发布分享内容»] },
    express .user .ban .provider [.«向外提供仅自用预览内容»],
    express .provider .power .user [.«审查并依结果过滤删除不展示»],
    express .provider .disclaimer .user [.«据审查过滤等责任»],
    express .provider .power .user [.«视情立即中止或终止»] { required := [.«违法违规使用或内容»] },
    express .user .liability .provider [.«自负违规后果»] { required := [.«违法违规使用或内容»] },
    express .user .ban .provider [.«上传存储发布展示分享传送传播违法或无权处置内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])]
    (needs := ["适用内容政策"])

-- 宪法 · 用户不得上传存储发布展示分享传送传播反宪法基本原则内容
def paragraph_11196 : Clause :=
  clause 11196 "4.11.1" "4c77699416395414" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播反宪法基本原则内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 国家 · 用户不得上传存储发布展示分享传送传播危害国家安全泄密颠覆破坏统一内容
def paragraph_11218 : Clause :=
  clause 11218 "4.11.2" "0c10c05b748cf92f" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播危害国家安全泄密颠覆破坏统一内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 利益 · 用户不得上传存储发布展示分享传送传播损害国家荣誉利益内容
def paragraph_11255 : Clause :=
  clause 11255 "4.11.3" "9daf902d86bd198e" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播损害国家荣誉利益内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 民族 · 用户不得上传存储发布展示分享传送传播煽动民族仇恨歧视破坏团结内容
def paragraph_11274 : Clause :=
  clause 11274 "4.11.4" "51ee37ea6615d316" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播煽动民族仇恨歧视破坏团结内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 宗教 · 用户不得上传存储发布展示分享传送传播破坏宗教政策邪教迷信内容
def paragraph_11302 : Clause :=
  clause 11302 "4.11.5" "05fd8b6b344c70e2" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播破坏宗教政策邪教迷信内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 谣言 · 用户不得上传存储发布展示分享传送传播谣言扰乱秩序内容
def paragraph_11330 : Clause :=
  clause 11330 "4.11.6" "4fee8bfbab720a04" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播谣言扰乱秩序内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 淫暴 · 用户不得上传存储发布展示分享传送传播淫赌暴恐及教唆犯罪内容
def paragraph_11358 : Clause :=
  clause 11358 "4.11.7" "2616b009c3f0e7e9" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播淫赌暴恐及教唆犯罪内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 侵权 · 用户不得上传存储发布展示分享传送传播侮辱诽谤侵权内容
def paragraph_11393 : Clause :=
  clause 11393 "4.11.8" "48dbd08f9b8d738b" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播侮辱诽谤侵权内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 有害 · 用户不得上传存储发布展示分享传送传播虚假有害胁迫隐私骚扰粗俗等内容
def paragraph_11420 : Clause :=
  clause 11420 "4.11.9" "e5928b2967dbda83" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播虚假有害胁迫隐私骚扰粗俗等内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 权属 · 用户不得上传存储发布展示分享传送传播欠缺所有权知识产权或合法授权内容
def paragraph_11475 : Clause :=
  clause 11475 "4.11.10" "f1d61b40eb75fe41" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播欠缺所有权知识产权或合法授权内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 禁传 · 用户不得上传存储发布展示分享传送传播测绘地理地图法规禁传内容
def paragraph_11508 : Clause :=
  clause 11508 "4.11.11" "eab589edc787ccb8" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播测绘地理地图法规禁传内容»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 其他 · 用户不得上传存储发布展示分享传送传播其他违法限制禁止信息
def paragraph_11550 : Clause :=
  clause 11550 "4.11.12" "0782b85da47b3265" [
    express .user .ban .provider [.«上传存储发布展示分享传送传播其他违法限制禁止信息»] (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [10655])

-- 限制 · 排除法律法规允许或高德事先书面许可时，用户不得实施本款所列限制行为
def paragraph_11586 : Clause :=
  clause 11586 "4.12" "bdb0e55d3243af63" [
    express .user .ban .provider [.«实施本款所列限制行为»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])]
    (needs := ["适用法允许范围"])

-- 代码 · 排除法律法规允许或高德事先书面许可时，用户不得逆向提取源代码更改平台系统或获取原始数据等
def paragraph_11644 : Clause :=
  clause 11644 "4.12.1" "9f95467d39689bf8" [
    express .user .ban .provider [.«逆向提取源代码更改平台系统或获取原始数据等»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 数据 · 排除法律法规允许或高德事先书面许可时，用户不得复制修改挂接衍生交互数据或地图等内容含擅接工具
def paragraph_11746 : Clause :=
  clause 11746 "4.12.2" "67792d9401bc3e94" [
    express .user .ban .provider [.«复制修改挂接衍生交互数据或地图等内容含擅接工具»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 抓取 · 排除法律法规允许或高德事先书面许可时，用户不得工具访问抓取预读存储缓存截图检索索引等、避开安全保护措施或尝试规避
def paragraph_11878 : Clause :=
  clause 11878 "4.12.3" "beb36feccedec0d4" [
    express .user .ban .provider [.«工具访问抓取预读存储缓存截图检索索引等», .«避开安全保护措施或尝试规避»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 独立 · 排除法律法规允许或高德事先书面许可时，用户不得脱离服务使用展示或擅改名称展示方式损害完整性
def paragraph_12093 : Clause :=
  clause 12093 "4.12.4" "ce8931f19f1d8fc8" [
    express .user .ban .provider [.«脱离服务使用展示或擅改名称展示方式损害完整性»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 牟利 · 排除法律法规允许或高德事先书面许可时，用户不得收费或其他直接间接获利提供本服务
def paragraph_12154 : Clause :=
  clause 12154 "4.12.5" "35854bb52b5d337c" [
    express .user .ban .provider [.«收费或其他直接间接获利提供本服务»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 印刷 · 排除法律法规允许或高德事先书面许可时，用户不得销售推广印截图或转售印刷品以相关内容为核心
def paragraph_12199 : Clause :=
  clause 12199 "4.12.6" "7c711cee7051bc54" [
    express .user .ban .provider [.«销售推广印截图或转售印刷品以相关内容为核心»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 传播 · 排除法律法规允许或高德事先书面许可或本协议明确许可时，用户不得复制模仿翻译修改衍生含数据库或传播公开展示等
def paragraph_12280 : Clause :=
  clause 12280 "4.12.7" "f13a72007cb165d3" [
    express .user .ban .provider [.«复制模仿翻译修改衍生含数据库或传播公开展示等»]
      { excluded := [.«法律法规允许», .«高德事先书面许可», .«本协议明确许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 下载 · 排除法律法规允许或高德事先书面许可时，用户不得使任何人能下载或取得相关内容
def paragraph_12391 : Clause :=
  clause 12391 "4.12.8" "78c607aeb3cd95ea" [
    express .user .ban .provider [.«使任何人能下载或取得相关内容»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 封装 · 排除法律法规允许或高德事先书面许可时，用户不得创造或提供服务封装
def paragraph_12432 : Clause :=
  clause 12432 "4.12.9" "3ef25005940174f5" [
    express .user .ban .provider [.«创造或提供服务封装»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 接口 · 排除法律法规允许或高德事先书面许可时，用户不得在提供给他人的接口中用或提供相关内容服务
def paragraph_12467 : Clause :=
  clause 12467 "4.12.9(1)" "9f3a4ea337ad876a" [
    express .user .ban .provider [.«在提供给他人的接口中用或提供相关内容服务»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [12432])

-- 替代 · 排除法律法规允许或高德事先书面许可时，用户不得开发接口开发包网站应用等复现全部或部分地图应用或服务
def paragraph_12506 : Clause :=
  clause 12506 "4.12.9(2)" "1b78187745dee085" [
    express .user .ban .provider [.«开发接口开发包网站应用等复现全部或部分地图应用或服务»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [12432])

-- 安全 · 排除法律法规允许或高德事先书面许可时，用户不得改动破坏配置安全措施或尝试实施等
def paragraph_12563 : Clause :=
  clause 12563 "4.12.10" "24017d5b9904f854" [
    express .user .ban .provider [.«改动破坏配置安全措施或尝试实施等»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 测试 · 排除法律法规允许或高德事先书面许可时，用户不得渗透压力测试等可能影响线上稳定行为
def paragraph_12631 : Clause :=
  clause 12631 "4.12.11" "4993abaa4c36bb9a" [
    express .user .ban .provider [.«渗透压力测试等可能影响线上稳定行为»]
      { excluded := [.«法律法规允许», .«高德事先书面许可»] } (ways := [.direct, .consent, .authorize, .instruct, .assist])] (sources := [11586])

-- 合规 · 用户应遵守适用出口管制和制裁法规
def paragraph_12686 : Clause :=
  clause 12686 "4.13" "734992c003b6034c" [
    express .user .duty .provider [.«遵守适用出口管制和制裁法规»]]

-- 身份 · 用户应确保己方及关联方不在受限制裁地区且非受限对象
def paragraph_12738 : Clause :=
  clause 12738 "4.13(1)" "bf1507b0c2a802b2" [
    express .user .duty .provider [.«确保己方及关联方不在受限制裁地区且非受限对象»]] (sources := [12686])

-- 使用者 · 用户应确保所有使用者非受限对象
def paragraph_12817 : Clause :=
  clause 12817 "4.13(2)" "3fcbcbcfbea32b42" [
    express .user .duty .provider [.«确保所有使用者非受限对象»]] (sources := [12686])

-- 用途 · 用户应确保自身及客户不直接间接向制裁地区名单对象提供或用于禁止用途
def paragraph_12880 : Clause :=
  clause 12880 "4.13(3)" "152c5ad681adbbc6" [
    express .user .duty .provider [.«确保自身及客户不直接间接向制裁地区名单对象提供或用于禁止用途»],
    express .provider .power .user [.«部分全部停服终止许可收证解约关单及账号处置»]
      { alternatives := [.«违反制裁承诺», .«被列入限制范围»] }] (sources := [12686])

-- 责任 · 用户应独立判断服务和相关内容
def paragraph_13116 : Clause :=
  clause 13116 "4.14" "90049f1aae560789" [
    express .user .duty .provider [.«独立判断服务和相关内容»],
    express .user .liability .provider [.«自担使用依赖侵权代理人等风险责任后果»],
    express .user .effect .provider [.«管理人雇员顾问代理人行为视为本人»],
    express .user .duty .external [.«告知客户获书面同意并要求遵守»] { required := [.«为客户开发网站或应用»] },
    express .user .liability .provider [.«连带承担客户使用及违约后果»]
      { required := [.«为客户开发网站或应用»],
        excluded := [.«完成告知获取书面同意并要求遵守»] }]

-- 审核 · 平台有权决定是否同意使用、使用前审核要求资料或附加协议
def paragraph_13464 : Clause :=
  clause 13464 "5.1" "4a7964f755536573" [
    express .provider .power .user [.«决定是否同意使用», .«使用前审核要求资料或附加协议»],
    express .provider .power .user [.«发布后审核要求补件或限制»] { required := [.«应用已上线或发布»] },
    express .provider .power .user [.«独定接入平台»] { required := [.«审核通过»] }]

-- 证明 · 用户应保证合法所有开发运营或获原权利人授权、对证明真实性合法性负责
def paragraph_13753 : Clause :=
  clause 13753 "5.2" "8a3cd52c9ceffa72" [
    express .user .duty .provider [.«保证合法所有开发运营或获原权利人授权», .«对证明真实性合法性负责»],
    express .provider .power .user [.«要求证明材料»],
    express .provider .effect .user [.«仅形式审查»]]

-- 措施 · 审核或使用中，发现违法或违约或监管调查下架或要求停运或判断应用不合约且限期内未纠正或开发者认证未过且限期内仍未通过时，平台有权暂停终止收权限配额收证封号
def paragraph_13865 : Clause :=
  clause 13865 "5.3" "b47acdbeccccddd7" [
    express .provider .power .user [.«暂停终止收权限配额收证封号»]
      { required := [.«审核或使用中»],
        alternatives := [.«发现违法或违约», .«监管调查下架或要求停运», .«判断应用不合约且限期内未纠正», .«开发者认证未过且限期内仍未通过»] },
    express .provider .disclaimer .user [.«所列处置责任»]
      { required := [.«审核或使用中»],
        alternatives := [.«发现违法或违约», .«监管调查下架或要求停运», .«判断应用不合约且限期内未纠正», .«开发者认证未过且限期内仍未通过»] }]

-- 保证 · 用户应保证应用及资料真实准确完整有效安全无欺诈不侵权合法
def paragraph_14095 : Clause :=
  clause 14095 "5.4" "b10692d3a32497ce" [
    express .user .duty .provider [.«保证应用及资料真实准确完整有效安全无欺诈不侵权合法»],
    express .user .liability .provider [.«独担责任»] { required := [.«违反应用资料保证»] },
    express .user .duty .provider [.«赔损恢复声誉»] { required := [.«违反应用保证致高德损失或负面影响»] },
    express .provider .power .user [.«终止协议»] { required := [.«违反应用保证致高德损失或负面影响»] }]

-- 申请 · 平台有权依本协议及其他协议拒绝应用申请
def paragraph_14249 : Clause :=
  clause 14249 "5.5" "15fa1ae0e506ee05" [
    express .provider .power .user [.«依本协议及其他协议拒绝应用申请»],
    express .provider .disclaimer .user [.«拒绝申请致损»]] (needs := ["其他应用协议"])

-- 广告 · 用户不得在平台服务页面内容数据等关联展示广告
def paragraph_14339 : Clause :=
  clause 14339 "6.1" "f636da81ecc6a435" [
    express .user .ban .provider [.«在平台服务页面内容数据等关联展示广告»]]

-- 广告 · 平台有权在平台服务页面内容数据等关联展示广告
def paragraph_14403 : Clause :=
  clause 14403 "6.2" "822454ea53ef1507" [
    express .provider .power .user [.«在平台服务页面内容数据等关联展示广告»],
    express .provider .noDuty .user [.«通知投放»],
    express .user .duty .provider [.«完整展示平台广告»],
    express .user .ban .provider [.«改动移除遮蔽广告»]]

-- 第三方 · 双方对应的效果为第三方往来仅在用户及第三方间
def paragraph_14505 : Clause :=
  clause 14505 "6.3" "c188aaaf608435ae" [
    express .parties .effect .provider [.«第三方往来仅在用户及第三方间»],
    express .user .duty .external [.«向广告商或第三方主张权利»]
      { required := [.«第三方交易广告等致损»],
        excluded := [.«法规明确高德担责»] }]

-- 宣传 · 推广涉及平台服务高德或关联方，排除高德事先书面确认时，用户不得发布材料
def paragraph_14621 : Clause :=
  clause 14621 "6.4" "782e8f8831f07c1c" [
    express .user .ban .provider [.«发布材料»]
      { required := [.«推广涉及平台服务高德或关联方»],
        excluded := [.«高德事先书面确认»] },
    express .user .ban .provider [.«用标志服务等违法宣传误导或损害用户»],
    express .user .liability .provider [.«独担违反宣传要求责任»],
    express .user .duty .provider [.«赔损恢复声誉»] { required := [.«违反宣传要求致损或负面影响»] },
    express .provider .power .user [.«终止提供服务»] { required := [.«违反宣传要求致损或负面影响»] }]

-- 产权 · 排除第三方授权的内容时，平台对应的效果为享有平台数据内容技术等全部知识产权数据权益所有权等
def paragraph_14858 : Clause :=
  clause 14858 "7.1" "085cc30b646c218f" [
    express .provider .effect .user [.«享有平台数据内容技术等全部知识产权数据权益所有权等»] { excluded := [.«第三方授权的内容»] }]

-- 使用 · 用户可依本协议及书面约定在授权范围内合法使用
def paragraph_15085 : Clause :=
  clause 15085 "7.2" "080f9c01e7092b8c" [
    express .user .permission .provider [.«依本协议及书面约定在授权范围内合法使用»],
    express .parties .effect .provider [.«无其他默示许可或权利转移且授权应明示另约»],
    express .user .ban .provider [.«实施利用转让相关权利»]
      { excluded := [.«高德或相应权利人事先明确书面同意»] } (ways := [.direct, .authorize])]

-- 范围 · 排除高德事先书面同意时，用户不得超范围使用、爬取存储截图改编包装转售许可等侵害权益
def paragraph_15383 : Clause :=
  clause 15383 "7.3" "cd433dab310145ca" [
    express .user .ban .provider [.«超范围使用», .«爬取存储截图改编包装转售许可等侵害权益»] { excluded := [.«高德事先书面同意»] }]

-- 标识 · 使用服务期限内且仅为表明使用本服务时，用户可在应用标高德地图字样非排他不可转或再授权
def paragraph_15576 : Clause :=
  clause 15576 "7.4" "88ecb1d4feab8b9e" [
    express .user .permission .provider [.«在应用标高德地图字样非排他不可转或再授权»]
      { required := [.«使用服务期限内», .«仅为表明使用本服务»] },
    express .user .ban .provider [.«其他方式目的使用高德标志»]]

-- 暗示 · 使用高德标志时，用户不得暗示隶属赞助认可或内容代表高德
def paragraph_15803 : Clause :=
  clause 15803 "7.4.1" "1d242cc66e91a6bd" [
    express .user .ban .provider [.«暗示隶属赞助认可或内容代表高德»]
      { required := [.«使用高德标志»] }] (sources := [15576])

-- 贬损 · 使用高德标志时，用户不得诋毁高德关联方产品服务
def paragraph_15907 : Clause :=
  clause 15907 "7.4.2" "600efb401665e196" [
    express .user .ban .provider [.«诋毁高德关联方产品服务»] { required := [.«使用高德标志»] }] (sources := [15576])

-- 最大 · 使用高德标志，排除在地图图片内显示时，用户不得作应用最大标记
def paragraph_15943 : Clause :=
  clause 15943 "7.4.3" "68a626e191cf58ca" [
    express .user .ban .provider [.«作应用最大标记»]
      { required := [.«使用高德标志»],
        excluded := [.«在地图图片内显示»] }] (sources := [15576])

-- 方式 · 使用高德标志时，用户不得误导诋毁侵害猥亵等不接受方式展示
def paragraph_15984 : Clause :=
  clause 15984 "7.4.4" "6c5bc4e7864fc6e1" [
    express .user .ban .provider [.«误导诋毁侵害猥亵等不接受方式展示»]
      { required := [.«使用高德标志»] }] (sources := [15576])

-- 内容 · 用户不得在非法内容应用中用高德标志
def paragraph_16041 : Clause :=
  clause 16041 "7.4.5" "1265e97ebb8a122e" [
    express .user .ban .provider [.«在非法内容应用中用高德标志»]] (sources := [15576])

-- 违法 · 用户不得违法应用展示标志
def paragraph_16084 : Clause :=
  clause 16084 "7.4.6" "16eabda675d269f2" [
    express .user .ban .provider [.«违法应用展示标志»]] (sources := [15576])

-- 判断 · 使用高德标志时，用户应符合高德利益及许可
def paragraph_16116 : Clause :=
  clause 16116 "7.5" "14abf94db2bc2386" [
    express .user .duty .provider [.«符合高德利益及许可»] { required := [.«使用高德标志»] },
    express .provider .power .user [.«自判违反限制并依法追责»] { required := [.«使用高德标志»] }]

-- 限制 · 排除另达书面协议时，用户应仅按约使用标识
def paragraph_16241 : Clause :=
  clause 16241 "7.6" "98c815e3540dc574" [
    express .user .duty .provider [.«仅按约使用标识»] { excluded := [.«另达书面协议»] },
    express .provider .effect .user [.«未另授标识或第三方标识使用权»]]

-- 标注 · 用户不得删除隐藏修改替换审图号出版号许可证及版权标志等
def paragraph_16353 : Clause :=
  clause 16353 "7.7" "789909b2556a650f" [
    express .user .ban .provider [.«删除隐藏修改替换审图号出版号许可证及版权标志等»],
    express .provider .power .user [.«追偿含诉讼»] { required := [.«违反标注约定致高德担责»] },
    express .user .duty .provider [.«适当位置显示来源高德地图并要求客户同样遵守»] { required := [.«应用展示调用的地图页»] }]

-- 保密 · 用户不得删除隐藏修改替换权利声明协议声明链接公告等
def paragraph_16598 : Clause :=
  clause 16598 "7.8" "0acb888b3667e459" [
    express .user .ban .provider [.«删除隐藏修改替换权利声明协议声明链接公告等»],
    express .user .ban .provider [.«披露使用服务情况及合作事实内容»]
      { required := [.«向第三方披露»],
        excluded := [.«高德同意»] },
    express .provider .power .user [.«停服并追究相关争议责任»] { required := [.«违反本款约定»] }]

-- 优先 · 另签合同相反约定时，平台适用顺序为第七点一至七点八优先
def paragraph_16802 : Clause :=
  clause 16802 "7.9" "061592177d5fa37c" [
    express .provider .priority .user [.«第七点一至七点八优先»]
      { required := [.«另签合同相反约定»] }
      (takesPriority := ["另签线下合同"])]
    (needs := ["另签线下合同"])

-- 客户 · 为对外宣传公布用户使用服务且高德及其关联方且协议期限内时，相关主体可协议期内全球免费不可转非排他使用用户标志
def paragraph_16870 : Clause :=
  clause 16870 "7.10" "25547151d8770f9f" [
    express .group .permission .user [.«协议期内全球免费不可转非排他使用用户标志»]
      { required := [.«为对外宣传公布用户使用服务», .«高德及其关联方», .«协议期限内»] },
    express .user .duty .provider [.«保证有权授权»]]

-- 政策 · 平台应依法合理保护个人信息
def paragraph_17057 : Clause :=
  clause 17057 "8.1" "5e4581d27b743eef" [
    express .provider .duty .user [.«依法合理保护个人信息»],
    express .user .duty .provider [.«用前细读两份政策并遵守开放平台开发者规定»]]
    (needs := ["高德地图基本功能隐私政策@AGP", "高德地图开放平台隐私权政策"])

-- 数据 · 为提供服务必要时，平台可取得必要数据含主动提供和使用中获取
def paragraph_17219 : Clause :=
  clause 17219 "8.2" "2a3c5d916564262c" [
    express .provider .permission .user [.«取得必要数据含主动提供和使用中获取»] { required := [.«为提供服务必要»] },
    express .user .duty .otherUser [.«向最终用户披露并确保知情授权»] { required := [.«通过平台获取最终用户设备位置等必要数据»] }]

-- 披露 · 使用涉及高德收集个人信息的产品时，用户应事先准备用户协议和隐私政策
def paragraph_17361 : Clause :=
  clause 17361 "8.3" "fa7c196d6f2d54ea" [
    express .user .duty .provider [.«事先准备用户协议和隐私政策»] { required := [.«使用涉及高德收集个人信息的产品»] },
    express .user .duty .otherUser [.«明示处理目的方式范围», .«显著披露高德主体收用情形用途及规则链接», .«确保最终用户充分知情并明示授权及高德合法获取必要信息»]
      { required := [.«使用涉及高德收集个人信息的产品»] }]
    (needs := ["高德地图开放平台隐私权政策"])

-- 个人 · 个人开发者时，平台对应的效果为运营中收用以下个人信息
def paragraph_17668 : Clause :=
  clause 17668 "8.4" "acedb250e80c27c8" [
    express .provider .effect .user [.«运营中收用以下个人信息»] { required := [.«个人开发者»] }]

-- 必要 · 个人开发者时，平台对应的效果为提供服务必要收用
def paragraph_17716 : Clause :=
  clause 17716 "8.4(1)" "75e424812369ebdd" [
    express .provider .effect .user [.«提供服务必要收用»] { required := [.«个人开发者»] }] (sources := [17668])

-- 资料 · 个人开发者时，平台对应的效果为注册用手机密码展示头像昵称性别生日开发者和联系人等自填资料
def paragraph_17740 : Clause :=
  clause 17740 "8.4(2)" "237be0488415709c" [
    express .provider .effect .user [.«注册用手机密码展示头像昵称性别生日开发者和联系人等自填资料»]
      { required := [.«个人开发者»] }] (sources := [17668])

-- 安全 · 个人开发者时，平台对应的效果为为安全使用绑定手机邮箱密码第三方账号
def paragraph_17840 : Clause :=
  clause 17840 "8.4(3)" "352ca9ef83fac53a" [
    express .provider .effect .user [.«为安全使用绑定手机邮箱密码第三方账号»]
      { required := [.«个人开发者»] }] (sources := [17668])

-- 外部 · 个人开发者且第三方账号注册登录时，平台对应的效果为按第三方授权收昵称头像等
def paragraph_17873 : Clause :=
  clause 17873 "8.4(4)" "d4dd23a0eea15d4b" [
    express .provider .effect .user [.«按第三方授权收昵称头像等»]
      { required := [.«个人开发者», .«第三方账号注册登录»] }] (sources := [17668])

-- 订单 · 个人开发者且购买服务时，平台对应的效果为收集时间类型付款账号发票地址等订单资料
def paragraph_17931 : Clause :=
  clause 17931 "8.4(5)" "fb52f7049bc721c2" [
    express .provider .effect .user [.«收集时间类型付款账号发票地址等订单资料»]
      { required := [.«个人开发者», .«购买服务»] }] (sources := [17668])

-- 本地 · 个人开发者且使用平台网站时，平台对应的效果为端上留存搜索浏览记录
def paragraph_17998 : Clause :=
  clause 17998 "8.4(6)" "8d5540d7ce9fa78c" [
    express .provider .effect .user [.«端上留存搜索浏览记录»]
      { required := [.«个人开发者», .«使用平台网站»] }] (sources := [17668])

-- 实名 · 个人开发者且认证或年审且用户授权时，平台对应的效果为依授权收用姓名证号并交支付宝以人像核验
def paragraph_18037 : Clause :=
  clause 18037 "8.4(7)" "10f1ebd5e252cfa8" [
    express .provider .effect .user [.«依授权收用姓名证号并交支付宝以人像核验»]
      { required := [.«个人开发者», .«认证或年审», .«用户授权»] }] (sources := [17668])

-- 关闭 · 个人开发者且使用平台关闭服务功能时，平台对应的效果为为安全要求补手机号身份证信息
def paragraph_18125 : Clause :=
  clause 18125 "8.4(8)" "e5f8bdc78d3be50d" [
    express .provider .effect .user [.«为安全要求补手机号身份证信息»]
      { required := [.«个人开发者», .«使用平台关闭服务功能»] }] (sources := [17668])

-- 答疑 · 个人开发者且答疑需要时，平台对应的效果为按类型收用个人企业联系工单及投诉建议资料
def paragraph_18171 : Clause :=
  clause 18171 "8.4(9)" "7acbb3559df4b7c9" [
    express .provider .effect .user [.«按类型收用个人企业联系工单及投诉建议资料»]
      { required := [.«个人开发者», .«答疑需要»] }] (sources := [17668])

-- 联系 · 个人开发者，提供改进服务或发送商业信息或法规监管或管理重要告知时，平台可能自行或委托用开发者或联系人电话邮箱联系
def paragraph_18254 : Clause :=
  clause 18254 "8.4(10)" "f86a91f7f43500e4" [
    express .provider .possibility .user [.«自行或委托用开发者或联系人电话邮箱联系»]
      { required := [.«个人开发者»],
        alternatives := [.«提供改进服务», .«发送商业信息», .«法规监管或管理重要告知»] }] (sources := [17668])

-- 问卷 · 个人开发者且参加问卷时，平台可能为提供改进服务用问卷联系人和答复等
def paragraph_18383 : Clause :=
  clause 18383 "8.4(11)" "fca814b2627f4fd3" [
    express .provider .possibility .user [.«为提供改进服务用问卷联系人和答复等»]
      { required := [.«个人开发者», .«参加问卷»] }] (sources := [17668])

-- 礼品 · 个人开发者且申请活动礼品时，平台对应的效果为用姓名电话地址寄送按库存自发或供应商发货并经第三方配送
def paragraph_18447 : Clause :=
  clause 18447 "8.4(12)" "0953d6bcef1e4fb4" [
    express .provider .effect .user [.«用姓名电话地址寄送按库存自发或供应商发货并经第三方配送»]
      { required := [.«个人开发者», .«申请活动礼品»] },
    express .provider .effect .external [.«给供应商姓名手机号收货地址»]
      { required := [.«个人开发者», .«由供应商发货»] }] (sources := [17668])

-- 找回 · 个人开发者且申请账号找回时，平台对应的效果为为找回收用姓名身份
def paragraph_18586 : Clause :=
  clause 18586 "8.4(13)" "e264438adf06d277" [
    express .provider .effect .user [.«为找回收用姓名身份»]
      { required := [.«个人开发者», .«申请账号找回»] }] (sources := [17668])

-- 约定 · 个人开发者时，平台对应的效果为依签署协议使用
def paragraph_18613 : Clause :=
  clause 18613 "8.4(14)" "6673fe3d3c76dd83" [
    express .provider .effect .user [.«依签署协议使用»]
      { required := [.«个人开发者»] }] (sources := [17668])
    (needs := ["双方所签协议"])

-- 政策 · 个人开发者时，平台对应的效果为依基本隐私政策其他情形处理
def paragraph_18633 : Clause :=
  clause 18633 "8.4(15)" "8cb4e0dd46b85d9c" [
    express .provider .effect .user [.«依基本隐私政策其他情形处理»]
      { required := [.«个人开发者»] }] (sources := [17668])
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 企业 · 企业开发者时，组织应注册认证年审按方式设账号密码交企业资质公户管理员身份及授权资料、先征管理员及联系人同意并确保同意高德依约处理
def paragraph_18662 : Clause :=
  clause 18662 "8.5" "44077ab06f731d51" [
    express .organization .duty .provider [.«注册认证年审按方式设账号密码交企业资质公户管理员身份及授权资料», .«先征管理员及联系人同意并确保同意高德依约处理»]
      { required := [.«企业开发者»] },
    express .organization .permission .provider [.«新增变更联系人并提供资料»] { required := [.«企业开发者»] },
    express .provider .permission .organization [.«按授权向支付宝取企业信息校验»]
      { required := [.«企业开发者», .«安全保障需要»] },
    express .provider .possibility .organization [.«联系改进通知商业推广或用问卷»] { required := [.«企业开发者»] },
    express .provider .effect .organization [.«按库存自发或给供应商收件资料经第三方配送»]
      { required := [.«企业开发者», .«申请活动礼品»] }]
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 委托 · 平台可能委托授权方提供服务含答疑通知购买
def paragraph_19316 : Clause :=
  clause 19316 "8.6" "8b82dce1f6fb5862" [
    express .provider .possibility .user [.«委托授权方提供服务含答疑通知购买»],
    express .provider .effect .user [.«委托供应商伙伴作技术统计客服支付科研等»],
    express .provider .effect .external [.«为所述目的给合作方个人信息»],
    express .external .ban .provider [.«超必要接触或用于其他目的»]
      { required := [.«获受托信息»] }]
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 分析 · 平台可能依法分析统计趋势与公众伙伴分享
def paragraph_19657 : Clause :=
  clause 19657 "8.7" "9933893e7771691d" [
    express .provider .possibility .user [.«依法分析统计趋势与公众伙伴分享»],
    express .provider .ban .user [.«披露个人身份识别信息»] { required := [.«分析统计»] }]

-- 个人 · 排除自然人明确同意时，任何人不得收存售传用自然人信息
def paragraph_19770 : Clause :=
  clause 19770 "8.8" "d297053c1e77d190" [
    express .anyone .ban .provider [.«收存售传用自然人信息»] { excluded := [.«自然人明确同意»] },
    express .anyone .ban .provider [.«违法收存售传用自然人信息»],
    express .provider .power .user [.«立即终止服务»] { required := [.«发现前述行为»] }]

-- 访问 · 用户对应的效果为验证后方可访问修改个人信息
def paragraph_19897 : Clause :=
  clause 19897 "8.9" "83407f0399e0e049" [
    express .user .effect .provider [.«验证后方可访问修改个人信息»],
    express .provider .effort .user [.«帮助尽快更新删除»]
      { required := [.«信息错误»],
        excluded := [.«合法必须留存»] }]

-- 补充 · 本条隐私未约定时，平台适用顺序为依基本隐私政策
def paragraph_20006 : Clause :=
  clause 20006 "8.10" "83944622575929d2" [
    express .provider .priority .user [.«依基本隐私政策»]
      { required := [.«本条隐私未约定»] }
      (takesPriority := ["本协议未列隐私事项"]),
    express .user .duty .provider [.«细读理解基本隐私政策»]] (needs := ["本协议未列隐私事项", "高德地图基本功能隐私政策@AGP"])

-- 维护 · 配置维护升级需暂停中断时，平台尽力事先通告
def paragraph_20089 : Clause :=
  clause 20089 "9.1" "5dc5f61482114201" [
    express .provider .effort .user [.«事先通告»] { required := [.«配置维护升级需暂停中断»] },
    express .provider .disclaimer .user [.«中止责任»] { required := [.«配置维护升级合理时间内中断暂停»] }]

-- 变动 · 排除书面协议另有明确约定时，平台有权随时不预告变更中断暂停终止全部或部分服务、不单独预告限制类型次数并发数据量版本等
def paragraph_20181 : Clause :=
  clause 20181 "9.2" "9bb3668c08faf1fa" [
    express .provider .power .user [.«随时不预告变更中断暂停终止全部或部分服务», .«不单独预告限制类型次数并发数据量版本等»]
      { excluded := [.«书面协议另有明确约定»] },
    express .provider .duty .user [.«提前在平台网站公告»]
      { required := [.«永久终止提供本服务»],
        excluded := [.«另有书面约定»] },
    express .provider .noDuty .user [.«单独通知»]
      { required := [.«永久终止提供本服务»],
        excluded := [.«另有书面约定»] }]

-- 不可抗 · 不可抗力致不能或未全履行时，平台应尽快通告
def paragraph_20401 : Clause :=
  clause 20401 "9.3" "5d455fa34573da4f" [
    express .provider .duty .user [.«尽快通告»] { required := [.«不可抗力致不能或未全履行»] },
    express .provider .disclaimer .user [.«合理时段中断暂停终止责任»] { required := [.«因不可抗力»] },
    express .parties .effect .provider [.«属不可抗力»] { required := [.«不可预见不可避免不能克服»] }]

-- 自然 · 举例水火旱风震等自然灾害
def paragraph_20520 : Clause :=
  clause 20520 "9.3(1)" "013222852891d1dd" [] (sources := [20401]) (reason := "举例水火旱风震等自然灾害")

-- 社会 · 举例流行病罢工骚乱战争等
def paragraph_20544 : Clause :=
  clause 20544 "9.3(2)" "f68a506ff927a200" [] (sources := [20401]) (reason := "举例流行病罢工骚乱战争等")

-- 防损 · 所列政府行为致不能履行或可能重大不利或攻击病毒网络中断电信调整等时，双方对应的效果为视为不可抗力
def paragraph_20584 : Clause :=
  clause 20584 "9.3(3)" "649d69921432a38c" [
    express .parties .effect .provider [.«视为不可抗力»]
      { alternatives := [.«所列政府行为致不能履行或可能重大不利», .«攻击病毒网络中断电信调整等»] },
    express .provider .duty .user [.«适当减损尽可能尽快复履», .«尽快通知解释不履行或迟延原因»] { required := [.«遭遇不可抗力»] },
    express .user .duty .provider [.«适当减损»] { required := [.«收到不可抗力通知»] }] (sources := [20401])

-- 限责 · 服务变更中断终止致损，排除法规明确规定或另有书面约定时，用户承担的责任为自负自己或第三方损失后果
def paragraph_20848 : Clause :=
  clause 20848 "9.4" "12bad528a2ab265b" [
    express .user .liability .provider [.«自负自己或第三方损失后果»]
      { required := [.«服务变更中断终止致损»],
        excluded := [.«法规明确规定», .«另有书面约定»] },
    express .provider .disclaimer .user [.«自己或第三方损失后果»]
      { required := [.«服务变更中断终止致损»],
        excluded := [.«法规明确规定», .«另有书面约定»] }]

-- 停用 · 不再使用平台服务时，用户可依页面提交信息按风险提示确认关闭相应服务
def paragraph_20946 : Clause :=
  clause 20946 "9.5" "d2d0c590961e3db6" [
    express .user .permission .provider [.«依页面提交信息按风险提示确认关闭相应服务»]
      { required := [.«不再使用平台服务»] }]
    (needs := ["控制台账号信息及提示"])

-- 终止 · 排除另有书面约定，协议终止或服务终止时，平台对应的效果为服务费不退
def paragraph_21051 : Clause :=
  clause 21051 "9.6" "74d92767e860ba30" [
    express .provider .effect .user [.«服务费不退»]
      { excluded := [.«另有书面约定»],
        alternatives := [.«协议终止», .«服务终止»] },
    express .provider .power .user [.«保留或删除账号及服务器全部数据含未完成数据»]
      { alternatives := [.«协议终止», .«服务终止»] },
    express .user .duty .provider [.«自行备份并处理与最终用户事项»] { alternatives := [.«协议终止», .«服务终止»] },
    express .user .liability .provider [.«赔偿损失»] { required := [.«未尽备份或用户处理致高德损失»] }]

-- 多次 · 同主体多次违法违规或关联主体单独或合计多次违法违规时，平台有权不再提供申诉渠道、拒绝再提供服务
def paragraph_21301 : Clause :=
  clause 21301 "9.7" "35e0702ecd7ff8c2" [
    express .provider .power .user [.«不再提供申诉渠道», .«拒绝再提供服务»]
      { alternatives := [.«同主体多次违法违规», .«关联主体单独或合计多次违法违规»] },
    express .group .effect .provider [.«直接间接控制被控制或同一主体控制为关联»]]

-- 处置 · 平台有权合理判违并采取法律行动依法留存报告、调查使用判断违法违约
def paragraph_21618 : Clause :=
  clause 21618 "10.1" "d7be31af7fdb4d7b" [
    express .provider .power .user [.«合理判违并采取法律行动依法留存报告», .«调查使用判断违法违约»],
    express .user .liability .provider [.«独担违法违约责任»],
    express .provider .power .user [.«降调撤配额取消密钥收权收证封号停服拒绝再注册公开处置报送信息等», .«要求服务费违约金损害赔偿及追责»]
      { alternatives := [.«发现可能或已违法违约侵权», .«收到可能或已违法违约侵权举报投诉反馈», .«执法指出或调查可能或已违法违约侵权»] },
    express .user .duty .provider [.«赔二千万元违约金»] { required := [.«违反第四点十二条»] },
    express .provider .disclaimer .user [.«上述处置责任»] { required := [.«采取所述处置»] },
    express .user .possibility .provider [.«承担刑事行政等后果»] { required := [.«违法违规»] }]

-- 赔偿 · 违法违约致第三方索赔等时，用户承担的责任为独担第三方索赔责任及赔高德损失
def paragraph_22110 : Clause :=
  clause 22110 "10.2" "b75300f225e7eead" [
    express .user .liability .provider [.«独担第三方索赔责任及赔高德损失»] { required := [.«违法违约致第三方索赔等»] },
    express .user .duty .provider [.«使高德及所列关联方免责并赔全部索赔损失罚款诉讼取证等费用»]
      { required := [.«使用服务等行为引发第三方索赔»] }]

-- 欠费 · 使用应付费服务时，用户应及时足额付款
def paragraph_22366 : Clause :=
  clause 22366 "10.3" "3442b2f97baa8a2f" [
    express .user .duty .provider [.«及时足额付款»] { required := [.«使用应付费服务»] },
    express .provider .power .user [.«合理催告», .«要求每日按未付费用万分之五违约金», .«降调撤配额取消密钥收权限暂停终止等»]
      { required := [.«未按时足额付费»] },
    express .provider .disclaimer .user [.«前述措施责任»] { required := [.«未按时足额付费»] },
    express .user .effect .provider [.«付款义务及高德主张不受影响»] { required := [.«未按时足额付费»] }]

-- 安全 · 平台可能遭安全问题影响使用
def paragraph_22600 : Clause :=
  clause 22600 "10.4" "72e76e4ab3661a72" [
    express .provider .possibility .user [.«遭安全问题影响使用»],
    express .user .duty .provider [.«加强资料安全意识»],
    express .user .liability .provider [.«自担损失»]
      { required := [.«所列安全问题致损»],
        excluded := [.«法规明确高德担责»] },
    express .provider .disclaimer .user [.«所列安全问题损失»] { excluded := [.«法规明确高德担责»] }]

-- 限额 · 使用服务或取得内容，排除法规明确高德担责时，用户承担的责任为自担风险责任后果
def paragraph_22815 : Clause :=
  clause 22815 "10.5" "95e4f57b4755f8d8" [
    express .user .liability .provider [.«自担风险责任后果»]
      { required := [.«使用服务或取得内容»],
        excluded := [.«法规明确高德担责»] },
    express .provider .disclaimer .user [.«使用服务或取得内容风险责任后果»] { excluded := [.«法规明确高德担责»] },
    express .provider .effect .user [.«高德赔偿不超违约前十二个月该服务总实付»] { required := [.«法律允许限责»] }]

-- 损失 · 原句列损失但缺完整谓语，免责按上下文作候选
def paragraph_23033 : Clause :=
  clause 23033 "10.6" "5b23abe0ca66d8ad" [
    express .group .disclaimer .user [.«所列原因直接间接特殊惩罚等损失含收入数据商誉替代费等»]
      { required := [.«高德关联方及许可人», .«所列原因致损»],
        excluded := [.«法规明确高德担责»] }]

-- 使用 · 高德关联方及许可人且使用或不能使用致损，排除法规明确高德担责时，相关主体声明免于承担所列损失
def paragraph_23224 : Clause :=
  clause 23224 "10.6.1" "9cc4c005cfe65eb0" [
    express .group .disclaimer .user [.«所列损失»]
      { required := [.«高德关联方及许可人», .«使用或不能使用致损»],
        excluded := [.«法规明确高德担责»] }] (sources := [23033])

-- 替代 · 高德关联方及许可人且商品数据消息新交易等致替代成本，排除法规明确高德担责时，相关主体声明免于承担所列损失
def paragraph_23242 : Clause :=
  clause 23242 "10.6.2" "49a9f5f63cc94dce" [
    express .group .disclaimer .user [.«所列损失»]
      { required := [.«高德关联方及许可人», .«商品数据消息新交易等致替代成本»],
        excluded := [.«法规明确高德担责»] }] (sources := [23033])

-- 数据 · 高德关联方及许可人且内容设置数据删毁错传未存或未经授权存取篡改，排除法规明确高德担责时，相关主体声明免于承担所列损失
def paragraph_23302 : Clause :=
  clause 23302 "10.6.3" "41465c91746e56ca" [
    express .group .disclaimer .user [.«所列损失»]
      { required := [.«高德关联方及许可人», .«内容设置数据删毁错传未存或未经授权存取篡改»],
        excluded := [.«法规明确高德担责»] }] (sources := [23033])

-- 外链 · 高德关联方及许可人且依赖外链或第三方声明行为等致损，排除法规明确高德担责时，相关主体声明免于承担所列损失
def paragraph_23389 : Clause :=
  clause 23389 "10.6.4" "17a36e735b167e8a" [
    express .group .disclaimer .user [.«所列损失»]
      { required := [.«高德关联方及许可人», .«依赖外链或第三方声明行为等致损»],
        excluded := [.«法规明确高德担责»] }] (sources := [23033])

-- 其他 · 高德关联方及许可人且其他服务相关事项致损，排除法规明确高德担责时，相关主体声明免于承担所列损失
def paragraph_23465 : Clause :=
  clause 23465 "10.6.5" "9e1c7cb480435d83" [
    express .group .disclaimer .user [.«所列损失»]
      { required := [.«高德关联方及许可人», .«其他服务相关事项致损»],
        excluded := [.«法规明确高德担责»] }] (sources := [23033])

-- 通知 · 排除法规明确规定时，双方对应的效果为不论通知或应知均适用免责
def paragraph_23484 : Clause :=
  clause 23484 "10.7" "4de65d3d37532234" [
    express .parties .effect .provider [.«不论通知或应知均适用免责»] { excluded := [.«法规明确规定»] }]

-- 保证 · 高德关联方及许可人时，相关主体声明免于承担明默示保证含适售特定适用不侵权
def paragraph_23547 : Clause :=
  clause 23547 "10.8" "ed5c26c068cc508a" [
    express .group .disclaimer .user [.«明默示保证含适售特定适用不侵权»] { required := [.«高德关联方及许可人»] }]

-- 需求 · 高德关联方及许可人时，相关主体声明免于承担实际或特定需求保证
def paragraph_23660 : Clause :=
  clause 23660 "10.8.1" "0e94e5f45b5408e8" [
    express .group .disclaimer .user [.«实际或特定需求保证»]
      { required := [.«高德关联方及许可人»] }] (sources := [23547])

-- 稳定 · 原编号重复第十点六点二，跟随当前担保引言
def paragraph_23687 : Clause :=
  clause 23687 "10.6.2@23687" "56bd57542b9530ac" [
    express .group .disclaimer .user [.«无干扰中断及时安全稳定完整无错保证»]
      { required := [.«高德关联方及许可人»] }] (sources := [23547])

-- 结果 · 原编号重复第十点六点三，跟随当前担保引言
def paragraph_23725 : Clause :=
  clause 23725 "10.6.3@23725" "8726e7216b8c6408" [
    express .group .disclaimer .user [.«结果资料正确可靠保证»]
      { required := [.«高德关联方及许可人»] }] (sources := [23547])

-- 预期 · 原编号重复第十点六点四，跟随当前担保引言
def paragraph_23757 : Clause :=
  clause 23757 "10.6.4@23757" "d52f6b075335285f" [
    express .group .disclaimer .user [.«符合预期保证»]
      { required := [.«高德关联方及许可人»] }] (sources := [23547])

-- 纠错 · 原编号重复第十点六点五，跟随当前担保引言
def paragraph_23797 : Clause :=
  clause 23797 "10.6.5@23797" "7d6adbb0feb359c2" [
    express .group .disclaimer .user [.«纠正错误问题缺陷保证»]
      { required := [.«高德关联方及许可人»] }] (sources := [23547])

-- 外链 · 高德关联方及许可人时，相关主体声明免于承担外链准确稳定完整保证
def paragraph_23827 : Clause :=
  clause 23827 "10.8.6" "793e89df43caf68d" [
    express .group .disclaimer .user [.«外链准确稳定完整保证»]
      { required := [.«高德关联方及许可人»] }] (sources := [23547])

-- 建议 · 双方对应的效果为口头书面建议不构成额外保证
def paragraph_23863 : Clause :=
  clause 23863 "10.9" "903bb8ff43d4081f" [
    express .parties .effect .provider [.«口头书面建议不构成额外保证»]]

-- 渠道 · 平台可任选网站公告账号消息所留或公开联系方式电话短信信件等送达
def paragraph_23927 : Clause :=
  clause 23927 "11.1" "bdd3e12404647d9a" [
    express .provider .permission .user [.«任选网站公告账号消息所留或公开联系方式电话短信信件等送达»]]

-- 同意 · 使用开放平台服务时，平台可自行或委托经开发者账号电话邮件联系地址等发协议产品变更促销等
def paragraph_24064 : Clause :=
  clause 24064 "11.2" "809e9fd962bbf590" [
    express .provider .permission .user [.«自行或委托经开发者账号电话邮件联系地址等发协议产品变更促销等»]
      { required := [.«使用开放平台服务»] }]

-- 送达 · 网站公告时，平台对应的效果为公告发布日送达
def paragraph_24252 : Clause :=
  clause 24252 "11.3" "1b6495ea27a93380" [
    express .provider .effect .user [.«公告发布日送达»] { required := [.«网站公告»] },
    express .provider .effect .user [.«进入开发者账号时送达»] { required := [.«账号消息»] },
    express .provider .effect .user [.«进入指定邮件系统时送达»] { required := [.«电子邮件»] },
    express .provider .effect .user [.«寄出后第三工作日送达»] { required := [.«专人或特快»] },
    express .provider .effect .user [.«寄出后第七工作日送达»] { required := [.«挂号信»] },
    express .provider .priority .user [.«取最早送达日»]
      { required := [.«多渠道通知»] }
      (takesPriority := ["各渠道较晚送达日"]),
    express .user .duty .provider [.«查各渠道通知经常查看网站及账号»]] (needs := ["各渠道较晚送达日"])

-- 更新 · 联系资料变更时，用户应及时在平台更新联系方式
def paragraph_24547 : Clause :=
  clause 24547 "11.4" "6e4112374a8ebe4e" [
    express .user .duty .provider [.«及时在平台更新联系方式»] { required := [.«联系资料变更»] },
    express .user .liability .provider [.«自负未收通知或原联系人投诉责任»] { required := [.«未及时变更致后果»] }]

-- 退订 · 个人开发者且不再使用平台服务且不同意接收短信邮件时，用户应短信邮件退订或书面明确告知
def paragraph_24642 : Clause :=
  clause 24642 "11.5" "f71f1fd605da738b" [
    express .user .duty .provider [.«短信邮件退订或书面明确告知»]
      { required := [.«个人开发者», .«不再使用平台服务», .«不同意接收短信邮件»] }]

-- 期限 · 双方对应的效果为同意或使用较早日起生效持续至依约终止
def paragraph_24725 : Clause :=
  clause 24725 "12.1" "ce8e1e51ceb4659d" [
    express .parties .effect .provider [.«同意或使用较早日起生效持续至依约终止»]]

-- 停供 · 高德终止提供全部服务时，双方对应的效果为协议终止
def paragraph_24794 : Clause :=
  clause 24794 "12.1.1" "ad9242e20e2b117c" [
    express .parties .effect .provider [.«协议终止»]
      { required := [.«高德终止提供全部服务»] }] (sources := [24725])

-- 法定 · 法规等不可抗力致终止提供时，双方对应的效果为协议终止
def paragraph_24830 : Clause :=
  clause 24830 "12.1.2" "3a2736487affa17f" [
    express .parties .effect .provider [.«协议终止»]
      { required := [.«法规等不可抗力致终止提供»] }] (sources := [24725])

-- 资格 · 注册认证虚假或实名无效或丧失民事权利或行为能力或丧失法律授权时，双方对应的效果为协议终止
def paragraph_24874 : Clause :=
  clause 24874 "12.1.3" "494cea4eb24ad15c" [
    express .parties .effect .provider [.«协议终止»]
      { alternatives := [.«注册认证虚假», .«实名无效», .«丧失民事权利或行为能力», .«丧失法律授权»] }] (sources := [24725])

-- 其他 · 其他约定终止原因时，双方对应的效果为协议终止
def paragraph_24929 : Clause :=
  clause 24929 "12.1.4" "3db3680378a65074" [
    express .parties .effect .provider [.«协议终止»] { required := [.«其他约定终止原因»] }] (sources := [24725])

-- 单方 · 排除双方另约时，双方有权无须理由单方终止协议
def paragraph_24950 : Clause :=
  clause 24950 "12.2" "107f7f3ddfff7e77" [
    express .parties .power .provider [.«无须理由单方终止协议»] { excluded := [.«双方另约»] },
    express .user .duty .provider [.«先移除服务并从应用服务器等删除全部取得内容数据标识»]
      { alternatives := [.«用户单方终止服务», .«用户单方终止协议»] }]

-- 效力 · 协议终止时，用户对应的效果为依约取得权利许可同时终止
def paragraph_25071 : Clause :=
  clause 25071 "12.3" "f0ff3b109712a22e" [
    express .user .effect .provider [.«依约取得权利许可同时终止»] { required := [.«协议终止»] },
    express .user .ban .provider [.«继续使用服务内容数据标识»] { required := [.«协议终止»] }]

-- 存续 · 协议终止时，双方对应的效果为知识产权保密隐私赔偿违约免责限责适法争议继续有效
def paragraph_25146 : Clause :=
  clause 25146 "12.4" "7762843657b95504" [
    express .parties .effect .provider [.«知识产权保密隐私赔偿违约免责限责适法争议继续有效»] { required := [.«协议终止»] }]

-- 责任 · 协议终止，排除法规明确高德担责时，平台声明免于承担因终止对用户第三方责任
def paragraph_25225 : Clause :=
  clause 25225 "12.5" "bfc0b5232644db46" [
    express .provider .disclaimer .user [.«因终止对用户第三方责任»]
      { required := [.«协议终止»],
        excluded := [.«法规明确高德担责»] }]

-- 法律 · 双方对应的效果为服务使用签订效力履行终止争议等适用大陆法排冲突
def paragraph_25288 : Clause :=
  clause 25288 "13.1" "326e5c8b3d57b832" [
    express .parties .effect .provider [.«服务使用签订效力履行终止争议等适用大陆法排冲突»]]

-- 争议 · 双方争议时，双方尽力友好协商
def paragraph_25367 : Clause :=
  clause 25367 "13.2" "61f017692bf57422" [
    express .parties .effort .provider [.«友好协商»] { required := [.«双方争议»] },
    express .parties .duty .provider [.«向被告住所或合同履行地法院诉讼»] { required := [.«九十日内协商不成»] }]

-- 地域 · 平台对应的效果为原则大陆开发者及服务器仅供大陆最终用户
def paragraph_25455 : Clause :=
  clause 25455 "14.1" "f952fcd6e6c4f6b3" [
    express .provider .effect .user [.«原则大陆开发者及服务器仅供大陆最终用户»],
    express .user .duty .provider [.«书面通知详情»]
      { alternatives := [.«开发者在大陆外», .«服务器在大陆外», .«面向大陆外最终用户», .«适用中国以外法律»] },
    express .provider .power .user [.«决定是否提供服务»]
      { alternatives := [.«开发者在大陆外», .«服务器在大陆外», .«面向大陆外最终用户», .«适用中国以外法律»] },
    express .user .liability .provider [.«自负责任后果赔高德全部损失»] { required := [.«未通知或隐瞒致违法»] },
    express .user .liability .provider [.«自担风险后果责任并赔损»]
      { required := [.«在大陆外使用平台服务»],
        excluded := [.«高德事先书面许可»] }]

-- 特例 · 自己或关联方具指定测绘资质或自己或关联方经营地图导航交通数据服务时，用户不得直接间接经平台申请或购买
def paragraph_25785 : Clause :=
  clause 25785 "14.2" "3c5670f1cd5f7be5" [
    express .user .ban .provider [.«直接间接经平台申请或购买»]
      { alternatives := [.«自己或关联方具指定测绘资质», .«自己或关联方经营地图导航交通数据服务»] },
    express .provider .power .user [.«终止相应服务并退还相应费用»]
      { required := [.«已经平台申请或购买»],
        alternatives := [.«自己或关联方具指定测绘资质», .«自己或关联方经营地图导航交通数据服务»] },
    express .user .duty .provider [.«线下联系另商许可»] { required := [.«上述主体有服务需求»] },
    express .parties .duty .provider [.«达成一致签线下服务协议»]
      { required := [.«上述主体协商一致»] }]
    (needs := ["线下服务协议"])

-- 监督 · 平台应遵自愿平等公平诚信尊重合作方自主权
def paragraph_25990 : Clause :=
  clause 25990 "14.3" "634db3d69aed007b" [
    express .provider .duty .user [.«遵自愿平等公平诚信尊重合作方自主权»],
    express .user .permission .provider [.«监督邮箱反映»] { required := [.«员工违反合作原则»] },
    express .provider .duty .user [.«保密客观调查处理»] { required := [.«收到相关反映»] }]

-- 语言 · 双方对应的效果为标题仅方便参阅且两种API协议名称同指本协议、英译仅供理解关系按中文确定
def paragraph_26132 : Clause :=
  clause 26132 "14.4" "03248caa961938ed" [
    express .parties .effect .provider [.«标题仅方便参阅且两种API协议名称同指本协议», .«英译仅供理解关系按中文确定»],
    express .provider .priority .user [.«中文版优先»]
      { required := [.«中译英版本冲突»] }
      (takesPriority := ["本协议的英文翻译"])]
    (needs := ["本协议的英文翻译"])

-- 边界 · 双方对应的效果为除法规协议明确外不另授其他权利义务
def paragraph_26296 : Clause :=
  clause 26296 "14.5" "15bc95e8c0a2095d" [
    express .parties .effect .provider [.«除法规协议明确外不另授其他权利义务»]]

-- 分割 · 条款废止无效不可执行时，双方对应的效果为问题条款可分其余仍有效
def paragraph_26353 : Clause :=
  clause 26353 "14.6" "d51a10b9c2318e2c" [
    express .parties .effect .provider [.«问题条款可分其余仍有效»] { required := [.«条款废止无效不可执行»] }]

-- 转让 · 合并分立经营调整等时，平台有权向关联方或指定方转让全部部分权义
def paragraph_26423 : Clause :=
  clause 26423 "14.7" "977c98d61af92550" [
    express .provider .power .user [.«向关联方或指定方转让全部部分权义»] { required := [.«合并分立经营调整等»] },
    express .provider .duty .user [.«提前通知»] { required := [.«转让权义»] },
    express .provider .effort .user [.«避免服务受不利影响»] { required := [.«转让权义»] },
    express .user .permission .provider [.«收通知后七日内提异议»] { required := [.«发生转让»] },
    express .user .ban .provider [.«转让全部或部分协议含给关联方»] { excluded := [.«高德事先书面同意»] }]

-- 企业 · 企业控制权变更时，第三方对应的效果为承继方自动受约束
def paragraph_26598 : Clause :=
  clause 26598 "14.8" "2747e416be29488a" [
    express .external .effect .provider [.«承继方自动受约束»] { required := [.«企业控制权变更»] }]

-- 联系 · 用户可工单或电话提意见建议
def paragraph_26658 : Clause :=
  clause 26658 "14.9" "48fbb991414e83d5" [
    express .user .permission .provider [.«工单或电话提意见建议»]]

-- 弃权 · 双方对应的效果为未及时行权不弃权不妨未来行使、放弃一次不及其他或以后同类违约
def paragraph_26721 : Clause :=
  clause 26721 "14.10" "1646557cf421d32f" [
    express .parties .effect .provider [.«未及时行权不弃权不妨未来行使», .«放弃一次不及其他或以后同类违约»]]

-- 廉洁 · 双方应守反贿赂反腐规则公约、保证自身及关联人员未曾且不会不当输送利益
def paragraph_26823 : Clause :=
  clause 26823 "14.11" "d552bafb7aef9fe4" [
    express .parties .duty .provider [.«守反贿赂反腐规则公约», .«保证自身及关联人员未曾且不会不当输送利益»],
    express .parties .ban .provider [.«任何贿赂腐败»]]

-- 关系 · 双方对应的效果为独立缔约无合伙合资代理雇佣
def paragraph_27038 : Clause :=
  clause 27038 "14.12" "f56d8092867654b5" [
    express .parties .effect .provider [.«独立缔约无合伙合资代理雇佣»]]

-- 日数 · 排除另有说明时，双方对应的效果为日天均为自然日
def paragraph_27077 : Clause :=
  clause 27077 "14.13" "3c6cfb112b85c545" [
    express .parties .effect .provider [.«日天均为自然日»] { excluded := [.«另有说明»] }]

def agreement : Agreement where
  version := "alibaba-amap-openplatform-cn-e3fee4ead2378fe4"
  operator := "北京高德图强科技有限公司、高德软件有限公司及其他提供或销售服务的关联公司"
  clauses := [
    paragraph_2200, paragraph_2593, paragraph_2727, paragraph_2863,
    paragraph_2962, paragraph_3239, paragraph_3577, paragraph_3842,
    paragraph_4289, paragraph_4380, paragraph_4571, paragraph_4609,
    paragraph_4652, paragraph_4740, paragraph_4802, paragraph_5004,
    paragraph_5038, paragraph_5173, paragraph_5323, paragraph_5357,
    paragraph_5496, paragraph_5540, paragraph_5981, paragraph_6146,
    paragraph_6329, paragraph_6516, paragraph_6898, paragraph_7024,
    paragraph_7103, paragraph_7200, paragraph_7309, paragraph_7601,
    paragraph_7802, paragraph_7854, paragraph_7956, paragraph_8146,
    paragraph_8180, paragraph_8405, paragraph_8542, paragraph_8590,
    paragraph_8680, paragraph_8734, paragraph_9179, paragraph_9376,
    paragraph_9582, paragraph_9660, paragraph_9703, paragraph_9845,
    paragraph_9941, paragraph_10134, paragraph_10174, paragraph_10210,
    paragraph_10484, paragraph_10519, paragraph_10562, paragraph_10606,
    paragraph_10655, paragraph_11196, paragraph_11218, paragraph_11255,
    paragraph_11274, paragraph_11302, paragraph_11330, paragraph_11358,
    paragraph_11393, paragraph_11420, paragraph_11475, paragraph_11508,
    paragraph_11550, paragraph_11586, paragraph_11644, paragraph_11746,
    paragraph_11878, paragraph_12093, paragraph_12154, paragraph_12199,
    paragraph_12280, paragraph_12391, paragraph_12432, paragraph_12467,
    paragraph_12506, paragraph_12563, paragraph_12631, paragraph_12686,
    paragraph_12738, paragraph_12817, paragraph_12880, paragraph_13116,
    paragraph_13464, paragraph_13753, paragraph_13865, paragraph_14095,
    paragraph_14249, paragraph_14339, paragraph_14403, paragraph_14505,
    paragraph_14621, paragraph_14858, paragraph_15085, paragraph_15383,
    paragraph_15576, paragraph_15803, paragraph_15907, paragraph_15943,
    paragraph_15984, paragraph_16041, paragraph_16084, paragraph_16116,
    paragraph_16241, paragraph_16353, paragraph_16598, paragraph_16802,
    paragraph_16870, paragraph_17057, paragraph_17219, paragraph_17361,
    paragraph_17668, paragraph_17716, paragraph_17740, paragraph_17840,
    paragraph_17873, paragraph_17931, paragraph_17998, paragraph_18037,
    paragraph_18125, paragraph_18171, paragraph_18254, paragraph_18383,
    paragraph_18447, paragraph_18586, paragraph_18613, paragraph_18633,
    paragraph_18662, paragraph_19316, paragraph_19657, paragraph_19770,
    paragraph_19897, paragraph_20006, paragraph_20089, paragraph_20181,
    paragraph_20401, paragraph_20520, paragraph_20544, paragraph_20584,
    paragraph_20848, paragraph_20946, paragraph_21051, paragraph_21301,
    paragraph_21618, paragraph_22110, paragraph_22366, paragraph_22600,
    paragraph_22815, paragraph_23033, paragraph_23224, paragraph_23242,
    paragraph_23302, paragraph_23389, paragraph_23465, paragraph_23484,
    paragraph_23547, paragraph_23660, paragraph_23687, paragraph_23725,
    paragraph_23757, paragraph_23797, paragraph_23827, paragraph_23863,
    paragraph_23927, paragraph_24064, paragraph_24252, paragraph_24547,
    paragraph_24642, paragraph_24725, paragraph_24794, paragraph_24830,
    paragraph_24874, paragraph_24929, paragraph_24950, paragraph_25071,
    paragraph_25146, paragraph_25225, paragraph_25288, paragraph_25367,
    paragraph_25455, paragraph_25785, paragraph_25990, paragraph_26132,
    paragraph_26296, paragraph_26353, paragraph_26423, paragraph_26598,
    paragraph_26658, paragraph_26721, paragraph_26823, paragraph_27038,
    paragraph_27077]

end Lean4Terms.Corporations.Alibaba.Amap.CN.OpenPlatform.Updated20251203He3fee4ea
