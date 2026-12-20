import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.SDK.Observed20261220H43a20afd

open Lean4Terms.Agreements

-- 监测 · 平台可能为运行或功能接入第三方SDK
def paragraph_55 : Clause :=
  clause 55 "@55" "cdc38f4bcf36611d" [
    express .provider .possibility .user [.«为运行或功能接入第三方SDK»],
    express .provider .duty .user [.«审慎严格安全监测合作方获取信息的SDK»]]

-- 公告 · 平台可能因需求业务变化调整第三方SDK
def paragraph_158 : Clause :=
  clause 158 "@158" "5ef3d927ec03f174" [
    express .provider .possibility .user [.«因需求业务变化调整第三方SDK»],
    express .provider .duty .user [.«及时公开说明最新接入情况»]]

-- 支付 · 双方对应的效果为包括App支付客户端SDK
def paragraph_278 : Clause :=
  clause 278 "@278" "379633e52df8036d" [
    express .parties .effect .provider [.«包括App支付客户端SDK»]]

-- 主体 · 双方对应的效果为支付方为支付宝杭州信息技术
def paragraph_290 : Clause :=
  clause 290 "@290" "e23f9cde3d4da77f" [
    express .parties .effect .provider [.«支付方为支付宝杭州信息技术»]] (sources := [278])

-- 功能 · 双方对应的效果为用于付款交易风控
def paragraph_310 : Clause :=
  clause 310 "@310" "370a9af1691c2fc3" [
    express .parties .effect .provider [.«用于付款交易风控»]] (sources := [278])

-- 资料 · 双方对应的效果为支付含安卓标识OAID与IDFV传感列表屏幕密度运营无线与网络类型
def paragraph_327 : Clause :=
  clause 327 "@327" "8f81b040724a6d55" [
    express .parties .effect .provider [.«支付含安卓标识OAID与IDFV传感列表屏幕密度运营无线与网络类型»]] (sources := [278])

-- 链接 · 列明支付宝客户端政策
def paragraph_396 : Clause :=
  clause 396 "@396" "937e33e3157ae805" [] (sources := [278]) (needs := ["支付宝APP支付客户端SDK隐私政策"]) (reason := "列明支付宝客户端政策")

-- 频率 · 发起支付或调用支付功能时，第三方对应的效果为每次发起或调用支付收集
def paragraph_577 : Clause :=
  clause 577 "@577" "38ab67c4ce7df4b1" [
    express .external .effect .user [.«每次发起或调用支付收集»]
      { alternatives := [.«发起支付», .«调用支付功能»] }] (sources := [278, 290, 310, 327])

-- 统计 · 双方对应的效果为包括淘宝UT
def paragraph_601 : Clause :=
  clause 601 "@601" "35fa3d624f4e5f3b" [
    express .parties .effect .provider [.«包括淘宝UT»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_606 : Clause :=
  clause 606 "@606" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [601])

-- 功能 · 双方对应的效果为用于产品功能优化改进
def paragraph_634 : Clause :=
  clause 634 "@634" "26dc5f80c010afea" [
    express .parties .effect .provider [.«用于产品功能优化改进»]] (sources := [601])

-- 资料 · 双方对应的效果为统计含设备标识进程外存权限重力陀螺运营网络IP应用无线及位置
def paragraph_647 : Clause :=
  clause 647 "@647" "c33beadde7665757" [
    express .parties .effect .provider [.«统计含设备标识进程外存权限重力陀螺运营网络IP应用无线及位置»]] (sources := [601])

-- 链接 · 指向淘宝隐私规则
def paragraph_800 : Clause :=
  clause 800 "@800" "6799eea5c48b1bc5" [] (sources := [601]) (needs := ["淘宝隐私政策"]) (reason := "指向淘宝隐私规则")

-- 频率 · 应用启动或应用进入后台或打开页面或触发功能事件时，第三方对应的效果为淘宝UT收集
def paragraph_911 : Clause :=
  clause 911 "@911" "1355075f3b54bea1" [
    express .external .effect .user [.«淘宝UT收集»]
      { alternatives := [.«应用启动», .«应用进入后台», .«打开页面», .«触发功能事件»] }] (sources := [601, 606, 634, 647])

-- 工具 · 双方对应的效果为包括阿里巴巴工具SDK
def paragraph_943 : Clause :=
  clause 943 "@943" "cddc522afcf01cc1" [
    express .parties .effect .provider [.«包括阿里巴巴工具SDK»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_977 : Clause :=
  clause 977 "@977" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [943])

-- 功能 · 双方对应的效果为保障安全及优化网络请求
def paragraph_1005 : Clause :=
  clause 1005 "@1005" "1785acf53ba71f9c" [
    express .parties .effect .provider [.«保障安全及优化网络请求»]] (sources := [943])

-- 资料 · 双方对应的效果为工具含设备标识序列号运营外存相机通讯录权限传感网络IP进程应用
def paragraph_1029 : Clause :=
  clause 1029 "@1029" "bd0acda608d41d04" [
    express .parties .effect .provider [.«工具含设备标识序列号运营外存相机通讯录权限传感网络IP进程应用»]] (sources := [943])

-- 链接 · 指向淘宝隐私规则
def paragraph_1142 : Clause :=
  clause 1142 "@1142" "c1f238b9d0149d42" [] (sources := [943]) (needs := ["淘宝隐私政策"]) (reason := "指向淘宝隐私规则")

-- 频率 · 启动初始化时，第三方对应的效果为工具收一次
def paragraph_1290 : Clause :=
  clause 1290 "@1290" "07042ee8a70fe716" [
    express .external .effect .user [.«工具收一次»] { required := [.«启动初始化»] },
    express .external .effect .user [.«工具按需收»]
      { alternatives := [.«发起网络请求», .«调用相关功能»] }] (sources := [943, 977, 1005, 1029])

-- 安全 · 双方对应的效果为包括阿里安全
def paragraph_1328 : Clause :=
  clause 1328 "@1328" "4ecb8a4a2e7b5182" [
    express .parties .effect .provider [.«包括阿里安全»]]

-- 主体 · 双方对应的效果为安全由杭州橙盾运营
def paragraph_1333 : Clause :=
  clause 1333 "@1333" "c3c6ae1ed0063966" [
    express .parties .effect .provider [.«安全由杭州橙盾运营»]] (sources := [1328])

-- 功能 · 双方对应的效果为防护运行联网注册登录并用震动态识别模拟点击
def paragraph_1350 : Clause :=
  clause 1350 "@1350" "01a3a0d657cca00a" [
    express .parties .effect .provider [.«防护运行联网注册登录并用震动态识别模拟点击»]] (sources := [1328])

-- 资料 · 双方对应的效果为安全含设备标识系统传感剪贴板位置无线运营麦克风相机权限进程
def paragraph_1411 : Clause :=
  clause 1411 "@1411" "7b5c9505e5aca854" [
    express .parties .effect .provider [.«安全含设备标识系统传感剪贴板位置无线运营麦克风相机权限进程»]] (sources := [1328])

-- 链接 · 阿里安全所列隐私页
def paragraph_1526 : Clause :=
  clause 1526 "@1526" "a09c555d35f89f52" [] (sources := [1328]) (needs := ["安全SDK政策"]) (reason := "阿里安全所列隐私页")

-- 频率 · 应用启动或注册或登录或发起网络请求或风险检测时，第三方对应的效果为阿里安全收集
def paragraph_1651 : Clause :=
  clause 1651 "@1651" "a78eb77c7a311cc1" [
    express .external .effect .user [.«阿里安全收集»]
      { alternatives := [.«应用启动», .«注册或登录», .«发起网络请求», .«风险检测»] }] (sources := [1328, 1333, 1350, 1411])

-- 崩溃 · 双方对应的效果为包括CrashSDK
def paragraph_1681 : Clause :=
  clause 1681 "@1681" "df629432480a0d28" [
    express .parties .effect .provider [.«包括CrashSDK»]]

-- 主体 · 双方对应的效果为广州动景计算机科技运营
def paragraph_1691 : Clause :=
  clause 1691 "@1691" "a5a31ff21f93a817" [
    express .parties .effect .provider [.«广州动景计算机科技运营»]] (sources := [1681])

-- 用途 · 双方对应的效果为受托监测崩溃
def paragraph_1710 : Clause :=
  clause 1710 "@1710" "89d8a577e57aa170" [
    express .parties .effect .provider [.«受托监测崩溃»]] (sources := [1681])

-- 资料 · 双方对应的效果为崩溃含进程外存权限应用IP网络状态
def paragraph_1727 : Clause :=
  clause 1727 "@1727" "4c6cddc432884514" [
    express .parties .effect .provider [.«崩溃含进程外存权限应用IP网络状态»]] (sources := [1681])

-- 链接 · 该崩溃组件所列政策
def paragraph_1786 : Clause :=
  clause 1786 "@1786" "dd24b8e811af6d34" [] (sources := [1681]) (needs := ["动景崩溃SDK隐私政策"]) (reason := "该崩溃组件所列政策")

-- 频率 · 应用崩溃或应用异常时，第三方对应的效果为崩溃或异常收一次
def paragraph_1841 : Clause :=
  clause 1841 "@1841" "ca64b3533a232364" [
    express .external .effect .user [.«崩溃或异常收一次»]
      { alternatives := [.«应用崩溃», .«应用异常»] }] (sources := [1681, 1691, 1710, 1727])

-- 安卓 · 双方对应的效果为包括安卓崩溃分析
def paragraph_1861 : Clause :=
  clause 1861 "@1861" "913c5c5c0dbbc11b" [
    express .parties .effect .provider [.«包括安卓崩溃分析»]]

-- 主体 · 双方对应的效果为杭州阿里云智能科技运营
def paragraph_1874 : Clause :=
  clause 1874 "@1874" "b90fa2638f9ab4b8" [
    express .parties .effect .provider [.«杭州阿里云智能科技运营»]] (sources := [1861])

-- 用途 · 双方对应的效果为受托监测崩溃
def paragraph_1892 : Clause :=
  clause 1892 "@1892" "5345a69bbc75187e" [
    express .parties .effect .provider [.«受托监测崩溃»]] (sources := [1861])

-- 资料 · 双方对应的效果为安卓崩溃含CPU设备品牌型号分辨率系统版本语言运营网络类型
def paragraph_1909 : Clause :=
  clause 1909 "@1909" "17d28ed840550002" [
    express .parties .effect .provider [.«安卓崩溃含CPU设备品牌型号分辨率系统版本语言运营网络类型»]] (sources := [1861])

-- 链接 · 列云端SDK说明
def paragraph_1981 : Clause :=
  clause 1981 "@1981" "e56ee0fe135589ff" [] (sources := [1861]) (needs := ["阿里云崩溃SDK隐私政策"]) (reason := "列云端SDK说明")

-- 频率 · 安卓，应用崩溃或应用异常时，第三方对应的效果为崩溃或异常收一次
def paragraph_2138 : Clause :=
  clause 2138 "@2138" "ca64b3533a232364" [
    express .external .effect .user [.«崩溃或异常收一次»]
      { required := [.«安卓»],
        alternatives := [.«应用崩溃», .«应用异常»] }] (sources := [1861, 1874, 1892, 1909])

-- 开放 · 双方对应的效果为包括淘宝开放平台SDK
def paragraph_2158 : Clause :=
  clause 2158 "@2158" "1cbae2f8d603f9b4" [
    express .parties .effect .provider [.«包括淘宝开放平台SDK»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_2168 : Clause :=
  clause 2168 "@2168" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [2158])

-- 功能 · 双方对应的效果为调取淘宝开放平台数据接口
def paragraph_2196 : Clause :=
  clause 2196 "@2196" "1486072c308521d1" [
    express .parties .effect .provider [.«调取淘宝开放平台数据接口»]] (sources := [2158])

-- 资料 · 双方对应的效果为开放平台含设备标识运营IP进程外存权限网络状态类型无线及位置
def paragraph_2235 : Clause :=
  clause 2235 "@2235" "cdd911b52b3e3285" [
    express .parties .effect .provider [.«开放平台含设备标识运营IP进程外存权限网络状态类型无线及位置»]] (sources := [2158])

-- 链接 · 指向淘宝隐私规则
def paragraph_2331 : Clause :=
  clause 2331 "@2331" "3706367237c0b8fc" [] (sources := [2158]) (needs := ["淘宝隐私政策"]) (reason := "指向淘宝隐私规则")

-- 频率 · 调用淘宝开放接口时，第三方对应的效果为淘宝开放平台按需收集
def paragraph_2479 : Clause :=
  clause 2479 "@2479" "b66424f75f46e198" [
    express .external .effect .user [.«淘宝开放平台按需收集»]
      { required := [.«调用淘宝开放接口»] }] (sources := [2158, 2168, 2196, 2235])

-- 定位 · 双方对应的效果为包括定位SDK
def paragraph_2500 : Clause :=
  clause 2500 "@2500" "8f2808aad8cca44e" [
    express .parties .effect .provider [.«包括定位SDK»]]

-- 主体 · 双方对应的效果为北京高德图强科技运营
def paragraph_2506 : Clause :=
  clause 2506 "@2506" "b01fd56eb540c474" [
    express .parties .effect .provider [.«北京高德图强科技运营»]] (sources := [2500])

-- 功能 · 双方对应的效果为用于录音时定位
def paragraph_2523 : Clause :=
  clause 2523 "@2523" "6b1a8ab835c8ad5c" [
    express .parties .effect .provider [.«用于录音时定位»]] (sources := [2500])

-- 资料 · 双方对应的效果为含定位卫星IP热点基站蓝牙设备标识系统品牌型号运营无线网络外存权限各传感进程应用及通话状态
def paragraph_2545 : Clause :=
  clause 2545 "@2545" "1b30c730407365d2" [
    express .parties .effect .provider [.«含定位卫星IP热点基站蓝牙设备标识系统品牌型号运营无线网络外存权限各传感进程应用及通话状态»]] (sources := [2500])

-- 链接 · 指向高德定位政策
def paragraph_2759 : Clause :=
  clause 2759 "@2759" "53808b143fb7faa5" [] (sources := [2500]) (needs := ["高德定位隐私政策"]) (reason := "指向高德定位政策")

-- 频率 · 使用录音定位，排除关闭定位时，第三方对应的效果为录音定位收集
def paragraph_2804 : Clause :=
  clause 2804 "@2804" "840568bfde391ff5" [
    express .external .effect .user [.«录音定位收集»] { required := [.«使用录音定位»], excluded := [.«关闭定位»] },
    express .external .duty .user [.«停止录音定位收集»]
      { required := [.«关闭定位»] }] (sources := [2500, 2506, 2523, 2545])

-- 微博 · 双方对应的效果为包括新浪分享
def paragraph_2834 : Clause :=
  clause 2834 "@2834" "b8c4a24719dde260" [
    express .parties .effect .provider [.«包括新浪分享»]]

-- 主体 · 双方对应的效果为北京微梦创科网络技术运营
def paragraph_2839 : Clause :=
  clause 2839 "@2839" "6f8d196fc7c0ef78" [
    express .parties .effect .provider [.«北京微梦创科网络技术运营»]] (sources := [2834])

-- 功能 · 双方对应的效果为分享到微博
def paragraph_2858 : Clause :=
  clause 2858 "@2858" "69a89be6531c6aa0" [
    express .parties .effect .provider [.«分享到微博»]] (sources := [2834])

-- 资料 · 双方对应的效果为微博分享含进程位置及应用名版本
def paragraph_2876 : Clause :=
  clause 2876 "@2876" "8b4126e35cc6a7a8" [
    express .parties .effect .provider [.«微博分享含进程位置及应用名版本»]] (sources := [2834])

-- 链接 · 所列新浪说明
def paragraph_2917 : Clause :=
  clause 2917 "@2917" "f00d7b67a523783a" [] (sources := [2834]) (needs := ["微博SDK隐私政策"]) (reason := "所列新浪说明")

-- 频率 · 点击分享微博时，第三方对应的效果为分享微博收一次
def paragraph_2966 : Clause :=
  clause 2966 "@2966" "11e7b9e3fe7b74dc" [
    express .external .effect .user [.«分享微博收一次»]
      { required := [.«点击分享微博»] }] (sources := [2834, 2839, 2858, 2876])

-- 分享 · 双方对应的效果为包括腾讯分享
def paragraph_2987 : Clause :=
  clause 2987 "@2987" "1a960c9ee0c4db72" [
    express .parties .effect .provider [.«包括腾讯分享»]]

-- 主体 · 双方对应的效果为深圳腾讯计算机系统运营
def paragraph_2992 : Clause :=
  clause 2992 "@2992" "c8e28a23bc85f5f6" [
    express .parties .effect .provider [.«深圳腾讯计算机系统运营»]] (sources := [2987])

-- 功能 · 双方对应的效果为分享消息到微信和朋友圈
def paragraph_3011 : Clause :=
  clause 3011 "@3011" "10b1fef798b10f44" [
    express .parties .effect .provider [.«分享消息到微信和朋友圈»]] (sources := [2987])

-- 资料 · 双方对应的效果为分享含进程及应用名版本
def paragraph_3033 : Clause :=
  clause 3033 "@3033" "6366691f6e86382a" [
    express .parties .effect .provider [.«分享含进程及应用名版本»]] (sources := [2987])

-- 链接 · 所列腾讯说明
def paragraph_3069 : Clause :=
  clause 3069 "@3069" "ce9131c99b602eee" [] (sources := [2987]) (needs := ["腾讯隐私政策"]) (reason := "所列腾讯说明")

-- 频率 · 点击分享微信或点击分享朋友圈时，第三方对应的效果为分享微信或朋友圈收一次
def paragraph_3130 : Clause :=
  clause 3130 "@3130" "546e8398e9d35bcb" [
    express .external .effect .user [.«分享微信或朋友圈收一次»]
      { alternatives := [.«点击分享微信», .«点击分享朋友圈»] }] (sources := [2987, 2992, 3011, 3033])

-- 钉钉 · 双方对应的效果为钉钉分享由两家钉钉运营分享到钉钉、分享含进程及应用名版本
def paragraph_3154 : Clause :=
  clause 3154 "@3154" "53b06ba73af60820" [
    express .parties .effect .provider [.«钉钉分享由两家钉钉运营分享到钉钉», .«分享含进程及应用名版本»]]
    (needs := ["钉钉开放平台隐私政策", "钉钉开放平台开发者协议"])

-- 频率 · 点击分享钉钉时，第三方对应的效果为分享钉钉收一次
def paragraph_3409 : Clause :=
  clause 3409 "@3409" "2cdfe0bd8029039d" [
    express .external .effect .user [.«分享钉钉收一次»] { required := [.«点击分享钉钉»] }] (sources := [3154])

def agreement : Agreement where
  version := "alibaba-qwenwork-sdk-cn-43a20afd6f028992"
  operator := "千问办公应用（具体组件逐项对应经营者）"
  clauses := [
    paragraph_55, paragraph_158, paragraph_278, paragraph_290,
    paragraph_310, paragraph_327, paragraph_396, paragraph_577,
    paragraph_601, paragraph_606, paragraph_634, paragraph_647,
    paragraph_800, paragraph_911, paragraph_943, paragraph_977,
    paragraph_1005, paragraph_1029, paragraph_1142, paragraph_1290,
    paragraph_1328, paragraph_1333, paragraph_1350, paragraph_1411,
    paragraph_1526, paragraph_1651, paragraph_1681, paragraph_1691,
    paragraph_1710, paragraph_1727, paragraph_1786, paragraph_1841,
    paragraph_1861, paragraph_1874, paragraph_1892, paragraph_1909,
    paragraph_1981, paragraph_2138, paragraph_2158, paragraph_2168,
    paragraph_2196, paragraph_2235, paragraph_2331, paragraph_2479,
    paragraph_2500, paragraph_2506, paragraph_2523, paragraph_2545,
    paragraph_2759, paragraph_2804, paragraph_2834, paragraph_2839,
    paragraph_2858, paragraph_2876, paragraph_2917, paragraph_2966,
    paragraph_2987, paragraph_2992, paragraph_3011, paragraph_3033,
    paragraph_3069, paragraph_3130, paragraph_3154, paragraph_3409]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.SDK.Observed20261220H43a20afd
