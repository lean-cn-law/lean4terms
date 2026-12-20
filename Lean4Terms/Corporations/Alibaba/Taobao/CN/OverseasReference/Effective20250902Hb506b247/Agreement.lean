import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.OverseasReference.Effective20250902Hb506b247

open Lean4Terms.Agreements

-- 欢迎 · 指向境外版约定
def paragraph_69 : Clause :=
  clause 69 "@69" "4974dbddf359f1c0" [] (reason := "指向境外版约定")

-- 索引 · 平台对应的效果为关键词不限制解释
def paragraph_105 : Clause :=
  clause 105 "@105" "b4a558db03a8f9ff" [
    express .provider .effect .user [.«关键词不限制解释»],
    express .user .advice .provider [.«阅读各条表述»]]

-- 审阅 · 点击同意前或使用时，用户应先读懂全文、重点读免责限责与法律争议条款
def paragraph_179 : Clause :=
  clause 179 "@179" "18ec685701d99d80" [
    express .user .duty .provider [.«先读懂全文», .«重点读免责限责与法律争议条款»]
      { alternatives := [.«点击同意前», .«使用»] },
    express .provider .duty .user [.«粗体下划线标识免责限责»],
    express .user .permission .provider [.«咨询客服»] { required := [.«疑问»] },
    express .user .duty .provider [.«立即停止注册或使用»] { required := [.«不接受任一条款»] }]

-- 平台范围 · 平台对应的效果为淘宝平台包括淘宝及全球站天猫等网站与应用
def paragraph_377 : Clause :=
  clause 377 "@377" "bc279d8bf8f18ddb" [
    express .provider .effect .user [.«淘宝平台包括淘宝及全球站天猫等网站与应用»]]

-- 境外经营 · 区分中国大陆与包括港澳台在内的境外
def paragraph_448 : Clause :=
  clause 448 "@448" "3d2ea89703fe374d" [
    express .provider .effect .user [.«由淘宝新加坡经营境外业务»] { required := [.«境外使用淘宝»] }]

-- 地区 · 具体支持仍以页面及实际为准
def paragraph_636 : Clause :=
  clause 636 "@636" "d0f37e9ea09ca21d" [
    express .provider .effect .user [.«服务限面向境外用户的网络服务», .«可用地区依平台展示及支持»]]

-- 境外用户 · 这里没有重复列出大陆版的两类排除事由
def paragraph_760 : Clause :=
  clause 760 "@760" "4e92f0d855cea288" [
    express .provider .effect .user [.«落入中文境外用户定义»]
      { alternatives := [.«境外使用淘宝», .«依注册登录等合理推断境外»] }]

-- 规则 · 平台对应的效果为频道论坛帮助中心所列规则解读公告等纳入平台规则
def paragraph_834 : Clause :=
  clause 834 "@834" "d647accce070f486" [
    express .provider .effect .user [.«频道论坛帮助中心所列规则解读公告等纳入平台规则»]]

-- 淘宝规则 · 渠道在规则中心
def paragraph_917 : Clause :=
  clause 917 "@917" "4e42bd2ce3113bcf" [] (needs := ["淘宝规则"]) (reason := "渠道在规则中心")

-- 天猫规则 · 独立规则入口
def paragraph_944 : Clause :=
  clause 944 "@944" "31a7adf0cbd6c6ba" [] (needs := ["天猫规则"]) (reason := "独立规则入口")

-- 阿里平台 · 以实际支持为准，举例包括1688和天猫国际
def paragraph_969 : Clause :=
  clause 969 "@969" "226d9640f7aa9072" [
    express .provider .effect .user [.«其他阿里平台需由关联方运营且支持淘宝账号登录注册»]]

-- 支付方 · 平台对应的效果为列明中国和新加坡两家支付宝提供者
def paragraph_1061 : Clause :=
  clause 1061 "@1061" "44f8156a9d0e524b" [
    express .provider .effect .user [.«列明中国和新加坡两家支付宝提供者»]]

-- 关联方 · 平台对应的效果为年报所披露关联方属于本协议关联公司
def paragraph_1146 : Clause :=
  clause 1146 "@1146" "6e51e795cbc308f5" [
    express .provider .effect .user [.«年报所披露关联方属于本协议关联公司»]] (needs := ["最新上市公司年报"])

-- 适用 · 已认定境外用户且使用境外服务时，双方对应的效果为境外版适用于含浏览购物的服务
def paragraph_1231 : Clause :=
  clause 1231 "@1231" "4313ddce5a07cfed" [
    express .parties .effect .provider [.«境外版适用于含浏览购物的服务»] { required := [.«已认定境外用户», .«使用境外服务»] }]

-- 缔约 · 双方对应的效果为对用户及淘宝新加坡有约束力
def paragraph_1292 : Clause :=
  clause 1292 "@1292" "0b01275e03b5dfc8" [
    express .parties .effect .provider [.«对用户及淘宝新加坡有约束力»]]

-- 分工 · 平台对应的效果为独立提供境外服务
def paragraph_1328 : Clause :=
  clause 1328 "@1328" "b6164cbda23d9537" [
    express .provider .effect .user [.«独立提供境外服务»],
    express .external .effect .provider [.«关联方只提供必要技术支持»],
    express .provider .possibility .user [.«因业务调整更换经营者», .«随新增服务增加经营者»],
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .effect .provider [.«同意新增经营者共同履约»] { required := [.«使用新增服务»] },
    express .parties .permission .provider [.«按服务和具体行为识别争议相对方»] { required := [.«发生争议»] }]

-- 补充 · 平台对应的效果为法律声明隐私政策与规则同等有效不可分割
def paragraph_1581 : Clause :=
  clause 1581 "@1581" "1b7ae4e803e9ae20" [
    express .provider .effect .user [.«法律声明隐私政策与规则同等有效不可分割»],
    express .user .effect .provider [.«同意补充协议»]
      { required := [.«使用境外服务»] }]
    (needs := ["境外法律声明中文版", "境外淘宝平台隐私政策", "淘宝平台规则"])

-- 能力 · 用户应在注册前具有相应行为能力
def paragraph_1745 : Clause :=
  clause 1745 "@1745" "606831538524b232" [
    express .user .duty .provider [.«在注册前具有相应行为能力»],
    express .user .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] },
    express .guardian .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] }]

-- 贸易 · 用户应保证未受限制且未支持受限对象
def paragraph_1845 : Clause :=
  clause 1845 "@1845" "fa5bcc34ee5b0b3e" [
    express .user .duty .provider [.«保证未受限制且未支持受限对象»],
    express .user .duty .provider [.«停止使用淘宝平台»] { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] },
    express .provider .possibility .user [.«不能正常注册或使用»]
      { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] }]

-- 创建 · 按提示填写且已阅读并同意且完成全部注册程序时，用户可取得账户、成为淘宝用户
def paragraph_1976 : Clause :=
  clause 1976 "@1976" "ae3032ccce1ba506" [
    express .user .permission .provider [.«取得账户», .«成为淘宝用户»]
      { required := [.«按提示填写», .«已阅读并同意», .«完成全部注册程序»] }]

-- 单号 · 用户不得使用多个淘宝平台账户
def paragraph_2037 : Clause :=
  clause 2037 "@2037" "08e0218aaa98f08c" [
    express .user .ban .provider [.«使用多个淘宝平台账户»],
    express .provider .power .user [.«冻结或关闭账户», .«取消订单», .«拒绝服务»]
      { alternatives := [.«证据证明不当注册或多号不当使用», .«依规则判断不当注册或多号不当使用»] },
    express .user .liability .provider [.«赔偿平台及相关方损失»]
      { required := [.«不当注册或不当使用多号», .«造成相关损失»] }]
    (needs := ["淘宝平台规则"])

-- 登录 · 已设定密码且依页面使用用户名邮箱手机号或第三方账号时，用户可登录淘宝平台
def paragraph_2159 : Clause :=
  clause 2159 "@2159" "dd4e9887d1d62960" [
    express .user .permission .provider [.«登录淘宝平台»]
      { required := [.«已设定密码», .«依页面使用用户名邮箱手机号或第三方账号»] }]

-- 本人 · 用户不得让他人使用本人账号
def paragraph_2249 : Clause :=
  clause 2249 "@2249" "a4bb1d66fc27138d" [
    express .user .ban .provider [.«让他人使用本人账号»],
    express .user .effect .provider [.«第三方使用或取信息授权无效»]
      { required := [.«直接或间接授权»],
        excluded := [.«平台同意»] },
    express .provider .power .user [.«拒绝相应服务», .«终止协议»]
      { required := [.«依规则程序标准判断», .«账户使用可能危及账户或平台信息安全»] }]
    (needs := ["淘宝平台规则"])

-- 转让 · 符合转让流程，法律明文允许或司法裁定或淘宝同意时，用户可转让账户
def paragraph_2418 : Clause :=
  clause 2418 "@2418" "681e6355ed57ff63" [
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
def paragraph_2573 : Clause :=
  clause 2573 "@2573" "69af58583dbc6db0" [
    express .provider .power .user [.«要求实名»] { alternatives := [.«法规依据», .«业务需要»] }]

-- 闲置 · 以实际回收作为终止相应服务的前提
def paragraph_2639 : Clause :=
  clause 2639 "@2639" "e608620c576a2671" [
    express .provider .power .user [.«回收账户»] { required := [.«连续六个月未登录淘宝及约定关联平台», .«无未到期有效业务»] },
    express .provider .effect .user [.«相应服务终止»] { required := [.«实际回收账户»] }]

-- 跨站时间 · 连续六个月未登录淘宝及约定关联平台时，平台对应的效果为满足回收的时间条件
def paragraph_2683 : Clause :=
  clause 2683 "3.2.(一)" "ee5a6c37ff6bcc1e" [
    express .provider .effect .user [.«满足回收的时间条件»]
      { required := [.«连续六个月未登录淘宝及约定关联平台»] }] (sources := [2639])

-- 业务 · 无未到期有效业务时，平台对应的效果为满足回收的业务条件
def paragraph_2709 : Clause :=
  clause 2709 "3.2.(二)" "b613493b582c334d" [
    express .provider .effect .user [.«满足回收的业务条件»]
      { required := [.«无未到期有效业务»] }] (sources := [2639])

-- 真实 · 使用境外服务时，用户应按指引提供准确完整资料、保持真实有效
def paragraph_2747 : Clause :=
  clause 2747 "@2747" "3524503d028bc22e" [
    express .user .duty .provider [.«按指引提供准确完整资料», .«保持真实有效»] { required := [.«使用境外服务»] }]

-- 会员名 · 用户不得违反法规或规则的用户名
def paragraph_2868 : Clause :=
  clause 2868 "@2868" "d1b077eee96289d5" [
    express .user .ban .provider [.«违反法规或规则的用户名»],
    express .provider .power .user [.«回收会员名»] { required := [.«用户名违规»] },
    express .provider .effect .user [.«保留邮箱手机号登录与服务使用»]
      { required := [.«会员名被回收»] }]
    (needs := ["淘宝平台规则"])

-- 更新 · 用户应及时更新资料
def paragraph_2979 : Clause :=
  clause 2979 "@2979" "a8ad403d5a2a4841" [
    express .user .duty .provider [.«及时更新资料»],
    express .provider .duty .user [.«不时依法核验»] { required := [.«法定明确核验要求»] },
    express .user .duty .provider [.«配合并提供最新真实完整有效信息»] { required := [.«法定明确核验要求»] }]

-- 信息问题 · 依最新资料联系失败或未按要求及时提供资料或资料明显虚假或有权机关认定资料无效时，用户承担的责任为承担因此产生的全部损失与不利后果
def paragraph_3090 : Clause :=
  clause 3090 "@3090" "ab4741036e5ba18e" [
    express .user .liability .provider [.«承担因此产生的全部损失与不利后果»]
      { alternatives := [.«依最新资料联系失败», .«未按要求及时提供资料», .«资料明显虚假», .«有权机关认定资料无效»] },
    express .provider .power .user [.«通知补充更正», .«要求重新验证», .«中止或终止部分或全部服务»]
      { alternatives := [.«依最新资料联系失败», .«未按要求及时提供资料», .«资料明显虚假», .«有权机关认定资料无效»] },
    express .provider .disclaimer .user [.«资料问题处置责任»] { required := [.«因资料问题相应处置»] }]

-- 保管 · 用户应自行设置保管账号
def paragraph_3260 : Clause :=
  clause 3260 "@3260" "224b4d2d81d8c83d" [
    express .user .duty .provider [.«自行设置保管账号»],
    express .provider .ban .user [.«主动索要密码»],
    express .user .advice .provider [.«妥善保管并按步骤退出»]]

-- 侵害 · 主动披露账户致损或第三人行为致账号损失时，平台声明免于承担自行披露或第三人行为损失
def paragraph_3357 : Clause :=
  clause 3357 "@3357" "06de7c3980587cf2" [
    express .provider .disclaimer .user [.«自行披露或第三人行为损失»]
      { alternatives := [.«主动披露账户致损», .«第三人行为致账号损失»] },
    express .user .duty .external [.«经司法或行政途径向侵权人主张»]
      { alternatives := [.«主动披露账户致损», .«第三人行为致账号损失»] }]

-- 操作责任 · 排除淘宝有过错时，用户承担的责任为自负账户下一切操作后果
def paragraph_3422 : Clause :=
  clause 3422 "@3422" "156177d66d107607" [
    express .user .liability .provider [.«自负账户下一切操作后果»] { excluded := [.«淘宝有过错»] }]

-- 告警 · 知悉未授权登录或知悉其他账号风险时，用户被建议立即通知并授权向支付与相关阿里平台共享
def paragraph_3495 : Clause :=
  clause 3495 "@3495" "b153ccd6e2c971dd" [
    express .user .advice .provider [.«立即通知并授权向支付与相关阿里平台共享»]
      { alternatives := [.«知悉未授权登录», .«知悉其他账号风险»] },
    express .provider .effect .user [.«处理需合理期间»] { required := [.«接到风险请求»] },
    express .provider .possibility .user [.«无法避免后果或扩大»] { required := [.«接到风险请求»] },
    express .provider .disclaimer .user [.«相应不利后果»]
      { required := [.«接到风险请求»],
        excluded := [.«淘宝依法有过错»] }]

-- 服务 · 用户可浏览收藏购买评价、使用争议解决及信息交流
def paragraph_3669 : Clause :=
  clause 3669 "@3669" "b9001d9f6b75bfcc" [
    express .user .permission .provider [.«浏览收藏购买评价», .«使用争议解决及信息交流»]]

-- 收藏 · 访问时，平台对应的效果为提供排序搜索筛选等
def paragraph_3771 : Clause :=
  clause 3771 "@3771" "8853be94f2a368cf" [
    express .provider .effect .user [.«提供排序搜索筛选等»] { required := [.«访问»] },
    express .user .permission .provider [.«收藏加购和关注»] { required := [.«感兴趣»] }]

-- 复核 · 下单时，用户被建议核对商品服务与收货联系信息
def paragraph_3891 : Clause :=
  clause 3891 "@3891" "e2ba10af90200479" [
    express .user .advice .provider [.«核对商品服务与收货联系信息»] { required := [.«下单»] },
    express .user .liability .provider [.«承担收货人行为及意思表示后果»] { excluded := [.«本人为收货人»] }]

-- 消费需求 · 购买时，用户应基于真实消费需求
def paragraph_4036 : Clause :=
  clause 4036 "@4036" "e0cf448533daba69" [
    express .user .duty .provider [.«基于真实消费需求»] { required := [.«购买»] },
    express .user .ban .provider [.«恶意购买维权或扰乱交易秩序»],
    express .provider .power .user [.«关闭相关订单或采取其他措施»] { required := [.«发现前述扰序情形»] }]

-- 拍卖 · 平台可能一口价或竞价交易
def paragraph_4142 : Clause :=
  clause 4142 "@4142" "a7d7c6bb246f4d4e" [
    express .provider .possibility .user [.«一口价或竞价交易»],
    express .provider .effect .user [.«只提供市场不属拍卖人»] { required := [.«竞价交易»] }]

-- 评价 · 已从其他用户购买时，用户可评价所购商品服务
def paragraph_4231 : Clause :=
  clause 4231 "@4231" "21613bebe2efeb6b" [
    express .user .permission .provider [.«评价所购商品服务»] { required := [.«已从其他用户购买»] },
    express .provider .effect .user [.«评价公开»] { required := [.«发布评价»] },
    express .user .permission .provider [.«匿名评价»] { required := [.«不愿暴露身份»] }]

-- 评价规范 · 发布评价时，用户应合法客观真实相关并遵守平台规则
def paragraph_4339 : Clause :=
  clause 4339 "@4339" "33cd2c30da082743" [
    express .user .duty .provider [.«合法客观真实相关并遵守平台规则»] { required := [.«发布评价»] },
    express .user .ban .provider [.«发布所列违法低俗广告或禁止信息», .«不当助长信用», .«利用评价威胁敲诈»],
    express .provider .power .user [.«按规则处置»] { required := [.«评价违规»] }] (needs := ["淘宝平台规则"])

-- 途径 · 与另一用户交易纠纷的双方均可选
def paragraph_4566 : Clause :=
  clause 4566 "@4566" "dc86c2367a8457aa" [] (reason := "与另一用户交易纠纷的双方均可选")

-- 协商 · 与其他用户交易争议时，相关主体可相互协商
def paragraph_4622 : Clause :=
  clause 4622 "4.3.(一)" "f43b9fd8b9acb3bf" [
    express .group .permission .otherUser [.«相互协商»]
      { required := [.«与其他用户交易争议»] }] (sources := [4566])

-- 调处 · 与其他用户交易争议时，相关主体可申请平台调处
def paragraph_4637 : Clause :=
  clause 4637 "4.3.(二)" "97af2dcc108d5c3d" [
    express .group .permission .provider [.«申请平台调处»]
      { required := [.«与其他用户交易争议»] }] (sources := [4566])

-- 调解 · 与其他用户交易争议时，相关主体可申请消协等依法设立组织调解
def paragraph_4657 : Clause :=
  clause 4657 "4.3.(三)" "cd951ab931e697f9" [
    express .group .permission .external [.«申请消协等依法设立组织调解»]
      { required := [.«与其他用户交易争议»] }] (sources := [4566])

-- 投诉 · 与其他用户交易争议时，相关主体可向主管部门投诉
def paragraph_4684 : Clause :=
  clause 4684 "4.3.(四)" "8c76c9954872637e" [
    express .group .permission .authority [.«向主管部门投诉»]
      { required := [.«与其他用户交易争议»] }] (sources := [4566])

-- 仲裁 · 与其他用户交易争议且有相应仲裁协议时，相关主体可依仲裁协议申请仲裁
def paragraph_4698 : Clause :=
  clause 4698 "4.3.(五)" "56237004938788e2" [
    express .group .permission .external [.«依仲裁协议申请仲裁»]
      { required := [.«与其他用户交易争议», .«有相应仲裁协议»] }] (sources := [4566])
    (needs := ["与相对方的仲裁协议"])

-- 诉讼 · 与其他用户交易争议时，相关主体可向有管辖权法院起诉
def paragraph_4730 : Clause :=
  clause 4730 "4.3.(六)" "571cb3d3773a0947" [
    express .group .permission .authority [.«向有管辖权法院起诉»]
      { required := [.«与其他用户交易争议»] }] (sources := [4566])

-- 调处决定 · 依规则使用调处时，用户对应的效果为接受并愿履行依规则按已知事实作出的调处决定
def paragraph_4747 : Clause :=
  clause 4747 "@4747" "9f738239e5f56e34" [
    express .user .effect .provider [.«接受并愿履行依规则按已知事实作出的调处决定»] { required := [.«依规则使用调处»] },
    express .user .permission .provider [.«选择第三至六项其他途径并暂停调处»]
      { required := [.«调处决定前», .«依规则使用调处»] }]
    (needs := ["淘宝平台规则"])

-- 先行履行 · 对调处决定不满时，用户可另选所列外部途径
def paragraph_4958 : Clause :=
  clause 4958 "@4958" "81467eae57bb23ed" [
    express .user .permission .provider [.«另选所列外部途径»] { required := [.«对调处决定不满»] },
    express .user .duty .provider [.«先履行调处决定»]
      { required := [.«已作调处决定», .«对调处决定不满»],
        excluded := [.«外部途径已获终局决定»] }] (sources := [4747])

-- 互动 · 用户可经指定功能发布与互动
def paragraph_5029 : Clause :=
  clause 5029 "@5029" "6f5f3ae00004d06b" [
    express .user .permission .provider [.«经指定功能发布与互动»],
    express .user .duty .provider [.«确保已发信息符合协议法规»] { required := [.«发布信息»] }]

-- 贸易 · 通过平台取得商品服务软件或技术时，用户应遵守进出口管制贸易限制及制裁
def paragraph_5182 : Clause :=
  clause 5182 "@5182" "2d3d8cc8f69089c3" [
    express .user .duty .provider [.«遵守进出口管制贸易限制及制裁»] { required := [.«通过平台取得商品服务软件或技术»] },
    express .provider .power .user [.«关闭订单或处置账号等»] { required := [.«发现违反贸易承诺»] }]

-- 费用 · 排除明示收费项目时，平台对应的效果为现阶段免收费
def paragraph_5326 : Clause :=
  clause 5326 "@5326" "9abbd846b41b827f" [
    express .provider .effect .user [.«现阶段免收费»] { excluded := [.«明示收费项目»] },
    express .provider .duty .user [.«依法依第八条提前合理通知»] { required := [.«拟收合理费用»] }] (needs := ["第8条"])

-- 保障 · 平台应履行法定基础保障
def paragraph_5458 : Clause :=
  clause 5458 "@5458" "6d18e4218cb1b0a5" [
    express .provider .duty .user [.«履行法定基础保障»]]

-- 不可抗力 · 出现履行障碍瑕疵延期或变更且不可抗力所致时，平台声明免于承担相应履约违约责任
def paragraph_5539 : Clause :=
  clause 5539 "4.7.(一)" "566fa207a7180ee0" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«不可抗力所致»] }] (sources := [5458])

-- 第三人 · 出现履行障碍瑕疵延期或变更且公共服务或第三方所致时，平台声明免于承担相应履约违约责任
def paragraph_5577 : Clause :=
  clause 5577 "4.7.(二)" "de9641e9908f2622" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«公共服务或第三方所致»] }] (sources := [5458])

-- 维护 · 出现履行障碍瑕疵延期或变更且系统维护故障或数据安全等所致且已尽善意管理义务时，平台声明免于承担相应履约违约责任
def paragraph_5609 : Clause :=
  clause 5609 "4.7.(三)" "07ee379296862fec" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«系统维护故障或数据安全等所致», .«已尽善意管理义务»] }] (sources := [5458])

-- 信息 · 平台尽力依法建立审查监测保障权益
def paragraph_5663 : Clause :=
  clause 5663 "@5663" "f5ef8688cfe97485" [
    express .provider .effort .user [.«依法建立审查监测保障权益»],
    express .provider .effect .user [.«难以逐件审查信息与实物»],
    express .user .advice .provider [.«谨慎决定»]]

-- 调处免责 · 调处人员作出决定，排除故意或重大过失时，第三方声明免于承担调处决定责任
def paragraph_5858 : Clause :=
  clause 5858 "@5858" "1b03e4b582e5b495" [
    express .external .disclaimer .user [.«调处决定责任»]
      { required := [.«调处人员作出决定»],
        excluded := [.«故意», .«重大过失»] }]

-- 处理 · 使用境外服务时，平台可依政策收集存储使用披露保护个人信息
def paragraph_5976 : Clause :=
  clause 5976 "@5976" "4c76a56b7f23e8c8" [
    express .provider .permission .user [.«依政策收集存储使用披露保护个人信息»] { required := [.«使用境外服务»] },
    express .user .advice .provider [.«阅读全部隐私政策»]] (needs := ["境外淘宝平台隐私政策"])

-- 合法性 · 发布信息时，用户对应的效果为保证信息权源合规及行为合法
def paragraph_6135 : Clause :=
  clause 6135 "@6135" "950ef009c95d3a29" [
    express .user .effect .provider [.«保证信息权源合规及行为合法»] { required := [.«发布信息»] },
    express .user .duty .provider [.«管理已发布信息»] { required := [.«发布信息»] },
    express .user .duty .provider [.«立即移除违规信息»] { required := [.«发布违反法规或协议的信息»] },
    express .provider .power .user [.«移除或屏蔽已发信息»] { required := [.«未按约履行发布管理要求»] }]

-- 禁止信息 · 下列禁令限用户发布内容
def paragraph_6283 : Clause :=
  clause 6283 "@6283" "cc3b609430105167" [] (reason := "下列禁令限用户发布内容")

-- 误导 · 用户不得发布虚假误导或欺骗信息
def paragraph_6311 : Clause :=
  clause 6311 "5.2.(一)" "c630ca5e85761f4b" [
    express .user .ban .provider [.«发布虚假误导或欺骗信息»]] (sources := [6283])

-- 歧视 · 用户不得发布歧视或鼓励歧视信息
def paragraph_6326 : Clause :=
  clause 6326 "5.2.(二)" "2bb0726cbcee256f" [
    express .user .ban .provider [.«发布歧视或鼓励歧视信息»]] (sources := [6283])

-- 违法内容 · 用户不得散布淫秽赌博暴力恐怖等或教唆犯罪
def paragraph_6365 : Clause :=
  clause 6365 "5.2.(三)" "c8516e6d9ab5d74b" [
    express .user .ban .provider [.«散布淫秽赌博暴力恐怖等或教唆犯罪»]] (sources := [6283])

-- 侵权 · 用户不得侮辱诽谤或侵害名誉隐私肖像知识产权等
def paragraph_6396 : Clause :=
  clause 6396 "5.2.(四)" "9ac9ae279074ae7b" [
    express .user .ban .provider [.«侮辱诽谤或侵害名誉隐私肖像知识产权等»]] (sources := [6283])

-- 恐吓 · 用户不得暴力恐吓威胁他人
def paragraph_6435 : Clause :=
  clause 6435 "5.2.(五)" "e2fd1d16ebfef61e" [
    express .user .ban .provider [.«暴力恐吓威胁他人»]] (sources := [6283])

-- 未成年 · 用户不得发布可能诱导未成年危险模仿不良习惯或损害其权益健康的信息
def paragraph_6453 : Clause :=
  clause 6453 "5.2.(六)" "befe230fcbcbe47d" [
    express .user .ban .provider [.«发布可能诱导未成年危险模仿不良习惯或损害其权益健康的信息»]] (sources := [6283])

-- 隐私 · 用户不得侵犯隐私或发布未授权拍摄侵权影像
def paragraph_6520 : Clause :=
  clause 6520 "5.2.(七)" "dc3e690384fda7fd" [
    express .user .ban .provider [.«侵犯隐私或发布未授权拍摄侵权影像»]] (sources := [6283])

-- 营销 · 用户不得发布过度营销或垃圾信息
def paragraph_6559 : Clause :=
  clause 6559 "5.2.(八)" "915802c6db5943ff" [
    express .user .ban .provider [.«发布过度营销或垃圾信息»]] (sources := [6283])

-- 审查 · 用户不得发布无意义或故意以字符规避审查的信息
def paragraph_6577 : Clause :=
  clause 6577 "5.2.(九)" "adb2e39f7fa47a61" [
    express .user .ban .provider [.«发布无意义或故意以字符规避审查的信息»]] (sources := [6283])

-- 标题 · 用户不得发布夸张且与内容严重不符标题
def paragraph_6611 : Clause :=
  clause 6611 "5.2.(十)" "6e5da24eb9c39102" [
    express .user .ban .provider [.«发布夸张且与内容严重不符标题»]] (sources := [6283])

-- 炒作 · 用户不得炒作绯闻丑闻不当行为等
def paragraph_6633 : Clause :=
  clause 6633 "5.2.(十一)" "33ceae993e5fea18" [
    express .user .ban .provider [.«炒作绯闻丑闻不当行为等»]] (sources := [6283])

-- 灾害 · 用户不得不当评论灾害重大事故
def paragraph_6651 : Clause :=
  clause 6651 "5.2.(十二)" "391fde1fbf054c80" [
    express .user .ban .provider [.«不当评论灾害重大事故»]] (sources := [6283])

-- 低俗 · 用户不得宣扬粗俗媚俗拜金炫富等
def paragraph_6674 : Clause :=
  clause 6674 "5.2.(十三)" "1df48152ad13e144" [
    express .user .ban .provider [.«宣扬粗俗媚俗拜金炫富等»]] (sources := [6283])

-- 危险 · 用户不得发布恐怖血腥高度危险或有害内容、鼓励诱导可能伤亡的危险或违法活动
def paragraph_6706 : Clause :=
  clause 6706 "5.2.(十四)" "dacd781e25d6edd8" [
    express .user .ban .provider [.«发布恐怖血腥高度危险或有害内容», .«鼓励诱导可能伤亡的危险或违法活动»]] (sources := [6283])

-- 冒名 · 用户不得冒名传播或恶意用账号造成混淆
def paragraph_6839 : Clause :=
  clause 6839 "5.2.(十五)" "f0635697d3f7c8cf" [
    express .user .ban .provider [.«冒名传播或恶意用账号造成混淆»]] (sources := [6283])

-- 系统 · 用户不得发布危害系统或秘密未授权获取数据的程序
def paragraph_6890 : Clause :=
  clause 6890 "5.2.(十六)" "a6f37081b47da927" [
    express .user .ban .provider [.«发布危害系统或秘密未授权获取数据的程序»]] (sources := [6283])

-- 其他 · 用户不得发布其他危害网络生态或法令禁止内容
def paragraph_6967 : Clause :=
  clause 6967 "5.2.(十七)" "a7132419ca3a6011" [
    express .user .ban .provider [.«发布其他危害网络生态或法令禁止内容»]] (sources := [6283])

-- 信息许可 · 非个人信息且提供发布或服务中形成时，用户对应的效果为信息权利不因上传发布转移
def paragraph_7005 : Clause :=
  clause 7005 "@7005" "a0c1f7693b0bf000" [
    express .user .effect .provider [.«信息权利不因上传发布转移»] { required := [.«非个人信息», .«提供发布或服务中形成»] },
    express .group .permission .user [.«全球免费非独占储存使用复制», .«修改编辑发布展示翻译分发改编», .«以新旧技术并入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«非个人信息», .«提供发布或服务中形成», .«法律允许»],
        excluded := [.«另有说明»] }]

-- 举报 · 发现违法违规有害信息等时，用户可经列明渠道投诉举报
def paragraph_7258 : Clause :=
  clause 7258 "@7258" "28a4c8b1860b5368" [
    express .user .permission .provider [.«经列明渠道投诉举报»] { required := [.«发现违法违规有害信息等»] },
    express .provider .duty .user [.«依法及时处理»] { required := [.«收到投诉举报»] }]

-- 违约 · 以下两种视为违约
def paragraph_7442 : Clause :=
  clause 7442 "@7442" "0214cfee5ea77f8e" [] (reason := "以下两种视为违约")

-- 违法 · 使用服务违反适用法时，用户对应的效果为视为违约
def paragraph_7459 : Clause :=
  clause 7459 "6.1.(一)" "1295fa411bbe89f4" [
    express .user .effect .provider [.«视为违约»] { required := [.«使用服务违反适用法»] }] (sources := [7442])

-- 违约 · 原文引用2.2，补充协议实际标题在2.3
def paragraph_7484 : Clause :=
  clause 7484 "6.1.(二)" "dc125a0a5f78d184" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反本协议», .«违反补充协议»] }] (sources := [7442])
    (needs := ["正文所称第2_2条", "补充协议"])

-- 数据异常 · 充分举证和合理解释均写作义务，另列两种后果判断
def paragraph_7516 : Clause :=
  clause 7516 "@7516" "f00a8e52cb4afe9f" [
    express .provider .power .user [.«依规则约定认定程序标准», .«比对用户与群体数据认定违约»],
    express .user .duty .provider [.«充分举证», .«合理解释»] { required := [.«用户数据异常»] },
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«合理解释»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证», .«合理解释»] } (reading := .bothResponsesMissing)]
    (needs := ["淘宝平台规则"])

-- 发布处置 · 平台提供发布的信息构成违约时，平台有权依规则立即删除或屏蔽相关信息
def paragraph_7655 : Clause :=
  clause 7655 "@7655" "4e68c8835ea51e87" [
    express .provider .power .user [.«依规则立即删除或屏蔽相关信息»]
      { required := [.«平台提供发布的信息构成违约»] }]
    (needs := ["淘宝平台规则"])

-- 行为 · 行为构成违约，平台内实施或站外影响平台及用户时，平台有权扣分、中止部分或全部服务、划扣违约金
def paragraph_7706 : Clause :=
  clause 7706 "@7706" "4b1d9380280b653d" [
    express .provider .power .user [.«扣分», .«中止部分或全部服务», .«划扣违约金»]
      { required := [.«行为构成违约»],
        alternatives := [.«平台内实施», .«站外影响平台及用户»] },
    express .provider .power .user [.«查封账户», .«终止提供服务»]
      { required := [.«构成根本违约»] }]
    (needs := ["淘宝平台规则"])

-- 支付 · 发生违约，欺诈或售假或盗用账号等特定情形时，平台应按风险程度指示停收停付等
def paragraph_7835 : Clause :=
  clause 7835 "@7835" "e3c30906e0299e69" [
    express .provider .duty .external [.«按风险程度指示停收停付等»]
      { required := [.«发生违约»],
        alternatives := [.«欺诈», .«售假», .«盗用账号等特定情形»] },
    express .provider .duty .external [.«按风险程度指示停收停付等»]
      { alternatives := [.«危及他人交易安全风险», .«危及他人账户安全风险»] }]

-- 公示 · 已采取违约措施时，平台有权公示违约处理措施
def paragraph_7944 : Clause :=
  clause 7944 "@7944" "1ce3b847d4511a93" [
    express .provider .power .user [.«公示违约处理措施»] { required := [.«已采取违约措施»] },
    express .provider .power .user [.«公示其他违法信息»] { required := [.«行政或司法机关生效文书确认违法»] }]

-- 赔偿 · 用户行为给淘宝关联方或支付方致损时，用户应赔偿直接商誉和间接损失
def paragraph_8018 : Clause :=
  clause 8018 "@8018" "d80841d67ad20bf1" [
    express .user .duty .group [.«赔偿直接商誉和间接损失»] { required := [.«用户行为给淘宝关联方或支付方致损»] }]

-- 追索 · 用户行为致第三人向相关主体索赔且相关主体已向第三人履行时，相关主体有权追偿全部损失
def paragraph_8120 : Clause :=
  clause 8120 "@8120" "9450365c6c62cc4d" [
    express .group .power .user [.«追偿全部损失»] { required := [.«用户行为致第三人向相关主体索赔», .«相关主体已向第三人履行»] }]

-- 划扣 · 公益保护在主语后作目的限制
def paragraph_8195 : Clause :=
  clause 8195 "@8195" "75740c57c5fc6b6e" [
    express .group .power .external [.«指示支付机构划扣相应款项»]
      { required := [.«为保护社会公共利益»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定»] },
    express .provider .permission .user [.«代付相应款项»] { required := [.«符合本项支付条件», .«余额或保证金不足»] },
    express .user .duty .provider [.«返还垫款并赔偿平台全部损失»] { required := [.«平台已垫付»] }]

-- 赔偿抵减 · 应支付所述赔偿时，平台有权指示支付机构划扣赔偿款
def paragraph_8368 : Clause :=
  clause 8368 "@8368" "e54ff6e1524fb051" [
    express .provider .power .external [.«指示支付机构划扣赔偿款»] { required := [.«应支付所述赔偿»] },
    express .group .power .user [.«抵减其他协议权益», .«继续追偿»]
      { required := [.«应支付所述赔偿», .«支付账户余额不足»] }]
    (needs := ["其他协议"])

-- 贿赂 · 文字为可视为
def paragraph_8504 : Clause :=
  clause 8504 "@8504" "c7d518fc734f427f" [
    express .provider .power .user [.«视为商业贿赂», .«立即终止全部合作», .«依经济及商誉损失计收违约金或赔偿金»]
      { required := [.«向平台或关联方雇员顾问等提供明显超出正常洽谈利益»] }]

-- 关联处置 · 因严重违约淘宝已终止本协议且保护平台秩序和消费者权益时，相关主体有权中止或终止其他协议合作
def paragraph_8654 : Clause :=
  clause 8654 "@8654" "80c66188723010ed" [
    express .group .power .user [.«中止或终止其他协议合作»]
      { required := [.«因严重违约淘宝已终止本协议», .«保护平台秩序和消费者权益»] },
    express .group .duty .user [.«依第八条通知»] { required := [.«已采取关联处理»] }] (needs := ["其他合作协议"])

-- 被关联 · 相关协议明确关联约定且收到指令且维护平台秩序时，平台有权中止或终止本协议
def paragraph_8754 : Clause :=
  clause 8754 "@8754" "7741051c7a882abd" [
    express .provider .power .user [.«中止或终止本协议»]
      { required := [.«相关协议明确关联约定», .«收到指令», .«维护平台秩序»] },
    express .provider .duty .user [.«依第八条通知»]
      { required := [.«依外部指令进行关联处理»] }]
    (needs := ["其他关联协议"])

-- 修改 · 依法律变化及秩序权益维护需要时，平台有权修改本协议及补充协议
def paragraph_8873 : Clause :=
  clause 8873 "@8873" "59e9a6a214fbc6be" [
    express .provider .power .user [.«修改本协议及补充协议»] { required := [.«依法律变化及秩序权益维护需要»] },
    express .provider .duty .user [.«依法依第八条通知»] { required := [.«变更协议或补充协议»] }]

-- 意见 · 不同意变更且变更生效前时，用户可向淘宝反馈意见
def paragraph_8963 : Clause :=
  clause 8963 "@8963" "7918536cd059d8d5" [
    express .user .permission .provider [.«向淘宝反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .duty .user [.«适当调整»] { required := [.«已采纳意见»] }]

-- 生效后行为 · 反对同时继续使用时保留各自效果
def paragraph_9020 : Clause :=
  clause 9020 "@9020" "ca17f93fdb7ed0dd" [
    express .user .duty .provider [.«停止使用淘宝平台»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«变更已生效», .«继续使用»] }]

-- 真实联系 · 注册时，用户应提供真实有效联系方式
def paragraph_9130 : Clause :=
  clause 9130 "@9130" "9fda729b8619fad0" [
    express .user .duty .provider [.«提供真实有效联系方式»] { required := [.«注册»] },
    express .user .duty .provider [.«及时更新»] { required := [.«联系方式变化»] },
    express .user .duty .provider [.«保持可联系»]]

-- 账号渠道 · 平台对应的效果为账号及子账号接收平台系统旺旺消息属有效渠道
def paragraph_9237 : Clause :=
  clause 9237 "@9237" "aab39e7286926880" [
    express .provider .effect .user [.«账号及子账号接收平台系统旺旺消息属有效渠道»]]

-- 通知 · 平台应采用所列一种或多种方式通知
def paragraph_9304 : Clause :=
  clause 9304 "@9304" "7e8da6e6c26053d0" [
    express .provider .duty .user [.«采用所列一种或多种方式通知»],
    express .user .advice .provider [.«及时关注»]]

-- 商业信息 · 用户可能通过注册手机或邮箱收到商业信息
def paragraph_9375 : Clause :=
  clause 9375 "@9375" "7de5fa87ce9bae18" [
    express .user .possibility .provider [.«通过注册手机或邮箱收到商业信息»],
    express .user .permission .provider [.«经平台功能退订»] { required := [.«不愿接收»] }]

-- 送达 · 依约电子书面通知且发送成功时，平台对应的效果为视为平台通知送达
def paragraph_9469 : Clause :=
  clause 9469 "@9469" "f9ecdeba7c1146d4" [
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«依约电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«邮寄至提供地址», .«寄出后第五自然日»] }]

-- 司法文书 · 仅约定效力
def paragraph_9624 : Clause :=
  clause 9624 "@9624" "8e91ac5550b38322" [
    express .authority .permission .provider [.«向指定电子或邮寄地址送达文书»] { required := [.«平台交易争议»] },
    express .user .effect .provider [.«视为司法文书送达»] { required := [.«平台交易争议», .«司法机关发往指定联系信息»] },
    express .provider .effect .user [.«电子地址按注册更新信息及旺旺账号邮寄按法定或所给地址»]]

-- 送达时间 · 平台交易争议时，有权机关可一种或多种渠道送达
def paragraph_9847 : Clause :=
  clause 9847 "@9847" "5076e1ccded5e1fd" [
    express .authority .permission .provider [.«一种或多种渠道送达»] { required := [.«平台交易争议»] },
    express .user .effect .provider [.«以最先送达为准»] { required := [.«多渠道送达»] }] (sources := [9624])

-- 阶段 · 平台交易争议时，用户对应的效果为送达安排及各司法阶段
def paragraph_9916 : Clause :=
  clause 9916 "@9916" "14f847e72dd85150" [
    express .user .effect .provider [.«送达安排及各司法阶段»] { required := [.«平台交易争议»] }] (sources := [9624])

-- 更新后果 · 用户应确保联系信息准确有效最新
def paragraph_9972 : Clause :=
  clause 9972 "@9972" "d5e27841a65b6a86" [
    express .user .duty .provider [.«确保联系信息准确有效最新»],
    express .user .liability .provider [.«承担送达障碍或延误后果»]
      { required := [.«送达受阻或延误»],
        alternatives := [.«因资料不准», .«因未及时更新»] }]

-- 用户终止 · 下列三路各自成立
def paragraph_10083 : Clause :=
  clause 10083 "@10083" "34b7dc9bfc9fb2aa" [] (reason := "下列三路各自成立")

-- 注销 · 满足公示注销条件且依页面注销账户时，用户有权终止协议
def paragraph_10110 : Clause :=
  clause 10110 "9.1.(一)" "f2bbfe5266e913e1" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示注销条件», .«依页面注销账户»] }] (sources := [10083])
    (needs := ["淘宝应用注销条件"])

-- 拒绝 · 变更生效前且停止使用且明示拒绝变更时，用户有权终止协议
def paragraph_10191 : Clause :=
  clause 10191 "9.1.(二)" "5c25137500f93e10" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [10083])

-- 不继续 · 明示不再使用且满足平台终止条件时，用户有权终止协议
def paragraph_10220 : Clause :=
  clause 10220 "9.1.(三)" "80d8710f472a9ca9" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不再使用», .«满足平台终止条件»] }] (sources := [10083])
    (needs := ["平台终止条件"])

-- 平台终止 · 以下均需依第八条通知
def paragraph_10253 : Clause :=
  clause 10253 "@10253" "ea457ac9a6c1f4d4" [] (reason := "以下均需依第八条通知")

-- 违约 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_10296 : Clause :=
  clause 10296 "9.1.(一)@10296" "fa3c13715fe22d74" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [10253])

-- 查封 · 依规则已查封账户，盗用账号或发布禁止信息或骗取财物或售假或扰乱市场或不当牟利时，平台有权通知终止协议
def paragraph_10324 : Clause :=
  clause 10324 "9.1.(二)@10324" "20aeac2c2a1cd89b" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依规则已查封账户»],
        alternatives := [.«盗用账号», .«发布禁止信息», .«骗取财物», .«售假», .«扰乱市场», .«不当牟利»] }] (sources := [10253])
    (needs := ["淘宝平台规则"])

-- 重复严重 · 依规则已查封账户且多次且严重违反其他平台规则时，平台有权通知终止协议
def paragraph_10394 : Clause :=
  clause 10394 "9.1.(三)@10394" "a2c81d44b8226365" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依规则已查封账户», .«多次且严重违反其他平台规则»] }] (sources := [10253])
    (needs := ["淘宝平台规则"])

-- 回收 · 依协议实际回收账户时，平台有权通知终止协议
def paragraph_10448 : Clause :=
  clause 10448 "9.1.(四)" "88d4e3a297599ee6" [
    express .provider .power .user [.«通知终止协议»] { required := [.«依协议实际回收账户»] }] (sources := [10253])

-- 跨平台 · 支付宝或阿里平台内，欺诈或发布或销售假冒伪劣侵权商品或侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_10468 : Clause :=
  clause 10468 "9.1.(五)" "457503f4f643c8cb" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«支付宝或阿里平台内»],
        alternatives := [.«欺诈», .«发布或销售假冒伪劣侵权商品», .«侵害他人合法权益», .«其他严重违法违约»] }] (sources := [10253])

-- 其他 · 其他应当终止服务情况时，平台有权通知终止协议
def paragraph_10522 : Clause :=
  clause 10522 "9.1.(六)" "d67c329090096da0" [
    express .provider .power .user [.«通知终止协议»] { required := [.«其他应当终止服务情况»] }] (sources := [10253])

-- 披露 · 协议终止，排除法律另有明确规定时，平台无须向用户或其指定方披露账户信息
def paragraph_10551 : Clause :=
  clause 10551 "@10551" "59d204e3f79d3a3c" [
    express .provider .noDuty .user [.«向用户或其指定方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律另有明确规定»] }]

-- 保留 · 以下权利在终止后讨论
def paragraph_10604 : Clause :=
  clause 10604 "@10604" "f8053edfa07bbc1c" [] (reason := "以下权利在终止后讨论")

-- 信息 · 协议终止且信息留存平台，排除适用法禁止时，平台可继续保存第五条信息
def paragraph_10628 : Clause :=
  clause 10628 "9.2.(一)" "a604a88a9e2d9a05" [
    express .provider .permission .user [.«继续保存第五条信息»]
      { required := [.«协议终止», .«信息留存平台»],
        excluded := [.«适用法禁止»] }] (sources := [10604])

-- 追责 · 协议终止且存在过往违约时，平台有权继续追究违约责任
def paragraph_10675 : Clause :=
  clause 10675 "9.2.(二)" "a0e676c2b076015f" [
    express .provider .power .user [.«继续追究违约责任»]
      { required := [.«协议终止», .«存在过往违约»] }] (sources := [10604])

-- 订单 · 协议终止且存续期间订单时，平台有权通知交易相对方、依相对方意愿决定是否关闭订单
def paragraph_10708 : Clause :=
  clause 10708 "@10708" "dd400a8d35451cd4" [
    express .provider .power .user [.«通知交易相对方», .«依相对方意愿决定是否关闭订单»]
      { required := [.«协议终止», .«存续期间订单»] },
    express .user .duty .otherUser [.«继续履行协议及订单»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] },
    express .user .liability .provider [.«承担由此损失或额外费用»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] }]

-- 法律 · 双方对应的效果为适用香港特别行政区法律不计冲突规则
def paragraph_10850 : Clause :=
  clause 10850 "@10850" "bda0856fead0a639" [
    express .parties .effect .provider [.«适用香港特别行政区法律不计冲突规则»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 管辖 · 与平台服务有关争议时，双方对应的效果为双方协商
def paragraph_10942 : Clause :=
  clause 10942 "@10942" "6e3320a7ef0a215b" [
    express .parties .effect .provider [.«双方协商»] { required := [.«与平台服务有关争议»] },
    express .parties .permission .provider [.«向香港国际仲裁中心提请仲裁»]
      { required := [.«与平台服务有关争议», .«协商不成»] }]

-- 分割 · 条款废止或条款无效或条款不可执行时，双方对应的效果为条款可分且其余效力执行力保留
def paragraph_11017 : Clause :=
  clause 11017 "@11017" "e8443ffdbb5828d3" [
    express .parties .effect .provider [.«条款可分且其余效力执行力保留»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 语言 · 中文明指本协议
def paragraph_11074 : Clause :=
  clause 11074 "@11074" "6d4deaefbfbdcffc" [
    express .provider .priority .user [.«境外协议中文优先»]
      { required := [.«境外协议语言冲突»] }
      (takesPriority := ["境外协议英文@ATO"])]
    (needs := ["境外协议英文@ATO"])

def agreement : Agreement where
  version := "alibaba-taobao-overseasreference-cn-b506b2477f6a6108"
  operator := "TAOBAO (SINGAPORE) E-COMMERCE PTE. LTD.（大陆版链接所指的境外文本）"
  clauses := [
    paragraph_69, paragraph_105, paragraph_179, paragraph_377,
    paragraph_448, paragraph_636, paragraph_760, paragraph_834,
    paragraph_917, paragraph_944, paragraph_969, paragraph_1061,
    paragraph_1146, paragraph_1231, paragraph_1292, paragraph_1328,
    paragraph_1581, paragraph_1745, paragraph_1845, paragraph_1976,
    paragraph_2037, paragraph_2159, paragraph_2249, paragraph_2418,
    paragraph_2573, paragraph_2639, paragraph_2683, paragraph_2709,
    paragraph_2747, paragraph_2868, paragraph_2979, paragraph_3090,
    paragraph_3260, paragraph_3357, paragraph_3422, paragraph_3495,
    paragraph_3669, paragraph_3771, paragraph_3891, paragraph_4036,
    paragraph_4142, paragraph_4231, paragraph_4339, paragraph_4566,
    paragraph_4622, paragraph_4637, paragraph_4657, paragraph_4684,
    paragraph_4698, paragraph_4730, paragraph_4747, paragraph_4958,
    paragraph_5029, paragraph_5182, paragraph_5326, paragraph_5458,
    paragraph_5539, paragraph_5577, paragraph_5609, paragraph_5663,
    paragraph_5858, paragraph_5976, paragraph_6135, paragraph_6283,
    paragraph_6311, paragraph_6326, paragraph_6365, paragraph_6396,
    paragraph_6435, paragraph_6453, paragraph_6520, paragraph_6559,
    paragraph_6577, paragraph_6611, paragraph_6633, paragraph_6651,
    paragraph_6674, paragraph_6706, paragraph_6839, paragraph_6890,
    paragraph_6967, paragraph_7005, paragraph_7258, paragraph_7442,
    paragraph_7459, paragraph_7484, paragraph_7516, paragraph_7655,
    paragraph_7706, paragraph_7835, paragraph_7944, paragraph_8018,
    paragraph_8120, paragraph_8195, paragraph_8368, paragraph_8504,
    paragraph_8654, paragraph_8754, paragraph_8873, paragraph_8963,
    paragraph_9020, paragraph_9130, paragraph_9237, paragraph_9304,
    paragraph_9375, paragraph_9469, paragraph_9624, paragraph_9847,
    paragraph_9916, paragraph_9972, paragraph_10083, paragraph_10110,
    paragraph_10191, paragraph_10220, paragraph_10253, paragraph_10296,
    paragraph_10324, paragraph_10394, paragraph_10448, paragraph_10468,
    paragraph_10522, paragraph_10551, paragraph_10604, paragraph_10628,
    paragraph_10675, paragraph_10708, paragraph_10850, paragraph_10942,
    paragraph_11017, paragraph_11074]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.OverseasReference.Effective20250902Hb506b247
