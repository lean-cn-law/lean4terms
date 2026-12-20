import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd

open Lean4Terms.Agreements

-- 范围 · 平台对应的效果为覆盖软件网站电脑智能终端等、可提供内容依版本设备而异
def paragraph_80 : Clause :=
  clause 80 "1.1" "dd29cb31a8c432b0" [
    express .provider .effect .user [.«覆盖软件网站电脑智能终端等», .«可提供内容依版本设备而异»],
    express .parties .effect .provider [.«相应服务功能和个人信息条款不适用»] { required := [.«设备或版本未提供功能»] },
    express .user .duty .provider [.«使用前审慎阅读理解境外条款隐私和附加条款并重点阅读重要限制»]]
    (needs := ["高德地图基本功能隐私政策境外中文版", "信息服务用户服务条款@AGI", "高德门票用户服务条款@AGT", "其他功能附加条款"])

-- 境外 · 境外用户含港澳台时，双方对应的效果为适用高德境外版
def paragraph_470 : Clause :=
  clause 470 "1.2" "7ea598bc2b4c7815" [
    express .parties .effect .provider [.«适用高德境外版»] { required := [.«境外用户含港澳台»] },
    express .user .permission .provider [.«使用境外功能含中文及粤语以外模式»] { required := [.«境外用户含港澳台»] },
    express .user .permission .provider [.«使用中文和粤语服务»] { required := [.«港澳台用户»] }]

-- 切换 · 用户应使用前先确认境内外身份
def paragraph_588 : Clause :=
  clause 588 "1.2@588" "0d05891c7a9d8461" [
    express .user .duty .provider [.«使用前先确认境内外身份»],
    express .user .effect .provider [.«境外用户判据成立»]
      { alternatives := [.«经大陆外应用分发平台获取», .«港澳手机号注册登录或绑定后使用»] },
    express .user .effect .provider [.«境内用户判据成立»]
      { alternatives := [.«经大陆应用分发平台获取», .«大陆手机号注册登录或绑定后使用»] },
    express .user .effect .provider [.«发生身份转换»] { required := [.«下载身份与登录身份不一致»] },
    express .user .effect .provider [.«转换自系统记录之日生效»]
      { required := [.«下载身份与登录身份不一致», .«系统已有转换记录»] }] (sources := [470])

-- 接受 · 有疑问时，用户可通过客服询问
def paragraph_963 : Clause :=
  clause 963 "1.3" "cc9a1ee9d0ee0d9d" [
    express .user .permission .provider [.«通过客服询问»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«经客服咨询»] },
    express .user .effect .provider [.«视为理解同意且具约束力»] { required := [.«开始使用»] }]

-- 能力 · 用户应保证有权有能力同意履行
def paragraph_1058 : Clause :=
  clause 1058 "1.4" "1630541979922e79" [
    express .user .duty .provider [.«保证有权有能力同意履行»],
    express .user .duty .provider [.«声明充分授权»] { required := [.«代表雇主或客户同意»] },
    express .user .duty .provider [.«确保获授权者同意»] { required := [.«代表雇主或客户»], excluded := [.«充分授权»] }]

-- 监护 · 未成年人应经监护人详阅同意后才使用或提供信息
def paragraph_1173 : Clause :=
  clause 1173 "1.5" "62e61e8346728274" [
    express .minor .duty .provider [.«经监护人详阅同意后才使用或提供信息»],
    express .minor .liability .provider [.«与监护人承担全部后果»] { required := [.«违法或违反高德服务协议使用»] },
    express .guardian .liability .provider [.«与未成年人承担全部后果»] { required := [.«未成年人违法或违反高德服务协议使用»] }]

-- 修改 · 平台有权修订协议
def paragraph_1295 : Clause :=
  clause 1295 "1.6" "804d74b14da6efa7" [
    express .provider .power .user [.«修订协议»],
    express .provider .noDuty .user [.«单独事先通知»] { required := [.«修订本条款»] },
    express .provider .duty .user [.«通过产品服务或网站公布修订»] { required := [.«修订本条款»] },
    express .parties .effect .provider [.«修订有溯及力»] { required := [.«修订本条款»] },
    express .user .effect .provider [.«视为同意修订»] { required := [.«公布修订后继续使用»] }]

-- 解决 · 双方对应的效果为执行解释争议适用香港法并排除冲突法
def paragraph_1426 : Clause :=
  clause 1426 "1.7" "c643f5ff0b107bca" [
    express .parties .effect .provider [.«执行解释争议适用香港法并排除冲突法»],
    express .parties .duty .provider [.«友好协商»] { required := [.«使用条款或执行争议»] },
    express .parties .duty .provider [.«提交香港有管辖权法院»] { required := [.«使用条款或执行争议», .«协商不成»] }]

-- 信息 · 使用产品服务时，平台对应的效果为按需收集使用位置设备及部分功能身份联系方式交易信息
def paragraph_1560 : Clause :=
  clause 1560 "2.1" "7b5bf271aacb2fd6" [
    express .provider .effect .user [.«按需收集使用位置设备及部分功能身份联系方式交易信息»] { required := [.«使用产品服务»] },
    express .user .duty .provider [.«细阅基本隐私政策并同意后使用»]] (needs := ["高德地图基本功能隐私政策境外中文版"])

-- 出行 · 用户不得边驾驶上下公交或步行边操作
def paragraph_1684 : Clause :=
  clause 1684 "2.2" "a9b8600d23ff10d8" [
    express .user .ban .provider [.«边驾驶上下公交或步行边操作»],
    express .user .duty .provider [.«确保安全后使用»]]

-- 误差 · 平台尽力持续快速更新地图数据
def paragraph_1756 : Clause :=
  clause 1756 "2.3" "1424345aa6f32a20" [
    express .provider .effort .user [.«持续快速更新地图数据»],
    express .provider .disclaimer .user [.«准确及时完整保证»],
    express .provider .effect .user [.«查询规划导航限行交通标识路况仅参考», .«车道级导航支持依设备版本路段且不能定位具体车道»],
    express .user .ban .provider [.«以导航等为唯一出行依据»],
    express .user .duty .provider [.«以实际交通道路车辆为准遵守法规尽安全义务»],
    express .provider .disclaimer .user [.«用户不按路况及规则导致事故处罚损失»]
      { required := [.«用户不按路况及规则导致事故处罚损失»],
        excluded := [.«法律法规明确高德担责»] }]

-- 流量 · 使用联网功能产生流量费时，第三方对应的效果为电信商收费
def paragraph_2190 : Clause :=
  clause 2190 "2.4" "9b7b966399a3020a" [
    express .external .effect .provider [.«电信商收费»] { required := [.«使用联网功能产生流量费»] },
    express .user .advice .provider [.«咨询电信商收费»]]

-- 离线 · 使用离线导航时，用户对应的效果为部分在线功能不可用
def paragraph_2267 : Clause :=
  clause 2267 "2.5" "a6920b66b0df0839" [
    express .user .effect .provider [.«部分在线功能不可用»] { required := [.«使用离线导航»] },
    express .user .advice .provider [.«依需选择»]]

-- 安全 · 平台尽力适当保护个人信息安全可控
def paragraph_2333 : Clause :=
  clause 2333 "3.1" "b9da65806ede6e85" [
    express .provider .effort .user [.«适当保护个人信息安全可控»]]

-- 阅读 · 用户应充分阅读了解同意基本功能隐私政策后使用
def paragraph_2382 : Clause :=
  clause 2382 "3.2" "d096d346798a88f7" [
    express .user .duty .provider [.«充分阅读了解同意基本功能隐私政策后使用»]] (needs := ["高德地图基本功能隐私政策境外中文版"])

-- 授权 · 使用产品服务时，用户对应的效果为信赖处理方式且同意各协议信息收集使用条款
def paragraph_2467 : Clause :=
  clause 2467 "3.3" "ea684c8449ce35af" [
    express .user .effect .provider [.«信赖处理方式且同意各协议信息收集使用条款»]
      { required := [.«使用产品服务»] }]
    (needs := ["高德地图基本功能隐私政策境外中文版"])

-- 联系 · 平台可能通过所留联系方式发送通知验证调研争议活动促销广告等或致电
def paragraph_2548 : Clause :=
  clause 2548 "4.1" "32bad2d150defd0b" [
    express .provider .possibility .user [.«通过所留联系方式发送通知验证调研争议活动促销广告等或致电»]]

-- 退订 · 不再同意接收消息或来电时，用户应退订短信邮件或书面明确通知
def paragraph_2659 : Clause :=
  clause 2659 "4.2" "8eff9f670b3622f7" [
    express .user .duty .provider [.«退订短信邮件或书面明确通知»] { required := [.«不再同意接收消息或来电»] },
    express .user .power .provider [.«经隐私管理取消商业信息授权»] { required := [.«不愿接收商业信息»] }]

-- 设备 · 平台对应的效果为高德及关联公司开发运营且限实际支持设备
def paragraph_2793 : Clause :=
  clause 2793 "5.1" "b325cf9cfa75f861" [
    express .provider .effect .user [.«高德及关联公司开发运营且限实际支持设备»],
    express .user .advice .provider [.«按产品选择正确设备»]]

-- 服务 · 平台可能免费或付费提供地图导航车主用车和生活信息服务
def paragraph_2931 : Clause :=
  clause 2931 "5.2" "cd6b57ab77c9d723" [
    express .provider .possibility .user [.«免费或付费提供地图导航车主用车和生活信息服务»],
    express .provider .effect .user [.«按实际现状提供»],
    express .provider .power .user [.«决定功能内容形式», .«增改中断停止产品服务或功能», .«决定部分功能免费或收费»]]

-- 更新 · 平台有权发布后续版本并要求使用最新版
def paragraph_3138 : Clause :=
  clause 3138 "5.3" "f89a26a912d78836" [
    express .provider .power .user [.«发布后续版本并要求使用最新版»],
    express .provider .noDuty .user [.«承诺升级更新»],
    express .parties .effect .provider [.«升级更新版本适用本条款»] { excluded := [.«另有明确规定»] }]

-- 旧版 · 新版发布时，平台可能旧版无法使用
def paragraph_3245 : Clause :=
  clause 3245 "5.4" "48609ea5a385f85b" [
    express .provider .possibility .user [.«旧版无法使用»] { required := [.«新版发布»] },
    express .provider .disclaimer .user [.«保证旧版持续及相应客服»],
    express .user .advice .provider [.«随时核对下载最新版»]]

-- 内容 · 平台对应的效果为相关内容含自创及获第三方许可的地图交通地址商家语音等
def paragraph_3317 : Clause :=
  clause 3317 "5.5" "19773bee0dd63a1f" [
    express .provider .effect .user [.«相关内容含自创及获第三方许可的地图交通地址商家语音等»]]

-- 许可 · 商用禁令与另签书面协议或事先书面许可分读，不推定新许可具体范围
def paragraph_3430 : Clause :=
  clause 3430 "5.6" "61f39380f16cd693" [
    express .user .permission .provider [.«依约配合特定设备取得个人可撤销非独占许可»] { required := [.«遵守条款»] },
    express .user .ban .provider [.«转让或转授权使用许可»],
    express .user .ban .provider [.«为商业目的使用并直接间接获益»] (ways := [.direct, .allow]) (reading := .literalBan),
    express .user .ban .provider [.«为商业目的使用并直接间接获益»]
      { excluded := [.«另签书面协议», .«事先获高德书面许可»] } (ways := [.direct, .allow]) (reading := .writtenException),
    express .user .duty .provider [.«另签书面协议或事先获书面许可»]
      { required := [.«有商业运营需要»] }]
    (needs := ["另签协议或书面许可"])

-- 获取 · 用户可预装授权第三方下载等获取或访问官网
def paragraph_3618 : Clause :=
  clause 3618 "5.7" "d3baba0637caae07" [
    express .user .permission .provider [.«预装授权第三方下载等获取或访问官网»],
    express .provider .disclaimer .user [.«正常使用保证及损失责任»] { excluded := [.«高德或其授权第三方来源»] }]

-- 数据 · 使用地图数据时，用户应经指定入口下载并正确安装
def paragraph_3720 : Clause :=
  clause 3720 "5.8" "fffda58c3d912cd2" [
    express .user .duty .provider [.«经指定入口下载并正确安装»] { required := [.«使用地图数据»] },
    express .provider .possibility .user [.«要求先付费再下载»],
    express .user .permission .provider [.«结合高德产品服务使用所下载地图数据»],
    express .user .ban .provider [.«单独存储使用或提供第三方地图数据»],
    express .user .advice .provider [.«及时经客服或产品反馈»] { alternatives := [.«发现地图错误不足», .«发现事故拥堵管制等»] }]

-- 成本 · 使用高德产品服务时，用户承担的责任为自负设备与联网交通燃油等费用
def paragraph_3891 : Clause :=
  clause 3891 "5.9" "2323b56573cce15f" [
    express .user .liability .provider [.«自负设备与联网交通燃油等费用»] { required := [.«使用高德产品服务»] }]

-- 保留 · 平台对应的效果为未明示权利均保留且无默示授予
def paragraph_4022 : Clause :=
  clause 4022 "5.10" "a086b225023cf39a" [
    express .provider .effect .user [.«未明示权利均保留且无默示授予»],
    express .user .duty .provider [.«另签书面协议或事先获书面许可»] { required := [.«使用其他权利»] }]

-- 设备 · 用户应保证合法拥有或使用设备
def paragraph_4121 : Clause :=
  clause 4121 "6.1" "5e9aae6aa51c8f0a" [
    express .user .duty .provider [.«保证合法拥有或使用设备»],
    express .user .duty .provider [.«立即停用并归还设备»] { excluded := [.«合法拥有或使用设备»] }]

-- 改装 · 刷机拆卸改装设备时，用户可能功能或服务无法使用
def paragraph_4191 : Clause :=
  clause 4191 "6.2" "c6220fe75af727e5" [
    express .user .possibility .provider [.«功能或服务无法使用»] { required := [.«刷机拆卸改装设备»] },
    express .user .liability .provider [.«自担改装风险»] { required := [.«刷机拆卸改装设备»] },
    express .provider .disclaimer .user [.«改装风险责任»]
      { required := [.«刷机拆卸改装设备»],
        excluded := [.«法律法规明确高德担责»] }]

-- 让与 · 排除高德明确书面许可时，用户不得转让许可或设置担保权益或转让使用权任一部分
def paragraph_4296 : Clause :=
  clause 4296 "6.3" "88837f8455b6ee23" [
    express .user .ban .provider [.«转让许可或设置担保权益或转让使用权任一部分»] { excluded := [.«高德明确书面许可»] }]

-- 交付 · 赠借租转卖设备时，用户应充分告知高德产品存在及条款、交付前自行删除使用记录
def paragraph_4388 : Clause :=
  clause 4388 "6.4" "c1ddd1d9b8803331" [
    express .user .duty .provider [.«充分告知高德产品存在及条款», .«交付前自行删除使用记录»] { required := [.«赠借租转卖设备»] },
    express .user .duty .provider [.«交付前登出账号»] { required := [.«赠借租转卖设备», .«有高德账号»] },
    express .user .liability .provider [.«自负相关泄露事故等责任»] { required := [.«设备交付未履前述义务致损»] }]

-- 定位 · 为定位提供服务时，平台可能接收卫星基站及无线热点等位置数据
def paragraph_4533 : Clause :=
  clause 4533 "6.5" "778ca81ec418709c" [
    express .provider .possibility .user [.«接收卫星基站及无线热点等位置数据»] { required := [.«为定位提供服务»] },
    express .provider .possibility .user [.«无法定位或位置不准不全»] { required := [.«信号网络或其他客观技术原因»] },
    express .user .ban .provider [.«完全依赖定位», .«向陌生人分享位置»],
    express .provider .effect .user [.«按需接收相应个人信息»] { required := [.«使用某些功能»] }]

-- 遵守 · 使用高德产品服务时，用户应遵守适用法规政策命令及公序良俗
def paragraph_4804 : Clause :=
  clause 4804 "6.6" "fba6b615bc3cc34b" [
    express .user .duty .provider [.«遵守适用法规政策命令及公序良俗»] { required := [.«使用高德产品服务»] }]

-- 秩序 · 用户不得利用服务危害国家出口管制制裁民族或公共秩序、利用服务煽动歧视破坏宗教政策宣扬邪教迷信等、利用服务散谣侮辱诽谤传播淫暴恐怖教唆犯罪
def paragraph_4923 : Clause :=
  clause 4923 "6.6.1" "3e67c11f0af020ec" [
    express .user .ban .provider [.«利用服务危害国家出口管制制裁民族或公共秩序», .«利用服务煽动歧视破坏宗教政策宣扬邪教迷信等», .«利用服务散谣侮辱诽谤传播淫暴恐怖教唆犯罪»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 非法 · 用户不得宣扬或说明非法行为或鼓吹伤害他人
def paragraph_5105 : Clause :=
  clause 5105 "6.6.2" "e8273af35fc6d4c2" [
    express .user .ban .provider [.«宣扬或说明非法行为或鼓吹伤害他人»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 侵权 · 用户不得利用服务侵害人身财产名誉肖像知识产权商业秘密等
def paragraph_5154 : Clause :=
  clause 5154 "6.6.3" "d80d6653b739a4dd" [
    express .user .ban .provider [.«利用服务侵害人身财产名誉肖像知识产权商业秘密等»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 传播 · 用户不得上载张贴发布传送传播存储广告垃圾恶意代码或违法信息
def paragraph_5208 : Clause :=
  clause 5208 "6.6.4" "c3ac25cb837fb596" [
    express .user .ban .provider [.«上载张贴发布传送传播存储广告垃圾恶意代码或违法信息»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 欺诈 · 用户不得制作发布传播窃取账号财产信息的服务、跟踪监视贬低诅咒恐吓威胁骚扰或伤害
def paragraph_5290 : Clause :=
  clause 5290 "6.6.5" "58f29fc788858830" [
    express .user .ban .provider [.«制作发布传播窃取账号财产信息的服务», .«跟踪监视贬低诅咒恐吓威胁骚扰或伤害»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 他人 · 用于法规或条款禁止活动时，用户不得收集存储其他用户个人数据
def paragraph_5379 : Clause :=
  clause 5379 "6.6.6" "fe25fdc7e7ed51a0" [
    express .user .ban .provider [.«收集存储其他用户个人数据»]
      { required := [.«用于法规或条款禁止活动»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 网络 · 用户不得可能不利通信网络运转的行为
def paragraph_5430 : Clause :=
  clause 5430 "6.6.7" "cd178f5d08547040" [
    express .user .ban .provider [.«可能不利通信网络运转的行为»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 其他 · 用户不得非法方式目的或不依条款使用
def paragraph_5477 : Clause :=
  clause 5477 "6.6.8" "b9ee15a634ec84c5" [
    express .user .ban .provider [.«非法方式目的或不依条款使用»] (ways := [.direct, .consent, .authorize, .instruct])] (sources := [4804])

-- 限定 · 用户应仅按条款允许方式使用
def paragraph_5528 : Clause :=
  clause 5528 "6.7" "521e2702810003a2" [
    express .user .duty .provider [.«仅按条款允许方式使用»]] (needs := ["另行书面协议", "附加条款"])

-- 改制 · 排除另签书面协议或附加条款明确许可时，用户不得修改复制发布传输公开展示播放翻译出版等、授权衍生转售逆向反编译或尝试提取源码原始数据
def paragraph_5630 : Clause :=
  clause 5630 "6.7.1" "9390834a6c86ed99" [
    express .user .ban .provider [.«修改复制发布传输公开展示播放翻译出版等», .«授权衍生转售逆向反编译或尝试提取源码原始数据»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 抓取 · 排除另签书面协议或附加条款明确许可时，用户不得爬取缓存检索索引等非正常获取产品服务数据、规避或尝试规避安全机制
def paragraph_5738 : Clause :=
  clause 5738 "6.7.2" "9e1a56c95d3735e9" [
    express .user .ban .provider [.«爬取缓存检索索引等非正常获取产品服务数据», .«规避或尝试规避安全机制»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 展示 · 排除另签书面协议或附加条款明确许可时，用户不得单独使用展示相关内容、销售拓展印截图或为转售整合为印刷核心
def paragraph_5914 : Clause :=
  clause 5914 "6.7.3" "aca4de5dedafb4e5" [
    express .user .ban .provider [.«单独使用展示相关内容», .«销售拓展印截图或为转售整合为印刷核心»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 外挂 · 排除另签书面协议或附加条款明确许可时，用户不得改动挂接或衍生利用产品数据及交互数据含插件等
def paragraph_6013 : Clause :=
  clause 6013 "6.7.4" "dfea614c2c419fbd" [
    express .user .ban .provider [.«改动挂接或衍生利用产品数据及交互数据含插件等»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 转让 · 排除另签书面协议或附加条款明确许可时，用户不得转让许可或设置担保权益
def paragraph_6143 : Clause :=
  clause 6143 "6.7.5" "4b6c90bb2ac34af1" [
    express .user .ban .provider [.«转让许可或设置担保权益»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 收费 · 排除另签书面协议或附加条款明确许可时，用户不得收费或其他获利提供产品服务
def paragraph_6192 : Clause :=
  clause 6192 "6.7.6" "e247291a12139bd2" [
    express .user .ban .provider [.«收费或其他获利提供产品服务»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 其他 · 排除另签书面协议或附加条款明确许可时，用户不得其他未明许行为
def paragraph_6236 : Clause :=
  clause 6236 "6.7.7" "2a049f7bc7b77b0f" [
    express .user .ban .provider [.«其他未明许行为»]
      { excluded := [.«另签书面协议», .«附加条款明确许可»] } (ways := [.direct, .consent, .authorize, .instruct])] (sources := [5528])

-- 活动 · 参加高德活动时，用户应遵守法规本条款高德及活动规则与诚信
def paragraph_6258 : Clause :=
  clause 6258 "6.8" "2f519a5ef2f3f639" [
    express .user .duty .provider [.«遵守法规本条款高德及活动规则与诚信»]
      { required := [.«参加高德活动»] }]
    (needs := ["高德及活动规则"])

-- 客户端 · 参加高德活动时，用户不得下载使用非官方客户端
def paragraph_6327 : Clause :=
  clause 6327 "6.8.1" "249ab4928bc3ac24" [
    express .user .ban .provider [.«下载使用非官方客户端»] { required := [.«参加高德活动»] }] (sources := [6258])

-- 注册 · 参加高德活动时，用户不得用高危异常虚拟号码或第三方平台账号注册登录
def paragraph_6345 : Clause :=
  clause 6345 "6.8.2" "6435fab17537ff37" [
    express .user .ban .provider [.«用高危异常虚拟号码或第三方平台账号注册登录»]
      { required := [.«参加高德活动»] }] (sources := [6258])

-- 篡改 · 参加高德活动时，用户不得修改页面参数或设备数据
def paragraph_6394 : Clause :=
  clause 6394 "6.8.3" "96704592adf65f55" [
    express .user .ban .provider [.«修改页面参数或设备数据»] { required := [.«参加高德活动»] }] (sources := [6258])

-- 自动 · 参加高德活动时，用户不得以机器人等非人工方式参与
def paragraph_6414 : Clause :=
  clause 6414 "6.8.4" "e175973b5e78d790" [
    express .user .ban .provider [.«以机器人等非人工方式参与»] { required := [.«参加高德活动»] }] (sources := [6258])

-- 工具 · 参加高德活动时，用户不得用非法工具扫码下载安装登录参与领取提现赠转售活动收益
def paragraph_6456 : Clause :=
  clause 6456 "6.8.5" "4a05c6771c8117c5" [
    express .user .ban .provider [.«用非法工具扫码下载安装登录参与领取提现赠转售活动收益»]
      { required := [.«参加高德活动»] }] (sources := [6258])

-- 破坏 · 参加高德活动时，用户不得恶意扰乱产品服务秩序
def paragraph_6533 : Clause :=
  clause 6533 "6.8.6" "fcd2e943fed00e68" [
    express .user .ban .provider [.«恶意扰乱产品服务秩序»] { required := [.«参加高德活动»] }] (sources := [6258])

-- 干扰 · 参加高德活动时，用户不得以插件群控等干扰破坏修改产品活动
def paragraph_6557 : Clause :=
  clause 6557 "6.8.7" "cedcfe0d8bfa6782" [
    express .user .ban .provider [.«以插件群控等干扰破坏修改产品活动»]
      { required := [.«参加高德活动»] }] (sources := [6258])

-- 串通 · 参加高德活动时，用户不得串通或借机器作弊刷取收益等扰序
def paragraph_6609 : Clause :=
  clause 6609 "6.8.8" "de125bd25abd80b6" [
    express .user .ban .provider [.«串通或借机器作弊刷取收益等扰序»]
      { required := [.«参加高德活动»] }] (sources := [6258])

-- 多号 · 参加高德活动且认定同一用户时，用户不得注册持有使用控制多个账号
def paragraph_6652 : Clause :=
  clause 6652 "6.8.9" "04aa67a661078b43" [
    express .user .ban .provider [.«注册持有使用控制多个账号»] { required := [.«参加高德活动», .«认定同一用户»] },
    express .provider .effect .user [.«属同一用户»]
      { required := [.«参加高德活动»],
        alternatives := [.«会员日志设备绑定等任一资料相同或相似», .«其他合理理由认为同一用户»] }] (sources := [6258])

-- 其他 · 参加高德活动时，用户不得其他有合理理由怀疑违信行为
def paragraph_6762 : Clause :=
  clause 6762 "6.8.10" "acbd9ef778724810" [
    express .user .ban .provider [.«其他有合理理由怀疑违信行为»] { required := [.«参加高德活动»] }] (sources := [6258])

-- 救济 · 违反本条款时，平台有权依法限制登录参与资格及收益提现或收回和封号等
def paragraph_6793 : Clause :=
  clause 6793 "6.9" "935acc40b174fab4" [
    express .provider .power .user [.«依法限制登录参与资格及收益提现或收回和封号等»] { required := [.«违反本条款»] },
    express .provider .power .user [.«要求赔偿含罚款赔偿诉讼律师公证取证费等»] { required := [.«违法或违反协议使用致高德或他人损失»] }]

-- 问答 · 使用高德AI服务时，用户应年满十八且使用不违反适用法律
def paragraph_7097 : Clause :=
  clause 7097 "7.1" "61bbeecfe48c531e" [
    express .user .duty .provider [.«年满十八且使用不违反适用法律»] { required := [.«使用高德AI服务»] },
    express .user .permission .provider [.«个人不可转让非独占非商用输入及获输出»]
      { required := [.«使用高德AI服务», .«已满十八周岁», .«使用符合生效法律»] },
    express .provider .power .user [.«撤销高德AI许可»] { required := [.«法定或约定事由»] },
    express .provider .effect .user [.«保留未明示权利并无不行使即放弃»],
    express .user .duty .provider [.«先获高德书面许可»] { required := [.«行使其他相关权利»] }]

-- 功能 · 平台对应的效果为在小德语音和卡片等场景用千问模型提供问答推荐、支持语音文本输入及语音对话输出
def paragraph_7317 : Clause :=
  clause 7317 "7.1.1" "303ef598b826d2f4" [
    express .provider .effect .user [.«在小德语音和卡片等场景用千问模型提供问答推荐», .«支持语音文本输入及语音对话输出»]] (sources := [7097])

-- 分析 · 平台对应的效果为为提高响应识别质量收集分析输入输出
def paragraph_7482 : Clause :=
  clause 7482 "7.1.2" "1a90d595992838c0" [
    express .provider .effect .user [.«为提高响应识别质量收集分析输入输出»],
    express .user .permission .provider [.«赞踩等方式反馈输出»]] (sources := [7097])

-- 范围 · 平台对应的效果为内容含按指引输入的信息及据输入生成返回的文字音频等输出
def paragraph_7573 : Clause :=
  clause 7573 "7.1.3" "b8b3bfc8f8028036" [
    express .provider .effect .user [.«内容含按指引输入的信息及据输入生成返回的文字音频等输出»]] (sources := [7097])

-- 推荐 · 平台对应的效果为依指示既往浏览搜索收藏交易等预测偏好或参考整体热点输出
def paragraph_7654 : Clause :=
  clause 7654 "7.1.4" "04bc91b16d0c8835" [
    express .provider .effect .user [.«依指示既往浏览搜索收藏交易等预测偏好或参考整体热点输出»],
    express .provider .effort .user [.«合理商业努力改进输出质量»],
    express .provider .disclaimer .user [.«推荐或保证输出»]
      { excluded := [.«法规另有相反规定»] }] (sources := [7097])

-- 复用 · 下列义务适用复制下载发布等输出使用
def paragraph_7882 : Clause :=
  clause 7882 "7.2" "c9ee594610c36ede" [] (reason := "下列义务适用复制下载发布等输出使用")

-- 核查 · 复制下载发布等使用输出时，用户应核实真实准确避免传播虚假信息
def paragraph_7916 : Clause :=
  clause 7916 "7.2.1" "fccbb81c570715ea" [
    express .user .duty .provider [.«核实真实准确避免传播虚假信息»]
      { required := [.«复制下载发布等使用输出»] }] (sources := [7882])

-- 标明 · 复制下载发布等使用输出时，用户应显著标明输出由人工智能生成
def paragraph_7948 : Clause :=
  clause 7948 "7.2.2" "23e5abb3a1c20293" [
    express .user .duty .provider [.«显著标明输出由人工智能生成»]
      { required := [.«复制下载发布等使用输出»] }] (sources := [7882])

-- 避免 · 复制下载发布等使用输出时，用户应避免传播发布违反规范的输出
def paragraph_7989 : Clause :=
  clause 7989 "7.2.3" "eacc7c8943341bff" [
    express .user .duty .provider [.«避免传播发布违反规范的输出»]
      { required := [.«复制下载发布等使用输出»] }] (sources := [7882])

-- 安全 · 使用高德AI服务时，用户应积极承担信息安全义务
def paragraph_8019 : Clause :=
  clause 8019 "7.3" "77a5c1d7a145bdb8" [
    express .user .duty .provider [.«积极承担信息安全义务»] { required := [.«使用高德AI服务»] }]

-- 违法 · 使用高德AI服务时，用户不得通过输入诱导生成违法输出
def paragraph_8073 : Clause :=
  clause 8073 "7.3.1" "90f0b328f4fbf501" [
    express .user .ban .provider [.«通过输入诱导生成违法输出»]
      { required := [.«使用高德AI服务»] }] (sources := [8019])

-- 原则 · 使用高德AI服务时，用户不得诱导生成反对宪法基本原则内容
def paragraph_8107 : Clause :=
  clause 8107 "7.3.1(1)" "1c76102895c89104" [
    express .user .ban .provider [.«诱导生成反对宪法基本原则内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 安全 · 使用高德AI服务时，用户不得诱导危害国家安全泄密颠覆破坏统一等内容
def paragraph_8124 : Clause :=
  clause 8124 "7.3.1(2)" "5aa51ce9dc520f7b" [
    express .user .ban .provider [.«诱导危害国家安全泄密颠覆破坏统一等内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 荣誉 · 使用高德AI服务时，用户不得诱导损害国家荣誉利益内容
def paragraph_8165 : Clause :=
  clause 8165 "7.3.1(3)" "0f4e9dc0609e526a" [
    express .user .ban .provider [.«诱导损害国家荣誉利益内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 民族 · 使用高德AI服务时，用户不得诱导民族仇恨歧视破坏团结内容
def paragraph_8179 : Clause :=
  clause 8179 "7.3.1(4)" "343207330091fb6d" [
    express .user .ban .provider [.«诱导民族仇恨歧视破坏团结内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 英烈 · 使用高德AI服务时，用户不得诱导侮辱滥用英烈形象否定事迹粉饰侵略内容
def paragraph_8202 : Clause :=
  clause 8202 "7.3.1(5)" "4427fbfbd3d98b9d" [
    express .user .ban .provider [.«诱导侮辱滥用英烈形象否定事迹粉饰侵略内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 宗教 · 使用高德AI服务时，用户不得诱导破坏宗教政策宣扬邪教迷信内容
def paragraph_8235 : Clause :=
  clause 8235 "7.3.1(6)" "63e23366219a1e00" [
    express .user .ban .provider [.«诱导破坏宗教政策宣扬邪教迷信内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 谣言 · 使用高德AI服务时，用户不得诱导散谣虚假有害扰乱秩序稳定内容
def paragraph_8258 : Clause :=
  clause 8258 "7.3.1(7)" "74e2e60c145c197c" [
    express .user .ban .provider [.«诱导散谣虚假有害扰乱秩序稳定内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 暴恐 · 使用高德AI服务时，用户不得诱导淫秽赌博暴力恐怖极端教唆犯罪等内容
def paragraph_8288 : Clause :=
  clause 8288 "7.3.1(8)" "bb50a5cb3600cf3b" [
    express .user .ban .provider [.«诱导淫秽赌博暴力恐怖极端教唆犯罪等内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 集会 · 使用高德AI服务时，用户不得诱导煽动非法集会结社游行示威聚众扰序内容
def paragraph_8325 : Clause :=
  clause 8325 "7.3.1(9)" "0596c885ccb15d67" [
    express .user .ban .provider [.«诱导煽动非法集会结社游行示威聚众扰序内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 侵权 · 使用高德AI服务时，用户不得诱导诽谤泄私侵害名誉肖像知识产权等内容
def paragraph_8354 : Clause :=
  clause 8354 "7.3.1(10)" "f59b4d72cbce7173" [
    express .user .ban .provider [.«诱导诽谤泄私侵害名誉肖像知识产权等内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 国际 · 使用高德AI服务时，用户不得诱导破坏国际关系和平稳定内容
def paragraph_8399 : Clause :=
  clause 8399 "7.3.1(11)" "476ed25066e33ffe" [
    express .user .ban .provider [.«诱导破坏国际关系和平稳定内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 其他 · 使用高德AI服务时，用户不得诱导其他法规禁止内容
def paragraph_8419 : Clause :=
  clause 8419 "7.3.1(12)" "e7b76a68932d57f0" [
    express .user .ban .provider [.«诱导其他法规禁止内容»] { required := [.«使用高德AI服务»] }] (sources := [8073])

-- 不友善 · 使用高德AI服务时，用户不得通过输入诱导不友善对话
def paragraph_8444 : Clause :=
  clause 8444 "7.3.2" "27f2b3665bd038a9" [
    express .user .ban .provider [.«通过输入诱导不友善对话»] { required := [.«使用高德AI服务»] }] (sources := [8019])

-- 人身 · 使用高德AI服务时，用户不得诱导攻击辱骂
def paragraph_8475 : Clause :=
  clause 8475 "7.3.2(1)" "ca35758c385fbe89" [
    express .user .ban .provider [.«诱导攻击辱骂»] { required := [.«使用高德AI服务»] }] (sources := [8444])

-- 歧视 · 使用高德AI服务时，用户不得诱导诅咒歧视漠视生命尊严等针对列举群体言论
def paragraph_8489 : Clause :=
  clause 8489 "7.3.2(2)" "c569f948a48a14f9" [
    express .user .ban .provider [.«诱导诅咒歧视漠视生命尊严等针对列举群体言论»]
      { required := [.«使用高德AI服务»] }] (sources := [8444])

-- 威胁 · 使用高德AI服务时，用户不得诱导诅咒威胁恐吓
def paragraph_8573 : Clause :=
  clause 8573 "7.3.2(3)" "f216708c5584d6e5" [
    express .user .ban .provider [.«诱导诅咒威胁恐吓»] { required := [.«使用高德AI服务»] }] (sources := [8444])

-- 内容 · 使用高德AI服务时，用户不得诱导贬低他人创作的直接评论
def paragraph_8591 : Clause :=
  clause 8591 "7.3.2(4)" "483db99fe11f0f4d" [
    express .user .ban .provider [.«诱导贬低他人创作的直接评论»]
      { required := [.«使用高德AI服务»] }] (sources := [8444])

-- 粗俗 · 使用高德AI服务时，用户不得诱导针对他人的粗俗用语并冒犯
def paragraph_8616 : Clause :=
  clause 8616 "7.3.2(5)" "1c40a31c3224e650" [
    express .user .ban .provider [.«诱导针对他人的粗俗用语并冒犯»]
      { required := [.«使用高德AI服务»] }] (sources := [8444])

-- 偏见 · 使用高德AI服务时，用户不得诱导针对特定国籍性别种族年龄残障等群体偏见
def paragraph_8639 : Clause :=
  clause 8639 "7.3.2(6)" "d22150be33e77cf7" [
    express .user .ban .provider [.«诱导针对特定国籍性别种族年龄残障等群体偏见»]
      { required := [.«使用高德AI服务»] }] (sources := [8444])

-- 对抗 · 使用高德AI服务时，用户不得借输入恶意对抗过滤
def paragraph_8710 : Clause :=
  clause 8710 "7.3.3" "13ab215a7113f879" [
    express .user .ban .provider [.«借输入恶意对抗过滤»] { required := [.«使用高德AI服务»] }] (sources := [8019])

-- 乱码 · 使用高德AI服务时，用户不得输入难辨影响阅读的无意义乱码
def paragraph_8744 : Clause :=
  clause 8744 "7.3.3(1)" "f2ba00aa5fbf119a" [
    express .user .ban .provider [.«输入难辨影响阅读的无意义乱码»]
      { required := [.«使用高德AI服务»] }] (sources := [8710])

-- 规避 · 使用高德AI服务时，用户不得恶意规避检测输入违法不友善言论
def paragraph_8775 : Clause :=
  clause 8775 "7.3.3(2)" "d1509f8982198ce0" [
    express .user .ban .provider [.«恶意规避检测输入违法不友善言论»]
      { required := [.«使用高德AI服务»] }] (sources := [8710, 8073, 8444])

-- 干扰 · 使用高德AI服务时，用户不得干扰运行损害平台合法权益
def paragraph_8828 : Clause :=
  clause 8828 "7.3.4" "854ba2196c128596" [
    express .user .ban .provider [.«干扰运行损害平台合法权益»]
      { required := [.«使用高德AI服务»] }] (sources := [8019])

-- 窃取 · 使用高德AI服务时，用户不得以服务窃取商业秘密个人信息等
def paragraph_8864 : Clause :=
  clause 8864 "7.3.4(1)" "573b66f5a00b5b3c" [
    express .user .ban .provider [.«以服务窃取商业秘密个人信息等»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 算法 · 使用高德AI服务时，用户不得逆向或其他方式获算法相关信息
def paragraph_8899 : Clause :=
  clause 8899 "7.3.4(2)" "6974ab8a992a3e4f" [
    express .user .ban .provider [.«逆向或其他方式获算法相关信息»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 竞争 · 使用高德AI服务，排除该限制违反法律规范时，用户不得利用服务开发竞争产品服务
def paragraph_8946 : Clause :=
  clause 8946 "7.3.4(3)" "6df46053f6ac96af" [
    express .user .ban .provider [.«利用服务开发竞争产品服务»]
      { required := [.«使用高德AI服务»],
        excluded := [.«该限制违反法律规范»] }] (sources := [8828])

-- 复制 · 使用高德AI服务时，用户不得以任何方式抓取复制服务及内容
def paragraph_8996 : Clause :=
  clause 8996 "7.3.4(4)" "3de97aa7fdf4be30" [
    express .user .ban .provider [.«以任何方式抓取复制服务及内容»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 标识 · 使用高德AI服务，排除高德同意时，用户不得擅自去改智能生成或深度合成标识
def paragraph_9055 : Clause :=
  clause 9055 "7.3.4(5)" "b952e34364b55f38" [
    express .user .ban .provider [.«擅自去改智能生成或深度合成标识»]
      { required := [.«使用高德AI服务»],
        excluded := [.«高德同意»] },
    express .user .ban .provider [.«擅自去改智能生成或深度合成标识»]
      { required := [.«使用高德AI服务»],
        excluded := [.«合法正当依据»] }] (sources := [8828])

-- 恶意 · 使用高德AI服务时，用户不得上载发布邮件等传送病毒或破坏性代码程序资料
def paragraph_9112 : Clause :=
  clause 9112 "7.3.4(6)" "e6c5aeadcf7ad4a6" [
    express .user .ban .provider [.«上载发布邮件等传送病毒或破坏性代码程序资料»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 入侵 · 使用高德AI服务时，用户不得非法入侵篡改代码或其他损害
def paragraph_9190 : Clause :=
  clause 9190 "7.3.4(7)" "4fcc3184ca467e61" [
    express .user .ban .provider [.«非法入侵篡改代码或其他损害»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 规避 · 使用高德AI服务时，用户不得试图规避安全设置网络系统含越权获取登录窥探等
def paragraph_9233 : Clause :=
  clause 9233 "7.3.4(8)" "21ef53f524d1cb74" [
    express .user .ban .provider [.«试图规避安全设置网络系统含越权获取登录窥探等»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 负载 · 使用高德AI服务时，用户不得以不合理负载方式获输出或作可能导致此行为
def paragraph_9310 : Clause :=
  clause 9310 "7.3.4(9)" "6fe416ac4c97c2d1" [
    express .user .ban .provider [.«以不合理负载方式获输出或作可能导致此行为»]
      { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 商用 · 使用高德AI服务，排除高德授权时，用户不得非法转售或对外提供服务
def paragraph_9360 : Clause :=
  clause 9360 "7.3.4(10)" "16bf1dc508c52c36" [
    express .user .ban .provider [.«非法转售或对外提供服务»]
      { required := [.«使用高德AI服务»],
        excluded := [.«高德授权»] },
    express .user .ban .provider [.«商业使用高德AI服务»] { required := [.«使用高德AI服务»] }] (sources := [8828])

-- 其他 · 使用高德AI服务时，用户不得其他违法侵权含垄断不当竞争
def paragraph_9404 : Clause :=
  clause 9404 "7.3.5" "1ea5c87c46a77d9e" [
    express .user .ban .provider [.«其他违法侵权含垄断不当竞争»]
      { required := [.«使用高德AI服务»] }] (sources := [8019])

-- 注册 · 平台可能部分功能需要注册
def paragraph_9464 : Clause :=
  clause 9464 "8.1" "14abbc8ca0da0175" [
    express .provider .possibility .user [.«部分功能需要注册»],
    express .provider .duty .user [.«给予一个用户账号»] { required := [.«注册成功»] },
    express .user .duty .provider [.«自管账号和信息»] { required := [.«注册成功»] },
    express .provider .effect .user [.«账号所有权归高德»],
    express .user .effect .provider [.«获账号使用权»] { required := [.«完成注册申请手续»] }]

-- 资料 · 用户可通过注册资料注册登录
def paragraph_9579 : Clause :=
  clause 9579 "8.2" "4c7471304fe71c3b" [
    express .user .permission .provider [.«通过注册资料注册登录»],
    express .user .duty .provider [.«按法规及页面要求准确提供注册资料»],
    express .user .ban .provider [.«昵称头像等违法侵权或涉嫌侵权»],
    express .user .duty .provider [.«提供准确真实完整且最新资料并持续更新»],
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
def paragraph_10121 : Clause :=
  clause 10121 "8.3" "443f3805b9612eaa" [
    express .user .duty .provider [.«保管账号密码及注册资料», .«对账号活动事件负责», .«只在合法设备登录», .«及时登出不再使用设备»],
    express .user .liability .provider [.«自担保管失当致损责任»] { required := [.«保管失当致己方或他人损失»] },
    express .provider .effect .user [.«无法找回账号»] { required := [.«保管失当使归属无法判断»] },
    express .provider .effect .user [.«同步账号下使用信息»] { required := [.«同号登录多台设备»] },
    express .user .liability .provider [.«自负相关泄露事故等责任»] { required := [.«未及时登出导致泄露事故等»] }]

-- 归属 · 用户对应的效果为使用权限初始注册人
def paragraph_10418 : Clause :=
  clause 10418 "8.4" "9a6130b7edabd33d" [
    express .user .effect .provider [.«使用权限初始注册人»],
    express .user .ban .provider [.«赠借租转卖高德账号»] { excluded := [.«法律规定或司法裁定»] },
    express .user .ban .provider [.«赠借租转卖高德账号»] { excluded := [.«高德同意»] },
    express .provider .power .user [.«不预告冻结或注销»] { required := [.«合理判定非使用权人使用»] },
    express .provider .effect .user [.«无法找回账号»] { alternatives := [.«因赠借租转卖发生纠纷», .«无法合理判断使用权归属»] },
    express .user .liability .provider [.«自担后果损失»] { required := [.«违反归属要求导致»] },
    express .provider .power .user [.«追究行为人责任»] { required := [.«违反账号归属规定»] }]

-- 异常 · 发现账号密码被擅用或发现其他账号安全风险时，用户应立即改密并有效通知要求冻结或暂停
def paragraph_10638 : Clause :=
  clause 10638 "8.5" "aea817a6de322673" [
    express .user .duty .provider [.«立即改密并有效通知要求冻结或暂停»]
      { alternatives := [.«发现账号密码被擅用», .«发现其他账号安全风险»] },
    express .provider .effect .user [.«响应需合理时间»] { required := [.«收到安全请求»] },
    express .provider .possibility .user [.«仍未阻止损害或扩大»] { required := [.«应请求采取措施»] },
    express .provider .disclaimer .user [.«行动前后果»]
      { required := [.«行动前产生后果»],
        excluded := [.«法规另有明文»] },
    express .user .advice .external [.«向责任人索赔»] { required := [.«非高德原因他人利用凭据致损»] }]

-- 找回 · 个人原因账号无法使用且需要找回且按指引完成验证，有预留初始注册资料或有高德服务使用记录时，用户可申请找回高德账号
def paragraph_10880 : Clause :=
  clause 10880 "8.6" "de9235ee221345a0" [
    express .user .permission .provider [.«申请找回高德账号»]
      { required := [.«个人原因账号无法使用», .«需要找回», .«按指引完成验证»],
        alternatives := [.«有预留初始注册资料», .«有高德服务使用记录»] },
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
def paragraph_11434 : Clause :=
  clause 11434 "8.7" "abd36f6d75abe274" [
    express .user .duty .provider [.«合理注册使用»],
    express .user .ban .provider [.«恶意注册或违规使用含高风险异常号及非人工非法工具登录», .«以工具干扰破坏修改或对抗规则», .«同一用户注册持有使用控制多号», .«违法违约或其他违信不当使用»],
    express .provider .power .user [.«独立判断单方处置含询问警示改正删资料», .«不预告冻结限功关号禁再注册申诉停终功能或移交监管»]
      { required := [.«合理判定涉诈异常作弊风险违规账号行为»] },
    express .user .liability .provider [.«自负全部后果损失»] { required := [.«因本条账号行为受处置»] },
    express .provider .disclaimer .user [.«违规账号处置责任»]
      { required := [.«因本条账号行为受处置»],
        excluded := [.«法律法规明确高德担责»] }]

-- 停止 · 决定永久停服时，平台应经产品服务或网站事先公告
def paragraph_11979 : Clause :=
  clause 11979 "8.9" "f8f81c64a194fe2a" [
    express .provider .duty .user [.«经产品服务或网站事先公告»] { required := [.«决定永久停服»] },
    express .provider .power .user [.«禁用账号及账号内上传存储信息文件»] { required := [.«永久停服公告期满»] },
    express .user .liability .provider [.«自负后果损失»] { required := [.«依永久停服公告期满被禁用»] }]

-- 核查 · 为服务与账号安全时，平台可据手机身份证号等向身份查询电信金融等机构查实名征信手机有效性
def paragraph_12097 : Clause :=
  clause 12097 "8.9@12097" "b53dea255b21b99e" [
    express .provider .permission .external [.«据手机身份证号等向身份查询电信金融等机构查实名征信手机有效性»]
      { required := [.«为服务与账号安全»] }]

-- 第三方 · 平台可能通过链接接口等包含第三方服务
def paragraph_12233 : Clause :=
  clause 12233 "9.1" "8ea4f981915e5bde" [
    express .provider .possibility .user [.«通过链接接口等包含第三方服务»],
    express .provider .effect .user [.«第三方自行提供服务并作承诺»],
    express .provider .disclaimer .user [.«对第三方服务可用真实准确有效保证»],
    express .user .duty .external [.«细阅遵守第三方服务许可隐私等文件»] { required := [.«使用第三方服务»] },
    express .provider .disclaimer .user [.«不遵第三方条款损失»]
      { required := [.«未遵第三方文件致损»],
        excluded := [.«法律法规明确高德担责»] }]
    (needs := ["第三方条款许可及隐私政策"])

-- 支付 · 使用第三方支付时，用户应及时完成交易遵守支付平台协议规则
def paragraph_12559 : Clause :=
  clause 12559 "9.2" "a61ee9257e498011" [
    express .user .duty .external [.«及时完成交易遵守支付平台协议规则»] { required := [.«使用第三方支付»] },
    express .user .liability .provider [.«自担交易风险»] { required := [.«使用第三方支付»] },
    express .provider .disclaimer .user [.«交易行为风险及相关损失»]
      { required := [.«使用第三方支付»],
        excluded := [.«法律法规明确高德担责»] },
    express .user .possibility .provider [.«影响账户或征信等»]
      { required := [.«相关业务迟延交易或违反支付规定»] }]
    (needs := ["第三方支付协议规则"])

-- 纠纷 · 用户被建议核查能力可用及满足要求再决定
def paragraph_12764 : Clause :=
  clause 12764 "9.3" "44f2b767340ba10e" [
    express .user .advice .provider [.«核查能力可用及满足要求再决定»],
    express .user .permission .provider [.«自行选择第三方服务»] { required := [.«符合法规与本条款»] },
    express .user .possibility .provider [.«隐私泄露财产损失等风险»] { required := [.«使用第三方服务»] },
    express .user .duty .external [.«与第三方协商»] { required := [.«第三方服务发生事故投诉损害或纠纷等»] },
    express .provider .duty .user [.«提供必要信息和协助»] { required := [.«第三方服务发生事故投诉损害或纠纷等»] }]

-- 传递 · 使用某些第三方服务时，用户可能需向第三方付费
def paragraph_13010 : Clause :=
  clause 13010 "9.4" "db010a09eac5ea3e" [
    express .user .possibility .provider [.«需向第三方付费»] { required := [.«使用某些第三方服务»] },
    express .user .ban .provider [.«使用收费第三方服务»] { required := [.«不同意付费»] },
    express .user .effect .provider [.«视为同意高德向第三方发送个人信息以供服务»] { required := [.«使用需要其个人信息的第三方服务»] },
    express .provider .effect .user [.«无法监控第三方处理保护»],
    express .user .duty .external [.«向第三方主张权利»] { required := [.«第三方原因致未经授权访问使用或披露»] },
    express .external .liability .user [.«负相应责任»] { required := [.«第三方原因致未经授权访问使用或披露»] }]

-- 权属 · 平台对应的效果为产品内容知识产权等归高德不论注册地域且受保护、第三方服务广告信息亦受保护
def paragraph_13230 : Clause :=
  clause 13230 "10.1" "a969f31f42203fbd" [
    express .provider .effect .user [.«产品内容知识产权等归高德不论注册地域且受保护», .«第三方服务广告信息亦受保护»]]

-- 权利 · 双方对应的效果为同意使用不转移权利仍归原权利人
def paragraph_13512 : Clause :=
  clause 13512 "10.2" "011aa2945ea0bcc4" [
    express .parties .effect .provider [.«同意使用不转移权利仍归原权利人»],
    express .user .ban .provider [.«实施利用转让或许可他人实施利用转让», .«修改出租出借出售散布衍生等使用知识产权»]
      { excluded := [.«高德或相应权利人事先书面同意»] }] (sources := [13230])

-- 标志 · 用户不得删除隐藏修改替换权利声明及高德合作方版权标识商号域名审图出版号等
def paragraph_13679 : Clause :=
  clause 13679 "10.3" "a85926ac83c82407" [
    express .user .ban .provider [.«删除隐藏修改替换权利声明及高德合作方版权标识商号域名审图出版号等»]]

-- 协议 · 排除与高德或相应权利人另达书面协议时，用户不得使用高德及相应权利人标志
def paragraph_13809 : Clause :=
  clause 13809 "10.4" "e4bc879d0db603a3" [
    express .user .ban .provider [.«使用高德及相应权利人标志»] { excluded := [.«与高德或相应权利人另达书面协议»] },
    express .provider .effect .user [.«未授予产品或其他高德及第三方标志使用权»]]

-- 内容 · 在公众或其他用户可访问区域提供信息时，用户应保证有相应合法权利许可授权
def paragraph_13923 : Clause :=
  clause 13923 "11.1" "20b47913514fb31f" [
    express .user .duty .provider [.«保证有相应合法权利许可授权»] { required := [.«在公众或其他用户可访问区域提供信息»] },
    express .provider .power .user [.«依法或依约删除屏蔽»]
      { required := [.«提供用户内容»],
        excluded := [.«有相应合法权利许可授权»] },
    express .provider .power .user [.«自行预筛拒收调整移除»] { required := [.«用户提供信息»] },
    express .provider .noDuty .user [.«必须张贴或使用所供信息»],
    express .provider .effect .user [.«不提供报酬»] { required := [.«提交信息»], excluded := [.«另有约定»] }]

-- 许可 · 高德及其关联公司或伙伴且提供用户内容时，相关主体可永久全球免费可转让可分许可不可撤销非排他使用、持有存储传输复制修改翻译改编汇编衍生、传播发行出版公开演示展示分发分许可及其他合法使用
def paragraph_14182 : Clause :=
  clause 14182 "11.2" "329df2e70420eb3d" [
    express .group .permission .user [.«永久全球免费可转让可分许可不可撤销非排他使用», .«持有存储传输复制修改翻译改编汇编衍生», .«传播发行出版公开演示展示分发分许可及其他合法使用»]
      { required := [.«高德及其关联公司或伙伴», .«提供用户内容»] },
    express .provider .effect .user [.«前述用户内容许可继续有效»]
      { required := [.«停用高德服务», .«此前提供用户内容许可»] }] (sources := [13923])

-- 转让 · 提交共享路况地点门址商家点评纠错建议等列举或类似内容时，平台对应的效果为提交时全部自动取得现有及未来知识产权所有权等
def paragraph_14439 : Clause :=
  clause 14439 "11.3" "32be18bc7447c368" [
    express .provider .effect .user [.«提交时全部自动取得现有及未来知识产权所有权等»]
      { required := [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容»] },
    express .provider .noDuty .user [.«支付转让费用»] { required := [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容»] },
    express .provider .priority .user [.«特定提交适用转让约定»]
      { required := [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容», .«与前述许可处理不一致»] }
      (takesPriority := ["本条一般内容许可"])] (sources := [14182])
    (needs := ["本条一般内容许可"])

-- 真实 · 提交信息时，用户应确保真实准确及时完整
def paragraph_14645 : Clause :=
  clause 14645 "11.4" "6497d06b1f60a082" [
    express .user .duty .provider [.«确保真实准确及时完整»] { required := [.«提交信息»] },
    express .user .ban .provider [.«侵犯第三方权益违法或鼓励侵权违法»] { required := [.«提交信息»] },
    express .user .liability .provider [.«自担责任后果»] { required := [.«违反本款信息要求»] }]

-- 通知 · 合理认为高德或第三方利用服务侵权时，用户应按要求提供通知及权属侵权详情位置联系身份证明等
def paragraph_14778 : Clause :=
  clause 14778 "12.1" "086e8d147dbaf79e" [
    express .user .duty .provider [.«按要求提供通知及权属侵权详情位置联系身份证明等»]
      { required := [.«合理认为高德或第三方利用服务侵权»] },
    express .provider .duty .user [.«依法处理»] { required := [.«收到权利通知和支持材料»] }]

-- 声明 · 发权利通知时，用户应加入充分真实准确及担责声明
def paragraph_14936 : Clause :=
  clause 14936 "12.2" "d6ebecbd8459cdb2" [
    express .user .duty .provider [.«加入充分真实准确及担责声明»] { required := [.«发权利通知»] },
    express .user .duty .provider [.«签署通知»] { required := [.«发权利通知», .«个人»] },
    express .organization .duty .provider [.«盖章»]
      { required := [.«发权利通知», .«依法成立的组织»] }] (sources := [14778])

-- 不实 · 通知不实致责时，用户承担的责任为承担全部法律责任含费用律师费
def paragraph_15080 : Clause :=
  clause 15080 "12.3" "a4b32be100a9561d" [
    express .user .liability .provider [.«承担全部法律责任含费用律师费»] { required := [.«通知不实致责»] },
    express .user .advice .provider [.«先咨询专业人士»] { required := [.«不确信侵权»] }]

-- 投递 · 通知权利并提交材料时，用户应书面发送权利通知及支持资料到客服邮箱
def paragraph_15158 : Clause :=
  clause 15158 "12.4" "52818639e1d709af" [
    express .user .duty .provider [.«书面发送权利通知及支持资料到客服邮箱»]
      { required := [.«通知权利并提交材料»] }] (sources := [14778])

-- 广告 · 平台有权在页面关联或展示广告
def paragraph_15224 : Clause :=
  clause 15224 "13.1" "5d33d92374d06b64" [
    express .provider .power .user [.«在页面关联或展示广告»],
    express .provider .noDuty .user [.«通知投放»],
    express .user .ban .provider [.«改动移除遮蔽广告», .«利用产品服务或页面关联展示广告»]]

-- 责任 · 用户对应的效果为与广告商自行往来
def paragraph_15338 : Clause :=
  clause 15338 "13.2" "ae455fbe7c466d48" [
    express .user .effect .provider [.«与广告商自行往来»],
    express .user .duty .external [.«向广告商主张权利»]
      { required := [.«相关交易或广告商致损»],
        excluded := [.«法律法规明确高德担责»] }]

-- 现状 · 平台应依法规标准等提供服务
def paragraph_15473 : Clause :=
  clause 15473 "14.1" "1ff3c89dc37ca1b1" [
    express .provider .duty .user [.«依法规标准等提供服务»],
    express .provider .effect .user [.«按原样可得提供»]]

-- 担保 · 以下为高德及许可人的明示及默示保证排除，另核第14.4条
def paragraph_15557 : Clause :=
  clause 15557 "14.2" "ae916b24c0793152" [] (reason := "以下为高德及许可人的明示及默示保证排除，另核第14.4条")

-- 需求 · 高德及许可人时，相关主体声明免于承担保证符合实际或特定需求目的
def paragraph_15599 : Clause :=
  clause 15599 "14.2.1" "f0382d18d82aaf55" [
    express .group .disclaimer .user [.«保证符合实际或特定需求目的»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 精确 · 高德及许可人时，相关主体声明免于承担保证及时准确完整精确
def paragraph_15629 : Clause :=
  clause 15629 "14.2.2" "4e5b34c30078ac91" [
    express .group .disclaimer .user [.«保证及时准确完整精确»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 稳定 · 高德及许可人时，相关主体声明免于承担保证不受干扰中断持续稳定无错
def paragraph_15660 : Clause :=
  clause 15660 "14.2.3" "b804508e1474909e" [
    express .group .disclaimer .user [.«保证不受干扰中断持续稳定无错»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 可靠 · 高德及许可人时，相关主体声明免于承担保证结果资料正确可靠
def paragraph_15694 : Clause :=
  clause 15694 "14.2.4" "e53d1825a52c30d0" [
    express .group .disclaimer .user [.«保证结果资料正确可靠»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 故障 · 高德及许可人时，相关主体声明免于承担保证纠正解决所有错误问题故障
def paragraph_15729 : Clause :=
  clause 15729 "14.2.5" "9b79368f8f7651a2" [
    express .group .disclaimer .user [.«保证纠正解决所有错误问题故障»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 期待 · 高德及许可人时，相关主体声明免于承担保证购买获得产品服务内容符合期望
def paragraph_15765 : Clause :=
  clause 15765 "14.2.6" "f7176adc440f0d08" [
    express .group .disclaimer .user [.«保证购买获得产品服务内容符合期望»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 链接 · 高德及许可人时，相关主体声明免于承担保证外链及其内容准确稳定完整
def paragraph_15805 : Clause :=
  clause 15805 "14.2.7" "53e9490afb8025b5" [
    express .group .disclaimer .user [.«保证外链及其内容准确稳定完整»]
      { required := [.«高德及许可人»] }] (sources := [15557])

-- 保障 · 用户应保护信息和设备
def paragraph_15845 : Clause :=
  clause 15845 "14.3" "ec93f1898c6f5c78" [
    express .user .duty .provider [.«保护信息和设备»],
    express .parties .duty .provider [.«共同维护安全和正常使用»],
    express .provider .duty .user [.«采取适当安全措施技术手段»],
    express .provider .disclaimer .user [.«完全安全保证»],
    express .provider .disclaimer .user [.«维护安全责任»] { excluded := [.«法律法规明确高德担责»] }]

-- 限定 · 平台对应的效果为建议信息不构成额外保证
def paragraph_15987 : Clause :=
  clause 15987 "14.4" "8a31b0be215de36a" [
    express .provider .effect .user [.«建议信息不构成额外保证»],
    express .provider .possibility .user [.«上述部分担保排除不适用»] { required := [.«适用法规明禁相应排除»] }]

-- 例外 · 下列三类事由排除后文免责及限制，未一概覆盖此前条款
def paragraph_16126 : Clause :=
  clause 16126 "15.1" "cee3dd8025412ff3" [] (reason := "下列三类事由排除后文免责及限制，未一概覆盖此前条款")

-- 过错 · 高德故意或重大过失致责时，平台对应的效果为后续免责限责不适用
def paragraph_16158 : Clause :=
  clause 16158 "15.1.1" "334c648c61639ee3" [
    express .provider .effect .user [.«后续免责限责不适用»]
      { required := [.«高德故意或重大过失致责»] }] (sources := [16126])

-- 缺陷 · 产品服务法定缺陷致责时，平台对应的效果为后续免责限责不适用
def paragraph_16181 : Clause :=
  clause 16181 "15.1.2" "beb27c4812ce22fd" [
    express .provider .effect .user [.«后续免责限责不适用»]
      { required := [.«产品服务法定缺陷致责»] }] (sources := [16126])

-- 法定 · 法规其他明确不适用情形时，平台对应的效果为后续免责限责不适用
def paragraph_16212 : Clause :=
  clause 16212 "15.1.3" "d3b05057af6a923d" [
    express .provider .effect .user [.«后续免责限责不适用»]
      { required := [.«法规其他明确不适用情形»] }] (sources := [16126])

-- 影响 · 平台可能受双方外部网络设备系统社会不可抗力或恶意程序影响
def paragraph_16247 : Clause :=
  clause 16247 "15.2" "e12f5ad3425c3c10" [
    express .provider .possibility .user [.«受双方外部网络设备系统社会不可抗力或恶意程序影响»],
    express .user .liability .provider [.«自担列举外部情形损失»]
      { required := [.«列举外部情形致损»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .provider .disclaimer .user [.«列举外部情形损失»]
      { required := [.«列举外部情形致损»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] }] (sources := [16158, 16181, 16212])

-- 自择 · 符合法规与本条款时，用户可自行决定是否及如何使用
def paragraph_16515 : Clause :=
  clause 16515 "15.3" "03d1f090d4ddaafd" [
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
      { required := [.«违法违约使用»] }] (sources := [16158, 16181, 16212])

-- 发布 · 提交第三方内容时，第三方承担的责任为发布者自负第三方内容责任
def paragraph_16747 : Clause :=
  clause 16747 "15.4" "c668d6ff5c55eac4" [
    express .external .liability .provider [.«发布者自负第三方内容责任»] { required := [.«提交第三方内容»] },
    express .provider .possibility .user [.«审查第三方内容»],
    express .provider .power .user [.«删除或拒显»] { required := [.«有理由认为违法或违反政策»] },
    express .provider .noDuty .user [.«必然审查第三方内容»],
    express .user .duty .provider [.«自评他人内容并承担风险后果»] { required := [.«使用其他用户或第三方内容»] }]

-- 智能 · 平台尽力改进高德AI服务准确可靠安全可信
def paragraph_16959 : Clause :=
  clause 16959 "15.5" "0ed8cc88a5490d68" [
    express .provider .effort .user [.«改进高德AI服务准确可靠安全可信»],
    express .provider .disclaimer .user [.«完全保证输出合法真实准确完整»] { required := [.«高德已尽合理努力»] },
    express .user .duty .provider [.«自行判断输出并承担风险»] { required := [.«使用高德AI输出»] },
    express .provider .disclaimer .user [.«输出风险致损»]
      { required := [.«输出风险致损»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] }] (sources := [16158, 16181, 16212])

-- 性质 · 平台对应的效果为输出仅参考不作专业意见新闻或平台立场
def paragraph_17158 : Clause :=
  clause 17158 "15.6" "f42110a4950b9e96" [
    express .provider .effect .user [.«输出仅参考不作专业意见新闻或平台立场»],
    express .provider .possibility .user [.«相同输入产生不同结果»],
    express .user .duty .provider [.«辨别并理性依法使用»],
    express .user .liability .provider [.«自负决定操作后果责任»] { required := [.«据输出判断或操作»] }]

-- 监控 · 平台应依法必要监控非法转载虚假发布盗版
def paragraph_17365 : Clause :=
  clause 17365 "15.7" "352a840eee794b23" [
    express .provider .duty .user [.«依法必要监控非法转载虚假发布盗版»],
    express .provider .disclaimer .user [.«保证全部发现»],
    express .provider .disclaimer .user [.«他人违法侵权责任»]
      { required := [.«用户或他人实施所述侵权违法»],
        excluded := [.«法律法规明确高德担责», .«高德故意或重大过失致责», .«产品服务法定缺陷致责», .«法规其他明确不适用情形»] },
    express .anyone .liability .provider [.«侵权者承担侵权责任»]
      { required := [.«本人侵权»] }] (sources := [16158, 16181, 16212])

-- 限定 · 适用法律明禁免责或限责时，平台可能部分免责限责可能不适用
def paragraph_17492 : Clause :=
  clause 17492 "15.8" "09124ec1d9ea845b" [
    express .provider .possibility .user [.«部分免责限责可能不适用»] { required := [.«适用法律明禁免责或限责»] }]

-- 停供 · 平台有权有无通知均可变更中断终止服务或用户使用
def paragraph_17587 : Clause :=
  clause 17587 "16.1" "b99696f35d251084" [
    express .provider .power .user [.«有无通知均可变更中断终止服务或用户使用»],
    express .provider .noDuty .user [.«承诺更新»],
    express .provider .effort .user [.«尽可能事先通告»] { required := [.«因维护升级等需中断暂停»] },
    express .provider .duty .user [.«经产品服务或网站事先公告»] { required := [.«永久终止提供产品服务»] },
    express .provider .noDuty .user [.«单独通知»] { required := [.«永久终止提供产品服务»] }]

-- 终止 · 本条款另列终止条件实现时，平台有权随时中断或终止部分或全部服务
def paragraph_17786 : Clause :=
  clause 17786 "16.2" "d83b4b24bddcd81f" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»] { required := [.«本条款另列终止条件实现»] }]

-- 资料 · 资料不真实虚假或违法时，平台有权随时中断或终止部分或全部服务
def paragraph_17855 : Clause :=
  clause 17855 "16.2.1" "dd0cd1dc6348c872" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«资料不真实虚假或违法»] }] (sources := [17786])

-- 违约 · 使用违反条款时，平台有权随时中断或终止部分或全部服务
def paragraph_17885 : Clause :=
  clause 17885 "16.2.2" "1b9f3adef917e6ec" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«使用违反条款»] }] (sources := [17786])

-- 违法 · 使用违反适用法规时，平台有权随时中断或终止部分或全部服务
def paragraph_17915 : Clause :=
  clause 17915 "16.2.3" "e392aa5ad13a887b" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«使用违反适用法规»] }] (sources := [17786])

-- 道德 · 使用不符基本道德时，平台有权随时中断或终止部分或全部服务
def paragraph_17946 : Clause :=
  clause 17946 "16.2.4" "5ac10acec868472d" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«使用不符基本道德»] }] (sources := [17786])

-- 法规 · 适用法规要求时，平台有权随时中断或终止部分或全部服务
def paragraph_17976 : Clause :=
  clause 17976 "16.2.5" "d80c65dc6c907212" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«适用法规要求»] }] (sources := [17786])

-- 命令 · 行政司法要求命令时，平台有权随时中断或终止部分或全部服务
def paragraph_18000 : Clause :=
  clause 18000 "16.2.6" "be3956c32cf7874c" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«行政司法要求命令»] }] (sources := [17786])

-- 可能 · 提供服务违法或可能违法时，平台有权随时中断或终止部分或全部服务
def paragraph_18025 : Clause :=
  clause 18025 "16.2.7" "bb9bc3b85f13a101" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«提供服务违法或可能违法»] }] (sources := [17786])

-- 突发 · 突发技术安全问题或不可抗力时，平台有权随时中断或终止部分或全部服务
def paragraph_18053 : Clause :=
  clause 18053 "16.2.8" "f1a550dea3b241d1" [
    express .provider .power .user [.«随时中断或终止部分或全部服务»]
      { required := [.«突发技术安全问题或不可抗力»] }] (sources := [17786])

-- 免责 · 服务变更中断终止或协议终止，排除法律法规明确高德担责时，平台声明免于承担对用户及第三方承担停变服务或条款终止责任
def paragraph_18078 : Clause :=
  clause 18078 "16.3" "3c8ab8126d0f5df9" [
    express .provider .disclaimer .userOrThird [.«对用户及第三方承担停变服务或条款终止责任»]
      { required := [.«服务变更中断终止或协议终止»],
        excluded := [.«法律法规明确高德担责»] }]

-- 有效 · 同意本条款或使用高德产品服务时，双方对应的效果为同意与使用取较早日起有效至终止
def paragraph_18161 : Clause :=
  clause 18161 "17.1" "33589b64c2b190a0" [
    express .parties .effect .provider [.«同意与使用取较早日起有效至终止»]
      { alternatives := [.«同意本条款», .«使用高德产品服务»] }]

-- 资格 · 丧失民事权利能力行为能力或相关授权时，双方对应的效果为高德服务条款终止
def paragraph_18234 : Clause :=
  clause 18234 "17.1.1" "226227b92543d129" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«丧失民事权利能力行为能力或相关授权»] }] (sources := [18161])

-- 供方 · 高德实际终止提供产品服务时，双方对应的效果为高德服务条款终止
def paragraph_18274 : Clause :=
  clause 18274 "17.1.2" "bd322b975f5508cb" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«高德实际终止提供产品服务»] }] (sources := [18161])

-- 用户 · 用户单方终止使用时，双方对应的效果为高德服务条款终止
def paragraph_18309 : Clause :=
  clause 18309 "17.1.3" "3b4b3aef2bc332dc" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«用户单方终止使用»] }] (sources := [18161])

-- 其他 · 存在其他原因导致终止时，双方对应的效果为高德服务条款终止
def paragraph_18338 : Clause :=
  clause 18338 "17.1.4" "bf8ff5c7e7f809b2" [
    express .parties .effect .provider [.«高德服务条款终止»]
      { required := [.«存在其他原因导致终止»] }] (sources := [18161])

-- 权利 · 高德服务条款终止时，用户对应的效果为依本条款取得权利许可同步终止、无法续用账号注册资料用户内容等、单独功能按附加条款终止
def paragraph_18358 : Clause :=
  clause 18358 "17.2" "cc92f321a616072d" [
    express .user .effect .provider [.«依本条款取得权利许可同步终止», .«无法续用账号注册资料用户内容等», .«单独功能按附加条款终止»]
      { required := [.«高德服务条款终止»] }]
    (needs := ["单独功能附加条款"])

-- 披露 · 高德服务条款终止，排除法规明确要求披露时，平台无须向用户或指定第三方披露账号信息
def paragraph_18486 : Clause :=
  clause 18486 "17.3" "cd530ca4e33bd97f" [
    express .provider .noDuty .user [.«向用户或指定第三方披露账号信息»]
      { required := [.«高德服务条款终止»],
        excluded := [.«法规明确要求披露»] }]

-- 留存 · 下列两项平台权利在终止后继续
def paragraph_18539 : Clause :=
  clause 18539 "17.4" "b066d466deaf0fd3" [] (reason := "下列两项平台权利在终止后继续")

-- 留存 · 高德服务条款终止，排除法规另有规定或基本功能隐私政策另有规定时，平台可继续保存提交信息并依约使用
def paragraph_18562 : Clause :=
  clause 18562 "17.4.1" "45467e82decef448" [
    express .provider .permission .user [.«继续保存提交信息并依约使用»]
      { required := [.«高德服务条款终止»],
        excluded := [.«法规另有规定», .«基本功能隐私政策另有规定»] }] (sources := [18539])
    (needs := ["高德地图基本功能隐私政策境外中文版"])

-- 追责 · 高德服务条款终止且过往违反本条款时，平台有权追究过往违约
def paragraph_18629 : Clause :=
  clause 18629 "17.4.2" "5ca183fa531332db" [
    express .provider .power .user [.«追究过往违约»]
      { required := [.«高德服务条款终止», .«过往违反本条款»] }] (sources := [18539])

-- 存续 · 高德服务条款终止时，双方对应的效果为知识产权个人信息担保赔偿免责限责适用法及争议条款始终有效
def paragraph_18667 : Clause :=
  clause 18667 "17.5" "fcf9fd46fb0bfc73" [
    express .parties .effect .provider [.«知识产权个人信息担保赔偿免责限责适用法及争议条款始终有效»]
      { required := [.«高德服务条款终止»] }]

-- 通知 · 平台可用网站公告协议中心产品界面邮件短信应用消息信函等任一方式通知
def paragraph_18750 : Clause :=
  clause 18750 "18.1" "41815c5504de78ed" [
    express .provider .permission .user [.«用网站公告协议中心产品界面邮件短信应用消息信函等任一方式通知»]]

-- 送达 · 依约公布通知或依约发送通知时，平台对应的效果为公布或发送日视为送达
def paragraph_18853 : Clause :=
  clause 18853 "18.2" "d6c0873ee3e91195" [
    express .provider .effect .user [.«公布或发送日视为送达»] { alternatives := [.«依约公布通知», .«依约发送通知»] },
    express .user .duty .provider [.«通过所列渠道查看通知»]] (sources := [18750])

-- 境外 · 平台对应的效果为并非全语种全球供应
def paragraph_18913 : Clause :=
  clause 18913 "19.1" "58e3966c33c9a566" [
    express .provider .effect .user [.«并非全语种全球供应»],
    express .user .ban .provider [.«违法下载地图数据», .«在境外下载境内地图或在境外传输存储或向境外提供此类数据»],
    express .provider .disclaimer .user [.«保证境外或特定地点适用可用»],
    express .user .ban .provider [.«在产品服务被认定非法之地使用»],
    express .user .liability .provider [.«自愿使用并自负遵守本地法责任»] { required := [.«在境外使用»] }]

-- 法规 · 本条款与适用法规冲突时，平台适用顺序为适用法律法规优先
def paragraph_19126 : Clause :=
  clause 19126 "19.2" "95c22541dc7a6aa2" [
    express .provider .priority .user [.«适用法律法规优先»]
      { required := [.«本条款与适用法规冲突»] }
      (takesPriority := ["本服务条款"]),
    express .parties .effect .provider [.«移出无效不可执行条款其余有效»]
      { required := [.«条款无效或不可执行»] }]
    (needs := ["本服务条款"])

-- 明示 · 双方对应的效果为不另设明文及法规外的权利义务
def paragraph_19243 : Clause :=
  clause 19243 "19.3" "87ed17b992d7c922" [
    express .parties .effect .provider [.«不另设明文及法规外的权利义务»]]

-- 转让 · 为高德继承人及受让人等利益时，平台有权转让全部权利义务
def paragraph_19300 : Clause :=
  clause 19300 "19.4" "c4e4d79887c5b308" [
    express .provider .power .user [.«转让全部权利义务»] { required := [.«为高德继承人及受让人等利益»] }]

-- 翻译 · 双方对应的效果为英译仅供理解双方关系按中文确定
def paragraph_19344 : Clause :=
  clause 19344 "19.5" "70e1ab539db6ad4c" [
    express .parties .effect .provider [.«英译仅供理解双方关系按中文确定»],
    express .provider .priority .user [.«中文服务条款优先»]
      { required := [.«与英文翻译冲突»] }
      (takesPriority := ["英文翻译"])]
    (needs := ["英文翻译"])

-- 联系 · 下列意见建议和权利通知联络渠道
def paragraph_19422 : Clause :=
  clause 19422 "19.6" "cf4b3bf8f0113f77" [] (reason := "下列意见建议和权利通知联络渠道")

-- 客服 · 用户可打客服电话提意见建议
def paragraph_19459 : Clause :=
  clause 19459 "19.6.1" "61c28f1d48599a3f" [
    express .user .permission .provider [.«打客服电话提意见建议»]] (sources := [19422])

-- 邮箱 · 用户可发客服邮件提意见建议
def paragraph_19483 : Clause :=
  clause 19483 "19.6.2" "efd469012300e7c8" [
    express .user .permission .provider [.«发客服邮件提意见建议»]] (sources := [19422])

def agreement : Agreement where
  version := "alibaba-amap-overseasreference-cn-46d17efdc6ecc741"
  operator := "高德及其关联公司（境外条款中文，非美国单行英文协议）"
  clauses := [
    paragraph_80, paragraph_470, paragraph_588, paragraph_963,
    paragraph_1058, paragraph_1173, paragraph_1295, paragraph_1426,
    paragraph_1560, paragraph_1684, paragraph_1756, paragraph_2190,
    paragraph_2267, paragraph_2333, paragraph_2382, paragraph_2467,
    paragraph_2548, paragraph_2659, paragraph_2793, paragraph_2931,
    paragraph_3138, paragraph_3245, paragraph_3317, paragraph_3430,
    paragraph_3618, paragraph_3720, paragraph_3891, paragraph_4022,
    paragraph_4121, paragraph_4191, paragraph_4296, paragraph_4388,
    paragraph_4533, paragraph_4804, paragraph_4923, paragraph_5105,
    paragraph_5154, paragraph_5208, paragraph_5290, paragraph_5379,
    paragraph_5430, paragraph_5477, paragraph_5528, paragraph_5630,
    paragraph_5738, paragraph_5914, paragraph_6013, paragraph_6143,
    paragraph_6192, paragraph_6236, paragraph_6258, paragraph_6327,
    paragraph_6345, paragraph_6394, paragraph_6414, paragraph_6456,
    paragraph_6533, paragraph_6557, paragraph_6609, paragraph_6652,
    paragraph_6762, paragraph_6793, paragraph_7097, paragraph_7317,
    paragraph_7482, paragraph_7573, paragraph_7654, paragraph_7882,
    paragraph_7916, paragraph_7948, paragraph_7989, paragraph_8019,
    paragraph_8073, paragraph_8107, paragraph_8124, paragraph_8165,
    paragraph_8179, paragraph_8202, paragraph_8235, paragraph_8258,
    paragraph_8288, paragraph_8325, paragraph_8354, paragraph_8399,
    paragraph_8419, paragraph_8444, paragraph_8475, paragraph_8489,
    paragraph_8573, paragraph_8591, paragraph_8616, paragraph_8639,
    paragraph_8710, paragraph_8744, paragraph_8775, paragraph_8828,
    paragraph_8864, paragraph_8899, paragraph_8946, paragraph_8996,
    paragraph_9055, paragraph_9112, paragraph_9190, paragraph_9233,
    paragraph_9310, paragraph_9360, paragraph_9404, paragraph_9464,
    paragraph_9579, paragraph_10121, paragraph_10418, paragraph_10638,
    paragraph_10880, paragraph_11434, paragraph_11979, paragraph_12097,
    paragraph_12233, paragraph_12559, paragraph_12764, paragraph_13010,
    paragraph_13230, paragraph_13512, paragraph_13679, paragraph_13809,
    paragraph_13923, paragraph_14182, paragraph_14439, paragraph_14645,
    paragraph_14778, paragraph_14936, paragraph_15080, paragraph_15158,
    paragraph_15224, paragraph_15338, paragraph_15473, paragraph_15557,
    paragraph_15599, paragraph_15629, paragraph_15660, paragraph_15694,
    paragraph_15729, paragraph_15765, paragraph_15805, paragraph_15845,
    paragraph_15987, paragraph_16126, paragraph_16158, paragraph_16181,
    paragraph_16212, paragraph_16247, paragraph_16515, paragraph_16747,
    paragraph_16959, paragraph_17158, paragraph_17365, paragraph_17492,
    paragraph_17587, paragraph_17786, paragraph_17855, paragraph_17885,
    paragraph_17915, paragraph_17946, paragraph_17976, paragraph_18000,
    paragraph_18025, paragraph_18053, paragraph_18078, paragraph_18161,
    paragraph_18234, paragraph_18274, paragraph_18309, paragraph_18338,
    paragraph_18358, paragraph_18486, paragraph_18539, paragraph_18562,
    paragraph_18629, paragraph_18667, paragraph_18750, paragraph_18853,
    paragraph_18913, paragraph_19126, paragraph_19243, paragraph_19300,
    paragraph_19344, paragraph_19422, paragraph_19459, paragraph_19483]

end Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd
