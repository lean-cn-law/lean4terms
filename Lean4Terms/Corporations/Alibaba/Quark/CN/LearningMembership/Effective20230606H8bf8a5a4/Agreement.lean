import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为使用会员服务者与夸克公司及合作单位共同缔结有效合同
def paragraph_53 : Clause :=
  clause 53 "@53" "25e58ed71bb426c4" [
    express .parties .effect .provider [.«使用会员服务者与夸克公司及合作单位共同缔结有效合同»]]

-- 提示 · 平台应黑体加粗下划线提示免责限制管辖等重大条款
def paragraph_208 : Clause :=
  clause 208 "@208" "f1fc6ff9ca54722c" [
    express .provider .duty .user [.«黑体加粗下划线提示免责限制管辖等重大条款»],
    express .user .duty .provider [.«同意使用前重读并在自愿接受前提下使用»] { required := [.«认为权益可能受损»] },
    express .user .duty .provider [.«停止操作»] { required := [.«不同意任何条款»] },
    express .provider .effect .user [.«有理由相信已理解同意»] { required := [.«后续继续操作»] },
    express .minor .duty .provider [.«监护人陪同阅读确认»] { required := [.«未满十八岁»] }]

-- 组成 · 排除已接受条款时，用户不得使用会员服务
def paragraph_515 : Clause :=
  clause 515 "@515" "8e50936d1cf6a803" [
    express .user .ban .provider [.«使用会员服务»] { excluded := [.«已接受条款»] },
    express .user .effect .provider [.«视为接受遵守会员及相关规则»] { required := [.«使用会员服务»] },
    express .minor .duty .provider [.«监护人陪读并遵守»],
    express .minor .effect .provider [.«视为获认可»] { required := [.«未成年行权履责»] },
    express .parties .effect .provider [.«属夸克用户隐私及儿童协议不可分部分并纳入会员规范»],
    express .provider .priority .user [.«会员冲突»]
      { required := [.«与所列协议冲突»] }
      (takesPriority := ["本会员协议"]),
    express .provider .effect .user [.«会员规范规则发布即生效»],
    express .parties .effect .provider [.«索引仅辅助不影响解释»],
    express .user .advice .provider [.«细读正文»],
    express .user .permission .provider [.«咨询客服»]
      { required := [.«有协议疑问»] }]
    (needs := ["本会员协议", "夸克用户协议", "隐私权政策", "儿童规则", "服务规范规则"])

-- 签约 · 使用会员服务时，用户对应的效果为视为接受全部
def paragraph_1006 : Clause :=
  clause 1006 "@1006" "ac542aa55835c5c7" [
    express .user .effect .provider [.«视为接受全部»] { required := [.«使用会员服务»] },
    express .parties .effect .provider [.«涵盖升级更新»],
    express .provider .power .user [.«随时增删变更条款»],
    express .provider .duty .user [.«官网提示»] { required := [.«修改条款»] },
    express .user .duty .provider [.«阅读更新»],
    express .user .duty .provider [.«主动取消会员»] { required := [.«不同意更新»] },
    express .user .effect .provider [.«视为完全接受»]
      { alternatives := [.«登录», .«下载», .«查看», .«存储», .«其他使用»] }]

-- 内容 · 讲题视频限免折扣和答题不含一对一及连线答疑
def paragraph_1277 : Clause :=
  clause 1277 "@1277" "e46048a9096af091" [
    express .user .permission .provider [.«在学习应用内享会员权益»] { required := [.«已支付指定金额或受赠»] },
    express .provider .priority .user [.«具体权益»] (takesPriority := ["会员中心"]),
    express .provider .power .user [.«按市场变更取消增加会员权益»],
    express .provider .duty .user [.«更新展示»] { required := [.«权益调整»] },
    express .user .permission .provider [.«通过移动端查询最新权益»],
    express .provider .possibility .user [.«按等级期限类别等不同供给»],
    express .provider .priority .user [.«实际内容»]
      (takesPriority := ["相关服务页面及实际提供"])]
    (needs := ["会员中心", "相关服务页面及实际提供"])

-- 体系 · 成为学习会员时，用户对应的效果为学习与网盘会员独立且只获学习会员权限
def paragraph_1612 : Clause :=
  clause 1612 "@1612" "d9a04d4fac07c81f" [
    express .user .effect .provider [.«学习与网盘会员独立且只获学习会员权限»] { required := [.«成为学习会员»] }]

-- 开通 · 使用会员服务时，用户应获注册夸克账号合法使用权并开通学习
def paragraph_1687 : Clause :=
  clause 1687 "2(1)" "83cb9c76ad460f1d" [
    express .user .duty .provider [.«获注册夸克账号合法使用权并开通学习»] { required := [.«使用会员服务»] },
    express .user .effect .provider [.«成为会员按充值额度享权益»]
      { required := [.«合法夸克账号», .«已开学习», .«已充值或受赠»] }]

-- 事由 · 变更终止情形
def paragraph_1804 : Clause :=
  clause 1804 "2(2)" "acb2dae8ba821b8e" [] (reason := "变更终止情形")

-- 主动 · 关闭夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1831 : Clause :=
  clause 1831 "2(2).i" "41db569b3a205831" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«到期未续»] }] (sources := [1804])

-- 违约 · 平台因用户违约变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1867 : Clause :=
  clause 1867 "2(2).ii" "bdd90a2c7a067bd3" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«平台因用户违约变更终止»] }] (sources := [1804])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1897 : Clause :=
  clause 1897 "2(2).iii" "ad614d0e79a6a1fe" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1804])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1939 : Clause :=
  clause 1939 "2(2).iv" "1fb0badbbe51f770" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1804])

-- 扣款 · 会员费扣款成功时，平台应即时提供服务
def paragraph_1981 : Clause :=
  clause 1981 "2(3)" "b058d9971e9cf056" [
    express .provider .duty .user [.«即时提供服务»] { required := [.«会员费扣款成功»] },
    express .provider .effect .user [.«相关费用不退»] { required := [.«会员费扣款成功»] }]

-- 费用 · 平台可能修改收费标准方式
def paragraph_2059 : Clause :=
  clause 2059 "3(1)" "9b0d2752e78161a9" [
    express .provider .possibility .user [.«修改收费标准方式»],
    express .group .possibility .user [.«修改收费标准方式»] { required := [.«属关联公司»] },
    express .provider .duty .user [.«页面展示»] { required := [.«收费相关变更»] },
    express .user .duty .provider [.«事先了解费用和方式»] { required := [.«需要使用会员服务»] },
    express .user .permission .provider [.«依指引申请阅读续费协议后决定是否继续»]
      { required := [.«需要自动续费»] }]
    (needs := ["夸克学习会员服务协议", "夸克学习会员服务自动续费协议"])

-- 期限 · 平台对应的效果为周期按自选并付费期限
def paragraph_2310 : Clause :=
  clause 2310 "3(2)" "50ecc9330f5f27ab" [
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

-- 产权 · 平台对应的效果为拥有学习产品服务及相关知识产权
def paragraph_2684 : Clause :=
  clause 2684 "1(1)" "c9c845fb8468b30c" [
    express .provider .effect .user [.«拥有学习产品服务及相关知识产权»],
    express .user .ban .provider [.«删除所有权声明标签»],
    express .user .ban .provider [.«破坏破解技术保护措施»] (ways := [.direct, .assist])]

-- 变更 · 平台对应的效果为随时增删修改会员内容
def paragraph_2785 : Clause :=
  clause 2785 "1(2)" "507f42f120f70dbd" [
    express .provider .effect .user [.«随时增删修改会员内容»],
    express .provider .duty .user [.«页面提示»] { required := [.«会员内容变更»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受全部变更»] { required := [.«继续使用会员服务»] },
    express .user .permission .provider [.«直接联系客服»] { required := [.«有其他疑问»] }]

-- 调价 · 平台有权自主定价调整
def paragraph_2938 : Clause :=
  clause 2938 "1(3)" "1c55455af01255cb" [
    express .provider .power .user [.«自主定价调整»],
    express .provider .duty .user [.«平台公示»] { required := [.«调价»] },
    express .user .permission .provider [.«原服务到期停用»] { required := [.«不同意调价»] },
    express .user .effect .provider [.«视为接受调价»] { required := [.«调价公示后继续购买»] },
    express .user .permission .provider [.«直接联系客服»] { required := [.«有其他疑问»] }]

-- 单项 · 有独立单项或子服务规定时，平台适用顺序为期限规则
def paragraph_3088 : Clause :=
  clause 3088 "1(4)" "d9c6c63d7d62effa" [
    express .provider .priority .user [.«期限规则»]
      { required := [.«有独立单项或子服务规定»] }
      (takesPriority := ["单项或子服务的规定"])]
    (needs := ["单项或子服务的规定"])

-- 条件 · 用户应承担学习用户义务
def paragraph_3174 : Clause :=
  clause 3174 "@3174" "24a6ffc545e61bfa" [
    express .user .duty .provider [.«承担学习用户义务»],
    express .provider .effect .user [.«遵守守则活动通知问答等会员义务是持续供给条件»]]
    (needs := ["夸克学习会员服务协议", "守则活动使用规则和公告提示问答"])

-- 安全 · 平台可定期不定期检查验证身份联系短信邮箱改密等
def paragraph_3329 : Clause :=
  clause 3329 "@3329" "d931b7a3d84e72d2" [
    express .provider .permission .user [.«定期不定期检查验证身份联系短信邮箱改密等»],
    express .provider .power .user [.«合理怀疑异常或被盗并中止服务或进一步处理»]
      { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] }]

-- 许可 · 遵约守法时，用户可个人不可转让非排他使用会员服务
def paragraph_3494 : Clause :=
  clause 3494 "4(1)" "c5028b5999b267a5" [
    express .user .permission .provider [.«个人不可转让非排他使用会员服务»] { required := [.«遵约守法»] },
    express .user .ban .provider [.«超出私人非商业用途使用会员服务»]]

-- 来源 · 用户对应的效果为盗取滥用活动及非官方非授权等获得会员不受保护
def paragraph_3576 : Clause :=
  clause 3576 "4(2)" "b7f2cf7f5bdd42a4" [
    express .user .effect .provider [.«盗取滥用活动及非官方非授权等获得会员不受保护»],
    express .provider .power .user [.«取消或不供服务»] { required := [.«非正当途径获得会员»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非正当途径获得会员»] }]

-- 渠道 · 含会员激活码等
def paragraph_3718 : Clause :=
  clause 3718 "4(3)" "8d4e2a94010dd96f" [
    express .user .duty .provider [.«通过官方授权方式使用会员或参与活动»],
    express .user .effect .provider [.«不获保护»] { required := [.«非法取得会员或福利»] },
    express .provider .power .user [.«立即删除取消清零停服等»] { required := [.«发现非法取得会员或福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«非法取得会员或福利»] }]

-- 活动 · 参加会员活动时，用户应遵守规则合法不损主办方
def paragraph_3944 : Clause :=
  clause 3944 "4(4)" "53d6ce583fe188ec" [
    express .user .duty .provider [.«遵守规则合法不损主办方»] { required := [.«参加会员活动»] },
    express .user .effect .provider [.«不获保护»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .provider .power .user [.«采取相应措施»] { required := [.«利用漏洞错误滥用身份等取得福利»] },
    express .userOrThird .liability .provider [.«相关损失责任»] { required := [.«利用漏洞错误滥用身份等取得福利»] }]

-- 分离 · 用户不得在夸克外使用会员服务
def paragraph_4068 : Clause :=
  clause 4068 "4(5)" "0092bc308a44064d" [
    express .user .ban .provider [.«在夸克外使用会员服务»],
    express .user .effect .provider [.«非法分离不属会员服务»],
    express .provider .power .user [.«追责索赔»] { required := [.«分离侵权»] }]

-- 设备 · 已开通会员时，用户不得同一账号同时登录多个设备
def paragraph_4168 : Clause :=
  clause 4168 "4(6)" "0145373c70fb7592" [
    express .user .ban .provider [.«同一账号同时登录多个设备»] { required := [.«已开通会员»] },
    express .provider .power .user [.«自行判断决定中止或终止并保留进一步措施»]
      { required := [.«发现同号二十四小时内至少三设备登录使用»] } (reading := .atLeastThreeDevices),
    express .provider .power .user [.«自行判断决定中止或终止并保留进一步措施»]
      { required := [.«发现同号二十四小时内超过三设备登录使用»] } (reading := .moreThanThreeDevices),
    express .user .liability .provider [.«中止终止所致损失»] { required := [.«依本项中止终止»] }]

-- 成果 · 使用学习会员服务过程中产生知识产权时，平台对应的效果为享有全部商业性权利
def paragraph_4287 : Clause :=
  clause 4287 "4(7)" "698748a8a39e6ac4" [
    express .provider .effect .user [.«享有全部商业性权利»] { required := [.«使用学习会员服务过程中产生知识产权»] },
    express .group .effect .user [.«享有全部商业性权利»] { required := [.«属关联公司», .«使用学习会员服务过程中产生知识产权»] }]

-- 保护 · 用户不得危害或涉嫌危害未成年人
def paragraph_4371 : Clause :=
  clause 4371 "4(8)" "40a942694c80675b" [
    express .user .ban .provider [.«危害或涉嫌危害未成年人»]]

-- 保管 · 用户应保管账号密码
def paragraph_4408 : Clause :=
  clause 4408 "4(9)" "8c4caf0b646337ce" [
    express .user .duty .provider [.«保管账号密码»],
    express .user .ban .provider [.«倒卖转让出借出租出售分享给他人»],
    express .provider .power .user [.«视情暂封或永久查封»] { required := [.«将账号密码提供给他人»] },
    express .user .duty .provider [.«立即通知»] { required := [.«账号密码被未经授权使用»] },
    express .user .effect .provider [.«视为本人行为»]
      { required := [.«账号密码被未经授权使用»],
        excluded := [.«立即通知»] }]

-- 优惠 · 平台适用顺序为优惠
def paragraph_4533 : Clause :=
  clause 4533 "4(10)" "fe89e015f5bf1259" [
    express .provider .priority .user [.«优惠»] (takesPriority := ["学习平台实时信息"]),
    express .provider .power .user [.«自定优惠内容条件期限并调整终止»],
    express .provider .effect .user [.«不退款»] { required := [.«优惠课程购买成功»] }] (needs := ["学习平台实时信息"])

-- 违规 · 用户应遵法守约尊重各方权益
def paragraph_4681 : Clause :=
  clause 4681 "@4681" "2fbfd744242697dd" [
    express .user .duty .provider [.«遵法守约尊重各方权益»],
    express .provider .power .user [.«采取一项或多项措施»] { required := [.«发现违反使用规范»] }]

-- 信息 · 发现违反使用规范时，平台有权技术删除屏蔽断开信息
def paragraph_4810 : Clause :=
  clause 4810 "三(1)" "04fad4e57912f109" [
    express .provider .power .user [.«技术删除屏蔽断开信息»]
      { required := [.«发现违反使用规范»] }] (sources := [4681])

-- 服务 · 发现违反使用规范时，平台有权中止终止部分或全部服务
def paragraph_4836 : Clause :=
  clause 4836 "三(2)" "1159a70e3bace437" [
    express .provider .power .user [.«中止终止部分或全部服务»]
      { required := [.«发现违反使用规范»] }] (sources := [4681])

-- 时长 · 原文时常按时长理解
def paragraph_4862 : Clause :=
  clause 4862 "三(3)" "08ddcb122d84e388" [
    express .provider .power .user [.«扣除违约期间会员时长»]
      { required := [.«发现违反使用规范»] }] (sources := [4681])

-- 限制 · 发现违反使用规范时，平台有权限制上传下载播放分享存储等权益
def paragraph_4887 : Clause :=
  clause 4887 "三(4)" "9df6536473738177" [
    express .provider .power .user [.«限制上传下载播放分享存储等权益»]
      { required := [.«发现违反使用规范»] }] (sources := [4681])

-- 责任 · 依本节处理时，平台无须退还费用
def paragraph_4915 : Clause :=
  clause 4915 "三(5)" "248366b71051a45a" [
    express .provider .noDuty .user [.«退还费用»] { required := [.«依本节处理»] },
    express .provider .effect .user [.«未用费用作为违约金»] { required := [.«依本节处理»] },
    express .user .liability .provider [.«会员权益损失»] { required := [.«依本节处理»] },
    express .provider .power .user [.«追偿含律师诉讼费»]
      { required := [.«违约违法致公司或第三方损失»] }] (sources := [4681])

-- 产权 · 平台对应的效果为拥有学习产品和知识产权
def paragraph_5025 : Clause :=
  clause 5025 "1" "2ac164ea5dc21ef2" [
    express .provider .effect .user [.«拥有学习产品和知识产权»],
    express .user .ban .provider [.«删改版权商标及其他声明标识»]]

-- 限制 · 用户不得对夸克及学习反向工程反编译反汇编、尝试获取学习源码、发行出租传播翻译学习软件
def paragraph_5111 : Clause :=
  clause 5111 "2" "56b0e77575b2ded5" [
    express .user .ban .provider [.«对夸克及学习反向工程反编译反汇编», .«尝试获取学习源码», .«发行出租传播翻译学习软件»]]

-- 课程 · 平台对应的效果为享有课程完全知识产权
def paragraph_5185 : Clause :=
  clause 5185 "3" "6f757c2eaec6ac9e" [
    express .provider .effect .user [.«享有课程完全知识产权»],
    express .anyone .ban .provider [.«任意下载复制含录屏翻录改编课程等超范围使用»] { excluded := [.«公司事先书面许可»] },
    express .provider .power .user [.«视情暂封或永久查封并要求赔偿»] { required := [.«发现课程超范围使用»] }]

-- 监视 · 排除公司事先许可时，任何人不得经自动设备或手动程序监视复制学习页面内容
def paragraph_5318 : Clause :=
  clause 5318 "4" "dfe5806607c1ff85" [
    express .anyone .ban .provider [.«经自动设备或手动程序监视复制学习页面内容»] { excluded := [.«公司事先许可»] },
    express .provider .power .user [.«依法追责»] { required := [.«未许可程序监视复制»] }]

-- 义务 · 用户应遵法守约使用软件
def paragraph_5406 : Clause :=
  clause 5406 "5" "fc3ae5fbece7bf62" [
    express .user .duty .provider [.«遵法守约使用软件»]]

-- 信息 · 用户不得技术删改权利管理电子信息
def paragraph_5447 : Clause :=
  clause 5447 "5(1)" "4545bd3c468f3794" [
    express .user .ban .provider [.«技术删改权利管理电子信息»]] (sources := [5406])

-- 保护 · 用户不得故意避开破坏著作权技术措施
def paragraph_5482 : Clause :=
  clause 5482 "5(2)" "b4edc7c71007174c" [
    express .user .ban .provider [.«故意避开破坏著作权技术措施»]] (sources := [5406])

-- 干扰 · 用户不得违规增删改干扰他人手机信息系统致无法正常运行
def paragraph_5518 : Clause :=
  clause 5518 "5(3)" "ebddf7bf2998a3af" [
    express .user .ban .provider [.«违规增删改干扰他人手机信息系统致无法正常运行»]] (sources := [5406])

-- 广告 · 用户不得发布非法广告
def paragraph_5574 : Clause :=
  clause 5574 "6" "40e85ececfb0b72b" [
    express .user .ban .provider [.«发布非法广告»],
    express .provider .disclaimer .user [.«广告所致后果»],
    express .user .advice .provider [.«营造良好网络环境»],
    express .provider .power .user [.«终止服务追责»] { required := [.«发现违法»] }]

-- 会员 · 已开通会员时，用户可平台享受相应内容
def paragraph_5666 : Clause :=
  clause 5666 "7" "d251b0d50690925b" [
    express .user .permission .provider [.«平台享受相应内容»] { required := [.«已开通会员»] },
    express .user .ban .provider [.«复制下载上传修改编目翻译发行开发转让销售展示传播已购会员内容», .«合成嵌套链接会员内容», .«用会员内容片段作衍生创作贺卡屏保桌面教学研究商业开发推广», .«商业使用会员服务内容»],
    express .provider .power .user [.«取消会员资格»] { required := [.«违反会员内容限制»] },
    express .user .liability .provider [.«相关问题及损失»] { required := [.«违反会员内容限制»] },
    express .provider .disclaimer .user [.«相应责任»] { required := [.«违反会员内容限制»] }]

-- 虚拟 · 用户对应的效果为不能退费中转套餐兑换现金
def paragraph_5945 : Clause :=
  clause 5945 "1@5945" "5d2d4e19bb3ead69" [
    express .user .effect .provider [.«不能退费中转套餐兑换现金»],
    express .user .ban .provider [.«商业买卖置换抵押等»],
    express .user .effect .provider [.«非官方公布渠道获得服务不受保护»],
    express .provider .power .user [.«中止或终止服务»] { required := [.«非官方公布渠道获得服务»] },
    express .user .permission .provider [.«联系客服»] { required := [.«特殊问题»] }]

-- 期间 · 平台对应的效果为故障维修升级第三方侵权处理等合理时间计期不补偿
def paragraph_6090 : Clause :=
  clause 6090 "2@6090" "12996dd2b930de9d" [
    express .provider .effect .user [.«故障维修升级第三方侵权处理等合理时间计期不补偿»]]

-- 差异 · 指定渠道开通时，用户可能版本设备系统及第三方致实际服务差别
def paragraph_6168 : Clause :=
  clause 6168 "3@6168" "7cc2e8cc6bc0cb17" [
    express .user .possibility .provider [.«版本设备系统及第三方致实际服务差别»] { required := [.«指定渠道开通»] },
    express .user .effect .provider [.«不追究公司相关责任»] { required := [.«差异致不便»] }]

-- 途径 · 限制为己或他人开通
def paragraph_6273 : Clause :=
  clause 6273 "4@6273" "e859ee69702f0722" [] (reason := "限制为己或他人开通")

-- 获利 · 用户不得为自己或他人因经营营利等非个人目的开通
def paragraph_6299 : Clause :=
  clause 6299 "4(1)@6299" "0964c88ad15a386f" [
    express .user .ban .provider [.«为自己或他人因经营营利等非个人目的开通»]] (sources := [6273])

-- 程序 · 用户不得以机器人爬虫刷屏等程序为己或他人开通
def paragraph_6330 : Clause :=
  clause 6330 "4(2)@6330" "8e356545767080c2" [
    express .user .ban .provider [.«以机器人爬虫刷屏等程序为己或他人开通»]] (sources := [6273])

-- 诚信 · 用户不得不当或违背诚信为己或他人开通
def paragraph_6380 : Clause :=
  clause 6380 "4(3)@6380" "c393d2d107a1f8b0" [
    express .user .ban .provider [.«不当或违背诚信为己或他人开通»]] (sources := [6273])

-- 方式 · 用户不得非指定方式为己或他人开通
def paragraph_6418 : Clause :=
  clause 6418 "4(4)@6418" "75865c39e75891da" [
    express .user .ban .provider [.«非指定方式为己或他人开通»]] (sources := [6273])

-- 侵权 · 用户不得侵害权益为己或他人开通
def paragraph_6446 : Clause :=
  clause 6446 "4(5)@6446" "e2a2b5de6187ecb1" [
    express .user .ban .provider [.«侵害权益为己或他人开通»]] (sources := [6273])

-- 其他 · 用户不得其他违法违规违策方式为己或他人开通
def paragraph_6480 : Clause :=
  clause 6480 "4(6)@6480" "56227cf8243045b0" [
    express .user .ban .provider [.«其他违法违规违策方式为己或他人开通»]] (sources := [6273])

-- 外因 · 排除法规另定时，用户承担的责任为非夸克学习原因致人身财务损失
def paragraph_6520 : Clause :=
  clause 6520 "5@6520" "4f61ed0725e13cfb" [
    express .user .liability .provider [.«非夸克学习原因致人身财务损失»] { excluded := [.«法规另定»] }]

-- 泄露 · 用户承担的责任为告知他人密码或共享账号所致泄露等损失
def paragraph_6611 : Clause :=
  clause 6611 "6@6611" "c5b528f7eedd9036" [
    express .user .liability .provider [.«告知他人密码或共享账号所致泄露等损失»]]

-- 后续 · 变更或终止后的处理
def paragraph_6662 : Clause :=
  clause 6662 "7@6662" "922e7fd8cbe8638e" [] (reason := "变更或终止后的处理")

-- 提醒 · 会员变更或终止时，平台可确保收到提示通知
def paragraph_6677 : Clause :=
  clause 6677 "7(1)" "34e86e5ebcbbdd9b" [
    express .provider .permission .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .provider .noDuty .user [.«确保收到提示通知»] { required := [.«会员变更或终止»] },
    express .user .permission .provider [.«在线客服咨询»]
      { required := [.«无法登录或享受服务»] }] (sources := [6662])

-- 停服 · 会员中止或终止，排除法定责任时，平台声明免于承担对用户及第三方责任
def paragraph_6743 : Clause :=
  clause 6743 "7(2)" "aa3dbb206927fbea" [
    express .provider .disclaimer .user [.«对用户及第三方责任»]
      { required := [.«会员中止或终止»],
        excluded := [.«法定责任»] }] (sources := [6662])

-- 不退 · 会员变更或终止时，平台对应的效果为已收费用不退
def paragraph_6788 : Clause :=
  clause 6788 "7(3)" "52623f67dcb95054" [
    express .provider .effect .user [.«已收费用不退»] { required := [.«会员变更或终止»] }] (sources := [6662])

-- 交易 · 会员变更或终止且在途交易时，平台应合理判断继续或终止交易
def paragraph_6803 : Clause :=
  clause 6803 "7(4)" "0ce4f1996f123472" [
    express .provider .duty .user [.«合理判断继续或终止交易»] { required := [.«会员变更或终止», .«在途交易»] },
    express .provider .power .user [.«决定是否退费或扣费用为违约金»]
      { required := [.«会员变更或终止», .«在途交易»] }] (sources := [6662])

-- 上限 · 公司原因导致不正常中断或不可用时，平台对应的效果为赔偿最高为实际收取的相关服务费总额
def paragraph_6870 : Clause :=
  clause 6870 "7(5)" "91165416ccd1a286" [
    express .provider .effect .user [.«赔偿最高为实际收取的相关服务费总额»]
      { required := [.«公司原因导致不正常中断或不可用»] }] (sources := [6662])

-- 个人 · 平台应仅为优质个性服务并按合法正当必要原则收用
def paragraph_6959 : Clause :=
  clause 6959 "8" "2ad05232df21ae29" [
    express .provider .duty .user [.«仅为优质个性服务并按合法正当必要原则收用»],
    express .provider .effort .user [.«保障安全»]] (needs := ["夸克隐私权政策"])

-- 送达 · 平台可公告邮件短信等有效方式通知
def paragraph_7092 : Clause :=
  clause 7092 "1@7092" "851396eb69f908b5" [
    express .provider .permission .user [.«公告邮件短信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_7162 : Clause :=
  clause 7162 "2@7162" "d104846d284924f3" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-learningmembership-cn-8bf8a5a4687be654"
  operator := "夸克公司及其合作单位"
  clauses := [
    paragraph_53, paragraph_208, paragraph_515, paragraph_1006,
    paragraph_1277, paragraph_1612, paragraph_1687, paragraph_1804,
    paragraph_1831, paragraph_1867, paragraph_1897, paragraph_1939,
    paragraph_1981, paragraph_2059, paragraph_2310, paragraph_2684,
    paragraph_2785, paragraph_2938, paragraph_3088, paragraph_3174,
    paragraph_3329, paragraph_3494, paragraph_3576, paragraph_3718,
    paragraph_3944, paragraph_4068, paragraph_4168, paragraph_4287,
    paragraph_4371, paragraph_4408, paragraph_4533, paragraph_4681,
    paragraph_4810, paragraph_4836, paragraph_4862, paragraph_4887,
    paragraph_4915, paragraph_5025, paragraph_5111, paragraph_5185,
    paragraph_5318, paragraph_5406, paragraph_5447, paragraph_5482,
    paragraph_5518, paragraph_5574, paragraph_5666, paragraph_5945,
    paragraph_6090, paragraph_6168, paragraph_6273, paragraph_6299,
    paragraph_6330, paragraph_6380, paragraph_6418, paragraph_6446,
    paragraph_6480, paragraph_6520, paragraph_6611, paragraph_6662,
    paragraph_6677, paragraph_6743, paragraph_6788, paragraph_6803,
    paragraph_6870, paragraph_6959, paragraph_7092, paragraph_7162]

end Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4
