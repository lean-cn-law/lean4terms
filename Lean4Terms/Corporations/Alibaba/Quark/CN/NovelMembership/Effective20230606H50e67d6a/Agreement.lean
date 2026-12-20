import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.NovelMembership.Effective20230606H50e67d6a

open Lean4Terms.Agreements

-- 范围 · 小说会员用户与夸克公司签约
def paragraph_60 : Clause :=
  clause 60 "@60" "595ef4efa599dee2" [] (reason := "小说会员用户与夸克公司签约")

-- 组成 · 双方对应的效果为构成夸克用户协议和隐私政策重要部分
def paragraph_106 : Clause :=
  clause 106 "@106" "da7f9a3bd7d64e1d" [
    express .parties .effect .provider [.«构成夸克用户协议和隐私政策重要部分»],
    express .user .duty .provider [.«审慎阅读理解尤其免责限制争议适法»],
    express .provider .duty .user [.«加粗提醒»],
    express .minor .duty .provider [.«监护人陪读»]
      { required := [.«未满十八岁»] }]
    (needs := ["夸克用户协议", "隐私政策"])

-- 接受 · 使用小说会员相关服务时，用户对应的效果为视为读懂接受全部
def paragraph_248 : Clause :=
  clause 248 "@248" "e22caf8c74b8467e" [
    express .user .effect .provider [.«视为读懂接受全部»] { required := [.«使用小说会员相关服务»] },
    express .provider .possibility .user [.«不定期更新»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受约束»] { required := [.«继续使用或操作»] }]

-- 服务 · 平台对应的效果为提供在线阅读评论存储本地阅读搜索等并按策略随时新增
def paragraph_375 : Clause :=
  clause 375 "1" "011e18b63778f4c1" [
    express .provider .effect .user [.«提供在线阅读评论存储本地阅读搜索等并按策略随时新增»]]

-- 内容 · 含部分书免费读免广告阅读及购书折扣
def paragraph_464 : Clause :=
  clause 464 "2" "27f10878e15c41a4" [
    express .user .permission .provider [.«专区享小说会员权益»]
      { alternatives := [.«已支付指定金额或受赠», .«满足公司其他条件»] },
    express .provider .priority .user [.«具体权益»] (takesPriority := ["小说权益介绍页面"]),
    express .provider .power .user [.«按市场变更调整会员权益»]] (needs := ["小说权益介绍页面"])

-- 费用 · 平台可能修改收费标准方式
def paragraph_629 : Clause :=
  clause 629 "3" "787b550858e9dd4b" [
    express .provider .possibility .user [.«修改收费标准方式»],
    express .provider .duty .user [.«页面展示»] { required := [.«收费相关变更»] },
    express .provider .effect .user [.«调价公布即生效»],
    express .user .effect .provider [.«原已开通服务不受调价影响»] { required := [.«调价生效前开通»] },
    express .user .duty .provider [.«按新生效收费标准支付»] { required := [.«到期续费», .«调价生效»] },
    express .user .permission .provider [.«依指引申请阅读续费协议后决定是否继续»]
      { required := [.«需要自动续费»] }]
    (needs := ["小说会员自动续费协议"])

-- 期限 · 平台对应的效果为周期按自选并付费期限
def paragraph_864 : Clause :=
  clause 864 "4" "a9573738e596fc52" [
    express .provider .effect .user [.«周期按自选并付费期限»],
    express .user .permission .provider [.«登录页面查询»]]

-- 开通 · 登录夸克账号且官方渠道充值含受赠时，用户对应的效果为成为会员按充值额度享权益
def paragraph_947 : Clause :=
  clause 947 "5.1" "271b840d9a4c2b51" [
    express .user .effect .provider [.«成为会员按充值额度享权益»] { required := [.«登录夸克账号», .«官方渠道充值含受赠»] }]

-- 事由 · 变更终止情形
def paragraph_1007 : Clause :=
  clause 1007 "5.2" "fac31e25408bcdb8" [] (reason := "变更终止情形")

-- 主动 · 关闭变更账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1030 : Clause :=
  clause 1030 "5.2.1" "3884bc11f7a96a98" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭变更账号», .«到期未续»] }] (sources := [1007])

-- 违约 · 主语表述重复，按因用户违约主动变更终止分析
def paragraph_1071 : Clause :=
  clause 1071 "5.2.2" "b26f95d2bda9f906" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«平台因用户违约变更终止»] }] (sources := [1007])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1100 : Clause :=
  clause 1100 "5.2.3" "0296c3f529631432" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1007])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1141 : Clause :=
  clause 1141 "5.2.4" "02e83b898861fc59" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1007])

-- 条件 · 用户应承担夸克用户义务
def paragraph_1191 : Clause :=
  clause 1191 "1@1191" "8d6ff45e86a73109" [
    express .user .duty .provider [.«承担夸克用户义务»],
    express .provider .effect .user [.«遵守守则活动通知问答等会员义务是持续供给条件»]]
    (needs := ["夸克用户协议", "守则活动使用规则和公告提示问答"])

-- 应用 · 用户不得在夸克客户端外使用小说会员
def paragraph_1320 : Clause :=
  clause 1320 "2@1320" "ccadeb9a9c8ab6b5" [
    express .user .ban .provider [.«在夸克客户端外使用小说会员»]]

-- 来源 · 用户对应的效果为盗取滥用活动及非官方非授权等获得会员不受保护
def paragraph_1347 : Clause :=
  clause 1347 "3@1347" "78773a7c56135004" [
    express .user .effect .provider [.«盗取滥用活动及非官方非授权等获得会员不受保护»],
    express .provider .power .user [.«取消或不供服务»] { required := [.«非正当途径获得会员»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非正当途径获得会员»] }]

-- 渠道 · 含会员激活码等
def paragraph_1484 : Clause :=
  clause 1484 "4@1484" "f5d7143a8abfed72" [
    express .user .duty .provider [.«通过官方授权方式使用会员或参与活动»],
    express .user .effect .provider [.«不获保护»] { required := [.«非法取得会员或福利»] },
    express .provider .power .user [.«立即删除取消清零停服等»] { required := [.«发现非法取得会员或福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非法取得会员或福利»] }]

-- 虚拟 · 会员会用按会员费用理解
def paragraph_1707 : Clause :=
  clause 1707 "5" "f265f2485647de4b" [
    express .provider .duty .user [.«即时提供服务»] { required := [.«会员费扣款成功»] },
    express .user .effect .provider [.«不能退费中转套餐兑换现金»],
    express .user .ban .provider [.«商业买卖置换抵押等»],
    express .user .effect .provider [.«非官方公布渠道获得服务及其衍生服务不受保护»],
    express .provider .power .user [.«中止或终止服务»] { required := [.«非官方公布渠道获得服务及其衍生服务»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退款»] }]

-- 单项 · 单项付费服务时，用户对应的效果为委托夸克小说及关联方默认支付认购
def paragraph_1898 : Clause :=
  clause 1898 "6" "8c2222f8c6d9b740" [
    express .user .effect .provider [.«委托夸克小说及关联方默认支付认购»] { required := [.«单项付费服务»] },
    express .provider .effect .user [.«不退已付费用»] { required := [.«单项付费服务»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退款»] }]

-- 书豆 · 非官方或违规另有收回免责，按申请所涉份额区分已耗和未耗
def paragraph_1985 : Clause :=
  clause 1985 "7" "0cd6b81faad00abe" [
    express .user .permission .provider [.«用于指定小说内容消费或权益兑换»] { required := [.«充值取得书豆»] },
    express .user .ban .provider [.«用于小说服务外产品服务»] { required := [.«充值取得书豆»] },
    express .provider .priority .user [.«书豆用途»] (takesPriority := ["页面说明"]),
    express .provider .effect .user [.«不退书豆»] { required := [.«已耗书豆»] },
    express .user .permission .provider [.«联系客服申请退款»] { required := [.«未耗书豆»] },
    express .user .duty .provider [.«配合提供证明»] { required := [.«申请书豆退款»] },
    express .provider .duty .user [.«审核退款申请»] { required := [.«申请书豆退款»] },
    express .provider .duty .user [.«按未耗现金价值扣渠道费退至原支付账户»] { required := [.«未耗书豆», .«退款审核通过»] },
    express .external .possibility .provider [.«渠道依支付方式直接收不同手续费»],
    express .user .duty .provider [.«直接联系原渠道»] { alternatives := [.«对手续费有异议», .«申请退手续费»] },
    express .user .effect .provider [.«书豆不支持提现转赠抵押或商业交易»],
    express .provider .power .user [.«依法收回或清零书豆»] { alternatives := [.«非官方渠道获得书豆», .«违规获取书豆»] },
    express .provider .disclaimer .user [.«书豆退款责任»]
      { alternatives := [.«非官方渠道获得书豆», .«违规获取书豆»] }]
    (needs := ["页面说明"])

-- 处置 · 发现违反会员协议时，平台有权采取一项或多项措施
def paragraph_2467 : Clause :=
  clause 2467 "1@2467" "0e5153466560d566" [
    express .provider .power .user [.«采取一项或多项措施»] { required := [.«发现违反会员协议»] },
    express .provider .effect .user [.«未坚持执行不构成权利放弃»]]

-- 信息 · 发现违反会员协议时，平台有权技术删除屏蔽断开信息
def paragraph_2548 : Clause :=
  clause 2548 "1(1)" "c88d1a7fed828a2d" [
    express .provider .power .user [.«技术删除屏蔽断开信息»]
      { required := [.«发现违反会员协议»] }] (sources := [2467])

-- 服务 · 发现违反会员协议时，平台有权中止终止部分或全部服务
def paragraph_2575 : Clause :=
  clause 2575 "1(2)" "3897740a4dfcac49" [
    express .provider .power .user [.«中止终止部分或全部服务»]
      { required := [.«发现违反会员协议»] }] (sources := [2467])

-- 时长 · 原文时常按时长理解
def paragraph_2602 : Clause :=
  clause 2602 "1(3)" "84148a11909838a3" [
    express .provider .power .user [.«扣除违约期间会员时长»]
      { required := [.«发现违反会员协议»] }] (sources := [2467])

-- 限制 · 发现违反会员协议时，平台有权限制上传下载播放分享存储等权益
def paragraph_2628 : Clause :=
  clause 2628 "1(4)" "0b6d04c95ef20ea8" [
    express .provider .power .user [.«限制上传下载播放分享存储等权益»]
      { required := [.«发现违反会员协议»] }] (sources := [2467])

-- 责任 · 依本节处理时，平台无须退还费用
def paragraph_2657 : Clause :=
  clause 2657 "1(5)" "8dfaebcdf3e817c8" [
    express .provider .noDuty .user [.«退还费用»] { required := [.«依本节处理»] },
    express .provider .effect .user [.«未用费用作为违约金»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«会员权益损失»] { required := [.«依本节处理»] },
    express .user .duty .provider [.«赔偿含律师诉讼费»]
      { required := [.«违约违法致公司或第三方损失»] }] (sources := [2467])

-- 期间 · 平台对应的效果为故障维修升级第三方侵权处理等合理时间计期不补偿
def paragraph_2754 : Clause :=
  clause 2754 "2@2754" "8d9145cf4072c63e" [
    express .provider .effect .user [.«故障维修升级第三方侵权处理等合理时间计期不补偿»]]

-- 外因 · 线路网络电脑系统故障不可抗力等致无法使用时，平台声明免于承担相应责任
def paragraph_2833 : Clause :=
  clause 2833 "3@2833" "ac064960c2e98c3e" [
    express .provider .disclaimer .user [.«相应责任»] { required := [.«线路网络电脑系统故障不可抗力等致无法使用»] }]

-- 差异 · 指定渠道开通时，用户可能版本设备系统及第三方致实际服务差别
def paragraph_2903 : Clause :=
  clause 2903 "4@2903" "e0cd753861f352a9" [
    express .user .possibility .provider [.«版本设备系统及第三方致实际服务差别»] { required := [.«指定渠道开通»] },
    express .user .effect .provider [.«不追究公司相关责任»] { required := [.«差异致不便»] }]

-- 限制 · 为己或他人开通的限制
def paragraph_2989 : Clause :=
  clause 2989 "5@2989" "b118edde5116e988" [] (reason := "为己或他人开通的限制")

-- 获利 · 用户不得为自己或他人因经营营利等非个人目的开通
def paragraph_3015 : Clause :=
  clause 3015 "5(1)" "cc6ce227b70ad111" [
    express .user .ban .provider [.«为自己或他人因经营营利等非个人目的开通»]] (sources := [2989])

-- 程序 · 用户不得以机器人爬虫刷屏等程序为己或他人开通
def paragraph_3047 : Clause :=
  clause 3047 "5(2)" "3e6aac700c84c6b1" [
    express .user .ban .provider [.«以机器人爬虫刷屏等程序为己或他人开通»]] (sources := [2989])

-- 诚信 · 用户不得不当或违背诚信为己或他人开通
def paragraph_3098 : Clause :=
  clause 3098 "5(3)" "01817c966fffd46a" [
    express .user .ban .provider [.«不当或违背诚信为己或他人开通»]] (sources := [2989])

-- 方式 · 用户不得非指定方式为己或他人开通
def paragraph_3137 : Clause :=
  clause 3137 "5(4)" "4bc66d493a7e3437" [
    express .user .ban .provider [.«非指定方式为己或他人开通»]] (sources := [2989])

-- 侵权 · 用户不得侵害权益为己或他人开通
def paragraph_3164 : Clause :=
  clause 3164 "5(5)" "f8d3da1eb4efe243" [
    express .user .ban .provider [.«侵害权益为己或他人开通»]] (sources := [2989])

-- 其他 · 用户不得其他违法违规违策方式为己或他人开通
def paragraph_3197 : Clause :=
  clause 3197 "5(6)" "b4a8f51dd7b8bc33" [
    express .user .ban .provider [.«其他违法违规违策方式为己或他人开通»]] (sources := [2989])

-- 泄露 · 用户承担的责任为告知他人密码或共享账号所致泄露等损失
def paragraph_3238 : Clause :=
  clause 3238 "6@3238" "58cc8a348e6205b7" [
    express .user .liability .provider [.«告知他人密码或共享账号所致泄露等损失»]]

-- 后续 · 变更或终止后的处理
def paragraph_3288 : Clause :=
  clause 3288 "7@3288" "eca1d14f22d78dbe" [] (reason := "变更或终止后的处理")

-- 提醒 · 会员变更或终止时，平台可确保收到提示通知
def paragraph_3303 : Clause :=
  clause 3303 "7(1)" "57a4e895023135e8" [
    express .provider .permission .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .provider .noDuty .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .user .permission .provider [.«在线客服咨询»]
      { required := [.«无法登录或享受服务»] }] (sources := [3288])

-- 交易 · 会员变更或终止且在途交易时，平台应合理判断继续或终止交易
def paragraph_3366 : Clause :=
  clause 3366 "7(2)" "0c682cb9115c4609" [
    express .provider .duty .user [.«合理判断继续或终止交易»] { required := [.«会员变更或终止», .«在途交易»] },
    express .provider .power .user [.«决定是否退费或扣费用为违约金»]
      { required := [.«会员变更或终止», .«在途交易»] }] (sources := [3288])

-- 上限 · 公司原因导致不正常中断或不可用时，平台对应的效果为赔偿最高为对本人实际收取的相关服务费总额
def paragraph_3432 : Clause :=
  clause 3432 "7(3)" "b1fd17c09f9b9e96" [
    express .provider .effect .user [.«赔偿最高为对本人实际收取的相关服务费总额»]
      { required := [.«公司原因导致不正常中断或不可用»] }] (sources := [3288])

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_3524 : Clause :=
  clause 3524 "@3524" "e3ada6d9e3683b2b" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-novelmembership-cn-50e67d6a2e913902"
  operator := "夸克公司"
  clauses := [
    paragraph_60, paragraph_106, paragraph_248, paragraph_375,
    paragraph_464, paragraph_629, paragraph_864, paragraph_947,
    paragraph_1007, paragraph_1030, paragraph_1071, paragraph_1100,
    paragraph_1141, paragraph_1191, paragraph_1320, paragraph_1347,
    paragraph_1484, paragraph_1707, paragraph_1898, paragraph_1985,
    paragraph_2467, paragraph_2548, paragraph_2575, paragraph_2602,
    paragraph_2628, paragraph_2657, paragraph_2754, paragraph_2833,
    paragraph_2903, paragraph_2989, paragraph_3015, paragraph_3047,
    paragraph_3098, paragraph_3137, paragraph_3164, paragraph_3197,
    paragraph_3238, paragraph_3288, paragraph_3303, paragraph_3366,
    paragraph_3432, paragraph_3524]

end Lean4Terms.Corporations.Alibaba.Quark.CN.NovelMembership.Effective20230606H50e67d6a
