import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.VideoPrivacy.Updated20260805H410f6402

open Lean4Terms.Agreements

-- 保护 · 使用视频服务时，平台应依法参照行业最佳实践充分保护所收集个人信息
def paragraph_51 : Clause :=
  clause 51 "@51" "35ce6e057b05bef1" [
    express .provider .duty .user [.«依法参照行业最佳实践充分保护所收集个人信息»] { required := [.«使用视频服务»] }]

-- 适用 · 双方对应的效果为适用平台访问及视频服务网站接口组件代码等各产品
def paragraph_244 : Clause :=
  clause 244 "@244" "1a276d9463419ed1" [
    express .parties .effect .provider [.«适用平台访问及视频服务网站接口组件代码等各产品»]]

-- 叠加 · 另有单独政策时，双方对应的效果为与专项政策共同构成完整政策
def paragraph_345 : Clause :=
  clause 345 "@345" "3b25ef4e494f5d78" [
    express .parties .effect .provider [.«与专项政策共同构成完整政策»] { required := [.«另有单独政策»] },
    express .user .duty .external [.«同受第三方条款政策约束»]
      { required := [.«允许与第三方共享»] }]
    (needs := ["各项服务专项政策", "第三方服务条款及政策"])

-- 阅读 · 用户应使用前阅读特别是加粗下划线并确认理解同意
def paragraph_462 : Clause :=
  clause 462 "@462" "e2c0b32ba3dc44bd" [
    express .user .duty .provider [.«使用前阅读特别是加粗下划线并确认理解同意»],
    express .user .duty .provider [.«停用视频服务»] { required := [.«不同意»] }]

-- 目录 · 介绍八部分
def paragraph_565 : Clause :=
  clause 565 "@565" "83307b34cd41e2fc" [] (reason := "介绍八部分")

-- 目的 · 平台应限本政策业务功能需要及目的收用客户和最终用户信息
def paragraph_769 : Clause :=
  clause 769 "@769" "9a12580cadfb9874" [
    express .provider .duty .user [.«限本政策业务功能需要及目的收用客户和最终用户信息»],
    express .provider .effect .user [.«通常取得同意后收用»]]

-- 提交 · 开通阿里云账号或使用视频服务时，平台对应的效果为收客户提交接入的电话邮件企业产品渠道及应用名等
def paragraph_881 : Clause :=
  clause 881 "@881" "2ae0087446ab09c2" [
    express .provider .effect .user [.«收客户提交接入的电话邮件企业产品渠道及应用名等»]
      { alternatives := [.«开通阿里云账号», .«使用视频服务»] }]

-- 企业 · 企业认证时，平台可能要求营业执照信用代码名称期限地区地址及支付宝等
def paragraph_953 : Clause :=
  clause 953 "@953" "c21dba670d319c1b" [
    express .provider .possibility .organization [.«要求营业执照信用代码名称期限地区地址及支付宝等»]
      { required := [.«企业认证»] }]

-- 用途 · 以下为所提交信息的服务用途
def paragraph_1025 : Clause :=
  clause 1025 "@1025" "302721539b991d12" [] (reason := "以下为所提交信息的服务用途")

-- 运维 · 平台对应的效果为用所提供信息提供维护改进服务
def paragraph_1070 : Clause :=
  clause 1070 "1(1)" "c244c44fb921e916" [
    express .provider .effect .user [.«用所提供信息提供维护改进服务»]] (sources := [1025])

-- 保护 · 平台可能为权益保护防范发现调查欺诈侵权违法违规等
def paragraph_1098 : Clause :=
  clause 1098 "1(2)" "ae297687c7a51ed2" [
    express .provider .possibility .user [.«为权益保护防范发现调查欺诈侵权违法违规等»]] (sources := [1025])

-- 联系 · 平台对应的效果为联系解决问题
def paragraph_1189 : Clause :=
  clause 1189 "1(3)" "2778333a76885233" [
    express .provider .effect .user [.«联系解决问题»]] (sources := [1025])

-- 其他 · 用户许可时，平台对应的效果为其他用途
def paragraph_1201 : Clause :=
  clause 1201 "1(4)" "5c253add8f0378f0" [
    express .provider .effect .user [.«其他用途»] { required := [.«用户许可»] }] (sources := [1025])

-- 字段 · 表题，列视频服务收集的个人信息字段
def paragraph_1237 : Clause :=
  clause 1237 "@1237" "858eb59cddc877dd" [] (reason := "表题，列视频服务收集的个人信息字段")

-- 项名 · 表字段列
def paragraph_1244 : Clause :=
  clause 1244 "@1244" "bce2ccd8af9be5cb" [] (reason := "表字段列")

-- 场景 · 描述使用目的
def paragraph_1250 : Clause :=
  clause 1250 "@1250" "100587977125c8c3" [] (reason := "描述使用目的")

-- 产品 · 标识具体涉及组件
def paragraph_1254 : Clause :=
  clause 1254 "@1254" "e771cbdcf1b67efe" [] (reason := "标识具体涉及组件")

-- 类型 · 组件类别
def paragraph_1260 : Clause :=
  clause 1260 "@1260" "b9a697d0025e2d0e" [] (reason := "组件类别")

-- 标识 · 标识符为UUID
def paragraph_1271 : Clause :=
  clause 1271 "@1271" "2a898bc98aaf6c96" [] (reason := "标识符为UUID")

-- 性能 · 平台对应的效果为计算终端应用唯一标识调优排障兼容
def paragraph_1275 : Clause :=
  clause 1275 "@1275" "f2d0fdf3bcd5324b" [
    express .provider .effect .user [.«计算终端应用唯一标识调优排障兼容»]] (sources := [1271])

-- 产品 · 平台对应的效果为含推流与实时音视频的UUID处理
def paragraph_1308 : Clause :=
  clause 1308 "@1308" "e7847a2f2270e7fa" [
    express .provider .effect .user [.«含推流与实时音视频的UUID处理»]] (sources := [1275])

-- 类型 · 框架类组件
def paragraph_1325 : Clause :=
  clause 1325 "@1325" "82f9ef53dc61c893" [] (reason := "框架类组件")

-- 产品 · 平台对应的效果为含播放器上传超低延时直播的UUID处理
def paragraph_1328 : Clause :=
  clause 1328 "@1328" "0831876186d05e7e" [
    express .provider .effect .user [.«含播放器上传超低延时直播的UUID处理»]] (sources := [1275])

-- 型号 · 设备型号
def paragraph_1353 : Clause :=
  clause 1353 "@1353" "13e641a3ea2095df" [] (reason := "设备型号")

-- 排障 · 平台对应的效果为使用设备型号调优排障兼容
def paragraph_1357 : Clause :=
  clause 1357 "@1357" "5f8eee1df6aa3a8f" [
    express .provider .effect .user [.«使用设备型号调优排障兼容»]] (sources := [1353])

-- 产品 · 平台对应的效果为推流与实时音视频涉及设备型号
def paragraph_1370 : Clause :=
  clause 1370 "@1370" "e7847a2f2270e7fa" [
    express .provider .effect .user [.«推流与实时音视频涉及设备型号»]] (sources := [1357])

-- 产品 · 平台对应的效果为播放器上传超低延时直播涉及设备型号
def paragraph_1387 : Clause :=
  clause 1387 "@1387" "0831876186d05e7e" [
    express .provider .effect .user [.«播放器上传超低延时直播涉及设备型号»]] (sources := [1357])

-- 地址 · 网络地址字段
def paragraph_1412 : Clause :=
  clause 1412 "@1412" "ffcb08523b947a2f" [] (reason := "网络地址字段")

-- 调用 · 平台对应的效果为用网络地址调服务端接口及调优排障兼容
def paragraph_1416 : Clause :=
  clause 1416 "@1416" "8e7c6724c20edb6c" [
    express .provider .effect .user [.«用网络地址调服务端接口及调优排障兼容»]] (sources := [1412])

-- 产品 · 平台对应的效果为推流与实时音视频涉及IP
def paragraph_1446 : Clause :=
  clause 1446 "@1446" "e7847a2f2270e7fa" [
    express .provider .effect .user [.«推流与实时音视频涉及IP»]] (sources := [1416])

-- 节点 · 平台对应的效果为播放器还含中间节点IP、上传超低延时直播涉及IP
def paragraph_1463 : Clause :=
  clause 1463 "@1463" "9d464064d4523f01" [
    express .provider .effect .user [.«播放器还含中间节点IP», .«上传超低延时直播涉及IP»]] (sources := [1416])

-- 状态 · 无线网络状态
def paragraph_1507 : Clause :=
  clause 1507 "@1507" "59f0401f1779316c" [] (reason := "无线网络状态")

-- 连通 · 平台对应的效果为判断无线网络连通性
def paragraph_1513 : Clause :=
  clause 1513 "@1513" "6dd3095c03964571" [
    express .provider .effect .user [.«判断无线网络连通性»]] (sources := [1507])

-- 产品 · 平台对应的效果为推流及实时音视频涉及无线网络状态
def paragraph_1525 : Clause :=
  clause 1525 "@1525" "966654a88d1241cc" [
    express .provider .effect .user [.«推流及实时音视频涉及无线网络状态»]] (sources := [1513])

-- 运营 · 运营商
def paragraph_1541 : Clause :=
  clause 1541 "@1541" "cce08a5b61141507" [] (reason := "运营商")

-- 链路 · 平台对应的效果为选择优化网络链路
def paragraph_1546 : Clause :=
  clause 1546 "@1546" "21971bbe154cdd08" [
    express .provider .effect .user [.«选择优化网络链路»]] (sources := [1541])

-- 产品 · 平台对应的效果为推流和实时音视频涉及运营商信息
def paragraph_1560 : Clause :=
  clause 1560 "@1560" "966654a88d1241cc" [
    express .provider .effect .user [.«推流和实时音视频涉及运营商信息»]] (sources := [1546])

-- 屏幕 · 屏幕分辨率
def paragraph_1577 : Clause :=
  clause 1577 "@1577" "c18976d47ab2d449" [] (reason := "屏幕分辨率")

-- 场景 · 截图等必要场景时，平台对应的效果为获取屏幕分辨率
def paragraph_1583 : Clause :=
  clause 1583 "@1583" "77085035cbb55ab5" [
    express .provider .effect .user [.«获取屏幕分辨率»] { required := [.«截图等必要场景»] }] (sources := [1577])

-- 产品 · 平台对应的效果为播放器涉及屏幕分辨率
def paragraph_1600 : Clause :=
  clause 1600 "@1600" "4fd04ecc0482239f" [
    express .provider .effect .user [.«播放器涉及屏幕分辨率»]] (sources := [1583])

-- 旧版 · 首个组件仅称SDK，未补入具体产品
def paragraph_1610 : Clause :=
  clause 1610 "@1610" "96d22a14ad32afcd" [
    express .provider .effect .user [.«仍采集IDFV和IMEI及DeviceID»]
      { required := [.«所述组件或推流版本低于六点八点零»] },
    express .user .advice .provider [.«及时升级到最新版本»]]

-- 名称 · 安卓权限名称
def paragraph_1695 : Clause :=
  clause 1695 "@1695" "747a68b6620bc2ce" [] (reason := "安卓权限名称")

-- 产品 · 涉及组件
def paragraph_1700 : Clause :=
  clause 1700 "@1700" "b9aa1fbecf568622" [] (reason := "涉及组件")

-- 功能 · 对应功能
def paragraph_1706 : Clause :=
  clause 1706 "@1706" "a1ded17a55b583fc" [] (reason := "对应功能")

-- 联网 · 安卓联网权限
def paragraph_1711 : Clause :=
  clause 1711 "@1711" "6e521bcdbd0ace2e" [] (reason := "安卓联网权限")

-- 产品 · 推流实时音视频播放器上传四类
def paragraph_1740 : Clause :=
  clause 1740 "@1740" "166cfc0f306a5bd5" [] (sources := [1711]) (reason := "推流实时音视频播放器上传四类")

-- 网络 · 推流实时音视频播放器或上传组件时，平台对应的效果为依安卓联网权限发起网络访问
def paragraph_1773 : Clause :=
  clause 1773 "@1773" "572c1149be7c12d3" [
    express .provider .effect .user [.«依安卓联网权限发起网络访问»]
      { required := [.«推流实时音视频播放器或上传组件»] }] (sources := [1711, 1740])

-- 状态 · 安卓网络状态权限
def paragraph_1782 : Clause :=
  clause 1782 "@1782" "95b9da5317194c54" [] (reason := "安卓网络状态权限")

-- 产品 · 推流实时音视频及上传
def paragraph_1822 : Clause :=
  clause 1822 "@1822" "ef1b53fc1307ddc5" [] (sources := [1782]) (reason := "推流实时音视频及上传")

-- 可用 · 推流实时音视频或上传组件时，平台对应的效果为安卓检查网络状态是否可用
def paragraph_1845 : Clause :=
  clause 1845 "@1845" "24c3e9b4a2d15c8b" [
    express .provider .effect .user [.«安卓检查网络状态是否可用»]
      { required := [.«推流实时音视频或上传组件»] }] (sources := [1782, 1822])

-- 无线 · 安卓无线网络状态权限
def paragraph_1856 : Clause :=
  clause 1856 "@1856" "7bcabef69af2ed65" [] (reason := "安卓无线网络状态权限")

-- 产品 · 推流实时音视频及上传
def paragraph_1893 : Clause :=
  clause 1893 "@1893" "ef1b53fc1307ddc5" [] (sources := [1856]) (reason := "推流实时音视频及上传")

-- 开启 · 推流实时音视频或上传组件时，平台对应的效果为安卓判断无线网络是否开启
def paragraph_1916 : Clause :=
  clause 1916 "@1916" "3170febebd2c6ece" [
    express .provider .effect .user [.«安卓判断无线网络是否开启»]
      { required := [.«推流实时音视频或上传组件»] }] (sources := [1856, 1893])

-- 录音 · 安卓录音权限
def paragraph_1927 : Clause :=
  clause 1927 "@1927" "783a1c9491543355" [] (reason := "安卓录音权限")

-- 产品 · 推流实时音视频和即时消息平台
def paragraph_1959 : Clause :=
  clause 1959 "@1959" "ce976071ecdb92d6" [] (sources := [1927]) (reason := "推流实时音视频和即时消息平台")

-- 声音 · 推流实时音视频或即时消息平台，直播或发语音消息时，平台对应的效果为安卓获取麦克风声音
def paragraph_1985 : Clause :=
  clause 1985 "@1985" "943ccdd8a0b84430" [
    express .provider .effect .user [.«安卓获取麦克风声音»]
      { required := [.«推流实时音视频或即时消息平台»],
        alternatives := [.«直播», .«发语音消息»] }] (sources := [1927, 1959])

-- 旧版 · 目标版本三十三之前
def paragraph_2004 : Clause :=
  clause 2004 "@2004" "8ae2808ee5dade5a" [] (reason := "目标版本三十三之前")

-- 写入 · 目标版本低于三十三时，平台对应的效果为安卓列外部写入权限
def paragraph_2020 : Clause :=
  clause 2020 "@2020" "1fc9ec6a4b53454c" [
    express .provider .effect .user [.«安卓列外部写入权限»]
      { required := [.«目标版本低于三十三»] }] (sources := [2004])

-- 新版 · 三十三之后是否包含本数分别核对
def paragraph_2062 : Clause :=
  clause 2062 "@2062" "17f47da0ae863f0a" [] (reason := "三十三之后是否包含本数分别核对")

-- 图片 · 目标版本等于三十三或目标版本高于三十三时，平台对应的效果为安卓列读媒体图片权限
def paragraph_2078 : Clause :=
  clause 2078 "@2078" "d3b0c09fdafb257e" [
    express .provider .effect .user [.«安卓列读媒体图片权限»]
      { alternatives := [.«目标版本等于三十三», .«目标版本高于三十三»] } (reading := .atTargetThirtyThree),
    express .provider .effect .user [.«安卓列读媒体图片权限»]
      { required := [.«目标版本高于三十三»] } (reading := .aboveTargetThirtyThree)] (sources := [2062])

-- 音频 · 目标版本等于三十三或目标版本高于三十三时，平台对应的效果为安卓列读媒体音频权限
def paragraph_2115 : Clause :=
  clause 2115 "@2115" "3112568c4fca7808" [
    express .provider .effect .user [.«安卓列读媒体音频权限»]
      { alternatives := [.«目标版本等于三十三», .«目标版本高于三十三»] } (reading := .atTargetThirtyThree),
    express .provider .effect .user [.«安卓列读媒体音频权限»]
      { required := [.«目标版本高于三十三»] } (reading := .aboveTargetThirtyThree)] (sources := [2062])

-- 视频 · 目标版本等于三十三或目标版本高于三十三时，平台对应的效果为安卓列读媒体视频权限
def paragraph_2151 : Clause :=
  clause 2151 "@2151" "0d4a4fa62db1d5d9" [
    express .provider .effect .user [.«安卓列读媒体视频权限»]
      { alternatives := [.«目标版本等于三十三», .«目标版本高于三十三»] } (reading := .atTargetThirtyThree),
    express .provider .effect .user [.«安卓列读媒体视频权限»]
      { required := [.«目标版本高于三十三»] } (reading := .aboveTargetThirtyThree)] (sources := [2062])

-- 产品 · 推流实时音视频播放器及上传
def paragraph_2187 : Clause :=
  clause 2187 "@2187" "13cfd1a58b0d9db6" [] (sources := [2020, 2078, 2115, 2151]) (reason := "推流实时音视频播放器及上传")

-- 文件 · 推流实时音视频播放器或上传组件时，平台对应的效果为存取直播日志下载消息本地文件导入输出资源与设备标识
def paragraph_2220 : Clause :=
  clause 2220 "@2220" "d3650e233ea6a4d0" [
    express .provider .effect .user [.«存取直播日志下载消息本地文件导入输出资源与设备标识»]
      { required := [.«推流实时音视频播放器或上传组件»] }] (sources := [2187])

-- 相机 · 安卓相机权限
def paragraph_2297 : Clause :=
  clause 2297 "@2297" "a35382eae9931cc8" [] (reason := "安卓相机权限")

-- 产品 · 推流及实时音视频
def paragraph_2323 : Clause :=
  clause 2323 "@2323" "af4889fa1ec27a48" [] (sources := [2297]) (reason := "推流及实时音视频")

-- 摄录 · 推流或实时音视频，直播或视频录制时，平台对应的效果为安卓取相机画面
def paragraph_2341 : Clause :=
  clause 2341 "@2341" "6f469d7b9b4370d5" [
    express .provider .effect .user [.«安卓取相机画面»]
      { required := [.«推流或实时音视频»],
        alternatives := [.«直播», .«视频录制»] }] (sources := [2297, 2323])

-- 闪光 · 安卓闪光灯权限
def paragraph_2358 : Clause :=
  clause 2358 "@2358" "dc25c1cad32b9825" [] (reason := "安卓闪光灯权限")

-- 产品 · 推流及实时音视频
def paragraph_2388 : Clause :=
  clause 2388 "@2388" "23d47dcbdc8a75bf" [] (sources := [2358]) (reason := "推流及实时音视频")

-- 补光 · 推流或实时音视频时，平台对应的效果为暗光录制开闪光灯
def paragraph_2405 : Clause :=
  clause 2405 "@2405" "2079f6ef0a772de1" [
    express .provider .effect .user [.«暗光录制开闪光灯»]
      { required := [.«推流或实时音视频»] }] (sources := [2358, 2388])

-- 播放 · 安卓改变音频设置权限
def paragraph_2420 : Clause :=
  clause 2420 "@2420" "7968274491d966ed" [] (reason := "安卓改变音频设置权限")

-- 产品 · 推流及实时音视频
def paragraph_2461 : Clause :=
  clause 2461 "@2461" "23d47dcbdc8a75bf" [] (sources := [2420]) (reason := "推流及实时音视频")

-- 播放 · 推流或实时音视频时，平台对应的效果为安卓按应用调播放模式
def paragraph_2478 : Clause :=
  clause 2478 "@2478" "92cf49a3b618575c" [
    express .provider .effect .user [.«安卓按应用调播放模式»]
      { required := [.«推流或实时音视频»] }] (sources := [2420, 2461])

-- 蓝牙 · 安卓蓝牙权限
def paragraph_2500 : Clause :=
  clause 2500 "@2500" "97edd9748d464bf9" [] (reason := "安卓蓝牙权限")

-- 连接 · 安卓蓝牙连接权限
def paragraph_2529 : Clause :=
  clause 2529 "@2529" "e0614991e21a3fb4" [] (reason := "安卓蓝牙连接权限")

-- 管理 · 安卓蓝牙管理权限
def paragraph_2566 : Clause :=
  clause 2566 "@2566" "45a7d7a21ca655de" [] (reason := "安卓蓝牙管理权限")

-- 产品 · 推流及实时音视频
def paragraph_2601 : Clause :=
  clause 2601 "@2601" "23d47dcbdc8a75bf" [] (sources := [2500, 2529, 2566]) (reason := "推流及实时音视频")

-- 耳机 · 推流或实时音视频时，平台对应的效果为连接蓝牙耳机并设耳返
def paragraph_2618 : Clause :=
  clause 2618 "@2618" "d3f927415f3207de" [
    express .provider .effect .user [.«连接蓝牙耳机并设耳返»]
      { required := [.«推流或实时音视频»] }] (sources := [2601])

-- 来电 · 权限名原文含x0后缀，列为可选
def paragraph_2632 : Clause :=
  clause 2632 "@2632" "8539c88a3608a12e" [] (reason := "权限名原文含x0后缀，列为可选")

-- 产品 · 推流及实时音视频
def paragraph_2674 : Clause :=
  clause 2674 "@2674" "23d47dcbdc8a75bf" [] (sources := [2632]) (reason := "推流及实时音视频")

-- 静音 · 推流或实时音视频且来电权限已授权时，平台对应的效果为直播通话时判断来电自动静音
def paragraph_2691 : Clause :=
  clause 2691 "@2691" "e8872766a02d5fde" [
    express .provider .effect .user [.«直播通话时判断来电自动静音»] { required := [.«推流或实时音视频», .«来电权限已授权»] },
    express .provider .effect .user [.«不处理且不影响使用»]
      { required := [.«推流或实时音视频»],
        excluded := [.«来电权限已授权»] }] (sources := [2632, 2674])

-- 名称 · 苹果系统权限名
def paragraph_2743 : Clause :=
  clause 2743 "@2743" "747a68b6620bc2ce" [] (reason := "苹果系统权限名")

-- 产品 · 苹果涉及组件
def paragraph_2748 : Clause :=
  clause 2748 "@2748" "b9aa1fbecf568622" [] (reason := "苹果涉及组件")

-- 功能 · 苹果功能描述
def paragraph_2754 : Clause :=
  clause 2754 "@2754" "a1ded17a55b583fc" [] (reason := "苹果功能描述")

-- 话筒 · 苹果麦克风权限
def paragraph_2759 : Clause :=
  clause 2759 "@2759" "92e54e8730a87d26" [] (reason := "苹果麦克风权限")

-- 产品 · 低代码工厂即时消息及推流
def paragraph_2788 : Clause :=
  clause 2788 "@2788" "05f11061e833a774" [] (sources := [2759]) (reason := "低代码工厂即时消息及推流")

-- 收音 · 低代码音视频工厂即时消息或推流，直播或发语音消息或录短视频时，平台对应的效果为苹果取麦克风声音
def paragraph_2813 : Clause :=
  clause 2813 "@2813" "170f62b0d37f50ed" [
    express .provider .effect .user [.«苹果取麦克风声音»]
      { required := [.«低代码音视频工厂即时消息或推流»],
        alternatives := [.«直播», .«发语音消息», .«录短视频»] }] (sources := [2759, 2788])

-- 摄像 · 苹果相机权限
def paragraph_2838 : Clause :=
  clause 2838 "@2838" "a2c74586aa99fc21" [] (reason := "苹果相机权限")

-- 产品 · 低代码工厂及推流
def paragraph_2863 : Clause :=
  clause 2863 "@2863" "90e709493b108749" [] (sources := [2838]) (reason := "低代码工厂及推流")

-- 画面 · 低代码音视频工厂或推流，直播或视频录制时，平台对应的效果为苹果取相机画面
def paragraph_2880 : Clause :=
  clause 2880 "@2880" "6f469d7b9b4370d5" [
    express .provider .effect .user [.«苹果取相机画面»]
      { required := [.«低代码音视频工厂或推流»],
        alternatives := [.«直播», .«视频录制»] }] (sources := [2838, 2863])

-- 名称 · 鸿蒙权限名
def paragraph_2907 : Clause :=
  clause 2907 "@2907" "747a68b6620bc2ce" [] (reason := "鸿蒙权限名")

-- 产品 · 鸿蒙涉及组件
def paragraph_2912 : Clause :=
  clause 2912 "@2912" "b9aa1fbecf568622" [] (reason := "鸿蒙涉及组件")

-- 描述 · 鸿蒙功能描述
def paragraph_2918 : Clause :=
  clause 2918 "@2918" "a1ded17a55b583fc" [] (reason := "鸿蒙功能描述")

-- 联网 · 鸿蒙网络权限
def paragraph_2923 : Clause :=
  clause 2923 "@2923" "69c296be484a8684" [] (reason := "鸿蒙网络权限")

-- 类型 · 涉及框架类组件
def paragraph_2932 : Clause :=
  clause 2932 "@2932" "12bcb9799c862d49" [] (sources := [2923]) (reason := "涉及框架类组件")

-- 解析 · 框架类组件时，平台对应的效果为鸿蒙联网云端解析域名
def paragraph_2939 : Clause :=
  clause 2939 "@2939" "ea2af6e00a3243a9" [
    express .provider .effect .user [.«鸿蒙联网云端解析域名»]
      { required := [.«框架类组件»] }] (sources := [2923, 2932])

-- 状态 · 鸿蒙网络信息权限
def paragraph_2966 : Clause :=
  clause 2966 "@2966" "f21a928e5b57e97e" [] (reason := "鸿蒙网络信息权限")

-- 切换 · 平台对应的效果为鸿蒙查看网络状态供切换后解析缓存域名IP
def paragraph_2983 : Clause :=
  clause 2983 "@2983" "bd007f70a3245dfb" [
    express .provider .effect .user [.«鸿蒙查看网络状态供切换后解析缓存域名IP»]] (sources := [2966])

-- 录音 · 鸿蒙麦克风权限
def paragraph_3015 : Clause :=
  clause 3015 "@3015" "2752b3550d73ba64" [] (reason := "鸿蒙麦克风权限")

-- 通话 · 平台对应的效果为鸿蒙音视频通话采集声音
def paragraph_3026 : Clause :=
  clause 3026 "@3026" "1e11c37f59265ced" [
    express .provider .effect .user [.«鸿蒙音视频通话采集声音»]] (sources := [3015])

-- 无线 · 鸿蒙无线网络信息权限
def paragraph_3052 : Clause :=
  clause 3052 "@3052" "07b349bbff6c843d" [] (reason := "鸿蒙无线网络信息权限")

-- 质量 · 平台对应的效果为鸿蒙查无线状态排障优化播放
def paragraph_3065 : Clause :=
  clause 3065 "@3065" "1472b67c64ecabde" [
    express .provider .effect .user [.«鸿蒙查无线状态排障优化播放»]] (sources := [3052])

-- 其他 · 平台对应的效果为依服务采代码应用版本厂商系统处理器网络状态屏幕常亮音频设置等
def paragraph_3104 : Clause :=
  clause 3104 "@3104" "1ef676755600d21c" [
    express .provider .effect .user [.«依服务采代码应用版本厂商系统处理器网络状态屏幕常亮音频设置等»]]

-- 质量 · 平台可能合理需要收客服问卷及交互信息改善服务
def paragraph_3244 : Clause :=
  clause 3244 "@3244" "6aed7528d0afc1da" [
    express .provider .possibility .user [.«合理需要收客服问卷及交互信息改善服务»]]

-- 风控 · 平台可能用网络习惯常用软件等判断账号风险记录风险网址
def paragraph_3362 : Clause :=
  clause 3362 "@3362" "25e13ad3860f178b" [
    express .provider .possibility .user [.«用网络习惯常用软件等判断账号风险记录风险网址»]]

-- 识别 · 双方对应的效果为单独设备与服务日志不识别自然人
def paragraph_3462 : Clause :=
  clause 3462 "@3462" "52fbcbfa78e56177" [
    express .parties .effect .provider [.«单独设备与服务日志不识别自然人»],
    express .provider .effect .user [.«结合期间视作个人信息»]
      { alternatives := [.«结合用于识别自然人», .«与个人信息结合使用»] },
    express .provider .duty .user [.«匿名化去标识化»]
      { excluded := [.«您已授权», .«法规另定»],
        alternatives := [.«结合用于识别自然人», .«与个人信息结合使用»] }]

-- 集成 · 接受政策并集成组件时，用户应保证平台依法依政策收用最终用户信息
def paragraph_3615 : Clause :=
  clause 3615 "@3615" "9146d71739bdcb5e" [
    express .user .duty .provider [.«保证平台依法依政策收用最终用户信息»] { required := [.«接受政策并集成组件»] }]

-- 升级 · 接受政策并集成组件时，用户应确保升级至符合监管新规最新版
def paragraph_3720 : Clause :=
  clause 3720 "1" "73bd97aced56868d" [
    express .user .duty .provider [.«确保升级至符合监管新规最新版»]
      { required := [.«接受政策并集成组件»] }] (sources := [3615])

-- 告知 · 接受政策并集成组件时，用户应在自身隐私政策明确使用视频服务
def paragraph_3752 : Clause :=
  clause 3752 "2" "b961eb01eb8c86ba" [
    express .user .duty .otherUser [.«在自身隐私政策明确使用视频服务»]
      { required := [.«接受政策并集成组件»] }] (sources := [3615])

-- 名称 · 接受政策并集成组件时，用户应填组件名称
def paragraph_3792 : Clause :=
  clause 3792 "2@3792" "688d535d415ace6b" [
    express .user .duty .provider [.«填组件名称»] { required := [.«接受政策并集成组件»] }] (sources := [3752])

-- 类型 · 接受政策并集成组件时，用户应按产品功能填服务类型
def paragraph_3819 : Clause :=
  clause 3819 "2@3819" "dcd9e2c442384219" [
    express .user .duty .provider [.«按产品功能填服务类型»]
      { required := [.«接受政策并集成组件»] }] (sources := [3752])

-- 主体 · 接受政策并集成组件时，用户应填服务商阿里云计算有限公司
def paragraph_3890 : Clause :=
  clause 3890 "2@3890" "1e53c9c9530a0c60" [
    express .user .duty .provider [.«填服务商阿里云计算有限公司»]
      { required := [.«接受政策并集成组件»] }] (sources := [3752])

-- 信息 · 接受政策并集成组件时，用户应据实际收集填信息类型
def paragraph_3912 : Clause :=
  clause 3912 "2@3912" "62e37d072b2424e2" [
    express .user .duty .provider [.«据实际收集填信息类型»]
      { required := [.«接受政策并集成组件»] }] (sources := [3752])

-- 链接 · 接受政策并集成组件时，用户应列组件隐私政策链接
def paragraph_3954 : Clause :=
  clause 3954 "2@3954" "aff3e5d7c459578e" [
    express .user .duty .provider [.«列组件隐私政策链接»] { required := [.«接受政策并集成组件»] }] (sources := [3752])

-- 延迟 · 接受政策并集成组件时，用户应配置延迟初始化确保用户授权政策后才在具体场景调用
def paragraph_4072 : Clause :=
  clause 4072 "2@4072" "d2e17af4c1a20e4e" [
    express .user .duty .provider [.«配置延迟初始化确保用户授权政策后才在具体场景调用»]
      { required := [.«接受政策并集成组件»] }] (sources := [3615])

-- 后果 · 用户应遵守集成提示
def paragraph_4113 : Clause :=
  clause 4113 "2@4113" "a4599ed0fcf5402f" [
    express .user .duty .provider [.«遵守集成提示»],
    express .user .liability .provider [.«自担风险及平台损失»]
      { required := [.«不合规使用组件致风险损失»] }] (sources := [3615])

-- 欧盟 · 在欧盟成员国提供服务时，用户应以合同法律正当利益同意等适当基础处理并要求最终用户同意本政策
def paragraph_4175 : Clause :=
  clause 4175 "2@4175" "93b384c531411168" [
    express .user .duty .provider [.«以合同法律正当利益同意等适当基础处理并要求最终用户同意本政策»]
      { required := [.«在欧盟成员国提供服务»] },
    express .user .duty .provider [.«全面处理争议»] { required := [.«在欧盟成员国提供服务», .«所列处理致平台被诉或投诉»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«在欧盟成员国提供服务», .«最终用户主张导致平台损失»] }]

-- 当事人 · 在欧盟成员国提供服务时，其他用户可请求依法反对限制访问校正删除及携带
def paragraph_4502 : Clause :=
  clause 4502 "2@4502" "d51458de3396b644" [
    express .otherUser .claim .user [.«依法反对限制访问校正删除及携带»] { required := [.«在欧盟成员国提供服务»] },
    express .otherUser .permission .user [.«随时撤回同意»] { required := [.«在欧盟成员国提供服务», .«依最终用户同意处理»] },
    express .user .permission .provider [.«通过列明工单请求协助»] { required := [.«在欧盟成员国提供服务», .«需要协助行权»] },
    express .provider .duty .user [.«提供协助»] { required := [.«在欧盟成员国提供服务», .«经工单提出行权协助»] },
    express .otherUser .permission .authority [.«向监管投诉»]
      { required := [.«在欧盟成员国提供服务», .«最终用户认为处理违法»] }]

-- 无同意 · 下列免征同意收用按法规标准判断，针对客户或其最终用户
def paragraph_4758 : Clause :=
  clause 4758 "@4758" "a082db95d5af14d6" [] (reason := "下列免征同意收用按法规标准判断，针对客户或其最终用户")

-- 公共 · 直接涉及公共安全卫生或重大公益时，平台无须收用前取得授权同意
def paragraph_4826 : Clause :=
  clause 4826 "4.A" "805426e9a6a0b129" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«直接涉及公共安全卫生或重大公益»] }] (sources := [4758])

-- 紧急 · 保护本人或他人生命财产等重大权益且难获本人同意时，平台无须收用前取得授权同意
def paragraph_4852 : Clause :=
  clause 4852 "4.B" "63babc9df59c6ef3" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«保护本人或他人生命财产等重大权益», .«难获本人同意»] }] (sources := [4758])

-- 自行 · 直接用户自行公开了该信息时，平台无须收用前取得授权同意
def paragraph_4890 : Clause :=
  clause 4890 "4.C" "2cb63e9cf2382bc9" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«直接用户自行公开了该信息»] }] (sources := [4758])

-- 公开 · 从合法公开披露渠道收集时，平台无须收用前取得授权同意
def paragraph_4925 : Clause :=
  clause 4925 "4.D" "8d6482b339479ec2" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«从合法公开披露渠道收集»] }] (sources := [4758])

-- 履约 · 应直接用户要求订立履行合同所必需时，平台无须收用前取得授权同意
def paragraph_4978 : Clause :=
  clause 4978 "4.E" "d1de860158e4f495" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«应直接用户要求订立履行合同所必需»] }] (sources := [4758])

-- 安全 · 维护软件及服务安全稳定所必需时，平台无须收用前取得授权同意
def paragraph_4999 : Clause :=
  clause 4999 "4.F" "315028558f9d72bb" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«维护软件及服务安全稳定所必需»] }] (sources := [4758])

-- 法定 · 法律法规规定的其他情形时，平台无须收用前取得授权同意
def paragraph_5043 : Clause :=
  clause 5043 "4.G" "b819886f5269e3e7" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«法律法规规定的其他情形»] }] (sources := [4758])

-- 共享 · 合作方保密承诺是独立例外还是共享前提分读
def paragraph_5094 : Clause :=
  clause 5094 "@5094" "b90a8c9cb429b4c1" [
    express .provider .duty .user [.«对客户信息保密»],
    express .provider .ban .user [.«为第三方营销或非法目的出售出租客户及最终用户信息»],
    express .provider .ban .otherUser [.«向第三方共享最终用户信息»]
      { excluded := [.«权利主体事先授权同意», .«依法或行政司法要求», .«适格知识产权投诉已提且被诉人要求», .«只有共享才能提供服务或处理纠纷», .«关联必要且目的受限»] } (reading := .commitmentOnly),
    express .provider .ban .otherUser [.«向第三方共享最终用户信息»]
      { excluded := [.«权利主体事先授权同意», .«依法或行政司法要求», .«适格知识产权投诉已提且被诉人要求», .«只有共享才能提供服务或处理纠纷», .«关联必要且目的受限», .«合作方签订严格保密协议»] } (reading := .agreementSufficient)]

-- 授权 · 权利主体事先授权同意时，双方对应的效果为属共享例外
def paragraph_5174 : Clause :=
  clause 5174 "1(1)@5174" "58db05d361cc2434" [
    express .parties .effect .provider [.«属共享例外»]
      { required := [.«权利主体事先授权同意»] }] (sources := [5094])

-- 公权 · 依法或行政司法要求时，双方对应的效果为属共享例外
def paragraph_5197 : Clause :=
  clause 5197 "1(2)@5197" "f72e86e15ab442f0" [
    express .parties .effect .provider [.«属共享例外»]
      { required := [.«依法或行政司法要求»] }] (sources := [5094])

-- 投诉 · 最终用户适格知识产权投诉人且已投诉且被诉人要求时，双方对应的效果为属向被诉人披露以处理权利纠纷例外
def paragraph_5222 : Clause :=
  clause 5222 "1(3)@5222" "a34261652284aef0" [
    express .parties .effect .provider [.«属向被诉人披露以处理权利纠纷例外»]
      { required := [.«最终用户适格知识产权投诉人», .«已投诉», .«被诉人要求»] }] (sources := [5094])

-- 必要 · 只有共享才能提供服务或处理纠纷时，双方对应的效果为属共享例外
def paragraph_5280 : Clause :=
  clause 5280 "1(4)@5280" "db8c11ddb45291de" [
    express .parties .effect .provider [.«属共享例外»]
      { required := [.«只有共享才能提供服务或处理纠纷»] }] (sources := [5094])

-- 保密 · 使用共享伙伴时，平台应与共享伙伴签严格保密协议要求依政策及严格安全措施处理
def paragraph_5322 : Clause :=
  clause 5322 "1(5)" "121f4e3998c613e2" [
    express .provider .duty .user [.«与共享伙伴签严格保密协议要求依政策及严格安全措施处理»]
      { required := [.«使用共享伙伴»] }] (sources := [5094])

-- 关联 · 关联必要且目的受限时，平台可能与关联及指定服务商共享必要信息
def paragraph_5382 : Clause :=
  clause 5382 "1(6)" "5e3d2f0d2db19f5e" [
    express .provider .possibility .user [.«与关联及指定服务商共享必要信息»] { required := [.«关联必要且目的受限»] },
    express .provider .duty .otherUser [.«再次征求最终用户授权同意»]
      { required := [.«关联共享»],
        alternatives := [.«共享最终用户敏感个人信息», .«关联方变更使用处理目的»] }] (sources := [5094])

-- 转让 · 排除最终用户同意或合并收购破产清算涉及转让时，平台不得向第三方转让最终用户个人信息
def paragraph_5506 : Clause :=
  clause 5506 "@5506" "cf2ad9f2c4548983" [
    express .provider .ban .otherUser [.«向第三方转让最终用户个人信息»]
      { excluded := [.«最终用户同意», .«合并收购破产清算涉及转让»] }]

-- 同意 · 最终用户同意时，双方对应的效果为属转让例外
def paragraph_5537 : Clause :=
  clause 5537 "2(1)" "a3d725b1b612b66e" [
    express .parties .effect .provider [.«属转让例外»] { required := [.«最终用户同意»] }] (sources := [5506])

-- 承继 · 合并收购破产清算涉及转让时，平台应要求新持有人继续受本政策约束
def paragraph_5552 : Clause :=
  clause 5552 "2(2)" "c0078ce5d240e408" [
    express .provider .duty .user [.«要求新持有人继续受本政策约束»] { required := [.«合并收购破产清算涉及转让»] },
    express .provider .duty .user [.«要求新持有人重征最终用户授权»]
      { required := [.«合并收购破产清算涉及转让»],
        excluded := [.«新持有人继续受本政策约束»] }] (sources := [5506])

-- 公开 · 排除直接用户明确同意或最终用户明确同意或法律程序诉讼或政府强制要求或紧急且合理判断为保护重要合法权益时，平台不得公开披露最终用户个人信息
def paragraph_5654 : Clause :=
  clause 5654 "@5654" "89326a8af323c0d8" [
    express .provider .ban .otherUser [.«公开披露最终用户个人信息»]
      { excluded := [.«直接用户明确同意», .«最终用户明确同意», .«法律程序诉讼或政府强制要求», .«紧急且合理判断为保护重要合法权益»] }]

-- 同意 · 直接用户明确同意或最终用户明确同意时，双方对应的效果为属公开披露例外
def paragraph_5680 : Clause :=
  clause 5680 "3(1)" "8835e4ea29395000" [
    express .parties .effect .provider [.«属公开披露例外»]
      { alternatives := [.«直接用户明确同意», .«最终用户明确同意»] }] (sources := [5654])

-- 法律 · 法律程序诉讼或政府强制要求时，平台可能公开披露客户或最终用户个人信息
def paragraph_5698 : Clause :=
  clause 5698 "3(2)" "5de702e21f952547" [
    express .provider .possibility .user [.«公开披露客户或最终用户个人信息»]
      { required := [.«法律程序诉讼或政府强制要求»] }] (sources := [5654])

-- 紧急 · 紧急且合理判断为保护重要合法权益时，双方对应的效果为属公开披露例外
def paragraph_5760 : Clause :=
  clause 5760 "3(3)" "6187d264d5a2cd7a" [
    express .parties .effect .provider [.«属公开披露例外»]
      { required := [.«紧急且合理判断为保护重要合法权益»] }] (sources := [5654])

-- 措施 · 平台尽力采用行业合理措施防泄毁丢及保障仅授权访问
def paragraph_5829 : Clause :=
  clause 5829 "@5829" "1de25b93ad58f7bd" [
    express .provider .effort .user [.«采用行业合理措施防泄毁丢及保障仅授权访问»],
    express .provider .duty .user [.«加密安全浏览防攻击访问控制并培训»]]

-- 管理 · 平台对应的效果为建立围绕数据生命周期的安全管理
def paragraph_6088 : Clause :=
  clause 6088 "@6088" "b47b687ccb4f261e" [
    express .provider .effect .user [.«建立围绕数据生命周期的安全管理»]]

-- 存放 · 平台对应的效果为存在非公开环境并用防火墙
def paragraph_6161 : Clause :=
  clause 6161 "@6161" "4db99f4b8535e2d7" [
    express .provider .effect .user [.«存在非公开环境并用防火墙»],
    express .provider .possibility .user [.«加密存放», .«仍可能遭未授权访问或误信不实信息»]]

-- 事件 · 个人信息安全事件时，平台应依法告知客户或最终用户情况影响处置建议补救、通过邮件电话推送等通知双方
def paragraph_6351 : Clause :=
  clause 6351 "@6351" "83e9a1382ee9f00d" [
    express .provider .duty .user [.«依法告知客户或最终用户情况影响处置建议补救», .«通过邮件电话推送等通知双方»]
      { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] },
    express .provider .duty .authority [.«按监管要求上报处置情况»] { required := [.«个人信息安全事件»] }]

-- 留存 · 平台尽力避免收集无关个人信息
def paragraph_6564 : Clause :=
  clause 6564 "@6564" "5c3d83f9e60c90c3" [
    express .provider .effort .user [.«避免收集无关个人信息»],
    express .provider .duty .user [.«仅保留客户及最终用户信息至目的所需期限»] { excluded := [.«法律强制留存»] }]

-- 目的 · 平台对应的效果为考虑服务目的记录及业务所需
def paragraph_6657 : Clause :=
  clause 6657 "1@6657" "f35b1602257cb670" [
    express .provider .effect .user [.«考虑服务目的记录及业务所需»]] (sources := [6564])

-- 质量 · 平台对应的效果为考虑服务安全质量
def paragraph_6695 : Clause :=
  clause 6695 "2@6695" "6370028cb3a49df8" [
    express .provider .effect .user [.«考虑服务安全质量»]] (sources := [6564])

-- 同意 · 平台对应的效果为考虑是否同意更长留存
def paragraph_6715 : Clause :=
  clause 6715 "3" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [6564])

-- 约定 · 平台对应的效果为考虑保留期限特殊约定
def paragraph_6731 : Clause :=
  clause 6731 "4" "731627b151bf6814" [
    express .provider .effect .user [.«考虑保留期限特殊约定»]] (sources := [6564])

-- 超期 · 超出保留期限时，平台应依法删除或匿名化个人信息
def paragraph_6750 : Clause :=
  clause 6750 "4@6750" "78bf2c704da89b7d" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期限»] }]

-- 保护 · 平台尽力保护查阅访问修改删除等信息管理权
def paragraph_6819 : Clause :=
  clause 6819 "@6819" "99e24b0d57aad2b7" [
    express .provider .effort .user [.«保护查阅访问修改删除等信息管理权»]]

-- 查询 · 平台尽力使直接客户可审阅更正补充
def paragraph_6925 : Clause :=
  clause 6925 "@6925" "4ff932fbdbca8e4d" [
    express .provider .effort .user [.«使直接客户可审阅更正补充»],
    express .user .permission .provider [.«登录网站账号操作»],
    express .user .permission .provider [.«依政策联系方式求助»] { required := [.«无法在账号页操作»] },
    express .provider .duty .user [.«协助处理»] { required := [.«无法在账号页操作», .«已联系平台»] }]

-- 删除 · 用户可登录网站操作删除
def paragraph_7048 : Clause :=
  clause 7048 "@7048" "c79c6a032262c03e" [
    express .user .permission .provider [.«登录网站操作删除»],
    express .user .permission .provider [.«通过政策联系方式要求删除所供信息»] { required := [.«无法在账号页操作»] },
    express .provider .possibility .user [.«要求核验身份»] { required := [.«删除相关信息»] },
    express .provider .duty .user [.«删除个人信息»] { required := [.«已响应删除请求»], excluded := [.«依法需保留»] }]

-- 注销 · 不愿继续使用时，用户可联系申请注销
def paragraph_7196 : Clause :=
  clause 7196 "@7196" "38455c51e7ed4c35" [
    express .user .permission .provider [.«联系申请注销»] { required := [.«不愿继续使用»] },
    express .provider .effect .user [.«通常十五个工作日内回应»] { required := [.«注销申请»] },
    express .provider .duty .user [.«核验身份并处理»] { required := [.«注销申请»] },
    express .user .duty .provider [.«提交充分有效身份资料»] { required := [.«注销申请»] },
    express .provider .duty .user [.«停止服务»] { required := [.«已注销账号»] },
    express .user .permission .provider [.«另提删除申请»] { required := [.«已注销账号»] }]

-- 副本 · 用户可请求索取个人基本资料副本
def paragraph_7365 : Clause :=
  clause 7365 "4@7365" "3b204342b3ad26d4" [
    express .user .claim .provider [.«索取个人基本资料副本»],
    express .provider .permission .user [.«按要求直接传副本至指定第三方»] { required := [.«技术可行», .«请求直传»] }]

-- 最终 · 需个人信息副本时，其他用户可向视频服务方请求个人信息副本
def paragraph_7456 : Clause :=
  clause 7456 "4@7456" "b3f818dbc91429f1" [
    express .otherUser .permission .provider [.«向视频服务方请求个人信息副本»] { required := [.«需个人信息副本»] },
    express .provider .duty .otherUser [.«返还最终用户个人信息副本»]
      { required := [.«最终用户请求副本», .«已完成最终用户身份核验»] }]

-- 撤回 · 用户可联系撤回同意
def paragraph_7530 : Clause :=
  clause 7530 "@7530" "04fdf642018c1241" [
    express .user .permission .provider [.«联系撤回同意»],
    express .provider .ban .user [.«后续收用相应个人信息»] { required := [.«撤回同意»] },
    express .provider .effect .user [.«对应功能服务无法继续»] { alternatives := [.«撤回同意», .«撤回授权»] },
    express .parties .effect .provider [.«不影响此前授权处理»] { required := [.«撤回同意»] }]

-- 路径 · 以下向非直接客户的最终用户提出建议
def paragraph_7710 : Clause :=
  clause 7710 "5.(二)" "28522f9957242cfe" [] (reason := "以下向非直接客户的最终用户提出建议")

-- 转送 · 非直接客户最终用户时，其他用户被建议向应用提供者发送个人信息请求
def paragraph_7750 : Clause :=
  clause 7750 "@7750" "64f6a213b1c5330a" [
    express .otherUser .advice .external [.«向应用提供者发送个人信息请求»] { required := [.«非直接客户最终用户»] },
    express .provider .duty .otherUser [.«积极配合响应»]
      { required := [.«收到应用提供者转来请求», .«已核真合法»] }] (sources := [7710])
    (needs := ["应用程序提供商隐私政策"])

-- 反馈 · 平台可能处理前要求核验身份
def paragraph_7865 : Clause :=
  clause 7865 "@7865" "c55ba6f6bdb2d1d5" [
    express .provider .possibility .user [.«处理前要求核验身份»],
    express .user .possibility .provider [.«需书面请求或其他身份证明»],
    express .provider .duty .user [.«收到并核验身份后十五日内反馈»] { required := [.«收到本节请求», .«已验证用户身份»] }]

-- 费用 · 合理请求，排除多次重复超限时，平台对应的效果为原则上不收费
def paragraph_7960 : Clause :=
  clause 7960 "@7960" "732678edb320d996" [
    express .provider .effect .user [.«原则上不收费»] { required := [.«合理请求»], excluded := [.«多次重复超限»] },
    express .provider .power .user [.«酌情收费»] { required := [.«多次重复超限»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«非本人直接相关信息», .«无理由重复申请», .«需过多技术手段», .«危及他人合法权益», .«不切实际»] }]

-- 限制 · 下列为无法响应的事由，和酌情拒绝区分
def paragraph_8104 : Clause :=
  clause 8104 "@8104" "48053a2fb7cfa6ac" [] (reason := "下列为无法响应的事由，和酌情拒绝区分")

-- 义务 · 与履行法定义务相关时，平台对应的效果为无法响应请求
def paragraph_8133 : Clause :=
  clause 8133 "(三)(1)" "7fc50c5ec760607a" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«与履行法定义务相关»] }] (sources := [8104])

-- 国安 · 直接涉及国家国防安全时，平台对应的效果为无法响应请求
def paragraph_8155 : Clause :=
  clause 8155 "(三)(2)" "486e5c79ee8125ed" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«直接涉及国家国防安全»] }] (sources := [8104])

-- 公益 · 直接涉及公共安全公共卫生重大公益时，平台对应的效果为无法响应请求
def paragraph_8175 : Clause :=
  clause 8175 "(三)(3)" "0e0952299958c01f" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及公共安全公共卫生重大公益»] }] (sources := [8104])

-- 刑事 · 直接涉及刑事侦查起诉审判执行时，平台对应的效果为无法响应请求
def paragraph_8202 : Clause :=
  clause 8202 "(三)(4)" "ae8ac0ee5c3f387f" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及刑事侦查起诉审判执行»] }] (sources := [8104])

-- 恶意 · 充分证据证明恶意或权利滥用时，平台对应的效果为无法响应请求
def paragraph_8231 : Clause :=
  clause 8231 "(三)(5)" "819bccdbc2805f17" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«充分证据证明恶意或权利滥用»] }] (sources := [8104])

-- 紧急 · 维护重大生命财产等权益且很难获得本人同意时，平台对应的效果为无法响应请求
def paragraph_8261 : Clause :=
  clause 8261 "(三)(6)" "965a6f7285f5ad06" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«维护重大生命财产等权益», .«很难获得本人同意»] }] (sources := [8104])

-- 严损 · 响应将严重损害个人或组织合法权益时，平台对应的效果为无法响应请求
def paragraph_8307 : Clause :=
  clause 8307 "(三)(7)" "fbbb5e2c17ab7641" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«响应将严重损害个人或组织合法权益»] }] (sources := [8104])

-- 秘密 · 涉及商业秘密时，平台对应的效果为无法响应请求
def paragraph_8342 : Clause :=
  clause 8342 "(三)(8)" "c34ce6d4c70f68d2" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉及商业秘密»] }] (sources := [8104])

-- 未成年 · 平台对应的效果为不接受未成年人注册为直接用户
def paragraph_8371 : Clause :=
  clause 8371 "@8371" "0bf0df5eeecf50af" [
    express .provider .effect .user [.«不接受未成年人注册为直接用户»]]

-- 应用 · 面向不满十四周岁开发时，用户应确保注册使用均获监护人同意并依政策告知、遵守未成年类应用审核指南
def paragraph_8411 : Clause :=
  clause 8411 "@8411" "0dd28a8edc93fe02" [
    express .user .duty .provider [.«确保注册使用均获监护人同意并依政策告知», .«遵守未成年类应用审核指南»]
      { required := [.«面向不满十四周岁开发»] }]
    (needs := ["相关应用市场审核要求"])

-- 监护 · 平台对应的效果为难主动识别未成年信息
def paragraph_8559 : Clause :=
  clause 8559 "@8559" "fd37f69f793f306a" [
    express .provider .effect .user [.«难主动识别未成年信息»],
    express .guardian .permission .provider [.«联系申请删除»] { required := [.«监护人发现未授权收集»] },
    express .provider .duty .user [.«主动删除»] { required := [.«自行发现未授权收集未成年人信息»] }]

-- 出境 · 使用服务时，平台应中国境内存储客户数据
def paragraph_8694 : Clause :=
  clause 8694 "@8694" "7124db02a1bb582b" [
    express .provider .duty .user [.«中国境内存储客户数据»] { required := [.«使用服务»] },
    express .user .advice .provider [.«仅在中国大陆使用视频服务»],
    express .user .duty .provider [.«遵守跨境传输转移法律»] { required := [.«大陆以外使用视频服务»] },
    express .user .liability .provider [.«自负全部风险»] { required := [.«大陆以外使用视频服务»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«大陆以外使用视频服务致平台损失»] }]

-- 非接受 · 最终用户未接受政策所致时，用户承担的责任为自担风险后果
def paragraph_8881 : Clause :=
  clause 8881 "@8881" "5dd74e2d2f1998fa" [
    express .user .liability .provider [.«自担风险后果»] { required := [.«最终用户未接受政策所致»] },
    express .user .duty .provider [.«全面解决»] { required := [.«因最终用户未接受政策致平台诉请投诉处罚等»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«最终用户未接受政策致平台损失»] }]

-- 欧盟 · 在欧盟提供服务时，平台可能需将最终用户个人数据转出欧盟
def paragraph_8985 : Clause :=
  clause 8985 "@8985" "352eed534474008e" [
    express .provider .possibility .user [.«需将最终用户个人数据转出欧盟»] { required := [.«在欧盟提供服务»] },
    express .provider .duty .user [.«确保保密和标准合同等措施执行»] { required := [.«在欧盟提供服务», .«作为数据接收者»] }]

-- 更新 · 平台可能适时调整政策
def paragraph_9119 : Clause :=
  clause 9119 "@9119" "a57a04d7d50c5684" [
    express .provider .possibility .user [.«适时调整政策»],
    express .provider .duty .user [.«网站公布并标注更新时间»] { required := [.«政策更新»] },
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«明确同意»] },
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 下列为重大变更例举
def paragraph_9255 : Clause :=
  clause 9255 "@9255" "ae9379eaae7c8424" [] (reason := "下列为重大变更例举")

-- 模式 · 服务模式重大变化时，平台对应的效果为属重大变更
def paragraph_9275 : Clause :=
  clause 9275 "1@9275" "c247ab545a06d312" [
    express .provider .effect .user [.«属重大变更»] { required := [.«服务模式重大变化»] }] (sources := [9255])

-- 控制 · 控制权组织架构等重大变化时，平台对应的效果为属重大变更
def paragraph_9314 : Clause :=
  clause 9314 "2@9314" "c4b55ce1fb400d09" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«控制权组织架构等重大变化»] }] (sources := [9255])

-- 对象 · 共享转让公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_9359 : Clause :=
  clause 9359 "3@9359" "33f0eff9c29e7cbe" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享转让公开主要对象变化»] }] (sources := [9255])

-- 权利 · 个人信息权利及行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_9386 : Clause :=
  clause 9386 "4@9386" "25cacd84b3a613f6" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利及行使方式重大变化»] }] (sources := [9255])

-- 渠道 · 责任部门联系方式及投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_9416 : Clause :=
  clause 9416 "5" "bf1e728077057e86" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«责任部门联系方式及投诉渠道变化»] }] (sources := [9255])

-- 评估 · 评估报告表明高风险时，平台对应的效果为属重大变更
def paragraph_9452 : Clause :=
  clause 9452 "6" "cb99ce53762a1fe5" [
    express .provider .effect .user [.«属重大变更»] { required := [.«评估报告表明高风险»] }] (sources := [9255])

-- 存档 · 平台应在专页存档旧版供查阅
def paragraph_9476 : Clause :=
  clause 9476 "6@9476" "8960e5e3037ceddd" [
    express .provider .duty .user [.«在专页存档旧版供查阅»]]

-- 联系 · 用户可登录账号经客服工单或联系个人信息保护负责人邮箱
def paragraph_9520 : Clause :=
  clause 9520 "@9520" "01b4543e74b3d195" [
    express .user .permission .provider [.«登录账号经客服工单或联系个人信息保护负责人邮箱»],
    express .provider .duty .user [.«收到咨询后十五个工作日内回复»] { required := [.«收到咨询»] }]

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_9694 : Clause :=
  clause 9694 "@9694" "a53213782c5caa76" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意回复»] }]

def agreement : Agreement where
  version := "alibaba-alibabacloud-videoprivacy-cn-410f640257a90799"
  operator := "阿里云计算有限公司。用户为视频服务直接客户或集成方，其他用户指其产品最终用户"
  clauses := [
    paragraph_51, paragraph_244, paragraph_345, paragraph_462,
    paragraph_565, paragraph_769, paragraph_881, paragraph_953,
    paragraph_1025, paragraph_1070, paragraph_1098, paragraph_1189,
    paragraph_1201, paragraph_1237, paragraph_1244, paragraph_1250,
    paragraph_1254, paragraph_1260, paragraph_1271, paragraph_1275,
    paragraph_1308, paragraph_1325, paragraph_1328, paragraph_1353,
    paragraph_1357, paragraph_1370, paragraph_1387, paragraph_1412,
    paragraph_1416, paragraph_1446, paragraph_1463, paragraph_1507,
    paragraph_1513, paragraph_1525, paragraph_1541, paragraph_1546,
    paragraph_1560, paragraph_1577, paragraph_1583, paragraph_1600,
    paragraph_1610, paragraph_1695, paragraph_1700, paragraph_1706,
    paragraph_1711, paragraph_1740, paragraph_1773, paragraph_1782,
    paragraph_1822, paragraph_1845, paragraph_1856, paragraph_1893,
    paragraph_1916, paragraph_1927, paragraph_1959, paragraph_1985,
    paragraph_2004, paragraph_2020, paragraph_2062, paragraph_2078,
    paragraph_2115, paragraph_2151, paragraph_2187, paragraph_2220,
    paragraph_2297, paragraph_2323, paragraph_2341, paragraph_2358,
    paragraph_2388, paragraph_2405, paragraph_2420, paragraph_2461,
    paragraph_2478, paragraph_2500, paragraph_2529, paragraph_2566,
    paragraph_2601, paragraph_2618, paragraph_2632, paragraph_2674,
    paragraph_2691, paragraph_2743, paragraph_2748, paragraph_2754,
    paragraph_2759, paragraph_2788, paragraph_2813, paragraph_2838,
    paragraph_2863, paragraph_2880, paragraph_2907, paragraph_2912,
    paragraph_2918, paragraph_2923, paragraph_2932, paragraph_2939,
    paragraph_2966, paragraph_2983, paragraph_3015, paragraph_3026,
    paragraph_3052, paragraph_3065, paragraph_3104, paragraph_3244,
    paragraph_3362, paragraph_3462, paragraph_3615, paragraph_3720,
    paragraph_3752, paragraph_3792, paragraph_3819, paragraph_3890,
    paragraph_3912, paragraph_3954, paragraph_4072, paragraph_4113,
    paragraph_4175, paragraph_4502, paragraph_4758, paragraph_4826,
    paragraph_4852, paragraph_4890, paragraph_4925, paragraph_4978,
    paragraph_4999, paragraph_5043, paragraph_5094, paragraph_5174,
    paragraph_5197, paragraph_5222, paragraph_5280, paragraph_5322,
    paragraph_5382, paragraph_5506, paragraph_5537, paragraph_5552,
    paragraph_5654, paragraph_5680, paragraph_5698, paragraph_5760,
    paragraph_5829, paragraph_6088, paragraph_6161, paragraph_6351,
    paragraph_6564, paragraph_6657, paragraph_6695, paragraph_6715,
    paragraph_6731, paragraph_6750, paragraph_6819, paragraph_6925,
    paragraph_7048, paragraph_7196, paragraph_7365, paragraph_7456,
    paragraph_7530, paragraph_7710, paragraph_7750, paragraph_7865,
    paragraph_7960, paragraph_8104, paragraph_8133, paragraph_8155,
    paragraph_8175, paragraph_8202, paragraph_8231, paragraph_8261,
    paragraph_8307, paragraph_8342, paragraph_8371, paragraph_8411,
    paragraph_8559, paragraph_8694, paragraph_8881, paragraph_8985,
    paragraph_9119, paragraph_9255, paragraph_9275, paragraph_9314,
    paragraph_9359, paragraph_9386, paragraph_9416, paragraph_9452,
    paragraph_9476, paragraph_9520, paragraph_9694]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.VideoPrivacy.Updated20260805H410f6402
