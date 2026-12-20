import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a

open Lean4Terms.Agreements

-- 阅读 · 用户应使用前认真阅读尤其醒目标记并充分理解同意
def paragraph_74 : Clause :=
  clause 74 "@74" "b8ccf50729eaffa6" [
    express .user .duty .provider [.«使用前认真阅读尤其醒目标记并充分理解同意»],
    express .user .permission .provider [.«通过文末方式联系»]] (needs := ["隐私权政策摘要"])

-- 必要 · 双方对应的效果为基本功能必要信息含手机号账号及即时通信联系人账号列表
def paragraph_288 : Clause :=
  clause 288 "@288" "e93dccf39a8f3b55" [
    express .parties .effect .provider [.«基本功能必要信息含手机号账号及即时通信联系人账号列表»],
    express .user .effect .provider [.«仅同意主要功能收用必要个人信息»] { required := [.«同意基本功能政策»] },
    express .provider .effect .user [.«不代表拓展收集同意»] { required := [.«同意基本功能政策»] },
    express .provider .duty .user [.«另行征求同意»] { required := [.«使用收集个人信息的拓展功能»] }]

-- 中文 · 语言版本不一致时，平台适用顺序为简体中文优先
def paragraph_492 : Clause :=
  clause 492 "@492" "ea0d77e7c63d0289" [
    express .provider .priority .user [.«简体中文优先»]
      { required := [.«语言版本不一致»] }
      (takesPriority := ["本政策多语声明"])]
    (needs := ["本政策多语声明"])

-- 目录 · 内容导航说明
def paragraph_529 : Clause :=
  clause 529 "@529" "89120057848947d5" [] (reason := "内容导航说明")

-- 范围 · 双方对应的效果为覆盖钉钉及宜搭网站软件智能硬件及新形态即时通信和办公
def paragraph_641 : Clause :=
  clause 641 "@641" "87af6a091dd9c500" [
    express .parties .effect .provider [.«覆盖钉钉及宜搭网站软件智能硬件及新形态即时通信和办公»]]

-- 外部 · 关联公司产品服务或第三方产品服务时，双方对应的效果为本政策不适用并另依提供方规则
def paragraph_731 : Clause :=
  clause 731 "@731" "351f7054c3d7902f" [
    express .parties .effect .provider [.«本政策不适用并另依提供方规则»]
      { alternatives := [.«关联公司产品服务», .«第三方产品服务»] }]
    (needs := ["其他提供方规则"])

-- 基本 · 使用基本功能时，用户应授权收用必要信息
def paragraph_814 : Clause :=
  clause 814 "@814" "1fe78db35cb80998" [
    express .user .duty .provider [.«授权收用必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用»] { required := [.«拒绝必要授权»] }]

-- 场景 · 下列具体功能分别判断
def paragraph_875 : Clause :=
  clause 875 "@875" "994b54f0441e39e7" [] (reason := "下列具体功能分别判断")

-- 注册 · 创建钉钉账号时，用户应提交手机号密码
def paragraph_918 : Clause :=
  clause 918 "@918" "87d1942885be63d7" [
    express .user .duty .provider [.«提交手机号密码»] { required := [.«创建钉钉账号»] },
    express .user .effect .provider [.«不能使用钉钉服务»] { required := [.«注册时缺必要信息»] },
    express .user .noDuty .provider [.«注册提供手机号密码»] { required := [.«仅浏览官网介绍»] }]

-- 资料 · 用户可自愿完善姓名头像经历等
def paragraph_1013 : Clause :=
  clause 1013 "@1013" "05912e942996ca2a" [
    express .user .permission .provider [.«自愿完善姓名头像经历等»],
    express .provider .effect .user [.«公开昵称头像性别地区及人格类型»] { required := [.«设置相关信息»] },
    express .parties .effect .provider [.«不影响基本服务»] { required := [.«未提供可选资料»] }]

-- 第三方 · 用户单独同意时，平台可能提供账号信息供第三方注册登录
def paragraph_1135 : Clause :=
  clause 1135 "@1135" "fdcb4fa261cfeeec" [
    express .provider .possibility .user [.«提供账号信息供第三方注册登录»] { required := [.«用户单独同意»] },
    express .provider .possibility .user [.«从第三方获取账号信息绑定»] { required := [.«用户单独同意»] },
    express .provider .duty .user [.«仅在单独同意的授权范围使用»]]

-- 开通 · 钉钉客户端入口访问千问办公时，平台对应的效果为基于钉钉账号开通千问办公账号
def paragraph_1325 : Clause :=
  clause 1325 "@1325" "90424661f9cdcaf6" [
    express .provider .effect .user [.«基于钉钉账号开通千问办公账号»] { required := [.«钉钉客户端入口访问千问办公»] },
    express .user .noDuty .provider [.«重复注册»] { required := [.«钉钉客户端入口访问千问办公»] }]

-- 手机 · 钉钉客户端入口访问千问办公时，平台对应的效果为用手机号唯一标识和绑定
def paragraph_1443 : Clause :=
  clause 1443 "@1443" "154711229fc9f892" [
    express .provider .effect .user [.«用手机号唯一标识和绑定»]
      { required := [.«钉钉客户端入口访问千问办公»] }] (sources := [1325])

-- 展示 · 钉钉客户端入口访问千问办公时，平台对应的效果为用昵称头像作账号展示
def paragraph_1464 : Clause :=
  clause 1464 "@1464" "a8fedd66088fb84c" [
    express .provider .effect .user [.«用昵称头像作账号展示»]
      { required := [.«钉钉客户端入口访问千问办公»] }] (sources := [1325])

-- 接受 · 钉钉客户端入口访问千问办公或钉钉工作台入口访问千问办公时，用户对应的效果为同意千问办公协议及政策
def paragraph_1493 : Clause :=
  clause 1493 "@1493" "ba1b5e309f08e3e3" [
    express .user .effect .provider [.«同意千问办公协议及政策»]
      { alternatives := [.«钉钉客户端入口访问千问办公», .«钉钉工作台入口访问千问办公»] },
    express .parties .effect .provider [.«使用与信息处理受独立文件约束»]]
    (needs := ["千问办公服务协议@AQWO", "千问办公隐私政策@AQWOP"])

-- 核验 · 特定服务或功能时，平台对应的效果为为实名反欺诈安全合规收集验证
def paragraph_1611 : Clause :=
  clause 1611 "@1611" "154a4d9192329bd3" [
    express .provider .effect .user [.«为实名反欺诈安全合规收集验证»] { required := [.«特定服务或功能»] }]

-- 找回 · 使用找回钉钉账号功能时，平台对应的效果为收集真实姓名证件号码找回账号
def paragraph_1683 : Clause :=
  clause 1683 "@1683" "0f9ea99587888ad6" [
    express .provider .effect .user [.«收集真实姓名证件号码找回账号»]
      { required := [.«使用找回钉钉账号功能»] }] (sources := [1611])

-- 实名 · 申请服务商开发者认证管理员等特定角色或使用直播借钱招聘认证登录等指定服务或便捷找回不可用且人工申诉或其他依法需核验时，用户应按页面提示认证提供真实证件或面部等信息并授权权威机构核验或从支付宝取得必要信息
def paragraph_1750 : Clause :=
  clause 1750 "@1750" "5c24c06092e69df8" [
    express .user .duty .provider [.«按页面提示认证提供真实证件或面部等信息并授权权威机构核验或从支付宝取得必要信息»]
      { alternatives := [.«申请服务商开发者认证管理员等特定角色», .«使用直播借钱招聘认证登录等指定服务», .«便捷找回不可用且人工申诉», .«其他依法需核验»] },
    express .provider .duty .user [.«依法记录保存认证资料及结果»] { required := [.«实名实人认证»] },
    express .provider .ban .user [.«用于认证及法定用途以外目的»] { excluded := [.«明示授权»] },
    express .provider .effect .user [.«采光线传感器数据»] { required := [.«面部认证»] },
    express .user .permission .provider [.«安全中心取消实名认证撤回授权»]] (sources := [1611])

-- 消息 · 使用消息收发时，平台对应的效果为记录聊天内容操作日志并同步全部登录设备
def paragraph_2266 : Clause :=
  clause 2266 "@2266" "94fa15cfef04ba64" [
    express .provider .effect .user [.«记录聊天内容操作日志并同步全部登录设备»] { required := [.«使用消息收发»] }]

-- 附件 · 发送图片视频时，用户应授权读取媒体影音
def paragraph_2347 : Clause :=
  clause 2347 "@2347" "1524e05fac4eafc1" [
    express .user .duty .provider [.«授权读取媒体影音»] { required := [.«发送图片视频»] },
    express .user .duty .provider [.«授权存储权限»] { required := [.«发送文件»] }]

-- 拍摄 · 发送语音消息或发送即拍图片或视频时，用户应授权麦克风或摄像头
def paragraph_2405 : Clause :=
  clause 2405 "@2405" "526a6e8e1268c193" [
    express .user .duty .provider [.«授权麦克风或摄像头»] { alternatives := [.«发送语音消息», .«发送即拍图片或视频»] }]

-- 位置 · 聊天共享位置时，平台对应的效果为获取位置及加速度方向压力旋转矢量辅助判断并向对方发送展示
def paragraph_2454 : Clause :=
  clause 2454 "@2454" "8fb71ab3aa7b55e1" [
    express .provider .effect .user [.«获取位置及加速度方向压力旋转矢量辅助判断并向对方发送展示»] { required := [.«聊天共享位置»] }]

-- 强提醒 · 他人发送DING时，平台对应的效果为向注册手机登录设备发信息或拨电话
def paragraph_2540 : Clause :=
  clause 2540 "@2540" "088816b4ebb6f563" [
    express .provider .effect .user [.«向注册手机登录设备发信息或拨电话»] { required := [.«他人发送DING»] },
    express .user .permission .provider [.«授权写入通讯录避免漏接»],
    express .parties .effect .provider [.«不能存电话不影响原服务»] { required := [.«拒绝写入»] }]

-- 音视频 · 音视频通信时，用户应授权摄像头或麦克风
def paragraph_2679 : Clause :=
  clause 2679 "@2679" "e3cdf32a695f1e17" [
    express .user .duty .provider [.«授权摄像头或麦克风»] { required := [.«音视频通信»] },
    express .user .effect .provider [.«无法使用本功能»] { required := [.«拒绝必要音视频授权»] },
    express .provider .effect .user [.«记录语音通话状态非内容用于传输交互»] { required := [.«语音通话»] }]

-- 信号 · 无线连接不稳时，平台可能获取无线网络名及信号强度供音视频优化
def paragraph_2782 : Clause :=
  clause 2782 "@2782" "2a0cc741df1b18eb" [
    express .provider .possibility .user [.«获取无线网络名及信号强度供音视频优化»] { required := [.«无线连接不稳»] }]

-- 录制 · 主持人或联席主持人时，用户可发起会议录制
def paragraph_2838 : Clause :=
  clause 2838 "@2838" "7d795e63fe2225cb" [
    express .user .permission .provider [.«发起会议录制»] { alternatives := [.«主持人», .«联席主持人»] },
    express .provider .effect .user [.«存至用户设备»] { required := [.«本地录制»] },
    express .provider .effect .user [.«保存至云服务器»] { required := [.«云录制»] },
    express .user .effect .provider [.«会议发起人拥有录制文件»]
      { required := [.«会议发起人»] } (reading := .allRecordingFiles),
    express .user .permission .provider [.«共享录制文件给参会人或相关人»]
      { required := [.«会议发起人»] } (reading := .allRecordingFiles),
    express .user .effect .provider [.«会议发起人拥有录制文件»]
      { required := [.«会议发起人», .«云录制»] } (reading := .cloudRecordingOnly),
    express .user .permission .provider [.«共享录制文件给参会人或相关人»]
      { required := [.«会议发起人», .«云录制»] } (reading := .cloudRecordingOnly),
    express .user .duty .provider [.«了解录制责任含是否需事先同意»] { required := [.«会议发起人»] },
    express .provider .disclaimer .user [.«录制行为及内容责任»],
    express .user .effect .provider [.«收到录制提醒»] { required := [.«被录制参会人»] },
    express .user .advice .provider [.«告知主持人并拒绝录制或退会»] { required := [.«被录制参会人», .«不同意录制»] }]

-- 听记 · 主持人时，用户有权设置是否允许成员开启听记
def paragraph_3053 : Clause :=
  clause 3053 "@3053" "60e376aa701c9a54" [
    express .user .power .provider [.«设置是否允许成员开启听记»] { required := [.«主持人»] },
    express .provider .effect .user [.«结合音频主题昵称等生成优化内容»] { required := [.«开启会议听记»] },
    express .user .effect .provider [.«收到听记开启提醒»] { required := [.«参会人», .«开启会议听记»] },
    express .user .advice .provider [.«告知主持人并拒绝转写或退出»] { required := [.«参会人», .«不同意转写»] },
    express .provider .effect .user [.«保存听记»] { required := [.«转写成功»] },
    express .user .effect .provider [.«会议发起人拥有听记文件»] { required := [.«会议发起人», .«转写成功»] }]

-- 训练 · 用户可导入录音或连接授权外设使用听记
def paragraph_3208 : Clause :=
  clause 3208 "@3208" "99cf3b65c1c866ae" [
    express .user .permission .provider [.«导入录音或连接授权外设使用听记»],
    express .provider .effect .user [.«算法处理音视频按具体指令返回结果»]
      { alternatives := [.«使用听记», .«使用会议总结字幕转写翻译等»] },
    express .provider .ban .user [.«用会议内容训练模型»] { excluded := [.«用户单独同意训练»] },
    express .provider .effect .user [.«通过反馈持续改进服务»]]

-- 评分 · 只点正面或负面反馈，排除主动选择服务优化时，平台应只对反馈行为匿名统计
def paragraph_3459 : Clause :=
  clause 3459 "附录(2)(1)" "497132c843a8f554" [
    express .provider .duty .user [.«只对反馈行为匿名统计»]
      { required := [.«只点正面或负面反馈»],
        excluded := [.«主动选择服务优化»] },
    express .provider .ban .user [.«使用听记内容优化服务»]
      { required := [.«只点正面或负面反馈»],
        excluded := [.«主动选择服务优化»] }] (sources := [3208])

-- 优化 · 主动选择服务优化且单独同意服务优化时，平台应仅将所选转录修改音视频会议与参会人发起人标识设备参数等用于评估改进转写总结
def paragraph_3530 : Clause :=
  clause 3530 "附录(2)(2)" "c4fb2fcb92172d8a" [
    express .provider .duty .user [.«仅将所选转录修改音视频会议与参会人发起人标识设备参数等用于评估改进转写总结»]
      { required := [.«主动选择服务优化», .«单独同意服务优化»] },
    express .provider .effect .user [.«申请定位以区分地点»] { required := [.«钉钉智能录音设备录音»] },
    express .provider .duty .user [.«仅本地蓝牙或同局域网双向快传文件及元数据»]
      { required := [.«钉钉智能录音设备录音»] }] (sources := [3208])

-- 声纹 · 主动开启声纹时，平台应按声纹规则处理保护
def paragraph_3796 : Clause :=
  clause 3796 "@3796" "4de8a8afcc6709f3" [
    express .provider .duty .user [.«按声纹规则处理保护»]
      { required := [.«主动开启声纹»] }]
    (needs := ["声纹识别规则@AQWOV"])

-- 纪要 · 主动开启语音通话纪要时，平台对应的效果为只记录文字不含音频声纹
def paragraph_3843 : Clause :=
  clause 3843 "@3843" "01551179e2889050" [
    express .provider .effect .user [.«只记录文字不含音频声纹»] { required := [.«主动开启语音通话纪要»] },
    express .user .effect .provider [.«拥有纪要文件»] { required := [.«主动开启语音通话纪要»] },
    express .user .duty .otherUser [.«事先取得通话对方同意»] { required := [.«主动开启语音通话纪要»] },
    express .user .liability .provider [.«自担相关法律责任»] { required := [.«主动开启语音通话纪要»] }]

-- 跟踪 · F2设备参与视频会议时，平台应仅本地离线处理声音位置面部动作追踪发言人
def paragraph_3923 : Clause :=
  clause 3923 "@3923" "2a5dff764673f7ef" [
    express .provider .duty .user [.«仅本地离线处理声音位置面部动作追踪发言人»] { required := [.«F2设备参与视频会议»] },
    express .provider .ban .user [.«上传后台存储或向第三方共享声位及面部动作»] { required := [.«F2设备参与视频会议»] }]

-- 传感器 · 音视频会议时，平台对应的效果为获取磁场距离加速度光线实现自动息屏及旋转
def paragraph_4049 : Clause :=
  clause 4049 "@4049" "1a94938ea8e5b3aa" [
    express .provider .effect .user [.«获取磁场距离加速度光线实现自动息屏及旋转»] { required := [.«音视频会议»] }]

-- 时区 · 即时通信对方时区不同时，平台对应的效果为收集设备时区向对方显示当地时间
def paragraph_4112 : Clause :=
  clause 4112 "附录(2)(3)" "8b1606e1b0a417d7" [
    express .provider .effect .user [.«收集设备时区向对方显示当地时间»] { required := [.«即时通信对方时区不同»] },
    express .user .permission .provider [.«在展示权限关闭时区展示»]]

-- 处理 · 使用语音输入转写翻译扫码提取文字等时，平台对应的效果为收集输入或所选内容实时处理反馈
def paragraph_4236 : Clause :=
  clause 4236 "附录(2)(4)" "c39ad1d7a79895d9" [
    express .provider .effect .user [.«收集输入或所选内容实时处理反馈»] { required := [.«使用语音输入转写翻译扫码提取文字等»] },
    express .provider .ban .user [.«用于其他目的»] { required := [.«使用语音输入转写翻译扫码提取文字等»] }]

-- 通讯录 · 用户可多途径添加好友
def paragraph_4356 : Clause :=
  clause 4356 "@4356" "6fdce436c8415dad" [
    express .user .permission .provider [.«多途径添加好友»],
    express .user .duty .provider [.«授权访问收集手机通讯录»] { required := [.«需推荐已注册联系人»] },
    express .provider .duty .user [.«最低频率获取且姓名仅客户端本地处理展示»] { required := [.«授权通讯录»] },
    express .provider .ban .user [.«姓名回传服务器或存储»] { required := [.«通讯录本地展示»] },
    express .provider .possibility .user [.«依好友组织互动关系推荐»]]

-- 工具 · 平台对应的效果为提供协作文档笔记项目日历考勤低代码等
def paragraph_4569 : Clause :=
  clause 4569 "@4569" "f583ea80d313caf4" [
    express .provider .effect .user [.«提供协作文档笔记项目日历考勤低代码等»]]

-- 编辑 · 用户可协同编辑及在线项目管理
def paragraph_4639 : Clause :=
  clause 4639 "@4639" "c228dcc97b7c63b1" [
    express .user .permission .provider [.«协同编辑及在线项目管理»],
    express .provider .effect .user [.«显示昵称头像痕迹及历史版本»] { required := [.«协同编辑»] },
    express .user .duty .provider [.«授权定位»] { required := [.«编辑表格地理位置字段实时输入»] },
    express .provider .effect .user [.«收集任务成员权限配置及日志等»] { required := [.«项目管理»] }]

-- 日历 · 用户可添加日程提醒收发邀请订阅日程、授权看系统日历
def paragraph_4904 : Clause :=
  clause 4904 "@4904" "b876eb5fdbde9d55" [
    express .user .permission .provider [.«添加日程提醒收发邀请订阅日程», .«授权看系统日历»],
    express .parties .effect .provider [.«无法查看系统日历不影响其他日历功能»] { required := [.«拒绝日历授权»] },
    express .provider .effect .user [.«自启动并发系统通知»] { required := [.«日程即将开始»] }]

-- 考勤 · 相关主体可打卡签到考勤
def paragraph_5075 : Clause :=
  clause 5075 "@5075" "3e35536c8802e0b5" [
    express .group .permission .provider [.«打卡签到考勤»],
    express .user .duty .provider [.«提供照片提取特征»] { required := [.«组织选人脸打卡»] },
    express .provider .effect .user [.«收定位或无线接入点传感器基站辅助位置判断»] { required := [.«组织选地理位置打卡»] },
    express .provider .effect .user [.«收蓝牙信息»] { required := [.«组织选蓝牙打卡»] },
    express .provider .effect .user [.«采无线信息及位置在客户端本地比对范围»]
      { required := [.«开启极速打卡», .«特定时段»],
        alternatives := [.«从后台打开», .«使用中网络切换»] }]

-- 防作弊 · 防考勤作弊的设备端识别
def paragraph_5394 : Clause :=
  clause 5394 "@5394" "a327b2325ece207a" [] (reason := "防考勤作弊的设备端识别")

-- 安装 · 防考勤作弊时，平台对应的效果为端上识别是否装作弊软件仅回传作弊软件名
def paragraph_5419 : Clause :=
  clause 5419 "附录3(1)" "96f52aba0c817900" [
    express .provider .effect .user [.«端上识别是否装作弊软件仅回传作弊软件名»]
      { required := [.«防考勤作弊»] }] (sources := [5394])

-- 启动 · 防考勤作弊时，平台对应的效果为端上识别是否自动启动仅回传启动的第三方软件名
def paragraph_5446 : Clause :=
  clause 5446 "附录3(2)" "b83517fb614ded9b" [
    express .provider .effect .user [.«端上识别是否自动启动仅回传启动的第三方软件名»]
      { required := [.«防考勤作弊»] }] (sources := [5394])

-- 事件 · 防考勤作弊时，平台对应的效果为识别开发者选项开启
def paragraph_5500 : Clause :=
  clause 5500 "附录3(3)" "45cc46b9a03fa662" [
    express .provider .effect .user [.«识别开发者选项开启»] { required := [.«防考勤作弊»] },
    express .provider .effect .user [.«采集系统交互事件判断自动化»] { required := [.«点击打卡»] },
    express .provider .ban .user [.«向管理员或第三方提供前述设备数据»] { required := [.«防考勤作弊»] },
    express .user .permission .provider [.«查看是否疑似作弊»] { required := [.«本人打卡»] },
    express .administrator .permission .user [.«查看是否疑似作弊»] { required := [.«属组织管理员»] },
    express .external .ban .provider [.«查看是否疑似作弊»] { required := [.«第三人非管理员»] }] (sources := [5394])

-- 宜搭 · 用户可可视化编辑配置并发布低代码业务应用
def paragraph_5646 : Clause :=
  clause 5646 "@5646" "de045ab2a3b9a241" [
    express .user .permission .provider [.«可视化编辑配置并发布低代码业务应用»]]

-- 组织 · 以企业组织用户身份用上述办公功能时，组织对应的效果为所述操作创建提交上传发布等数据均为组织控制数据
def paragraph_5707 : Clause :=
  clause 5707 "@5707" "da653fc46406b0b5" [
    express .organization .effect .user [.«所述操作创建提交上传发布等数据均为组织控制数据»]
      { required := [.«以企业组织用户身份用上述办公功能»] },
    express .provider .ban .organization [.«脱离委托处理»]
      { required := [.«以企业组织用户身份用上述办公功能»] }]
    (needs := ["第五部分客户委托处理"])

-- 消息 · 平台可能电话短信邮件推送工作通知弹窗等发服务与商业信息
def paragraph_5840 : Clause :=
  clause 5840 "@5840" "163e6453ddfe5686" [
    express .provider .possibility .user [.«电话短信邮件推送工作通知弹窗等发服务与商业信息»],
    express .user .permission .provider [.«短信退订或联系客服退订», .«跳过关闭弹窗或设置关闭消息»]]

-- 推送 · 平台对应的效果为启用自启动保障推送
def paragraph_6047 : Clause :=
  clause 6047 "@6047" "e9f5b6a0f32f3bb0" [
    express .provider .effect .user [.«启用自启动保障推送»]]

-- 公开 · 用户可通过服务窗视频号公告直播等公开发布、将文档或听记设为互联网公开
def paragraph_6093 : Clause :=
  clause 6093 "@6093" "fec7136a62d979cc" [
    express .user .permission .provider [.«通过服务窗视频号公告直播等公开发布», .«将文档或听记设为互联网公开»]]

-- 看看 · 关注用户或公众账号时，平台对应的效果为展示所关注对象内容
def paragraph_6174 : Clause :=
  clause 6174 "@6174" "4a335bfa08923e02" [
    express .provider .effect .user [.«展示所关注对象内容»] { required := [.«关注用户或公众账号»] },
    express .provider .effect .user [.«收集所发布评论点赞转发推荐信息并向好友展示»] { required := [.«进行相应操作»] }]

-- 发布 · 平台可能依账号类型及日志判断发布权限
def paragraph_6254 : Clause :=
  clause 6254 "@6254" "c4b3deca5e7f6775" [
    express .provider .possibility .user [.«依账号类型及日志判断发布权限»],
    express .provider .effect .user [.«依法显示最近网络地址属地»] { required := [.«视频号服务窗等发布»] },
    express .anyone .possibility .provider [.«查看文档»] { required := [.«文档设互联网公开»] },
    express .provider .possibility .user [.«向其他用户展示推荐»] { required := [.«文档设互联网公开»] }]

-- 他人 · 发布含他人个人信息内容时，用户应发布前征得同意
def paragraph_6416 : Clause :=
  clause 6416 "@6416" "1044c8898d2b7c02" [
    express .user .duty .otherUser [.«发布前征得同意»] { required := [.«发布含他人个人信息内容»] }]

-- 收藏 · 用户可收藏关注或分享
def paragraph_6479 : Clause :=
  clause 6479 "@6479" "e5bebe1f43e0a31e" [
    express .user .permission .provider [.«收藏关注或分享»],
    express .provider .effect .user [.«收集收藏关注分享历史等日志»] { required := [.«使用相关功能»] }]

-- 摇动 · 用户可摇动进入最近使用
def paragraph_6588 : Clause :=
  clause 6588 "@6588" "000c0c6742abce0a" [
    express .user .permission .provider [.«摇动进入最近使用»],
    express .provider .effect .user [.«收集加速度»] { required := [.«摇一摇»] }]

-- 广告 · 平台可能应用内展示广告
def paragraph_6643 : Clause :=
  clause 6643 "@6643" "6af75c47798218df" [
    express .provider .possibility .user [.«应用内展示广告»],
    express .provider .effect .user [.«收集陀螺仪信息用于设备状态判断»] { required := [.«展示广告»] }]

-- 跳转 · 主动选择跳转第三方应用时，平台可能查询目标应用安装信息
def paragraph_6697 : Clause :=
  clause 6697 "@6697" "9095113857bc011b" [
    express .provider .possibility .user [.«查询目标应用安装信息»] { required := [.«主动选择跳转第三方应用»] }]

-- 运动 · 使用运动计步时，用户应授权运动健康及计步器信息
def paragraph_6773 : Clause :=
  clause 6773 "@6773" "02ad35aa7f3cf0ed" [
    express .user .duty .provider [.«授权运动健康及计步器信息»] { required := [.«使用运动计步»] },
    express .provider .effect .user [.«从第三方应用取步数»] { required := [.«选择同步», .«主动授权»] }]

-- 机器人 · 启用桌面机器人相关识别时，平台对应的效果为摄像头处理人脸数据
def paragraph_6894 : Clause :=
  clause 6894 "@6894" "b26f579d85e52425" [
    express .provider .effect .user [.«摄像头处理人脸数据»] { required := [.«启用桌面机器人相关识别»] }]

-- 唤醒 · 使用注视唤醒时，平台对应的效果为处理面部姿态注视方向及眨眼
def paragraph_6956 : Clause :=
  clause 6956 "附录(三)(1)" "ea3ee9bf5af0404f" [
    express .provider .effect .user [.«处理面部姿态注视方向及眨眼»]
      { required := [.«使用注视唤醒»] }] (sources := [6894])

-- 识别 · 使用主人识别时，平台对应的效果为处理面部特征向量及缩略图
def paragraph_6986 : Clause :=
  clause 6986 "附录(三)(2)" "8388947e8b479a2b" [
    express .provider .effect .user [.«处理面部特征向量及缩略图»] { required := [.«使用主人识别»] },
    express .provider .duty .user [.«仅本地处理存储相关人脸数据»] { required := [.«启用桌面机器人相关识别»] },
    express .provider .ban .user [.«上传或提供第三方», .«用于支付解锁法律身份认证»] { required := [.«启用桌面机器人相关识别»] },
    express .user .permission .provider [.«关闭或重新录入»],
    express .provider .duty .user [.«删除本地人脸数据»]
      { alternatives := [.«关闭相关识别», .«重新录入»] }] (sources := [6894])

-- 匹配 · 平台对应的效果为收用设备标识参数应用系统日志基础及组织信息预测偏好匹配服务
def paragraph_7129 : Clause :=
  clause 7129 "@7129" "e0b8d8b134364c8a" [
    express .provider .effect .user [.«收用设备标识参数应用系统日志基础及组织信息预测偏好匹配服务»]]

-- 个性 · 用户可关闭个性化内容推送
def paragraph_7405 : Clause :=
  clause 7405 "@7405" "5aa15f906cdfdd97" [
    express .user .permission .provider [.«关闭个性化内容推送»]]

-- 广告 · 用户可管理程序化广告
def paragraph_7450 : Clause :=
  clause 7450 "@7450" "e04abf08603dd66f" [
    express .user .permission .provider [.«管理程序化广告»]]

-- 核验 · 联系客服时，用户应提供必要个人信息核验身份
def paragraph_7518 : Clause :=
  clause 7518 "@7518" "7874cf4237ad2493" [
    express .user .duty .provider [.«提供必要个人信息核验身份»] { required := [.«联系客服»] }]

-- 保存 · 客服处理时，平台对应的效果为保存工单沟通证明联系方式等
def paragraph_7570 : Clause :=
  clause 7570 "@7570" "d3136539367c967e" [
    express .provider .effect .user [.«保存工单沟通证明联系方式等»] { required := [.«客服处理»] }]

-- 质量 · 平台可能为提供改进服务的合理需要使用客服信息问卷答复等
def paragraph_7660 : Clause :=
  clause 7660 "@7660" "243dc23b452b8dc9" [
    express .provider .possibility .user [.«为提供改进服务的合理需要使用客服信息问卷答复等»]]

-- 安全 · 平台对应的效果为为反欺诈与安全收设备标识参数应用系统网络传感运营商广播组件等信息
def paragraph_7742 : Clause :=
  clause 7742 "@7742" "b2495a23f24fe8de" [
    express .provider .effect .user [.«为反欺诈与安全收设备标识参数应用系统网络传感运营商广播组件等信息»],
    express .provider .possibility .user [.«结合前述信息及账号日志与关联合作方合法提供信息评估安全核验识别违规防范事件并依法处置»]]

-- 权限 · 平台可能通过系统权限收用个人信息
def paragraph_8202 : Clause :=
  clause 8202 "@8202" "df942aae0e9a1fe6" [
    express .provider .possibility .user [.«通过系统权限收用个人信息»],
    express .user .permission .provider [.«在设备或应用设置查看管理开关权限»],
    express .user .effect .provider [.«视为取消该权限授权»] { required := [.«关闭系统权限»] },
    express .provider .ban .user [.«基于该权限继续收用»] { required := [.«关闭系统权限»] },
    express .parties .effect .provider [.«对应服务不能继续且不影响先前授权收用»] { required := [.«关闭系统权限»] }]

-- 说明 · 用户可查阅应用权限申请使用说明
def paragraph_8393 : Clause :=
  clause 8393 "@8393" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查阅应用权限申请使用说明»]] (needs := ["钉钉应用权限说明@ADPA"])

-- 标识 · 平台可能发送Cookie及匿名标识记录访问用于安全性能排障和便利
def paragraph_8433 : Clause :=
  clause 8433 "@8433" "d02d2d48eaa9bbbb" [
    express .provider .possibility .user [.«发送Cookie及匿名标识记录访问用于安全性能排障和便利»],
    express .provider .ban .user [.«用Cookie作政策外用途»]]

-- 清除 · 平台可能用Cookie展示感兴趣信息功能
def paragraph_8663 : Clause :=
  clause 8663 "@8663" "8ce01e4298465661" [
    express .provider .possibility .user [.«用Cookie展示感兴趣信息功能»],
    express .user .permission .provider [.«清除或拒绝Cookie»],
    express .user .possibility .provider [.«无法使用依赖功能»] { required := [.«清除或拒绝Cookie»] }]

-- 他人 · 提供他人个人信息时，用户应事先确保已获合法授权
def paragraph_8800 : Clause :=
  clause 8800 "附录1" "944b0f945bb6826b" [
    express .user .duty .provider [.«事先确保已获合法授权»] { required := [.«提供他人个人信息»] }]

-- 目的 · 新功能与现有服务相关时，平台对应的效果为原则上与原目的直接合理关联
def paragraph_8851 : Clause :=
  clause 8851 "附录2" "9ba72f3b007a2ca7" [
    express .provider .effect .user [.«原则上与原目的直接合理关联»] { required := [.«新功能与现有服务相关»] },
    express .provider .duty .user [.«另行说明内容范围目的以事先征同意»] { excluded := [.«与原目的直接或合理关联»] },
    express .provider .ban .user [.«将数据用于模型训练»] { excluded := [.«单独授权模型训练»] }]

-- 专项 · 用户可查阅算法说明
def paragraph_9055 : Clause :=
  clause 9055 "附录3" "d05149db37268986" [
    express .user .permission .provider [.«查阅算法说明»],
    express .provider .priority .user [.«钉钉AI信息处理以专项规则为准»]
      { required := [.«钉钉AI服务»] }
      (takesPriority := ["钉钉AI服务个人信息处理规则@ADAIP"])]
    (needs := ["钉钉AI服务个人信息处理规则@ADAIP", "钉钉算法服务说明@AQWNB"])

-- 例外 · 依法可不征同意处理的列明事由，各自仍需事实依据
def paragraph_9113 : Clause :=
  clause 9113 "附录4" "94e18742802b6f5b" [] (reason := "依法可不征同意处理的列明事由，各自仍需事实依据")

-- 合同 · 订立履行合同所必需或依法制定的劳动规章及依法签订的集体合同下人资管理所必需时，平台可能不征同意处理
def paragraph_9159 : Clause :=
  clause 9159 "附录4(1)" "19df622b33a3519e" [
    express .provider .possibility .user [.«不征同意处理»]
      { alternatives := [.«订立履行合同所必需», .«依法制定的劳动规章及依法签订的集体合同下人资管理所必需»] }] (sources := [9113])

-- 法定 · 履行法定职责义务所必需时，平台可能不征同意处理
def paragraph_9220 : Clause :=
  clause 9220 "附录4(2)" "861e382a3afea7ed" [
    express .provider .possibility .user [.«不征同意处理»] { required := [.«履行法定职责义务所必需»] },
    express .provider .possibility .user [.«共享个人信息»]
      { alternatives := [.«法规诉讼争议解决所需», .«机关依法要求», .«履行法定义务所必需»] }] (sources := [9113])

-- 紧急 · 应对突发公共卫生事件所必需或紧急保护自然人生命健康财产所必需时，平台可能不征同意处理
def paragraph_9312 : Clause :=
  clause 9312 "附录4(3)" "50d5271eb2448656" [
    express .provider .possibility .user [.«不征同意处理»]
      { alternatives := [.«应对突发公共卫生事件所必需», .«紧急保护自然人生命健康财产所必需»] }] (sources := [9113])

-- 公益 · 公益新闻监督等且合理范围时，平台可能不征同意处理
def paragraph_9354 : Clause :=
  clause 9354 "附录4(4)" "47c19b63511ac337" [
    express .provider .possibility .user [.«不征同意处理»]
      { required := [.«公益新闻监督等», .«合理范围»] }] (sources := [9113])

-- 公开 · 合理范围，本人公开或其他合法公开时，平台可能不征同意处理
def paragraph_9391 : Clause :=
  clause 9391 "附录4(5)" "768b0f3867c3bb5e" [
    express .provider .possibility .user [.«不征同意处理»]
      { required := [.«合理范围»],
        alternatives := [.«本人公开», .«其他合法公开»] }] (sources := [9113])

-- 其他 · 法律行政法规规定的其他情形时，平台可能不征同意处理
def paragraph_9424 : Clause :=
  clause 9424 "附录4(6)" "f3702b34d5ddc1f9" [
    express .provider .possibility .user [.«不征同意处理»]
      { required := [.«法律行政法规规定的其他情形»] }] (sources := [9113])

-- 清单 · 用户可查阅个人信息收集清单
def paragraph_9443 : Clause :=
  clause 9443 "附录5" "2ba70d31b03a1b4c" [
    express .user .permission .provider [.«查阅个人信息收集清单»]] (needs := ["钉钉个人信息收集清单@ADPF"])

-- 合作 · 以下三项系合作原则
def paragraph_9543 : Clause :=
  clause 9543 "@9543" "82e0e25d711f1a5a" [] (reason := "以下三项系合作原则")

-- 最小 · 合作处理时，平台应限合法基础正当目的及最小必要范围
def paragraph_9562 : Clause :=
  clause 9562 "附录1(1)" "9289b91d37f933e1" [
    express .provider .duty .user [.«限合法基础正当目的及最小必要范围»]
      { required := [.«合作处理»] }] (sources := [9543])

-- 决定 · 合作处理时，平台应尊重知情及决定权
def paragraph_9616 : Clause :=
  clause 9616 "附录1(2)" "148bac3d77d0a9ef" [
    express .provider .duty .user [.«尊重知情及决定权»] { required := [.«合作处理»] }] (sources := [9543])

-- 安全 · 合作处理时，平台应保障信息安全评估合作目的和安全能力要求履约
def paragraph_9660 : Clause :=
  clause 9660 "附录1(3)" "f84bc5748a167d53" [
    express .provider .duty .user [.«保障信息安全评估合作目的和安全能力要求履约»]
      { required := [.«合作处理»] }] (sources := [9543])

-- 范围 · 双方对应的效果为合作含提供相关服务的关联方与第三方
def paragraph_9753 : Clause :=
  clause 9753 "@9753" "c629f0136dbc8aac" [
    express .parties .effect .provider [.«合作含提供相关服务的关联方与第三方»],
    express .user .permission .provider [.«查阅合作方说明»]] (needs := ["钉钉共享个人信息清单@ADPS"])

-- 委托 · 平台可能委托合作方处理代履职能
def paragraph_9828 : Clause :=
  clause 9828 "@9828" "39f4a3dffa242d0b" [
    express .provider .possibility .user [.«委托合作方处理代履职能»],
    express .provider .duty .user [.«限声明目的和履职所需信息且约定不得超范围»] { required := [.«委托合作方»] },
    express .external .duty .user [.«单独征同意»] { required := [.«合作方拟作委托外用途»] }]

-- 共同 · 共同处理个人信息时，平台应依法签约约定权利义务确保合规与安全
def paragraph_10000 : Clause :=
  clause 10000 "@10000" "b0a8195e619f0af2" [
    express .provider .duty .user [.«依法签约约定权利义务确保合规与安全»] { required := [.«共同处理个人信息»] }]

-- 应用 · 使用第三方小程序应用助理插件等时，第三方对应的效果为合作方按本人或管理员页面授权用头像昵称等
def paragraph_10096 : Clause :=
  clause 10096 "@10096" "7b0c98139f7dbf3d" [
    express .external .effect .user [.«合作方按本人或管理员页面授权用头像昵称等»]
      { required := [.«使用第三方小程序应用助理插件等»] }]
    (needs := ["开通授权页"])

-- 广告 · 平台对应的效果为采用通用安全技术后委托处理广告覆盖效果信息
def paragraph_10229 : Clause :=
  clause 10229 "@10229" "250537161522c1c7" [
    express .provider .effect .user [.«采用通用安全技术后委托处理广告覆盖效果信息»],
    express .provider .ban .user [.«委托合作方处理个人身份信息»] { required := [.«广告委托»] }]

-- 安全 · 保障安全权益时，第三方可能使用必要设备账号日志
def paragraph_10307 : Clause :=
  clause 10307 "附录(3).A" "94b9758e94689b55" [
    express .external .possibility .user [.«使用必要设备账号日志»] { required := [.«保障安全权益»] }]

-- 分析 · 分析稳定性时，第三方可能使用服务情况设备标识安装使用等信息
def paragraph_10363 : Clause :=
  clause 10363 "附录(3).B" "10a616b21e961639" [
    express .external .possibility .user [.«使用服务情况设备标识安装使用等信息»] { required := [.«分析稳定性»] }]

-- 科研 · 科研目的正当且确保数据安全时，平台可能与合作方用匿名化数据
def paragraph_10430 : Clause :=
  clause 10430 "附录(3).C" "7b172b4726b90d21" [
    express .provider .possibility .user [.«与合作方用匿名化数据»] { required := [.«科研目的正当», .«确保数据安全»] }]

-- 机构 · 与征信金融等机构签署相应授权文件且在授权同意及政策范围内时，平台对应的效果为统计分析加工并提供处理结果
def paragraph_10517 : Clause :=
  clause 10517 "@10517" "0dcdebc2614f9a6c" [
    express .provider .effect .user [.«统计分析加工并提供处理结果»]
      { required := [.«与征信金融等机构签署相应授权文件», .«在授权同意及政策范围内»] }]

-- 其他 · 平台可能委托基础设施等其他支持业务合作方处理
def paragraph_10620 : Clause :=
  clause 10620 "@10620" "19210e762561d612" [
    express .provider .possibility .user [.«委托基础设施等其他支持业务合作方处理»]]

-- 嵌入 · 平台对应的效果为嵌入授权伙伴组件
def paragraph_10675 : Clause :=
  clause 10675 "@10675" "71dd12c09cb98de8" [
    express .provider .effect .user [.«嵌入授权伙伴组件»],
    express .provider .duty .user [.«严格检测接口及组件安全并约定数据保护»]]

-- 详情 · 用户可查阅接入组件详情
def paragraph_10810 : Clause :=
  clause 10810 "@10810" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查阅接入组件详情»]] (needs := ["钉钉SDK清单@ADPK"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收方名称及联系方式
def paragraph_10836 : Clause :=
  clause 10836 "@10836" "bbc40761d451499e" [
    express .provider .duty .user [.«告知接收方名称及联系方式»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行本政策及法定义务»] { required := [.«主体变动接收数据»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«主体变动接收数据», .«变更原目的和方式»] }]

-- 公开 · 排除用户主动选择或已另获单独同意或平台确认违法违约违规或保护他人人身财产安全时，平台不得公开披露个人信息
def paragraph_10946 : Clause :=
  clause 10946 "@10946" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«用户主动选择», .«已另获单独同意», .«平台确认违法违约违规», .«保护他人人身财产安全»] }]

-- 选择 · 用户主动选择或已另获单独同意时，平台可能公开披露个人信息
def paragraph_10969 : Clause :=
  clause 10969 "附录1@10969" "e9ca1bb6a33b2a44" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«用户主动选择», .«已另获单独同意»] }] (sources := [10946])

-- 处置 · 平台确认违法违约违规或保护他人人身财产安全时，平台可能披露个人信息含违规行为及措施
def paragraph_11012 : Clause :=
  clause 11012 "附录2@11012" "aff2bc596f1440a0" [
    express .provider .possibility .user [.«披露个人信息含违规行为及措施»]
      { alternatives := [.«平台确认违法违约违规», .«保护他人人身财产安全»] }] (sources := [10946])

-- 停运 · 停止运营产品或服务时，平台应及时停止收集、个别或公告通知、删除或匿名化所持关停服务相关个人信息
def paragraph_11098 : Clause :=
  clause 11098 "@11098" "f12e546e7349c6a4" [
    express .provider .duty .user [.«及时停止收集», .«个别或公告通知», .«删除或匿名化所持关停服务相关个人信息»]
      { required := [.«停止运营产品或服务»] }]

-- 控制 · 手机号注册并加入组织以成员身份办公协同时，平台对应的效果为按管理员配置操作指令记录提交产生的组织控制数据
def paragraph_11231 : Clause :=
  clause 11231 "@11231" "24e1c90a9581b3b8" [
    express .provider .effect .user [.«按管理员配置操作指令记录提交产生的组织控制数据»]
      { required := [.«手机号注册并加入组织以成员身份办公协同»] }]

-- 分配 · 手机号注册并加入组织以成员身份办公协同时，平台可能组织控制含所分配职位部门行业邮箱电话等
def paragraph_11365 : Clause :=
  clause 11365 "附录1)" "ca521be9fe585d46" [
    express .provider .possibility .user [.«组织控制含所分配职位部门行业邮箱电话等»]
      { required := [.«手机号注册并加入组织以成员身份办公协同»] }] (sources := [11231])

-- 工具 · 使用组织开通功能时，平台可能组织控制含生物特征考勤位置与审批日志日程等及属于组织的钉盘文件等信息
def paragraph_11406 : Clause :=
  clause 11406 "附录2)" "37f780876b8447b2" [
    express .provider .possibility .user [.«组织控制含生物特征考勤位置与审批日志日程等及属于组织的钉盘文件等信息»]
      { required := [.«使用组织开通功能»] }] (sources := [11231])

-- 硬件 · 组织用考勤机或门禁等指定硬件时，组织可能要求录指纹或脸照
def paragraph_11539 : Clause :=
  clause 11539 "附录2)@11539" "27620f988644e0e8" [
    express .organization .possibility .user [.«要求录指纹或脸照»] { required := [.«组织用考勤机或门禁等指定硬件»] },
    express .provider .effect .user [.«提取处理指纹或人脸特征»] { required := [.«用相关识别硬件并录入»] },
    express .provider .effect .user [.«收无线网络信息»]
      { required := [.«组织用智能办公网络设备»],
        alternatives := [.«扫码绑定», .«首次一键连网»] }] (sources := [11231])

-- 交易 · 开通官方服务或第三方应用时，平台可能组织控制含订单交易信息
def paragraph_11767 : Clause :=
  clause 11767 "附录3)" "b055c975e7b4480c" [
    express .provider .possibility .user [.«组织控制含订单交易信息»]
      { required := [.«开通官方服务或第三方应用»] }] (sources := [11231])

-- 人事 · 组织开通相关服务并上传或要求提供时，平台可能组织控制含身份任职教育地址银行卡及紧急外部联系人等
def paragraph_11830 : Clause :=
  clause 11830 "附录4)" "1308e83cab1c607f" [
    express .provider .possibility .user [.«组织控制含身份任职教育地址银行卡及紧急外部联系人等»]
      { required := [.«组织开通相关服务并上传或要求提供»] }] (sources := [11231])

-- 学校 · 学校开通相关教育服务并上传或要求提供时，平台可能组织控制含家长联系方式学生身份脸照班级等
def paragraph_12029 : Clause :=
  clause 12029 "附录5)" "48fa3c62ae245ab9" [
    express .provider .possibility .user [.«组织控制含家长联系方式学生身份脸照班级等»]
      { required := [.«学校开通相关教育服务并上传或要求提供»] }] (sources := [11231])

-- 单聊 · 使用组织所属内部或外部群时，平台可能组织控制含即时通信文件多媒体会话等
def paragraph_12141 : Clause :=
  clause 12141 "附录6)" "ec7e760dad8c5b3a" [
    express .provider .possibility .user [.«组织控制含即时通信文件多媒体会话等»] { required := [.«使用组织所属内部或外部群»] },
    express .user .effect .provider [.«离职后在职同事单聊相关通信信息不可见»]
      { required := [.«组织付费开启相关专属安全服务», .«与同组织成员在职期间单聊», .«已经离职»] }] (sources := [11231])

-- 日志 · 为人资信息数据安全开通安全应用时，平台可能组织控制含设备登录加入组织文件群与截录屏日志
def paragraph_12314 : Clause :=
  clause 12314 "附录7)" "b985cd6551afb67a" [
    express .provider .possibility .user [.«组织控制含设备登录加入组织文件群与截录屏日志»]
      { required := [.«为人资信息数据安全开通安全应用»] }] (sources := [11231])

-- 其他 · 组织提交含个人信息数据时，平台可能组织控制含组织提交的其他个人数据
def paragraph_12465 : Clause :=
  clause 12465 "附录8)" "f33c4693b20c5f4b" [
    express .provider .possibility .user [.«组织控制含组织提交的其他个人数据»]
      { required := [.«组织提交含个人信息数据»] }] (sources := [11231])

-- 交叉 · 交叉域最终用户所生数据且最终用户明示授权同意时，平台可能组织控制含普通群非在职同事单聊等交叉数据
def paragraph_12491 : Clause :=
  clause 12491 "附录9)" "405b0dc8a02f500f" [
    express .provider .possibility .user [.«组织控制含普通群非在职同事单聊等交叉数据»]
      { required := [.«交叉域最终用户所生数据», .«最终用户明示授权同意»] },
    express .provider .ban .organization [.«向组织或管理员共享上述数据»]
      { required := [.«交叉域最终用户所生数据»],
        excluded := [.«最终用户授权同意»] }] (sources := [11231])

-- 企业号 · 组织分配办公企业账号时，组织对应的效果为企业账号登录使用所生全部数据归组织控制
def paragraph_12641 : Clause :=
  clause 12641 "@12641" "9ef8e0ecee644da5" [
    express .organization .effect .user [.«企业账号登录使用所生全部数据归组织控制»] { required := [.«组织分配办公企业账号»] },
    express .user .advice .provider [.«避免用企业账号处理私人信息»],
    express .user .ban .provider [.«以自主操作否定组织控制权»] { required := [.«组织分配办公企业账号»] }]

-- 路径 · 组织控制数据时，组织应告知收用目的方式范围
def paragraph_12767 : Clause :=
  clause 12767 "附录3@12767" "4529bb77e1979d44" [
    express .organization .duty .user [.«告知收用目的方式范围»] { required := [.«组织控制数据»] },
    express .user .duty .organization [.«联系组织或管理员处理»]
      { required := [.«组织控制数据»],
        alternatives := [.«对内容有疑问», .«主张个人信息权益»] },
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«组织控制数据»] },
    express .provider .ban .organization [.«超管理员委托指令处理»] { required := [.«组织控制数据»] }]

-- 收集 · 组织上传通讯信息等或要求最终用户提交人事等信息前时，组织应仅收运营管理必需、充分告知目的范围方式并获得授权同意
def paragraph_12912 : Clause :=
  clause 12912 "附录3@12912" "7941f9a57fd75dd0" [
    express .organization .duty .user [.«仅收运营管理必需», .«充分告知目的范围方式并获得授权同意»]
      { required := [.«组织上传通讯信息等或要求最终用户提交人事等信息前»] }]

-- 必要 · 在管理员开通办公沟通协同目的内，订立履行合同所必需或依法制定的劳动规章及依法签订的集体合同下人资管理所必需时，组织可作为处理者处理并委托钉钉合理必要处理
def paragraph_13035 : Clause :=
  clause 13035 "附录3@13035" "d61dca0c89a4dfd4" [
    express .organization .permission .user [.«作为处理者处理并委托钉钉合理必要处理»]
      { required := [.«在管理员开通办公沟通协同目的内»],
        alternatives := [.«订立履行合同所必需», .«依法制定的劳动规章及依法签订的集体合同下人资管理所必需»] }]

-- 权利 · 用户可通过安全中心提交数据权利请求
def paragraph_13195 : Clause :=
  clause 13195 "@13195" "10ede5ea1aa18b9b" [
    express .user .permission .provider [.«通过安全中心提交数据权利请求»],
    express .provider .duty .user [.«依法响应请求»] { required := [.«收到数据权利请求»] }]

-- 查阅 · 用户可依列明路径查阅更正补充
def paragraph_13289 : Clause :=
  clause 13289 "@13289" "7c0c72f94745719e" [
    express .user .permission .provider [.«依列明路径查阅更正补充»]]

-- 组织 · 组织可通过后台查询更正组织控制信息、工作台开关基础第三方自建应用
def paragraph_13312 : Clause :=
  clause 13312 "附录1@13312" "2b3a2f199a29ca80" [
    express .organization .permission .provider [.«通过后台查询更正组织控制信息», .«工作台开关基础第三方自建应用»]] (sources := [13289])

-- 手机 · 用户可登录手机端查询更正资料与账号相关信息
def paragraph_13457 : Clause :=
  clause 13457 "附录2(1)" "a0b06654cfca22ca" [
    express .user .permission .provider [.«登录手机端查询更正资料与账号相关信息»]] (sources := [13289])

-- 帮助 · 用户可通过手机端客服在线咨询
def paragraph_13547 : Clause :=
  clause 13547 "附录2(2)" "9000411d46d59128" [
    express .user .permission .provider [.«通过手机端客服在线咨询»]] (sources := [13289])

-- 复制 · 下列两种途径可以复制信息
def paragraph_13588 : Clause :=
  clause 13588 "@13588" "52fd8ba5e4739237" [] (reason := "下列两种途径可以复制信息")

-- 下载 · 用户可经个人信息查询与下载复制
def paragraph_13605 : Clause :=
  clause 13605 "附录1@13605" "a7320e34e345cabb" [
    express .user .permission .provider [.«经个人信息查询与下载复制»]] (sources := [13588])

-- 查询 · 用户可通过查阅更正补充路径查询后复制
def paragraph_13638 : Clause :=
  clause 13638 "附录2@13638" "7b365028ffadbad0" [
    express .user .permission .provider [.«通过查阅更正补充路径查询后复制»]] (sources := [13588])

-- 删除 · 用户可按查阅更正途径删除部分或申请注销删全部
def paragraph_13683 : Clause :=
  clause 13683 "@13683" "44ab9fcbed52bc23" [
    express .user .permission .provider [.«按查阅更正途径删除部分或申请注销删全部»]] (sources := [13289])

-- 主动 · 下列事由可联系请求删除，保留法定和技术障碍
def paragraph_13735 : Clause :=
  clause 13735 "@13735" "7d3525e36ad75fab" [] (reason := "下列事由可联系请求删除，保留法定和技术障碍")

-- 目的 · 排除法定保存期未满或技术删除困难，目的已实现或目的无法实现或为目的不再必要时，平台应主动删除个人信息
def paragraph_13781 : Clause :=
  clause 13781 "附录1@13781" "72bae9e4799f5bc3" [
    express .provider .duty .user [.«主动删除个人信息»]
      { excluded := [.«法定保存期未满», .«技术删除困难»],
        alternatives := [.«目的已实现», .«目的无法实现», .«为目的不再必要»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«为目的不再必要»] }] (sources := [13735])
    (needs := ["本节删除障碍"])

-- 期满 · 排除法定保存期未满或技术删除困难，停止提供产品或服务或保存期届满时，平台应主动删除个人信息
def paragraph_13812 : Clause :=
  clause 13812 "附录2@13812" "340d9c72caf37076" [
    express .provider .duty .user [.«主动删除个人信息»]
      { excluded := [.«法定保存期未满», .«技术删除困难»],
        alternatives := [.«停止提供产品或服务», .«保存期届满»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { alternatives := [.«停止提供产品或服务», .«保存期届满»] }] (sources := [13735])
    (needs := ["本节删除障碍"])

-- 撤回 · 撤回同意，排除法定保存期未满或技术删除困难时，平台应主动删除个人信息
def paragraph_13840 : Clause :=
  clause 13840 "附录3@13840" "179ee3018ebc6371" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«撤回同意»],
        excluded := [.«法定保存期未满», .«技术删除困难»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«撤回同意»] }] (sources := [13735])
    (needs := ["本节删除障碍"])

-- 违规 · 违法或违约处理个人信息，排除法定保存期未满或技术删除困难时，平台应主动删除个人信息
def paragraph_13851 : Clause :=
  clause 13851 "附录4@13851" "b8a7a49528990c6b" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«违法或违约处理个人信息»],
        excluded := [.«法定保存期未满», .«技术删除困难»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«违法或违约处理个人信息»] }] (sources := [13735])
    (needs := ["本节删除障碍"])

-- 法定 · 其他法定应删情形，排除法定保存期未满或技术删除困难时，平台应主动删除个人信息
def paragraph_13880 : Clause :=
  clause 13880 "附录5@13880" "624a9df7d5967c76" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«其他法定应删情形»],
        excluded := [.«法定保存期未满», .«技术删除困难»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«其他法定应删情形»] }] (sources := [13735])
    (needs := ["本节删除障碍"])

-- 转告 · 决定响应删除请求，排除法律法规另有规定或接收方独立获得授权时，平台尽力同时通知接收方并要求及时删除
def paragraph_13898 : Clause :=
  clause 13898 "附录5@13898" "361e95f573d83456" [
    express .provider .effort .user [.«同时通知接收方并要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法律法规另有规定», .«接收方独立获得授权»] }]

-- 限制 · 法定保存期未满或技术删除困难时，平台不得存储及必要安全措施以外处理
def paragraph_13975 : Clause :=
  clause 13975 "附录5@13975" "8e074250c66996e2" [
    express .provider .ban .user [.«存储及必要安全措施以外处理»] { alternatives := [.«法定保存期未满», .«技术删除困难»] }]

-- 撤权 · 以下路径撤回或改变授权范围
def paragraph_14051 : Clause :=
  clause 14051 "@14051" "51e7834a723f8a87" [] (reason := "以下路径撤回或改变授权范围")

-- 组织 · 组织可工作台开关基础第三方自建应用
def paragraph_14090 : Clause :=
  clause 14090 "附录1@14090" "a5b9cc16b57e66cc" [
    express .organization .permission .provider [.«工作台开关基础第三方自建应用»]] (sources := [14051])

-- 个人 · 用户可登录手机端设置系统及应用权限授予或撤回授权
def paragraph_14168 : Clause :=
  clause 14168 "附录2@14168" "67500a2da58b016e" [
    express .user .permission .provider [.«登录手机端设置系统及应用权限授予或撤回授权»]] (sources := [14051])

-- 限制 · 无法直接设置授权时，用户可联系客服取得解释
def paragraph_14220 : Clause :=
  clause 14220 "附录2@14220" "9d5dab5b4fa64145" [
    express .user .permission .provider [.«联系客服取得解释»] { required := [.«无法直接设置授权»] },
    express .provider .possibility .user [.«无法响应改变授权范围请求»]
      { alternatives := [.«基本功能所必需», .«履行法定义务所必需»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«撤回授权»] },
    express .parties .effect .provider [.«不影响此前授权处理»] { required := [.«撤回授权»] }]

-- 注销 · 以下按组织与个人区分
def paragraph_14378 : Clause :=
  clause 14378 "@14378" "d729a5533a579a9a" [] (reason := "以下按组织与个人区分")

-- 解散 · 组织可手机工作台或网页后台依提示解散企业
def paragraph_14397 : Clause :=
  clause 14397 "附录1@14397" "c4c3b0dab5b3a42f" [
    express .organization .permission .provider [.«手机工作台或网页后台依提示解散企业»]] (sources := [14378])

-- 个人 · 用户可在手机端安全中心注销钉钉账号
def paragraph_14493 : Clause :=
  clause 14493 "附录2@14493" "c5d5389a83663335" [
    express .user .permission .provider [.«在手机端安全中心注销钉钉账号»]] (sources := [14378])

-- 终止 · 手机限制按承接第2项或涵盖整节两读，网页解散与账号注销另核
def paragraph_14543 : Clause :=
  clause 14543 "附录2@14543" "6a40bfde433fb76a" [
    express .provider .effect .user [.«仅支持手机发起注销»] (reading := .mobileAll),
    express .provider .effect .user [.«仅支持手机发起注销»]
      { required := [.«个人用户»] } (reading := .mobilePersonal),
    express .provider .duty .user [.«停止服务并依法删除或匿名化个人信息»]
      { required := [.«主动注销账号»] }] (sources := [14378])

-- 自动 · 平台可能仅自动化作出决定
def paragraph_14627 : Clause :=
  clause 14627 "@14627" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅自动化作出决定»],
    express .user .permission .provider [.«联系客服»] { required := [.«纯自动决定影响合法权益»] }]

-- 答复 · 用户可联系客服或向保护负责人邮箱投诉
def paragraph_14700 : Clause :=
  clause 14700 "@14700" "1e85e078789ff025" [
    express .user .permission .provider [.«联系客服或向保护负责人邮箱投诉»],
    express .provider .duty .user [.«十五天内答复»] { required := [.«经指定渠道提出上述请求»] }]

-- 核验 · 收到上述权利请求时，平台应先验证身份再处理
def paragraph_14791 : Clause :=
  clause 14791 "@14791" "a969be7aae20b264" [
    express .provider .duty .user [.«先验证身份再处理»] { required := [.«收到上述权利请求»] }]

-- 限制 · 合理转移请求，排除多次重复超限时，平台对应的效果为转移原则不收费
def paragraph_14866 : Clause :=
  clause 14866 "@14866" "2b9aac9009d3457b" [
    express .provider .effect .user [.«转移原则不收费»]
      { required := [.«合理转移请求»],
        excluded := [.«多次重复超限»] },
    express .provider .power .user [.«酌情收费»] { required := [.«多次重复超限»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«非本人直接相关信息», .«无合理理由重复申请», .«需过多技术手段», .«危及他人合法权益», .«不切实际»] }]

-- 义务 · 与履行法定义务相关时，平台对应的效果为无法响应请求
def paragraph_15026 : Clause :=
  clause 15026 "附录(七)(1)" "397921c41f9ca573" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«与履行法定义务相关»] }] (sources := [14866])

-- 国安 · 直接涉及国家国防安全时，平台对应的效果为无法响应请求
def paragraph_15047 : Clause :=
  clause 15047 "附录(七)(2)" "d58cf001df7f8fc1" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及国家国防安全»] }] (sources := [14866])

-- 公益 · 直接涉及公共安全公共卫生重大公益时，平台对应的效果为无法响应请求
def paragraph_15066 : Clause :=
  clause 15066 "附录(七)(3)" "713bddf31d259c77" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及公共安全公共卫生重大公益»] }] (sources := [14866])

-- 刑事 · 直接涉及刑事侦查起诉审判执行时，平台对应的效果为无法响应请求
def paragraph_15092 : Clause :=
  clause 15092 "附录(七)(4)" "34fe47f74db88e5e" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及刑事侦查起诉审判执行»] }] (sources := [14866])

-- 恶意 · 充分证据证明恶意或权利滥用时，平台对应的效果为无法响应请求
def paragraph_15118 : Clause :=
  clause 15118 "附录(七)(5)" "61c3f0cd3b26dd6a" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«充分证据证明恶意或权利滥用»] }] (sources := [14866])

-- 紧急 · 维护重大生命财产等权益且很难获得本人同意时，平台对应的效果为无法响应请求
def paragraph_15142 : Clause :=
  clause 15142 "附录(七)(6)" "cbdc5f0cfdf66a41" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«维护重大生命财产等权益», .«很难获得本人同意»] }] (sources := [14866])

-- 他人 · 响应将严重损害个人或组织合法权益时，平台对应的效果为无法响应请求
def paragraph_15180 : Clause :=
  clause 15180 "附录(七)(7)" "3c56ca3a24a35137" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«响应将严重损害个人或组织合法权益»] }] (sources := [14866])

-- 秘密 · 涉及商业秘密时，平台对应的效果为无法响应请求
def paragraph_15214 : Clause :=
  clause 15214 "附录(七)(8)" "c34ce6d4c70f68d2" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉及商业秘密»] }] (sources := [14866])

-- 保存 · 排除强制留存时，平台应留存仅限目的所需
def paragraph_15242 : Clause :=
  clause 15242 "@15242" "9e3a5cee43abddb0" [
    express .provider .duty .user [.«留存仅限目的所需»] { excluded := [.«强制留存»] },
    express .provider .effect .user [.«列举交易完成起至少三年»] { required := [.«商品服务及交易信息适用所举电商留存»] }]

-- 标准 · 以下为判断期限的考量
def paragraph_15325 : Clause :=
  clause 15325 "@15325" "0bce36fb13bfe39c" [] (reason := "以下为判断期限的考量")

-- 交易 · 平台对应的效果为考虑交易与应对查询投诉所需记录
def paragraph_15348 : Clause :=
  clause 15348 "附录1@15348" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考虑交易与应对查询投诉所需记录»]] (sources := [15325])

-- 质量 · 平台对应的效果为考虑服务安全质量
def paragraph_15388 : Clause :=
  clause 15388 "附录2@15388" "6370028cb3a49df8" [
    express .provider .effect .user [.«考虑服务安全质量»]] (sources := [15325])

-- 同意 · 平台对应的效果为考虑是否同意更长留存
def paragraph_15408 : Clause :=
  clause 15408 "附录3@15408" "865f6ffecfcdb6ca" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [15325])

-- 时效 · 平台对应的效果为考虑诉讼时效需要
def paragraph_15424 : Clause :=
  clause 15424 "附录4@15424" "f29da7f315c126dc" [
    express .provider .effect .user [.«考虑诉讼时效需要»]] (sources := [15325])

-- 其他 · 平台对应的效果为考虑特别约定或法规
def paragraph_15439 : Clause :=
  clause 15439 "附录5@15439" "2a73d599dd8138ca" [
    express .provider .effect .user [.«考虑特别约定或法规»]] (sources := [15325])

-- 超期 · 超出保留期限时，平台应依法删除或匿名化个人信息
def paragraph_15467 : Clause :=
  clause 15467 "附录5@15467" "1f6e1e1790adc440" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期限»] }]

-- 互通 · 平台对应的效果为境内产生收集原则境内存储、国际版由新加坡关联公司仅面向境外用户
def paragraph_15512 : Clause :=
  clause 15512 "@15512" "79bace50257de85b" [
    express .provider .effect .user [.«境内产生收集原则境内存储», .«国际版由新加坡关联公司仅面向境外用户»],
    express .user .permission .provider [.«与国际版用户跨境沟通协作»],
    express .otherUser .effect .user [.«可访问身份标识会话记录内容群信息成员列表»] { required := [.«与国际版用户跨境沟通协作»] },
    express .provider .effort .user [.«评估并尽最大努力提供足够同等保护»] { required := [.«与国际版用户跨境沟通协作»] }]

-- 其他 · 其他业务确需向境外传输时，平台应依规定告知接收方目的方式种类权利程序并事前落实法定出境条件
def paragraph_15880 : Clause :=
  clause 15880 "@15880" "d87d624308fa35e8" [
    express .provider .duty .user [.«依规定告知接收方目的方式种类权利程序并事前落实法定出境条件»]
      { required := [.«其他业务确需向境外传输»] },
    express .provider .duty .user [.«取得单独同意»] { required := [.«其他业务确需向境外传输», .«单独同意适用»] }]

-- 技术 · 平台对应的效果为已采取合理可行行业措施并列举安全认证
def paragraph_16128 : Clause :=
  clause 16128 "@16128" "fe108429033fdcf7" [
    express .provider .effect .user [.«已采取合理可行行业措施并列举安全认证»],
    express .provider .duty .user [.«提供加密及安全浏览部署访问控制»],
    express .provider .effort .user [.«仅授权人员可访问»]]

-- 管理 · 平台对应的效果为建立生命周期安全体系专职部门负责人和儿童专人、以培训考试加强员工认识
def paragraph_16469 : Clause :=
  clause 16469 "@16469" "390b77b81eeea289" [
    express .provider .effect .user [.«建立生命周期安全体系专职部门负责人和儿童专人», .«以培训考试加强员工认识»]]

-- 事件 · 设施被破坏导致非授权访问等损害权益时，平台应及时启动应急预案
def paragraph_16631 : Clause :=
  clause 16631 "@16631" "1ed35e69d56cb892" [
    express .provider .duty .user [.«及时启动应急预案»] { required := [.«设施被破坏导致非授权访问等损害权益»] },
    express .provider .duty .user [.«依规定告知基本影响处置建议和补救并通知利害关系人»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一通知»] },
    express .provider .duty .authority [.«按监管要求上报处置情况»] { required := [.«个人信息安全事件»] }]

-- 防护 · 用户被建议妥善保护个人信息仅必要时提供
def paragraph_16899 : Clause :=
  clause 16899 "@16899" "f413b66fc32d97a1" [
    express .user .advice .provider [.«妥善保护个人信息仅必要时提供»]]

-- 泄露 · 担心泄露时，用户被建议立即联系客服
def paragraph_16959 : Clause :=
  clause 16959 "@16959" "19e333376391b7ac" [
    express .user .advice .provider [.«立即联系客服»] { required := [.«担心泄露»] },
    express .user .permission .provider [.«自助管理安全设置冻解账号及投诉举报»]]

-- 改动 · 服务及流程变更时，平台可能更新政策告知变化
def paragraph_17085 : Clause :=
  clause 17085 "@17085" "642f8e8af31fa8ee" [
    express .provider .possibility .user [.«更新政策告知变化»] { required := [.«服务及流程变更»] },
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«明确同意»] }]

-- 提醒 · 重大变更时，平台应更显著通知
def paragraph_17185 : Clause :=
  clause 17185 "@17185" "5b006faf28ac9cc2" [
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 以下列举重大变更
def paragraph_17229 : Clause :=
  clause 17229 "@17229" "dd80d992391a6ee5" [] (reason := "以下列举重大变更")

-- 模式 · 业务模式重大变化时，平台对应的效果为属重大变更
def paragraph_17243 : Clause :=
  clause 17243 "附录1@17243" "f53ee8be64d9bac6" [
    express .provider .effect .user [.«属重大变更»] { required := [.«业务模式重大变化»] }] (sources := [17229])

-- 主体 · 业务调整并购等引起主体变更且新主体改变原目的方式时，平台对应的效果为属重大变更
def paragraph_17291 : Clause :=
  clause 17291 "附录2@17291" "08457f59c745aa72" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务调整并购等引起主体变更», .«新主体改变原目的方式»] }] (sources := [17229])

-- 对象 · 共享公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_17334 : Clause :=
  clause 17334 "附录3@17334" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«属重大变更»] { required := [.«共享公开主要对象变化»] }] (sources := [17229])

-- 权利 · 个人信息权利及行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_17358 : Clause :=
  clause 17358 "附录4@17358" "43ae61ca91521569" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利及行使方式重大变化»] }] (sources := [17229])

-- 渠道 · 负责人联系及投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_17382 : Clause :=
  clause 17382 "附录5@17382" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«负责人联系及投诉渠道变化»] }] (sources := [17229])

-- 评估 · 评估报告表明重大影响时，平台对应的效果为属重大变更
def paragraph_17412 : Clause :=
  clause 17412 "附录6" "464d079b69db2aa9" [
    express .provider .effect .user [.«属重大变更»] { required := [.«评估报告表明重大影响»] }] (sources := [17229])

-- 能力 · 数字办学沟通协同时，平台对应的效果为推定具有相应民事行为能力
def paragraph_17454 : Clause :=
  clause 17454 "@17454" "6aee5f9259904ad9" [
    express .provider .effect .user [.«推定具有相应民事行为能力»] { required := [.«数字办学沟通协同»] },
    express .minor .duty .provider [.«监护指导下阅读并获同意后使用或提供信息»] { required := [.«未成年人»] }]

-- 儿童 · 不满十四周岁时，相关主体应使用前阅读未成年人模式和儿童保护文件确保同意指导
def paragraph_17557 : Clause :=
  clause 17557 "@17557" "f82ea4b2139db652" [
    express .group .duty .provider [.«使用前阅读未成年人模式和儿童保护文件确保同意指导»]
      { required := [.«不满十四周岁»] }]
    (needs := ["钉钉未成年人保护模式使用须知", "钉钉儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注儿童是否经同意使用
def paragraph_17665 : Clause :=
  clause 17665 "@17665" "31b1cdb211a40e82" [
    express .guardian .advice .provider [.«关注儿童是否经同意使用»],
    express .guardian .permission .provider [.«联系保护负责人»] { required := [.«儿童信息有疑问»] }]

-- 联系 · 按下列渠道提出请求时，平台应十五天内回复请求
def paragraph_17781 : Clause :=
  clause 17781 "@17781" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内回复请求»] { required := [.«按下列渠道提出请求»] }]

-- 客服 · 用户可在线咨询政策问题
def paragraph_17812 : Clause :=
  clause 17812 "附录1@17812" "01f8bffc22dea11c" [
    express .user .permission .provider [.«在线咨询政策问题»]] (sources := [17781])

-- 邮件 · 用户可发邮件联系个人信息保护负责人
def paragraph_17860 : Clause :=
  clause 17860 "附录2@17860" "ccae6d6ef0d796bb" [
    express .user .permission .provider [.«发邮件联系个人信息保护负责人»],
    express .provider .possibility .user [.«不回复»]
      { required := [.«与政策或个人信息权利无关»] }] (sources := [17781])

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_17996 : Clause :=
  clause 17996 "附录2@17996" "66dfd4dc479640a5" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意回复»] }]

-- 组件 · 软件开发工具包的缩写
def paragraph_18066 : Clause :=
  clause 18066 "附录1@18066" "22d4a482b8a2b349" [] (reason := "软件开发工具包的缩写")

-- 钉钉 · 包含钉钉和宜搭网站及手机电脑软件
def paragraph_18082 : Clause :=
  clause 18082 "附录2@18082" "c92d6b0c75dec923" [] (reason := "包含钉钉和宜搭网站及手机电脑软件")

-- 提供方 · 平台对应的效果为服务提供者为钉钉科技及钉钉中国信息技术
def paragraph_18144 : Clause :=
  clause 18144 "附录3@18144" "b4b9d2d165fa2511" [
    express .provider .effect .user [.«服务提供者为钉钉科技及钉钉中国信息技术»]]

-- 个人 · 手机验证码注册或获准第三方登录，未加入组织或无组织身份个人或不以组织身份使用时，用户对应的效果为属钉钉个人用户
def paragraph_18207 : Clause :=
  clause 18207 "附录4@18207" "54df588a6a17633a" [
    express .user .effect .provider [.«属钉钉个人用户»]
      { required := [.«手机验证码注册或获准第三方登录»],
        alternatives := [.«未加入组织», .«无组织身份个人», .«不以组织身份使用»] }]

-- 组织 · 由管理员代组织开通管理供成员使用的办公应用
def paragraph_18291 : Clause :=
  clause 18291 "附录5@18291" "44ad37a9f304ecfd" [] (reason := "由管理员代组织开通管理供成员使用的办公应用")

-- 用户 · 组织对应的效果为创建组织管理成员及应用的法人或非法人组织与个人同属用户
def paragraph_18375 : Clause :=
  clause 18375 "附录6@18375" "e2eb8dad2865ba2d" [
    express .organization .effect .provider [.«创建组织管理成员及应用的法人或非法人组织与个人同属用户»]]

-- 管理员 · 管理员对应的效果为获组织授权指定具有系统权限代管服务
def paragraph_18510 : Clause :=
  clause 18510 "附录7" "f0caa03e83540ca3" [
    express .administrator .effect .provider [.«获组织授权指定具有系统权限代管服务»]]

-- 认证 · 通过组织认证时，组织对应的效果为属认证组织
def paragraph_18576 : Clause :=
  clause 18576 "附录8" "8d4540096fa8ee26" [
    express .organization .effect .provider [.«属认证组织»] { required := [.«通过组织认证»] }]

-- 儿童 · 不满十四周岁时，未成年人对应的效果为属儿童
def paragraph_18605 : Clause :=
  clause 18605 "附录9" "fdba85fc8dd24dd2" [
    express .minor .effect .provider [.«属儿童»] { required := [.«不满十四周岁»] }]

-- 日志 · 服务日志含交易售后发布等行为和网络访问环境时间
def paragraph_18624 : Clause :=
  clause 18624 "附录10" "932c10719fe56bc6" [] (reason := "服务日志含交易售后发布等行为和网络访问环境时间")

-- 信息 · 关联已识别或可识别自然人，排除已匿名化时，双方对应的效果为属个人信息
def paragraph_18709 : Clause :=
  clause 18709 "附录11" "6ee7b82c14827f9a" [
    express .parties .effect .provider [.«属个人信息»]
      { required := [.«关联已识别或可识别自然人»],
        excluded := [.«已匿名化»] }]

-- 处理者 · 个人域服务时，平台对应的效果为钉钉为个人信息处理者
def paragraph_18764 : Clause :=
  clause 18764 "附录12" "5d53c4fda0219c5e" [
    express .provider .effect .user [.«钉钉为个人信息处理者»] { required := [.«个人域服务»] },
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«组织控制数据»] },
    express .provider .effect .organization [.«依管理员指令配置受托处理»] { required := [.«组织控制数据»] }]

-- 匿名 · 双方对应的效果为匿名化须无法识别且不可复原
def paragraph_18934 : Clause :=
  clause 18934 "附录13" "0577e2be58caf154" [
    express .parties .effect .provider [.«匿名化须无法识别且不可复原»]]

-- 数据 · 双方对应的效果为组织及最终用户提交产生的控制数据范围依第三章第五节
def paragraph_18969 : Clause :=
  clause 18969 "附录14" "a10e07707c76a3fd" [
    express .parties .effect .provider [.«组织及最终用户提交产生的控制数据范围依第三章第五节»]] (needs := ["第三章第五节"])

-- 成员 · 加入钉钉认证组织，管理员邀请且本人同意或主动申请且管理员同意或成员邀请且管理员和本人同意时，用户对应的效果为属认证组织最终用户
def paragraph_19038 : Clause :=
  clause 19038 "附录15" "0dbf0c0a9e01ffba" [
    express .user .effect .provider [.«属认证组织最终用户»]
      { required := [.«加入钉钉认证组织»],
        alternatives := [.«管理员邀请且本人同意», .«主动申请且管理员同意», .«成员邀请且管理员和本人同意»] }]

-- 关联 · 双方对应的效果为按集团最新上市公司年报认定钉钉提供者的关联公司
def paragraph_19114 : Clause :=
  clause 19114 "附录16" "aed191e8adf82f5b" [
    express .parties .effect .provider [.«按集团最新上市公司年报认定钉钉提供者的关联公司»]] (needs := ["阿里巴巴集团最新年报"])

-- 支付 · 本文支付宝指支付宝中国网络技术有限公司，未合并主协议另列的支付主体
def paragraph_19191 : Clause :=
  clause 19191 "附录17" "5b55dac73a859302" [] (reason := "本文支付宝指支付宝中国网络技术有限公司，未合并主协议另列的支付主体")

def agreement : Agreement where
  version := "alibaba-dingtalk-basicprivacy-cn-4a7b6f4a23adfb37"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司。组织控制的数据按委托另辨"
  clauses := [
    paragraph_74, paragraph_288, paragraph_492, paragraph_529,
    paragraph_641, paragraph_731, paragraph_814, paragraph_875,
    paragraph_918, paragraph_1013, paragraph_1135, paragraph_1325,
    paragraph_1443, paragraph_1464, paragraph_1493, paragraph_1611,
    paragraph_1683, paragraph_1750, paragraph_2266, paragraph_2347,
    paragraph_2405, paragraph_2454, paragraph_2540, paragraph_2679,
    paragraph_2782, paragraph_2838, paragraph_3053, paragraph_3208,
    paragraph_3459, paragraph_3530, paragraph_3796, paragraph_3843,
    paragraph_3923, paragraph_4049, paragraph_4112, paragraph_4236,
    paragraph_4356, paragraph_4569, paragraph_4639, paragraph_4904,
    paragraph_5075, paragraph_5394, paragraph_5419, paragraph_5446,
    paragraph_5500, paragraph_5646, paragraph_5707, paragraph_5840,
    paragraph_6047, paragraph_6093, paragraph_6174, paragraph_6254,
    paragraph_6416, paragraph_6479, paragraph_6588, paragraph_6643,
    paragraph_6697, paragraph_6773, paragraph_6894, paragraph_6956,
    paragraph_6986, paragraph_7129, paragraph_7405, paragraph_7450,
    paragraph_7518, paragraph_7570, paragraph_7660, paragraph_7742,
    paragraph_8202, paragraph_8393, paragraph_8433, paragraph_8663,
    paragraph_8800, paragraph_8851, paragraph_9055, paragraph_9113,
    paragraph_9159, paragraph_9220, paragraph_9312, paragraph_9354,
    paragraph_9391, paragraph_9424, paragraph_9443, paragraph_9543,
    paragraph_9562, paragraph_9616, paragraph_9660, paragraph_9753,
    paragraph_9828, paragraph_10000, paragraph_10096, paragraph_10229,
    paragraph_10307, paragraph_10363, paragraph_10430, paragraph_10517,
    paragraph_10620, paragraph_10675, paragraph_10810, paragraph_10836,
    paragraph_10946, paragraph_10969, paragraph_11012, paragraph_11098,
    paragraph_11231, paragraph_11365, paragraph_11406, paragraph_11539,
    paragraph_11767, paragraph_11830, paragraph_12029, paragraph_12141,
    paragraph_12314, paragraph_12465, paragraph_12491, paragraph_12641,
    paragraph_12767, paragraph_12912, paragraph_13035, paragraph_13195,
    paragraph_13289, paragraph_13312, paragraph_13457, paragraph_13547,
    paragraph_13588, paragraph_13605, paragraph_13638, paragraph_13683,
    paragraph_13735, paragraph_13781, paragraph_13812, paragraph_13840,
    paragraph_13851, paragraph_13880, paragraph_13898, paragraph_13975,
    paragraph_14051, paragraph_14090, paragraph_14168, paragraph_14220,
    paragraph_14378, paragraph_14397, paragraph_14493, paragraph_14543,
    paragraph_14627, paragraph_14700, paragraph_14791, paragraph_14866,
    paragraph_15026, paragraph_15047, paragraph_15066, paragraph_15092,
    paragraph_15118, paragraph_15142, paragraph_15180, paragraph_15214,
    paragraph_15242, paragraph_15325, paragraph_15348, paragraph_15388,
    paragraph_15408, paragraph_15424, paragraph_15439, paragraph_15467,
    paragraph_15512, paragraph_15880, paragraph_16128, paragraph_16469,
    paragraph_16631, paragraph_16899, paragraph_16959, paragraph_17085,
    paragraph_17185, paragraph_17229, paragraph_17243, paragraph_17291,
    paragraph_17334, paragraph_17358, paragraph_17382, paragraph_17412,
    paragraph_17454, paragraph_17557, paragraph_17665, paragraph_17781,
    paragraph_17812, paragraph_17860, paragraph_17996, paragraph_18066,
    paragraph_18082, paragraph_18144, paragraph_18207, paragraph_18291,
    paragraph_18375, paragraph_18510, paragraph_18576, paragraph_18605,
    paragraph_18624, paragraph_18709, paragraph_18764, paragraph_18934,
    paragraph_18969, paragraph_19038, paragraph_19114, paragraph_19191]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
