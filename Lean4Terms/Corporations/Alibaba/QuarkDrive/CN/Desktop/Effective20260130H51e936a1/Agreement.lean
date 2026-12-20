import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人或团队等与夸克及其合作单位订立网盘协议
def paragraph_54 : Clause :=
  clause 54 "@54" "6344c15a82d3f3d5" [
    express .parties .effect .provider [.«个人或团队等与夸克及其合作单位订立网盘协议»]]

-- 组成 · 双方对应的效果为纳入服务规范规则
def paragraph_186 : Clause :=
  clause 186 "@186" "e75522abacbd8499" [
    express .parties .effect .provider [.«纳入服务规范规则»],
    express .user .duty .provider [.«使用前认真阅读理解尤其免责法律和争议条款»],
    express .user .effect .provider [.«使用即接受并遵守全部协议规范规则»] { required := [.«使用服务»] },
    express .provider .duty .user [.«粗体下划线标识免责限制»],
    express .minor .duty .provider [.«监护人陪读»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }] (needs := ["服务规范规则"])

-- 变更 · 双方对应的效果为覆盖网盘服务及升级更新
def paragraph_411 : Clause :=
  clause 411 "@411" "6a1c8e3f5452a2e4" [
    express .parties .effect .provider [.«覆盖网盘服务及升级更新»],
    express .provider .power .user [.«按需制定修改协议规则»],
    express .provider .duty .user [.«适当发布»] { required := [.«更新协议规则»] },
    express .user .duty .provider [.«不用或主动取消»] { required := [.«不同意条款或修改»] },
    express .user .effect .provider [.«视为接受全部含修改»]
      { alternatives := [.«登录», .«下载», .«查看», .«存储», .«其他使用»] }]

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_656 : Clause :=
  clause 656 "1.1" "fafbff43ce9ecc7c" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 最新上市公司财报披露的关联公司如广州市动景计算机科技有限公司
def paragraph_698 : Clause :=
  clause 698 "1.2" "569788bdb21183ad" [] (needs := ["阿里巴巴集团最新上市公司财报"]) (reason := "最新上市公司财报披露的关联公司如广州市动景计算机科技有限公司")

-- 生效 · 双方对应的效果为确认接受与使用孰先生效
def paragraph_801 : Clause :=
  clause 801 "2.1" "ebf1b06c6c84e326" [
    express .parties .effect .provider [.«确认接受与使用孰先生效»]]

-- 组成 · 双方对应的效果为隐私儿童及新增规则并入
def paragraph_855 : Clause :=
  clause 855 "2.2" "3805c20bd6860a7e" [
    express .parties .effect .provider [.«隐私儿童及新增规则并入»],
    express .user .effect .provider [.«视为同意遵守相应规则»]
      { required := [.«使用网盘»] }]
    (needs := ["夸克网盘隐私政策@AKJP", "儿童规则", "新增规则"])

-- 新增 · 排除另有明示时，双方对应的效果为新功能产品服务适用本协议
def paragraph_944 : Clause :=
  clause 944 "2.3" "1e60c5a0facb2775" [
    express .parties .effect .provider [.«新功能产品服务适用本协议»] { excluded := [.«另有明示»] }]

-- 平台 · 平台对应的效果为提供存储同步管理分享服务
def paragraph_1009 : Clause :=
  clause 1009 "@1009" "2166e33fb4652f80" [
    express .provider .effect .user [.«提供存储同步管理分享服务»],
    express .provider .ban .user [.«直接上传下载复制分享提供内容», .«修改编辑传输内容»]]

-- 变动 · 平台有权决定服务功能软件变更升级修改转移
def paragraph_1098 : Clause :=
  clause 1098 "@1098" "ba6011e1f5f29499" [
    express .provider .power .user [.«决定服务功能软件变更升级修改转移»],
    express .provider .duty .user [.«适当公示通知»] { required := [.«变更升级修改转移»] }]

