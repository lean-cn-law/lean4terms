import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Lark.US.CustomerServices.Effective20260122Hf903186f

open Lean4Terms.Agreements

-- 服务 · 平台对应的效果为平台产品软件内容及所提供应用服务均在范围内
def paragraph_94 : Clause :=
  clause 94 "@94" "72aedf730d5ec5de" [
    express .provider .effect .user [.«平台产品软件内容及所提供应用服务均在范围内»]]

-- 订约与支付 · 客户含以个人名义建工作区和组织者
def paragraph_400 : Clause :=
  clause 400 "@400" "183a6448d8db8e23" [
    express .parties .effect .provider [.«合资公司与客户连同适用订单订约»] { required := [.«美国客户»] },
    express .provider .effect .user [.«协同所列服务商伙伴及关联方提供部分功能»],
    express .external .liability .provider [.«商业合作方及其关联方独负支付和财务义务»]]
    (needs := ["订单", "美国第14352号行政令"])

-- 行为准则 · 客户时，用户应遵守纳入的行为准则
def paragraph_1586 : Clause :=
  clause 1586 "@1586" "bcdf4e56119c30b3" [
    express .user .duty .provider [.«遵守纳入的行为准则»] { required := [.«客户»] },
    express .parties .possibility .provider [.«适用服务专属及附加约定»]
      { required := [.«使用特定功能»] }]
    (needs := ["Lark行为准则", "服务专属条款与附加政策"])

-- 行业条款 · 行业补充条款适用时，用户对应的效果为接受相关行业补充条款
def paragraph_1858 : Clause :=
  clause 1858 "@1858" "bbe1fbd765aa5e04" [
    express .user .effect .provider [.«接受相关行业补充条款»] { required := [.«行业补充条款适用»] },
    express .provider .priority .user [.«行业补充条款优先»]
      { required := [.«行业补充条款适用», .«条款冲突»] }
      (takesPriority := ["其余客户条款"])]
    (needs := ["其余客户条款"])

-- 关系分流 · 授权用户或个人用户时，其他用户对应的效果为访问和使用受用户协议约束
def paragraph_2318 : Clause :=
  clause 2318 "@2318" "92ec3e5c89daaf95" [
    express .otherUser .effect .provider [.«访问和使用受用户协议约束»] { alternatives := [.«授权用户», .«个人用户»] },
    express .user .effect .provider [.«订阅适用客户协议»]
      { required := [.«客户订阅»] }]
    (needs := ["Lark美国用户协议@FLU"])

-- 订阅者 · 订阅时，用户对应的效果为订阅方为客户
def paragraph_2580 : Clause :=
  clause 2580 "@2580" "1c4b54595f40ff22" [
    express .user .effect .provider [.«订阅方为客户»] { required := [.«订阅»] }]

-- 组织客户 · 注册邮箱域名亦为独立连接点
def paragraph_2649 : Clause :=
  clause 2649 "@2649" "36372b9319dd3d58" [
    express .organization .effect .provider [.«组织为客户»] { alternatives := [.«代表组织订阅», .«组织域名邮箱注册»] }]

-- 代表 · 代表组织订阅或组织域名邮箱注册时，用户对应的效果为保证有权约束组织
def paragraph_2879 : Clause :=
  clause 2879 "1.(a)" "bb38c94ea94e5206" [
    express .user .effect .provider [.«保证有权约束组织»]
      { alternatives := [.«代表组织订阅», .«组织域名邮箱注册»] }] (sources := [2649])

-- 替换 · 代表组织订阅或组织域名邮箱注册时，用户对应的效果为代表组织接受条款
def paragraph_3006 : Clause :=
  clause 3006 "1.(b)" "4056cf27bbb591b0" [
    express .user .effect .provider [.«代表组织接受条款»] { alternatives := [.«代表组织订阅», .«组织域名邮箱注册»] },
    express .organization .power .user [.«自行替换并指定代表»] { required := [.«组织为客户»] },
    express .user .duty .provider [.«应合理要求协助手续并交接相应凭证»]
      { required := [.«组织为客户», .«更换代表», .«收到合理要求»] }] (sources := [2649])

-- 个人建组织 · 组织域名与个人创建可能需核对代表身份
def paragraph_3527 : Clause :=
  clause 3527 "@3527" "43c5b69236fcd1c8" [
    express .user .effect .provider [.«成为客户», .«不再为个人或授权用户», .«适用客户条款»]
      { required := [.«创建工作区», .«建立组织»] }]

-- 工作区 · 在所订服务范围时，用户可邀请授权个人访问专属工作区
def paragraph_4088 : Clause :=
  clause 4088 "@4088" "821fd669c66023f5" [
    express .user .permission .otherUser [.«邀请授权个人访问专属工作区»] { required := [.«在所订服务范围»] },
    express .otherUser .effect .provider [.«视为授权用户»] { required := [.«获客户授权使用工作区»] },
    express .provider .effect .user [.«工作区为成员协作频道集合»]]

-- 个人用户 · 商业或职业用途时，其他用户可使用工作邮箱注册访问
def paragraph_4513 : Clause :=
  clause 4513 "@4513" "fd0337cdde6cd0df" [
    express .otherUser .permission .provider [.«使用工作邮箱注册访问»] { required := [.«商业或职业用途»] },
    express .user .permission .otherUser [.«邀请免注册使用部分服务»] { required := [.«支持免注册»] }]

-- 管理 · 客户数据含两类用户向工作区提交的资料
def paragraph_4819 : Clause :=
  clause 4819 "@4819" "8e785f53b54460a9" [
    express .user .effect .provider [.«工作区提交资料属客户数据»]
      { alternatives := [.«授权成员向工作区提交», .«个人向工作区提交»] },
    express .user .power .otherUser [.«管理工作区用户使用和资料», .«审查编辑移除客户数据», .«授予第三人访问», .«管理第三方集成»]
      { required := [.«客户»] },
    express .user .power .otherUser [.«开关工作区访问», .«管理集成权限留存导出»] { required := [.«客户», .«对象为授权成员»] },
    express .user .power .provider [.«独家向平台发出客户数据处理指示»] { required := [.«客户»] }]

-- 客户责任 · 客户独负三项责任
def paragraph_5615 : Clause :=
  clause 5615 "@5615" "b73619d7c09f25e2" [] (reason := "客户独负三项责任")

-- 告知 · 客户时，用户应告知两类用户相关工作区政策惯例
def paragraph_5650 : Clause :=
  clause 5650 "2.(a)" "f2d529dc56e692b7" [
    express .user .duty .otherUser [.«告知两类用户相关工作区政策惯例»] { required := [.«客户»] }] (sources := [5615])

-- 设置 · 客户选定相关设置时，用户承担的责任为对影响使用或访问数据的设置负责
def paragraph_5801 : Clause :=
  clause 5801 "2.(b)" "7635c0500e53e99f" [
    express .user .liability .otherUser [.«对影响使用或访问数据的设置负责»]
      { required := [.«客户选定相关设置»] }] (sources := [5615])

-- 处理与责任 · 客户时，用户应确保转移处理客户数据合法
def paragraph_5984 : Clause :=
  clause 5984 "2.(c)" "e07632764dc177b7" [
    express .user .duty .provider [.«确保转移处理客户数据合法»] { required := [.«客户»] },
    express .group .disclaimer .provider [.«客户数据内容及客户与成员存储处理选择责任»]] (sources := [5615])

-- 账号 · 授权用户且拟访问客户工作区时，其他用户应创建Lark账号
def paragraph_6482 : Clause :=
  clause 6482 "@6482" "df74ac71e2219049" [
    express .otherUser .duty .provider [.«创建Lark账号»] { required := [.«授权用户», .«拟访问客户工作区»] },
    express .user .duty .provider [.«保证授权用户保密凭证不向第三方披露»] { required := [.«客户»] },
    express .group .disclaimer .provider [.«授权用户账号下活动所致损失»] { required := [.«使用正确登录凭据»] }]

-- 免费 · 用户可免付费订用免费服务
def paragraph_7156 : Clause :=
  clause 7156 "@7156" "9543757485105ce7" [
    express .user .permission .provider [.«免付费订用免费服务»]]

-- 订单与提供方 · 在线线下订单均在定义内
def paragraph_7240 : Clause :=
  clause 7240 "@7240" "80d3e083f7e6097c" [
    express .user .permission .provider [.«经官网商店或线下订单订阅»] { required := [.«所选渠道开放»] },
    express .parties .effect .provider [.«依订单确定版本期限价格», .«依服务方计量数据确定用量费用»]
      { required := [.«付费订阅»] },
    express .external .effect .user [.«指定商业伙伴提供美国收费服务»]
      { required := [.«美国收费服务»] }]
    (needs := ["订单", "美国第14352号行政令"])

-- 审计 · 到期与付款期限分别计算
def paragraph_7985 : Clause :=
  clause 7985 "@7985" "e2d2e12d5c0310d0" [
    express .user .duty .provider [.«遵守订单»],
    express .user .ban .provider [.«超出授权人数»] { required := [.«订单约定人数»] },
    express .provider .permission .user [.«审计使用情况»] { required := [.«合理事先书面通知»] },
    express .user .effect .provider [.«超范围费用即时到期»] { required := [.«审计发现超范围», .«书面通知相关费用»] },
    express .user .duty .provider [.«通知后三十日内补缴»]
      { required := [.«审计发现超范围», .«书面通知相关费用»] }]
    (needs := ["订单"])

-- 价格 · 付费订阅时，用户应支付适用订阅费税及银行费用、按应付时条件付款
def paragraph_8719 : Clause :=
  clause 8719 "@8719" "17ae4c65376119bf" [
    express .user .duty .provider [.«支付适用订阅费税及银行费用», .«按应付时条件付款»] { required := [.«付费订阅»] },
    express .group .permission .provider [.«依购买时账单计算税额»],
    express .provider .power .user [.«变更套餐及价格»],
    express .provider .effect .user [.«变更生效»] { required := [.«合理通知»], excluded := [.«另行约定»] },
    express .provider .effect .user [.«暂不提供订阅»]
      { required := [.«付费订阅»],
        excluded := [.«已收全款», .«另行同意»] }]

-- 分期 · 分期不等于缩短承诺或自动续订
def paragraph_9568 : Clause :=
  clause 9568 "@9568" "c02a0d89e95b08b5" [
    express .provider .power .user [.«选择提供付款方式»],
    express .provider .effect .user [.«分期安排不构成贷款或信贷»] { required := [.«选择分期»] },
    express .group .permission .provider [.«储存付款方式», .«每个分期间隔开始前自动扣款»]
      { required := [.«提供分期», .«选择分期»] },
    express .user .duty .provider [.«支付整个承诺期费用»] { required := [.«提供分期», .«选择分期»] },
    express .user .permission .provider [.«提前清偿余款»] { required := [.«选择分期», .«约定方式»] },
    express .user .duty .provider [.«遵守额外分期条件»]
      { required := [.«适用额外分期约定»] }]
    (needs := ["分期安排附加条款"])

-- 第三方支付 · 平台可能委托第三方处理支付
def paragraph_11494 : Clause :=
  clause 11494 "@11494" "604f8346b09a0366" [
    express .provider .possibility .user [.«委托第三方处理支付»],
    express .user .effect .provider [.«同意付费服务额外条件»] { required := [.«适用附加约定»] },
    express .external .effect .provider [.«商店支付服务按相应附加条件提供»] { required := [.«经苹果或谷歌商店付费订阅»] },
    express .user .effect .provider [.«保证有合法付款授权»]] (needs := ["苹果或谷歌支付条件", "付费服务附加条款"])

-- 续订 · 取消截止期与渠道规则、平台不续期通知分开
def paragraph_12367 : Clause :=
  clause 12367 "@12367" "899fafaf668bbd14" [
    express .provider .power .user [.«提供自动续订»],
    express .provider .effect .user [.«按所选期限续订»]
      { required := [.«已选择可用自动续订», .«到达下一周期»],
        excluded := [.«选择时另示», .«取消已生效», .«平台已有效拒绝续期»] },
    express .provider .duty .user [.«展示或通知适用费用税款»] { required := [.«选定套餐»] },
    express .group .permission .provider [.«储存付款方式及续费扣款»] { required := [.«已选择可用自动续订»] },
    express .provider .effect .user [.«新周期开始收取适用费用及税款»] { required := [.«已自动续订»] },
    express .user .permission .provider [.«取消自动续订»] { required := [.«已选择可用自动续订»] },
    express .user .duty .provider [.«至少提前三十日取消»]
      { required := [.«拟取消续订»],
        excluded := [.«另示取消期限»] },
    express .user .duty .provider [.«按另示期限取消»] { required := [.«拟取消续订», .«另示取消期限»] },
    express .provider .effect .user [.«服务持续至已付期末后停止且不自动续订»] { required := [.«取消已生效»] },
    express .provider .power .user [.«至少提前三十日书面通知不续订»] { required := [.«已选择可用自动续订»] },
    express .provider .priority .user [.«商店续订条件优先»]
      { required := [.«经商店自动续订», .«续订条款冲突»] }
      (takesPriority := ["苹果或谷歌续订条件"])]
    (needs := ["苹果或谷歌续订条件", "选择页与试用提示"])

-- 渠道 · 平台有权决定在线订阅可用性、调整在线订阅程序及详情
def paragraph_14644 : Clause :=
  clause 14644 "@14644" "9fc974338b22c951" [
    express .provider .power .user [.«决定在线订阅可用性», .«调整在线订阅程序及详情»],
    express .external .effect .provider [.«第三方条款仅约束客户与第三方»],
    express .external .power .provider [.«修改自有条件»]] (needs := ["第三方条款"])

-- 退款及利息 · 未使用也受限制，商店例外限既定渠道
def paragraph_15054 : Clause :=
  clause 15054 "@15054" "5e04b4b1a9d65ec5" [
    express .provider .effect .user [.«订阅款不退且不给抵扣»]
      { required := [.«已付订阅款»],
        excluded := [.«条款明示退款例外», .«适用法律明示例外»] },
    express .user .effect .provider [.«按月息百分之一点五与法定最高孰低计息»] { required := [.«逾期未付»] },
    express .provider .priority .user [.«商店退款条件优先»]
      { required := [.«经苹果或谷歌商店付费订阅», .«退款条款冲突»] }
      (takesPriority := ["苹果或谷歌退款条件"])]
    (needs := ["苹果或谷歌退款条件", "Lark退款政策"])

-- 欠费 · 未按时支付订阅费时，平台有权降至标准免费版
def paragraph_15997 : Clause :=
  clause 15997 "@15997" "58f75ee7a56a39b2" [
    express .provider .power .user [.«降至标准免费版»] { required := [.«未按时支付订阅费»] },
    express .provider .power .user [.«禁用付费访问至清偿»]
      { required := [.«未按时支付订阅费»],
        excluded := [.«欠款已全部清偿»] }]
    (needs := ["第14节"])

-- 降级 · 区分发生降级、客户主动降级和未付款原因
def paragraph_16384 : Clause :=
  clause 16384 "@16384" "9d9d71f8585cd2c6" [
    express .group .effect .provider [.«客户与两类用户失去部分功能»] { required := [.«账号已降级»] },
    express .group .possibility .provider [.«失去部分客户数据访问»] { required := [.«账号已降级»] },
    express .group .disclaimer .provider [.«因未付订阅费所致数据损失»] { required := [.«客户欠费致数据损失»] },
    express .user .liability .provider [.«仍负原付费套餐未付费用»] { required := [.«客户将付费版降为免费版»] },
    express .provider .effect .user [.«视为付费服务全部履行交付»]
      { required := [.«客户将付费版降为免费版», .«原付费订阅期限届满»] }]

-- 税项 · 排除另有说明时，平台对应的效果为价格不含税费
def paragraph_17254 : Clause :=
  clause 17254 "@17254" "932ed829922c8be3" [
    express .provider .effect .user [.«价格不含税费»] { excluded := [.«另有说明»] },
    express .user .duty .provider [.«支付购买所需税费»] { required := [.«发生应缴税费»] }]

-- 未交税 · 客户未缴适用税费致税务责任时，用户应赔偿税费罚款利息等
def paragraph_17995 : Clause :=
  clause 17995 "3.(a)" "36281049310c9756" [
    express .user .duty .group [.«赔偿税费罚款利息等»]
      { required := [.«客户未缴适用税费致税务责任»] }] (sources := [17254])

-- 免税证书 · 客户提供免税证书致税务责任时，用户应赔偿税费罚款利息等
def paragraph_18054 : Clause :=
  clause 18054 "3.(b)" "e41552565006088e" [
    express .user .duty .group [.«赔偿税费罚款利息等»]
      { required := [.«客户提供免税证书致税务责任»] }] (sources := [17254])

-- 试用 · 平台有权允许限期试用
def paragraph_18161 : Clause :=
  clause 18161 "@18161" "3d53312f645de3e8" [
    express .provider .power .user [.«允许限期试用»],
    express .provider .effect .user [.«降至免费版»]
      { alternatives := [.«试用取消», .«试用终止»],
        excluded := [.«订阅付费服务»] },
    express .user .ban .provider [.«再次试用»] { alternatives := [.«试用取消», .«试用终止»] }]

-- 试用变更 · 两类无须事先通知的权限
def paragraph_18520 : Clause :=
  clause 18520 "@18520" "47b1b874a775b4ca" [] (reason := "两类无须事先通知的权限")

-- 变更 · 平台有权随时无预告修改试用或免费条款
def paragraph_18576 : Clause :=
  clause 18576 "4.(a)" "48d9af0904dba9b1" [
    express .provider .power .user [.«随时无预告修改试用或免费条款»]] (sources := [18520])

-- 取消 · 平台有权随时无预告取消试用或免费服务
def paragraph_18659 : Clause :=
  clause 18659 "4.(b)" "8d48ef962668ff66" [
    express .provider .power .user [.«随时无预告取消试用或免费服务»]] (sources := [18520])

-- 测试版 · 测试产品时，平台对应的效果为按现状提供且不适用其他服务保证及承诺
def paragraph_18712 : Clause :=
  clause 18712 "@18712" "a68b3738d8b2d81b" [
    express .provider .effect .user [.«按现状提供且不适用其他服务保证及承诺»] { required := [.«测试产品»] }]

-- 内容定义 · 服务内内容，排除客户数据时，相关主体对应的效果为持有或获许可使用Lark内容
def paragraph_19056 : Clause :=
  clause 19056 "@19056" "83d55d2f54c106a4" [
    express .group .effect .provider [.«持有或获许可使用Lark内容»]
      { required := [.«服务内内容»],
        excluded := [.«客户数据»] }]

-- 许可 · 授予客户供成员使用，范围限经客户使用服务访问内容
def paragraph_19505 : Clause :=
  clause 19505 "@19505" "ed11b258206dbf72" [
    express .user .permission .provider [.«为授权成员访问和使用服务», .«为相应个人用户使用服务»]
      { required := [.«条款范围内»],
        excluded := [.«许可已撤销»] },
    express .user .permission .provider [.«为两类成员访问Lark内容»]
      { required := [.«条款范围内», .«经客户服务»],
        excluded := [.«许可已撤销»] },
    express .user .ban .provider [.«转让服务许可», .«再许可服务»],
    express .provider .effect .user [.«有限非独占且保留其余权利»]]

-- 撤销 · 平台有权无需理由随时终止许可
def paragraph_19890 : Clause :=
  clause 19890 "@19890" "327087fd5263c15e" [
    express .provider .power .user [.«无需理由随时终止许可»]]

-- 书面许可 · 区分访问目的和许可方同意
def paragraph_20006 : Clause :=
  clause 20006 "@20006" "9cf9c57da81f98e5" [
    express .user .permission .provider [.«访问Lark内容»] { required := [.«条款范围内», .«进入客户工作区»] },
    express .otherUser .permission .provider [.«访问Lark内容»]
      { required := [.«授权用户», .«条款范围内», .«进入客户工作区»] },
    express .user .ban .provider [.«使用Lark内容»] { excluded := [.«明示用途许可»] },
    express .user .ban .provider [.«复制重制Lark内容», .«分发传送广播展示Lark内容», .«销售许可利用Lark内容»]
      { excluded := [.«相应权利方事先书面同意»] },
    express .user .duty .provider [.«保证两类用户不实施所列利用行为»] { excluded := [.«相应权利方事先书面同意»] },
    express .group .effect .provider [.«保留未授予的内容权利»]]

-- 违规 · 用户应遵守条款与准则、确保两类成员遵守准则
def paragraph_20847 : Clause :=
  clause 20847 "@20847" "7eb77e570feb0ca3" [
    express .user .duty .provider [.«遵守条款与准则», .«确保两类成员遵守准则»],
    express .provider .power .user [.«采取必要适当措施含立即暂停或终止客户及成员访问»]
      { alternatives := [.«客户违反条款», .«客户违反准则», .«客户违法»] }]
    (needs := ["Lark行为准则"])

-- 受托处理 · 处理客户数据时，平台应仅依客户指示和法律处理客户数据
def paragraph_21413 : Clause :=
  clause 21413 "@21413" "34674fb719face49" [
    express .provider .duty .user [.«仅依客户指示和法律处理客户数据»] { required := [.«处理客户数据»] },
    express .group .disclaimer .provider [.«客户数据内容及客户与成员存储处理选择责任»]] (needs := ["美国第14352号行政令"])

-- 数据许可 · 下四项目的分别限制平台及承包商供应商，授权含全球免费非独占永久不可撤销可转让再许可
def paragraph_21959 : Clause :=
  clause 21959 "@21959" "8159c63440c1e388" [
    express .user .effect .provider [.«代表成员授予限目的全球免费永久不可撤销非独占可转授许可»] { required := [.«条款范围内»] }]

-- 运营 · 条款范围内，运营维护改进服务或在服务内向其他用户提供客户数据时，相关主体可使用复制下载修改展示客户数据
def paragraph_22321 : Clause :=
  clause 22321 "6.(i)" "f45e34bd70a7b72d" [
    express .group .permission .provider [.«使用复制下载修改展示客户数据»]
      { required := [.«条款范围内»],
        alternatives := [.«运营维护改进服务», .«在服务内向其他用户提供客户数据»] }] (sources := [21959])

-- 支持 · 条款范围内且预防或处理服务安全支持技术问题时，相关主体可使用复制下载修改展示客户数据
def paragraph_22568 : Clause :=
  clause 22568 "6.(ii)" "26691dd0a25a12ef" [
    express .group .permission .provider [.«使用复制下载修改展示客户数据»]
      { required := [.«条款范围内», .«预防或处理服务安全支持技术问题»] }] (sources := [21959])

-- 法律要求 · 条款范围内且合理认定为遵守有效传票法院命令或法律要求时，相关主体可使用复制下载修改展示客户数据
def paragraph_22694 : Clause :=
  clause 22694 "6.(iii)" "8cd3e51976d6851f" [
    express .group .permission .provider [.«使用复制下载修改展示客户数据»]
      { required := [.«条款范围内», .«合理认定为遵守有效传票法院命令或法律要求»] }] (sources := [21959])

-- 其他目的 · 条款范围内且其他目的且客户同意且符合法律协议附录及隐私政策时，相关主体可使用复制下载修改展示客户数据
def paragraph_22809 : Clause :=
  clause 22809 "6.(iv)" "2ad5059dbaeae090" [
    express .group .permission .provider [.«使用复制下载修改展示客户数据»]
      { required := [.«条款范围内», .«其他目的», .«客户同意», .«符合法律协议附录及隐私政策»] },
    express .user .effect .provider [.«保证已从两类用户及第三方取得必要权利»]] (sources := [21959])
    (needs := ["相关附录", "Lark隐私政策"])

-- 其他成员 · 同一客户工作区其他用户时，其他用户可免费无限制使用含评论编辑客户数据
def paragraph_23181 : Clause :=
  clause 23181 "@23181" "a25a32c31c0dd1af" [
    express .otherUser .permission .provider [.«免费无限制使用含评论编辑客户数据»] { required := [.«同一客户工作区其他用户»] }]

-- 内容责任 · 相关主体声明免于承担用户提交内容责任
def paragraph_23547 : Clause :=
  clause 23547 "@23547" "859b3413a6b637a0" [
    express .group .disclaimer .provider [.«用户提交内容责任»]]

-- 分析 · 已与平台共享内容时，平台可能为检出垃圾信息及恶意软件分析共享内容
def paragraph_23837 : Clause :=
  clause 23837 "@23837" "da48d3bf5ee2f8c9" [
    express .provider .possibility .user [.«为检出垃圾信息及恶意软件分析共享内容»] { required := [.«已与平台共享内容»] }]

-- 数据违规 · 由客户处置与平台直接措施分列
def paragraph_24083 : Clause :=
  clause 24083 "@24083" "e3538c28c83d9e3b" [
    express .provider .power .user [.«要求客户直接处理成员»] { required := [.«知悉成员上传客户数据违反客户或用户条款或准则»] },
    express .provider .power .otherUser [.«即时停用终止上传成员账号或访问»]
      { required := [.«成员上传客户数据»],
        alternatives := [.«上传数据违反合同法律或他人权利», .«平台自行认定有损害风险»] }]
    (needs := ["Lark美国用户协议@FLU", "Lark行为准则"])

-- 可用性 · 对照下列逐项列出的三类例外
def paragraph_25195 : Clause :=
  clause 25195 "@25195" "c904b9fd0fbf15e1" [
    express .provider .effort .user [.«商业合理努力全天候提供服务»]
      { excluded := [.«预先通知计划维护», .«非计划或紧急停机», .«超出合理控制致不可用»] }]

-- 维护 · 预先通知计划维护时，平台对应的效果为全天候承诺例外
def paragraph_25315 : Clause :=
  clause 25315 "7.(a)" "e42961d04bd86159" [
    express .provider .effect .user [.«全天候承诺例外»] { required := [.«预先通知计划维护»] }] (sources := [25195])

-- 临时停机 · 非计划或紧急停机时，平台对应的效果为全天候承诺例外
def paragraph_25365 : Clause :=
  clause 25365 "7.(b)" "009ba21a71413b48" [
    express .provider .effect .user [.«全天候承诺例外»] { required := [.«非计划或紧急停机»] }] (sources := [25195])

-- 外部原因 · 超出合理控制致不可用时，平台对应的效果为全天候承诺例外
def paragraph_25405 : Clause :=
  clause 25405 "7.(c)" "fa413be292d0c607" [
    express .provider .effect .user [.«全天候承诺例外»]
      { required := [.«超出合理控制致不可用»] }] (sources := [25195])

-- 支持 · 排除节假日时，平台对应的效果为工作日新加坡时间九时至十八时邮件支持
def paragraph_25717 : Clause :=
  clause 25717 "@25717" "9a2d8f8533a88590" [
    express .provider .effect .user [.«工作日新加坡时间九时至十八时邮件支持»] { excluded := [.«节假日»] },
    express .provider .effort .user [.«商业合理努力一个工作日内初复»] { required := [.«收到邮件咨询»] }]

-- 第三方产品 · 用户有权自选授权用户可用的第三方产品
def paragraph_26058 : Clause :=
  clause 26058 "@26058" "21805fb08c573846" [
    express .user .power .otherUser [.«自选授权用户可用的第三方产品»],
    express .user .duty .provider [.«遵守应用目录条款»],
    express .user .effect .external [.«自行选择并受第三方协议和隐私政策约束»] { required := [.«使用第三方产品»] },
    express .user .liability .provider [.«自担风险»] { required := [.«使用第三方产品»] },
    express .group .disclaimer .provider [.«不保证第三方表现可用性安全可靠性», .«第三方履行责任»]]
    (needs := ["Lark应用目录服务条款", "第三方条款及隐私政策"])

-- 反馈 · 提交反馈时，用户对应的效果为向美方转让反馈所有权利
def paragraph_27529 : Clause :=
  clause 27529 "@27529" "22adef9a2d369ec0" [
    express .user .effect .provider [.«向美方转让反馈所有权利»] { required := [.«提交反馈»] },
    express .provider .permission .user [.«任意使用披露反馈»] { required := [.«提交反馈»] },
    express .provider .noDuty .user [.«署名或给付反馈报酬»] { required := [.«提交反馈»] },
    express .group .noDuty .provider [.«使用反馈»]]

-- 宣传 · 条款冲突时，平台适用顺序为宣传条款优先
def paragraph_28179 : Clause :=
  clause 28179 "@28179" "63cb6b3fe5d3a7db" [
    express .provider .priority .user [.«宣传条款优先»]
      { required := [.«条款冲突»] }
      (takesPriority := ["本协议其他相反约定"])]
    (needs := ["本协议其他相反约定"])

-- 名称 · 现有客户或原客户时，平台可在网站及营销材料展示名称标识
def paragraph_28237 : Clause :=
  clause 28237 "9.(i)" "1e6e7b1d1abec779" [
    express .provider .permission .user [.«在网站及营销材料展示名称标识»]
      { alternatives := [.«现有客户», .«原客户»] }] (sources := [28179])

-- 证言 · 平台可营销展示中发布授权用户推荐反馈和客户案例
def paragraph_28362 : Clause :=
  clause 28362 "9.(ii)" "0ef4670087ccea83" [
    express .provider .permission .user [.«营销展示中发布授权用户推荐反馈和客户案例»]] (sources := [28179])

-- 投标 · 平台可在投标中提及客户成员项目及订阅信息
def paragraph_28547 : Clause :=
  clause 28547 "9.(iii)" "871e67f87a651ce0" [
    express .provider .permission .user [.«在投标中提及客户成员项目及订阅信息»]] (sources := [28179])

-- 数据角色 · 客户访问时，其他用户可能须提供相关个人信息
def paragraph_28715 : Clause :=
  clause 28715 "@28715" "2781a2a1d55cd4dd" [
    express .otherUser .possibility .provider [.«须提供相关个人信息»] { required := [.«客户访问»] },
    express .provider .effect .user [.«按适用法和约定目的作为处理方处理客户数据»]]
    (needs := ["数据处理附录", "Lark隐私政策", "美国第14352号行政令"])

-- 客户抗辩 · 第三方索赔范围见以下两项
def paragraph_29276 : Clause :=
  clause 29276 "@29276" "63b536293d91ca6b" [] (reason := "第三方索赔范围见以下两项")

-- 客户数据侵权 · 第三人主张客户数据侵害相关权利时，用户应为所列主体抗辩、赔偿相关主体费用与损害
def paragraph_29597 : Clause :=
  clause 29597 "11.(i)" "e74e24c4f39c40ba" [
    express .user .duty .group [.«为所列主体抗辩», .«赔偿相关主体费用与损害»]
      { required := [.«第三人主张客户数据侵害相关权利»] }] (sources := [29276])

-- 条款违反 · any such Claim回指前项和本项
def paragraph_29729 : Clause :=
  clause 29729 "11.(ii)" "da0ff0fb4ee4deba" [
    express .user .duty .group [.«为所列主体抗辩», .«赔偿相关主体费用与损害»]
      { alternatives := [.«客户或成员违反客户条款引发第三人请求», .«成员违反用户条款引发第三人请求»] }] (sources := [29276])
    (needs := ["Lark美国用户协议@FLU"])

-- 平台抗辩 · 明示承诺抗辩，除外用语未补成全面赔偿承诺
def paragraph_30440 : Clause :=
  clause 30440 "@30440" "361cd51df99bf60f" [
    express .provider .duty .user [.«为客户抗辩»]
      { required := [.«第三人主张合约使用侵犯已知专利著作权或商业秘密»],
        excluded := [.«客户应向平台赔偿事项», .«外部组合系侵权必要原因», .«因测试产品使用», .«因试用订阅»] }]

-- 客户赔偿项 · 客户应向平台赔偿事项时，平台无须为客户抗辩及赔偿
def paragraph_30862 : Clause :=
  clause 30862 "11.(i)@30862" "b9d8eea7ca0ebb20" [
    express .provider .noDuty .user [.«为客户抗辩及赔偿»]
      { required := [.«客户应向平台赔偿事项»] }] (sources := [30440])

-- 外部组合 · 外部组合系侵权必要原因时，平台无须为客户抗辩及赔偿
def paragraph_30981 : Clause :=
  clause 30981 "11.(ii)@30981" "667c08762415b9a5" [
    express .provider .noDuty .user [.«为客户抗辩及赔偿»]
      { required := [.«外部组合系侵权必要原因»] }] (sources := [30440])

-- 测试版 · 因测试产品使用时，平台无须为客户抗辩及赔偿
def paragraph_31147 : Clause :=
  clause 31147 "11.(iii)" "8c2601d3a4cdd020" [
    express .provider .noDuty .user [.«为客户抗辩及赔偿»] { required := [.«因测试产品使用»] }] (sources := [30440])

-- 请求控制 · 因试用订阅时，平台无须为客户抗辩及赔偿
def paragraph_31186 : Clause :=
  clause 31186 "11.(iv)" "69dd42a2a82d53f9" [
    express .provider .noDuty .user [.«为客户抗辩及赔偿»] { required := [.«因试用订阅»] },
    express .user .duty .provider [.«迅速通知并交出抗辩和解控制»] { required := [.«知悉应获赔偿的请求»] },
    express .user .duty .provider [.«应要求按平台费用合理协助»]
      { required := [.«接获协助要求»] }] (sources := [30440])

-- 继续使用 · 服务面临第三人请求或合理认为可能面临请求时，平台有权自费取得继续使用权
def paragraph_31711 : Clause :=
  clause 31711 "11.(a)" "a9f26aaa60d446ec" [
    express .provider .power .user [.«自费取得继续使用权»]
      { alternatives := [.«服务面临第三人请求», .«合理认为可能面临请求»] }] (sources := [31186])

-- 替换 · 服务面临第三人请求或合理认为可能面临请求时，平台有权自费替换修改至依约使用不侵权
def paragraph_31810 : Clause :=
  clause 31810 "11.(b)" "3ac99603e6790ac1" [
    express .provider .power .user [.«自费替换修改至依约使用不侵权»]
      { alternatives := [.«服务面临第三人请求», .«合理认为可能面临请求»] }] (sources := [31186])

-- 终止 · 服务面临第三人请求或合理认为可能面临请求时，平台有权终止订阅并退还剩余期预付费
def paragraph_31911 : Clause :=
  clause 31911 "11.(c)" "3e64e185497dd20a" [
    express .provider .power .user [.«终止订阅并退还剩余期预付费»]
      { alternatives := [.«服务面临第三人请求», .«合理认为可能面临请求»] },
    express .provider .duty .user [.«退还终止后剩余订阅期预付款»]
      { required := [.«选择请求下终止方案»],
        excluded := [.«适用法另定»] },
    express .provider .duty .user [.«原币退款»] { required := [.«选择请求下终止方案»], excluded := [.«商店另有要求»] },
    express .user .duty .provider [.«负担银行交易费»]
      { required := [.«选择请求下终止方案»] }] (sources := [31186])
    (needs := ["苹果或谷歌币种要求"])

-- 排他救济 · 第三人向客户提出请求时，平台对应的效果为本节责任及救济具排他性
def paragraph_32307 : Clause :=
  clause 32307 "@32307" "2de77033dabd608b" [
    express .provider .effect .user [.«本节责任及救济具排他性»] { required := [.«第三人向客户提出请求»] }]

-- 有限保证 · 区分整改努力、双方终止权、实际终止与退还剩余部分
def paragraph_32492 : Clause :=
  clause 32492 "@32492" "4a51546bb145a7ae" [
    express .provider .duty .user [.«实质符合书面规格文档»] { excluded := [.«免费订阅», .«试用订阅», .«测试产品»] },
    express .provider .effort .user [.«商业合理努力恢复规格»]
      { required := [.«违反书面规格保证»],
        excluded := [.«免费订阅», .«试用订阅», .«测试产品»] },
    express .parties .power .provider [.«终止受影响服务»]
      { required := [.«无法修复重大保证违反»],
        excluded := [.«免费订阅», .«试用订阅», .«测试产品»] },
    express .provider .duty .user [.«按未用期限比例退还预付费»]
      { required := [.«已依本节保证实际终止», .«有预付费»],
        excluded := [.«免费订阅», .«试用订阅», .«测试产品», .«适用法另定»] },
    express .provider .duty .user [.«原币退款»]
      { required := [.«已依本节保证实际终止», .«有预付费»],
        excluded := [.«商店另有要求»] },
    express .user .duty .provider [.«负担银行交易费»] { required := [.«已依本节保证实际终止»] },
    express .provider .effect .user [.«本节救济排他», .«口头书面意见不构成保证»],
    express .group .disclaimer .provider [.«其他明示默示法定保证»] { excluded := [.«本节明示保证»] },
    express .user .liability .provider [.«自担服务风险»]
      { excluded := [.«本节明示保证»] }]
    (needs := ["苹果或谷歌币种要求"])

-- 法律例外 · 接下来的责任限制以法律未禁止为界
def paragraph_34649 : Clause :=
  clause 34649 "@34649" "ac346fdbe388f233" [] (reason := "接下来的责任限制以法律未禁止为界")

-- 限额与时限 · 十二个月条款以事实发生计，不依客户知悉
def paragraph_34731 : Clause :=
  clause 34731 "13(1)" "213cb5ea1d0c33e8" [
    express .group .effect .provider [.«总责任限当期实付内的直接损失»]
      { required := [.«条款所涉责任»],
        excluded := [.«法律禁止限制»] },
    express .user .ban .provider [.«提出相关请求»]
      { required := [.«事实发生已逾十二个月»],
        excluded := [.«法律禁止限制»] }] (sources := [34649])

-- 损害种类 · 所列损害或营业数据商誉利润损失，排除法律禁止限制时，相关主体声明免于承担人身及间接附带后果性特别示范惩罚等损害
def paragraph_35554 : Clause :=
  clause 35554 "13(2)" "f8eae125c4e95565" [
    express .group .disclaimer .provider [.«人身及间接附带后果性特别示范惩罚等损害»]
      { alternatives := [.«所列损害», .«营业数据商誉利润损失»],
        excluded := [.«法律禁止限制»] }] (sources := [34649])

-- 法律保留 · 欺诈死亡人身及间接损失等按适用法个别判断
def paragraph_36308 : Clause :=
  clause 36308 "@36308" "8c8bb0cba6da5ed9" [
    express .provider .possibility .user [.«责任限制不适用»] { required := [.«法律禁止限制»] }]

-- 约定基础 · 救济基本目的落空，排除法律禁止限制时，平台对应的效果为救济失效仍保留责任限制
def paragraph_36577 : Clause :=
  clause 36577 "@36577" "a4b2217cc928c61c" [
    express .provider .effect .user [.«救济失效仍保留责任限制»]
      { required := [.«救济基本目的落空»],
        excluded := [.«法律禁止限制»] },
    express .parties .effect .provider [.«确认责任配置为交易基础»]] (sources := [34649])

-- 期限 · 排除双方任一方依约终止或全部免费及付费服务终止时，双方对应的效果为协议持续至最早终止事由
def paragraph_36929 : Clause :=
  clause 36929 "@36929" "402932facc9ee7d8" [
    express .parties .effect .provider [.«协议持续至最早终止事由»]
      { excluded := [.«双方任一方依约终止», .«全部免费及付费服务终止»] },
    express .parties .effect .provider [.«协议终止»] { alternatives := [.«双方任一方依约终止», .«全部免费及付费服务终止»] }]

-- 终止权 · 重复违约不受重大违约补救路径限制
def paragraph_37156 : Clause :=
  clause 37156 "@37156" "b11001046cd0f6d1" [
    express .user .power .provider [.«终止协议»] { required := [.«至少提前三十日电邮通知»] },
    express .provider .power .user [.«电邮通知立即终止»]
      { required := [.«已电邮通知客户», .«重大违约»],
        alternatives := [.«收到列明违约通知后三十日未补救», .«无法补救»] },
    express .provider .power .user [.«电邮通知立即终止»] { required := [.«已电邮通知客户», .«多次违约»] }]

-- 终止效果 · 退费例外区分本协议、商店强制条件及法律
def paragraph_37749 : Clause :=
  clause 37749 "@37749" "89a25d5e29384319" [
    express .provider .effect .user [.«全部订阅终止»] { required := [.«协议终止»] },
    express .user .duty .provider [.«停止使用»] { required := [.«协议终止»] },
    express .otherUser .duty .provider [.«停止使用»]
      { required := [.«协议终止»],
        alternatives := [.«授权用户», .«个人用户»] },
    express .provider .effect .user [.«预付不退且不按比例退款»]
      { required := [.«协议终止»],
        excluded := [.«本协议另定», .«商店强制要求», .«适用法另定»] }]

-- 数据 · 终止或届满之后的删除权不等于删除义务
def paragraph_38274 : Clause :=
  clause 38274 "@38274" "66c800a3e72bbfec" [
    express .provider .noDuty .user [.«继续维护客户数据»]
      { alternatives := [.«协议终止», .«协议届满»],
        excluded := [.«法定维护义务»] },
    express .provider .power .user [.«无预告删除控制范围内客户数据»]
      { alternatives := [.«协议终止», .«协议届满»],
        excluded := [.«法定维护义务»] }]

-- 存续 · 协议终止时，平台对应的效果为第五第六第九及第十一至十六节存续
def paragraph_38631 : Clause :=
  clause 38631 "@38631" "3916dd3b4afe043b" [
    express .provider .effect .user [.«第五第六第九及第十一至十六节存续»] { required := [.«协议终止»] },
    express .user .duty .provider [.«支付生效前已收服务所欠费用»] { required := [.«协议终止», .«终止前已获服务并欠费»] }]

-- 保密 · 以下限制同时约束双方
def paragraph_38875 : Clause :=
  clause 38875 "@38875" "da4af7703b880c69" [] (reason := "以下限制同时约束双方")

-- 披露 · 另列法定披露情形
def paragraph_38900 : Clause :=
  clause 38900 "15.(i)" "32f4a7dff1a1c03f" [
    express .parties .ban .provider [.«向非关联第三方披露保密信息»]
      { required := [.«保密信息»],
        excluded := [.«平台依隐私政策披露客户数据», .«依法依令依政府请求披露»] },
    express .provider .permission .user [.«依隐私政策披露客户数据»]
      { required := [.«客户数据属保密信息», .«符合隐私政策»] }] (sources := [38875])
    (needs := ["Lark隐私政策"])

-- 使用与补救 · 原文协助对象仍写接收方，保留该疑点
def paragraph_39106 : Clause :=
  clause 39106 "15.(ii)" "032fc993169b02fc" [
    express .parties .ban .provider [.«约定目的外使用»]
      { required := [.«保密信息»],
        excluded := [.«披露方事先书面批准»] },
    express .parties .duty .provider [.«及时通知并协助接收方补救»] { required := [.«发生未授权披露»] },
    express .parties .duty .provider [.«确保获知者守约»] { required := [.«接收保密信息»] },
    express .parties .permission .provider [.«依法依令依政府请求披露»] { required := [.«依法依令依政府请求披露»] },
    express .parties .duty .provider [.«及时告知对方», .«合理努力限制披露并保密», .«允许对方法律限制披露»]
      { required := [.«依法依令依政府请求披露»] },
    express .parties .effect .provider [.«披露方保留全部权利接收方无权»] { required := [.«保密信息»] },
    express .parties .effect .provider [.«属保密信息»]
      { alternatives := [.«标为保密», .«按情形和性质合理理解为保密»],
        excluded := [.«非因接收方过错公开», .«书面记录证明披露时已知且无保密义务», .«获书面批准后披露», .«从其他来源独立获知且无保密义务», .«书面证明独立开发»] }] (sources := [38875])

-- 公知 · 非因接收方过错公开时，双方对应的效果为排除保密定义
def paragraph_40697 : Clause :=
  clause 40697 "15.(i)@40697" "87aee5c230bb965b" [
    express .parties .effect .provider [.«排除保密定义»]
      { required := [.«非因接收方过错公开»] }] (sources := [39106])

-- 已知 · 书面记录证明披露时已知且无保密义务时，双方对应的效果为排除保密定义
def paragraph_40839 : Clause :=
  clause 40839 "15.(ii)@40839" "ed6a06ae1b8308a1" [
    express .parties .effect .provider [.«排除保密定义»]
      { required := [.«书面记录证明披露时已知且无保密义务»] }] (sources := [39106])

-- 获准 · 获书面批准后披露时，双方对应的效果为排除保密定义
def paragraph_41000 : Clause :=
  clause 41000 "15.(iii)" "c9ed15848b7c6f94" [
    express .parties .effect .provider [.«排除保密定义»]
      { required := [.«获书面批准后披露»] }] (sources := [39106])

-- 其他来源 · 从其他来源独立获知且无保密义务时，双方对应的效果为排除保密定义
def paragraph_41067 : Clause :=
  clause 41067 "15.(iv)" "b9703a54963f3dfc" [
    express .parties .effect .provider [.«排除保密定义»]
      { required := [.«从其他来源独立获知且无保密义务»] }] (sources := [39106])

-- 独立开发 · 书面证明独立开发时，双方对应的效果为排除保密定义
def paragraph_41200 : Clause :=
  clause 41200 "15.(v)" "b593c34e28120854" [
    express .parties .effect .provider [.«排除保密定义»]
      { required := [.«书面证明独立开发»] }] (sources := [39106])

-- 变更 · 客户条款重大变更采用商业合理努力
def paragraph_41388 : Clause :=
  clause 41388 "@41388" "37155626ff731510" [
    express .provider .power .user [.«修订条款»],
    express .provider .effort .user [.«商业合理努力向客户合理通知»] { required := [.«客户条款重大变更»] },
    express .user .advice .provider [.«定期查看条款»],
    express .provider .effect .user [.«更新日反映生效日»]]

-- 接受 · 新版日期之后，继续访问或继续使用时，用户对应的效果为接受新版
def paragraph_41920 : Clause :=
  clause 41920 "@41920" "0011cbaad84723fb" [
    express .user .effect .provider [.«接受新版»]
      { required := [.«新版日期之后»],
        alternatives := [.«继续访问», .«继续使用»] },
    express .group .duty .provider [.«停止访问或使用»] { required := [.«客户不同意新版»] }]

-- 成员通知 · 授权用户另有客户通知路径，未扩及个人用户
def paragraph_42202 : Clause :=
  clause 42202 "@42202" "e638bb7deac6d845" [
    express .provider .duty .user [.«通知客户用户条款重大变更»] { required := [.«用户条款重大变更»] },
    express .user .duty .otherUser [.«通知授权用户相关变化»]
      { required := [.«用户条款相关变更», .«有授权用户»] }]
    (needs := ["Lark美国用户协议@FLU"])

-- 先行协商 · 条款或服务相关争议时，双方应先尝试友好解决
def paragraph_42430 : Clause :=
  clause 42430 "@42430" "882a49a3e3bdfacb" [
    express .parties .duty .provider [.«先尝试友好解决»] { required := [.«条款或服务相关争议»] },
    express .user .duty .external [.«与指定商业伙伴先尝试友好解决»] { required := [.«条款或服务相关争议»] }]

-- 诉前程序 · 时间依答复期满与答复后三十日先到者
def paragraph_42734 : Clause :=
  clause 42734 "@42734" "7f9d10e8c8c88e1c" [
    express .parties .duty .provider [.«提出争议先通知对方»] { required := [.«提出争议»] },
    express .parties .permission .provider [.«六十日内答复»] { required := [.«收到争议通知»] },
    express .parties .duty .provider [.«起诉前善意完成非正式解决程序»] { required := [.«拟诉讼»] },
    express .parties .permission .provider [.«提起诉讼»]
      { required := [.«争议未解决», .«非正式程序已进行»],
        alternatives := [.«六十日答复期满», .«答复后三十日期满»] },
    express .parties .effect .provider [.«诉讼时效和立案费期限暂停»] { required := [.«进行非正式程序»] }]

-- 法律与法院 · 约定争议时，双方对应的效果为加州法、专属加州中区联邦法院或洛杉矶县加州高等法院
def paragraph_43742 : Clause :=
  clause 43742 "@43742" "8c33d412e12af6a8" [
    express .parties .effect .provider [.«加州法», .«专属加州中区联邦法院或洛杉矶县加州高等法院»] { required := [.«约定争议»] },
    express .user .effect .provider [.«接受指定法院属人管辖»] { required := [.«约定争议»] }] (needs := ["补充条款"])

-- 期限 · 不把一年与十二个月直接折算为同一天数
def paragraph_44371 : Clause :=
  clause 44371 "@44371" "5635c8ead9eae846" [
    express .parties .duty .provider [.«事件或事实发生起一年内启动程序»] { required := [.«约定争议»] },
    express .user .effect .provider [.«声明永久放弃请求且受阻»] { required := [.«适用期限内未启动»] }]

-- 反贿赂 · 双方应保证自身关联方与相关人员不实施授权或允许致对方违反反贿赂法的行为
def paragraph_44981 : Clause :=
  clause 44981 "@44981" "ec1fc6c0c6a5e184" [
    express .parties .duty .provider [.«保证自身关联方与相关人员不实施授权或允许致对方违反反贿赂法的行为»]]

-- 贸易 · 用户对应的效果为保证遵守适用经济制裁及出口管制
def paragraph_45626 : Clause :=
  clause 45626 "@45626" "ffb9a20d255e42df" [
    express .user .effect .provider [.«保证遵守适用经济制裁及出口管制»]]

-- 重大违约 · 前述承诺的边界留待核对
def paragraph_45844 : Clause :=
  clause 45844 "@45844" "b34e574b2f33ed61" [
    express .parties .effect .provider [.«构成重大违约»] { required := [.«违反前述合规承诺»] }]

-- 不可抗力 · 原文含无法依法履行的限定
def paragraph_45995 : Clause :=
  clause 45995 "@45995" "4de0074a1a17be2a" [
    express .parties .power .provider [.«终止协议»] { required := [.«超出合理控制原因», .«无法依法履行剩余义务»] },
    express .parties .disclaimer .provider [.«相应不履行或原因所致损害»]
      { required := [.«超出合理控制原因», .«无法依法履行剩余义务»] },
    express .parties .effort .provider [.«商业合理努力达成减损方案»] { required := [.«不可抗力事件»] }]

-- 完整约定 · 原法人英文拼写照原文定位
def paragraph_46674 : Clause :=
  clause 46674 "@46674" "b6d00791bf14e0f9" [
    express .parties .effect .provider [.«客户条款及并入文件构成完整约定», .«取代先前所列主体的相关口头书面约定»]]
    (needs := ["并入文件"])

-- 未行权 · 平台未执行条款时，平台对应的效果为不视为放弃权利
def paragraph_47178 : Clause :=
  clause 47178 "@47178" "257077ec72eaeb11" [
    express .provider .effect .user [.«不视为放弃权利»] { required := [.«平台未执行条款»] }]

-- 分割 · 有管辖权的法院或仲裁庭认定条款无效时，双方对应的效果为移除该条余款仍有效
def paragraph_47323 : Clause :=
  clause 47323 "@47323" "48df6c854c8fe4f3" [
    express .parties .effect .provider [.«移除该条余款仍有效»] { required := [.«有管辖权的法院或仲裁庭认定条款无效»] }]

-- 安全 · 相关主体声明免于承担不保证服务安全无缺陷病毒
def paragraph_47665 : Clause :=
  clause 47665 "@47665" "65b8fd3a70c4b590" [
    express .group .disclaimer .provider [.«不保证服务安全无缺陷病毒»],
    express .user .duty .provider [.«自行配置技术环境»]]

-- 转让 · 排除平台事先书面同意时，用户不得转让权利、委托履行义务
def paragraph_48101 : Clause :=
  clause 48101 "@48101" "c9c5d4a3ca266bc1" [
    express .user .ban .provider [.«转让权利», .«委托履行义务»] { excluded := [.«平台事先书面同意»] },
    express .provider .permission .user [.«无需客户同意整体转让»]
      { alternatives := [.«转至关联方», .«合并收购重组», .«出售全部或实质全部资产»] }]

-- 语言 · 法律允许且英文与译本冲突，排除适用译本明确另定时，平台适用顺序为英文优先
def paragraph_48582 : Clause :=
  clause 48582 "@48582" "572e847a4bf18307" [
    express .provider .priority .user [.«英文优先»]
      { required := [.«法律允许», .«英文与译本冲突»],
        excluded := [.«适用译本明确另定»] }
      (takesPriority := ["对应翻译文本"])]
    (needs := ["对应翻译文本"])

-- 联系 · 用户可通过指定邮箱咨询
def paragraph_48930 : Clause :=
  clause 48930 "@48930" "603cf637bd0cfaef" [
    express .user .permission .provider [.«通过指定邮箱咨询»]]

-- 行业约定 · 非实施实体时，用户不得直接或间接就服务涉嫌侵害专利等知识产权提出请求或程序
def paragraph_49047 : Clause :=
  clause 49047 "@49047" "49f9b39dc93a8790" [
    express .user .ban .group [.«直接或间接就服务涉嫌侵害专利等知识产权提出请求或程序»] { required := [.«非实施实体»] }]

def agreement : Agreement where
  version := "bytedance-lark-customerservices-us-f903186f889344ee"
  operator := "TikTok USDS Joint Venture LLC 为美国签约方，TT Commerce & Global Services 提供收费服务，该合作方及其关联方负责支付及财务义务"
  clauses := [
    paragraph_94, paragraph_400, paragraph_1586, paragraph_1858,
    paragraph_2318, paragraph_2580, paragraph_2649, paragraph_2879,
    paragraph_3006, paragraph_3527, paragraph_4088, paragraph_4513,
    paragraph_4819, paragraph_5615, paragraph_5650, paragraph_5801,
    paragraph_5984, paragraph_6482, paragraph_7156, paragraph_7240,
    paragraph_7985, paragraph_8719, paragraph_9568, paragraph_11494,
    paragraph_12367, paragraph_14644, paragraph_15054, paragraph_15997,
    paragraph_16384, paragraph_17254, paragraph_17995, paragraph_18054,
    paragraph_18161, paragraph_18520, paragraph_18576, paragraph_18659,
    paragraph_18712, paragraph_19056, paragraph_19505, paragraph_19890,
    paragraph_20006, paragraph_20847, paragraph_21413, paragraph_21959,
    paragraph_22321, paragraph_22568, paragraph_22694, paragraph_22809,
    paragraph_23181, paragraph_23547, paragraph_23837, paragraph_24083,
    paragraph_25195, paragraph_25315, paragraph_25365, paragraph_25405,
    paragraph_25717, paragraph_26058, paragraph_27529, paragraph_28179,
    paragraph_28237, paragraph_28362, paragraph_28547, paragraph_28715,
    paragraph_29276, paragraph_29597, paragraph_29729, paragraph_30440,
    paragraph_30862, paragraph_30981, paragraph_31147, paragraph_31186,
    paragraph_31711, paragraph_31810, paragraph_31911, paragraph_32307,
    paragraph_32492, paragraph_34649, paragraph_34731, paragraph_35554,
    paragraph_36308, paragraph_36577, paragraph_36929, paragraph_37156,
    paragraph_37749, paragraph_38274, paragraph_38631, paragraph_38875,
    paragraph_38900, paragraph_39106, paragraph_40697, paragraph_40839,
    paragraph_41000, paragraph_41067, paragraph_41200, paragraph_41388,
    paragraph_41920, paragraph_42202, paragraph_42430, paragraph_42734,
    paragraph_43742, paragraph_44371, paragraph_44981, paragraph_45626,
    paragraph_45844, paragraph_45995, paragraph_46674, paragraph_47178,
    paragraph_47323, paragraph_47665, paragraph_48101, paragraph_48582,
    paragraph_48930, paragraph_49047]

end Lean4Terms.Corporations.ByteDance.Lark.US.CustomerServices.Effective20260122Hf903186f
