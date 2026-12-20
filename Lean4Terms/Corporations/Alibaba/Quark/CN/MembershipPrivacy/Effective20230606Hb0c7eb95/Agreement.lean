import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95

open Lean4Terms.Agreements

-- 目的 · 平台应依法采取安全保护措施
def paragraph_50 : Clause :=
  clause 50 "@50" "1589a62bc1145a52" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解重点条款并同意后使用
def paragraph_260 : Clause :=
  clause 260 "@260" "5a2ea1e9986449f3" [
    express .user .duty .provider [.«先细读理解重点条款并同意后使用»],
    express .provider .effort .user [.«通俗解释术语»],
    express .provider .duty .user [.«即时告知及更新说明用途范围方式»] { required := [.«特定场景»] },
    express .parties .effect .provider [.«即时告知和更新说明并入同效»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 同意 · 用户对应的效果为同意仅及必要信息处理
def paragraph_515 : Clause :=
  clause 515 "@515" "0baa0f58a2786f37" [
    express .user .effect .provider [.«同意仅及必要信息处理»],
    express .provider .duty .user [.«依实际使用单独征得同意»]
      { alternatives := [.«开启附加功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 范围 · 双方对应的效果为适用于网站应用小程序及未来形态
def paragraph_759 : Clause :=
  clause 759 "@759" "d94135f192e76b0b" [
    express .parties .effect .provider [.«适用于网站应用小程序及未来形态»],
    express .parties .effect .provider [.«适用相应隐私政策»]
      { required := [.«产品或服务有单独隐私政策»] }]
    (needs := ["书旗隐私政策等"])

-- 外部 · 排除本政策已说明活动时，双方对应的效果为其他第三方服务适用另行说明规则
def paragraph_876 : Clause :=
  clause 876 "@876" "8ec26fba34674cc8" [
    express .parties .effect .provider [.«其他第三方服务适用另行说明规则»]
      { excluded := [.«本政策已说明活动»] }]
    (needs := ["第三方个人信息规则"])

-- 分类 · 收集分基本必要和附加可选两类
def paragraph_961 : Clause :=
  clause 961 "@961" "0fc8d9b5352f63e4" [] (reason := "收集分基本必要和附加可选两类")

-- 必要 · 提供基本功能或履行法定义务时，用户应授权收集使用必要信息
def paragraph_1006 : Clause :=
  clause 1006 "1" "aad2143704cb04c8" [
    express .user .duty .provider [.«授权收集使用必要信息»] { alternatives := [.«提供基本功能», .«履行法定义务»] },
    express .user .effect .provider [.«无法正常使用相应服务»] { required := [.«拒供必要信息»] }] (sources := [961])

-- 可选 · 用户可单独选择是否同意附加功能信息收集使用
def paragraph_1093 : Clause :=
  clause 1093 "2" "8ef938b182808428" [
    express .user .permission .provider [.«单独选择是否同意附加功能信息收集使用»],
    express .user .effect .provider [.«无法正常使用或达到预期效果且基本功能不受影响»]
      { required := [.«拒供附加信息»] }] (sources := [961])

-- 差异 · 双方对应的效果为功能与收集类型范围依具体产品功能
def paragraph_1194 : Clause :=
  clause 1194 "2@1194" "d8b0a6a3eb3d02ae" [
    express .parties .effect .provider [.«功能与收集类型范围依具体产品功能»]]

-- 引入 · 下列为具体服务场景
def paragraph_1326 : Clause :=
  clause 1326 "2@1326" "a7519d2fe8f88c6e" [] (reason := "下列为具体服务场景")

-- 账号 · 创建夸克账号时，用户应至少提供手机号
def paragraph_1374 : Clause :=
  clause 1374 "@1374" "21705f764a993540" [
    express .user .duty .provider [.«至少提供手机号»] { required := [.«创建夸克账号»] },
    express .user .effect .provider [.«无法注册仅能浏览搜索»] { required := [.«拒供手机号»] },
    express .user .permission .provider [.«以淘宝支付宝微博微信QQ等第三方登录»],
    express .provider .effect .user [.«按授权页收集昵称头像等»] { required := [.«第三方账号登录»] }]

-- 核验 · 平台可能据所供信息核验身份
def paragraph_1547 : Clause :=
  clause 1547 "@1547" "894ab74898d14369" [
    express .provider .possibility .user [.«据所供信息核验身份»],
    express .provider .permission .user [.«自支付宝获取必要认证信息»] { required := [.«依法需确定身份»] }]

-- 附加 · 用户可完善头像昵称手机号星座等
def paragraph_1698 : Clause :=
  clause 1698 "@1698" "d555d432ff5e04cc" [
    express .user .permission .provider [.«完善头像昵称手机号星座等»],
    express .user .possibility .provider [.«更便捷找回账号»] { required := [.«已绑有效手机淘宝支付宝等»] }]

-- 绑定 · 用户可经账号与安全管理绑定
def paragraph_1809 : Clause :=
  clause 1809 "@1809" "fab46ddb52d81ab1" [
    express .user .permission .provider [.«经账号与安全管理绑定»],
    express .user .permission .provider [.«参加活动领券及便捷提现»] { required := [.«已绑淘宝支付宝»] },
    express .user .effect .provider [.«相关服务不可用其他不受影响»] { required := [.«未绑定淘宝支付宝»] }]

-- 授权 · 单独同意时，平台可能向第三方提供账户信息供注册登录
def paragraph_1930 : Clause :=
  clause 1930 "@1930" "6d3a8b4577ae73f3" [
    express .provider .possibility .user [.«向第三方提供账户信息供注册登录»] { required := [.«单独同意»] },
    express .provider .possibility .user [.«获取第三方账号信息并绑定»] { required := [.«单独同意»] },
    express .provider .duty .user [.«仅按单独同意范围使用»]]

-- 身份 · 使用特定需验身功能时，平台对应的效果为收集相关信息验身
def paragraph_2103 : Clause :=
  clause 2103 "@2103" "360fb439f2d8689a" [
    express .provider .effect .user [.«收集相关信息验身»] { required := [.«使用特定需验身功能»] }]

-- 找回 · 本项明写淘宝平台账户，未改作夸克号
def paragraph_2184 : Clause :=
  clause 2184 "@2184" "48ccc151cd245233" [
    express .provider .possibility .user [.«收集姓名证件号等验身找回淘宝平台账户»]
      { required := [.«使用找回会员账号功能»] }] (sources := [2103])

-- 实名 · 使用需身份认证的功能服务时，用户应提供真实身份信息并授权可信机构核验或取得支付宝认证信息
def paragraph_2258 : Clause :=
  clause 2258 "@2258" "47fc22075414af02" [
    express .user .duty .provider [.«提供真实身份信息并授权可信机构核验或取得支付宝认证信息»]
      { required := [.«使用需身份认证的功能服务»] },
    express .provider .duty .user [.«依法记录保存认证信息及结果»] { required := [.«进行认证»] },
    express .provider .ban .user [.«将认证信息用于认证和法定以外用途»] { excluded := [.«明示授权»] },
    express .provider .effect .user [.«查询绑定支付宝实名状态»]
      { required := [.«参与促销互动活动»] }] (sources := [2103])

-- 搜索 · 使用夸克搜索时，平台对应的效果为收集搜索浏览内容图片语音时间次数、部分本地暂存搜索记录日志并可展示
def paragraph_2618 : Clause :=
  clause 2618 "@2618" "fd37d340369cf505" [
    express .provider .effect .user [.«收集搜索浏览内容图片语音时间次数», .«部分本地暂存搜索记录日志并可展示»]
      { required := [.«使用夸克搜索»] }]

-- 权限 · 唤起拍照或语音搜索时，平台对应的效果为调用相机相册读取或麦克风权限
def paragraph_2754 : Clause :=
  clause 2754 "@2754" "432f7c83307bd5ba" [
    express .provider .effect .user [.«调用相机相册读取或麦克风权限»] { required := [.«唤起拍照或语音搜索»] },
    express .provider .ban .user [.«调用相机相册读取或麦克风权限»] { excluded := [.«唤起拍照或语音搜索»] },
    express .user .effect .provider [.«无法唤起对应服务不影响其他功能»]
      { alternatives := [.«拒绝相机», .«拒绝相册», .«拒绝麦克风»] }]

-- 存储 · 使用服务时，平台对应的效果为为识别异常适配展示基础运营需存储读写
def paragraph_2911 : Clause :=
  clause 2911 "@2911" "8722c201a8497a32" [
    express .provider .effect .user [.«为识别异常适配展示基础运营需存储读写»] { required := [.«使用服务»] }]

-- 画像 · 平台对应的效果为收集设备及日志提取偏好画像供展示推送
def paragraph_3004 : Clause :=
  clause 3004 "@3004" "769493bb8501a02f" [
    express .provider .effect .user [.«收集设备及日志提取偏好画像供展示推送»],
    express .provider .possibility .user [.«推送商业广告»]]

-- 无痕 · 使用无痕模式时，平台对应的效果为仍收集设备信息服务日志
def paragraph_3097 : Clause :=
  clause 3097 "@3097" "02b4b4733d2557a2" [
    express .provider .effect .user [.«仍收集设备信息服务日志»] { required := [.«使用无痕模式»] },
    express .provider .effect .user [.«全清搜索浏览历史及Cookie本地缓存»]
      { alternatives := [.«退出无痕模式», .«重启后结束无痕»] }]

-- 优化 · 平台对应的效果为使用上述信息改进优化功能
def paragraph_3195 : Clause :=
  clause 3195 "@3195" "997310b461c8189f" [
    express .provider .effect .user [.«使用上述信息改进优化功能»]] (sources := [3004, 3097])

-- 推荐 · 平台对应的效果为结合浏览搜索设备位置及授权信息个性化推荐、提供非个性化展示与搜索结果
def paragraph_3235 : Clause :=
  clause 3235 "@3235" "b5dab9a3d76e1b97" [
    express .provider .effect .user [.«结合浏览搜索设备位置及授权信息个性化推荐», .«提供非个性化展示与搜索结果»]]

-- 路径 · 用户可管理个性化推荐
def paragraph_3373 : Clause :=
  clause 3373 "@3373" "37e426b43b938d20" [
    express .user .permission .provider [.«管理个性化推荐»]]

-- 广告 · 用户可隐私设置管理个性化广告
def paragraph_3393 : Clause :=
  clause 3393 "3(1)" "5c632e71e4da9d18" [
    express .user .permission .provider [.«隐私设置管理个性化广告»]] (sources := [3373])

-- 内容 · 用户可隐私设置管理个性化内容
def paragraph_3445 : Clause :=
  clause 3445 "3(2)" "3c761c2207c5fca8" [
    express .user .permission .provider [.«隐私设置管理个性化内容»]] (sources := [3373])

-- 短信 · 用户可回复或其他方式退订关闭短信推送
def paragraph_3497 : Clause :=
  clause 3497 "3(3)" "0ebc7f7bfdb47ddc" [
    express .user .permission .provider [.«回复或其他方式退订关闭短信推送»]] (sources := [3373])

-- 发布 · 发布内容或评论或提问或回答时，平台对应的效果为展示昵称头像和发布内容
def paragraph_3578 : Clause :=
  clause 3578 "1(1)" "4b3b0e500c47bda8" [
    express .provider .effect .user [.«展示昵称头像和发布内容»]
      { alternatives := [.«发布内容», .«评论», .«提问», .«回答»] }]

-- 图像 · 上传图片或发布音视频时，平台对应的效果为请求相机相册存储读写及麦克风
def paragraph_3630 : Clause :=
  clause 3630 "1(2)" "39ec11e30951587e" [
    express .provider .effect .user [.«请求相机相册存储读写及麦克风»] { alternatives := [.«上传图片», .«发布音视频»] },
    express .user .effect .provider [.«对应功能不可用但其他功能不受影响»]
      { required := [.«拒绝所需授权»],
        alternatives := [.«上传图片», .«发布音视频»] }]

-- 位置 · 与第三方互动需位置时，平台对应的效果为请求位置权限并收集相关位置
def paragraph_3716 : Clause :=
  clause 3716 "1(3)" "517938798eddaaeb" [
    express .provider .effect .user [.«请求位置权限并收集相关位置»] { required := [.«与第三方互动需位置»] },
    express .user .effect .provider [.«本功能不可用但其他不受影响»] { required := [.«与第三方互动需位置», .«拒供精确位置»] }]

-- 他人 · 原文指第九条，所取目录和正文止于第八条
def paragraph_3822 : Clause :=
  clause 3822 "1(4)" "7a12144aa402a908" [
    express .user .advice .provider [.«谨慎共享公开»] { required := [.«含个人或敏感信息»] },
    express .user .duty .provider [.«发布前取得监护人授权»] { required := [.«公开涉及儿童个人信息»] },
    express .minor .permission .provider [.«经第九条联系要求更正删除»] { required := [.«公开涉及儿童个人信息»] },
    express .guardian .permission .provider [.«经第九条联系要求更正删除»]
      { required := [.«公开涉及儿童个人信息»] }]
    (needs := ["第九条未定位"])

-- 小程序 · 使用小程序时，平台对应的效果为为对接向开发者技术方获取必要个人设备日志信息
def paragraph_4017 : Clause :=
  clause 4017 "(四)(1)" "7b7a88160aafe08f" [
    express .provider .effect .user [.«为对接向开发者技术方获取必要个人设备日志信息»] { required := [.«使用小程序»] },
    express .parties .effect .provider [.«适用开发和技术服务方隐私政策»] { required := [.«使用小程序»] },
    express .user .advice .provider [.«先阅读确认相关协议»]] (needs := ["开发者及技术方隐私政策"])

-- 活动 · 参加运营活动时，平台对应的效果为收集身份联系方式联系核验发奖
def paragraph_4190 : Clause :=
  clause 4190 "(四)(2)" "5db6182c37ae2b0d" [
    express .provider .effect .user [.«收集身份联系方式联系核验发奖»] { required := [.«参加运营活动»] },
    express .user .noDuty .provider [.«提供活动资料»] { excluded := [.«参加运营活动»] },
    express .user .effect .provider [.«无法获奖励»] { required := [.«参加运营活动», .«拒供活动资料»] }]

-- 网盘 · 使用网盘时，平台对应的效果为请求存储读写权限
def paragraph_4370 : Clause :=
  clause 4370 "1(1)@4370" "017a39dfd8971835" [
    express .provider .effect .user [.«请求存储读写权限»] { required := [.«使用网盘»] },
    express .user .permission .provider [.«启用或关闭自动备份并选类型»],
    express .provider .effect .user [.«获取应用列表»] { required := [.«备份应用»] },
    express .user .effect .provider [.«自动备份需联网登录»],
    express .provider .ban .user [.«继续读取同步对应信息»] { required := [.«关闭自动备份»], excluded := [.«手动备份»] }]

-- 图像 · 平台对应的效果为以人脸地点事物文字标签分类
def paragraph_4627 : Clause :=
  clause 4627 "1(2)@4627" "adc18db14d4086af" [
    express .provider .effect .user [.«以人脸地点事物文字标签分类»],
    express .user .permission .provider [.«搜索图片及其中文字并关闭人物分组或文字提取», .«配置最近文件显示和类型»],
    express .provider .possibility .user [.«用主动提供图片训练图像识别算法»] { required := [.«用户授权»] },
    express .provider .ban .user [.«单独存储图片信息或场景外使用»],
    express .provider .effect .user [.«删除分类信息»] { required := [.«关闭智能人物分组»] },
    express .user .effect .provider [.«无法再看分类内容»] { required := [.«关闭智能人物分组»] }]

-- 播放 · 播放音视频或阅读文档时，平台对应的效果为需本地文件读写存储权限并收集文件名播放浏览记录
def paragraph_5022 : Clause :=
  clause 5022 "1(3)@5022" "f1327943d98820ed" [
    express .provider .effect .user [.«需本地文件读写存储权限并收集文件名播放浏览记录»]
      { alternatives := [.«播放音视频», .«阅读文档»] },
    express .user .permission .provider [.«取消权限停止收集»],
    express .user .possibility .provider [.«无法播放或阅读»] { required := [.«取消相关权限»] }]

-- 加密 · 设备支持生物识别时，用户可自选开关指纹人脸验证登录
def paragraph_5214 : Clause :=
  clause 5214 "1(4)@5214" "a671a58f885cf4ad" [
    express .user .permission .provider [.«自选开关指纹人脸验证登录»] { required := [.«设备支持生物识别»] },
    express .provider .effect .user [.«终端处理生物信息»] { required := [.«加密空间生物验证»] },
    express .provider .ban .user [.«留存终端生物特征»] { required := [.«加密空间生物验证»] }]

-- 扫描 · 使用扫描时，平台对应的效果为调用相机存储权限
def paragraph_5356 : Clause :=
  clause 5356 "2(1)" "ebdca9320fdb1108" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用扫描»] },
    express .user .possibility .provider [.«无法扫描»] { required := [.«拒绝相机或存储权限»] },
    express .provider .effect .user [.«发送文件至云端并加密不识别不作未授权用途»]
      { required := [.«选择保存扫描文件»],
        excluded := [.«开启离线扫描»] },
    express .provider .effect .user [.«仅在本地处理»] { required := [.«开启离线扫描»] },
    express .provider .ban .user [.«上传扫描保存文件到云端»] { required := [.«开启离线扫描»] },
    express .user .permission .provider [.«经无痕模式按钮关闭离线扫描»]]

-- 转换 · 使用格式转换时，平台对应的效果为调用存储权限
def paragraph_5570 : Clause :=
  clause 5570 "2(2)" "6d5e9971b66889c0" [
    express .provider .effect .user [.«调用存储权限»] { required := [.«使用格式转换»] },
    express .user .effect .provider [.«无法格式转换»] { required := [.«拒绝存储权限»] },
    express .provider .effect .user [.«发送文件至云端并加密不识别不作未授权用途»] { required := [.«保存转换后文件»] }]

-- 印章 · 文档去水印或手写或防盗用或签名印章时，平台对应的效果为调用相机存储权限
def paragraph_5733 : Clause :=
  clause 5733 "2(3)" "a855997eafee773f" [
    express .provider .effect .user [.«调用相机存储权限»] { alternatives := [.«文档去水印或手写», .«防盗用或签名印章»] },
    express .user .effect .provider [.«无法去水印或手写»] { required := [.«拒绝相机或存储权限»] },
    express .provider .effect .user [.«仅在本地处理»] { required := [.«防盗用或签名印章», .«授权»] },
    express .provider .ban .user [.«收集使用个人信息»] { required := [.«防盗用或签名印章», .«授权»] }]

-- 识别 · 提取文字表格或拍照翻译时，平台对应的效果为本地或云端都需相机存储并作文字识别
def paragraph_5907 : Clause :=
  clause 5907 "2(4)" "a85d41e45d255964" [
    express .provider .effect .user [.«本地或云端都需相机存储并作文字识别»] { alternatives := [.«提取文字表格», .«拍照翻译»] },
    express .user .effect .provider [.«无法提取文字»] { required := [.«拒绝相机或存储权限»] }]

-- 美化 · 使用证照美化时，平台对应的效果为调用相机存储权限
def paragraph_6033 : Clause :=
  clause 6033 "2(5)" "abad21f2cc71bbc4" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用证照美化»] },
    express .user .effect .provider [.«无法证照美化»] { required := [.«拒绝相机或存储权限»] }]

-- 识图 · 使用识图扫码时，平台对应的效果为调用相机存储权限
def paragraph_6147 : Clause :=
  clause 6147 "2(6)" "a7a68d3175d8c64b" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用识图扫码»] },
    express .user .effect .provider [.«无法识图扫码»] { required := [.«拒绝相机或存储权限»] }]

-- 打印 · 打印文档且安卓设备时，平台对应的效果为调用蓝牙和定位权限
def paragraph_6241 : Clause :=
  clause 6241 "2(7)" "56ea5c97ac8daff3" [
    express .provider .effect .user [.«调用蓝牙和定位权限»] { required := [.«打印文档», .«安卓设备»] },
    express .provider .effect .user [.«调用蓝牙搜索连接并打印»] { required := [.«打印文档», .«苹果设备»] }]

-- 拒绝 · 拒绝打印所需权限时，用户对应的效果为无法直接打印
def paragraph_6390 : Clause :=
  clause 6390 "@6390" "7e4d27df72cf0b61" [
    express .user .effect .provider [.«无法直接打印»] { required := [.«拒绝打印所需权限»] }] (sources := [6241])

-- 高考 · 用户可预估模拟选志愿及管理志愿表
def paragraph_6455 : Clause :=
  clause 6455 "@6455" "679d68c6f8183c59" [
    express .user .permission .provider [.«预估模拟选志愿及管理志愿表»],
    express .provider .effect .user [.«收集角色省份科目成绩供志愿填报»] { required := [.«使用夸克高考»] },
    express .provider .ban .user [.«将报考资料用于其他用途»] { excluded := [.«用户授权»] }]

-- 文档 · 文档或大学通下载至手机时，平台对应的效果为调取存储权限
def paragraph_6581 : Clause :=
  clause 6581 "@6581" "a63320e7d398cec4" [
    express .provider .effect .user [.«调取存储权限»] { required := [.«文档或大学通下载至手机»] }]

-- 学习 · 使用教育服务时，平台可能收集学段信息
def paragraph_6639 : Clause :=
  clause 6639 "@6639" "1541afc5876af1d6" [
    express .provider .possibility .user [.«收集学段信息»] { required := [.«使用教育服务»] },
    express .provider .possibility .user [.«调用麦克风存储权限»] { required := [.«连线答疑»] }]

-- 大学通 · 用户可填学校专业年级供内容匹配
def paragraph_6738 : Clause :=
  clause 6738 "@6738" "fafc3aee53fd68dc" [
    express .user .permission .provider [.«填学校专业年级供内容匹配»],
    express .provider .ban .user [.«大学通所填信息他用»] { excluded := [.«用户授权»] }]

-- 交易 · 购买商品或服务时，平台对应的效果为平台或服务第三方收集订单配送信息
def paragraph_6808 : Clause :=
  clause 6808 "@6808" "cad434fb5124c3bf" [
    express .provider .effect .user [.«平台或服务第三方收集订单配送信息»]
      { required := [.«购买商品或服务»] }]
    (needs := ["第三条支付和物流"])

-- 受理 · 联系平台或申请售中售后或争议处理时，平台对应的效果为需要必要身份信息验身
def paragraph_6975 : Clause :=
  clause 6975 "@6975" "746cc5cf2da53808" [
    express .provider .effect .user [.«需要必要身份信息验身»] { alternatives := [.«联系平台», .«申请售中售后或争议处理»] },
    express .provider .possibility .user [.«保存沟通记录及材料»],
    express .provider .effect .user [.«使用账号和订单信息»]
      { alternatives := [.«咨询具体订单», .«投诉具体订单», .«建议具体订单»] }]

-- 质量 · 合理服务及改进需要时，平台可能使用客服及调查等其他信息
def paragraph_7183 : Clause :=
  clause 7183 "@7183" "c61e4182d0271807" [
    express .provider .possibility .user [.«使用客服及调查等其他信息»] { required := [.«合理服务及改进需要»] }]

-- 智能 · 平台对应的效果为深度学习问答语音并将沟通资料去标识、按记录改进智能客服
def paragraph_7256 : Clause :=
  clause 7256 "@7256" "cc45d80daf7bf81e" [
    express .provider .effect .user [.«深度学习问答语音并将沟通资料去标识», .«按记录改进智能客服»],
    express .provider .effect .user [.«用沟通资料训练智能客服»] { required := [.«已去标识化», .«无法识别身份»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] }]

-- 通知 · 平台可能经联系方式发送多类通知、短信电话弹窗等推送商业信息
def paragraph_7417 : Clause :=
  clause 7417 "@7417" "3785371455ec5b9e" [
    express .provider .possibility .user [.«经联系方式发送多类通知», .«短信电话弹窗等推送商业信息»],
    express .user .permission .provider [.«短信邮件客服退订关闭商业及商品服务信息», .«跳过等关闭弹窗»]]

-- 推送 · 平台对应的效果为自启动和关联启动以防消息遗漏、客户端推送通知
def paragraph_7670 : Clause :=
  clause 7670 "@7670" "12c5a6ec11a848e3" [
    express .provider .effect .user [.«自启动和关联启动以防消息遗漏», .«客户端推送通知»],
    express .user .permission .provider [.«设备或应用设置通知»]]

-- 营销 · 参加营销活动时，平台可能收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖
def paragraph_7831 : Clause :=
  clause 7831 "@7831" "3028dcb201810407" [
    express .provider .possibility .user [.«收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖»] { required := [.«参加营销活动»] },
    express .provider .duty .user [.«另告具体范围并征得同意»] { required := [.«参加营销活动»] }]

-- 联合 · 联合活动且已获同意时，平台对应的效果为与合办方共享必要信息或绑账号或同步进度
def paragraph_7956 : Clause :=
  clause 7956 "@7956" "f5dd5456ef848aaa" [
    express .provider .effect .user [.«与合办方共享必要信息或绑账号或同步进度»] { required := [.«联合活动», .«已获同意»] }]

-- 利用 · 平台可能用活动资料研发改进统计分析加工
def paragraph_8084 : Clause :=
  clause 8084 "@8084" "4077a43ccc973baa" [
    express .provider .possibility .user [.«用活动资料研发改进统计分析加工»],
    express .provider .possibility .user [.«作其他用途»] { required := [.«用户同意»] }]

-- 剪贴 · 分享信息或接收分享或参加活动时，平台对应的效果为读取剪贴板判断口令分享码链接
def paragraph_8155 : Clause :=
  clause 8155 "@8155" "6cdba64a44d3fcc4" [
    express .provider .effect .user [.«读取剪贴板判断口令分享码链接»]
      { alternatives := [.«分享信息», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出夸克相关指令»] },
    express .provider .ban .user [.«收集存储剪贴板其他信息»],
    express .provider .possibility .user [.«读取手机相册»] { required := [.«分享或接收图视频»] }]

-- 风控 · 平台对应的效果为收集设备服务日志
def paragraph_8362 : Clause :=
  clause 8362 "@8362" "c58e848d9ade5a89" [
    express .provider .effect .user [.«收集设备服务日志»],
    express .group .effect .provider [.«收集设备服务日志»],
    express .provider .possibility .user [.«结合会员交易设备日志与合法共享资料综合风控验身», .«后台收集无线地址设备码等标识符风控»],
    express .provider .duty .user [.«依法采取必要记录审计分析处置措施»]]

-- 附加 · 提供附加功能时，平台可能通过系统权限收集使用信息
def paragraph_8733 : Clause :=
  clause 8733 "@8733" "2eba2026595e0891" [
    express .provider .possibility .user [.«通过系统权限收集使用信息»] { required := [.«提供附加功能»] },
    express .user .effect .provider [.«不影响基本服务»] { required := [.«拒开权限»] },
    express .user .possibility .provider [.«无法享受附加体验»] { required := [.«拒开权限»] }]

-- 管理 · 用户可隐私设置个人信息收集管理开关权限
def paragraph_8859 : Clause :=
  clause 8859 "@8859" "49dfe20f6c782755" [
    express .user .permission .provider [.«隐私设置个人信息收集管理开关权限»]] (sources := [8733])

-- 撤回 · 开启权限时，用户对应的效果为授权收集使用对应信息
def paragraph_8901 : Clause :=
  clause 8901 "@8901" "c17b2b01ebb2d99e" [
    express .user .effect .provider [.«授权收集使用对应信息»] { required := [.«开启权限»] },
    express .user .effect .provider [.«视为取消授权且此前处理不受影响»] { required := [.«关闭权限»] },
    express .provider .ban .user [.«继续依该权限收集使用»] { required := [.«关闭权限»] },
    express .provider .effect .user [.«无法继续对应服务»] { required := [.«关闭权限»] }] (sources := [8733])

-- 清单 · 用户可查应用权限说明
def paragraph_9040 : Clause :=
  clause 9040 "@9040" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查应用权限说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_9080 : Clause :=
  clause 9080 "@9080" "623bb1d9184291d8" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 偏好 · 平台可能用Cookie展示内容或优化广告
def paragraph_9321 : Clause :=
  clause 9321 "@9321" "81588b29a5cd9d13" [
    express .provider .possibility .user [.«用Cookie展示内容或优化广告»],
    express .user .permission .provider [.«清缓存调整或拒收Cookie»] { required := [.«有相应浏览器功能»] },
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«修改Cookie设置»] },
    express .user .permission .provider [.«隐私设置开关第三方Cookie»]]

-- 他人 · 提供其他用户个人信息时，用户应事先获得合法授权
def paragraph_9535 : Clause :=
  clause 9535 "@9535" "c216537ab8452491" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供其他用户个人信息»] }]

-- 新用 · 改作政策未列用途或改变收集特定目的时，平台应事先获同意
def paragraph_9586 : Clause :=
  clause 9586 "@9586" "e0b7fda414c72b8c" [
    express .provider .duty .user [.«事先获同意»] { alternatives := [.«改作政策未列用途», .«改变收集特定目的»] }]

-- 训练 · 安全加密且严格去标识化且无法重新识别特定个人时，平台对应的效果为数据用于机器学习模型训练或分析挖掘保障体验辅助决策
def paragraph_9641 : Clause :=
  clause 9641 "@9641" "61a1cac723f952dc" [
    express .provider .effect .user [.«数据用于机器学习模型训练或分析挖掘保障体验辅助决策»]
      { required := [.«安全加密», .«严格去标识化», .«无法重新识别特定个人»] }]

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_9783 : Clause :=
  clause 9783 "@9783" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_9802 : Clause :=
  clause 9802 "1)" "7aa553b00d38a192" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [9783])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_9855 : Clause :=
  clause 9855 "2)" "032cec4dfd1355d4" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [9783])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_9906 : Clause :=
  clause 9906 "3)" "d80adf539a5f4c98" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [9783])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_10004 : Clause :=
  clause 10004 "@10004" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_10058 : Clause :=
  clause 10058 "@10058" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_10238 : Clause :=
  clause 10238 "@10238" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 支付 · 完成订单支付时，用户应使用支付宝或微信账号并选择方式
def paragraph_10342 : Clause :=
  clause 10342 "@10342" "bac160db48cade29" [
    express .user .duty .provider [.«使用支付宝或微信账号并选择方式»] { required := [.«完成订单支付»] },
    express .provider .effect .user [.«通过SDK等安全方式与支付宝微信使用账号支付设备反洗钱必要信息»]
      { required := [.«完成订单支付»] },
    express .external .effect .provider [.«使用卡号有效期等支付信息»] { required := [.«选择其他金融机构»] }]

-- 频道 · 使用频道小程序时，平台对应的效果为收集登录浏览订阅增删等记录供个性化服务
def paragraph_10556 : Clause :=
  clause 10556 "@10556" "dfd54c7024af2c3e" [
    express .provider .effect .user [.«收集登录浏览订阅增删等记录供个性化服务»] { required := [.«使用频道小程序»] },
    express .external .effect .provider [.«使用个人信息»] { required := [.«用户使用合作方服务»] }]

-- 广告 · 采用行业通用安全技术时，平台对应的效果为委托投放覆盖效果数据处理
def paragraph_10699 : Clause :=
  clause 10699 "@10699" "250537161522c1c7" [
    express .provider .effect .user [.«委托投放覆盖效果数据处理»] { required := [.«采用行业通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告合作»] }]

-- 安全 · 保障用户安全时，第三方可能使用必要设备账号日志
def paragraph_10777 : Clause :=
  clause 10777 "@10777" "89d6f71cd59b83e7" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障用户安全»] }]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_10851 : Clause :=
  clause 10851 "3).B" "dcc03ca4a9bb7cc4" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 科研 · 确保数据安全且目的正当时，平台可能与伙伴科研使用去标识或匿名数据
def paragraph_10927 : Clause :=
  clause 10927 "3).C" "bdbc92bb1b1e0b02" [
    express .provider .possibility .user [.«与伙伴科研使用去标识或匿名数据»] { required := [.«确保数据安全», .«目的正当»] }]

-- 其他 · 平台可能委托基础设施分析客服商家会员等合作方
def paragraph_11020 : Clause :=
  clause 11020 "@11020" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托基础设施分析客服商家会员等合作方»]]

-- 接入 · 平台对应的效果为嵌入授权组件
def paragraph_11104 : Clause :=
  clause 11104 "@11104" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌入授权组件»],
    express .provider .duty .user [.«严查接口和SDK并约定严格数据保护»]
      { required := [.«接入授权合作程序»],
        excluded := [.«合作方单独获同意»] }]

-- 详情 · 用户可查接入SDK详情
def paragraph_11278 : Clause :=
  clause 11278 "@11278" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查接入SDK详情»]] (needs := ["SDK详情"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_11304 : Clause :=
  clause 11304 "@11304" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_11416 : Clause :=
  clause 11416 "@11416" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_11439 : Clause :=
  clause 11439 "1@11439" "c4a409936ad1d64e" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [11416])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_11479 : Clause :=
  clause 11479 "2@11479" "a9e0250644029571" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [11416])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_11582 : Clause :=
  clause 11582 "@11582" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_11700 : Clause :=
  clause 11700 "@11700" "6b9fa730c520f0d8" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_11756 : Clause :=
  clause 11756 "1@11756" "9fab5994f3df5441" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«分享必要订单信息给相关服务商或市场运营者»]
      { required := [.«用户选购商品或服务»] }] (sources := [11700])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_11867 : Clause :=
  clause 11867 "2@11867" "7f972848817e1004" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [11700])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_11952 : Clause :=
  clause 11952 "3" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [11700])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_11994 : Clause :=
  clause 11994 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [11700])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_12031 : Clause :=
  clause 12031 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [11700])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_12099 : Clause :=
  clause 12099 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [11700])

-- 权利 · 用户可查管信息
def paragraph_12121 : Clause :=
  clause 12121 "@12121" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_12176 : Clause :=
  clause 12176 "@12176" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 编辑 · 已登录时，用户可修改补充头像昵称性别绑定手机等
def paragraph_12199 : Clause :=
  clause 12199 "1@12199" "2f9676fa006367e5" [
    express .user .permission .provider [.«修改补充头像昵称性别绑定手机等»]
      { required := [.«已登录»] }] (sources := [12176])

-- 云端 · 已登录时，用户可查云同步书签书架导航壁纸等
def paragraph_12244 : Clause :=
  clause 12244 "2@12244" "6212c309def6d7e5" [
    express .user .permission .provider [.«查云同步书签书架导航壁纸等»]
      { required := [.«已登录»] }] (sources := [12176])

-- 客服 · 已登录时，用户可通过我的联系客服
def paragraph_12296 : Clause :=
  clause 12296 "3@12296" "68e26beacf9cdb7b" [
    express .user .permission .provider [.«通过我的联系客服»] { required := [.«已登录»] }] (sources := [12176])

-- 复制 · 用户可复制个人信息
def paragraph_12329 : Clause :=
  clause 12329 "@12329" "52fd8ba5e4739237" [
    express .user .permission .provider [.«复制个人信息»]]

-- 其他 · 用户可按查改路径查询复制
def paragraph_12346 : Clause :=
  clause 12346 "1@12346" "d597dcf4e19e2084" [
    express .user .permission .provider [.«按查改路径查询复制»]] (sources := [12329, 12176])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_12391 : Clause :=
  clause 12391 "@12391" "fcd0c981c36f233d" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [12176])

-- 申请 · 具备下列请求事由时，用户可客服请求删除
def paragraph_12440 : Clause :=
  clause 12440 "@12440" "a235b1af1d9e5ed7" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«具备下列请求事由»] }]

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_12473 : Clause :=
  clause 12473 "1@12473" "3e02b8fc165a10d2" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [12440])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_12497 : Clause :=
  clause 12497 "2@12497" "86ee20516d62ce83" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [12440])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_12527 : Clause :=
  clause 12527 "3@12527" "855a4b34b714ba51" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [12440])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_12554 : Clause :=
  clause 12554 "4@12554" "1e6d64780b33c99f" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [12440])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_12588 : Clause :=
  clause 12588 "5@12588" "35985d9700ac5ce5" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [12440])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_12617 : Clause :=
  clause 12617 "5@12617" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_12695 : Clause :=
  clause 12695 "5@12695" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围
def paragraph_12803 : Clause :=
  clause 12803 "@12803" "7d930ac2c42c153c" [
    express .user .permission .provider [.«改变或撤回授权范围»]]

-- 绑定 · 用户可管理手机号支付宝淘宝等账号绑定
def paragraph_12836 : Clause :=
  clause 12836 "1@12836" "734e254ef2df8c04" [
    express .user .permission .provider [.«管理手机号支付宝淘宝等账号绑定»]] (sources := [12803])

-- 系统 · 用户可隐私设置按项管理权限
def paragraph_12880 : Clause :=
  clause 12880 "2@12880" "301b894804bf66fc" [
    express .user .permission .provider [.«隐私设置按项管理权限»]] (sources := [12803])

-- 网盘 · 用户可修改手机自动备份文件类型
def paragraph_12921 : Clause :=
  clause 12921 "3@12921" "761dfc5947301138" [
    express .user .permission .provider [.«修改手机自动备份文件类型»]] (sources := [12803])

-- 隐私 · 用户可设置网盘最近记录是否显示
def paragraph_12960 : Clause :=
  clause 12960 "4@12960" "ef28e16f687c25b8" [
    express .user .permission .provider [.«设置网盘最近记录是否显示»]] (sources := [12803])

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_13013 : Clause :=
  clause 13013 "4@13013" "9f366660597d1c36" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [12803])

-- 注销 · 用户可申请注销账号
def paragraph_13187 : Clause :=
  clause 13187 "@13187" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 自助 · 用户可头像账户申诉注销安全下提交注销申请
def paragraph_13206 : Clause :=
  clause 13206 "1@13206" "ce5fc4c0389ba993" [
    express .user .permission .provider [.«头像账户申诉注销安全下提交注销申请»]] (sources := [13187])

-- 客服 · 无法自助注销时，用户可联系客服申请注销
def paragraph_13241 : Clause :=
  clause 13241 "2@13241" "267330c918d2582e" [
    express .user .permission .provider [.«联系客服申请注销»] { required := [.«无法自助注销»] },
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»] { required := [.«主动注销完成»] },
    express .provider .duty .user [.«匿名化或仅存储保护»]
      { required := [.«主动注销完成», .«技术难以删除»],
        excluded := [.«法规另定»] }] (sources := [13187])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_13419 : Clause :=
  clause 13419 "@13419" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_13494 : Clause :=
  clause 13494 "@13494" "866add264d2f528e" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«十五天内答复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_13606 : Clause :=
  clause 13606 "@13606" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_13687 : Clause :=
  clause 13687 "@13687" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次重复超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 迁移 · 为动悦继续提供服务时，用户对应的效果为授权委托动景依法向动悦分享转移此前使用必要个人信息
def paragraph_13829 : Clause :=
  clause 13829 "@13829" "0373f0d6af061c9b" [
    express .user .effect .provider [.«授权委托动景依法向动悦分享转移此前使用必要个人信息»] { required := [.«为动悦继续提供服务»] },
    express .group .duty .user [.«共同保护信息安全»] { required := [.«主体转移过渡期»] },
    express .provider .duty .user [.«承接原信息安全责任义务并提供不低于原水平保护»] { required := [.«过渡期结束»] },
    express .provider .duty .user [.«依法依政策保护信息安全»]]

-- 留存 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_14119 : Clause :=
  clause 14119 "五.(一)" "3f6539dd373da3bd" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«自交易完成至少保存三年商品服务及交易信息»]
      { required := [.«适用所举电商法义务»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 标准 · 判断期限采用下列主要标准
def paragraph_14217 : Clause :=
  clause 14217 "@14217" "0bce36fb13bfe39c" [] (reason := "判断期限采用下列主要标准")

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_14240 : Clause :=
  clause 14240 "1@14240" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [14217])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_14280 : Clause :=
  clause 14280 "2@14280" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [14217])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_14300 : Clause :=
  clause 14300 "3@14300" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [14217])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_14316 : Clause :=
  clause 14316 "4@14316" "781f44f14832dd59" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [14217])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_14344 : Clause :=
  clause 14344 "4@14344" "f818a7e07492a920" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_14388 : Clause :=
  clause 14388 "@14388" "682280676bc60a1b" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同», .«遵循法定义务»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_14501 : Clause :=
  clause 14501 "@14501" "412cdf0ecf7b5d13" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已建全周期体系与专门机构负责人及培训
def paragraph_14735 : Clause :=
  clause 14735 "@14735" "e1ba751716b854a4" [
    express .provider .effect .user [.«说明已建全周期体系与专门机构负责人及培训»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_14890 : Clause :=
  clause 14890 "@14890" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 保护 · 浏览交易第三方网站等时，用户对应的效果为可能向第三方披露个人信息
def paragraph_15162 : Clause :=
  clause 15162 "@15162" "3649a59865c5c45b" [
    express .user .effect .provider [.«可能向第三方披露个人信息»] { required := [.«浏览交易第三方网站等»] },
    express .user .permission .provider [.«与第三方交流»],
    express .user .advice .provider [.«保护信息仅必要提供并慎用交易工具»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联络客服
def paragraph_15329 : Clause :=
  clause 15329 "@15329" "eca68259623a01e1" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心信息泄露»] },
    express .user .permission .provider [.«自助解换绑召回密码申诉投诉举报»]]

-- 修订 · 新服务及流程变化时，平台可能更新政策并适当提醒
def paragraph_15460 : Clause :=
  clause 15460 "@15460" "70cabfecc699972d" [
    express .provider .possibility .user [.«更新政策并适当提醒»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应再次显著通知并依法征同意
def paragraph_15598 : Clause :=
  clause 15598 "@15598" "17756176dd2cb1ef" [
    express .provider .duty .user [.«再次显著通知并依法征同意»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_15674 : Clause :=
  clause 15674 "@15674" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_15692 : Clause :=
  clause 15692 "1@15692" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [15674])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_15740 : Clause :=
  clause 15740 "2@15740" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [15674])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_15786 : Clause :=
  clause 15786 "3@15786" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [15674])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_15810 : Clause :=
  clause 15810 "4@15810" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [15674])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_15834 : Clause :=
  clause 15834 "5@15834" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [15674])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_15864 : Clause :=
  clause 15864 "6@15864" "464d079b69db2aa9" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [15674])

-- 存档 · 平台应专页存档旧版供查阅
def paragraph_15897 : Clause :=
  clause 15897 "6@15897" "2094d5f0cd633cc1" [
    express .provider .duty .user [.«专页存档旧版供查阅»]]

-- 年龄 · 用户可免注册登录使用夸克
def paragraph_15934 : Clause :=
  clause 15934 "@15934" "4a1360104136b163" [
    express .user .permission .provider [.«免注册登录使用夸克»],
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»],
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["夸克儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注授权情况有疑问联系保护专职部门
def paragraph_16173 : Clause :=
  clause 16173 "@16173" "c449f9707895b7dc" [
    express .guardian .advice .provider [.«关注授权情况有疑问联系保护专职部门»]]

-- 回复 · 通过所列途径提出相关请求时，平台应十五天内答复
def paragraph_16256 : Clause :=
  clause 16256 "@16256" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内答复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_16287 : Clause :=
  clause 16287 "1@16287" "34cd67f8269cd202" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [16256])

-- 邮箱 · 用户可联系个人信息保护专职部门
def paragraph_16326 : Clause :=
  clause 16326 "2@16326" "937fa15ef5a86b72" [
    express .user .permission .provider [.«联系个人信息保护专职部门»],
    express .user .duty .provider [.«注明与夸克有关并说明具体事实»] { required := [.«联系个人信息保护专职部门»] },
    express .provider .effect .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] }] (sources := [16256])

-- 诉讼 · 不满意回复时，用户可向广州互联网法院起诉
def paragraph_16468 : Clause :=
  clause 16468 "2@16468" "57ae46b17d8b9ffe" [
    express .user .permission .provider [.«向广州互联网法院起诉»]
      { required := [.«不满意回复»] }] (sources := [16256])

-- 产品 · 包括网站应用小程序
def paragraph_16543 : Clause :=
  clause 16543 "@16543" "ba2e5f2ae077bfa4" [] (reason := "包括网站应用小程序")

-- 提供者 · 广州市动悦信息技术有限公司
def paragraph_16595 : Clause :=
  clause 16595 "@16595" "0aa07c07bf13cbfa" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 按阿里巴巴集团控股有限公司最新上市年报披露，包含广州市动景计算机科技有限公司
def paragraph_16643 : Clause :=
  clause 16643 "@16643" "793c8bdb3c04decd" [] (reason := "按阿里巴巴集团控股有限公司最新上市年报披露，包含广州市动景计算机科技有限公司")

-- 支付 · 支付宝公司为支付宝中国网络技术有限公司
def paragraph_16734 : Clause :=
  clause 16734 "@16734" "9fcbcaf16b63ebb3" [] (reason := "支付宝公司为支付宝中国网络技术有限公司")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_16768 : Clause :=
  clause 16768 "@16768" "a320eff9a647cc7a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_16820 : Clause :=
  clause 16820 "@16820" "5623ad95c633e347" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_16934 : Clause :=
  clause 16934 "@16934" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 包含设备识别符应用安装信息系统硬件网络传感器广播组件剪贴板等以实际为准
def paragraph_16951 : Clause :=
  clause 16951 "@16951" "ba8e7753caff4cc5" [] (reason := "包含设备识别符应用安装信息系统硬件网络传感器广播组件剪贴板等以实际为准")

-- 日志 · 使用产品服务时，平台对应的效果为自动收集浏览点击搜索收藏交易发布关注分享性能网络环境等使用情况
def paragraph_17244 : Clause :=
  clause 17244 "@17244" "eefaceb2818907dd" [
    express .provider .effect .user [.«自动收集浏览点击搜索收藏交易发布关注分享性能网络环境等使用情况»]
      { required := [.«使用产品服务»] }]

-- 去标识 · 无额外信息时无法识别
def paragraph_17372 : Clause :=
  clause 17372 "@17372" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_17415 : Clause :=
  clause 17415 "@17415" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-quark-membershipprivacy-cn-b0c7eb957f536a00"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_50, paragraph_260, paragraph_515, paragraph_759,
    paragraph_876, paragraph_961, paragraph_1006, paragraph_1093,
    paragraph_1194, paragraph_1326, paragraph_1374, paragraph_1547,
    paragraph_1698, paragraph_1809, paragraph_1930, paragraph_2103,
    paragraph_2184, paragraph_2258, paragraph_2618, paragraph_2754,
    paragraph_2911, paragraph_3004, paragraph_3097, paragraph_3195,
    paragraph_3235, paragraph_3373, paragraph_3393, paragraph_3445,
    paragraph_3497, paragraph_3578, paragraph_3630, paragraph_3716,
    paragraph_3822, paragraph_4017, paragraph_4190, paragraph_4370,
    paragraph_4627, paragraph_5022, paragraph_5214, paragraph_5356,
    paragraph_5570, paragraph_5733, paragraph_5907, paragraph_6033,
    paragraph_6147, paragraph_6241, paragraph_6390, paragraph_6455,
    paragraph_6581, paragraph_6639, paragraph_6738, paragraph_6808,
    paragraph_6975, paragraph_7183, paragraph_7256, paragraph_7417,
    paragraph_7670, paragraph_7831, paragraph_7956, paragraph_8084,
    paragraph_8155, paragraph_8362, paragraph_8733, paragraph_8859,
    paragraph_8901, paragraph_9040, paragraph_9080, paragraph_9321,
    paragraph_9535, paragraph_9586, paragraph_9641, paragraph_9783,
    paragraph_9802, paragraph_9855, paragraph_9906, paragraph_10004,
    paragraph_10058, paragraph_10238, paragraph_10342, paragraph_10556,
    paragraph_10699, paragraph_10777, paragraph_10851, paragraph_10927,
    paragraph_11020, paragraph_11104, paragraph_11278, paragraph_11304,
    paragraph_11416, paragraph_11439, paragraph_11479, paragraph_11582,
    paragraph_11700, paragraph_11756, paragraph_11867, paragraph_11952,
    paragraph_11994, paragraph_12031, paragraph_12099, paragraph_12121,
    paragraph_12176, paragraph_12199, paragraph_12244, paragraph_12296,
    paragraph_12329, paragraph_12346, paragraph_12391, paragraph_12440,
    paragraph_12473, paragraph_12497, paragraph_12527, paragraph_12554,
    paragraph_12588, paragraph_12617, paragraph_12695, paragraph_12803,
    paragraph_12836, paragraph_12880, paragraph_12921, paragraph_12960,
    paragraph_13013, paragraph_13187, paragraph_13206, paragraph_13241,
    paragraph_13419, paragraph_13494, paragraph_13606, paragraph_13687,
    paragraph_13829, paragraph_14119, paragraph_14217, paragraph_14240,
    paragraph_14280, paragraph_14300, paragraph_14316, paragraph_14344,
    paragraph_14388, paragraph_14501, paragraph_14735, paragraph_14890,
    paragraph_15162, paragraph_15329, paragraph_15460, paragraph_15598,
    paragraph_15674, paragraph_15692, paragraph_15740, paragraph_15786,
    paragraph_15810, paragraph_15834, paragraph_15864, paragraph_15897,
    paragraph_15934, paragraph_16173, paragraph_16256, paragraph_16287,
    paragraph_16326, paragraph_16468, paragraph_16543, paragraph_16595,
    paragraph_16643, paragraph_16734, paragraph_16768, paragraph_16820,
    paragraph_16934, paragraph_16951, paragraph_17244, paragraph_17372,
    paragraph_17415]

end Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95