-- 成本 · 用户应负担设备及接入费用
def paragraph_1165 : Clause :=
  clause 1165 "2(1)" "2e2be2864a4a78a5" [
    express .user .duty .provider [.«负担设备及接入费用»]]

-- 付费 · 平台对应的效果为分免费及会员服务
def paragraph_1280 : Clause :=
  clause 1280 "2(2)" "939da9acdce3a3e3" [
    express .provider .effect .user [.«分免费及会员服务»],
    express .user .duty .provider [.«在合法有效使用免费的基础上另行开通»] { required := [.«使用会员服务»] }]

-- 标准 · 平台有权单方修改收费服务标准方式费用和条款
def paragraph_1346 : Clause :=
  clause 1346 "2(3)" "fab13980878340f1" [
    express .provider .power .user [.«单方修改收费服务标准方式费用和条款»],
    express .group .power .user [.«单方修改收费服务标准方式费用和条款»] { required := [.«属关联公司»] },
    express .provider .possibility .user [.«部分服务改收费»],
    express .user .effect .provider [.«不能继续使用付费相关服务»] { required := [.«拒绝支付»] },
    express .provider .effort .user [.«网页公告或其他有效通知»] { required := [.«收费相关变更»] }]

-- 容量 · 平台有权按业务需要调整免费及付费容量
def paragraph_1502 : Clause :=
  clause 1502 "2(4)" "f33c18bd81235757" [
    express .provider .power .user [.«按业务需要调整免费及付费容量»],
    express .provider .ban .user [.«强制删除已有超额数据»] { required := [.«因容量调整超额»] }]

-- 超期 · 用户应遵守公布的期限文件大小限制等
def paragraph_1585 : Clause :=
  clause 1585 "2(5)" "a4b1528b20b22892" [
    express .user .duty .provider [.«遵守公布的期限文件大小限制等»],
    express .provider .duty .user [.«通知超期超容或不符规则»]
      { alternatives := [.«使用或存储到期», .«超容量», .«已不符合其他规则»] },
    express .provider .power .user [.«限制浏览播放上传下载速率分享等»]
      { alternatives := [.«超期使用», .«超容量»] }]
    (needs := ["公布的使用规则"])

-- 开通 · 进入入口或点击第三方分享网盘链接或购买收费服务或使用其他网盘服务时，用户对应的效果为视为成为网盘用户
def paragraph_1784 : Clause :=
  clause 1784 "3(1)" "c4498630b4f1a202" [
    express .user .effect .provider [.«视为成为网盘用户»]
      { alternatives := [.«进入入口», .«点击第三方分享网盘链接», .«购买收费服务», .«使用其他网盘服务»] }]

-- 冻结 · 免费网盘，超一年未登录夸克或超一年未用任一网盘服务时，平台应依约通知、免费网盘暂冻
def paragraph_1864 : Clause :=
  clause 1864 "3(2)" "3abf44f494b97b12" [
    express .provider .duty .user [.«依约通知», .«免费网盘暂冻»]
      { required := [.«免费网盘»],
        alternatives := [.«超一年未登录夸克», .«超一年未用任一网盘服务»] },
    express .provider .duty .user [.«免费延长一月备份»] { required := [.«免费网盘已冻结»] },
    express .user .permission .provider [.«申请解冻继续免费使用»]
      { required := [.«免费网盘已冻结», .«冻结一月内», .«登录夸克», .«进入网盘界面»] }]

-- 终止 · 严重违反网盘协议时，平台对应的效果为回收存储容量
def paragraph_2050 : Clause :=
  clause 2050 "3(3)" "2cdf3748537d9cc4" [
    express .provider .effect .user [.«回收存储容量»] { required := [.«严重违反网盘协议»] },
    express .provider .effect .user [.«回收存储容量»]
      { required := [.«冻结超一月»],
        excluded := [.«指定方式申请解冻»] },
    express .user .liability .provider [.«回收所致丢失清空等损失»] { required := [.«回收存储容量致损»] }]

-- 隐私 · 使用网盘时，平台可依公布政策收存用披露保护个人信息
def paragraph_2165 : Clause :=
  clause 2165 "@2165" "2fdf5e93b5ab5b01" [
    express .provider .permission .user [.«依公布政策收存用披露保护个人信息»] { required := [.«使用网盘»] },
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["夸克网盘隐私政策@AKJP"])

-- 风险 · 为安全和识别违规时，平台可能整合行为设备日志及关联合作信息判险验身防范并依法记录审计处置
def paragraph_2319 : Clause :=
  clause 2319 "@2319" "5d3b1e48b7f0d4eb" [
    express .provider .possibility .user [.«整合行为设备日志及关联合作信息判险验身防范并依法记录审计处置»]
      { required := [.«为安全和识别违规»] }]

-- 归属 · 平台对应的效果为网盘归公司且账号从属夸克账号
def paragraph_2548 : Clause :=
  clause 2548 "1" "040697d23909b21a" [
    express .provider .effect .user [.«网盘归公司且账号从属夸克账号»],
    express .user .effect .provider [.«获得网盘使用权»] { required := [.«开始使用网盘服务»] },
    express .user .ban .provider [.«滥用或提供账号网盘给第三方»],
    express .user .duty .provider [.«仅本人实际使用»],
    express .provider .power .user [.«免通知回收网盘使用权»] { required := [.«发现非初始注册人使用»] },
    express .provider .disclaimer .user [.«对用户或第三方回收责任»] { required := [.«发现非初始注册人使用»] },
    express .user .liability .provider [.«回收清空等损失»] { required := [.«因非初始用户被回收»] }]

-- 设备 · 用户应保管账号和网盘使用权并加强保护
def paragraph_2756 : Clause :=
  clause 2756 "2" "c6b56f6c6e950052" [
    express .user .duty .provider [.«保管账号和网盘使用权并加强保护»],
    express .user .liability .provider [.«账号网盘下全部活动»],
    express .user .ban .provider [.«累计绑定超过四台两系统合计»] { required := [.«电脑端网盘»] },
    express .user .duty .provider [.«立即通知公司»] { required := [.«发现网盘未授权使用»] },
    express .user .permission .provider [.«删除设备»] { required := [.«换机删除», .«属于前五次»] },
    express .user .permission .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后»],
        excluded := [.«七日窗口已有受限删除»] } (reading := .fromSixth),
    express .user .ban .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后», .«七日窗口已有受限删除»] } (reading := .fromSixth),
    express .user .permission .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后»],
        excluded := [.«七日窗口已有任意删除»] } (reading := .rollingWeek),
    express .user .ban .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后», .«七日窗口已有任意删除»] } (reading := .rollingWeek)]

-- 内容 · 用户或第三人承担的责任为各自上传使用责任含公开或私传
def paragraph_3034 : Clause :=
  clause 3034 "3" "766267aa67d21667" [
    express .userOrThird .liability .provider [.«各自上传使用责任含公开或私传»],
    express .provider .effect .user [.«仅供空间无法逐一审查质量安全合法真实准确»],
    express .user .duty .provider [.«审慎判断»]]

-- 守约 · 遵约守法时，用户可享网盘服务
def paragraph_3327 : Clause :=
  clause 3327 "4" "0ab8267d840032c3" [
    express .user .permission .provider [.«享网盘服务»] { required := [.«遵约守法»] }]

-- 凭据 · 排除夸克公司书面同意时，用户不得擅用出租出借网盘、获取他人账号密码等凭据访问权、为用户自动登录代理身份凭据
def paragraph_3377 : Clause :=
  clause 3377 "4(1)" "398411413a917451" [
    express .user .ban .provider [.«擅用出租出借网盘», .«获取他人账号密码等凭据访问权», .«为用户自动登录代理身份凭据»]
      { excluded := [.«夸克公司书面同意»] }] (sources := [3327])

-- 限制 · 限制发表传送传播储存下列内容
def paragraph_3479 : Clause :=
  clause 3479 "4(2)" "e1e7dd818b18203e" [] (sources := [3327]) (reason := "限制发表传送传播储存下列内容")

-- 原则 · 用户不得反宪法原则信息
def paragraph_3514 : Clause :=
  clause 3514 "4(2).i" "4f9012ec4cd15e4c" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_3531 : Clause :=
  clause 3531 "4(2).ii" "4c993e405eda5623" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 荣誉 · 用户不得损害国家荣誉和利益
def paragraph_3564 : Clause :=
  clause 3564 "4(2).iii" "34cfe01e407ba5cf" [
    express .user .ban .provider [.«损害国家荣誉和利益»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_3580 : Clause :=
  clause 3580 "4(2).iv" "f9eacd838fe8e437" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教和封建迷信
def paragraph_3604 : Clause :=
  clause 3604 "4(2).v" "0b2231bb18c622c7" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教和封建迷信»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 谣言 · 用户不得散布谣言扰乱社会秩序稳定
def paragraph_3627 : Clause :=
  clause 3627 "4(2).vi" "861edfe1333cf1bf" [
    express .user .ban .provider [.«散布谣言扰乱社会秩序稳定»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 暴力 · 用户不得散布淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_3651 : Clause :=
  clause 3651 "4(2).vii" "865f0b3fcf0b830d" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 侵权 · 用户不得侮辱诽谤侵害他人合法权益
def paragraph_3683 : Clause :=
  clause 3683 "4(2).viii" "f1dd0e5565d79edd" [
    express .user .ban .provider [.«侮辱诽谤侵害他人合法权益»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 其他 · 用户不得中国或所在国适用规范限制禁止的其他内容
def paragraph_3708 : Clause :=
  clause 3708 "4(2).ix" "19bf53fefba47982" [
    express .user .ban .provider [.«中国或所在国适用规范限制禁止的其他内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3479])

-- 知产 · 用户不得侵害公司或第三方知产商业秘密等权利内容
def paragraph_3768 : Clause :=
  clause 3768 "4(3)" "bbd9642a53ff5427" [
    express .user .ban .provider [.«侵害公司或第三方知产商业秘密等权利内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3327])

-- 广告 · 用户不得未经同意的广告及垃圾信息
def paragraph_3821 : Clause :=
  clause 3821 "4(4)" "eca9eea67825b908" [
    express .user .ban .provider [.«未经同意的广告及垃圾信息»] (ways := [.publish, .transmit, .distribute])] (sources := [3327])

-- 指令 · 用户不得改伪指令数据等改变内容或运行效果
def paragraph_3861 : Clause :=
  clause 3861 "4(5)" "0ec94e655b25ccc4" [
    express .user .ban .provider [.«改伪指令数据等改变内容或运行效果»]] (sources := [3327])

-- 干扰 · 用户不得干扰尝试或声称能干扰运行、规避尝试或声称能避保护或度量机制
def paragraph_3919 : Clause :=
  clause 3919 "4(6)" "f926abf7f39fe69d" [
    express .user .ban .provider [.«干扰尝试或声称能干扰运行», .«规避尝试或声称能避保护或度量机制»]] (sources := [3327])

-- 传播 · 用户不得技术获取下载地址并公开传播使第三方可下载
def paragraph_3996 : Clause :=
  clause 3996 "4(7)" "64a2b87c0d13060a" [
    express .user .ban .provider [.«技术获取下载地址并公开传播使第三方可下载»]] (sources := [3327])

-- 其他 · 用户不得其他不合法方式目的或违约使用
def paragraph_4070 : Clause :=
  clause 4070 "4(8)" "f3e26f8fd12c7c24" [
    express .user .ban .provider [.«其他不合法方式目的或违约使用»]] (sources := [3327])

-- 违约 · 发现网盘违约时，平台有权独立判断免预告立即终止部分或全部服务
def paragraph_4129 : Clause :=
  clause 4129 "5" "bfbdf53f36270610" [
    express .provider .power .user [.«独立判断免预告立即终止部分或全部服务»] { required := [.«发现网盘违约»] },
    express .provider .possibility .user [.«系统记录作违法证据»] { required := [.«发现传播违法信息»] },
    express .user .liability .provider [.«传播违法信息致索赔损害的全部责任»] { required := [.«违法上传传播致索赔或损害»] }]

-- 改正 · 平台对应的效果为按使用情况改善体验
def paragraph_4337 : Clause :=
  clause 4337 "6" "ce513e0ec54de951" [
    express .provider .effect .user [.«按使用情况改善体验»],
    express .provider .power .user [.«要求改正或必要修改删除暂停终止公示账号等»] { required := [.«发现网盘违约»] }]

-- 工具 · 工具功能时，用户应独立判断自主决定使用
def paragraph_4548 : Clause :=
  clause 4548 "7" "838043a169e3d6d3" [
    express .user .duty .provider [.«独立判断自主决定使用»] { required := [.«工具功能»] },
    express .provider .disclaimer .user [.«相关法律责任»]
      { alternatives := [.«用户工具操作致自身损害», .«用户工具操作致第三方损害»] }]

-- 转换 · 实现所选工具功能技术必要时，平台可能仅为优化体验作技术必要格式转换
def paragraph_4750 : Clause :=
  clause 4750 "8" "2f032464c109b191" [
    express .provider .possibility .user [.«仅为优化体验作技术必要格式转换»] { required := [.«实现所选工具功能技术必要»] }]

-- 产权 · 排除涉及第三方授权软件技术时，平台对应的效果为享有网盘相关知识产权
def paragraph_4941 : Clause :=
  clause 4941 "1@4941" "6b30f5ca3512d083" [
    express .provider .effect .user [.«享有网盘相关知识产权»] { excluded := [.«涉及第三方授权软件技术»] }]

-- 限制 · 排除夸克公司书面同意时，用户不得不论目的实施利用转让上述知识产权
def paragraph_5138 : Clause :=
  clause 5138 "2@5138" "15dcdae280bad44a" [
    express .user .ban .provider [.«不论目的实施利用转让上述知识产权»]
      { excluded := [.«夸克公司书面同意»] } (ways := [.direct, .allow]),
    express .provider .power .user [.«追究责任»] { required := [.«未许可实施利用转让»] }] (sources := [4941])

-- 源码 · 排除夸克公司书面同意时，用户不得反向工程反编译反汇编
def paragraph_5223 : Clause :=
  clause 5223 "3@5223" "2015db93dc86f4ca" [
    express .user .ban .provider [.«反向工程反编译反汇编»] { excluded := [.«夸克公司书面同意»] },
    express .provider .power .user [.«追究责任»] { required := [.«未经许可反向操作»] }]

-- 版权 · 允许他人访问分发上传内容时，用户应确保发布及相关行为符合版权政策
def paragraph_5324 : Clause :=
  clause 5324 "4@5324" "5d7e6cbdd7f71b56" [
    express .user .duty .provider [.«确保发布及相关行为符合版权政策»] { required := [.«允许他人访问分发上传内容»] }]

-- 删除 · 将通知按收到即可与限合格通知两读
def paragraph_5407 : Clause :=
  clause 5407 "4(1)@5407" "b26271b39cb86197" [
    express .user .duty .provider [.«立即删除或禁访并同时联系通知人»]
      { required := [.«允许他人访问分发上传内容», .«收到侵权通知»] } (reading := .noticeAsReceived),
    express .user .duty .provider [.«立即删除或禁访并同时联系通知人»]
      { required := [.«允许他人访问分发上传内容», .«收到侵权通知», .«第三方合格侵权通知»] } (reading := .validNoticeOnly)] (sources := [5324])

-- 限制 · 传制复制分享违法或侵权，有法规依据或第三方合格侵权通知时，平台有权独立判断屏蔽断链冻结访问限号或限制功能等
def paragraph_5461 : Clause :=
  clause 5461 "4(2)@5461" "f8c3ff384e0477af" [
    express .provider .power .user [.«独立判断屏蔽断链冻结访问限号或限制功能等»]
      { required := [.«传制复制分享违法或侵权»],
        alternatives := [.«有法规依据», .«第三方合格侵权通知»] }] (sources := [5324])

-- 视频 · 使用视频总结课件服务且用户授权时，平台对应的效果为读取视频特征并输出总结课件导图等
def paragraph_5644 : Clause :=
  clause 5644 "@5644" "3032878f8bdcfd55" [
    express .provider .effect .user [.«读取视频特征并输出总结课件导图等»] { required := [.«使用视频总结课件服务», .«用户授权»] }]

-- 录音 · 使用录音纪要且用户授权时，平台对应的效果为处理音频声纹仅区分说话人并显示
def paragraph_5782 : Clause :=
  clause 5782 "@5782" "4bc1c66554a3e6ef" [
    express .provider .effect .user [.«处理音频声纹仅区分说话人并显示»] { required := [.«使用录音纪要», .«用户授权»] },
    express .provider .ban .user [.«声纹关联身份信息»] { required := [.«使用录音纪要»] },
    express .provider .effect .user [.«收集视频转换文本智能总结»] { required := [.«使用录音纪要»] }]

-- 搜索 · 使用智能搜索时，平台对应的效果为向量存储分析转换照片形状色值等
def paragraph_5944 : Clause :=
  clause 5944 "@5944" "deff244697b7fb4e" [
    express .provider .effect .user [.«向量存储分析转换照片形状色值等»] { required := [.«使用智能搜索»] },
    express .provider .ban .user [.«直接处理照片», .«读取存储个人和隐私信息»] { required := [.«使用智能搜索»] }]

-- 文档 · 使用文档总结且用户授权时，平台对应的效果为读取文档文本图像等输出摘要大纲导图等
def paragraph_6083 : Clause :=
  clause 6083 "@6083" "b1696099ee3ea5be" [
    express .provider .effect .user [.«读取文档文本图像等输出摘要大纲导图等»] { required := [.«使用文档总结», .«用户授权»] }]

-- 问答 · 用户可文本提问
def paragraph_6219 : Clause :=
  clause 6219 "@6219" "55e32e66a1df7526" [
    express .user .permission .provider [.«文本提问»],
    express .provider .effect .user [.«结合网盘工具和个人文件响应输出多模态结果»] { required := [.«网盘知识问答»] },
    express .provider .effect .user [.«持续追踪链接及整理相簿证件发票等»] { required := [.«用户指令», .«网盘知识问答»] }]

-- 变更 · 平台有权随时变更中断终止部分或全部网络服务
def paragraph_6464 : Clause :=
  clause 6464 "1@6464" "7cbdd1e60693e0c8" [
    express .provider .power .user [.«随时变更中断终止部分或全部网络服务»],
    express .provider .noDuty .user [.«通知»] { required := [.«免费网络服务变更中断终止»] },
    express .provider .disclaimer .user [.«对用户或第三方责任»] { required := [.«免费网络服务变更中断终止»] }]

-- 风险 · 平台声明免于承担适用需求及取得产品服务材料符合预期的保证
def paragraph_6565 : Clause :=
  clause 6565 "2@6565" "13bcfaef6ce0eb01" [
    express .provider .disclaimer .user [.«适用需求及取得产品服务材料符合预期的保证»],
    express .user .liability .provider [.«使用取得资料风险及系统资料利润商誉等损失»] { required := [.«使用取得资料»] }]

-- 维护 · 检修维护致付费服务合理时间中断时，平台声明免于承担维护责任
def paragraph_6740 : Clause :=
  clause 6740 "3@6740" "819bbdd42e776235" [
    express .provider .disclaimer .user [.«维护责任»] { required := [.«检修维护致付费服务合理时间中断»] },
    express .provider .effort .user [.«尽可能事先通告»] { required := [.«检修维护致付费服务合理时间中断»] }]

-- 取消 · 平台有权随时任何原因变更删功能或取消终止
def paragraph_6843 : Clause :=
  clause 6843 "4@6843" "ae4e01f33103234a" [
    express .provider .power .user [.«随时任何原因变更删功能或取消终止»],
    express .user .effect .provider [.«服务使用权立即终止»] { required := [.«服务取消»] },
    express .user .possibility .provider [.«资产消失无法恢复»] { required := [.«服务终止»] }]

-- 授权 · 授权访问致损时，用户承担的责任为授权三方访问使用致纠纷损失
def paragraph_6932 : Clause :=
  clause 6932 "5@6932" "8137ff9e72e633b2" [
    express .user .liability .provider [.«授权三方访问使用致纠纷损失»] { required := [.«授权访问致损»] },
    express .provider .disclaimer .user [.«相应责任»] { required := [.«授权访问致损»] }]

-- 换号 · 停用绑定手机号时，用户应停号前审慎处理账号个人资产信息
def paragraph_6995 : Clause :=
  clause 6995 "6@6995" "9196701671cf224b" [
    express .user .duty .provider [.«停号前审慎处理账号个人资产信息»] { required := [.«停用绑定手机号»] },
    express .user .liability .provider [.«新机主登录窃取篡改删除文件致损»]
      { required := [.«停用绑定手机号», .«新机主登录破坏致损»],
        excluded := [.«已换绑», .«已解绑», .«已注销»] },
    express .provider .disclaimer .user [.«相应责任»]
      { required := [.«停用绑定手机号», .«新机主登录破坏致损»],
        excluded := [.«已换绑», .«已解绑», .«已注销»] }]

-- 送达 · 平台可通过公告邮件短信或其他有效方式通知
def paragraph_7159 : Clause :=
  clause 7159 "1@7159" "1d6b03809c9b1d9b" [
    express .provider .permission .user [.«通过公告邮件短信或其他有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_7228 : Clause :=
  clause 7228 "2@7228" "2f8aa060c9b4b4a2" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quarkdrive-desktop-cn-51e936a1dec2c3b9"
  operator := "广州市动悦信息技术有限公司及其合作单位"
  clauses := [
    paragraph_54, paragraph_186, paragraph_411, paragraph_656,
    paragraph_698, paragraph_801, paragraph_855, paragraph_944,
    paragraph_1009, paragraph_1098, paragraph_1165, paragraph_1280,
    paragraph_1346, paragraph_1502, paragraph_1585, paragraph_1784,
    paragraph_1864, paragraph_2050, paragraph_2165, paragraph_2319,
    paragraph_2548, paragraph_2756, paragraph_3034, paragraph_3327,
    paragraph_3377, paragraph_3479, paragraph_3514, paragraph_3531,
    paragraph_3564, paragraph_3580, paragraph_3604, paragraph_3627,
    paragraph_3651, paragraph_3683, paragraph_3708, paragraph_3768,
    paragraph_3821, paragraph_3861, paragraph_3919, paragraph_3996,
    paragraph_4070, paragraph_4129, paragraph_4337, paragraph_4548,
    paragraph_4750, paragraph_4941, paragraph_5138, paragraph_5223,
    paragraph_5324, paragraph_5407, paragraph_5461, paragraph_5644,
    paragraph_5782, paragraph_5944, paragraph_6083, paragraph_6219,
    paragraph_6464, paragraph_6565, paragraph_6740, paragraph_6843,
    paragraph_6932, paragraph_6995, paragraph_7159, paragraph_7228]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1
