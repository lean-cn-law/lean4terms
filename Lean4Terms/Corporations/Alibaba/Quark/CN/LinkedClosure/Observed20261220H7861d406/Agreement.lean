import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406

open Lean4Terms.Agreements

-- 说明 · 注销特别提示
def paragraph_27 : Clause :=
  clause 27 "@27" "89709e1a3cf3f865" [] (reason := "注销特别提示")

-- 影响 · 涵盖夸克移动及电脑端和小说网盘学习扫描王等
def paragraph_58 : Clause :=
  clause 58 "1" "437ecd9e19bfa71d" [
    express .user .effect .provider [.«无法再以本号使用相关服务且不能恢复»] { required := [.«注销完成»] },
    express .user .advice .provider [.«注销前慎重考虑»]]

-- 撤销 · 用户被建议锁定期避免登录使用
def paragraph_221 : Clause :=
  clause 221 "2" "62bd3f7fa0da7f00" [
    express .user .advice .provider [.«锁定期避免登录使用»],
    express .user .effect .provider [.«视为撤回注销申请»] { required := [.«锁定期内», .«重新登录使用»] },
    express .provider .duty .user [.«提供十四自然日锁定期»] { required := [.«已提交注销申请»] }]

-- 审阅 · 未满十八岁时，未成年人应监护人陪读并注意未成年人特别提示及加粗条款
def paragraph_313 : Clause :=
  clause 313 "3" "e819d315c46a7293" [
    express .minor .duty .provider [.«监护人陪读并注意未成年人特别提示及加粗条款»] { required := [.«未满十八岁»] },
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }]

-- 签署 · 点击确认注销且勾选注销协议且点击后续注销操作时，用户对应的效果为视为签署并遵守全部内容
def paragraph_402 : Clause :=
  clause 402 "4" "5e8d926e54ba0691" [
    express .user .effect .provider [.«视为签署并遵守全部内容»]
      { required := [.«点击确认注销», .«勾选注销协议», .«点击后续注销操作»] },
    express .user .duty .provider [.«停止注销或不再后续操作»] { alternatives := [.«不同意条款», .«无法准确理解»] }]

-- 影响 · 注销后可能的各项后果
def paragraph_509 : Clause :=
  clause 509 "1@509" "0870917de0796130" [] (reason := "注销后可能的各项后果")

-- 互动 · 注销完成时，用户对应的效果为无法再登录使用本号含三方登录
def paragraph_543 : Clause :=
  clause 543 "1)" "c3011ae8892779f6" [
    express .user .effect .provider [.«无法再登录使用本号含三方登录»] { required := [.«注销完成»] },
    express .otherUser .effect .user [.«不能与当前账号互动»] { required := [.«注销完成»] },
    express .provider .duty .user [.«删除或匿名处理账号信息»] { required := [.«注销完成»], excluded := [.«法规另定»] },
    express .user .effect .provider [.«不能检索访问获取继续用找回或要求找回»]
      { required := [.«注销完成»],
        excluded := [.«法规另定»] }] (sources := [509])

-- 历史 · 注销完成时，用户对应的效果为不能找回个人资料及历史记录
def paragraph_765 : Clause :=
  clause 765 "2)" "30fb9f963918c759" [
    express .user .effect .provider [.«不能找回个人资料及历史记录»] { required := [.«注销完成»] }] (sources := [509])

-- 发表 · 注销完成时，平台应删除或匿名处理发表内容
def paragraph_826 : Clause :=
  clause 826 "3)" "bf8e408a4f1b80e9" [
    express .provider .duty .user [.«删除或匿名处理发表内容»] { required := [.«注销完成»] }] (sources := [509])

-- 财产 · 申请即同意放弃，清除权依句内申请或前段注销后分别审查
def paragraph_880 : Clause :=
  clause 880 "2@880" "d76f5a765971202d" [
    express .user .effect .provider [.«同意放弃未耗权益和未来预期利益»] { required := [.«申请注销»] },
    express .provider .power .user [.«清除全部财产性权益»]
      { required := [.«申请注销»] } (reading := .applicationWaiver),
    express .provider .power .user [.«清除全部财产性权益»]
      { required := [.«注销完成»] } (reading := .completedWaiver)] (sources := [509])

-- 会员 · 尚未到期会员及等级
def paragraph_970 : Clause :=
  clause 970 "1)@970" "22384b0e57626acd" [] (sources := [880]) (reason := "尚未到期会员及等级")

-- 积分 · 未用积分券及成长值等
def paragraph_999 : Clause :=
  clause 999 "2)@999" "3b106eaacb116fdf" [] (sources := [880]) (reason := "未用积分券及成长值等")

-- 活动 · 参与推广所得红包等
def paragraph_1028 : Clause :=
  clause 1028 "3)@1028" "3ac5001472452c8a" [] (sources := [880]) (reason := "参与推广所得红包等")

-- 虚拟 · 未用夸夸币等虚拟物品
def paragraph_1059 : Clause :=
  clause 1059 "4)" "418aec61fadb4cb1" [] (sources := [880]) (reason := "未用夸夸币等虚拟物品")

-- 收益 · 发布内容的未来收益
def paragraph_1085 : Clause :=
  clause 1085 "5)" "71ba3ed1b1995516" [] (sources := [880]) (reason := "发布内容的未来收益")

-- 服务 · 已购未到期产品服务
def paragraph_1115 : Clause :=
  clause 1115 "6)" "e21695d09deb4569" [] (sources := [880]) (reason := "已购未到期产品服务")

-- 其他 · 其余未耗权益或预期收益
def paragraph_1137 : Clause :=
  clause 1137 "7)" "c19c9d50e516368f" [] (sources := [880]) (reason := "其余未耗权益或预期收益")

-- 备份 · 注销完成时，用户对应的效果为无法恢复已注销账号
def paragraph_1164 : Clause :=
  clause 1164 "3@1164" "d32053f8827b7543" [
    express .user .effect .provider [.«无法恢复已注销账号»] { required := [.«注销完成»] },
    express .user .effect .provider [.«重新注册为新号»] { required := [.«注销完成», .«相同方式重新注册»] },
    express .user .advice .provider [.«申请前自行备份»],
    express .provider .duty .user [.«删除或匿名处理个人信息», .«保留使用日志不少于六个月»] { required := [.«注销完成»] }]

-- 终止 · 不影响既有减免不等于新增减免
def paragraph_1333 : Clause :=
  clause 1333 "4@1333" "50048593e9f2b777" [
    express .parties .effect .provider [.«相关协议文件终止但不影响原有责任减免»] { required := [.«注销完成»] }]

-- 检查 · 申请注销前或申请注销期间时，用户应先核对同时满足各项条件
def paragraph_1407 : Clause :=
  clause 1407 "5" "a8ac85188c39559f" [
    express .user .duty .provider [.«先核对同时满足各项条件»] { alternatives := [.«申请注销前», .«申请注销期间»] }]

-- 资格 · 申请注销时，用户应保证本人合法官方申请注册登录并符合相关协议等
def paragraph_1490 : Clause :=
  clause 1490 "1)@1490" "43870615940bb269" [
    express .user .duty .provider [.«保证本人合法官方申请注册登录并符合相关协议等»]
      { required := [.«申请注销»] }] (sources := [1407])
    (needs := ["夸克账号协议", "夸克用户协议", "夸克扫描王用户协议@AKSB", "平台公告声明"])

-- 安全 · 申请注销时，用户应确认安全近期无异常未结申诉被封被盗风险及未结争议
def paragraph_1583 : Clause :=
  clause 1583 "2)@1583" "d703af379947de76" [
    express .user .duty .provider [.«确认安全近期无异常未结申诉被封被盗风险及未结争议»]
      { required := [.«申请注销»] }] (sources := [1407])

-- 结清 · 申请注销时，用户应确保财产权益结清或妥处
def paragraph_1652 : Clause :=
  clause 1652 "3)@1652" "663791b66b127516" [
    express .user .duty .provider [.«确保财产权益结清或妥处»] { required := [.«申请注销»] },
    express .user .effect .provider [.«视为自愿放弃财产权»]
      { required := [.«申请注销», .«财产权益未处理»] }] (sources := [1407])

-- 订单 · 申请注销时，用户应确认无未完成订单含待付及已服务未付
def paragraph_1734 : Clause :=
  clause 1734 "4)@1734" "98815cf6e43cf969" [
    express .user .duty .provider [.«确认无未完成订单含待付及已服务未付»]
      { required := [.«申请注销»] }] (sources := [1407])

-- 续费 · 申请注销且曾开通自动续费时，用户应按指引取消自动续费
def paragraph_1811 : Clause :=
  clause 1811 "5)@1811" "2cd311a1603197df" [
    express .user .duty .provider [.«按指引取消自动续费»]
      { required := [.«申请注销», .«曾开通自动续费»] }] (sources := [1407])

-- 支付 · 微信购买或支付宝购买时，用户可在对应客户端关闭
def paragraph_1852 : Clause :=
  clause 1852 "5)(1)" "343afe2ce9be39a7" [
    express .user .permission .provider [.«在对应客户端关闭»]
      { alternatives := [.«微信购买», .«支付宝购买»] }] (sources := [1811])

-- 支付宝 · 支付宝购买时，用户可在免密自动扣款中解约关闭夸克网盘会员
def paragraph_1894 : Clause :=
  clause 1894 "5)@1894" "649045a714a4daa2" [
    express .user .permission .provider [.«在免密自动扣款中解约关闭夸克网盘会员»]
      { required := [.«支付宝购买»] }] (sources := [1852])

-- 微信 · 微信购买时，用户可在钱包支付设置自动续费中关闭
def paragraph_1978 : Clause :=
  clause 1978 "5)@1978" "70a8419cbf50bbff" [
    express .user .permission .provider [.«在钱包支付设置自动续费中关闭»]
      { required := [.«微信购买»] }] (sources := [1852])

-- 准据 · 平台适用顺序为取消操作
def paragraph_2034 : Clause :=
  clause 2034 "5)@2034" "cccdc0be9f999c19" [
    express .provider .priority .user [.«取消操作»]
      (takesPriority := ["支付平台展示"])] (sources := [1852])
    (needs := ["支付平台展示"])

-- 苹果 · 苹果购买时，用户可苹果端关闭
def paragraph_2048 : Clause :=
  clause 2048 "5)(2)" "a013c6a925244fbb" [
    express .user .permission .provider [.«苹果端关闭»] { required := [.«苹果购买»] }] (sources := [1811])

-- 订阅 · 苹果手机且苹果购买时，用户可在账户设置订阅中取消夸克网盘会员
def paragraph_2080 : Clause :=
  clause 2080 "5)@2080" "3ac8008e8a9b11cf" [
    express .user .permission .provider [.«在账户设置订阅中取消夸克网盘会员»]
      { required := [.«苹果手机», .«苹果购买»] }] (sources := [2048])

-- 安卓 · 使用安卓端时，用户可安卓端按指示关闭
def paragraph_2162 : Clause :=
  clause 2162 "5)(3)" "d21fd3344226a460" [
    express .user .permission .provider [.«安卓端按指示关闭»]
      { required := [.«使用安卓端»] }] (sources := [1811])

-- 客服 · 安卓端退订时，用户应依设置客服指引取消夸克网盘会员续费
def paragraph_2188 : Clause :=
  clause 2188 "5)@2188" "e4163aea80ab2fc6" [
    express .user .duty .provider [.«依设置客服指引取消夸克网盘会员续费»]
      { required := [.«安卓端退订»] }] (sources := [2162])

-- 当期 · 取消续费成功时，用户对应的效果为不影响当期生效权益
def paragraph_2248 : Clause :=
  clause 2248 "5)(4)" "9631a6d63213950c" [
    express .user .effect .provider [.«不影响当期生效权益»] { required := [.«取消续费成功»] },
    express .provider .effect .user [.«不退已付未享期限费用», .«到期不再续费»]
      { required := [.«取消续费成功»] }] (sources := [1811])

-- 在途 · 选择终止前已委托网盘自动扣款时，平台对应的效果为既有指令仍有效
def paragraph_2317 : Clause :=
  clause 2317 "5)(5)" "080176830b5f98a2" [
    express .provider .effect .user [.«既有指令仍有效»] { required := [.«选择终止前已委托网盘自动扣款»] },
    express .provider .effect .user [.«不退基于既有指令扣取费用»]
      { required := [.«选择终止前已委托网盘自动扣款», .«已据此扣费»] }] (sources := [1811])

-- 锁定 · 期满注销与撤销和暂停合读，以申请存续且未被暂停为前提
def paragraph_2384 : Clause :=
  clause 2384 "1)@2384" "82cc17f039f66e79" [
    express .user .permission .provider [.«按页面指引在线注销»],
    express .user .effect .provider [.«视为成功提交申请»] { required := [.«点击确认注销»] },
    express .provider .duty .user [.«提供十四自然日锁定期»] { required := [.«已提交注销申请»] },
    express .provider .ban .user [.«删除账号信息», .«匿名处理账号信息»]
      { required := [.«锁定期内»],
        excluded := [.«法规政策另定»] },
    express .user .advice .provider [.«锁定期避免登录使用»],
    express .user .effect .provider [.«视为撤回注销申请»] { required := [.«锁定期内», .«重新登录使用»] },
    express .provider .effect .user [.«永久注销»]
      { required := [.«注销申请仍有效», .«已过锁定期»],
        excluded := [.«收到恢复请求», .«暂不提供注销服务»] }]

-- 暂缓 · 核实与其他合理理由间连接用词不顺，分别检验是否需同时满足
def paragraph_2617 : Clause :=
  clause 2617 "2)@2617" "0cd69b73f833d6f2" [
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
def paragraph_2769 : Clause :=
  clause 2769 "3)@2769" "195a635037502d1e" [
    express .user .effect .provider [.«不当然减免应负责任»] { required := [.«注销完成»] }]

-- 冲突 · 双方对应的效果为构成主协议一部分
def paragraph_2835 : Clause :=
  clause 2835 "1)@2835" "433b79b5aa568fde" [
    express .parties .effect .provider [.«构成主协议一部分»],
    express .provider .priority .user [.«未尽事项»] (takesPriority := ["主协议"]),
    express .provider .priority .user [.«注销冲突»]
      { required := [.«与主协议不一致»] }
      (takesPriority := ["本注销协议"])]
    (needs := ["主协议", "本注销协议", "夸克账号协议", "夸克用户协议"])

-- 联系 · 无法处理注销问题或注销有疑惑时，用户可联系客服求助
def paragraph_2902 : Clause :=
  clause 2902 "2)@2902" "a7259152c93d821f" [
    express .user .permission .provider [.«联系客服求助»] { alternatives := [.«无法处理注销问题», .«注销有疑惑»] }]

def agreement : Agreement where
  version := "alibaba-quark-linkedclosure-cn-7861d4064ab3640c"
  operator := "广州市动悦信息技术有限公司及其关联公司"
  clauses := [
    paragraph_27, paragraph_58, paragraph_221, paragraph_313,
    paragraph_402, paragraph_509, paragraph_543, paragraph_765,
    paragraph_826, paragraph_880, paragraph_970, paragraph_999,
    paragraph_1028, paragraph_1059, paragraph_1085, paragraph_1115,
    paragraph_1137, paragraph_1164, paragraph_1333, paragraph_1407,
    paragraph_1490, paragraph_1583, paragraph_1652, paragraph_1734,
    paragraph_1811, paragraph_1852, paragraph_1894, paragraph_1978,
    paragraph_2034, paragraph_2048, paragraph_2080, paragraph_2162,
    paragraph_2188, paragraph_2248, paragraph_2317, paragraph_2384,
    paragraph_2617, paragraph_2769, paragraph_2835, paragraph_2902]

end Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
