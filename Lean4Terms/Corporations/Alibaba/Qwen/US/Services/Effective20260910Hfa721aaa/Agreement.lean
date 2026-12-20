import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa

open Lean4Terms.Agreements

-- 阅读 · 用户被建议访问前读协议
def paragraph_85 : Clause :=
  clause 85 "@85" "78f23061934a21d5" [
    express .user .advice .provider [.«访问前读协议»]]

-- 范围 · 个人用户的Qwen及Qwenstudio等应用网站
def paragraph_203 : Clause :=
  clause 203 "@203" "d84b6a6278aa8740" [] (reason := "个人用户的Qwen及Qwenstudio等应用网站")

-- 主体 · 双方对应的效果为与新加坡Nth公司订约并具约束力
def paragraph_428 : Clause :=
  clause 428 "@428" "5489cfee96fcf953" [
    express .parties .effect .provider [.«与新加坡Nth公司订约并具约束力»],
    express .user .effect .provider [.«视为已读理解同意受约束»] { required := [.«使用服务»] }]

-- 隐私 · 双方对应的效果为隐私政策不组成协议
def paragraph_944 : Clause :=
  clause 944 "@944" "e6e0722eb3c9d0a3" [
    express .parties .effect .provider [.«隐私政策不组成协议»],
    express .user .advice .provider [.«阅读隐私政策»]] (needs := ["隐私政策@AQQ"])

-- 年龄 · 用户应至少十八且满足当地同意年龄
def paragraph_1173 : Clause :=
  clause 1173 "@1173" "ebfec906a0a99b93" [
    express .user .duty .provider [.«至少十八且满足当地同意年龄»]]

-- 注册 · 用户应注册使用时提供准确完整信息
def paragraph_1338 : Clause :=
  clause 1338 "@1338" "4d7986d1c0b6a114" [
    express .user .duty .provider [.«注册使用时提供准确完整信息»],
    express .user .ban .provider [.«分享凭证或开放账号»],
    express .user .liability .provider [.«账号全部活动责任»],
    express .user .duty .provider [.«有权代为接受协议»] { required := [.«为他人或实体建号使用»] }]

-- 登录 · 第三方登录且第三方服务允许时，平台可访问使用存储第三方信息含凭证令牌
def paragraph_1776 : Clause :=
  clause 1776 "@1776" "38f80d107caae1f9" [
    express .provider .permission .user [.«访问使用存储第三方信息含凭证令牌»]
      { required := [.«第三方登录», .«第三方服务允许»] }]

-- 可用 · 用户应限私人非商业使用
def paragraph_2094 : Clause :=
  clause 2094 "@2094" "ac96f08122fc0359" [
    express .user .duty .provider [.«限私人非商业使用»],
    express .provider .disclaimer .user [.«任何地区持续可用保证»],
    express .provider .possibility .user [.«按地区功能不同»]]

-- 账户 · 用户可在线申请删除账号
def paragraph_2370 : Clause :=
  clause 2370 "@2370" "badb3ec225fa863e" [
    express .user .permission .provider [.«在线申请删除账号»]]

-- 使用 · 遵守本协议时，用户可访问使用服务
def paragraph_2562 : Clause :=
  clause 2562 "@2562" "cd9ed4e7cf0d7865" [
    express .user .permission .provider [.«访问使用服务»] { required := [.«遵守本协议»] },
    express .user .duty .provider [.«遵守适用法律使用政策及所给指引文件»]] (needs := ["使用政策@AQL", "其他指引"])

-- 禁止 · 用户不得非法有害滥用
def paragraph_2846 : Clause :=
  clause 2846 "@2846" "e6fa9f2e114eb8b8" [
    express .user .ban .provider [.«非法有害滥用»]]

-- 逆向 · 排除适用法律禁止此限制时，用户不得尝试逆向反编译或查找源代码组件
def paragraph_2976 : Clause :=
  clause 2976 "@2976" "94accd704a3e1e3f" [
    express .user .ban .provider [.«尝试逆向反编译或查找源代码组件»]
      { excluded := [.«适用法律禁止此限制»] } (ways := [.direct, .assist])] (sources := [2846])

-- 完整 · 用户不得改变破坏完整性、妨碍源页面显示、绕限速准入安全措施
def paragraph_3215 : Clause :=
  clause 3215 "@3215" "cd3de2b7d7176379" [
    express .user .ban .provider [.«改变破坏完整性», .«妨碍源页面显示», .«绕限速准入安全措施»]] (sources := [2846])

-- 干预 · 用户不得干预或试图干预任何人访问
def paragraph_3530 : Clause :=
  clause 3530 "@3530" "3bbfcacad7a378b7" [
    express .user .ban .provider [.«干预或试图干预任何人访问»]] (sources := [2846])

-- 软件 · 用户不得修改复制出租销售分发操纵服务、机器人接入
def paragraph_3634 : Clause :=
  clause 3634 "@3634" "e27df52f0b448fe7" [
    express .user .ban .provider [.«修改复制出租销售分发操纵服务», .«机器人接入»]] (sources := [2846])

-- 自动 · 用户不得自动程序提取数据或输出内容
def paragraph_3749 : Clause :=
  clause 3749 "@3749" "0bc78363a73c8568" [
    express .user .ban .provider [.«自动程序提取数据或输出内容»]] (sources := [2846])

-- 网络 · 用户不得探测试扫或危害网络安全
def paragraph_3828 : Clause :=
  clause 3828 "@3828" "d2b7738cb66af53b" [
    express .user .ban .provider [.«探测试扫或危害网络安全»]] (sources := [2846])

-- 竞争 · 用户不得利用服务与生成内容研发竞争产品和模型
def paragraph_3982 : Clause :=
  clause 3982 "@3982" "d4a242cbc8890f15" [
    express .user .ban .provider [.«利用服务与生成内容研发竞争产品和模型»]] (sources := [2846])

-- 权益 · 用户不得滥用侵犯知识产权隐私肖像名誉等权利及儿童剥削
def paragraph_4217 : Clause :=
  clause 4217 "@4217" "22b0a614f20f6231" [
    express .user .ban .provider [.«滥用侵犯知识产权隐私肖像名誉等权利及儿童剥削»]] (sources := [2846])

-- 透明 · 用户不得误导或不透明使用AI含假称人工
def paragraph_4531 : Clause :=
  clause 4531 "@4531" "937106cf38c29c90" [
    express .user .ban .provider [.«误导或不透明使用AI含假称人工»]] (sources := [2846])

-- 决策 · 涉及个人的输出，排除人工审核时，用户不得用于对该人有潜在法律或实质影响的决策
def paragraph_4660 : Clause :=
  clause 4660 "@4660" "a09f354cce932dfb" [
    express .user .ban .provider [.«用于对该人有潜在法律或实质影响的决策»]
      { required := [.«涉及个人的输出»],
        excluded := [.«人工审核»] }] (sources := [2846])

-- 专业 · 排除对应职业资格或服务资质时，用户不得提供需专业人士给出的建议
def paragraph_4922 : Clause :=
  clause 4922 "@4922" "c113807ad8287435" [
    express .user .ban .provider [.«提供需专业人士给出的建议»]
      { excluded := [.«对应职业资格或服务资质»] }] (sources := [2846])

-- 政策 · 用户应遵守使用政策
def paragraph_5105 : Clause :=
  clause 5105 "@5105" "c436516c28fc7e94" [
    express .user .duty .provider [.«遵守使用政策»]] (needs := ["使用政策@AQL"])

-- 外部 · 平台可能集成第三方软件产品服务或开源软件
def paragraph_5249 : Clause :=
  clause 5249 "@5249" "8a6b25a0c43cb315" [
    express .provider .possibility .user [.«集成第三方软件产品服务或开源软件»],
    express .external .effect .provider [.«第三方与开源各按自身条款»],
    express .provider .disclaimer .user [.«第三方服务责任»]] (needs := ["第三方条款", "开源许可"])

-- 许可 · 用户可依个人不可转让非排他许可用软件
def paragraph_5578 : Clause :=
  clause 5578 "@5578" "792e765d08d13fa6" [
    express .user .permission .provider [.«依个人不可转让非排他许可用软件»],
    express .provider .effort .user [.«开发新服务并定期提供更新»]]

-- 保留 · 平台对应的效果为未明授权仍保留、不行使不等于放弃
def paragraph_6000 : Clause :=
  clause 6000 "@6000" "3a19b6e4a5ede284" [
    express .provider .effect .user [.«未明授权仍保留», .«不行使不等于放弃»],
    express .user .duty .provider [.«另取公司事先书面许可»] { required := [.«行使未明授权利»] }]

-- 卸载 · 不再需要或需安装新版时，用户可卸载
def paragraph_6308 : Clause :=
  clause 6308 "@6308" "25c6d5e6d6bc2da0" [
    express .user .permission .provider [.«卸载»] { alternatives := [.«不再需要», .«需安装新版»] },
    express .user .advice .provider [.«说明卸载原因»] { required := [.«愿助改进»] }]

-- 产权 · 平台对应的效果为公司提供内容及软件知识产权归公司
def paragraph_6637 : Clause :=
  clause 6637 "@6637" "e5358a561b3ecafb" [
    express .provider .effect .user [.«公司提供内容及软件知识产权归公司»],
    express .anyone .ban .provider [.«擅用转让含自动监视复制展示等»] { excluded := [.«公司许可»] }]

-- 输入 · 用户可提交输入接收输出
def paragraph_7426 : Clause :=
  clause 7426 "@7426" "00d6b3eb32067e7f" [
    express .user .permission .provider [.«提交输入接收输出»],
    express .user .duty .provider [.«保证含代码仓库配置等输入原创或获含转许可及服务处理授权», .«保证不侵权且不含密钥访问凭证等敏感数据»]]

-- 权属 · 用户对应的效果为输入权益归用户或原权利人
def paragraph_8262 : Clause :=
  clause 8262 "@8262" "7fca7cdb5e5c3a20" [
    express .user .effect .provider [.«输入权益归用户或原权利人»],
    express .user .effect .provider [.«双方间归用户»] { required := [.«输出存在相应权益»] }]

-- 类似 · 平台可能向不同用户给相似结果
def paragraph_8573 : Clause :=
  clause 8573 "@8573" "63f97a4b79753661" [
    express .provider .possibility .user [.«向不同用户给相似结果»],
    express .user .effect .provider [.«输出权利不延及他人权利»]]

-- 利用 · 平台可为服务提供维护改进或开发其他产品服务使用内容、为训练使用内容
def paragraph_8803 : Clause :=
  clause 8803 "@8803" "4e5545cc6c1ad954" [
    express .provider .permission .user [.«为服务提供维护改进或开发其他产品服务使用内容», .«为训练使用内容»]] (needs := ["下段退出"])

-- 退出 · 结合反馈条款，保留只用评价与连同所存对应对话两读
def paragraph_8960 : Clause :=
  clause 8960 "@8960" "77c94001d31627fd" [
    express .user .permission .provider [.«邮件通知退出模型训练»],
    express .provider .ban .user [.«普通内容用于训练»] { required := [.«已退出训练»] },
    express .provider .effect .user [.«内容反馈仍用于训练»] { required := [.«已退出训练», .«提供内容反馈»] },
    express .provider .effect .user [.«对应对话随反馈用于训练»]
      { required := [.«已退出训练», .«对特定输出反馈»] } (reading := .feedbackIncludesConversation),
    express .provider .ban .user [.«对应对话随反馈用于训练»]
      { required := [.«已退出训练», .«对特定输出反馈»] } (reading := .feedbackOnly)]
    (needs := ["本节反馈段"])

-- 商标 · 用户不得未授权使用含千问及阿里商标等品牌
def paragraph_9196 : Clause :=
  clause 9196 "@9196" "5756b4265406a7c3" [
    express .user .ban .provider [.«未授权使用含千问及阿里商标等品牌»],
    express .user .ban .provider [.«单独结合展示使用或处理品牌»] { excluded := [.«公司事先书面同意»] }]

-- 反馈 · 用户无须提供反馈
def paragraph_9648 : Clause :=
  clause 9648 "@9648" "500d0fca3af17f75" [
    express .user .noDuty .provider [.«提供反馈»],
    express .provider .effect .user [.«保留对应对话并作为反馈组成存储»] { required := [.«对特定输出反馈»] },
    express .provider .permission .user [.«自行选择方式使用反馈»] { required := [.«提供反馈»] },
    express .provider .noDuty .user [.«因反馈承担义务或付款»] { required := [.«提供反馈»] }]

-- 局限 · 平台可能输出含未指定或漏指定信息及错误不当内容
def paragraph_10253 : Clause :=
  clause 10253 "@10253" "353625f5856d5ebd" [
    express .provider .possibility .user [.«输出含未指定或漏指定信息及错误不当内容»],
    express .provider .effect .user [.«不代表公司观点»],
    express .provider .disclaimer .user [.«真实性准确性可靠性保证»],
    express .user .advice .provider [.«甄别核实重要信息»]]

-- 搜索 · 识别联网意图或主动选联网搜索时，平台对应的效果为自动检索第三方公开信息供回复、显示参考来源及相关内容
def paragraph_11037 : Clause :=
  clause 11037 "@11037" "ca4a36d825cecafc" [
    express .provider .effect .user [.«自动检索第三方公开信息供回复», .«显示参考来源及相关内容»]
      { alternatives := [.«识别联网意图», .«主动选联网搜索»] },
    express .provider .effect .user [.«不代表公司赞成来源或回复立场»],
    express .provider .possibility .user [.«回复有误»] { required := [.«已标来源»] }]

-- 核实 · 用户被建议不作唯一事实来源或专业替代
def paragraph_12287 : Clause :=
  clause 12287 "@12287" "f5ec61af343d1536" [
    express .user .advice .provider [.«不作唯一事实来源或专业替代»],
    express .user .duty .provider [.«人工审查监督评估准确适当»] { required := [.«使用或分享输出前»] }]

-- 支付 · 平台可能按产品终端地区等提供苹果谷歌内购或Stripe等
def paragraph_12651 : Clause :=
  clause 12651 "@12651" "1b24d9acf112c8c0" [
    express .provider .possibility .user [.«按产品终端地区等提供苹果谷歌内购或Stripe等»]]

-- 金额 · 付款时，用户应支付标价及适用税费卡费银行跨境汇率等
def paragraph_13190 : Clause :=
  clause 13190 "VI(1)" "3e1ac75c12bf6668" [
    express .user .duty .provider [.«支付标价及适用税费卡费银行跨境汇率等»]
      { required := [.«付款»] }] (sources := [12651])

-- 渠道 · 付款时，用户应遵守支付方适用条款限制
def paragraph_13435 : Clause :=
  clause 13435 "VI(2)" "d3724f99fa02d703" [
    express .user .duty .provider [.«遵守支付方适用条款限制»] { required := [.«付款»] },
    express .provider .duty .user [.«按隐私政策处理订阅数据»],
    express .provider .possibility .user [.«为支付反欺诈争议处理及受理卡相关向支付方共享», .«获取时间续期平台等交易资料»]
      { required := [.«付费订阅»] },
    express .user .duty .provider [.«保持支付资料完整准确最新»],
    express .provider .disclaimer .user [.«支付渠道银行商店等造成错误延迟责任»]] (sources := [12651])
    (needs := ["隐私政策@AQQ", "支付方条款"])

-- 额度 · 平台对应的效果为档位权益及额度依购买页面与应用说明
def paragraph_14936 : Clause :=
  clause 14936 "@14936" "a4ddb9141475d3c9" [
    express .provider .effect .user [.«档位权益及额度依购买页面与应用说明»],
    express .provider .power .user [.«周期调整功能额度权益»],
    express .provider .disclaimer .user [.«特定权益持续不变保证»],
    express .provider .effect .user [.«额度重置未用不结转»] { required := [.«订阅期满»], excluded := [.«另有说明»] }]

-- 续费 · 平台对应的效果为按所选期间生效
def paragraph_15647 : Clause :=
  clause 15647 "@15647" "cea95b2586333d54" [
    express .provider .effect .user [.«按所选期间生效»],
    express .provider .effect .user [.«各账单日自动扣费»]
      { required := [.«到计划账单日»],
        excluded := [.«已取消订阅»] },
    express .provider .effect .user [.«等长续期继续计费»] { required := [.«订阅期满»], excluded := [.«已取消订阅»] }]

-- 取消 · 网站订阅时，用户可设置订阅管理或联系客服
def paragraph_16098 : Clause :=
  clause 16098 "@16098" "a65e930eb91ec43d" [
    express .user .permission .provider [.«设置订阅管理或联系客服»] { required := [.«网站订阅»] },
    express .user .duty .provider [.«在分发平台依规则取消»] { required := [.«应用商店订阅», .«欲取消»] }]

-- 截止 · 至少提前二十四小时的锚点，优先保留末日字面，另以常见按期末倒推检错
def paragraph_16481 : Clause :=
  clause 16481 "@16481" "43718e450a3bab5c" [
    express .user .duty .provider [.«至少早于末日起点二十四小时取消»]
      { required := [.«欲避免续费及下期计费»] } (reading := .lastDayStart),
    express .user .duty .provider [.«至少早于到期时刻二十四小时取消»]
      { required := [.«欲避免续费及下期计费»] } (reading := .termExpiry)]

-- 后果 · 已取消订阅时，用户对应的效果为取消已付费用不退
def paragraph_16673 : Clause :=
  clause 16673 "@16673" "7a2edb3ae396f6b3" [
    express .user .effect .provider [.«取消已付费用不退»] { required := [.«已取消订阅»] },
    express .user .permission .provider [.«访问至已付期末»]
      { required := [.«已取消订阅»] }]
    (needs := ["本节法定退款"])

-- 苹果 · iOS原渠道升价升档时，用户对应的效果为获原档余期比例退款
def paragraph_16857 : Clause :=
  clause 16857 "@16857" "faf209df2c8eb00c" [
    express .user .effect .provider [.«获原档余期比例退款»] { required := [.«iOS原渠道升价升档»] },
    express .user .effect .provider [.«原订阅权益保留至本期末届时换档按新价扣款»] { required := [.«iOS降档»] },
    express .user .effect .provider [.«不退前档任何部分»]
      { required := [.«iOS降档»],
        excluded := [.«法律另有要求»] }]

-- 谷歌 · 安卓谷歌升价升档时，用户对应的效果为通常购后立即生效
def paragraph_17521 : Clause :=
  clause 17521 "@17521" "e888fa08e14564de" [
    express .user .effect .provider [.«通常购后立即生效»] { required := [.«安卓谷歌升价升档»] },
    express .external .effect .user [.«按计费规则将余值抵新费或调下账单日»] { required := [.«安卓谷歌升价升档»] },
    express .user .effect .provider [.«通常下期生效»] { required := [.«安卓谷歌降档»] },
    express .user .permission .provider [.«届时前使用原权益»] { required := [.«安卓谷歌降档»] },
    express .parties .effect .provider [.«生效扣费余值账单日以谷歌确认页订单为准»]
      { required := [.«安卓谷歌订阅»] }]
    (needs := ["谷歌计费规则"])

-- 网页 · 网页原渠道升价升档时，用户对应的效果为余权益入账自动抵未来付款、新订阅立即开始
def paragraph_18294 : Clause :=
  clause 18294 "@18294" "763c11176b27c7da" [
    express .user .effect .provider [.«余权益入账自动抵未来付款», .«新订阅立即开始»] { required := [.«网页原渠道升价升档»] },
    express .user .effect .provider [.«通常下期生效»] { required := [.«网页降档»] },
    express .user .permission .provider [.«届时前使用原权益»] { required := [.«网页降档»] }]

-- 调价 · 运营维护技术成本变化或商业考量或第三方收费或法定费用变化时，平台有权调整订阅费
def paragraph_18803 : Clause :=
  clause 18803 "@18803" "cb499b628d0e2ab5" [
    express .provider .power .user [.«调整订阅费»]
      { alternatives := [.«运营维护技术成本变化», .«商业考量», .«第三方收费», .«法定费用变化»] },
    express .provider .ban .user [.«调整当期费用»] { required := [.«当前初期或续期内»] },
    express .provider .duty .user [.«合理提前通知»] { required := [.«调费增加应付金额»] },
    express .provider .effect .user [.«变价日后下个订阅期初生效»] { required := [.«订阅变价»] },
    express .user .permission .provider [.«生效前取消拒绝涨价»] { required := [.«不同意涨价»] },
    express .user .effect .provider [.«视为同意支付涨价»]
      { required := [.«涨价»],
        excluded := [.«生效前取消»] }]
    (needs := ["本节随时取消"])

-- 退款 · 平台对应的效果为付款即生效
def paragraph_19832 : Clause :=
  clause 19832 "@19832" "7fee845edffad234" [
    express .provider .effect .user [.«付款即生效»],
    express .user .effect .provider [.«已付不退并放弃退款权»] { required := [.«法律允许范围»] },
    express .user .advice .provider [.«确认前核套餐期间价格»]] (needs := ["下列法定权利及升档安排"])

-- 强制 · 当地强制法给出未明列撤回冷静期退款等保护时适用
def paragraph_20144 : Clause :=
  clause 20144 "@20144" "1e5ced13eecd95f1" [] (reason := "当地强制法给出未明列撤回冷静期退款等保护时适用")

-- 顺序 · 当地强制法赋予相关权利时，双方对应的效果为法定权利及其余约定保留
def paragraph_20409 : Clause :=
  clause 20409 "@20409" "24b707fc6835b137" [
    express .parties .effect .provider [.«法定权利及其余约定保留»] { required := [.«当地强制法赋予相关权利»] },
    express .parties .priority .provider [.«强制法冲突范围优先»]
      { required := [.«当地强制法赋予相关权利», .«约定冲突»] }
      (takesPriority := ["当地不可排除的强制规定"])] (sources := [20144])
    (needs := ["当地不可排除的强制规定"])

-- 已用 · 当地强制法赋予相关权利且行权前实际使用时，平台应按余期或点数计划余益比例退款
def paragraph_20680 : Clause :=
  clause 20680 "@20680" "f7ec88f4bb44de59" [
    express .provider .duty .user [.«按余期或点数计划余益比例退款»]
      { required := [.«当地强制法赋予相关权利», .«行权前实际使用»] }] (sources := [20144])

-- 条件 · 依法享有退款时以下按购买途径分流
def paragraph_20910 : Clause :=
  clause 20910 "@20910" "10eae20bce844999" [] (reason := "依法享有退款时以下按购买途径分流")

-- 网站 · 网站订阅且依法有退款权且已收用户通知时，平台应不无故拖延并自收通知十四日内免费原路退款
def paragraph_20953 : Clause :=
  clause 20953 "@20953" "a19a2f3cc663e283" [
    express .provider .duty .user [.«不无故拖延并自收通知十四日内免费原路退款»]
      { required := [.«网站订阅», .«依法有退款权», .«已收用户通知»] },
    express .user .duty .provider [.«填表发客服邮箱明确声明并在正文说明地点依据»]
      { required := [.«网站订阅», .«相信有法定权利且欲行使»] },
    express .provider .duty .user [.«依法核验处理»] { required := [.«收到网站退款请求»] }] (sources := [20910])

-- 表名 · 订单取消退款申请表
def paragraph_21506 : Clause :=
  clause 21506 "@21506" "7d98ef648b1bee97" [] (sources := [20953]) (reason := "订单取消退款申请表")

-- 填写 · 排除希望取消订单或退款时，用户不得提交该表
def paragraph_21539 : Clause :=
  clause 21539 "@21539" "7475e4a18b5edaac" [
    express .user .ban .provider [.«提交该表»] { excluded := [.«希望取消订单或退款»] }] (sources := [20953])

-- 收件 · 新加坡Nth公司
def paragraph_21626 : Clause :=
  clause 21626 "@21626" "f28f1c9f1da73d0c" [] (sources := [20953]) (reason := "新加坡Nth公司")

-- 地址 · 列收件地址
def paragraph_21672 : Clause :=
  clause 21672 "@21672" "aa48dc52475c11ab" [] (sources := [20953]) (reason := "列收件地址")

-- 邮件 · 列客服邮箱
def paragraph_21737 : Clause :=
  clause 21737 "@21737" "11a18a2e9b23f93e" [] (sources := [20953]) (reason := "列客服邮箱")

-- 声明 · 提交该表时，用户应通知取消指定订单
def paragraph_21762 : Clause :=
  clause 21762 "@21762" "e5091f0c60f95c79" [
    express .user .duty .provider [.«通知取消指定订单»] { required := [.«提交该表»] }] (sources := [20953])

-- 日期 · 提交该表时，用户应填订单日期
def paragraph_21854 : Clause :=
  clause 21854 "@21854" "59d8452a72a13f89" [
    express .user .duty .provider [.«填订单日期»] { required := [.«提交该表»] }] (sources := [20953])

-- 单号 · 提交该表时，用户应填订单编号
def paragraph_21886 : Clause :=
  clause 21886 "@21886" "376eb25d58138b43" [
    express .user .duty .provider [.«填订单编号»] { required := [.«提交该表»] }] (sources := [20953])

-- 邮箱 · 提交该表时，用户应填账号注册邮箱
def paragraph_21920 : Clause :=
  clause 21920 "@21920" "0245f700ba34dc69" [
    express .user .duty .provider [.«填账号注册邮箱»] { required := [.«提交该表»] }] (sources := [20953])

-- 服务 · 表内预写付费订阅
def paragraph_21985 : Clause :=
  clause 21985 "@21985" "dd97a6065b271b6f" [] (sources := [20953]) (reason := "表内预写付费订阅")

-- 姓名 · 提交该表时，用户应填用户名
def paragraph_22031 : Clause :=
  clause 22031 "@22031" "837484dae6abbb90" [
    express .user .duty .provider [.«填用户名»] { required := [.«提交该表»] }] (sources := [20953])

-- 联系 · 提交该表时，用户应填联系地址或邮箱
def paragraph_22062 : Clause :=
  clause 22062 "@22062" "812baa616f7501c1" [
    express .user .duty .provider [.«填联系地址或邮箱»] { required := [.«提交该表»] }] (sources := [20953])

-- 签字 · 提交该表，纸质提交或邮件附件提交时，用户应签名
def paragraph_22110 : Clause :=
  clause 22110 "@22110" "86c2d6b65699d131" [
    express .user .duty .provider [.«签名»]
      { required := [.«提交该表»],
        alternatives := [.«纸质提交», .«邮件附件提交»] }] (sources := [20953])

-- 日期 · 提交该表时，用户应填日期
def paragraph_22230 : Clause :=
  clause 22230 "@22230" "b575920ece8450de" [
    express .user .duty .provider [.«填日期»] { required := [.«提交该表»] }] (sources := [20953])

-- 删项 · 提交该表时，用户应删不适用部分
def paragraph_22256 : Clause :=
  clause 22256 "@22256" "e7f3c512de899ee5" [
    express .user .duty .provider [.«删不适用部分»] { required := [.«提交该表»] }] (sources := [20953])

-- 附件 · 提交该表时，用户被建议以邮件附件提交表格
def paragraph_22338 : Clause :=
  clause 22338 "@22338" "ac6eb2e16ee93d5d" [
    express .user .advice .provider [.«以邮件附件提交表格»] { required := [.«提交该表»] }] (sources := [20953])

-- 商店 · 苹果谷歌内购且依商店退款政策行使撤回时，用户应直接通知苹果或谷歌
def paragraph_22406 : Clause :=
  clause 22406 "@22406" "df61db4af1d73281" [
    express .user .duty .provider [.«直接通知苹果或谷歌»] { required := [.«苹果谷歌内购», .«依商店退款政策行使撤回»] },
    express .external .effect .user [.«退款由商店独立依其规则处理»]
      { required := [.«苹果谷歌内购», .«依商店退款政策行使撤回»] }] (sources := [20910])
    (needs := ["苹果谷歌退款政策"])

-- 终止 · 用户可随时停用关闭账户
def paragraph_22831 : Clause :=
  clause 22831 "@22831" "f6cda6a3d144bc58" [
    express .user .permission .provider [.«随时停用关闭账户»]]

-- 违约 · 自行认定违反协议或使用政策时，平台有权无须预告暂停终止访问或删号
def paragraph_23117 : Clause :=
  clause 23117 "@23117" "89fe5c5db59fde0d" [
    express .provider .power .user [.«无须预告暂停终止访问或删号»]
      { required := [.«自行认定违反协议或使用政策»] }] (sources := [22831])

-- 合规 · 自行认定合规必需时，平台有权无须预告暂停终止访问或删号
def paragraph_23171 : Clause :=
  clause 23171 "@23171" "23317f823f76625a" [
    express .provider .power .user [.«无须预告暂停终止访问或删号»]
      { required := [.«自行认定合规必需»] }] (sources := [22831])

-- 风险 · 自行认定使用或致己方用户他人风险损害时，平台有权无须预告暂停终止访问或删号
def paragraph_23231 : Clause :=
  clause 23231 "@23231" "f740712973cd1127" [
    express .provider .power .user [.«无须预告暂停终止访问或删号»]
      { required := [.«自行认定使用或致己方用户他人风险损害»] }] (sources := [22831])

-- 申诉 · 认为账号误停或误终止时，用户可经客服邮箱申诉
def paragraph_23325 : Clause :=
  clause 23325 "@23325" "99b26b1e5be9fb19" [
    express .user .permission .provider [.«经客服邮箱申诉»] { required := [.«认为账号误停或误终止»] }]

-- 暂停 · 平台有权决定暂停提供服务
def paragraph_23458 : Clause :=
  clause 23458 "@23458" "afef820f1557834b" [
    express .provider .power .user [.«决定暂停提供服务»],
    express .provider .duty .user [.«提供通知»] { required := [.«决定停服»] }]

-- 现状 · 法律允许范围时，平台对应的效果为现状及可用基础提供
def paragraph_23631 : Clause :=
  clause 23631 "@23631" "bc39b253aa32d61f" [
    express .provider .effect .user [.«现状及可用基础提供»] { required := [.«法律允许范围»] },
    express .user .liability .provider [.«自担服务及输出风险»] { required := [.«法律允许范围»] },
    express .group .disclaimer .user [.«明示默示法定质量适用不侵权等保证», .«连续准确无误安全修复及内容不失保证»]
      { excluded := [.«法律禁止免责»] },
    express .provider .possibility .user [.«概率输出不全有误冒犯»],
    express .user .ban .provider [.«作为唯一事实来源或专业替代»]]

-- 承诺 · 自动生成输出时，平台对应的效果为自动输出不代表公司真实意图、不构成对用户或第三方有约束力的要约或承诺
def paragraph_24978 : Clause :=
  clause 24978 "@24978" "f34eb54db1f7e81c" [
    express .provider .effect .user [.«自动输出不代表公司真实意图», .«不构成对用户或第三方有约束力的要约或承诺»]
      { required := [.«自动生成输出»] },
    express .provider .effect .user [.«不兑现»] { required := [.«自动生成非真实承诺»] },
    express .provider .disclaimer .user [.«依赖问题责任»] { required := [.«依赖非官方自动承诺»] }]

-- 保留 · 双方对应的效果为免责不影响强制权利及其他条款
def paragraph_25847 : Clause :=
  clause 25847 "@25847" "5fd5d440eec72963" [
    express .parties .effect .provider [.«免责不影响强制权利及其他条款»],
    express .parties .priority .provider [.«强制法冲突范围优先»]
      { required := [.«约定冲突»] }
      (takesPriority := ["当地不可排除的强制规定"])]
    (needs := ["当地不可排除的强制规定"])

-- 限责 · 法律允许范围时，相关主体声明免于承担间接附带特殊后果惩罚及利润数据等损害即使已告知
def paragraph_26268 : Clause :=
  clause 26268 "@26268" "4002fefae834108e" [
    express .group .disclaimer .user [.«间接附带特殊后果惩罚及利润数据等损害即使已告知»] { required := [.«法律允许范围»] },
    express .provider .effect .user [.«累计赔偿上限取已付与百美元较大者»]
      { required := [.«法律允许范围»] }]
    (needs := ["本节法定限制"])

-- 范围 · 双方对应的效果为仅适用至法律所容许程度、保留居住地附加法定权利
def paragraph_26949 : Clause :=
  clause 26949 "@26949" "705531982440fec5" [
    express .parties .effect .provider [.«仅适用至法律所容许程度», .«保留居住地附加法定权利»]]

-- 补偿 · 下列所涉第三方请求损失责任费用含合理律师费及公司母子关联方雇员
def paragraph_27365 : Clause :=
  clause 27365 "@27365" "4677cc049fb955ce" [] (reason := "下列所涉第三方请求损失责任费用含合理律师费及公司母子关联方雇员")

-- 使用 · 法律允许范围且第三方索赔损失等与服务及输出使用相关时，用户应抗辩补偿使免受损
def paragraph_27693 : Clause :=
  clause 27693 "X.(i)" "3450ccd818022748" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与服务及输出使用相关»] }] (sources := [27365])

-- 输入 · 法律允许范围且第三方索赔损失等与输入或提供材料相关时，用户应抗辩补偿使免受损
def paragraph_27741 : Clause :=
  clause 27741 "X.(ii)" "51fa6d4f08a678e1" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与输入或提供材料相关»] }] (sources := [27365])

-- 违约 · 法律允许范围且第三方索赔损失等与违约违法相关时，用户应抗辩补偿使免受损
def paragraph_27801 : Clause :=
  clause 27801 "X.(iii)" "f43939f64f5d20ba" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与违约违法相关»] }] (sources := [27365])

-- 账号 · 法律允许范围且第三方索赔损失等与归于账号的活动相关时，用户应抗辩补偿使免受损
def paragraph_27860 : Clause :=
  clause 27860 "X.(iv)" "c7329e3a58f5bc9c" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与归于账号的活动相关»] }] (sources := [27365])

-- 一般 · 排除地区补充另有明约时，双方对应的效果为适用一般规则
def paragraph_27951 : Clause :=
  clause 27951 "@27951" "042565bae14db678" [
    express .parties .effect .provider [.«适用一般规则»]
      { excluded := [.«地区补充另有明约»] }]
    (needs := ["特定地区补充"])

-- 法律 · 排除地区补充另有明约时，双方对应的效果为新加坡法排除冲突规范
def paragraph_28101 : Clause :=
  clause 28101 "@28101" "1e5fcd675670370d" [
    express .parties .effect .provider [.«新加坡法排除冲突规范»]
      { excluded := [.«地区补充另有明约»] }] (sources := [27951])

-- 协商 · 相关争议，排除地区补充另定协商时，双方应经客服渠道发送争议通知起三十日先友好协商
def paragraph_28287 : Clause :=
  clause 28287 "@28287" "6d608488f9768072" [
    express .parties .duty .provider [.«经客服渠道发送争议通知起三十日先友好协商»]
      { required := [.«相关争议»],
        excluded := [.«地区补充另定协商»] }] (sources := [27951])

-- 仲裁 · 协商期满未决，排除地区补充另定争议机制时，双方应提交新加坡国际仲裁中心依届时规则终局仲裁
def paragraph_28771 : Clause :=
  clause 28771 "@28771" "3fb14fec0b8a1230" [
    express .parties .duty .provider [.«提交新加坡国际仲裁中心依届时规则终局仲裁»]
      { required := [.«协商期满未决»],
        excluded := [.«地区补充另定争议机制»] },
    express .parties .effect .provider [.«纳入届时仲裁规则»]
      { excluded := [.«地区补充另定争议机制»] }] (sources := [27951])
    (needs := ["特定地区补充", "新加坡国际仲裁中心规则", "强制法保留"])

-- 程序 · 适用默认仲裁时，双方对应的效果为新加坡仲裁地独任英语终局约束双方
def paragraph_29222 : Clause :=
  clause 29222 "@29222" "281e0a23cce9b263" [
    express .parties .effect .provider [.«新加坡仲裁地独任英语终局约束双方»]
      { required := [.«适用默认仲裁»] }] (sources := [28771])

-- 消费 · 双方对应的效果为保留惯常居住地或使用地适用的强制消费者权利救济
def paragraph_29472 : Clause :=
  clause 29472 "@29472" "15fb770ae81eb603" [
    express .parties .effect .provider [.«保留惯常居住地或使用地适用的强制消费者权利救济»],
    express .parties .priority .provider [.«冲突范围强制优先且最小调整»]
      { required := [.«与强制消费者保护冲突»] }
      (takesPriority := ["适用强制消费者保护"])]
    (needs := ["适用强制消费者保护"])

-- 选择 · 适用法授予相关选择权等时，用户可依法选择渠道撤回或行使其他权利
def paragraph_29952 : Clause :=
  clause 29952 "@29952" "3cd4262800b42c0e" [
    express .user .permission .provider [.«依法选择渠道撤回或行使其他权利»] { required := [.«适用法授予相关选择权等»] },
    express .parties .effect .provider [.«冲突范围不限制法定权利»]
      { required := [.«适用法授予相关选择权等»] }] (sources := [29472])

-- 行政 · 用户可依法投诉举报及行政救济
def paragraph_30381 : Clause :=
  clause 30381 "@30381" "b2497b43ffb8f998" [
    express .user .permission .authority [.«依法投诉举报及行政救济»]]

-- 印尼 · 印尼居民消费者时，用户可向贸易部投诉
def paragraph_30565 : Clause :=
  clause 30565 "@30565" "909bca8eee04f4e1" [
    express .user .permission .authority [.«向贸易部投诉»]
      { required := [.«印尼居民消费者»] }] (sources := [30381])

-- 机构 · 印尼贸易部消费者保护与贸易合规部门
def paragraph_30703 : Clause :=
  clause 30703 "@30703" "235c057ddb71ba30" [] (sources := [30565]) (reason := "印尼贸易部消费者保护与贸易合规部门")

-- 联系 · 列部门通信方式
def paragraph_30828 : Clause :=
  clause 30828 "@30828" "0ef9a36301162942" [] (sources := [30565]) (reason := "列部门通信方式")

-- 补充 · 与一般规则冲突，使用时位于列明地区或通常居住列明地区时，双方适用顺序为地区补充优先
def paragraph_30986 : Clause :=
  clause 30986 "@30986" "42b6e5884e5b6044" [
    express .parties .priority .provider [.«地区补充优先»]
      { required := [.«与一般规则冲突»],
        alternatives := [.«使用时位于列明地区», .«通常居住列明地区»] }
      (takesPriority := ["一般规则"])]
    (needs := ["一般规则"])

-- 墨西哥 · 在墨西哥使用时，双方对应的效果为适用墨西哥联邦法
def paragraph_31220 : Clause :=
  clause 31220 "@31220" "1d348d72e8f588dd" [
    express .parties .effect .provider [.«适用墨西哥联邦法»] { required := [.«在墨西哥使用»] },
    express .parties .duty .provider [.«提交有管辖权墨西哥法院»]
      { required := [.«在墨西哥使用», .«协商期满未决»] }] (sources := [30986])

-- 语言 · 适用墨西哥补充时，双方适用顺序为西班牙文优先其他仅供参考
def paragraph_31530 : Clause :=
  clause 31530 "@31530" "09398ca6d1820d88" [
    express .parties .priority .provider [.«西班牙文优先其他仅供参考»]
      { required := [.«适用墨西哥补充»] }
      (takesPriority := ["其他语本"])] (sources := [31220])
    (needs := ["其他语本"])

-- 巴西 · 在巴西使用时，双方对应的效果为适用巴西法
def paragraph_31729 : Clause :=
  clause 31729 "@31729" "0c26d8ce70679d06" [
    express .parties .effect .provider [.«适用巴西法»] { required := [.«在巴西使用»] },
    express .parties .duty .provider [.«提交巴西有管辖权法院»] { required := [.«在巴西使用», .«协商期满未决»] },
    express .parties .effect .provider [.«优先对消费者更便利安排»]
      { required := [.«在巴西使用», .«法律允许范围»] }] (sources := [30986])

-- 语言 · 适用巴西补充时，双方适用顺序为葡萄牙文优先其他仅供参考
def paragraph_32219 : Clause :=
  clause 32219 "@32219" "95e8d3eb2e5f4738" [
    express .parties .priority .provider [.«葡萄牙文优先其他仅供参考»]
      { required := [.«适用巴西补充»] }
      (takesPriority := ["其他语本"])] (sources := [31729])
    (needs := ["其他语本"])

-- 印尼 · 在印尼使用时，双方对应的效果为适用印尼法
def paragraph_32353 : Clause :=
  clause 32353 "@32353" "f581e31426de5247" [
    express .parties .effect .provider [.«适用印尼法»] { required := [.«在印尼使用»] },
    express .parties .duty .provider [.«提交印尼法院或依法设立的消费者争议机制»]
      { required := [.«在印尼使用», .«协商期满未决»] }] (sources := [30986])

-- 另议 · 适用印尼补充且法律允许范围且另行明确合意时，双方可依现行规则提交印尼仲裁机构雅加达英语仲裁
def paragraph_32778 : Clause :=
  clause 32778 "@32778" "95ef868dc134af94" [
    express .parties .permission .provider [.«依现行规则提交印尼仲裁机构雅加达英语仲裁»]
      { required := [.«适用印尼补充», .«法律允许范围», .«另行明确合意»] },
    express .parties .duty .provider [.«配合登记执行»]
      { required := [.«需在印尼执行», .«法律允许范围»] }] (sources := [32353])

-- 语言 · 印尼用户时，平台应提供印尼语本
def paragraph_33295 : Clause :=
  clause 33295 "@33295" "89320da2085a6be9" [
    express .provider .duty .user [.«提供印尼语本»] { required := [.«印尼用户»] },
    express .parties .priority .provider [.«印尼语优先»]
      { required := [.«印尼语本与其他译本不一致»] }
      (takesPriority := ["其他语本"])] (sources := [32353])
    (needs := ["其他语本"])

-- 裁判 · 印尼法要求裁判且适用印尼补充时，双方对应的效果为放弃账号终止暂停须裁判要求
def paragraph_33595 : Clause :=
  clause 33595 "@33595" "dab66ec9bab7af5d" [
    express .parties .effect .provider [.«放弃账号终止暂停须裁判要求»]
      { required := [.«印尼法要求裁判», .«适用印尼补充»] }] (sources := [32353])

-- 侵权 · 认为知识产权被侵且内容可访问时，用户应先通知版权代理或填表
def paragraph_34070 : Clause :=
  clause 34070 "@34070" "5bb3f27655e05a40" [
    express .user .duty .provider [.«先通知版权代理或填表»] { required := [.«认为知识产权被侵且内容可访问»] },
    express .provider .power .user [.«自行移除或屏蔽»] { required := [.«可行», .«相信违规或涉嫌侵权»] },
    express .provider .power .user [.«终止账号»] { required := [.«可行», .«反复侵权»] }] (needs := ["侵权表格"])

-- 代理 · 用户可发法务邮箱联系版权代理
def paragraph_34479 : Clause :=
  clause 34479 "@34479" "9a2e89a927454c33" [
    express .user .permission .provider [.«发法务邮箱联系版权代理»]]

-- 主张 · 书面版权主张须含下列全部
def paragraph_34580 : Clause :=
  clause 34580 "@34580" "51b4cc09318d55d2" [] (reason := "书面版权主张须含下列全部")

-- 签署 · 书面版权主张时，用户应提供授权代理人手写或电子签名
def paragraph_34668 : Clause :=
  clause 34668 "@34668" "1b263d66104d498e" [
    express .user .duty .provider [.«提供授权代理人手写或电子签名»]
      { required := [.«书面版权主张»] }] (sources := [34580])

-- 作品 · 书面版权主张时，用户应描述受侵作品
def paragraph_34752 : Clause :=
  clause 34752 "@34752" "a9eb08f6ae1b62e7" [
    express .user .duty .provider [.«描述受侵作品»] { required := [.«书面版权主张»] }] (sources := [34580])

-- 定位 · 书面版权主张时，用户应描述材料网站具体位置
def paragraph_34818 : Clause :=
  clause 34818 "@34818" "db16c6877b8a78e7" [
    express .user .duty .provider [.«描述材料网站具体位置»] { required := [.«书面版权主张»] }] (sources := [34580])

-- 联系 · 书面版权主张时，用户应提供地址电话邮箱
def paragraph_34938 : Clause :=
  clause 34938 "@34938" "c35a39b22de5b824" [
    express .user .duty .provider [.«提供地址电话邮箱»] { required := [.«书面版权主张»] }] (sources := [34580])

-- 善意 · 书面版权主张时，用户应声明善意认为无权利人代理或法律授权
def paragraph_34985 : Clause :=
  clause 34985 "@34985" "3485504de71fb3a8" [
    express .user .duty .provider [.«声明善意认为无权利人代理或法律授权»]
      { required := [.«书面版权主张»] }] (sources := [34580])

-- 准确 · 书面版权主张时，用户应声明准确及权利人或代理资格并知虚假或受伪证处罚
def paragraph_35130 : Clause :=
  clause 35130 "@35130" "1581a72593083f41" [
    express .user .duty .provider [.«声明准确及权利人或代理资格并知虚假或受伪证处罚»]
      { required := [.«书面版权主张»] }] (sources := [34580])

-- 转让 · 用户不得转让协议权利义务
def paragraph_35435 : Clause :=
  clause 35435 "@35435" "a2ae5767ebdeb966" [
    express .user .ban .provider [.«转让协议权利义务»],
    express .user .effect .provider [.«尝试无效»] { required := [.«尝试转让»] },
    express .provider .permission .user [.«向关联子公司或相关业务继受方转让权利义务»]]

-- 更新 · 法律监管变化或消费者保护或经营或服务优化时，平台有权修约
def paragraph_35728 : Clause :=
  clause 35728 "@35728" "66226cc053522419" [
    express .provider .power .user [.«修约»] { alternatives := [.«法律监管变化», .«消费者保护», .«经营或服务优化»] },
    express .provider .duty .user [.«双站更新协议及生效日期»] { required := [.«条款变更»] },
    express .user .advice .provider [.«定期查阅»],
    express .provider .effort .user [.«商业合理努力邮件或产品内通知»] { required := [.«重大不利修订»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«生效后继续访问或使用»] },
    express .user .duty .provider [.«停止访问使用»] { required := [.«不同意新协议»] }]

-- 组成 · 双方对应的效果为使用政策模块条款及单独规则组成协议并同效
def paragraph_36624 : Clause :=
  clause 36624 "@36624" "de828aa4cca0ad27" [
    express .parties .effect .provider [.«使用政策模块条款及单独规则组成协议并同效»],
    express .user .effect .provider [.«视为同意全部协议»]
      { required := [.«使用千问或相关服务»] }]
    (needs := ["使用政策@AQL", "模块及单独规则"])

-- 分割 · 条款废止或条款无效或条款不可执行时，双方对应的效果为不影响其余效力与可执行性
def paragraph_37345 : Clause :=
  clause 37345 "@37345" "1c85131b3cc8d8f5" [
    express .parties .effect .provider [.«不影响其余效力与可执行性»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 管制 · 用户可能受服务模型服务器所在地及使用接收地等贸易管制约束
def paragraph_37566 : Clause :=
  clause 37566 "@37566" "606ca5c614102aee" [
    express .user .possibility .provider [.«受服务模型服务器所在地及使用接收地等贸易管制约束»],
    express .user .duty .provider [.«独立遵守适用出口管制及经济制裁»]]

-- 地区 · 用户不得直接间接在全面制裁禁运地区使用或提供利益
def paragraph_38572 : Clause :=
  clause 38572 "@38572" "bad9ee115ea140f9" [
    express .user .ban .provider [.«直接间接在全面制裁禁运地区使用或提供利益»]] (sources := [37566])

-- 主体 · 用户不得直接间接向受限对象提供利益服务或允许访问使用
def paragraph_38781 : Clause :=
  clause 38781 "@38781" "27782090d161c4c7" [
    express .user .ban .provider [.«直接间接向受限对象提供利益服务或允许访问使用»]] (sources := [37566])

-- 用途 · 用户不得直接间接用于受限用途或规避违反协助违规
def paragraph_38996 : Clause :=
  clause 38996 "@38996" "4de69c875e692ee8" [
    express .user .ban .provider [.«直接间接用于受限用途或规避违反协助违规»]] (sources := [37566])

-- 转移 · 需政府许可，排除已获事前许可时，用户不得向受限地区主体或用途出口转移提供技术材料衍生物等
def paragraph_39215 : Clause :=
  clause 39215 "@39215" "1d7efd6bda694f3b" [
    express .user .ban .provider [.«向受限地区主体或用途出口转移提供技术材料衍生物等»]
      { required := [.«需政府许可»],
        excluded := [.«已获事前许可»] }] (sources := [37566])

-- 执行 · 法律允许范围，合理认定管制合规必要或有权机关要求时，平台有权限制暂停终止使用访问
def paragraph_39633 : Clause :=
  clause 39633 "@39633" "b2e1cd3f3b583064" [
    express .provider .power .user [.«限制暂停终止使用访问»]
      { required := [.«法律允许范围»],
        alternatives := [.«合理认定管制合规必要», .«有权机关要求»] },
    express .provider .power .user [.«要求合理合规资料声明»]]

-- 联系 · 用户可法务邮箱询协议客服邮箱询服务
def paragraph_40022 : Clause :=
  clause 40022 "@40022" "14062be9d9d80878" [
    express .user .permission .provider [.«法务邮箱询协议客服邮箱询服务»]]

def agreement : Agreement where
  version := "alibaba-qwen-services-us-fa721aaa1c0debe0"
  operator := "Nth Power Global Tech Singapore Pte. Ltd."
  clauses := [
    paragraph_85, paragraph_203, paragraph_428, paragraph_944,
    paragraph_1173, paragraph_1338, paragraph_1776, paragraph_2094,
    paragraph_2370, paragraph_2562, paragraph_2846, paragraph_2976,
    paragraph_3215, paragraph_3530, paragraph_3634, paragraph_3749,
    paragraph_3828, paragraph_3982, paragraph_4217, paragraph_4531,
    paragraph_4660, paragraph_4922, paragraph_5105, paragraph_5249,
    paragraph_5578, paragraph_6000, paragraph_6308, paragraph_6637,
    paragraph_7426, paragraph_8262, paragraph_8573, paragraph_8803,
    paragraph_8960, paragraph_9196, paragraph_9648, paragraph_10253,
    paragraph_11037, paragraph_12287, paragraph_12651, paragraph_13190,
    paragraph_13435, paragraph_14936, paragraph_15647, paragraph_16098,
    paragraph_16481, paragraph_16673, paragraph_16857, paragraph_17521,
    paragraph_18294, paragraph_18803, paragraph_19832, paragraph_20144,
    paragraph_20409, paragraph_20680, paragraph_20910, paragraph_20953,
    paragraph_21506, paragraph_21539, paragraph_21626, paragraph_21672,
    paragraph_21737, paragraph_21762, paragraph_21854, paragraph_21886,
    paragraph_21920, paragraph_21985, paragraph_22031, paragraph_22062,
    paragraph_22110, paragraph_22230, paragraph_22256, paragraph_22338,
    paragraph_22406, paragraph_22831, paragraph_23117, paragraph_23171,
    paragraph_23231, paragraph_23325, paragraph_23458, paragraph_23631,
    paragraph_24978, paragraph_25847, paragraph_26268, paragraph_26949,
    paragraph_27365, paragraph_27693, paragraph_27741, paragraph_27801,
    paragraph_27860, paragraph_27951, paragraph_28101, paragraph_28287,
    paragraph_28771, paragraph_29222, paragraph_29472, paragraph_29952,
    paragraph_30381, paragraph_30565, paragraph_30703, paragraph_30828,
    paragraph_30986, paragraph_31220, paragraph_31530, paragraph_31729,
    paragraph_32219, paragraph_32353, paragraph_32778, paragraph_33295,
    paragraph_33595, paragraph_34070, paragraph_34479, paragraph_34580,
    paragraph_34668, paragraph_34752, paragraph_34818, paragraph_34938,
    paragraph_34985, paragraph_35130, paragraph_35435, paragraph_35728,
    paragraph_36624, paragraph_37345, paragraph_37566, paragraph_38572,
    paragraph_38781, paragraph_38996, paragraph_39215, paragraph_39633,
    paragraph_40022]

end Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa
