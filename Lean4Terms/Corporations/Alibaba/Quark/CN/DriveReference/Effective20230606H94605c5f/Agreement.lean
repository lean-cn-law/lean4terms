import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.DriveReference.Effective20230606H94605c5f

open Lean4Terms.Agreements

-- 欢迎 · 使用夸克
def paragraph_61 : Clause :=
  clause 61 "@61" "3af9396d5fdd1e41" [] (reason := "使用夸克")

-- 审阅 · 用户应使用前认真阅读理解尤免责限制和争议法律
def paragraph_77 : Clause :=
  clause 77 "@77" "d34f622ed87f287b" [
    express .user .duty .provider [.«使用前认真阅读理解尤免责限制和争议法律»],
    express .minor .duty .provider [.«监护人陪同阅读»] { required := [.«未满十八岁»] },
    express .provider .possibility .user [.«加粗下划线等提示重大权益条款»]]

-- 接受 · 下载或安装或使用或注册或登录或使用相关服务时，用户对应的效果为视为已读懂并接受全部条款成为用户
def paragraph_205 : Clause :=
  clause 205 "@205" "39aa054232df1108" [
    express .user .effect .provider [.«视为已读懂并接受全部条款成为用户»]
      { alternatives := [.«下载», .«安装», .«使用», .«注册», .«登录», .«使用相关服务»] },
    express .provider .possibility .user [.«不定期更新»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受最新约束»] { required := [.«继续使用或操作»] }]

-- 形态 · 移动端和网站
def paragraph_355 : Clause :=
  clause 355 "1.1" "fc79b219b75d5724" [] (reason := "移动端和网站")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_377 : Clause :=
  clause 377 "1.2" "4a9828ec9dd46921" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 相关主体对应的效果为按集团最新上市年报披露含优视科技中国等
def paragraph_419 : Clause :=
  clause 419 "1.3" "fc1f8418dd13c1f0" [
    express .group .effect .provider [.«按集团最新上市年报披露含优视科技中国等»]] (needs := ["阿里巴巴集团最新上市年报"])

-- 生效 · 双方对应的效果为确认接受与使用孰先生效
def paragraph_518 : Clause :=
  clause 518 "2.1" "ebf1b06c6c84e326" [
    express .parties .effect .provider [.«确认接受与使用孰先生效»]]

-- 组成 · 双方对应的效果为隐私儿童网盘会员学习实验室及新增规则并入
def paragraph_572 : Clause :=
  clause 572 "2.2" "23ee61e8f2f547de" [
    express .parties .effect .provider [.«隐私儿童网盘会员学习实验室及新增规则并入»],
    express .user .effect .provider [.«视为同意遵守相应规则»]
      { required := [.«使用相应服务»] }]
    (needs := ["隐私权政策", "儿童规则", "网盘会员协议", "夸克学习服务协议", "夸克实验室使用须知", "新增协议及规则"])

-- 新增 · 排除另有明示时，双方对应的效果为新功能产品服务适用本协议
def paragraph_694 : Clause :=
  clause 694 "2.3" "e629706d339d711b" [
    express .parties .effect .provider [.«新功能产品服务适用本协议»] { excluded := [.«另有明示»] }]

-- 版本 · 平台可能开发各端版本
def paragraph_744 : Clause :=
  clause 744 "3.1" "4db34ceeb70e7fe8" [
    express .provider .possibility .user [.«开发各端版本»],
    express .user .duty .provider [.«按需选合适版本安装»],
    express .provider .disclaimer .user [.«正常使用保证和损失责任»] { required := [.«非授权第三方获取软件或同名程序»] }]

-- 三类 · 平台对应的效果为提供基础增值和第三方服务
def paragraph_860 : Clause :=
  clause 860 "3.2" "a16a4ccd5f63188f" [
    express .provider .effect .user [.«提供基础增值和第三方服务»]]

-- 基础 · 平台对应的效果为包含多模态搜索发布存储客服安全等、按输入自动生成搜索结果
def paragraph_886 : Clause :=
  clause 886 "3.2(1)" "e1c10f207483ad4a" [
    express .provider .effect .user [.«包含多模态搜索发布存储客服安全等», .«按输入自动生成搜索结果»],
    express .provider .disclaimer .user [.«第三方结果内容承诺及责任»]] (sources := [860])

-- 增值 · 小说网盘小游戏小程序运营活动教育和AI作文健康助手喵拍元知等
def paragraph_1055 : Clause :=
  clause 1055 "3.2(2)" "5d9f988a97777bdd" [] (sources := [860]) (reason := "小说网盘小游戏小程序运营活动教育和AI作文健康助手喵拍元知等")

-- 三方 · SDK支付智能小程序等服务另列
def paragraph_1133 : Clause :=
  clause 1133 "3.2(3)" "a6d764f9a48e13b5" [] (sources := [860]) (reason := "SDK支付智能小程序等服务另列")

-- 更新 · 平台可能更新或改变限制功能
def paragraph_1209 : Clause :=
  clause 1209 "3.3" "d2a0f57a029c9db5" [
    express .provider .possibility .user [.«更新或改变限制功能»],
    express .user .permission .provider [.«手动设置许可更新»]]

-- 设备 · 使用各项功能时，用户应联网并负担流量费
def paragraph_1302 : Clause :=
  clause 1302 "3.4" "db9f7649fd5b4117" [
    express .user .duty .provider [.«联网并负担流量费»] { required := [.«使用各项功能»] }]

-- 收费 · 平台对应的效果为提供免费和收费服务
def paragraph_1345 : Clause :=
  clause 1345 "3.5" "cac2543f4ea8ddb4" [
    express .provider .effect .user [.«提供免费和收费服务»],
    express .provider .duty .user [.«明示取得同意»] { required := [.«提供收费服务»] },
    express .provider .priority .user [.«付费权益»] (takesPriority := ["相应收费产品规则"]),
    express .user .effect .provider [.«视为同意收费规则»]
      { required := [.«付费接受服务»] }]
    (needs := ["相应收费产品规则"])

-- 许可 · 用户可个人不可转让非排他使用软件
def paragraph_1430 : Clause :=
  clause 1430 "3.6" "d972f3899267dde4" [
    express .user .permission .provider [.«个人不可转让非排他使用软件»],
    express .user .effect .provider [.«本授权不涵盖商业销售复制分发等可能损权行为»],
    express .provider .effect .user [.«保留未明示授予权利»]]

-- 用途 · 排除双方另有约定时，用户不得超出个人非商业使用
def paragraph_1530 : Clause :=
  clause 1530 "3.7" "b00c5caf38a3efdb" [
    express .user .ban .provider [.«超出个人非商业使用»] { excluded := [.«双方另有约定»] }]

-- 登录 · 用户可手机或第三方账号登录
def paragraph_1568 : Clause :=
  clause 1568 "4.1" "ed4c0f839bc96108" [
    express .user .permission .provider [.«手机或第三方账号登录»],
    express .user .duty .provider [.«同时遵守第三方实名规定»] { required := [.«第三方账号登录»] },
    express .user .duty .provider [.«先提供手机号验身»] { required := [.«使用依法需实名的特定服务»] }]

-- 保管 · 用户应保管账号密码
def paragraph_1722 : Clause :=
  clause 1722 "4.2" "257feb6beff23af1" [
    express .user .duty .provider [.«保管账号密码»],
    express .user .liability .provider [.«账号下全部行为法律责任»]]

-- 注册 · 平台对应的效果为账号所有权归公司
def paragraph_1761 : Clause :=
  clause 1761 "4.3" "222e361b9311f5a4" [
    express .provider .effect .user [.«账号所有权归公司»],
    express .user .effect .provider [.«取得账号成为用户»]
      { required := [.«按指引填资料», .«已读同意协议», .«完成全部注册程序»] },
    express .user .duty .provider [.«注册信息内容形式合法»] { required := [.«已注册»] },
    express .provider .power .user [.«不通知限改暂停注销或收回等»]
      { alternatives := [.«发现虚假骗注», .«发现注册信息违法不良»] }]

-- 找回 · 用户应妥善保管账号
def paragraph_1942 : Clause :=
  clause 1942 "4.4" "97148ae7362f3518" [
    express .user .duty .provider [.«妥善保管账号»],
    express .provider .power .user [.«拒绝找回并视情况冻结封号»] { alternatives := [.«转让买卖出借致纠纷», .«无法判断归属»] }]

-- 编辑 · 一般情况时，用户可按产品规则浏览修改自交信息
def paragraph_2023 : Clause :=
  clause 2023 "4.5" "3d26eb28ba033703" [
    express .user .permission .provider [.«按产品规则浏览修改自交信息»] { required := [.«一般情况»] },
    express .user .possibility .provider [.«不能修改初始及验证资料»] { required := [.«安全身份识别需要»] }]

-- 闲置 · 未用账号或未以其他方式登录，按任一未发生和两种途径均未发生两读，对理财产品的协助不排除清理
def paragraph_2108 : Clause :=
  clause 2108 "4.6" "66fdf6712c9beebf" [
    express .provider .power .user [.«注销闲置账号»]
      { alternatives := [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录»] } (reading := .anyIdle),
    express .provider .power .user [.«注销闲置账号»]
      { required := [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录»] } (reading := .neitherActive),
    express .user .effect .provider [.«不能凭原登录名登录使用»] { required := [.«闲置账号已注销»] },
    express .provider .duty .user [.«合理范围协助处理»] { alternatives := [.«关联理财产品», .«待处理交易», .«账号有余额»] },
    express .user .duty .provider [.«按提示处理»] { alternatives := [.«关联理财产品», .«待处理交易», .«账号有余额»] }]

-- 隐私 · 平台应合理保护个人隐私
def paragraph_2271 : Clause :=
  clause 2271 "5.1" "7171d907c4e46fc2" [
    express .provider .duty .user [.«合理保护个人隐私»],
    express .provider .ban .user [.«向第三方提供个人隐私»]
      { excluded := [.«用户同意», .«法规另定»] }]
    (needs := ["基本功能隐私政策@AKD"])

-- 敏感 · 用户应核对是否含他人人格个人信息知识产权商业秘密等敏感内容
def paragraph_2372 : Clause :=
  clause 2372 "5.2" "2d42861dc7ae9abc" [
    express .user .duty .provider [.«核对是否含他人人格个人信息知识产权商业秘密等敏感内容»] (ways := [.upload, .input, .publish]),
    express .user .duty .provider [.«获权利人授权且授权平台为服务处理»]
      { required := [.«包含他人敏感内容»] } (ways := [.upload, .input, .publish])]

-- 禁止 · 覆盖发布传播和从事所列行为
def paragraph_2501 : Clause :=
  clause 2501 "@2501" "4e9c0ec8537e3a6f" [] (reason := "覆盖发布传播和从事所列行为")

-- 原则 · 用户不得反宪法原则信息
def paragraph_2530 : Clause :=
  clause 2530 "6.1(1)" "e669c04afcd20959" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_2548 : Clause :=
  clause 2548 "6.1(2)" "9117cc5329f43cd1" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 荣誉 · 用户不得损害国家荣誉和利益
def paragraph_2581 : Clause :=
  clause 2581 "6.1(3)" "93175e18ad486cec" [
    express .user .ban .provider [.«损害国家荣誉和利益»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结
def paragraph_2596 : Clause :=
  clause 2596 "6.1(4)" "b063559dcf9e4027" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教和封建迷信
def paragraph_2620 : Clause :=
  clause 2620 "6.1(5)" "519d21c415a4c03f" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教和封建迷信»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 谣言 · 用户不得散布谣言扰乱社会秩序稳定
def paragraph_2644 : Clause :=
  clause 2644 "6.1(6)" "1646449820cefdba" [
    express .user .ban .provider [.«散布谣言扰乱社会秩序稳定»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 暴力 · 用户不得散布淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_2668 : Clause :=
  clause 2668 "6.1(7)" "b10ae5fa2117d31e" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 侵权 · 用户不得侮辱诽谤侵害他人合法权益
def paragraph_2699 : Clause :=
  clause 2699 "6.1(8)" "8bf1b4edf29e856e" [
    express .user .ban .provider [.«侮辱诽谤侵害他人合法权益»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 其他 · 用户不得其他法律行政法规条例禁发内容
def paragraph_2722 : Clause :=
  clause 2722 "6.1(9)" "c2526cd893974802" [
    express .user .ban .provider [.«其他法律行政法规条例禁发内容»] (ways := [.publish, .distribute, .direct])] (sources := [2501])

-- 审查 · 用户应遵守法规制度国益秩序权益真实道德底线并审慎审查
def paragraph_2745 : Clause :=
  clause 2745 "@2745" "e3d86f68ac8135a2" [
    express .user .duty .provider [.«遵守法规制度国益秩序权益真实道德底线并审慎审查»] (ways := [.upload, .publish]),
    express .user .ban .provider [.«违法虚假有害侵权或可能损及国安公共利益内容»] (ways := [.upload, .publish])]

-- 处置 · 上传发布违法违约内容时，平台有权自行判断不预告停止生成传输屏蔽删除暂停许可警示优化训练限服停服等
def paragraph_2894 : Clause :=
  clause 2894 "@2894" "5a0569d19dfea754" [
    express .provider .power .user [.«自行判断不预告停止生成传输屏蔽删除暂停许可警示优化训练限服停服等»]
      { required := [.«上传发布违法违约内容»] },
    express .provider .duty .authority [.«按要求协助调查»] { required := [.«上传发布违法内容»] },
    express .provider .power .user [.«保存上报等必要措施»] { required := [.«上传发布违法内容»] },
    express .user .liability .provider [.«全部损失和责任»] { required := [.«上传发布违规被处置»] }]

-- 限制 · 使用夸克时禁止行为
def paragraph_3100 : Clause :=
  clause 3100 "@3100" "519eddaa93e576ae" [] (reason := "使用夸克时禁止行为")

-- 源码 · 用户不得反向工程反汇编反编译或尝试取得源码
def paragraph_3117 : Clause :=
  clause 3117 "6.2(1)" "2bd56b948a429bdd" [
    express .user .ban .provider [.«反向工程反汇编反编译或尝试取得源码»]] (sources := [3100])

-- 作品 · 用户不得使用租借复制修改链接转载汇编发表出版镜像等公司知识产权内容
def paragraph_3159 : Clause :=
  clause 3159 "6.2(2)" "a52161a00635a664" [
    express .user .ban .provider [.«使用租借复制修改链接转载汇编发表出版镜像等公司知识产权内容»]] (sources := [3100])

-- 工具 · 用户不得以非平台开发授权工具登录使用或制作发布传播工具
def paragraph_3217 : Clause :=
  clause 3217 "6.2(3)" "a15922898e91155f" [
    express .user .ban .provider [.«以非平台开发授权工具登录使用或制作发布传播工具»]] (sources := [3100])

-- 妨碍 · 用户不得干涉破坏企图或故传恶意程序病毒等干扰网络安全
def paragraph_3269 : Clause :=
  clause 3269 "6.2(4)" "f2112f2dbe4fc1cb" [
    express .user .ban .provider [.«干涉破坏企图或故传恶意程序病毒等干扰网络安全»]] (sources := [3100])

-- 版权 · 用户不得删除版权信息
def paragraph_3329 : Clause :=
  clause 3329 "6.2(5)" "e45d59622fe8aa44" [
    express .user .ban .provider [.«删除版权信息»]] (sources := [3100])

-- 责任 · 用户不得其他违法违规违策或影响正常运行行为
def paragraph_3348 : Clause :=
  clause 3348 "6.2(6)" "7c65e16d6c7a3503" [
    express .user .ban .provider [.«其他违法违规违策或影响正常运行行为»],
    express .user .liability .provider [.«使用服务行为法律责任含赔偿受害者»],
    express .user .duty .provider [.«赔全部损失»]
      { required := [.«夸克先担用户所致行政处罚或侵权赔偿责任»] }] (sources := [3100])

-- 三方 · 平台可能嵌入第三方入口
def paragraph_3504 : Clause :=
  clause 3504 "7.1" "6ad609e0b4317fb7" [
    express .provider .possibility .user [.«嵌入第三方入口»],
    express .user .duty .provider [.«遵守第三方服务规则»]
      { required := [.«使用第三方产品服务»] }]
    (needs := ["第三方规则"])

-- 担保 · 平台声明免于承担第三方产品服务安全准确有效及时性保证、第三方产品服务使用争议和损害责任
def paragraph_3566 : Clause :=
  clause 3566 "7.2" "a8632b93cb17789c" [
    express .provider .disclaimer .user [.«第三方产品服务安全准确有效及时性保证», .«第三方产品服务使用争议和损害责任»]]

-- 权属 · 排除依法归相关权利人时，平台对应的效果为依法或获许可享有夸克知识产权
def paragraph_3662 : Clause :=
  clause 3662 "8.1" "732ed9430e83f779" [
    express .provider .effect .user [.«依法或获许可享有夸克知识产权»] { excluded := [.«依法归相关权利人»] }]

-- 限制 · 排除夸克或相关权利人书面许可时，用户不得侵犯上述知识产权
def paragraph_3739 : Clause :=
  clause 3739 "8.2" "51d41d711500ac86" [
    express .user .ban .provider [.«侵犯上述知识产权»]
      { excluded := [.«夸克或相关权利人书面许可»] } (ways := [.direct, .allow])] (sources := [3662])

-- 下载 · 用户对应的效果为下载使用不表示获平台知识产权许可
def paragraph_3787 : Clause :=
  clause 3787 "8.3" "59dca93165392ea5" [
    express .user .effect .provider [.«下载使用不表示获平台知识产权许可»],
    express .user .ban .provider [.«实施侵权»] { excluded := [.«书面许可»] }]

-- 归属 · 使用人工智能类服务且遵约守法时，用户对应的效果为输入输出权益归用户或依法享权人
def paragraph_3852 : Clause :=
  clause 3852 "8.4" "a3cfa64f95e60882" [
    express .user .effect .provider [.«输入输出权益归用户或依法享权人»] { required := [.«使用人工智能类服务», .«遵约守法»] },
    express .user .duty .provider [.«对内容合法合规负责»] { required := [.«使用人工智能类服务»] }]

-- 优化 · 提供改进AI服务且充分保障个人权益时，平台可处理输入含反馈用于优化训练模型
def paragraph_3963 : Clause :=
  clause 3963 "8.4@3963" "8fcf82a122138685" [
    express .provider .permission .user [.«处理输入含反馈用于优化训练模型»]
      { required := [.«提供改进AI服务», .«充分保障个人权益»] },
    express .provider .permission .user [.«存储使用输出和使用记录»] { required := [.«为实现AI服务»] }]

-- 相同 · 平台可能他人得到相同或类似结果
def paragraph_4090 : Clause :=
  clause 4090 "8.4@4090" "c03336f71ccb300a" [
    express .provider .possibility .user [.«他人得到相同或类似结果»],
    express .user .effect .provider [.«对他人输入对应的输出无权»] { required := [.«他人输入对应输出»] }]

-- 编辑 · 使用扫描王生成式图片处理时，用户应保证不违法侵权不良涉政治暴力色情及有害虚假信息、确保模型不作非法用途
def paragraph_4201 : Clause :=
  clause 4201 "8.4@4201" "ae502c68bce86f7b" [
    express .user .duty .provider [.«保证不违法侵权不良涉政治暴力色情及有害虚假信息», .«确保模型不作非法用途»]
      { required := [.«使用扫描王生成式图片处理»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .user .liability .provider [.«不当使用致纠纷的依法责任»] { required := [.«不当使用扫描AI致纠纷»] }]

-- 公开 · 公开上传发布作品，排除网盘等私密空间资源或法规另定或双方另有约定时，用户对应的效果为有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用
def paragraph_4415 : Clause :=
  clause 4415 "8.5" "7e111c25eb6560ba" [
    express .user .effect .provider [.«有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用»]
      { required := [.«公开上传发布作品»],
        excluded := [.«网盘等私密空间资源», .«法规另定», .«双方另有约定»] }]

-- 监护 · 未成年人应与监护人细读协议并在指导下使用或提供信息
def paragraph_4536 : Clause :=
  clause 4536 "9.1" "85a098202919e838" [
    express .minor .duty .provider [.«与监护人细读协议并在指导下使用或提供信息»],
    express .provider .power .user [.«认为未成年人获监护许可注册»] { required := [.«未成年人注册»] }]

-- 提示 · 未成年人或监护人使用时，平台被建议提高安全和自护意识
def paragraph_4644 : Clause :=
  clause 4644 "9.2" "0e76f1ae941dfaae" [
    express .provider .advice .user [.«提高安全和自护意识»] { required := [.«未成年人或监护人使用»] }]

-- 模式 · 未成年人被建议分清网实避免沉迷
def paragraph_4709 : Clause :=
  clause 4709 "9.2(1)" "2eb75e4898292e9f" [
    express .minor .advice .provider [.«分清网实避免沉迷»],
    express .guardian .duty .provider [.«为未成年人开启青少年模式»]] (sources := [4644])

-- 文明 · 未成年人应在指导下正确用网并遵守青少年网络文明公约
def paragraph_4787 : Clause :=
  clause 4787 "9.2(2)" "da57e8ff9946e078" [
    express .minor .duty .provider [.«在指导下正确用网并遵守青少年网络文明公约»]] (sources := [4644])
    (needs := ["全国青少年网络文明公约"])

-- 充值 · 监护人被建议保管好支付账户防擅自充值
def paragraph_4834 : Clause :=
  clause 4834 "9.2(3)" "b55e03d2345b16fa" [
    express .guardian .advice .provider [.«保管好支付账户防擅自充值»]] (sources := [4644])

-- 交友 · 未成年人应谨慎交友避免私会陌生人
def paragraph_4922 : Clause :=
  clause 4922 "9.2(4)" "1ff0c5a4ac9688ac" [
    express .minor .duty .provider [.«谨慎交友避免私会陌生人»]] (sources := [4644])

-- 引导 · 监护人应关心沟通指导安全上网
def paragraph_4971 : Clause :=
  clause 4971 "9.2(5)" "1101e551d54026f5" [
    express .guardian .duty .provider [.«关心沟通指导安全上网»],
    express .external .duty .provider [.«学校加强引导»] { required := [.«学校»] }] (sources := [4644])

-- 投诉 · 平台对应的效果为关于夸克隐私设置有未保投诉入口
def paragraph_5043 : Clause :=
  clause 5043 "9.3" "ff9af9af67f123d2" [
    express .provider .effect .user [.«关于夸克隐私设置有未保投诉入口»],
    express .minor .duty .provider [.«按指示联系»] { required := [.«发现侵犯未成年信息»] },
    express .guardian .duty .provider [.«按指示联系»] { required := [.«发现侵犯未成年信息»] },
    express .user .effect .provider [.«参照未成年人使用约定»] { required := [.«成人不具完全民事行为能力»] }]

-- 违规 · 可能违法违约时，平台有权依合理判断制止处罚
def paragraph_5174 : Clause :=
  clause 5174 "10.1" "fb18e21319514ef3" [
    express .provider .power .user [.«依合理判断制止处罚»] { required := [.«可能违法违约»] },
    express .provider .duty .authority [.«依法保存信息报告»] { required := [.«存在违法行为»] }]

-- 他人 · 违反本协议或相关服务条款，致第三方损失或导致投诉索赔维权时，用户承担的责任为相应责任
def paragraph_5246 : Clause :=
  clause 5246 "10.2" "8efd55e2a6ed3e1e" [
    express .user .liability .provider [.«相应责任»]
      { required := [.«违反本协议或相关服务条款»],
        alternatives := [.«致第三方损失», .«导致投诉索赔维权»] }]

-- 赔偿 · 不当行为致夸克被投诉索赔或行政处罚时，用户应赔全部损失
def paragraph_5307 : Clause :=
  clause 5307 "10.3" "6fa3b7685a98c25e" [
    express .user .duty .provider [.«赔全部损失»] { required := [.«不当行为致夸克被投诉索赔或行政处罚»] }]

-- 尽力 · 平台尽力尽力保障安全有效准确可靠
def paragraph_5368 : Clause :=
  clause 5368 "11.1" "7ff307aa377c7742" [
    express .provider .effort .user [.«尽力保障安全有效准确可靠»]]

-- 需求 · 平台可能无法满足需求
def paragraph_5443 : Clause :=
  clause 5443 "11.1(1)" "2a97bbc6cf92e783" [
    express .provider .possibility .user [.«无法满足需求»]] (sources := [5368])

-- 中断 · 平台可能网络干扰攻击故障中断及不可抗力
def paragraph_5461 : Clause :=
  clause 5461 "11.1(2)" "877400a5b0ab5fa2" [
    express .provider .possibility .user [.«网络干扰攻击故障中断及不可抗力»]] (sources := [5368])

-- 减损 · 不可抗力含无法控制原因中断时，平台尽力尽力减少损失
def paragraph_5519 : Clause :=
  clause 5519 "11.2" "673cf1052c0fbbdd" [
    express .provider .effort .user [.«尽力减少损失»] { required := [.«不可抗力含无法控制原因中断»] }]

-- 链接 · 平台对应的效果为算法自动推送曾访问链接
def paragraph_5592 : Clause :=
  clause 5592 "11.3" "8f125d8c8b4f327a" [
    express .provider .effect .user [.«算法自动推送曾访问链接»],
    express .user .advice .provider [.«审慎访问»],
    express .provider .disclaimer .user [.«链接有效安全合法保证»]]

-- 变更 · 平台有权随时任何原因变更服务或增删功能
def paragraph_5680 : Clause :=
  clause 5680 "11.4" "7f13d097be94c207" [
    express .provider .power .user [.«随时任何原因变更服务或增删功能»],
    express .provider .duty .user [.«合理提醒»] { required := [.«付费服务变动»] },
    express .provider .noDuty .user [.«通知»] { required := [.«免费服务变动»] },
    express .user .effect .provider [.«服务使用权立即终止»] { required := [.«服务取消»] }]

-- 维护 · 平台可能维护更新检修
def paragraph_5772 : Clause :=
  clause 5772 "11.5" "946c16be232d4cc0" [
    express .provider .possibility .user [.«维护更新检修»],
    express .provider .disclaimer .user [.«短期不能使用责任»] { required := [.«维护等致付费服务短期不可用»] },
    express .provider .effort .user [.«提前页面通告»] { required := [.«维护等致付费服务短期不可用»] }]

-- 现状 · 平台对应的效果为依现有技术条件按现状提供
def paragraph_5866 : Clause :=
  clause 5866 "11.6" "69f537f2857b1d4d" [
    express .provider .effect .user [.«依现有技术条件按现状提供»],
    express .provider .effort .user [.«保障连贯安全»],
    express .provider .disclaimer .user [.«法律允许范围内风险责任»] { required := [.«法律技术外力等风险致中断丢失或损失»] }]

-- 判断 · 用户应独立判断自负风险责任
def paragraph_6031 : Clause :=
  clause 6031 "11.7" "d83273332e77bcc1" [
    express .user .duty .provider [.«独立判断自负风险责任»],
    express .user .liability .provider [.«因生成使用下载传播取得内容所致损害»] { excluded := [.«夸克故意或重大过失致损»] },
    express .provider .effect .user [.«结果仅参考不能代替专业建议成果»],
    express .provider .disclaimer .user [.«完整准确有效功能保证»]]

-- 维权 · 认为权益被侵犯时，用户应提供书面通知
def paragraph_6278 : Clause :=
  clause 6278 "12.1" "ffd2f1c0e61df0e0" [
    express .user .duty .provider [.«提供书面通知»] { required := [.«认为权益被侵犯»] }]

-- 内容 · 书面通知的要件
def paragraph_6320 : Clause :=
  clause 6320 "12.2" "0d0cf13884c0e540" [] (sources := [6278]) (reason := "书面通知的要件")

-- 身份 · 书面投诉时，用户应提交权利人姓名联系方式地址
def paragraph_6333 : Clause :=
  clause 6333 "12.2(1)" "a7a95bb1ee61e9af" [
    express .user .duty .provider [.«提交权利人姓名联系方式地址»] { required := [.«书面投诉»] }] (sources := [6320])

-- 权属 · 书面投诉时，用户应提交权属证明
def paragraph_6355 : Clause :=
  clause 6355 "12.2(2)" "87e80bec58e5334e" [
    express .user .duty .provider [.«提交权属证明»] { required := [.«书面投诉»] }] (sources := [6320])

-- 案情 · 书面投诉时，用户应说明涉嫌侵权具体情况
def paragraph_6373 : Clause :=
  clause 6373 "12.2(3)" "b52c2e4a6d7e28e8" [
    express .user .duty .provider [.«说明涉嫌侵权具体情况»] { required := [.«书面投诉»] }] (sources := [6320])

-- 位置 · 书面投诉时，用户应提供网络具体位置
def paragraph_6386 : Clause :=
  clause 6386 "12.2(4)" "268521c43cdc5664" [
    express .user .duty .provider [.«提供网络具体位置»] { required := [.«书面投诉»] }] (sources := [6320])

-- 保证 · 书面投诉时，用户应加入真实准确完整担责声明
def paragraph_6408 : Clause :=
  clause 6408 "12.2(5)" "546e71823f51f959" [
    express .user .duty .provider [.«加入真实准确完整担责声明»] { required := [.«书面投诉»] }] (sources := [6320])

-- 盖章 · 书面投诉且依法成立组织时，组织应签署加盖公章
def paragraph_6460 : Clause :=
  clause 6460 "12.2(6)" "c1fc03439a9660cb" [
    express .organization .duty .provider [.«签署加盖公章»]
      { required := [.«书面投诉», .«依法成立组织»] }] (sources := [6320])

-- 邮寄 · 书面投诉时，用户应按地址书面寄送上述材料
def paragraph_6492 : Clause :=
  clause 6492 "12.3" "8197eb1ce0c78544" [
    express .user .duty .provider [.«按地址书面寄送上述材料»] { required := [.«书面投诉»] }] (sources := [6320])

-- 地址 · 北京朝阳区望京东园指定法务收件处
def paragraph_6513 : Clause :=
  clause 6513 "12.3@6513" "ec59874c8604788d" [] (sources := [6492]) (reason := "北京朝阳区望京东园指定法务收件处")

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_6557 : Clause :=
  clause 6557 "13.1" "c402d187a9c6ce4c" [
    express .parties .effect .provider [.«适用中华人民共和国法律»]]

-- 争议 · 与夸克争议时，双方应友好协商
def paragraph_6594 : Clause :=
  clause 6594 "13.2" "9a3a905421b9a2d9" [
    express .parties .duty .provider [.«友好协商»] { required := [.«与夸克争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«与夸克争议», .«协商不成»] }]

-- 分割 · 部分条款无效或不可执行时，双方对应的效果为其余条款有效有约束力
def paragraph_6646 : Clause :=
  clause 6646 "13.3" "d8d3833b7dd45947" [
    express .parties .effect .provider [.«其余条款有效有约束力»] { required := [.«部分条款无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-quark-drivereference-cn-94605c5fadfcfa01"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_61, paragraph_77, paragraph_205, paragraph_355,
    paragraph_377, paragraph_419, paragraph_518, paragraph_572,
    paragraph_694, paragraph_744, paragraph_860, paragraph_886,
    paragraph_1055, paragraph_1133, paragraph_1209, paragraph_1302,
    paragraph_1345, paragraph_1430, paragraph_1530, paragraph_1568,
    paragraph_1722, paragraph_1761, paragraph_1942, paragraph_2023,
    paragraph_2108, paragraph_2271, paragraph_2372, paragraph_2501,
    paragraph_2530, paragraph_2548, paragraph_2581, paragraph_2596,
    paragraph_2620, paragraph_2644, paragraph_2668, paragraph_2699,
    paragraph_2722, paragraph_2745, paragraph_2894, paragraph_3100,
    paragraph_3117, paragraph_3159, paragraph_3217, paragraph_3269,
    paragraph_3329, paragraph_3348, paragraph_3504, paragraph_3566,
    paragraph_3662, paragraph_3739, paragraph_3787, paragraph_3852,
    paragraph_3963, paragraph_4090, paragraph_4201, paragraph_4415,
    paragraph_4536, paragraph_4644, paragraph_4709, paragraph_4787,
    paragraph_4834, paragraph_4922, paragraph_4971, paragraph_5043,
    paragraph_5174, paragraph_5246, paragraph_5307, paragraph_5368,
    paragraph_5443, paragraph_5461, paragraph_5519, paragraph_5592,
    paragraph_5680, paragraph_5772, paragraph_5866, paragraph_6031,
    paragraph_6278, paragraph_6320, paragraph_6333, paragraph_6355,
    paragraph_6373, paragraph_6386, paragraph_6408, paragraph_6460,
    paragraph_6492, paragraph_6513, paragraph_6557, paragraph_6594,
    paragraph_6646]

end Lean4Terms.Corporations.Alibaba.Quark.CN.DriveReference.Effective20230606H94605c5f
