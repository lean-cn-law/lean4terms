import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d

open Lean4Terms.Agreements

-- 欢迎 · 使用夸克
def paragraph_54 : Clause :=
  clause 54 "@54" "3af9396d5fdd1e41" [] (reason := "使用夸克")

-- 审阅 · 用户应使用前认真阅读理解尤免责限制和争议法律
def paragraph_63 : Clause :=
  clause 63 "@63" "acee6471ccbc054e" [
    express .user .duty .provider [.«使用前认真阅读理解尤免责限制和争议法律»],
    express .minor .duty .provider [.«监护人陪同阅读»] { required := [.«未满十八岁»] },
    express .provider .possibility .user [.«加粗等提示重大权益条款»]]

-- 接受 · 下载或安装或使用或注册或登录或使用相关服务时，用户对应的效果为视为已读懂并接受全部条款成为用户
def paragraph_185 : Clause :=
  clause 185 "@185" "542828c842273148" [
    express .user .effect .provider [.«视为已读懂并接受全部条款成为用户»]
      { alternatives := [.«下载», .«安装», .«使用», .«注册», .«登录», .«使用相关服务»] },
    express .provider .possibility .user [.«不定期更新»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受最新约束»] { required := [.«继续使用或操作»] }]

-- 形态 · 仅夸克PC端
def paragraph_341 : Clause :=
  clause 341 "1.1" "766164cfd01b29c7" [] (reason := "仅夸克PC端")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_356 : Clause :=
  clause 356 "1.2" "4a9828ec9dd46921" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 相关主体对应的效果为按集团最新上市财报披露含优视科技中国及广州动景等
def paragraph_398 : Clause :=
  clause 398 "1.3" "feb1ee29c938ec9d" [
    express .group .effect .provider [.«按集团最新上市财报披露含优视科技中国及广州动景等»]] (needs := ["阿里巴巴集团最新上市财报"])

-- 生效 · 双方对应的效果为确认接受与使用孰先生效
def paragraph_512 : Clause :=
  clause 512 "2.1" "ebf1b06c6c84e326" [
    express .parties .effect .provider [.«确认接受与使用孰先生效»]]

-- 组成 · 双方对应的效果为电脑端隐私儿童及新增规则并入
def paragraph_566 : Clause :=
  clause 566 "2.2" "e6914058553cb58b" [
    express .parties .effect .provider [.«电脑端隐私儿童及新增规则并入»],
    express .user .effect .provider [.«视为同意遵守相应规则»]
      { required := [.«使用相应服务»] }]
    (needs := ["PC端隐私政策@AKH", "儿童规则", "新增协议及规则"])

-- 新增 · 排除另有明示时，双方对应的效果为新功能产品服务适用本协议
def paragraph_661 : Clause :=
  clause 661 "2.3" "e629706d339d711b" [
    express .parties .effect .provider [.«新功能产品服务适用本协议»] { excluded := [.«另有明示»] }]

-- 版本 · 平台可能开发各端版本
def paragraph_711 : Clause :=
  clause 711 "3.1" "4db34ceeb70e7fe8" [
    express .provider .possibility .user [.«开发各端版本»],
    express .user .duty .provider [.«按需选合适版本安装»],
    express .provider .disclaimer .user [.«正常使用保证和损失责任»] { required := [.«非授权第三方获取软件或同名程序»] }]

-- 三类 · 平台对应的效果为提供基础增值和第三方服务
def paragraph_827 : Clause :=
  clause 827 "3.2" "a16a4ccd5f63188f" [
    express .provider .effect .user [.«提供基础增值和第三方服务»]]

-- 基础 · 平台对应的效果为包含文字搜索浏览标签网址导航插件存储客服安全等、按输入自动生成搜索结果
def paragraph_853 : Clause :=
  clause 853 "3.2(1)" "ba6c644975fb10e2" [
    express .provider .effect .user [.«包含文字搜索浏览标签网址导航插件存储客服安全等», .«按输入自动生成搜索结果»],
    express .provider .disclaimer .user [.«第三方结果内容承诺及责任»]] (sources := [827])

-- 增值 · 百科问答文档网盘和运营活动等
def paragraph_1007 : Clause :=
  clause 1007 "3.2(2)" "d1791a9f8d9a2eef" [] (sources := [827]) (reason := "百科问答文档网盘和运营活动等")

-- 三方 · 支付SDK等
def paragraph_1036 : Clause :=
  clause 1036 "3.2(3)" "0c2572be9d5bf424" [] (sources := [827]) (reason := "支付SDK等")

-- 更新 · 平台可能更新或改变限制功能
def paragraph_1081 : Clause :=
  clause 1081 "3.3" "4917b60aac27f4e9" [
    express .provider .possibility .user [.«更新或改变限制功能»]]

-- 设备 · 使用各项功能时，用户应联网并负担流量费
def paragraph_1159 : Clause :=
  clause 1159 "3.4" "db9f7649fd5b4117" [
    express .user .duty .provider [.«联网并负担流量费»] { required := [.«使用各项功能»] }]

-- 收费 · 平台对应的效果为提供免费和收费服务
def paragraph_1202 : Clause :=
  clause 1202 "3.5" "cac2543f4ea8ddb4" [
    express .provider .effect .user [.«提供免费和收费服务»],
    express .provider .duty .user [.«明示取得同意»] { required := [.«提供收费服务»] },
    express .provider .priority .user [.«付费权益»] (takesPriority := ["相应收费产品规则"]),
    express .user .effect .provider [.«视为同意收费规则»]
      { required := [.«付费接受服务»] }]
    (needs := ["相应收费产品规则"])

-- 许可 · 用户可个人不可转让非排他使用软件
def paragraph_1287 : Clause :=
  clause 1287 "3.6" "d972f3899267dde4" [
    express .user .permission .provider [.«个人不可转让非排他使用软件»],
    express .user .effect .provider [.«本授权不涵盖商业销售复制分发等可能损权行为»],
    express .provider .effect .user [.«保留未明示授予权利»]]

-- 用途 · 排除双方另有约定时，用户不得超出个人非商业使用
def paragraph_1387 : Clause :=
  clause 1387 "3.7" "b00c5caf38a3efdb" [
    express .user .ban .provider [.«超出个人非商业使用»] { excluded := [.«双方另有约定»] }]

-- 登录 · 用户可手机号或手机扫码登录
def paragraph_1425 : Clause :=
  clause 1425 "4.1" "5f56bd6bb53b8037" [
    express .user .permission .provider [.«手机号或手机扫码登录»]]

-- 注册 · 平台对应的效果为账号所有权归公司
def paragraph_1465 : Clause :=
  clause 1465 "4.2" "528d13c666ba4ea8" [
    express .provider .effect .user [.«账号所有权归公司»],
    express .user .effect .provider [.«取得账号成为用户»]
      { required := [.«按指引填资料», .«已读同意协议», .«完成全部注册程序»] },
    express .user .duty .provider [.«注册信息内容形式合法»] { required := [.«已注册»] },
    express .provider .power .user [.«不通知限改暂停注销或收回等»]
      { alternatives := [.«发现虚假骗注», .«发现注册信息违法不良»] }]

-- 保管 · 用户应妥善保管账号密码
def paragraph_1646 : Clause :=
  clause 1646 "4.3" "2eacbf7492a3dc19" [
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .liability .provider [.«账号下全部行为法律责任»],
    express .provider .power .user [.«拒绝找回并视情况冻结封号»] { alternatives := [.«转让买卖出借致纠纷», .«无法判断归属»] }]

-- 闲置 · 未用账号或未以其他方式登录，按任一未发生和两种途径均未发生两读，对会员资产的协助不排除清理
def paragraph_1753 : Clause :=
  clause 1753 "4.4" "dd29b92c12ada505" [
    express .provider .power .user [.«注销闲置账号»]
      { alternatives := [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录»] } (reading := .anyIdle),
    express .provider .power .user [.«注销闲置账号»]
      { required := [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录»] } (reading := .neitherActive),
    express .user .effect .provider [.«不能凭原登录名登录使用»] { required := [.«闲置账号已注销»] },
    express .provider .duty .user [.«合理范围协助处理»] { alternatives := [.«关联会员资产», .«待处理交易», .«账号有余额»] },
    express .user .duty .provider [.«按提示处理»] { alternatives := [.«关联会员资产», .«待处理交易», .«账号有余额»] }]

-- 设备 · 用户应妥善保管账号与网盘使用权、加强保护预防未授权访问
def paragraph_1905 : Clause :=
  clause 1905 "4.5" "47a8eb9b0422722f" [
    express .user .duty .provider [.«妥善保管账号与网盘使用权», .«加强保护预防未授权访问»],
    express .user .liability .provider [.«账号下全部活动»],
    express .user .ban .provider [.«累计绑定超过四台两系统合计»] { required := [.«电脑端网盘»] },
    express .provider .effect .user [.«不限制其他产品正常使用»] { required := [.«电脑端网盘设备限制»] },
    express .user .duty .provider [.«立即通知公司»] { required := [.«发现未授权使用»] }]

-- 设备 · 前五次自由，第六次计入七日限制时分别考虑第五次是否也计入回看
def paragraph_2123 : Clause :=
  clause 2123 "4.6" "140097aae053b511" [
    express .user .permission .provider [.«删除设备»] { required := [.«换机删除», .«属于前五次»] },
    express .user .permission .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后»],
        excluded := [.«七日窗口已有受限删除»] } (reading := .fromSixth),
    express .user .ban .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后», .«七日窗口已有受限删除»] } (reading := .fromSixth),
    express .user .permission .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后»],
        excluded := [.«七日窗口已有任意删除»] } (reading := .rollingWeek),
    express .user .ban .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后», .«七日窗口已有任意删除»] } (reading := .rollingWeek)]

-- 隐私 · 平台应合理保护个人隐私
def paragraph_2236 : Clause :=
  clause 2236 "@2236" "12c035085a0b4863" [
    express .provider .duty .user [.«合理保护个人隐私»],
    express .provider .ban .user [.«向第三方提供个人隐私»]
      { excluded := [.«用户同意», .«法规另定»] }]
    (needs := ["PC端隐私政策@AKH"])

-- 禁止 · 覆盖发布传播和从事所列行为
def paragraph_2350 : Clause :=
  clause 2350 "@2350" "4e9c0ec8537e3a6f" [] (reason := "覆盖发布传播和从事所列行为")

-- 原则 · 用户不得反宪法原则信息
def paragraph_2379 : Clause :=
  clause 2379 "6.1(1)" "e669c04afcd20959" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_2397 : Clause :=
  clause 2397 "6.1(2)" "9117cc5329f43cd1" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 荣誉 · 用户不得损害国家荣誉和利益
def paragraph_2430 : Clause :=
  clause 2430 "6.1(3)" "93175e18ad486cec" [
    express .user .ban .provider [.«损害国家荣誉和利益»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结
def paragraph_2445 : Clause :=
  clause 2445 "6.1(4)" "b063559dcf9e4027" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教和封建迷信
def paragraph_2469 : Clause :=
  clause 2469 "6.1(5)" "519d21c415a4c03f" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教和封建迷信»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 谣言 · 用户不得散布谣言扰乱社会秩序稳定
def paragraph_2493 : Clause :=
  clause 2493 "6.1(6)" "1646449820cefdba" [
    express .user .ban .provider [.«散布谣言扰乱社会秩序稳定»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 暴力 · 用户不得散布淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_2517 : Clause :=
  clause 2517 "6.1(7)" "b10ae5fa2117d31e" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 侵权 · 用户不得侮辱诽谤侵害他人合法权益
def paragraph_2548 : Clause :=
  clause 2548 "6.1(8)" "8bf1b4edf29e856e" [
    express .user .ban .provider [.«侮辱诽谤侵害他人合法权益»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 其他 · 用户不得其他法律行政法规条例禁发内容
def paragraph_2571 : Clause :=
  clause 2571 "6.1(9)" "c2526cd893974802" [
    express .user .ban .provider [.«其他法律行政法规条例禁发内容»] (ways := [.publish, .distribute, .direct])] (sources := [2350])

-- 审查 · 用户应遵守法规制度国益秩序权益真实道德底线并审慎审查
def paragraph_2594 : Clause :=
  clause 2594 "@2594" "07e7865145e21e75" [
    express .user .duty .provider [.«遵守法规制度国益秩序权益真实道德底线并审慎审查»] (ways := [.publish])]

-- 处置 · 发布违法违约内容时，平台有权自行判断不预告屏蔽删除暂停许可终止服务等
def paragraph_2684 : Clause :=
  clause 2684 "@2684" "a78ac6be4dc66892" [
    express .provider .power .user [.«自行判断不预告屏蔽删除暂停许可终止服务等»] { required := [.«发布违法违约内容»] },
    express .provider .duty .authority [.«按司法部门要求协助调查»] { required := [.«发布违法内容»] }]

-- 限制 · 使用夸克时禁止行为
def paragraph_2802 : Clause :=
  clause 2802 "@2802" "519eddaa93e576ae" [] (reason := "使用夸克时禁止行为")

-- 源码 · 用户不得反向工程反汇编反编译或尝试取得源码
def paragraph_2819 : Clause :=
  clause 2819 "6.2(1)" "2bd56b948a429bdd" [
    express .user .ban .provider [.«反向工程反汇编反编译或尝试取得源码»]] (sources := [2802])

-- 作品 · 用户不得使用租借复制修改链接转载汇编发表出版镜像等公司知识产权内容
def paragraph_2861 : Clause :=
  clause 2861 "6.2(2)" "a52161a00635a664" [
    express .user .ban .provider [.«使用租借复制修改链接转载汇编发表出版镜像等公司知识产权内容»]] (sources := [2802])

-- 妨碍 · 用户不得干涉破坏企图或故传恶意程序病毒等干扰网络安全
def paragraph_2919 : Clause :=
  clause 2919 "6.2(3)" "edb9f051b21ef2d9" [
    express .user .ban .provider [.«干涉破坏企图或故传恶意程序病毒等干扰网络安全»]] (sources := [2802])

-- 版权 · 用户不得删除版权信息
def paragraph_2979 : Clause :=
  clause 2979 "6.2(4)" "7e2325eea95832c6" [
    express .user .ban .provider [.«删除版权信息»]] (sources := [2802])

-- 其他 · 用户不得其他违法违规违策或影响正常运行行为
def paragraph_2998 : Clause :=
  clause 2998 "6.2(5)" "c916daede82c8aa3" [
    express .user .ban .provider [.«其他违法违规违策或影响正常运行行为»]] (sources := [2802])

-- 赔偿 · 用户承担的责任为使用服务行为法律责任含赔偿受害者
def paragraph_3028 : Clause :=
  clause 3028 "@3028" "99332a108a758f94" [
    express .user .liability .provider [.«使用服务行为法律责任含赔偿受害者»],
    express .user .duty .provider [.«赔全部损失»] { required := [.«夸克先担用户所致行政处罚或侵权赔偿责任»] }]

-- 三方 · 平台可能嵌入第三方入口
def paragraph_3155 : Clause :=
  clause 3155 "7.1" "6ad609e0b4317fb7" [
    express .provider .possibility .user [.«嵌入第三方入口»],
    express .user .duty .provider [.«遵守第三方服务规则»]
      { required := [.«使用第三方产品服务»] }]
    (needs := ["第三方规则"])

-- 担保 · 平台声明免于承担第三方产品服务安全准确有效及时性保证、第三方产品服务使用争议和损害责任
def paragraph_3217 : Clause :=
  clause 3217 "7.2" "a8632b93cb17789c" [
    express .provider .disclaimer .user [.«第三方产品服务安全准确有效及时性保证», .«第三方产品服务使用争议和损害责任»]]

-- 权属 · 排除依法归相关权利人时，平台对应的效果为依法或获许可享有夸克知识产权
def paragraph_3313 : Clause :=
  clause 3313 "8.1" "732ed9430e83f779" [
    express .provider .effect .user [.«依法或获许可享有夸克知识产权»] { excluded := [.«依法归相关权利人»] }]

-- 限制 · 排除夸克或相关权利人书面许可时，用户不得侵犯上述知识产权
def paragraph_3390 : Clause :=
  clause 3390 "8.2" "51d41d711500ac86" [
    express .user .ban .provider [.«侵犯上述知识产权»]
      { excluded := [.«夸克或相关权利人书面许可»] } (ways := [.direct, .allow])] (sources := [3313])

-- 下载 · 用户对应的效果为下载使用不表示获平台知识产权许可
def paragraph_3438 : Clause :=
  clause 3438 "8.3" "59dca93165392ea5" [
    express .user .effect .provider [.«下载使用不表示获平台知识产权许可»],
    express .user .ban .provider [.«实施侵权»] { excluded := [.«书面许可»] }]

-- 归属 · 使用人工智能类服务且遵约守法时，用户对应的效果为输入输出权益归用户或依法享权人
def paragraph_3503 : Clause :=
  clause 3503 "8.4" "a3cfa64f95e60882" [
    express .user .effect .provider [.«输入输出权益归用户或依法享权人»] { required := [.«使用人工智能类服务», .«遵约守法»] },
    express .user .duty .provider [.«对内容合法合规负责»] { required := [.«使用人工智能类服务»] }]

-- 同意 · 以下三项需公司及相关权利人书面同意
def paragraph_3614 : Clause :=
  clause 3614 "8.4@3614" "aea00cbfd1525e47" [] (reason := "以下三项需公司及相关权利人书面同意")

-- 商用 · 排除夸克及相关权利人书面同意时，用户不得商业使用夸克AI生成内容
def paragraph_3639 : Clause :=
  clause 3639 "1)" "67b2dcf6b50e0ee1" [
    express .user .ban .provider [.«商业使用夸克AI生成内容»]
      { excluded := [.«夸克及相关权利人书面同意»] }] (sources := [3614])

-- 竞争 · 排除夸克及相关权利人书面同意时，用户不得利用夸克及AI产品开发竞品
def paragraph_3665 : Clause :=
  clause 3665 "2)" "d4c0031b72da6b50" [
    express .user .ban .provider [.«利用夸克及AI产品开发竞品»]
      { excluded := [.«夸克及相关权利人书面同意»] }] (sources := [3614])

-- 训练 · 排除夸克及相关权利人书面同意时，用户不得用夸克AI生成内容训练优化模型
def paragraph_3696 : Clause :=
  clause 3696 "3)" "6af966856429b2e2" [
    express .user .ban .provider [.«用夸克AI生成内容训练优化模型»]
      { excluded := [.«夸克及相关权利人书面同意»] }] (sources := [3614])

-- 优化 · 提供改进AI服务且充分保障个人权益时，平台可处理输入含反馈用于优化训练模型
def paragraph_3725 : Clause :=
  clause 3725 "3)@3725" "8fcf82a122138685" [
    express .provider .permission .user [.«处理输入含反馈用于优化训练模型»]
      { required := [.«提供改进AI服务», .«充分保障个人权益»] },
    express .provider .permission .user [.«存储使用输出和使用记录»] { required := [.«为实现AI服务»] }]

-- 相同 · 平台可能他人得到相同或类似结果
def paragraph_3852 : Clause :=
  clause 3852 "3)@3852" "c03336f71ccb300a" [
    express .provider .possibility .user [.«他人得到相同或类似结果»],
    express .user .effect .provider [.«对他人输入对应的输出无权»] { required := [.«他人输入对应输出»] }]

-- 编辑 · 使用扫描王生成式图片处理时，用户应保证不违法侵权不良涉政治暴力色情及有害虚假信息、确保模型不作非法用途
def paragraph_3963 : Clause :=
  clause 3963 "3)@3963" "ae502c68bce86f7b" [
    express .user .duty .provider [.«保证不违法侵权不良涉政治暴力色情及有害虚假信息», .«确保模型不作非法用途»]
      { required := [.«使用扫描王生成式图片处理»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .user .liability .provider [.«不当使用致纠纷的依法责任»] { required := [.«不当使用扫描AI致纠纷»] }]

-- 详见 · 智能服务及处理规则另查
def paragraph_4177 : Clause :=
  clause 4177 "3)@4177" "e13a7845f6daac70" [] (needs := ["夸克智能服务协议@AKI", "夸克智能服务个人信息处理规则@AKS"]) (reason := "智能服务及处理规则另查")

-- 公开 · 公开上传发布作品，排除网盘等私密空间资源或使用AI服务输入或上传时，用户对应的效果为有权且授公司及合作第三方全球免费永久在相关产品服务使用
def paragraph_4212 : Clause :=
  clause 4212 "8.5" "437d8afb223c4cca" [
    express .user .effect .provider [.«有权且授公司及合作第三方全球免费永久在相关产品服务使用»]
      { required := [.«公开上传发布作品»],
        excluded := [.«网盘等私密空间资源», .«使用AI服务输入或上传»] }]

-- 监护 · 未成年人应与监护人细读协议并在指导下使用
def paragraph_4331 : Clause :=
  clause 4331 "9.1" "62eaf0ba18096f36" [
    express .minor .duty .provider [.«与监护人细读协议并在指导下使用»],
    express .provider .power .user [.«认为未成年人获监护许可注册»] { required := [.«未成年人注册»] }]

-- 提示 · 未成年人或监护人使用时，平台被建议提高安全和自护意识
def paragraph_4434 : Clause :=
  clause 4434 "9.2" "0e76f1ae941dfaae" [
    express .provider .advice .user [.«提高安全和自护意识»] { required := [.«未成年人或监护人使用»] }]

-- 模式 · 未成年人被建议分清网实避免沉迷
def paragraph_4499 : Clause :=
  clause 4499 "9.2(1)" "6fe34c6f1e7214cf" [
    express .minor .advice .provider [.«分清网实避免沉迷»]] (sources := [4434])

-- 文明 · 未成年人应在指导下正确用网并遵守青少年网络文明公约
def paragraph_4536 : Clause :=
  clause 4536 "9.2(2)" "da57e8ff9946e078" [
    express .minor .duty .provider [.«在指导下正确用网并遵守青少年网络文明公约»]] (sources := [4434])
    (needs := ["全国青少年网络文明公约"])

-- 充值 · 监护人被建议保管好支付账户防擅自充值
def paragraph_4583 : Clause :=
  clause 4583 "9.2(3)" "f51f5e296d128e5a" [
    express .guardian .advice .provider [.«保管好支付账户防擅自充值»]] (sources := [4434])

-- 交友 · 未成年人应谨慎交友避免私会陌生人
def paragraph_4678 : Clause :=
  clause 4678 "9.2(4)" "1ff0c5a4ac9688ac" [
    express .minor .duty .provider [.«谨慎交友避免私会陌生人»]] (sources := [4434])

-- 引导 · 监护人应关心沟通指导安全上网
def paragraph_4727 : Clause :=
  clause 4727 "9.2(5)" "1101e551d54026f5" [
    express .guardian .duty .provider [.«关心沟通指导安全上网»],
    express .external .duty .provider [.«学校加强引导»] { required := [.«学校»] }] (sources := [4434])

-- 违规 · 可能违法违约时，平台有权依合理判断制止处罚
def paragraph_4806 : Clause :=
  clause 4806 "10.1" "fb18e21319514ef3" [
    express .provider .power .user [.«依合理判断制止处罚»] { required := [.«可能违法违约»] },
    express .provider .duty .authority [.«依法保存信息报告»] { required := [.«存在违法行为»] }]

-- 他人 · 违反本协议或相关服务条款且致第三方损失且第三方发起投诉索赔维权时，用户承担的责任为相应责任
def paragraph_4878 : Clause :=
  clause 4878 "10.2" "83cac05b66c98b32" [
    express .user .liability .provider [.«相应责任»]
      { required := [.«违反本协议或相关服务条款», .«致第三方损失», .«第三方发起投诉索赔维权»] }]

-- 赔偿 · 不当行为致夸克被投诉索赔或行政处罚时，用户应赔全部损失
def paragraph_4939 : Clause :=
  clause 4939 "10.3" "3ea9c9747db4e2b8" [
    express .user .duty .provider [.«赔全部损失»] { required := [.«不当行为致夸克被投诉索赔或行政处罚»] }]

-- 尽力 · 平台尽力尽力保障安全有效准确可靠
def paragraph_5004 : Clause :=
  clause 5004 "11.1" "ee29919992e551a1" [
    express .provider .effort .user [.«尽力保障安全有效准确可靠»],
    express .provider .effort .user [.«尽力减少损失»] { required := [.«因列举等问题受损»] }]

-- 需求 · 平台可能无法满足需求
def paragraph_5103 : Clause :=
  clause 5103 "11.1(1)" "2a97bbc6cf92e783" [
    express .provider .possibility .user [.«无法满足需求»]] (sources := [5004])

-- 中断 · 平台可能网络干扰攻击故障中断及不可抗力
def paragraph_5121 : Clause :=
  clause 5121 "11.1(2)" "877400a5b0ab5fa2" [
    express .provider .possibility .user [.«网络干扰攻击故障中断及不可抗力»]] (sources := [5004])

-- 外力 · 不可抗力含公司无法控制原因造成的中断
def paragraph_5179 : Clause :=
  clause 5179 "11.1(3)" "1a393811c2cc6a5d" [] (sources := [5004]) (reason := "不可抗力含公司无法控制原因造成的中断")

-- 链接 · 平台对应的效果为算法自动推送曾访问链接
def paragraph_5231 : Clause :=
  clause 5231 "11.2" "138acd834548b29e" [
    express .provider .effect .user [.«算法自动推送曾访问链接»],
    express .user .advice .provider [.«审慎访问»],
    express .provider .disclaimer .user [.«链接有效安全合法保证»]]

-- 变更 · 平台有权随时任何原因变更服务或增删功能
def paragraph_5319 : Clause :=
  clause 5319 "11.3" "b06730b19aa081f8" [
    express .provider .power .user [.«随时任何原因变更服务或增删功能»],
    express .provider .duty .user [.«合理提醒»] { required := [.«付费服务变动»] },
    express .provider .noDuty .user [.«通知»] { required := [.«免费服务变动»] },
    express .user .effect .provider [.«服务使用权立即终止»] { required := [.«服务取消»] }]

-- 维护 · 平台可能维护更新检修
def paragraph_5414 : Clause :=
  clause 5414 "11.4" "b37d96233d390a09" [
    express .provider .possibility .user [.«维护更新检修»],
    express .provider .disclaimer .user [.«短期不能使用责任»] { required := [.«维护等致付费服务短期不可用»] }]

-- 现状 · 平台对应的效果为依现有技术条件按现状提供
def paragraph_5498 : Clause :=
  clause 5498 "11.5" "b7a8337bf0517493" [
    express .provider .effect .user [.«依现有技术条件按现状提供»],
    express .provider .effort .user [.«保障连贯安全»],
    express .provider .disclaimer .user [.«法律允许范围内风险责任»] { required := [.«法律技术外力等风险致中断丢失或损失»] }]

-- 数据 · 停止使用或服务终止或服务取消时，平台有权永久删除服务器数据
def paragraph_5664 : Clause :=
  clause 5664 "11.6" "e8fbc608ad8bd8f5" [
    express .provider .power .user [.«永久删除服务器数据»] { alternatives := [.«停止使用», .«服务终止», .«服务取消»] },
    express .provider .noDuty .user [.«返还任何数据»] { alternatives := [.«停止使用», .«服务终止», .«服务取消»] }]

-- 投诉 · 认为权益被侵犯时，用户应按指引维护权益
def paragraph_5737 : Clause :=
  clause 5737 "@5737" "84b618da7c4f5b34" [
    express .user .duty .provider [.«按指引维护权益»]
      { required := [.«认为权益被侵犯»] }]
    (needs := ["侵权投诉指引@AKC"])

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_5790 : Clause :=
  clause 5790 "13.1" "c402d187a9c6ce4c" [
    express .parties .effect .provider [.«适用中华人民共和国法律»]]

-- 争议 · 与夸克争议时，双方应友好协商
def paragraph_5827 : Clause :=
  clause 5827 "13.2" "d79fcf51ad3fb31b" [
    express .parties .duty .provider [.«友好协商»] { required := [.«与夸克争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«与夸克争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-desktop-cn-8ec4158dba799158"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_54, paragraph_63, paragraph_185, paragraph_341,
    paragraph_356, paragraph_398, paragraph_512, paragraph_566,
    paragraph_661, paragraph_711, paragraph_827, paragraph_853,
    paragraph_1007, paragraph_1036, paragraph_1081, paragraph_1159,
    paragraph_1202, paragraph_1287, paragraph_1387, paragraph_1425,
    paragraph_1465, paragraph_1646, paragraph_1753, paragraph_1905,
    paragraph_2123, paragraph_2236, paragraph_2350, paragraph_2379,
    paragraph_2397, paragraph_2430, paragraph_2445, paragraph_2469,
    paragraph_2493, paragraph_2517, paragraph_2548, paragraph_2571,
    paragraph_2594, paragraph_2684, paragraph_2802, paragraph_2819,
    paragraph_2861, paragraph_2919, paragraph_2979, paragraph_2998,
    paragraph_3028, paragraph_3155, paragraph_3217, paragraph_3313,
    paragraph_3390, paragraph_3438, paragraph_3503, paragraph_3614,
    paragraph_3639, paragraph_3665, paragraph_3696, paragraph_3725,
    paragraph_3852, paragraph_3963, paragraph_4177, paragraph_4212,
    paragraph_4331, paragraph_4434, paragraph_4499, paragraph_4536,
    paragraph_4583, paragraph_4678, paragraph_4727, paragraph_4806,
    paragraph_4878, paragraph_4939, paragraph_5004, paragraph_5103,
    paragraph_5121, paragraph_5179, paragraph_5231, paragraph_5319,
    paragraph_5414, paragraph_5498, paragraph_5664, paragraph_5737,
    paragraph_5790, paragraph_5827]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d
