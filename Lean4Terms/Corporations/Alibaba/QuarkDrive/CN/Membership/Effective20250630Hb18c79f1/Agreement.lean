import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人团队等与动悦及关联公司就网盘会员服务签约
def paragraph_54 : Clause :=
  clause 54 "@54" "332a916ad62ff39b" [
    express .parties .effect .provider [.«个人团队等与动悦及关联公司就网盘会员服务签约»]]

-- 审阅 · 用户应申请同意使用前阅读特别是免责限制争议管辖
def paragraph_229 : Clause :=
  clause 229 "@229" "0c6371fe5ebeabde" [
    express .user .duty .provider [.«申请同意使用前阅读特别是免责限制争议管辖»],
    express .provider .duty .user [.«加粗下划线提示重大利害条款»]]

-- 优先 · 双方对应的效果为属夸克用户隐私及儿童协议不可分部分并纳入会员规范
def paragraph_410 : Clause :=
  clause 410 "@410" "6ceb87ac6f29f254" [
    express .parties .effect .provider [.«属夸克用户隐私及儿童协议不可分部分并纳入会员规范»],
    express .provider .priority .user [.«会员冲突»]
      { required := [.«与所列协议冲突»] }
      (takesPriority := ["本会员协议"]),
    express .provider .effect .user [.«会员规范规则发布即生效»]]
    (needs := ["本会员协议", "夸克用户协议", "夸克隐私权政策", "儿童规则", "会员规范"])

-- 接受 · 使用会员服务时，用户对应的效果为视为接受和遵守全部相关条款
def paragraph_535 : Clause :=
  clause 535 "@535" "7617be35fcab7640" [
    express .user .effect .provider [.«视为接受和遵守全部相关条款»] { required := [.«使用会员服务»] },
    express .user .duty .provider [.«立即停止后续操作»] { required := [.«认为权益可能受损»] },
    express .provider .effect .user [.«有理由相信已理解同意»] { required := [.«后续继续操作»] },
    express .minor .duty .provider [.«监护人陪同阅读确认»] { required := [.«未满十八岁»] },
    express .parties .effect .provider [.«涵盖升级更新»]] (sources := [410])

-- 修改 · 平台有权随时增删变更条款
def paragraph_790 : Clause :=
  clause 790 "@790" "a0255244926b097f" [
    express .provider .power .user [.«随时增删变更条款»],
    express .user .duty .provider [.«阅读更新»],
    express .user .duty .provider [.«主动取消会员»] { required := [.«不同意更新»] },
    express .user .effect .provider [.«视为完全接受»]
      { alternatives := [.«登录», .«下载», .«查看», .«存储», .«其他使用»] },
    express .parties .effect .provider [.«索引仅辅助不影响解释»],
    express .user .advice .provider [.«细读正文»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }]

-- 内容 · 涵盖高速下载大文件上传等及VIP超级会员和Plus差别
def paragraph_1049 : Clause :=
  clause 1049 "1" "75811e6bccdc630b" [
    express .user .permission .provider [.«在应用内享会员权益»] { required := [.«已支付指定金额或受赠»] },
    express .provider .priority .user [.«具体权益»] (takesPriority := ["用户权益介绍页面"]),
    express .provider .power .user [.«按市场变更取消增加会员权益»]] (needs := ["用户权益介绍页面"])

-- 区别 · 平台可能按等级期限类别等不同供给
def paragraph_1274 : Clause :=
  clause 1274 "1@1274" "7c9372df3a38a8ab" [
    express .provider .possibility .user [.«按等级期限类别等不同供给»],
    express .provider .priority .user [.«实际内容»]
      (takesPriority := ["相关服务页面及实际提供"])]
    (needs := ["相关服务页面及实际提供"])

-- 开通 · 使用会员服务时，用户应获注册夸克账号合法使用权并开通网盘
def paragraph_1359 : Clause :=
  clause 1359 "2(1)" "b5fac2647ff59f55" [
    express .user .duty .provider [.«获注册夸克账号合法使用权并开通网盘»] { required := [.«使用会员服务»] },
    express .user .effect .provider [.«成为会员按记录活动享权益»]
      { required := [.«合法夸克账号», .«已开网盘», .«已充值或受赠»] },
    express .provider .priority .user [.«实际内容»] (takesPriority := ["相关服务页面及实际提供"]),
    express .provider .power .user [.«按业务需要变更权益»],
    express .provider .duty .user [.«更新展示»] { required := [.«权益调整»] },
    express .user .permission .provider [.«通过移动端查询最新权益»]] (needs := ["相关服务页面及实际提供"])

-- 事由 · 变更终止情形
def paragraph_1617 : Clause :=
  clause 1617 "2(2)" "acb2dae8ba821b8e" [] (reason := "变更终止情形")

-- 主动 · 关闭夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1644 : Clause :=
  clause 1644 "2(2).i" "41db569b3a205831" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«到期未续»] }] (sources := [1617])

-- 违约 · 平台因用户违约变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1680 : Clause :=
  clause 1680 "2(2).ii" "bdd90a2c7a067bd3" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«平台因用户违约变更终止»] }] (sources := [1617])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1710 : Clause :=
  clause 1710 "2(2).iii" "e47d1cdc193dba06" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1617])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1753 : Clause :=
  clause 1753 "2(2).iv" "fae77a57aee41ab5" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1617])

-- 保管 · 用户应正确使用保管维护网盘账号密码
def paragraph_1791 : Clause :=
  clause 1791 "2(3)" "a30df734e4886873" [
    express .user .duty .provider [.«正确使用保管维护网盘账号密码»],
    express .user .liability .provider [.«凭据泄露遗失被盗等损失»]
      { required := [.«凭据泄露遗失被盗等»],
        excluded := [.«夸克法定过错导致»] }]

-- 安全 · 平台可定期不定期检查验证身份联系短信等
def paragraph_1876 : Clause :=
  clause 1876 "2(4)" "050f1311ac595ac6" [
    express .provider .permission .user [.«定期不定期检查验证身份联系短信等»],
    express .provider .power .user [.«合理怀疑异常或被盗并中止服务或进一步处理»]
      { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] }]

-- 扣款 · 会员费扣款成功时，平台应即时提供服务
def paragraph_2027 : Clause :=
  clause 2027 "3" "f5f751c813d20415" [
    express .provider .duty .user [.«即时提供服务»] { required := [.«会员费扣款成功»] },
    express .provider .effect .user [.«相关费用不退»] { required := [.«会员费扣款成功»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退费»] }]

-- 费用 · 用户对应的效果为按标准支付后方可使用
def paragraph_2116 : Clause :=
  clause 2116 "4(1)" "5cb3dacb1bad8db9" [
    express .user .effect .provider [.«按标准支付后方可使用»],
    express .provider .priority .user [.«费用»] (takesPriority := ["相关展示页"]),
    express .provider .possibility .user [.«修改收费标准方式»],
    express .provider .duty .user [.«页面展示»] { required := [.«收费相关变更»] },
    express .user .duty .provider [.«事先了解费用和方式»] { required := [.«需要使用会员服务»] },
    express .user .permission .provider [.«依指引申请阅读续费协议后决定是否继续»] { required := [.«需要自动续费»] },
    express .user .advice .provider [.«定期查看协议»]] (needs := ["相关展示页", "夸克网盘会员自动续费服务协议"])

-- 期限 · 平台对应的效果为周期按自选并付费期限
def paragraph_2434 : Clause :=
  clause 2434 "4(2)" "04558c09110fc3fb" [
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

-- 条件 · 平台对应的效果为遵守守则活动通知问答等会员义务是持续供给条件
def paragraph_2796 : Clause :=
  clause 2796 "1@2796" "7821d7cdf3d82fc0" [
    express .provider .effect .user [.«遵守守则活动通知问答等会员义务是持续供给条件»]] (needs := ["守则活动使用规则和公告提示问答"])

-- 许可 · 遵约守法时，用户可个人不可转让非排他使用会员服务
def paragraph_2905 : Clause :=
  clause 2905 "2" "a490d63a27ec39ad" [
    express .user .permission .provider [.«个人不可转让非排他使用会员服务»] { required := [.«遵约守法»] },
    express .user .ban .provider [.«超出私人非商业用途使用会员服务»]]

-- 共享 · 用户不得将会员账号给他人使用
def paragraph_2985 : Clause :=
  clause 2985 "3@2985" "539379b051e76498" [
    express .user .ban .provider [.«将会员账号给他人使用»],
    express .user .liability .provider [.«提供账号所致后果责任»] { required := [.«会员账号给他人使用»] },
    express .provider .power .user [.«中止或终止服务»] { required := [.«会员账号给他人使用»] }]

-- 分离 · 用户不得在夸克外使用会员服务
def paragraph_3116 : Clause :=
  clause 3116 "4" "a28dd5bb94e4d59c" [
    express .user .ban .provider [.«在夸克外使用会员服务»],
    express .user .effect .provider [.«非法分离不属会员服务»],
    express .provider .power .user [.«追责索赔»] { required := [.«分离侵权»] }]

-- 来源 · 用户对应的效果为盗取滥用活动及非官方非授权等获得会员不受保护
def paragraph_3215 : Clause :=
  clause 3215 "5" "49e6c236cec75948" [
    express .user .effect .provider [.«盗取滥用活动及非官方非授权等获得会员不受保护»],
    express .provider .power .user [.«取消或不供服务»] { required := [.«非正当途径获得会员»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非正当途径获得会员»] }]

-- 渠道 · 用户应通过官方授权方式使用会员或参与活动
def paragraph_3356 : Clause :=
  clause 3356 "6" "1026d2b4d3bb75f4" [
    express .user .duty .provider [.«通过官方授权方式使用会员或参与活动»],
    express .user .effect .provider [.«不获保护»] { required := [.«非法取得会员或福利»] },
    express .provider .power .user [.«立即删除取消清零停服等»] { required := [.«发现非法取得会员或福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非法取得会员或福利»] }]

-- 活动 · 参加会员活动时，用户应遵守规则合法不损主办方
def paragraph_3564 : Clause :=
  clause 3564 "7" "ba608aeb236c2d2e" [
    express .user .duty .provider [.«遵守规则合法不损主办方»] { required := [.«参加会员活动»] },
    express .user .effect .provider [.«不获保护»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .provider .power .user [.«采取相应措施»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«利用漏洞错误滥用身份等取得福利»] }]

-- 多端 · 同时登录和使用分开，另对两台以上作含二与不含二两读
def paragraph_3682 : Clause :=
  clause 3682 "8" "23e382eba93bc1af" [
    express .provider .effect .user [.«同人多号各自独立»],
    express .user .effect .provider [.«充值记录视频数据不得跨号转移赠售租享»],
    express .user .advice .provider [.«登录充值活动区分账号»],
    express .provider .power .user [.«视情中止终止»] { required := [.«多号相关问题»] },
    express .user .ban .provider [.«同一账号同时登录多个设备»]
      { required := [.«已开通会员»] } (reading := .multiLogin),
    express .user .ban .provider [.«同一账号同时登录多个设备»]
      { required := [.«已开通会员», .«同时用多个设备»] } (reading := .oneDeviceOneSession),
    express .provider .power .user [.«自行判断决定中止或终止并保留进一步措施»]
      { required := [.«发现同号二十四小时内至少两手机登录使用»] } (reading := .atLeastTwoPhones),
    express .provider .power .user [.«自行判断决定中止或终止并保留进一步措施»]
      { required := [.«发现同号二十四小时内超过两手机登录使用»] } (reading := .moreThanTwoPhones),
    express .user .liability .provider [.«中止终止所致损失»] { required := [.«依本项中止终止»] }]

-- 找回 · 信息丢失或忘密无法登录需找回时，用户应按指引找回并保证证明合法真实有效
def paragraph_3967 : Clause :=
  clause 3967 "9" "c50b9449255e5893" [
    express .user .duty .provider [.«按指引找回并保证证明合法真实有效»] { required := [.«信息丢失或忘密无法登录需找回»] },
    express .user .possibility .provider [.«找回失败»] { required := [.«材料问题未通过安全验证»] },
    express .user .liability .provider [.«相应风险损失»] { required := [.«材料问题未通过安全验证»] },
    express .provider .effect .user [.«处理需合理时间»],
    express .provider .disclaimer .user [.«处理损失责任»] { excluded := [.«夸克有法定过错»] }]

-- 调整 · 平台可能为改善服务调整会员权益
def paragraph_4158 : Clause :=
  clause 4158 "10" "0fe67f7280c666de" [
    express .provider .possibility .user [.«为改善服务调整会员权益»]]

-- 内容 · 平台可能调整具体权益内容
def paragraph_4209 : Clause :=
  clause 4209 "10(1)" "63d628fa46da987f" [
    express .provider .possibility .user [.«调整具体权益内容»]] (sources := [4158])

-- 等级 · 平台可能变更权益等级等算法
def paragraph_4224 : Clause :=
  clause 4224 "10(2)" "cac969d02e09e6ec" [
    express .provider .possibility .user [.«变更权益等级等算法»]] (sources := [4158])

-- 价格 · 平台可能变更付款方式价格
def paragraph_4242 : Clause :=
  clause 4242 "10(3)" "91c6db2b4de7b96b" [
    express .provider .possibility .user [.«变更付款方式价格»]] (sources := [4158])

-- 公示 · 平台可能其他公示变更
def paragraph_4259 : Clause :=
  clause 4259 "10(4)" "7cae8c95de85a7bc" [
    express .provider .possibility .user [.«其他公示变更»]] (sources := [4158])

-- 变更 · 有合法理由时，平台有权修改中断终止服务或变更删除转移存发内容
def paragraph_4274 : Clause :=
  clause 4274 "11" "31697ada1da448b3" [
    express .provider .power .user [.«修改中断终止服务或变更删除转移存发内容»] { required := [.«有合法理由»] },
    express .provider .noDuty .user [.«事先通知»] { required := [.«依约变更行为»] },
    express .provider .disclaimer .user [.«用户及第三人损失责任»] { required := [.«变更行为致损»] }]

-- 上限 · 已开通会员时，用户不得同号同时超过两台手机使用
def paragraph_4464 : Clause :=
  clause 4464 "12" "720cd4b6687f430a" [
    express .user .ban .provider [.«同号同时超过两台手机使用»] { required := [.«已开通会员»] },
    express .provider .effect .user [.«视情况限制服务»] { required := [.«超出同时两手机»] },
    express .user .liability .provider [.«限制所致损失»] { required := [.«超出同时两手机»] },
    express .provider .power .user [.«进一步措施»] { required := [.«超出同时两手机»] }]

-- 违规 · 非法获利前缺否定用语，按守约语境列为限制
def paragraph_4570 : Clause :=
  clause 4570 "1@4570" "86b5d688e13aa68a" [
    express .user .duty .provider [.«遵守法律协议并尊重各方权益»],
    express .user .ban .provider [.«利用服务转让转授权等非法获利»],
    express .provider .power .user [.«采取一项或多项措施»] { required := [.«发现违反使用规范»] }]

-- 信息 · 发现违反使用规范时，平台有权技术删除屏蔽断开信息
def paragraph_4737 : Clause :=
  clause 4737 "1(1)" "04fad4e57912f109" [
    express .provider .power .user [.«技术删除屏蔽断开信息»]
      { required := [.«发现违反使用规范»] }] (sources := [4570])

-- 服务 · 发现违反使用规范时，平台有权中止终止部分或全部服务
def paragraph_4763 : Clause :=
  clause 4763 "1(2)" "1159a70e3bace437" [
    express .provider .power .user [.«中止终止部分或全部服务»]
      { required := [.«发现违反使用规范»] }] (sources := [4570])

-- 时长 · 发现违反使用规范时，平台有权扣除违约期间会员时长
def paragraph_4789 : Clause :=
  clause 4789 "1(3)" "e58f21f6890c434f" [
    express .provider .power .user [.«扣除违约期间会员时长»]
      { required := [.«发现违反使用规范»] }] (sources := [4570])

-- 限制 · 发现违反使用规范时，平台有权限制上传下载存储等权益
def paragraph_4814 : Clause :=
  clause 4814 "1(4)" "ad0738d45dd3fb83" [
    express .provider .power .user [.«限制上传下载存储等权益»]
      { required := [.«发现违反使用规范»] }] (sources := [4570])

-- 责任 · 依本节处理时，平台无须退还费用
def paragraph_4836 : Clause :=
  clause 4836 "2@4836" "b06055e5599c52a9" [
    express .provider .noDuty .user [.«退还费用»] { required := [.«依本节处理»] },
    express .provider .effect .user [.«未用费用作为违约金»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«会员权益损失»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«全部责任含律师诉讼费»]
      { required := [.«违约违法致公司或第三方损失»] }] (sources := [4570])

-- 内容 · 用户应遵法守约不损第三人
def paragraph_4959 : Clause :=
  clause 4959 "1@4959" "7d6ef2ebc55dd413" [
    express .user .duty .provider [.«遵法守约不损第三人»],
    express .provider .disclaimer .user [.«内容准确真实可用安全完整正当责任»],
    express .user .liability .provider [.«行为全部责任»] (ways := [.upload, .publish, .transmit]),
    express .user .duty .provider [.«保证免于追加公司责任»]]

-- 差异 · 指定渠道开通时，用户可能版本设备系统及第三方致实际服务差别
def paragraph_5120 : Clause :=
  clause 5120 "2@5120" "afe84beb9a48d870" [
    express .user .possibility .provider [.«版本设备系统及第三方致实际服务差别»] { required := [.«指定渠道开通»] },
    express .user .effect .provider [.«不追究或免除公司相关责任»] { required := [.«差异致不便»] }]

-- 途径 · 限制为己或他人开通
def paragraph_5229 : Clause :=
  clause 5229 "3@5229" "d7be6b4461926abc" [] (reason := "限制为己或他人开通")

-- 获利 · 用户不得为自己或他人因经营营利等非个人目的开通
def paragraph_5255 : Clause :=
  clause 5255 "3(1)" "0964c88ad15a386f" [
    express .user .ban .provider [.«为自己或他人因经营营利等非个人目的开通»]] (sources := [5229])

-- 程序 · 用户不得以机器人爬虫刷屏等程序为己或他人开通
def paragraph_5286 : Clause :=
  clause 5286 "3(2)" "8e356545767080c2" [
    express .user .ban .provider [.«以机器人爬虫刷屏等程序为己或他人开通»]] (sources := [5229])

-- 诚信 · 用户不得不当或违背诚信为己或他人开通
def paragraph_5336 : Clause :=
  clause 5336 "3(3)" "c393d2d107a1f8b0" [
    express .user .ban .provider [.«不当或违背诚信为己或他人开通»]] (sources := [5229])

-- 方式 · 用户不得非指定方式为己或他人开通
def paragraph_5374 : Clause :=
  clause 5374 "3(4)" "75865c39e75891da" [
    express .user .ban .provider [.«非指定方式为己或他人开通»]] (sources := [5229])

-- 侵权 · 用户不得侵害权益为己或他人开通
def paragraph_5402 : Clause :=
  clause 5402 "3(5)" "e2a2b5de6187ecb1" [
    express .user .ban .provider [.«侵害权益为己或他人开通»]] (sources := [5229])

-- 其他 · 用户不得其他违法违规违策方式为己或他人开通
def paragraph_5436 : Clause :=
  clause 5436 "3(6)" "56227cf8243045b0" [
    express .user .ban .provider [.«其他违法违规违策方式为己或他人开通»]] (sources := [5229])

-- 损失 · 排除法律明确规定时，平台声明免于承担使用时人身财产损害责任
def paragraph_5476 : Clause :=
  clause 5476 "4@5476" "17bb376d3b4168df" [
    express .provider .disclaimer .user [.«使用时人身财产损害责任»] { excluded := [.«法律明确规定»] },
    express .user .liability .provider [.«告知他人密码或共享账号所致泄露等损失»]]

-- 虚拟 · 用户对应的效果为不能退费中转套餐兑换现金
def paragraph_5582 : Clause :=
  clause 5582 "5@5582" "fb720f93fb29b9cd" [
    express .user .effect .provider [.«不能退费中转套餐兑换现金»],
    express .user .ban .provider [.«商业买卖置换抵押等»],
    express .user .effect .provider [.«非官方公布渠道获得服务不受保护»],
    express .provider .power .user [.«中止或终止服务»] { required := [.«非官方公布渠道获得服务»] }]

-- 期间 · 平台对应的效果为故障维修升级第三方侵权处理等合理时间计期不补偿
def paragraph_5705 : Clause :=
  clause 5705 "6@5705" "353b47cd9bfbeaab" [
    express .provider .effect .user [.«故障维修升级第三方侵权处理等合理时间计期不补偿»]]

-- 外因 · 排除法规另定时，用户承担的责任为非网盘原因所致人身财产损失
def paragraph_5783 : Clause :=
  clause 5783 "7@5783" "5dee3dc7825b003e" [
    express .user .liability .provider [.«非网盘原因所致人身财产损失»] { excluded := [.«法规另定»] }]

-- 后续 · 变更或终止后的处理
def paragraph_5873 : Clause :=
  clause 5873 "8@5873" "7eb82b5778d133f2" [] (reason := "变更或终止后的处理")

-- 提醒 · 会员变更或终止时，平台可确保收到提示通知
def paragraph_5888 : Clause :=
  clause 5888 "8(1)" "eac2e16b98602590" [
    express .provider .permission .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .provider .noDuty .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .user .permission .provider [.«设置客服咨询»]
      { required := [.«无法登录或享受服务»] }] (sources := [5873])

-- 停服 · 会员中止或终止，排除法定责任时，平台声明免于承担对用户及第三方责任
def paragraph_5966 : Clause :=
  clause 5966 "8(2)" "e808f0a3e9608cf4" [
    express .provider .disclaimer .user [.«对用户及第三方责任»]
      { required := [.«会员中止或终止»],
        excluded := [.«法定责任»] }] (sources := [5873])

-- 交易 · 会员变更或终止且在途交易时，平台应合理判断继续或终止交易
def paragraph_6011 : Clause :=
  clause 6011 "8(3)" "d454e82d19654c38" [
    express .provider .duty .user [.«合理判断继续或终止交易»] { required := [.«会员变更或终止», .«在途交易»] },
    express .provider .power .user [.«决定是否退费或扣费用为违约金»]
      { required := [.«会员变更或终止», .«在途交易»] }] (sources := [5873])

-- 上限 · 公司原因导致不正常中断或不可用时，平台对应的效果为赔偿最高为实际收取的相关服务费总额
def paragraph_6078 : Clause :=
  clause 6078 "8(4)" "5bd11d05427f145f" [
    express .provider .effect .user [.«赔偿最高为实际收取的相关服务费总额»]
      { required := [.«公司原因导致不正常中断或不可用»] }] (sources := [5873])

-- 信息 · 平台应仅为优质个性服务并按合法正当必要原则收用
def paragraph_6166 : Clause :=
  clause 6166 "9@6166" "0216a5cc63909b2c" [
    express .provider .duty .user [.«仅为优质个性服务并按合法正当必要原则收用»],
    express .provider .effort .user [.«保障安全»],
    express .user .permission .provider [.«在网盘备份设置开关授权自动备份»]
      { required := [.«产品涉及备份»] }]
    (needs := ["夸克隐私权政策@AKVP"])

-- 送达 · 平台可公告邮件短信等有效方式通知
def paragraph_6356 : Clause :=
  clause 6356 "1@6356" "1d6b03809c9b1d9b" [
    express .provider .permission .user [.«公告邮件短信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_6425 : Clause :=
  clause 6425 "2@6425" "af8a1a1dc2440eb8" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

-- 分割 · 双方对应的效果为未行权不构成放弃且部分无效不影响其余条款
def paragraph_6520 : Clause :=
  clause 6520 "3@6520" "e602e57ec121ee87" [
    express .parties .effect .provider [.«未行权不构成放弃且部分无效不影响其余条款»]]

-- 联系 · 用户可经邮箱联系意见建议
def paragraph_6597 : Clause :=
  clause 6597 "4@6597" "04068e62455ab1d7" [
    express .user .permission .provider [.«经邮箱联系意见建议»]]

def agreement : Agreement where
  version := "alibaba-quarkdrive-membership-cn-b18c79f1addaabb7"
  operator := "广州市动悦信息技术有限公司及其关联公司"
  clauses := [
    paragraph_54, paragraph_229, paragraph_410, paragraph_535,
    paragraph_790, paragraph_1049, paragraph_1274, paragraph_1359,
    paragraph_1617, paragraph_1644, paragraph_1680, paragraph_1710,
    paragraph_1753, paragraph_1791, paragraph_1876, paragraph_2027,
    paragraph_2116, paragraph_2434, paragraph_2796, paragraph_2905,
    paragraph_2985, paragraph_3116, paragraph_3215, paragraph_3356,
    paragraph_3564, paragraph_3682, paragraph_3967, paragraph_4158,
    paragraph_4209, paragraph_4224, paragraph_4242, paragraph_4259,
    paragraph_4274, paragraph_4464, paragraph_4570, paragraph_4737,
    paragraph_4763, paragraph_4789, paragraph_4814, paragraph_4836,
    paragraph_4959, paragraph_5120, paragraph_5229, paragraph_5255,
    paragraph_5286, paragraph_5336, paragraph_5374, paragraph_5402,
    paragraph_5436, paragraph_5476, paragraph_5582, paragraph_5705,
    paragraph_5783, paragraph_5873, paragraph_5888, paragraph_5966,
    paragraph_6011, paragraph_6078, paragraph_6166, paragraph_6356,
    paragraph_6425, paragraph_6520, paragraph_6597]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1
