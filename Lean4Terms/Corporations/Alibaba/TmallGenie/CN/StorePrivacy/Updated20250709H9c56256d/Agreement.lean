import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d

open Lean4Terms.Agreements

-- 更新 · 表述优化提示
def paragraph_17 : Clause :=
  clause 17 "@17" "c30f93ccdf30826d" [] (reason := "表述优化提示")

-- 欢迎 · 天猫精灵商城
def paragraph_86 : Clause :=
  clause 86 "@86" "7d722c0185d8fe0d" [] (reason := "天猫精灵商城")

-- 阅读 · 用户应使用前理解特别涉及责任收费限制权利争议的条款
def paragraph_110 : Clause :=
  clause 110 "@110" "63c3dcd7ab4c02d2" [
    express .user .duty .provider [.«使用前理解特别涉及责任收费限制权利争议的条款»],
    express .provider .possibility .user [.«加粗下划线或独立提示»]]

-- 监护 · 未满十八岁或因智力精神健康不具完全能力时，用户应监护指导陪同阅读并获同意陪同使用
def paragraph_234 : Clause :=
  clause 234 "@234" "37c35c573b8242fd" [
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 同意 · 点击同意或其他接受行为时，用户对应的效果为视为已读理解同意协议及更新
def paragraph_323 : Clause :=
  clause 323 "@323" "ef202f9696117a2f" [
    express .user .effect .provider [.«视为已读理解同意协议及更新»] { alternatives := [.«点击同意», .«其他接受行为»] },
    express .user .permission .provider [.«向旗舰店电话或人工客服咨询»] { alternatives := [.«政策服务疑问», .«意见建议»] },
    express .user .ban .provider [.«继续操作»] { alternatives := [.«不同意条款更新», .«不能准确理解解释»] },
    express .user .permission .provider [.«退出服务»]
      { required := [.«符合退出条件»],
        alternatives := [.«不同意条款更新», .«不能准确理解解释»] }]

-- 日期 · 生效时间和更新日期共用标签，保留7月15日含义待核
def paragraph_601 : Clause :=
  clause 601 "@601" "69e92b573634b565" [] (reason := "生效时间和更新日期共用标签，保留7月15日含义待核")

-- 安全 · 平台应依法采取相应保护措施
def paragraph_626 : Clause :=
  clause 626 "@626" "563369283b127c71" [
    express .provider .duty .user [.«依法采取相应保护措施»]]

-- 优先 · 平台对应的效果为涵盖官网客户端内嵌微信小程序及未来商城形态
def paragraph_843 : Clause :=
  clause 843 "@843" "5009ec157cff4044" [
    express .provider .effect .user [.«涵盖官网客户端内嵌微信小程序及未来商城形态»],
    express .parties .priority .provider [.«其他产品服务»]
      { required := [.«另设隐私政策»] }
      (takesPriority := ["相应隐私政策"]),
    express .parties .priority .provider [.«商城隐私»]
      { required := [.«本政策未尽»] }
      (takesPriority := ["精灵隐私政策@ATJP"]),
    express .parties .priority .provider [.«商城隐私»]
      { required := [.«与精灵隐私政策不一致»] }
      (takesPriority := ["本商城隐私政策"])]
    (needs := ["相应隐私政策", "精灵隐私政策@ATJP", "本商城隐私政策"])

-- 第三方 · 排除政策说明的处理时，平台对应的效果为排除第三方卖家等其他服务
def paragraph_1061 : Clause :=
  clause 1061 "@1061" "07767a51bbb64b43" [
    express .provider .effect .user [.«排除第三方卖家等其他服务»] { excluded := [.«政策说明的处理»] },
    express .parties .effect .provider [.«适用第三方另示规则»]
      { required := [.«第三方另供服务»] }]
    (needs := ["卖家及品牌会员规则"])

-- 补充 · 特定场景时，平台应即时告知或更新说明具体处理目的范围方式
def paragraph_1202 : Clause :=
  clause 1202 "@1202" "d51167db4a03d0a2" [
    express .provider .duty .user [.«即时告知或更新说明具体处理目的范围方式»] { required := [.«特定场景»] },
    express .provider .effect .user [.«即时告知与更新说明同效纳入»],
    express .provider .effort .user [.«通俗解释术语»],
    express .user .permission .provider [.«通过文末方式咨询»]]

-- 分类 · 必要与可选信息
def paragraph_1501 : Clause :=
  clause 1501 "@1501" "397fa3f02fbd3f22" [] (reason := "必要与可选信息")

-- 必要 · 实现基本功能或履行法定义务时，用户应授权收集使用必要信息
def paragraph_1553 : Clause :=
  clause 1553 "@1553" "2ca94b4bcdf25176" [
    express .user .duty .provider [.«授权收集使用必要信息»] { alternatives := [.«实现基本功能», .«履行法定义务»] },
    express .user .effect .provider [.«无法正常使用»] { required := [.«拒供必要信息»] }] (sources := [1501])

-- 扩展 · 用户可单独同意或不同意扩展收集
def paragraph_1646 : Clause :=
  clause 1646 "@1646" "1d89ae5904505773" [
    express .user .permission .provider [.«单独同意或不同意扩展收集»],
    express .user .effect .provider [.«相应扩展功能效果受限而基本功能不受影响»]
      { required := [.«拒供扩展信息»] }] (sources := [1501])

-- 提示 · 差异提醒
def paragraph_1744 : Clause :=
  clause 1744 "@1744" "cd20d5303196502e" [] (reason := "差异提醒")

-- 差异 · 平台适用顺序为基本扩展及信息范围
def paragraph_1755 : Clause :=
  clause 1755 "@1755" "5ae2789152580b39" [
    express .provider .priority .user [.«基本扩展及信息范围»]
      (takesPriority := ["具体产品服务功能"])] (sources := [1744])
    (needs := ["具体产品服务功能"])

-- 场景 · 具体功能分类
def paragraph_1867 : Clause :=
  clause 1867 "@1867" "a7519d2fe8f88c6e" [] (reason := "具体功能分类")

-- 注册 · 注册商城时，用户应至少提供手机号会员名密码
def paragraph_1901 : Clause :=
  clause 1901 "@1901" "6654835c64ea1f56" [
    express .user .duty .provider [.«至少提供手机号会员名密码»] { required := [.«注册商城»] },
    express .user .duty .provider [.«绑定并提供第三方名称及标识»] { required := [.«使用支持的第三方登录»] },
    express .user .effect .provider [.«仅能浏览搜索无法注册»] { required := [.«拒供注册信息»] }]

-- 核验 · 平台可能使用资料校验身份
def paragraph_2058 : Clause :=
  clause 2058 "@2058" "894ab74898d14369" [
    express .provider .possibility .user [.«使用资料校验身份»],
    express .provider .permission .user [.«向支付宝取得必要认证信息»] { required := [.«依法需确认必要身份»] }]

-- 浏览 · 用户可收藏加购关注分享
def paragraph_2233 : Clause :=
  clause 2233 "@2233" "cdf720ccd2679472" [
    express .user .permission .provider [.«收藏加购关注分享»],
    express .provider .effect .user [.«收集对应服务日志»] { required := [.«用收藏加购关注分享功能»] },
    express .provider .permission .user [.«用日志实现功能或其他已明示目的»] { required := [.«用收藏加购关注分享功能»] }]

-- 购物车 · 用户可查管收藏和加购
def paragraph_2401 : Clause :=
  clause 2401 "@2401" "131e36af22c76208" [
    express .user .permission .provider [.«查管收藏和加购»]]

-- 搜索 · 使用搜索时，平台对应的效果为收集搜索词图音及浏览次数时间并按需申请权限
def paragraph_2429 : Clause :=
  clause 2429 "@2429" "0c1148822e4bc8d6" [
    express .provider .effect .user [.«收集搜索词图音及浏览次数时间并按需申请权限»] { required := [.«使用搜索»] }]

-- 暂存 · 使用搜索时，平台对应的效果为本地暂存部分搜索信息并展示历史
def paragraph_2530 : Clause :=
  clause 2530 "@2530" "bf237dc54e5cc1d5" [
    express .provider .effect .user [.«本地暂存部分搜索信息并展示历史»]
      { required := [.«使用搜索»] }] (sources := [2429])

-- 目的 · 平台对应的效果为单独搜索词不识别人不作个人信息
def paragraph_2575 : Clause :=
  clause 2575 "@2575" "327499d479e040ed" [
    express .provider .effect .user [.«单独搜索词不识别人不作个人信息»],
    express .provider .permission .user [.«另作合理使用»] { required := [.«单独搜索词»] }]

-- 加购 · 使用购物车时，平台对应的效果为收集加购及订单信息优化购物
def paragraph_2650 : Clause :=
  clause 2650 "@2650" "ccd3deafbc39ad9d" [
    express .provider .effect .user [.«收集加购及订单信息优化购物»] { required := [.«使用购物车»] }]

-- 下单 · 订购商品服务时，平台对应的效果为生成订单
def paragraph_2717 : Clause :=
  clause 2717 "@2717" "44f3966d696db5df" [
    express .provider .effect .user [.«生成订单»] { required := [.«订购商品服务»] },
    express .user .duty .provider [.«提供姓名地址和电话»] { required := [.«下单»] },
    express .user .duty .provider [.«补充必要信息含清关证件»] { required := [.«订购特殊商品»] },
    express .user .permission .provider [.«选填电话收货时间等»] { required := [.«下单»] },
    express .user .duty .provider [.«提供抬头税号及收件邮箱»] { required := [.«需开发票»] }]

-- 订单 · 下单时，平台对应的效果为收集商品订单号时间金额备注用于交易安全查询售后及明示目的
def paragraph_2950 : Clause :=
  clause 2950 "@2950" "e715741e1cd026e7" [
    express .provider .effect .user [.«收集商品订单号时间金额备注用于交易安全查询售后及明示目的»]
      { required := [.«下单»] }] (sources := [2717])

-- 代买 · 用户可为他人下单
def paragraph_3065 : Clause :=
  clause 3065 "@3065" "2c5b9302f1ab0169" [
    express .user .permission .provider [.«为他人下单»],
    express .user .duty .provider [.«提供收件资料并确保获同意»] { required := [.«代买»] }] (sources := [2717])

-- 管理 · 使用商城时，平台对应的效果为收集订单用于展示管理
def paragraph_3126 : Clause :=
  clause 3126 "@3126" "4e71536ddedd04e5" [
    express .provider .effect .user [.«收集订单用于展示管理»] { required := [.«使用商城»] }]

-- 订单 · 用户可在我的订单查看管理
def paragraph_3192 : Clause :=
  clause 3192 "@3192" "360cd6ec4d0546de" [
    express .user .permission .provider [.«在我的订单查看管理»]] (sources := [3126])

-- 履约 · 原指三，对应支付物流段落实见第二部分
def paragraph_3242 : Clause :=
  clause 3242 "@3242" "cad434fb5124c3bf" [
    express .group .effect .provider [.«收集订单配送信息以支持支付与收货»]
      { required := [.«购买时»] }]
    (needs := ["第二条合作场景"])

-- 客服 · 联系平台或申请客服售后或处理争议时，用户应提供必要资料核验会员
def paragraph_3409 : Clause :=
  clause 3409 "@3409" "2f5bd04f17c64f23" [
    express .user .duty .provider [.«提供必要资料核验会员»] { alternatives := [.«联系平台», .«申请客服售后或处理争议»] }]

-- 记录 · 客服沟通时，平台可能保存通信通话及证明联系资料
def paragraph_3474 : Clause :=
  clause 3474 "@3474" "269165ffc81a8e75" [
    express .provider .possibility .user [.«保存通信通话及证明联系资料»] { required := [.«客服沟通»] },
    express .provider .effect .user [.«使用账户订单资料»] { required := [.«就具体订单咨询投诉建议»] }]

-- 改进 · 提供改进服务合理需要时，平台可能使用客服及问卷等信息
def paragraph_3618 : Clause :=
  clause 3618 "@3618" "c61e4182d0271807" [
    express .provider .possibility .user [.«使用客服及问卷等信息»] { required := [.«提供改进服务合理需要»] }]

-- 智能客服 · 平台对应的效果为用深度学习问答语音客服并依记录改进
def paragraph_3691 : Clause :=
  clause 3691 "@3691" "cc45d80daf7bf81e" [
    express .provider .effect .user [.«用深度学习问答语音客服并依记录改进»],
    express .provider .duty .user [.«沟通记录及内容去标识化», .«服务期间显著提示»] { required := [.«使用智能客服»] },
    express .provider .effect .user [.«用沟通记录内容训练客服模型»] { required := [.«沟通记录去标识化», .«不能识别身份»] }]

-- 评价 · 评价交易时，平台对应的效果为收集评价
def paragraph_3859 : Clause :=
  clause 3859 "@3859" "8016870098f4fe72" [
    express .provider .effect .user [.«收集评价»] { required := [.«评价交易»] },
    express .provider .effect .user [.«公开展示内容及头像»] { required := [.«评价交易»], excluded := [.«匿名评价»] },
    express .provider .duty .user [.«不公开头像和评价内容»] { required := [.«评价交易», .«匿名评价»] }]

-- 评论 · 评论其他用户内容时，平台对应的效果为公开头像昵称及内容
def paragraph_3962 : Clause :=
  clause 3962 "@3962" "847541ddd126b321" [
    express .provider .effect .user [.«公开头像昵称及内容»] { required := [.«评论其他用户内容»] }]

-- 发布 · 制作编辑发布内容时，平台对应的效果为收集头像昵称内容链接位置互动并按功能请求权限
def paragraph_4009 : Clause :=
  clause 4009 "@4009" "775ddaa7c2ad3e7b" [
    express .provider .effect .user [.«收集头像昵称内容链接位置互动并按功能请求权限»] { required := [.«制作编辑发布内容»] },
    express .provider .possibility .user [.«精选公开展示»] { required := [.«制作编辑发布内容»] },
    express .user .effect .provider [.«无法使用相应功能但不影响其他»] { alternatives := [.«不同意授权», .«取消授权»] }]

-- 通知 · 平台可能发送验证服务调研或商业信息
def paragraph_4175 : Clause :=
  clause 4175 "@4175" "09e17ccda2184527" [
    express .provider .possibility .user [.«发送验证服务调研或商业信息»],
    express .user .permission .provider [.«短信邮件或客服退订商业信息»] { required := [.«不愿接收»] },
    express .user .permission .provider [.«经弹窗关闭推送»]]

-- 推送 · 消息渠道称精灵客户端，控制路径写淘宝，保留差别
def paragraph_4432 : Clause :=
  clause 4432 "@4432" "48ebd662f1529cf2" [
    express .provider .effect .user [.«使用自启动关联启动并向精灵消息推送»],
    express .user .permission .provider [.«设备或我的淘宝调整通知»]]

-- 店铺 · 主动咨询或交易互动时，用户对应的效果为收店铺客服消息
def paragraph_4589 : Clause :=
  clause 4589 "@4589" "9e9d1c9d3429ece1" [
    express .user .effect .provider [.«收店铺客服消息»] { alternatives := [.«主动咨询», .«交易互动»] },
    express .user .permission .provider [.«店铺聊天设免打扰»]]

-- 营销 · 参加营销时，平台可能为报名抽奖兑奖采集使用会员订单等资料
def paragraph_4678 : Clause :=
  clause 4678 "@4678" "3028dcb201810407" [
    express .provider .possibility .user [.«为报名抽奖兑奖采集使用会员订单等资料»] { required := [.«参加营销»] },
    express .provider .duty .user [.«另告范围并取同意»] { required := [.«参加营销»] }]

-- 联办 · 参加联办活动且用户同意时，平台对应的效果为共享必要信息或绑定淘宝账号或同步进度
def paragraph_4803 : Clause :=
  clause 4803 "@4803" "29d889432793b739" [
    express .provider .effect .user [.«共享必要信息或绑定淘宝账号或同步进度»] { required := [.«参加联办活动», .«用户同意»] }]

-- 研究 · 参加营销时，平台可能活动资料用于研发统计分析
def paragraph_4931 : Clause :=
  clause 4931 "@4931" "4077a43ccc973baa" [
    express .provider .possibility .user [.«活动资料用于研发统计分析»] { required := [.«参加营销»] },
    express .provider .possibility .user [.«活动资料另用»] { required := [.«参加营销», .«经同意其他用途»] }]

-- 风险 · 相关主体对应的效果为收集设备和服务日志以保安全
def paragraph_5006 : Clause :=
  clause 5006 "@5006" "c744738e4d65918c" [
    express .group .effect .provider [.«收集设备和服务日志以保安全»],
    express .group .possibility .provider [.«整合会员交易及授权依法共享等资料», .«后台收集设备标识»]
      { required := [.«风险校验»] },
    express .group .duty .provider [.«依法记录审计分析处置»] { required := [.«保障安全»] }]

-- 扩展 · 提供扩展服务时，平台可能通过系统权限收集使用个人信息
def paragraph_5381 : Clause :=
  clause 5381 "@5381" "90d89965934e0cf6" [
    express .provider .possibility .user [.«通过系统权限收集使用个人信息»] { required := [.«提供扩展服务»] },
    express .user .effect .provider [.«基本服务不受影响»] { required := [.«拒绝扩展权限»] },
    express .user .possibility .provider [.«扩展体验受限»] { required := [.«拒绝扩展权限»] }]

-- 开关 · 用户可随时开关权限
def paragraph_5513 : Clause :=
  clause 5513 "@5513" "dc34e408bfbb1290" [
    express .user .permission .provider [.«随时开关权限»]] (sources := [5381])

-- 作用 · 开启权限时，平台可收用对应个人信息提供相关服务
def paragraph_5532 : Clause :=
  clause 5532 "@5532" "c17b2b01ebb2d99e" [
    express .provider .permission .user [.«收用对应个人信息提供相关服务»] { required := [.«开启权限»] },
    express .user .effect .provider [.«取消对应授权且不影响此前处理»] { required := [.«关闭权限»] },
    express .provider .duty .user [.«停止依对应权限收用»] { required := [.«关闭权限»] },
    express .provider .effect .user [.«不能继续提供对应服务»] { required := [.«关闭权限»] }] (sources := [5381])

-- 说明 · 使用客户端时，用户可查应用权限说明
def paragraph_5671 : Clause :=
  clause 5671 "@5671" "69b55dd046cb1c47" [
    express .user .permission .provider [.«查应用权限说明»]
      { required := [.«使用客户端»] }]
    (needs := ["应用权限说明"])

-- 标识 · 使用服务时，平台可能发送Cookie等保障安全效率与简化输入
def paragraph_5720 : Clause :=
  clause 5720 "@5720" "623bb1d9184291d8" [
    express .provider .possibility .user [.«发送Cookie等保障安全效率与简化输入»] { required := [.«使用服务»] },
    express .provider .ban .user [.«用于政策外目的»] { required := [.«使用Cookie»] }]

-- 管理 · 平台可能通过Cookie展示兴趣信息优化广告
def paragraph_5961 : Clause :=
  clause 5961 "@5961" "8b93900311156e1e" [
    express .provider .possibility .user [.«通过Cookie展示兴趣信息优化广告»],
    express .user .permission .provider [.«清理或调整拒绝Cookie»],
    express .user .possibility .provider [.«Cookie依赖功能不可用»]
      { required := [.«调整浏览器»] }] (sources := [5720])

-- 他人 · 含其他用户个人信息时，用户应提供前确保合法授权
def paragraph_6116 : Clause :=
  clause 6116 "1" "80408c6b416f5351" [
    express .user .duty .provider [.«提供前确保合法授权»] { required := [.«含其他用户个人信息»] }]

-- 新用途 · 未列目的或变更原目的时，平台应事前取得同意
def paragraph_6169 : Clause :=
  clause 6169 "2" "a9dc57cadd15fecb" [
    express .provider .duty .user [.«事前取得同意»] { alternatives := [.«未列目的», .«变更原目的»] }]

-- 训练 · 安全加密严格去标识化且无法重新识别时，平台对应的效果为用于机器学习训练分析辅助产品体验及商业决策
def paragraph_6226 : Clause :=
  clause 6226 "2@6226" "61a1cac723f952dc" [
    express .provider .effect .user [.«用于机器学习训练分析辅助产品体验及商业决策»]
      { required := [.«安全加密严格去标识化», .«无法重新识别»] }]

-- 合作 · 合作方处理原则
def paragraph_6368 : Clause :=
  clause 6368 "@6368" "82e0e25d711f1a5a" [] (reason := "合作方处理原则")

-- 必要 · 合作处理时，相关主体应确保合法基础正当目的最小必要
def paragraph_6387 : Clause :=
  clause 6387 "1)" "a2ca48b0fe63ecf6" [
    express .group .duty .provider [.«确保合法基础正当目的最小必要»]
      { required := [.«合作处理»] }] (sources := [6368])

-- 知情 · 合作处理时，相关主体应尊重用户知情决定权
def paragraph_6439 : Clause :=
  clause 6439 "2)" "67dac2e21b8ab802" [
    express .group .duty .provider [.«尊重用户知情决定权»] { required := [.«合作处理»] }] (sources := [6368])

-- 安全 · 合作处理时，平台应安保并评估合作方目的能力要求遵守协议
def paragraph_6489 : Clause :=
  clause 6489 "3)" "ce1fe2ae992453fb" [
    express .provider .duty .user [.«安保并评估合作方目的能力要求遵守协议»]
      { required := [.«合作处理»] }] (sources := [6368])

-- 范围 · 相关功能由其提供时，平台对应的效果为包括关联方及第三方
def paragraph_6586 : Clause :=
  clause 6586 "@6586" "6d34cbdf12d38eb5" [
    express .provider .effect .user [.«包括关联方及第三方»] { required := [.«相关功能由其提供»] }]

-- 委托 · 必要影响评估完成时，平台可能委托第三方
def paragraph_6640 : Clause :=
  clause 6640 "@6640" "19aed00bde7180a0" [
    express .provider .possibility .user [.«委托第三方»] { required := [.«必要影响评估完成»] },
    express .provider .duty .user [.«签委托协议或共守处理规则明确权义»] { required := [.«委托处理»] },
    express .external .duty .provider [.«限授权范围并保密安全»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征同意»] { required := [.«超委托用途»] }]

-- 共同 · 共同处理时，相关主体应依法签协议分配权义确保合规安全
def paragraph_6865 : Clause :=
  clause 6865 "@6865" "b2c3f2ddd5250b6e" [
    express .group .duty .provider [.«依法签协议分配权义确保合规安全»] { required := [.«共同处理»] }]

-- 支付 · 完成订单支付，排除微信小程序付款时，用户应绑定支付宝并选择付款
def paragraph_6967 : Clause :=
  clause 6967 "@6967" "4bf1540fe64cd91d" [
    express .user .duty .provider [.«绑定支付宝并选择付款»]
      { required := [.«完成订单支付»],
        excluded := [.«微信小程序付款»] },
    express .provider .effect .user [.«经安全渠道提供支付宝账号订单安全设备及反洗钱必要信息»] { required := [.«使用支付宝»] },
    express .external .effect .provider [.«使用银行卡号有效期等»]
      { required := [.«其他金融机构支付»] }]
    (needs := ["微信小程序付款分项"])

-- 代付 · 用户可请人代付
def paragraph_7180 : Clause :=
  clause 7180 "@7180" "f6c4e9e5a800d2e6" [
    express .user .permission .provider [.«请人代付»],
    express .user .duty .provider [.«提供代付人支付宝或手机号»] { required := [.«代付»] }]

-- 进度 · 支付确认售后争议所需时，平台可向交易方支付宝或金融机构收集支付进度
def paragraph_7220 : Clause :=
  clause 7220 "@7220" "30106cf51ae2c55e" [
    express .provider .permission .user [.«向交易方支付宝或金融机构收集支付进度»] { required := [.«支付确认售后争议所需»] }]

-- 微信 · 微信小程序付款时，平台对应的效果为采用微信相关支付渠道
def paragraph_7305 : Clause :=
  clause 7305 "@7305" "813ad4770d535ad0" [
    express .provider .effect .user [.«采用微信相关支付渠道»] { required := [.«微信小程序付款»] }]

-- 物流 · 交付商品服务时，平台对应的效果为披露订单配送信息给浙江菜鸟供应链管理有限公司
def paragraph_7337 : Clause :=
  clause 7337 "@7337" "668a669d4449f64f" [
    express .provider .effect .user [.«披露订单配送信息给浙江菜鸟供应链管理有限公司»] { required := [.«交付商品服务»] },
    express .external .effect .provider [.«依供应方选择同步配送信息给物流方»] { required := [.«交付商品服务»] },
    express .carrier .effect .provider [.«获知使用配送信息完成交付»] { required := [.«交付商品服务»] }]

-- 状态 · 售后争议所需时，平台可向物流方收集交付进度
def paragraph_7503 : Clause :=
  clause 7503 "@7503" "f5eb7c7f8c4a59d0" [
    express .provider .permission .user [.«向物流方收集交付进度»] { required := [.«售后争议所需»] }]

-- 频道 · 使用频道时，平台对应的效果为采集使用登录浏览订阅取消记录
def paragraph_7582 : Clause :=
  clause 7582 "@7582" "3a82c62c561dd5d2" [
    express .provider .effect .user [.«采集使用登录浏览订阅取消记录»] { required := [.«使用频道»] },
    express .external .effect .provider [.«合作方使用个人信息»] { required := [.«使用频道合作服务»] }]

-- 广告 · 采用通用安全技术时，平台对应的效果为委托处理广告投放覆盖效果
def paragraph_7730 : Clause :=
  clause 7730 "@7730" "250537161522c1c7" [
    express .provider .effect .user [.«委托处理广告投放覆盖效果»] { required := [.«采用通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告分析合作»] }]

-- 安全 · 保障使用安全时，第三方可能使用必要设备账号日志
def paragraph_7807 : Clause :=
  clause 7807 "@7807" "84ff515be562e6f8" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障使用安全»] }]

-- 稳定 · 分析稳定性时，第三方可能使用服务设备标识应用安装使用信息
def paragraph_7887 : Clause :=
  clause 7887 "3).B" "5b9d732cf324f78b" [
    express .external .possibility .provider [.«使用服务设备标识应用安装使用信息»] { required := [.«分析稳定性»] }]

-- 研究 · 学术研究且安全且目的正当时，相关主体可能合作使用去标识或匿名数据
def paragraph_7962 : Clause :=
  clause 7962 "3).C" "bdbc92bb1b1e0b02" [
    express .group .possibility .provider [.«合作使用去标识或匿名数据»] { required := [.«学术研究», .«安全且目的正当»] }]

-- 业务 · 技术设施或使用分析或会员客服等时，平台可能委托其他支持合作方处理信息
def paragraph_8054 : Clause :=
  clause 8054 "@8054" "5fe51e809cb8c8f7" [
    express .provider .possibility .user [.«委托其他支持合作方处理信息»]
      { alternatives := [.«技术设施», .«使用分析», .«会员客服等»] }]

-- 组件 · 平台对应的效果为嵌入合作方组件
def paragraph_8136 : Clause :=
  clause 8136 "@8136" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌入合作方组件»],
    express .provider .duty .user [.«严格安全检测并约定保护措施»] { required := [.«嵌入组件»] },
    express .external .duty .provider [.«遵守政策及保密安全措施»]
      { required := [.«合作组件处理信息»],
        excluded := [.«合作方单独取得同意»] }]

-- 转移 · 因合并分立解散破产需转移时，平台应告知接收方名称及联系
def paragraph_8316 : Clause :=
  clause 8316 "@8316" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收方名称及联系»] { required := [.«因合并分立解散破产需转移»] },
    express .external .duty .provider [.«继续履行政策及法定义务»] { required := [.«接收转移»] },
    express .external .duty .user [.«重新取得同意»]
      { required := [.«接收转移»],
        alternatives := [.«变更目的», .«变更方式»] }]

-- 披露 · 公开披露限于下列情况，法定豁免另看第二条第（五）款
def paragraph_8428 : Clause :=
  clause 8428 "@8428" "b65aca31ffb9ce5c" [] (reason := "公开披露限于下列情况，法定豁免另看第二条第（五）款")

-- 同意 · 用户主动选择且单独同意时，平台可能公开披露
def paragraph_8451 : Clause :=
  clause 8451 "1@8451" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露»]
      { required := [.«用户主动选择», .«单独同意»] }] (sources := [8428])

-- 安全 · 确定违法或确定严重违约或保护用户或公众人身财产安全时，平台可能披露个人信息含违规及措施
def paragraph_8490 : Clause :=
  clause 8490 "2@8490" "392cade433863fcd" [
    express .provider .possibility .user [.«披露个人信息含违规及措施»]
      { alternatives := [.«确定违法», .«确定严重违约», .«保护用户或公众人身财产安全»] }] (sources := [8428])

-- 停运 · 停止运营时，平台应及时停止收集并逐一通知或公告、删除或匿名化相关信息
def paragraph_8611 : Clause :=
  clause 8611 "@8611" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集并逐一通知或公告», .«删除或匿名化相关信息»] { required := [.«停止运营»] }]

-- 例外 · 依法免同意限合作方使用或平台转移和公开
def paragraph_8729 : Clause :=
  clause 8729 "@8729" "6b9fa730c520f0d8" [] (reason := "依法免同意限合作方使用或平台转移和公开")

-- 合同 · 依要求订立履行合同必要时，相关主体无须对相应处理征同意
def paragraph_8785 : Clause :=
  clause 8785 "1@8785" "ca4f2357c2dbd3b6" [
    express .group .noDuty .provider [.«对相应处理征同意»] { required := [.«依要求订立履行合同必要»] },
    express .provider .effect .user [.«依用户选择共享交易配送售后必要订单信息»]
      { required := [.«商城购买»] }] (sources := [8729])

-- 法定 · 履行法定职责义务必要时，相关主体无须对相应处理征同意
def paragraph_8904 : Clause :=
  clause 8904 "2@8904" "7f972848817e1004" [
    express .group .noDuty .provider [.«对相应处理征同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { alternatives := [.«法律诉讼争议必要», .«行政司法机关依法要求», .«其他法定义务需要»] }] (sources := [8729])

-- 紧急 · 应对公共卫生突发必要或紧急保护自然人生命健康财产必要时，相关主体无须对相应处理征同意
def paragraph_8989 : Clause :=
  clause 8989 "3" "f6da5799123b7d9d" [
    express .group .noDuty .provider [.«对相应处理征同意»]
      { alternatives := [.«应对公共卫生突发必要», .«紧急保护自然人生命健康财产必要»] }] (sources := [8729])

-- 公开 · 合理范围，本人自行公开或其他合法公开时，相关主体无须对相应处理征同意
def paragraph_9031 : Clause :=
  clause 9031 "4" "0c8137cd42460a0a" [
    express .group .noDuty .provider [.«对相应处理征同意»]
      { required := [.«合理范围»],
        alternatives := [.«本人自行公开», .«其他合法公开»] }] (sources := [8729])

-- 其他 · 法规另有免同意情形时，相关主体无须对相应处理征同意
def paragraph_9099 : Clause :=
  clause 9099 "5" "5dea3f9792b8dcb7" [
    express .group .noDuty .provider [.«对相应处理征同意»]
      { required := [.«法规另有免同意情形»] }] (sources := [8729])

-- 防护 · 按服务方声明记录，不独立验证证书
def paragraph_9142 : Clause :=
  clause 9142 "@9142" "6b57434e6349333d" [
    express .provider .effect .user [.«已采取加密防护访问控制措施并自述测评认证»],
    express .provider .effort .user [.«保障仅授权人员访问»]]

-- 管理 · 平台对应的效果为建立全周期安全体系设专职部门培训员工
def paragraph_9414 : Clause :=
  clause 9414 "@9414" "22470334a0895035" [
    express .provider .effect .user [.«建立全周期安全体系设专职部门培训员工»]]

-- 用户 · 网上交易时，用户对应的效果为披露个人信息给交易对方或潜在对方
def paragraph_9551 : Clause :=
  clause 9551 "@9551" "a98bfe8c1ebb9f6e" [
    express .user .effect .provider [.«披露个人信息给交易对方或潜在对方»] { required := [.«网上交易»] },
    express .user .permission .provider [.«与第三方沟通»],
    express .user .advice .provider [.«仅必要时披露且慎用其他交易工具»]]

-- 泄露 · 担心泄露时，用户被建议立即联系客服
def paragraph_9705 : Clause :=
  clause 9705 "@9705" "8ea521ede7888710" [
    express .user .advice .provider [.«立即联系客服»] { required := [.«担心泄露»] }]

-- 事件 · 防护破坏造成侵害时，平台应及时应急采取必要措施
def paragraph_9778 : Clause :=
  clause 9778 "@9778" "4d9a7033582ff9a4" [
    express .provider .duty .user [.«及时应急采取必要措施»] { required := [.«防护破坏造成侵害»] },
    express .provider .effort .user [.«降低影响»] { required := [.«防护破坏造成侵害»] },
    express .provider .duty .user [.«依法告知情况影响措施建议补救»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«有效公告»] { required := [.«个人信息安全事件», .«逐一告知困难»] }]

-- 上报 · 个人信息安全事件时，平台应按要求上报处置情况
def paragraph_10006 : Clause :=
  clause 10006 "@10006" "4f4f9a989010586d" [
    express .provider .duty .authority [.«按要求上报处置情况»]
      { required := [.«个人信息安全事件»] }] (sources := [9778])

-- 权利 · 用户可按下列路径查管信息
def paragraph_10046 : Clause :=
  clause 10046 "@10046" "6fb448475d733323" [
    express .user .permission .provider [.«按下列路径查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求»] }]

-- 查阅 · 用户可经下列方式查阅更正补充
def paragraph_10101 : Clause :=
  clause 10101 "@10101" "7c0c72f94745719e" [
    express .user .permission .provider [.«经下列方式查阅更正补充»]]

-- 账户 · 登录商城时，用户可商城个人设置查阅更正补充
def paragraph_10124 : Clause :=
  clause 10124 "1@10124" "60acd49af8556b51" [
    express .user .permission .provider [.«商城个人设置查阅更正补充»]
      { required := [.«登录商城»] }] (sources := [10101])

-- 客服 · 登录精灵应用时，用户可经精灵客服查阅更正补充
def paragraph_10154 : Clause :=
  clause 10154 "2@10154" "4f78c1fcfe573dfe" [
    express .user .permission .provider [.«经精灵客服查阅更正补充»]
      { required := [.«登录精灵应用»] }] (sources := [10101])

-- 复制 · 用户可复制个人信息
def paragraph_10183 : Clause :=
  clause 10183 "@10183" "52fd8ba5e4739237" [
    express .user .permission .provider [.«复制个人信息»]]

-- 商城 · 登录商城时，用户可设置中复制
def paragraph_10200 : Clause :=
  clause 10200 "1@10200" "f90bc0e15423a81c" [
    express .user .permission .provider [.«设置中复制»] { required := [.«登录商城»] }] (sources := [10183])

-- 查阅 · 已通过查阅路径查询时，用户可查询后复制
def paragraph_10222 : Clause :=
  clause 10222 "2@10222" "7b365028ffadbad0" [
    express .user .permission .provider [.«查询后复制»]
      { required := [.«已通过查阅路径查询»] }] (sources := [10183, 10101])

-- 删除 · 用户可经查阅更正路径删除部分信息、通过申请注销删除全部信息
def paragraph_10267 : Clause :=
  clause 10267 "@10267" "2559e184ac9ce11a" [
    express .user .permission .provider [.«经查阅更正路径删除部分信息», .«通过申请注销删除全部信息»]] (sources := [10101])

-- 请求 · 下列情况可联系客服提出删除请求
def paragraph_10322 : Clause :=
  clause 10322 "@10322" "0ea3c9b864cbf1b9" [] (reason := "下列情况可联系客服提出删除请求")

-- 违法 · 处理违法时，用户可请求删除
def paragraph_10357 : Clause :=
  clause 10357 "1@10357" "caef760178fbcb9f" [
    express .user .permission .provider [.«请求删除»] { required := [.«处理违法»] }] (sources := [10322])

-- 同意 · 收集使用，排除取得明确同意时，用户可请求删除
def paragraph_10380 : Clause :=
  clause 10380 "2@10380" "86ee20516d62ce83" [
    express .user .permission .provider [.«请求删除»]
      { required := [.«收集使用»],
        excluded := [.«取得明确同意»] }] (sources := [10322])

-- 违约 · 处理严重违约时，用户可请求删除
def paragraph_10410 : Clause :=
  clause 10410 "3@10410" "855a4b34b714ba51" [
    express .user .permission .provider [.«请求删除»] { required := [.«处理严重违约»] }] (sources := [10322])

-- 目的 · 目的已实现或目的无法实现或已非必要时，用户可请求删除
def paragraph_10437 : Clause :=
  clause 10437 "4@10437" "1e6d64780b33c99f" [
    express .user .permission .provider [.«请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«已非必要»] }] (sources := [10322])

-- 到期 · 停止服务或保存期满时，用户可请求删除
def paragraph_10471 : Clause :=
  clause 10471 "5@10471" "b93e2ecd57546318" [
    express .user .permission .provider [.«请求删除»]
      { alternatives := [.«停止服务», .«保存期满»] }] (sources := [10322])

-- 下游 · 决定响应删除，排除法规另定或下游独立获权时，平台尽力通知接收者要求及时删除
def paragraph_10499 : Clause :=
  clause 10499 "5@10499" "fa3022300518fb06" [
    express .provider .effort .user [.«通知接收者要求及时删除»]
      { required := [.«决定响应删除»],
        excluded := [.«法规另定», .«下游独立获权»] }]

-- 备份 · 已删除相关信息且法律安全技术限制时，平台可能无法立即清除备份
def paragraph_10577 : Clause :=
  clause 10577 "5@10577" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即清除备份»] { required := [.«已删除相关信息», .«法律安全技术限制»] },
    express .provider .duty .user [.«安全存储并限制进一步处理至清除或匿名化»] { required := [.«备份未能立即清除»] }]

-- 授权 · 用户可改变或撤回授权
def paragraph_10685 : Clause :=
  clause 10685 "@10685" "2b56787fb5713e3b" [
    express .user .permission .provider [.«改变或撤回授权»]]

-- 设置 · 用户可在账号与安全三方授权管理
def paragraph_10721 : Clause :=
  clause 10721 "@10721" "6513bbe98b10b553" [
    express .user .permission .provider [.«在账号与安全三方授权管理»]] (sources := [10685])

-- 客服 · 不能直接设置时，用户可经客服修改授权
def paragraph_10749 : Clause :=
  clause 10749 "@10749" "84dde6bea437f83b" [
    express .user .permission .provider [.«经客服修改授权»] { required := [.«不能直接设置»] },
    express .provider .possibility .user [.«无法响应调整»] { alternatives := [.«基本功能必需», .«法定义务必需»] },
    express .provider .duty .user [.«停止相应处理»] { required := [.«撤回授权»] },
    express .user .effect .provider [.«不影响此前授权处理»] { required := [.«撤回授权»] }] (sources := [10685])

-- 注销 · 用户可申请注销账户
def paragraph_10931 : Clause :=
  clause 10931 "@10931" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账户»]]

-- 页面 · 用户可在账号与安全申请注销
def paragraph_10950 : Clause :=
  clause 10950 "1@10950" "77470511b96f3ab3" [
    express .user .permission .provider [.«在账号与安全申请注销»]] (sources := [10931])

-- 客服 · 用户可联系客服申请注销
def paragraph_10994 : Clause :=
  clause 10994 "2@10994" "aca1f2dd7441c88f" [
    express .user .permission .provider [.«联系客服申请注销»]] (sources := [10931])

-- 注销后 · 主动注销商城时，平台应停供并依法删除或匿名化
def paragraph_11013 : Clause :=
  clause 11013 "2@11013" "e6578fee52cd672c" [
    express .provider .duty .user [.«停供并依法删除或匿名化»] { required := [.«主动注销商城»] },
    express .provider .duty .user [.«匿名化或仅存储及必要安全处理»]
      { required := [.«主动注销商城», .«技术上难以删除»],
        excluded := [.«法规另定»] }]

-- 注意 · 另引注销须知，未独立推断更多条件
def paragraph_11130 : Clause :=
  clause 11130 "3@11130" "0eed3cbacadfc3eb" [] (needs := ["天猫精灵服务注销须知"]) (reason := "另引注销须知，未独立推断更多条件")

-- 限制 · 未完订单或未完售后时，用户对应的效果为不能注销商城
def paragraph_11181 : Clause :=
  clause 11181 "3(1)" "95e9edc8101074aa" [
    express .user .effect .provider [.«不能注销商城»] { alternatives := [.«未完订单», .«未完售后»] },
    express .user .permission .provider [.«正常注销商城»]
      { required := [.«完成订单», .«确认收货», .«两者后满十五天»],
        excluded := [.«未完订单», .«未完售后»] }] (sources := [11130])

-- 访问 · 主动注销商城时，用户对应的效果为不能再登录查看含未付款订单
def paragraph_11264 : Clause :=
  clause 11264 "3(2)" "9d1dc486f6966cae" [
    express .user .effect .provider [.«不能再登录查看含未付款订单»]
      { required := [.«主动注销商城»] }] (sources := [11130])

-- 重注 · 主动注销商城时，用户对应的效果为自动退出且重注册仍不能查原订单
def paragraph_11305 : Clause :=
  clause 11305 "3(3)" "3a16a81011498e61" [
    express .user .effect .provider [.«自动退出且重注册仍不能查原订单»]
      { required := [.«主动注销商城»] }] (sources := [11130])

-- 留存 · 主动注销商城时，平台应依法保存订单数据三年
def paragraph_11355 : Clause :=
  clause 11355 "3(4)" "88563cb502d27b74" [
    express .provider .duty .user [.«依法保存订单数据三年»] { required := [.«主动注销商城»] }] (sources := [11130])

-- 请求 · 用户可经客服或专职部门投诉
def paragraph_11399 : Clause :=
  clause 11399 "@11399" "9abaf09ac648540f" [
    express .user .permission .provider [.«经客服或专职部门投诉»],
    express .provider .duty .user [.«十五天内答复»] { required := [.«收到权利请求»] }]

-- 核验 · 收到权利请求时，平台可能先验证身份再处理
def paragraph_11513 : Clause :=
  clause 11513 "@11513" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«收到权利请求»] }]

-- 收费 · 合理请求时，平台对应的效果为合理请求原则免费
def paragraph_11594 : Clause :=
  clause 11594 "@11594" "a1778cf32c76aadb" [
    express .provider .effect .user [.«合理请求原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌情收费»] { required := [.«多次重复且超合理限度»] },
    express .provider .possibility .user [.«拒绝响应»]
      { alternatives := [.«身份不相关», .«无理重复», .«技术负担过重», .«危及他人合法权益», .«不切实际»] }]

-- 保存 · 排除法律强制留存或再次同意时，平台应限目的必要期间留存
def paragraph_11755 : Clause :=
  clause 11755 "@11755" "da2a5765ca869e35" [
    express .provider .duty .user [.«限目的必要期间留存»] { excluded := [.«法律强制留存», .«再次同意»] },
    express .provider .duty .user [.«至少保存订单信息三年»] { required := [.«商城订单»] },
    express .provider .duty .user [.«依法删除或匿名化»] { alternatives := [.«超出保留期间», .«撤回隐私政策同意»] }]

-- 地区 · 境内运营产生收集时，平台应境内存储
def paragraph_11898 : Clause :=
  clause 11898 "@11898" "d0e41757a44a8ac8" [
    express .provider .duty .user [.«境内存储»] { required := [.«境内运营产生收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内运营产生收集»],
        excluded := [.«单独同意», .«为履约», .«遵守法定义务», .«法律明定», .«明确授权», .«主动跨境行为»] }]

-- 法律 · 法律明定时，平台对应的效果为境外提供禁止例外
def paragraph_12008 : Clause :=
  clause 12008 "1@12008" "c583f1c0893c4a2f" [
    express .provider .effect .user [.«境外提供禁止例外»] { required := [.«法律明定»] }] (sources := [11898])

-- 授权 · 明确授权时，平台对应的效果为境外提供禁止例外
def paragraph_12022 : Clause :=
  clause 12022 "2@12022" "4a8f293b54f49539" [
    express .provider .effect .user [.«境外提供禁止例外»] { required := [.«明确授权»] }] (sources := [11898])

-- 跨境 · 主动跨境行为时，平台对应的效果为境外提供禁止例外
def paragraph_12034 : Clause :=
  clause 12034 "3@12034" "4855ea3816864b90" [
    express .provider .effect .user [.«境外提供禁止例外»] { required := [.«主动跨境行为»] }] (sources := [11898])

-- 评估 · 前述情形且确需向境外机构服务器传输时，平台应确保足够保护并完成出境安全评估
def paragraph_12057 : Clause :=
  clause 12057 "3@12057" "eb53a2082bc34575" [
    express .provider .duty .user [.«确保足够保护并完成出境安全评估»]
      { required := [.«前述情形», .«确需向境外机构服务器传输»] }] (sources := [11898])

-- 能力 · 电商活动时，用户对应的效果为推定具有相应民事行为能力
def paragraph_12186 : Clause :=
  clause 12186 "@12186" "f23b1dfe7352f396" [
    express .user .effect .provider [.«推定具有相应民事行为能力»] { required := [.«电商活动»] },
    express .minor .duty .provider [.«监护人阅读同意后使用或提供信息»] { required := [.«未成年»] }]

-- 儿童 · 不满十四岁时，未成年人应与监护人同读专门规则并获同意指导后再用
def paragraph_12282 : Clause :=
  clause 12282 "@12282" "ef0dafb82fbe4963" [
    express .minor .duty .provider [.«与监护人同读专门规则并获同意指导后再用»]
      { required := [.«不满十四岁»] }]
    (needs := ["儿童个人信息保护规则"])

-- 监护 · 监护人被建议关注授权情况且疑问联系专职部门
def paragraph_12394 : Clause :=
  clause 12394 "@12394" "c449f9707895b7dc" [
    express .guardian .advice .provider [.«关注授权情况且疑问联系专职部门»]]

-- 变更 · 新服务或业务流程变动时，平台可能更新政策
def paragraph_12480 : Clause :=
  clause 12480 "@12480" "b02caa63fd9f86a5" [
    express .provider .possibility .user [.«更新政策»] { alternatives := [.«新服务», .«业务流程变动»] },
    express .provider .duty .user [.«适当方式提醒且专页发布»] { required := [.«政策变更»] },
    express .provider .ban .user [.«限制既有权利»] { excluded := [.«明确同意»] }]

-- 重大 · 政策重大变更时，平台应更显著地再次通知并依法取得同意
def paragraph_12640 : Clause :=
  clause 12640 "@12640" "d70cbc96985317b7" [
    express .provider .duty .user [.«更显著地再次通知并依法取得同意»] { required := [.«政策重大变更»] }]

-- 列举 · 重大变更为开放清单
def paragraph_12722 : Clause :=
  clause 12722 "@12722" "184ee70294e63202" [] (reason := "重大变更为开放清单")

-- 模式 · 业务模式重大变化时，平台对应的效果为属重大变更
def paragraph_12740 : Clause :=
  clause 12740 "1@12740" "48e58a27676d918b" [
    express .provider .effect .user [.«属重大变更»] { required := [.«业务模式重大变化»] }] (sources := [12722])

-- 接收方 · 业务调整或并购使主体变动且新主体变更目的方式时，平台对应的效果为属重大变更
def paragraph_12788 : Clause :=
  clause 12788 "2@12788" "33d1b32e23eedf70" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务调整或并购使主体变动», .«新主体变更目的方式»] }] (sources := [12722])

-- 对象 · 共享公开主要对象改变时，平台对应的效果为属重大变更
def paragraph_12834 : Clause :=
  clause 12834 "3@12834" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«属重大变更»] { required := [.«共享公开主要对象改变»] }] (sources := [12722])

-- 权利 · 信息权利或行使重大变化时，平台对应的效果为属重大变更
def paragraph_12858 : Clause :=
  clause 12858 "4@12858" "43ae61ca91521569" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«信息权利或行使重大变化»] }] (sources := [12722])

-- 联系 · 负责人联络或投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_12882 : Clause :=
  clause 12882 "5@12882" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«负责人联络或投诉渠道变化»] }] (sources := [12722])

-- 风险 · 评估显示权益重大影响时，平台对应的效果为属重大变更
def paragraph_12912 : Clause :=
  clause 12912 "6" "464d079b69db2aa9" [
    express .provider .effect .user [.«属重大变更»] { required := [.«评估显示权益重大影响»] }] (sources := [12722])

-- 联系 · 收到相关请求时，平台应十五天内回复
def paragraph_12954 : Clause :=
  clause 12954 "@12954" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内回复»] { required := [.«收到相关请求»] }]

-- 咨询 · 用户可通过商城客服或热线咨询政策
def paragraph_12985 : Clause :=
  clause 12985 "1@12985" "322ab10c217d0dec" [
    express .user .permission .provider [.«通过商城客服或热线咨询政策»]] (sources := [12954])

-- 专职 · 两个联系字段方括号为空，办公地址另列
def paragraph_13041 : Clause :=
  clause 13041 "2@13041" "7700233d4895d7fe" [
    express .user .permission .provider [.«联系公司或集团专职部门»],
    express .user .duty .provider [.«注明涉及商城并说明事实»] { required := [.«联系专职部门»] },
    express .provider .possibility .user [.«不答复»]
      { required := [.«无关政策或个人信息权利»] }] (sources := [12954])

-- 起诉 · 不满意答复时，用户可向被告住所地有管辖权法院起诉
def paragraph_13190 : Clause :=
  clause 13190 "2@13190" "a53213782c5caa76" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意答复»] }]

def agreement : Agreement where
  version := "alibaba-tmallgenie-storeprivacy-cn-9c56256d11d864c7"
  operator := "天猫精灵商城服务提供者"
  clauses := [
    paragraph_17, paragraph_86, paragraph_110, paragraph_234,
    paragraph_323, paragraph_601, paragraph_626, paragraph_843,
    paragraph_1061, paragraph_1202, paragraph_1501, paragraph_1553,
    paragraph_1646, paragraph_1744, paragraph_1755, paragraph_1867,
    paragraph_1901, paragraph_2058, paragraph_2233, paragraph_2401,
    paragraph_2429, paragraph_2530, paragraph_2575, paragraph_2650,
    paragraph_2717, paragraph_2950, paragraph_3065, paragraph_3126,
    paragraph_3192, paragraph_3242, paragraph_3409, paragraph_3474,
    paragraph_3618, paragraph_3691, paragraph_3859, paragraph_3962,
    paragraph_4009, paragraph_4175, paragraph_4432, paragraph_4589,
    paragraph_4678, paragraph_4803, paragraph_4931, paragraph_5006,
    paragraph_5381, paragraph_5513, paragraph_5532, paragraph_5671,
    paragraph_5720, paragraph_5961, paragraph_6116, paragraph_6169,
    paragraph_6226, paragraph_6368, paragraph_6387, paragraph_6439,
    paragraph_6489, paragraph_6586, paragraph_6640, paragraph_6865,
    paragraph_6967, paragraph_7180, paragraph_7220, paragraph_7305,
    paragraph_7337, paragraph_7503, paragraph_7582, paragraph_7730,
    paragraph_7807, paragraph_7887, paragraph_7962, paragraph_8054,
    paragraph_8136, paragraph_8316, paragraph_8428, paragraph_8451,
    paragraph_8490, paragraph_8611, paragraph_8729, paragraph_8785,
    paragraph_8904, paragraph_8989, paragraph_9031, paragraph_9099,
    paragraph_9142, paragraph_9414, paragraph_9551, paragraph_9705,
    paragraph_9778, paragraph_10006, paragraph_10046, paragraph_10101,
    paragraph_10124, paragraph_10154, paragraph_10183, paragraph_10200,
    paragraph_10222, paragraph_10267, paragraph_10322, paragraph_10357,
    paragraph_10380, paragraph_10410, paragraph_10437, paragraph_10471,
    paragraph_10499, paragraph_10577, paragraph_10685, paragraph_10721,
    paragraph_10749, paragraph_10931, paragraph_10950, paragraph_10994,
    paragraph_11013, paragraph_11130, paragraph_11181, paragraph_11264,
    paragraph_11305, paragraph_11355, paragraph_11399, paragraph_11513,
    paragraph_11594, paragraph_11755, paragraph_11898, paragraph_12008,
    paragraph_12022, paragraph_12034, paragraph_12057, paragraph_12186,
    paragraph_12282, paragraph_12394, paragraph_12480, paragraph_12640,
    paragraph_12722, paragraph_12740, paragraph_12788, paragraph_12834,
    paragraph_12858, paragraph_12882, paragraph_12912, paragraph_12954,
    paragraph_12985, paragraph_13041, paragraph_13190]

end Lean4Terms.Corporations.Alibaba.TmallGenie.CN.StorePrivacy.Updated20250709H9c56256d
