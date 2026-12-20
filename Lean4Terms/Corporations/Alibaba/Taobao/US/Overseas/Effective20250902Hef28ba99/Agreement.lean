import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.US.Overseas.Effective20250902Hef28ba99

open Lean4Terms.Agreements

-- 欢迎 · 指向境外版约定
def paragraph_199 : Clause :=
  clause 199 "@199" "84ed0fb40dd2928b" [] (reason := "指向境外版约定")

-- 索引 · 平台对应的效果为关键词不限制解释
def paragraph_308 : Clause :=
  clause 308 "@308" "9f3cbe22f3cdf195" [
    express .provider .effect .user [.«关键词不限制解释»],
    express .user .advice .provider [.«阅读各条表述»]]

-- 审阅 · 点击同意前或使用时，用户应先读懂全文、重点读免责限责与法律争议条款
def paragraph_560 : Clause :=
  clause 560 "@560" "78848db54b5ca46a" [
    express .user .duty .provider [.«先读懂全文», .«重点读免责限责与法律争议条款»]
      { alternatives := [.«点击同意前», .«使用»] },
    express .provider .duty .user [.«粗体下划线标识免责限责»],
    express .user .permission .provider [.«咨询客服»] { required := [.«疑问»] },
    express .user .duty .provider [.«立即停止注册或使用»] { required := [.«不接受任一条款»] }]

-- 平台范围 · 平台对应的效果为淘宝平台包括淘宝及全球站天猫等网站与应用
def paragraph_1273 : Clause :=
  clause 1273 "@1273" "3f7d88d3f18dd327" [
    express .provider .effect .user [.«淘宝平台包括淘宝及全球站天猫等网站与应用»]]

-- 境外经营 · 平台对应的效果为由淘宝新加坡经营境外业务
def paragraph_1463 : Clause :=
  clause 1463 "@1463" "56964295cf6a2677" [
    express .provider .effect .user [.«由淘宝新加坡经营境外业务»]]

-- 地区 · 具体支持仍以页面及实际为准
def paragraph_1584 : Clause :=
  clause 1584 "@1584" "6e2e63d4e6c9d0db" [
    express .provider .effect .user [.«服务限面向境外用户的网络服务», .«可用地区依平台展示及支持»]]

-- 境外用户 · 英文排除项着眼注册时所用号码，地区含港澳台，另查实际认定
def paragraph_2104 : Clause :=
  clause 2104 "@2104" "050b710ce5eed21b" [
    express .provider .effect .user [.«符合列举的境外识别条件»]
      { excluded := [.«实名境内», .«注册用境内手机号且未认证境外身份»],
        alternatives := [.«实名境外», .«境外手机号注册», .«境外以邮箱或第三方号注册», .«其他合理推断»] },
    express .provider .effect .user [.«以平台最终认定为准»]]

-- 规则 · 平台对应的效果为频道论坛帮助中心所列规则解读公告等纳入平台规则
def paragraph_3007 : Clause :=
  clause 3007 "@3007" "7ba8bbbfd4c42173" [
    express .provider .effect .user [.«频道论坛帮助中心所列规则解读公告等纳入平台规则»]]

-- 淘宝规则 · 渠道在规则中心
def paragraph_3347 : Clause :=
  clause 3347 "@3347" "318ca50e21e96309" [] (needs := ["淘宝规则"]) (reason := "渠道在规则中心")

-- 天猫规则 · 独立规则入口
def paragraph_3450 : Clause :=
  clause 3450 "@3450" "4562a4f038fb5812" [] (needs := ["天猫规则"]) (reason := "独立规则入口")

-- 阿里平台 · 取决于当时实际支持，不沿用境内列举清单
def paragraph_3551 : Clause :=
  clause 3551 "@3551" "f955a48619eaf566" [
    express .provider .effect .user [.«其他阿里平台需由关联方运营且支持淘宝账号登录注册»]]

-- 支付方 · 平台对应的效果为列明中国和新加坡两家支付宝提供者
def paragraph_3857 : Clause :=
  clause 3857 "@3857" "dcffcdb76214d5ea" [
    express .provider .effect .user [.«列明中国和新加坡两家支付宝提供者»]]

-- 关联方 · 平台对应的效果为年报所披露关联方属于本协议关联公司
def paragraph_4025 : Clause :=
  clause 4025 "@4025" "1fa9fb9a9b8c5d01" [
    express .provider .effect .user [.«年报所披露关联方属于本协议关联公司»]] (needs := ["最新上市公司年报"])

-- 适用 · 已认定境外用户且使用境外服务时，双方对应的效果为境外版适用于含浏览购物的服务
def paragraph_4206 : Clause :=
  clause 4206 "@4206" "a27c4079e5b94649" [
    express .parties .effect .provider [.«境外版适用于含浏览购物的服务»] { required := [.«已认定境外用户», .«使用境外服务»] }]

-- 缔约 · 双方对应的效果为对用户及淘宝新加坡有约束力
def paragraph_4423 : Clause :=
  clause 4423 "@4423" "5114daee0e9dd897" [
    express .parties .effect .provider [.«对用户及淘宝新加坡有约束力»]]

-- 分工 · 平台对应的效果为独立提供境外服务
def paragraph_4548 : Clause :=
  clause 4548 "@4548" "65f07c69a7c745f7" [
    express .provider .effect .user [.«独立提供境外服务»],
    express .external .effect .provider [.«关联方只提供必要技术支持»],
    express .provider .possibility .user [.«因业务调整更换经营者», .«随新增服务增加经营者»],
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .effect .provider [.«同意新增经营者共同履约»] { required := [.«使用新增服务»] },
    express .parties .permission .provider [.«按服务和具体行为识别争议相对方»] { required := [.«发生争议»] }]

-- 补充 · 平台对应的效果为法律声明隐私政策与规则同等有效不可分割
def paragraph_5611 : Clause :=
  clause 5611 "@5611" "3b4cc89709dc441a" [
    express .provider .effect .user [.«法律声明隐私政策与规则同等有效不可分割»],
    express .user .effect .provider [.«同意补充协议»]
      { required := [.«使用境外服务»] }]
    (needs := ["境外法律声明@ATZ", "境外淘宝平台隐私政策", "淘宝平台规则"])

-- 能力 · 注册时，用户对应的效果为保证具有相应行为能力
def paragraph_6245 : Clause :=
  clause 6245 "@6245" "701a0e1830cb410f" [
    express .user .effect .provider [.«保证具有相应行为能力»] { required := [.«注册»] },
    express .user .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] },
    express .guardian .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] }]

-- 贸易 · 用户应保证未受限制且未支持受限对象
def paragraph_6528 : Clause :=
  clause 6528 "@6528" "56043fb6b44b1fb7" [
    express .user .duty .provider [.«保证未受限制且未支持受限对象»],
    express .user .duty .provider [.«停止使用淘宝平台»] { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] },
    express .provider .possibility .user [.«不能正常注册或使用»]
      { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] }]

-- 创建 · 按提示填写且已阅读并同意且完成全部注册程序时，用户可取得账户、成为淘宝用户
def paragraph_7035 : Clause :=
  clause 7035 "@7035" "5cb7f7db6893eb62" [
    express .user .permission .provider [.«取得账户», .«成为淘宝用户»]
      { required := [.«按提示填写», .«已阅读并同意», .«完成全部注册程序»] }]

-- 单号 · 用户不得持有多个淘宝平台账户
def paragraph_7288 : Clause :=
  clause 7288 "@7288" "35eaf0285d833d05" [
    express .user .ban .provider [.«持有多个淘宝平台账户»],
    express .provider .power .user [.«暂停或关闭账户», .«取消订单», .«拒绝服务»]
      { alternatives := [.«证据证明不当注册或多号不当使用», .«依规则判断不当注册或多号不当使用»] },
    express .user .liability .provider [.«赔偿平台及相关方损失»]
      { required := [.«不当注册或不当使用多号», .«造成相关损失»] }]
    (needs := ["淘宝平台规则"])

-- 登录 · 已设定密码且依页面使用用户名邮箱手机号或第三方账号时，用户可登录淘宝平台
def paragraph_7788 : Clause :=
  clause 7788 "@7788" "e364e079e82995aa" [
    express .user .permission .provider [.«登录淘宝平台»]
      { required := [.«已设定密码», .«依页面使用用户名邮箱手机号或第三方账号»] }]

-- 本人 · 用户不得让他人使用本人账号
def paragraph_8119 : Clause :=
  clause 8119 "@8119" "03a16a0bd40715ad" [
    express .user .ban .provider [.«让他人使用本人账号»],
    express .user .effect .provider [.«第三方使用或取信息授权无效»]
      { required := [.«直接或间接授权»],
        excluded := [.«平台同意»] },
    express .provider .power .user [.«拒绝相应服务», .«终止协议»]
      { required := [.«依规则程序标准判断», .«账户使用可能危及账户或平台信息安全»] }]
    (needs := ["淘宝平台规则"])

-- 转让 · 符合转让流程，法律明文允许或司法裁定或淘宝同意时，用户可转让账户
def paragraph_8851 : Clause :=
  clause 8851 "@8851" "e80bbfb1d76df8e9" [
    express .user .permission .provider [.«转让账户»]
      { required := [.«符合转让流程»],
        alternatives := [.«法律明文允许», .«司法裁定», .«淘宝同意»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«符合转让流程»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«法律明文允许», .«司法裁定», .«淘宝同意»] },
    express .user .effect .provider [.«权利义务随账户转移»] { required := [.«已完成转让»] },
    express .provider .power .user [.«追究违约责任»] { required := [.«违规转让»] },
    express .user .liability .provider [.«承担违规转让责任与后果»]
      { required := [.«违规转让»] }]
    (needs := ["淘宝平台账户转让流程"])

-- 实名 · 法规依据或业务需要时，平台有权要求实名
def paragraph_9545 : Clause :=
  clause 9545 "@9545" "2aff085a47a1b3e1" [
    express .provider .power .user [.«要求实名»] { alternatives := [.«法规依据», .«业务需要»] }]

-- 闲置 · 两项条件可停用，服务终止按实际停用后果读
def paragraph_9767 : Clause :=
  clause 9767 "@9767" "c0e015f087a5b433" [
    express .provider .power .user [.«停用账户»] { required := [.«连续六个月未登录淘宝及约定关联平台», .«无活跃业务»] },
    express .provider .effect .user [.«相应服务终止»] { required := [.«实际停用账户»] }]

-- 跨站时间 · 连续六个月未登录淘宝及约定关联平台时，平台对应的效果为满足回收的时间条件
def paragraph_9881 : Clause :=
  clause 9881 "3.2.(I)" "f33cc3dc5b25fc60" [
    express .provider .effect .user [.«满足回收的时间条件»]
      { required := [.«连续六个月未登录淘宝及约定关联平台»] }] (sources := [9767])

-- 业务 · 无活跃业务时，平台对应的效果为满足回收的业务条件
def paragraph_10007 : Clause :=
  clause 10007 "3.2.(II)" "805c879ac7dbe0d6" [
    express .provider .effect .user [.«满足回收的业务条件»] { required := [.«无活跃业务»] }] (sources := [9767])

-- 真实 · 使用境外服务时，用户应按指引提供准确完整资料、保持真实有效
def paragraph_10137 : Clause :=
  clause 10137 "@10137" "4178a8053713d06d" [
    express .user .duty .provider [.«按指引提供准确完整资料», .«保持真实有效»] { required := [.«使用境外服务»] }]

-- 用户名 · 用户不得违反法规或规则的用户名
def paragraph_10605 : Clause :=
  clause 10605 "@10605" "3ccc00cde702b52e" [
    express .user .ban .provider [.«违反法规或规则的用户名»],
    express .provider .power .user [.«停用用户名»] { required := [.«用户名违规»] },
    express .provider .effect .user [.«保留邮箱手机号登录与服务使用»]
      { required := [.«用户名已停用»] }]
    (needs := ["淘宝平台规则"])

-- 更新 · 用户应及时更新资料
def paragraph_10979 : Clause :=
  clause 10979 "@10979" "8cc99681ab46ba0c" [
    express .user .duty .provider [.«及时更新资料»],
    express .provider .duty .user [.«不时依法核验»] { required := [.«法定明确核验要求»] },
    express .user .duty .provider [.«配合并提供最新真实完整有效信息»] { required := [.«法定明确核验要求»] }]

-- 信息问题 · 依最新资料联系失败或未按要求及时提供资料或资料明显虚假或有权机关认定资料无效时，用户承担的责任为承担因此产生的全部损失与不利后果
def paragraph_11370 : Clause :=
  clause 11370 "@11370" "76128ad636d6f81f" [
    express .user .liability .provider [.«承担因此产生的全部损失与不利后果»]
      { alternatives := [.«依最新资料联系失败», .«未按要求及时提供资料», .«资料明显虚假», .«有权机关认定资料无效»] },
    express .provider .power .user [.«通知补充更正», .«要求重新验证», .«中止或终止部分或全部服务»]
      { alternatives := [.«依最新资料联系失败», .«未按要求及时提供资料», .«资料明显虚假», .«有权机关认定资料无效»] },
    express .provider .disclaimer .user [.«资料问题处置责任»] { required := [.«因资料问题相应处置»] }]

-- 保管 · 用户应自行设置保管账号
def paragraph_12012 : Clause :=
  clause 12012 "@12012" "0fa0476b5761b44f" [
    express .user .duty .provider [.«自行设置保管账号»],
    express .provider .ban .user [.«索要密码»],
    express .user .advice .provider [.«妥善保管并按步骤退出»]]

-- 侵害 · 主动披露账户致损或第三人行为致账号损失时，平台声明免于承担自行披露或第三人行为损失
def paragraph_12325 : Clause :=
  clause 12325 "@12325" "5ae6dd15a441ebfa" [
    express .provider .disclaimer .user [.«自行披露或第三人行为损失»]
      { alternatives := [.«主动披露账户致损», .«第三人行为致账号损失»] },
    express .user .duty .external [.«经司法或行政途径向侵权人主张»]
      { alternatives := [.«主动披露账户致损», .«第三人行为致账号损失»] }]

-- 操作责任 · 排除淘宝有过错时，用户承担的责任为自负账户下一切操作后果
def paragraph_12614 : Clause :=
  clause 12614 "@12614" "034d0da4c469017b" [
    express .user .liability .provider [.«自负账户下一切操作后果»] { excluded := [.«淘宝有过错»] }]

-- 告警 · 知悉未授权登录或知悉其他账号风险时，用户被建议立即通知并授权向支付与相关阿里平台共享
def paragraph_12925 : Clause :=
  clause 12925 "@12925" "3903af85370af1e7" [
    express .user .advice .provider [.«立即通知并授权向支付与相关阿里平台共享»]
      { alternatives := [.«知悉未授权登录», .«知悉其他账号风险»] },
    express .provider .effect .user [.«处理需合理期间»] { required := [.«接到风险请求»] },
    express .provider .possibility .user [.«无法避免后果或扩大»] { required := [.«接到风险请求»] },
    express .provider .disclaimer .user [.«相应不利后果»]
      { required := [.«接到风险请求»],
        excluded := [.«淘宝依法有过错»] }]

-- 服务 · 用户可浏览收藏购买评价、使用争议解决及信息交流
def paragraph_13674 : Clause :=
  clause 13674 "@13674" "531b40399d2ebd37" [
    express .user .permission .provider [.«浏览收藏购买评价», .«使用争议解决及信息交流»]]

-- 收藏 · 访问时，平台对应的效果为提供排序搜索筛选等
def paragraph_14087 : Clause :=
  clause 14087 "@14087" "e4b08f6b9081a6b4" [
    express .provider .effect .user [.«提供排序搜索筛选等»] { required := [.«访问»] },
    express .user .permission .provider [.«收藏加购和关注»] { required := [.«感兴趣»] }]

-- 复核 · 下单时，用户被建议核对商品服务与收货联系信息
def paragraph_14480 : Clause :=
  clause 14480 "@14480" "747c6224ed889642" [
    express .user .advice .provider [.«核对商品服务与收货联系信息»] { required := [.«下单»] },
    express .user .liability .provider [.«承担收货人行为及意思表示后果»] { excluded := [.«本人为收货人»] }]

-- 消费需求 · 购买时，用户应基于真实消费需求
def paragraph_15018 : Clause :=
  clause 15018 "@15018" "1bcfe194e7f1f5fb" [
    express .user .duty .provider [.«基于真实消费需求»] { required := [.«购买»] },
    express .user .ban .provider [.«恶意购买维权或扰乱交易秩序»],
    express .provider .power .user [.«关闭相关订单或采取其他措施»] { required := [.«发现前述扰序情形»] }]

-- 拍卖 · 平台可能一口价或竞价交易
def paragraph_15437 : Clause :=
  clause 15437 "@15437" "427476527257b2d7" [
    express .provider .possibility .user [.«一口价或竞价交易»],
    express .provider .effect .user [.«只提供市场不属拍卖人»] { required := [.«竞价交易»] }]

-- 评价 · 已从其他用户购买时，用户可评价所购商品服务
def paragraph_15768 : Clause :=
  clause 15768 "@15768" "99cc73e0d106d670" [
    express .user .permission .provider [.«评价所购商品服务»] { required := [.«已从其他用户购买»] },
    express .provider .effect .user [.«评价公开»] { required := [.«发布评价»] },
    express .user .permission .provider [.«匿名评价»] { required := [.«不愿暴露身份»] }]

-- 评价规范 · 发布评价时，用户应合法客观真实相关并遵守平台规则
def paragraph_16078 : Clause :=
  clause 16078 "@16078" "71eddb828ad515e5" [
    express .user .duty .provider [.«合法客观真实相关并遵守平台规则»] { required := [.«发布评价»] },
    express .user .ban .provider [.«发布所列违法低俗广告或禁止信息», .«不当助长信用», .«利用评价威胁敲诈»],
    express .provider .power .user [.«按规则处置»] { required := [.«评价违规»] }] (needs := ["淘宝平台规则"])

-- 途径 · 与另一用户交易纠纷的双方均可选
def paragraph_16866 : Clause :=
  clause 16866 "@16866" "85a10f48ec6cc450" [] (reason := "与另一用户交易纠纷的双方均可选")

-- 协商 · 与其他用户交易争议时，相关主体可相互协商
def paragraph_17080 : Clause :=
  clause 17080 "4.3.(I)" "829f4704053b6133" [
    express .group .permission .otherUser [.«相互协商»]
      { required := [.«与其他用户交易争议»] }] (sources := [16866])

-- 调处 · 与其他用户交易争议时，相关主体可申请平台调处
def paragraph_17113 : Clause :=
  clause 17113 "4.3.(II)" "f21d7f2f17853127" [
    express .group .permission .provider [.«申请平台调处»]
      { required := [.«与其他用户交易争议»] }] (sources := [16866])

-- 调解 · 与其他用户交易争议时，相关主体可申请消协等依法设立组织调解
def paragraph_17175 : Clause :=
  clause 17175 "4.3.(III)" "475e222adc8863fd" [
    express .group .permission .external [.«申请消协等依法设立组织调解»]
      { required := [.«与其他用户交易争议»] }] (sources := [16866])

-- 投诉 · 与其他用户交易争议时，相关主体可向主管部门投诉
def paragraph_17313 : Clause :=
  clause 17313 "4.3.(IV)" "f14eb2dacd5edc6d" [
    express .group .permission .authority [.«向主管部门投诉»]
      { required := [.«与其他用户交易争议»] }] (sources := [16866])

-- 仲裁 · 与其他用户交易争议且有相应仲裁协议时，相关主体可依仲裁协议申请仲裁
def paragraph_17380 : Clause :=
  clause 17380 "4.3.(V)" "57c7ea04d1b5568a" [
    express .group .permission .external [.«依仲裁协议申请仲裁»]
      { required := [.«与其他用户交易争议», .«有相应仲裁协议»] }] (sources := [16866])
    (needs := ["与相对方的仲裁协议"])

-- 诉讼 · 与其他用户交易争议时，相关主体可向有管辖权法院起诉
def paragraph_17526 : Clause :=
  clause 17526 "4.3.(VI)" "1bcb8801db0613da" [
    express .group .permission .authority [.«向有管辖权法院起诉»]
      { required := [.«与其他用户交易争议»] }] (sources := [16866])

-- 调处决定 · 依规则使用调处时，用户对应的效果为接受并愿履行依规则按已知事实作出的调处决定
def paragraph_17576 : Clause :=
  clause 17576 "@17576" "d7408cdd85bb5f0e" [
    express .user .effect .provider [.«接受并愿履行依规则按已知事实作出的调处决定»] { required := [.«依规则使用调处»] },
    express .user .permission .provider [.«选择第三至六项其他途径并暂停调处»]
      { required := [.«调处决定前», .«依规则使用调处»] }]
    (needs := ["淘宝平台规则"])

-- 继续履行 · 已作调处决定且对调处决定不满时，用户可另选外部争议途径
def paragraph_18521 : Clause :=
  clause 18521 "@18521" "8bd488790ab91702" [
    express .user .permission .provider [.«另选外部争议途径»] { required := [.«已作调处决定», .«对调处决定不满»] },
    express .user .duty .provider [.«履行调处决定»]
      { required := [.«已作调处决定», .«对调处决定不满»],
        excluded := [.«外部途径已获终局决定»] }] (sources := [17576])

-- 互动 · 用户可经指定功能发布与互动
def paragraph_18873 : Clause :=
  clause 18873 "@18873" "25cce9a7f3a33e37" [
    express .user .permission .provider [.«经指定功能发布与互动»],
    express .user .duty .provider [.«确保已发信息符合协议法规»] { required := [.«发布信息»] }]

-- 贸易 · 通过平台取得商品服务软件或技术时，用户应遵守进出口管制贸易限制及制裁
def paragraph_19430 : Clause :=
  clause 19430 "@19430" "a15db224b95699a1" [
    express .user .duty .provider [.«遵守进出口管制贸易限制及制裁»] { required := [.«通过平台取得商品服务软件或技术»] },
    express .provider .power .user [.«关闭订单或处置账号等»] { required := [.«发现违反贸易承诺»] }]

-- 费用 · 排除明示收费项目时，平台对应的效果为现阶段免收费
def paragraph_20023 : Clause :=
  clause 20023 "@20023" "b7e28913bb166f1c" [
    express .provider .effect .user [.«现阶段免收费»] { excluded := [.«明示收费项目»] },
    express .provider .duty .user [.«依法提前合理通知»] { required := [.«拟收合理费用»] }] (needs := ["第8条"])

-- 保障 · 平台应履行法定基础保障
def paragraph_20489 : Clause :=
  clause 20489 "@20489" "30f2066d48e9a699" [
    express .provider .duty .user [.«履行法定基础保障»]]

-- 不可抗力 · 出现履行障碍瑕疵延期或变更且不可抗力所致时，平台声明免于承担相应履约违约责任
def paragraph_20795 : Clause :=
  clause 20795 "4.7.(I)" "0ef32847c10fcbce" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«不可抗力所致»] }] (sources := [20489])

-- 第三人 · 出现履行障碍瑕疵延期或变更且公共服务或第三方所致时，平台声明免于承担相应履约违约责任
def paragraph_20909 : Clause :=
  clause 20909 "4.7.(II)" "834d6701359e4a5b" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«公共服务或第三方所致»] }] (sources := [20489])

-- 维护 · 出现履行障碍瑕疵延期或变更且系统维护故障或数据安全等所致且已尽善意管理义务时，平台声明免于承担相应履约违约责任
def paragraph_21042 : Clause :=
  clause 21042 "4.7.(III)" "a5f15c9a836b1111" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«系统维护故障或数据安全等所致», .«已尽善意管理义务»] }] (sources := [20489])

-- 信息 · 平台尽力依法建立审查监测保障权益
def paragraph_21276 : Clause :=
  clause 21276 "@21276" "2f3b7d84eca9810e" [
    express .provider .effort .user [.«依法建立审查监测保障权益»],
    express .provider .effect .user [.«难以逐件审查信息与实物»],
    express .user .advice .provider [.«谨慎决定»]]

-- 调处免责 · 调处人员作出决定，排除故意或重大过失时，第三方声明免于承担调处决定责任
def paragraph_22074 : Clause :=
  clause 22074 "@22074" "ac21f430094f5a62" [
    express .external .disclaimer .user [.«调处决定责任»]
      { required := [.«调处人员作出决定»],
        excluded := [.«故意», .«重大过失»] }]

-- 处理 · 使用境外服务时，平台可依政策收集存储使用披露保护个人信息
def paragraph_22620 : Clause :=
  clause 22620 "@22620" "a0b4aae32840e1e1" [
    express .provider .permission .user [.«依政策收集存储使用披露保护个人信息»] { required := [.«使用境外服务»] },
    express .user .advice .provider [.«阅读全部隐私政策»]] (needs := ["境外淘宝平台隐私政策"])

-- 合法性 · 发布信息时，用户对应的效果为保证信息权源合规及行为合法
def paragraph_23186 : Clause :=
  clause 23186 "@23186" "63db9afc364460e5" [
    express .user .effect .provider [.«保证信息权源合规及行为合法»] { required := [.«发布信息»] },
    express .user .duty .provider [.«管理已发布信息»] { required := [.«发布信息»] },
    express .user .duty .provider [.«立即移除违规信息»] { required := [.«发布违反法规或协议的信息»] },
    express .provider .power .user [.«移除或屏蔽已发信息»] { required := [.«未按约履行发布管理要求»] }]

-- 禁止信息 · 下列禁令限用户发布内容
def paragraph_23787 : Clause :=
  clause 23787 "@23787" "16338e16ed13e270" [] (reason := "下列禁令限用户发布内容")

-- 误导 · 用户不得发布虚假误导或欺骗信息
def paragraph_23902 : Clause :=
  clause 23902 "5.2.(I)" "ccfbd8772f9d66f1" [
    express .user .ban .provider [.«发布虚假误导或欺骗信息»]] (sources := [23787])

-- 歧视 · 用户不得发布歧视或鼓励歧视信息
def paragraph_23941 : Clause :=
  clause 23941 "5.2.(II)" "8031ed33494a8e6d" [
    express .user .ban .provider [.«发布歧视或鼓励歧视信息»]] (sources := [23787])

-- 违法内容 · 用户不得散布淫秽赌博暴力恐怖等或教唆犯罪
def paragraph_24064 : Clause :=
  clause 24064 "5.2.(III)" "8bb64537b05ceb66" [
    express .user .ban .provider [.«散布淫秽赌博暴力恐怖等或教唆犯罪»]] (sources := [23787])

-- 侵权 · 用户不得侮辱诽谤或侵害名誉隐私肖像知识产权等
def paragraph_24165 : Clause :=
  clause 24165 "5.2.(IV)" "e87552a665baefbe" [
    express .user .ban .provider [.«侮辱诽谤或侵害名誉隐私肖像知识产权等»]] (sources := [23787])

-- 恐吓 · 用户不得暴力恐吓威胁他人
def paragraph_24347 : Clause :=
  clause 24347 "5.2.(V)" "58d938b1832358ea" [
    express .user .ban .provider [.«暴力恐吓威胁他人»]] (sources := [23787])

-- 未成年 · 用户不得发布可能诱导未成年危险模仿不良习惯或损害其权益健康的信息
def paragraph_24396 : Clause :=
  clause 24396 "5.2.(VI)" "e99814723811daf9" [
    express .user .ban .provider [.«发布可能诱导未成年危险模仿不良习惯或损害其权益健康的信息»]] (sources := [23787])

-- 隐私 · 用户不得侵犯隐私或发布未授权拍摄侵权影像
def paragraph_24600 : Clause :=
  clause 24600 "5.2.(VII)" "cda658631e5dcdc8" [
    express .user .ban .provider [.«侵犯隐私或发布未授权拍摄侵权影像»]] (sources := [23787])

-- 营销 · 用户不得发布过度营销或垃圾信息
def paragraph_24756 : Clause :=
  clause 24756 "5.2.(VIII)" "68e826cd6cfba0f5" [
    express .user .ban .provider [.«发布过度营销或垃圾信息»]] (sources := [23787])

-- 审查 · 用户不得发布无意义或故意以字符规避审查的信息
def paragraph_24817 : Clause :=
  clause 24817 "5.2.(IX)" "39de1b28d1e57e4f" [
    express .user .ban .provider [.«发布无意义或故意以字符规避审查的信息»]] (sources := [23787])

-- 标题 · 用户不得发布夸张且与内容严重不符标题
def paragraph_24926 : Clause :=
  clause 24926 "5.2.(X)" "38f2d69cf9f4fa28" [
    express .user .ban .provider [.«发布夸张且与内容严重不符标题»]] (sources := [23787])

-- 炒作 · 用户不得炒作绯闻丑闻不当行为等
def paragraph_25014 : Clause :=
  clause 25014 "5.2.(XI)" "ff567f8e439c7e3f" [
    express .user .ban .provider [.«炒作绯闻丑闻不当行为等»]] (sources := [23787])

-- 灾害 · 用户不得不当评论灾害重大事故
def paragraph_25098 : Clause :=
  clause 25098 "5.2.(XII)" "904f57349ef2769b" [
    express .user .ban .provider [.«不当评论灾害重大事故»]] (sources := [23787])

-- 低俗 · 用户不得宣扬粗俗媚俗拜金炫富等
def paragraph_25184 : Clause :=
  clause 25184 "5.2.(XIII)" "f615571cc7007bad" [
    express .user .ban .provider [.«宣扬粗俗媚俗拜金炫富等»]] (sources := [23787])

-- 危险 · 用户不得发布恐怖血腥高度危险或有害内容、鼓励诱导可能伤亡的危险或违法活动
def paragraph_25315 : Clause :=
  clause 25315 "5.2.(XIV)" "da418b31bcde9765" [
    express .user .ban .provider [.«发布恐怖血腥高度危险或有害内容», .«鼓励诱导可能伤亡的危险或违法活动»]] (sources := [23787])

-- 冒名 · 用户不得冒名传播或恶意用账号造成混淆
def paragraph_25807 : Clause :=
  clause 25807 "5.2.(XV)" "ee4d1f22c66c5b3d" [
    express .user .ban .provider [.«冒名传播或恶意用账号造成混淆»]] (sources := [23787])

-- 系统 · 用户不得发布危害系统或秘密未授权获取数据的程序
def paragraph_25998 : Clause :=
  clause 25998 "5.2.(XVI)" "ec9323ecee2e2c08" [
    express .user .ban .provider [.«发布危害系统或秘密未授权获取数据的程序»]] (sources := [23787])

-- 其他 · 用户不得发布其他危害网络生态或法令禁止内容
def paragraph_26280 : Clause :=
  clause 26280 "5.2.(XVII)" "87e873e658d68f57" [
    express .user .ban .provider [.«发布其他危害网络生态或法令禁止内容»]] (sources := [23787])

-- 信息许可 · 非个人信息且提供发布或服务中形成时，用户对应的效果为信息权利不因上传发布转移
def paragraph_26391 : Clause :=
  clause 26391 "@26391" "7e16180ba53ce7e4" [
    express .user .effect .provider [.«信息权利不因上传发布转移»] { required := [.«非个人信息», .«提供发布或服务中形成»] },
    express .group .permission .user [.«全球免费非独占储存使用复制», .«修改编辑发布展示翻译分发改编», .«以新旧技术并入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«非个人信息», .«提供发布或服务中形成», .«法律允许»],
        excluded := [.«另有说明»] }]

-- 举报 · 发现违法违规有害信息等时，用户可经列明渠道投诉举报
def paragraph_27354 : Clause :=
  clause 27354 "@27354" "73959ebb619e451d" [
    express .user .permission .provider [.«经列明渠道投诉举报»] { required := [.«发现违法违规有害信息等»] },
    express .provider .duty .user [.«依法及时处理»] { required := [.«收到投诉举报»] }]

-- 违约 · 以下两种视为违约
def paragraph_27962 : Clause :=
  clause 27962 "@27962" "8edf11440e0e77ba" [] (reason := "以下两种视为违约")

-- 违法 · 使用服务违反适用法时，用户对应的效果为视为违约
def paragraph_27999 : Clause :=
  clause 27999 "6.1.(I)" "3710486713305438" [
    express .user .effect .provider [.«视为违约»] { required := [.«使用服务违反适用法»] }] (sources := [27962])

-- 违约 · 原文引用2.2，补充协议实际标题在2.3
def paragraph_28075 : Clause :=
  clause 28075 "6.1.(II)" "5fc1044a0d6dc960" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反本协议», .«违反补充协议»] }] (sources := [27962])
    (needs := ["正文所称第2_2条", "补充协议"])

-- 异常认定 · 英文用或连接，任一满足可排除本项后果
def paragraph_28178 : Clause :=
  clause 28178 "@28178" "bafec60786f50934" [
    express .provider .power .user [.«依规则约定认定程序标准», .«比对用户与群体数据认定违约»],
    express .user .duty .provider [.«充分举证或合理解释»] { required := [.«用户数据异常»] },
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证», .«合理解释»] }]
    (needs := ["淘宝平台规则"])

-- 发布处置 · 平台提供发布的信息构成违约时，平台有权依规则立即删除或屏蔽相关信息
def paragraph_28756 : Clause :=
  clause 28756 "@28756" "1716e9cb90a75700" [
    express .provider .power .user [.«依规则立即删除或屏蔽相关信息»]
      { required := [.«平台提供发布的信息构成违约»] }]
    (needs := ["淘宝平台规则"])

-- 行为 · 行为构成违约，平台内实施或站外影响平台及用户时，平台有权扣分、中止部分或全部服务、主张违约金
def paragraph_28953 : Clause :=
  clause 28953 "@28953" "41d2c8e5ab4e3372" [
    express .provider .power .user [.«扣分», .«中止部分或全部服务», .«主张违约金»]
      { required := [.«行为构成违约»],
        alternatives := [.«平台内实施», .«站外影响平台及用户»] },
    express .provider .power .user [.«关闭账户», .«终止提供服务»]
      { required := [.«构成重大违约»] }]
    (needs := ["淘宝平台规则"])

-- 支付 · 发生违约，欺诈或售假或盗用账号等特定情形时，平台应按风险程度指示停收停付等
def paragraph_29448 : Clause :=
  clause 29448 "@29448" "fb7a3dc1f753a876" [
    express .provider .duty .external [.«按风险程度指示停收停付等»]
      { required := [.«发生违约»],
        alternatives := [.«欺诈», .«售假», .«盗用账号等特定情形»] },
    express .provider .duty .external [.«按风险程度指示停收停付等»]
      { alternatives := [.«危及他人交易安全风险», .«危及他人账户安全风险»] }]

-- 公示 · 已采取违约措施时，平台有权公示违约处理措施
def paragraph_29955 : Clause :=
  clause 29955 "@29955" "5c5ea875c52f80b8" [
    express .provider .power .user [.«公示违约处理措施»] { required := [.«已采取违约措施»] },
    express .provider .power .user [.«公示其他违法信息»] { required := [.«行政或司法机关生效文书确认违法»] }]

-- 赔偿 · 用户行为给淘宝关联方或支付方致损时，用户应赔偿直接商誉和间接损失
def paragraph_30265 : Clause :=
  clause 30265 "@30265" "3165bb693d5f2abd" [
    express .user .duty .group [.«赔偿直接商誉和间接损失»] { required := [.«用户行为给淘宝关联方或支付方致损»] }]

-- 追索 · 用户行为致第三人向相关主体索赔且相关主体已向第三人履行时，相关主体有权追偿全部损失
def paragraph_30557 : Clause :=
  clause 30557 "@30557" "29d9ec6fb64e9f3f" [
    express .group .power .user [.«追偿全部损失»] { required := [.«用户行为致第三人向相关主体索赔», .«相关主体已向第三人履行»] }]

-- 划扣 · 英文将公益写作行使目的
def paragraph_30851 : Clause :=
  clause 30851 "@30851" "45d0538a454ccce6" [
    express .group .power .external [.«指示支付机构划扣相应款项»]
      { required := [.«为保护社会公共利益»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定»] },
    express .provider .permission .user [.«代付相应款项»] { required := [.«符合本项支付条件», .«余额或保证金不足»] },
    express .user .duty .provider [.«返还垫款并赔偿平台全部损失»] { required := [.«平台已垫付»] }]

-- 赔偿抵减 · 应支付所述赔偿时，平台有权指示支付机构划扣赔偿款
def paragraph_31522 : Clause :=
  clause 31522 "@31522" "84d26a82f3d0b4c8" [
    express .provider .power .external [.«指示支付机构划扣赔偿款»] { required := [.«应支付所述赔偿»] },
    express .group .power .user [.«抵减其他协议权益», .«继续追偿»]
      { required := [.«应支付所述赔偿», .«支付账户余额不足»] }]
    (needs := ["其他协议"])

-- 贿赂 · 向平台或关联方雇员顾问等提供明显超出正常洽谈利益时，用户对应的效果为视为商业贿赂
def paragraph_32092 : Clause :=
  clause 32092 "@32092" "5fa2a9ab311cdefc" [
    express .user .effect .provider [.«视为商业贿赂»] { required := [.«向平台或关联方雇员顾问等提供明显超出正常洽谈利益»] },
    express .provider .power .user [.«立即终止全部合作», .«依经济及商誉损失计收违约金或赔偿金»]
      { required := [.«向平台或关联方雇员顾问等提供明显超出正常洽谈利益»] }]

-- 关联处置 · 因重大违约淘宝已终止本协议且保护平台秩序和消费者权益时，相关主体有权中止或终止其他协议合作
def paragraph_32687 : Clause :=
  clause 32687 "@32687" "49a097c69f2d2816" [
    express .group .power .user [.«中止或终止其他协议合作»]
      { required := [.«因重大违约淘宝已终止本协议», .«保护平台秩序和消费者权益»] },
    express .group .duty .user [.«依第八条通知»] { required := [.«已采取关联处理»] }] (needs := ["其他合作协议"])

-- 被关联 · 相关协议明确关联约定且收到指令且维护平台秩序时，平台有权中止或终止本协议
def paragraph_33082 : Clause :=
  clause 33082 "@33082" "f9104c6635bb0111" [
    express .provider .power .user [.«中止或终止本协议»]
      { required := [.«相关协议明确关联约定», .«收到指令», .«维护平台秩序»] },
    express .provider .duty .user [.«依第八条通知»]
      { required := [.«依外部指令进行关联处理»] }]
    (needs := ["其他关联协议"])

-- 修改 · 依法律变化及秩序权益维护需要时，平台有权修改本协议及补充协议
def paragraph_33579 : Clause :=
  clause 33579 "@33579" "50afeb7733f17f12" [
    express .provider .power .user [.«修改本协议及补充协议»] { required := [.«依法律变化及秩序权益维护需要»] },
    express .provider .duty .user [.«依法依第八条通知»] { required := [.«变更协议或补充协议»] }]

-- 意见 · 不同意变更且变更生效前时，用户可向淘宝反馈意见
def paragraph_34007 : Clause :=
  clause 34007 "@34007" "dd0c1a409510253f" [
    express .user .permission .provider [.«向淘宝反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .duty .user [.«适当调整»] { required := [.«已采纳意见»] }]

-- 生效拒绝 · 英文另保留以是否异议和是否停用划界两种读法
def paragraph_34215 : Clause :=
  clause 34215 "@34215" "cb46befe8dac06cb" [
    express .user .duty .provider [.«自生效日停用»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»]
      { required := [.«变更已生效», .«仍不同意变更», .«已依约停止使用»] } (reading := .unlessStopped),
    express .user .effect .provider [.«视为同意变更»]
      { required := [.«变更已生效»],
        excluded := [.«已依约停止使用»] } (reading := .unlessStopped),
    express .user .effect .provider [.«变更对本人不生效»]
      { required := [.«变更已生效», .«仍不同意变更»] } (reading := .unlessObjecting),
    express .user .effect .provider [.«视为同意变更»]
      { required := [.«变更已生效»],
        excluded := [.«仍不同意变更»] } (reading := .unlessObjecting)]

-- 真实联系 · 注册时，用户应提供真实有效联系方式
def paragraph_34539 : Clause :=
  clause 34539 "@34539" "231f82dbdb36f6a4" [
    express .user .duty .provider [.«提供真实有效联系方式»] { required := [.«注册»] },
    express .user .duty .provider [.«及时更新»] { required := [.«联系方式变化»] }]

-- 账号渠道 · 平台对应的效果为账号及子账号接收平台系统旺旺消息属有效渠道
def paragraph_34953 : Clause :=
  clause 34953 "@34953" "cd486535ce924976" [
    express .provider .effect .user [.«账号及子账号接收平台系统旺旺消息属有效渠道»]]

-- 通知 · 平台应采用所列一种或多种方式通知
def paragraph_35206 : Clause :=
  clause 35206 "@35206" "44597df1d6e6e786" [
    express .provider .duty .user [.«采用所列一种或多种方式通知»],
    express .user .advice .provider [.«及时关注»]]

-- 商业信息 · 用户可能通过注册手机或邮箱收到商业信息
def paragraph_35430 : Clause :=
  clause 35430 "@35430" "96a528633767465f" [
    express .user .possibility .provider [.«通过注册手机或邮箱收到商业信息»],
    express .user .permission .provider [.«经平台功能退订»] { required := [.«不愿接收»] }]

-- 送达 · 依约电子书面通知且发送成功时，平台对应的效果为视为平台通知送达
def paragraph_35789 : Clause :=
  clause 35789 "@35789" "9af07c6e13a32328" [
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«依约电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«邮寄至提供地址», .«寄出后第五自然日»] }]

-- 司法文书 · 仅约定效力
def paragraph_36276 : Clause :=
  clause 36276 "@36276" "d176d834be28615e" [
    express .authority .permission .provider [.«向指定电子或邮寄地址送达文书»] { required := [.«平台交易争议»] },
    express .user .effect .provider [.«视为司法文书送达»] { required := [.«平台交易争议», .«司法机关发往指定联系信息»] },
    express .provider .effect .user [.«电子地址按注册更新信息及旺旺账号邮寄按法定或所给地址»]]

-- 送达时间 · 平台交易争议时，有权机关可一种或多种渠道送达
def paragraph_37155 : Clause :=
  clause 37155 "@37155" "73ab8cef2a77f7db" [
    express .authority .permission .provider [.«一种或多种渠道送达»] { required := [.«平台交易争议»] },
    express .user .effect .provider [.«以最先送达为准»] { required := [.«多渠道送达»] }] (sources := [36276])

-- 阶段 · 平台交易争议时，用户对应的效果为送达安排及各司法阶段
def paragraph_37363 : Clause :=
  clause 37363 "@37363" "a794c288258eff44" [
    express .user .effect .provider [.«送达安排及各司法阶段»]
      { required := [.«平台交易争议»] }] (sources := [36276])

-- 更新后果 · 用户应确保联系信息准确有效最新
def paragraph_37613 : Clause :=
  clause 37613 "@37613" "01312120fbc421aa" [
    express .user .duty .provider [.«确保联系信息准确有效最新»],
    express .user .liability .provider [.«承担送达障碍或延误后果»]
      { required := [.«送达受阻或延误»],
        alternatives := [.«因资料不准», .«因未及时更新»] }]

-- 用户终止 · 下列三路各自成立
def paragraph_38004 : Clause :=
  clause 38004 "@38004" "5272ebbaf0fa60a6" [] (reason := "下列三路各自成立")

-- 注销 · 满足公示注销条件且依页面注销账户时，用户有权终止协议
def paragraph_38076 : Clause :=
  clause 38076 "9.1.(I)" "f914d8d76415aa4d" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示注销条件», .«依页面注销账户»] }] (sources := [38004])
    (needs := ["淘宝应用注销条件"])

-- 拒绝 · 变更生效前且停止使用且明示拒绝变更时，用户有权终止协议
def paragraph_38402 : Clause :=
  clause 38402 "9.1.(II)" "d5a2bf073b15b865" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [38004])

-- 不继续 · 明示不再使用且满足平台终止条件时，用户有权终止协议
def paragraph_38547 : Clause :=
  clause 38547 "9.1.(III)" "da27ef4f736842bd" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不再使用», .«满足平台终止条件»] }] (sources := [38004])
    (needs := ["平台终止条件"])

-- 平台终止 · 以下均需依第八条通知
def paragraph_38706 : Clause :=
  clause 38706 "@38706" "63bccecb7f258fb5" [] (reason := "以下均需依第八条通知")

-- 违约 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_38837 : Clause :=
  clause 38837 "9.1.(I)@38837" "d49086e256ea66c4" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [38706])

-- 关闭 · 依规则已关闭账户，盗用账号或发布禁止信息或骗取财物或售假或扰乱市场或不当牟利时，平台有权通知终止协议
def paragraph_38922 : Clause :=
  clause 38922 "9.1.(II)@38922" "0ecd0efa16df39c6" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依规则已关闭账户»],
        alternatives := [.«盗用账号», .«发布禁止信息», .«骗取财物», .«售假», .«扰乱市场», .«不当牟利»] }] (sources := [38706])
    (needs := ["淘宝平台规则"])

-- 重复严重 · 依规则已关闭账户且多次且严重违反其他平台规则时，平台有权通知终止协议
def paragraph_39224 : Clause :=
  clause 39224 "9.1.(III)@39224" "27a64784fddfe72e" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依规则已关闭账户», .«多次且严重违反其他平台规则»] }] (sources := [38706])
    (needs := ["淘宝平台规则"])

-- 收回 · 停用和收回是否同义未另定
def paragraph_39405 : Clause :=
  clause 39405 "9.1.(IV)" "cdfea882b155fe30" [
    express .provider .power .user [.«通知终止协议»] { required := [.«依协议实际回收账户»] }] (sources := [38706])

-- 跨平台 · 支付宝或阿里平台内，欺诈或发布或销售假冒伪劣侵权商品或侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_39485 : Clause :=
  clause 39485 "9.1.(V)" "c238181e07c38654" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«支付宝或阿里平台内»],
        alternatives := [.«欺诈», .«发布或销售假冒伪劣侵权商品», .«侵害他人合法权益», .«其他严重违法违约»] }] (sources := [38706])

-- 其他 · 其他应当终止服务情况时，平台有权通知终止协议
def paragraph_39737 : Clause :=
  clause 39737 "9.1.(VI)" "75475685b6c707ea" [
    express .provider .power .user [.«通知终止协议»] { required := [.«其他应当终止服务情况»] }] (sources := [38706])

-- 披露 · 协议终止，排除法律另有明确规定时，平台无须向用户或其指定方披露账户信息
def paragraph_39874 : Clause :=
  clause 39874 "@39874" "6588e6baeee6ffd6" [
    express .provider .noDuty .user [.«向用户或其指定方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律另有明确规定»] }]

-- 保留 · 以下权利在终止后讨论
def paragraph_40100 : Clause :=
  clause 40100 "@40100" "1c7da404ebcd5e79" [] (reason := "以下权利在终止后讨论")

-- 信息 · 协议终止且信息留存平台，排除适用法禁止时，平台可继续保存第五条信息
def paragraph_40174 : Clause :=
  clause 40174 "9.2.(I)" "bcbd5e8d6760d508" [
    express .provider .permission .user [.«继续保存第五条信息»]
      { required := [.«协议终止», .«信息留存平台»],
        excluded := [.«适用法禁止»] }] (sources := [40100])

-- 追责 · 协议终止且存在过往违约时，平台有权继续追究违约责任
def paragraph_40322 : Clause :=
  clause 40322 "9.2.(II)" "7cc7d0f780aba2f1" [
    express .provider .power .user [.«继续追究违约责任»]
      { required := [.«协议终止», .«存在过往违约»] }] (sources := [40100])

-- 订单 · 协议终止且存续期间订单时，平台有权通知交易相对方、依相对方意愿决定是否关闭订单
def paragraph_40419 : Clause :=
  clause 40419 "@40419" "7d79ca4fd130a7ec" [
    express .provider .power .user [.«通知交易相对方», .«依相对方意愿决定是否关闭订单»]
      { required := [.«协议终止», .«存续期间订单»] },
    express .user .duty .otherUser [.«继续履行协议及订单»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] },
    express .user .liability .provider [.«承担由此损失或额外费用»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] }]

-- 法律 · 双方对应的效果为适用香港特别行政区法律不计冲突规则
def paragraph_40951 : Clause :=
  clause 40951 "@40951" "6bdbcd339a1820ea" [
    express .parties .effect .provider [.«适用香港特别行政区法律不计冲突规则»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 管辖 · 与平台服务有关争议时，双方对应的效果为双方协商
def paragraph_41381 : Clause :=
  clause 41381 "@41381" "a5ca84eab27aef22" [
    express .parties .effect .provider [.«双方协商»] { required := [.«与平台服务有关争议»] },
    express .parties .permission .provider [.«向香港国际仲裁中心提请仲裁»]
      { required := [.«与平台服务有关争议», .«协商不成»] }]

-- 分割 · 条款废止或条款无效或条款不可执行时，双方对应的效果为条款可分且其余效力执行力保留
def paragraph_41669 : Clause :=
  clause 41669 "@41669" "194ac39e0e86d2d3" [
    express .parties .effect .provider [.«条款可分且其余效力执行力保留»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 语言 · 保留英文实写隐私政策与解释为自指协议两种读法
def paragraph_41883 : Clause :=
  clause 41883 "@41883" "029e058259e6d379" [
    express .provider .priority .user [.«隐私政策中文优先»]
      { required := [.«隐私政策语言冲突»] }
      (takesPriority := ["隐私政策其他语本"]) (reading := .literalPolicy),
    express .provider .priority .user [.«境外协议中文优先»]
      { required := [.«境外协议语言冲突»] }
      (takesPriority := ["境外协议中文@ATC"]) (reading := .agreementSelfReference)]
    (needs := ["隐私政策其他语本", "境外协议中文@ATC"])

def agreement : Agreement where
  version := "alibaba-taobao-overseas-us-ef28ba9996f91c65"
  operator := "TAOBAO (SINGAPORE) E-COMMERCE PTE. LTD. 经营境外业务，另查具体新增服务及争议行为主体"
  clauses := [
    paragraph_199, paragraph_308, paragraph_560, paragraph_1273,
    paragraph_1463, paragraph_1584, paragraph_2104, paragraph_3007,
    paragraph_3347, paragraph_3450, paragraph_3551, paragraph_3857,
    paragraph_4025, paragraph_4206, paragraph_4423, paragraph_4548,
    paragraph_5611, paragraph_6245, paragraph_6528, paragraph_7035,
    paragraph_7288, paragraph_7788, paragraph_8119, paragraph_8851,
    paragraph_9545, paragraph_9767, paragraph_9881, paragraph_10007,
    paragraph_10137, paragraph_10605, paragraph_10979, paragraph_11370,
    paragraph_12012, paragraph_12325, paragraph_12614, paragraph_12925,
    paragraph_13674, paragraph_14087, paragraph_14480, paragraph_15018,
    paragraph_15437, paragraph_15768, paragraph_16078, paragraph_16866,
    paragraph_17080, paragraph_17113, paragraph_17175, paragraph_17313,
    paragraph_17380, paragraph_17526, paragraph_17576, paragraph_18521,
    paragraph_18873, paragraph_19430, paragraph_20023, paragraph_20489,
    paragraph_20795, paragraph_20909, paragraph_21042, paragraph_21276,
    paragraph_22074, paragraph_22620, paragraph_23186, paragraph_23787,
    paragraph_23902, paragraph_23941, paragraph_24064, paragraph_24165,
    paragraph_24347, paragraph_24396, paragraph_24600, paragraph_24756,
    paragraph_24817, paragraph_24926, paragraph_25014, paragraph_25098,
    paragraph_25184, paragraph_25315, paragraph_25807, paragraph_25998,
    paragraph_26280, paragraph_26391, paragraph_27354, paragraph_27962,
    paragraph_27999, paragraph_28075, paragraph_28178, paragraph_28756,
    paragraph_28953, paragraph_29448, paragraph_29955, paragraph_30265,
    paragraph_30557, paragraph_30851, paragraph_31522, paragraph_32092,
    paragraph_32687, paragraph_33082, paragraph_33579, paragraph_34007,
    paragraph_34215, paragraph_34539, paragraph_34953, paragraph_35206,
    paragraph_35430, paragraph_35789, paragraph_36276, paragraph_37155,
    paragraph_37363, paragraph_37613, paragraph_38004, paragraph_38076,
    paragraph_38402, paragraph_38547, paragraph_38706, paragraph_38837,
    paragraph_38922, paragraph_39224, paragraph_39405, paragraph_39485,
    paragraph_39737, paragraph_39874, paragraph_40100, paragraph_40174,
    paragraph_40322, paragraph_40419, paragraph_40951, paragraph_41381,
    paragraph_41669, paragraph_41883]

end Lean4Terms.Corporations.Alibaba.Taobao.US.Overseas.Effective20250902Hef28ba99
