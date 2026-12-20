import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为国际移动网页电视端适用不限注册或会员
def paragraph_89 : Clause :=
  clause 89 "@89" "9a559cbeff9d55a8" [
    express .parties .effect .provider [.«国际移动网页电视端适用不限注册或会员»],
    express .user .advice .provider [.«查会员协议»]
      { alternatives := [.«已订会员», .«拟订会员»] }]
    (needs := ["国际会员协议@AYUV"])

-- 主体 · 服务由香港公司Jet Brilliant Limited及子公司关联方提供
def paragraph_539 : Clause :=
  clause 539 "@539" "669d79a94922c34b" [] (reason := "服务由香港公司Jet Brilliant Limited及子公司关联方提供")

-- 同意 · 用户应使用前审慎阅读并理解责任法律争议等条款
def paragraph_725 : Clause :=
  clause 725 "@725" "59ae607b55eecd49" [
    express .user .duty .provider [.«使用前审慎阅读并理解责任法律争议等条款»],
    express .user .effect .provider [.«表示接受»] { required := [.«点击接受»] },
    express .user .ban .provider [.«点击接受»] { required := [.«不同意任一条款»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任一条款»] }]

-- 双方 · 双方对应的效果为本人与平台缔约
def paragraph_1350 : Clause :=
  clause 1350 "@1350" "5cb19c86e8a19cea" [
    express .parties .effect .provider [.«本人与平台缔约»]]

-- 转移 · 控制权变动或全部部分业务资产出售时，平台可能变更服务经营者
def paragraph_1408 : Clause :=
  clause 1408 "@1408" "550cde61572a1006" [
    express .provider .possibility .user [.«变更服务经营者»] { alternatives := [.«控制权变动», .«全部部分业务资产出售»] },
    express .provider .duty .user [.«新方按实质相同方式履行且不损用户权益»]
      { required := [.«变更经营者»],
        excluded := [.«另行通知»] }]

-- 补充 · 平台有权纳入明示适用且有约束力的补充协议
def paragraph_1825 : Clause :=
  clause 1825 "@1825" "58540cdfb365fe4b" [
    express .provider .power .user [.«纳入明示适用且有约束力的补充协议»]] (needs := ["补充协议"])

-- 年龄 · 未满十八岁时，用户不得作为注册或未注册用户使用
def paragraph_2137 : Clause :=
  clause 2137 "@2137" "7347021ddfc1087b" [
    express .user .ban .provider [.«作为注册或未注册用户使用»] { required := [.«未满十八岁»] },
    express .minor .duty .provider [.«由家长监护人指导阅读并取得明确同意后再用»] { required := [.«已满十八岁», .«当地仍属未成年»] },
    express .provider .power .guardian [.«要求监护人提供同意证据»] { required := [.«有必要», .«当地仍属未成年»] }]

-- 登录 · 用户可通过支持的第三方账户登录
def paragraph_2778 : Clause :=
  clause 2778 "@2778" "d37789896e1f021c" [
    express .user .permission .provider [.«通过支持的第三方账户登录»]]

-- 使用 · 承诺条款总引
def paragraph_2944 : Clause :=
  clause 2944 "@2944" "dfb7f5a9848ca985" [] (reason := "承诺条款总引")

-- 真实 · 用户应提供时真实准确完整
def paragraph_3010 : Clause :=
  clause 3010 "@3010" "6d94d62b6402dde8" [
    express .user .duty .provider [.«提供时真实准确完整»],
    express .user .duty .provider [.«及时通知»] { required := [.«资料变更»] }] (sources := [2944])

-- 身份 · 用户不得冒名或虚构身份
def paragraph_3211 : Clause :=
  clause 3211 "@3211" "9887f5ebbed542a0" [
    express .user .ban .provider [.«冒名或虚构身份»]] (sources := [2944])

-- 保管 · 用户应妥善保管使用维护账户密码
def paragraph_3373 : Clause :=
  clause 3373 "@3373" "38daadb825e2524a" [
    express .user .duty .provider [.«妥善保管使用维护账户密码»],
    express .user .ban .provider [.«转租借售分享或以其他方式供他人使用»]] (sources := [2944])

-- 守法 · 用户应持续遵守适用法律规则政策及监管执法要求
def paragraph_3575 : Clause :=
  clause 3575 "@3575" "580491d87ea8296d" [
    express .user .duty .provider [.«持续遵守适用法律规则政策及监管执法要求»]] (sources := [2944])

