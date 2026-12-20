import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc

open Lean4Terms.Agreements

-- 清单 · 说明共享和软件开发包收用
def paragraph_51 : Clause :=
  clause 51 "@51" "56e714d61b9bbec2" [] (reason := "说明共享和软件开发包收用")

-- 监测 · 保障稳定或实现功能时，平台可能接入第三方SDK
def paragraph_193 : Clause :=
  clause 193 "@193" "6e5114897e2c27cf" [
    express .provider .possibility .user [.«接入第三方SDK»] { required := [.«保障稳定或实现功能»] },
    express .provider .duty .user [.«审慎严格安全监测合作方获信息的SDK»]]

-- 调整 · 新服务需求或业务功能变更时，平台可能调整接入SDK
def paragraph_299 : Clause :=
  clause 299 "@299" "34254298008493eb" [
    express .provider .possibility .user [.«调整接入SDK»] { alternatives := [.«新服务需求», .«业务功能变更»] },
    express .provider .duty .user [.«及时公开说明接入最新情况»]]

-- 组件 · 魅族推送SDK
def paragraph_426 : Clause :=
  clause 426 "@426" "d4a331ca677a3a72" [] (reason := "魅族推送SDK")

-- 运营 · 珠海市魅族通讯设备
def paragraph_434 : Clause :=
  clause 434 "@434" "28964a6e32166797" [] (sources := [426]) (reason := "珠海市魅族通讯设备")

-- 功能 · 调用魅族推送SDK时，第三方对应的效果为推送消息至魅族手机
def paragraph_452 : Clause :=
  clause 452 "@452" "77340fe9b5d5f656" [
    express .external .effect .user [.«推送消息至魅族手机»]
      { required := [.«调用魅族推送SDK»] }] (sources := [426])

-- 收集 · 调用魅族推送SDK时，第三方对应的效果为收运营商类型和应用运行进程
def paragraph_469 : Clause :=
  clause 469 "@469" "150065e1f63ccd4c" [
    express .external .effect .user [.«收运营商类型和应用运行进程»]
      { required := [.«调用魅族推送SDK»] }] (sources := [426])

-- 政策 · 魅族推送SDK隐私入口
def paragraph_494 : Clause :=
  clause 494 "@494" "68b2856eeb90e70f" [] (sources := [426]) (needs := ["魅族推送SDK隐私政策"]) (reason := "魅族推送SDK隐私入口")

-- 组件 · 荣耀推送SDK
def paragraph_540 : Clause :=
  clause 540 "@540" "7a7129280c6bf1e1" [] (reason := "荣耀推送SDK")

-- 运营 · 深圳荣耀软件技术
def paragraph_548 : Clause :=
  clause 548 "@548" "94974d8e42da51df" [] (sources := [540]) (reason := "深圳荣耀软件技术")

-- 功能 · 调用荣耀推送SDK时，第三方对应的效果为推送至荣耀手机
def paragraph_565 : Clause :=
  clause 565 "@565" "55b0e6fe46a7319e" [
    express .external .effect .user [.«推送至荣耀手机»] { required := [.«调用荣耀推送SDK»] }] (sources := [540])

-- 收集 · 调用荣耀推送SDK时，第三方对应的效果为收AAID推送令牌应用ID及包名
def paragraph_582 : Clause :=
  clause 582 "@582" "c2361c57d5d288fd" [
    express .external .effect .user [.«收AAID推送令牌应用ID及包名»]
      { required := [.«调用荣耀推送SDK»] }] (sources := [540])

-- 政策 · 荣耀推送SDK隐私入口
def paragraph_624 : Clause :=
  clause 624 "@624" "9c242be21b875739" [] (sources := [540]) (needs := ["荣耀推送SDK隐私政策"]) (reason := "荣耀推送SDK隐私入口")

-- 组件 · 数典UT
def paragraph_700 : Clause :=
  clause 700 "@700" "b75d8002340cf8ff" [] (reason := "数典UT")

-- 运营 · 杭州数典科技
def paragraph_709 : Clause :=
  clause 709 "@709" "d0288af317a4713e" [] (sources := [700]) (reason := "杭州数典科技")

-- 功能 · 调用数典UT时，第三方对应的效果为统计分析
def paragraph_724 : Clause :=
  clause 724 "@724" "6d0cd8ae7db1394b" [
    express .external .effect .user [.«统计分析»] { required := [.«调用数典UT»] }] (sources := [700])

-- 收集 · 调用数典UT时，第三方对应的效果为收设备广告和安卓标识及IP应用运行进程和存储卡UT配置
def paragraph_732 : Clause :=
  clause 732 "@732" "9add76d90c1c031c" [
    express .external .effect .user [.«收设备广告和安卓标识及IP应用运行进程和存储卡UT配置»]
      { required := [.«调用数典UT»] }] (sources := [700])

-- 政策 · 数典UT隐私入口
def paragraph_810 : Clause :=
  clause 810 "@810" "96884a191e40339d" [] (sources := [700]) (needs := ["数典UT隐私政策"]) (reason := "数典UT隐私入口")

-- 组件 · 小米推送
def paragraph_935 : Clause :=
  clause 935 "@935" "06194b2053922910" [] (reason := "小米推送")

-- 运营 · 北京小米移动软件
def paragraph_940 : Clause :=
  clause 940 "@940" "1b88bf33a2618c20" [] (sources := [935]) (reason := "北京小米移动软件")

-- 功能 · 调用小米推送时，第三方对应的效果为推送至小米手机
def paragraph_957 : Clause :=
  clause 957 "@957" "e9851406095f3ca8" [
    express .external .effect .user [.«推送至小米手机»] { required := [.«调用小米推送»] }] (sources := [935])

-- 收集 · 调用小米推送时，第三方对应的效果为收当前无线网及SIM商设备安卓标识和应用列表
def paragraph_974 : Clause :=
  clause 974 "@974" "b62fce1d89097f3d" [
    express .external .effect .user [.«收当前无线网及SIM商设备安卓标识和应用列表»]
      { required := [.«调用小米推送»] }] (sources := [935])

-- 政策 · 小米推送隐私入口
def paragraph_1039 : Clause :=
  clause 1039 "@1039" "cc500a84bbfb6d2c" [] (sources := [935]) (needs := ["小米推送隐私政策"]) (reason := "小米推送隐私入口")

