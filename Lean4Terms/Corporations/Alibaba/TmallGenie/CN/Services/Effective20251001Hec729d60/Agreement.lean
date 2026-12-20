import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60

open Lean4Terms.Agreements

-- 更新 · 表述调整，另留历史入口
def paragraph_17 : Clause :=
  clause 17 "@17" "d600ad8b618646bb" [] (needs := ["历史版本"]) (reason := "表述调整，另留历史入口")

-- 欢迎 · 天猫精灵产品与服务
def paragraph_101 : Clause :=
  clause 101 "@101" "2ae550efb6419c96" [] (reason := "天猫精灵产品与服务")

-- 阅读 · 用户应注册登录使用前理解全部条款并关注责任限制收费争议等
def paragraph_126 : Clause :=
  clause 126 "@126" "aebd5afa10c68dc1" [
    express .user .duty .provider [.«注册登录使用前理解全部条款并关注责任限制收费争议等»],
    express .provider .possibility .user [.«加粗下划线或单独提示»]]

-- 监护 · 未满十八岁或因智力精神健康不具完全能力时，用户应监护指导陪同阅读并获同意陪同使用
def paragraph_248 : Clause :=
  clause 248 "@248" "37c35c573b8242fd" [
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 同意 · 点击同意或其他接受行为时，用户对应的效果为视为已读理解同意协议及更新
def paragraph_337 : Clause :=
  clause 337 "@337" "ef202f9696117a2f" [
    express .user .effect .provider [.«视为已读理解同意协议及更新»] { alternatives := [.«点击同意», .«其他接受行为»] },
    express .user .permission .provider [.«向旗舰店电话或人工客服咨询»] { alternatives := [.«政策服务疑问», .«意见建议»] },
    express .user .ban .provider [.«继续操作»] { alternatives := [.«不同意条款更新», .«不能准确理解解释»] },
    express .user .permission .provider [.«退出服务»]
      { required := [.«符合退出条件»],
        alternatives := [.«不同意条款更新», .«不能准确理解解释»] }]

-- 主体 · 双方对应的效果为与服务提供者及所列关联公司签约、附件及现有未来规则公告纳入且同效
def paragraph_632 : Clause :=
  clause 632 "@632" "3041bdda928295ae" [
    express .parties .effect .provider [.«与服务提供者及所列关联公司签约», .«附件及现有未来规则公告纳入且同效»]]
    (needs := ["附件", "服务条款及业务活动规则"])

-- 修订 · 平台有权按发展运营需要修订
def paragraph_834 : Clause :=
  clause 834 "@834" "ecbbd7a0cc8b67fd" [
    express .provider .power .user [.«按发展运营需要修订»],
    express .provider .duty .user [.«公示等公告通知»] { required := [.«有修订»], excluded := [.«法规另定»] },
    express .parties .effect .provider [.«更新公布后于法定生效日期后自动生效并纳入协议»] { required := [.«已公布修订»] },
    express .user .permission .provider [.«立即停用»] { required := [.«不同意变更»] },
    express .user .permission .provider [.«退出服务»] { required := [.«不同意变更», .«符合退出条件»] },
    express .user .effect .provider [.«视为无异议同意遵守»] { required := [.«变更后继续用»] }]

-- 自有设备 · 平台对应的效果为自研联网语音设备含未来精灵和天猫精灵各类终端
def paragraph_1256 : Clause :=
  clause 1256 "1.1" "b290e9cf3f9f4dcd" [
    express .provider .effect .user [.«自研联网语音设备含未来精灵和天猫精灵各类终端»]]

-- 内置设备 · 平台对应的效果为第三方研发内置AliGenie为Inside
def paragraph_1451 : Clause :=
  clause 1451 "1.2" "b972ba05b8d23b66" [
    express .provider .effect .user [.«第三方研发内置AliGenie为Inside»],
    express .provider .effect .user [.«终端设备统含自有和Inside»] { excluded := [.«另有明示»] }]

-- 助手 · 平台对应的效果为客端唤醒与云端语音语义合成生成许可及服务含第三方技能
def paragraph_1575 : Clause :=
  clause 1575 "1.3" "645753cc65635d33" [
    express .provider .effect .user [.«客端唤醒与云端语音语义合成生成许可及服务含第三方技能»]]

-- 客户端 · 平台对应的效果为移动应用含配网登录声纹录制对话呈现等
def paragraph_1801 : Clause :=
  clause 1801 "1.4" "4e58dfe563983ba1" [
    express .provider .effect .user [.«移动应用含配网登录声纹录制对话呈现等»]]

-- 服务 · 平台对应的效果为语音技术娱乐生活购物家居技能等覆盖客户端自有设备与内置助手
def paragraph_1916 : Clause :=
  clause 1916 "1.5" "bbbd30a16a3409c4" [
    express .provider .effect .user [.«语音技术娱乐生活购物家居技能等覆盖客户端自有设备与内置助手»]]

-- 经营者 · 平台对应的效果为四家列名公司运营提供
def paragraph_2122 : Clause :=
  clause 2122 "1.6" "37dd770bcd2c54ee" [
    express .provider .effect .user [.«四家列名公司运营提供»]] (sources := [632])

-- 范围 · 客户端配网登录主体或实际使用含共用者时，用户对应的效果为属用户
def paragraph_2213 : Clause :=
  clause 2213 "1.7" "456a883036ba9406" [
    express .user .effect .provider [.«属用户»] { alternatives := [.«客户端配网登录主体», .«实际使用含共用者»] }]

-- 外部 · 平台对应的效果为内置非直接提供服务属第三方服务
def paragraph_2304 : Clause :=
  clause 2304 "1.8" "cc30a66781cd0144" [
    express .provider .effect .user [.«内置非直接提供服务属第三方服务»]]

-- 定制 · 平台可能与品牌方定制外观软件及功能
def paragraph_2416 : Clause :=
  clause 2416 "1.9" "a285017e8789e913" [
    express .provider .possibility .user [.«与品牌方定制外观软件及功能»],
    express .external .effect .provider [.«运营维护特别定制服务»] { required := [.«属第三方特别定制»] },
    express .provider .disclaimer .user [.«特别定制服务责任»]
      { required := [.«属第三方特别定制»],
        excluded := [.«法律明定»] },
    express .user .advice .provider [.«区分定制功能»]]

-- 关联 · 相关主体对应的效果为控制被控共同受控为关联
def paragraph_2568 : Clause :=
  clause 2568 "1.10" "48c35c619bcbec9c" [
    express .group .effect .provider [.«控制被控共同受控为关联»],
    express .group .effect .provider [.«属控制»]
      { alternatives := [.«股权过半», .«投票权过半», .«协议等实质控制经营交易»] }]

-- 前提 · 用户应使用前经合法渠道购买并拥有自有品牌或内置终端
def paragraph_2717 : Clause :=
  clause 2717 "2.1.1" "552c3e2008287d58" [
    express .user .duty .provider [.«使用前经合法渠道购买并拥有自有品牌或内置终端»]]

-- 客户端 · 用户应下载适配版本联机配套使用
def paragraph_2795 : Clause :=
  clause 2795 "2.1.2" "c77a4737eb140518" [
    express .user .duty .provider [.«下载适配版本联机配套使用»],
    express .user .permission .provider [.«有限不可转让非独占使用客户端»] { required := [.«合法使用精灵终端»] },
    express .provider .priority .user [.«客户端类型»]
      (takesPriority := ["实际提供"])]
    (needs := ["实际提供", "第5.5条"])

-- 渠道 · 用户可由指定网站或授权第三方取得客户端
def paragraph_2962 : Clause :=
  clause 2962 "2.1.3" "2a55a2e0527da17f" [
    express .user .permission .provider [.«由指定网站或授权第三方取得客户端»],
    express .provider .disclaimer .user [.«保证正常使用»] { required := [.«未授权第三方取得»] },
    express .provider .disclaimer .user [.«软件来源导致损失»]
      { required := [.«未授权第三方取得»],
        excluded := [.«天猫精灵过错»] }]

-- 内置 · 通过内置设备使用助手时，用户应合法占有使用内置设备
def paragraph_3114 : Clause :=
  clause 3114 "2.2.1" "e395c45f1063f600" [
    express .user .duty .provider [.«合法占有使用内置设备»] { required := [.«通过内置设备使用助手»] }]

-- 助手 · 合法占有使用内置设备且完全守约时，用户可限当前内置设备有限非独占不可转让使用助手
def paragraph_3178 : Clause :=
  clause 3178 "2.2.2" "c5c13197d3d4af88" [
    express .user .permission .provider [.«限当前内置设备有限非独占不可转让使用助手»]
      { required := [.«合法占有使用内置设备», .«完全守约»] },
    express .provider .effect .user [.«非出售且保留未明示授予权利»],
    express .user .ban .provider [.«复制或另装助手软件», .«分发或提供第三方助手»]
      { required := [.«通过内置设备使用助手»] }] (sources := [3114])

-- 区分 · 平台对应的效果为仅天猫精灵服务由天猫精灵提供
def paragraph_3365 : Clause :=
  clause 3365 "2.2.3" "43800c8ca016a5fa" [
    express .provider .effect .user [.«仅天猫精灵服务由天猫精灵提供»],
    express .user .advice .provider [.«区分第三方服务»]
      { required := [.«通过内置设备使用助手»],
        excluded := [.«特别说明»] }]

-- 物联 · 使用连接前时，用户应合法拥有自有终端或内置设备并拥有支持连接的物联设备
def paragraph_3460 : Clause :=
  clause 3460 "2.3.1" "8c91a536a9864fba" [
    express .user .duty .provider [.«合法拥有自有终端或内置设备并拥有支持连接的物联设备»] { required := [.«使用连接前»] },
    express .user .advice .provider [.«阅读品牌说明咨询客服»]] (needs := ["产品说明书"])

-- 便捷连接 · 拥有精灵硬件和适配物联设备且自动发现开启时，平台应自动寻找并请求授权
def paragraph_3642 : Clause :=
  clause 3642 "2.3.2" "b008947950eeee6a" [
    express .provider .duty .user [.«自动寻找并请求授权»] { required := [.«拥有精灵硬件和适配物联设备», .«自动发现开启»] },
    express .user .permission .provider [.«语音或应用授权»] { required := [.«确认合法拥有设备»] },
    express .provider .duty .user [.«自动连接对应设备»]
      { required := [.«拥有精灵硬件和适配物联设备», .«已授权连接», .«自动连接开启»] },
    express .user .permission .provider [.«通过发现设置关闭自动寻找或连接»]] (sources := [3460])

-- 升级 · 平台尽力开发新功能
def paragraph_3876 : Clause :=
  clause 3876 "2.4" "e71eb2aafec85c8e" [
    express .provider .effort .user [.«开发新功能»],
    express .provider .duty .user [.«不时提供软件更新»],
    express .provider .possibility .user [.«增加修改现有功能»] { alternatives := [.«版本差异», .«平台判断»] },
    express .provider .possibility .user [.«暂缓提供»] { required := [.«维护»] },
    express .provider .power .user [.«调整名称功能或展现»]]

-- 独立服务 · 平台对应的效果为签署生效不保证全产品可用
def paragraph_4036 : Clause :=
  clause 4036 "2.5" "26436adb5215f777" [
    express .provider .effect .user [.«签署生效不保证全产品可用»],
    express .provider .possibility .user [.«另需条件或单独协议»],
    express .provider .priority .user [.«特定服务条件»]
      (takesPriority := ["服务页面公示"])]
    (needs := ["服务页面公示"])

-- 登录 · 首次登录且自有精灵设备时，用户应引导输入淘宝账户及验证资料
def paragraph_4161 : Clause :=
  clause 4161 "3.1" "d593c8bd9b25dcd4" [
    express .user .duty .provider [.«引导输入淘宝账户及验证资料»] { required := [.«首次登录», .«自有精灵设备»] },
    express .user .duty .provider [.«单独绑定手机号»] { required := [.«淘宝快捷首次登录», .«自有精灵设备»] },
    express .user .effect .provider [.«完成登录», .«淘宝号为登录号并绑定生成精灵账号»]
      { required := [.«自有精灵设备», .«淘宝登录验证通过», .«已签协议»] },
    express .user .effect .provider [.«绑定精灵账号同步注销不可单独恢复数据权益»]
      { required := [.«自有精灵设备», .«已绑定淘宝», .«已注销淘宝»] },
    express .user .effect .provider [.«不影响淘宝其他产品使用»]
      { required := [.«自有精灵设备», .«单独注销精灵»] }]
    (needs := ["第3.8条", "淘宝平台服务协议@T"])

-- 配网 · 自有精灵设备且完成登录时，用户应依页面配网
def paragraph_4421 : Clause :=
  clause 4421 "3.2" "57d838f1005e6db5" [
    express .user .duty .provider [.«依页面配网»] { required := [.«自有精灵设备», .«完成登录»] },
    express .user .permission .provider [.«正常使用相关功能»]
      { required := [.«自有精灵设备», .«客户端已登录», .«绑定终端联网», .«同一无线网»] }]
    (needs := ["第3.8条"])

-- 主子账号 · 自有精灵设备且主子同意绑定且绑定成功时，平台对应的效果为主账号名设备和交互信息同步给子号、子号名与交互信息同步给主号
def paragraph_4529 : Clause :=
  clause 4529 "3.3" "fd3dcc2ad2ad638b" [
    express .provider .effect .user [.«主账号名设备和交互信息同步给子号», .«子号名与交互信息同步给主号»]
      { required := [.«自有精灵设备», .«主子同意绑定», .«绑定成功»] },
    express .user .advice .provider [.«审慎决定共享»]] (needs := ["第3.8条"])

-- 资料 · 自有精灵设备时，用户应准确完整提供并保持合法真实有效
def paragraph_4733 : Clause :=
  clause 4733 "3.4" "721d0068e9e36ca8" [
    express .user .duty .provider [.«准确完整提供并保持合法真实有效»] { required := [.«自有精灵设备»] },
    express .user .ban .provider [.«昵称头像简介违法侵权不良»] { required := [.«自有精灵设备»] },
    express .provider .power .user [.«限改暂停注销收回账号权限»]
      { required := [.«自有精灵设备»],
        alternatives := [.«发现或接诉虚假骗登», .«账号资料违法侵权不良»] },
    express .provider .disclaimer .user [.«资料处置所致损失»]
      { required := [.«自有精灵设备», .«资料违规处置致损»] }]
    (needs := ["第3.8条"])

-- 保密 · 用户应对账号和各类密码口令保密
def paragraph_4998 : Clause :=
  clause 4998 "3.5.1" "f67d34407edf868f" [
    express .user .duty .provider [.«对账号和各类密码口令保密»],
    express .user .liability .provider [.«依法承担口令遗失泄露损失后果»]
      { alternatives := [.«保密不当致泄露遗失», .«本人其他行为致泄露遗失»] }]

-- 身份 · 平台对应的效果为依账号密码识别
def paragraph_5104 : Clause :=
  clause 5104 "3.5.2" "2ce068ef99101c84" [
    express .provider .effect .user [.«依账号密码识别»],
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .liability .provider [.«通过账户进行的全部活动»]]

-- 异常 · 发现未授权登录或账号遭盗遗失风险时，用户被建议立即通知
def paragraph_5167 : Clause :=
  clause 5167 "3.5.3" "a3930b065cd80412" [
    express .user .advice .provider [.«立即通知»] { alternatives := [.«发现未授权登录», .«账号遭盗遗失风险»] },
    express .provider .effect .user [.«处理需合理时间»],
    express .provider .disclaimer .user [.«采取行动前已生后果»] { excluded := [.«天猫精灵过错»] }]

-- 共用 · 家庭或非本人使用时，用户应保证家人及其他使用者知悉并同意签约
def paragraph_5286 : Clause :=
  clause 5286 "3.6" "8695321fe55252aa" [
    express .user .duty .provider [.«保证家人及其他使用者知悉并同意签约»] { required := [.«家庭或非本人使用»] },
    express .user .liability .provider [.«授权用户行为后果全部责任»]
      { required := [.«家庭或非本人使用», .«授权用户使用»],
        excluded := [.«天猫精灵明显过错»] },
    express .user .advice .provider [.«严格限制授权用户范围»],
    express .user .advice .provider [.«联系商务»] { required := [.«商业场景»] },
    express .provider .duty .user [.«按需求提供方案»] { required := [.«商业场景», .«已联系商务»] }]

-- 停用 · 认为账号异常时，平台有权暂停终止使用
def paragraph_5538 : Clause :=
  clause 5538 "3.7" "643e65c30ec09176" [
    express .provider .power .user [.«暂停终止使用»] { required := [.«认为账号异常»] },
    express .provider .power .user [.«暂停终止使用及账号权限»] { required := [.«违反协议»] }]

-- 分流 · 自有精灵设备时，双方对应的效果为第三条前四款登录配网适用
def paragraph_5630 : Clause :=
  clause 5630 "3.8" "3c37389f85ba480b" [
    express .parties .effect .provider [.«第三条前四款登录配网适用»] { required := [.«自有精灵设备»] },
    express .external .effect .provider [.«自定登录配网»] { required := [.«内置设备»] },
    express .provider .effect .user [.«不干涉登录配网»] { required := [.«内置设备»] },
    express .user .duty .provider [.«绑定内置设备相关账号与精灵账号»]
      { required := [.«内置设备», .«使用语音助手»] }] (sources := [4161, 4421, 4529, 4733])

-- 服务 · 内容分项
def paragraph_5802 : Clause :=
  clause 5802 "@5802" "873a33221c2059fe" [] (reason := "内容分项")

-- 语音 · 平台对应的效果为提供语音交互识别理解合成等技术服务
def paragraph_5824 : Clause :=
  clause 5824 "4.1.1" "0c93e174e880c385" [
    express .provider .effect .user [.«提供语音交互识别理解合成等技术服务»]] (sources := [5802])

-- 技能 · 平台对应的效果为自有及第三方技能含问答天气家电声纹购音乐等
def paragraph_5879 : Clause :=
  clause 5879 "4.1.2" "cf1c89d8b88b53ce" [
    express .provider .effect .user [.«自有及第三方技能含问答天气家电声纹购音乐等»],
    express .provider .priority .user [.«具体技能»]
      (takesPriority := ["实际接入"])] (sources := [5802])
    (needs := ["实际接入"])

-- 形态 · 平台对应的效果为客户端自有设备及两类设备内置助手
def paragraph_6008 : Clause :=
  clause 6008 "4.1.3" "3b596b82dd47901f" [
    express .provider .effect .user [.«客户端自有设备及两类设备内置助手»]] (sources := [5802])

-- 标识 · 二〇二五年九月一日起时，平台应统管对话写歌讲故事等生成合成标识
def paragraph_6103 : Clause :=
  clause 6103 "4.2.1" "3dde1711141dbc09" [
    express .provider .duty .user [.«统管对话写歌讲故事等生成合成标识»]
      { required := [.«二〇二五年九月一日起»] }]
    (needs := ["人工智能生成合成内容标识办法"])

-- 对话 · 平台对应的效果为指令以外还提供算法合成语音对话
def paragraph_6233 : Clause :=
  clause 6233 "4.2.2" "5dee6ecd8ce57a84" [
    express .provider .effect .user [.«指令以外还提供算法合成语音对话»],
    express .user .effect .provider [.«自主选择人机对话»],
    express .user .liability .provider [.«服务使用风险»]] (needs := ["算法说明@ATJA"])

-- 激活 · 已配网激活时，平台对应的效果为对话为无需另开的固定基本功能
def paragraph_6436 : Clause :=
  clause 6436 "4.2.3" "259899d7d1da0017" [
    express .provider .effect .user [.«对话为无需另开的固定基本功能»] { required := [.«已配网激活»] },
    express .provider .duty .user [.«每次提供合成标识»] { required := [.«输出交互语音»] },
    express .user .duty .provider [.«确保实际使用者知悉并理解生成性质»] { required := [.«使用精灵交互»] },
    express .user .duty .provider [.«主动说明是否含有生成信息»] { required := [.«对外分享制作内容»] },
    express .provider .duty .user [.«加强内容管理»]] (sources := [6233])

-- 限制 · 平台应持续优化含引入供应商
def paragraph_6707 : Clause :=
  clause 6707 "4.2.4" "91d02aaef89644bc" [
    express .provider .duty .user [.«持续优化含引入供应商»],
    express .provider .possibility .user [.«汇总加工公开网络数据»] { required := [.«满足用户请求»] },
    express .provider .disclaimer .user [.«保证内容合规准确完整»],
    express .provider .effect .user [.«不替代专业意见和服务»],
    express .user .ban .provider [.«用生成内容作可能有法律实质影响的重大决策»],
    express .user .liability .provider [.«据输出判断行动后果»]]

-- 权利 · 遵约守法且使用人工智能服务时，用户对应的效果为输入及相应输出权益归用户或合法权利人
def paragraph_7109 : Clause :=
  clause 7109 "4.2.5" "1a54dc299e071aa1" [
    express .user .effect .provider [.«输入及相应输出权益归用户或合法权利人»] { required := [.«遵约守法», .«使用人工智能服务»] },
    express .user .liability .provider [.«输入输出合规性»] { required := [.«使用人工智能服务»] }]

-- 书面条件 · 下列三项均检查平台及相关权利人的书面同意
def paragraph_7223 : Clause :=
  clause 7223 "4.2.5@7223" "07ba4371a032aa6f" [] (sources := [7109]) (reason := "下列三项均检查平台及相关权利人的书面同意")

-- 商用 · 排除平台及权利人书面同意时，用户不得商业化使用生成内容
def paragraph_7248 : Clause :=
  clause 7248 "1)" "11783e4e9c860bd5" [
    express .user .ban .provider [.«商业化使用生成内容»] { excluded := [.«平台及权利人书面同意»] }] (sources := [7223])

-- 竞争 · 排除平台及权利人书面同意时，用户不得用本产品开发竞争服务
def paragraph_7281 : Clause :=
  clause 7281 "2)" "86404d70a61760c8" [
    express .user .ban .provider [.«用本产品开发竞争服务»]
      { excluded := [.«平台及权利人书面同意»] }] (sources := [7223])

-- 训练 · 排除平台及权利人书面同意时，用户不得用生成结果训练或优化模型
def paragraph_7321 : Clause :=
  clause 7321 "3)" "fa96afdc897239ce" [
    express .user .ban .provider [.«用生成结果训练或优化模型»]
      { excluded := [.«平台及权利人书面同意»] }] (sources := [7223])

-- 处理 · 充分保障个人权益且提供改进智能服务时，平台可处理输入及反馈训练优化模型
def paragraph_7357 : Clause :=
  clause 7357 "3)@7357" "8fcf82a122138685" [
    express .provider .permission .user [.«处理输入及反馈训练优化模型»]
      { required := [.«充分保障个人权益», .«提供改进智能服务»] },
    express .provider .permission .user [.«存储使用输出及使用记录»]
      { required := [.«实现智能服务目的»] }] (sources := [7109])

-- 重复 · 平台可能不同输入可得相似结果
def paragraph_7484 : Clause :=
  clause 7484 "3)@7484" "c03336f71ccb300a" [
    express .provider .possibility .user [.«不同输入可得相似结果»],
    express .user .effect .provider [.«不享有他人输入的输出权益»]
      { required := [.«他人输入所得»] }] (sources := [7109])

-- 参考 · 平台对应的效果为输出仅作参考不代表平台
def paragraph_7595 : Clause :=
  clause 7595 "4.2.6" "a8427d87e6ed4bb5" [
    express .provider .effect .user [.«输出仅作参考不代表平台»],
    express .provider .possibility .user [.«过滤后仍有错误或负面影响»],
    express .user .advice .provider [.«注意甄别»]]

-- 健康 · 平台对应的效果为仅一般信息不提供诊治处方推荐或急救
def paragraph_7698 : Clause :=
  clause 7698 "4.2.7" "f37d6a338443a029" [
    express .provider .effect .user [.«仅一般信息不提供诊治处方推荐或急救»],
    express .user .ban .provider [.«据此作医疗决策»],
    express .user .advice .provider [.«咨询专业人员»] { required := [.«需要专业医疗意见»] },
    express .user .advice .provider [.«立即急救就医»] { required := [.«症状紧急»] },
    express .provider .disclaimer .user [.«依赖使用所致直接间接财产人身损失»]]

-- 商城 · 已绑定精灵账号时，用户可在内嵌入口使用商城
def paragraph_8027 : Clause :=
  clause 8027 "@8027" "97486ae0223e1ed7" [
    express .user .permission .provider [.«在内嵌入口使用商城»] { required := [.«已绑定精灵账号»] },
    express .user .duty .provider [.«经手机号或指定方式单独注册»]
      { required := [.«独立官网或微信等使用商城»] }]
    (needs := ["商城协议@ATJM"])

-- 业务 · 平台适用顺序为功能及规则
def paragraph_8185 : Clause :=
  clause 8185 "4.4" "7bf6a00e70a77dd5" [
    express .provider .priority .user [.«功能及规则»]
      (takesPriority := ["对应页面及帮助文档"])]
    (needs := ["对应页面及帮助文档"])

-- 安全 · 平台应建立合理识别防范体系、及时更新维护网络数据
def paragraph_8231 : Clause :=
  clause 8231 "4.5" "c68bce57814cdbb8" [
    express .provider .duty .user [.«建立合理识别防范体系», .«及时更新维护网络数据»],
    express .provider .disclaimer .user [.«杜绝所有风险»]]

-- 地区 · 大陆以外使用设备时，用户可能无法正常使用
def paragraph_8354 : Clause :=
  clause 8354 "4.6" "a202a0ab062829d8" [
    express .user .possibility .provider [.«无法正常使用»] { required := [.«大陆以外使用设备»] },
    express .user .advice .external [.«依法与销售商协商»] { required := [.«其他渠道取得设备», .«境外使用受限»] },
    express .provider .disclaimer .user [.«境外使用受限责任»] { required := [.«其他渠道取得设备», .«境外使用受限»] }]

-- 适配 · 用户可能系统设备差异或地区语言受限
def paragraph_8510 : Clause :=
  clause 8510 "4.7" "2b9b62f0692d0981" [
    express .user .possibility .provider [.«系统设备差异或地区语言受限»],
    express .provider .priority .user [.«服务内容»]
      (takesPriority := ["实际项目及功能"])]
    (needs := ["实际项目及功能"])

-- 成本 · 用户应自备接入设备并负担费用
def paragraph_8642 : Clause :=
  clause 8642 "5.1" "eb65a8434a5af627" [
    express .user .duty .provider [.«自备接入设备并负担费用»],
    express .user .effect .provider [.«使用消耗本机及网络资源»]]

-- 商用 · 排除平台另有书面授权时，用户应仅非商业使用
def paragraph_8795 : Clause :=
  clause 8795 "5.2" "27f27bceaf220f9c" [
    express .user .duty .provider [.«仅非商业使用»] { excluded := [.«平台另有书面授权»] },
    express .user .ban .provider [.«复制销售转售服务或用作广告商业目的»]]

-- 信息 · 用户不得上传传送发布传播敏感或违法信息
def paragraph_8889 : Clause :=
  clause 8889 "5.3" "84d1788a334099f9" [
    express .user .ban .provider [.«上传传送发布传播敏感或违法信息»]]

-- 宪法 · 用户不得传播反对宪法基本原则信息
def paragraph_8960 : Clause :=
  clause 8960 "5.3.1" "b0d0a6cb095a7229" [
    express .user .ban .provider [.«传播反对宪法基本原则信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 安全 · 用户不得传播危害国安泄密颠覆破坏统一信息
def paragraph_8981 : Clause :=
  clause 8981 "5.3.2" "92046c97e7a88afe" [
    express .user .ban .provider [.«传播危害国安泄密颠覆破坏统一信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 利益 · 用户不得传播损害国家荣誉利益信息
def paragraph_9017 : Clause :=
  clause 9017 "5.3.3" "2208b1b30c16ac95" [
    express .user .ban .provider [.«传播损害国家荣誉利益信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 民族 · 用户不得传播煽动民族仇恨歧视破坏团结信息
def paragraph_9035 : Clause :=
  clause 9035 "5.3.4" "7043f6a8acd9fc63" [
    express .user .ban .provider [.«传播煽动民族仇恨歧视破坏团结信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 宗教 · 用户不得传播破坏宗教政策宣传邪教迷信信息
def paragraph_9062 : Clause :=
  clause 9062 "5.3.5" "2eebc78f6686cb5a" [
    express .user .ban .provider [.«传播破坏宗教政策宣传邪教迷信信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 谣言 · 用户不得传播谣言扰乱秩序破坏稳定
def paragraph_9089 : Clause :=
  clause 9089 "5.3.6" "1be086f675ffffcb" [
    express .user .ban .provider [.«传播谣言扰乱秩序破坏稳定»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 暴力 · 用户不得传播淫秽赌博暴力恐怖教唆犯罪信息
def paragraph_9116 : Clause :=
  clause 9116 "5.3.7" "6fb61420694c726f" [
    express .user .ban .provider [.«传播淫秽赌博暴力恐怖教唆犯罪信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 人格 · 用户不得传播侮辱诽谤侵害权益内容
def paragraph_9150 : Clause :=
  clause 9150 "5.3.8" "b633b3ccf3daba3c" [
    express .user .ban .provider [.«传播侮辱诽谤侵害权益内容»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 不良 · 用户不得传播虚假欺诈胁迫侵私骚扰等反感内容
def paragraph_9176 : Clause :=
  clause 9176 "5.3.9" "3c36f421b7c78c60" [
    express .user .ban .provider [.«传播虚假欺诈胁迫侵私骚扰等反感内容»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 权利 · 用户不得传播侵害名誉肖像知识产权商业秘密等内容
def paragraph_9233 : Clause :=
  clause 9233 "5.3.10" "97fe04a0873516c3" [
    express .user .ban .provider [.«传播侵害名誉肖像知识产权商业秘密等内容»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 营销 · 用户不得传播骚扰广告过度营销垃圾或性暗示内容
def paragraph_9273 : Clause :=
  clause 9273 "5.3.11" "1771d890e54e77e9" [
    express .user .ban .provider [.«传播骚扰广告过度营销垃圾或性暗示内容»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 其他 · 用户不得传播其他违法违策悖公德扰运营侵权信息
def paragraph_9314 : Clause :=
  clause 9314 "5.3.12" "eb2d7476306dcbd4" [
    express .user .ban .provider [.«传播其他违法违策悖公德扰运营侵权信息»] (ways := [.upload, .transmit, .publish, .direct])] (sources := [8889])

-- 禁止 · 对终端助手和软件的使用限制
def paragraph_9379 : Clause :=
  clause 9379 "5.4" "56385efc1092b874" [] (reason := "对终端助手和软件的使用限制")

-- 版权 · 用户不得删除终端客户端应用或助手版权信息
def paragraph_9402 : Clause :=
  clause 9402 "5.4.1" "7c656ff73001dcfe" [
    express .user .ban .provider [.«删除终端客户端应用或助手版权信息»]] (sources := [9379])

-- 软件 · 用户不得反向工程反汇编反编译或其他方式试图获取源码
def paragraph_9453 : Clause :=
  clause 9453 "5.4.2" "b16e21f615e2cf62" [
    express .user .ban .provider [.«反向工程反汇编反编译或其他方式试图获取源码»]] (sources := [9379])

-- 复制 · 用户不得租借复制修改链接转载出版镜像平台权利内容等
def paragraph_9523 : Clause :=
  clause 9523 "5.4.3" "6a10079d2c002096" [
    express .user .ban .provider [.«租借复制修改链接转载出版镜像平台权利内容等»]] (sources := [9379])

-- 数据 · 用户不得复制增删改挂接运行数据和交互系统数据或制作衍生作品
def paragraph_9586 : Clause :=
  clause 9586 "5.4.4" "e089eb45ff5dadd6" [
    express .user .ban .provider [.«复制增删改挂接运行数据和交互系统数据或制作衍生作品»]] (sources := [9379])

-- 修改 · 用户不得篡改指令数据改变运行效果、运营传播对应软件方法无论商用
def paragraph_9752 : Clause :=
  clause 9752 "5.4.5" "59a56f1c9fbc7c2d" [
    express .user .ban .provider [.«篡改指令数据改变运行效果», .«运营传播对应软件方法无论商用»]] (sources := [9379])

-- 非授权 · 用户不得通过非开发授权工具登录使用、制作发布传播该类工具
def paragraph_9837 : Clause :=
  clause 9837 "5.4.6" "25c37a0477a8645a" [
    express .user .ban .provider [.«通过非开发授权工具登录使用», .«制作发布传播该类工具»]] (sources := [9379])

-- 干扰 · 用户不得干扰助手客户端及组件数据
def paragraph_9911 : Clause :=
  clause 9911 "5.4.7" "7bc5cb4853b65b52" [
    express .user .ban .provider [.«干扰助手客户端及组件数据»] (ways := [.direct, .authorize])] (sources := [9379])

-- 其他 · 排除天猫精灵明示授权时，用户不得其他未明示授权行为
def paragraph_9960 : Clause :=
  clause 9960 "5.4.8" "dfc9712ea9050c11" [
    express .user .ban .provider [.«其他未明示授权行为»] { excluded := [.«天猫精灵明示授权»] }] (sources := [9379])

-- 转让 · 接受客户端许可或服务时，用户应合法使用终端
def paragraph_9985 : Clause :=
  clause 9985 "5.5" "8928597d5ca2f40e" [
    express .user .duty .provider [.«合法使用终端»] { required := [.«接受客户端许可或服务»] },
    express .user .liability .provider [.«转让引发的风险后果»] { alternatives := [.«转让终端所有权», .«转让使用权»] }]

-- 赔偿 · 用户不得侵害或可能损害平台及关联方利益
def paragraph_10079 : Clause :=
  clause 10079 "5.6" "6dbebd4091058715" [
    express .user .ban .provider [.«侵害或可能损害平台及关联方利益»],
    express .user .duty .group [.«全额赔偿支出损失含合理律师费»]
      { required := [.«使用所致»],
        alternatives := [.«平台关联方担责或受损», .«第三方担责或受损»] }]

-- 深度合成 · AI体验注意事项
def paragraph_10255 : Clause :=
  clause 10255 "5.7" "b4faf4ce01b60029" [] (reason := "AI体验注意事项")

-- 制作 · 制作信息规范引文
def paragraph_10309 : Clause :=
  clause 10309 "5.7.1" "43d88a46be955b56" [] (sources := [10255]) (reason := "制作信息规范引文")

-- 信息 · 平台对应的效果为制作含上传复制生成存储发布传播和账号资料及输入输出
def paragraph_10344 : Clause :=
  clause 10344 "5.7.1(1)" "a174630674c4c3e1" [
    express .provider .effect .user [.«制作含上传复制生成存储发布传播和账号资料及输入输出»]] (sources := [10309])

-- 行为 · 用户应遵法守政策秩序道德
def paragraph_10442 : Clause :=
  clause 10442 "5.7.1(2)" "53bd400fcefcf2bd" [
    express .user .duty .provider [.«遵法守政策秩序道德»],
    express .user .ban .provider [.«输入生成反动色情暴力侮辱等不良信息»]] (sources := [10309])

-- 权属 · 用户应确保自有或已获权且依指令处理生成不侵权
def paragraph_10512 : Clause :=
  clause 10512 "5.7.1(3)" "902eb61c78e5a99c" [
    express .user .duty .provider [.«确保自有或已获权且依指令处理生成不侵权»],
    express .user .duty .provider [.«积极举证应诉协助摆脱纠纷»] { required := [.«制作侵权导致平台或合作方遭投诉举报索赔诉讼»] },
    express .user .liability .provider [.«全部直接间接名誉财产损失»]
      { required := [.«制作侵权致平台合作方受损»] }] (sources := [10309])

-- 真实性 · 所列打标入口仍为占位，未据此认定实际可用
def paragraph_10776 : Clause :=
  clause 10776 "5.7.1(4)" "23ba553b61b203ed" [
    express .user .ban .provider [.«编造传播虚假信息»],
    express .user .duty .provider [.«依法显著标识»] { required := [.«发布或传播非真实生成信息»] },
    express .provider .duty .user [.«依法保存记录并报告网信等部门»]
      { required := [.«非法编造传播虚假信息»] }] (sources := [10309])
    (needs := ["打标路径待核"])

-- 处置 · 用户承担的责任为所上传内容责任
def paragraph_10930 : Clause :=
  clause 10930 "5.7.2" "0a6f6538f48177da" [
    express .user .liability .provider [.«所上传内容责任»],
    express .provider .disclaimer .user [.«公开显示或使用用户创作上传内容责任»] { required := [.«法律允许免责»] },
    express .provider .power .user [.«删除内容»]
      { alternatives := [.«平台认为违反法律协议政策», .«主管机关认为违反法律协议政策»] }]

-- 开发 · 自行开发应用或对外提供服务时，用户应先获书面授权并严守法令
def paragraph_11067 : Clause :=
  clause 11067 "5.7.3" "4e0bfa65de063bea" [
    express .user .duty .provider [.«先获书面授权并严守法令»] { alternatives := [.«自行开发应用», .«对外提供服务»] },
    express .provider .disclaimer .user [.«开发对外服务法律风险»] { alternatives := [.«自行开发应用», .«对外提供服务»] }]

-- 举报 · 平台发现违法违规或接获违法违规举报时，平台有权不经通知删屏内容、收回账号权限限制暂停终止服务并追责索赔
def paragraph_11255 : Clause :=
  clause 11255 "5.8" "428d7cfcb8a3d431" [
    express .provider .power .user [.«不经通知删屏内容», .«收回账号权限限制暂停终止服务并追责索赔»]
      { alternatives := [.«平台发现违法违规», .«接获违法违规举报»] },
    express .provider .duty .user [.«严厉处理»] { required := [.«危害国家安全公共安全或国防利益»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«违规损害他方权益»] },
    express .user .possibility .provider [.«刑事责任»] { required := [.«违规情节严重»] }]

-- 备份 · 平台对应的效果为无备份功能
def paragraph_11454 : Clause :=
  clause 11454 "5.9" "47543d44ee35cff8" [
    express .provider .effect .user [.«无备份功能»],
    express .user .duty .provider [.«备份数据»],
    express .provider .noDuty .user [.«备份数据»],
    express .provider .disclaimer .user [.«备份责任»] { excluded := [.«法律明定»] }]

-- 信息 · 使用天猫精灵时，用户对应的效果为同意接受各类信息服务
def paragraph_11527 : Clause :=
  clause 11527 "5.10" "de512499bfe2c186" [
    express .user .effect .provider [.«同意接受各类信息服务»] { required := [.«使用天猫精灵»] }]

-- 代理 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用或操作平台产品服务
def paragraph_11566 : Clause :=
  clause 11566 "5.11" "deda0a6aa0fc9de6" [
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«隐匿伪装身份或授权», .«规避突破安全校验措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制风险处置并追责索赔»] { required := [.«漠视违反访问规则»] }]

-- 入口 · 平台可能包括关联和第三方服务及外链
def paragraph_11872 : Clause :=
  clause 11872 "6.1" "5e8d2f4846eef917" [
    express .provider .possibility .user [.«包括关联和第三方服务及外链»],
    express .provider .effect .user [.«仅提供第三方技能开通订购调用入口»]]

-- 来源 · 平台对应的效果为以下规则同时适用于预置与自行开通使用
def paragraph_12016 : Clause :=
  clause 12016 "6.2" "a1b356c2158b6753" [
    express .provider .effect .user [.«以下规则同时适用于预置与自行开通使用»]] (sources := [11872])

-- 交易 · 平台对应的效果为签约不使平台参与交易、仅提供语音交互技术
def paragraph_12070 : Clause :=
  clause 12070 "6.2.1" "432fafe0ed2efc74" [
    express .provider .effect .user [.«签约不使平台参与交易», .«仅提供语音交互技术»],
    express .provider .disclaimer .user [.«第三方行为合法有效及服务合法准确有效安全保证»]] (sources := [12016])

-- 边界 · 平台尽力依平台协议等监督第三方
def paragraph_12213 : Clause :=
  clause 12213 "6.2.2" "a3197c5020d7a204" [
    express .provider .effort .user [.«依平台协议等监督第三方»],
    express .provider .effect .user [.«不控制也不表示推促采纳赞助关联»],
    express .provider .disclaimer .user [.«服务担保及审查等责任»] { excluded := [.«法律明定»] },
    express .parties .effect .provider [.«本协议及政策不再适用»] { required := [.«离开精灵站点或客户端»] },
    express .user .duty .provider [.«审阅第三方条款政策含数据处理»] { required := [.«使用第三方技能»] },
    express .user .duty .provider [.«进行必要适当背景调查»] { required := [.«第三方交易前»] },
    express .user .permission .provider [.«自决是否链接信息»],
    express .provider .possibility .user [.«链接随时中断»]] (sources := [12016]) (needs := ["第三方服务及隐私条款"])

-- 合同 · 使用第三方技能时，用户应与服务方另行签约遵守流程规范
def paragraph_12632 : Clause :=
  clause 12632 "6.2.3" "0b23cf58fa443ec2" [
    express .user .duty .external [.«与服务方另行签约遵守流程规范»] { required := [.«使用第三方技能»] },
    express .user .duty .external [.«支付费用»] { required := [.«使用第三方技能», .«有费用»] },
    express .user .duty .provider [.«审慎判断服务合法准确有效安全»] { required := [.«使用第三方技能»] },
    express .user .liability .provider [.«使用风险后果»]
      { required := [.«使用第三方技能»] }] (sources := [12016])

-- 争议 · 与第三方服务争议时，用户应按第三方规则协商解决
def paragraph_12762 : Clause :=
  clause 12762 "6.2.4" "acb219c5cf6ecaae" [
    express .user .duty .external [.«按第三方规则协商解决»] { required := [.«与第三方服务争议»] },
    express .provider .disclaimer .user [.«第三方服务争议责任»]
      { required := [.«与第三方服务争议»],
        excluded := [.«天猫精灵过错导致»] }] (sources := [12016])

-- 交换 · 同时使用第三方技能时，平台可传递交互指令相关信息
def paragraph_12860 : Clause :=
  clause 12860 "6.3" "02ba386838c45305" [
    express .provider .permission .external [.«传递交互指令相关信息»] { required := [.«同时使用第三方技能»] },
    express .provider .permission .user [.«获取注册使用第三方服务相关信息»] { required := [.«同时使用第三方技能»] }]

-- 协助 · 与第三方服务争议时，平台可协助处理争议
def paragraph_12972 : Clause :=
  clause 12972 "6.4" "178da4193bc8b44c" [
    express .provider .permission .user [.«协助处理争议»] { required := [.«与第三方服务争议»] },
    express .provider .effort .user [.«协调争议»] { required := [.«与第三方服务争议»] },
    express .provider .disclaimer .user [.«协调效果保证»]
      { required := [.«与第三方服务争议»],
        excluded := [.«法律明定»] }]

-- 收费 · 平台适用顺序为是否收费
def paragraph_13076 : Clause :=
  clause 13076 "7.1" "1d29849a976f2ac7" [
    express .provider .priority .user [.«是否收费»] (takesPriority := ["公布信息"]),
    express .user .duty .provider [.«按网页标准方式支付»] { required := [.«使用收费服务»] }] (needs := ["公布信息"])

-- 免费 · 平台适用顺序为暂不收费条件
def paragraph_13161 : Clause :=
  clause 13161 "7.2" "79adbebcacda6f19" [
    express .provider .priority .user [.«暂不收费条件»] (takesPriority := ["网页公告"]),
    express .provider .power .user [.«单方变更暂免费内容期限标准»] { required := [.«暂不收费服务»] },
    express .user .effect .provider [.«接受变更»] { required := [.«暂不收费服务»] }] (needs := ["网页公告"])

-- 改费 · 平台可能改收费标准方式或将部分全部免费转收费
def paragraph_13268 : Clause :=
  clause 13268 "7.3" "e5eee29c906ab137" [
    express .provider .possibility .user [.«改收费标准方式或将部分全部免费转收费»],
    express .provider .duty .user [.«收费变化前页面通知公告»] { alternatives := [.«拟调费», .«拟开始收费»] },
    express .user .effect .provider [.«无法继续使用收费功能»] { required := [.«拒绝付费»] }]

-- 隐私 · 平台应按政策收集使用存储分享个人信息
def paragraph_13406 : Clause :=
  clause 13406 "8.1" "b8cb59bea6132c96" [
    express .provider .duty .user [.«按政策收集使用存储分享个人信息»],
    express .user .duty .provider [.«仔细阅读隐私政策»]] (needs := ["天猫精灵隐私权政策@ATJP"])

-- 平台内容 · 平台对应的效果为享有自创委托内容权利、享有第三方许可使用权
def paragraph_13491 : Clause :=
  clause 13491 "9.1" "9edc8903c6478f02" [
    express .provider .effect .user [.«享有自创委托内容权利», .«享有第三方许可使用权»],
    express .user .ban .provider [.«保存备份使用相关内容»]
      { required := [.«平台自创委托或获许可内容»],
        excluded := [.«平台事先书面授权»] } (ways := [.direct, .authorize])]

-- 运营 · 平台对应的效果为全部运营数据权利归平台
def paragraph_13640 : Clause :=
  clause 13640 "9.2" "325d319efe057e25" [
    express .provider .effect .user [.«全部运营数据权利归平台»],
    express .user .ban .provider [.«利用列表关系发送信息»] { excluded := [.«平台事先书面同意»] },
    express .user .ban .provider [.«保存备份使用运营数据»]
      { required := [.«属运营数据»],
        excluded := [.«平台事先书面同意»] } (ways := [.direct, .authorize])]

-- 监视 · 排除平台事先书面同意时，任何人不得抓取复制监视服务及内容
def paragraph_13768 : Clause :=
  clause 13768 "9.3" "9508515aadad09e5" [
    express .anyone .ban .provider [.«抓取复制监视服务及内容»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«依法追责»] { required := [.«违反抓取复制监视限制»] }]

-- 违规 · 违规时，平台有权依严重性选择一项或多项措施
def paragraph_13889 : Clause :=
  clause 13889 "10.1" "96c51bba998b5f6a" [
    express .provider .power .user [.«依严重性选择一项或多项措施»] { required := [.«违规»] },
    express .provider .duty .user [.«一并追究法律责任»] { required := [.«违规情节严重»] }]

-- 删除 · 违规时，平台有权删除违规信息
def paragraph_13956 : Clause :=
  clause 13956 "10.1.1" "45df611a9874df41" [
    express .provider .power .user [.«删除违规信息»] { required := [.«违规»] }] (sources := [13889])

-- 限制 · 违规时，平台有权限制中止使用含下线收资源及账号限制
def paragraph_13971 : Clause :=
  clause 13971 "10.1.2" "7a5922543390556e" [
    express .provider .power .user [.«限制中止使用含下线收资源及账号限制»]
      { required := [.«违规»] }] (sources := [13889])

-- 终止 · 违规时，平台有权终止使用及协议
def paragraph_14030 : Clause :=
  clause 14030 "10.1.3" "54459fea587eb322" [
    express .provider .power .user [.«终止使用及协议»] { required := [.«违规»] }] (sources := [13889])

-- 法律 · 违规时，平台有权追究法律责任
def paragraph_14057 : Clause :=
  clause 14057 "10.1.4" "12096edfdeff7567" [
    express .provider .power .user [.«追究法律责任»] { required := [.«违规»] }] (sources := [13889])

-- 其他 · 违规时，平台有权其他认为合适措施
def paragraph_14075 : Clause :=
  clause 14075 "10.1.5" "a47004b809f50584" [
    express .provider .power .user [.«其他认为合适措施»] { required := [.«违规»] }] (sources := [13889])

-- 审查 · 平台有权以普通非专业标准审查违约
def paragraph_14099 : Clause :=
  clause 14099 "10.2" "75ac6933e887a915" [
    express .provider .power .user [.«以普通非专业标准审查违约»],
    express .user .effect .provider [.«认可审查结果和电子证据»],
    express .user .effect .provider [.«认可不可撤销»] { excluded := [.«双方明确另约»] },
    express .provider .power .user [.«据认定依规处理或中止终止服务»],
    express .provider .noDuty .user [.«再征同意»] { required := [.«据认定处理»] },
    express .user .effect .provider [.«不免除责任»] { required := [.«平台处理后»] }]

-- 赔偿 · 违法或违反协议规则，致平台受损或致平台遭索赔或致平台受罚时，用户应全额赔偿各方实际损失含合理律师费
def paragraph_14305 : Clause :=
  clause 14305 "10.3" "6f637897d17708ef" [
    express .user .duty .group [.«全额赔偿各方实际损失含合理律师费»]
      { required := [.«违法或违反协议规则»],
        alternatives := [.«致平台受损», .«致平台遭索赔», .«致平台受罚»] }]

-- 现状 · 平台对应的效果为按现状缺陷现有功能提供
def paragraph_14423 : Clause :=
  clause 14423 "11.1" "589039a37b9259c4" [
    express .provider .effect .user [.«按现状缺陷现有功能提供»],
    express .provider .disclaimer .user [.«中断无错纠正全部缺陷满足需求等保证»] { excluded := [.«法律明定»] },
    express .provider .effort .user [.«提供安全措施保障正常运行»],
    express .provider .disclaimer .user [.«适用持续准确可靠及效果等明示默示保证»]]

-- 程序 · 病毒或攻击破坏，排除生效司法判决时，平台声明免于承担含利润商誉数据等损失
def paragraph_14824 : Clause :=
  clause 14824 "11.1.1" "82a972a276548ff6" [
    express .provider .disclaimer .user [.«含利润商誉数据等损失»]
      { required := [.«病毒或攻击破坏»],
        excluded := [.«生效司法判决»] }] (sources := [14423])

-- 故障 · 网络故障或停机维护，排除生效司法判决时，平台声明免于承担含利润商誉数据等损失
def paragraph_14858 : Clause :=
  clause 14858 "11.1.2" "801aab99d41b1f5a" [
    express .provider .disclaimer .user [.«含利润商誉数据等损失»]
      { required := [.«网络故障或停机维护»],
        excluded := [.«生效司法判决»] }] (sources := [14423])

-- 操作 · 操作不当，排除生效司法判决时，平台声明免于承担含利润商誉数据等损失
def paragraph_14885 : Clause :=
  clause 14885 "11.1.3" "8a92a89657d8d0c9" [
    express .provider .disclaimer .user [.«含利润商誉数据等损失»]
      { required := [.«操作不当»],
        excluded := [.«生效司法判决»] }] (sources := [14423])

-- 可用 · 使用或未能使用服务，排除生效司法判决时，平台声明免于承担含利润商誉数据等损失
def paragraph_14900 : Clause :=
  clause 14900 "11.1.4" "894286c374229881" [
    express .provider .disclaimer .user [.«含利润商誉数据等损失»]
      { required := [.«使用或未能使用服务»],
        excluded := [.«生效司法判决»] }] (sources := [14423])

-- 其他 · 其他非平台过错或无法控制或合理预见，排除生效司法判决时，平台声明免于承担含利润商誉数据等损失
def paragraph_14922 : Clause :=
  clause 14922 "11.1.5" "b960ddf8da83a1d8" [
    express .provider .disclaimer .user [.«含利润商誉数据等损失»]
      { alternatives := [.«其他非平台过错», .«无法控制或合理预见»],
        excluded := [.«生效司法判决»] }] (sources := [14423])

-- 建议 · 平台对应的效果为信息仅供参考不表认可或专业意见
def paragraph_14957 : Clause :=
  clause 14957 "11.2" "c97727ed732be00b" [
    express .provider .effect .user [.«信息仅供参考不表认可或专业意见»],
    express .user .advice .provider [.«咨询专业人员»] { required := [.«具体问题»] }]

-- 资料 · 平台声明免于承担信息合法真实准确有效保证
def paragraph_15061 : Clause :=
  clause 15061 "11.3" "c25a172e73ad7a9c" [
    express .provider .disclaimer .user [.«信息合法真实准确有效保证»],
    express .provider .disclaimer .user [.«据查询查看行动结果»] { excluded := [.«法律明定»] }]

-- 数据 · 协议或使用服务致数据丢失泄露或损害，排除生效司法裁判时，平台声明免于承担直接间接等各类赔偿
def paragraph_15145 : Clause :=
  clause 15145 "11.4" "f9233fa868d55417" [
    express .provider .disclaimer .user [.«直接间接等各类赔偿»]
      { required := [.«协议或使用服务致数据丢失泄露或损害»],
        excluded := [.«生效司法裁判»] }]

-- 终止 · 下列任一情形依分项确定权力或效果
def paragraph_15283 : Clause :=
  clause 15283 "12.1" "a39d794e32f19e98" [] (reason := "下列任一情形依分项确定权力或效果")

-- 通知 · 提前十五天合理告知，业务重大调整或平台认为必要时，平台有权终止服务及协议
def paragraph_15306 : Clause :=
  clause 15306 "12.1.1" "aac44f7f460f084e" [
    express .provider .power .user [.«终止服务及协议»]
      { required := [.«提前十五天合理告知»],
        alternatives := [.«业务重大调整», .«平台认为必要»] }] (sources := [15283])

-- 供应 · 法规政策或机关要求或终端生产商违约或与生产商合作中止终止时，平台可能中止或终止且难以预告
def paragraph_15396 : Clause :=
  clause 15396 "12.1.2" "b5601daf91113100" [
    express .provider .possibility .user [.«中止或终止且难以预告»]
      { alternatives := [.«法规政策或机关要求», .«终端生产商违约», .«与生产商合作中止终止»] },
    express .user .ban .provider [.«据此要求违约责任»]
      { alternatives := [.«法规政策或机关要求», .«终端生产商违约», .«与生产商合作中止终止»] }] (sources := [15283])

-- 单方 · 违反承诺保证或违规被淘宝终止服务或违规被支付宝终止服务或其他约定终止事由时，平台有权立即终止协议并依规处罚
def paragraph_15495 : Clause :=
  clause 15495 "12.1.3" "e815c2c2146659d1" [
    express .provider .power .user [.«立即终止协议并依规处罚»]
      { alternatives := [.«违反承诺保证», .«违规被淘宝终止服务», .«违规被支付宝终止服务», .«其他约定终止事由»] }] (sources := [15283])
    (needs := ["相关平台规则"])

-- 保证 · 违反承诺保证时，平台有权立即终止协议并依规处罚
def paragraph_15548 : Clause :=
  clause 15548 "12.1.3(1)" "9e2d9e5a60f29f73" [
    express .provider .power .user [.«立即终止协议并依规处罚»]
      { required := [.«违反承诺保证»] }] (sources := [15495])

-- 关联 · 违规被淘宝终止服务或违规被支付宝终止服务时，平台有权立即终止协议并依规处罚
def paragraph_15567 : Clause :=
  clause 15567 "12.1.3(2)" "782c14db76245993" [
    express .provider .power .user [.«立即终止协议并依规处罚»]
      { alternatives := [.«违规被淘宝终止服务», .«违规被支付宝终止服务»] }] (sources := [15495])
    (needs := ["淘宝网及支付宝规则"])

-- 其他 · 其他约定终止事由时，平台有权立即终止协议并依规处罚
def paragraph_15617 : Clause :=
  clause 15617 "12.1.3(3)" "a8b6ff749db6ce48" [
    express .provider .power .user [.«立即终止协议并依规处罚»]
      { required := [.«其他约定终止事由»] }] (sources := [15495])

-- 终止后 · 协议终止时，用户承担的责任为独立承担此前行为责任后果
def paragraph_15648 : Clause :=
  clause 15648 "12.2" "34eb94ed97ae11ae" [
    express .user .liability .provider [.«独立承担此前行为责任后果»] { required := [.«协议终止»] },
    express .provider .noDuty .user [.«继续提供服务»] { required := [.«协议终止»] }]

-- 转让 · 排除平台事先书面同意时，用户不得向第三方转让权义
def paragraph_15719 : Clause :=
  clause 15719 "12.3" "9bbd64ba2e7f383d" [
    express .user .ban .provider [.«向第三方转让权义»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«向关联方转让全部部分权义»] { required := [.«不减损实体权益»] },
    express .provider .duty .user [.«页面公告等通知»] { required := [.«权义转让»] }]

-- 联系 · 用户应确保真实准确及时更新可联系
def paragraph_15860 : Clause :=
  clause 15860 "@15860" "dde1af8580a6044c" [
    express .user .duty .provider [.«确保真实准确及时更新可联系»],
    express .user .liability .provider [.«法律文书无法迟延送达后果»] { required := [.«联系错误或未及时更新致迟延或未达»] }]

-- 送达 · 平台应按所供方式发通知
def paragraph_16031 : Clause :=
  clause 16031 "@16031" "75486fa19f286cdd" [
    express .provider .duty .user [.«按所供方式发通知»],
    express .provider .effect .user [.«成功发送视为送达»] { required := [.«电子书面通知发送成功»] },
    express .provider .effect .user [.«交邮后第五自然日视为送达»] { required := [.«按所供地址交邮»] }]

-- 争议 · 服务纠纷时，平台可电子或邮寄送达法律文书
def paragraph_16197 : Clause :=
  clause 16197 "13.3.1" "f8ce2f5762137a6f" [
    express .provider .permission .user [.«电子或邮寄送达法律文书»] { required := [.«服务纠纷»] },
    express .authority .permission .user [.«电子或邮寄送达法律文书»] { required := [.«服务纠纷»] },
    express .user .effect .provider [.«认可合同约定的送达方式»] { required := [.«服务纠纷»] }]

-- 多路 · 多途径送达法律文书时，平台对应的效果为最先送达时间为准
def paragraph_16303 : Clause :=
  clause 16303 "13.3.2" "57254320b561edbf" [
    express .provider .effect .user [.«最先送达时间为准»] { required := [.«多途径送达法律文书»] },
    express .user .effect .provider [.«适用于各司法阶段»] { required := [.«服务纠纷»] }] (sources := [16197])

-- 反向 · 向平台通知时，用户应通过页面公布联系方式通知
def paragraph_16405 : Clause :=
  clause 16405 "13.4" "1bb8f901559470b6" [
    express .user .duty .provider [.«通过页面公布联系方式通知»] { required := [.«向平台通知»] }]

-- 反映 · 符合下列情形之一时，用户可反映问题
def paragraph_16463 : Clause :=
  clause 16463 "14.1" "5052d0fa1ab95d34" [
    express .user .permission .provider [.«反映问题»] { required := [.«符合下列情形之一»] },
    express .provider .duty .user [.«及时受理处理反馈结果»] { required := [.«收到符合情形的反映»] }]

-- 用户 · 用户涉嫌违法违策或违反协议时，用户可反映问题
def paragraph_16507 : Clause :=
  clause 16507 "14.1.1" "fc47b20bbd0e71d9" [
    express .user .permission .provider [.«反映问题»]
      { required := [.«用户涉嫌违法违策或违反协议»] }] (sources := [16463])

-- 安全 · 危害国家安全公共安全或国防利益时，用户可反映问题
def paragraph_16555 : Clause :=
  clause 16555 "14.1.1(1)" "a328db32ccab5eea" [
    express .user .permission .provider [.«反映问题»]
      { required := [.«危害国家安全公共安全或国防利益»] }] (sources := [16507])

-- 侵权 · 侵犯知识产权人格权财产权时，用户可反映问题
def paragraph_16577 : Clause :=
  clause 16577 "14.1.1(2)" "4e6ad1df6a3836e2" [
    express .user .permission .provider [.«反映问题»]
      { required := [.«侵犯知识产权人格权财产权»] }] (sources := [16507])

-- 虚假 · 制作复制发布传播虚假信息时，用户可反映问题
def paragraph_16599 : Clause :=
  clause 16599 "14.1.1(3)" "c0ac7fc311eb45a7" [
    express .user .permission .provider [.«反映问题»]
      { required := [.«制作复制发布传播虚假信息»] }] (sources := [16507])

-- 未成年 · 危害未成年身心时，用户可反映问题
def paragraph_16620 : Clause :=
  clause 16620 "14.1.1(4)" "94cd0fc4acd63dca" [
    express .user .permission .provider [.«反映问题»] { required := [.«危害未成年身心»] }] (sources := [16507])

-- 测试 · 测试内容涉嫌违法违规违约时，用户可反映问题
def paragraph_16636 : Clause :=
  clause 16636 "14.1.2" "73d95da7d9bf1822" [
    express .user .permission .provider [.«反映问题»]
      { required := [.«测试内容涉嫌违法违规违约»] }] (sources := [16463])

-- 其他 · 认为必要的其他问题时，用户可反映问题
def paragraph_16673 : Clause :=
  clause 16673 "14.1.3" "ab638fc51c5e2865" [
    express .user .permission .provider [.«反映问题»]
      { required := [.«认为必要的其他问题»] }] (sources := [16463])

-- 渠道 · 用户可旗舰店电话客户端人工客服反映
def paragraph_16698 : Clause :=
  clause 16698 "14.2" "c5aac28bae595742" [
    express .user .permission .provider [.«旗舰店电话客户端人工客服反映»]]

-- 处理 · 接获举报或投诉且确认违反协议时，平台有权不经通知删除并警告限功暂停封禁关闭账号
def paragraph_16765 : Clause :=
  clause 16765 "14.3" "299c02881b6b5502" [
    express .provider .power .user [.«不经通知删除并警告限功暂停封禁关闭账号»] { required := [.«接获举报或投诉», .«确认违反协议»] }]

-- 可分 · 条款无效或条款不可执行时，双方对应的效果为单条可分不影响余条
def paragraph_16871 : Clause :=
  clause 16871 "15.1" "9a15d26fb95c3117" [
    express .parties .effect .provider [.«单条可分不影响余条»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 法律 · 双方对应的效果为适用中国大陆法
def paragraph_16920 : Clause :=
  clause 16920 "15.2" "189db3131c29d65b" [
    express .parties .effect .provider [.«适用中国大陆法»]]

-- 管辖 · 签订履行解释争议时，双方尽力友好协商
def paragraph_16945 : Clause :=
  clause 16945 "15.3" "5ff2b8e4c10ed79f" [
    express .parties .effort .provider [.«友好协商»] { required := [.«签订履行解释争议»] },
    express .parties .permission .provider [.«向被告住所地法院起诉»] { required := [.«签订履行解释争议», .«协商不成»] }]

-- 优先 · 修订后与单行规则之间未排先后
def paragraph_17018 : Clause :=
  clause 17018 "16.1" "cece5d3b68a2e163" [
    express .parties .priority .provider [.«约定冲突处理»]
      { alternatives := [.«单行规则及修订冲突», .«单行规则及修订另约»] }
      (takesPriority := ["修订后或单行规则条款"])]
    (needs := ["修订后或单行规则条款"])

-- 标题 · 双方对应的效果为标题不作解释依据
def paragraph_17128 : Clause :=
  clause 17128 "16.2" "bdfc5a388ce258d2" [
    express .parties .effect .provider [.«标题不作解释依据»]]

def agreement : Agreement where
  version := "alibaba-tmallgenie-services-cn-ec729d60c215fc43"
  operator := "浙江艾克斯精灵人工智能科技有限公司、浙江天猫网络有限公司、浙江天猫技术有限公司、浙江天猫供应链管理有限公司"
  clauses := [
    paragraph_17, paragraph_101, paragraph_126, paragraph_248,
    paragraph_337, paragraph_632, paragraph_834, paragraph_1256,
    paragraph_1451, paragraph_1575, paragraph_1801, paragraph_1916,
    paragraph_2122, paragraph_2213, paragraph_2304, paragraph_2416,
    paragraph_2568, paragraph_2717, paragraph_2795, paragraph_2962,
    paragraph_3114, paragraph_3178, paragraph_3365, paragraph_3460,
    paragraph_3642, paragraph_3876, paragraph_4036, paragraph_4161,
    paragraph_4421, paragraph_4529, paragraph_4733, paragraph_4998,
    paragraph_5104, paragraph_5167, paragraph_5286, paragraph_5538,
    paragraph_5630, paragraph_5802, paragraph_5824, paragraph_5879,
    paragraph_6008, paragraph_6103, paragraph_6233, paragraph_6436,
    paragraph_6707, paragraph_7109, paragraph_7223, paragraph_7248,
    paragraph_7281, paragraph_7321, paragraph_7357, paragraph_7484,
    paragraph_7595, paragraph_7698, paragraph_8027, paragraph_8185,
    paragraph_8231, paragraph_8354, paragraph_8510, paragraph_8642,
    paragraph_8795, paragraph_8889, paragraph_8960, paragraph_8981,
    paragraph_9017, paragraph_9035, paragraph_9062, paragraph_9089,
    paragraph_9116, paragraph_9150, paragraph_9176, paragraph_9233,
    paragraph_9273, paragraph_9314, paragraph_9379, paragraph_9402,
    paragraph_9453, paragraph_9523, paragraph_9586, paragraph_9752,
    paragraph_9837, paragraph_9911, paragraph_9960, paragraph_9985,
    paragraph_10079, paragraph_10255, paragraph_10309, paragraph_10344,
    paragraph_10442, paragraph_10512, paragraph_10776, paragraph_10930,
    paragraph_11067, paragraph_11255, paragraph_11454, paragraph_11527,
    paragraph_11566, paragraph_11872, paragraph_12016, paragraph_12070,
    paragraph_12213, paragraph_12632, paragraph_12762, paragraph_12860,
    paragraph_12972, paragraph_13076, paragraph_13161, paragraph_13268,
    paragraph_13406, paragraph_13491, paragraph_13640, paragraph_13768,
    paragraph_13889, paragraph_13956, paragraph_13971, paragraph_14030,
    paragraph_14057, paragraph_14075, paragraph_14099, paragraph_14305,
    paragraph_14423, paragraph_14824, paragraph_14858, paragraph_14885,
    paragraph_14900, paragraph_14922, paragraph_14957, paragraph_15061,
    paragraph_15145, paragraph_15283, paragraph_15306, paragraph_15396,
    paragraph_15495, paragraph_15548, paragraph_15567, paragraph_15617,
    paragraph_15648, paragraph_15719, paragraph_15860, paragraph_16031,
    paragraph_16197, paragraph_16303, paragraph_16405, paragraph_16463,
    paragraph_16507, paragraph_16555, paragraph_16577, paragraph_16599,
    paragraph_16620, paragraph_16636, paragraph_16673, paragraph_16698,
    paragraph_16765, paragraph_16871, paragraph_16920, paragraph_16945,
    paragraph_17018, paragraph_17128]

end Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Services.Effective20251001Hec729d60
