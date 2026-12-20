import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795

open Lean4Terms.Agreements

-- 目的 · 平台应依法采取安全保护措施
def paragraph_75 : Clause :=
  clause 75 "@75" "c38c60a0eb276410" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解并同意重点条款等
def paragraph_278 : Clause :=
  clause 278 "@278" "1080b1424ab0455d" [
    express .user .duty .provider [.«先细读理解并同意重点条款等»],
    express .provider .effort .user [.«通俗解释术语»],
    express .provider .duty .user [.«即时告知等说明功能收集范围目的和授权管理»],
    express .parties .effect .provider [.«即时告知并入同效»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 基本 · 用户对应的效果为同意只及搜索浏览文件扫描等主要功能所需信息
def paragraph_639 : Clause :=
  clause 639 "@639" "05857fbe8b5bef16" [
    express .user .effect .provider [.«同意只及搜索浏览文件扫描等主要功能所需信息»],
    express .provider .duty .user [.«单独征同意»] { required := [.«使用小游戏等扩展功能收集信息»] },
    express .provider .ban .user [.«对应功能信息收集使用»] { required := [.«所在版本渠道无该功能»] }]

-- 必要 · 开启或使用相应功能时，用户应授权收集使用必要信息
def paragraph_882 : Clause :=
  clause 882 "@882" "389168adc8c3a1d1" [
    express .user .duty .provider [.«授权收集使用必要信息»] { required := [.«开启或使用相应功能»] },
    express .user .permission .provider [.«拒供且不影响功能»] { excluded := [.«功能服务必要», .«法规必需»] }]

-- 登录 · 创建夸克账号时，用户应提供手机号昵称
def paragraph_994 : Clause :=
  clause 994 "@994" "c29727281a825d90" [
    express .user .duty .provider [.«提供手机号昵称»] { required := [.«创建夸克账号»] },
    express .user .permission .provider [.«以列明第三方账号登录»],
    express .provider .effect .user [.«按授权页收集昵称头像等»] { required := [.«第三方账号登录»] },
    express .user .permission .provider [.«完善头像昵称及绑定手机淘宝支付宝便于找回»]]

-- 同步 · 已登录时，用户可跨设备云同步书签书架导航密码箱网盘壁纸等并设置类型
def paragraph_1206 : Clause :=
  clause 1206 "@1206" "3cf28299ee7adb0e" [
    express .user .permission .provider [.«跨设备云同步书签书架导航密码箱网盘壁纸等并设置类型»] { required := [.«已登录»] }]

-- 核实 · 发布评论或发布笔记或分享网盘文件时，平台对应的效果为收集手机号核验
def paragraph_1300 : Clause :=
  clause 1300 "@1300" "a5f16e77d6d4977f" [
    express .provider .effect .user [.«收集手机号核验»] { alternatives := [.«发布评论», .«发布笔记», .«分享网盘文件»] },
    express .user .permission .provider [.«拒绝提供手机号»],
    express .user .effect .provider [.«不能使用对应功能但其他功能不受影响»] { required := [.«拒供核验所需手机号»] }]

-- 搜索 · 使用夸克搜索时，平台对应的效果为收集文本提示词上传文件语音供AI搜索
def paragraph_1449 : Clause :=
  clause 1449 "@1449" "bd956c546a8ea1ad" [
    express .provider .effect .user [.«收集文本提示词上传文件语音供AI搜索»] { required := [.«使用夸克搜索»] },
    express .provider .effect .user [.«请求相机存储或媒体影音及麦克风权限»] { alternatives := [.«拍照搜索», .«语音搜索»] }]

-- 浏览 · 使用网页浏览时，平台对应的效果为记录网页访问搜索历史及应用使用缓存等并部分暂存本地展示
def paragraph_1608 : Clause :=
  clause 1608 "@1608" "07a64bd85147ea85" [
    express .provider .effect .user [.«记录网页访问搜索历史及应用使用缓存等并部分暂存本地展示»] { required := [.«使用网页浏览»] },
    express .user .permission .provider [.«经搜索历史提示删除»]]

-- 无痕 · 用户可按提示开启无痕浏览
def paragraph_1738 : Clause :=
  clause 1738 "@1738" "811411cb7fccd63d" [
    express .user .permission .provider [.«按提示开启无痕浏览»],
    express .provider .ban .user [.«本地记录展示搜索浏览历史及Cookie»] { required := [.«使用无痕模式»] },
    express .provider .possibility .user [.«仍收设备信息及服务日志»] { required := [.«使用无痕模式»] }]

-- 运营 · 搜索或网页浏览时，平台对应的效果为自动收集设备及日志用于识别适配展示与运营
def paragraph_1891 : Clause :=
  clause 1891 "@1891" "51b6bdb0e69fa1f8" [
    express .provider .effect .user [.«自动收集设备及日志用于识别适配展示与运营»] { alternatives := [.«搜索», .«网页浏览»] }]

-- 书签 · 使用书签功能时，平台对应的效果为调用剪贴板本地识别链接
def paragraph_2017 : Clause :=
  clause 2017 "@2017" "418f345b347f4444" [
    express .provider .effect .user [.«调用剪贴板本地识别链接»] { required := [.«使用书签功能»] },
    express .provider .ban .user [.«上传剪贴板其他内容»] { required := [.«使用书签功能»], excluded := [.«用户授权»] }]

-- 生成 · 使用生成合成功能时，用户应按页输入上传图文音视频文档等
def paragraph_2117 : Clause :=
  clause 2117 "@2117" "9015c227a4fcb4e0" [
    express .user .duty .provider [.«按页输入上传图文音视频文档等»] { required := [.«使用生成合成功能»] },
    express .provider .effect .user [.«留必要生成记录并在客户端展示»] { required := [.«使用生成合成功能»] },
    express .user .permission .provider [.«手动删除生成记录»]] (needs := ["智能信息处理规则@AKS"])

-- 推荐 · 平台对应的效果为用设备日志及授权信息预测人群偏好推荐广告等
def paragraph_2313 : Clause :=
  clause 2313 "@2313" "ac298aaaf6033c52" [
    express .provider .effect .user [.«用设备日志及授权信息预测人群偏好推荐广告等»],
    express .provider .ban .user [.«分享浏览记录予第三方广告平台跨平台推荐»] { excluded := [.«用户同意»] }]

-- 路径 · 用户可管理个性化推荐
def paragraph_2529 : Clause :=
  clause 2529 "@2529" "37e426b43b938d20" [
    express .user .permission .provider [.«管理个性化推荐»]]

-- 广告 · 用户可隐私设置管理个性化广告
def paragraph_2549 : Clause :=
  clause 2549 "3(1)" "40df6dcafe579479" [
    express .user .permission .provider [.«隐私设置管理个性化广告»]] (sources := [2529])

-- 内容 · 用户可隐私设置管理个性化内容
def paragraph_2607 : Clause :=
  clause 2607 "3(2)" "c93c585ae81e03c3" [
    express .user .permission .provider [.«隐私设置管理个性化内容»]] (sources := [2529])

-- 标识 · 安卓设备时，用户可系统管理OAID
def paragraph_2665 : Clause :=
  clause 2665 "3(3)" "7397e51b87f71d82" [
    express .user .permission .provider [.«系统管理OAID»] { required := [.«安卓设备»] }] (sources := [2529])

-- 扫描 · 使用扫描工具时，平台对应的效果为请求相机和安卓十二及以下存储权限
def paragraph_2717 : Clause :=
  clause 2717 "@2717" "45b2549462a9cac9" [
    express .provider .effect .user [.«请求相机和安卓十二及以下存储权限»] { required := [.«使用扫描工具»] },
    express .provider .possibility .user [.«文件图片按提示存云文档»]
      { required := [.«使用扫描工具»],
        excluded := [.«开启离线扫描»] },
    express .provider .duty .user [.«加密传输且不作未授权用途»] { required := [.«扫描文件图片传输»] },
    express .provider .effect .user [.«仅在本地处理»] { required := [.«开启离线扫描»] },
    express .provider .ban .user [.«上传扫描文件图片至云文档»] { required := [.«开启离线扫描»] }]

-- 本地 · 使用本地文件管理时，平台对应的效果为请求安卓十二及以下存储或媒体影音读取权限
def paragraph_2897 : Clause :=
  clause 2897 "@2897" "09edbcb616b6b6fa" [
    express .provider .effect .user [.«请求安卓十二及以下存储或媒体影音读取权限»] { required := [.«使用本地文件管理»] },
    express .provider .effect .user [.«合理频率自动访问媒体图片影音仅作本地预加载»]
      { required := [.«授权», .«重新打开夸克», .«使用本地文件管理»] }]

-- 护眼 · iOS网盘播放器且启用护眼模式时，平台对应的效果为请求相机权限并由前置摄像头和ARKit取面部眼位计算距离提醒
def paragraph_3080 : Clause :=
  clause 3080 "@3080" "47b56c5f4f1fd9bc" [
    express .provider .effect .user [.«请求相机权限并由前置摄像头和ARKit取面部眼位计算距离提醒»]
      { required := [.«iOS网盘播放器», .«启用护眼模式»] },
    express .provider .ban .user [.«上传面部信息到服务器», .«用于人脸识别身份核验等无关用途»]
      { required := [.«iOS网盘播放器», .«启用护眼模式»] },
    express .user .permission .provider [.«关闭护眼停止处理不影响播放»]] (needs := ["夸克网盘隐私政策@AKJP"])

-- 客服 · 联系客服时，平台可能核验必要身份资料并保存沟通记录账号订单证明联系方式等
def paragraph_3437 : Clause :=
  clause 3437 "@3437" "a4cca631ecf83acf" [
    express .provider .possibility .user [.«核验必要身份资料并保存沟通记录账号订单证明联系方式等»] { required := [.«联系客服»] }]

-- 智能 · 平台对应的效果为深度学习问答语音并将沟通资料去标识
def paragraph_3594 : Clause :=
  clause 3594 "@3594" "24d8321ff80a724a" [
    express .provider .effect .user [.«深度学习问答语音并将沟通资料去标识»],
    express .provider .effect .user [.«用沟通资料训练智能客服»] { required := [.«已去标识化», .«无法识别身份»] }]

-- 通知 · 平台可能用主动提供联系渠道发送多类通知、弹窗推送商业等信息
def paragraph_3714 : Clause :=
  clause 3714 "@3714" "c28098cda35d3602" [
    express .provider .possibility .user [.«用主动提供联系渠道发送多类通知», .«弹窗推送商业等信息»]]

-- 消息 · 平台对应的效果为客户端推送通知
def paragraph_3848 : Clause :=
  clause 3848 "@3848" "97289f1a993358ce" [
    express .provider .effect .user [.«客户端推送通知»],
    express .user .permission .provider [.«设备或应用设置通知»]]

-- 剪贴 · 分享文件或接收分享或参加活动时，平台对应的效果为读取剪贴板判断口令分享码链接
def paragraph_3957 : Clause :=
  clause 3957 "@3957" "c5e69eb0d2fcf9e3" [
    express .provider .effect .user [.«读取剪贴板判断口令分享码链接»]
      { alternatives := [.«分享文件», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出夸克相关指令»] },
    express .provider .ban .user [.«收集全部剪贴板»]]

-- 风险 · 平台对应的效果为采集设备网络不含无线MAC及运营商广播组件信息
def paragraph_4106 : Clause :=
  clause 4106 "@4106" "3ff2410791385885" [
    express .provider .effect .user [.«采集设备网络不含无线MAC及运营商广播组件信息»],
    express .provider .possibility .user [.«结合账户交易日志和合法共享资料风控核验»],
    express .provider .duty .user [.«依法采取必要记录审计分析处置措施»]]

-- 权限 · 平台可能通过系统权限收集基本功能信息
def paragraph_4541 : Clause :=
  clause 4541 "@4541" "24a69a958b0e0398" [
    express .provider .possibility .user [.«通过系统权限收集基本功能信息»],
    express .user .effect .provider [.«其他功能不受影响»] { required := [.«拒开权限»] },
    express .user .permission .provider [.«设备与隐私设置按项管理权限»],
    express .provider .ban .user [.«继续依该权限收集使用»] { required := [.«关闭权限»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«关闭权限»] }]

-- 清单 · 用户可查应用权限说明
def paragraph_4725 : Clause :=
  clause 4725 "@4725" "2a4e7c37e7278cb9" [
    express .user .permission .provider [.«查应用权限说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_4765 : Clause :=
  clause 4765 "@4765" "a4e8adaa5b1086c8" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 他人 · 提供其他用户个人信息时，用户应事先获得合法授权
def paragraph_5025 : Clause :=
  clause 5025 "1" "9e6d41322f505cbc" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供其他用户个人信息»] }]

-- 新用 · 改作政策未列用途或改变收集特定目的时，平台应事先获同意
def paragraph_5078 : Clause :=
  clause 5078 "2" "a9dc57cadd15fecb" [
    express .provider .duty .user [.«事先获同意»] { alternatives := [.«改作政策未列用途», .«改变收集特定目的»] }]

-- 模型 · 安全加密且严格去标识化且无法重新识别特定个人时，平台可能部分输入使用等信息用于机器学习训练分析改进模型体验辅助决策
def paragraph_5135 : Clause :=
  clause 5135 "3" "8ab942a80a76dbe6" [
    express .provider .possibility .user [.«部分输入使用等信息用于机器学习训练分析改进模型体验辅助决策»]
      { required := [.«安全加密», .«严格去标识化», .«无法重新识别特定个人»] },
    express .user .permission .provider [.«查看算法原理与数据处理»],
    express .user .permission .provider [.«依第八条联系要求撤回训练优化»]
      { required := [.«不愿数据用于训练优化»] }]
    (needs := ["算法原理及数据处理情况说明", "第八条"])

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_5398 : Clause :=
  clause 5398 "@5398" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_5417 : Clause :=
  clause 5417 "1)" "04c38e0357c63829" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [5398])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_5469 : Clause :=
  clause 5469 "2)" "032cec4dfd1355d4" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [5398])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_5520 : Clause :=
  clause 5520 "3)" "d80adf539a5f4c98" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [5398])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_5618 : Clause :=
  clause 5618 "@5618" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_5672 : Clause :=
  clause 5672 "@5672" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_5852 : Clause :=
  clause 5852 "@5852" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 广告 · 采用行业通用安全技术时，平台对应的效果为委托投放覆盖效果数据处理
