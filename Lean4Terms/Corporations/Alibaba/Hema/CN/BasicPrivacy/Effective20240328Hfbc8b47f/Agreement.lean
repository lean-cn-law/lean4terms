import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f

open Lean4Terms.Agreements

-- 承诺 · 平台应遵守法律及合法正当最小必要原则并采取安全措施
def paragraph_59 : Clause :=
  clause 59 "@59" "0d7ae4c18d100b3b" [
    express .provider .duty .user [.«遵守法律及合法正当最小必要原则并采取安全措施»]]

-- 开始 · 用户应使用前理解同意并重点阅读突出提示条款
def paragraph_288 : Clause :=
  clause 288 "@288" "55585fd7ab4e6396" [
    express .user .duty .provider [.«使用前理解同意并重点阅读突出提示条款»],
    express .provider .effort .user [.«通俗解释术语»],
    express .user .permission .provider [.«按文末渠道联系»] { required := [.«有疑问意见建议»] }]

-- 必要范围 · 平台对应的效果为将注册电话收货姓名地址联系方式及支付信息等列为外卖必要信息
def paragraph_438 : Clause :=
  clause 438 "@438" "16e1530f6d313884" [
    express .provider .effect .user [.«将注册电话收货姓名地址联系方式及支付信息等列为外卖必要信息»],
    express .user .effect .provider [.«仅同意基本功能必要信息处理不含非必要信息»] { required := [.«同意本隐私政策»] },
    express .provider .duty .user [.«具体使用时另征同意»]
      { required := [.«扩展功能收集个人信息»] }]
    (needs := ["常见类型移动互联网应用程序必要个人信息范围规定"])

-- 浏览 · 不同意本隐私政策时，用户可进入浏览模式
def paragraph_624 : Clause :=
  clause 624 "@624" "c57f8e199c837d3b" [
    express .user .permission .provider [.«进入浏览模式»] { required := [.«不同意本隐私政策»] },
    express .provider .effect .user [.«仅提供非个性化商品详情浏览»] { required := [.«浏览模式»] },
    express .user .advice .provider [.«同意后登录常规模式»],
    express .provider .priority .user [.«信息详情依登录后页面»]
      (takesPriority := ["浏览模式展示"])]
    (needs := ["浏览模式展示"])

-- 范围 · 双方对应的效果为适用于官网盒马应用小程序及新形态基本功能
def paragraph_872 : Clause :=
  clause 872 "@872" "f357fe8c9cff1c2f" [
    express .parties .effect .provider [.«适用于官网盒马应用小程序及新形态基本功能»],
    express .parties .effect .provider [.«相应产品适用另设隐私政策»]
      { required := [.«盒马或关联方另设政策»] }]
    (needs := ["各产品另设政策"])

-- 排除 · 第三方其他服务，排除本政策说明的收集使用活动时，双方对应的效果为其他第三方服务适用其另述规则
def paragraph_1002 : Clause :=
  clause 1002 "@1002" "1324fe694fbe9616" [
    express .parties .effect .provider [.«其他第三方服务适用其另述规则»]
      { required := [.«第三方其他服务»],
        excluded := [.«本政策说明的收集使用活动»] }]
    (needs := ["第三方信息规则"])

-- 必需 · 为实现基本功能时，用户应授权收集使用必要信息
def paragraph_1079 : Clause :=
  clause 1079 "@1079" "6ea66709b21a69e6" [
    express .user .duty .provider [.«授权收集使用必要信息»] { required := [.«为实现基本功能»] },
    express .user .effect .provider [.«无法正常使用产品服务»] { required := [.«拒绝提供必要信息»] }]

-- 账户 · 注册成为会员并使用会员服务时，用户应提供手机号会员名密码创建淘宝账户
def paragraph_1197 : Clause :=
  clause 1197 "@1197" "412792647167c7c3" [
    express .user .duty .provider [.«提供手机号会员名密码创建淘宝账户»] { required := [.«注册成为会员并使用会员服务»] },
    express .provider .effect .user [.«获取登录名昵称头像及登录状态»] { required := [.«授权以淘宝支付宝或其他允许账号登录»] },
    express .provider .effect .user [.«检测剪贴板读取并展示验证码»] { required := [.«手机号登录应用»] },
    express .provider .effect .user [.«自动填入验证码»] { required := [.«点击所读验证码»] },
    express .user .noDuty .provider [.«注册会员及提供上述注册资料»] { required := [.«只需浏览搜索»] }]

-- 校验 · 依赖淘宝或支付宝账户的服务时，平台可能按上述资料核验会员身份
def paragraph_1445 : Clause :=
  clause 1445 "@1445" "3875d58948d72f2d" [
    express .provider .possibility .user [.«按上述资料核验会员身份»] { required := [.«依赖淘宝或支付宝账户的服务»] }]

-- 互通 · 单独同意对外共享时，平台可能对外共享头像昵称等实现登录权益互通
def paragraph_1516 : Clause :=
  clause 1516 "@1516" "a002ef8b08124b3f" [
    express .provider .possibility .user [.«对外共享头像昵称等实现登录权益互通»] { required := [.«单独同意对外共享»] },
    express .provider .possibility .user [.«自第三方取得并绑定账户信息实现登录权益互通»] { required := [.«单独同意从第三方获取»] },
    express .provider .duty .user [.«限于单独授权范围使用»] { required := [.«账户互通»] }] (needs := ["授权提示页面"])

-- 浏览 · 用户可收藏加购或用组件向第三方分享
def paragraph_1711 : Clause :=
  clause 1711 "@1711" "9a27675597fb117b" [
    express .user .permission .provider [.«收藏加购或用组件向第三方分享»],
    express .provider .effect .user [.«记录收藏加购分享日志供功能及明示目的»] { required := [.«使用收藏加购分享功能»] },
    express .provider .effect .user [.«申请位置权限收集位置»] { required := [.«想快速查看附近信息»] }]

-- 管理 · 用户可在收藏夹购物车查看管理收藏加购
def paragraph_1884 : Clause :=
  clause 1884 "@1884" "2045673511b77a1d" [
    express .user .permission .provider [.«在收藏夹购物车查看管理收藏加购»]]

-- 搜索 · 使用搜索时，平台对应的效果为收集搜索词语音浏览时间搜索次数等
def paragraph_1916 : Clause :=
  clause 1916 "@1916" "ea9cad2435a8579a" [
    express .provider .effect .user [.«收集搜索词语音浏览时间搜索次数等»] { required := [.«使用搜索»] },
    express .provider .effect .user [.«请求麦克风或语音权限»] { required := [.«使用搜索», .«该项功能需要»] }]

-- 缓存 · 搜索服务时，平台对应的效果为本地暂存部分信息并展示搜索历史
def paragraph_2006 : Clause :=
  clause 2006 "@2006" "bf237dc54e5cc1d5" [
    express .provider .effect .user [.«本地暂存部分信息并展示搜索历史»]
      { required := [.«搜索服务»] }] (sources := [1916])

-- 推荐 · 登录盒马后时，平台对应的效果为收集使用浏览搜索记录
def paragraph_2059 : Clause :=
  clause 2059 "@2059" "0752b9356397433c" [
    express .provider .effect .user [.«收集使用浏览搜索记录»] { required := [.«登录盒马后»] },
    express .provider .effect .user [.«综合合法设备环境标识服务日志及其他授权信息预测偏好并排序», .«引入多样化推荐», .«发送商业短信或电话告知»]
      { required := [.«个人化推荐场景»] }]

-- 组件 · 安卓版本且使用盒马桌面组件时，平台对应的效果为通过系统广播监听唤醒应用自启动
def paragraph_2500 : Clause :=
  clause 2500 "@2500" "a07859bb66bb29aa" [
    express .provider .effect .user [.«通过系统广播监听唤醒应用自启动»] { required := [.«安卓版本», .«使用盒马桌面组件»] }]

-- 措施 · 平台尽力努力保障隐私体验
def paragraph_2624 : Clause :=
  clause 2624 "@2624" "42479b7007a1d588" [
    express .provider .effort .user [.«努力保障隐私体验»]]

-- 退订 · 不愿接收商品服务信息时，用户有权经短信回复等途径退订关闭
def paragraph_2647 : Clause :=
  clause 2647 "1)" "20fbf7dec20b2211" [
    express .user .power .provider [.«经短信回复等途径退订关闭»]
      { required := [.«不愿接收商品服务信息»] }] (sources := [2624])

-- 排序 · 使用应用站内搜索时，用户有权在设置中关闭个性化推荐
def paragraph_2701 : Clause :=
  clause 2701 "2)" "eea9d1c093068d53" [
    express .user .power .provider [.«在设置中关闭个性化推荐»] { required := [.«使用应用站内搜索»] },
    express .provider .effect .user [.«仍展示同量商品服务信息且改用通用排序»]
      { required := [.«关闭个性化推荐»] }] (sources := [2624])

-- 未登录 · 排除登录盒马应用时，平台不得推荐兴趣商品或展示个性化信息
def paragraph_2848 : Clause :=
  clause 2848 "2)@2848" "7d208261147d30a3" [
    express .provider .ban .user [.«推荐兴趣商品或展示个性化信息»]
      { excluded := [.«登录盒马应用»] }] (sources := [2624])

-- 定位 · 同意本政策进入首页时，用户可开启定位匹配附近门店、手动选城市输入地址匹配附近门店
def paragraph_2926 : Clause :=
  clause 2926 "@2926" "f96188c0d26f6309" [
    express .user .permission .provider [.«开启定位匹配附近门店», .«手动选城市输入地址匹配附近门店»]
      { required := [.«同意本政策进入首页»] },
    express .provider .effect .user [.«展示云超或提示超出配送范围»] { required := [.«实体店未覆盖»] }]

-- 购物车 · 使用购物车时，平台对应的效果为收集加购及订单信息以优化体验
def paragraph_3105 : Clause :=
  clause 3105 "@3105" "470f7ac00ca8e17c" [
    express .provider .effect .user [.«收集加购及订单信息以优化体验»] { required := [.«使用购物车»] }]

-- 订单 · 下单时，平台对应的效果为生成订单
def paragraph_3162 : Clause :=
  clause 3162 "@3162" "231e82c1dffd9193" [
    express .provider .effect .user [.«生成订单»] { required := [.«下单»] },
    express .user .duty .provider [.«至少提供收货人姓名地址及电话»] { required := [.«下单»] },
    express .user .duty .provider [.«按需提供额外必要信息»] { required := [.«特定商品或服务»] },
    express .user .duty .provider [.«提供证件信息及实名或实人认证»] { required := [.«指定茅台商品或活动要求»] },
    express .user .permission .provider [.«另填电话收货时间等»],
    express .user .duty .provider [.«另提供抬头税号邮箱»] { required := [.«需要开票»] }]

-- 字段 · 下单时，平台对应的效果为记录标的单号创建时间应付金额备注用于交易安全查询客服及明示目的
def paragraph_3446 : Clause :=
  clause 3446 "@3446" "235b7daee16cea22" [
    express .provider .effect .user [.«记录标的单号创建时间应付金额备注用于交易安全查询客服及明示目的»] { required := [.«下单»] }]

-- 代订 · 用户可为他人订购
def paragraph_3561 : Clause :=
  clause 3561 "@3561" "ccc3de9bebe7180e" [
    express .user .permission .provider [.«为他人订购»],
    express .user .duty .provider [.«提供实际收货人资料并确认其已同意»] { required := [.«为他人订购»] }]

-- 管理 · 平台对应的效果为为展示管理订单收集订单信息
def paragraph_3618 : Clause :=
  clause 3618 "@3618" "4e71536ddedd04e5" [
    express .provider .effect .user [.«为展示管理订单收集订单信息»]]

-- 查看 · 用户可在我的订单查看管理
def paragraph_3684 : Clause :=
  clause 3684 "@3684" "b6359e02d3c041da" [
    express .user .permission .provider [.«在我的订单查看管理»]]

-- 履行 · 购买商品服务时，相关主体对应的效果为平台或第三方收集订单配送信息用于支付及交付
def paragraph_3722 : Clause :=
  clause 3722 "@3722" "cad434fb5124c3bf" [
    express .group .effect .user [.«平台或第三方收集订单配送信息用于支付及交付»]
      { required := [.«购买商品服务»] }]
    (needs := ["第三部分支付与物流场景"])

-- 客服 · 联系盒马或售中售后争议申请时，用户应提供必要个人信息核验会员身份
def paragraph_3889 : Clause :=
  clause 3889 "@3889" "2f5bd04f17c64f23" [
    express .user .duty .provider [.«提供必要个人信息核验会员身份»] { alternatives := [.«联系盒马», .«售中售后争议申请»] }]

-- 记录 · 平台可能保存使用沟通通话及账户订单证明联系方式等供联系解决与记录
def paragraph_3954 : Clause :=
  clause 3954 "@3954" "2879e7145c07ded1" [
    express .provider .possibility .user [.«保存使用沟通通话及账户订单证明联系方式等供联系解决与记录»],
    express .provider .effect .user [.«使用账户订单信息»] { required := [.«就特定订单咨询投诉建议»] }]

-- 改进 · 提供服务及改进质量合理需要时，平台可能使用客服资料及问卷答复等
def paragraph_4101 : Clause :=
  clause 4101 "@4101" "aae0533e0d07ee44" [
    express .provider .possibility .user [.«使用客服资料及问卷答复等»] { required := [.«提供服务及改进质量合理需要»] }]

-- 训练 · 智能客服服务时，平台对应的效果为以深度学习提供智能客服、对沟通记录及内容去标识化、据使用记录改进质量
def paragraph_4175 : Clause :=
  clause 4175 "@4175" "1f7c2f544d63966d" [
    express .provider .effect .user [.«以深度学习提供智能客服», .«对沟通记录及内容去标识化», .«据使用记录改进质量»]
      { required := [.«智能客服服务»] },
    express .provider .effect .user [.«将沟通内容用于智能客服算法训练»] { required := [.«沟通记录已去标识», .«无法识别用户»] }]

-- 发布 · 用户可通过评论社区直播等公开发布
def paragraph_4306 : Clause :=
  clause 4306 "@4306" "2f68e7f4596148f6" [
    express .user .permission .provider [.«通过评论社区直播等公开发布»],
    express .provider .effect .user [.«收集发布信息并在公共页面展示内容及用户名昵称头像会员身份»] { required := [.«公开发布信息»] },
    express .provider .possibility .user [.«不展示头像或不在公共页展示评论»] { required := [.«选择匿名商品评价»] },
    express .provider .priority .user [.«匿名展示按提示页为准»]
      { required := [.«选择匿名商品评价»] }
      (takesPriority := ["一般公开说明"])]
    (needs := ["一般公开说明"])

-- 权限 · 平台可能根据网络日志判断信息发布权限
def paragraph_4502 : Clause :=
  clause 4502 "@4502" "0bc772a944c60339" [
    express .provider .possibility .user [.«根据网络日志判断信息发布权限»]]

-- 主页 · 平台对应的效果为展示头像昵称内容互动等
def paragraph_4545 : Clause :=
  clause 4545 "@4545" "e8b32516b6528f47" [
    express .provider .effect .user [.«展示头像昵称内容互动等»],
    express .otherUser .permission .user [.«在盒粉说查看个人主页»],
    express .user .permission .provider [.«经个人主页管理资料及发布物»]]

-- 他人 · 用户被建议谨慎考虑公开个人或敏感信息
def paragraph_4656 : Clause :=
  clause 4656 "@4656" "ebe1612eb8936d67" [
    express .user .advice .provider [.«谨慎考虑公开个人或敏感信息»],
    express .user .duty .provider [.«发布前征得他人同意»] { required := [.«拟公开他人个人信息»] }]