-- 行为 · 用户承担的责任为经有权使用账号进行的所有行为
def paragraph_3802 : Clause :=
  clause 3802 "@3802" "c11ebc4dfb1d827f" [
    express .user .liability .provider [.«经有权使用账号进行的所有行为»]] (sources := [2944])

-- 中止 · 五项各自足够，不等于用户主动注销
def paragraph_3928 : Clause :=
  clause 3928 "@3928" "76c1e41e0e610b30" [] (reason := "五项各自足够，不等于用户主动注销")

-- 违约 · 违反协议时，平台有权暂停或永久终止账户、暂停中断永久终止服务
def paragraph_4151 : Clause :=
  clause 4151 "@4151" "2e43fdc89d5f7dd2" [
    express .provider .power .user [.«暂停或永久终止账户», .«暂停中断永久终止服务»] { required := [.«违反协议»] },
    express .provider .disclaimer .user [.«停号停服责任»] { required := [.«违反协议»] }] (sources := [3928])

-- 法令 · 适用法规监管政策要求时，平台有权暂停或永久终止账户、暂停中断永久终止服务
def paragraph_4214 : Clause :=
  clause 4214 "@4214" "3d8bf17f634714c1" [
    express .provider .power .user [.«暂停或永久终止账户», .«暂停中断永久终止服务»] { required := [.«适用法规监管政策要求»] },
    express .provider .disclaimer .user [.«停号停服责任»]
      { required := [.«适用法规监管政策要求»] }] (sources := [3928])

-- 闲置 · 连续六十日未用账号时，平台有权暂停或永久终止账户、暂停中断永久终止服务
def paragraph_4298 : Clause :=
  clause 4298 "@4298" "91e9bd0b862bd243" [
    express .provider .power .user [.«暂停或永久终止账户», .«暂停中断永久终止服务»] { required := [.«连续六十日未用账号»] },
    express .provider .disclaimer .user [.«停号停服责任»]
      { required := [.«连续六十日未用账号»] }] (sources := [3928])

-- 侵害 · 有理由相信造成或可能造成权益侵害时，平台有权暂停或永久终止账户、暂停中断永久终止服务
def paragraph_4356 : Clause :=
  clause 4356 "@4356" "f9e165c14f2a61d3" [
    express .provider .power .user [.«暂停或永久终止账户», .«暂停中断永久终止服务»]
      { required := [.«有理由相信造成或可能造成权益侵害»] },
    express .provider .disclaimer .user [.«停号停服责任»]
      { required := [.«有理由相信造成或可能造成权益侵害»] }] (sources := [3928])

-- 请求 · 用户要求停号停服时，平台有权暂停或永久终止账户、暂停中断永久终止服务
def paragraph_4523 : Clause :=
  clause 4523 "@4523" "0be4dee9d6545b9c" [
    express .provider .power .user [.«暂停或永久终止账户», .«暂停中断永久终止服务»] { required := [.«用户要求停号停服»] },
    express .provider .disclaimer .user [.«停号停服责任»]
      { required := [.«用户要求停号停服»] }] (sources := [3928])

-- 注销 · 本人账号且无待处理交易且无未决争议或程序，未开续费或已关闭续费，排除适用法规限制或本协议另约时，用户可随时无因邮件注销
def paragraph_4565 : Clause :=
  clause 4565 "@4565" "7a43b1d5bfb4d05b" [
    express .user .permission .provider [.«随时无因邮件注销»]
      { required := [.«本人账号», .«无待处理交易», .«无未决争议或程序»],
        alternatives := [.«未开续费», .«已关闭续费»],
        excluded := [.«适用法规限制», .«本协议另约»] }]
    (needs := ["第2.2条后列四项"])

-- 成功 · 注销成功时，用户对应的效果为不能继续用账号
def paragraph_4916 : Clause :=
  clause 4916 "@4916" "67211bee491c2aad" [
    express .user .effect .provider [.«不能继续用账号»] { required := [.«注销成功»] }] (sources := [4565])

-- 放弃 · 注销成功，排除适用法规另有要求或监管另有要求时，用户对应的效果为自动放弃现有将来未用权益、无权要求查找取回或出示记录
def paragraph_4977 : Clause :=
  clause 4977 "@4977" "f94ccb98395504d6" [
    express .user .effect .provider [.«自动放弃现有将来未用权益», .«无权要求查找取回或出示记录»]
      { required := [.«注销成功»],
        excluded := [.«适用法规另有要求», .«监管另有要求»] }] (sources := [4565])

-- 不可恢复 · 注销成功时，用户对应的效果为无法恢复账号
def paragraph_5395 : Clause :=
  clause 5395 "@5395" "4ddeda497a6602cf" [
    express .user .effect .provider [.«无法恢复账号»] { required := [.«注销成功»] }] (sources := [4565])

-- 条件 · 四项须同时满足，续费只在已开启时要求取消
def paragraph_5452 : Clause :=
  clause 5452 "@5452" "0f6f4c730acf3091" [] (sources := [4565]) (reason := "四项须同时满足，续费只在已开启时要求取消")

-- 主体 · 申请注销时，用户应确保是本人账号
def paragraph_5527 : Clause :=
  clause 5527 "@5527" "8d695cd504f88f95" [
    express .user .duty .provider [.«确保是本人账号»] { required := [.«申请注销»] }] (sources := [5452])

-- 交易 · 申请注销时，用户应确保无待处理交易
def paragraph_5606 : Clause :=
  clause 5606 "@5606" "16920f9955941181" [
    express .user .duty .provider [.«确保无待处理交易»] { required := [.«申请注销»] }] (sources := [5452])

-- 续费 · 申请注销且曾开启自动续费时，用户应事先关闭续费
def paragraph_5679 : Clause :=
  clause 5679 "@5679" "e2df1443fa7c7383" [
    express .user .duty .provider [.«事先关闭续费»]
      { required := [.«申请注销», .«曾开启自动续费»] }] (sources := [5452])

-- 争议 · 申请注销时，用户应确保无未决投诉举报诉讼仲裁调查等
def paragraph_5812 : Clause :=
  clause 5812 "@5812" "5173224467cfd3d4" [
    express .user .duty .provider [.«确保无未决投诉举报诉讼仲裁调查等»]
      { required := [.«申请注销»] }] (sources := [5452])

-- 存续 · 注销成功时，用户对应的效果为不豁免既往服务使用责任
def paragraph_5999 : Clause :=
  clause 5999 "@5999" "c911120627489f2f" [
    express .user .effect .provider [.«不豁免既往服务使用责任»] { required := [.«注销成功»] }]

-- 使用 · 用户应仅依适用法律和本协议使用
def paragraph_6172 : Clause :=
  clause 6172 "@6172" "d406f80b7d26be67" [
    express .user .duty .provider [.«仅依适用法律和本协议使用»],
    express .user .duty .provider [.«仅作个人私人非商业使用»] { excluded := [.«平台事先书面同意»] }]

-- 损害 · 用户不得危害未成年或他人
def paragraph_6629 : Clause :=
  clause 6629 "@6629" "981977f11d3436ee" [
    express .user .ban .provider [.«危害未成年或他人»] (ways := [.direct, .assist])] (sources := [6172])

-- 违法 · 用户不得侵害平台或他人权益及其他违法犯罪
def paragraph_6673 : Clause :=
  clause 6673 "@6673" "230d0e7828e1acfc" [
    express .user .ban .provider [.«侵害平台或他人权益及其他违法犯罪»] (ways := [.direct, .assist])] (sources := [6172])

-- 获取 · 排除平台事先书面同意时，用户不得以任意方式获取内容或数据
def paragraph_6814 : Clause :=
  clause 6814 "@6814" "5eb7c8fff5411374" [
    express .user .ban .provider [.«以任意方式获取内容或数据»]
      { excluded := [.«平台事先书面同意»] } (ways := [.direct, .assist])] (sources := [6172])

-- 软件 · 用户不得复制修改反向分析拆解导出源码等
def paragraph_7140 : Clause :=
  clause 7140 "@7140" "4bc228744060441a" [
    express .user .ban .provider [.«复制修改反向分析拆解导出源码等»] (ways := [.direct, .assist])] (sources := [6172])

-- 安全 · 用户不得规避篡改阻碍破坏安全措施
def paragraph_7378 : Clause :=
  clause 7378 "@7378" "4ef2867f15f22c5c" [
    express .user .ban .provider [.«规避篡改阻碍破坏安全措施»] (ways := [.direct, .assist])] (sources := [6172])

-- 公开 · 排除平台事先书面同意或法律允许展示时，用户不得有偿或无偿公开展示全部或部分服务
def paragraph_7502 : Clause :=
  clause 7502 "@7502" "f07a7cf87f9ca353" [
    express .user .ban .provider [.«有偿或无偿公开展示全部或部分服务»]
      { excluded := [.«平台事先书面同意», .«法律允许展示»] } (ways := [.direct, .assist])] (sources := [6172])

-- 诚信 · 用户不得不当或违反诚信利用服务
def paragraph_7694 : Clause :=
  clause 7694 "@7694" "3ef93a592cb8a0f0" [
    express .user .ban .provider [.«不当或违反诚信利用服务»] (ways := [.direct, .assist])] (sources := [6172])

-- 来源 · 用户不得使他人误认内容由平台传输
def paragraph_7941 : Clause :=
  clause 7941 "@7941" "d485aeb71834aa2b" [
    express .user .ban .provider [.«使他人误认内容由平台传输»] (ways := [.direct, .assist])] (sources := [6172])

-- 传播 · 用户不得上传发布传输病毒政治宣传商业垃圾侵权或无权传输内容
def paragraph_8050 : Clause :=
  clause 8050 "@8050" "136c1d4cc007bfc6" [
    express .user .ban .provider [.«上传发布传输病毒政治宣传商业垃圾侵权或无权传输内容»] (ways := [.direct, .assist])] (sources := [6172])

-- 个人信息 · 用户不得收集可能识别个人的信息
def paragraph_8442 : Clause :=
  clause 8442 "@8442" "12127f0728bb8d8b" [
    express .user .ban .provider [.«收集可能识别个人的信息»] (ways := [.direct, .assist])] (sources := [6172])

-- 广告 · 用户不得散发未请求或批量商业推广
def paragraph_8533 : Clause :=
  clause 8533 "@8533" "a8b98c04f607e08b" [
    express .user .ban .provider [.«散发未请求或批量商业推广»] (ways := [.direct, .assist])] (sources := [6172])

-- 指标 · 用户不得鼓励引起虚假互动计量或操纵指标
def paragraph_8653 : Clause :=
  clause 8653 "@8653" "aa5d986174b0499f" [
    express .user .ban .provider [.«鼓励引起虚假互动计量或操纵指标»] (ways := [.direct, .assist])] (sources := [6172])

-- 投诉 · 用户不得滥用举报标记投诉争议申诉含无根据提交
def paragraph_8797 : Clause :=
  clause 8797 "@8797" "91bcf362cbd2b8cd" [
    express .user .ban .provider [.«滥用举报标记投诉争议申诉含无根据提交»] (ways := [.direct, .assist])] (sources := [6172])

-- 隐私 · 用户可查个人信息处理说明
def paragraph_8955 : Clause :=
  clause 8955 "@8955" "e0f0f151e331585f" [
    express .user .permission .provider [.«查个人信息处理说明»]] (needs := ["国际隐私政策"])

-- 第三方 · 平台可能含第三方链接
def paragraph_9120 : Clause :=
  clause 9120 "@9120" "177a8b424b87beee" [
    express .provider .possibility .user [.«含第三方链接»],
    express .provider .effect .user [.«不控制审改外站内容与活动»],
    express .user .effect .provider [.«适用第三方条款和隐私实践»] { required := [.«访问外站»] },
    express .user .possibility .provider [.«隐私及安全风险»] { required := [.«访问外站»] },
    express .provider .disclaimer .user [.«外链损失全类型责任»]
      { required := [.«访问外站», .«法律允许免责»] }]
    (needs := ["第三方条款及隐私政策"])

-- 推广 · 提供服务中时，平台可依法在任意位置含上传内容投放各类广告
def paragraph_10023 : Clause :=
  clause 10023 "@10023" "923002a10d777a19" [
    express .provider .permission .user [.«依法在任意位置含上传内容投放各类广告»] { required := [.«提供服务中»] }]

-- 许可 · 分享内容或发布内容或上传内容时，用户对应的效果为视为非保密非专有
def paragraph_10484 : Clause :=
  clause 10484 "6.1" "46734bac60833cbf" [
    express .user .effect .provider [.«视为非保密非专有»] { alternatives := [.«分享内容», .«发布内容», .«上传内容»] },
    express .provider .effect .user [.«不主张用户作品所有权»],
    express .provider .permission .user [.«永久非独家全球免费使用访问存储展示复制»]
      { required := [.«分享发布或上传», .«遵守相关法律和隐私政策»],
        alternatives := [.«提供服务», .«改进服务», .«开发服务», .«宣传服务», .«研究改进服务»] },
    express .provider .noDuty .user [.«另行同意通知补偿»]
      { required := [.«分享发布或上传», .«遵守相关法律和隐私政策»],
        alternatives := [.«提供服务», .«改进服务», .«开发服务», .«宣传服务», .«研究改进服务»] },
    express .provider .power .user [.«删除或拒绝发布内容»]
      { required := [.«自主判断»],
        alternatives := [.«违法违约», .«涉嫌违法违约»] }]
    (needs := ["国际隐私政策"])

-- 平台 · 排除另有约定或第六点一另定时，相关主体对应的效果为服务相关内容技术数据等权利归平台或关联方
def paragraph_11239 : Clause :=
  clause 11239 "6.2" "8008f1558b64a441" [
    express .group .effect .provider [.«服务相关内容技术数据等权利归平台或关联方»] { excluded := [.«另有约定», .«第六点一另定»] },
    express .user .ban .provider [.«复制传播展示下载等使用平台材料»]
      { excluded := [.«平台许可»] }] (sources := [10484])

-- 商标 · 相关主体对应的效果为名称标志为香港或其他地商标
def paragraph_12081 : Clause :=
  clause 12081 "6.3" "5e607768ee358d2a" [
    express .group .effect .provider [.«名称标志为香港或其他地商标»],
    express .anyone .ban .provider [.«展示使用处理商标»] { excluded := [.«平台事先书面授权»] },
    express .user .ban .provider [.«对他人声称有权处理标识»]]

-- 专有 · 平台对应的效果为享有专有原创独占内容权利
def paragraph_12516 : Clause :=
  clause 12516 "6.4" "e6b68b27c9a7677f" [
    express .provider .effect .user [.«享有专有原创独占内容权利»],
    express .user .ban .provider [.«复制传播提供观看或其他侵权»] { excluded := [.«平台事先书面同意»] }]

-- 投诉 · 认为内容侵权时，用户被建议依知识产权政策通知平台
def paragraph_12859 : Clause :=
  clause 12859 "6.5" "7ba01700fab2d9d5" [
    express .user .advice .provider [.«依知识产权政策通知平台»]
      { required := [.«认为内容侵权»] }]
    (needs := ["知识产权政策"])

-- 违约 · 违反本协议或违反补充协议或违反使用相关法规时，用户对应的效果为视为违约
def paragraph_13143 : Clause :=
  clause 13143 "@13143" "1a931741f1001a36" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反本协议», .«违反补充协议», .«违反使用相关法规»] }] (sources := [1825])

-- 内容 · 发布信息构成违约时，平台有权立即删屏等处理内容、暂停查封取消禁止账户或服务
def paragraph_13449 : Clause :=
  clause 13449 "@13449" "51b7440894f392df" [
    express .provider .power .user [.«立即删屏等处理内容», .«暂停查封取消禁止账户或服务»] { required := [.«发布信息构成违约»] }]

-- 措施 · 违约时，平台有权依规暂停终止账户、部分全部暂停中断永久终止服务、从约定赔偿额扣除
def paragraph_13837 : Clause :=
  clause 13837 "@13837" "e853b7de50107931" [
    express .provider .power .user [.«依规暂停终止账户», .«部分全部暂停中断永久终止服务», .«从约定赔偿额扣除»]
      { required := [.«违约»] }]
    (needs := ["对应规则"])

-- 免责 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担合同侵权等直接间接损失
def paragraph_14215 : Clause :=
  clause 14215 "@14215" "09ebb68aeeaec484" [
    express .group .disclaimer .anyone [.«合同侵权等直接间接损失»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }]

-- 使用 · 使用或不能使用服务且法律允许免责，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担使用或不可用致损
def paragraph_14865 : Clause :=
  clause 14865 "7.3.(I)" "ea477af3af10f79c" [
    express .group .disclaimer .anyone [.«使用或不可用致损»]
      { required := [.«使用或不能使用服务», .«法律允许免责»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215])

-- 材料 · 使用站内信息内容且法律允许免责，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担内容信息使用致损
def paragraph_14912 : Clause :=
  clause 14912 "7.3.(II)" "1eb15f0870d7a740" [
    express .group .disclaimer .anyone [.«内容信息使用致损»]
      { required := [.«使用站内信息内容», .«法律允许免责»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215])

-- 提供 · 通过平台提供服务且法律允许免责，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担经平台服务致损
def paragraph_14964 : Clause :=
  clause 14964 "7.3.(III)" "f7bef97d99168fb4" [
    express .group .disclaimer .anyone [.«经平台服务致损»]
      { required := [.«通过平台提供服务», .«法律允许免责»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215])

-- 隐私 · 个人信息被截取或未授权访问且法律允许免责，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担个人信息被截取或未授权访问致损
def paragraph_15024 : Clause :=
  clause 15024 "7.3.(IV)" "2255fee1ce236c51" [
    express .group .disclaimer .anyone [.«个人信息被截取或未授权访问致损»]
      { required := [.«个人信息被截取或未授权访问», .«法律允许免责»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215])

-- 数据 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担数据丢失损坏
def paragraph_15260 : Clause :=
  clause 15260 "7.3.(A)" "1e8868dd647e596f" [
    express .group .disclaimer .anyone [.«数据丢失损坏»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 利润 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担利润损失
def paragraph_15292 : Clause :=
  clause 15292 "7.3.(B)" "ee4075cf351021d1" [
    express .group .disclaimer .anyone [.«利润损失»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 储蓄 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担预期节约落空
def paragraph_15313 : Clause :=
  clause 15313 "7.3.(C)" "5e3495af46db725b" [
    express .group .disclaimer .anyone [.«预期节约落空»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 机会 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担商机损失
def paragraph_15346 : Clause :=
  clause 15346 "7.3.(D)" "e9b458f257e6cc56" [
    express .group .disclaimer .anyone [.«商机损失»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 商誉 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担商誉损失
def paragraph_15380 : Clause :=
  clause 15380 "7.3.(E)" "f80be714f0618083" [
    express .group .disclaimer .anyone [.«商誉损失»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 声誉 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担声誉损失
def paragraph_15402 : Clause :=
  clause 15402 "7.3.(F)" "fac452267d9270dd" [
    express .group .disclaimer .anyone [.«声誉损失»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 特别 · 法律允许免责，使用或不能使用服务或使用站内信息内容或通过平台提供服务或个人信息被截取或未授权访问，排除过失致死伤或欺诈或欺诈性陈述或故意或重大过失致损时，相关主体声明免于承担特别或惩罚赔偿
def paragraph_15430 : Clause :=
  clause 15430 "7.3.(G)" "eb8b80485aefa4c7" [
    express .group .disclaimer .anyone [.«特别或惩罚赔偿»]
      { required := [.«法律允许免责»],
        alternatives := [.«使用或不能使用服务», .«使用站内信息内容», .«通过平台提供服务», .«个人信息被截取或未授权访问»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] }] (sources := [14215, 15024])

-- 预见性 · 相关责任成立且法律允许限制且符合上文条件，排除另有限制或另有排除时，平台对应的效果为责任限合理可预见损失
def paragraph_15462 : Clause :=
  clause 15462 "@15462" "0a04f94cc499d859" [
    express .provider .effect .user [.«责任限合理可预见损失»]
      { required := [.«相关责任成立», .«法律允许限制», .«符合上文条件»],
        excluded := [.«另有限制», .«另有排除»] }] (sources := [14215])

-- 总额 · 首段例外能否贯穿总额句分别读，以同币种价值比较，不计算汇率
def paragraph_15786 : Clause :=
  clause 15786 "@15786" "12e2f0e3a5879ae5" [
    express .provider .effect .user [.«总额上限为十美元与购买价较高者»]
      { required := [.«相关责任成立», .«适用金额上限»] } (reading := .carveOutDisclaimer),
    express .provider .effect .user [.«总额上限为十美元与购买价较高者»]
      { required := [.«相关责任成立», .«适用金额上限»],
        excluded := [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»] } (reading := .carveOutAll)] (sources := [14215])

-- 违约 · 平台不遵约且因违约或未尽合理谨慎技能受损，显然将发生或接受时双方知悉可能发生，排除间接损失时，平台承担的责任为直接可预见损失
def paragraph_16097 : Clause :=
  clause 16097 "@16097" "f72a4bfc48692fb6" [
    express .provider .liability .user [.«直接可预见损失»]
      { required := [.«平台不遵约», .«因违约或未尽合理谨慎技能受损»],
        alternatives := [.«显然将发生», .«接受时双方知悉可能发生»],
        excluded := [.«间接损失»] },
    express .provider .disclaimer .user [.«间接或不可预见损失»]
      { required := [.«平台不遵约»],
        alternatives := [.«间接损失», .«并非合理可预见»] },
    express .provider .effect .user [.«属合理可预见»] { alternatives := [.«显然将发生», .«接受时双方知悉可能发生»] }]

-- 赔偿 · 违反法律或违反协议或使用中未经许可的作为不作为时，用户应赔偿平台人员授权方等一切损失责任和索赔
def paragraph_16563 : Clause :=
  clause 16563 "@16563" "7771456817fe43c2" [
    express .user .duty .group [.«赔偿平台人员授权方等一切损失责任和索赔»]
      { alternatives := [.«违反法律», .«违反协议», .«使用中未经许可的作为不作为»] },
    express .user .duty .provider [.«逐额偿付含间接商誉和解应诉费用»] { required := [.«使用或滥用造成平台损失»] }]

-- 现状 · 平台应依约依法按现状可用提供
def paragraph_17554 : Clause :=
  clause 17554 "@17554" "2d0ccee549606cd6" [
    express .provider .duty .user [.«依约依法按现状可用提供»],
    express .provider .disclaimer .user [.«信息内容适销适用权属不侵权等保证»] { required := [.«法律允许免责»] },
    express .provider .disclaimer .user [.«安全无错准确完整可靠及无害保证»],
    express .provider .possibility .user [.«中断迟延失灵不可用»] { required := [.«网络问题»] }]

-- 故障 · 维护设备系统故障攻击停电或罢工暴乱灾害战争疫情或政府行为或机关命令或第三方致损，排除法律另有规定时，平台声明免于承担对用户他人损失
def paragraph_18593 : Clause :=
  clause 18593 "@18593" "e0b8f8ba6b45a723" [
    express .provider .disclaimer .user [.«对用户他人损失»]
      { alternatives := [.«维护设备系统故障攻击停电», .«罢工暴乱灾害战争疫情», .«政府行为或机关命令», .«第三方致损»],
        excluded := [.«法律另有规定»] }]

-- 修订 · 平台有权不损法定权利下修订补充
def paragraph_19096 : Clause :=
  clause 19096 "@19096" "10a3a237091a21a0" [
    express .provider .power .user [.«不损法定权利下修订补充»],
    express .provider .duty .user [.«更新文首生效日»] { required := [.«修订协议»] },
    express .parties .effect .provider [.«新版在指定日立即生效»] { required := [.«修订协议»] }]

-- 提示 · 权益实质变化时，平台应弹窗通知
def paragraph_19556 : Clause :=
  clause 19556 "@19556" "bda24f35949a2bef" [
    express .provider .duty .user [.«弹窗通知»] { required := [.«权益实质变化»] },
    express .user .duty .provider [.«停用»] { required := [.«不同意修订»] },
    express .user .effect .provider [.«视为阅读认可同意»] { required := [.«修订生效后继续使用»] }]

-- 美国 · 美国用户且修订协议时，平台应按第九条通知更新
def paragraph_19956 : Clause :=
  clause 19956 "@19956" "e4663f65c010a1e3" [
    express .provider .duty .user [.«按第九条通知更新»]
      { required := [.«美国用户», .«修订协议»] }]
    (needs := ["第9条"])

-- 印尼 · 区域条件排除于美国见证
def paragraph_20072 : Clause :=
  clause 20072 "@20072" "119e2904979754fa" [
    express .provider .duty .user [.«弹窗通知»] { required := [.«印尼用户», .«权益实质变化»] },
    express .user .permission .provider [.«点击接受继续使用»] { required := [.«印尼用户», .«权益实质变化»] },
    express .user .duty .provider [.«停用»] { required := [.«印尼用户», .«不同意修订»] }]

-- 送达 · 平台可站内文书通信私信系统弹窗推送等通知
def paragraph_20354 : Clause :=
  clause 20354 "@20354" "e85382ec1e52a8e9" [
    express .provider .permission .user [.«站内文书通信私信系统弹窗推送等通知»],
    express .user .duty .provider [.«定期查看通知»]]

-- 咨询 · 用户可邮件咨询投诉
def paragraph_20642 : Clause :=
  clause 20642 "@20642" "cbf3efb96dc540db" [
    express .user .permission .provider [.«邮件咨询投诉»],
    express .provider .duty .user [.«尽快回复»] { required := [.«收到咨询投诉»] }]

-- 生效 · 点击接受或继续使用服务或协议另定生效情形时，双方对应的效果为生效持续至终止
def paragraph_20976 : Clause :=
  clause 20976 "@20976" "4106cba0acab9854" [
    express .parties .effect .provider [.«生效持续至终止»]
      { alternatives := [.«点击接受», .«继续使用服务», .«协议另定生效情形»] },
    express .user .permission .provider [.«随时删除或关闭应用»] { required := [.«遵守协议»] }]

-- 终止 · 违约或不遵守条款时，双方对应的效果为协议立即终止无需另行通知
def paragraph_21275 : Clause :=
  clause 21275 "@21275" "a0d15f19338074e7" [
    express .parties .effect .provider [.«协议立即终止无需另行通知»] { alternatives := [.«违约», .«不遵守条款»] },
    express .provider .power .user [.«随时有因无因不预告终止或暂停协议»],
    express .provider .power .user [.«要求立即停止纠正»] { required := [.«违法使用»] },
    express .provider .power .user [.«采取必要合法措施含终止访问»] { alternatives := [.«违法使用持续», .«违反持续»] }]

-- 法律 · 双方对应的效果为适用香港法律排除冲突规则
def paragraph_21986 : Clause :=
  clause 21986 "@21986" "473e857a23ca2295" [
    express .parties .effect .provider [.«适用香港法律排除冲突规则»]]

-- 协商 · 服务争议时，双方应首先尝试善意协商
def paragraph_22123 : Clause :=
  clause 22123 "@22123" "a127cb82124d3bb4" [
    express .parties .duty .provider [.«首先尝试善意协商»] { required := [.«服务争议»] }]

-- 仲裁 · 服务争议时，双方可提交香港国际仲裁中心按其规则仲裁
def paragraph_22290 : Clause :=
  clause 22290 "@22290" "48d629cf101df6f3" [
    express .parties .permission .provider [.«提交香港国际仲裁中心按其规则仲裁»] { required := [.«服务争议»] },
    express .parties .noDuty .provider [.«将友好协商作为仲裁先决条件»],
    express .parties .effect .provider [.«香港仲裁中文程序裁决终局有约束»]
      { required := [.«依约仲裁»] }]
    (needs := ["香港国际仲裁中心仲裁规则"])

-- 可分 · 条款废止或条款无效或条款不可执行时，双方对应的效果为单条可分不影响余条
def paragraph_22767 : Clause :=
  clause 22767 "@22767" "2bc7beb6f1731a0c" [
    express .parties .effect .provider [.«单条可分不影响余条»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 让与 · 平台有权向关联方转让全部部分权利及请求权
def paragraph_22973 : Clause :=
  clause 22973 "@22973" "c1af2f405e1ad992" [
    express .provider .power .user [.«向关联方转让全部部分权利及请求权»],
    express .group .claim .user [.«依约请求赔偿»] { required := [.«请求权转给关联方», .«请求符合法规»] },
    express .provider .effect .user [.«排除其他第三方受益人»],
    express .provider .noDuty .user [.«向用户发书面通知»] { required := [.«权利转让»] },
    express .provider .duty .user [.«保证关联方继续履行且不损用户权益»] { required := [.«权利转让»] },
    express .provider .effect .user [.«未放弃权利»] { required := [.«用户违约», .«未立即行动»] }]

-- 标题 · 双方对应的效果为标题不影响解释
def paragraph_23982 : Clause :=
  clause 23982 "@23982" "26466870a28f76b1" [
    express .parties .effect .provider [.«标题不影响解释»]]

def agreement : Agreement where
  version := "alibaba-youku-services-us-80e5d12e901b8d61"
  operator := "Jet Brilliant Limited（香港，含子公司及关联方）"
  clauses := [
    paragraph_89, paragraph_539, paragraph_725, paragraph_1350,
    paragraph_1408, paragraph_1825, paragraph_2137, paragraph_2778,
    paragraph_2944, paragraph_3010, paragraph_3211, paragraph_3373,
    paragraph_3575, paragraph_3802, paragraph_3928, paragraph_4151,
    paragraph_4214, paragraph_4298, paragraph_4356, paragraph_4523,
    paragraph_4565, paragraph_4916, paragraph_4977, paragraph_5395,
    paragraph_5452, paragraph_5527, paragraph_5606, paragraph_5679,
    paragraph_5812, paragraph_5999, paragraph_6172, paragraph_6629,
    paragraph_6673, paragraph_6814, paragraph_7140, paragraph_7378,
    paragraph_7502, paragraph_7694, paragraph_7941, paragraph_8050,
    paragraph_8442, paragraph_8533, paragraph_8653, paragraph_8797,
    paragraph_8955, paragraph_9120, paragraph_10023, paragraph_10484,
    paragraph_11239, paragraph_12081, paragraph_12516, paragraph_12859,
    paragraph_13143, paragraph_13449, paragraph_13837, paragraph_14215,
    paragraph_14865, paragraph_14912, paragraph_14964, paragraph_15024,
    paragraph_15260, paragraph_15292, paragraph_15313, paragraph_15346,
    paragraph_15380, paragraph_15402, paragraph_15430, paragraph_15462,
    paragraph_15786, paragraph_16097, paragraph_16563, paragraph_17554,
    paragraph_18593, paragraph_19096, paragraph_19556, paragraph_19956,
    paragraph_20072, paragraph_20354, paragraph_20642, paragraph_20976,
    paragraph_21275, paragraph_21986, paragraph_22123, paragraph_22290,
    paragraph_22767, paragraph_22973, paragraph_23982]

end Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e
