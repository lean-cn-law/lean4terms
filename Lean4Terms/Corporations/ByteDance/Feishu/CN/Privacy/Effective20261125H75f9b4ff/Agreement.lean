import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff

open Lean4Terms.Agreements

-- 前言 · 政策说明与适用范围
def paragraph_34 : Clause :=
  clause 34 "@34" "a3363abf7c0a2aed" [] (reason := "政策说明与适用范围")

-- 运营者 · 平台对应的效果为飞书运营主体为北京飞书及关联方
def paragraph_37 : Clause :=
  clause 37 "@37" "a5798aaa7a99a2bc" [
    express .provider .effect .user [.«飞书运营主体为北京飞书及关联方»],
    express .provider .duty .user [.«依法保护个人信息与隐私»]]

-- 简版 · 平台对应的效果为简明指引并入隐私政策
def paragraph_138 : Clause :=
  clause 138 "@138" "6df034f18ab79c39" [
    express .provider .effect .user [.«简明指引并入隐私政策»]] (needs := ["飞书隐私政策简明版"])

-- 必要性 · 开启功能或使用相关服务或组织管理需要时，平台对应的效果为收集服务管理必要信息
def paragraph_243 : Clause :=
  clause 243 "@243" "b65feb4520ae1741" [
    express .provider .effect .user [.«收集服务管理必要信息»]
      { alternatives := [.«开启功能», .«使用相关服务», .«组织管理需要»] },
    express .user .permission .provider [.«拒绝提供相关信息»] { excluded := [.«功能必需», .«法规必需», .«企业管理必需»] },
    express .provider .effect .user [.«不影响其他功能或服务»]
      { required := [.«拒绝提供»],
        excluded := [.«功能必需», .«法规必需», .«企业管理必需»] }]
    (needs := ["飞书已收集个人信息清单"])

-- 敏感权限 · 平台不得默认开启敏感权限
def paragraph_379 : Clause :=
  clause 379 "@379" "7923d47e978b0071" [
    express .provider .ban .user [.«默认开启敏感权限»],
    express .provider .ban .user [.«动用敏感权限»] { excluded := [.«明示授权»] },
    express .provider .ban .user [.«收集敏感权限信息»] { excluded := [.«具体功能需要»] },
    express .user .permission .provider [.«撤回授权»]] (needs := ["应用权限申请与使用情况说明"])

-- 范围 · 平台对应的效果为适用于飞书客户端小程序官网及SDK和API、不适用于第三方服务
def paragraph_520 : Clause :=
  clause 520 "@520" "f4141e356515b320" [
    express .provider .effect .user [.«适用于飞书客户端小程序官网及SDK和API», .«不适用于第三方服务»],
    express .user .duty .provider [.«先了解功能隐私再决定»]
      { required := [.«拟使用第三方服务»] }]
    (needs := ["第三方隐私政策"])

-- 即时告知 · 特定场景时，平台应说明收集目的范围使用方式
def paragraph_702 : Clause :=
  clause 702 "@702" "4279b4979dfd4fc1" [
    express .provider .duty .user [.«说明收集目的范围使用方式»] { required := [.«特定场景»] },
    express .provider .effect .user [.«即时告知与功能更新说明并入且同等效力»]] (needs := ["即时告知与功能更新说明"])

-- 提醒 · 用户被建议阅读并关注加粗的重要权益内容
def paragraph_812 : Clause :=
  clause 812 "@812" "43bf9e3686874221" [
    express .user .advice .provider [.«阅读并关注加粗的重要权益内容»]]

-- 目的 · 注册或使用时，平台对应的效果为按下列目的方式收集所提供授权或产生的个人信息
def paragraph_1126 : Clause :=
  clause 1126 "@1126" "374fa4cb461ee9fe" [
    express .provider .effect .user [.«按下列目的方式收集所提供授权或产生的个人信息»] { alternatives := [.«注册», .«使用»] }]

-- 账号 · 账号服务范围
def paragraph_1234 : Clause :=
  clause 1234 "1.1" "dd88db45924311f6" [] (reason := "账号服务范围")

-- 注册 · 引出创建及登录
def paragraph_1243 : Clause :=
  clause 1243 "1.1.1" "0f05dd802ff413a6" [] (reason := "引出创建及登录")

-- 账号分立 · 使用时，用户应创建统一账号
def paragraph_1255 : Clause :=
  clause 1255 "1.1.1.1" "4e7a8ea38bd69b94" [
    express .user .duty .provider [.«创建统一账号»] { required := [.«使用»] },
    express .user .permission .provider [.«创建个人或组织身份», .«绑定相同或不同凭证»],
    express .user .effect .provider [.«生成不同统一账号»] { required := [.«加入不同组织»] },
    express .user .permission .provider [.«登录使用飞书豆包豆包工作等»]
      { required := [.«账号已创建»] }]
    (needs := ["豆包飞书账号服务须知@DB"])

-- 管理数据 · 使用飞书时，用户应注册登录统一账号
def paragraph_1501 : Clause :=
  clause 1501 "1.1.1.2" "54ee4000c57245ac" [
    express .user .duty .provider [.«注册登录统一账号»] { required := [.«使用飞书»] },
    express .provider .permission .user [.«在飞书展示使用身份及管理类数据»] { required := [.«注册登录使用飞书»] }]

-- 沟通 · 即时消息和相关权限
def paragraph_1657 : Clause :=
  clause 1657 "1.2" "62fc40faf8022b1f" [] (reason := "即时消息和相关权限")

-- 消息 · 使用即时沟通时，平台对应的效果为记录消息及语音通话状态并同步所有登录设备
def paragraph_1666 : Clause :=
  clause 1666 "1.2.1" "aa33b4a2c7663740" [
    express .provider .effect .user [.«记录消息及语音通话状态并同步所有登录设备»] { required := [.«使用即时沟通»] },
    express .provider .ban .user [.«在此状态项记录通话内容»] { required := [.«使用即时沟通»] }]

-- 加急 · 用户主动发起加急时，平台对应的效果为通过注册手机号短信或电话加急
def paragraph_1770 : Clause :=
  clause 1770 "1.2.2" "e86c3493c481e3af" [
    express .provider .effect .user [.«通过注册手机号短信或电话加急»] { required := [.«用户主动发起加急»] },
    express .provider .effect .user [.«申请通讯录权限»] { required := [.«拟写入加急号码»] },
    express .provider .effect .user [.«不能保存号码但仍可收提醒并用其他功能»] { required := [.«拒绝通讯录授权»] }]

-- 保存联系人 · 保存联系人到手机时，平台对应的效果为申请通讯录权限
def paragraph_1936 : Clause :=
  clause 1936 "1.2.3" "a0237757a1d7621f" [
    express .provider .effect .user [.«申请通讯录权限»] { required := [.«保存联系人到手机»] }]

-- 位置信息 · 拟发送位置或点击收到的位置消息时，平台对应的效果为获取位置用于展示
def paragraph_1974 : Clause :=
  clause 1974 "1.2.4" "d4327ce954d588c6" [
    express .provider .effect .user [.«获取位置用于展示»] { alternatives := [.«拟发送位置», .«点击收到的位置消息»] }]

-- 联系人 · 用户可增删联系人
def paragraph_2049 : Clause :=
  clause 2049 "1.2.5" "6b27967c516102b3" [
    express .user .permission .provider [.«增删联系人»],
    express .provider .effect .user [.«创建联系人及群组列表»],
    express .provider .effect .user [.«展示组织架构»] { required := [.«授权用户»] }]

-- 好友匹配 · 管理员时，用户可通过通讯录加外部联系人
def paragraph_2117 : Clause :=
  clause 2117 "1.2.6" "6b29ea51b0cfaff9" [
    express .user .permission .provider [.«通过通讯录加外部联系人»] { required := [.«管理员»] },
    express .provider .effect .user [.«申请通讯录权限»] { required := [.«管理员从手机加外部联系人»] },
    express .provider .effect .user [.«本地展示姓名头像», .«上传邮箱电话哈希匹配好友»]
      { required := [.«管理员从手机加外部联系人», .«已授权通讯录»] },
    express .provider .ban .user [.«回传或存储姓名头像», .«超出好友匹配目的处理»] { required := [.«管理员从手机加外部联系人»] },
    express .provider .effect .user [.«仅影响相应功能»] { required := [.«拒绝提供好友匹配信息»] }]

-- 媒体权限 · 发送语音或使用语音或视频通话时，平台对应的效果为申请麦克风或摄像头权限
def paragraph_2337 : Clause :=
  clause 2337 "1.2.7" "85229460ee77716d" [
    express .provider .effect .user [.«申请麦克风或摄像头权限»] { alternatives := [.«发送语音», .«使用语音或视频通话»] },
    express .provider .effect .user [.«申请相册权限»] { alternatives := [.«发送照片», .«发送文件»] },
    express .provider .effect .user [.«申请摄像头权限»] { required := [.«扫一扫»] },
    express .provider .effect .user [.«仅影响相应功能»] { required := [.«拒绝相关权限»] },
    express .provider .possibility .user [.«调用加速度传感器»] { required := [.«横屏拍照»] }]

-- 暂存 · 已授权相册且最后文件为视频且切换聊天发送时，平台可能本地压缩缓存最后视频
def paragraph_2533 : Clause :=
  clause 2533 "1.2.8" "1f82cc07b9ae6edc" [
    express .provider .possibility .user [.«本地压缩缓存最后视频»]
      { required := [.«已授权相册», .«最后文件为视频», .«切换聊天发送»] },
    express .provider .duty .user [.«重启后删缓存»] { required := [.«已压缩缓存视频», .«重启应用»] },
    express .provider .effect .user [.«发送前临时加载图片至服务器»] { required := [.«本地选择待发图片»] },
    express .provider .duty .user [.«立即删除相关图片»]
      { required := [.«已临时加载图片»],
        alternatives := [.«取消发送», .«发送失败»] }]

-- 语音转换 · 语音转文字发送或语音加文字发送时，平台对应的效果为依所选语言服务端转写
def paragraph_2740 : Clause :=
  clause 2740 "1.2.9" "8765da5dd6578de3" [
    express .provider .effect .user [.«依所选语言服务端转写»] { alternatives := [.«语音转文字发送», .«语音加文字发送»] },
    express .provider .duty .user [.«服务端删除相应语音»] { required := [.«使用语音转写», .«取消发送»] }]

-- 纠错 · 输入消息时，平台对应的效果为阶段发送输入内容到服务端纠错
def paragraph_2829 : Clause :=
  clause 2829 "1.2.10" "362625c0f41afb12" [
    express .provider .effect .user [.«阶段发送输入内容到服务端纠错»] { required := [.«输入消息»] },
    express .provider .ban .user [.«服务端存储待发纠错内容»] { required := [.«输入消息»], excluded := [.«已发送消息»] }]

-- 听筒 · 播放语音时，平台可能调用距离传感器
def paragraph_2917 : Clause :=
  clause 2917 "1.2.11" "a2b1aa62865c2898" [
    express .provider .possibility .user [.«调用距离传感器»] { required := [.«播放语音»] }]

-- 时间 · 即时沟通跨时区且本地晚十点至次晨八点时，平台对应的效果为使用设备时区向对方展示本地时间
def paragraph_2962 : Clause :=
  clause 2962 "1.2.12" "834676019924f200" [
    express .provider .effect .user [.«使用设备时区向对方展示本地时间»]
      { required := [.«即时沟通跨时区», .«本地晚十点至次晨八点»] }]

-- 邀请 · 通过口令链接或二维码邀请外部联系人时，平台对应的效果为调用头像姓名职位组织信息、仅在本地剪贴板生成邀请、公开上述邀请资料
def paragraph_3077 : Clause :=
  clause 3077 "1.2.13" "e9dad7bb286af34b" [
    express .provider .effect .user [.«调用头像姓名职位组织信息», .«仅在本地剪贴板生成邀请», .«公开上述邀请资料»]
      { required := [.«通过口令链接或二维码邀请外部联系人»] }]

-- 日程 · 日历权限与安排
def paragraph_3188 : Clause :=
  clause 3188 "1.3" "752018ed6a06f9a6" [] (reason := "日历权限与安排")

-- 订阅 · 用户可添加安排提醒订阅日程、发送接受会议邀请
def paragraph_3197 : Clause :=
  clause 3197 "1.3.1" "84263af7e6d684fb" [
    express .user .permission .provider [.«添加安排提醒订阅日程», .«发送接受会议邀请»],
    express .user .permission .provider [.«设日程私密公开或限定公开»] { required := [.«日程控制方»] }]

-- 协调 · 参会者跨时区时，平台对应的效果为用设备时区展示当地时间
def paragraph_3307 : Clause :=
  clause 3307 "1.3.2" "23f8084926ffd2cc" [
    express .provider .effect .user [.«用设备时区展示当地时间»] { required := [.«参会者跨时区»] }]

-- 会议室 · 安排会议并添加会议室时，平台对应的效果为按预订历史排序可用会议室
def paragraph_3371 : Clause :=
  clause 3371 "1.3.3" "3f86091d44cf7eae" [
    express .provider .effect .user [.«按预订历史排序可用会议室»] { required := [.«安排会议并添加会议室»] }]

-- 日历 · 拟同步设备日程时，用户应授权日历
def paragraph_3436 : Clause :=
  clause 3436 "1.3.4" "aea6bc040e31f47b" [
    express .user .duty .provider [.«授权日历»] { required := [.«拟同步设备日程»] },
    express .provider .effect .user [.«无法同步但其他日历功能保留»]
      { required := [.«拟同步设备日程»],
        excluded := [.«已授权日历»] }]

-- 地点 · 添加日程地点时，平台对应的效果为申请地理位置权限
def paragraph_3509 : Clause :=
  clause 3509 "1.3.5" "3f9c55e6f9ee111f" [
    express .provider .effect .user [.«申请地理位置权限»] { required := [.«添加日程地点»] }]

-- 云文件 · 个人控制与协作信息
def paragraph_3553 : Clause :=
  clause 3553 "1.4" "27213dc135f6d095" [] (reason := "个人控制与协作信息")

-- 新建 · 用户可新建或上传云文件
def paragraph_3561 : Clause :=
  clause 3561 "1.4.1" "5dab0c6e1171482a" [
    express .user .permission .provider [.«新建或上传云文件»],
    express .provider .effect .user [.«服务端存储文件»] { required := [.«云空间新建或上传»] }]

-- 访问记录 · 可识别历史、汇总和管理日志分开
def paragraph_3603 : Clause :=
  clause 3603 "1.4.2" "8c2cf398ee9f7918" [
    express .user .permission .provider [.«多人同时查看编辑云文档», .«设置权限», .«关闭展示访问记录»],
    express .user .permission .provider [.«查看创建协作及统计信息»] { alternatives := [.«所有者», .«协作者»] },
    express .otherUser .effect .provider [.«无法查看本人访问记录»] { required := [.«本人关闭访问展示»] },
    express .user .effect .provider [.«无法查看自己文件中他人访问记录»] { required := [.«本人关闭访问展示»] },
    express .provider .effect .user [.«访问仍计入总数»] { required := [.«本人关闭访问展示»] },
    express .user .effect .provider [.«文档信息中无法看访问记录»] { required := [.«管理员已关闭访问记录»] },
    express .provider .effect .user [.«展示姓名头像及发布内容»]
      { alternatives := [.«发布文档», .«编辑文档», .«评论文档»] }]

-- 管理日志 · 分享文档或创建文档副本或下载文档或浏览文档或变更文档权限时，平台对应的效果为记录操作并展示给文档管理者
def paragraph_3890 : Clause :=
  clause 3890 "1.4.3" "a0227e015a72d46c" [
    express .provider .effect .user [.«记录操作并展示给文档管理者»]
      { alternatives := [.«分享文档», .«创建文档副本», .«下载文档», .«浏览文档», .«变更文档权限»] }]

-- 表格电话 · 填写表格电话时，用户可手动或跳转选择联系人
def paragraph_3943 : Clause :=
  clause 3943 "1.4.4" "b45cf7fac9bc405e" [
    express .user .permission .provider [.«手动或跳转选择联系人»] { required := [.«填写表格电话»] },
    express .provider .ban .user [.«申请通讯录权限», .«存其他通讯录内容», .«用于其他目的»] { required := [.«表格选取联系人»] },
    express .provider .effect .user [.«仅读取存储指定姓名电话»] { required := [.«表格选取联系人»] }]

-- 表格位置 · 通过定位编辑位置字段时，平台对应的效果为申请地理位置权限、协助展示当前位置
def paragraph_4089 : Clause :=
  clause 4089 "1.4.5" "ad05a662cb773ad4" [
    express .provider .effect .user [.«申请地理位置权限», .«协助展示当前位置»] { required := [.«通过定位编辑位置字段»] }]

-- 音视频 · 会议录音与说话人处理
def paragraph_4164 : Clause :=
  clause 4164 "1.5" "a004f2aa7e5b27b2" [] (reason := "会议录音与说话人处理")

-- 妙记 · 用户可会议录制或录音上传后转写
def paragraph_4174 : Clause :=
  clause 4174 "1.5.1" "4ccc2aa9ca49d655" [
    express .user .permission .provider [.«会议录制或录音上传后转写»],
    express .provider .effect .user [.«按系统权限录制系统及麦克风音频»] { required := [.«妙记录制»] },
    express .provider .effect .user [.«按发言账号区分»] { required := [.«会议内录制»] },
    express .provider .effect .user [.«按声纹特征聚类»]
      { required := [.«妙记»],
        alternatives := [.«单独录音», .«上传音视频», .«会议室多人»] },
    express .provider .effect .user [.«依声纹增强发言并抑制噪声»]
      { required := [.«会议发言»] }]
    (needs := ["声纹识别服务隐私声明"])

-- 匿名 · 妙记声纹处理时，平台对应的效果为相关声纹匿名且不关联身份
def paragraph_4504 : Clause :=
  clause 4504 "1.5.1.a" "b421ea2399c687d3" [
    express .provider .effect .user [.«相关声纹匿名且不关联身份»]
      { required := [.«妙记声纹处理»] }] (sources := [4174])

-- 精度 · 妙记声纹处理时，平台对应的效果为仅限文件内人声相对区分
def paragraph_4532 : Clause :=
  clause 4532 "1.5.1.b" "0a970741badc2ff0" [
    express .provider .effect .user [.«仅限文件内人声相对区分»]
      { required := [.«妙记声纹处理»] }] (sources := [4174])

-- 删除 · 妙记声纹处理且完成说话人区分时，平台应自动删除声纹特征
def paragraph_4608 : Clause :=
  clause 4608 "1.5.1.c" "445a8313124191f8" [
    express .provider .duty .user [.«自动删除声纹特征»] { required := [.«妙记声纹处理», .«完成说话人区分»] },
    express .provider .ban .user [.«保留备份声纹特征»]
      { required := [.«妙记声纹处理», .«完成说话人区分»] }] (sources := [4174])

-- 放弃上传 · 用户不同意声纹处理或说话人不同意声纹处理时，用户可不使用上传功能
def paragraph_4695 : Clause :=
  clause 4695 "1.5.2" "1609b4b08358e785" [
    express .user .permission .provider [.«不使用上传功能»]
      { alternatives := [.«用户不同意声纹处理», .«说话人不同意声纹处理»] },
    express .provider .effect .user [.«不影响直接会议录制并用妙记»] { required := [.«不使用上传»] }]

-- 组织配置 · 授权用户时，组织有权配置妙记
def paragraph_4805 : Clause :=
  clause 4805 "1.5.3" "52c24e627e029026" [
    express .organization .power .user [.«配置妙记»] { required := [.«授权用户»] },
    express .provider .effect .user [.«内部会议录制均适用妙记»] { required := [.«授权用户», .«管理员开启», .«内部会议录制»] }]

-- 录制归属 · 已开启会议录制时，平台对应的效果为存储录制及转录内容
def paragraph_4875 : Clause :=
  clause 4875 "1.5.4" "526e78ab0ee21808" [
    express .provider .effect .user [.«存储录制及转录内容»] { required := [.«已开启会议录制»] },
    express .user .effect .provider [.«主持人为文件所有者»] { required := [.«已开启会议录制»] },
    express .user .permission .otherUser [.«共享给参会或相关人员»] { required := [.«已开启会议录制», .«主持人»] },
    express .user .duty .provider [.«了解含事前同意在内的法律责任»] { required := [.«主持人»] },
    express .provider .disclaimer .user [.«使用录制功能及内容责任»],
    express .user .advice .provider [.«告知主持人并拒绝录制»] { required := [.«参会人», .«不愿被录制»] }]

-- 虚拟形象 · 会议使用虚拟形象时，平台对应的效果为本地使用面部特征、依操作工具调用加速度传感器
def paragraph_5056 : Clause :=
  clause 5056 "1.5.5" "2d2968d1f114461b" [
    express .provider .effect .user [.«本地使用面部特征», .«依操作工具调用加速度传感器»] { required := [.«会议使用虚拟形象»] },
    express .provider .ban .user [.«回传存储另用或对外提供面部信息»]
      { required := [.«会议使用虚拟形象»],
        excluded := [.«另有明确说明且同意»] }]

-- 听筒会议 · 听筒视频会议时，平台可能调用距离传感器
def paragraph_5221 : Clause :=
  clause 5221 "1.5.6" "07d7e7049321145c" [
    express .provider .possibility .user [.«调用距离传感器»] { required := [.«听筒视频会议»] }]

-- 录音定位 · 单独录音且已同意时，平台对应的效果为申请地理位置权限
def paragraph_5273 : Clause :=
  clause 5273 "1.5.7" "7db5b4882ffee87c" [
    express .provider .effect .user [.«申请地理位置权限»] { required := [.«单独录音», .«已同意»] }]

-- 人名标注 · 使用录音服务时，用户可手动标说话人、修改或确认推荐
def paragraph_5324 : Clause :=
  clause 5324 "1.5.8" "31a0b8a9b062eac9" [
    express .user .permission .provider [.«手动标说话人», .«修改或确认推荐»] { required := [.«使用录音服务»] },
    express .provider .possibility .user [.«依转写及参会搜索信息推荐标注»] { required := [.«使用录音服务»] },
    express .provider .effect .user [.«依确认或修改标注», .«将音频聚类与标注绑定»] { required := [.«本人标注或确认»] },
    express .provider .effect .user [.«自动匹配标注»] { required := [.«已有有效标注», .«后续同来源且声音特征相同»] }]

-- 特征 · 本人标注或确认时，平台对应的效果为只提取区分用声音特征并与标注关联
def paragraph_5625 : Clause :=
  clause 5625 "1.5.8.a" "7c03f14e8857f370" [
    express .provider .effect .user [.«只提取区分用声音特征并与标注关联»]
      { required := [.«本人标注或确认»] }] (sources := [5324])

-- 用途 · 本人标注或确认时，平台对应的效果为仅供本人及获授权协作者查看编辑
def paragraph_5670 : Clause :=
  clause 5670 "1.5.8.b" "27e5c85c90ff2695" [
    express .provider .effect .user [.«仅供本人及获授权协作者查看编辑»] { required := [.«本人标注或确认»] },
    express .provider .ban .user [.«对外提供标注及关联音频聚类»] { required := [.«本人标注或确认»] },
    express .user .liability .provider [.«对标注内容负责»]
      { required := [.«本人标注或确认»] }] (sources := [5324])

-- 停止匹配 · 使用录音服务时，用户可随时删改录音标注
def paragraph_5732 : Clause :=
  clause 5732 "1.5.8.c" "3ae727a8b9cd0533" [
    express .user .permission .provider [.«随时删改录音标注»] { required := [.«使用录音服务»] },
    express .provider .effect .user [.«停止依据该标注自动匹配»] { required := [.«已删除该标注»] },
    express .user .permission .provider [.«批量清除既有自动标注»]
      { required := [.«已有自动标注»] }] (sources := [5324])

-- 特征存续 · 录音标注处理时，平台应最小必要且仅服务所需期限留存
def paragraph_5789 : Clause :=
  clause 5789 "1.5.8.d" "8bf32805e87c0028" [
    express .provider .duty .user [.«最小必要且仅服务所需期限留存»] { required := [.«录音标注处理»] },
    express .provider .duty .user [.«去标识化或删除相关音频及特征»]
      { required := [.«录音标注处理»],
        alternatives := [.«期限届满», .«主动删除»] }] (sources := [5324])

-- 授权 · 涉及第三人说话人时，用户应保证获得合法授权
def paragraph_5844 : Clause :=
  clause 5844 "1.5.8.e" "7290defaa72f0b09" [
    express .user .duty .provider [.«保证获得合法授权»] { required := [.«涉及第三人说话人»] }] (sources := [5324])

-- 同传 · 参会人开启同传时，平台对应的效果为实时处理语音识别翻译输出同传
def paragraph_5870 : Clause :=
  clause 5870 "1.5.9" "74e18d7bc243bd34" [
    express .provider .effect .user [.«实时处理语音识别翻译输出同传»] { required := [.«参会人开启同传»] },
    express .provider .ban .user [.«识别认证区分身份», .«留存声音特征», .«输出或存储可复用声纹», .«留存同传音频»]
      { required := [.«当次会议音色模拟»] }]

-- 录音同意 · 使用录音功能时，用户应确保录音合法合规、限定正当必要业务目的、避免超范围录制传播公开
def paragraph_6116 : Clause :=
  clause 6116 "1.5.10" "c4efa24a89fe2096" [
    express .user .duty .provider [.«确保录音合法合规», .«限定正当必要业务目的», .«避免超范围录制传播公开»]
      { required := [.«使用录音功能»] },
    express .user .duty .otherUser [.«事前依法取得充分明确有效同意»] { alternatives := [.«录制他人», .«采集相关信息»] },
    express .user .duty .provider [.«额外告知同意等»]
      { required := [.«使用录音功能»],
        alternatives := [.«涉及未成年人», .«涉及敏感信息», .«法定其他情形»] },
    express .user .liability .provider [.«自负录音告知同意合法性授权和传播责任»] { required := [.«使用录音功能»] }]

-- 邮箱 · 邮箱及客户端
def paragraph_6385 : Clause :=
  clause 6385 "1.6" "f79794e173d7551c" [] (reason := "邮箱及客户端")

-- 邮件 · 使用邮箱时，平台对应的效果为存储联系人邮箱内容附件等、辅助识别垃圾或不当邮件
def paragraph_6394 : Clause :=
  clause 6394 "1.6.1" "baaf2d5629d789b6" [
    express .provider .effect .user [.«存储联系人邮箱内容附件等», .«辅助识别垃圾或不当邮件»] { required := [.«使用邮箱»] },
    express .user .ban .provider [.«私人用途使用企业邮箱»] { required := [.«管理员分配企业邮箱»] }]

-- 互动 · 发布及相关数据
def paragraph_6585 : Clause :=
  clause 6585 "1.7" "d49e2eb4e50060d9" [] (reason := "发布及相关数据")

-- 发布 · 用户可经提供的功能发布信息
def paragraph_6597 : Clause :=
  clause 6597 "1.7.1" "78166df95f80222f" [
    express .user .permission .provider [.«经提供的功能发布信息»],
    express .provider .effect .user [.«展示姓名头像及发布内容»] { required := [.«发布信息»] }]

-- 媒体 · 拍摄发布图片视频或直播时，平台对应的效果为按功能请求相机相册麦克风权限
def paragraph_6673 : Clause :=
  clause 6673 "1.7.2" "dfa3e687145cc737" [
    express .provider .effect .user [.«按功能请求相机相册麦克风权限»] { alternatives := [.«拍摄发布图片视频», .«直播»] },
    express .provider .effect .user [.«仅影响相应功能»] { required := [.«拒绝媒体权限»] }]

-- 互动日志 · 点击浏览评论收藏下载获赞分享等时，平台对应的效果为记录相应互动
def paragraph_6766 : Clause :=
  clause 6766 "1.7.3" "5bb81e61cce7e951" [
    express .provider .effect .user [.«记录相应互动»] { required := [.«点击浏览评论收藏下载获赞分享等»] }]

-- 翻译 · 使用翻译时，平台对应的效果为上传相应内容至服务器
def paragraph_6824 : Clause :=
  clause 6824 "1.7.4" "04fee174eac8e21d" [
    express .provider .effect .user [.«上传相应内容至服务器»] { required := [.«使用翻译»] }]

-- 敏感提示 · 含本人或他人个人信息时，用户被建议谨慎决定是否共享公开
def paragraph_6883 : Clause :=
  clause 6883 "1.7.5" "83b5020d915f1b60" [
    express .user .advice .provider [.«谨慎决定是否共享公开»] { required := [.«含本人或他人个人信息»] }]

-- 交易 · 使用红包或开通或选购应用时，平台对应的效果为获取交易订单用于展示管理
def paragraph_6978 : Clause :=
  clause 6978 "1.7.6" "7a4c80bcaedafd04" [
    express .provider .effect .user [.«获取交易订单用于展示管理»] { alternatives := [.«使用红包», .«开通或选购应用»] }]

-- 搜索 · 历史与图片
def paragraph_7046 : Clause :=
  clause 7046 "1.8" "0a500e814cfa9054" [] (reason := "历史与图片")

-- 历史 · 使用搜索时，平台对应的效果为收集搜索词与日志、关键词设备和服务端存储
def paragraph_7053 : Clause :=
  clause 7053 "1.8.1" "fc3ac4c6faf1d029" [
    express .provider .effect .user [.«收集搜索词与日志», .«关键词设备和服务端存储»] { required := [.«使用搜索»] },
    express .user .permission .provider [.«查看删除本设备和服务端搜索词历史»]]

-- 图片 · 群聊图片时，平台对应的效果为处理群聊图片文字特征用于提速
def paragraph_7168 : Clause :=
  clause 7168 "1.8.2" "8622e7f9e0b8b8af" [
    express .provider .effect .user [.«处理群聊图片文字特征用于提速»] { required := [.«群聊图片»] },
    express .provider .ban .user [.«关联身份另用或对外提供图片分析结果»] { required := [.«群聊图片»] }]

-- 打卡 · 依组织设置区分
def paragraph_7292 : Clause :=
  clause 7292 "1.9" "1bc43df1bb89929f" [] (reason := "依组织设置区分")

-- 生物打卡 · 授权用户打卡且企业启用人脸或指纹时，平台对应的效果为依企业指示用照片或指纹作基准并比对
def paragraph_7299 : Clause :=
  clause 7299 "1.9.1" "a7162e5cf4a68be4" [
    express .provider .effect .user [.«依企业指示用照片或指纹作基准并比对»]
      { required := [.«授权用户打卡», .«企业启用人脸或指纹»] },
    express .provider .effect .user [.«仅影响人脸和指纹打卡»] { required := [.«拒绝生物打卡信息»] },
    express .provider .effect .user [.«按企业指示留存照片及面部特征»] { required := [.«企业启用人脸打卡»] },
    express .provider .ban .user [.«向第三方提供相关数据»] { required := [.«生物打卡»] }]

-- 定位打卡 · 授权用户打卡，启用GPS打卡或启用无线网络打卡或启用蓝牙打卡时，平台对应的效果为按指示获取GPS
def paragraph_7559 : Clause :=
  clause 7559 "1.9.2" "015cbb41d9d972c7" [
    express .provider .effect .user [.«按指示获取GPS»]
      { required := [.«授权用户打卡»],
        alternatives := [.«启用GPS打卡», .«启用无线网络打卡», .«启用蓝牙打卡»] },
    express .provider .effect .user [.«获取无线接入点»] { required := [.«授权用户打卡», .«启用无线网络打卡»] },
    express .provider .effect .user [.«获取蓝牙信息»] { required := [.«授权用户打卡», .«启用蓝牙打卡»] }]

-- 防作弊 · 企业开启防作弊时，平台对应的效果为设备端比对并按指示仅获取是否存在结果
def paragraph_7690 : Clause :=
  clause 7690 "1.9.3" "86d06543c8000be1" [
    express .provider .effect .user [.«设备端比对并按指示仅获取是否存在结果»] { required := [.«企业开启防作弊»] },
    express .provider .ban .user [.«获取软件安装列表», .«上传软件安装列表»] { required := [.«企业开启防作弊»] }]

-- 人工智能 · 输入输出和第三方
def paragraph_7799 : Clause :=
  clause 7799 "1.10" "682da92961714749" [] (reason := "输入输出和第三方")

-- 任务范围 · 使用飞书AI时，平台对应的效果为依指令及有权处理内容返回结果
def paragraph_7813 : Clause :=
  clause 7813 "1.10.1" "ebe9d23fc952a053" [
    express .provider .effect .user [.«依指令及有权处理内容返回结果»] { required := [.«使用飞书AI»] },
    express .provider .possibility .user [.«生成内容或完成事件»] { required := [.«使用飞书AI»] }]

-- 输出反馈 · 本条只明确授权用户匿名化
def paragraph_8082 : Clause :=
  clause 8082 "1.10.2" "610e87527c2d17e1" [
    express .user .permission .provider [.«对输出点赞点踩提交反馈»],
    express .provider .effect .user [.«收集反馈和相关输入输出改进功能»] { required := [.«主动提交AI反馈»] },
    express .provider .duty .user [.«匿名化反馈涉及的个人信息»] { required := [.«主动提交AI反馈», .«含授权用户个人信息»] },
    express .user .advice .provider [.«不主动反馈»] { required := [.«不愿反馈用于改进»] }]

-- 外部智能 · 选择第三方AI服务时，平台对应的效果为向相应第三方传输调用数据
def paragraph_8213 : Clause :=
  clause 8213 "1.10.3" "79abfa53b3a46906" [
    express .provider .effect .external [.«向相应第三方传输调用数据»] { required := [.«选择第三方AI服务»] },
    express .user .advice .provider [.«不使用明确标注的第三方服务»]
      { required := [.«不希望传输»] }]
    (needs := ["第三方隐私政策"])

-- 自建应用 · 自建发布供他人使用或集成自有应用时，用户承担的责任为自负产品及最终用户数据处理责任
def paragraph_8381 : Clause :=
  clause 8381 "1.10.4" "fe34f0ffd0881f03" [
    express .user .liability .provider [.«自负产品及最终用户数据处理责任»]
      { alternatives := [.«自建发布供他人使用», .«集成自有应用»] },
    express .provider .disclaimer .user [.«对自建产品运营及处理行为的处理者责任»]
      { alternatives := [.«自建发布供他人使用», .«集成自有应用»] },
    express .provider .power .user [.«限制功能冻结注销收回账号», .«拒按指令处理最终用户数据»]
      { required := [.«自建发布或集成»],
        alternatives := [.«违法违规», .«收到个人或第三方投诉»] },
    express .user .liability .provider [.«承担相应处置责任»] { required := [.«自建产品遭处置»] }]

-- 接入模型 · 接入第三方模型时，平台对应的效果为仅提供技术对接通道
def paragraph_8661 : Clause :=
  clause 8661 "1.10.5" "0f3ee51b28068340" [
    express .provider .effect .user [.«仅提供技术对接通道»] { required := [.«接入第三方模型»] },
    express .provider .disclaimer .user [.«模型资质合规内容安全稳定保证»] { required := [.«接入第三方模型»] },
    express .provider .possibility .user [.«获取接入配置信息»] { required := [.«接入第三方模型»] },
    express .provider .power .user [.«无预告处置接入通道»]
      { required := [.«违规自定义模型»],
        alternatives := [.«法规依据», .«合规风控», .«监管要求»] },
    express .provider .disclaimer .user [.«相应处置损失»] { required := [.«违规模型通道被处置»] }]

-- 应用搭建 · aPaaS
def paragraph_8888 : Clause :=
  clause 8888 "1.11" "4b04d0998ba2fe3a" [] (reason := "aPaaS")

-- 可视化 · 用户可使用可视化编辑器搭建应用系统
def paragraph_8902 : Clause :=
  clause 8902 "1.11@8902" "0dcba75a3124eb46" [
    express .user .permission .provider [.«使用可视化编辑器搭建应用系统»]]

-- 智能开发 · aily平台
def paragraph_8947 : Clause :=
  clause 8947 "1.12" "ff92a83cd30eb112" [] (reason := "aily平台")

-- 发布 · 用户可开发智能应用发布到多渠道并集成企业系统
def paragraph_8959 : Clause :=
  clause 8959 "1.12.1" "5a8e506a31a3e672" [
    express .user .permission .provider [.«开发智能应用发布到多渠道并集成企业系统»]]

-- 伙伴 · 用户可在飞书使用智能伙伴、通过平台管理伙伴权限
def paragraph_9098 : Clause :=
  clause 9098 "1.12.2" "a928bdd44121d516" [
    express .user .permission .provider [.«在飞书使用智能伙伴», .«通过平台管理伙伴权限»],
    express .provider .ban .user [.«伙伴处理数据»] { excluded := [.«主动发起指令»] },
    express .provider .ban .user [.«伙伴处理数据»] { excluded := [.«伙伴获相应访问操作权限»] },
    express .provider .ban .user [.«伙伴处理数据»] { excluded := [.«用户有处理权限»] }]

-- 团队 · 用户可创建团队智能伙伴、添加组织内协作者、设置可访问知识库
def paragraph_9244 : Clause :=
  clause 9244 "1.12.3" "fac13cebb2285a41" [
    express .user .permission .provider [.«创建团队智能伙伴», .«添加组织内协作者», .«设置可访问知识库»],
    express .user .permission .provider [.«将伙伴加到指定群聊»]
      { required := [.«伙伴已发布», .«有权限»],
        alternatives := [.«创建者», .«协作者»] },
    express .provider .effect .user [.«处理入群后消息文档用于群内任务»] { required := [.«伙伴入群»] }]

-- 交互 · 创建或接入自定义智能体应用工作流时，平台对应的效果为收集输入输出
def paragraph_9419 : Clause :=
  clause 9419 "1.12.4" "b0c98c5db06c1937" [
    express .provider .effect .user [.«收集输入输出»] { required := [.«创建或接入自定义智能体应用工作流»] },
    express .provider .ban .user [.«超出交互调用目的处理»] { required := [.«创建或接入自定义智能体应用工作流»] }]

-- 技能 · 用户可上传查看下载安装管理使用技能
def paragraph_9539 : Clause :=
  clause 9539 "1.12.5" "9d229fc109fcd848" [
    express .user .permission .provider [.«上传查看下载安装管理使用技能»],
    express .provider .effect .user [.«收集技能资源元数据和访问操作数据»]
      { required := [.«使用技能市场»] }]
    (needs := ["飞书aily技能市场服务规则"])

-- 第三方智能体 · 用户可接入管理外部智能体
def paragraph_9713 : Clause :=
  clause 9713 "1.12.6" "68354675bd4aa61b" [
    express .user .permission .provider [.«接入管理外部智能体»],
    express .provider .effect .user [.«收集身份配置配对状态设备绑定技能用于通信管理»] { required := [.«接入第三方智能体»] },
    express .provider .duty .user [.«删除相应数据»] { required := [.«删除接入的智能体»] },
    express .provider .effect .user [.«收集输入输出实现交互»] { required := [.«与第三方智能体协作»] },
    express .external .effect .provider [.«依输入独立执行任务»] { required := [.«与第三方智能体协作»] },
    express .user .advice .provider [.«关注外部处理声明»] { required := [.«与第三方智能体协作»] },
    express .user .duty .provider [.«自主决定是否协作»],
    express .user .liability .provider [.«自负安全合规风险»]
      { required := [.«与第三方智能体协作»] }]
    (needs := ["第三方个人信息处理声明"])

-- 团队协作 · 分派智能体任务时，平台对应的效果为自动拆解规划执行任务
def paragraph_10187 : Clause :=
  clause 10187 "1.12.7" "fbf49ad5e03f8263" [
    express .provider .effect .user [.«自动拆解规划执行任务»] { required := [.«分派智能体任务»] },
    express .user .permission .provider [.«选择组队添加资源并调整协作», .«查看执行详情和结果»],
    express .provider .effect .user [.«收集成员拆解与协作记录»] { required := [.«多智能体协作»] },
    express .user .advice .provider [.«关注相关处理声明»]
      { required := [.«第三方参与协作»] }]
    (needs := ["第三方个人信息处理声明"])

-- 妙搭 · 生成应用
def paragraph_10547 : Clause :=
  clause 10547 "1.13" "d4b344d5353492e1" [] (reason := "生成应用")

-- 工具 · 企业应用搭建工具定位
def paragraph_10557 : Clause :=
  clause 10557 "1.13.1" "5766d6ddf7509b7f" [] (reason := "企业应用搭建工具定位")

-- 必需采集 · 以下依服务必需原则
def paragraph_10589 : Clause :=
  clause 10589 "1.13.2" "633586fa217e8465" [] (reason := "以下依服务必需原则")

-- 需求 · 使用妙搭时，平台对应的效果为收集需求指令上传资料
def paragraph_10631 : Clause :=
  clause 10631 "1.13.2.a" "ec4beb4a46dfac22" [
    express .provider .effect .user [.«收集需求指令上传资料»] { required := [.«使用妙搭»] }] (sources := [10589])

-- 构建 · 用妙搭搭建应用时，平台对应的效果为收集操作日志配置生成代码页面结构
def paragraph_10669 : Clause :=
  clause 10669 "1.13.2.b" "8a54fd3cf948a0b5" [
    express .provider .effect .user [.«收集操作日志配置生成代码页面结构»]
      { required := [.«用妙搭搭建应用»] }] (sources := [10589])

-- 发布 · 对外共享生成应用或公开发布生成应用时，平台对应的效果为收集本人及最终用户访问使用等运行数据
def paragraph_10728 : Clause :=
  clause 10728 "1.13.2.c" "66be06a1d840a9fc" [
    express .provider .effect .user [.«收集本人及最终用户访问使用等运行数据»]
      { alternatives := [.«对外共享生成应用», .«公开发布生成应用»] }] (sources := [10589])

-- 开发数据 · 使用妙搭时，平台对应的效果为上传运行处理及可控衍生数据为开发者数据
def paragraph_10792 : Clause :=
  clause 10792 "1.13.3" "149b25d50a389f3f" [
    express .provider .effect .user [.«上传运行处理及可控衍生数据为开发者数据»] { required := [.«使用妙搭»] },
    express .provider .duty .user [.«仅按指示处理开发者数据»] { required := [.«使用妙搭»] },
    express .provider .ban .user [.«访问开发者数据»]
      { required := [.«使用妙搭»],
        excluded := [.«法规依据», .«协议依据», .«应要求技术协助»] },
    express .user .duty .provider [.«确保合法处理»] { required := [.«开发者数据含个人信息»] }]

-- 飞书项目 · 场景
def paragraph_10998 : Clause :=
  clause 10998 "1.14" "75a92a6ef874bb78" [] (reason := "场景")

-- 项目 · 标准化项目管理平台定位
def paragraph_11007 : Clause :=
  clause 11007 "1.14@11007" "138a11180897e675" [] (reason := "标准化项目管理平台定位")

-- 研发 · CodeM
def paragraph_11054 : Clause :=
  clause 11054 "1.15" "3e99b8a9a316db1e" [] (reason := "CodeM")

-- 工具 · 研发角色及集成定位
def paragraph_11067 : Clause :=
  clause 11067 "1.15.1" "60c488bcebc4be62" [] (reason := "研发角色及集成定位")

-- 本地文件 · 访问文件与按需上传区分
def paragraph_11123 : Clause :=
  clause 11123 "1.15.2" "0ea4bef25adc78f9" [
    express .provider .ban .user [.«自行获取传输本地文件»]
      { required := [.«使用CodeM»],
        excluded := [.«主动调用», .«授权访问», .«自行上传»] },
    express .provider .effect .user [.«最小必要加密上传代码配置片段及环境数据»]
      { required := [.«使用CodeM», .«主动请求», .«当次任务必需»] },
    express .provider .ban .user [.«上传技术数据»] { required := [.«使用CodeM»], excluded := [.«主动请求»] },
    express .provider .ban .user [.«上传技术数据»] { required := [.«使用CodeM»], excluded := [.«当次任务必需»] },
    express .provider .ban .user [.«完整镜像或备份仓库环境»] { required := [.«使用CodeM»] }]

-- 沙箱 · 启用云端沙箱时，平台对应的效果为仅供生成验证等计算且限当次必需周期
def paragraph_11290 : Clause :=
  clause 11290 "1.15.3" "fcc66be610cca9d2" [
    express .provider .effect .user [.«仅供生成验证等计算且限当次必需周期»] { required := [.«启用云端沙箱»] },
    express .provider .ban .user [.«用于无关目的»] { required := [.«启用云端沙箱»] }]

-- 持久化 · 区别客户代码、验证产物和日志
def paragraph_11377 : Clause :=
  clause 11377 "1.15.4" "eb5905134ab1a840" [
    express .provider .effect .user [.«原则上在本地沙箱或获授权私库操作», .«存储验证截图视频»] { required := [.«使用CodeM»] },
    express .provider .ban .user [.«服务端持久保存客户代码»] { required := [.«使用CodeM»] },
    express .provider .duty .user [.«仅按法律要求保留必要非内容日志»] { required := [.«使用CodeM»] },
    express .provider .duty .user [.«删除或匿名化日志»] { required := [.«使用CodeM», .«日志留存到期»] }]

-- 硬件 · 连接与解绑
def paragraph_11526 : Clause :=
  clause 11526 "1.16" "f13b04e76e9e3a2b" [] (reason := "连接与解绑")

-- 录音硬件 · 用户可连接第三方硬件
def paragraph_11542 : Clause :=
  clause 11542 "1.16@11542" "ff9679e0e48b6281" [
    express .user .permission .provider [.«连接第三方硬件»],
    express .provider .effect .user [.«申请蓝牙权限»] { required := [.«连接第三方硬件»] },
    express .provider .effect .user [.«自动上传录制文件至飞书云端»] { required := [.«已连接录音硬件并录制»] },
    express .user .permission .provider [.«用妙记处理录音»] { required := [.«已连接录音硬件并录制»] },
    express .provider .effect .user [.«自动删除硬件录制文件»] { required := [.«解除录音硬件绑定»] }]

-- 剪贴板 · 复制与组织保护
def paragraph_11676 : Clause :=
  clause 11676 "1.17" "bceb621e6179d2f6" [] (reason := "复制与组织保护")

-- 读取 · 分享信息或复制信息时，平台对应的效果为访问剪贴板读取口令分享码链接等
def paragraph_11686 : Clause :=
  clause 11686 "1.17.1" "2720c0538d295106" [
    express .provider .effect .user [.«访问剪贴板读取口令分享码链接等»] { alternatives := [.«分享信息», .«复制信息»] }]

-- 粘贴保护 · 组织开启粘贴保护且策略限制时，用户可能无法复制到其他应用
def paragraph_11759 : Clause :=
  clause 11759 "1.17.2" "0e411676008ab951" [
    express .user .possibility .provider [.«无法复制到其他应用»] { required := [.«组织开启粘贴保护», .«策略限制»] },
    express .provider .effect .user [.«写入限制提示»] { required := [.«无法复制»] },
    express .provider .ban .user [.«因提示获取隐私信息»] { required := [.«无法复制»] }]

-- 其他 · 附加功能
def paragraph_11873 : Clause :=
  clause 11873 "1.18" "15de1505b2901af5" [] (reason := "附加功能")

-- 通知 · 标题与下文同号
def paragraph_11883 : Clause :=
  clause 11883 "1.18.1" "b51ae5cf04694b0b" [] (reason := "标题与下文同号")

-- 推送 · 平台可能经提供的联系方式发送验证通知调研等、短信电话提供相关服务活动
def paragraph_11894 : Clause :=
  clause 11894 "1.18.1@11894" "4653aa656e5383c4" [
    express .provider .possibility .user [.«经提供的联系方式发送验证通知调研等», .«短信电话提供相关服务活动»],
    express .user .permission .provider [.«经消息或直接联系退订»] { required := [.«不愿接收»] }]

-- 营销 · 用户可自主选择活动参与、拒绝提供活动信息
def paragraph_12077 : Clause :=
  clause 12077 "1.18.2" "828728da00eca912" [
    express .user .permission .provider [.«自主选择活动参与», .«拒绝提供活动信息»],
    express .user .possibility .provider [.«需提供姓名地址联系方式收款账户等»] { required := [.«选择参与活动»] },
    express .provider .effect .user [.«无法转账或发礼品»] { required := [.«拒绝所需信息»] }]

-- 后台 · 要求关闭或后台仍接收企业消息时，用户应开启自启动
def paragraph_12209 : Clause :=
  clause 12209 "1.18.3" "bc4dc760c77d3ca0" [
    express .user .duty .provider [.«开启自启动»] { required := [.«要求关闭或后台仍接收企业消息»] }]

-- 意见 · 一般反馈
def paragraph_12277 : Clause :=
  clause 12277 "1.19" "afeda96eb3987471" [] (reason := "一般反馈")

-- 记录 · 用户可反馈问题和体验
def paragraph_12287 : Clause :=
  clause 12287 "1.19@12287" "d3b2ed8c5a13823d" [
    express .user .permission .provider [.«反馈问题和体验»],
    express .provider .effect .user [.«记录联系方式问题建议通信工单等用于联系改进和反馈»] { required := [.«反馈问题或体验»] }]

-- 快捷 · 组件
def paragraph_12506 : Clause :=
  clause 12506 "1.20" "5499bcce9c1ca929" [] (reason := "组件")

-- 小组件 · 使用桌面小组件时，平台对应的效果为退出后短暂后台启动
def paragraph_12515 : Clause :=
  clause 12515 "1.20@12515" "fc4795481c6c1caa" [
    express .provider .effect .user [.«退出后短暂后台启动»] { required := [.«使用桌面小组件»] },
    express .provider .ban .user [.«因短暂启动收集个人信息»] { required := [.«使用桌面小组件»] },
    express .user .permission .provider [.«不使用小组件»]]

-- 安全 · 运营目的
def paragraph_12624 : Clause :=
  clause 12624 "1.21" "c45f6016f93946e6" [] (reason := "运营目的")

-- 运行 · 设备与日志
def paragraph_12636 : Clause :=
  clause 12636 "1.21.1" "60f9d354824b3b5a" [] (reason := "设备与日志")

-- 必要信息 · 平台对应的效果为收集安全稳定运行必要信息
def paragraph_12650 : Clause :=
  clause 12650 "1.21.1@12650" "1a2a9e33fe6e14b9" [
    express .provider .effect .user [.«收集安全稳定运行必要信息»]]

-- 日志 · 具体范围
def paragraph_12757 : Clause :=
  clause 12757 "1.21.2" "6bd788242f46faab" [] (reason := "具体范围")

-- 设备 · 平台对应的效果为收集设备系统标识网络位置接入与使用日志等
def paragraph_12773 : Clause :=
  clause 12773 "1.21.2.a" "7415428ff4830537" [
    express .provider .effect .user [.«收集设备系统标识网络位置接入与使用日志等»],
    express .provider .possibility .user [.«为唯一标识采集版权ID»] { required := [.«企业启用设备管理»] },
    express .provider .ban .user [.«采集版权ID»] { excluded := [.«企业启用设备管理»] }]

-- 运行 · 平台对应的效果为采集飞书安装进程频率崩溃性能系统网络硬件及存储服务信息
def paragraph_13138 : Clause :=
  clause 13138 "1.21.2.b" "bb6c74b2f3a9f2aa" [
    express .provider .effect .user [.«采集飞书安装进程频率崩溃性能系统网络硬件及存储服务信息»]]

-- 排障 · 平台可能使用账号设备日志判定安全身份与违规
def paragraph_13243 : Clause :=
  clause 13243 "1.21.2.c" "eb47bfbda3781a78" [
    express .provider .possibility .user [.«使用账号设备日志判定安全身份与违规»],
    express .provider .possibility .user [.«使用合作方信息检测处置风险»]
      { alternatives := [.«合作方已获授权», .«依法可以提供»] },
    express .provider .effect .user [.«流量对比监测并生成报告»] { required := [.«排除修复问题», .«采取安全措施»] },
    express .provider .effect .user [.«查看分析报告»] { required := [.«排除修复问题», .«确有必要»] }]

-- 目的改变 · 关联性与同意
def paragraph_13430 : Clause :=
  clause 13430 "1.22" "e78409312a1c12c3" [] (reason := "关联性与同意")

-- 另行同意 · 新功能相关时，平台对应的效果为相关功能原则上沿用直接或合理关联目的
def paragraph_13449 : Clause :=
  clause 13449 "1.22@13449" "807086c22133772c" [
    express .provider .effect .user [.«相关功能原则上沿用直接或合理关联目的»] { required := [.«新功能相关»] },
    express .provider .duty .user [.«另行告知说明并征得同意»]
      { required := [.«新目的收集使用个人信息»],
        excluded := [.«与原目的直接或合理关联»] }]

-- 例外 · 以下只限收集使用
def paragraph_13633 : Clause :=
  clause 13633 "1.23" "35fcfa76c79d5818" [] (reason := "以下只限收集使用")

-- 同意豁免 · 分项列出无需同意情形
def paragraph_13648 : Clause :=
  clause 13648 "1.23@13648" "a94a118ece7d2b49" [] (reason := "分项列出无需同意情形")

-- 法定义务 · 履行法定义务相关时，平台无须收集使用先征同意
def paragraph_13699 : Clause :=
  clause 13699 "1.23.a" "e0cc2c401c20eb38" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«履行法定义务相关»] }] (sources := [13648])

-- 国防 · 与国家国防安全直接相关时，平台无须收集使用先征同意
def paragraph_13720 : Clause :=
  clause 13720 "1.23.b" "dd0521bc14796b27" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«与国家国防安全直接相关»] }] (sources := [13648])

-- 公共利益 · 与公共安全卫生或重大公益直接相关时，平台无须收集使用先征同意
def paragraph_13739 : Clause :=
  clause 13739 "1.23.c" "fa9a885cfcd3922e" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«与公共安全卫生或重大公益直接相关»] }] (sources := [13648])

-- 司法 · 与犯罪侦诉审判执行直接相关时，平台无须收集使用先征同意
def paragraph_13765 : Clause :=
  clause 13765 "1.23.d" "0468a136d69bc263" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«与犯罪侦诉审判执行直接相关»] }] (sources := [13648])

-- 权益 · 维护个人生命财产等重大合法权益且难获本人同意时，平台无须收集使用先征同意
def paragraph_13791 : Clause :=
  clause 13791 "1.23.e" "9c2963f71f475bd8" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«维护个人生命财产等重大合法权益», .«难获本人同意»] }] (sources := [13648])

-- 自行公开 · 自行向社会公开时，平台无须收集使用先征同意
def paragraph_13834 : Clause :=
  clause 13834 "1.23.f" "bc27475dd71687f1" [
    express .provider .noDuty .user [.«收集使用先征同意»] { required := [.«自行向社会公开»] }] (sources := [13648])

-- 合法公开 · 从合法公开信息收集时，平台无须收集使用先征同意
def paragraph_13860 : Clause :=
  clause 13860 "1.23.g" "5cc7b082e762071f" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«从合法公开信息收集»] }] (sources := [13648])

-- 合同 · 应要求订立履行合同必需时，平台无须收集使用先征同意
def paragraph_13904 : Clause :=
  clause 13904 "1.23.h" "3a6386cdeab73b7e" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«应要求订立履行合同必需»] }] (sources := [13648])

-- 稳定 · 维护服务安全稳定运行必需时，平台无须收集使用先征同意
def paragraph_13925 : Clause :=
  clause 13925 "1.23.i" "cb2477e10df71d5c" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«维护服务安全稳定运行必需»] }] (sources := [13648])

-- 新闻 · 合法新闻报道必需时，平台无须收集使用先征同意
def paragraph_13969 : Clause :=
  clause 13969 "1.23.j" "431461f0da76c089" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«合法新闻报道必需»] }] (sources := [13648])

-- 研究 · 学术机构公益统计或研究必需且对外结果所含个人信息去标识化时，平台无须收集使用先征同意
def paragraph_13985 : Clause :=
  clause 13985 "1.23.k" "7ff76eab83dbbe5f" [
    express .provider .noDuty .user [.«收集使用先征同意»]
      { required := [.«学术机构公益统计或研究必需», .«对外结果所含个人信息去标识化»] }] (sources := [13648])

-- 其他 · 法规其他情形时，平台无须收集使用先征同意
def paragraph_14052 : Clause :=
  clause 14052 "1.23.l" "8de911a4d829b1c8" [
    express .provider .noDuty .user [.«收集使用先征同意»] { required := [.«法规其他情形»] }] (sources := [13648])

-- 企业 · 企业作为处理者的场景
def paragraph_14067 : Clause :=
  clause 14067 "1.24" "814b4198ac769635" [] (reason := "企业作为处理者的场景")

-- 授权告知 · 企业陈述不等于实际告知证据
def paragraph_14088 : Clause :=
  clause 14088 "1.24.1" "c5279012f15b56fc" [
    express .organization .effect .provider [.«提供及更新所需任职资料», .«保证已事先获明确授权并充分告知»]
      { required := [.«授权用户»] },
    express .provider .effect .user [.«依企业指示处理任职资料»] { required := [.«授权用户», .«企业提供任职信息»] },
    express .user .advice .provider [.«立即停用并向企业确认»] { required := [.«授权用户», .«无法确认授权告知»] },
    express .user .permission .provider [.«联系飞书»] { required := [.«授权用户», .«无法确认授权告知»] },
    express .provider .effort .user [.«在能力范围内配合处理»] { required := [.«收到相关联系»] }]

