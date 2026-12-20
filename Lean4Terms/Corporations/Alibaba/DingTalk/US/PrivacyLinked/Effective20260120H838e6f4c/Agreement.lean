import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c

open Lean4Terms.Agreements

-- 阅读 · 用户应使用前认真阅读尤其醒目标记并充分理解同意
def paragraph_146 : Clause :=
  clause 146 "@146" "0eee8f6a8a568743" [
    express .user .duty .provider [.«使用前认真阅读尤其醒目标记并充分理解同意»],
    express .user .permission .provider [.«通过文末方式联系»]] (needs := ["隐私权政策摘要"])

-- 同意 · 同意本政策时，用户对应的效果为已知悉基本功能及其必要信息并授权收用
def paragraph_859 : Clause :=
  clause 859 "@859" "e07db67686afa6e5" [
    express .user .effect .provider [.«已知悉基本功能及其必要信息并授权收用»] { required := [.«同意本政策»] },
    express .parties .effect .provider [.«不代表同意额外功能及非必要处理»] { required := [.«同意本政策»] },
    express .provider .duty .user [.«依实际使用单独征求同意»]
      { alternatives := [.«启用附加功能», .«处理非必要个人信息», .«处理敏感个人信息»] }]

-- 中文 · 语言版本不一致时，平台适用顺序为简体中文优先
def paragraph_1485 : Clause :=
  clause 1485 "@1485" "c02c9c0a53a3565f" [
    express .provider .priority .user [.«简体中文优先»]
      { required := [.«语言版本不一致»] }
      (takesPriority := ["本政策多语声明"])]
    (needs := ["本政策多语声明"])

-- 目录 · 内容导航说明
def paragraph_1672 : Clause :=
  clause 1672 "@1672" "7cf58db72a6d2570" [] (reason := "内容导航说明")

-- 范围 · 双方对应的效果为覆盖钉钉及宜搭网站软件智能硬件及新形态即时通信和办公
def paragraph_2040 : Clause :=
  clause 2040 "@2040" "b1b061db3eded549" [
    express .parties .effect .provider [.«覆盖钉钉及宜搭网站软件智能硬件及新形态即时通信和办公»]]

-- 外部 · 关联公司产品服务或第三方产品服务时，双方对应的效果为本政策不适用并另依提供方规则
def paragraph_2258 : Clause :=
  clause 2258 "@2258" "6a4f87a206081a60" [
    express .parties .effect .provider [.«本政策不适用并另依提供方规则»]
      { alternatives := [.«关联公司产品服务», .«第三方产品服务»] }]
    (needs := ["其他提供方规则"])

-- 基本 · 使用基本功能时，用户应授权收用必要信息
def paragraph_2572 : Clause :=
  clause 2572 "@2572" "80000cb057fd560e" [
    express .user .duty .provider [.«授权收用必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用»] { required := [.«拒绝必要授权»] }]

-- 场景 · 下列具体功能分别判断
def paragraph_2813 : Clause :=
  clause 2813 "@2813" "e88c7acd73853ce8" [] (reason := "下列具体功能分别判断")

-- 注册 · 创建钉钉账号时，用户应提交手机号密码
def paragraph_2955 : Clause :=
  clause 2955 "@2955" "e0f22f1291312fed" [
    express .user .duty .provider [.«提交手机号密码»] { required := [.«创建钉钉账号»] },
    express .user .effect .provider [.«不能使用钉钉服务»] { required := [.«注册时缺必要信息»] },
    express .user .noDuty .provider [.«注册提供手机号密码»] { required := [.«仅浏览官网介绍»] }]

-- 资料 · 用户可自愿完善姓名头像经历等
def paragraph_3366 : Clause :=
  clause 3366 "@3366" "98b2c72fe4c303e4" [
    express .user .permission .provider [.«自愿完善姓名头像经历等»],
    express .provider .effect .user [.«公开昵称头像性别地区»] { required := [.«设置相关信息»] },
    express .parties .effect .provider [.«不影响基本服务»] { required := [.«未提供可选资料»] }]

-- 第三方 · 用户单独同意时，平台可能提供账号信息供第三方注册登录
def paragraph_3807 : Clause :=
  clause 3807 "@3807" "7b52af649038c532" [
    express .provider .possibility .user [.«提供账号信息供第三方注册登录»] { required := [.«用户单独同意»] },
    express .provider .possibility .user [.«从第三方获取账号信息绑定»] { required := [.«用户单独同意»] },
    express .provider .duty .user [.«仅在单独同意的授权范围使用»]]

-- 核验 · 特定服务或功能时，平台对应的效果为为实名反欺诈安全合规收集验证
def paragraph_4515 : Clause :=
  clause 4515 "@4515" "b5d130a4e6a258a7" [
    express .provider .effect .user [.«为实名反欺诈安全合规收集验证»] { required := [.«特定服务或功能»] }]

-- 找回 · 使用找回钉钉账号功能时，平台对应的效果为收集真实姓名证件号码找回账号
def paragraph_4818 : Clause :=
  clause 4818 "@4818" "a5c3be4383401b19" [
    express .provider .effect .user [.«收集真实姓名证件号码找回账号»]
      { required := [.«使用找回钉钉账号功能»] }] (sources := [4515])

-- 实名 · 申请服务商开发者认证管理员等特定角色或使用直播借钱招聘认证登录等指定服务或便捷找回不可用且人工申诉或其他依法需核验时，用户应按页面提示完成实名实人认证
def paragraph_5080 : Clause :=
  clause 5080 "@5080" "83e5fb0fdf2ae836" [
    express .user .duty .provider [.«按页面提示完成实名实人认证»]
      { alternatives := [.«申请服务商开发者认证管理员等特定角色», .«使用直播借钱招聘认证登录等指定服务», .«便捷找回不可用且人工申诉», .«其他依法需核验»] }] (sources := [4515])

-- 核实 · 实名实人认证时，用户应提供真实证件或面部等信息授权权威机构核验或从支付宝取得必要信息
def paragraph_6303 : Clause :=
  clause 6303 "@6303" "864b05cfaedb5017" [
    express .user .duty .provider [.«提供真实证件或面部等信息授权权威机构核验或从支付宝取得必要信息»] { required := [.«实名实人认证»] },
    express .provider .duty .user [.«依法记录保存认证资料及结果»] { required := [.«实名实人认证»] },
    express .provider .ban .user [.«用于认证及法定用途以外目的»] { excluded := [.«明示授权»] }] (sources := [5080])

-- 光线 · 面部认证时，平台对应的效果为采光线传感器数据
def paragraph_7275 : Clause :=
  clause 7275 "@7275" "c568128912c322cd" [
    express .provider .effect .user [.«采光线传感器数据»] { required := [.«面部认证»] }] (sources := [5080])

-- 取消 · 用户可安全中心取消实名认证撤回授权
def paragraph_7462 : Clause :=
  clause 7462 "@7462" "39521fb21230ea33" [
    express .user .permission .provider [.«安全中心取消实名认证撤回授权»]] (sources := [5080])

-- 消息 · 使用消息收发时，平台对应的效果为记录聊天内容操作日志并同步全部登录设备
def paragraph_7777 : Clause :=
  clause 7777 "@7777" "c3331dbc60279b57" [
    express .provider .effect .user [.«记录聊天内容操作日志并同步全部登录设备»] { required := [.«使用消息收发»] }]

-- 附件 · 发送照片或发送文件时，用户应授权读取媒体影音
def paragraph_8044 : Clause :=
  clause 8044 "@8044" "b48401ba2ee55b06" [
    express .user .duty .provider [.«授权读取媒体影音»] { alternatives := [.«发送照片», .«发送文件»] },
    express .user .duty .provider [.«授权存储权限»] { required := [.«发送文件»] }]

-- 拍摄 · 发送语音消息或发送即拍图片或视频时，用户应授权麦克风或摄像头
def paragraph_8282 : Clause :=
  clause 8282 "@8282" "2bc0e175f973c4d1" [
    express .user .duty .provider [.«授权麦克风或摄像头»] { alternatives := [.«发送语音消息», .«发送即拍图片或视频»] }]

-- 位置 · 聊天共享位置时，平台对应的效果为获取位置并向对方发送展示
def paragraph_8444 : Clause :=
  clause 8444 "@8444" "b178e9f27a6018f4" [
    express .provider .effect .user [.«获取位置并向对方发送展示»] { required := [.«聊天共享位置»] },
    express .provider .possibility .user [.«获取加速度方向压力旋转矢量辅助判断位置»] { required := [.«聊天共享位置»] }]

-- 强提醒 · 他人发送DING时，平台可能向注册手机登录设备发信息或拨电话
def paragraph_8728 : Clause :=
  clause 8728 "@8728" "6f5abc2a8048ba89" [
    express .provider .possibility .user [.«向注册手机登录设备发信息或拨电话»] { required := [.«他人发送DING»] },
    express .user .permission .provider [.«授权写入通讯录避免漏接»],
    express .parties .effect .provider [.«不能存电话不影响原服务»] { required := [.«拒绝写入»] }]

-- 音视频 · 音视频通信时，用户应授权摄像头或麦克风
def paragraph_9305 : Clause :=
  clause 9305 "@9305" "998d6647686f60ab" [
    express .user .duty .provider [.«授权摄像头或麦克风»] { required := [.«音视频通信»] },
    express .user .effect .provider [.«无法使用本功能»] { required := [.«拒绝必要音视频授权»] },
    express .provider .possibility .user [.«记录语音通话状态非内容用于传输交互»] { required := [.«语音通话»] }]

-- 信号 · 无线连接不稳时，平台可能获取无线网络名及信号强度供音视频优化
def paragraph_9723 : Clause :=
  clause 9723 "@9723" "16c5dcccf6d75a1d" [
    express .provider .possibility .user [.«获取无线网络名及信号强度供音视频优化»] { required := [.«无线连接不稳»] }]

