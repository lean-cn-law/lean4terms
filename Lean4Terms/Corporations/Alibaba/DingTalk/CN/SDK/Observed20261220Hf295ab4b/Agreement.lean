import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.SDK.Observed20261220Hf295ab4b

open Lean4Terms.Agreements

-- 监测 · 平台可能为运行或功能接入第三方SDK
def paragraph_49 : Clause :=
  clause 49 "@49" "cf129a775c22945b" [
    express .provider .possibility .user [.«为运行或功能接入第三方SDK»],
    express .provider .duty .user [.«审慎严格安全监测合作方获取信息的SDK»]]

-- 公告 · 平台可能因需求业务变化调整第三方SDK
def paragraph_151 : Clause :=
  clause 151 "@151" "387d2323fd6e9979" [
    express .provider .possibility .user [.«因需求业务变化调整第三方SDK»],
    express .provider .duty .user [.«及时公开说明最新接入情况»]]

-- 组件 · 双方对应的效果为包括荣耀推送
def paragraph_272 : Clause :=
  clause 272 "@272" "7a7129280c6bf1e1" [
    express .parties .effect .provider [.«包括荣耀推送»]]

-- 主体 · 双方对应的效果为运营方为深圳荣耀软件技术
def paragraph_280 : Clause :=
  clause 280 "@280" "94974d8e42da51df" [
    express .parties .effect .provider [.«运营方为深圳荣耀软件技术»]] (sources := [272])

-- 功能 · 双方对应的效果为用于荣耀手机推送
def paragraph_297 : Clause :=
  clause 297 "@297" "dc2c32bea17016b2" [
    express .parties .effect .provider [.«用于荣耀手机推送»]] (sources := [272])

-- 资料 · 双方对应的效果为含AAID推送令牌进程应用名版本
def paragraph_319 : Clause :=
  clause 319 "@319" "b69c3e5b1b80e2c9" [
    express .parties .effect .provider [.«含AAID推送令牌进程应用名版本»]] (sources := [272, 280, 297])

-- 链接 · 依所列政策或说明核对
def paragraph_377 : Clause :=
  clause 377 "@377" "9c242be21b875739" [] (sources := [272]) (needs := ["荣耀推送隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括华为推送
def paragraph_453 : Clause :=
  clause 453 "@453" "f1538db13a969b1e" [
    express .parties .effect .provider [.«包括华为推送»]]

-- 主体 · 双方对应的效果为运营方为华为终端
def paragraph_458 : Clause :=
  clause 458 "@458" "72829b3b90484507" [
    express .parties .effect .provider [.«运营方为华为终端»]] (sources := [453])

-- 功能 · 双方对应的效果为用于华为手机推送
def paragraph_471 : Clause :=
  clause 471 "@471" "b1924a73ec2f88f8" [
    express .parties .effect .provider [.«用于华为手机推送»]] (sources := [453])

-- 资料 · 双方对应的效果为含安卓标识运营商国际码进程IP网络类型状态应用列表应用名版本敏感位置无线BSSID
def paragraph_493 : Clause :=
  clause 493 "@493" "0f3242e64a77d5ef" [
    express .parties .effect .provider [.«含安卓标识运营商国际码进程IP网络类型状态应用列表应用名版本敏感位置无线BSSID»]] (sources := [453, 458, 471])

-- 链接 · 依所列政策或说明核对
def paragraph_613 : Clause :=
  clause 613 "@613" "3cad5f33ddd3354f" [] (sources := [453]) (needs := ["华为推送隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括维沃推送
def paragraph_717 : Clause :=
  clause 717 "@717" "cb696fbbc7a6f41d" [
    express .parties .effect .provider [.«包括维沃推送»]]

-- 主体 · 双方对应的效果为运营方为维沃移动通信
def paragraph_727 : Clause :=
  clause 727 "@727" "647fb50e098575a2" [
    express .parties .effect .provider [.«运营方为维沃移动通信»]] (sources := [717])

-- 功能 · 双方对应的效果为用于维沃手机推送
def paragraph_742 : Clause :=
  clause 742 "@742" "883799548a6e79e2" [
    express .parties .effect .provider [.«用于维沃手机推送»]] (sources := [717])

-- 资料 · 双方对应的效果为含进程OAID应用名版本网络状态IP
def paragraph_766 : Clause :=
  clause 766 "@766" "5cadffc0d037d148" [
    express .parties .effect .provider [.«含进程OAID应用名版本网络状态IP»]] (sources := [717, 727, 742])

-- 链接 · 依所列政策或说明核对
def paragraph_838 : Clause :=
  clause 838 "@838" "2d1e6501bc4461d8" [] (sources := [717]) (needs := ["维沃推送隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括OPPO推送
def paragraph_894 : Clause :=
  clause 894 "@894" "9ed3f7762568bd94" [
    express .parties .effect .provider [.«包括OPPO推送»]]

-- 主体 · 双方对应的效果为运营方为广东欢太
def paragraph_911 : Clause :=
  clause 911 "@911" "1b4192101afb31ab" [
    express .parties .effect .provider [.«运营方为广东欢太»]] (sources := [894])

-- 功能 · 双方对应的效果为用于OPPO手机推送
def paragraph_926 : Clause :=
  clause 926 "@926" "3a069304acf1668b" [
    express .parties .effect .provider [.«用于OPPO手机推送»]] (sources := [894])

-- 资料 · 双方对应的效果为含进程应用名版本
def paragraph_950 : Clause :=
  clause 950 "@950" "6366691f6e86382a" [
    express .parties .effect .provider [.«含进程应用名版本»]] (sources := [894, 911, 926])

-- 链接 · 依所列政策或说明核对
def paragraph_986 : Clause :=
  clause 986 "@986" "d316b6063f06ba82" [] (sources := [894]) (needs := ["OPPO推送隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括小米推送
def paragraph_1056 : Clause :=
  clause 1056 "@1056" "06194b2053922910" [
    express .parties .effect .provider [.«包括小米推送»]]

-- 主体 · 双方对应的效果为运营方为北京小米移动软件
def paragraph_1061 : Clause :=
  clause 1061 "@1061" "1b88bf33a2618c20" [
    express .parties .effect .provider [.«运营方为北京小米移动软件»]] (sources := [1056])

-- 功能 · 双方对应的效果为用于小米手机推送
def paragraph_1078 : Clause :=
  clause 1078 "@1078" "faef271e7262e4ef" [
    express .parties .effect .provider [.«用于小米手机推送»]] (sources := [1056])

-- 资料 · 双方对应的效果为含OAID安卓标识进程外存权限应用名版本
def paragraph_1100 : Clause :=
  clause 1100 "@1100" "ef65493a99eb987d" [
    express .parties .effect .provider [.«含OAID安卓标识进程外存权限应用名版本»]] (sources := [1056, 1061, 1078])

-- 链接 · 依所列政策或说明核对
def paragraph_1174 : Clause :=
  clause 1174 "@1174" "cc500a84bbfb6d2c" [] (sources := [1056]) (needs := ["小米推送隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括魅族推送
def paragraph_1230 : Clause :=
  clause 1230 "@1230" "d4a331ca677a3a72" [
    express .parties .effect .provider [.«包括魅族推送»]]

-- 主体 · 双方对应的效果为运营方为珠海星纪魅族
def paragraph_1238 : Clause :=
  clause 1238 "@1238" "717fbfbfbcd671cf" [
    express .parties .effect .provider [.«运营方为珠海星纪魅族»]] (sources := [1230])

-- 功能 · 双方对应的效果为用于魅族手机推送
def paragraph_1257 : Clause :=
  clause 1257 "@1257" "91d6786b72871d07" [
    express .parties .effect .provider [.«用于魅族手机推送»]] (sources := [1230])

-- 资料 · 双方对应的效果为含进程外存权限运营IP网络类型应用名版本网络状态
def paragraph_1279 : Clause :=
  clause 1279 "@1279" "2f461a3ae37d1d2f" [
    express .parties .effect .provider [.«含进程外存权限运营IP网络类型应用名版本网络状态»]] (sources := [1230, 1238, 1257])

-- 链接 · 依所列政策或说明核对
def paragraph_1349 : Clause :=
  clause 1349 "@1349" "15855f9ce1790307" [] (sources := [1230]) (needs := ["魅族推送隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括支付客户端
def paragraph_1392 : Clause :=
  clause 1392 "@1392" "379633e52df8036d" [
    express .parties .effect .provider [.«包括支付客户端»]]

-- 主体 · 双方对应的效果为运营方为支付宝杭州数字服务技术
def paragraph_1404 : Clause :=
  clause 1404 "@1404" "d9d9ed4d16c9fdae" [
    express .parties .effect .provider [.«运营方为支付宝杭州数字服务技术»]] (sources := [1392])

-- 功能 · 双方对应的效果为用于收付款风控刷脸安全认证小程序框架扫一扫
def paragraph_1426 : Clause :=
  clause 1426 "@1426" "594887ce53ba9e7a" [
    express .parties .effect .provider [.«用于收付款风控刷脸安全认证小程序框架扫一扫»]] (sources := [1392])

-- 资料 · 双方对应的效果为含设备标识序列号通讯录敏感位置IP相机麦克风外存拨号无线登录账号运营网络录音权限进程蓝牙传感剪贴板应用及安装列表通话状态
def paragraph_1481 : Clause :=
  clause 1481 "@1481" "b97857f8345b909e" [
    express .parties .effect .provider [.«含设备标识序列号通讯录敏感位置IP相机麦克风外存拨号无线登录账号运营网络录音权限进程蓝牙传感剪贴板应用及安装列表通话状态»]] (sources := [1392, 1404, 1426])

-- 链接 · 依所列政策或说明核对
def paragraph_1716 : Clause :=
  clause 1716 "@1716" "80bb90eded36109d" [] (sources := [1392]) (needs := ["支付客户端隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括支付宝分享
def paragraph_1895 : Clause :=
  clause 1895 "@1895" "6eca0e7a9403b69c" [
    express .parties .effect .provider [.«包括支付宝分享»]]

-- 主体 · 双方对应的效果为运营方为支付宝杭州信息技术
def paragraph_1905 : Clause :=
  clause 1905 "@1905" "e23f9cde3d4da77f" [
    express .parties .effect .provider [.«运营方为支付宝杭州信息技术»]] (sources := [1895])

-- 功能 · 双方对应的效果为用于图片网页等分享至支付宝客户端
def paragraph_1925 : Clause :=
  clause 1925 "@1925" "7547024a269f71f4" [
    express .parties .effect .provider [.«用于图片网页等分享至支付宝客户端»]] (sources := [1895])

-- 资料 · 安卓时，第三方不得通过第三方应用收集用户个人数据
def paragraph_1949 : Clause :=
  clause 1949 "@1949" "589230bf6185375e" [
    express .external .ban .user [.«通过第三方应用收集用户个人数据»] { required := [.«安卓»] },
    express .external .effect .user [.«读取剪贴板提供分享»]
      { required := [.«苹果系统»] }] (sources := [1895, 1905, 1925])

-- 链接 · 依所列政策或说明核对
def paragraph_2007 : Clause :=
  clause 2007 "@2007" "334e154bebe5c056" [] (sources := [1895]) (needs := ["支付宝分享隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括定位组件
def paragraph_2058 : Clause :=
  clause 2058 "@2058" "8f2808aad8cca44e" [
    express .parties .effect .provider [.«包括定位组件»]]

-- 主体 · 双方对应的效果为运营方为北京高德图强
def paragraph_2064 : Clause :=
  clause 2064 "@2064" "b01fd56eb540c474" [
    express .parties .effect .provider [.«运营方为北京高德图强»]] (sources := [2058])

-- 功能 · 双方对应的效果为用于位置考勤及对话发送共享位置
def paragraph_2081 : Clause :=
  clause 2081 "@2081" "49f21c2252846e5a" [
    express .parties .effect .provider [.«用于位置考勤及对话发送共享位置»]] (sources := [2058])

-- 资料 · 双方对应的效果为含敏感位置卫星IP热点基站蓝牙设备标识系统品牌型号运营无线网络外存权限传感进程应用及通话状态
def paragraph_2120 : Clause :=
  clause 2120 "@2120" "d0318f8344667058" [
    express .parties .effect .provider [.«含敏感位置卫星IP热点基站蓝牙设备标识系统品牌型号运营无线网络外存权限传感进程应用及通话状态»]] (sources := [2058, 2064, 2081])

-- 链接 · 依所列政策或说明核对
def paragraph_2342 : Clause :=
  clause 2342 "@2342" "979f6a36a51e696b" [] (sources := [2058]) (needs := ["定位组件隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括地图组件
def paragraph_2386 : Clause :=
  clause 2386 "@2386" "c6c6ce239e340636" [
    express .parties .effect .provider [.«包括地图组件»]]

-- 主体 · 双方对应的效果为运营方为北京高德图强
def paragraph_2392 : Clause :=
  clause 2392 "@2392" "b01fd56eb540c474" [
    express .parties .effect .provider [.«运营方为北京高德图强»]] (sources := [2386])

-- 功能 · 双方对应的效果为用于应用内展示地图
def paragraph_2409 : Clause :=
  clause 2409 "@2409" "7aad96c6f00bb192" [
    express .parties .effect .provider [.«用于应用内展示地图»]] (sources := [2386])

-- 资料 · 双方对应的效果为含OAID应用品牌型号系统运营分辨率旋转加速度压力方向地磁传感信号强度
def paragraph_2430 : Clause :=
  clause 2430 "@2430" "aec3fee23f147e53" [
    express .parties .effect .provider [.«含OAID应用品牌型号系统运营分辨率旋转加速度压力方向地磁传感信号强度»]] (sources := [2386, 2392, 2409])

-- 链接 · 依所列政策或说明核对
def paragraph_2530 : Clause :=
  clause 2530 "@2530" "979f6a36a51e696b" [] (sources := [2386]) (needs := ["地图组件隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括轻量地图
def paragraph_2574 : Clause :=
  clause 2574 "@2574" "f9f2580bfb354112" [
    express .parties .effect .provider [.«包括轻量地图»]]

-- 主体 · 双方对应的效果为运营方为北京高德图强
def paragraph_2583 : Clause :=
  clause 2583 "@2583" "b01fd56eb540c474" [
    express .parties .effect .provider [.«运营方为北京高德图强»]] (sources := [2574])

-- 功能 · 双方对应的效果为用于应用内展示轻量地图
def paragraph_2600 : Clause :=
  clause 2600 "@2600" "13b48d7f8c4562fa" [
    express .parties .effect .provider [.«用于应用内展示轻量地图»]] (sources := [2574])

-- 资料 · 双方对应的效果为含OAID应用品牌型号系统运营分辨率旋转加速度压力方向地磁传感信号强度敏感经纬度
def paragraph_2624 : Clause :=
  clause 2624 "@2624" "fca81db3ef44c8bf" [
    express .parties .effect .provider [.«含OAID应用品牌型号系统运营分辨率旋转加速度压力方向地磁传感信号强度敏感经纬度»]] (sources := [2574, 2583, 2600])

-- 链接 · 依所列政策或说明核对
def paragraph_2742 : Clause :=
  clause 2742 "@2742" "979f6a36a51e696b" [] (sources := [2574]) (needs := ["轻量地图隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括优酷投屏
def paragraph_2786 : Clause :=
  clause 2786 "@2786" "c9a8dd4b2d8eba8a" [
    express .parties .effect .provider [.«包括优酷投屏»]]

-- 主体 · 双方对应的效果为运营方为合一信息技术北京
def paragraph_2794 : Clause :=
  clause 2794 "@2794" "ccdb8ff478ecfb45" [
    express .parties .effect .provider [.«运营方为合一信息技术北京»]] (sources := [2786])

-- 功能 · 双方对应的效果为用于应用内投屏
def paragraph_2813 : Clause :=
  clause 2813 "@2813" "44910e3555717a29" [
    express .parties .effect .provider [.«用于应用内投屏»]] (sources := [2786])

-- 资料 · 双方对应的效果为含网络环境运营相机权限IP网络状态应用及通话状态
def paragraph_2828 : Clause :=
  clause 2828 "@2828" "bdbca14ed7e0c057" [
    express .parties .effect .provider [.«含网络环境运营相机权限IP网络状态应用及通话状态»]] (sources := [2786, 2794, 2813])

-- 链接 · 依所列政策或说明核对
def paragraph_2893 : Clause :=
  clause 2893 "@2893" "4d1124453ef1d4d9" [] (sources := [2786]) (needs := ["优酷投屏隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括淘宝组件
def paragraph_2939 : Clause :=
  clause 2939 "@2939" "dc748e9c381bd2ec" [
    express .parties .effect .provider [.«包括淘宝组件»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_2945 : Clause :=
  clause 2945 "@2945" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [2939])

-- 功能 · 双方对应的效果为用于音视频和小程序框架基础能力
def paragraph_2973 : Clause :=
  clause 2973 "@2973" "8d61917d95405d0d" [
    express .parties .effect .provider [.«用于音视频和小程序框架基础能力»]] (sources := [2939])

-- 资料 · 双方对应的效果为含麦克风相机权限进程加速度磁感应方向旋转传感外存权限IP网络应用安装列表剪贴板
def paragraph_3002 : Clause :=
  clause 3002 "@3002" "06738ff722bbd307" [
    express .parties .effect .provider [.«含麦克风相机权限进程加速度磁感应方向旋转传感外存权限IP网络应用安装列表剪贴板»]] (sources := [2939, 2945, 2973])

-- 链接 · 依所列政策或说明核对
def paragraph_3124 : Clause :=
  clause 3124 "@3124" "00a8bb4467e7b050" [] (sources := [2939]) (needs := ["淘宝组件隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括淘宝UT
def paragraph_3279 : Clause :=
  clause 3279 "@3279" "35fa3d624f4e5f3b" [
    express .parties .effect .provider [.«包括淘宝UT»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_3284 : Clause :=
  clause 3284 "@3284" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [3279])

-- 功能 · 双方对应的效果为用于优化产品功能
def paragraph_3312 : Clause :=
  clause 3312 "@3312" "26dc5f80c010afea" [
    express .parties .effect .provider [.«用于优化产品功能»]] (sources := [3279])

-- 资料 · 双方对应的效果为含设备标识进程外存权限重力陀螺运营网络IP应用无线敏感位置
def paragraph_3325 : Clause :=
  clause 3325 "@3325" "4295278eebbc8bb9" [
    express .parties .effect .provider [.«含设备标识进程外存权限重力陀螺运营网络IP应用无线敏感位置»]] (sources := [3279, 3284, 3312])

-- 链接 · 依所列政策或说明核对
def paragraph_3486 : Clause :=
  clause 3486 "@3486" "6799eea5c48b1bc5" [] (sources := [3279]) (needs := ["淘宝UT隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括阿里巴巴工具
def paragraph_3597 : Clause :=
  clause 3597 "@3597" "cddc522afcf01cc1" [
    express .parties .effect .provider [.«包括阿里巴巴工具»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_3631 : Clause :=
  clause 3631 "@3631" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [3597])

-- 功能 · 双方对应的效果为用于小程序安全与网络请求优化
def paragraph_3659 : Clause :=
  clause 3659 "@3659" "96a006e56fdb915f" [
    express .parties .effect .provider [.«用于小程序安全与网络请求优化»]] (sources := [3597])

-- 资料 · 双方对应的效果为含设备标识序列号运营外存相机通讯录权限传感网络IP进程应用
def paragraph_3694 : Clause :=
  clause 3694 "@3694" "bd0acda608d41d04" [
    express .parties .effect .provider [.«含设备标识序列号运营外存相机通讯录权限传感网络IP进程应用»]] (sources := [3597, 3631, 3659])

-- 链接 · 依所列政策或说明核对
def paragraph_3807 : Clause :=
  clause 3807 "@3807" "c1f238b9d0149d42" [] (sources := [3597]) (needs := ["阿里巴巴工具隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括阿里安全
def paragraph_3955 : Clause :=
  clause 3955 "@3955" "4ecb8a4a2e7b5182" [
    express .parties .effect .provider [.«包括阿里安全»]]

-- 主体 · 双方对应的效果为运营方为杭州橙盾
def paragraph_3960 : Clause :=
  clause 3960 "@3960" "c3c6ae1ed0063966" [
    express .parties .effect .provider [.«运营方为杭州橙盾»]] (sources := [3955])

-- 功能 · 双方对应的效果为用于运行联网注册登录防护及以震动态判断模拟点击
def paragraph_3977 : Clause :=
  clause 3977 "@3977" "01a3a0d657cca00a" [
    express .parties .effect .provider [.«用于运行联网注册登录防护及以震动态判断模拟点击»]] (sources := [3955])

-- 资料 · 双方对应的效果为含设备标识系统传感剪贴板敏感位置无线运营麦克风相机权限进程
def paragraph_4038 : Clause :=
  clause 4038 "@4038" "ecf79814b570e4a2" [
    express .parties .effect .provider [.«含设备标识系统传感剪贴板敏感位置无线运营麦克风相机权限进程»]] (sources := [3955, 3960, 3977])

-- 链接 · 依所列政策或说明核对
def paragraph_4161 : Clause :=
  clause 4161 "@4161" "a09c555d35f89f52" [] (sources := [3955]) (needs := ["阿里安全隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括UC浏览播放
def paragraph_4286 : Clause :=
  clause 4286 "@4286" "40868932023cd495" [
    express .parties .effect .provider [.«包括UC浏览播放»]]

-- 主体 · 双方对应的效果为运营方为广州动景计算机
def paragraph_4299 : Clause :=
  clause 4299 "@4299" "a5a31ff21f93a817" [
    express .parties .effect .provider [.«运营方为广州动景计算机»]] (sources := [4286])

-- 功能 · 双方对应的效果为用于受托内嵌浏览及视频播放
def paragraph_4318 : Clause :=
  clause 4318 "@4318" "aec589dcde5cd5bc" [
    express .parties .effect .provider [.«用于受托内嵌浏览及视频播放»]] (sources := [4286])

-- 资料 · 双方对应的效果为含进程外存权限应用IP网络状态
def paragraph_4356 : Clause :=
  clause 4356 "@4356" "4c6cddc432884514" [
    express .parties .effect .provider [.«含进程外存权限应用IP网络状态»]] (sources := [4286, 4299, 4318])

-- 链接 · 依所列政策或说明核对
def paragraph_4415 : Clause :=
  clause 4415 "@4415" "ab11a2c40b7044a2" [] (sources := [4286]) (needs := ["UC浏览播放隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括Crash组件
def paragraph_4518 : Clause :=
  clause 4518 "@4518" "df629432480a0d28" [
    express .parties .effect .provider [.«包括Crash组件»]]

-- 主体 · 双方对应的效果为运营方为广州动景计算机
def paragraph_4528 : Clause :=
  clause 4528 "@4528" "a5a31ff21f93a817" [
    express .parties .effect .provider [.«运营方为广州动景计算机»]] (sources := [4518])

-- 功能 · 双方对应的效果为用于崩溃及性能监测定位原因
def paragraph_4547 : Clause :=
  clause 4547 "@4547" "a85e305affcc1b44" [
    express .parties .effect .provider [.«用于崩溃及性能监测定位原因»]] (sources := [4518])

-- 资料 · 双方对应的效果为含设备标识品牌型号版本网络时间戳应用开发者上传自定义标识日志
def paragraph_4575 : Clause :=
  clause 4575 "@4575" "3d3f434ccda420fe" [
    express .parties .effect .provider [.«含设备标识品牌型号版本网络时间戳应用开发者上传自定义标识日志»]] (sources := [4518, 4528, 4547])

-- 链接 · 依所列政策或说明核对
def paragraph_4676 : Clause :=
  clause 4676 "@4676" "dd24b8e811af6d34" [] (sources := [4518]) (needs := ["Crash组件隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括阿里体育
def paragraph_4731 : Clause :=
  clause 4731 "@4731" "52e96f3ddb15d86a" [
    express .parties .effect .provider [.«包括阿里体育»]]

-- 主体 · 双方对应的效果为运营方为橙狮体育北京
def paragraph_4736 : Clause :=
  clause 4736 "@4736" "b907dc24fcf0f544" [
    express .parties .effect .provider [.«运营方为橙狮体育北京»]] (sources := [4731])

-- 功能 · 双方对应的效果为用于运动计步及图像自动计数
def paragraph_4753 : Clause :=
  clause 4753 "@4753" "2c9de87101f7e0d2" [
    express .parties .effect .provider [.«用于运动计步及图像自动计数»]] (sources := [4731])

-- 资料 · 双方对应的效果为含计步传感设备型号进程应用
def paragraph_4777 : Clause :=
  clause 4777 "@4777" "d36d3bafef742954" [
    express .parties .effect .provider [.«含计步传感设备型号进程应用»]] (sources := [4731, 4736, 4753])

-- 链接 · 依所列政策或说明核对
def paragraph_4828 : Clause :=
  clause 4828 "@4828" "4aa26f9530924698" [] (sources := [4731]) (needs := ["阿里体育隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括淘宝开放
def paragraph_4955 : Clause :=
  clause 4955 "@4955" "1cbae2f8d603f9b4" [
    express .parties .effect .provider [.«包括淘宝开放»]]

-- 主体 · 双方对应的效果为运营方为浙江淘宝网络及淘宝中国软件
def paragraph_4965 : Clause :=
  clause 4965 "@4965" "28905d4f58c8f038" [
    express .parties .effect .provider [.«运营方为浙江淘宝网络及淘宝中国软件»]] (sources := [4955])

-- 功能 · 双方对应的效果为用于调取开放平台数据接口
def paragraph_4993 : Clause :=
  clause 4993 "@4993" "4cc146c3bad161a5" [
    express .parties .effect .provider [.«用于调取开放平台数据接口»]] (sources := [4955])

-- 资料 · 双方对应的效果为含设备标识运营IP进程外存权限网络无线及敏感位置
def paragraph_5030 : Clause :=
  clause 5030 "@5030" "0a02c0546a4232b4" [
    express .parties .effect .provider [.«含设备标识运营IP进程外存权限网络无线及敏感位置»]] (sources := [4955, 4965, 4993])

-- 链接 · 依所列政策或说明核对
def paragraph_5134 : Clause :=
  clause 5134 "@5134" "3706367237c0b8fc" [] (sources := [4955]) (needs := ["淘宝开放隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓微博
def paragraph_5282 : Clause :=
  clause 5282 "@5282" "404462e66882ea6f" [
    express .parties .effect .provider [.«包括安卓微博»]]

-- 主体 · 双方对应的效果为运营方为北京微梦创科
def paragraph_5298 : Clause :=
  clause 5298 "@5298" "6f8d196fc7c0ef78" [
    express .parties .effect .provider [.«运营方为北京微梦创科»]] (sources := [5282])

-- 功能 · 双方对应的效果为用于微博分享
def paragraph_5317 : Clause :=
  clause 5317 "@5317" "69a89be6531c6aa0" [
    express .parties .effect .provider [.«用于微博分享»]] (sources := [5282])

-- 资料 · 双方对应的效果为含进程敏感位置应用名版本
def paragraph_5335 : Clause :=
  clause 5335 "@5335" "29d8bedc3f08a223" [
    express .parties .effect .provider [.«含进程敏感位置应用名版本»]] (sources := [5282, 5298, 5317])

-- 链接 · 依所列政策或说明核对
def paragraph_5384 : Clause :=
  clause 5384 "@5384" "f00d7b67a523783a" [] (sources := [5282]) (needs := ["安卓微博隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓微信
def paragraph_5433 : Clause :=
  clause 5433 "@5433" "777c80779104fa0e" [
    express .parties .effect .provider [.«包括安卓微信»]]

-- 主体 · 双方对应的效果为运营方为深圳腾讯计算机系统
def paragraph_5451 : Clause :=
  clause 5451 "@5451" "c8e28a23bc85f5f6" [
    express .parties .effect .provider [.«运营方为深圳腾讯计算机系统»]] (sources := [5433])

-- 功能 · 双方对应的效果为用于微信分享
def paragraph_5470 : Clause :=
  clause 5470 "@5470" "80664d806389364d" [
    express .parties .effect .provider [.«用于微信分享»]] (sources := [5433])

-- 资料 · 双方对应的效果为含进程应用名版本
def paragraph_5488 : Clause :=
  clause 5488 "@5488" "6366691f6e86382a" [
    express .parties .effect .provider [.«含进程应用名版本»]] (sources := [5433, 5451, 5470])

-- 链接 · 依所列政策或说明核对
def paragraph_5524 : Clause :=
  clause 5524 "@5524" "6d9d9f789667e297" [] (sources := [5433]) (needs := ["安卓微信隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓QQ互联
def paragraph_5619 : Clause :=
  clause 5619 "@5619" "8cbd5746bfd8ab7e" [
    express .parties .effect .provider [.«包括安卓QQ互联»]]

-- 主体 · 双方对应的效果为运营方为深圳腾讯计算机系统
def paragraph_5638 : Clause :=
  clause 5638 "@5638" "c8e28a23bc85f5f6" [
    express .parties .effect .provider [.«运营方为深圳腾讯计算机系统»]] (sources := [5619])

-- 功能 · 双方对应的效果为用于分享到QQ空间及QQ和TIM
def paragraph_5657 : Clause :=
  clause 5657 "@5657" "e1d55883e305c319" [
    express .parties .effect .provider [.«用于分享到QQ空间及QQ和TIM»]] (sources := [5619])

-- 资料 · 双方对应的效果为含设备型号及QQ和TIM安装情况
def paragraph_5684 : Clause :=
  clause 5684 "@5684" "9b4041ea13751cbd" [
    express .parties .effect .provider [.«含设备型号及QQ和TIM安装情况»],
    express .external .effect .user [.«调用相册及内存卡权限»]
      { required := [.«非FileProvider分享多媒体文件»] }] (sources := [5619, 5638, 5657])

-- 链接 · 依所列政策或说明核对
def paragraph_5754 : Clause :=
  clause 5754 "@5754" "50b9c7ecfd26b512" [] (sources := [5619]) (needs := ["安卓QQ互联隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓号码认证
def paragraph_5869 : Clause :=
  clause 5869 "@5869" "1f12682c11013a3a" [
    express .parties .effect .provider [.«包括安卓号码认证»]]

-- 主体 · 双方对应的效果为运营方为阿里巴巴云计算北京
def paragraph_5882 : Clause :=
  clause 5882 "@5882" "ac75b925177dcc4f" [
    express .parties .effect .provider [.«运营方为阿里巴巴云计算北京»]] (sources := [5869])

-- 功能 · 双方对应的效果为用于移动电信联通手机号验证快速登录
def paragraph_5902 : Clause :=
  clause 5902 "@5902" "ae0213edc0041195" [
    express .parties .effect .provider [.«用于移动电信联通手机号验证快速登录»]] (sources := [5869])

-- 资料 · 双方对应的效果为含进程运营网络类型IP外存权限网络状态应用名版本
def paragraph_5938 : Clause :=
  clause 5938 "@5938" "7a5a8a505e2207a2" [
    express .parties .effect .provider [.«含进程运营网络类型IP外存权限网络状态应用名版本»]] (sources := [5869, 5882, 5902])

-- 链接 · 依所列政策或说明核对
def paragraph_6015 : Clause :=
  clause 6015 "@6015" "74ce1405fe9bbcb8" [] (sources := [5869]) (needs := ["安卓号码认证隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括联通认证
def paragraph_6170 : Clause :=
  clause 6170 "@6170" "2922fae1155780ef" [
    express .parties .effect .provider [.«包括联通认证»]]

-- 主体 · 双方对应的效果为运营方为联通在线
def paragraph_6178 : Clause :=
  clause 6178 "@6178" "293319d717a2fd8d" [
    express .parties .effect .provider [.«运营方为联通在线»]] (sources := [6170])

-- 功能 · 双方对应的效果为用于联通一键登录号码认证
def paragraph_6195 : Clause :=
  clause 6195 "@6195" "e5428b2319573788" [
    express .parties .effect .provider [.«用于联通一键登录号码认证»]] (sources := [6170])

-- 资料 · 双方对应的效果为含手机号IP型号系统版本网络及无线状态运营宿主包名签名
def paragraph_6223 : Clause :=
  clause 6223 "@6223" "a0534b23c541ae68" [
    express .parties .effect .provider [.«含手机号IP型号系统版本网络及无线状态运营宿主包名签名»]] (sources := [6170, 6178, 6195])

-- 链接 · 依所列政策或说明核对
def paragraph_6295 : Clause :=
  clause 6295 "@6295" "30d3157845964cc3" [] (sources := [6170]) (needs := ["联通认证隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括金山WPS
def paragraph_6352 : Clause :=
  clause 6352 "@6352" "95956bfb992226cd" [
    express .parties .effect .provider [.«包括金山WPS»]]

-- 主体 · 双方对应的效果为运营方为珠海金山办公软件
def paragraph_6360 : Clause :=
  clause 6360 "@6360" "016f9859846ec109" [
    express .parties .effect .provider [.«运营方为珠海金山办公软件»]] (sources := [6352])

-- 功能 · 双方对应的效果为用于文档预览
def paragraph_6377 : Clause :=
  clause 6377 "@6377" "8b12eb87006434a5" [
    express .parties .effect .provider [.«用于文档预览»]] (sources := [6352])

-- 资料 · 双方对应的效果为含进程设备应用列表安卓标识运营网络IP外存权限应用安装列表敏感位置
def paragraph_6399 : Clause :=
  clause 6399 "@6399" "5d2e1f0830db0ad8" [
    express .parties .effect .provider [.«含进程设备应用列表安卓标识运营网络IP外存权限应用安装列表敏感位置»]] (sources := [6352, 6360, 6377])

-- 链接 · 依所列政策或说明核对
def paragraph_6513 : Clause :=
  clause 6513 "@6513" "8f5c99dc4e13ddcc" [] (sources := [6352]) (needs := ["金山WPS隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括手写笔
def paragraph_6564 : Clause :=
  clause 6564 "@6564" "4ced6c09f5889f97" [
    express .parties .effect .provider [.«包括手写笔»]]

-- 主体 · 双方对应的效果为运营方为华为软件技术
def paragraph_6570 : Clause :=
  clause 6570 "@6570" "fc4bc68117503402" [
    express .parties .effect .provider [.«运营方为华为软件技术»]] (sources := [6564])

-- 功能 · 双方对应的效果为用于华为平板手写批签
def paragraph_6585 : Clause :=
  clause 6585 "@6585" "190fa1ca04664be2" [
    express .parties .effect .provider [.«用于华为平板手写批签»]] (sources := [6564])

-- 资料 · 双方对应的效果为含进程手写笔迹
def paragraph_6605 : Clause :=
  clause 6605 "@6605" "2812476caaeee569" [
    express .parties .effect .provider [.«含进程手写笔迹»]] (sources := [6564, 6570, 6585])

-- 链接 · 依所列政策或说明核对
def paragraph_6629 : Clause :=
  clause 6629 "@6629" "26ccdbb20276538f" [] (sources := [6564]) (needs := ["手写笔隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括谷歌FCM
def paragraph_6750 : Clause :=
  clause 6750 "@6750" "cef995a234a4da44" [
    express .parties .effect .provider [.«包括谷歌FCM»]]

-- 主体 · 双方对应的效果为运营方为Google公司
def paragraph_6769 : Clause :=
  clause 6769 "@6769" "6e35f817a26de15b" [
    express .parties .effect .provider [.«运营方为Google公司»]] (sources := [6750])

-- 功能 · 双方对应的效果为用于Nexus或Pixel推送
def paragraph_6784 : Clause :=
  clause 6784 "@6784" "6c2c4d45c84ffbc1" [
    express .parties .effect .provider [.«用于Nexus或Pixel推送»]] (sources := [6750])

-- 资料 · 双方对应的效果为含进程IP外存权限安卓标识应用名版本
def paragraph_6818 : Clause :=
  clause 6818 "@6818" "227285e31ba55977" [
    express .parties .effect .provider [.«含进程IP外存权限安卓标识应用名版本»]] (sources := [6750, 6769, 6784])

-- 链接 · 依所列政策或说明核对
def paragraph_6884 : Clause :=
  clause 6884 "@6884" "c6728f8385746b5d" [] (sources := [6750]) (needs := ["谷歌FCM隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括Rokid引擎
def paragraph_6937 : Clause :=
  clause 6937 "@6937" "d58dc560d30494a5" [
    express .parties .effect .provider [.«包括Rokid引擎»]]

-- 主体 · 双方对应的效果为运营方为杭州灵伴
def paragraph_6967 : Clause :=
  clause 6967 "@6967" "be28895930662287" [
    express .parties .effect .provider [.«运营方为杭州灵伴»]] (sources := [6937])

-- 功能 · 双方对应的效果为用于数字文化墙环境跟踪等增强现实
def paragraph_6982 : Clause :=
  clause 6982 "@6982" "a6e61a50d94058f5" [
    express .parties .effect .provider [.«用于数字文化墙环境跟踪等增强现实»]] (sources := [6937])

-- 资料 · 双方对应的效果为含麦克风相机相册权限IP外存权限进程应用
def paragraph_7012 : Clause :=
  clause 7012 "@7012" "0882df75483a79ad" [
    express .parties .effect .provider [.«含麦克风相机相册权限IP外存权限进程应用»]] (sources := [6937, 6967, 6982])

-- 链接 · 依所列政策或说明核对
def paragraph_7078 : Clause :=
  clause 7078 "@7078" "87ba399c8ffa1cc1" [] (sources := [6937]) (needs := ["Rokid引擎隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括网商银行
def paragraph_7144 : Clause :=
  clause 7144 "@7144" "99a1ff7baf22aa61" [
    express .parties .effect .provider [.«包括网商银行»]]

-- 主体 · 双方对应的效果为运营方为浙江网商银行
def paragraph_7152 : Clause :=
  clause 7152 "@7152" "3377216ae7360303" [
    express .parties .effect .provider [.«运营方为浙江网商银行»]] (sources := [7144])

-- 功能 · 双方对应的效果为用于应用中心使用银行功能
def paragraph_7169 : Clause :=
  clause 7169 "@7169" "2d5b0c4a2d441460" [
    express .parties .effect .provider [.«用于应用中心使用银行功能»]] (sources := [7144])

-- 资料 · 双方对应的效果为含运营安卓标识IP网络状态应用
def paragraph_7193 : Clause :=
  clause 7193 "@7193" "aa41b37dc27c46cb" [
    express .parties .effect .provider [.«含运营安卓标识IP网络状态应用»]] (sources := [7144, 7152, 7169])

-- 链接 · 依所列政策或说明核对
def paragraph_7272 : Clause :=
  clause 7272 "@7272" "c42a4072a379580f" [] (sources := [7144]) (needs := ["网商银行隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓域名解析
def paragraph_7356 : Clause :=
  clause 7356 "@7356" "01902621d3285e77" [
    express .parties .effect .provider [.«包括安卓域名解析»]]

-- 主体 · 双方对应的效果为运营方为杭州阿里云智能
def paragraph_7372 : Clause :=
  clause 7372 "@7372" "773b4dafdb1787f7" [
    express .parties .effect .provider [.«运营方为杭州阿里云智能»]] (sources := [7356])

-- 功能 · 双方对应的效果为用于HTTPDNS防劫持
def paragraph_7390 : Clause :=
  clause 7390 "@7390" "1b8f74ceff682025" [
    express .parties .effect .provider [.«用于HTTPDNS防劫持»]] (sources := [7356])

-- 资料 · 双方对应的效果为含品牌型号系统版本网络类型
def paragraph_7414 : Clause :=
  clause 7414 "@7414" "ccd1c9bdc19cce9e" [
    express .parties .effect .provider [.«含品牌型号系统版本网络类型»]] (sources := [7356, 7372, 7390])

-- 链接 · 依所列政策或说明核对
def paragraph_7461 : Clause :=
  clause 7461 "@7461" "92f712bea3e8ea90" [] (sources := [7356]) (needs := ["安卓域名解析隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓SLS
def paragraph_7616 : Clause :=
  clause 7616 "@7616" "40750eda76bda232" [
    express .parties .effect .provider [.«包括安卓SLS»]]

-- 主体 · 双方对应的效果为运营方为阿里云计算
def paragraph_7632 : Clause :=
  clause 7632 "@7632" "718853eb96d912f2" [
    express .parties .effect .provider [.«运营方为阿里云计算»]] (sources := [7616])

-- 功能 · 双方对应的效果为用于日志采集上报及统计分析
def paragraph_7646 : Clause :=
  clause 7646 "@7646" "eb06cd1cda1b1c0d" [
    express .parties .effect .provider [.«用于日志采集上报及统计分析»]] (sources := [7616])

-- 资料 · 双方对应的效果为含设备型号系统应用网络运营操作参数时间响应耗时步骤错误原因
def paragraph_7670 : Clause :=
  clause 7670 "@7670" "c2fe5a8b76ef0316" [
    express .parties .effect .provider [.«含设备型号系统应用网络运营操作参数时间响应耗时步骤错误原因»]] (sources := [7616, 7632, 7646])

-- 链接 · 依所列政策或说明核对
def paragraph_7762 : Clause :=
  clause 7762 "@7762" "c2e621aa8b1fc207" [] (sources := [7616]) (needs := ["安卓SLS隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓OSS
def paragraph_7917 : Clause :=
  clause 7917 "@7917" "ee4d8f2fbc466e07" [
    express .parties .effect .provider [.«包括安卓OSS»]]

-- 主体 · 双方对应的效果为运营方为阿里云计算
def paragraph_7937 : Clause :=
  clause 7937 "@7937" "718853eb96d912f2" [
    express .parties .effect .provider [.«运营方为阿里云计算»]] (sources := [7917])

-- 功能 · 双方对应的效果为用于对象存储文件上传下载
def paragraph_7951 : Clause :=
  clause 7951 "@7951" "d415cf3924af67c8" [
    express .parties .effect .provider [.«用于对象存储文件上传下载»]] (sources := [7917])

-- 资料 · 双方对应的效果为含设备型号系统
def paragraph_7977 : Clause :=
  clause 7977 "@7977" "30595a975d5e17f5" [
    express .parties .effect .provider [.«含设备型号系统»],
    express .parties .effect .provider [.«读本地上传下载的外存权限可选»]] (sources := [7917, 7937, 7951])

-- 链接 · 依所列政策或说明核对
def paragraph_8036 : Clause :=
  clause 8036 "@8036" "57eb0d80d78a84db" [] (sources := [7917]) (needs := ["安卓OSS隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓崩溃
def paragraph_8153 : Clause :=
  clause 8153 "@8153" "913c5c5c0dbbc11b" [
    express .parties .effect .provider [.«包括安卓崩溃»]]

-- 主体 · 双方对应的效果为运营方为杭州阿里云智能
def paragraph_8166 : Clause :=
  clause 8166 "@8166" "773b4dafdb1787f7" [
    express .parties .effect .provider [.«运营方为杭州阿里云智能»]] (sources := [8153])

-- 功能 · 双方对应的效果为用于崩溃日志上报分析
def paragraph_8184 : Clause :=
  clause 8184 "@8184" "ce89d8a4ba8e5abc" [
    express .parties .effect .provider [.«用于崩溃日志上报分析»]] (sources := [8153])

-- 资料 · 双方对应的效果为含CPU设备品牌型号分辨率系统版本语言运营网络类型
def paragraph_8205 : Clause :=
  clause 8205 "@8205" "fc94413b0ac9e10f" [
    express .parties .effect .provider [.«含CPU设备品牌型号分辨率系统版本语言运营网络类型»]] (sources := [8153, 8166, 8184])

-- 链接 · 依所列政策或说明核对
def paragraph_8271 : Clause :=
  clause 8271 "@8271" "92f712bea3e8ea90" [] (sources := [8153]) (needs := ["安卓崩溃隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓远程日志
def paragraph_8426 : Clause :=
  clause 8426 "@8426" "d5689df71e2959a4" [
    express .parties .effect .provider [.«包括安卓远程日志»]]

-- 主体 · 双方对应的效果为运营方为杭州阿里云智能
def paragraph_8439 : Clause :=
  clause 8439 "@8439" "773b4dafdb1787f7" [
    express .parties .effect .provider [.«运营方为杭州阿里云智能»]] (sources := [8426])

-- 功能 · 双方对应的效果为用于拉取指定设备日志上报及缓存
def paragraph_8457 : Clause :=
  clause 8457 "@8457" "636a08043ed9260d" [
    express .parties .effect .provider [.«用于拉取指定设备日志上报及缓存»]] (sources := [8426])

-- 资料 · 双方对应的效果为含设备品牌型号分辨率系统版本语言运营网络类型
def paragraph_8481 : Clause :=
  clause 8481 "@8481" "de4857a7ea91377c" [
    express .parties .effect .provider [.«含设备品牌型号分辨率系统版本语言运营网络类型»]] (sources := [8426, 8439, 8457])

-- 链接 · 依所列政策或说明核对
def paragraph_8543 : Clause :=
  clause 8543 "@8543" "92f712bea3e8ea90" [] (sources := [8426]) (needs := ["安卓远程日志隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓金融实人
def paragraph_8698 : Clause :=
  clause 8698 "@8698" "01d6e5efa1d7766c" [
    express .parties .effect .provider [.«包括安卓金融实人»]]

-- 主体 · 双方对应的效果为运营方为杭州阿里云智能
def paragraph_8714 : Clause :=
  clause 8714 "@8714" "773b4dafdb1787f7" [
    express .parties .effect .provider [.«运营方为杭州阿里云智能»]] (sources := [8698])

-- 功能 · 双方对应的效果为用于实人认证人脸核身等身份核验
def paragraph_8732 : Clause :=
  clause 8732 "@8732" "a81b86ac3fa50d78" [
    express .parties .effect .provider [.«用于实人认证人脸核身等身份核验»]] (sources := [8698])

-- 资料 · 双方对应的效果为含设备标识硬件系统传感列表无线运营网络SIM应用姓名敏感证件人脸图像视频流相机麦克风录屏权限
def paragraph_8757 : Clause :=
  clause 8757 "@8757" "1beacd8db5a124a8" [
    express .parties .effect .provider [.«含设备标识硬件系统传感列表无线运营网络SIM应用姓名敏感证件人脸图像视频流相机麦克风录屏权限»],
    express .external .effect .user [.«收敏感声纹及语音»]
      { required := [.«意愿认证»] }] (sources := [8698, 8714, 8732])

-- 链接 · 依所列政策或说明核对
def paragraph_8998 : Clause :=
  clause 8998 "@8998" "cb0c447f600b08b0" [] (sources := [8698]) (needs := ["安卓金融实人隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括安卓阿里云播放
def paragraph_9115 : Clause :=
  clause 9115 "@9115" "734d77d96f0df0ec" [
    express .parties .effect .provider [.«包括安卓阿里云播放»]]

-- 主体 · 双方对应的效果为运营方为阿里云计算
def paragraph_9133 : Clause :=
  clause 9133 "@9133" "718853eb96d912f2" [
    express .parties .effect .provider [.«运营方为阿里云计算»]] (sources := [9115])

-- 功能 · 双方对应的效果为用于音视频播放
def paragraph_9147 : Clause :=
  clause 9147 "@9147" "37ae66a6c1ad3d49" [
    express .parties .effect .provider [.«用于音视频播放»]] (sources := [9115])

-- 资料 · 双方对应的效果为含应用唯一标识型号IP分辨率外存权限
def paragraph_9163 : Clause :=
  clause 9163 "@9163" "753b20b007175ed4" [
    express .parties .effect .provider [.«含应用唯一标识型号IP分辨率外存权限»]] (sources := [9115, 9133, 9147])

-- 链接 · 依所列政策或说明核对
def paragraph_9225 : Clause :=
  clause 9225 "@9225" "2ff7e5b7f8a26eab" [] (sources := [9115]) (needs := ["安卓阿里云播放隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括通信增强
def paragraph_9344 : Clause :=
  clause 9344 "@9344" "82cbcb823d866e29" [
    express .parties .effect .provider [.«包括通信增强»]]

-- 主体 · 双方对应的效果为运营方为华为软件技术
def paragraph_9357 : Clause :=
  clause 9357 "@9357" "fc4bc68117503402" [
    express .parties .effect .provider [.«运营方为华为软件技术»]] (sources := [9344])

-- 功能 · 双方对应的效果为用于网络信息及Modem增强
def paragraph_9372 : Clause :=
  clause 9372 "@9372" "69cfdd6db30b2456" [
    express .parties .effect .provider [.«用于网络信息及Modem增强»]] (sources := [9344])

-- 资料 · 双方对应的效果为含厂商品牌应用位置授权情况接口信息运营标识国家码
def paragraph_9402 : Clause :=
  clause 9402 "@9402" "12b6a8e3bfa00a5e" [
    express .parties .effect .provider [.«含厂商品牌应用位置授权情况接口信息运营标识国家码»],
    express .external .duty .user [.«仅端侧处理网络小区信息»]] (sources := [9344, 9357, 9372])

-- 链接 · 依所列政策或说明核对
def paragraph_9518 : Clause :=
  clause 9518 "@9518" "2b023e9dfdf8c8a6" [] (sources := [9344]) (needs := ["通信增强隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括华为AR
def paragraph_9633 : Clause :=
  clause 9633 "@9633" "686a9d82e5fca5a5" [
    express .parties .effect .provider [.«包括华为AR»]]

-- 主体 · 双方对应的效果为运营方为华为软件技术
def paragraph_9650 : Clause :=
  clause 9650 "@9650" "fc4bc68117503402" [
    express .parties .effect .provider [.«运营方为华为软件技术»]] (sources := [9633])

-- 功能 · 双方对应的效果为用于增强现实
def paragraph_9665 : Clause :=
  clause 9665 "@9665" "2ad4955e0149b4fc" [
    express .parties .effect .provider [.«用于增强现实»]] (sources := [9633])

-- 资料 · 双方对应的效果为含系统型号地区国家码加速度陀螺重力磁力标识应用基本及使用信息相机网络文件读取权限
def paragraph_9685 : Clause :=
  clause 9685 "@9685" "feebb51a05b321a0" [
    express .parties .effect .provider [.«含系统型号地区国家码加速度陀螺重力磁力标识应用基本及使用信息相机网络文件读取权限»]] (sources := [9633, 9650, 9665])

-- 链接 · 依所列政策或说明核对
def paragraph_9790 : Clause :=
  clause 9790 "@9790" "410102feb4ee554b" [] (sources := [9633]) (needs := ["华为AR隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀HTEE
def paragraph_9907 : Clause :=
  clause 9907 "@9907" "6ae0d7f7545a5a5f" [
    express .parties .effect .provider [.«包括荣耀HTEE»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_9916 : Clause :=
  clause 9916 "@9916" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [9907])

-- 功能 · 双方对应的效果为用于生物识别电子签名等安全相机
def paragraph_9931 : Clause :=
  clause 9931 "@9931" "0a57cc0809312553" [
    express .parties .effect .provider [.«用于生物识别电子签名等安全相机»]] (sources := [9907])

-- 资料 · 基本业务功能时，第三方不得收集个人信息
def paragraph_9962 : Clause :=
  clause 9962 "@9962" "e1a06f60f9bf5f98" [
    express .external .ban .user [.«收集个人信息»] { required := [.«基本业务功能»] },
    express .external .duty .user [.«仅端侧处理面容且不留存»] { required := [.«安全相机扩展»] },
    express .parties .effect .provider [.«摄像头权限可选»]] (sources := [9907, 9916, 9931])

-- 链接 · 依所列政策或说明核对
def paragraph_10029 : Clause :=
  clause 10029 "@10029" "3f7da2569a7ad32c" [] (sources := [9907]) (needs := ["荣耀HTEE隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀MDM
def paragraph_10095 : Clause :=
  clause 10095 "@10095" "d7bad03ccaa17cf9" [
    express .parties .effect .provider [.«包括荣耀MDM»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_10109 : Clause :=
  clause 10109 "@10109" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [10095])

-- 功能 · 双方对应的效果为用于企业设备和应用安全管理
def paragraph_10124 : Clause :=
  clause 10124 "@10124" "51f27236617eb9bc" [
    express .parties .effect .provider [.«用于企业设备和应用安全管理»]] (sources := [10095])

-- 资料 · 双方对应的效果为合规说明列不处理个人信息
def paragraph_10153 : Clause :=
  clause 10153 "@10153" "e1dd96d3aa829a98" [
    express .parties .effect .provider [.«合规说明列不处理个人信息»]] (sources := [10095, 10109, 10124])

-- 链接 · 依所列政策或说明核对
def paragraph_10185 : Clause :=
  clause 10185 "@10185" "5075d80f9ea1566e" [] (sources := [10095]) (needs := ["荣耀MDM合规说明"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀媒体
def paragraph_10265 : Clause :=
  clause 10265 "@10265" "ba247ecdf2f2eb22" [
    express .parties .effect .provider [.«包括荣耀媒体»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_10286 : Clause :=
  clause 10286 "@10286" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [10265])

-- 功能 · 双方对应的效果为用于人像地点分类相册查询
def paragraph_10301 : Clause :=
  clause 10301 "@10301" "875d22b2270f325c" [
    express .parties .effect .provider [.«用于人像地点分类相册查询»]] (sources := [10265])

-- 资料 · 第三方应仅端侧处理图片视频相册名输入文本且不留存
def paragraph_10332 : Clause :=
  clause 10332 "@10332" "6973ae7e18cec363" [
    express .external .duty .user [.«仅端侧处理图片视频相册名输入文本且不留存»],
    express .parties .effect .provider [.«含存储权限及可选媒体位置访问权限»]] (sources := [10265, 10286, 10301])

-- 链接 · 依所列政策或说明核对
def paragraph_10404 : Clause :=
  clause 10404 "@10404" "9c87bda04b2c24ac" [] (sources := [10265]) (needs := ["荣耀媒体隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀加速
def paragraph_10470 : Clause :=
  clause 10470 "@10470" "6499641854c4c0d8" [
    express .parties .effect .provider [.«包括荣耀加速»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_10494 : Clause :=
  clause 10494 "@10494" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [10470])

-- 功能 · 双方对应的效果为用于网络感知多网并发
def paragraph_10509 : Clause :=
  clause 10509 "@10509" "28bc2c4d325d1a0e" [
    express .parties .effect .provider [.«用于网络感知多网并发»]] (sources := [10470])

-- 资料 · 双方对应的效果为合规说明列不处理个人信息
def paragraph_10538 : Clause :=
  clause 10538 "@10538" "e1dd96d3aa829a98" [
    express .parties .effect .provider [.«合规说明列不处理个人信息»]] (sources := [10470, 10494, 10509])

-- 链接 · 依所列政策或说明核对
def paragraph_10570 : Clause :=
  clause 10570 "@10570" "a20f38994dfda2ef" [] (sources := [10470]) (needs := ["荣耀加速合规说明"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀诊断
def paragraph_10650 : Clause :=
  clause 10650 "@10650" "d50ac1f4c252bf08" [
    express .parties .effect .provider [.«包括荣耀诊断»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_10669 : Clause :=
  clause 10669 "@10669" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [10650])

-- 功能 · 双方对应的效果为用于崩溃卡顿高功耗故障诊断
def paragraph_10684 : Clause :=
  clause 10684 "@10684" "bba887ef9bed02be" [
    express .parties .effect .provider [.«用于崩溃卡顿高功耗故障诊断»]] (sources := [10650])

-- 资料 · 双方对应的效果为合规说明列不处理个人信息
def paragraph_10719 : Clause :=
  clause 10719 "@10719" "e1dd96d3aa829a98" [
    express .parties .effect .provider [.«合规说明列不处理个人信息»]] (sources := [10650, 10669, 10684])

-- 链接 · 依所列政策或说明核对
def paragraph_10751 : Clause :=
  clause 10751 "@10751" "13de376d6ed04d02" [] (sources := [10650]) (needs := ["荣耀诊断合规说明"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀认证
def paragraph_10834 : Clause :=
  clause 10834 "@10834" "101c547c37cd5327" [
    express .parties .effect .provider [.«包括荣耀认证»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_10854 : Clause :=
  clause 10854 "@10854" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [10834])

-- 功能 · 双方对应的效果为用于登录支付身份认证儿童识别
def paragraph_10869 : Clause :=
  clause 10869 "@10869" "2a7fa74b9071138d" [
    express .parties .effect .provider [.«用于登录支付身份认证儿童识别»]] (sources := [10834])

-- 资料 · 第三方应敏感面部特征及儿童账号面部声音触屏特征仅端侧处理、不留存或上传所列识别特征
def paragraph_10896 : Clause :=
  clause 10896 "@10896" "efdb922d7cd299f9" [
    express .external .duty .user [.«敏感面部特征及儿童账号面部声音触屏特征仅端侧处理», .«不留存或上传所列识别特征»],
    express .parties .effect .provider [.«列生物识别权限»]] (sources := [10834, 10854, 10869])

-- 链接 · 依所列政策或说明核对
def paragraph_10974 : Clause :=
  clause 10974 "@10974" "53875e7006072746" [] (sources := [10834]) (needs := ["荣耀认证隐私政策"]) (reason := "依所列政策或说明核对")

-- 组件 · 双方对应的效果为包括荣耀风险
def paragraph_11040 : Clause :=
  clause 11040 "@11040" "a57e40503e0e7d2f" [
    express .parties .effect .provider [.«包括荣耀风险»]]

-- 主体 · 双方对应的效果为运营方为荣耀终端
def paragraph_11063 : Clause :=
  clause 11063 "@11063" "b84df46bf311006a" [
    express .parties .effect .provider [.«运营方为荣耀终端»]] (sources := [11040])

-- 功能 · 双方对应的效果为用于模拟触屏设备健康反诈风险查询
def paragraph_11078 : Clause :=
  clause 11078 "@11078" "2b61c0d75c6f444f" [
    express .parties .effect .provider [.«用于模拟触屏设备健康反诈风险查询»]] (sources := [11040])

-- 资料 · 双方对应的效果为合规说明列不处理个人信息
def paragraph_11115 : Clause :=
  clause 11115 "@11115" "e1dd96d3aa829a98" [
    express .parties .effect .provider [.«合规说明列不处理个人信息»]] (sources := [11040, 11063, 11078])

-- 链接 · 依所列政策或说明核对
def paragraph_11147 : Clause :=
  clause 11147 "@11147" "5163e5f4c7174416" [] (sources := [11040]) (needs := ["荣耀风险合规说明"]) (reason := "依所列政策或说明核对")

def agreement : Agreement where
  version := "alibaba-dingtalk-sdk-cn-f295ab4bebd6c725"
  operator := "钉钉应用接入方及所列组件运营者，按列明用途解释，不预设调用或非必要权限已获授"
  clauses := [
    paragraph_49, paragraph_151, paragraph_272, paragraph_280,
    paragraph_297, paragraph_319, paragraph_377, paragraph_453,
    paragraph_458, paragraph_471, paragraph_493, paragraph_613,
    paragraph_717, paragraph_727, paragraph_742, paragraph_766,
    paragraph_838, paragraph_894, paragraph_911, paragraph_926,
    paragraph_950, paragraph_986, paragraph_1056, paragraph_1061,
    paragraph_1078, paragraph_1100, paragraph_1174, paragraph_1230,
    paragraph_1238, paragraph_1257, paragraph_1279, paragraph_1349,
    paragraph_1392, paragraph_1404, paragraph_1426, paragraph_1481,
    paragraph_1716, paragraph_1895, paragraph_1905, paragraph_1925,
    paragraph_1949, paragraph_2007, paragraph_2058, paragraph_2064,
    paragraph_2081, paragraph_2120, paragraph_2342, paragraph_2386,
    paragraph_2392, paragraph_2409, paragraph_2430, paragraph_2530,
    paragraph_2574, paragraph_2583, paragraph_2600, paragraph_2624,
    paragraph_2742, paragraph_2786, paragraph_2794, paragraph_2813,
    paragraph_2828, paragraph_2893, paragraph_2939, paragraph_2945,
    paragraph_2973, paragraph_3002, paragraph_3124, paragraph_3279,
    paragraph_3284, paragraph_3312, paragraph_3325, paragraph_3486,
    paragraph_3597, paragraph_3631, paragraph_3659, paragraph_3694,
    paragraph_3807, paragraph_3955, paragraph_3960, paragraph_3977,
    paragraph_4038, paragraph_4161, paragraph_4286, paragraph_4299,
    paragraph_4318, paragraph_4356, paragraph_4415, paragraph_4518,
    paragraph_4528, paragraph_4547, paragraph_4575, paragraph_4676,
    paragraph_4731, paragraph_4736, paragraph_4753, paragraph_4777,
    paragraph_4828, paragraph_4955, paragraph_4965, paragraph_4993,
    paragraph_5030, paragraph_5134, paragraph_5282, paragraph_5298,
    paragraph_5317, paragraph_5335, paragraph_5384, paragraph_5433,
    paragraph_5451, paragraph_5470, paragraph_5488, paragraph_5524,
    paragraph_5619, paragraph_5638, paragraph_5657, paragraph_5684,
    paragraph_5754, paragraph_5869, paragraph_5882, paragraph_5902,
    paragraph_5938, paragraph_6015, paragraph_6170, paragraph_6178,
    paragraph_6195, paragraph_6223, paragraph_6295, paragraph_6352,
    paragraph_6360, paragraph_6377, paragraph_6399, paragraph_6513,
    paragraph_6564, paragraph_6570, paragraph_6585, paragraph_6605,
    paragraph_6629, paragraph_6750, paragraph_6769, paragraph_6784,
    paragraph_6818, paragraph_6884, paragraph_6937, paragraph_6967,
    paragraph_6982, paragraph_7012, paragraph_7078, paragraph_7144,
    paragraph_7152, paragraph_7169, paragraph_7193, paragraph_7272,
    paragraph_7356, paragraph_7372, paragraph_7390, paragraph_7414,
    paragraph_7461, paragraph_7616, paragraph_7632, paragraph_7646,
    paragraph_7670, paragraph_7762, paragraph_7917, paragraph_7937,
    paragraph_7951, paragraph_7977, paragraph_8036, paragraph_8153,
    paragraph_8166, paragraph_8184, paragraph_8205, paragraph_8271,
    paragraph_8426, paragraph_8439, paragraph_8457, paragraph_8481,
    paragraph_8543, paragraph_8698, paragraph_8714, paragraph_8732,
    paragraph_8757, paragraph_8998, paragraph_9115, paragraph_9133,
    paragraph_9147, paragraph_9163, paragraph_9225, paragraph_9344,
    paragraph_9357, paragraph_9372, paragraph_9402, paragraph_9518,
    paragraph_9633, paragraph_9650, paragraph_9665, paragraph_9685,
    paragraph_9790, paragraph_9907, paragraph_9916, paragraph_9931,
    paragraph_9962, paragraph_10029, paragraph_10095, paragraph_10109,
    paragraph_10124, paragraph_10153, paragraph_10185, paragraph_10265,
    paragraph_10286, paragraph_10301, paragraph_10332, paragraph_10404,
    paragraph_10470, paragraph_10494, paragraph_10509, paragraph_10538,
    paragraph_10570, paragraph_10650, paragraph_10669, paragraph_10684,
    paragraph_10719, paragraph_10751, paragraph_10834, paragraph_10854,
    paragraph_10869, paragraph_10896, paragraph_10974, paragraph_11040,
    paragraph_11063, paragraph_11078, paragraph_11115, paragraph_11147]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.SDK.Observed20261220Hf295ab4b
