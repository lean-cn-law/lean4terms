import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30

open Lean4Terms.Agreements

-- 效力 · 双方对应的效果为购买或使用者与第二点一条主体间有约束力
def paragraph_452 : Clause :=
  clause 452 "@452" "b06146677c7b1ab4" [
    express .parties .effect .provider [.«购买或使用者与第二点一条主体间有约束力»]] (needs := ["第二点一条"])

-- 范围 · 购买云产品或使用云产品时，双方对应的效果为适用平台产品购买或使用
def paragraph_1032 : Clause :=
  clause 1032 "1.1" "2b38a1c4fb6b6404" [
    express .parties .effect .provider [.«适用平台产品购买或使用»] { alternatives := [.«购买云产品», .«使用云产品»] },
    express .parties .effect .provider [.«适用经销商客户的使用»] { required := [.«经销商客户», .«使用云产品»] }]

-- 顺位 · 购买云产品或使用云产品时，用户对应的效果为接受并受本条款约束
def paragraph_1268 : Clause :=
  clause 1268 "1.2" "aa48eddda4597354" [
    express .user .effect .provider [.«接受并受本条款约束»] { alternatives := [.«购买云产品», .«使用云产品»] },
    express .user .possibility .provider [.«需另与平台或关联方就网站或产品另签线上线下协议»],
    express .parties .priority .provider [.«附加协议仅在所管产品部分优先»]
      { required := [.«另有附加协议», .«附加协议与产品条款冲突», .«争议部分受该附加协议调整»] }
      (takesPriority := ["产品条款"])]
    (needs := ["产品条款", "附加协议"])

-- 拒绝 · 不同意全部产品条款或不同意适用的附加协议时，用户不得购买或使用产品
def paragraph_1924 : Clause :=
  clause 1924 "1.3" "924d1185db5f00e6" [
    express .user .ban .provider [.«购买或使用产品»] { alternatives := [.«不同意全部产品条款», .«不同意适用的附加协议»] }]

-- 修改 · 平台有权随时发布修订重述产品条款
def paragraph_2077 : Clause :=
  clause 2077 "1.4" "f1687aa737cae910" [
    express .provider .power .user [.«随时发布修订重述产品条款»],
    express .user .effect .provider [.«接受修订重述»] { required := [.«发布后继续用产品»] }]

-- 经销 · 列举三点七实际为个资，三点十为更替。保留逐项列举和仅限所述事项两读。新加坡附录地域另核
def paragraph_2410 : Clause :=
  clause 2410 "1.5" "4c6fea01717fe4fb" [
    express .parties .effect .provider [.«不适用定价计费发票支付及服务维护条款»] { required := [.«授权经销分销客户或终端用户»] },
    express .parties .priority .provider [.«与经销分销商现有协议或采购订单调整相关事项»]
      { required := [.«授权经销分销客户或终端用户», .«属于定价计费等或服务维护»] }
      (takesPriority := ["产品条款"]),
    express .parties .effect .provider [.«不适用三点七和三点十»]
      { required := [.«授权经销分销客户或终端用户»] } (reading := .channelListed),
    express .parties .effect .provider [.«不适用三点七和三点十»]
      { required := [.«授权经销分销客户或终端用户», .«属于定价计费等或服务维护»] } (reading := .channelTopic),
    express .parties .effect .provider [.«不适用三点十一»] { required := [.«授权经销分销客户或终端用户»] },
    express .parties .effect .provider [.«不适用新加坡附录第一至三及六条»]
      { required := [.«授权经销分销客户或终端用户», .«新加坡附录适用»] }]
    (needs := ["产品条款", "经销分销商协议或订单", "新加坡附录"])

-- 保证 · 授权经销分销商且终客付费产品使用问题且最终确定完全归因于平台时，平台应向经销分销商提供SLA服务保证
def paragraph_2912 : Clause :=
  clause 2912 "1.6" "6b9512270234f574" [
    express .provider .duty .external [.«向经销分销商提供SLA服务保证»]
      { required := [.«授权经销分销商», .«终客付费产品使用问题», .«最终确定完全归因于平台»] }]
    (needs := ["第三点十二条SLA"])

-- 主体 · 双方对应的效果为按国际站会员协议确定签约主体
def paragraph_3469 : Clause :=
  clause 3469 "2.1" "812071bbcd261f77" [
    express .parties .effect .provider [.«按国际站会员协议确定签约主体»]] (needs := ["国际站会员协议@ACU"])

-- 通用 · 双方对应的效果为通用规则覆盖全部平台产品的购买或使用
def paragraph_3697 : Clause :=
  clause 3697 "@3697" "1fef708eeeb7ac31" [
    express .parties .effect .provider [.«通用规则覆盖全部平台产品的购买或使用»]]

-- 差异 · 平台可能不同地区功能权益有别
def paragraph_3830 : Clause :=
  clause 3830 "3.1" "e27419bdd64105ae" [
    express .provider .possibility .user [.«不同地区功能权益有别»],
    express .provider .disclaimer .user [.«地区用户间功能相同及可用保证»],
    express .provider .power .user [.«按用户限制拒绝或差异化设置服务功能访问使用层级»]]

-- 许可 · 用户应遵守平台不时更新的相关技术文档、作为持续使用条件遵守通知的各第三方软件库及接口许可
def paragraph_4337 : Clause :=
  clause 4337 "3.2" "903d719c73d443e0" [
    express .user .duty .provider [.«遵守平台不时更新的相关技术文档», .«作为持续使用条件遵守通知的各第三方软件库及接口许可»]]
    (needs := ["技术文档", "第三方许可"])

-- 变化 · 平台有权无需预告推出修改升级设限暂停停供产品功能登录及访问方式
def paragraph_4803 : Clause :=
  clause 4803 "3.3" "2d79da079506ba7e" [
    express .provider .power .user [.«无需预告推出修改升级设限暂停停供产品功能登录及访问方式»],
    express .provider .power .user [.«迁移暂停终止数据中心运营»] { required := [.«已合理提前通知»] },
    express .user .possibility .provider [.«需更新受影响配置»] { required := [.«数据中心迁移暂停或终止»] },
    express .user .liability .provider [.«未及时改配置的后果»]
      { required := [.«数据中心迁移暂停或终止», .«未在通知期内更改配置»] }]

-- 监测 · 核查遵约需要且依隐私政策时，平台有权随时监测购买使用
def paragraph_5531 : Clause :=
  clause 5531 "3.4" "0823904d95b43fdc" [
    express .provider .power .user [.«随时监测购买使用»] { required := [.«核查遵约需要», .«依隐私政策»] },
    express .user .ban .provider [.«阻止干扰监测»]] (needs := ["国际站隐私政策@ACUP"])

-- 排查 · 平台请求且合理认为问题归因于用户时，用户应配合查找解决问题
def paragraph_5793 : Clause :=
  clause 5793 "3.5" "dd128fe90296570f" [
    express .user .duty .provider [.«配合查找解决问题»] { required := [.«平台请求», .«合理认为问题归因于用户»] }]

-- 执行 · 用户应遵守适用数据保护进出口管制许可制裁等法律
def paragraph_5991 : Clause :=
  clause 5991 "3.6" "143bd5000bee71dc" [
    express .user .duty .provider [.«遵守适用数据保护进出口管制许可制裁等法律»],
    express .provider .power .user [.«酌情告知并要求移除禁限用产品平台暂停或终止账号等», .«决定是否告知»]
      { required := [.«有理由认为违法侵权欺骗等»] },
    express .provider .power .user [.«直接移除平台内容»]
      { alternatives := [.«可能违法», .«可能干扰威胁损害平台运行或其他用户»] }]

-- 个资 · 处理客户雇员个资，排除授权经销分销客户或终端用户时，用户应独自确保处理客户雇员数据法律依据及必要告知同意、保证已有合法依据告知及必要同意、遵守适用同意和跨境等保护规则
def paragraph_7365 : Clause :=
  clause 7365 "3.7" "203cb03d3282cba1" [
    express .user .duty .provider [.«独自确保处理客户雇员数据法律依据及必要告知同意», .«保证已有合法依据告知及必要同意», .«遵守适用同意和跨境等保护规则»]
      { required := [.«处理客户雇员个资»],
        excluded := [.«授权经销分销客户或终端用户»] } (reading := .channelListed),
    express .user .duty .provider [.«独自确保处理客户雇员数据法律依据及必要告知同意», .«保证已有合法依据告知及必要同意», .«遵守适用同意和跨境等保护规则»]
      { required := [.«处理客户雇员个资»] } (reading := .channelTopic)] (sources := [2410])

-- 方案 · 平台可能提供特殊条件或价格方案
def paragraph_8128 : Clause :=
  clause 8128 "3.8" "b870a7fd1e96508a" [
    express .provider .possibility .user [.«提供特殊条件或价格方案»],
    express .provider .power .user [.«不通知停收申请或停方案»],
    express .user .duty .provider [.«同意特殊方案条款»] { required := [.«选择参加特殊方案»] }] (needs := ["特殊方案"])

-- 维护 · 排除授权经销分销客户或终端用户时，平台有权认为必要时随时升级维护
def paragraph_8524 : Clause :=
  clause 8524 "3.9" "a52f27bfe4dd09c7" [
    express .provider .power .user [.«认为必要时随时升级维护»] { excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effort .user [.«商业合理提前通知»]
      { required := [.«计划维护»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«遵守已通知维护要求»]
      { excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 更替 · 主体更替本身不按定价或维护处理
def paragraph_8908 : Clause :=
  clause 8908 "3.10" "d44e1ff4d2c2c698" [
    express .provider .power .user [.«向任何人或实体转让或更替部分全部条款权义», .«书面通知含公告要求更替»]
      { excluded := [.«授权经销分销客户或终端用户»] } (reading := .channelListed),
    express .user .effect .provider [.«不可撤销同意更替»]
      { excluded := [.«授权经销分销客户或终端用户»] } (reading := .channelListed),
    express .provider .effect .user [.«免除义务及更替前索赔请求等»]
      { required := [.«条款更替»],
        excluded := [.«授权经销分销客户或终端用户»] } (reading := .channelListed),
    express .user .ban .provider [.«向任何主体转让全部或部分条款»]
      { excluded := [.«授权经销分销客户或终端用户»] } (reading := .channelListed),
    express .provider .power .user [.«向任何人或实体转让或更替部分全部条款权义», .«书面通知含公告要求更替»] (reading := .channelTopic),
    express .user .effect .provider [.«不可撤销同意更替»] (reading := .channelTopic),
    express .provider .effect .user [.«免除义务及更替前索赔请求等»]
      { required := [.«条款更替»] } (reading := .channelTopic),
    express .user .ban .provider [.«向任何主体转让全部或部分条款»] (reading := .channelTopic)] (sources := [2410])

-- 付款 · 排除授权经销分销客户或终端用户时，平台可能某些产品另有付款条件
def paragraph_9719 : Clause :=
  clause 9719 "3.11" "e2909daf6bd3e541" [
    express .provider .possibility .user [.«某些产品另有付款条件»] { excluded := [.«授权经销分销客户或终端用户»] },
    express .user .advice .provider [.«查阅支付与税费条款»]
      { excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])
    (needs := ["支付与税费条款"])

-- 保障 · SLA对具体付费产品的适用仍受地域和经销范围限制
def paragraph_9933 : Clause :=
  clause 9933 "3.12" "7070e59444d28a59" [
    express .parties .effect .provider [.«SLA构成本条款一部分»],
    express .parties .effect .provider [.«服务保证适用»]
      { required := [.«购买使用付费产品»],
        excluded := [.«免费产品», .«试用产品», .«授权经销分销客户或终端用户», .«迪拜中心初始期»] },
    express .parties .effect .provider [.«服务保证不适用»] { alternatives := [.«免费产品», .«试用产品»] },
    express .user .effect .provider [.«服务保证为唯一排他救济»]
      { required := [.«购买使用付费产品»],
        excluded := [.«免费产品», .«试用产品», .«授权经销分销客户或终端用户», .«迪拜中心初始期»] },
    express .user .permission .provider [.«通过链接或指定渠道查阅SLA»]] (sources := [2410])
    (needs := ["相关SLA"])

-- 迪拜 · 以二零一八年八月三十一日前为初始期
def paragraph_10576 : Clause :=
  clause 10576 "3.13" "9a6f536d0264afd0" [
    express .parties .effect .provider [.«服务保证不适用»] { required := [.«迪拜中心初始期»] },
    express .provider .effort .user [.«商业合理按现状无服务保证供给»]
      { required := [.«迪拜中心初始期»] }] (sources := [9933])

-- 预览 · 平台有权酌情提供预览测试评估预发布产品
def paragraph_10958 : Clause :=
  clause 10958 "3.14" "07397fa1f5932f06" [
    express .provider .power .user [.«酌情提供预览测试评估预发布产品»],
    express .user .effect .provider [.«受不时修订的预览条款约束»]
      { alternatives := [.«访问使用预览产品», .«请求提供预览产品», .«选择启用预览功能»] },
    express .parties .priority .provider [.«预览条款仅就预览产品优先»]
      { required := [.«条款冲突», .«预览产品»] }
      (takesPriority := ["产品条款"])]
    (needs := ["产品条款", "国际站预览产品条款"])

-- 微软 · 已订指定产品时，用户可访问使用微软软件
def paragraph_11861 : Clause :=
  clause 11861 "3.15" "736ea3ca7548b592" [
    express .user .permission .provider [.«访问使用微软软件»] { required := [.«已订指定产品»] },
    express .user .duty .provider [.«接受微软及许可人附加条款»]
      { required := [.«选择微软软件»] }]
    (needs := ["微软许可条件"])

-- 限制 · 选择微软软件时，双方对应的效果为微软软件不向用户出售分发
def paragraph_12381 : Clause :=
  clause 12381 "3.15.a)" "f44d1da7bd546721" [
    express .parties .effect .provider [.«微软软件不向用户出售分发»] { required := [.«选择微软软件»] },
    express .user .duty .provider [.«仅配指定产品使用»] { required := [.«选择微软软件»] }] (sources := [11861])

-- 流转 · 选择微软软件时，用户不得复制或向指定产品外转移使用、为第三方出租租赁出借质押直间接让与分发托管、允许第三方访问使用任一功能
def paragraph_12513 : Clause :=
  clause 12513 "3.15.b)" "5c0e5f0015dbdbb8" [
    express .user .ban .provider [.«复制或向指定产品外转移使用», .«为第三方出租租赁出借质押直间接让与分发托管», .«允许第三方访问使用任一功能»]
      { required := [.«选择微软软件»] }] (sources := [11861])

-- 权利 · 选择微软软件时，双方对应的效果为软件与图像音视频等组成归微软和许可人且占有访问使用不转权
def paragraph_12870 : Clause :=
  clause 12870 "3.15.c)" "d9c8ee90dc5912a0" [
    express .parties .effect .provider [.«软件与图像音视频等组成归微软和许可人且占有访问使用不转权»]
      { required := [.«选择微软软件»] },
    express .user .ban .provider [.«移除修改遮蔽版权商标等权利标记»]
      { required := [.«选择微软软件»] }] (sources := [11861])

-- 逆向 · 选择微软软件，排除适用法明示允许时，用户不得逆向工程反编译或反汇编
def paragraph_13544 : Clause :=
  clause 13544 "3.15.d)" "06d8fab6d045817e" [
    express .user .ban .provider [.«逆向工程反编译或反汇编»]
      { required := [.«选择微软软件»],
        excluded := [.«适用法明示允许»] }] (sources := [11861])

-- 免责 · 选择微软软件且法律允许时，第三方声明免于承担微软一切保证及微软供应商因指定产品引起的各项损害
def paragraph_13686 : Clause :=
  clause 13686 "3.15.e)" "2392674b71f99514" [
    express .external .disclaimer .user [.«微软一切保证及微软供应商因指定产品引起的各项损害»]
      { required := [.«选择微软软件», .«法律允许»] }] (sources := [11861])

-- 支持 · 选择微软软件时，第三方无须为指定产品提供支持
def paragraph_13928 : Clause :=
  clause 13928 "3.15.f)" "c57a6823c55e7e3a" [
    express .external .noDuty .user [.«为指定产品提供支持»] { required := [.«选择微软软件»] },
    express .user .ban .external [.«联系微软寻求支持»] { required := [.«选择微软软件»] }] (sources := [11861])

-- 风险 · 选择微软软件时，第三方声明免于承担无错不中断保证
def paragraph_14075 : Clause :=
  clause 14075 "3.15.g)" "3df8e734fffa56ca" [
    express .external .disclaimer .user [.«无错不中断保证»] { required := [.«选择微软软件»] },
    express .parties .effect .provider [.«不授予高危应用使用权»]
      { required := [.«选择微软软件», .«失效将致伤亡或严重物理环境损害»] },
    express .group .disclaimer .user [.«高危用途适用性明示默示保证»]
      { required := [.«选择微软软件»] }] (sources := [11861])

-- 受益 · 选择微软软件且违反三点十五时，平台有权终止微软软件使用权
def paragraph_14539 : Clause :=
  clause 14539 "3.15.h)" "2f778edaf16ebb06" [
    express .provider .power .user [.«终止微软软件使用权»] { required := [.«选择微软软件», .«违反三点十五»] },
    express .external .effect .user [.«微软为意向第三方受益人»] { required := [.«选择微软软件»] },
    express .external .power .user [.«执行三点十五条»] { required := [.«选择微软软件»] },
    express .user .liability .external [.«对微软直接负责»]
      { required := [.«选择微软软件», .«违反三点十五»] }] (sources := [11861])

-- 控制台 · 以下确认控制台访问和元数据处理
def paragraph_14845 : Clause :=
  clause 14845 "3.16" "7770c180ceef5262" [] (reason := "以下确认控制台访问和元数据处理")

-- 访问 · 平台对应的效果为访问已购产品
def paragraph_14907 : Clause :=
  clause 14907 "3.16.(i)" "dccb00c02b9ba4aa" [
    express .provider .effect .user [.«访问已购产品»]] (sources := [14845])

-- 元数据 · 平台对应的效果为经服务关联角色取得标识规格状态等资源管理元数据、控制台账单显示并可经控制台检索
def paragraph_14951 : Clause :=
  clause 14951 "3.16.(ii)" "d153c9955214d3ec" [
    express .provider .effect .user [.«经服务关联角色取得标识规格状态等资源管理元数据», .«控制台账单显示并可经控制台检索»]] (sources := [14845])
    (needs := ["资源中心服务关联角色"])

-- 专用 · 购买使用下列产品时，双方对应的效果为在通用条款上另适用对应产品专用条款
def paragraph_15561 : Clause :=
  clause 15561 "@15561" "5274cfb68871be79" [
    express .parties .effect .provider [.«在通用条款上另适用对应产品专用条款»] { required := [.«购买使用下列产品»] },
    express .parties .effect .provider [.«按订约主体适用相应附录»]
      { required := [.«订约主体及产品受附录覆盖»] }]
    (needs := ["相应产品附录"])

-- 带宽 · ECS且与负载均衡合用时，用户应确保已购足负载均衡带宽
def paragraph_15998 : Clause :=
  clause 15998 "4.1.a)" "8d8a00fee77bda75" [
    express .user .duty .provider [.«确保已购足负载均衡带宽»] { required := [.«ECS», .«与负载均衡合用»] }]

-- 防护 · ECS且已购或订阅时，平台对应的效果为随购订提供抗攻击服务
def paragraph_16222 : Clause :=
  clause 16222 "4.1.b)" "00ef0e7d3faf6e4e" [
    express .provider .effect .user [.«随购订提供抗攻击服务»] { required := [.«ECS», .«已购或订阅»] },
    express .user .permission .provider [.«依指示退订或卸载防护»] { required := [.«ECS», .«无需抗攻击服务»] },
    express .provider .disclaimer .user [.«完全兼容或无错保证»] { required := [.«ECS»] },
    express .user .permission .provider [.«电话报告技术支持»]
      { required := [.«ECS»],
        alternatives := [.«不兼容», .«软件故障»] },
    express .user .permission .provider [.«停用抗攻击服务»] { required := [.«ECS», .«不兼容未能解决»] }]

-- 微软 · ECS且使用微软软件时，双方对应的效果为适用三点十五条
def paragraph_17056 : Clause :=
  clause 17056 "4.1.c)" "4c933893763989ce" [
    express .parties .effect .provider [.«适用三点十五条»]
      { required := [.«ECS», .«使用微软软件»] }] (sources := [11861])

-- 访问 · ECS时，平台声明免于承担所有地区均能访问所运行应用
def paragraph_17156 : Clause :=
  clause 17156 "4.1.d)" "09894944d5647f66" [
    express .provider .disclaimer .user [.«所有地区均能访问所运行应用»] { required := [.«ECS»] },
    express .user .ban .provider [.«为违法或规避任一地区法律政策或直接间接协助他人而使用»] { required := [.«ECS»] }]

-- 邮件 · ECS，排除平台事先书面批准时，用户不得用作邮件服务器或提供SMTP
def paragraph_17710 : Clause :=
  clause 17710 "4.1.e)" "893a8fdcbf67bce6" [
    express .user .ban .provider [.«用作邮件服务器或提供SMTP»]
      { required := [.«ECS»],
        excluded := [.«平台事先书面批准»] }]

-- 镜像 · ECS时，平台有权允许独立开发者展示发布提供虚拟机镜像
def paragraph_17864 : Clause :=
  clause 17864 "4.1.f)" "29fc200d8ce3b3b0" [
    express .provider .power .user [.«允许独立开发者展示发布提供虚拟机镜像»] { required := [.«ECS»] },
    express .parties .effect .provider [.«第三方镜像不属于产品及平台服务»] { required := [.«ECS»] },
    express .user .liability .provider [.«全部风险»] { required := [.«ECS», .«使用部署第三方镜像»] },
    express .user .effect .provider [.«接受下列附加条款»] { required := [.«ECS», .«使用部署第三方镜像»] }]

-- 发布 · ECS且使用部署第三方镜像时，第三方承担的责任为发布者独自对第三方镜像负责
def paragraph_18583 : Clause :=
  clause 18583 "4.1.i" "873a7a09db3b27f3" [
    express .external .liability .user [.«发布者独自对第三方镜像负责»] { required := [.«ECS», .«使用部署第三方镜像»] },
    express .user .possibility .provider [.«需接受另行条款»] { required := [.«ECS», .«使用部署第三方镜像»] },
    express .provider .disclaimer .user [.«镜像责任»] { required := [.«ECS», .«使用部署第三方镜像»] },
    express .provider .effect .user [.«不控制选择不预筛常规监控编辑»]
      { required := [.«ECS», .«使用部署第三方镜像»] }] (sources := [17864])
    (needs := ["第三方镜像发布者条款"])

-- 确认 · 下列两项区分平台责任与使用风险
def paragraph_19119 : Clause :=
  clause 19119 "4.1.ii" "269ef08e86d42737" [] (sources := [17864]) (reason := "下列两项区分平台责任与使用风险")

-- 保证 · ECS且使用部署第三方镜像时，平台对应的效果为不代表任一方
def paragraph_19155 : Clause :=
  clause 19155 "1" "fed815c3ebc6388f" [
    express .provider .effect .user [.«不代表任一方»] { required := [.«ECS», .«使用部署第三方镜像»] },
    express .provider .disclaimer .user [.«镜像质量可靠权利适用性及双方另行签约能力等责任»]
      { required := [.«ECS», .«使用部署第三方镜像»] }] (sources := [17864, 19119])

-- 风险 · ECS且使用部署第三方镜像时，用户承担的责任为购买使用镜像全部风险
def paragraph_19725 : Clause :=
  clause 19725 "2" "bbb0587e335d697d" [
    express .user .liability .provider [.«购买使用镜像全部风险»]
      { required := [.«ECS», .«使用部署第三方镜像»] }] (sources := [17864, 19119])

-- 处置 · ECS，其他客户投诉或知识产权侵权通知或法定移除指令或平台认为违约违法或不当或平台认为其他恰当理由时，平台有权随时筛查删除禁用移除镜像及功能
def paragraph_19852 : Clause :=
  clause 19852 "2.iii" "8d592b24913e3327" [
    express .provider .power .user [.«随时筛查删除禁用移除镜像及功能»]
      { required := [.«ECS»],
        alternatives := [.«其他客户投诉», .«知识产权侵权通知», .«法定移除指令», .«平台认为违约违法或不当», .«平台认为其他恰当理由»] }] (sources := [17864])

-- 核权 · ECS时，平台对应的效果为不核验发布等权限
def paragraph_20356 : Clause :=
  clause 20356 "2.iv" "3835e93ff5377abb" [
    express .provider .effect .user [.«不核验发布等权限»] { required := [.«ECS»] },
    express .provider .disclaimer .user [.«明示默示质量不侵权连续无错安全无数据等损害保证»]
      { required := [.«ECS», .«法律允许»] }] (sources := [17864])

-- 补偿 · ECS且使用部署第三方镜像，因使用部署镜像引起或因违反产品条款引起时，用户应赔偿保障平台关联方董高职员各项损失请求罚款责任
def paragraph_21098 : Clause :=
  clause 21098 "2.v" "9f0105aedde6b0c8" [
    express .user .duty .group [.«赔偿保障平台关联方董高职员各项损失请求罚款责任»]
      { required := [.«ECS», .«使用部署第三方镜像»],
        alternatives := [.«因使用部署镜像引起», .«因违反产品条款引起»] }] (sources := [17864])

-- 损失 · ECS且使用部署第三方镜像且因使用部署镜像引起且法律允许时，平台声明免于承担各请求依据下的一切损害
def paragraph_21438 : Clause :=
  clause 21438 "2.vi" "e0285f8e375c75af" [
    express .provider .disclaimer .user [.«各请求依据下的一切损害»]
      { required := [.«ECS», .«使用部署第三方镜像», .«因使用部署镜像引起», .«法律允许»] }] (sources := [17864])

-- 授权 · ECS且使用部署由用户许可或授权时，用户对应的效果为使用部署含代表代理服务商客户及其他获准者
def paragraph_21893 : Clause :=
  clause 21893 "2@21893" "fee7e2360ddb5dd3" [
    express .user .effect .provider [.«使用部署含代表代理服务商客户及其他获准者»]
      { required := [.«ECS», .«使用部署由用户许可或授权»] }] (sources := [17864])

-- 必需 · ECS时，平台可能包含另有通知条款的必需软件服务
def paragraph_22246 : Clause :=
  clause 22246 "g).i" "198bf4d449ef486d" [
    express .provider .possibility .user [.«包含另有通知条款的必需软件服务»] { required := [.«ECS»] },
    express .parties .effect .provider [.«版权归通知所列权利人»] { required := [.«ECS», .«必需第三方软件或服务»] },
    express .parties .priority .provider [.«本条款优先»]
      { required := [.«ECS», .«必需第三方软件或服务», .«条款冲突»] }
      (takesPriority := ["第三方条款"])]
    (needs := ["第三方条款", "第三方通知", "ECS文档"])

-- 随附 · ECS时，平台可能随附便利软件
def paragraph_22711 : Clause :=
  clause 22711 "g).ii" "820146ca06caa02f" [
    express .provider .possibility .user [.«随附便利软件»] { required := [.«ECS»] },
    express .parties .effect .provider [.«便利软件非产品组成亦非必需且受自有许可管理»]
      { required := [.«ECS», .«另附便利软件»] },
    express .user .ban .provider [.«安装或使用便利软件»]
      { required := [.«ECS», .«另附便利软件»],
        excluded := [.«同意遵守相应许可»] },
    express .provider .disclaimer .user [.«合法安全准确保证及所生损害»]
      { required := [.«ECS», .«另附便利软件»] }]
    (needs := ["随附软件许可"])

-- 源码 · ECS时，双方对应的效果为本节不授经反编译逆向等访问使用源码权
def paragraph_23294 : Clause :=
  clause 23294 "g).iii" "209b3fe78e935736" [
    express .parties .effect .provider [.«本节不授经反编译逆向等访问使用源码权»] { required := [.«ECS»] }]

-- 开源 · ECS时，用户不得使本产品全部或部分可能受开源许可约束地使用部署
def paragraph_23452 : Clause :=
  clause 23452 "g).iv" "c15e0b833dd90be7" [
    express .user .ban .provider [.«使本产品全部或部分可能受开源许可约束地使用部署»] { required := [.«ECS»] }]

-- 形式 · ECS且使用修改分发以公开分发源码为条件时，双方对应的效果为属列举的开源条件
def paragraph_23778 : Clause :=
  clause 23778 "g)(1)" "692492c1d7e1b69f" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«ECS», .«使用修改分发以公开分发源码为条件»] }] (sources := [23452])

-- 派生 · ECS且使用修改分发以许可派生作品为条件时，双方对应的效果为属列举的开源条件
def paragraph_23828 : Clause :=
  clause 23828 "g)(2)" "22cd5ca3414bcaee" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«ECS», .«使用修改分发以许可派生作品为条件»] }] (sources := [23452])

-- 免费 · ECS且使用修改分发以可免费再分发为条件时，双方对应的效果为属列举的开源条件
def paragraph_23888 : Clause :=
  clause 23888 "g)(3)" "4998f197c4a33d38" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«ECS», .«使用修改分发以可免费再分发为条件»] }] (sources := [23452])

-- 负载 · 激活负载均衡服务时，用户应先订ECS
def paragraph_23963 : Clause :=
  clause 23963 "@23963" "794e0b84b6b9e14c" [
    express .user .duty .provider [.«先订ECS»] { required := [.«激活负载均衡服务»] }]

-- 微软 · RDS且使用微软软件时，双方对应的效果为适用三点十五条
def paragraph_24130 : Clause :=
  clause 24130 "4.3.a)" "b42a9ed08ae045d1" [
    express .parties .effect .provider [.«适用三点十五条»]
      { required := [.«RDS», .«使用微软软件»] }] (sources := [11861])

-- 数据库 · RDS且已订阅时，用户可访问使用EnterpriseDB软件
def paragraph_24230 : Clause :=
  clause 24230 "4.3.b)" "2e064dc38b9f3c53" [
    express .user .permission .provider [.«访问使用EnterpriseDB软件»] { required := [.«RDS», .«已订阅»] },
    express .user .duty .provider [.«接受EnterpriseDB及许可人条件»]
      { required := [.«RDS», .«选择EnterpriseDB软件»] }]
    (needs := ["EnterpriseDB许可"])

-- 源码 · RDS且选择EnterpriseDB软件时，用户不得逆向反汇编反编译或尝试发现源码
def paragraph_24584 : Clause :=
  clause 24584 "4.3.i" "9dc2cc2959024802" [
    express .user .ban .provider [.«逆向反汇编反编译或尝试发现源码»]
      { required := [.«RDS», .«选择EnterpriseDB软件»] }] (sources := [24230])

-- 转移 · RDS且选择EnterpriseDB软件时，用户不得再分发设负担出售租赁转授权挪用或其他转权
def paragraph_24723 : Clause :=
  clause 24723 "4.3.ii" "797c9b5efb2231dc" [
    express .user .ban .provider [.«再分发设负担出售租赁转授权挪用或其他转权»]
      { required := [.«RDS», .«选择EnterpriseDB软件»] }] (sources := [24230])

-- 标记 · RDS且选择EnterpriseDB软件时，用户不得删除更改商标标志版权等权利声明符号标签
def paragraph_24885 : Clause :=
  clause 24885 "4.3.iii" "874f4595e88533ea" [
    express .user .ban .provider [.«删除更改商标标志版权等权利声明符号标签»]
      { required := [.«RDS», .«选择EnterpriseDB软件»] }] (sources := [24230])

-- 用途 · 以下两项均禁止为该目的使用访问对方软件
def paragraph_25060 : Clause :=
  clause 25060 "4.3.iv" "2714bc7cc1814363" [] (sources := [24230]) (reason := "以下两项均禁止为该目的使用访问对方软件")

-- 竞争 · RDS且选择EnterpriseDB软件时，用户不得为建竞品访问或使用对方软件
def paragraph_25131 : Clause :=
  clause 25131 "4.3.(i)" "8516ca0ef382bcd0" [
    express .user .ban .provider [.«为建竞品访问或使用对方软件»]
      { required := [.«RDS», .«选择EnterpriseDB软件»] }] (sources := [24230, 25060])

-- 复制 · RDS且选择EnterpriseDB软件时，用户不得为复制特性功能图形访问或使用对方软件
def paragraph_25178 : Clause :=
  clause 25178 "4.3.(ii)" "546af887568879f6" [
    express .user .ban .provider [.«为复制特性功能图形访问或使用对方软件»]
      { required := [.«RDS», .«选择EnterpriseDB软件»] }] (sources := [24230, 25060])

-- 自主 · VPC时，用户承担的责任为独立审慎判断并自负使用责任
def paragraph_25288 : Clause :=
  clause 25288 "@25288" "1e5c7ee71c652c37" [
    express .user .liability .provider [.«独立审慎判断并自负使用责任»] { required := [.«VPC»] }]

-- 路由 · VPC时，用户承担的责任为自定路由器交换机路由配置全部后果
def paragraph_25489 : Clause :=
  clause 25489 "4.4.a)" "1c04bc80ad7242d9" [
    express .user .liability .provider [.«自定路由器交换机路由配置全部后果»]
      { required := [.«VPC»] }] (sources := [25288])

-- 设备 · VPC时，用户应自备管理专线等设备
def paragraph_25691 : Clause :=
  clause 25691 "4.4.b)" "0bddea83692fe7e7" [
    express .user .duty .provider [.«自备管理专线等设备»] { required := [.«VPC»] }] (sources := [25288])

-- 余额 · 开放缓存服务，排除授权经销分销客户或终端用户时，用户可能需保持一定信用余额
def paragraph_25905 : Clause :=
  clause 25905 "@25905" "e497461f4212bd99" [
    express .user .possibility .provider [.«需保持一定信用余额»]
      { required := [.«开放缓存服务»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .advice .provider [.«查平台费用及支付更新»]
      { required := [.«开放缓存服务»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])
    (needs := ["平台费用和支付方案"])

-- 先决 · KVStore且拟启用或使用时，用户应先订至少一个ECS
def paragraph_26180 : Clause :=
  clause 26180 "4.6.a)" "83361215a7062471" [
    express .user .duty .provider [.«先订至少一个ECS»] { required := [.«KVStore», .«拟启用或使用»] }]

-- 期间 · KVStore时，双方对应的效果为从通知认定订阅成功日起算不按收到口令日
def paragraph_26320 : Clause :=
  clause 26320 "4.6.b)" "bf6b977754767409" [
    express .parties .effect .provider [.«从通知认定订阅成功日起算不按收到口令日»] { required := [.«KVStore»] }]

-- 计量 · 对象存储OSS，排除授权经销分销客户或终端用户时，平台对应的效果为依实际存储用量逐小时计量
def paragraph_26589 : Clause :=
  clause 26589 "@26589" "c2a203cf7e148ef2" [
    express .provider .effect .user [.«依实际存储用量逐小时计量»]
      { required := [.«对象存储OSS»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .advice .provider [.«查平台费用及支付更新»]
      { required := [.«对象存储OSS»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])
    (needs := ["平台费用和支付方案"])

-- 留存 · 消息服务时，用户可自删消息通知或配置保留天数
def paragraph_26848 : Clause :=
  clause 26848 "@26848" "161b90f1aafdc6c1" [
    express .user .permission .provider [.«自删消息通知或配置保留天数»] { required := [.«消息服务»] },
    express .parties .effect .provider [.«消息最长十五日», .«通知最长一日»] { required := [.«消息服务»] },
    express .provider .effect .user [.«到保留期限自动移除»] { required := [.«消息服务», .«保留期届满»] },
    express .provider .disclaimer .user [.«删除消息通知所生后果»] { required := [.«消息服务», .«已删除消息或通知»] }]

-- 流量 · CDN，排除授权经销分销客户或终端用户时，平台对应的效果为开通起按实际流量计量
def paragraph_27565 : Clause :=
  clause 27565 "4.9.a)" "0eb4f456c29fc8b3" [
    express .provider .effect .user [.«开通起按实际流量计量»]
      { required := [.«CDN»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .advice .provider [.«查平台费用及支付更新»]
      { required := [.«CDN»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])
    (needs := ["平台费用和支付方案"])

-- 余额 · CDN且需继续服务，排除授权经销分销客户或终端用户时，用户应保持余额充足
def paragraph_27788 : Clause :=
  clause 27788 "4.9.b)" "22f012a024f4215b" [
    express .user .duty .provider [.«保持余额充足»]
      { required := [.«CDN», .«需继续服务»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 国内 · CDN且拟订中国境内资源时，用户应独自依法完成所需登记、使用订购前核查登记状态
def paragraph_27903 : Clause :=
  clause 27903 "4.9.c)" "ffc2a1abd684bd55" [
    express .user .duty .provider [.«独自依法完成所需登记», .«使用订购前核查登记状态»]
      { required := [.«CDN», .«拟订中国境内资源»] },
    express .provider .power .user [.«随时拒供或停止使用订购»]
      { required := [.«CDN», .«拟订中国境内资源», .«未按要求登记»] },
    express .provider .disclaimer .user [.«相应拒供或停止责任»]
      { required := [.«CDN», .«拟订中国境内资源», .«未按要求登记»] }]

-- 说明 · CDN时，用户对应的效果为受说明页规格限制描述约束
def paragraph_28550 : Clause :=
  clause 28550 "4.9.d)" "ae1e6b14492ddad9" [
    express .user .effect .provider [.«受说明页规格限制描述约束»] { required := [.«CDN»] },
    express .parties .priority .provider [.«本条款优先»]
      { required := [.«CDN», .«产品条款与CDN说明不一致»] }
      (takesPriority := ["CDN说明条款"])]
    (needs := ["CDN说明条款", "CDN说明页"])

-- 上限 · CDN时，用户对应的效果为受预设流量限制
def paragraph_28895 : Clause :=
  clause 28895 "4.9.e)" "5f68dfabac875963" [
    express .user .effect .provider [.«受预设流量限制»] { required := [.«CDN»] },
    express .provider .power .user [.«限制或暂停服务»] { required := [.«CDN», .«流量超过限制»] }]

-- 防护 · 平台有权酌情提供抗攻击系列产品服务
def paragraph_29227 : Clause :=
  clause 29227 "@29227" "10b621657e3c62ca" [
    express .provider .power .user [.«酌情提供抗攻击系列产品服务»],
    express .user .effect .provider [.«接受下列条件»]
      { alternatives := [.«购买访问使用抗攻击服务», .«请求提供抗攻击服务», .«选择启用抗攻击功能»] }]

-- 流量 · 抗攻击服务时，平台可能流量受限
def paragraph_29797 : Clause :=
  clause 29797 "4.10.a)" "661c3bce18eddbfb" [
    express .provider .possibility .user [.«流量受限»] { required := [.«抗攻击服务»] },
    express .provider .possibility .user [.«关联产品性能受影响»] { required := [.«抗攻击服务», .«接近流量上限»] },
    express .user .liability .provider [.«相关产品暂停中断风险»] { required := [.«抗攻击服务», .«流量超过限制»] },
    express .user .duty .provider [.«负责处理异常流量确保限额内»]
      { required := [.«抗攻击服务»] }] (sources := [29227])

-- 通知 · 抗攻击服务且接近流量上限时，平台无须通知接近上限
def paragraph_30451 : Clause :=
  clause 30451 "4.10.b)" "d23f057e957a6597" [
    express .provider .noDuty .user [.«通知接近上限»] { required := [.«抗攻击服务», .«接近流量上限»] },
    express .user .permission .provider [.«配置自定阈值通知»] { required := [.«抗攻击服务», .«有该功能»] },
    express .user .duty .provider [.«订相应升级产品»]
      { required := [.«抗攻击服务», .«需提流量上限»] }] (sources := [29227])

-- 跨区 · 抗攻击服务且使用防护代理时，平台可能按实例需多地中心并跨域传会员内容数据
def paragraph_30873 : Clause :=
  clause 30873 "4.10.c)" "0a2f8bb907f11acd" [
    express .provider .possibility .user [.«按实例需多地中心并跨域传会员内容数据»]
      { required := [.«抗攻击服务», .«使用防护代理»] },
    express .provider .permission .user [.«为提供相应功能跨区传会员内容及数据»]
      { required := [.«抗攻击服务», .«使用防护代理»] },
    express .user .duty .provider [.«备齐必要授权»]
      { required := [.«抗攻击服务», .«使用防护代理»] }] (sources := [29227])

-- 处理 · 抗攻击服务时，双方对应的效果为为用户目的代表用户处理所收会员内容
def paragraph_31605 : Clause :=
  clause 31605 "4.10.d)" "d76ba5e3c64d7f4e" [
    express .parties .effect .provider [.«为用户目的代表用户处理所收会员内容»] { required := [.«抗攻击服务»] },
    express .user .duty .provider [.«遵守适用数据保护要求», .«保证获取向平台提供及后续处理所需主体同意»]
      { required := [.«抗攻击服务»] }] (sources := [29227])

-- 限制 · 下列限制分别针对提供服务、转售和组件分离
def paragraph_32109 : Clause :=
  clause 32109 "4.10.e)" "af8601d21536ba11" [] (sources := [29227]) (reason := "下列限制分别针对提供服务、转售和组件分离")

-- 提供 · 抗攻击服务时，用户不得向第三方提供抗攻击保护服务
def paragraph_32127 : Clause :=
  clause 32127 "4.10.i" "c853d3a446f25961" [
    express .user .ban .provider [.«向第三方提供抗攻击保护服务»]
      { required := [.«抗攻击服务»] }] (sources := [29227, 32109])

-- 转售 · 抗攻击服务时，用户不得直接间接转售全部部分服务
def paragraph_32215 : Clause :=
  clause 32215 "4.10.ii" "549bcb1f08c048d9" [
    express .user .ban .provider [.«直接间接转售全部部分服务»]
      { required := [.«抗攻击服务»] }] (sources := [29227, 32109])

-- 组件 · 抗攻击服务时，用户不得为任何目的分离组件
def paragraph_32311 : Clause :=
  clause 32311 "4.10.iii" "71e2c299f2dbe949" [
    express .user .ban .provider [.«为任何目的分离组件»]
      { required := [.«抗攻击服务»] }] (sources := [29227, 32109])

-- 手册 · 云监控时，平台对应的效果为依产品手册供给
def paragraph_32442 : Clause :=
  clause 32442 "4.11.a)" "2b5864ff19a6007a" [
    express .provider .effect .user [.«依产品手册供给»] { required := [.«云监控»] },
    express .user .duty .provider [.«遵守手册条款规格»] { required := [.«云监控»] },
    express .provider .disclaimer .user [.«损失中断暂停等»]
      { required := [.«云监控», .«不依手册使用导致问题»] }]
    (needs := ["云监控手册"])

-- 通知 · 云监控且启用告警时，用户可配置主机云服务及自定义监控告警
def paragraph_32994 : Clause :=
  clause 32994 "4.11.b)" "b4bb88e6c62e5e52" [
    express .user .permission .provider [.«配置主机云服务及自定义监控告警»] { required := [.«云监控», .«启用告警»] },
    express .provider .duty .user [.«依配置邮件消息等告警»] { required := [.«云监控», .«启用告警», .«已配置告警规则»] },
    express .provider .permission .user [.«为按配置发告警收用披露所供电话邮件等»] { required := [.«云监控», .«启用告警»] },
    express .user .duty .provider [.«保证获第三人同意向平台提供并收用其信息»] { required := [.«云监控», .«提交第三人个资»] }]

-- 先决 · 分布式关系数据库时，用户应先订RDS
def paragraph_33974 : Clause :=
  clause 33974 "4.12.a)" "00350f1abba41fd6" [
    express .user .duty .provider [.«先订RDS»] { required := [.«分布式关系数据库»] }]

-- 期间 · 分布式关系数据库时，双方对应的效果为从认定订阅成功日起算不按收到口令日
def paragraph_34106 : Clause :=
  clause 34106 "4.12.b)" "8e6f5cdae58174b8" [
    express .parties .effect .provider [.«从认定订阅成功日起算不按收到口令日»] { required := [.«分布式关系数据库»] }]

-- 试用 · 分布式关系数据库时，双方对应的效果为产品限页面所述及相关技术网络且排除免费附试扩容等
def paragraph_34361 : Clause :=
  clause 34361 "4.12.c)" "8c5e918faf76a28c" [
    express .parties .effect .provider [.«产品限页面所述及相关技术网络且排除免费附试扩容等»] { required := [.«分布式关系数据库»] },
    express .provider .disclaimer .user [.«免费附试使用责任»] { required := [.«分布式关系数据库», .«使用附带免费试用»] }]

-- 保证 · 分布式关系数据库且免费试用时，用户对应的效果为无服务水平保证
def paragraph_34942 : Clause :=
  clause 34942 "4.12.d)" "97ec95cf3b8c702e" [
    express .user .effect .provider [.«无服务水平保证»]
      { required := [.«分布式关系数据库», .«免费试用»] }] (sources := [9933])

-- 设备 · 加密服务时，平台对应的效果为提供设备
def paragraph_35100 : Clause :=
  clause 35100 "4.13.a)" "be5e3a3d0d1ef380" [
    express .provider .effect .user [.«提供设备»] { required := [.«加密服务»] },
    express .user .duty .provider [.«管理维护设备»] { required := [.«加密服务»] },
    express .provider .disclaimer .user [.«遗失损坏设备后果»] { required := [.«加密服务», .«遗失损坏设备»] },
    express .provider .power .user [.«拒绝提供替换设备»] { required := [.«加密服务»] }]

-- 保管 · 加密服务时，用户应维护访问密钥口令完整保密
def paragraph_35460 : Clause :=
  clause 35460 "4.13.b)" "ab69de650276395c" [
    express .user .duty .provider [.«维护访问密钥口令完整保密»] { required := [.«加密服务»] },
    express .provider .disclaimer .user [.«数据丢失文件不可恢复等损害»] { required := [.«加密服务», .«保管未尽责致损»] }]

-- 备份 · 可能不做与不得做两读均无代备保证
def paragraph_35899 : Clause :=
  clause 35899 "4.13.c)" "acf5fa61fff7788e" [
    express .provider .possibility .user [.«不为用户备份文件»]
      { required := [.«加密服务»] } (reading := .backupPossible),
    express .provider .ban .user [.«为用户备份文件»]
      { required := [.«加密服务»] } (reading := .backupExcluded),
    express .user .duty .provider [.«独自负责备份配置»] { required := [.«加密服务»] }]

-- 日志 · 应用防火墙时，平台可能分析流量记录访问日志并影响应用运行
def paragraph_36073 : Clause :=
  clause 36073 "4.14.a)" "c0831a8e26cc1ac3" [
    express .provider .possibility .user [.«分析流量记录访问日志并影响应用运行»] { required := [.«应用防火墙»] },
    express .provider .disclaimer .user [.«运行受影响产生责任损害»] { required := [.«应用防火墙», .«应用运行受影响»] }]

-- 保证 · 应用防火墙时，平台声明免于承担扫描或检出全部问题威胁漏洞保证
def paragraph_36490 : Clause :=
  clause 36490 "4.14.b)" "b08868ea63c44555" [
    express .provider .disclaimer .user [.«扫描或检出全部问题威胁漏洞保证»] { required := [.«应用防火墙»] }]

-- 授权 · 分析型数据库时，用户可能可获准授权一至多名第三方部分或全部使用
def paragraph_36733 : Clause :=
  clause 36733 "@36733" "e4ff6df448eab927" [
    express .user .possibility .provider [.«可获准授权一至多名第三方部分或全部使用»] { required := [.«分析型数据库»] },
    express .user .effect .provider [.«视为本人行为»] { required := [.«分析型数据库», .«第三方基于授权操作»] },
    express .user .liability .provider [.«第三方使用所生费用等责任和损失»]
      { required := [.«分析型数据库», .«第三方依授权使用»] }]

-- 凭据 · 访问控制RAM时，用户可在会员账号下定义密码角色令牌等凭据、随时更改权限设置
def paragraph_37283 : Clause :=
  clause 37283 "4.16.a)" "fef9cbaaa8497736" [
    express .user .permission .provider [.«在会员账号下定义密码角色令牌等凭据», .«随时更改权限设置»]
      { required := [.«访问控制RAM»] },
    express .provider .power .user [.«更改安全及访问权限»] { required := [.«访问控制RAM», .«平台合理认定必要»] },
    express .provider .effort .user [.«商业合理尽快通知»] { required := [.«访问控制RAM», .«平台更改权限»] }]

-- 遵规 · 访问控制RAM时，用户应确保所建凭据符合网站条款政策规则
def paragraph_38019 : Clause :=
  clause 38019 "4.16.b)" "b816caf7875c0d7d" [
    express .user .duty .provider [.«确保所建凭据符合网站条款政策规则»]
      { required := [.«访问控制RAM»] }]
    (needs := ["网站条款政策规则"])

-- 归责 · 访问控制RAM时，用户承担的责任为所建凭据下的全部活动
def paragraph_38168 : Clause :=
  clause 38168 "4.16.c)" "c5c51fcdb74a1735" [
    express .user .liability .provider [.«所建凭据下的全部活动»] { required := [.«访问控制RAM»] }]

-- 保密 · 访问控制RAM时，用户应对所有自建凭据保密
def paragraph_38255 : Clause :=
  clause 38255 "4.16.d)" "4823a7e8132f9084" [
    express .user .duty .provider [.«对所有自建凭据保密»] { required := [.«访问控制RAM»] }]

-- 身份 · 访问控制RAM且使用第三方身份认证时，双方对应的效果为第三方身份认证者直接供给
def paragraph_38344 : Clause :=
  clause 38344 "4.16.e)" "108bb0222de73637" [
    express .parties .effect .provider [.«第三方身份认证者直接供给»] { required := [.«访问控制RAM», .«使用第三方身份认证»] },
    express .provider .disclaimer .user [.«第三方认证服务责任»] { required := [.«访问控制RAM», .«使用第三方身份认证»] },
    express .provider .power .user [.«因任何理由不通知更改或停止支持身份认证提供者»] { required := [.«访问控制RAM»] }]

-- 实例 · 自动伸缩且符合所设条件时，平台有权按用户设置增开或终止ECS实例
def paragraph_38759 : Clause :=
  clause 38759 "4.17.a)" "bbdc695be61f07b1" [
    express .provider .power .user [.«按用户设置增开或终止ECS实例»] { required := [.«自动伸缩», .«符合所设条件»] }]

-- 费用 · 自动伸缩，排除授权经销分销客户或终端用户时，用户应不论结果支付使用所生全部费用
def paragraph_38920 : Clause :=
  clause 38920 "4.17.b)" "f9b9e21e5e23fae5" [
    express .user .duty .provider [.«不论结果支付使用所生全部费用»]
      { required := [.«自动伸缩»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«配置后确保资金充足»]
      { required := [.«自动伸缩», .«已配置»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 推荐 · 个性化推荐引擎时，平台声明免于承担推荐适合或符合目的保证
def paragraph_39288 : Clause :=
  clause 39288 "@39288" "f66f61d3164f09ca" [
    express .provider .disclaimer .user [.«推荐适合或符合目的保证»] { required := [.«个性化推荐引擎»] }]

-- 配套 · EMapReduce时，用户对应的效果为同订ECS
def paragraph_39554 : Clause :=
  clause 39554 "4.19.a)" "65a75ea56064a74b" [
    express .user .effect .provider [.«同订ECS»] { required := [.«EMapReduce»] },
    express .user .duty .provider [.«另付ECS费用»]
      { required := [.«EMapReduce»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .permission .provider [.«选择另订OSS»] { required := [.«EMapReduce»] },
    express .user .duty .provider [.«另付OSS费用»]
      { required := [.«EMapReduce», .«另订OSS»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 付费 · EMapReduce，排除授权经销分销客户或终端用户时，用户应不论结果支付使用所生全部费用
def paragraph_39920 : Clause :=
  clause 39920 "4.19.b)" "bfebdc8671b6a2df" [
    express .user .duty .provider [.«不论结果支付使用所生全部费用»]
      { required := [.«EMapReduce»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 数据 · EMapReduce时，平台可收集计算作业处理器内存读写性能错误等信息
def paragraph_40107 : Clause :=
  clause 40107 "4.19.c)" "47c148973cee8d07" [
    express .provider .permission .user [.«收集计算作业处理器内存读写性能错误等信息»] { required := [.«EMapReduce»] }]

-- 中止 · EMapReduce且认定作业影响本项或其他产品组件性能时，平台有权暂停或终止计算任务
def paragraph_40420 : Clause :=
  clause 40420 "4.19.d)" "cd3bf24310263823" [
    express .provider .power .user [.«暂停或终止计算任务»]
      { required := [.«EMapReduce», .«认定作业影响本项或其他产品组件性能»] },
    express .user .liability .provider [.«计算任务状态与结果»] { required := [.«EMapReduce»] },
    express .provider .disclaimer .user [.«计算结果及数据不丢失损坏保证»] { required := [.«EMapReduce»] }]

-- 传输 · 数据传输服务时，用户应持续遵守适用的终端用户及主体同意与跨境等个资规范
def paragraph_40832 : Clause :=
  clause 40832 "@40832" "e83dfb3a46c84b38" [
    express .user .duty .provider [.«持续遵守适用的终端用户及主体同意与跨境等个资规范»] { required := [.«数据传输服务»] }]

-- 管理 · API网关时，用户可发布维护管理接口
def paragraph_41191 : Clause :=
  clause 41191 "4.21.a)" "c48a790adb774fd5" [
    express .user .permission .provider [.«发布维护管理接口»] { required := [.«API网关»] }]

-- 性能 · API网关时，平台声明免于承担用户接口性能可靠安全保证
def paragraph_41275 : Clause :=
  clause 41275 "4.21.b)" "5de125ceced598f3" [
    express .provider .disclaimer .user [.«用户接口性能可靠安全保证»] { required := [.«API网关»] },
    express .user .liability .provider [.«自有接口性能可靠性安全性»] { required := [.«API网关»] }]

-- 请求 · API网关时，用户对应的效果为受每组预设每秒请求限制
def paragraph_41397 : Clause :=
  clause 41397 "4.21.c)" "8797cff0b0da3930" [
    express .user .effect .provider [.«受每组预设每秒请求限制»] { required := [.«API网关»] },
    express .provider .effect .user [.«拒绝请求»] { required := [.«API网关», .«超过请求限额»] }]

-- 模板 · 资源编排时，用户可依模板创建资源、基于示例建模板
def paragraph_41671 : Clause :=
  clause 41671 "4.22.a)" "7e0f8db642be7634" [
    express .user .permission .provider [.«依模板创建资源», .«基于示例建模板»] { required := [.«资源编排»] },
    express .parties .effect .provider [.«示例按现状提供»] { required := [.«资源编排»] },
    express .user .liability .provider [.«示例模板使用风险»] { required := [.«资源编排», .«使用示例»] }]

-- 存储 · 资源编排且上传模板时，平台可存储所传模板及参数
def paragraph_42017 : Clause :=
  clause 42017 "4.22.b)" "e456e86e102df66a" [
    express .provider .permission .user [.«存储所传模板及参数»] { required := [.«资源编排», .«上传模板»] }]

-- 购费 · 资源编排时，用户对应的效果为确认购买模板所列资源
def paragraph_42131 : Clause :=
  clause 42131 "4.22.c)" "7cf21145e27d9a22" [
    express .user .effect .provider [.«确认购买模板所列资源»] { required := [.«资源编排»] },
    express .user .duty .provider [.«不论编排整体结果付所生全部资源费»]
      { required := [.«资源编排»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 使用 · MaxCompute时，用户应负责上传待处理数据
def paragraph_42446 : Clause :=
  clause 42446 "4.23.a)" "1b44006ff7361c06" [
    express .user .duty .provider [.«负责上传待处理数据»] { required := [.«MaxCompute»] },
    express .provider .disclaimer .user [.«因用户原因不能使用的责任»]
      { required := [.«MaxCompute», .«用户原因不能使用»] },
    express .user .duty .provider [.«不论结果支付使用所生全部费用»]
      { required := [.«MaxCompute»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 数据 · MaxCompute时，平台可收集计算作业处理器内存读写性能错误等信息
def paragraph_42868 : Clause :=
  clause 42868 "4.23.b)" "258d113696facb82" [
    express .provider .permission .user [.«收集计算作业处理器内存读写性能错误等信息»] { required := [.«MaxCompute»] }]

-- 先决 · DataIDE时，用户应先订MaxCompute
def paragraph_43207 : Clause :=
  clause 43207 "@43207" "16a3f0cf871ef3b3" [
    express .user .duty .provider [.«先订MaxCompute»] { required := [.«DataIDE»] },
    express .user .duty .provider [.«另付MaxCompute费用»]
      { required := [.«DataIDE»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 开通 · 视频直播时，用户应订购CDN和OSS
def paragraph_43465 : Clause :=
  clause 43465 "4.25.a)" "43d300b7f23cccba" [
    express .user .duty .provider [.«订购CDN和OSS»] { required := [.«视频直播»] },
    express .user .effect .provider [.«受不时设定流量和存储限制»] { required := [.«视频直播»] },
    express .provider .power .user [.«限制或暂停服务»]
      { required := [.«视频直播»],
        alternatives := [.«流量超过限制», .«存储超过限制»] }]

-- 合规 · 视频直播时，用户应独自确保各运营地守法及所需登记许可政府第三方同意
def paragraph_43880 : Clause :=
  clause 43880 "4.25.b)" "b59db782e116d6f2" [
    express .user .duty .provider [.«独自确保各运营地守法及所需登记许可政府第三方同意»] { required := [.«视频直播»] },
    express .user .ban .provider [.«侵犯或促成授权协助鼓励侵犯第三方知产隐私等»] { required := [.«视频直播»] },
    express .provider .power .user [.«终拒停供或删除相关内容»]
      { required := [.«视频直播»],
        alternatives := [.«认定违约», .«认定可能违约»] },
    express .provider .disclaimer .user [.«相应处置责任»]
      { required := [.«视频直播»],
        alternatives := [.«认定违约», .«认定可能违约»] },
    express .user .duty .provider [.«全额赔偿平台损失成本索赔诉讼等»] { required := [.«视频直播», .«违背上述义务致损»] }]

-- 说明 · 视频直播时，用户对应的效果为受说明页规格限制描述约束
def paragraph_45331 : Clause :=
  clause 45331 "4.25.c)" "718adfe64069b316" [
    express .user .effect .provider [.«受说明页规格限制描述约束»] { required := [.«视频直播»] },
    express .parties .priority .provider [.«本条款优先»]
      { required := [.«视频直播», .«产品条款与直播说明不一致»] }
      (takesPriority := ["直播说明条款"])]
    (needs := ["直播说明条款", "直播说明页"])

-- 共享 · 网站托管时，双方对应的效果为网站托管于一台以上服务器并共享资源
def paragraph_45768 : Clause :=
  clause 45768 "4.26.a)" "6256a54cf2d2e34c" [
    express .parties .effect .provider [.«网站托管于一台以上服务器并共享资源»] { required := [.«网站托管»] }]

-- 限制 · 下列各款禁止的托管用途
def paragraph_45999 : Clause :=
  clause 45999 "4.26.b)" "99a23a28897e566a" [] (reason := "下列各款禁止的托管用途")

-- 滥用 · 网站托管时，用户不得将服务或网站用于垃圾邮件网络滥用等违法欺诈行为
def paragraph_46090 : Clause :=
  clause 46090 "4.26.i" "fe2f1982cdd72d74" [
    express .user .ban .provider [.«将服务或网站用于垃圾邮件网络滥用等违法欺诈行为»]
      { required := [.«网站托管»] }] (sources := [45999])

-- 负荷 · 网站托管且平台酌情认定时，用户不得活动危及网络稳定或超出合理负荷
def paragraph_46401 : Clause :=
  clause 46401 "4.26.ii" "bec8a272d2b6d3d6" [
    express .user .ban .provider [.«活动危及网络稳定或超出合理负荷»]
      { required := [.«网站托管», .«平台酌情认定»] }] (sources := [45999])

-- 安全 · 网站托管时，用户不得入侵等安全侵害活动
def paragraph_46564 : Clause :=
  clause 46564 "4.26.iii" "25a9f4f1a93c84ad" [
    express .user .ban .provider [.«入侵等安全侵害活动»] { required := [.«网站托管»] }] (sources := [45999])

-- 网关 · 网站托管时，用户不得将网站用作匿名网关开放中继等
def paragraph_46631 : Clause :=
  clause 46631 "4.26.iv" "094815a8b1200601" [
    express .user .ban .provider [.«将网站用作匿名网关开放中继等»] { required := [.«网站托管»] }] (sources := [45999])

-- 内容 · 网站托管时，用户不得传播或传输可被视为冒犯恶意诽谤歧视欺诈等材料
def paragraph_46715 : Clause :=
  clause 46715 "4.26.v" "77a2fbe132f5f0c3" [
    express .user .ban .provider [.«传播或传输可被视为冒犯恶意诽谤歧视欺诈等材料»]
      { required := [.«网站托管»] }] (sources := [45999])

-- 递归 · 网站托管时，用户不得在平台服务器运行公共递归DNS
def paragraph_46869 : Clause :=
  clause 46869 "4.26.vi" "d0bd2fc74727a7c3" [
    express .user .ban .provider [.«在平台服务器运行公共递归DNS»]
      { required := [.«网站托管»] }] (sources := [45999])

-- 转租 · 网站托管时，用户不得转租转售托管等
def paragraph_46934 : Clause :=
  clause 46934 "4.26.vii" "71c9a1a7708bf9c2" [
    express .user .ban .provider [.«转租转售托管等»] { required := [.«网站托管»] }] (sources := [45999])

-- 文件 · 网站托管时，用户不得用作存储库或存文件工具
def paragraph_47014 : Clause :=
  clause 47014 "4.26.viii" "2e03fa9f6c9b08bf" [
    express .user .ban .provider [.«用作存储库或存文件工具»] { required := [.«网站托管»] }] (sources := [45999])

-- 构成 · 网站不得含有下列各项
def paragraph_47090 : Clause :=
  clause 47090 "4.26.c)" "53d0057d368b489a" [] (reason := "网站不得含有下列各项")

-- 图床 · 网站托管时，用户不得含允许匿名上传供外站显示的图床脚本
def paragraph_47155 : Clause :=
  clause 47155 "4.26(1)" "40d8e956cd278629" [
    express .user .ban .provider [.«含允许匿名上传供外站显示的图床脚本»]
      { required := [.«网站托管»] }] (sources := [47090])

-- 轮播 · 网站托管时，用户不得含向其他网站或设备展示的商业横幅轮播广告服务
def paragraph_47258 : Clause :=
  clause 47258 "4.26(2)" "7f5e6cb1a844e6bb" [
    express .user .ban .provider [.«含向其他网站或设备展示的商业横幅轮播广告服务»]
      { required := [.«网站托管»] }] (sources := [47090])

-- 镜像 · 网站托管时，用户不得含允许匿名上传供他人下载的存储镜像脚本
def paragraph_47366 : Clause :=
  clause 47366 "4.26(3)" "bc152de790b220d7" [
    express .user .ban .provider [.«含允许匿名上传供他人下载的存储镜像脚本»]
      { required := [.«网站托管»] }] (sources := [47090])

-- 音频 · 超过一或二路分别取界
def paragraph_47470 : Clause :=
  clause 47470 "4.26(4)" "f76a892f4ddef759" [
    express .user .ban .provider [.«含商业音频流»]
      { required := [.«网站托管», .«超过一路»] } (reading := .moreThanOneStream),
    express .user .ban .provider [.«含商业音频流»]
      { required := [.«网站托管», .«超过两路»] } (reading := .moreThanTwoStreams)] (sources := [47090])

-- 邮件 · 网站托管时，用户不得含允许自定收件地址的一键邮件脚本
def paragraph_47537 : Clause :=
  clause 47537 "4.26(5)" "bc44ddf74cb8ed2f" [
    express .user .ban .provider [.«含允许自定收件地址的一键邮件脚本»]
      { required := [.«网站托管»] }] (sources := [47090])

-- 短信 · 网站托管时，用户不得含匿名或批量短信网关
def paragraph_47632 : Clause :=
  clause 47632 "4.26(6)" "372d09a2079379ce" [
    express .user .ban .provider [.«含匿名或批量短信网关»] { required := [.«网站托管»] }] (sources := [47090])

-- 备份 · 网站托管时，用户不得含其他电脑或网站内容备份
def paragraph_47677 : Clause :=
  clause 47677 "4.26(7)" "dab0a0fcf1c045b3" [
    express .user .ban .provider [.«含其他电脑或网站内容备份»] { required := [.«网站托管»] }] (sources := [47090])

-- 跟踪 · 网站托管时，用户不得含比特流跟踪器
def paragraph_47736 : Clause :=
  clause 47736 "4.26(8)" "84ead9ddc7faf9fa" [
    express .user .ban .provider [.«含比特流跟踪器»] { required := [.«网站托管»] }] (sources := [47090])

-- 脚本 · 网站托管时，用户不得含有损服务器或网络性能的脚本
def paragraph_47763 : Clause :=
  clause 47763 "4.26(9)" "beaeae5eab1f1109" [
    express .user .ban .provider [.«含有损服务器或网络性能的脚本»] { required := [.«网站托管»] }] (sources := [47090])

-- 责任 · 下列适当措施全由用户负责
def paragraph_47847 : Clause :=
  clause 47847 "4.26(9).d)" "0427724f1411bbdb" [] (reason := "下列适当措施全由用户负责")

-- 维护 · 网站托管时，用户应负责提供更新上传维护网站服务器
def paragraph_47914 : Clause :=
  clause 47914 "4.26(1)@47914" "baa6fd7157cd0eb8" [
    express .user .duty .provider [.«负责提供更新上传维护网站服务器»]
      { required := [.«网站托管»] }] (sources := [47847])

-- 保护 · 网站托管时，用户应保护网站内容不受损失
def paragraph_47987 : Clause :=
  clause 47987 "4.26(2)@47987" "70381fe58846fa5f" [
    express .user .duty .provider [.«保护网站内容不受损失»] { required := [.«网站托管»] }] (sources := [47847])

-- 存档 · 网站托管时，用户应独立保留网站服务器内容档案和副本
def paragraph_48058 : Clause :=
  clause 48058 "4.26(3)@48058" "8828a46538132dff" [
    express .user .duty .provider [.«独立保留网站服务器内容档案和副本»]
      { required := [.«网站托管»] }] (sources := [47847])

-- 安全 · 网站托管时，用户应确保传存内容安全保密完整
def paragraph_48159 : Clause :=
  clause 48159 "4.26(4)@48159" "4300ff1d87dca22a" [
    express .user .duty .provider [.«确保传存内容安全保密完整»] { required := [.«网站托管»] }] (sources := [47847])

-- 限额 · 网站托管，流量影响基础设施或网站数影响基础设施或占用空间影响基础设施时，平台有权限制任一网站资源使用
def paragraph_48295 : Clause :=
  clause 48295 "4.26(4).e)" "d9048e0f01620a67" [
    express .provider .power .user [.«限制任一网站资源使用»]
      { required := [.«网站托管»],
        alternatives := [.«流量影响基础设施», .«网站数影响基础设施», .«占用空间影响基础设施»] }]

-- 处置 · 网站托管且违反上述限制时，平台有权限制移除或暂停服务
def paragraph_48617 : Clause :=
  clause 48617 "4.26(4).f)" "dbcdf8c071a556de" [
    express .provider .power .user [.«限制移除或暂停服务»] { required := [.«网站托管», .«违反上述限制»] }]

-- 域名 · DirectMail时，用户应限用合法持有且获平台批准域名、遵照要求配置
def paragraph_48764 : Clause :=
  clause 48764 "4.27.a)" "0bd5d62cd02e3921" [
    express .user .duty .provider [.«限用合法持有且获平台批准域名», .«遵照要求配置»] { required := [.«DirectMail»] },
    express .provider .power .user [.«暂停或终止服务»] { required := [.«DirectMail», .«更改域名配置后不再合规»] }]

-- 限制 · DirectMail时，平台可能限制域名地址邮件标签模板数量等
def paragraph_49292 : Clause :=
  clause 49292 "4.27.b)" "4b73f035e4f8457e" [
    express .provider .possibility .user [.«限制域名地址邮件标签模板数量等»] { required := [.«DirectMail»] }]

-- 过滤 · DirectMail时，平台可为防垃圾等有害邮件存储扫描邮件
def paragraph_49608 : Clause :=
  clause 49608 "4.27.c)" "9edbbe911a0cee1d" [
    express .provider .permission .user [.«为防垃圾等有害邮件存储扫描邮件»] { required := [.«DirectMail»] },
    express .provider .power .user [.«拒发邮件»] { required := [.«DirectMail», .«平台认为可能滥用或低质»] },
    express .user .duty .provider [.«遵守通知的合理身份及其他筛查要求»] { required := [.«DirectMail»] }]

-- 地址 · DirectMail时，用户承担的责任为发件回复和收件等地址有效性
def paragraph_50117 : Clause :=
  clause 50117 "4.27.d)" "7282d7a002f6442f" [
    express .user .liability .provider [.«发件回复和收件等地址有效性»] { required := [.«DirectMail»] }]

-- 角色 · DirectMail且用户指示发送时，双方对应的效果为依指令代发邮件并就相关收用披露充当数据中介
def paragraph_50295 : Clause :=
  clause 50295 "4.27.e)" "d120609e67c08193" [
    express .parties .effect .provider [.«依指令代发邮件并就相关收用披露充当数据中介»]
      { required := [.«DirectMail», .«用户指示发送»] }]

-- 遵法 · DirectMail时，用户应自费承担保护个资反垃圾邮件及同意形式内容收件人等合规
def paragraph_50807 : Clause :=
  clause 50807 "4.27.f)" "b86bc59692092ac0" [
    express .user .duty .provider [.«自费承担保护个资反垃圾邮件及同意形式内容收件人等合规»] { required := [.«DirectMail»] }]

-- 订阅 · DirectMail时，用户应限向已订阅者发送、每封正文载明退订途径及其他法定信息
def paragraph_51400 : Clause :=
  clause 51400 "4.27.g)" "6be6ed20d4fa219e" [
    express .user .duty .provider [.«限向已订阅者发送», .«每封正文载明退订途径及其他法定信息»]
      { required := [.«DirectMail»] }]

-- 投递 · DirectMail时，平台可能因接收服务器等失控原因阻止投递
def paragraph_51826 : Clause :=
  clause 51826 "4.27.h)" "a3c0ed33406af50a" [
    express .provider .possibility .user [.«因接收服务器等失控原因阻止投递»] { required := [.«DirectMail»] },
    express .user .duty .provider [.«不论阻止延迟拦截仍付费»]
      { required := [.«DirectMail»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«无效收件地址导致硬退信比例不超上限», .«维护账号及访问管理凭据完整保密»]
      { required := [.«DirectMail»] },
    express .user .liability .provider [.«源于账号代码密码全部损失后果»] { required := [.«DirectMail»] },
    express .provider .disclaimer .user [.«对应账号凭据损失»]
      { required := [.«DirectMail»] }] (sources := [2410])

-- 域名 · DNS时，用户应保证合法持有并有使用域名全部必要权利
def paragraph_52709 : Clause :=
  clause 52709 "4.28.a)" "312d8a5ed629de63" [
    express .user .duty .provider [.«保证合法持有并有使用域名全部必要权利»] { required := [.«DNS»] }]

-- 规格 · DNS时，用户应遵守技术文档
def paragraph_52872 : Clause :=
  clause 52872 "4.28.b)" "7e0759b8e033154f" [
    express .user .duty .provider [.«遵守技术文档»] { required := [.«DNS»] },
    express .user .effect .provider [.«接受变更次数地理解析防护每秒查询等限制»]
      { required := [.«DNS»] }]
    (needs := ["国际站技术文档"])

-- 处置 · DNS，超过所购防护查询额或可能造成过大负担或不利影响时，平台有权暂停或终止服务
def paragraph_53251 : Clause :=
  clause 53251 "4.28.c)" "c25e399ffa532bd8" [
    express .provider .power .user [.«暂停或终止服务»]
      { required := [.«DNS»],
        alternatives := [.«超过所购防护查询额», .«可能造成过大负担或不利影响»] }]

-- 转换 · DNS时，双方对应的效果为存在免费及收费服务
def paragraph_53569 : Clause :=
  clause 53569 "4.28.d)" "1da3148b4f2113c8" [
    express .parties .effect .provider [.«存在免费及收费服务»] { required := [.«DNS»] },
    express .provider .permission .user [.«代更新名称服务器信息»]
      { required := [.«DNS», .«平台注册域名», .«免费付费间切换»] },
    express .provider .possibility .user [.«更新失败»]
      { required := [.«DNS», .«平台注册域名», .«免费付费间切换», .«设有客户端更新限制»] }]

-- 配额 · 月度赠额与购买包分开。欠费针对公共DNS，暂停和清除都从欠费算
def paragraph_54082 : Clause :=
  clause 54082 "4.28.e)" "56a7a88d7c6f11f1" [
    express .provider .effect .user [.«每月给定量免费解析流量»]
      { required := [.«已购并开通公共DNS»],
        excluded := [.«公共DNS欠费», .«授权经销分销客户或终端用户»] },
    express .user .permission .provider [.«控制台查看每月免费额»] { required := [.«已购并开通公共DNS»] },
    express .provider .effect .user [.«对超月免部分收费»]
      { required := [.«已购并开通公共DNS», .«超月免额»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .user [.«停给免费额»]
      { required := [.«已购并开通公共DNS», .«公共DNS欠费»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .user [.«月末清空所余免费额»]
      { required := [.«已购并开通公共DNS», .«月末尚余免费流量»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .permission .provider [.«选择按量或包期»]
      { required := [.«已购并开通公共DNS»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«购买流量包»]
      { required := [.«已购并开通公共DNS», .«选择包期»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«有效期内用完流量包»]
      { required := [.«已购并开通公共DNS», .«已购流量包»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .user [.«到期清空流量包额度»]
      { required := [.«已购并开通公共DNS», .«流量包到期»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .user [.«暂停服务»]
      { required := [.«已购并开通公共DNS», .«公共DNS欠费», .«欠费满二十四小时»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .user [.«清空公共DNS全部业务数据»]
      { required := [.«已购并开通公共DNS», .«公共DNS欠费», .«欠费满三百六十小时»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 先决 · 使用前须完成下列四项
def paragraph_55289 : Clause :=
  clause 55289 "@55289" "3e7c2725e218cfed" [] (reason := "使用前须完成下列四项")

-- 申请 · 拟使用证书管理服务时，用户应提交平台和签发方认可形式的申请
def paragraph_55363 : Clause :=
  clause 55363 "4.29(1)" "2e17196d80c297e1" [
    express .user .duty .provider [.«提交平台和签发方认可形式的申请»]
      { required := [.«拟使用证书管理服务»] }] (sources := [55289])

-- 协议 · 拟使用证书管理服务且适用订阅协议时，用户应同意签发方订阅协议
def paragraph_55498 : Clause :=
  clause 55498 "4.29(2)" "f6f0b31873b538d4" [
    express .user .duty .provider [.«同意签发方订阅协议»]
      { required := [.«拟使用证书管理服务», .«适用订阅协议»] }] (sources := [55289])
    (needs := ["签发方订阅协议"])

-- 核验 · 拟使用证书管理服务时，用户应通过所提交资料核验
def paragraph_55591 : Clause :=
  clause 55591 "4.29(3)" "af39cb8cac08073f" [
    express .user .duty .provider [.«通过所提交资料核验»]
      { required := [.«拟使用证书管理服务»] }] (sources := [55289])

-- 补充 · 拟使用证书管理服务且收到补充信息请求时，用户应响应平台或签发方补充要求
def paragraph_55672 : Clause :=
  clause 55672 "4.29(4)" "0ac0e0ce347eb53e" [
    express .user .duty .provider [.«响应平台或签发方补充要求»]
      { required := [.«拟使用证书管理服务», .«收到补充信息请求»] }] (sources := [55289])

-- 付费 · EHPC，排除授权经销分销客户或终端用户时，用户应支付使用所生全部费用
def paragraph_55818 : Clause :=
  clause 55818 "4.30.a)" "948e2ce342d55e94" [
    express .user .duty .provider [.«支付使用所生全部费用»]
      { required := [.«EHPC»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .liability .provider [.«计算任务状态与结果»] { required := [.«EHPC»] },
    express .provider .disclaimer .user [.«计算结果及数据不丢失损坏保证»]
      { required := [.«EHPC»] }] (sources := [2410])

-- 数据 · EHPC时，平台可收集计算作业处理器内存读写性能错误等信息
def paragraph_56120 : Clause :=
  clause 56120 "4.30.b)" "f8acdeee4ae040d4" [
    express .provider .permission .user [.«收集计算作业处理器内存读写性能错误等信息»] { required := [.«EHPC»] }]

-- 中止 · EHPC且认定作业影响本项或其他产品组件性能时，平台有权暂停或终止计算任务
def paragraph_56431 : Clause :=
  clause 56431 "4.30.c)" "76782a3483dcb951" [
    express .provider .power .user [.«暂停或终止计算任务»] { required := [.«EHPC», .«认定作业影响本项或其他产品组件性能»] }]

-- 权利 · QuickBI时，用户应保证所传或共享数据权利齐全、遵守会员内容条款
def paragraph_56640 : Clause :=
  clause 56640 "4.31.a)" "32d82849b0fc66d5" [
    express .user .duty .provider [.«保证所传或共享数据权利齐全», .«遵守会员内容条款»] { required := [.«QuickBI»] },
    express .parties .effect .provider [.«上传共享数据为会员内容»]
      { required := [.«QuickBI»] }]
    (needs := ["国际站会员协议@ACU"])

-- 共享 · QuickBI且启用公开或共享区域功能且获分享时，第三方可自由使用保存复制分发展示传输共享数据
def paragraph_57046 : Clause :=
  clause 57046 "4.31.b)" "af9607a5f81c87dc" [
    express .external .permission .user [.«自由使用保存复制分发展示传输共享数据»]
      { required := [.«QuickBI», .«启用公开或共享区域功能», .«获分享»] }]

-- 第三方 · QuickBI时，用户可能可访问外部网站服务
def paragraph_57335 : Clause :=
  clause 57335 "4.31.c)" "32b6eccf74ad23bc" [
    express .user .possibility .provider [.«可访问外部网站服务»] { required := [.«QuickBI»] },
    express .provider .disclaimer .user [.«第三方服务网站材料责任»] { required := [.«QuickBI»] },
    express .user .liability .provider [.«与第三方往来全部责任»] { required := [.«QuickBI»] },
    express .user .possibility .provider [.«受另行条款约束»] { required := [.«QuickBI», .«使用第三方网站服务»] },
    express .user .duty .provider [.«保证上传共享第三方数据权利完整»]
      { required := [.«QuickBI»] }]
    (needs := ["第三方网站服务条款"])

-- 成果 · QuickBI时，双方对应的效果为保留会员内容权属前提下分析模型可视化工作簿等成果知识产权归平台
def paragraph_57832 : Clause :=
  clause 57832 "4.31.d)" "dddd46bf07f9fa7a" [
    express .parties .effect .provider [.«保留会员内容权属前提下分析模型可视化工作簿等成果知识产权归平台»]
      { required := [.«QuickBI»] }]

-- 风险 · QuickBI时，用户承担的责任为建模参数和成果使用全部责任风险
def paragraph_58112 : Clause :=
  clause 58112 "4.31.e)" "bdf49f5f38442eb2" [
    express .user .liability .provider [.«建模参数和成果使用全部责任风险»] { required := [.«QuickBI»] },
    express .provider .disclaimer .user [.«成果准确完整保证»] { required := [.«QuickBI»] }]

-- 保证 · 用户对以下两项作保证承诺
def paragraph_58574 : Clause :=
  clause 58574 "4.31.f)" "181dbba929a62555" [] (reason := "用户对以下两项作保证承诺")

-- 同意 · QuickBI时，用户应向第三方提供必要告知取得含平台收用处理披露存储所需同意
def paragraph_58629 : Clause :=
  clause 58629 "4.31.(a)" "e6d2e5ca10674afa" [
    express .user .duty .provider [.«向第三方提供必要告知取得含平台收用处理披露存储所需同意»]
      { required := [.«QuickBI»] }] (sources := [58574])

-- 法律 · QuickBI时，用户应依法收用传存共享数据
def paragraph_58848 : Clause :=
  clause 58848 "4.31.(b)" "0b3658af8b8b2753" [
    express .user .duty .provider [.«依法收用传存共享数据»] { required := [.«QuickBI»] }] (sources := [58574])

-- 处理 · QuickBI且所交含个资时，双方对应的效果为代表用户处理所交个资
def paragraph_58942 : Clause :=
  clause 58942 "4.31.g)" "1a0c0c7f723a4c6e" [
    express .parties .effect .provider [.«代表用户处理所交个资»] { required := [.«QuickBI», .«所交含个资»] },
    express .user .duty .provider [.«负责适用个资合规»] { required := [.«QuickBI», .«所交含个资»] }]

-- 使用 · QuickBI时，用户应仅限内部业务经营使用成果
def paragraph_59249 : Clause :=
  clause 59249 "4.31.h)" "1f07d749baa1e4fc" [
    express .user .duty .provider [.«仅限内部业务经营使用成果»] { required := [.«QuickBI»] }]

-- 存储 · 媒体处理MPS时，用户应订购OSS、独自负责存储备份转码文件
def paragraph_59400 : Clause :=
  clause 59400 "4.32.a)" "5b1622cf0119c658" [
    express .user .duty .provider [.«订购OSS», .«独自负责存储备份转码文件»] { required := [.«媒体处理MPS»] },
    express .provider .effect .user [.«不提供文件存储»] { required := [.«媒体处理MPS»] }]

-- 合规 · 媒体处理MPS时，用户应独自确保各运营地守法及所需登记许可政府第三方同意
def paragraph_59669 : Clause :=
  clause 59669 "4.32.b)" "588d77ba0cfb9618" [
    express .user .duty .provider [.«独自确保各运营地守法及所需登记许可政府第三方同意»] { required := [.«媒体处理MPS»] },
    express .user .ban .provider [.«侵犯或促成授权协助鼓励侵犯第三方知产隐私等»] { required := [.«媒体处理MPS»] }]

-- 后果 · 媒体处理MPS，认定违约或认定可能违约时，平台有权终拒停供或删除相关内容
def paragraph_60283 : Clause :=
  clause 60283 "4.32.c)" "3f27ccbca3cba727" [
    express .provider .power .user [.«终拒停供或删除相关内容»]
      { required := [.«媒体处理MPS»],
        alternatives := [.«认定违约», .«认定可能违约»] },
    express .provider .disclaimer .user [.«相应处置责任»]
      { required := [.«媒体处理MPS»],
        alternatives := [.«认定违约», .«认定可能违约»] },
    express .user .duty .provider [.«全额赔偿平台损失成本索赔诉讼等»] { required := [.«媒体处理MPS», .«违背上述义务致损»] }]

-- 防护 · 轻量应用服务器且已购或订阅时，平台对应的效果为随购订提供抗攻击服务
def paragraph_60977 : Clause :=
  clause 60977 "4.33.a)" "4b9eb46a4beeff63" [
    express .provider .effect .user [.«随购订提供抗攻击服务»] { required := [.«轻量应用服务器», .«已购或订阅»] },
    express .provider .disclaimer .user [.«完全兼容或无错保证»] { required := [.«轻量应用服务器»] },
    express .user .permission .provider [.«电话报告技术支持»]
      { required := [.«轻量应用服务器»],
        alternatives := [.«不兼容», .«软件故障»] }]

-- 微软 · 轻量应用服务器且已订阅时，用户可访问使用微软软件
def paragraph_61602 : Clause :=
  clause 61602 "4.33.b)" "2da22e079471477e" [
    express .user .permission .provider [.«访问使用微软软件»] { required := [.«轻量应用服务器», .«已订阅»] },
    express .parties .effect .provider [.«适用三点十五条»]
      { required := [.«轻量应用服务器», .«使用微软软件»] }] (sources := [11861])

-- 访问 · 轻量应用服务器时，平台声明免于承担所有地区均能访问所运行应用
def paragraph_61851 : Clause :=
  clause 61851 "4.33.c)" "06a88cd9dcdfb3f1" [
    express .provider .disclaimer .user [.«所有地区均能访问所运行应用»] { required := [.«轻量应用服务器»] },
    express .user .ban .provider [.«为违法或规避任一地区法律政策或直接间接协助他人而使用»] { required := [.«轻量应用服务器»] }]

-- 邮件 · 轻量应用服务器，排除平台事先书面批准时，用户不得用作邮件服务器或提供SMTP
def paragraph_62476 : Clause :=
  clause 62476 "4.33.d)" "2a73f42da5a0ffbd" [
    express .user .ban .provider [.«用作邮件服务器或提供SMTP»]
      { required := [.«轻量应用服务器»],
        excluded := [.«平台事先书面批准»] }]

-- 必需 · 轻量应用服务器时，平台可能包含另有通知条款的必需软件服务
def paragraph_62692 : Clause :=
  clause 62692 "e).i" "833afd4316bdcdb9" [
    express .provider .possibility .user [.«包含另有通知条款的必需软件服务»] { required := [.«轻量应用服务器»] },
    express .parties .effect .provider [.«版权归通知所列权利人»] { required := [.«轻量应用服务器», .«必需第三方软件或服务»] },
    express .parties .priority .provider [.«本条款优先»]
      { required := [.«轻量应用服务器», .«必需第三方软件或服务», .«条款冲突»] }
      (takesPriority := ["第三方条款"])]
    (needs := ["第三方条款", "第三方通知", "轻量应用服务器文档"])

-- 随附 · 轻量应用服务器时，平台可能随附便利软件
def paragraph_63202 : Clause :=
  clause 63202 "e).ii" "76a283642f4a156d" [
    express .provider .possibility .user [.«随附便利软件»] { required := [.«轻量应用服务器»] },
    express .parties .effect .provider [.«便利软件非产品组成亦非必需且受自有许可管理»]
      { required := [.«轻量应用服务器», .«另附便利软件»] },
    express .user .ban .provider [.«安装或使用便利软件»]
      { required := [.«轻量应用服务器», .«另附便利软件»],
        excluded := [.«同意遵守相应许可»] },
    express .provider .disclaimer .user [.«合法安全准确保证及所生损害»]
      { required := [.«轻量应用服务器», .«另附便利软件»] }]
    (needs := ["随附软件许可"])

-- 源码 · 轻量应用服务器时，双方对应的效果为本节不授经反编译逆向等访问使用源码权
def paragraph_63820 : Clause :=
  clause 63820 "e).iii" "382d218297e0a4ab" [
    express .parties .effect .provider [.«本节不授经反编译逆向等访问使用源码权»] { required := [.«轻量应用服务器»] }]

-- 开源 · 轻量应用服务器时，用户不得使本产品全部或部分可能受开源许可约束地使用部署
def paragraph_63979 : Clause :=
  clause 63979 "e).iv" "e5351bd2b99cb578" [
    express .user .ban .provider [.«使本产品全部或部分可能受开源许可约束地使用部署»] { required := [.«轻量应用服务器»] }]

-- 形式 · 轻量应用服务器且使用修改分发以公开分发源码为条件时，双方对应的效果为属列举的开源条件
def paragraph_64371 : Clause :=
  clause 64371 "e)(1)" "692492c1d7e1b69f" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«轻量应用服务器», .«使用修改分发以公开分发源码为条件»] }] (sources := [63979])

-- 派生 · 同段含派生许可及免费再分发两项
def paragraph_64421 : Clause :=
  clause 64421 "e)(2)" "ce8fbb88f187f2d0" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«轻量应用服务器»],
        alternatives := [.«使用修改分发以许可派生作品为条件», .«使用修改分发以可免费再分发为条件»] }] (sources := [63979])

-- 镜像 · 轻量应用服务器时，用户可使用独立第三方镜像
def paragraph_64516 : Clause :=
  clause 64516 "e)(2).v" "15cee46f3e60a9b1" [
    express .user .permission .provider [.«使用独立第三方镜像»] { required := [.«轻量应用服务器»] },
    express .parties .effect .provider [.«第三方镜像不属于平台服务»] { required := [.«轻量应用服务器»] },
    express .user .liability .provider [.«全部风险»] { required := [.«轻量应用服务器», .«使用部署第三方镜像»] },
    express .user .duty .provider [.«遵守第四点一条镜像要求»]
      { required := [.«轻量应用服务器», .«使用部署第三方镜像»] }] (sources := [17864, 21893])

-- 向量 · 图像搜索时，平台对应的效果为为代筛选展示近似图片创建查询图片及图库向量模板
def paragraph_65010 : Clause :=
  clause 65010 "4.34.a)" "6cb3beebd0292f5d" [
    express .provider .effect .user [.«为代筛选展示近似图片创建查询图片及图库向量模板»] { required := [.«图像搜索»] }]

-- 模型 · 图像搜索时，平台可处理模板创建匿名模型并改进查询算法
def paragraph_65313 : Clause :=
  clause 65313 "4.34.b)" "3a298ce807358f05" [
    express .provider .permission .user [.«处理模板创建匿名模型并改进查询算法»] { required := [.«图像搜索»] },
    express .user .duty .provider [.«保证用于匿名建模的个资处理不悖用户或创作者所定目的»] { required := [.«图像搜索»] }]

-- 范围 · 包括托管、抗攻击及防火墙托管、事件响应和评估
def paragraph_65796 : Clause :=
  clause 65796 "4.35.a)" "95711851185740d8" [
    express .parties .effect .provider [.«仅覆盖各自服务说明所列系统»]
      { required := [.«托管等安全服务»] }]
    (needs := ["相应安全服务说明"])

-- 资料 · 托管等安全服务时，用户可能需提供子账号或第三方环境所需账号详情
def paragraph_66298 : Clause :=
  clause 66298 "b).i" "121b86263ff92634" [
    express .user .possibility .provider [.«需提供子账号或第三方环境所需账号详情»] { required := [.«托管等安全服务»] },
    express .provider .effect .user [.«为履行安全服务登录所给账号或服务器»] { required := [.«托管等安全服务», .«已提供账号详情»] },
    express .provider .permission .user [.«为提供约定服务使用存储账号资料»] { required := [.«托管等安全服务»] },
    express .user .duty .provider [.«保证有权代表全部可及账号系统数据授予同意和访问权»] { required := [.«托管等安全服务»] },
    express .user .duty .group [.«赔偿平台及关联方损失责任及合理律师费»] { required := [.«托管等安全服务», .«违反本项致损»] }]

-- 代理 · 托管等安全服务且仅为取得账号详情实施本安全服务时，平台可以用户名义访问第三方并取得必要资料使用账号服务器及转委托再委托
def paragraph_67905 : Clause :=
  clause 67905 "b).ii" "c46c9643342d084c" [
    express .provider .permission .user [.«以用户名义访问第三方并取得必要资料使用账号服务器及转委托再委托»]
      { required := [.«托管等安全服务», .«仅为取得账号详情实施本安全服务»] }]

-- 身份 · 托管等安全服务且访问使用用户子账号或服务器时，双方对应的效果为平台仅代理用户
def paragraph_68613 : Clause :=
  clause 68613 "b).iii" "5e1d3f7ce51c35c9" [
    express .parties .effect .provider [.«平台仅代理用户»] { required := [.«托管等安全服务», .«访问使用用户子账号或服务器»] },
    express .external .permission .user [.«信赖上述授权委托»] { required := [.«托管等安全服务»] },
    express .user .duty .provider [.«遵守第三方系统服务器使用条款并保证提供服务不违反»]
      { required := [.«托管等安全服务», .«使用相关第三方供应商»] }] (sources := [67905])
    (needs := ["系统服务器提供者条款"])

-- 依赖 · 托管等安全服务时，双方对应的效果为服务依用户资料准确及时履责决定审批
def paragraph_69330 : Clause :=
  clause 69330 "c).i" "b2234ad754794dde" [
    express .parties .effect .provider [.«服务依用户资料准确及时履责决定审批»] { required := [.«托管等安全服务»] }]

-- 材料 · 托管等安全服务且用户或其控制聘用第三方未交所需资料导致失败时，平台声明免于承担对应履行失败责任
def paragraph_69812 : Clause :=
  clause 69812 "c)(1)" "9ee8ffdd003acfdf" [
    express .provider .disclaimer .user [.«对应履行失败责任»]
      { required := [.«托管等安全服务», .«用户或其控制聘用第三方未交所需资料导致失败»] }] (sources := [69330])

-- 履责 · 托管等安全服务且用户未及时准确履责导致失败时，平台声明免于承担对应履行失败责任
def paragraph_70062 : Clause :=
  clause 70062 "c)(2)" "93f3032eae08c4b5" [
    express .provider .disclaimer .user [.«对应履行失败责任»]
      { required := [.«托管等安全服务», .«用户未及时准确履责导致失败»] }] (sources := [69330])

-- 授权 · 托管等安全服务且用户未取得同意批准访问导致失败时，平台声明免于承担对应履行失败责任
def paragraph_70172 : Clause :=
  clause 70172 "c)(3)" "5c9c1a97bfc5e5a7" [
    express .provider .disclaimer .user [.«对应履行失败责任»]
      { required := [.«托管等安全服务», .«用户未取得同意批准访问导致失败»] }] (sources := [69330])

-- 许可 · 托管等安全服务且有第三方授权需要时，用户应取得必要第三方包括机房及托管方同意授权
def paragraph_70261 : Clause :=
  clause 70261 "c)(3).ii" "9187b8eaf84425a2" [
    express .user .duty .provider [.«取得必要第三方包括机房及托管方同意授权»]
      { required := [.«托管等安全服务», .«有第三方授权需要»] },
    express .provider .noDuty .user [.«与第三方签协议»] { required := [.«托管等安全服务»] }]

-- 环境 · 托管等安全服务时，用户应提供所需信息及物理逻辑访问、按要求配置并提供约定连接条件
def paragraph_70603 : Clause :=
  clause 70603 "c)(3).iii" "94d7d35609a619bc" [
    express .user .duty .provider [.«提供所需信息及物理逻辑访问», .«按要求配置并提供约定连接条件»]
      { required := [.«托管等安全服务»] },
    express .user .duty .provider [.«升级安全软件并确保安装供应方推荐更新»] { required := [.«托管等安全服务», .«适用更新要求»] }]

-- 事前 · 托管等安全服务且订阅前环境已受损时，双方对应的效果为不能替代事件响应委托
def paragraph_71353 : Clause :=
  clause 71353 "c)(3).iv" "01303cca8550ea4b" [
    express .parties .effect .provider [.«不能替代事件响应委托»] { required := [.«托管等安全服务», .«订阅前环境已受损»] }]

-- 报告 · 托管等安全服务且出现相关安全问题时，用户应立即向平台报告相关问题
def paragraph_71589 : Clause :=
  clause 71589 "c)(3).v" "6e0617ebbdf1865e" [
    express .user .duty .provider [.«立即向平台报告相关问题»] { required := [.«托管等安全服务», .«出现相关安全问题»] },
    express .user .duty .provider [.«独自履行适用的监管报告客户通知等义务»] { required := [.«托管等安全服务»] }]

-- 排除 · 托管等安全服务且有排除区域时，用户应通知不需管理监控的网段
def paragraph_72075 : Clause :=
  clause 72075 "c)(3).vi" "3afcf1c273cb330d" [
    express .user .duty .provider [.«通知不需管理监控的网段»] { required := [.«托管等安全服务», .«有排除区域»] },
    express .user .duty .provider [.«提供具体范围»] { required := [.«托管等安全服务», .«有排除区域», .«可提供细节»] }]

-- 告警 · 托管等安全服务且平台或第三方报告受损时，用户尽力合理调查处理已通报受损问题
def paragraph_72370 : Clause :=
  clause 72370 "c)(3).vii" "03698e1c77a51a9c" [
    express .user .effort .provider [.«合理调查处理已通报受损问题»] { required := [.«托管等安全服务», .«平台或第三方报告受损»] },
    express .provider .power .user [.«抑制相关系统告警»]
      { required := [.«托管等安全服务», .«已知系统受损»],
        excluded := [.«已修复»] }]

-- 范围 · 末尾妨碍监控条件仅限定误配或限定整列两读
def paragraph_72699 : Clause :=
  clause 72699 "d).i" "81fe6477c06cf8ad" [
    express .parties .priority .provider [.«免责条优先»]
      { required := [.«托管等安全服务», .«存在相反条款»] }
      (takesPriority := ["产品条款中相反规定"]),
    express .provider .noDuty .user [.«对应系统提供安全服务»]
      { required := [.«托管等安全服务»],
        alternatives := [.«未覆盖», .«不再或当前不支持», .«未更新», .«未安装部署», .«错配或误部署妨碍监控»] } (reading := .obstructionLast),
    express .provider .noDuty .user [.«对应系统提供安全服务»]
      { required := [.«托管等安全服务», .«妨碍监控»],
        alternatives := [.«未覆盖», .«不再或当前不支持», .«未更新», .«未安装部署», .«错配或误部署»] } (reading := .obstructionAll),
    express .provider .power .user [.«为履约控制部分功能»] { required := [.«托管等安全服务»] },
    express .user .possibility .provider [.«不能独立使用相关功能»]
      { required := [.«托管等安全服务», .«订阅期间», .«平台控制部分功能»] }]
    (needs := ["产品条款中相反规定"])

-- 范围 · 托管等安全服务时，用户承担的责任为性能可用及数据损坏丢失等固有风险
def paragraph_73829 : Clause :=
  clause 73829 "d).ii" "4ee375a65191155f" [
    express .user .liability .provider [.«性能可用及数据损坏丢失等固有风险»] { required := [.«托管等安全服务»] },
    express .provider .duty .user [.«限用户同意授权内仅作识别防护目的评估»] { required := [.«托管等安全服务», .«实施相关安全测试»] }]

-- 保证 · 托管等安全服务时，平台对应的效果为按现状提供
def paragraph_74623 : Clause :=
  clause 74623 "d).iii" "d26bab9592a759a1" [
    express .provider .effect .user [.«按现状提供»] { required := [.«托管等安全服务»] },
    express .provider .disclaimer .user [.«一切保证含准确符合标准及发现处理全部威胁»] { required := [.«托管等安全服务»] },
    express .provider .effect .user [.«无法处理尚未公开修复的所指新威胁»] { required := [.«托管等安全服务»] }]

-- 风险 · 托管等安全服务时，平台声明免于承担服务器系统数据安全保证
def paragraph_75579 : Clause :=
  clause 75579 "d).iv" "70ba6f4c5d222b95" [
    express .provider .disclaimer .user [.«服务器系统数据安全保证»] { required := [.«托管等安全服务»] },
    express .provider .possibility .user [.«部分功能不可用»] { required := [.«托管等安全服务», .«受环境或配置能力限制»] },
    express .provider .disclaimer .user [.«无法配置引起的相关事件责任»]
      { required := [.«托管等安全服务», .«因无法配置发生事故»] }]

-- 转供 · 托管等安全服务时，平台可能含第三方软硬件服务
def paragraph_76164 : Clause :=
  clause 76164 "d).v" "3cfcb55de3b9704d" [
    express .provider .possibility .user [.«含第三方软硬件服务»] { required := [.«托管等安全服务»] },
    express .parties .effect .provider [.«转供受另行通知或集成点击确认的供应商终端条款调整»]
      { required := [.«托管等安全服务», .«第三方转供»] },
    express .provider .disclaimer .user [.«所转供产品服务责任»]
      { required := [.«托管等安全服务», .«第三方转供», .«法律允许»] },
    express .user .duty .external [.«就终端条款事项直接向供应商求偿»]
      { required := [.«托管等安全服务», .«第三方转供», .«法律允许», .«寻求救济»] }]
    (needs := ["供应商终端条款"])

-- 删除 · 托管等安全服务时，平台可能删除获准访问的本方或第三方服务器上未指定删除的文件数据
def paragraph_76852 : Clause :=
  clause 76852 "d).vi" "3de5b2e94f09c7d9" [
    express .provider .possibility .user [.«删除获准访问的本方或第三方服务器上未指定删除的文件数据»]
      { required := [.«托管等安全服务»] },
    express .user .duty .provider [.«始终为上述服务器全部数据做好冗余或备份»] { required := [.«托管等安全服务»] }]

-- 免责 · 托管等安全服务且法律允许时，平台声明免于承担使用安全服务所涉责任损失
def paragraph_77261 : Clause :=
  clause 77261 "d).vii" "bb4e5b987648602c" [
    express .provider .disclaimer .user [.«使用安全服务所涉责任损失»] { required := [.«托管等安全服务», .«法律允许»] }]

-- 授权 · 内容审核时，用户应声明已向终端用户告知并取得处理会员内容的必要同意
def paragraph_77491 : Clause :=
  clause 77491 "4.36.a)" "0b5578a889ccfda4" [
    express .user .duty .provider [.«声明已向终端用户告知并取得处理会员内容的必要同意»] { required := [.«内容审核»] }]

-- 风险 · 内容审核时，平台对应的效果为按现状提供
def paragraph_77753 : Clause :=
  clause 77753 "4.36.b)" "97c476f1bc130af4" [
    express .provider .effect .user [.«按现状提供»] { required := [.«内容审核»] },
    express .provider .disclaimer .user [.«一切保证»] { required := [.«内容审核»] },
    express .user .liability .provider [.«独担使用结果»] { required := [.«内容审核»] }]

-- 拨发 · 短信或语音且指示发送短信或拨打语音时，用户应自费独自遵守适用个资法并核对禁呼登记取得必要同意
def paragraph_78029 : Clause :=
  clause 78029 "4.37.a)" "4156e9f235cf5731" [
    express .user .duty .provider [.«自费独自遵守适用个资法并核对禁呼登记取得必要同意»]
      { required := [.«短信或语音», .«指示发送短信或拨打语音»] },
    express .user .ban .provider [.«发送短信或拨打语音»]
      { required := [.«短信或语音», .«指示发送短信或拨打语音»],
        alternatives := [.«未作必要登记核对», .«未获必要同意»] }]

-- 身份 · 后句双重否定保留字面歧义，情境读以单一发送人要求理解
def paragraph_78925 : Clause :=
  clause 78925 "4.37.b)" "b4c41a5382f7a223" [
    express .user .duty .provider [.«仅标本人为发送或呼叫方»] { required := [.«短信或语音», .«本人为发送或呼叫方»] },
    express .user .ban .provider [.«隐匿来电身份»] { required := [.«短信或语音», .«本人为发送或呼叫方», .«语音呼叫»] },
    express .user .ban .provider [.«暗示平台共同发送或误导»]
      { required := [.«短信或语音»] } (reading := .senderContext),
    express .user .effect .provider [.«后句双否定无法单独确立排除误导»]
      { required := [.«短信或语音»] } (reading := .senderLiteral)]

-- 内容 · 拒发或准许拨打的否定范围分读
def paragraph_79528 : Clause :=
  clause 79528 "4.37.c)" "585370fdf33e5b6b" [
    express .provider .permission .user [.«为阻止有害内容存扫短信录制通话»] { required := [.«短信或语音»] },
    express .provider .power .user [.«拒发短信»] { required := [.«短信或语音», .«平台认为可能滥用或低质»] },
    express .provider .power .user [.«拒绝语音呼叫»]
      { required := [.«短信或语音», .«平台认为可能滥用或低质»] } (reading := .voiceRefuseBoth),
    express .provider .power .user [.«准许语音呼叫»]
      { required := [.«短信或语音», .«平台认为可能滥用或低质»] } (reading := .voicePermit)]

-- 处置 · 短信或语音且违反四点三十七时，平台有权暂停或终止短信语音服务
def paragraph_79941 : Clause :=
  clause 79941 "4.37.d)" "b5ab91b53b33e352" [
    express .provider .power .user [.«暂停或终止短信语音服务»] { required := [.«短信或语音», .«违反四点三十七»] },
    express .user .duty .group [.«赔偿平台关联方相关损失责任及合理律师费»] { required := [.«短信或语音», .«违反四点三十七致损»] }]

-- 地区 · 带发送者ID发往新加坡号码时，用户应确保符合登记机构及主管机构现行要求
def paragraph_80443 : Clause :=
  clause 80443 "e).i@80443" "840115026d057e62" [
    express .user .duty .provider [.«确保符合登记机构及主管机构现行要求»]
      { required := [.«带发送者ID发往新加坡号码»] }]
    (needs := ["新加坡发送人标识要求"])

-- 未达 · 带发送者ID发往新加坡号码，标识被列黑名单或前手未经认证或授权或不符现行要求时，平台无须发送标识短信
def paragraph_80929 : Clause :=
  clause 80929 "e).ii@80929" "f883b4a260f8cba7" [
    express .provider .noDuty .user [.«发送标识短信»]
      { required := [.«带发送者ID发往新加坡号码»],
        alternatives := [.«标识被列黑名单», .«前手未经认证或授权», .«不符现行要求»] },
    express .provider .disclaimer .user [.«未发送责任»]
      { required := [.«带发送者ID发往新加坡号码»],
        alternatives := [.«标识被列黑名单», .«前手未经认证或授权», .«不符现行要求»] }]

-- 保证 · 带发送者ID发往新加坡号码时，用户应独自确保满足条件含维持登记并授权相关服务商
def paragraph_81259 : Clause :=
  clause 81259 "e).iii@81259" "376213e8dc67d55b" [
    express .user .duty .provider [.«独自确保满足条件含维持登记并授权相关服务商»] { required := [.«带发送者ID发往新加坡号码»] }]

-- 条件 · 以下为必要条件且未承诺发出
def paragraph_81563 : Clause :=
  clause 81563 "e).iv@81563" "185e046c126cab53" [
    express .parties .effect .provider [.«具备所列处理条件»]
      { required := [.«带发送者ID发往新加坡号码», .«标识已登记»],
        alternatives := [.«同一登记组织», .«符合要求的第三方代表»] }]

-- 登记 · 带发送者ID发往新加坡号码且标识已登记时，双方对应的效果为为白名单标识
def paragraph_81681 : Clause :=
  clause 81681 "e).(i)" "feaeffcf2f6b41fa" [
    express .parties .effect .provider [.«为白名单标识»]
      { required := [.«带发送者ID发往新加坡号码», .«标识已登记»] }] (sources := [81563])

-- 主体 · 带发送者ID发往新加坡号码且同一登记组织时，双方对应的效果为满足发送主体条件
def paragraph_81786 : Clause :=
  clause 81786 "e).(ii)" "379e0293ce4bf32e" [
    express .parties .effect .provider [.«满足发送主体条件»]
      { required := [.«带发送者ID发往新加坡号码», .«同一登记组织»] }] (sources := [81563])

-- 代表 · 带发送者ID发往新加坡号码且登记组织的第三方代表，未用其他短信聚合商或已确认仅用参与登记的持牌者时，双方对应的效果为符合要求的第三方代表
def paragraph_81873 : Clause :=
  clause 81873 "e).(iii)" "7e3ad6c5dfddb5f5" [
    express .parties .effect .provider [.«符合要求的第三方代表»]
      { required := [.«带发送者ID发往新加坡号码», .«登记组织的第三方代表»],
        alternatives := [.«未用其他短信聚合商», .«已确认仅用参与登记的持牌者»] }] (sources := [81563])

-- 内容 · 带发送者ID发往新加坡号码时，用户应保证为合法权利登记使用人或获其充分授权、保证内容合法符合准则且不涉犯罪诈骗
def paragraph_82248 : Clause :=
  clause 82248 "e).v" "c9118e443f7ff75f" [
    express .user .duty .provider [.«保证为合法权利登记使用人或获其充分授权», .«保证内容合法符合准则且不涉犯罪诈骗»]
      { required := [.«带发送者ID发往新加坡号码»] }]

-- 处置 · 带发送者ID发往新加坡号码，怀疑或认为冒用白名单标识或怀疑或认为恶意使用时，平台有权暂停或终止短信服务或账号
def paragraph_82788 : Clause :=
  clause 82788 "e).vi" "7311089cfeda76d3" [
    express .provider .power .user [.«暂停或终止短信服务或账号»]
      { required := [.«带发送者ID发往新加坡号码»],
        alternatives := [.«怀疑或认为冒用白名单标识», .«怀疑或认为恶意使用»] }]

-- 赔偿 · 带发送者ID发往新加坡号码且用户发送或经由用户发送违规标识短信致损时，用户应赔偿平台关联方相关损失责任及合理律师费
def paragraph_83089 : Clause :=
  clause 83089 "e).vii" "4a722cd08a4ffe56" [
    express .user .duty .group [.«赔偿平台关联方相关损失责任及合理律师费»]
      { required := [.«带发送者ID发往新加坡号码», .«用户发送或经由用户发送违规标识短信致损»] }]

-- 申请 · 申请语音服务号码时，双方对应的效果为平台仅协助不直接售号供电信服务
def paragraph_83536 : Clause :=
  clause 83536 "@83536" "06b414ea6597ba88" [
    express .parties .effect .provider [.«平台仅协助不直接售号供电信服务»] { required := [.«申请语音服务号码»] },
    express .external .effect .user [.«当地运营商直接审理分配号码及提供服务»] { required := [.«申请语音服务号码»] }]

-- 资料 · 申请语音服务号码时，平台可代运营商收集页面所示必要资料
def paragraph_84124 : Clause :=
  clause 84124 "@84124" "9e4306a756a329ec" [
    express .provider .permission .user [.«代运营商收集页面所示必要资料»] { required := [.«申请语音服务号码»] },
    express .provider .duty .user [.«删除所收资料»] { required := [.«申请语音服务号码», .«已向当地运营商披露»] },
    express .external .effect .user [.«不处理申请»]
      { required := [.«申请语音服务号码», .«拒供必需信息»] }]
    (needs := ["产品申请页"])

-- 地区 · 短信或语音时，双方对应的效果为依收发所在地涉及会员内容及相关数据多次传输
def paragraph_84606 : Clause :=
  clause 84606 "@84606" "3b30429c1faa8ef1" [
    express .parties .effect .provider [.«依收发所在地涉及会员内容及相关数据多次传输»] { required := [.«短信或语音»] }]

-- 短信 · 区域表左栏对应短信服务
def paragraph_84903 : Clause :=
  clause 84903 "@84903" "378813135eeb9c32" [] (sources := [84606]) (reason := "区域表左栏对应短信服务")

-- 呼叫 · 区域表右栏对应语音服务
def paragraph_84939 : Clause :=
  clause 84939 "@84939" "93eb07a5c864ecad" [] (sources := [84606]) (reason := "区域表右栏对应语音服务")

-- 来源 · 短信常见出发或经由地有荷兰比利时美国英国印尼及中国香港
def paragraph_84967 : Clause :=
  clause 84967 "@84967" "c57dd541230c50c7" [] (sources := [84606, 84903]) (reason := "短信常见出发或经由地有荷兰比利时美国英国印尼及中国香港")

-- 目的 · 短信常见目的地有印尼中国香港马来西亚菲律宾巴西印度泰国新加坡越南韩国
def paragraph_85043 : Clause :=
  clause 85043 "@85043" "4e1dea6e78d15b07" [] (sources := [84606, 84903]) (reason := "短信常见目的地有印尼中国香港马来西亚菲律宾巴西印度泰国新加坡越南韩国")

-- 来源 · 语音常见出发或经由地有中国香港及新加坡
def paragraph_85162 : Clause :=
  clause 85162 "@85162" "9303636a841f4b57" [] (sources := [84606, 84939]) (reason := "语音常见出发或经由地有中国香港及新加坡")

-- 目的 · 语音目的地例含法国阿尔巴尼亚越南德国美国摩洛哥冰岛肯尼亚毛里求斯法罗群岛摩纳哥赞比亚格陵兰坦桑尼亚塞舌尔
def paragraph_85208 : Clause :=
  clause 85208 "@85208" "0acaf0613be995a5" [] (sources := [84606, 84939]) (reason := "语音目的地例含法国阿尔巴尼亚越南德国美国摩洛哥冰岛肯尼亚毛里求斯法罗群岛摩纳哥赞比亚格陵兰坦桑尼亚塞舌尔")

-- 手册 · 物联网平台时，平台对应的效果为依产品手册供给
def paragraph_85397 : Clause :=
  clause 85397 "@85397" "3e590f1fe21d89d9" [
    express .provider .effect .user [.«依产品手册供给»] { required := [.«物联网平台»] },
    express .user .duty .provider [.«遵守手册条款规格»] { required := [.«物联网平台»] },
    express .provider .disclaimer .user [.«损失中断暂停等»] { required := [.«物联网平台», .«不依手册使用导致问题»] },
    express .user .duty .group [.«赔偿平台及关联方全部损失费用请求诉讼»]
      { required := [.«物联网平台», .«违反上述义务致损»] }]
    (needs := ["物联网平台手册"])

-- 流量 · ESA，排除授权经销分销客户或终端用户时，平台对应的效果为开通起按实际流量计量
def paragraph_86256 : Clause :=
  clause 86256 "4.39.a)" "fdec8278dcb43b4b" [
    express .provider .effect .user [.«开通起按实际流量计量»]
      { required := [.«ESA»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .advice .provider [.«查平台费用及支付更新»]
      { required := [.«ESA»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])
    (needs := ["平台费用和支付方案"])

-- 余额 · ESA且需继续服务，排除授权经销分销客户或终端用户时，用户应保持余额充足
def paragraph_86478 : Clause :=
  clause 86478 "4.39.b)" "1e3c407addd669b1" [
    express .user .duty .provider [.«保持余额充足»]
      { required := [.«ESA», .«需继续服务»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 国内 · ESA且拟订中国境内资源时，用户应独自依法完成所需登记、使用订购前核查登记状态
def paragraph_86593 : Clause :=
  clause 86593 "4.39.c)" "d03d94d6bad18add" [
    express .user .duty .provider [.«独自依法完成所需登记», .«使用订购前核查登记状态»]
      { required := [.«ESA», .«拟订中国境内资源»] },
    express .provider .power .user [.«随时拒供或停止使用订购»]
      { required := [.«ESA», .«拟订中国境内资源», .«未按要求登记»] },
    express .provider .disclaimer .user [.«相应拒供或停止责任»]
      { required := [.«ESA», .«拟订中国境内资源», .«未按要求登记»] }]

-- 说明 · ESA时，用户对应的效果为受说明页规格限制描述约束
def paragraph_87239 : Clause :=
  clause 87239 "4.39.d)" "0e6dc5bfdab0b486" [
    express .user .effect .provider [.«受说明页规格限制描述约束»] { required := [.«ESA»] },
    express .parties .priority .provider [.«本条款优先»]
      { required := [.«ESA», .«产品条款与ESA说明不一致»] }
      (takesPriority := ["ESA说明条款"])]
    (needs := ["ESA说明条款", "ESA说明页"])

-- 上限 · ESA时，用户对应的效果为受预设流量限制
def paragraph_87584 : Clause :=
  clause 87584 "4.39.e)" "fd36c518b10eccba" [
    express .user .effect .provider [.«受预设流量限制»] { required := [.«ESA»] },
    express .provider .power .user [.«限制或暂停服务»] { required := [.«ESA», .«流量超过限制»] }]

-- 检查 · 网站威胁检查时，用户可能可获网站资产风险检查
def paragraph_87896 : Clause :=
  clause 87896 "4.40.a)" "ade65a25433f74e0" [
    express .user .possibility .provider [.«可获网站资产风险检查»] { required := [.«网站威胁检查»] },
    express .provider .disclaimer .user [.«查明检测处理全部资产问题威胁保证»] { required := [.«网站威胁检查»] }]

-- 删除 · 网站威胁检查时，平台可能删除本方服务器上未指定删除的文件数据
def paragraph_88265 : Clause :=
  clause 88265 "4.40.b)" "03fdf2ab765680f6" [
    express .provider .possibility .user [.«删除本方服务器上未指定删除的文件数据»] { required := [.«网站威胁检查»] },
    express .user .duty .provider [.«始终为本方服务器全部数据做好冗余或备份»] { required := [.«网站威胁检查»] }]

-- 指称 · 本节标题WTI，本款却写AVDS。按字面产品及按本节主题两读，均保留本条款及附加协议另规
def paragraph_88591 : Clause :=
  clause 88591 "4.40.c)" "5dca26e80f946fb2" [
    express .provider .disclaimer .user [.«使用所指产品引致的全部责任损害»]
      { required := [.«AVDS», .«法律允许»],
        excluded := [.«产品条款及附加协议另规»] } (reading := .namedAVDS),
    express .provider .disclaimer .user [.«使用所指产品引致的全部责任损害»]
      { required := [.«网站威胁检查», .«法律允许»],
        excluded := [.«产品条款及附加协议另规»] } (reading := .websiteInspection)]
    (needs := ["附加协议"])

-- 检查 · 安全中心时，用户可能可获已知病毒恶意软件检测移除
def paragraph_88884 : Clause :=
  clause 88884 "4.41.a)" "a37afcb340a27f65" [
    express .user .possibility .provider [.«可获已知病毒恶意软件检测移除»] { required := [.«安全中心»] },
    express .provider .disclaimer .user [.«查明隔离移除全部威胁保证»] { required := [.«安全中心»] }]

-- 删除 · 安全中心时，平台可能删除本方服务器上未指定删除的文件数据
def paragraph_89241 : Clause :=
  clause 89241 "4.41.b)" "17e9258c2cf9c70d" [
    express .provider .possibility .user [.«删除本方服务器上未指定删除的文件数据»] { required := [.«安全中心»] },
    express .user .duty .provider [.«始终为本方服务器全部数据做好冗余或备份»] { required := [.«安全中心»] }]

-- 风险 · 安全中心且法律允许，排除产品条款及附加协议另规时，平台声明免于承担使用所指产品引致的全部责任损害
def paragraph_89594 : Clause :=
  clause 89594 "4.41.c)" "9860cd99f971996d" [
    express .provider .disclaimer .user [.«使用所指产品引致的全部责任损害»]
      { required := [.«安全中心», .«法律允许»],
        excluded := [.«产品条款及附加协议另规»] }]
    (needs := ["附加协议"])

-- 登录 · 安全中心时，平台可记录登录IP
def paragraph_89877 : Clause :=
  clause 89877 "4.41.d)" "3b491b745fd1ebb7" [
    express .provider .permission .user [.«记录登录IP»] { required := [.«安全中心»] },
    express .provider .possibility .user [.«特定功能记录IP»] { required := [.«安全中心», .«登录账号»] },
    express .provider .possibility .user [.«通知用户»] { required := [.«安全中心», .«异常登录»] },
    express .provider .noDuty .user [.«通知用户»] { required := [.«安全中心», .«异常登录»] }]

-- 到期 · 区块链服务，排除授权经销分销客户或终端用户时，双方对应的效果为预付服务
def paragraph_90400 : Clause :=
  clause 90400 "4.42.a)" "4eabd7677ce90037" [
    express .parties .effect .provider [.«预付服务»]
      { required := [.«区块链服务»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«提前续费»]
      { required := [.«区块链服务», .«需继续使用»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .power .user [.«期满后立即终止»]
      { required := [.«区块链服务», .«服务到期»],
        excluded := [.«续费», .«授权经销分销客户或终端用户»] },
    express .provider .disclaimer .user [.«相应终止责任»]
      { required := [.«区块链服务», .«到期未续并终止»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .power .user [.«释放全部实例»]
      { required := [.«区块链服务», .«终止满十五日»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .disclaimer .user [.«相应释放责任»]
      { required := [.«区块链服务», .«终止满十五日», .«已释放实例»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 组织 · 区块链服务且Fabric组织实例且加入联盟且联盟服务终止时，组织对应的效果为组织实例仍受影响含只读
def paragraph_91015 : Clause :=
  clause 91015 "4.42.b)" "36da9b13e1a123ce" [
    express .organization .effect .provider [.«组织实例仍受影响含只读»]
      { required := [.«区块链服务», .«Fabric组织实例», .«加入联盟», .«联盟服务终止»] },
    express .provider .disclaimer .organization [.«因组织或联盟停终导致的各项损害»]
      { required := [.«区块链服务», .«Fabric组织实例», .«加入联盟»],
        alternatives := [.«组织服务暂停终止», .«联盟服务暂停终止»] }]

-- 联盟 · 区块链服务且Fabric联盟实例且有活跃组织，排除授权经销分销客户或终端用户时，组织应及时续订
def paragraph_91630 : Clause :=
  clause 91630 "4.42.c)" "9dc98d104eb01146" [
    express .organization .duty .provider [.«及时续订»]
      { required := [.«区块链服务», .«Fabric联盟实例», .«有活跃组织»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .organization [.«终止服务且所加入组织受影响含只读»]
      { required := [.«区块链服务», .«Fabric联盟实例», .«有活跃组织», .«未按时续费»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .organization .duty .group [.«全额赔偿平台及受影响实例购买者损失费用索赔等»]
      { required := [.«区块链服务», .«Fabric联盟实例», .«有活跃组织», .«违反续费义务致损»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 声音 · 智能语音交互或其他语音服务时，用户应保证对上传存储共享语音数据获明示同意及使用所需全权、持续遵守适用的终端用户及主体同意与跨境等个资规范
def paragraph_92449 : Clause :=
  clause 92449 "@92449" "c4380703242b03a9" [
    express .user .duty .provider [.«保证对上传存储共享语音数据获明示同意及使用所需全权», .«持续遵守适用的终端用户及主体同意与跨境等个资规范»]
      { required := [.«智能语音交互或其他语音服务»] }]

-- 代发 · ChatApp且指示发送消息时，双方对应的效果为平台依令代发消息图片视频
def paragraph_93074 : Clause :=
  clause 93074 "4.44.a)" "e41b97f15869d722" [
    express .parties .effect .provider [.«平台依令代发消息图片视频»] { required := [.«ChatApp», .«指示发送消息»] }]

-- 中介 · ChatApp且指示发送消息时，双方对应的效果为代表用户就相关个资收用披露充当数据中介
def paragraph_93443 : Clause :=
  clause 93443 "4.44.i" "06c897930f5bac9c" [
    express .parties .effect .provider [.«代表用户就相关个资收用披露充当数据中介»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074])

-- 责任 · ChatApp且指示发送消息时，用户应独自自费遵守适用个资反垃圾及附加要求
def paragraph_93632 : Clause :=
  clause 93632 "4.44.ii" "7a4f55cf10356830" [
    express .user .duty .provider [.«独自自费遵守适用个资反垃圾及附加要求»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074])

-- 同意 · ChatApp且指示发送消息时，用户应取得发送或处理所需全部同意含收号者明确同意
def paragraph_93968 : Clause :=
  clause 93968 "4.44(1)" "e536ba323e323648" [
    express .user .duty .provider [.«取得发送或处理所需全部同意含收号者明确同意»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074, 93632])

-- 资料 · ChatApp且指示发送消息时，用户应提供并及时更新姓名地址服务性质等所需资料
def paragraph_94328 : Clause :=
  clause 94328 "4.44(2)" "06d81b268150126b" [
    express .user .duty .provider [.«提供并及时更新姓名地址服务性质等所需资料»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074, 93632])

-- 合规 · ChatApp且指示发送消息时，用户应指示前遵守形式内容收件人及禁呼名单筛查反垃圾等要求
def paragraph_94578 : Clause :=
  clause 94578 "4.44(3)" "c1df51c6654abd35" [
    express .user .duty .provider [.«指示前遵守形式内容收件人及禁呼名单筛查反垃圾等要求»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074, 93632])

-- 识别 · ChatApp且指示发送消息时，用户应指示前加入法定身份或通知等信息
def paragraph_94950 : Clause :=
  clause 94950 "4.44(4)" "05daad6d068cca71" [
    express .user .duty .provider [.«指示前加入法定身份或通知等信息»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074, 93632])

-- 协议 · ChatApp且指示发送消息时，用户应依平台要求方式签相关协议含第三方协议
def paragraph_95157 : Clause :=
  clause 95157 "4.44(5)" "6f98da0f908e6e83" [
    express .user .duty .provider [.«依平台要求方式签相关协议含第三方协议»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074, 93632])
    (needs := ["平台或第三方协议"])

-- 停发 · ChatApp且未遵守四点四十四任一项时，用户不得指示平台代发
def paragraph_95376 : Clause :=
  clause 95376 "4.44(6)" "43ed5b7a6d866c5a" [
    express .user .ban .provider [.«指示平台代发»]
      { required := [.«ChatApp», .«未遵守四点四十四任一项»] }] (sources := [93074, 93632])

-- 身份 · ChatApp且指示发送消息时，用户应仅标识自己为发送人且不暗示平台共同发送
def paragraph_95528 : Clause :=
  clause 95528 "4.44(6).iii" "f139d6d3d106808f" [
    express .user .duty .provider [.«仅标识自己为发送人且不暗示平台共同发送»]
      { required := [.«ChatApp», .«指示发送消息»] }] (sources := [93074])

-- 来源 · 不得指示代发的号码地址来源见下列分项
def paragraph_95775 : Clause :=
  clause 95775 "4.44(6).iv" "378b0199f355ec6b" [] (sources := [93074]) (reason := "不得指示代发的号码地址来源见下列分项")

-- 自动 · ChatApp且地址号码来自自动组合生成时，用户不得指示平台代发
def paragraph_95900 : Clause :=
  clause 95900 "4.44(1)@95900" "284821870bfa5731" [
    express .user .ban .provider [.«指示平台代发»]
      { required := [.«ChatApp», .«地址号码来自自动组合生成»] }] (sources := [93074, 95775])

-- 收集 · ChatApp且来自专为网络搜索并收集地址号码设计或营销的软件时，用户不得指示平台代发
def paragraph_96041 : Clause :=
  clause 96041 "4.44(2)@96041" "477e80a0898d1c12" [
    express .user .ban .provider [.«指示平台代发»]
      { required := [.«ChatApp», .«来自专为网络搜索并收集地址号码设计或营销的软件»] }] (sources := [93074, 95775])

-- 搜索 · 收集软件的第一个用途为网络搜索地址号码
def paragraph_96123 : Clause :=
  clause 96123 "4.44(2).(A)" "7d95567c64d1468a" [] (sources := [93074, 95775, 96041]) (reason := "收集软件的第一个用途为网络搜索地址号码")

-- 汇集 · 第二个用途为收集汇编获取等
def paragraph_96189 : Clause :=
  clause 96189 "4.44(2).(B)" "dc6aef3be9ce359b" [] (sources := [93074, 95775, 96041]) (reason := "第二个用途为收集汇编获取等")

-- 外部 · ChatApp且提供相关第三方产品时，双方对应的效果为仅依收取状态协助转供且非产品提供者
def paragraph_96288 : Clause :=
  clause 96288 "4.44(2).v" "668793f192cb151a" [
    express .parties .effect .provider [.«仅依收取状态协助转供且非产品提供者»]
      { required := [.«ChatApp», .«提供相关第三方产品»] },
    express .user .effect .provider [.«受不时修订并通知的产品条款约束»] { required := [.«ChatApp», .«提供相关第三方产品»] },
    express .user .duty .provider [.«承担相关费用»]
      { required := [.«ChatApp», .«提供相关第三方产品»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .disclaimer .user [.«第三方产品履行与否责任»]
      { required := [.«ChatApp», .«提供相关第三方产品»] }] (sources := [93074, 2410])
    (needs := ["第三方产品条款"])

-- 酌情 · 平台酌定以下接入方式
def paragraph_97444 : Clause :=
  clause 97444 "4.44(1)@97444" "f307042acfa5bbbf" [] (sources := [96288]) (reason := "平台酌定以下接入方式")

-- 纳入 · ChatApp且提供相关第三方产品时，平台有权在本服务纳入第三方产品
def paragraph_97525 : Clause :=
  clause 97525 "4.44(1).(A)" "ea9abeb8d00055f8" [
    express .provider .power .user [.«在本服务纳入第三方产品»]
      { required := [.«ChatApp», .«提供相关第三方产品»] }] (sources := [96288, 97444])

-- 对接 · ChatApp且提供相关第三方产品时，平台有权与第三方产品互通对接
def paragraph_97611 : Clause :=
  clause 97611 "4.44(1).(B)" "f33182ebddcb3f79" [
    express .provider .power .user [.«与第三方产品互通对接»]
      { required := [.«ChatApp», .«提供相关第三方产品»] }] (sources := [96288, 97444])

-- 筛查 · ChatApp且提供相关第三方产品时，用户应遵守通知的合理身份及其他筛查要求
def paragraph_97706 : Clause :=
  clause 97706 "4.44(2)@97706" "816ded7dec5b0bec" [
    express .user .duty .provider [.«遵守通知的合理身份及其他筛查要求»]
      { required := [.«ChatApp», .«提供相关第三方产品»] }] (sources := [96288])

-- 协议 · ChatApp且提供相关第三方产品且平台请求时，用户应依平台指定方式与平台或供应商另签
def paragraph_97910 : Clause :=
  clause 97910 "4.44(3)@97910" "b8a43540f9037f5c" [
    express .user .duty .provider [.«依平台指定方式与平台或供应商另签»]
      { required := [.«ChatApp», .«提供相关第三方产品», .«平台请求»] }] (sources := [96288])
    (needs := ["第三方或平台协议"])

-- 服务商 · ChatApp且提供相关第三方产品且终端服务商直接间接访问使用第三方产品且平台请求时，用户应应要求及时且七日内通知各终端服务商登记名地址服务性质
def paragraph_98113 : Clause :=
  clause 98113 "4.44(4)@98113" "dc873bf8141e5d6f" [
    express .user .duty .provider [.«应要求及时且七日内通知各终端服务商登记名地址服务性质»]
      { required := [.«ChatApp», .«提供相关第三方产品», .«终端服务商直接间接访问使用第三方产品», .«平台请求»] },
    express .user .duty .provider [.«及时通知信息变化»]
      { required := [.«ChatApp», .«提供相关第三方产品», .«所报信息变化»] }] (sources := [96288])

-- 约束 · ChatApp且提供相关第三方产品时，用户应确保终端用户及其服务商受通知后的平台或第三方修订条款约束
def paragraph_98816 : Clause :=
  clause 98816 "4.44(5)@98816" "b1b1a8ad5359c0ce" [
    express .user .duty .provider [.«确保终端用户及其服务商受通知后的平台或第三方修订条款约束»]
      { required := [.«ChatApp», .«提供相关第三方产品»] }] (sources := [96288])
    (needs := ["平台和第三方产品条款"])

-- 同意 · ChatApp且提供相关第三方产品时，平台有权酌定明示书面同意的条件
def paragraph_99094 : Clause :=
  clause 99094 "4.44(6)@99094" "69c19c3d2acd1a0b" [
    express .provider .power .user [.«酌定明示书面同意的条件»]
      { required := [.«ChatApp», .«提供相关第三方产品»] }] (sources := [96288])

-- 凭证 · ChatApp且提供相关第三方产品，排除平台明示书面同意时，用户不得向第三方披露访问证书
def paragraph_99392 : Clause :=
  clause 99392 "4.44(6).(A)" "a92836a9bd8ba3f4" [
    express .user .ban .provider [.«向第三方披露访问证书»]
      { required := [.«ChatApp», .«提供相关第三方产品»],
        excluded := [.«平台明示书面同意»] } (ways := [.direct, .allow])] (sources := [96288, 99094])

-- 服务 · ChatApp且提供相关第三方产品，排除平台明示书面同意时，用户不得分销出售转售出租集成访问或使用本服务及三方产品含消息
def paragraph_99484 : Clause :=
  clause 99484 "4.44(6).(B)" "f5e889e8e0c221ce" [
    express .user .ban .provider [.«分销出售转售出租集成访问或使用本服务及三方产品含消息»]
      { required := [.«ChatApp», .«提供相关第三方产品»],
        excluded := [.«平台明示书面同意»] } (ways := [.direct, .allow])] (sources := [96288, 99094])

-- 数据 · ChatApp且提供相关第三方产品，排除平台明示书面同意时，用户不得共享转移分发使用取得的数据含消息
def paragraph_99661 : Clause :=
  clause 99661 "4.44(6).(C)" "468057e6316525a7" [
    express .user .ban .provider [.«共享转移分发使用取得的数据含消息»]
      { required := [.«ChatApp», .«提供相关第三方产品»],
        excluded := [.«平台明示书面同意»] } (ways := [.direct, .allow])] (sources := [96288, 99094])

-- 权利 · ChatApp且提供相关第三方产品，排除平台明示书面同意时，用户不得使用平台或第三方供应商名称商标等知产
def paragraph_99839 : Clause :=
  clause 99839 "4.44(6).(D)" "c45748e48ea10607" [
    express .user .ban .provider [.«使用平台或第三方供应商名称商标等知产»]
      { required := [.«ChatApp», .«提供相关第三方产品»],
        excluded := [.«平台明示书面同意»] } (ways := [.direct, .allow])] (sources := [96288, 99094])

-- 停售 · ChatApp且提供相关第三方产品且平台指示且正推广或转售时，用户应停止并确保终端用户服务商停止推广转售和移除未授权材料
def paragraph_99958 : Clause :=
  clause 99958 "4.44(7)" "61afacb22f216bb3" [
    express .user .duty .provider [.«停止并确保终端用户服务商停止推广转售和移除未授权材料»]
      { required := [.«ChatApp», .«提供相关第三方产品», .«平台指示», .«正推广或转售»] }] (sources := [96288])

-- 举证 · ChatApp且平台请求时，用户应提供第一至五项履行的完整准确书证含适用同意副本
def paragraph_100341 : Clause :=
  clause 100341 "4.44(7).vi" "2a27a5d7654f5e41" [
    express .user .duty .provider [.«提供第一至五项履行的完整准确书证含适用同意副本»]
      { required := [.«ChatApp», .«平台请求»] }] (sources := [93074])

-- 通报 · ChatApp，怀疑违反四点四十四或知悉违反四点四十四时，用户应立即通知平台
def paragraph_100584 : Clause :=
  clause 100584 "4.44(7).vii" "5a1f53efbc62d80f" [
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«ChatApp»],
        alternatives := [.«怀疑违反四点四十四», .«知悉违反四点四十四»] }] (sources := [93074])

-- 范围 · 以下限适用法律允许最大范围
def paragraph_100736 : Clause :=
  clause 100736 "4.44(7).b)" "9d8e91d63a9ec656" [] (reason := "以下限适用法律允许最大范围")

-- 对象 · 指示就下列网络用户或接口发信互动时适用
def paragraph_100885 : Clause :=
  clause 100885 "4.44(7).i" "8be4b6e89fdf8899" [] (sources := [100736]) (reason := "指示就下列网络用户或接口发信互动时适用")

-- 用户 · ChatApp且面向WhatsApp或Viber用户时，双方对应的效果为属指定网络对象
def paragraph_101051 : Clause :=
  clause 101051 "4.44(7).(A)" "288bc5cc3ae59910" [
    express .parties .effect .provider [.«属指定网络对象»]
      { required := [.«ChatApp», .«面向WhatsApp或Viber用户»] }] (sources := [100736, 100885])

-- 接口 · ChatApp且面向WhatsApp或Viber接口时，双方对应的效果为属指定网络对象
def paragraph_101136 : Clause :=
  clause 101136 "4.44(7).(B)" "f99c6540393db46b" [
    express .parties .effect .provider [.«属指定网络对象»]
      { required := [.«ChatApp», .«面向WhatsApp或Viber接口»] }] (sources := [100736, 100885])

-- 处理 · ChatApp且法律允许且指示向指定网络对象发送或互动时，平台可依指示就第三方网络功能接口处理来往数据
def paragraph_101223 : Clause :=
  clause 101223 "4.44(1)@101223" "fa4e4cbafbbc2081" [
    express .provider .permission .user [.«依指示就第三方网络功能接口处理来往数据»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100736, 100885, 101051, 101136])

-- 服务 · ChatApp且法律允许且指示向指定网络对象发送或互动时，双方对应的效果为第三方独自负责且适用第四点四十四转供条款、平台无所有控制运营权且受可用地域及额外条款限制
def paragraph_101467 : Clause :=
  clause 101467 "4.44(2)@101467" "0e95d03097d38f6f" [
    express .parties .effect .provider [.«第三方独自负责且适用第四点四十四转供条款», .«平台无所有控制运营权且受可用地域及额外条款限制»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100736, 100885, 96288])
    (needs := ["网络及平台附加条款"])

-- 免责 · ChatApp且法律允许且指示向指定网络对象发送或互动时，平台声明免于承担第三方网络功能安全质量延迟吞吐适用性描述等全部承诺保证
def paragraph_102060 : Clause :=
  clause 102060 "4.44(3)@102060" "ed078059095ea2ad" [
    express .provider .disclaimer .user [.«第三方网络功能安全质量延迟吞吐适用性描述等全部承诺保证»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100736, 100885])

-- 满足 · ChatApp且法律允许且指示向指定网络对象发送或互动时，平台声明免于承担网络及功能满足要求保证
def paragraph_102646 : Clause :=
  clause 102646 "4.44(3).(i)" "b41aa85150cadfab" [
    express .provider .disclaimer .user [.«网络及功能满足要求保证»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [102060])

-- 可用 · ChatApp且法律允许且指示向指定网络对象发送或互动时，平台声明免于承担始终可用可访问可运行互通保证
def paragraph_102705 : Clause :=
  clause 102705 "4.44(3).(ii)" "1877140c480af603" [
    express .provider .disclaimer .user [.«始终可用可访问可运行互通保证»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [102060])

-- 投递 · ChatApp且法律允许且指示向指定网络对象发送或互动时，平台声明免于承担传输不中断及时安全无错无恶意软件保证
def paragraph_102915 : Clause :=
  clause 102915 "4.44(3).(iii)" "b125fc00144606c0" [
    express .provider .disclaimer .user [.«传输不中断及时安全无错无恶意软件保证»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [102060])

-- 可用 · ChatApp且法律允许且指示向指定网络对象发送或互动时，用户承担的责任为第三方网络功能可用风险
def paragraph_103093 : Clause :=
  clause 103093 "4.44(4)@103093" "8533090de214384e" [
    express .user .liability .provider [.«第三方网络功能可用风险»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100885])

-- 阻断 · ChatApp且法律允许且指示向指定网络对象发送或互动且供应商阻断暂停或终止访问时，平台无须履行需访问受影响部分的服务义务
def paragraph_103543 : Clause :=
  clause 103543 "4.44(4).(A)" "ec6a327fcd649d34" [
    express .provider .noDuty .user [.«履行需访问受影响部分的服务义务»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动», .«供应商阻断暂停或终止访问»] }] (sources := [103093])

-- 限额 · ChatApp且法律允许且指示向指定网络对象发送或互动且供应商设限时，平台无须履行需超限使用的服务义务
def paragraph_103658 : Clause :=
  clause 103658 "4.44(4).(B)" "e114bb4a7ec8b116" [
    express .provider .noDuty .user [.«履行需超限使用的服务义务»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动», .«供应商设限»] },
    express .provider .disclaimer .user [.«阻断暂停终止或限额责任»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»],
        alternatives := [.«供应商阻断暂停或终止访问», .«供应商设限»] },
    express .external .possibility .user [.«拒绝或延迟传输»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] },
    express .provider .disclaimer .user [.«供应商拒绝或迟延责任»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [103093])

-- 信息 · ChatApp且法律允许且指示向指定网络对象发送或互动时，用户应及时提供平台供应商为供给传输处理要求调查等所需材料、确保符合所告格式协议要求
def paragraph_104088 : Clause :=
  clause 104088 "4.44(5)@104088" "0541b37828172b65" [
    express .user .duty .provider [.«及时提供平台供应商为供给传输处理要求调查等所需材料», .«确保符合所告格式协议要求»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] },
    express .provider .permission .user [.«为上述目的向供应商披露相关信息»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100885])

-- 拒绝 · ChatApp且法律允许且指示向指定网络对象发送或互动时，平台有权不说明理由列黑或拒传给特定收件人
def paragraph_105198 : Clause :=
  clause 105198 "4.44(6)@105198" "3cef18a7bb32e45c" [
    express .provider .power .user [.«不说明理由列黑或拒传给特定收件人»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100885])

-- 规则 · ChatApp且法律允许且指示向指定网络对象发送或互动时，用户不得违反或以作为不作为导致平台违反对应网络条款
def paragraph_105414 : Clause :=
  clause 105414 "4.44(7)@105414" "1dbd388ee03e1151" [
    express .user .ban .provider [.«违反或以作为不作为导致平台违反对应网络条款»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] },
    express .user .effect .provider [.«接受相关条款»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动», .«网络条款要求平台促成接受»] }] (sources := [100885])
    (needs := ["WhatsApp条款", "Viber条款"])

-- 范围 · 以下两项以相关网络条款有规定或预期为限
def paragraph_106048 : Clause :=
  clause 106048 "4.44(8)" "a745cf6f0b069276" [] (sources := [100885]) (reason := "以下两项以相关网络条款有规定或预期为限")

-- 披露 · ChatApp且法律允许且指示向指定网络对象发送或互动且网络条款包括该处理时，平台可向相关供应商披露消息相关信息
def paragraph_106282 : Clause :=
  clause 106282 "4.44(8).(A)" "ef36bce3336571ce" [
    express .provider .permission .user [.«向相关供应商披露消息相关信息»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动», .«网络条款包括该处理»] }] (sources := [106048])

-- 供应商 · ChatApp且法律允许且指示向指定网络对象发送或互动且网络条款包括该处理时，第三方可收用披露消息相关信息
def paragraph_106393 : Clause :=
  clause 106393 "4.44(8).(B)" "18f2d7c7ee09ebc4" [
    express .external .permission .user [.«收用披露消息相关信息»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动», .«网络条款包括该处理»] }] (sources := [106048])

-- 用途 · ChatApp且法律允许且指示向指定网络对象发送或互动时，用户不得明知仍用于非法目的或违反适用法规及网络条款
def paragraph_106508 : Clause :=
  clause 106508 "4.44(9)" "e5a50a8aef0ae7f8" [
    express .user .ban .provider [.«明知仍用于非法目的或违反适用法规及网络条款»]
      { required := [.«ChatApp», .«法律允许», .«指示向指定网络对象发送或互动»] }] (sources := [100885])

-- 网络 · 以下另限定WhatsApp网络
def paragraph_106802 : Clause :=
  clause 106802 "4.44(9).ii" "fe24c1db63537e40" [] (sources := [100736]) (reason := "以下另限定WhatsApp网络")

-- 提供 · ChatApp且法律允许且WhatsApp网络时，双方对应的效果为Meta美国或爱尔兰公司及关联方为供应商
def paragraph_106843 : Clause :=
  clause 106843 "4.44(1)@106843" "d53ab3d6334de8d5" [
    express .parties .effect .provider [.«Meta美国或爱尔兰公司及关联方为供应商»]
      { required := [.«ChatApp», .«法律允许», .«WhatsApp网络»] }] (sources := [106802, 101467])

-- 指示 · ChatApp且法律允许且WhatsApp网络时，用户不得指示违反适用于己方或平台所许范围的发送或交互
def paragraph_107074 : Clause :=
  clause 107074 "4.44(2)@107074" "cd0338669b7ac0f5" [
    express .user .ban .provider [.«指示违反适用于己方或平台所许范围的发送或交互»]
      { required := [.«ChatApp», .«法律允许», .«WhatsApp网络»] }] (sources := [106802])

-- 商务 · ChatApp且法律允许且WhatsApp网络时，双方对应的效果为Meta商务条款及修订纳入网络条款
def paragraph_107591 : Clause :=
  clause 107591 "4.44(2).(A)@107591" "7aa8a5f50b49ae37" [
    express .parties .effect .provider [.«Meta商务条款及修订纳入网络条款»]
      { required := [.«ChatApp», .«法律允许», .«WhatsApp网络»] }] (sources := [107074])
    (needs := ["Meta商务条款"])

-- 方案 · ChatApp且法律允许且WhatsApp网络时，双方对应的效果为商务解决方案条款及修订纳入网络条款
def paragraph_107745 : Clause :=
  clause 107745 "4.44(2).(B)@107745" "722389a81c3c0f4b" [
    express .parties .effect .provider [.«商务解决方案条款及修订纳入网络条款»]
      { required := [.«ChatApp», .«法律允许», .«WhatsApp网络»] }] (sources := [107074])
    (needs := ["商务解决方案条款"])

-- 服务商 · ChatApp且法律允许且WhatsApp网络时，双方对应的效果为服务商商务条款及并入适用文档政策的修订均纳入
def paragraph_107899 : Clause :=
  clause 107899 "4.44(2).(C)" "48dc042bc6836457" [
    express .parties .effect .provider [.«服务商商务条款及并入适用文档政策的修订均纳入»]
      { required := [.«ChatApp», .«法律允许», .«WhatsApp网络»] }] (sources := [107074])
    (needs := ["服务商商务条款及引入文件"])

-- 网络 · 以下另限定Viber网络
def paragraph_108377 : Clause :=
  clause 108377 "4.44(2).iii" "330ad6ad92004790" [] (sources := [100736]) (reason := "以下另限定Viber网络")

-- 提供 · ChatApp且法律允许且Viber网络时，双方对应的效果为ViberMedia及关联方为供应商
def paragraph_108416 : Clause :=
  clause 108416 "4.44(1)@108416" "14776eb90bbc1320" [
    express .parties .effect .provider [.«ViberMedia及关联方为供应商»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [108377, 101467])

-- 指示 · ChatApp且法律允许且Viber网络时，用户不得指示违反适用于己方或平台所许范围的发送或交互
def paragraph_108588 : Clause :=
  clause 108588 "4.44(2)@108588" "1a1646bc2076ba02" [
    express .user .ban .provider [.«指示违反适用于己方或平台所许范围的发送或交互»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] },
    express .parties .effect .provider [.«并入所引政策技术产品文档及修订»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [108377])
    (needs := ["Viber条款及技术产品文档"])

-- 应用 · ChatApp且法律允许且Viber网络时，双方对应的效果为Viber应用属于网络功能
def paragraph_109636 : Clause :=
  clause 109636 "4.44(2).(A)@109636" "bc9e970e7597eb08" [
    express .parties .effect .provider [.«Viber应用属于网络功能»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [108588])

-- 机器人 · ChatApp且法律允许且Viber网络时，双方对应的效果为与应用用户互动的关联聊天机器人属于网络功能
def paragraph_109881 : Clause :=
  clause 109881 "4.44(2).(B)@109881" "fb41dda8ee726096" [
    express .parties .effect .provider [.«与应用用户互动的关联聊天机器人属于网络功能»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [108588])

-- 发送 · ChatApp且法律允许且Viber网络时，用户应仅向同时同意和主动选择接收者指示传输
def paragraph_110011 : Clause :=
  clause 110011 "4.44(3)@110011" "f5ca5e5db1be5e1f" [
    express .user .duty .provider [.«仅向同时同意和主动选择接收者指示传输»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [108377])

-- 同意 · ChatApp且法律允许且Viber网络，排除收件人同意时，用户不得指示向未同意者传输
def paragraph_110094 : Clause :=
  clause 110094 "4.44(3).(A)" "69a29732586d143b" [
    express .user .ban .provider [.«指示向未同意者传输»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»],
        excluded := [.«收件人同意»] }] (sources := [110011])

-- 选择 · ChatApp且法律允许且Viber网络，排除主动选择接收时，用户不得指示向未主动选择者传输
def paragraph_110143 : Clause :=
  clause 110143 "4.44(3).(B)" "0b3a0bfc4109aaa9" [
    express .user .ban .provider [.«指示向未主动选择者传输»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»],
        excluded := [.«主动选择接收»] },
    express .user .duty .provider [.«确保传输合法含取得必要明确同意», .«留存明确同意资料», .«仅按声明政策及隐私法使用终端数据»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] },
    express .user .duty .group [.«出示明确同意资料»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»],
        alternatives := [.«平台合理要求», .«供应商合理要求»] }] (sources := [110011])

-- 合规 · ChatApp且法律允许且Viber网络时，用户不得指示发送非请求流量或垃圾消息
def paragraph_110922 : Clause :=
  clause 110922 "4.44(4)@110922" "de8f178f1ba02358" [
    express .user .ban .provider [.«指示发送非请求流量或垃圾消息»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] },
    express .user .duty .provider [.«确保内容合法且不致平台违法»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [108377])

-- 权利 · ChatApp且法律允许且Viber网络时，用户不得消息含侵犯知产等权利内容
def paragraph_111449 : Clause :=
  clause 111449 "4.44(4).(A)@111449" "1ff4d3da9307ae14" [
    express .user .ban .provider [.«消息含侵犯知产等权利内容»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [110922])

-- 骚扰 · ChatApp且法律允许且Viber网络时，用户不得消息含可能被视为辱骂歧视骚扰内容
def paragraph_111562 : Clause :=
  clause 111562 "4.44(4).(B)@111562" "2c128ed1ae5f152f" [
    express .user .ban .provider [.«消息含可能被视为辱骂歧视骚扰内容»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [110922])

-- 恶意 · ChatApp且法律允许且Viber网络时，用户不得消息含传播病毒等恶意代码的内容
def paragraph_111981 : Clause :=
  clause 111981 "4.44(4).(C)" "6bb04b70deededbf" [
    express .user .ban .provider [.«消息含传播病毒等恶意代码的内容»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [110922])

-- 背书 · ChatApp且法律允许且Viber网络时，用户不得消息虚假暗示平台或网络方背书赞助
def paragraph_112090 : Clause :=
  clause 112090 "4.44(4).(D)" "1d055306529df2ea" [
    express .user .ban .provider [.«消息虚假暗示平台或网络方背书赞助»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»] }] (sources := [110922])

-- 发现 · 以下在发现已指示传输非请求流量时触发
def paragraph_112248 : Clause :=
  clause 112248 "4.44(5)@112248" "9701416e344d4f87" [] (sources := [108377]) (reason := "以下在发现已指示传输非请求流量时触发")

-- 通知 · ChatApp且法律允许且Viber网络且发现已指示传输非请求流量时，用户应立即且发现后二十四小时内通知平台
def paragraph_112383 : Clause :=
  clause 112383 "4.44(5).(A)" "d933fe3374e659be" [
    express .user .duty .provider [.«立即且发现后二十四小时内通知平台»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络», .«发现已指示传输非请求流量»] }] (sources := [112248])

-- 信息 · ChatApp且法律允许且Viber网络且发现已指示传输非请求流量时，平台可向相应供应商披露与消息有关的所有信息
def paragraph_112480 : Clause :=
  clause 112480 "4.44(5).(B)" "d3bdd5f510ad1e04" [
    express .provider .permission .user [.«向相应供应商披露与消息有关的所有信息»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络», .«发现已指示传输非请求流量»] }] (sources := [112248])

-- 停止 · ChatApp且法律允许且Viber网络且发现已指示传输非请求流量时，平台有权立即终止全部ChatApp使用或访问含其他网络
def paragraph_112731 : Clause :=
  clause 112731 "4.44(5).(C)" "86c8897f9efdf7ee" [
    express .provider .power .user [.«立即终止全部ChatApp使用或访问含其他网络»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络», .«发现已指示传输非请求流量»] }] (sources := [112248])

-- 赔付 · 一条消息同时满足两种条件的计次及裁量另核
def paragraph_112947 : Clause :=
  clause 112947 "4.44(6)@112947" "4932b9a084f17713" [
    express .parties .effect .provider [.«构成垃圾事件»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络»],
        alternatives := [.«指示向未选择接收的应用终端用户发送», .«该消息内容违反产品或网络条款或法律»] },
    express .provider .power .user [.«酌定请求每次五千欧元约定赔偿»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络», .«发生垃圾事件»] },
    express .user .duty .provider [.«每次按请求支付不退五千欧元约定赔偿»]
      { required := [.«ChatApp», .«法律允许», .«Viber网络», .«发生垃圾事件», .«平台酌定要求支付»] }] (sources := [108377])

-- 终止 · ChatApp时，平台有权随时经通知立即暂停或终止服务
def paragraph_113684 : Clause :=
  clause 113684 "4.44(6).c)" "a31d6eb4dace7d9b" [
    express .provider .power .user [.«随时经通知立即暂停或终止服务»] { required := [.«ChatApp»] },
    express .user .duty .provider [.«立即停止一切使用和访问»] { required := [.«ChatApp», .«收到暂停或终止通知»] }]

-- 赔偿 · ChatApp且违反四点四十四引致损失或请求时，用户应为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费
def paragraph_114552 : Clause :=
  clause 114552 "4.44(6).(i)" "73f6e7b982c3f0ac" [
    express .user .duty .group [.«为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费»]
      { required := [.«ChatApp», .«违反四点四十四引致损失或请求»] }] (sources := [113684])

-- 赔偿 · ChatApp且未守适用数据隐私法引致损失或请求时，用户应为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费
def paragraph_114617 : Clause :=
  clause 114617 "4.44(6).(ii)" "8eeb4d7a42eb6da0" [
    express .user .duty .group [.«为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费»]
      { required := [.«ChatApp», .«未守适用数据隐私法引致损失或请求»] }] (sources := [113684])

-- 赔偿 · ChatApp且终端用户或其服务商作为不作为义务引致损失或请求时，用户应为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费
def paragraph_114726 : Clause :=
  clause 114726 "4.44(6).(iii)" "6fc2989d147d95fd" [
    express .user .duty .group [.«为平台及关联方抗辩赔偿全部损失索赔罚金及合理律师费»]
      { required := [.«ChatApp», .«终端用户或其服务商作为不作为义务引致损失或请求»] }] (sources := [113684])

-- 保密 · 置于本服务下但定义文字指产品条款，跨其他产品须另查
def paragraph_114954 : Clause :=
  clause 114954 "4.44(6).d)" "854a40894c64ddc6" [
    express .parties .effect .provider [.«属保密资料»]
      { required := [.«ChatApp», .«平台就产品条款披露非公开信息»],
        excluded := [.«符合保密排除»],
        alternatives := [.«标记识别为保密专有», .«依情况合理认为保密专有»] }]

-- 开发 · ChatApp且独自开发或为其独立开发时，双方对应的效果为符合保密排除
def paragraph_115394 : Clause :=
  clause 115394 "4.44(6).(i)@115394" "1000611fe00c8991" [
    express .parties .effect .provider [.«符合保密排除»]
      { required := [.«ChatApp», .«独自开发或为其独立开发»] }] (sources := [114954])

-- 取得 · ChatApp且合法取得且无保密义务时，双方对应的效果为符合保密排除
def paragraph_115437 : Clause :=
  clause 115437 "4.44(6).(ii)@115437" "2c8b39cbba60ce0c" [
    express .parties .effect .provider [.«符合保密排除»]
      { required := [.«ChatApp», .«合法取得且无保密义务»] }] (sources := [114954])

-- 公开 · ChatApp且非违反产品条款而已公开时，双方对应的效果为符合保密排除
def paragraph_115515 : Clause :=
  clause 115515 "4.44(6).(iii)@115515" "2b19b6e6546e0374" [
    express .parties .effect .provider [.«符合保密排除»]
      { required := [.«ChatApp», .«非违反产品条款而已公开»] }] (sources := [114954])

-- 注意 · ChatApp且平台披露前已知时，双方对应的效果为符合保密排除
def paragraph_115601 : Clause :=
  clause 115601 "4.44(6).(iv)" "59e307510fcdfba0" [
    express .parties .effect .provider [.«符合保密排除»] { required := [.«ChatApp», .«平台披露前已知»] },
    express .user .duty .provider [.«按自有最高保密级别且不低于合理注意保护»] { required := [.«ChatApp», .«属保密资料»] },
    express .user .ban .provider [.«对外披露»]
      { required := [.«ChatApp», .«属保密资料»],
        excluded := [.«仅向严格必要的高管雇员顾问»] },
    express .user .duty .provider [.«确保书面保密义务不低于本条»] { required := [.«ChatApp», .«向高管雇员顾问披露保密信息»] },
    express .provider .permission .user [.«酌情向第三方披露关于用户的任何信息»]
      { required := [.«ChatApp», .«符合法律及保密约定»] }] (sources := [114954])
    (needs := ["书面保密约定"])

-- 路由 · 号码验证服务或手机号码服务时，双方对应的效果为依所在地发生多次会员内容和相关数据传输
def paragraph_116650 : Clause :=
  clause 116650 "@116650" "7b792932a2bc0306" [
    express .parties .effect .provider [.«依所在地发生多次会员内容和相关数据传输»]
      { alternatives := [.«号码验证服务», .«手机号码服务»] }]

-- 验号 · 表格左栏为号码验证
def paragraph_116963 : Clause :=
  clause 116963 "@116963" "f07c846e8671c82b" [] (sources := [116650]) (reason := "表格左栏为号码验证")

-- 手机 · 表格右栏为手机号码服务
def paragraph_117011 : Clause :=
  clause 117011 "@117011" "c5922afc585284f6" [] (sources := [116650]) (reason := "表格右栏为手机号码服务")

-- 来源 · 验号服务常见出发或经由地为荷兰
def paragraph_117051 : Clause :=
  clause 117051 "@117051" "4254acab23597fff" [] (sources := [116650, 116963]) (reason := "验号服务常见出发或经由地为荷兰")

-- 目的 · 验号服务常见目的地有印尼中国香港马来西亚菲律宾巴西印度泰国新加坡越南韩国
def paragraph_117080 : Clause :=
  clause 117080 "@117080" "fff2aacf0b2d5650" [] (sources := [116650, 116963]) (reason := "验号服务常见目的地有印尼中国香港马来西亚菲律宾巴西印度泰国新加坡越南韩国")

-- 来源 · 手机号码服务常见出发或经由地为新加坡
def paragraph_117201 : Clause :=
  clause 117201 "@117201" "03f572241bf2637f" [] (sources := [116650, 117011]) (reason := "手机号码服务常见出发或经由地为新加坡")

-- 目的 · 手机号码服务常见目的地有印尼新加坡越南德国
def paragraph_117228 : Clause :=
  clause 117228 "@117228" "7dcd1c0005155fd3" [] (sources := [116650, 117011]) (reason := "手机号码服务常见目的地有印尼新加坡越南德国")

-- 到期 · 七日留存接到期未续或实际暂停两读
def paragraph_117312 : Clause :=
  clause 117312 "4.46.a)" "41e9bdd5d0af29d5" [
    express .parties .effect .provider [.«预付服务»]
      { required := [.«VMware云服务»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .power .user [.«暂停实例访问»]
      { required := [.«VMware云服务», .«到期未续»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .disclaimer .user [.«暂停访问责任»]
      { required := [.«VMware云服务», .«到期未续», .«已暂停访问»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .duty .user [.«再保留实例数据七日»]
      { required := [.«VMware云服务», .«到期未续»],
        excluded := [.«授权经销分销客户或终端用户»] } (reading := .holdOnLapse),
    express .provider .duty .user [.«再保留实例数据七日»]
      { required := [.«VMware云服务», .«到期未续», .«已暂停访问»],
        excluded := [.«授权经销分销客户或终端用户»] } (reading := .holdOnSuspension),
    express .provider .power .user [.«终止使用并释放实例»]
      { required := [.«VMware云服务», .«七日留存期已过»],
        excluded := [.«已付续订费», .«授权经销分销客户或终端用户»] },
    express .provider .disclaimer .user [.«终止释放责任»]
      { required := [.«VMware云服务», .«七日留存期已过», .«已终止释放»],
        excluded := [.«已付续订费», .«授权经销分销客户或终端用户»] }] (sources := [2410])

-- 实例 · VMware云服务时，用户可创建虚拟机部署工作负载
def paragraph_117882 : Clause :=
  clause 117882 "4.46.b)" "4d686d2e8f7fa8ff" [
    express .user .permission .provider [.«创建虚拟机部署工作负载»] { required := [.«VMware云服务»] },
    express .user .liability .provider [.«管理虚拟机及其工作负载»] { required := [.«VMware云服务»] }]

-- 备份 · VMware云服务时，用户承担的责任为实例数据安全
def paragraph_118191 : Clause :=
  clause 118191 "4.46.c)" "730110d2c202736f" [
    express .user .liability .provider [.«实例数据安全»] { required := [.«VMware云服务»] },
    express .provider .possibility .user [.«提供备份服务工具»] { required := [.«VMware云服务»] },
    express .user .duty .provider [.«独自采取适当备份措施»] { required := [.«VMware云服务»] }]

-- 适用 · 区块链节点服务且在平台购买时，双方对应的效果为本节适用
def paragraph_118512 : Clause :=
  clause 118512 "4.47.a)" "0e37e9ce7a6b0616" [
    express .parties .effect .provider [.«本节适用»] { required := [.«区块链节点服务», .«在平台购买»] },
    express .user .effect .provider [.«接受本节条款»] { required := [.«区块链节点服务», .«访问或使用»] }]

-- 处置 · 平台可自行决定以下访问或账号处置
def paragraph_118767 : Clause :=
  clause 118767 "4.47.b)" "8b2b19f867a72f33" [] (reason := "平台可自行决定以下访问或账号处置")

-- 法令 · 区块链节点服务且表面有效传票法院或政府约束命令要求时，平台有权暂停限制终止全部或部分访问或停用取消账号
def paragraph_118951 : Clause :=
  clause 118951 "4.47.(i)" "7aca22646b8c669c" [
    express .provider .power .user [.«暂停限制终止全部或部分访问或停用取消账号»]
      { required := [.«区块链节点服务», .«表面有效传票法院或政府约束命令要求»] }] (sources := [118767])

-- 怀疑 · 区块链节点服务且合理怀疑涉及禁止用途时，平台有权暂停限制终止全部或部分访问或停用取消账号
def paragraph_119062 : Clause :=
  clause 119062 "4.47.(ii)" "d9bab899ae05571b" [
    express .provider .power .user [.«暂停限制终止全部或部分访问或停用取消账号»]
      { required := [.«区块链节点服务», .«合理怀疑涉及禁止用途»] }] (sources := [118767])

-- 风险 · 区块链节点服务，涉及未决诉讼调查或政府程序或平台认为法律监管风险增高时，平台有权暂停限制终止全部或部分访问或停用取消账号
def paragraph_119174 : Clause :=
  clause 119174 "4.47.(iii)" "e7935c0b28a29f98" [
    express .provider .power .user [.«暂停限制终止全部或部分访问或停用取消账号»]
      { required := [.«区块链节点服务»],
        alternatives := [.«涉及未决诉讼调查或政府程序», .«平台认为法律监管风险增高»] }] (sources := [118767])

-- 支持 · 区块链节点服务且合作方无法支持使用时，平台有权暂停限制终止全部或部分访问或停用取消账号
def paragraph_119414 : Clause :=
  clause 119414 "4.47.(iv)" "60b36b90c440e47c" [
    express .provider .power .user [.«暂停限制终止全部或部分访问或停用取消账号»]
      { required := [.«区块链节点服务», .«合作方无法支持使用»] }] (sources := [118767])

-- 规避 · 区块链节点服务，认定绕过控制或认定滥用优惠时，平台有权暂停限制终止全部或部分访问或停用取消账号
def paragraph_119524 : Clause :=
  clause 119524 "4.47.(v)" "4d27cf4c5fcd166f" [
    express .provider .power .user [.«暂停限制终止全部或部分访问或停用取消账号»]
      { required := [.«区块链节点服务»],
        alternatives := [.«认定绕过控制», .«认定滥用优惠»] }] (sources := [118767])

-- 违约 · 区块链节点服务且违反本节时，平台有权暂停限制终止全部或部分访问或停用取消账号
def paragraph_119678 : Clause :=
  clause 119678 "4.47.(vi)" "45d5f92bc58aa77f" [
    express .provider .power .user [.«暂停限制终止全部或部分访问或停用取消账号»]
      { required := [.«区块链节点服务», .«违反本节»] }] (sources := [118767])

-- 清单 · 区块链节点服务时，平台有权随时无须通知修订非穷尽禁用清单、酌定所列用途认定
def paragraph_119712 : Clause :=
  clause 119712 "4.47.c)" "8d64a868e333247c" [
    express .provider .power .user [.«随时无须通知修订非穷尽禁用清单», .«酌定所列用途认定»] { required := [.«区块链节点服务»] },
    express .user .effect .provider [.«同意不用服务从事下列行为»]
      { required := [.«区块链节点服务»],
        alternatives := [.«使用服务», .«创建账户»] }]

-- 滥用 · 所列滥用受禁用清单约束
def paragraph_120228 : Clause :=
  clause 120228 "4.47.i" "1d02ba0d561257ca" [] (sources := [119712]) (reason := "所列滥用受禁用清单约束")

-- 挖掘 · 区块链节点服务时，用户不得文本数据挖掘或抓取
def paragraph_120267 : Clause :=
  clause 120267 "4.47.(i)@120267" "3c785230233f969f" [
    express .user .ban .provider [.«文本数据挖掘或抓取»]
      { required := [.«区块链节点服务»] } (ways := [.direct, .assist, .authorize, .allow])] (sources := [119712, 120228])

-- 负担 · 区块链节点服务时，用户不得造成过度负载有害干扰拦截侵占系统数据等
def paragraph_120354 : Clause :=
  clause 120354 "4.47.(ii)@120354" "902d0fd5ac4a5dff" [
    express .user .ban .provider [.«造成过度负载有害干扰拦截侵占系统数据等»]
      { required := [.«区块链节点服务»] }] (sources := [119712, 120228])

-- 程序 · 区块链节点服务时，用户不得传播上传有害程序材料
def paragraph_120612 : Clause :=
  clause 120612 "4.47.(iii)@120612" "19bbb9e2df92824d" [
    express .user .ban .provider [.«传播上传有害程序材料»]
      { required := [.«区块链节点服务»] }] (sources := [119712, 120228])

-- 安全 · 区块链节点服务时，用户不得尝试未授权访问
def paragraph_120757 : Clause :=
  clause 120757 "4.47.(iv)@120757" "591fd0bb3e5abf89" [
    express .user .ban .provider [.«尝试未授权访问»]
      { required := [.«区块链节点服务»] }] (sources := [119712, 120228])

-- 身份 · 区块链节点服务，排除有效具体授权时，用户不得使用第三方账号凭据
def paragraph_120952 : Clause :=
  clause 120952 "4.47.(v)@120952" "ca461e495d30e86d" [
    express .user .ban .provider [.«使用第三方账号凭据»]
      { required := [.«区块链节点服务»],
        excluded := [.«有效具体授权»] }] (sources := [119712, 120228])

-- 转让 · 区块链节点服务，排除法律规定或平台明确许可时，用户不得向第三方转账号访问或权利
def paragraph_121093 : Clause :=
  clause 121093 "4.47.(vi)@121093" "da03b26e6ce9f1b2" [
    express .user .ban .provider [.«向第三方转账号访问或权利»]
      { required := [.«区块链节点服务»],
        excluded := [.«法律规定», .«平台明确许可»] }] (sources := [119712, 120228])

-- 抓取 · 区块链节点服务时，用户不得获取抽取服务数据内容
def paragraph_121247 : Clause :=
  clause 121247 "4.47.ii" "02ff182d607d416c" [
    express .user .ban .provider [.«获取抽取服务数据内容»] { required := [.«区块链节点服务»] }] (sources := [119712])

-- 违法 · 区块链节点服务时，用户不得违反运营地法规或制裁
def paragraph_121336 : Clause :=
  clause 121336 "4.47.iii" "dea5becb37959c9e" [
    express .user .ban .provider [.«违反运营地法规或制裁»]
      { required := [.«区块链节点服务»] } (ways := [.direct, .assist])] (sources := [119712])

-- 他人 · 下列为侵害其他用户的行为
def paragraph_121561 : Clause :=
  clause 121561 "4.47.iv" "63e39a1b54c50f8d" [] (sources := [119712]) (reason := "下列为侵害其他用户的行为")

-- 干扰 · 区块链节点服务时，用户不得妨碍他人访问使用
def paragraph_121596 : Clause :=
  clause 121596 "4.47.(i)@121596" "171c3184d87aa87a" [
    express .user .ban .provider [.«妨碍他人访问使用»]
      { required := [.«区块链节点服务»] }] (sources := [119712, 121561])

-- 权利 · 区块链节点服务时，用户不得诽谤敲诈骚扰跟踪威胁或侵犯隐私知产等权利
def paragraph_121666 : Clause :=
  clause 121666 "4.47.(ii)@121666" "04d305bafe92853b" [
    express .user .ban .provider [.«诽谤敲诈骚扰跟踪威胁或侵犯隐私知产等权利»]
      { required := [.«区块链节点服务»] }] (sources := [119712, 121561])

-- 收集 · 区块链节点服务，排除适当同意时，用户不得收集他人信息含邮箱
def paragraph_121899 : Clause :=
  clause 121899 "4.47.(iii)@121899" "0addcbd23bf97888" [
    express .user .ban .provider [.«收集他人信息含邮箱»]
      { required := [.«区块链节点服务»],
        excluded := [.«适当同意»] }] (sources := [119712, 121561])

-- 欺诈 · 区块链节点服务时，用户不得欺诈平台用户他人或向平台提供虚假不准误导信息
def paragraph_122056 : Clause :=
  clause 122056 "4.47.v" "f52e8a25cd12ee80" [
    express .user .ban .provider [.«欺诈平台用户他人或向平台提供虚假不准误导信息»]
      { required := [.«区块链节点服务»] }] (sources := [119712])

-- 权利 · 下列确认涉及权属许可保证及数据承诺
def paragraph_122226 : Clause :=
  clause 122226 "4.47.d)" "16af4e6e4f2c0ac5" [] (reason := "下列确认涉及权属许可保证及数据承诺")

-- 归属 · 区块链节点服务，排除平台另以书面说明时，双方对应的效果为服务相关内容资料及选择编排等归平台或供应商
def paragraph_122266 : Clause :=
  clause 122266 "4.47.i@122266" "6af36189ebee056f" [
    express .parties .effect .provider [.«服务相关内容资料及选择编排等归平台或供应商»]
      { required := [.«区块链节点服务»],
        excluded := [.«平台另以书面说明»] }] (sources := [122226])

-- 组件 · 区块链节点服务且软件组件有单独许可且条款相反时，双方适用顺序为另行许可控制具体软件组件使用
def paragraph_122693 : Clause :=
  clause 122693 "4.47.ii@122693" "edbf2bc671f365c4" [
    express .parties .priority .provider [.«另行许可控制具体软件组件使用»]
      { required := [.«区块链节点服务», .«软件组件有单独许可», .«条款相反»] }
      (takesPriority := ["本节相反条款"]),
    express .parties .effect .provider [.«单独许可控制对应组件使用»]
      { required := [.«区块链节点服务», .«软件组件有单独许可»] }] (sources := [122226])
    (needs := ["本节相反条款", "组件单独许可"])

-- 许可 · 区块链节点服务且符合条款且所示预期用途且限内部业务时，用户可有限非独占不可转让全球使用
def paragraph_122986 : Clause :=
  clause 122986 "4.47.iii@122986" "2ec304f74334ea26" [
    express .user .permission .provider [.«有限非独占不可转让全球使用»]
      { required := [.«区块链节点服务», .«符合条款», .«所示预期用途», .«限内部业务»] },
    express .parties .effect .provider [.«不转其他权利利益»] { required := [.«区块链节点服务»] },
    express .user .ban .provider [.«复制分发修改衍生展示表演再发布下载存储传输等»]
      { required := [.«区块链节点服务»],
        excluded := [.«条款另规», .«附加条件另规», .«符合下列例外»] }] (sources := [122226])
    (needs := ["附加条件"])

-- 暂存 · 区块链节点服务且随访问查看附带时，用户可在内存临时存副本
def paragraph_123614 : Clause :=
  clause 123614 "4.47.(i)@123614" "402f1c93cc448f9d" [
    express .user .permission .provider [.«在内存临时存副本»] { required := [.«区块链节点服务», .«随访问查看附带»] },
    express .parties .effect .provider [.«符合下列例外»]
      { required := [.«区块链节点服务», .«随访问查看附带», .«内存临时副本»] }] (sources := [122986])

-- 缓存 · 区块链节点服务且自动缓存为增强显示时，用户可存储自动缓存文件
def paragraph_123742 : Clause :=
  clause 123742 "4.47.(ii)@123742" "080d49f0831fe188" [
    express .user .permission .provider [.«存储自动缓存文件»] { required := [.«区块链节点服务», .«自动缓存为增强显示»] },
    express .parties .effect .provider [.«符合下列例外»]
      { required := [.«区块链节点服务», .«自动缓存为增强显示»] }] (sources := [122986])

-- 社交 · 区块链节点服务且平台提供社交功能且操作受功能支持且符合条款时，用户可在社交功能内依约操作
def paragraph_123849 : Clause :=
  clause 123849 "4.47.(iii)@123849" "f07edb392c1c6b6f" [
    express .user .permission .provider [.«在社交功能内依约操作»]
      { required := [.«区块链节点服务», .«平台提供社交功能», .«操作受功能支持», .«符合条款»] },
    express .parties .effect .provider [.«符合下列例外»]
      { required := [.«区块链节点服务», .«平台提供社交功能», .«操作受功能支持», .«符合条款»] }] (sources := [122986])

-- 复制 · 后段制作副本禁令是否包含自动缓存分读
def paragraph_124046 : Clause :=
  clause 124046 "4.47.(i)@124046" "6dfb5976ff6d2935" [
    express .user .ban .provider [.«制作内容副本»]
      { required := [.«区块链节点服务»] } (reading := .allNodeCopies),
    express .user .ban .provider [.«制作内容副本»]
      { required := [.«区块链节点服务»],
        excluded := [.«符合下列例外»] } (reading := .exceptIncidental),
    express .user .ban .provider [.«修改内容副本»] { required := [.«区块链节点服务»] }] (sources := [123849])

-- 附文 · 区块链节点服务时，用户不得脱离配文单用软件图像音视频等
def paragraph_124106 : Clause :=
  clause 124106 "4.47.(ii)@124106" "cfdbf4a8c9d56b0d" [
    express .user .ban .provider [.«脱离配文单用软件图像音视频等»]
      { required := [.«区块链节点服务»] }] (sources := [123849])

-- 标记 · 区块链节点服务时，用户不得删除变更副本权利通知
def paragraph_124269 : Clause :=
  clause 124269 "4.47.(iii)@124269" "7c8218ef21021ef1" [
    express .user .ban .provider [.«删除变更副本权利通知»] { required := [.«区块链节点服务»] }] (sources := [123849])

-- 变动 · 区块链节点服务时，用户不得改动干扰服务技术权控界面广告商标等、利用服务发展推广业务产品无论获利
def paragraph_124413 : Clause :=
  clause 124413 "4.47.(iv)@124413" "def8a43dc48dbceb" [
    express .user .ban .provider [.«改动干扰服务技术权控界面广告商标等», .«利用服务发展推广业务产品无论获利»]
      { required := [.«区块链节点服务»] },
    express .user .ban .provider [.«制作分发推广实质部分内容索引»]
      { required := [.«区块链节点服务»],
        excluded := [.«平台授权»] },
    express .user .ban .provider [.«基于服务衍生创作不论获利»]
      { required := [.«区块链节点服务»],
        excluded := [.«平台明示书面许可»] }] (sources := [123849])

-- 中断 · 区块链节点服务时，平台声明免于承担持续无错保证
def paragraph_125316 : Clause :=
  clause 125316 "4.47.iv@125316" "e830ff29b428b983" [
    express .provider .disclaimer .user [.«持续无错保证»] { required := [.«区块链节点服务»] },
    express .provider .possibility .user [.«受技术等影响访问中断或交易延迟»] { required := [.«区块链节点服务»] },
    express .provider .effort .user [.«通常尽快恢复»]
      { required := [.«区块链节点服务»],
        alternatives := [.«发生错误», .«发生中断»] }] (sources := [122226])

-- 保证 · 下列各项均不保证
def paragraph_125807 : Clause :=
  clause 125807 "4.47.v@125807" "6239673232ea8f1c" [] (sources := [122226]) (reason := "下列各项均不保证")

-- 需求 · 区块链节点服务时，平台声明免于承担满足需要保证
def paragraph_125848 : Clause :=
  clause 125848 "4.47.(i)@125848" "297545d31ee669d3" [
    express .provider .disclaimer .user [.«满足需要保证»]
      { required := [.«区块链节点服务»] }] (sources := [125807])

-- 持续 · 区块链节点服务时，平台声明免于承担不中断及时安全无错保证
def paragraph_125894 : Clause :=
  clause 125894 "4.47.(ii)@125894" "04b12c12f4b86f29" [
    express .provider .disclaimer .user [.«不中断及时安全无错保证»]
      { required := [.«区块链节点服务»] }] (sources := [125807])

-- 结果 · 区块链节点服务时，平台声明免于承担结果准确可靠保证
def paragraph_125988 : Clause :=
  clause 125988 "4.47.(iii)@125988" "761e934a163485ae" [
    express .provider .disclaimer .user [.«结果准确可靠保证»]
      { required := [.«区块链节点服务»] }] (sources := [125807])

-- 质量 · 区块链节点服务时，平台声明免于承担内容质量符合预期保证
def paragraph_126089 : Clause :=
  clause 126089 "4.47.(iv)@126089" "2d1ec4621a2b9b1e" [
    express .provider .disclaimer .user [.«内容质量符合预期保证»] { required := [.«区块链节点服务»] },
    express .user .liability .provider [.«在线信息交易固有风险»] { required := [.«区块链节点服务»] },
    express .user .ban .group [.«就安全事件追究平台或供应商»]
      { required := [.«区块链节点服务»],
        excluded := [.«平台重大过失导致»] }] (sources := [125807])

-- 数据 · 下列关于客户数据的声明保证
def paragraph_126422 : Clause :=
  clause 126422 "4.47.vi" "ae4bd9980590b349" [] (sources := [122226]) (reason := "下列关于客户数据的声明保证")

-- 授权 · 区块链节点服务时，用户应确保已获得并将取得数据提供全部权限同意
def paragraph_126463 : Clause :=
  clause 126463 "4.47.(i)@126463" "61c43738daf92978" [
    express .user .duty .provider [.«确保已获得并将取得数据提供全部权限同意»] { required := [.«区块链节点服务»] },
    express .user .duty .provider [.«取得向平台披露转移的个人明示同意»]
      { required := [.«区块链节点服务», .«客户数据含个人信息»] }] (sources := [126422])

-- 数据 · 区块链节点服务时，用户应保证客户数据目前未来不侵害第三方知产等权益
def paragraph_126918 : Clause :=
  clause 126918 "4.47.(ii)@126918" "675f1a3ee0e166cf" [
    express .user .duty .provider [.«保证客户数据目前未来不侵害第三方知产等权益»]
      { required := [.«区块链节点服务»] }] (sources := [126422])

-- 受益 · 区块链节点服务时，双方对应的效果为本节为平台及供应合作方利益含Web3Technologies
def paragraph_127105 : Clause :=
  clause 127105 "4.47.e)" "e0348c78f108f3e6" [
    express .parties .effect .provider [.«本节为平台及供应合作方利益含Web3Technologies»]
      { required := [.«区块链节点服务»] },
    express .external .power .user [.«同平台范围援引执行本节»] { required := [.«区块链节点服务»] }]

-- 可用 · 平台有权酌情提供生成式模型应用开发相关ModelStudio
def paragraph_127515 : Clause :=
  clause 127515 "@127515" "120a838da1617bcf" [
    express .provider .power .user [.«酌情提供生成式模型应用开发相关ModelStudio»]]

-- 适用 · ModelStudio，购买云产品或使用云产品时，用户对应的效果为同意下列内容
def paragraph_127882 : Clause :=
  clause 127882 "4.48.1" "715abb4137d5e91d" [
    express .user .effect .provider [.«同意下列内容»]
      { required := [.«ModelStudio»],
        alternatives := [.«购买云产品», .«使用云产品»] }]

-- 角色 · ModelStudio时，用户应接受下列限制并使终端用户同意
def paragraph_127968 : Clause :=
  clause 127968 "4.48.1.a)" "450f0d68a4d7fd8c" [
    express .user .duty .provider [.«接受下列限制并使终端用户同意»] { required := [.«ModelStudio»] },
    express .parties .priority .provider [.«下列角色界定优先»]
      { required := [.«ModelStudio», .«存在相反条款»] }
      (takesPriority := ["本产品条款相反规定"])] (sources := [127882])
    (needs := ["本产品条款相反规定"])

-- 指导 · ModelStudio时，双方对应的效果为平台不视为指导诱使授权促成或帮助违规作为不作为
def paragraph_128179 : Clause :=
  clause 128179 "4.48.1(1)" "4f8469d72bb28e0e" [
    express .parties .effect .provider [.«平台不视为指导诱使授权促成或帮助违规作为不作为»]
      { required := [.«ModelStudio»] }] (sources := [127968])

-- 意图 · ModelStudio时，双方对应的效果为平台不视为就违规具有共同意图或方案
def paragraph_128232 : Clause :=
  clause 128232 "4.48.1(2)" "40da4b243760b0bc" [
    express .parties .effect .provider [.«平台不视为就违规具有共同意图或方案»]
      { required := [.«ModelStudio»] }] (sources := [127968])

-- 教唆 · ModelStudio时，双方对应的效果为平台不视为教唆共谋或故意协助违规
def paragraph_128337 : Clause :=
  clause 128337 "4.48.1(3)" "ac1ca328f5761c8d" [
    express .parties .effect .provider [.«平台不视为教唆共谋或故意协助违规»]
      { required := [.«ModelStudio»] }] (sources := [127968])

-- 许可 · ModelStudio时，双方对应的效果为平台不视为同意用户或终端用户违规作为不作为
def paragraph_128509 : Clause :=
  clause 128509 "4.48.1(4)" "81bfbff85bd72856" [
    express .parties .effect .provider [.«平台不视为同意用户或终端用户违规作为不作为»]
      { required := [.«ModelStudio»] }] (sources := [127968])

-- 内容 · ModelStudio时，双方对应的效果为上传传输材料含模型权重及输入输出均为会员内容、平台仅为用户并代表用户处理会员内容
def paragraph_128665 : Clause :=
  clause 128665 "4.48.1(4).b)" "7da50f4cb8c8c5ba" [
    express .parties .effect .provider [.«上传传输材料含模型权重及输入输出均为会员内容», .«平台仅为用户并代表用户处理会员内容»]
      { required := [.«ModelStudio»] },
    express .user .duty .provider [.«遵守会员内容条款», .«负责适用数据保护合规», .«保证已获使用披露转移会员内容所需同意»]
      { required := [.«ModelStudio»] },
    express .user .permission .provider [.«提供输入接收输出»] { required := [.«ModelStudio»] },
    express .otherUser .permission .provider [.«提供输入接收输出»]
      { required := [.«ModelStudio», .«为终端用户»] }]
    (needs := ["国际站会员协议@ACU"])

-- 基础 · ModelStudio时，双方对应的效果为独立于条款或购用前形成的基础知产归平台或相应第三方许可人
def paragraph_129807 : Clause :=
  clause 129807 "4.48.1(4).c)" "c04ce643e7e6e95d" [
    express .parties .effect .provider [.«独立于条款或购用前形成的基础知产归平台或相应第三方许可人»]
      { required := [.«ModelStudio»] }]
    (needs := ["会员协议知产定义@ACU"])

-- 限制 · 以下限制分及材料标记技术和竞品用途
def paragraph_130609 : Clause :=
  clause 130609 "4.48.1(4).d)" "ec87865bb438ef7c" [] (reason := "以下限制分及材料标记技术和竞品用途")

-- 标记 · ModelStudio时，用户不得删除变更材料副本权利通知
def paragraph_130627 : Clause :=
  clause 130627 "4.48.1(4).(i)" "23cc0f70219df39b" [
    express .user .ban .provider [.«删除变更材料副本权利通知»]
      { required := [.«ModelStudio»] }] (sources := [130609])

-- 变动 · ModelStudio时，用户不得改动干扰底层技术权控界面广告商标等
def paragraph_130766 : Clause :=
  clause 130766 "4.48.1(4).(ii)" "9b4d2579a66f095b" [
    express .user .ban .provider [.«改动干扰底层技术权控界面广告商标等»]
      { required := [.«ModelStudio»] }] (sources := [130609])

-- 逆向 · ModelStudio时，用户不得逆向工程反编译或反汇编
def paragraph_131114 : Clause :=
  clause 131114 "4.48.1(4).(iii)" "45503767512b034b" [
    express .user .ban .provider [.«逆向工程反编译或反汇编»]
      { required := [.«ModelStudio»] }] (sources := [130609])

-- 索引 · ModelStudio，排除平台明确授权时，用户不得制作分发推广实质部分内容索引
def paragraph_131207 : Clause :=
  clause 131207 "4.48.1(4).(iv)" "e6b0dde139db88f9" [
    express .user .ban .provider [.«制作分发推广实质部分内容索引»]
      { required := [.«ModelStudio»],
        excluded := [.«平台明确授权»] }] (sources := [130609])

-- 竞争 · ModelStudio，排除平台明确授权时，用户不得转售服务或模型、用服务模型或输出开发训练与平台或关联方竞争的产品服务
def paragraph_131371 : Clause :=
  clause 131371 "4.48.1(4).(v)" "5e68206162697f88" [
    express .user .ban .provider [.«转售服务或模型», .«用服务模型或输出开发训练与平台或关联方竞争的产品服务»]
      { required := [.«ModelStudio»],
        excluded := [.«平台明确授权»] }] (sources := [130609])

-- 输出 · ModelStudio时，平台对应的效果为不主张输出知识产权所有权
def paragraph_131695 : Clause :=
  clause 131695 "4.48.1(4).e)" "6445f1c18139e1e3" [
    express .provider .effect .user [.«不主张输出知识产权所有权»] { required := [.«ModelStudio»] },
    express .user .permission .provider [.«使用输入输出»]
      { required := [.«ModelStudio», .«符合适用法律», .«符合协议», .«符合平台规则»] },
    express .parties .effect .provider [.«所含基础知产仍归平台或关联方»]
      { required := [.«ModelStudio», .«输出含平台基础知产»] },
    express .user .duty .provider [.«保证自己和终端用户提供使用及平台代处理不侵权»] { required := [.«ModelStudio»] },
    express .user .liability .provider [.«双方使用输入输出所生争议»] { required := [.«ModelStudio»] },
    express .provider .ban .user [.«用会员内容开发或改进本服务模型»]
      { required := [.«ModelStudio»],
        excluded := [.«另行同意模型改进»] }]

-- 外部 · ModelStudio且数据模型应用或组件另有许可时，双方对应的效果为另行许可并行适用
def paragraph_132579 : Clause :=
  clause 132579 "4.48.1(4).f)" "86afbd7b8be2c0b7" [
    express .parties .effect .provider [.«另行许可并行适用»]
      { required := [.«ModelStudio», .«数据模型应用或组件另有许可»] },
    express .user .advice .provider [.«事先审阅接受遵守第三方条款»] { required := [.«ModelStudio», .«选用第三方服务»] },
    express .user .duty .provider [.«自行寻找最新条款并于使用前接受», .«评估是否需备案审批»]
      { required := [.«ModelStudio», .«选用第三方服务»] },
    express .provider .disclaimer .user [.«页面条款最新准确保证», .«第三方准确可靠行为性能保证»]
      { required := [.«ModelStudio»] },
    express .user .liability .provider [.«所选服务各后果含安全侵权风险»]
      { required := [.«ModelStudio», .«选用第三方服务»] },
    express .user .permission .provider [.«直接联系第三方»] { required := [.«ModelStudio»] },
    express .provider .power .user [.«不预告暂停终止或下架第三方服务»]
      { required := [.«ModelStudio»],
        alternatives := [.«监管要求», .«平台合理裁量»] }]
    (needs := ["第三方条款政策许可"])

-- 条件 · 以下关于服务可用性和使用风险
def paragraph_134385 : Clause :=
  clause 134385 "4.48.1(4).g)" "c31892fb3b5c5b3c" [] (reason := "以下关于服务可用性和使用风险")

-- 可用 · ModelStudio时，平台可能受地域网络流量存储等限制
def paragraph_134420 : Clause :=
  clause 134420 "4.48.1(4).(i)@134420" "958ab2887a26171c" [
    express .provider .possibility .user [.«受地域网络流量存储等限制»]
      { required := [.«ModelStudio»] }] (sources := [134385])

-- 处置 · 以下情形可酌情停限服务或移除相关内容
def paragraph_134644 : Clause :=
  clause 134644 "4.48.1(4).(ii)@134644" "64914c58fa71d596" [] (sources := [134385]) (reason := "以下情形可酌情停限服务或移除相关内容")

-- 法律 · ModelStudio且适用法要求时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_134915 : Clause :=
  clause 134915 "4.48.1(4).(i)@134915" "caebcbf163b3a82b" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«ModelStudio», .«适用法要求»] }] (sources := [134644])

-- 程序 · ModelStudio，涉及未决诉讼调查或政府程序或平台认为法律监管风险增高时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_134950 : Clause :=
  clause 134950 "4.48.1(4).(ii)@134950" "93400301af18a4a1" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«ModelStudio»],
        alternatives := [.«涉及未决诉讼调查或政府程序», .«平台认为法律监管风险增高»] }] (sources := [134644])

-- 支持 · ModelStudio且服务商无法支持使用时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_135214 : Clause :=
  clause 135214 "4.48.1(4).(iii)@135214" "690a63d58ca8c793" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«ModelStudio», .«服务商无法支持使用»] }] (sources := [134644])

-- 规避 · ModelStudio，认定绕过控制或认定滥用优惠时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_135301 : Clause :=
  clause 135301 "4.48.1(4).(iv)@135301" "637e584755ec22e0" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«ModelStudio»],
        alternatives := [.«认定绕过控制», .«认定滥用优惠»] }] (sources := [134644])

-- 违约 · ModelStudio，违反产品条款或认定可能违反产品条款时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_135492 : Clause :=
  clause 135492 "4.48.1(4).(v)@135492" "a1022e0b49355703" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«ModelStudio»],
        alternatives := [.«违反产品条款», .«认定可能违反产品条款»] }] (sources := [134644])

-- 自动 · ModelStudio时，平台有权设置自动检测等安全机制
def paragraph_135643 : Clause :=
  clause 135643 "4.48.1(4).(iii)@135643" "78e26aa728fbd413" [
    express .provider .power .user [.«设置自动检测等安全机制»] { required := [.«ModelStudio»] },
    express .provider .disclaimer .user [.«机制构成内容合规适当保证»] { required := [.«ModelStudio»] },
    express .user .effect .provider [.«确认请求调整检测阈值有风险»] { required := [.«ModelStudio»] },
    express .user .liability .provider [.«输入输出提供使用责任及损害»]
      { required := [.«ModelStudio»] }] (sources := [134385])

-- 备份 · ModelStudio时，平台可能酌情提供备份工具服务、未标删除仍可能移除或无法访问数据
def paragraph_136320 : Clause :=
  clause 136320 "4.48.1(4).(iv)@136320" "da2b7979d358cbcb" [
    express .provider .possibility .user [.«酌情提供备份工具服务», .«未标删除仍可能移除或无法访问数据»]
      { required := [.«ModelStudio»] },
    express .user .duty .provider [.«始终独自采取适当冗余备份措施»]
      { required := [.«ModelStudio»] }] (sources := [134385])

-- 特征 · 以下为模型输出特点
def paragraph_136899 : Clause :=
  clause 136899 "4.48.1(4).(v)@136899" "a251911525bc9f4c" [] (sources := [134385]) (reason := "以下为模型输出特点")

-- 预期 · ModelStudio时，平台可能输出含不当或非预期元素
def paragraph_136996 : Clause :=
  clause 136996 "4.48.1(4).(i)@136996" "2f8bbca2a914f4b4" [
    express .provider .possibility .user [.«输出含不当或非预期元素»]
      { required := [.«ModelStudio»] }] (sources := [136899])

-- 重复 · ModelStudio时，平台可能输出不唯一
def paragraph_137046 : Clause :=
  clause 137046 "4.48.1(4).(ii)@137046" "b95b4bb5d43eac6b" [
    express .provider .possibility .user [.«输出不唯一»]
      { required := [.«ModelStudio»] }] (sources := [136899])

-- 他人 · 文中所称此前让与须和不主张权利的表述另核
def paragraph_137087 : Clause :=
  clause 137087 "4.48.1(4).(iii)@137087" "f194c18f058ae55d" [
    express .provider .possibility .user [.«不同用户输出相似或相同»] { required := [.«ModelStudio»] },
    express .parties .effect .provider [.«他人请求所得不属本用户输出且前述让与不及他人输出»]
      { required := [.«ModelStudio»] }] (sources := [136899, 131695])

-- 选取 · ModelStudio时，用户承担的责任为自行选择取得适用数据模型算法
def paragraph_137341 : Clause :=
  clause 137341 "4.48.1(4).(i)@137341" "39c267e6328fbb0f" [
    express .user .liability .provider [.«自行选择取得适用数据模型算法»]
      { required := [.«ModelStudio»] }] (sources := [137087])

-- 训练 · ModelStudio时，用户承担的责任为数据建模训练含参数设定
def paragraph_137461 : Clause :=
  clause 137461 "4.48.1(4).(ii)@137461" "000493c24cb717d3" [
    express .user .liability .provider [.«数据建模训练含参数设定»]
      { required := [.«ModelStudio»] }] (sources := [137087])

-- 资料 · 以下涉及所有经服务提供的信息材料
def paragraph_137595 : Clause :=
  clause 137595 "4.48.1(4).(vi)" "c3cb402ba0380b70" [] (sources := [134385]) (reason := "以下涉及所有经服务提供的信息材料")

-- 咨询 · ModelStudio时，双方对应的效果为不构成或替代专业医疗法律等建议或可靠准确信息
def paragraph_137677 : Clause :=
  clause 137677 "4.48.1(4).(i)@137677" "072a0b8b7244c67f" [
    express .parties .effect .provider [.«不构成或替代专业医疗法律等建议或可靠准确信息»] { required := [.«ModelStudio»] },
    express .user .ban .provider [.«视为专业可靠建议»]
      { required := [.«ModelStudio»] }] (sources := [137595])

-- 决策 · ModelStudio时，用户不得用作专业医疗法律商业财务决策依据
def paragraph_137827 : Clause :=
  clause 137827 "4.48.1(4).(ii)@137827" "9957e30bc30cabee" [
    express .user .ban .provider [.«用作专业医疗法律商业财务决策依据»]
      { required := [.«ModelStudio»] }] (sources := [137595])

-- 风险 · ModelStudio时，双方对应的效果为无意用于受管制危险关键场景、不代表平台立场不确定偏差有无或完整解释预测
def paragraph_137944 : Clause :=
  clause 137944 "4.48.1(4).(iii)@137944" "52495e64998a1a6f" [
    express .parties .effect .provider [.«无意用于受管制危险关键场景», .«不代表平台立场不确定偏差有无或完整解释预测»]
      { required := [.«ModelStudio»] },
    express .user .advice .provider [.«结合用途独立评估»]
      { required := [.«ModelStudio»] }] (sources := [137595])

-- 保证 · ModelStudio且法律允许时，平台声明免于承担访问使用知产内容安全合规准确适用性无害等全部保证
def paragraph_138551 : Clause :=
  clause 138551 "4.48.1(4).(vii)" "4b50137d9df92b62" [
    express .provider .disclaimer .user [.«访问使用知产内容安全合规准确适用性无害等全部保证»]
      { required := [.«ModelStudio», .«法律允许»] },
    express .provider .disclaimer .user [.«使用所涉责任损失»]
      { required := [.«ModelStudio»] }] (sources := [134385])

-- 跨境 · ModelStudio时，平台对应的效果为在平台关联方或分包商设施所在国传存处理
def paragraph_139641 : Clause :=
  clause 139641 "4.48.1(4).(viii)" "8b9f78d58775322a" [
    express .provider .effect .user [.«在平台关联方或分包商设施所在国传存处理»] { required := [.«ModelStudio»] },
    express .provider .possibility .user [.«需跨境传输»] { required := [.«ModelStudio»] },
    express .user .effect .provider [.«确认境外传输处理为提供服务所必需»] { required := [.«ModelStudio»] },
    express .provider .permission .user [.«依产品条款代为传输存储处理会员内容以提供服务»]
      { required := [.«ModelStudio»] }] (sources := [134385])

-- 记录 · ModelStudio时，用户对应的效果为系统生成的通信消息文件记录均视为有效准确真实有终局约束力不论系统是否在新加坡
def paragraph_140392 : Clause :=
  clause 140392 "4.48.1(4).(ix)" "9567f77106a8e099" [
    express .user .effect .provider [.«系统生成的通信消息文件记录均视为有效准确真实有终局约束力不论系统是否在新加坡»]
      { required := [.«ModelStudio»] }] (sources := [134385])

-- 保证 · 用户就授权与使用合规作下列保证
def paragraph_140736 : Clause :=
  clause 140736 "4.48.1(4).h)" "0f1d6e2b5b1b0b64" [] (reason := "用户就授权与使用合规作下列保证")

-- 授权 · ModelStudio时，用户应保证已获所需全部权利许可批准同意、遵守购用各地适用法律
def paragraph_140771 : Clause :=
  clause 140771 "4.48.1(4).(i)@140771" "5163531a5d927f5b" [
    express .user .duty .provider [.«保证已获所需全部权利许可批准同意», .«遵守购用各地适用法律»]
      { required := [.«ModelStudio»] },
    express .user .liability .provider [.«使用服务输入输出及依赖整合产品的责任风险»]
      { required := [.«ModelStudio»] }] (sources := [140736])

-- 传播 · ModelStudio时，用户不得制造传播虚假信息或其他法禁内容
def paragraph_141233 : Clause :=
  clause 141233 "4.48.1(4).(ii)@141233" "668d02d8a9f48e04" [
    express .user .ban .provider [.«制造传播虚假信息或其他法禁内容»] { required := [.«ModelStudio»] },
    express .user .duty .provider [.«显著标识输出含传播时加水印或声明»]
      { required := [.«ModelStudio», .«适用法律要求标识»] }] (sources := [140736])

-- 工具 · ModelStudio时，用户承担的责任为自有或添加插件工具应用软件可用安全合规
def paragraph_141606 : Clause :=
  clause 141606 "4.48.1(4).(iii)@141606" "f961a5ca38f8b6bd" [
    express .user .liability .provider [.«自有或添加插件工具应用软件可用安全合规»]
      { required := [.«ModelStudio»] }] (sources := [140736])

-- 补偿 · ModelStudio且违反模型平台条款引致损害时，用户应不可撤销赔偿平台关联方责任损害费用
def paragraph_141794 : Clause :=
  clause 141794 "4.48.1(4).(iv)@141794" "f0a98ddac2d3d5e0" [
    express .user .duty .group [.«不可撤销赔偿平台关联方责任损害费用»]
      { required := [.«ModelStudio», .«违反模型平台条款引致损害»] }] (sources := [140736])

-- 推理 · ModelStudio时，双方对应的效果为平台列出市场第三方推理服务
def paragraph_142027 : Clause :=
  clause 142027 "4.48.2" "8d59cabe94d88fc6" [
    express .parties .effect .provider [.«平台列出市场第三方推理服务»] { required := [.«ModelStudio»] },
    express .user .effect .provider [.«接受下列条件»] { required := [.«ModelStudio», .«购买市场第三方推理»] }]

-- 市场 · ModelStudio且购买市场第三方推理时，用户对应的效果为受所列或控制台条款约束
def paragraph_142301 : Clause :=
  clause 142301 "4.48.2.a)" "d46fd57f1081a979" [
    express .user .effect .provider [.«受所列或控制台条款约束»] { required := [.«ModelStudio», .«购买市场第三方推理»] },
    express .parties .effect .provider [.«会员市场增补适用», .«平台订约主体为开票方»]
      { required := [.«ModelStudio», .«购买市场第三方推理»] },
    express .parties .priority .provider [.«会员市场增补优先»]
      { required := [.«ModelStudio», .«购买市场第三方推理», .«相反条款»] }
      (takesPriority := ["会员协议", "产品条款"])] (sources := [142027])
    (needs := ["会员协议", "产品条款", "国际站会员含市场增补@ACU", "模型控制台条款"])

-- 角色 · ModelStudio且购买市场第三方推理且首用所列服务时，平台可代建市场角色并查找使用服务
def paragraph_142711 : Clause :=
  clause 142711 "4.48.2.b)" "2c18abbf67d92aa3" [
    express .provider .permission .user [.«代建市场角色并查找使用服务»]
      { required := [.«ModelStudio», .«购买市场第三方推理», .«首用所列服务»] },
    express .provider .permission .user [.«向相应供应商分享使用信息»]
      { required := [.«ModelStudio», .«购买市场第三方推理»],
        excluded := [.«属会员内容»] },
    express .external .duty .user [.«提供其服务技术支持»]
      { required := [.«ModelStudio», .«购买市场第三方推理»] }] (sources := [142027])

-- 责任 · ModelStudio且购买市场第三方推理时，平台声明免于承担服务质量适用性不侵权及成交能力等
def paragraph_143168 : Clause :=
  clause 143168 "4.48.2.c)" "049fb6f69b748763" [
    express .provider .disclaimer .user [.«服务质量适用性不侵权及成交能力等»]
      { required := [.«ModelStudio», .«购买市场第三方推理»] },
    express .user .liability .provider [.«购用全部风险»] { required := [.«ModelStudio», .«购买市场第三方推理»] },
    express .user .duty .provider [.«验证所用服务的数据保护合规»] { required := [.«ModelStudio», .«购买市场第三方推理»] },
    express .parties .effect .provider [.«对第三方推理处理的个资平台不担任处理者或控制者»]
      { required := [.«ModelStudio», .«购买市场第三方推理»] }] (sources := [142027])

-- 邮件 · 购访问或使用阿里邮箱或请求提供阿里邮箱或选择启用邮箱功能时，用户对应的效果为接受下列条件
def paragraph_143930 : Clause :=
  clause 143930 "@143930" "a10b8e048cccc67a" [
    express .user .effect .provider [.«接受下列条件»]
      { alternatives := [.«购访问或使用阿里邮箱», .«请求提供阿里邮箱», .«选择启用邮箱功能»] }]

-- 域名 · 阿里邮箱时，用户应限用合法持有且获平台批准域名、遵照要求配置
def paragraph_144151 : Clause :=
  clause 144151 "4.49.a)" "d00680f4a8e611b3" [
    express .user .duty .provider [.«限用合法持有且获平台批准域名», .«遵照要求配置»] { required := [.«阿里邮箱»] },
    express .provider .power .user [.«暂停或终止服务»]
      { required := [.«阿里邮箱», .«更改域名配置后不再合规»] }] (sources := [143930])

-- 权利 · 阿里邮箱时，用户应保证域名权利无负担且期内可合法持有管理
def paragraph_144640 : Clause :=
  clause 144640 "4.49.b)" "3a54534bdb0b0c4f" [
    express .user .duty .provider [.«保证域名权利无负担且期内可合法持有管理»] { required := [.«阿里邮箱»] },
    express .user .possibility .provider [.«可能不能用邮箱»] { required := [.«阿里邮箱», .«无法使用域名»] },
    express .provider .disclaimer .user [.«无法使用邮箱责任»] { required := [.«阿里邮箱», .«无法使用域名»] }]

-- 功能 · 阿里邮箱时，平台可能存在规格限制、可能合理努力提供安全可用功能
def paragraph_145127 : Clause :=
  clause 145127 "4.49.c)" "98b42a3af194abfc" [
    express .provider .possibility .user [.«存在规格限制», .«可能合理努力提供安全可用功能»] { required := [.«阿里邮箱»] },
    express .parties .effect .provider [.«无措施保证绝对安全»] { required := [.«阿里邮箱»] }]

-- 责任 · 用户独自负责下列措施
def paragraph_145628 : Clause :=
  clause 145628 "4.49.d)" "2d83aa100cdb42f4" [] (reason := "用户独自负责下列措施")

-- 密码 · 阿里邮箱时，用户应设置足够复杂的密码
def paragraph_145679 : Clause :=
  clause 145679 "4.49.(i)" "63d154fd77814ef3" [
    express .user .duty .provider [.«设置足够复杂的密码»] { required := [.«阿里邮箱»] }] (sources := [145628])

-- 演练 · 阿里邮箱时，用户应定期开展安全演练
def paragraph_145731 : Clause :=
  clause 145731 "4.49.(ii)" "7720f97cec6352d8" [
    express .user .duty .provider [.«定期开展安全演练»] { required := [.«阿里邮箱»] }] (sources := [145628])

-- 备份 · 阿里邮箱时，用户应定期备份数据
def paragraph_145814 : Clause :=
  clause 145814 "4.49.(iii)" "7bbc77b81908adb9" [
    express .user .duty .provider [.«定期备份数据»] { required := [.«阿里邮箱»] }] (sources := [145628])

-- 功能 · 阿里邮箱时，用户应按需启用保护功能
def paragraph_145848 : Clause :=
  clause 145848 "4.49.(iv)" "6b4dc2f2cd96d597" [
    express .user .duty .provider [.«按需启用保护功能»] { required := [.«阿里邮箱»] }] (sources := [145628])

-- 通知 · 阿里邮箱时，用户应定期及时关注平台通知提示
def paragraph_145946 : Clause :=
  clause 145946 "4.49.(v)" "1db460f7564643e4" [
    express .user .duty .provider [.«定期及时关注平台通知提示»] { required := [.«阿里邮箱»] }] (sources := [145628])

-- 措施 · 阿里邮箱时，用户应及时实施升级改密等必要保护措施
def paragraph_146052 : Clause :=
  clause 146052 "4.49.(vi)" "e2bb0c240eec694e" [
    express .user .duty .provider [.«及时实施升级改密等必要保护措施»]
      { required := [.«阿里邮箱»] }] (sources := [145628])

-- 凭证 · 阿里邮箱时，用户应确保令牌密码完整保密
def paragraph_146234 : Clause :=
  clause 146234 "4.49.e)" "631aa68a3cfb3f39" [
    express .user .duty .provider [.«确保令牌密码完整保密»] { required := [.«阿里邮箱»] },
    express .user .liability .provider [.«未妥善维护保护导致的全部损失后果»] { required := [.«阿里邮箱»] }]

-- 到期 · 阿里邮箱，排除授权经销分销客户或终端用户时，用户应已购期结束前付清
def paragraph_146528 : Clause :=
  clause 146528 "4.49.f)" "03f56b892f63c6d8" [
    express .user .duty .provider [.«已购期结束前付清»]
      { required := [.«阿里邮箱»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .permission .provider [.«按指定条件流程申请续期»] { required := [.«阿里邮箱»] },
    express .parties .effect .provider [.«到期终止服务»]
      { required := [.«阿里邮箱», .«服务到期»],
        excluded := [.«续订», .«授权经销分销客户或终端用户»] },
    express .provider .power .user [.«不再征询即关闭账号»]
      { required := [.«阿里邮箱», .«服务到期»],
        excluded := [.«续订», .«授权经销分销客户或终端用户»] },
    express .provider .power .user [.«酌情删除账号全部数据»]
      { required := [.«阿里邮箱», .«关闭后十日内未续»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .possibility .user [.«删除可能不可逆»] { required := [.«阿里邮箱», .«邮箱数据已删»] },
    express .user .liability .provider [.«邮箱数据删除后果»]
      { required := [.«阿里邮箱», .«邮箱数据已删»] }] (sources := [2410])
    (needs := ["续订流程条件"])

-- 行为 · 验证码服务且已在相应产品启用时，平台可为提供人机区分等功能收集分析终端点击移动按键及浏览器行为
def paragraph_147370 : Clause :=
  clause 147370 "4.50.a)" "3ee00bb93652ca2f" [
    express .provider .permission .user [.«为提供人机区分等功能收集分析终端点击移动按键及浏览器行为»]
      { required := [.«验证码服务», .«已在相应产品启用»] },
    express .user .duty .provider [.«自费承担适用法规合规并保证必要隐私告知和同意»] { required := [.«验证码服务»] }]

-- 参考 · 验证码服务时，双方对应的效果为仅供独立判断人机参考
def paragraph_148458 : Clause :=
  clause 148458 "4.50.b)" "0773dd1f24e77c89" [
    express .parties .effect .provider [.«仅供独立判断人机参考»] { required := [.«验证码服务»] },
    express .user .liability .provider [.«依赖结果风险»] { required := [.«验证码服务»] }]

-- 兼容 · 验证码服务时，用户应自行确定系统兼容性
def paragraph_148774 : Clause :=
  clause 148774 "4.50.c)" "cff395b889934cb1" [
    express .user .duty .provider [.«自行确定系统兼容性»] { required := [.«验证码服务»] },
    express .provider .disclaimer .user [.«与其他系统产品服务互操作保证»] { required := [.«验证码服务»] }]

-- 范围 · 数据库专家服务时，双方对应的效果为依工作说明或服务附录提供建议咨询
def paragraph_149101 : Clause :=
  clause 149101 "4.51.a)" "4be4e66fc86d0dc7" [
    express .parties .effect .provider [.«依工作说明或服务附录提供建议咨询»]
      { required := [.«数据库专家服务»] }]
    (needs := ["工作说明书", "服务附录"])

-- 法律 · 数据库专家服务时，平台对应的效果为不提供法律或合规建议
def paragraph_149300 : Clause :=
  clause 149300 "4.51.b)" "1ce51b0949b377fc" [
    express .provider .effect .user [.«不提供法律或合规建议»] { required := [.«数据库专家服务»] },
    express .user .duty .provider [.«自行评估监管法律合规»] { required := [.«数据库专家服务»] }]

-- 内容 · 数据库专家服务时，双方对应的效果为自有或获第三方许可交付材料属用户内容
def paragraph_149532 : Clause :=
  clause 149532 "4.51.c)" "e08ad836d21d64b3" [
    express .parties .effect .provider [.«自有或获第三方许可交付材料属用户内容»] { required := [.«数据库专家服务»] },
    express .user .duty .provider [.«保证权限充足»] { required := [.«数据库专家服务», .«提供内容访问»] }]

-- 优先 · 数据库专家服务且与本节冲突时，双方适用顺序为工作说明或服务附录优先
def paragraph_149816 : Clause :=
  clause 149816 "4.51.d)" "b8970c3cdd35d7e4" [
    express .parties .priority .provider [.«工作说明或服务附录优先»]
      { required := [.«数据库专家服务», .«与本节冲突»] }
      (takesPriority := ["第四点五十一条"])]
    (needs := ["第四点五十一条", "工作说明书", "服务附录"])

-- 代理 · 性能测试且为提供性能测试时，平台可以用户名义访问其或第三方环境取信息并行使必要权限
def paragraph_150029 : Clause :=
  clause 150029 "4.52.a)" "25cf46b971e8bcbf" [
    express .provider .permission .user [.«以用户名义访问其或第三方环境取信息并行使必要权限»]
      { required := [.«性能测试», .«为提供性能测试»] }]

-- 授权 · 性能测试时，用户应遵守适用法规并取得必要授权许可、确保完全拥有对象或取得相关第三方必要同意授权
def paragraph_150492 : Clause :=
  clause 150492 "4.52.b)" "d643b45297127258" [
    express .user .duty .provider [.«遵守适用法规并取得必要授权许可», .«确保完全拥有对象或取得相关第三方必要同意授权»]
      { required := [.«性能测试»] },
    express .provider .noDuty .user [.«与第三方签协议»] { required := [.«性能测试»] }]

-- 风险 · 性能测试时，用户承担的责任为性能可用及数据损坏丢失等固有风险
def paragraph_151139 : Clause :=
  clause 151139 "4.52.c)" "7a6fe9ecb8ac5d75" [
    express .user .liability .provider [.«性能可用及数据损坏丢失等固有风险»] { required := [.«性能测试»] },
    express .user .advice .provider [.«审慎选择目标»] { required := [.«性能测试»] }]

-- 数据 · 性能测试时，平台对应的效果为依指令记录过程和结果
def paragraph_151508 : Clause :=
  clause 151508 "4.52.d)" "bd1bd6d52b1364e2" [
    express .provider .effect .user [.«依指令记录过程和结果»] { required := [.«性能测试»] },
    express .parties .effect .provider [.«仅供独立评估参考»] { required := [.«性能测试»] },
    express .user .liability .provider [.«依赖所收数据及结果的风险»] { required := [.«性能测试»] }]

-- 范围 · 云工作区时，双方对应的效果为含弹性桌面应用流及云手机
def paragraph_152141 : Clause :=
  clause 152141 "4.53.a)" "7dfcf79426c68b09" [
    express .parties .effect .provider [.«含弹性桌面应用流及云手机»] { required := [.«云工作区»] },
    express .user .permission .provider [.«经客户端访问»] { required := [.«云工作区»] },
    express .user .possibility .provider [.«使用客户端前需同意附加条件»] { required := [.«云工作区»] },
    express .otherUser .possibility .provider [.«使用客户端前需同意附加条件»]
      { required := [.«云工作区», .«为终端用户»] }]
    (needs := ["工作区客户端附加条件"])

-- 微软 · 云工作区且使用微软软件时，双方对应的效果为适用三点十五条
def paragraph_152482 : Clause :=
  clause 152482 "4.53.b)" "c5b3b6b826588687" [
    express .parties .effect .provider [.«适用三点十五条»]
      { required := [.«云工作区», .«使用微软软件»] }] (sources := [11861])

-- 内容 · 云工作区时，双方对应的效果为上传共享数据为会员内容、平台仅为用户并代表用户处理会员内容
def paragraph_152589 : Clause :=
  clause 152589 "4.53.c)" "44ec2452e7b211f3" [
    express .parties .effect .provider [.«上传共享数据为会员内容», .«平台仅为用户并代表用户处理会员内容»]
      { required := [.«云工作区»] },
    express .user .duty .provider [.«遵守会员内容条款», .«负责适用数据保护合规», .«保证取得提供及处理所需主体同意»]
      { required := [.«云工作区»] }]
    (needs := ["国际站会员协议@ACU"])

-- 应用 · 云工作区时，双方对应的效果为预装或中心下载的第三方应用由其直接提供支持
def paragraph_153344 : Clause :=
  clause 153344 "4.53.d)" "7011df56f04584c8" [
    express .parties .effect .provider [.«预装或中心下载的第三方应用由其直接提供支持»] { required := [.«云工作区»] },
    express .provider .disclaimer .user [.«第三方应用责任及安全稳定合规保证»] { required := [.«云工作区»] },
    express .user .duty .provider [.«遵守第三方许可服务条款含所需费用»]
      { required := [.«云工作区»] }]
    (needs := ["第三方软件及服务条款"])

-- 更新 · 云工作区时，平台有权更新工作区组件服务版本
def paragraph_153941 : Clause :=
  clause 153941 "4.53.e)" "94c98e73332f0432" [
    express .provider .power .user [.«更新工作区组件服务版本»] { required := [.«云工作区»] },
    express .provider .duty .user [.«邮件等通知用户或终端用户内容预计时间及必要操作»] { required := [.«云工作区», .«更新工作区»] },
    express .user .advice .provider [.«及时安装使用最新版含客户端»] { required := [.«云工作区»] },
    express .provider .disclaimer .user [.«因未及时更新造成部分功能失常»] { required := [.«云工作区»] }]

-- 个资 · 云工作区时，平台可能为供给收集终端数据
def paragraph_154787 : Clause :=
  clause 154787 "4.53.f)" "2db6c5bbde7bffd7" [
    express .provider .possibility .user [.«为供给收集终端数据»] { required := [.«云工作区»] },
    express .group .permission .user [.«为终端隐私告知所列目的收用披露终端数据»]
      { required := [.«云工作区»] }]
    (needs := ["工作区终端用户隐私告知"])

-- 启用 · 从事DataWorks开发或分析时，用户可启用数据代理辅助分析开发部署
def paragraph_155098 : Clause :=
  clause 155098 "@155098" "5ecd211ac0b68afc" [
    express .user .permission .provider [.«启用数据代理辅助分析开发部署»] { required := [.«从事DataWorks开发或分析»] }]

-- 适用 · 购买DataWorks数据代理或使用DataWorks数据代理时，用户对应的效果为接受下列内容
def paragraph_155336 : Clause :=
  clause 155336 "@155336" "7423e265b84f86a0" [
    express .user .effect .provider [.«接受下列内容»]
      { alternatives := [.«购买DataWorks数据代理», .«使用DataWorks数据代理»] }]

-- 效率 · DataWorks数据代理时，双方对应的效果为仅辅助代码开发提效
def paragraph_155484 : Clause :=
  clause 155484 "4.54.a)" "89f582a2eef8f0e4" [
    express .parties .effect .provider [.«仅辅助代码开发提效»] { required := [.«DataWorks数据代理»] },
    express .user .ban .provider [.«全依赖生成内容替代判断»] { required := [.«DataWorks数据代理»] }]

-- 内容 · DataWorks数据代理时，双方对应的效果为输入回复生成文本代码及上传复制存储发布传播材料均为内容
def paragraph_155766 : Clause :=
  clause 155766 "4.54.b)" "129a3c7bce436dba" [
    express .parties .effect .provider [.«输入回复生成文本代码及上传复制存储发布传播材料均为内容»]
      { required := [.«DataWorks数据代理»] }]

-- 合规 · DataWorks数据代理时，用户应行为遵守法规政策公序良俗
def paragraph_156161 : Clause :=
  clause 156161 "4.54.(i)" "bd88c280569fa41e" [
    express .user .duty .provider [.«行为遵守法规政策公序良俗»] { required := [.«DataWorks数据代理»] },
    express .user .ban .provider [.«输入生成有害内容»] { required := [.«DataWorks数据代理»] },
    express .user .liability .provider [.«注册账号全部行为及经济法律责任»] { required := [.«DataWorks数据代理»] },
    express .provider .power .user [.«技术或人工审查输入及生成内容»] { required := [.«DataWorks数据代理»] },
    express .user .effect .provider [.«确认自行承担内容安全风险»]
      { required := [.«DataWorks数据代理»],
        alternatives := [.«不使用审查措施», .«要求降低阈值»] },
    express .user .advice .provider [.«加强安全审核应急保护»]
      { required := [.«DataWorks数据代理»] }] (sources := [155766])

-- 授权 · DataWorks数据代理时，用户应确保自有或获授权且平台按指令分析处理生成不侵权
def paragraph_157208 : Clause :=
  clause 157208 "4.54.(ii)" "c79a917cbfd75f5f" [
    express .user .duty .provider [.«确保自有或获授权且平台按指令分析处理生成不侵权»]
      { required := [.«DataWorks数据代理»] }] (sources := [155766])

-- 虚假 · DataWorks数据代理时，用户不得编造或传播虚假信息
def paragraph_157628 : Clause :=
  clause 157628 "4.54.(iii)" "13054b8be575cddf" [
    express .user .ban .provider [.«编造或传播虚假信息»] { required := [.«DataWorks数据代理»] },
    express .user .duty .provider [.«明确标明非真实»] { required := [.«DataWorks数据代理», .«发布传播生成的非真实信息»] },
    express .provider .power .user [.«依法留存记录报告监管机关»]
      { required := [.«DataWorks数据代理», .«违法编造传播虚假信息»] }] (sources := [155766])

-- 训练 · DataWorks数据代理，排除提供服务必要或事先同意时，平台不得为模型训练等其他目的使用内容
def paragraph_158279 : Clause :=
  clause 158279 "@158279" "797e92a2a716c9ef" [
    express .provider .ban .user [.«为模型训练等其他目的使用内容»]
      { required := [.«DataWorks数据代理»],
        excluded := [.«提供服务必要», .«事先同意»] }] (sources := [155766])

-- 风险 · DataWorks数据代理时，平台声明免于承担生成内容合规准确完整保证、依赖造成的损害
def paragraph_158480 : Clause :=
  clause 158480 "4.54.c)" "c1a40768995e54c5" [
    express .provider .disclaimer .user [.«生成内容合规准确完整保证», .«依赖造成的损害»]
      { required := [.«DataWorks数据代理»] },
    express .parties .effect .provider [.«生成内容不代表平台观点»] { required := [.«DataWorks数据代理»] },
    express .user .ban .provider [.«仅依赖生成内容»] { required := [.«DataWorks数据代理»] }]

-- 说明 · 下列涉及输出依据与独立评估
def paragraph_158993 : Clause :=
  clause 158993 "4.54.d)" "d253b9e72d9df0a5" [] (reason := "下列涉及输出依据与独立评估")

-- 依据 · DataWorks数据代理时，双方对应的效果为输出依输入与机器学习概率产生
def paragraph_159028 : Clause :=
  clause 159028 "4.54.(i)@159028" "138fabb2ab2b7abf" [
    express .parties .effect .provider [.«输出依输入与机器学习概率产生»]
      { required := [.«DataWorks数据代理»] }] (sources := [158993])

-- 过滤 · DataWorks数据代理时，平台对应的效果为已尽力采取过滤技术改进
def paragraph_159166 : Clause :=
  clause 159166 "4.54.(ii)@159166" "1587141dd37377b9" [
    express .provider .effect .user [.«已尽力采取过滤技术改进»] { required := [.«DataWorks数据代理»] },
    express .provider .disclaimer .user [.«合法及时准确一致安全适用保证»]
      { required := [.«DataWorks数据代理»] }] (sources := [158993])

-- 评估 · DataWorks数据代理时，用户应决定使用前独立审核
def paragraph_159527 : Clause :=
  clause 159527 "4.54.(iii)@159527" "8f285df382b54119" [
    express .user .duty .provider [.«决定使用前独立审核»] { required := [.«DataWorks数据代理»] },
    express .user .liability .provider [.«使用相关行为及后果»]
      { required := [.«DataWorks数据代理»] }] (sources := [158993])

-- 参考 · DataWorks数据代理时，双方对应的效果为仅供参考不代表平台观点不构成专业意见
def paragraph_159787 : Clause :=
  clause 159787 "4.54.(iv)" "4bfa41718205819b" [
    express .parties .effect .provider [.«仅供参考不代表平台观点不构成专业意见»]
      { required := [.«DataWorks数据代理»] }] (sources := [158993])

-- 损害 · DataWorks数据代理时，平台声明免于承担用户或第三方因使用产生损害责任
def paragraph_160010 : Clause :=
  clause 160010 "4.54.(v)" "b328106085360647" [
    express .provider .disclaimer .userOrThird [.«用户或第三方因使用产生损害责任»]
      { required := [.«DataWorks数据代理»] }] (sources := [158993])

-- 试用 · 下列限测试及免费服务
def paragraph_160169 : Clause :=
  clause 160169 "4.54.e)" "848648878320fa74" [] (reason := "下列限测试及免费服务")

-- 可靠 · DataWorks数据代理且测试或试用含免费额时，平台对应的效果为支持可用性可靠性
def paragraph_160204 : Clause :=
  clause 160204 "4.54.(i)@160204" "e59902fb0bf9dbd9" [
    express .provider .effect .user [.«支持可用性可靠性»] { required := [.«DataWorks数据代理», .«测试或试用含免费额»] },
    express .provider .disclaimer .user [.«可用可靠保证及可用不能用所生结果»]
      { required := [.«DataWorks数据代理», .«测试或试用含免费额»] }] (sources := [160169])

-- 收费 · DataWorks数据代理，排除授权经销分销客户或终端用户时，平台有权将免费服务转收费
def paragraph_160636 : Clause :=
  clause 160636 "4.54.(ii)@160636" "1b1ccfeca96c6283" [
    express .provider .power .user [.«将免费服务转收费»]
      { required := [.«DataWorks数据代理»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .duty .user [.«收费前另行通知»]
      { required := [.«DataWorks数据代理», .«免费转收费»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [160169, 2410])

-- 处理 · DataWorks数据代理时，平台对应的效果为仅为供给在平台关联方或分包商设施所在国传存处理
def paragraph_160806 : Clause :=
  clause 160806 "4.54.f)" "e4f81497bd50e277" [
    express .provider .effect .user [.«仅为供给在平台关联方或分包商设施所在国传存处理»] { required := [.«DataWorks数据代理»] },
    express .provider .possibility .user [.«需跨境传输»] { required := [.«DataWorks数据代理»] },
    express .user .effect .provider [.«确认境外传输处理为账号管理及提供服务所必要并同意»]
      { required := [.«DataWorks数据代理»] },
    express .provider .permission .user [.«依产品条款代为传输存储处理内容以提供服务»]
      { required := [.«DataWorks数据代理»] }]

-- 德国 · DataWorks数据代理，选德国或选英国或选沙特或选阿联酋时，平台对应的效果为传至德国并在德处理
def paragraph_161781 : Clause :=
  clause 161781 "4.54.(i)@161781" "64bf3e29f2a9446d" [
    express .provider .effect .user [.«传至德国并在德处理»]
      { required := [.«DataWorks数据代理»],
        alternatives := [.«选德国», .«选英国», .«选沙特», .«选阿联酋»] }] (sources := [160806])

-- 美国 · DataWorks数据代理，选墨西哥或选美国时，平台对应的效果为传至美国并在美处理
def paragraph_161960 : Clause :=
  clause 161960 "4.54.(ii)@161960" "3d7d1ba4500705e8" [
    express .provider .effect .user [.«传至美国并在美处理»]
      { required := [.«DataWorks数据代理»],
        alternatives := [.«选墨西哥», .«选美国»] }] (sources := [160806])

-- 大陆 · DataWorks数据代理且选中国大陆时，平台对应的效果为传至中国大陆并在大陆处理
def paragraph_162092 : Clause :=
  clause 162092 "4.54.(iii)@162092" "ce3810212b49dcf5" [
    express .provider .effect .user [.«传至中国大陆并在大陆处理»]
      { required := [.«DataWorks数据代理», .«选中国大陆»] }] (sources := [160806])

-- 其他 · 后两句为全域处理限制或只约束其余区域两读
def paragraph_162221 : Clause :=
  clause 162221 "4.54.(iv)@162221" "fac2fb04b576d438" [
    express .provider .effect .user [.«传至新加坡并在新处理»] { required := [.«DataWorks数据代理», .«选其余区域»] },
    express .provider .duty .user [.«限提供服务目的处理且超期仅依法规或技术限制保留»]
      { required := [.«DataWorks数据代理»] } (reading := .allAgentRegions),
    express .provider .ban .user [.«将额外留存数据另作他用»]
      { required := [.«DataWorks数据代理»] } (reading := .allAgentRegions),
    express .provider .duty .user [.«限提供服务目的处理且超期仅依法规或技术限制保留»]
      { required := [.«DataWorks数据代理», .«选其余区域»] } (reading := .residualAgentRegions),
    express .provider .ban .user [.«将额外留存数据另作他用»]
      { required := [.«DataWorks数据代理», .«选其余区域»] } (reading := .residualAgentRegions)] (sources := [160806])

-- 成果 · DataWorks数据代理且享有上传内容合法知产且生成内容基于所传内容，排除另有约定或法规另有要求时，双方对应的效果为生成内容知产仍归用户
def paragraph_162749 : Clause :=
  clause 162749 "4.54.g)" "6100240d9723b56e" [
    express .parties .effect .provider [.«生成内容知产仍归用户»]
      { required := [.«DataWorks数据代理», .«享有上传内容合法知产», .«生成内容基于所传内容»],
        excluded := [.«另有约定», .«法规另有要求»] },
    express .user .duty .provider [.«自行确定管理知产存在及权属»] { required := [.«DataWorks数据代理»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«DataWorks数据代理»] },
    express .user .duty .group [.«赔偿平台关联方损失»] { required := [.«DataWorks数据代理», .«权利事项致平台或关联方损失»] }]

-- 不保 · DataWorks数据代理且出现本段所列情况时，平台对应的效果为所列情况不构成平台违约
def paragraph_163374 : Clause :=
  clause 163374 "4.54.h)" "5e18b72171ce50fb" [
    express .provider .effect .user [.«所列情况不构成平台违约»]
      { required := [.«DataWorks数据代理», .«出现本段所列情况»] }]

-- 服务 · DataWorks数据代理时，平台声明免于承担服务模型安全可靠可用稳定及输出准确无错保证
def paragraph_163626 : Clause :=
  clause 163626 "4.54.(i)@163626" "033d7bf00b35b02e" [
    express .provider .disclaimer .user [.«服务模型安全可靠可用稳定及输出准确无错保证»]
      { required := [.«DataWorks数据代理»] }] (sources := [163374])

-- 判断 · DataWorks数据代理时，双方对应的效果为模型不能充分理解或识别风险伦理问题且不构成建议
def paragraph_163880 : Clause :=
  clause 163880 "4.54.(ii)@163880" "933eb11a1cd4ac00" [
    express .parties .effect .provider [.«模型不能充分理解或识别风险伦理问题且不构成建议»]
      { required := [.«DataWorks数据代理»] },
    express .user .duty .provider [.«结合具体情况独立判断»]
      { required := [.«DataWorks数据代理»] }] (sources := [163374])

-- 过滤 · DataWorks数据代理时，平台可能自动过滤后仍有瑕疵不合理不适内容
def paragraph_164259 : Clause :=
  clause 164259 "4.54.(iii)@164259" "79442bd578c0d17d" [
    express .provider .possibility .user [.«自动过滤后仍有瑕疵不合理不适内容»] { required := [.«DataWorks数据代理»] },
    express .parties .effect .provider [.«不代表平台关联方立场»]
      { required := [.«DataWorks数据代理»] }] (sources := [163374])

-- 代码 · DataWorks数据代理时，平台声明免于承担生成代码程序内容准确稳定完整保证
def paragraph_164589 : Clause :=
  clause 164589 "4.54.(iv)@164589" "6f705a49d4a75ac9" [
    express .provider .disclaimer .user [.«生成代码程序内容准确稳定完整保证»]
      { required := [.«DataWorks数据代理»] }] (sources := [163374])

-- 权属 · 小程序营销图生成且法律允许且受条款义务和第三方权利限制时，双方对应的效果为所创会员内容归用户
def paragraph_164778 : Clause :=
  clause 164778 "4.55.a)" "30c372031b2433db" [
    express .parties .effect .provider [.«所创会员内容归用户»]
      { required := [.«小程序营销图生成», .«法律允许», .«受条款义务和第三方权利限制»] }]
    (needs := ["国际站会员协议@ACU"])

-- 责任 · 小程序营销图生成时，用户承担的责任为提交或生成会员内容全部责任
def paragraph_165036 : Clause :=
  clause 165036 "4.55.b)" "8dff1038ef2ad58b" [
    express .user .liability .provider [.«提交或生成会员内容全部责任»] { required := [.«小程序营销图生成»] }]

-- 合规 · 小程序营销图生成时，用户应确保符合法律及条款
def paragraph_165151 : Clause :=
  clause 165151 "4.55(1)" "d09b0532c9d00242" [
    express .user .duty .provider [.«确保符合法律及条款»]
      { required := [.«小程序营销图生成»] }] (sources := [165036])

-- 权利 · 小程序营销图生成时，用户应确保有权属许可及必要授权
def paragraph_165208 : Clause :=
  clause 165208 "4.55(2)" "ebfb10565c627675" [
    express .user .duty .provider [.«确保有权属许可及必要授权»]
      { required := [.«小程序营销图生成»] }] (sources := [165036])

-- 标题 · 标题写灵码，正文指Qoder CN，保留分别适用的候选读法
def paragraph_165381 : Clause :=
  clause 165381 "@165381" "3f87b93c96509c03" [
    express .user .effect .provider [.«接受本节条件»]
      { required := [.«购买或使用Qoder中国版»] } (reading := .namedQoder),
    express .user .effect .provider [.«接受本节条件»]
      { required := [.«购买或使用灵码»] } (reading := .titleLingma)]

-- 保证 · 第四点五十六节适用时，平台声明免于承担完善连续无错及内容合规有效准确可靠质量稳定完整不侵权保证、用户使用生成内容全部责任
def paragraph_165539 : Clause :=
  clause 165539 "@165539" "9b5f6462dd130f07" [
    express .provider .disclaimer .user [.«完善连续无错及内容合规有效准确可靠质量稳定完整不侵权保证», .«用户使用生成内容全部责任»]
      { required := [.«第四点五十六节适用»] },
    express .parties .effect .provider [.«输出不代表平台观点»] { required := [.«第四点五十六节适用»] },
    express .user .effect .provider [.«自行决定是否使用»]
      { required := [.«第四点五十六节适用»] }] (sources := [165381])

-- 内容 · 第四点五十六节适用时，双方对应的效果为所供上传收集发布传播生成等数据和内容均为会员内容
def paragraph_166255 : Clause :=
  clause 166255 "@166255" "53a49a3c5d4adbaa" [
    express .parties .effect .provider [.«所供上传收集发布传播生成等数据和内容均为会员内容»] { required := [.«第四点五十六节适用»] },
    express .user .duty .provider [.«遵守会员内容条款»]
      { required := [.«第四点五十六节适用»] }] (sources := [165381])
    (needs := ["国际站会员协议@ACU"])

-- 内容 · 第四点五十六节适用时，用户不得编造或传播虚假信息
def paragraph_166660 : Clause :=
  clause 166660 "@166660" "3b067492f4900782" [
    express .user .ban .provider [.«编造或传播虚假信息»]
      { required := [.«第四点五十六节适用»] }] (sources := [166255])

-- 审核 · 第四点五十六节适用时，用户不得上传提供可能依法受限或禁止的材料
def paragraph_166750 : Clause :=
  clause 166750 "@166750" "c26ed7b1e53cbd19" [
    express .user .ban .provider [.«上传提供可能依法受限或禁止的材料»] { required := [.«第四点五十六节适用»] },
    express .provider .power .user [.«为防堵受限禁止材料扫描记录内容»] { required := [.«第四点五十六节适用»] },
    express .provider .power .user [.«酌情拒绝服务»]
      { required := [.«第四点五十六节适用», .«认为违反上述内容限制»] }] (sources := [166255])

-- 数据 · 第四点五十六节适用时，双方对应的效果为为用户目的代表其处理所交或收集内容
def paragraph_167204 : Clause :=
  clause 167204 "@167204" "4a9ce0c1ed4796a9" [
    express .parties .effect .provider [.«为用户目的代表其处理所交或收集内容»] { required := [.«第四点五十六节适用»] },
    express .user .duty .provider [.«负责适用知产数据保护等合规», .«保证取得提供处理数据所需同意许可授权»]
      { required := [.«第四点五十六节适用»] }] (sources := [166255])

-- 说明 · 以下涉及测试阶段及未来收费
def paragraph_167753 : Clause :=
  clause 167753 "@167753" "437bfc15c65594b3" [] (sources := [165381]) (reason := "以下涉及测试阶段及未来收费")

-- 可靠 · 第四点五十六节适用且测试或试用含免费额时，平台对应的效果为支持可用性可靠性
def paragraph_167785 : Clause :=
  clause 167785 "4.56.(i)" "6c55398ff4cda284" [
    express .provider .effect .user [.«支持可用性可靠性»] { required := [.«第四点五十六节适用», .«测试或试用含免费额»] },
    express .provider .disclaimer .user [.«可用可靠保证及可用不能用所生结果»]
      { required := [.«第四点五十六节适用», .«测试或试用含免费额»] }] (sources := [167753])

-- 收费 · 第四点五十六节适用，排除授权经销分销客户或终端用户时，平台有权日后收费
def paragraph_168199 : Clause :=
  clause 168199 "4.56.(ii)" "d3e92de8d8029136" [
    express .provider .power .user [.«日后收费»]
      { required := [.«第四点五十六节适用»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .duty .user [.«收费前提前通知»]
      { required := [.«第四点五十六节适用», .«决定收费»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .user .duty .provider [.«按当时有效计费政策支付后续使用费»]
      { required := [.«第四点五十六节适用», .«决定收费», .«后续使用»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [167753, 2410])
    (needs := ["计费政策"])

-- 组件 · 第四点五十六节适用时，平台可能含第三方组件插件软件模型并可能共享内容
def paragraph_168508 : Clause :=
  clause 168508 "@168508" "14cb40142583aaa4" [
    express .provider .possibility .user [.«含第三方组件插件软件模型并可能共享内容»] { required := [.«第四点五十六节适用»] },
    express .parties .effect .provider [.«第三方直接供给且另受第三方条款调整»]
      { required := [.«第四点五十六节适用», .«使用第三方组件»] },
    express .external .possibility .user [.«收用披露处理用户数据含个资»]
      { required := [.«第四点五十六节适用», .«使用第三方组件»] },
    express .user .advice .provider [.«查阅第三方隐私等政策»] { required := [.«第四点五十六节适用»] },
    express .provider .disclaimer .user [.«第三方组件及其内容输出等一切责任»]
      { required := [.«第四点五十六节适用»] }] (sources := [165381])
    (needs := ["第三方条件及隐私政策"])

-- 开源 · 第四点五十六节适用时，用户不得使本产品全部或部分可能受开源许可约束地使用部署
def paragraph_169453 : Clause :=
  clause 169453 "@169453" "e347f4e0e9d64cd3" [
    express .user .ban .provider [.«使本产品全部或部分可能受开源许可约束地使用部署»]
      { required := [.«第四点五十六节适用»] }] (sources := [165381])

-- 源码 · 第四点五十六节适用时，用户不得以公开分发源码作为使用修改分发条件
def paragraph_169806 : Clause :=
  clause 169806 "4.56.(i)@169806" "75a0f9723b8db411" [
    express .user .ban .provider [.«以公开分发源码作为使用修改分发条件»]
      { required := [.«第四点五十六节适用»] }] (sources := [169453])

-- 派生 · 第四点五十六节适用时，用户不得以许可派生作品作为使用修改分发条件
def paragraph_169859 : Clause :=
  clause 169859 "4.56.(ii)@169859" "916209eaff27bdbe" [
    express .user .ban .provider [.«以许可派生作品作为使用修改分发条件»]
      { required := [.«第四点五十六节适用»] }] (sources := [169453])

-- 免费 · 第四点五十六节适用时，用户不得以免费再分发作为使用修改分发条件
def paragraph_169925 : Clause :=
  clause 169925 "4.56.(iii)" "e4187742d39e9098" [
    express .user .ban .provider [.«以免费再分发作为使用修改分发条件»]
      { required := [.«第四点五十六节适用»] }] (sources := [169453])

-- 反馈 · 第四点五十六节适用时，用户可评价反馈
def paragraph_169959 : Clause :=
  clause 169959 "@169959" "646a62ad052b88ba" [
    express .user .permission .provider [.«评价反馈»] { required := [.«第四点五十六节适用»] },
    express .provider .permission .user [.«为改进体验收集用户或终端用户评价反馈»]
      { required := [.«第四点五十六节适用», .«另行同意收集反馈»] },
    express .provider .duty .user [.«去标识且不能识别个人处理»] { required := [.«第四点五十六节适用», .«收集评价反馈»] },
    express .user .possibility .provider [.«无法用某些增值服务»] { required := [.«第四点五十六节适用», .«拒绝提供反馈信息»] },
    express .user .effect .provider [.«仍可用核心功能»]
      { required := [.«第四点五十六节适用», .«拒绝提供反馈信息»] }] (sources := [165381])

-- 说明 · 以下限AgentBay服务
def paragraph_170657 : Clause :=
  clause 170657 "@170657" "3f078b4610d13486" [] (reason := "以下限AgentBay服务")

-- 模型 · 无影AgentBay时，平台对应的效果为不为用户或终端用户创建提供生成模型服务
def paragraph_170688 : Clause :=
  clause 170688 "4.57.a)" "83514ca6d3628bfa" [
    express .provider .effect .user [.«不为用户或终端用户创建提供生成模型服务»] { required := [.«无影AgentBay»] },
    express .user .duty .provider [.«确保自有模型服务合规»]
      { required := [.«无影AgentBay», .«借此提供自有模型服务»] }] (sources := [170657])

-- 内容 · 无影AgentBay时，双方对应的效果为经服务取得存传展示等材料为会员内容且受条款义务第三方权利约束
def paragraph_171013 : Clause :=
  clause 171013 "4.57.b)" "8deca1b233ae872c" [
    express .parties .effect .provider [.«经服务取得存传展示等材料为会员内容且受条款义务第三方权利约束»]
      { required := [.«无影AgentBay»] }] (sources := [170657])
    (needs := ["国际站会员协议@ACU"])

-- 组件 · 无影AgentBay时，平台对应的效果为不控制开发其中第三方开源组件
def paragraph_171398 : Clause :=
  clause 171398 "4.57.c)" "04e1316356851fb3" [
    express .provider .effect .user [.«不控制开发其中第三方开源组件»] { required := [.«无影AgentBay»] },
    express .provider .disclaimer .user [.«第三方开源组件准确可靠行为性能保证»] { required := [.«无影AgentBay»] },
    express .user .duty .provider [.«遵守第三方开源组件所有许可»] { required := [.«无影AgentBay»] },
    express .user .liability .provider [.«自有或添加插件工具可用性安全合规»]
      { required := [.«无影AgentBay»] }] (sources := [170657])
    (needs := ["第三方开源许可"])

-- 接入 · Aidge时，平台有权酌情提供跨境电商生成翻译等服务
def paragraph_171894 : Clause :=
  clause 171894 "@171894" "8d98937552636443" [
    express .provider .power .user [.«酌情提供跨境电商生成翻译等服务»] { required := [.«Aidge»] },
    express .user .permission .provider [.«通过控制台接口或其他可用渠道访问»] { required := [.«Aidge»] },
    express .user .permission .provider [.«集成下游系统应用功能向内外终端用户供给»]
      { required := [.«Aidge», .«符合产品条款», .«所示预期用途»] }]

-- 许可 · Aidge且符合产品条款且合法活动时，用户可非独占不可转让不可再许可使用
def paragraph_172756 : Clause :=
  clause 172756 "4.58.1" "9158452572cab23b" [
    express .user .permission .provider [.«非独占不可转让不可再许可使用»]
      { required := [.«Aidge», .«符合产品条款», .«合法活动»] },
    express .user .ban .provider [.«向第三方让与转租转授权或提供该使用权»]
      { required := [.«Aidge»],
        excluded := [.«平台明示书面许可»] }]

-- 适用 · Aidge，购买云产品或使用云产品时，用户对应的效果为同意下列内容
def paragraph_173149 : Clause :=
  clause 173149 "4.58.2" "fbd1e4f6e1c94655" [
    express .user .effect .provider [.«同意下列内容»]
      { required := [.«Aidge»],
        alternatives := [.«购买云产品», .«使用云产品»] }]

-- 角色 · Aidge时，用户应接受下列限制并使终端用户同意
def paragraph_173234 : Clause :=
  clause 173234 "4.58.2.a)" "450f0d68a4d7fd8c" [
    express .user .duty .provider [.«接受下列限制并使终端用户同意»] { required := [.«Aidge»] },
    express .parties .priority .provider [.«下列角色界定优先»]
      { required := [.«Aidge», .«存在相反条款»] }
      (takesPriority := ["本产品条款相反规定"])] (sources := [173149])
    (needs := ["本产品条款相反规定"])

-- 指导 · Aidge时，双方对应的效果为平台不视为指导诱使授权促成或帮助违规作为不作为
def paragraph_173445 : Clause :=
  clause 173445 "4.58.2(1)" "4f8469d72bb28e0e" [
    express .parties .effect .provider [.«平台不视为指导诱使授权促成或帮助违规作为不作为»]
      { required := [.«Aidge»] }] (sources := [173234])

-- 意图 · Aidge时，双方对应的效果为平台不视为就违规具有共同意图或方案
def paragraph_173498 : Clause :=
  clause 173498 "4.58.2(2)" "40da4b243760b0bc" [
    express .parties .effect .provider [.«平台不视为就违规具有共同意图或方案»]
      { required := [.«Aidge»] }] (sources := [173234])

-- 教唆 · Aidge时，双方对应的效果为平台不视为教唆共谋或故意协助违规
def paragraph_173603 : Clause :=
  clause 173603 "4.58.2(3)" "ac1ca328f5761c8d" [
    express .parties .effect .provider [.«平台不视为教唆共谋或故意协助违规»]
      { required := [.«Aidge»] }] (sources := [173234])

-- 许可 · Aidge时，双方对应的效果为平台不视为同意用户或终端用户违规作为不作为
def paragraph_173775 : Clause :=
  clause 173775 "4.58.2(4)" "81bfbff85bd72856" [
    express .parties .effect .provider [.«平台不视为同意用户或终端用户违规作为不作为»]
      { required := [.«Aidge»] }] (sources := [173234])

-- 应用 · Aidge且经接口开发自有应用时，用户对应的效果为自定目的功能用途并控制集成配置
def paragraph_173931 : Clause :=
  clause 173931 "4.58.2(4).b)" "591ba73b4197b5c9" [
    express .user .effect .provider [.«自定目的功能用途并控制集成配置»] { required := [.«Aidge», .«经接口开发自有应用»] },
    express .user .liability .provider [.«应用及终端用户服务与其账号下全部活动»]
      { required := [.«Aidge», .«经接口开发自有应用»] },
    express .user .duty .provider [.«取得维持全部必要终端用户同意»] { required := [.«Aidge», .«经接口开发自有应用»] }]

-- 行为 · Aidge时，用户应确保自己及终端用户各访问使用地守法合规合公序良俗
def paragraph_174602 : Clause :=
  clause 174602 "4.58.2(4).c)" "5b3d3ea6ea945f53" [
    express .user .duty .provider [.«确保自己及终端用户各访问使用地守法合规合公序良俗»] { required := [.«Aidge»] },
    express .user .ban .provider [.«从事推广助长不法有害内容»] { required := [.«Aidge»] },
    express .provider .power .user [.«自动或人工审查过滤输入输出»] { required := [.«Aidge»] },
    express .provider .noDuty .user [.«自动或人工审查过滤输入输出»] { required := [.«Aidge»] },
    express .user .liability .provider [.«注册账号全部行为及经济行政民事刑事后果»] { required := [.«Aidge»] }]

-- 基础 · Aidge时，双方对应的效果为独立于条款或购用前形成的基础知产归平台或相应第三方许可人
def paragraph_175372 : Clause :=
  clause 175372 "4.58.2(4).d)" "b4dd31914cbd3d04" [
    express .parties .effect .provider [.«独立于条款或购用前形成的基础知产归平台或相应第三方许可人»]
      { required := [.«Aidge»] }]
    (needs := ["会员协议知产定义@ACU"])

-- 限制 · 以下限制分及材料标记技术和竞品用途
def paragraph_176172 : Clause :=
  clause 176172 "4.58.2(4).e)" "af8601d21536ba11" [] (reason := "以下限制分及材料标记技术和竞品用途")

-- 标记 · Aidge时，用户不得删除变更材料副本权利通知
def paragraph_176190 : Clause :=
  clause 176190 "4.58.2(4).(i)" "2e03e84b46f00fcb" [
    express .user .ban .provider [.«删除变更材料副本权利通知»] { required := [.«Aidge»] }] (sources := [176172])

-- 变动 · Aidge时，用户不得改动干扰底层技术权控界面广告商标等
def paragraph_176328 : Clause :=
  clause 176328 "4.58.2(4).(ii)" "55372d768c47838a" [
    express .user .ban .provider [.«改动干扰底层技术权控界面广告商标等»]
      { required := [.«Aidge»] }] (sources := [176172])

-- 逆向 · Aidge时，用户不得逆向工程反编译或反汇编
def paragraph_176674 : Clause :=
  clause 176674 "4.58.2(4).(iii)" "e2161e2cfa5efd49" [
    express .user .ban .provider [.«逆向工程反编译或反汇编»] { required := [.«Aidge»] }] (sources := [176172])

-- 索引 · Aidge，排除平台明确授权时，用户不得制作分发推广实质部分内容索引
def paragraph_176762 : Clause :=
  clause 176762 "4.58.2(4).(iv)" "839b0116a10ac177" [
    express .user .ban .provider [.«制作分发推广实质部分内容索引»]
      { required := [.«Aidge»],
        excluded := [.«平台明确授权»] }] (sources := [176172])

-- 竞争 · Aidge，排除平台明确授权时，用户不得转售服务或模型、用服务模型或输出开发训练与平台或关联方竞争的产品服务
def paragraph_176925 : Clause :=
  clause 176925 "4.58.2(4).(v)" "1737b34183de02c9" [
    express .user .ban .provider [.«转售服务或模型», .«用服务模型或输出开发训练与平台或关联方竞争的产品服务»]
      { required := [.«Aidge»],
        excluded := [.«平台明确授权»] }] (sources := [176172])

-- 输出 · Aidge时，平台对应的效果为不主张输出知识产权所有权
def paragraph_177225 : Clause :=
  clause 177225 "4.58.2(4).f)" "5cb7f4fa4d4cea99" [
    express .provider .effect .user [.«不主张输出知识产权所有权»] { required := [.«Aidge»] },
    express .user .permission .provider [.«使用输入输出»]
      { required := [.«Aidge», .«符合适用法律», .«符合协议», .«符合平台规则»] },
    express .parties .effect .provider [.«所含基础知产仍归平台或关联方»] { required := [.«Aidge», .«输出含平台基础知产»] },
    express .user .duty .provider [.«保证自己和终端用户提供使用及平台代处理不侵权»] { required := [.«Aidge»] },
    express .user .liability .provider [.«双方使用输入输出所生争议»] { required := [.«Aidge»] },
    express .provider .ban .user [.«用会员内容开发或改进本服务模型»]
      { required := [.«Aidge»],
        excluded := [.«另行同意模型改进»] }]

-- 内容 · Aidge时，双方对应的效果为自己或终端用户上传生成传输材料及输入输出均为会员内容、平台仅为用户并代表用户处理会员内容
def paragraph_178128 : Clause :=
  clause 178128 "g).(i)" "80bc669b80892c98" [
    express .parties .effect .provider [.«自己或终端用户上传生成传输材料及输入输出均为会员内容», .«平台仅为用户并代表用户处理会员内容»]
      { required := [.«Aidge»] },
    express .user .permission .provider [.«提供输入接收输出»] { required := [.«Aidge»] },
    express .otherUser .permission .provider [.«提供输入接收输出»] { required := [.«Aidge», .«为终端用户»] },
    express .user .duty .provider [.«遵守会员内容条款», .«负责适用数据保护合规», .«保证获服务使用及向平台和次处理者披露转移的知产肖像隐私等全部权利同意»]
      { required := [.«Aidge»] }]
    (needs := ["国际站会员协议@ACU"])

-- 归属 · Aidge且法律允许时，用户对应的效果为保留输入中已有权益
def paragraph_179690 : Clause :=
  clause 179690 "g).(ii)" "be7f36b44d84fa99" [
    express .user .effect .provider [.«保留输入中已有权益»] { required := [.«Aidge», .«法律允许»] },
    express .provider .effect .user [.«让与所持输出全部权益»]
      { required := [.«Aidge», .«符合条款», .«应本人请求针对其输入生成并交付», .«平台有相应输出权益»] }] (sources := [178128])

-- 训练 · Aidge，排除提供服务必要时，平台不得为其他目的使用会员内容
def paragraph_180059 : Clause :=
  clause 180059 "g).(iii)" "a55bd3f616ff72e8" [
    express .provider .ban .user [.«为其他目的使用会员内容»]
      { required := [.«Aidge»],
        excluded := [.«提供服务必要»] },
    express .provider .ban .user [.«用会员内容开发训练改进本服务模型»]
      { required := [.«Aidge»],
        excluded := [.«另行明确同意训练»] }] (sources := [178128])

-- 删除 · Aidge，用户删除会员内容或终止服务时，平台应依指令删除相应会员内容
def paragraph_180391 : Clause :=
  clause 180391 "g).(iv)" "e5a58ca587026b06" [
    express .provider .duty .user [.«依指令删除相应会员内容»]
      { required := [.«Aidge»],
        alternatives := [.«用户删除会员内容», .«终止服务»] }] (sources := [178128])

-- 备份 · Aidge且为完成备份灾备删除所需时，平台可能为执行删除请求在备份灾备保留合理必要期间
def paragraph_180549 : Clause :=
  clause 180549 "g).(i)@180549" "4553af841ad51332" [
    express .provider .possibility .user [.«为执行删除请求在备份灾备保留合理必要期间»]
      { required := [.«Aidge», .«为完成备份灾备删除所需»] }] (sources := [180391])

-- 法令 · Aidge，适用法律要求或监管命令或正当法律程序需要时，平台可必要范围继续保留全部或部分数据
def paragraph_180731 : Clause :=
  clause 180731 "g).(ii)@180731" "669b5363b80d4429" [
    express .provider .permission .user [.«必要范围继续保留全部或部分数据»]
      { required := [.«Aidge»],
        alternatives := [.«适用法律要求», .«监管命令», .«正当法律程序需要»] },
    express .provider .duty .user [.«安全存储并限制访问»]
      { required := [.«Aidge», .«因法律监管或程序要求保留»] }] (sources := [180391])

-- 隐私 · Aidge且经API处理终端或可识别个人数据时，用户应履行并保证已完成必要告知取得同意、依法处理个资
def paragraph_180996 : Clause :=
  clause 180996 "g).(v)" "fdd356e31c71cd79" [
    express .user .duty .provider [.«履行并保证已完成必要告知取得同意», .«依法处理个资»]
      { required := [.«Aidge», .«经API处理终端或可识别个人数据»] }] (sources := [178128])

-- 条件 · 以下关于服务可用性和使用风险
def paragraph_181435 : Clause :=
  clause 181435 "g).h)" "ac0aff30ed63db08" [] (reason := "以下关于服务可用性和使用风险")

-- 可用 · Aidge时，平台可能受地域网络流量存储等限制
def paragraph_181470 : Clause :=
  clause 181470 "g).(i)@181470" "1bcf59ac9547a597" [
    express .provider .possibility .user [.«受地域网络流量存储等限制»]
      { required := [.«Aidge»] }] (sources := [181435])

-- 处置 · 以下情形可酌情停限服务或移除相关内容
def paragraph_181691 : Clause :=
  clause 181691 "g).(ii)@181691" "380a22b24fd3b40c" [] (sources := [181435]) (reason := "以下情形可酌情停限服务或移除相关内容")

-- 法律 · Aidge且适用法要求时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_181948 : Clause :=
  clause 181948 "g).(i)@181948" "caebcbf163b3a82b" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«Aidge», .«适用法要求»] }] (sources := [181691])

-- 程序 · Aidge，涉及未决诉讼调查或政府程序或平台认为法律监管风险增高时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_181983 : Clause :=
  clause 181983 "g).(ii)@181983" "d8e5b5796c315280" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«Aidge»],
        alternatives := [.«涉及未决诉讼调查或政府程序», .«平台认为法律监管风险增高»] }] (sources := [181691])

-- 规避 · Aidge，认定绕过控制或认定滥用优惠时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_182240 : Clause :=
  clause 182240 "g).(iii)@182240" "d48c6f8f8c2f5f4a" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«Aidge»],
        alternatives := [.«认定绕过控制», .«认定滥用优惠»] }] (sources := [181691])

-- 违约 · Aidge，违反产品条款或认定可能违反产品条款时，平台有权暂停限制终止全部或部分使用访问或移除内容
def paragraph_182432 : Clause :=
  clause 182432 "g).(iv)@182432" "e09cfdff8a274dbc" [
    express .provider .power .user [.«暂停限制终止全部或部分使用访问或移除内容»]
      { required := [.«Aidge»],
        alternatives := [.«违反产品条款», .«认定可能违反产品条款»] }] (sources := [181691])

-- 自动 · Aidge时，平台有权设置自动检测等安全机制
def paragraph_182584 : Clause :=
  clause 182584 "g).(iii)@182584" "8794cf46319661f7" [
    express .provider .power .user [.«设置自动检测等安全机制»] { required := [.«Aidge»] },
    express .provider .disclaimer .user [.«机制构成内容合规适当保证»] { required := [.«Aidge»] },
    express .user .liability .provider [.«输入输出提供使用责任及损害»]
      { required := [.«Aidge»] }] (sources := [181435])

-- 备份 · Aidge时，平台可能酌情提供备份工具服务、未标删除仍可能移除或无法访问数据
def paragraph_183133 : Clause :=
  clause 183133 "g).(iv)@183133" "21167c1b24b5647b" [
    express .provider .possibility .user [.«酌情提供备份工具服务», .«未标删除仍可能移除或无法访问数据»]
      { required := [.«Aidge»] },
    express .user .duty .provider [.«始终独自采取适当冗余备份措施»]
      { required := [.«Aidge»] }] (sources := [181435])

-- 特征 · 以下为模型输出特点
def paragraph_183705 : Clause :=
  clause 183705 "g).(v)@183705" "a251911525bc9f4c" [] (sources := [181435]) (reason := "以下为模型输出特点")

-- 预期 · Aidge时，平台可能输出含不当或非预期元素
def paragraph_183802 : Clause :=
  clause 183802 "g).(i)@183802" "2f8bbca2a914f4b4" [
    express .provider .possibility .user [.«输出含不当或非预期元素»]
      { required := [.«Aidge»] }] (sources := [183705])

-- 重复 · Aidge时，平台可能输出不唯一
def paragraph_183852 : Clause :=
  clause 183852 "g).(ii)@183852" "b95b4bb5d43eac6b" [
    express .provider .possibility .user [.«输出不唯一»]
      { required := [.«Aidge»] }] (sources := [183705])

-- 他人 · 同质生成不改变他人响应归属
def paragraph_183893 : Clause :=
  clause 183893 "g).(iii)@183893" "15f1b0ec54ff4ee5" [
    express .provider .possibility .user [.«不同用户输出相似或相同»] { required := [.«Aidge»] },
    express .parties .effect .provider [.«他人请求所得不属本用户输出且前述让与不及他人输出»]
      { required := [.«Aidge»] }] (sources := [183705, 179690])

-- 资料 · 以下涉及所有经服务提供的信息材料
def paragraph_184110 : Clause :=
  clause 184110 "g).(vi)" "7bc2a057cb978fe2" [] (sources := [181435]) (reason := "以下涉及所有经服务提供的信息材料")

-- 咨询 · Aidge时，双方对应的效果为不构成或替代专业医疗法律等建议或可靠准确信息
def paragraph_184185 : Clause :=
  clause 184185 "g).(i)@184185" "072a0b8b7244c67f" [
    express .parties .effect .provider [.«不构成或替代专业医疗法律等建议或可靠准确信息»] { required := [.«Aidge»] },
    express .user .ban .provider [.«视为专业可靠建议»] { required := [.«Aidge»] }] (sources := [184110])

-- 决策 · Aidge时，用户不得用作专业医疗法律商业财务决策依据
def paragraph_184335 : Clause :=
  clause 184335 "g).(ii)@184335" "9957e30bc30cabee" [
    express .user .ban .provider [.«用作专业医疗法律商业财务决策依据»]
      { required := [.«Aidge»] }] (sources := [184110])

-- 风险 · Aidge时，双方对应的效果为无意用于受管制危险关键场景、不代表平台立场不确定偏差有无
def paragraph_184452 : Clause :=
  clause 184452 "g).(iii)@184452" "16c6fbe00cc828dd" [
    express .parties .effect .provider [.«无意用于受管制危险关键场景», .«不代表平台立场不确定偏差有无»]
      { required := [.«Aidge»] },
    express .user .advice .provider [.«结合用途独立评估»] { required := [.«Aidge»] }] (sources := [184110])

-- 保证 · Aidge且法律允许时，平台声明免于承担访问使用知产内容安全合规准确适用性无害等全部保证
def paragraph_184987 : Clause :=
  clause 184987 "g).(vii)" "94225189fad46c30" [
    express .provider .disclaimer .user [.«访问使用知产内容安全合规准确适用性无害等全部保证»]
      { required := [.«Aidge», .«法律允许»] },
    express .provider .disclaimer .user [.«使用所涉责任损失»]
      { required := [.«Aidge»] }] (sources := [181435])

-- 跨境 · Aidge时，平台对应的效果为在平台关联方或分包商设施所在国传存处理
def paragraph_186063 : Clause :=
  clause 186063 "g).(viii)" "65e2a2ff3b06ff2f" [
    express .provider .effect .user [.«在平台关联方或分包商设施所在国传存处理»] { required := [.«Aidge»] },
    express .provider .possibility .user [.«需跨境传输»] { required := [.«Aidge»] },
    express .user .effect .provider [.«确认境外传输处理为提供服务所必需»] { required := [.«Aidge»] },
    express .provider .permission .user [.«依产品条款代为传输存储处理会员内容以提供服务»]
      { required := [.«Aidge»] }] (sources := [181435])

-- 记录 · Aidge时，用户对应的效果为系统生成的通信消息文件记录均视为有效准确真实有终局约束力不论系统是否在新加坡
def paragraph_186789 : Clause :=
  clause 186789 "g).(ix)" "6d0beeb80b773375" [
    express .user .effect .provider [.«系统生成的通信消息文件记录均视为有效准确真实有终局约束力不论系统是否在新加坡»]
      { required := [.«Aidge»] }] (sources := [181435])

-- 保证 · 用户就授权与使用合规作下列保证
def paragraph_187126 : Clause :=
  clause 187126 "g).i)" "502cb17bb256aedb" [] (reason := "用户就授权与使用合规作下列保证")

-- 授权 · Aidge时，用户应保证已获所需全部权利许可批准同意、遵守购用各地适用法律
def paragraph_187161 : Clause :=
  clause 187161 "g).(i)@187161" "a4cd011581909083" [
    express .user .duty .provider [.«保证已获所需全部权利许可批准同意», .«遵守购用各地适用法律»] { required := [.«Aidge»] },
    express .user .liability .provider [.«使用服务输入输出及依赖整合产品的责任风险»]
      { required := [.«Aidge»] }] (sources := [187126])

-- 传播 · Aidge时，用户不得制造传播虚假信息或其他法禁内容
def paragraph_187595 : Clause :=
  clause 187595 "g).(ii)@187595" "7c33c55b1ccf0809" [
    express .user .ban .provider [.«制造传播虚假信息或其他法禁内容»] { required := [.«Aidge»] },
    express .user .duty .provider [.«显著标识输出含传播时加水印或声明»]
      { required := [.«Aidge», .«适用法律要求标识»] }] (sources := [187126])

-- 补偿 · Aidge且违反本节引致损害时，用户应不可撤销赔偿平台关联方责任损害费用
def paragraph_187961 : Clause :=
  clause 187961 "g).(iii)@187961" "3dad6ab4347fccb6" [
    express .user .duty .group [.«不可撤销赔偿平台关联方责任损害费用»]
      { required := [.«Aidge», .«违反本节引致损害»] }] (sources := [187126])

-- 服务 · 万小智时，平台有权酌情提供AI网站应用生成发布服务
def paragraph_188206 : Clause :=
  clause 188206 "@188206" "eba2be764fd34833" [
    express .provider .power .user [.«酌情提供AI网站应用生成发布服务»] { required := [.«万小智»] }]

-- 范围 · 万小智时，双方对应的效果为本节为产品条款组成及补充、协议含适用附加协议和引入条款
def paragraph_188553 : Clause :=
  clause 188553 "@188553" "5c9e14fcee7463e8" [
    express .parties .effect .provider [.«本节为产品条款组成及补充», .«协议含适用附加协议和引入条款»]
      { required := [.«万小智»] }]
    (needs := ["附加协议及引入条款"])

-- 建站 · 万小智时，用户可依服务说明用自然语言等生成编辑预览发布托管运营公开网站应用
def paragraph_188944 : Clause :=
  clause 188944 "@188944" "197772fabac0b315" [
    express .user .permission .provider [.«依服务说明用自然语言等生成编辑预览发布托管运营公开网站应用»]
      { required := [.«万小智»] }]
    (needs := ["相关服务说明页"])

-- 许可 · 万小智且遵守协议且已付全部适用费用且订阅期内，自有合法经营目的或本人合法个人目的时，用户可经平台界面有限非独占不可转让再许可访问使用
def paragraph_189189 : Clause :=
  clause 189189 "@189189" "380adf10bf9e3e6b" [
    express .user .permission .provider [.«经平台界面有限非独占不可转让再许可访问使用»]
      { required := [.«万小智», .«遵守协议», .«已付全部适用费用», .«订阅期内»],
        alternatives := [.«自有合法经营目的», .«本人合法个人目的»] },
    express .user .permission .provider [.«允许授权人员代用»] { required := [.«万小智»] },
    express .user .liability .provider [.«授权人员作为不作为»] { required := [.«万小智»] },
    express .parties .effect .provider [.«未授转售出租转许可白标或供第三方使用服务本身的权利»]
      { required := [.«万小智»],
        excluded := [.«适用订单明许», .«附加协议明许»] }]
    (needs := ["订单", "附加协议"])

-- 系统 · 万小智时，双方对应的效果为用户与AI系统交互
def paragraph_189911 : Clause :=
  clause 189911 "@189911" "7dd809ebdb184886" [
    express .parties .effect .provider [.«用户与AI系统交互»] { required := [.«万小智»] },
    express .provider .possibility .user [.«概率模型产生不准不全误导信息»] { required := [.«万小智»] },
    express .provider .disclaimer .user [.«因使用依赖输出引起的误错疏漏等责任»] { required := [.«万小智»] }]

-- 输出 · 以下明确生成与评估的主体
def paragraph_190292 : Clause :=
  clause 190292 "@190292" "437bfc15c65594b3" [] (reason := "以下明确生成与评估的主体")

-- 立场 · 万小智时，双方对应的效果为输出依用户要求由用户生成且未必反映平台看法
def paragraph_190324 : Clause :=
  clause 190324 "4.59.2.(a)" "546d581ee2b123de" [
    express .parties .effect .provider [.«输出依用户要求由用户生成且未必反映平台看法»]
      { required := [.«万小智»] }] (sources := [190292])

-- 评估 · 万小智时，用户应独自审核全部输出准确适当可靠适用性并在行动前判断
def paragraph_190462 : Clause :=
  clause 190462 "4.59.2.(b)" "6076407080fcdc1c" [
    express .user .duty .provider [.«独自审核全部输出准确适当可靠适用性并在行动前判断»] { required := [.«万小智»] },
    express .user .liability .provider [.«依赖风险»] { required := [.«万小智»] }] (sources := [190292])

-- 决策 · 万小智时，用户承担的责任为依赖输出而作决定行为不作为
def paragraph_190801 : Clause :=
  clause 190801 "4.59.2.(c)" "7d094614c89d946d" [
    express .user .liability .provider [.«依赖输出而作决定行为不作为»]
      { required := [.«万小智»] }] (sources := [190292])

-- 限制 · 以下关于AI局限性与数据偏差
def paragraph_190915 : Clause :=
  clause 190915 "@190915" "112af1d35f2a7d17" [] (reason := "以下关于AI局限性与数据偏差")

-- 缺陷 · 万小智时，平台可能输出错误冒犯误导缺乏背景重复遗漏语义差异等
def paragraph_190947 : Clause :=
  clause 190947 "4.59.2.(a)@190947" "40d75debedbb3125" [
    express .provider .possibility .user [.«输出错误冒犯误导缺乏背景重复遗漏语义差异等»]
      { required := [.«万小智»] }] (sources := [190915])

-- 数据 · 万小智时，平台可能输出反映训练数据偏见错误过时及复杂推理判断局限
def paragraph_191362 : Clause :=
  clause 191362 "4.59.2.(b)@191362" "2a859692439b3637" [
    express .provider .possibility .user [.«输出反映训练数据偏见错误过时及复杂推理判断局限»]
      { required := [.«万小智»] }] (sources := [190915])

-- 内容 · 万小智时，平台尽力提供安全透明环境
def paragraph_191850 : Clause :=
  clause 191850 "@191850" "1a4d693b977fbb27" [
    express .provider .effort .user [.«提供安全透明环境»] { required := [.«万小智»] },
    express .provider .possibility .user [.«允许提供音视频提示代码上下文并据此生成信息代码等»] { required := [.«万小智»] },
    express .parties .effect .provider [.«输入输出共为用户内容及会员内容»] { required := [.«万小智»] },
    express .user .duty .provider [.«遵守会员内容条款»] { required := [.«万小智»] }] (needs := ["国际站会员协议@ACU"])

-- 限制 · 下列禁令包含本人实施许可和协助
def paragraph_192664 : Clause :=
  clause 192664 "@192664" "08e0b3d12301f4d4" [] (reason := "下列禁令包含本人实施许可和协助")

-- 个人 · 万小智时，用户不得为冒名信贷就业医疗等可能重大影响个人目的提交输入或请求制作输出
def paragraph_192719 : Clause :=
  clause 192719 "4.59.3.(i)" "d7bcff89e757771a" [
    express .user .ban .provider [.«为冒名信贷就业医疗等可能重大影响个人目的提交输入或请求制作输出»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 非法 · 万小智时，用户不得为违法有害不当用途提交生成传播内容含建可能违规的应用
def paragraph_193113 : Clause :=
  clause 193113 "4.59.3.(ii)" "ce3db5320be84fe8" [
    express .user .ban .provider [.«为违法有害不当用途提交生成传播内容含建可能违规的应用»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])
    (needs := ["使用政策"])

-- 虚假 · 万小智时，用户不得借服务或输出编造传播虚假误导信息
def paragraph_193348 : Clause :=
  clause 193348 "4.59.3.(iii)" "1ff1ad08d44a027d" [
    express .user .ban .provider [.«借服务或输出编造传播虚假误导信息»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 未授权 · 万小智时，用户不得借服务或输出未授权访问系统信息或欺骗他人
def paragraph_193443 : Clause :=
  clause 193443 "4.59.3.(iv)" "683a0570ad1de112" [
    express .user .ban .provider [.«借服务或输出未授权访问系统信息或欺骗他人»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 完整 · 万小智时，用户不得破坏平台或用户系统网络完整性或尝试未授权访问
def paragraph_193561 : Clause :=
  clause 193561 "4.59.3.(v)" "a109b9d48e9ee384" [
    express .user .ban .provider [.«破坏平台或用户系统网络完整性或尝试未授权访问»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 安全 · 万小智时，用户不得未授权探测测试规避安全控制
def paragraph_193746 : Clause :=
  clause 193746 "4.59.3.(vi)" "17c59333dccd794d" [
    express .user .ban .provider [.«未授权探测测试规避安全控制»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 干扰 · 万小智时，用户不得干扰破坏服务及所连网站网络运行
def paragraph_193953 : Clause :=
  clause 193953 "4.59.3.(vii)" "36cc4949cb6c29f1" [
    express .user .ban .provider [.«干扰破坏服务及所连网站网络运行»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 软件 · 万小智时，用户不得改动修复软件或制作软件派生作品
def paragraph_194165 : Clause :=
  clause 194165 "4.59.3.(viii)" "26b12e26ee2590b1" [
    express .user .ban .provider [.«改动修复软件或制作软件派生作品»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 逆向 · 万小智时，用户不得逆向工程反编译或反汇编
def paragraph_194277 : Clause :=
  clause 194277 "4.59.3.(ix)" "a4ddaf942b58b848" [
    express .user .ban .provider [.«逆向工程反编译或反汇编»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 提取 · 万小智时，用户不得手动或自动抓取挖掘蒸馏含输出的服务内容数据
def paragraph_194352 : Clause :=
  clause 194352 "4.59.3.(x)" "d7ea20faf61fb7e6" [
    express .user .ban .provider [.«手动或自动抓取挖掘蒸馏含输出的服务内容数据»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 避费 · 万小智时，用户不得为规避相关费用访问使用
def paragraph_194677 : Clause :=
  clause 194677 "4.59.3.(xi)" "850b51b1f677719a" [
    express .user .ban .provider [.«为规避相关费用访问使用»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 竞品 · 万小智时，用户不得用服务或输出等开发改进竞争或功能相近产品含模型
def paragraph_194755 : Clause :=
  clause 194755 "4.59.3.(xii)" "764f127862ea3304" [
    express .user .ban .provider [.«用服务或输出等开发改进竞争或功能相近产品含模型»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 滥用 · 万小智时，用户不得可能损害服务完整性能或他人正当使用的访问使用
def paragraph_195222 : Clause :=
  clause 195222 "4.59.3.(xiii)" "1ef3f8fc637fac07" [
    express .user .ban .provider [.«可能损害服务完整性能或他人正当使用的访问使用»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 损害 · 万小智时，用户不得限制妨碍他人使用、做平台合理认为令各方遭受责任损害含名誉的行为
def paragraph_195436 : Clause :=
  clause 195436 "4.59.3.(xiv)" "827add7fe0510ca9" [
    express .user .ban .provider [.«限制妨碍他人使用», .«做平台合理认为令各方遭受责任损害含名誉的行为»]
      { required := [.«万小智»] } (ways := [.direct, .allow, .assist])] (sources := [192664])

-- 审核 · 万小智时，平台有权技术自动或人工审查监测过滤修改输入生成内容
def paragraph_195720 : Clause :=
  clause 195720 "@195720" "598b5c99e4ffdd00" [
    express .provider .power .user [.«技术自动或人工审查监测过滤修改输入生成内容»] { required := [.«万小智»] },
    express .provider .noDuty .user [.«技术自动或人工审查监测过滤修改输入生成内容»] { required := [.«万小智»] },
    express .user .liability .provider [.«与账号相关全部行为»] { required := [.«万小智»] },
    express .provider .disclaimer .user [.«用户内容相关责任»] { required := [.«万小智»] },
    express .provider .power .user [.«暂停限制终止服务»] { required := [.«万小智», .«认为可能违约»] }]

-- 主体 · 以下四组责任以创建或运营应用并担任应用所有者为前提
def paragraph_196297 : Clause :=
  clause 196297 "@196297" "46ecdfc729af4ee0" [] (reason := "以下四组责任以创建或运营应用并担任应用所有者为前提")

-- 审核 · 万小智且应用所有者时，双方对应的效果为独立提供控制应用内容且平台不参与终端关系
def paragraph_196407 : Clause :=
  clause 196407 "4.59.4.(a)" "96c55ed734d4916c" [
    express .parties .effect .provider [.«独立提供控制应用内容且平台不参与终端关系»] { required := [.«万小智», .«应用所有者»] },
    express .user .duty .provider [.«发布前审查每个应用»] { required := [.«万小智», .«应用所有者»] },
    express .user .liability .provider [.«应用内容及全部商用非商用活动»] { required := [.«万小智», .«应用所有者»] },
    express .provider .disclaimer .otherUser [.«对终端用户责任»]
      { required := [.«万小智», .«应用所有者»] }] (sources := [196297])

-- 责任 · 应用所有者独自承担下列事项
def paragraph_196933 : Clause :=
  clause 196933 "4.59.4.(b)" "4781fd6b98883092" [] (sources := [196297]) (reason := "应用所有者独自承担下列事项")

-- 合规 · 万小智且应用所有者时，用户应确保应用和内容符合运营地或终端居住地法规行业标准
def paragraph_196969 : Clause :=
  clause 196969 "4.59.4.(i)" "232064c919d78309" [
    express .user .duty .provider [.«确保应用和内容符合运营地或终端居住地法规行业标准»]
      { required := [.«万小智», .«应用所有者»] }] (sources := [196933])

-- 权利 · 万小智且应用所有者时，用户应确保内容不侵害知产隐私等权利
def paragraph_197200 : Clause :=
  clause 197200 "4.59.4.(ii)" "b67cbc9a88524c57" [
    express .user .duty .provider [.«确保内容不侵害知产隐私等权利»]
      { required := [.«万小智», .«应用所有者»] }] (sources := [196933])

-- 政策 · 万小智且应用所有者时，用户应向终端用户提供自有隐私Cookie使用及必要退款政策
def paragraph_197362 : Clause :=
  clause 197362 "4.59.4.(iii)" "2277186e4dbf894b" [
    express .user .duty .otherUser [.«向终端用户提供自有隐私Cookie使用及必要退款政策»]
      { required := [.«万小智», .«应用所有者»] }] (sources := [196933])
    (needs := ["应用隐私和使用等政策"])

-- 支持 · 万小智且应用所有者时，用户应处理终端用户咨询投诉争议和支持请求
def paragraph_197593 : Clause :=
  clause 197593 "4.59.4.(iv)" "2cb45b4101e9aeb6" [
    express .user .duty .otherUser [.«处理终端用户咨询投诉争议和支持请求»]
      { required := [.«万小智», .«应用所有者»] }] (sources := [196933])

-- 迁移 · 万小智且应用所有者且使用自有域名时，用户应负责域名注册续费信息解析转移安全争议与遵守登记规则
def paragraph_197726 : Clause :=
  clause 197726 "4.59.4.(c)" "61475e47bf3ea78b" [
    express .user .duty .provider [.«负责域名注册续费信息解析转移安全争议与遵守登记规则»]
      { required := [.«万小智», .«应用所有者», .«使用自有域名»] },
    express .user .duty .provider [.«公开前迁至合法享有或控制的自有域名并核验迁移配置安全»]
      { required := [.«万小智», .«应用所有者», .«使用平台子域名»] },
    express .user .duty .group [.«为平台关联方抗辩赔偿含合理法律费用»]
      { required := [.«万小智», .«应用所有者», .«未完成或迟延迁移引致损失请求»] }] (sources := [196297])

-- 归属 · 万小智时，用户对应的效果为保留输入已有权益
def paragraph_198567 : Clause :=
  clause 198567 "@198567" "91fb12fec53c640f" [
    express .user .effect .provider [.«保留输入已有权益»] { required := [.«万小智»] },
    express .provider .effect .user [.«受本节所授许可约束让与所持输出权益»] { required := [.«万小智», .«平台有相应输出权益»] }]

-- 内容 · 万小智且提供用户内容时，用户对应的效果为接受以下条件
def paragraph_198788 : Clause :=
  clause 198788 "@198788" "c5ed4a276214bebc" [
    express .user .effect .provider [.«接受以下条件»] { required := [.«万小智», .«提供用户内容»] }]

-- 保证 · 以下为用户声明与保证
def paragraph_198880 : Clause :=
  clause 198880 "4.59.5.(a)" "884f8ac4857bb482" [] (sources := [198788]) (reason := "以下为用户声明与保证")

-- 许可 · 万小智且提供用户内容时，用户应确保按协议各目的提供输入及授予权利有所需权利许可授权告知同意
def paragraph_198922 : Clause :=
  clause 198922 "4.59.5.(i)" "c88e305fd05ce168" [
    express .user .duty .provider [.«确保按协议各目的提供输入及授予权利有所需权利许可授权告知同意»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [198880])

-- 权利 · 万小智且提供用户内容时，用户应保证所供输入及约定处理不违约违法侵权且不另增源码披露免费再分发等许可合同义务
def paragraph_199327 : Clause :=
  clause 199327 "4.59.5.(ii)" "c35d0b44df1461ec" [
    express .user .duty .provider [.«保证所供输入及约定处理不违约违法侵权且不另增源码披露免费再分发等许可合同义务»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [198880])

-- 保密 · 万小智且提供用户内容，排除双方另约或法律要求时，平台无须对用户内容保密
def paragraph_199941 : Clause :=
  clause 199941 "4.59.5.(iii)" "386d536feefd4596" [
    express .provider .noDuty .user [.«对用户内容保密»]
      { required := [.«万小智», .«提供用户内容»],
        excluded := [.«双方另约», .«法律要求»] }] (sources := [198880])

-- 成果 · 万小智且提供用户内容时，平台对应的效果为不主张用户内容所有权
def paragraph_200109 : Clause :=
  clause 200109 "4.59.5.(b)" "0af2d599e544bd75" [
    express .provider .effect .user [.«不主张用户内容所有权»] { required := [.«万小智», .«提供用户内容»] },
    express .user .permission .provider [.«使用输入输出»]
      { required := [.«万小智», .«提供用户内容», .«符合适用法律», .«符合协议», .«符合平台规则»] },
    express .parties .effect .provider [.«所含基础知产仍归平台或关联方»]
      { required := [.«万小智», .«提供用户内容», .«输出含平台基础知产»] }] (sources := [198788])

-- 重复 · 万小智且提供用户内容时，平台可能为其他用户生成相同相似输出
def paragraph_200513 : Clause :=
  clause 200513 "4.59.5.(i)@200513" "4ffbebbdbf529068" [
    express .provider .possibility .user [.«为其他用户生成相同相似输出»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [200109])

-- 保证 · 万小智且提供用户内容时，平台声明免于承担输出受知产保护保证
def paragraph_200654 : Clause :=
  clause 200654 "4.59.5.(ii)@200654" "c0669293161dd3c9" [
    express .provider .disclaimer .user [.«输出受知产保护保证»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [200109])

-- 跨境 · 万小智且提供用户内容时，平台对应的效果为仅为供给在平台关联方或分包商设施所在国传存处理
def paragraph_200792 : Clause :=
  clause 200792 "4.59.5.(c)" "4cb77d5b5db7055c" [
    express .provider .effect .user [.«仅为供给在平台关联方或分包商设施所在国传存处理»]
      { required := [.«万小智», .«提供用户内容»] },
    express .provider .possibility .user [.«需跨境传输»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [198788])

-- 地点 · 万小智且提供用户内容时，用户对应的效果为确认境外传输处理为账号管理及提供服务所必要并同意
def paragraph_201214 : Clause :=
  clause 201214 "@201214" "018c2509b9ba1da3" [
    express .user .effect .provider [.«确认境外传输处理为账号管理及提供服务所必要并同意»]
      { required := [.«万小智», .«提供用户内容»] },
    express .provider .permission .user [.«依产品条款代为传输存储处理内容以提供服务»]
      { required := [.«万小智», .«提供用户内容»] },
    express .provider .effect .user [.«传往中国香港并在香港处理»] { required := [.«万小智», .«提供用户内容»] },
    express .user .duty .provider [.«确保取得以下全球免许可费授权»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [200792])

-- 运营 · 万小智且提供用户内容时，相关主体可为运营含排障安全审查全球免许可费使用用户内容
def paragraph_201921 : Clause :=
  clause 201921 "4.59.5.(i)@201921" "cb55ab4d738bd896" [
    express .group .permission .user [.«为运营含排障安全审查全球免许可费使用用户内容»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [201214])

-- 提供 · 万小智且提供用户内容时，相关主体可为提供服务全球免许可费使用用户内容
def paragraph_202051 : Clause :=
  clause 202051 "4.59.5.(ii)@202051" "ce54c18a2c44c78f" [
    express .group .permission .user [.«为提供服务全球免许可费使用用户内容»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [201214])

-- 其他 · 万小智且提供用户内容时，相关主体可为条款另述或预期目的全球免许可费使用用户内容
def paragraph_202087 : Clause :=
  clause 202087 "4.59.5.(iii)@202087" "1d595d22f94ca1e0" [
    express .group .permission .user [.«为条款另述或预期目的全球免许可费使用用户内容»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [201214])

-- 责任 · 万小智且提供用户内容时，用户应确保平台代处理不侵害他人权益、负责适用数据保护合规
def paragraph_202154 : Clause :=
  clause 202154 "4.59.5.(d)" "e2315f1ca2072704" [
    express .user .duty .provider [.«确保平台代处理不侵害他人权益», .«负责适用数据保护合规»]
      { required := [.«万小智», .«提供用户内容»] },
    express .user .liability .provider [.«用户与终端使用用户内容所致争议»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [198788])
    (needs := ["数据处理附录@ACUD"])

-- 留存 · 万小智且提供用户内容且订阅或续期内时，平台应依供给需要存储用户内容
def paragraph_202646 : Clause :=
  clause 202646 "4.59.5.(e)" "28125d779ffb8f32" [
    express .provider .duty .user [.«依供给需要存储用户内容»] { required := [.«万小智», .«提供用户内容», .«订阅或续期内»] },
    express .provider .duty .user [.«依法律及标准技术备份流程合理期内从活动系统删除»]
      { required := [.«万小智», .«提供用户内容», .«经服务删除内容»] },
    express .provider .noDuty .user [.«继续保存用户内容»]
      { required := [.«万小智», .«提供用户内容»],
        excluded := [.«法规另有要求», .«平台书面明约»],
        alternatives := [.«服务期届满», .«终止服务»] },
    express .provider .power .user [.«删除用户内容»]
      { required := [.«万小智», .«提供用户内容»],
        excluded := [.«法规另有要求», .«平台书面明约»],
        alternatives := [.«服务期届满», .«终止服务»] },
    express .user .duty .provider [.«删除或到期终止前适当备份»]
      { required := [.«万小智», .«提供用户内容»] }] (sources := [198788])

-- 外部 · 万小智时，平台可能涉及第三方服务含自带模型插件
def paragraph_203459 : Clause :=
  clause 203459 "@203459" "4ef0217365f6740e" [
    express .provider .possibility .user [.«涉及第三方服务含自带模型插件»] { required := [.«万小智»] }]

-- 供给 · 万小智且使用第三方服务时，双方对应的效果为第三方服务由其服务商直接提供
def paragraph_203742 : Clause :=
  clause 203742 "4.59.6.(a)" "6fd6ac1e51965c18" [
    express .parties .effect .provider [.«第三方服务由其服务商直接提供»]
      { required := [.«万小智», .«使用第三方服务»] }] (sources := [203459])

-- 条款 · 万小智且使用第三方服务时，用户应遵守第三方使用隐私内容等附加条款
def paragraph_203821 : Clause :=
  clause 203821 "4.59.6.(b)" "d7bd6743e219079e" [
    express .user .duty .provider [.«遵守第三方使用隐私内容等附加条款»]
      { required := [.«万小智», .«使用第三方服务»] }] (sources := [203459])
    (needs := ["第三方使用政策条款"])

-- 共享 · 万小智且使用第三方服务时，平台可能为使用向第三方共享用户内容
def paragraph_204052 : Clause :=
  clause 204052 "4.59.6.(c)" "f81b48f3ca9a30b3" [
    express .provider .possibility .user [.«为使用向第三方共享用户内容»]
      { required := [.«万小智», .«使用第三方服务»] }] (sources := [203459])

-- 处理 · 万小智且使用第三方服务时，第三方可能收用披露处理所供个资等
def paragraph_204203 : Clause :=
  clause 204203 "4.59.6.(d)" "dfb063c114f6c84c" [
    express .external .possibility .user [.«收用披露处理所供个资等»] { required := [.«万小智», .«使用第三方服务»] },
    express .user .advice .provider [.«查第三方隐私政策»]
      { required := [.«万小智», .«使用第三方服务»] }] (sources := [203459])
    (needs := ["第三方隐私政策"])

-- 免责 · 万小智且使用第三方服务时，平台声明免于承担第三方服务含内容使用及输出等任何责任
def paragraph_204407 : Clause :=
  clause 204407 "4.59.6.(e)" "9e4af1d10c6197ff" [
    express .provider .disclaimer .user [.«第三方服务含内容使用及输出等任何责任»]
      { required := [.«万小智», .«使用第三方服务»] }] (sources := [203459])

-- 处置 · 以下三项以获知第三方内容情况为限
def paragraph_204635 : Clause :=
  clause 204635 "4.59.6.(f)" "1f3e90a6d42d7127" [] (sources := [203459]) (reason := "以下三项以获知第三方内容情况为限")

-- 权利 · 万小智且使用第三方服务且知悉内容侵犯第三方权利时，平台有权采取适当措施移除或禁访问全部或部分第三方内容
def paragraph_204687 : Clause :=
  clause 204687 "4.59.6.(i)" "22b588b4fa397130" [
    express .provider .power .user [.«采取适当措施移除或禁访问全部或部分第三方内容»]
      { required := [.«万小智», .«使用第三方服务», .«知悉内容侵犯第三方权利»] }] (sources := [204635])

-- 协议 · 万小智且使用第三方服务且知悉内容违约时，平台有权采取适当措施移除或禁访问全部或部分第三方内容
def paragraph_204725 : Clause :=
  clause 204725 "4.59.6.(ii)" "12d0b1bd5b9c5991" [
    express .provider .power .user [.«采取适当措施移除或禁访问全部或部分第三方内容»]
      { required := [.«万小智», .«使用第三方服务», .«知悉内容违约»] }] (sources := [204635])

-- 风险 · 万小智且使用第三方服务且知悉可能危害平台用户或第三人时，平台有权采取适当措施移除或禁访问全部或部分第三方内容
def paragraph_204757 : Clause :=
  clause 204757 "4.59.6.(iii)" "3d81a428c7ac0488" [
    express .provider .power .user [.«采取适当措施移除或禁访问全部或部分第三方内容»]
      { required := [.«万小智», .«使用第三方服务», .«知悉可能危害平台用户或第三人»] }] (sources := [204635])

-- 终止 · 万小智且用户违约时，平台有权不通知立即暂停或终止服务
def paragraph_204963 : Clause :=
  clause 204963 "@204963" "1291d5f0201df0ad" [
    express .provider .power .user [.«不通知立即暂停或终止服务»] { required := [.«万小智», .«用户违约»] },
    express .user .effect .provider [.«相应使用权自动终止»]
      { required := [.«万小智»],
        alternatives := [.«终止服务», .«相应功能终止»] },
    express .provider .power .user [.«可删除所存用户内容»]
      { required := [.«万小智»],
        alternatives := [.«终止服务», .«相应功能终止»] },
    express .provider .power .user [.«禁止继续使用访问»] { required := [.«万小智», .«因故终止用户账号»] },
    express .provider .disclaimer .user [.«暂停终止及删除责任»] { required := [.«万小智»] }]

-- 费用 · 万小智时，用户可依订单和账号内程序取消或不续
def paragraph_205629 : Clause :=
  clause 205629 "@205629" "cfce0c1c30d5a60c" [
    express .user .permission .provider [.«依订单和账号内程序取消或不续»] { required := [.«万小智»] },
    express .parties .effect .provider [.«费用续订取消及退款由订单和支付税费条款调整»]
      { required := [.«万小智»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410])
    (needs := ["适用订单", "支付与税费条款"])

-- 角色 · 阿里云认证时，双方对应的效果为PearsonVUE受托提供场地并为相关数据次处理者
def paragraph_205927 : Clause :=
  clause 205927 "4.60.(a)" "52656bb9bcbe6adf" [
    express .parties .effect .provider [.«PearsonVUE受托提供场地并为相关数据次处理者»] { required := [.«阿里云认证»] }]

-- 身份 · 阿里云认证时，用户应确保提交注册前本人或终端用户读懂考试规则并提供真实有效身份
def paragraph_206201 : Clause :=
  clause 206201 "(b).(i)" "d35fe8dd28eec343" [
    express .user .duty .provider [.«确保提交注册前本人或终端用户读懂考试规则并提供真实有效身份»]
      { required := [.«阿里云认证»] }]
    (needs := ["考试相关要求"])

-- 取消 · 不退费按查出不实或实际取消资格分读
def paragraph_206450 : Clause :=
  clause 206450 "(b).(ii)" "c82f7ca0abd6d630" [
    express .provider .power .user [.«核验终端身份信息»] { required := [.«阿里云认证»] },
    express .provider .power .otherUser [.«取消终端认证资格»] { required := [.«阿里云认证», .«发现与真实身份不符»] },
    express .provider .effect .user [.«不退款»]
      { required := [.«阿里云认证», .«发现与真实身份不符»],
        excluded := [.«授权经销分销客户或终端用户»] } (reading := .certificateFinding),
    express .provider .effect .user [.«不退款»]
      { required := [.«阿里云认证», .«发现与真实身份不符», .«已取消资格»],
        excluded := [.«授权经销分销客户或终端用户»] } (reading := .certificateDecision)] (sources := [2410])

-- 成绩 · 阿里云认证时，平台对应的效果为不提供详细分数及复查服务
def paragraph_206739 : Clause :=
  clause 206739 "(b).(c)" "dd36af25306c948a" [
    express .provider .effect .user [.«不提供详细分数及复查服务»] { required := [.«阿里云认证»] }]

-- 授权 · 下列为提交终端用户个资前的要求
def paragraph_206826 : Clause :=
  clause 206826 "(b).(d)" "f8f78b4b7cfbeed1" [] (reason := "下列为提交终端用户个资前的要求")

-- 同意 · 阿里云认证且拟提交终端个资时，用户应依法取得全部必要同意授权
def paragraph_206978 : Clause :=
  clause 206978 "(b).(i)@206978" "b7651601e8f951b9" [
    express .user .duty .provider [.«依法取得全部必要同意授权»]
      { required := [.«阿里云认证», .«拟提交终端个资»] }] (sources := [206826])

-- 告知 · 阿里云认证且拟提交终端个资时，用户应告知数据类别处理目的及平台和PearsonVUE身份
def paragraph_207103 : Clause :=
  clause 207103 "(b).(ii)@207103" "4b2dc866f4b38e28" [
    express .user .duty .otherUser [.«告知数据类别处理目的及平台和PearsonVUE身份»]
      { required := [.«阿里云认证», .«拟提交终端个资»] }] (sources := [206826])

-- 跨境 · 阿里云认证且拟提交终端个资且涉及跨境传输时，用户应取得有效出境同意
def paragraph_207346 : Clause :=
  clause 207346 "(b).(iii)" "fe7dc2e758dcddfe" [
    express .user .duty .provider [.«取得有效出境同意»]
      { required := [.«阿里云认证», .«拟提交终端个资», .«涉及跨境传输»] }] (sources := [206826])

-- 禁令 · 阿里云认证时，用户应确保终端用户不损害品牌认证信誉或违法
def paragraph_207430 : Clause :=
  clause 207430 "(b).(e)" "49a721d8a05758eb" [
    express .user .duty .provider [.«确保终端用户不损害品牌认证信誉或违法»] { required := [.«阿里云认证»] }]

-- 伪造 · 阿里云认证时，用户应确保终端用户不发布分发伪造篡改证书题库答案材料
def paragraph_207830 : Clause :=
  clause 207830 "(b).(i)@207830" "19e9db99272c9024" [
    express .user .duty .provider [.«确保终端用户不发布分发伪造篡改证书题库答案材料»]
      { required := [.«阿里云认证»] }] (sources := [207430])

-- 宣传 · 阿里云认证时，用户应确保终端用户不推广提供误导虚假欺诈信息服务
def paragraph_207994 : Clause :=
  clause 207994 "(b).(ii)@207994" "f54058c9f94a3d1e" [
    express .user .duty .provider [.«确保终端用户不推广提供误导虚假欺诈信息服务»]
      { required := [.«阿里云认证»] }] (sources := [207430])

-- 贬损 · 阿里云认证时，用户应确保终端用户不公开贬损破坏权威公正或声誉
def paragraph_208156 : Clause :=
  clause 208156 "(b).(iii)@208156" "8183842b80bcc8ef" [
    express .user .duty .provider [.«确保终端用户不公开贬损破坏权威公正或声誉»]
      { required := [.«阿里云认证»] }] (sources := [207430])

-- 作弊 · 阿里云认证时，用户应确保终端用户不协助引诱参与作弊替考泄题等
def paragraph_208307 : Clause :=
  clause 208307 "(b).(iv)" "7eb8576e9d277c1b" [
    express .user .duty .provider [.«确保终端用户不协助引诱参与作弊替考泄题等»]
      { required := [.«阿里云认证»] }] (sources := [207430])

-- 其他 · 阿里云认证时，用户应确保终端用户不从事平台合理认为有损利益的行为
def paragraph_208469 : Clause :=
  clause 208469 "(b).(v)" "23a43a5712846552" [
    express .user .duty .provider [.«确保终端用户不从事平台合理认为有损利益的行为»]
      { required := [.«阿里云认证»] }] (sources := [207430])

-- 处置 · 列举终端违规后的平台权限
def paragraph_208561 : Clause :=
  clause 208561 "(b).(f)" "78ccc5c80f2db154" [] (sources := [207430]) (reason := "列举终端违规后的平台权限")

-- 中止 · 阿里云认证且终端用户违反认证禁令时，平台有权立即终止其全部部分认证服务含考试资格授权码考试券
def paragraph_208714 : Clause :=
  clause 208714 "(b).(i)@208714" "3e3c0beb5ad2cdd3" [
    express .provider .power .otherUser [.«立即终止其全部部分认证服务含考试资格授权码考试券»]
      { required := [.«阿里云认证», .«终端用户违反认证禁令»] }] (sources := [208561])

-- 公示 · 阿里云认证且终端用户违反认证禁令时，平台有权宣告所得认证无效并在官网及合作平台公布违规事实
def paragraph_208910 : Clause :=
  clause 208910 "(b).(ii)@208910" "22ec272342361b06" [
    express .provider .power .otherUser [.«宣告所得认证无效并在官网及合作平台公布违规事实»]
      { required := [.«阿里云认证», .«终端用户违反认证禁令»] }] (sources := [208561])

-- 退款 · 阿里云认证且终端用户违反认证禁令，排除授权经销分销客户或终端用户时，平台有权拒退授权码或其他相关费用
def paragraph_209071 : Clause :=
  clause 209071 "(b).(iii)@209071" "95a49d08057ab9b8" [
    express .provider .power .user [.«拒退授权码或其他相关费用»]
      { required := [.«阿里云认证», .«终端用户违反认证禁令»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [208561, 2410])

-- 券 · 阿里云认证且终端用户违反认证禁令时，平台有权作废关联全部未用考试券
def paragraph_209169 : Clause :=
  clause 209169 "(b).(iv)@209169" "313eeb13cb40dd58" [
    express .provider .power .otherUser [.«作废关联全部未用考试券»] { required := [.«阿里云认证», .«终端用户违反认证禁令»] },
    express .provider .disclaimer .otherUser [.«作废补偿责任»]
      { required := [.«阿里云认证», .«终端用户违反认证禁令», .«已作废关联未用考券»] }] (sources := [208561])

-- 索赔 · 阿里云认证且终端用户违反认证禁令且平台因此受损时，平台可请求向用户求偿
def paragraph_209274 : Clause :=
  clause 209274 "(b).(v)@209274" "1d84fc84039993c1" [
    express .provider .claim .user [.«向用户求偿»]
      { required := [.«阿里云认证», .«终端用户违反认证禁令», .«平台因此受损»] }] (sources := [208561])

-- 授权 · 阿里云认证且未取得或维持有效终端授权引致时，用户应赔偿保障平台所受请求损失损害
def paragraph_209378 : Clause :=
  clause 209378 "(b).(g)" "c71433203f18c144" [
    express .user .duty .provider [.«赔偿保障平台所受请求损失损害»] { required := [.«阿里云认证», .«未取得或维持有效终端授权引致»] }]

-- 定义 · 容器服务时，双方对应的效果为含当时网站所列ACR镜像ACK编排ACS计算等服务
def paragraph_209647 : Clause :=
  clause 209647 "4.61.a)" "72c830a99ed12aa6" [
    express .parties .effect .provider [.«含当时网站所列ACR镜像ACK编排ACS计算等服务»] { required := [.«容器服务»] }]

-- 必需 · 容器服务时，平台可能包含另有通知条款的必需软件服务
def paragraph_209969 : Clause :=
  clause 209969 "b).i@209969" "763d86aa5a530f7b" [
    express .provider .possibility .user [.«包含另有通知条款的必需软件服务»] { required := [.«容器服务»] },
    express .parties .effect .provider [.«版权归通知所列权利人»] { required := [.«容器服务», .«必需第三方软件或服务»] },
    express .parties .priority .provider [.«本条款优先»]
      { required := [.«容器服务», .«必需第三方软件或服务», .«条款冲突»] }
      (takesPriority := ["第三方条款"])]
    (needs := ["第三方条款", "第三方通知", "容器服务文档"])

-- 随附 · 容器服务时，平台可能随附便利软件
def paragraph_210444 : Clause :=
  clause 210444 "b).ii@210444" "3c79d8603931b8ce" [
    express .provider .possibility .user [.«随附便利软件»] { required := [.«容器服务»] },
    express .parties .effect .provider [.«便利软件非产品组成亦非必需且受自有许可管理»]
      { required := [.«容器服务», .«另附便利软件»] },
    express .user .ban .provider [.«安装或使用便利软件»]
      { required := [.«容器服务», .«另附便利软件»],
        excluded := [.«同意遵守相应许可»] },
    express .provider .disclaimer .user [.«合法安全准确保证及所生损害»]
      { required := [.«容器服务», .«另附便利软件»] }]
    (needs := ["随附软件许可"])

-- 源码 · 容器服务时，双方对应的效果为本节不授经反编译逆向等访问使用源码权
def paragraph_211045 : Clause :=
  clause 211045 "b).iii@211045" "382d218297e0a4ab" [
    express .parties .effect .provider [.«本节不授经反编译逆向等访问使用源码权»] { required := [.«容器服务»] }]

-- 开源 · 容器服务时，用户不得使本产品全部或部分可能受开源许可约束地使用部署
def paragraph_211204 : Clause :=
  clause 211204 "b).iv" "518756bd8b2c3956" [
    express .user .ban .provider [.«使本产品全部或部分可能受开源许可约束地使用部署»] { required := [.«容器服务»] }]

-- 形式 · 容器服务且使用修改分发以公开分发源码为条件时，双方对应的效果为属列举的开源条件
def paragraph_211544 : Clause :=
  clause 211544 "b)(1)" "692492c1d7e1b69f" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«容器服务», .«使用修改分发以公开分发源码为条件»] }] (sources := [211204])

-- 派生 · 同段含派生许可及免费再分发两项
def paragraph_211594 : Clause :=
  clause 211594 "b)(2)" "ce8fbb88f187f2d0" [
    express .parties .effect .provider [.«属列举的开源条件»]
      { required := [.«容器服务»],
        alternatives := [.«使用修改分发以许可派生作品为条件», .«使用修改分发以可免费再分发为条件»] }] (sources := [211204])

-- 镜像 · 容器服务时，用户可使用独立第三方镜像
def paragraph_211710 : Clause :=
  clause 211710 "@211710" "409818038e2dcb75" [
    express .user .permission .provider [.«使用独立第三方镜像»] { required := [.«容器服务»] },
    express .parties .effect .provider [.«第三方镜像不属于平台服务»] { required := [.«容器服务»] },
    express .user .liability .provider [.«全部风险»] { required := [.«容器服务», .«使用部署第三方镜像»] },
    express .user .effect .provider [.«接受下列附加条款»] { required := [.«容器服务», .«使用部署第三方镜像»] }]

-- 发布 · 容器服务且使用部署第三方镜像时，第三方承担的责任为发布者独自对第三方镜像负责
def paragraph_212120 : Clause :=
  clause 212120 "c).i@212120" "873a7a09db3b27f3" [
    express .external .liability .user [.«发布者独自对第三方镜像负责»] { required := [.«容器服务», .«使用部署第三方镜像»] },
    express .user .possibility .provider [.«需接受另行条款»] { required := [.«容器服务», .«使用部署第三方镜像»] },
    express .provider .disclaimer .user [.«镜像责任»] { required := [.«容器服务», .«使用部署第三方镜像»] },
    express .provider .effect .user [.«不控制选择不预筛常规监控编辑»]
      { required := [.«容器服务», .«使用部署第三方镜像»] }] (sources := [211710])
    (needs := ["第三方镜像发布者条款"])

-- 确认 · 下列两项区分平台责任与使用风险
def paragraph_212656 : Clause :=
  clause 212656 "c).ii" "269ef08e86d42737" [] (sources := [211710]) (reason := "下列两项区分平台责任与使用风险")

-- 保证 · 容器服务且使用部署第三方镜像时，平台对应的效果为不代表任一方
def paragraph_212692 : Clause :=
  clause 212692 "1@212692" "fed815c3ebc6388f" [
    express .provider .effect .user [.«不代表任一方»] { required := [.«容器服务», .«使用部署第三方镜像»] },
    express .provider .disclaimer .user [.«镜像质量可靠权利适用性及双方另行签约能力等责任»]
      { required := [.«容器服务», .«使用部署第三方镜像»] }] (sources := [211710, 212656])

-- 风险 · 容器服务且使用部署第三方镜像时，用户承担的责任为购买使用镜像全部风险
def paragraph_213262 : Clause :=
  clause 213262 "2@213262" "bbb0587e335d697d" [
    express .user .liability .provider [.«购买使用镜像全部风险»]
      { required := [.«容器服务», .«使用部署第三方镜像»] }] (sources := [211710, 212656])

-- 处置 · 容器服务，其他客户投诉或知识产权侵权通知或法定移除指令或平台认为违约违法或不当或平台认为其他恰当理由时，平台有权随时筛查删除禁用移除镜像及功能
def paragraph_213389 : Clause :=
  clause 213389 "2.iii@213389" "8d592b24913e3327" [
    express .provider .power .user [.«随时筛查删除禁用移除镜像及功能»]
      { required := [.«容器服务»],
        alternatives := [.«其他客户投诉», .«知识产权侵权通知», .«法定移除指令», .«平台认为违约违法或不当», .«平台认为其他恰当理由»] }] (sources := [211710])

-- 核权 · 容器服务时，平台对应的效果为不核验发布等权限
def paragraph_213893 : Clause :=
  clause 213893 "2.iv@213893" "69704da7f492aab0" [
    express .provider .effect .user [.«不核验发布等权限»] { required := [.«容器服务»] },
    express .provider .disclaimer .user [.«明示默示质量不侵权连续无错安全无数据等损害保证»]
      { required := [.«容器服务», .«法律允许»] }] (sources := [211710])

-- 补偿 · 容器服务且使用部署第三方镜像，因使用部署镜像引起或因违反产品条款引起时，用户应赔偿保障平台关联方董高职员各项损失请求罚款责任
def paragraph_214654 : Clause :=
  clause 214654 "2.v@214654" "9f0105aedde6b0c8" [
    express .user .duty .group [.«赔偿保障平台关联方董高职员各项损失请求罚款责任»]
      { required := [.«容器服务», .«使用部署第三方镜像»],
        alternatives := [.«因使用部署镜像引起», .«因违反产品条款引起»] }] (sources := [211710])

-- 损失 · 容器服务且使用部署第三方镜像且因使用部署镜像引起且法律允许时，平台声明免于承担各请求依据下的一切损害
def paragraph_214994 : Clause :=
  clause 214994 "2.vi@214994" "e0285f8e375c75af" [
    express .provider .disclaimer .user [.«各请求依据下的一切损害»]
      { required := [.«容器服务», .«使用部署第三方镜像», .«因使用部署镜像引起», .«法律允许»] }] (sources := [211710])

-- 授权 · 容器服务且使用部署由用户许可或授权时，用户对应的效果为使用部署含代表代理服务商客户及其他获准者
def paragraph_215449 : Clause :=
  clause 215449 "2@215449" "4679713e6d610679" [
    express .user .effect .provider [.«使用部署含代表代理服务商客户及其他获准者»]
      { required := [.«容器服务», .«使用部署由用户许可或授权»] }] (sources := [211710])

-- 兼容 · 容器服务时，用户应独立评估与所选系统数据库软硬件兼容性
def paragraph_215762 : Clause :=
  clause 215762 "2.d)" "ad179106d0446bd2" [
    express .user .duty .provider [.«独立评估与所选系统数据库软硬件兼容性»] { required := [.«容器服务»] }]

-- 适用 · 下列适用于ACK和ACS
def paragraph_215917 : Clause :=
  clause 215917 "2.e)" "1ec0f7798ea4e9c2" [] (reason := "下列适用于ACK和ACS")

-- 代办 · 容器服务且ACK或ACS时，用户应确保安装部署操作指定服务产品所需权限
def paragraph_216035 : Clause :=
  clause 216035 "2.i" "986ee4a947ec3ece" [
    express .user .duty .provider [.«确保安装部署操作指定服务产品所需权限»] { required := [.«容器服务», .«ACK或ACS»] },
    express .user .effect .provider [.«依指示执行视为用户授权»]
      { required := [.«容器服务», .«ACK或ACS», .«平台依指令操作»] },
    express .user .liability .provider [.«相应操作及后果»]
      { required := [.«容器服务», .«ACK或ACS», .«平台依指令操作»] }] (sources := [215917])

-- 开发 · 容器服务且ACK或ACS时，用户承担的责任为自有编码业务逻辑配置等操作
def paragraph_216381 : Clause :=
  clause 216381 "2.ii" "ab5709674a5fb13e" [
    express .user .liability .provider [.«自有编码业务逻辑配置等操作»]
      { required := [.«容器服务», .«ACK或ACS»] }] (sources := [215917])

-- 终止 · 容器服务且ACK或ACS且已开通时，用户可开通即使用
def paragraph_216479 : Clause :=
  clause 216479 "2.iii@216479" "77613a791cee2642" [
    express .user .permission .provider [.«开通即使用»] { required := [.«容器服务», .«ACK或ACS», .«已开通»] },
    express .provider .effect .user [.«停止供给»]
      { required := [.«容器服务», .«ACK或ACS», .«已删除集群»] }] (sources := [215917])

-- 外呼 · RealCallBuddy时，双方对应的效果为基于千问的语音识别合成处理等外呼服务
def paragraph_216639 : Clause :=
  clause 216639 "4.62.a)" "ac3fec52ce698cac" [
    express .parties .effect .provider [.«基于千问的语音识别合成处理等外呼服务»] { required := [.«RealCallBuddy»] }]

-- 经营 · RealCallBuddy时，用户应保证含终端服务的活动在经营许可范围并持续合规
def paragraph_216976 : Clause :=
  clause 216976 "4.62.i)" "4f4f5a0d715c5d6d" [
    express .user .duty .provider [.«保证含终端服务的活动在经营许可范围并持续合规»]
      { required := [.«RealCallBuddy»] }] (sources := [216639])

-- 资源 · RealCallBuddy时，用户应用前自费取得合规电信资源
def paragraph_217288 : Clause :=
  clause 217288 "4.62.ii)" "3580beba93b84ea4" [
    express .user .duty .provider [.«用前自费取得合规电信资源»] { required := [.«RealCallBuddy»] },
    express .user .liability .provider [.«采购使用电信资源»] { required := [.«RealCallBuddy»] },
    express .provider .effect .user [.«不视为电信资源提供者»] { required := [.«RealCallBuddy»] },
    express .provider .disclaimer .user [.«电信资源相关责任»]
      { required := [.«RealCallBuddy»] }] (sources := [216639])

-- 人工智能 · RealCallBuddy时，用户应遵守各运营部署使用地适用AI法规命令标准许可及开发训练部署使用输出合规
def paragraph_217724 : Clause :=
  clause 217724 "4.62.iii)" "8e5ead513d7219e0" [
    express .user .duty .provider [.«遵守各运营部署使用地适用AI法规命令标准许可及开发训练部署使用输出合规»]
      { required := [.«RealCallBuddy»] }] (sources := [216639])

-- 数据 · RealCallBuddy时，用户应遵守各运营部署使用地数据隐私规则含流转跨境、按三点七取得有效完整个资处理授权
def paragraph_218204 : Clause :=
  clause 218204 "4.62.iv)" "e610435b4d1520b7" [
    express .user .duty .provider [.«遵守各运营部署使用地数据隐私规则含流转跨境», .«按三点七取得有效完整个资处理授权»]
      { required := [.«RealCallBuddy»] }] (sources := [216639, 7365])

-- 录音 · RealCallBuddy且使用录音时，用户应确保遵守各录音地适用法律
def paragraph_218803 : Clause :=
  clause 218803 "4.62.(A)" "963791d1d0de9c21" [
    express .user .duty .provider [.«确保遵守各录音地适用法律»]
      { required := [.«RealCallBuddy», .«使用录音»] }] (sources := [218204])

-- 当事人 · 主句写全体，括注依法可能要求单方或全体。另查后款框架
def paragraph_219093 : Clause :=
  clause 219093 "4.62.(i)" "332044d0df87dd70" [
    express .user .duty .provider [.«依法定形式取得全部当事人有效知情同意»]
      { required := [.«RealCallBuddy», .«使用录音»] } (reading := .recordAll),
    express .user .duty .provider [.«依法定形式取得全部当事人有效知情同意»]
      { required := [.«RealCallBuddy», .«使用录音», .«录音地要求全体同意»] } (reading := .recordLocal),
    express .user .duty .provider [.«依法定形式取得所需一方有效知情同意»]
      { required := [.«RealCallBuddy», .«使用录音», .«录音地只要求一方»] } (reading := .recordLocal)] (sources := [218803])

-- 提示 · RealCallBuddy且使用录音时，用户应清晰告知录音全部被录者
def paragraph_219305 : Clause :=
  clause 219305 "4.62.(ii)" "1da9587f44cb809c" [
    express .user .duty .provider [.«清晰告知录音全部被录者»]
      { required := [.«RealCallBuddy», .«使用录音»] }] (sources := [218803])

-- 行业 · RealCallBuddy且使用录音时，用户应遵守金融医疗电信等适用行业录音要求
def paragraph_219419 : Clause :=
  clause 219419 "4.62.(iii)" "9a28a3b6b54eb6d0" [
    express .user .duty .provider [.«遵守金融医疗电信等适用行业录音要求»]
      { required := [.«RealCallBuddy», .«使用录音»] }] (sources := [218803])

-- 保存 · RealCallBuddy且使用录音时，用户应只在法律允许或要求期间保留录音
def paragraph_219577 : Clause :=
  clause 219577 "4.62.(iv)" "33f830f3d2570155" [
    express .user .duty .provider [.«只在法律允许或要求期间保留录音»]
      { required := [.«RealCallBuddy», .«使用录音»] }] (sources := [218803])

-- 机制 · RealCallBuddy时，用户应实施维持合规同意机制至少符合以下条件
def paragraph_219673 : Clause :=
  clause 219673 "4.62.(B)" "1b37a32b93820c14" [
    express .user .duty .provider [.«实施维持合规同意机制至少符合以下条件»]
      { required := [.«RealCallBuddy»] }] (sources := [218204])

-- 事前 · RealCallBuddy且拟录音时，用户应录音开始前通知并取得所有当事人授权
def paragraph_219769 : Clause :=
  clause 219769 "4.62.(i)@219769" "dfaa08d9709f38f0" [
    express .user .duty .provider [.«录音开始前通知并取得所有当事人授权»]
      { required := [.«RealCallBuddy», .«拟录音»] }] (sources := [219673])

-- 记录 · RealCallBuddy时，用户应建立记录存储同意的机制
def paragraph_219864 : Clause :=
  clause 219864 "4.62.(ii)@219864" "01b6dca83c226b86" [
    express .user .duty .provider [.«建立记录存储同意的机制»]
      { required := [.«RealCallBuddy»] }] (sources := [219673])

-- 撤回 · RealCallBuddy且适用法要求时，用户应设撤回处理程序
def paragraph_219923 : Clause :=
  clause 219923 "4.62.(iii)@219923" "44032cead5b17609" [
    express .user .duty .provider [.«设撤回处理程序»]
      { required := [.«RealCallBuddy», .«适用法要求»] }] (sources := [219673])

-- 审计 · RealCallBuddy时，用户应定期审核录音合规
def paragraph_220013 : Clause :=
  clause 220013 "4.62.(iv)@220013" "e5f1e16ea4e1d8b9" [
    express .user .duty .provider [.«定期审核录音合规»] { required := [.«RealCallBuddy»] },
    express .user .liability .provider [.«录音导致请求投诉监管罚金损害»]
      { required := [.«RealCallBuddy», .«使用录音»] },
    express .provider .disclaimer .user [.«用户录音活动责任»]
      { required := [.«RealCallBuddy»] }] (sources := [219673])

-- 审查 · RealCallBuddy时，平台有权自动或人工检测阻止禁用内容
def paragraph_220523 : Clause :=
  clause 220523 "4.62.b)" "ce4aedf60ae35cbc" [
    express .provider .power .user [.«自动或人工检测阻止禁用内容»] { required := [.«RealCallBuddy»] },
    express .provider .power .user [.«拒绝处理生成传输内容»]
      { required := [.«RealCallBuddy», .«善意认为违反法律条款或政策»] },
    express .provider .noDuty .user [.«审查所交内容»] { required := [.«RealCallBuddy»] },
    express .parties .effect .provider [.«审查处理不构成批准背书»] { required := [.«RealCallBuddy»] },
    express .provider .disclaimer .user [.«用户内容责任»] { required := [.«RealCallBuddy»] },
    express .user .liability .provider [.«无论是否筛查独承担账号下及服务用户所用内容»]
      { required := [.«RealCallBuddy»] }]
    (needs := ["适用政策"])

-- 用途 · 以下分别列明不得用于的活动
def paragraph_221548 : Clause :=
  clause 221548 "4.62.c)" "0e08ec807cef17e1" [] (reason := "以下分别列明不得用于的活动")

-- 联系 · 自动外呼按独立项目或限不必要或非请求场景两读
def paragraph_221657 : Clause :=
  clause 221657 "4.62.i)@221657" "a115ce528cdaad0e" [
    express .user .ban .provider [.«恶意骚扰垃圾信息及不必要或未经请求的联系»] { required := [.«RealCallBuddy»] },
    express .user .ban .provider [.«自动外呼»]
      { required := [.«RealCallBuddy»] } (reading := .allAutoCalls),
    express .user .ban .provider [.«自动外呼»]
      { required := [.«RealCallBuddy»],
        alternatives := [.«不必要联系», .«非请求联系»] } (reading := .intrusiveAutoCalls)] (sources := [221548])

-- 欺诈 · RealCallBuddy时，用户不得欺诈诈骗钓鱼及误导行为
def paragraph_221767 : Clause :=
  clause 221767 "4.62.ii)@221767" "a33748794d65c201" [
    express .user .ban .provider [.«欺诈诈骗钓鱼及误导行为»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 违法 · RealCallBuddy时，用户不得违反适用电信消保反诈等法规监管令
def paragraph_221834 : Clause :=
  clause 221834 "4.62.iii)@221834" "2a864a322f586734" [
    express .user .ban .provider [.«违反适用电信消保反诈等法规监管令»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 权利 · RealCallBuddy时，用户不得侵犯第三方隐私公开知产等权利
def paragraph_222028 : Clause :=
  clause 222028 "4.62.iv)@222028" "839b2e80a0c833b5" [
    express .user .ban .provider [.«侵犯第三方隐私公开知产等权利»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 内容 · RealCallBuddy时，用户不得生成分发违法有害威胁侮辱诽谤淫秽等内容
def paragraph_222172 : Clause :=
  clause 222172 "4.62.v)" "e9bf5a37781efb76" [
    express .user .ban .provider [.«生成分发违法有害威胁侮辱诽谤淫秽等内容»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 安全 · RealCallBuddy时，用户不得规避或尝试规避审核安全措施
def paragraph_222315 : Clause :=
  clause 222315 "4.62.vi)" "c34a00037e591c3a" [
    express .user .ban .provider [.«规避或尝试规避审核安全措施»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 竞争 · RealCallBuddy时，用户不得用于构建竞品
def paragraph_222446 : Clause :=
  clause 222446 "4.62.vii)" "66aca6aa0e69375b" [
    express .user .ban .provider [.«用于构建竞品»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 其他 · RealCallBuddy时，用户不得法律或条款其他禁止用途
def paragraph_222528 : Clause :=
  clause 222528 "4.62.viii)" "9f7d5d951a29e3dc" [
    express .user .ban .provider [.«法律或条款其他禁止用途»]
      { required := [.«RealCallBuddy»] }] (sources := [221548])

-- 后果 · RealCallBuddy且从事禁止行为且具备通知可行性时，平台应及时暂停或终止使用权前通知
def paragraph_222597 : Clause :=
  clause 222597 "4.62.d)" "1969a4e8a789ef8d" [
    express .provider .duty .user [.«及时暂停或终止使用权前通知»]
      { required := [.«RealCallBuddy», .«从事禁止行为», .«具备通知可行性»] },
    express .parties .effect .provider [.«通知不生额外责任义务»] { required := [.«RealCallBuddy»] },
    express .user .liability .provider [.«因禁止行为停终引致全部后果风险损失»]
      { required := [.«RealCallBuddy», .«因禁止行为被停终»] },
    express .provider .disclaimer .user [.«相应处置责任»]
      { required := [.«RealCallBuddy», .«因禁止行为被停终»] }]
    (needs := ["主协议@ACU"])

-- 用途 · RealCallBuddy时，双方对应的效果为输入输出中间衍生均属业务数据
def paragraph_223415 : Clause :=
  clause 223415 "4.62.e)" "9a78791c82c82ac5" [
    express .parties .effect .provider [.«输入输出中间衍生均属业务数据»] { required := [.«RealCallBuddy»] },
    express .provider .duty .user [.«仅为执行服务指示使用», .«采取符合行业标准的技术组织保护措施»]
      { required := [.«RealCallBuddy»] },
    express .provider .ban .user [.«披露复制传播业务数据»]
      { required := [.«RealCallBuddy»],
        excluded := [.«用户指示»] },
    express .provider .ban .user [.«用于模型改进微调测试基准等»]
      { required := [.«RealCallBuddy»],
        excluded := [.«另行明确事先书面同意»] },
    express .provider .duty .user [.«去标识或匿名化并最小必要依法使用»]
      { required := [.«RealCallBuddy», .«用于模型改进微调测试基准等»] }]

-- 限制 · 关于生成内容的确认
def paragraph_224535 : Clause :=
  clause 224535 "4.62.f)" "7c0215e4e815e786" [] (reason := "关于生成内容的确认")

-- 输出 · RealCallBuddy时，平台可能生成不准不全不合规不可靠内容
def paragraph_224571 : Clause :=
  clause 224571 "4.62.(i)@224571" "b0e52d362a0855fd" [
    express .provider .possibility .user [.«生成不准不全不合规不可靠内容»]
      { required := [.«RealCallBuddy»] }] (sources := [224535])

-- 立场 · RealCallBuddy时，双方对应的效果为不代表平台观点
def paragraph_224657 : Clause :=
  clause 224657 "4.62.(ii)@224657" "8b76d39ec693617f" [
    express .parties .effect .provider [.«不代表平台观点»]
      { required := [.«RealCallBuddy»] }] (sources := [224535])

-- 偏见 · RealCallBuddy时，平台可能生成错误偏见不当内容
def paragraph_224748 : Clause :=
  clause 224748 "4.62.(iii)@224748" "e6d7859c3efa6c25" [
    express .provider .possibility .user [.«生成错误偏见不当内容»]
      { required := [.«RealCallBuddy»] }] (sources := [224535])

-- 相似 · RealCallBuddy时，双方对应的效果为输出不唯一
def paragraph_224831 : Clause :=
  clause 224831 "4.62.(iv)@224831" "83bee2d60058029f" [
    express .parties .effect .provider [.«输出不唯一»] { required := [.«RealCallBuddy»] },
    express .provider .possibility .user [.«他人获得实质相似输出»]
      { required := [.«RealCallBuddy»] }] (sources := [224535])

-- 判断 · RealCallBuddy时，用户不得依赖输出替代专业意见或人工判断
def paragraph_224977 : Clause :=
  clause 224977 "4.62.(v)" "0ac2bf68064c44b4" [
    express .user .ban .provider [.«依赖输出替代专业意见或人工判断»] { required := [.«RealCallBuddy»] },
    express .user .duty .provider [.«事先独立评估核验全部输出»]
      { required := [.«RealCallBuddy»],
        alternatives := [.«商业使用», .«公开传播», .«依赖输出»] },
    express .user .liability .provider [.«使用生成内容的全部风险后果»]
      { required := [.«RealCallBuddy»] }] (sources := [224535])

-- 完整 · 双方对应的效果为产品条款与会员协议定义条款构成完整协议
def paragraph_225446 : Clause :=
  clause 225446 "5.1" "12d35789d6ab2cc6" [
    express .parties .effect .provider [.«产品条款与会员协议定义条款构成完整协议»],
    express .parties .priority .provider [.«完整协议取代旧约»]
      { required := [.«同一事项»] }
      (takesPriority := ["在先书面口头协议"])]
    (needs := ["在先书面口头协议", "国际站会员协议@ACU"])

-- 独立 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许关系
def paragraph_225764 : Clause :=
  clause 225764 "5.2" "483d0167d796afe4" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许关系»]]

-- 分割 · 有权法院或裁判机构判某条无效不可执行时，双方对应的效果为其余部分保持效力
def paragraph_225965 : Clause :=
  clause 225965 "5.3" "b8d3b543d86cdae6" [
    express .parties .effect .provider [.«其余部分保持效力»] { required := [.«有权法院或裁判机构判某条无效不可执行»] }]

-- 救济 · 行使权利或救济，排除明示排他时，双方对应的效果为行使不影响其他法律衡平救济
def paragraph_226188 : Clause :=
  clause 226188 "5.4" "69b9f09b0201d4ff" [
    express .parties .effect .provider [.«行使不影响其他法律衡平救济»]
      { required := [.«行使权利或救济»],
        excluded := [.«明示排他»] }]

-- 履行 · 用户应作出或促成必要后续行为与文件以使条款生效
def paragraph_226415 : Clause :=
  clause 226415 "5.5" "90b20c890f7a5423" [
    express .user .duty .provider [.«作出或促成必要后续行为与文件以使条款生效»]]

-- 执行 · 仅限制依据所指新加坡第三人权利法的执行途径
def paragraph_226602 : Clause :=
  clause 226602 "5.6" "eaa17c3b23a971d1" [
    express .external .effect .user [.«无权依所指法执行条款»]
      { required := [.«非本协议当事人»],
        excluded := [.«平台或关联方»] }]

-- 免责 · 超合理控制因素致迟延失败中断，排除相关服务另规时，平台声明免于承担直接间接因不可合理控制事项致内容服务迟延失败中断
def paragraph_226833 : Clause :=
  clause 226833 "5.7" "aae1d54d6ada6928" [
    express .provider .disclaimer .user [.«直接间接因不可合理控制事项致内容服务迟延失败中断»]
      { required := [.«超合理控制因素致迟延失败中断»],
        excluded := [.«相关服务另规»] }]
    (needs := ["相关服务专用条款"])

-- 争议 · 双方对应的效果为适用新加坡法排除冲突规范、新加坡法院专属管辖
def paragraph_227684 : Clause :=
  clause 227684 "5.8" "8ec0787e2ba6f922" [
    express .parties .effect .provider [.«适用新加坡法排除冲突规范», .«新加坡法院专属管辖»]]

-- 新加坡 · 仅ECS专有网络负载均衡CDN四种，新加坡签约。美国欧洲荷兰印度马来西亚签约另排除
def paragraph_227943 : Clause :=
  clause 227943 "@227943" "67366ad6f97a8a12" [
    express .parties .effect .provider [.«新加坡附录适用»]
      { required := [.«新加坡公司签约», .«购用四项指定产品»],
        excluded := [.«美国公司签约», .«欧洲公司签约», .«荷兰公司签约», .«印度公司签约», .«马来西亚公司签约»] }]

-- 适用 · 下列两项共同限定附录客户
def paragraph_228340 : Clause :=
  clause 228340 "@228340" "b4bfe44cdfd35c7e" [] (sources := [227943]) (reason := "下列两项共同限定附录客户")

-- 产品 · 购用四项指定产品时，双方对应的效果为满足产品条件
def paragraph_228486 : Clause :=
  clause 228486 "(a)" "2977fd5b6ba15429" [
    express .parties .effect .provider [.«满足产品条件»]
      { required := [.«购用四项指定产品»] }] (sources := [227943, 228340])

-- 顺位 · 新加坡公司签约时，双方对应的效果为满足主体条件
def paragraph_228544 : Clause :=
  clause 228544 "(b)" "6caf793d8927cb4a" [
    express .parties .effect .provider [.«满足主体条件»] { required := [.«新加坡公司签约»] },
    express .parties .priority .provider [.«新加坡附录仅冲突部分优先»]
      { required := [.«新加坡附录适用», .«条款冲突»] }
      (takesPriority := ["产品条款"]),
    express .parties .effect .provider [.«其余产品适用一般条款»]
      { excluded := [.«购用四项指定产品»] }] (sources := [227943, 228340, 228486])
    (needs := ["产品条款"])

-- 通知 · 新加坡附录适用且所引条款暂停或终止指定产品功能，排除授权经销分销客户或终端用户时，平台应事先合理通知
def paragraph_229136 : Clause :=
  clause 229136 "1@229136" "0b4f5b1749f5fb53" [
    express .provider .duty .user [.«事先合理通知»]
      { required := [.«新加坡附录适用», .«所引条款暂停或终止指定产品功能»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410, 4803, 228544])
    (needs := ["国际站使用条款@ACW"])

-- 费用 · 新加坡附录适用，排除授权经销分销客户或终端用户时，平台应平台列明费用
def paragraph_229484 : Clause :=
  clause 229484 "2@229484" "e37b75d052c279a9" [
    express .provider .duty .user [.«平台列明费用»]
      { required := [.«新加坡附录适用»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .provider .effect .user [.«费改经酌定方式合理预告后生效»]
      { required := [.«新加坡附录适用», .«所引会员条款调整费用»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [2410, 228544])
    (needs := ["会员协议第六点三条@ACU"])

-- 争议 · 仅针对指定产品费用异议
def paragraph_229926 : Clause :=
  clause 229926 "3" "a8feb25201bed9b0" [] (sources := [2410, 228544]) (reason := "仅针对指定产品费用异议")

-- 缓付 · 新加坡附录适用且到期日前告知争议费用且合理争议未解决，排除授权经销分销客户或终端用户时，用户无须争议解决前支付合理异议金额
def paragraph_230015 : Clause :=
  clause 230015 "3.a" "f41354f4fccbf747" [
    express .user .noDuty .provider [.«争议解决前支付合理异议金额»]
      { required := [.«新加坡附录适用», .«到期日前告知争议费用», .«合理争议未解决»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [229926])

-- 异议 · 新加坡附录适用且已付账单，排除授权经销分销客户或终端用户时，用户可账单日起一年内提出异议
def paragraph_230252 : Clause :=
  clause 230252 "3.b" "6f6d18683739f0c5" [
    express .user .permission .provider [.«账单日起一年内提出异议»]
      { required := [.«新加坡附录适用», .«已付账单»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [229926])

-- 答复 · 新加坡附录适用且收到费用争议通知，排除授权经销分销客户或终端用户时，平台应收到异议通知起三十日内全面客观审查书面回应
def paragraph_230393 : Clause :=
  clause 230393 "3.c" "ec6bc2e0cc7045ff" [
    express .provider .duty .user [.«收到异议通知起三十日内全面客观审查书面回应»]
      { required := [.«新加坡附录适用», .«收到费用争议通知»],
        excluded := [.«授权经销分销客户或终端用户»] }] (sources := [229926])

-- 程序 · 新加坡附录适用且指定产品争议不能解决时，双方适用顺序为下列争议方式优先
def paragraph_230575 : Clause :=
  clause 230575 "4" "f49132384824e110" [
    express .parties .priority .provider [.«下列争议方式优先»]
      { required := [.«新加坡附录适用», .«指定产品争议不能解决»] }
      (takesPriority := ["第五点八条"])] (sources := [228544, 227684])
    (needs := ["第五点八条"])

-- 小额 · 新加坡附录适用且指定产品争议不能解决且属其管辖时，双方可交小额法庭
def paragraph_230742 : Clause :=
  clause 230742 "4.(a)" "24818a0f03dcac5e" [
    express .parties .permission .provider [.«交小额法庭»]
      { required := [.«新加坡附录适用», .«指定产品争议不能解决», .«属其管辖»] }] (sources := [230575])

-- 仲裁 · 新加坡附录适用且指定产品争议不能解决时，双方可共同提交仲裁
def paragraph_230843 : Clause :=
  clause 230843 "4.(b)" "1d42828d2b5b6e6d" [
    express .parties .permission .provider [.«共同提交仲裁»]
      { required := [.«新加坡附录适用», .«指定产品争议不能解决»] }] (sources := [230575])

-- 诉讼 · 新加坡附录适用且指定产品争议不能解决时，双方可提交有管辖权法院
def paragraph_230893 : Clause :=
  clause 230893 "4.(c)" "2677b6fdcb6f36b0" [
    express .parties .permission .provider [.«提交有管辖权法院»]
      { required := [.«新加坡附录适用», .«指定产品争议不能解决»] }] (sources := [230575])

-- 处置 · 新加坡附录适用且属会员第六点二条事项时，双方适用顺序为以下指定产品停终规则优先
def paragraph_230956 : Clause :=
  clause 230956 "5" "d689990417453a7b" [
    express .parties .priority .provider [.«以下指定产品停终规则优先»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项»] }
      (takesPriority := ["支付与税费条款停终规则"]),
    express .parties .effect .provider [.«通知须含拟停终依据及避免方法»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项»] }] (sources := [228544])
    (needs := ["支付与税费条款停终规则", "国际站会员协议@ACU", "支付与税费条款"])

-- 违约 · 新加坡附录适用且属会员第六点二条事项且至少三十日书面告知拟处置理由与避免方式且认为本人或终端违约且无法补救时，平台有权停终指定产品或限账号权利
def paragraph_231897 : Clause :=
  clause 231897 "5.i" "418a364ba3600493" [
    express .provider .power .user [.«停终指定产品或限账号权利»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项», .«至少三十日书面告知拟处置理由与避免方式», .«认为本人或终端违约且无法补救»] }] (sources := [230956])

-- 补救 · 新加坡附录适用且属会员第六点二条事项且至少三十日书面告知拟处置理由与避免方式且认为本人或终端可补救违约且收书面通知三十日未改时，平台有权停终指定产品或限账号权利
def paragraph_231974 : Clause :=
  clause 231974 "5.ii" "5562250ad674ca21" [
    express .provider .power .user [.«停终指定产品或限账号权利»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项», .«至少三十日书面告知拟处置理由与避免方式», .«认为本人或终端可补救违约且收书面通知三十日未改»] }] (sources := [230956])

-- 风险 · 新加坡附录适用且属会员第六点二条事项且至少三十日书面告知拟处置理由与避免方式且认为本人或终端使用危及平台或第三方安全时，平台有权停终指定产品或限账号权利
def paragraph_232163 : Clause :=
  clause 232163 "5.iii" "94610e1c8dfd45bf" [
    express .provider .power .user [.«停终指定产品或限账号权利»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项», .«至少三十日书面告知拟处置理由与避免方式», .«认为本人或终端使用危及平台或第三方安全»] }] (sources := [230956])

-- 责任 · 新加坡附录适用且属会员第六点二条事项且至少三十日书面告知拟处置理由与避免方式且认为本人或终端使用致或将致平台或关联方担责时，平台有权停终指定产品或限账号权利
def paragraph_232283 : Clause :=
  clause 232283 "5.iv" "83ac1334ed2926cb" [
    express .provider .power .user [.«停终指定产品或限账号权利»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项», .«至少三十日书面告知拟处置理由与避免方式», .«认为本人或终端使用致或将致平台或关联方担责»] }] (sources := [230956])

-- 破产 · 新加坡附录适用且属会员第六点二条事项且至少三十日书面告知拟处置理由与避免方式且认为本人或终端进入破产重组清算解散等时，平台有权停终指定产品或限账号权利
def paragraph_232406 : Clause :=
  clause 232406 "5.v" "c90204b3d8870d29" [
    express .provider .power .user [.«停终指定产品或限账号权利»]
      { required := [.«新加坡附录适用», .«属会员第六点二条事项», .«至少三十日书面告知拟处置理由与避免方式», .«认为本人或终端进入破产重组清算解散等»] }] (sources := [230956])

-- 先付 · 新加坡附录适用，排除授权经销分销客户或终端用户时，相关主体有权不以预付方式提供指定产品
def paragraph_232512 : Clause :=
  clause 232512 "6" "0361953b0c8dd6aa" [
    express .group .power .user [.«不以预付方式提供指定产品»]
      { required := [.«新加坡附录适用»],
        excluded := [.«授权经销分销客户或终端用户»] },
    express .parties .priority .provider [.«本项预付选择优先»]
      { required := [.«新加坡附录适用»],
        excluded := [.«授权经销分销客户或终端用户»] }
      (takesPriority := ["会员协议及支付与税费条款"])] (sources := [2410, 228544])
    (needs := ["会员协议及支付与税费条款"])

-- 订户 · 以下仅针对注册账号的商业订户
def paragraph_232778 : Clause :=
  clause 232778 "7" "6c4ae27797c4bc53" [] (sources := [228544]) (reason := "以下仅针对注册账号的商业订户")

-- 授权 · 新加坡附录适用且注册账号商业订户时，相关主体可为隐私政策目的收用披露含非个资的订户信息
def paragraph_232919 : Clause :=
  clause 232919 "7.a)" "b874f49f06594d32" [
    express .group .permission .organization [.«为隐私政策目的收用披露含非个资的订户信息»]
      { required := [.«新加坡附录适用», .«注册账号商业订户»] },
    express .organization .power .provider [.«按政策指定程序撤回同意»]
      { required := [.«新加坡附录适用», .«注册账号商业订户»] }] (sources := [232778])
    (needs := ["国际站隐私政策@ACUP"])

-- 第三方 · 新加坡附录适用且注册账号商业订户时，第三方可涉及业务资产股份转让更替买卖收购或开发营销而收用披露订户信息
def paragraph_233422 : Clause :=
  clause 233422 "7.b)" "810b8f102519b20f" [
    express .external .permission .organization [.«涉及业务资产股份转让更替买卖收购或开发营销而收用披露订户信息»]
      { required := [.«新加坡附录适用», .«注册账号商业订户»] }] (sources := [232778])

-- 定义 · 新加坡附录适用且注册账号商业订户时，双方对应的效果为订户信息含使用指定产品所获及政策定义信息
def paragraph_233729 : Clause :=
  clause 233729 "7.c)" "f00b12cb040e343d" [
    express .parties .effect .provider [.«订户信息含使用指定产品所获及政策定义信息»]
      { required := [.«新加坡附录适用», .«注册账号商业订户»] }] (sources := [232778])
    (needs := ["国际站隐私政策@ACUP"])

-- 欧洲 · 欧洲经济区外附录，不套用美国等签约主体
def paragraph_234028 : Clause :=
  clause 234028 "@234028" "e0e3153ef9de5204" [
    express .parties .effect .provider [.«欧洲附录满足主体条件»]
      { required := [.«欧洲公司签约»],
        excluded := [.«新加坡公司签约», .«美国公司签约», .«荷兰公司签约», .«印度公司签约», .«马来西亚公司签约»] }]

-- 限制 · 下列共同限定适用并补充替代相应条款
def paragraph_234310 : Clause :=
  clause 234310 "@234310" "ce43483e8ee9f8dd" [] (sources := [234028]) (reason := "下列共同限定适用并补充替代相应条款")

-- 产品 · 购买云产品或使用云产品时，双方对应的效果为满足产品条件
def paragraph_234491 : Clause :=
  clause 234491 "(a)@234491" "0e219dbe377126c7" [
    express .parties .effect .provider [.«满足产品条件»]
      { alternatives := [.«购买云产品», .«使用云产品»] }] (sources := [234310])

-- 顺位 · 欧洲附录满足主体条件，购买云产品或使用云产品时，双方对应的效果为欧洲附录适用且定义沿用
def paragraph_234612 : Clause :=
  clause 234612 "(b)@234612" "6e9d879f1577391b" [
    express .parties .effect .provider [.«欧洲附录适用且定义沿用»]
      { required := [.«欧洲附录满足主体条件»],
        alternatives := [.«购买云产品», .«使用云产品»] },
    express .parties .priority .provider [.«欧洲附录仅冲突部分优先»]
      { required := [.«欧洲附录适用», .«条款冲突»] }
      (takesPriority := ["产品条款"])] (sources := [234028, 234310, 234491])
    (needs := ["产品条款"])

-- 签约 · 欧洲附录适用时，双方对应的效果为英格兰注册欧洲公司为本协议平台方
def paragraph_235120 : Clause :=
  clause 235120 "1@235120" "2d1fff1e99bfe20b" [
    express .parties .effect .provider [.«英格兰注册欧洲公司为本协议平台方»] { required := [.«欧洲附录适用»] },
    express .user .duty .provider [.«向附录伦敦地址发送通知»]
      { required := [.«欧洲附录适用»] }] (sources := [234612])

-- 责任 · 欧洲附录适用时，双方对应的效果为不限制排除依法不得免限的双方及董雇代理责任
def paragraph_235641 : Clause :=
  clause 235641 "2@235641" "df62d65ba0d7d266" [
    express .parties .effect .provider [.«不限制排除依法不得免限的双方及董雇代理责任»]
      { required := [.«欧洲附录适用»] }] (sources := [234612])

-- 替换 · 欧洲附录适用时，双方对应的效果为第五点六条改引英国一九九九年第三人权利法
def paragraph_235875 : Clause :=
  clause 235875 "3@235875" "96790ab5b66efa2d" [
    express .parties .effect .provider [.«第五点六条改引英国一九九九年第三人权利法»]
      { required := [.«欧洲附录适用»] }] (sources := [234612, 226602])

-- 管辖 · 欧洲附录适用时，双方适用顺序为替代原管辖准据法
def paragraph_236082 : Clause :=
  clause 236082 "4@236082" "1feb023c0383ec28" [
    express .parties .priority .provider [.«替代原管辖准据法»]
      { required := [.«欧洲附录适用»] }
      (takesPriority := ["第五点八条"]),
    express .parties .effect .provider [.«含非合同请求适用英格兰威尔士法并由当地法院专属管辖»]
      { required := [.«欧洲附录适用»] }] (sources := [234612, 227684])
    (needs := ["第五点八条"])

-- 澳大利亚 · 位于澳大利亚且新加坡公司签约，排除美国公司签约或欧洲公司签约或荷兰公司签约或印度公司签约或马来西亚公司签约时，双方对应的效果为澳洲附录满足区域主体条件
def paragraph_236745 : Clause :=
  clause 236745 "@236745" "1d16951403b2ea9f" [
    express .parties .effect .provider [.«澳洲附录满足区域主体条件»]
      { required := [.«位于澳大利亚», .«新加坡公司签约»],
        excluded := [.«美国公司签约», .«欧洲公司签约», .«荷兰公司签约», .«印度公司签约», .«马来西亚公司签约»] }]

-- 限制 · 下列共同限定适用并补充替代相应条款
def paragraph_237154 : Clause :=
  clause 237154 "@237154" "ce43483e8ee9f8dd" [] (sources := [236745]) (reason := "下列共同限定适用并补充替代相应条款")

-- 产品 · 自澳大利亚购用平台产品时，双方对应的效果为满足产品条件
def paragraph_237335 : Clause :=
  clause 237335 "(a)@237335" "df5434a36af28dc4" [
    express .parties .effect .provider [.«满足产品条件»]
      { required := [.«自澳大利亚购用平台产品»] }] (sources := [237154])

-- 顺位 · 澳洲附录满足区域主体条件且自澳大利亚购用平台产品时，双方对应的效果为澳洲附录适用且定义沿用
def paragraph_237471 : Clause :=
  clause 237471 "(b)@237471" "b31007700468a876" [
    express .parties .effect .provider [.«澳洲附录适用且定义沿用»]
      { required := [.«澳洲附录满足区域主体条件», .«自澳大利亚购用平台产品»] },
    express .parties .priority .provider [.«澳洲附录仅冲突部分优先»]
      { required := [.«澳洲附录适用», .«条款冲突»] }
      (takesPriority := ["产品条款"])] (sources := [236745, 237154, 237335])
    (needs := ["产品条款"])

-- 责任 · 澳洲附录适用时，双方对应的效果为不限制排除依法不得免限的双方及董雇代理责任
def paragraph_237991 : Clause :=
  clause 237991 "1@237991" "80ebd270ce559ae6" [
    express .parties .effect .provider [.«不限制排除依法不得免限的双方及董雇代理责任»]
      { required := [.«澳洲附录适用»] }] (sources := [237471])

-- 管辖 · 澳洲附录适用且澳消保法不公平条款项下小企业合同时，双方适用顺序为替代原管辖准据法
def paragraph_238325 : Clause :=
  clause 238325 "2@238325" "5dc144cf16a007f0" [
    express .parties .priority .provider [.«替代原管辖准据法»]
      { required := [.«澳洲附录适用», .«澳消保法不公平条款项下小企业合同»] }
      (takesPriority := ["第五点八条"]),
    express .parties .effect .provider [.«含非合同请求适用新州和澳大利亚法且新州法院非专属»]
      { required := [.«澳洲附录适用», .«澳消保法不公平条款项下小企业合同»] }] (sources := [237471, 227684])
    (needs := ["第五点八条"])

def agreement : Agreement where
  version := "alibaba-alibabacloud-productterms-us-de6bfc30a5efba85"
  operator := "阿里云国际站产品购买人或使用人。签约主体依国际站会员协议确定，美国居民或注册时账单地址在美国者对应 Alibaba Cloud US LLC。经销、企业、地域和产品专用条件另核"
  clauses := [
    paragraph_452, paragraph_1032, paragraph_1268, paragraph_1924,
    paragraph_2077, paragraph_2410, paragraph_2912, paragraph_3469,
    paragraph_3697, paragraph_3830, paragraph_4337, paragraph_4803,
    paragraph_5531, paragraph_5793, paragraph_5991, paragraph_7365,
    paragraph_8128, paragraph_8524, paragraph_8908, paragraph_9719,
    paragraph_9933, paragraph_10576, paragraph_10958, paragraph_11861,
    paragraph_12381, paragraph_12513, paragraph_12870, paragraph_13544,
    paragraph_13686, paragraph_13928, paragraph_14075, paragraph_14539,
    paragraph_14845, paragraph_14907, paragraph_14951, paragraph_15561,
    paragraph_15998, paragraph_16222, paragraph_17056, paragraph_17156,
    paragraph_17710, paragraph_17864, paragraph_18583, paragraph_19119,
    paragraph_19155, paragraph_19725, paragraph_19852, paragraph_20356,
    paragraph_21098, paragraph_21438, paragraph_21893, paragraph_22246,
    paragraph_22711, paragraph_23294, paragraph_23452, paragraph_23778,
    paragraph_23828, paragraph_23888, paragraph_23963, paragraph_24130,
    paragraph_24230, paragraph_24584, paragraph_24723, paragraph_24885,
    paragraph_25060, paragraph_25131, paragraph_25178, paragraph_25288,
    paragraph_25489, paragraph_25691, paragraph_25905, paragraph_26180,
    paragraph_26320, paragraph_26589, paragraph_26848, paragraph_27565,
    paragraph_27788, paragraph_27903, paragraph_28550, paragraph_28895,
    paragraph_29227, paragraph_29797, paragraph_30451, paragraph_30873,
    paragraph_31605, paragraph_32109, paragraph_32127, paragraph_32215,
    paragraph_32311, paragraph_32442, paragraph_32994, paragraph_33974,
    paragraph_34106, paragraph_34361, paragraph_34942, paragraph_35100,
    paragraph_35460, paragraph_35899, paragraph_36073, paragraph_36490,
    paragraph_36733, paragraph_37283, paragraph_38019, paragraph_38168,
    paragraph_38255, paragraph_38344, paragraph_38759, paragraph_38920,
    paragraph_39288, paragraph_39554, paragraph_39920, paragraph_40107,
    paragraph_40420, paragraph_40832, paragraph_41191, paragraph_41275,
    paragraph_41397, paragraph_41671, paragraph_42017, paragraph_42131,
    paragraph_42446, paragraph_42868, paragraph_43207, paragraph_43465,
    paragraph_43880, paragraph_45331, paragraph_45768, paragraph_45999,
    paragraph_46090, paragraph_46401, paragraph_46564, paragraph_46631,
    paragraph_46715, paragraph_46869, paragraph_46934, paragraph_47014,
    paragraph_47090, paragraph_47155, paragraph_47258, paragraph_47366,
    paragraph_47470, paragraph_47537, paragraph_47632, paragraph_47677,
    paragraph_47736, paragraph_47763, paragraph_47847, paragraph_47914,
    paragraph_47987, paragraph_48058, paragraph_48159, paragraph_48295,
    paragraph_48617, paragraph_48764, paragraph_49292, paragraph_49608,
    paragraph_50117, paragraph_50295, paragraph_50807, paragraph_51400,
    paragraph_51826, paragraph_52709, paragraph_52872, paragraph_53251,
    paragraph_53569, paragraph_54082, paragraph_55289, paragraph_55363,
    paragraph_55498, paragraph_55591, paragraph_55672, paragraph_55818,
    paragraph_56120, paragraph_56431, paragraph_56640, paragraph_57046,
    paragraph_57335, paragraph_57832, paragraph_58112, paragraph_58574,
    paragraph_58629, paragraph_58848, paragraph_58942, paragraph_59249,
    paragraph_59400, paragraph_59669, paragraph_60283, paragraph_60977,
    paragraph_61602, paragraph_61851, paragraph_62476, paragraph_62692,
    paragraph_63202, paragraph_63820, paragraph_63979, paragraph_64371,
    paragraph_64421, paragraph_64516, paragraph_65010, paragraph_65313,
    paragraph_65796, paragraph_66298, paragraph_67905, paragraph_68613,
    paragraph_69330, paragraph_69812, paragraph_70062, paragraph_70172,
    paragraph_70261, paragraph_70603, paragraph_71353, paragraph_71589,
    paragraph_72075, paragraph_72370, paragraph_72699, paragraph_73829,
    paragraph_74623, paragraph_75579, paragraph_76164, paragraph_76852,
    paragraph_77261, paragraph_77491, paragraph_77753, paragraph_78029,
    paragraph_78925, paragraph_79528, paragraph_79941, paragraph_80443,
    paragraph_80929, paragraph_81259, paragraph_81563, paragraph_81681,
    paragraph_81786, paragraph_81873, paragraph_82248, paragraph_82788,
    paragraph_83089, paragraph_83536, paragraph_84124, paragraph_84606,
    paragraph_84903, paragraph_84939, paragraph_84967, paragraph_85043,
    paragraph_85162, paragraph_85208, paragraph_85397, paragraph_86256,
    paragraph_86478, paragraph_86593, paragraph_87239, paragraph_87584,
    paragraph_87896, paragraph_88265, paragraph_88591, paragraph_88884,
    paragraph_89241, paragraph_89594, paragraph_89877, paragraph_90400,
    paragraph_91015, paragraph_91630, paragraph_92449, paragraph_93074,
    paragraph_93443, paragraph_93632, paragraph_93968, paragraph_94328,
    paragraph_94578, paragraph_94950, paragraph_95157, paragraph_95376,
    paragraph_95528, paragraph_95775, paragraph_95900, paragraph_96041,
    paragraph_96123, paragraph_96189, paragraph_96288, paragraph_97444,
    paragraph_97525, paragraph_97611, paragraph_97706, paragraph_97910,
    paragraph_98113, paragraph_98816, paragraph_99094, paragraph_99392,
    paragraph_99484, paragraph_99661, paragraph_99839, paragraph_99958,
    paragraph_100341, paragraph_100584, paragraph_100736, paragraph_100885,
    paragraph_101051, paragraph_101136, paragraph_101223, paragraph_101467,
    paragraph_102060, paragraph_102646, paragraph_102705, paragraph_102915,
    paragraph_103093, paragraph_103543, paragraph_103658, paragraph_104088,
    paragraph_105198, paragraph_105414, paragraph_106048, paragraph_106282,
    paragraph_106393, paragraph_106508, paragraph_106802, paragraph_106843,
    paragraph_107074, paragraph_107591, paragraph_107745, paragraph_107899,
    paragraph_108377, paragraph_108416, paragraph_108588, paragraph_109636,
    paragraph_109881, paragraph_110011, paragraph_110094, paragraph_110143,
    paragraph_110922, paragraph_111449, paragraph_111562, paragraph_111981,
    paragraph_112090, paragraph_112248, paragraph_112383, paragraph_112480,
    paragraph_112731, paragraph_112947, paragraph_113684, paragraph_114552,
    paragraph_114617, paragraph_114726, paragraph_114954, paragraph_115394,
    paragraph_115437, paragraph_115515, paragraph_115601, paragraph_116650,
    paragraph_116963, paragraph_117011, paragraph_117051, paragraph_117080,
    paragraph_117201, paragraph_117228, paragraph_117312, paragraph_117882,
    paragraph_118191, paragraph_118512, paragraph_118767, paragraph_118951,
    paragraph_119062, paragraph_119174, paragraph_119414, paragraph_119524,
    paragraph_119678, paragraph_119712, paragraph_120228, paragraph_120267,
    paragraph_120354, paragraph_120612, paragraph_120757, paragraph_120952,
    paragraph_121093, paragraph_121247, paragraph_121336, paragraph_121561,
    paragraph_121596, paragraph_121666, paragraph_121899, paragraph_122056,
    paragraph_122226, paragraph_122266, paragraph_122693, paragraph_122986,
    paragraph_123614, paragraph_123742, paragraph_123849, paragraph_124046,
    paragraph_124106, paragraph_124269, paragraph_124413, paragraph_125316,
    paragraph_125807, paragraph_125848, paragraph_125894, paragraph_125988,
    paragraph_126089, paragraph_126422, paragraph_126463, paragraph_126918,
    paragraph_127105, paragraph_127515, paragraph_127882, paragraph_127968,
    paragraph_128179, paragraph_128232, paragraph_128337, paragraph_128509,
    paragraph_128665, paragraph_129807, paragraph_130609, paragraph_130627,
    paragraph_130766, paragraph_131114, paragraph_131207, paragraph_131371,
    paragraph_131695, paragraph_132579, paragraph_134385, paragraph_134420,
    paragraph_134644, paragraph_134915, paragraph_134950, paragraph_135214,
    paragraph_135301, paragraph_135492, paragraph_135643, paragraph_136320,
    paragraph_136899, paragraph_136996, paragraph_137046, paragraph_137087,
    paragraph_137341, paragraph_137461, paragraph_137595, paragraph_137677,
    paragraph_137827, paragraph_137944, paragraph_138551, paragraph_139641,
    paragraph_140392, paragraph_140736, paragraph_140771, paragraph_141233,
    paragraph_141606, paragraph_141794, paragraph_142027, paragraph_142301,
    paragraph_142711, paragraph_143168, paragraph_143930, paragraph_144151,
    paragraph_144640, paragraph_145127, paragraph_145628, paragraph_145679,
    paragraph_145731, paragraph_145814, paragraph_145848, paragraph_145946,
    paragraph_146052, paragraph_146234, paragraph_146528, paragraph_147370,
    paragraph_148458, paragraph_148774, paragraph_149101, paragraph_149300,
    paragraph_149532, paragraph_149816, paragraph_150029, paragraph_150492,
    paragraph_151139, paragraph_151508, paragraph_152141, paragraph_152482,
    paragraph_152589, paragraph_153344, paragraph_153941, paragraph_154787,
    paragraph_155098, paragraph_155336, paragraph_155484, paragraph_155766,
    paragraph_156161, paragraph_157208, paragraph_157628, paragraph_158279,
    paragraph_158480, paragraph_158993, paragraph_159028, paragraph_159166,
    paragraph_159527, paragraph_159787, paragraph_160010, paragraph_160169,
    paragraph_160204, paragraph_160636, paragraph_160806, paragraph_161781,
    paragraph_161960, paragraph_162092, paragraph_162221, paragraph_162749,
    paragraph_163374, paragraph_163626, paragraph_163880, paragraph_164259,
    paragraph_164589, paragraph_164778, paragraph_165036, paragraph_165151,
    paragraph_165208, paragraph_165381, paragraph_165539, paragraph_166255,
    paragraph_166660, paragraph_166750, paragraph_167204, paragraph_167753,
    paragraph_167785, paragraph_168199, paragraph_168508, paragraph_169453,
    paragraph_169806, paragraph_169859, paragraph_169925, paragraph_169959,
    paragraph_170657, paragraph_170688, paragraph_171013, paragraph_171398,
    paragraph_171894, paragraph_172756, paragraph_173149, paragraph_173234,
    paragraph_173445, paragraph_173498, paragraph_173603, paragraph_173775,
    paragraph_173931, paragraph_174602, paragraph_175372, paragraph_176172,
    paragraph_176190, paragraph_176328, paragraph_176674, paragraph_176762,
    paragraph_176925, paragraph_177225, paragraph_178128, paragraph_179690,
    paragraph_180059, paragraph_180391, paragraph_180549, paragraph_180731,
    paragraph_180996, paragraph_181435, paragraph_181470, paragraph_181691,
    paragraph_181948, paragraph_181983, paragraph_182240, paragraph_182432,
    paragraph_182584, paragraph_183133, paragraph_183705, paragraph_183802,
    paragraph_183852, paragraph_183893, paragraph_184110, paragraph_184185,
    paragraph_184335, paragraph_184452, paragraph_184987, paragraph_186063,
    paragraph_186789, paragraph_187126, paragraph_187161, paragraph_187595,
    paragraph_187961, paragraph_188206, paragraph_188553, paragraph_188944,
    paragraph_189189, paragraph_189911, paragraph_190292, paragraph_190324,
    paragraph_190462, paragraph_190801, paragraph_190915, paragraph_190947,
    paragraph_191362, paragraph_191850, paragraph_192664, paragraph_192719,
    paragraph_193113, paragraph_193348, paragraph_193443, paragraph_193561,
    paragraph_193746, paragraph_193953, paragraph_194165, paragraph_194277,
    paragraph_194352, paragraph_194677, paragraph_194755, paragraph_195222,
    paragraph_195436, paragraph_195720, paragraph_196297, paragraph_196407,
    paragraph_196933, paragraph_196969, paragraph_197200, paragraph_197362,
    paragraph_197593, paragraph_197726, paragraph_198567, paragraph_198788,
    paragraph_198880, paragraph_198922, paragraph_199327, paragraph_199941,
    paragraph_200109, paragraph_200513, paragraph_200654, paragraph_200792,
    paragraph_201214, paragraph_201921, paragraph_202051, paragraph_202087,
    paragraph_202154, paragraph_202646, paragraph_203459, paragraph_203742,
    paragraph_203821, paragraph_204052, paragraph_204203, paragraph_204407,
    paragraph_204635, paragraph_204687, paragraph_204725, paragraph_204757,
    paragraph_204963, paragraph_205629, paragraph_205927, paragraph_206201,
    paragraph_206450, paragraph_206739, paragraph_206826, paragraph_206978,
    paragraph_207103, paragraph_207346, paragraph_207430, paragraph_207830,
    paragraph_207994, paragraph_208156, paragraph_208307, paragraph_208469,
    paragraph_208561, paragraph_208714, paragraph_208910, paragraph_209071,
    paragraph_209169, paragraph_209274, paragraph_209378, paragraph_209647,
    paragraph_209969, paragraph_210444, paragraph_211045, paragraph_211204,
    paragraph_211544, paragraph_211594, paragraph_211710, paragraph_212120,
    paragraph_212656, paragraph_212692, paragraph_213262, paragraph_213389,
    paragraph_213893, paragraph_214654, paragraph_214994, paragraph_215449,
    paragraph_215762, paragraph_215917, paragraph_216035, paragraph_216381,
    paragraph_216479, paragraph_216639, paragraph_216976, paragraph_217288,
    paragraph_217724, paragraph_218204, paragraph_218803, paragraph_219093,
    paragraph_219305, paragraph_219419, paragraph_219577, paragraph_219673,
    paragraph_219769, paragraph_219864, paragraph_219923, paragraph_220013,
    paragraph_220523, paragraph_221548, paragraph_221657, paragraph_221767,
    paragraph_221834, paragraph_222028, paragraph_222172, paragraph_222315,
    paragraph_222446, paragraph_222528, paragraph_222597, paragraph_223415,
    paragraph_224535, paragraph_224571, paragraph_224657, paragraph_224748,
    paragraph_224831, paragraph_224977, paragraph_225446, paragraph_225764,
    paragraph_225965, paragraph_226188, paragraph_226415, paragraph_226602,
    paragraph_226833, paragraph_227684, paragraph_227943, paragraph_228340,
    paragraph_228486, paragraph_228544, paragraph_229136, paragraph_229484,
    paragraph_229926, paragraph_230015, paragraph_230252, paragraph_230393,
    paragraph_230575, paragraph_230742, paragraph_230843, paragraph_230893,
    paragraph_230956, paragraph_231897, paragraph_231974, paragraph_232163,
    paragraph_232283, paragraph_232406, paragraph_232512, paragraph_232778,
    paragraph_232919, paragraph_233422, paragraph_233729, paragraph_234028,
    paragraph_234310, paragraph_234491, paragraph_234612, paragraph_235120,
    paragraph_235641, paragraph_235875, paragraph_236082, paragraph_236745,
    paragraph_237154, paragraph_237335, paragraph_237471, paragraph_237991,
    paragraph_238325]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