-- 美颜 · 会议直播美颜时，平台应仅本地离线处理面部特征
def paragraph_9872 : Clause :=
  clause 9872 "@9872" "bdd68ad9c9f8618c" [
    express .provider .duty .user [.«仅本地离线处理面部特征»] { required := [.«会议直播美颜»] },
    express .provider .ban .user [.«上传后台存储或与第三方共享面部特征»] { required := [.«会议直播美颜»] }]

-- 背景 · 使用虚拟背景时，用户应授权摄像头
def paragraph_10234 : Clause :=
  clause 10234 "@10234" "a646c9ab8c7fea3d" [
    express .user .duty .provider [.«授权摄像头»] { required := [.«使用虚拟背景»] },
    express .provider .duty .user [.«仅本地离线处理面部特征»] { required := [.«使用虚拟背景»] },
    express .provider .ban .user [.«上传后台存储或与第三方共享面部特征»] { required := [.«使用虚拟背景»] }]

-- 录制 · 主持人或联席主持人时，用户可发起会议录制
def paragraph_10634 : Clause :=
  clause 10634 "@10634" "fbe5741cb2d58c3f" [
    express .user .permission .provider [.«发起会议录制»] { alternatives := [.«主持人», .«联席主持人»] },
    express .provider .effect .user [.«存至用户设备»] { required := [.«本地录制»] },
    express .provider .effect .user [.«保存至云服务器»] { required := [.«云录制»] },
    express .user .effect .provider [.«会议发起人拥有录制文件»] { required := [.«会议发起人»] },
    express .user .permission .provider [.«共享录制文件给参会人或相关人»] { required := [.«会议发起人»] },
    express .user .duty .provider [.«了解录制责任含是否需事先同意»] { required := [.«会议发起人»] },
    express .provider .disclaimer .user [.«录制行为及内容责任»],
    express .user .effect .provider [.«收到录制提醒»] { required := [.«被录制参会人»] },
    express .user .advice .provider [.«告知主持人并拒绝录制或退会»] { required := [.«被录制参会人», .«不同意录制»] }]

-- 听记 · 主持人时，用户有权设置是否允许成员开启听记
def paragraph_11488 : Clause :=
  clause 11488 "@11488" "1dc46c077948e6a0" [
    express .user .power .provider [.«设置是否允许成员开启听记»] { required := [.«主持人»] },
    express .provider .effect .user [.«结合音频主题昵称等生成优化内容»] { required := [.«开启会议听记»] },
    express .user .effect .provider [.«收到听记开启提醒»] { required := [.«参会人», .«开启会议听记»] },
    express .user .advice .provider [.«告知主持人并拒绝转写或退出»] { required := [.«参会人», .«不同意转写»] },
    express .provider .effect .user [.«保存听记»] { required := [.«转写成功»] },
    express .user .effect .provider [.«会议发起人拥有听记文件»] { required := [.«会议发起人», .«转写成功»] }]

-- 听记 · 用户可导入录音或连接授权外设使用听记
def paragraph_12114 : Clause :=
  clause 12114 "@12114" "55c09b51374be61e" [
    express .user .permission .provider [.«导入录音或连接授权外设使用听记»],
    express .provider .effect .user [.«算法处理音视频按具体指令返回结果»]
      { alternatives := [.«使用听记», .«使用会议总结字幕转写翻译等»] },
    express .provider .ban .user [.«用会议内容训练模型»] { excluded := [.«用户单独同意训练»] },
    express .provider .duty .user [.«依听记反馈规则处理保护»] { required := [.«主动反馈听记结果不准»] },
    express .provider .effect .user [.«申请定位以区分地点»]
      { required := [.«使用钉钉A1录音»] }]
    (needs := ["听记反馈处理规则@ADFR"])

-- 声纹 · 主动开启声纹时，平台应按声纹规则处理保护
def paragraph_13188 : Clause :=
  clause 13188 "@13188" "c3e8af73e4fef2c0" [
    express .provider .duty .user [.«按声纹规则处理保护»]
      { required := [.«主动开启声纹»] }]
    (needs := ["英文版所链声纹处理规则@ADVR"])

-- 纪要 · 主动开启语音通话纪要时，平台对应的效果为只记录文字不含音频声纹
def paragraph_13405 : Clause :=
  clause 13405 "@13405" "adb517599371383f" [
    express .provider .effect .user [.«只记录文字不含音频声纹»] { required := [.«主动开启语音通话纪要»] },
    express .user .effect .provider [.«拥有纪要文件»] { required := [.«主动开启语音通话纪要»] },
    express .user .duty .otherUser [.«事先取得通话对方同意»] { required := [.«主动开启语音通话纪要»] },
    express .user .liability .provider [.«自担相关法律责任»] { required := [.«主动开启语音通话纪要»] }]

-- 跟踪 · F2设备参与视频会议时，平台应仅本地离线处理声音位置面部动作追踪发言人
def paragraph_13698 : Clause :=
  clause 13698 "@13698" "bb053591850bef4e" [
    express .provider .duty .user [.«仅本地离线处理声音位置面部动作追踪发言人»] { required := [.«F2设备参与视频会议»] },
    express .provider .ban .user [.«上传后台存储或向第三方共享声位及面部动作»] { required := [.«F2设备参与视频会议»] }]

-- 传感器 · 音视频会议时，平台对应的效果为获取磁场距离加速度光线实现自动息屏及旋转
def paragraph_14188 : Clause :=
  clause 14188 "@14188" "f679df134a5b9fdb" [
    express .provider .effect .user [.«获取磁场距离加速度光线实现自动息屏及旋转»] { required := [.«音视频会议»] }]

-- 时区 · 即时通信对方时区不同时，平台对应的效果为收集设备时区向对方显示当地时间
def paragraph_14418 : Clause :=
  clause 14418 "附录(2)(3)" "dfd737e8048eb96b" [
    express .provider .effect .user [.«收集设备时区向对方显示当地时间»] { required := [.«即时通信对方时区不同»] },
    express .user .permission .provider [.«在展示权限关闭时区展示»]]

-- 处理 · 使用语音输入转写翻译扫码提取文字等时，平台对应的效果为收集输入或所选内容实时处理反馈
def paragraph_14865 : Clause :=
  clause 14865 "附录(2)(4)" "82672e454c1ddecc" [
    express .provider .effect .user [.«收集输入或所选内容实时处理反馈»] { required := [.«使用语音输入转写翻译扫码提取文字等»] },
    express .provider .ban .user [.«用于其他目的»] { required := [.«使用语音输入转写翻译扫码提取文字等»] }]

-- 通讯录 · 用户可多途径添加好友
def paragraph_15325 : Clause :=
  clause 15325 "@15325" "cb93d5a7c0a12b05" [
    express .user .permission .provider [.«多途径添加好友»],
    express .user .duty .provider [.«授权访问收集手机通讯录»] { required := [.«需推荐已注册联系人»] },
    express .provider .duty .user [.«最低频率获取且姓名仅客户端本地处理展示»] { required := [.«授权通讯录»] },
    express .provider .ban .user [.«姓名回传服务器或存储»] { required := [.«通讯录本地展示»] },
    express .provider .possibility .user [.«依好友组织互动关系推荐»]]

-- 工具 · 平台对应的效果为提供协作文档笔记项目日历考勤低代码等
def paragraph_16157 : Clause :=
  clause 16157 "@16157" "811c444fc4376f16" [
    express .provider .effect .user [.«提供协作文档笔记项目日历考勤低代码等»]]

-- 文档 · 用户可在线协同编辑文档笔记
def paragraph_16412 : Clause :=
  clause 16412 "@16412" "a5397381633fe8a7" [
    express .user .permission .provider [.«在线协同编辑文档笔记»],
    express .provider .effect .user [.«显示昵称头像痕迹及历史版本»] { required := [.«协同编辑»] }]

-- 项目 · 用移动GPS编辑表格地理位置字段时，用户应授权定位
def paragraph_16763 : Clause :=
  clause 16763 "@16763" "12d0d9a76b714549" [
    express .user .duty .provider [.«授权定位»] { required := [.«用移动GPS编辑表格地理位置字段»] },
    express .user .permission .provider [.«在线项目管理»],
    express .provider .effect .user [.«收集任务成员权限配置及日志等»] { required := [.«项目管理»] }]

-- 日历 · 用户可添加日程提醒收发邀请订阅日程、授权看系统日历
def paragraph_17377 : Clause :=
  clause 17377 "@17377" "9c205b784ccc454f" [
    express .user .permission .provider [.«添加日程提醒收发邀请订阅日程», .«授权看系统日历»],
    express .parties .effect .provider [.«无法查看系统日历不影响其他日历功能»] { required := [.«拒绝日历授权»] },
    express .provider .effect .user [.«自启动并发系统通知»] { required := [.«日程即将开始»] }]

-- 考勤 · 相关主体可打卡签到考勤
def paragraph_18043 : Clause :=
  clause 18043 "@18043" "729212405e7d3e10" [
    express .group .permission .provider [.«打卡签到考勤»],
    express .user .duty .provider [.«提供照片提取特征»] { required := [.«组织选人脸打卡»] },
    express .provider .effect .user [.«收定位或无线接入点传感器基站辅助位置判断»] { required := [.«组织选地理位置打卡»] },
    express .provider .effect .user [.«收蓝牙信息»] { required := [.«组织选蓝牙打卡»] },
    express .provider .effect .user [.«采无线信息及位置在客户端本地比对范围»]
      { required := [.«开启极速打卡», .«特定时段»],
        alternatives := [.«从后台打开», .«使用中网络切换»] }]

-- 防作弊 · 防考勤作弊的设备端识别
def paragraph_19116 : Clause :=
  clause 19116 "@19116" "c3ca104d67a6e63a" [] (reason := "防考勤作弊的设备端识别")

-- 安装 · 防考勤作弊时，平台对应的效果为端上识别是否装作弊软件仅回传作弊软件名
def paragraph_19220 : Clause :=
  clause 19220 "附录3(1)" "c57a58c76f2748c3" [
    express .provider .effect .user [.«端上识别是否装作弊软件仅回传作弊软件名»]
      { required := [.«防考勤作弊»] }] (sources := [19116])

-- 启动 · 防考勤作弊时，平台对应的效果为端上识别是否自动启动仅回传启动的第三方软件名
def paragraph_19342 : Clause :=
  clause 19342 "附录3(2)" "65e891f2951fe072" [
    express .provider .effect .user [.«端上识别是否自动启动仅回传启动的第三方软件名»]
      { required := [.«防考勤作弊»] }] (sources := [19116])

-- 事件 · 防考勤作弊时，平台对应的效果为识别开发者选项开启
def paragraph_19569 : Clause :=
  clause 19569 "附录3(3)" "f5884d4564ec4862" [
    express .provider .effect .user [.«识别开发者选项开启»] { required := [.«防考勤作弊»] },
    express .provider .effect .user [.«采集系统交互事件判断自动化»] { required := [.«点击打卡»] },
    express .provider .ban .user [.«向管理员或第三方提供前述设备数据»] { required := [.«防考勤作弊»] },
    express .user .permission .provider [.«查看是否疑似作弊»] { required := [.«本人打卡»] },
    express .administrator .permission .user [.«查看是否疑似作弊»] { required := [.«属组织管理员»] },
    express .external .ban .provider [.«查看是否疑似作弊»]
      { required := [.«第三人非管理员»] }] (sources := [19116])

-- 低代码 · 用户可可视化编辑配置并发布低代码业务应用
def paragraph_20048 : Clause :=
  clause 20048 "@20048" "ba4294cc18f28544" [
    express .user .permission .provider [.«可视化编辑配置并发布低代码业务应用»]]

-- 组织 · 以企业组织用户身份用上述办公功能时，组织对应的效果为所述操作创建提交上传发布等数据均为组织控制数据
def paragraph_20269 : Clause :=
  clause 20269 "@20269" "e9c023d55294eb02" [
    express .organization .effect .user [.«所述操作创建提交上传发布等数据均为组织控制数据»]
      { required := [.«以企业组织用户身份用上述办公功能»] },
    express .provider .ban .organization [.«脱离委托处理»]
      { required := [.«以企业组织用户身份用上述办公功能»] }]
    (needs := ["第六项客户委托处理"])

-- 消息 · 平台可能电话短信邮件推送工作通知弹窗等发服务与商业信息
def paragraph_20779 : Clause :=
  clause 20779 "@20779" "8d91efff0023c3fb" [
    express .provider .possibility .user [.«电话短信邮件推送工作通知弹窗等发服务与商业信息»],
    express .user .permission .provider [.«短信退订或联系客服退订», .«跳过关闭弹窗或设置关闭消息»]]

-- 推送 · 平台对应的效果为启用自启动保障推送
def paragraph_21505 : Clause :=
  clause 21505 "@21505" "a4d7f9b59408e01b" [
    express .provider .effect .user [.«启用自启动保障推送»]]

-- 公开 · 用户可通过服务窗视频号公告直播等公开发布、将文档或听记设为互联网公开
def paragraph_21673 : Clause :=
  clause 21673 "@21673" "ca8068d63ce096ad" [
    express .user .permission .provider [.«通过服务窗视频号公告直播等公开发布», .«将文档或听记设为互联网公开»],
    express .provider .possibility .user [.«展示所关注对象内容»] { required := [.«关注用户或公众账号»] },
    express .provider .possibility .user [.«收集所发布评论点赞转发推荐信息并向好友展示»] { required := [.«进行相应操作»] }]

-- 发布 · 平台可能依账号类型及日志判断发布权限
def paragraph_22238 : Clause :=
  clause 22238 "@22238" "279e6f2c28264109" [
    express .provider .possibility .user [.«依账号类型及日志判断发布权限»],
    express .provider .possibility .user [.«依法显示最近网络地址属地»] { required := [.«视频号服务窗等发布»] },
    express .anyone .possibility .provider [.«查看文档»] { required := [.«文档设互联网公开»] },
    express .provider .possibility .user [.«向其他用户展示推荐»] { required := [.«文档设互联网公开»] }]

-- 他人 · 发布含他人个人信息内容时，用户应发布前征得同意
def paragraph_22880 : Clause :=
  clause 22880 "@22880" "17bd2e6c0b30fb71" [
    express .user .duty .otherUser [.«发布前征得同意»] { required := [.«发布含他人个人信息内容»] }]

-- 收藏 · 用户可收藏关注或分享
def paragraph_23133 : Clause :=
  clause 23133 "@23133" "23e870805b9c5517" [
    express .user .permission .provider [.«收藏关注或分享»],
    express .provider .possibility .user [.«收集收藏关注分享历史等日志»] { required := [.«使用相关功能»] }]

-- 摇动 · 用户可摇动进入最近使用
def paragraph_23481 : Clause :=
  clause 23481 "@23481" "becdb69ebba5e817" [
    express .user .permission .provider [.«摇动进入最近使用»],
    express .provider .effect .user [.«收集加速度»] { required := [.«摇一摇»] }]

-- 广告 · 平台可能应用内展示广告
def paragraph_23665 : Clause :=
  clause 23665 "@23665" "7cc4e3ae55f2835b" [
    express .provider .possibility .user [.«应用内展示广告»],
    express .provider .effect .user [.«收集陀螺仪信息用于设备状态判断»] { required := [.«展示广告»] }]

-- 跳转 · 主动选择跳转第三方应用时，平台可能查询目标应用安装信息
def paragraph_23860 : Clause :=
  clause 23860 "@23860" "04bea63e6cd89317" [
    express .provider .possibility .user [.«查询目标应用安装信息»] { required := [.«主动选择跳转第三方应用»] }]

-- 运动 · 使用运动计步时，用户应授权运动健康及计步器信息
def paragraph_24089 : Clause :=
  clause 24089 "@24089" "cdc61297e5b2d8de" [
    express .user .duty .provider [.«授权运动健康及计步器信息»] { required := [.«使用运动计步»] },
    express .provider .effect .user [.«从第三方应用取步数»] { required := [.«选择同步», .«主动授权»] }]

-- 匹配 · 平台可能收用设备标识参数应用系统日志基础及组织信息预测偏好匹配服务
def paragraph_24596 : Clause :=
  clause 24596 "@24596" "8123763115b8209a" [
    express .provider .possibility .user [.«收用设备标识参数应用系统日志基础及组织信息预测偏好匹配服务»]]

-- 个性 · 用户可关闭个性化内容推送
def paragraph_25414 : Clause :=
  clause 25414 "@25414" "177b5c610c50dd2e" [
    express .user .permission .provider [.«关闭个性化内容推送»]]

-- 广告 · 用户可管理程序化广告
def paragraph_25614 : Clause :=
  clause 25614 "@25614" "1a7c0a23a926bd7f" [
    express .user .permission .provider [.«管理程序化广告»]]

-- 核验 · 联系客服时，用户应提供必要个人信息核验身份
def paragraph_25888 : Clause :=
  clause 25888 "@25888" "8b69a947485e193c" [
    express .user .duty .provider [.«提供必要个人信息核验身份»] { required := [.«联系客服»] }]

-- 保存 · 客服处理时，平台对应的效果为保存工单沟通证明联系方式等
def paragraph_26106 : Clause :=
  clause 26106 "@26106" "0814fc6f99965ec6" [
    express .provider .effect .user [.«保存工单沟通证明联系方式等»] { required := [.«客服处理»] }]

-- 质量 · 平台可能为提供改进服务的合理需要使用客服信息问卷答复等
def paragraph_26466 : Clause :=
  clause 26466 "@26466" "91ecf224262713d0" [
    express .provider .possibility .user [.«为提供改进服务的合理需要使用客服信息问卷答复等»]]

-- 安全 · 平台对应的效果为为反欺诈与安全收设备标识参数应用系统网络传感运营商广播组件等信息
def paragraph_26798 : Clause :=
  clause 26798 "@26798" "6666a4f2a1275d23" [
    express .provider .effect .user [.«为反欺诈与安全收设备标识参数应用系统网络传感运营商广播组件等信息»],
    express .provider .possibility .user [.«结合前述信息及账号日志与关联合作方合法提供信息评估安全核验识别违规防范事件并依法处置»]]

-- 权限 · 平台可能通过系统权限收用个人信息
def paragraph_28485 : Clause :=
  clause 28485 "@28485" "c353edbac04392d6" [
    express .provider .possibility .user [.«通过系统权限收用个人信息»],
    express .user .permission .provider [.«在设备或应用设置查看管理开关权限»],
    express .user .effect .provider [.«视为取消该权限授权»] { required := [.«关闭系统权限»] },
    express .provider .ban .user [.«基于该权限继续收用»] { required := [.«关闭系统权限»] },
    express .parties .effect .provider [.«对应服务不能继续且不影响先前授权收用»] { required := [.«关闭系统权限»] }]

-- 说明 · 用户可查阅应用权限申请使用说明
def paragraph_29278 : Clause :=
  clause 29278 "@29278" "db0eb4f95b47c647" [
    express .user .permission .provider [.«查阅应用权限申请使用说明»]] (needs := ["钉钉应用权限说明@ADPA"])

-- 标识 · 平台可能发送Cookie及匿名标识记录访问用于安全性能排障和便利
def paragraph_29403 : Clause :=
  clause 29403 "@29403" "2956489f6c15f749" [
    express .provider .possibility .user [.«发送Cookie及匿名标识记录访问用于安全性能排障和便利»],
    express .provider .ban .user [.«用Cookie作政策外用途»]]

-- 清除 · 平台可能用Cookie展示感兴趣信息功能
def paragraph_30133 : Clause :=
  clause 30133 "@30133" "51e7b687c8edd415" [
    express .provider .possibility .user [.«用Cookie展示感兴趣信息功能»],
    express .user .permission .provider [.«清除或拒绝Cookie»],
    express .user .possibility .provider [.«无法使用依赖功能»] { required := [.«清除或拒绝Cookie»] }]

-- 他人 · 提供他人个人信息时，用户应事先确保已获合法授权
def paragraph_30533 : Clause :=
  clause 30533 "附录1" "cc76fc6670c084b7" [
    express .user .duty .provider [.«事先确保已获合法授权»] { required := [.«提供他人个人信息»] }]

-- 目的 · 新功能与现有服务相关时，平台对应的效果为原则上与原目的直接合理关联
def paragraph_30720 : Clause :=
  clause 30720 "附录2" "f4142860312f591a" [
    express .provider .effect .user [.«原则上与原目的直接合理关联»] { required := [.«新功能与现有服务相关»] },
    express .provider .duty .user [.«另行说明内容范围目的以事先征同意»] { excluded := [.«与原目的直接或合理关联»] },
    express .provider .ban .user [.«将数据用于模型训练»] { excluded := [.«单独授权模型训练»] }]

-- 专项 · 用户可查阅算法说明、查阅钉钉AI服务个人信息处理专项规则
def paragraph_31554 : Clause :=
  clause 31554 "附录3" "44b3359b13a83c9f" [
    express .user .permission .provider [.«查阅算法说明», .«查阅钉钉AI服务个人信息处理专项规则»]]
    (needs := ["钉钉算法服务说明@AQWNB", "钉钉AI服务个人信息处理规则@ADAIP"])

-- 合作 · 以下三项系合作原则
def paragraph_31949 : Clause :=
  clause 31949 "@31949" "45088463dd9345ae" [] (reason := "以下三项系合作原则")

-- 最小 · 合作处理时，平台应限合法基础正当目的及最小必要范围
def paragraph_32029 : Clause :=
  clause 32029 "附录1(1)" "13ede041a5f30033" [
    express .provider .duty .user [.«限合法基础正当目的及最小必要范围»]
      { required := [.«合作处理»] }] (sources := [31949])

-- 决定 · 合作处理时，平台应尊重知情及决定权
def paragraph_32226 : Clause :=
  clause 32226 "附录1(2)" "ddf1a86fb7bf1491" [
    express .provider .duty .user [.«尊重知情及决定权»] { required := [.«合作处理»] }] (sources := [31949])

-- 安全 · 合作处理时，平台应保障信息安全评估合作目的和安全能力要求履约
def paragraph_32447 : Clause :=
  clause 32447 "附录1(3)" "2efab4a84c9b6513" [
    express .provider .duty .user [.«保障信息安全评估合作目的和安全能力要求履约»]
      { required := [.«合作处理»] }] (sources := [31949])

-- 伙伴 · 用户可查阅合作方说明
def paragraph_32883 : Clause :=
  clause 32883 "@32883" "a2a0f5a9556ca95a" [
    express .user .permission .provider [.«查阅合作方说明»]] (needs := ["钉钉共享个人信息清单@ADPS"])

-- 范围 · 双方对应的效果为合作含提供相关服务的关联方与第三方
def paragraph_32968 : Clause :=
  clause 32968 "@32968" "5adcfb3de87549fe" [
    express .parties .effect .provider [.«合作含提供相关服务的关联方与第三方»]]

-- 委托 · 平台可能委托合作方处理代履职能
def paragraph_33176 : Clause :=
  clause 33176 "@33176" "238d6a8637414c5d" [
    express .provider .possibility .user [.«委托合作方处理代履职能»],
    express .provider .duty .user [.«限声明目的和履职所需信息且书面约定不得超范围»] { required := [.«委托合作方»] },
    express .external .duty .user [.«单独征同意»] { required := [.«合作方拟作委托外用途»] }]

-- 共同 · 共同处理个人信息时，平台应依法签约约定权利义务确保合规与安全
def paragraph_33859 : Clause :=
  clause 33859 "@33859" "4623aa5ae2800af0" [
    express .provider .duty .user [.«依法签约约定权利义务确保合规与安全»] { required := [.«共同处理个人信息»] }]

-- 应用 · 使用第三方小程序应用助理插件等时，第三方对应的效果为合作方按本人或管理员页面授权用头像昵称等
def paragraph_34249 : Clause :=
  clause 34249 "@34249" "b49a8945333660e8" [
    express .external .effect .user [.«合作方按本人或管理员页面授权用头像昵称等»]
      { required := [.«使用第三方小程序应用助理插件等»] }]
    (needs := ["开通授权页"])

-- 广告 · 平台对应的效果为采用通用安全技术后委托处理广告覆盖效果信息
def paragraph_34791 : Clause :=
  clause 34791 "@34791" "dacf28d49cede966" [
    express .provider .effect .user [.«采用通用安全技术后委托处理广告覆盖效果信息»],
    express .provider .ban .user [.«委托合作方处理个人身份信息»] { required := [.«广告委托»] }]

-- 安全 · 保障安全权益时，第三方可能使用必要设备账号日志
def paragraph_35104 : Clause :=
  clause 35104 "附录3).A" "5eb1b5e7269adc46" [
    express .external .possibility .user [.«使用必要设备账号日志»] { required := [.«保障安全权益»] }]

-- 分析 · 分析稳定性时，第三方可能使用服务情况设备标识安装使用等信息
def paragraph_35302 : Clause :=
  clause 35302 "附录3).B" "d5c37510fe7c882d" [
    express .external .possibility .user [.«使用服务情况设备标识安装使用等信息»] { required := [.«分析稳定性»] }]

-- 科研 · 科研目的正当且确保数据安全时，平台可能与合作方用去标识或匿名化数据
def paragraph_35548 : Clause :=
  clause 35548 "附录3).C" "8a2d385f4ee183b3" [
    express .provider .possibility .user [.«与合作方用去标识或匿名化数据»] { required := [.«科研目的正当», .«确保数据安全»] }]

-- 机构 · 与征信金融等机构签署相应授权文件且在授权同意及政策范围内时，平台可能统计分析加工并提供处理结果
def paragraph_35948 : Clause :=
  clause 35948 "@35948" "a753252adf4c3291" [
    express .provider .possibility .user [.«统计分析加工并提供处理结果»]
      { required := [.«与征信金融等机构签署相应授权文件», .«在授权同意及政策范围内»] }]

-- 其他 · 平台可能委托基础设施等其他支持业务合作方处理
def paragraph_36361 : Clause :=
  clause 36361 "@36361" "99239287ba7c244d" [
    express .provider .possibility .user [.«委托基础设施等其他支持业务合作方处理»]]

-- 嵌入 · 平台可能嵌入授权伙伴组件
def paragraph_36598 : Clause :=
  clause 36598 "@36598" "2beee49119b3acc5" [
    express .provider .possibility .user [.«嵌入授权伙伴组件»],
    express .provider .possibility .user [.«严格检测接口及组件安全并约定数据保护»]]

-- 详情 · 用户可查阅接入组件详情
def paragraph_37162 : Clause :=
  clause 37162 "@37162" "77ab18d0554605f3" [
    express .user .permission .provider [.«查阅接入组件详情»]] (needs := ["钉钉SDK清单@ADPK"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收方名称及联系方式
def paragraph_37223 : Clause :=
  clause 37223 "@37223" "3320e37ff04efcd4" [
    express .provider .duty .user [.«告知接收方名称及联系方式»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行本政策及法定义务»] { required := [.«主体变动接收数据»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«主体变动接收数据», .«变更原目的和方式»] }]

-- 公开 · 排除用户主动选择或已另获单独同意或平台确认违法违约违规或保护他人人身财产安全时，平台不得公开披露个人信息
def paragraph_37631 : Clause :=
  clause 37631 "@37631" "9c421c1c3d144025" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«用户主动选择», .«已另获单独同意», .«平台确认违法违约违规», .«保护他人人身财产安全»] }]

-- 选择 · 用户主动选择或已另获单独同意时，平台可能公开披露个人信息
def paragraph_37723 : Clause :=
  clause 37723 "附录1@37723" "6fdc0476aa8a3fc9" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«用户主动选择», .«已另获单独同意»] }] (sources := [37631])

-- 处置 · 平台确认违法违约违规或保护他人人身财产安全时，平台可能披露个人信息含违规行为及措施
def paragraph_37843 : Clause :=
  clause 37843 "附录2@37843" "20c9a735df7c3bf6" [
    express .provider .possibility .user [.«披露个人信息含违规行为及措施»]
      { alternatives := [.«平台确认违法违约违规», .«保护他人人身财产安全»] }] (sources := [37631])

-- 停运 · 停止运营产品或服务时，平台应及时停止收集、个别或公告通知、删除或匿名化所持关停服务相关个人信息
def paragraph_38144 : Clause :=
  clause 38144 "@38144" "4a7cfea2ccdf972f" [
    express .provider .duty .user [.«及时停止收集», .«个别或公告通知», .«删除或匿名化所持关停服务相关个人信息»]
      { required := [.«停止运营产品或服务»] }]

-- 例外 · 英文主句不征同意的主体是合作伙伴，限平台使用转移披露的下列情形
def paragraph_38593 : Clause :=
  clause 38593 "@38593" "971a94912a20cc7f" [] (reason := "英文主句不征同意的主体是合作伙伴，限平台使用转移披露的下列情形")

-- 合同 · 平台使用转移或披露，订立履行合同所必需或依法制定的劳动规章及依法签订的集体合同下人资管理所必需时，第三方无须取得授权同意
def paragraph_38804 : Clause :=
  clause 38804 "附录1@38804" "12c0d9515949468d" [
    express .external .noDuty .user [.«取得授权同意»]
      { required := [.«平台使用转移或披露»],
        alternatives := [.«订立履行合同所必需», .«依法制定的劳动规章及依法签订的集体合同下人资管理所必需»] }] (sources := [38593])

-- 法定 · 平台使用转移或披露且履行法定职责义务所必需时，第三方无须取得授权同意
def paragraph_39092 : Clause :=
  clause 39092 "附录2@39092" "6ef10bdddaa58688" [
    express .external .noDuty .user [.«取得授权同意»]
      { required := [.«平台使用转移或披露», .«履行法定职责义务所必需»] }] (sources := [38593])

-- 紧急 · 平台使用转移或披露，应对突发公共卫生事件所必需或保护自然人生命健康财产所必需时，第三方无须取得授权同意
def paragraph_39159 : Clause :=
  clause 39159 "附录3@39159" "1f46228d980dc3ef" [
    express .external .noDuty .user [.«取得授权同意»]
      { required := [.«平台使用转移或披露»],
        alternatives := [.«应对突发公共卫生事件所必需», .«保护自然人生命健康财产所必需»] }] (sources := [38593])

-- 公益 · 平台使用转移或披露且公益新闻监督等且合理范围时，第三方无须取得授权同意
def paragraph_39299 : Clause :=
  clause 39299 "附录4" "f9ba0dc213158864" [
    express .external .noDuty .user [.«取得授权同意»]
      { required := [.«平台使用转移或披露», .«公益新闻监督等», .«合理范围»] }] (sources := [38593])

-- 公开 · 平台使用转移或披露且符合个保法合理范围，本人公开或其他合法公开时，第三方无须取得授权同意
def paragraph_39462 : Clause :=
  clause 39462 "附录5" "18faee3add5454d3" [
    express .external .noDuty .user [.«取得授权同意»]
      { required := [.«平台使用转移或披露», .«符合个保法合理范围»],
        alternatives := [.«本人公开», .«其他合法公开»] }] (sources := [38593])

-- 其他 · 平台使用转移或披露且法律行政法规规定的其他情形时，第三方无须取得授权同意
def paragraph_39668 : Clause :=
  clause 39668 "附录6" "6c1de5bbc39ef819" [
    express .external .noDuty .user [.«取得授权同意»]
      { required := [.«平台使用转移或披露», .«法律行政法规规定的其他情形»] }] (sources := [38593])

-- 控制 · 手机号注册并加入组织以成员身份办公协同时，平台可能按管理员配置操作指令记录提交产生的组织控制数据
def paragraph_39943 : Clause :=
  clause 39943 "@39943" "caa4c52d666b63a8" [
    express .provider .possibility .user [.«按管理员配置操作指令记录提交产生的组织控制数据»]
      { required := [.«手机号注册并加入组织以成员身份办公协同»] }]

-- 分配 · 手机号注册并加入组织以成员身份办公协同时，平台可能组织控制含所分配职位部门行业邮箱电话等
def paragraph_40544 : Clause :=
  clause 40544 "附录1)" "e2a8ffce3cd73eb1" [
    express .provider .possibility .user [.«组织控制含所分配职位部门行业邮箱电话等»]
      { required := [.«手机号注册并加入组织以成员身份办公协同»] },
    express .provider .possibility .user [.«组织控制含生物特征考勤位置与审批日志日程等及钉盘文件等信息»]
      { required := [.«使用组织开通功能»] },
    express .organization .possibility .user [.«要求录指纹或脸照»] { required := [.«组织用考勤机或门禁等指定硬件»] },
    express .provider .effect .user [.«提取处理指纹或人脸特征»] { required := [.«用相关识别硬件并录入»] },
    express .provider .effect .user [.«收无线网络信息»]
      { required := [.«组织用智能办公网络设备»],
        alternatives := [.«扫码绑定», .«首次一键连网»] }] (sources := [39943])

-- 交易 · 使用钉钉或第三方应用时，平台可能组织控制含订单交易信息
def paragraph_42126 : Clause :=
  clause 42126 "附录2)" "37647b4a0894266a" [
    express .provider .possibility .user [.«组织控制含订单交易信息»]
      { required := [.«使用钉钉或第三方应用»] }] (sources := [39943])

-- 人事 · 组织开通相关服务并上传或要求提供时，平台可能组织控制含身份任职教育地址银行卡及紧急外部联系人等
def paragraph_42400 : Clause :=
  clause 42400 "附录3)" "449291b0a83052c2" [
    express .provider .possibility .user [.«组织控制含身份任职教育地址银行卡及紧急外部联系人等»]
      { required := [.«组织开通相关服务并上传或要求提供»] }] (sources := [39943])

-- 学校 · 学校开通相关教育服务并上传或要求提供时，平台可能组织控制含家长联系方式学生身份脸照班级等
def paragraph_43254 : Clause :=
  clause 43254 "附录4)" "4ab71f848f4fae7c" [
    express .provider .possibility .user [.«组织控制含家长联系方式学生身份脸照班级等»]
      { required := [.«学校开通相关教育服务并上传或要求提供»] }] (sources := [39943])

-- 单聊 · 使用组织所属内部或外部群时，平台可能组织控制含即时通信文件多媒体会话等
def paragraph_43653 : Clause :=
  clause 43653 "附录5)" "17c4d6afe101acd1" [
    express .provider .possibility .user [.«组织控制含即时通信文件多媒体会话等»] { required := [.«使用组织所属内部或外部群»] },
    express .user .effect .provider [.«离职后在职同事单聊相关通信信息不可见»]
      { required := [.«组织付费开启相关专属安全服务», .«与同组织成员在职期间单聊», .«已经离职»] }] (sources := [39943])

-- 日志 · 为人资信息数据安全开通安全应用时，平台可能组织控制含设备登录加入组织文件群与截录屏日志
def paragraph_44856 : Clause :=
  clause 44856 "附录6)" "0a531f4be8d9e65e" [
    express .provider .possibility .user [.«组织控制含设备登录加入组织文件群与截录屏日志»]
      { required := [.«为人资信息数据安全开通安全应用»] }] (sources := [39943])

-- 差旅 · 组织开通AI差旅且通过AI差旅因公预订时，平台可能组织控制含因公预订订单信息
def paragraph_45472 : Clause :=
  clause 45472 "附录7)" "a6bca83b6a23fc08" [
    express .provider .possibility .user [.«组织控制含因公预订订单信息»]
      { required := [.«组织开通AI差旅», .«通过AI差旅因公预订»] }] (sources := [39943])

-- 其他 · 组织提交含个人信息数据时，平台可能组织控制含组织提交的其他个人数据
def paragraph_45670 : Clause :=
  clause 45670 "附录8)" "df27f6020fad01ff" [
    express .provider .possibility .user [.«组织控制含组织提交的其他个人数据»]
      { required := [.«组织提交含个人信息数据»] }] (sources := [39943])

-- 交叉 · 交叉域最终用户所生数据且最终用户明示授权同意时，平台可能组织控制含普通群非在职同事单聊等交叉数据
def paragraph_45772 : Clause :=
  clause 45772 "附录9)" "70c14bae0456152f" [
    express .provider .possibility .user [.«组织控制含普通群非在职同事单聊等交叉数据»]
      { required := [.«交叉域最终用户所生数据», .«最终用户明示授权同意»] },
    express .provider .ban .organization [.«向组织或管理员共享上述数据»]
      { required := [.«交叉域最终用户所生数据»],
        excluded := [.«最终用户授权同意»] }] (sources := [39943])

-- 企业号 · 组织分配办公企业账号时，组织对应的效果为企业账号登录使用所生全部数据归组织控制
def paragraph_46520 : Clause :=
  clause 46520 "@46520" "c47d5f91b9192361" [
    express .organization .effect .user [.«企业账号登录使用所生全部数据归组织控制»] { required := [.«组织分配办公企业账号»] },
    express .user .advice .provider [.«避免用企业账号处理私人信息»],
    express .user .ban .provider [.«以自主操作否定组织控制权»] { required := [.«组织分配办公企业账号»] }]

-- 管理 · 组织控制数据时，组织对应的效果为组织为控制数据管理者
def paragraph_47054 : Clause :=
  clause 47054 "@47054" "46ba90dd96d9b6f3" [
    express .organization .effect .user [.«组织为控制数据管理者»] { required := [.«组织控制数据»] },
    express .provider .ban .organization [.«超管理员委托指令处理»] { required := [.«组织控制数据»] },
    express .organization .duty .user [.«仅收运营管理必需», .«充分告知目的范围方式并获得授权同意»]
      { required := [.«组织上传通讯信息等或要求最终用户提交人事等信息前»] }]

-- 必要 · 在管理员开通办公沟通协同目的内，订立履行合同所必需或依法制定的劳动规章及依法签订的集体合同为依据时，组织可作为处理者处理并委托钉钉合理必要处理
def paragraph_48108 : Clause :=
  clause 48108 "@48108" "c1ddbcdf7baaae52" [
    express .organization .permission .user [.«作为处理者处理并委托钉钉合理必要处理»]
      { required := [.«在管理员开通办公沟通协同目的内»],
        alternatives := [.«订立履行合同所必需», .«依法制定的劳动规章及依法签订的集体合同为依据»] }]

-- 权利 · 用户可通过安全中心提交数据权利请求
def paragraph_48758 : Clause :=
  clause 48758 "@48758" "6dca25134babfcc0" [
    express .user .permission .provider [.«通过安全中心提交数据权利请求»],
    express .provider .duty .user [.«依法响应请求»] { required := [.«收到数据权利请求»] }]

-- 查阅 · 用户可依列明路径查阅更正补充
def paragraph_49094 : Clause :=
  clause 49094 "@49094" "d5b906baa8f14ee1" [
    express .user .permission .provider [.«依列明路径查阅更正补充»]]

-- 组织 · 组织可通过后台查询更正组织控制信息、工作台开关基础第三方自建应用
def paragraph_49187 : Clause :=
  clause 49187 "附录1@49187" "c2700eb475bd0f18" [
    express .organization .permission .provider [.«通过后台查询更正组织控制信息», .«工作台开关基础第三方自建应用»]] (sources := [49094])

-- 手机 · 用户可登录手机端查询更正资料与账号相关信息
def paragraph_49700 : Clause :=
  clause 49700 "附录2(1)" "de000310ed6294eb" [
    express .user .permission .provider [.«登录手机端查询更正资料与账号相关信息»]] (sources := [49094])

-- 帮助 · 用户可通过手机端客服在线咨询
def paragraph_49991 : Clause :=
  clause 49991 "附录2(2)" "3bd7994492a4126d" [
    express .user .permission .provider [.«通过手机端客服在线咨询»]] (sources := [49094])

-- 复制 · 下列两种途径可以复制信息
def paragraph_50112 : Clause :=
  clause 50112 "@50112" "a99535c29413e553" [] (reason := "下列两种途径可以复制信息")

-- 下载 · 用户可经个人信息查询与下载复制
def paragraph_50170 : Clause :=
  clause 50170 "附录1@50170" "55fd64ef38e5fbc7" [
    express .user .permission .provider [.«经个人信息查询与下载复制»]] (sources := [50112])

-- 查询 · 用户可通过查阅更正补充路径查询后复制
def paragraph_50279 : Clause :=
  clause 50279 "附录2@50279" "019a8686c5d404c4" [
    express .user .permission .provider [.«通过查阅更正补充路径查询后复制»]] (sources := [50112])

-- 删除 · 用户可按查阅更正途径删除部分或申请注销删全部
def paragraph_50432 : Clause :=
  clause 50432 "@50432" "2272314ae134854f" [
    express .user .permission .provider [.«按查阅更正途径删除部分或申请注销删全部»]] (sources := [49094])

-- 主动 · 下列事由可联系请求删除，保留法定和技术障碍
def paragraph_50627 : Clause :=
  clause 50627 "@50627" "adbf9e3f2a83eabb" [] (reason := "下列事由可联系请求删除，保留法定和技术障碍")

-- 目的 · 排除法定保存期未满或技术上无法删除，目的已实现或目的无法实现或为目的不再必要时，平台应主动删除个人信息
def paragraph_50805 : Clause :=
  clause 50805 "附录1)@50805" "3f6da7710a16e87c" [
    express .provider .duty .user [.«主动删除个人信息»]
      { excluded := [.«法定保存期未满», .«技术上无法删除»],
        alternatives := [.«目的已实现», .«目的无法实现», .«为目的不再必要»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«为目的不再必要»] }] (sources := [50627])
    (needs := ["本节删除障碍"])

-- 期满 · 排除法定保存期未满或技术上无法删除，停止提供产品或服务或保存期届满时，平台应主动删除个人信息
def paragraph_50933 : Clause :=
  clause 50933 "附录2)@50933" "dc8b3dd8cbbf1dce" [
    express .provider .duty .user [.«主动删除个人信息»]
      { excluded := [.«法定保存期未满», .«技术上无法删除»],
        alternatives := [.«停止提供产品或服务», .«保存期届满»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { alternatives := [.«停止提供产品或服务», .«保存期届满»] }] (sources := [50627])
    (needs := ["本节删除障碍"])

-- 撤回 · 撤回同意，排除法定保存期未满或技术上无法删除时，平台应主动删除个人信息
def paragraph_51025 : Clause :=
  clause 51025 "附录3)@51025" "0cbfb35d9ed75c62" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«撤回同意»],
        excluded := [.«法定保存期未满», .«技术上无法删除»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«撤回同意»] }] (sources := [50627])
    (needs := ["本节删除障碍"])

-- 违规 · 违法或违约处理个人信息，排除法定保存期未满或技术上无法删除时，平台应主动删除个人信息
def paragraph_51061 : Clause :=
  clause 51061 "附录4)@51061" "0a4fe5ff5f384edd" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«违法或违约处理个人信息»],
        excluded := [.«法定保存期未满», .«技术上无法删除»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«违法或违约处理个人信息»] }] (sources := [50627])
    (needs := ["本节删除障碍"])

-- 法定 · 其他法定应删情形，排除法定保存期未满或技术上无法删除时，平台应主动删除个人信息
def paragraph_51188 : Clause :=
  clause 51188 "附录5)@51188" "d137670ac54c4875" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«其他法定应删情形»],
        excluded := [.«法定保存期未满», .«技术上无法删除»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«其他法定应删情形»] }] (sources := [50627])
    (needs := ["本节删除障碍"])

-- 转告 · 决定响应删除请求，排除法律法规另有规定或接收方独立获得授权时，平台尽力同时通知接收方并要求及时删除
def paragraph_51265 : Clause :=
  clause 51265 "附录5)@51265" "5e03ffd3734c4cca" [
    express .provider .effort .user [.«同时通知接收方并要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法律法规另有规定», .«接收方独立获得授权»] }]

-- 限制 · 法定保存期未满或技术上无法删除时，平台不得存储及必要安全措施以外处理
def paragraph_51597 : Clause :=
  clause 51597 "附录5)@51597" "1887e716fb40008b" [
    express .provider .ban .user [.«存储及必要安全措施以外处理»] { alternatives := [.«法定保存期未满», .«技术上无法删除»] }]

-- 撤权 · 以下路径撤回或改变授权范围
def paragraph_51896 : Clause :=
  clause 51896 "@51896" "899534e09a798c46" [] (reason := "以下路径撤回或改变授权范围")

-- 组织 · 组织可工作台开关基础第三方自建应用
def paragraph_52034 : Clause :=
  clause 52034 "附录1@52034" "a46ec2a76d35c8ae" [
    express .organization .permission .provider [.«工作台开关基础第三方自建应用»]] (sources := [51896])

-- 个人 · 用户可登录手机端设置系统及应用权限授予或撤回授权
def paragraph_52298 : Clause :=
  clause 52298 "@52298" "d4069759a76339bb" [
    express .user .permission .provider [.«登录手机端设置系统及应用权限授予或撤回授权»]] (sources := [51896])

-- 限制 · 无法直接设置授权时，用户可联系客服取得解释
def paragraph_52457 : Clause :=
  clause 52457 "@52457" "4bbb3bb47defa58b" [
    express .user .permission .provider [.«联系客服取得解释»] { required := [.«无法直接设置授权»] },
    express .provider .possibility .user [.«无法响应改变授权范围请求»]
      { alternatives := [.«基本功能所必需», .«履行法定义务所必需»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«撤回授权»] },
    express .parties .effect .provider [.«不影响此前授权处理»] { required := [.«撤回授权»] }]

-- 注销 · 以下按组织与个人区分
def paragraph_53158 : Clause :=
  clause 53158 "@53158" "897e203764a9861f" [] (reason := "以下按组织与个人区分")

-- 解散 · 组织可手机工作台或网页后台依提示解散企业
def paragraph_53226 : Clause :=
  clause 53226 "附录1@53226" "d342d27706b42c61" [
    express .organization .permission .provider [.«手机工作台或网页后台依提示解散企业»]] (sources := [53158])

-- 个人 · 用户可在手机端安全中心注销钉钉账号
def paragraph_53583 : Clause :=
  clause 53583 "附录2@53583" "9523703783b321f8" [
    express .user .permission .provider [.«在手机端安全中心注销钉钉账号»]] (sources := [53158])

-- 终止 · 手机限制按承接第2项或涵盖整节两读，网页解散与账号注销另核
def paragraph_53783 : Clause :=
  clause 53783 "附录2@53783" "3c1432b35823b730" [
    express .provider .effect .user [.«仅支持手机发起注销»] (reading := .mobileAll),
    express .provider .effect .user [.«仅支持手机发起注销»]
      { required := [.«个人用户»] } (reading := .mobilePersonal),
    express .provider .duty .user [.«停止服务并依法删除或匿名化个人信息»]
      { required := [.«主动注销账号»] }] (sources := [53158])

-- 决定 · 英文限定非人工智能决策机制，未等同纯自动化决定
def paragraph_54104 : Clause :=
  clause 54104 "@54104" "1b2b0a5b3c114283" [
    express .provider .possibility .user [.«单依覆盖信息系统和算法的非AI机制决定»],
    express .user .permission .provider [.«联系客服»] { required := [.«上述非AI决定影响合法权益»] }]

-- 答复 · 用户可联系客服或向保护负责人邮箱投诉
def paragraph_54374 : Clause :=
  clause 54374 "@54374" "00a8909dbfb5d551" [
    express .user .permission .provider [.«联系客服或向保护负责人邮箱投诉»],
    express .provider .duty .user [.«十五天内联系»] { required := [.«经指定渠道提出上述请求»] }]

-- 核验 · 收到上述权利请求时，平台应先验证身份再处理
def paragraph_54637 : Clause :=
  clause 54637 "@54637" "bd5c030235986a11" [
    express .provider .duty .user [.«先验证身份再处理»] { required := [.«收到上述权利请求»] }]

-- 限制 · 合理转移请求，排除重复且不合理时，平台对应的效果为转移原则不收费
def paragraph_54916 : Clause :=
  clause 54916 "@54916" "9786859bac9feee3" [
    express .provider .effect .user [.«转移原则不收费»]
      { required := [.«合理转移请求»],
        excluded := [.«重复且不合理»] },
    express .provider .effect .user [.«酌情收费»] { required := [.«重复且不合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«非本人直接相关信息», .«无合理理由重复申请», .«需过多技术手段», .«危及他人合法权益», .«不切实际»] }]

-- 保存 · 排除强制留存时，平台应留存仅限目的所需
def paragraph_55479 : Clause :=
  clause 55479 "@55479" "ce0817d81af1a857" [
    express .provider .duty .user [.«留存仅限目的所需»] { excluded := [.«强制留存»] },
    express .provider .effect .user [.«列举交易完成起至少三年»] { required := [.«商品服务及交易信息适用所举电商留存»] }]

-- 标准 · 以下为判断期限的考量
def paragraph_55829 : Clause :=
  clause 55829 "@55829" "423e95a90b964d85" [] (reason := "以下为判断期限的考量")

-- 交易 · 平台对应的效果为考虑交易与应对查询投诉所需记录
def paragraph_55919 : Clause :=
  clause 55919 "附录1@55919" "ae0573074db89b41" [
    express .provider .effect .user [.«考虑交易与应对查询投诉所需记录»]] (sources := [55829])

-- 质量 · 平台对应的效果为考虑服务安全质量
def paragraph_56110 : Clause :=
  clause 56110 "附录2@56110" "a619004ec828d6f8" [
    express .provider .effect .user [.«考虑服务安全质量»]] (sources := [55829])

-- 同意 · 平台对应的效果为考虑是否同意更长留存
def paragraph_56181 : Clause :=
  clause 56181 "附录3@56181" "bd08e766e62acf04" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [55829])

-- 时效 · 平台对应的效果为考虑诉讼时效需要
def paragraph_56232 : Clause :=
  clause 56232 "附录4@56232" "1abd40c2ba0ee8a2" [
    express .provider .effect .user [.«考虑诉讼时效需要»]] (sources := [55829])

-- 其他 · 平台对应的效果为考虑特别约定或法规
def paragraph_56294 : Clause :=
  clause 56294 "附录5@56294" "3ed18ba0b2ea1cbd" [
    express .provider .effect .user [.«考虑特别约定或法规»]] (sources := [55829])

-- 超期 · 超出保留期限时，平台应依法删除或匿名化个人信息
def paragraph_56419 : Clause :=
  clause 56419 "附录5@56419" "77435e5117e474a0" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期限»] }]

-- 互通 · 平台对应的效果为境内产生收集原则境内存储、国际版由新加坡关联公司仅面向境外用户
def paragraph_56567 : Clause :=
  clause 56567 "@56567" "a17b0c81d02424f7" [
    express .provider .effect .user [.«境内产生收集原则境内存储», .«国际版由新加坡关联公司仅面向境外用户»],
    express .user .permission .provider [.«与国际版用户跨境沟通协作»],
    express .otherUser .effect .user [.«可访问身份标识会话记录内容群信息成员列表»] { required := [.«与国际版用户跨境沟通协作»] },
    express .provider .duty .user [.«跨境传输加密定期评估审计并签处理协议»] { required := [.«与国际版用户跨境沟通协作»] },
    express .provider .effort .user [.«评估并尽最大努力提供足够同等保护»] { required := [.«与国际版用户跨境沟通协作»] }]

-- 其他 · 其他业务确需向境外传输时，平台应依规定告知接收方目的方式种类权利程序并事前落实法定出境条件
def paragraph_57826 : Clause :=
  clause 57826 "@57826" "06d3265317bc9301" [
    express .provider .duty .user [.«依规定告知接收方目的方式种类权利程序并事前落实法定出境条件»]
      { required := [.«其他业务确需向境外传输»] },
    express .provider .duty .user [.«取得单独同意»] { required := [.«其他业务确需向境外传输», .«单独同意适用»] }]

-- 技术 · 平台对应的效果为已采取合理可行行业措施并列举安全认证
def paragraph_58929 : Clause :=
  clause 58929 "@58929" "e89aec7db33befa8" [
    express .provider .effect .user [.«已采取合理可行行业措施并列举安全认证»],
    express .provider .duty .user [.«提供加密及安全浏览部署访问控制»],
    express .provider .effort .user [.«仅授权人员可访问»]]

-- 管理 · 平台对应的效果为建立生命周期安全体系专职部门负责人和儿童专人、以培训考试加强员工认识
def paragraph_60190 : Clause :=
  clause 60190 "@60190" "649748d9c51aa433" [
    express .provider .effect .user [.«建立生命周期安全体系专职部门负责人和儿童专人», .«以培训考试加强员工认识»]]

-- 事件 · 设施被破坏导致非授权访问等损害权益时，平台应及时启动应急预案
def paragraph_60889 : Clause :=
  clause 60889 "@60889" "0b9b31bfff287c1c" [
    express .provider .duty .user [.«及时启动应急预案»] { required := [.«设施被破坏导致非授权访问等损害权益»] },
    express .provider .duty .user [.«依规定告知基本影响处置建议和补救并通知利害关系人»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一通知»] },
    express .provider .duty .authority [.«按监管要求上报处置情况»] { required := [.«个人信息安全事件»] }]

-- 防护 · 用户被建议妥善保护个人信息仅必要时提供
def paragraph_62028 : Clause :=
  clause 62028 "@62028" "fdaccdd74305978d" [
    express .user .advice .provider [.«妥善保护个人信息仅必要时提供»]]

-- 泄露 · 发现个人信息泄露时，用户被建议立即联系客服
def paragraph_62243 : Clause :=
  clause 62243 "@62243" "23aca383ba908ca1" [
    express .user .advice .provider [.«立即联系客服»] { required := [.«发现个人信息泄露»] },
    express .user .permission .provider [.«自助管理安全设置冻解账号及投诉举报»]]

-- 改动 · 服务及流程变更时，平台可能更新政策告知变化
def paragraph_62667 : Clause :=
  clause 62667 "@62667" "740e414f246eff74" [
    express .provider .possibility .user [.«更新政策告知变化»] { required := [.«服务及流程变更»] },
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«明确同意»] }]

-- 提醒 · 重大变更时，平台应更显著通知
def paragraph_63006 : Clause :=
  clause 63006 "@63006" "5ca6af2b7a1ce46b" [
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 以下列举重大变更
def paragraph_63121 : Clause :=
  clause 63121 "@63121" "1a270805cdd09c35" [] (reason := "以下列举重大变更")

-- 模式 · 业务模式重大变化时，平台对应的效果为属重大变更
def paragraph_63200 : Clause :=
  clause 63200 "附录1@63200" "f8115cdbc2ecd65c" [
    express .provider .effect .user [.«属重大变更»] { required := [.«业务模式重大变化»] }] (sources := [63121])

-- 主体 · 业务调整并购等引起主体变更且新主体改变原目的方式时，平台对应的效果为属重大变更
def paragraph_63414 : Clause :=
  clause 63414 "附录2@63414" "764596ee10026f3d" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务调整并购等引起主体变更», .«新主体改变原目的方式»] }] (sources := [63121])

-- 对象 · 共享转移公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_63612 : Clause :=
  clause 63612 "附录3@63612" "ac28f4664cb7e696" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享转移公开主要对象变化»] }] (sources := [63121])

-- 权利 · 个人信息权利及行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_63707 : Clause :=
  clause 63707 "附录4@63707" "2b8adaac3bbcee94" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利及行使方式重大变化»] }] (sources := [63121])

-- 渠道 · 负责人联系及投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_63833 : Clause :=
  clause 63833 "附录5@63833" "840b6b4c6a97c826" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«负责人联系及投诉渠道变化»] }] (sources := [63121])

-- 评估 · 评估报告表明重大影响时，平台对应的效果为属重大变更
def paragraph_63985 : Clause :=
  clause 63985 "附录6@63985" "5c6a7e084cf65fa8" [
    express .provider .effect .user [.«属重大变更»] { required := [.«评估报告表明重大影响»] }] (sources := [63121])

-- 存档 · 平台应归档旧政策供查阅
def paragraph_64165 : Clause :=
  clause 64165 "附录6@64165" "7c6827b071b5439a" [
    express .provider .duty .user [.«归档旧政策供查阅»]]

-- 能力 · 数字办学沟通协同时，平台对应的效果为推定具有相应民事行为能力
def paragraph_64263 : Clause :=
  clause 64263 "@64263" "3919f6557ccf347b" [
    express .provider .effect .user [.«推定具有相应民事行为能力»] { required := [.«数字办学沟通协同»] },
    express .minor .duty .provider [.«请家长或监护人阅读并同意后使用或提供服务»] { required := [.«未成年人»] }]

-- 儿童 · 不满十四周岁时，相关主体应使用前阅读未成年人模式和儿童保护文件确保同意指导
def paragraph_64606 : Clause :=
  clause 64606 "@64606" "d44581a606a7b2e3" [
    express .group .duty .provider [.«使用前阅读未成年人模式和儿童保护文件确保同意指导»]
      { required := [.«不满十四周岁»] }]
    (needs := ["钉钉未成年人保护模式使用须知", "钉钉儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注儿童是否经同意使用
def paragraph_64966 : Clause :=
  clause 64966 "@64966" "3afce9bd3c68a4c9" [
    express .guardian .advice .provider [.«关注儿童是否经同意使用»],
    express .guardian .permission .provider [.«联系保护负责人»] { required := [.«儿童信息有疑问»] }]

-- 联系 · 按下列渠道提出请求时，平台应十五天内回复请求
def paragraph_65337 : Clause :=
  clause 65337 "@65337" "b686b2a7790fc5a5" [
    express .provider .duty .user [.«十五天内回复请求»] { required := [.«按下列渠道提出请求»] }]

-- 客服 · 用户可在线咨询政策问题
def paragraph_65413 : Clause :=
  clause 65413 "附录1@65413" "2ccc7512b0944a6c" [
    express .user .permission .provider [.«在线咨询政策问题»]] (sources := [65337])

-- 邮件 · 用户可发邮件联系个人信息保护负责人
def paragraph_65567 : Clause :=
  clause 65567 "附录2@65567" "d0e50ee2708eda53" [
    express .user .permission .provider [.«发邮件联系个人信息保护负责人»],
    express .provider .possibility .user [.«不回复»]
      { required := [.«与政策或个人信息权利无关»] }] (sources := [65337])

-- 诉讼 · 不满意回复或认为处理损害合法权益时，用户可向被告住所地有管辖权法院起诉
def paragraph_65971 : Clause :=
  clause 65971 "附录2@65971" "48d947a4dae08816" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { alternatives := [.«不满意回复», .«认为处理损害合法权益»] }]

-- 组件 · 软件开发工具包的缩写
def paragraph_66246 : Clause :=
  clause 66246 "附录1@66246" "d163485672723995" [] (reason := "软件开发工具包的缩写")

-- 钉钉 · 包含钉钉和宜搭网站及手机电脑软件
def paragraph_66294 : Clause :=
  clause 66294 "附录2@66294" "47dcedb63e358865" [] (reason := "包含钉钉和宜搭网站及手机电脑软件")

-- 提供方 · 平台对应的效果为服务提供者为钉钉科技及钉钉中国信息技术
def paragraph_66448 : Clause :=
  clause 66448 "附录3@66448" "f15a6326e7a4be4f" [
    express .provider .effect .user [.«服务提供者为钉钉科技及钉钉中国信息技术»]]

-- 个人 · 手机验证码注册或获准第三方登录，未加入组织或无组织身份个人或不以组织身份使用时，用户对应的效果为属钉钉个人用户
def paragraph_66698 : Clause :=
  clause 66698 "附录4@66698" "dccf363bb8fc1f24" [
    express .user .effect .provider [.«属钉钉个人用户»]
      { required := [.«手机验证码注册或获准第三方登录»],
        alternatives := [.«未加入组织», .«无组织身份个人», .«不以组织身份使用»] }]

-- 组织 · 由管理员代组织开通管理供成员使用的办公应用
def paragraph_67102 : Clause :=
  clause 67102 "附录5@67102" "4c3a1ed3a4128f27" [] (reason := "由管理员代组织开通管理供成员使用的办公应用")

-- 用户 · 组织对应的效果为创建组织管理成员及应用的法人或非法人组织与个人同属用户
def paragraph_67482 : Clause :=
  clause 67482 "附录6@67482" "8f3528ab4b575146" [
    express .organization .effect .provider [.«创建组织管理成员及应用的法人或非法人组织与个人同属用户»]]

-- 管理员 · 管理员对应的效果为获组织授权或指定具有系统权限代管服务
def paragraph_68095 : Clause :=
  clause 68095 "附录7" "8aaa3815eabcb56c" [
    express .administrator .effect .provider [.«获组织授权或指定具有系统权限代管服务»]]

-- 认证 · 通过组织认证时，组织对应的效果为属认证组织
def paragraph_68443 : Clause :=
  clause 68443 "附录8" "fa93b09661508d9e" [
    express .organization .effect .provider [.«属认证组织»] { required := [.«通过组织认证»] }]

-- 儿童 · 不满十四周岁时，未成年人对应的效果为属儿童
def paragraph_68590 : Clause :=
  clause 68590 "附录9" "58c6a0dcea460e7a" [
    express .minor .effect .provider [.«属儿童»] { required := [.«不满十四周岁»] }]

-- 日志 · 服务日志含交易售后发布等行为和网络访问环境时间
def paragraph_68658 : Clause :=
  clause 68658 "附录10" "db0b197d2cfdca36" [] (reason := "服务日志含交易售后发布等行为和网络访问环境时间")

-- 信息 · 关联已识别或可识别自然人，排除已匿名化时，双方对应的效果为属个人信息
def paragraph_68939 : Clause :=
  clause 68939 "附录11" "d4059d4e3cafa652" [
    express .parties .effect .provider [.«属个人信息»]
      { required := [.«关联已识别或可识别自然人»],
        excluded := [.«已匿名化»] }]

-- 处理者 · 个人域服务时，平台对应的效果为钉钉为个人信息处理者
def paragraph_69152 : Clause :=
  clause 69152 "附录12" "1a09a7cace55d31c" [
    express .provider .effect .user [.«钉钉为个人信息处理者»] { required := [.«个人域服务»] },
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«组织控制数据»] },
    express .provider .effect .organization [.«依管理员指令配置受托处理»] { required := [.«组织控制数据»] }]

-- 匿名 · 双方对应的效果为匿名化须无法识别且不可复原
def paragraph_69958 : Clause :=
  clause 69958 "附录13" "cd3d43c211bc748e" [
    express .parties .effect .provider [.«匿名化须无法识别且不可复原»]]

-- 控制 · 原文定义交叉引用第二章第三节，另核组织控制专节
def paragraph_70123 : Clause :=
  clause 70123 "附录14" "bf07efe085b27e6f" [
    express .parties .effect .provider [.«组织及最终用户提交产生的控制数据范围依第二章第三节»]] (needs := ["第二章第三节"])

-- 成员 · 加入钉钉认证组织，管理员邀请或主动申请或成员邀请且管理员同意时，用户对应的效果为属认证组织最终用户
def paragraph_70427 : Clause :=
  clause 70427 "附录15" "f2a2a1cb11b1725f" [
    express .user .effect .provider [.«属认证组织最终用户»]
      { required := [.«加入钉钉认证组织»],
        alternatives := [.«管理员邀请», .«主动申请», .«成员邀请且管理员同意»] }]

-- 关联 · 双方对应的效果为按集团最新上市公司年报认定钉钉提供者的关联公司
def paragraph_70784 : Clause :=
  clause 70784 "附录16" "f56f0e1716832899" [
    express .parties .effect .provider [.«按集团最新上市公司年报认定钉钉提供者的关联公司»]] (needs := ["阿里巴巴集团最新年报"])

-- 支付 · 本文支付宝指支付宝中国网络技术有限公司，未合并主协议另列的支付主体
def paragraph_70908 : Clause :=
  clause 70908 "附录17" "747d7fd37f553a62" [] (reason := "本文支付宝指支付宝中国网络技术有限公司，未合并主协议另列的支付主体")

def agreement : Agreement where
  version := "alibaba-dingtalk-privacylinked-us-838e6f4c1dd3c36a"
  operator := "Dingding Technology Co., Ltd. 与 DingTalk (China) Information Technology Co., Ltd.。按国际站与 Accio 实际引用研究"
  clauses := [
    paragraph_146, paragraph_859, paragraph_1485, paragraph_1672,
    paragraph_2040, paragraph_2258, paragraph_2572, paragraph_2813,
    paragraph_2955, paragraph_3366, paragraph_3807, paragraph_4515,
    paragraph_4818, paragraph_5080, paragraph_6303, paragraph_7275,
    paragraph_7462, paragraph_7777, paragraph_8044, paragraph_8282,
    paragraph_8444, paragraph_8728, paragraph_9305, paragraph_9723,
    paragraph_9872, paragraph_10234, paragraph_10634, paragraph_11488,
    paragraph_12114, paragraph_13188, paragraph_13405, paragraph_13698,
    paragraph_14188, paragraph_14418, paragraph_14865, paragraph_15325,
    paragraph_16157, paragraph_16412, paragraph_16763, paragraph_17377,
    paragraph_18043, paragraph_19116, paragraph_19220, paragraph_19342,
    paragraph_19569, paragraph_20048, paragraph_20269, paragraph_20779,
    paragraph_21505, paragraph_21673, paragraph_22238, paragraph_22880,
    paragraph_23133, paragraph_23481, paragraph_23665, paragraph_23860,
    paragraph_24089, paragraph_24596, paragraph_25414, paragraph_25614,
    paragraph_25888, paragraph_26106, paragraph_26466, paragraph_26798,
    paragraph_28485, paragraph_29278, paragraph_29403, paragraph_30133,
    paragraph_30533, paragraph_30720, paragraph_31554, paragraph_31949,
    paragraph_32029, paragraph_32226, paragraph_32447, paragraph_32883,
    paragraph_32968, paragraph_33176, paragraph_33859, paragraph_34249,
    paragraph_34791, paragraph_35104, paragraph_35302, paragraph_35548,
    paragraph_35948, paragraph_36361, paragraph_36598, paragraph_37162,
    paragraph_37223, paragraph_37631, paragraph_37723, paragraph_37843,
    paragraph_38144, paragraph_38593, paragraph_38804, paragraph_39092,
    paragraph_39159, paragraph_39299, paragraph_39462, paragraph_39668,
    paragraph_39943, paragraph_40544, paragraph_42126, paragraph_42400,
    paragraph_43254, paragraph_43653, paragraph_44856, paragraph_45472,
    paragraph_45670, paragraph_45772, paragraph_46520, paragraph_47054,
    paragraph_48108, paragraph_48758, paragraph_49094, paragraph_49187,
    paragraph_49700, paragraph_49991, paragraph_50112, paragraph_50170,
    paragraph_50279, paragraph_50432, paragraph_50627, paragraph_50805,
    paragraph_50933, paragraph_51025, paragraph_51061, paragraph_51188,
    paragraph_51265, paragraph_51597, paragraph_51896, paragraph_52034,
    paragraph_52298, paragraph_52457, paragraph_53158, paragraph_53226,
    paragraph_53583, paragraph_53783, paragraph_54104, paragraph_54374,
    paragraph_54637, paragraph_54916, paragraph_55479, paragraph_55829,
    paragraph_55919, paragraph_56110, paragraph_56181, paragraph_56232,
    paragraph_56294, paragraph_56419, paragraph_56567, paragraph_57826,
    paragraph_58929, paragraph_60190, paragraph_60889, paragraph_62028,
    paragraph_62243, paragraph_62667, paragraph_63006, paragraph_63121,
    paragraph_63200, paragraph_63414, paragraph_63612, paragraph_63707,
    paragraph_63833, paragraph_63985, paragraph_64165, paragraph_64263,
    paragraph_64606, paragraph_64966, paragraph_65337, paragraph_65413,
    paragraph_65567, paragraph_65971, paragraph_66246, paragraph_66294,
    paragraph_66448, paragraph_66698, paragraph_67102, paragraph_67482,
    paragraph_68095, paragraph_68443, paragraph_68590, paragraph_68658,
    paragraph_68939, paragraph_69152, paragraph_69958, paragraph_70123,
    paragraph_70427, paragraph_70784, paragraph_70908]

end Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c