-- 企业控制 · 授权用户且使用组织账号时，组织对应的效果为控制组织身份使用数据
def paragraph_14430 : Clause :=
  clause 14430 "1.24.2" "f227e38c655705d1" [
    express .organization .effect .user [.«控制组织身份使用数据»] { required := [.«授权用户», .«使用组织账号»] },
    express .organization .permission .user [.«收集处理登录及使用产生的个人信息»]
      { required := [.«授权用户», .«使用组织账号»],
        alternatives := [.«本人订立履行合同必需», .«依法人事管理必需»] },
    express .provider .duty .user [.«仅依企业指示和约定为提供服务处理»]
      { required := [.«授权用户», .«使用组织账号»] }]
    (needs := ["企业处理约定"])

-- 组织资料 · 授权用户且使用组织账号时，平台对应的效果为组织身份联系和职务架构信息属处理示例
def paragraph_14617 : Clause :=
  clause 14617 "1.24.2.a" "2a84da119d8f9f18" [
    express .provider .effect .user [.«组织身份联系和职务架构信息属处理示例»]
      { required := [.«授权用户», .«使用组织账号»] }] (sources := [14430])

-- 企业内容 · 授权用户且使用组织账号时，平台对应的效果为内部音视频文档邮件评论等和使用信息属处理示例
def paragraph_14671 : Clause :=
  clause 14671 "1.24.2.b" "62bb49539501b727" [
    express .provider .effect .user [.«内部音视频文档邮件评论等和使用信息属处理示例»]
      { required := [.«授权用户», .«使用组织账号»] }] (sources := [14430])

-- 人事与业务 · 授权用户且企业启用相关管理功能且实现功能需要时，用户可能须按企业要求提供基础身份任职薪酬生物位置健康等信息
def paragraph_14745 : Clause :=
  clause 14745 "1.24.2.c" "2856b8acf60ef91c" [
    express .user .possibility .provider [.«须按企业要求提供基础身份任职薪酬生物位置健康等信息»]
      { required := [.«授权用户», .«企业启用相关管理功能», .«实现功能需要»] }] (sources := [14430])

-- 学校 · 学校选用且校务管理需要时，组织可能上传或要求提供家长联系及子女身份班级等
def paragraph_15026 : Clause :=
  clause 15026 "1.24.2.d" "0064d743a6b36a85" [
    express .organization .possibility .provider [.«上传或要求提供家长联系及子女身份班级等»]
      { required := [.«学校选用», .«校务管理需要»] }] (sources := [14430])

-- 交易 · 授权用户，使用服务发生交易或选购开放平台第三方服务时，平台对应的效果为处理交易信息用于展示和管理
def paragraph_15138 : Clause :=
  clause 15138 "1.24.2.e" "8ed0bff015741a01" [
    express .provider .effect .user [.«处理交易信息用于展示和管理»]
      { required := [.«授权用户»],
        alternatives := [.«使用服务发生交易», .«选购开放平台第三方服务»] }] (sources := [14430])

-- 设备 · 授权用户且员工管理及安全目的时，组织对应的效果为收集系统网络设备日志
def paragraph_15190 : Clause :=
  clause 15190 "1.24.2.f" "9188bb5b7fc78031" [
    express .organization .effect .provider [.«收集系统网络设备日志»]
      { required := [.«授权用户», .«员工管理及安全目的»] }] (sources := [14430])

-- 关联组织 · 组织可能开启关联组织
def paragraph_15261 : Clause :=
  clause 15261 "1.24.2.g" "df73683c6aa8cd09" [
    express .organization .possibility .provider [.«开启关联组织»],
    express .organization .effect .external [.«向外部组织提供必要个人及协作数据»] { required := [.«实现关联组织协作»] },
    express .organization .possibility .provider [.«跨境存储和访问»] { required := [.«实现关联组织协作»] },
    express .user .permission .organization [.«联系企业或管理员»]
      { required := [.«有相关疑问或权益请求»] }] (sources := [14430])

-- 其他 · 授权用户且使用组织账号时，平台对应的效果为包含其他管理运营协作或团队所需信息
def paragraph_15427 : Clause :=
  clause 15427 "1.24.2.h" "af06311db4a95e68" [
    express .provider .effect .user [.«包含其他管理运营协作或团队所需信息»]
      { required := [.«授权用户», .«使用组织账号»] }] (sources := [14430])

-- 处理告知 · 企业使用数据时，组织应告知目的方式范围存储地点
def paragraph_15483 : Clause :=
  clause 15483 "1.24.3" "9aa53cfff0d390ad" [
    express .organization .duty .user [.«告知目的方式范围存储地点»] { required := [.«企业使用数据»] },
    express .user .permission .organization [.«联系企业或管理员»] { required := [.«有相关疑问或权益请求»] }]

-- 豆包 · 共同处理与其他路径
def paragraph_15588 : Clause :=
  clause 15588 "1.25" "a2a0961c0feb5d0a" [] (reason := "共同处理与其他路径")

-- 办公共同处理 · 相关主体可能共同提供特定功能
def paragraph_15604 : Clause :=
  clause 15604 "1.25.1" "174117defc314be4" [
    express .group .possibility .provider [.«共同提供特定功能»],
    express .group .effect .provider [.«飞书和豆包共同处理办公个人信息及其他数据»] { required := [.«使用豆包内办公服务»] },
    express .group .duty .provider [.«限功能目的共同承担义务并采取安全措施»] { required := [.«共同提供相关办公服务»] },
    express .group .effect .provider [.«豆包和飞书同步展示和处理办公数据»] { required := [.«个人账号登录飞书», .«所列办公数据»] },
    express .provider .effect .user [.«演示文档录音产物应用等存储到云盘»] { required := [.«所列办公产物»] }]

-- 其他场景 · 飞书内存储或产生资料，排除豆包共同处理场景时，平台对应的效果为依本政策由飞书处理
def paragraph_15869 : Clause :=
  clause 15869 "1.25.2" "b5417f23cdf450a6" [
    express .provider .effect .user [.«依本政策由飞书处理»]
      { required := [.«飞书内存储或产生资料»],
        excluded := [.«豆包共同处理场景»] }]

-- 诉求 · 涉及外部豆包产品或统一账号诉求时，平台对应的效果为向豆包共享相关数据以处理诉求
def paragraph_15935 : Clause :=
  clause 15935 "1.25.3" "b2a21ceeac7c440d" [
    express .provider .effect .external [.«向豆包共享相关数据以处理诉求»] { required := [.«涉及外部豆包产品或统一账号诉求»] },
    express .user .permission .provider [.«按所列渠道联系反馈»]] (needs := ["豆包飞书账号服务须知@DB", "豆包隐私政策"])

-- 企业跨端 · 不扩至无权处理的其他数据，区分功能、使用和云盘
def paragraph_16071 : Clause :=
  clause 16071 "1.25.4" "8f8ba597cbde1d13" [
    express .user .permission .provider [.«企业账号登录使用豆包及豆包工作等»] { required := [.«授权用户»] },
    express .provider .effect .user [.«与豆包等同步飞书内相应个人信息文档消息等»]
      { required := [.«授权用户», .«企业账号登录使用豆包等», .«服务需要», .«有权处理该数据»] },
    express .user .permission .provider [.«在飞书查看编辑管理豆包等文件», .«在豆包等查看编辑管理飞书文件»]
      { required := [.«授权用户», .«企业账号已登录豆包或豆包工作»] },
    express .external .effect .provider [.«豆包等单独或依组织指示处理»]
      { required := [.«授权用户», .«企业账号登录使用豆包等»] },
    express .provider .effect .user [.«豆包等云盘内容同步到飞书»]
      { required := [.«授权用户», .«有豆包等云盘内容», .«企业账号登录使用豆包等»] },
    express .user .permission .provider [.«在飞书查看编辑云盘内容»]
      { required := [.«授权用户», .«有豆包等云盘内容», .«企业账号登录使用豆包等»] }]

-- 账号登录 · 以下区分管理状态与处理关系
def paragraph_16479 : Clause :=
  clause 16479 "1.25.5" "2a3cc63e292757b9" [] (reason := "以下区分管理状态与处理关系")

-- 状态 · 统一账号登录飞书时，平台对应的效果为必要范围同步设备日志权限状态供账号服务管理
def paragraph_16509 : Clause :=
  clause 16509 "1.25.5(1)" "bcedc20699f7c54c" [
    express .provider .effect .user [.«必要范围同步设备日志权限状态供账号服务管理»] { required := [.«统一账号登录飞书»] },
    express .provider .effect .user [.«不因账号升级更换处理主体»]
      { required := [.«仅在飞书使用企业账号»] }] (sources := [16479])

-- 受托关系 · 注册登录使用飞书时，平台对应的效果为使用数据的处理关系仍依企业处理约定及政策
def paragraph_16665 : Clause :=
  clause 16665 "1.25.5(2)" "1b33452f7e884360" [
    express .provider .effect .user [.«使用数据的处理关系仍依企业处理约定及政策»]
      { required := [.«注册登录使用飞书»] }] (sources := [16479])
    (needs := ["第1.24条", "飞书企业用户数据委托处理协议"])

-- 状态同步 · 原文从1.25.5跳至1.25.7，未补号
def paragraph_16821 : Clause :=
  clause 16821 "1.25.7" "8a8e7c951ad225be" [] (reason := "原文从1.25.5跳至1.25.7，未补号")

-- 凭证 · 凭证相同的含义须与不同组织规则核对
def paragraph_16848 : Clause :=
  clause 16848 "1.25.7(1)" "9c349b7bedfc6063" [
    express .provider .effect .user [.«体系内视为同一账号»] { required := [.«使用相同登录凭证»] }]

-- 申请 · 飞书端主动申请注销时，平台对应的效果为对应产品账号状态同步变化
def paragraph_16944 : Clause :=
  clause 16944 "1.25.7(1).a" "9460ef53225069d4" [
    express .provider .effect .user [.«对应产品账号状态同步变化»]
      { required := [.«飞书端主动申请注销»] }] (sources := [16848])

-- 身份 · 导致统一账号无法再使用，离职或退出组织或管理员停用组织身份或管理员删除组织身份时，平台对应的效果为对应产品账号状态同步变化
def paragraph_16960 : Clause :=
  clause 16960 "1.25.7(1).b" "55bd6fbeff3c6f26" [
    express .provider .effect .user [.«对应产品账号状态同步变化»]
      { required := [.«导致统一账号无法再使用»],
        alternatives := [.«离职», .«退出组织», .«管理员停用组织身份», .«管理员删除组织身份»] }] (sources := [16848])

-- 违规 · 违法或违反规则政策导致冻结封禁或限用时，平台对应的效果为对应产品账号状态同步变化
def paragraph_17005 : Clause :=
  clause 17005 "1.25.7(1).c" "062df31f4b5df4fa" [
    express .provider .effect .user [.«对应产品账号状态同步变化»]
      { required := [.«违法或违反规则政策导致冻结封禁或限用»] }] (sources := [16848])

-- 同步边界 · 对应账号状态已同步时，平台可能对应账号停用或不能继续登录、按各产品政策和须知删停或匿名化数据
def paragraph_17045 : Clause :=
  clause 17045 "1.25.7(2)" "e02dcf74c31f9dac" [
    express .provider .possibility .user [.«对应账号停用或不能继续登录», .«按各产品政策和须知删停或匿名化数据»]
      { required := [.«对应账号状态已同步»] },
    express .provider .effect .user [.«同步范围期限例外依各产品政策和须知»]]
    (needs := ["相应产品隐私政策", "豆包飞书账号服务使用须知@DB"])

-- 其他 · 他人信息与匿名化
def paragraph_17194 : Clause :=
  clause 17194 "1.26" "6a7fa821b1fa6a16" [] (reason := "他人信息与匿名化")

-- 他人资料 · 提供他人个人信息时，用户应事先确保合法授权
def paragraph_17204 : Clause :=
  clause 17204 "1.26.1" "036feb0631dc510f" [
    express .user .duty .provider [.«事先确保合法授权»] { required := [.«提供他人个人信息»] }]

-- 分析 · 政策所收集数据且已匿名化时，平台可能用于改进优化分析
def paragraph_17260 : Clause :=
  clause 17260 "1.26.2" "e3eac23a6c47b245" [
    express .provider .possibility .user [.«用于改进优化分析»] { required := [.«政策所收集数据», .«已匿名化»] },
    express .user .permission .provider [.«联系要求停止改进使用»] { required := [.«不希望数据用于改进»] },
    express .provider .duty .user [.«停止为上述目的使用»] { required := [.«收到停止改进要求», .«飞书已确认»] }]

-- 可识别性 · 排除单独或结合能够识别时，平台对应的效果为不属于个人信息
def paragraph_17392 : Clause :=
  clause 17392 "1.26.3" "aac4d6706d561f46" [
    express .provider .effect .user [.«不属于个人信息»] { excluded := [.«单独或结合能够识别»] },
    express .provider .effect .user [.«结合使用期间按个人信息保护»]
      { alternatives := [.«单独或结合能够识别», .«无关联数据与其他个人信息结合使用»] }]

-- 标识符 · 使用时，平台可能发送Cookie或匿名标识收集存储使用信息
def paragraph_17565 : Clause :=
  clause 17565 "2.1" "62ebf9a53d8a999c" [
    express .provider .possibility .user [.«发送Cookie或匿名标识收集存储使用信息»] { required := [.«使用»] },
    express .provider .ban .user [.«超政策目的使用Cookie»]]

-- 安全 · 平台可能设置认证安全标识以识别异常提升效率
def paragraph_17730 : Clause :=
  clause 17730 "2.1.a" "b97211355feb04a7" [
    express .provider .possibility .user [.«设置认证安全标识以识别异常提升效率»]] (sources := [17565])

-- 便捷 · 平台可能记录搜索表单避免重复填写
def paragraph_17840 : Clause :=
  clause 17840 "2.1.b" "6cf9b9732d87bedf" [
    express .provider .possibility .user [.«记录搜索表单避免重复填写»]] (sources := [17565])

