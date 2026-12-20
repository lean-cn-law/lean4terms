import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17

open Lean4Terms.Agreements

-- 范围 · 平台对应的效果为覆盖软件网站车载和开放平台等、可提供内容依版本设备而异
def paragraph_69 : Clause :=
  clause 69 "1.1" "c4a293bae55ba959" [
    express .provider .effect .user [.«覆盖软件网站车载和开放平台等», .«可提供内容依版本设备而异»],
    express .parties .effect .provider [.«相应服务功能和个人信息条款不适用»] { required := [.«设备或版本未提供功能»] },
    express .parties .effect .provider [.«本版不适用改按境外版»] { required := [.«境外用户含港澳台»] },
    express .user .duty .provider [.«使用前审慎阅读理解本条款基本隐私和已开通功能附加条款并重点阅读重要限制»]]
    (needs := ["高德服务条款境外版@AGO", "高德地图基本功能隐私政策@AGP", "信息服务用户服务条款@AGI", "高德门票用户服务条款@AGT", "其他功能附加条款"])

-- 接受 · 有疑问时，用户可通过客服询问
def paragraph_564 : Clause :=
  clause 564 "1.2" "c9310ed5d2b8e340" [
    express .user .permission .provider [.«通过客服询问»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«经客服咨询»] },
    express .user .effect .provider [.«视为理解同意且具约束力»] { required := [.«开始使用»] }]

-- 能力 · 用户应保证有权有能力同意履行
def paragraph_677 : Clause :=
  clause 677 "1.3" "60e8b64519fda4e4" [
    express .user .duty .provider [.«保证有权有能力同意履行»],
    express .user .duty .provider [.«声明充分授权»] { required := [.«代表雇主或客户同意»] },
    express .user .duty .provider [.«确保获授权者同意»] { required := [.«代表雇主或客户»], excluded := [.«充分授权»] }]

-- 监护 · 未成年人应经监护人详阅同意后才使用或提供信息
def paragraph_792 : Clause :=
  clause 792 "1.4" "6ebb000e47b98f52" [
    express .minor .duty .provider [.«经监护人详阅同意后才使用或提供信息»],
    express .minor .liability .provider [.«与监护人承担全部后果»] { required := [.«违法或违反高德服务协议使用»] },
    express .guardian .liability .provider [.«与未成年人承担全部后果»] { required := [.«未成年人违法或违反高德服务协议使用»] }]

-- 修改 · 平台有权修订协议
def paragraph_915 : Clause :=
  clause 915 "1.5" "294daa678ea86e9e" [
    express .provider .power .user [.«修订协议»],
    express .provider .noDuty .user [.«单独事先通知»] { required := [.«修订本条款»] },
    express .provider .duty .user [.«通过产品服务或网站公布修订»] { required := [.«修订本条款»] },
    express .parties .effect .provider [.«修订有溯及力»] { required := [.«修订本条款»] },
    express .user .effect .provider [.«视为同意修订»] { required := [.«公布修订后继续使用»] }]

-- 解决 · 双方对应的效果为执行解释争议适用中国法并排除冲突法
def paragraph_1046 : Clause :=
  clause 1046 "1.6" "a044dfc1840b35d1" [
    express .parties .effect .provider [.«执行解释争议适用中国法并排除冲突法»],
    express .parties .duty .provider [.«友好协商»] { required := [.«使用条款或执行争议»] },
    express .parties .duty .provider [.«提交被告住所地法院»] { required := [.«使用条款或执行争议», .«协商不成»] }]

-- 信息 · 使用产品服务时，平台对应的效果为按需收集使用位置设备及部分功能身份联系方式交易信息
def paragraph_1175 : Clause :=
  clause 1175 "2.1" "d893c355f3b130f8" [
    express .provider .effect .user [.«按需收集使用位置设备及部分功能身份联系方式交易信息»] { required := [.«使用产品服务»] },
    express .user .duty .provider [.«细阅基本隐私政策并同意后使用»]] (needs := ["高德地图基本功能隐私政策@AGP"])

-- 出行 · 用户不得边驾驶上下公交或步行边操作
def paragraph_1294 : Clause :=
  clause 1294 "2.2" "a9b8600d23ff10d8" [
    express .user .ban .provider [.«边驾驶上下公交或步行边操作»],
    express .user .duty .provider [.«确保安全后使用»]]

-- 误差 · 平台尽力持续快速更新地图数据
def paragraph_1366 : Clause :=
  clause 1366 "2.3" "1424345aa6f32a20" [
    express .provider .effort .user [.«持续快速更新地图数据»],
    express .provider .disclaimer .user [.«准确及时完整保证»],
    express .provider .effect .user [.«查询规划导航限行交通标识路况仅参考», .«车道级导航支持依设备版本路段且不能定位具体车道»],
    express .user .ban .provider [.«以导航等为唯一出行依据»],
    express .user .duty .provider [.«以实际交通道路车辆为准遵守法规尽安全义务»],
    express .provider .disclaimer .user [.«用户不按路况及规则导致事故处罚损失»]
      { required := [.«用户不按路况及规则导致事故处罚损失»],
        excluded := [.«法律法规明确高德担责»] }]

-- 流量 · 使用联网功能产生流量费时，第三方对应的效果为电信商收费
def paragraph_1800 : Clause :=
  clause 1800 "2.4" "9b7b966399a3020a" [
    express .external .effect .provider [.«电信商收费»] { required := [.«使用联网功能产生流量费»] },
    express .user .advice .provider [.«咨询电信商收费»]]

-- 离线 · 使用离线导航时，用户对应的效果为部分在线功能不可用
def paragraph_1877 : Clause :=
  clause 1877 "2.5" "a6920b66b0df0839" [
    express .user .effect .provider [.«部分在线功能不可用»] { required := [.«使用离线导航»] },
    express .user .advice .provider [.«依需选择»]]

-- 安全 · 平台尽力适当保护个人信息安全可控
def paragraph_1943 : Clause :=
  clause 1943 "3.1" "b9da65806ede6e85" [
    express .provider .effort .user [.«适当保护个人信息安全可控»]]

-- 阅读 · 用户应充分阅读了解同意基本功能隐私政策后使用
def paragraph_1992 : Clause :=
  clause 1992 "3.2" "4a1c001531a84e33" [
    express .user .duty .provider [.«充分阅读了解同意基本功能隐私政策后使用»]] (needs := ["高德地图基本功能隐私政策@AGP"])

-- 授权 · 使用产品服务时，用户对应的效果为信赖处理方式且同意各协议信息收集使用条款
def paragraph_2072 : Clause :=
  clause 2072 "3.3" "ea684c8449ce35af" [
    express .user .effect .provider [.«信赖处理方式且同意各协议信息收集使用条款»]
      { required := [.«使用产品服务»] }]
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 联系 · 平台可能通过所留联系方式发送通知验证调研争议活动促销广告等或致电
def paragraph_2153 : Clause :=
  clause 2153 "4.1" "85a2eb302741e51b" [
    express .provider .possibility .user [.«通过所留联系方式发送通知验证调研争议活动促销广告等或致电»]]

-- 退订 · 不再同意接收消息或来电时，用户应退订短信邮件或书面明确通知
def paragraph_2267 : Clause :=
  clause 2267 "4.2" "8eff9f670b3622f7" [
    express .user .duty .provider [.«退订短信邮件或书面明确通知»] { required := [.«不再同意接收消息或来电»] },
    express .user .power .provider [.«经隐私管理取消商业信息授权»] { required := [.«不愿接收商业信息»] }]

-- 设备 · 平台对应的效果为高德及关联公司开发运营且限实际支持设备
def paragraph_2401 : Clause :=
  clause 2401 "5.1" "b325cf9cfa75f861" [
    express .provider .effect .user [.«高德及关联公司开发运营且限实际支持设备»],
    express .user .advice .provider [.«按产品选择正确设备»]]

-- 服务 · 平台可能免费或付费提供地图导航车主用车等位置服务
def paragraph_2539 : Clause :=
  clause 2539 "5.2" "267e937496889e8c" [
    express .provider .possibility .user [.«免费或付费提供地图导航车主用车等位置服务»],
    express .provider .effect .user [.«按实际现状提供»],
    express .provider .power .user [.«决定功能内容形式», .«增改中断停止产品服务或功能», .«决定部分功能免费或收费»]]

-- 更新 · 平台有权发布后续版本并要求使用最新版
def paragraph_2742 : Clause :=
  clause 2742 "5.3" "f89a26a912d78836" [
    express .provider .power .user [.«发布后续版本并要求使用最新版»],
    express .provider .noDuty .user [.«承诺升级更新»],
    express .parties .effect .provider [.«升级更新版本适用本条款»] { excluded := [.«另有明确规定»] }]

-- 旧版 · 新版发布时，平台可能旧版无法使用
def paragraph_2849 : Clause :=
  clause 2849 "5.4" "48609ea5a385f85b" [
    express .provider .possibility .user [.«旧版无法使用»] { required := [.«新版发布»] },
    express .provider .disclaimer .user [.«保证旧版持续及相应客服»],
    express .user .advice .provider [.«随时核对下载最新版»]]

-- 内容 · 平台对应的效果为相关内容含自创及获第三方许可的地图交通地址商家语音等
def paragraph_2921 : Clause :=
  clause 2921 "5.5" "19773bee0dd63a1f" [
    express .provider .effect .user [.«相关内容含自创及获第三方许可的地图交通地址商家语音等»]]

-- 许可 · 商用禁令与另签书面协议或事先书面许可分读，不推定新许可具体范围
def paragraph_3034 : Clause :=
  clause 3034 "5.6" "620475fee7df0aab" [
    express .user .permission .provider [.«依约配合特定设备取得个人可撤销非独占许可»] { required := [.«遵守条款»] },
    express .user .ban .provider [.«转让或转授权使用许可»],
    express .user .permission .provider [.«个人学习研究欣赏生活娱乐使用高德AI»],
    express .user .ban .provider [.«为商业目的使用并直接间接获益»] (ways := [.direct, .allow]) (reading := .literalBan),
    express .user .ban .provider [.«为商业目的使用并直接间接获益»]
      { excluded := [.«另签书面协议», .«事先获高德书面许可»] } (ways := [.direct, .allow]) (reading := .writtenException),
    express .user .duty .provider [.«另签书面协议或事先获书面许可»]
      { required := [.«有商业运营需要»] }]
    (needs := ["另签协议或书面许可"])

-- 获取 · 用户可预装授权第三方下载等获取或访问官网
def paragraph_3254 : Clause :=
  clause 3254 "5.7" "d3baba0637caae07" [
    express .user .permission .provider [.«预装授权第三方下载等获取或访问官网»],
    express .provider .disclaimer .user [.«正常使用保证及损失责任»] { excluded := [.«高德或其授权第三方来源»] }]

-- 数据 · 使用地图数据时，用户应经指定入口下载并正确安装
def paragraph_3356 : Clause :=
  clause 3356 "5.8" "fffda58c3d912cd2" [
    express .user .duty .provider [.«经指定入口下载并正确安装»] { required := [.«使用地图数据»] },
    express .provider .possibility .user [.«要求先付费再下载»],
    express .user .permission .provider [.«结合高德产品服务使用所下载地图数据»],
    express .user .ban .provider [.«单独存储使用或提供第三方地图数据»],
    express .user .advice .provider [.«及时经客服或产品反馈»] { alternatives := [.«发现地图错误不足», .«发现事故拥堵管制等»] }]

-- 成本 · 使用高德产品服务时，用户承担的责任为自负设备与联网交通燃油等费用
def paragraph_3527 : Clause :=
  clause 3527 "5.9" "2323b56573cce15f" [
    express .user .liability .provider [.«自负设备与联网交通燃油等费用»] { required := [.«使用高德产品服务»] }]

-- 保留 · 平台对应的效果为未明示权利均保留且无默示授予
def paragraph_3658 : Clause :=
  clause 3658 "5.10" "a086b225023cf39a" [
    express .provider .effect .user [.«未明示权利均保留且无默示授予»],
    express .user .duty .provider [.«另签书面协议或事先获书面许可»] { required := [.«使用其他权利»] }]

-- 设备 · 用户应保证合法拥有或使用设备
def paragraph_3757 : Clause :=
  clause 3757 "6.1" "5e9aae6aa51c8f0a" [
    express .user .duty .provider [.«保证合法拥有或使用设备»],
    express .user .duty .provider [.«立即停用并归还设备»] { excluded := [.«合法拥有或使用设备»] }]

-- 改装 · 刷机拆卸改装设备时，用户可能功能或服务无法使用
def paragraph_3827 : Clause :=
  clause 3827 "6.2" "c6220fe75af727e5" [
    express .user .possibility .provider [.«功能或服务无法使用»] { required := [.«刷机拆卸改装设备»] },
    express .user .liability .provider [.«自担改装风险»] { required := [.«刷机拆卸改装设备»] },
    express .provider .disclaimer .user [.«改装风险责任»]
      { required := [.«刷机拆卸改装设备»],
        excluded := [.«法律法规明确高德担责»] }]

-- 让与 · 排除高德明确书面许可时，用户不得转让许可或设置担保权益或转让使用权任一部分
def paragraph_3932 : Clause :=
  clause 3932 "6.3" "88837f8455b6ee23" [
    express .user .ban .provider [.«转让许可或设置担保权益或转让使用权任一部分»] { excluded := [.«高德明确书面许可»] }]

-- 交付 · 赠借租转卖设备时，用户应充分告知高德产品存在及条款、交付前自行删除使用记录
def paragraph_4024 : Clause :=
  clause 4024 "6.4" "c1ddd1d9b8803331" [
    express .user .duty .provider [.«充分告知高德产品存在及条款», .«交付前自行删除使用记录»] { required := [.«赠借租转卖设备»] },
    express .user .duty .provider [.«交付前登出账号»] { required := [.«赠借租转卖设备», .«有高德账号»] },
    express .user .liability .provider [.«自负相关泄露事故等责任»] { required := [.«设备交付未履前述义务致损»] }]

-- 定位 · 为定位提供服务时，平台可能接收卫星基站及无线热点等位置数据
def paragraph_4169 : Clause :=
  clause 4169 "6.5" "778ca81ec418709c" [
    express .provider .possibility .user [.«接收卫星基站及无线热点等位置数据»] { required := [.«为定位提供服务»] },
    express .provider .possibility .user [.«无法定位或位置不准不全»] { required := [.«信号网络或其他客观技术原因»] },
    express .user .ban .provider [.«完全依赖定位», .«向陌生人分享位置»],
    express .provider .effect .user [.«按需接收相应个人信息»] { required := [.«使用某些功能»] }]

-- 遵守 · 使用高德产品服务时，用户应遵守适用法规政策命令及公序良俗
def paragraph_4440 : Clause :=
  clause 4440 "6.6" "fba6b615bc3cc34b" [
    express .user .duty .provider [.«遵守适用法规政策命令及公序良俗»] { required := [.«使用高德产品服务»] }]

-- 秩序 · 用户不得利用服务危害国家民族或公共秩序、利用服务煽动歧视破坏宗教政策宣扬邪教迷信等、利用服务散谣侮辱诽谤传播淫暴恐怖教唆犯罪
def paragraph_4559 : Clause :=
  clause 4559 "6.6.1" "c4274cc0c3aa7a1b" [
    express .user .ban .provider [.«利用服务危害国家民族或公共秩序», .«利用服务煽动歧视破坏宗教政策宣扬邪教迷信等», .«利用服务散谣侮辱诽谤传播淫暴恐怖教唆犯罪»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 非法 · 用户不得宣扬或说明非法行为或鼓吹伤害他人
def paragraph_4733 : Clause :=
  clause 4733 "6.6.2" "e8273af35fc6d4c2" [
    express .user .ban .provider [.«宣扬或说明非法行为或鼓吹伤害他人»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 侵权 · 用户不得利用服务侵害人身财产名誉肖像知识产权商业秘密等
def paragraph_4782 : Clause :=
  clause 4782 "6.6.3" "d80d6653b739a4dd" [
    express .user .ban .provider [.«利用服务侵害人身财产名誉肖像知识产权商业秘密等»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 传播 · 用户不得上载张贴发布传送传播存储广告垃圾恶意代码或违法信息
def paragraph_4836 : Clause :=
  clause 4836 "6.6.4" "c3ac25cb837fb596" [
    express .user .ban .provider [.«上载张贴发布传送传播存储广告垃圾恶意代码或违法信息»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 欺诈 · 用户不得制作发布传播窃取账号财产信息的服务、跟踪监视骚扰贬低恐吓诈骗伤害或诱导站外诈骗
def paragraph_4918 : Clause :=
  clause 4918 "6.6.5" "38eab1be1e258caf" [
    express .user .ban .provider [.«制作发布传播窃取账号财产信息的服务», .«跟踪监视骚扰贬低恐吓诈骗伤害或诱导站外诈骗»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 他人 · 用于法规或条款禁止活动时，用户不得收集存储其他用户个人数据
def paragraph_5031 : Clause :=
  clause 5031 "6.6.6" "fe25fdc7e7ed51a0" [
    express .user .ban .provider [.«收集存储其他用户个人数据»]
      { required := [.«用于法规或条款禁止活动»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 网络 · 用户不得可能不利通信网络运转的行为
def paragraph_5082 : Clause :=
  clause 5082 "6.6.7" "cd178f5d08547040" [
    express .user .ban .provider [.«可能不利通信网络运转的行为»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 其他 · 用户不得非法方式目的或不依条款使用
def paragraph_5129 : Clause :=
  clause 5129 "6.6.8" "b9ee15a634ec84c5" [
    express .user .ban .provider [.«非法方式目的或不依条款使用»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4440])

-- 限定 · 用户应仅按条款允许方式使用
def paragraph_5180 : Clause :=
  clause 5180 "6.7" "521e2702810003a2" [
    express .user .duty .provider [.«仅按条款允许方式使用»]] (needs := ["另行书面协议", "附加条款"])

-- 改制 · 排除另签书面协议或附加条款明确许可时，用户不得修改复制发布传输公开展示播放翻译出版等、授权衍生转售逆向反编译或尝试提取源码原始数据
def paragraph_5282 : Clause :=
  clause 5282 "6.7.1" "9390834a6c86ed99" [
    express .user .ban .provider [.«修改复制发布传输公开展示播放翻译出版等», .«授权衍生转售逆向反编译或尝试提取源码原始数据»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 抓取 · 排除另签书面协议或附加条款明确许可时，用户不得爬取缓存检索索引等非正常获取产品服务数据、规避或尝试规避安全机制
def paragraph_5390 : Clause :=
  clause 5390 "6.7.2" "9e1a56c95d3735e9" [
    express .user .ban .provider [.«爬取缓存检索索引等非正常获取产品服务数据», .«规避或尝试规避安全机制»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 展示 · 排除另签书面协议或附加条款明确许可时，用户不得单独使用展示相关内容或结合第三方产品、销售拓展印截图或为转售整合为印刷核心
def paragraph_5566 : Clause :=
  clause 5566 "6.7.3" "a1d5ed6173c18f68" [
    express .user .ban .provider [.«单独使用展示相关内容或结合第三方产品», .«销售拓展印截图或为转售整合为印刷核心»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 外挂 · 排除另签书面协议或附加条款明确许可时，用户不得改动挂接或衍生利用产品数据及交互数据含插件等
def paragraph_5693 : Clause :=
  clause 5693 "6.7.4" "dfea614c2c419fbd" [
    express .user .ban .provider [.«改动挂接或衍生利用产品数据及交互数据含插件等»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 转让 · 排除另签书面协议或附加条款明确许可时，用户不得转让许可或设置担保权益
def paragraph_5823 : Clause :=
  clause 5823 "6.7.5" "4b6c90bb2ac34af1" [
    express .user .ban .provider [.«转让许可或设置担保权益»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 收费 · 排除另签书面协议或附加条款明确许可时，用户不得收费或其他获利提供产品服务
def paragraph_5872 : Clause :=
  clause 5872 "6.7.6" "e247291a12139bd2" [
    express .user .ban .provider [.«收费或其他获利提供产品服务»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 模型 · 排除另签书面协议或附加条款明确许可或高德书面同意时，用户不得将产品服务内容用于人工智能场景含模型算法训练
def paragraph_5916 : Clause :=
  clause 5916 "6.7.7" "a93d151e7d87628c" [
    express .user .ban .provider [.«将产品服务内容用于人工智能场景含模型算法训练»]
      { excluded := [.«另签书面协议», .«附加条款明确许可», .«高德书面同意»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 其他 · 排除另签书面协议或附加条款明确许可时，用户不得其他未明许行为
def paragraph_5988 : Clause :=
  clause 5988 "6.7.8" "3d6d9a38caecc4b3" [
    express .user .ban .provider [.«其他未明许行为»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5180])

-- 活动 · 参加高德活动时，用户应遵守法规本条款高德及活动规则与诚信
def paragraph_6010 : Clause :=
  clause 6010 "6.8" "2f519a5ef2f3f639" [
    express .user .duty .provider [.«遵守法规本条款高德及活动规则与诚信»]
      { required := [.«参加高德活动»] }]
    (needs := ["高德及活动规则"])

-- 客户端 · 参加高德活动时，用户不得下载使用非官方客户端
def paragraph_6079 : Clause :=
  clause 6079 "6.8.1" "249ab4928bc3ac24" [
    express .user .ban .provider [.«下载使用非官方客户端»] { required := [.«参加高德活动»] }] (sources := [6010])

-- 注册 · 参加高德活动时，用户不得用高危异常虚拟号码或第三方平台账号注册登录
def paragraph_6097 : Clause :=
  clause 6097 "6.8.2" "6435fab17537ff37" [
    express .user .ban .provider [.«用高危异常虚拟号码或第三方平台账号注册登录»]
      { required := [.«参加高德活动»] }] (sources := [6010])

-- 篡改 · 参加高德活动时，用户不得修改页面参数或设备数据
def paragraph_6146 : Clause :=
  clause 6146 "6.8.3" "96704592adf65f55" [
    express .user .ban .provider [.«修改页面参数或设备数据»] { required := [.«参加高德活动»] }] (sources := [6010])

-- 自动 · 参加高德活动时，用户不得以机器人等非人工方式参与
def paragraph_6166 : Clause :=
  clause 6166 "6.8.4" "e175973b5e78d790" [
    express .user .ban .provider [.«以机器人等非人工方式参与»] { required := [.«参加高德活动»] }] (sources := [6010])

-- 工具 · 参加高德活动时，用户不得用非法工具扫码下载安装登录参与领取提现赠转售活动收益
def paragraph_6208 : Clause :=
  clause 6208 "6.8.5" "4a05c6771c8117c5" [
    express .user .ban .provider [.«用非法工具扫码下载安装登录参与领取提现赠转售活动收益»]
      { required := [.«参加高德活动»] }] (sources := [6010])

-- 破坏 · 参加高德活动时，用户不得恶意扰乱产品服务秩序
def paragraph_6285 : Clause :=
  clause 6285 "6.8.6" "fcd2e943fed00e68" [
    express .user .ban .provider [.«恶意扰乱产品服务秩序»] { required := [.«参加高德活动»] }] (sources := [6010])

-- 干扰 · 参加高德活动时，用户不得以插件群控等干扰破坏修改产品活动
def paragraph_6309 : Clause :=
  clause 6309 "6.8.7" "cedcfe0d8bfa6782" [
    express .user .ban .provider [.«以插件群控等干扰破坏修改产品活动»]
      { required := [.«参加高德活动»] }] (sources := [6010])

-- 串通 · 参加高德活动时，用户不得串通或借机器作弊刷取收益等扰序
def paragraph_6361 : Clause :=
  clause 6361 "6.8.8" "de125bd25abd80b6" [
    express .user .ban .provider [.«串通或借机器作弊刷取收益等扰序»]
      { required := [.«参加高德活动»] }] (sources := [6010])

-- 多号 · 参加高德活动且认定同一用户时，用户不得注册持有使用控制多个账号
def paragraph_6404 : Clause :=
  clause 6404 "6.8.9" "bb22921316c668de" [
    express .user .ban .provider [.«注册持有使用控制多个账号»] { required := [.«参加高德活动», .«认定同一用户»] },
    express .provider .effect .user [.«属同一用户»]
      { required := [.«参加高德活动»],
        alternatives := [.«会员日志设备绑定等任一资料相同或相似», .«其他合理理由认为同一用户»] }] (sources := [6010])

-- 其他 · 参加高德活动时，用户不得其他有合理理由怀疑违信行为
def paragraph_6521 : Clause :=
  clause 6521 "6.8.10" "acbd9ef778724810" [
    express .user .ban .provider [.«其他有合理理由怀疑违信行为»] { required := [.«参加高德活动»] }] (sources := [6010])

-- 智能体 · 第三方智能体或自动化程序，排除提供者或关联公司事先明确书面许可时，第三方不得访问调用操作高德产品服务
def paragraph_6552 : Clause :=
  clause 6552 "6.9" "17a0d95291996a31" [
    express .external .ban .provider [.«访问调用操作高德产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«提供者或关联公司事先明确书面许可»] },
    express .external .ban .provider [.«访问调用操作高德产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«隐匿伪装身份或授权状态», .«规避校验或安全措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .external [.«采取必要技术限制风险处置并依法追偿»]
      { required := [.«漠视且违反第三方程序要求»] }]
    (needs := ["有关协议与规则"])

-- 问答 · 使用高德AI服务时，用户可个人不可转让非独占非商用输入及获输出
def paragraph_6913 : Clause :=
  clause 6913 "7.1" "cf55148faa7ea5b4" [
    express .user .permission .provider [.«个人不可转让非独占非商用输入及获输出»] { required := [.«使用高德AI服务»] },
    express .provider .power .user [.«撤销高德AI许可»] { required := [.«法定或约定事由»] },
    express .provider .effect .user [.«保留未明示权利并无不行使即放弃»],
    express .user .duty .provider [.«先获高德书面许可»] { required := [.«行使其他相关权利»] }]

-- 功能 · 平台对应的效果为小德语音卡片等经千问模型及显著标识提供问答推荐、支持语音文本行为输入及语音对话卡片输出
def paragraph_7094 : Clause :=
  clause 7094 "7.1.1" "3be6a71e0251df13" [
    express .provider .effect .user [.«小德语音卡片等经千问模型及显著标识提供问答推荐», .«支持语音文本行为输入及语音对话卡片输出»]] (sources := [6913])

-- 分析 · 平台对应的效果为为提高响应识别质量收集分析输入输出
def paragraph_7273 : Clause :=
  clause 7273 "7.1.2" "7560f36b9bf83e53" [
    express .provider .effect .user [.«为提高响应识别质量收集分析输入输出»],
    express .user .permission .provider [.«赞踩等反馈会话输出»]] (sources := [6913])

-- 范围 · 平台对应的效果为输入包括指示及既往浏览搜索导航收藏交易与授权记录等、输出含文字音频图片路线且两者属服务内容
def paragraph_7370 : Clause :=
  clause 7370 "7.1.3" "3fc84522e22cc9c4" [
    express .provider .effect .user [.«输入包括指示及既往浏览搜索导航收藏交易与授权记录等», .«输出含文字音频图片路线且两者属服务内容»]] (sources := [6913])

-- 推荐 · 平台对应的效果为依偏好预测或整体热点趋势经对话卡片输出
def paragraph_7535 : Clause :=
  clause 7535 "7.1.4" "4b12dd579054644f" [
    express .provider .effect .user [.«依偏好预测或整体热点趋势经对话卡片输出»],
    express .provider .effort .user [.«合理商业努力改进输出质量»]] (sources := [6913])

-- 复用 · 下列义务适用复制下载发布传播等输出使用
def paragraph_7678 : Clause :=
  clause 7678 "7.2" "f7aa30f28aab3830" [] (reason := "下列义务适用复制下载发布传播等输出使用")

-- 核查 · 复制下载发布传播等使用输出时，用户应核实真实准确避免传播虚假信息
def paragraph_7715 : Clause :=
  clause 7715 "7.2.1" "fccbb81c570715ea" [
    express .user .duty .provider [.«核实真实准确避免传播虚假信息»]
      { required := [.«复制下载发布传播等使用输出»] }] (sources := [7678])

-- 标明 · 复制下载发布传播等使用输出时，用户应显著标明输出由人工智能生成
def paragraph_7747 : Clause :=
  clause 7747 "7.2.2" "23e5abb3a1c20293" [
    express .user .duty .provider [.«显著标明输出由人工智能生成»]
      { required := [.«复制下载发布传播等使用输出»] }] (sources := [7678])

-- 避免 · 复制下载发布传播等使用输出时，用户应避免传播发布违反规范的输出
def paragraph_7788 : Clause :=
  clause 7788 "7.2.3" "eacc7c8943341bff" [
    express .user .duty .provider [.«避免传播发布违反规范的输出»]
      { required := [.«复制下载发布传播等使用输出»] }] (sources := [7678])

-- 安全 · 使用高德AI服务时，用户应积极承担信息安全义务
def paragraph_7818 : Clause :=
  clause 7818 "7.3" "77a5c1d7a145bdb8" [
    express .user .duty .provider [.«积极承担信息安全义务»] { required := [.«使用高德AI服务»] }]

-- 违法 · 使用高德AI服务时，用户不得通过输入诱导生成违法输出
def paragraph_7872 : Clause :=
  clause 7872 "7.3.1" "90f0b328f4fbf501" [
    express .user .ban .provider [.«通过输入诱导生成违法输出»]
      { required := [.«使用高德AI服务»] }] (sources := [7818])

-- 原则 · 使用高德AI服务时，用户不得诱导生成反对宪法基本原则内容
def paragraph_7906 : Clause :=
  clause 7906 "7.3.1(1)" "1c76102895c89104" [
    express .user .ban .provider [.«诱导生成反对宪法基本原则内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 安全 · 使用高德AI服务时，用户不得诱导危害国家安全泄密颠覆破坏统一等内容
def paragraph_7923 : Clause :=
  clause 7923 "7.3.1(2)" "5aa51ce9dc520f7b" [
    express .user .ban .provider [.«诱导危害国家安全泄密颠覆破坏统一等内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 荣誉 · 使用高德AI服务时，用户不得诱导损害国家荣誉利益内容
def paragraph_7964 : Clause :=
  clause 7964 "7.3.1(3)" "0f4e9dc0609e526a" [
    express .user .ban .provider [.«诱导损害国家荣誉利益内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 民族 · 使用高德AI服务时，用户不得诱导民族仇恨歧视破坏团结内容
def paragraph_7978 : Clause :=
  clause 7978 "7.3.1(4)" "343207330091fb6d" [
    express .user .ban .provider [.«诱导民族仇恨歧视破坏团结内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 英烈 · 使用高德AI服务时，用户不得诱导侮辱滥用英烈形象否定事迹粉饰侵略内容
def paragraph_8001 : Clause :=
  clause 8001 "7.3.1(5)" "4427fbfbd3d98b9d" [
    express .user .ban .provider [.«诱导侮辱滥用英烈形象否定事迹粉饰侵略内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 宗教 · 使用高德AI服务时，用户不得诱导破坏宗教政策宣扬邪教迷信内容
def paragraph_8034 : Clause :=
  clause 8034 "7.3.1(6)" "63e23366219a1e00" [
    express .user .ban .provider [.«诱导破坏宗教政策宣扬邪教迷信内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 谣言 · 使用高德AI服务时，用户不得诱导散谣虚假有害扰乱秩序稳定内容
def paragraph_8057 : Clause :=
  clause 8057 "7.3.1(7)" "74e2e60c145c197c" [
    express .user .ban .provider [.«诱导散谣虚假有害扰乱秩序稳定内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 暴恐 · 使用高德AI服务时，用户不得诱导淫秽赌博暴力恐怖极端教唆犯罪等内容
def paragraph_8087 : Clause :=
  clause 8087 "7.3.1(8)" "bb50a5cb3600cf3b" [
    express .user .ban .provider [.«诱导淫秽赌博暴力恐怖极端教唆犯罪等内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 集会 · 使用高德AI服务时，用户不得诱导煽动非法集会结社游行示威聚众扰序内容
def paragraph_8124 : Clause :=
  clause 8124 "7.3.1(9)" "0596c885ccb15d67" [
    express .user .ban .provider [.«诱导煽动非法集会结社游行示威聚众扰序内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 侵权 · 使用高德AI服务时，用户不得诱导诽谤泄私侵害名誉肖像知识产权等内容
def paragraph_8153 : Clause :=
  clause 8153 "7.3.1(10)" "f59b4d72cbce7173" [
    express .user .ban .provider [.«诱导诽谤泄私侵害名誉肖像知识产权等内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 国际 · 使用高德AI服务时，用户不得诱导破坏国际关系和平稳定内容
def paragraph_8198 : Clause :=
  clause 8198 "7.3.1(11)" "476ed25066e33ffe" [
    express .user .ban .provider [.«诱导破坏国际关系和平稳定内容»]
      { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 其他 · 使用高德AI服务时，用户不得诱导其他法规禁止内容
def paragraph_8218 : Clause :=
  clause 8218 "7.3.1(12)" "e7b76a68932d57f0" [
    express .user .ban .provider [.«诱导其他法规禁止内容»] { required := [.«使用高德AI服务»] }] (sources := [7872])

-- 不友善 · 使用高德AI服务时，用户不得通过输入诱导不友善对话
def paragraph_8243 : Clause :=
  clause 8243 "7.3.2" "27f2b3665bd038a9" [
    express .user .ban .provider [.«通过输入诱导不友善对话»] { required := [.«使用高德AI服务»] }] (sources := [7818])

-- 人身 · 使用高德AI服务时，用户不得诱导攻击辱骂
def paragraph_8274 : Clause :=
  clause 8274 "7.3.2(1)" "ca35758c385fbe89" [
    express .user .ban .provider [.«诱导攻击辱骂»] { required := [.«使用高德AI服务»] }] (sources := [8243])

-- 歧视 · 使用高德AI服务时，用户不得诱导诅咒歧视漠视生命尊严等针对列举群体言论
def paragraph_8288 : Clause :=
  clause 8288 "7.3.2(2)" "c569f948a48a14f9" [
    express .user .ban .provider [.«诱导诅咒歧视漠视生命尊严等针对列举群体言论»]
      { required := [.«使用高德AI服务»] }] (sources := [8243])

-- 威胁 · 使用高德AI服务时，用户不得诱导诅咒威胁恐吓
def paragraph_8372 : Clause :=
  clause 8372 "7.3.2(3)" "f216708c5584d6e5" [
    express .user .ban .provider [.«诱导诅咒威胁恐吓»] { required := [.«使用高德AI服务»] }] (sources := [8243])

-- 内容 · 使用高德AI服务时，用户不得诱导贬低他人创作的直接评论
def paragraph_8390 : Clause :=
  clause 8390 "7.3.2(4)" "483db99fe11f0f4d" [
    express .user .ban .provider [.«诱导贬低他人创作的直接评论»]
      { required := [.«使用高德AI服务»] }] (sources := [8243])

-- 粗俗 · 使用高德AI服务时，用户不得诱导针对他人的粗俗用语并冒犯
def paragraph_8415 : Clause :=
  clause 8415 "7.3.2(5)" "1c40a31c3224e650" [
    express .user .ban .provider [.«诱导针对他人的粗俗用语并冒犯»]
      { required := [.«使用高德AI服务»] }] (sources := [8243])

-- 偏见 · 使用高德AI服务时，用户不得诱导针对特定国籍性别种族年龄残障等群体偏见
def paragraph_8438 : Clause :=
  clause 8438 "7.3.2(6)" "d22150be33e77cf7" [
    express .user .ban .provider [.«诱导针对特定国籍性别种族年龄残障等群体偏见»]
      { required := [.«使用高德AI服务»] }] (sources := [8243])

-- 对抗 · 使用高德AI服务时，用户不得借输入恶意对抗过滤
def paragraph_8509 : Clause :=
  clause 8509 "7.3.3" "13ab215a7113f879" [
    express .user .ban .provider [.«借输入恶意对抗过滤»] { required := [.«使用高德AI服务»] }] (sources := [7818])

-- 乱码 · 使用高德AI服务时，用户不得输入难辨影响阅读的无意义乱码
def paragraph_8543 : Clause :=
  clause 8543 "7.3.3(1)" "f2ba00aa5fbf119a" [
    express .user .ban .provider [.«输入难辨影响阅读的无意义乱码»]
      { required := [.«使用高德AI服务»] }] (sources := [8509])

-- 规避 · 使用高德AI服务时，用户不得恶意规避检测输入违法不友善言论
def paragraph_8574 : Clause :=
  clause 8574 "7.3.3(2)" "d1509f8982198ce0" [
    express .user .ban .provider [.«恶意规避检测输入违法不友善言论»]
      { required := [.«使用高德AI服务»] }] (sources := [8509, 7872, 8243])

-- 干扰 · 使用高德AI服务时，用户不得干扰运行损害平台合法权益
def paragraph_8627 : Clause :=
  clause 8627 "7.3.4" "854ba2196c128596" [
    express .user .ban .provider [.«干扰运行损害平台合法权益»]
      { required := [.«使用高德AI服务»] }] (sources := [7818])

-- 窃取 · 使用高德AI服务时，用户不得以服务窃取商业秘密个人信息等
def paragraph_8663 : Clause :=
  clause 8663 "7.3.4(1)" "573b66f5a00b5b3c" [
    express .user .ban .provider [.«以服务窃取商业秘密个人信息等»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 算法 · 使用高德AI服务时，用户不得逆向或其他方式获算法相关信息
def paragraph_8698 : Clause :=
  clause 8698 "7.3.4(2)" "6974ab8a992a3e4f" [
    express .user .ban .provider [.«逆向或其他方式获算法相关信息»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 竞争 · 使用高德AI服务，排除该限制违反法律规范时，用户不得利用服务开发竞争产品服务
def paragraph_8745 : Clause :=
  clause 8745 "7.3.4(3)" "6df46053f6ac96af" [
    express .user .ban .provider [.«利用服务开发竞争产品服务»]
      { required := [.«使用高德AI服务»],
        excluded := [.«该限制违反法律规范»] }] (sources := [8627])

-- 复制 · 使用高德AI服务时，用户不得以任何方式抓取复制服务及内容
def paragraph_8795 : Clause :=
  clause 8795 "7.3.4(4)" "3de97aa7fdf4be30" [
    express .user .ban .provider [.«以任何方式抓取复制服务及内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 标识 · 使用高德AI服务，排除高德同意时，用户不得擅自去改智能生成或深度合成标识
def paragraph_8854 : Clause :=
  clause 8854 "7.3.4(5)" "b952e34364b55f38" [
    express .user .ban .provider [.«擅自去改智能生成或深度合成标识»]
      { required := [.«使用高德AI服务»],
        excluded := [.«高德同意»] },
    express .user .ban .provider [.«擅自去改智能生成或深度合成标识»]
      { required := [.«使用高德AI服务»],
        excluded := [.«合法正当依据»] }] (sources := [8627])

-- 恶意 · 使用高德AI服务时，用户不得上载发布邮件等传送病毒或破坏性代码程序资料
def paragraph_8911 : Clause :=
  clause 8911 "7.3.4(6)" "e6c5aeadcf7ad4a6" [
    express .user .ban .provider [.«上载发布邮件等传送病毒或破坏性代码程序资料»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 入侵 · 使用高德AI服务时，用户不得非法入侵篡改代码或其他损害
def paragraph_8989 : Clause :=
  clause 8989 "7.3.4(7)" "4fcc3184ca467e61" [
    express .user .ban .provider [.«非法入侵篡改代码或其他损害»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 规避 · 使用高德AI服务时，用户不得试图规避安全设置网络系统含越权获取登录窥探等
def paragraph_9032 : Clause :=
  clause 9032 "7.3.4(8)" "21ef53f524d1cb74" [
    express .user .ban .provider [.«试图规避安全设置网络系统含越权获取登录窥探等»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 负载 · 使用高德AI服务时，用户不得以不合理负载方式获输出或作可能导致此行为
def paragraph_9109 : Clause :=
  clause 9109 "7.3.4(9)" "6fe416ac4c97c2d1" [
    express .user .ban .provider [.«以不合理负载方式获输出或作可能导致此行为»]
      { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 商用 · 使用高德AI服务，排除高德授权时，用户不得非法转售或对外提供服务
def paragraph_9159 : Clause :=
  clause 9159 "7.3.4(10)" "16bf1dc508c52c36" [
    express .user .ban .provider [.«非法转售或对外提供服务»]
      { required := [.«使用高德AI服务»],
        excluded := [.«高德授权»] },
    express .user .ban .provider [.«商业使用高德AI服务»] { required := [.«使用高德AI服务»] }] (sources := [8627])

-- 其他 · 使用高德AI服务时，用户不得其他违法侵权含垄断不当竞争
def paragraph_9203 : Clause :=
  clause 9203 "7.3.5" "1ea5c87c46a77d9e" [
    express .user .ban .provider [.«其他违法侵权含垄断不当竞争»]
      { required := [.«使用高德AI服务»] }] (sources := [7818])

-- 标识 · 高德生成合成内容且法规要求标识时，平台有权添加可感知显式及元数据隐式标识
def paragraph_9252 : Clause :=
  clause 9252 "7.4" "16a842c0d65614de" [
    express .provider .power .user [.«添加可感知显式及元数据隐式标识»] { required := [.«高德生成合成内容», .«法规要求标识»] },
    express .user .duty .provider [.«细读理解标识管理要求»],
    express .user .ban .provider [.«用新技术应用制发传播虚假侵权等违法信息»],
    express .user .duty .provider [.«作显著标识或提示»] { required := [.«发布传播新技术应用生成信息»] },
    express .user .ban .provider [.«删除篡改伪造或误导性修改高德AI标识»],
    express .user .liability .provider [.«独担全部法律责任»] { required := [.«违规修改标识致责»] }]

-- 救济 · 违反高德条款时，平台有权依法限制登录参与资格及收益提现或收回和封号等
def paragraph_9578 : Clause :=
  clause 9578 "7.5" "ed237af35c12d415" [
    express .provider .power .user [.«依法限制登录参与资格及收益提现或收回和封号等»] { required := [.«违反高德条款»] },
    express .provider .power .user [.«要求赔偿含罚款赔偿诉讼律师公证取证费等»] { required := [.«违法或违反协议使用致高德或他人损失»] }]

-- 注册 · 平台可能部分功能需要注册
def paragraph_9881 : Clause :=
  clause 9881 "8.1" "aa4ab65a652d6467" [
    express .provider .possibility .user [.«部分功能需要注册»],
    express .user .duty .provider [.«完成全部注册程序再使用»] { required := [.«使用需注册部分»] },
    express .provider .duty .user [.«给予一个用户账号»] { required := [.«注册成功»] },
    express .user .duty .provider [.«自管账号和信息»] { required := [.«注册成功»] },
    express .provider .effect .user [.«账号所有权归高德»],
    express .user .effect .provider [.«获账号使用权»] { required := [.«完成注册申请手续»] }]

-- 资料 · 用户可设置确认登录资料并据此注册登录
def paragraph_10042 : Clause :=
  clause 10042 "8.2" "5127af3a58863ba9" [
    express .user .permission .provider [.«设置确认登录资料并据此注册登录»],
    express .user .ban .provider [.«昵称头像等违法侵权或涉嫌侵权»],
    express .user .duty .provider [.«提供准确真实完整且最新资料并持续更新»],
    express .user .duty .provider [.«用真实姓名联系方式证件等完成实名»]
      { required := [.«使用相关特定功能»],
        alternatives := [.«法规强制要求», .«提供服务必要», .«风险识别或增强验证需要»] },
    express .provider .effect .user [.«注册换绑改密有数量次数限制»],
    express .provider .power .user [.«随安全策略调整次数数量»],
    express .provider .power .user [.«重验询问警示要求改正», .«删除资料或不预告冻结限功能关号禁再注册禁申诉或停终功能»]
      { required := [.«注册资料错假过时不全或违法»] },
    express .user .liability .provider [.«自负全部后果损失»] { required := [.«注册资料问题致处置»] },
    express .provider .disclaimer .user [.«资料处置责任»]
      { required := [.«注册资料问题致处置»],
        excluded := [.«法律法规明确高德担责»] }]
    (needs := ["账号数量及次数提示"])

-- 多端 · 用户应保管账号密码及注册资料、对账号活动事件负责、只在合法设备登录、及时登出不再使用设备
def paragraph_10651 : Clause :=
  clause 10651 "8.3" "443f3805b9612eaa" [
    express .user .duty .provider [.«保管账号密码及注册资料», .«对账号活动事件负责», .«只在合法设备登录», .«及时登出不再使用设备»],
    express .user .liability .provider [.«自担保管失当致损责任»] { required := [.«保管失当致己方或他人损失»] },
    express .provider .effect .user [.«无法找回账号»] { required := [.«保管失当使归属无法判断»] },
    express .provider .effect .user [.«同步账号下使用信息»] { required := [.«同号登录多台设备»] },
    express .user .liability .provider [.«自负相关泄露事故等责任»] { required := [.«未及时登出导致泄露事故等»] }]

-- 归属 · 用户对应的效果为使用权限初始注册人
def paragraph_10948 : Clause :=
  clause 10948 "8.4" "9a6130b7edabd33d" [
    express .user .effect .provider [.«使用权限初始注册人»],
    express .user .ban .provider [.«赠借租转卖高德账号»] { excluded := [.«法律规定或司法裁定»] },
    express .user .ban .provider [.«赠借租转卖高德账号»] { excluded := [.«高德同意»] },
    express .provider .power .user [.«不预告冻结或注销»] { required := [.«合理判定非使用权人使用»] },
    express .provider .effect .user [.«无法找回账号»] { alternatives := [.«因赠借租转卖发生纠纷», .«无法合理判断使用权归属»] },
    express .user .liability .provider [.«自担后果损失»] { required := [.«违反归属要求导致»] },
    express .provider .power .user [.«追究行为人责任»] { required := [.«违反账号归属规定»] }]

-- 异常 · 发现账号密码被擅用或发现其他账号安全风险时，用户应立即改密并有效通知要求冻结或暂停
def paragraph_11168 : Clause :=
  clause 11168 "8.5" "aea817a6de322673" [
    express .user .duty .provider [.«立即改密并有效通知要求冻结或暂停»]
      { alternatives := [.«发现账号密码被擅用», .«发现其他账号安全风险»] },
    express .provider .effect .user [.«响应需合理时间»] { required := [.«收到安全请求»] },
    express .provider .possibility .user [.«仍未阻止损害或扩大»] { required := [.«应请求采取措施»] },
    express .provider .disclaimer .user [.«行动前后果»]
      { required := [.«行动前产生后果»],
        excluded := [.«法规另有明文»] },
    express .user .advice .external [.«向责任人索赔»] { required := [.«非高德原因他人利用凭据致损»] }]

-- 找回 · 个人原因账号无法使用且需要找回且按指引完成验证，有预留最新注册资料或有高德服务使用记录时，用户可申请找回高德账号
def paragraph_11410 : Clause :=
  clause 11410 "8.6" "e2670c8cdd8e481e" [
    express .user .permission .provider [.«申请找回高德账号»]
      { required := [.«个人原因账号无法使用», .«需要找回», .«按指引完成验证»],
        alternatives := [.«有预留最新注册资料», .«有高德服务使用记录»] },
    express .provider .effect .user [.«仅比对记录一致性不能识别实际权属»],
    express .provider .power .user [.«解绑第三方账号或免密支付等»] { required := [.«找回成功», .«为保障安全»] },
    express .user .permission .provider [.«重新绑定第三方服务»] { required := [.«找回成功»] },
    express .provider .power .user [.«拒绝找回并视情冻结或封禁»]
      { alternatives := [.«信息不合要求», .«未过安全验证», .«账号存在安全风险», .«其他无法判断归属»] },
    express .user .duty .provider [.«及时换绑手机号»] { required := [.«个人原因停止使用绑定号码»] },
    express .user .possibility .provider [.«不能续用账号或泄露个人信息»] { required := [.«号码未换绑且回收再放号»] },
    express .otherUser .possibility .user [.«经验证登录并查看账号信息»] { required := [.«号码未换绑且回收再放号»] },
    express .user .liability .provider [.«自负后果责任»] { required := [.«未及时换绑致无法使用泄露或损害»] },
    express .provider .power .user [.«拒绝找回并视情冻结或封禁»] { required := [.«未及时换绑致无法使用泄露或损害»] }]

-- 违规 · 用户应合理注册使用
def paragraph_11964 : Clause :=
  clause 11964 "8.7" "abd36f6d75abe274" [
    express .user .duty .provider [.«合理注册使用»],
    express .user .ban .provider [.«恶意注册或违规使用含高风险异常号及非人工非法工具登录», .«以工具干扰破坏修改或对抗规则», .«同一用户注册持有使用控制多号», .«违法违约或其他违信不当使用»],
    express .provider .power .user [.«独立判断单方处置含询问警示改正删资料», .«不预告冻结限功关号禁再注册申诉停终功能或移交监管»]
      { required := [.«合理判定涉诈异常作弊风险违规账号行为»] },
    express .user .liability .provider [.«自负全部后果损失»] { required := [.«因本条账号行为受处置»] },
    express .provider .disclaimer .user [.«违规账号处置责任»]
      { required := [.«因本条账号行为受处置»],
        excluded := [.«法律法规明确高德担责»] }]

-- 闲置 · 分别考察未登录且未使用与没有同时登录并使用，后者不要求两项都缺失
def paragraph_12509 : Clause :=
  clause 12509 "8.8" "12917eccc8725259" [
    express .provider .power .user [.«冻结封禁回收高德账号»]
      { required := [.«连续六月未登录», .«连续六月未使用»] } (reading := .absenceOfBoth),
    express .provider .power .user [.«冻结封禁回收高德账号»]
      { required := [.«连续六月无登录并使用»] } (reading := .absenceOfJointUse),
    express .user .effect .provider [.«无法登录及使用»] { alternatives := [.«高德账号已封禁», .«高德账号已回收»] },
    express .provider .effect .user [.«删除账号内上传存储的所有相关信息文件»] { required := [.«高德账号已回收»] },
    express .user .liability .provider [.«自负删除后果和损失»] { required := [.«高德账号已回收»] }]

-- 停止 · 决定永久停服时，平台应经产品服务或网站事先公告
def paragraph_12653 : Clause :=
  clause 12653 "8.9" "4f58b71fc0ba7610" [
    express .provider .duty .user [.«经产品服务或网站事先公告»] { required := [.«决定永久停服»] },
    express .provider .power .user [.«禁用账号及账号内上传存储信息文件»] { required := [.«永久停服公告期满»] },
    express .user .liability .provider [.«自负后果损失»] { required := [.«依永久停服公告期满被禁用»] }]

-- 核查 · 为服务与账号安全时，平台可据手机身份证号等向身份查询电信金融等机构查实名征信手机有效性
def paragraph_12770 : Clause :=
  clause 12770 "8.10" "a1c9d8455c4fc256" [
    express .provider .permission .external [.«据手机身份证号等向身份查询电信金融等机构查实名征信手机有效性»]
      { required := [.«为服务与账号安全»] }]

-- 第三方 · 平台可能通过链接接口等包含第三方服务
def paragraph_12906 : Clause :=
  clause 12906 "9.1" "8ea4f981915e5bde" [
    express .provider .possibility .user [.«通过链接接口等包含第三方服务»],
    express .provider .effect .user [.«第三方自行提供服务并作承诺»],
    express .provider .disclaimer .user [.«对第三方服务可用真实准确有效保证»],
    express .user .duty .external [.«细阅遵守第三方服务许可隐私等文件»] { required := [.«使用第三方服务»] },
    express .provider .disclaimer .user [.«不遵第三方条款损失»]
      { required := [.«未遵第三方文件致损»],
        excluded := [.«法律法规明确高德担责»] }]
    (needs := ["第三方条款许可及隐私政策"])

-- 支付 · 使用第三方支付时，用户应及时完成交易遵守支付平台协议规则
def paragraph_13232 : Clause :=
  clause 13232 "9.2" "a61ee9257e498011" [
    express .user .duty .external [.«及时完成交易遵守支付平台协议规则»] { required := [.«使用第三方支付»] },
    express .user .liability .provider [.«自担交易风险»] { required := [.«使用第三方支付»] },
    express .provider .disclaimer .user [.«交易行为风险及相关损失»]
      { required := [.«使用第三方支付»],
        excluded := [.«法律法规明确高德担责»] },
    express .user .possibility .provider [.«影响账户或征信等»]
      { required := [.«相关业务迟延交易或违反支付规定»] }]
    (needs := ["第三方支付协议规则"])

-- 纠纷 · 用户被建议核查能力可用及满足要求再决定
def paragraph_13437 : Clause :=
  clause 13437 "9.3" "44f2b767340ba10e" [
    express .user .advice .provider [.«核查能力可用及满足要求再决定»],
    express .user .permission .provider [.«自行选择第三方服务»] { required := [.«符合法规与本条款»] },
    express .user .possibility .provider [.«隐私泄露财产损失等风险»] { required := [.«使用第三方服务»] },
    express .user .duty .external [.«与第三方协商»] { required := [.«第三方服务发生事故投诉损害或纠纷等»] },
    express .provider .duty .user [.«提供必要信息和协助»] { required := [.«第三方服务发生事故投诉损害或纠纷等»] }]

-- 传递 · 使用某些第三方服务时，用户可能需向第三方付费
def paragraph_13683 : Clause :=
  clause 13683 "9.4" "db010a09eac5ea3e" [
    express .user .possibility .provider [.«需向第三方付费»] { required := [.«使用某些第三方服务»] },
    express .user .ban .provider [.«使用收费第三方服务»] { required := [.«不同意付费»] },
    express .user .effect .provider [.«视为同意高德向第三方发送个人信息以供服务»] { required := [.«使用需要其个人信息的第三方服务»] },
    express .provider .effect .user [.«无法监控第三方处理保护»],
    express .user .duty .external [.«向第三方主张权利»] { required := [.«第三方原因致未经授权访问使用或披露»] },
    express .external .liability .user [.«负相应责任»] { required := [.«第三方原因致未经授权访问使用或披露»] }]

-- 权属 · 平台对应的效果为产品内容知识产权等归高德不论注册地域且受保护、第三方服务广告信息亦受保护
def paragraph_13903 : Clause :=
  clause 13903 "10.1" "a969f31f42203fbd" [
    express .provider .effect .user [.«产品内容知识产权等归高德不论注册地域且受保护», .«第三方服务广告信息亦受保护»]]

-- 权利 · 双方对应的效果为同意使用不转移权利仍归原权利人
def paragraph_14185 : Clause :=
  clause 14185 "10.2" "011aa2945ea0bcc4" [
    express .parties .effect .provider [.«同意使用不转移权利仍归原权利人»],
    express .user .ban .provider [.«实施利用转让或许可他人实施利用转让», .«修改出租出借出售散布衍生等使用知识产权»]
      { excluded := [.«高德或相应权利人事先书面同意»] }] (sources := [13903])

-- 标志 · 用户不得删除隐藏修改替换权利声明及高德合作方版权标识商号域名审图出版号等
def paragraph_14352 : Clause :=
  clause 14352 "10.3" "a85926ac83c82407" [
    express .user .ban .provider [.«删除隐藏修改替换权利声明及高德合作方版权标识商号域名审图出版号等»]]

-- 协议 · 排除与高德或相应权利人另达书面协议时，用户不得使用高德及相应权利人标志
def paragraph_14482 : Clause :=
  clause 14482 "10.4" "e4bc879d0db603a3" [
    express .user .ban .provider [.«使用高德及相应权利人标志»] { excluded := [.«与高德或相应权利人另达书面协议»] },
    express .provider .effect .user [.«未授予产品或其他高德及第三方标志使用权»]]

-- 内容 · 在公众或其他用户可访问区域提供信息时，用户应保证有相应合法权利许可授权
def paragraph_14596 : Clause :=
  clause 14596 "11.1" "20b47913514fb31f" [
    express .user .duty .provider [.«保证有相应合法权利许可授权»] { required := [.«在公众或其他用户可访问区域提供信息»] },
    express .provider .power .user [.«依法或依约删除屏蔽»]
      { required := [.«提供用户内容»],
        excluded := [.«有相应合法权利许可授权»] },
    express .provider .power .user [.«自行预筛拒收调整移除»] { required := [.«用户提供信息»] },
    express .provider .noDuty .user [.«必须张贴或使用所供信息»],
    express .provider .effect .user [.«不提供报酬»] { required := [.«提交信息»], excluded := [.«另有约定»] }]

-- 合成 · 在高德发布智能生成或合成内容时，用户应显著标识合成内容
def paragraph_14855 : Clause :=
  clause 14855 "11.2" "2619b807e256ea7b" [
    express .user .duty .provider [.«显著标识合成内容»] { required := [.«在高德发布智能生成或合成内容»] },
    express .provider .power .user [.«依法依技术能力审核», .«按法规添加显隐标识»]
      { required := [.«发布智能生成或合成内容»],
        excluded := [.«明确标识或声明»] },
    express .provider .power .user [.«依技术检测增加疑似或生成提示»] { required := [.«上传内容»] },
    express .provider .disclaimer .user [.«保证完整准确识别»],
    express .provider .power .otherUser [.«向他人提示智能生成或疑似生成»] { required := [.«审核为生成或疑似生成»] },
    express .user .ban .provider [.«用人工智能创作发布侵权违背常识造假造谣内容»],
    express .user .liability .provider [.«独担全部法律责任»] { required := [.«此项违规引发责任»] },
    express .provider .advice .user [.«鼓励真实优质发布»],
    express .provider .power .user [.«优先展示非AI生成内容»]] (needs := ["疑似AI生成括注的处理范围"])

-- 许可 · 高德及其关联公司或伙伴且提供用户内容时，相关主体可永久全球免费可转让可分许可不可撤销非排他使用、持有存储传输复制修改翻译改编汇编衍生、传播发行出版公开演示展示分发分许可及其他合法使用
def paragraph_15379 : Clause :=
  clause 15379 "11.3" "6e7392672ae5ef54" [
    express .group .permission .user [.«永久全球免费可转让可分许可不可撤销非排他使用», .«持有存储传输复制修改翻译改编汇编衍生», .«传播发行出版公开演示展示分发分许可及其他合法使用»]
      { required := [.«高德及其关联公司或伙伴», .«提供用户内容»] },
    express .provider .effect .user [.«前述用户内容许可继续有效»]
      { required := [.«停用高德服务», .«此前提供用户内容许可»] }] (sources := [14596])

-- 转让 · 提交共享路况地点门址商家点评纠错建议等列举或类似内容时，平台对应的效果为提交时全部自动取得现有及未来知识产权所有权等
def paragraph_15635 : Clause :=
  clause 15635 "11.4" "a86996eaa2885f4e" [
    express .provider .effect .user [.«提交时全部自动取得现有及未来知识产权所有权等»]
      { required := [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容»] },
    express .provider .noDuty .user [.«支付转让费用»] { required := [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容»] },
    express .provider .priority .user [.«特定提交适用转让约定»]
      { required := [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容», .«与前述许可处理不一致»] }
      (takesPriority := ["本条一般内容许可"])] (sources := [15379])
    (needs := ["本条一般内容许可"])

-- 真实 · 提交信息时，用户应确保真实准确及时完整
def paragraph_15840 : Clause :=
  clause 15840 "11.5" "a5664236da5a8845" [
    express .user .duty .provider [.«确保真实准确及时完整»] { required := [.«提交信息»] },
    express .user .ban .provider [.«侵犯第三方权益违法或鼓励侵权违法»] { required := [.«提交信息»] },
    express .user .liability .provider [.«自担责任后果»] { required := [.«违反本款信息要求»] }]

-- 风险 · 信息在使用中产生传播时，平台有权依法技术或必要人工识别处置风险含建立过滤机制特征库
def paragraph_15964 : Clause :=
  clause 15964 "11.6" "6483629d52b846dd" [
    express .provider .power .user [.«依法技术或必要人工识别处置风险含建立过滤机制特征库»] { required := [.«信息在使用中产生传播»] },
    express .provider .possibility .otherUser [.«向接收方展示安全提示»]
      { required := [.«命中涉诈异常特征», .«履行反诈保护财产»] }]

-- 通知 · 合理认为高德或第三方利用服务侵权时，用户应按要求提供通知及权属侵权详情位置联系身份证明等
def paragraph_16155 : Clause :=
  clause 16155 "12.1" "086e8d147dbaf79e" [
    express .user .duty .provider [.«按要求提供通知及权属侵权详情位置联系身份证明等»]
      { required := [.«合理认为高德或第三方利用服务侵权»] },
    express .provider .duty .user [.«依法处理»] { required := [.«收到权利通知和支持材料»] }]

-- 声明 · 发权利通知时，用户应加入充分真实准确及担责声明
def paragraph_16313 : Clause :=
  clause 16313 "12.2" "d6ebecbd8459cdb2" [
    express .user .duty .provider [.«加入充分真实准确及担责声明»] { required := [.«发权利通知»] },
    express .user .duty .provider [.«签署通知»] { required := [.«发权利通知», .«个人»] },
    express .organization .duty .provider [.«盖章»]
      { required := [.«发权利通知», .«依法成立的组织»] }] (sources := [16155])

-- 不实 · 通知不实致责时，用户承担的责任为承担全部法律责任含费用律师费
def paragraph_16457 : Clause :=
  clause 16457 "12.3" "a4b32be100a9561d" [
    express .user .liability .provider [.«承担全部法律责任含费用律师费»] { required := [.«通知不实致责»] },
    express .user .advice .provider [.«先咨询专业人士»] { required := [.«不确信侵权»] }]

-- 投递 · 通知权利并提交材料时，用户应书面寄送至列明法务地址
def paragraph_16535 : Clause :=
  clause 16535 "12.4" "327cdfec38054349" [
    express .user .duty .provider [.«书面寄送至列明法务地址»]
      { required := [.«通知权利并提交材料»] }] (sources := [16155])

-- 广告 · 平台有权在页面关联或展示广告
def paragraph_16616 : Clause :=
  clause 16616 "13.1" "5d33d92374d06b64" [
    express .provider .power .user [.«在页面关联或展示广告»],
    express .provider .noDuty .user [.«通知投放»],
    express .user .ban .provider [.«改动移除遮蔽广告», .«利用产品服务或页面关联展示广告»]]

-- 责任 · 用户对应的效果为与广告商自行往来
def paragraph_16730 : Clause :=
  clause 16730 "13.2" "ae455fbe7c466d48" [
    express .user .effect .provider [.«与广告商自行往来»],
    express .user .duty .external [.«向广告商主张权利»]
      { required := [.«相关交易或广告商致损»],
        excluded := [.«法律法规明确高德担责»] }]

-- 现状 · 平台应依法规标准等提供服务
def paragraph_16865 : Clause :=
  clause 16865 "14.1" "1ff3c89dc37ca1b1" [
    express .provider .duty .user [.«依法规标准等提供服务»],
    express .provider .effect .user [.«按原样可得提供»]]

-- 担保 · 以下为高德及许可人的明示及默示保证排除，另核第14.4条
def paragraph_16949 : Clause :=
  clause 16949 "14.2" "ae916b24c0793152" [] (reason := "以下为高德及许可人的明示及默示保证排除，另核第14.4条")

-- 需求 · 高德及许可人时，相关主体声明免于承担保证符合实际或特定需求目的
def paragraph_16991 : Clause :=
  clause 16991 "14.2.1" "f0382d18d82aaf55" [
    express .group .disclaimer .user [.«保证符合实际或特定需求目的»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 精确 · 高德及许可人时，相关主体声明免于承担保证及时准确完整精确
def paragraph_17021 : Clause :=
  clause 17021 "14.2.2" "4e5b34c30078ac91" [
    express .group .disclaimer .user [.«保证及时准确完整精确»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 稳定 · 高德及许可人时，相关主体声明免于承担保证不受干扰中断持续稳定无错
def paragraph_17052 : Clause :=
  clause 17052 "14.2.3" "b804508e1474909e" [
    express .group .disclaimer .user [.«保证不受干扰中断持续稳定无错»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 可靠 · 高德及许可人时，相关主体声明免于承担保证结果资料正确可靠
def paragraph_17086 : Clause :=
  clause 17086 "14.2.4" "e53d1825a52c30d0" [
    express .group .disclaimer .user [.«保证结果资料正确可靠»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 故障 · 高德及许可人时，相关主体声明免于承担保证纠正解决所有错误问题故障
def paragraph_17121 : Clause :=
  clause 17121 "14.2.5" "9b79368f8f7651a2" [
    express .group .disclaimer .user [.«保证纠正解决所有错误问题故障»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 期待 · 高德及许可人时，相关主体声明免于承担保证购买获得产品服务内容符合期望
def paragraph_17157 : Clause :=
  clause 17157 "14.2.6" "f7176adc440f0d08" [
    express .group .disclaimer .user [.«保证购买获得产品服务内容符合期望»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 链接 · 高德及许可人时，相关主体声明免于承担保证外链及其内容准确稳定完整
def paragraph_17197 : Clause :=
  clause 17197 "14.2.7" "53e9490afb8025b5" [
    express .group .disclaimer .user [.«保证外链及其内容准确稳定完整»]
      { required := [.«高德及许可人»] }] (sources := [16949])

-- 保障 · 用户应保护信息和设备
def paragraph_17237 : Clause :=
  clause 17237 "14.3" "ec93f1898c6f5c78" [
    express .user .duty .provider [.«保护信息和设备»],
    express .parties .duty .provider [.«共同维护安全和正常使用»],
    express .provider .duty .user [.«采取适当安全措施技术手段»],
    express .provider .disclaimer .user [.«完全安全保证»],
    express .provider .disclaimer .user [.«维护安全责任»] { excluded := [.«法律法规明确高德担责»] }]

-- 限定 · 平台对应的效果为建议信息不构成额外保证
def paragraph_17379 : Clause :=
  clause 17379 "14.4" "8a31b0be215de36a" [
    express .provider .effect .user [.«建议信息不构成额外保证»],
    express .provider .possibility .user [.«上述部分担保排除不适用»] { required := [.«适用法规明禁相应排除»] }]

-- 例外 · 下列三类事由排除后文免责及限制，未一概覆盖此前条款
def paragraph_17518 : Clause :=
  clause 17518 "15.1" "cee3dd8025412ff3" [] (reason := "下列三类事由排除后文免责及限制，未一概覆盖此前条款")

-- 过错 · 高德故意或重大过失致责时，平台对应的效果为后续免责限责不适用
def paragraph_17550 : Clause :=
  clause 17550 "15.1.1" "334c648c61639ee3" [
    express .provider .effect .user [.«后续免责限责不适用»]
      { required := [.«高德故意或重大过失致责»] }] (sources := [17518])

-- 缺陷 · 产品服务法定缺陷致责时，平台对应的效果为后续免责限责不适用
def paragraph_17573 : Clause :=
  clause 17573 "15.1.2" "beb27c4812ce22fd" [
    express .provider .effect .user [.«后续免责限责不适用»]
      { required := [.«产品服务法定缺陷致责»] }] (sources := [17518])

-- 法定 · 法规其他明确不适用情形时，平台对应的效果为后续免责限责不适用
def paragraph_17604 : Clause :=
  clause 17604 "15.1.3" "d3b05057af6a923d" [
    express .provider .effect .user [.«后续免责限责不适用»]
      { required := [.«法规其他明确不适用情形»] }] (sources := [17518])

-- 影响 · 平台可能受双方外部网络设备系统社会不可抗力或恶意程序影响
def paragraph_17639 : Clause :=
  clause 17639 "15.2" "e12f5ad3425c3c10" [
    express .provider .possibility .user [.«受双方外部网络设备系统社会不可抗力或恶意程序影响»],
    express .user .liability .provider [.«自担列举外部情形损失»]
      { required := [.«列举外部情形致损»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .provider .disclaimer .user [.«列举外部情形损失»]
      { required := [.«列举外部情形致损»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] }] (sources := [17550, 17573, 17604])

-- 自择 · 符合法规与本条款时，用户可自行决定是否及如何使用
def paragraph_17907 : Clause :=
  clause 17907 "15.3" "03d1f090d4ddaafd" [
    express .user .permission .provider [.«自行决定是否及如何使用»] { required := [.«符合法规与本条款»] },
    express .user .liability .provider [.«自担使用或获取商品服务内容风险后果»]
      { required := [.«使用或经服务获商品服务内容»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .provider .disclaimer .user [.«使用或取得商品等风险责任»]
      { required := [.«使用或经服务获商品服务内容»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .provider .disclaimer .user [.«不可合理预见损失»]
      { required := [.«不可合理预见损失»],
        excluded := [.«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .user .liability .provider [.«自负违规使用后果责任»]
      { required := [.«违法违约使用»] }] (sources := [17550, 17573, 17604])

-- 发布 · 提交第三方内容时，第三方承担的责任为发布者自负第三方内容责任
def paragraph_18139 : Clause :=
  clause 18139 "15.4" "c668d6ff5c55eac4" [
    express .external .liability .provider [.«发布者自负第三方内容责任»] { required := [.«提交第三方内容»] },
    express .provider .possibility .user [.«审查第三方内容»],
    express .provider .power .user [.«删除或拒显»] { required := [.«有理由认为违法或违反政策»] },
    express .provider .noDuty .user [.«必然审查第三方内容»],
    express .user .duty .provider [.«自评他人内容并承担风险后果»] { required := [.«使用其他用户或第三方内容»] }]

-- 智能 · 平台尽力改进高德AI服务准确可靠安全可信
def paragraph_18351 : Clause :=
  clause 18351 "15.5" "0ed8cc88a5490d68" [
    express .provider .effort .user [.«改进高德AI服务准确可靠安全可信»],
    express .provider .disclaimer .user [.«完全保证输出合法真实准确完整»] { required := [.«高德已尽合理努力»] },
    express .user .duty .provider [.«自行判断输出并承担风险»] { required := [.«使用高德AI输出»] },
    express .provider .disclaimer .user [.«输出风险致损»]
      { required := [.«输出风险致损»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] }] (sources := [17550, 17573, 17604])

-- 性质 · 平台对应的效果为输出仅参考不作专业意见新闻或平台立场
def paragraph_18550 : Clause :=
  clause 18550 "15.6" "4ac6fd371684b7a4" [
    express .provider .effect .user [.«输出仅参考不作专业意见新闻或平台立场»],
    express .provider .possibility .user [.«相同输入产生不同结果»],
    express .user .duty .provider [.«辨别并理性依法使用»],
    express .user .liability .provider [.«自负决定操作后果责任»] { required := [.«据输出判断或操作»] }]

-- 监控 · 平台应依法必要监控非法转载虚假发布盗版
def paragraph_18774 : Clause :=
  clause 18774 "15.7" "352a840eee794b23" [
    express .provider .duty .user [.«依法必要监控非法转载虚假发布盗版»],
    express .provider .disclaimer .user [.«保证全部发现»],
    express .provider .disclaimer .user [.«他人违法侵权责任»]
      { required := [.«用户或他人实施所述侵权违法»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .anyone .liability .provider [.«侵权者承担侵权责任»]
      { required := [.«本人侵权»] }] (sources := [17550, 17573, 17604])

-- 限定 · 适用法律明禁免责或限责时，平台可能部分免责限责可能不适用
def paragraph_18901 : Clause :=
  clause 18901 "15.8" "09124ec1d9ea845b" [
    express .provider .possibility .user [.«部分免责限责可能不适用»] { required := [.«适用法律明禁免责或限责»] }]

-- 停供 · 平台有权有无通知均可变更中断终止服务或用户使用
def paragraph_18996 : Clause :=
  clause 18996 "16.1" "b99696f35d251084" [
    express .provider .power .user [.«有无通知均可变更中断终止服务或用户使用»],
    express .provider .noDuty .user [.«承诺更新»],
    express .provider .effort .user [.«尽可能事先通告»] { required := [.«因维护升级等需中断暂停»] },
    express .provider .duty .user [.«经产品服务或网站事先公告»] { required := [.«永久终止提供产品服务»] },
    express .provider .noDuty .user [.«单独通知»] { required := [.«永久终止提供产品服务»] }]

-- 终止 · 本条款另列终止条件实现时，平台有权随时中断或终止部分或全部服务
def paragraph_19195 : Clause :=
  clause 19195 "16.2" "d83b4b24bddcd81f" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»] { required := [.«本条款另列终止条件实现»] }]

-- 资料 · 资料不真实虚假或违法时，平台有权随时中断或终止部分或全部服务
def paragraph_19264 : Clause :=
  clause 19264 "16.2.1" "dd0cd1dc6348c872" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«资料不真实虚假或违法»] }] (sources := [19195])

-- 违约 · 使用违反条款时，平台有权随时中断或终止部分或全部服务
def paragraph_19294 : Clause :=
  clause 19294 "16.2.2" "1b9f3adef917e6ec" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«使用违反条款»] }] (sources := [19195])

-- 违法 · 使用违反适用法规时，平台有权随时中断或终止部分或全部服务
def paragraph_19324 : Clause :=
  clause 19324 "16.2.3" "e392aa5ad13a887b" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«使用违反适用法规»] }] (sources := [19195])

-- 道德 · 使用不符基本道德时，平台有权随时中断或终止部分或全部服务
def paragraph_19355 : Clause :=
  clause 19355 "16.2.4" "5ac10acec868472d" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«使用不符基本道德»] }] (sources := [19195])

-- 法规 · 适用法规要求时，平台有权随时中断或终止部分或全部服务
def paragraph_19385 : Clause :=
  clause 19385 "16.2.5" "d80c65dc6c907212" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«适用法规要求»] }] (sources := [19195])

-- 命令 · 行政司法要求命令时，平台有权随时中断或终止部分或全部服务
def paragraph_19409 : Clause :=
  clause 19409 "16.2.6" "be3956c32cf7874c" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«行政司法要求命令»] }] (sources := [19195])

-- 可能 · 提供服务违法或可能违法时，平台有权随时中断或终止部分或全部服务
def paragraph_19434 : Clause :=
  clause 19434 "16.2.7" "bb9bc3b85f13a101" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«提供服务违法或可能违法»] }] (sources := [19195])

-- 突发 · 突发技术安全问题或不可抗力时，平台有权随时中断或终止部分或全部服务
def paragraph_19462 : Clause :=
  clause 19462 "16.2.8" "f1a550dea3b241d1" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«突发技术安全问题或不可抗力»] }] (sources := [19195])

-- 免责 · 服务变更中断终止或协议终止，排除法律法规明确高德担责时，平台声明免于承担对用户及第三方承担停变服务或条款终止责任
def paragraph_19487 : Clause :=
  clause 19487 "16.3" "3c8ab8126d0f5df9" [
    express .provider .disclaimer .userOrThird [.«对用户及第三方承担停变服务或条款终止责任»]
      { required := [.«服务变更中断终止或协议终止»],
        excluded := [.«法律法规明确高德担责»] }]

-- 有效 · 同意本条款或使用高德产品服务时，双方对应的效果为同意与使用取较早日起有效至终止
def paragraph_19570 : Clause :=
  clause 19570 "17.1" "33589b64c2b190a0" [
    express .parties .effect .provider [.«同意与使用取较早日起有效至终止»]
      { alternatives := [.«同意本条款», .«使用高德产品服务»] }]

-- 资格 · 丧失民事权利能力行为能力或相关授权时，双方对应的效果为高德服务条款终止
def paragraph_19643 : Clause :=
  clause 19643 "17.1.1" "226227b92543d129" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«丧失民事权利能力行为能力或相关授权»] }] (sources := [19570])

-- 供方 · 高德实际终止提供产品服务时，双方对应的效果为高德服务条款终止
def paragraph_19683 : Clause :=
  clause 19683 "17.1.2" "bd322b975f5508cb" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«高德实际终止提供产品服务»] }] (sources := [19570])

-- 用户 · 用户单方终止使用时，双方对应的效果为高德服务条款终止
def paragraph_19718 : Clause :=
  clause 19718 "17.1.3" "3b4b3aef2bc332dc" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«用户单方终止使用»] }] (sources := [19570])

-- 其他 · 存在其他原因导致终止时，双方对应的效果为高德服务条款终止
def paragraph_19747 : Clause :=
  clause 19747 "17.1.4" "bf8ff5c7e7f809b2" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«存在其他原因导致终止»] }] (sources := [19570])

-- 权利 · 高德服务条款终止时，用户对应的效果为依本条款取得权利许可同步终止、无法续用账号注册资料用户内容等、单独功能按附加条款终止
def paragraph_19767 : Clause :=
  clause 19767 "17.2" "cc92f321a616072d" [
    express .user .effect .provider [.«依本条款取得权利许可同步终止», .«无法续用账号注册资料用户内容等», .«单独功能按附加条款终止»]
      { required := [.«高德服务条款终止»] }]
    (needs := ["单独功能附加条款"])

-- 披露 · 高德服务条款终止，排除法规明确要求披露时，平台无须向用户或指定第三方披露账号信息
def paragraph_19895 : Clause :=
  clause 19895 "17.3" "cd530ca4e33bd97f" [
    express .provider .noDuty .user [.«向用户或指定第三方披露账号信息»]
      { required := [.«高德服务条款终止»],
        excluded := [.«法规明确要求披露»] }]

-- 留存 · 下列两项平台权利在终止后继续
def paragraph_19948 : Clause :=
  clause 19948 "17.4" "b066d466deaf0fd3" [] (reason := "下列两项平台权利在终止后继续")

-- 留存 · 高德服务条款终止，排除法规另有规定或基本功能隐私政策另有规定时，平台可继续保存提交信息并依约使用
def paragraph_19971 : Clause :=
  clause 19971 "17.4.1" "6b6fc5cf39b47d38" [
    express .provider .permission .user [.«继续保存提交信息并依约使用»]
      { required := [.«高德服务条款终止»],
        excluded := [.«法规另有规定», .«基本功能隐私政策另有规定»] }] (sources := [19948])
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 追责 · 高德服务条款终止且过往违反本条款时，平台有权追究过往违约
def paragraph_20033 : Clause :=
  clause 20033 "17.4.2" "5ca183fa531332db" [
    express .provider .power .user [.«追究过往违约»]
      { required := [.«高德服务条款终止», .«过往违反本条款»] }] (sources := [19948])

-- 存续 · 高德服务条款终止时，双方对应的效果为知识产权个人信息担保赔偿免责限责适用法及争议条款始终有效
def paragraph_20071 : Clause :=
  clause 20071 "17.5" "fcf9fd46fb0bfc73" [
    express .parties .effect .provider [.«知识产权个人信息担保赔偿免责限责适用法及争议条款始终有效»]
      { required := [.«高德服务条款终止»] }]

-- 通知 · 平台可用网站公告产品界面邮件短信信函等任一方式通知
def paragraph_20154 : Clause :=
  clause 20154 "18.1" "0829b9d9a7142e27" [
    express .provider .permission .user [.«用网站公告产品界面邮件短信信函等任一方式通知»]]

-- 送达 · 依约公布通知或依约发送通知时，平台对应的效果为公布或发送日视为送达
def paragraph_20246 : Clause :=
  clause 20246 "18.2" "d6c0873ee3e91195" [
    express .provider .effect .user [.«公布或发送日视为送达»] { alternatives := [.«依约公布通知», .«依约发送通知»] },
    express .user .duty .provider [.«通过所列渠道查看通知»]] (sources := [20154])

-- 境外 · 平台对应的效果为并非全语种全球供应
def paragraph_20306 : Clause :=
  clause 20306 "19.1" "75470a9941acc07b" [
    express .provider .effect .user [.«并非全语种全球供应»],
    express .user .ban .provider [.«在境外下载境内地图或在境外传输存储或向境外提供此类数据»],
    express .provider .disclaimer .user [.«保证境外或特定地点适用可用»],
    express .user .ban .provider [.«在产品服务被认定非法之地使用»],
    express .user .liability .provider [.«自愿使用并自负遵守本地法责任»] { required := [.«在境外使用»] }]

-- 法规 · 本条款与适用法规冲突时，平台适用顺序为适用法律法规优先
def paragraph_20493 : Clause :=
  clause 20493 "19.2" "95c22541dc7a6aa2" [
    express .provider .priority .user [.«适用法律法规优先»]
      { required := [.«本条款与适用法规冲突»] }
      (takesPriority := ["本服务条款"]),
    express .parties .effect .provider [.«移出无效不可执行条款其余有效»]
      { required := [.«条款无效或不可执行»] }]
    (needs := ["本服务条款"])

-- 明示 · 双方对应的效果为不另设明文及法规外的权利义务
def paragraph_20610 : Clause :=
  clause 20610 "19.3" "87ed17b992d7c922" [
    express .parties .effect .provider [.«不另设明文及法规外的权利义务»]]

-- 转让 · 为高德继承人及受让人等利益时，平台有权转让全部权利义务
def paragraph_20667 : Clause :=
  clause 20667 "19.4" "c4e4d79887c5b308" [
    express .provider .power .user [.«转让全部权利义务»] { required := [.«为高德继承人及受让人等利益»] }]

-- 翻译 · 双方对应的效果为英译仅供理解双方关系按中文确定
def paragraph_20711 : Clause :=
  clause 20711 "19.5" "70e1ab539db6ad4c" [
    express .parties .effect .provider [.«英译仅供理解双方关系按中文确定»],
    express .provider .priority .user [.«中文服务条款优先»]
      { required := [.«与英文翻译冲突»] }
      (takesPriority := ["英文翻译"])]
    (needs := ["英文翻译"])

-- 联系 · 下列意见建议和权利通知联络渠道
def paragraph_20789 : Clause :=
  clause 20789 "19.6" "cf4b3bf8f0113f77" [] (reason := "下列意见建议和权利通知联络渠道")

-- 客服 · 用户可打客服电话提意见建议
def paragraph_20826 : Clause :=
  clause 20826 "19.6.1" "61c28f1d48599a3f" [
    express .user .permission .provider [.«打客服电话提意见建议»]] (sources := [20789])

-- 邮箱 · 用户可发客服邮件提意见建议
def paragraph_20850 : Clause :=
  clause 20850 "19.6.2" "e3f010c5cfd06d53" [
    express .user .permission .provider [.«发客服邮件提意见建议»]] (sources := [20789])

-- 邮寄 · 用户可邮寄权利通知及资料至北京法务部
def paragraph_20888 : Clause :=
  clause 20888 "19.6.3" "b2a3886531d649ab" [
    express .user .permission .provider [.«邮寄权利通知及资料至北京法务部»]] (sources := [20789])

def agreement : Agreement where
  version := "alibaba-amap-services-cn-ce6efe1706361d99"
  operator := "高德及其关联公司（第5.1条合称，具体功能另核）"
  clauses := [
    paragraph_69, paragraph_564, paragraph_677, paragraph_792,
    paragraph_915, paragraph_1046, paragraph_1175, paragraph_1294,
    paragraph_1366, paragraph_1800, paragraph_1877, paragraph_1943,
    paragraph_1992, paragraph_2072, paragraph_2153, paragraph_2267,
    paragraph_2401, paragraph_2539, paragraph_2742, paragraph_2849,
    paragraph_2921, paragraph_3034, paragraph_3254, paragraph_3356,
    paragraph_3527, paragraph_3658, paragraph_3757, paragraph_3827,
    paragraph_3932, paragraph_4024, paragraph_4169, paragraph_4440,
    paragraph_4559, paragraph_4733, paragraph_4782, paragraph_4836,
    paragraph_4918, paragraph_5031, paragraph_5082, paragraph_5129,
    paragraph_5180, paragraph_5282, paragraph_5390, paragraph_5566,
    paragraph_5693, paragraph_5823, paragraph_5872, paragraph_5916,
    paragraph_5988, paragraph_6010, paragraph_6079, paragraph_6097,
    paragraph_6146, paragraph_6166, paragraph_6208, paragraph_6285,
    paragraph_6309, paragraph_6361, paragraph_6404, paragraph_6521,
    paragraph_6552, paragraph_6913, paragraph_7094, paragraph_7273,
    paragraph_7370, paragraph_7535, paragraph_7678, paragraph_7715,
    paragraph_7747, paragraph_7788, paragraph_7818, paragraph_7872,
    paragraph_7906, paragraph_7923, paragraph_7964, paragraph_7978,
    paragraph_8001, paragraph_8034, paragraph_8057, paragraph_8087,
    paragraph_8124, paragraph_8153, paragraph_8198, paragraph_8218,
    paragraph_8243, paragraph_8274, paragraph_8288, paragraph_8372,
    paragraph_8390, paragraph_8415, paragraph_8438, paragraph_8509,
    paragraph_8543, paragraph_8574, paragraph_8627, paragraph_8663,
    paragraph_8698, paragraph_8745, paragraph_8795, paragraph_8854,
    paragraph_8911, paragraph_8989, paragraph_9032, paragraph_9109,
    paragraph_9159, paragraph_9203, paragraph_9252, paragraph_9578,
    paragraph_9881, paragraph_10042, paragraph_10651, paragraph_10948,
    paragraph_11168, paragraph_11410, paragraph_11964, paragraph_12509,
    paragraph_12653, paragraph_12770, paragraph_12906, paragraph_13232,
    paragraph_13437, paragraph_13683, paragraph_13903, paragraph_14185,
    paragraph_14352, paragraph_14482, paragraph_14596, paragraph_14855,
    paragraph_15379, paragraph_15635, paragraph_15840, paragraph_15964,
    paragraph_16155, paragraph_16313, paragraph_16457, paragraph_16535,
    paragraph_16616, paragraph_16730, paragraph_16865, paragraph_16949,
    paragraph_16991, paragraph_17021, paragraph_17052, paragraph_17086,
    paragraph_17121, paragraph_17157, paragraph_17197, paragraph_17237,
    paragraph_17379, paragraph_17518, paragraph_17550, paragraph_17573,
    paragraph_17604, paragraph_17639, paragraph_17907, paragraph_18139,
    paragraph_18351, paragraph_18550, paragraph_18774, paragraph_18901,
    paragraph_18996, paragraph_19195, paragraph_19264, paragraph_19294,
    paragraph_19324, paragraph_19355, paragraph_19385, paragraph_19409,
    paragraph_19434, paragraph_19462, paragraph_19487, paragraph_19570,
    paragraph_19643, paragraph_19683, paragraph_19718, paragraph_19747,
    paragraph_19767, paragraph_19895, paragraph_19948, paragraph_19971,
    paragraph_20033, paragraph_20071, paragraph_20154, paragraph_20246,
    paragraph_20306, paragraph_20493, paragraph_20610, paragraph_20667,
    paragraph_20711, paragraph_20789, paragraph_20826, paragraph_20850,
    paragraph_20888]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17
