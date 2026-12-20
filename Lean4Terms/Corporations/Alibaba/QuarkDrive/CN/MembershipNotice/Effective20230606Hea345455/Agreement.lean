import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.MembershipNotice.Effective20230606Hea345455

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人团队等与夸克公司及合作单位就网盘会员服务签约
def paragraph_56 : Clause :=
  clause 56 "@56" "c1e8a303fbbf465e" [
    express .parties .effect .provider [.«个人团队等与夸克公司及合作单位就网盘会员服务签约»]]

-- 组成 · 双方对应的效果为基于软件许可账号网盘协议隐私政策并纳入会员规范规则
def paragraph_203 : Clause :=
  clause 203 "@203" "6600d7044b89429d" [
    express .parties .effect .provider [.«基于软件许可账号网盘协议隐私政策并纳入会员规范规则»],
    express .user .duty .provider [.«申请前审慎阅读尤其免责限制适法争议条款»],
    express .user .effect .provider [.«视为接受遵守会员及相关规则»] { required := [.«使用会员服务»] },
    express .minor .duty .provider [.«监护人陪读»],
    express .provider .duty .user [.«粗体下划线标识免责限制»],
    express .parties .effect .provider [.«索引仅辅助不影响解释»],
    express .user .advice .provider [.«细读正文»],
    express .user .permission .provider [.«咨询客服»]
      { required := [.«有协议疑问»] }]
    (needs := ["夸克软件许可及服务协议", "夸克账号服务协议", "夸克网盘服务协议", "隐私政策", "服务规范规则"])

-- 签约 · 使用会员服务时，用户对应的效果为视为接受全部
def paragraph_616 : Clause :=
  clause 616 "@616" "aff216f7380c03f1" [
    express .user .effect .provider [.«视为接受全部»] { required := [.«使用会员服务»] },
    express .parties .effect .provider [.«涵盖升级更新»],
    express .user .duty .provider [.«不用或主动取消»] { required := [.«不同意条款或修改»] },
    express .user .effect .provider [.«视为接受全部含修改»]
      { alternatives := [.«登录», .«下载», .«查看», .«存储», .«其他使用»] }]

-- 内容 · 普通与超级会员差异，含云解压大文件上传视频备份等
def paragraph_855 : Clause :=
  clause 855 "@855" "647359c1567b0e88" [
    express .user .permission .provider [.«在应用内享会员权益»]
      { alternatives := [.«已支付指定金额或受赠», .«满足公司其他条件»] },
    express .provider .priority .user [.«具体权益»] (takesPriority := ["特权介绍页面"]),
    express .provider .power .user [.«按市场变更取消增加会员权益»]] (needs := ["特权介绍页面"])

-- 差异 · 高级年费长期开通通常享更多服务
def paragraph_1064 : Clause :=
  clause 1064 "@1064" "4f0638a61b1d95da" [
    express .provider .possibility .user [.«按等级期限类别等不同供给»],
    express .provider .priority .user [.«实际内容»]
      (takesPriority := ["相关服务页面及实际提供"])]
    (needs := ["相关服务页面及实际提供"])

-- 开通 · 使用会员服务时，用户应获注册夸克账号合法使用权并开通网盘
def paragraph_1187 : Clause :=
  clause 1187 "2(1)" "1596a5d686ba1240" [
    express .user .duty .provider [.«获注册夸克账号合法使用权并开通网盘»] { required := [.«使用会员服务»] },
    express .user .effect .provider [.«成为会员按充值额度享权益»]
      { required := [.«合法夸克账号», .«已开网盘», .«已充值或受赠»] }]

-- 事由 · 变更终止情形
def paragraph_1304 : Clause :=
  clause 1304 "2(2)" "acb2dae8ba821b8e" [] (reason := "变更终止情形")

-- 主动 · 关闭夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1331 : Clause :=
  clause 1331 "2(2).i" "41db569b3a205831" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«到期未续»] }] (sources := [1304])

-- 违约 · 平台因用户违约变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1367 : Clause :=
  clause 1367 "2(2).ii" "bdd90a2c7a067bd3" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«平台因用户违约变更终止»] }] (sources := [1304])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1397 : Clause :=
  clause 1397 "2(2).iii" "e47d1cdc193dba06" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1304])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1440 : Clause :=
  clause 1440 "2(2).iv" "fae77a57aee41ab5" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1304])

-- 扣款 · 原文会用按本项服务费用理解
def paragraph_1478 : Clause :=
  clause 1478 "2(3)" "a7696225dbb4c767" [
    express .provider .duty .user [.«即时提供服务»] { required := [.«会员费扣款成功»] },
    express .provider .effect .user [.«相关费用不退»] { required := [.«会员费扣款成功»] }]

-- 费用 · 用户对应的效果为按标准支付后方可使用
def paragraph_1556 : Clause :=
  clause 1556 "3(1)" "e9faa38f860f38b2" [
    express .user .effect .provider [.«按标准支付后方可使用»],
    express .provider .possibility .user [.«修改收费标准方式»],
    express .provider .duty .user [.«页面展示»] { required := [.«收费相关变更»] },
    express .user .duty .provider [.«事先了解费用和方式»] { required := [.«需要使用会员服务»] },
    express .user .permission .provider [.«依指引申请阅读续费协议后决定是否继续»]
      { required := [.«需要自动续费»] }]
    (needs := ["夸克网盘服务协议", "夸克网盘会员自动续费服务协议"])

-- 期限 · 平台对应的效果为周期按自选并付费期限
def paragraph_1851 : Clause :=
  clause 1851 "3(2)" "839694ded5ccfc20" [
    express .provider .effect .user [.«周期按自选并付费期限»],
    express .user .permission .provider [.«登录页面查询»],
    express .provider .possibility .user [.«调整费用或增设收费增值服务»],
    express .provider .effect .user [.«调价公布即生效»],
    express .user .effect .provider [.«原已开通服务不受调价影响»] { required := [.«调价生效前开通»] },
    express .user .duty .provider [.«按新生效收费标准支付»] { required := [.«到期续费», .«调价生效»] },
    express .provider .duty .user [.«增值收费前适当通知具体标准»] { required := [.«增值服务开始收费»] },
    express .user .permission .provider [.«拒绝收费增值项目»],
    express .provider .possibility .user [.«依法依约或其他必要时中止终止服务»],
    express .provider .duty .user [.«依法保障合法权益»] { required := [.«服务中止终止»] }]

-- 条件 · 用户应承担网盘用户义务
def paragraph_2231 : Clause :=
  clause 2231 "@2231" "7b30da27a36c5b80" [
    express .user .duty .provider [.«承担网盘用户义务»],
    express .provider .effect .user [.«遵守守则活动通知问答等会员义务是持续供给条件»]]
    (needs := ["夸克网盘服务协议", "守则活动使用规则和公告提示问答"])

-- 安全 · 平台可定期不定期检查验证身份联系短信邮箱改密等
def paragraph_2386 : Clause :=
  clause 2386 "@2386" "1825c97f819cc187" [
    express .provider .permission .user [.«定期不定期检查验证身份联系短信邮箱改密等»],
    express .provider .power .user [.«合理怀疑异常或被盗并中止服务或进一步处理»]
      { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] }]

-- 分离 · 用户不得在夸克外使用会员服务
def paragraph_2551 : Clause :=
  clause 2551 "3(1)@2551" "5c382927fbe87989" [
    express .user .ban .provider [.«在夸克外使用会员服务»],
    express .user .effect .provider [.«非法分离不属会员服务»],
    express .provider .power .user [.«追责索赔»] { required := [.«分离侵权»] }]

-- 来源 · 用户对应的效果为盗取滥用活动及非官方非授权等获得会员不受保护
def paragraph_2652 : Clause :=
  clause 2652 "3(2)@2652" "663dc5e978567806" [
    express .user .effect .provider [.«盗取滥用活动及非官方非授权等获得会员不受保护»],
    express .provider .power .user [.«取消或不供服务»] { required := [.«非正当途径获得会员»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非正当途径获得会员»] }]

-- 渠道 · 含会员激活码等
def paragraph_2794 : Clause :=
  clause 2794 "3(3)" "8852bb3bbb6b3da8" [
    express .user .duty .provider [.«通过官方授权方式使用会员或参与活动»],
    express .user .effect .provider [.«不获保护»] { required := [.«非法取得会员或福利»] },
    express .provider .power .user [.«立即删除取消清零停服等»] { required := [.«发现非法取得会员或福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非法取得会员或福利»] }]

-- 活动 · 参加会员活动时，用户应遵守规则合法不损主办方
def paragraph_3020 : Clause :=
  clause 3020 "3(4)" "53d6ce583fe188ec" [
    express .user .duty .provider [.«遵守规则合法不损主办方»] { required := [.«参加会员活动»] },
    express .user .effect .provider [.«不获保护»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .provider .power .user [.«采取相应措施»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«利用漏洞错误滥用身份等取得福利»] }]

-- 许可 · 遵约守法时，用户可个人不可转让非排他使用会员服务
def paragraph_3144 : Clause :=
  clause 3144 "3(5)" "87cf5b67220df3ef" [
    express .user .permission .provider [.«个人不可转让非排他使用会员服务»] { required := [.«遵约守法»] },
    express .user .ban .provider [.«超出私人非商业用途使用会员服务»]]

-- 处置 · 发现违反会员协议时，平台有权采取一项或多项措施
def paragraph_3233 : Clause :=
  clause 3233 "@3233" "e334d40887ec2ca2" [
    express .provider .power .user [.«采取一项或多项措施»] { required := [.«发现违反会员协议»] },
    express .provider .effect .user [.«未坚持执行不构成权利放弃»]]

-- 信息 · 发现违反会员协议时，平台有权技术删除屏蔽断开信息
def paragraph_3316 : Clause :=
  clause 3316 "三(1)" "c88d1a7fed828a2d" [
    express .provider .power .user [.«技术删除屏蔽断开信息»]
      { required := [.«发现违反会员协议»] }] (sources := [3233])

-- 服务 · 发现违反会员协议时，平台有权中止终止部分或全部服务
def paragraph_3343 : Clause :=
  clause 3343 "三(2)" "3897740a4dfcac49" [
    express .provider .power .user [.«中止终止部分或全部服务»]
      { required := [.«发现违反会员协议»] }] (sources := [3233])

-- 时长 · 原文时常按时长理解
def paragraph_3370 : Clause :=
  clause 3370 "三(3)" "84148a11909838a3" [
    express .provider .power .user [.«扣除违约期间会员时长»]
      { required := [.«发现违反会员协议»] }] (sources := [3233])

-- 限制 · 发现违反会员协议时，平台有权限制上传下载播放分享存储等权益
def paragraph_3396 : Clause :=
  clause 3396 "三(4)" "0b6d04c95ef20ea8" [
    express .provider .power .user [.«限制上传下载播放分享存储等权益»]
      { required := [.«发现违反会员协议»] }] (sources := [3233])

-- 责任 · 依本节处理时，平台无须退还费用
def paragraph_3425 : Clause :=
  clause 3425 "三(5)" "b99d3d0559ebe3b3" [
    express .provider .noDuty .user [.«退还费用»] { required := [.«依本节处理»] },
    express .provider .effect .user [.«未用费用作为违约金»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«会员权益损失»] { required := [.«依本节处理»] },
    express .user .duty .provider [.«赔偿含律师诉讼费»]
      { required := [.«违约违法致公司或第三方损失»] }] (sources := [3233])

-- 虚拟 · 用户对应的效果为不能退费中转套餐兑换现金
def paragraph_3538 : Clause :=
  clause 3538 "四(1)" "efbe757978986556" [
    express .user .effect .provider [.«不能退费中转套餐兑换现金»],
    express .user .ban .provider [.«商业买卖置换抵押等»],
    express .user .effect .provider [.«非官方公布渠道获得服务及其衍生服务不受保护»],
    express .provider .power .user [.«中止或终止服务»] { required := [.«非官方公布渠道获得服务及其衍生服务»] }]

-- 期间 · 平台对应的效果为故障维修升级第三方侵权处理等合理时间计期不补偿
def paragraph_3670 : Clause :=
  clause 3670 "四(2)" "eb58b0b7e871e688" [
    express .provider .effect .user [.«故障维修升级第三方侵权处理等合理时间计期不补偿»]]

-- 内容 · 平台声明免于承担内容准确真实可用安全完整正当责任
def paragraph_3750 : Clause :=
  clause 3750 "四(3)" "0db80ef4c145b12d" [
    express .provider .disclaimer .user [.«内容准确真实可用安全完整正当责任»],
    express .user .effect .provider [.«同意免于追加公司责任»] (ways := [.upload, .publish, .transmit])]

-- 差异 · 指定渠道开通时，用户可能版本设备系统及第三方致实际服务差别
def paragraph_3847 : Clause :=
  clause 3847 "四(4)" "8048dbdcad45745a" [
    express .user .possibility .provider [.«版本设备系统及第三方致实际服务差别»] { required := [.«指定渠道开通»] },
    express .user .effect .provider [.«不追究或免除公司相关责任»] { required := [.«差异致不便»] }]

-- 获利 · 用户不得为自己或他人因经营营利等非个人目的开通
def paragraph_3981 : Clause :=
  clause 3981 "四(4).i" "fe21f6fb8d3ddb54" [
    express .user .ban .provider [.«为自己或他人因经营营利等非个人目的开通»]] (sources := [3847])

-- 程序 · 用户不得以机器人爬虫刷屏等程序为己或他人开通
def paragraph_4012 : Clause :=
  clause 4012 "四(4).ii" "dc0b4571f61bcadf" [
    express .user .ban .provider [.«以机器人爬虫刷屏等程序为己或他人开通»]] (sources := [3847])

-- 诚信 · 用户不得不当或违背诚信为己或他人开通
def paragraph_4063 : Clause :=
  clause 4063 "四(4).iii" "ddacc877090d8f52" [
    express .user .ban .provider [.«不当或违背诚信为己或他人开通»]] (sources := [3847])

-- 方式 · 用户不得非指定方式为己或他人开通
def paragraph_4103 : Clause :=
  clause 4103 "四(4).iv" "8f485d9ac4c2637c" [
    express .user .ban .provider [.«非指定方式为己或他人开通»]] (sources := [3847])

-- 侵权 · 用户不得侵害权益为己或他人开通
def paragraph_4132 : Clause :=
  clause 4132 "四(4).v" "7b569d64c9f1f64a" [
    express .user .ban .provider [.«侵害权益为己或他人开通»]] (sources := [3847])

-- 其他 · 用户不得其他违法违规违策方式为己或他人开通
def paragraph_4166 : Clause :=
  clause 4166 "四(4).vi" "6f69e7edc28f13ec" [
    express .user .ban .provider [.«其他违法违规违策方式为己或他人开通»]] (sources := [3847])

-- 外因 · 原句非字后语句不连贯，限列明的线路网络设备故障等范围
def paragraph_4207 : Clause :=
  clause 4207 "四(5)" "e602ff2908c4d309" [
    express .user .liability .provider [.«所列外因造成的人身财务损失»] { excluded := [.«法规另定»] }]

-- 泄露 · 用户承担的责任为告知他人密码或共享账号所致泄露等损失
def paragraph_4311 : Clause :=
  clause 4311 "四(6)" "193261598eeab416" [
    express .user .liability .provider [.«告知他人密码或共享账号所致泄露等损失»]]

-- 后续 · 变更或终止后的处理
def paragraph_4363 : Clause :=
  clause 4363 "四(7)" "d5c7dfb4d56fa8e7" [] (reason := "变更或终止后的处理")

-- 提醒 · 会员变更或终止时，平台可确保收到提示通知
def paragraph_4380 : Clause :=
  clause 4380 "四(7).i" "a90febc2df049c71" [
    express .provider .permission .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .provider .noDuty .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .user .permission .provider [.«在线客服咨询»]
      { required := [.«无法登录或享受服务»] }] (sources := [4363])

-- 停服 · 会员中止或终止，排除法定责任时，平台声明免于承担对用户及第三方责任
def paragraph_4446 : Clause :=
  clause 4446 "四(7).ii" "9ab534328394038f" [
    express .provider .disclaimer .user [.«对用户及第三方责任»]
      { required := [.«会员中止或终止»],
        excluded := [.«法定责任»] }] (sources := [4363])

-- 不退 · 会员变更或终止时，平台对应的效果为已收费用不退
def paragraph_4492 : Clause :=
  clause 4492 "四(7).iii" "194d39caa76a37d0" [
    express .provider .effect .user [.«已收费用不退»] { required := [.«会员变更或终止»] }] (sources := [4363])

-- 交易 · 会员变更或终止且在途交易时，平台应合理判断继续或终止交易
def paragraph_4509 : Clause :=
  clause 4509 "四(7).iv" "f83b2fa7fc488d42" [
    express .provider .duty .user [.«合理判断继续或终止交易»] { required := [.«会员变更或终止», .«在途交易»] },
    express .provider .power .user [.«决定是否退费或扣费用为违约金»]
      { required := [.«会员变更或终止», .«在途交易»] }] (sources := [4363])

-- 上限 · 公司原因导致不正常中断或不可用时，平台对应的效果为赔偿最高为实际收取的相关服务费总额
def paragraph_4577 : Clause :=
  clause 4577 "四(7).v" "c0984f1e3eb741d4" [
    express .provider .effect .user [.«赔偿最高为实际收取的相关服务费总额»]
      { required := [.«公司原因导致不正常中断或不可用»] }] (sources := [4363])

-- 送达 · 平台可公告邮件短信等有效方式通知
def paragraph_4670 : Clause :=
  clause 4670 "1" "abdf2e073aca71ea" [
    express .provider .permission .user [.«公告邮件短信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_4740 : Clause :=
  clause 4740 "2" "d104846d284924f3" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quarkdrive-membershipnotice-cn-ea34545592dea74c"
  operator := "夸克公司及其合作单位"
  clauses := [
    paragraph_56, paragraph_203, paragraph_616, paragraph_855,
    paragraph_1064, paragraph_1187, paragraph_1304, paragraph_1331,
    paragraph_1367, paragraph_1397, paragraph_1440, paragraph_1478,
    paragraph_1556, paragraph_1851, paragraph_2231, paragraph_2386,
    paragraph_2551, paragraph_2652, paragraph_2794, paragraph_3020,
    paragraph_3144, paragraph_3233, paragraph_3316, paragraph_3343,
    paragraph_3370, paragraph_3396, paragraph_3425, paragraph_3538,
    paragraph_3670, paragraph_3750, paragraph_3847, paragraph_3981,
    paragraph_4012, paragraph_4063, paragraph_4103, paragraph_4132,
    paragraph_4166, paragraph_4207, paragraph_4311, paragraph_4363,
    paragraph_4380, paragraph_4446, paragraph_4492, paragraph_4509,
    paragraph_4577, paragraph_4670, paragraph_4740]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.MembershipNotice.Effective20230606Hea345455
