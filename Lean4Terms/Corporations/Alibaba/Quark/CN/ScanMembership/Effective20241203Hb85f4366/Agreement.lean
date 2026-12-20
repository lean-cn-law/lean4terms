import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人团队等与动悦及关联公司就扫描王会员服务签约
def paragraph_40 : Clause :=
  clause 40 "@40" "658171efabeb88bc" [
    express .parties .effect .provider [.«个人团队等与动悦及关联公司就扫描王会员服务签约»]]

-- 审阅 · 用户应申请同意使用前阅读特别是免责限制争议管辖
def paragraph_207 : Clause :=
  clause 207 "@207" "0ff864653ba983f5" [
    express .user .duty .provider [.«申请同意使用前阅读特别是免责限制争议管辖»],
    express .provider .duty .user [.«加粗下划线提示重大利害条款»]]

-- 优先 · 双方对应的效果为与相关协议不可分并纳入规范规则
def paragraph_396 : Clause :=
  clause 396 "@396" "fba3e2557371b832" [
    express .parties .effect .provider [.«与相关协议不可分并纳入规范规则»],
    express .provider .priority .user [.«会员冲突»]
      { required := [.«与所列协议冲突»] }
      (takesPriority := ["本会员协议"]),
    express .provider .effect .user [.«会员规范规则发布即生效»]]
    (needs := ["本会员协议", "夸克用户协议", "基本功能隐私政策", "扫描王服务协议", "扫描王隐私政策", "扫描王会员自动续费服务协议"])

-- 更新 · 未满十八岁时，未成年人应监护人陪同阅读确认
def paragraph_548 : Clause :=
  clause 548 "@548" "dcb3c7c272842781" [
    express .minor .duty .provider [.«监护人陪同阅读确认»] { required := [.«未满十八岁»] },
    express .parties .effect .provider [.«涵盖升级更新»],
    express .provider .power .user [.«随时增删变更条款»],
    express .user .duty .provider [.«阅读更新»],
    express .user .duty .provider [.«主动取消会员»] { required := [.«不同意更新»] },
    express .user .effect .provider [.«视为完全接受»]
      { alternatives := [.«登录», .«下载», .«查看», .«存储», .«其他使用»] },
    express .parties .effect .provider [.«索引仅辅助不影响解释»],
    express .user .advice .provider [.«细读正文»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }]

-- 内容 · 涵盖存储文件管理证件照等
def paragraph_894 : Clause :=
  clause 894 "1" "55502f86fb08a1c1" [
    express .user .permission .provider [.«在扫描王内享会员权益»] { required := [.«已支付指定金额或受赠»] },
    express .provider .priority .user [.«具体权益»] (takesPriority := ["用户权益介绍页面"]),
    express .provider .power .user [.«按市场变更取消增加会员权益»]] (needs := ["用户权益介绍页面"])

-- 区别 · 平台可能按等级期限类别等不同供给
def paragraph_1059 : Clause :=
  clause 1059 "1@1059" "7c9372df3a38a8ab" [
    express .provider .possibility .user [.«按等级期限类别等不同供给»],
    express .provider .priority .user [.«实际内容»]
      (takesPriority := ["相关服务页面及实际提供"])]
    (needs := ["相关服务页面及实际提供"])

-- 开通 · 使用会员服务时，用户应获注册夸克账号合法使用权并开通相应会员服务
def paragraph_1144 : Clause :=
  clause 1144 "2(1)" "8fd95f6d1e72b5c0" [
    express .user .duty .provider [.«获注册夸克账号合法使用权并开通相应会员服务»] { required := [.«使用会员服务»] },
    express .user .effect .provider [.«成为会员按记录活动享权益»]
      { required := [.«合法夸克账号», .«已开相应会员服务», .«已充值或受赠»] },
    express .provider .priority .user [.«实际内容»] (takesPriority := ["相关服务页面及实际提供"]),
    express .provider .power .user [.«按业务需要变更权益»],
    express .provider .duty .user [.«更新展示»] { required := [.«权益调整»] },
    express .user .permission .provider [.«通过移动端查询最新权益»]] (needs := ["相关服务页面及实际提供"])

-- 事由 · 变更终止情形
def paragraph_1401 : Clause :=
  clause 1401 "2(2)" "662c7625354c4bd2" [] (reason := "变更终止情形")

-- 主动 · 关闭夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1427 : Clause :=
  clause 1427 "2(2).i" "7c28e3d9ed223185" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«到期未续»] }] (sources := [1401])

-- 违约 · 平台因用户违约变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1462 : Clause :=
  clause 1462 "2(2).ii" "3fa23ab5292a65e1" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«平台因用户违约变更终止»] }] (sources := [1401])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1495 : Clause :=
  clause 1495 "2(2).iii" "acd9ea80e1d0d4a1" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1401])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1541 : Clause :=
  clause 1541 "2(2).iv" "fde8b42830d45865" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1401])

-- 保管 · 用户应正确使用保管维护会员账号密码
def paragraph_1582 : Clause :=
  clause 1582 "2(3)" "7018911d36121242" [
    express .user .duty .provider [.«正确使用保管维护会员账号密码»],
    express .user .liability .provider [.«凭据泄露遗失被盗等损失»]
      { required := [.«凭据泄露遗失被盗等»],
        excluded := [.«夸克法定过错导致»] }]

-- 安全 · 平台可定期不定期检查验证身份联系短信等
def paragraph_1665 : Clause :=
  clause 1665 "2(4)" "0a53274cc3f81f02" [
    express .provider .permission .user [.«定期不定期检查验证身份联系短信等»],
    express .provider .power .user [.«合理怀疑异常或被盗并中止服务或进一步处理»]
      { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] },
    express .provider .duty .user [.«进一步提供会员服务»] { required := [.«验证通过»] }]

-- 扣款 · 会员费扣款成功时，平台应即时提供服务
def paragraph_1846 : Clause :=
  clause 1846 "3" "a4dcfad3649322d2" [
    express .provider .duty .user [.«即时提供服务»] { required := [.«会员费扣款成功»] },
    express .provider .effect .user [.«相关费用不退»] { required := [.«会员费扣款成功»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退费»] }]

-- 费用 · 用户对应的效果为按标准支付后方可使用
def paragraph_1932 : Clause :=
  clause 1932 "4(1)" "a823439f38cf2c18" [
    express .user .effect .provider [.«按标准支付后方可使用»],
    express .provider .priority .user [.«费用»] (takesPriority := ["相关展示页"]),
    express .provider .possibility .user [.«修改收费标准方式»],
    express .provider .duty .user [.«页面展示»] { required := [.«收费相关变更»] },
    express .user .duty .provider [.«事先了解费用和方式»] { required := [.«需要使用会员服务»] },
    express .user .permission .provider [.«阅读续费协议后决定是否继续»] { required := [.«需要自动续费»] },
    express .user .advice .provider [.«定期查看协议»]] (needs := ["相关展示页", "扫描会员自动续费服务协议"])

-- 期限 · 平台对应的效果为周期按自选并付费期限
def paragraph_2246 : Clause :=
  clause 2246 "4(2)" "e422cbbcd3b61aa6" [
    express .provider .effect .user [.«周期按自选并付费期限»],
    express .user .permission .provider [.«登录页面查询»],
    express .provider .possibility .user [.«调整费用或增设收费增值服务»],
    express .provider .effect .user [.«调价公布即生效»],
    express .user .effect .provider [.«原已开通服务不受调价影响»] { required := [.«调价生效前开通»] },
    express .user .duty .provider [.«按新生效收费标准支付»] { required := [.«到期续费», .«调价生效»] },
    express .provider .possibility .user [.«依法依约或其他必要时中止终止服务»],
    express .provider .duty .user [.«依法保障合法权益»] { required := [.«服务中止终止»] }]

-- 条件 · 平台对应的效果为遵守守则活动通知问答等会员义务是持续供给条件
def paragraph_2562 : Clause :=
  clause 2562 "1@2562" "e0332914a7976842" [
    express .provider .effect .user [.«遵守守则活动通知问答等会员义务是持续供给条件»]] (needs := ["守则活动使用规则和公告提示问答"])

-- 许可 · 遵约守法时，用户可个人不可转让非排他使用会员服务
def paragraph_2677 : Clause :=
  clause 2677 "2" "836cfe544ec92899" [
    express .user .permission .provider [.«个人不可转让非排他使用会员服务»] { required := [.«遵约守法»] },
    express .user .ban .provider [.«超出私人非商业用途使用会员产出»]]

-- 共享 · 用户不得将会员账号给他人使用
def paragraph_2767 : Clause :=
  clause 2767 "3@2767" "066fb9bb58888872" [
    express .user .ban .provider [.«将会员账号给他人使用»],
    express .user .liability .provider [.«提供账号所致后果责任»] { required := [.«会员账号给他人使用»] },
    express .provider .power .user [.«中止或终止服务»] { required := [.«会员账号给他人使用»] }]

-- 分离 · 用户不得在夸克及扫描应用外使用会员服务
def paragraph_2898 : Clause :=
  clause 2898 "4" "e80a885694319fc7" [
    express .user .ban .provider [.«在夸克及扫描应用外使用会员服务»],
    express .user .effect .provider [.«非法分离不属会员服务»],
    express .provider .power .user [.«追责索赔»] { required := [.«分离侵权»] }]

-- 来源 · 用户对应的效果为盗取滥用活动及非官方非授权等获得会员不受保护
def paragraph_3008 : Clause :=
  clause 3008 "5" "5179db16369f1eda" [
    express .user .effect .provider [.«盗取滥用活动及非官方非授权等获得会员不受保护»],
    express .provider .power .user [.«取消或不供服务»] { required := [.«非正当途径获得会员»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非正当途径获得会员»] }]

-- 渠道 · 用户应通过官方授权方式使用会员或参与活动
def paragraph_3147 : Clause :=
  clause 3147 "6" "34dacceafe839c9e" [
    express .user .duty .provider [.«通过官方授权方式使用会员或参与活动»],
    express .user .effect .provider [.«不获保护»] { required := [.«非法取得会员或福利»] },
    express .provider .power .user [.«立即删除取消清零停服等»] { required := [.«发现非法取得会员或福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非法取得会员或福利»] }]

-- 活动 · 参加会员活动时，用户应遵守规则合法不损主办方
def paragraph_3351 : Clause :=
  clause 3351 "7" "ba608aeb236c2d2e" [
    express .user .duty .provider [.«遵守规则合法不损主办方»] { required := [.«参加会员活动»] },
    express .user .effect .provider [.«不获保护»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .provider .power .user [.«采取相应措施»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«利用漏洞错误滥用身份等取得福利»] }]

-- 多号 · 平台对应的效果为同人多号各自独立
def paragraph_3469 : Clause :=
  clause 3469 "8" "82e5387161717340" [
    express .provider .effect .user [.«同人多号各自独立»],
    express .user .effect .provider [.«充值记录视频数据不得跨号转移赠售租享»],
    express .user .advice .provider [.«登录充值活动区分账号»],
    express .provider .power .user [.«视情中止终止»] { required := [.«多号相关问题»] },
    express .user .liability .provider [.«中止终止所致损失»] { required := [.«依本项中止终止»] }]

-- 找回 · 信息丢失或忘密无法登录需找回时，用户应按指引找回并保证证明合法真实有效
def paragraph_3636 : Clause :=
  clause 3636 "9" "869137b5fddbbd87" [
    express .user .duty .provider [.«按指引找回并保证证明合法真实有效»] { required := [.«信息丢失或忘密无法登录需找回»] },
    express .user .possibility .provider [.«找回失败»] { required := [.«材料问题未通过安全验证»] },
    express .user .liability .provider [.«相应风险损失»] { required := [.«材料问题未通过安全验证»] },
    express .provider .effect .user [.«处理需合理时间»],
    express .provider .disclaimer .user [.«处理损失责任»] { excluded := [.«夸克有法定过错»] }]

-- 调整 · 平台可能为改善服务调整会员权益
def paragraph_3833 : Clause :=
  clause 3833 "10" "33455fc290c02c52" [
    express .provider .possibility .user [.«为改善服务调整会员权益»]]

-- 内容 · 平台可能调整具体权益内容
def paragraph_3888 : Clause :=
  clause 3888 "10(1)" "b08adff6968f386a" [
    express .provider .possibility .user [.«调整具体权益内容»]] (sources := [3833])

-- 等级 · 平台可能变更权益等级等算法
def paragraph_3904 : Clause :=
  clause 3904 "10(2)" "78908ee0d92dfb4b" [
    express .provider .possibility .user [.«变更权益等级等算法»]] (sources := [3833])

-- 价格 · 平台可能变更付款方式价格
def paragraph_3923 : Clause :=
  clause 3923 "10(3)" "3b4884b077a69bfd" [
    express .provider .possibility .user [.«变更付款方式价格»]] (sources := [3833])

-- 平台 · 平台可能调整会员使用产品平台
def paragraph_3941 : Clause :=
  clause 3941 "10(4)" "c3d86dfac340b3d2" [
    express .provider .possibility .user [.«调整会员使用产品平台»]] (sources := [3833])

-- 公示 · 平台可能其他公示变更
def paragraph_3957 : Clause :=
  clause 3957 "10(5)" "30eac7d2dbda3c5e" [
    express .provider .possibility .user [.«其他公示变更»]] (sources := [3833])

-- 变更 · 有合法理由时，平台有权修改中断终止服务或变更删除转移存发内容
def paragraph_3973 : Clause :=
  clause 3973 "11" "9e46713f6760c311" [
    express .provider .power .user [.«修改中断终止服务或变更删除转移存发内容»] { required := [.«有合法理由»] },
    express .provider .noDuty .user [.«事先通知»] { required := [.«依约变更行为»] },
    express .provider .disclaimer .user [.«用户及第三人损失责任»] { required := [.«变更行为致损»] }]

-- 违规 · 用户应遵守法律协议并尊重各方权益
def paragraph_4174 : Clause :=
  clause 4174 "1@4174" "8f8c1c328a831fa2" [
    express .user .duty .provider [.«遵守法律协议并尊重各方权益»],
    express .user .ban .provider [.«利用服务转让转授权等非法获利»],
    express .provider .power .user [.«采取一项或多项措施»] { required := [.«发现违反使用规范»] }]

-- 信息 · 发现违反使用规范时，平台有权技术删除屏蔽断开信息
def paragraph_4390 : Clause :=
  clause 4390 "1(1)" "04fad4e57912f109" [
    express .provider .power .user [.«技术删除屏蔽断开信息»]
      { required := [.«发现违反使用规范»] }] (sources := [4174])

-- 服务 · 发现违反使用规范时，平台有权中止终止部分或全部服务
def paragraph_4416 : Clause :=
  clause 4416 "1(2)" "1159a70e3bace437" [
    express .provider .power .user [.«中止终止部分或全部服务»]
      { required := [.«发现违反使用规范»] }] (sources := [4174])

-- 时长 · 发现违反使用规范时，平台有权扣除违约期间会员时长
def paragraph_4442 : Clause :=
  clause 4442 "1(3)" "e58f21f6890c434f" [
    express .provider .power .user [.«扣除违约期间会员时长»]
      { required := [.«发现违反使用规范»] }] (sources := [4174])

-- 限制 · 发现违反使用规范时，平台有权限制上传下载存储等权益
def paragraph_4467 : Clause :=
  clause 4467 "1(4)" "ad0738d45dd3fb83" [
    express .provider .power .user [.«限制上传下载存储等权益»]
      { required := [.«发现违反使用规范»] }] (sources := [4174])

-- 账号 · 发现违反使用规范时，平台有权封禁账号
def paragraph_4489 : Clause :=
  clause 4489 "1(5)" "0ddd5a1391a7bb90" [
    express .provider .power .user [.«封禁账号»] { required := [.«发现违反使用规范»] }] (sources := [4174])

-- 责任 · 依本节处理时，平台无须退还费用
def paragraph_4498 : Clause :=
  clause 4498 "2@4498" "51ecbeb09f77e840" [
    express .provider .noDuty .user [.«退还费用»] { required := [.«依本节处理»] },
    express .provider .effect .user [.«未用费用作为违约金»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«会员权益损失»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«全部责任含律师诉讼费»]
      { required := [.«违约违法致公司或第三方损失»] }] (sources := [4174])

-- 差异 · 指定渠道开通时，用户可能版本设备系统及第三方致实际服务差别
def paragraph_4630 : Clause :=
  clause 4630 "1@4630" "bdba5ec858e9df64" [
    express .user .possibility .provider [.«版本设备系统及第三方致实际服务差别»] { required := [.«指定渠道开通»] },
    express .user .effect .provider [.«不追究或免除公司相关责任»] { required := [.«差异致不便»] }]

-- 途径 · 限制为己或他人开通
def paragraph_4745 : Clause :=
  clause 4745 "2@4745" "4bc6eaf359c9da73" [] (reason := "限制为己或他人开通")

-- 获利 · 用户不得为自己或他人因经营营利等非个人目的开通
def paragraph_4771 : Clause :=
  clause 4771 "2(1)@4771" "0964c88ad15a386f" [
    express .user .ban .provider [.«为自己或他人因经营营利等非个人目的开通»]] (sources := [4745])

-- 程序 · 用户不得以机器人爬虫刷屏等程序为己或他人开通
def paragraph_4802 : Clause :=
  clause 4802 "2(2)@4802" "8e356545767080c2" [
    express .user .ban .provider [.«以机器人爬虫刷屏等程序为己或他人开通»]] (sources := [4745])

-- 诚信 · 用户不得不当或违背诚信为己或他人开通
def paragraph_4852 : Clause :=
  clause 4852 "2(3)@4852" "c393d2d107a1f8b0" [
    express .user .ban .provider [.«不当或违背诚信为己或他人开通»]] (sources := [4745])

-- 方式 · 用户不得非指定方式为己或他人开通
def paragraph_4890 : Clause :=
  clause 4890 "2(4)@4890" "d10824cc9309a207" [
    express .user .ban .provider [.«非指定方式为己或他人开通»]] (sources := [4745])

-- 侵权 · 用户不得侵害权益为己或他人开通
def paragraph_4921 : Clause :=
  clause 4921 "2(5)" "a06bd7a9686656de" [
    express .user .ban .provider [.«侵害权益为己或他人开通»]] (sources := [4745])

-- 其他 · 用户不得其他违法违规违策方式为己或他人开通
def paragraph_4958 : Clause :=
  clause 4958 "2(6)" "56227cf8243045b0" [
    express .user .ban .provider [.«其他违法违规违策方式为己或他人开通»]] (sources := [4745])

-- 损失 · 排除法律明确规定时，平台声明免于承担使用时人身财产损害责任
def paragraph_4998 : Clause :=
  clause 4998 "3@4998" "71ce8397403d4fb4" [
    express .provider .disclaimer .user [.«使用时人身财产损害责任»] { excluded := [.«法律明确规定»] },
    express .user .liability .provider [.«告知他人密码或共享账号所致泄露等损失»]]

-- 虚拟 · 用户对应的效果为不能退费中转套餐兑换现金
def paragraph_5105 : Clause :=
  clause 5105 "4@5105" "d06ba284f05387bf" [
    express .user .effect .provider [.«不能退费中转套餐兑换现金»],
    express .user .ban .provider [.«商业买卖置换抵押等»],
    express .user .effect .provider [.«非官方公布渠道获得服务不受保护»],
    express .provider .power .user [.«中止或终止服务»] { required := [.«非官方公布渠道获得服务»] }]

-- 期间 · 平台对应的效果为故障维修升级第三方侵权处理等合理时间计期不补偿
def paragraph_5228 : Clause :=
  clause 5228 "5@5228" "ff15f2f601f81804" [
    express .provider .effect .user [.«故障维修升级第三方侵权处理等合理时间计期不补偿»]]

-- 外因 · 排除法规另定时，用户承担的责任为非扫描王原因所致人身财产损失
def paragraph_5309 : Clause :=
  clause 5309 "6@5309" "98fdf692fed505b6" [
    express .user .liability .provider [.«非扫描王原因所致人身财产损失»] { excluded := [.«法规另定»] }]

-- 后续 · 变更或终止后的处理
def paragraph_5400 : Clause :=
  clause 5400 "7@5400" "922e7fd8cbe8638e" [] (reason := "变更或终止后的处理")

-- 咨询 · 无法登录或享受服务时，用户可咨询在线客服
def paragraph_5415 : Clause :=
  clause 5415 "7(1)" "84d2d5cf89a7297e" [
    express .user .permission .provider [.«咨询在线客服»]
      { required := [.«无法登录或享受服务»] }] (sources := [5400])

-- 停服 · 会员中止或终止，排除法定责任时，平台声明免于承担对用户及第三方责任
def paragraph_5451 : Clause :=
  clause 5451 "7(2)" "91df52f4cdb4a476" [
    express .provider .disclaimer .user [.«对用户及第三方责任»]
      { required := [.«会员中止或终止»],
        excluded := [.«法定责任»] }] (sources := [5400])

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_5506 : Clause :=
  clause 5506 "1@5506" "c50d698d0262145c" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-scanmembership-cn-b85f43665c22c810"
  operator := "广州市动悦信息技术有限公司及其关联公司"
  clauses := [
    paragraph_40, paragraph_207, paragraph_396, paragraph_548,
    paragraph_894, paragraph_1059, paragraph_1144, paragraph_1401,
    paragraph_1427, paragraph_1462, paragraph_1495, paragraph_1541,
    paragraph_1582, paragraph_1665, paragraph_1846, paragraph_1932,
    paragraph_2246, paragraph_2562, paragraph_2677, paragraph_2767,
    paragraph_2898, paragraph_3008, paragraph_3147, paragraph_3351,
    paragraph_3469, paragraph_3636, paragraph_3833, paragraph_3888,
    paragraph_3904, paragraph_3923, paragraph_3941, paragraph_3957,
    paragraph_3973, paragraph_4174, paragraph_4390, paragraph_4416,
    paragraph_4442, paragraph_4467, paragraph_4489, paragraph_4498,
    paragraph_4630, paragraph_4745, paragraph_4771, paragraph_4802,
    paragraph_4852, paragraph_4890, paragraph_4921, paragraph_4958,
    paragraph_4998, paragraph_5105, paragraph_5228, paragraph_5309,
    paragraph_5400, paragraph_5415, paragraph_5451, paragraph_5506]

end Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366