-- 通知 · 平台可能经所留方式发服务验证调研通知、以短信电话弹窗展示商业及商品服务信息
def paragraph_4786 : Clause :=
  clause 4786 "@4786" "fc8cc8cdee11cec9" [
    express .provider .possibility .user [.«经所留方式发服务验证调研通知», .«以短信电话弹窗展示商业及商品服务信息»],
    express .user .power .provider [.«经对应入口或客服退订关闭»] { required := [.«不要商业或商品服务信息»] },
    express .user .power .provider [.«经弹窗按钮关闭或操作»] { required := [.«希望关闭弹窗»] }]

-- 推送 · 安卓版本且设备网络连接变化时，平台对应的效果为通过系统广播监听唤醒应用自启动
def paragraph_5042 : Clause :=
  clause 5042 "@5042" "270a5fdf334c0e67" [
    express .provider .effect .user [.«通过系统广播监听唤醒应用自启动»] { required := [.«安卓版本», .«设备网络连接变化»] }]

-- 活动 · 参加营销活动时，平台可能为报名抽奖兑奖等收集使用昵称头像联系收货订单浏览信息
def paragraph_5129 : Clause :=
  clause 5129 "@5129" "f62714e524398b14" [
    express .provider .possibility .user [.«为报名抽奖兑奖等收集使用昵称头像联系收货订单浏览信息»]
      { required := [.«参加营销活动»] },
    express .provider .duty .user [.«依法取得同意»] { required := [.«参加营销活动», .«依法需要同意»] },
    express .provider .possibility .user [.«使用活动资料研发改进统计分析加工»] { required := [.«有活动资料»] },
    express .provider .possibility .user [.«用于其他用途»] { required := [.«有活动资料», .«已获其他用途同意»] }]

-- 分享 · 分享接收或参与活动等，排除系统要求另行授权时，平台对应的效果为读取剪贴板识别分享码链接等
def paragraph_5314 : Clause :=
  clause 5314 "@5314" "aeefc7f6a3bac72f" [
    express .provider .effect .user [.«读取剪贴板识别分享码链接等»]
      { required := [.«分享接收或参与活动等»],
        excluded := [.«系统要求另行授权»] },
    express .provider .effect .user [.«读取剪贴板识别分享码链接等»]
      { required := [.«分享接收或参与活动等», .«系统要求另行授权», .«用户已允许粘贴»] },
    express .provider .ban .user [.«用剪贴板完成上述步骤»]
      { required := [.«系统要求另行授权»],
        excluded := [.«用户已允许粘贴»] }]

-- 上传 · 排除本地识别为盒马跳转分享活动指令时，平台不得上传剪贴板内容
def paragraph_5465 : Clause :=
  clause 5465 "@5465" "58eac411e54a2c06" [
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别为盒马跳转分享活动指令»] },
    express .provider .ban .user [.«收集存储其他剪贴板信息»],
    express .provider .effect .user [.«声明单独剪贴板信息无法识别用户»]] (sources := [5314])

-- 安全 · 交易安全与风险治理时，平台对应的效果为嵌入关联方安全组件收集设备标识型号系统传感器及日志
def paragraph_5561 : Clause :=
  clause 5561 "@5561" "fbdadc9a7df20f9d" [
    express .provider .effect .user [.«嵌入关联方安全组件收集设备标识型号系统传感器及日志»] { required := [.«交易安全与风险治理»] },
    express .provider .possibility .user [.«整合会员交易设备日志和合法共享资料评估风险核身防范事件»]
      { required := [.«交易安全与风险治理»] },
    express .provider .possibility .user [.«后台收集设备标识应用列表及进程系统网络传感器等»]
      { required := [.«交易安全与风险治理», .«后台运行»] },
    express .provider .duty .user [.«依法采取必要记录审计分析处置»]]

-- 认证 · 特别交易或营销认证要求或申请另需认证的角色或其他依法需核身场景时，用户应按页面提供真实证件或面部等信息并授权可信机构核验或取支付宝必要认证信息
def paragraph_6133 : Clause :=
  clause 6133 "@6133" "4c1c66c6df638f8a" [
    express .user .duty .provider [.«按页面提供真实证件或面部等信息并授权可信机构核验或取支付宝必要认证信息»]
      { alternatives := [.«特别交易或营销认证要求», .«申请另需认证的角色», .«其他依法需核身场景»] },
    express .provider .duty .user [.«依法保存认证信息结果»] { required := [.«实施认证»] },
    express .provider .ban .user [.«将认证资料用于其他目的»]
      { excluded := [.«认证所需», .«法律规定用途», .«用户已明示授权»] }]
    (needs := ["认证页面"])

-- 门店 · 门店发现或怀疑人伤异常交易盗损等风险时，平台可能经合法公共监控采集相关人员面部信息并视情况保存上报
def paragraph_6457 : Clause :=
  clause 6457 "@6457" "b98634e8114284f4" [
    express .provider .possibility .user [.«经合法公共监控采集相关人员面部信息并视情况保存上报»]
      { required := [.«门店发现或怀疑人伤异常交易盗损等风险»] },
    express .provider .duty .user [.«最长保存三年»] { required := [.«门店安全记录»] },
    express .provider .ban .user [.«用于人伤交易纠纷存证及店内防损以外用途»] { required := [.«门店安全记录»] }]

-- 权限 · 平台可能经系统权限收集使用相关信息
def paragraph_6667 : Clause :=
  clause 6667 "@6667" "3085a0c24bbf424f" [
    express .provider .possibility .user [.«经系统权限收集使用相关信息»],
    express .user .effect .provider [.«基本服务不受影响»] { required := [.«拒开相关系统权限»] },
    express .user .power .provider [.«通过设备或终端查询并随时开关部分权限»],
    express .provider .ban .user [.«再基于对应权限收集使用»] { required := [.«关闭对应权限»] },
    express .user .effect .provider [.«不影响此前授权收集使用»] { required := [.«关闭对应权限»] }]

-- 清单 · 用户可查询应用权限申请使用说明
def paragraph_6843 : Clause :=
  clause 6843 "@6843" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查询应用权限申请使用说明»]] (needs := ["权限清单"])

-- 标识 · 使用本服务时，平台可能发送存储识别Cookie等用于安全效率排障简化表单搜索
def paragraph_6884 : Clause :=
  clause 6884 "@6884" "4538356987bf71d8" [
    express .provider .possibility .user [.«发送存储识别Cookie等用于安全效率排障简化表单搜索»]
      { required := [.«使用本服务»] },
    express .provider .ban .user [.«用于政策未述目的的Cookie处理»]]

-- 广告 · 平台可能以Cookie展示兴趣信息功能及优化广告
def paragraph_7124 : Clause :=
  clause 7124 "@7124" "2cd215caf5914270" [
    express .provider .possibility .user [.«以Cookie展示兴趣信息功能及优化广告»],
    express .user .permission .provider [.«清缓存或调节拒绝Cookie»],
    express .user .possibility .provider [.«依赖标识的服务功能不可用»] { required := [.«更改Cookie设置»] }]

-- 代供 · 拟提供其他用户个人信息时，用户应先取得合法授权
def paragraph_7289 : Clause :=
  clause 7289 "1" "80408c6b416f5351" [
    express .user .duty .provider [.«先取得合法授权»] { required := [.«拟提供其他用户个人信息»] }]

-- 新用途 · 用于本政策未载明用途或特定目的所收资料改作其他用途时，平台应事先获得同意
def paragraph_7342 : Clause :=
  clause 7342 "2" "a9dc57cadd15fecb" [
    express .provider .duty .user [.«事先获得同意»]
      { alternatives := [.«用于本政策未载明用途», .«特定目的所收资料改作其他用途»] }]

-- 算法 · 已安全加密严格去标识且无法重新识别特定个人时，平台对应的效果为将数据用于机器学习训练或分析挖掘以改进体验辅助决策
def paragraph_7399 : Clause :=
  clause 7399 "3" "d9ef621afbac72b6" [
    express .provider .effect .user [.«将数据用于机器学习训练或分析挖掘以改进体验辅助决策»]
      { required := [.«已安全加密严格去标识», .«无法重新识别特定个人»] }]

-- 合作 · 平台应与合作方合作遵守以下原则
def paragraph_7543 : Clause :=
  clause 7543 "@7543" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«与合作方合作遵守以下原则»]]

-- 最小 · 合作处理时，平台应以合法基础和正当目的在最小范围处理
def paragraph_7562 : Clause :=
  clause 7562 "1)@7562" "4c082cd2de5a3f1e" [
    express .provider .duty .user [.«以合法基础和正当目的在最小范围处理»]
      { required := [.«合作处理»] }] (sources := [7543])

-- 决定 · 合作处理时，平台应尊重用户知情和决定权
def paragraph_7614 : Clause :=
  clause 7614 "2)@7614" "75a66469da8998be" [
    express .provider .duty .user [.«尊重用户知情和决定权»] { required := [.«合作处理»] }] (sources := [7543])

-- 安全 · 合作处理时，平台应采取必要保护措施审慎评估目的及能力并要求遵约
def paragraph_7664 : Clause :=
  clause 7664 "3)" "08aa14d8f208b9d8" [
    express .provider .duty .user [.«采取必要保护措施审慎评估目的及能力并要求遵约»]
      { required := [.«合作处理»] }] (sources := [7543])

-- 名单 · 用户可查看数据合作方说明
def paragraph_7752 : Clause :=
  clause 7752 "3)@7752" "a585e62daf0563ff" [
    express .user .permission .provider [.«查看数据合作方说明»]] (needs := ["合作方说明"])

-- 主体 · 具体功能有该类服务时，平台对应的效果为合作方包含关联方及第三方
def paragraph_7783 : Clause :=
  clause 7783 "@7783" "6d34cbdf12d38eb5" [
    express .provider .effect .user [.«合作方包含关联方及第三方»] { required := [.«具体功能有该类服务»] }]

-- 委托 · 平台可能委托授权伙伴代提供服务
def paragraph_7837 : Clause :=
  clause 7837 "@7837" "07c955cef3a57d59" [
    express .provider .possibility .user [.«委托授权伙伴代提供服务»],
    express .provider .duty .user [.«限定声明的合法正当必要特定明确目的», .«仅准接触履职必要资料», .«约定禁止超范围目的»]
      { required := [.«委托处理»] },
    express .external .duty .user [.«另行征得用户同意»] { required := [.«合作方拟用于未委托目的»] }]

-- 共同 · 共同处理时，平台应依法签约明确权义确保合规及数据安全
def paragraph_8021 : Clause :=
  clause 8021 "@8021" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«依法签约明确权义确保合规及数据安全»] { required := [.«共同处理»] }]

-- 支付 · 为完成订单支付时，用户应绑定支付宝账户并选择付款方式
def paragraph_8124 : Clause :=
  clause 8124 "@8124" "6d223dca82a8baf7" [
    express .user .duty .provider [.«绑定支付宝账户并选择付款方式»] { required := [.«为完成订单支付»] },
    express .provider .effect .user [.«经安全方式向支付宝提供两账号支付信息安全设备和反洗钱必要信息»] { required := [.«订单支付»] },
    express .external .effect .user [.«由所选金融机构使用卡号有效期等必要信息»] { required := [.«用户选择其他金融机构»] }]

-- 进度 · 用于确认支付进度售后争议时，平台可向交易方支付宝或其他所选金融机构收集支付进度
def paragraph_8345 : Clause :=
  clause 8345 "@8345" "30106cf51ae2c55e" [
    express .provider .permission .user [.«向交易方支付宝或其他所选金融机构收集支付进度»]
      { required := [.«用于确认支付进度售后争议»] }]

-- 物流 · 约定配送时，第三方对应的效果为约定配送方获用配送资料并交付
def paragraph_8438 : Clause :=
  clause 8438 "@8438" "d7398c005a3738e8" [
    express .external .effect .user [.«约定配送方获用配送资料并交付»]
      { required := [.«约定配送»] }]
    (needs := ["用户与商品服务主体约定"])

-- 进度 · 用于确认交付售后争议时，平台可向商品服务及配送方收集交付进度
def paragraph_8556 : Clause :=
  clause 8556 "@8556" "8b2cedf5edc4ef3e" [
    express .provider .permission .user [.«向商品服务及配送方收集交付进度»] { required := [.«用于确认交付售后争议»] }]

-- 生活 · 约定生活服务时，第三方对应的效果为受托生活服务方获用地址电话完成服务
def paragraph_8641 : Clause :=
  clause 8641 "@8641" "decaf21575c20bea" [
    express .external .effect .user [.«受托生活服务方获用地址电话完成服务»] { required := [.«约定生活服务»] }]

-- 进度 · 用于确认交付售后争议时，平台可自生活服务方收集交付进度
def paragraph_8745 : Clause :=
  clause 8745 "@8745" "928e46717784697a" [
    express .provider .permission .user [.«自生活服务方收集交付进度»] { required := [.«用于确认交付售后争议»] }]

-- 广告 · 同段分别陈述一般广告分析委托与未开展的个人信息广告
def paragraph_8824 : Clause :=
  clause 8824 "@8824" "0bb135a0a5a30eba" [
    express .provider .effect .user [.«委托处理投放覆盖效果资料»] { required := [.«采用通用安全技术»] },
    express .provider .effect .user [.«声明暂未开展基于个人信息的商业及程序化广告推荐»],
    express .provider .ban .user [.«为上述个人广告委托处理用户信息»]]

-- 安全 · 保护服务安全时，第三方可能使用必要设备账号及日志
def paragraph_8933 : Clause :=
  clause 8933 "@8933" "f739674b2c74dfaa" [
    express .external .possibility .user [.«使用必要设备账号及日志»] { required := [.«保护服务安全»] }]

-- 分析 · 分析稳定性时，第三方可能使用服务状况标识及应用安装使用等
def paragraph_9085 : Clause :=
  clause 9085 "@9085" "6a4528381b6b30ea" [
    express .external .possibility .user [.«使用服务状况标识及应用安装使用等»] { required := [.«分析稳定性»] }]

-- 科研 · 科研目的正当且确保数据安全时，相关主体可能与合作方使用匿名数据
def paragraph_9190 : Clause :=
  clause 9190 "@9190" "faee0bdf93c49531" [
    express .group .possibility .user [.«与合作方使用匿名数据»] { required := [.«科研目的正当», .«确保数据安全»] }]

-- 其他 · 平台可能委托其他支持方处理技术分析商家会员或客服信息
def paragraph_9270 : Clause :=
  clause 9270 "@9270" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托其他支持方处理技术分析商家会员或客服信息»]]

-- 组件 · 平台对应的效果为为稳定及功能嵌入授权合作组件
def paragraph_9354 : Clause :=
  clause 9354 "@9354" "be44f604af894c4b" [
    express .provider .effect .user [.«为稳定及功能嵌入授权合作组件»],
    express .provider .duty .user [.«对合作接口组件严格安全检测», .«约定严格措施并要求按本政策及保密安全措施处理»]
      { required := [.«授权合作方接入»],
        excluded := [.«合作方单独取得同意»] }]

-- 详情 · 用户可查询接入组件详情
def paragraph_9528 : Clause :=
  clause 9528 "@9528" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查询接入组件详情»]] (needs := ["SDK清单"])

-- 转移 · 合并分立解散破产等需转移且有接收者时，平台应告知接收者名称及联系方式
def paragraph_9554 : Clause :=
  clause 9554 "@9554" "3446c4264b7738ed" [
    express .provider .duty .user [.«告知接收者名称及联系方式»] { required := [.«合并分立解散破产等需转移», .«有接收者»] },
    express .external .duty .user [.«继续履行本政策及法定义务»] { required := [.«接收转移资料»] },
    express .external .duty .user [.«重新取得用户同意»]
      { required := [.«接收转移资料»],
        alternatives := [.«变更原处理目的», .«变更原处理方式»] },
    express .provider .duty .user [.«销毁数据»]
      { required := [.«合并分立解散破产等需转移»],
        excluded := [.«有接收者», .«法规另有规定»] },
    express .provider .priority .user [.«依法规特别约定处理»]
      { required := [.«法规另有规定»] }
      (takesPriority := ["本款转移安排"])]
    (needs := ["本款转移安排"])

-- 披露 · 平台不得超出以下情形公开个人信息
def paragraph_9701 : Clause :=
  clause 9701 "@9701" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«超出以下情形公开个人信息»]]

-- 选择 · 用户主动选择且其他单独同意时，平台可能公开披露个人信息
def paragraph_9724 : Clause :=
  clause 9724 "1@9724" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«用户主动选择», .«其他单独同意»] }] (sources := [9701])

-- 例外 · 确定违法或确定严重违反协议规则或保护用户或公众人身财产安全时，平台可能披露含违规行为及措施的个人信息
def paragraph_9763 : Clause :=
  clause 9763 "2@9763" "9a1f01552bffa133" [
    express .provider .possibility .user [.«披露含违规行为及措施的个人信息»]
      { alternatives := [.«确定违法», .«确定严重违反协议规则», .«保护用户或公众人身财产安全»] }] (sources := [9701])

-- 停运 · 停止运营产品或服务时，平台应及时停止收集、逐一送达或公告停运、删除或匿名化相关个人信息
def paragraph_9866 : Clause :=
  clause 9866 "@9866" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«逐一送达或公告停运», .«删除或匿名化相关个人信息»]
      { required := [.«停止运营产品或服务»] }]

-- 免同意 · 以下豁免限定于政策所述合作方使用和平台转移、公开环节
def paragraph_9984 : Clause :=
  clause 9984 "@9984" "6b9fa730c520f0d8" [] (reason := "以下豁免限定于政策所述合作方使用和平台转移、公开环节")

-- 必要 · 应用户要求订履合同必需时，相关主体无须事先取得上述处理的授权同意
def paragraph_10040 : Clause :=
  clause 10040 "1@10040" "adb8b96074f6d31b" [
    express .group .noDuty .user [.«事先取得上述处理的授权同意»] { required := [.«应用户要求订履合同必需»] },
    express .provider .effect .user [.«依用户选择共享交易必要信息供交易配送售后»]
      { required := [.«经盒马购买商品服务»] }] (sources := [9984])

-- 法定 · 履行法定职责义务必需时，相关主体无须事先取得上述处理的授权同意
def paragraph_10151 : Clause :=
  clause 10151 "2@10151" "7f972848817e1004" [
    express .group .noDuty .user [.«事先取得上述处理的授权同意»] { required := [.«履行法定职责义务必需»] },
    express .provider .possibility .user [.«依法共享个人信息»]
      { alternatives := [.«诉讼争议所需», .«行政司法机关依法要求», .«履行其他法定义务必需»] }] (sources := [9984])

-- 紧急 · 应对突发公共卫生事件必需或紧急保护生命健康财产必需时，相关主体无须事先取得上述处理的授权同意
def paragraph_10236 : Clause :=
  clause 10236 "3@10236" "f6da5799123b7d9d" [
    express .group .noDuty .user [.«事先取得上述处理的授权同意»]
      { alternatives := [.«应对突发公共卫生事件必需», .«紧急保护生命健康财产必需»] }] (sources := [9984])

-- 公益 · 公益新闻监督等且在合理范围时，相关主体无须事先取得上述处理的授权同意
def paragraph_10278 : Clause :=
  clause 10278 "4" "d2122945f1f641f5" [
    express .group .noDuty .user [.«事先取得上述处理的授权同意»]
      { required := [.«公益新闻监督等», .«在合理范围»] }] (sources := [9984])

-- 公开 · 在合理范围，本人公开或合法公开时，相关主体无须事先取得上述处理的授权同意
def paragraph_10315 : Clause :=
  clause 10315 "5" "cd480e0a4d23cdda" [
    express .group .noDuty .user [.«事先取得上述处理的授权同意»]
      { required := [.«在合理范围»],
        alternatives := [.«本人公开», .«合法公开»] }] (sources := [9984])

-- 其他 · 法规规定其他情形时，相关主体无须事先取得上述处理的授权同意
def paragraph_10383 : Clause :=
  clause 10383 "6" "15abaeea8ac4f53e" [
    express .group .noDuty .user [.«事先取得上述处理的授权同意»]
      { required := [.«法规规定其他情形»] }] (sources := [9984])

-- 管理 · 用户可按列明方式查阅管理
def paragraph_10405 : Clause :=
  clause 10405 "@10405" "6fb448475d733323" [
    express .user .permission .provider [.«按列明方式查阅管理»],
    express .provider .duty .user [.«响应用户请求»] { required := [.«符合法规要求»] }]

-- 资料 · 用户有权查阅更正补充个人信息
def paragraph_10460 : Clause :=
  clause 10460 "@10460" "7c0c72f94745719e" [
    express .user .power .provider [.«查阅更正补充个人信息»]]

-- 账户 · 登录盒马应用时，用户可经应用个人账户设置处理
def paragraph_10483 : Clause :=
  clause 10483 "1@10483" "0bea22866a586dc3" [
    express .user .permission .provider [.«经应用个人账户设置处理»]
      { required := [.«登录盒马应用»] }] (sources := [10460])

-- 隐私 · 登录盒马应用时，用户可经隐私设置处理
def paragraph_10510 : Clause :=
  clause 10510 "2@10510" "8b389749d9ecdb88" [
    express .user .permission .provider [.«经隐私设置处理»]
      { required := [.«登录盒马应用»] }] (sources := [10460])

-- 订单 · 登录盒马应用终端时，用户可查阅订单信息
def paragraph_10536 : Clause :=
  clause 10536 "3@10536" "f896ed76e99a0e39" [
    express .user .permission .provider [.«查阅订单信息»]
      { required := [.«登录盒马应用终端»] }] (sources := [10460])

-- 客服 · 登录盒马应用终端时，用户可经应用小蜜或其他终端联系客服
def paragraph_10560 : Clause :=
  clause 10560 "4@10560" "bb464d6487daea6a" [
    express .user .permission .provider [.«经应用小蜜或其他终端联系客服»]
      { required := [.«登录盒马应用终端»] }] (sources := [10460])

-- 复制 · 用户可依下列方式复制个人信息
def paragraph_10609 : Clause :=
  clause 10609 "@10609" "52fd8ba5e4739237" [
    express .user .permission .provider [.«依下列方式复制个人信息»]]

-- 下载 · 登录盒马应用时，用户可在其他设置中下载个人信息
def paragraph_10626 : Clause :=
  clause 10626 "1@10626" "0ef44e4101bf97aa" [
    express .user .permission .provider [.«在其他设置中下载个人信息»]
      { required := [.«登录盒马应用»] }] (sources := [10609])

-- 路径 · 用户可按查阅更正补充路径查询后可行复制
def paragraph_10662 : Clause :=
  clause 10662 "2@10662" "fae2deaadcb3461e" [
    express .user .permission .provider [.«按查阅更正补充路径查询后可行复制»]] (sources := [10609])

-- 删除 · 用户可通过查阅路径删除部分资料、申请注销账户删除全部资料
def paragraph_10708 : Clause :=
  clause 10708 "@10708" "f728a895d627957e" [
    express .user .permission .provider [.«通过查阅路径删除部分资料», .«申请注销账户删除全部资料»]]

-- 请求 · 下列情形允许向客服请求删除
def paragraph_10761 : Clause :=
  clause 10761 "@10761" "a235b1af1d9e5ed7" [] (reason := "下列情形允许向客服请求删除")

-- 违法 · 处理违法时，用户可请求经客服请求删除个人信息
def paragraph_10794 : Clause :=
  clause 10794 "1@10794" "caef760178fbcb9f" [
    express .user .claim .provider [.«经客服请求删除个人信息»] { required := [.«处理违法»] }] (sources := [10761])

-- 同意 · 收集或使用个人信息，排除取得明确同意时，用户可请求经客服请求删除个人信息
def paragraph_10817 : Clause :=
  clause 10817 "2@10817" "86ee20516d62ce83" [
    express .user .claim .provider [.«经客服请求删除个人信息»]
      { required := [.«收集或使用个人信息»],
        excluded := [.«取得明确同意»] }] (sources := [10761])

-- 违约 · 处理严重违约时，用户可请求经客服请求删除个人信息
def paragraph_10847 : Clause :=
  clause 10847 "3@10847" "855a4b34b714ba51" [
    express .user .claim .provider [.«经客服请求删除个人信息»]
      { required := [.«处理严重违约»] }] (sources := [10761])

-- 目的 · 目的已实现或目的无法实现或目的不再必要时，用户可请求经客服请求删除个人信息
def paragraph_10874 : Clause :=
  clause 10874 "4@10874" "1e6d64780b33c99f" [
    express .user .claim .provider [.«经客服请求删除个人信息»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«目的不再必要»] }] (sources := [10761])

-- 终止 · 已停止提供产品服务或保存期限已满时，用户可请求经客服请求删除个人信息
def paragraph_10908 : Clause :=
  clause 10908 "5@10908" "b93e2ecd57546318" [
    express .user .claim .provider [.«经客服请求删除个人信息»]
      { alternatives := [.«已停止提供产品服务», .«保存期限已满»] }] (sources := [10761])

-- 下游 · 决定响应删除请求，排除法规另有规定或下游独立取得授权时，平台尽力尽可能同时通知下游并要求及时删除
def paragraph_10936 : Clause :=
  clause 10936 "5@10936" "fa3022300518fb06" [
    express .provider .effort .user [.«尽可能同时通知下游并要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另有规定», .«下游独立取得授权»] }]

-- 备份 · 已删除相关信息且法律和技术限制时，平台可能备份无法立即删除
def paragraph_11014 : Clause :=
  clause 11014 "5@11014" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«备份无法立即删除»] { required := [.«已删除相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制进一步处理至可清除或匿名化»] { required := [.«已删除相关信息», .«备份暂无法删除»] }]

-- 撤回 · 用户有权改变或撤回授权
def paragraph_11122 : Clause :=
  clause 11122 "@11122" "2b56787fb5713e3b" [
    express .user .power .provider [.«改变或撤回授权»]]

-- 设置 · 用户可在隐私设置系统权限管理操作
def paragraph_11158 : Clause :=
  clause 11158 "1@11158" "7a8b8de90c5ab93e" [
    express .user .permission .provider [.«在隐私设置系统权限管理操作»]] (sources := [11122])

-- 范围 · 无法直接设置时，用户可联系客服修改授权
def paragraph_11197 : Clause :=
  clause 11197 "1@11197" "d9398f29f2a558ae" [
    express .user .permission .provider [.«联系客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«不能响应改变范围请求»]
      { alternatives := [.«基本功能必要信息», .«履行法定义务必要信息»] },
    express .provider .ban .user [.«继续处理相应信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«撤回不影响此前据授权处理»] { required := [.«已撤回授权»] }]

-- 账户 · 平台对应的效果为经淘宝平台账号提供盒马产品服务
def paragraph_11369 : Clause :=
  clause 11369 "@11369" "0b640c25666a0737" [
    express .provider .effect .user [.«经淘宝平台账号提供盒马产品服务»],
    express .user .power .provider [.«通过以下渠道注销账户或服务»]]

-- 应用 · 登录盒马应用时，用户可经其他设置提交盒马服务注销申请
def paragraph_11421 : Clause :=
  clause 11421 "1@11421" "fffa210c45eafb91" [
    express .user .permission .provider [.«经其他设置提交盒马服务注销申请»] { required := [.«登录盒马应用»] },
    express .user .effect .provider [.«申请成功即时生效»]
      { required := [.«应用路径注销申请成功»] }] (sources := [11369])

-- 客服 · 用户可联系客服申请服务注销
def paragraph_11475 : Clause :=
  clause 11475 "2@11475" "067deae4b4013ade" [
    express .user .permission .provider [.«联系客服申请服务注销»],
    express .user .effect .provider [.«申请成功后十五天内生效»]
      { required := [.«客服路径注销申请成功»] }] (sources := [11369])

-- 效果 · 主动注销账号或主动注销盒马服务时，平台应停止提供盒马产品和服务
def paragraph_11511 : Clause :=
  clause 11511 "2@11511" "73236ccc6875708c" [
    express .provider .duty .user [.«停止提供盒马产品和服务»] { alternatives := [.«主动注销账号», .«主动注销盒马服务»] },
    express .provider .duty .user [.«依法删除或匿名化个人信息»]
      { alternatives := [.«主动注销账号», .«主动注销盒马服务»],
        excluded := [.«技术上难以删除»] },
    express .provider .duty .user [.«匿名化或仅保留存储和必要安全处理»]
      { required := [.«技术上难以删除»],
        alternatives := [.«主动注销账号», .«主动注销盒马服务»],
        excluded := [.«法规另有规定»] }]
    (needs := ["适用法律特别规定"])

-- 决策 · 某些业务功能时，平台可能仅以算法等自动作出决定
def paragraph_11651 : Clause :=
  clause 11651 "@11651" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅以算法等自动作出决定»] { required := [.«某些业务功能»] },
    express .user .permission .provider [.«经客服提出问题»] { required := [.«自动决定影响合法权益»] }]

-- 响应 · 用户可客服联系或向保护负责人邮箱投诉
def paragraph_11726 : Clause :=
  clause 11726 "@11726" "271faecead4de2fa" [
    express .user .permission .provider [.«客服联系或向保护负责人邮箱投诉»],
    express .provider .duty .user [.«十五天内答复用户监护人近亲属或有权人请求»] { required := [.«收到个人信息权利请求»] }]

-- 核验 · 收到个人信息权利请求时，平台可能先验证身份含书面要求再处理
def paragraph_11839 : Clause :=
  clause 11839 "@11839" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份含书面要求再处理»] { required := [.«收到个人信息权利请求»] }]

-- 费用 · 请求合理时，平台对应的效果为合理请求原则免费
def paragraph_11920 : Clause :=
  clause 11920 "@11920" "c7cb51c8e0fd16d1" [
    express .provider .effect .user [.«合理请求原则免费»] { required := [.«请求合理»] },
    express .provider .power .user [.«酌收费用»] { required := [.«转移请求多次重复超合理限度»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«与身份不直接相关», .«无理由重复申请», .«技术手段过多», .«危及他人权益», .«不切实际»] }]

-- 期限 · 排除法定强制留存时，平台应限于实现目的所需期限留存
def paragraph_12080 : Clause :=
  clause 12080 "@12080" "7b07b3ce2fe80ded" [
    express .provider .duty .user [.«限于实现目的所需期限留存»] { excluded := [.«法定强制留存»] },
    express .provider .effect .user [.«举例按交易完成起至少三年留存商品服务及交易信息»]
      { required := [.«属所引强制留存范围»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 基准 · 后续五项为期限判断因素，不作为各自独立延续事由
def paragraph_12171 : Clause :=
  clause 12171 "@12171" "0bce36fb13bfe39c" [] (reason := "后续五项为期限判断因素，不作为各自独立延续事由")

-- 交易 · 平台对应的效果为考虑交易完成记录查询投诉
def paragraph_12194 : Clause :=
  clause 12194 "1@12194" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考虑交易完成记录查询投诉»]] (sources := [12171])

-- 质量 · 平台对应的效果为考虑服务安全和质量
def paragraph_12234 : Clause :=
  clause 12234 "2@12234" "6370028cb3a49df8" [
    express .provider .effect .user [.«考虑服务安全和质量»]] (sources := [12171])

-- 同意 · 平台对应的效果为考虑是否同意更长期间
def paragraph_12254 : Clause :=
  clause 12254 "3@12254" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考虑是否同意更长期间»]] (sources := [12171])

-- 时效 · 平台对应的效果为考虑诉讼时效需要
def paragraph_12270 : Clause :=
  clause 12270 "4@12270" "f29da7f315c126dc" [
    express .provider .effect .user [.«考虑诉讼时效需要»]] (sources := [12171])

-- 特别 · 平台对应的效果为考虑特别保留约定和法规
def paragraph_12285 : Clause :=
  clause 12285 "5@12285" "2a73d599dd8138ca" [
    express .provider .effect .user [.«考虑特别保留约定和法规»]] (sources := [12171])

-- 超期 · 超出保留期间时，平台应依法删除或匿名化个人信息
def paragraph_12313 : Clause :=
  clause 12313 "5@12313" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期间»] }]

-- 位置 · 平台对应的效果为境内产生收集原则境内存储
def paragraph_12358 : Clause :=
  clause 12358 "@12358" "8e5538cdfa0d5098" [
    express .provider .effect .user [.«境内产生收集原则境内存储»],
    express .provider .possibility .user [.«将部分信息传到境外»] { required := [.«为政策目的», .«符合法律条件»] },
    express .provider .duty .user [.«告知境外接收方联系目的方式类别及行权程序», .«采取去标识加密评估审计协议等必要措施», .«依法履行评估认证或标准合同备案等义务»]
      { required := [.«跨境传输»] },
    express .provider .duty .user [.«取得单独同意»] { required := [.«跨境传输», .«适用单独同意»] }]

-- 技术 · 平台对应的效果为声明行业安全保护加密及重要系统等保三级以上测评
def paragraph_12669 : Clause :=
  clause 12669 "@12669" "699584f8061c6d21" [
    express .provider .effect .user [.«声明行业安全保护加密及重要系统等保三级以上测评»],
    express .provider .effort .user [.«以访问控制确保仅授权访问»]]

-- 组织 · 平台对应的效果为声明生命周期安全制度专门部门负责人儿童保护专人及培训
def paragraph_12904 : Clause :=
  clause 12904 "@12904" "9a50c69901f841ab" [
    express .provider .effect .user [.«声明生命周期安全制度专门部门负责人儿童保护专人及培训»]]

-- 事件 · 防护遭破坏致未授权访问披露篡毁并损害权益时，平台应及时启动预案并采取合理必要减损措施
def paragraph_13072 : Clause :=
  clause 13072 "@13072" "84ee5019e545067e" [
    express .provider .duty .user [.«及时启动预案并采取合理必要减损措施»] { required := [.«防护遭破坏致未授权访问披露篡毁并损害权益»] },
    express .provider .duty .user [.«依法告知概况影响措施防范及补救», .«按监管要求上报处置»]
      { required := [.«发生个人信息安全事件»] },
    express .provider .duty .user [.«通过合理渠道告知用户及利害关系人»]
      { required := [.«发生个人信息安全事件»],
        excluded := [.«难以逐一告知»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«发生个人信息安全事件», .«难以逐一告知»] }]

-- 交易 · 网上交易时，用户对应的效果为向实际或潜在交易方披露联系方式等
def paragraph_13351 : Clause :=
  clause 13351 "@13351" "2e1b36d1e8e2dff1" [
    express .user .effect .provider [.«向实际或潜在交易方披露联系方式等»] { required := [.«网上交易»] },
    express .user .permission .provider [.«与第三方沟通交流»],
    express .user .advice .provider [.«保护个人信息仅必要提供且警惕其他工具交易»]]

-- 泄露 · 担心账户密码等泄露时，用户被建议立即联络客服
def paragraph_13503 : Clause :=
  clause 13503 "@13503" "0f0c83d78e3f667a" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心账户密码等泄露»] }]

-- 更新 · 平台可能因新服务或流程变化更新政策
def paragraph_13565 : Clause :=
  clause 13565 "@13565" "2daf03edb1d702da" [
    express .provider .possibility .user [.«因新服务或流程变化更新政策»],
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«用户明确同意»] }]

-- 通知 · 重大变更时，平台应公示或弹窗等显著通知、依法依规征得同意
def paragraph_13668 : Clause :=
  clause 13668 "@13668" "dea3f5e5145536a3" [
    express .provider .duty .user [.«公示或弹窗等显著通知», .«依法依规征得同意»] { required := [.«重大变更»] },
    express .user .effect .provider [.«不影响现有业务功能»] { required := [.«不同意隐私政策变更»] }]

-- 重大 · 下列为非穷尽示例
def paragraph_13763 : Clause :=
  clause 13763 "@13763" "184ee70294e63202" [] (reason := "下列为非穷尽示例")

-- 模式 · 目的类型使用等业务模式重大变化时，平台对应的效果为视为重大变更
def paragraph_13781 : Clause :=
  clause 13781 "1@13781" "48e58a27676d918b" [
    express .provider .effect .user [.«视为重大变更»]
      { required := [.«目的类型使用等业务模式重大变化»] }] (sources := [13763])

-- 主体 · 业务调整并购导致主体更换且接收方改变原处理目的方式时，平台对应的效果为视为重大变更
def paragraph_13829 : Clause :=
  clause 13829 "2@13829" "33d1b32e23eedf70" [
    express .provider .effect .user [.«视为重大变更»]
      { required := [.«业务调整并购导致主体更换», .«接收方改变原处理目的方式»] }] (sources := [13763])

-- 对象 · 共享公开披露主要对象变化时，平台对应的效果为视为重大变更
def paragraph_13875 : Clause :=
  clause 13875 "3@13875" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«视为重大变更»]
      { required := [.«共享公开披露主要对象变化»] }] (sources := [13763])

-- 权利 · 权利及行使方式重大变化时，平台对应的效果为视为重大变更
def paragraph_13899 : Clause :=
  clause 13899 "4@13899" "43ae61ca91521569" [
    express .provider .effect .user [.«视为重大变更»]
      { required := [.«权利及行使方式重大变化»] }] (sources := [13763])

-- 影响 · 评估报告显示重大权益影响时，平台对应的效果为视为重大变更
def paragraph_13923 : Clause :=
  clause 13923 "5@13923" "7605f90faf3433a6" [
    express .provider .effect .user [.«视为重大变更»]
      { required := [.«评估报告显示重大权益影响»] }] (sources := [13763])

-- 历史 · 平台应专页存档旧版本
def paragraph_13956 : Clause :=
  clause 13956 "5@13956" "c8e51561ad88b08b" [
    express .provider .duty .user [.«专页存档旧版本»],
    express .user .permission .provider [.«登录应用规则中心查阅»]]

-- 能力 · 平台对应的效果为电子商务中推定有相应民事行为能力
def paragraph_14019 : Clause :=
  clause 14019 "@14019" "9aaf7b86bbe07db3" [
    express .provider .effect .user [.«电子商务中推定有相应民事行为能力»],
    express .minor .duty .provider [.«请监护人阅读且征同意后使用或提供信息»]]

-- 儿童 · 未满十四岁时，未成年人应与监护人先读儿童规则并在其同意指导下使用
def paragraph_14113 : Clause :=
  clause 14113 "@14113" "6b4583eaa26a3aa9" [
    express .minor .duty .provider [.«与监护人先读儿童规则并在其同意指导下使用»] { required := [.«未满十四岁»] },
    express .provider .duty .user [.«通知监护人并要求其同意儿童规则»]
      { required := [.«已识别儿童用户»] }]
    (needs := ["盒马儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注儿童是否先获授权
def paragraph_14301 : Clause :=
  clause 14301 "@14301" "c2f3f89819c5cc4b" [
    express .guardian .advice .provider [.«关注儿童是否先获授权»],
    express .guardian .advice .provider [.«联系个人信息保护负责人»] { required := [.«有儿童信息疑问»] }]

-- 联系 · 收到相关请求时，平台应十五天内回复
def paragraph_14383 : Clause :=
  clause 14383 "@14383" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内回复»] { required := [.«收到相关请求»] }]

-- 咨询 · 用户可经盒马客服咨询反馈政策
def paragraph_14414 : Clause :=
  clause 14414 "1@14414" "c6ac5c82513b83aa" [
    express .user .permission .provider [.«经盒马客服咨询反馈政策»]]

-- 负责人 · 用户可使用所列邮箱联系保护负责人
def paragraph_14451 : Clause :=
  clause 14451 "2@14451" "7a608258e2bd1e88" [
    express .user .permission .provider [.«使用所列邮箱联系保护负责人»],
    express .provider .possibility .user [.«不回复»] { required := [.«与政策及个人信息权利无关»] }]

-- 救济 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_14573 : Clause :=
  clause 14573 "2@14573" "2f7496df7307b223" [
    express .user .permission .authority [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意回复»] }]

-- 终端 · 盒马含实体店及线上应用，后者可合称应用终端
def paragraph_14653 : Clause :=
  clause 14653 "@14653" "3c0b23ba5a047e7b" [] (reason := "盒马含实体店及线上应用，后者可合称应用终端")

-- 主体 · 平台对应的效果为上海盒礼网络技术服务有限公司提供软件技术服务
def paragraph_14764 : Clause :=
  clause 14764 "@14764" "adb80159775d0a3e" [
    express .provider .effect .user [.«上海盒礼网络技术服务有限公司提供软件技术服务»]]

-- 关联 · 按集团最新年报披露识别关联公司
def paragraph_14856 : Clause :=
  clause 14856 "@14856" "ba01a8ffd7606d5f" [] (needs := ["阿里巴巴集团控股有限公司最新年报"]) (reason := "按集团最新年报披露识别关联公司")

-- 支付宝 · 第三方对应的效果为支付宝中国网络技术有限公司提供支付宝服务
def paragraph_14930 : Clause :=
  clause 14930 "@14930" "9fcbcaf16b63ebb3" [
    express .external .effect .user [.«支付宝中国网络技术有限公司提供支付宝服务»]]

-- 个人信息 · 识别或可识别自然人的相关记录，排除匿名化信息
def paragraph_14964 : Clause :=
  clause 14964 "@14964" "316feae7420ef07a" [] (reason := "识别或可识别自然人的相关记录，排除匿名化信息")

-- 敏感 · 列生物识别医疗金融位置等风险类别及未满十四岁信息
def paragraph_15016 : Clause :=
  clause 15016 "@15016" "32c917a63b6e84ba" [] (reason := "列生物识别医疗金融位置等风险类别及未满十四岁信息")

-- 儿童 · 年龄界定为未满十四周岁
def paragraph_15129 : Clause :=
  clause 15129 "@15129" "7b959f786b5a8b76" [] (reason := "年龄界定为未满十四周岁")

-- 设备 · 定义含标识符、应用进程、硬件系统网络环境及通信信息
def paragraph_15146 : Clause :=
  clause 15146 "@15146" "faa2dc83a58e4c49" [] (reason := "定义含标识符、应用进程、硬件系统网络环境及通信信息")

-- 日志 · 含浏览查询交易售后分享发布、设备网络语言及时间记录
def paragraph_15346 : Clause :=
  clause 15346 "@15346" "e18ae494b200e3ca" [] (reason := "含浏览查询交易售后分享发布、设备网络语言及时间记录")

-- 去标识化 · 不借助额外资料无法识别特定个人
def paragraph_15436 : Clause :=
  clause 15436 "@15436" "8f19dcfddcc98b50" [] (reason := "不借助额外资料无法识别特定个人")

-- 匿名化 · 不能识别且不能复原
def paragraph_15479 : Clause :=
  clause 15479 "@15479" "26da07f0cdf4a49f" [] (reason := "不能识别且不能复原")

def agreement : Agreement where
  version := "alibaba-hema-basicprivacy-cn-fbc8b47f25c7f3b0"
  operator := "上海盒礼网络技术服务有限公司"
  clauses := [
    paragraph_59, paragraph_288, paragraph_438, paragraph_624,
    paragraph_872, paragraph_1002, paragraph_1079, paragraph_1197,
    paragraph_1445, paragraph_1516, paragraph_1711, paragraph_1884,
    paragraph_1916, paragraph_2006, paragraph_2059, paragraph_2500,
    paragraph_2624, paragraph_2647, paragraph_2701, paragraph_2848,
    paragraph_2926, paragraph_3105, paragraph_3162, paragraph_3446,
    paragraph_3561, paragraph_3618, paragraph_3684, paragraph_3722,
    paragraph_3889, paragraph_3954, paragraph_4101, paragraph_4175,
    paragraph_4306, paragraph_4502, paragraph_4545, paragraph_4656,
    paragraph_4786, paragraph_5042, paragraph_5129, paragraph_5314,
    paragraph_5465, paragraph_5561, paragraph_6133, paragraph_6457,
    paragraph_6667, paragraph_6843, paragraph_6884, paragraph_7124,
    paragraph_7289, paragraph_7342, paragraph_7399, paragraph_7543,
    paragraph_7562, paragraph_7614, paragraph_7664, paragraph_7752,
    paragraph_7783, paragraph_7837, paragraph_8021, paragraph_8124,
    paragraph_8345, paragraph_8438, paragraph_8556, paragraph_8641,
    paragraph_8745, paragraph_8824, paragraph_8933, paragraph_9085,
    paragraph_9190, paragraph_9270, paragraph_9354, paragraph_9528,
    paragraph_9554, paragraph_9701, paragraph_9724, paragraph_9763,
    paragraph_9866, paragraph_9984, paragraph_10040, paragraph_10151,
    paragraph_10236, paragraph_10278, paragraph_10315, paragraph_10383,
    paragraph_10405, paragraph_10460, paragraph_10483, paragraph_10510,
    paragraph_10536, paragraph_10560, paragraph_10609, paragraph_10626,
    paragraph_10662, paragraph_10708, paragraph_10761, paragraph_10794,
    paragraph_10817, paragraph_10847, paragraph_10874, paragraph_10908,
    paragraph_10936, paragraph_11014, paragraph_11122, paragraph_11158,
    paragraph_11197, paragraph_11369, paragraph_11421, paragraph_11475,
    paragraph_11511, paragraph_11651, paragraph_11726, paragraph_11839,
    paragraph_11920, paragraph_12080, paragraph_12171, paragraph_12194,
    paragraph_12234, paragraph_12254, paragraph_12270, paragraph_12285,
    paragraph_12313, paragraph_12358, paragraph_12669, paragraph_12904,
    paragraph_13072, paragraph_13351, paragraph_13503, paragraph_13565,
    paragraph_13668, paragraph_13763, paragraph_13781, paragraph_13829,
    paragraph_13875, paragraph_13899, paragraph_13923, paragraph_13956,
    paragraph_14019, paragraph_14113, paragraph_14301, paragraph_14383,
    paragraph_14414, paragraph_14451, paragraph_14573, paragraph_14653,
    paragraph_14764, paragraph_14856, paragraph_14930, paragraph_14964,
    paragraph_15016, paragraph_15129, paragraph_15146, paragraph_15346,
    paragraph_15436, paragraph_15479]

end Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f
