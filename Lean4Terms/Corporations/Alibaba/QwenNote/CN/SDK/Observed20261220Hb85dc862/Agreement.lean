import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.SDK.Observed20261220Hb85dc862

open Lean4Terms.Agreements

-- 监测 · 平台可能为运行或功能接入第三方SDK
def paragraph_61 : Clause :=
  clause 61 "@61" "d29aff6fc1e21f0e" [
    express .provider .possibility .user [.«为运行或功能接入第三方SDK»],
    express .provider .duty .user [.«审慎严格安全监测合作方获取信息的SDK»]]

-- 公告 · 标题首段与末句所列应用名称不一，区分清单归属，不推定实际调用
def paragraph_170 : Clause :=
  clause 170 "@170" "387d2323fd6e9979" [
    express .provider .possibility .user [.«因需求业务变化调整第三方SDK»],
    express .provider .duty .user [.«及时公开说明最新接入情况»],
    express .parties .effect .provider [.«下列清单适用于独立应用»] (reading := .notesInventory),
    express .parties .effect .provider [.«下列清单适用于钉钉应用»] (reading := .dingInventory)]

-- 支付 · 双方对应的效果为包括App支付客户端SDK
def paragraph_291 : Clause :=
  clause 291 "@291" "379633e52df8036d" [
    express .parties .effect .provider [.«包括App支付客户端SDK»]]

-- 主体 · 双方对应的效果为支付方为支付宝杭州信息技术
def paragraph_303 : Clause :=
  clause 303 "@303" "e23f9cde3d4da77f" [
    express .parties .effect .provider [.«支付方为支付宝杭州信息技术»]] (sources := [291])

-- 功能 · 双方对应的效果为用于付款交易风控
def paragraph_323 : Clause :=
  clause 323 "@323" "370a9af1691c2fc3" [
    express .parties .effect .provider [.«用于付款交易风控»]] (sources := [291])

-- 资料 · 双方对应的效果为支付含安卓标识OAID与IDFV传感列表屏幕密度运营无线与网络类型
def paragraph_340 : Clause :=
  clause 340 "@340" "8f81b040724a6d55" [
    express .parties .effect .provider [.«支付含安卓标识OAID与IDFV传感列表屏幕密度运营无线与网络类型»]] (sources := [291])

-- 链接 · 列明支付宝客户端政策
def paragraph_409 : Clause :=
  clause 409 "@409" "937e33e3157ae805" [] (sources := [291]) (needs := ["支付宝APP支付客户端SDK隐私政策"]) (reason := "列明支付宝客户端政策")

-- 频率 · 发起支付或调用支付功能时，第三方对应的效果为每次发起或调用支付收集
def paragraph_590 : Clause :=
  clause 590 "@590" "38ab67c4ce7df4b1" [
    express .external .effect .user [.«每次发起或调用支付收集»]
      { alternatives := [.«发起支付», .«调用支付功能»] }] (sources := [291, 303, 323, 340])

-- 统计 · 双方对应的效果为包括淘宝UT
def paragraph_616 : Clause :=
  clause 616 "@616" "35fa3d624f4e5f3b" [
    express .parties .effect .provider [.«包括淘宝UT»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_621 : Clause :=
  clause 621 "@621" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [616])

-- 功能 · 双方对应的效果为用于产品功能优化改进
def paragraph_649 : Clause :=
  clause 649 "@649" "26dc5f80c010afea" [
    express .parties .effect .provider [.«用于产品功能优化改进»]] (sources := [616])

-- 资料 · 双方对应的效果为统计含设备标识进程外存权限重力陀螺运营网络IP应用无线及位置
def paragraph_662 : Clause :=
  clause 662 "@662" "c33beadde7665757" [
    express .parties .effect .provider [.«统计含设备标识进程外存权限重力陀螺运营网络IP应用无线及位置»]] (sources := [616])

-- 链接 · 指向淘宝隐私规则
def paragraph_815 : Clause :=
  clause 815 "@815" "6799eea5c48b1bc5" [] (sources := [616]) (needs := ["淘宝隐私政策"]) (reason := "指向淘宝隐私规则")

-- 频率 · 应用启动或应用进入后台或打开页面或触发功能事件时，第三方对应的效果为淘宝UT收集
def paragraph_926 : Clause :=
  clause 926 "@926" "1355075f3b54bea1" [
    express .external .effect .user [.«淘宝UT收集»]
      { alternatives := [.«应用启动», .«应用进入后台», .«打开页面», .«触发功能事件»] }] (sources := [616, 621, 649, 662])

-- 工具 · 双方对应的效果为包括阿里巴巴工具SDK
def paragraph_958 : Clause :=
  clause 958 "@958" "cddc522afcf01cc1" [
    express .parties .effect .provider [.«包括阿里巴巴工具SDK»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_992 : Clause :=
  clause 992 "@992" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [958])

-- 功能 · 双方对应的效果为保障安全及优化网络请求
def paragraph_1020 : Clause :=
  clause 1020 "@1020" "3c6b5d25b8b89751" [
    express .parties .effect .provider [.«保障安全及优化网络请求»]] (sources := [958])

-- 资料 · 双方对应的效果为工具含设备标识序列号运营外存相机通讯录权限传感网络IP进程应用
def paragraph_1048 : Clause :=
  clause 1048 "@1048" "bd0acda608d41d04" [
    express .parties .effect .provider [.«工具含设备标识序列号运营外存相机通讯录权限传感网络IP进程应用»]] (sources := [958])

-- 链接 · 指向淘宝隐私规则
def paragraph_1161 : Clause :=
  clause 1161 "@1161" "c1f238b9d0149d42" [] (sources := [958]) (needs := ["淘宝隐私政策"]) (reason := "指向淘宝隐私规则")

-- 频率 · 启动初始化时，第三方对应的效果为工具收一次
def paragraph_1309 : Clause :=
  clause 1309 "@1309" "07042ee8a70fe716" [
    express .external .effect .user [.«工具收一次»] { required := [.«启动初始化»] },
    express .external .effect .user [.«工具按需收»]
      { alternatives := [.«发起网络请求», .«调用相关功能»] }] (sources := [958, 992, 1020, 1048])

-- 安全 · 双方对应的效果为包括阿里安全
def paragraph_1347 : Clause :=
  clause 1347 "@1347" "4ecb8a4a2e7b5182" [
    express .parties .effect .provider [.«包括阿里安全»]]

-- 主体 · 双方对应的效果为安全由杭州橙盾运营
def paragraph_1352 : Clause :=
  clause 1352 "@1352" "c3c6ae1ed0063966" [
    express .parties .effect .provider [.«安全由杭州橙盾运营»]] (sources := [1347])

-- 功能 · 双方对应的效果为防护运行联网注册登录并用震动态识别模拟点击
def paragraph_1369 : Clause :=
  clause 1369 "@1369" "01a3a0d657cca00a" [
    express .parties .effect .provider [.«防护运行联网注册登录并用震动态识别模拟点击»]] (sources := [1347])

-- 资料 · 双方对应的效果为安全含设备标识系统传感剪贴板位置无线运营麦克风相机权限进程
def paragraph_1430 : Clause :=
  clause 1430 "@1430" "7b5c9505e5aca854" [
    express .parties .effect .provider [.«安全含设备标识系统传感剪贴板位置无线运营麦克风相机权限进程»]] (sources := [1347])

-- 链接 · 阿里安全所列隐私页
def paragraph_1545 : Clause :=
  clause 1545 "@1545" "a09c555d35f89f52" [] (sources := [1347]) (needs := ["安全SDK政策"]) (reason := "阿里安全所列隐私页")

-- 频率 · 应用启动或注册或登录或发起网络请求或风险检测时，第三方对应的效果为阿里安全收集
def paragraph_1670 : Clause :=
  clause 1670 "@1670" "a78eb77c7a311cc1" [
    express .external .effect .user [.«阿里安全收集»]
      { alternatives := [.«应用启动», .«注册或登录», .«发起网络请求», .«风险检测»] }] (sources := [1347, 1352, 1369, 1430])

-- 崩溃 · 双方对应的效果为包括CrashSDK
def paragraph_1700 : Clause :=
  clause 1700 "@1700" "df629432480a0d28" [
    express .parties .effect .provider [.«包括CrashSDK»]]

-- 主体 · 双方对应的效果为广州动景计算机科技运营
def paragraph_1710 : Clause :=
  clause 1710 "@1710" "a5a31ff21f93a817" [
    express .parties .effect .provider [.«广州动景计算机科技运营»]] (sources := [1700])

-- 用途 · 双方对应的效果为受托监测崩溃
def paragraph_1729 : Clause :=
  clause 1729 "@1729" "89d8a577e57aa170" [
    express .parties .effect .provider [.«受托监测崩溃»]] (sources := [1700])

-- 资料 · 双方对应的效果为崩溃含进程外存权限应用IP网络状态
def paragraph_1746 : Clause :=
  clause 1746 "@1746" "4c6cddc432884514" [
    express .parties .effect .provider [.«崩溃含进程外存权限应用IP网络状态»]] (sources := [1700])

-- 链接 · 该崩溃组件所列政策
def paragraph_1805 : Clause :=
  clause 1805 "@1805" "dd24b8e811af6d34" [] (sources := [1700]) (needs := ["动景崩溃SDK隐私政策"]) (reason := "该崩溃组件所列政策")

-- 频率 · 应用崩溃或应用异常时，第三方对应的效果为崩溃或异常收一次
def paragraph_1860 : Clause :=
  clause 1860 "@1860" "ca64b3533a232364" [
    express .external .effect .user [.«崩溃或异常收一次»]
      { alternatives := [.«应用崩溃», .«应用异常»] }] (sources := [1700, 1710, 1729, 1746])

-- 安卓 · 双方对应的效果为包括安卓崩溃分析
def paragraph_1882 : Clause :=
  clause 1882 "@1882" "913c5c5c0dbbc11b" [
    express .parties .effect .provider [.«包括安卓崩溃分析»]]

-- 主体 · 双方对应的效果为杭州阿里云智能科技运营
def paragraph_1895 : Clause :=
  clause 1895 "@1895" "b90fa2638f9ab4b8" [
    express .parties .effect .provider [.«杭州阿里云智能科技运营»]] (sources := [1882])

-- 用途 · 双方对应的效果为受托监测崩溃
def paragraph_1913 : Clause :=
  clause 1913 "@1913" "5345a69bbc75187e" [
    express .parties .effect .provider [.«受托监测崩溃»]] (sources := [1882])

-- 资料 · 双方对应的效果为安卓崩溃含CPU设备品牌型号分辨率系统版本语言运营网络类型
def paragraph_1930 : Clause :=
  clause 1930 "@1930" "17d28ed840550002" [
    express .parties .effect .provider [.«安卓崩溃含CPU设备品牌型号分辨率系统版本语言运营网络类型»]] (sources := [1882])

-- 链接 · 列云端SDK说明
def paragraph_2002 : Clause :=
  clause 2002 "@2002" "423056f2bf087432" [] (sources := [1882]) (needs := ["阿里云崩溃SDK隐私政策"]) (reason := "列云端SDK说明")

-- 频率 · 安卓，应用崩溃或应用异常时，第三方对应的效果为崩溃或异常收一次
def paragraph_2158 : Clause :=
  clause 2158 "@2158" "ca64b3533a232364" [
    express .external .effect .user [.«崩溃或异常收一次»]
      { required := [.«安卓»],
        alternatives := [.«应用崩溃», .«应用异常»] }] (sources := [1882, 1895, 1913, 1930])

-- 开放 · 双方对应的效果为包括淘宝开放平台SDK
def paragraph_2178 : Clause :=
  clause 2178 "@2178" "1cbae2f8d603f9b4" [
    express .parties .effect .provider [.«包括淘宝开放平台SDK»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_2188 : Clause :=
  clause 2188 "@2188" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [2178])

-- 功能 · 双方对应的效果为调取淘宝开放平台数据接口
def paragraph_2216 : Clause :=
  clause 2216 "@2216" "1486072c308521d1" [
    express .parties .effect .provider [.«调取淘宝开放平台数据接口»]] (sources := [2178])

-- 资料 · 双方对应的效果为开放平台含设备标识运营IP进程外存权限网络状态类型无线及位置
def paragraph_2255 : Clause :=
  clause 2255 "@2255" "cdd911b52b3e3285" [
    express .parties .effect .provider [.«开放平台含设备标识运营IP进程外存权限网络状态类型无线及位置»]] (sources := [2178])

-- 链接 · 指向淘宝隐私规则
def paragraph_2351 : Clause :=
  clause 2351 "@2351" "3706367237c0b8fc" [] (sources := [2178]) (needs := ["淘宝隐私政策"]) (reason := "指向淘宝隐私规则")

-- 频率 · 调用淘宝开放接口时，第三方对应的效果为淘宝开放平台按需收集
def paragraph_2499 : Clause :=
  clause 2499 "@2499" "b66424f75f46e198" [
    express .external .effect .user [.«淘宝开放平台按需收集»]
      { required := [.«调用淘宝开放接口»] }] (sources := [2178, 2188, 2216, 2255])

-- 定位 · 双方对应的效果为包括定位SDK
def paragraph_2520 : Clause :=
  clause 2520 "@2520" "8f2808aad8cca44e" [
    express .parties .effect .provider [.«包括定位SDK»]]

-- 主体 · 双方对应的效果为北京高德图强科技运营
def paragraph_2526 : Clause :=
  clause 2526 "@2526" "b01fd56eb540c474" [
    express .parties .effect .provider [.«北京高德图强科技运营»]] (sources := [2520])

-- 功能 · 双方对应的效果为用于录音时定位
def paragraph_2543 : Clause :=
  clause 2543 "@2543" "6b1a8ab835c8ad5c" [
    express .parties .effect .provider [.«用于录音时定位»]] (sources := [2520])

-- 资料 · 双方对应的效果为含定位卫星IP热点基站蓝牙设备标识系统品牌型号运营无线网络外存权限各传感进程应用及通话状态
def paragraph_2565 : Clause :=
  clause 2565 "@2565" "1b30c730407365d2" [
    express .parties .effect .provider [.«含定位卫星IP热点基站蓝牙设备标识系统品牌型号运营无线网络外存权限各传感进程应用及通话状态»]] (sources := [2520])

-- 链接 · 指向高德定位政策
def paragraph_2779 : Clause :=
  clause 2779 "@2779" "53808b143fb7faa5" [] (sources := [2520]) (needs := ["高德定位隐私政策"]) (reason := "指向高德定位政策")

-- 频率 · 使用录音定位，排除关闭定位时，第三方对应的效果为录音定位收集
def paragraph_2824 : Clause :=
  clause 2824 "@2824" "840568bfde391ff5" [
    express .external .effect .user [.«录音定位收集»] { required := [.«使用录音定位»], excluded := [.«关闭定位»] },
    express .external .duty .user [.«停止录音定位收集»]
      { required := [.«关闭定位»] }] (sources := [2520, 2526, 2543, 2565])

-- 微博 · 双方对应的效果为包括新浪分享
def paragraph_2854 : Clause :=
  clause 2854 "@2854" "b8c4a24719dde260" [
    express .parties .effect .provider [.«包括新浪分享»]]

-- 主体 · 双方对应的效果为北京微梦创科网络技术运营
def paragraph_2859 : Clause :=
  clause 2859 "@2859" "6f8d196fc7c0ef78" [
    express .parties .effect .provider [.«北京微梦创科网络技术运营»]] (sources := [2854])

-- 功能 · 双方对应的效果为分享到微博
def paragraph_2878 : Clause :=
  clause 2878 "@2878" "69a89be6531c6aa0" [
    express .parties .effect .provider [.«分享到微博»]] (sources := [2854])

-- 资料 · 双方对应的效果为微博分享含进程位置及应用名版本
def paragraph_2896 : Clause :=
  clause 2896 "@2896" "8b4126e35cc6a7a8" [
    express .parties .effect .provider [.«微博分享含进程位置及应用名版本»]] (sources := [2854])

-- 链接 · 所列新浪说明
def paragraph_2937 : Clause :=
  clause 2937 "@2937" "f00d7b67a523783a" [] (sources := [2854]) (needs := ["微博SDK隐私政策"]) (reason := "所列新浪说明")

-- 频率 · 点击分享微博时，第三方对应的效果为分享微博收一次
def paragraph_2986 : Clause :=
  clause 2986 "@2986" "11e7b9e3fe7b74dc" [
    express .external .effect .user [.«分享微博收一次»]
      { required := [.«点击分享微博»] }] (sources := [2854, 2859, 2878, 2896])

-- 分享 · 双方对应的效果为包括腾讯分享
def paragraph_3007 : Clause :=
  clause 3007 "@3007" "1a960c9ee0c4db72" [
    express .parties .effect .provider [.«包括腾讯分享»]]

-- 主体 · 双方对应的效果为深圳腾讯计算机系统运营
def paragraph_3012 : Clause :=
  clause 3012 "@3012" "c8e28a23bc85f5f6" [
    express .parties .effect .provider [.«深圳腾讯计算机系统运营»]] (sources := [3007])

-- 功能 · 双方对应的效果为分享消息到微信和朋友圈
def paragraph_3031 : Clause :=
  clause 3031 "@3031" "669a105ad4dbab70" [
    express .parties .effect .provider [.«分享消息到微信和朋友圈»]] (sources := [3007])

-- 资料 · 双方对应的效果为分享含进程及应用名版本
def paragraph_3057 : Clause :=
  clause 3057 "@3057" "6366691f6e86382a" [
    express .parties .effect .provider [.«分享含进程及应用名版本»]] (sources := [3007])

-- 链接 · 所列腾讯说明
def paragraph_3093 : Clause :=
  clause 3093 "@3093" "ce9131c99b602eee" [] (sources := [3007]) (needs := ["腾讯隐私政策"]) (reason := "所列腾讯说明")

-- 频率 · 点击分享微信或点击分享朋友圈时，第三方对应的效果为分享微信或朋友圈收一次
def paragraph_3154 : Clause :=
  clause 3154 "@3154" "546e8398e9d35bcb" [
    express .external .effect .user [.«分享微信或朋友圈收一次»]
      { alternatives := [.«点击分享微信», .«点击分享朋友圈»] }] (sources := [3007, 3012, 3031, 3057])

-- 钉钉 · 双方对应的效果为钉钉分享由两家钉钉运营分享到钉钉、分享含进程及应用名版本
def paragraph_3180 : Clause :=
  clause 3180 "@3180" "b6f6b566271c500a" [
    express .parties .effect .provider [.«钉钉分享由两家钉钉运营分享到钉钉», .«分享含进程及应用名版本»]]
    (needs := ["钉钉开放平台隐私政策", "钉钉开放平台开发者协议"])

-- 频率 · 点击分享钉钉时，第三方对应的效果为分享钉钉收一次
def paragraph_3439 : Clause :=
  clause 3439 "@3439" "2cdfe0bd8029039d" [
    express .external .effect .user [.«分享钉钉收一次»] { required := [.«点击分享钉钉»] }] (sources := [3180])

def agreement : Agreement where
  version := "alibaba-qwennote-sdk-cn-b85dc86218d263af"
  operator := "QwenNote 说明按接入组件分别列运营方，清单起始段末句另写钉钉 App"
  clauses := [
    paragraph_61, paragraph_170, paragraph_291, paragraph_303,
    paragraph_323, paragraph_340, paragraph_409, paragraph_590,
    paragraph_616, paragraph_621, paragraph_649, paragraph_662,
    paragraph_815, paragraph_926, paragraph_958, paragraph_992,
    paragraph_1020, paragraph_1048, paragraph_1161, paragraph_1309,
    paragraph_1347, paragraph_1352, paragraph_1369, paragraph_1430,
    paragraph_1545, paragraph_1670, paragraph_1700, paragraph_1710,
    paragraph_1729, paragraph_1746, paragraph_1805, paragraph_1860,
    paragraph_1882, paragraph_1895, paragraph_1913, paragraph_1930,
    paragraph_2002, paragraph_2158, paragraph_2178, paragraph_2188,
    paragraph_2216, paragraph_2255, paragraph_2351, paragraph_2499,
    paragraph_2520, paragraph_2526, paragraph_2543, paragraph_2565,
    paragraph_2779, paragraph_2824, paragraph_2854, paragraph_2859,
    paragraph_2878, paragraph_2896, paragraph_2937, paragraph_2986,
    paragraph_3007, paragraph_3012, paragraph_3031, paragraph_3057,
    paragraph_3093, paragraph_3154, paragraph_3180, paragraph_3439]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.SDK.Observed20261220Hb85dc862
