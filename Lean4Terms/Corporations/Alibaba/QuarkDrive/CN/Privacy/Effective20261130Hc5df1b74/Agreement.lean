import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74

open Lean4Terms.Agreements

-- 目的 · 平台应依法采取安全保护措施
def paragraph_72 : Clause :=
  clause 72 "@72" "e6a7523cfa502635" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解并同意重点条款等
def paragraph_278 : Clause :=
  clause 278 "@278" "1080b1424ab0455d" [
    express .user .duty .provider [.«先细读理解并同意重点条款等»],
    express .provider .effort .user [.«通俗解释术语»],
    express .provider .duty .user [.«即时告知等说明功能收集范围目的和授权管理»],
    express .parties .effect .provider [.«即时告知并入同效»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 适用 · 双方对应的效果为适用于应用网页电脑及后来形态
def paragraph_639 : Clause :=
  clause 639 "@639" "710b654e7ece9f2e" [
    express .parties .effect .provider [.«适用于应用网页电脑及后来形态»],
    express .parties .effect .provider [.«适用相应隐私政策»] { required := [.«产品或服务有单独隐私政策»] },
    express .provider .ban .user [.«对应功能信息收集使用»]
      { required := [.«所在版本渠道无该功能»] }]
    (needs := ["另设的单独隐私政策"])

-- 分类 · 收集分基本必要和附加可选两类
def paragraph_832 : Clause :=
  clause 832 "@832" "397fa3f02fbd3f22" [] (reason := "收集分基本必要和附加可选两类")

-- 授权 · 使用基本功能时，用户应授权收集使用必要信息
def paragraph_875 : Clause :=
  clause 875 "1" "6957eb2356b19d95" [
    express .user .duty .provider [.«授权收集使用必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用相应服务»] { required := [.«拒供必要信息»] }]

-- 可选 · 用户可单独选择是否同意附加功能信息收集使用
def paragraph_947 : Clause :=
  clause 947 "2" "435169dfc1069dd1" [
    express .user .permission .provider [.«单独选择是否同意附加功能信息收集使用»],
    express .user .effect .provider [.«无法正常使用或达到预期效果且基本功能不受影响»]
      { required := [.«拒供附加信息»] }] (sources := [832])

-- 差异 · 双方对应的效果为功能与收集类型范围依具体产品功能
def paragraph_1047 : Clause :=
  clause 1047 "2@1047" "4267a1721075b449" [
    express .parties .effect .provider [.«功能与收集类型范围依具体产品功能»]]

-- 引入 · 下列为具体服务场景
def paragraph_1165 : Clause :=
  clause 1165 "2@1165" "a7519d2fe8f88c6e" [] (reason := "下列为具体服务场景")

-- 登录 · 创建夸克账号时，用户应提供手机号昵称
def paragraph_1191 : Clause :=
  clause 1191 "@1191" "c29727281a825d90" [
    express .user .duty .provider [.«提供手机号昵称»] { required := [.«创建夸克账号»] },
    express .user .permission .provider [.«以列明第三方账号登录»],
    express .provider .effect .user [.«按授权页收集昵称头像等»] { required := [.«第三方账号登录»] },
    express .user .permission .provider [.«完善头像昵称及绑定手机淘宝支付宝便于找回»]]

-- 文件 · 上传或下载文件时，平台对应的效果为申请媒体影音数据本地读写权限
def paragraph_1414 : Clause :=
  clause 1414 "@1414" "6b35607d7cd8364f" [
    express .provider .effect .user [.«申请媒体影音数据本地读写权限»] { required := [.«上传或下载文件»] },
    express .user .permission .provider [.«选文件上传下载并设网络条件», .«随时取消权限»],
    express .user .effect .provider [.«无法继续上传下载但不影响不依赖功能»] { required := [.«取消媒体影音读写权限»] }]

-- 空间 · 使用隐私空间时，平台对应的效果为收集单独访问密码
def paragraph_1582 : Clause :=
  clause 1582 "@1582" "60376349bfe6ef6a" [
    express .provider .effect .user [.«收集单独访问密码»] { required := [.«使用隐私空间»] },
    express .user .permission .provider [.«选择设备指纹解锁»],
    express .provider .ban .user [.«收集存储指纹生物信息»]]

-- 备份 · 应用自动备份时，平台对应的效果为申请所有文件媒体读写自启动权限并本地读已装应用列表
def paragraph_1691 : Clause :=
  clause 1691 "@1691" "3ee05749e3d4fed1" [
    express .provider .effect .user [.«申请所有文件媒体读写自启动权限并本地读已装应用列表»] { required := [.«应用自动备份»] },
    express .user .permission .provider [.«在文件传输备份设置开关自动备份»]]

-- 分享 · 文件搜索时，平台对应的效果为收集搜索词返回匹配文件
def paragraph_1912 : Clause :=
  clause 1912 "@1912" "cc7953eb1c29ef31" [
    express .provider .effect .user [.«收集搜索词返回匹配文件»] { required := [.«文件搜索»] },
    express .provider .effect .user [.«收集公开昵称头像和分享文件信息»] { required := [.«分享至外平台»] },
    express .provider .possibility .user [.«读取剪贴板跳转»] { required := [.«复制网盘口令并打开应用»] },
    express .user .permission .provider [.«选择文件夹好友群组快传等分享方式»],
    express .user .permission .provider [.«随时取消分享»] { required := [.«公开分享后»] },
    express .user .duty .provider [.«确认文件内容避免泄露»] { required := [.«设为公开前»] },
    express .user .duty .provider [.«确认取得他人同意»] { required := [.«分享文件涉及他人信息»] }]

-- 录音 · 使用录音纪要时，平台对应的效果为申请录音权限、加密上传音频至服务端识别转写分析摘要
def paragraph_2223 : Clause :=
  clause 2223 "@2223" "d57fe0efc5c1a7c1" [
    express .provider .effect .user [.«申请录音权限», .«加密上传音频至服务端识别转写分析摘要»] { required := [.«使用录音纪要»] },
    express .user .permission .provider [.«上传音频文件»] { required := [.«使用录音纪要»] },
    express .provider .ban .user [.«超出功能所需处理音频»] { required := [.«使用录音纪要»], excluded := [.«另行同意»] }]

-- 视频 · 使用AI视频总结时，平台对应的效果为分析视频画面音频字幕文本生成摘要梗概预览
def paragraph_2391 : Clause :=
  clause 2391 "@2391" "d80587d2cc872d33" [
    express .provider .effect .user [.«分析视频画面音频字幕文本生成摘要梗概预览»] { required := [.«使用AI视频总结»] },
    express .provider .ban .user [.«提取人脸场景等生物特征或敏感信息»]
      { required := [.«使用AI视频总结»],
        excluded := [.«实现功能所必需»] }]

-- 阅读 · 应用内播放或阅读时，平台对应的效果为申请本地媒体影音读写供缓存离线并记文件名播放浏览记录
def paragraph_2550 : Clause :=
  clause 2550 "@2550" "284a3ae34f96aa32" [
    express .provider .effect .user [.«申请本地媒体影音读写供缓存离线并记文件名播放浏览记录»] { required := [.«应用内播放或阅读»] },
    express .provider .possibility .user [.«采集传感信息供自动旋转»] { required := [.«应用内播放或阅读»] },
    express .user .permission .provider [.«随时系统取消权限»],
    express .user .possibility .provider [.«无法继续播放阅读»] { required := [.«取消媒体影音读写权限»] },
    express .user .effect .provider [.«不影响其他不依赖功能»] { required := [.«取消媒体影音读写权限»] }]

-- 护眼 · iOS网盘播放器且启用护眼模式时，平台对应的效果为请求相机权限并由前置摄像头和ARKit取面部眼位计算距离提醒
def paragraph_2805 : Clause :=
  clause 2805 "@2805" "78abdb7885144dc9" [
    express .provider .effect .user [.«请求相机权限并由前置摄像头和ARKit取面部眼位计算距离提醒»]
      { required := [.«iOS网盘播放器», .«启用护眼模式»] },
    express .provider .ban .user [.«上传面部信息到服务器», .«用于人脸识别身份核验等无关用途»]
      { required := [.«iOS网盘播放器», .«启用护眼模式»] },
    express .user .permission .provider [.«关闭护眼停止处理不影响播放»]]

-- 代理 · 部署使用网盘技能且代理调用命令行时，平台可能经命令行收集会话源设备环境工作目录等质量信息、交关联方岳鹰质量监控处理
def paragraph_3073 : Clause :=
  clause 3073 "@3073" "c821fe7c6bbafd56" [
    express .provider .possibility .user [.«经命令行收集会话源设备环境工作目录等质量信息», .«交关联方岳鹰质量监控处理»]
      { required := [.«部署使用网盘技能», .«代理调用命令行»] },
    express .provider .possibility .user [.«经命令行收集当前提问»]
      { required := [.«部署使用网盘技能», .«代理调用命令行», .«向命令行传递提问»] },
    express .provider .ban .user [.«将质量信息用于具体网盘命令执行或分析排错改进外用途»]
      { required := [.«部署使用网盘技能», .«代理调用命令行»] },
    express .provider .effect .user [.«提问不是命令执行必需信息»],
    express .user .permission .provider [.«配置不传提问»] { required := [.«部署使用网盘技能», .«支持自定义或编辑调用规则»] }]

-- 购买 · 购买网盘会员时，用户应提供第三方账户或选择其他方式支付
def paragraph_3422 : Clause :=
  clause 3422 "@3422" "5a87f46cd1faeb52" [
    express .user .duty .provider [.«提供第三方账户或选择其他方式支付»] { required := [.«购买网盘会员»] },
    express .provider .effect .user [.«通过SDK等向第三方支付公司共享账号支付设备反洗钱必要信息»] { required := [.«选择第三方支付»] }]

-- 进度 · 为获知状态或售后争议时，平台可能从第三方支付公司或其他所选金融机构收集支付进度
def paragraph_3561 : Clause :=
  clause 3561 "@3561" "183858fa675002e6" [
    express .provider .possibility .user [.«从第三方支付公司或其他所选金融机构收集支付进度»]
      { required := [.«为获知状态或售后争议»] }]

-- 客服 · 联系平台或申请售中售后或争议处理时，平台对应的效果为需要必要身份信息验身
def paragraph_3646 : Clause :=
  clause 3646 "@3646" "aa66b859d8c90d92" [
    express .provider .effect .user [.«需要必要身份信息验身»] { alternatives := [.«联系平台», .«申请售中售后或争议处理»] },
    express .provider .possibility .user [.«保存沟通记录及材料»],
    express .user .duty .provider [.«提供账号及订单信息»]
      { alternatives := [.«咨询具体订单», .«投诉具体订单», .«建议具体订单»] }]

-- 改进 · 为提供和改进客服时，平台可能使用客服资料问卷答复等
def paragraph_3853 : Clause :=
  clause 3853 "@3853" "ab7ba22d450456fa" [
    express .provider .possibility .user [.«使用客服资料问卷答复等»] { required := [.«为提供和改进客服»] }]

-- 通知 · 平台可能经联系方式发送多类通知及短信电话邮件商业产品等信息
def paragraph_3941 : Clause :=
  clause 3941 "@3941" "f25db59877e07087" [
    express .provider .possibility .user [.«经联系方式发送多类通知及短信电话邮件商业产品等信息»],
    express .user .permission .provider [.«短信邮件客服退订关闭商业信息», .«跳过等关闭弹窗»]]

-- 推送 · 平台对应的效果为自启动和关联启动以防消息遗漏、客户端推送通知
def paragraph_4187 : Clause :=
  clause 4187 "@4187" "6d526383d3090ff7" [
    express .provider .effect .user [.«自启动和关联启动以防消息遗漏», .«客户端推送通知»],
    express .user .permission .provider [.«设备或应用设置通知»]]

-- 营销 · 参加营销活动时，平台可能收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖
def paragraph_4350 : Clause :=
  clause 4350 "@4350" "3028dcb201810407" [
    express .provider .possibility .user [.«收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖»] { required := [.«参加营销活动»] },
    express .provider .duty .user [.«另告具体范围并征得同意»] { required := [.«参加营销活动»] }]

-- 联合 · 联合活动且已获同意时，平台对应的效果为与合办方共享必要信息或绑账号或同步进度
def paragraph_4475 : Clause :=
  clause 4475 "@4475" "f5dd5456ef848aaa" [
    express .provider .effect .user [.«与合办方共享必要信息或绑账号或同步进度»] { required := [.«联合活动», .«已获同意»] }]

-- 利用 · 平台可能用活动资料研发改进统计分析加工
def paragraph_4603 : Clause :=
  clause 4603 "@4603" "4077a43ccc973baa" [
    express .provider .possibility .user [.«用活动资料研发改进统计分析加工»],
    express .provider .possibility .user [.«作其他用途»] { required := [.«用户同意»] }]

-- 剪贴 · 分享信息或接收分享或参加活动时，平台对应的效果为读取剪贴板判断口令分享码链接
def paragraph_4673 : Clause :=
  clause 4673 "@4673" "f720f8d322075e88" [
    express .provider .effect .user [.«读取剪贴板判断口令分享码链接»]
      { alternatives := [.«分享信息», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出网盘相关指令»] },
    express .provider .ban .user [.«收集存储剪贴板其他信息»],
    express .provider .possibility .user [.«读取手机相册»] { required := [.«分享或接收图视频»] }]

-- 风控 · 平台对应的效果为嵌入关联方安全SDK收设备日志
def paragraph_4883 : Clause :=
  clause 4883 "@4883" "73d8d1580c88ebf4" [
    express .provider .effect .user [.«嵌入关联方安全SDK收设备日志»],
    express .provider .possibility .user [.«结合会员交易设备日志与合法共享资料综合风控验身», .«后台收集软件使用记录和设备标识符校验风险»],
    express .provider .duty .user [.«依法采取必要记录审计分析处置措施»]]

-- 附加 · 提供附加功能时，平台可能申请移动系统权限收集使用信息
def paragraph_5243 : Clause :=
  clause 5243 "@5243" "85015bc736df3e93" [
    express .provider .possibility .user [.«申请移动系统权限收集使用信息»] { required := [.«提供附加功能»] },
    express .user .effect .provider [.«不影响基本服务»] { required := [.«拒开权限»] },
    express .user .possibility .provider [.«无法享受附加体验»] { required := [.«拒开权限»] },
    express .user .permission .provider [.«移动设备中按项查看开关权限»]]

-- 撤回 · 开启权限时，用户对应的效果为授权收集使用对应信息
def paragraph_5417 : Clause :=
  clause 5417 "@5417" "c17b2b01ebb2d99e" [
    express .user .effect .provider [.«授权收集使用对应信息»] { required := [.«开启权限»] },
    express .user .effect .provider [.«视为取消授权且此前处理不受影响»] { required := [.«关闭权限»] },
    express .provider .ban .user [.«继续依该权限收集使用»] { required := [.«关闭权限»] },
    express .provider .effect .user [.«无法继续对应服务»] { required := [.«关闭权限»] }] (sources := [5243])

-- 表头 · 列权限用途及适用平台
def paragraph_5556 : Clause :=
  clause 5556 "@5556" "cdd9a53993659e3d" [] (reason := "列权限用途及适用平台")

-- 相册 · 安卓或苹果应用，文件上传下载或相册备份或客服反馈时，平台对应的效果为申请相册用于保存下载图或客服导入
def paragraph_5574 : Clause :=
  clause 5574 "@5574" "21ce62dddd4dbfe7" [
    express .provider .effect .user [.«申请相册用于保存下载图或客服导入»]
      { required := [.«安卓或苹果应用»],
        alternatives := [.«文件上传下载», .«相册备份», .«客服反馈»] }] (sources := [5556])

-- 相机 · 安卓或苹果应用，扫码登录或客服反馈时，平台对应的效果为申请相机用于拍摄上传
def paragraph_5657 : Clause :=
  clause 5657 "@5657" "19ce239d787f83dd" [
    express .provider .effect .user [.«申请相机用于拍摄上传»]
      { required := [.«安卓或苹果应用»],
        alternatives := [.«扫码登录», .«客服反馈»] },
    express .provider .effect .user [.«护眼用相机本地算距离提醒不上服»]
      { required := [.«安卓或苹果应用», .«启用护眼模式»] }] (sources := [5556])

-- 定位 · 安卓或苹果应用且近场文件传输时，平台对应的效果为申请位置连接附近设备
def paragraph_5792 : Clause :=
  clause 5792 "@5792" "5bd264087f81d96f" [
    express .provider .effect .user [.«申请位置连接附近设备»]
      { required := [.«安卓或苹果应用», .«近场文件传输»] }] (sources := [5556])

-- 粗略 · 列粗略位置和安卓苹果两个平台，未重列用途
def paragraph_5844 : Clause :=
  clause 5844 "@5844" "ab2f72bad72978f3" [] (sources := [5556]) (reason := "列粗略位置和安卓苹果两个平台，未重列用途")

-- 录音 · 安卓或苹果应用且使用录音纪要时，平台对应的效果为申请录音权限
def paragraph_5865 : Clause :=
  clause 5865 "@5865" "2fde777d64dde607" [
    express .provider .effect .user [.«申请录音权限»]
      { required := [.«安卓或苹果应用», .«使用录音纪要»] }] (sources := [5556])

-- 存储 · 安卓应用，下载文件或备份文件或本地管理文件或客服反馈时，平台对应的效果为申请外部读写供保存查看上传
def paragraph_5904 : Clause :=
  clause 5904 "@5904" "acf0220690fb1a66" [
    express .provider .effect .user [.«申请外部读写供保存查看上传»]
      { required := [.«安卓应用»],
        alternatives := [.«下载文件», .«备份文件», .«本地管理文件», .«客服反馈»] }] (sources := [5556])

-- 写入 · 列安卓外置存储写权限，未重列用途
def paragraph_5969 : Clause :=
  clause 5969 "@5969" "d43abb007a5f4934" [] (sources := [5556]) (reason := "列安卓外置存储写权限，未重列用途")

-- 地点 · 安卓应用时，平台对应的效果为读取照片位置供相册按地点分类
def paragraph_5987 : Clause :=
  clause 5987 "@5987" "56be768baf716bd1" [
    express .provider .effect .user [.«读取照片位置供相册按地点分类»]
      { required := [.«安卓应用»] }] (sources := [5556])

-- 文件 · 安卓应用，查看本地文件或自动备份文件时，平台对应的效果为申请所有文件权限
def paragraph_6023 : Clause :=
  clause 6023 "@6023" "1742f5d4c375954d" [
    express .provider .effect .user [.«申请所有文件权限»]
      { required := [.«安卓应用»],
        alternatives := [.«查看本地文件», .«自动备份文件»] }] (sources := [5556])

-- 蓝牙 · 安卓或苹果应用且打印文件时，平台对应的效果为蓝牙连接打印机
def paragraph_6054 : Clause :=
  clause 6054 "@6054" "ab9e4b8c3a21270e" [
    express .provider .effect .user [.«蓝牙连接打印机»]
      { required := [.«安卓或苹果应用», .«打印文件»] }] (sources := [5556])

-- 面容 · 苹果应用时，平台对应的效果为隐私空间本地面容解锁
def paragraph_6096 : Clause :=
  clause 6096 "@6096" "eea368a1ddd84de8" [
    express .provider .effect .user [.«隐私空间本地面容解锁»] { required := [.«苹果应用»] },
    express .provider .ban .user [.«收集上传人脸识别数据»]
      { required := [.«苹果应用», .«隐私空间面容解锁»] }] (sources := [5556])

-- 设备 · 苹果应用时，平台对应的效果为查找连接局域网设备投屏
def paragraph_6153 : Clause :=
  clause 6153 "@6153" "3086f10098b64336" [
    express .provider .effect .user [.«查找连接局域网设备投屏»] { required := [.«苹果应用»] }] (sources := [5556])

-- 口令 · 安卓或苹果应用且复制分享码时，平台对应的效果为读剪贴板便于分享
def paragraph_6195 : Clause :=
  clause 6195 "@6195" "d093b14b847c4733" [
    express .provider .effect .user [.«读剪贴板便于分享»] { required := [.«安卓或苹果应用», .«复制分享码»] },
    express .provider .ban .user [.«上传不符规则内容或整个剪贴板»]
      { required := [.«安卓或苹果应用»] }] (sources := [5556])

-- 列表 · 安卓应用，备份应用或面对面发送安装包时，平台对应的效果为本地读取已装应用
def paragraph_6271 : Clause :=
  clause 6271 "@6271" "4f554a6e9b43be97" [
    express .provider .effect .user [.«本地读取已装应用»]
      { required := [.«安卓应用»],
        alternatives := [.«备份应用», .«面对面发送安装包»] },
    express .provider .ban .user [.«上传应用列表»]
      { required := [.«安卓应用»],
        alternatives := [.«备份应用», .«面对面发送安装包»] }] (sources := [5556])

-- 消息 · 安卓或苹果应用时，平台对应的效果为服务传输分享相簿更新通知
def paragraph_6343 : Clause :=
  clause 6343 "@6343" "2f13e9fc61eef0f0" [
    express .provider .effect .user [.«服务传输分享相簿更新通知»]
      { required := [.«安卓或苹果应用»] }] (sources := [5556])

-- 悬浮 · 安卓应用时，平台对应的效果为退出播放页后小窗播放
def paragraph_6392 : Clause :=
  clause 6392 "@6392" "0cab4d64955cf6c6" [
    express .provider .effect .user [.«退出播放页后小窗播放»] { required := [.«安卓应用»] }] (sources := [5556])

-- 签到 · 安卓或苹果应用时，平台对应的效果为系统日历创建签到提醒
def paragraph_6450 : Clause :=
  clause 6450 "@6450" "9878cc4c04f61f00" [
    express .provider .effect .user [.«系统日历创建签到提醒»]
      { required := [.«安卓或苹果应用»] }] (sources := [5556])

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_6534 : Clause :=
  clause 6534 "@6534" "54fb2286f2399bff" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 偏好 · 平台可能用Cookie展示内容或优化广告
def paragraph_6780 : Clause :=
  clause 6780 "@6780" "c04b0e444be9c068" [
    express .provider .possibility .user [.«用Cookie展示内容或优化广告»],
    express .user .permission .provider [.«清缓存调整或拒收Cookie»] { required := [.«有相应浏览器功能»] },
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«修改Cookie设置»] }]

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_6979 : Clause :=
  clause 6979 "@6979" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_6998 : Clause :=
  clause 6998 "1)" "e0f7c0062b5b62c0" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [6979])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_7055 : Clause :=
  clause 7055 "2)" "67dac2e21b8ab802" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [6979])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_7105 : Clause :=
  clause 7105 "3)" "ce1fe2ae992453fb" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [6979])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_7202 : Clause :=
  clause 7202 "@7202" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_7256 : Clause :=
  clause 7256 "@7256" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_7436 : Clause :=
  clause 7436 "@7436" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 支付 · 用户可微信支付宝或苹果应用内支付
def paragraph_7538 : Clause :=
  clause 7538 "@7538" "4418d46cf03002df" [
    express .user .permission .provider [.«微信支付宝或苹果应用内支付»],
    express .provider .effect .user [.«通过SDK等向第三方支付公司共享账号支付设备反洗钱必要信息»] { required := [.«完成订单支付»] }]

-- 安全 · 平台对应的效果为委托合作方使用必要设备账号及日志信息识别风险
def paragraph_7695 : Clause :=
  clause 7695 "2).A" "d236670fd5350134" [
    express .provider .effect .user [.«委托合作方使用必要设备账号及日志信息识别风险»]]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_7778 : Clause :=
  clause 7778 "2).B" "7b891dece3ca0df1" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 其他 · 平台可能委托基础设施分析客服商家会员等合作方
def paragraph_7859 : Clause :=
  clause 7859 "@7859" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托基础设施分析客服商家会员等合作方»]]

-- 接入 · 平台对应的效果为嵌入授权组件
def paragraph_7943 : Clause :=
  clause 7943 "@7943" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌入授权组件»],
    express .provider .duty .user [.«严查接口和SDK并约定严格数据保护»]
      { required := [.«接入授权合作程序»],
        excluded := [.«合作方单独获同意»] }]

-- 清单 · 用户可查第三方组件信息说明
def paragraph_8117 : Clause :=
  clause 8117 "@8117" "3c4950eb2aae4b8f" [
    express .user .permission .provider [.«查第三方组件信息说明»]] (needs := ["第三方SDK收集使用信息说明"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_8147 : Clause :=
  clause 8147 "@8147" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_8259 : Clause :=
  clause 8259 "@8259" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_8282 : Clause :=
  clause 8282 "1@8282" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [8259])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_8321 : Clause :=
  clause 8321 "2@8321" "1d9e7b1bbe3da8fb" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [8259])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_8430 : Clause :=
  clause 8430 "@8430" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_8548 : Clause :=
  clause 8548 "@8548" "6b9fa730c520f0d8" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_8604 : Clause :=
  clause 8604 "1@8604" "e882b11b1ac9e05a" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«按选择向提供方共享订单交易必要信息»]
      { required := [.«购买商品或服务»] }] (sources := [8548])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_8700 : Clause :=
  clause 8700 "2@8700" "7f972848817e1004" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [8548])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_8785 : Clause :=
  clause 8785 "3" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [8548])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_8827 : Clause :=
  clause 8827 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [8548])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_8864 : Clause :=
  clause 8864 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [8548])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_8932 : Clause :=
  clause 8932 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [8548])

-- 权利 · 用户可查管信息
def paragraph_8954 : Clause :=
  clause 8954 "@8954" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_9009 : Clause :=
  clause 9009 "@9009" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 入口 · 已登录时，用户可左上头像进入账户与安全
def paragraph_9032 : Clause :=
  clause 9032 "1@9032" "4f194ea77028f0fa" [
    express .user .permission .provider [.«左上头像进入账户与安全»]
      { required := [.«已登录»] }] (sources := [9009])

-- 直达 · 已登录时，用户可我的进入账户与安全
def paragraph_9067 : Clause :=
  clause 9067 "2@9067" "43eb3ff1b070a3bb" [
    express .user .permission .provider [.«我的进入账户与安全»] { required := [.«已登录»] }] (sources := [9009])

-- 副本 · 用户可客服或第八条联系获取副本
def paragraph_9097 : Clause :=
  clause 9097 "@9097" "5df92e4b7cf7b821" [
    express .user .permission .provider [.«客服或第八条联系获取副本»],
    express .user .claim .provider [.«获取个人信息副本»],
    express .provider .duty .user [.«提供个人信息副本»]
      { required := [.«请求副本», .«符合相关法律要求», .«技术可行»] }]
    (needs := ["第八条"])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_9203 : Clause :=
  clause 9203 "@9203" "fcd0c981c36f233d" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [9009])

-- 申请 · 具备下列请求事由时，用户可客服请求删除
def paragraph_9252 : Clause :=
  clause 9252 "@9252" "a235b1af1d9e5ed7" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«具备下列请求事由»] }]

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_9285 : Clause :=
  clause 9285 "1@9285" "caef760178fbcb9f" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [9252])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_9308 : Clause :=
  clause 9308 "2@9308" "86ee20516d62ce83" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [9252])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_9338 : Clause :=
  clause 9338 "3@9338" "855a4b34b714ba51" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [9252])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_9365 : Clause :=
  clause 9365 "4@9365" "1e6d64780b33c99f" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [9252])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_9399 : Clause :=
  clause 9399 "5@9399" "b93e2ecd57546318" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [9252])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_9427 : Clause :=
  clause 9427 "5@9427" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_9505 : Clause :=
  clause 9505 "5@9505" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 变更 · 用户可改变或撤回授权范围、账户与安全管理绑定、隐私设置管理权限
def paragraph_9613 : Clause :=
  clause 9613 "@9613" "7e62e2ade15a8133" [
    express .user .permission .provider [.«改变或撤回授权范围», .«账户与安全管理绑定», .«隐私设置管理权限»]]

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_9718 : Clause :=
  clause 9718 "@9718" "6b812c0efd8e2a4a" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [9613])

-- 注销 · 用户可申请注销账号
def paragraph_9894 : Clause :=
  clause 9894 "@9894" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 自助 · 已登录时，用户可头像账号与安全按提示申请注销
def paragraph_9913 : Clause :=
  clause 9913 "1@9913" "4f5b4371b5bb3648" [
    express .user .permission .provider [.«头像账号与安全按提示申请注销»]
      { required := [.«已登录»] }] (sources := [9894])

-- 咨询 · 已登录时，用户可设置下客服咨询注销
def paragraph_9969 : Clause :=
  clause 9969 "2@9969" "db9db538d84ebbc6" [
    express .user .permission .provider [.«设置下客服咨询注销»] { required := [.«已登录»] }] (sources := [9894])

-- 效果 · 主动注销完成时，平台应停止服务、依法删除或匿名化
def paragraph_10002 : Clause :=
  clause 10002 "2@10002" "2f20e83f1847d630" [
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»]
      { required := [.«主动注销完成»] }] (sources := [9894])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_10068 : Clause :=
  clause 10068 "@10068" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_10143 : Clause :=
  clause 10143 "@10143" "41e2daf3675e4dac" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«十五天内答复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_10255 : Clause :=
  clause 10255 "@10255" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_10336 : Clause :=
  clause 10336 "@10336" "980ca3dd7f5fd803" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次超出合理限度»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 留存 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_10492 : Clause :=
  clause 10492 "@10492" "7b07b3ce2fe80ded" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«自交易完成至少保存三年商品服务及交易信息»]
      { required := [.«适用所举电商法义务»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 标准 · 判断期限采用下列主要标准
def paragraph_10583 : Clause :=
  clause 10583 "@10583" "0bce36fb13bfe39c" [] (reason := "判断期限采用下列主要标准")

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_10606 : Clause :=
  clause 10606 "1@10606" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [10583])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_10646 : Clause :=
  clause 10646 "2@10646" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [10583])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_10666 : Clause :=
  clause 10666 "3@10666" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [10583])

-- 时效 · 平台对应的效果为考量适用诉讼时效起诉辩护需要
def paragraph_10682 : Clause :=
  clause 10682 "4@10682" "66378f9494ae7526" [
    express .provider .effect .user [.«考量适用诉讼时效起诉辩护需要»]] (sources := [10583])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_10718 : Clause :=
  clause 10718 "5@10718" "c8d58ad52c7c9111" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [10583])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_10744 : Clause :=
  clause 10744 "5@10744" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_10789 : Clause :=
  clause 10789 "@10789" "682280676bc60a1b" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同», .«遵循法定义务»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_10901 : Clause :=
  clause 10901 "@10901" "699584f8061c6d21" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 制度 · 平台对应的效果为说明建立全周期数据安全管理体系
def paragraph_11136 : Clause :=
  clause 11136 "@11136" "28302b34a98ec46d" [
    express .provider .effect .user [.«说明建立全周期数据安全管理体系»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_11223 : Clause :=
  clause 11223 "@11223" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 更新 · 服务流程变化时，平台可能更新政策告知具体变化
def paragraph_11491 : Clause :=
  clause 11491 "@11491" "2daf03edb1d702da" [
    express .provider .possibility .user [.«更新政策告知具体变化»] { required := [.«服务流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应提供更显著通知
def paragraph_11594 : Clause :=
  clause 11594 "@11594" "6b2fa92a517c55d9" [
    express .provider .duty .user [.«提供更显著通知»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_11649 : Clause :=
  clause 11649 "@11649" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_11667 : Clause :=
  clause 11667 "1@11667" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [11649])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_11715 : Clause :=
  clause 11715 "2@11715" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [11649])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_11761 : Clause :=
  clause 11761 "3@11761" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [11649])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_11785 : Clause :=
  clause 11785 "4@11785" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [11649])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_11809 : Clause :=
  clause 11809 "5@11809" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [11649])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_11839 : Clause :=
  clause 11839 "6@11839" "464d079b69db2aa9" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [11649])

-- 保护 · 平台对应的效果为一般无法识别年龄
def paragraph_11881 : Clause :=
  clause 11881 "@11881" "fe540024723ebbbc" [
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["儿童个人信息保护规则及监护人须知"])

-- 联系 · 通过所列途径提出相关请求时，平台应十五天内答复
def paragraph_12050 : Clause :=
  clause 12050 "@12050" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内答复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_12081 : Clause :=
  clause 12081 "1@12081" "3b6208cf959c45bb" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [12050])

-- 邮箱 · 用户可联系保护负责人
def paragraph_12122 : Clause :=
  clause 12122 "2@12122" "c988a0bd128a0feb" [
    express .user .permission .provider [.«联系保护负责人»],
    express .user .duty .provider [.«注明与夸克网盘有关并说明事实»] { required := [.«联系保护负责人»] },
    express .provider .possibility .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] },
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { required := [.«不满意回复»] }] (sources := [12050])

-- 范围 · 夸克相关域名的网盘应用和电脑或网页端
def paragraph_12359 : Clause :=
  clause 12359 "@12359" "4e10951e66d03785" [] (reason := "夸克相关域名的网盘应用和电脑或网页端")

-- 经营者 · 广州市动悦信息技术有限公司
def paragraph_12422 : Clause :=
  clause 12422 "@12422" "3153ae6410e12f0c" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 以阿里巴巴集团控股有限公司最新上市年报披露为准
def paragraph_12448 : Clause :=
  clause 12448 "@12448" "c049e6e655cbde7c" [] (reason := "以阿里巴巴集团控股有限公司最新上市年报披露为准")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_12493 : Clause :=
  clause 12493 "@12493" "316feae7420ef07a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_12545 : Clause :=
  clause 12545 "@12545" "32c917a63b6e84ba" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_12658 : Clause :=
  clause 12658 "@12658" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含识别符软硬件应用网络传感器剪贴板等按实际采集
def paragraph_12675 : Clause :=
  clause 12675 "@12675" "bfa0717bfa604b1d" [] (reason := "含识别符软硬件应用网络传感器剪贴板等按实际采集")

-- 日志 · 使用产品服务时，平台对应的效果为自动收集点击崩溃性能及网络环境时间等详细记录
def paragraph_12987 : Clause :=
  clause 12987 "@12987" "f5c4727ab3fe0738" [
    express .provider .effect .user [.«自动收集点击崩溃性能及网络环境时间等详细记录»] { required := [.«使用产品服务»] }]

-- 去标识 · 无额外信息时无法识别
def paragraph_13088 : Clause :=
  clause 13088 "@13088" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_13131 : Clause :=
  clause 13131 "@13131" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-quarkdrive-privacy-cn-c5df1b741ba52f1c"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_72, paragraph_278, paragraph_639, paragraph_832,
    paragraph_875, paragraph_947, paragraph_1047, paragraph_1165,
    paragraph_1191, paragraph_1414, paragraph_1582, paragraph_1691,
    paragraph_1912, paragraph_2223, paragraph_2391, paragraph_2550,
    paragraph_2805, paragraph_3073, paragraph_3422, paragraph_3561,
    paragraph_3646, paragraph_3853, paragraph_3941, paragraph_4187,
    paragraph_4350, paragraph_4475, paragraph_4603, paragraph_4673,
    paragraph_4883, paragraph_5243, paragraph_5417, paragraph_5556,
    paragraph_5574, paragraph_5657, paragraph_5792, paragraph_5844,
    paragraph_5865, paragraph_5904, paragraph_5969, paragraph_5987,
    paragraph_6023, paragraph_6054, paragraph_6096, paragraph_6153,
    paragraph_6195, paragraph_6271, paragraph_6343, paragraph_6392,
    paragraph_6450, paragraph_6534, paragraph_6780, paragraph_6979,
    paragraph_6998, paragraph_7055, paragraph_7105, paragraph_7202,
    paragraph_7256, paragraph_7436, paragraph_7538, paragraph_7695,
    paragraph_7778, paragraph_7859, paragraph_7943, paragraph_8117,
    paragraph_8147, paragraph_8259, paragraph_8282, paragraph_8321,
    paragraph_8430, paragraph_8548, paragraph_8604, paragraph_8700,
    paragraph_8785, paragraph_8827, paragraph_8864, paragraph_8932,
    paragraph_8954, paragraph_9009, paragraph_9032, paragraph_9067,
    paragraph_9097, paragraph_9203, paragraph_9252, paragraph_9285,
    paragraph_9308, paragraph_9338, paragraph_9365, paragraph_9399,
    paragraph_9427, paragraph_9505, paragraph_9613, paragraph_9718,
    paragraph_9894, paragraph_9913, paragraph_9969, paragraph_10002,
    paragraph_10068, paragraph_10143, paragraph_10255, paragraph_10336,
    paragraph_10492, paragraph_10583, paragraph_10606, paragraph_10646,
    paragraph_10666, paragraph_10682, paragraph_10718, paragraph_10744,
    paragraph_10789, paragraph_10901, paragraph_11136, paragraph_11223,
    paragraph_11491, paragraph_11594, paragraph_11649, paragraph_11667,
    paragraph_11715, paragraph_11761, paragraph_11785, paragraph_11809,
    paragraph_11839, paragraph_11881, paragraph_12050, paragraph_12081,
    paragraph_12122, paragraph_12359, paragraph_12422, paragraph_12448,
    paragraph_12493, paragraph_12545, paragraph_12658, paragraph_12675,
    paragraph_12987, paragraph_13088, paragraph_13131]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74
