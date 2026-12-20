import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce

open Lean4Terms.Agreements

-- 主体 · 双方对应的效果为使用Hub服务与杭州地网订立协议
def paragraph_82 : Clause :=
  clause 82 "@82" "90930ed38b671569" [
    express .parties .effect .provider [.«使用Hub服务与杭州地网订立协议»]]

-- 接受 · 用户被建议细读尤其免责赔偿与争议条款
def paragraph_221 : Clause :=
  clause 221 "@221" "b482c88d95f7d19d" [
    express .user .advice .provider [.«细读尤其免责赔偿与争议条款»],
    express .user .effect .provider [.«视为接受全部条款»] { alternatives := [.«点击同意», .«实际使用服务»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意任一条款»] }]

-- 平台 · 双方对应的效果为含Hub及网站应用接口工具服务
def paragraph_327 : Clause :=
  clause 327 "1.1" "c93a8c24361ece16" [
    express .parties .effect .provider [.«含Hub及网站应用接口工具服务»]]

-- 技能 · 双方对应的效果为含技能包插件脚本模板配置文档
def paragraph_394 : Clause :=
  clause 394 "1.2" "d1ad84007cff48ce" [
    express .parties .effect .provider [.«含技能包插件脚本模板配置文档»]]

-- 内容 · 双方对应的效果为用户内容含上传发布提交传输的技能代码文档图片数据评论反馈等
def paragraph_467 : Clause :=
  clause 467 "1.3" "c0abd12351dba1b9" [
    express .parties .effect .provider [.«用户内容含上传发布提交传输的技能代码文档图片数据评论反馈等»]]

-- 服务 · 双方对应的效果为含技能存储分发运行管理与技术支持
def paragraph_539 : Clause :=
  clause 539 "1.4" "000858985dab6ff2" [
    express .parties .effect .provider [.«含技能存储分发运行管理与技术支持»]]

-- 隐私 · 双方对应的效果为另发Hub隐私政策构成本协议一部分
def paragraph_595 : Clause :=
  clause 595 "1.5" "db7f633a996d648f" [
    express .parties .effect .provider [.«另发Hub隐私政策构成本协议一部分»]] (needs := ["Hub隐私政策@ADXHP"])

-- 登录 · 使用工作端账号登录Hub时，平台对应的效果为经Accio工作账户登录、从工作端取标识昵称等基本信息创建维护Hub身份
def paragraph_705 : Clause :=
  clause 705 "@705" "8b5794817e808d52" [
    express .provider .effect .user [.«经Accio工作账户登录», .«从工作端取标识昵称等基本信息创建维护Hub身份»]
      { required := [.«使用工作端账号登录Hub»] },
    express .user .effect .provider [.«无法正常使用Hub服务»] { excluded := [.«持有工作端账号»] }]

-- 信息 · 账户用户名昵称头像等限制
def paragraph_850 : Clause :=
  clause 850 "@850" "4d7251128193eb95" [] (reason := "账户用户名昵称头像等限制")

-- 安全 · 用户不得设置违背宪法危害国安泄密颠覆分裂的账户信息
def paragraph_879 : Clause :=
  clause 879 "2.1.(一)" "6a58d65b497b1bd6" [
    express .user .ban .provider [.«设置违背宪法危害国安泄密颠覆分裂的账户信息»]] (sources := [850])

-- 荣誉 · 用户不得设置损害荣誉利益违背公序良俗民族宗教信仰的账户信息
def paragraph_926 : Clause :=
  clause 926 "2.1.(二)" "476282c3e69ec6f2" [
    express .user .ban .provider [.«设置损害荣誉利益违背公序良俗民族宗教信仰的账户信息»]] (sources := [850])

-- 不良 · 用户不得设置诽谤侮辱恐吓暴力色情低俗赌博毒品等账户信息
def paragraph_961 : Clause :=
  clause 961 "2.1.(三)" "ad48c2ce32d80472" [
    express .user .ban .provider [.«设置诽谤侮辱恐吓暴力色情低俗赌博毒品等账户信息»]] (sources := [850])

-- 身份 · 用户不得冒名或设置可能混淆的商标品牌账户信息
def paragraph_998 : Clause :=
  clause 998 "2.1.(四)" "1310834e842749cf" [
    express .user .ban .provider [.«冒名或设置可能混淆的商标品牌账户信息»]] (sources := [850])

-- 广告 · 用户不得设置广告垃圾传销性质账户信息
def paragraph_1048 : Clause :=
  clause 1048 "2.1.(五)" "084c0caa87a132f1" [
    express .user .ban .provider [.«设置广告垃圾传销性质账户信息»]] (sources := [850])

-- 其他 · 用户不得使用其他依法禁止账户信息
def paragraph_1070 : Clause :=
  clause 1070 "2.1.(六)" "c925e7ebf9ad69ec" [
    express .user .ban .provider [.«使用其他依法禁止账户信息»]] (sources := [850])

-- 处置 · 平台有权审查账户信息
def paragraph_1086 : Clause :=
  clause 1086 "@1086" "c26cdb10b979b5b7" [
    express .provider .power .user [.«审查账户信息»],
    express .provider .power .user [.«立即修改封禁注销账户»] { required := [.«发现账户信息违规»] }]

-- 未核 · 排除已实名时，用户可浏览Hub内容
def paragraph_1122 : Clause :=
  clause 1122 "@1122" "6ecff9151cf7e5dc" [
    express .user .permission .provider [.«浏览Hub内容»] { excluded := [.«已实名»] },
    express .user .ban .provider [.«上传或发布技能», .«进行浏览以外操作»]
      { excluded := [.«已实名»] }]
    (needs := ["第6条实名要求"])

-- 凭据 · 用户应账户凭据严格保密
def paragraph_1174 : Clause :=
  clause 1174 "@1174" "339ac9de07753af6" [
    express .user .duty .provider [.«账户凭据严格保密»],
    express .user .ban .provider [.«共享出借出租转让等处置账户»]]

-- 责任 · 用户承担的责任为账户全部活动责任
def paragraph_1212 : Clause :=
  clause 1212 "@1212" "03ee1661c8612290" [
    express .user .liability .provider [.«账户全部活动责任»],
    express .user .duty .provider [.«立即通知平台»] { alternatives := [.«发现擅用», .«发现安全漏洞»] },
    express .provider .disclaimer .user [.«保管不善所致损失»]]

-- 账户 · 以下分别可触发账户措施
def paragraph_1302 : Clause :=
  clause 1302 "@1302" "56d15a2b9a97fe09" [] (reason := "以下分别可触发账户措施")

-- 违约 · 违反协议任一项时，平台有权限制暂停终止账户
def paragraph_1327 : Clause :=
  clause 1327 "2.3.(一)" "015202e133cc396b" [
    express .provider .power .user [.«限制暂停终止账户»] { required := [.«违反协议任一项»] }] (sources := [1302])

-- 法定 · 法律法规要求时，平台有权限制暂停终止账户
def paragraph_1343 : Clause :=
  clause 1343 "2.3.(二)" "4efe5fe5e03cba62" [
    express .provider .power .user [.«限制暂停终止账户»] { required := [.«法律法规要求»] }] (sources := [1302])

-- 风险 · 合理认为可能损害平台或其他用户时，平台有权限制暂停终止账户
def paragraph_1354 : Clause :=
  clause 1354 "2.3.(三)" "c5e95bbbb97f08cd" [
    express .provider .power .user [.«限制暂停终止账户»]
      { required := [.«合理认为可能损害平台或其他用户»] }] (sources := [1302])

-- 立即 · 平台认为必要时，平台有权不预告立即限制暂停终止账户
def paragraph_1386 : Clause :=
  clause 1386 "@1386" "34c8f407eb2d2651" [
    express .provider .power .user [.«不预告立即限制暂停终止账户»] { required := [.«平台认为必要»] }]

-- 许可 · 遵守本协议时，用户可仅依约非独占有限不可转让不可再许可可撤销访问使用
def paragraph_1438 : Clause :=
  clause 1438 "@1438" "910f6b8337421eca" [
    express .user .permission .provider [.«仅依约非独占有限不可转让不可再许可可撤销访问使用»] { required := [.«遵守本协议»] },
    express .user .ban .provider [.«商用Hub服务», .«向第三方提供服务»] { excluded := [.«平台书面同意»] }]

-- 禁止 · 以下覆盖亲自、允许和协助第三方
def paragraph_1551 : Clause :=
  clause 1551 "@1551" "4ab678cae3ed4199" [] (reason := "以下覆盖亲自、允许和协助第三方")

-- 危害 · 用户不得生成上传传播违法危害国安扰序侵权内容
def paragraph_1583 : Clause :=
  clause 1583 "3.2.(一)" "17fef95a6d23ddb8" [
    express .user .ban .provider [.«生成上传传播违法危害国安扰序侵权内容»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 安全 · 用户不得传发含恶意代码等危害系统网络技能
def paragraph_1639 : Clause :=
  clause 1639 "3.2.(二)" "a1ccf5a4c6064064" [
    express .user .ban .provider [.«传发含恶意代码等危害系统网络技能»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 权利 · 用户不得上传侵犯知产商业秘密隐私等技能
def paragraph_1685 : Clause :=
  clause 1685 "3.2.(三)" "cd13029c4139cbb0" [
    express .user .ban .provider [.«上传侵犯知产商业秘密隐私等技能»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 技术 · 用户不得逆向反汇编反编译或试图规避安全措施
def paragraph_1721 : Clause :=
  clause 1721 "3.2.(四)" "0a959c71564deda0" [
    express .user .ban .provider [.«逆向反汇编反编译或试图规避安全措施»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 抓取 · 用户不得自动获取平台数据内容
def paragraph_1761 : Clause :=
  clause 1761 "3.2.(五)" "648f91eecaa78b5b" [
    express .user .ban .provider [.«自动获取平台数据内容»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 竞争 · 用户不得开发竞争产品或服务
def paragraph_1798 : Clause :=
  clause 1798 "3.2.(六)" "8b8ce71b1e304c1a" [
    express .user .ban .provider [.«开发竞争产品或服务»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 干扰 · 用户不得干扰平台运营其他用户正常使用
def paragraph_1824 : Clause :=
  clause 1824 "3.2.(七)" "58f711c89d258b3a" [
    express .user .ban .provider [.«干扰平台运营其他用户正常使用»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 费用 · 用户不得旨在规避费用访问使用
def paragraph_1860 : Clause :=
  clause 1860 "3.2.(八)" "08b871a2283ff8d0" [
    express .user .ban .provider [.«旨在规避费用访问使用»] (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 其他 · 平台合理认为不当或平台合理认为可能损害各方时，用户不得其他行为
def paragraph_1885 : Clause :=
  clause 1885 "3.2.(九)" "b6b9cab40dbb349d" [
    express .user .ban .provider [.«其他行为»]
      { alternatives := [.«平台合理认为不当», .«平台合理认为可能损害各方»] } (ways := [.direct, .allow, .assist])] (sources := [1551])

-- 中断 · 平台有权随时不预告修改暂停终止全部部分服务
def paragraph_1938 : Clause :=
  clause 1938 "@1938" "74dc362f3c299db1" [
    express .provider .power .user [.«随时不预告修改暂停终止全部部分服务»],
    express .provider .disclaimer .user [.«不可抗力技术故障或其他原因中断»]]

-- 内容 · 用户对应的效果为保留内容原有全部权利
def paragraph_2026 : Clause :=
  clause 2026 "@2026" "20cc5c2b803a2b80" [
    express .user .effect .provider [.«保留内容原有全部权利»]]

-- 授权 · 提供用户内容时，用户应保证已获必要许可授权同意
def paragraph_2065 : Clause :=
  clause 2065 "4.1.(i)" "978bf53ffe359f7e" [
    express .user .duty .provider [.«保证已获必要许可授权同意»] { required := [.«提供用户内容»] }] (sources := [2026])

-- 合规 · 提供用户内容时，用户应保证内容不违协议法律或第三方权利
def paragraph_2083 : Clause :=
  clause 2083 "4.1.(ii)" "dd8b806e666e5a74" [
    express .user .duty .provider [.«保证内容不违协议法律或第三方权利»]
      { required := [.«提供用户内容»] }] (sources := [2026])

-- 风险 · 平台声明免于承担用户内容
def paragraph_2109 : Clause :=
  clause 2109 "4.1.(iii)" "7a4a5f26cc632ba1" [
    express .provider .disclaimer .user [.«用户内容»]] (sources := [2026])

-- 授权 · 许可列明目的时，平台可全球免版税使用用户内容
def paragraph_2140 : Clause :=
  clause 2140 "@2140" "0db30290d30d441f" [
    express .provider .permission .user [.«全球免版税使用用户内容»] { required := [.«许可列明目的»] },
    express .group .permission .user [.«全球免版税使用用户内容»] { required := [.«许可列明目的»] }]

-- 运营 · 运营提供Hub服务时，双方对应的效果为属许可列明目的
def paragraph_2184 : Clause :=
  clause 2184 "4.2.(i)" "aaa47afc8d9b8f08" [
    express .parties .effect .provider [.«属许可列明目的»]
      { required := [.«运营提供Hub服务»] }] (sources := [2140])

-- 开发 · 改进平台或开发新产品服务时，双方对应的效果为属许可列明目的
def paragraph_2198 : Clause :=
  clause 2198 "4.2.(ii)" "b72570a2fcca7ee1" [
    express .parties .effect .provider [.«属许可列明目的»]
      { required := [.«改进平台或开发新产品服务»] }] (sources := [2140])

-- 展示 · 在Hub展示推广上传技能时，双方对应的效果为属许可列明目的
def paragraph_2217 : Clause :=
  clause 2217 "4.2.(iii)" "dde84e3149622d9c" [
    express .parties .effect .provider [.«属许可列明目的»]
      { required := [.«在Hub展示推广上传技能»] }] (sources := [2140])

-- 终止 · 许可终止例外只排除本项推论
def paragraph_2240 : Clause :=
  clause 2240 "@2240" "7081b06affe227c0" [
    express .parties .effect .provider [.«本款许可终止»]
      { alternatives := [.«用户已删除相关内容», .«用户已注销账户»],
        excluded := [.«他人已合法引用或使用», .«依法须继续保留», .«技术上需要合理删除时间»] }]

-- 他用 · 他人已合法引用或使用时，双方对应的效果为属许可终止例外
def paragraph_2270 : Clause :=
  clause 2270 "4.2.(a)" "5a91019c11b8cc11" [
    express .parties .effect .provider [.«属许可终止例外»]
      { required := [.«他人已合法引用或使用»] }] (sources := [2240])

-- 法留 · 依法须继续保留时，双方对应的效果为属许可终止例外
def paragraph_2291 : Clause :=
  clause 2291 "4.2.(b)" "0c9f3e14c0b72fca" [
    express .parties .effect .provider [.«属许可终止例外»]
      { required := [.«依法须继续保留»] }] (sources := [2240])

-- 技术 · 技术上需要合理删除时间时，双方对应的效果为属许可终止例外
def paragraph_2312 : Clause :=
  clause 2312 "4.2.(c)" "2321f1fecd5c4358" [
    express .parties .effect .provider [.«属许可终止例外»]
      { required := [.«技术上需要合理删除时间»] }] (sources := [2240])

-- 审核 · 平台有权审查监控过滤修改用户内容
def paragraph_2344 : Clause :=
  clause 2344 "@2344" "81352b7d63ec9e38" [
    express .provider .power .user [.«审查监控过滤修改用户内容»],
    express .provider .noDuty .user [.«审查监控过滤修改用户内容»],
    express .provider .power .user [.«立即删除屏蔽移除内容及警告限功能暂停终止账户»]
      { alternatives := [.«内容违约», .«内容违法»] }]

-- 权属 · 双方对应的效果为平台知产权属平台或许可方
def paragraph_2463 : Clause :=
  clause 2463 "@2463" "38479d290dfef3bb" [
    express .parties .effect .provider [.«平台知产权属平台或许可方»],
    express .provider .effect .user [.«保留未明授用户权利»]]

-- 开源 · 平台可能含用开源组件
def paragraph_2540 : Clause :=
  clause 2540 "@2540" "2e7255bb45ad51d7" [
    express .provider .possibility .user [.«含用开源组件»]]

-- 遵守 · 使用开源组件时，用户应自行查阅遵守对应开源协议
def paragraph_2566 : Clause :=
  clause 2566 "5.2.(一)" "56b1ea58479603c2" [
    express .user .duty .provider [.«自行查阅遵守对应开源协议»]
      { required := [.«使用开源组件»] }] (sources := [2540])
    (needs := ["开源组件许可"])

-- 保证 · 平台声明免于承担开源软件适用完整准确无侵权等保证
def paragraph_2635 : Clause :=
  clause 2635 "5.2.(二)" "8347f6a83e73990a" [
    express .provider .disclaimer .user [.«开源软件适用完整准确无侵权等保证»]] (sources := [2540])

-- 责任 · 使用开源组件时，用户承担的责任为许可遵守及使用纠纷损失全责
def paragraph_2681 : Clause :=
  clause 2681 "5.2.(三)" "0594b279da2a048d" [
    express .user .liability .provider [.«许可遵守及使用纠纷损失全责»]
      { required := [.«使用开源组件»] }] (sources := [2540])

-- 上传 · 上传技能且含开源组件时，用户应确保合规且文档标明组件及许可
def paragraph_2748 : Clause :=
  clause 2748 "5.2.(四)" "aeeb46c39abfd2b3" [
    express .user .duty .provider [.«确保合规且文档标明组件及许可»]
      { required := [.«上传技能», .«含开源组件»] }] (sources := [2540])

-- 权属 · 双方对应的效果为上传技能及内容知产归用户或原权利人
def paragraph_2829 : Clause :=
  clause 2829 "@2829" "58381ace579845f3" [
    express .parties .effect .provider [.«上传技能及内容知产归用户或原权利人»]]

-- 授权 · 上传内容时，用户对应的效果为同意授予第四条第二款许可
def paragraph_2873 : Clause :=
  clause 2873 "5.3.(i)" "5f286213319b69df" [
    express .user .effect .provider [.«同意授予第四条第二款许可»]
      { required := [.«上传内容»] }] (sources := [2829, 2140])

-- 改动 · 上传技能时，平台可为正常运行必要修改适配优化
def paragraph_2892 : Clause :=
  clause 2892 "5.3.(ii)" "22e5cb040be75e0d" [
    express .provider .permission .user [.«为正常运行必要修改适配优化»]
      { required := [.«上传技能»] }] (sources := [2829])

-- 展示 · 上传技能时，平台可在平台展示推荐
def paragraph_2937 : Clause :=
  clause 2937 "5.3.(iii)" "aa7774cb8bf63b2a" [
    express .provider .permission .user [.«在平台展示推荐»] { required := [.«上传技能»] }] (sources := [2829])

-- 认证 · 拟上传或发布技能时，用户应上传发布技能前完成实名
def paragraph_2988 : Clause :=
  clause 2988 "@2988" "cb234f036153433d" [
    express .user .duty .provider [.«上传发布技能前完成实名»] { required := [.«拟上传或发布技能»] }]

-- 个人 · 个人用户且办理实名时，用户应提供真实姓名证件号码联系并通过验证
def paragraph_3024 : Clause :=
  clause 3024 "6.1.(一)" "f2a9c2f715b2eb4f" [
    express .user .duty .provider [.«提供真实姓名证件号码联系并通过验证»]
      { required := [.«个人用户», .«办理实名»] }] (sources := [2988])

-- 组织 · 办理实名时，组织应提交企业名称信用代码法人信息联系及资质
def paragraph_3067 : Clause :=
  clause 3067 "6.1.(二)" "7eb1741175283285" [
    express .organization .duty .provider [.«提交企业名称信用代码法人信息联系及资质»]
      { required := [.«办理实名»] }] (sources := [2988])

-- 复核 · 排除已实名时，用户不得上传或发布技能
def paragraph_3123 : Clause :=
  clause 3123 "6.1.(三)" "97466f0c8082cc33" [
    express .user .ban .provider [.«上传或发布技能»] { excluded := [.«已实名»] },
    express .provider .power .user [.«随时重新核验»] { required := [.«已实名»] },
    express .user .duty .provider [.«配合提供材料»] { required := [.«重新核验»] }] (sources := [2988])

-- 要求 · 下列为所上传技能的内容要求
def paragraph_3194 : Clause :=
  clause 3194 "@3194" "ab35bdb738037ae1" [] (reason := "下列为所上传技能的内容要求")

-- 违法 · 上传技能时，用户不得含违法危害国安泄密颠覆等
def paragraph_3215 : Clause :=
  clause 3215 "6.2.(一)" "cbb2e9853dc3280a" [
    express .user .ban .provider [.«含违法危害国安泄密颠覆等»] { required := [.«上传技能»] }] (sources := [3194])

-- 有害 · 上传技能时，用户不得含恶意代码等危害系统网络用户数据
def paragraph_3269 : Clause :=
  clause 3269 "6.2.(二)" "d6b9ec6183fac2da" [
    express .user .ban .provider [.«含恶意代码等危害系统网络用户数据»]
      { required := [.«上传技能»] }] (sources := [3194])

-- 侵权 · 上传技能时，用户不得含侵犯知产商业秘密隐私等内容
def paragraph_3321 : Clause :=
  clause 3321 "6.2.(三)" "bc721df1542391b1" [
    express .user .ban .provider [.«含侵犯知产商业秘密隐私等内容»] { required := [.«上传技能»] }] (sources := [3194])

-- 不良 · 上传技能时，用户不得含色情暴力赌博毒品恐怖等不良信息
def paragraph_3359 : Clause :=
  clause 3359 "6.2.(四)" "6c49f3fe58bd5b2d" [
    express .user .ban .provider [.«含色情暴力赌博毒品恐怖等不良信息»]
      { required := [.«上传技能»] }] (sources := [3194])

-- 未成 · 上传技能时，用户不得含可能伤害或不利未成年人内容
def paragraph_3397 : Clause :=
  clause 3397 "6.2.(五)" "e60f7d83f57a94c3" [
    express .user .ban .provider [.«含可能伤害或不利未成年人内容»] { required := [.«上传技能»] }] (sources := [3194])

-- 开源 · 上传技能且含开源组件时，用户应遵守许可并文档注明
def paragraph_3427 : Clause :=
  clause 3427 "6.2.(六)" "f0ef4fd8ed52de05" [
    express .user .duty .provider [.«遵守许可并文档注明»]
      { required := [.«上传技能», .«含开源组件»] }] (sources := [3194])

-- 保证 · 下列保证随上传发生
def paragraph_3478 : Clause :=
  clause 3478 "@3478" "43918c222656b994" [] (reason := "下列保证随上传发生")

-- 权利 · 上传技能时，用户应保证有知识产权或充分授权可上传发布
def paragraph_3496 : Clause :=
  clause 3496 "6.3.(一)" "1120652f74a79da7" [
    express .user .duty .provider [.«保证有知识产权或充分授权可上传发布»]
      { required := [.«上传技能»] }] (sources := [3478])

-- 权益 · 上传技能时，用户应保证不侵第三方知识产权或合同权益
def paragraph_3539 : Clause :=
  clause 3539 "6.3.(二)" "cd1511ab3c299cf2" [
    express .user .duty .provider [.«保证不侵第三方知识产权或合同权益»]
      { required := [.«上传技能»] }] (sources := [3478])

-- 赔偿 · 技能知产引起纠纷或索赔时，用户应全赔平台损失含律师诉讼赔偿费用
def paragraph_3583 : Clause :=
  clause 3583 "6.3.(三)" "3486752f6f86ac2b" [
    express .user .duty .provider [.«全赔平台损失含律师诉讼赔偿费用»]
      { required := [.«技能知产引起纠纷或索赔»] }] (sources := [3478])

-- 材料 · 上传技能时，用户不得含未经授权第三方受保护材料
def paragraph_3647 : Clause :=
  clause 3647 "6.3.(四)" "baccff351f0a9063" [
    express .user .ban .provider [.«含未经授权第三方受保护材料»] { required := [.«上传技能»] }] (sources := [3478])

-- 上架 · 平台有权审核技能、随时任意理由下架删除限制访问
def paragraph_3698 : Clause :=
  clause 3698 "@3698" "aa925239e5111524" [
    express .provider .power .user [.«审核技能», .«随时任意理由下架删除限制访问»],
    express .parties .effect .provider [.«通过审核不构成内容质量合法性认可»] { required := [.«审核通过»] },
    express .provider .noDuty .user [.«通知或解释理由»] { required := [.«依本项下架删除限访»] }]

-- 处置 · 上传技能违反协议或上传技能违法时，平台有权立即单独或合并采取以下措施
def paragraph_3791 : Clause :=
  clause 3791 "@3791" "caa9a5c45cf3822a" [
    express .provider .power .user [.«立即单独或合并采取以下措施»] { alternatives := [.«上传技能违反协议», .«上传技能违法»] }]

-- 警告 · 上传技能违反协议或上传技能违法时，平台有权警告用户
def paragraph_3838 : Clause :=
  clause 3838 "6.5.(i)" "701b6429f315659b" [
    express .provider .power .user [.«警告用户»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 改正 · 上传技能违反协议或上传技能违法时，平台有权要求限期整改
def paragraph_3846 : Clause :=
  clause 3846 "6.5.(ii)" "8cc3a6d92a52728c" [
    express .provider .power .user [.«要求限期整改»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 下架 · 上传技能违反协议或上传技能违法时，平台有权下架删除违规技能
def paragraph_3863 : Clause :=
  clause 3863 "6.5.(iii)" "a7b6076e889a422c" [
    express .provider .power .user [.«下架删除违规技能»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 功能 · 上传技能违反协议或上传技能违法时，平台有权限制或禁止上传
def paragraph_3878 : Clause :=
  clause 3878 "6.5.(iv)" "b00599e45e196b69" [
    express .provider .power .user [.«限制或禁止上传»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 账户 · 上传技能违反协议或上传技能违法时，平台有权暂停终止账户
def paragraph_3894 : Clause :=
  clause 3894 "6.5.(v)" "8838de8427567eca" [
    express .provider .power .user [.«暂停终止账户»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 报告 · 上传技能违反协议或上传技能违法时，平台有权向监管机构报告
def paragraph_3907 : Clause :=
  clause 3907 "6.5.(vi)" "cabcc79aa08730dd" [
    express .provider .power .authority [.«向监管机构报告»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 其他 · 上传技能违反协议或上传技能违法时，平台有权酌定其他适当措施
def paragraph_3921 : Clause :=
  clause 3921 "6.5.(vii)" "d55f43ab2eca95ff" [
    express .provider .power .user [.«酌定其他适当措施»]
      { alternatives := [.«上传技能违反协议», .«上传技能违法»] }] (sources := [3791])

-- 现状 · 平台对应的效果为按现状可用提供
def paragraph_3962 : Clause :=
  clause 3962 "@3962" "dbf3e32180a825f5" [
    express .provider .effect .user [.«按现状可用提供»],
    express .provider .disclaimer .user [.«适销适用质量无侵权等明示默示保证»] { required := [.«法律允许»] }]

-- 保证 · 平台声明免于承担持续及时安全无误及技能准确可靠安全适用担保
def paragraph_4081 : Clause :=
  clause 4081 "@4081" "4c32c51a0a0a0001" [
    express .provider .disclaimer .user [.«持续及时安全无误及技能准确可靠安全适用担保»],
    express .user .liability .provider [.«承担风险»] { alternatives := [.«下载技能», .«使用技能»] }]

-- 风险 · 平台声明免于承担上传技能内容品质合法安全适用责任保证
def paragraph_4176 : Clause :=
  clause 4176 "@4176" "05b300ffd26ec273" [
    express .provider .disclaimer .user [.«上传技能内容品质合法安全适用责任保证»],
    express .user .effect .provider [.«自愿下载使用技能»] { alternatives := [.«下载技能», .«使用技能»] },
    express .user .liability .provider [.«技能使用所致全部损失»] { required := [.«使用技能»] }]

-- 免责 · 以下按法律最大许可范围
def paragraph_4304 : Clause :=
  clause 4304 "@4304" "1426e48ac68c9e7b" [] (reason := "以下按法律最大许可范围")

-- 利润 · 法律允许时，平台声明免于承担利润收入业务商业机会损失
def paragraph_4330 : Clause :=
  clause 4330 "7.4.(i)" "098d6a92b459eeaf" [
    express .provider .disclaimer .user [.«利润收入业务商业机会损失»]
      { required := [.«法律允许»] }] (sources := [4304])

-- 数据 · 法律允许时，平台声明免于承担数据丢失损坏
def paragraph_4352 : Clause :=
  clause 4352 "7.4.(ii)" "7daf188e44e2f3df" [
    express .provider .disclaimer .user [.«数据丢失损坏»] { required := [.«法律允许»] }] (sources := [4304])

-- 间接 · 法律允许时，平台声明免于承担间接或后果损失
def paragraph_4366 : Clause :=
  clause 4366 "7.4.(iii)" "6f8acaf07f43b076" [
    express .provider .disclaimer .user [.«间接或后果损失»] { required := [.«法律允许»] }] (sources := [4304])

-- 其他 · 法律允许时，平台声明免于承担使用或无法使用所致其他损失
def paragraph_4384 : Clause :=
  clause 4384 "7.4.(iv)" "9d07c314505e8ca7" [
    express .provider .disclaimer .user [.«使用或无法使用所致其他损失»]
      { required := [.«法律允许»] }] (sources := [4304])

-- 上限 · 未支付按是否曾付或是否在回看期内付分读
def paragraph_4420 : Clause :=
  clause 4420 "@4420" "4095ba263b593222" [
    express .provider .effect .user [.«累责上限为事发前十二个月所付总额»]
      { required := [.«法律允许», .«曾付费»] } (reading := .noPaymentEver),
    express .provider .effect .user [.«累责不超五百元»]
      { required := [.«法律允许»],
        excluded := [.«曾付费»] } (reading := .noPaymentEver),
    express .provider .effect .user [.«累责上限为事发前十二个月所付总额»]
      { required := [.«法律允许», .«事发前十二个月曾付费»] } (reading := .noRecentPayment),
    express .provider .effect .user [.«累责不超五百元»]
      { required := [.«法律允许»],
        excluded := [.«事发前十二个月曾付费»] } (reading := .noRecentPayment)]

-- 范围 · 双方对应的效果为上述限免责仅在法律最大允许范围适用
def paragraph_4540 : Clause :=
  clause 4540 "@4540" "76a1696dad400471" [
    express .parties .effect .provider [.«上述限免责仅在法律最大允许范围适用»]]

-- 可用 · 平台声明免于承担技能持续可用准确完整及时可靠担保、技能变更暂停终止下架损失
def paragraph_4591 : Clause :=
  clause 4591 "@4591" "70ce639e0d6ddca5" [
    express .provider .disclaimer .user [.«技能持续可用准确完整及时可靠担保», .«技能变更暂停终止下架损失»],
    express .provider .possibility .user [.«随时不预告更新变更或下架»]]

-- 安全 · 平台对应的效果为不全面安全审核验证
def paragraph_4718 : Clause :=
  clause 4718 "@4718" "6b88f916ea20d4bd" [
    express .provider .effect .user [.«不全面安全审核验证»],
    express .provider .disclaimer .user [.«技能无有害组件保证»],
    express .user .liability .provider [.«故障数据丢失隐私泄露等全部风险»]
      { alternatives := [.«下载技能», .«安装技能», .«使用技能»] }]

-- 间接 · 中国法律允许，使用技能或无法使用技能时，平台声明免于承担无论知情否间接附带特殊惩罚后果损失含商誉替代服务等
def paragraph_4887 : Clause :=
  clause 4887 "@4887" "b7258a1c858c9d7e" [
    express .provider .disclaimer .user [.«无论知情否间接附带特殊惩罚后果损失含商誉替代服务等»]
      { required := [.«中国法律允许»],
        alternatives := [.«使用技能», .«无法使用技能»] }]

-- 用户 · 上传技能时，用户应确保有权不侵权且依法
def paragraph_5054 : Clause :=
  clause 5054 "@5054" "f853f769492a627f" [
    express .user .duty .provider [.«确保有权不侵权且依法»] { required := [.«上传技能»] },
    express .user .liability .provider [.«合法使用等法律责任»] { alternatives := [.«下载技能», .«使用技能»] },
    express .user .duty .provider [.«全额赔平台及第三方损失»] { required := [.«违反上述义务致损»] }]

-- 赔偿 · 赔偿使平台及其关联方与人员免受索赔损失成本费用含合理律师费
def paragraph_5234 : Clause :=
  clause 5234 "@5234" "a7b6680b5aca0dbb" [] (reason := "赔偿使平台及其关联方与人员免受索赔损失成本费用含合理律师费")

-- 违约 · 违反本协议引起索赔等时，用户应赔偿并使受偿方免损含合理律师费
def paragraph_5313 : Clause :=
  clause 5313 "第八条.(一)" "015202e133cc396b" [
    express .user .duty .provider [.«赔偿并使受偿方免损含合理律师费»]
      { required := [.«违反本协议引起索赔等»] }] (sources := [5234])

-- 侵权 · 上传技能侵权引起索赔等时，用户应赔偿并使受偿方免损含合理律师费
def paragraph_5329 : Clause :=
  clause 5329 "第八条.(二)" "e5a98c88b560149f" [
    express .user .duty .provider [.«赔偿并使受偿方免损含合理律师费»]
      { required := [.«上传技能侵权引起索赔等»] }] (sources := [5234])

-- 违法 · 违法或侵犯第三方权利引起索赔等时，用户应赔偿并使受偿方免损含合理律师费
def paragraph_5357 : Clause :=
  clause 5357 "第八条.(三)" "a592ba8d05b96c5e" [
    express .user .duty .provider [.«赔偿并使受偿方免损含合理律师费»]
      { required := [.«违法或侵犯第三方权利引起索赔等»] }] (sources := [5234])

-- 过错 · 欺诈故意不当或重大过失引起索赔等时，用户应赔偿并使受偿方免损含合理律师费
def paragraph_5379 : Clause :=
  clause 5379 "第八条.(四)" "cd3b085943b23360" [
    express .user .duty .provider [.«赔偿并使受偿方免损含合理律师费»]
      { required := [.«欺诈故意不当或重大过失引起索赔等»] }] (sources := [5234])

-- 知产 · 认为平台技能侵害自身知识产权时，任何人可提交书面投诉
def paragraph_5424 : Clause :=
  clause 5424 "@5424" "df528fba7d568723" [
    express .anyone .permission .provider [.«提交书面投诉»] { required := [.«认为平台技能侵害自身知识产权»] }]

-- 违规 · 发现违约内容或发现违法内容时，用户可经平台渠道举报
def paragraph_5484 : Clause :=
  clause 5484 "@5484" "5b30993e2ea7efc3" [
    express .user .permission .provider [.«经平台渠道举报»] { alternatives := [.«发现违约内容», .«发现违法内容»] },
    express .provider .duty .user [.«在合理期限内审查»] { required := [.«收到违规举报»] },
    express .provider .power .user [.«依审查结果决定是否处置»] { required := [.«已完成举报审查»] }]

-- 反馈 · 用户可经平台提交意见建议投诉
def paragraph_5577 : Clause :=
  clause 5577 "@5577" "ddd527eada313f2c" [
    express .user .permission .provider [.«经平台提交意见建议投诉»],
    express .provider .duty .user [.«合理期限内处理»] { required := [.«收到反馈»] },
    express .provider .disclaimer .user [.«保证采纳或回复全部反馈»]]

-- 许可 · 提交反馈时，平台可免版税使用反馈改进平台开发相关产品服务
def paragraph_5634 : Clause :=
  clause 5634 "@5634" "93c5231727ec7783" [
    express .provider .permission .user [.«免版税使用反馈改进平台开发相关产品服务»] { required := [.«提交反馈»] }]

-- 恢复 · 因投诉下架删除技能时，用户可提交反通知及不侵权证据
def paragraph_5695 : Clause :=
  clause 5695 "@5695" "f4714bb311d3265e" [
    express .user .permission .provider [.«提交反通知及不侵权证据»] { required := [.«因投诉下架删除技能»] },
    express .provider .power .user [.«决定是否恢复»] { required := [.«因投诉下架删除技能», .«提交反通知及证据»] }]

-- 法律 · 双方对应的效果为成立效力解释履行争议适用中国法
def paragraph_5765 : Clause :=
  clause 5765 "@5765" "85546fda77cae520" [
    express .parties .effect .provider [.«成立效力解释履行争议适用中国法»]]

-- 争议 · 本协议相关争议时，双方应先友好协商
def paragraph_5812 : Clause :=
  clause 5812 "@5812" "a26a4aeeae21ef26" [
    express .parties .duty .provider [.«先友好协商»] { required := [.«本协议相关争议»] },
    express .parties .permission .provider [.«向平台所在地有管辖权法院起诉»]
      { required := [.«本协议相关争议», .«协商不成»] }]

-- 生效 · 注册账户或使用平台时，双方对应的效果为自注册或使用起使用期间有效
def paragraph_5903 : Clause :=
  clause 5903 "@5903" "99bb816813b13d45" [
    express .parties .effect .provider [.«自注册或使用起使用期间有效»] { alternatives := [.«注册账户», .«使用平台»] }]

-- 终止 · 平台有权随时终止协议或账户
def paragraph_5950 : Clause :=
  clause 5950 "@5950" "c394fbb033060611" [
    express .provider .power .user [.«随时终止协议或账户»],
    express .provider .noDuty .user [.«预先通知或说明理由»] { required := [.«终止协议或账户»] },
    express .user .power .provider [.«通过账户注销随时终止协议»]]

-- 后果 · 协议终止时，用户应立即停止使用
def paragraph_6020 : Clause :=
  clause 6020 "@6020" "ce90da3db454dcc7" [
    express .user .duty .provider [.«立即停止使用»] { required := [.«协议终止»] },
    express .parties .effect .provider [.«依性质存续条款继续有效含知产免责赔偿争议», .«个人信息适用隐私政策»]
      { required := [.«协议终止»] }]
    (needs := ["Hub隐私政策@ADXHP"])

-- 完整 · 双方对应的效果为政策规则指引及本文取代此前相关协议沟通
def paragraph_6169 : Clause :=
  clause 6169 "@6169" "41c84da9a4e57ec7" [
    express .parties .effect .provider [.«政策规则指引及本文取代此前相关协议沟通»]]

-- 修改 · 平台有权随时修改协议
def paragraph_6237 : Clause :=
  clause 6237 "@6237" "b8b3f3ffdfe56511" [
    express .provider .power .user [.«随时修改协议»],
    express .parties .effect .provider [.«修改公布即生效»],
    express .user .effect .provider [.«视为接受修订»] { required := [.«修订生效后继续使用»] },
    express .user .power .provider [.«注销并停用»] { required := [.«不同意修订»] }]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为最小必要调整其余不受影响
def paragraph_6328 : Clause :=
  clause 6328 "@6328" "411674e24f1fb037" [
    express .parties .effect .provider [.«最小必要调整其余不受影响»] { required := [.«条款被认定无效或不可执行»] }]

-- 转让 · 用户不得转让协议权利义务
def paragraph_6378 : Clause :=
  clause 6378 "@6378" "cd2b7ea8645af94e" [
    express .user .ban .provider [.«转让协议权利义务»],
    express .provider .permission .user [.«将协议权义自由转给第三人»]]

-- 弃权 · 双方对应的效果为迟延或未行使不视为放弃
def paragraph_6428 : Clause :=
  clause 6428 "@6428" "bbc9f0455ebc22ee" [
    express .parties .effect .provider [.«迟延或未行使不视为放弃»]]

def agreement : Agreement where
  version := "alibaba-accio-agenthub-cn-1929f1ce572751e6"
  operator := "杭州地网互联网产业有限公司"
  clauses := [
    paragraph_82, paragraph_221, paragraph_327, paragraph_394,
    paragraph_467, paragraph_539, paragraph_595, paragraph_705,
    paragraph_850, paragraph_879, paragraph_926, paragraph_961,
    paragraph_998, paragraph_1048, paragraph_1070, paragraph_1086,
    paragraph_1122, paragraph_1174, paragraph_1212, paragraph_1302,
    paragraph_1327, paragraph_1343, paragraph_1354, paragraph_1386,
    paragraph_1438, paragraph_1551, paragraph_1583, paragraph_1639,
    paragraph_1685, paragraph_1721, paragraph_1761, paragraph_1798,
    paragraph_1824, paragraph_1860, paragraph_1885, paragraph_1938,
    paragraph_2026, paragraph_2065, paragraph_2083, paragraph_2109,
    paragraph_2140, paragraph_2184, paragraph_2198, paragraph_2217,
    paragraph_2240, paragraph_2270, paragraph_2291, paragraph_2312,
    paragraph_2344, paragraph_2463, paragraph_2540, paragraph_2566,
    paragraph_2635, paragraph_2681, paragraph_2748, paragraph_2829,
    paragraph_2873, paragraph_2892, paragraph_2937, paragraph_2988,
    paragraph_3024, paragraph_3067, paragraph_3123, paragraph_3194,
    paragraph_3215, paragraph_3269, paragraph_3321, paragraph_3359,
    paragraph_3397, paragraph_3427, paragraph_3478, paragraph_3496,
    paragraph_3539, paragraph_3583, paragraph_3647, paragraph_3698,
    paragraph_3791, paragraph_3838, paragraph_3846, paragraph_3863,
    paragraph_3878, paragraph_3894, paragraph_3907, paragraph_3921,
    paragraph_3962, paragraph_4081, paragraph_4176, paragraph_4304,
    paragraph_4330, paragraph_4352, paragraph_4366, paragraph_4384,
    paragraph_4420, paragraph_4540, paragraph_4591, paragraph_4718,
    paragraph_4887, paragraph_5054, paragraph_5234, paragraph_5313,
    paragraph_5329, paragraph_5357, paragraph_5379, paragraph_5424,
    paragraph_5484, paragraph_5577, paragraph_5634, paragraph_5695,
    paragraph_5765, paragraph_5812, paragraph_5903, paragraph_5950,
    paragraph_6020, paragraph_6169, paragraph_6237, paragraph_6328,
    paragraph_6378, paragraph_6428]

end Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce
