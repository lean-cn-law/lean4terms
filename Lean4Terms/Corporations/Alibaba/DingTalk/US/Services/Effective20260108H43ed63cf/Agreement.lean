import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf

open Lean4Terms.Agreements

-- 欢迎 · 国际服务入口
def paragraph_130 : Clause :=
  clause 130 "@130" "83787494ed9fe886" [] (reason := "国际服务入口")

-- 审阅 · 使用前时，用户被建议重点阅读粗体免责及争议适法等条款
def paragraph_164 : Clause :=
  clause 164 "@164" "50117bd334fdaf46" [
    express .user .advice .provider [.«重点阅读粗体免责及争议适法等条款»] { required := [.«使用前»] }]

-- 当事人 · 双方对应的效果为用户指最终使用人且平台为对应签约实体
def paragraph_572 : Clause :=
  clause 572 "@572" "4c515831a3087648" [
    express .parties .effect .provider [.«用户指最终使用人且平台为对应签约实体»]]

-- 承诺 · 提供申请资料或注册或使用服务或完成注册或激活时，用户对应的效果为保证理解接受并受约束
def paragraph_792 : Clause :=
  clause 792 "@792" "31dce4f4437f08c1" [
    express .user .effect .provider [.«保证理解接受并受约束»]
      { alternatives := [.«提供申请资料», .«注册或使用服务», .«完成注册或激活»] },
    express .user .duty .provider [.«遵守协议»],
    express .user .ban .provider [.«以未读未获答复等主张无效撤销»],
    express .user .permission .provider [.«在应用设置查最新版»]]

-- 对象 · 取注册使用路径，不以访问地点替代
def paragraph_1569 : Clause :=
  clause 1569 "@1569" "821de3d79a95c1d2" [
    express .parties .effect .provider [.«适用国际版服务条款»]
      { excluded := [.«以加86号码注册»],
        alternatives := [.«非加86号码注册并使用», .«邮箱注册并使用»] },
    express .provider .effect .user [.«视为大陆钉钉提供相应服务»]
      { required := [.«以加86号码注册»] }]
    (needs := ["钉钉服务协议@ADD", "钉钉隐私政策@ADPZ"])

-- 修订 · 七日与另行告知的生效推断分列
def paragraph_2229 : Clause :=
  clause 2229 "@2229" "e090b3c2ad740112" [
    express .provider .power .user [.«更改协议或增加使用条件»],
    express .provider .effect .user [.«更新时间和正式生效日分开»],
    express .user .advice .provider [.«定期查阅协议»],
    express .provider .duty .user [.«至少提前七日通知»] { required := [.«平台认为变更重大»] },
    express .user .permission .provider [.«接受变更或终止账户»] { required := [.«协议变更»] },
    express .user .effect .provider [.«接受修订»]
      { alternatives := [.«公布变更七日后继续使用», .«接到重大变更通知后继续使用»] },
    express .user .ban .provider [.«使用服务»] { alternatives := [.«不理解协议», .«不同意协议»] }]

-- 拒绝 · 违反服务条款或平台认定妨碍他人使用或平台认定侵害他人权利时，平台有权拒绝访问
def paragraph_3298 : Clause :=
  clause 3298 "@3298" "dca8d69c7e6036f9" [
    express .provider .power .user [.«拒绝访问»]
      { alternatives := [.«违反服务条款», .«平台认定妨碍他人使用», .«平台认定侵害他人权利»] }]

-- 定义 · 上下文另有需要或另行定义时除外
def paragraph_3556 : Clause :=
  clause 3556 "@3556" "147cf4cb4e7d4517" [] (reason := "上下文另有需要或另行定义时除外")

-- 账号 · 平台对应的效果为账号为访问或使用服务而建立
def paragraph_3709 : Clause :=
  clause 3709 "1.1" "c6c2c35bf73987f2" [
    express .provider .effect .user [.«账号为访问或使用服务而建立»]] (sources := [3556])

-- 管理 · 平台对应的效果为管理员账号为供企业使用带管理权限的账号
def paragraph_3794 : Clause :=
  clause 3794 "1.2" "79d9460f04d22653" [
    express .provider .effect .user [.«管理员账号为供企业使用带管理权限的账号»]] (sources := [3556])

-- 适用法 · 以本人受约束的规范与有权机构决定为限，含反洗钱及反恐融资
def paragraph_3901 : Clause :=
  clause 3901 "1.3" "9c146972d6ccfcfe" [] (sources := [3556]) (reason := "以本人受约束的规范与有权机构决定为限，含反洗钱及反恐融资")

-- 应用 · 平台对应的效果为应用包括品牌软件及网页版本
def paragraph_4720 : Clause :=
  clause 4720 "1.4" "dc7c634e782799de" [
    express .provider .effect .user [.«应用包括品牌软件及网页版本»]] (sources := [3556])

-- 内容 · 平台对应的效果为内容含信息数据消息视听文件图片文档等
def paragraph_4816 : Clause :=
  clause 4816 "1.5" "517f6bd22b0c7026" [
    express .provider .effect .user [.«内容含信息数据消息视听文件图片文档等»]] (sources := [3556])

-- 应用中心 · 用户可在应用中心安装或访问第三方应用
def paragraph_5012 : Clause :=
  clause 5012 "1.6" "4da85c8874e9cc8b" [
    express .user .permission .provider [.«在应用中心安装或访问第三方应用»]] (sources := [3556])

-- 组织 · 组织可建立管理组织架构员工部门层级
def paragraph_5133 : Clause :=
  clause 5133 "1.7" "bf1b03a8f6283df4" [
    express .organization .permission .provider [.«建立管理组织架构员工部门层级»],
    express .user .permission .provider [.«沟通协作»] { required := [.«组织成员»] },
    express .administrator .permission .organization [.«管理人员权限及自动流程»]] (sources := [3556])

-- 标识 · 平台对应的效果为账号有唯一登录标识
def paragraph_5756 : Clause :=
  clause 5756 "1.8" "201c33f76c433bae" [
    express .provider .effect .user [.«账号有唯一登录标识»]] (sources := [3556])

-- 隐私 · 以设置内适用隐私政策为准
def paragraph_5860 : Clause :=
  clause 5860 "1.9" "0c1ad594a9021ca5" [] (sources := [3556]) (needs := ["DingTalk隐私政策@ADPU"]) (reason := "以设置内适用隐私政策为准")

-- 服务 · 平台对应的效果为服务含产品应用主页开放平台应用中心及智能设备相关功能
def paragraph_6042 : Clause :=
  clause 6042 "1.10" "c5ef558f8dddebc9" [
    express .provider .effect .user [.«服务含产品应用主页开放平台应用中心及智能设备相关功能»]] (sources := [3556])

-- 知产 · 定义涉及各地权利存续期间的各项权利
def paragraph_6297 : Clause :=
  clause 6297 "1.11" "889505c8aad5c740" [] (sources := [3556]) (reason := "定义涉及各地权利存续期间的各项权利")

-- 种类 · 含注册和未注册权利、申请、专利商标软件著作权精神权利商业秘密等
def paragraph_6395 : Clause :=
  clause 6395 "1.11.a" "95b9ca8faccc6b78" [] (sources := [6297]) (reason := "含注册和未注册权利、申请、专利商标软件著作权精神权利商业秘密等")

-- 扩展 · 包括安全商业工业科学文学艺术等智力活动权利
def paragraph_6967 : Clause :=
  clause 6967 "1.11.b" "df9154655eb6dae5" [] (sources := [6297]) (reason := "包括安全商业工业科学文学艺术等智力活动权利")

-- 许可 · 含基于许可同意命令法规等就首项享有的权利
def paragraph_7172 : Clause :=
  clause 7172 "1.11.c" "4ddc5714b115cef0" [] (sources := [6297, 6395]) (reason := "含基于许可同意命令法规等就首项享有的权利")

-- 同类 · 扩展至目前和未来类似的第一和第三类权利
def paragraph_7291 : Clause :=
  clause 7291 "1.11.d" "b25e0a15411e61c2" [] (sources := [6297, 6395, 7172]) (reason := "扩展至目前和未来类似的第一和第三类权利")

-- 诉权 · 含就前列权利侵权起诉的权利
def paragraph_7428 : Clause :=
  clause 7428 "1.11.e" "ca844a5c0d3378e1" [] (sources := [6297]) (reason := "含就前列权利侵权起诉的权利")

-- 损失 · 平台对应的效果为损失含责任成本费用直接间接后果利润商誉利息罚金及全额律师等费用
def paragraph_7498 : Clause :=
  clause 7498 "1.12" "78b00e13552825cc" [
    express .provider .effect .user [.«损失含责任成本费用直接间接后果利润商誉利息罚金及全额律师等费用»]] (sources := [3556])

-- 成员 · 加入特定钉钉组织时，用户对应的效果为属成员
def paragraph_7811 : Clause :=
  clause 7811 "1.13" "8efc3350797353c0" [
    express .user .effect .provider [.«属成员»] { required := [.«加入特定钉钉组织»] }] (sources := [3556])

-- 个人信息 · 以电子等方式记录且涉及已识别或可识别自然人，排除已匿名化时，平台对应的效果为属个人数据
def paragraph_7890 : Clause :=
  clause 7890 "1.14" "a932070c047447ff" [
    express .provider .effect .user [.«属个人数据»]
      { required := [.«以电子等方式记录», .«涉及已识别或可识别自然人»],
        excluded := [.«已匿名化»] }] (sources := [3556])

-- 发布商 · 第三方服务任一部分提供人
def paragraph_8106 : Clause :=
  clause 8106 "1.15" "0cae2ecad745cc4a" [] (sources := [3556]) (reason := "第三方服务任一部分提供人")

-- 服务商条款 · 依第九节定义
def paragraph_8187 : Clause :=
  clause 8187 "1.16" "3d37e123056f9f6f" [] (sources := [3556]) (needs := ["第三方服务条款"]) (reason := "依第九节定义")

-- 第三方服务 · 依第九节界定
def paragraph_8260 : Clause :=
  clause 8260 "1.17" "95ae590168a15991" [] (sources := [3556]) (needs := ["第九节"]) (reason := "依第九节界定")

-- 用户内容 · 用户对应的效果为上传导入发布或传入传经内容属自愿提供
def paragraph_8342 : Clause :=
  clause 8342 "1.18" "ffd127c6ab42c805" [
    express .user .effect .provider [.«上传导入发布或传入传经内容属自愿提供»]] (sources := [3556])

-- 权属 · 另见两项保留
def paragraph_8645 : Clause :=
  clause 8645 "2.1" "32514965baf4bf6c" [
    express .user .effect .provider [.«依法尽量保有内容权属», .«保留创作材料权属»],
    express .provider .effect .user [.«不主张用户内容所有权»]] (sources := [4816])

-- 限制 · 用户对应的效果为权属受本协议义务和第三方权利约束
def paragraph_8996 : Clause :=
  clause 8996 "2.1.a" "7042b652cb13eb9c" [
    express .user .effect .provider [.«权属受本协议义务和第三方权利约束»]] (sources := [8645])

-- 样本 · 使用免费样本时，用户可仅个人使用平台免费样本
def paragraph_9104 : Clause :=
  clause 9104 "2.1.b" "30c0eaf238de168a" [
    express .user .permission .provider [.«仅个人使用平台免费样本»] { required := [.«使用免费样本»] },
    express .user .ban .provider [.«商用免费样本及其创作物»] { required := [.«使用免费样本»] }] (sources := [8645])

-- 许可 · 翻转授权方向，平台所得非独占全球免费已付清可转让可再许可不可撤销，限以下目的，终止另查末项
def paragraph_9304 : Clause :=
  clause 9304 "2.2" "54bd63f7fd7fc500" [
    express .provider .permission .user [.«复制展示上传表演分发存储修改衍生及其他使用», .«转让及再许可所获内容许可»]
      { required := [.«用户上传内容», .«适用法容许», .«协议存续»],
        alternatives := [.«运营维护提供更新改善服务», .«履行法定义务或响应政府要求», .«履行本协议权义»] },
    express .provider .effect .user [.«取得全球免费已付清非独占可转让可再许可不可撤销的目的限定许可»]
      { required := [.«用户上传内容», .«适用法容许»] }]

-- 运营 · 运营维护提供更新改善服务时，平台对应的效果为属上传许可允许目的
def paragraph_9700 : Clause :=
  clause 9700 "2.2.(a)" "981576543699efd0" [
    express .provider .effect .user [.«属上传许可允许目的»]
      { required := [.«运营维护提供更新改善服务»] }] (sources := [9304])

-- 法定 · 履行法定义务或响应政府要求时，平台对应的效果为属上传许可允许目的
def paragraph_9786 : Clause :=
  clause 9786 "2.2.(b)" "8e2eac5e181d4e77" [
    express .provider .effect .user [.«属上传许可允许目的»]
      { required := [.«履行法定义务或响应政府要求»] }] (sources := [9304])

-- 存续 · 履行本协议权义时，平台对应的效果为属上传许可允许目的
def paragraph_9850 : Clause :=
  clause 9850 "2.2.(c)" "57498583267b71b1" [
    express .provider .effect .user [.«属上传许可允许目的»] { required := [.«履行本协议权义»] },
    express .provider .effect .user [.«上传内容许可存续»]
      { required := [.«协议终止», .«已有上传内容许可»],
        alternatives := [.«法律要求保留内容», .«解决争议或履约所需有限内容», .«平台为改善服务将内容去标识匿名汇总后生成的分析数据»] }] (sources := [9304])

-- 保证 · 用户上传内容时，用户承担的责任为对上传内容负责
def paragraph_10305 : Clause :=
  clause 10305 "2.3" "70ebcdb8fbd98b53" [
    express .user .liability .provider [.«对上传内容负责»] { required := [.«用户上传内容»] },
    express .user .duty .provider [.«确保符合本协议和适用法律»] { required := [.«用户上传内容»] }]

-- 准确 · 用户上传内容时，用户应保证准确无欺诈误导
def paragraph_10510 : Clause :=
  clause 10510 "2.3.a" "96b6597e2a899bf8" [
    express .user .duty .provider [.«保证准确无欺诈误导»] { required := [.«用户上传内容»] }] (sources := [10305])

-- 合法 · 用户上传内容时，用户应保证不违反条款且不侵害第三人权利
def paragraph_10559 : Clause :=
  clause 10559 "2.3.b" "b45c3e5233f60869" [
    express .user .duty .provider [.«保证不违反条款且不侵害第三人权利»]
      { required := [.«用户上传内容»] }] (sources := [10305])

-- 损害 · 用户上传内容时，用户应保证不伤害任何主体
def paragraph_10671 : Clause :=
  clause 10671 "2.3.c" "e6fc116bd6519515" [
    express .user .duty .provider [.«保证不伤害任何主体»] { required := [.«用户上传内容»] }] (sources := [10305])

-- 免责 · 平台声明免于承担本人或其他人提交内容责任
def paragraph_10721 : Clause :=
  clause 10721 "2.3@10721" "31d10edd97057b63" [
    express .provider .disclaimer .user [.«本人或其他人提交内容责任»]]

-- 审查 · 平台无须监看上传内容
def paragraph_10807 : Clause :=
  clause 10807 "2.4" "607bdcfabb1963f2" [
    express .provider .noDuty .user [.«监看上传内容»],
    express .provider .power .user [.«随时自行筛查上传内容»],
    express .provider .power .user [.«删除或拒收内容»] { alternatives := [.«平台认定违反条款», .«平台认定其他不可接受或不当»] }]

-- 保留披露 · 适用法要求时，平台可保留或披露内容
def paragraph_11192 : Clause :=
  clause 11192 "2.5" "e862413914d35cd6" [
    express .provider .permission .user [.«保留或披露内容»] { required := [.«适用法要求»] },
    express .provider .permission .user [.«保留或披露内容»]
      { required := [.«善意相信具有合理必要性»],
        alternatives := [.«遵守法律程序法规或政府要求», .«执行服务条款», .«响应第三方侵权主张», .«保护平台用户公众的权利财产或人身安全»] }]

-- 法律 · 遵守法律程序法规或政府要求时，平台对应的效果为属保留披露目的
def paragraph_11443 : Clause :=
  clause 11443 "2.5.a" "5eac3c1d927aa517" [
    express .provider .effect .user [.«属保留披露目的»]
      { required := [.«遵守法律程序法规或政府要求»] }] (sources := [11192])

-- 执行 · 执行服务条款时，平台对应的效果为属保留披露目的
def paragraph_11513 : Clause :=
  clause 11513 "2.5.b" "7c1fa2b7600c5278" [
    express .provider .effect .user [.«属保留披露目的»] { required := [.«执行服务条款»] }] (sources := [11192])

-- 索赔 · 响应第三方侵权主张时，平台对应的效果为属保留披露目的
def paragraph_11537 : Clause :=
  clause 11537 "2.5.c" "d6ac6fe56563dc63" [
    express .provider .effect .user [.«属保留披露目的»]
      { required := [.«响应第三方侵权主张»] }] (sources := [11192])

-- 保护 · 保护平台用户公众的权利财产或人身安全时，平台对应的效果为属保留披露目的
def paragraph_11616 : Clause :=
  clause 11616 "2.5.d" "2493d9c2d7f2b5dc" [
    express .provider .effect .user [.«属保留披露目的»]
      { required := [.«保护平台用户公众的权利财产或人身安全»] }] (sources := [11192])

-- 服务 · 平台对应的效果为拥有并保留服务全部权益
def paragraph_11737 : Clause :=
  clause 11737 "3.1" "8f901c01c5b8b438" [
    express .provider .effect .user [.«拥有并保留服务全部权益»]]

-- 许可 · 依本协议时，用户可非独占有限个人许可在个人移动通信设备安装使用应用
def paragraph_11825 : Clause :=
  clause 11825 "3.2" "902d47d8cbee9efd" [
    express .user .permission .provider [.«非独占有限个人许可在个人移动通信设备安装使用应用»] { required := [.«依本协议»] },
    express .user .ban .provider [.«转让或再许可应用许可»],
    express .provider .effect .user [.«许可不转让平台知识产权», .«保留未明示授权权利»],
    express .user .duty .provider [.«事先取得书面同意»] { required := [.«拟行使未明示授权权利»] }]

-- 更新 · 平台无须提供适配增强修改更新修复升级或新版
def paragraph_12366 : Clause :=
  clause 12366 "3.3" "ad561bcd5a304626" [
    express .provider .noDuty .user [.«提供适配增强修改更新修复升级或新版»]]

-- 限制 · 以下限制适用应用及其任一部分
def paragraph_12707 : Clause :=
  clause 12707 "3.4" "205180c49a304287" [] (reason := "以下限制适用应用及其任一部分")

-- 复制 · 用户不得复制出售转让再许可分发传送展示出租出借出口计次收费出版修改应用
def paragraph_12749 : Clause :=
  clause 12749 "3.4.a" "35b3d6a79954237d" [
    express .user .ban .provider [.«复制出售转让再许可分发传送展示出租出借出口计次收费出版修改应用»]] (sources := [12707])

-- 改变 · 用户不得适配修改反编译反汇编本地化移植逆向应用
def paragraph_13029 : Clause :=
  clause 13029 "3.4.b" "6046b3cf5ac9829f" [
    express .user .ban .provider [.«适配修改反编译反汇编本地化移植逆向应用»]] (sources := [12707])

-- 标识 · 用户不得移除遮掩毁损权利或保密标记
def paragraph_13139 : Clause :=
  clause 13139 "3.4.c" "e6e22575198b4d30" [
    express .user .ban .provider [.«移除遮掩毁损权利或保密标记»]] (sources := [12707])

-- 衍生 · 用户不得制作开发应用衍生作品
def paragraph_13298 : Clause :=
  clause 13298 "3.4.d" "39142b7c2ffa41c7" [
    express .user .ban .provider [.«制作开发应用衍生作品»]] (sources := [12707])

-- 终止 · 用户不得为本协议许可之外目的使用应用
def paragraph_13362 : Clause :=
  clause 13362 "3.4.e" "a70643a045c90dea" [
    express .user .ban .provider [.«为本协议许可之外目的使用应用»],
    express .user .effect .provider [.«所授全部权利许可立即自动终止»] { required := [.«违反应用使用限制»] },
    express .user .effect .provider [.«应用使用限制持续»] { required := [.«协议终止»] }] (sources := [12707])

-- 功能 · 平台对应的效果为服务含通讯日历会议等
def paragraph_13682 : Clause :=
  clause 13682 "4.1" "489e422dc60f76eb" [
    express .provider .effect .user [.«服务含通讯日历会议等»],
    express .provider .power .user [.«随时单方变更升级修改终止撤回转移服务及功能应用»],
    express .external .power .user [.«同样变更等其提供的功能»] { required := [.«提供相应功能的发布商»] },
    express .provider .noDuty .user [.«就功能等调整通知用户»],
    express .provider .disclaimer .group [.«就功能等调整向用户或发布商承担责任»],
    express .provider .permission .user [.«自行在官网公示调整»]]

-- 管理 · 所引第4.5条在第4.4条后未列出
def paragraph_14453 : Clause :=
  clause 14453 "4.2" "3a42c5a2dd9d78d6" [
    express .organization .permission .provider [.«申请管理员账号»]
      { required := [.«提供书面授权及所需证明», .«企业或合法代表»] },
    express .administrator .permission .provider [.«上传管理组织并邀请用户»] { required := [.«申请已处理»] },
    express .provider .effect .organization [.«组织服务含成员通讯录验证协作人事流程等»]] (needs := ["正文所引第4_5条"])

-- 成员 · 接受邀请且持续为成员时，用户可按管理员所授权限使用组织功能
def paragraph_15237 : Clause :=
  clause 15237 "4.3" "0b4b949ce978c341" [
    express .user .permission .provider [.«按管理员所授权限使用组织功能»] { required := [.«接受邀请且持续为成员»] },
    express .administrator .power .user [.«管理成员资格及调整访问权限»] { required := [.«接受邀请且持续为成员»] },
    express .user .duty .administrator [.«仅在权限内并遵守协议使用»] { required := [.«接受邀请且持续为成员»] }]

-- 环境 · 用户应自费配备兼容设备网络及所需软件
def paragraph_15942 : Clause :=
  clause 15942 "4.4" "a87965734711e4f7" [
    express .user .duty .provider [.«自费配备兼容设备网络及所需软件»],
    express .user .possibility .provider [.«需不时更新或升级且可能产生费用», .«访问受系统性能影响»],
    express .user .advice .provider [.«使用高速网络»]]

-- 能力 · 处置权按前句资格欠缺语境读
def paragraph_16585 : Clause :=
  clause 16585 "5.1" "cbfeb9d6dedcce13" [
    express .user .duty .provider [.«保证具有签约履约资格能力权力»],
    express .user .ban .provider [.«使用服务»] { excluded := [.«具备上述主体资格»] },
    express .provider .power .user [.«暂停关闭账户», .«向用户索赔»] { excluded := [.«具备上述主体资格»] },
    express .provider .power .guardian [.«向监护人索赔»]
      { required := [.«有适用监护人»],
        excluded := [.«具备上述主体资格»] },
    express .user .duty .provider [.«保证获授权并可约束组织»] { required := [.«代表企业注册或使用»] }]

-- 信息 · 注册时，用户可以手机号或平台接受的其他信息核验
def paragraph_17351 : Clause :=
  clause 17351 "5.2" "e19b30573c2a8d6d" [
    express .user .permission .provider [.«以手机号或平台接受的其他信息核验»] { required := [.«注册»] },
    express .user .duty .provider [.«保证资料始终真实准确完整且无隐瞒»]]

-- 标识 · 处置原写本第5.4条，按数字或本段两读
def paragraph_17724 : Clause :=
  clause 17724 "5.3" "02727ff04d99e847" [
    express .provider .power .user [.«分配唯一登录标识»] { required := [.«处理注册申请»] },
    express .user .permission .provider [.«设置一次登录标识»] { excluded := [.«已设置标识»] },
    express .user .effect .provider [.«设置后不可更改»] { required := [.«已设置标识»] },
    express .user .ban .provider [.«资料违法冒犯或冒充混淆侵权»],
    express .user .ban .provider [.«代他人注册»] { excluded := [.«本人或机构同意»] },
    express .provider .power .user [.«拒绝注册或终止服务或取消账户及标识»]
      { required := [.«违反国际版第五条第四款»] } (reading := .printedReference),
    express .provider .power .user [.«拒绝注册或终止服务或取消账户及标识»]
      { required := [.«违反国际版第五条第三款»] } (reading := .currentParagraph),
    express .user .liability .provider [.«自担本项处置造成的全部损失»]
      { required := [.«已因本项处置致损»] }]
    (needs := ["正文所引第5_4条"])

-- 同号 · 自动延伸适用，未在本款另设身份资料禁令
def paragraph_18756 : Clause :=
  clause 18756 "5.4" "eadbd291175b8ed8" [
    express .provider .effect .user [.«本条款自动适用于其他服务»] { required := [.«注册一项以上服务», .«同号使用其他服务»] }]

-- 用户名 · 认定有冒犯性或不适当时，平台有权拒绝或终止用户名
def paragraph_19033 : Clause :=
  clause 19033 "5.5" "65146f2c00b03cd6" [
    express .provider .power .user [.«拒绝或终止用户名»] { required := [.«认定有冒犯性或不适当»] },
    express .provider .power .user [.«终止账户或访问»]
      { alternatives := [.«违反服务条款», .«妨碍他人使用», .«侵犯他人权利»] }]

-- 凭据 · 平台有权要求遵循安全流程
def paragraph_19355 : Clause :=
  clause 19355 "5.6" "539117f4af7ce2dc" [
    express .provider .power .user [.«要求遵循安全流程»],
    express .user .duty .provider [.«保护账号和安全凭据»],
    express .user .ban .provider [.«向第三方披露凭据或允许使用»],
    express .user .effect .provider [.«视为本人操作»] { required := [.«以安全凭据成功登录后活动»] },
    express .user .liability .provider [.«受约束并承担全部活动责任»] { required := [.«以安全凭据成功登录后活动»] },
    express .user .duty .provider [.«立即通知»] { alternatives := [.«未经授权访问账户», .«其他安全违反»] },
    express .provider .disclaimer .user [.«因保护账号密码信息不当所生损失»],
    express .user .duty .provider [.«确保有权代为接受条款»] { required := [.«代表他人或机构注册使用»] }]

-- 账号 · 立即收回条件原指本第5.8条，区分号码与自指
def paragraph_20325 : Clause :=
  clause 20325 "5.7" "af037aed0d1f6179" [
    express .provider .effect .user [.«拥有账号含管理员账号»],
    express .user .effect .provider [.«仅初始注册人享有使用权»],
    express .user .ban .provider [.«转让或向他人提供账户»],
    express .provider .power .user [.«无需另行通知立即收回账号»]
      { required := [.«违反国际版第五条第八款»] } (reading := .printedReference),
    express .provider .power .user [.«无需另行通知立即收回账号»]
      { required := [.«违反国际版第五条第七款»] } (reading := .currentParagraph),
    express .user .liability .provider [.«自担清空丢失全部资料导致的损失»]
      { required := [.«本项收回导致数据丢失»] }]
    (needs := ["正文所引第5_8条"])

-- 归属 · 注册成功时，平台应核实标识密码手机及短信码等身份信息
def paragraph_20999 : Clause :=
  clause 20999 "5.8" "f3581b9d855722d5" [
    express .provider .duty .user [.«核实标识密码手机及短信码等身份信息»] { required := [.«注册成功»] },
    express .provider .permission .user [.«不时验证账号含新设备使用»] { required := [.«提供身份信息»] },
    express .user .duty .provider [.«妥善保管设备标识密码及身份信息»],
    express .user .liability .provider [.«承担全部操作责任»] { required := [.«使用账号密码或身份信息进行活动»] },
    express .user .effect .provider [.«视为本人操作»] { required := [.«可归于账号或登录标识的行为»] },
    express .provider .effect .user [.«依赖第三方令牌或证书等»] { required := [.«用户启用需生物特征功能»] },
    express .provider .noDuty .user [.«验证第三方令牌信息等准确可靠性»] { required := [.«用户启用需生物特征功能»] },
    express .provider .disclaimer .user [.«第三方令牌信息准确可靠责任»] { required := [.«用户启用需生物特征功能»] }]

-- 告警 · 未授权使用凭据或账号或其他安全违反时，用户应立即通知
def paragraph_22360 : Clause :=
  clause 22360 "5.9" "9f6155d745fa26bc" [
    express .user .duty .provider [.«立即通知»] { alternatives := [.«未授权使用凭据或账号», .«其他安全违反»] },
    express .provider .disclaimer .user [.«未授权使用或安全事件损失»] { required := [.«法律允许免除», .«该安全事件致损»] },
    express .user .ban .provider [.«让与转移分享登录标识及密码»] { excluded := [.«适用法律另有要求»] },
    express .user .ban .provider [.«让与转移分享登录标识及密码»] { excluded := [.«钉钉同意»] }]

-- 闲置 · 文字为连续十二个月，回收标识依实际终止判断
def paragraph_22855 : Clause :=
  clause 22855 "5.10" "67ab98b0b90c4a00" [
    express .provider .power .user [.«终止账户»] { required := [.«已注册账号», .«连续十二个月未登录应用»] },
    express .provider .disclaimer .user [.«账号终止损失»] { required := [.«已因闲置终止账户»] },
    express .provider .effect .user [.«回收国际版登录标识»] { required := [.«已因闲置终止账户»] },
    express .provider .power .user [.«向其他人提供相同登录标识»] { required := [.«已因闲置终止账户»] }]

-- 删除 · 管理员特有后果在下四项分读
def paragraph_23217 : Clause :=
  clause 23217 "5.11" "739b6578b09099a2" [
    express .provider .power .user [.«永久删除全部账号内容数据»]
      { alternatives := [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»] },
    express .provider .disclaimer .user [.«本款处置所致损失»] { required := [.«依本款删除»] },
    express .provider .noDuty .user [.«为用户找回数据»]
      { alternatives := [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»] }]

-- 管理员删除 · 管理员账号，注销账户或停止使用国际服务或因违法或违反协议被暂停或终止账号时，平台有权取消删除管理员账号及相关信息含通讯录
def paragraph_23772 : Clause :=
  clause 23772 "5.11.a" "e62ee355230c9cca" [
    express .provider .power .user [.«取消删除管理员账号及相关信息含通讯录»]
      { required := [.«管理员账号»],
        alternatives := [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»] } (reading := .triggeredAdmin),
    express .provider .power .user [.«取消删除管理员账号及相关信息含通讯录»]
      { required := [.«管理员账号»] } (reading := .independentAdmin)] (sources := [23217])

-- 关系 · 管理员账号，注销账户或停止使用国际服务或因违法或违反协议被暂停或终止账号时，平台有权终止与使用管理员账号用户的关系
def paragraph_23889 : Clause :=
  clause 23889 "5.11.b" "bc5d0c8f50444d9d" [
    express .provider .power .user [.«终止与使用管理员账号用户的关系»]
      { required := [.«管理员账号»],
        alternatives := [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»] } (reading := .triggeredAdmin),
    express .provider .power .user [.«终止与使用管理员账号用户的关系»]
      { required := [.«管理员账号»] } (reading := .independentAdmin)] (sources := [23217])

-- 通讯录 · 管理员账号，注销账户或停止使用国际服务或因违法或违反协议被暂停或终止账号时，平台有权删除相关用户通讯录
def paragraph_23976 : Clause :=
  clause 23976 "5.11.c" "bca2dc063c33030c" [
    express .provider .power .user [.«删除相关用户通讯录»]
      { required := [.«管理员账号»],
        alternatives := [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»] } (reading := .triggeredAdmin),
    express .provider .power .user [.«删除相关用户通讯录»]
      { required := [.«管理员账号»] } (reading := .independentAdmin)] (sources := [23217])

-- 连带 · 管理员账号，注销账户或停止使用国际服务或因违法或违反协议被暂停或终止账号时，平台有权终止管理员账号授予用户的权利利益
def paragraph_24029 : Clause :=
  clause 24029 "5.11.d" "2e5f21820aca153e" [
    express .provider .power .user [.«终止管理员账号授予用户的权利利益»]
      { required := [.«管理员账号»],
        alternatives := [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»] } (reading := .triggeredAdmin),
    express .provider .power .user [.«终止管理员账号授予用户的权利利益»]
      { required := [.«管理员账号»] } (reading := .independentAdmin)] (sources := [23217])

-- 责任 · 平台对应的效果为仅为服务平台
def paragraph_24145 : Clause :=
  clause 24145 "6.1" "4bbe7f05bed4dac0" [
    express .provider .effect .user [.«仅为服务平台»],
    express .user .liability .provider [.«承担全部作为不作为及他人不当风险»],
    express .user .duty .provider [.«自主判断和行动»],
    express .provider .disclaimer .user [.«用户通过服务发布提供内容责任»]]

-- 规则 · 用户应遵守通知指南运行规则政策
def paragraph_24706 : Clause :=
  clause 24706 "6.2" "e15673d74b37bcfc" [
    express .user .duty .provider [.«遵守通知指南运行规则政策»],
    express .provider .effect .user [.«就本项已充分通知»]
      { alternatives := [.«发邮件», .«官网发布», .«平台指定其他方式»] }]
    (needs := ["平台不时发出的通知指南运行规则政策"])

-- 商用 · 排除另有说明时，用户不得商业使用
def paragraph_25176 : Clause :=
  clause 25176 "6.3" "853d38f1a71a3af2" [
    express .user .ban .provider [.«商业使用»] { excluded := [.«另有说明»] },
    express .user .ban .provider [.«为商用复制出售转售或使用取得服务及其部分»]]

-- 总则 · 本款直接与允许两种方式分别对应用户自行和允许成员
def paragraph_25478 : Clause :=
  clause 25478 "6.4" "3ff5eb54424efef5" [
    express .user .ban .provider [.«以服务从事违法或不当行为»] (ways := [.direct, .allow])]

-- 内容 · 下列指上传传送分享指定内容，保留允许成员方式
def paragraph_25621 : Clause :=
  clause 25621 "6.4.a" "13293da126d791f5" [] (sources := [25478]) (reason := "下列指上传传送分享指定内容，保留允许成员方式")

-- 民族 · 用户不得上传传送分享煽动民族仇恨歧视内容
def paragraph_25701 : Clause :=
  clause 25701 "6.4.i" "541690bb80e99b6b" [
    express .user .ban .provider [.«上传传送分享煽动民族仇恨歧视内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 秩序 · 用户不得上传传送分享扰乱秩序破坏稳定内容
def paragraph_25745 : Clause :=
  clause 25745 "6.4.ii" "29bcb21372fb6786" [
    express .user .ban .provider [.«上传传送分享扰乱秩序破坏稳定内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 选举 · 用户不得上传传送分享政治竞选或影响选举结果内容
def paragraph_25803 : Clause :=
  clause 25803 "6.4.iii" "c172bb1f406bef73" [
    express .user .ban .provider [.«上传传送分享政治竞选或影响选举结果内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 违法 · 用户不得上传传送分享鼓励色情赌博暴力恐怖犯罪内容
def paragraph_25887 : Clause :=
  clause 25887 "6.4.iv" "c299fb12ec45101d" [
    express .user .ban .provider [.«上传传送分享鼓励色情赌博暴力恐怖犯罪内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 损害 · 用户不得上传传送分享损害干扰或意图侵害平台用户系统数据内容
def paragraph_25981 : Clause :=
  clause 25981 "6.4.v" "af76d78e50007834" [
    express .user .ban .provider [.«上传传送分享损害干扰或意图侵害平台用户系统数据内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 侮辱 · 用户不得上传传送分享侮辱诽谤侵害权益含知识产权内容
def paragraph_26246 : Clause :=
  clause 26246 "6.4.vi" "4cc4f58514b757f1" [
    express .user .ban .provider [.«上传传送分享侮辱诽谤侵害权益含知识产权内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 风险 · 用户不得上传传送分享虚假欺诈骚扰淫秽仇恨歧视等不当违法内容
def paragraph_26398 : Clause :=
  clause 26398 "6.4.vii" "2cb2b43deebe8068" [
    express .user .ban .provider [.«上传传送分享虚假欺诈骚扰淫秽仇恨歧视等不当违法内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 保护 · 用户不得上传传送分享外观未满十六岁者写实或动漫图像、上传传送分享剥削虐待儿童相关材料
def paragraph_26775 : Clause :=
  clause 26775 "6.4.viii" "241fc17ce448049d" [
    express .user .ban .provider [.«上传传送分享外观未满十六岁者写实或动漫图像», .«上传传送分享剥削虐待儿童相关材料»] (ways := [.direct, .allow])] (sources := [25621])

-- 权利 · 用户不得上传传送分享侵犯知识产权或其他专属权内容
def paragraph_27098 : Clause :=
  clause 27098 "6.4.ix" "8eabd9a22b238abe" [
    express .user .ban .provider [.«上传传送分享侵犯知识产权或其他专属权内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 交易 · 排除特别授权时，用户不得上传传送分享商业广告等买卖邀约
def paragraph_27180 : Clause :=
  clause 27180 "6.4.x" "b5fd4b150cbce5a9" [
    express .user .ban .provider [.«上传传送分享商业广告等买卖邀约»]
      { excluded := [.«特别授权»] } (ways := [.direct, .allow])] (sources := [25621])

-- 异议 · 平台认定不当或限制妨碍他人使用或可能使用户或平台受损或担责时，用户不得上传传送分享相关内容
def paragraph_27301 : Clause :=
  clause 27301 "6.4.xi" "d94a443dc0972c37" [
    express .user .ban .provider [.«上传传送分享相关内容»]
      { alternatives := [.«平台认定不当», .«限制妨碍他人使用», .«可能使用户或平台受损或担责»] } (ways := [.direct, .allow])] (sources := [25621])

-- 法规 · 用户不得上传传送分享受适用法限制禁止内容
def paragraph_27528 : Clause :=
  clause 27528 "6.4.xii" "3ad2215bb7e2588c" [
    express .user .ban .provider [.«上传传送分享受适用法限制禁止内容»] (ways := [.direct, .allow])] (sources := [25621])

-- 冒用 · 用户不得冒充或虚称与人或机构有关
def paragraph_27633 : Clause :=
  clause 27633 "6.4.b" "c6d5c0dc28e47726" [
    express .user .ban .provider [.«冒充或虚称与人或机构有关»] (ways := [.direct, .allow])] (sources := [25478])

-- 竞争 · 用户不得开发或对标竞品、拷贝功能特征或图形
def paragraph_27787 : Clause :=
  clause 27787 "6.4.c" "42330b53d08d2194" [
    express .user .ban .provider [.«开发或对标竞品», .«拷贝功能特征或图形»] (ways := [.direct, .allow])] (sources := [25478])

-- 来源 · 用户不得伪造标题等使误认用户内容来自平台或关联方
def paragraph_27915 : Clause :=
  clause 27915 "6.4.d" "5553d92d717ba661" [
    express .user .ban .provider [.«伪造标题等使误认用户内容来自平台或关联方»] (ways := [.direct, .allow])] (sources := [25478])

-- 无权 · 用户不得上传传送分享依法或协议获悉的无权披露内容
def paragraph_28088 : Clause :=
  clause 28088 "6.4.e" "36dac649b41856ef" [
    express .user .ban .provider [.«上传传送分享依法或协议获悉的无权披露内容»] (ways := [.direct, .allow])] (sources := [25478])

-- 侵权 · 用户不得上传传送分享侵犯第三方知识产权的用户内容
def paragraph_28434 : Clause :=
  clause 28434 "6.4.f" "d0ba8da8c4a19e1f" [
    express .user .ban .provider [.«上传传送分享侵犯第三方知识产权的用户内容»] (ways := [.direct, .allow])] (sources := [25478])

-- 骚扰 · 用户不得跟踪骚扰或向联系人用户大量发送信息
def paragraph_28559 : Clause :=
  clause 28559 "6.4.g" "4f0fd25ac780f4a4" [
    express .user .ban .provider [.«跟踪骚扰或向联系人用户大量发送信息»] (ways := [.direct, .allow])] (sources := [25478])

-- 推广 · 排除指定用途社群或专用功能时，用户不得上传传送分享广告营销垃圾招徕资料等
def paragraph_28702 : Clause :=
  clause 28702 "6.4.h" "5711a9eeaa341f85" [
    express .user .ban .provider [.«上传传送分享广告营销垃圾招徕资料等»]
      { excluded := [.«指定用途社群», .«专用功能»] } (ways := [.direct, .allow])] (sources := [25478])

-- 保护措施 · 用户不得试图规避服务及相关技术保护措施
def paragraph_28972 : Clause :=
  clause 28972 "6.4.i@28972" "a8f3758bbc38d4be" [
    express .user .ban .provider [.«试图规避服务及相关技术保护措施»] (ways := [.direct, .allow])] (sources := [25478])

-- 违法 · 用户不得违反平台政策及适用法含录制同意要求
def paragraph_29113 : Clause :=
  clause 29113 "6.4.j" "7da17b090fe77b99" [
    express .user .ban .provider [.«违反平台政策及适用法含录制同意要求»] (ways := [.direct, .allow])] (sources := [25478])

-- 关键业务 · 用户不得用于非设计范围的核军事运输电信等关键部门
def paragraph_29401 : Clause :=
  clause 29401 "6.4.k" "f181e03e3b483686" [
    express .user .ban .provider [.«用于非设计范围的核军事运输电信等关键部门»] (ways := [.direct, .allow]),
    express .provider .disclaimer .user [.«关键业务伤亡财产环境责任»] { required := [.«应用或服务导致上述业务失败»] }]

-- 通讯 · 用户不得超出用户间内外日常通讯的活动
def paragraph_29786 : Clause :=
  clause 29786 "6.4.l" "a1a482ae9a3a9479" [
    express .user .ban .provider [.«超出用户间内外日常通讯的活动»] (ways := [.direct, .allow])] (sources := [25478])

-- 好友 · 用户不得为日常通讯以外目的加好友或引导加好友
def paragraph_29889 : Clause :=
  clause 29889 "6.4.m" "34d6f101189c9b92" [
    express .user .ban .provider [.«为日常通讯以外目的加好友或引导加好友»] (ways := [.direct, .allow])] (sources := [25478])

-- 软件 · 以下为用户承诺不从事的行为
def paragraph_30330 : Clause :=
  clause 30330 "6.5" "34ab144fa2dc4eb6" [] (reason := "以下为用户承诺不从事的行为")

-- 程序 · 用户不得上传张贴邮件等传送破坏限制设备功能的程序资料
def paragraph_30386 : Clause :=
  clause 30386 "6.5.a" "ee4021ce3a6ad21c" [
    express .user .ban .provider [.«上传张贴邮件等传送破坏限制设备功能的程序资料»]] (sources := [30330])

-- 网络 · 用户不得干扰破坏服务服务器网络或违反联网规范
def paragraph_30617 : Clause :=
  clause 30617 "6.5.b" "e6589e79719e4f3e" [
    express .user .ban .provider [.«干扰破坏服务服务器网络或违反联网规范»]] (sources := [30330])

-- 源码 · 开源例外按相应代码及行为限定，不外推至第三条
def paragraph_30838 : Clause :=
  clause 30838 "6.5.c" "33efcf2685942e8a" [
    express .user .ban .provider [.«尝试复制逆向修改或取得服务源代码»]
      { excluded := [.«相关代码已开源»] } (ways := [.direct, .assist]),
    express .user .ban .provider [.«尝试复制逆向修改或取得服务源代码»]
      { excluded := [.«对应开源许可明文允许该行为»] } (ways := [.direct, .assist]),
    express .user .ban .provider [.«制作服务衍生作品»]] (sources := [30330]) (needs := ["开源许可"])

-- 变动 · 用户不得篡改指令数据改变应用、运营或公开传播相关软件方法
def paragraph_31313 : Clause :=
  clause 31313 "6.5.d" "a7246fa7b72deae4" [
    express .user .ban .provider [.«篡改指令数据改变应用», .«运营或公开传播相关软件方法»]] (sources := [30330])

-- 工具 · 用户不得使用非开发授权的第三方工具登录或使用、制作发布传播该类工具
def paragraph_31575 : Clause :=
  clause 31575 "6.5.e" "e20e3afdcdcd37b9" [
    express .user .ban .provider [.«使用非开发授权的第三方工具登录或使用», .«制作发布传播该类工具»]] (sources := [30330])

-- 干扰 · 用户不得干扰软件组件模块数据
def paragraph_31782 : Clause :=
  clause 31782 "6.5.f" "6a684eb7ca359e5b" [
    express .user .ban .provider [.«干扰软件组件模块数据»] (ways := [.direct, .authorize, .useSoftware])] (sources := [30330])

-- 自动处置 · 平台应依法开发部署自动化流程识别预防有害不当违规内容
def paragraph_31916 : Clause :=
  clause 31916 "6.6" "53f34ef5a2be6561" [
    express .provider .duty .user [.«依法开发部署自动化流程识别预防有害不当违规内容»],
    express .provider .power .user [.«拒绝或移除内容»] { required := [.«有害内容违反本项政策»] }]

-- 生成物 · 排除清楚注明服务来源时，用户不得再发服务生成内容
def paragraph_32304 : Clause :=
  clause 32304 "6.7" "ec463288c840ead6" [
    express .user .ban .provider [.«再发服务生成内容»] { excluded := [.«清楚注明服务来源»] },
    express .user .ban .provider [.«再发服务生成内容»] { excluded := [.«清楚注明相关上下文»] },
    express .user .ban .provider [.«谎称内容来源或性质», .«删改隐匿已标注生成内容的标识»]]

-- 业务 · 用户不得损害商业利益使用或其他可能不利于平台的行为
def paragraph_32836 : Clause :=
  clause 32836 "6.8" "1a1b057fc0933466" [
    express .user .ban .provider [.«损害商业利益使用或其他可能不利于平台的行为»]]

-- 信息 · 相关主体可能提供商业非商业广告推广等信息
def paragraph_33011 : Clause :=
  clause 33011 "6.9" "805ccb3757f0dbed" [
    express .group .possibility .user [.«提供商业非商业广告推广等信息»],
    express .user .duty .provider [.«自行核实信息真实性可靠性»],
    express .user .liability .provider [.«自担广告信息相关全部损失»] { required := [.«依赖或因上述信息致损», .«法律容许»] },
    express .provider .disclaimer .user [.«广告信息相关损失»] { required := [.«依赖或因上述信息致损», .«法律容许»] }]

-- 管理员 · 管理管理员账号时，管理员有权添加管理成员
def paragraph_33602 : Clause :=
  clause 33602 "6.10" "a85e13777f097c99" [
    express .administrator .power .user [.«添加管理成员»] { required := [.«管理管理员账号»] },
    express .administrator .liability .provider [.«承担成员作为及不作为责任»] { required := [.«管理管理员账号»] },
    express .administrator .liability .provider [.«承担行使权限导致的服务修改后果»] { required := [.«管理管理员账号»] },
    express .administrator .duty .provider [.«赔偿全部损失»] { required := [.«因管理员行使权限修改服务致损»] }]

-- 支付 · 使用支付宝红包支付转账功能时，用户应遵守适用法
def paragraph_34066 : Clause :=
  clause 34066 "6.11" "b689e9ea4c57569e" [
    express .user .duty .provider [.«遵守适用法»] { required := [.«使用支付宝红包支付转账功能»] },
    express .user .ban .provider [.«非法使用或用于实施协助非法活动»] { required := [.«使用支付宝红包支付转账功能»] },
    express .user .duty .provider [.«赔偿平台全部损失»] { required := [.«支付相关不当行为致损»] }]

-- 内容 · 用户应合法使用所访问内容
def paragraph_34533 : Clause :=
  clause 34533 "6.12" "208e95c8bb909228" [
    express .user .duty .provider [.«合法使用所访问内容»],
    express .user .liability .provider [.«自负使用内容准确完整实用性等风险»],
    express .provider .disclaimer .user [.«上述风险损失»] { required := [.«用户依赖内容等风险致损»] }]

-- 保证 · 使用应用或使用服务或使用第三方服务或访问操作账号时，用户应遵守适用法并保证平台不因用户操作违法
def paragraph_34931 : Clause :=
  clause 34931 "6.13" "078a3a0abe8b6200" [
    express .user .duty .provider [.«遵守适用法并保证平台不因用户操作违法»]
      { alternatives := [.«使用应用», .«使用服务», .«使用第三方服务», .«访问操作账号»] }]

-- 处置 · 下列平台权力无举报前提
def paragraph_35349 : Clause :=
  clause 35349 "6.14" "043a981152450397" [] (reason := "下列平台权力无举报前提")

-- 并置 · 平台有权在站内外将用户内容与声明通知更正等组合
def paragraph_35397 : Clause :=
  clause 35397 "6.14.a" "7a6b814c4198b3c9" [
    express .provider .power .user [.«在站内外将用户内容与声明通知更正等组合»]] (sources := [35349])

-- 停访 · 平台有权停止部分或全部用户访问用户内容的全部或部分
def paragraph_35577 : Clause :=
  clause 35577 "6.14.b" "600cdd1376008e23" [
    express .provider .power .user [.«停止部分或全部用户访问用户内容的全部或部分»]] (sources := [35349])

-- 举报 · 发现违约或收到违约举报时，平台有权随时不经通知删除屏蔽内容及暂停终止收回账号或限制服务
def paragraph_35655 : Clause :=
  clause 35655 "6.15" "872e86130657ccba" [
    express .provider .power .user [.«随时不经通知删除屏蔽内容及暂停终止收回账号或限制服务»]
      { alternatives := [.«发现违约», .«收到违约举报»] } (reading := .reportSuffices),
    express .provider .power .user [.«随时不经通知删除屏蔽内容及暂停终止收回账号或限制服务»]
      { required := [.«违约属实»],
        alternatives := [.«发现违约», .«收到违约举报»] } (reading := .violationRequired)]

-- 补偿 · 平台自行认定违反本规定时，平台有权索赔及适当行动
def paragraph_36168 : Clause :=
  clause 36168 "6.16" "b402ad869ebdab53" [
    express .provider .power .user [.«索赔及适当行动»] { required := [.«平台自行认定违反本规定»] },
    express .user .duty .group [.«赔偿并使平台关联方及所列人员免受责任»]
      { alternatives := [.«本人或他人借本人账号上传内容致责», .«本人或他人借本人账号行为致责»] }]

-- 费用 · 平台有权自定收费
def paragraph_36737 : Clause :=
  clause 36737 "7.1" "54ba692a110cc0ab" [
    express .provider .power .user [.«自定收费»],
    express .user .duty .provider [.«支付所提供服务的全部费用»] { required := [.«已告知收费明细»] },
    express .provider .effect .user [.«收费自通知载明日期生效»] { required := [.«通知载明日期»] },
    express .user .duty .provider [.«立即停止使用全部国际服务»] { required := [.«不同意费用»] }]

-- 通讯 · 产生相关费用时，用户应自付上网及第三方费用
def paragraph_37176 : Clause :=
  clause 37176 "7.2" "1349854b49cbd9e9" [
    express .user .duty .external [.«自付上网及第三方费用»] { required := [.«产生相关费用»] }]

-- 转收费 · 平台对应的效果为免费不保证未来免费
def paragraph_37352 : Clause :=
  clause 37352 "7.3" "127c130eef646e85" [
    express .provider .effect .user [.«免费不保证未来免费»],
    express .provider .power .user [.«官网或应用提前七日告知收费与支付方式»] { required := [.«原免费服务»] },
    express .user .effect .provider [.«视为同意承担费用»] { required := [.«原免费服务», .«已告知收费», .«继续使用对应服务»] }]

-- 支付 · 产生服务费时，用户应依指定时间及认可方式支付、承担税费等附加成本
def paragraph_37851 : Clause :=
  clause 37851 "7.4" "f4fef3d3c0adb7ce" [
    express .user .duty .provider [.«依指定时间及认可方式支付», .«承担税费等附加成本»] { required := [.«产生服务费»] }]

-- 涨价 · 取消的目的性措辞与第7.6条有两种衔接
def paragraph_38182 : Clause :=
  clause 38182 "7.5" "eeaa7f935630e42c" [
    express .provider .power .user [.«变更费用»],
    express .provider .duty .user [.«至少提前十五天通知»] { required := [.«涨价»] },
    express .provider .effect .user [.«涨价自下次续约生效»] { required := [.«涨价»] },
    express .user .power .provider [.«取消收费服务»]
      { required := [.«涨价», .«不同意涨价»] } (reading := .rightOnIncrease),
    express .user .power .provider [.«取消收费服务»]
      { required := [.«涨价», .«不同意涨价», .«平台已允许取消»] } (reading := .conditionalCancellation)]
    (needs := ["第7_6条取消条件"])

-- 取消 · 平台已允许取消时，用户有权随时取消收费服务
def paragraph_38429 : Clause :=
  clause 38429 "7.6" "537a165f9676671d" [
    express .user .power .provider [.«随时取消收费服务»] { required := [.«平台已允许取消»] },
    express .provider .effect .user [.«平台确定期间费用不退»]
      { required := [.«平台确定期间内»],
        excluded := [.«法律要求退费»] },
    express .provider .ban .user [.«期间届满后继续收费»] { required := [.«已取消», .«平台确定期间已结束»] },
    express .provider .power .user [.«终止访问»]
      { required := [.«具备相应中止或终止条件»] }]
    (needs := ["服务暂停或终止条款"])

-- 通话 · 应用内发起通话时，用户对应的效果为发起通话消耗少量流量
def paragraph_38824 : Clause :=
  clause 38824 "7.7" "60480648b2e14da3" [
    express .user .effect .provider [.«发起通话消耗少量流量»] { required := [.«应用内发起通话»] },
    express .external .possibility .user [.«独立收取流量费»] { required := [.«应用内发起通话»] }]

-- 退款 · 违反服务条款且因此服务被暂停且因此无法继续使用付费服务时，平台对应的效果为本项已付费用不退
def paragraph_39085 : Clause :=
  clause 39085 "7.8" "cdf10f1704c4c673" [
    express .provider .effect .user [.«本项已付费用不退»]
      { required := [.«违反服务条款», .«因此服务被暂停», .«因此无法继续使用付费服务»] }]

-- 传入 · 收到关联方或伙伴的违约通知时，平台有权立即处置账号及暂停终止部分或全部访问、在应用或服务内公告违约
def paragraph_39392 : Clause :=
  clause 39392 "8.1" "fe4cbcaac03ade1d" [
    express .provider .power .user [.«立即处置账号及暂停终止部分或全部访问», .«在应用或服务内公告违约»]
      { required := [.«收到关联方或伙伴的违约通知»] },
    express .provider .noDuty .user [.«向用户核实通知或另取同意»] { required := [.«收到关联方或伙伴的违约通知»] },
    express .provider .disclaimer .user [.«本项关联处置责任»] { required := [.«因关联方或伙伴通知而采取措施»] }]

-- 传出 · 违反本协议或违反与平台另订协议时，平台有权告知关联方或伙伴并要求对方采取处置及公示
def paragraph_40102 : Clause :=
  clause 40102 "8.2" "ea226b9c40d21bed" [
    express .provider .power .group [.«告知关联方或伙伴并要求对方采取处置及公示»]
      { alternatives := [.«违反本协议», .«违反与平台另订协议»] }]

-- 授权 · 为特别授权条款所列目的时，相关主体可向从或通过关联方或伙伴收集使用披露个人信息
def paragraph_40689 : Clause :=
  clause 40689 "8.3" "5708affbff655da5" [
    express .group .permission .user [.«向从或通过关联方或伙伴收集使用披露个人信息»] { required := [.«为特别授权条款所列目的»] }]

-- 入口 · 用户可访问使用安装第三方应用及功能含嵌入支付
def paragraph_40918 : Clause :=
  clause 40918 "9.1" "a693e831bb18de82" [
    express .user .permission .provider [.«访问使用安装第三方应用及功能含嵌入支付»],
    express .user .possibility .provider [.«另受服务商条款和隐私政策约束»],
    express .user .duty .provider [.«先阅读理解接受服务商条款»] { required := [.«拟使用第三方服务», .«有另行条款»] },
    express .provider .disclaimer .user [.«服务商隐私实践或政策责任»],
    express .user .liability .provider [.«自负第三方服务风险»]
      { required := [.«使用第三方服务»] }]
    (needs := ["服务商条款及隐私政策"])

-- 责任 · 第三方对应的效果为服务商独立提供相应服务
def paragraph_41709 : Clause :=
  clause 41709 "9.2" "166146de6f66d390" [
    express .external .effect .user [.«服务商独立提供相应服务»],
    express .provider .disclaimer .user [.«使用第三方服务责任»]]

-- 第三方 · 平台对应的效果为不另行测试
def paragraph_41904 : Clause :=
  clause 41904 "9.3" "d10773b377ca2e2c" [
    express .provider .effect .user [.«不另行测试»],
    express .provider .noDuty .user [.«保证或支持第三方服务»],
    express .external .liability .user [.«单独负责内容功能可用性及支持»],
    express .external .duty .user [.«提供自身服务条款隐私政策及支持信息»],
    express .user .duty .external [.«直接与服务商签订服务商条款»]
      { alternatives := [.«访问第三方服务», .«下载第三方服务»] }]
    (needs := ["服务商条款"])

-- 可用性 · 平台声明免于承担第三方内容功能可用性或支持责任
def paragraph_42401 : Clause :=
  clause 42401 "9.4" "66970d4ad111ab08" [
    express .provider .disclaimer .user [.«第三方内容功能可用性或支持责任»],
    express .provider .effect .user [.«按现状可得状态托管»],
    express .user .liability .provider [.«依服务商条款自负使用风险»] { required := [.«使用第三方服务»] },
    express .user .possibility .provider [.«第三方服务随时不可用或被移除且数据丢失或无法访问»]] (needs := ["服务商条款"])

-- 数据 · 平台声明免于承担向服务商传输或第三方服务处理数据责任
def paragraph_42817 : Clause :=
  clause 42817 "9.5" "2899f8e1ea6bcfbf" [
    express .provider .disclaimer .user [.«向服务商传输或第三方服务处理数据责任»],
    express .external .permission .user [.«使用用户数据»] { required := [.«服务商条款容许»] },
    express .provider .permission .external [.«按服务商要求传输用户数据»] { required := [.«访问使用第三方服务»] },
    express .user .advice .provider [.«就问题或支持联系服务商»],
    express .provider .noDuty .user [.«提供第三方服务支持及任何保证»],
    express .provider .power .user [.«随时自行从应用移除第三方服务»]] (needs := ["服务商条款"])

-- 调整 · 平台调整暂停终止服务影响第三方服务时，平台声明免于承担第三方服务受影响损失
def paragraph_43650 : Clause :=
  clause 43650 "9.6" "d12ab019c9b8631b" [
    express .provider .disclaimer .user [.«第三方服务受影响损失»] { required := [.«平台调整暂停终止服务影响第三方服务»] }]

-- 传送 · 使用第三方服务且需传输数据时，平台可向相关服务商传输本人及账号数据
def paragraph_43884 : Clause :=
  clause 43884 "9.7" "5eb016573eb8687a" [
    express .provider .permission .external [.«向相关服务商传输本人及账号数据»]
      { required := [.«使用第三方服务», .«需传输数据»] }]

-- 互通 · 分开国际版和大陆钉钉，后者为本款第三方
def paragraph_44082 : Clause :=
  clause 44082 "9.8" "8ad047a4daea967c" [
    express .user .permission .provider [.«与大陆钉钉沟通协作»] { required := [.«依据适用条款»] },
    express .provider .duty .external [.«必要限度向钉钉共享信息»] { required := [.«与大陆钉钉用户互动»] },
    express .external .possibility .user [.«以不同方式留存共享或存储信息»] { required := [.«与大陆钉钉用户互动»] },
    express .external .power .user [.«自行限制互通»]
      { required := [.«互动可能导致对方违反大陆版协议及适用法»] }]
    (needs := ["钉钉服务协议@ADD", "钉钉隐私权政策@ADPZ", "DingTalk隐私政策@ADPU"])

-- 中止 · 平台有权随时因任何理由暂停终止或促成本平台或第三方服务部分全部停止
def paragraph_45104 : Clause :=
  clause 45104 "10.1" "8bdbd0ff6adb22c8" [
    express .provider .power .user [.«随时因任何理由暂停终止或促成本平台或第三方服务部分全部停止»],
    express .provider .noDuty .user [.«事先通知»] { required := [.«依第十条第一款暂停终止»] }]

-- 维护 · 平台可能定期或不定期维护检修
def paragraph_45341 : Clause :=
  clause 45341 "10.2" "f1e06f4a63405ca1" [
    express .provider .possibility .user [.«定期或不定期维护检修»],
    express .provider .disclaimer .user [.«维护导致暂停责任»] { required := [.«因维护合理期间中止服务»] },
    express .provider .permission .user [.«官网提前公告»] { required := [.«维护且提前公告合理»] }]

-- 处置 · 以下三项分别可立即处置及索赔
def paragraph_45779 : Clause :=
  clause 45779 "10.3" "ce5dc5efabbaf55a" [] (reason := "以下三项分别可立即处置及索赔")

-- 注册 · 违反注册账号义务时，平台有权立即暂停或终止本平台或第三方服务、要求赔偿损失
def paragraph_45959 : Clause :=
  clause 45959 "10.3.a" "5816ec74061a0556" [
    express .provider .power .user [.«立即暂停或终止本平台或第三方服务», .«要求赔偿损失»]
      { required := [.«违反注册账号义务»] }] (sources := [45779])

-- 费用 · 使用收费网络服务未按规定付费时，平台有权立即暂停或终止本平台或第三方服务、要求赔偿损失
def paragraph_46066 : Clause :=
  clause 46066 "10.3.b" "2c26f457b90a5d12" [
    express .provider .power .user [.«立即暂停或终止本平台或第三方服务», .«要求赔偿损失»]
      { required := [.«使用收费网络服务未按规定付费»] }] (sources := [45779])

-- 服务 · 违反服务使用规范时，平台有权立即暂停或终止本平台或第三方服务、要求赔偿损失
def paragraph_46163 : Clause :=
  clause 46163 "10.3.c" "40974ef3a5afd870" [
    express .provider .power .user [.«立即暂停或终止本平台或第三方服务», .«要求赔偿损失»]
      { required := [.«违反服务使用规范»] }] (sources := [45779])

-- 隐私 · 使用应用或使用国际服务时，用户对应的效果为同意并受国际隐私政策约束
def paragraph_46313 : Clause :=
  clause 46313 "11.1" "4e64fd441c002056" [
    express .user .effect .provider [.«同意并受国际隐私政策约束»]
      { alternatives := [.«使用应用», .«使用国际服务»] }]
    (needs := ["DingTalk隐私政策@ADPU"])

-- 外部页面 · 向非平台维护运营的嵌入或跳转页面提交数据时，用户对应的效果为视为仅向第三方提交个人数据、不适用本平台隐私政策
def paragraph_46608 : Clause :=
  clause 46608 "11.2" "db6439a4ec4f646f" [
    express .user .effect .provider [.«视为仅向第三方提交个人数据», .«不适用本平台隐私政策»]
      { required := [.«向非平台维护运营的嵌入或跳转页面提交数据»] },
    express .provider .priority .user [.«第三方自身隐私政策优先»]
      { required := [.«向非平台维护运营的嵌入或跳转页面提交数据»] }
      (takesPriority := ["DingTalk隐私政策"]),
    express .provider .disclaimer .user [.«第三方隐私实践或政策责任»],
    express .user .advice .provider [.«了解该第三方隐私政策»]] (needs := ["DingTalk隐私政策", "第三方隐私政策"])

-- 数据授权 · 为维持适当交易和账户记录时，平台可必要方式收集存储沟通处理信息
def paragraph_47974 : Clause :=
  clause 47974 "11.3" "b39e51c357beedb6" [
    express .provider .permission .user [.«必要方式收集存储沟通处理信息»] { required := [.«为维持适当交易和账户记录»] },
    express .provider .permission .external [.«向服务商及托管方提供传输信息»] { required := [.«为实现服务使用»] },
    express .external .permission .user [.«留存用户信息»] { required := [.«为实现服务使用», .«相应服务商或托管方»] }]

-- 保密 · 平台无须保证传输绝对安全无误或隐私
def paragraph_48342 : Clause :=
  clause 48342 "11.4" "89bb921bfd5320ea" [
    express .provider .noDuty .user [.«保证传输绝对安全无误或隐私»],
    express .user .possibility .provider [.«迟到拦截损坏遗失不全或未收到», .«收件人转发给第三人»],
    express .user .advice .provider [.«避免发布传输自己及第三人私密内容»] { excluded := [.«愿意公开»] },
    express .provider .disclaimer .user [.«第三方传输私密内容责任»]]

-- 存储 · 适用法容许时，平台有权决定存储最长期限及最大空间
def paragraph_49369 : Clause :=
  clause 49369 "11.5" "59a324d77c17b240" [
    express .provider .power .user [.«决定存储最长期限及最大空间»] { required := [.«适用法容许»] },
    express .user .duty .provider [.«保护设备账号密码信息及内容»],
    express .provider .disclaimer .user [.«数据丢失或被盗责任»]]

-- 其他隐私 · 见另一政策
def paragraph_49733 : Clause :=
  clause 49733 "11.6" "79b8169c9ef47977" [] (needs := ["DingTalk隐私政策@ADPU"]) (reason := "见另一政策")

-- 衍生 · 排除另有声明时，平台对应的效果为享有或获许可使用应用和服务知识产权
def paragraph_49849 : Clause :=
  clause 49849 "12.1" "6fd4148454ef68d7" [
    express .provider .effect .user [.«享有或获许可使用应用和服务知识产权»] { excluded := [.«另有声明»] },
    express .provider .effect .user [.«享有服务根据用户内容生成的衍生作品全部知识产权»] { required := [.«服务从用户内容生成衍生作品»] }]

-- 书面许可 · 排除钉钉书面许可时，用户不得出租出借出售分发复制修改转载汇编发行出版、逆向反编译等取得应用或服务源代码
def paragraph_50254 : Clause :=
  clause 50254 "12.2" "864ff310f44a51e7" [
    express .user .ban .provider [.«出租出借出售分发复制修改转载汇编发行出版», .«逆向反编译等取得应用或服务源代码»]
      { excluded := [.«钉钉书面许可»] } (ways := [.direct, .allow, .encourage, .assist])]

-- 授权 · 此处列明期限有限但没有写明天数，按目的分别核对合理必要性
def paragraph_50590 : Clause :=
  clause 50590 "12.3" "c0aec77433162b92" [
    express .user .liability .provider [.«自负用户内容形式实质准确性责任»],
    express .provider .permission .user [.«经全球非独占有限期许可访问使用存储复制公开传达导出展示»]
      { required := [.«用户内容», .«合理必要», .«许可期限内»],
        alternatives := [.«提供维护更新服务», .«预防解决服务安全支持或技术问题», .«法律要求», .«数据政策容许», .«用户书面明示许可»] }] (sources := [8342])

-- 维护 · 提供维护更新服务时，平台对应的效果为属有限期许可目的
def paragraph_50959 : Clause :=
  clause 50959 "12.3.a" "3b91b439f3c0e0b7" [
    express .provider .effect .user [.«属有限期许可目的»]
      { required := [.«提供维护更新服务»] }] (sources := [50590])

-- 技术 · 预防解决服务安全支持或技术问题时，平台对应的效果为属有限期许可目的
def paragraph_51014 : Clause :=
  clause 51014 "12.3.b" "c36fe778d6a86ac1" [
    express .provider .effect .user [.«属有限期许可目的»]
      { required := [.«预防解决服务安全支持或技术问题»] }] (sources := [50590])

-- 规则 · 原文另称数据政策，未与定义中的隐私政策自动合并
def paragraph_51088 : Clause :=
  clause 51088 "12.3.c" "c152b884781c3d43" [
    express .provider .effect .user [.«属有限期许可目的»]
      { alternatives := [.«法律要求», .«数据政策容许»] }] (sources := [50590])
    (needs := ["DingTalk数据政策"])

-- 书面 · 用户书面明示许可时，平台对应的效果为属有限期许可目的
def paragraph_51159 : Clause :=
  clause 51159 "12.3.d" "e7b3bc124b47e75a" [
    express .provider .effect .user [.«属有限期许可目的»]
      { required := [.«用户书面明示许可»] }] (sources := [50590])

-- 保密 · 经平台传送给钉钉的用户内容，排除双方另签直接合同约定保密或适用法要求保密时，平台无须对经平台传送的用户内容保密
def paragraph_51204 : Clause :=
  clause 51204 "12.3@51204" "317d1b2456e99a81" [
    express .provider .noDuty .user [.«对经平台传送的用户内容保密»]
      { required := [.«经平台传送给钉钉的用户内容»],
        excluded := [.«双方另签直接合同约定保密», .«适用法要求保密»] }]
    (needs := ["双方另签直接合同"])

-- 商标 · 相关主体对应的效果为列明文字标志产品服务名称等为平台及关联方商标
def paragraph_51474 : Clause :=
  clause 51474 "12.4" "c92abcfedc9105ba" [
    express .group .effect .provider [.«列明文字标志产品服务名称等为平台及关联方商标»],
    express .user .ban .provider [.«展示使用处理钉钉标识», .«表示有权处理钉钉标识»] { excluded := [.«钉钉书面许可»] }]

-- 推广 · 仅表明客户或合作伙伴关系时，平台可宣传使用名称商标标识
def paragraph_51928 : Clause :=
  clause 51928 "12.5" "7ca728c263e6555b" [
    express .provider .permission .user [.«宣传使用名称商标标识»] { required := [.«仅表明客户或合作伙伴关系»] }]

-- 调查 · 平台有权调查内容及其他材料涉嫌侵权通知并适当行动
def paragraph_52178 : Clause :=
  clause 52178 "13.1" "5d4f9a63d90baa34" [
    express .provider .power .user [.«调查内容及其他材料涉嫌侵权通知并适当行动»]]

-- 通知 · 认为作品在平台被侵权时，用户被建议立即依法定形式书面通知
def paragraph_52412 : Clause :=
  clause 52412 "13.2" "42f6647ae7154614" [
    express .user .advice .provider [.«立即依法定形式书面通知»] { required := [.«认为作品在平台被侵权»] },
    express .user .duty .provider [.«按指定联系方式送交通知»] { required := [.«提交知识产权侵权通知»] }]

-- 部门 · 运营中心收件
def paragraph_52784 : Clause :=
  clause 52784 "13.2@52784" "f909278687ade8b1" [] (sources := [52412]) (reason := "运营中心收件")

-- 邮箱 · 以所列服务邮箱为准
def paragraph_52826 : Clause :=
  clause 52826 "13.2@52826" "bc687ad8b0aea62c" [] (sources := [52412]) (reason := "以所列服务邮箱为准")

-- 救济 · 排除本项禁令不等于条款另给诉权
def paragraph_52865 : Clause :=
  clause 52865 "13.3" "0c2b56d557c6f988" [
    express .provider .duty .user [.«妥善考虑通知»] { required := [.«依前述方式收到侵权通知»] },
    express .user .ban .provider [.«就该侵权材料向平台起诉或行使救济»] { excluded := [.«已先提交侵权通知»] },
    express .user .ban .provider [.«就该侵权材料向平台起诉或行使救济»] { excluded := [.«已给充分移除机会»] },
    express .user .ban .provider [.«就该侵权材料向平台起诉或行使救济»]
      { excluded := [.«平台此后拒绝移除», .«平台此后未在合理期移除»] },
    express .user .effect .provider [.«放弃移除前材料所涉对平台诉权»] { required := [.«平台响应通知移除材料»] },
    express .user .ban .provider [.«行使移除前材料所涉对平台诉权»] { required := [.«平台响应通知移除材料»] }]

-- 外站 · 平台声明免于承担第三方站点侵权材料责任
def paragraph_53612 : Clause :=
  clause 53612 "13.4" "cab11c2a9a00bab1" [
    express .provider .disclaimer .user [.«第三方站点侵权材料责任»]]

-- 现状 · 平台对应的效果为按现状与可得状态提供
def paragraph_53799 : Clause :=
  clause 53799 "14.1" "491c42b606efa89d" [
    express .provider .effect .user [.«按现状与可得状态提供»],
    express .provider .noDuty .user [.«保证权属不侵权适销质量适用或无恶意代码等»]]

-- 保证 · 以下均为不保证
def paragraph_54337 : Clause :=
  clause 54337 "14.2" "103d7ff10ed41fed" [] (reason := "以下均为不保证")

-- 信息 · 平台无须保证服务准确及时充分完整
def paragraph_54424 : Clause :=
  clause 54424 "14.2.a" "09a91f566d93354b" [
    express .provider .noDuty .user [.«保证服务准确及时充分完整»]] (sources := [54337])

-- 运行 · 平台无须保证持续安全无错或修复缺陷
def paragraph_54501 : Clause :=
  clause 54501 "14.2.b" "a668e6bae99482f0" [
    express .provider .noDuty .user [.«保证持续安全无错或修复缺陷»]] (sources := [54337])

-- 需求 · 平台无须保证符合需求或无恶意程序
def paragraph_54708 : Clause :=
  clause 54708 "14.2.c" "4afca2892cc68033" [
    express .provider .noDuty .user [.«保证符合需求或无恶意程序»]] (sources := [54337])

-- 权利 · 平台无须保证使用不侵犯第三方权利
def paragraph_54879 : Clause :=
  clause 54879 "14.2.d" "527858688cce5c36" [
    express .provider .noDuty .user [.«保证使用不侵犯第三方权利»]] (sources := [54337])

-- 地区 · 平台无须保证在用户地区适合或可用
def paragraph_54965 : Clause :=
  clause 54965 "14.2.e" "2a5767cd946921b8" [
    express .provider .noDuty .user [.«保证在用户地区适合或可用»]] (sources := [54337])

-- 地域 · 所在地法律禁止访问时，用户应立即停止访问该内容
def paragraph_55118 : Clause :=
  clause 55118 "14.2@55118" "a071ffee7693ef40" [
    express .user .duty .provider [.«立即停止访问该内容»] { required := [.«所在地法律禁止访问»] },
    express .user .duty .provider [.«遵守当地访问限制»] { required := [.«所在地法律限制访问»] }]

-- 风险 · 平台无须保证收发信息安全
def paragraph_55378 : Clause :=
  clause 55378 "14.3" "8ab9434e0c991943" [
    express .provider .noDuty .user [.«保证收发信息安全»],
    express .user .liability .provider [.«接受未经授权访问或向冒充者披露的风险»]]

-- 追责 · 发生前述访问或披露时，用户不得就上述访问披露或其损失追究平台或人员责任
def paragraph_55820 : Clause :=
  clause 55820 "14.4" "620abdaccea096c0" [
    express .user .ban .group [.«就上述访问披露或其损失追究平台或人员责任»]
      { required := [.«发生前述访问或披露»] }] (sources := [55378])

-- 网络 · 用户应遵守网络服务提供者要求
def paragraph_56195 : Clause :=
  clause 56195 "14.5" "b14b03c99658a2ae" [
    express .user .duty .provider [.«遵守网络服务提供者要求»],
    express .provider .effect .user [.«平台不控制网络访问»],
    express .user .possibility .provider [.«网络不安全和传输暴露数据»]] (needs := ["服务提供者要求"])

-- 网络障碍 · 不能或延迟服务，网络系统或电力故障或罢工劳争骚乱或产能资料不足或火灾洪水风暴爆炸或其他不可抗力或战争政府行为法院命令或第三方不作为时，平台声明免于承担不能或延迟服务责任
def paragraph_56493 : Clause :=
  clause 56493 "15.1" "cc0e635bab08a2f1" [
    express .provider .disclaimer .user [.«不能或延迟服务责任»]
      { required := [.«不能或延迟服务»],
        alternatives := [.«网络系统或电力故障», .«罢工劳争骚乱或产能资料不足», .«火灾洪水风暴爆炸或其他不可抗力», .«战争政府行为法院命令或第三方不作为»] }]

-- 总则 · 以下均含直接间接特别后果及经济损失，已预见仍主张免责，法定范围另见第15.5条
def paragraph_56955 : Clause :=
  clause 56955 "15.2" "d9450bb913318e16" [] (needs := ["第15_5条适用法保留"]) (reason := "以下均含直接间接特别后果及经济损失，已预见仍主张免责，法定范围另见第15.5条")

-- 访问 · 涉服务或第三方服务访问使用且法律允许免除时，平台声明免于承担访问使用或不能访问使用的相关损失
def paragraph_57226 : Clause :=
  clause 57226 "15.2.a" "c625b2010057d270" [
    express .provider .disclaimer .user [.«访问使用或不能访问使用的相关损失»]
      { required := [.«涉服务或第三方服务访问使用», .«法律允许免除»] }] (sources := [56955])

-- 误用 · 涉服务或第三方服务使用误用且法律允许免除时，平台声明免于承担使用误用相关损失
def paragraph_57439 : Clause :=
  clause 57439 "15.2.b" "14329ae898078a18" [
    express .provider .disclaimer .user [.«使用误用相关损失»]
      { required := [.«涉服务或第三方服务使用误用», .«法律允许免除»] }] (sources := [56955])

-- 瑕疵 · 服务缺陷错误等且法律允许免除时，平台声明免于承担服务或第三方服务瑕疵相关损失
def paragraph_57511 : Clause :=
  clause 57511 "15.2.c" "24d1bb53fcafa6b2" [
    express .provider .disclaimer .user [.«服务或第三方服务瑕疵相关损失»]
      { required := [.«服务缺陷错误等», .«法律允许免除»] }] (sources := [56955])

-- 遗漏 · 内容错误遗漏且法律允许免除时，平台声明免于承担内容错误遗漏相关损失
def paragraph_57677 : Clause :=
  clause 57677 "15.2.d" "05567bc379d90b11" [
    express .provider .disclaimer .user [.«内容错误遗漏相关损失»]
      { required := [.«内容错误遗漏», .«法律允许免除»] }] (sources := [56955])

-- 内容 · 涉内容访问且法律允许免除时，平台声明免于承担使用接触或拒绝访问内容损失
def paragraph_57741 : Clause :=
  clause 57741 "15.2.e" "051c3ebc28574b3e" [
    express .provider .disclaimer .user [.«使用接触或拒绝访问内容损失»]
      { required := [.«涉内容访问», .«法律允许免除»] }] (sources := [56955])

-- 系统 · 列明技术问题且法律允许免除时，平台声明免于承担系统通讯消息设备及恶意程序相关损失
def paragraph_57824 : Clause :=
  clause 57824 "15.2.f" "d07b84cb6f630dd6" [
    express .provider .disclaimer .user [.«系统通讯消息设备及恶意程序相关损失»]
      { required := [.«列明技术问题», .«法律允许免除»] }] (sources := [56955])

-- 费用 · 涉产品资料交易等费用且法律允许免除时，平台声明免于承担交易或替代行为费用损失
def paragraph_58206 : Clause :=
  clause 58206 "15.2.g" "0e4a56eb95db56fa" [
    express .provider .disclaimer .user [.«交易或替代行为费用损失»]
      { required := [.«涉产品资料交易等费用», .«法律允许免除»] }] (sources := [56955])

-- 数据 · 未授权存储修改或传输且法律允许免除时，平台声明免于承担未授权存储修改传输损失
def paragraph_58403 : Clause :=
  clause 58403 "15.2.h" "90f2661e063df7d6" [
    express .provider .disclaimer .user [.«未授权存储修改传输损失»]
      { required := [.«未授权存储修改或传输», .«法律允许免除»] }] (sources := [56955])

-- 依赖 · 涉依服务或第三方服务取得产品等且法律允许免除时，平台声明免于承担通过服务获得或依赖的资料产品等损失
def paragraph_58466 : Clause :=
  clause 58466 "15.2.i" "928c14a6a8e2ec7b" [
    express .provider .disclaimer .user [.«通过服务获得或依赖的资料产品等损失»]
      { required := [.«涉依服务或第三方服务取得产品等», .«法律允许免除»] }] (sources := [56955])

-- 三方 · 第三方经服务或第三方服务作出陈述或行为且法律允许免除时，平台声明免于承担第三方陈述或行为相关损失
def paragraph_58745 : Clause :=
  clause 58745 "15.2.j" "14a9087ae18294d6" [
    express .provider .disclaimer .user [.«第三方陈述或行为相关损失»]
      { required := [.«第三方经服务或第三方服务作出陈述或行为», .«法律允许免除»] }] (sources := [56955])

-- 其他 · 其他服务或第三方服务关联损害且法律允许免除时，平台声明免于承担疏忽等服务相关其他损害
def paragraph_58851 : Clause :=
  clause 58851 "15.2.k" "f6cd001b3da1169b" [
    express .provider .disclaimer .user [.«疏忽等服务相关其他损害»]
      { required := [.«其他服务或第三方服务关联损害», .«法律允许免除»] }] (sources := [56955])

-- 分享 · 分享信息资料时，用户承担的责任为自担分享信息被复制转载篡改或非法使用风险
def paragraph_58963 : Clause :=
  clause 58963 "15.3" "3d9d30bdf6147499" [
    express .user .liability .provider [.«自担分享信息被复制转载篡改或非法使用风险»] { required := [.«分享信息资料»] },
    express .provider .disclaimer .user [.«分享相关风险责任»]
      { required := [.«分享信息资料», .«法律允许免除»] }]
    (needs := ["第15_5条适用法保留"])

-- 风险 · 服务使用相关风险致损时，用户承担的责任为承担他人威胁诽谤侵权匿名假名等风险损失
def paragraph_59399 : Clause :=
  clause 59399 "15.4" "b535c7b19e5e78f1" [
    express .user .liability .provider [.«承担他人威胁诽谤侵权匿名假名等风险损失»] { required := [.«服务使用相关风险致损»] }]

-- 上限 · 不能免除时才转入下列金额上限，适法与金额均另查
def paragraph_59792 : Clause :=
  clause 59792 "15.5" "5d5ce1b0d5f41fad" [
    express .provider .effect .user [.«本节和其他条款仅在法律允许范围有效»],
    express .provider .effect .user [.«转入总额上限»]
      { required := [.«涉服务协议或违约损失», .«法律容许限额»],
        excluded := [.«责任能被排除»] }]

-- 付费 · 付费服务用户且涉服务协议或违约损失且法律容许限额，排除责任能被排除时，平台对应的效果为总额以事由发生前六个月已付服务费为限
def paragraph_60273 : Clause :=
  clause 60273 "15.5.(a)" "ca74f6a8f5888b4c" [
    express .provider .effect .user [.«总额以事由发生前六个月已付服务费为限»]
      { required := [.«付费服务用户», .«涉服务协议或违约损失», .«法律容许限额»],
        excluded := [.«责任能被排除»] }]
    (needs := ["第15_5条适用法保留"])

-- 免费 · 免费服务用户且涉服务协议或违约损失且法律容许限额，排除责任能被排除时，平台对应的效果为总额以一百美元为限
def paragraph_60428 : Clause :=
  clause 60428 "15.5.(b)" "125f0788b9614d97" [
    express .provider .effect .user [.«总额以一百美元为限»]
      { required := [.«免费服务用户», .«涉服务协议或违约损失», .«法律容许限额»],
        excluded := [.«责任能被排除»] }]
    (needs := ["第15_5条适用法保留"])

-- 赔偿 · 本人对平台的全额补偿及使免受损害包括间接联系
def paragraph_60493 : Clause :=
  clause 60493 "15.6" "563cf88b2d770a57" [] (reason := "本人对平台的全额补偿及使免受损害包括间接联系")

-- 账号 · 平台遭追索或受损与下列事由直接或间接相关，本人访问使用服务或第三方服务或他人借本人标识或账号访问使用时，用户应全额赔偿并使平台免受损害
def paragraph_60743 : Clause :=
  clause 60743 "15.6.a" "cd000ef46c1de3d4" [
    express .user .duty .provider [.«全额赔偿并使平台免受损害»]
      { required := [.«平台遭追索或受损与下列事由直接或间接相关»],
        alternatives := [.«本人访问使用服务或第三方服务», .«他人借本人标识或账号访问使用»] }] (sources := [60493])

-- 管理 · 可访问管理员账号且组织成员涉服务作为不作为与平台损失追索直接或间接相关时，用户应全额赔偿并使平台免受损害
def paragraph_61063 : Clause :=
  clause 61063 "15.6.b" "7135c9784ccef5d9" [
    express .user .duty .provider [.«全额赔偿并使平台免受损害»]
      { required := [.«可访问管理员账号», .«组织成员涉服务作为不作为与平台损失追索直接或间接相关»] }] (sources := [60493])

-- 违约 · 平台遭追索或受损与下列事由直接或间接相关，本人违反条款或借本人标识或账号使用服务的他人违反条款时，用户应全额赔偿并使平台免受损害
def paragraph_61256 : Clause :=
  clause 61256 "15.6.c" "5a300adbaf2d99f2" [
    express .user .duty .provider [.«全额赔偿并使平台免受损害»]
      { required := [.«平台遭追索或受损与下列事由直接或间接相关»],
        alternatives := [.«本人违反条款», .«借本人标识或账号使用服务的他人违反条款»] }] (sources := [60493])

-- 举报 · 发现违约或收到违约举报时，平台有权不经通知删除屏蔽限制暂停终止账号与服务或追责、终止组织关系删除通讯录或限制消息新增成员好友
def paragraph_61595 : Clause :=
  clause 61595 "16.1" "1d8b13da40f1a8d3" [
    express .provider .power .user [.«不经通知删除屏蔽限制暂停终止账号与服务或追责», .«终止组织关系删除通讯录或限制消息新增成员好友»]
      { alternatives := [.«发现违约», .«收到违约举报»] } (reading := .reportSuffices),
    express .provider .power .user [.«不经通知删除屏蔽限制暂停终止账号与服务或追责», .«终止组织关系删除通讯录或限制消息新增成员好友»]
      { required := [.«违约属实»],
        alternatives := [.«发现违约», .«收到违约举报»] } (reading := .violationRequired)]

-- 赔偿 · 用户信息或功能使用违约或侵权所致，第三人向公司或关联方索赔或公司或关联方损失时，用户应足额赔偿含合理律师费
def paragraph_62456 : Clause :=
  clause 62456 "16.2" "e4f7a4fcf77b8132" [
    express .user .duty .group [.«足额赔偿含合理律师费»]
      { required := [.«用户信息或功能使用违约或侵权所致»],
        alternatives := [.«第三人向公司或关联方索赔», .«公司或关联方损失»] }]

-- 通知 · 适用于有关本条款的通知与通讯
def paragraph_62974 : Clause :=
  clause 62974 "@62974" "d589401e4fe5e7d4" [] (reason := "适用于有关本条款的通知与通讯")

-- 地址 · 使用收件人最新通知地址或传真号时，双方可当面邮寄传真或电子送交
def paragraph_63040 : Clause :=
  clause 63040 "17.a" "005b2f320f95c722" [
    express .parties .permission .provider [.«当面邮寄传真或电子送交»]
      { required := [.«使用收件人最新通知地址或传真号»] }] (sources := [62974])

-- 当面 · 当面交付时，双方对应的效果为视为收到通知
def paragraph_63208 : Clause :=
  clause 63208 "17.b" "3e1acb64426a80b4" [
    express .parties .effect .provider [.«视为收到通知»] { required := [.«当面交付»] }] (sources := [62974])

-- 邮寄 · 寄出后第二天时，双方对应的效果为视为收到通知
def paragraph_63284 : Clause :=
  clause 63284 "17.c" "4327a8eba79cb49b" [
    express .parties .effect .provider [.«视为收到通知»] { required := [.«寄出后第二天»] }] (sources := [62974])

-- 传真 · 传真机出具向对方号码完整发送报告时，双方对应的效果为视为收到通知
def paragraph_63379 : Clause :=
  clause 63379 "17.d" "fced65707ffeb155" [
    express .parties .effect .provider [.«视为收到通知»]
      { required := [.«传真机出具向对方号码完整发送报告»] }] (sources := [62974])

-- 出站 · 平台电子通知已交付时，平台对应的效果为用户视为收到电子通知
def paragraph_63634 : Clause :=
  clause 63634 "17.e" "dba70addc6548e44" [
    express .provider .effect .user [.«用户视为收到电子通知»] { required := [.«平台电子通知已交付»] },
    express .provider .effect .user [.«平台所收交付报告构成交付确定证据»]
      { required := [.«平台收到电子交付报告»] }] (sources := [62974])

-- 入站 · 平台打开用户电子通知时，用户对应的效果为平台视为收到电子通知
def paragraph_63869 : Clause :=
  clause 63869 "17.f" "c9fa9bcaec7f6f7e" [
    express .user .effect .provider [.«平台视为收到电子通知»]
      { required := [.«平台打开用户电子通知»] }] (sources := [62974])

-- 分流 · 本表以居住地或注册地决定主体适法和争议方式
def paragraph_63989 : Clause :=
  clause 63989 "18.1" "1d2128da0f0ecbeb" [] (reason := "本表以居住地或注册地决定主体适法和争议方式")

-- 地区 · 表列居住或注册地
def paragraph_64194 : Clause :=
  clause 64194 "18.1@64194" "a83fbd4b920263af" [] (sources := [63989]) (reason := "表列居住或注册地")

-- 主体 · 本列对应地区签约实体
def paragraph_64226 : Clause :=
  clause 64226 "18.1@64226" "62156839370f2b8a" [] (sources := [63989]) (reason := "本列对应地区签约实体")

-- 适法 · 本列对应法律
def paragraph_64245 : Clause :=
  clause 64245 "18.1@64245" "3a85aae6e02455eb" [] (sources := [63989]) (reason := "本列对应法律")

-- 程序 · 本列对应争议解决路径
def paragraph_64259 : Clause :=
  clause 64259 "18.1@64259" "7eefb5c30859f4c0" [] (sources := [63989]) (reason := "本列对应争议解决路径")

-- 一区 · 美国行的范围为除日本外其余地区
def paragraph_64285 : Clause :=
  clause 64285 "18.1@64285" "9bcdde8a6871447a" [
    express .provider .effect .user [.«属第一行»] { required := [.«非日本地区居住或注册»] }] (sources := [63989])

-- 主体 · 非日本地区居住或注册时，双方对应的效果为与DingTalk新加坡公司签约
def paragraph_64321 : Clause :=
  clause 64321 "18.1@64321" "63167d1e64641862" [
    express .parties .effect .provider [.«与DingTalk新加坡公司签约»]
      { required := [.«非日本地区居住或注册»] }] (sources := [64285])

-- 适法 · 非日本地区居住或注册时，双方对应的效果为适用新加坡法律
def paragraph_64358 : Clause :=
  clause 64358 "18.1@64358" "0d2a27b02f7a7c88" [
    express .parties .effect .provider [.«适用新加坡法律»]
      { required := [.«非日本地区居住或注册»] }] (sources := [64285])

-- 程序 · 非日本地区居住或注册时，双方对应的效果为适用争议方式一
def paragraph_64376 : Clause :=
  clause 64376 "18.1@64376" "95da059b0c5e42d7" [
    express .parties .effect .provider [.«适用争议方式一»]
      { required := [.«非日本地区居住或注册»] }] (sources := [64285])

-- 二区 · 日本分流保留，不并入美国情形
def paragraph_64404 : Clause :=
  clause 64404 "18.1@64404" "aaad9dc93b1b3069" [
    express .provider .effect .user [.«属第二行»] { required := [.«日本居住或注册»] }] (sources := [63989])

-- 主体 · 日本居住或注册时，双方对应的效果为与DingTalk日本公司签约
def paragraph_64410 : Clause :=
  clause 64410 "18.1@64410" "1e6dd5e6ba6f6323" [
    express .parties .effect .provider [.«与DingTalk日本公司签约»]
      { required := [.«日本居住或注册»] }] (sources := [64404])

-- 适法 · 日本居住或注册时，双方对应的效果为适用日本法律
def paragraph_64436 : Clause :=
  clause 64436 "18.1@64436" "2e2a976ef3333841" [
    express .parties .effect .provider [.«适用日本法律»]
      { required := [.«日本居住或注册»] }] (sources := [64404])

-- 程序 · 日本居住或注册时，双方对应的效果为适用争议方式二
def paragraph_64450 : Clause :=
  clause 64450 "18.1@64450" "af63814f8d30a512" [
    express .parties .effect .provider [.«适用争议方式二»]
      { required := [.«日本居住或注册»] }] (sources := [64404])

-- 仲裁 · 非日本地区居住或注册且源于协议或与其有关的争议时，双方应提交新加坡国际仲裁中心依其规则终局仲裁
def paragraph_64507 : Clause :=
  clause 64507 "@64507" "4c1dd439c61463fc" [
    express .parties .duty .provider [.«提交新加坡国际仲裁中心依其规则终局仲裁»]
      { required := [.«非日本地区居住或注册», .«源于协议或与其有关的争议»] },
    express .parties .effect .provider [.«仲裁地新加坡英文独任»] { required := [.«适用第一种仲裁»] },
    express .parties .duty .provider [.«严格保密程序和裁决等»]
      { required := [.«适用第一种仲裁»] }] (sources := [64376])
    (needs := ["新加坡国际仲裁中心规则"])

-- 法院 · 日本居住或注册且源于协议或与其有关的争议时，双方应依法提交东京地方法院一审
def paragraph_65245 : Clause :=
  clause 65245 "@65245" "9d558f45beb45468" [
    express .parties .duty .provider [.«依法提交东京地方法院一审»]
      { required := [.«日本居住或注册», .«源于协议或与其有关的争议»] }] (sources := [64450])

-- 分割 · 条款无效或条款不可执行时，双方对应的效果为可分离且其余条款有效
def paragraph_65535 : Clause :=
  clause 65535 "18.2" "c6400ad055a94d1a" [
    express .parties .effect .provider [.«可分离且其余条款有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 年龄 · 用户应年满十六岁或达到当地最低同意年龄
def paragraph_65692 : Clause :=
  clause 65692 "18.3" "4d9f688057ae9317" [
    express .user .duty .provider [.«年满十六岁或达到当地最低同意年龄»],
    express .minor .duty .provider [.«使用前取得父母或监护人同意»] { required := [.«未满当地最低年龄»] }]

-- 转让 · 排除钉钉事先书面同意时，用户不得转让协议权利
def paragraph_65978 : Clause :=
  clause 65978 "18.4" "3d5b08a2f7e56e0a" [
    express .user .ban .provider [.«转让协议权利»] { excluded := [.«钉钉事先书面同意»] },
    express .provider .power .user [.«自行决定向任意第三方转移全部权义»],
    express .parties .effect .provider [.«仅双方可主张执行且不为第三人设权»]]

-- 承继 · 双方对应的效果为约束本人平台及平台继受人受让人、更名合并改组等不影响约束
def paragraph_66397 : Clause :=
  clause 66397 "18.5" "4743736eebd91ba9" [
    express .parties .effect .provider [.«约束本人平台及平台继受人受让人», .«更名合并改组等不影响约束»]]

-- 延迟 · 未行使或迟延行使时，平台对应的效果为不构成弃权且不影响行使
def paragraph_66757 : Clause :=
  clause 66757 "18.6" "4ea94befa64801a5" [
    express .provider .effect .user [.«不构成弃权且不影响行使»] { required := [.«未行使或迟延行使»] }]

-- 弃权 · 已就过失或违约弃权时，平台对应的效果为不代表放弃其他或以后同类行为权利
def paragraph_66962 : Clause :=
  clause 66962 "18.7" "4a93f3831ec44558" [
    express .provider .effect .user [.«不代表放弃其他或以后同类行为权利»] { required := [.«已就过失或违约弃权»] }]

-- 整合 · 同一事项且双方此前有约定时，平台适用顺序为本协议取代此前同事项约定
def paragraph_67157 : Clause :=
  clause 67157 "18.8" "0ea0095914d691d1" [
    express .provider .priority .user [.«本协议取代此前同事项约定»]
      { required := [.«同一事项», .«双方此前有约定»] }
      (takesPriority := ["此前口头书面协议及沟通"])]
    (needs := ["此前口头书面协议及沟通"])

-- 记录 · 范围及于冒名与未征得同意的行为，效力限约定
def paragraph_67439 : Clause :=
  clause 67439 "18.9" "7448bb0ec3039ba6" [
    express .provider .effect .user [.«所列记录对用户有约束且为确证»]
      { alternatives := [.«平台记录», .«本人或声称本人及代理等经服务或第三方服务操作记录», .«平台及授权人维护的服务相关记录»] },
    express .provider .effect .user [.«平台自行决定相关事项且对用户终局约束»]]

-- 第三人 · 非条款当事人，排除获准受让人或承继人时，第三方对应的效果为非当事人不得依第三人权利法等执行
def paragraph_68499 : Clause :=
  clause 68499 "18.10" "38c8663a98bc38d6" [
    express .external .effect .provider [.«非当事人不得依第三人权利法等执行»]
      { required := [.«非条款当事人»],
        excluded := [.«获准受让人或承继人»] }]
    (needs := ["新加坡第三人权利合同法或类似法"])

-- 免责 · 相应程度因超出合理控制造成时，双方声明免于承担合理控制外原因所致不履行障碍瑕疵延误变更
def paragraph_68971 : Clause :=
  clause 68971 "18.11" "60bc52c668541cbf" [
    express .parties .disclaimer .provider [.«合理控制外原因所致不履行障碍瑕疵延误变更»]
      { required := [.«相应程度因超出合理控制造成»] }]

-- 天灾 · 自然灾害政府行为司法行政命令恐怖骚乱战争时，双方对应的效果为属所列不可控情形例子
def paragraph_69169 : Clause :=
  clause 69169 "18.11.a" "8e31ef09fb5e22a3" [
    express .parties .effect .provider [.«属所列不可控情形例子»]
      { required := [.«自然灾害政府行为司法行政命令恐怖骚乱战争»] }] (sources := [68971])

-- 维护 · 服务软硬件维护或故障时，双方对应的效果为属所列不可控情形例子
def paragraph_69275 : Clause :=
  clause 69275 "18.11.b" "f37b6ea5ae22f5b5" [
    express .parties .effect .provider [.«属所列不可控情形例子»]
      { required := [.«服务软硬件维护或故障»] }] (sources := [68971])

-- 三方 · 公共服务或第三人原因时，双方对应的效果为属所列不可控情形例子
def paragraph_69388 : Clause :=
  clause 69388 "18.11.c" "fbb5c4ce2387e72f" [
    express .parties .effect .provider [.«属所列不可控情形例子»]
      { required := [.«公共服务或第三人原因»] }] (sources := [68971])

-- 联系 · 对条款有疑问时，用户可通过应用客服或邮件联系
def paragraph_69529 : Clause :=
  clause 69529 "@69529" "e4b38fb77d8ceb54" [
    express .user .permission .provider [.«通过应用客服或邮件联系»] { required := [.«对条款有疑问»] }]

def agreement : Agreement where
  version := "alibaba-dingtalk-services-us-43ed63cf740c361f"
  operator := "DingTalk (Singapore) Private Limited（美国居住或注册路径），日本行 DINGTALK Kabushiki Kaisha 仅保留分流"
  clauses := [
    paragraph_130, paragraph_164, paragraph_572, paragraph_792,
    paragraph_1569, paragraph_2229, paragraph_3298, paragraph_3556,
    paragraph_3709, paragraph_3794, paragraph_3901, paragraph_4720,
    paragraph_4816, paragraph_5012, paragraph_5133, paragraph_5756,
    paragraph_5860, paragraph_6042, paragraph_6297, paragraph_6395,
    paragraph_6967, paragraph_7172, paragraph_7291, paragraph_7428,
    paragraph_7498, paragraph_7811, paragraph_7890, paragraph_8106,
    paragraph_8187, paragraph_8260, paragraph_8342, paragraph_8645,
    paragraph_8996, paragraph_9104, paragraph_9304, paragraph_9700,
    paragraph_9786, paragraph_9850, paragraph_10305, paragraph_10510,
    paragraph_10559, paragraph_10671, paragraph_10721, paragraph_10807,
    paragraph_11192, paragraph_11443, paragraph_11513, paragraph_11537,
    paragraph_11616, paragraph_11737, paragraph_11825, paragraph_12366,
    paragraph_12707, paragraph_12749, paragraph_13029, paragraph_13139,
    paragraph_13298, paragraph_13362, paragraph_13682, paragraph_14453,
    paragraph_15237, paragraph_15942, paragraph_16585, paragraph_17351,
    paragraph_17724, paragraph_18756, paragraph_19033, paragraph_19355,
    paragraph_20325, paragraph_20999, paragraph_22360, paragraph_22855,
    paragraph_23217, paragraph_23772, paragraph_23889, paragraph_23976,
    paragraph_24029, paragraph_24145, paragraph_24706, paragraph_25176,
    paragraph_25478, paragraph_25621, paragraph_25701, paragraph_25745,
    paragraph_25803, paragraph_25887, paragraph_25981, paragraph_26246,
    paragraph_26398, paragraph_26775, paragraph_27098, paragraph_27180,
    paragraph_27301, paragraph_27528, paragraph_27633, paragraph_27787,
    paragraph_27915, paragraph_28088, paragraph_28434, paragraph_28559,
    paragraph_28702, paragraph_28972, paragraph_29113, paragraph_29401,
    paragraph_29786, paragraph_29889, paragraph_30330, paragraph_30386,
    paragraph_30617, paragraph_30838, paragraph_31313, paragraph_31575,
    paragraph_31782, paragraph_31916, paragraph_32304, paragraph_32836,
    paragraph_33011, paragraph_33602, paragraph_34066, paragraph_34533,
    paragraph_34931, paragraph_35349, paragraph_35397, paragraph_35577,
    paragraph_35655, paragraph_36168, paragraph_36737, paragraph_37176,
    paragraph_37352, paragraph_37851, paragraph_38182, paragraph_38429,
    paragraph_38824, paragraph_39085, paragraph_39392, paragraph_40102,
    paragraph_40689, paragraph_40918, paragraph_41709, paragraph_41904,
    paragraph_42401, paragraph_42817, paragraph_43650, paragraph_43884,
    paragraph_44082, paragraph_45104, paragraph_45341, paragraph_45779,
    paragraph_45959, paragraph_46066, paragraph_46163, paragraph_46313,
    paragraph_46608, paragraph_47974, paragraph_48342, paragraph_49369,
    paragraph_49733, paragraph_49849, paragraph_50254, paragraph_50590,
    paragraph_50959, paragraph_51014, paragraph_51088, paragraph_51159,
    paragraph_51204, paragraph_51474, paragraph_51928, paragraph_52178,
    paragraph_52412, paragraph_52784, paragraph_52826, paragraph_52865,
    paragraph_53612, paragraph_53799, paragraph_54337, paragraph_54424,
    paragraph_54501, paragraph_54708, paragraph_54879, paragraph_54965,
    paragraph_55118, paragraph_55378, paragraph_55820, paragraph_56195,
    paragraph_56493, paragraph_56955, paragraph_57226, paragraph_57439,
    paragraph_57511, paragraph_57677, paragraph_57741, paragraph_57824,
    paragraph_58206, paragraph_58403, paragraph_58466, paragraph_58745,
    paragraph_58851, paragraph_58963, paragraph_59399, paragraph_59792,
    paragraph_60273, paragraph_60428, paragraph_60493, paragraph_60743,
    paragraph_61063, paragraph_61256, paragraph_61595, paragraph_62456,
    paragraph_62974, paragraph_63040, paragraph_63208, paragraph_63284,
    paragraph_63379, paragraph_63634, paragraph_63869, paragraph_63989,
    paragraph_64194, paragraph_64226, paragraph_64245, paragraph_64259,
    paragraph_64285, paragraph_64321, paragraph_64358, paragraph_64376,
    paragraph_64404, paragraph_64410, paragraph_64436, paragraph_64450,
    paragraph_64507, paragraph_65245, paragraph_65535, paragraph_65692,
    paragraph_65978, paragraph_66397, paragraph_66757, paragraph_66962,
    paragraph_67157, paragraph_67439, paragraph_68499, paragraph_68971,
    paragraph_69169, paragraph_69275, paragraph_69388, paragraph_69529]

end Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf
