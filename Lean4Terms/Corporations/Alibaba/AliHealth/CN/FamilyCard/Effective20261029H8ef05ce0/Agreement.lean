import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliHealth.CN.FamilyCard.Effective20261029H8ef05ce0

open Lean4Terms.Agreements

-- 索引 · 双方对应的效果为索引词不影响条款含义及解释
def paragraph_63 : Clause :=
  clause 63 "@63" "b4a558db03a8f9ff" [
    express .parties .effect .provider [.«索引词不影响条款含义及解释»],
    express .user .advice .provider [.«阅读具体条文»]]

-- 阅读 · 拟点击同意或拟实际使用权益或拟受邀成为家庭成员时，用户应审阅协议并重点理解免责限责法律适用及争议条款
def paragraph_137 : Clause :=
  clause 137 "@137" "9a84a6095e6e0fca" [
    express .user .duty .provider [.«审阅协议并重点理解免责限责法律适用及争议条款»]
      { alternatives := [.«拟点击同意», .«拟实际使用权益», .«拟受邀成为家庭成员»] },
    express .provider .duty .user [.«以粗体下划线标识免责限责»],
    express .user .permission .provider [.«向客服咨询»] { required := [.«对协议有疑问»] }]

-- 开通 · 按提示阅读同意并完成开通或实际开始使用全家卡权益时，用户对应的效果为视为阅读理解并全盘接受达成合意且成为会员
def paragraph_289 : Clause :=
  clause 289 "@289" "46ea841839eecbf8" [
    express .user .effect .provider [.«视为阅读理解并全盘接受达成合意且成为会员»]
      { alternatives := [.«按提示阅读同意并完成开通», .«实际开始使用全家卡权益»] },
    express .user .duty .provider [.«立即停止开通»] { required := [.«不同意任一约定»] },
    express .user .ban .provider [.«使用相关权益»] { required := [.«不同意任一约定»] }]

-- 范围 · 双方对应的效果为用户与提供者共同签约并纳入已公布适用全体会员的规则、全部条款规则不可分且效力相同
def paragraph_465 : Clause :=
  clause 465 "@465" "1a3a2a14b21f6e04" [
    express .parties .effect .provider [.«用户与提供者共同签约并纳入已公布适用全体会员的规则», .«全部条款规则不可分且效力相同»],
    express .provider .duty .user [.«依法定程序公布生效»]
      { required := [.«后续完善服务条款规则»] }]
    (needs := ["全家卡服务条款及规则"])

-- 淘宝 · 综合平台含淘宝网天猫等网站与客户端，覆盖网购旅行及闲置交易等
def paragraph_632 : Clause :=
  clause 632 "1.1" "04c565623cfe88d3" [] (needs := ["淘宝平台服务协议@T"]) (reason := "综合平台含淘宝网天猫等网站与客户端，覆盖网购旅行及闲置交易等")

-- 闪购 · 含饿了么网站、各系统移动客户端与小程序等媒介
def paragraph_723 : Clause :=
  clause 723 "1.2" "dda1363d631ea00b" [] (needs := ["淘宝闪购用户服务协议@ASG"]) (reason := "含饿了么网站、各系统移动客户端与小程序等媒介")

-- 主体 · 相关主体对应的效果为大药房公司及关联方提供会员权益
def paragraph_828 : Clause :=
  clause 828 "1.3" "559a5159210d60ec" [
    express .group .effect .provider [.«大药房公司及关联方提供会员权益»]]

-- 资格 · 淘宝及闪购交易使用记录良好且符合开通条件且同意本协议且经允许方式取得会员资格时，用户对应的效果为符合本协议会员定义
def paragraph_917 : Clause :=
  clause 917 "1.4" "abbfe7c2fa0ec6cd" [
    express .user .effect .provider [.«符合本协议会员定义»]
      { required := [.«淘宝及闪购交易使用记录良好», .«符合开通条件», .«同意本协议», .«经允许方式取得会员资格»] }]
    (needs := ["开通流程及前台名称"])

-- 权益 · 平台对应的效果为含淘宝闪购可用专属权益与第三方联名权益、随业务调整迭代
def paragraph_1036 : Clause :=
  clause 1036 "1.5" "8783b3496c1d18cb" [
    express .provider .effect .user [.«含淘宝闪购可用专属权益与第三方联名权益», .«随业务调整迭代»],
    express .user .permission .provider [.«查阅具体权益»],
    express .parties .effect .provider [.«新增更新权益适用本协议»] { excluded := [.«另有特殊说明»] },
    express .provider .duty .user [.«经产品页面通知并公告»]
      { required := [.«权益更新调整»] }]
    (needs := ["阿里健康全家卡会员权益规则@AHR"])

-- 服务 · 指保障会员取得及使用各项权益的服务
def paragraph_1381 : Clause :=
  clause 1381 "1.6" "e222c47e131bea10" [] (reason := "指保障会员取得及使用各项权益的服务")

-- 积分 · 平台对应的效果为按规则向会员发放或转入主卡积分
def paragraph_1438 : Clause :=
  clause 1438 "1.7" "dd801838b3d7577d" [
    express .provider .effect .user [.«按规则向会员发放或转入主卡积分»],
    express .user .permission .provider [.«抵扣符合条件商品价款»] { required := [.«主卡账户», .«指定交易场景»] },
    express .user .ban .provider [.«提现转让或转赠健康守护金», .«非主卡账户使用守护金»]]
    (needs := ["全家卡会员权益规则@AHR", "积分页面"])

-- 绑定 · 主卡已邀请且成员已确认时，用户对应的效果为受邀成员确认后绑定为家庭账户
def paragraph_1593 : Clause :=
  clause 1593 "1.8" "b7ecab8a8eba37d6" [
    express .user .effect .provider [.«受邀成员确认后绑定为家庭账户»] { required := [.«主卡已邀请», .«成员已确认»] },
    express .user .effect .provider [.«授权成员绑定后消耗共享权益»] { required := [.«主卡已邀请»] },
    express .user .permission .provider [.«查询相关权益消耗情况»] { required := [.«主卡已邀请»] },
    express .provider .priority .user [.«以规则及产品页界定绑定次数和共享范围»]
      (takesPriority := ["一般共享说明"])]
    (needs := ["一般共享说明", "全家卡会员权益规则@AHR"])

-- 加赠 · 特定会籍有效期内且指定自营店合格充值，主卡账户或绑定家庭成员账户时，用户可获得额外充值膨胀金
def paragraph_1742 : Clause :=
  clause 1742 "1.9" "7432be4232951852" [
    express .user .permission .provider [.«获得额外充值膨胀金»]
      { required := [.«特定会籍有效期内», .«指定自营店合格充值»],
        alternatives := [.«主卡账户», .«绑定家庭成员账户»] },
    express .provider .effect .user [.«膨胀金随本金和常规赠金到账无须单领»] { required := [.«符合加赠条件»] },
    express .provider .priority .user [.«以充值页定加赠额比例及档位»] (takesPriority := ["其他加赠描述"]),
    express .user .effect .provider [.«充值金与全家卡独立且赠金入充值金体系»]]
    (needs := ["其他加赠描述", "健康自营充值金使用规则@AHC", "充值页面"])

-- 到期 · 用户对应的效果为加赠按充值规则定范围顺序及期限、购买充值退款依相应协议规则页面
def paragraph_1992 : Clause :=
  clause 1992 "1.9@1992" "ee8635eca34d2081" [
    express .user .effect .provider [.«加赠按充值规则定范围顺序及期限», .«购买充值退款依相应协议规则页面»],
    express .user .effect .provider [.«到期不再获新加赠»] { required := [.«会籍到期»] },
    express .user .effect .provider [.«既有加赠按充值规则使用或失效»]
      { required := [.«会籍到期», .«膨胀金已到账»] }] (sources := [1742])
    (needs := ["健康自营充值金使用规则@AHC", "充值页面"])

-- 选择 · 交易使用记录良好，淘宝平台用户或淘宝闪购平台用户时，用户对应的效果为可获取开通资格
def paragraph_2130 : Clause :=
  clause 2130 "2.1" "63d854535673942b" [
    express .user .effect .provider [.«可获取开通资格»]
      { required := [.«交易使用记录良好»],
        alternatives := [.«淘宝平台用户», .«淘宝闪购平台用户»] },
    express .user .power .provider [.«选择是否开通含续费重开»] { excluded := [.«已经开通成功»] },
    express .provider .power .user [.«接受或拒绝开通申请»] { excluded := [.«已经开通成功»] }]

-- 能力 · 开通及使用全家卡时，用户应始终具备完全权利及行为能力和实际签履约能力
def paragraph_2239 : Clause :=
  clause 2239 "2.2" "7bc8d4b276eaa93c" [
    express .user .duty .provider [.«始终具备完全权利及行为能力和实际签履约能力»] { required := [.«开通及使用全家卡»] }]