-- 组件 · 华为推送和性能加速库
def paragraph_1095 : Clause :=
  clause 1095 "@1095" "8ecf1140dece6777" [] (reason := "华为推送和性能加速库")

-- 运营 · 华为软件技术
def paragraph_1109 : Clause :=
  clause 1109 "@1109" "fc4bc68117503402" [] (sources := [1095]) (reason := "华为软件技术")

-- 功能 · 调用华为推送和性能加速库时，第三方对应的效果为推送至华为手机
def paragraph_1124 : Clause :=
  clause 1124 "@1124" "ec89ac7de693a1bb" [
    express .external .effect .user [.«推送至华为手机»]
      { required := [.«调用华为推送和性能加速库»] }] (sources := [1095])

-- 收集 · 调用华为推送和性能加速库时，第三方对应的效果为收应用及设备标识使用列表和安卓标识
def paragraph_1141 : Clause :=
  clause 1141 "@1141" "59bc29e826bf97dc" [
    express .external .effect .user [.«收应用及设备标识使用列表和安卓标识»]
      { required := [.«调用华为推送和性能加速库»] }] (sources := [1095])

-- 政策 · 华为推送和性能加速库隐私入口
def paragraph_1187 : Clause :=
  clause 1187 "@1187" "de75c6bb774335a4" [] (sources := [1095]) (needs := ["华为推送和性能加速库隐私政策"]) (reason := "华为推送和性能加速库隐私入口")

-- 组件 · OPPO推送
def paragraph_1304 : Clause :=
  clause 1304 "@1304" "9ed3f7762568bd94" [] (reason := "OPPO推送")

-- 运营 · 广东欢太科技
def paragraph_1321 : Clause :=
  clause 1321 "@1321" "1b4192101afb31ab" [] (sources := [1304]) (reason := "广东欢太科技")

-- 功能 · 调用OPPO推送时，第三方对应的效果为推送至OPPO手机
def paragraph_1336 : Clause :=
  clause 1336 "@1336" "fe61c54df4902cfc" [
    express .external .effect .user [.«推送至OPPO手机»]
      { required := [.«调用OPPO推送»] }] (sources := [1304])

-- 收集 · 调用OPPO推送时，第三方对应的效果为收设备及标识地区系统电量语言应用状态版本推送版本网络发送结果通知栏权限点击和锁屏状态
def paragraph_1355 : Clause :=
  clause 1355 "@1355" "ac9a039710238394" [
    express .external .effect .user [.«收设备及标识地区系统电量语言应用状态版本推送版本网络发送结果通知栏权限点击和锁屏状态»]
      { required := [.«调用OPPO推送»] }] (sources := [1304])

-- 政策 · OPPO推送隐私入口
def paragraph_1575 : Clause :=
  clause 1575 "@1575" "0c0637cf6516e4fc" [] (sources := [1304]) (needs := ["OPPO推送隐私政策"]) (reason := "OPPO推送隐私入口")

-- 组件 · vivo推送
def paragraph_1644 : Clause :=
  clause 1644 "@1644" "cb696fbbc7a6f41d" [] (reason := "vivo推送")

-- 运营 · 维沃移动通信
def paragraph_1654 : Clause :=
  clause 1654 "@1654" "647fb50e098575a2" [] (sources := [1644]) (reason := "维沃移动通信")

-- 功能 · 调用vivo推送时，第三方对应的效果为推送至vivo手机
def paragraph_1669 : Clause :=
  clause 1669 "@1669" "96074db5088c5de7" [
    express .external .effect .user [.«推送至vivo手机»]
      { required := [.«调用vivo推送»] }] (sources := [1644])

-- 收集 · 调用vivo推送时，第三方对应的效果为收存储信息及OAID和运行应用列表
def paragraph_1688 : Clause :=
  clause 1688 "@1688" "9b48cabcfce1295e" [
    express .external .effect .user [.«收存储信息及OAID和运行应用列表»]
      { required := [.«调用vivo推送»] }] (sources := [1644])

-- 政策 · vivo推送隐私入口
def paragraph_1717 : Clause :=
  clause 1717 "@1717" "2d1e6501bc4461d8" [] (sources := [1644]) (needs := ["vivo推送隐私政策"]) (reason := "vivo推送隐私入口")

-- 组件 · 微信OpenSDK
def paragraph_1773 : Clause :=
  clause 1773 "@1773" "21281a4a81aa51a6" [] (reason := "微信OpenSDK")

-- 运营 · 深圳市腾讯计算机系统
def paragraph_1783 : Clause :=
  clause 1783 "@1783" "c8e28a23bc85f5f6" [] (sources := [1773]) (reason := "深圳市腾讯计算机系统")

-- 功能 · 调用微信OpenSDK时，第三方对应的效果为微信小程序酷狗酷我及QQ音乐授权登录
def paragraph_1802 : Clause :=
  clause 1802 "@1802" "6d8baf4fedc38424" [
    express .external .effect .user [.«微信小程序酷狗酷我及QQ音乐授权登录»]
      { required := [.«调用微信OpenSDK»] }] (sources := [1773])

-- 收集 · 调用微信OpenSDK时，第三方对应的效果为收主动选的图片内容及微信头像昵称和支付订单标识
def paragraph_1828 : Clause :=
  clause 1828 "@1828" "8ffcc72f59a098cb" [
    express .external .effect .user [.«收主动选的图片内容及微信头像昵称和支付订单标识»]
      { required := [.«调用微信OpenSDK»] }] (sources := [1773])

-- 政策 · 微信OpenSDK隐私入口
def paragraph_1892 : Clause :=
  clause 1892 "@1892" "648240db6b281c04" [] (sources := [1773]) (needs := ["微信OpenSDK隐私政策"]) (reason := "微信OpenSDK隐私入口")

-- 组件 · 淘宝组件
def paragraph_1989 : Clause :=
  clause 1989 "@1989" "c351d114bbc18420" [] (reason := "淘宝组件")

-- 运营 · 浙江淘宝网络与淘宝中国软件
def paragraph_1992 : Clause :=
  clause 1992 "@1992" "28905d4f58c8f038" [] (sources := [1989]) (reason := "浙江淘宝网络与淘宝中国软件")

-- 功能 · 调用淘宝组件时，第三方对应的效果为消息推送崩溃上报三方授权登录
def paragraph_2020 : Clause :=
  clause 2020 "@2020" "953453c25c20c71f" [
    express .external .effect .user [.«消息推送崩溃上报三方授权登录»]
      { required := [.«调用淘宝组件»] }] (sources := [1989])

-- 收集 · 调用淘宝组件时，第三方对应的效果为收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等
def paragraph_2049 : Clause :=
  clause 2049 "@2049" "1056062b1eb5dcb5" [
    express .external .effect .user [.«收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等»]
      { required := [.«调用淘宝组件»] }] (sources := [1989])

-- 政策 · 淘宝隐私入口
def paragraph_2230 : Clause :=
  clause 2230 "@2230" "00a8bb4467e7b050" [] (sources := [1989]) (needs := ["淘宝隐私政策"]) (reason := "淘宝隐私入口")

-- 组件 · 淘宝登录模块
def paragraph_2385 : Clause :=
  clause 2385 "@2385" "ce6e696a396c0164" [] (reason := "淘宝登录模块")

-- 运营 · 浙江淘宝网络与淘宝中国软件
def paragraph_2395 : Clause :=
  clause 2395 "@2395" "28905d4f58c8f038" [] (sources := [2385]) (reason := "浙江淘宝网络与淘宝中国软件")

-- 功能 · 调用淘宝登录模块时，第三方对应的效果为淘宝账号登录及信息分享
def paragraph_2423 : Clause :=
  clause 2423 "@2423" "21bb6bf776f872a8" [
    express .external .effect .user [.«淘宝账号登录及信息分享»]
      { required := [.«调用淘宝登录模块»] }] (sources := [2385])

-- 收集 · 调用淘宝登录模块时，第三方对应的效果为收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等
def paragraph_2448 : Clause :=
  clause 2448 "@2448" "1056062b1eb5dcb5" [
    express .external .effect .user [.«收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等»]
      { required := [.«调用淘宝登录模块»] }] (sources := [2385])

-- 政策 · 淘宝隐私入口
def paragraph_2629 : Clause :=
  clause 2629 "@2629" "3706367237c0b8fc" [] (sources := [2385]) (needs := ["淘宝隐私政策"]) (reason := "淘宝隐私入口")

-- 组件 · 淘宝Agoo
def paragraph_2777 : Clause :=
  clause 2777 "@2777" "e51683f8d376b437" [] (reason := "淘宝Agoo")

-- 运营 · 浙江淘宝网络与淘宝中国软件
def paragraph_2789 : Clause :=
  clause 2789 "@2789" "28905d4f58c8f038" [] (sources := [2777]) (reason := "浙江淘宝网络与淘宝中国软件")

-- 功能 · 调用淘宝Agoo时，第三方对应的效果为开放平台推送
def paragraph_2817 : Clause :=
  clause 2817 "@2817" "0125257d48e9a9c2" [
    express .external .effect .user [.«开放平台推送»] { required := [.«调用淘宝Agoo»] }] (sources := [2777])

-- 收集 · 调用淘宝Agoo时，第三方对应的效果为收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等
def paragraph_2837 : Clause :=
  clause 2837 "@2837" "1056062b1eb5dcb5" [
    express .external .effect .user [.«收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等»]
      { required := [.«调用淘宝Agoo»] }] (sources := [2777])

-- 政策 · 淘宝隐私入口
def paragraph_3018 : Clause :=
  clause 3018 "@3018" "3706367237c0b8fc" [] (sources := [2777]) (needs := ["淘宝隐私政策"]) (reason := "淘宝隐私入口")

-- 组件 · Mtop
def paragraph_3166 : Clause :=
  clause 3166 "@3166" "6e91cb25a6be3a7f" [] (reason := "Mtop")

-- 运营 · 浙江淘宝网络与淘宝中国软件
def paragraph_3175 : Clause :=
  clause 3175 "@3175" "28905d4f58c8f038" [] (sources := [3166]) (reason := "浙江淘宝网络与淘宝中国软件")

-- 功能 · 调用Mtop时，第三方对应的效果为开放平台网络服务
def paragraph_3203 : Clause :=
  clause 3203 "@3203" "0af8d29009d7d375" [
    express .external .effect .user [.«开放平台网络服务»] { required := [.«调用Mtop»] }] (sources := [3166])

-- 收集 · 调用Mtop时，第三方对应的效果为收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等
def paragraph_3223 : Clause :=
  clause 3223 "@3223" "1056062b1eb5dcb5" [
    express .external .effect .user [.«收安卓及可变标识崩溃通知开关进程设备系统网络蓝牙传感器运营商广播通信等»]
      { required := [.«调用Mtop»] }] (sources := [3166])

-- 政策 · 淘宝隐私入口
def paragraph_3404 : Clause :=
  clause 3404 "@3404" "3706367237c0b8fc" [] (sources := [3166]) (needs := ["淘宝隐私政策"]) (reason := "淘宝隐私入口")

-- 组件 · 阿里巴巴组件
def paragraph_3552 : Clause :=
  clause 3552 "@3552" "fd1277f3b03d43d8" [] (reason := "阿里巴巴组件")

-- 运营 · 杭州阿里巴巴广告及阿里巴巴中国网络技术
def paragraph_3557 : Clause :=
  clause 3557 "@3557" "cbe2c35fb10b08a5" [] (sources := [3552]) (reason := "杭州阿里巴巴广告及阿里巴巴中国网络技术")

-- 功能 · 调用阿里巴巴组件时，第三方对应的效果为展示店铺等
def paragraph_3591 : Clause :=
  clause 3591 "@3591" "72d9a45ba6b9ba9c" [
    express .external .effect .user [.«展示店铺等»] { required := [.«调用阿里巴巴组件»] }] (sources := [3552])

-- 收集 · 调用阿里巴巴组件时，第三方对应的效果为收安卓标识位置应用列表
def paragraph_3604 : Clause :=
  clause 3604 "@3604" "d6c5f4cf9d2ed76c" [
    express .external .effect .user [.«收安卓标识位置应用列表»]
      { required := [.«调用阿里巴巴组件»] }] (sources := [3552])

-- 政策 · 阿里巴巴隐私入口
def paragraph_3639 : Clause :=
  clause 3639 "@3639" "6cabb2694e36dcf1" [] (sources := [3552]) (needs := ["阿里巴巴隐私政策"]) (reason := "阿里巴巴隐私入口")

-- 组件 · 阿里云号码认证安卓与苹果移动版
def paragraph_3744 : Clause :=
  clause 3744 "@3744" "0c5f04516422b4fd" [] (reason := "阿里云号码认证安卓与苹果移动版")

-- 公司 · 阿里巴巴云计算北京
def paragraph_3763 : Clause :=
  clause 3763 "@3763" "2172b7e51518dca6" [] (sources := [3744]) (reason := "阿里巴巴云计算北京")

-- 目的 · 调用阿里云号码认证时，第三方对应的效果为提供本机号码一键登录认证
def paragraph_3788 : Clause :=
  clause 3788 "@3788" "d0f9eafb3489973e" [
    express .external .effect .user [.«提供本机号码一键登录认证»]
      { required := [.«调用阿里云号码认证»] }] (sources := [3744])

-- 场景 · 阿里云号码认证一键登录或注册
def paragraph_3810 : Clause :=
  clause 3810 "@3810" "9d0255c3d8d726d0" [] (sources := [3744]) (reason := "阿里云号码认证一键登录或注册")

-- 方式 · 调用阿里云号码认证时，第三方对应的效果为软件包本机采集
def paragraph_3828 : Clause :=
  clause 3828 "@3828" "c9e348e575c1809f" [
    express .external .effect .user [.«软件包本机采集»] { required := [.«调用阿里云号码认证»] }] (sources := [3744])

-- 类型 · 调用阿里云号码认证时，第三方对应的效果为收网络类型环境IP厂商型号系统SIM状态
def paragraph_3842 : Clause :=
  clause 3842 "@3842" "e317e49c84775b18" [
    express .external .effect .user [.«收网络类型环境IP厂商型号系统SIM状态»]
      { required := [.«调用阿里云号码认证»] }] (sources := [3744])

-- 权限 · 调用阿里云号码认证时，第三方对应的效果为使用相机及写外部存储权限
def paragraph_3907 : Clause :=
  clause 3907 "@3907" "adb280aeb3eab5d4" [
    express .external .effect .user [.«使用相机及写外部存储权限»]
      { required := [.«调用阿里云号码认证»] }] (sources := [3744])

-- 入口 · 阿里云号码认证官网或政策
def paragraph_3926 : Clause :=
  clause 3926 "@3926" "e94664125362bc5b" [] (sources := [3744]) (needs := ["阿里云号码认证官网或隐私政策"]) (reason := "阿里云号码认证官网或政策")

-- 组件 · 中移号码认证安卓与苹果移动版，内嵌于阿里云认证
def paragraph_4085 : Clause :=
  clause 4085 "@4085" "aa8f27194e6ec161" [] (reason := "中移号码认证安卓与苹果移动版，内嵌于阿里云认证")

-- 公司 · 中移互联网
def paragraph_4114 : Clause :=
  clause 4114 "@4114" "35094e5740775525" [] (sources := [4085]) (reason := "中移互联网")

-- 目的 · 调用中移号码认证时，第三方对应的效果为提供移动认证登录查询分析风控
def paragraph_4133 : Clause :=
  clause 4133 "@4133" "e1039afac0c076c3" [
    express .external .effect .user [.«提供移动认证登录查询分析风控»]
      { required := [.«调用中移号码认证»] }] (sources := [4085])

-- 场景 · 中移号码认证一键登录或注册
def paragraph_4198 : Clause :=
  clause 4198 "@4198" "e64e42628c779ece" [] (sources := [4085]) (reason := "中移号码认证一键登录或注册")

-- 方式 · 调用中移号码认证时，第三方对应的效果为软件包本机采集
def paragraph_4222 : Clause :=
  clause 4222 "@4222" "c9e348e575c1809f" [
    express .external .effect .user [.«软件包本机采集»] { required := [.«调用中移号码认证»] }] (sources := [4085])

-- 类型 · 调用中移号码认证时，第三方对应的效果为收网络类型地址运营商号码SIM状态设备类型系统厂商OAID
def paragraph_4236 : Clause :=
  clause 4236 "@4236" "1e96845ded83c9af" [
    express .external .effect .user [.«收网络类型地址运营商号码SIM状态设备类型系统厂商OAID»]
      { required := [.«调用中移号码认证»] }] (sources := [4085])

-- 权限 · 调用中移号码认证时，第三方对应的效果为使用写外部存储权限
def paragraph_4305 : Clause :=
  clause 4305 "@4305" "13de16a0df25b090" [
    express .external .effect .user [.«使用写外部存储权限»]
      { required := [.«调用中移号码认证»] }] (sources := [4085])

-- 入口 · 中移号码认证官网或政策
def paragraph_4321 : Clause :=
  clause 4321 "@4321" "8f351d213c583f32" [] (sources := [4085]) (needs := ["中移号码认证官网或隐私政策"]) (reason := "中移号码认证官网或政策")

-- 组件 · 联通号码认证安卓与苹果移动版，内嵌于阿里云认证
def paragraph_4389 : Clause :=
  clause 4389 "@4389" "52efb616163a9f5b" [] (reason := "联通号码认证安卓与苹果移动版，内嵌于阿里云认证")

-- 公司 · 联通在线信息科技
def paragraph_4420 : Clause :=
  clause 4420 "@4420" "1723e00b6087e883" [] (sources := [4389]) (reason := "联通在线信息科技")

-- 目的 · 调用联通号码认证时，第三方对应的效果为提供联通认证登录风控
def paragraph_4442 : Clause :=
  clause 4442 "@4442" "e26d78b3afedb7db" [
    express .external .effect .user [.«提供联通认证登录风控»]
      { required := [.«调用联通号码认证»] }] (sources := [4389])

-- 场景 · 联通号码认证一键登录或注册
def paragraph_4503 : Clause :=
  clause 4503 "@4503" "94e19e72a6daf98c" [] (sources := [4389]) (reason := "联通号码认证一键登录或注册")

-- 方式 · 调用联通号码认证时，第三方对应的效果为软件包本机采集
def paragraph_4527 : Clause :=
  clause 4527 "@4527" "c9e348e575c1809f" [
    express .external .effect .user [.«软件包本机采集»] { required := [.«调用联通号码认证»] }] (sources := [4389])

-- 类型 · 调用联通号码认证时，第三方对应的效果为收网络类型地址运营商本机号设备类型系统厂商
def paragraph_4541 : Clause :=
  clause 4541 "@4541" "17bd73a1744bc832" [
    express .external .effect .user [.«收网络类型地址运营商本机号设备类型系统厂商»]
      { required := [.«调用联通号码认证»] }] (sources := [4389])

-- 权限 · 调用联通号码认证时，第三方对应的效果为未列使用敏感权限
def paragraph_4592 : Clause :=
  clause 4592 "@4592" "50c87608d7dc6267" [
    express .external .effect .user [.«未列使用敏感权限»] { required := [.«调用联通号码认证»] }] (sources := [4389])

-- 入口 · 联通号码认证官网或政策
def paragraph_4602 : Clause :=
  clause 4602 "@4602" "ccf9580b3771c6c0" [] (sources := [4389]) (needs := ["联通号码认证官网或隐私政策"]) (reason := "联通号码认证官网或政策")

-- 组件 · 天翼号码认证安卓与苹果移动版，内嵌于阿里云认证
def paragraph_4663 : Clause :=
  clause 4663 "@4663" "ef5c1c0e8f7c62ad" [] (reason := "天翼号码认证安卓与苹果移动版，内嵌于阿里云认证")

-- 公司 · 天翼数字生活科技
def paragraph_4689 : Clause :=
  clause 4689 "@4689" "69cd484c9dc6c6f8" [] (sources := [4663]) (reason := "天翼数字生活科技")

-- 目的 · 调用天翼号码认证时，第三方对应的效果为提供电信认证登录风控
def paragraph_4710 : Clause :=
  clause 4710 "@4710" "989e6cbcf0c04f8b" [
    express .external .effect .user [.«提供电信认证登录风控»]
      { required := [.«调用天翼号码认证»] }] (sources := [4663])

-- 场景 · 天翼号码认证一键登录或注册
def paragraph_4771 : Clause :=
  clause 4771 "@4771" "399c8126c6a2c2cd" [] (sources := [4663]) (reason := "天翼号码认证一键登录或注册")

-- 方式 · 调用天翼号码认证时，第三方对应的效果为软件包本机采集
def paragraph_4795 : Clause :=
  clause 4795 "@4795" "c9e348e575c1809f" [
    express .external .effect .user [.«软件包本机采集»] { required := [.«调用天翼号码认证»] }] (sources := [4663])

-- 类型 · 调用天翼号码认证时，第三方对应的效果为收注册及本机号网络类型状态地址运营商设备类型厂商系统版本国际移动用户标识运行进程应用任务列表安卓标识
def paragraph_4809 : Clause :=
  clause 4809 "@4809" "1bb42c6a35ade044" [
    express .external .effect .user [.«收注册及本机号网络类型状态地址运营商设备类型厂商系统版本国际移动用户标识运行进程应用任务列表安卓标识»]
      { required := [.«调用天翼号码认证»] }] (sources := [4663])

-- 权限 · 调用天翼号码认证时，第三方对应的效果为未列使用敏感权限
def paragraph_4926 : Clause :=
  clause 4926 "@4926" "50c87608d7dc6267" [
    express .external .effect .user [.«未列使用敏感权限»] { required := [.«调用天翼号码认证»] }] (sources := [4663])

-- 入口 · 天翼号码认证官网或政策
def paragraph_4936 : Clause :=
  clause 4936 "@4936" "bee266b714afae60" [] (sources := [4663]) (needs := ["天翼号码认证官网或隐私政策"]) (reason := "天翼号码认证官网或政策")

-- 组件 · 阿里安全百川无线保镖
def paragraph_5031 : Clause :=
  clause 5031 "@5031" "705db12630120779" [] (reason := "阿里安全百川无线保镖")

-- 运营 · 杭州橙盾信息科技
def paragraph_5050 : Clause :=
  clause 5050 "@5050" "c3c6ae1ed0063966" [] (sources := [5031]) (reason := "杭州橙盾信息科技")

-- 功能 · 调用阿里安全百川无线保镖时，第三方对应的效果为运行网络请求注册登录安全防护
def paragraph_5067 : Clause :=
  clause 5067 "@5067" "1938ac3bd3fe1865" [
    express .external .effect .user [.«运行网络请求注册登录安全防护»]
      { required := [.«调用阿里安全百川无线保镖»] }] (sources := [5031])

-- 收集 · 调用阿里安全百川无线保镖时，第三方对应的效果为收标识系统传感器剪贴板位置无线网运营商麦克风摄像权限进程应用列表序列号等
def paragraph_5097 : Clause :=
  clause 5097 "@5097" "4dd3aad597a0a457" [
    express .external .effect .user [.«收标识系统传感器剪贴板位置无线网运营商麦克风摄像权限进程应用列表序列号等»]
      { required := [.«调用阿里安全百川无线保镖»] }] (sources := [5031])

-- 政策 · 阿里安全百川无线保镖隐私入口
def paragraph_5257 : Clause :=
  clause 5257 "@5257" "a09c555d35f89f52" [] (sources := [5031]) (needs := ["阿里安全百川无线保镖隐私政策"]) (reason := "阿里安全百川无线保镖隐私入口")

-- 组件 · 高德地图定位导航及轻量地图组件
def paragraph_5382 : Clause :=
  clause 5382 "@5382" "19b7d567603aeb35" [] (reason := "高德地图定位导航及轻量地图组件")

-- 运营 · 北京高德图强科技
def paragraph_5409 : Clause :=
  clause 5409 "@5409" "b01fd56eb540c474" [] (sources := [5382]) (reason := "北京高德图强科技")

-- 功能 · 调用高德地图定位导航及轻量地图组件时，第三方对应的效果为定位导航规划实时导航打车
def paragraph_5426 : Clause :=
  clause 5426 "@5426" "bb413eb850da23f4" [
    express .external .effect .user [.«定位导航规划实时导航打车»]
      { required := [.«调用高德地图定位导航及轻量地图组件»] }] (sources := [5382])

-- 收集 · 调用高德地图定位导航及轻量地图组件时，第三方对应的效果为收网络定位信号蓝牙和传感器等设备信息作定位
def paragraph_5454 : Clause :=
  clause 5454 "@5454" "a88603d0a8005730" [
    express .external .effect .user [.«收网络定位信号蓝牙和传感器等设备信息作定位»]
      { required := [.«调用高德地图定位导航及轻量地图组件»] }] (sources := [5382])

-- 政策 · 高德地图隐私入口
def paragraph_5587 : Clause :=
  clause 5587 "@5587" "53808b143fb7faa5" [] (sources := [5382]) (needs := ["高德地图隐私政策"]) (reason := "高德地图隐私入口")

-- 支付 · 应用支付客户端
def paragraph_5632 : Clause :=
  clause 5632 "@5632" "379633e52df8036d" [] (reason := "应用支付客户端")

-- 风控 · 支付宝杭州信息技术，区分支付数据和安全模块地址用途
def paragraph_5644 : Clause :=
  clause 5644 "@5644" "652fbce13730cf38" [
    express .external .effect .user [.«收语音音频指令文本设备账号标识及原始音频运动接近传感数据»] { required := [.«使用支付»] },
    express .external .effect .user [.«读网络接口地址生成指纹识异常防支付风险»] { required := [.«调用支付安全模块»] },
    express .external .ban .user [.«用地址定位推广告或画像», .«读取网络通信内容»] { required := [.«调用支付安全模块»] },
    express .external .duty .user [.«限支付安全最小必要»] { required := [.«调用支付安全模块»] }] (sources := [5632])

-- 政策 · 支付客户端隐私入口
def paragraph_5960 : Clause :=
  clause 5960 "@5960" "b7ebebac4f399a58" [] (sources := [5632]) (needs := ["支付宝支付客户端SDK隐私政策"]) (reason := "支付客户端隐私入口")

-- 声纹 · 支付宝声纹入口
def paragraph_6138 : Clause :=
  clause 6138 "@6138" "6eaf04ed5e822ce7" [] (sources := [5632]) (needs := ["支付宝声纹服务协议"]) (reason := "支付宝声纹入口")

-- 设备 · 智能设备入口
def paragraph_6233 : Clause :=
  clause 6233 "@6233" "d0babce7a4761b7b" [] (sources := [5632]) (needs := ["智能设备服务协议"]) (reason := "智能设备入口")

-- 组件 · QQ音乐统一组件
def paragraph_6332 : Clause :=
  clause 6332 "@6332" "d43482b6423833fc" [] (reason := "QQ音乐统一组件")

-- 运营 · 深圳市腾讯计算机系统
def paragraph_6342 : Clause :=
  clause 6342 "@6342" "c8e28a23bc85f5f6" [] (sources := [6332]) (reason := "深圳市腾讯计算机系统")

-- 功能 · 调用QQ音乐统一组件时，第三方对应的效果为播放QQ音乐
def paragraph_6361 : Clause :=
  clause 6361 "@6361" "796a13af410ae03a" [
    express .external .effect .user [.«播放QQ音乐»] { required := [.«调用QQ音乐统一组件»] }] (sources := [6332])

-- 收集 · 调用QQ音乐统一组件时，第三方对应的效果为收安卓标识手机品牌机型系统版本网络状态IP麦克风语音
def paragraph_6375 : Clause :=
  clause 6375 "@6375" "fa49d5517f834a2f" [
    express .external .effect .user [.«收安卓标识手机品牌机型系统版本网络状态IP麦克风语音»]
      { required := [.«调用QQ音乐统一组件»] }] (sources := [6332])

-- 政策 · QQ音乐统一组件隐私入口
def paragraph_6439 : Clause :=
  clause 6439 "@6439" "fa64093c69b72385" [] (sources := [6332]) (needs := ["QQ音乐统一组件隐私政策"]) (reason := "QQ音乐统一组件隐私入口")

-- 组件 · UC网页内核与崩溃组件
def paragraph_6525 : Clause :=
  clause 6525 "@6525" "0bfd185062f2ad8d" [] (reason := "UC网页内核与崩溃组件")

-- 运营 · 广州市动景计算机科技
def paragraph_6548 : Clause :=
  clause 6548 "@6548" "8b01b1c32559aa8f" [
    express .external .effect .user [.«客户端配置网页查看及闪退监测»]
      { required := [.«调用UC内核和崩溃组件»] }] (sources := [6525])

-- 收集 · 调用UC内核和崩溃组件时，第三方对应的效果为收安卓定位运行应用列表进程外部存储权限应用名版本IP及网络状态
def paragraph_6606 : Clause :=
  clause 6606 "@6606" "8b0e06c5379d8ae8" [
    express .external .effect .user [.«收安卓定位运行应用列表进程外部存储权限应用名版本IP及网络状态»]
      { required := [.«调用UC内核和崩溃组件»] }] (sources := [6525])

-- 政策 · 隐私入口
def paragraph_6695 : Clause :=
  clause 6695 "@6695" "98c1c432eba78b09" [] (sources := [6525]) (needs := ["UC相关组件隐私政策"]) (reason := "隐私入口")

-- 组件 · 抖音开放平台组件
def paragraph_6749 : Clause :=
  clause 6749 "@6749" "0f66a577f523d544" [] (reason := "抖音开放平台组件")

-- 运营 · 北京抖音科技
def paragraph_6759 : Clause :=
  clause 6759 "@6759" "12f3d2a15562f011" [] (sources := [6749]) (reason := "北京抖音科技")

-- 功能 · 调用抖音开放平台组件时，第三方对应的效果为经集成的第三方应用提供开放平台功能
def paragraph_6774 : Clause :=
  clause 6774 "@6774" "376aff7823bcd6d6" [
    express .external .effect .user [.«经集成的第三方应用提供开放平台功能»]
      { required := [.«调用抖音开放平台组件»] }] (sources := [6749])

-- 收集 · 调用抖音开放平台组件时，第三方对应的效果为收头像昵称手机号位置地区无线网络运营商移动码IP设备品牌型号系统屏幕标识CPU序列号加速度应用版本渠道包名麦克风权限等
def paragraph_6872 : Clause :=
  clause 6872 "@6872" "6bf0dba1048226ae" [
    express .external .effect .user [.«收头像昵称手机号位置地区无线网络运营商移动码IP设备品牌型号系统屏幕标识CPU序列号加速度应用版本渠道包名麦克风权限等»]
      { required := [.«调用抖音开放平台组件»] }] (sources := [6749])

-- 政策 · 抖音开放平台组件隐私入口
def paragraph_7032 : Clause :=
  clause 7032 "@7032" "4ca43f532d5c578c" [] (sources := [6749]) (needs := ["抖音开放平台组件隐私政策"]) (reason := "抖音开放平台组件隐私入口")

-- 内容 · 需绑定账号的平台型内容商
def paragraph_7175 : Clause :=
  clause 7175 "@7175" "14d887dd01686ce6" [] (reason := "需绑定账号的平台型内容商")

-- 网易 · 杭州乐读科技
def paragraph_7210 : Clause :=
  clause 7210 "@7210" "1dc2e029735669f3" [] (sources := [7175]) (reason := "杭州乐读科技")

-- 飞猪 · 阿斯兰航空服务上海
def paragraph_7227 : Clause :=
  clause 7227 "@7227" "375e4d1441fe717a" [] (sources := [7175]) (reason := "阿斯兰航空服务上海")

-- 商旅 · 浙江阿里商旅旅行社
def paragraph_7246 : Clause :=
  clause 7246 "@7246" "49e1e3fbc74df023" [] (sources := [7175]) (reason := "浙江阿里商旅旅行社")

-- 活力 · 深圳市活力天汇科技
def paragraph_7265 : Clause :=
  clause 7265 "@7265" "595cfac3001542c4" [] (sources := [7175]) (reason := "深圳市活力天汇科技")

-- 接口 · 内容平台绑定登录或收听消费平台内容时，平台对应的效果为后台传账号基本资料出行订单订购收藏播放历史权益等用于绑定互通及内容编辑推荐个性化
def paragraph_7286 : Clause :=
  clause 7286 "@7286" "de4734d025a2e526" [
    express .provider .effect .user [.«后台传账号基本资料出行订单订购收藏播放历史权益等用于绑定互通及内容编辑推荐个性化»]
      { alternatives := [.«内容平台绑定登录», .«收听消费平台内容»] }] (sources := [7175])

-- 天气 · 天气服务方
def paragraph_7466 : Clause :=
  clause 7466 "@7466" "105ed497865bfa92" [] (reason := "天气服务方")

-- 主体 · 北京墨迹风云科技
def paragraph_7480 : Clause :=
  clause 7480 "@7480" "f9f2e49497f85f5e" [] (sources := [7466]) (reason := "北京墨迹风云科技")

-- 场景 · 展示天气
def paragraph_7501 : Clause :=
  clause 7501 "@7501" "385cd9faa2c88e46" [] (sources := [7466]) (reason := "展示天气")

-- 目的 · 展示天气时，平台对应的效果为获取天气数据
def paragraph_7515 : Clause :=
  clause 7515 "@7515" "f32dbea1f3be71fc" [
    express .provider .effect .user [.«获取天气数据»] { required := [.«展示天气»] }] (sources := [7466])

-- 信息 · 展示天气时，平台对应的效果为共享位置信息
def paragraph_7527 : Clause :=
  clause 7527 "@7527" "ed6c10331f16f7f3" [
    express .provider .effect .user [.«共享位置信息»] { required := [.«展示天气»] }] (sources := [7466])

-- 方式 · 展示天气时，平台对应的效果为服务端接口传输
def paragraph_7539 : Clause :=
  clause 7539 "@7539" "94731b413704ce52" [
    express .provider .effect .user [.«服务端接口传输»] { required := [.«展示天气»] }] (sources := [7466])

-- 政策 · 墨迹隐私入口
def paragraph_7553 : Clause :=
  clause 7553 "@7553" "341307a657fff30d" [] (sources := [7466]) (needs := ["墨迹隐私政策"]) (reason := "墨迹隐私入口")

-- 录音 · 录音与翻译服务方
def paragraph_7617 : Clause :=
  clause 7617 "@7617" "d76fa70aae59de80" [] (reason := "录音与翻译服务方")

-- 主体 · 阿里云计算有限公司
def paragraph_7634 : Clause :=
  clause 7634 "@7634" "4e2b7c3b7c92866c" [] (sources := [7617]) (reason := "阿里云计算有限公司")

-- 共享 · 录音转写总结或对话翻译时，平台对应的效果为向阿里云传去标识语音及用户对话内容
def paragraph_7650 : Clause :=
  clause 7650 "@7650" "901b18ad641c1b6f" [
    express .provider .effect .user [.«向阿里云传去标识语音及用户对话内容»]
      { alternatives := [.«录音转写总结», .«对话翻译»] }] (sources := [7617])

-- 目的 · 录音转写总结或对话翻译时，第三方对应的效果为获取录音文件及用户对话内容
def paragraph_7672 : Clause :=
  clause 7672 "@7672" "dc0dfc140a0e9775" [
    express .external .effect .user [.«获取录音文件及用户对话内容»]
      { alternatives := [.«录音转写总结», .«对话翻译»] }] (sources := [7617])

-- 场景 · 录音转文字总结及对话翻译
def paragraph_7691 : Clause :=
  clause 7691 "@7691" "fe4ea806c20bfae4" [] (sources := [7617]) (reason := "录音转文字总结及对话翻译")

-- 方式 · 录音转写总结或对话翻译时，平台对应的效果为服务端接口传输
def paragraph_7720 : Clause :=
  clause 7720 "@7720" "94731b413704ce52" [
    express .provider .effect .user [.«服务端接口传输»]
      { alternatives := [.«录音转写总结», .«对话翻译»] }] (sources := [7617])

-- 政策 · 通义听悟隐私入口
def paragraph_7734 : Clause :=
  clause 7734 "@7734" "a66580b9cfbdd55e" [] (sources := [7617]) (needs := ["通义听悟隐私政策"]) (reason := "通义听悟隐私入口")

-- 组件 · 高德地图定位导航及轻量地图组件
def paragraph_7893 : Clause :=
  clause 7893 "@7893" "19b7d567603aeb35" [] (reason := "高德地图定位导航及轻量地图组件")

-- 运营 · 北京高德图强科技
def paragraph_7920 : Clause :=
  clause 7920 "@7920" "b01fd56eb540c474" [] (sources := [7893]) (reason := "北京高德图强科技")

-- 功能 · 调用高德地图定位导航及轻量地图组件时，第三方对应的效果为定位导航规划实时导航打车
def paragraph_7937 : Clause :=
  clause 7937 "@7937" "bb413eb850da23f4" [
    express .external .effect .user [.«定位导航规划实时导航打车»]
      { required := [.«调用高德地图定位导航及轻量地图组件»] }] (sources := [7893])

-- 收集 · 调用高德地图定位导航及轻量地图组件时，第三方对应的效果为收网络定位信号蓝牙和传感器等设备信息作定位
def paragraph_7965 : Clause :=
  clause 7965 "@7965" "a88603d0a8005730" [
    express .external .effect .user [.«收网络定位信号蓝牙和传感器等设备信息作定位»]
      { required := [.«调用高德地图定位导航及轻量地图组件»] }] (sources := [7893])

-- 政策 · 高德地图隐私入口
def paragraph_8098 : Clause :=
  clause 8098 "@8098" "111d586701639155" [] (sources := [7893]) (needs := ["高德地图隐私政策"]) (reason := "高德地图隐私入口")

-- 支付 · 清单再次列应用支付客户端组件
def paragraph_8142 : Clause :=
  clause 8142 "@8142" "379633e52df8036d" [] (reason := "清单再次列应用支付客户端组件")

-- 主体 · 支付宝杭州信息技术
def paragraph_8154 : Clause :=
  clause 8154 "@8154" "e23f9cde3d4da77f" [] (sources := [8142]) (reason := "支付宝杭州信息技术")

-- 活体 · 另列活体、使用信息、网络粗略位置和主动输入，不能笼统归于地址定位
def paragraph_8174 : Clause :=
  clause 8174 "@8174" "6c31fdf4e02f5cec" [
    express .external .effect .user [.«活体检测保障交易安全», .«涉及应用或设备使用网络粗略位置及主动输入», .«收语音音频指令文本设备账号标识及原始音频运动接近传感数据»]
      { required := [.«使用支付»] },
    express .external .effect .user [.«读网络接口地址生成指纹识异常防支付风险»] { required := [.«调用支付安全模块»] },
    express .external .ban .user [.«用地址定位推广告或画像», .«读取网络通信内容»] { required := [.«调用支付安全模块»] },
    express .external .duty .user [.«限支付安全最小必要»] { required := [.«调用支付安全模块»] }] (sources := [8142])

-- 政策 · 支付客户端隐私入口
def paragraph_8508 : Clause :=
  clause 8508 "@8508" "b7ebebac4f399a58" [] (sources := [8142]) (needs := ["支付宝支付客户端SDK隐私政策"]) (reason := "支付客户端隐私入口")

-- 声纹 · 支付宝声纹入口
def paragraph_8686 : Clause :=
  clause 8686 "@8686" "6eaf04ed5e822ce7" [] (sources := [8142]) (needs := ["支付宝声纹服务协议"]) (reason := "支付宝声纹入口")

-- 设备 · 智能设备入口
def paragraph_8781 : Clause :=
  clause 8781 "@8781" "d0babce7a4761b7b" [] (sources := [8142]) (needs := ["智能设备服务协议"]) (reason := "智能设备入口")

def agreement : Agreement where
  version := "alibaba-qwenwear-sharing-cn-3bd1f2dc939acf14"
  operator := "上海智信普惠科技有限公司与关联公司（穿戴隐私政策所引）"
  clauses := [
    paragraph_51, paragraph_193, paragraph_299, paragraph_426,
    paragraph_434, paragraph_452, paragraph_469, paragraph_494,
    paragraph_540, paragraph_548, paragraph_565, paragraph_582,
    paragraph_624, paragraph_700, paragraph_709, paragraph_724,
    paragraph_732, paragraph_810, paragraph_935, paragraph_940,
    paragraph_957, paragraph_974, paragraph_1039, paragraph_1095,
    paragraph_1109, paragraph_1124, paragraph_1141, paragraph_1187,
    paragraph_1304, paragraph_1321, paragraph_1336, paragraph_1355,
    paragraph_1575, paragraph_1644, paragraph_1654, paragraph_1669,
    paragraph_1688, paragraph_1717, paragraph_1773, paragraph_1783,
    paragraph_1802, paragraph_1828, paragraph_1892, paragraph_1989,
    paragraph_1992, paragraph_2020, paragraph_2049, paragraph_2230,
    paragraph_2385, paragraph_2395, paragraph_2423, paragraph_2448,
    paragraph_2629, paragraph_2777, paragraph_2789, paragraph_2817,
    paragraph_2837, paragraph_3018, paragraph_3166, paragraph_3175,
    paragraph_3203, paragraph_3223, paragraph_3404, paragraph_3552,
    paragraph_3557, paragraph_3591, paragraph_3604, paragraph_3639,
    paragraph_3744, paragraph_3763, paragraph_3788, paragraph_3810,
    paragraph_3828, paragraph_3842, paragraph_3907, paragraph_3926,
    paragraph_4085, paragraph_4114, paragraph_4133, paragraph_4198,
    paragraph_4222, paragraph_4236, paragraph_4305, paragraph_4321,
    paragraph_4389, paragraph_4420, paragraph_4442, paragraph_4503,
    paragraph_4527, paragraph_4541, paragraph_4592, paragraph_4602,
    paragraph_4663, paragraph_4689, paragraph_4710, paragraph_4771,
    paragraph_4795, paragraph_4809, paragraph_4926, paragraph_4936,
    paragraph_5031, paragraph_5050, paragraph_5067, paragraph_5097,
    paragraph_5257, paragraph_5382, paragraph_5409, paragraph_5426,
    paragraph_5454, paragraph_5587, paragraph_5632, paragraph_5644,
    paragraph_5960, paragraph_6138, paragraph_6233, paragraph_6332,
    paragraph_6342, paragraph_6361, paragraph_6375, paragraph_6439,
    paragraph_6525, paragraph_6548, paragraph_6606, paragraph_6695,
    paragraph_6749, paragraph_6759, paragraph_6774, paragraph_6872,
    paragraph_7032, paragraph_7175, paragraph_7210, paragraph_7227,
    paragraph_7246, paragraph_7265, paragraph_7286, paragraph_7466,
    paragraph_7480, paragraph_7501, paragraph_7515, paragraph_7527,
    paragraph_7539, paragraph_7553, paragraph_7617, paragraph_7634,
    paragraph_7650, paragraph_7672, paragraph_7691, paragraph_7720,
    paragraph_7734, paragraph_7893, paragraph_7920, paragraph_7937,
    paragraph_7965, paragraph_8098, paragraph_8142, paragraph_8154,
    paragraph_8174, paragraph_8508, paragraph_8686, paragraph_8781]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc
