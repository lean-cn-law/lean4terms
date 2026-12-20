import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Lark.US.UserServices.Effective20260122H31116d90

open Lean4Terms.Agreements

-- 产品定位 · 在线业务管理与协作平台
def paragraph_116 : Clause :=
  clause 116 "@116" "f46aec5848d4e403" [] (reason := "在线业务管理与协作平台")

-- 合同主体 · 用户含个人及获授权成员，独立会议应用也在定义内
def paragraph_217 : Clause :=
  clause 217 "@217" "375b39008d86b4ca" [
    express .provider .effect .user [.«美国运营及签约方为USDS合资公司», .«涵盖客户端网站子应用独立关联应用与内容», .«协同所列服务商伙伴及关联方提供部分功能»],
    express .user .effect .provider [.«使用人包括个人和授权成员»]] (needs := ["美国第14352号行政令"])

-- 约束力 · 双方对应的效果为双方受约束
def paragraph_1590 : Clause :=
  clause 1590 "@1590" "20e0726f68471fd4" [
    express .parties .effect .provider [.«双方受约束»],
    express .user .advice .provider [.«仔细阅读»]]

-- 接受及纳入 · 专属功能可能受额外条款约束
def paragraph_1727 : Clause :=
  clause 1727 "@1727" "80e7e385159272ef" [
    express .user .effect .provider [.«确认缔约能力接受条款»] { alternatives := [.«访问», .«使用»] },
    express .user .duty .provider [.«遵守用户条款及行为准则»] { alternatives := [.«访问», .«使用»] },
    express .parties .effect .provider [.«纳入行为准则及附加约定»],
    express .parties .possibility .provider [.«适用服务专属及附加约定»]
      { required := [.«使用特定功能»] }]
    (needs := ["Lark行为准则", "服务专属条款", "额外约定"])

-- 生效及客户同意 · 拟制组织同意不证明实际授权
def paragraph_2410 : Clause :=
  clause 2410 "@2410" "8baa20b785cbf8a3" [
    express .parties .effect .provider [.«用户协议生效»]
      { alternatives := [.«首次访问», .«首次使用»],
        excluded := [.«依约先行终止»] },
    express .user .effect .provider [.«视为已代表组织授权同意客户协议»] { required := [.«继续使用»] },
    express .user .duty .provider [.«立即停止使用»]
      { required := [.«所属组织不同意客户条款»] }]
    (needs := ["Lark美国客户协议@FLC"])

-- 隐私 · 另查接收收集、使用及共享方式
def paragraph_2810 : Clause :=
  clause 2810 "@2810" "1343c24a18c94b24" [] (needs := ["Lark隐私政策"]) (reason := "另查接收收集、使用及共享方式")

-- 用途 · 定位限制与具体禁止分开
def paragraph_3012 : Clause :=
  clause 3012 "@3012" "646eb449eae095b4" [
    express .provider .effect .user [.«面向商业和职业用途», .«不面向个人家庭及家居消费»]]

-- 身份 · 客户已另订约，授权可来自雇主等
def paragraph_3213 : Clause :=
  clause 3213 "@3213" "8920a876a818b7ec" [
    express .user .permission .provider [.«作为个人使用»] { required := [.«个人用户»] },
    express .user .permission .provider [.«作为授权用户使用工作区或部分服务»]
      { required := [.«客户另行签约»],
        alternatives := [.«客户授权», .«客户邀请»] }]
    (needs := ["Lark美国客户协议@FLC", "订阅协议"])

-- 个人使用 · 会议等部分服务可免注册
def paragraph_3577 : Clause :=
  clause 3577 "@3577" "3c233b92f006884e" [
    express .user .permission .provider [.«用工作邮箱注册并访问»] { required := [.«个人用户», .«商业或职业用途»] },
    express .user .permission .provider [.«免注册使用部分服务»]
      { required := [.«个人用户», .«商业或职业用途», .«支持免注册»] },
    express .user .permission .provider [.«上传个人内容或个人信息», .«查阅个人内容或个人信息», .«删除个人内容或个人信息»]
      { required := [.«个人用户», .«登录或适当操作», .«法律及协议允许»] }]

-- 邀请 · 例外限邀请方行政管理人员
def paragraph_4019 : Clause :=
  clause 4019 "@4019" "9cfb1598af69225f" [
    express .user .effect .provider [.«视为授权用户»]
      { required := [.«客户另行签约»],
        alternatives := [.«客户授权», .«客户邀请»] },
    express .provider .duty .external [.«分配专属工作区»] { required := [.«客户订阅»] },
    express .external .permission .user [.«自行或委托发送验证码或邀请等»] { required := [.«客户»] },
    express .user .ban .otherUser [.«转发分享授权方式»]
      { required := [.«已收到工作区邀请»],
        excluded := [.«接收者为邀请客户管理人员»] }]

-- 客户数据 · 授权用户与客户的约定决定权属，管理工具另列
def paragraph_4806 : Clause :=
  clause 4806 "@4806" "435ac316fd262da7" [
    express .user .effect .provider [.«客户资料权属依双方协议»]
      { required := [.«授权用户», .«提交客户数据», .«与客户有权属约定»] },
    express .external .effect .user [.«享有工作区客户数据权利并控制»]
      { required := [.«授权用户», .«资料置于客户工作区»],
        excluded := [.«与客户有权属约定»] },
    express .provider .permission .external [.«提供使用及资料管理工具»] { required := [.«授权用户»] },
    express .external .power .user [.«开关工作区访问», .«审查编辑移除客户数据», .«授予第三人访问», .«管理集成权限留存导出»]
      { required := [.«授权用户», .«资料置于客户工作区»] }]
    (needs := ["用户与客户的权属约定"])

-- 组织工具 · 仅记合同关于消费者法的主张
def paragraph_6219 : Clause :=
  clause 6219 "@6219" "7f80d9c4dbb99988" [
    express .user .effect .provider [.«工作区属非消费工具»]
      { alternatives := [.«使用雇主工作区», .«作为承包者使用客户工作区»] },
    express .user .effect .provider [.«确认消费者法不适用»]
      { required := [.«法律允许»],
        alternatives := [.«使用雇主工作区», .«作为承包者使用客户工作区»] }]

-- 身份转换 · 个人邮箱仅举例，关键是创建两者
def paragraph_6635 : Clause :=
  clause 6635 "@6635" "66eaa54dbb798ac6" [
    express .user .effect .provider [.«成为客户», .«不再为个人或授权用户», .«适用客户条款»]
      { required := [.«创建工作区», .«建立组织»] }]
    (needs := ["Lark美国客户协议@FLC"])

-- 设立账号 · 服务要求账号时，用户应创建账号
def paragraph_7110 : Clause :=
  clause 7110 "@7110" "28e953bc61991690" [
    express .user .duty .provider [.«创建账号»] { required := [.«服务要求账号»] },
    express .user .duty .provider [.«提供准确最新资料»] { required := [.«创建账号»] },
    express .user .advice .provider [.«及时更新保持资料完整»]]

-- 保密及告警 · 用户被建议保密密码且不向第三方披露
def paragraph_7452 : Clause :=
  clause 7452 "@7452" "102f47a81119f259" [
    express .user .advice .provider [.«保密密码且不向第三方披露»],
    express .user .duty .provider [.«及时通知平台»] { alternatives := [.«知悉或怀疑第三方掌握密码», .«知悉或怀疑账号被访问»] }]

-- 账号行为 · 用户承担的责任为对账号下一切活动独自负责
def paragraph_7693 : Clause :=
  clause 7693 "@7693" "850c599078cfd256" [
    express .user .liability .group [.«对账号下一切活动独自负责»]]

-- 删除 · 不可恢复的后果与协助路径分列
def paragraph_7906 : Clause :=
  clause 7906 "@7906" "374202de9516c51c" [
    express .user .permission .provider [.«经官网联系删除账号»] { required := [.«拟停止服务并删除»] },
    express .provider .duty .user [.«协助指导删除»] { required := [.«收到删除联系»] },
    express .user .effect .provider [.«无法重新激活账号», .«无法取回所加资料»] { required := [.«选择删除账号»] }]

-- 服务内容 · 用户内容排除在此定义外
def paragraph_8332 : Clause :=
  clause 8332 "@8332" "1cd790153a02b4fb" [
    express .group .effect .provider [.«持有或获许可使用Lark内容»]
      { required := [.«服务内内容»],
        excluded := [.«用户内容»] }]

-- 许可 · 可任意终止，保留未授予权利
def paragraph_8775 : Clause :=
  clause 8775 "@8775" "f9258004a5aee7f5" [
    express .user .permission .provider [.«访问使用服务»]
      { required := [.«条款范围内»],
        excluded := [.«许可已撤销»] },
    express .user .permission .provider [.«访问Lark内容»]
      { required := [.«条款范围内», .«经本服务»],
        excluded := [.«许可已撤销»] },
    express .user .ban .provider [.«转让服务许可», .«再许可服务»],
    express .provider .effect .user [.«有限非独占且保留其余权利»],
    express .provider .power .user [.«无需理由随时终止许可»]]