-- 双平台 · 为开通及完整使用时，用户应注册淘宝及闪购两个平台
def paragraph_2315 : Clause :=
  clause 2315 "2.3" "df2470658c79afb8" [
    express .user .duty .provider [.«注册淘宝及闪购两个平台»] { required := [.«为开通及完整使用»] },
    express .user .duty .provider [.«遵守淘宝及闪购用户协议»] { required := [.«使用全家卡»] },
    express .user .effect .provider [.«无法使用相关会员权益»]
      { required := [.«违反平台协议或有效规则», .«因此任一平台账号冻结关闭或停服»] },
    express .user .liability .provider [.«自行承担相关损失»] { required := [.«违规导致平台停用致损»] },
    express .user .ban .provider [.«据此要求赔偿补偿或退款»]
      { required := [.«违规导致平台停用致损»] }]
    (needs := ["淘宝平台服务协议@T", "淘宝闪购用户服务协议@ASG"])

-- 付款 · 申请开通时，平台可能要求付费才可开通
def paragraph_2508 : Clause :=
  clause 2508 "2.4" "e6b9982cdae28cbc" [
    express .provider .possibility .user [.«要求付费才可开通»] { required := [.«申请开通»] },
    express .provider .priority .user [.«采用公布页和开通时有效计费标准»] (takesPriority := ["一般计费说明"]),
    express .user .duty .provider [.«核对规则期限及会员费»] { required := [.«付款前»] },
    express .provider .effect .user [.«不支持退会员费»]
      { required := [.«已付会员费»] }]
    (needs := ["一般计费说明", "购买及开通页面"])

-- 优惠 · 平台可能按活动限制给予折扣或时长
def paragraph_2669 : Clause :=
  clause 2669 "2.4@2669" "47d0da1364e5ed62" [
    express .provider .possibility .user [.«按活动限制给予折扣或时长»],
    express .user .possibility .provider [.«不适用优惠或因操作提前失效»],
    express .user .duty .provider [.«选择及操作前审阅理解相关规则»]
      { required := [.«选择优惠»] }]
    (needs := ["优惠活动规则"])

-- 调价 · 权益或市场业务变化时，平台可能调整会费或提供并收取增值费
def paragraph_2828 : Clause :=
  clause 2828 "2.4@2828" "7ac1f6d430a51d80" [
    express .provider .possibility .user [.«调整会费或提供并收取增值费»] { required := [.«权益或市场业务变化»] },
    express .provider .effect .user [.«会费调整公布日起生效», .«原已开通当期不受影响»] { required := [.«调整会员费»] },
    express .user .duty .provider [.«按调整后有效标准支付»] { required := [.«调价生效后续费»] },
    express .provider .duty .user [.«收费前适当通知具体标准»] { required := [.«拟收增值服务费»] },
    express .user .power .provider [.«拒绝收费增值项目»]]

-- 卡别 · 平台可能不同卡型配置不同权益
def paragraph_3010 : Clause :=
  clause 3010 "2.4@3010" "70702d023b15f8d0" [
    express .provider .possibility .user [.«不同卡型配置不同权益»],
    express .user .duty .provider [.«购买使用前阅读权益规则和页面»]] (needs := ["全家卡会员权益规则@AHR", "产品页面"])

-- 估值 · 展示权益估值时，平台对应的效果为参考地区公开实售价且假定有效期满足条件用尽估值、不保证个体获得展示数额
def paragraph_3074 : Clause :=
  clause 3074 "2.4@3074" "073ae08f44395dec" [
    express .provider .effect .user [.«参考地区公开实售价且假定有效期满足条件用尽估值», .«不保证个体获得展示数额»]
      { required := [.«展示权益估值»] },
    express .user .ban .provider [.«以未充分使用导致优惠减少要求补偿»]]

-- 迁移 · 原闪购健康卡有效且依原规则转入时，平台有权按业务发展运营调整迁移后权益
def paragraph_3254 : Clause :=
  clause 3254 "2.5" "8afc937a0bcca173" [
    express .provider .power .user [.«按业务发展运营调整迁移后权益»] { required := [.«原闪购健康卡有效», .«依原规则转入»] },
    express .provider .priority .user [.«以完成变更时实时页为准并纳入协议»]
      { required := [.«依原规则转入»] }
      (takesPriority := ["原权益范围条件"])]
    (needs := ["原权益范围条件", "原健康卡迁移规则"])

-- 标识 · 已成功开通且会籍有效时，平台对应的效果为在淘宝及闪购部分页面向公众披露会员身份
def paragraph_3417 : Clause :=
  clause 3417 "2.6" "4c1981986e22935e" [
    express .provider .effect .user [.«在淘宝及闪购部分页面向公众披露会员身份»] { required := [.«已成功开通», .«会籍有效»] }]

-- 具体规则 · 平台适用顺序为依开卡页按卡型定期限
def paragraph_3518 : Clause :=
  clause 3518 "3.1" "8df73decc087fc5d" [
    express .provider .priority .user [.«依开卡页按卡型定期限»] (takesPriority := ["一般期限说明"]),
    express .user .effect .provider [.«期限自开通起算»],
    express .user .duty .provider [.«续费或重新申请»] { required := [.«期满拟继续享受»] },
    express .provider .possibility .user [.«设置权益特殊期限及取得使用消耗规则»],
    express .provider .priority .user [.«特殊权益使用规则优先»]
      { required := [.«具体权益规则与协议不一致»] }
      (takesPriority := ["本会员协议一般约定"]),
    express .parties .effect .provider [.«纳入具体权益补充规则»]
      { required := [.«有具体权益规则»] }]
    (needs := ["一般期限说明", "本会员协议一般约定", "全家卡会员权益规则@AHR", "开卡页面"])

-- 联名 · 相关主体对应的效果为第三方实际提供联名内容
def paragraph_3802 : Clause :=
  clause 3802 "3.2" "df0ab0c0221ca619" [
    express .group .effect .provider [.«第三方实际提供联名内容»],
    express .provider .effect .user [.«按第三方合法授权展示介绍»]]

-- 激活 · 使用附激活绑定条件的权益时，用户应激活或绑定第三方账户
def paragraph_3882 : Clause :=
  clause 3882 "3.2.1" "2f78ad669a27f5b0" [
    express .user .duty .provider [.«激活或绑定第三方账户»] { required := [.«使用附激活绑定条件的权益»] },
    express .provider .effect .user [.«不构成提供者违约»] { required := [.«未激活绑定致无法使用»] },
    express .provider .noDuty .user [.«退费或提供服务补偿»]
      { required := [.«未激活绑定致无法使用»] }]
    (needs := ["权益操作页"])

-- 地域 · 平台尽力合理努力扩大供应商范围
def paragraph_4017 : Clause :=
  clause 4017 "3.2.1@4017" "6b35ca6bc7d3bb61" [
    express .provider .effort .user [.«合理努力扩大供应商范围»],
    express .provider .noDuty .user [.«保证本地权益全国覆盖»],
    express .provider .priority .user [.«地域范围依产品页面»]
      (takesPriority := ["一般地域描述"])]
    (needs := ["一般地域描述"])

-- 分工 · 平台对应的效果为仅提供取得资格无权代为授权保证支持
def paragraph_4096 : Clause :=
  clause 4096 "3.2.2" "8f7ceef6097e926f" [
    express .provider .effect .user [.«仅提供取得资格无权代为授权保证支持»],
    express .parties .effect .provider [.«用户与实际第三方达成权益服务约定»],
    express .provider .noDuty .user [.«保证第三方权益稳定持续有效»],
    express .user .permission .provider [.«向全家卡提供者咨询»] { required := [.«资格获取有疑问或需求»] },
    express .provider .effort .user [.«积极协调解决»] { required := [.«资格获取有疑问或需求»] },
    express .user .permission .external [.«向第三方咨询或协商解决»]
      { alternatives := [.«取得资格后有使用问题», .«使用引起争议»] }]
    (needs := ["第三方服务约定"])

-- 信息 · 会员与合作方的信息处理分列下三项
def paragraph_4447 : Clause :=
  clause 4447 "3.2.3" "ef588a5ae93af5e1" [] (reason := "会员与合作方的信息处理分列下三项")

-- 状态 · 核销第三方权益或使用第三方权益时，平台对应的效果为向合作方提供开通状态及时间用于判资格提醒或发放
def paragraph_4497 : Clause :=
  clause 4497 "3.2.3(1)" "8d9a70ae09c297b6" [
    express .provider .effect .user [.«向合作方提供开通状态及时间用于判资格提醒或发放»]
      { alternatives := [.«核销第三方权益», .«使用第三方权益»] }] (sources := [4447])

-- 传递 · 向第三方提供有限信息时，平台应基于具体授权和第三方隐私政策且限服务必需最小范围
def paragraph_4611 : Clause :=
  clause 4611 "3.2.3(2)" "c27e0545c7b1950b" [
    express .provider .duty .user [.«基于具体授权和第三方隐私政策且限服务必需最小范围»] { required := [.«向第三方提供有限信息»] },
    express .user .permission .provider [.«停止使用第三方服务»] { required := [.«不希望第三方获得信息»] },
    express .provider .duty .user [.«停止向第三方传递信息»]
      { required := [.«收到第三方停止通知»] }] (sources := [4447])
    (needs := ["第三方协议及隐私政策"])

-- 记录 · 用于权益获取状态协调及安全验证时，平台对应的效果为收集绑定手机号三方账号激活状态原卡等级及期限、向三方收集消耗核销金额及淘宝闪购订单
def paragraph_4748 : Clause :=
  clause 4748 "3.2.3(3)" "c284f8df96f5ae63" [
    express .provider .effect .user [.«收集绑定手机号三方账号激活状态原卡等级及期限», .«向三方收集消耗核销金额及淘宝闪购订单»]
      { required := [.«用于权益获取状态协调及安全验证»] }] (sources := [4447])

-- 更新 · 平台对应的效果为为改善体验更新界面增删服务功能
def paragraph_4969 : Clause :=
  clause 4969 "3.3" "b9ef0fb657d30f50" [
    express .provider .effect .user [.«为改善体验更新界面增删服务功能»],
    express .parties .effect .provider [.«变更后仍适用本协议»] { excluded := [.«另有特殊说明»] }]

-- 本人 · 排除明确允许绑定家庭共享时，用户不得非本人使用会员权益
def paragraph_5060 : Clause :=
  clause 5060 "3.4" "560e359d83bcbb58" [
    express .user .ban .provider [.«非本人使用会员权益»] { excluded := [.«明确允许绑定家庭共享»] },
    express .user .possibility .provider [.«需相应平台身份账号»],
    express .provider .effect .user [.«启动安全验证并不定期发送流程»] { required := [.«取得第三方联名权益»] },
    express .user .permission .provider [.«正常使用相应联名权益»] { required := [.«按提示登录验证通过»] },
    express .user .duty .provider [.«自设并保管相应账号密码及生物特征»]]

-- 他用 · 用户被建议不将账户交他人使用
def paragraph_5357 : Clause :=
  clause 5357 "3.5" "77ceffda02ca4e7c" [
    express .user .advice .provider [.«不将账户交他人使用»],
    express .provider .effect .user [.«默认账户操作为本人行为»],
    express .user .liability .provider [.«与实际使用者自担后果»] { required := [.«交由他人使用»] }]

-- 不当 · 用户应合理使用会员服务
def paragraph_5512 : Clause :=
  clause 5512 "3.6" "2e30c8d7a94bf0ed" [
    express .user .duty .provider [.«合理使用会员服务»],
    express .user .ban .provider [.«利用会员服务盈利或非法获利», .«转让转移或出借会员服务权益»],
    express .provider .effect .user [.«取消资格并回收已发权益»] { required := [.«合理怀疑不当使用服务»] },
    express .user .ban .provider [.«要求退还会员费»] { required := [.«合理怀疑不当使用服务»] },
    express .user .liability .provider [.«承担不当使用行为和后果»] { required := [.«实际不当使用»] },
    express .provider .power .user [.«追偿»] { required := [.«不当使用致公司或关联方损失»] }]

-- 诚信 · 用户应获取及使用时遵守诚信
def paragraph_5756 : Clause :=
  clause 5756 "3.7" "351098e9b25b7b18" [
    express .user .duty .provider [.«获取及使用时遵守诚信»],
    express .provider .possibility .user [.«拒绝开通或停终服务或全部部分取消暂停权益»]
      { alternatives := [.«合理怀疑不正当开通», .«合理怀疑非个人消费使用», .«合理怀疑其他违反诚信行为»] },
    express .user .ban .provider [.«要求退换已付会员费»]
      { alternatives := [.«合理怀疑不正当开通», .«合理怀疑非个人消费使用», .«合理怀疑其他违反诚信行为»] }]

-- 开通 · 用户不得不正当或违反诚信开通
def paragraph_5910 : Clause :=
  clause 5910 "3.7(1)" "527242391f17770f" [
    express .user .ban .provider [.«不正当或违反诚信开通»]] (sources := [5756])

-- 用途 · 用户不得将所获商品或服务用于非个人消费使用
def paragraph_5961 : Clause :=
  clause 5961 "3.7(2)" "2f3c2e7c06249921" [
    express .user .ban .provider [.«将所获商品或服务用于非个人消费使用»]] (sources := [5756])

-- 兜底 · 用户不得其他违反诚信行为
def paragraph_5992 : Clause :=
  clause 5992 "3.7(3)" "06afedb17ec663ad" [
    express .user .ban .provider [.«其他违反诚信行为»]] (sources := [5756])

-- 限制 · 平台可能依权益特性限制范围次数额度条件频次及期限、设置折扣商品限购、合计家庭共享额度
def paragraph_6010 : Clause :=
  clause 6010 "3.8" "6c638c66b31a77b0" [
    express .provider .possibility .user [.«依权益特性限制范围次数额度条件频次及期限», .«设置折扣商品限购», .«合计家庭共享额度»],
    express .provider .priority .user [.«依权益规则与明示页面定计算及限制»]
      (takesPriority := ["一般说明"])]
    (needs := ["一般说明", "全家卡会员权益规则@AHR"])

-- 终止 · 会籍到期，排除已续费或已重开时，用户对应的效果为会员服务终止
def paragraph_6167 : Clause :=
  clause 6167 "4.1" "c7cbb256ab95de0b" [
    express .user .effect .provider [.«会员服务终止»]
      { required := [.«会籍到期»],
        excluded := [.«已续费», .«已重开»] },
    express .user .effect .provider [.«对应会员权益失效»]
      { required := [.«会籍到期»],
        excluded := [.«已续费», .«已重开», .«发放时另有说明»] },
    express .provider .priority .user [.«采用发放时具体权益说明»]
      { required := [.«会籍到期», .«发放时另有说明»],
        excluded := [.«已续费», .«已重开»] }
      (takesPriority := ["期满一般失效"])]
    (needs := ["期满一般失效"])

-- 违约 · 用户应遵守使用规则和限制并履行约定义务
def paragraph_6251 : Clause :=
  clause 6251 "4.2" "d04a3fe70dd70f18" [
    express .user .duty .provider [.«遵守使用规则和限制并履行约定义务»],
    express .provider .power .user [.«视违约情况中止终止或解除协议»] { required := [.«违反本协议»] }]

-- 会费 · 当期会籍生效时，平台对应的效果为软件系统即时交付且持续供应权益
def paragraph_6363 : Clause :=
  clause 6363 "4.3" "ba757b96c5638910" [
    express .provider .effect .user [.«软件系统即时交付且持续供应权益»] { required := [.«当期会籍生效»] },
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«下列原因致会员服务中止或终止»],
        excluded := [.«全家卡退卡规则另有说明»] },
    express .provider .priority .user [.«退卡特别说明优先»]
      { required := [.«下列原因致会员服务中止或终止», .«全家卡退卡规则另有说明»] }
      (takesPriority := ["本款不退费约定"])]
    (needs := ["本款不退费约定", "全家卡退卡规则"])

-- 放弃 · 导致会员服务停止，自身原因未及时使用或主动放弃权益，排除全家卡退卡规则另有说明时，用户不得要求退部分或全部会费
def paragraph_6554 : Clause :=
  clause 6554 "4.3(1)" "1cab2e31ffb9aac4" [
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«导致会员服务停止»],
        alternatives := [.«自身原因未及时使用», .«主动放弃权益»],
        excluded := [.«全家卡退卡规则另有说明»] }] (sources := [6363])

-- 淘宝 · 导致会员服务停止且淘宝依约注销账户终止资格，排除全家卡退卡规则另有说明时，用户不得要求退部分或全部会费
def paragraph_6590 : Clause :=
  clause 6590 "4.3(2)" "a77aca436f1a5911" [
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«导致会员服务停止», .«淘宝依约注销账户终止资格»],
        excluded := [.«全家卡退卡规则另有说明»] }] (sources := [6363])
    (needs := ["淘宝平台服务协议@T"])

-- 闪购 · 导致会员服务停止且闪购依约注销账户终止资格，排除全家卡退卡规则另有说明时，用户不得要求退部分或全部会费
def paragraph_6634 : Clause :=
  clause 6634 "4.3(3)" "c73830fdccb96efa" [
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«导致会员服务停止», .«闪购依约注销账户终止资格»],
        excluded := [.«全家卡退卡规则另有说明»] }] (sources := [6363])
    (needs := ["淘宝闪购用户服务协议@ASG"])

-- 变动 · 导致会员服务停止且因正常变动要求主动退出，排除全家卡退卡规则另有说明时，用户不得要求退部分或全部会费
def paragraph_6684 : Clause :=
  clause 6684 "4.3(4)" "f5ca5dab23db0997" [
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«导致会员服务停止», .«因正常变动要求主动退出»],
        excluded := [.«全家卡退卡规则另有说明»] }] (sources := [6363])

-- 三方 · 导致会员服务停止且与第三方约定致无法享受联名权益，排除全家卡退卡规则另有说明时，用户不得要求退部分或全部会费
def paragraph_6733 : Clause :=
  clause 6733 "4.3(5)" "26eab47470179f5a" [
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«导致会员服务停止», .«与第三方约定致无法享受联名权益»],
        excluded := [.«全家卡退卡规则另有说明»] }] (sources := [6363])

-- 根本违约 · 违法违约欺诈滥用或损害等构成根本违约且无法继续履行而终止，排除全家卡退卡规则另有说明时，用户不得要求退部分或全部会费
def paragraph_6779 : Clause :=
  clause 6779 "4.3(6)" "e6bcc7811099ff5d" [
    express .user .ban .provider [.«要求退部分或全部会费»]
      { required := [.«违法违约欺诈滥用或损害等构成根本违约», .«无法继续履行而终止»],
        excluded := [.«全家卡退卡规则另有说明»] }] (sources := [6363])

-- 供方 · 业务发展调整等无法继续服务时，平台应至少提前三十天通知终止协议
def paragraph_6859 : Clause :=
  clause 6859 "4.4" "41d17e29cd8f4d05" [
    express .provider .duty .user [.«至少提前三十天通知终止协议»] { required := [.«业务发展调整等无法继续服务»] },
    express .provider .duty .user [.«依已核销权益及剩余期限按比例退款»] { required := [.«供方自身原因无法续供»] }]

-- 存续 · 协议终止时，双方对应的效果为终止前既有权利义务不受影响
def paragraph_6962 : Clause :=
  clause 6962 "4.5" "eaa5a5ab02a8dc03" [
    express .parties .effect .provider [.«终止前既有权利义务不受影响»] { required := [.«协议终止»] },
    express .user .liability .provider [.«赔偿相关损失或费用含合理律师及取证费»] { required := [.«因用户原因引起索赔处罚等»] },
    express .provider .power .user [.«要求公开媒体声明消除影响»] { required := [.«个人行为损害商誉»] }]

-- 限责 · 平台尽力尽最大努力保障服务技术信息安全有效准确可靠
def paragraph_7116 : Clause :=
  clause 7116 "5.1" "a7a7816d29df9eb7" [
    express .provider .effort .user [.«尽最大努力保障服务技术信息安全有效准确可靠»]]

-- 外力 · 不可抗力因素造成履约障碍瑕疵延后或变更时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_7232 : Clause :=
  clause 7232 "5.1.1" "be624314bcb33686" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«不可抗力因素造成履约障碍瑕疵延后或变更»] }] (sources := [7116])

-- 公服 · 电信调整或网络故障等公共服务因素造成履约障碍等时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_7278 : Clause :=
  clause 7278 "5.1.2" "c914468107b12c0d" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«电信调整或网络故障等公共服务因素造成履约障碍等»] }] (sources := [7116])

-- 设备 · 用户设备软件系统硬件线路故障致履约障碍等或非协议方式使用致履约障碍等时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_7312 : Clause :=
  clause 7312 "5.1.3" "be01415860dfff42" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { alternatives := [.«用户设备软件系统硬件线路故障致履约障碍等», .«非协议方式使用致履约障碍等»] }] (sources := [7116])

-- 维护 · 已善意管理且紧急设备系统故障维护或网络信息数据安全等致履约障碍时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_7367 : Clause :=
  clause 7367 "5.1.4" "0301de923d22555b" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«已善意管理», .«紧急设备系统故障维护或网络信息数据安全等致履约障碍»] }] (sources := [7116])

-- 上限 · 供方原因致会员服务异常中断或不可用时，平台对应的效果为最高赔偿不超实际收取相关服务费总额
def paragraph_7412 : Clause :=
  clause 7412 "5.2" "08556081efc2e02c" [
    express .provider .effect .user [.«最高赔偿不超实际收取相关服务费总额»] { required := [.«供方原因致会员服务异常中断或不可用»] }]

-- 家庭 · 选择绑定家庭成员时，平台对应的效果为收集家庭账户名称
def paragraph_7513 : Clause :=
  clause 7513 "6.1" "3a87b6c845730d5c" [
    express .provider .effect .user [.«收集家庭账户名称»] { required := [.«选择绑定家庭成员»] },
    express .user .permission .provider [.«随时修改家庭账户名称及编辑成员昵称备注»] { required := [.«家庭账户创建人»] },
    express .provider .possibility .user [.«收集昵称头像及用户识别码供展示和校验»] { required := [.«选择加入他人家庭账户»] }]

-- 联系 · 平台对应的效果为收集使用个人信息提升体验
def paragraph_7659 : Clause :=
  clause 7659 "6.2" "887f6347564a0043" [
    express .provider .effect .user [.«收集使用个人信息提升体验»],
    express .provider .permission .user [.«以短信电话推送等发送权益营销及扣费等提醒»],
    express .user .power .provider [.«随时联系客服取消授权»],
    express .provider .effect .user [.«终止相关服务»] { required := [.«已取消本条授权»] }]

-- 目的 · 平台应在合法正当必要范围收集使用
def paragraph_7797 : Clause :=
  clause 7797 "6.3" "0994bdc011e9a218" [
    express .provider .duty .user [.«在合法正当必要范围收集使用»],
    express .provider .duty .user [.«再次告知并征同意»] { required := [.«超声明目的收集使用»] }]

-- 保存 · 平台应采取组织和技术保护措施、按实现目的所需最短期限保留
def paragraph_7872 : Clause :=
  clause 7872 "6.4" "34d0d903c578e00a" [
    express .provider .duty .user [.«采取组织和技术保护措施», .«按实现目的所需最短期限保留»],
    express .provider .duty .user [.«按适用法彻底删除或匿名化»] { required := [.«已超保留期»] }]

-- 答复 · 用户可向保护负责人邮箱提出信息疑问投诉
def paragraph_8002 : Clause :=
  clause 8002 "6.5" "0d91c510f74dc51e" [
    express .user .permission .provider [.«向保护负责人邮箱提出信息疑问投诉»],
    express .provider .duty .user [.«十五天内答复»] { required := [.«收到个人信息问题或投诉请求»] }]

-- 修改 · 平台有权按法规变化及秩序和权益保护需要修改协议
def paragraph_8095 : Clause :=
  clause 8095 "7.1" "60f36c1dea82c383" [
    express .provider .power .user [.«按法规变化及秩序和权益保护需要修改协议»],
    express .provider .duty .user [.«经法定或约定程序通知»] { required := [.«修改本协议»] },
    express .provider .effect .user [.«变更依法生效»] { required := [.«修改本协议»] }]

-- 试用 · 平台可能向特定用户提供试用或临时服务
def paragraph_8247 : Clause :=
  clause 8247 "7.2" "530f5360325cfe44" [
    express .provider .possibility .user [.«向特定用户提供试用或临时服务»],
    express .parties .effect .provider [.«试用临时服务受本协议约束»] { excluded := [.«具体服务另有说明»] },
    express .user .power .provider [.«随时通过账户选择试期满不转会员»] { required := [.«试用用户»] }]

-- 保留 · 未坚持或强制要求严格遵守时，平台对应的效果为不构成放弃任何权利
def paragraph_8355 : Clause :=
  clause 8355 "7.3" "b1bc55ee0e1166eb" [
    express .provider .effect .user [.«不构成放弃任何权利»] { required := [.«未坚持或强制要求严格遵守»] }]

-- 咨询 · 页尾列全家卡客服电话
def paragraph_8393 : Clause :=
  clause 8393 "7.4" "4aafbcfbffbc41ff" [] (reason := "页尾列全家卡客服电话")

def agreement : Agreement where
  version := "alibaba-alihealth-familycard-cn-8ef05ce01cce244e"
  operator := "阿里健康大药房医药连锁有限公司及其关联方"
  clauses := [
    paragraph_63, paragraph_137, paragraph_289, paragraph_465,
    paragraph_632, paragraph_723, paragraph_828, paragraph_917,
    paragraph_1036, paragraph_1381, paragraph_1438, paragraph_1593,
    paragraph_1742, paragraph_1992, paragraph_2130, paragraph_2239,
    paragraph_2315, paragraph_2508, paragraph_2669, paragraph_2828,
    paragraph_3010, paragraph_3074, paragraph_3254, paragraph_3417,
    paragraph_3518, paragraph_3802, paragraph_3882, paragraph_4017,
    paragraph_4096, paragraph_4447, paragraph_4497, paragraph_4611,
    paragraph_4748, paragraph_4969, paragraph_5060, paragraph_5357,
    paragraph_5512, paragraph_5756, paragraph_5910, paragraph_5961,
    paragraph_5992, paragraph_6010, paragraph_6167, paragraph_6251,
    paragraph_6363, paragraph_6554, paragraph_6590, paragraph_6634,
    paragraph_6684, paragraph_6733, paragraph_6779, paragraph_6859,
    paragraph_6962, paragraph_7116, paragraph_7232, paragraph_7278,
    paragraph_7312, paragraph_7367, paragraph_7412, paragraph_7513,
    paragraph_7659, paragraph_7797, paragraph_7872, paragraph_8002,
    paragraph_8095, paragraph_8247, paragraph_8355, paragraph_8393]

end Lean4Terms.Corporations.Alibaba.AliHealth.CN.FamilyCard.Effective20261029H8ef05ce0
