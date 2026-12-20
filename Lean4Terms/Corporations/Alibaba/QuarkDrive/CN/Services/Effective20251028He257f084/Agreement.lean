import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人或团队等与夸克及其合作单位订约涵盖移动端电脑端网页及未来形态
def paragraph_69 : Clause :=
  clause 69 "@69" "875e04b12b44d93c" [
    express .parties .effect .provider [.«个人或团队等与夸克及其合作单位订约涵盖移动端电脑端网页及未来形态»]]

-- 组成 · 双方对应的效果为基于夸克协议不可分并纳入服务规范规则
def paragraph_252 : Clause :=
  clause 252 "@252" "684b6739526b637f" [
    express .parties .effect .provider [.«基于夸克协议不可分并纳入服务规范规则»],
    express .user .duty .provider [.«使用前认真阅读理解尤其免责法律和争议条款»],
    express .user .effect .provider [.«使用即接受并遵守全部协议规范规则»] { required := [.«使用服务»] },
    express .provider .duty .user [.«粗体下划线标识免责限制»],
    express .minor .duty .provider [.«监护人陪读»],
    express .user .permission .provider [.«咨询客服»]
      { required := [.«有协议疑问»] }]
    (needs := ["夸克用户协议@AKY", "服务规范规则"])

-- 变更 · 双方对应的效果为覆盖网盘服务及升级更新
def paragraph_512 : Clause :=
  clause 512 "@512" "6a1c8e3f5452a2e4" [
    express .parties .effect .provider [.«覆盖网盘服务及升级更新»],
    express .provider .power .user [.«按需制定修改协议规则»],
    express .provider .duty .user [.«适当发布»] { required := [.«更新协议规则»] },
    express .user .duty .provider [.«不用或主动取消»] { required := [.«不同意条款或修改»] },
    express .user .effect .provider [.«视为接受全部含修改»]
      { alternatives := [.«登录», .«下载», .«查看», .«存储», .«其他使用»] }]

-- 平台 · 平台对应的效果为提供存储同步管理分享服务
def paragraph_771 : Clause :=
  clause 771 "@771" "2166e33fb4652f80" [
    express .provider .effect .user [.«提供存储同步管理分享服务»],
    express .provider .ban .user [.«直接上传下载复制分享提供内容», .«修改编辑传输内容»]]

-- 变动 · 平台有权决定服务功能软件变更升级修改转移
def paragraph_860 : Clause :=
  clause 860 "@860" "ba6011e1f5f29499" [
    express .provider .power .user [.«决定服务功能软件变更升级修改转移»],
    express .provider .duty .user [.«适当公示通知»] { required := [.«变更升级修改转移»] }]

-- 成本 · 用户应负担设备及接入费用
def paragraph_928 : Clause :=
  clause 928 "2(1)" "dc95938a45feaab8" [
    express .user .duty .provider [.«负担设备及接入费用»]]

-- 付费 · 平台对应的效果为分免费及会员服务
def paragraph_1044 : Clause :=
  clause 1044 "2(2)" "08122cbb1ea399c0" [
    express .provider .effect .user [.«分免费及会员服务»],
    express .user .duty .provider [.«在合法有效使用免费的基础上另行开通»] { required := [.«使用会员服务»] }]

-- 标准 · 平台有权单方修改收费服务标准方式费用和条款
def paragraph_1111 : Clause :=
  clause 1111 "2(3)" "6fe24379739836ef" [
    express .provider .power .user [.«单方修改收费服务标准方式费用和条款»],
    express .group .power .user [.«单方修改收费服务标准方式费用和条款»] { required := [.«属关联公司»] },
    express .provider .possibility .user [.«部分服务改收费»],
    express .user .effect .provider [.«不能继续使用相关服务»] { required := [.«已开始收费», .«拒绝支付»] },
    express .provider .effort .user [.«网页公告或其他有效通知»] { required := [.«收费相关变更»] }]

-- 容量 · 平台有权按业务需要调整免费及付费容量
def paragraph_1272 : Clause :=
  clause 1272 "2(4)" "3d4c8be0ad59cf6e" [
    express .provider .power .user [.«按业务需要调整免费及付费容量»],
    express .provider .ban .user [.«强制删除已有超额数据»] { required := [.«因容量调整超额»] }]

-- 超期 · 用户应遵守公布的期限文件大小限制等
def paragraph_1356 : Clause :=
  clause 1356 "2(5)" "a4b1528b20b22892" [
    express .user .duty .provider [.«遵守公布的期限文件大小限制等»],
    express .provider .duty .user [.«通知超期超容或不符规则»]
      { alternatives := [.«使用或存储到期», .«超容量», .«已不符合其他规则»] },
    express .provider .power .user [.«限制浏览播放上传下载速率分享等»]
      { alternatives := [.«超期使用», .«超容量»] }]
    (needs := ["公布的使用规则"])

-- 开通 · 进入入口或点击第三方分享网盘链接或购买收费服务或使用其他网盘服务时，用户对应的效果为视为开通网盘
def paragraph_1556 : Clause :=
  clause 1556 "3(1)" "da2ecf499e84c393" [
    express .user .effect .provider [.«视为开通网盘»]
      { alternatives := [.«进入入口», .«点击第三方分享网盘链接», .«购买收费服务», .«使用其他网盘服务»] }]

-- 冻结 · 免费网盘，超一年未登录夸克或超一年未用任一网盘服务时，平台应依约通知、免费网盘暂冻
def paragraph_1634 : Clause :=
  clause 1634 "3(2)" "3abf44f494b97b12" [
    express .provider .duty .user [.«依约通知», .«免费网盘暂冻»]
      { required := [.«免费网盘»],
        alternatives := [.«超一年未登录夸克», .«超一年未用任一网盘服务»] },
    express .provider .duty .user [.«免费延长一月备份»] { required := [.«免费网盘已冻结»] },
    express .user .permission .provider [.«申请解冻继续免费使用»]
      { required := [.«免费网盘已冻结», .«冻结一月内», .«登录夸克», .«进入网盘界面»] }]

-- 终止 · 严重违反网盘协议时，平台对应的效果为回收存储容量
def paragraph_1820 : Clause :=
  clause 1820 "3(3)" "2cdf3748537d9cc4" [
    express .provider .effect .user [.«回收存储容量»] { required := [.«严重违反网盘协议»] },
    express .provider .effect .user [.«回收存储容量»]
      { required := [.«冻结超一月»],
        excluded := [.«指定方式申请解冻»] },
    express .user .liability .provider [.«回收所致丢失清空等损失»] { required := [.«回收存储容量致损»] }]

-- 隐私 · 使用网盘时，平台可依公布政策收存用披露保护个人信息
def paragraph_1935 : Clause :=
  clause 1935 "@1935" "b5f9d05b1d76593a" [
    express .provider .permission .user [.«依公布政策收存用披露保护个人信息»] { required := [.«使用网盘»] },
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["夸克隐私政策@AKD"])

-- 风险 · 为安全和识别违规时，平台可能整合行为设备日志及关联合作信息判险验身防范并依法记录审计处置
def paragraph_2087 : Clause :=
  clause 2087 "@2087" "5d3b1e48b7f0d4eb" [
    express .provider .possibility .user [.«整合行为设备日志及关联合作信息判险验身防范并依法记录审计处置»]
      { required := [.«为安全和识别违规»] }]

-- 归属 · 平台对应的效果为网盘归公司且账号从属夸克账号
def paragraph_2317 : Clause :=
  clause 2317 "1" "6b7eb2639913ecb0" [
    express .provider .effect .user [.«网盘归公司且账号从属夸克账号»],
    express .user .effect .provider [.«获得网盘使用权»] { required := [.«完成开通»] },
    express .user .ban .provider [.«滥用或提供账号网盘给第三方»],
    express .user .duty .provider [.«仅本人实际使用»],
    express .provider .power .user [.«免通知回收网盘使用权»] { required := [.«发现非初始注册人使用»] },
    express .provider .disclaimer .user [.«对用户或第三方回收责任»] { required := [.«发现非初始注册人使用»] },
    express .user .liability .provider [.«回收清空等损失»] { required := [.«因非初始用户被回收»] }]

-- 设备 · 用户应保管账号和网盘使用权并加强保护
def paragraph_2526 : Clause :=
  clause 2526 "2" "5d39f664b670b5c3" [
    express .user .duty .provider [.«保管账号和网盘使用权并加强保护»],
    express .user .liability .provider [.«账号网盘下全部活动»],
    express .user .ban .provider [.«累计绑定超过四台», .«超两台手机», .«超一台安卓平板», .«超一台苹果平板»]
      { required := [.«移动网盘»] },
    express .user .duty .provider [.«立即通知公司»] { required := [.«发现网盘未授权使用»] }]

-- 内容 · 用户或第三人承担的责任为各自上传使用责任含公开或私传
def paragraph_2706 : Clause :=
  clause 2706 "3" "6545a9545667da25" [
    express .userOrThird .liability .provider [.«各自上传使用责任含公开或私传»],
    express .provider .effect .user [.«仅供空间无法逐一审查质量安全合法真实准确»],
    express .user .duty .provider [.«审慎判断»]]

-- 守约 · 遵约守法时，用户可享网盘服务
def paragraph_3000 : Clause :=
  clause 3000 "4" "45993392811b9163" [
    express .user .permission .provider [.«享网盘服务»] { required := [.«遵约守法»] }]

-- 凭据 · 排除夸克公司书面同意时，用户不得擅用出租出借网盘、获取他人账号密码等凭据访问权、为用户自动登录代理身份凭据
def paragraph_3051 : Clause :=
  clause 3051 "4(1)" "fb8e40d1cfe2cc06" [
    express .user .ban .provider [.«擅用出租出借网盘», .«获取他人账号密码等凭据访问权», .«为用户自动登录代理身份凭据»]
      { excluded := [.«夸克公司书面同意»] }] (sources := [3000])

-- 限制 · 限制发表传送传播储存下列内容
def paragraph_3154 : Clause :=
  clause 3154 "4(2)" "7ab9dfe30e6eaee4" [] (sources := [3000]) (reason := "限制发表传送传播储存下列内容")

-- 原则 · 用户不得反宪法原则信息
def paragraph_3190 : Clause :=
  clause 3190 "4(2).i" "4f9012ec4cd15e4c" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_3207 : Clause :=
  clause 3207 "4(2).ii" "4c993e405eda5623" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 荣誉 · 用户不得损害国家荣誉和利益
def paragraph_3240 : Clause :=
  clause 3240 "4(2).iii" "485050cea06a9e83" [
    express .user .ban .provider [.«损害国家荣誉和利益»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_3257 : Clause :=
  clause 3257 "4(2).iv" "3fa6a8e8be0d4227" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教和封建迷信
def paragraph_3282 : Clause :=
  clause 3282 "4(2).v" "e7079fa967ee2549" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教和封建迷信»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 谣言 · 用户不得散布谣言扰乱社会秩序稳定
def paragraph_3306 : Clause :=
  clause 3306 "4(2).vi" "0ee71e24b85babf0" [
    express .user .ban .provider [.«散布谣言扰乱社会秩序稳定»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 暴力 · 用户不得散布淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_3331 : Clause :=
  clause 3331 "4(2).vii" "b80421153c79405e" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 侵权 · 用户不得侮辱诽谤侵害他人合法权益
def paragraph_3364 : Clause :=
  clause 3364 "4(2).viii" "4ced280067ef09ab" [
    express .user .ban .provider [.«侮辱诽谤侵害他人合法权益»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 其他 · 用户不得中国或所在国适用规范限制禁止的其他内容
def paragraph_3390 : Clause :=
  clause 3390 "4(2).ix" "b41dff2154fd5e06" [
    express .user .ban .provider [.«中国或所在国适用规范限制禁止的其他内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3154])

-- 知产 · 用户不得侵害公司或第三方知产商业秘密等权利内容
def paragraph_3451 : Clause :=
  clause 3451 "4(3)" "781ec61a7b8293f7" [
    express .user .ban .provider [.«侵害公司或第三方知产商业秘密等权利内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [3000])

-- 广告 · 用户不得未经同意的广告及垃圾信息
def paragraph_3506 : Clause :=
  clause 3506 "4(4)" "7d5f5c1403a9c77c" [
    express .user .ban .provider [.«未经同意的广告及垃圾信息»] (ways := [.publish, .transmit, .distribute])] (sources := [3000])

-- 指令 · 用户不得改伪指令数据等改变内容或运行效果
def paragraph_3547 : Clause :=
  clause 3547 "4(5)" "642819b4c8d86d16" [
    express .user .ban .provider [.«改伪指令数据等改变内容或运行效果»]] (sources := [3000])

-- 干扰 · 用户不得干扰尝试或声称能干扰运行、规避尝试或声称能避保护或度量机制
def paragraph_3606 : Clause :=
  clause 3606 "4(6)" "0d5e8e144d918c48" [
    express .user .ban .provider [.«干扰尝试或声称能干扰运行», .«规避尝试或声称能避保护或度量机制»]] (sources := [3000])

-- 传播 · 用户不得技术获取下载地址并公开传播使第三方可下载
def paragraph_3684 : Clause :=
  clause 3684 "4(7)" "64a2b87c0d13060a" [
    express .user .ban .provider [.«技术获取下载地址并公开传播使第三方可下载»]] (sources := [3000])

-- 其他 · 用户不得其他不合法方式目的或违约使用
def paragraph_3758 : Clause :=
  clause 3758 "4(8)" "08510092d7e96ee3" [
    express .user .ban .provider [.«其他不合法方式目的或违约使用»]] (sources := [3000])

-- 违约 · 发现网盘违约时，平台有权独立判断免预告立即终止部分或全部服务
def paragraph_3818 : Clause :=
  clause 3818 "5" "f3b72ed8e92d1063" [
    express .provider .power .user [.«独立判断免预告立即终止部分或全部服务»] { required := [.«发现网盘违约»] },
    express .provider .possibility .user [.«系统记录作违法证据»] { required := [.«发现传播违法信息»] },
    express .user .liability .provider [.«传播违法信息致索赔损害的全部责任»] { required := [.«违法上传传播致索赔或损害»] }]

-- 改正 · 平台对应的效果为按使用情况改善体验
def paragraph_4027 : Clause :=
  clause 4027 "6" "2a95b4391f91cf3d" [
    express .provider .effect .user [.«按使用情况改善体验»],
    express .provider .power .user [.«要求改正或必要修改删除暂停终止公示账号等»] { required := [.«发现网盘违约»] }]

-- 工具 · 工具功能时，用户应独立判断自主决定使用
def paragraph_4239 : Clause :=
  clause 4239 "7" "838043a169e3d6d3" [
    express .user .duty .provider [.«独立判断自主决定使用»] { required := [.«工具功能»] },
    express .provider .disclaimer .user [.«相关法律责任»]
      { alternatives := [.«用户工具操作致自身损害», .«用户工具操作致第三方损害»] }]

-- 转换 · 实现所选工具功能技术必要时，平台可能仅为优化体验作技术必要格式转换
def paragraph_4441 : Clause :=
  clause 4441 "8" "2f032464c109b191" [
    express .provider .possibility .user [.«仅为优化体验作技术必要格式转换»] { required := [.«实现所选工具功能技术必要»] }]

-- 代理 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用操作产品服务
def paragraph_4621 : Clause :=
  clause 4621 "9" "f2e65bac04f1a09f" [
    express .external .ban .provider [.«访问调用操作产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问调用操作产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«伪装或隐匿身份授权», .«规避突破校验和安全措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制和风险处置», .«依法追责追损»]
      { required := [.«漠视并违反前述要求»] }]
    (needs := ["平台协议及规则"])

-- 产权 · 排除涉及第三方授权软件技术时，平台对应的效果为享有网盘相关知识产权
def paragraph_4992 : Clause :=
  clause 4992 "1@4992" "e484f8368574cb4d" [
    express .provider .effect .user [.«享有网盘相关知识产权»] { excluded := [.«涉及第三方授权软件技术»] }]

-- 限制 · 排除夸克公司书面同意时，用户不得不论目的实施利用转让上述知识产权
def paragraph_5190 : Clause :=
  clause 5190 "2@5190" "b2dec43a91b55c97" [
    express .user .ban .provider [.«不论目的实施利用转让上述知识产权»]
      { excluded := [.«夸克公司书面同意»] } (ways := [.direct, .allow]),
    express .provider .power .user [.«追究责任»] { required := [.«未许可实施利用转让»] }] (sources := [4992])

-- 源码 · 排除夸克公司书面同意时，用户不得反向工程反编译反汇编
def paragraph_5276 : Clause :=
  clause 5276 "3@5276" "1fed5839dedbb416" [
    express .user .ban .provider [.«反向工程反编译反汇编»] { excluded := [.«夸克公司书面同意»] },
    express .provider .power .user [.«追究责任»] { required := [.«未经许可反向操作»] }]

-- 版权 · 允许他人访问分发上传内容时，用户应确保发布及相关行为符合版权政策
def paragraph_5378 : Clause :=
  clause 5378 "4@5378" "03679d8922abb900" [
    express .user .duty .provider [.«确保发布及相关行为符合版权政策»] { required := [.«允许他人访问分发上传内容»] }]

-- 删除 · 将通知按收到即可与限合格通知两读
def paragraph_5462 : Clause :=
  clause 5462 "4(1)@5462" "e2f2f27486e8325b" [
    express .user .duty .provider [.«立即删除或禁访并同时联系通知人»]
      { required := [.«允许他人访问分发上传内容», .«收到侵权通知»] } (reading := .noticeAsReceived),
    express .user .duty .provider [.«立即删除或禁访并同时联系通知人»]
      { required := [.«允许他人访问分发上传内容», .«收到侵权通知», .«第三方合格侵权通知»] } (reading := .validNoticeOnly)] (sources := [5378])

-- 限制 · 传制复制分享违法或侵权，有法规依据或第三方合格侵权通知时，平台有权独立判断屏蔽断链冻结访问限号或限制功能等
def paragraph_5517 : Clause :=
  clause 5517 "4(2)@5517" "3425bdfd731f40c3" [
    express .provider .power .user [.«独立判断屏蔽断链冻结访问限号或限制功能等»]
      { required := [.«传制复制分享违法或侵权»],
        alternatives := [.«有法规依据», .«第三方合格侵权通知»] }] (sources := [5378])

-- 变更 · 平台有权随时变更中断终止部分或全部网络服务
def paragraph_5690 : Clause :=
  clause 5690 "1@5690" "273753ffcd84e4c5" [
    express .provider .power .user [.«随时变更中断终止部分或全部网络服务»],
    express .provider .noDuty .user [.«通知»] { required := [.«免费网络服务变更中断终止»] },
    express .provider .disclaimer .user [.«对用户或第三方责任»] { required := [.«免费网络服务变更中断终止»] }]

-- 风险 · 平台声明免于承担适用需求及取得产品服务材料符合预期的保证
def paragraph_5792 : Clause :=
  clause 5792 "2@5792" "ba9b7b0e48447fd8" [
    express .provider .disclaimer .user [.«适用需求及取得产品服务材料符合预期的保证»],
    express .user .liability .provider [.«使用取得资料风险及系统资料利润商誉等损失»] { required := [.«使用取得资料»] }]

-- 维护 · 检修维护致付费服务合理时间中断时，平台声明免于承担维护责任
def paragraph_5968 : Clause :=
  clause 5968 "3@5968" "f0942b80f130fc84" [
    express .provider .disclaimer .user [.«维护责任»] { required := [.«检修维护致付费服务合理时间中断»] },
    express .provider .effort .user [.«尽可能事先通告»] { required := [.«检修维护致付费服务合理时间中断»] }]

-- 取消 · 平台有权随时任何原因变更删功能或取消终止
def paragraph_6072 : Clause :=
  clause 6072 "4@6072" "3386df932a7b6b71" [
    express .provider .power .user [.«随时任何原因变更删功能或取消终止»],
    express .provider .noDuty .user [.«理由或通知»] { alternatives := [.«服务取消», .«服务终止»] },
    express .user .effect .provider [.«服务使用权立即终止»] { required := [.«服务取消»] },
    express .user .possibility .provider [.«储存信息无法恢复»] { alternatives := [.«服务取消», .«服务终止»] }]

-- 授权 · 授权访问致损时，用户承担的责任为授权三方访问使用致纠纷损失
def paragraph_6202 : Clause :=
  clause 6202 "5@6202" "762d36ce0d213a6a" [
    express .user .liability .provider [.«授权三方访问使用致纠纷损失»] { required := [.«授权访问致损»] },
    express .provider .disclaimer .user [.«相应责任»] { required := [.«授权访问致损»] }]

-- 换号 · 停用绑定手机号时，用户应停号前审慎处理账号个人资产信息
def paragraph_6266 : Clause :=
  clause 6266 "6@6266" "db10cc5307ad166c" [
    express .user .duty .provider [.«停号前审慎处理账号个人资产信息»] { required := [.«停用绑定手机号»] },
    express .user .liability .provider [.«新机主登录窃取篡改删除文件致损»]
      { required := [.«停用绑定手机号», .«新机主登录破坏致损»],
        excluded := [.«已换绑», .«已解绑», .«已注销»] },
    express .provider .disclaimer .user [.«相应责任»]
      { required := [.«停用绑定手机号», .«新机主登录破坏致损»],
        excluded := [.«已换绑», .«已解绑», .«已注销»] }]

-- 送达 · 平台可通过公告邮件短信或其他有效方式通知
def paragraph_6432 : Clause :=
  clause 6432 "1@6432" "abdf2e073aca71ea" [
    express .provider .permission .user [.«通过公告邮件短信或其他有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_6502 : Clause :=
  clause 6502 "2@6502" "d104846d284924f3" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quarkdrive-services-cn-e257f084bac6cef9"
  operator := "夸克公司及其合作单位"
  clauses := [
    paragraph_69, paragraph_252, paragraph_512, paragraph_771,
    paragraph_860, paragraph_928, paragraph_1044, paragraph_1111,
    paragraph_1272, paragraph_1356, paragraph_1556, paragraph_1634,
    paragraph_1820, paragraph_1935, paragraph_2087, paragraph_2317,
    paragraph_2526, paragraph_2706, paragraph_3000, paragraph_3051,
    paragraph_3154, paragraph_3190, paragraph_3207, paragraph_3240,
    paragraph_3257, paragraph_3282, paragraph_3306, paragraph_3331,
    paragraph_3364, paragraph_3390, paragraph_3451, paragraph_3506,
    paragraph_3547, paragraph_3606, paragraph_3684, paragraph_3758,
    paragraph_3818, paragraph_4027, paragraph_4239, paragraph_4441,
    paragraph_4621, paragraph_4992, paragraph_5190, paragraph_5276,
    paragraph_5378, paragraph_5462, paragraph_5517, paragraph_5690,
    paragraph_5792, paragraph_5968, paragraph_6072, paragraph_6202,
    paragraph_6266, paragraph_6432, paragraph_6502]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