-- 内容使用 · 另获书面同意只解除所列行为禁令
def paragraph_9222 : Clause :=
  clause 9222 "@9222" "20899acb6256ac34" [
    express .user .permission .provider [.«访问Lark内容»] { required := [.«明示用途许可»] },
    express .user .ban .provider [.«使用Lark内容»] { excluded := [.«明示用途许可»] },
    express .user .ban .provider [.«复制重制Lark内容», .«分发传送广播展示Lark内容», .«销售许可利用Lark内容»]
      { excluded := [.«平台或相应许可方事先书面同意»] },
    express .group .effect .provider [.«保留未授予的内容权利»]]

-- 审查与救济 · 相关主体无须事前筛查监控审核编辑用户内容
def paragraph_9840 : Clause :=
  clause 9840 "@9840" "b2d27cc2f777179f" [
    express .group .noDuty .provider [.«事前筛查监控审核编辑用户内容»],
    express .user .possibility .provider [.«接触冒犯性内容»] { required := [.«使用»] },
    express .user .effect .group [.«声明放弃对所列主体的相关救济»] { required := [.«接触冒犯内容»] }]

-- 自动分析 · 已与平台共享内容时，平台可为检出垃圾信息及恶意软件分析共享内容
def paragraph_10739 : Clause :=
  clause 10739 "@10739" "df00bcb7ad33695c" [
    express .provider .permission .user [.«为检出垃圾信息及恶意软件分析共享内容»] { required := [.«已与平台共享内容»] }]

-- 内容控制 · 示例事由未穷尽
def paragraph_10996 : Clause :=
  clause 10996 "@10996" "085591545c7e31ce" [
    express .provider .power .user [.«随时无预告移除内容或暂停禁用访问»]]

-- 违规认定 · 平台合理意见与事实认定分开
def paragraph_11442 : Clause :=
  clause 11442 "@11442" "8cd3b14133134bad" [
    express .user .duty .provider [.«遵守条款行为准则及适用法»] { required := [.«使用»] },
    express .provider .power .user [.«无需预告立即暂停或终止账号», .«暂停或终止部分或全部访问», .«移除或限制功能内容», .«联系执法部门»]
      { alternatives := [.«合理认为违反条款或准则», .«合理认为违法»] }]
    (needs := ["Lark行为准则"])

-- 第三方产品 · 平台对应的效果为目录列出或标注第三方产品
def paragraph_12081 : Clause :=
  clause 12081 "@12081" "153f8310234ed375" [
    express .provider .effect .user [.«目录列出或标注第三方产品»],
    express .external .power .user [.«自选授权用户可用的第三方产品»] { required := [.«客户»] }]

-- 授权确认 · 授权用户且授予第三方产品访问内容时，用户对应的效果为确认已获客户相应授权
def paragraph_12489 : Clause :=
  clause 12489 "@12489" "59372c5448c142e6" [
    express .user .effect .provider [.«确认已获客户相应授权»] { required := [.«授权用户», .«授予第三方产品访问内容»] }]

-- 第三方风险 · 使用第三方产品时，用户应遵守第三方条款
def paragraph_12683 : Clause :=
  clause 12683 "@12683" "d160501a39ebc4f8" [
    express .user .duty .external [.«遵守第三方条款»] { required := [.«使用第三方产品»] },
    express .user .effect .external [.«自行选择并受第三方协议和隐私政策约束»] { required := [.«使用第三方产品»] },
    express .user .liability .provider [.«自担风险»] { required := [.«使用第三方产品»] },
    express .group .disclaimer .provider [.«不保证第三方表现可用性安全可靠性», .«第三方履行责任»]]
    (needs := ["第三方条款及隐私政策"])

-- 反馈转让 · 提交反馈时，用户对应的效果为向美方转让反馈所有权利
def paragraph_13645 : Clause :=
  clause 13645 "@13645" "21f70972d70fa8d4" [
    express .user .effect .provider [.«向美方转让反馈所有权利»] { required := [.«提交反馈»] },
    express .provider .permission .user [.«任意使用披露反馈»] { required := [.«提交反馈»] },
    express .provider .noDuty .user [.«署名或给付反馈报酬»] { required := [.«提交反馈»] },
    express .group .noDuty .provider [.«审阅考虑实施反馈»]]

-- 推荐语 · 平台可在出版展示和营销材料中使用发布推荐语及反馈
def paragraph_14276 : Clause :=
  clause 14276 "@14276" "c3bf412704e4d452" [
    express .provider .permission .user [.«在出版展示和营销材料中使用发布推荐语及反馈»],
    express .provider .priority .user [.«营销使用条款优先»]
      { required := [.«条款冲突»] }
      (takesPriority := ["本协议其他相反约定"])]
    (needs := ["本协议其他相反约定"])

-- 用户内容 · 用户可能获准上传发布创作发送用户内容
def paragraph_14488 : Clause :=
  clause 14488 "@14488" "4a15abda48f28f48" [
    express .user .possibility .provider [.«获准上传发布创作发送用户内容»],
    express .user .permission .provider [.«在用户内容添加Lark元素并传输»],
    express .group .effect .provider [.«未核验批准或背书用户内容及意见»]]

-- 使用功能 · 上传传输内容或联系其他用户时，用户应符合第五节标准
def paragraph_15356 : Clause :=
  clause 15356 "@15356" "4460c7358814eeac" [
    express .user .duty .provider [.«符合第五节标准»] { alternatives := [.«上传传输内容», .«联系其他用户»] },
    express .user .effect .provider [.«确认内容符合标准»] { required := [.«提供用户内容»] }] (needs := ["本协议第5节"])

-- 副本 · 可能性不推为传播许可
def paragraph_15794 : Clause :=
  clause 15794 "@15794" "6074fc1b622ff9cd" [
    express .otherUser .possibility .provider [.«继续使用或允许他人使用副本»] { required := [.«从服务中删除用户内容»] }]

-- 内容责任 · 用户承担的责任为自负内容与发布提交发送后果
def paragraph_16087 : Clause :=
  clause 16087 "@16087" "f3810cf1ee56370b" [
    express .user .liability .provider [.«自负内容与发布提交发送后果»],
    express .user .ban .provider [.«提交材料»]
      { alternatives := [.«违反适用法规», .«违反条款或行为准则»] }]
    (needs := ["Lark行为准则"])

-- 免责 · 相关主体声明免于承担用户提交内容责任
def paragraph_16465 : Clause :=
  clause 16465 "@16465" "298b49d0d3ab960b" [
    express .group .disclaimer .provider [.«用户提交内容责任»]]

-- 存储与移除 · 具体移除事由与第五节一般处置并存
def paragraph_16731 : Clause :=
  clause 16731 "@16731" "09b449db57f75673" [
    express .provider .possibility .user [.«允许存储部分内容»],
    express .group .disclaimer .provider [.«不保证用户内容可用»],
    express .provider .power .user [.«无预告移除用户内容»]
      { alternatives := [.«认为内容违反条款或标准», .«认为内容违法»] }]
    (needs := ["本协议第5节"])

-- 投诉 · 用户可经指定邮箱投诉他人内容
def paragraph_17479 : Clause :=
  clause 17479 "@17479" "734f3c450e52c4ec" [
    express .user .permission .provider [.«经指定邮箱投诉他人内容»],
    express .provider .effort .user [.«合理措施迅速移除侵权材料»] { required := [.«知悉侵权»] },
    express .provider .power .user [.«暂停禁用终止账号或访问»] { required := [.«用户侵害他人著作权等知识产权», .«情形适当»] }]

-- 年龄与隐私 · 使用确认与未成年另需同意分开
def paragraph_17971 : Clause :=
  clause 17971 "@17971" "d11858724777aa19" [
    express .user .duty .provider [.«遵守隐私政策»] { required := [.«使用»] },
    express .user .effect .provider [.«确认已过当地法定年龄及阅读理解接受隐私政策»] { required := [.«访问»] },
    express .user .ban .provider [.«使用»] { excluded := [.«接受隐私政策»] },
    express .minor .duty .provider [.«使用及接受隐私政策前获监护人同意»]
      { required := [.«未达法定年龄»] }]
    (needs := ["Lark隐私政策"])

-- 隐私更新 · 规范变化或服务或功能变化时，平台可能修订隐私政策
def paragraph_18529 : Clause :=
  clause 18529 "@18529" "acaaba7797b07094" [
    express .provider .possibility .user [.«修订隐私政策»] { alternatives := [.«规范变化», .«服务或功能变化»] },
    express .user .effect .provider [.«视为阅读理解接受隐私更新»]
      { required := [.«隐私政策已更新»],
        alternatives := [.«继续访问», .«继续使用»] }]
    (needs := ["Lark隐私政策"])

-- 安全保障 · 努力义务与传输保证分列，按条款风险陈述建模
def paragraph_18942 : Clause :=
  clause 18942 "@18942" "5c2a4572e3215e52" [
    express .provider .effort .user [.«商业合理努力维持适当管理物理技术措施»],
    express .group .disclaimer .provider [.«不保证网络传输安全保密»],
    express .user .effect .provider [.«确认条款所述传输风险»]
      { required := [.«网络提交或传输资料»] }]
    (needs := ["美国第14352号行政令"])

-- 公开功能 · 选择公开功能时，用户可能所提供数据可公开访问
def paragraph_19817 : Clause :=
  clause 19817 "@19817" "76886ee0689b1ef6" [
    express .user .possibility .provider [.«所提供数据可公开访问»] { required := [.«选择公开功能»] }]

-- 知识产权 · 指控也在列举的处置事由中
def paragraph_19990 : Clause :=
  clause 19990 "@19990" "cc8cf70fa9a3482d" [
    express .user .ban .provider [.«借服务侵害知识产权»],
    express .provider .power .user [.«无预告阻止访问或停用终止账号»] { alternatives := [.«侵犯知识产权», .«被指侵犯知识产权»] }]

-- 赔偿 · 与条款下服务使用相关的请求或费用损失时，用户应为所列主体抗辩赔偿及使其免责
def paragraph_20573 : Clause :=
  clause 20573 "@20573" "e89dbb98ae25d309" [
    express .user .duty .group [.«为所列主体抗辩赔偿及使其免责»] { required := [.«与条款下服务使用相关的请求或费用损失»] },
    express .user .effect .provider [.«赔偿条款继续有效»] { alternatives := [.«关系终止», .«协议届满», .«协议终止»] }]

-- 现状与主体 · 第十二节含合资公司、商业伙伴及所列关联与工作人员
def paragraph_21493 : Clause :=
  clause 21493 "@21493" "2aa1962d74dddd3e" [
    express .provider .effect .user [.«按现状提供», .«本节平台称谓扩及所列主体»],
    express .group .disclaimer .provider [.«不保证含生成式AI服务安全无错连续»]]

-- 保证排除 · 法律允许时，相关主体声明免于承担明示默示及惯例保证、他人行为及内容准确适当质量
def paragraph_22029 : Clause :=
  clause 22029 "@22029" "4dfae8b0af4447fc" [
    express .group .disclaimer .provider [.«明示默示及惯例保证», .«他人行为及内容准确适当质量»] { required := [.«法律允许»] },
    express .group .noDuty .provider [.«事前筛查监控审核编辑用户内容»] { required := [.«法律允许»] },
    express .userOrThird .liability .provider [.«自负其内容和使用»]]

-- 生成式AI · 法律允许时，相关主体声明免于承担生成式功能及输出保证
def paragraph_23042 : Clause :=
  clause 23042 "@23042" "6c133c543e1593cc" [
    express .group .disclaimer .provider [.«生成式功能及输出保证»] { required := [.«法律允许»] },
    express .group .effect .provider [.«不为输出背书或代表所列观点»],
    express .user .liability .provider [.«自担生成式功能和输出风险»] { required := [.«使用生成式功能或输出»] },
    express .user .liability .provider [.«承担输出全部使用后果»] { required := [.«法律允许», .«使用输出»] },
    express .user .duty .provider [.«审查验证及决定输出用途»] { required := [.«使用输出»] },
    express .user .advice .provider [.«避免依赖输出为事实建议或专业决策»]]

-- 免责引导 · 以下原因各自保留适用法律要求担责的例外
def paragraph_24440 : Clause :=
  clause 24440 "@24440" "8bd50d141e52eb9d" [] (reason := "以下原因各自保留适用法律要求担责的例外")

-- 广告 · 依赖广告致损或与广告商或赞助商关系交易致损，排除法律要求担责时，相关主体声明免于承担广告依赖或广告商交易损失
def paragraph_24577 : Clause :=
  clause 24577 "@24577" "864fc20e7209980d" [
    express .group .disclaimer .provider [.«广告依赖或广告商交易损失»]
      { alternatives := [.«依赖广告致损», .«与广告商或赞助商关系交易致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 变更中断 · 服务变更致损或永久或临时中断停供致损，排除法律要求担责时，相关主体声明免于承担服务变动或中止损失
def paragraph_24803 : Clause :=
  clause 24803 "@24803" "86bd4c38d6ecd454" [
    express .group .disclaimer .provider [.«服务变动或中止损失»]
      { alternatives := [.«服务变更致损», .«永久或临时中断停供致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 账号保管 · 用户保管密码或账号资料不当致损，排除法律要求担责时，相关主体声明免于承担账号保密不当损失
def paragraph_24983 : Clause :=
  clause 24983 "@24983" "7c8692319e1a2af5" [
    express .group .disclaimer .provider [.«账号保密不当损失»]
      { required := [.«用户保管密码或账号资料不当致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 错误输出 · 服务错误含不当输出致损，排除法律要求担责时，相关主体声明免于承担服务或输出错误损失
def paragraph_25063 : Clause :=
  clause 25063 "@25063" "8a75bbaaaf29cefd" [
    express .group .disclaimer .provider [.«服务或输出错误损失»]
      { required := [.«服务错误含不当输出致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 人身财产 · 使用服务致人身或财产损害，排除法律要求担责时，相关主体声明免于承担使用所致人身财产损失
def paragraph_25267 : Clause :=
  clause 25267 "@25267" "4fd1fa7438dc1453" [
    express .group .disclaimer .provider [.«使用所致人身财产损失»]
      { required := [.«使用服务致人身或财产损害»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 输出依赖 · 依赖输出作为或不作为致损，排除法律要求担责时，相关主体声明免于承担依赖输出损失
def paragraph_25344 : Clause :=
  clause 25344 "@25344" "0c8e5230bf0b283b" [
    express .group .disclaimer .provider [.«依赖输出损失»]
      { required := [.«依赖输出作为或不作为致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 未经授权 · 未授权访问使用致损，排除法律要求担责时，相关主体声明免于承担未授权访问或使用损失
def paragraph_25399 : Clause :=
  clause 25399 "@25399" "d39fe22b5e54ef5b" [
    express .group .disclaimer .provider [.«未授权访问或使用损失»]
      { required := [.«未授权访问使用致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 第三方传输 · 第三人经服务传播病毒等致损，排除法律要求担责时，相关主体声明免于承担第三方恶意代码损失
def paragraph_25451 : Clause :=
  clause 25451 "@25451" "a16c7a92cf65c210" [
    express .group .disclaimer .provider [.«第三方恶意代码损失»]
      { required := [.«第三人经服务传播病毒等致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 内容 · 用户或平台内容及其使用致损，排除法律要求担责时，相关主体声明免于承担内容及内容使用损失
def paragraph_25541 : Clause :=
  clause 25541 "@25541" "52ddc0a2f801a414" [
    express .group .disclaimer .provider [.«内容及内容使用损失»]
      { required := [.«用户或平台内容及其使用致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 不可用 · 内容被移除或不可用致损，排除法律要求担责时，相关主体声明免于承担内容移除或不可用损失
def paragraph_25629 : Clause :=
  clause 25629 "@25629" "4127d97229d42b6c" [
    express .group .disclaimer .provider [.«内容移除或不可用损失»]
      { required := [.«内容被移除或不可用致损»],
        excluded := [.«法律要求担责»] }] (sources := [24440])

-- 总限额 · 不因已提示损害风险排除限制，按适用法保留边界
def paragraph_25751 : Clause :=
  clause 25751 "@25751" "453451611bfb2512" [
    express .group .disclaimer .provider [.«惩罚性后果性附带示范及特别损害»] { required := [.«法律允许», .«所列损失类型»] },
    express .group .disclaimer .provider [.«订约时不可合理预见的损失»] { required := [.«法律允许», .«订约时不可合理预见»] },
    express .group .disclaimer .provider [.«利润声誉价值商誉机会节余数据及间接损失»]
      { required := [.«法律允许», .«所列经济或数据损失»] },
    express .group .effect .provider [.«累计上限取一百美元与过去十二个月实付较高额»]
      { required := [.«法律允许», .«条款或服务所涉责任»] }]

-- 流量 · 使用时，用户可能占用流量套餐
def paragraph_27371 : Clause :=
  clause 27371 "@27371" "6d180d612e1bee47" [
    express .user .possibility .provider [.«占用流量套餐»] { required := [.«使用»] },
    express .user .possibility .provider [.«增加资费»] { required := [.«国际使用»] },
    express .user .duty .external [.«自行了解支付运营商费用»] { required := [.«发生资费»] }]

-- 通知 · 客户与个人收件人须区分
def paragraph_27877 : Clause :=
  clause 27877 "@27877" "0874dd7cf130da25" [
    express .provider .power .user [.«修订条款»],
    express .provider .duty .external [.«通知客户用户条款重大变更»] { required := [.«用户条款重大变更»] }]

-- 生效与替换 · 用户应定期查看条款
def paragraph_27996 : Clause :=
  clause 27996 "@27996" "cf098fb0de5acb35" [
    express .user .duty .provider [.«定期查看条款»],
    express .user .duty .provider [.«再次查看条款»] { required := [.«收到更新通知»] },
    express .provider .effect .user [.«更新日反映生效日»],
    express .user .effect .provider [.«受新版约束»] { required := [.«新版生效后继续使用»] },
    express .provider .priority .user [.«新版优先»]
      { required := [.«新版生效»],
        excluded := [.«新版特定条款另定»] }
      (takesPriority := ["原有各版"])]
    (needs := ["原有各版"])

-- 留存 · 用户被建议打印或保存协议
def paragraph_28484 : Clause :=
  clause 28484 "@28484" "6f99257f81ba8e58" [
    express .user .advice .provider [.«打印或保存协议»]]

-- 先行协商 · 适用范围含商业伙伴，不依争议发生时间区分
def paragraph_28584 : Clause :=
  clause 28584 "@28584" "882a49a3e3bdfacb" [
    express .parties .duty .provider [.«先尝试友好解决»] { required := [.«条款或服务相关争议»] },
    express .user .duty .external [.«与指定商业伙伴先尝试友好解决»] { required := [.«条款或服务相关争议»] }]

-- 诉前程序 · 答复期届满与答复后三十日取先，期间暂停计时按合同表述记录
def paragraph_28888 : Clause :=
  clause 28888 "@28888" "7f9d10e8c8c88e1c" [
    express .parties .duty .provider [.«提出争议先通知对方»] { required := [.«提出争议»] },
    express .parties .permission .provider [.«六十日内答复»] { required := [.«收到争议通知»] },
    express .parties .duty .provider [.«起诉前善意完成非正式解决程序»] { required := [.«拟诉讼»] },
    express .parties .permission .provider [.«提起诉讼»]
      { required := [.«争议未解决», .«非正式程序已进行»],
        alternatives := [.«六十日答复期满», .«答复后三十日期满»] },
    express .parties .effect .provider [.«诉讼时效和立案费期限暂停»] { required := [.«进行非正式程序»] }]

-- 法律与法院 · 约定争议时，双方对应的效果为加州法、专属加州中区联邦法院或洛杉矶县加州高等法院
def paragraph_29896 : Clause :=
  clause 29896 "@29896" "8c33d412e12af6a8" [
    express .parties .effect .provider [.«加州法», .«专属加州中区联邦法院或洛杉矶县加州高等法院»] { required := [.«约定争议»] },
    express .user .effect .provider [.«接受指定法院属人管辖»] { required := [.«约定争议»] }] (needs := ["补充条款"])

-- 期限 · 不裁断强制法或暂停与合同期限关系
def paragraph_30525 : Clause :=
  clause 30525 "@30525" "5635c8ead9eae846" [
    express .parties .duty .provider [.«事件或事实发生起一年内启动程序»] { required := [.«约定争议»] },
    express .user .effect .provider [.«声明永久放弃请求且受阻»] { required := [.«适用期限内未启动»] }]

-- 完整约定 · 双方对应的效果为本条款与并入文件构成完整约定、取代与原新加坡公司或关联方先前相关合同
def paragraph_31071 : Clause :=
  clause 31071 "@31071" "63cca0f4cead82d9" [
    express .parties .effect .provider [.«本条款与并入文件构成完整约定», .«取代与原新加坡公司或关联方先前相关合同»]]
    (needs := ["Lark隐私政策及并入文件"])

-- 弃权与分割 · 未执行条款时，双方对应的效果为不视为放弃权利
def paragraph_31441 : Clause :=
  clause 31441 "@31441" "6eadb69d111e9698" [
    express .parties .effect .provider [.«不视为放弃权利»] { required := [.«未执行条款»] },
    express .parties .effect .provider [.«最小必要限度移除且其余有效»] { alternatives := [.«条款无效», .«条款不可执行»] },
    express .parties .effect .provider [.«包括作非穷尽解释»]]

-- 安全 · 相关主体声明免于承担不保证服务安全无缺陷病毒
def paragraph_32033 : Clause :=
  clause 32033 "@32033" "213f0eeb48c08379" [
    express .group .disclaimer .provider [.«不保证服务安全无缺陷病毒»],
    express .user .duty .provider [.«自行配置技术环境»],
    express .user .advice .provider [.«自备防护软件»]]

-- 可分性 · 有管辖权的法院或仲裁庭认定条款无效时，双方对应的效果为移除该条余款仍有效
def paragraph_32513 : Clause :=
  clause 32513 "@32513" "48df6c854c8fe4f3" [
    express .parties .effect .provider [.«移除该条余款仍有效»] { required := [.«有管辖权的法院或仲裁庭认定条款无效»] }]

-- 转让和援用 · 用户不得转让协议权利和许可
def paragraph_32858 : Clause :=
  clause 32858 "@32858" "67b80d007ad6ef44" [
    express .user .ban .provider [.«转让协议权利和许可»],
    express .provider .permission .user [.«自由转让条款下权义»],
    express .provider .noDuty .user [.«通知用户或第三人»] { required := [.«转让»] },
    express .group .permission .provider [.«援用平台权利»] { required := [.«所列关联方服务商或伙伴卷入争议»] },
    express .parties .effect .provider [.«不赋予其他第三人权利»] { excluded := [.«所列关联方服务商或伙伴卷入争议»] }]

-- 第三方 · 原文自引第15(H)节，与所在14.H编号不一致，受让人保留
def paragraph_33542 : Clause :=
  clause 33542 "@33542" "7f54f70091797ce8" [
    express .external .effect .provider [.«无权执行协议»]
      { required := [.«非当事人»],
        excluded := [.«许可受让人»] },
    express .external .effect .provider [.«受让人权利不受影响»]
      { required := [.«许可受让人»] }]
    (needs := ["正文所称第15H节"])

-- 语言 · 法律允许且英文与译本冲突，排除适用译本明确另定时，平台适用顺序为英文优先
def paragraph_33953 : Clause :=
  clause 33953 "@33953" "01e85c52cc8df044" [
    express .provider .priority .user [.«英文优先»]
      { required := [.«法律允许», .«英文与译本冲突»],
        excluded := [.«适用译本明确另定»] }
      (takesPriority := ["对应翻译文本"])]
    (needs := ["对应翻译文本"])

def agreement : Agreement where
  version := "bytedance-lark-userservices-us-31116d90a2a4cd9b"
  operator := "TikTok USDS Joint Venture LLC（美国运营者，另列 BD TikTok USA LLC 及其关联方等合作主体）"
  clauses := [
    paragraph_116, paragraph_217, paragraph_1590, paragraph_1727,
    paragraph_2410, paragraph_2810, paragraph_3012, paragraph_3213,
    paragraph_3577, paragraph_4019, paragraph_4806, paragraph_6219,
    paragraph_6635, paragraph_7110, paragraph_7452, paragraph_7693,
    paragraph_7906, paragraph_8332, paragraph_8775, paragraph_9222,
    paragraph_9840, paragraph_10739, paragraph_10996, paragraph_11442,
    paragraph_12081, paragraph_12489, paragraph_12683, paragraph_13645,
    paragraph_14276, paragraph_14488, paragraph_15356, paragraph_15794,
    paragraph_16087, paragraph_16465, paragraph_16731, paragraph_17479,
    paragraph_17971, paragraph_18529, paragraph_18942, paragraph_19817,
    paragraph_19990, paragraph_20573, paragraph_21493, paragraph_22029,
    paragraph_23042, paragraph_24440, paragraph_24577, paragraph_24803,
    paragraph_24983, paragraph_25063, paragraph_25267, paragraph_25344,
    paragraph_25399, paragraph_25451, paragraph_25541, paragraph_25629,
    paragraph_25751, paragraph_27371, paragraph_27877, paragraph_27996,
    paragraph_28484, paragraph_28584, paragraph_28888, paragraph_29896,
    paragraph_30525, paragraph_31071, paragraph_31441, paragraph_32033,
    paragraph_32513, paragraph_32858, paragraph_33542, paragraph_33953]

end Lean4Terms.Corporations.ByteDance.Lark.US.UserServices.Effective20260122H31116d90
