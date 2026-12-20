import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787

open Lean4Terms.Agreements

-- 保护 · 平台应严格守法采取信息安全措施
def paragraph_67 : Clause :=
  clause 67 "@67" "093715b0b421d959" [
    express .provider .duty .user [.«严格守法采取信息安全措施»]]

-- 同意 · 用户应开启前仔细阅读理解重点并同意、关注更新
def paragraph_231 : Clause :=
  clause 231 "@231" "8a2e916807e9eb0e" [
    express .user .duty .provider [.«开启前仔细阅读理解重点并同意», .«关注更新»],
    express .provider .duty .user [.«特定场景即时或更新说明范围目的方式»] { required := [.«特定场景»] },
    express .parties .effect .provider [.«即时告知和功能更新说明同效组成政策»],
    express .provider .effect .user [.«不时更新»],
    express .user .permission .provider [.«依第九条联系»]
      { alternatives := [.«不同意更新», .«对更新有疑问»] }]
    (needs := ["第九条"])

-- 咨询 · 平台尽力通俗解释
def paragraph_504 : Clause :=
  clause 504 "@504" "9f307953210da88a" [
    express .provider .effort .user [.«通俗解释»],
    express .user .permission .provider [.«依第九条联系»] { required := [.«有疑问意见建议»] }] (needs := ["第九条"])

-- 适用 · 含网站应用电脑助手插件等形态
def paragraph_741 : Clause :=
  clause 741 "@741" "b4f5d2ebefa446c9" [
    express .provider .effect .user [.«不收对应信息»] { required := [.«相应版本无该功能»] },
    express .external .effect .provider [.«第三方服务按其隐私文件»]
      { excluded := [.«千问自有服务»] }]
    (needs := ["第三方隐私政策"])

-- 途径 · 平台对应的效果为获取用户主动提供信息、自动收集操作记录等
def paragraph_1048 : Clause :=
  clause 1048 "@1048" "06b7db766cb8466d" [
    express .provider .effect .user [.«获取用户主动提供信息», .«自动收集操作记录等»]]

-- 直接 · 直接注册，排除获授权一键登录时，用户应提供手机及验证码注册登录
def paragraph_1162 : Clause :=
  clause 1162 "1" "a525e9d14087e22f" [
    express .user .duty .provider [.«提供手机及验证码注册登录»]
      { required := [.«直接注册»],
        excluded := [.«获授权一键登录»] },
    express .provider .effect .user [.«用手机号接收相关通知»],
    express .user .permission .provider [.«一键登录»] { required := [.«千问App»] },
    express .provider .effect .user [.«用设备手机号注册登录免动态验证码»] { required := [.«千问App», .«获授权一键登录»] }]

-- 第三方 · 第三方注册登录且单独授权同意时，平台对应的效果为按第三方设置获取用户名头像匿名账号标识等
def paragraph_1347 : Clause :=
  clause 1347 "2" "bfdc96aaa30a6d62" [
    express .provider .effect .user [.«按第三方设置获取用户名头像匿名账号标识等»]
      { required := [.«第三方注册登录», .«单独授权同意»] },
    express .provider .possibility .user [.«依直接注册要求补充»] { required := [.«第三方注册登录», .«信息缺失»] }]

-- 资料 · 完成注册登录时，用户可应用或电脑设昵称头像绑定第三方
def paragraph_1512 : Clause :=
  clause 1512 "3" "4117ed616c2e8b22" [
    express .user .permission .provider [.«应用或电脑设昵称头像绑定第三方»] { required := [.«完成注册登录»] }]

-- 对话 · 使用AI对话时，平台对应的效果为加密上传输入与预置指令生成返回、记录及展示对话和主题
def paragraph_1584 : Clause :=
  clause 1584 "1@1584" "09a4315b87f3b871" [
    express .provider .effect .user [.«加密上传输入与预置指令生成返回», .«记录及展示对话和主题»] { required := [.«使用AI对话»] }]

-- 形象 · 定制形象时，用户可上传或拍照自定义头像、声音克隆
def paragraph_1741 : Clause :=
  clause 1741 "2@1741" "bcdd4c540af77609" [
    express .user .permission .provider [.«上传或拍照自定义头像», .«声音克隆»] { required := [.«定制形象»] },
    express .user .duty .provider [.«本人朗读或上传音视频»] { required := [.«克隆声音»] },
    express .provider .effect .user [.«匿名提取部分声音特征生成内容»] { required := [.«克隆声音»] },
    express .provider .ban .user [.«关联身份»] { required := [.«克隆声音»] }]

-- 优化 · 输入已去标识且无法重新识别特定个人时，平台可能随机抽取少量输入及上下文用于产品分析模型评测算法优化
def paragraph_1891 : Clause :=
  clause 1891 "3@1891" "75a50974ce8aa744" [
    express .provider .possibility .user [.«随机抽取少量输入及上下文用于产品分析模型评测算法优化»]
      { required := [.«输入已去标识», .«无法重新识别特定个人»] },
    express .user .advice .provider [.«依第九条联系»] { required := [.«不希望输入用于优化»] }] (needs := ["第九条"])

-- 记忆 · 背景功能开启时，平台可保存主动要求的偏好并参考历史用于回复或办公
def paragraph_2042 : Clause :=
  clause 2042 "4" "d3256f5572fa804e" [
    express .provider .permission .user [.«保存主动要求的偏好并参考历史用于回复或办公»] { required := [.«背景功能开启»] },
    express .provider .effect .user [.«已存记忆仅作个性化回复»],
    express .provider .ban .user [.«已保存记忆用于模型训练»]] (needs := ["记忆说明@AQH"])

-- 文档 · 使用音视频文档处理时，平台对应的效果为收集提交的文字图片文档录音加密传服务器、生成收集结果实时反馈与提供服务
def paragraph_2236 : Clause :=
  clause 2236 "1@2236" "68a4a2b8781577c4" [
    express .provider .effect .user [.«收集提交的文字图片文档录音加密传服务器», .«生成收集结果实时反馈与提供服务»]
      { required := [.«使用音视频文档处理»] },
    express .provider .ban .user [.«提交信息用于处理请求以外»] { required := [.«使用音视频文档处理»] }]

-- 声纹 · 使用录音纪要转写时，平台对应的效果为依节奏时间匿名区分发言者
def paragraph_2462 : Clause :=
  clause 2462 "2@2462" "e006c82fe4456f43" [
    express .provider .effect .user [.«依节奏时间匿名区分发言者»] { required := [.«使用录音纪要转写»] },
    express .provider .ban .user [.«关联身份或提取关联身份的声纹»] { required := [.«使用录音纪要转写»] },
    express .provider .duty .user [.«自动删除声纹特征»] { required := [.«纪要转写完成»] }]

-- 角色 · 创建角色智能体时，用户可创建发布AI角色、发布前设公开链接或仅自己
def paragraph_2620 : Clause :=
  clause 2620 "1@2620" "81915afc31b92027" [
    express .user .permission .provider [.«创建发布AI角色», .«发布前设公开链接或仅自己»] { required := [.«创建角色智能体»] },
    express .user .duty .provider [.«提供头像名称简介设定和训练文件»] { required := [.«创建角色智能体»] },
    express .user .advice .provider [.«慎传个人及敏感信息»] { required := [.«创建角色智能体»] },
    express .user .duty .provider [.«确保获他人充分授权»] { required := [.«创建角色智能体», .«上传含他人信息»] }]

-- 生成 · 使用AI生图视频时，平台对应的效果为收集上传内容生成并展示记录
def paragraph_2787 : Clause :=
  clause 2787 "2@2787" "f33f17e42abb37b3" [
    express .provider .effect .user [.«收集上传内容生成并展示记录»] { required := [.«使用AI生图视频»] },
    express .provider .effect .user [.«分析计算面部»] { required := [.«上传图片含肖像»] },
    express .provider .ban .user [.«提取肖像人脸特征»] { required := [.«使用AI生图视频»] },
    express .provider .duty .user [.«删除不存图片面部信息»] { required := [.«AI生图视频完成»] },
    express .user .permission .provider [.«手动删除生成记录»],
    express .provider .duty .user [.«同步删除对应内容»]
      { required := [.«选择删除生成记录»],
        excluded := [.«法律法规另有规定»] }]

-- 剧场 · 使用小剧场视频生成时，用户应输入提示上传肖像或跟读录像
def paragraph_3058 : Clause :=
  clause 3058 "3@3058" "036a103e1bd02d0b" [
    express .user .duty .provider [.«输入提示上传肖像或跟读录像»] { required := [.«使用小剧场视频生成»] },
    express .provider .effect .user [.«影像加密传云处理»] { required := [.«使用小剧场视频生成»] },
    express .provider .ban .user [.«提取可供识别身份的面部特征», .«将面部特征绑定账号»] { required := [.«使用小剧场视频生成»] },
    express .provider .duty .user [.«删除且不另存临时面部特征数据»] { required := [.«小剧场视频生成完毕»] },
    express .provider .ban .user [.«用于其他识别验证或无关场景», .«用于人脸识别技术训练通用人脸模型»]
      { required := [.«使用小剧场视频生成»],
        excluded := [.«用户明确授权»] }]
    (needs := ["小剧场须知@AQG"])

-- 通话 · App通话时，平台对应的效果为收集语音画面用于通话
def paragraph_3296 : Clause :=
  clause 3296 "4@3296" "d80da54a2cf0b2b2" [
    express .provider .effect .user [.«收集语音画面用于通话»] { required := [.«App通话»] },
    express .provider .effect .user [.«抽取语音及画面去标识后训练或优化»]
      { required := [.«App通话», .«改进音视频通话开关开启»] },
    express .user .permission .provider [.«随时关闭改进开关»],
    express .provider .effect .user [.«处理共享画面并理解解读»] { required := [.«主动共享屏幕»] },
    express .provider .ban .user [.«主动获取处理未共享的屏幕»] { required := [.«通话共享»] },
    express .user .duty .provider [.«事先获相关主体合法授权»] { required := [.«共享含他人信息»] },
    express .user .advice .provider [.«慎选共享范围避免无关敏感信息»]]

-- 健康 · 绑定第三方健康应用且单独授权同意时，平台对应的效果为从绑定健康应用读取导入运动健康数据建档问答
def paragraph_3677 : Clause :=
  clause 3677 "@3677" "362a8948d36032da" [
    express .provider .effect .user [.«从绑定健康应用读取导入运动健康数据建档问答»]
      { required := [.«绑定第三方健康应用», .«单独授权同意»] }]

-- 范围 · 导入运动健康数据时，平台对应的效果为依授权取运动指标睡眠活动等敏感信息、仅官方授权机制读取
def paragraph_3827 : Clause :=
  clause 3827 "@3827" "8f48f0685b97e448" [
    express .provider .effect .user [.«依授权取运动指标睡眠活动等敏感信息», .«仅官方授权机制读取»]
      { required := [.«导入运动健康数据»] },
    express .provider .ban .user [.«用于画像营销或超授权访问»] { required := [.«导入运动健康数据»] },
    express .provider .duty .user [.«停止导入新数据»] { required := [.«解绑健康应用»] },
    express .user .effect .provider [.«不影响其他功能»] { required := [.«解绑健康应用»] },
    express .external .effect .provider [.«独立处理按其政策»]] (needs := ["第三方健康应用政策"])

-- 浏览 · PC网页浏览时，平台对应的效果为为基础功能处理访问点击设备日志等
def paragraph_4186 : Clause :=
  clause 4186 "1@4186" "095723f24471fab8" [
    express .provider .effect .user [.«为基础功能处理访问点击设备日志等»] { required := [.«PC网页浏览»] },
    express .provider .possibility .user [.«为安全适配优化再处理»] { required := [.«PC网页浏览», .«合法正当必要范围»] }]

-- 划词 · PC运行且划词栏开启时，用户可选词主动调用搜索翻译复制对话或自定义
def paragraph_4365 : Clause :=
  clause 4365 "2@4365" "a9d2fafa0eb5a59a" [
    express .user .permission .provider [.«选词主动调用搜索翻译复制对话或自定义»] { required := [.«PC运行», .«划词栏开启»] },
    express .provider .ban .user [.«处理选中文本»] { required := [.«PC划词功能»], excluded := [.«主动使用相关功能»] },
    express .user .effect .provider [.«相应功能不可用不影响其他»] { required := [.«拒绝提供选词»] },
    express .provider .possibility .user [.«基于当前网页理解生成问答»] { required := [.«PC划词功能»] },
    express .user .duty .provider [.«核实输出遵守原网页规则内容要求及组织规定»] { required := [.«PC划词功能»] }]

-- 浮球 · PC后台运行时，用户可快捷键唤起浮球
def paragraph_4618 : Clause :=
  clause 4618 "3@4618" "d4e0471da79a3a45" [
    express .user .permission .provider [.«快捷键唤起浮球»] { required := [.«PC后台运行»] },
    express .provider .ban .user [.«主动读取本地文件剪贴板或无关隐私»] { required := [.«以快捷键唤浮球»] },
    express .user .permission .provider [.«设置关闭浮球»]]

-- 插件 · 用户可插件商店安装使用
def paragraph_4738 : Clause :=
  clause 4738 "4@4738" "993dce7533efacbb" [
    express .user .permission .provider [.«插件商店安装使用»],
    express .provider .possibility .user [.«处理浏览器版本点击运行日志等»] { required := [.«插件运行»] },
    express .provider .ban .user [.«超功能安全优化所需范围处理插件信息»]]

-- 读屏 · 开启读屏且发起屏幕或应用共享且主动指令或请求时，平台对应的效果为截取当时共享画面理解响应
def paragraph_4889 : Clause :=
  clause 4889 "5" "69e4a846ab537487" [
    express .provider .effect .user [.«截取当时共享画面理解响应»]
      { required := [.«开启读屏», .«发起屏幕或应用共享», .«主动指令或请求»] },
    express .provider .ban .user [.«基于读屏截图»] { excluded := [.«发起屏幕或应用共享»] },
    express .provider .ban .user [.«基于读屏截图»] { excluded := [.«主动指令或请求»] },
    express .user .duty .provider [.«确保合法必要谨慎操作»] { required := [.«共享画面含个人敏感或他人信息»] }]

-- 助理 · 使用工作助理时，用户应任务界面下指令
def paragraph_5093 : Clause :=
  clause 5093 "6" "dd9f8e6eef00b8fc" [
    express .user .duty .provider [.«任务界面下指令»] { required := [.«使用工作助理»] },
    express .user .permission .provider [.«按需提供上传资料»] { required := [.«使用工作助理»] },
    express .provider .effect .user [.«必要范围处理指令资料文件网页工具传输内容»] { required := [.«使用工作助理»] },
    express .provider .effect .user [.«本机执行且仅在授权和必要范围处理»] { required := [.«PC助理»] },
    express .provider .possibility .user [.«要求授予目录权限等»] { required := [.«PC助理»] },
    express .provider .effect .user [.«服务端处理指令资料»] { required := [.«App助理»] },
    express .user .duty .provider [.«主动扫码身份校验»] { required := [.«连接本地电脑»] },
    express .provider .effect .user [.«指令传电脑本机执行动作进度结果回传»] { required := [.«已连接本地电脑»] },
    express .user .permission .provider [.«随时断开电脑连接»],
    express .provider .ban .user [.«传至服务器内容用于任务和生成结果以外»] { required := [.«使用工作助理»] },
    express .user .duty .provider [.«处理前获他人合法授权»] { required := [.«助理任务涉及他人信息»] }]

-- 稳定 · 相关主体对应的效果为平台与组件收用日志运行应用列表剪贴板设备标识网络传感器及Cookie分析改进
def paragraph_5516 : Clause :=
  clause 5516 "1@5516" "5da35565fadccd79" [
    express .group .effect .user [.«平台与组件收用日志运行应用列表剪贴板设备标识网络传感器及Cookie分析改进»],
    express .provider .ban .user [.«Cookie用于政策外目的»]]

-- 安全 · 相关主体对应的效果为公司与关联方收设备日志维护安全
def paragraph_5863 : Clause :=
  clause 5863 "2@5863" "0f8b73d576ed2d20" [
    express .group .effect .user [.«公司与关联方收设备日志维护安全»],
    express .group .possibility .user [.«整合判断风险验身份防事件依法记录审计分析处置»]]

-- 客服 · 用户可求助运营客服
def paragraph_6084 : Clause :=
  clause 6084 "@6084" "4cbe3167fd4588bd" [
    express .user .permission .provider [.«求助运营客服»],
    express .provider .possibility .user [.«要求必要信息核身», .«保存沟通通信通话及其他材料»] { required := [.«求助客服»] }]

-- 推荐 · 排除已关个性化推荐，浏览生视频发现或发送消息通知时，平台可能按浏览点赞停留等推送个性化内容
def paragraph_6254 : Clause :=
  clause 6254 "@6254" "48db9c3169f04f82" [
    express .provider .possibility .user [.«按浏览点赞停留等推送个性化内容»]
      { excluded := [.«已关个性化推荐»],
        alternatives := [.«浏览生视频发现», .«发送消息通知»] },
    express .user .permission .provider [.«通过隐私与安全关闭推荐»],
    express .provider .ban .user [.«按行为数据个性化推荐»] { required := [.«已关个性化推荐»] },
    express .user .effect .provider [.«仍可浏览通用内容»] { required := [.«已关个性化推荐»] },
    express .provider .possibility .user [.«非偏好服务消息通知»] { required := [.«已关个性化推荐»] }]

-- 调研 · 体验调研或服务沟通时，平台可能用所给联系方式联系
def paragraph_6518 : Clause :=
  clause 6518 "1@6518" "c421707b0a321df0" [
    express .provider .possibility .user [.«用所给联系方式联系»] { required := [.«体验调研或服务沟通»] },
    express .user .permission .provider [.«来电拒绝退订或不填问卷»]]

-- 评价 · 用户可评价反馈生成内容他人内容或体验
def paragraph_6658 : Clause :=
  clause 6658 "2@6658" "e4661f993bb39ec3" [
    express .user .permission .provider [.«评价反馈生成内容他人内容或体验»],
    express .provider .effect .user [.«收集反馈改善体验»] { required := [.«已去标识», .«无法重新识别特定个人»] }]

-- 统计 · 平台可能用服务使用设备标识安装概况等运营分析辅助决策
def paragraph_6774 : Clause :=
  clause 6774 "3@6774" "4a4fc4d4cf202c21" [
    express .provider .possibility .user [.«用服务使用设备标识安装概况等运营分析辅助决策»]]

-- 通知 · 设备及系统允许时，平台可能自启动或关联启动保持通知
def paragraph_6873 : Clause :=
  clause 6873 "4@6873" "9b89991dcb2265b4" [
    express .provider .possibility .user [.«自启动或关联启动保持通知»] { required := [.«设备及系统允许»] },
    express .user .permission .provider [.«设置开关通知权限»]]

-- 权限 · 平台对应的效果为申请调用系统权限
def paragraph_7035 : Clause :=
  clause 7035 "@7035" "7aa85bb9330fdcb6" [
    express .provider .effect .user [.«申请调用系统权限»],
    express .provider .ban .user [.«收集权限对应信息»] { excluded := [.«相关功能运行»] },
    express .user .permission .provider [.«拒绝开启权限»],
    express .user .effect .provider [.«不影响基本功能»] { required := [.«拒绝开启权限»] },
    express .user .possibility .provider [.«无法享用附加功能»] { required := [.«拒绝开启权限»] }]

-- 表头 · 系统权限名称
def paragraph_7178 : Clause :=
  clause 7178 "@7178" "747a68b6620bc2ce" [] (reason := "系统权限名称")

-- 表头 · 说明与场景
def paragraph_7183 : Clause :=
  clause 7183 "@7183" "c1a1388257ada736" [] (reason := "说明与场景")

-- 表头 · 关闭与影响
def paragraph_7193 : Clause :=
  clause 7193 "@7193" "fee88d45399dd615" [] (reason := "关闭与影响")

-- 表头 · 操作系统
def paragraph_7202 : Clause :=
  clause 7202 "@7202" "f68c9b61e1fc1f7e" [] (reason := "操作系统")

-- 权限 · 麦克风
def paragraph_7207 : Clause :=
  clause 7207 "@7207" "eb14f0deeeeaa35d" [] (reason := "麦克风")

-- 场景 · 三系统相应版本，使用AI对话或使用打电话或使用录音纪要时，平台对应的效果为申请麦克风语音输入录音
def paragraph_7211 : Clause :=
  clause 7211 "@7211" "d6add4c545799e0e" [
    express .provider .effect .user [.«申请麦克风语音输入录音»]
      { required := [.«三系统相应版本»],
        alternatives := [.«使用AI对话», .«使用打电话», .«使用录音纪要»] }] (sources := [7207])

-- 影响 · 用户可关闭麦克风
def paragraph_7261 : Clause :=
  clause 7261 "@7261" "5f3f9ee8010a16c9" [
    express .user .permission .provider [.«关闭麦克风»],
    express .user .effect .provider [.«无法语音输入通话和录音纪要»]
      { required := [.«关闭麦克风权限»] }] (sources := [7207])

-- 系统 · 安卓苹果鸿蒙
def paragraph_7292 : Clause :=
  clause 7292 "@7292" "e636c9945fc42d42" [] (sources := [7207]) (reason := "安卓苹果鸿蒙")

-- 权限 · 相册
def paragraph_7316 : Clause :=
  clause 7316 "@7316" "a999c3adeed72157" [] (reason := "相册")

-- 场景 · 三系统相应版本，使用AI对话或使用小剧场视频生成或全民唱跳或工具箱助手时，平台对应的效果为申请相册上传或保存照片视频
def paragraph_7319 : Clause :=
  clause 7319 "@7319" "b81e692c4d6b6783" [
    express .provider .effect .user [.«申请相册上传或保存照片视频»]
      { required := [.«三系统相应版本»],
        alternatives := [.«使用AI对话», .«使用小剧场视频生成», .«全民唱跳», .«工具箱助手»] }] (sources := [7316])

-- 影响 · 用户可关闭相册
def paragraph_7398 : Clause :=
  clause 7398 "@7398" "1be7f3c8cd24f9ff" [
    express .user .permission .provider [.«关闭相册»],
    express .user .effect .provider [.«无法选多张参考图生成»] { required := [.«关闭相册权限»] }] (sources := [7316])

-- 系统 · 安卓苹果鸿蒙
def paragraph_7457 : Clause :=
  clause 7457 "@7457" "e636c9945fc42d42" [] (sources := [7316]) (reason := "安卓苹果鸿蒙")

-- 权限 · 相机
def paragraph_7481 : Clause :=
  clause 7481 "@7481" "f61778e647b6a8b0" [] (reason := "相机")

-- 场景 · 三系统相应版本，拍照问答或AI生图或使用小剧场视频生成或AI分身或视频问答或改头像或扫码时，平台对应的效果为申请相机拍摄扫描
def paragraph_7484 : Clause :=
  clause 7484 "@7484" "b93c02a8922f7132" [
    express .provider .effect .user [.«申请相机拍摄扫描»]
      { required := [.«三系统相应版本»],
        alternatives := [.«拍照问答», .«AI生图», .«使用小剧场视频生成», .«AI分身», .«视频问答», .«改头像», .«扫码»] }] (sources := [7481])

-- 影响 · 用户可关闭相机
def paragraph_7559 : Clause :=
  clause 7559 "@7559" "03191aa8300bd4a3" [
    express .user .permission .provider [.«关闭相机»],
    express .user .effect .provider [.«无法问答生图拍照拍头像扫码»]
      { required := [.«关闭相机权限»] }] (sources := [7481])

-- 系统 · 安卓苹果鸿蒙
def paragraph_7608 : Clause :=
  clause 7608 "@7608" "e636c9945fc42d42" [] (sources := [7481]) (reason := "安卓苹果鸿蒙")

-- 权限 · 媒体读取含图片视频音频
def paragraph_7632 : Clause :=
  clause 7632 "@7632" "7c7ab606295a4812" [] (reason := "媒体读取含图片视频音频")

-- 场景 · 安卓，作业批改或PPT创作或AI生图或AI修图或工具箱助手或AI知识库时，平台对应的效果为申请影音读取供本地上传保存
def paragraph_7694 : Clause :=
  clause 7694 "@7694" "3c6d2fa30808a198" [
    express .provider .effect .user [.«申请影音读取供本地上传保存»]
      { required := [.«安卓»],
        alternatives := [.«作业批改», .«PPT创作», .«AI生图», .«AI修图», .«工具箱助手», .«AI知识库»] }] (sources := [7632])

-- 影响 · 安卓时，用户可关闭媒体读取
def paragraph_7790 : Clause :=
  clause 7790 "@7790" "27ce9e76e02bc6dd" [
    express .user .permission .provider [.«关闭媒体读取»] { required := [.«安卓»] },
    express .user .effect .provider [.«相关场景无法上传保存本地文件»]
      { required := [.«安卓», .«关闭媒体权限»] }] (sources := [7632])

-- 系统 · 安卓
def paragraph_7850 : Clause :=
  clause 7850 "@7850" "da01b8c0bb426bb5" [] (sources := [7632]) (reason := "安卓")

-- 权限 · 位置
def paragraph_7858 : Clause :=
  clause 7858 "@7858" "34c1e28c4cf77c42" [] (reason := "位置")

-- 场景 · AI对话且三系统相应版本，路径规划或地点查询或外卖下单或购票时，平台对应的效果为调用高德闪购或大麦并申请位置
def paragraph_7863 : Clause :=
  clause 7863 "@7863" "079811991a1a8433" [
    express .provider .effect .user [.«调用高德闪购或大麦并申请位置»]
      { required := [.«AI对话», .«三系统相应版本»],
        alternatives := [.«路径规划», .«地点查询», .«外卖下单», .«购票»] }] (sources := [7858])

-- 影响 · 用户可关闭位置权限
def paragraph_7945 : Clause :=
  clause 7945 "@7945" "38a2191cbf64c357" [
    express .user .permission .provider [.«关闭位置权限»],
    express .user .effect .provider [.«AI对话无法调用高德闪购大麦规划路径外卖下单或购票»]
      { required := [.«关闭位置权限»] }] (sources := [7858])

-- 系统 · 安卓苹果鸿蒙
def paragraph_7995 : Clause :=
  clause 7995 "@7995" "8f202d46d8cbebaf" [] (sources := [7858]) (reason := "安卓苹果鸿蒙")

-- 权限 · 日历
def paragraph_8020 : Clause :=
  clause 8020 "@8020" "edce23a4997f7242" [] (reason := "日历")

-- 场景 · 使用预约功能且支持预约的部分版本时，平台对应的效果为申请写日历用于预约提醒
def paragraph_8023 : Clause :=
  clause 8023 "@8023" "06d458be6b861be5" [
    express .provider .effect .user [.«申请写日历用于预约提醒»]
      { required := [.«使用预约功能», .«支持预约的部分版本»] }] (sources := [8020])

-- 影响 · 用户可关闭日历
def paragraph_8070 : Clause :=
  clause 8070 "@8070" "f8a00a18ae0cee41" [
    express .user .permission .provider [.«关闭日历»],
    express .user .possibility .provider [.«无法及时收到预约提醒»]
      { required := [.«关闭日历权限»] }] (sources := [8020])

-- 系统 · 苹果安卓鸿蒙
def paragraph_8097 : Clause :=
  clause 8097 "@8097" "9995cc52a2546195" [] (sources := [8020]) (reason := "苹果安卓鸿蒙")

-- 权限 · 通知
def paragraph_8121 : Clause :=
  clause 8121 "@8121" "4b61e0566542cd00" [] (reason := "通知")

-- 场景 · 使用千问App时，平台对应的效果为申请通知权限推功能服务消息
def paragraph_8124 : Clause :=
  clause 8124 "@8124" "4a1da7c9ae2cb3fa" [
    express .provider .effect .user [.«申请通知权限推功能服务消息»]
      { required := [.«使用千问App»] }] (sources := [8121])

-- 影响 · 用户可关闭通知
def paragraph_8166 : Clause :=
  clause 8166 "@8166" "473df9daf14d1cb3" [
    express .user .permission .provider [.«关闭通知»],
    express .user .possibility .provider [.«无法及时接收推送»]
      { required := [.«关闭通知权限»] }] (sources := [8121])

-- 系统 · 安卓苹果鸿蒙
def paragraph_8195 : Clause :=
  clause 8195 "@8195" "e636c9945fc42d42" [] (sources := [8121]) (reason := "安卓苹果鸿蒙")

-- 权限 · 蓝牙
def paragraph_8219 : Clause :=
  clause 8219 "@8219" "f712212a1811ca0f" [] (reason := "蓝牙")

-- 场景 · 使用打电话或语音相关功能时，平台对应的效果为为音视频通话申请蓝牙
def paragraph_8222 : Clause :=
  clause 8222 "@8222" "ec3becf73fdd4012" [
    express .provider .effect .user [.«为音视频通话申请蓝牙»]
      { alternatives := [.«使用打电话», .«语音相关功能»] }] (sources := [8219])

-- 影响 · 用户可关闭蓝牙
def paragraph_8273 : Clause :=
  clause 8273 "@8273" "30795bb1f6b68396" [
    express .user .permission .provider [.«关闭蓝牙»],
    express .user .effect .provider [.«无法用蓝牙设备音视频通话»]
      { required := [.«关闭蓝牙权限»] }] (sources := [8219])

-- 系统 · 安卓苹果鸿蒙
def paragraph_8299 : Clause :=
  clause 8299 "@8299" "e636c9945fc42d42" [] (sources := [8219]) (reason := "安卓苹果鸿蒙")

-- 权限 · 悬浮窗
def paragraph_8323 : Clause :=
  clause 8323 "@8323" "d89a3faf89bebbfe" [] (reason := "悬浮窗")

-- 场景 · 使用录音纪要或AI翻译时，平台对应的效果为引导开启悬浮窗随时调起
def paragraph_8327 : Clause :=
  clause 8327 "@8327" "fe81d1c8ce9f15b9" [
    express .provider .effect .user [.«引导开启悬浮窗随时调起»]
      { alternatives := [.«使用录音纪要», .«AI翻译»] }] (sources := [8323])

-- 影响 · 用户可关闭悬浮窗
def paragraph_8382 : Clause :=
  clause 8382 "@8382" "85158dc2cbf33599" [
    express .user .permission .provider [.«关闭悬浮窗»],
    express .user .effect .provider [.«跨应用无法随时调起纪要翻译»]
      { required := [.«关闭悬浮窗»] }] (sources := [8323])

-- 系统 · 安卓苹果鸿蒙
def paragraph_8417 : Clause :=
  clause 8417 "@8417" "e636c9945fc42d42" [] (sources := [8323]) (reason := "安卓苹果鸿蒙")

-- 权限 · IDFA
def paragraph_8441 : Clause :=
  clause 8441 "@8441" "d290e0adaa7157ba" [] (reason := "IDFA")

-- 场景 · 使用iOS版时，平台对应的效果为申请广告标识用于统计运营安全
def paragraph_8446 : Clause :=
  clause 8446 "@8446" "5b8375347424d3c6" [
    express .provider .effect .user [.«申请广告标识用于统计运营安全»]
      { required := [.«使用iOS版»] }] (sources := [8441])

-- 影响 · 使用iOS版时，用户可关闭广告标识
def paragraph_8507 : Clause :=
  clause 8507 "@8507" "7633ecd24e9a3ecf" [
    express .user .permission .provider [.«关闭广告标识»] { required := [.«使用iOS版»] },
    express .user .effect .provider [.«不影响功能»] { required := [.«关闭广告标识»] }] (sources := [8441])

-- 系统 · 苹果
def paragraph_8528 : Clause :=
  clause 8528 "@8528" "4a29336a4961c38d" [] (sources := [8441]) (reason := "苹果")

-- 权限 · 剪贴板
def paragraph_8532 : Clause :=
  clause 8532 "@8532" "a8509020a842a1ec" [] (reason := "剪贴板")

-- 场景 · 使用千问App时，平台对应的效果为读剪贴板用于快捷输入提示或打开分享口令
def paragraph_8536 : Clause :=
  clause 8536 "@8536" "de1d45e481c9756b" [
    express .provider .effect .user [.«读剪贴板用于快捷输入提示或打开分享口令»]
      { required := [.«使用千问App»] }] (sources := [8532])

-- 关闭 · 用户可系统设置关闭剪贴板
def paragraph_8589 : Clause :=
  clause 8589 "@8589" "afab6d2320f44089" [
    express .user .permission .provider [.«系统设置关闭剪贴板»]] (sources := [8532])

-- 系统 · 安卓苹果鸿蒙
def paragraph_8613 : Clause :=
  clause 8613 "@8613" "8f202d46d8cbebaf" [] (sources := [8532]) (reason := "安卓苹果鸿蒙")

-- 权限 · 屏幕共享
def paragraph_8638 : Clause :=
  clause 8638 "@8638" "5459658d961aefff" [] (reason := "屏幕共享")

-- 场景 · AI打电话且苹果或安卓时，平台对应的效果为申请屏幕共享权限识屏或录播放声
def paragraph_8643 : Clause :=
  clause 8643 "@8643" "a418f4717eb8e8c0" [
    express .provider .effect .user [.«申请屏幕共享权限识屏或录播放声»]
      { required := [.«AI打电话», .«苹果或安卓»] }] (sources := [8638])

-- 限制 · 每次开启屏幕共享且苹果或安卓时，用户应每次单独授权
def paragraph_8692 : Clause :=
  clause 8692 "@8692" "7129571d83fdec6c" [
    express .user .duty .provider [.«每次单独授权»]
      { required := [.«每次开启屏幕共享», .«苹果或安卓»] }] (sources := [8638])

-- 系统 · 安卓苹果
def paragraph_8705 : Clause :=
  clause 8705 "@8705" "6a15044f03d796bc" [] (sources := [8638]) (reason := "安卓苹果")

-- 管理 · 用户可系统或个人中心逐项查看管理权限
def paragraph_8718 : Clause :=
  clause 8718 "@8718" "a37e1de503b6b162" [
    express .user .permission .provider [.«系统或个人中心逐项查看管理权限»],
    express .provider .ban .user [.«继续基于对应权限收集使用»] { required := [.«已关闭对应权限»] },
    express .provider .effect .user [.«不影响此前授权收用»] { required := [.«已关闭对应权限»] }]

-- 例外 · 依法在下述情形收用无需授权同意
def paragraph_8861 : Clause :=
  clause 8861 "@8861" "60b362383a450086" [] (reason := "依法在下述情形收用无需授权同意")

-- 国家 · 涉及国家安全利益或公共利益时，平台无须收用另得同意
def paragraph_8908 : Clause :=
  clause 8908 "1@8908" "c3ee3c0bd6c75157" [
    express .provider .noDuty .user [.«收用另得同意»]
      { required := [.«涉及国家安全利益或公共利益»] }] (sources := [8861])

-- 履责 · 履行法定职责义务或响应政府指示必要时，平台无须收用另得同意
def paragraph_8930 : Clause :=
  clause 8930 "2@8930" "7e453430b767fd49" [
    express .provider .noDuty .user [.«收用另得同意»]
      { required := [.«履行法定职责义务或响应政府指示必要»] }] (sources := [8861])

-- 合同 · 签履用户为一方的协议等书面文件必要时，平台无须收用另得同意
def paragraph_8965 : Clause :=
  clause 8965 "3@8965" "c7b2f08624528982" [
    express .provider .noDuty .user [.«收用另得同意»]
      { required := [.«签履用户为一方的协议等书面文件必要»] }] (sources := [8861])

-- 紧急 · 应对突发公共卫生事件或紧急保护生命健康财产必要时，平台无须收用另得同意
def paragraph_8995 : Clause :=
  clause 8995 "4@8995" "ad73cc38d5bbf11e" [
    express .provider .noDuty .user [.«收用另得同意»]
      { alternatives := [.«应对突发公共卫生事件», .«紧急保护生命健康财产必要»] }] (sources := [8861])

-- 自行 · 用户自行公开且合理范围时，平台无须收用另得同意
def paragraph_9039 : Clause :=
  clause 9039 "5@9039" "64879e8058f0e49e" [
    express .provider .noDuty .user [.«收用另得同意»]
      { required := [.«用户自行公开», .«合理范围»] }] (sources := [8861])

-- 公开 · 合法公开收集且合理范围时，平台无须收用另得同意
def paragraph_9068 : Clause :=
  clause 9068 "6@9068" "24d708c7c95daf36" [
    express .provider .noDuty .user [.«收用另得同意»]
      { required := [.«合法公开收集», .«合理范围»] }] (sources := [8861])

-- 其他 · 法规规定其他情形时，平台无须收用另得同意
def paragraph_9122 : Clause :=
  clause 9122 "7" "fe42d2df59699742" [
    express .provider .noDuty .user [.«收用另得同意»] { required := [.«法规规定其他情形»] }] (sources := [8861])

-- 标识 · 平台可能发Cookie等收集识别存储访问使用信息用于安全运行排查简化表单
def paragraph_9158 : Clause :=
  clause 9158 "1@9158" "5ca36fba7aaa04af" [
    express .provider .possibility .user [.«发Cookie等收集识别存储访问使用信息用于安全运行排查简化表单»],
    express .provider .ban .user [.«Cookie用于政策外目的»]]

-- 管理 · 用户可管理清除Cookie
def paragraph_9373 : Clause :=
  clause 9373 "2@9373" "077dd27b1765b88f" [
    express .user .permission .provider [.«管理清除Cookie»],
    express .user .effect .provider [.«每次访问需重设»] { required := [.«清除或阻止Cookie»] },
    express .user .advice .provider [.«查浏览器设置»]]

-- 合作 · 合作方提供部分服务时，平台可能与合作方共享部分个人信息
def paragraph_9529 : Clause :=
  clause 9529 "@9529" "19a2427dc155876f" [
    express .provider .possibility .user [.«与合作方共享部分个人信息»] { required := [.«合作方提供部分服务»] },
    express .provider .duty .user [.«合作遵守下列原则»]]

-- 最小 · 合作处理时，平台应有合法基础正当目的且限最小必要
def paragraph_9617 : Clause :=
  clause 9617 "四(1)" "045515c3c8087d65" [
    express .provider .duty .user [.«有合法基础正当目的且限最小必要»]
      { required := [.«合作处理»] }] (sources := [9529])

-- 知情 · 合作处理时，平台应充分尊重知情决定权
def paragraph_9672 : Clause :=
  clause 9672 "四(2)" "4076e807b5cc66f9" [
    express .provider .duty .user [.«充分尊重知情决定权»] { required := [.«合作处理»] }] (sources := [9529])

-- 评估 · 合作处理时，平台应采取安全措施审慎评估目的及能力要求遵约
def paragraph_9722 : Clause :=
  clause 9722 "四(3)" "e8112b6d6533ef11" [
    express .provider .duty .user [.«采取安全措施审慎评估目的及能力要求遵约»] { required := [.«合作处理»] },
    express .user .permission .provider [.«查看数据合作方说明»]] (sources := [9529]) (needs := ["共享清单@AQE"])

-- 委托 · 行业通用安全技术且政策所述合法正当必要特定明确目的时，平台可能委托伙伴履职
def paragraph_9842 : Clause :=
  clause 9842 "@9842" "d9a7c094acc1a40d" [
    express .provider .possibility .user [.«委托伙伴履职»]
      { required := [.«行业通用安全技术», .«政策所述合法正当必要特定明确目的»] },
    express .provider .duty .user [.«不明文交身份信息», .«协议要求不得超目的»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触非履责所需信息»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征同意»] { required := [.«用于未委托目的»] }]

-- 共享 · 排除明确同意共享或法定义务必要共享或订履合同必要共享时，平台不得对外共享用户信息
def paragraph_10092 : Clause :=
  clause 10092 "@10092" "70f804e2a9da1a01" [
    express .provider .ban .user [.«对外共享用户信息»]
      { excluded := [.«明确同意共享», .«法定义务必要共享», .«订履合同必要共享»] }]

-- 同意 · 明确同意共享时，平台对应的效果为与服务方共享
def paragraph_10126 : Clause :=
  clause 10126 "1@10126" "1a232cf3f9264cb1" [
    express .provider .effect .user [.«与服务方共享»] { required := [.«明确同意共享»] },
    express .provider .effect .user [.«分享账号用于绑定下单»]
      { required := [.«明确同意共享», .«千问内使用淘宝闪购»] }] (sources := [10092])

-- 履责 · 法定义务必要共享时，平台可能依法或诉仲裁需要或行政司法要求对外共享
def paragraph_10237 : Clause :=
  clause 10237 "2@10237" "aa882b7e741e5bdf" [
    express .provider .possibility .user [.«依法或诉仲裁需要或行政司法要求对外共享»]
      { required := [.«法定义务必要共享»] }] (sources := [10092])

-- 履约 · 订履合同必要共享，千问内闪购下单或千问内大麦下单时，平台对应的效果为按选择向闪购大麦及支付宝共享必要订单信息
def paragraph_10307 : Clause :=
  clause 10307 "3@10307" "796191d9321da141" [
    express .provider .effect .user [.«按选择向闪购大麦及支付宝共享必要订单信息»]
      { required := [.«订履合同必要共享»],
        alternatives := [.«千问内闪购下单», .«千问内大麦下单»] }] (sources := [10092])

-- 组件 · 平台对应的效果为嵌入合作组件
def paragraph_10417 : Clause :=
  clause 10417 "1@10417" "9f103e943a5a3bc6" [
    express .provider .effect .user [.«嵌入合作组件»],
    express .external .possibility .provider [.«采集设备标识运营商等»]] (needs := ["SDK说明@AQK"])

-- 检测 · 平台应检测合作组件安全并严格约定数据保护
def paragraph_10612 : Clause :=
  clause 10612 "2@10612" "28524e6591357c63" [
    express .provider .duty .user [.«检测合作组件安全并严格约定数据保护»]]

-- 协议 · 与其他主体共享时，平台应签保密保护协议并要求依指示政策安全措施处理
def paragraph_10700 : Clause :=
  clause 10700 "3@10700" "60cd537d06b33a03" [
    express .provider .duty .user [.«签保密保护协议并要求依指示政策安全措施处理»] { required := [.«与其他主体共享»] }]

-- 转让 · 排除涉及并购破产清算等时，平台不得转让个人信息
def paragraph_10799 : Clause :=
  clause 10799 "@10799" "609760b88ea50ca6" [
    express .provider .ban .user [.«转让个人信息»] { excluded := [.«涉及并购破产清算等»] },
    express .provider .duty .user [.«要求承接者受政策约束»] { required := [.«并购破产等涉及转让»] },
    express .provider .duty .user [.«要求重新征授权»]
      { required := [.«并购破产等涉及转让»],
        excluded := [.«承接人受政策约束»] },
    express .provider .duty .user [.«依法删除数据»] { required := [.«破产无承接方»] }]

-- 披露 · 排除充分同意或主动选择或依法或依规则保护用户公众人身财产安全时，平台不得公开披露
def paragraph_10980 : Clause :=
  clause 10980 "@10980" "dcd5abe77f5181a6" [
    express .provider .ban .user [.«公开披露»]
      { excluded := [.«充分同意», .«主动选择», .«依法或依规则保护用户公众人身财产安全»] }]

-- 选择 · 充分同意或主动选择时，平台可能披露必要信息
def paragraph_11002 : Clause :=
  clause 11002 "1@11002" "ce3490dcc157490f" [
    express .provider .possibility .user [.«披露必要信息»]
      { alternatives := [.«充分同意», .«主动选择»] }] (sources := [10980])

-- 安全 · 依法或依规则保护用户公众人身财产安全时，平台可能披露用户信息
def paragraph_11063 : Clause :=
  clause 11063 "2@11063" "87c8f3b2137993ec" [
    express .provider .possibility .user [.«披露用户信息»]
      { required := [.«依法或依规则保护用户公众人身财产安全»] }] (sources := [10980])

-- 例外 · 对外提供免事前同意另列
def paragraph_11152 : Clause :=
  clause 11152 "@11152" "e2423467c025be8d" [] (reason := "对外提供免事前同意另列")

-- 国家 · 与国家国防安全有关时，平台无须对外提供先征同意
def paragraph_11180 : Clause :=
  clause 11180 "1@11180" "e83e9799e2957910" [
    express .provider .noDuty .user [.«对外提供先征同意»]
      { required := [.«与国家国防安全有关»] }] (sources := [11152])

-- 公共 · 涉公共安全卫生重大公共利益时，平台无须对外提供先征同意
def paragraph_11198 : Clause :=
  clause 11198 "2@11198" "4cb2858e2b6a7bad" [
    express .provider .noDuty .user [.«对外提供先征同意»]
      { required := [.«涉公共安全卫生重大公共利益»] }] (sources := [11152])

-- 刑事 · 刑事侦查起诉审判执行相关时，平台无须对外提供先征同意
def paragraph_11223 : Clause :=
  clause 11223 "3@11223" "6840d89a1d4c0bb6" [
    express .provider .noDuty .user [.«对外提供先征同意»]
      { required := [.«刑事侦查起诉审判执行相关»] }] (sources := [11152])

-- 紧急 · 维护生命财产等重大权益且难获同意时，平台无须对外提供先征同意
def paragraph_11248 : Clause :=
  clause 11248 "4@11248" "e1ca4698fd102389" [
    express .provider .noDuty .user [.«对外提供先征同意»]
      { required := [.«维护生命财产等重大权益», .«难获同意»] }] (sources := [11152])

-- 公开 · 用户自行公开时，平台无须对外提供先征同意
def paragraph_11287 : Clause :=
  clause 11287 "5@11287" "fb5893c20b03f441" [
    express .provider .noDuty .user [.«对外提供先征同意»] { required := [.«用户自行公开»] }] (sources := [11152])

-- 来源 · 合法公开收集时，平台无须对外提供先征同意
def paragraph_11307 : Clause :=
  clause 11307 "6@11307" "f994b87484e0ac2b" [
    express .provider .noDuty .user [.«对外提供先征同意»] { required := [.«合法公开收集»] }] (sources := [11152])

-- 法定 · 履行法定职责义务或响应政府指示必要时，平台无须对外提供先征同意
def paragraph_11349 : Clause :=
  clause 11349 "7@11349" "016249f48de0aac9" [
    express .provider .noDuty .user [.«对外提供先征同意»]
      { required := [.«履行法定职责义务或响应政府指示必要»] }] (sources := [11152])

-- 查改 · 用户可应用网站我的设置查改头像名称
def paragraph_11410 : Clause :=
  clause 11410 "1@11410" "1fc4a2f56a91a2a2" [
    express .user .permission .provider [.«应用网站我的设置查改头像名称»]]

-- 清单 · 用户可应用关于千问查收集与共享信息清单
def paragraph_11449 : Clause :=
  clause 11449 "2@11449" "ab7f46e5eb54b237" [
    express .user .permission .provider [.«应用关于千问查收集与共享信息清单»]] (needs := ["信息收集清单", "共享清单@AQE"])

-- 授权 · 用户可应用账号管理权限管理绑定账号授权
def paragraph_11551 : Clause :=
  clause 11551 "3@11551" "3f5af40935ac47ca" [
    express .user .permission .provider [.«应用账号管理权限管理绑定账号授权»]]

-- 系统 · 用户可我的隐私与权限管理系统授权
def paragraph_11592 : Clause :=
  clause 11592 "4@11592" "fdb75309cecea05c" [
    express .user .permission .provider [.«我的隐私与权限管理系统授权»]]

-- 记录 · 用户可我的空间查创作生成记录左侧标题查对话
def paragraph_11625 : Clause :=
  clause 11625 "5@11625" "193c6ed701f86dbc" [
    express .user .permission .provider [.«我的空间查创作生成记录左侧标题查对话»]]

-- 协助 · 无法自行操作时，用户可依第九条联系
def paragraph_11722 : Clause :=
  clause 11722 "6@11722" "35bd978af2ea908a" [
    express .user .permission .provider [.«依第九条联系»] { required := [.«无法自行操作»] },
    express .provider .duty .user [.«协助查改»] { required := [.«无法自行操作», .«已联系»] }] (needs := ["第九条"])

-- 复制 · 用户可账号管理或清单复制可自查信息
def paragraph_11791 : Clause :=
  clause 11791 "1@11791" "6c7d37e8a9baeb37" [
    express .user .permission .provider [.«账号管理或清单复制可自查信息»]]

-- 记录 · 用户可依五一途径复制对话创作和其他信息
def paragraph_11857 : Clause :=
  clause 11857 "2@11857" "0a48ae168c6f2c9e" [
    express .user .permission .provider [.«依五一途径复制对话创作和其他信息»]] (needs := ["第五条第一项"])

-- 协助 · 无法自行操作时，用户可依第九条联系
def paragraph_11903 : Clause :=
  clause 11903 "3@11903" "b163026d46423189" [
    express .user .permission .provider [.«依第九条联系»] { required := [.«无法自行操作»] },
    express .provider .duty .user [.«协助复制»] { required := [.«无法自行操作», .«已联系»] }] (needs := ["第九条"])

-- 删除 · 用户可通过应用或网站账号管理删除个人信息
def paragraph_11963 : Clause :=
  clause 11963 "1@11963" "485ed07174d2fb0a" [
    express .user .permission .provider [.«通过应用或网站账号管理删除个人信息»]]

-- 内容 · 用户可左侧设置删除创作纪要笔记喜欢及发布等记录
def paragraph_12002 : Clause :=
  clause 12002 "2@12002" "2bb10b9d8a55d218" [
    express .user .permission .provider [.«左侧设置删除创作纪要笔记喜欢及发布等记录»]]

-- 其他 · 信息处理违法或无明确同意且无其他合法基础或处理严重违约等时，用户可请求请求删除其他信息
def paragraph_12079 : Clause :=
  clause 12079 "3@12079" "50037da26402bdb2" [
    express .user .claim .provider [.«请求删除其他信息»]
      { alternatives := [.«信息处理违法», .«无明确同意且无其他合法基础», .«处理严重违约等»] }]
    (needs := ["第九条"])

-- 备份 · 信息已删且法律和技术限制时，平台可能无法立即从备份删除
def paragraph_12213 : Clause :=
  clause 12213 "4@12213" "c791db5a239abc5f" [
    express .provider .possibility .user [.«无法立即从备份删除»] { required := [.«信息已删», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制进一步处理»] { required := [.«信息已删», .«备份未清除未匿名化»] }]

-- 训练 · 不希望语音通话数据用于训练优化时，用户可权限管理关通话改进
def paragraph_12333 : Clause :=
  clause 12333 "1@12333" "928da59c6aaafed5" [
    express .user .permission .provider [.«权限管理关通话改进»] { required := [.«不希望语音通话数据用于训练优化»] },
    express .user .permission .provider [.«客服在线提交撤回或依九条联系»] { required := [.«不希望其他输入用于评测优化»] },
    express .user .permission .provider [.«模型改进计划设置撤回»]
      { required := [.«不希望其他输入用于评测优化», .«支持该设置版本»] }]
    (needs := ["第九条"])

-- 系统 · 用户可隐私与安全查看改变撤回系统权限
def paragraph_12515 : Clause :=
  clause 12515 "2@12515" "dc2fa8d657d7b102" [
    express .user .permission .provider [.«隐私与安全查看改变撤回系统权限»]]

-- 登录 · 用户可账号管理开关淘宝支付宝登录绑定
def paragraph_12596 : Clause :=
  clause 12596 "3@12596" "f8ed09a875d5c7ae" [
    express .user .permission .provider [.«账号管理开关淘宝支付宝登录绑定»]]

-- 应用 · 用户可应用授权管理开关淘宝闪购飞猪支付宝及AI支付大麦授权
def paragraph_12643 : Clause :=
  clause 12643 "4@12643" "ecf61daad3e5e66f" [
    express .user .permission .provider [.«应用授权管理开关淘宝闪购飞猪支付宝及AI支付大麦授权»]]

-- 联系 · 用户可经披露渠道改撤收集处理授权范围
def paragraph_12707 : Clause :=
  clause 12707 "5@12707" "905ac800323caa19" [
    express .user .permission .provider [.«经披露渠道改撤收集处理授权范围»]]

-- 撤回 · 已撤回同意时，平台应停止基于该同意的处理
def paragraph_12759 : Clause :=
  clause 12759 "6@12759" "99589b5e2ab27c57" [
    express .provider .duty .user [.«停止基于该同意的处理»] { required := [.«已撤回同意»] },
    express .provider .effect .user [.«不影响撤回前处理»] { required := [.«已撤回同意»] }]

-- 注销 · 用户可账号管理或个人信息清单提交注销
def paragraph_12828 : Clause :=
  clause 12828 "1@12828" "3e386456f739a5b9" [
    express .user .permission .provider [.«账号管理或个人信息清单提交注销»],
    express .provider .duty .user [.«提交后十五日内处理完成»] { required := [.«已提交注销申请»] }]

-- 后果 · 已主动注销，排除技术上难删除时，平台应依法删除或匿名化
def paragraph_12928 : Clause :=
  clause 12928 "2@12928" "af5bb81ff4fd208d" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已主动注销»], excluded := [.«技术上难删除»] },
    express .provider .duty .user [.«停止提供产品服务»] { required := [.«已主动注销»] },
    express .provider .duty .user [.«匿名化或仅存储及必要安全处理»]
      { required := [.«已主动注销», .«技术上难删除»],
        excluded := [.«法律法规另有规定»] }]

-- 回复 · 权利请求时，平台可能要求书面或其他证明先核身
def paragraph_13063 : Clause :=
  clause 13063 "1@13063" "e6b8ebb8a0d906a2" [
    express .provider .possibility .user [.«要求书面或其他证明先核身»] { required := [.«权利请求»] },
    express .provider .duty .user [.«请求起十五日内回复»]
      { required := [.«权利请求»] } (reading := .requestClock),
    express .provider .duty .user [.«核验后十五日内回复»]
      { required := [.«权利请求», .«完成核验»] } (reading := .verificationClock)]

-- 限制 · 合理请求时，平台对应的效果为原则不收费
def paragraph_13147 : Clause :=
  clause 13147 "2@13147" "0c7c87e2407c61cd" [
    express .provider .effect .user [.«原则不收费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌情收费»] { required := [.«重复且超合理限度»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«非身份直接关联», .«无理由重复», .«技术成本过高», .«危及他人权益», .«不切实际»] }]

-- 亲属 · 近亲属且身份核实且满足法律要求，排除用户另有安排时，第三方可代行查改删复制等
def paragraph_13294 : Clause :=
  clause 13294 "3@13294" "b477be45ebd82167" [
    express .external .permission .provider [.«代行查改删复制等»]
      { required := [.«近亲属», .«身份核实», .«满足法律要求»],
        excluded := [.«用户另有安排»] }]

-- 不响应 · 以下列免回应权力
def paragraph_13382 : Clause :=
  clause 13382 "@13382" "d748fb4612d64fff" [] (reason := "以下列免回应权力")

-- 义务 · 与履行法定义务相关时，平台有权不响应权利请求
def paragraph_13405 : Clause :=
  clause 13405 "1@13405" "45b8bfc7f4893cc2" [
    express .provider .power .user [.«不响应权利请求»] { required := [.«与履行法定义务相关»] }] (sources := [13382])

-- 国家 · 国家国防安全直接相关时，平台有权不响应权利请求
def paragraph_13427 : Clause :=
  clause 13427 "2@13427" "6ecb1854e28b2ad9" [
    express .provider .power .user [.«不响应权利请求»]
      { required := [.«国家国防安全直接相关»] }] (sources := [13382])

-- 公共 · 公共安全卫生重大利益直接相关时，平台有权不响应权利请求
def paragraph_13447 : Clause :=
  clause 13447 "3@13447" "52f9bb2546b73f1c" [
    express .provider .power .user [.«不响应权利请求»]
      { required := [.«公共安全卫生重大利益直接相关»] }] (sources := [13382])

-- 刑事 · 刑事侦查起诉审判执行直接相关时，平台有权不响应权利请求
def paragraph_13474 : Clause :=
  clause 13474 "4@13474" "7c6ca500fbddcf4c" [
    express .provider .power .user [.«不响应权利请求»]
      { required := [.«刑事侦查起诉审判执行直接相关»] }] (sources := [13382])

-- 恶意 · 充分证据恶意或滥权时，平台有权不响应权利请求
def paragraph_13501 : Clause :=
  clause 13501 "5@13501" "7e3df0993ace7982" [
    express .provider .power .user [.«不响应权利请求»] { required := [.«充分证据恶意或滥权»] }] (sources := [13382])

-- 保护 · 维护生命财产等重大权益且难获同意时，平台有权不响应权利请求
def paragraph_13537 : Clause :=
  clause 13537 "6@13537" "947c6beb9846a85f" [
    express .provider .power .user [.«不响应权利请求»]
      { required := [.«维护生命财产等重大权益», .«难获同意»] }] (sources := [13382])

-- 损害 · 响应将严重损害主体或组织合法权益时，平台有权不响应权利请求
def paragraph_13583 : Clause :=
  clause 13583 "7@13583" "7de7870c84274e67" [
    express .provider .power .user [.«不响应权利请求»]
      { required := [.«响应将严重损害主体或组织合法权益»] }] (sources := [13382])

-- 秘密 · 涉及商业秘密时，平台有权不响应权利请求
def paragraph_13631 : Clause :=
  clause 13631 "8" "ac9edc9457aea24d" [
    express .provider .power .user [.«不响应权利请求»] { required := [.«涉及商业秘密»] }] (sources := [13382])

-- 安全 · 平台尽力合理物理电子管理防护
def paragraph_13661 : Clause :=
  clause 13661 "1@13661" "62ce16f13b23f0a3" [
    express .provider .effort .user [.«合理物理电子管理防护»],
    express .provider .duty .user [.«加密防攻击访问控制安全培训»]]

-- 存储 · 平台尽力避免收集无关信息
def paragraph_13859 : Clause :=
  clause 13859 "2@13859" "6081beeca278d944" [
    express .provider .effort .user [.«避免收集无关信息»],
    express .provider .duty .user [.«仅必要期限保留»] { excluded := [.«法规另定», .«监管另要求»] },
    express .provider .duty .user [.«删除或匿名化»] { required := [.«超保存期限»] }]

-- 风险 · 平台声明免于承担绝对信息安全保证
def paragraph_13973 : Clause :=
  clause 13973 "3@13973" "cbefabdf3fa3b946" [
    express .provider .disclaimer .user [.«绝对信息安全保证»],
    express .user .advice .provider [.«复杂密码定期更换不泄露账号等»]]

-- 事件 · 信息安全事件时，平台应及时告知事件影响措施建议与补救、按监管要求上报
def paragraph_14145 : Clause :=
  clause 14145 "4@14145" "16fe57b232c0b6b3" [
    express .provider .duty .user [.«及时告知事件影响措施建议与补救», .«按监管要求上报»] { required := [.«信息安全事件»] },
    express .provider .duty .user [.«有效公告»] { required := [.«信息安全事件», .«难逐一通知»] }]

-- 停运 · 停止运营时，平台应及时停收、逐一通知或公告、删除或匿名化
def paragraph_14343 : Clause :=
  clause 14343 "5@14343" "17a901c6cfe24c7e" [
    express .provider .duty .user [.«及时停收», .«逐一通知或公告», .«删除或匿名化»] { required := [.«停止运营»] }]

-- 境外 · 境内业务时，平台应境内收集境内存储
def paragraph_14440 : Clause :=
  clause 14440 "6@14440" "1f0445147e5adaca" [
    express .provider .duty .user [.«境内收集境内存储»] { required := [.«境内业务»] },
    express .provider .ban .user [.«传输境外»] { required := [.«境内业务»], excluded := [.«业务确需出境»] },
    express .provider .duty .user [.«严守要求依法告知并获单独同意等»] { required := [.«业务确需出境»] }]

-- 监护 · 未满十八岁时，未成年人应使用前获监护同意
def paragraph_14574 : Clause :=
  clause 14574 "@14574" "245b09f8cd60ba84" [
    express .minor .duty .provider [.«使用前获监护同意»] { required := [.«未满十八岁»] },
    express .minor .duty .provider [.«法定监护协助注册适用实名与设置后再用»] { required := [.«未满十四岁»] }]

-- 儿童 · 未授权收集未成年人信息时，监护人可联系平台
def paragraph_14750 : Clause :=
  clause 14750 "@14750" "5e1b0db5c93bc9ab" [
    express .guardian .permission .provider [.«联系平台»] { required := [.«未授权收集未成年人信息»] },
    express .provider .duty .user [.«及时核查»] { required := [.«收监护人未授权收集通知»] },
    express .provider .duty .user [.«及时删除或匿名化»] { alternatives := [.«核实未授权收集», .«主动发现未授权收集»] },
    express .provider .duty .user [.«依儿童保护规则处理»]
      { required := [.«监护人上传儿童信息», .«明确知悉属儿童信息»] }]
    (needs := ["儿童个人信息保护规则"])

-- 更新 · 政策更新时，平台应按变化更新并短信应用或适当方式通知
def paragraph_15025 : Clause :=
  clause 15025 "@15025" "e4f31ce4d6bfe3f0" [
    express .provider .duty .user [.«按变化更新并短信应用或适当方式通知»] { required := [.«政策更新»] },
    express .provider .ban .user [.«限制原享权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应更显著通知再次告知并依法征同意
def paragraph_15149 : Clause :=
  clause 15149 "@15149" "97e9be5c4333bade" [
    express .provider .duty .user [.«更显著通知再次告知并依法征同意»] { required := [.«重大变更»] }]

-- 联系 · 用户可设置或客服中心反馈
def paragraph_15232 : Clause :=
  clause 15232 "1@15232" "97598081604688cd" [
    express .user .permission .provider [.«设置或客服中心反馈»],
    express .provider .duty .user [.«十五日内回复»] { required := [.«政策疑问意见请求»] },
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意答复»] }]

-- 机构 · 平台对应的效果为已设机构任命负责人
def paragraph_15372 : Clause :=
  clause 15372 "2@15372" "a343189ef7ffc32d" [
    express .provider .effect .user [.«已设机构任命负责人»],
    express .user .permission .provider [.«邮件联系负责人»],
    express .user .advice .provider [.«注明千问说明具体事实»],
    express .provider .possibility .user [.«不回复»] { required := [.«无关政策或权利问题»] }]

-- 企业 · 运营方为上海智信普惠，列注册地
def paragraph_15511 : Clause :=
  clause 15511 "@15511" "d73e31fe288437ad" [] (reason := "运营方为上海智信普惠，列注册地")

-- 个人 · 可识别自然人相关记录排除匿名化
def paragraph_15569 : Clause :=
  clause 15569 "@15569" "a320eff9a647cc7a" [] (reason := "可识别自然人相关记录排除匿名化")

-- 敏感 · 含生物识别医疗精确定位及儿童等
def paragraph_15621 : Clause :=
  clause 15621 "@15621" "759d4f5f47850c71" [] (reason := "含生物识别医疗精确定位及儿童等")

-- 儿童 · 未满十四周岁
def paragraph_15739 : Clause :=
  clause 15739 "@15739" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含设备标识应用进程参数网络环境运营商与组件通信等以版本采集为准
def paragraph_15756 : Clause :=
  clause 15756 "@15756" "65663f4bcca5909d" [] (reason := "含设备标识应用进程参数网络环境运营商与组件通信等以版本采集为准")

-- 日志 · 平台对应的效果为自动收集浏览搜索点击收藏崩溃性能网络访问等记录
def paragraph_16046 : Clause :=
  clause 16046 "@16046" "a106e0faf172dc12" [
    express .provider .effect .user [.«自动收集浏览搜索点击收藏崩溃性能网络访问等记录»]]

-- 去标识 · 不借额外信息不能识别
def paragraph_16137 : Clause :=
  clause 16137 "@16137" "8f19dcfddcc98b50" [] (reason := "不借额外信息不能识别")

-- 匿名 · 不可识别且不可复原
def paragraph_16180 : Clause :=
  clause 16180 "@16180" "4fcfb4e13509efbc" [] (reason := "不可识别且不可复原")

-- 标识 · 平台可能发送Cookie或匿名标识收集识别存储访问信息
def paragraph_16212 : Clause :=
  clause 16212 "@16212" "dcd195fbf60fd36a" [
    express .provider .possibility .user [.«发送Cookie或匿名标识收集识别存储访问信息»]]

def agreement : Agreement where
  version := "alibaba-qwen-privacy-cn-c0129787c02b9bba"
  operator := "上海智信普惠科技有限公司（千问产品）"
  clauses := [
    paragraph_67, paragraph_231, paragraph_504, paragraph_741,
    paragraph_1048, paragraph_1162, paragraph_1347, paragraph_1512,
    paragraph_1584, paragraph_1741, paragraph_1891, paragraph_2042,
    paragraph_2236, paragraph_2462, paragraph_2620, paragraph_2787,
    paragraph_3058, paragraph_3296, paragraph_3677, paragraph_3827,
    paragraph_4186, paragraph_4365, paragraph_4618, paragraph_4738,
    paragraph_4889, paragraph_5093, paragraph_5516, paragraph_5863,
    paragraph_6084, paragraph_6254, paragraph_6518, paragraph_6658,
    paragraph_6774, paragraph_6873, paragraph_7035, paragraph_7178,
    paragraph_7183, paragraph_7193, paragraph_7202, paragraph_7207,
    paragraph_7211, paragraph_7261, paragraph_7292, paragraph_7316,
    paragraph_7319, paragraph_7398, paragraph_7457, paragraph_7481,
    paragraph_7484, paragraph_7559, paragraph_7608, paragraph_7632,
    paragraph_7694, paragraph_7790, paragraph_7850, paragraph_7858,
    paragraph_7863, paragraph_7945, paragraph_7995, paragraph_8020,
    paragraph_8023, paragraph_8070, paragraph_8097, paragraph_8121,
    paragraph_8124, paragraph_8166, paragraph_8195, paragraph_8219,
    paragraph_8222, paragraph_8273, paragraph_8299, paragraph_8323,
    paragraph_8327, paragraph_8382, paragraph_8417, paragraph_8441,
    paragraph_8446, paragraph_8507, paragraph_8528, paragraph_8532,
    paragraph_8536, paragraph_8589, paragraph_8613, paragraph_8638,
    paragraph_8643, paragraph_8692, paragraph_8705, paragraph_8718,
    paragraph_8861, paragraph_8908, paragraph_8930, paragraph_8965,
    paragraph_8995, paragraph_9039, paragraph_9068, paragraph_9122,
    paragraph_9158, paragraph_9373, paragraph_9529, paragraph_9617,
    paragraph_9672, paragraph_9722, paragraph_9842, paragraph_10092,
    paragraph_10126, paragraph_10237, paragraph_10307, paragraph_10417,
    paragraph_10612, paragraph_10700, paragraph_10799, paragraph_10980,
    paragraph_11002, paragraph_11063, paragraph_11152, paragraph_11180,
    paragraph_11198, paragraph_11223, paragraph_11248, paragraph_11287,
    paragraph_11307, paragraph_11349, paragraph_11410, paragraph_11449,
    paragraph_11551, paragraph_11592, paragraph_11625, paragraph_11722,
    paragraph_11791, paragraph_11857, paragraph_11903, paragraph_11963,
    paragraph_12002, paragraph_12079, paragraph_12213, paragraph_12333,
    paragraph_12515, paragraph_12596, paragraph_12643, paragraph_12707,
    paragraph_12759, paragraph_12828, paragraph_12928, paragraph_13063,
    paragraph_13147, paragraph_13294, paragraph_13382, paragraph_13405,
    paragraph_13427, paragraph_13447, paragraph_13474, paragraph_13501,
    paragraph_13537, paragraph_13583, paragraph_13631, paragraph_13661,
    paragraph_13859, paragraph_13973, paragraph_14145, paragraph_14343,
    paragraph_14440, paragraph_14574, paragraph_14750, paragraph_15025,
    paragraph_15149, paragraph_15232, paragraph_15372, paragraph_15511,
    paragraph_15569, paragraph_15621, paragraph_15739, paragraph_15756,
    paragraph_16046, paragraph_16137, paragraph_16180, paragraph_16212]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787
