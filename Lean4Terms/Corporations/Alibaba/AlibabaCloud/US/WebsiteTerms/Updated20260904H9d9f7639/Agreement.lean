import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_446 : Clause :=
  clause 446 "@446" "0ba241d669bacd48" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 适用 · 双方对应的效果为访问使用国际站及国际云市场受约束
def paragraph_496 : Clause :=
  clause 496 "@496" "18144fe5eaeab32e" [
    express .parties .effect .provider [.«访问使用国际站及国际云市场受约束»],
    express .user .effect .provider [.«确认阅读理解并同意条款»] { required := [.«使用国际云平台»] },
    express .user .effect .provider [.«属定义的User»] { required := [.«国际云平台注册者»] }]

-- 构成 · 双方对应的效果为使用受本协议和引用条款约束
def paragraph_1534 : Clause :=
  clause 1534 "1.1" "90b32ef2a9d8b918" [
    express .parties .effect .provider [.«使用受本协议和引用条款约束»]]

-- 隐私 · 双方对应的效果为纳入国际站隐私政策
def paragraph_1698 : Clause :=
  clause 1698 "1.1.(a)" "9e489f5175e9152f" [
    express .parties .effect .provider [.«纳入国际站隐私政策»]] (sources := [1534])
    (needs := ["国际站隐私政策@ACUP"])

-- 附件 · 双方对应的效果为纳入平台不时采纳发布的全部规则政策
def paragraph_1762 : Clause :=
  clause 1762 "1.1.(b)" "b9896938104debef" [
    express .parties .effect .provider [.«纳入平台不时采纳发布的全部规则政策»]] (sources := [1534])
    (needs := ["平台规则及政策"])

-- 修订 · 用户对应的效果为访问使用即接受条款
def paragraph_1891 : Clause :=
  clause 1891 "1.2" "92e256d102b9620d" [
    express .user .effect .provider [.«访问使用即接受条款»],
    express .user .ban .provider [.«使用国际云平台»] { excluded := [.«接受全部条款»] },
    express .provider .power .user [.«随时在平台发布修订重述»],
    express .provider .effect .user [.«发布十五天后生效»]
      { required := [.«重大修订»],
        excluded := [.«另有说明», .«适用新服务», .«适用新功能», .«遵法需要»] },
    express .provider .effect .user [.«即时或指定日生效»] { alternatives := [.«适用新服务», .«适用新功能», .«遵法需要»] },
    express .user .effect .provider [.«接受修订重述»] { required := [.«生效后继续使用»] }]

-- 附约 · 使用相关服务时，双方对应的效果为同受线上线下服务附加协议约束
def paragraph_2723 : Clause :=
  clause 2723 "1.3" "ea26509e216e6296" [
    express .parties .effect .provider [.«同受线上线下服务附加协议约束»] { required := [.«使用相关服务»] },
    express .parties .priority .provider [.«附加协议优先»]
      { required := [.«与附加协议冲突», .«限所辖服务部分»] }
      (takesPriority := ["网站条款"])]
    (needs := ["网站条款", "国际站会员协议@ACU", "国际站产品条款@ACUT", "其他附加协议"])

-- 第三方 · 平台可能通过链接联名网站接入第三方服务
def paragraph_3345 : Clause :=
  clause 3345 "1.4" "ce075dd0f3d42b24" [
    express .provider .possibility .user [.«通过链接联名网站接入第三方服务»],
    express .user .possibility .provider [.«需交数据或签附加协议»] { required := [.«使用第三方网站»] },
    express .parties .effect .provider [.«网站条款不管辖且平台不控制提交信息»]
      { required := [.«第三方网站»],
        excluded := [.«另有说明»] },
    express .user .liability .provider [.«访问使用第三方网站全部风险»]] (needs := ["第三方网站协议"])

-- 年龄 · 相关法域未成年时，未成年人应取得监护许可注册使用并请其共同阅读
def paragraph_4124 : Clause :=
  clause 4124 "1.5" "eedb5aec49ee9642" [
    express .minor .duty .provider [.«取得监护许可注册使用并请其共同阅读»] { required := [.«相关法域未成年»] },
    express .guardian .effect .provider [.«同受条款约束»] { required := [.«允许孩子注册使用»] },
    express .guardian .liability .provider [.«孩子账号活动»] { required := [.«允许孩子注册使用»] }]

-- 转让 · 平台有权向任何人或实体转让或更替部分全部条款权义
def paragraph_4580 : Clause :=
  clause 4580 "1.6" "2ddb47a06ec0a0e0" [
    express .provider .power .user [.«向任何人或实体转让或更替部分全部条款权义»],
    express .provider .possibility .user [.«书面含平台公告通知更替»] { required := [.«条款更替»] },
    express .user .effect .provider [.«不可撤销同意更替»],
    express .provider .effect .user [.«免除义务及更替前索赔请求等»] { required := [.«条款更替»] }]

-- 限制 · 用户不得向任何主体转让全部或部分条款
def paragraph_5227 : Clause :=
  clause 5227 "1.7" "90978ad773656605" [
    express .user .ban .provider [.«向任何主体转让全部或部分条款»]]

-- 条件 · 访问使用国际云平台时，用户应遵守适用法律法规及条款
def paragraph_5351 : Clause :=
  clause 5351 "2.1" "89285536c50926a0" [
    express .user .duty .provider [.«遵守适用法律法规及条款»] { required := [.«访问使用国际云平台»] }]

-- 限制 · 下列与访问使用平台有关的行为禁止
def paragraph_5524 : Clause :=
  clause 5524 "2.2" "189701ca9ba797e6" [] (reason := "下列与访问使用平台有关的行为禁止")

-- 守法 · 与国际云平台使用有关时，用户不得违法欺骗误导冒充虚假关联等
def paragraph_5630 : Clause :=
  clause 5630 "2.2.(a)" "bb96f7f64d125358" [
    express .user .ban .provider [.«违法欺骗误导冒充虚假关联等»]
      { required := [.«与国际云平台使用有关»] }] (sources := [5524])

-- 侵权 · 与国际云平台使用有关时，用户不得侵害第三方知识产权财产公开隐私等权利
def paragraph_5978 : Clause :=
  clause 5978 "2.2.(b)" "ce26c84cdd30116e" [
    express .user .ban .provider [.«侵害第三方知识产权财产公开隐私等权利»]
      { required := [.«与国际云平台使用有关»] } (ways := [.direct, .assist, .encourage])] (sources := [5524])

-- 冒名 · 与国际云平台使用有关时，用户不得冒充虚假陈述自己或关联关系等欺诈行为
def paragraph_6218 : Clause :=
  clause 6218 "2.2.(c)" "5a5d480b8a057345" [
    express .user .ban .provider [.«冒充虚假陈述自己或关联关系等欺诈行为»]
      { required := [.«与国际云平台使用有关»] }] (sources := [5524])

-- 风险 · 与国际云平台使用有关时，用户不得危及平台或第三方安全稳定
def paragraph_6386 : Clause :=
  clause 6386 "2.2.(d)" "f1e90bd1f2cf70da" [
    express .user .ban .provider [.«危及平台或第三方安全稳定»]
      { required := [.«与国际云平台使用有关»] }] (sources := [5524])

-- 责任 · 与国际云平台使用有关时，用户不得使平台或关联方现在或未来承担责任
def paragraph_6530 : Clause :=
  clause 6530 "2.2.(e)" "7e28f662d5109934" [
    express .user .ban .provider [.«使平台或关联方现在或未来承担责任»]
      { required := [.«与国际云平台使用有关»] }] (sources := [5524])

-- 资料 · 下列限制按各项材料和用途核对
def paragraph_6641 : Clause :=
  clause 6641 "2.3" "0bf63fd650de3ffe" [] (reason := "下列限制按各项材料和用途核对")

-- 传播 · 用户不得平台取得的资料
def paragraph_6674 : Clause :=
  clause 6674 "2.3.(a)" "198318874f04bfd4" [
    express .user .ban .provider [.«平台取得的资料»] (ways := [.copy, .download, .publish, .distribute]),
    express .user .ban .provider [.«销售转售或商业利用平台取得的资料»]] (sources := [6641])

-- 汇编 · 用户不得人工或自动系统提取资料汇编建库建目录
def paragraph_6941 : Clause :=
  clause 6941 "2.3.(b)" "97ab94c5aef38d76" [
    express .user .ban .provider [.«人工或自动系统提取资料汇编建库建目录»]] (sources := [6641])

-- 内容 · 用户不得诽谤淫秽辱骂侵私或冒犯材料
def paragraph_7180 : Clause :=
  clause 7180 "2.3.(c)" "2714ac938eb427c9" [
    express .user .ban .provider [.«诽谤淫秽辱骂侵私或冒犯材料»] (ways := [.upload, .post, .transmit]),
    express .user .ban .provider [.«以其他方式在平台提供该等材料»]] (sources := [6641])

-- 侵权 · 用户不得使用侵害或挪用他人知识产权等权益的材料
def paragraph_7353 : Clause :=
  clause 7353 "2.3.(d)" "71f133fdced77915" [
    express .user .ban .provider [.«使用侵害或挪用他人知识产权等权益的材料»]] (sources := [6641])

-- 用途 · 排除条款明许该用途或附加协议明许该用途时，用户不得为未明许用途使用材料
def paragraph_7510 : Clause :=
  clause 7510 "2.3.(e)" "4d65ca687c7d2c12" [
    express .user .ban .provider [.«为未明许用途使用材料»]
      { excluded := [.«条款明许该用途», .«附加协议明许该用途»] }] (sources := [6641])

-- 系统 · 平台或其他用户相关系统及列举其他行为
def paragraph_7613 : Clause :=
  clause 7613 "2.4" "f6bafad2ffc9481f" [] (reason := "平台或其他用户相关系统及列举其他行为")

-- 安全 · 用户不得尝试损害安全完整性或取得未授权访问
def paragraph_7646 : Clause :=
  clause 7646 "2.4.(a)" "28ad52031d40ba18" [
    express .user .ban .provider [.«尝试损害安全完整性或取得未授权访问»]] (sources := [7613])

-- 监测 · 用户不得监测相关系统数据或流量
def paragraph_7916 : Clause :=
  clause 7916 "2.4.(b)" "bc84ada22e6a7791" [
    express .user .ban .provider [.«监测相关系统数据或流量»]] (sources := [7613])

-- 测试 · 用户不得探测测试扫描弱点或违反安全认证措施
def paragraph_7959 : Clause :=
  clause 7959 "2.4.(c)" "418024c1579ddd9b" [
    express .user .ban .provider [.«探测测试扫描弱点或违反安全认证措施»]] (sources := [7613])

-- 伪造 · 用户不得伪造报头身份或通信来源
def paragraph_8094 : Clause :=
  clause 8094 "2.4.(d)" "634c907f61727838" [
    express .user .ban .provider [.«伪造报头身份或通信来源»]] (sources := [7613])

-- 采集 · 用户不得对系统爬取抓取或挖掘
def paragraph_8214 : Clause :=
  clause 8214 "2.4.(e)" "e2b9dae3cba54510" [
    express .user .ban .provider [.«对系统爬取抓取或挖掘»]] (sources := [7613])

-- 干扰 · 用户不得网络攻击或其他干扰正常运作
def paragraph_8279 : Clause :=
  clause 8279 "2.4.(f)" "615746886d091157" [
    express .user .ban .provider [.«网络攻击或其他干扰正常运作»]] (sources := [7613])

-- 服务 · 用户不得运行开放代理等网络服务
def paragraph_8595 : Clause :=
  clause 8595 "2.4.(g)" "22c0ca5c11d4e890" [
    express .user .ban .provider [.«运行开放代理等网络服务»]] (sources := [7613])

-- 垃圾 · 用户不得分发发送或协助发送未经请求的商业电子消息、违法滥发消息
def paragraph_8715 : Clause :=
  clause 8715 "2.4.(h)" "50ae2c3dd00b4596" [
    express .user .ban .provider [.«分发发送或协助发送未经请求的商业电子消息», .«违法滥发消息»]] (sources := [7613])

-- 滥用 · 用户不得其他平台自行认为构成网络滥用的行为
def paragraph_8911 : Clause :=
  clause 8911 "2.4.(i)" "e29bfb26690df29a" [
    express .user .ban .provider [.«其他平台自行认为构成网络滥用的行为»]] (sources := [7613])

-- 提交 · 向平台披露材料或向平台提交材料时，用户应保证有充分权能资格授权且按约使用不致平台被追责
def paragraph_9020 : Clause :=
  clause 9020 "2.5" "848b9b67ebe01d39" [
    express .user .duty .provider [.«保证有充分权能资格授权且按约使用不致平台被追责»]
      { alternatives := [.«向平台披露材料», .«向平台提交材料»] }]

-- 数据 · 与平台使用有关，排除个人数据时，双方对应的效果为这里的数据指注册活动等提供或收集的信息
def paragraph_9347 : Clause :=
  clause 9347 "2.6" "306431a7ae71bd8b" [
    express .parties .effect .provider [.«这里的数据指注册活动等提供或收集的信息»]
      { required := [.«与平台使用有关»],
        excluded := [.«个人数据»] }]
    (needs := ["国际站隐私政策@ACUP"])

-- 委外 · 与平台使用有关，排除个人数据时，平台可酌情向关联方和分包方转移或交其存储处理含境外
def paragraph_9845 : Clause :=
  clause 9845 "2.6.(a)" "4e15a2d416ebefde" [
    express .provider .permission .user [.«酌情向关联方和分包方转移或交其存储处理含境外»]
      { required := [.«与平台使用有关»],
        excluded := [.«个人数据»] }] (sources := [9347])

-- 跨境 · 与平台使用有关，排除个人数据时，用户对应的效果为确认跨境必要并授权代转存处理
def paragraph_10055 : Clause :=
  clause 10055 "2.6.(b)" "98c42bf666de694c" [
    express .user .effect .provider [.«确认跨境必要并授权代转存处理»]
      { required := [.«与平台使用有关»],
        excluded := [.«个人数据»] }] (sources := [9347])
    (needs := ["附加协议"])

-- 披露 · 与平台使用有关，排除个人数据，明示同意或默示同意或条款或另约允许或适用法或程序或合法政府要求或平台及所列关联主体被索赔或可能被索赔时，平台可对外披露非个人数据
def paragraph_10588 : Clause :=
  clause 10588 "2.6.(c)" "cf7500930cf127e7" [
    express .provider .permission .user [.«对外披露非个人数据»]
      { required := [.«与平台使用有关»],
        excluded := [.«个人数据»],
        alternatives := [.«明示同意», .«默示同意», .«条款或另约允许», .«适用法或程序或合法政府要求», .«平台及所列关联主体被索赔或可能被索赔»] }] (sources := [9347])

-- 地址 · 平台有权自行指定服务接入域名或网址
def paragraph_11064 : Clause :=
  clause 11064 "2.7" "0a753600e30bcfb5" [
    express .provider .power .user [.«自行指定服务接入域名或网址»],
    express .user .duty .provider [.«自费实施系统对接必要改变»] { required := [.«接入变化需对接»] }]

-- 处置 · 合理认定违法或合理认定违约或合理认定可能致平台或关联方担责时，平台有权移除更改或拒绝提交展示内容
def paragraph_11409 : Clause :=
  clause 11409 "2.8" "32fcea57234c5ff4" [
    express .provider .power .user [.«移除更改或拒绝提交展示内容»]
      { alternatives := [.«合理认定违法», .«合理认定违约», .«合理认定可能致平台或关联方担责»] },
    express .provider .power .user [.«酌情警告移除或依法请求赔偿»],
    express .provider .power .user [.«依第三章停户或终止»] { required := [.«符合第三点七条»] },
    express .provider .power .user [.«限制拒绝或禁止以后用其他服务»]
      { required := [.«符合附加协议»] }]
    (needs := ["相关附加协议"])

-- 账号 · 使用须开户的部分或全部服务时，用户应注册会员并开户
def paragraph_12382 : Clause :=
  clause 12382 "3.1" "66116c68e2f8f6f6" [
    express .user .duty .provider [.«注册会员并开户»] { required := [.«使用须开户的部分或全部服务»] }]

-- 自负 · 下列凭证及活动由账号使用者负责
def paragraph_12554 : Clause :=
  clause 12554 "3.2" "9faccffc0e795fca" [] (reason := "下列凭证及活动由账号使用者负责")

-- 凭证 · 用户承担的责任为独自承担账号凭证保密责任
def paragraph_12594 : Clause :=
  clause 12594 "3.2.(i)" "9290ca0a53f40d17" [
    express .user .liability .provider [.«独自承担账号凭证保密责任»]] (sources := [12554])

-- 安全 · 用户承担的责任为全部账号活动
def paragraph_12700 : Clause :=
  clause 12700 "3.2.(ii)" "3a56f4d6a4be7d2d" [
    express .user .liability .provider [.«全部账号活动»],
    express .user .possibility .provider [.«共享账号致不可弥补损害»] { required := [.«与他人共享或允许第三方用账号»] },
    express .user .duty .provider [.«赔偿含利润损失»] { required := [.«共享账号致平台损失»] },
    express .user .duty .provider [.«立即通知平台»] { alternatives := [.«未授权使用账号或凭据», .«其他安全事件»] },
    express .provider .disclaimer .user [.«未授权使用账号所致各方损失»]] (sources := [12554])

-- 信息 · 下列资料提供更新及补充
def paragraph_13372 : Clause :=
  clause 13372 "3.3" "6f7c23882fd4fc6b" [] (reason := "下列资料提供更新及补充")

-- 填写 · 用户应提交本人业务及所需其他真实准确最新完整资料
def paragraph_13390 : Clause :=
  clause 13390 "3.3.(a)" "fdd8b9840eaa8e64" [
    express .user .duty .provider [.«提交本人业务及所需其他真实准确最新完整资料»]] (sources := [13372])

-- 更新 · 用户应维护及时更正以保持真实准确最新完整
def paragraph_13536 : Clause :=
  clause 13536 "3.3.(b)" "e517a63d497d3104" [
    express .user .duty .provider [.«维护及时更正以保持真实准确最新完整»]] (sources := [13372])

-- 补充 · 客户服务需要或风险控制需要或反欺诈需要或合规需要时，用户应在要求期限补交资料
def paragraph_13656 : Clause :=
  clause 13656 "3.3.(c)" "8ac3bf8aede749a8" [
    express .user .duty .provider [.«在要求期限补交资料»]
      { alternatives := [.«客户服务需要», .«风险控制需要», .«反欺诈需要», .«合规需要»] }] (sources := [13372])

-- 转售 · 排除平台事先书面同意时，用户不得出售转让或再许可账号
def paragraph_13830 : Clause :=
  clause 13830 "3.4" "dc95eaa50fad694f" [
    express .user .ban .provider [.«出售转让或再许可账号»] { excluded := [.«平台事先书面同意»] }]

-- 联登 · 平台可能跨本平台和关联平台提供统一登录及账号体验
def paragraph_13936 : Clause :=
  clause 13936 "3.5" "0201f3a641980563" [
    express .provider .possibility .user [.«跨本平台和关联平台提供统一登录及账号体验»],
    express .parties .effect .provider [.«关联平台含QwenCloud等现有未来服务»]]

-- 共享 · 实现统一登录，身份验证或账号安全或连贯体验时，平台可与关联方在关联平台间共享处理账号标识信息
def paragraph_14397 : Clause :=
  clause 14397 "3.5.(a)" "04907310eb62237e" [
    express .provider .permission .user [.«与关联方在关联平台间共享处理账号标识信息»]
      { required := [.«实现统一登录»],
        alternatives := [.«身份验证», .«账号安全», .«连贯体验»] },
    express .provider .ban .user [.«用于其他目的»] { required := [.«统一登录标识共享»] }] (sources := [13936])

-- 同步 · 统一账号场景时，平台可与关联方跨平台同步账号全部相关资料含安全设置及认证状态
def paragraph_14759 : Clause :=
  clause 14759 "3.5.(b)" "36e26e97160e0084" [
    express .provider .permission .user [.«与关联方跨平台同步账号全部相关资料含安全设置及认证状态»]
      { required := [.«统一账号场景»] },
    express .provider .effect .user [.«变更同时影响其他全部关联平台»]
      { required := [.«启用了账号同步», .«在一处更改账号»] }] (sources := [13936])

-- 裁量 · 平台有权酌定实施维护修改或终止统一账号体系
def paragraph_15175 : Clause :=
  clause 15175 "3.5.(c)" "20d0360412eeb466" [
    express .provider .power .user [.«酌定实施维护修改或终止统一账号体系»]] (sources := [13936])

-- 纳入 · 平台有权决定是否纳入任一现有或未来平台
def paragraph_15406 : Clause :=
  clause 15406 "3.5.i)" "b7517fcea3e85628" [
    express .provider .power .user [.«决定是否纳入任一现有或未来平台»]] (sources := [13936, 15175])

-- 调整 · 平台有权随时调整统一账号范围特性或规则
def paragraph_15498 : Clause :=
  clause 15498 "3.5.ii)" "a415386b19271dfb" [
    express .provider .power .user [.«随时调整统一账号范围特性或规则»]] (sources := [13936, 15175])

-- 停用 · 已作合理通知时，平台有权全部或部分停用统一账号系统
def paragraph_15585 : Clause :=
  clause 15585 "3.5.iii)" "725d5dbbdae94b4f" [
    express .provider .power .user [.«全部或部分停用统一账号系统»]
      { required := [.«已作合理通知»] }] (sources := [13936, 15175])

-- 责任 · 依第三点五条丙项作决定时，平台对应的效果为不构成违约
def paragraph_15706 : Clause :=
  clause 15706 "3.5@15706" "6594869e37511dea" [
    express .provider .effect .user [.«不构成违约»] { required := [.«依第三点五条丙项作决定»] },
    express .provider .effect .user [.«不限制依法不可排除责任»]] (sources := [13936, 15175])

-- 拒绝 · 平台有权自行拒绝注册含曾违约被终止
def paragraph_15933 : Clause :=
  clause 15933 "3.6" "a852041645c7cca4" [
    express .provider .power .user [.«自行拒绝注册含曾违约被终止»]]

-- 停限 · 保留其他救济，以通知及平台自行判断分项事实为条件
def paragraph_16186 : Clause :=
  clause 16186 "3.7" "6a356bd79afac6c8" [] (reason := "保留其他救济，以通知及平台自行判断分项事实为条件")

-- 违约 · 已通知用户，自行认定违反网站条款或自行认定违反附加协议时，平台有权即时暂停终止或限制账号
def paragraph_16371 : Clause :=
  clause 16371 "3.7.(a)" "0b31ef867d1924e1" [
    express .provider .power .user [.«即时暂停终止或限制账号»]
      { required := [.«已通知用户»],
        alternatives := [.«自行认定违反网站条款», .«自行认定违反附加协议»] }] (sources := [16186])

-- 破产 · 已通知用户且自行认定进入破产重组清算解散等程序时，平台有权即时暂停终止或限制账号
def paragraph_16426 : Clause :=
  clause 16426 "3.7.(b)" "04f467f5343bb8d9" [
    express .provider .power .user [.«即时暂停终止或限制账号»]
      { required := [.«已通知用户», .«自行认定进入破产重组清算解散等程序»] }] (sources := [16186])

-- 担保 · 平台对应的效果为按现状可用及瑕疵提供
def paragraph_16559 : Clause :=
  clause 16559 "4.1" "014278f04f3b7027" [
    express .provider .effect .user [.«按现状可用及瑕疵提供»],
    express .provider .disclaimer .user [.«平台品质性能适销适用不侵权安全连续等及信息服务保证»]
      { required := [.«法律允许»],
        excluded := [.«本协议明确列明»] },
    express .provider .effect .user [.«口头书面建议不产生额外担保»]]

-- 赔偿 · 使用平台引致或违反条款引致时，用户应赔偿平台及关联方董事管理人员雇员并保障免受损失索赔责任
def paragraph_17975 : Clause :=
  clause 17975 "4.2" "339c783717eae614" [
    express .user .duty .provider [.«赔偿平台及关联方董事管理人员雇员并保障免受损失索赔责任»]
      { alternatives := [.«使用平台引致», .«违反条款引致»] },
    express .provider .disclaimer .user [.«他人发布提交材料责任»],
    express .user .liability .provider [.«他人材料致损风险»],
    express .provider .power .user [.«独占控制抗辩»] { required := [.«属用户赔偿范围»] },
    express .user .duty .provider [.«协助抗辩并赔偿合理律师费»] { required := [.«平台接手抗辩»] }]

-- 限责 · 法律允许时，平台声明免于承担特别直接间接惩罚附带后果损害含利润中断资料损失
def paragraph_19061 : Clause :=
  clause 19061 "4.3" "676405edf7fd950f" [
    express .provider .disclaimer .user [.«特别直接间接惩罚附带后果损害含利润中断资料损失»] { required := [.«法律允许»] }]

-- 限责 · 下列损害限适用法许可，跨合同过失侵权衡平等事由
def paragraph_19345 : Clause :=
  clause 19345 "4.4" "b83f5c5700347d69" [] (reason := "下列损害限适用法许可，跨合同过失侵权衡平等事由")

-- 使用 · 法律允许，使用平台导致或无法使用平台导致时，平台声明免于承担任何损害
def paragraph_19579 : Clause :=
  clause 19579 "4.4.(a)" "941e84f568e6ff55" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«法律允许»],
        alternatives := [.«使用平台导致», .«无法使用平台导致»] }] (sources := [19345])

-- 权利 · 法律允许，用户侵害第三方权利所致或针对用户的抗辩或补偿主张所致时，平台声明免于承担任何损害
def paragraph_19640 : Clause :=
  clause 19640 "4.4.(b)" "1ad4b07350da26aa" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«法律允许»],
        alternatives := [.«用户侵害第三方权利所致», .«针对用户的抗辩或补偿主张所致»] }] (sources := [19345])

-- 访问 · 法律允许且第三方未授权访问数据或私人信息所致时，平台声明免于承担任何损害
def paragraph_19859 : Clause :=
  clause 19859 "4.4.(c)" "08ab293756c59f5a" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«法律允许», .«第三方未授权访问数据或私人信息所致»] }] (sources := [19345])

-- 行为 · 法律允许且用户言行所致时，平台声明免于承担任何损害
def paragraph_19940 : Clause :=
  clause 19940 "4.4.(d)" "7b6d6b0aab0cb590" [
    express .provider .disclaimer .user [.«任何损害»]
      { required := [.«法律允许», .«用户言行所致»] }] (sources := [19345])

-- 外因 · 自然事件或超合理控制因素直接间接导致，排除附加协议另有规定时，平台声明免于承担平台或服务延迟失败中断
def paragraph_19990 : Clause :=
  clause 19990 "@19990" "85ba847a8a3011e4" [
    express .provider .disclaimer .user [.«平台或服务延迟失败中断»]
      { required := [.«自然事件或超合理控制因素直接间接导致»],
        excluded := [.«附加协议另有规定»] }]
    (needs := ["附加协议"])

-- 版权 · 认为作品被侵权复制时，用户可以法定完整详情书面通知指定代表
def paragraph_20814 : Clause :=
  clause 20814 "6.1" "024829e1e77b546b" [
    express .user .permission .provider [.«以法定完整详情书面通知指定代表»]
      { required := [.«认为作品被侵权复制»] }]
    (needs := ["Copyright Act 2021"])

-- 接收 · 指定法律及合规部门
def paragraph_21072 : Clause :=
  clause 21072 "6.1@21072" "1fac84ea67fc6b1a" [] (sources := [20814]) (reason := "指定法律及合规部门")

-- 地址 · 指定送达楼层及大厦
def paragraph_21097 : Clause :=
  clause 21097 "6.1@21097" "eb3c0687fde2e08c" [] (sources := [20814]) (reason := "指定送达楼层及大厦")

-- 地址 · 指定街道及地区
def paragraph_21127 : Clause :=
  clause 21127 "6.1@21127" "9af3696eefafab80" [] (sources := [20814]) (reason := "指定街道及地区")

-- 地域 · 指定接收地为香港
def paragraph_21159 : Clause :=
  clause 21159 "6.1@21159" "1f3a64d5d38a7093" [] (sources := [20814]) (reason := "指定接收地为香港")

-- 资格 · 排除英文通知时，平台对应的效果为拒绝不合通知
def paragraph_21169 : Clause :=
  clause 21169 "6.2" "cb6a05daab916c3e" [
    express .provider .effect .user [.«拒绝不合通知»] { excluded := [.«英文通知»] },
    express .provider .effect .user [.«拒绝不合通知»]
      { excluded := [.«符合版权法其他适用法及条款»] }]
    (needs := ["Copyright Act 2021"])

-- 救济 · 收到合格侵权通知时，平台应妥善考虑侵权通知
def paragraph_21370 : Clause :=
  clause 21370 "6.3" "bbe2cbed8df6f74a" [
    express .provider .duty .user [.«妥善考虑侵权通知»] { required := [.«收到合格侵权通知»] },
    express .provider .possibility .user [.«视性质采取进一步措施»] { required := [.«收到合格侵权通知»] },
    express .user .ban .provider [.«对平台就侵权材料采取法律行动或救济»] { excluded := [.«已先发侵权通知»] },
    express .user .ban .provider [.«对平台就侵权材料采取法律行动或救济»] { excluded := [.«已给充分移除机会»] },
    express .user .ban .provider [.«对平台就侵权材料采取法律行动或救济»] { excluded := [.«随后拒绝移除», .«合理时间未移除»] },
    express .user .effect .provider [.«放弃且不行使就此前材料向平台追诉权»] { required := [.«平台依通知移除»] }]

-- 知产 · 平台对应的效果为平台权属及知产归平台和关联方且所列标记受保护
def paragraph_22385 : Clause :=
  clause 22385 "7.1" "d138bbb883e3110f" [
    express .provider .effect .user [.«平台权属及知产归平台和关联方且所列标记受保护»],
    express .user .ban .provider [.«未获授权复制修改使用发布所列标记»]]

-- 定义 · 下列知识产权及附属收益诉权范围
def paragraph_22933 : Clause :=
  clause 22933 "7.2" "abcc607567bc308e" [] (reason := "下列知识产权及附属收益诉权范围")

-- 范围 · 双方对应的效果为含著作专利商标软件数据库技术等可否登记及全球同效未来媒介权益
def paragraph_22980 : Clause :=
  clause 22980 "7.2.(a)" "07439ca2ee82a9ca" [
    express .parties .effect .provider [.«含著作专利商标软件数据库技术等可否登记及全球同效未来媒介权益»]] (sources := [22933])

-- 相关 · 双方对应的效果为包括上述权利有关许可同意命令法律等权益
def paragraph_23588 : Clause :=
  clause 23588 "7.2.(b)" "f3e00baca2b4046f" [
    express .parties .effect .provider [.«包括上述权利有关许可同意命令法律等权益»]] (sources := [22933])

-- 类似 · 双方对应的效果为含现在未来同类或相似权益
def paragraph_23731 : Clause :=
  clause 23731 "7.2.(c)" "a9909a0bb2d82dd8" [
    express .parties .effect .provider [.«含现在未来同类或相似权益»]] (sources := [22933])

-- 收益 · 双方对应的效果为含现有未来收益许可费赔偿请求及款项权利
def paragraph_23871 : Clause :=
  clause 23871 "7.2.(d)" "912b5e5832051555" [
    express .parties .effect .provider [.«含现有未来收益许可费赔偿请求及款项权利»]] (sources := [22933])

-- 诉权 · 双方对应的效果为含过去未来侵权的普通法及衡平法诉权
def paragraph_23995 : Clause :=
  clause 23995 "7.2.(e)" "cd79a4eb935d37c1" [
    express .parties .effect .provider [.«含过去未来侵权的普通法及衡平法诉权»]] (sources := [22933])

-- 完整 · 双方对应的效果为构成平台访问使用完整约定
def paragraph_24113 : Clause :=
  clause 24113 "8.1" "8775ad4ea2dcf111" [
    express .parties .effect .provider [.«构成平台访问使用完整约定»],
    express .parties .priority .provider [.«本条款替代在先协议»]
      { required := [.«相同事项»] }
      (takesPriority := ["先前口头书面协议"])]
    (needs := ["先前口头书面协议"])

-- 关系 · 双方对应的效果为双方独立且不成立代理合伙合营雇佣特许关系
def paragraph_24356 : Clause :=
  clause 24356 "8.2" "93b129988bf729a0" [
    express .parties .effect .provider [.«双方独立且不成立代理合伙合营雇佣特许关系»]]

-- 分割 · 有管辖权裁判个别条款无效或不可执行时，双方对应的效果为其余条款效力执行力维持
def paragraph_24547 : Clause :=
  clause 24547 "8.3" "471a8bbe6da4a15f" [
    express .parties .effect .provider [.«其余条款效力执行力维持»] { required := [.«有管辖权裁判个别条款无效或不可执行»] }]

-- 放弃 · 未行使权利或未追究违约时，平台对应的效果为不失后续或类似违约追责权
def paragraph_24770 : Clause :=
  clause 24770 "8.4" "e4c9f4fc471f4607" [
    express .provider .effect .user [.«不失后续或类似违约追责权»] { alternatives := [.«未行使权利», .«未追究违约»] }]

-- 转委 · 排除平台事先书面同意时，用户不得向第三方委托转让再许可分包权义
def paragraph_24963 : Clause :=
  clause 24963 "8.5" "c6af146a8b614360" [
    express .user .ban .provider [.«向第三方委托转让再许可分包权义»] { excluded := [.«平台事先书面同意»] }]

-- 救济 · 排除明确排他时，双方对应的效果为行使无损其他普通法或衡平法权利救济
def paragraph_25136 : Clause :=
  clause 25136 "8.6" "cc327c023bdd96dc" [
    express .parties .effect .provider [.«行使无损其他普通法或衡平法权利救济»] { excluded := [.«明确排他»] }]

-- 第三方 · 非缔约方，排除平台或其关联方时，第三方对应的效果为不得依指定第三方权利法执行本条款
def paragraph_25339 : Clause :=
  clause 25339 "8.7" "061e2922a2d6c5ac" [
    express .external .effect .provider [.«不得依指定第三方权利法执行本条款»]
      { required := [.«非缔约方»],
        excluded := [.«平台或其关联方»] }]

-- 法律 · 双方对应的效果为新加坡法排除冲突规范
def paragraph_25585 : Clause :=
  clause 25585 "9.1" "04bf663143d2202d" [
    express .parties .effect .provider [.«新加坡法排除冲突规范»]]

-- 仲裁 · 网站条款相关争议含存效终止时，双方应新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁
def paragraph_25692 : Clause :=
  clause 25692 "9.2" "8adaf1498885950a" [
    express .parties .duty .provider [.«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁»]
      { required := [.«网站条款相关争议含存效终止»] },
    express .parties .effect .provider [.«仲裁协议适用新加坡法»]] (needs := ["SIAC仲裁规则"])

def agreement : Agreement where
  version := "alibaba-alibabacloud-websiteterms-us-9d9f7639c17d3db5"
  operator := "Alibaba Cloud (Singapore) Private Limited 及／或其关联方（国际站和国际云市场使用条款）"
  clauses := [
    paragraph_446, paragraph_496, paragraph_1534, paragraph_1698,
    paragraph_1762, paragraph_1891, paragraph_2723, paragraph_3345,
    paragraph_4124, paragraph_4580, paragraph_5227, paragraph_5351,
    paragraph_5524, paragraph_5630, paragraph_5978, paragraph_6218,
    paragraph_6386, paragraph_6530, paragraph_6641, paragraph_6674,
    paragraph_6941, paragraph_7180, paragraph_7353, paragraph_7510,
    paragraph_7613, paragraph_7646, paragraph_7916, paragraph_7959,
    paragraph_8094, paragraph_8214, paragraph_8279, paragraph_8595,
    paragraph_8715, paragraph_8911, paragraph_9020, paragraph_9347,
    paragraph_9845, paragraph_10055, paragraph_10588, paragraph_11064,
    paragraph_11409, paragraph_12382, paragraph_12554, paragraph_12594,
    paragraph_12700, paragraph_13372, paragraph_13390, paragraph_13536,
    paragraph_13656, paragraph_13830, paragraph_13936, paragraph_14397,
    paragraph_14759, paragraph_15175, paragraph_15406, paragraph_15498,
    paragraph_15585, paragraph_15706, paragraph_15933, paragraph_16186,
    paragraph_16371, paragraph_16426, paragraph_16559, paragraph_17975,
    paragraph_19061, paragraph_19345, paragraph_19579, paragraph_19640,
    paragraph_19859, paragraph_19940, paragraph_19990, paragraph_20814,
    paragraph_21072, paragraph_21097, paragraph_21127, paragraph_21159,
    paragraph_21169, paragraph_21370, paragraph_22385, paragraph_22933,
    paragraph_22980, paragraph_23588, paragraph_23731, paragraph_23871,
    paragraph_23995, paragraph_24113, paragraph_24356, paragraph_24547,
    paragraph_24770, paragraph_24963, paragraph_25136, paragraph_25339,
    paragraph_25585, paragraph_25692]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
