import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd

open Lean4Terms.Agreements

-- 导言 · 欢迎注册与使用
def paragraph_56 : Clause :=
  clause 56 "@56" "1b0febbe9c79ea8d" [] (reason := "欢迎注册与使用")

-- 合约范围 · 双方对应的效果为用户和闪购就注册使用等事项签约
def paragraph_78 : Clause :=
  clause 78 "@78" "29a1c484979edfbe" [
    express .parties .effect .provider [.«用户和闪购就注册使用等事项签约»]]

-- 事先阅读 · 注册点击同意前时，用户应认真理解全文重点阅读免责法律争议条款
def paragraph_136 : Clause :=
  clause 136 "@136" "07b6347f3c5dc6a7" [
    express .user .duty .provider [.«认真理解全文重点阅读免责法律争议条款»] { required := [.«注册点击同意前»] },
    express .provider .duty .user [.«粗体下划线标识免责限责»],
    express .user .permission .provider [.«按所列方式咨询»] { required := [.«有疑问»] },
    express .provider .duty .user [.«进一步解释»] { required := [.«收到咨询»] }]

-- 能力要求 · 用户应具有相应行为能力
def paragraph_290 : Clause :=
  clause 290 "@290" "5470c7efe128f618" [
    express .user .duty .provider [.«具有相应行为能力»],
    express .user .duty .provider [.«监护人陪同阅读», .«注册下单支付等使用前获监护人同意»]
      { alternatives := [.«未满十八岁», .«不具相应行为能力»] }]

-- 接受 · 按提示填写且已阅读并同意且完成全部注册程序时，用户对应的效果为接受全部条款成为闪购用户
def paragraph_419 : Clause :=
  clause 419 "@419" "ca5ffec45ecbc18e" [
    express .user .effect .provider [.«接受全部条款成为闪购用户»]
      { required := [.«按提示填写», .«已阅读并同意», .«完成全部注册程序»] },
    express .user .duty .provider [.«立即停止注册»] { required := [.«不同意任一条款»] }]

-- 闪购平台 · 平台对应的效果为闪购平台含网站各移动客户端小程序等形态
def paragraph_553 : Clause :=
  clause 553 "1.1" "9a8ba2ee4e802307" [
    express .provider .effect .user [.«闪购平台含网站各移动客户端小程序等形态»]]

-- 主体变动 · 平台对应的效果为经营者为上海拉扎斯信息科技公司
def paragraph_659 : Clause :=
  clause 659 "1.2" "2a489ff7642a07aa" [
    express .provider .effect .user [.«经营者为上海拉扎斯信息科技公司»],
    express .user .permission .provider [.«随时查公示证照»],
    express .provider .possibility .user [.«因业务调整更换经营者», .«随新增服务增加经营者»],
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .effect .provider [.«同意新增经营者共同履约»] { required := [.«使用新增服务»] },
    express .user .permission .provider [.«按服务和具体行为识别争议相对方»] { required := [.«发生争议»] }]

-- 网络服务 · 平台对应的效果为服务包含网站移动小程序合作页面及未来形态
def paragraph_937 : Clause :=
  clause 937 "1.3" "a0b78dcf552569bc" [
    express .provider .effect .user [.«服务包含网站移动小程序合作页面及未来形态»]]

-- 平台规则 · 平台对应的效果为规则含平台频道及相关页面前后发布的规则解释公告细则
def paragraph_1023 : Clause :=
  clause 1023 "1.4" "811f8066fc913b3f" [
    express .provider .effect .user [.«规则含平台频道及相关页面前后发布的规则解释公告细则»]]

-- 文件并入 · 平台对应的效果为法律声明隐私政策与规则同等有效不可分割
def paragraph_1114 : Clause :=
  clause 1114 "2.1" "d50df05a3ea0f00a" [
    express .provider .effect .user [.«法律声明隐私政策与规则同等有效不可分割»],
    express .user .effect .provider [.«同意补充协议»]
      { required := [.«使用闪购服务»] }]
    (needs := ["法律声明", "闪购隐私权政策", "闪购平台规则"])

-- 变更效力 · 仅考察变更涉及的服务
def paragraph_1287 : Clause :=
  clause 1287 "2.2" "c128a2dd4fe1a9d0" [
    express .provider .power .user [.«必要时修改更新»] { alternatives := [.«法规变化», .«运营需要», .«提升质量»] },
    express .provider .duty .user [.«以网页或客户端公告等醒目提前通知», .«将旧版存档供查阅»] { required := [.«修改更新»] },
    express .user .duty .provider [.«及时查阅修改内容»] { required := [.«修改更新»] },
    express .user .permission .provider [.«停止使用所涉服务»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«不同意变更», .«停用所涉服务»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«变更已实施», .«继续使用所涉服务»] }]

-- 诚信交易 · 平台对应的效果为倡导诚信提供相关交易方案
def paragraph_1538 : Clause :=
  clause 1538 "3.1" "04f0d031fd86d911" [
    express .provider .effect .user [.«倡导诚信提供相关交易方案»]]

-- 信息局限 · 平台对应的效果为对质量安全商贸信息履约力仅能部分控制、无法逐项审核
def paragraph_1593 : Clause :=
  clause 1593 "3.1@1593" "524cdbff56de477e" [
    express .provider .effect .user [.«对质量安全商贸信息履约力仅能部分控制», .«无法逐项审核»],
    express .user .duty .provider [.«对信息商品服务谨慎判断»]]

-- 一人一号 · 认可的历史整合情形只排除数量限制
def paragraph_1794 : Clause :=
  clause 1794 "3.2.1" "e3d3bf891ce460dd" [
    express .user .permission .provider [.«创建账号并取得用户名密码»] { required := [.«提交注册资料»] },
    express .user .permission .provider [.«用本人用户名密码登录»],
    express .user .ban .provider [.«使用多闪购账号»] { excluded := [.«认可的历史业务整合等特殊情形»] },
    express .user .ban .provider [.«擅自转让账户», .«擅自授权他人使用账户»]]

-- 订单内容 · 区分进入结算和提交订单
def paragraph_1960 : Clause :=
  clause 1960 "3.2.2" "7df21f87b8972b8c" [
    express .user .permission .provider [.«在线联系商户获取信息服务»],
    express .provider .effect .user [.«进入订单页»] { required := [.«点击结算»] },
    express .user .duty .provider [.«核实订单信息»] { required := [.«进入订单页»] },
    express .user .effect .provider [.«同意页面和订单内容»] { required := [.«点击提交订单»] },
    express .parties .effect .provider [.«订单和页面信息构成与商户配送方的交易合同»] { required := [.«点击提交订单»] }]

-- 支付前拒供 · 另有明确页面说明为例外
def paragraph_2183 : Clause :=
  clause 2183 "3.2.3" "a5b3a5509d3df333" [
    express .user .duty .provider [.«按页面支付价款»] { required := [.«合同成立»] },
    express .external .power .user [.«付款前拒供商品或服务»]
      { required := [.«合同成立»],
        excluded := [.«已支付», .«平台或商家页面特别明示例外»] }] (sources := [1960])

-- 配送主体 · 商户确认订单且选择外卖配送时，第三方对应的效果为商户或第三方负责配送
def paragraph_2284 : Clause :=
  clause 2284 "3.2.4(1)" "6a03a90c22a35cd5" [
    express .external .effect .user [.«商户或第三方负责配送»] { required := [.«商户确认订单», .«选择外卖配送»] },
    express .provider .effect .user [.«按商户公示标准执行»] { required := [.«商户送货»] },
    express .external .permission .user [.«代为取货并送至指定地址»] { required := [.«第三方配送»] },
    express .external .claim .user [.«按下单显示金额收取配送费»]
      { required := [.«实际配送服务方», .«有配送费»] }]
    (needs := ["商户公示配送标准"])

-- 时间预估 · 实际超时和购买延误服务才进入该补偿路径
def paragraph_2534 : Clause :=
  clause 2534 "3.2.4(2)" "a47b3eb19a71d6ff" [
    express .provider .effect .user [.«预计时间仅为参考不构成配送承诺»],
    express .provider .possibility .user [.«交通天气订单备餐等改变实际时间»],
    express .user .permission .provider [.«选购延误增值服务»],
    express .user .effect .provider [.«可得相应延误补偿»]
      { required := [.«已购买延误服务», .«实际送达晚于预计»] }]
    (needs := ["配送延误增值服务"])

-- 已付款配送 · 合同成立且已支付时，平台对应的效果为闪购或商家协调配送
def paragraph_2732 : Clause :=
  clause 2732 "3.2.4(3)" "e6f1bb1cd7332e03" [
    express .provider .effect .user [.«闪购或商家协调配送»] { required := [.«合同成立», .«已支付»] },
    express .provider .permission .user [.«协调取货送达»] { required := [.«合同成立», .«已支付»] },
    express .provider .permission .user [.«经平台向配送方支付配送费»]
      { required := [.«合同成立», .«已支付», .«有配送费»] },
    express .provider .effect .user [.«以确认提交订单确定金额»] { required := [.«有配送费»] }]

-- 不能履约 · 合同解除与向商家请求退款不同于自动原路退回
def paragraph_2900 : Clause :=
  clause 2900 "3.2.4(4)" "1d6c640586500f78" [
    express .parties .effect .provider [.«外卖合同解除»] { required := [.«已支付», .«运力不足或不可抗力等致履约不能»] },
    express .user .claim .external [.«要求商家退款»] { required := [.«已支付», .«运力不足或不可抗力等致履约不能»] }]

-- 发票 · 分别向商家和实际配送方索取
def paragraph_2954 : Clause :=
  clause 2954 "3.2.5" "9517a21b8cf028e0" [
    express .user .claim .external [.«要求按实际支付额开票»] { excluded := [.«订单退款»] },
    express .user .claim .external [.«要求按退款后净额开票»] { required := [.«订单退款»] },
    express .external .duty .user [.«商户开商品发票»] { required := [.«申请商品发票»] },
    express .external .duty .user [.«实际配送方开配送费发票»] { required := [.«申请配送费发票»] },
    express .external .power .user [.«拒绝虚开冒开等不合理需求»] { required := [.«申请不合理»] }]

-- 评价投诉 · 用户可评价投诉商户并提建议
def paragraph_3112 : Clause :=
  clause 3112 "3.2.6" "6965b29ed90ca2ec" [
    express .user .permission .provider [.«评价投诉商户并提建议»],
    express .user .duty .provider [.«评价遵守法律和平台规则»] { required := [.«作出评价»] }] (needs := ["闪购平台规则"])

-- 纠纷协调 · 赔偿责任落在致损方，平台协助
def paragraph_3186 : Clause :=
  clause 3186 "3.2.7" "ed7e17794a591c0c" [
    express .user .claim .provider [.«请求平台协调»] { required := [.«与商户发生交易纠纷»] },
    express .external .liability .user [.«由对应责任方赔偿»] { required := [.«配送中货物损坏灭失», .«商户或第三方配送原因»] },
    express .provider .duty .user [.«依规则积极配合追偿»] { required := [.«配送中货物损坏灭失», .«商户或第三方配送原因»] },
    express .user .permission .provider [.«反映并要求处理»] { required := [.«发现他人违法违约»] },
    express .user .claim .authority [.«经司法部门要求平台提供资料»]
      { required := [.«因平台交易与其他用户诉讼»] }]
    (needs := ["闪购平台规则"])

-- 真实资料 · 用户应注册使用时提供本人真实资料、保证安全有效可联系
def paragraph_3413 : Clause :=
  clause 3413 "3.3.1" "cbf14b5111ceef9e" [
    express .user .duty .provider [.«注册使用时提供本人真实资料», .«保证安全有效可联系»],
    express .user .duty .provider [.«及时更新资料»] { required := [.«资料实际变更»] },
    express .user .ban .provider [.«用他人资料注册»],
    express .provider .power .user [.«屏蔽地址或采取其他措施»] { alternatives := [.«虚假电话姓名地址», .«冒用他人信息»] }]

-- 交易与交付 · 用户原因不能当面交付还要求对方按约履行
def paragraph_3613 : Clause :=
  clause 3613 "3.3.2" "8a1bfb0c4fb461fe" [
    express .user .duty .provider [.«核实交易要素与收件信息»] { required := [.«下单»] },
    express .user .liability .provider [.«承担收货人行为与意思表示的后果»] { required := [.«指定他人收货»] },
    express .provider .effect .user [.«生成订单», .«平台流程功能与生效规则并入订单且同效»] { required := [.«平台达成交易»] },
    express .user .effect .provider [.«同意并入补充约定»] { required := [.«平台达成交易»] },
    express .user .duty .provider [.«及时接收通知并完成交付»] { required := [.«平台达成交易»] },
    express .user .liability .provider [.«自担迟收损坏丢失变质延用等风险»]
      { required := [.«用户通讯不畅等致无法当面交付», .«交易相对方已按约履行»] }]
    (needs := ["平台生效交易规则"])

-- 关闭订单 · 发现交易行为或订单违规或发现权义严重不对等等情形时，平台有权依规则关闭订单
def paragraph_4077 : Clause :=
  clause 4077 "3.3.3" "7d3a9feb2a742c9b" [
    express .provider .power .user [.«依规则关闭订单»]
      { alternatives := [.«发现交易行为或订单违规», .«发现权义严重不对等等情形»] },
    express .parties .effect .provider [.«订单自动解除与权义终止»]
      { required := [.«平台已关闭订单»],
        alternatives := [.«出现交易行为或订单违规», .«出现权义严重不对等等情形»] },
    express .external .noDuty .user [.«继续提供未供商品或服务»]
      { required := [.«平台已按本条关闭订单», .«尚未提供»],
        excluded := [.«规则另有明确约定»] },
    express .provider .effect .user [.«款项原路退回»]
      { required := [.«平台已按本条关闭订单», .«已支付»],
        excluded := [.«规则另有明确约定»] }]
    (needs := ["交易规则"])

-- 购买秩序 · 用户应基于真实需求购买
def paragraph_4389 : Clause :=
  clause 4389 "3.3.3@4389" "30b2537b8145aa55" [
    express .user .duty .provider [.«基于真实需求购买»],
    express .user .ban .provider [.«恶意购买维权等扰乱秩序»],
    express .provider .power .user [.«主动关闭相关订单»] { required := [.«发现扰乱交易秩序»] }]

-- 税费 · 交易或取得收费服务或使用闪购服务时，用户承担的责任为支付应纳税费及软硬件服务等费用
def paragraph_4501 : Clause :=
  clause 4501 "3.3.4" "004c784c17da0cb5" [
    express .user .liability .provider [.«支付应纳税费及软硬件服务等费用»]
      { alternatives := [.«交易», .«取得收费服务», .«使用闪购服务»] },
    express .provider .effect .user [.«仅为交易信息服务平台»]]

-- 评价责任 · 作出评价时，用户应评价客观真实且相关
def paragraph_4600 : Clause :=
  clause 4600 "3.3.5" "01fbe5c4b6046e71" [
    express .user .duty .provider [.«评价客观真实且相关»] { required := [.«作出评价»] },
    express .user .ban .provider [.«恶意评价», .«不当提升自己或降低商户信用», .«在评价中含低俗广告等禁止信息»],
    express .provider .power .user [.«删除等处置评价»]
      { alternatives := [.«评价违法», .«评价损害公益», .«评价违反平台规则»] }]
    (needs := ["闪购用户评价规则"])

-- 诚信合规 · 使用闪购服务时，用户应诚实守信遵法守规
def paragraph_4884 : Clause :=
  clause 4884 "3.3.6" "1fb1189dc67ee650" [
    express .user .duty .provider [.«诚实守信遵法守规»] { required := [.«使用闪购服务»] },
    express .user .ban .provider [.«从事所列违规行为»]] (needs := ["闪购平台规则"])

-- 账号注册 · 用户不得批量注册账号
def paragraph_4994 : Clause :=
  clause 4994 "3.3.6(1)" "f9333cd3be863120" [
    express .user .ban .provider [.«批量注册账号»]] (sources := [4884])

-- 虚假行为 · 用户不得虚假交易制单分享
def paragraph_5009 : Clause :=
  clause 5009 "3.3.6(2)" "d817f1fd9ac5c763" [
    express .user .ban .provider [.«虚假交易制单分享»]] (sources := [4884])

-- 评价滥用 · 用户不得恶意评论或借投诉差评威胁索要不当利益
def paragraph_5030 : Clause :=
  clause 5030 "3.3.6(3)" "62b8abeb6c2e3ffe" [
    express .user .ban .provider [.«恶意评论或借投诉差评威胁索要不当利益»]] (sources := [4884])

-- 交易滥用 · 用户不得无正当理由批量购退、利用漏洞牟利违规套现扰乱秩序
def paragraph_5065 : Clause :=
  clause 5065 "3.3.6(4)" "d4283822a4ecf3f5" [
    express .user .ban .provider [.«无正当理由批量购退», .«利用漏洞牟利违规套现扰乱秩序»]] (sources := [4884])

-- 公共利益 · 用户不得损害公益或违背公德
def paragraph_5127 : Clause :=
  clause 5127 "3.3.6(5)" "a6e3f00df5605632" [
    express .user .ban .provider [.«损害公益或违背公德»]] (sources := [4884])

-- 权利滥用 · 用户不得违反诚信滥用权利或侵害相关方权益
def paragraph_5150 : Clause :=
  clause 5150 "3.3.6(6)" "c4c7079e7940f18a" [
    express .user .ban .provider [.«违反诚信滥用权利或侵害相关方权益»]] (sources := [4884])

-- 其他违规 · 用户不得其他违法违规行为
def paragraph_5201 : Clause :=
  clause 5201 "3.3.6(7)" "12a8f719510a31f9" [
    express .user .ban .provider [.«其他违法违规行为»]] (sources := [4884])

-- 违规后果 · 出现所列违规时，用户承担的责任为承担相应法律责任
def paragraph_5230 : Clause :=
  clause 5230 "3.3.6@5230" "4d7b3a3a06792d82" [
    express .user .liability .provider [.«承担相应法律责任»] { required := [.«出现所列违规»] },
    express .user .liability .provider [.«赔偿平台商家或第三方损失»] { required := [.«出现所列违规», .«因此致损»] },
    express .provider .power .user [.«独立判断立即暂停终止部分或全部服务», .«锁定注销删除账号», .«依法依规采取其他措施»]
      { required := [.«出现所列违规»] }] (sources := [4884])
    (needs := ["闪购平台规则"])

-- 资料商业利用 · 用户不得商业利用平台资料
def paragraph_5377 : Clause :=
  clause 5377 "3.3.7" "3cefff812c6ccef6" [
    express .user .ban .provider [.«商业利用平台资料»],
    express .user .ban .provider [.«复制传播展示资料进行商业利用»] { excluded := [.«闪购事先书面同意»] }]

-- 信息退订 · 用户对应的效果为接受平台或伙伴发出的邮件信息
def paragraph_5465 : Clause :=
  clause 5465 "3.3.8" "0bcb1513a3a4bbaf" [
    express .user .effect .provider [.«接受平台或伙伴发出的邮件信息»],
    express .user .permission .provider [.«使用退订功能»] { required := [.«不愿接收此类信息»] }]

-- 纠纷询问 · 发生平台交易纠纷且申请调处且平台已审核时，平台有权向双方核实并将情况合理通知对方
def paragraph_5571 : Clause :=
  clause 5571 "4.1.1" "cb67e611289f2997" [
    express .provider .power .user [.«向双方核实并将情况合理通知对方»]
      { required := [.«发生平台交易纠纷», .«申请调处», .«平台已审核»] }]

-- 核查 · 平台有权查阅注册资料和交易行为
def paragraph_5705 : Clause :=
  clause 5705 "4.1.2" "430a6371f86d23e5" [
    express .provider .power .user [.«查阅注册资料和交易行为»],
    express .provider .power .user [.«依规定处理»]
      { required := [.«发现注册或交易违法违规»] }]
    (needs := ["闪购平台规则"])

-- 非个人信息许可 · 另行说明限定权利不移转句，许可受保护期限制
def paragraph_5785 : Clause :=
  clause 5785 "4.1.3" "79b1de972864a373" [
    express .user .effect .provider [.«信息权利不因上传发布转移»]
      { required := [.«非个人信息», .«提供发布或服务中形成»],
        excluded := [.«另有说明»] },
    express .provider .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«非个人信息», .«提供发布或服务中形成», .«法定保护期内»] },
    express .group .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«属相应关联公司», .«非个人信息», .«提供发布或服务中形成», .«法定保护期内»] }]

-- 平台维护 · 平台应在现有技术上维护平台正常运行
def paragraph_6048 : Clause :=
  clause 6048 "4.2.1" "c8f987fc84d93c0a" [
    express .provider .duty .user [.«在现有技术上维护平台正常运行»],
    express .provider .effort .user [.«提升改进交易技术»]]

-- 回复 · 注册使用中反映交易或注册问题时，平台应及时回复
def paragraph_6110 : Clause :=
  clause 6110 "4.2.2" "295c192d62d9df9c" [
    express .provider .duty .user [.«及时回复»] { required := [.«注册使用中反映交易或注册问题»] }]

-- 诉讼资料 · 因平台交易与其他用户诉讼且依法定程序要求，经司法部门或经行政部门时，平台应积极配合提供有关资料
def paragraph_6165 : Clause :=
  clause 6165 "4.2.3" "337863fba0269f8c" [
    express .provider .duty .user [.«积极配合提供有关资料»]
      { required := [.«因平台交易与其他用户诉讼», .«依法定程序要求»],
        alternatives := [.«经司法部门», .«经行政部门»] }]

-- 隐私政策 · 有收集信息功能时，平台应明示并取得同意
def paragraph_6256 : Clause :=
  clause 6256 "5.1" "c40b223a74768600" [
    express .provider .duty .user [.«明示并取得同意»] { required := [.«有收集信息功能»] },
    express .provider .effect .user [.«以政策告知目的方式范围查询更正及拒绝后果»],
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["闪购隐私权政策"])

-- 违约事由 · 服务使用中违法或违反主协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_6477 : Clause :=
  clause 6477 "6.1" "af7bf16bf65b326c" [
    express .user .effect .provider [.«视为违约»] { alternatives := [.«服务使用中违法», .«违反主协议», .«违反补充协议»] }]

-- 触法 · 服务使用中违法时，用户对应的效果为视为违约
def paragraph_6497 : Clause :=
  clause 6497 "6.1.1" "1983b584f9bc183b" [
    express .user .effect .provider [.«视为违约»] { required := [.«服务使用中违法»] }] (sources := [6477])

-- 违反条款 · 违反主协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_6524 : Clause :=
  clause 6524 "6.1.2" "e40b1566d1bf3955" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反主协议», .«违反补充协议»] }] (sources := [1114, 6477])

-- 异常解释 · 本文写作权利，后接未举证解释的后果。“否则”分别按任一项欠缺或两项均欠缺读，群体比对规则仍须另查
def paragraph_6547 : Clause :=
  clause 6547 "6.1.2@6547" "d3d69928e1255e90" [
    express .provider .power .user [.«依规则约定认定程序标准», .«比对用户与群体数据认定违约»],
    express .user .permission .provider [.«充分举证», .«合理解释»] { required := [.«用户数据异常»] },
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«合理解释»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证», .«合理解释»] } (reading := .bothResponsesMissing)]
    (needs := ["闪购平台规则"])

-- 内容违约 · 平台发布信息构成违约时，平台有权依规则立即删除或屏蔽相关信息、暂停使用查封或注销账户
def paragraph_6692 : Clause :=
  clause 6692 "6.2.1" "31ee5bd867a7b740" [
    express .provider .power .user [.«依规则立即删除或屏蔽相关信息», .«暂停使用查封或注销账户»]
      { required := [.«平台发布信息构成违约»] },
    express .provider .liability .user [.«承担法律明确规定责任»]
      { required := [.«法律明确规定平台担责»] }]
    (needs := ["闪购平台规则"])

-- 行为处置 · 行为构成违约，平台内实施或站外影响平台及用户时，平台有权限制参加活动、中止部分或全部服务
def paragraph_6798 : Clause :=
  clause 6798 "6.2.2" "4b3c05fcae6d2ee4" [
    express .provider .power .user [.«限制参加活动», .«中止部分或全部服务»]
      { required := [.«行为构成违约»],
        alternatives := [.«平台内实施», .«站外影响平台及用户»] },
    express .provider .power .user [.«查封账户», .«终止提供服务»]
      { required := [.«构成根本违约»] }]
    (needs := ["闪购平台规则"])

-- 主管机关 · 平台行为违法时，平台有权报告违法行为并提交使用记录等信息
def paragraph_6935 : Clause :=
  clause 6935 "6.2.3" "24c5c7f211396560" [
    express .provider .power .authority [.«报告违法行为并提交使用记录等信息»] { required := [.«平台行为违法»] }]

-- 赔偿追偿 · 用户行为致平台或关联公司损失时，用户承担的责任为赔偿全部直接商誉和间接损失
def paragraph_6996 : Clause :=
  clause 6996 "6.3" "2b9635e64edbbdcf" [
    express .user .liability .provider [.«赔偿全部直接商誉和间接损失»] { required := [.«用户行为致平台或关联公司损失»] },
    express .provider .claim .user [.«追偿全部损失»] { required := [.«因用户行为受第三人主张», .«已对第三人承担给付等义务»] },
    express .group .claim .user [.«追偿全部损失»]
      { required := [.«属相应关联公司», .«因用户行为受第三人主张», .«已对第三人承担给付等义务»] }]

-- 用户终止 · 下列三项各自成路
def paragraph_7167 : Clause :=
  clause 7167 "7.1" "78260c2898ab16bd" [] (reason := "下列三项各自成路")

-- 注销 · 满足公示注销条件且闪购账户注销时，用户有权终止协议
def paragraph_7189 : Clause :=
  clause 7189 "7.1.1" "3d8377cd264017c5" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示注销条件», .«闪购账户注销»] }] (sources := [7167])
    (needs := ["闪购公示注销条件"])

-- 生效前退出 · 变更生效前且停止使用且明示拒绝变更时，用户有权终止协议
def paragraph_7231 : Clause :=
  clause 7231 "7.1.2" "999f91e0d8de3fcb" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [7167])

-- 明示退出 · 明示不愿继续使用且符合平台终止条件时，用户有权终止协议
def paragraph_7262 : Clause :=
  clause 7262 "7.1.3" "6053c304f9c638dc" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«符合平台终止条件»] }] (sources := [7167])
    (needs := ["闪购终止条件"])

-- 闪购终止 · 列举可通知用户终止的情形
def paragraph_7299 : Clause :=
  clause 7299 "7.2" "a20f2f5330085e83" [] (reason := "列举可通知用户终止的情形")

-- 违约依据 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_7326 : Clause :=
  clause 7326 "7.2.1" "6bf109f7bae99b07" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [7299])

-- 违规查封 · 因盗号违禁欺诈扰序或不当牟利等被依规则查封时，平台有权通知终止协议
def paragraph_7358 : Clause :=
  clause 7358 "7.2.2" "40cc522eba5a3de5" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«因盗号违禁欺诈扰序或不当牟利等被依规则查封»] }] (sources := [7299])
    (needs := ["闪购平台规则"])

-- 反复违规 · 其他多次违规且情节严重且因此依规则查封时，平台有权通知终止协议
def paragraph_7431 : Clause :=
  clause 7431 "7.2.3" "218054c5ac59d34e" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他多次违规», .«情节严重», .«因此依规则查封»] }] (sources := [7299])
    (needs := ["闪购平台规则"])

-- 清理 · 账户依约注销等清理时，平台有权通知终止协议
def paragraph_7493 : Clause :=
  clause 7493 "7.2.4" "6fcd88726934b552" [
    express .provider .power .user [.«通知终止协议»] { required := [.«账户依约注销等清理»] }] (sources := [7299])

-- 严重侵害 · 在闪购平台，侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_7522 : Clause :=
  clause 7522 "7.2.5" "9c196ea7736dbdeb" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«在闪购平台»],
        alternatives := [.«侵害他人合法权益», .«其他严重违法违约»] }] (sources := [7299])

-- 法定其他 · 法律法规规定应终止服务时，平台有权通知终止协议
def paragraph_7558 : Clause :=
  clause 7558 "7.2.6" "c532fdd9e68d860f" [
    express .provider .power .user [.«通知终止协议»] { required := [.«法律法规规定应终止服务»] }] (sources := [7299])

-- 披露义务 · 原则性规定保留法规例外
def paragraph_7588 : Clause :=
  clause 7588 "7.3" "a2b36f5da9193a1d" [
    express .provider .noDuty .user [.«向用户或其指定方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法规另定»] }]

-- 存续权限 · 引出信息处理及违约追究
def paragraph_7642 : Clause :=
  clause 7642 "7.4" "48a1b3c50ae8f9d9" [] (reason := "引出信息处理及违约追究")

-- 依法留存 · 个人信息与其他内容分开
def paragraph_7665 : Clause :=
  clause 7665 "7.4.1" "707a86bfec1ae176" [
    express .provider .power .user [.«删除或匿名化个人信息»] { required := [.«协议终止», .«依适用法律要求»] },
    express .provider .permission .user [.«继续保存其他内容信息»]
      { required := [.«协议终止», .«符合法定期限方式»] }] (sources := [7642])

-- 违约存续 · 协议终止且存在过往违约时，平台有权继续追究违约责任
def paragraph_7740 : Clause :=
  clause 7740 "7.4.2" "709d6f91834d36fc" [
    express .provider .power .user [.«继续追究违约责任»]
      { required := [.«协议终止», .«存在过往违约»] }] (sources := [7642])

-- 责任范围 · 平台应履行法定基础保障
def paragraph_7784 : Clause :=
  clause 7784 "@7784" "18da358907613bfd" [
    express .provider .duty .user [.«履行法定基础保障»],
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«不可抗力所致», .«公共服务或第三方所致», .«善意管理下系统维护故障或数据安全等所致»] }]

-- 不可抗力 · 出现履行障碍瑕疵延期或变更且天灾罢工战争命令等不可抗力所致时，平台声明免于承担相应履约违约责任
def paragraph_7857 : Clause :=
  clause 7857 "八(1)" "74bd4a708f33d123" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«天灾罢工战争命令等不可抗力所致»] }] (sources := [7784])

-- 外部原因 · 出现履行障碍瑕疵延期或变更，公共供应网络等故障所致或第三人所致时，平台声明免于承担相应履约违约责任
def paragraph_7895 : Clause :=
  clause 7895 "八(2)" "f75da2d930323e9f" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«公共供应网络等故障所致», .«第三人所致»] }] (sources := [7784])

-- 善意管理 · 出现履行障碍瑕疵延期或变更且已尽善意管理，常规紧急维护所致或系统设备故障所致或网络信息数据安全等所致时，平台声明免于承担相应履约违约责任
def paragraph_7927 : Clause :=
  clause 7927 "八(3)" "aa42603d50e64ac6" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«已尽善意管理»],
        alternatives := [.«常规紧急维护所致», .«系统设备故障所致», .«网络信息数据安全等所致»] }] (sources := [7784])

-- 法律 · 双方对应的效果为适用中国法律
def paragraph_7988 : Clause :=
  clause 7988 "9.1" "ae7baefb5d8d379e" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 管辖可分 · 与平台服务有关争议时，双方对应的效果为双方协商
def paragraph_8058 : Clause :=
  clause 8058 "9.2" "ba266ba3d16a2f01" [
    express .parties .effect .provider [.«双方协商»] { required := [.«与平台服务有关争议»] },
    express .parties .permission .authority [.«向被告所在地法院起诉»] { required := [.«与平台服务有关争议», .«协商不成»] },
    express .parties .effect .provider [.«条款可分且其余效力执行力保留»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 咨询渠道 · 有问题或建议时，用户可联系闪购客服
def paragraph_8179 : Clause :=
  clause 8179 "9.3" "71592898ce09d5fc" [
    express .user .permission .provider [.«联系闪购客服»] { required := [.«有问题或建议»] }]

def agreement : Agreement where
  version := "alibaba-taobaoinstant-userservices-cn-64004acd5f80e021"
  operator := "上海拉扎斯信息科技有限公司"
  clauses := [
    paragraph_56, paragraph_78, paragraph_136, paragraph_290,
    paragraph_419, paragraph_553, paragraph_659, paragraph_937,
    paragraph_1023, paragraph_1114, paragraph_1287, paragraph_1538,
    paragraph_1593, paragraph_1794, paragraph_1960, paragraph_2183,
    paragraph_2284, paragraph_2534, paragraph_2732, paragraph_2900,
    paragraph_2954, paragraph_3112, paragraph_3186, paragraph_3413,
    paragraph_3613, paragraph_4077, paragraph_4389, paragraph_4501,
    paragraph_4600, paragraph_4884, paragraph_4994, paragraph_5009,
    paragraph_5030, paragraph_5065, paragraph_5127, paragraph_5150,
    paragraph_5201, paragraph_5230, paragraph_5377, paragraph_5465,
    paragraph_5571, paragraph_5705, paragraph_5785, paragraph_6048,
    paragraph_6110, paragraph_6165, paragraph_6256, paragraph_6477,
    paragraph_6497, paragraph_6524, paragraph_6547, paragraph_6692,
    paragraph_6798, paragraph_6935, paragraph_6996, paragraph_7167,
    paragraph_7189, paragraph_7231, paragraph_7262, paragraph_7299,
    paragraph_7326, paragraph_7358, paragraph_7431, paragraph_7493,
    paragraph_7522, paragraph_7558, paragraph_7588, paragraph_7642,
    paragraph_7665, paragraph_7740, paragraph_7784, paragraph_7857,
    paragraph_7895, paragraph_7927, paragraph_7988, paragraph_8058,
    paragraph_8179]

end Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd
