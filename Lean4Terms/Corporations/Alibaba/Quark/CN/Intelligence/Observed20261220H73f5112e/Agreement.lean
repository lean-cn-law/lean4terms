import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e

open Lean4Terms.Agreements

-- 欢迎 · 夸克智能服务入口
def paragraph_33 : Clause :=
  clause 33 "@33" "287d9d004afd22d2" [] (reason := "夸克智能服务入口")

-- 主体 · 协议面向所有使用智能服务的主体，与夸克公司及关联公司订立
def paragraph_46 : Clause :=
  clause 46 "@46" "48afe0b5d9d2bc5b" [] (reason := "协议面向所有使用智能服务的主体，与夸克公司及关联公司订立")

-- 服务 · 用户可按所选工具输入扫描上传并分享发布指定内容
def paragraph_148 : Clause :=
  clause 148 "@148" "96a85c294b1ecf95" [
    express .user .permission .provider [.«按所选工具输入扫描上传并分享发布指定内容»],
    express .provider .effect .user [.«按指令展示生成»],
    express .provider .effect .user [.«存储上传及生成内容»] { required := [.«知识库服务»] }]

-- 选择 · 用户应用前读懂风险和免责限制等条款
def paragraph_311 : Clause :=
  clause 311 "@311" "d6fd8be2af9c8697" [
    express .user .duty .provider [.«用前读懂风险和免责限制等条款»],
    express .minor .duty .provider [.«由法定监护人陪同审阅»] { required := [.«未满十八岁»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为已阅读理解接受全部规则并受约束成为用户»]
      { alternatives := [.«选择同意», .«开始注册», .«登录», .«使用»] }]

-- 风险 · 平台对应的效果为有限训练数据或指定知识库输出仅供参考
def paragraph_533 : Clause :=
  clause 533 "@533" "8378d5b4ea6ce349" [
    express .provider .effect .user [.«有限训练数据或指定知识库输出仅供参考»],
    express .user .ban .provider [.«依输出作行动或不行动依据»],
    express .user .advice .provider [.«咨询专业人士»] { required := [.«可能有重大影响»] },
    express .user .duty .provider [.«理性依法使用»],
    express .user .liability .provider [.«依赖输出作判断及后续操作的一切后果»]]

-- 更新 · 开始使用现有或未来AI服务时，用户对应的效果为视为充分理解接受并成为夸克用户
def paragraph_856 : Clause :=
  clause 856 "@856" "c5f9531813d34b3a" [
    express .user .effect .provider [.«视为充分理解接受并成为夸克用户»] { required := [.«开始使用现有或未来AI服务»] },
    express .provider .possibility .user [.«不定期更新»]
      { alternatives := [.«法规变化», .«维护交易秩序», .«保护消费者», .«业务变化»] },
    express .provider .duty .user [.«至少提前七日公告或其他合理通知»] { required := [.«实质影响用户权义的变更»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受最新约束»] { required := [.«继续使用或操作»] }]

-- 范围 · 夸克含移动端网站PC小程序H5和未来形态
def paragraph_1121 : Clause :=
  clause 1121 "1.1" "eb6391ad42839881" [] (reason := "夸克含移动端网站PC小程序H5和未来形态")

-- 智能 · 含搜索问答健康教育生图视频网盘助手等生成式服务
def paragraph_1187 : Clause :=
  clause 1187 "1.2" "c1136da85829e7f8" [] (reason := "含搜索问答健康教育生图视频网盘助手等生成式服务")

-- 公司 · 互联网信息及软件技术服务主体为广州市动悦信息技术有限公司
def paragraph_1255 : Clause :=
  clause 1255 "1.3" "71a1ff66498f3f9c" [] (reason := "互联网信息及软件技术服务主体为广州市动悦信息技术有限公司")

-- 关联 · 相关主体对应的效果为按最新年报披露认定关联方含优视科技中国
def paragraph_1297 : Clause :=
  clause 1297 "1.4" "22913a223e7ff0a7" [
    express .group .effect .provider [.«按最新年报披露认定关联方含优视科技中国»]] (needs := ["阿里巴巴集团最新上市年报"])

-- 生效 · 双方对应的效果为确认接受与使用夸克孰先生效
def paragraph_1398 : Clause :=
  clause 1398 "2.1" "8b8ad5d387a01bd7" [
    express .parties .effect .provider [.«确认接受与使用夸克孰先生效»]]

-- 补充 · 双方对应的效果为夸克用户协议及隐私儿童智能规则与备案造点文件和新增规则并入
def paragraph_1452 : Clause :=
  clause 1452 "2.2" "5e2df5f2574a3e29" [
    express .parties .effect .provider [.«夸克用户协议及隐私儿童智能规则与备案造点文件和新增规则并入»],
    express .user .effect .provider [.«视为同意并遵守关联规则»] { required := [.«使用夸克智能»] },
    express .provider .priority .user [.«本协议优先»]
      { required := [.«本协议有约定»] }
      (takesPriority := ["夸克用户协议@AKK", "基本隐私政策@AKD", "儿童规则", "智能信息处理规则@AKS", "算法与模型备案公示@AKAI", "造点用户协议@AZD", "造点功能须知@AZDN", "造点隐私政策@AZDP", "其他及未来新增规则"]),
    express .parties .effect .provider [.«适用关联文件»]
      { excluded := [.«本协议有约定»] }]
    (needs := ["夸克用户协议@AKK", "基本隐私政策@AKD", "儿童规则", "智能信息处理规则@AKS", "算法与模型备案公示@AKAI", "造点用户协议@AZD", "造点功能须知@AZDN", "造点隐私政策@AZDP", "其他及未来新增规则"])

-- 扩展 · 排除另有明示时，双方对应的效果为新功能产品服务适用本规范
def paragraph_1655 : Clause :=
  clause 1655 "2.3" "eb82d5f4d6aacf97" [
    express .parties .effect .provider [.«新功能产品服务适用本规范»] { excluded := [.«另有明示»] }]

-- 软件 · 平台可能按设备开发各端版本
def paragraph_1711 : Clause :=
  clause 1711 "3.1" "329918426558680b" [
    express .provider .possibility .user [.«按设备开发各端版本»],
    express .user .duty .provider [.«按需选合适版本安装»],
    express .provider .disclaimer .user [.«正常使用保证和损失责任»] { required := [.«非授权第三方获取软件或同名程序»] }]

-- 分享 · 夸克智能展示生成或输出时，用户应同时显著标识或披露AI生成并附本规范风险提示和连接
def paragraph_1850 : Clause :=
  clause 1850 "3.2" "4a4d539415a02eb5" [
    express .user .duty .provider [.«同时显著标识或披露AI生成并附本规范风险提示和连接»]
      { required := [.«夸克智能展示生成或输出»] } (ways := [.publish, .distribute])]

-- 服务 · 平台对应的效果为提供拍照答疑
def paragraph_1917 : Clause :=
  clause 1917 "3.3" "392f79309cb43aa1" [
    express .provider .effect .user [.«提供拍照答疑»]]

-- 上传 · 用户可拍摄资料作业等文本上传
def paragraph_1936 : Clause :=
  clause 1936 "3.3(1)" "9dc6b1188230367e" [
    express .user .permission .provider [.«拍摄资料作业等文本上传»],
    express .provider .effect .user [.«分析识别并提供解答指导»] { required := [.«已上传题图»] }] (sources := [1917])

-- 功能 · 下列五项列举拍照答疑功能
def paragraph_2058 : Clause :=
  clause 2058 "3.3@2058" "0ee1058ac5ae0c5c" [] (sources := [1917]) (reason := "下列五项列举拍照答疑功能")

-- 题目 · 已上传题图时，平台对应的效果为识别图片文本问题
def paragraph_2070 : Clause :=
  clause 2070 "3.3(1).a" "c97fd6aafb7f1023" [
    express .provider .effect .user [.«识别图片文本问题»] { required := [.«已上传题图»] }] (sources := [2058])

-- 讲题 · 已识别题目时，平台对应的效果为分析问题并提供解答指导
def paragraph_2119 : Clause :=
  clause 2119 "3.3(1).b" "39c9b247e3d6ba0a" [
    express .provider .effect .user [.«分析问题并提供解答指导»] { required := [.«已识别题目»] }] (sources := [2058])

-- 交互 · 解答中时，平台对应的效果为支持互动并根据反馈需求调整解答策略
def paragraph_2182 : Clause :=
  clause 2182 "3.3(1).c" "09f568e83c274e39" [
    express .provider .effect .user [.«支持互动并根据反馈需求调整解答策略»]
      { required := [.«解答中»] }] (sources := [2058])

-- 复习 · 平台对应的效果为猜测掌握和复习需求并相应提示建议
def paragraph_2245 : Clause :=
  clause 2245 "3.3(1).d" "abc6d28076a28f7a" [
    express .provider .effect .user [.«猜测掌握和复习需求并相应提示建议»]] (sources := [2058])

-- 连续 · 已解当前题时，用户可继续上传下一题
def paragraph_2306 : Clause :=
  clause 2306 "3.3(1).e" "ae44ecd969b34556" [
    express .user .permission .provider [.«继续上传下一题»] { required := [.«已解当前题»] },
    express .provider .effect .user [.«保持文本交流连续»] { required := [.«继续上传下一题»] }] (sources := [2058])

-- 限制 · 平台声明免于承担拍照答疑结果完整准确有效适用保证
def paragraph_2371 : Clause :=
  clause 2371 "3.3(2)" "04fb31b457b44c93" [
    express .provider .disclaimer .user [.«拍照答疑结果完整准确有效适用保证»],
    express .provider .effect .user [.«仅参考且不替代老师专家或构成教育建议承诺与证明»],
    express .user .duty .provider [.«咨询专业人士并在指导下决策»] { required := [.«需教育行为»] },
    express .user .duty .provider [.«理性自主判断依法使用并自担风险责任»],
    express .provider .disclaimer .user [.«使用拍照答疑致本人或第三方损害责任»]
      { excluded := [.«法律另有明确规定»] }] (sources := [1917])

-- 重合 · 他人输入生成拍照答疑结果时，用户对应的效果为不享有其他用户输入所得输出权利
def paragraph_2702 : Clause :=
  clause 2702 "3.3(3)" "e87a1b11b318593f" [
    express .user .effect .provider [.«不享有其他用户输入所得输出权利»]
      { required := [.«他人输入生成拍照答疑结果»] }] (sources := [1917])

-- 用途 · 自然人且自己或亲友学习需要且一般知识咨询且非商业时，用户可使用拍照答疑
def paragraph_2813 : Clause :=
  clause 2813 "3.3(4)" "c318d6248f755843" [
    express .user .permission .provider [.«使用拍照答疑»]
      { required := [.«自然人», .«自己或亲友学习需要», .«一般知识咨询», .«非商业»] },
    express .user .ban .provider [.«商业使用拍照答疑»]] (sources := [1917])

-- 服务 · 平台对应的效果为提供健康助手
def paragraph_2940 : Clause :=
  clause 2940 "3.4" "c7b97d13ec8e00d3" [
    express .provider .effect .user [.«提供健康助手»]]

-- 问答 · 用户可按页输入文本询问
def paragraph_2960 : Clause :=
  clause 2960 "3.4(1)" "52e4a911296cf38b" [
    express .user .permission .provider [.«按页输入文本询问»],
    express .provider .effect .user [.«据输入输出健康问答内容»] { required := [.«已输入文本»] }] (sources := [2940])

-- 范围 · 平台声明免于承担健康助手生成内容完整准确有效功能保证
def paragraph_3048 : Clause :=
  clause 3048 "3.4(2)" "a3812032e78a1e18" [
    express .provider .disclaimer .user [.«健康助手生成内容完整准确有效功能保证»],
    express .provider .effect .user [.«仅参考非诊断非建议承诺或证明»],
    express .user .ban .provider [.«作为诊断治疗结论»],
    express .user .duty .provider [.«咨询专业人士并在指导下决策»] { required := [.«需要健康医疗行为»] },
    express .user .duty .provider [.«理性自主判断依法使用并自担风险责任»],
    express .provider .disclaimer .user [.«使用健康助手致本人或第三方损害责任»]
      { excluded := [.«法律另有明确规定»] }] (sources := [2940])

-- 重合 · 他人输入生成健康助手结果时，用户对应的效果为不享有其他用户输入所得输出权利
def paragraph_3384 : Clause :=
  clause 3384 "3.4(3)" "e87a1b11b318593f" [
    express .user .effect .provider [.«不享有其他用户输入所得输出权利»]
      { required := [.«他人输入生成健康助手结果»] }] (sources := [2940])

-- 用途 · 自然人且自己或亲友需要且一般知识咨询且非商业时，用户可用健康助手
def paragraph_3495 : Clause :=
  clause 3495 "3.4(4)" "845d4f33ff1003ae" [
    express .user .permission .provider [.«用健康助手»]
      { required := [.«自然人», .«自己或亲友需要», .«一般知识咨询», .«非商业»] },
    express .user .ban .provider [.«商业使用健康助手及其结果»],
    express .user .permission .provider [.«学习交流使用健康助手结果»]] (sources := [2940])

-- 服务 · 平台对应的效果为提供AI演示文稿
def paragraph_3587 : Clause :=
  clause 3587 "3.5" "53171e5ec98ddaf5" [
    express .provider .effect .user [.«提供AI演示文稿»]]

-- 生成 · 已输入文本时，平台对应的效果为按输入文本设计生成演示文稿
def paragraph_3607 : Clause :=
  clause 3607 "3.5(1)" "aff9217104a0c1c5" [
    express .provider .effect .user [.«按输入文本设计生成演示文稿»]
      { required := [.«已输入文本»] }] (sources := [3587])

-- 判断 · 平台声明免于承担演示文稿完整准确有效适用与满足需求保证、使用服务损失责任
def paragraph_3720 : Clause :=
  clause 3720 "3.5(2)" "ce3be26bb41ecfc3" [
    express .provider .disclaimer .user [.«演示文稿完整准确有效适用与满足需求保证», .«使用服务损失责任»],
    express .user .ban .provider [.«以演示文稿为专业决策依据或替代判断»]] (sources := [3587])

-- 重合 · 他人输入生成演示文稿时，用户对应的效果为不享有其他用户输入所得输出权利
def paragraph_3923 : Clause :=
  clause 3923 "3.5(3)" "25176eafce211240" [
    express .user .effect .provider [.«不享有其他用户输入所得输出权利»]
      { required := [.«他人输入生成演示文稿»] }] (sources := [3587])

-- 用途 · 自己或亲友需要且教育学习交流且非商业时，用户可使用生成演示文稿
def paragraph_4036 : Clause :=
  clause 4036 "3.5(4)" "d0f24dc1dda22644" [
    express .user .permission .provider [.«使用生成演示文稿»]
      { required := [.«自己或亲友需要», .«教育学习交流», .«非商业»] },
    express .anyone .ban .provider [.«生成演示文稿用于销售广告营销等商业目的»],
    express .user .duty .provider [.«遵守著作权规定不侵第三方知识产权»],
    express .provider .disclaimer .user [.«用户违规所致任何损害责任»]] (sources := [3587])

-- 工具 · 平台对应的效果为提供智能编辑
def paragraph_4249 : Clause :=
  clause 4249 "3.6" "30fd5519b79d7bd8" [
    express .provider .effect .user [.«提供智能编辑»]]

-- 图片 · 已扫描文件时，用户可编辑删除选择复制扫描文字图片
def paragraph_4267 : Clause :=
  clause 4267 "3.6(1)" "6e3ef020173a559f" [
    express .user .permission .provider [.«编辑删除选择复制扫描文字图片»]
      { required := [.«已扫描文件»] }] (sources := [4249])

-- 内容 · 使用智能编辑时，用户应保证合法不侵犯第三方权益
def paragraph_4358 : Clause :=
  clause 4358 "3.6(2)" "204afd56cb1cc864" [
    express .user .duty .provider [.«保证合法不侵犯第三方权益»]
      { required := [.«使用智能编辑»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .provider .disclaimer .user [.«智能编辑致用户或第三方损害责任»]] (sources := [4249])

-- 服务 · 平台对应的效果为提供AI生图与视频
def paragraph_4460 : Clause :=
  clause 4460 "3.7" "edda015307be823a" [
    express .provider .effect .user [.«提供AI生图与视频»]]

-- 造点 · 平台对应的效果为以造点提供图片视频特效生成及修图发布互动等
def paragraph_4482 : Clause :=
  clause 4482 "3.7@4482" "89efdc7511f64dba" [
    express .provider .effect .user [.«以造点提供图片视频特效生成及修图发布互动等»]] (sources := [4460])
    (needs := ["造点用户协议@AZD", "造点功能须知@AZDN", "造点隐私政策@AZDP"])

-- 输入 · 使用AI生图时，用户应尊重隐私道德注意安全确保合法自有或已授权不侵权益
def paragraph_4653 : Clause :=
  clause 4653 "3.7@4653" "87c7fb7fcafa6d21" [
    express .user .duty .provider [.«尊重隐私道德注意安全确保合法自有或已授权不侵权益»] { required := [.«使用AI生图»] },
    express .user .ban .provider [.«未授权个人信息保密资料或其他内容»]
      { required := [.«使用AI生图»] } (ways := [.input, .share])] (sources := [4482])

-- 保护 · 造点默认标识时，用户不得移除遮挡篡改隐藏或试图规避默认显隐标识
def paragraph_4843 : Clause :=
  clause 4843 "3.7@4843" "8d4c766cf0aa95b9" [
    express .user .ban .provider [.«移除遮挡篡改隐藏或试图规避默认显隐标识»] { required := [.«造点默认标识»] },
    express .user .possibility .provider [.«承担相应法律责任»]
      { required := [.«破坏造点标识»] }] (sources := [4482])

-- 责任 · 后续使用传播造点生成图片或视频时，用户承担的责任为使用输出的全部法律责任
def paragraph_4952 : Clause :=
  clause 4952 "3.7(1)" "fdf8ae042f45a11f" [
    express .user .liability .provider [.«使用输出的全部法律责任»]
      { required := [.«后续使用传播造点生成图片或视频»] }] (sources := [4843])

-- 声明 · 后续使用传播造点生成图片或视频，法规要求标识或行业规范要求标识或平台场景要求标识时，用户应自行按要求加标识使最终用户知晓AI生成
def paragraph_4978 : Clause :=
  clause 4978 "3.7(2)" "345363545873b688" [
    express .user .duty .provider [.«自行按要求加标识使最终用户知晓AI生成»]
      { required := [.«后续使用传播造点生成图片或视频»],
        alternatives := [.«法规要求标识», .«行业规范要求标识», .«平台场景要求标识»] }] (sources := [4843])

-- 限制 · 后续使用传播造点生成图片或视频时，用户不得误导欺骗公众侵权等非法不当使用
def paragraph_5064 : Clause :=
  clause 5064 "3.7(3)" "d457fb16a1542946" [
    express .user .ban .provider [.«误导欺骗公众侵权等非法不当使用»]
      { required := [.«后续使用传播造点生成图片或视频»] }] (sources := [4843])

-- 权源 · 使用AI生图时，用户应确保自有或获同意授权且指令处理生成不侵权
def paragraph_5132 : Clause :=
  clause 5132 "3.7@5132" "b488fd785c8b011c" [
    express .user .duty .provider [.«确保自有或获同意授权且指令处理生成不侵权»]
      { required := [.«使用AI生图»] } (ways := [.upload, .make, .distribute]),
    express .user .duty .provider [.«积极采取一切可能措施避免平台及伙伴损失»]
      { required := [.«使用AI生图侵害第三方权益致平台或伙伴面临投诉等损失»] }] (sources := [4482])

-- 商用 · 用户可生图结果供个人学习交流和非商业使用
def paragraph_5392 : Clause :=
  clause 5392 "3.7@5392" "02a491d6ca5af049" [
    express .user .permission .provider [.«生图结果供个人学习交流和非商业使用»],
    express .user .ban .provider [.«生图结果用于商业»] { excluded := [.«取得生图服务同意»] }] (sources := [4482])

-- 网盘 · 平台对应的效果为提供网盘AI服务
def paragraph_5470 : Clause :=
  clause 5470 "3.8" "5d0ea0b2ba8e2b4f" [
    express .provider .effect .user [.«提供网盘AI服务»]]

-- 视频 · 授权且使用AI总结或课件时，平台对应的效果为收集处理选定视频特征并生成分析总结课件等
def paragraph_5503 : Clause :=
  clause 5503 "@5503" "3032878f8bdcfd55" [
    express .provider .effect .user [.«收集处理选定视频特征并生成分析总结课件等»]
      { required := [.«授权», .«使用AI总结或课件»] }] (sources := [5470])

-- 听记 · 授权且使用AI听记时，平台对应的效果为处理音频识别声纹区分说话人并显示
def paragraph_5640 : Clause :=
  clause 5640 "@5640" "67c2b53e7334eb9a" [
    express .provider .effect .user [.«处理音频识别声纹区分说话人并显示»] { required := [.«授权», .«使用AI听记»] },
    express .provider .ban .user [.«将声纹特征关联身份信息»] { required := [.«使用AI听记»] },
    express .provider .effect .user [.«收集视频提取转换文本供智能总结»]
      { required := [.«使用AI听记»] }] (sources := [5470])

-- 照片 · 网盘智能搜索时，平台对应的效果为向量存储分析并把照片转机器可读信息
def paragraph_5803 : Clause :=
  clause 5803 "@5803" "deff244697b7fb4e" [
    express .provider .effect .user [.«向量存储分析并把照片转机器可读信息»] { required := [.«网盘智能搜索»] },
    express .provider .ban .user [.«直接处理照片», .«读取存储个人和隐私信息»]
      { required := [.«网盘智能搜索»] }] (sources := [5470])

-- 文档 · 授权且使用AI文档总结时，平台对应的效果为收集处理所选文档特征并生成摘要提纲等
def paragraph_5943 : Clause :=
  clause 5943 "@5943" "b1696099ee3ea5be" [
    express .provider .effect .user [.«收集处理所选文档特征并生成摘要提纲等»]
      { required := [.«授权», .«使用AI文档总结»] }] (sources := [5470])

-- 助手 · 用户可通过文本请求网盘助手服务
def paragraph_6079 : Clause :=
  clause 6079 "@6079" "1d13126d93c3d0ff" [
    express .user .permission .provider [.«通过文本请求网盘助手服务»],
    express .provider .effect .user [.«结合工具和用户文件输出多模态搜索结果»] { required := [.«用户输入查询»] },
    express .provider .effect .user [.«按指令追踪链接更新整理相簿证件发票等»]
      { required := [.«用户指令管理资产»] }] (sources := [5470])

-- 搜索 · 平台对应的效果为自动检索公开链接或上传文档生成答案
def paragraph_6323 : Clause :=
  clause 6323 "@6323" "3a489b1c6965d2d9" [
    express .provider .effect .user [.«自动检索公开链接或上传文档生成答案»],
    express .provider .disclaimer .user [.«第三方链接内容承诺及责任»]]

-- 登录 · 用户可以手机号或第三方账户登录
def paragraph_6498 : Clause :=
  clause 6498 "@6498" "e3f73a500118fd53" [
    express .user .permission .provider [.«以手机号或第三方账户登录»],
    express .user .duty .provider [.«遵守第三方实名规定»] { required := [.«第三方登录»] },
    express .user .duty .provider [.«登录后绑手机完成实名»] { excluded := [.«已绑定手机号»] }]

-- 门槛 · 使用夸克智能时，用户应遵守本规范与具体规则
def paragraph_6633 : Clause :=
  clause 6633 "@6633" "3cdaf1e67743cb62" [
    express .user .duty .provider [.«遵守本规范与具体规则»] { required := [.«使用夸克智能»] },
    express .provider .duty .user [.«在需要注册登录的界面通知»] { required := [.«依法需注册并登录»] },
    express .provider .effect .user [.«无法继续提供该服务»]
      { required := [.«依法需注册并登录»],
        alternatives := [.«拒绝注册», .«拒绝登录»] }]

-- 账号 · 已注册且已登录时，用户可使用夸克智能
def paragraph_6766 : Clause :=
  clause 6766 "@6766" "d16f4208bd989799" [
    express .user .permission .provider [.«使用夸克智能»]
      { required := [.«已注册», .«已登录»] }]
    (needs := ["夸克用户协议@AKK"])

-- 隐私 · 平台应采取合理措施保护隐私
def paragraph_6831 : Clause :=
  clause 6831 "@6831" "dd1b0efcc0471edc" [
    express .provider .duty .user [.«采取合理措施保护隐私»],
    express .provider .ban .user [.«向第三方提供个人隐私信息»] { excluded := [.«用户同意», .«法规另有规定»] },
    express .user .possibility .provider [.«需提供个人信息»]
      { required := [.«使用夸克智能»] }]
    (needs := ["基本隐私政策@AKD", "智能信息处理规则@AKS"])

-- 规范 · 用户承担的责任为使用夸克智能的行为责任
def paragraph_7002 : Clause :=
  clause 7002 "6.1" "1822e4d58e3d1652" [
    express .user .liability .provider [.«使用夸克智能的行为责任»]]

-- 原则 · 使用夸克智能时，用户不得反对宪法基本原则
def paragraph_7066 : Clause :=
  clause 7066 "6.1(1)" "e669c04afcd20959" [
    express .user .ban .provider [.«反对宪法基本原则»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 安全 · 使用夸克智能时，用户不得危害国家安全泄密颠覆分裂
def paragraph_7084 : Clause :=
  clause 7084 "6.1(2)" "9117cc5329f43cd1" [
    express .user .ban .provider [.«危害国家安全泄密颠覆分裂»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 国家 · 使用夸克智能时，用户不得损害国家荣誉利益
def paragraph_7117 : Clause :=
  clause 7117 "6.1(3)" "93175e18ad486cec" [
    express .user .ban .provider [.«损害国家荣誉利益»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 英烈 · 使用夸克智能时，用户不得歪曲丑化亵渎否定英烈事迹精神或侵害其姓名肖像名誉荣誉
def paragraph_7132 : Clause :=
  clause 7132 "6.1(4)" "ed6b2ee3745b60d7" [
    express .user .ban .provider [.«歪曲丑化亵渎否定英烈事迹精神或侵害其姓名肖像名誉荣誉»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 恐怖 · 使用夸克智能时，用户不得宣扬恐怖极端主义或煽动相关活动
def paragraph_7189 : Clause :=
  clause 7189 "6.1(5)" "f53272676f18733c" [
    express .user .ban .provider [.«宣扬恐怖极端主义或煽动相关活动»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 民族 · 使用夸克智能时，用户不得煽动民族仇恨歧视破坏团结
def paragraph_7223 : Clause :=
  clause 7223 "6.1(6)" "307c83a62c5cc395" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 宗教 · 使用夸克智能时，用户不得破坏宗教政策宣扬邪教迷信
def paragraph_7247 : Clause :=
  clause 7247 "6.1(7)" "e151c2c3b20a433c" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 谣言 · 使用夸克智能时，用户不得散布谣言扰乱秩序破坏稳定
def paragraph_7271 : Clause :=
  clause 7271 "6.1(8)" "78debbb2eb840c80" [
    express .user .ban .provider [.«散布谣言扰乱秩序破坏稳定»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 违法 · 使用夸克智能时，用户不得散布淫秽色情赌博暴力凶杀恐怖或教唆犯罪
def paragraph_7295 : Clause :=
  clause 7295 "6.1(9)" "fea6ffac57997cd4" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖或教唆犯罪»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 侵权 · 使用夸克智能时，用户不得侮辱诽谤侵害名誉隐私等权益
def paragraph_7326 : Clause :=
  clause 7326 "6.1(10)" "8822dd103351d48d" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等权益»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 产权 · 使用夸克智能时，用户不得侵害夸克或第三方知识产权商业秘密等权利
def paragraph_7358 : Clause :=
  clause 7358 "6.1(11)" "0560580738046ce0" [
    express .user .ban .provider [.«侵害夸克或第三方知识产权商业秘密等权利»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 审核 · 使用夸克智能时，用户不得无意义信息或刻意用字符组合逃避审核
def paragraph_7391 : Clause :=
  clause 7391 "6.1(12)" "4a6383f5e502cd11" [
    express .user .ban .provider [.«无意义信息或刻意用字符组合逃避审核»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 隐私 · 使用夸克智能时，用户不得未允许偷拍偷录侵害他人权益
def paragraph_7426 : Clause :=
  clause 7426 "6.1(13)" "7eaaff11e630b56f" [
    express .user .ban .provider [.«未允许偷拍偷录侵害他人权益»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 兜底 · 使用夸克智能时，用户不得法律行政法规条例禁止内容
def paragraph_7456 : Clause :=
  clause 7456 "6.1(14)" "3ea45c61772ecab6" [
    express .user .ban .provider [.«法律行政法规条例禁止内容»]
      { required := [.«使用夸克智能»] } (ways := [.scan, .shoot, .make, .upload, .copy, .publish, .distribute, .direct])] (sources := [7002])

-- 信息 · 用户承担的责任为使用夸克智能的行为责任
def paragraph_7480 : Clause :=
  clause 7480 "6.2" "c50fd8b00ea73ca8" [
    express .user .liability .provider [.«使用夸克智能的行为责任»]]

-- 标题 · 使用夸克智能时，用户不得夸张标题与内容严重不符
def paragraph_7539 : Clause :=
  clause 7539 "6.2(1)" "b36a20117c9d278a" [
    express .user .ban .provider [.«夸张标题与内容严重不符»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 营销 · 使用夸克智能时，用户不得未同意广告及垃圾信息
def paragraph_7561 : Clause :=
  clause 7561 "6.2(2)" "2dc1f51f5413df01" [
    express .user .ban .provider [.«未同意广告及垃圾信息»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 炒作 · 使用夸克智能时，用户不得炒作绯闻丑闻劣迹等
def paragraph_7584 : Clause :=
  clause 7584 "6.2(3)" "61378bf7810de0c1" [
    express .user .ban .provider [.«炒作绯闻丑闻劣迹等»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 灾难 · 使用夸克智能时，用户不得不当评述灾害事故等
def paragraph_7601 : Clause :=
  clause 7601 "6.2(4)" "45863dbb2cb84782" [
    express .user .ban .provider [.«不当评述灾害事故等»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 暗示 · 使用夸克智能时，用户不得易致性联想内容
def paragraph_7623 : Clause :=
  clause 7623 "6.2(5)" "eef27481c6b612ed" [
    express .user .ban .provider [.«易致性联想内容»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 不适 · 使用夸克智能时，用户不得血腥惊悚残忍等致身心不适
def paragraph_7647 : Clause :=
  clause 7647 "6.2(6)" "f89d2daf40d0ee0d" [
    express .user .ban .provider [.«血腥惊悚残忍等致身心不适»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 歧视 · 使用夸克智能时，用户不得煽动人群地域等歧视
def paragraph_7670 : Clause :=
  clause 7670 "6.2(7)" "b9897f389bf18f87" [
    express .user .ban .provider [.«煽动人群地域等歧视»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 低俗 · 使用夸克智能时，用户不得宣扬低俗庸俗媚俗
def paragraph_7688 : Clause :=
  clause 7688 "6.2(8)" "4c86303e88098e75" [
    express .user .ban .provider [.«宣扬低俗庸俗媚俗»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 诱导 · 使用夸克智能时，用户不得可能引发未成年人模仿不安全不道德行为或诱导不良嗜好
def paragraph_7706 : Clause :=
  clause 7706 "6.2(9)" "9423f76cd76d0049" [
    express .user .ban .provider [.«可能引发未成年人模仿不安全不道德行为或诱导不良嗜好»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 兜底 · 使用夸克智能时，用户不得其他不利网络生态内容
def paragraph_7748 : Clause :=
  clause 7748 "6.2(10)" "9f847fb653429376" [
    express .user .ban .provider [.«其他不利网络生态内容»]
      { required := [.«使用夸克智能»] } (ways := [.make, .copy, .publish, .distribute])] (sources := [7480])

-- 行为 · 用户承担的责任为使用夸克智能的行为责任
def paragraph_7770 : Clause :=
  clause 7770 "6.3" "a10b6e9501381e89" [
    express .user .liability .provider [.«使用夸克智能的行为责任»]]

-- 竞争 · 使用夸克智能时，用户不得开发服务与公司或关联方可能竞争的应用产品服务模型
def paragraph_7815 : Clause :=
  clause 7815 "6.3(1)" "b73bdd2c942d132f" [
    express .user .ban .provider [.«开发服务与公司或关联方可能竞争的应用产品服务模型»]
      { required := [.«使用夸克智能»] }] (sources := [7770])

-- 冒充 · 使用夸克智能，排除已授权时，用户不得冒充他人或获取服务访问权
def paragraph_7855 : Clause :=
  clause 7855 "6.3(2)" "e8d693ccd5f2a4d0" [
    express .user .ban .provider [.«冒充他人或获取服务访问权»]
      { required := [.«使用夸克智能»],
        excluded := [.«已授权»] }] (sources := [7770])

-- 信息 · 使用夸克智能，排除原用户同意时，用户不得向非原用户显示或提供用户信息
def paragraph_7879 : Clause :=
  clause 7879 "6.3(3)" "c357d960c8b5a86b" [
    express .user .ban .provider [.«向非原用户显示或提供用户信息»]
      { required := [.«使用夸克智能»],
        excluded := [.«原用户同意»] }] (sources := [7770])

-- 误导 · 使用夸克智能时，用户不得欺诈误导含冒充人工生成剽窃及其他违法违规活动
def paragraph_7918 : Clause :=
  clause 7918 "6.3(4)" "5480cf2ff3fffb22" [
    express .user .ban .provider [.«欺诈误导含冒充人工生成剽窃及其他违法违规活动»]
      { required := [.«使用夸克智能»] }] (sources := [7770])

-- 隐私 · 使用夸克智能时，用户不得可能侵害第三方隐私的使用含非法收集披露记录
def paragraph_8002 : Clause :=
  clause 8002 "6.3(5)" "e42540bed64dcb18" [
    express .user .ban .provider [.«可能侵害第三方隐私的使用含非法收集披露记录»]
      { required := [.«使用夸克智能»] }] (sources := [7770])

-- 标识 · 用户不得以新技术应用制作发布传播虚假信息
def paragraph_8115 : Clause :=
  clause 8115 "6.3(6)" "a9757d0a699c1333" [
    express .user .ban .provider [.«以新技术应用制作发布传播虚假信息»],
    express .user .duty .provider [.«显著标识或提示»]
      { required := [.«新技术生成信息»] } (ways := [.publish, .distribute]),
    express .user .ban .provider [.«删除或误导性修改服务所加标识»]] (sources := [7770])

-- 输入 · 用户承担的责任为输入内容责任
def paragraph_8244 : Clause :=
  clause 8244 "6.3(7)" "f834da144851d8da" [
    express .user .liability .provider [.«输入内容责任»],
    express .user .duty .provider [.«确保输入获合法授权且不侵权»],
    express .user .ban .provider [.«输入涉嫌违法不良内容», .«以输入引导或导致生成侵权内容»]] (sources := [7770])

-- 取用 · 全部信息或仅平台保留内容两读，后者为调和明示功能授权的限缩假设
def paragraph_8397 : Clause :=
  clause 8397 "6.3(8)" "809fcb5b84c13f47" [
    express .anyone .ban .provider [.«盗取监视复制传播展示镜像上传下载使用夸克信息内容»]
      { required := [.«夸克内信息»] } (reading := .allServiceData),
    express .anyone .ban .provider [.«盗取监视复制传播展示镜像上传下载使用夸克信息内容»]
      { required := [.«夸克内信息», .«平台保留内容»] } (reading := .reservedData),
    express .user .liability .provider [.«使用夸克智能时行为法律责任»]] (sources := [7770])

-- 审查 · 为履行法定义务时，平台有权审查使用行为信息含输入输出并过滤建违法特征库
def paragraph_8486 : Clause :=
  clause 8486 "6.4" "a5447ed23bc65fbb" [
    express .provider .power .user [.«审查使用行为信息含输入输出并过滤建违法特征库»] { required := [.«为履行法定义务»] },
    express .user .ban .provider [.«恶意对抗安全管理与风险防范»]]

-- 规避 · 用户不得恶意规避检测输入或生成第六点一禁止言论
def paragraph_8621 : Clause :=
  clause 8621 "6.4(1)" "dd1dc787f8191605" [
    express .user .ban .provider [.«恶意规避检测输入或生成第六点一禁止言论»]] (sources := [8486, 7002])

-- 对抗 · 用户不得恶意攻击诱导和投毒
def paragraph_8677 : Clause :=
  clause 8677 "6.4(2)" "53a130cccb9406c2" [
    express .user .ban .provider [.«恶意攻击诱导和投毒»]] (sources := [8486])

-- 去标 · 排除夸克同意时，用户不得擅自去除篡改生成标识
def paragraph_8713 : Clause :=
  clause 8713 "6.4(3)" "dab66cf5f86a140e" [
    express .user .ban .provider [.«擅自去除篡改生成标识»] { excluded := [.«夸克同意»] },
    express .user .ban .provider [.«擅自去除篡改生成标识»] { excluded := [.«有合法正当依据»] }] (sources := [8486])

-- 处置 · 有理由认为利用生成服务违法或有理由认为可能违规时，平台有权自行判断不预告警示限功能停供或终止并追责
def paragraph_8753 : Clause :=
  clause 8753 "6.5" "07c2c07d400426bc" [
    express .provider .power .user [.«自行判断不预告警示限功能停供或终止并追责»]
      { alternatives := [.«有理由认为利用生成服务违法», .«有理由认为可能违规»] }]

-- 权源 · 排除相关权利人依法享有时，平台对应的效果为开发并自有或获许知识产权与相关信息内容
def paragraph_8881 : Clause :=
  clause 8881 "7.1" "0dd921a30075a784" [
    express .provider .effect .user [.«开发并自有或获许知识产权与相关信息内容»] { excluded := [.«相关权利人依法享有»] }]

-- 追责 · 排除夸克或相关权利人书面许可时，用户不得侵犯上述知识产权
def paragraph_9111 : Clause :=
  clause 9111 "7.2" "5be31db132ec37af" [
    express .user .ban .provider [.«侵犯上述知识产权»] { excluded := [.«夸克或相关权利人书面许可»] },
    express .provider .power .user [.«追究擅自侵权责任»] { required := [.«未许可侵权»] }] (sources := [8881])

-- 保留 · 用户对应的效果为使用智能服务不代表获知识产权授权
def paragraph_9176 : Clause :=
  clause 9176 "7.3" "66743573eab18ebb" [
    express .user .effect .provider [.«使用智能服务不代表获知识产权授权»],
    express .user .ban .provider [.«实施侵权行为»] { excluded := [.«书面许可»] }]

-- 权属 · 依法对输入或输出享有权利时，用户对应的效果为输入知识产权归用户或依法享权人
def paragraph_9242 : Clause :=
  clause 9242 "7.4" "0693ce8948736a51" [
    express .user .effect .provider [.«输入知识产权归用户或依法享权人»] { required := [.«依法对输入或输出享有权利»] },
    express .provider .effect .user [.«不主张输出所有权»] { excluded := [.«法律等另有规定»] },
    express .parties .effect .provider [.«输入输出所含既有权益归属不变»] { required := [.«含平台或他人权益»] }]

-- 撤回 · 请求授权与接受协议即授权两读，字面指第十二条第三项，类推投诉方式另计
def paragraph_9471 : Clause :=
  clause 9471 "7.4@9471" "817fba515ba07cd8" [
    express .provider .effect .user [.«请求免费全球长期使用输入和生成内容优化模型体验»],
    express .provider .permission .user [.«免费全球长期使用输入输出优化模型体验»]
      { required := [.«另行授予优化授权»],
        excluded := [.«已撤回优化授权»] } (reading := .requestGrant),
    express .provider .permission .user [.«免费全球长期使用输入输出优化模型体验»]
      { required := [.«接受智能协议»],
        excluded := [.«已撤回优化授权»] } (reading := .impliedGrant),
    express .provider .duty .user [.«严守法规与隐私政策保障用户权益»],
    express .user .duty .provider [.«依第十二条第三项联系»]
      { required := [.«撤销优化授权»] } (reading := .contactAsPrinted),
    express .user .duty .provider [.«类推第十三条第三项联系»]
      { required := [.«撤销优化授权»] } (reading := .complaintByAnalogy)]
    (needs := ["本协议第十二条第三项未见", "本协议第十三条第三项", "基本隐私政策@AKD"])

-- 备案 · 平台对应的效果为声明所用通义千问模型已备案
def paragraph_9608 : Clause :=
  clause 9608 "@9608" "807b8b9aac59364c" [
    express .provider .effect .user [.«声明所用通义千问模型已备案»],
    express .provider .duty .user [.«对AI生成内容添加相应标识»]] (needs := ["人工智能生成合成内容标识办法", "国家标准GB45438"])

-- 默认 · 排除另行申请移除显式标识时，平台应为所有生成内容添加显隐标识
def paragraph_9855 : Clause :=
  clause 9855 "@9855" "3dc28f72404a50ee" [
    express .provider .duty .user [.«为所有生成内容添加显隐标识»] { excluded := [.«另行申请移除显式标识»] }]

-- 显式 · 文字内容且适用默认显式标识时，平台应文本交互界面标明AI生成
def paragraph_9906 : Clause :=
  clause 9906 "@9906" "8f2572ed9828017f" [
    express .provider .duty .user [.«文本交互界面标明AI生成»] { required := [.«文字内容», .«适用默认显式标识»] },
    express .provider .duty .user [.«左下角加清晰AI生成水印且字高不低于最短边百分之五»]
      { required := [.«图片或视频», .«适用默认显式标识»] }] (sources := [9855])

-- 隐式 · 生成图片或视频时，平台应文件元数据嵌入隐式标识
def paragraph_10071 : Clause :=
  clause 10071 "@10071" "2829117b83ddc702" [
    express .provider .duty .user [.«文件元数据嵌入隐式标识»]
      { required := [.«生成图片或视频»] }]
    (needs := ["生成合成内容标识服务提供者编码规则"])

-- 禁改 · 服务默认标识时，用户不得移除遮挡篡改隐藏或试图规避默认显隐标识
def paragraph_10228 : Clause :=
  clause 10228 "@10228" "663b69e6b9a084f6" [
    express .user .ban .provider [.«移除遮挡篡改隐藏或试图规避默认显隐标识»] { required := [.«服务默认标识»] },
    express .user .possibility .provider [.«承担相应法律责任»] { required := [.«破坏服务标识»] }]

-- 选项 · 特定合法应用场景且同意特殊约定时，用户可申请无显式标识内容
def paragraph_10322 : Clause :=
  clause 10322 "@10322" "9d2315bbd2eb2228" [
    express .user .permission .provider [.«申请无显式标识内容»] { required := [.«特定合法应用场景», .«同意特殊约定»] },
    express .user .duty .provider [.«遵守特殊约定»] { required := [.«申请无显式标识内容»] }]

-- 转责 · 申请无显式标识内容且取得无显式标识内容时，用户对应的效果为成为后续使用传播责任主体
def paragraph_10416 : Clause :=
  clause 10416 "@10416" "8062a76456bb776c" [
    express .user .effect .provider [.«成为后续使用传播责任主体»]
      { required := [.«申请无显式标识内容», .«取得无显式标识内容»] }] (sources := [10322])

-- 使用 · 申请无显式标识内容且取得无显式标识内容时，用户承担的责任为使用输出的全部法律责任
def paragraph_10461 : Clause :=
  clause 10461 "(1)" "fdf8ae042f45a11f" [
    express .user .liability .provider [.«使用输出的全部法律责任»]
      { required := [.«申请无显式标识内容», .«取得无显式标识内容»] }] (sources := [10416])

-- 自标 · 申请无显式标识内容且取得无显式标识内容，法规要求标识或行业规范要求标识或平台场景要求标识时，用户应自行按要求加标识使最终用户知晓AI生成
def paragraph_10487 : Clause :=
  clause 10487 "(2)" "345363545873b688" [
    express .user .duty .provider [.«自行按要求加标识使最终用户知晓AI生成»]
      { required := [.«申请无显式标识内容», .«取得无显式标识内容»],
        alternatives := [.«法规要求标识», .«行业规范要求标识», .«平台场景要求标识»] }] (sources := [10416])

-- 限制 · 无显式标识内容时，用户不得误导欺骗公众侵权等非法不当使用
def paragraph_10582 : Clause :=
  clause 10582 "@10582" "4887ee926701c228" [
    express .user .ban .provider [.«误导欺骗公众侵权等非法不当使用»]
      { required := [.«无显式标识内容»] }] (sources := [10322])

-- 赔偿 · 无显式内容使用传播或漏标致投诉索赔诉讼处罚调查时，用户承担的责任为独担全部法律责任
def paragraph_10666 : Clause :=
  clause 10666 "@10666" "68b93417c8608366" [
    express .user .liability .provider [.«独担全部法律责任»] { required := [.«无显式内容使用传播或漏标致投诉索赔诉讼处罚调查»] },
    express .user .duty .provider [.«赔偿平台全部损失»]
      { required := [.«无显式内容使用传播或漏标致投诉索赔诉讼处罚调查»] }] (sources := [10322])

-- 留存 · 申请无显式标识内容时，平台应依法记录申请人信息与相关操作日志并至少保存六个月
def paragraph_10783 : Clause :=
  clause 10783 "@10783" "0893de478823f7a5" [
    express .provider .duty .user [.«依法记录申请人信息与相关操作日志并至少保存六个月»]
      { required := [.«申请无显式标识内容»] }] (sources := [10322])
    (needs := ["人工智能生成合成内容标识办法第九条"])

-- 保留 · 取得无显式标识内容时，平台对应的效果为文件元数据仍含溯源隐式标识
def paragraph_10867 : Clause :=
  clause 10867 "@10867" "a2667092b0496e59" [
    express .provider .effect .user [.«文件元数据仍含溯源隐式标识»]
      { required := [.«取得无显式标识内容»] }] (sources := [10322])

-- 年龄 · 主要面向成年人，未满十八岁另有限定
def paragraph_10922 : Clause :=
  clause 10922 "9.1" "35d842b111a1e484" [
    express .minor .duty .provider [.«与监护人仔细审阅并在指导下使用», .«在监护人指导同意下提供信息»]
      { required := [.«未满十八岁»] },
    express .guardian .duty .provider [.«与未成年人仔细阅读»] { required := [.«未满十八岁»] },
    express .provider .power .user [.«认为注册已获监护人许可»] { required := [.«未成年人注册»] }]

-- 儿童 · 未满十四岁时，未成年人应与监护人预先阅读儿童规则
def paragraph_11052 : Clause :=
  clause 11052 "9.1@11052" "09777351293877e9" [
    express .minor .duty .provider [.«与监护人预先阅读儿童规则»] { required := [.«未满十四岁»] },
    express .guardian .duty .provider [.«与儿童预先阅读儿童规则»] { required := [.«未满十四岁»] },
    express .minor .permission .provider [.«在监护人指导下使用»]
      { required := [.«未满十四岁», .«监护人同意儿童规则»] }]
    (needs := ["儿童规则"])

-- 信息 · 用户被建议慎重展示发布上传输入含未成年人素材
def paragraph_11189 : Clause :=
  clause 11189 "9.2" "611cc64cb8b3ad44" [
    express .user .advice .provider [.«慎重展示发布上传输入含未成年人素材»],
    express .user .duty .provider [.«遵守未保规定»],
    express .user .effect .provider [.«视为已获本人父母及其他监护人同意并允许依约处理»] { required := [.«发布含未成年人信息素材»] }]

-- 处理 · 合理判断可能违法违规或违约时，平台有权制止或处罚
def paragraph_11324 : Clause :=
  clause 11324 "10.1" "d4c5e22c3a916ded" [
    express .provider .power .user [.«制止或处罚»] { required := [.«合理判断可能违法违规或违约»] },
    express .provider .duty .user [.«依法保存违法相关信息并报告»] { required := [.«发生违法行为»] }]

-- 赔偿 · 违约或侵权致第三方损失或维权时，用户承担的责任为第三方损失或投诉索赔维权责任
def paragraph_11398 : Clause :=
  clause 11398 "10.2" "7086d7c87d927b9c" [
    express .user .liability .provider [.«第三方损失或投诉索赔维权责任»] { required := [.«违约或侵权致第三方损失或维权»] },
    express .user .duty .provider [.«赔偿公司或关联公司含和解律师诉讼等一切损失»]
      { required := [.«违约或侵权致第三方损失或维权», .«公司或关联公司先行赔偿或担责»] }]

-- 损失 · 不当行为致公司被投诉索赔或行政处罚时，用户应赔偿公司或关联公司含和解律师诉讼等一切损失
def paragraph_11591 : Clause :=
  clause 11591 "10.3" "91e444889c2df001" [
    express .user .duty .provider [.«赔偿公司或关联公司含和解律师诉讼等一切损失»] { required := [.«不当行为致公司被投诉索赔或行政处罚»] }]

-- 搜索 · 平台声明免于承担智能搜索结果真实准确可靠保证
def paragraph_11706 : Clause :=
  clause 11706 "@11706" "55baf032ee26353f" [
    express .provider .disclaimer .user [.«智能搜索结果真实准确可靠保证»],
    express .provider .effect .user [.«结果仅参考非诊疗解释或建议»],
    express .user .duty .provider [.«评估准确性并在行动前认真考虑咨询专业人士»],
    express .user .advice .provider [.«及时就医遵医嘱»] { required := [.«身体不适»] },
    express .provider .effort .user [.«采取合理措施过滤不当有害内容»],
    express .user .advice .provider [.«及时反馈»] { required := [.«遇模型失误»] },
    express .provider .duty .user [.«及时处理虚假危险偏见信息»] { required := [.«收到相关反馈»] }]

-- 联系 · 注册并接受智能服务时，用户应提供真实有效联系方式
def paragraph_12097 : Clause :=
  clause 12097 "12.1" "1b433c910d158fd7" [
    express .user .duty .provider [.«提供真实有效联系方式»] { required := [.«注册并接受智能服务»] },
    express .user .duty .provider [.«及时更新并保持有效联系»] { required := [.«联系方式变更»] }]

-- 通知 · 平台对应的效果为账号为有效联系方式、向一项或多项联系方式及系统提示弹窗公告等送达
def paragraph_12193 : Clause :=
  clause 12193 "12.2" "3f7c67f2e9c95f10" [
    express .provider .effect .user [.«账号为有效联系方式», .«向一项或多项联系方式及系统提示弹窗公告等送达»],
    express .user .duty .provider [.«及时关注通知»]]

-- 投诉 · 认为产品可能侵权或遇非法虚假内容或遇违反协议行为时，用户可依指引和本协议反馈
def paragraph_12357 : Clause :=
  clause 12357 "13.1" "90fcaa16cf0a8de5" [
    express .user .permission .provider [.«依指引和本协议反馈»]
      { alternatives := [.«认为产品可能侵权», .«遇非法虚假内容», .«遇违反协议行为»] }]
    (needs := ["夸克侵权投诉指引@AKC"])

-- 申诉 · 认为使用受不当限制或作品或智能体遭侵权投诉时，平台应按权利人合理请求处理
def paragraph_12460 : Clause :=
  clause 12460 "13.1@12460" "c3c597e924496197" [
    express .provider .duty .user [.«按权利人合理请求处理»]
      { alternatives := [.«认为使用受不当限制», .«作品或智能体遭侵权投诉»] },
    express .user .permission .provider [.«依指引和本协议反馈»]
      { required := [.«不认可处理结果»] }]
    (needs := ["夸克侵权投诉指引@AKC"])

-- 材料 · 提交书面通知时，用户应提交所列材料
def paragraph_12588 : Clause :=
  clause 12588 "13.2" "0e733fdc529dd680" [
    express .user .duty .provider [.«提交所列材料»] { required := [.«提交书面通知»] }]

-- 主体 · 提交书面通知时，用户应列权利人姓名或名称联系方式地址
def paragraph_12602 : Clause :=
  clause 12602 "13.2(1)" "a7a95bb1ee61e9af" [
    express .user .duty .provider [.«列权利人姓名或名称联系方式地址»]
      { required := [.«提交书面通知»] }] (sources := [12588])

-- 证明 · 提交书面通知时，用户应提供权属证明
def paragraph_12624 : Clause :=
  clause 12624 "13.2(2)" "87e80bec58e5334e" [
    express .user .duty .provider [.«提供权属证明»] { required := [.«提交书面通知»] }] (sources := [12588])

-- 情况 · 提交书面通知时，用户应写明涉嫌侵权具体情况
def paragraph_12642 : Clause :=
  clause 12642 "13.2(3)" "b52c2e4a6d7e28e8" [
    express .user .duty .provider [.«写明涉嫌侵权具体情况»] { required := [.«提交书面通知»] }] (sources := [12588])

-- 定位 · 提交书面通知时，用户应列涉嫌侵权内容网络具体位置
def paragraph_12655 : Clause :=
  clause 12655 "13.2(4)" "268521c43cdc5664" [
    express .user .duty .provider [.«列涉嫌侵权内容网络具体位置»]
      { required := [.«提交书面通知»] }] (sources := [12588])

-- 声明 · 提交书面通知时，用户应声明信息真实准确完整并承担全部法律责任
def paragraph_12677 : Clause :=
  clause 12677 "13.2(5)" "546e71823f51f959" [
    express .user .duty .provider [.«声明信息真实准确完整并承担全部法律责任»]
      { required := [.«提交书面通知»] }] (sources := [12588])

-- 公章 · 提交书面通知且依法成立的机构或组织时，组织应签署时盖公章
def paragraph_12729 : Clause :=
  clause 12729 "13.2(6)" "c1fc03439a9660cb" [
    express .organization .duty .provider [.«签署时盖公章»]
      { required := [.«提交书面通知», .«依法成立的机构或组织»] }] (sources := [12588])

-- 产品 · 用户可经我的设置客服咨询反馈
def paragraph_12771 : Clause :=
  clause 12771 "13.3(1)" "3c8ca3074fdd44e6" [
    express .user .permission .provider [.«经我的设置客服咨询反馈»]]

-- 电话 · 用户可经客服热线反馈
def paragraph_12815 : Clause :=
  clause 12815 "13.3(2)" "e87a30fb39c9b7d2" [
    express .user .permission .provider [.«经客服热线反馈»]]

-- 邮寄 · 用户可寄送合规纸质通知及证明至指定北京夸克法务部
def paragraph_12853 : Clause :=
  clause 12853 "13.3(3)" "2d25439d73f4c8ed" [
    express .user .permission .provider [.«寄送合规纸质通知及证明至指定北京夸克法务部»]]

def agreement : Agreement where
  version := "alibaba-quark-intelligence-cn-73f5112ec5cf37b7"
  operator := "广州市动悦信息技术有限公司及其关联公司"
  clauses := [
    paragraph_33, paragraph_46, paragraph_148, paragraph_311,
    paragraph_533, paragraph_856, paragraph_1121, paragraph_1187,
    paragraph_1255, paragraph_1297, paragraph_1398, paragraph_1452,
    paragraph_1655, paragraph_1711, paragraph_1850, paragraph_1917,
    paragraph_1936, paragraph_2058, paragraph_2070, paragraph_2119,
    paragraph_2182, paragraph_2245, paragraph_2306, paragraph_2371,
    paragraph_2702, paragraph_2813, paragraph_2940, paragraph_2960,
    paragraph_3048, paragraph_3384, paragraph_3495, paragraph_3587,
    paragraph_3607, paragraph_3720, paragraph_3923, paragraph_4036,
    paragraph_4249, paragraph_4267, paragraph_4358, paragraph_4460,
    paragraph_4482, paragraph_4653, paragraph_4843, paragraph_4952,
    paragraph_4978, paragraph_5064, paragraph_5132, paragraph_5392,
    paragraph_5470, paragraph_5503, paragraph_5640, paragraph_5803,
    paragraph_5943, paragraph_6079, paragraph_6323, paragraph_6498,
    paragraph_6633, paragraph_6766, paragraph_6831, paragraph_7002,
    paragraph_7066, paragraph_7084, paragraph_7117, paragraph_7132,
    paragraph_7189, paragraph_7223, paragraph_7247, paragraph_7271,
    paragraph_7295, paragraph_7326, paragraph_7358, paragraph_7391,
    paragraph_7426, paragraph_7456, paragraph_7480, paragraph_7539,
    paragraph_7561, paragraph_7584, paragraph_7601, paragraph_7623,
    paragraph_7647, paragraph_7670, paragraph_7688, paragraph_7706,
    paragraph_7748, paragraph_7770, paragraph_7815, paragraph_7855,
    paragraph_7879, paragraph_7918, paragraph_8002, paragraph_8115,
    paragraph_8244, paragraph_8397, paragraph_8486, paragraph_8621,
    paragraph_8677, paragraph_8713, paragraph_8753, paragraph_8881,
    paragraph_9111, paragraph_9176, paragraph_9242, paragraph_9471,
    paragraph_9608, paragraph_9855, paragraph_9906, paragraph_10071,
    paragraph_10228, paragraph_10322, paragraph_10416, paragraph_10461,
    paragraph_10487, paragraph_10582, paragraph_10666, paragraph_10783,
    paragraph_10867, paragraph_10922, paragraph_11052, paragraph_11189,
    paragraph_11324, paragraph_11398, paragraph_11591, paragraph_11706,
    paragraph_12097, paragraph_12193, paragraph_12357, paragraph_12460,
    paragraph_12588, paragraph_12602, paragraph_12624, paragraph_12642,
    paragraph_12655, paragraph_12677, paragraph_12729, paragraph_12771,
    paragraph_12815, paragraph_12853]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e
