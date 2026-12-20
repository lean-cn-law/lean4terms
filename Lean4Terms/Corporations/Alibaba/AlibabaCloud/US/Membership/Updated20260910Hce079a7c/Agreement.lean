import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_450 : Clause :=
  clause 450 "@450" "0ba241d669bacd48" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 签约 · 居住与注册账单条件并列，发生跨区重合不擅加顺序
def paragraph_500 : Clause :=
  clause 500 "@500" "bcf701ac183396b0" [
    express .parties .effect .provider [.«会员协议含区域附录及市场增补规范国际站及市场服务»] { required := [.«国际云平台注册会员»] },
    express .parties .effect .provider [.«欧洲公司签约»]
      { alternatives := [.«居于欧洲经济区外的欧洲地区», .«注册账单地址在欧洲经济区外的欧洲地区»] },
    express .parties .effect .provider [.«荷兰公司签约»]
      { alternatives := [.«居于欧洲经济区», .«注册账单地址在欧洲经济区»] },
    express .parties .effect .provider [.«美国公司签约»] { alternatives := [.«居于美国», .«注册账单地址在美国»] },
    express .parties .effect .provider [.«马来西亚公司签约»]
      { alternatives := [.«居于马来西亚», .«注册账单地址在马来西亚»] },
    express .parties .effect .provider [.«新加坡公司签约»]
      { alternatives := [.«居于其他运营地区», .«注册账单地址在其他运营地区»] }]

-- 条款 · 用户对应的效果为确认读懂同意协议及以下条款
def paragraph_2640 : Clause :=
  clause 2640 "1.1" "2012796397142671" [
    express .user .effect .provider [.«确认读懂同意协议及以下条款»]]

-- 网站 · 双方对应的效果为纳入国际站使用条款
def paragraph_2785 : Clause :=
  clause 2785 "1.1.a)" "b2b15e686f31d0ba" [
    express .parties .effect .provider [.«纳入国际站使用条款»]] (sources := [2640])
    (needs := ["国际站使用条款@ACW"])

-- 产品 · 双方对应的效果为纳入云产品服务条款
def paragraph_2838 : Clause :=
  clause 2838 "1.1.b)" "77ba7409714267fe" [
    express .parties .effect .provider [.«纳入云产品服务条款»]] (sources := [2640])
    (needs := ["国际站产品条款@ACUT"])

-- 隐私 · 双方对应的效果为纳入隐私政策
def paragraph_2881 : Clause :=
  clause 2881 "1.1.c)" "9cb69e30e04cb9ab" [
    express .parties .effect .provider [.«纳入隐私政策»]] (sources := [2640]) (needs := ["国际站隐私政策@ACUP"])

-- 规则 · 双方对应的效果为纳入不时采纳发布的服务规则政策
def paragraph_2904 : Clause :=
  clause 2904 "1.1.d)" "14b7344e42dd7b86" [
    express .parties .effect .provider [.«纳入不时采纳发布的服务规则政策»]] (sources := [2640])
    (needs := ["服务规则和政策"])

-- 修改 · 平台有权经发布或按约通知修改协议条款附录
def paragraph_3040 : Clause :=
  clause 3040 "1.2" "e8108a6d6d72e7f5" [
    express .provider .power .user [.«经发布或按约通知修改协议条款附录»],
    express .provider .effect .user [.«发布十五天后生效»]
      { required := [.«重大修订»],
        excluded := [.«另有说明», .«适用新服务», .«适用新功能», .«遵法需要»] },
    express .provider .effect .user [.«即时或指定日生效»] { alternatives := [.«适用新服务», .«适用新功能», .«遵法需要»] },
    express .user .effect .provider [.«接受修订重述»] { required := [.«收到书面变更通知后继续使用相关产品服务»] }]

-- 第三方 · 购买使用第三方服务时，用户可能需另签第三方协议
def paragraph_3801 : Clause :=
  clause 3801 "1.3" "ccfcf91a70a1aba0" [
    express .user .possibility .provider [.«需另签第三方协议»] { required := [.«购买使用第三方服务»] },
    express .parties .priority .provider [.«适用第三方协议»]
      { required := [.«购买使用第三方服务», .«需另签第三方协议»] }
      (takesPriority := ["本协议"]),
    express .user .duty .provider [.«仔细阅读第三方协议»] { required := [.«需另签第三方协议»] },
    express .user .liability .provider [.«购买使用第三方服务全部风险»]] (needs := ["本协议", "第三方协议"])

-- 服务 · 用户可按条款和具体SLA经账号访问购买订阅使用服务
def paragraph_4464 : Clause :=
  clause 4464 "2.1" "e79349e9d7491b0c" [
    express .user .permission .provider [.«按条款和具体SLA经账号访问购买订阅使用服务»],
    express .parties .effect .provider [.«服务含云产品接口可用标记知产及账号平台功能内容并排除第三方服务内容»]] (needs := ["相关SLA"])

-- 地域 · 平台对应的效果为地区方案与一般方案及其条款适用范围可能不同
def paragraph_5376 : Clause :=
  clause 5376 "2.2" "8b0b4877992f25dd" [
    express .provider .effect .user [.«地区方案与一般方案及其条款适用范围可能不同»],
    express .provider .disclaimer .user [.«区域方案相关责任»] { excluded := [.«另有规定»] },
    express .external .disclaimer .provider [.«一般方案相关责任»]
      { required := [.«区域方案提供方»],
        excluded := [.«另有规定»] },
    express .user .duty .provider [.«参加购买使用前逐项审阅»],
    express .user .effect .provider [.«受平台对分类及适用条款确定约束»],
    express .user .duty .provider [.«停止参加使用购买»]
      { required := [.«不同意适用条款»] }]
    (needs := ["区域等各项方案条款"])

-- 免费 · 平台有权随时停终全部或部分免费服务、随时就任意服务或功能收费
def paragraph_7058 : Clause :=
  clause 7058 "2.3" "cb57d09c97045e1b" [
    express .provider .power .user [.«随时停终全部或部分免费服务», .«随时就任意服务或功能收费»]]

-- 差异 · 平台声明免于承担地区用户间功能相同及可用保证
def paragraph_7299 : Clause :=
  clause 7299 "2.4" "afe5f1f6b3948e24" [
    express .provider .disclaimer .user [.«地区用户间功能相同及可用保证»],
    express .provider .power .user [.«按用户限制拒绝或差异化设置服务功能访问使用层级»]]

-- 变化 · 符合专用条件及下列规定时，平台有权暂时或永久调整升级限制暂停服务或功能
def paragraph_7787 : Clause :=
  clause 7787 "2.5" "ace703582937698f" [
    express .provider .power .user [.«暂时或永久调整升级限制暂停服务或功能»]
      { required := [.«符合专用条件及下列规定»] }]
    (needs := ["具体服务条款"])

-- 产品 · 云产品服务且符合专用条件时，平台有权增减功能应用或条件
def paragraph_8055 : Clause :=
  clause 8055 "2.5.a)" "0b6f783120ff5eee" [
    express .provider .power .user [.«增减功能应用或条件»] { required := [.«云产品服务», .«符合专用条件»] },
    express .parties .effect .provider [.«新改部分适用会员及相应服务条款»]
      { required := [.«云产品服务»],
        excluded := [.«另行说明»] },
    express .provider .duty .user [.«通知用户»]
      { required := [.«云产品服务»],
        alternatives := [.«重大变动», .«停止提供»] }] (sources := [7787])

-- 接口 · 保留原文discount字样，未擅改成停止
def paragraph_8593 : Clause :=
  clause 8593 "2.5.b)" "209ae75d0cbef6da" [
    express .provider .power .user [.«变更或移除接口», .«决定提供旧版接口»] { required := [.«属服务API», .«符合专用条件»] },
    express .provider .possibility .user [.«对接口适用原文discount»]
      { required := [.«属服务API», .«符合专用条件»] }] (sources := [7787])

-- 水平 · 符合专用条件时，平台有权在平台发布修订版变更SLA
def paragraph_8772 : Clause :=
  clause 8772 "2.5.c)" "3023cd6e92d4bf71" [
    express .provider .power .user [.«在平台发布修订版变更SLA»] { required := [.«符合专用条件»] },
    express .provider .duty .user [.«至少提前十五日书面通知»] { required := [.«不利SLA修订»] },
    express .user .effect .provider [.«接受新SLA»]
      { required := [.«收到SLA书面变更通知后继续使用服务»] }] (sources := [7787])
    (needs := ["相关SLA"])

-- 外部 · 服务涉及第三方软件时，双方对应的效果为软件由第三方直接另约供给可另收费
def paragraph_9181 : Clause :=
  clause 9181 "2.6" "8a6bf4f87cb1271e" [
    express .parties .effect .provider [.«软件由第三方直接另约供给可另收费»] { required := [.«服务涉及第三方软件»] },
    express .user .liability .provider [.«第三方软件使用风险»]
      { required := [.«服务涉及第三方软件»] }]
    (needs := ["第三方软件条款"])

-- 更替 · 平台有权向任何人或实体转让或更替部分全部条款权义、书面通知含公告要求更替
def paragraph_9620 : Clause :=
  clause 9620 "2.7" "a91af66a249f3e85" [
    express .provider .power .user [.«向任何人或实体转让或更替部分全部条款权义», .«书面通知含公告要求更替»],
    express .user .effect .provider [.«不可撤销同意更替»],
    express .provider .effect .user [.«免除义务及更替前索赔请求等»] { required := [.«条款更替»] },
    express .user .ban .provider [.«向任何主体转让全部或部分条款»]]

-- 抵扣 · 排除及时完全遵守条款时，用户对应的效果为不具SLA抵扣资格
def paragraph_10371 : Clause :=
  clause 10371 "2.8" "c6ffc6487f344fb6" [
    express .user .effect .provider [.«不具SLA抵扣资格»] { excluded := [.«及时完全遵守条款»] },
    express .user .effect .provider [.«不再对该SLA事项另提请求»]
      { required := [.«平台酌情已给SLA抵扣»] }]
    (needs := ["相关SLA"])

-- 资料 · 下列服务材料行为限制
def paragraph_10699 : Clause :=
  clause 10699 "2.9" "66eeed99e8511f20" [] (reason := "下列服务材料行为限制")

-- 传播 · 用户不得经服务取得的资料
def paragraph_10732 : Clause :=
  clause 10732 "2.9.a)" "f6062142bb95527d" [
    express .user .ban .provider [.«经服务取得的资料»] (ways := [.copy, .download, .publish, .distribute]),
    express .user .ban .provider [.«销售转售或商业利用经服务取得的资料»]] (sources := [10699])

-- 汇编 · 用户不得人工或自动系统提取资料汇编建库建目录
def paragraph_10995 : Clause :=
  clause 10995 "2.9.b)" "3031afd1a48439dc" [
    express .user .ban .provider [.«人工或自动系统提取资料汇编建库建目录»]] (sources := [10699])

-- 内容 · 用户不得诽谤淫秽辱骂侵私或冒犯材料
def paragraph_11201 : Clause :=
  clause 11201 "2.9.c)" "8e47be9a9b72c665" [
    express .user .ban .provider [.«诽谤淫秽辱骂侵私或冒犯材料»] (ways := [.upload, .post, .transmit]),
    express .user .ban .provider [.«以其他方式提供该等材料»]] (sources := [10699])

-- 侵权 · 用户不得使用侵害或挪用他人知识产权等权益的材料
def paragraph_11343 : Clause :=
  clause 11343 "2.9.d)" "9c4896ec214fbf48" [
    express .user .ban .provider [.«使用侵害或挪用他人知识产权等权益的材料»]] (sources := [10699])

-- 用途 · 排除条款明许该用途时，用户不得为未明许用途使用材料
def paragraph_11499 : Clause :=
  clause 11499 "2.9.e)" "3d8dfecc74575a75" [
    express .user .ban .provider [.«为未明许用途使用材料»] { excluded := [.«条款明许该用途»] }] (sources := [10699])

-- 系统 · 服务或其他用户相关系统行为限制
def paragraph_11572 : Clause :=
  clause 11572 "2.10" "d7c3fee8798f3a48" [] (reason := "服务或其他用户相关系统行为限制")

-- 安全 · 用户不得尝试损害安全完整性或取得未授权访问
def paragraph_11606 : Clause :=
  clause 11606 "2.10.a)" "edceba2599aca064" [
    express .user .ban .provider [.«尝试损害安全完整性或取得未授权访问»]] (sources := [11572])

-- 监测 · 用户不得监测相关系统数据或流量
def paragraph_11861 : Clause :=
  clause 11861 "2.10.b)" "d08b5e85117e640e" [
    express .user .ban .provider [.«监测相关系统数据或流量»]] (sources := [11572])

-- 测试 · 用户不得探测测试扫描弱点或违反安全认证措施
def paragraph_11903 : Clause :=
  clause 11903 "2.10.c)" "a43d8ed79c65bade" [
    express .user .ban .provider [.«探测测试扫描弱点或违反安全认证措施»]] (sources := [11572])

-- 伪造 · 用户不得伪造报头身份或通信来源
def paragraph_12040 : Clause :=
  clause 12040 "2.10.d)" "1a219edb9a82e383" [
    express .user .ban .provider [.«伪造报头身份或通信来源»]] (sources := [11572])

-- 采集 · 用户不得对系统爬取抓取或挖掘
def paragraph_12159 : Clause :=
  clause 12159 "2.10.e)" "4394369a25266fa2" [
    express .user .ban .provider [.«对系统爬取抓取或挖掘»]] (sources := [11572])

-- 干扰 · 用户不得网络攻击或其他干扰正常运作
def paragraph_12223 : Clause :=
  clause 12223 "2.10.f)" "6de5dbf3450437fc" [
    express .user .ban .provider [.«网络攻击或其他干扰正常运作»]] (sources := [11572])

-- 服务 · 用户不得运行开放代理等网络服务
def paragraph_12538 : Clause :=
  clause 12538 "2.10.g)" "c37494e9cd1e5044" [
    express .user .ban .provider [.«运行开放代理等网络服务»]] (sources := [11572])

-- 垃圾 · 用户不得分发发送或协助发送未经请求的商业电子消息、违法滥发消息
def paragraph_12657 : Clause :=
  clause 12657 "2.10.h)" "1df5dbf360291589" [
    express .user .ban .provider [.«分发发送或协助发送未经请求的商业电子消息», .«违法滥发消息»]] (sources := [11572])

-- 滥用 · 用户不得其他平台自行认为构成网络滥用的行为
def paragraph_12852 : Clause :=
  clause 12852 "2.10.i)" "f6fb76a4c4685147" [
    express .user .ban .provider [.«其他平台自行认为构成网络滥用的行为»]] (sources := [11572])

-- 提交 · 向平台披露材料或向平台提交材料时，用户应保证有充分权能资格授权且按约使用不致平台被追责
def paragraph_12960 : Clause :=
  clause 12960 "2.11" "e5a6ba921ef89eee" [
    express .user .duty .provider [.«保证有充分权能资格授权且按约使用不致平台被追责»]
      { alternatives := [.«向平台披露材料», .«向平台提交材料»] }]

-- 数据 · 与平台使用或经平台购买使用服务有关，排除个人数据时，双方对应的效果为此处数据含注册活动自愿提供等信息
def paragraph_13289 : Clause :=
  clause 13289 "2.12" "699765d741be9cbf" [
    express .parties .effect .provider [.«此处数据含注册活动自愿提供等信息»]
      { required := [.«与平台使用或经平台购买使用服务有关»],
        excluded := [.«个人数据»] }]
    (needs := ["国际站隐私政策@ACUP"])

-- 委外 · 与平台使用或经平台购买使用服务有关，排除个人数据时，平台可酌情向关联方和分包方转移或交其存储处理含境外
def paragraph_13861 : Clause :=
  clause 13861 "2.12.a)" "5cda3ba26981c50f" [
    express .provider .permission .user [.«酌情向关联方和分包方转移或交其存储处理含境外»]
      { required := [.«与平台使用或经平台购买使用服务有关»],
        excluded := [.«个人数据»] }] (sources := [13289])

-- 跨境 · 与平台使用或经平台购买使用服务有关，排除个人数据时，用户对应的效果为确认跨境必要并授权代转存处理
def paragraph_14070 : Clause :=
  clause 14070 "2.12.b)" "a9e080e2bc7c078c" [
    express .user .effect .provider [.«确认跨境必要并授权代转存处理»]
      { required := [.«与平台使用或经平台购买使用服务有关»],
        excluded := [.«个人数据»] }] (sources := [13289])

-- 公开 · 以下任一情形可向第三方披露，仅限本项数据
def paragraph_14570 : Clause :=
  clause 14570 "2.12.c)" "9f906e9f9ea4c85c" [] (sources := [13289]) (reason := "以下任一情形可向第三方披露，仅限本项数据")

-- 条件 · 与平台使用或经平台购买使用服务有关，排除个人数据，明示同意或默示同意或条款或另约允许或适用法或程序或合法政府要求或平台及所列关联主体被索赔或可能被索赔时，平台可对外披露非个人数据
def paragraph_14658 : Clause :=
  clause 14658 "2.12.i)" "5610e9d432b201c7" [
    express .provider .permission .user [.«对外披露非个人数据»]
      { required := [.«与平台使用或经平台购买使用服务有关»],
        excluded := [.«个人数据»],
        alternatives := [.«明示同意», .«默示同意», .«条款或另约允许», .«适用法或程序或合法政府要求», .«平台及所列关联主体被索赔或可能被索赔»] }] (sources := [13289, 14570])

-- 论坛 · 用户应论坛发言及常见问题答复遵守条款
def paragraph_15045 : Clause :=
  clause 15045 "2.13" "2660cbeb4f941a9f" [
    express .user .duty .provider [.«论坛发言及常见问题答复遵守条款»]]

-- 会员 · 以下会员义务分列
def paragraph_15277 : Clause :=
  clause 15277 "3.1" "6bdde9ef08ff90f4" [] (reason := "以下会员义务分列")

-- 支付 · 平台要求提供支付资料时，用户应提交真实准确最新支付资料
def paragraph_15295 : Clause :=
  clause 15295 "3.1.a)" "65eae0baca0b038c" [
    express .user .duty .provider [.«提交真实准确最新支付资料»]
      { required := [.«平台要求提供支付资料»] }] (sources := [15277])

-- 维护 · 用户应维护并及时修订全部资料保持真实准确最新
def paragraph_15437 : Clause :=
  clause 15437 "3.1.b)" "460bcbb0528a789a" [
    express .user .duty .provider [.«维护并及时修订全部资料保持真实准确最新»]] (sources := [15277])

-- 补充 · 客户服务需要或风险控制需要或反欺诈需要或合规需要时，用户应在要求期限补交资料
def paragraph_15539 : Clause :=
  clause 15539 "3.1.c)" "6bad6e0370839bb1" [
    express .user .duty .provider [.«在要求期限补交资料»]
      { alternatives := [.«客户服务需要», .«风险控制需要», .«反欺诈需要», .«合规需要»] }] (sources := [15277])

-- 内容 · 用户承担的责任为账号下运行对接提交上传会员内容的开发运营维护传输处理存储使用责任
def paragraph_15712 : Clause :=
  clause 15712 "3.1.d)" "e1aa4c95bc9cc01a" [
    express .user .liability .provider [.«账号下运行对接提交上传会员内容的开发运营维护传输处理存储使用责任»]] (sources := [15277])

-- 守法 · 使用服务时，用户应遵守条款和适用法律法规
def paragraph_15978 : Clause :=
  clause 15978 "3.1.e)" "960f471f9a955145" [
    express .user .duty .provider [.«遵守条款和适用法律法规»] { required := [.«使用服务»] }] (sources := [15277])

-- 备份 · 用户应主动妥善安全保护及备份会员内容
def paragraph_16076 : Clause :=
  clause 16076 "3.1.f)" "042c7ac6a99eb0ed" [
    express .user .duty .provider [.«主动妥善安全保护及备份会员内容»]] (sources := [15277])

-- 下游 · 用户对应的效果为包括经本人直接间接访问使用内容或服务的个人企业
def paragraph_16183 : Clause :=
  clause 16183 "3.1.g)" "a2cb14ccde4a8095" [
    express .user .effect .provider [.«包括经本人直接间接访问使用内容或服务的个人企业»],
    express .user .liability .provider [.«下游对内容服务的使用责任»] { required := [.«存在下游用户»] },
    express .user .duty .provider [.«确保下游用户遵约»] { required := [.«存在下游用户»] },
    express .provider .disclaimer .user [.«会员内容及其使用依赖有关损失»]] (sources := [15277])

-- 路径 · 下列禁令含通过下游用户及其他方式实施
def paragraph_16739 : Clause :=
  clause 16739 "3.2" "7c3a5f674c049f52" [] (reason := "下列禁令含通过下游用户及其他方式实施")

-- 合法 · 用户不得违法欺骗误导冒充虚假关联等
def paragraph_16804 : Clause :=
  clause 16804 "3.2.a)" "ba09b7c0afc20dde" [
    express .user .ban .provider [.«违法欺骗误导冒充虚假关联等»] (ways := [.direct, .allow])] (sources := [16739])

-- 侵权 · 用户不得侵害第三方知识产权财产公开隐私等权利
def paragraph_17151 : Clause :=
  clause 17151 "3.2.b)" "23901e1802a6884f" [
    express .user .ban .provider [.«侵害第三方知识产权财产公开隐私等权利»] (ways := [.direct, .allow, .assist, .encourage])] (sources := [16739])

-- 欺骗 · 用户不得冒充虚假陈述自己或关联关系等欺诈行为
def paragraph_17390 : Clause :=
  clause 17390 "3.2.c)" "fab88fbf7ed69ab4" [
    express .user .ban .provider [.«冒充虚假陈述自己或关联关系等欺诈行为»] (ways := [.direct, .allow])] (sources := [16739])

-- 虚币 · 用户不得利用服务挖矿或创建类似虚拟货币工具
def paragraph_17557 : Clause :=
  clause 17557 "3.2.d)" "564f528fc1e6f00b" [
    express .user .ban .provider [.«利用服务挖矿或创建类似虚拟货币工具»] (ways := [.direct, .allow])] (sources := [16739])

-- 内容 · 下列限制覆盖提交或提供的会员及其他内容
def paragraph_17688 : Clause :=
  clause 17688 "3.2.e)" "5aeceed31a88dddb" [] (sources := [16739]) (reason := "下列限制覆盖提交或提供的会员及其他内容")

-- 诽谤 · 用户不得提交诽谤非法威胁或骚扰内容
def paragraph_17760 : Clause :=
  clause 17760 "3.2.i" "77e77f2f7c7b9242" [
    express .user .ban .provider [.«提交诽谤非法威胁或骚扰内容»] (ways := [.direct, .allow])] (sources := [16739, 17688])

-- 有害 · 用户不得提交淫秽色情暗示性商品推广或其他有害未成年人内容
def paragraph_17862 : Clause :=
  clause 17862 "3.2.ii" "9e043b683a021a8a" [
    express .user .ban .provider [.«提交淫秽色情暗示性商品推广或其他有害未成年人内容»] (ways := [.direct, .allow])] (sources := [16739, 17688])

-- 歧视 · 用户不得提交基于种族性别宗教国籍残疾性向或年龄的歧视内容
def paragraph_18053 : Clause :=
  clause 18053 "3.2.iii" "e857b2ffa90a3c1b" [
    express .user .ban .provider [.«提交基于种族性别宗教国籍残疾性向或年龄的歧视内容»] (ways := [.direct, .allow])] (sources := [16739, 17688])

-- 破坏 · 用户不得提交破坏干扰截取侵占软硬件数据或个人信息的病毒设备代码
def paragraph_18164 : Clause :=
  clause 18164 "3.2.iv" "1bd01e409b8a0132" [
    express .user .ban .provider [.«提交破坏干扰截取侵占软硬件数据或个人信息的病毒设备代码»] (ways := [.direct, .allow])] (sources := [16739, 17688])

-- 公共 · 用户不得提交损公益秩序安全公德和谐或违法内容
def paragraph_18385 : Clause :=
  clause 18385 "3.2.v" "13e97f5a6d3b121d" [
    express .user .ban .provider [.«提交损公益秩序安全公德和谐或违法内容»] (ways := [.direct, .allow])] (sources := [16739, 17688])

-- 系统 · 用户不得损害平台或用户系统网络完整性或试图未授权访问
def paragraph_18552 : Clause :=
  clause 18552 "3.2.f)" "75b963f1e0784476" [
    express .user .ban .provider [.«损害平台或用户系统网络完整性或试图未授权访问»] (ways := [.direct, .allow])] (sources := [16739])

-- 修改 · 排除相关软件明许时，用户不得修改篡改修复或衍生软件
def paragraph_18750 : Clause :=
  clause 18750 "3.2.g)" "97a4705ac364b892" [
    express .user .ban .provider [.«修改篡改修复或衍生软件»]
      { excluded := [.«相关软件明许»] } (ways := [.direct, .allow])] (sources := [16739])
    (needs := ["相关软件条款"])

-- 逆向 · 用户不得逆向汇编反编译任何服务部分
def paragraph_18947 : Clause :=
  clause 18947 "3.2.h)" "711a61e7649d03d3" [
    express .user .ban .provider [.«逆向汇编反编译任何服务部分»] (ways := [.direct, .allow])] (sources := [16739])

-- 源码 · 用户不得通过流程取得服务软件源码
def paragraph_19020 : Clause :=
  clause 19020 "3.2.i)" "79ddd3936e50a98a" [
    express .user .ban .provider [.«通过流程取得服务软件源码»] (ways := [.direct, .allow])] (sources := [16739])

-- 逃费 · 用户不得意图规避收费而访问使用服务
def paragraph_19114 : Clause :=
  clause 19114 "3.2.j)" "005540f815fc8b29" [
    express .user .ban .provider [.«意图规避收费而访问使用服务»] (ways := [.direct, .allow])] (sources := [16739])

-- 转售 · 用户不得转售或再许可服务
def paragraph_19201 : Clause :=
  clause 19201 "3.2.k)" "2319c9f47b81f0ca" [
    express .user .ban .provider [.«转售或再许可服务»] (ways := [.direct, .allow])] (sources := [16739])

-- 稳定 · 用户不得危及平台或第三方安全稳定
def paragraph_19239 : Clause :=
  clause 19239 "3.2.l)" "76b823ceae242369" [
    express .user .ban .provider [.«危及平台或第三方安全稳定»] (ways := [.direct, .allow])] (sources := [16739])

-- 责任 · 用户不得使平台或关联方现在或未来承担责任
def paragraph_19344 : Clause :=
  clause 19344 "3.2.m)" "efaa4e907845890c" [
    express .user .ban .provider [.«使平台或关联方现在或未来承担责任»] (ways := [.direct, .allow])] (sources := [16739])

-- 归属 · 在双方之间分别确认权利。消极限制例外及推定有限许可分读
def paragraph_19468 : Clause :=
  clause 19468 "4.1" "ee4357148cab9551" [
    express .user .effect .provider [.«保留已有会员内容权利且双方间知产归用户»],
    express .provider .effect .user [.«服务知产归平台»],
    express .provider .ban .user [.«访问或使用会员内容»] { excluded := [.«维护或提供服务必要», .«遵守适用法规必要»] },
    express .parties .effect .provider [.«不授予对方内容或知识产权»] { excluded := [.«本协议另约», .«其他约束性协议另约»] },
    express .provider .permission .user [.«访问或使用会员内容»]
      { alternatives := [.«维护或提供服务必要», .«遵守适用法规必要»] } (reading := .impliedLimitedLicense)]
    (needs := ["其他适用协议"])

-- 定义 · 下列知识产权及附属收益诉权范围
def paragraph_20087 : Clause :=
  clause 20087 "4.2" "32e235fa7e80e765" [] (reason := "下列知识产权及附属收益诉权范围")

-- 范围 · 双方对应的效果为含著作专利商标软件数据库技术等可否登记及全球同效未来媒介权益
def paragraph_20134 : Clause :=
  clause 20134 "4.2.a)" "3641ba1f244a7f81" [
    express .parties .effect .provider [.«含著作专利商标软件数据库技术等可否登记及全球同效未来媒介权益»]] (sources := [20087])

-- 相关 · 双方对应的效果为包括上述权利有关许可同意命令法律等权益
def paragraph_20740 : Clause :=
  clause 20740 "4.2.b)" "b4449781d1d5490f" [
    express .parties .effect .provider [.«包括上述权利有关许可同意命令法律等权益»]] (sources := [20087])

-- 类似 · 双方对应的效果为含现在未来同类或相似权益
def paragraph_20882 : Clause :=
  clause 20882 "4.2.c)" "f3ae98ae50be6172" [
    express .parties .effect .provider [.«含现在未来同类或相似权益»]] (sources := [20087])

-- 收益 · 双方对应的效果为含现有未来收益许可费赔偿请求及款项权利
def paragraph_21021 : Clause :=
  clause 21021 "4.2.d)" "97d6f151a3941a1a" [
    express .parties .effect .provider [.«含现有未来收益许可费赔偿请求及款项权利»]] (sources := [20087])

-- 诉权 · 双方对应的效果为含过去未来侵权的普通法及衡平法诉权
def paragraph_21144 : Clause :=
  clause 21144 "4.2.e)" "7eb3288fdaab8b27" [
    express .parties .effect .provider [.«含过去未来侵权的普通法及衡平法诉权»]] (sources := [20087])

-- 元数据 · 平台可资源中心以关联角色访问云产品并检索管理元数据
def paragraph_21250 : Clause :=
  clause 21250 "4.3" "8aa4c3644022089c" [
    express .provider .permission .user [.«资源中心以关联角色访问云产品并检索管理元数据»],
    express .provider .effect .user [.«用于控制台搜索展示管理信息和账单展示元数据»] { required := [.«取得资源管理元数据»] }]

-- 调查 · 平台有权调查会员或下游用户违反条款情形
def paragraph_21996 : Clause :=
  clause 21996 "5.1" "85685d0b76978fcf" [
    express .provider .power .user [.«调查会员或下游用户违反条款情形»]]

-- 报告 · 自认违反条款法规时，平台有权向执法监管政府等相关方报告
def paragraph_22094 : Clause :=
  clause 22094 "5.2" "9667d3c283b8f15e" [
    express .provider .power .user [.«向执法监管政府等相关方报告»] { required := [.«自认违反条款法规»] },
    express .provider .power .user [.«访问披露或移除提交发布内容含会员内容»]
      { alternatives := [.«与报告认定违规活动有关», .«遵法程序或合法政府要求», .«平台或列明关联主体面对现实或潜在索赔»] }]

-- 缴费 · 排除产品条款另约或市场增补另约或平台书面同意另约时，用户应按当期支付税费条款支付
def paragraph_22738 : Clause :=
  clause 22738 "6.1" "f6204a7a02e365dd" [
    express .user .duty .provider [.«按当期支付税费条款支付»]
      { excluded := [.«产品条款另约», .«市场增补另约», .«平台书面同意另约»] },
    express .user .duty .provider [.«以支持方式支付适用服务费»]
      { required := [.«使用相关服务»] }]
    (needs := ["国际站产品条款@ACUT", "支付与税费条款"])

-- 抵销 · 排除平台书面同意时，用户不得抵销或反诉付款
def paragraph_23158 : Clause :=
  clause 23158 "6.2" "e468050ab3a447f7" [
    express .user .ban .provider [.«抵销或反诉付款»] { excluded := [.«平台书面同意»] }]

-- 费用 · 平台有权在平台更新费用税款条款
def paragraph_23266 : Clause :=
  clause 23266 "6.3" "066de6d622d1a2e8" [
    express .provider .power .user [.«在平台更新费用税款条款»],
    express .provider .effect .user [.«更新发布即生效»]
      { required := [.«费用税款条款更新»] }]
    (needs := ["支付与税费条款"])

-- 额度 · 符合特定客户范围且经申请审核时，平台可能提供购买额度
def paragraph_23541 : Clause :=
  clause 23541 "7.1" "0bfb37c515222ca5" [
    express .provider .possibility .user [.«提供购买额度»] { required := [.«符合特定客户范围», .«经申请审核»] },
    express .provider .effect .user [.«在账户显示额度»] { required := [.«额度获批»] },
    express .user .permission .provider [.«通过账户用额度购买服务»] { required := [.«额度获批»] }]

-- 资料 · 审核额度时，平台可能要求合理财务评估资料文件
def paragraph_24014 : Clause :=
  clause 24014 "7.2.a)" "b818b16347e07679" [
    express .provider .possibility .user [.«要求合理财务评估资料文件»]
      { required := [.«审核额度»] }] (sources := [23541])

-- 决定 · 平台有权最终决定是否授权及额度
def paragraph_24213 : Clause :=
  clause 24213 "7.2.b)" "999c33b3cac4597c" [
    express .provider .power .user [.«最终决定是否授权及额度»],
    express .provider .duty .user [.«书面通知或账号展示授予额度»] { required := [.«额度获批»] }] (sources := [23541])

-- 下单 · 额度获批且符合适用条件时，用户可国际站下单用额度
def paragraph_24526 : Clause :=
  clause 24526 "7.3.a)" "12dcf035ba7b77d8" [
    express .user .permission .provider [.«国际站下单用额度»] { required := [.«额度获批», .«符合适用条件»] }]

-- 恢复 · 排除依约结清已用额度时，平台对应的效果为已用额度不恢复
def paragraph_24710 : Clause :=
  clause 24710 "7.3.b)" "36660ad088a606f9" [
    express .provider .effect .user [.«已用额度不恢复»] { excluded := [.«依约结清已用额度»] }]

-- 不足 · 额度余额不足时，平台有权暂停订阅或使用至余额恢复
def paragraph_24882 : Clause :=
  clause 24882 "7.3.c)" "22e2b78a80fe5956" [
    express .provider .power .user [.«暂停订阅或使用至余额恢复»] { required := [.«额度余额不足»] },
    express .provider .noDuty .user [.«暂停订阅或使用至余额恢复»] { required := [.«额度余额不足»] }]

-- 还款 · 依约付款时，平台对应的效果为恢复已用额度
def paragraph_25154 : Clause :=
  clause 25154 "7.4.a)" "5cc2ea9da24c40bd" [
    express .provider .effect .user [.«恢复已用额度»] { required := [.«依约付款»] }]

-- 调整 · 平台有权酌情调整额度含根据风险交易及财务情况
def paragraph_25261 : Clause :=
  clause 25261 "7.4.b)" "8a2f381290bef7bd" [
    express .provider .power .user [.«酌情调整额度含根据风险交易及财务情况»]]

-- 逾期 · 以下事项为未按期付款时的权力，无必须采取的义务
def paragraph_25459 : Clause :=
  clause 25459 "7.4.c)" "94f331b3303b728c" [] (reason := "以下事项为未按期付款时的权力，无必须采取的义务")

-- 减少 · 未依约及时付款时，平台有权降低购买额度
def paragraph_25643 : Clause :=
  clause 25643 "7.4.i" "665df52d0e276dac" [
    express .provider .power .user [.«降低购买额度»] { required := [.«未依约及时付款»] },
    express .provider .noDuty .user [.«降低购买额度»] { required := [.«未依约及时付款»] }] (sources := [25459])

-- 取消 · 未依约及时付款时，平台有权取消购买额度
def paragraph_25675 : Clause :=
  clause 25675 "7.4.ii" "3ad32e9dc6e54fff" [
    express .provider .power .user [.«取消购买额度»] { required := [.«未依约及时付款»] },
    express .provider .noDuty .user [.«取消购买额度»] { required := [.«未依约及时付款»] }] (sources := [25459])

-- 停服 · 未依约及时付款时，平台有权暂停或终止所购服务订阅使用
def paragraph_25711 : Clause :=
  clause 25711 "7.4.iii" "8c8b9559014b4254" [
    express .provider .power .user [.«暂停或终止所购服务订阅使用»] { required := [.«未依约及时付款»] },
    express .provider .noDuty .user [.«暂停或终止所购服务订阅使用»]
      { required := [.«未依约及时付款»] }] (sources := [25459])

-- 有效 · 额度获批，排除协议到期或终止或出现额度失效情形时，用户可使用购买额度
def paragraph_25789 : Clause :=
  clause 25789 "7.5" "c4112d323eea40c0" [
    express .user .permission .provider [.«使用购买额度»]
      { required := [.«额度获批»],
        excluded := [.«协议到期或终止», .«出现额度失效情形»] },
    express .parties .priority .provider [.«所列失效条件优先»]
      { required := [.«出现额度失效情形»] }
      (takesPriority := ["前述购买额度约定"])]
    (needs := ["前述购买额度约定"])

-- 申请 · 申请取消额度且平台批准时，平台对应的效果为额度失效
def paragraph_26037 : Clause :=
  clause 26037 "7.5.a)" "24f07b92384fb076" [
    express .provider .effect .user [.«额度失效»]
      { required := [.«申请取消额度», .«平台批准»] }] (sources := [25789])

-- 瑕疵 · 提供不准或误导信息或未交所要资料或其他违反本协议时，平台对应的效果为额度失效
def paragraph_26129 : Clause :=
  clause 26129 "7.5.b)" "d5b8c0644559d2ba" [
    express .provider .effect .user [.«额度失效»]
      { alternatives := [.«提供不准或误导信息», .«未交所要资料», .«其他违反本协议»] }] (sources := [25789])

-- 担忧 · 平台认为用户不能或可能不能履行付款义务时，平台对应的效果为额度失效
def paragraph_26284 : Clause :=
  clause 26284 "7.5.c)" "754153a0ad008181" [
    express .provider .effect .user [.«额度失效»]
      { required := [.«平台认为用户不能或可能不能履行付款义务»] }] (sources := [25789])

-- 违法 · 平台合理相信存在违法活动时，平台对应的效果为额度失效
def paragraph_26389 : Clause :=
  clause 26389 "7.5.d)" "f55499b46f6cb95f" [
    express .provider .effect .user [.«额度失效»]
      { required := [.«平台合理相信存在违法活动»] }] (sources := [25789])

-- 通知 · 已提前书面通知，排除本协议另约时，平台有权随时取消额度
def paragraph_26464 : Clause :=
  clause 26464 "7.6" "21fad697fa466865" [
    express .provider .power .user [.«随时取消额度»] { required := [.«已提前书面通知»], excluded := [.«本协议另约»] }]

-- 生效 · 账号激活时，双方对应的效果为会员协议自账号激活日生效
def paragraph_26683 : Clause :=
  clause 26683 "8.1" "e5bf8ce227eb94ba" [
    express .parties .effect .provider [.«会员协议自账号激活日生效»] { required := [.«账号激活»] },
    express .user .permission .provider [.«请求终止会员协议»] { required := [.«按注销协议程序关闭所有账号»] },
    express .parties .effect .provider [.«纳入国际站会员账号注销协议»]] (needs := ["国际站会员账号注销协议@ACUC"])

-- 停限 · 在法律衡平及支付条款救济之外，经通知依平台单独判断
def paragraph_27005 : Clause :=
  clause 27005 "8.2" "5d381c726c6df575" [] (needs := ["支付与税费条款"]) (reason := "在法律衡平及支付条款救济之外，经通知依平台单独判断")

-- 违约 · 已通知用户，平台认定会员违约或平台认定下游违约时，平台有权即时暂停终止限制使用服务
def paragraph_27326 : Clause :=
  clause 27326 "8.2.a)" "abfb5ddb3b06ab22" [
    express .provider .power .user [.«即时暂停终止限制使用服务»]
      { required := [.«已通知用户»],
        alternatives := [.«平台认定会员违约», .«平台认定下游违约»] }] (sources := [27005])

-- 合规 · 已通知用户且平台判断为遵法必须时，平台有权即时暂停终止限制使用服务
def paragraph_27468 : Clause :=
  clause 27468 "8.2.b)" "b6ef7b19d3fb8c0d" [
    express .provider .power .user [.«即时暂停终止限制使用服务»]
      { required := [.«已通知用户», .«平台判断为遵法必须»] }] (sources := [27005])

-- 风险 · 已通知用户且平台判断使用可能危害任何主体时，平台有权即时暂停终止限制使用服务
def paragraph_27512 : Clause :=
  clause 27512 "8.2.c)" "191b1fc646f3657d" [
    express .provider .power .user [.«即时暂停终止限制使用服务»]
      { required := [.«已通知用户», .«平台判断使用可能危害任何主体»] }] (sources := [27005])

-- 停服 · 发生服务使用权暂停时，用户应承担至暂停日的既发费用
def paragraph_27595 : Clause :=
  clause 27595 "8.3" "a525eba9f38877f5" [
    express .user .duty .provider [.«承担至暂停日的既发费用»] { required := [.«发生服务使用权暂停»] },
    express .user .effect .provider [.«暂停期无SLA抵扣资格»] { required := [.«服务暂停期间»] },
    express .user .duty .provider [.«承担仍可访问或有权使用服务的费用»]
      { required := [.«发生服务使用权暂停»],
        alternatives := [.«仍可访问该服务», .«仍有权使用该服务»] }]
    (needs := ["相关SLA"])

-- 许可 · 该服务终止时，用户对应的效果为因使用服务获得的许可权立即终止
def paragraph_28013 : Clause :=
  clause 28013 "8.4" "3cf3345f4ff1b08b" [
    express .user .effect .provider [.«因使用服务获得的许可权立即终止»] { required := [.«该服务终止»] }]

-- 终止 · 以下效果一般以会员协议因任何理由终止为前提
def paragraph_28170 : Clause :=
  clause 28170 "8.5" "1670462dd3bab155" [] (reason := "以下效果一般以会员协议因任何理由终止为前提")

-- 清除 · 会员协议终止时，用户应删除持有的经服务提供的资料
def paragraph_28251 : Clause :=
  clause 28251 "8.5.a)" "f6d6f00be4fe2341" [
    express .user .duty .provider [.«删除持有的经服务提供的资料»]
      { required := [.«会员协议终止»] }] (sources := [28170])

-- 内容 · 会员协议终止时，用户对应的效果为失去会员内容访问权
def paragraph_28454 : Clause :=
  clause 28454 "8.5.b)" "13a89606533e1d7b" [
    express .user .effect .provider [.«失去会员内容访问权»] { required := [.«会员协议终止»] },
    express .provider .power .user [.«酌定删除会员内容»]
      { required := [.«会员协议终止»],
        excluded := [.«适用法要求保留»] }] (sources := [28170])

-- 存续 · 第4.1条未独立列出持续许可的详细范围，区分既有授权存续与必要范围默示许可
def paragraph_28638 : Clause :=
  clause 28638 "8.5.c)" "233756c11846f4e4" [
    express .provider .effect .user [.«使用会员内容许可继续»]
      { required := [.«另有第四点一条所述授权»],
        alternatives := [.«会员协议终止», .«服务暂停»] } (reading := .continuationOnly),
    express .provider .effect .user [.«使用会员内容许可继续»]
      { alternatives := [.«会员协议终止», .«服务暂停»] } (reading := .impliedLimitedLicense)] (sources := [28170])

-- 条款 · 协议到期或终止时，双方对应的效果为依合理推定应存续条款继续有效
def paragraph_28792 : Clause :=
  clause 28792 "8.5.d)" "fd5cc2a5b190f3e4" [
    express .parties .effect .provider [.«依合理推定应存续条款继续有效»] { required := [.«协议到期或终止»] },
    express .parties .effect .provider [.«第二点七及第四五八九十十一十三章继续有效»]
      { required := [.«会员协议终止»] }] (sources := [28170])

-- 保证 · 列明用户陈述与保证
def paragraph_29122 : Clause :=
  clause 29122 "9.1" "2fb29855ae3fb0c9" [] (reason := "列明用户陈述与保证")

-- 归属 · 用户应保证本人下游或许可人拥有会员内容全部权利
def paragraph_29158 : Clause :=
  clause 29158 "9.1.a)" "0349fb65cbbd0dec" [
    express .user .duty .provider [.«保证本人下游或许可人拥有会员内容全部权利»]] (sources := [29122])

-- 授权 · 用户应保证拥有本协议授予权利所需会员内容权利
def paragraph_29273 : Clause :=
  clause 29273 "9.1.b)" "ea38255a5433cb95" [
    express .user .duty .provider [.«保证拥有本协议授予权利所需会员内容权利»]] (sources := [29122])

-- 合法 · 用户应保证内容不违反条款适用法或第三方权利
def paragraph_29377 : Clause :=
  clause 29377 "9.1.c)" "d39dc5d63fcd21da" [
    express .user .duty .provider [.«保证内容不违反条款适用法或第三方权利»]] (sources := [29122])

-- 签署 · 用户应保证有权订立相关合同
def paragraph_29533 : Clause :=
  clause 29533 "9.1.d)" "5f54c6e79dd2843b" [
    express .user .duty .provider [.«保证有权订立相关合同»]] (sources := [29122])

-- 账号 · 用户应保证有权操作账号
def paragraph_29594 : Clause :=
  clause 29594 "9.1.e)" "f85f646db0cfba60" [
    express .user .duty .provider [.«保证有权操作账号»]] (sources := [29122])

-- 购买 · 用户应保证有权使用购买订阅服务
def paragraph_29645 : Clause :=
  clause 29645 "9.1.f)" "daf5ab3787eb37f1" [
    express .user .duty .provider [.«保证有权使用购买订阅服务»]] (sources := [29122])

-- 赔偿 · 列明的相关第三方请求时，用户应为平台关联方许可人及其人员抗辩赔偿并使免受含合理律师费等损失
def paragraph_29741 : Clause :=
  clause 29741 "@29741" "a27287ade8830f1c" [
    express .user .duty .provider [.«为平台关联方许可人及其人员抗辩赔偿并使免受含合理律师费等损失»]
      { required := [.«列明的相关第三方请求»] }]

-- 使用 · 第三方就会员或下游使用服务索赔时，用户应抗辩赔偿保护所列主体
def paragraph_30115 : Clause :=
  clause 30115 "10.a)" "c26fe6d7e6649be4" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就会员或下游使用服务索赔»] }] (sources := [29741])

-- 违约 · 第三方就会员或下游违反条款索赔时，用户应抗辩赔偿保护所列主体
def paragraph_30139 : Clause :=
  clause 30139 "10.b)" "1a06d26f074f93d6" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就会员或下游违反条款索赔»] }] (sources := [29741])

-- 违法 · 第三方就会员或下游违法索赔时，用户应抗辩赔偿保护所列主体
def paragraph_30163 : Clause :=
  clause 30163 "10.c)" "684817b6ca77cef3" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就会员或下游违法索赔»] }] (sources := [29741])

-- 侵权 · 第三方就会员内容及使用开发设计生产推广等被指侵权或挪用索赔时，用户应抗辩赔偿保护所列主体
def paragraph_30197 : Clause :=
  clause 30197 "10.d)" "4f18ed0992f16e46" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就会员内容及使用开发设计生产推广等被指侵权或挪用索赔»] }] (sources := [29741])

-- 纠纷 · 第三方就会员及下游间纠纷索赔时，用户应抗辩赔偿保护所列主体
def paragraph_30459 : Clause :=
  clause 30459 "10.e)" "0aff4b3fdc261abe" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就会员及下游间纠纷索赔»] }] (sources := [29741])

-- 通知 · 属赔偿范围时，平台应及时通知赔偿索赔
def paragraph_30491 : Clause :=
  clause 30491 "@30491" "4af0eae48c2da232" [
    express .provider .duty .user [.«及时通知赔偿索赔»] { required := [.«属赔偿范围»] },
    express .user .effect .provider [.«通知缺失仅在损害抗辩能力范围影响上述义务»] { required := [.«未获赔偿通知»] },
    express .provider .power .user [.«随时接管抗辩及和解»] { required := [.«属赔偿范围»] }]

-- 担保 · 平台对应的效果为按现状及可用情况提供
def paragraph_30839 : Clause :=
  clause 30839 "11.1" "f49ff6ec8edb8111" [
    express .provider .effect .user [.«按现状及可用情况提供»],
    express .provider .disclaimer .user [.«明示默示法定担保含品质性能安全数据及不侵权»] { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息有效准确可靠质量稳定完整及时保证
def paragraph_31396 : Clause :=
  clause 31396 "11.2" "a54fb287853d5e69" [
    express .provider .disclaimer .user [.«信息有效准确可靠质量稳定完整及时保证»] { required := [.«法律允许»] }]

-- 外部 · 平台可能转供独立第三方服务产品
def paragraph_31654 : Clause :=
  clause 31654 "11.3" "1d20c3aab6e17fed" [
    express .provider .possibility .user [.«转供独立第三方服务产品»],
    express .provider .disclaimer .user [.«第三方产品服务保证及平台关联方责任»]]

-- 排除 · 平台声明免于承担特别间接惩罚附带后果及其他含利润中断信息损害
def paragraph_31942 : Clause :=
  clause 31942 "11.4" "5e5f9eca3a5e3fd6" [
    express .provider .disclaimer .user [.«特别间接惩罚附带后果及其他含利润中断信息损害»]]

-- 使用 · 使用服务导致或无法使用服务导致时，平台声明免于承担任何损害
def paragraph_32293 : Clause :=
  clause 32293 "11.4.a)" "e4cb0aa677e6a734" [
    express .provider .disclaimer .user [.«任何损害»]
      { alternatives := [.«使用服务导致», .«无法使用服务导致»] }] (sources := [31942])

-- 缺陷 · 第三方商品样本数据资料服务缺陷所致时，平台声明免于承担任何损害
def paragraph_32342 : Clause :=
  clause 32342 "11.4.b)" "432d2ab7a82cceee" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«第三方商品样本数据资料服务缺陷所致»] }] (sources := [31942])

-- 访问 · 第三方未授权访问数据或私人信息所致时，平台声明免于承担任何损害
def paragraph_32464 : Clause :=
  clause 32464 "11.4.c)" "3ead374fe6fc31ad" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«第三方未授权访问数据或私人信息所致»] }] (sources := [31942])

-- 行为 · 任一平台用户言行所致时，平台声明免于承担任何损害
def paragraph_32543 : Clause :=
  clause 32543 "11.4.d)" "553d6bb49a5fea88" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«任一平台用户言行所致»] }] (sources := [31942])

-- 其他 · 其他服务相关事由含过失时，平台声明免于承担任何损害
def paragraph_32614 : Clause :=
  clause 32614 "11.4.e)" "93bb544cc4a8fa05" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«其他服务相关事由含过失»] }] (sources := [31942])

-- 上限 · 法律允许，排除本协议明确列明时，平台声明免于承担其他明示默示担保陈述条件承诺
def paragraph_32698 : Clause :=
  clause 32698 "11.5" "313aa8fd2b29f7fe" [
    express .provider .disclaimer .user [.«其他明示默示担保陈述条件承诺»]
      { required := [.«法律允许»],
        excluded := [.«本协议明确列明»] },
    express .provider .effect .user [.«平台及代表方合计责任上限取三者最高»]
      { required := [.«服务或使用不能用相关索赔»],
        excluded := [.«已另行排除或限制»] },
    express .parties .priority .provider [.«限额条款优先»]
      { required := [.«本协议其他约定与本项冲突»] }
      (takesPriority := ["本协议其他约定"])]
    (needs := ["本协议其他约定"])

-- 年费 · 适用一般合计限额时，平台对应的效果为比较相应日历年付给平台或关联方的服务费
def paragraph_33380 : Clause :=
  clause 33380 "11.5.(a)" "70054a7ba480a3b5" [
    express .provider .effect .user [.«比较相应日历年付给平台或关联方的服务费»]
      { required := [.«适用一般合计限额»] }] (sources := [32698])

-- 金额 · 适用一般合计限额时，平台对应的效果为比较一百美元
def paragraph_33487 : Clause :=
  clause 33487 "11.5.(b)" "67876c532ef641e9" [
    express .provider .effect .user [.«比较一百美元»] { required := [.«适用一般合计限额»] }] (sources := [32698])

-- 水平 · 适用一般合计限额且有相关SLA金额时，平台对应的效果为比较具体服务SLA约定额
def paragraph_33501 : Clause :=
  clause 33501 "11.5.(c)" "696dfad204dc081c" [
    express .provider .effect .user [.«比较具体服务SLA约定额»] { required := [.«适用一般合计限额», .«有相关SLA金额»] },
    express .user .duty .provider [.«证明实际损失», .«自诉因发生起一年内提出»]
      { required := [.«对第十一点五条事项主张»] }] (sources := [32698])
    (needs := ["相关SLA"])

-- 通知 · 平台可平台发布或发账号电邮通知
def paragraph_33869 : Clause :=
  clause 33869 "12.1" "fdd2a0149b14c24d" [
    express .provider .permission .user [.«平台发布或发账号电邮通知»],
    express .provider .effect .user [.«公告发布时视为生效»] { required := [.«平台发布通知»] },
    express .provider .effect .user [.«邮件发出时视为生效»] { required := [.«向账号发通知邮件»] }]

-- 回函 · 向平台发通知时，用户应向指定地址亲送隔夜快递或挂号邮寄
def paragraph_34134 : Clause :=
  clause 34134 "12.2" "a6af21ba619f9625" [
    express .user .duty .provider [.«向指定地址亲送隔夜快递或挂号邮寄»] { required := [.«向平台发通知»] }]

-- 收件 · 指定阿里云
def paragraph_34233 : Clause :=
  clause 34233 "12.2@34233" "22556a56d5a9cbdb" [] (sources := [34134]) (reason := "指定阿里云")

-- 部门 · 指定法律及合规部门
def paragraph_34247 : Clause :=
  clause 34247 "12.2@34247" "1fac84ea67fc6b1a" [] (sources := [34134]) (reason := "指定法律及合规部门")

-- 楼层 · 指定楼层及大厦
def paragraph_34272 : Clause :=
  clause 34272 "12.2@34272" "eb3c0687fde2e08c" [] (sources := [34134]) (reason := "指定楼层及大厦")

-- 街道 · 指定街道及地区
def paragraph_34302 : Clause :=
  clause 34302 "12.2@34302" "9af3696eefafab80" [] (sources := [34134]) (reason := "指定街道及地区")

-- 地域 · 寄至香港
def paragraph_34334 : Clause :=
  clause 34334 "12.2@34334" "1f3a64d5d38a7093" [] (sources := [34134]) (reason := "寄至香港")

-- 时间 · 隔夜快递发出通知或挂号发出通知时，用户对应的效果为发后一个工作日生效
def paragraph_34344 : Clause :=
  clause 34344 "12.2@34344" "f2ac2fb1ad7f1f13" [
    express .user .effect .provider [.«发后一个工作日生效»] { alternatives := [.«隔夜快递发出通知», .«挂号发出通知»] },
    express .user .effect .provider [.«成功接收时立即生效»]
      { required := [.«平台成功接收亲送通知»] }] (sources := [34134])

-- 完整 · 双方对应的效果为协议及条款构成服务使用完整约定
def paragraph_34561 : Clause :=
  clause 34561 "13.1" "e5fb3115048299c9" [
    express .parties .effect .provider [.«协议及条款构成服务使用完整约定»],
    express .parties .priority .provider [.«本条款替代在先协议»]
      { required := [.«相同事项»] }
      (takesPriority := ["先前口头书面协议"])]
    (needs := ["先前口头书面协议"])

-- 关系 · 双方对应的效果为双方独立且不成立代理合伙合营雇佣特许关系
def paragraph_34795 : Clause :=
  clause 34795 "13.2" "d5aaa0d09e151242" [
    express .parties .effect .provider [.«双方独立且不成立代理合伙合营雇佣特许关系»]]

-- 分割 · 有管辖权裁判个别条款无效或不可执行时，双方对应的效果为其余条款效力执行力维持
def paragraph_34981 : Clause :=
  clause 34981 "13.3" "75ddbb0dd1e5c6f8" [
    express .parties .effect .provider [.«其余条款效力执行力维持»] { required := [.«有管辖权裁判个别条款无效或不可执行»] }]

-- 放弃 · 未行使权利或未追究违约时，平台对应的效果为不失原权及后续类似违约追责权
def paragraph_35205 : Clause :=
  clause 35205 "13.4" "642d12c850cdc0e5" [
    express .provider .effect .user [.«不失原权及后续类似违约追责权»] { alternatives := [.«未行使权利», .«未追究违约»] }]

-- 救济 · 排除明确排他时，双方对应的效果为行使无损其他普通法或衡平法权利救济
def paragraph_35419 : Clause :=
  clause 35419 "13.5" "8c7eeeacbc6728e0" [
    express .parties .effect .provider [.«行使无损其他普通法或衡平法权利救济»] { excluded := [.«明确排他»] }]

-- 配合 · 用户应作成或促成实现条款必要行为与文件
def paragraph_35636 : Clause :=
  clause 35636 "13.6" "e1da6e8a7a0bbea5" [
    express .user .duty .provider [.«作成或促成实现条款必要行为与文件»]]

-- 第三方 · 非缔约方，排除平台或其关联方时，第三方对应的效果为不得依指定第三方权利法执行本条款
def paragraph_35819 : Clause :=
  clause 35819 "13.7" "eb85148e7a4aa591" [
    express .external .effect .provider [.«不得依指定第三方权利法执行本条款»]
      { required := [.«非缔约方»],
        excluded := [.«平台或其关联方»] }]

-- 外因 · 自然事件或超合理控制因素直接间接导致，排除具体服务条款另规时，平台声明免于承担内容或服务延迟失败中断
def paragraph_36030 : Clause :=
  clause 36030 "13.8" "bfc3d07a907f6e0a" [
    express .provider .disclaimer .user [.«内容或服务延迟失败中断»]
      { required := [.«自然事件或超合理控制因素直接间接导致»],
        excluded := [.«具体服务条款另规»] }]
    (needs := ["相关服务条款"])

-- 争议 · 双方对应的效果为新加坡法排除冲突规范、仲裁协议适用新加坡法
def paragraph_36771 : Clause :=
  clause 36771 "13.9" "00d6583b93c59c9b" [
    express .parties .effect .provider [.«新加坡法排除冲突规范», .«仲裁协议适用新加坡法»],
    express .parties .duty .provider [.«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁»]
      { required := [.«条款相关争议含存效终止»] }]
    (needs := ["SIAC仲裁规则"])

-- 附件 · 双方对应的效果为按引言核签约主体且表格未含另签未展示附件
def paragraph_37603 : Clause :=
  clause 37603 "@37603" "2dcb0ed6d836a8c5" [
    express .parties .effect .provider [.«按引言核签约主体且表格未含另签未展示附件»]]

-- 名称 · 附录增补名称表头
def paragraph_37953 : Clause :=
  clause 37953 "@37953" "77a41e94329ac70e" [] (reason := "附录增补名称表头")

-- 范围 · 适用性表头
def paragraph_37983 : Clause :=
  clause 37983 "@37983" "4cf1b0db81bde747" [] (reason := "适用性表头")

-- 处理 · 会员协议数据处理附录名称
def paragraph_37997 : Clause :=
  clause 37997 "@37997" "8734c6b0d2c37247" [] (needs := ["数据处理附录@ACUD"]) (reason := "会员协议数据处理附录名称")

-- 对象 · 表列全部用户须连读后列处理关系门槛
def paragraph_38060 : Clause :=
  clause 38060 "@38060" "55a05c97ef490ef4" [
    express .parties .effect .provider [.«数据处理附录候选涵盖全部用户»]] (sources := [37997])

-- 欧洲 · 欧洲经济区外欧洲附录名称
def paragraph_38084 : Clause :=
  clause 38084 "@38084" "261a0602e5974f94" [] (reason := "欧洲经济区外欧洲附录名称")

-- 对象 · 欧洲公司签约时，双方对应的效果为欧洲附录适用
def paragraph_38152 : Clause :=
  clause 38152 "@38152" "9d1191eabe3b8e93" [
    express .parties .effect .provider [.«欧洲附录适用»] { required := [.«欧洲公司签约»] }] (sources := [38084])

-- 澳洲 · 澳洲附录名称
def paragraph_38220 : Clause :=
  clause 38220 "@38220" "761bd5f0681403d4" [] (reason := "澳洲附录名称")

-- 对象 · 位于澳洲且新加坡公司签约时，双方对应的效果为澳洲附录适用
def paragraph_38277 : Clause :=
  clause 38277 "@38277" "dd2dd645d383400e" [
    express .parties .effect .provider [.«澳洲附录适用»]
      { required := [.«位于澳洲», .«新加坡公司签约»] }] (sources := [38220])

-- 市场 · 国际云市场增补名称
def paragraph_38389 : Clause :=
  clause 38389 "@38389" "f0e17702c25a9882" [] (reason := "国际云市场增补名称")

-- 对象 · 双方对应的效果为市场增补候选涵盖全部用户
def paragraph_38479 : Clause :=
  clause 38479 "@38479" "55a05c97ef490ef4" [
    express .parties .effect .provider [.«市场增补候选涵盖全部用户»]] (sources := [38389])

-- 镜像 · 第三方镜像发布商增补名称
def paragraph_38503 : Clause :=
  clause 38503 "@38503" "addfa209cdeb9753" [] (reason := "第三方镜像发布商增补名称")

-- 对象 · 双方对应的效果为镜像增补候选涵盖全部用户
def paragraph_38624 : Clause :=
  clause 38624 "@38624" "55a05c97ef490ef4" [
    express .parties .effect .provider [.«镜像增补候选涵盖全部用户»]] (sources := [38503])

-- 条件 · 使用服务处理个人数据受相关法律约束时，双方对应的效果为按数据保护立法适用范围确定附录
def paragraph_38711 : Clause :=
  clause 38711 "@38711" "ec1ffa696ae30e3e" [
    express .parties .effect .provider [.«按数据保护立法适用范围确定附录»] { required := [.«使用服务处理个人数据受相关法律约束»] }]

-- 定义 · 双方对应的效果为含约束双方或一方处理会员内容的适用法律法规
def paragraph_38896 : Clause :=
  clause 38896 "@38896" "89e1650c3a9ed8e2" [
    express .parties .effect .provider [.«含约束双方或一方处理会员内容的适用法律法规»]]

-- 欧盟 · 双方对应的效果为包括适用的欧盟GDPR
def paragraph_39081 : Clause :=
  clause 39081 "(i)" "de277c08570deb3c" [
    express .parties .effect .provider [.«包括适用的欧盟GDPR»]] (sources := [38896])

-- 英国 · 双方对应的效果为含适用的英国GDPR及相关国家规则与修订替代等
def paragraph_39150 : Clause :=
  clause 39150 "(ii)" "11db0af084c0b9fb" [
    express .parties .effect .provider [.«含适用的英国GDPR及相关国家规则与修订替代等»]] (sources := [38896])

-- 限定 · 数据保护法要求且平台作为处理者且个人数据在会员内容中或由其产生时，双方对应的效果为处理附录补充或替代会员约定
def paragraph_39680 : Clause :=
  clause 39680 "@39680" "86412fc71f205551" [
    express .parties .effect .provider [.«处理附录补充或替代会员约定»]
      { required := [.«数据保护法要求», .«平台作为处理者», .«个人数据在会员内容中或由其产生»] }]
    (needs := ["数据处理附录@ACUD"])

-- 构成 · 双方对应的效果为处理附录是会员协议一部分且沿用定义
def paragraph_40040 : Clause :=
  clause 40040 "@40040" "79d518602bbedb30" [
    express .parties .effect .provider [.«处理附录是会员协议一部分且沿用定义»]] (needs := ["数据处理附录@ACUD"])

-- 优先 · 处理附录适用且与协议或条款冲突时，双方适用顺序为处理附录仅冲突范围优先
def paragraph_40186 : Clause :=
  clause 40186 "@40186" "03fed664e377cfb2" [
    express .parties .priority .provider [.«处理附录仅冲突范围优先»]
      { required := [.«处理附录适用», .«与协议或条款冲突»] }
      (takesPriority := ["会员协议", "支付与税费条款", "其他条款"])]
    (needs := ["会员协议", "支付与税费条款", "其他条款", "数据处理附录@ACUD"])

-- 欧洲 · 欧洲公司签约时，双方对应的效果为欧洲附录适用
def paragraph_40553 : Clause :=
  clause 40553 "@40553" "df729c3f38d0758a" [
    express .parties .effect .provider [.«欧洲附录适用»] { required := [.«欧洲公司签约»] }]

-- 构成 · 欧洲公司签约时，双方对应的效果为附录纳入补充或替代协议并沿用定义
def paragraph_40633 : Clause :=
  clause 40633 "@40633" "a9546ca39acdc2b1" [
    express .parties .effect .provider [.«附录纳入补充或替代协议并沿用定义»] { required := [.«欧洲公司签约»] },
    express .parties .priority .provider [.«欧洲附录仅冲突范围优先»]
      { required := [.«欧洲公司签约», .«与协议或条款冲突»] }
      (takesPriority := ["会员协议", "支付与税费条款", "其他条款"])] (sources := [40553])
    (needs := ["会员协议", "支付与税费条款", "其他条款"])

-- 地址 · 欧洲公司签约时，双方对应的效果为欧洲公司为服务及通知对象
def paragraph_41305 : Clause :=
  clause 41305 "1" "af3df9c3a156cb2e" [
    express .parties .effect .provider [.«欧洲公司为服务及通知对象»] { required := [.«欧洲公司签约»] },
    express .user .duty .provider [.«向伦敦注册地址通知其余仍依十二章»] { required := [.«欧洲公司签约», .«向平台发通知»] },
    express .parties .priority .provider [.«伦敦地址替代香港地址»]
      { required := [.«欧洲公司签约»] }
      (takesPriority := ["第12点2条地址"])] (sources := [40553])
    (needs := ["第12点2条地址"])

-- 用途 · 欧洲公司签约时，用户应仅限职业商业经营企业目的
def paragraph_41957 : Clause :=
  clause 41957 "2" "f84ae599d1db5431" [
    express .user .duty .provider [.«仅限职业商业经营企业目的»] { required := [.«欧洲公司签约»] },
    express .user .ban .provider [.«个人消费使用»] { required := [.«欧洲公司签约»] }] (sources := [40553])

-- 限制 · 欧洲公司签约时，双方对应的效果为第十和十一章限制在法定最大范围适用
def paragraph_42179 : Clause :=
  clause 42179 "3" "9883b970962636b0" [
    express .parties .effect .provider [.«第十和十一章限制在法定最大范围适用»]
      { required := [.«欧洲公司签约»] }] (sources := [40553])

-- 底线 · 欧洲公司签约时，双方对应的效果为双方及人员依法不可限制排除责任保留
def paragraph_42301 : Clause :=
  clause 42301 "4" "3a9bfb7447837a0c" [
    express .parties .effect .provider [.«双方及人员依法不可限制排除责任保留»]
      { required := [.«欧洲公司签约»] }] (sources := [40553])

-- 第三方 · 欧洲公司签约时，双方适用顺序为英国一九九九年法替代原第三方权利法
def paragraph_42519 : Clause :=
  clause 42519 "5" "0dc7d3d2be278430" [
    express .parties .priority .provider [.«英国一九九九年法替代原第三方权利法»]
      { required := [.«欧洲公司签约»] }
      (takesPriority := ["第13点7条法律援引"])] (sources := [40553])
    (needs := ["第13点7条法律援引"])

-- 法庭 · 欧洲公司签约时，双方适用顺序为英格兰威尔士法律及法院专属管辖替代含非合同争议
def paragraph_42721 : Clause :=
  clause 42721 "6" "f8d648b3a33036e5" [
    express .parties .priority .provider [.«英格兰威尔士法律及法院专属管辖替代含非合同争议»]
      { required := [.«欧洲公司签约»] }
      (takesPriority := ["第13点9条"])] (sources := [40553])
    (needs := ["第13点9条"])

-- 澳洲 · 位于澳洲且新加坡公司签约，排除欧洲公司签约或荷兰公司签约或美国公司签约或马来西亚公司签约时，双方对应的效果为澳洲附录适用
def paragraph_43360 : Clause :=
  clause 43360 "@43360" "ad43e68108f605e7" [
    express .parties .effect .provider [.«澳洲附录适用»]
      { required := [.«位于澳洲», .«新加坡公司签约»],
        excluded := [.«欧洲公司签约», .«荷兰公司签约», .«美国公司签约», .«马来西亚公司签约»] }]

-- 构成 · 引言排除列明主体和非澳洲地点，此处合读
def paragraph_43766 : Clause :=
  clause 43766 "@43766" "01555344cd7aa7e2" [
    express .parties .effect .provider [.«附录纳入补充或替代协议并沿用定义»] { required := [.«澳洲附录适用»] },
    express .parties .priority .provider [.«澳洲附录仅冲突范围优先»]
      { required := [.«澳洲附录适用», .«与协议或条款冲突»] }
      (takesPriority := ["会员协议", "支付与税费条款", "其他条款"])] (sources := [43360])
    (needs := ["会员协议", "支付与税费条款", "其他条款"])

-- 赔偿 · 澳洲附录适用时，双方适用顺序为澳洲赔偿条款替代
def paragraph_44449 : Clause :=
  clause 44449 "1@44449" "467ce51341f77241" [
    express .parties .priority .provider [.«澳洲赔偿条款替代»]
      { required := [.«澳洲附录适用»] }
      (takesPriority := ["会员协议第十章"]),
    express .user .duty .provider [.«为平台关联方许可人及其人员抗辩赔偿并使免受含合理律师费等损失»]
      { required := [.«澳洲附录适用», .«列明的相关第三方请求», .«限相关受偿方没有促成部分»] }] (sources := [43360])
    (needs := ["会员协议第十章"])

-- 使用 · 澳洲附录适用且第三方就会员或下游使用服务索赔且限相关受偿方没有促成部分时，用户应抗辩赔偿保护所列主体
def paragraph_44890 : Clause :=
  clause 44890 "1.(a)" "0dce8e14c4b2dc8d" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«澳洲附录适用», .«第三方就会员或下游使用服务索赔», .«限相关受偿方没有促成部分»] }] (sources := [44449])

-- 违约 · 澳洲附录适用且第三方就会员或下游违反条款索赔且限相关受偿方没有促成部分时，用户应抗辩赔偿保护所列主体
def paragraph_44915 : Clause :=
  clause 44915 "1.(b)" "f5549ba0092c9f4f" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«澳洲附录适用», .«第三方就会员或下游违反条款索赔», .«限相关受偿方没有促成部分»] }] (sources := [44449])

-- 违法 · 澳洲附录适用且第三方就会员或下游违法索赔且限相关受偿方没有促成部分时，用户应抗辩赔偿保护所列主体
def paragraph_44940 : Clause :=
  clause 44940 "1.(c)" "7eb763a116252756" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«澳洲附录适用», .«第三方就会员或下游违法索赔», .«限相关受偿方没有促成部分»] }] (sources := [44449])

-- 侵权 · 澳洲附录适用且第三方就会员内容及使用开发设计生产推广等被指侵权或挪用索赔且限相关受偿方没有促成部分时，用户应抗辩赔偿保护所列主体
def paragraph_44975 : Clause :=
  clause 44975 "1.(d)" "17c7e0a520ebf0dc" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«澳洲附录适用», .«第三方就会员内容及使用开发设计生产推广等被指侵权或挪用索赔», .«限相关受偿方没有促成部分»] }] (sources := [44449])

-- 纠纷 · 澳洲附录适用且第三方就会员及下游间纠纷索赔且限相关受偿方没有促成部分时，用户应抗辩赔偿保护所列主体
def paragraph_45238 : Clause :=
  clause 45238 "1.(e)" "d44086d089080cf3" [
    express .user .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«澳洲附录适用», .«第三方就会员及下游间纠纷索赔», .«限相关受偿方没有促成部分»] },
    express .provider .duty .user [.«及时通知赔偿索赔»] { required := [.«澳洲附录适用», .«属赔偿范围»] },
    express .user .effect .provider [.«通知缺失仅在损害抗辩能力范围影响上述义务»]
      { required := [.«澳洲附录适用», .«未获赔偿通知»] },
    express .provider .power .user [.«随时接管抗辩及和解»]
      { required := [.«澳洲附录适用», .«属赔偿范围»] }] (sources := [44449])

-- 限责 · 澳洲附录适用时，双方适用顺序为澳洲排除条款替代
def paragraph_45752 : Clause :=
  clause 45752 "2@45752" "268bb964d016a30b" [
    express .parties .priority .provider [.«澳洲排除条款替代»]
      { required := [.«澳洲附录适用»] }
      (takesPriority := ["第11点4条"])] (sources := [43360])
    (needs := ["第11点4条"])

-- 担保 · 澳洲附录适用，排除消费者保障时，平台声明免于承担默示条件约定保证
def paragraph_45883 : Clause :=
  clause 45883 "2.(a)" "2c8291e29648caad" [
    express .provider .disclaimer .user [.«默示条件约定保证»]
      { required := [.«澳洲附录适用»],
        excluded := [.«消费者保障»] }] (sources := [45752])

-- 过失 · 澳洲附录适用，排除消费者保障时，平台声明免于承担平台过失相关损害
def paragraph_45970 : Clause :=
  clause 45970 "2.(b)" "22d63f8b492d5cb4" [
    express .provider .disclaimer .user [.«平台过失相关损害»]
      { required := [.«澳洲附录适用»],
        excluded := [.«消费者保障»] }] (sources := [45752])

-- 间接 · 澳洲附录适用，排除消费者保障时，平台声明免于承担后果损失
def paragraph_46079 : Clause :=
  clause 46079 "2.(c)" "5aa0c5f3602edc06" [
    express .provider .disclaimer .user [.«后果损失»]
      { required := [.«澳洲附录适用»],
        excluded := [.«消费者保障»] }] (sources := [45752])

-- 限额 · 澳洲附录适用时，双方适用顺序为澳洲限额条款替代
def paragraph_46121 : Clause :=
  clause 46121 "3@46121" "11a4fd20d29b0624" [
    express .parties .priority .provider [.«澳洲限额条款替代»]
      { required := [.«澳洲附录适用»] }
      (takesPriority := ["第11点5条"]),
    express .provider .effect .user [.«责任上限取三者最高»]
      { required := [.«澳洲附录适用»],
        excluded := [.«消费者保障请求»] }] (sources := [43360])
    (needs := ["第11点5条"])

-- 年费 · 澳洲附录适用，排除消费者保障请求时，平台对应的效果为比较请求前日历年付给平台及关联方服务费
def paragraph_46344 : Clause :=
  clause 46344 "3.(a)" "0205eee7b17d6dc7" [
    express .provider .effect .user [.«比较请求前日历年付给平台及关联方服务费»]
      { required := [.«澳洲附录适用»],
        excluded := [.«消费者保障请求»] }] (sources := [46121])

-- 金额 · 澳洲附录适用，排除消费者保障请求时，平台对应的效果为比较一百美元
def paragraph_46474 : Clause :=
  clause 46474 "3.(b)" "85cfb6cad261fe15" [
    express .provider .effect .user [.«比较一百美元»]
      { required := [.«澳洲附录适用»],
        excluded := [.«消费者保障请求»] }] (sources := [46121])

-- 水平 · 澳洲附录适用且有相关SLA金额，排除消费者保障请求时，平台对应的效果为比较具体服务SLA约定额
def paragraph_46489 : Clause :=
  clause 46489 "3.(c)" "0f155024e2c0f793" [
    express .provider .effect .user [.«比较具体服务SLA约定额»]
      { required := [.«澳洲附录适用», .«有相关SLA金额»],
        excluded := [.«消费者保障请求»] },
    express .user .duty .provider [.«自请求日起一年内提出»]
      { required := [.«澳洲附录适用», .«对第十一点五条事项主张»] }] (sources := [46121])
    (needs := ["相关SLA"])

-- 增补 · 澳洲附录新增第十一章分项
def paragraph_46763 : Clause :=
  clause 46763 "4@46763" "270968526ac71a3a" [] (sources := [43360]) (reason := "澳洲附录新增第十一章分项")

-- 保障 · 澳洲附录适用且违反消费者保障，排除触发第十一点七条例外时，平台对应的效果为违反消费者保障时限于下列选项
def paragraph_46804 : Clause :=
  clause 46804 "11.6" "6f1cc949cd45cafa" [
    express .provider .effect .user [.«违反消费者保障时限于下列选项»]
      { required := [.«澳洲附录适用», .«违反消费者保障»],
        excluded := [.«触发第十一点七条例外»] }] (sources := [46763])

-- 更换 · 适用澳洲商品保障限责时，平台对应的效果为可选更换或提供同等商品
def paragraph_47014 : Clause :=
  clause 47014 "11.6.(i)" "d241611e947a9b29" [
    express .provider .effect .user [.«可选更换或提供同等商品»]
      { required := [.«适用澳洲商品保障限责»] }] (sources := [46804])

-- 修理 · 适用澳洲商品保障限责时，平台对应的效果为可选修理
def paragraph_47082 : Clause :=
  clause 47082 "11.6.(ii)" "07df5630e89e27cd" [
    express .provider .effect .user [.«可选修理»] { required := [.«适用澳洲商品保障限责»] }] (sources := [46804])

-- 费用 · 适用澳洲商品保障限责时，平台对应的效果为可选支付更换或同等商品费用
def paragraph_47112 : Clause :=
  clause 47112 "11.6.(iii)" "9ab3ae316c4069a0" [
    express .provider .effect .user [.«可选支付更换或同等商品费用»]
      { required := [.«适用澳洲商品保障限责»] }] (sources := [46804])

-- 费用 · 适用澳洲商品保障限责时，平台对应的效果为可选支付维修费
def paragraph_47202 : Clause :=
  clause 47202 "11.6.(iv)" "70fb91e3be043f3b" [
    express .provider .effect .user [.«可选支付维修费»]
      { required := [.«适用澳洲商品保障限责»] }] (sources := [46804])

-- 重做 · 适用澳洲服务保障限责时，平台对应的效果为可选重新提供服务
def paragraph_47290 : Clause :=
  clause 47290 "11.6.(i)@47290" "807cfd56989f4ff3" [
    express .provider .effect .user [.«可选重新提供服务»]
      { required := [.«适用澳洲服务保障限责»] }] (sources := [46804, 47202])

-- 费用 · 适用澳洲服务保障限责时，平台对应的效果为可选支付重供服务费用
def paragraph_47334 : Clause :=
  clause 47334 "11.6.(ii)@47334" "978901f4d439a02f" [
    express .provider .effect .user [.«可选支付重供服务费用»]
      { required := [.«适用澳洲服务保障限责»] }] (sources := [46804, 47202])

-- 排除 · 澳洲附录适用且违反消费者保障，通常供个人家庭使用消费或依第六十四A条不公平或不合理或属第五十一至五十三条保障时，平台对应的效果为不适用十一点六限制
def paragraph_47402 : Clause :=
  clause 47402 "11.7" "75d5b88fc29e399e" [
    express .provider .effect .user [.«不适用十一点六限制»]
      { required := [.«澳洲附录适用», .«违反消费者保障»],
        alternatives := [.«通常供个人家庭使用消费», .«依第六十四A条不公平或不合理», .«属第五十一至五十三条保障»] }] (sources := [46763])

-- 底线 · 澳洲附录适用时，双方对应的效果为依法最大程度限免责无论是否知悉可能损失
def paragraph_48041 : Clause :=
  clause 48041 "11.8" "89236d65b6036c4f" [
    express .parties .effect .provider [.«依法最大程度限免责无论是否知悉可能损失»]
      { required := [.«澳洲附录适用»] }] (sources := [46763])

-- 定义 · 澳洲附录适用时，双方对应的效果为消费者法含联邦附表及州领地等同规则请求含各类损失消费者保障含不可排除权利
def paragraph_48285 : Clause :=
  clause 48285 "5@48285" "f6b83df34faf8449" [
    express .parties .effect .provider [.«消费者法含联邦附表及州领地等同规则请求含各类损失消费者保障含不可排除权利»]
      { required := [.«澳洲附录适用»] }] (sources := [43360])

-- 小企 · 原文先称替换会员协议争议条款而法院句又称产品条款，当事人范围另核
def paragraph_48922 : Clause :=
  clause 48922 "6@48922" "895237602d321ad4" [
    express .parties .priority .provider [.«澳洲新州法律及新州法院非专属管辖替代»]
      { required := [.«澳洲附录适用», .«依所称澳法属小企业合同»] }
      (takesPriority := ["第13点9条"])] (sources := [43360])
    (needs := ["第13点9条"])

-- 市场 · 购买使用国际市场产品时，双方对应的效果为市场增补纳入协议沿用定义
def paragraph_49783 : Clause :=
  clause 49783 "@49783" "7b228fbf12c92c9e" [
    express .parties .effect .provider [.«市场增补纳入协议沿用定义»] { required := [.«购买使用国际市场产品»] },
    express .parties .priority .provider [.«市场增补仅冲突范围优先»]
      { required := [.«购买使用国际市场产品», .«与会员协议冲突»] }
      (takesPriority := ["会员协议"])]
    (needs := ["会员协议"])

-- 商品 · 双方对应的效果为市场软件可由独立厂商或平台出售且不属会员定义服务或平台方案
def paragraph_50511 : Clause :=
  clause 50511 "1.a)" "86982fb5cd79d60a" [
    express .parties .effect .provider [.«市场软件可由独立厂商或平台出售且不属会员定义服务或平台方案»]] (sources := [49783])

-- 终端 · 购买市场产品时，用户可能须同意另行许可或隐私等条款
def paragraph_50920 : Clause :=
  clause 50920 "1.b)" "241e57604e04ccc0" [
    express .user .possibility .provider [.«须同意另行许可或隐私等条款»] { required := [.«购买市场产品»] },
    express .user .effect .provider [.«视为接受最新终端许可»]
      { required := [.«继续使用相关市场产品»] }] (sources := [49783])
    (needs := ["市场产品终端许可", "第三方隐私政策"])

-- 市场 · 平台有权不提前书面通知停终国际市场
def paragraph_51345 : Clause :=
  clause 51345 "1.c)" "eb42fc255c340d3d" [
    express .provider .power .user [.«不提前书面通知停终国际市场»],
    express .provider .power .user [.«暂停终止或下架市场产品»]
      { required := [.«平台判断产品违反法规或适用条款»] }] (sources := [49783])

-- 自营 · 平台出售且第三方提供时，用户承担的责任为使用市场产品风险
def paragraph_51874 : Clause :=
  clause 51874 "@51874" "8a85b5239c102920" [
    express .user .liability .provider [.«使用市场产品风险»]
      { required := [.«平台出售», .«第三方提供»] }] (sources := [49783])

-- 外部 · 以下针对第三方供应商提供的国际市场产品
def paragraph_52098 : Clause :=
  clause 52098 "@52098" "437bfc15c65594b3" [] (sources := [49783]) (reason := "以下针对第三方供应商提供的国际市场产品")

-- 质量 · 第三方供应商市场产品时，平台声明免于承担产品品质性能准确可靠适用不侵权及买卖完成能力
def paragraph_52130 : Clause :=
  clause 52130 "2.2.i" "a8f0642abc0f5167" [
    express .provider .disclaimer .user [.«产品品质性能准确可靠适用不侵权及买卖完成能力»]
      { required := [.«第三方供应商市场产品»] }] (sources := [52098])

-- 风险 · 第三方供应商市场产品时，用户承担的责任为购买使用全部风险
def paragraph_52481 : Clause :=
  clause 52481 "2.2.ii" "bde1dbd989e58ab6" [
    express .user .liability .provider [.«购买使用全部风险»]
      { required := [.«第三方供应商市场产品»] }] (sources := [52098])

-- 数据 · 第三方供应商市场产品时，用户应核查使用中数据保护合规
def paragraph_52604 : Clause :=
  clause 52604 "2.2.iii" "8f111f63c7ab2c74" [
    express .user .duty .provider [.«核查使用中数据保护合规»] { required := [.«第三方供应商市场产品»] },
    express .provider .effect .user [.«依该增补不任产品所处理个人数据的控制者或处理者»]
      { required := [.«第三方供应商市场产品»] }] (sources := [52098])

-- 争议 · 与第三方厂商就市场产品争议且友好协商未解时，用户应提交平台决定
def paragraph_52912 : Clause :=
  clause 52912 "2.3@52912" "93c215ca8e750131" [
    express .user .duty .provider [.«提交平台决定»] { required := [.«与第三方厂商就市场产品争议», .«友好协商未解»] },
    express .user .effect .external [.«决定终局约束买方及第三方厂商»] { required := [.«市场厂商争议由平台决定»] },
    express .provider .power .user [.«决定程序及要求限期出示文件等证据»] { required := [.«市场厂商争议由平台决定»] },
    express .provider .effect .user [.«决定证据可采相关重要及权重»]
      { required := [.«市场厂商争议由平台决定»] }] (sources := [49783])

-- 担保 · 法律允许时，平台声明免于承担市场产品明示默示担保含品质性能适用不侵权安全连续数据等
def paragraph_53628 : Clause :=
  clause 53628 "2.4@53628" "d0f3d0cd9d3b1945" [
    express .provider .disclaimer .user [.«市场产品明示默示担保含品质性能适用不侵权安全连续数据等»]
      { required := [.«法律允许»] }] (sources := [49783])

-- 展示 · 法律允许时，平台声明免于承担市场产品信息质量时效保证及展示产品服务全链条不侵权等保证
def paragraph_54130 : Clause :=
  clause 54130 "2.5@54130" "2b14861181a6a822" [
    express .provider .disclaimer .user [.«市场产品信息质量时效保证及展示产品服务全链条不侵权等保证»]
      { required := [.«法律允许»] }] (sources := [49783])

-- 赔偿 · 使用市场产品引发时，用户应赔偿并使平台关联方及人员免受索赔损失责任
def paragraph_54819 : Clause :=
  clause 54819 "2.6@54819" "f2e608c33d738791" [
    express .user .duty .provider [.«赔偿并使平台关联方及人员免受索赔损失责任»] { required := [.«使用市场产品引发»] },
    express .provider .disclaimer .user [.«任何损害含直接间接利润中断信息损失»]
      { required := [.«使用市场产品引发», .«法律允许»] }] (sources := [49783])

-- 镜像 · 为本人或他人ECS部署使用而展示上传发布或提供镜像时，双方对应的效果为镜像增补适用并纳入会员协议沿用定义
def paragraph_55665 : Clause :=
  clause 55665 "@55665" "fc661eb9ae304e68" [
    express .parties .effect .provider [.«镜像增补适用并纳入会员协议沿用定义»]
      { required := [.«为本人或他人ECS部署使用而展示上传发布或提供镜像»] },
    express .parties .priority .provider [.«镜像增补仅冲突范围优先»]
      { required := [.«镜像增补适用», .«与会员协议冲突»] }
      (takesPriority := ["会员协议"])]
    (needs := ["会员协议"])

-- 注册 · 注册镜像发布账号时，用户对应的效果为注册即接受镜像条款
def paragraph_56979 : Clause :=
  clause 56979 "@56979" "6645e31630354801" [
    express .user .effect .provider [.«注册即接受镜像条款»] { required := [.«注册镜像发布账号»] },
    express .user .ban .provider [.«注册发布账号或展示上传发布提供镜像»] { excluded := [.«接受全部镜像条款»] },
    express .user .effect .provider [.«受镜像及其他条款约束»] { required := [.«完成注册», .«点击同意»] },
    express .provider .power .user [.«寻求法律救济»] { required := [.«违反任一条款»] }]

-- 资格 · 申请镜像发布时，用户应满足当时所有资格要求
def paragraph_57723 : Clause :=
  clause 57723 "@57723" "07120da8ab97a867" [
    express .user .duty .provider [.«满足当时所有资格要求»] { required := [.«申请镜像发布»] },
    express .provider .duty .user [.«申请时通知资格要求»] { required := [.«申请镜像发布»] }]

-- 会员 · 申请镜像发布时，用户应为平台注册会员
def paragraph_57954 : Clause :=
  clause 57954 "2.(i)" "51392895aba66234" [
    express .user .duty .provider [.«为平台注册会员»] { required := [.«申请镜像发布»] }] (sources := [57723])

-- 企业 · 申请镜像发布时，用户应为当地合法有效注册经营实体
def paragraph_58012 : Clause :=
  clause 58012 "2.(ii)" "a4cad9de19e676ec" [
    express .user .duty .provider [.«为当地合法有效注册经营实体»]
      { required := [.«申请镜像发布»] }] (sources := [57723])

-- 条件 · 申请镜像发布时，用户应满足平台不时设定的镜像发布要求
def paragraph_58088 : Clause :=
  clause 58088 "2.(iii)" "e1d6f58fa366be43" [
    express .user .duty .provider [.«满足平台不时设定的镜像发布要求»]
      { required := [.«申请镜像发布»] }] (sources := [57723])

-- 其他 · 申请镜像发布时，用户应满足申请时通知的其他条件
def paragraph_58190 : Clause :=
  clause 58190 "2.(iv)" "1db75fcaaf7c32fb" [
    express .user .duty .provider [.«满足申请时通知的其他条件»] { required := [.«申请镜像发布»] },
    express .provider .power .user [.«拒绝申请»]
      { required := [.«自行认定任何资格条件未满足»] }] (sources := [57723])

-- 凭据 · 具备发布资格时，组织可注册账号密码用于ECS镜像展示上传发布提供
def paragraph_58553 : Clause :=
  clause 58553 "@58553" "ad71f22249032934" [
    express .organization .permission .provider [.«注册账号密码用于ECS镜像展示上传发布提供»]
      { required := [.«具备发布资格»] }]

-- 独责 · 以下发布账号义务由发布商独自承担
def paragraph_58839 : Clause :=
  clause 58839 "3.(a)@58839" "9c0379ef89491e9f" [] (reason := "以下发布账号义务由发布商独自承担")

-- 保密 · 组织承担的责任为独自承担账号凭证保密责任
def paragraph_58879 : Clause :=
  clause 58879 "3.(i)" "72bef4cde403276b" [
    express .organization .liability .provider [.«独自承担账号凭证保密责任»]] (sources := [58839])

-- 活动 · 组织承担的责任为账号密码下全部活动责任
def paragraph_58950 : Clause :=
  clause 58950 "3.(ii)" "687d77fa6af3f8a4" [
    express .organization .liability .provider [.«账号密码下全部活动责任»]] (sources := [58839])

-- 安全 · 共享或允许主体外多人使用发布账号时，组织可能共享账号致不可弥补损害
def paragraph_59024 : Clause :=
  clause 59024 "3.(b)@59024" "53a47c2878f953fe" [
    express .organization .possibility .provider [.«共享账号致不可弥补损害»]
      { required := [.«共享或允许主体外多人使用发布账号»] },
    express .organization .duty .provider [.«赔偿含利润损失»] { required := [.«共享发布账号致平台损失»] },
    express .organization .duty .provider [.«立即通知平台»]
      { alternatives := [.«未授权使用发布账号或凭据», .«其他安全事件»] },
    express .provider .disclaimer .organization [.«相关各方损害»]
      { alternatives := [.«未授权使用发布凭据», .«发布者或其人员违反本项»] }]

-- 审查 · 平台有权上传展示前要求提交审核、拒绝违法有害脆弱不兼容不当内容、随时审测或因任何理由拒绝接受
def paragraph_59953 : Clause :=
  clause 59953 "@59953" "e4c11d598ec7cd4c" [
    express .provider .power .organization [.«上传展示前要求提交审核», .«拒绝违法有害脆弱不兼容不当内容», .«随时审测或因任何理由拒绝接受»],
    express .provider .noDuty .organization [.«审查测试镜像»],
    express .organization .duty .provider [.«提交前自测确认合规兼容»] { required := [.«平台要求审核»] },
    express .organization .duty .provider [.«配合审测»] { required := [.«平台审测»] }]

-- 保证 · 组织承担的责任为镜像及任何人使用部署含描述定价授权兼容和终端约定责任
def paragraph_61056 : Clause :=
  clause 61056 "@61056" "7ebbf227e8816358" [
    express .organization .liability .provider [.«镜像及任何人使用部署含描述定价授权兼容和终端约定责任»],
    express .organization .duty .provider [.«保证有发布销售许可等必要权利并确保合法准确完整不误导不侵权»]] (needs := ["终端许可"])

-- 维护 · 组织应维护更新全部镜像文件数据及时修补
def paragraph_62026 : Clause :=
  clause 62026 "@62026" "bf1078bb278a3cfe" [
    express .organization .duty .provider [.«维护更新全部镜像文件数据及时修补»]]

-- 支持 · 组织应提供镜像支持并确保下游遵法遵约
def paragraph_62328 : Clause :=
  clause 62328 "@62328" "455629f836062287" [
    express .organization .duty .provider [.«提供镜像支持并确保下游遵法遵约»],
    express .organization .liability .provider [.«下游部署使用责任»],
    express .provider .disclaimer .organization [.«交易及争议责任»] { excluded := [.«明确书面另约»] },
    express .provider .power .organization [.«依请求或自行协助处理下游争议»],
    express .provider .noDuty .organization [.«协助处理下游争议»]]

-- 下架 · 认定违法或侵权或认定或指称欺诈或可能损害运行或其他认为不当或合适理由时，平台有权筛查删除禁用下架镜像或功能
def paragraph_63161 : Clause :=
  clause 63161 "@63161" "70e77fa2a6a2d18e" [
    express .provider .power .organization [.«筛查删除禁用下架镜像或功能»]
      { alternatives := [.«认定违法或侵权», .«认定或指称欺诈», .«可能损害运行», .«其他认为不当或合适理由»] }]

-- 下游 · 组织应按隐私政策使用下游信息并遵数据法取得必要同意或其他合法依据
def paragraph_63785 : Clause :=
  clause 63785 "@63785" "9c69030e99dc83f5" [
    express .organization .duty .provider [.«按隐私政策使用下游信息并遵数据法取得必要同意或其他合法依据»],
    express .organization .permission .provider [.«为沟通使用下游信息»] { required := [.«符合隐私政策»] },
    express .organization .ban .provider [.«他用或向第三方披露下游信息»]
      { excluded := [.«履行条款所必需»] }]
    (needs := ["国际站隐私政策@ACUP"])

-- 更新 · 组织应定期更新镜像并遵法
def paragraph_64622 : Clause :=
  clause 64622 "@64622" "914b754b6f16a404" [
    express .organization .duty .provider [.«定期更新镜像并遵法»],
    express .organization .effort .provider [.«确保镜像无漏洞»],
    express .organization .duty .provider [.«通知平台»] { required := [.«已提供信息变动或更新»] }]

-- 服务 · 平台有权随时停终调整升级限制ECS及镜像功能上传发布能力
def paragraph_65101 : Clause :=
  clause 65101 "@65101" "2ff265685568d04a" [
    express .provider .power .organization [.«随时停终调整升级限制ECS及镜像功能上传发布能力»],
    express .provider .effect .organization [.«按现状可用及瑕疵提供»],
    express .provider .disclaimer .organization [.«各方不能使用传输迟误及使用不能用的任何损失»]
      { required := [.«法律允许»] }]

-- 转让 · 平台有权向任何人转移更替镜像条款并书面通知要求更替
def paragraph_66255 : Clause :=
  clause 66255 "@66255" "098f275ff0623333" [
    express .provider .power .organization [.«向任何人转移更替镜像条款并书面通知要求更替»],
    express .organization .effect .provider [.«不可撤销同意更替»],
    express .provider .effect .organization [.«更替后免责并免此前主张»] { required := [.«镜像条款更替»] },
    express .organization .ban .provider [.«向他人转让任何镜像条款»]]

-- 授权 · 组织对应的效果为保留镜像已有权利
def paragraph_67034 : Clause :=
  clause 67034 "@67034" "262e77245e835e26" [
    express .organization .effect .provider [.«保留镜像已有权利»],
    express .provider .effect .organization [.«平台及关联方获非独占全球可转无版税付清许可», .«条款期内不可撤销»]
      { required := [.«镜像发布授权»] }]

-- 传播 · 为发布商及两级下游使用部署ECS镜像功能与内容时，平台可复制展示传播分发传输并电子提供镜像
def paragraph_67276 : Clause :=
  clause 67276 "10.(a)" "b299e762333a3511" [
    express .provider .permission .organization [.«复制展示传播分发传输并电子提供镜像»]
      { required := [.«为发布商及两级下游使用部署ECS镜像功能与内容»] }] (sources := [67034])

-- 上架 · 平台可在ECS及镜像功能列示镜像内容
def paragraph_67608 : Clause :=
  clause 67608 "10.(b)" "7fae09825157a2bc" [
    express .provider .permission .organization [.«在ECS及镜像功能列示镜像内容»]] (sources := [67034])

-- 使用 · 平台可按提供样式展示商标标识并可优化显示
def paragraph_67706 : Clause :=
  clause 67706 "10.(c)" "a5996c78f6705b10" [
    express .provider .permission .organization [.«按提供样式展示商标标识并可优化显示»],
    express .user .permission .organization [.«经ECS非独占访问使用部署镜像»]
      { required := [.«曾使用或部署该镜像», .«ECS功能允许», .«终端许可允许», .«镜像条款允许»] }] (sources := [67034])
    (needs := ["镜像终端许可"])

-- 停限 · 下列情形由平台自行判断并经通知，保留其他救济
def paragraph_68229 : Clause :=
  clause 68229 "11.1@68229" "3bb6349980a63f60" [] (reason := "下列情形由平台自行判断并经通知，保留其他救济")

-- 违约 · 已通知发布商且认定违反镜像或平台条款时，平台有权即时停终或限制镜像账号
def paragraph_68535 : Clause :=
  clause 68535 "11.1.(a)" "3a99facc92d1f83e" [
    express .provider .power .organization [.«即时停终或限制镜像账号»]
      { required := [.«已通知发布商», .«认定违反镜像或平台条款»] }] (sources := [68229])

-- 风险 · 已通知发布商且认定使用ECS或镜像功能致安全稳定风险时，平台有权即时停终或限制镜像账号
def paragraph_68599 : Clause :=
  clause 68599 "11.1.(b)" "e011511625a18d06" [
    express .provider .power .organization [.«即时停终或限制镜像账号»]
      { required := [.«已通知发布商», .«认定使用ECS或镜像功能致安全稳定风险»] }] (sources := [68229])

-- 责任 · 已通知发布商且认定使用致平台或关联方当下或未来担责时，平台有权即时停终或限制镜像账号
def paragraph_68785 : Clause :=
  clause 68785 "11.1.(c)" "dc7b1ed1ca546f5c" [
    express .provider .power .organization [.«即时停终或限制镜像账号»]
      { required := [.«已通知发布商», .«认定使用致平台或关联方当下或未来担责»] }] (sources := [68229])

-- 欺诈 · 已通知发布商且认定欺诈欺骗或违法时，平台有权即时停终或限制镜像账号
def paragraph_68952 : Clause :=
  clause 68952 "11.1.(d)" "f96e8a08bfd56647" [
    express .provider .power .organization [.«即时停终或限制镜像账号»]
      { required := [.«已通知发布商», .«认定欺诈欺骗或违法»] }] (sources := [68229])

-- 破产 · 已通知发布商且认定进入破产重组清算解散等程序时，平台有权即时停终或限制镜像账号
def paragraph_69022 : Clause :=
  clause 69022 "11.1.(e)" "2573fdffad3329a9" [
    express .provider .power .organization [.«即时停终或限制镜像账号»]
      { required := [.«已通知发布商», .«认定进入破产重组清算解散等程序»] }] (sources := [68229])

-- 后果 · 镜像条款因任何事由终止的后果
def paragraph_69138 : Clause :=
  clause 69138 "11.2@69138" "eca62c5f44f15f30" [] (reason := "镜像条款因任何事由终止的后果")

-- 清理 · 镜像条款终止时，组织应删除持有的经ECS或镜像功能提供资料
def paragraph_69233 : Clause :=
  clause 69233 "11.2.(a)" "ea0ea77dfacebbcb" [
    express .organization .duty .provider [.«删除持有的经ECS或镜像功能提供资料»]
      { required := [.«镜像条款终止»] }] (sources := [69138])

-- 访问 · 镜像条款终止时，组织对应的效果为失去镜像内容访问权
def paragraph_69486 : Clause :=
  clause 69486 "11.2.(b)" "874dae3b4ae2d459" [
    express .organization .effect .provider [.«失去镜像内容访问权»] { required := [.«镜像条款终止»] },
    express .provider .power .organization [.«酌情删除镜像内容»]
      { required := [.«镜像条款终止»],
        excluded := [.«适用法要求保留»] }] (sources := [69138])

-- 存续 · 暂停镜像账号或镜像条款终止时，平台对应的效果为第十条所赋使用镜像许可继续
def paragraph_69703 : Clause :=
  clause 69703 "11.2.(c)" "9656532109db898d" [
    express .provider .effect .organization [.«第十条所赋使用镜像许可继续»]
      { alternatives := [.«暂停镜像账号», .«镜像条款终止»] }] (sources := [69138])

-- 存续 · 镜像条款终止或镜像条款到期时，双方对应的效果为合理推定拟存续条款继续有效
def paragraph_69867 : Clause :=
  clause 69867 "11.2.(d)" "1fe9112bd6530f53" [
    express .parties .effect .provider [.«合理推定拟存续条款继续有效»]
      { alternatives := [.«镜像条款终止», .«镜像条款到期»] }] (sources := [69138])

-- 保证 · 下列为发布者陈述保证承诺
def paragraph_70067 : Clause :=
  clause 70067 "@70067" "a86da7285b802a54" [] (reason := "下列为发布者陈述保证承诺")

-- 权属 · 组织应保证本人下游或许可人拥有全部镜像权益
def paragraph_70110 : Clause :=
  clause 70110 "12.(a)" "917cc715d427a242" [
    express .organization .duty .provider [.«保证本人下游或许可人拥有全部镜像权益»]] (sources := [70067])

-- 授权 · 组织应保证拥有向平台授权的全部必要权利
def paragraph_70225 : Clause :=
  clause 70225 "12.(b)" "847dbbc908e09dc6" [
    express .organization .duty .provider [.«保证拥有向平台授权的全部必要权利»]] (sources := [70067])

-- 合法 · 组织应保证镜像及提供使用部署不违条款法规不侵权
def paragraph_70353 : Clause :=
  clause 70353 "12.(c)" "609abcef10f5ac52" [
    express .organization .duty .provider [.«保证镜像及提供使用部署不违条款法规不侵权»]] (sources := [70067])

-- 履约 · 组织应保证有权订立履行镜像条款
def paragraph_70595 : Clause :=
  clause 70595 "12.(d)" "74b3f714b6ec00b3" [
    express .organization .duty .provider [.«保证有权订立履行镜像条款»]] (sources := [70067])

-- 操作 · 组织应保证有权操作发布账号
def paragraph_70700 : Clause :=
  clause 70700 "12.(e)" "8a585052711a1f89" [
    express .organization .duty .provider [.«保证有权操作发布账号»]] (sources := [70067])

-- 索赔 · 第三方就发布商及两级下游所列事由主张时，组织应为平台关联方许可人及各自人员抗辩赔偿使免受含律师费等损害
def paragraph_70816 : Clause :=
  clause 70816 "@70816" "d6ebb402a41ad527" [
    express .organization .duty .provider [.«为平台关联方许可人及各自人员抗辩赔偿使免受含律师费等损害»]
      { required := [.«第三方就发布商及两级下游所列事由主张»] }]

-- 部署 · 第三方就发布商或两级下游使用部署提供镜像主张时，组织应抗辩赔偿保护所列主体
def paragraph_71224 : Clause :=
  clause 71224 "13.(a)" "d21c00591c7498c4" [
    express .organization .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就发布商或两级下游使用部署提供镜像主张»] }] (sources := [70816])

-- 违约 · 第三方就发布商或两级下游违反镜像条款主张时，组织应抗辩赔偿保护所列主体
def paragraph_71348 : Clause :=
  clause 71348 "13.(b)" "0f4db576dd009aae" [
    express .organization .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就发布商或两级下游违反镜像条款主张»] }] (sources := [70816])

-- 违法 · 第三方就发布商或两级下游违反法规主张时，组织应抗辩赔偿保护所列主体
def paragraph_71389 : Clause :=
  clause 71389 "13.(c)" "3bda0e8981a76900" [
    express .organization .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就发布商或两级下游违反法规主张»] }] (sources := [70816])

-- 侵权 · 第三方就发布商或两级下游镜像及使用设计推广等被指侵权挪用主张时，组织应抗辩赔偿保护所列主体
def paragraph_71439 : Clause :=
  clause 71439 "13.(d)" "fb16422219b187c8" [
    express .organization .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就发布商或两级下游镜像及使用设计推广等被指侵权挪用主张»] }] (sources := [70816])

-- 许可 · 第三方就发布商或两级下游未获所需权益许可主张时，组织应抗辩赔偿保护所列主体
def paragraph_71705 : Clause :=
  clause 71705 "13.(e)" "50d9b3d4cd7fe401" [
    express .organization .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就发布商或两级下游未获所需权益许可主张»] }] (sources := [70816])

-- 争议 · 第三方就发布商与两级下游间纠纷主张时，组织应抗辩赔偿保护所列主体
def paragraph_71920 : Clause :=
  clause 71920 "13.(f)" "58c0771c819dc1f5" [
    express .organization .duty .provider [.«抗辩赔偿保护所列主体»]
      { required := [.«第三方就发布商与两级下游间纠纷主张»] }] (sources := [70816])

-- 抗辩 · 属镜像赔偿范围时，平台有权随时接管抗辩及和解
def paragraph_71953 : Clause :=
  clause 71953 "@71953" "a6061afe05030aba" [
    express .provider .power .organization [.«随时接管抗辩及和解»] { required := [.«属镜像赔偿范围»] }]

-- 担保 · 平台对应的效果为按现状可用提供ECS服务内容
def paragraph_72104 : Clause :=
  clause 72104 "@72104" "1c03b6f6a9783bea" [
    express .provider .effect .organization [.«按现状可用提供ECS服务内容»],
    express .provider .disclaimer .organization [.«品质适用安全不侵权连续数据等明示默示法定担保»]
      { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息有效准确可靠质量稳定完整及时保证
def paragraph_72767 : Clause :=
  clause 72767 "@72767" "4ce846fe8991bb7e" [
    express .provider .disclaimer .organization [.«信息有效准确可靠质量稳定完整及时保证»] { required := [.«法律允许»] }]

-- 限责 · 平台声明免于承担任何特殊直接间接惩罚附带后果等损害
def paragraph_73067 : Clause :=
  clause 73067 "@73067" "9cec88f88e091ced" [
    express .provider .disclaimer .organization [.«任何特殊直接间接惩罚附带后果等损害»]]

-- 使用 · 使用或不能使用ECS或镜像功能致损时，平台声明免于承担任何损害
def paragraph_73432 : Clause :=
  clause 73432 "14.(a)" "9d55accd6d2760ad" [
    express .provider .disclaimer .organization [.«任何损害»]
      { required := [.«使用或不能使用ECS或镜像功能致损»] }] (sources := [73067])

-- 访问 · 第三方未授权访问数据或私人信息所致时，平台声明免于承担任何损害
def paragraph_73531 : Clause :=
  clause 73531 "14.(b)" "3c0ac6a8bf5967b7" [
    express .provider .disclaimer .organization [.«任何损害»]
      { required := [.«第三方未授权访问数据或私人信息所致»] }] (sources := [73067])

-- 行为 · 任一平台用户言行所致时，平台声明免于承担任何损害
def paragraph_73611 : Clause :=
  clause 73611 "14.(c)" "d6e09ea2b5fcb473" [
    express .provider .disclaimer .organization [.«任何损害»]
      { required := [.«任一平台用户言行所致»] }] (sources := [73067])

-- 其他 · ECS或镜像其他相关事由含过失时，平台声明免于承担任何损害
def paragraph_73683 : Clause :=
  clause 73683 "14.(d)" "249ec55ed30cc4b2" [
    express .provider .disclaimer .organization [.«任何损害»] { required := [.«ECS或镜像其他相关事由含过失»] },
    express .provider .disclaimer .organization [.«其他明示默示担保陈述条件承诺»]
      { required := [.«法律允许»],
        excluded := [.«镜像条款另有明示»] }] (sources := [73067])

-- 上限 · ECS或镜像功能使用等相关索赔，排除已另行排除或限制时，平台对应的效果为平台及代表方合计上限一百美元
def paragraph_74133 : Clause :=
  clause 74133 "@74133" "aae776bdac5c1c8f" [
    express .provider .effect .organization [.«平台及代表方合计上限一百美元»]
      { required := [.«ECS或镜像功能使用等相关索赔»],
        excluded := [.«已另行排除或限制»] },
    express .parties .priority .provider [.«限额条款优先»]
      { required := [.«镜像条款其他规定冲突»],
        excluded := [.«本段或上段规定»] }
      (takesPriority := ["镜像发布其余条款"]),
    express .organization .duty .provider [.«证明实际损失», .«自诉因发生起一年内提出»]
      { required := [.«对镜像末两段事项主张»] }]
    (needs := ["镜像发布其余条款"])

def agreement : Agreement where
  version := "alibaba-alibabacloud-membership-us-ce079a7c9a3b1cc4"
  operator := "阿里云国际站注册会员。美国居民或注册时账单地址在美国者对应 Alibaba Cloud US LLC，其他地域条件并存时须核实"
  clauses := [
    paragraph_450, paragraph_500, paragraph_2640, paragraph_2785,
    paragraph_2838, paragraph_2881, paragraph_2904, paragraph_3040,
    paragraph_3801, paragraph_4464, paragraph_5376, paragraph_7058,
    paragraph_7299, paragraph_7787, paragraph_8055, paragraph_8593,
    paragraph_8772, paragraph_9181, paragraph_9620, paragraph_10371,
    paragraph_10699, paragraph_10732, paragraph_10995, paragraph_11201,
    paragraph_11343, paragraph_11499, paragraph_11572, paragraph_11606,
    paragraph_11861, paragraph_11903, paragraph_12040, paragraph_12159,
    paragraph_12223, paragraph_12538, paragraph_12657, paragraph_12852,
    paragraph_12960, paragraph_13289, paragraph_13861, paragraph_14070,
    paragraph_14570, paragraph_14658, paragraph_15045, paragraph_15277,
    paragraph_15295, paragraph_15437, paragraph_15539, paragraph_15712,
    paragraph_15978, paragraph_16076, paragraph_16183, paragraph_16739,
    paragraph_16804, paragraph_17151, paragraph_17390, paragraph_17557,
    paragraph_17688, paragraph_17760, paragraph_17862, paragraph_18053,
    paragraph_18164, paragraph_18385, paragraph_18552, paragraph_18750,
    paragraph_18947, paragraph_19020, paragraph_19114, paragraph_19201,
    paragraph_19239, paragraph_19344, paragraph_19468, paragraph_20087,
    paragraph_20134, paragraph_20740, paragraph_20882, paragraph_21021,
    paragraph_21144, paragraph_21250, paragraph_21996, paragraph_22094,
    paragraph_22738, paragraph_23158, paragraph_23266, paragraph_23541,
    paragraph_24014, paragraph_24213, paragraph_24526, paragraph_24710,
    paragraph_24882, paragraph_25154, paragraph_25261, paragraph_25459,
    paragraph_25643, paragraph_25675, paragraph_25711, paragraph_25789,
    paragraph_26037, paragraph_26129, paragraph_26284, paragraph_26389,
    paragraph_26464, paragraph_26683, paragraph_27005, paragraph_27326,
    paragraph_27468, paragraph_27512, paragraph_27595, paragraph_28013,
    paragraph_28170, paragraph_28251, paragraph_28454, paragraph_28638,
    paragraph_28792, paragraph_29122, paragraph_29158, paragraph_29273,
    paragraph_29377, paragraph_29533, paragraph_29594, paragraph_29645,
    paragraph_29741, paragraph_30115, paragraph_30139, paragraph_30163,
    paragraph_30197, paragraph_30459, paragraph_30491, paragraph_30839,
    paragraph_31396, paragraph_31654, paragraph_31942, paragraph_32293,
    paragraph_32342, paragraph_32464, paragraph_32543, paragraph_32614,
    paragraph_32698, paragraph_33380, paragraph_33487, paragraph_33501,
    paragraph_33869, paragraph_34134, paragraph_34233, paragraph_34247,
    paragraph_34272, paragraph_34302, paragraph_34334, paragraph_34344,
    paragraph_34561, paragraph_34795, paragraph_34981, paragraph_35205,
    paragraph_35419, paragraph_35636, paragraph_35819, paragraph_36030,
    paragraph_36771, paragraph_37603, paragraph_37953, paragraph_37983,
    paragraph_37997, paragraph_38060, paragraph_38084, paragraph_38152,
    paragraph_38220, paragraph_38277, paragraph_38389, paragraph_38479,
    paragraph_38503, paragraph_38624, paragraph_38711, paragraph_38896,
    paragraph_39081, paragraph_39150, paragraph_39680, paragraph_40040,
    paragraph_40186, paragraph_40553, paragraph_40633, paragraph_41305,
    paragraph_41957, paragraph_42179, paragraph_42301, paragraph_42519,
    paragraph_42721, paragraph_43360, paragraph_43766, paragraph_44449,
    paragraph_44890, paragraph_44915, paragraph_44940, paragraph_44975,
    paragraph_45238, paragraph_45752, paragraph_45883, paragraph_45970,
    paragraph_46079, paragraph_46121, paragraph_46344, paragraph_46474,
    paragraph_46489, paragraph_46763, paragraph_46804, paragraph_47014,
    paragraph_47082, paragraph_47112, paragraph_47202, paragraph_47290,
    paragraph_47334, paragraph_47402, paragraph_48041, paragraph_48285,
    paragraph_48922, paragraph_49783, paragraph_50511, paragraph_50920,
    paragraph_51345, paragraph_51874, paragraph_52098, paragraph_52130,
    paragraph_52481, paragraph_52604, paragraph_52912, paragraph_53628,
    paragraph_54130, paragraph_54819, paragraph_55665, paragraph_56979,
    paragraph_57723, paragraph_57954, paragraph_58012, paragraph_58088,
    paragraph_58190, paragraph_58553, paragraph_58839, paragraph_58879,
    paragraph_58950, paragraph_59024, paragraph_59953, paragraph_61056,
    paragraph_62026, paragraph_62328, paragraph_63161, paragraph_63785,
    paragraph_64622, paragraph_65101, paragraph_66255, paragraph_67034,
    paragraph_67276, paragraph_67608, paragraph_67706, paragraph_68229,
    paragraph_68535, paragraph_68599, paragraph_68785, paragraph_68952,
    paragraph_69022, paragraph_69138, paragraph_69233, paragraph_69486,
    paragraph_69703, paragraph_69867, paragraph_70067, paragraph_70110,
    paragraph_70225, paragraph_70353, paragraph_70595, paragraph_70700,
    paragraph_70816, paragraph_71224, paragraph_71348, paragraph_71389,
    paragraph_71439, paragraph_71705, paragraph_71920, paragraph_71953,
    paragraph_72104, paragraph_72767, paragraph_73067, paragraph_73432,
    paragraph_73531, paragraph_73611, paragraph_73683, paragraph_74133]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