-- 清理 · 浏览器支持时，用户可经浏览器清除缓存
def paragraph_17907 : Clause :=
  clause 17907 "2.2" "26e159d458bf70d3" [
    express .user .permission .provider [.«经浏览器清除缓存»] { required := [.«浏览器支持»] },
    express .user .possibility .provider [.«无法使用依赖Cookie的功能»] { required := [.«已清缓存»] }]

-- 合作 · 数据处理合作方
def paragraph_18028 : Clause :=
  clause 18028 "3.1" "49afb97eedd25497" [] (reason := "数据处理合作方")

-- 原则 · 合作使用条件
def paragraph_18046 : Clause :=
  clause 18046 "3.1.1" "8a3452c5ca7c7607" [] (reason := "合作使用条件")

-- 合法 · 合作使用数据时，相关主体应确保合法目的和合法基础
def paragraph_18055 : Clause :=
  clause 18055 "3.1.1.a" "22ff9794b4be8c4c" [
    express .group .duty .provider [.«确保合法目的和合法基础»] { required := [.«合作使用数据»] },
    express .external .ban .provider [.«继续使用个人信息»]
      { required := [.«不再符合合法原则»],
        excluded := [.«重新取得合法依据»] }]

-- 必要 · 合作使用数据时，相关主体应确保正当并限定必要
def paragraph_18151 : Clause :=
  clause 18151 "3.1.1.b" "b89da674a70d931a" [
    express .group .duty .provider [.«确保正当并限定必要»] { required := [.«合作使用数据»] }]

-- 审查 · 合作使用数据时，平台应评估合作方目的及安全能力、要求遵守合作协议、监测获取信息的SDK和API
def paragraph_18189 : Clause :=
  clause 18189 "3.1.1.c" "c0d0e8ad037ec789" [
    express .provider .duty .user [.«评估合作方目的及安全能力», .«要求遵守合作协议», .«监测获取信息的SDK和API»]
      { required := [.«合作使用数据»] }]
    (needs := ["与第三方共享个人信息清单", "合作协议"])

-- 委托 · 委托场景
def paragraph_18318 : Clause :=
  clause 18318 "3.1.2" "a6803712f1c4fd30" [] (reason := "委托场景")

-- 监督 · 委托处理时，平台应依法签处理协议并监督
def paragraph_18329 : Clause :=
  clause 18329 "3.1.2@18329" "162aa6343cb1a1a6" [
    express .provider .duty .user [.«依法签处理协议并监督»] { required := [.«委托处理»] }] (needs := ["受托处理协议"])

-- 共同 · 共同处理
def paragraph_18384 : Clause :=
  clause 18384 "3.1.3" "04e8d9d4ebcd0e15" [] (reason := "共同处理")

-- 共同处理 · 共同处理时，平台应签约明确权义保障合法安全
def paragraph_18395 : Clause :=
  clause 18395 "3.1.3@18395" "c67d1888d323d456" [
    express .provider .duty .user [.«签约明确权义保障合法安全»] { required := [.«共同处理»] }] (needs := ["共同处理协议"])

-- 范围 · 合作方身份
def paragraph_18473 : Clause :=
  clause 18473 "3.1.4" "9a0a34d37ae68290" [] (reason := "合作方身份")

-- 合作方 · 涉及关联方或第三方服务时，平台对应的效果为合作方含关联方及第三方
def paragraph_18486 : Clause :=
  clause 18486 "3.1.4@18486" "a44922b5ed60b95e" [
    express .provider .effect .user [.«合作方含关联方及第三方»] { required := [.«涉及关联方或第三方服务»] }]

-- 功能 · 功能合作
def paragraph_18533 : Clause :=
  clause 18533 "3.1.5" "9a6e16afe3202082" [] (reason := "功能合作")

-- 开放平台 · 使用开放或第三方产品时，第三方可能使用授权权限或需提交个人信息
def paragraph_18552 : Clause :=
  clause 18552 "3.1.5.a" "bb412f19b7d1443c" [
    express .external .possibility .provider [.«使用授权权限或需提交个人信息»] { required := [.«使用开放或第三方产品»] },
    express .provider .effect .external [.«依授权提供服务必要信息»] { required := [.«使用开放或第三方产品», .«已授权»] },
    express .user .permission .provider [.«在相应产品中撤回授权»],
    express .organization .possibility .provider [.«向服务方提供部分企业数据»]
      { required := [.«授权用户», .«使用开放或第三方产品»] }]
    (needs := ["对应产品协议及隐私政策"])

-- 登录绑定 · 统一账号登录外部产品或与外部账号绑定时，第三方对应的效果为使用姓名头像安装状态设备采购订单及授权信息
def paragraph_18758 : Clause :=
  clause 18758 "3.1.5.b" "300cf57501b4ee19" [
    express .external .effect .provider [.«使用姓名头像安装状态设备采购订单及授权信息»]
      { alternatives := [.«统一账号登录外部产品», .«与外部账号绑定»] }]

-- 认证 · 使用身份认证或服务需要认证时，用户可能需完成实名
def paragraph_18874 : Clause :=
  clause 18874 "3.1.5.c" "56afa80b0c6ca620" [
    express .user .possibility .provider [.«需完成实名»] { alternatives := [.«使用身份认证», .«服务需要认证»] },
    express .external .effect .provider [.«使用实名证件手机及人脸信息»] { required := [.«实名认证»] },
    express .provider .effect .user [.«只影响认证功能»] { required := [.«拒绝实名信息»] },
    express .external .ban .provider [.«超认证及法定用途使用»] { excluded := [.«明示授权»] }]

-- 地图 · 使用位置服务时，第三方可能高德通过SDK等使用位置及设备信息
def paragraph_19072 : Clause :=
  clause 19072 "3.1.5.d" "b2a80fff17aa398b" [
    express .external .possibility .provider [.«高德通过SDK等使用位置及设备信息»] { required := [.«使用位置服务»] },
    express .provider .effect .user [.«只影响位置服务»] { required := [.«拒绝位置提供»] }]

-- 支付 · 使用支付时，第三方对应的效果为使用姓名卡和身份联系等支付必要信息
def paragraph_19191 : Clause :=
  clause 19191 "3.1.5.e" "df4d7d55c5bac1f5" [
    express .external .effect .provider [.«使用姓名卡和身份联系等支付必要信息»] { required := [.«使用支付»] },
    express .provider .effect .user [.«仅支付功能受限»] { required := [.«拒绝支付必要信息»] },
    express .external .effect .provider [.«使用订单信息»] { alternatives := [.«支付», .«采购»] },
    express .group .effect .provider [.«飞书与抖音支付提供服务»] { required := [.«使用飞书支付»] },
    express .external .effect .provider [.«抖音支付依法规监管处理相关信息»]
      { required := [.«使用飞书支付»] }]
    (needs := ["抖音支付隐私政策"])

-- 推送 · 适配推送时，第三方可能厂商通过SDK等用型号版本设备信息
def paragraph_19469 : Clause :=
  clause 19469 "3.1.5.f" "cfbba80228104569" [
    express .external .possibility .provider [.«厂商通过SDK等用型号版本设备信息»] { required := [.«适配推送»] }]

-- 客服 · 处理投诉建议等时，第三方对应的效果为使用账号及事件信息
def paragraph_19551 : Clause :=
  clause 19551 "3.1.5.g" "bc9e22cc53d8bac5" [
    express .external .effect .provider [.«使用账号及事件信息»] { required := [.«处理投诉建议等»] }]

-- 手机助手 · 发出助手指令时，平台对应的效果为提供指令对应标题名称
def paragraph_19632 : Clause :=
  clause 19632 "3.1.5.h" "381e2a9cde8b66f2" [
    express .provider .effect .external [.«提供指令对应标题名称»] { required := [.«发出助手指令»] }]

-- 营销 · 合作活动
def paragraph_19701 : Clause :=
  clause 19701 "3.1.6" "7e93e758a3f8dfb0" [] (reason := "合作活动")

-- 奖品 · 选择营销活动时，相关主体可能要求姓名地址联系方式
def paragraph_19719 : Clause :=
  clause 19719 "3.1.6@19719" "31abf26bee20f70a" [
    express .group .possibility .provider [.«要求姓名地址联系方式»] { required := [.«选择营销活动»] },
    express .user .possibility .provider [.«影响活动参与»] { required := [.«拒绝活动信息»] },
    express .provider .effect .user [.«不影响其他功能»] { required := [.«拒绝活动信息»] }]

-- 转移 · 组织变化
def paragraph_19858 : Clause :=
  clause 19858 "3.2" "b81b8b66085fce1f" [] (reason := "组织变化")

-- 转移 · 合并或收购或资产转让时，平台可能转移个人信息
def paragraph_19865 : Clause :=
  clause 19865 "3.2@19865" "07315dd8e4661199" [
    express .provider .possibility .user [.«转移个人信息»] { alternatives := [.«合并», .«收购», .«资产转让»] },
    express .provider .duty .user [.«按要求及不低于政策标准继续保护或要求继受方保护»] { required := [.«合并收购或资产转让»] },
    express .provider .duty .user [.«要求继受方重新取得同意»]
      { required := [.«合并收购或资产转让»],
        excluded := [.«按要求继续保护»] }]

-- 公开 · 公开依据
def paragraph_19995 : Clause :=
  clause 19995 "3.3" "f64c660d23b76646" [] (reason := "公开依据")

-- 公开 · 排除法规依据或用户主动选择或已获同意时，平台不得公开个人信息
def paragraph_20002 : Clause :=
  clause 20002 "3.3@20002" "42e5af1f2f2128c8" [
    express .provider .ban .user [.«公开个人信息»] { excluded := [.«法规依据», .«用户主动选择», .«已获同意»] },
    express .provider .duty .user [.«采用行业标准安全措施»] { required := [.«公开个人信息»] }]

-- 豁免 · 提供或公开个人信息
def paragraph_20072 : Clause :=
  clause 20072 "3.4" "e439ad9732adc807" [] (reason := "提供或公开个人信息")

-- 例外 · 分项条件不推为独立的公开许可
def paragraph_20095 : Clause :=
  clause 20095 "3.4@20095" "d0504b11e5e09cf2" [] (reason := "分项条件不推为独立的公开许可")

-- 合同与管理 · 本人订立履行合同必需或依合法劳动制度与集体合同人事管理必需时，平台无须向第三方提供或公开前征同意
def paragraph_20152 : Clause :=
  clause 20152 "3.4.a" "53280cccaa813f74" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { alternatives := [.«本人订立履行合同必需», .«依合法劳动制度与集体合同人事管理必需»] }] (sources := [20095])

-- 法定 · 履行法定职责义务必需时，平台无须向第三方提供或公开前征同意
def paragraph_20214 : Clause :=
  clause 20214 "3.4.b" "6132fad80d666faa" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«履行法定职责义务必需»] }] (sources := [20095])

-- 安全 · 与国家国防安全直接相关时，平台无须向第三方提供或公开前征同意
def paragraph_20234 : Clause :=
  clause 20234 "3.4.c" "00ebbe232854dd5f" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«与国家国防安全直接相关»] }] (sources := [20095])

-- 紧急 · 应对突发公共卫生事件或紧急保护生命健康财产安全必需时，平台无须向第三方提供或公开前征同意
def paragraph_20253 : Clause :=
  clause 20253 "3.4.d" "1809bf04d596fffd" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { alternatives := [.«应对突发公共卫生事件», .«紧急保护生命健康财产安全必需»] }] (sources := [20095])

-- 司法 · 与犯罪侦诉审判执行直接相关时，平台无须向第三方提供或公开前征同意
def paragraph_20295 : Clause :=
  clause 20295 "3.4.e" "75b6b97fb25a4f0d" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«与犯罪侦诉审判执行直接相关»] }] (sources := [20095])

-- 报道 · 为公共利益报道监督且合理范围时，平台无须向第三方提供或公开前征同意
def paragraph_20321 : Clause :=
  clause 20321 "3.4.f" "7b54bf87a5209ee5" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«为公共利益报道监督且合理范围»] }] (sources := [20095])

-- 本人公开 · 自行向社会公开时，平台无须向第三方提供或公开前征同意
def paragraph_20358 : Clause :=
  clause 20358 "3.4.g" "b0d0d69cf669b9cc" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«自行向社会公开»] }] (sources := [20095])

-- 合法公开 · 从合法公开信息收集时，平台无须向第三方提供或公开前征同意
def paragraph_20377 : Clause :=
  clause 20377 "3.4.h" "1f21d25a8995118f" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«从合法公开信息收集»] }] (sources := [20095])

-- 其他 · 法律行政法规其他情形时，平台无须向第三方提供或公开前征同意
def paragraph_20418 : Clause :=
  clause 20418 "3.4.i" "a44cc00860449e8f" [
    express .provider .noDuty .user [.«向第三方提供或公开前征同意»]
      { required := [.«法律行政法规其他情形»] }] (sources := [20095])

-- 存储 · 地区
def paragraph_20449 : Clause :=
  clause 20449 "4.1" "bd4c48163d85b6bf" [] (reason := "地区")

-- 境内 · 中国境内运营收集产生个人信息时，平台对应的效果为境内存储
def paragraph_20458 : Clause :=
  clause 20458 "4.1.1" "3ea85715b3e3c4f2" [
    express .provider .effect .user [.«境内存储»] { required := [.«中国境内运营收集产生个人信息»] }]

-- 跨境协作 · 用户可通过Lark跨境协作
def paragraph_20510 : Clause :=
  clause 20510 "4.1.2" "7afacb8f981d645b" [
    express .user .permission .provider [.«通过Lark跨境协作»],
    express .provider .effect .user [.«基本和场景信息加密出境或从境外访问»] { required := [.«与Lark用户协作»] },
    express .provider .duty .user [.«符合出境法律基础», .«要求接收方履行保护且仅为协作处理»] { required := [.«与Lark用户协作»] },
    express .provider .effort .user [.«尽最大努力保障安全»] { required := [.«与Lark用户协作»] }]

-- 企业跨境 · 授权用户且协作需要且企业决定授权时，平台可能必要信息跨境传输或访问
def paragraph_20752 : Clause :=
  clause 20752 "4.1.3" "09cd62bdf6925913" [
    express .provider .possibility .user [.«必要信息跨境传输或访问»]
      { required := [.«授权用户», .«协作需要», .«企业决定授权»] },
    express .user .permission .organization [.«联系企业或管理员»] { required := [.«有相关疑问或权益请求»] }]

-- 期限 · 退出与例外
def paragraph_20856 : Clause :=
  clause 20856 "4.2" "123b9cb81137b1a6" [] (reason := "退出与例外")

-- 保存及删除 · 使用期间时，平台对应的效果为持续保存以服务所需为限
def paragraph_20865 : Clause :=
  clause 20865 "4.2.1" "c647fa32d5a91c08" [
    express .provider .effect .user [.«持续保存以服务所需为限»] { required := [.«使用期间»] },
    express .provider .duty .user [.«合理期限依法删除或匿名化个人信息»]
      { alternatives := [.«停止运营», .«账号已注销», .«主动删除个人信息», .«超出必要期限»],
        excluded := [.«法定留存要求», .«财务审计争议等需合理延长», .«企业处理者另有处理需求»] }]

-- 法令 · 法定留存要求时，平台对应的效果为适用留存例外
def paragraph_21000 : Clause :=
  clause 21000 "4.2.1.a" "10eb87d62d7ca607" [
    express .provider .effect .user [.«适用留存例外»]
      { required := [.«法定留存要求»] }] (sources := [20865])
    (needs := ["网络安全法"])

-- 审计 · 财务审计争议等需合理延长时，平台对应的效果为适用留存例外
def paragraph_21080 : Clause :=
  clause 21080 "4.2.1.b" "66d8fe477d876cdf" [
    express .provider .effect .user [.«适用留存例外»]
      { required := [.«财务审计争议等需合理延长»] }] (sources := [20865])

-- 企业需求 · 企业处理者另有处理需求时，平台对应的效果为适用留存例外
def paragraph_21108 : Clause :=
  clause 21108 "4.2.1.c" "cfaf74e566e14313" [
    express .provider .effect .user [.«适用留存例外»]
      { required := [.«企业处理者另有处理需求»] }] (sources := [20865])

-- 受托处理 · 授权用户且涉及受托处理个人信息且有相关疑问或权益请求时，用户应联系企业或管理员
def paragraph_21138 : Clause :=
  clause 21138 "4.2.2" "290e4550e4eebc07" [
    express .user .duty .organization [.«联系企业或管理员»]
      { required := [.«授权用户», .«涉及受托处理个人信息», .«有相关疑问或权益请求»] }]

-- 安全认证 · 服务方说明
def paragraph_21237 : Clause :=
  clause 21237 "5.1" "5e5c543197d27ff7" [] (reason := "服务方说明")

-- 认证 · 记录平台自述，未核认证
def paragraph_21246 : Clause :=
  clause 21246 "5.1@21246" "dc6de53aaf62dcaf" [
    express .provider .effect .user [.«声明通过所列备案测评认证»],
    express .user .permission .provider [.«访问官网查看合规资料»]]

-- 安全管理 · 制度和技术
def paragraph_21387 : Clause :=
  clause 21387 "5.2" "b2f05b93d298c23c" [] (reason := "制度和技术")

-- 安全 · 平台尽力合理努力保障合法并防泄露篡改丢失及未授权访问
def paragraph_21405 : Clause :=
  clause 21405 "5.2.1" "44473b849438811f" [
    express .provider .effort .user [.«合理努力保障合法并防泄露篡改丢失及未授权访问»]]

-- 管理体系 · 平台对应的效果为声明建立全周期管理并采用传输保护
def paragraph_21511 : Clause :=
  clause 21511 "5.2.2" "95a514dbab620bec" [
    express .provider .effect .user [.«声明建立全周期管理并采用传输保护»],
    express .user .permission .provider [.«访问官网查看合规资料»]]

-- 权限 · 平台对应的效果为声明采取权限控制脱敏加密存储和隔离
def paragraph_21663 : Clause :=
  clause 21663 "5.2.3" "6dc8e1a3b48d8381" [
    express .provider .effect .user [.«声明采取权限控制脱敏加密存储和隔离»],
    express .provider .possibility .user [.«修订完善安全措施»]]

-- 网络事件 · 网络安全事件时，平台应按预案及时补救
def paragraph_21832 : Clause :=
  clause 21832 "5.2.4" "bc0d813be479d2df" [
    express .provider .duty .user [.«按预案及时补救»] { required := [.«网络安全事件»] },
    express .provider .liability .user [.«依法承担相应责任»]
      { required := [.«防护遭破坏», .«导致信息泄露非法提供或滥用», .«合法权益受损»] }]

-- 告知 · 知悉个人信息安全事件时，平台应及时告知情况影响处置建议补救
def paragraph_21953 : Clause :=
  clause 21953 "5.2.5" "acf70736527ca346" [
    express .provider .duty .user [.«及时告知情况影响处置建议补救»] { required := [.«知悉个人信息安全事件»] },
    express .provider .duty .user [.«推送通知»]
      { required := [.«知悉个人信息安全事件»],
        excluded := [.«难以逐一告知»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«知悉个人信息安全事件», .«难以逐一告知»] },
    express .provider .duty .authority [.«按监管要求上报»] { required := [.«知悉个人信息安全事件», .«监管要求»] }]

-- 提示 · 使用风险
def paragraph_22158 : Clause :=
  clause 22158 "5.3" "1bc2bdadd4df3851" [] (reason := "使用风险")

-- 局限 · 平台对应的效果为不保证绝对安全
def paragraph_22167 : Clause :=
  clause 22167 "5.3.1" "e3d01d77503d2b55" [
    express .provider .effect .user [.«不保证绝对安全»],
    express .provider .effort .user [.«尽力确保个人信息安全»]]

-- 自护 · 平台可能出现可控范围外系统网络问题
def paragraph_22296 : Clause :=
  clause 22296 "5.3.2" "a62b5ed85bfbed03" [
    express .provider .possibility .user [.«出现可控范围外系统网络问题»],
    express .user .advice .provider [.«采取密码保密等积极措施»]]

-- 第三方 · 使用其他网站服务或资源时，平台无须直接保护第三方使用中提交的信息
def paragraph_22416 : Clause :=
  clause 22416 "5.3.3" "77254b1990e5d8f0" [
    express .provider .noDuty .user [.«直接保护第三方使用中提交的信息»] { required := [.«使用其他网站服务或资源»] }]

-- 信息权利 · 平台尽力尽力保护查阅复制更正补充删除撤回注销投诉与隐私设置权
def paragraph_22523 : Clause :=
  clause 22523 "@22523" "c779e95b83d0ea43" [
    express .provider .effort .user [.«尽力保护查阅复制更正补充删除撤回注销投诉与隐私设置权»]]

-- 撤回 · 特定功能依赖该信息且撤回同意或授权时，平台对应的效果为无法提供对应功能
def paragraph_22616 : Clause :=
  clause 22616 "@22616" "3d8be217d16aa499" [
    express .provider .effect .user [.«无法提供对应功能»] { required := [.«特定功能依赖该信息», .«撤回同意或授权»] },
    express .provider .ban .user [.«继续处理相应信息»] { required := [.«撤回同意或授权»] },
    express .provider .effect .user [.«不影响既往授权处理»] { required := [.«撤回同意或授权»] }]

-- 路径 · 平台可能管理路径因版本系统不同
def paragraph_22729 : Clause :=
  clause 22729 "@22729" "e0a9849216a8786f" [
    express .provider .possibility .user [.«管理路径因版本系统不同»]]

-- 设置 · 权限和账号管理
def paragraph_22768 : Clause :=
  clause 22768 "6.1" "3b40ac4feda5134a" [] (reason := "权限和账号管理")

-- 系统 · 权限操作
def paragraph_22777 : Clause :=
  clause 22777 "6.1.1" "12667853a4f7eb90" [] (reason := "权限操作")

-- 系统撤回 · 用户可系统开关权限调整同意或撤回
def paragraph_22790 : Clause :=
  clause 22790 "6.1.1.a" "a0b91e48b7c84afb" [
    express .user .permission .provider [.«系统开关权限调整同意或撤回»],
    express .provider .ban .user [.«继续收集相应权限信息»] { required := [.«已撤回系统权限»] }]

-- 平台授权 · 使用开放平台产品后时，用户可在相应产品中撤回授权
def paragraph_22901 : Clause :=
  clause 22901 "6.1.1.b" "05e6b3f109811558" [
    express .user .permission .provider [.«在相应产品中撤回授权»] { required := [.«使用开放平台产品后»] }]

-- 消息 · 用户可设置设备系统通知及形式、设置应用通知范围形式
def paragraph_22942 : Clause :=
  clause 22942 "6.1.1.c" "2cb88a534f187850" [
    express .user .permission .provider [.«设置设备系统通知及形式», .«设置应用通知范围形式»]]

-- 账号 · 安全及联系
def paragraph_23024 : Clause :=
  clause 23024 "6.1.2" "89e8a51aeb61aa9a" [] (reason := "安全及联系")

-- 搜索 · 用户可控制是否可依联系信息被找到
def paragraph_23035 : Clause :=
  clause 23035 "6.1.2.a" "a37a4648dce4cdc1" [
    express .user .permission .provider [.«控制是否可依联系信息被找到»],
    express .otherUser .effect .provider [.«可按勾选方式搜索到»] { required := [.«主动开启搜索»] }]

-- 好友 · 用户可设置添加方式可见信息及场景
def paragraph_23115 : Clause :=
  clause 23115 "6.1.2.b" "1aa54b6ed7a1e0ef" [
    express .user .permission .provider [.«设置添加方式可见信息及场景»]]

-- 安全中心 · 用户可查询修改登录手机邮箱、设置修改密码、管理登录设备
def paragraph_23213 : Clause :=
  clause 23213 "6.1.2.c" "6c8faf6a8f169827" [
    express .user .permission .provider [.«查询修改登录手机邮箱», .«设置修改密码», .«管理登录设备»]]

-- 个人权利 · 查询及控制
def paragraph_23302 : Clause :=
  clause 23302 "6.2" "17b55d06b953fe6a" [] (reason := "查询及控制")

-- 控制 · 更正删除
def paragraph_23315 : Clause :=
  clause 23315 "6.2.1" "44863e03e61e12c1" [] (reason := "更正删除")

-- 个人资料 · 个人用户时，用户可查询修改头像姓名别名签名
def paragraph_23333 : Clause :=
  clause 23333 "6.2.1.a" "f3030de66c596da8" [
    express .user .permission .provider [.«查询修改头像姓名别名签名»] { required := [.«个人用户»] }]

-- 组织资料 · 授权用户时，用户可查询企业配置资料
def paragraph_23378 : Clause :=
  clause 23378 "6.2.1.b" "6477a0902489c8ef" [
    express .user .permission .provider [.«查询企业配置资料»] { required := [.«授权用户»] },
    express .user .permission .organization [.«向企业申请更正»] { required := [.«授权用户», .«希望修改资料»] },
    express .organization .power .user [.«决定留存策略及发起删除»] { required := [.«授权用户», .«组织需要»] }]

-- 状态 · 用户可增改个人状态及取消请假日程会议同步
def paragraph_23531 : Clause :=
  clause 23531 "6.2.1.c" "9a80fdc9925f6d97" [
    express .user .permission .provider [.«增改个人状态及取消请假日程会议同步»]]

-- 联系人 · 用户可查询添加联系人
def paragraph_23591 : Clause :=
  clause 23591 "6.2.1.d" "bcf549aa3b7ccee9" [
    express .user .permission .provider [.«查询添加联系人»],
    express .user .permission .provider [.«删除联系人»] { excluded := [.«授权用户的内部设置联系人»] },
    express .user .effect .provider [.«无法删除组织内部联系人»] { required := [.«授权用户», .«管理员设置内部联系人»] }]

-- 收藏 · 用户可查询删除收藏
def paragraph_23652 : Clause :=
  clause 23652 "6.2.1.e" "594e0fe2e1d78681" [
    express .user .permission .provider [.«查询删除收藏»]]

-- 功能调整 · 用户可按功能调整或取消点赞收藏
def paragraph_23679 : Clause :=
  clause 23679 "6.2.1.f" "7d8cab9cda5e6fb9" [
    express .user .permission .provider [.«按功能调整或取消点赞收藏»]]

-- 时区 · 用户可自定跟随或隐藏对外时区
def paragraph_23751 : Clause :=
  clause 23751 "6.2.1.g" "e23978a39bea1ad1" [
    express .user .permission .provider [.«自定跟随或隐藏对外时区»],
    express .provider .effect .user [.«不影响本人可见时间»] { required := [.«调整对外时区»] }]

-- 日历 · 用户可查看更改日历时区方式
def paragraph_23852 : Clause :=
  clause 23852 "6.2.1.h" "6e9e65fb9fcbeca7" [
    express .user .permission .provider [.«查看更改日历时区方式»]]

-- 初始信息 · 安全或身份识别需要时，用户可能不能自主修改部分初始注册信息
def paragraph_23884 : Clause :=
  clause 23884 "6.2.1@23884" "d85ccf1522d5223f" [
    express .user .possibility .provider [.«不能自主修改部分初始注册信息»] { required := [.«安全或身份识别需要»] },
    express .user .advice .provider [.«按政策联系»] { required := [.«确需修改»] }]

-- 导出 · 联系方式与处理人
def paragraph_23975 : Clause :=
  clause 23975 "6.2.2" "7b2f157fd1c3b501" [] (reason := "联系方式与处理人")

-- 权利请求 · 有权主体提出个人信息权利诉求时，用户可通过客服或邮件联系
def paragraph_23987 : Clause :=
  clause 23987 "6.2.2.a" "15242335968f158b" [
    express .user .permission .provider [.«通过客服或邮件联系»] { required := [.«有权主体提出个人信息权利诉求»] },
    express .provider .duty .user [.«尽快审核»] { required := [.«收到个人信息权利请求»] },
    express .provider .duty .user [.«十五个工作日内回复»] { required := [.«收到个人信息权利请求», .«已验证身份»] }]

-- 组织导出 · 授权用户且组织作为处理者，复制或导出组织处理信息或主张相关个人权益时，用户应联系企业或管理员
def paragraph_24103 : Clause :=
  clause 24103 "6.2.2.b" "38848b3ccf306e97" [
    express .user .duty .organization [.«联系企业或管理员»]
      { required := [.«授权用户», .«组织作为处理者»],
        alternatives := [.«复制或导出组织处理信息», .«主张相关个人权益»] }]

-- 可见性 · 范围控制
def paragraph_24188 : Clause :=
  clause 24188 "6.2.3" "69901f67b0aea4d4" [] (reason := "范围控制")

-- 搜索默认 · 用户可控制是否可依联系信息被找到
def paragraph_24201 : Clause :=
  clause 24201 "6.2.3.a" "62470e8e67e4d858" [
    express .user .permission .provider [.«控制是否可依联系信息被找到»],
    express .provider .effect .user [.«默认关闭联系信息搜索»],
    express .otherUser .effect .provider [.«可按勾选方式搜索到»] { required := [.«主动开启搜索»] }]

-- 添加 · 用户可设置添加方式可见信息及场景
def paragraph_24296 : Clause :=
  clause 24296 "6.2.3.b" "3801a21587fd2145" [
    express .user .permission .provider [.«设置添加方式可见信息及场景»]]

-- 单聊 · 用户可控制单聊用户类型
def paragraph_24398 : Clause :=
  clause 24398 "6.2.3.c" "5c61a0899859669c" [
    express .user .permission .provider [.«控制单聊用户类型»]]

-- 屏蔽 · 用户可查询编辑屏蔽名单
def paragraph_24444 : Clause :=
  clause 24444 "6.2.3.d" "2a380ffc822018d8" [
    express .user .permission .provider [.«查询编辑屏蔽名单»],
    express .otherUser .effect .provider [.«无法单聊或协作»] { required := [.«已被屏蔽»] }]

-- 管理员 · 企业处理的个人信息且无法经功能行使权利时，用户可向管理员提交权利主张
def paragraph_24501 : Clause :=
  clause 24501 "6.2.3@24501" "3495157ec3ce8ad8" [
    express .user .permission .organization [.«向管理员提交权利主张»]
      { required := [.«企业处理的个人信息», .«无法经功能行使权利»] }]

-- 注销 · 个人与成员
def paragraph_24546 : Clause :=
  clause 24546 "6.3" "3613dd09afb1cfd0" [] (reason := "个人与成员")

-- 个人注销 · 个人用户且已登录时，用户可在线提交注销申请
def paragraph_24555 : Clause :=
  clause 24555 "6.3.1" "d2fe8cf1e9f90ba6" [
    express .user .permission .provider [.«在线提交注销申请»] { required := [.«个人用户», .«已登录»] },
    express .user .advice .provider [.«参照统一账号须知»]
      { required := [.«使用统一账号»] }]
    (needs := ["豆包飞书账号服务使用须知@DB"])

-- 组织注销 · 授权用户，退出组织或管理员操作离职或组织解散团队时，用户可能实现组织身份账号注销
def paragraph_24655 : Clause :=
  clause 24655 "6.3.2" "0da7d59a708ed4f9" [
    express .user .possibility .provider [.«实现组织身份账号注销»]
      { required := [.«授权用户»],
        alternatives := [.«退出组织», .«管理员操作离职», .«组织解散团队»] },
    express .organization .power .user [.«注销组织或授权账号»] { required := [.«组织需要»] },
    express .user .advice .provider [.«联系企业或管理员»] { required := [.«有疑问»] },
    express .user .power .provider [.«经设置注销企业账号»]
      { required := [.«授权用户», .«企业同意», .«满足注销协议»] }]
    (needs := ["账号注销协议"])

-- 投诉 · 联系渠道
def paragraph_24813 : Clause :=
  clause 24813 "6.4" "3a9e456f8fd65446" [] (reason := "联系渠道")

-- 反馈 · 有意见或认为权益可能受侵害或发现相关线索时，用户可联系客服或所列渠道
def paragraph_24827 : Clause :=
  clause 24827 "6.4@24827" "cb5287d1afa18cc4" [
    express .user .permission .provider [.«联系客服或所列渠道»]
      { alternatives := [.«有意见», .«认为权益可能受侵害», .«发现相关线索»] },
    express .provider .effect .user [.«申请麦克风权限»] { required := [.«使用客服语音»] }]

-- 查阅 · 查看政策
def paragraph_24951 : Clause :=
  clause 24951 "6.5" "a1d8770ae6098092" [] (reason := "查看政策")

-- 查看 · 在注册页或已登录时，用户可查看政策全文
def paragraph_24962 : Clause :=
  clause 24962 "6.5.1" "01b51bfee57870aa" [
    express .user .permission .provider [.«查看政策全文»] { alternatives := [.«在注册页», .«已登录»] }]

-- 功能差异 · 平台可能功能因设备版本采购和组织设置不同
def paragraph_25014 : Clause :=
  clause 25014 "6.5.2" "4b091af75f052c70" [
    express .provider .possibility .user [.«功能因设备版本采购和组织设置不同»]]

-- 停运 · 独立的停运告知和删除条款
def paragraph_25132 : Clause :=
  clause 25132 "6.6" "1fa4faa82ac81966" [] (reason := "独立的停运告知和删除条款")

-- 停运处理 · 本条未重述第4.2.1条例外，留待联读
def paragraph_25146 : Clause :=
  clause 25146 "6.6@25146" "0a6ee09ce8fa8b57" [
    express .provider .duty .user [.«及时停止收集», .«逐一送达或公告停运», .«删除或匿名化持有个人信息»]
      { required := [.«停止运营»] }]

-- 未成年 · 平台对应的效果为办公协作面向组织
def paragraph_25226 : Clause :=
  clause 25226 "7.1" "e963191b9878c339" [
    express .provider .effect .user [.«办公协作面向组织»],
    express .minor .ban .provider [.«通过统一账号使用飞书»] { required := [.«未满十八岁»] }]

-- 修改 · 平台对应的效果为适时修订且同等效力
def paragraph_25293 : Clause :=
  clause 25293 "8.1" "a7cd8cfd2c13b8d4" [
    express .provider .effect .user [.«适时修订且同等效力»],
    express .provider .ban .user [.«削减现行政策权利»] { excluded := [.«明确同意»] }]

-- 通知 · 政策已更新时，平台应发出更新版本、生效前适当提醒更新
def paragraph_25403 : Clause :=
  clause 25403 "8.2" "4e405f0f7d9ee5eb" [
    express .provider .duty .user [.«发出更新版本», .«生效前适当提醒更新»] { required := [.«政策已更新»] },
    express .user .effect .provider [.«视为接受更新»] { required := [.«政策已更新», .«继续使用»] }]

-- 联系 · 平台对应的效果为本条运营者列北京飞书
def paragraph_25515 : Clause :=
  clause 25515 "9.1" "6bd30271e01bc17a" [
    express .provider .effect .user [.«本条运营者列北京飞书»],
    express .user .permission .provider [.«客服官网邮件或邮寄咨询反馈»],
    express .provider .duty .user [.«十五个工作日内回复»] { required := [.«收到联系资料», .«已验证身份», .«一般情形»] }]

-- 拒绝 · 身份无直接关联或无端重复或技术代价过高或危及他人合法权益或不切实际时，平台可能拒绝请求
def paragraph_25743 : Clause :=
  clause 25743 "9.2" "7a14d4b2fa63a1e9" [
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«身份无直接关联», .«无端重复», .«技术代价过高», .«危及他人合法权益», .«不切实际»] }]

-- 语言 · 语言版本冲突时，平台适用顺序为简体中文优先
def paragraph_25841 : Clause :=
  clause 25841 "10.1" "0e98053cadf64d8f" [
    express .provider .priority .user [.«简体中文优先»]
      { required := [.«语言版本冲突»] }
      (takesPriority := ["其他语言版本"])]
    (needs := ["其他语言版本"])

-- 标题 · 平台对应的效果为标题不影响解释
def paragraph_25895 : Clause :=
  clause 25895 "10.2" "101d481ddaf52247" [
    express .provider .effect .user [.«标题不影响解释»]]

-- 定义 · 已记录且与可识别或已识别自然人有关，排除已匿名化时，双方对应的效果为属个人信息
def paragraph_25949 : Clause :=
  clause 25949 "11.1" "354306f542a1b979" [
    express .parties .effect .provider [.«属个人信息»]
      { required := [.«已记录», .«与可识别或已识别自然人有关»],
        excluded := [.«已匿名化»] }]

-- 处理者 · 自主决定处理目的和方式时，相关主体对应的效果为自主决定目的方式者为处理者
def paragraph_26006 : Clause :=
  clause 26006 "11.2" "6a66f4e826bca259" [
    express .group .effect .provider [.«自主决定目的方式者为处理者»] { required := [.«自主决定处理目的和方式»] },
    express .provider .effect .user [.«飞书为受托处理者»] { required := [.«受企业委托处理企业控制数据»] }]

def agreement : Agreement where
  version := "feishu-privacy-cn-75f9b4ff43722530"
  operator := "北京飞书科技有限公司及其关联方，企业控制数据按相关场景受托处理"
  clauses := [
    paragraph_34, paragraph_37, paragraph_138, paragraph_243,
    paragraph_379, paragraph_520, paragraph_702, paragraph_812,
    paragraph_1126, paragraph_1234, paragraph_1243, paragraph_1255,
    paragraph_1501, paragraph_1657, paragraph_1666, paragraph_1770,
    paragraph_1936, paragraph_1974, paragraph_2049, paragraph_2117,
    paragraph_2337, paragraph_2533, paragraph_2740, paragraph_2829,
    paragraph_2917, paragraph_2962, paragraph_3077, paragraph_3188,
    paragraph_3197, paragraph_3307, paragraph_3371, paragraph_3436,
    paragraph_3509, paragraph_3553, paragraph_3561, paragraph_3603,
    paragraph_3890, paragraph_3943, paragraph_4089, paragraph_4164,
    paragraph_4174, paragraph_4504, paragraph_4532, paragraph_4608,
    paragraph_4695, paragraph_4805, paragraph_4875, paragraph_5056,
    paragraph_5221, paragraph_5273, paragraph_5324, paragraph_5625,
    paragraph_5670, paragraph_5732, paragraph_5789, paragraph_5844,
    paragraph_5870, paragraph_6116, paragraph_6385, paragraph_6394,
    paragraph_6585, paragraph_6597, paragraph_6673, paragraph_6766,
    paragraph_6824, paragraph_6883, paragraph_6978, paragraph_7046,
    paragraph_7053, paragraph_7168, paragraph_7292, paragraph_7299,
    paragraph_7559, paragraph_7690, paragraph_7799, paragraph_7813,
    paragraph_8082, paragraph_8213, paragraph_8381, paragraph_8661,
    paragraph_8888, paragraph_8902, paragraph_8947, paragraph_8959,
    paragraph_9098, paragraph_9244, paragraph_9419, paragraph_9539,
    paragraph_9713, paragraph_10187, paragraph_10547, paragraph_10557,
    paragraph_10589, paragraph_10631, paragraph_10669, paragraph_10728,
    paragraph_10792, paragraph_10998, paragraph_11007, paragraph_11054,
    paragraph_11067, paragraph_11123, paragraph_11290, paragraph_11377,
    paragraph_11526, paragraph_11542, paragraph_11676, paragraph_11686,
    paragraph_11759, paragraph_11873, paragraph_11883, paragraph_11894,
    paragraph_12077, paragraph_12209, paragraph_12277, paragraph_12287,
    paragraph_12506, paragraph_12515, paragraph_12624, paragraph_12636,
    paragraph_12650, paragraph_12757, paragraph_12773, paragraph_13138,
    paragraph_13243, paragraph_13430, paragraph_13449, paragraph_13633,
    paragraph_13648, paragraph_13699, paragraph_13720, paragraph_13739,
    paragraph_13765, paragraph_13791, paragraph_13834, paragraph_13860,
    paragraph_13904, paragraph_13925, paragraph_13969, paragraph_13985,
    paragraph_14052, paragraph_14067, paragraph_14088, paragraph_14430,
    paragraph_14617, paragraph_14671, paragraph_14745, paragraph_15026,
    paragraph_15138, paragraph_15190, paragraph_15261, paragraph_15427,
    paragraph_15483, paragraph_15588, paragraph_15604, paragraph_15869,
    paragraph_15935, paragraph_16071, paragraph_16479, paragraph_16509,
    paragraph_16665, paragraph_16821, paragraph_16848, paragraph_16944,
    paragraph_16960, paragraph_17005, paragraph_17045, paragraph_17194,
    paragraph_17204, paragraph_17260, paragraph_17392, paragraph_17565,
    paragraph_17730, paragraph_17840, paragraph_17907, paragraph_18028,
    paragraph_18046, paragraph_18055, paragraph_18151, paragraph_18189,
    paragraph_18318, paragraph_18329, paragraph_18384, paragraph_18395,
    paragraph_18473, paragraph_18486, paragraph_18533, paragraph_18552,
    paragraph_18758, paragraph_18874, paragraph_19072, paragraph_19191,
    paragraph_19469, paragraph_19551, paragraph_19632, paragraph_19701,
    paragraph_19719, paragraph_19858, paragraph_19865, paragraph_19995,
    paragraph_20002, paragraph_20072, paragraph_20095, paragraph_20152,
    paragraph_20214, paragraph_20234, paragraph_20253, paragraph_20295,
    paragraph_20321, paragraph_20358, paragraph_20377, paragraph_20418,
    paragraph_20449, paragraph_20458, paragraph_20510, paragraph_20752,
    paragraph_20856, paragraph_20865, paragraph_21000, paragraph_21080,
    paragraph_21108, paragraph_21138, paragraph_21237, paragraph_21246,
    paragraph_21387, paragraph_21405, paragraph_21511, paragraph_21663,
    paragraph_21832, paragraph_21953, paragraph_22158, paragraph_22167,
    paragraph_22296, paragraph_22416, paragraph_22523, paragraph_22616,
    paragraph_22729, paragraph_22768, paragraph_22777, paragraph_22790,
    paragraph_22901, paragraph_22942, paragraph_23024, paragraph_23035,
    paragraph_23115, paragraph_23213, paragraph_23302, paragraph_23315,
    paragraph_23333, paragraph_23378, paragraph_23531, paragraph_23591,
    paragraph_23652, paragraph_23679, paragraph_23751, paragraph_23852,
    paragraph_23884, paragraph_23975, paragraph_23987, paragraph_24103,
    paragraph_24188, paragraph_24201, paragraph_24296, paragraph_24398,
    paragraph_24444, paragraph_24501, paragraph_24546, paragraph_24555,
    paragraph_24655, paragraph_24813, paragraph_24827, paragraph_24951,
    paragraph_24962, paragraph_25014, paragraph_25132, paragraph_25146,
    paragraph_25226, paragraph_25293, paragraph_25403, paragraph_25515,
    paragraph_25743, paragraph_25841, paragraph_25895, paragraph_25949,
    paragraph_26006]

end Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff
