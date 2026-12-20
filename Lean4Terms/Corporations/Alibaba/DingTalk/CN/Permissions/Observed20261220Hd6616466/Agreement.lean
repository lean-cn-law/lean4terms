import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Permissions.Observed20261220Hd6616466

open Lean4Terms.Agreements

-- 版本 · 以页面标明的版本日期识别
def paragraph_49 : Clause :=
  clause 49 "@49" "6bf9a988018b09b6" [] (reason := "以页面标明的版本日期识别")

-- 申请 · 平台可能为功能与安全运行申请或使用系统权限
def paragraph_62 : Clause :=
  clause 62 "1" "55c2141b0718c969" [
    express .provider .possibility .user [.«为功能与安全运行申请或使用系统权限»]]

-- 列示 · 平台对应的效果为通过列表展示可能申请使用权限
def paragraph_107 : Clause :=
  clause 107 "2" "ad77aea81ebe7164" [
    express .provider .effect .user [.«通过列表展示可能申请使用权限»],
    express .user .permission .provider [.«按需管理权限»]]

-- 调整 · 产品升级时，平台可能变动权限种类及目的
def paragraph_171 : Clause :=
  clause 171 "3" "24651a48afbbd753" [
    express .provider .possibility .user [.«变动权限种类及目的»] { required := [.«产品升级»] },
    express .provider .duty .user [.«及时调整列表»] { required := [.«权限种类或目的变动»] }]

-- 组件 · 平台可能功能与安全所需接入第三方组件
def paragraph_241 : Clause :=
  clause 241 "4" "05bbc360c463846d" [
    express .provider .possibility .user [.«功能与安全所需接入第三方组件»],
    express .external .possibility .user [.«申请或使用系统权限»] { required := [.«接入第三方组件»] }]

-- 插件 · 第三方插件或小程序且业务功能必需时，第三方可能申请或使用系统权限
def paragraph_305 : Clause :=
  clause 305 "5" "4869353579518aa0" [
    express .external .possibility .user [.«申请或使用系统权限»] { required := [.«第三方插件或小程序», .«业务功能必需»] }]

-- 通用 · 双方对应的效果为共同适用钉钉并在表列单独场景目的
def paragraph_380 : Clause :=
  clause 380 "6" "b7326757cda0a09e" [
    express .parties .effect .provider [.«共同适用钉钉并在表列单独场景目的»]]

-- 系统 · 安卓分组
def paragraph_414 : Clause :=
  clause 414 "6@414" "938d5980a8eb5710" [] (reason := "安卓分组")

-- 表头 · 安卓权限名
def paragraph_427 : Clause :=
  clause 427 "6@427" "747a68b6620bc2ce" [] (reason := "安卓权限名")

-- 表头 · 安卓功能
def paragraph_432 : Clause :=
  clause 432 "6@432" "e2f25a7c5b1b583f" [] (reason := "安卓功能")

-- 表头 · 安卓目的
def paragraph_439 : Clause :=
  clause 439 "6@439" "17715332c7d095be" [] (reason := "安卓目的")

-- 权限 · 双方对应的效果为安卓媒体位置权限
def paragraph_447 : Clause :=
  clause 447 "6@447" "5af1a163a6fc3141" [
    express .parties .effect .provider [.«安卓媒体位置权限»]] (sources := [427])

-- 功能 · 双方对应的效果为访问媒体文件地理位置
def paragraph_469 : Clause :=
  clause 469 "6@469" "3ad0f6195617d106" [
    express .parties .effect .provider [.«访问媒体文件地理位置»]] (sources := [432, 447])

-- 读取 · 双方对应的效果为从照片读取位置
def paragraph_483 : Clause :=
  clause 483 "6@483" "51b039320c7627d1" [
    express .parties .effect .provider [.«从照片读取位置»]] (sources := [432, 469])

-- 搜索 · 安卓且已开启智能图片搜索时，平台可能按位置分类搜索本地图片
def paragraph_494 : Clause :=
  clause 494 "6@494" "e06f2240b500532d" [
    express .provider .possibility .user [.«按位置分类搜索本地图片»]
      { required := [.«安卓», .«已开启智能图片搜索»] }] (sources := [439, 483])

-- 权限 · 双方对应的效果为安卓读取日历权限
def paragraph_536 : Clause :=
  clause 536 "6@536" "cab524e31d5b31f5" [
    express .parties .effect .provider [.«安卓读取日历权限»]] (sources := [427])

-- 功能 · 双方对应的效果为读取系统日历活动
def paragraph_555 : Clause :=
  clause 555 "6@555" "2d735b700db3b18c" [
    express .parties .effect .provider [.«读取系统日历活动»]] (sources := [432, 536])

-- 场景 · 安卓时，平台可能同步钉邮阿里邮箱手机及日志日程供创建展示管理任务提醒
def paragraph_567 : Clause :=
  clause 567 "6@567" "a087cde72f8fa32b" [
    express .provider .possibility .user [.«同步钉邮阿里邮箱手机及日志日程供创建展示管理任务提醒»]
      { required := [.«安卓»] }] (sources := [439, 555])

-- 权限 · 双方对应的效果为安卓编辑日历权限
def paragraph_641 : Clause :=
  clause 641 "6@641" "1b5853c7a7a46c9a" [
    express .parties .effect .provider [.«安卓编辑日历权限»]] (sources := [427])

-- 功能 · 双方对应的效果为添加修改系统日历活动
def paragraph_661 : Clause :=
  clause 661 "6@661" "96ebf0dee9655053" [
    express .parties .effect .provider [.«添加修改系统日历活动»]] (sources := [432, 641])

-- 权限 · 双方对应的效果为安卓相机权限
def paragraph_677 : Clause :=
  clause 677 "6@677" "b658bbf82bd58ccc" [
    express .parties .effect .provider [.«安卓相机权限»]] (sources := [427])

-- 功能 · 双方对应的效果为拍照录像扫码
def paragraph_687 : Clause :=
  clause 687 "6@687" "1741aced6a803a59" [
    express .parties .effect .provider [.«拍照录像扫码»]] (sources := [432, 677])

-- 场景 · 安卓，人脸考勤或实人认证或直播或视频会议或拍照或特定场景授权人脸识别时，平台可能用相机
def paragraph_705 : Clause :=
  clause 705 "6@705" "a101c8584e9c9a70" [
    express .provider .possibility .user [.«用相机»]
      { required := [.«安卓»],
        alternatives := [.«人脸考勤», .«实人认证», .«直播», .«视频会议», .«拍照», .«特定场景授权人脸识别»] }] (sources := [439, 687])

-- 权限 · 双方对应的效果为安卓读通讯录权限
def paragraph_752 : Clause :=
  clause 752 "6@752" "bddec7208dce7704" [
    express .parties .effect .provider [.«安卓读通讯录权限»]] (sources := [427])

-- 功能 · 双方对应的效果为获取系统通讯录
def paragraph_772 : Clause :=
  clause 772 "6@772" "fa440f44b1cc2345" [
    express .parties .effect .provider [.«获取系统通讯录»]] (sources := [432, 752])

-- 场景 · 安卓且开启通讯录权限时，平台可能读通讯录推荐好友或匹配推荐同事
def paragraph_784 : Clause :=
  clause 784 "6@784" "003033bda03da86d" [
    express .provider .possibility .user [.«读通讯录推荐好友或匹配推荐同事»]
      { required := [.«安卓», .«开启通讯录权限»] }] (sources := [439, 772])

-- 权限 · 双方对应的效果为安卓写通讯录权限
def paragraph_823 : Clause :=
  clause 823 "6@823" "4d18f10e711a375d" [
    express .parties .effect .provider [.«安卓写通讯录权限»]] (sources := [427])

-- 功能 · 双方对应的效果为写入通讯录
def paragraph_838 : Clause :=
  clause 838 "6@838" "72a3ce55d87ad0d1" [
    express .parties .effect .provider [.«写入通讯录»]] (sources := [432, 823])

-- 功能 · 安卓时，平台可能写入系统通讯录
def paragraph_844 : Clause :=
  clause 844 "6@844" "8a11be39e833759a" [
    express .provider .possibility .user [.«写入系统通讯录»]
      { required := [.«安卓»] }] (sources := [432, 838])

-- 号码 · 目的句在通知信息处中断
def paragraph_855 : Clause :=
  clause 855 "6@855" "f0d32c3d695539ab" [
    express .provider .possibility .user [.«写入官方短信授权中心DING电话会议等号码»]
      { required := [.«安卓»] }] (sources := [439, 844])

-- 权限 · 双方对应的效果为安卓应用账号权限
def paragraph_908 : Clause :=
  clause 908 "6@908" "ada286f8a2e3a1e8" [
    express .parties .effect .provider [.«安卓应用账号权限»]] (sources := [427])

-- 功能 · 双方对应的效果为获取应用账号
def paragraph_921 : Clause :=
  clause 921 "6@921" "beea8e80ab29fb9f" [
    express .parties .effect .provider [.«获取应用账号»]] (sources := [432, 908])

-- 限定 · 安卓时，平台可能仅获取已装应用相关账号信息
def paragraph_928 : Clause :=
  clause 928 "6@928" "97b8c8bd63d04fde" [
    express .provider .possibility .user [.«仅获取已装应用相关账号信息»] { required := [.«安卓»] },
    express .parties .effect .provider [.«不能以该权限获取银行账号密码等敏感信息»]] (sources := [432, 921])

-- 登录 · 双方对应的效果为帮助第三方账号登录
def paragraph_984 : Clause :=
  clause 984 "6@984" "966e2086c29dd16d" [
    express .parties .effect .provider [.«帮助第三方账号登录»]] (sources := [439, 928])

-- 权限 · 双方对应的效果为安卓精准位置权限
def paragraph_1025 : Clause :=
  clause 1025 "6@1025" "77d0b657999c7b72" [
    express .parties .effect .provider [.«安卓精准位置权限»]] (sources := [427])

-- 功能 · 双方对应的效果为通过卫星或网络定位取精准位置
def paragraph_1053 : Clause :=
  clause 1053 "6@1053" "30cc65d58b33d546" [
    express .parties .effect .provider [.«通过卫星或网络定位取精准位置»]] (sources := [432, 1025])

-- 场景 · 安卓，安全保障或位置考勤或聊天发送位置或小程序地理服务或AI表格填写实时定位时，平台可能获取精准位置
def paragraph_1095 : Clause :=
  clause 1095 "6@1095" "7093ea2325c362da" [
    express .provider .possibility .user [.«获取精准位置»]
      { required := [.«安卓»],
        alternatives := [.«安全保障», .«位置考勤», .«聊天发送位置», .«小程序地理服务», .«AI表格填写实时定位»] },
    express .provider .possibility .user [.«获取精准位置»]
      { required := [.«安卓», .«钉钉智能办公网络设备用户»],
        alternatives := [.«扫码绑定网络设备», .«一键联网»] }] (sources := [439, 1053])

-- 权限 · 双方对应的效果为安卓粗略位置权限
def paragraph_1200 : Clause :=
  clause 1200 "6@1200" "29456bc36c4b2f05" [
    express .parties .effect .provider [.«安卓粗略位置权限»]] (sources := [427])

-- 功能 · 双方对应的效果为经网络取粗略位置
def paragraph_1230 : Clause :=
  clause 1230 "6@1230" "adf8b054e2e6f741" [
    express .parties .effect .provider [.«经网络取粗略位置»]] (sources := [432, 1200])

-- 场景 · 安卓，安全保障或无线网络考勤或AI表格填写实时定位时，平台可能获取粗略位置
def paragraph_1260 : Clause :=
  clause 1260 "6@1260" "9fed010da284411b" [
    express .provider .possibility .user [.«获取粗略位置»]
      { required := [.«安卓»],
        alternatives := [.«安全保障», .«无线网络考勤», .«AI表格填写实时定位»] },
    express .provider .possibility .user [.«获取粗略位置»]
      { required := [.«安卓», .«钉钉智能办公网络设备用户»],
        alternatives := [.«扫码绑定网络设备», .«一键联网»] }] (sources := [439, 1230])

-- 权限 · 双方对应的效果为安卓录音权限
def paragraph_1333 : Clause :=
  clause 1333 "6@1333" "8ba5670b90ddf4d5" [
    express .parties .effect .provider [.«安卓录音权限»]] (sources := [427])

-- 功能 · 双方对应的效果为使用麦克风录音
def paragraph_1349 : Clause :=
  clause 1349 "6@1349" "f009285a8744a277" [
    express .parties .effect .provider [.«使用麦克风录音»]] (sources := [432, 1333])

-- 场景 · 安卓，发布音视频或聊天语音输入或直播或音视频通话或会议时，平台可能使用麦克风
def paragraph_1359 : Clause :=
  clause 1359 "6@1359" "ec88b77a8530c12c" [
    express .provider .possibility .user [.«使用麦克风»]
      { required := [.«安卓»],
        alternatives := [.«发布音视频», .«聊天语音输入», .«直播», .«音视频通话或会议»] }] (sources := [439, 1349])

-- 权限 · 双方对应的效果为安卓读取外存权限
def paragraph_1416 : Clause :=
  clause 1416 "6@1416" "c8866f762faa5f51" [
    express .parties .effect .provider [.«安卓读取外存权限»]] (sources := [427])

-- 功能 · 双方对应的效果为读取手机存储数据
def paragraph_1446 : Clause :=
  clause 1446 "6@1446" "cf01ee72b6f9db08" [
    express .parties .effect .provider [.«读取手机存储数据»]] (sources := [432, 1416])

-- 场景 · 安卓时，平台可能读图片文件等供发布本地记录崩溃日志等
def paragraph_1463 : Clause :=
  clause 1463 "6@1463" "59237bc782333172" [
    express .provider .possibility .user [.«读图片文件等供发布本地记录崩溃日志等»]
      { required := [.«安卓»] }] (sources := [439, 1446])

-- 权限 · 双方对应的效果为安卓读音频权限
def paragraph_1514 : Clause :=
  clause 1514 "6@1514" "6ec3c2b4d2f82dfe" [
    express .parties .effect .provider [.«安卓读音频权限»]] (sources := [427])

-- 功能 · 双方对应的效果为读取音频
def paragraph_1531 : Clause :=
  clause 1531 "6@1531" "438a5b438f11841d" [
    express .parties .effect .provider [.«读取音频»]] (sources := [432, 1514])

-- 权限 · 双方对应的效果为安卓读视频权限
def paragraph_1540 : Clause :=
  clause 1540 "6@1540" "6041cc6e55a8a2a8" [
    express .parties .effect .provider [.«安卓读视频权限»]] (sources := [427])

-- 功能 · 双方对应的效果为读取视频
def paragraph_1557 : Clause :=
  clause 1557 "6@1557" "6675a133fffe073f" [
    express .parties .effect .provider [.«读取视频»]] (sources := [432, 1540])

-- 权限 · 双方对应的效果为安卓读图片权限
def paragraph_1566 : Clause :=
  clause 1566 "6@1566" "6ae1a39c86889b29" [
    express .parties .effect .provider [.«安卓读图片权限»]] (sources := [427])

-- 功能 · 双方对应的效果为读取图像
def paragraph_1584 : Clause :=
  clause 1584 "6@1584" "f9cd66499fedbf08" [
    express .parties .effect .provider [.«读取图像»]] (sources := [432, 1566])

-- 权限 · 双方对应的效果为安卓写入外存权限
def paragraph_1593 : Clause :=
  clause 1593 "6@1593" "376d5fe2ece5964f" [
    express .parties .effect .provider [.«安卓写入外存权限»]] (sources := [427])

-- 功能 · 双方对应的效果为写入外存
def paragraph_1624 : Clause :=
  clause 1624 "6@1624" "35d363e29c3b55c8" [
    express .parties .effect .provider [.«写入外存»]] (sources := [432, 1593])

-- 场景 · 安卓时，平台可能写入下载保存修改删除图片文件崩溃日志等
def paragraph_1635 : Clause :=
  clause 1635 "6@1635" "3699da595dfb8b98" [
    express .provider .possibility .user [.«写入下载保存修改删除图片文件崩溃日志等»]
      { required := [.«安卓»] }] (sources := [439, 1624])

-- 权限 · 双方对应的效果为安卓系统设置权限
def paragraph_1668 : Clause :=
  clause 1668 "6@1668" "a800dbcafa2706a0" [
    express .parties .effect .provider [.«安卓系统设置权限»]] (sources := [427])

-- 功能 · 双方对应的效果为修改系统设置
def paragraph_1683 : Clause :=
  clause 1683 "6@1683" "c3fcee0f537c2e4c" [
    express .parties .effect .provider [.«修改系统设置»]] (sources := [432, 1668])

-- 功能 · 双方对应的效果为修改系统设置
def paragraph_1690 : Clause :=
  clause 1690 "6@1690" "c3fcee0f537c2e4c" [
    express .parties .effect .provider [.«修改系统设置»]] (sources := [432, 1683])

-- 设置 · 安卓时，平台可能修改系统设置
def paragraph_1697 : Clause :=
  clause 1697 "6@1697" "a6cc9c9b765b10f7" [
    express .provider .possibility .user [.«修改系统设置»]
      { required := [.«安卓»] }] (sources := [439, 1690])

-- 权限 · 双方对应的效果为安卓传感器权限
def paragraph_1709 : Clause :=
  clause 1709 "6@1709" "1cd791235223b3ba" [
    express .parties .effect .provider [.«安卓传感器权限»]] (sources := [427])

-- 功能 · 双方对应的效果为访问加速度陀螺仪磁场旋转矢量等
def paragraph_1721 : Clause :=
  clause 1721 "6@1721" "aca724e9ba080abb" [
    express .parties .effect .provider [.«访问加速度陀螺仪磁场旋转矢量等»]] (sources := [432, 1709])

-- 场景 · 安卓，自动息屏或自动旋转或计步或辅助判断位置或摇一摇检测时，平台可能访问传感器
def paragraph_1745 : Clause :=
  clause 1745 "6@1745" "d589b654e5904ea4" [
    express .provider .possibility .user [.«访问传感器»]
      { required := [.«安卓»],
        alternatives := [.«自动息屏», .«自动旋转», .«计步», .«辅助判断位置», .«摇一摇检测»] }] (sources := [439, 1721])

-- 权限 · 双方对应的效果为安卓悬浮窗权限
def paragraph_1786 : Clause :=
  clause 1786 "6@1786" "0c660bf03aa5aa99" [
    express .parties .effect .provider [.«安卓悬浮窗权限»]] (sources := [427])

-- 功能 · 双方对应的效果为覆盖其他应用
def paragraph_1830 : Clause :=
  clause 1830 "6@1830" "48fe5662cd626241" [
    express .parties .effect .provider [.«覆盖其他应用»]] (sources := [432, 1786])

-- 场景 · 安卓，音视频会议或直播或已开启最近使用并打开最近使用页时，平台可能悬浮展示
def paragraph_1846 : Clause :=
  clause 1846 "6@1846" "a321ceb69cd528c8" [
    express .provider .possibility .user [.«悬浮展示»]
      { required := [.«安卓»],
        alternatives := [.«音视频会议», .«直播», .«已开启最近使用并打开最近使用页»] }] (sources := [439, 1830])

-- 权限 · 双方对应的效果为安卓通知权限
def paragraph_1911 : Clause :=
  clause 1911 "6@1911" "7696e5c1ccf913a8" [
    express .parties .effect .provider [.«安卓通知权限»]] (sources := [427])

-- 功能 · 双方对应的效果为手机通知
def paragraph_1930 : Clause :=
  clause 1930 "6@1930" "bc30be26ab339a8b" [
    express .parties .effect .provider [.«手机通知»]] (sources := [432, 1911])

-- 功能 · 双方对应的效果为手机通知推送
def paragraph_1935 : Clause :=
  clause 1935 "6@1935" "27e32d120294ac22" [
    express .parties .effect .provider [.«手机通知推送»]] (sources := [432, 1930])

-- 推送 · 安卓时，平台可能经手机发通知
def paragraph_1949 : Clause :=
  clause 1949 "6@1949" "27e32d120294ac22" [
    express .provider .possibility .user [.«经手机发通知»]
      { required := [.«安卓»] }] (sources := [439, 1935])

-- 权限 · 双方对应的效果为安卓运动识别权限
def paragraph_1963 : Clause :=
  clause 1963 "6@1963" "a490132a2754968c" [
    express .parties .effect .provider [.«安卓运动识别权限»]] (sources := [427])

-- 功能 · 双方对应的效果为访问运动和健身数据
def paragraph_1994 : Clause :=
  clause 1994 "6@1994" "a174ad36d442013c" [
    express .parties .effect .provider [.«访问运动和健身数据»]] (sources := [432, 1963])

-- 场景 · 安卓时，平台可能获取运动步数等
def paragraph_2004 : Clause :=
  clause 2004 "6@2004" "1b29e758a5fd1f81" [
    express .provider .possibility .user [.«获取运动步数等»]
      { required := [.«安卓»] }] (sources := [439, 1994])

-- 权限 · 双方对应的效果为安卓蓝牙扫描权限
def paragraph_2021 : Clause :=
  clause 2021 "6@2021" "153fd67e5ccd97c5" [
    express .parties .effect .provider [.«安卓蓝牙扫描权限»]] (sources := [427])

-- 功能 · 双方对应的效果为蓝牙扫描连接设备
def paragraph_2043 : Clause :=
  clause 2043 "6@2043" "623c05c524bf32d8" [
    express .parties .effect .provider [.«蓝牙扫描连接设备»]] (sources := [432, 2021])

-- 场景 · 安卓时，平台可能蓝牙扫描或连接硬件
def paragraph_2057 : Clause :=
  clause 2057 "6@2057" "92eb305f0dd7bfb3" [
    express .provider .possibility .user [.«蓝牙扫描或连接硬件»]
      { required := [.«安卓»] }] (sources := [439, 2043])

-- 配对 · 双方对应的效果为安卓蓝牙配对权限
def paragraph_2069 : Clause :=
  clause 2069 "6@2069" "7f3d5ea723a12a36" [
    express .parties .effect .provider [.«安卓蓝牙配对权限»]] (sources := [427, 2057])

-- 广播 · 双方对应的效果为安卓蓝牙广播权限
def paragraph_2098 : Clause :=
  clause 2098 "6@2098" "4746d45ef08437a0" [
    express .parties .effect .provider [.«安卓蓝牙广播权限»]] (sources := [427, 2057])

-- 系统 · 苹果系统分组
def paragraph_2129 : Clause :=
  clause 2129 "6@2129" "c7ec947e440d4b09" [] (reason := "苹果系统分组")

-- 表头 · 苹果系统权限名
def paragraph_2144 : Clause :=
  clause 2144 "6@2144" "f244850412e8652b" [] (reason := "苹果系统权限名")

-- 表头 · 苹果系统功能
def paragraph_2156 : Clause :=
  clause 2156 "6@2156" "0d1b2d6e571f97e5" [] (reason := "苹果系统功能")

-- 表头 · 苹果系统目的
def paragraph_2161 : Clause :=
  clause 2161 "6@2161" "17715332c7d095be" [] (reason := "苹果系统目的")

-- 权限 · 双方对应的效果为苹果系统相册添加权限
def paragraph_2169 : Clause :=
  clause 2169 "6@2169" "e261866cd4b256bc" [
    express .parties .effect .provider [.«苹果系统相册添加权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为添加相册内容
def paragraph_2203 : Clause :=
  clause 2203 "6@2203" "3ccd32c844e6654b" [
    express .parties .effect .provider [.«添加相册内容»]] (sources := [2156, 2169])

-- 场景 · 苹果系统时，平台可能写入下载保存修改删除图片文件崩溃日志等
def paragraph_2212 : Clause :=
  clause 2212 "6@2212" "3699da595dfb8b98" [
    express .provider .possibility .user [.«写入下载保存修改删除图片文件崩溃日志等»]
      { required := [.«苹果系统»] }] (sources := [2161, 2203])

-- 权限 · 双方对应的效果为苹果系统照片库权限
def paragraph_2245 : Clause :=
  clause 2245 "6@2245" "34f660825150df24" [
    express .parties .effect .provider [.«苹果系统照片库权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为读取相册内容
def paragraph_2276 : Clause :=
  clause 2276 "6@2276" "f7e07ba64b8051ee" [
    express .parties .effect .provider [.«读取相册内容»]] (sources := [2156, 2245])

-- 场景 · 苹果系统时，平台可能读图片文件等主要用于发布
def paragraph_2284 : Clause :=
  clause 2284 "6@2284" "11175299968580bf" [
    express .provider .possibility .user [.«读图片文件等主要用于发布»]
      { required := [.«苹果系统»] }] (sources := [2161, 2276])

-- 权限 · 双方对应的效果为苹果系统相机权限
def paragraph_2319 : Clause :=
  clause 2319 "6@2319" "a2c74586aa99fc21" [
    express .parties .effect .provider [.«苹果系统相机权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为使用摄像头
def paragraph_2344 : Clause :=
  clause 2344 "6@2344" "f9aa99fe2e53e878" [
    express .parties .effect .provider [.«使用摄像头»]] (sources := [2156, 2319])

-- 场景 · 苹果系统，人脸考勤或实人认证或直播或视频会议或拍照或特定场景授权人脸识别时，平台可能用相机
def paragraph_2350 : Clause :=
  clause 2350 "6@2350" "a101c8584e9c9a70" [
    express .provider .possibility .user [.«用相机»]
      { required := [.«苹果系统»],
        alternatives := [.«人脸考勤», .«实人认证», .«直播», .«视频会议», .«拍照», .«特定场景授权人脸识别»] }] (sources := [2161, 2344])

-- 权限 · 双方对应的效果为苹果系统使用时定位权限
def paragraph_2397 : Clause :=
  clause 2397 "6@2397" "605a875c680c3422" [
    express .parties .effect .provider [.«苹果系统使用时定位权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为仅在使用应用时取位置
def paragraph_2433 : Clause :=
  clause 2433 "6@2433" "5e6eb2558208fe1c" [
    express .parties .effect .provider [.«仅在使用应用时取位置»]] (sources := [2156, 2397])

-- 场景 · 苹果系统且正在使用应用，安全保障或位置考勤或聊天发送位置或小程序地理服务时，平台可能获取地理位置
def paragraph_2448 : Clause :=
  clause 2448 "6@2448" "3da0032e10fa4241" [
    express .provider .possibility .user [.«获取地理位置»]
      { required := [.«苹果系统», .«正在使用应用»],
        alternatives := [.«安全保障», .«位置考勤», .«聊天发送位置», .«小程序地理服务»] }] (sources := [2161, 2433])

-- 权限 · 双方对应的效果为苹果系统通讯录权限
def paragraph_2503 : Clause :=
  clause 2503 "6@2503" "e26f654150a331f6" [
    express .parties .effect .provider [.«苹果系统通讯录权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为读取通讯录
def paragraph_2530 : Clause :=
  clause 2530 "6@2530" "5147ecc75edb45e8" [
    express .parties .effect .provider [.«读取通讯录»]] (sources := [2156, 2503])

-- 场景 · 苹果系统且开启通讯录权限时，平台可能读通讯录推荐好友或匹配推荐同事
def paragraph_2538 : Clause :=
  clause 2538 "6@2538" "003033bda03da86d" [
    express .provider .possibility .user [.«读通讯录推荐好友或匹配推荐同事»]
      { required := [.«苹果系统», .«开启通讯录权限»] }] (sources := [2161, 2530])

-- 号码 · 本行列写入用途，末尾未完成的目的不作补写
def paragraph_2577 : Clause :=
  clause 2577 "6@2577" "f0d32c3d695539ab" [
    express .provider .possibility .user [.«写入官方短信授权中心DING电话会议等号码»]
      { required := [.«苹果系统»] }] (sources := [2161, 2503])

-- 权限 · 双方对应的效果为苹果系统日历完整访问权限
def paragraph_2630 : Clause :=
  clause 2630 "6@2630" "3a2ced0f46d664ad" [
    express .parties .effect .provider [.«苹果系统日历完整访问权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为读取日历
def paragraph_2668 : Clause :=
  clause 2668 "6@2668" "17c372d58c6d0f8d" [
    express .parties .effect .provider [.«读取日历»]] (sources := [2156, 2630])

-- 场景 · 苹果系统时，平台可能同步钉邮阿里邮箱手机及日志日程供创建展示管理任务提醒
def paragraph_2673 : Clause :=
  clause 2673 "6@2673" "a087cde72f8fa32b" [
    express .provider .possibility .user [.«同步钉邮阿里邮箱手机及日志日程供创建展示管理任务提醒»]
      { required := [.«苹果系统»] }] (sources := [2161, 2668])

-- 日历 · 双方对应的效果为苹果系统日历权限
def paragraph_2747 : Clause :=
  clause 2747 "6@2747" "5029e79293643efd" [
    express .parties .effect .provider [.«苹果系统日历权限»]] (sources := [2144, 2673])

-- 权限 · 双方对应的效果为苹果系统麦克风权限
def paragraph_2779 : Clause :=
  clause 2779 "6@2779" "92e54e8730a87d26" [
    express .parties .effect .provider [.«苹果系统麦克风权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为使用麦克风
def paragraph_2808 : Clause :=
  clause 2808 "6@2808" "68554479a735bfba" [
    express .parties .effect .provider [.«使用麦克风»]] (sources := [2156, 2779])

-- 场景 · 苹果系统，发布音视频或聊天语音输入或直播或音视频通话或会议时，平台可能使用麦克风
def paragraph_2814 : Clause :=
  clause 2814 "6@2814" "ec88b77a8530c12c" [
    express .provider .possibility .user [.«使用麦克风»]
      { required := [.«苹果系统»],
        alternatives := [.«发布音视频», .«聊天语音输入», .«直播», .«音视频通话或会议»] }] (sources := [2161, 2808])

-- 权限 · 双方对应的效果为苹果系统运动权限
def paragraph_2871 : Clause :=
  clause 2871 "6@2871" "6150412092a1a51c" [
    express .parties .effect .provider [.«苹果系统运动权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为使用运动追踪设备
def paragraph_2896 : Clause :=
  clause 2896 "6@2896" "acc17f64cb8797f7" [
    express .parties .effect .provider [.«使用运动追踪设备»]] (sources := [2156, 2871])

-- 场景 · 苹果系统时，平台可能适配运动健康应用获取步数等
def paragraph_2905 : Clause :=
  clause 2905 "6@2905" "d8f86cb129ec2db4" [
    express .provider .possibility .user [.«适配运动健康应用获取步数等»]
      { required := [.«苹果系统»] }] (sources := [2161, 2896])

-- 权限 · 双方对应的效果为苹果系统健康分享权限
def paragraph_2929 : Clause :=
  clause 2929 "6@2929" "c2c28b3da930d9f2" [
    express .parties .effect .provider [.«苹果系统健康分享权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为访问健康更新
def paragraph_2959 : Clause :=
  clause 2959 "6@2959" "d12c296e568e24b1" [
    express .parties .effect .provider [.«访问健康更新»]] (sources := [2156, 2929])

-- 权限 · 双方对应的效果为苹果系统健康更新权限
def paragraph_2970 : Clause :=
  clause 2970 "6@2970" "ee3c9e0610e269c0" [
    express .parties .effect .provider [.«苹果系统健康更新权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为写入健康更新
def paragraph_3001 : Clause :=
  clause 3001 "6@3001" "b70097c5bc67ad99" [
    express .parties .effect .provider [.«写入健康更新»]] (sources := [2156, 2970])

-- 权限 · 双方对应的效果为苹果系统本地网络权限
def paragraph_3012 : Clause :=
  clause 3012 "6@3012" "a2906664dc174774" [
    express .parties .effect .provider [.«苹果系统本地网络权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为访问本地网络
def paragraph_3043 : Clause :=
  clause 3043 "6@3043" "93d71bcf0898afae" [
    express .parties .effect .provider [.«访问本地网络»]] (sources := [2156, 3012])

-- 场景 · 苹果系统且投屏时，平台可能使用本地网络
def paragraph_3050 : Clause :=
  clause 3050 "6@3050" "4bd708ed0a036f16" [
    express .provider .possibility .user [.«使用本地网络»]
      { required := [.«苹果系统», .«投屏»] }] (sources := [2161, 3043])

-- 权限 · 双方对应的效果为苹果系统持续蓝牙权限
def paragraph_3061 : Clause :=
  clause 3061 "6@3061" "7d0d8941a4f0b3e1" [
    express .parties .effect .provider [.«苹果系统持续蓝牙权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为后台访问蓝牙
def paragraph_3095 : Clause :=
  clause 3095 "6@3095" "b9a33b9edc7b1776" [
    express .parties .effect .provider [.«后台访问蓝牙»]] (sources := [2156, 3061])

-- 场景 · 苹果系统，考勤机打卡或智能硬件配对时，平台可能使用蓝牙
def paragraph_3102 : Clause :=
  clause 3102 "6@3102" "987dea8fa3bf451f" [
    express .provider .possibility .user [.«使用蓝牙»]
      { required := [.«苹果系统»],
        alternatives := [.«考勤机打卡», .«智能硬件配对»] }] (sources := [2161, 3095])

-- 权限 · 双方对应的效果为苹果系统蓝牙外设权限
def paragraph_3129 : Clause :=
  clause 3129 "6@3129" "e63ee24f240dae8f" [
    express .parties .effect .provider [.«苹果系统蓝牙外设权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为前台访问蓝牙
def paragraph_3167 : Clause :=
  clause 3167 "6@3167" "946e3275b4eb0f17" [
    express .parties .effect .provider [.«前台访问蓝牙»]] (sources := [2156, 3129])

-- 权限 · 双方对应的效果为苹果系统面容权限
def paragraph_3179 : Clause :=
  clause 3179 "6@3179" "246e20f5e151a5bf" [
    express .parties .effect .provider [.«苹果系统面容权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为访问FaceID
def paragraph_3204 : Clause :=
  clause 3204 "6@3204" "eaed0d625baf6ff4" [
    express .parties .effect .provider [.«访问FaceID»]] (sources := [2156, 3179])

-- 场景 · 苹果系统且已开启安全密码锁且使用界面被锁定时，平台可能以面容解锁
def paragraph_3214 : Clause :=
  clause 3214 "6@3214" "274689bc1aa04aeb" [
    express .provider .possibility .user [.«以面容解锁»]
      { required := [.«苹果系统», .«已开启安全密码锁», .«使用界面被锁定»] }] (sources := [2161, 3204])

-- 权限 · 双方对应的效果为苹果系统语音助手权限
def paragraph_3255 : Clause :=
  clause 3255 "6@3255" "59f3f56dc8e004dc" [
    express .parties .effect .provider [.«苹果系统语音助手权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为使用Siri
def paragraph_3278 : Clause :=
  clause 3278 "6@3278" "aca83182b5858b0f" [
    express .parties .effect .provider [.«使用Siri»]] (sources := [2156, 3255])

-- 场景 · 苹果系统，发语音消息或开启语音会议时，平台可能语音唤起
def paragraph_3285 : Clause :=
  clause 3285 "6@3285" "a3e31b5032ce82a9" [
    express .provider .possibility .user [.«语音唤起»]
      { required := [.«苹果系统»],
        alternatives := [.«发语音消息», .«开启语音会议»] }] (sources := [2161, 3278])

-- 权限 · 双方对应的效果为苹果系统近场通信权限
def paragraph_3316 : Clause :=
  clause 3316 "6@3316" "1dec24a90b343723" [
    express .parties .effect .provider [.«苹果系统近场通信权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为访问NFC
def paragraph_3342 : Clause :=
  clause 3342 "6@3342" "b561c06ddc407947" [
    express .parties .effect .provider [.«访问NFC»]] (sources := [2156, 3316])

-- 场景 · 苹果系统时，平台可能读取考勤机等芯片信息
def paragraph_3348 : Clause :=
  clause 3348 "6@3348" "90202207452c82e4" [
    express .provider .possibility .user [.«读取考勤机等芯片信息»]
      { required := [.«苹果系统»] }] (sources := [2161, 3342])

-- 权限 · 双方对应的效果为苹果系统跟踪权限
def paragraph_3365 : Clause :=
  clause 3365 "6@3365" "b551cb2e7858a3f7" [
    express .parties .effect .provider [.«苹果系统跟踪权限»]] (sources := [2144])

-- 功能 · 双方对应的效果为读取IDFA
def paragraph_3396 : Clause :=
  clause 3396 "6@3396" "a50bbaecb02db6f0" [
    express .parties .effect .provider [.«读取IDFA»]] (sources := [2156, 3365])

-- 场景 · 苹果系统时，平台可能读IDFA优化广告体验
def paragraph_3403 : Clause :=
  clause 3403 "6@3403" "b322f4225f65ae29" [
    express .provider .possibility .user [.«读IDFA优化广告体验»]
      { required := [.«苹果系统»] }] (sources := [2161, 3396])

-- 系统 · 鸿蒙主表分组
def paragraph_3412 : Clause :=
  clause 3412 "6@3412" "0bf1e8544de45f76" [] (reason := "鸿蒙主表分组")

-- 表头 · 鸿蒙主表权限名
def paragraph_3425 : Clause :=
  clause 3425 "6@3425" "747a68b6620bc2ce" [] (reason := "鸿蒙主表权限名")

-- 表头 · 鸿蒙主表功能
def paragraph_3430 : Clause :=
  clause 3430 "6@3430" "e2f25a7c5b1b583f" [] (reason := "鸿蒙主表功能")

-- 表头 · 鸿蒙主表目的
def paragraph_3437 : Clause :=
  clause 3437 "6@3437" "17715332c7d095be" [] (reason := "鸿蒙主表目的")

-- 权限 · 双方对应的效果为鸿蒙主表加速计权限
def paragraph_3445 : Clause :=
  clause 3445 "6@3445" "f2a154592a004835" [
    express .parties .effect .provider [.«鸿蒙主表加速计权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为读取加速度数据
def paragraph_3475 : Clause :=
  clause 3475 "6@3475" "c026eb5e82bc7b74" [
    express .parties .effect .provider [.«读取加速度数据»]] (sources := [3430, 3445])

-- 场景 · 鸿蒙主表，自动息屏或自动旋转或计步或辅助判断位置时，平台可能读取加速度
def paragraph_3491 : Clause :=
  clause 3491 "6@3491" "b3eae1940e2bfa94" [
    express .provider .possibility .user [.«读取加速度»]
      { required := [.«鸿蒙主表»],
        alternatives := [.«自动息屏», .«自动旋转», .«计步», .«辅助判断位置»] }] (sources := [3437, 3475])

-- 权限 · 双方对应的效果为鸿蒙主表相机权限
def paragraph_3518 : Clause :=
  clause 3518 "6@3518" "b1edee1a9ea8f6d6" [
    express .parties .effect .provider [.«鸿蒙主表相机权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为使用相机
def paragraph_3541 : Clause :=
  clause 3541 "6@3541" "f1bddfd250d807c9" [
    express .parties .effect .provider [.«使用相机»]] (sources := [3430, 3518])

-- 场景 · 鸿蒙主表，人脸考勤或实人认证或直播或视频会议或拍照或特定场景授权人脸识别时，平台可能用相机
def paragraph_3550 : Clause :=
  clause 3550 "6@3550" "8cbb6417b7df6dd2" [
    express .provider .possibility .user [.«用相机»]
      { required := [.«鸿蒙主表»],
        alternatives := [.«人脸考勤», .«实人认证», .«直播», .«视频会议», .«拍照», .«特定场景授权人脸识别»] }] (sources := [3437, 3541])

-- 权限 · 双方对应的效果为鸿蒙主表麦克风权限
def paragraph_3598 : Clause :=
  clause 3598 "6@3598" "95ed2ee995553287" [
    express .parties .effect .provider [.«鸿蒙主表麦克风权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为使用麦克风
def paragraph_3625 : Clause :=
  clause 3625 "6@3625" "d7b64913a0108af1" [
    express .parties .effect .provider [.«使用麦克风»]] (sources := [3430, 3598])

-- 场景 · 鸿蒙主表，发布音视频或聊天语音输入或直播或音视频通话或会议时，平台可能使用麦克风
def paragraph_3635 : Clause :=
  clause 3635 "6@3635" "880b82a1b18a0bd3" [
    express .provider .possibility .user [.«使用麦克风»]
      { required := [.«鸿蒙主表»],
        alternatives := [.«发布音视频», .«聊天语音输入», .«直播», .«音视频通话或会议»] }] (sources := [3437, 3625])

-- 权限 · 双方对应的效果为鸿蒙主表互联网权限
def paragraph_3693 : Clause :=
  clause 3693 "6@3693" "ce572bb2d9058d50" [
    express .parties .effect .provider [.«鸿蒙主表互联网权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为访问互联网
def paragraph_3718 : Clause :=
  clause 3718 "6@3718" "aa6f692ca08f1587" [
    express .parties .effect .provider [.«访问互联网»]] (sources := [3430, 3693])

-- 场景 · 鸿蒙主表时，平台可能网络请求及获取网络状态
def paragraph_3733 : Clause :=
  clause 3733 "6@3733" "1d7eaf4a7f33ef6e" [
    express .provider .possibility .user [.«网络请求及获取网络状态»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 3718])

-- 权限 · 双方对应的效果为鸿蒙主表网络信息权限
def paragraph_3747 : Clause :=
  clause 3747 "6@3747" "bc253f37ab4c3c0a" [
    express .parties .effect .provider [.«鸿蒙主表网络信息权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为获取数据网络信息
def paragraph_3780 : Clause :=
  clause 3780 "6@3780" "a227404186d3755b" [
    express .parties .effect .provider [.«获取数据网络信息»]] (sources := [3430, 3747])

-- 场景 · 鸿蒙主表时，平台可能网络请求及获取网络状态
def paragraph_3793 : Clause :=
  clause 3793 "6@3793" "1d7eaf4a7f33ef6e" [
    express .provider .possibility .user [.«网络请求及获取网络状态»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 3780])

-- 权限 · 双方对应的效果为鸿蒙主表读取无线权限
def paragraph_3807 : Clause :=
  clause 3807 "6@3807" "3d7fefcc86a75f5c" [
    express .parties .effect .provider [.«鸿蒙主表读取无线权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为获取无线信息
def paragraph_3837 : Clause :=
  clause 3837 "6@3837" "b0c8b079b3f0d267" [
    express .parties .effect .provider [.«获取无线信息»]] (sources := [3430, 3807])

-- 场景 · 鸿蒙主表时，平台可能优化网络质量
def paragraph_3851 : Clause :=
  clause 3851 "6@3851" "224200be21deba20" [
    express .provider .possibility .user [.«优化网络质量»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 3837])

-- 权限 · 双方对应的效果为鸿蒙主表设置无线权限
def paragraph_3866 : Clause :=
  clause 3866 "6@3866" "7a988466518b89aa" [
    express .parties .effect .provider [.«鸿蒙主表设置无线权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为设置无线信息
def paragraph_3896 : Clause :=
  clause 3896 "6@3896" "4e4832761be356f5" [
    express .parties .effect .provider [.«设置无线信息»]] (sources := [3430, 3866])

-- 场景 · 鸿蒙主表且配置智能硬件时，平台可能扫描连接无线网络
def paragraph_3905 : Clause :=
  clause 3905 "6@3905" "ae0961b8fb1bfcbb" [
    express .provider .possibility .user [.«扫描连接无线网络»]
      { required := [.«鸿蒙主表», .«配置智能硬件»] }] (sources := [3437, 3896])

-- 权限 · 双方对应的效果为鸿蒙主表读通讯录权限
def paragraph_3925 : Clause :=
  clause 3925 "6@3925" "993b864d79918384" [
    express .parties .effect .provider [.«鸿蒙主表读通讯录权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为获取系统通讯录
def paragraph_3955 : Clause :=
  clause 3955 "6@3955" "fa440f44b1cc2345" [
    express .parties .effect .provider [.«获取系统通讯录»]] (sources := [3430, 3925])

-- 场景 · 鸿蒙主表且开启通讯录权限时，平台可能读通讯录推荐好友或匹配推荐同事
def paragraph_3967 : Clause :=
  clause 3967 "6@3967" "003033bda03da86d" [
    express .provider .possibility .user [.«读通讯录推荐好友或匹配推荐同事»]
      { required := [.«鸿蒙主表», .«开启通讯录权限»] }] (sources := [3437, 3955])

-- 权限 · 双方对应的效果为鸿蒙主表生物识别权限
def paragraph_4006 : Clause :=
  clause 4006 "6@4006" "bef42497db947fe2" [
    express .parties .effect .provider [.«鸿蒙主表生物识别权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为生物特征身份认证
def paragraph_4039 : Clause :=
  clause 4039 "6@4039" "6ef37fdd824a792a" [
    express .parties .effect .provider [.«生物特征身份认证»]] (sources := [3430, 4006])

-- 场景 · 鸿蒙主表且快速登录时，平台可能生物认证
def paragraph_4060 : Clause :=
  clause 4060 "6@4060" "9d5dc11179d5cb36" [
    express .provider .possibility .user [.«生物认证»]
      { required := [.«鸿蒙主表», .«快速登录»] }] (sources := [3437, 4039])

-- 权限 · 双方对应的效果为鸿蒙主表后台运行权限
def paragraph_4067 : Clause :=
  clause 4067 "6@4067" "637cc2b89894f583" [
    express .parties .effect .provider [.«鸿蒙主表后台运行权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为后台服务
def paragraph_4107 : Clause :=
  clause 4107 "6@4107" "45da0803bd818e5d" [
    express .parties .effect .provider [.«后台服务»]] (sources := [3430, 4067])

-- 场景 · 鸿蒙主表且切后台时，平台可能保障会议或直播正常进行
def paragraph_4114 : Clause :=
  clause 4114 "6@4114" "476ea99e7882715e" [
    express .provider .possibility .user [.«保障会议或直播正常进行»]
      { required := [.«鸿蒙主表», .«切后台»] }] (sources := [3437, 4107])

-- 权限 · 双方对应的效果为鸿蒙主表运行锁权限
def paragraph_4139 : Clause :=
  clause 4139 "6@4139" "f6ea4c902604e2fd" [
    express .parties .effect .provider [.«鸿蒙主表运行锁权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为获取运行锁
def paragraph_4168 : Clause :=
  clause 4168 "6@4168" "f117cd471d4437b2" [
    express .parties .effect .provider [.«获取运行锁»]] (sources := [3430, 4139])

-- 场景 · 鸿蒙主表时，平台可能后台持续运行
def paragraph_4174 : Clause :=
  clause 4174 "6@4174" "526bfe2b3fc6e8c7" [
    express .provider .possibility .user [.«后台持续运行»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 4168])

-- 权限 · 双方对应的效果为鸿蒙主表剪贴板权限
def paragraph_4187 : Clause :=
  clause 4187 "6@4187" "0d6763c9b7c538ae" [
    express .parties .effect .provider [.«鸿蒙主表剪贴板权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为读取剪贴板
def paragraph_4219 : Clause :=
  clause 4219 "6@4219" "62d09b87d0257e1a" [
    express .parties .effect .provider [.«读取剪贴板»]] (sources := [3430, 4187])

-- 场景 · 鸿蒙主表且已打开钉钉时，平台可能读剪贴板用于AI助理等交互
def paragraph_4227 : Clause :=
  clause 4227 "6@4227" "59e0fa62ab0444b4" [
    express .provider .possibility .user [.«读剪贴板用于AI助理等交互»]
      { required := [.«鸿蒙主表», .«已打开钉钉»] }] (sources := [3437, 4219])

-- 权限 · 双方对应的效果为鸿蒙主表接入蓝牙权限
def paragraph_4254 : Clause :=
  clause 4254 "6@4254" "163ec61f703515fd" [
    express .parties .effect .provider [.«鸿蒙主表接入蓝牙权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为允许接入蓝牙
def paragraph_4287 : Clause :=
  clause 4287 "6@4287" "5b1dff8c8098a8ad" [
    express .parties .effect .provider [.«允许接入蓝牙»]] (sources := [3430, 4254])

-- 场景 · 鸿蒙主表，考勤机打卡或智能硬件配对时，平台可能使用蓝牙
def paragraph_4296 : Clause :=
  clause 4296 "6@4296" "987dea8fa3bf451f" [
    express .provider .possibility .user [.«使用蓝牙»]
      { required := [.«鸿蒙主表»],
        alternatives := [.«考勤机打卡», .«智能硬件配对»] }] (sources := [3437, 4287])

-- 权限 · 双方对应的效果为鸿蒙主表使用蓝牙权限
def paragraph_4323 : Clause :=
  clause 4323 "6@4323" "61201e2741a11568" [
    express .parties .effect .provider [.«鸿蒙主表使用蓝牙权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为使用蓝牙
def paragraph_4353 : Clause :=
  clause 4353 "6@4353" "a2f6f1a37720157f" [
    express .parties .effect .provider [.«使用蓝牙»]] (sources := [3430, 4323])

-- 权限 · 双方对应的效果为鸿蒙主表发现蓝牙权限
def paragraph_4360 : Clause :=
  clause 4360 "6@4360" "8b87378ca9ecd871" [
    express .parties .effect .provider [.«鸿蒙主表发现蓝牙权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为发现蓝牙
def paragraph_4395 : Clause :=
  clause 4395 "6@4395" "694c00d91a748aed" [
    express .parties .effect .provider [.«发现蓝牙»]] (sources := [3430, 4360])

-- 权限 · 双方对应的效果为鸿蒙主表应用跟踪权限
def paragraph_4402 : Clause :=
  clause 4402 "6@4402" "f609985f647485a7" [
    express .parties .effect .provider [.«鸿蒙主表应用跟踪权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为获取鸿蒙OAID
def paragraph_4439 : Clause :=
  clause 4439 "6@4439" "60df98c4fe4a1876" [
    express .parties .effect .provider [.«获取鸿蒙OAID»]] (sources := [3430, 4402])

-- 场景 · 鸿蒙主表时，平台可能以OAID标识设备
def paragraph_4458 : Clause :=
  clause 4458 "6@4458" "6a1cbd46f265ccfa" [
    express .provider .possibility .user [.«以OAID标识设备»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 4439])

-- 权限 · 双方对应的效果为鸿蒙主表读取日历权限
def paragraph_4475 : Clause :=
  clause 4475 "6@4475" "7b6980923e989754" [
    express .parties .effect .provider [.«鸿蒙主表读取日历权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为读取系统日历活动
def paragraph_4505 : Clause :=
  clause 4505 "6@4505" "2d735b700db3b18c" [
    express .parties .effect .provider [.«读取系统日历活动»]] (sources := [3430, 4475])

-- 场景 · 鸿蒙主表时，平台可能同步钉邮阿里邮箱手机及日志日程供创建展示管理任务提醒
def paragraph_4517 : Clause :=
  clause 4517 "6@4517" "a087cde72f8fa32b" [
    express .provider .possibility .user [.«同步钉邮阿里邮箱手机及日志日程供创建展示管理任务提醒»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 4505])

-- 权限 · 双方对应的效果为鸿蒙主表编辑日历权限
def paragraph_4591 : Clause :=
  clause 4591 "6@4591" "66374dd5dec7952b" [
    express .parties .effect .provider [.«鸿蒙主表编辑日历权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为添加修改系统日历活动
def paragraph_4622 : Clause :=
  clause 4622 "6@4622" "96ebf0dee9655053" [
    express .parties .effect .provider [.«添加修改系统日历活动»]] (sources := [3430, 4591])

-- 权限 · 双方对应的效果为鸿蒙主表运动权限
def paragraph_4638 : Clause :=
  clause 4638 "6@4638" "210f92dea8b7fef0" [
    express .parties .effect .provider [.«鸿蒙主表运动权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为访问计步器传感器
def paragraph_4670 : Clause :=
  clause 4670 "6@4670" "f9f47eb7f9a9a347" [
    express .parties .effect .provider [.«访问计步器传感器»]] (sources := [3430, 4638])

-- 场景 · 鸿蒙主表时，平台可能取步数提升准确性
def paragraph_4679 : Clause :=
  clause 4679 "6@4679" "1ba123efe811d3de" [
    express .provider .possibility .user [.«取步数提升准确性»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 4670])

-- 权限 · 双方对应的效果为鸿蒙主表隐私窗口权限
def paragraph_4701 : Clause :=
  clause 4701 "6@4701" "887506e2680db6a5" [
    express .parties .effect .provider [.«鸿蒙主表隐私窗口权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为设置隐私窗口
def paragraph_4732 : Clause :=
  clause 4732 "6@4732" "51d9a349a3c8552e" [
    express .parties .effect .provider [.«设置隐私窗口»]] (sources := [3430, 4701])

-- 场景 · 鸿蒙主表时，平台可能设置隐私窗口禁止截屏录屏
def paragraph_4737 : Clause :=
  clause 4737 "6@4737" "8e837c2e6bad7104" [
    express .provider .possibility .user [.«设置隐私窗口禁止截屏录屏»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 4732])

-- 权限 · 双方对应的效果为鸿蒙主表粗略位置权限
def paragraph_4759 : Clause :=
  clause 4759 "6@4759" "560493b1581b1916" [
    express .parties .effect .provider [.«鸿蒙主表粗略位置权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为获取位置
def paragraph_4798 : Clause :=
  clause 4798 "6@4798" "d7365d378b72772b" [
    express .parties .effect .provider [.«获取位置»]] (sources := [3430, 4759])

-- 场景 · 鸿蒙主表，安全保障或位置考勤或聊天发送位置或小程序地理服务时，平台可能获取地理位置
def paragraph_4805 : Clause :=
  clause 4805 "6@4805" "12cff878cee0690e" [
    express .provider .possibility .user [.«获取地理位置»]
      { required := [.«鸿蒙主表»],
        alternatives := [.«安全保障», .«位置考勤», .«聊天发送位置», .«小程序地理服务»] },
    express .provider .possibility .user [.«获取地理位置»]
      { required := [.«鸿蒙主表», .«钉钉智能办公网络设备用户»],
        alternatives := [.«扫码绑定网络设备», .«一键联网»] }] (sources := [3437, 4798])

-- 定位 · 双方对应的效果为鸿蒙主表位置权限
def paragraph_4897 : Clause :=
  clause 4897 "6@4897" "12c24c99b4b42a8a" [
    express .parties .effect .provider [.«鸿蒙主表位置权限»]] (sources := [3425, 4805])

-- 权限 · 双方对应的效果为鸿蒙主表加速计权限
def paragraph_4926 : Clause :=
  clause 4926 "6@4926" "f2a154592a004835" [
    express .parties .effect .provider [.«鸿蒙主表加速计权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为读取加速度数据
def paragraph_4956 : Clause :=
  clause 4956 "6@4956" "c026eb5e82bc7b74" [
    express .parties .effect .provider [.«读取加速度数据»]] (sources := [3430, 4926])

-- 场景 · 鸿蒙主表，自动息屏或自动旋转或辅助判断位置或摇一摇检测时，平台可能读取加速度
def paragraph_4972 : Clause :=
  clause 4972 "6@4972" "b4b128ab3d12952a" [
    express .provider .possibility .user [.«读取加速度»]
      { required := [.«鸿蒙主表»],
        alternatives := [.«自动息屏», .«自动旋转», .«辅助判断位置», .«摇一摇检测»] }] (sources := [3437, 4956])

-- 权限 · 双方对应的效果为鸿蒙主表近场通信标签权限
def paragraph_5010 : Clause :=
  clause 5010 "6@5010" "df0158339d3029d6" [
    express .parties .effect .provider [.«鸿蒙主表近场通信标签权限»]] (sources := [3425])

-- 功能 · 双方对应的效果为读写NFC标签卡片
def paragraph_5034 : Clause :=
  clause 5034 "6@5034" "956481a37cca6ac9" [
    express .parties .effect .provider [.«读写NFC标签卡片»]] (sources := [3430, 5010])

-- 场景 · 鸿蒙主表时，平台可能读取考勤机等芯片信息
def paragraph_5050 : Clause :=
  clause 5050 "6@5050" "90202207452c82e4" [
    express .provider .possibility .user [.«读取考勤机等芯片信息»]
      { required := [.«鸿蒙主表»] }] (sources := [3437, 5034])

-- 系统 · 鸿蒙手表分组
def paragraph_5069 : Clause :=
  clause 5069 "6@5069" "47ff26ebfa2f2b7e" [] (reason := "鸿蒙手表分组")

-- 表头 · 鸿蒙手表权限名
def paragraph_5086 : Clause :=
  clause 5086 "6@5086" "747a68b6620bc2ce" [] (reason := "鸿蒙手表权限名")

-- 表头 · 鸿蒙手表功能
def paragraph_5091 : Clause :=
  clause 5091 "6@5091" "e2f25a7c5b1b583f" [] (reason := "鸿蒙手表功能")

-- 表头 · 鸿蒙手表目的
def paragraph_5098 : Clause :=
  clause 5098 "6@5098" "17715332c7d095be" [] (reason := "鸿蒙手表目的")

-- 权限 · 双方对应的效果为鸿蒙手表麦克风权限
def paragraph_5106 : Clause :=
  clause 5106 "6@5106" "95ed2ee995553287" [
    express .parties .effect .provider [.«鸿蒙手表麦克风权限»]] (sources := [5086])

-- 功能 · 双方对应的效果为使用麦克风
def paragraph_5133 : Clause :=
  clause 5133 "6@5133" "d7b64913a0108af1" [
    express .parties .effect .provider [.«使用麦克风»]] (sources := [5091, 5106])

-- 场景 · 鸿蒙手表时，平台可能会议访谈等录音
def paragraph_5143 : Clause :=
  clause 5143 "6@5143" "4b933877a866391e" [
    express .provider .possibility .user [.«会议访谈等录音»]
      { required := [.«鸿蒙手表»] }] (sources := [5098, 5133])

-- 权限 · 双方对应的效果为鸿蒙手表后台运行权限
def paragraph_5175 : Clause :=
  clause 5175 "6@5175" "637cc2b89894f583" [
    express .parties .effect .provider [.«鸿蒙手表后台运行权限»]] (sources := [5086])

-- 功能 · 双方对应的效果为保持后台服务运行
def paragraph_5215 : Clause :=
  clause 5215 "6@5215" "4668bd4bdba98ce7" [
    express .parties .effect .provider [.«保持后台服务运行»]] (sources := [5091, 5175])

-- 场景 · 鸿蒙手表且切后台时，平台可能保障录音等长任务连续完整
def paragraph_5226 : Clause :=
  clause 5226 "6@5226" "af025fdbddeda97e" [
    express .provider .possibility .user [.«保障录音等长任务连续完整»]
      { required := [.«鸿蒙手表», .«切后台»] }] (sources := [5098, 5215])

-- 权限 · 双方对应的效果为鸿蒙手表互联网权限
def paragraph_5266 : Clause :=
  clause 5266 "6@5266" "ce572bb2d9058d50" [
    express .parties .effect .provider [.«鸿蒙手表互联网权限»]] (sources := [5086])

-- 功能 · 双方对应的效果为访问互联网
def paragraph_5291 : Clause :=
  clause 5291 "6@5291" "1449c4f31c4cff79" [
    express .parties .effect .provider [.«访问互联网»]] (sources := [5091, 5266])

-- 场景 · 鸿蒙手表时，平台可能局域网发现设备传输数据
def paragraph_5308 : Clause :=
  clause 5308 "6@5308" "d47ac89df04b1da5" [
    express .provider .possibility .user [.«局域网发现设备传输数据»] { required := [.«鸿蒙手表»] },
    express .parties .effect .provider [.«云端同步和下载更新列为未来用途»]] (sources := [5098, 5291])

-- 权限 · 双方对应的效果为鸿蒙手表精准位置权限
def paragraph_5357 : Clause :=
  clause 5357 "6@5357" "12c24c99b4b42a8a" [
    express .parties .effect .provider [.«鸿蒙手表精准位置权限»]] (sources := [5086])

-- 功能 · 双方对应的效果为获取精准位置
def paragraph_5382 : Clause :=
  clause 5382 "6@5382" "1f6a1b6323eb8391" [
    express .parties .effect .provider [.«获取精准位置»]] (sources := [5091, 5357])

-- 场景 · 鸿蒙手表且无线快传时，平台可能以精准位置辅助发现设备优化传输
def paragraph_5391 : Clause :=
  clause 5391 "6@5391" "8b154f8ee44d9df5" [
    express .provider .possibility .user [.«以精准位置辅助发现设备优化传输»]
      { required := [.«鸿蒙手表», .«无线快传»] }] (sources := [5098, 5382])

-- 权限 · 双方对应的效果为鸿蒙手表粗略位置权限
def paragraph_5433 : Clause :=
  clause 5433 "6@5433" "560493b1581b1916" [
    express .parties .effect .provider [.«鸿蒙手表粗略位置权限»]] (sources := [5086])

-- 功能 · 双方对应的效果为获取大致位置
def paragraph_5472 : Clause :=
  clause 5472 "6@5472" "be054a366be52e8e" [
    express .parties .effect .provider [.«获取大致位置»]] (sources := [5091, 5433])

-- 场景 · 鸿蒙手表且无线快传，排除可获取精准位置时，平台可能以粗略位置辅助发现连接
def paragraph_5481 : Clause :=
  clause 5481 "6@5481" "4e44a93e84051f2c" [
    express .provider .possibility .user [.«以粗略位置辅助发现连接»]
      { required := [.«鸿蒙手表», .«无线快传»],
        excluded := [.«可获取精准位置»] }] (sources := [5098, 5472])

-- 权限 · 双方对应的效果为鸿蒙手表读取无线权限
def paragraph_5522 : Clause :=
  clause 5522 "6@5522" "3d7fefcc86a75f5c" [
    express .parties .effect .provider [.«鸿蒙手表读取无线权限»]] (sources := [5086])

-- 功能 · 双方对应的效果为获取无线信息
def paragraph_5552 : Clause :=
  clause 5552 "6@5552" "c88009dbb4685473" [
    express .parties .effect .provider [.«获取无线信息»]] (sources := [5091, 5522])

-- 场景 · 鸿蒙手表且无线快传时，平台可能获取连接状态及设备信息构建高速通道
def paragraph_5568 : Clause :=
  clause 5568 "6@5568" "26f0e4beea521696" [
    express .provider .possibility .user [.«获取连接状态及设备信息构建高速通道»]
      { required := [.«鸿蒙手表», .«无线快传»] }] (sources := [5098, 5552])

def agreement : Agreement where
  version := "alibaba-dingtalk-permissions-cn-d6616466f1180c26"
  operator := "钉钉（按钉钉基本功能隐私权政策识别运营主体）。鸿蒙主表与另列手表端分开核对"
  clauses := [
    paragraph_49, paragraph_62, paragraph_107, paragraph_171,
    paragraph_241, paragraph_305, paragraph_380, paragraph_414,
    paragraph_427, paragraph_432, paragraph_439, paragraph_447,
    paragraph_469, paragraph_483, paragraph_494, paragraph_536,
    paragraph_555, paragraph_567, paragraph_641, paragraph_661,
    paragraph_677, paragraph_687, paragraph_705, paragraph_752,
    paragraph_772, paragraph_784, paragraph_823, paragraph_838,
    paragraph_844, paragraph_855, paragraph_908, paragraph_921,
    paragraph_928, paragraph_984, paragraph_1025, paragraph_1053,
    paragraph_1095, paragraph_1200, paragraph_1230, paragraph_1260,
    paragraph_1333, paragraph_1349, paragraph_1359, paragraph_1416,
    paragraph_1446, paragraph_1463, paragraph_1514, paragraph_1531,
    paragraph_1540, paragraph_1557, paragraph_1566, paragraph_1584,
    paragraph_1593, paragraph_1624, paragraph_1635, paragraph_1668,
    paragraph_1683, paragraph_1690, paragraph_1697, paragraph_1709,
    paragraph_1721, paragraph_1745, paragraph_1786, paragraph_1830,
    paragraph_1846, paragraph_1911, paragraph_1930, paragraph_1935,
    paragraph_1949, paragraph_1963, paragraph_1994, paragraph_2004,
    paragraph_2021, paragraph_2043, paragraph_2057, paragraph_2069,
    paragraph_2098, paragraph_2129, paragraph_2144, paragraph_2156,
    paragraph_2161, paragraph_2169, paragraph_2203, paragraph_2212,
    paragraph_2245, paragraph_2276, paragraph_2284, paragraph_2319,
    paragraph_2344, paragraph_2350, paragraph_2397, paragraph_2433,
    paragraph_2448, paragraph_2503, paragraph_2530, paragraph_2538,
    paragraph_2577, paragraph_2630, paragraph_2668, paragraph_2673,
    paragraph_2747, paragraph_2779, paragraph_2808, paragraph_2814,
    paragraph_2871, paragraph_2896, paragraph_2905, paragraph_2929,
    paragraph_2959, paragraph_2970, paragraph_3001, paragraph_3012,
    paragraph_3043, paragraph_3050, paragraph_3061, paragraph_3095,
    paragraph_3102, paragraph_3129, paragraph_3167, paragraph_3179,
    paragraph_3204, paragraph_3214, paragraph_3255, paragraph_3278,
    paragraph_3285, paragraph_3316, paragraph_3342, paragraph_3348,
    paragraph_3365, paragraph_3396, paragraph_3403, paragraph_3412,
    paragraph_3425, paragraph_3430, paragraph_3437, paragraph_3445,
    paragraph_3475, paragraph_3491, paragraph_3518, paragraph_3541,
    paragraph_3550, paragraph_3598, paragraph_3625, paragraph_3635,
    paragraph_3693, paragraph_3718, paragraph_3733, paragraph_3747,
    paragraph_3780, paragraph_3793, paragraph_3807, paragraph_3837,
    paragraph_3851, paragraph_3866, paragraph_3896, paragraph_3905,
    paragraph_3925, paragraph_3955, paragraph_3967, paragraph_4006,
    paragraph_4039, paragraph_4060, paragraph_4067, paragraph_4107,
    paragraph_4114, paragraph_4139, paragraph_4168, paragraph_4174,
    paragraph_4187, paragraph_4219, paragraph_4227, paragraph_4254,
    paragraph_4287, paragraph_4296, paragraph_4323, paragraph_4353,
    paragraph_4360, paragraph_4395, paragraph_4402, paragraph_4439,
    paragraph_4458, paragraph_4475, paragraph_4505, paragraph_4517,
    paragraph_4591, paragraph_4622, paragraph_4638, paragraph_4670,
    paragraph_4679, paragraph_4701, paragraph_4732, paragraph_4737,
    paragraph_4759, paragraph_4798, paragraph_4805, paragraph_4897,
    paragraph_4926, paragraph_4956, paragraph_4972, paragraph_5010,
    paragraph_5034, paragraph_5050, paragraph_5069, paragraph_5086,
    paragraph_5091, paragraph_5098, paragraph_5106, paragraph_5133,
    paragraph_5143, paragraph_5175, paragraph_5215, paragraph_5226,
    paragraph_5266, paragraph_5291, paragraph_5308, paragraph_5357,
    paragraph_5382, paragraph_5391, paragraph_5433, paragraph_5472,
    paragraph_5481, paragraph_5522, paragraph_5552, paragraph_5568]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Permissions.Observed20261220Hd6616466
