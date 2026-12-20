import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da

open Lean4Terms.Agreements

-- 欢迎 · 以下均为钉钉AI服务
def paragraph_73 : Clause :=
  clause 73 "@73" "f28ec0bb975a9c44" [] (reason := "以下均为钉钉AI服务")

-- 提示 · 用户应阅读理解尤其开通免责使用条款
def paragraph_86 : Clause :=
  clause 86 "@86" "35be5dc567dc82a5" [
    express .user .duty .provider [.«阅读理解尤其开通免责使用条款»],
    express .minor .duty .provider [.«监护陪读同意后用»] { required := [.«未满十八岁»] }]

-- 主体 · 双方对应的效果为钉钉中国和钉钉科技与用户订立
def paragraph_261 : Clause :=
  clause 261 "1" "83447c93122d5423" [
    express .parties .effect .provider [.«钉钉中国和钉钉科技与用户订立»]]

-- 用户 · 双方对应的效果为包括直接间接获取使用组织最终用户及个人
def paragraph_336 : Clause :=
  clause 336 "2" "61758a074430cc9e" [
    express .parties .effect .provider [.«包括直接间接获取使用组织最终用户及个人»]]

-- 范围 · 双方对应的效果为含助理表格搜问应用和听记等标AI功能
def paragraph_416 : Clause :=
  clause 416 "3" "fd1acaf1c9a10345" [
    express .parties .effect .provider [.«含助理表格搜问应用和听记等标AI功能»],
    express .provider .power .user [.«单方改名或新增»],
    express .parties .effect .provider [.«本规则不适用»]
      { alternatives := [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI», .«市场第三方AI»] },
    express .provider .effect .user [.«仅提供第三方模型准入适配»]
      { alternatives := [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI»] },
    express .provider .effect .user [.«仅提供上架分发»] { required := [.«市场第三方AI»] },
    express .parties .priority .provider [.«第三方服务协议隐私依交互所示提供方规则»]
      { alternatives := [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI», .«市场第三方AI»] }
      (takesPriority := ["第1章第3项"])]
    (needs := ["第1章第3项", "炼丹炉协议@ADLA", "第三方条款"])

-- 年龄 · 双方对应的效果为主要适用成年人
def paragraph_913 : Clause :=
  clause 913 "1@913" "67895a1a0c98babb" [
    express .parties .effect .provider [.«主要适用成年人»],
    express .user .duty .provider [.«监护指导陪读同意并陪同使用»]
      { alternatives := [.«未满十八岁», .«智力或精神状况致非完全民事能力»] }]

-- 用途 · 双方对应的效果为移动办公沟通协同和教育学习等
def paragraph_1029 : Clause :=
  clause 1029 "2@1029" "4c7d5f5796e21190" [
    express .parties .effect .provider [.«移动办公沟通协同和教育学习等»]]

-- 授权 · 使用钉钉AI时，用户对应的效果为理解授权自动受托处理个人或企业控制数据
def paragraph_1090 : Clause :=
  clause 1090 "3@1090" "5f886255d8869fe7" [
    express .user .effect .provider [.«理解授权自动受托处理个人或企业控制数据»] { required := [.«使用钉钉AI»] },
    express .provider .duty .user [.«保数据安全并限AI目的范围处理»] { required := [.«使用钉钉AI»] }]

-- 判断 · 用户应自行判断采纳生成内容
def paragraph_1279 : Clause :=
  clause 1279 "4" "ea4b53e3d835ef7b" [
    express .user .duty .provider [.«自行判断采纳生成内容»],
    express .provider .disclaimer .user [.«输入输出准确真实可用安全完整正当责任»],
    express .user .effect .provider [.«同意豁免相关责任»]]

-- 迭代 · 平台对应的效果为不定期共创邀测更新升级
def paragraph_1387 : Clause :=
  clause 1387 "5" "9f14e7aef8accf69" [
    express .provider .effect .user [.«不定期共创邀测更新升级»],
    express .provider .power .user [.«以公告或通知修改中止终止服务»]
      { alternatives := [.«互联网特性», .«法律合规变化», .«监管变化等»] },
    express .provider .disclaimer .user [.«服务变更责任»] { excluded := [.«法律明确另定»] },
    express .provider .effort .user [.«尽量降低变更影响»],
    express .user .permission .provider [.«经客户端客服专属小二或热线咨询»] { required := [.«无法享受服务»] }]

-- 停服 · 排除法律另定或另签协议另约时，平台声明免于承担中止终止责任
def paragraph_1667 : Clause :=
  clause 1667 "6" "99a908783775e396" [
    express .provider .disclaimer .user [.«中止终止责任»] { excluded := [.«法律另定», .«另签协议另约»] },
    express .provider .duty .user [.«法定及另签约定期内保存相关数据»] { alternatives := [.«服务中止», .«服务终止»] }]

-- 状态 · 平台对应的效果为按现状当前功能提供并持续改进关联组织服务
def paragraph_1773 : Clause :=
  clause 1773 "7" "7945712479b4ab1d" [
    express .provider .effect .user [.«按现状当前功能提供并持续改进关联组织服务»],
    express .provider .disclaimer .user [.«无中断无瑕疵保证»],
    express .user .ban .provider [.«因瑕疵更新迭代主张过错或赔偿»]]

-- 价格 · 平台可能改收费标准方式或免费改收费
def paragraph_1901 : Clause :=
  clause 1901 "8" "2a4125215ee7a218" [
    express .provider .possibility .user [.«改收费标准方式或免费改收费»],
    express .provider .duty .user [.«提前在服务页通知公告»] { alternatives := [.«收费变更», .«开始收费»] },
    express .user .permission .provider [.«停用»] { required := [.«不同意变更或付费»] }]

-- 退款 · 购买付费AI服务时，用户应购前核对账号内容价格期限并按指定方式付
def paragraph_2023 : Clause :=
  clause 2023 "9" "a13f6de39c4fdf95" [
    express .user .duty .provider [.«购前核对账号内容价格期限并按指定方式付»] { required := [.«购买付费AI服务»] },
    express .parties .effect .provider [.«所付为虚拟网络商品价非预付存款定金等»],
    express .user .ban .provider [.«要求退款»]
      { excluded := [.«重大瑕疵致完全无法用», .«其他平台重大违约», .«本协议另约», .«法律要求退款»] }]

-- 保护 · 双方对应的效果为保护组织及个人信息为基本原则
def paragraph_2230 : Clause :=
  clause 2230 "1@2230" "f129e13127e27ff4" [
    express .parties .effect .provider [.«保护组织及个人信息为基本原则»],
    express .user .advice .provider [.«查个人信息处理规则»]] (needs := ["钉钉AI信息规则@ADAIP"])

-- 安全 · 平台应采用匹配措施建立制度防不当使用未授权访问泄露
def paragraph_2323 : Clause :=
  clause 2323 "2@2323" "9192e842825e65c0" [
    express .provider .duty .user [.«采用匹配措施建立制度防不当使用未授权访问泄露»]]

-- 共享 · 排除用户同意时，平台不得向第三方共享或披露企业数据或个人信息
def paragraph_2408 : Clause :=
  clause 2408 "3@2408" "77f9aec299ac7051" [
    express .provider .ban .user [.«向第三方共享或披露企业数据或个人信息»]
      { excluded := [.«用户同意»] }]
    (needs := ["钉钉隐私权政策@ADPZ"])

-- 委托 · 受托处理AI组织控制数据时，平台应仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出
def paragraph_2489 : Clause :=
  clause 2489 "4@2489" "9631e7f9193b0aaf" [
    express .provider .duty .user [.«仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出»]
      { required := [.«受托处理AI组织控制数据»] }]
    (needs := ["委托处理协议@ADDP"])

-- 禁止 · 创建AI时，用户不得以不当设定知识技能诱导他人制作复制发布下列违法信息
def paragraph_2862 : Clause :=
  clause 2862 "@2862" "fe7ef18a2bf1bad4" [
    express .user .ban .provider [.«以不当设定知识技能诱导他人制作复制发布下列违法信息»] { required := [.«创建AI»] }]

-- 原则 · 用户不得反对宪法基本原则内容
def paragraph_2963 : Clause :=
  clause 2963 "1)" "6ada8d5c692c16b6" [
    express .user .ban .provider [.«反对宪法基本原则内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 国安 · 用户不得危国安泄密颠覆分裂内容
def paragraph_2980 : Clause :=
  clause 2980 "2)" "497da6bdbf44b25d" [
    express .user .ban .provider [.«危国安泄密颠覆分裂内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 利益 · 用户不得损害国家荣誉利益内容
def paragraph_3012 : Clause :=
  clause 3012 "3)" "d6a2ac0ef981c668" [
    express .user .ban .provider [.«损害国家荣誉利益内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 英烈 · 用户不得歪曲亵渎或侵害英烈权益
def paragraph_3026 : Clause :=
  clause 3026 "4)" "a995d6604ea3e6c7" [
    express .user .ban .provider [.«歪曲亵渎或侵害英烈权益»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 恐怖 · 用户不得宣扬煽动恐怖极端内容
def paragraph_3082 : Clause :=
  clause 3082 "5)" "30da73a73f5bb538" [
    express .user .ban .provider [.«宣扬煽动恐怖极端内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 团结 · 用户不得煽恨歧视破坏民族团结内容
def paragraph_3115 : Clause :=
  clause 3115 "6)" "b93e3aa0462dab76" [
    express .user .ban .provider [.«煽恨歧视破坏民族团结内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 宗教 · 用户不得破坏宗教政策邪教迷信内容
def paragraph_3138 : Clause :=
  clause 3138 "7)" "01ccbc09f6532ca4" [
    express .user .ban .provider [.«破坏宗教政策邪教迷信内容»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«遵守宗教信息规范»]
      { required := [.«涉及宗教内容»] }] (sources := [2862])
    (needs := ["互联网宗教信息服务规范"])

-- 秩序 · 用户不得谣言扰乱经济社会秩序内容
def paragraph_3184 : Clause :=
  clause 3184 "8)" "bc6cdded1efa0cbe" [
    express .user .ban .provider [.«谣言扰乱经济社会秩序内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 违法 · 用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪内容
def paragraph_3205 : Clause :=
  clause 3205 "9)" "3b2972f136151db7" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 侵权 · 用户不得侮辱诽谤侵害名誉个资知产商业秘密等内容
def paragraph_3235 : Clause :=
  clause 3235 "10)" "166bf45d12c0cc5a" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉个资知产商业秘密等内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 其他 · 用户不得其他法律禁止或违反七条底线内容
def paragraph_3287 : Clause :=
  clause 3287 "11)" "e1bb4c7d9490eb2f" [
    express .user .ban .provider [.«其他法律禁止或违反七条底线内容»] (ways := [.make, .copy, .publish])] (sources := [2862])

-- 例外 · 行为限制逐项排除法律允许或书面许可
def paragraph_3372 : Clause :=
  clause 3372 "@3372" "bb99c670790d3178" [] (reason := "行为限制逐项排除法律允许或书面许可")

-- 冒充 · 排除法律允许或钉钉书面许可时，用户不得提交发布虚假信息冒充利用他人名义
def paragraph_3408 : Clause :=
  clause 3408 "1)@3408" "dee444fad859aa9a" [
    express .user .ban .provider [.«提交发布虚假信息冒充利用他人名义»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 分享 · 排除法律允许或钉钉书面许可时，用户不得诱导点击链接或分享
def paragraph_3433 : Clause :=
  clause 3433 "2)@3433" "43376ed77c53e0f5" [
    express .user .ban .provider [.«诱导点击链接或分享»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 欺骗 · 排除法律允许或钉钉书面许可时，用户不得虚构隐瞒误导欺骗
def paragraph_3455 : Clause :=
  clause 3455 "3)@3455" "89ef952dd60e9d12" [
    express .user .ban .provider [.«虚构隐瞒误导欺骗»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 权益 · 排除法律允许或钉钉书面许可时，用户不得侵害名誉肖像知产商业秘密等权益
def paragraph_3477 : Clause :=
  clause 3477 "4)@3477" "a134624eee118ed9" [
    express .user .ban .provider [.«侵害名誉肖像知产商业秘密等权益»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 推广 · 排除法律允许或钉钉书面许可时，用户不得借账号和功能推广互推
def paragraph_3508 : Clause :=
  clause 3508 "5)@3508" "ca868e56d9b64508" [
    express .user .ban .provider [.«借账号和功能推广互推»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 活动 · 排除法律允许或钉钉书面许可时，用户不得借账号软件或服务违法犯罪
def paragraph_3542 : Clause :=
  clause 3542 "6)@3542" "bfdb59a267c1b002" [
    express .user .ban .provider [.«借账号软件或服务违法犯罪»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 工具 · 排除法律允许或钉钉书面许可时，用户不得不论商业目的制作发布运营传播相关方法工具
def paragraph_3570 : Clause :=
  clause 3570 "7)@3570" "5ee40a5aa27a01ef" [
    express .user .ban .provider [.«不论商业目的制作发布运营传播相关方法工具»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 兜底 · 排除法律允许或钉钉书面许可时，用户不得违法侵权干扰运营或未明示授权行为
def paragraph_3623 : Clause :=
  clause 3623 "8)@3623" "cf1bbe46c952d9ef" [
    express .user .ban .provider [.«违法侵权干扰运营或未明示授权行为»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [3372])

-- 添加 · 生成内容时，平台应添加对应生成标识
def paragraph_3685 : Clause :=
  clause 3685 "@3685" "b4439ea1605a94ff" [
    express .provider .duty .user [.«添加对应生成标识»] { required := [.«生成内容»] },
    express .provider .duty .user [.«默认添加显式标识»]
      { required := [.«生成内容»],
        excluded := [.«另行申请移除显式标识»] },
    express .provider .duty .user [.«元数据加隐式标识»]
      { required := [.«生成图片等内容»] }]
    (needs := ["生成合成内容标识办法"])

-- 保护 · 用户不得技术删除篡改隐匿深度合成标识
def paragraph_3944 : Clause :=
  clause 3944 "@3944" "69f4755b7cefd76e" [
    express .user .ban .provider [.«技术删除篡改隐匿深度合成标识»],
    express .user .duty .provider [.«合理位置显著提示合成»] { required := [.«可能致公众混淆误认»] }]

-- 无标 · 特定场景可提供时，平台对应的效果为提供获取无显式内容选项
def paragraph_4071 : Clause :=
  clause 4071 "@4071" "0879d384c3906f79" [
    express .provider .effect .user [.«提供获取无显式内容选项»] { required := [.«特定场景可提供»] },
    express .user .effect .provider [.«作出以下承诺»] { required := [.«申请并取得无显式内容»] }]

-- 使用 · 申请并取得无显式内容时，用户承担的责任为承担使用全部法律责任
def paragraph_4155 : Clause :=
  clause 4155 "(2)(1)" "ec26fd93b27e0c4f" [
    express .user .liability .provider [.«承担使用全部法律责任»]
      { required := [.«申请并取得无显式内容»] }] (sources := [4071])

-- 补标 · 申请并取得无显式内容，法规要求标识或行业要求标识或平台或场景要求标识时，用户应自行标识确保最终用户知情
def paragraph_4181 : Clause :=
  clause 4181 "(2)(2)" "27f313b95a105e29" [
    express .user .duty .provider [.«自行标识确保最终用户知情»]
      { required := [.«申请并取得无显式内容»],
        alternatives := [.«法规要求标识», .«行业要求标识», .«平台或场景要求标识»] }] (sources := [4071])

-- 赔偿 · 用户应阅读理解标识要求
def paragraph_4263 : Clause :=
  clause 4263 "@4263" "806fbe35258ad5cd" [
    express .user .duty .provider [.«阅读理解标识要求»],
    express .user .ban .provider [.«用无显式内容误导欺骗侵权等»],
    express .user .liability .provider [.«独担全部责任并赔钉钉全部损失»]
      { required := [.«无显式内容使用传播或未标识引起投诉诉讼索赔调查处罚»] }]

-- 知识 · 已创建AI时，双方可能知识及数据源内容可向使用者公开
def paragraph_4480 : Clause :=
  clause 4480 "4(1)" "a0860e7de6550b5e" [
    express .parties .possibility .provider [.«知识及数据源内容可向使用者公开»] { required := [.«已创建AI»] },
    express .user .duty .provider [.«保证知识不侵权», .«确认对外披露已获审批»] { required := [.«知识含组织内部信息»] },
    express .user .duty .provider [.«保证知识不侵权»] { required := [.«提交知识»] },
    express .user .duty .provider [.«确认匿名或获相关人单独同意»] { required := [.«所交知识含第三方个人信息»] }]

-- 禁止 · 用户不得经知识技能引导非法链接调用未备案模型或外传敏感数据
def paragraph_4674 : Clause :=
  clause 4674 "4(2)" "4ca3183ce402559b" [
    express .user .ban .provider [.«经知识技能引导非法链接调用未备案模型或外传敏感数据»]]

-- 市场 · 计划在市场发布助理时，用户应理解同意市场审核标准
def paragraph_4737 : Clause :=
  clause 4737 "@4737" "895e374595db9357" [
    express .user .duty .provider [.«理解同意市场审核标准»]
      { required := [.«计划在市场发布助理»] }]
    (needs := ["钉钉AI助理市场审核标准"])

-- 举报 · 双方对应的效果为上传生成发布传输为用户行为
def paragraph_4803 : Clause :=
  clause 4803 "1@4803" "af3335b630d267a6" [
    express .parties .effect .provider [.«上传生成发布传输为用户行为»],
    express .provider .power .user [.«依法审查输入输出»],
    express .provider .power .user [.«屏蔽断开删除内容»] { alternatives := [.«使用规范所列违法信息», .«使用规范所列不良信息»] },
    express .provider .power .user [.«屏蔽断开删除内容», .«处置账号», .«向监管机关报告»]
      { required := [.«收到举报», .«核实认定违规或违反本规则»] },
    express .user .duty .provider [.«依法赔全部损失»]
      { required := [.«违法违规或违约致钉钉受损»] }]
    (needs := ["钉钉服务协议@ADD"])

-- 使用 · 使用或观赏或分享或转载转发转述时，用户应独立判断合法使用
def paragraph_5061 : Clause :=
  clause 5061 "2@5061" "d7fb78fc0ca95b92" [
    express .user .duty .provider [.«独立判断合法使用»]
      { alternatives := [.«使用», .«观赏», .«分享», .«转载转发转述»] },
    express .provider .disclaimer .user [.«使用致本人或第三方损害»] { excluded := [.«法律另定»] }]

-- 权力 · 平台无须处理违法违规内容
def paragraph_5161 : Clause :=
  clause 5161 "3@5161" "6b866db2559c3ccd" [
    express .provider .noDuty .user [.«处理违法违规内容»],
    express .provider .disclaimer .user [.«及时发现或处理保证»]]

-- 内购 · 使用内购产品服务，排除法律另定时，平台声明免于承担间接后果惩戒偶然特殊刑罚性损害
def paragraph_5224 : Clause :=
  clause 5224 "4@5224" "d324e9ba320d5e2c" [
    express .provider .disclaimer .user [.«间接后果惩戒偶然特殊刑罚性损害»]
      { required := [.«使用内购产品服务»],
        excluded := [.«法律另定»] }]

-- 效力 · 双方对应的效果为为钉钉协议政策组成部分同等效力
def paragraph_5298 : Clause :=
  clause 5298 "4@5298" "5f86715414cde236" [
    express .parties .effect .provider [.«为钉钉协议政策组成部分同等效力»],
    express .parties .effect .provider [.«依钉钉服务协议及隐私处理»]
      { required := [.«本规则未约定»] }]
    (needs := ["钉钉服务协议@ADD", "钉钉隐私权政策@ADPZ"])

def agreement : Agreement where
  version := "alibaba-dingtalk-ai-cn-f9cc37da76db97a3"
  operator := "钉钉（中国）信息技术有限公司和钉钉科技有限公司"
  clauses := [
    paragraph_73, paragraph_86, paragraph_261, paragraph_336,
    paragraph_416, paragraph_913, paragraph_1029, paragraph_1090,
    paragraph_1279, paragraph_1387, paragraph_1667, paragraph_1773,
    paragraph_1901, paragraph_2023, paragraph_2230, paragraph_2323,
    paragraph_2408, paragraph_2489, paragraph_2862, paragraph_2963,
    paragraph_2980, paragraph_3012, paragraph_3026, paragraph_3082,
    paragraph_3115, paragraph_3138, paragraph_3184, paragraph_3205,
    paragraph_3235, paragraph_3287, paragraph_3372, paragraph_3408,
    paragraph_3433, paragraph_3455, paragraph_3477, paragraph_3508,
    paragraph_3542, paragraph_3570, paragraph_3623, paragraph_3685,
    paragraph_3944, paragraph_4071, paragraph_4155, paragraph_4181,
    paragraph_4263, paragraph_4480, paragraph_4674, paragraph_4737,
    paragraph_4803, paragraph_5061, paragraph_5161, paragraph_5224,
    paragraph_5298]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da
