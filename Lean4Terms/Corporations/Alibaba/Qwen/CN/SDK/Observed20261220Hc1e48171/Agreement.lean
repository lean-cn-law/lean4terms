import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.SDK.Observed20261220Hc1e48171

open Lean4Terms.Agreements

-- 组件 · 平台对应的效果为嵌入授权组件接口
def paragraph_47 : Clause :=
  clause 47 "@47" "fc52bd3b2d8a0634" [
    express .provider .effect .user [.«嵌入授权组件接口»],
    express .provider .duty .user [.«审慎严格监测安全»],
    express .provider .possibility .user [.«调整接入»] { required := [.«服务需求或业务变更»] },
    express .provider .duty .user [.«及时公开说明»] { required := [.«接入调整»] }]

-- 欢太推送 · OPPO推送时，第三方可能自采设备标识设置电量网络应用列表版本状态推送结果通知行为锁屏进程等
def paragraph_290 : Clause :=
  clause 290 "1" "40f2e16312427ac9" [
    express .external .possibility .user [.«自采设备标识设置电量网络应用列表版本状态推送结果通知行为锁屏进程等»]
      { required := [.«OPPO推送»] }]

-- 小米推送 · 小米推送时，第三方可能自采设备标识推送内容设备运营商及通知设置
def paragraph_642 : Clause :=
  clause 642 "2" "e539b8f42ca9534c" [
    express .external .possibility .user [.«自采设备标识推送内容设备运营商及通知设置»] { required := [.«小米推送»] }]

-- 维沃推送 · vivo推送时，第三方可能自采标识应用安装运行信息厂商网络国家码设备类型
def paragraph_801 : Clause :=
  clause 801 "3" "aa5551373603a83f" [
    express .external .possibility .user [.«自采标识应用安装运行信息厂商网络国家码设备类型»] { required := [.«vivo推送»] },
    express .external .possibility .user [.«采IMEI»] { required := [.«vivo推送», .«安卓九以下»] }]

-- 华为推送 · 华为推送时，第三方可能自采应用设备网络信息
def paragraph_1075 : Clause :=
  clause 1075 "4" "0f0bd320683b172e" [
    express .external .possibility .user [.«自采应用设备网络信息»] { required := [.«华为推送»] },
    express .external .ban .user [.«上传系统设置运营商SSID及IP至华为服务器»] { required := [.«华为推送»] }]

-- 荣耀推送 · 荣耀推送时，第三方可能自采AAID推送令牌应用标识包名
def paragraph_1284 : Clause :=
  clause 1284 "5" "03c0c9514ccd3d6f" [
    express .external .possibility .user [.«自采AAID推送令牌应用标识包名»] { required := [.«荣耀推送»] }]

-- 友盟 · 友盟推送或分享时，第三方可能自采精粗定位应用列表相册目录剪贴板网络标识运营商等
def paragraph_1412 : Clause :=
  clause 1412 "6" "bb6e5ba56cb6d5fa" [
    express .external .possibility .user [.«自采精粗定位应用列表相册目录剪贴板网络标识运营商等»]
      { required := [.«友盟推送或分享»] }]

-- 钉钉 · 分享至钉钉且安卓或鸿蒙时，第三方对应的效果为只取当前应用信息
def paragraph_1675 : Clause :=
  clause 1675 "7" "9c4702f7b9309b50" [
    express .external .effect .user [.«只取当前应用信息»] { required := [.«分享至钉钉», .«安卓或鸿蒙»] },
    express .external .ban .user [.«收个人信息»] { required := [.«分享至钉钉», .«安卓或鸿蒙»] },
    express .external .possibility .user [.«自采剪贴板»] { required := [.«分享至钉钉», .«使用iOS版»] }]

-- QQ · 分享至QQ时，第三方可能自采型号特定应用安装情况及调用剪贴板
def paragraph_1822 : Clause :=
  clause 1822 "8" "d28e6c8f893f27eb" [
    express .external .possibility .user [.«自采型号特定应用安装情况及调用剪贴板»] { required := [.«分享至QQ»] },
    express .external .ban .user [.«获取上传剪贴板信息»] { required := [.«分享至QQ», .«使用iOS版»] }]

-- 动景内核 · UC内核展示网页或加载H5时，第三方可能自采本地存储目录相册运行应用列表
def paragraph_1978 : Clause :=
  clause 1978 "9" "610445ef2aef2086" [
    express .external .possibility .user [.«自采本地存储目录相册运行应用列表»] { required := [.«UC内核展示网页或加载H5»] }]

-- 岳鹰 · 岳鹰崩溃日志时，第三方可能采设备网络时间戳应用及开发者上传标识日志
def paragraph_2115 : Clause :=
  clause 2115 "10" "867346f1c92f558d" [
    express .external .possibility .user [.«采设备网络时间戳应用及开发者上传标识日志»] { required := [.«岳鹰崩溃日志»] }]

-- 淘宝配置 · Orange配置拉推时，第三方可能自采运行中应用列表
def paragraph_2277 : Clause :=
  clause 2277 "11" "e9bca0a9dda6ddc2" [
    express .external .possibility .user [.«自采运行中应用列表»] { required := [.«Orange配置拉推»] }]

-- 集团通用 · 集团通用稳定性监控时，第三方可能自采存储目录硬件应用列表标识设备位置运营商剪贴板传感器等
def paragraph_2402 : Clause :=
  clause 2402 "12" "8be8a2b0215371c1" [
    express .external .possibility .user [.«自采存储目录硬件应用列表标识设备位置运营商剪贴板传感器等»]
      { required := [.«集团通用稳定性监控»] }]

-- 魔兔 · 魔兔崩溃性能分析远程调试等时，第三方可能自采设备运行应用运营商地址目录
def paragraph_2660 : Clause :=
  clause 2660 "13" "eb4c91ed30d23dfd" [
    express .external .possibility .user [.«自采设备运行应用运营商地址目录»] { required := [.«魔兔崩溃性能分析远程调试等»] }]

-- 橙盾安全 · 阿里安全防护时，第三方可能自采标识品牌型号系统传感器网络使用行为
def paragraph_2829 : Clause :=
  clause 2829 "14" "5b00fe6d3dd3104f" [
    express .external .possibility .user [.«自采标识品牌型号系统传感器网络使用行为»] { required := [.«阿里安全防护»] }]

-- 淘宝通道 · MTOP网络通信时，第三方可能自采网络设备标识运行应用列表位置目录
def paragraph_3059 : Clause :=
  clause 3059 "15" "fe8c2a6ed26351cd" [
    express .external .possibility .user [.«自采网络设备标识运行应用列表位置目录»] { required := [.«MTOP网络通信»] }]

-- 数典统计 · UT统计时，第三方可能自采广告设备标识IP设备系统语言运营商网络运行进程
def paragraph_3262 : Clause :=
  clause 3262 "16" "1c7587692eaff478" [
    express .external .possibility .user [.«自采广告设备标识IP设备系统语言运营商网络运行进程»] { required := [.«UT统计»] }]

-- 淘宝推送 · Agoo推送时，第三方可能自采设备标识宿主包名版本
def paragraph_3461 : Clause :=
  clause 3461 "17" "91c5e67dbbaece30" [
    express .external .possibility .user [.«自采设备标识宿主包名版本»] { required := [.«Agoo推送»] }]

-- 淘宝登录 · 淘宝单点登录时，第三方可能自采设备标识地址无线基站运营商等
def paragraph_3600 : Clause :=
  clause 3600 "18" "5308099898435318" [
    express .external .possibility .user [.«自采设备标识地址无线基站运营商等»] { required := [.«淘宝单点登录»] }]

-- 微博登录 · 微博授权登录或分享时，第三方可能自采型号
def paragraph_3777 : Clause :=
  clause 3777 "19" "9e14a0f79119e3f6" [
    express .external .possibility .user [.«自采型号»] { required := [.«微博授权登录或分享»] },
    express .external .possibility .user [.«获取所选图片视频»] { required := [.«分享至微博»] }]

-- 移动安全 · MSA生成OAID时，第三方可能自采四类设备标识
def paragraph_3927 : Clause :=
  clause 3927 "20" "2234bc24a461e933" [
    express .external .possibility .user [.«自采四类设备标识»] { required := [.«MSA生成OAID»] }]

-- 云号码 · 阿里云预取号或取登录验证令牌时，第三方可能自采网络类型通道切换设备IP系统及卡状态
def paragraph_4105 : Clause :=
  clause 4105 "21" "3aac7e6316582485" [
    express .external .possibility .user [.«自采网络类型通道切换设备IP系统及卡状态»]
      { required := [.«阿里云预取号或取登录验证令牌»] }]

-- 移动 · 中移动快捷登录或查询分析风控时，第三方可能采网络地址运营商号码卡状态设备系统厂商
def paragraph_4296 : Clause :=
  clause 4296 "22" "64f57ae5f1bf8fbb" [
    express .external .possibility .user [.«采网络地址运营商号码卡状态设备系统厂商»]
      { required := [.«中移动快捷登录或查询分析风控»] }]

-- 联通 · 联通快捷登录或风控时，第三方可能采网络地址运营商号码设备系统厂商
def paragraph_4431 : Clause :=
  clause 4431 "23" "14c812c876beb0ee" [
    express .external .possibility .user [.«采网络地址运营商号码设备系统厂商»] { required := [.«联通快捷登录或风控»] }]

-- 天翼 · 天翼快捷登录或风控时，第三方可能采注册本机号码网络地址运营商设备系统厂商
def paragraph_4560 : Clause :=
  clause 4560 "24" "a5c9cebd9eec6ffe" [
    express .external .possibility .user [.«采注册本机号码网络地址运营商设备系统厂商»] { required := [.«天翼快捷登录或风控»] }]

-- 微信 · 微信授权登录或分享时，第三方可能采所选图片并提供主动选的微信头像
def paragraph_4705 : Clause :=
  clause 4705 "25" "bff97bcdbbd0b4ba" [
    express .external .possibility .user [.«采所选图片并提供主动选的微信头像»] { required := [.«微信授权登录或分享»] },
    express .external .possibility .user [.«查微信安装»] { required := [.«微信授权登录或分享», .«安卓»] },
    express .external .possibility .user [.«取型号调用剪贴板权限»] { required := [.«微信授权登录或分享», .«使用iOS版»] }]

-- 云存储 · 对象存储或在线展示时，平台可能客户端收集型号系统后共享给组件
def paragraph_4910 : Clause :=
  clause 4910 "26" "79cd6f17906f0749" [
    express .provider .possibility .user [.«客户端收集型号系统后共享给组件»] { required := [.«对象存储或在线展示»] },
    express .external .possibility .user [.«使用网络请求与存储读写权限»] { required := [.«对象存储或在线展示»] }]

-- 云播放 · 云播放直播拉流或视频时，第三方可能自采标识设备网络版本处理器屏幕音频设置等
def paragraph_5065 : Clause :=
  clause 5065 "27" "16a03b7646d7f928" [
    express .external .possibility .user [.«自采标识设备网络版本处理器屏幕音频设置等»] { required := [.«云播放直播拉流或视频»] }]

-- 淘宝研发 · 移动研发套件登录时，第三方可能自采应用列表及运行列表
def paragraph_5322 : Clause :=
  clause 5322 "28" "88587b1a596096a6" [
    express .external .possibility .user [.«自采应用列表及运行列表»] { required := [.«移动研发套件登录»] }]

-- 设备标识 · 阿里设备唯一标识时，第三方可能自采目录及安卓鸿蒙标识
def paragraph_5446 : Clause :=
  clause 5446 "29" "3bd1457d77af78b3" [
    express .external .possibility .user [.«自采目录及安卓鸿蒙标识»] { required := [.«阿里设备唯一标识»] },
    express .external .possibility .user [.«采IMEI与MEID»] { required := [.«阿里设备唯一标识», .«安卓八以下»] }]

-- 长连接 · Agoo长连接推送时，第三方可能自采MAC及运行应用列表
def paragraph_5673 : Clause :=
  clause 5673 "30" "084e2fbc47499233" [
    express .external .possibility .user [.«自采MAC及运行应用列表»] { required := [.«Agoo长连接推送»] }]

-- 云转写 · 助手按住说话记录或效率助手实时记录时，第三方可能自采型号目录及使用麦克风权限
def paragraph_5826 : Clause :=
  clause 5826 "31" "854650d8977b2c3d" [
    express .external .possibility .user [.«自采型号目录及使用麦克风权限»] { required := [.«助手按住说话记录或效率助手实时记录»] }]

-- 支付宝扫码 · 负一屏扫码时，第三方可能自采图片照片视频
def paragraph_5988 : Clause :=
  clause 5988 "32" "c10511c442e572ac" [
    express .external .possibility .user [.«自采图片照片视频»] { required := [.«负一屏扫码»] }]

-- 支付宝AI付 · 用于闪购便捷支付安全合规及链路优化，安卓拼写照系统名理解
def paragraph_6096 : Clause :=
  clause 6096 "33" "ba42f9483f449303" [
    express .external .possibility .user [.«自采无线参数网络类型屏幕密度»]
      { required := [.«千问内闪购下单», .«使用iOS版»] },
    express .external .possibility .user [.«自采卡及设备标识无线参数网络类型屏幕密度传感器列表运营商等»]
      { required := [.«千问内闪购下单», .«安卓»] }]

-- 高德地图 · 千问位置服务调用高德时，第三方可能地图组件采经纬设备网络标识应用系统及起终点
def paragraph_6394 : Clause :=
  clause 6394 "34" "3825e8c42c503d6c" [
    express .external .possibility .user [.«地图组件采经纬设备网络标识应用系统及起终点»] { required := [.«千问位置服务调用高德»] }]

-- 高德定位 · 千问位置服务调用高德时，第三方可能定位组件采经纬设备网络标识应用系统及起终点
def paragraph_6675 : Clause :=
  clause 6675 "35" "370b307f73893621" [
    express .external .possibility .user [.«定位组件采经纬设备网络标识应用系统及起终点»] { required := [.«千问位置服务调用高德»] }]

-- 开源 · Qigsaw动态研发框架时，第三方对应的效果为不向提供方传输个人信息
def paragraph_6956 : Clause :=
  clause 6956 "36" "0c5356b1cd095de6" [
    express .external .effect .user [.«不向提供方传输个人信息»] { required := [.«Qigsaw动态研发框架»] }]

-- 热修复 · Tinker安全修复时，第三方对应的效果为本地保存处理编译指纹、仅读系统版本厂商本应用进程、采指定包名
def paragraph_7076 : Clause :=
  clause 7076 "37" "f49726f03b1379f2" [
    express .external .effect .user [.«本地保存处理编译指纹», .«仅读系统版本厂商本应用进程», .«采指定包名»]
      { required := [.«Tinker安全修复»] },
    express .external .ban .user [.«保存或上传系统版本厂商本应用进程»] { required := [.«Tinker安全修复»] }]

def agreement : Agreement where
  version := "alibaba-qwen-sdk-cn-c1e48171b25ae7ee"
  operator := "上海智信普惠科技有限公司（由千问隐私政策指向）"
  clauses := [
    paragraph_47, paragraph_290, paragraph_642, paragraph_801,
    paragraph_1075, paragraph_1284, paragraph_1412, paragraph_1675,
    paragraph_1822, paragraph_1978, paragraph_2115, paragraph_2277,
    paragraph_2402, paragraph_2660, paragraph_2829, paragraph_3059,
    paragraph_3262, paragraph_3461, paragraph_3600, paragraph_3777,
    paragraph_3927, paragraph_4105, paragraph_4296, paragraph_4431,
    paragraph_4560, paragraph_4705, paragraph_4910, paragraph_5065,
    paragraph_5322, paragraph_5446, paragraph_5673, paragraph_5826,
    paragraph_5988, paragraph_6096, paragraph_6394, paragraph_6675,
    paragraph_6956, paragraph_7076]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.SDK.Observed20261220Hc1e48171
