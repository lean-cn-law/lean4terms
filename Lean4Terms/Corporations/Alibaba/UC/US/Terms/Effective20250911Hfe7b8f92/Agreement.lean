import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92

open Lean4Terms.Agreements

-- 订约 · 双方对应的效果为适用个人浏览器及相关应用网站服务
def paragraph_84 : Clause :=
  clause 84 "@84" "8474c10d4b705b73" [
    express .parties .effect .provider [.«适用个人浏览器及相关应用网站服务»]]

-- 术语 · 后续定义限本协议
def paragraph_397 : Clause :=
  clause 397 "@397" "0efc56a63c3eae1b" [] (reason := "后续定义限本协议")

-- 地域 · 平台对应的效果为含浏览网盘搜索VPN聊天和后续服务
def paragraph_483 : Clause :=
  clause 483 "1(1)" "8f6da9ada395d637" [
    express .provider .effect .user [.«含浏览网盘搜索VPN聊天和后续服务»],
    express .provider .possibility .user [.«依居住地服务有别»]]

-- 用户 · 个人非商业目的，订购软件或下载软件或激活服务时，用户对应的效果为属用户
def paragraph_814 : Clause :=
  clause 814 "1(2)" "98ffe714f83b0d0d" [
    express .user .effect .provider [.«属用户»]
      { required := [.«个人非商业目的»],
        alternatives := [.«订购软件», .«下载软件», .«激活服务»] }]

-- 注册 · 用户对应的效果为注册数据含姓名头像邮箱电话等按需提交信息
def paragraph_946 : Clause :=
  clause 946 "1(3)" "928a87696924c2b7" [
    express .user .effect .provider [.«注册数据含姓名头像邮箱电话等按需提交信息»]]

-- 软件 · 平台对应的效果为包含更新升级排除第三方软件
def paragraph_1119 : Clause :=
  clause 1119 "1(4)" "c92fd0a9088e915d" [
    express .provider .effect .user [.«包含更新升级排除第三方软件»]]

-- 外部 · 第三方可能第三方软件含插件SDK等可能随附
def paragraph_1305 : Clause :=
  clause 1305 "1(5)" "2602af111fb9fc9f" [
    express .external .possibility .provider [.«第三方软件含插件SDK等可能随附»]]

-- 外站 · 第三方对应的效果为第三方站点含源自或属于第三方的各类内容
def paragraph_1544 : Clause :=
  clause 1544 "1(6)" "68ce2511ac019710" [
    express .external .effect .provider [.«第三方站点含源自或属于第三方的各类内容»]]

-- 年龄 · 保留十八岁和所在国法定年龄两项，成年人须核当地能力
def paragraph_1854 : Clause :=
  clause 1854 "2(1)" "42b6359fd54c3846" [
    express .user .duty .provider [.«满足年龄或完全能力要求»],
    express .user .duty .provider [.«取得监护人许可»]
      { alternatives := [.«未满十八岁», .«未达当地最低年龄», .«无完全能力»] }]

-- 许可 · 平台对应的效果为平台内容及软件知识产权归平台、与供应方保留未授予权利
def paragraph_2209 : Clause :=
  clause 2209 "2(2)" "5725f7a106c782fa" [
    express .provider .effect .user [.«平台内容及软件知识产权归平台», .«与供应方保留未授予权利»],
    express .user .permission .provider [.«有限非独占不可转让不可再许可可撤销使用»] { required := [.«遵守协议»] }]

-- 账户 · 用户可邮箱密码创建账号
def paragraph_2959 : Clause :=
  clause 2959 "@2959" "2ddaab74e501a858" [
    express .user .permission .provider [.«邮箱密码创建账号»],
    express .user .permission .provider [.«随时删除账号»] { required := [.«已通知UCWeb»] },
    express .user .possibility .provider [.«通过社交网站信息登录注册»],
    express .user .duty .provider [.«确保拥有社交账号及分享权»] { required := [.«社交登录»] },
    express .provider .permission .user [.«依设置和指示收集认证及其他可用资料»] { required := [.«社交登录»] }]

-- 数据 · 用户应保证资料准确完整最新有效真实并更新
def paragraph_3609 : Clause :=
  clause 3609 "@3609" "1c9e4e7b19709524" [
    express .user .duty .provider [.«保证资料准确完整最新有效真实并更新»],
    express .provider .disclaimer .user [.«资料虚假不全过时错误责任»],
    express .provider .power .user [.«终止服务»] { required := [.«认定注册数据不准确»] }]

-- 责任 · 用户承担的责任为所有账户活动含第三人操作
def paragraph_3960 : Clause :=
  clause 3960 "@3960" "0f0853f2a6f14b51" [
    express .user .liability .provider [.«所有账户活动含第三人操作»],
    express .user .ban .provider [.«转让让与出售账号»],
    express .provider .disclaimer .user [.«因他人使用密码或账号的损失»] { required := [.«不论知情他人使用账号»] }]

-- 停止 · 认为信息错误虚假或认为账号安全受损或其他认为公平合理理由时，平台有权立即无限期停用或终止账号
def paragraph_4293 : Clause :=
  clause 4293 "@4293" "e4daeb0b38a301f1" [
    express .provider .power .user [.«立即无限期停用或终止账号»]
      { alternatives := [.«认为信息错误虚假», .«认为账号安全受损», .«其他认为公平合理理由»] },
    express .provider .noDuty .user [.«通知»]
      { required := [.«停用或终止账号»],
        alternatives := [.«认为信息错误虚假», .«认为账号安全受损», .«其他认为公平合理理由»] }]

-- 保密 · 向平台提供材料，排除属于保密信息时，平台对应的效果为不视为保密个人敏感或专有资料
def paragraph_4590 : Clause :=
  clause 4590 "@4590" "92942b5914517a4e" [
    express .provider .effect .user [.«不视为保密个人敏感或专有资料»]
      { required := [.«向平台提供材料»],
        excluded := [.«属于保密信息»] },
    express .provider .effect .user [.«不属保密信息»]
      { alternatives := [.«别名昵称显示名用户名», .«头像», .«合理知悉不保密内容»] }]

-- 广告 · 平台对应的效果为展示所选合作方广告支持免费服务
def paragraph_5093 : Clause :=
  clause 5093 "(3)(4)" "ba72b8a5dd07294a" [
    express .provider .effect .user [.«展示所选合作方广告支持免费服务»]]

-- 内容 · 以下列举覆盖发布输入上传修改发表分享
def paragraph_5410 : Clause :=
  clause 5410 "@5410" "f555af4db95162eb" [] (reason := "以下列举覆盖发布输入上传修改发表分享")

-- 权利 · 用户不得他人所有且自己无权内容
def paragraph_5503 : Clause :=
  clause 5503 "3(1)" "5811c23ef4caf32d" [
    express .user .ban .provider [.«他人所有且自己无权内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 有害 · 用户不得严重有害暴力骚扰诽谤色情滥用药物侵犯隐私仇恨歧视赌博等违法内容
def paragraph_5573 : Clause :=
  clause 5573 "3(2)" "a1c754a9a7900004" [
    express .user .ban .provider [.«严重有害暴力骚扰诽谤色情滥用药物侵犯隐私仇恨歧视赌博等违法内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 敌意 · 用户不得可能引发族群宗教社会冲突或伤害未成年人内容
def paragraph_5954 : Clause :=
  clause 5954 "3(3)" "c98389ce355b5a7b" [
    express .user .ban .provider [.«可能引发族群宗教社会冲突或伤害未成年人内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 侵权 · 用户不得侵犯专利商标版权等财产或智力成果权内容
def paragraph_6099 : Clause :=
  clause 6099 "3(4)" "6b0c9d534b6c43c2" [
    express .user .ban .provider [.«侵犯专利商标版权等财产或智力成果权内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 来源 · 用户不得来源欺骗误导或严重冒犯威胁内容
def paragraph_6212 : Clause :=
  clause 6212 "3(5)" "7f9bf59a343c102e" [
    express .user .ban .provider [.«来源欺骗误导或严重冒犯威胁内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 冒充 · 用户不得冒充他人内容
def paragraph_6367 : Clause :=
  clause 6367 "3(6)" "4b7ca4e7e5eaa637" [
    express .user .ban .provider [.«冒充他人内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 危害 · 用户不得含病毒或破坏计算机功能程序的内容
def paragraph_6400 : Clause :=
  clause 6400 "3(7)" "214a1d5a9a833218" [
    express .user .ban .provider [.«含病毒或破坏计算机功能程序的内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 国家 · 用户不得威胁国家安全外交秩序煽动犯罪妨碍调查侮辱他国等内容
def paragraph_6560 : Clause :=
  clause 6560 "3(8)" "dc48a7e093f6378b" [
    express .user .ban .provider [.«威胁国家安全外交秩序煽动犯罪妨碍调查侮辱他国等内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 卫生 · 用户不得威胁公共健康安全内容
def paragraph_6841 : Clause :=
  clause 6841 "3(9)" "9d9d579e5af80c2c" [
    express .user .ban .provider [.«威胁公共健康安全内容»] (ways := [.post, .input, .upload, .modify, .publish, .share]),
    express .user .ban .provider [.«宣传烟草酒精尼古丁等内容»]
      { excluded := [.«按所引法规批准的目的方式范围»] } (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])
    (needs := ["所引1940年法及规则的例外"])

-- 商业 · 用户不得商业买卖要约或广告
def paragraph_7216 : Clause :=
  clause 7216 "3(10)" "6d9791ad58796081" [
    express .user .ban .provider [.«商业买卖要约或广告»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 下载 · 明知不能如此合法分发或合理应知不能如此合法分发时，用户不得下载他人所发文件
def paragraph_7304 : Clause :=
  clause 7304 "3(11)" "e1fdd743ae4621c4" [
    express .user .ban .provider [.«下载他人所发文件»]
      { alternatives := [.«明知不能如此合法分发», .«合理应知不能如此合法分发»] }] (sources := [5410])

-- 篡改 · 用户不得伪造删除署名权利来源等标识
def paragraph_7439 : Clause :=
  clause 7439 "3(12)" "f3f6f5058ca7426d" [
    express .user .ban .provider [.«伪造删除署名权利来源等标识»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 收集 · 用户不得收集他人姓名邮箱电话等信息的内容
def paragraph_7653 : Clause :=
  clause 7653 "3(13)" "6a020f5126b677d9" [
    express .user .ban .provider [.«收集他人姓名邮箱电话等信息的内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 其他 · 用户不得违反现行适用法律内容
def paragraph_7772 : Clause :=
  clause 7772 "3(14)" "ac47f8fbd77e1283" [
    express .user .ban .provider [.«违反现行适用法律内容»] (ways := [.post, .input, .upload, .modify, .publish, .share])] (sources := [5410])

-- 监督 · 平台无须监视访问使用所发内容
def paragraph_7834 : Clause :=
  clause 7834 "@7834" "9f807c501f6d5ad5" [
    express .provider .noDuty .user [.«监视访问使用所发内容»],
    express .provider .power .user [.«确保遵约或遵法及遵守机关要求»]]

-- 删屏 · 被指侵权违法不当时，平台有权依裁量移除
def paragraph_8101 : Clause :=
  clause 8101 "@8101" "fac12099d2ec6667" [
    express .provider .power .user [.«依裁量移除»] { required := [.«被指侵权违法不当»] },
    express .provider .disclaimer .user [.«移除责任»] { required := [.«被指侵权违法不当»] },
    express .provider .power .user [.«随时移除或阻断访问»] { alternatives := [.«自行认定违约», .«认为损害服务或软件»] },
    express .provider .noDuty .user [.«事前通知»]
      { alternatives := [.«被指侵权违法不当», .«自行认定违约», .«认为损害服务或软件»] }]

-- 加速 · 已开启云加速，排除内网页或安全连接网页时，平台对应的效果为经代理请求普通网页
def paragraph_8517 : Clause :=
  clause 8517 "@8517" "a9194c02e882e920" [
    express .provider .effect .user [.«经代理请求普通网页»]
      { required := [.«已开启云加速»],
        excluded := [.«内网页», .«安全连接网页»] },
    express .provider .effect .user [.«排除加速»]
      { required := [.«已开启云加速»],
        alternatives := [.«内网页», .«安全连接网页»] },
    express .provider .possibility .user [.«加速改变浏览体验»] { required := [.«已开启云加速»] }]

-- 收费 · 平台有权随时修改限用或停用云加速
def paragraph_8800 : Clause :=
  clause 8800 "@8800" "4f1c75bed827af29" [
    express .provider .power .user [.«随时修改限用或停用云加速»],
    express .provider .power .user [.«对继续使用云加速收费»] { required := [.«用户事先选择加入»] },
    express .provider .ban .user [.«对继续使用云加速收费»] { excluded := [.«用户事先选择加入»] }]

-- 变更 · 平台有权修改加速条款含另设协议
def paragraph_9035 : Clause :=
  clause 9035 "@9035" "1f94bd7135bc6af0" [
    express .provider .power .user [.«修改加速条款含另设协议»]]

-- 网盘 · 平台对应的效果为提供免费二十GB空间
def paragraph_9249 : Clause :=
  clause 9249 "@9249" "f4bba6828be8f3e6" [
    express .provider .effect .user [.«提供免费二十GB空间»],
    express .user .permission .provider [.«上传存储收发传输文件»],
    express .user .permission .provider [.«购买会员额外空间及功能»] { required := [.«明确同意费用和条款»] },
    express .provider .ban .user [.«提供付费会员服务»] { excluded := [.«明确同意费用和条款»] },
    express .user .duty .provider [.«保护密码»],
    express .user .ban .provider [.«分享账号详情给第三人»],
    express .provider .disclaimer .user [.«未授权访问或数据损失责任»] { required := [.«未妥保账号致损»] }]

-- 风险 · 用户承担的责任为自行使用及行为后果
def paragraph_9820 : Clause :=
  clause 9820 "@9820" "a659259472c9300b" [
    express .user .liability .provider [.«自行使用及行为后果»]]

-- 云内容 · 用户不得色情暴恐欺诈诽谤误导侵私侵权等内容
def paragraph_10009 : Clause :=
  clause 10009 "@10009" "6e655edf94b814a1" [
    express .user .ban .provider [.«色情暴恐欺诈诽谤误导侵私侵权等内容»] (ways := [.transmit, .post, .download, .share])]

-- 合规 · 平台可审阅行为与内容
def paragraph_10317 : Clause :=
  clause 10317 "@10317" "17697cf4c826ca5f" [
    express .provider .permission .user [.«审阅行为与内容»],
    express .provider .power .user [.«移除或拒绝展示用户内容»] { required := [.«合理相信违反政策或法律»] }]

-- 对话 · 聊天角色使用承诺
def paragraph_10555 : Clause :=
  clause 10555 "@10555" "077710f74edffb15" [] (reason := "聊天角色使用承诺")

-- 违法 · 用户不得利用角色聊天从事违法活动
def paragraph_10614 : Clause :=
  clause 10614 "@10614" "eac03486108c3046" [
    express .user .ban .provider [.«利用角色聊天从事违法活动»]] (sources := [10555])

-- 当地 · 使用AI角色聊天时，用户应遵守居住地含数据知识产权传播法规
def paragraph_10747 : Clause :=
  clause 10747 "@10747" "771e2bbd8708222b" [
    express .user .duty .provider [.«遵守居住地含数据知识产权传播法规»]
      { required := [.«使用AI角色聊天»] }] (sources := [10555])

-- 诱导 · 用于输入上传或故意诱导生成
def paragraph_10915 : Clause :=
  clause 10915 "@10915" "2e0c883ef809f323" [] (sources := [10555]) (reason := "用于输入上传或故意诱导生成")

-- 有害 · 使用AI角色聊天时，用户不得仇恨暴力色情或儿童性剥削内容
def paragraph_11004 : Clause :=
  clause 11004 "@11004" "c260f9dc120c813a" [
    express .user .ban .provider [.«仇恨暴力色情或儿童性剥削内容»]
      { required := [.«使用AI角色聊天»] } (ways := [.input, .upload, .induce])] (sources := [10915])

-- 权利 · 使用AI角色聊天时，用户不得侵知识产权或隐私内容
def paragraph_11081 : Clause :=
  clause 11081 "@11081" "8f138dd8bef729b6" [
    express .user .ban .provider [.«侵知识产权或隐私内容»]
      { required := [.«使用AI角色聊天»] } (ways := [.input, .upload, .induce])] (sources := [10915])

-- 欺诈 · 使用AI角色聊天时，用户不得虚假欺诈垃圾内容
def paragraph_11172 : Clause :=
  clause 11172 "@11172" "917ada7d077a1ce3" [
    express .user .ban .provider [.«虚假欺诈垃圾内容»]
      { required := [.«使用AI角色聊天»] } (ways := [.input, .upload, .induce])] (sources := [10915])

-- 政策 · 使用AI角色聊天时，用户不得其他违反谷歌商店政策内容
def paragraph_11226 : Clause :=
  clause 11226 "@11226" "f58c9a7464bc9536" [
    express .user .ban .provider [.«其他违反谷歌商店政策内容»]
      { required := [.«使用AI角色聊天»] } (ways := [.input, .upload, .induce])] (sources := [10915])
    (needs := ["GooglePlay政策"])

-- 免责 · 使用AI角色聊天时，平台可能生成有偏差错误
def paragraph_11359 : Clause :=
  clause 11359 "@11359" "c31a357d2c1aca95" [
    express .provider .possibility .user [.«生成有偏差错误»] { required := [.«使用AI角色聊天»] },
    express .provider .disclaimer .user [.«生成内容适用性保证»]
      { required := [.«使用AI角色聊天»] }] (sources := [10555])

-- 输出 · 英文may not分别读为本条不授权和有不授予可能
def paragraph_11474 : Clause :=
  clause 11474 "@11474" "9fe3b6aee8a2a045" [
    express .user .effect .provider [.«用户为输入所有人和创作者»] { required := [.«使用AI角色聊天»] },
    express .provider .effect .user [.«不授予输出任何权利»]
      { required := [.«使用AI角色聊天»] } (reading := .noGrant),
    express .provider .possibility .user [.«不授予输出任何权利»]
      { required := [.«使用AI角色聊天»] } (reading := .uncertainGrant),
    express .provider .possibility .user [.«输出受知识产权约束»] { required := [.«使用AI角色聊天»] },
    express .parties .effect .provider [.«内容和第三方内容规定适用于输入输出»]
      { required := [.«使用AI角色聊天»] }] (sources := [10555])

-- 审核 · 使用AI角色聊天时，平台可过滤或人审
def paragraph_11761 : Clause :=
  clause 11761 "@11761" "538e781049e53990" [
    express .provider .permission .user [.«过滤或人审»] { required := [.«使用AI角色聊天»] },
    express .provider .disclaimer .user [.«完全阻断违法内容保证»]
      { required := [.«使用AI角色聊天»] }] (sources := [10555])

-- 举报 · 用户可经聊天页指引举报有害违法内容
def paragraph_11886 : Clause :=
  clause 11886 "@11886" "5d72502c37a410a0" [
    express .user .permission .provider [.«经聊天页指引举报有害违法内容»],
    express .provider .duty .user [.«合理期处理»] { required := [.«收到聊天举报»] }] (sources := [10555])

-- 网络 · 用户可能获得VPN功能
def paragraph_12061 : Clause :=
  clause 12061 "@12061" "ffbc0ceb38a4ad11" [
    express .user .possibility .provider [.«获得VPN功能»],
    express .user .ban .provider [.«违法侵权使用VPN»],
    express .provider .disclaimer .user [.«VPN持续可用或传输安全保证»],
    express .provider .effect .user [.«VPN非端到端服务»],
    express .user .possibility .provider [.«部分网站不可访问»] { required := [.«使用VPN»] }]

-- 地域 · 第三方对应的效果为第三方提供运营维护收费VPN
def paragraph_12550 : Clause :=
  clause 12550 "@12550" "46a1b9b0464b2595" [
    express .external .effect .provider [.«第三方提供运营维护收费VPN»],
    express .provider .possibility .user [.«接入及合法性因居住地不同»],
    express .user .duty .provider [.«确保符合当地法»] { required := [.«使用VPN»] }]

-- 隐私 · 平台声明免于承担完全隐匿身份位置活动保证
def paragraph_13057 : Clause :=
  clause 13057 "@13057" "927a9dc6d1f6371c" [
    express .provider .disclaimer .user [.«完全隐匿身份位置活动保证»],
    express .provider .effect .user [.«无法防止全部跟踪监控»],
    express .user .advice .provider [.«不依赖绝对匿名安全»]]

-- 风险 · 用户承担的责任为自担VPN使用风险
def paragraph_13359 : Clause :=
  clause 13359 "@13359" "8881f28e7cd7bdcb" [
    express .user .liability .provider [.«自担VPN使用风险»],
    express .provider .disclaimer .user [.«VPN使用误用所致损害诉讼处罚责任»]]

-- 期待 · 用户被建议合法负责使用VPN
def paragraph_13558 : Clause :=
  clause 13558 "@13558" "2da42c7bf03dbefa" [
    express .user .advice .provider [.«合法负责使用VPN»]]

-- 用途 · 用户不得违法犯罪欺诈目的用VPN
def paragraph_13642 : Clause :=
  clause 13642 "@13642" "116c639058368a04" [
    express .user .ban .provider [.«违法犯罪欺诈目的用VPN»] (ways := [.direct, .assist, .allow])]

-- 干扰 · 用户不得通过VPN干扰或未获权访问其他网络设备
def paragraph_13793 : Clause :=
  clause 13793 "@13793" "8f55281c919d33f8" [
    express .user .ban .provider [.«通过VPN干扰或未获权访问其他网络设备»]]

-- 保护 · 用户不得通过VPN剥削儿童
def paragraph_13948 : Clause :=
  clause 13948 "@13948" "8962d2ebc67bfd7f" [
    express .user .ban .provider [.«通过VPN剥削儿童»]]

-- 权利 · 用户不得利用VPN侵害他人知识产权隐私等权益
def paragraph_14006 : Clause :=
  clause 14006 "@14006" "467171de71422e60" [
    express .user .ban .provider [.«利用VPN侵害他人知识产权隐私等权益»]]

-- 垃圾 · 用户不得通过VPN传播垃圾信息恶意程序或病毒
def paragraph_14141 : Clause :=
  clause 14141 "@14141" "2f9c2e22c960f0b2" [
    express .user .ban .provider [.«通过VPN传播垃圾信息恶意程序或病毒»]]

-- 截图 · 个人非商业目的时，用户可截取浏览内容
def paragraph_14232 : Clause :=
  clause 14232 "@14232" "9521d1c791de7f66" [
    express .user .permission .provider [.«截取浏览内容»] { required := [.«个人非商业目的»] },
    express .user .ban .provider [.«非个人或商业用途使用截图», .«违法或侵权截图»]]

-- 侵权 · 用户应尊重他人知识产权
def paragraph_14554 : Clause :=
  clause 14554 "@14554" "2ce70e4847752631" [
    express .user .duty .provider [.«尊重他人知识产权»],
    express .provider .duty .user [.«回应版权通知»] { required := [.«通知符合法律要求»] },
    express .provider .power .user [.«调查知识产权侵权通知并采取适当行动»]]

-- 通知 · 认为平台中有侵权，版权所有者或获权代理人时，用户应按所列信息及所引法律形式立即书面通知
def paragraph_14989 : Clause :=
  clause 14989 "@14989" "770f7d56b4e0d8d8" [
    express .user .duty .provider [.«按所列信息及所引法律形式立即书面通知»]
      { required := [.«认为平台中有侵权»],
        alternatives := [.«版权所有者», .«获权代理人»] }]
    (needs := ["新加坡2021版权法所引要求"])

-- 作品 · 发出版权通知时，用户应标明涉案作品
def paragraph_15389 : Clause :=
  clause 15389 "@15389" "f10f25b44913e538" [
    express .user .duty .provider [.«标明涉案作品»] { required := [.«发出版权通知»] },
    express .user .permission .provider [.«以代表清单说明»] { required := [.«多作品»] }] (sources := [14989])

-- 材料 · 发出版权通知时，用户应指明请求断开的材料链接或准确位置
def paragraph_15630 : Clause :=
  clause 15630 "@15630" "f9e187a2ff9957e3" [
    express .user .duty .provider [.«指明请求断开的材料链接或准确位置»]
      { required := [.«发出版权通知»] }] (sources := [14989])

-- 联系 · 发出版权通知时，用户应提供邮址和电话
def paragraph_15780 : Clause :=
  clause 15780 "@15780" "cc168f194d6d6115" [
    express .user .duty .provider [.«提供邮址和电话»] { required := [.«发出版权通知»] },
    express .user .duty .provider [.«附公司关系»] { required := [.«发出版权通知», .«适用公司信息»] },
    express .user .duty .provider [.«提供邮箱»]
      { required := [.«发出版权通知», .«有邮箱»] }] (sources := [14989])

-- 签名 · 发出版权通知时，用户应提供法定全名和电子或实体签名
def paragraph_15901 : Clause :=
  clause 15901 "@15901" "25da7a92a87723ec" [
    express .user .duty .provider [.«提供法定全名和电子或实体签名»]
      { required := [.«发出版权通知»] }] (sources := [14989])

-- 地址 · 发出版权通知时，用户应发至所列帮助邮箱
def paragraph_15975 : Clause :=
  clause 15975 "@15975" "7f65f5c03c9c2e89" [
    express .user .duty .provider [.«发至所列帮助邮箱»] { required := [.«发出版权通知»] }] (sources := [14989])

-- 程序 · 收到合格侵权通知时，平台应评估合格通知
def paragraph_16071 : Clause :=
  clause 16071 "@16071" "1fab76757ff2dce9" [
    express .provider .duty .user [.«评估合格通知»] { required := [.«收到合格侵权通知»] },
    express .provider .power .user [.«自行决定行动含移除»] { required := [.«收到合格侵权通知»] },
    express .user .ban .provider [.«就侵权材料向公司寻求法律救济»] { excluded := [.«已给合格侵权通知»] },
    express .user .ban .provider [.«就侵权材料向公司寻求法律救济»] { excluded := [.«已给充分删除机会»] },
    express .user .ban .provider [.«就侵权材料向公司寻求法律救济»] { excluded := [.«随后拒绝删除», .«合理期内未移除»] },
    express .user .effect .provider [.«放弃就移除前出现的该材料诉权»]
      { required := [.«平台应本人通知移除»] }] (sources := [14989, 15389, 15630, 15780, 15901, 15975])

-- 外部 · 原段末尾停在or，保留未知分支
def paragraph_16962 : Clause :=
  clause 16962 "@16962" "8ab60501f653dd95" [
    express .provider .disclaimer .user [.«第三方网站侵权材料责任»],
    express .provider .power .user [.«暂停或终止服务访问»]
      { alternatives := [.«重大违约», .«否则平台将担责», .«否则损及服务他人能力», .«残缺末项待核»] }]
    (needs := ["末尾未完事由"])

-- 承诺 · 以下各项因使用软件或服务而适用
def paragraph_17389 : Clause :=
  clause 17389 "@17389" "f9b938732d51bd27" [] (reason := "以下各项因使用软件或服务而适用")

-- 合法 · 用户不得非法目的使用软件服务
def paragraph_17443 : Clause :=
  clause 17443 "10(1)" "d0fb1645245a5947" [
    express .user .ban .provider [.«非法目的使用软件服务»]] (sources := [17389])

-- 许可 · 用户应仅个人使用服务或下载软件
def paragraph_17511 : Clause :=
  clause 17511 "10(2)" "316d4d9ba21d4b13" [
    express .user .duty .provider [.«仅个人使用服务或下载软件»],
    express .user .ban .provider [.«许可转售转让分发商用或供第三方使用», .«修改或作衍生作品», .«任何目的反向工程»]] (sources := [17389])

-- 安全 · 用户不得攻击扰乱或过载服务、未经授权访问干扰或尝试及绕过访问限制
def paragraph_17924 : Clause :=
  clause 17924 "10(3)" "53cfa499fe76ce63" [
    express .user .ban .provider [.«攻击扰乱或过载服务», .«未经授权访问干扰或尝试及绕过访问限制»]] (sources := [17389])

-- 当地 · 用户应遵守住所居住及使用所在地适用法律
def paragraph_18502 : Clause :=
  clause 18502 "10(4)" "09695052e1e39778" [
    express .user .duty .provider [.«遵守住所居住及使用所在地适用法律»]] (sources := [17389])

-- 冒用 · 用户不得冒充代名或虚假表述关系
def paragraph_18707 : Clause :=
  clause 18707 "10(5)" "e270c999c3e72b8d" [
    express .user .ban .provider [.«冒充代名或虚假表述关系»]] (sources := [17389])

-- 竞争 · 用户不得为设计建造竞争或相似产品而接入、复制创意功能图形等
def paragraph_18996 : Clause :=
  clause 18996 "10(6)" "2b463eee11b01703" [
    express .user .ban .provider [.«为设计建造竞争或相似产品而接入», .«复制创意功能图形等»]] (sources := [17389])

-- 自动化 · 用户不得运行自动程序脚本或多请求及不当妨碍服务程序
def paragraph_19282 : Clause :=
  clause 19282 "10(7)" "ef000c50beb99ef5" [
    express .user .ban .provider [.«运行自动程序脚本或多请求及不当妨碍服务程序»]] (sources := [17389])

-- 调查 · 违反使用限制时，平台有权依法调查追究违反限制行为
def paragraph_19612 : Clause :=
  clause 19612 "@19612" "beeb8d4274dec54e" [
    express .provider .power .user [.«依法调查追究违反限制行为»] { required := [.«违反使用限制»] },
    express .user .duty .provider [.«提供合理要求的资料文件»] { required := [.«收到合理要求»] },
    express .provider .permission .authority [.«联同执法机关追究»]
      { required := [.«违反条款»] }] (sources := [17389])

-- 保密 · 用户对应的效果为承认含商业秘密保密及专有信息
def paragraph_19938 : Clause :=
  clause 19938 "@19938" "673c6ad634e58efc" [
    express .user .effect .provider [.«承认含商业秘密保密及专有信息»],
    express .user .effect .provider [.«承认即时不可弥补损害金钱不足适宜禁令»]
      { alternatives := [.«实际违反该条», .«威胁违反该条»] }]

-- 变更 · 平台有权随时修改或停止全部部分服务、随时终止访问、向第三方转让权利和责任
def paragraph_20408 : Clause :=
  clause 20408 "@20408" "82d59a5d47f0fd49" [
    express .provider .power .user [.«随时修改或停止全部部分服务», .«随时终止访问», .«向第三方转让权利和责任»],
    express .provider .noDuty .user [.«事先通知»] { required := [.«变更停服或终止访问»] },
    express .provider .disclaimer .userOrThird [.«修改暂停或停服责任»]]

-- 第三方 · 第三方对应的效果为第三方软件由他方提供
def paragraph_20884 : Clause :=
  clause 20884 "12(1)" "9d6a54728be1025b" [
    express .external .effect .provider [.«第三方软件由他方提供»],
    express .external .possibility .provider [.«有独立条件»]] (needs := ["第三方条款"])

-- 外站 · 平台对应的效果为无编辑控制且收录链接安装不代表认可
def paragraph_21082 : Clause :=
  clause 21082 "12(2)" "8c0d55c289ad7cf0" [
    express .provider .effect .user [.«无编辑控制且收录链接安装不代表认可»],
    express .provider .disclaimer .user [.«第三方站点内容责任»],
    express .user .effect .provider [.«认可第三方独立发表且仅代表其观点»]]

-- 隐私 · 双方对应的效果为隐私政策为协议组成并受协议约束
def paragraph_21638 : Clause :=
  clause 21638 "@21638" "11cb6209d6112b8a" [
    express .parties .effect .provider [.«隐私政策为协议组成并受协议约束»],
    express .user .effect .provider [.«同意政策及按政策使用信息»]
      { required := [.«同意本协议»] }]
    (needs := ["英文隐私政策@AUPR"])

-- 数据 · 平台可能收集自动处理跨境传输及与合作服务方分享
def paragraph_21952 : Clause :=
  clause 21952 "@21952" "8dd68258015c6bfc" [
    express .provider .possibility .user [.«收集自动处理跨境传输及与合作服务方分享»]] (sources := [21638])

-- 路径 · 用户可查阅完整隐私政策
def paragraph_22093 : Clause :=
  clause 22093 "@22093" "db0a9db6a50cdb67" [
    express .user .permission .provider [.«查阅完整隐私政策»]] (sources := [21638])
    (needs := ["英文隐私政策@AUPR"])

-- 退出 · 用户可随时停止使用
def paragraph_22190 : Clause :=
  clause 22190 "@22190" "c58269f66d8df004" [
    express .user .permission .provider [.«随时停止使用»],
    express .provider .power .user [.«暂停或终止服务访问», .«删除账号»]
      { alternatives := [.«认定违反条款或政策», .«认定遵法必要», .«认定使用可能有风险或损害», .«平台认定长期未登录»] }]

-- 法律 · 双方对应的效果为适用新加坡法排除冲突规则
def paragraph_22748 : Clause :=
  clause 22748 "15(1)" "d2c03f412c7679d4" [
    express .parties .effect .provider [.«适用新加坡法排除冲突规则»]]

-- 争议 · 协议相关争议时，双方应先友好协商
def paragraph_22857 : Clause :=
  clause 22857 "15(2)" "aaa54e8ba6631c1e" [
    express .parties .duty .provider [.«先友好协商»] { required := [.«协议相关争议»] },
    express .parties .duty .provider [.«依现行SIAC规则新加坡单人英文仲裁»]
      { required := [.«协议相关争议», .«三十日内协商未果»] },
    express .parties .effect .provider [.«裁决终局且约束双方»]
      { required := [.«仲裁作出裁决»] }]
    (needs := ["所引SIAC规则"])

-- 现状 · 平台对应的效果为按现状提供
def paragraph_23745 : Clause :=
  clause 23745 "@23745" "ae7a25a0fa99d33d" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .disclaimer .user [.«所有明示暗示法定保证及无错不中断无病毒等保证»],
    express .external .effect .provider [.«供应商不作陈述保证»]]

-- 上限 · 未付费用限于涉案软件或包括其他费用两读
def paragraph_24476 : Clause :=
  clause 24476 "@24476" "325797ce3d4ee312" [
    express .provider .disclaimer .user [.«各类附带特殊后果性间接损失含停业数据利润损失»],
    express .provider .effect .user [.«累计责任上限为向公司就引发请求的软件所付金额»] { required := [.«付过相关软件费»] },
    express .provider .effect .user [.«累计责任上限五百美元»]
      { excluded := [.«付过费用»] } (reading := .anyPayment),
    express .provider .effect .user [.«累计责任上限五百美元»]
      { excluded := [.«付过相关软件费»] } (reading := .sameSoftware),
    express .provider .effect .user [.«有限救济目的落空仍适用上限»],
    express .external .disclaimer .user [.«本协议项下供应商责任»]]

-- 修订 · 平台有权不时更新协议
def paragraph_25405 : Clause :=
  clause 25405 "@25405" "a2b2f9042cd02296" [
    express .provider .power .user [.«不时更新协议»],
    express .user .duty .provider [.«了解变更并遵守最新版本»],
    express .user .ban .provider [.«转让权利»] { excluded := [.«平台事先书面同意»] },
    express .user .effect .provider [.«转让无效»] { required := [.«转让权利»], excluded := [.«平台事先书面同意»] }]

-- 救济 · 前句有UCWebte异常拼写，依标题及前后文解释
def paragraph_25819 : Clause :=
  clause 25819 "@25819" "e6f13c495c7c7530" [
    express .parties .effect .provider [.«遗漏迟延行权不构成放弃»],
    express .parties .effect .provider [.«权利救济累积不排他»] { excluded := [.«明示排他»] }]

-- 分割 · 有权机构认定条款或部分违法无效或不可执行时，双方对应的效果为法律允许最大范围内其余部分有效可执行
def paragraph_26219 : Clause :=
  clause 26219 "@26219" "4d4b8092222f0cbc" [
    express .parties .effect .provider [.«法律允许最大范围内其余部分有效可执行»]
      { required := [.«有权机构认定条款或部分违法无效或不可执行»] }]

-- 第三人 · 非缔约方，排除协议明定时，第三方不得执行条款或据此受益
def paragraph_26685 : Clause :=
  clause 26685 "@26685" "58f1fd66a4697718" [
    express .external .ban .provider [.«执行条款或据此受益»]
      { required := [.«非缔约方»],
        excluded := [.«协议明定»] }]
    (needs := ["所引新加坡第三人权利法"])

-- 联系 · 用户可通过所列帮助邮箱联系
def paragraph_26947 : Clause :=
  clause 26947 "@26947" "61b65647691582cc" [
    express .user .permission .provider [.«通过所列帮助邮箱联系»]]

def agreement : Agreement where
  version := "alibaba-uc-terms-us-fe7b8f924f5a8fec"
  operator := "UCWeb Singapore Pte. Ltd."
  clauses := [
    paragraph_84, paragraph_397, paragraph_483, paragraph_814,
    paragraph_946, paragraph_1119, paragraph_1305, paragraph_1544,
    paragraph_1854, paragraph_2209, paragraph_2959, paragraph_3609,
    paragraph_3960, paragraph_4293, paragraph_4590, paragraph_5093,
    paragraph_5410, paragraph_5503, paragraph_5573, paragraph_5954,
    paragraph_6099, paragraph_6212, paragraph_6367, paragraph_6400,
    paragraph_6560, paragraph_6841, paragraph_7216, paragraph_7304,
    paragraph_7439, paragraph_7653, paragraph_7772, paragraph_7834,
    paragraph_8101, paragraph_8517, paragraph_8800, paragraph_9035,
    paragraph_9249, paragraph_9820, paragraph_10009, paragraph_10317,
    paragraph_10555, paragraph_10614, paragraph_10747, paragraph_10915,
    paragraph_11004, paragraph_11081, paragraph_11172, paragraph_11226,
    paragraph_11359, paragraph_11474, paragraph_11761, paragraph_11886,
    paragraph_12061, paragraph_12550, paragraph_13057, paragraph_13359,
    paragraph_13558, paragraph_13642, paragraph_13793, paragraph_13948,
    paragraph_14006, paragraph_14141, paragraph_14232, paragraph_14554,
    paragraph_14989, paragraph_15389, paragraph_15630, paragraph_15780,
    paragraph_15901, paragraph_15975, paragraph_16071, paragraph_16962,
    paragraph_17389, paragraph_17443, paragraph_17511, paragraph_17924,
    paragraph_18502, paragraph_18707, paragraph_18996, paragraph_19282,
    paragraph_19612, paragraph_19938, paragraph_20408, paragraph_20884,
    paragraph_21082, paragraph_21638, paragraph_21952, paragraph_22093,
    paragraph_22190, paragraph_22748, paragraph_22857, paragraph_23745,
    paragraph_24476, paragraph_25405, paragraph_25819, paragraph_26219,
    paragraph_26685, paragraph_26947]

end Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92
