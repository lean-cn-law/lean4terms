import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a

open Lean4Terms.Agreements

-- 说明 · 注销特别提示
def paragraph_78 : Clause :=
  clause 78 "@78" "68113895cc07c0af" [] (reason := "注销特别提示")

-- 影响 · 涵盖浏览器小说网盘学习生图造点等
def paragraph_112 : Clause :=
  clause 112 "一" "5766cdeefff7df06" [
    express .user .effect .provider [.«无法再以本号使用相关服务且不能恢复»] { required := [.«注销完成»] },
    express .provider .effect .user [.«同时终止服务»] { required := [.«注销完成»] },
    express .user .possibility .provider [.«售后维权不便»] { required := [.«注销完成»] },
    express .user .advice .provider [.«注销前慎重考虑»]]

-- 撤销 · 用户被建议锁定期避免登录使用
def paragraph_309 : Clause :=
  clause 309 "二" "3e41ce62588d2e8a" [
    express .user .advice .provider [.«锁定期避免登录使用»],
    express .user .effect .provider [.«视为撤回注销申请»] { required := [.«锁定期内», .«重新登录使用»] }]

-- 新号 · 注销完成且需要再次使用时，用户可手机或认可方式重新注册
def paragraph_354 : Clause :=
  clause 354 "三" "6c12f3a9f9907840" [
    express .user .permission .provider [.«手机或认可方式重新注册»] { required := [.«注销完成», .«需要再次使用»] }]

-- 阅读 · 用户应签约前充分阅读理解特别是免责法律和争议条款
def paragraph_407 : Clause :=
  clause 407 "@407" "5e14578ed6544a0d" [
    express .user .duty .provider [.«签约前充分阅读理解特别是免责法律和争议条款»],
    express .minor .duty .provider [.«由监护人陪读并注意未成年条款»] { required := [.«未满十八岁»] },
    express .provider .duty .user [.«加粗下划线提示»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }]

-- 签署 · 点击确认注销且勾选注销协议且点击后续注销操作时，用户对应的效果为视为签署并遵守全部内容
def paragraph_574 : Clause :=
  clause 574 "@574" "9d9c934eda0ceca7" [
    express .user .effect .provider [.«视为签署并遵守全部内容»]
      { required := [.«点击确认注销», .«勾选注销协议», .«点击后续注销操作»] },
    express .user .duty .provider [.«停止注销或不再后续操作»] { alternatives := [.«不同意条款或更新», .«无法准确理解»] },
    express .provider .possibility .user [.«不定时更新»],
    express .user .effect .provider [.«视为接受协议约束»] { required := [.«继续使用或操作»] }]

-- 影响 · 注销完成时，用户承担的责任为自担注销影响
def paragraph_774 : Clause :=
  clause 774 "一@774" "811a09245afe184c" [
    express .user .liability .provider [.«自担注销影响»] { required := [.«注销完成»] }]

-- 互动 · 注销完成时，用户对应的效果为无法再登录使用本号含三方登录
def paragraph_815 : Clause :=
  clause 815 "1" "84f81cd37c4e175a" [
    express .user .effect .provider [.«无法再登录使用本号含三方登录»] { required := [.«注销完成»] },
    express .otherUser .effect .user [.«不能与当前账号互动»] { required := [.«注销完成»] }] (sources := [774])

-- 信息 · 注销完成，排除法规另定时，平台应删除或匿名处理账号信息
def paragraph_885 : Clause :=
  clause 885 "2" "f5512e3627d6bde6" [
    express .provider .duty .user [.«删除或匿名处理账号信息»] { required := [.«注销完成»], excluded := [.«法规另定»] },
    express .user .effect .provider [.«不能检索访问获取继续用找回或要求找回»]
      { required := [.«注销完成»],
        excluded := [.«法规另定»] }] (sources := [774])

-- 资料 · 头像昵称及手机邮箱淘宝支付宝银行卡等绑定信息
def paragraph_966 : Clause :=
  clause 966 "2(1)" "4ec7387549dac6be" [] (sources := [885]) (reason := "头像昵称及手机邮箱淘宝支付宝银行卡等绑定信息")

-- 历史 · 实名充值消费及功能使用历史等
def paragraph_1027 : Clause :=
  clause 1027 "2(2)" "5fc79bdb1f0f5633" [] (sources := [885]) (reason := "实名充值消费及功能使用历史等")

-- 作品 · 生成存储或发表的图片音视频文档及互动等
def paragraph_1072 : Clause :=
  clause 1072 "2(3)" "f58c7ffc2bbf6e77" [] (sources := [885]) (reason := "生成存储或发表的图片音视频文档及互动等")

-- 其他 · 全部其他内容信息数据记录
def paragraph_1120 : Clause :=
  clause 1120 "2(4)" "6c219a447d6151cf" [] (sources := [885]) (reason := "全部其他内容信息数据记录")

-- 财产 · 申请即同意放弃，清除权依句内申请或段首注销后分别审查
def paragraph_1140 : Clause :=
  clause 1140 "3" "6e49a772fa7dc035" [
    express .user .effect .provider [.«同意放弃未耗权益和未来预期利益»] { required := [.«申请注销»] },
    express .provider .power .user [.«清除全部财产性权益»]
      { required := [.«申请注销»] } (reading := .applicationWaiver),
    express .provider .power .user [.«清除全部财产性权益»]
      { required := [.«注销完成»] } (reading := .completedWaiver)] (sources := [774])

-- 会员 · 未过期会员含各业务和学习扫描王造点等独立端及等级
def paragraph_1229 : Clause :=
  clause 1229 "3(1)" "65ff55bf1b626c71" [] (sources := [1140]) (reason := "未过期会员含各业务和学习扫描王造点等独立端及等级")

-- 积分 · 未用积分含造点积分及优惠券成长值等
def paragraph_1319 : Clause :=
  clause 1319 "3(2)" "c043fdf1479258c3" [] (sources := [1140]) (reason := "未用积分含造点积分及优惠券成长值等")

-- 活动 · 参与推广所得红包等
def paragraph_1362 : Clause :=
  clause 1362 "3(3)" "184ff6969568b0d0" [] (sources := [1140]) (reason := "参与推广所得红包等")

-- 虚拟 · 未用夸夸币等虚拟物品
def paragraph_1393 : Clause :=
  clause 1393 "3(4)" "25942ac1b8b1161f" [] (sources := [1140]) (reason := "未用夸夸币等虚拟物品")

-- 收益 · 发布内容的未来收益
def paragraph_1419 : Clause :=
  clause 1419 "3(5)" "08ea489d94017080" [] (sources := [1140]) (reason := "发布内容的未来收益")

-- 服务 · 已购未到期产品服务
def paragraph_1449 : Clause :=
  clause 1449 "3(6)" "9884c6bd469ce563" [] (sources := [1140]) (reason := "已购未到期产品服务")

-- 其他 · 其余未耗权益或预期收益
def paragraph_1471 : Clause :=
  clause 1471 "3(7)" "88858aa6db89fd76" [] (sources := [1140]) (reason := "其余未耗权益或预期收益")

-- 备份 · 注销完成时，用户对应的效果为无法恢复已注销账号
def paragraph_1498 : Clause :=
  clause 1498 "4" "4785718c21d4d28b" [
    express .user .effect .provider [.«无法恢复已注销账号»] { required := [.«注销完成»] },
    express .user .effect .provider [.«重新注册为新号»] { required := [.«注销完成», .«重新注册»] },
    express .user .advice .provider [.«申请前自行备份»]] (sources := [774])

-- 终止 · 注销完成时，双方对应的效果为相关协议文件终止但不影响先前行为责任承担
def paragraph_1600 : Clause :=
  clause 1600 "5" "7239ccaf3feb80b1" [
    express .parties .effect .provider [.«相关协议文件终止但不影响先前行为责任承担»]
      { required := [.«注销完成»] }] (sources := [774])

-- 其他 · 未具体列明的注销影响
def paragraph_1695 : Clause :=
  clause 1695 "6" "4630b769ee554ea1" [] (sources := [774]) (reason := "未具体列明的注销影响")

-- 检查 · 申请注销前或申请注销期间时，用户应先核对同时满足各项条件
def paragraph_1713 : Clause :=
  clause 1713 "二@1713" "5cd69229e90eadc6" [
    express .user .duty .provider [.«先核对同时满足各项条件»] { alternatives := [.«申请注销前», .«申请注销期间»] }]

-- 资格 · 申请注销时，用户应保证本人合法官方申请注册登录并符合相关协议等
def paragraph_1795 : Clause :=
  clause 1795 "1@1795" "3649963871ad1e60" [
    express .user .duty .provider [.«保证本人合法官方申请注册登录并符合相关协议等»]
      { required := [.«申请注销»] }] (sources := [1713])
    (needs := ["夸克账号协议", "夸克软件许可及服务协议", "平台公告声明"])

-- 安全 · 申请注销时，用户应确认账号安全无异常未结申诉被盗被封等风险
def paragraph_1878 : Clause :=
  clause 1878 "2@1878" "377d34e1157a95e7" [
    express .user .duty .provider [.«确认账号安全无异常未结申诉被盗被封等风险»]
      { required := [.«申请注销»] }] (sources := [1713])

-- 结清 · 申请注销时，用户应确保财产权益结清或妥处
def paragraph_1919 : Clause :=
  clause 1919 "3@1919" "78f0145e5f50a529" [
    express .user .duty .provider [.«确保财产权益结清或妥处»] { required := [.«申请注销»] },
    express .user .effect .provider [.«视为自愿放弃财产权»]
      { required := [.«申请注销», .«财产权益未处理»] }] (sources := [1713])

-- 订单 · 申请注销时，用户应确认无未完成订单含待付及已服务未付
def paragraph_2017 : Clause :=
  clause 2017 "4@2017" "8f2b1b13510c2510" [
    express .user .duty .provider [.«确认无未完成订单含待付及已服务未付»]
      { required := [.«申请注销»] }] (sources := [1713])

-- 续费 · 申请注销且曾开通自动续费时，用户应按指引取消自动续费
def paragraph_2093 : Clause :=
  clause 2093 "5@2093" "3861a503010b8076" [
    express .user .duty .provider [.«按指引取消自动续费»]
      { required := [.«申请注销», .«曾开通自动续费»] }] (sources := [1713])

-- 其他 · 申请注销时，用户应满足其他安全财产相关要求
def paragraph_2133 : Clause :=
  clause 2133 "6@2133" "e06a5d5582b968ee" [
    express .user .duty .provider [.«满足其他安全财产相关要求»] { required := [.«申请注销»] }] (sources := [1713])

-- 协助 · 用户可尝试自行处理
def paragraph_2161 : Clause :=
  clause 2161 "6@2161" "3c6ea604070101b2" [
    express .user .permission .provider [.«尝试自行处理»],
    express .user .permission .provider [.«联系客服求助»] { alternatives := [.«无法处理注销问题», .«注销有疑惑»] }]

-- 渠道 · 用户可按页面指引在线注销
def paragraph_2221 : Clause :=
  clause 2221 "1@2221" "cf699d98eb2a68ea" [
    express .user .permission .provider [.«按页面指引在线注销»]]

-- 同意 · 申请注销时，用户应仔细阅读理解尤其注销影响和条件并同意后再操作
def paragraph_2262 : Clause :=
  clause 2262 "2@2262" "dccfeb9f9c11c438" [
    express .user .duty .provider [.«仔细阅读理解尤其注销影响和条件并同意后再操作»] { required := [.«申请注销»] }]

-- 锁定 · 期满注销与撤销和暂停合读，以申请存续且未被暂停为前提
def paragraph_2355 : Clause :=
  clause 2355 "3@2355" "2bc769b4bcfad509" [
    express .user .effect .provider [.«视为成功提交申请»] { required := [.«点击确认注销»] },
    express .provider .duty .user [.«提供七自然日锁定期»] { required := [.«已提交注销申请»] },
    express .provider .ban .user [.«匿名处理账号信息»] { required := [.«锁定期内»], excluded := [.«法规政策另定»] },
    express .user .advice .provider [.«锁定期避免登录使用»],
    express .user .effect .provider [.«视为撤回注销申请»] { required := [.«锁定期内», .«重新登录使用»] },
    express .provider .effect .user [.«永久注销»]
      { required := [.«注销申请仍有效», .«已过锁定期»],
        excluded := [.«收到恢复请求», .«暂不提供注销服务»] }]

-- 暂缓 · 核实与其他合理理由间连接用词不顺，分别检验是否需同时满足
def paragraph_2544 : Clause :=
  clause 2544 "4@2544" "4a3cb3726d259d64" [
    express .provider .priority .user [.«注销流程操作»] (takesPriority := ["产品前端公布"]),
    express .provider .power .user [.«冻结并暂停注销»]
      { required := [.«申请注销期间»],
        alternatives := [.«遭投诉», .«机关调查», .«诉讼或仲裁中»] },
    express .provider .power .user [.«冻结并暂停注销»]
      { required := [.«申请注销期间», .«需要核实相关事项», .«有其他合理理由»] } (reading := .verificationAndOther),
    express .provider .power .user [.«冻结并暂停注销»]
      { required := [.«申请注销期间»],
        alternatives := [.«需要核实相关事项», .«有其他合理理由»] } (reading := .verificationOrOther)]
    (needs := ["产品前端公布"])

-- 责任 · 注销完成时，用户对应的效果为不当然减免应负责任
def paragraph_2700 : Clause :=
  clause 2700 "5@2700" "d9cdf1cad3969ae1" [
    express .user .effect .provider [.«不当然减免应负责任»] { required := [.«注销完成»] }]

-- 冲突 · 双方对应的效果为构成主协议一部分
def paragraph_2771 : Clause :=
  clause 2771 "@2771" "7e56af91178c9839" [
    express .parties .effect .provider [.«构成主协议一部分»],
    express .provider .priority .user [.«未尽事项»] (takesPriority := ["主协议"]),
    express .provider .priority .user [.«注销冲突»]
      { required := [.«与主协议不一致»] }
      (takesPriority := ["本注销协议"])]
    (needs := ["主协议", "本注销协议", "夸克账号协议", "夸克软件许可及服务协议"])

-- 联系 · 无法处理注销问题或注销有疑惑时，用户可联系客服求助
def paragraph_2840 : Clause :=
  clause 2840 "@2840" "9bdf4172559b2cec" [
    express .user .permission .provider [.«联系客服求助»] { alternatives := [.«无法处理注销问题», .«注销有疑惑»] }]

def agreement : Agreement where
  version := "alibaba-quark-closure-cn-f6301d5a516c16f0"
  operator := "广州市动悦信息技术有限公司及其关联公司"
  clauses := [
    paragraph_78, paragraph_112, paragraph_309, paragraph_354,
    paragraph_407, paragraph_574, paragraph_774, paragraph_815,
    paragraph_885, paragraph_966, paragraph_1027, paragraph_1072,
    paragraph_1120, paragraph_1140, paragraph_1229, paragraph_1319,
    paragraph_1362, paragraph_1393, paragraph_1419, paragraph_1449,
    paragraph_1471, paragraph_1498, paragraph_1600, paragraph_1695,
    paragraph_1713, paragraph_1795, paragraph_1878, paragraph_1919,
    paragraph_2017, paragraph_2093, paragraph_2133, paragraph_2161,
    paragraph_2221, paragraph_2262, paragraph_2355, paragraph_2544,
    paragraph_2700, paragraph_2771, paragraph_2840]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