def paragraph_5947 : Clause :=
  clause 5947 "@5947" "250537161522c1c7" [
    express .provider .effect .user [.«委托投放覆盖效果数据处理»] { required := [.«采用行业通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告合作»] }]

-- 安全 · 保障用户安全时，第三方可能使用必要设备账号日志
def paragraph_6024 : Clause :=
  clause 6024 "2).A" "fa00f4f6dc9a14cd" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障用户安全»] }]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_6096 : Clause :=
  clause 6096 "2).B" "7a85b6d160740179" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 支付 · 购买服务时，用户可选择支付宝微信或苹果支付
def paragraph_6170 : Clause :=
  clause 6170 "@6170" "9042f8d1d07d6674" [
    express .user .permission .provider [.«选择支付宝微信或苹果支付»] { required := [.«购买服务»] },
    express .provider .effect .user [.«共享交易单号金额予支付机构»] { required := [.«确认支付指令»] },
    express .provider .possibility .user [.«向苹果提供必要使用记录协助评估»] { required := [.«处理退款请求»] }]

-- 支持 · 平台可能委托其他基础设施分析客服等支持方
def paragraph_6356 : Clause :=
  clause 6356 "@6356" "1585d55a27671b17" [
    express .provider .possibility .user [.«委托其他基础设施分析客服等支持方»]]

-- 接入 · 平台对应的效果为嵌入SDK等
def paragraph_6431 : Clause :=
  clause 6431 "@6431" "60569fc4c1a42cc2" [
    express .provider .effect .user [.«嵌入SDK等»],
    express .provider .duty .user [.«安全检测接口和SDK并约定严格保护»] { required := [.«接入授权合作程序»] }]

-- 详情 · 用户可查接入SDK详情
def paragraph_6589 : Clause :=
  clause 6589 "@6589" "135cfccf0295419c" [
    express .user .permission .provider [.«查接入SDK详情»]] (needs := ["SDK详情"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_6613 : Clause :=
  clause 6613 "@6613" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_6725 : Clause :=
  clause 6725 "@6725" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_6748 : Clause :=
  clause 6748 "1@6748" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [6725])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_6787 : Clause :=
  clause 6787 "2@6787" "a9e0250644029571" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [6725])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_6890 : Clause :=
  clause 6890 "@6890" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_7008 : Clause :=
  clause 7008 "@7008" "38ed4577fd488d5f" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_7063 : Clause :=
  clause 7063 "1@7063" "6b628d37a2a69c37" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«按选择向合作支付方共享订单交易必要信息»]
      { required := [.«通过夸克购买服务»] }] (sources := [7008])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_7135 : Clause :=
  clause 7135 "2@7135" "7f972848817e1004" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [7008])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_7220 : Clause :=
  clause 7220 "3@7220" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [7008])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_7262 : Clause :=
  clause 7262 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [7008])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_7299 : Clause :=
  clause 7299 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [7008])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_7367 : Clause :=
  clause 7367 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [7008])

-- 权利 · 用户可查管信息
def paragraph_7389 : Clause :=
  clause 7389 "@7389" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_7444 : Clause :=
  clause 7444 "@7444" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 编辑 · 已登录时，用户可修改头像昵称和绑定手机第三方账号
def paragraph_7467 : Clause :=
  clause 7467 "1@7467" "8735617124c10d3d" [
    express .user .permission .provider [.«修改头像昵称和绑定手机第三方账号»]
      { required := [.«已登录»] }] (sources := [7444])

-- 云端 · 已登录时，用户可查云同步书签书架导航壁纸等
def paragraph_7511 : Clause :=
  clause 7511 "2@7511" "0c1748fd3c1f9ed7" [
    express .user .permission .provider [.«查云同步书签书架导航壁纸等»]
      { required := [.«已登录»] }] (sources := [7444])

-- 客服 · 已登录时，用户可通过我的联系客服
def paragraph_7557 : Clause :=
  clause 7557 "3@7557" "68e26beacf9cdb7b" [
    express .user .permission .provider [.«通过我的联系客服»] { required := [.«已登录»] }] (sources := [7444])

-- 复制 · 用户可复制个人信息
def paragraph_7590 : Clause :=
  clause 7590 "@7590" "52fd8ba5e4739237" [
    express .user .permission .provider [.«复制个人信息»]]

-- 下载 · 用户可隐私设置请求下载个人信息
def paragraph_7607 : Clause :=
  clause 7607 "1@7607" "498b6ec8f6b7a154" [
    express .user .permission .provider [.«隐私设置请求下载个人信息»]] (sources := [7590])

-- 其他 · 用户可按查改路径查询复制
def paragraph_7645 : Clause :=
  clause 7645 "2@7645" "7b365028ffadbad0" [
    express .user .permission .provider [.«按查改路径查询复制»]] (sources := [7590, 7444])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_7690 : Clause :=
  clause 7690 "@7690" "fcd0c981c36f233d" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [7444])

-- 申请 · 具备下列请求事由时，用户可客服请求删除
def paragraph_7739 : Clause :=
  clause 7739 "@7739" "a235b1af1d9e5ed7" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«具备下列请求事由»] }]

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_7772 : Clause :=
  clause 7772 "1@7772" "caef760178fbcb9f" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [7739])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_7795 : Clause :=
  clause 7795 "2@7795" "86ee20516d62ce83" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [7739])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_7825 : Clause :=
  clause 7825 "3@7825" "855a4b34b714ba51" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [7739])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_7852 : Clause :=
  clause 7852 "4@7852" "1e6d64780b33c99f" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [7739])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_7886 : Clause :=
  clause 7886 "5@7886" "35985d9700ac5ce5" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [7739])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_7915 : Clause :=
  clause 7915 "5@7915" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_7993 : Clause :=
  clause 7993 "5@7993" "3080e80caa405bb7" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围
def paragraph_8098 : Clause :=
  clause 8098 "@8098" "7d930ac2c42c153c" [
    express .user .permission .provider [.«改变或撤回授权范围»]]

-- 绑定 · 用户可管理手机号支付宝淘宝等账号绑定
def paragraph_8131 : Clause :=
  clause 8131 "1@8131" "734e254ef2df8c04" [
    express .user .permission .provider [.«管理手机号支付宝淘宝等账号绑定»]] (sources := [8098])

-- 系统 · 用户可隐私设置按项管理权限
def paragraph_8175 : Clause :=
  clause 8175 "2@8175" "f06987d55312aeed" [
    express .user .permission .provider [.«隐私设置按项管理权限»]] (sources := [8098])

-- 位置 · 用户可按场景管理位置权限
def paragraph_8227 : Clause :=
  clause 8227 "3@8227" "2dae9f1a7a344f5a" [
    express .user .permission .provider [.«按场景管理位置权限»]] (sources := [8098])

-- 网盘 · 用户可修改手机自动备份文件类型
def paragraph_8280 : Clause :=
  clause 8280 "4@8280" "66e6c034c303d7d8" [
    express .user .permission .provider [.«修改手机自动备份文件类型»]] (sources := [8098])

-- 隐私 · 用户可设置网盘最近记录是否显示
def paragraph_8319 : Clause :=
  clause 8319 "5@8319" "2ab9bf34304ca33f" [
    express .user .permission .provider [.«设置网盘最近记录是否显示»]] (sources := [8098])

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_8372 : Clause :=
  clause 8372 "5@8372" "9f366660597d1c36" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [8098])

-- 注销 · 用户可申请注销账号
def paragraph_8546 : Clause :=
  clause 8546 "@8546" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 注销 · 用户可账号安全内注销申诉入口在线申请注销
def paragraph_8565 : Clause :=
  clause 8565 "1@8565" "6b628369b7a66efd" [
    express .user .permission .provider [.«账号安全内注销申诉入口在线申请注销»]] (sources := [8546])

-- 客服 · 无法自助注销时，用户可联系客服申请注销
def paragraph_8635 : Clause :=
  clause 8635 "2@8635" "2ab225b8c15396c0" [
    express .user .permission .provider [.«联系客服申请注销»] { required := [.«无法自助注销»] },
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»] { required := [.«主动注销完成»] },
    express .provider .duty .user [.«匿名化或仅存储保护»]
      { required := [.«主动注销完成», .«技术难以删除»],
        excluded := [.«法规另定»] }] (sources := [8546])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_8811 : Clause :=
  clause 8811 "@8811" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_8886 : Clause :=
  clause 8886 "@8886" "45ed2a2c5566ee77" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«及时响应并十五天内回复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_9004 : Clause :=
  clause 9004 "@9004" "482042af36b1c3c2" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_9084 : Clause :=
  clause 9084 "@9084" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次重复超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 期限 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_9242 : Clause :=
  clause 9242 "@9242" "b0f346c22aa9b848" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] }]

-- 交易 · 平台对应的效果为考量完成功能服务和留档查询投诉所需
def paragraph_9307 : Clause :=
  clause 9307 "1@9307" "5fc568312f9aa8d2" [
    express .provider .effect .user [.«考量完成功能服务和留档查询投诉所需»]] (sources := [9242])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_9350 : Clause :=
  clause 9350 "2@9350" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [9242])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_9370 : Clause :=
  clause 9370 "3@9370" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [9242])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_9386 : Clause :=
  clause 9386 "4@9386" "781f44f14832dd59" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [9242])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_9414 : Clause :=
  clause 9414 "4@9414" "f818a7e07492a920" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_9458 : Clause :=
  clause 9458 "@9458" "682280676bc60a1b" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同», .«遵循法定义务»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级测评
def paragraph_9570 : Clause :=
  clause 9570 "@9570" "aea5e5ec2bea0621" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已建全周期体系与专门机构负责人及培训
def paragraph_9772 : Clause :=
  clause 9772 "@9772" "e1ba751716b854a4" [
    express .provider .effect .user [.«说明已建全周期体系与专门机构负责人及培训»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_9927 : Clause :=
  clause 9927 "@9927" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 保护 · 浏览交易第三方网站等时，用户对应的效果为可能向第三方披露个人信息
def paragraph_10199 : Clause :=
  clause 10199 "@10199" "3649a59865c5c45b" [
    express .user .effect .provider [.«可能向第三方披露个人信息»] { required := [.«浏览交易第三方网站等»] },
    express .user .permission .provider [.«与第三方交流»],
    express .user .advice .provider [.«保护信息仅必要提供并慎用交易工具»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联络客服
def paragraph_10366 : Clause :=
  clause 10366 "@10366" "7d3309b51974a159" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心信息泄露»] },
    express .user .permission .provider [.«自助解换绑召回密码申诉投诉举报»]]

-- 修订 · 新服务及流程变化时，平台可能更新政策并适当提醒
def paragraph_10496 : Clause :=
  clause 10496 "@10496" "732f7b11446c518a" [
    express .provider .possibility .user [.«更新政策并适当提醒»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应再次显著通知并依法征同意
def paragraph_10639 : Clause :=
  clause 10639 "@10639" "17756176dd2cb1ef" [
    express .provider .duty .user [.«再次显著通知并依法征同意»] { required := [.«重大变更»] }]

-- 列举 · 所述重大变更包括下列情形
def paragraph_10715 : Clause :=
  clause 10715 "@10715" "dd80d992391a6ee5" [] (reason := "所述重大变更包括下列情形")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_10729 : Clause :=
  clause 10729 "1@10729" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [10715])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_10777 : Clause :=
  clause 10777 "2@10777" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [10715])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_10823 : Clause :=
  clause 10823 "3@10823" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [10715])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_10847 : Clause :=
  clause 10847 "4@10847" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [10715])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_10871 : Clause :=
  clause 10871 "5@10871" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [10715])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_10901 : Clause :=
  clause 10901 "6@10901" "464d079b69db2aa9" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [10715])

-- 年龄 · 用户可免注册登录使用夸克
def paragraph_10943 : Clause :=
  clause 10943 "@10943" "4a1360104136b163" [
    express .user .permission .provider [.«免注册登录使用夸克»],
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»],
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["夸克儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注授权情况有疑问联系保护专职部门
def paragraph_11182 : Clause :=
  clause 11182 "@11182" "c449f9707895b7dc" [
    express .guardian .advice .provider [.«关注授权情况有疑问联系保护专职部门»]]

-- 联系 · 通过所列途径提出相关请求时，平台应及时响应且十五天内回复
def paragraph_11265 : Clause :=
  clause 11265 "@11265" "126ba38a23d45f02" [
    express .provider .duty .user [.«及时响应且十五天内回复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_11303 : Clause :=
  clause 11303 "1@11303" "34cd67f8269cd202" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [11265])

-- 邮件 · 用户可联系保护负责人
def paragraph_11342 : Clause :=
  clause 11342 "2@11342" "ebe23ec82ea6304e" [
    express .user .permission .provider [.«联系保护负责人»],
    express .user .duty .provider [.«注明与夸克有关并说明具体事实»] { required := [.«联系保护负责人»] },
    express .provider .effect .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] }] (sources := [11265])

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_11502 : Clause :=
  clause 11502 "2@11502" "2f7496df7307b223" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { required := [.«不满意回复»] }] (sources := [11265])

-- 产品 · 包括网站应用小程序
def paragraph_11582 : Clause :=
  clause 11582 "@11582" "f599576f5b1fbd59" [] (reason := "包括网站应用小程序")

-- 提供者 · 广州市动悦信息技术有限公司
def paragraph_11632 : Clause :=
  clause 11632 "@11632" "fe84f0e553ca1c69" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 以阿里巴巴集团控股有限公司最新上市年报披露为准
def paragraph_11656 : Clause :=
  clause 11656 "@11656" "1b6b4b2a9474fd3e" [] (reason := "以阿里巴巴集团控股有限公司最新上市年报披露为准")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_11730 : Clause :=
  clause 11730 "@11730" "a320eff9a647cc7a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_11782 : Clause :=
  clause 11782 "@11782" "5623ad95c633e347" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_11896 : Clause :=
  clause 11896 "@11896" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含标识符软硬件应用网络设备传感器运营商和广播组件等按版本实际
def paragraph_11913 : Clause :=
  clause 11913 "@11913" "00f76b9008bb7be0" [] (reason := "含标识符软硬件应用网络设备传感器运营商和广播组件等按版本实际")

-- 日志 · 使用产品服务时，平台对应的效果为自动收集浏览点击搜索收藏交易发布关注分享性能网络环境等使用情况
def paragraph_12191 : Clause :=
  clause 12191 "@12191" "95611364cc6d7f46" [
    express .provider .effect .user [.«自动收集浏览点击搜索收藏交易发布关注分享性能网络环境等使用情况»]
      { required := [.«使用产品服务»] }]

-- 去标识 · 无额外信息时无法识别
def paragraph_12308 : Clause :=
  clause 12308 "@12308" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_12351 : Clause :=
  clause 12351 "@12351" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-quark-privacy-cn-4b1ae7954b51a1ff"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_75, paragraph_278, paragraph_639, paragraph_882,
    paragraph_994, paragraph_1206, paragraph_1300, paragraph_1449,
    paragraph_1608, paragraph_1738, paragraph_1891, paragraph_2017,
    paragraph_2117, paragraph_2313, paragraph_2529, paragraph_2549,
    paragraph_2607, paragraph_2665, paragraph_2717, paragraph_2897,
    paragraph_3080, paragraph_3437, paragraph_3594, paragraph_3714,
    paragraph_3848, paragraph_3957, paragraph_4106, paragraph_4541,
    paragraph_4725, paragraph_4765, paragraph_5025, paragraph_5078,
    paragraph_5135, paragraph_5398, paragraph_5417, paragraph_5469,
    paragraph_5520, paragraph_5618, paragraph_5672, paragraph_5852,
    paragraph_5947, paragraph_6024, paragraph_6096, paragraph_6170,
    paragraph_6356, paragraph_6431, paragraph_6589, paragraph_6613,
    paragraph_6725, paragraph_6748, paragraph_6787, paragraph_6890,
    paragraph_7008, paragraph_7063, paragraph_7135, paragraph_7220,
    paragraph_7262, paragraph_7299, paragraph_7367, paragraph_7389,
    paragraph_7444, paragraph_7467, paragraph_7511, paragraph_7557,
    paragraph_7590, paragraph_7607, paragraph_7645, paragraph_7690,
    paragraph_7739, paragraph_7772, paragraph_7795, paragraph_7825,
    paragraph_7852, paragraph_7886, paragraph_7915, paragraph_7993,
    paragraph_8098, paragraph_8131, paragraph_8175, paragraph_8227,
    paragraph_8280, paragraph_8319, paragraph_8372, paragraph_8546,
    paragraph_8565, paragraph_8635, paragraph_8811, paragraph_8886,
    paragraph_9004, paragraph_9084, paragraph_9242, paragraph_9307,
    paragraph_9350, paragraph_9370, paragraph_9386, paragraph_9414,
    paragraph_9458, paragraph_9570, paragraph_9772, paragraph_9927,
    paragraph_10199, paragraph_10366, paragraph_10496, paragraph_10639,
    paragraph_10715, paragraph_10729, paragraph_10777, paragraph_10823,
    paragraph_10847, paragraph_10871, paragraph_10901, paragraph_10943,
    paragraph_11182, paragraph_11265, paragraph_11303, paragraph_11342,
    paragraph_11502, paragraph_11582, paragraph_11632, paragraph_11656,
    paragraph_11730, paragraph_11782, paragraph_11896, paragraph_11913,
    paragraph_12191, paragraph_12308, paragraph_12351]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795
