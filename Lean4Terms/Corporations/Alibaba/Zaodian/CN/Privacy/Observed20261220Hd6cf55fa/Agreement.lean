import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa

open Lean4Terms.Agreements

-- 目的 · 平台应依法采取安全保护措施
def paragraph_52 : Clause :=
  clause 52 "@52" "1d47bfcc39d4ac76" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 审阅 · 用户应细读理解重点条款并同意后使用
def paragraph_269 : Clause :=
  clause 269 "@269" "55585fd7ab4e6396" [
    express .user .duty .provider [.«细读理解重点条款并同意后使用»],
    express .provider .effort .user [.«通俗解释术语»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 基本 · 用户对应的效果为同意了解基本功能必要信息和授权
def paragraph_419 : Clause :=
  clause 419 "@419" "188cf8f6cae0399c" [
    express .user .effect .provider [.«同意了解基本功能必要信息和授权»],
    express .provider .duty .user [.«单独征得同意»] { required := [.«按实际使用开启附加功能»] },
    express .user .effect .provider [.«不影响基本功能»] { alternatives := [.«拒开附加功能», .«拒供非必要信息»] }]

-- 形态 · 双方对应的效果为适用于应用网站及未来形态
def paragraph_653 : Clause :=
  clause 653 "@653" "e729fbe0f476137f" [
    express .parties .effect .provider [.«适用于应用网站及未来形态»],
    express .provider .ban .user [.«对应功能信息收集使用»] { required := [.«所在版本渠道无该功能»] }]

-- 功能 · 用户对应的效果为同意仅及生图视频特效修图及灵感社区等基本功能必要信息
def paragraph_820 : Clause :=
  clause 820 "@820" "da8e3f412e85da02" [
    express .user .effect .provider [.«同意仅及生图视频特效修图及灵感社区等基本功能必要信息»],
    express .provider .duty .user [.«单独征同意»] { required := [.«具体使用其他扩展功能收集信息»] }]

-- 其他 · 排除本政策已说明活动时，双方对应的效果为其他第三方服务适用另行说明规则
def paragraph_922 : Clause :=
  clause 922 "@922" "1e560b1b0ce10255" [
    express .parties .effect .provider [.«其他第三方服务适用另行说明规则»]
      { excluded := [.«本政策已说明活动»] }]
    (needs := ["第三方个人信息规则"])

-- 授权 · 使用基本功能时，用户应授权收集使用必要信息
def paragraph_1014 : Clause :=
  clause 1014 "@1014" "910a5f100b4e6634" [
    express .user .duty .provider [.«授权收集使用必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用相应服务»] { required := [.«拒供必要信息»] }]

-- 注册 · 使用基本功能时，用户应创建登录夸克账号
def paragraph_1113 : Clause :=
  clause 1113 "@1113" "5e021300ffa6117d" [
    express .user .duty .provider [.«创建登录夸克账号»] { required := [.«使用基本功能»] },
    express .user .duty .provider [.«提供手机号»] { required := [.«创建夸克账号»] },
    express .user .effect .provider [.«只能浏览功能服务»] { required := [.«拒供手机号»] },
    express .user .permission .provider [.«第三方授权登录并完善头像昵称绑定淘宝支付宝»],
    express .provider .effect .user [.«按授权页收集昵称头像等»] { required := [.«第三方账号登录»] }]

-- 生图 · 使用AI生图时，平台对应的效果为收集输入文字图片预置指令生成图片、申请相机和相册权限
def paragraph_1381 : Clause :=
  clause 1381 "@1381" "d519f90f5314ac58" [
    express .provider .effect .user [.«收集输入文字图片预置指令生成图片», .«申请相机和相册权限»] { required := [.«使用AI生图»] },
    express .provider .possibility .user [.«调用麦克风支持语音输入»] { required := [.«生图输入提示词»] },
    express .user .effect .provider [.«无法唤起对应服务不影响其他功能»]
      { required := [.«使用AI生图»],
        alternatives := [.«拒绝相机», .«拒绝相册», .«拒绝麦克风»] }]

-- 特效 · 使用AI特效时，平台对应的效果为收集上传图片视频预置指令生成视频特效
def paragraph_1566 : Clause :=
  clause 1566 "@1566" "44b8da280069f79a" [
    express .provider .effect .user [.«收集上传图片视频预置指令生成视频特效»] { required := [.«使用AI特效»] },
    express .provider .effect .user [.«申请相机相册权限»] { required := [.«特效上传图片或视频»] },
    express .user .effect .provider [.«无法唤起对应服务不影响其他功能»]
      { required := [.«使用AI特效»],
        alternatives := [.«拒绝相机», .«拒绝相册»] }]

-- 视频 · 使用AI生视频时，平台对应的效果为收集输入文字图片预置指令生成视频、申请相机和相册权限
def paragraph_1716 : Clause :=
  clause 1716 "@1716" "b1f00b21344fe4b8" [
    express .provider .effect .user [.«收集输入文字图片预置指令生成视频», .«申请相机和相册权限»]
      { required := [.«使用AI生视频»] },
    express .provider .possibility .user [.«调用麦克风支持语音输入»] { required := [.«生视频输入提示词»] },
    express .user .effect .provider [.«无法唤起对应服务不影响其他功能»]
      { required := [.«使用AI生视频»],
        alternatives := [.«拒绝相机», .«拒绝相册», .«拒绝麦克风»] }]

-- 修图 · 使用AI修图时，平台对应的效果为收集上传图片
def paragraph_1887 : Clause :=
  clause 1887 "@1887" "e748d5d69239e836" [
    express .provider .effect .user [.«收集上传图片»] { required := [.«使用AI修图»] },
    express .provider .possibility .user [.«申请相机相册或媒体影音权限»] { required := [.«修图上传图片»] },
    express .user .effect .provider [.«无法使用对应服务不影响其他功能»]
      { required := [.«使用AI修图»],
        alternatives := [.«拒绝相机», .«拒绝相册», .«拒绝媒体影音权限»] }]

-- 肖像 · 上传图片，使用AI生图或使用AI特效或使用AI生视频或使用一键美颜时，平台对应的效果为服务端把图片转译为形状色彩数值等
def paragraph_2013 : Clause :=
  clause 2013 "@2013" "51ddf3b9e11577c6" [
    express .provider .effect .user [.«服务端把图片转译为形状色彩数值等»]
      { required := [.«上传图片»],
        alternatives := [.«使用AI生图», .«使用AI特效», .«使用AI生视频», .«使用一键美颜»] },
    express .provider .ban .user [.«提取存储人脸特征», .«将照片用作未授权用途»]
      { required := [.«上传图片»],
        alternatives := [.«使用AI生图», .«使用AI特效», .«使用AI生视频», .«使用一键美颜»] }]

-- 灵感 · 用户可发布创作至灵感社区、浏览评论分享点赞他人作品
def paragraph_2190 : Clause :=
  clause 2190 "@2190" "97aa2bf078fe5884" [
    express .user .permission .provider [.«发布创作至灵感社区», .«浏览评论分享点赞他人作品»],
    express .provider .effect .user [.«公开昵称头像关注粉丝获赞用量点赞记录»] { required := [.«发布至灵感社区»] },
    express .provider .effect .user [.«依法根据网络地址推断显示地区级城市»] { required := [.«评论他人内容»] },
    express .provider .effect .user [.«收集浏览点赞分享等日志用于统计改善»] { required := [.«社区浏览点赞评论分享»] }]

-- 活动 · 参加运营活动时，平台可能依页面收集姓名联系方式供联系验资发奖
def paragraph_2505 : Clause :=
  clause 2505 "@2505" "bd70b8391912eeec" [
    express .provider .possibility .user [.«依页面收集姓名联系方式供联系验资发奖»] { required := [.«参加运营活动»] },
    express .user .noDuty .provider [.«提供活动资料»] { excluded := [.«参加运营活动»] },
    express .user .possibility .provider [.«获奖励受影响»] { required := [.«参加运营活动», .«拒供活动资料»] }]

-- 购买 · 购买积分创作权益时，平台对应的效果为收集订单完成支付
def paragraph_2671 : Clause :=
  clause 2671 "@2671" "08b00954c215913f" [
    express .provider .effect .user [.«收集订单完成支付»] { required := [.«购买积分创作权益»] },
    express .external .effect .provider [.«收集订单完成支付»]
      { required := [.«购买积分创作权益»] }]
    (needs := ["第三条支付服务"])

-- 客服 · 联系客服或运营时，平台可能要求必要账号设备日志验身排查及保存沟通资料
def paragraph_2810 : Clause :=
  clause 2810 "@2810" "5a05971e3fb37b7f" [
    express .provider .possibility .user [.«要求必要账号设备日志验身排查及保存沟通资料»] { required := [.«联系客服或运营»] },
    express .provider .effect .user [.«使用账号和订单信息»]
      { alternatives := [.«咨询具体订单», .«投诉具体订单», .«建议具体订单»] }]

-- 智能 · 平台对应的效果为深度学习问答语音并将沟通资料去标识、按记录改进智能客服
def paragraph_3023 : Clause :=
  clause 3023 "@3023" "ce20325525895a5b" [
    express .provider .effect .user [.«深度学习问答语音并将沟通资料去标识», .«按记录改进智能客服»],
    express .provider .effect .user [.«用沟通资料训练智能客服»] { required := [.«已去标识化», .«无法识别身份»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] }]

-- 通知 · 平台可能经联系方式发送多类通知、短信电话推送服务活动商业信息
def paragraph_3184 : Clause :=
  clause 3184 "@3184" "dab359820bbcadc7" [
    express .provider .possibility .user [.«经联系方式发送多类通知», .«短信电话推送服务活动商业信息»],
    express .user .permission .provider [.«经短信或邮件退订关闭商业信息»]]

-- 应用 · 平台对应的效果为客户端推送通知
def paragraph_3360 : Clause :=
  clause 3360 "@3360" "1dc5dfe4f7a8a333" [
    express .provider .effect .user [.«客户端推送通知»],
    express .user .permission .provider [.«设备设置开关通知»]]

-- 营销 · 参加营销活动时，平台可能收集昵称头像联系浏览等供报名抽奖兑奖
def paragraph_3440 : Clause :=
  clause 3440 "@3440" "5f3e3dbe2b7f0466" [
    express .provider .possibility .user [.«收集昵称头像联系浏览等供报名抽奖兑奖»] { required := [.«参加营销活动»] },
    express .provider .duty .user [.«另告具体范围并征得同意»] { required := [.«参加营销活动»] }]

-- 联合 · 联合活动且已获同意时，平台对应的效果为与合办方共享必要信息或绑账号或同步进度
def paragraph_3549 : Clause :=
  clause 3549 "@3549" "e59b1655e4f7e238" [
    express .provider .effect .user [.«与合办方共享必要信息或绑账号或同步进度»] { required := [.«联合活动», .«已获同意»] }]

-- 剪贴 · 分享链接或接收分享链接时，平台对应的效果为读取剪贴板判断口令分享码链接
def paragraph_3685 : Clause :=
  clause 3685 "@3685" "ae3308bc6439da4d" [
    express .provider .effect .user [.«读取剪贴板判断口令分享码链接»] { alternatives := [.«分享链接», .«接收分享链接»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出造点相关指令»] },
    express .provider .ban .user [.«收集存储剪贴板其他信息»]]

-- 风控 · 平台对应的效果为收集设备网络传感器运营商广播组件等信息
def paragraph_3841 : Clause :=
  clause 3841 "@3841" "30148931d71aa684" [
    express .provider .effect .user [.«收集设备网络传感器运营商广播组件等信息»],
    express .group .effect .provider [.«收集设备网络传感器运营商广播组件等信息»],
    express .provider .possibility .user [.«结合会员交易日志和合法共享信息风控核验»],
    express .provider .duty .user [.«依法采取必要记录审计分析处置措施»]]

-- 权限 · 使用造点应用时，平台对应的效果为申请调用系统权限
def paragraph_4366 : Clause :=
  clause 4366 "@4366" "81d4fa13c5e5d76e" [
    express .provider .effect .user [.«申请调用系统权限»] { required := [.«使用造点应用»] },
    express .user .effect .provider [.«可用其他方式使用基本功能»] { required := [.«拒开权限»] },
    express .user .permission .provider [.«设备与隐私设置按项管理权限»],
    express .provider .ban .user [.«继续依该权限收集使用»] { required := [.«关闭权限»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«关闭权限»] }]

-- 清单 · 下列为应用权限使用场景及目的
def paragraph_4563 : Clause :=
  clause 4563 "@4563" "8fcf36ee3137797e" [] (reason := "下列为应用权限使用场景及目的")

-- 表头 · 依次列名描述场景用途和平台
def paragraph_4591 : Clause :=
  clause 4591 "@4591" "787d6d240e511259" [] (sources := [4563]) (reason := "依次列名描述场景用途和平台")

-- 相机 · 安卓或苹果应用时，平台对应的效果为为图视频生成客服和头像申请拍摄权限
def paragraph_4614 : Clause :=
  clause 4614 "@4614" "7e4983b3f9e740ea" [
    express .provider .effect .user [.«为图视频生成客服和头像申请拍摄权限»]
      { required := [.«安卓或苹果应用»] }] (sources := [4563])

-- 音频 · 安卓应用时，平台对应的效果为为上传至生图视频客服反馈头像申请媒体读取
def paragraph_4676 : Clause :=
  clause 4676 "@4676" "ad6bf51519f2874a" [
    express .provider .effect .user [.«为上传至生图视频客服反馈头像申请媒体读取»]
      { required := [.«安卓应用»] }] (sources := [4563])

-- 视频 · 列读取视频权限，其他列空白，与上行合并关系按原表核对
def paragraph_4762 : Clause :=
  clause 4762 "@4762" "b565199e34d96b01" [] (sources := [4563]) (reason := "列读取视频权限，其他列空白，与上行合并关系按原表核对")

-- 图片 · 列读取相册权限，其他列未重复平台目的
def paragraph_4791 : Clause :=
  clause 4791 "@4791" "4fcacf5820d19b47" [] (sources := [4563]) (reason := "列读取相册权限，其他列未重复平台目的")

-- 保存 · 苹果应用时，平台对应的效果为申请添加相册供保存生成图视频
def paragraph_4821 : Clause :=
  clause 4821 "@4821" "16cd0d13dda1bd48" [
    express .provider .effect .user [.«申请添加相册供保存生成图视频»]
      { required := [.«苹果应用»] }] (sources := [4563])

-- 读取 · 平台对应的效果为申请相册读取供本地上传图视频生成编辑
def paragraph_4902 : Clause :=
  clause 4902 "@4902" "c6f5fa8c03f4ab9e" [
    express .provider .effect .user [.«申请相册读取供本地上传图视频生成编辑»]] (sources := [4563])

-- 语音 · 安卓或苹果应用时，平台对应的效果为申请麦克风以输入创作指令
def paragraph_4979 : Clause :=
  clause 4979 "@4979" "83ed776203869055" [
    express .provider .effect .user [.«申请麦克风以输入创作指令»]
      { required := [.«安卓或苹果应用»] }] (sources := [4563])

-- 悬浮 · 安卓或苹果应用时，平台对应的效果为申请系统设置开悬浮窗快捷启动
def paragraph_5016 : Clause :=
  clause 5016 "@5016" "80a7fd597a5717ab" [
    express .provider .effect .user [.«申请系统设置开悬浮窗快捷启动»]
      { required := [.«安卓或苹果应用»] }] (sources := [4563])

-- 消息 · 安卓或苹果应用时，平台对应的效果为申请通知推送服务消息
def paragraph_5064 : Clause :=
  clause 5064 "@5064" "2b95a2a1f9781283" [
    express .provider .effect .user [.«申请通知推送服务消息»]
      { required := [.«安卓或苹果应用»] }] (sources := [4563])

-- 剪贴 · 复制他人分享链接且安卓或苹果应用时，平台对应的效果为读剪贴板便于打开链接
def paragraph_5102 : Clause :=
  clause 5102 "@5102" "d072e81077590a80" [
    express .provider .effect .user [.«读剪贴板便于打开链接»] { required := [.«复制他人分享链接», .«安卓或苹果应用»] },
    express .provider .ban .user [.«上传不符特定规则链接或剪贴板全部内容»]] (sources := [4563])

-- 标识 · 苹果应用时，平台对应的效果为获取IDFA供统计分析安全
def paragraph_5193 : Clause :=
  clause 5193 "@5193" "411cde27692fa223" [
    express .provider .effect .user [.«获取IDFA供统计分析安全»]
      { required := [.«苹果应用»] }] (sources := [4563])

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_5248 : Clause :=
  clause 5248 "@5248" "54fb2286f2399bff" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 他人 · AI创作或灵感发布含他人个人信息时，用户应确保已获合法授权
def paragraph_5512 : Clause :=
  clause 5512 "1" "d7511dfa5fe48e49" [
    express .user .duty .provider [.«确保已获合法授权»] { required := [.«AI创作或灵感发布含他人个人信息»] }]

-- 新用 · 改作政策未列用途或改变收集特定目的时，平台应事先获同意
def paragraph_5589 : Clause :=
  clause 5589 "2" "16c656e220134f12" [
    express .provider .duty .user [.«事先获同意»] { alternatives := [.«改作政策未列用途», .«改变收集特定目的»] }]

-- 抽样 · 安全加密且严格去标识化且无法重新识别特定个人时，平台可能随机抽取部分收集信息作机器学习训练分析改善体验辅助决策
def paragraph_5651 : Clause :=
  clause 5651 "3" "dcccfce5b1cdcbcf" [
    express .provider .possibility .user [.«随机抽取部分收集信息作机器学习训练分析改善体验辅助决策»]
      { required := [.«安全加密», .«严格去标识化», .«无法重新识别特定个人»] },
    express .user .permission .provider [.«依第八条联系要求撤回训练优化»]
      { required := [.«不愿数据用于训练优化»] }]
    (needs := ["第八条"])

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_5877 : Clause :=
  clause 5877 "@5877" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_5896 : Clause :=
  clause 5896 "1)" "04c38e0357c63829" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [5877])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_5948 : Clause :=
  clause 5948 "2)" "032cec4dfd1355d4" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [5877])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_5999 : Clause :=
  clause 5999 "3)" "d80adf539a5f4c98" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [5877])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_6097 : Clause :=
  clause 6097 "@6097" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_6151 : Clause :=
  clause 6151 "@6151" "acd8d3658264c4a1" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .effect .user [.«将文本参考图预置指令供小船创意造图»] { required := [.«网站选择Midjourney模型»] },
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_6464 : Clause :=
  clause 6464 "@6464" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 支付 · 用户可选择支付宝或微信支付
def paragraph_6557 : Clause :=
  clause 6557 "@6557" "d9e6267bb6ead64d" [
    express .user .permission .provider [.«选择支付宝或微信支付»],
    express .provider .effect .user [.«安全共享部分账号支付安全设备及反洗钱必要信息»] { required := [.«完成支付»] }]

-- 安全 · 保障用户安全时，第三方可能使用必要设备账号日志
def paragraph_6667 : Clause :=
  clause 6667 "2).A" "0d96416dfe05e0b4" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障用户安全»] }]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_6741 : Clause :=
  clause 6741 "2).B" "c558c1d567c5d8b1" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 支持 · 平台可能委托其他基础设施分析客服等支持方
def paragraph_6819 : Clause :=
  clause 6819 "@6819" "1585d55a27671b17" [
    express .provider .possibility .user [.«委托其他基础设施分析客服等支持方»]]

-- 接入 · 平台对应的效果为嵌入SDK等
def paragraph_6894 : Clause :=
  clause 6894 "@6894" "60569fc4c1a42cc2" [
    express .provider .effect .user [.«嵌入SDK等»],
    express .provider .duty .user [.«安全检测接口和SDK并约定严格保护»] { required := [.«接入授权合作程序»] }]

-- 详情 · 用户可查接入SDK详情
def paragraph_7052 : Clause :=
  clause 7052 "@7052" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查接入SDK详情»]] (needs := ["SDK详情"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_7078 : Clause :=
  clause 7078 "@7078" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_7190 : Clause :=
  clause 7190 "@7190" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_7213 : Clause :=
  clause 7213 "1@7213" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [7190])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_7252 : Clause :=
  clause 7252 "2@7252" "ada1ef2eed50e0d8" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [7190])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_7355 : Clause :=
  clause 7355 "@7355" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_7473 : Clause :=
  clause 7473 "@7473" "38ed4577fd488d5f" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_7528 : Clause :=
  clause 7528 "1@7528" "2e637871de407d5e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«按选择向提供者或市场运营者共享订单交易必要信息»]
      { required := [.«购买创作权益»] }] (sources := [7473])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_7635 : Clause :=
  clause 7635 "2@7635" "7f972848817e1004" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [7473])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_7720 : Clause :=
  clause 7720 "3@7720" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [7473])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_7762 : Clause :=
  clause 7762 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [7473])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_7799 : Clause :=
  clause 7799 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [7473])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_7867 : Clause :=
  clause 7867 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [7473])

-- 权利 · 用户可查管信息
def paragraph_7889 : Clause :=
  clause 7889 "@7889" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_7944 : Clause :=
  clause 7944 "@7944" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 编辑 · 已登录时，用户可设置修改头像昵称性别绑定手机等
def paragraph_7967 : Clause :=
  clause 7967 "1@7967" "2aa441ba67146982" [
    express .user .permission .provider [.«设置修改头像昵称性别绑定手机等»]
      { required := [.«已登录»] }] (sources := [7944])

-- 记录 · 已登录时，用户可查删AI创作记录
def paragraph_8012 : Clause :=
  clause 8012 "2@8012" "95854bd8fb8b7545" [
    express .user .permission .provider [.«查删AI创作记录»] { required := [.«已登录»] }] (sources := [7944])

-- 客服 · 已登录时，用户可通过我的联系客服
def paragraph_8055 : Clause :=
  clause 8055 "3@8055" "42d65476b66eaa43" [
    express .user .permission .provider [.«通过我的联系客服»] { required := [.«已登录»] }] (sources := [7944])

-- 复制 · 用户可复制个人信息
def paragraph_8088 : Clause :=
  clause 8088 "@8088" "52fd8ba5e4739237" [
    express .user .permission .provider [.«复制个人信息»]]

-- 复制 · 仅写我的设置入口，未写到导出完成
def paragraph_8105 : Clause :=
  clause 8105 "1@8105" "842986a2d7789e31" [
    express .user .permission .provider [.«通过我的设置操作»]] (sources := [8088])

-- 其他 · 用户可按查改路径查询复制
def paragraph_8122 : Clause :=
  clause 8122 "2@8122" "354ac6c26d976223" [
    express .user .permission .provider [.«按查改路径查询复制»]] (sources := [8088, 7944])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_8168 : Clause :=
  clause 8168 "@8168" "fcd0c981c36f233d" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [7944])

-- 申请 · 具备下列请求事由时，用户可客服请求删除
def paragraph_8217 : Clause :=
  clause 8217 "@8217" "a235b1af1d9e5ed7" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«具备下列请求事由»] }]

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_8250 : Clause :=
  clause 8250 "1@8250" "caef760178fbcb9f" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [8217])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_8273 : Clause :=
  clause 8273 "2@8273" "86ee20516d62ce83" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [8217])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_8303 : Clause :=
  clause 8303 "3@8303" "855a4b34b714ba51" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [8217])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_8330 : Clause :=
  clause 8330 "4@8330" "1e6d64780b33c99f" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [8217])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_8364 : Clause :=
  clause 8364 "5@8364" "35985d9700ac5ce5" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [8217])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_8393 : Clause :=
  clause 8393 "5@8393" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_8471 : Clause :=
  clause 8471 "5@8471" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围
def paragraph_8579 : Clause :=
  clause 8579 "@8579" "7d930ac2c42c153c" [
    express .user .permission .provider [.«改变或撤回授权范围»]]

-- 绑定 · 用户可管理手机号支付宝淘宝等账号绑定
def paragraph_8612 : Clause :=
  clause 8612 "1@8612" "734e254ef2df8c04" [
    express .user .permission .provider [.«管理手机号支付宝淘宝等账号绑定»]] (sources := [8579])

-- 系统 · 用户可隐私设置按项管理权限
def paragraph_8656 : Clause :=
  clause 8656 "2@8656" "c3aecdc56c8a5145" [
    express .user .permission .provider [.«隐私设置按项管理权限»]] (sources := [8579])

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_8701 : Clause :=
  clause 8701 "2@8701" "35406cd33b59528d" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [8579])

-- 注销 · 用户可申请注销账号
def paragraph_8875 : Clause :=
  clause 8875 "@8875" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 自助 · 用户可头像账户申诉注销安全下提交注销申请
def paragraph_8894 : Clause :=
  clause 8894 "1@8894" "ce5fc4c0389ba993" [
    express .user .permission .provider [.«头像账户申诉注销安全下提交注销申请»]] (sources := [8875])

-- 客服 · 无法自助注销时，用户可联系客服申请注销
def paragraph_8929 : Clause :=
  clause 8929 "2@8929" "cecacd4264c04293" [
    express .user .permission .provider [.«联系客服申请注销»] { required := [.«无法自助注销»] },
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»] { required := [.«主动注销完成»] },
    express .provider .duty .user [.«匿名化或仅存储保护»]
      { required := [.«主动注销完成», .«技术难以删除»],
        excluded := [.«法规另定»] }] (sources := [8875])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_9106 : Clause :=
  clause 9106 "@9106" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_9181 : Clause :=
  clause 9181 "@9181" "45ed2a2c5566ee77" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«及时响应并十五天内回复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_9299 : Clause :=
  clause 9299 "@9299" "482042af36b1c3c2" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_9379 : Clause :=
  clause 9379 "@9379" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次重复超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 期限 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_9537 : Clause :=
  clause 9537 "@9537" "b0f346c22aa9b848" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] }]

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_9602 : Clause :=
  clause 9602 "1@9602" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [9537])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_9642 : Clause :=
  clause 9642 "2@9642" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [9537])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_9662 : Clause :=
  clause 9662 "3@9662" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [9537])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_9678 : Clause :=
  clause 9678 "4@9678" "781f44f14832dd59" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [9537])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_9706 : Clause :=
  clause 9706 "4@9706" "f818a7e07492a920" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_9750 : Clause :=
  clause 9750 "@9750" "cc48f191d6538fb8" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_9848 : Clause :=
  clause 9848 "@9848" "5146d5586255c260" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已建全周期体系与专门机构负责人及培训
def paragraph_10052 : Clause :=
  clause 10052 "@10052" "e1ba751716b854a4" [
    express .provider .effect .user [.«说明已建全周期体系与专门机构负责人及培训»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_10207 : Clause :=
  clause 10207 "@10207" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 保护 · 用户被建议灵感互动保护信息不轻易向陌生人泄露
def paragraph_10479 : Clause :=
  clause 10479 "@10479" "947ce6af63b29d32" [
    express .user .advice .provider [.«灵感互动保护信息不轻易向陌生人泄露»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联络客服
def paragraph_10562 : Clause :=
  clause 10562 "@10562" "1892f8f63b2cb276" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心信息泄露»] },
    express .user .permission .provider [.«自助解换绑召回密码申诉投诉举报»]]

-- 修订 · 新服务及流程变化时，平台可能更新政策并适当提醒
def paragraph_10692 : Clause :=
  clause 10692 "@10692" "732f7b11446c518a" [
    express .provider .possibility .user [.«更新政策并适当提醒»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应再次显著通知并依法征同意
def paragraph_10835 : Clause :=
  clause 10835 "@10835" "0535f9deaa81fa59" [
    express .provider .duty .user [.«再次显著通知并依法征同意»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_10911 : Clause :=
  clause 10911 "@10911" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_10929 : Clause :=
  clause 10929 "1@10929" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [10911])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_10977 : Clause :=
  clause 10977 "2@10977" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [10911])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_11023 : Clause :=
  clause 11023 "3@11023" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [10911])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_11047 : Clause :=
  clause 11047 "4@11047" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [10911])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_11071 : Clause :=
  clause 11071 "5@11071" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [10911])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_11101 : Clause :=
  clause 11101 "6@11101" "464d079b69db2aa9" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [10911])

-- 年龄 · 平台对应的效果为无明显未成年人功能且一般无法识别年龄
def paragraph_11143 : Clause :=
  clause 11143 "@11143" "12aa983364dd239e" [
    express .provider .effect .user [.«无明显未成年人功能且一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»],
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注授权情况有疑问联系保护专职部门
def paragraph_11389 : Clause :=
  clause 11389 "@11389" "c449f9707895b7dc" [
    express .guardian .advice .provider [.«关注授权情况有疑问联系保护专职部门»]]

-- 联系 · 通过所列途径提出相关请求时，平台应及时响应且十五天内回复
def paragraph_11472 : Clause :=
  clause 11472 "@11472" "ac4c87cd8ac8a292" [
    express .provider .duty .user [.«及时响应且十五天内回复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_11509 : Clause :=
  clause 11509 "1@11509" "59af6800b370e364" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [11472])

-- 邮件 · 用户可联系保护负责人
def paragraph_11546 : Clause :=
  clause 11546 "2@11546" "a60eba41c56fde22" [
    express .user .permission .provider [.«联系保护负责人»],
    express .user .duty .provider [.«注明与造点产品应用有关并说明事实»] { required := [.«联系保护负责人»] },
    express .provider .effect .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] }] (sources := [11472])

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_11710 : Clause :=
  clause 11710 "2@11710" "3d9da4b3e59c348b" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { required := [.«不满意回复»] }] (sources := [11472])

-- 形态 · 造点域名网站及苹果安卓应用
def paragraph_11789 : Clause :=
  clause 11789 "@11789" "4a92964e78b276a5" [] (reason := "造点域名网站及苹果安卓应用")

-- 主体 · 定义列广州市动悦信息技术有限公司，引言写广州动悦信息技术有限公司
def paragraph_11847 : Clause :=
  clause 11847 "@11847" "e459c3a00ed81231" [] (reason := "定义列广州市动悦信息技术有限公司，引言写广州动悦信息技术有限公司")

-- 关联 · 以阿里巴巴集团控股有限公司最新上市年报披露为准
def paragraph_11917 : Clause :=
  clause 11917 "@11917" "6ad0168b642c9e92" [] (reason := "以阿里巴巴集团控股有限公司最新上市年报披露为准")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_11991 : Clause :=
  clause 11991 "@11991" "a320eff9a647cc7a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_12043 : Clause :=
  clause 12043 "@12043" "5623ad95c633e347" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_12157 : Clause :=
  clause 12157 "@12157" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含各标识符设备软件硬件网络含无线地址传感器等
def paragraph_12174 : Clause :=
  clause 12174 "@12174" "dbbe8d952995852b" [] (reason := "含各标识符设备软件硬件网络含无线地址传感器等")

-- 日志 · 含浏览点击搜索点赞收藏分享发布及网络时间等
def paragraph_12402 : Clause :=
  clause 12402 "@12402" "cdb92e89b9c31cc8" [] (reason := "含浏览点击搜索点赞收藏分享发布及网络时间等")

-- 去标识 · 无额外信息时无法识别
def paragraph_12481 : Clause :=
  clause 12481 "@12481" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_12524 : Clause :=
  clause 12524 "@12524" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-zaodian-privacy-cn-d6cf55fa6e68347a"
  operator := "广州市动悦信息技术有限公司（定义，引言作广州动悦信息技术有限公司）"
  clauses := [
    paragraph_52, paragraph_269, paragraph_419, paragraph_653,
    paragraph_820, paragraph_922, paragraph_1014, paragraph_1113,
    paragraph_1381, paragraph_1566, paragraph_1716, paragraph_1887,
    paragraph_2013, paragraph_2190, paragraph_2505, paragraph_2671,
    paragraph_2810, paragraph_3023, paragraph_3184, paragraph_3360,
    paragraph_3440, paragraph_3549, paragraph_3685, paragraph_3841,
    paragraph_4366, paragraph_4563, paragraph_4591, paragraph_4614,
    paragraph_4676, paragraph_4762, paragraph_4791, paragraph_4821,
    paragraph_4902, paragraph_4979, paragraph_5016, paragraph_5064,
    paragraph_5102, paragraph_5193, paragraph_5248, paragraph_5512,
    paragraph_5589, paragraph_5651, paragraph_5877, paragraph_5896,
    paragraph_5948, paragraph_5999, paragraph_6097, paragraph_6151,
    paragraph_6464, paragraph_6557, paragraph_6667, paragraph_6741,
    paragraph_6819, paragraph_6894, paragraph_7052, paragraph_7078,
    paragraph_7190, paragraph_7213, paragraph_7252, paragraph_7355,
    paragraph_7473, paragraph_7528, paragraph_7635, paragraph_7720,
    paragraph_7762, paragraph_7799, paragraph_7867, paragraph_7889,
    paragraph_7944, paragraph_7967, paragraph_8012, paragraph_8055,
    paragraph_8088, paragraph_8105, paragraph_8122, paragraph_8168,
    paragraph_8217, paragraph_8250, paragraph_8273, paragraph_8303,
    paragraph_8330, paragraph_8364, paragraph_8393, paragraph_8471,
    paragraph_8579, paragraph_8612, paragraph_8656, paragraph_8701,
    paragraph_8875, paragraph_8894, paragraph_8929, paragraph_9106,
    paragraph_9181, paragraph_9299, paragraph_9379, paragraph_9537,
    paragraph_9602, paragraph_9642, paragraph_9662, paragraph_9678,
    paragraph_9706, paragraph_9750, paragraph_9848, paragraph_10052,
    paragraph_10207, paragraph_10479, paragraph_10562, paragraph_10692,
    paragraph_10835, paragraph_10911, paragraph_10929, paragraph_10977,
    paragraph_11023, paragraph_11047, paragraph_11071, paragraph_11101,
    paragraph_11143, paragraph_11389, paragraph_11472, paragraph_11509,
    paragraph_11546, paragraph_11710, paragraph_11789, paragraph_11847,
    paragraph_11917, paragraph_11991, paragraph_12043, paragraph_12157,
    paragraph_12174, paragraph_12402, paragraph_12481, paragraph_12524]

end Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa
