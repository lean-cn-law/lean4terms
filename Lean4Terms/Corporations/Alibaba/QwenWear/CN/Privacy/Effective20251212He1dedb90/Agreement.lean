import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90

open Lean4Terms.Agreements

-- 保护 · 平台应遵法采取安全保护措施
def paragraph_63 : Clause :=
  clause 63 "@63" "7730d21a5b2bbf80" [
    express .provider .duty .user [.«遵法采取安全保护措施»]]

-- 阅读 · 用户应使用前细读理解同意特别注意加粗下划线
def paragraph_295 : Clause :=
  clause 295 "@295" "e0e22d164c186bac" [
    express .user .duty .provider [.«使用前细读理解同意特别注意加粗下划线»],
    express .provider .duty .user [.«特定场景即时提示或更新说明目的范围方式»],
    express .parties .effect .provider [.«即时告知与更新说明纳入同效»],
    express .provider .effort .user [.«通俗解释专业词汇»],
    express .user .permission .provider [.«据文末联系咨询»]]

-- 同意 · 同意隐私政策时，用户对应的效果为了解功能并授权必要收用
def paragraph_551 : Clause :=
  clause 551 "@551" "bc15664405315842" [
    express .user .effect .provider [.«了解功能并授权必要收用»] { required := [.«同意隐私政策»] },
    express .provider .effect .user [.«不视为单独同意附加或非必要»] { required := [.«同意隐私政策»] },
    express .provider .duty .user [.«依法据实单独征同意»]
      { alternatives := [.«开启附加功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 共用 · 家庭场景或他人使用时，用户应确保家人及其他用户知情同意
def paragraph_689 : Clause :=
  clause 689 "@689" "2f74f45f37fcaddc" [
    express .user .duty .provider [.«确保家人及其他用户知情同意»] { alternatives := [.«家庭场景», .«他人使用»] }]

-- 目录 · 下列为政策内容索引
def paragraph_743 : Clause :=
  clause 743 "@743" "83307b34cd41e2fc" [] (reason := "下列为政策内容索引")

-- 范围 · 千问账号统一，应用及夸克千问眼镜等自研设备
def paragraph_870 : Clause :=
  clause 870 "@870" "33fed4602a0ab0de" [
    express .provider .effect .user [.«按本政策处理»] { required := [.«千问账号登录穿戴»] },
    express .parties .effect .provider [.«适用对应单独政策»]
      { required := [.«相应产品另设隐私政策»] }]
    (needs := ["千问产品隐私政策@AQT", "夸克基本功能隐私政策"])

-- 差别 · 平台可能随设备类型型号版本与功能获取不同信息、以特别政策授权协议须知补充说明
def paragraph_1138 : Clause :=
  clause 1138 "@1138" "3330faed46862766" [
    express .provider .possibility .user [.«随设备类型型号版本与功能获取不同信息», .«以特别政策授权协议须知补充说明»]]

-- 第三方 · 第三方其他服务，排除本政策说明的收用时，双方对应的效果为另适用第三方规则不适用本政策
def paragraph_1265 : Clause :=
  clause 1265 "@1265" "cf1f65b8b2cfa83f" [
    express .parties .effect .provider [.«另适用第三方规则不适用本政策»]
      { required := [.«第三方其他服务»],
        excluded := [.«本政策说明的收用»] }]
    (needs := ["导航等第三方隐私政策"])

-- 收集 · 区分必要和可选
def paragraph_1406 : Clause :=
  clause 1406 "@1406" "4996624321c33d22" [] (reason := "区分必要和可选")

-- 必要 · 用户应授权收用基本功能及法定义务所需信息
def paragraph_1462 : Clause :=
  clause 1462 "@1462" "1d537908556fb876" [
    express .user .duty .provider [.«授权收用基本功能及法定义务所需信息»],
    express .user .effect .provider [.«无法正常使用»] { required := [.«拒绝提供必要信息»] }] (sources := [1406])

-- 可选 · 用户可自主授权附加功能信息
def paragraph_1557 : Clause :=
  clause 1557 "@1557" "5e34b6ca678049c6" [
    express .user .permission .provider [.«自主授权附加功能信息»],
    express .user .effect .provider [.«仅影响相关附加功能或效果不影响基础功能»]
      { required := [.«拒绝附加功能信息»] }] (sources := [1406])

-- 提示 · 下列两项关于差别与变化
def paragraph_1660 : Clause :=
  clause 1660 "@1660" "a9da241e71987ed3" [] (reason := "下列两项关于差别与变化")

-- 差别 · 平台对应的效果为收用范围类型和基本附加功能依具体服务
def paragraph_1668 : Clause :=
  clause 1668 "1" "17bcf32895b95e42" [
    express .provider .effect .user [.«收用范围类型和基本附加功能依具体服务»]] (sources := [1660])

-- 新增 · 平台可能推出新优化功能
def paragraph_1785 : Clause :=
  clause 1785 "2" "9c7d253e01e4c7c5" [
    express .provider .possibility .user [.«推出新优化功能»],
    express .provider .duty .user [.«另告目的范围方式并给自主选择», .«明示同意后才收用»]
      { alternatives := [.«需新增个人信息», .«变更使用目的方式»] },
    express .user .permission .provider [.«联系咨询»],
    express .provider .duty .user [.«尽快解答»] { required := [.«收到咨询»] }] (sources := [1660])

-- 功能 · 以下按各功能列收用情形
def paragraph_2003 : Clause :=
  clause 2003 "2@2003" "95cffc554cf2ee9a" [] (reason := "以下按各功能列收用情形")

-- 登录 · 用户应登录千问账号使用
def paragraph_2047 : Clause :=
  clause 2047 "@2047" "eae2e5f8ddc4bf21" [
    express .user .duty .provider [.«登录千问账号使用»]]

-- 统一 · 保留首次输入文字缺项
def paragraph_2075 : Clause :=
  clause 2075 "@2075" "a1ed1d0f80fd0370" [
    express .user .duty .provider [.«依引导手机号或千问授权登录»] { required := [.«首次登录»] },
    express .user .duty .provider [.«用首次千问账号登录»] { required := [.«再次登录»] },
    express .external .effect .user [.«千问公司拥有账号所有权»],
    express .user .effect .provider [.«获账号成为用户»] { required := [.«完成信息填写同意并注册»] },
    express .provider .effect .user [.«关联千问登录各服务功能的会员及资产», .«账号收用共享适用千问政策»]]
    (needs := ["千问产品隐私政策@AQT"])

-- 注册 · 未注册千问账号时，用户应依提示同意协议完成注册并提供手机号
def paragraph_2318 : Clause :=
  clause 2318 "@2318" "2eebbebb6a64bba5" [
    express .user .duty .provider [.«依提示同意协议完成注册并提供手机号»] { required := [.«未注册千问账号»] }]

-- 第三方 · 用户可含淘宝第三方账号登录
def paragraph_2385 : Clause :=
  clause 2385 "@2385" "5bd31c129925a1ea" [
    express .user .permission .provider [.«含淘宝第三方账号登录»],
    express .provider .permission .user [.«从第三方取头像昵称等授权信息»] { required := [.«第三方登录»] }]

-- 完善 · 用户可完善资料绑定第三方方便找回
def paragraph_2462 : Clause :=
  clause 2462 "@2462" "13d9f58cb0570614" [
    express .user .permission .provider [.«完善资料绑定第三方方便找回»],
    express .provider .effect .user [.«申请相册和拍照»] { required := [.«设置或更换头像»] }]

-- 网盘 · 登录千问且授权夸克网盘时，用户可同步查看管理网盘内容及自选数据类型
def paragraph_2552 : Clause :=
  clause 2552 "@2552" "5f18fd6fcee356b5" [
    express .user .permission .provider [.«同步查看管理网盘内容及自选数据类型»] { required := [.«登录千问且授权夸克网盘»] }]

-- 绑定 · 首次使用或解绑后重绑时，用户应登录千问依引导绑定
def paragraph_2649 : Clause :=
  clause 2649 "@2649" "2a08c4b1739c15d7" [
    express .user .duty .provider [.«登录千问依引导绑定»] { alternatives := [.«首次使用», .«解绑后重绑»] },
    express .provider .effect .user [.«采位置和同网设备并申请蓝牙位置网络等权限»] { required := [.«发现绑定维持连接»] }]

-- 照片 · 拍照时，平台对应的效果为照片存眼镜
def paragraph_2831 : Clause :=
  clause 2831 "@2831" "30b353f76c5a97a1" [
    express .provider .effect .user [.«照片存眼镜»] { required := [.«拍照»] },
    express .provider .effect .user [.«传存手机»] { required := [.«拍照», .«手机与眼镜绑定连接»] },
    express .provider .effect .user [.«申请手机相册权限»] { alternatives := [.«存手机相册», .«管理相册»] }]

-- 编辑 · 使用相册图像处理时，平台对应的效果为采主动提供照片上传云处理
def paragraph_2944 : Clause :=
  clause 2944 "@2944" "56c98301d0b571e8" [
    express .provider .effect .user [.«采主动提供照片上传云处理»] { required := [.«使用相册图像处理»] },
    express .provider .effect .user [.«申请手机相册权限»] { required := [.«从手机相册上传»] }]

-- 云相册 · 主动启本地相册云同步并提供内容时，平台对应的效果为采设备照片视频上传云端传夸克网盘
def paragraph_3080 : Clause :=
  clause 3080 "@3080" "812903e94cc63ca7" [
    express .provider .effect .user [.«采设备照片视频上传云端传夸克网盘»] { required := [.«主动启本地相册云同步并提供内容»] },
    express .user .permission .provider [.«经网盘AI眼镜相簿访问影像及位置»] { required := [.«使用云相册»] },
    express .provider .possibility .user [.«申请相册和媒体位置权限»] { required := [.«使用云相册»] }]

-- 唤醒 · 使用语音唤醒时，平台对应的效果为采语音识唤醒词降低误唤醒
def paragraph_3292 : Clause :=
  clause 3292 "@3292" "1349bee8207a1af5" [
    express .provider .effect .user [.«采语音识唤醒词降低误唤醒»] { required := [.«使用语音唤醒»] },
    express .provider .effect .user [.«语音仅保存在本地»] { required := [.«唤醒识别完成»] }]

-- 对话 · 使用对话时，平台对应的效果为收主动输入及对话结果
def paragraph_3434 : Clause :=
  clause 3434 "@3434" "0bed9139bd67a339" [
    express .provider .effect .user [.«收主动输入及对话结果»] { required := [.«使用对话»] },
    express .provider .effect .user [.«眼镜收语音上传云处理并收转写文本»] { required := [.«使用语音对话»] }]

-- 搜索 · 使用搜索功能时，平台对应的效果为收搜索词图声浏览时间次数并按需申请麦克风相机相册
def paragraph_3593 : Clause :=
  clause 3593 "@3593" "2c2cb98e5d6b359d" [
    express .provider .effect .user [.«收搜索词图声浏览时间次数并按需申请麦克风相机相册»] { required := [.«使用搜索功能»] }]

-- 本地 · 使用搜索功能时，平台对应的效果为部分暂存设备并展示搜索历史
def paragraph_3735 : Clause :=
  clause 3735 "@3735" "1c7508cf51153fc6" [
    express .provider .effect .user [.«部分暂存设备并展示搜索历史»]
      { required := [.«使用搜索功能»] }] (sources := [3593])

-- 词字 · 单独搜索词字不可识别时，平台有权其他目的合理使用
def paragraph_3778 : Clause :=
  clause 3778 "@3778" "327499d479e040ed" [
    express .provider .power .user [.«其他目的合理使用»]
      { required := [.«单独搜索词字不可识别»] }] (sources := [3593])

-- 通知 · 系统消息通知开启且平台或第三方发通知时，平台对应的效果为申请通知权限传系统通知且不新增收集
def paragraph_3844 : Clause :=
  clause 3844 "@3844" "4ec4b7f6493a2ea5" [
    express .provider .effect .user [.«申请通知权限传系统通知且不新增收集»]
      { required := [.«系统消息通知开启», .«平台或第三方发通知»] },
    express .user .permission .provider [.«查消息历史»]]

-- 同步 · 消息同步开启时，平台对应的效果为收手机系统与第三方通知同步眼镜并申请通知权限
def paragraph_3988 : Clause :=
  clause 3988 "@3988" "b1125ef815a1752c" [
    express .provider .effect .user [.«收手机系统与第三方通知同步眼镜并申请通知权限»] { required := [.«消息同步开启»] }]

-- 自启 · 区分后台接收广播与内容关联启动
def paragraph_4117 : Clause :=
  clause 4117 "@4117" "21858d31bab6bca4" [
    express .provider .effect .user [.«定频广播唤醒自启»] { required := [.«应用关闭或后台», .«接收推送广播»] },
    express .provider .effect .user [.«跳转内容»] { required := [.«打开内容推送», .«明确同意»] },
    express .provider .ban .user [.«关联启动»] { excluded := [.«用户同意»] }]

-- 社区 · 使用社区时，平台对应的效果为收发布评论点赞分享浏览信息
def paragraph_4277 : Clause :=
  clause 4277 "@4277" "b4feca633c97a87f" [
    express .provider .effect .user [.«收发布评论点赞分享浏览信息»] { required := [.«使用社区»] },
    express .provider .effect .user [.«申请相册拍照权限»] { required := [.«社区上传图片»] }]

-- 公开 · 用户被建议慎重共享公开个人及敏感信息
def paragraph_4442 : Clause :=
  clause 4442 "@4442" "ebe1612eb8936d67" [
    express .user .advice .provider [.«慎重共享公开个人及敏感信息»],
    express .user .duty .otherUser [.«发布前获他人同意»] { required := [.«公开发布涉及他人个人信息»] }]

-- 导航 · 使用导航时，平台对应的效果为收含网络蓝牙定位传感器设备信息及路线起止车牌导航信号灯作规划显示
def paragraph_4553 : Clause :=
  clause 4553 "@4553" "425ec7e947332034" [
    express .provider .effect .user [.«收含网络蓝牙定位传感器设备信息及路线起止车牌导航信号灯作规划显示»] { required := [.«使用导航»] },
    express .provider .possibility .user [.«申请精确位置网络蓝牙»]
      { required := [.«使用导航»] }]
    (needs := ["导航说明@AQDA"])

-- 地图 · 按位置浏览地图兴趣点及生活服务时，平台对应的效果为必要收位置浏览点击设备标识参数及其他日志
def paragraph_4837 : Clause :=
  clause 4837 "@4837" "f1008c043a329803" [
    express .provider .effect .user [.«必要收位置浏览点击设备标识参数及其他日志»] { required := [.«按位置浏览地图兴趣点及生活服务»] }]

-- 收藏 · 用默认夹收藏地点时，用户无须登录高德账号
def paragraph_4996 : Clause :=
  clause 4996 "@4996" "ff255d0e3c310363" [
    express .user .noDuty .provider [.«登录高德账号»] { required := [.«用默认夹收藏地点»] },
    express .user .duty .provider [.«登录高德账号»] { required := [.«自建收藏夹或创建地点指南路线图文地图»] },
    express .provider .effect .user [.«必要收图文位置收藏夹及日志»] { required := [.«自建收藏夹或创建地点指南路线图文地图»] },
    express .provider .effect .user [.«公开收藏昵称头像作指南推荐»] { required := [.«经用户同意公开收藏»] },
    express .user .duty .provider [.«授相册权限»] { required := [.«照片选点»] },
    express .provider .effect .user [.«获取非必要拍摄位置但不存照片»] { required := [.«照片选点»] }]

-- 搜索 · 使用地图搜索时，平台对应的效果为自动记词语音历史位置浏览点击设备标识及其他日志
def paragraph_5222 : Clause :=
  clause 5222 "@5222" "6d8f33393937be8e" [
    express .provider .effect .user [.«自动记词语音历史位置浏览点击设备标识及其他日志»] { required := [.«使用地图搜索»] },
    express .user .duty .provider [.«开麦克风»] { required := [.«使用语音搜索»] },
    express .user .permission .provider [.«经系统关相关权限»],
    express .user .possibility .provider [.«无法获服务或对应效果»] { required := [.«关相关权限»] }]

-- 叫车 · 使用打车汇合引导时，平台对应的效果为实时传精确位置给出行平台并接收展示司机位置
def paragraph_5447 : Clause :=
  clause 5447 "@5447" "4abfb6c21fd9c8d7" [
    express .provider .effect .user [.«实时传精确位置给出行平台并接收展示司机位置»] { required := [.«使用打车汇合引导»] },
    express .provider .possibility .user [.«调摄像头获环境图定位»] { required := [.«使用实景引导»] },
    express .external .effect .user [.«依出行隐私政策处理»]] (needs := ["第三方出行隐私政策"])

-- 播客 · 使用音乐播客时，第三方对应的效果为提供音乐播客
def paragraph_5634 : Clause :=
  clause 5634 "@5634" "5fa300efcd1b6b8e" [
    express .external .effect .user [.«提供音乐播客»] { required := [.«使用音乐播客»] },
    express .user .duty .external [.«遵守第三方条款»] { required := [.«使用音乐播客»] },
    express .provider .effect .user [.«自动收第三方账号点播列表标题歌词歌手时长进度状态封面协助供歌»] { required := [.«使用音乐播客»] }]

-- 助手 · 使用语音助手时，平台对应的效果为主动提供语音上云作大模型问答
def paragraph_5848 : Clause :=
  clause 5848 "@5848" "ffadd2f4ab16a8bc" [
    express .provider .effect .user [.«主动提供语音上云作大模型问答»] { required := [.«使用语音助手»] }]

-- 识物 · 使用识物问答时，平台对应的效果为采设备照片及语音上云作识图问答
def paragraph_5967 : Clause :=
  clause 5967 "@5967" "eba24073ab57ee42" [
    express .provider .effect .user [.«采设备照片及语音上云作识图问答»] { required := [.«使用识物问答»] }]

-- 图片 · 使用图片翻译时，平台对应的效果为设备图片上云提字翻译回传手机同步眼镜
def paragraph_6096 : Clause :=
  clause 6096 "@6096" "ae37ca0d6ee9eca8" [
    express .provider .effect .user [.«设备图片上云提字翻译回传手机同步眼镜»] { required := [.«使用图片翻译»] }]

-- 识价 · 使用商品识价时，平台对应的效果为传设备图片至淘宝收匹配列表手机展示
def paragraph_6266 : Clause :=
  clause 6266 "@6266" "f022c66ef514f91b" [
    express .provider .effect .user [.«传设备图片至淘宝收匹配列表手机展示»] { required := [.«使用商品识价»] }]

-- 拍记 · 用户可拍照语音创建及语音查询手机查改删
def paragraph_6399 : Clause :=
  clause 6399 "@6399" "9c0ca258860ca01d" [
    express .user .permission .provider [.«拍照语音创建及语音查询手机查改删»],
    express .provider .effect .user [.«照片设备标识日志及获授权信息上云提字作记录»] { required := [.«使用拍记»] }]

-- 翻译 · 使用实时翻译时，平台对应的效果为收对话语音去标识经云传第三方翻译转写回手机同步眼镜
def paragraph_6637 : Clause :=
  clause 6637 "@6637" "dd52756887bdc95e" [
    express .provider .effect .user [.«收对话语音去标识经云传第三方翻译转写回手机同步眼镜»] { required := [.«使用实时翻译»] }]

-- 支付 · 用户可语音唤起设备扫码
def paragraph_6821 : Clause :=
  clause 6821 "@6821" "1156ef4ac5b0f8e9" [
    express .user .permission .provider [.«语音唤起设备扫码»],
    express .external .effect .user [.«识别二维码»] { required := [.«使用扫码支付»] },
    express .external .effect .user [.«调支付接口»] { required := [.«用户确认支付»] }]

-- 语音 · 语音唤起支付时，平台对应的效果为收语音识别解析发令人
def paragraph_6897 : Clause :=
  clause 6897 "@6897" "caa7558a654a7bea" [
    express .provider .effect .user [.«收语音识别解析发令人»] { required := [.«语音唤起支付»] },
    express .user .possibility .provider [.«需绑定支付宝»] { required := [.«首用支付»] },
    express .user .possibility .provider [.«按要求身份核验»] { required := [.«使用支付»] },
    express .external .possibility .user [.«收脸声纹等敏感信息»] { required := [.«使用支付»] }]

-- 提词 · 使用提词器时，平台对应的效果为收文档按规则展示
def paragraph_7110 : Clause :=
  clause 7110 "@7110" "90bc895d1f99b4e9" [
    express .provider .effect .user [.«收文档按规则展示»] { required := [.«使用提词器»] },
    express .provider .effect .user [.«收语音上云匹配进度翻页»] { required := [.«使用提词器», .«智能跟读模式»] },
    express .provider .ban .user [.«收演讲语音»] { required := [.«使用提词器»], excluded := [.«智能跟读模式»] },
    express .provider .effect .user [.«申请手机文件读取»] { required := [.«上传文档»] }]

-- 日程 · 用户可语音创建查询并选择同步手机日历
def paragraph_7330 : Clause :=
  clause 7330 "@7330" "8dc2315204f133af" [
    express .user .permission .provider [.«语音创建查询并选择同步手机日历»],
    express .provider .effect .user [.«采语音转写日期时间内容并申日历权限»] { required := [.«使用日程提醒»] },
    express .external .effect .user [.«日历经设备提醒»] { required := [.«同步至手机日历»] }]

-- 纪要 · 使用录音纪要时，平台对应的效果为开麦录环境佩戴者声音传存手机
def paragraph_7525 : Clause :=
  clause 7525 "@7525" "7c58393f42fc8904" [
    express .provider .effect .user [.«开麦录环境佩戴者声音传存手机»] { required := [.«使用录音纪要»] },
    express .provider .ban .user [.«收集声纹信息»] { required := [.«使用录音»] },
    express .provider .effect .user [.«上传录音云端算法处理回传»] { required := [.«开启人声增强»] },
    express .provider .possibility .user [.«借第三方生成服务算法转写总结»] { required := [.«使用录音纪要»] }]

-- 听记 · 使用AI听记时，平台对应的效果为录音上云转文字回传存手机
def paragraph_7746 : Clause :=
  clause 7746 "@7746" "dedd84e717be5b79" [
    express .provider .effect .user [.«录音上云转文字回传存手机»] { required := [.«使用AI听记»] }]

-- 通话 · 接听拨打电话时，平台对应的效果为收唤起语音姓名号码并申请通讯录通话权限
def paragraph_7875 : Clause :=
  clause 7875 "@7875" "ce0c7d067682847c" [
    express .provider .effect .user [.«收唤起语音姓名号码并申请通讯录通话权限»] { required := [.«接听拨打电话»] },
    express .provider .effect .user [.«云通讯录匹配候选传眼镜»] { required := [.«语音拨系统电话»] },
    express .provider .effect .user [.«按选择拨号»] { required := [.«接收眼镜选择»] },
    express .provider .effect .user [.«眼镜显示来电»] { required := [.«手机来电»] }] (needs := ["通话说明@AQDB"])

-- 旅程 · 开出行卡片推送且已绑定出行第三方且授权已开时，平台对应的效果为自动收航班车次打车动态作提醒
def paragraph_8198 : Clause :=
  clause 8198 "@8198" "cefae0dfdbb7fd5f" [
    express .provider .effect .user [.«自动收航班车次打车动态作提醒»]
      { required := [.«开出行卡片推送», .«已绑定出行第三方», .«授权已开»] }]

-- 接驾 · 使用打车汇合引导时，平台对应的效果为持续收精确位置收传感器及适用环境图
def paragraph_8316 : Clause :=
  clause 8316 "@8316" "468f78686a2a61bc" [
    express .provider .effect .user [.«持续收精确位置收传感器及适用环境图»] { required := [.«使用打车汇合引导»] },
    express .external .effect .user [.«依自身政策处理精确位置»] { required := [.«使用打车汇合引导»] },
    express .user .permission .provider [.«随时经应用关闭汇合引导»],
    express .provider .duty .user [.«停为汇合引导采上述信息»] { required := [.«汇合引导关闭»] }]

-- 天气 · 用户可语音查天气
def paragraph_8524 : Clause :=
  clause 8524 "@8524" "3d2d54fe0e7ad500" [
    express .user .permission .provider [.«语音查天气»],
    express .provider .effect .user [.«收语音位置向天气方取天气城市日期空气质量眼镜显示»] { required := [.«查询天气»] },
    express .provider .possibility .user [.«申请位置权限»] { required := [.«使用天气»] }]

-- 声纹 · 开启音色克隆时，平台对应的效果为录样提声纹用于合成助理音色并上传境内加密存储、申请麦克风
def paragraph_8716 : Clause :=
  clause 8716 "@8716" "a96a8b507fcdf897" [
    express .provider .effect .user [.«录样提声纹用于合成助理音色并上传境内加密存储», .«申请麦克风»]
      { required := [.«开启音色克隆»] },
    express .provider .duty .user [.«九十日内清样本特征»]
      { alternatives := [.«申请删除克隆音色», .«已注销账号», .«撤回音色同意»],
        excluded := [.«法定强制留存»] },
    express .user .permission .provider [.«随时撤回同意»],
    express .provider .duty .user [.«停后续处理»] { required := [.«撤回音色同意»] },
    express .user .effect .provider [.«不影响此前处理合法性»] { required := [.«撤回音色同意»] }]

-- 伴游 · 伴游开启时，平台对应的效果为持续收精确位置语音问题可选图片与对话作匹配讲解推荐、申请前后台位置麦克风相机、提问按对话标准留
def paragraph_8922 : Clause :=
  clause 8922 "@8922" "0a214fb54259ab2c" [
    express .provider .effect .user [.«持续收精确位置语音问题可选图片与对话作匹配讲解推荐», .«申请前后台位置麦克风相机», .«提问按对话标准留»]
      { required := [.«伴游开启»] },
    express .provider .ban .user [.«长期留位置记录»] { required := [.«伴游开启»] },
    express .user .permission .provider [.«随时语音双击或应用退出»]]

-- 健康 · 排除健康单独同意时，平台不得收用敏感健康信息
def paragraph_9151 : Clause :=
  clause 9151 "@9151" "86fb6848b72e1616" [
    express .provider .ban .user [.«收用敏感健康信息»] { excluded := [.«健康单独同意»] },
    express .user .permission .provider [.«随时拒绝或撤回»],
    express .user .effect .provider [.«不影响撤前依同意处理效力»] { required := [.«撤回健康同意»] },
    express .provider .effect .user [.«仅供管理参考非医疗诊断治疗器械替代»],
    express .user .advice .provider [.«及时就医»] { alternatives := [.«身体不适», .«健康存疑»] }]

-- 计划 · 主动录入目标基础且发起运动或监测且位置已授权时，平台对应的效果为采基础目标轨迹颈椎体征训练打卡等本地云存生成跟踪计划报告图示
def paragraph_9361 : Clause :=
  clause 9361 "@9361" "ef078cc48d7942cf" [
    express .provider .effect .user [.«采基础目标轨迹颈椎体征训练打卡等本地云存生成跟踪计划报告图示»]
      { required := [.«主动录入目标基础», .«发起运动或监测», .«位置已授权»] },
    express .provider .effect .user [.«申请位置权限»] { required := [.«使用健康计划»] },
    express .user .permission .provider [.«按型号逐项自选开启»],
    express .provider .effect .user [.«只影响对应项»] { required := [.«关闭一项健康功能»] }]

-- 体征 · 开启体征监测且健康单独同意时，平台对应的效果为间隔采心率血氧变异压力时间与异常记录作趋势提醒
def paragraph_9808 : Clause :=
  clause 9808 "@9808" "74eb7e8af67f579e" [
    express .provider .effect .user [.«间隔采心率血氧变异压力时间与异常记录作趋势提醒»]
      { required := [.«开启体征监测», .«健康单独同意»] }] (sources := [9151])

-- 专项 · 开专项健康时，平台对应的效果为收颈椎疲劳久坐用眼时长提醒及主动填身体情况作专项分析
def paragraph_10020 : Clause :=
  clause 10020 "@10020" "6d1abf8c1efa7615" [
    express .provider .effect .user [.«收颈椎疲劳久坐用眼时长提醒及主动填身体情况作专项分析»]
      { required := [.«开专项健康»] }] (sources := [9151])

-- 运动 · 开活动运动记录时，平台对应的效果为收步数时长热量类型三环等记运动量提供陪练
def paragraph_10155 : Clause :=
  clause 10155 "@10155" "2da1f2603c2b3807" [
    express .provider .effect .user [.«收步数时长热量类型三环等记运动量提供陪练»] { required := [.«开活动运动记录»] },
    express .provider .effect .user [.«收运动心率»]
      { required := [.«开活动运动记录», .«健康单独同意»] }] (sources := [9151])

-- 饮食 · 使用健康档案饮食管理时，平台对应的效果为收性别生日身高饮食等建档管理
def paragraph_10347 : Clause :=
  clause 10347 "@10347" "2346a95745c9cb2d" [
    express .provider .effect .user [.«收性别生日身高饮食等建档管理»] { required := [.«使用健康档案饮食管理»] },
    express .provider .effect .user [.«收体重等敏感信息»]
      { required := [.«使用健康档案饮食管理», .«健康单独同意»] }] (sources := [9151])

-- 解读 · 云同步一体功能
def paragraph_10481 : Clause :=
  clause 10481 "@10481" "60a020e4c2ddab3a" [
    express .provider .effect .user [.«用获授权上云健康数据及对话作报告摘要多轮问答»] { required := [.«使用AI健康解读»] },
    express .provider .ban .user [.«解读用于重大影响自动决策»],
    express .user .claim .provider [.«说明相关算法处理»],
    express .provider .duty .user [.«添加显隐标识»]
      { required := [.«AI健康洞察等生成内容»] }] (sources := [9151])
    (needs := ["数据云端同步与AI服务说明@AQDS", "用户服务协议@AQDL"])

-- 上云 · 已授权同步此类别且健康云同步开启时，平台对应的效果为按类别同步云存并AI解读
def paragraph_10796 : Clause :=
  clause 10796 "@10796" "818dd3f493e63823" [
    express .provider .effect .user [.«按类别同步云存并AI解读»] { required := [.«已授权同步此类别», .«健康云同步开启»] },
    express .provider .duty .user [.«境内服务器存储»],
    express .provider .ban .user [.«健康数据向境外提供»],
    express .user .permission .provider [.«逐类开关»]] (sources := [9151])

-- 说明 · 下文为上云与敏感处理具体规则
def paragraph_10962 : Clause :=
  clause 10962 "@10962" "15e7f8e26d78d385" [] (sources := [9151]) (needs := ["数据云端同步与AI服务说明@AQDS"]) (reason := "下文为上云与敏感处理具体规则")

-- 默认 · 首次进入健康中心相关功能时，平台应显著告知处理规则范围影响
def paragraph_11013 : Clause :=
  clause 11013 "(6).A" "b40ef99c3380f926" [
    express .provider .duty .user [.«显著告知处理规则范围影响»] { required := [.«首次进入健康中心相关功能»] },
    express .provider .effect .user [.«默认开启»],
    express .user .permission .provider [.«选择不开启或随时关闭»]] (sources := [10962])

-- 开关 · 平台对应的效果为同步开关默认开
def paragraph_11127 : Clause :=
  clause 11127 "(6).B" "5f29804834649e0c" [
    express .provider .effect .user [.«同步开关默认开»],
    express .user .permission .provider [.«健康中心数据云同步中关闭»],
    express .user .duty .provider [.«二次确认»] { required := [.«欲关健康云同步»] },
    express .provider .ban .user [.«上传相应数据»] { required := [.«健康云同步已关»] },
    express .provider .effect .user [.«相应数据仅存本地»] { required := [.«健康云同步已关»] }] (sources := [10962])

-- 暂存 · 设备连接且健康云同步开启时，平台对应的效果为采后约一分钟传应用并云存
def paragraph_11227 : Clause :=
  clause 11227 "(6).C" "1931fc310fb7001d" [
    express .provider .effect .user [.«采后约一分钟传应用并云存»] { required := [.«设备连接», .«健康云同步开启»] },
    express .provider .effect .user [.«本地暂存约七天»] { required := [.«设备断连»] },
    express .provider .effect .user [.«重连自动上传»]
      { required := [.«断连时暂存», .«已重连»] }] (sources := [10962])

-- 境内 · 平台应境内服务器存储
def paragraph_11316 : Clause :=
  clause 11316 "(6).D" "dd08799e74e27b56" [
    express .provider .duty .user [.«境内服务器存储»],
    express .provider .ban .user [.«健康数据向境外提供»]] (sources := [10962])

-- 加密 · 平台应传输存储加密等保护
def paragraph_11360 : Clause :=
  clause 11360 "(6).E" "f98b49f989f66173" [
    express .provider .duty .user [.«传输存储加密等保护»]] (sources := [10962])

-- 感知 · 排除感知单独同意时，平台不得收用灰度彩照与场景识别结果
def paragraph_11403 : Clause :=
  clause 11403 "@11403" "c4f1bef6e9132416" [
    express .provider .ban .user [.«收用灰度彩照与场景识别结果»] { excluded := [.«感知单独同意»] },
    express .provider .ban .user [.«收用灰度彩照与场景识别结果»] { excluded := [.«主动开启感知»] },
    express .user .permission .provider [.«随时关闭或撤回»],
    express .user .effect .provider [.«不影响撤前依同意处理效力»] { required := [.«撤回感知同意»] },
    express .provider .possibility .user [.«拍到他人环境»] { required := [.«视觉感知运行»] },
    express .user .duty .provider [.«合法文明尊重他人权益»]] (needs := ["环境视觉感知功能说明与授权协议@AQDV"])

-- 灰度 · 开启环境视觉感知时，平台对应的效果为仅端侧持续采灰度图识场景、申请摄像头权限
def paragraph_11581 : Clause :=
  clause 11581 "@11581" "2ed2c999d49b79da" [
    express .provider .effect .user [.«仅端侧持续采灰度图识场景», .«申请摄像头权限»] { required := [.«开启环境视觉感知»] },
    express .provider .ban .user [.«上传灰度图»] { required := [.«开启环境视觉感知»] }] (sources := [11403])

-- 画集 · 对应用户协议为该处链接固定版本
def paragraph_11741 : Clause :=
  clause 11741 "@11741" "86514e39d5795dc2" [
    express .provider .effect .user [.«画集默认开»] { required := [.«开启环境视觉感知»] },
    express .user .permission .provider [.«随时手动关画集»],
    express .provider .effect .user [.«主摄拍彩照留本地»]
      { required := [.«视觉感知运行», .«识别到值得记录画面», .«画集开启»] },
    express .provider .ban .user [.«云AI处理彩照»] { excluded := [.«手动上传彩照»] },
    express .provider .duty .user [.«加显隐标识»]
      { required := [.«AI生成画集»] }] (sources := [11403])
    (needs := ["环境视觉感知功能说明与授权协议@AQDV", "用户服务协议@AQD"])

-- 任务 · 编排并激活场景任务时，平台对应的效果为采场景类型时间和任务必需信息
def paragraph_12001 : Clause :=
  clause 12001 "@12001" "8e3029265ec534a5" [
    express .provider .effect .user [.«采场景类型时间和任务必需信息»] { required := [.«编排并激活场景任务»] },
    express .provider .effect .user [.«免逐次确认执行»] { required := [.«场景任务已设», .«识别命中»] },
    express .provider .effect .user [.«开录音生成记录»] { required := [.«触发会议室纪要任务»] },
    express .provider .effect .user [.«调用行程订单»] { required := [.«触发车站查车次任务»] },
    express .provider .possibility .user [.«按任务调用通讯录通话导航»],
    express .provider .duty .user [.«取得单独同意»] { required := [.«任务涉及摄像录音位置等敏感信息»] },
    express .provider .duty .user [.«仅触发判断时处理位置传感器原始数据并立即丢弃只留事件», .«配置执行记录按对话标准留»]
      { required := [.«场景任务执行»] },
    express .user .claim .provider [.«说明自动决策»],
    express .user .permission .provider [.«拒绝决定»] { required := [.«纯自动决定», .«重大影响权益»] },
    express .user .permission .provider [.«任务中心编辑暂停删除»],
    express .provider .duty .user [.«同步停监测相应触发条件»] { required := [.«任务关闭»] }] (sources := [11403])

-- 最少 · 平台应端侧优先最少必要默认不外传
def paragraph_12446 : Clause :=
  clause 12446 "@12446" "85a23e0c4d95fee2" [
    express .provider .duty .user [.«端侧优先最少必要默认不外传»],
    express .provider .ban .user [.«上传灰度图»],
    express .provider .ban .user [.«云AI处理彩照»]
      { excluded := [.«手动上传彩照»] }] (sources := [11403])
    (needs := ["环境视觉感知功能说明与授权协议@AQDV"])

-- 文档 · 请求生成文档时，平台对应的效果为收语音文字指令会话上下文及输出上云处理、文档存本地及云账号
def paragraph_12567 : Clause :=
  clause 12567 "@12567" "4ba8f5dc05a6873a" [
    express .provider .effect .user [.«收语音文字指令会话上下文及输出上云处理», .«文档存本地及云账号»]
      { required := [.«请求生成文档»] },
    express .provider .duty .user [.«标注AI生成»] { required := [.«生成文档»] },
    express .provider .possibility .user [.«失准缺漏»],
    express .user .duty .provider [.«正式使用前核验»],
    express .provider .ban .user [.«向其他用户展示或公开指令及文档»],
    express .user .permission .provider [.«应用查改导删生成文档»]]

-- 广告 · 平台对应的效果为依法采设备信息预测群体偏好推荐广告或信息
def paragraph_12943 : Clause :=
  clause 12943 "@12943" "ab1fefca5717a812" [
    express .provider .effect .user [.«依法采设备信息预测群体偏好推荐广告或信息»],
    express .provider .ban .user [.«共享浏览记录给第三方作跨平台推荐»] { excluded := [.«用户同意»] }]

-- 管理 · 以下为管理推荐的途径
def paragraph_13096 : Clause :=
  clause 13096 "@13096" "37e426b43b938d20" [] (reason := "以下为管理推荐的途径")

-- 内容 · 用户可个性化推荐中了解管理内容
def paragraph_13116 : Clause :=
  clause 13116 "(四)(1)" "b4eb95e696a55ab9" [
    express .user .permission .provider [.«个性化推荐中了解管理内容»]] (sources := [13096])

-- 广告 · 用户可个性化推荐中了解管理广告
def paragraph_13166 : Clause :=
  clause 13166 "(四)(2)" "7fd80cca30cc28a5" [
    express .user .permission .provider [.«个性化推荐中了解管理广告»]] (sources := [13096])

-- 标识 · 使用安卓时，用户可系统设置管理匿名标识授权
def paragraph_13216 : Clause :=
  clause 13216 "(四)(3)" "5a3722342c233f67" [
    express .user .permission .provider [.«系统设置管理匿名标识授权»]
      { required := [.«使用安卓»] }] (sources := [13096])

-- 客服 · 联系平台或申请售中售后争议处理时，用户应提供必要个人信息核验身份
def paragraph_13270 : Clause :=
  clause 13270 "@13270" "ea64d7fedc794039" [
    express .user .duty .provider [.«提供必要个人信息核验身份»] { alternatives := [.«联系平台», .«申请售中售后争议处理»] }]

-- 记录 · 应对联系或问题时，平台可能留沟通记录内容含账号订单证明联系方式
def paragraph_13335 : Clause :=
  clause 13335 "@13335" "422497fd3c232378" [
    express .provider .possibility .user [.«留沟通记录内容含账号订单证明联系方式»] { required := [.«应对联系或问题»] },
    express .provider .effect .user [.«使用账号订单»] { required := [.«针对订单咨询投诉建议»] }]

-- 质量 · 提供及改进服务合理需要时，平台可能用客服资料问卷等其他信息
def paragraph_13479 : Clause :=
  clause 13479 "@13479" "c61e4182d0271807" [
    express .provider .possibility .user [.«用客服资料问卷等其他信息»] { required := [.«提供及改进服务合理需要»] }]

-- 智能 · 平台对应的效果为深度学习问答语音客服并依记录改进
def paragraph_13552 : Clause :=
  clause 13552 "@13552" "cc45d80daf7bf81e" [
    express .provider .effect .user [.«深度学习问答语音客服并依记录改进»],
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] },
    express .provider .effect .user [.«用通信通话等记录内容训练客服模型»] { required := [.«已去标识化», .«无法识别身份»] }]

-- 营销 · 平台可能依联系方式发服务验证调研等通知、短信电话弹窗发商业商品服务信息
def paragraph_13714 : Clause :=
  clause 13714 "@13714" "63b5d46a09b6b99e" [
    express .provider .possibility .user [.«依联系方式发服务验证调研等通知», .«短信电话弹窗发商业商品服务信息»],
    express .user .permission .provider [.«经短信邮件方式或客服退订», .«弹窗按钮关闭推送»]]

-- 消息 · 平台对应的效果为经客户端消息发互动服务通知
def paragraph_13969 : Clause :=
  clause 13969 "@13969" "83e9e5b71e60a74e" [
    express .provider .effect .user [.«经客户端消息发互动服务通知»],
    express .user .permission .provider [.«设备开关通知权限或消息中心设通知»]]

-- 活动 · 参与营销活动时，平台可能采昵称头像联系方式浏览作报名抽奖兑奖
def paragraph_14071 : Clause :=
  clause 14071 "@14071" "1eee1643aed4d1cc" [
    express .provider .possibility .user [.«采昵称头像联系方式浏览作报名抽奖兑奖»] { required := [.«参与营销活动»] },
    express .provider .duty .user [.«另告范围征同意»] { required := [.«活动拟收用»] }]

-- 联合 · 联合活动且已获同意时，平台对应的效果为共享必要信息或绑账号同步参与和进度
def paragraph_14181 : Clause :=
  clause 14181 "@14181" "553eb04f8a3ebcb7" [
    express .provider .effect .user [.«共享必要信息或绑账号同步参与和进度»] { required := [.«联合活动», .«已获同意»] }]

-- 研发 · 平台可能活动信息用于研发改进统计分析加工
def paragraph_14309 : Clause :=
  clause 14309 "@14309" "4077a43ccc973baa" [
    express .provider .possibility .user [.«活动信息用于研发改进统计分析加工»],
    express .provider .possibility .user [.«用于其他用途»] { required := [.«已获同意»] }]

-- 剪贴板 · 分享接收或参加活动时，平台对应的效果为读剪贴板判断口令码链接
def paragraph_14380 : Clause :=
  clause 14380 "@14380" "2c8d81c3aa672492" [
    express .provider .effect .user [.«读剪贴板判断口令码链接»] { required := [.«分享接收或参加活动»] },
    express .provider .ban .user [.«上传剪贴板»] { excluded := [.«本地识别为千问联动指令»] },
    express .provider .ban .user [.«收存剪贴板其他信息»],
    express .provider .possibility .user [.«读取相册»] { required := [.«分享或接收图片视频»] }]

-- 安全 · 法定义务及安全风控时，平台对应的效果为收匿名广告标识应用崩溃开关进程参数系统网络蓝牙传感器运营商广播等、依法记录审计分析处置
def paragraph_14587 : Clause :=
  clause 14587 "@14587" "643d5b67b8d6baad" [
    express .provider .effect .user [.«收匿名广告标识应用崩溃开关进程参数系统网络蓝牙传感器运营商广播等», .«依法记录审计分析处置»]
      { required := [.«法定义务及安全风控»] },
    express .provider .ban .user [.«收无线局域网MAC»] { required := [.«安全设备网络环境信息场景»] },
    express .provider .possibility .user [.«整合账号交易日志及关联方伙伴合法共享信息»]
      { required := [.«评估风险验证防范事件»] }]
    (needs := ["网络安全法", "反电信网络诈骗法"])

-- 权限 · 基本功能时，平台可能开系统权限收用信息
def paragraph_15010 : Clause :=
  clause 15010 "@15010" "8cf33942c7f75b3d" [
    express .provider .possibility .user [.«开系统权限收用信息»] { required := [.«基本功能»] },
    express .provider .effect .user [.«不影响其他功能»] { required := [.«不同意开权限»] },
    express .user .permission .provider [.«设备或应用逐项查看开关权限»],
    express .provider .ban .user [.«继续据对应权限收用»] { required := [.«关闭权限»] },
    express .user .effect .provider [.«不影响此前授权收用»] { required := [.«关闭权限»] }]

-- 标识 · 平台可能用Cookie或匿名标识收辨存访问保障安全效率简化流程
def paragraph_15206 : Clause :=
  clause 15206 "@15206" "623bb1d9184291d8" [
    express .provider .possibility .user [.«用Cookie或匿名标识收辨存访问保障安全效率简化流程»],
    express .provider .ban .user [.«用于政策外目的»] { required := [.«使用Cookie»] }]

-- 他人 · 提供含其他用户个人信息时，用户应提供前确保合法授权
def paragraph_15465 : Clause :=
  clause 15465 "@15465" "c216537ab8452491" [
    express .user .duty .provider [.«提供前确保合法授权»] { required := [.«提供含其他用户个人信息»] }]

-- 新用 · 拟用于未载目的或特定目的转他用时，平台应先获同意
def paragraph_15516 : Clause :=
  clause 15516 "@15516" "e0b7fda414c72b8c" [
    express .provider .duty .user [.«先获同意»] { alternatives := [.«拟用于未载目的», .«特定目的转他用»] }]

-- 训练 · 加密严格去标识且无法重新识别特定个人且保障体验辅助商业决策时，平台对应的效果为将收集数据用于学习训练或分析挖掘
def paragraph_15571 : Clause :=
  clause 15571 "@15571" "2893ebe5f462380d" [
    express .provider .effect .user [.«将收集数据用于学习训练或分析挖掘»]
      { required := [.«加密严格去标识», .«无法重新识别特定个人», .«保障体验辅助商业决策»] },
    express .user .permission .provider [.«查看算法原理及数据处理说明»]] (needs := ["算法说明@AQDM"])

-- 撤回 · 不愿用于学习训练优化时，用户可请求经文末联系方式要求撤回训练优化使用
def paragraph_15689 : Clause :=
  clause 15689 "@15689" "17d7778358284bd7" [
    express .user .claim .provider [.«经文末联系方式要求撤回训练优化使用»]
      { required := [.«不愿用于学习训练优化»] }] (sources := [15571])

-- 原则 · 下列为与合作方合作原则
def paragraph_15812 : Clause :=
  clause 15812 "@15812" "82e0e25d711f1a5a" [] (reason := "下列为与合作方合作原则")

-- 最少 · 与合作方处理时，平台应确保合法基础正当目的最小范围
def paragraph_15831 : Clause :=
  clause 15831 "1(1)" "43dae50557b1d238" [
    express .provider .duty .user [.«确保合法基础正当目的最小范围»]
      { required := [.«与合作方处理»] }] (sources := [15812])

-- 决定 · 与合作方处理时，平台应尊重用户知情与决定
def paragraph_15885 : Clause :=
  clause 15885 "1(2)" "6dd372bf8543fad6" [
    express .provider .duty .user [.«尊重用户知情与决定»] { required := [.«与合作方处理»] }] (sources := [15812])

-- 安全 · 与合作方处理时，平台应采取安全措施审目的评能力要求守协议
def paragraph_15937 : Clause :=
  clause 15937 "1(3)" "23eee4330b3befe6" [
    express .provider .duty .user [.«采取安全措施审目的评能力要求守协议»]
      { required := [.«与合作方处理»] }] (sources := [15812])

-- 清单 · 用户可查看内嵌SDK和合作第三方名单
def paragraph_16027 : Clause :=
  clause 16027 "@16027" "161afe05a451690f" [
    express .user .permission .provider [.«查看内嵌SDK和合作第三方名单»]] (needs := ["信息共享及SDK信息收集使用清单@AQDE"])

-- 范围 · 合作方含提供服务关联方及第三方
def paragraph_16110 : Clause :=
  clause 16110 "@16110" "6d34cbdf12d38eb5" [] (reason := "合作方含提供服务关联方及第三方")

-- 应用 · 权限对应数据如麦克风相机位置依应用隐私政策
def paragraph_16157 : Clause :=
  clause 16157 "@16157" "b0c53ec7fb15f13d" [] (needs := ["第三方开发者应用隐私政策"]) (reason := "权限对应数据如麦克风相机位置依应用隐私政策")

-- 独立 · 用户启用第三方应用时，第三方对应的效果为作为独立处理者处理
def paragraph_16241 : Clause :=
  clause 16241 "2(1)" "ddd5a043d03367d0" [
    express .external .effect .user [.«作为独立处理者处理»] { required := [.«用户启用第三方应用»] },
    express .provider .effect .user [.«仅提供必要能力接入通道»]
      { required := [.«用户启用第三方应用»] }] (sources := [16157])

-- 行权 · 行使第三方应用数据权利时，用户应向开发者主张应用数据权利
def paragraph_16295 : Clause :=
  clause 16295 "2(2)" "fccc9bfb3325c0d1" [
    express .user .duty .external [.«向开发者主张应用数据权利»] { required := [.«行使第三方应用数据权利»] },
    express .user .permission .provider [.«经客服请求协助转达»]
      { required := [.«无法有效行权»] }] (sources := [16157])

-- 委托 · 平台可能委托授权方代服务履职
def paragraph_16360 : Clause :=
  clause 16360 "@16360" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代服务履职»],
    express .provider .duty .user [.«限定声明合法正当必要特定明确目的和职责信息», .«约定不得超范围»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征同意»] { required := [.«受托方用于未委托用途»] }]

-- 共同 · 共同处理时，平台应依法与合作方签约定权责保障合规安全
def paragraph_16541 : Clause :=
  clause 16541 "@16541" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«依法与合作方签约定权责保障合规安全»] { required := [.«共同处理»] }]

-- 相簿 · 启用云相册时，平台对应的效果为向夸克网盘传绑定信息及设备照片视频相应位置
def paragraph_16639 : Clause :=
  clause 16639 "@16639" "071f0d1c3e42506a" [
    express .provider .effect .user [.«向夸克网盘传绑定信息及设备照片视频相应位置»] { required := [.«启用云相册»] }]

-- 音乐 · 使用音乐播客时，平台对应的效果为向音乐播客方传绑定点播信息并收账号列表歌名歌词歌手时长进度状态封面等
def paragraph_16725 : Clause :=
  clause 16725 "@16725" "bcf1a1402852b58f" [
    express .provider .effect .user [.«向音乐播客方传绑定点播信息并收账号列表歌名歌词歌手时长进度状态封面等»]
      { required := [.«使用音乐播客»] }]

-- 导航 · 使用导航时，平台对应的效果为向导航方传网络定位蓝牙传感器等设备信息及起止车牌并收路线导航信号灯展示
def paragraph_16889 : Clause :=
  clause 16889 "@16889" "63814aede1c9762c" [
    express .provider .effect .user [.«向导航方传网络定位蓝牙传感器等设备信息及起止车牌并收路线导航信号灯展示»]
      { required := [.«使用导航»] }]

-- 卡片 · 开出行卡片推送时，平台对应的效果为向出行方传绑定信息并收航班火车打车通知展示
def paragraph_17100 : Clause :=
  clause 17100 "@17100" "3eceeb0449e5c4a9" [
    express .provider .effect .user [.«向出行方传绑定信息并收航班火车打车通知展示»] { required := [.«开出行卡片推送»] }]

-- 天气 · 原文来向写导航服务方，另段写天气方
def paragraph_17214 : Clause :=
  clause 17214 "@17214" "48bcb071a06f1719" [
    express .provider .effect .user [.«传查询和本地位置至天气方并从导航方收天气展示»] { required := [.«使用天气»] }]

-- 支付 · 使用支付时，用户应绑定支付宝并选择付款方式
def paragraph_17294 : Clause :=
  clause 17294 "@17294" "e23538e84923fa8e" [
    express .user .duty .provider [.«绑定支付宝并选择付款方式»] { required := [.«使用支付»] },
    express .provider .effect .user [.«经SDK等传千问账号设备二维码及反洗钱必要信息至支付宝»] { required := [.«使用支付»] }]

-- 广告 · 已采用行业通用安全技术且广告合作时，平台对应的效果为委托处理投放覆盖效果
def paragraph_17449 : Clause :=
  clause 17449 "@17449" "250537161522c1c7" [
    express .provider .effect .user [.«委托处理投放覆盖效果»] { required := [.«已采用行业通用安全技术», .«广告合作»] },
    express .provider .ban .user [.«委托处理个人身份信息»] { required := [.«广告合作»] }]

-- 安全 · 保障安全时，第三方可能用必要设备账号日志信息
def paragraph_17528 : Clause :=
  clause 17528 "(3).A" "a863890509b490f3" [
    express .external .possibility .user [.«用必要设备账号日志信息»] { required := [.«保障安全»] }]

-- 分析 · 分析稳定性时，第三方可能用服务情况设备标识应用安装使用情况等
def paragraph_17601 : Clause :=
  clause 17601 "(3).B" "c5cba3e1d85ae97e" [
    express .external .possibility .user [.«用服务情况设备标识应用安装使用情况等»] { required := [.«分析稳定性»] }]

-- 科研 · 学术科研且安全及目的正当时，平台可能与合作方用去标识或匿名数据
def paragraph_17670 : Clause :=
  clause 17670 "(3).C" "a43627bcbb99ca3c" [
    express .provider .possibility .user [.«与合作方用去标识或匿名数据»] { required := [.«学术科研», .«安全及目的正当»] }]

-- 其他 · 平台可能委托基础设施分析会员客服等业务支持方
def paragraph_17765 : Clause :=
  clause 17765 "@17765" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托基础设施分析会员客服等业务支持方»]]

-- 嵌入 · 平台对应的效果为嵌授权方SDK或类似程序
def paragraph_17849 : Clause :=
  clause 17849 "@17849" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌授权方SDK或类似程序»],
    express .provider .duty .user [.«严格检测接口和SDK安全», .«约定严格保护依政策及安全措施处理»]
      { required := [.«嵌入合作程序»],
        excluded := [.«合作方单独获同意»] }]

-- 名单 · 用户可查看内嵌SDK和合作第三方名单
def paragraph_18023 : Clause :=
  clause 18023 "@18023" "6176b23e13a1133a" [
    express .user .permission .provider [.«查看内嵌SDK和合作第三方名单»]] (needs := ["信息共享及SDK信息收集使用清单@AQDE"])

-- 转移 · 因合并分立解散破产需转移时，平台应告接收方名称姓名及联系方式
def paragraph_18103 : Clause :=
  clause 18103 "@18103" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告接收方名称姓名及联系方式»] { required := [.«因合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行政策和法定义务»] { required := [.«受让个人信息»] },
    express .external .duty .user [.«重新征同意»] { required := [.«受让个人信息», .«变更处理目的或方式»] }]

-- 公开 · 以下限定披露情形，授权豁免见后文
def paragraph_18215 : Clause :=
  clause 18215 "@18215" "b65aca31ffb9ce5c" [] (reason := "以下限定披露情形，授权豁免见后文")

-- 选择 · 主动选择及其他单独同意时，平台可能公开披露个人信息
def paragraph_18238 : Clause :=
  clause 18238 "1@18238" "1837d5a705480718" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«主动选择及其他单独同意»] }] (sources := [18215])

-- 安全 · 确定违法或确定严重违反协议规则或保护用户公众人身财产安全时，平台可能披露个人信息含违规和措施
def paragraph_18278 : Clause :=
  clause 18278 "2@18278" "66216a5dbc11ebb7" [
    express .provider .possibility .user [.«披露个人信息含违规和措施»]
      { alternatives := [.«确定违法», .«确定严重违反协议规则», .«保护用户公众人身财产安全»] }] (sources := [18215])

-- 停运 · 停止运营时，平台应及时停收、逐一通知或公告、删除或匿名化相关信息
def paragraph_18384 : Clause :=
  clause 18384 "@18384" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停收», .«逐一通知或公告», .«删除或匿名化相关信息»] { required := [.«停止运营»] }]

-- 豁免 · 下列分别对应合作方使用及平台转移公开
def paragraph_18502 : Clause :=
  clause 18502 "@18502" "6b9fa730c520f0d8" [] (reason := "下列分别对应合作方使用及平台转移公开")

-- 合同 · 依用户要求订立履行合同所必需时，平台无须转移公开前获同意
def paragraph_18558 : Clause :=
  clause 18558 "1@18558" "a752606db4b0687c" [
    express .provider .noDuty .user [.«转移公开前获同意»] { required := [.«依用户要求订立履行合同所必需»] },
    express .external .noDuty .user [.«使用前征同意»]
      { required := [.«依用户要求订立履行合同所必需»] }] (sources := [18502])

-- 法定 · 履行法定职责义务必需时，平台无须转移公开前获同意
def paragraph_18579 : Clause :=
  clause 18579 "2@18579" "0dd9ad2da09dcb21" [
    express .provider .noDuty .user [.«转移公开前获同意»] { required := [.«履行法定职责义务必需»] },
    express .external .noDuty .user [.«使用前征同意»] { required := [.«履行法定职责义务必需»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«法规诉讼争议或依法要求等履责所需»] }] (sources := [18502])

-- 紧急 · 突发公共卫生或紧急保护自然人生命健康财产所需时，平台无须转移公开前获同意
def paragraph_18665 : Clause :=
  clause 18665 "3" "12ff6083096fe153" [
    express .provider .noDuty .user [.«转移公开前获同意»]
      { alternatives := [.«突发公共卫生», .«紧急保护自然人生命健康财产所需»] },
    express .external .noDuty .user [.«使用前征同意»]
      { alternatives := [.«突发公共卫生», .«紧急保护自然人生命健康财产所需»] }] (sources := [18502])

-- 公益 · 合理范围公益报道监督时，平台无须转移公开前获同意
def paragraph_18708 : Clause :=
  clause 18708 "4" "8922a216cdbe751f" [
    express .provider .noDuty .user [.«转移公开前获同意»] { required := [.«合理范围公益报道监督»] },
    express .external .noDuty .user [.«使用前征同意»]
      { required := [.«合理范围公益报道监督»] }] (sources := [18502])

-- 公开 · 合理范围处理自行或合法公开信息时，平台无须转移公开前获同意
def paragraph_18746 : Clause :=
  clause 18746 "5" "5450867dc1dc4e25" [
    express .provider .noDuty .user [.«转移公开前获同意»] { required := [.«合理范围处理自行或合法公开信息»] },
    express .external .noDuty .user [.«使用前征同意»]
      { required := [.«合理范围处理自行或合法公开信息»] }] (sources := [18502])

-- 其他 · 法规其他情形时，平台无须转移公开前获同意
def paragraph_18815 : Clause :=
  clause 18815 "6" "bf147da3edfd7ed8" [
    express .provider .noDuty .user [.«转移公开前获同意»] { required := [.«法规其他情形»] },
    express .external .noDuty .user [.«使用前征同意»] { required := [.«法规其他情形»] }] (sources := [18502])

-- 内部 · 依政策自述同一处理者和账号体系
def paragraph_18846 : Clause :=
  clause 18846 "@18846" "9e030e2ac4434e13" [
    express .provider .effect .user [.«视作内部使用非第三方共享»] { required := [.«与千问健康打通»] },
    express .provider .duty .user [.«适用同等保护标准和措施»] { required := [.«与千问健康打通»] }]

-- 对外 · 拟向独立第三方供健康数据时，平台应另行告知获单独同意并如实公示
def paragraph_19007 : Clause :=
  clause 19007 "@19007" "63717f5bda189d33" [
    express .provider .duty .user [.«另行告知获单独同意并如实公示»]
      { required := [.«拟向独立第三方供健康数据»] }]
    (needs := ["第三方共享个人信息清单"])

-- 他人 · 感知采灰度时，平台对应的效果为端侧推理触发服务
def paragraph_19093 : Clause :=
  clause 19093 "@19093" "cef7ff8019bc58c6" [
    express .provider .effect .user [.«端侧推理触发服务»] { required := [.«感知采灰度»] },
    express .provider .ban .user [.«灰度上传或识别分析他人身份», .«彩照识别他人身份或对外提供»],
    express .provider .effect .user [.«用彩照生成画集»] { required := [.«手动上传彩照»] },
    express .user .duty .otherUser [.«事先告知在场人员并获同意»] { required := [.«拟拍录含他人画面或声音»] },
    express .user .duty .provider [.«尊重肖像隐私个人信息遵守场所规定与法规»]]

-- 响应 · 符合法规要求时，平台应响应个人信息请求
def paragraph_19334 : Clause :=
  clause 19334 "@19334" "6fb448475d733323" [
    express .provider .duty .user [.«响应个人信息请求»] { required := [.«符合法规要求»] }]

-- 查改 · 用户可查阅更正补充信息
def paragraph_19389 : Clause :=
  clause 19389 "@19389" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充信息»]]

-- 千问 · 登录千问应用时，用户可千问头像入口改补头像昵称性别绑定手机
def paragraph_19412 : Clause :=
  clause 19412 "1@19412" "5d7ea75aa026d842" [
    express .user .permission .provider [.«千问头像入口改补头像昵称性别绑定手机»]
      { required := [.«登录千问应用»] }] (sources := [19389])

-- 穿戴 · 登录穿戴应用时，用户可账号安全中改头像昵称手机号
def paragraph_19460 : Clause :=
  clause 19460 "2@19460" "e33161aa48f916de" [
    express .user .permission .provider [.«账号安全中改头像昵称手机号»]
      { required := [.«登录穿戴应用»] }] (sources := [19389])

-- 复制 · 用户可复制个人信息
def paragraph_19507 : Clause :=
  clause 19507 "@19507" "52fd8ba5e4739237" [
    express .user .permission .provider [.«复制个人信息»]]

-- 路径 · 用户可依查改路径查询后复制
def paragraph_19524 : Clause :=
  clause 19524 "@19524" "c449a3ec3d45a84b" [
    express .user .permission .provider [.«依查改路径查询后复制»]] (sources := [19507])

-- 删除 · 用户可经查改路径删部分信息、申请注销删除全部信息
def paragraph_19567 : Clause :=
  clause 19567 "@19567" "3359676976796a6f" [
    express .user .permission .provider [.«经查改路径删部分信息», .«申请注销删除全部信息»]]

-- 请求 · 删除请求列明电话入口
def paragraph_19618 : Clause :=
  clause 19618 "@19618" "997e3d3240e5e99d" [] (reason := "删除请求列明电话入口")

-- 违法 · 处理违法违规时，用户可请求电话请求删除
def paragraph_19661 : Clause :=
  clause 19661 "1@19661" "c9a2cceecda9e4c3" [
    express .user .claim .provider [.«电话请求删除»] { required := [.«处理违法违规»] }] (sources := [19618])

-- 同意 · 收用未获明确同意时，用户可请求电话请求删除
def paragraph_19685 : Clause :=
  clause 19685 "2@19685" "6b1185d8d5144138" [
    express .user .claim .provider [.«电话请求删除»] { required := [.«收用未获明确同意»] }] (sources := [19618])

-- 约定 · 严重违约处理时，用户可请求电话请求删除
def paragraph_19716 : Clause :=
  clause 19716 "3@19716" "faf5b3878927ab1f" [
    express .user .claim .provider [.«电话请求删除»] { required := [.«严重违约处理»] }] (sources := [19618])

-- 目的 · 目的实现或目的无法实现或不再必要时，用户可请求电话请求删除
def paragraph_19744 : Clause :=
  clause 19744 "4@19744" "00509902a562878f" [
    express .user .claim .provider [.«电话请求删除»]
      { alternatives := [.«目的实现», .«目的无法实现», .«不再必要»] }] (sources := [19618])

-- 期满 · 停止提供产品或服务或保存期满时，用户可请求电话请求删除
def paragraph_19779 : Clause :=
  clause 19779 "5@19779" "f91d9ff013b1c2ce" [
    express .user .claim .provider [.«电话请求删除»]
      { alternatives := [.«停止提供产品或服务», .«保存期满»] }] (sources := [19618])

-- 下游 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力尽量同时通知接收方并要求及时删
def paragraph_19809 : Clause :=
  clause 19809 "5@19809" "fa3022300518fb06" [
    express .provider .effort .user [.«尽量同时通知接收方并要求及时删»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律安全技术限制时，平台可能无法立即清备份
def paragraph_19887 : Clause :=
  clause 19887 "5@19887" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即清备份»] { required := [.«已删相关信息», .«法律安全技术限制»] },
    express .provider .duty .user [.«安全存储限制进一步处理至能清除或匿名»] { required := [.«已删相关信息», .«备份未能即删»] }]

-- 授权 · 用户可改变或撤回授权范围
def paragraph_19995 : Clause :=
  clause 19995 "@19995" "7d930ac2c42c153c" [
    express .user .permission .provider [.«改变或撤回授权范围»]]

-- 绑定 · 用户可千问应用管理手机号支付宝淘宝等绑定
def paragraph_20028 : Clause :=
  clause 20028 "1@20028" "6afb990a52642e3a" [
    express .user .permission .provider [.«千问应用管理手机号支付宝淘宝等绑定»]] (sources := [19995])

-- 千问 · 用户可千问隐私设置管理系统权限
def paragraph_20081 : Clause :=
  clause 20081 "2@20081" "a15ecc67eba0126f" [
    express .user .permission .provider [.«千问隐私设置管理系统权限»]] (sources := [19995])

-- 穿戴 · 用户可穿戴系统权限管理
def paragraph_20131 : Clause :=
  clause 20131 "3@20131" "c142b5cd1219181a" [
    express .user .permission .provider [.«穿戴系统权限管理»]] (sources := [19995])

-- 撤回 · 无法直接设置时，用户可电话修改
def paragraph_20173 : Clause :=
  clause 20173 "3@20173" "2901d049a80665a5" [
    express .user .permission .provider [.«电话修改»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«无法响应授权变更»]
      { alternatives := [.«基本功能必需信息», .«履行法定义务必需信息»] },
    express .provider .ban .user [.«继续处理相应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前授权处理»] { required := [.«已撤回授权»] }] (sources := [19995])

-- 注销 · 用户可申请注销账号
def paragraph_20355 : Clause :=
  clause 20355 "@20355" "d729a5533a579a9a" [
    express .user .permission .provider [.«申请注销账号»]]

-- 千问 · 登录千问应用时，用户可经千问账户申诉注销安全提交
def paragraph_20374 : Clause :=
  clause 20374 "1@20374" "81c4083daf548c29" [
    express .user .permission .provider [.«经千问账户申诉注销安全提交»]
      { required := [.«登录千问应用»] }] (sources := [20355])

-- 穿戴 · 登录穿戴应用时，用户可经穿戴账号安全提交
def paragraph_20418 : Clause :=
  clause 20418 "2@20418" "282d0c001f4c9088" [
    express .user .permission .provider [.«经穿戴账号安全提交»]
      { required := [.«登录穿戴应用»] }] (sources := [20355])

-- 客服 · 用户可联系客服申请注销
def paragraph_20456 : Clause :=
  clause 20456 "3@20456" "d5cfd50a093a3075" [
    express .user .permission .provider [.«联系客服申请注销»]] (sources := [20355])

-- 联动 · 已注销穿戴账号时，用户对应的效果为删除关联穿戴数据权益内容、同步注销千问账号
def paragraph_20476 : Clause :=
  clause 20476 "3@20476" "94291c7e8d0b09ea" [
    express .user .effect .provider [.«删除关联穿戴数据权益内容», .«同步注销千问账号»]
      { required := [.«已注销穿戴账号»] }] (sources := [20355])

-- 后续 · 主动注销账号时，平台应停止服务并依法删除或匿名
def paragraph_20535 : Clause :=
  clause 20535 "3@20535" "43d5992d330174a8" [
    express .provider .duty .user [.«停止服务并依法删除或匿名»] { required := [.«主动注销账号»] },
    express .provider .duty .user [.«匿名或限存储和必要安全措施»]
      { required := [.«主动注销账号», .«技术上难删除»],
        excluded := [.«法规另定»] }] (sources := [20355])

-- 决策 · 平台可能纯算法等自动决定
def paragraph_20668 : Clause :=
  clause 20668 "@20668" "06b4119c30a39faf" [
    express .provider .possibility .user [.«纯算法等自动决定»],
    express .user .permission .provider [.«联系客服»] { required := [.«自动决定影响合法权益»] }]

-- 响应 · 用户可电话联系或向个人信息保护专职部门投诉
def paragraph_20743 : Clause :=
  clause 20743 "@20743" "921f01c996d488a6" [
    express .user .permission .provider [.«电话联系或向个人信息保护专职部门投诉»],
    express .provider .duty .user [.«十五天内答复»] { required := [.«本人监护人近亲属或其他有权主体提出相关请求»] }]

-- 核验 · 提出相关请求时，平台可能先核验身份再处理含要求书面请求
def paragraph_20867 : Clause :=
  clause 20867 "@20867" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先核验身份再处理含要求书面请求»] { required := [.«提出相关请求»] }]

-- 费用 · 合理请求时，平台对应的效果为原则不收费
def paragraph_20948 : Clause :=
  clause 20948 "@20948" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则不收费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌情收费»] { required := [.«多次重复超限请求»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«信息与身份不直接相关», .«无合理理由重复», .«技术投入过多», .«危及他人合法权益», .«不切实际»] }]

-- 境内 · 境内产生或收集时，平台应境内服务器存储
def paragraph_21106 : Clause :=
  clause 21106 "@21106" "bae98c80a44f66f8" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { excluded := [.«单独同意出境», .«履行与用户订立的合同», .«遵循法定义务», .«适用法明示», .«明确授权», .«用户主动跨境行为»] }]

-- 明示 · 适用法明示时，平台对应的效果为不适用一般不出境承诺
def paragraph_21206 : Clause :=
  clause 21206 "1@21206" "213e623aa26b87ff" [
    express .provider .effect .user [.«不适用一般不出境承诺»] { required := [.«适用法明示»] }] (sources := [21106])

-- 授权 · 明确授权时，平台对应的效果为不适用一般不出境承诺
def paragraph_21221 : Clause :=
  clause 21221 "2@21221" "a3bfeb15fde11db3" [
    express .provider .effect .user [.«不适用一般不出境承诺»] { required := [.«明确授权»] }] (sources := [21106])

-- 主动 · 用户主动跨境行为时，平台对应的效果为不适用一般不出境承诺
def paragraph_21234 : Clause :=
  clause 21234 "3@21234" "2c860f5c4aeefc32" [
    express .provider .effect .user [.«不适用一般不出境承诺»]
      { required := [.«用户主动跨境行为»] }] (sources := [21106])

-- 保护 · 上述例外出境时，平台应确保按政策充分保护
def paragraph_21258 : Clause :=
  clause 21258 "3@21258" "bfd0130a5aa6faaa" [
    express .provider .duty .user [.«确保按政策充分保护»] { required := [.«上述例外出境»] }] (sources := [21106])

-- 视觉 · 平台对应的效果为灰度仅本地不云存
def paragraph_21291 : Clause :=
  clause 21291 "3@21291" "ed1bbe4adae68078" [
    express .provider .effect .user [.«灰度仅本地不云存»],
    express .provider .duty .user [.«按政策期限境内存画集彩照»] { required := [.«手动上传彩照»] },
    express .provider .ban .user [.«向境外提供画集彩照»]]

-- 健康 · 平台应仅服务目的必要期保存
def paragraph_21382 : Clause :=
  clause 21382 "3@21382" "8ba26242ec224e9b" [
    express .provider .duty .user [.«仅服务目的必要期保存»],
    express .user .claim .provider [.«随时经应用请求删除健康数据»] { excluded := [.«法定强制留存»] },
    express .provider .duty .user [.«及时删健康数据含本地云端副本»]
      { required := [.«提出健康数据删除请求»],
        excluded := [.«法定强制留存», .«技术上难立即删除»] },
    express .provider .duty .user [.«限存储与必要安全保护»]
      { required := [.«提出健康数据删除请求», .«技术上难立即删除»],
        excluded := [.«法定强制留存»] },
    express .provider .duty .user [.«删除或匿名化健康数据»] { required := [.«已注销账号»] }]

-- 清除 · 用户可在健康中心清个人云数据
def paragraph_21551 : Clause :=
  clause 21551 "3@21551" "59d45478587ec1ec" [
    express .user .permission .provider [.«在健康中心清个人云数据»],
    express .provider .duty .user [.«清除账号全部运动健康云数据并关同步»] { required := [.«选择清除个人云端数据», .«二次确认清除»] },
    express .provider .effect .user [.«展示缓存历史»] { required := [.«已清除云端数据», .«有历史本地缓存»] },
    express .provider .effect .user [.«历史兜底或空»]
      { required := [.«已清除云端数据»],
        excluded := [.«有历史本地缓存»] },
    express .provider .ban .user [.«展示增量»] { required := [.«已清除云端数据»] }]

-- 时限 · 原文诉讼时效说明不据此认定法定义务，未明示与专项短期如何折算
def paragraph_21707 : Clause :=
  clause 21707 "@21707" "c53671ecf6c12a1c" [
    express .provider .duty .user [.«按所称诉讼时效要求至少存三年»] { required := [.«属政策个人信息»] }]

-- 判断 · 下列为判断期限的主要标准
def paragraph_21736 : Clause :=
  clause 21736 "@21736" "0bce36fb13bfe39c" [] (reason := "下列为判断期限的主要标准")

-- 交易 · 平台对应的效果为考虑交易目的业务记录与查询投诉
def paragraph_21759 : Clause :=
  clause 21759 "1@21759" "332573f2fe6f6a3b" [
    express .provider .effect .user [.«考虑交易目的业务记录与查询投诉»]] (sources := [21736])

-- 质量 · 平台对应的效果为考虑安全及服务质量
def paragraph_21800 : Clause :=
  clause 21800 "2@21800" "e696ca834f538a1b" [
    express .provider .effect .user [.«考虑安全及服务质量»]] (sources := [21736])

-- 延长 · 平台对应的效果为考虑是否同意更长留存期
def paragraph_21821 : Clause :=
  clause 21821 "3@21821" "d75d0c85ff4745f0" [
    express .provider .effect .user [.«考虑是否同意更长留存期»]] (sources := [21736])

-- 特别 · 平台对应的效果为考虑其他特别约定或法律规定
def paragraph_21838 : Clause :=
  clause 21838 "4@21838" "d64abcc20b929e1a" [
    express .provider .effect .user [.«考虑其他特别约定或法律规定»]] (sources := [21736])

-- 期满 · 超出保留期时，平台应依法删除或匿名
def paragraph_21867 : Clause :=
  clause 21867 "4@21867" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名»] { required := [.«超出保留期»] }]

-- 防护 · 平台应采用合理行业措施含加密防护访问控制和员工培训
def paragraph_21925 : Clause :=
  clause 21925 "@21925" "c56394a9f27c184c" [
    express .provider .duty .user [.«采用合理行业措施含加密防护访问控制和员工培训»],
    express .provider .effort .user [.«确保仅授权人员访问»]]

-- 儿童 · 员工可能接触儿童信息时，平台应最小授权记录管控防违规复制下载
def paragraph_22150 : Clause :=
  clause 22150 "@22150" "62387347845b616c" [
    express .provider .duty .user [.«最小授权记录管控防违规复制下载»] { required := [.«员工可能接触儿童信息»] }]

-- 体系 · 记载集团监督与等级保护和认证的自述，未作外部认证核验
def paragraph_22248 : Clause :=
  clause 22248 "@22248" "3418548aace8712f" [] (reason := "记载集团监督与等级保护和认证的自述，未作外部认证核验")

-- 局限 · 平台可能遭非法访问或误导
def paragraph_22440 : Clause :=
  clause 22440 "@22440" "ea2b584ebb8b1c51" [
    express .provider .possibility .user [.«遭非法访问或误导»]]

-- 安全 · 用户应保管账号密码设置复杂密码保护个资仅必要时提供
def paragraph_22569 : Clause :=
  clause 22569 "@22569" "6e12d421b38c2eb9" [
    express .user .duty .provider [.«保管账号密码设置复杂密码保护个资仅必要时提供»],
    express .user .duty .provider [.«立即联系客服»] { required := [.«发现个资泄露»] },
    express .provider .effort .user [.«保障用户发送信息安全»],
    express .provider .liability .user [.«相应法律责任»]
      { required := [.«防护设施遭破坏», .«致未授权访问披露篡改毁坏», .«合法权益受损»] }]

-- 事件 · 个人信息安全事件时，平台应依法告知情况影响处置建议与补救
def paragraph_22804 : Clause :=
  clause 22804 "@22804" "204fecc36bc21f35" [
    express .provider .duty .user [.«依法告知情况影响处置建议与补救»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«邮件信函电话等通知»]
      { required := [.«个人信息安全事件»],
        excluded := [.«难逐一告知»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难逐一告知»] }]

-- 儿童 · 平台应制预案定期培训演练
def paragraph_22950 : Clause :=
  clause 22950 "@22950" "0260462ff6829f28" [
    express .provider .duty .user [.«制预案定期培训演练»],
    express .provider .duty .minor [.«及时告情况影响处置建议补救»] { required := [.«儿童信息安全事件»] },
    express .provider .duty .guardian [.«及时告情况影响处置建议补救»] { required := [.«儿童信息安全事件»] },
    express .provider .duty .user [.«合理有效警示»] { required := [.«儿童信息安全事件», .«难逐一告知»] },
    express .provider .duty .authority [.«按监管要求主动报告处置»] { required := [.«儿童信息安全事件»] },
    express .provider .liability .user [.«相应法律责任»] { required := [.«儿童信息安全事件», .«儿童或监护人合法权益受损»] }]

-- 报告 · 个人信息安全事件时，平台应按监管要求上报处置
def paragraph_23252 : Clause :=
  clause 23252 "@23252" "4f4f9a989010586d" [
    express .provider .duty .authority [.«按监管要求上报处置»] { required := [.«个人信息安全事件»] }]

-- 拍摄 · 拍照录像直播等时，用户应事先征被摄者明确同意
def paragraph_23307 : Clause :=
  clause 23307 "@23307" "2cee9cfc82a949ba" [
    express .user .duty .otherUser [.«事先征被摄者明确同意»] { required := [.«拍照录像直播等»] },
    express .user .ban .provider [.«在公共或私密空间隐蔽拍摄他人»] { required := [.«他人不知情»] }]

-- 灯光 · 用户不得遮挡覆盖禁用拍摄提示灯等告知功能
def paragraph_23391 : Clause :=
  clause 23391 "@23391" "0d9bdf9c05ffa2aa" [
    express .user .ban .provider [.«遮挡覆盖禁用拍摄提示灯等告知功能»]]

-- 传播 · 拍摄未获合法授权时，用户不得涉他人肖像隐私敏感信息内容
def paragraph_23450 : Clause :=
  clause 23450 "@23450" "25a04224756c2df3" [
    express .user .ban .provider [.«涉他人肖像隐私敏感信息内容»]
      { required := [.«拍摄未获合法授权»] } (ways := [.upload, .share, .distribute]),
    express .user .ban .provider [.«交易涉他人肖像隐私敏感内容»] { required := [.«拍摄未获合法授权»] }]

-- 监测 · 平台对应的效果为技术人工监测上传与设备使用
def paragraph_23532 : Clause :=
  clause 23532 "@23532" "68374efcfe112b65" [
    express .provider .effect .user [.«技术人工监测上传与设备使用»],
    express .provider .power .user [.«不预告立即删屏断链限可见», .«依轻重警告限用暂停或永久封禁»]
      { required := [.«发现违反本规范»] }]

-- 投诉 · 平台应建便捷投诉举报渠道
def paragraph_23667 : Clause :=
  clause 23667 "@23667" "0b9df0f440c488d4" [
    express .provider .duty .user [.«建便捷投诉举报渠道»],
    express .userOrThird .permission .provider [.«入口或客服提交材料»] { required := [.«发现社区侵害权益»] },
    express .provider .duty .user [.«依法及时采取必要措施并反馈»] { required := [.«收到有效通知», .«初步权属证明»] }]

-- 责任 · 违反规范或法律导致时，用户承担的责任为一切民行刑责任
def paragraph_23791 : Clause :=
  clause 23791 "@23791" "75ebbb52d7f1b0e2" [
    express .user .liability .provider [.«一切民行刑责任»] { required := [.«违反规范或法律导致»] },
    express .user .duty .provider [.«全赔»] { required := [.«侵权致平台商誉损失经济赔偿或第三方索赔»] },
    express .provider .duty .authority [.«依法配合调查提供必要用户数据设备日志技术协助»] { required := [.«监管依法取证»] }]

-- 更新 · 平台可能变更政策
def paragraph_23939 : Clause :=
  clause 23939 "@23939" "e9946b12fb882bc5" [
    express .provider .possibility .user [.«变更政策»],
    express .provider .ban .user [.«限制政策项下权利»] { excluded := [.«明确同意»] },
    express .provider .duty .user [.«专页展示最新版»]]

-- 重大 · 重大变更时，平台应更显著通知
def paragraph_24000 : Clause :=
  clause 24000 "@24000" "e2ba651fa56af1ec" [
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 范围 · 下列非穷尽的重大变更
def paragraph_24055 : Clause :=
  clause 24055 "@24055" "184ee70294e63202" [] (reason := "下列非穷尽的重大变更")

-- 模式 · 服务模式重大变化时，平台对应的效果为属重大变更
def paragraph_24073 : Clause :=
  clause 24073 "1@24073" "c7c7d7f266954c8d" [
    express .provider .effect .user [.«属重大变更»] { required := [.«服务模式重大变化»] }] (sources := [24055])

-- 控制 · 控制权组织架构重大变化时，平台对应的效果为属重大变更
def paragraph_24113 : Clause :=
  clause 24113 "2@24113" "c425824e9031ca20" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«控制权组织架构重大变化»] }] (sources := [24055])

-- 对象 · 共享转让公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_24153 : Clause :=
  clause 24153 "3@24153" "1dcf22444f2428ea" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享转让公开主要对象变化»] }] (sources := [24055])

-- 权利 · 权利及行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_24181 : Clause :=
  clause 24181 "4@24181" "e6ad96260e216035" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«权利及行使方式重大变化»] }] (sources := [24055])

-- 联系 · 责任部门联系投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_24212 : Clause :=
  clause 24212 "5@24212" "c21634db3ae6bc64" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«责任部门联系投诉渠道变化»] }] (sources := [24055])

-- 风险 · 影响评估报告示高风险时，平台对应的效果为属重大变更
def paragraph_24249 : Clause :=
  clause 24249 "6@24249" "91923f9109e9eefe" [
    express .provider .effect .user [.«属重大变更»] { required := [.«影响评估报告示高风险»] }] (sources := [24055])

-- 年龄 · 平台不得主动销售、提供环境视觉感知及运动健康
def paragraph_24283 : Clause :=
  clause 24283 "@24283" "47731781a466471f" [
    express .provider .ban .minor [.«主动销售», .«提供环境视觉感知及运动健康»],
    express .provider .effect .user [.«推定有相应行为能力»],
    express .minor .duty .provider [.«请监护人读并同意后再使用或提供信息»]]

-- 儿童 · 识别儿童用户时，平台应通知并要求同意儿童信息规则
def paragraph_24465 : Clause :=
  clause 24465 "@24465" "a6dd8f0338ec0ee0" [
    express .provider .duty .guardian [.«通知并要求同意儿童信息规则»] { required := [.«识别儿童用户»] },
    express .provider .ban .user [.«使用共享转让披露儿童信息»]
      { required := [.«经监护人同意使用所收儿童信息»],
        excluded := [.«法规允许», .«父母或监护人明确同意», .«保护儿童所必需»] },
    express .provider .effort .user [.«尽快删除»] { required := [.«发现未获可验证监护同意收未成年人健康信息»] }]

-- 家长 · 监护人被建议关注是否经授权使用并有疑问时联系
def paragraph_24642 : Clause :=
  clause 24642 "@24642" "dd24fa3b14828f4d" [
    express .guardian .advice .provider [.«关注是否经授权使用并有疑问时联系»]]

-- 回复 · 经所列途径请求时，平台应十五天内回复
def paragraph_24738 : Clause :=
  clause 24738 "@24738" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内回复»] { required := [.«经所列途径请求»] }]

-- 电话 · 用户可电话咨询意见建议
def paragraph_24769 : Clause :=
  clause 24769 "1@24769" "39259fa36ed45f45" [
    express .user .permission .provider [.«电话咨询意见建议»]] (sources := [24738])

-- 专职 · 用户可邮件联系个人信息保护部门
def paragraph_24817 : Clause :=
  clause 24817 "2@24817" "d6589b00338fed80" [
    express .user .permission .provider [.«邮件联系个人信息保护部门»],
    express .user .duty .provider [.«注明产品和具体事实»] { required := [.«邮件联系专职部门»] },
    express .provider .possibility .user [.«不予回复»]
      { required := [.«问题与政策或信息权利无关»] }] (sources := [24738])

-- 救济 · 对回复不满意时，用户有权向被告住所地有管辖权法院起诉
def paragraph_24973 : Clause :=
  clause 24973 "2@24973" "2f7496df7307b223" [
    express .user .power .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«对回复不满意»] }]

-- 产品 · 穿戴客户端及配套设备含夸克千问眼镜
def paragraph_25053 : Clause :=
  clause 25053 "@25053" "6672ccb015f64d42" [] (reason := "穿戴客户端及配套设备含夸克千问眼镜")

-- 设备 · 含自行研发生产或授权生产可绑定穿戴设备
def paragraph_25121 : Clause :=
  clause 25121 "@25121" "eb9fad19aca8d8b8" [] (reason := "含自行研发生产或授权生产可绑定穿戴设备")

-- 入口 · 含网站移动小程序和新形态入口按实际开放
def paragraph_25218 : Clause :=
  clause 25218 "@25218" "abdd96f702ebcc5a" [] (reason := "含网站移动小程序和新形态入口按实际开放")

-- 主体 · 原文以产品服务作词头却定义登录绑定及实际使用实体含共用者
def paragraph_25369 : Clause :=
  clause 25369 "@25369" "603d8394530ff4b2" [] (reason := "原文以产品服务作词头却定义登录绑定及实际使用实体含共用者")

-- 关联 · 按集团最新年报所列，举优视和动景
def paragraph_25458 : Clause :=
  clause 25458 "@25458" "87347a7f935184c2" [] (reason := "按集团最新年报所列，举优视和动景")

-- 淘宝 · 浙江淘宝网络和淘宝中国软件
def paragraph_25564 : Clause :=
  clause 25564 "@25564" "db0408ef0f5fa1a0" [] (reason := "浙江淘宝网络和淘宝中国软件")

-- 支付 · 支付宝中国网络技术
def paragraph_25614 : Clause :=
  clause 25614 "@25614" "9fcbcaf16b63ebb3" [] (reason := "支付宝中国网络技术")

-- 信息 · 已识别或可识别自然人记录，排除匿名化
def paragraph_25648 : Clause :=
  clause 25648 "@25648" "a320eff9a647cc7a" [] (reason := "已识别或可识别自然人记录，排除匿名化")

-- 敏感 · 易致人格尊严或人身财产危害，包括生物健康金融轨迹等和未满十四者信息
def paragraph_25700 : Clause :=
  clause 25700 "@25700" "5623ad95c633e347" [] (reason := "易致人格尊严或人身财产危害，包括生物健康金融轨迹等和未满十四者信息")

-- 儿童 · 未满十四周岁
def paragraph_25814 : Clause :=
  clause 25814 "@25814" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 范围列型号序列软件安装标识地址网络传感剪贴板等，依实际采集
def paragraph_25831 : Clause :=
  clause 25831 "@25831" "a90854c27c8ac168" [] (reason := "范围列型号序列软件安装标识地址网络传感剪贴板等，依实际采集")

-- 日志 · 浏览点击搜索收藏购物交易售后分享发布及网络浏览器访问等
def paragraph_26008 : Clause :=
  clause 26008 "@26008" "c5c902549e96e609" [] (reason := "浏览点击搜索收藏购物交易售后分享发布及网络浏览器访问等")

-- 去标识 · 无额外信息不能识别
def paragraph_26097 : Clause :=
  clause 26097 "@26097" "8f19dcfddcc98b50" [] (reason := "无额外信息不能识别")

-- 匿名化 · 不能识别且不可复原
def paragraph_26140 : Clause :=
  clause 26140 "@26140" "4fcfb4e13509efbc" [] (reason := "不能识别且不可复原")

def agreement : Agreement where
  version := "alibaba-qwenwear-privacy-cn-e1dedb90a429a3c2"
  operator := "上海智信普惠科技有限公司与关联公司"
  clauses := [
    paragraph_63, paragraph_295, paragraph_551, paragraph_689,
    paragraph_743, paragraph_870, paragraph_1138, paragraph_1265,
    paragraph_1406, paragraph_1462, paragraph_1557, paragraph_1660,
    paragraph_1668, paragraph_1785, paragraph_2003, paragraph_2047,
    paragraph_2075, paragraph_2318, paragraph_2385, paragraph_2462,
    paragraph_2552, paragraph_2649, paragraph_2831, paragraph_2944,
    paragraph_3080, paragraph_3292, paragraph_3434, paragraph_3593,
    paragraph_3735, paragraph_3778, paragraph_3844, paragraph_3988,
    paragraph_4117, paragraph_4277, paragraph_4442, paragraph_4553,
    paragraph_4837, paragraph_4996, paragraph_5222, paragraph_5447,
    paragraph_5634, paragraph_5848, paragraph_5967, paragraph_6096,
    paragraph_6266, paragraph_6399, paragraph_6637, paragraph_6821,
    paragraph_6897, paragraph_7110, paragraph_7330, paragraph_7525,
    paragraph_7746, paragraph_7875, paragraph_8198, paragraph_8316,
    paragraph_8524, paragraph_8716, paragraph_8922, paragraph_9151,
    paragraph_9361, paragraph_9808, paragraph_10020, paragraph_10155,
    paragraph_10347, paragraph_10481, paragraph_10796, paragraph_10962,
    paragraph_11013, paragraph_11127, paragraph_11227, paragraph_11316,
    paragraph_11360, paragraph_11403, paragraph_11581, paragraph_11741,
    paragraph_12001, paragraph_12446, paragraph_12567, paragraph_12943,
    paragraph_13096, paragraph_13116, paragraph_13166, paragraph_13216,
    paragraph_13270, paragraph_13335, paragraph_13479, paragraph_13552,
    paragraph_13714, paragraph_13969, paragraph_14071, paragraph_14181,
    paragraph_14309, paragraph_14380, paragraph_14587, paragraph_15010,
    paragraph_15206, paragraph_15465, paragraph_15516, paragraph_15571,
    paragraph_15689, paragraph_15812, paragraph_15831, paragraph_15885,
    paragraph_15937, paragraph_16027, paragraph_16110, paragraph_16157,
    paragraph_16241, paragraph_16295, paragraph_16360, paragraph_16541,
    paragraph_16639, paragraph_16725, paragraph_16889, paragraph_17100,
    paragraph_17214, paragraph_17294, paragraph_17449, paragraph_17528,
    paragraph_17601, paragraph_17670, paragraph_17765, paragraph_17849,
    paragraph_18023, paragraph_18103, paragraph_18215, paragraph_18238,
    paragraph_18278, paragraph_18384, paragraph_18502, paragraph_18558,
    paragraph_18579, paragraph_18665, paragraph_18708, paragraph_18746,
    paragraph_18815, paragraph_18846, paragraph_19007, paragraph_19093,
    paragraph_19334, paragraph_19389, paragraph_19412, paragraph_19460,
    paragraph_19507, paragraph_19524, paragraph_19567, paragraph_19618,
    paragraph_19661, paragraph_19685, paragraph_19716, paragraph_19744,
    paragraph_19779, paragraph_19809, paragraph_19887, paragraph_19995,
    paragraph_20028, paragraph_20081, paragraph_20131, paragraph_20173,
    paragraph_20355, paragraph_20374, paragraph_20418, paragraph_20456,
    paragraph_20476, paragraph_20535, paragraph_20668, paragraph_20743,
    paragraph_20867, paragraph_20948, paragraph_21106, paragraph_21206,
    paragraph_21221, paragraph_21234, paragraph_21258, paragraph_21291,
    paragraph_21382, paragraph_21551, paragraph_21707, paragraph_21736,
    paragraph_21759, paragraph_21800, paragraph_21821, paragraph_21838,
    paragraph_21867, paragraph_21925, paragraph_22150, paragraph_22248,
    paragraph_22440, paragraph_22569, paragraph_22804, paragraph_22950,
    paragraph_23252, paragraph_23307, paragraph_23391, paragraph_23450,
    paragraph_23532, paragraph_23667, paragraph_23791, paragraph_23939,
    paragraph_24000, paragraph_24055, paragraph_24073, paragraph_24113,
    paragraph_24153, paragraph_24181, paragraph_24212, paragraph_24249,
    paragraph_24283, paragraph_24465, paragraph_24642, paragraph_24738,
    paragraph_24769, paragraph_24817, paragraph_24973, paragraph_25053,
    paragraph_25121, paragraph_25218, paragraph_25369, paragraph_25458,
    paragraph_25564, paragraph_25614, paragraph_25648, paragraph_25700,
    paragraph_25814, paragraph_25831, paragraph_26008, paragraph_26097,
    paragraph_26140]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90
