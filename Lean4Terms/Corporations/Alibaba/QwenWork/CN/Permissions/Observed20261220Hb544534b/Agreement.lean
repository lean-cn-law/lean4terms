import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.Permissions.Observed20261220Hb544534b

open Lean4Terms.Agreements

-- 范围 · 平台应按最小必要申请或使用系统权限
def paragraph_56 : Clause :=
  clause 56 "@56" "97954ec7b24505b6" [
    express .provider .duty .user [.«按最小必要申请或使用系统权限»],
    express .parties .effect .provider [.«范围限安卓苹果鸿蒙宿主不含第三方内部页权限»],
    express .parties .priority .provider [.«权限以系统版本及功能入口实际展示为准»]
      (takesPriority := ["前言"])]
    (needs := ["前言"])

-- 区分 · 双方对应的效果为展示只表曾申请不表正读取、阅读不一次授予
def paragraph_266 : Clause :=
  clause 266 "@266" "7b700744ba24fc74" [
    express .parties .effect .provider [.«展示只表曾申请不表正读取», .«阅读不一次授予»],
    express .provider .duty .user [.«仅访问所选照片文件»] { required := [.«使用系统选择器»] },
    express .provider .duty .user [.«实用时申请»] { required := [.«功能需系统授权»] },
    express .user .permission .provider [.«系统设置管理权限»],
    express .provider .duty .user [.«更新说明»] { required := [.«权限种类或用途变化»] },
    express .user .advice .provider [.«查第三方公示和SDK说明»]] (needs := ["千问办公SDK清单@AQWOK"])

-- 表头 · 安卓权限名
def paragraph_554 : Clause :=
  clause 554 "@554" "747a68b6620bc2ce" [] (reason := "安卓权限名")

-- 表头 · 安卓功能
def paragraph_559 : Clause :=
  clause 559 "@559" "e2f25a7c5b1b583f" [] (reason := "安卓功能")

-- 表头 · 安卓场景时机影响
def paragraph_566 : Clause :=
  clause 566 "@566" "feccddb98cbb2b39" [] (reason := "安卓场景时机影响")

-- 相机 · 双方对应的效果为安卓相机权限名为CAMERA
def paragraph_579 : Clause :=
  clause 579 "@579" "d2857d2b0095f79a" [
    express .parties .effect .provider [.«安卓相机权限名为CAMERA»]] (sources := [554])

-- 用途 · 双方对应的效果为用于拍摄照片
def paragraph_590 : Clause :=
  clause 590 "@590" "3cdbda6b74bad90e" [
    express .parties .effect .provider [.«用于拍摄照片»]] (sources := [559, 579])

-- 触发 · 安卓且主动选附件或头像拍照时，平台对应的效果为检查申请相机
def paragraph_601 : Clause :=
  clause 601 "@601" "a51f4a89f0053ee3" [
    express .provider .effect .user [.«检查申请相机»] { required := [.«安卓», .«主动选附件或头像拍照»] },
    express .user .effect .provider [.«拍照受影响»] { required := [.«安卓», .«拒绝相机»] },
    express .provider .effect .user [.«设置查状态转系统»]
      { required := [.«安卓», .«进入相机设置»] }] (sources := [566, 590])

-- 写入 · 双方对应的效果为安卓外部写入权限
def paragraph_693 : Clause :=
  clause 693 "@693" "080f6914912a9bdb" [
    express .parties .effect .provider [.«安卓外部写入权限»]] (sources := [554])

-- 用途 · 双方对应的效果为写外部文件
def paragraph_724 : Clause :=
  clause 724 "@724" "0cb3c9553a16497c" [
    express .parties .effect .provider [.«写外部文件»]] (sources := [559, 693])

-- 版本 · 安卓九及以下且下载文件时，平台对应的效果为申请旧写入权限
def paragraph_737 : Clause :=
  clause 737 "@737" "ca600ffe429df994" [
    express .provider .effect .user [.«申请旧写入权限»] { required := [.«安卓九及以下», .«下载文件»] },
    express .provider .effect .user [.«用MediaStore不经旧授权»] { required := [.«安卓十及以上», .«下载文件»] },
    express .user .effect .provider [.«下载保存受影响»]
      { required := [.«安卓九及以下», .«拒绝存储权限»] }] (sources := [566, 724])

-- 截屏 · 双方对应的效果为安卓截屏检测声明
def paragraph_855 : Clause :=
  clause 855 "@855" "309a50598c65b596" [
    express .parties .effect .provider [.«安卓截屏检测声明»]] (sources := [554])

-- 事件 · 双方对应的效果为接收事件不需单独授权
def paragraph_883 : Clause :=
  clause 883 "@883" "7abb286fdeadd8a8" [
    express .parties .effect .provider [.«接收事件不需单独授权»]] (sources := [559, 855])

-- 读取 · 安卓十四及以上且主界面截屏时，平台对应的效果为提示反馈
def paragraph_902 : Clause :=
  clause 902 "@902" "a292526114ac02fb" [
    express .provider .effect .user [.«提示反馈»] { required := [.«安卓十四及以上», .«主界面截屏»] },
    express .provider .ban .user [.«以监听读取截图内容»] { required := [.«安卓十四及以上», .«主界面截屏»] },
    express .user .permission .provider [.«选图提交反馈»]] (sources := [566, 883])

-- 联网 · 双方对应的效果为安卓互联网访问权限
def paragraph_963 : Clause :=
  clause 963 "@963" "e83f6bdb09e42b4c" [
    express .parties .effect .provider [.«安卓互联网访问权限»]] (sources := [554])

-- 用途 · 双方对应的效果为应用访问网络
def paragraph_978 : Clause :=
  clause 978 "@978" "68e97a966e7f4876" [
    express .parties .effect .provider [.«应用访问网络»]] (sources := [559, 963])

-- 连接 · 安卓时，平台对应的效果为登录聊天上传下载联网系统授予无单独敏感弹窗
def paragraph_988 : Clause :=
  clause 988 "@988" "f01f06c36e6313e0" [
    express .provider .effect .user [.«登录聊天上传下载联网系统授予无单独敏感弹窗»]
      { required := [.«安卓»] }] (sources := [566, 978])

-- 网络 · 双方对应的效果为安卓网络状态权限
def paragraph_1038 : Clause :=
  clause 1038 "@1038" "9eab2387172e7afe" [
    express .parties .effect .provider [.«安卓网络状态权限»]] (sources := [554])

-- 功能 · 双方对应的效果为获取连接状态
def paragraph_1065 : Clause :=
  clause 1065 "@1065" "e7cd512b53cc300c" [
    express .parties .effect .provider [.«获取连接状态»]] (sources := [559, 1038])

-- 判断 · 安卓时，平台对应的效果为登录聊天上传下载网络判断系统授予无单独敏感弹窗
def paragraph_1075 : Clause :=
  clause 1075 "@1075" "6d1a1d753552fc8f" [
    express .provider .effect .user [.«登录聊天上传下载网络判断系统授予无单独敏感弹窗»]
      { required := [.«安卓»] }] (sources := [566, 1065])

-- 列表 · 双方对应的效果为安卓应用列表查询权限
def paragraph_1120 : Clause :=
  clause 1120 "@1120" "5e043e2d95ec80b5" [
    express .parties .effect .provider [.«安卓应用列表查询权限»]] (sources := [554])

-- 登录 · 双方对应的效果为钉钉登录判断安装
def paragraph_1129 : Clause :=
  clause 1129 "@1129" "a32f6b951a6c15f2" [
    express .parties .effect .provider [.«钉钉登录判断安装»]] (sources := [559, 1120])

-- 限定 · 安卓且钉钉登录时，双方对应的效果为声明判断钉钉安装未声明已收传全部列表
def paragraph_1146 : Clause :=
  clause 1146 "@1146" "f209f99c46436a68" [
    express .parties .effect .provider [.«声明判断钉钉安装未声明已收传全部列表»]
      { required := [.«安卓», .«钉钉登录»] }] (sources := [566, 1129])

-- 表头 · 安卓管理项目
def paragraph_1207 : Clause :=
  clause 1207 "@1207" "45f2d9dcb3b40012" [] (reason := "安卓管理项目")

-- 表头 · 安卓入口行为
def paragraph_1212 : Clause :=
  clause 1212 "@1212" "db9486d31b434d55" [] (reason := "安卓入口行为")

-- 录音 · 双方对应的效果为管理项目麦克风
def paragraph_1222 : Clause :=
  clause 1222 "@1222" "eb14f0deeeeaa35d" [
    express .parties .effect .provider [.«管理项目麦克风»]] (sources := [1207])

-- 跳转 · 安卓且进入麦克风设置时，平台对应的效果为查麦克风状态转系统不直接申请
def paragraph_1226 : Clause :=
  clause 1226 "@1226" "1bf187119ece2351" [
    express .provider .effect .user [.«查麦克风状态转系统不直接申请»]
      { required := [.«安卓», .«进入麦克风设置»] }] (sources := [1212, 1222])

-- 位置 · 双方对应的效果为管理项目位置
def paragraph_1272 : Clause :=
  clause 1272 "@1272" "a51e73c98b6aec97" [
    express .parties .effect .provider [.«管理项目位置»]] (sources := [1207])

-- 跳转 · 安卓且进入位置设置时，平台对应的效果为查定位状态转系统不直接申请
def paragraph_1277 : Clause :=
  clause 1277 "@1277" "dc395374fe5162bc" [
    express .provider .effect .user [.«查定位状态转系统不直接申请»]
      { required := [.«安卓», .«进入位置设置»] }] (sources := [1212, 1272])

-- 通知 · 双方对应的效果为管理项目通知
def paragraph_1324 : Clause :=
  clause 1324 "@1324" "4b61e0566542cd00" [
    express .parties .effect .provider [.«管理项目通知»]] (sources := [1207])

-- 跳转 · 安卓且进入通知设置时，平台对应的效果为查通知状态转系统不直接申请
def paragraph_1327 : Clause :=
  clause 1327 "@1327" "3f0301b82b569c37" [
    express .provider .effect .user [.«查通知状态转系统不直接申请»]
      { required := [.«安卓», .«进入通知设置»] }] (sources := [1212, 1324])

-- 边界 · 双方对应的效果为仅管理不表已录音定位或推送
def paragraph_1372 : Clause :=
  clause 1372 "@1372" "a24e7b8636b6081f" [
    express .parties .effect .provider [.«仅管理不表已录音定位或推送»]] (sources := [1226, 1277, 1327])

-- 表头 · 苹果权限名
def paragraph_1437 : Clause :=
  clause 1437 "@1437" "747a68b6620bc2ce" [] (reason := "苹果权限名")

-- 表头 · 苹果功能
def paragraph_1442 : Clause :=
  clause 1442 "@1442" "e2f25a7c5b1b583f" [] (reason := "苹果功能")

-- 表头 · 苹果场景时机影响
def paragraph_1449 : Clause :=
  clause 1449 "@1449" "feccddb98cbb2b39" [] (reason := "苹果场景时机影响")

-- 相机 · 双方对应的效果为苹果相机声明
def paragraph_1462 : Clause :=
  clause 1462 "@1462" "14eac6e3444cb2c7" [
    express .parties .effect .provider [.«苹果相机声明»]] (sources := [1437])

-- 用途 · 双方对应的效果为用于拍摄照片
def paragraph_1491 : Clause :=
  clause 1491 "@1491" "3cdbda6b74bad90e" [
    express .parties .effect .provider [.«用于拍摄照片»]] (sources := [1442, 1462])

-- 拍照 · 苹果系统且聊天附件拍照时，平台对应的效果为检查申请相机
def paragraph_1502 : Clause :=
  clause 1502 "@1502" "225d3e4ed4980ce3" [
    express .provider .effect .user [.«检查申请相机»] { required := [.«苹果系统», .«聊天附件拍照»] },
    express .provider .permission .user [.«申请相机»] { required := [.«苹果系统», .«相机首次点开启»] },
    express .user .effect .provider [.«拍照受影响»]
      { required := [.«苹果系统», .«拒绝相机»] }] (sources := [1449, 1491])

-- 写入 · 双方对应的效果为苹果相册新增权限
def paragraph_1575 : Clause :=
  clause 1575 "@1575" "185a3aaa0a9054fc" [
    express .parties .effect .provider [.«苹果相册新增权限»]] (sources := [1437])

-- 功能 · 双方对应的效果为只向相册新增图片
def paragraph_1615 : Clause :=
  clause 1615 "@1615" "4e45b21109e62248" [
    express .parties .effect .provider [.«只向相册新增图片»]] (sources := [1442, 1575])

-- 文件 · 苹果系统且选择保存聊天或产物图片时，平台对应的效果为申请相册新增图片动图
def paragraph_1627 : Clause :=
  clause 1627 "@1627" "28653cd14c379321" [
    express .provider .effect .user [.«申请相册新增图片动图»] { required := [.«苹果系统», .«选择保存聊天或产物图片»] },
    express .provider .ban .user [.«用于读整相册»] { required := [.«苹果系统», .«相册新增入口»] },
    express .user .effect .provider [.«该入口无法保存至相册»]
      { required := [.«苹果系统», .«拒绝相册新增权限»] }] (sources := [1449, 1615])

-- 录音 · 双方对应的效果为管理项目麦克风
def paragraph_1699 : Clause :=
  clause 1699 "@1699" "eb14f0deeeeaa35d" [
    express .parties .effect .provider [.«管理项目麦克风»]] (sources := [1437])

-- 管理 · 双方对应的效果为查看管理麦克风授权
def paragraph_1703 : Clause :=
  clause 1703 "@1703" "0a613f48523e6441" [
    express .parties .effect .provider [.«查看管理麦克风授权»]] (sources := [1442, 1699])

-- 触发 · 苹果系统且进入麦克风设置且麦克风首次点开启时，平台对应的效果为直接申请麦克风
def paragraph_1715 : Clause :=
  clause 1715 "@1715" "41d065e43dd6ba51" [
    express .provider .effect .user [.«直接申请麦克风»] { required := [.«苹果系统», .«进入麦克风设置», .«麦克风首次点开启»] },
    express .provider .effect .user [.«其他状态转系统»]
      { required := [.«苹果系统», .«进入麦克风设置»],
        excluded := [.«麦克风首次点开启»] },
    express .parties .effect .provider [.«此处不说明聊天发送语音用途»]] (sources := [1449, 1703])

-- 位置 · 双方对应的效果为管理项目位置
def paragraph_1798 : Clause :=
  clause 1798 "@1798" "a51e73c98b6aec97" [
    express .parties .effect .provider [.«管理项目位置»]] (sources := [1437])

-- 管理 · 双方对应的效果为查看管理位置授权
def paragraph_1803 : Clause :=
  clause 1803 "@1803" "1af7cff7dd500f6b" [
    express .parties .effect .provider [.«查看管理位置授权»]] (sources := [1442, 1798])

-- 触发 · 苹果系统且进入位置设置且定位首次点开启时，平台对应的效果为申请使用期间定位
def paragraph_1814 : Clause :=
  clause 1814 "@1814" "6aadffa3e4c23944" [
    express .provider .effect .user [.«申请使用期间定位»] { required := [.«苹果系统», .«进入位置设置», .«定位首次点开启»] },
    express .parties .effect .provider [.«管理不表示已取经纬度»]] (sources := [1449, 1803])

-- 通知 · 双方对应的效果为管理项目通知
def paragraph_1891 : Clause :=
  clause 1891 "@1891" "4b61e0566542cd00" [
    express .parties .effect .provider [.«管理项目通知»]] (sources := [1437])

-- 管理 · 双方对应的效果为查看管理提醒角标声音授权
def paragraph_1894 : Clause :=
  clause 1894 "@1894" "7cc575ff6a8fead9" [
    express .parties .effect .provider [.«查看管理提醒角标声音授权»]] (sources := [1442, 1891])

-- 触发 · 苹果系统且进入通知设置且通知首次点开启时，平台对应的效果为申请提醒角标声音
def paragraph_1911 : Clause :=
  clause 1911 "@1911" "d2e74a2ea704c1bb" [
    express .provider .effect .user [.«申请提醒角标声音»] { required := [.«苹果系统», .«进入通知设置», .«通知首次点开启»] },
    express .parties .effect .provider [.«未表聊天已推送»]] (sources := [1449, 1894])

-- 联网 · 双方对应的效果为苹果联网不采安卓同款普通联网声明授权
def paragraph_1981 : Clause :=
  clause 1981 "@1981" "57df06d1483f198f" [
    express .parties .effect .provider [.«苹果联网不采安卓同款普通联网声明授权»]] (needs := ["第五节"])

-- 表头 · 鸿蒙权限声明
def paragraph_2080 : Clause :=
  clause 2080 "@2080" "c677a20c5a650ddf" [] (reason := "鸿蒙权限声明")

-- 表头 · 鸿蒙功能
def paragraph_2086 : Clause :=
  clause 2086 "@2086" "e2f25a7c5b1b583f" [] (reason := "鸿蒙功能")

-- 表头 · 鸿蒙场景触发影响
def paragraph_2093 : Clause :=
  clause 2093 "@2093" "feccddb98cbb2b39" [] (reason := "鸿蒙场景触发影响")

-- 相机 · 双方对应的效果为鸿蒙相机
def paragraph_2106 : Clause :=
  clause 2106 "@2106" "f61778e647b6a8b0" [
    express .parties .effect .provider [.«鸿蒙相机»]] (sources := [2080])

-- 用途 · 双方对应的效果为用于拍摄照片
def paragraph_2109 : Clause :=
  clause 2109 "@2109" "8565f155bdf69018" [
    express .parties .effect .provider [.«用于拍摄照片»]] (sources := [2086, 2106])

-- 触发 · 鸿蒙且主动选附件或头像拍照时，平台对应的效果为拉起前查或申请相机
def paragraph_2115 : Clause :=
  clause 2115 "@2115" "37382e6ad536abbc" [
    express .provider .effect .user [.«拉起前查或申请相机»] { required := [.«鸿蒙», .«主动选附件或头像拍照»] },
    express .provider .effect .user [.«提供设置引导»] { required := [.«鸿蒙», .«拒绝相机»] },
    express .provider .effect .user [.«设置查状态转系统»]
      { required := [.«鸿蒙», .«进入相机设置»] }] (sources := [2093, 2109])

-- 振动 · 双方对应的效果为鸿蒙振动声明
def paragraph_2217 : Clause :=
  clause 2217 "@2217" "053e97ed35c35828" [
    express .parties .effect .provider [.«鸿蒙振动声明»]] (sources := [2080])

-- 用途 · 双方对应的效果为振动或触感反馈
def paragraph_2229 : Clause :=
  clause 2229 "@2229" "9c83f46f656c5ce6" [
    express .parties .effect .provider [.«振动或触感反馈»]] (sources := [2086, 2217])

-- 效果 · 鸿蒙时，平台对应的效果为侧栏等反馈系统授予无单独弹窗
def paragraph_2240 : Clause :=
  clause 2240 "@2240" "59612af68f33b682" [
    express .provider .effect .user [.«侧栏等反馈系统授予无单独弹窗»] { required := [.«鸿蒙»] },
    express .parties .effect .provider [.«输出反馈不等于采集数据»]] (sources := [2093, 2229])

-- 联网 · 双方对应的效果为鸿蒙联网网络状态
def paragraph_2282 : Clause :=
  clause 2282 "@2282" "7dad75d1ff9c5e03" [
    express .parties .effect .provider [.«鸿蒙联网网络状态»]] (sources := [2080])

-- 功能 · 双方对应的效果为访问服务端并处理网络状态
def paragraph_2290 : Clause :=
  clause 2290 "@2290" "ad4b2923c1d1f969" [
    express .parties .effect .provider [.«访问服务端并处理网络状态»]] (sources := [2086, 2282])

-- 场景 · 鸿蒙时，平台对应的效果为登录聊天上传下载联网声明通常系统授予
def paragraph_2306 : Clause :=
  clause 2306 "@2306" "1a3d07096432bdca" [
    express .provider .effect .user [.«登录聊天上传下载联网声明通常系统授予»]
      { required := [.«鸿蒙»] }] (sources := [2093, 2290])

-- 存储 · 双方对应的效果为鸿蒙本地存储声明
def paragraph_2345 : Clause :=
  clause 2345 "@2345" "e2b189ba497091bc" [
    express .parties .effect .provider [.«鸿蒙本地存储声明»]] (sources := [2080])

-- 空间 · 双方对应的效果为应用自有空间
def paragraph_2375 : Clause :=
  clause 2375 "@2375" "45ffd8a8038aaf66" [
    express .parties .effect .provider [.«应用自有空间»]] (sources := [2086, 2345])

-- 边界 · 双方对应的效果为保存登录设置缓存不表读其他应用或任意文件
def paragraph_2388 : Clause :=
  clause 2388 "@2388" "c0648f464a52062a" [
    express .parties .effect .provider [.«保存登录设置缓存不表读其他应用或任意文件»]] (sources := [2093, 2375])

-- 表头 · 鸿蒙管理项目
def paragraph_2433 : Clause :=
  clause 2433 "@2433" "45f2d9dcb3b40012" [] (reason := "鸿蒙管理项目")

-- 表头 · 鸿蒙入口行为
def paragraph_2438 : Clause :=
  clause 2438 "@2438" "db9486d31b434d55" [] (reason := "鸿蒙入口行为")

-- 录音 · 双方对应的效果为管理项目麦克风
def paragraph_2448 : Clause :=
  clause 2448 "@2448" "eb14f0deeeeaa35d" [
    express .parties .effect .provider [.«管理项目麦克风»]] (sources := [2433])

-- 跳转 · 鸿蒙且进入麦克风设置时，平台对应的效果为查麦克风状态转系统不直接申请
def paragraph_2452 : Clause :=
  clause 2452 "@2452" "1bf187119ece2351" [
    express .provider .effect .user [.«查麦克风状态转系统不直接申请»]
      { required := [.«鸿蒙», .«进入麦克风设置»] }] (sources := [2438, 2448])

-- 位置 · 双方对应的效果为管理项目位置
def paragraph_2498 : Clause :=
  clause 2498 "@2498" "a51e73c98b6aec97" [
    express .parties .effect .provider [.«管理项目位置»]] (sources := [2433])

-- 重问 · 鸿蒙且进入位置设置时，平台对应的效果为查模糊精确定位权限
def paragraph_2503 : Clause :=
  clause 2503 "@2503" "8e24f26df4a4449c" [
    express .provider .effect .user [.«查模糊精确定位权限»] { required := [.«鸿蒙», .«进入位置设置»] },
    express .provider .effect .user [.«补发一次定位请求»]
      { required := [.«鸿蒙», .«从系统设置返回»],
        excluded := [.«已获定位权限», .«首次进入位置管理页»] },
    express .parties .effect .provider [.«管理不表示已取经纬度»]] (sources := [2438, 2498])

-- 通知 · 双方对应的效果为管理项目通知
def paragraph_2593 : Clause :=
  clause 2593 "@2593" "4b61e0566542cd00" [
    express .parties .effect .provider [.«管理项目通知»]] (sources := [2433])

-- 跳转 · 鸿蒙且进入通知设置时，平台对应的效果为查通知状态转系统不直接申请
def paragraph_2596 : Clause :=
  clause 2596 "@2596" "6d7724ee61bb434d" [
    express .provider .effect .user [.«查通知状态转系统不直接申请»] { required := [.«鸿蒙», .«进入通知设置»] },
    express .parties .effect .provider [.«下载进度不等于聊天推送»]] (sources := [2438, 2593])

-- 说明 · 双方可能能力不一定有独立弹窗
def paragraph_2681 : Clause :=
  clause 2681 "@2681" "8403a98e88ac6378" [
    express .parties .possibility .provider [.«能力不一定有独立弹窗»]]

-- 表头 · 功能名
def paragraph_2718 : Clause :=
  clause 2718 "@2718" "a5c0011b8fb8c6b9" [] (reason := "功能名")

-- 表头 · 使用平台
def paragraph_2721 : Clause :=
  clause 2721 "@2721" "d6516f2f767769a7" [] (reason := "使用平台")

-- 表头 · 场景与访问范围
def paragraph_2726 : Clause :=
  clause 2726 "@2726" "2ea29062899ff93f" [] (reason := "场景与访问范围")

-- 项目 · 双方对应的效果为选择照片
def paragraph_2736 : Clause :=
  clause 2736 "@2736" "72a0072087940fbe" [
    express .parties .effect .provider [.«选择照片»]] (sources := [2718])

-- 平台 · 双方对应的效果为三端均有
def paragraph_2741 : Clause :=
  clause 2741 "@2741" "4745e2c653ffb4d7" [
    express .parties .effect .provider [.«三端均有»]] (sources := [2721, 2736])

-- 选择 · 聊天上传图片或反馈添加图片时，平台对应的效果为选择器仅取自选照片
def paragraph_2763 : Clause :=
  clause 2763 "@2763" "339fb444da4f8b90" [
    express .provider .effect .user [.«选择器仅取自选照片»] { alternatives := [.«聊天上传图片», .«反馈添加图片»] },
    express .provider .effect .user [.«头像走照片选择器»]
      { required := [.«选择头像»],
        alternatives := [.«安卓», .«鸿蒙»] },
    express .parties .effect .provider [.«不要求读整个相册»]] (sources := [2726, 2741])

-- 项目 · 双方对应的效果为选择文件
def paragraph_2855 : Clause :=
  clause 2855 "@2855" "a47818e75f97565d" [
    express .parties .effect .provider [.«选择文件»]] (sources := [2718])

-- 平台 · 双方对应的效果为三端均有
def paragraph_2860 : Clause :=
  clause 2860 "@2860" "4745e2c653ffb4d7" [
    express .parties .effect .provider [.«三端均有»]] (sources := [2721, 2855])

-- 范围 · 聊天添加文件时，平台对应的效果为选择器仅取自选文件
def paragraph_2882 : Clause :=
  clause 2882 "@2882" "2f27455946f38453" [
    express .provider .effect .user [.«选择器仅取自选文件»]
      { required := [.«聊天添加文件»] }] (sources := [2726, 2860])

-- 项目 · 双方对应的效果为文件导出
def paragraph_2929 : Clause :=
  clause 2929 "@2929" "025c55ba28754a9d" [
    express .parties .effect .provider [.«文件导出»]] (sources := [2718])

-- 平台 · 双方对应的效果为苹果系统
def paragraph_2934 : Clause :=
  clause 2934 "@2934" "4a29336a4961c38d" [
    express .parties .effect .provider [.«苹果系统»]] (sources := [2721, 2929])

-- 功能 · 苹果系统且主动选择导出时，平台对应的效果为系统文件导出交付
def paragraph_2938 : Clause :=
  clause 2938 "@2938" "f0c2e7d0d2e38b30" [
    express .provider .effect .user [.«系统文件导出交付»] { required := [.«苹果系统», .«主动选择导出»] },
    express .provider .effect .user [.«图片保存按相册写入权限»]
      { required := [.«苹果系统», .«保存图片»] }] (sources := [2726, 2934])

-- 项目 · 双方对应的效果为文件下载
def paragraph_2989 : Clause :=
  clause 2989 "@2989" "7182ac3f9885c5ad" [
    express .parties .effect .provider [.«文件下载»]] (sources := [2718])

-- 平台 · 双方对应的效果为安卓系统
def paragraph_2994 : Clause :=
  clause 2994 "@2994" "da01b8c0bb426bb5" [
    express .parties .effect .provider [.«安卓系统»]] (sources := [2721, 2989])

-- 存放 · 安卓十及以上且下载文件时，平台对应的效果为用MediaStore发布公共目录
def paragraph_3002 : Clause :=
  clause 3002 "@3002" "7eb77609f1e71ac1" [
    express .provider .effect .user [.«用MediaStore发布公共目录»] { required := [.«安卓十及以上», .«下载文件»] },
    express .parties .effect .provider [.«安卓九及以下见旧授权路径»]] (sources := [2726, 2994, 737])

-- 项目 · 双方对应的效果为文件保存及系统进度
def paragraph_3082 : Clause :=
  clause 3082 "@3082" "cb8afa42314db579" [
    express .parties .effect .provider [.«文件保存及系统进度»]] (sources := [2718])

-- 平台 · 双方对应的效果为鸿蒙系统
def paragraph_3094 : Clause :=
  clause 3094 "@3094" "ec1bc8fcfc52f95f" [
    express .parties .effect .provider [.«鸿蒙系统»]] (sources := [2721, 3082])

-- 下载 · 鸿蒙且下载文件时，平台对应的效果为应用下载目录建任务系统进度且不索广泛读写不显位置选择
def paragraph_3104 : Clause :=
  clause 3104 "@3104" "ebfb0636b37349d4" [
    express .provider .effect .user [.«应用下载目录建任务系统进度且不索广泛读写不显位置选择»]
      { required := [.«鸿蒙», .«下载文件»] }] (sources := [2726, 3094])

-- 项目 · 双方对应的效果为截屏事件
def paragraph_3192 : Clause :=
  clause 3192 "@3192" "48051bbf6e1f5c0d" [
    express .parties .effect .provider [.«截屏事件»]] (sources := [2718])

-- 平台 · 双方对应的效果为三端均有
def paragraph_3197 : Clause :=
  clause 3197 "@3197" "4745e2c653ffb4d7" [
    express .parties .effect .provider [.«三端均有»]] (sources := [2721, 3192])

-- 提示 · 主界面截屏，苹果系统或鸿蒙或安卓十四及以上时，平台对应的效果为提示反馈
def paragraph_3219 : Clause :=
  clause 3219 "@3219" "4e8559f0209b7182" [
    express .provider .effect .user [.«提示反馈»]
      { required := [.«主界面截屏»],
        alternatives := [.«苹果系统», .«鸿蒙», .«安卓十四及以上»] },
    express .provider .ban .user [.«以监听读取截图内容»]
      { required := [.«主界面截屏»],
        alternatives := [.«苹果系统», .«鸿蒙», .«安卓十四及以上»] },
    express .user .permission .provider [.«选图提交反馈»]] (sources := [2726, 3197])

-- 项目 · 双方对应的效果为剪贴板写入
def paragraph_3290 : Clause :=
  clause 3290 "@3290" "1b8b5aff7ad80634" [
    express .parties .effect .provider [.«剪贴板写入»]] (sources := [2718])

-- 平台 · 双方对应的效果为三端均有
def paragraph_3296 : Clause :=
  clause 3296 "@3296" "4745e2c653ffb4d7" [
    express .parties .effect .provider [.«三端均有»]] (sources := [2721, 3290])

-- 边界 · 点击复制时，平台对应的效果为写对应内容到剪贴板
def paragraph_3318 : Clause :=
  clause 3318 "@3318" "51f5c1a84c818a19" [
    express .provider .effect .user [.«写对应内容到剪贴板»] { required := [.«点击复制»] },
    express .parties .effect .provider [.«不表读取剪贴历史且系统粘贴不同自定义读取»]] (sources := [2726, 3296])

-- 项目 · 双方对应的效果为姿态传感器
def paragraph_3398 : Clause :=
  clause 3398 "@3398" "652defe8b1e67bc8" [
    express .parties .effect .provider [.«姿态传感器»]] (sources := [2718])

-- 平台 · 双方对应的效果为苹果和鸿蒙
def paragraph_3406 : Clause :=
  clause 3406 "@3406" "7130d16cb18f641d" [
    express .parties .effect .provider [.«苹果和鸿蒙»]] (sources := [2721, 3398])

-- 动效 · 苹果系统或鸿蒙时，平台对应的效果为聊天本地动效约每秒六十次采倾斜角度
def paragraph_3420 : Clause :=
  clause 3420 "@3420" "e41e5004f3cf2327" [
    express .provider .effect .user [.«聊天本地动效约每秒六十次采倾斜角度»] { alternatives := [.«苹果系统», .«鸿蒙»] },
    express .parties .effect .provider [.«未见保存上传且非步数运动授权»],
    express .parties .effect .provider [.«无需额外陀螺权限»]
      { required := [.«鸿蒙»] }] (sources := [2726, 3406])

-- 项目 · 双方对应的效果为触感反馈
def paragraph_3515 : Clause :=
  clause 3515 "@3515" "0485dfedec092628" [
    express .parties .effect .provider [.«触感反馈»]] (sources := [2718])

-- 平台 · 双方对应的效果为苹果和鸿蒙
def paragraph_3520 : Clause :=
  clause 3520 "@3520" "7130d16cb18f641d" [
    express .parties .effect .provider [.«苹果和鸿蒙»]] (sources := [2721, 3515])

-- 场景 · 苹果系统或鸿蒙时，平台对应的效果为侧栏等输出触感或振动
def paragraph_3534 : Clause :=
  clause 3534 "@3534" "09bdc0923f3ca5c2" [
    express .provider .effect .user [.«侧栏等输出触感或振动»]
      { alternatives := [.«苹果系统», .«鸿蒙»] }] (sources := [2726, 3520])

-- 项目 · 双方对应的效果为查询钉钉安装状态
def paragraph_3581 : Clause :=
  clause 3581 "@3581" "5b87c33fbccc9b22" [
    express .parties .effect .provider [.«查询钉钉安装状态»]] (sources := [2718])

-- 平台 · 双方对应的效果为苹果和安卓
def paragraph_3590 : Clause :=
  clause 3590 "@3590" "1ee78318205d0f29" [
    express .parties .effect .provider [.«苹果和安卓»]] (sources := [2721, 3581])

-- 判断 · 苹果系统且钉钉登录时，平台对应的效果为以应用链接查询安装
def paragraph_3602 : Clause :=
  clause 3602 "@3602" "78f01591c2fbb65c" [
    express .provider .effect .user [.«以应用链接查询安装»] { required := [.«苹果系统», .«钉钉登录»] },
    express .provider .effect .user [.«以应用列表查询判断安装»]
      { required := [.«安卓», .«钉钉登录»] }] (sources := [2726, 3590])

-- 项目 · 双方对应的效果为联网
def paragraph_3665 : Clause :=
  clause 3665 "@3665" "e0e57745aec3479a" [
    express .parties .effect .provider [.«联网»]] (sources := [2718])

-- 平台 · 双方对应的效果为三端均有
def paragraph_3668 : Clause :=
  clause 3668 "@3668" "4745e2c653ffb4d7" [
    express .parties .effect .provider [.«三端均有»]] (sources := [2721, 3665])

-- 连接 · 平台对应的效果为登录聊天上传下载用服务端
def paragraph_3690 : Clause :=
  clause 3690 "@3690" "61318fe6b4895fbe" [
    express .provider .effect .user [.«登录聊天上传下载用服务端»],
    express .user .advice .provider [.«另查隐私政策区分相机等权限»]] (sources := [2726, 3668])
    (needs := ["千问办公隐私政策@AQWOP"])

-- 项目 · 双方对应的效果为应用本地存储
def paragraph_3746 : Clause :=
  clause 3746 "@3746" "9168fddbdaa8c9fa" [
    express .parties .effect .provider [.«应用本地存储»]] (sources := [2718])

-- 平台 · 双方对应的效果为三端均有
def paragraph_3753 : Clause :=
  clause 3753 "@3753" "4745e2c653ffb4d7" [
    express .parties .effect .provider [.«三端均有»]] (sources := [2721, 3746])

-- 使用 · 平台对应的效果为自有空间存登录态设置文件缓存
def paragraph_3775 : Clause :=
  clause 3775 "@3775" "c584bbc55ae604a1" [
    express .provider .effect .user [.«自有空间存登录态设置文件缓存»],
    express .parties .effect .provider [.«有别外部存储和读取其他应用»]] (sources := [2726, 3753])

-- 管理 · 用户可查看状态或进系统设置管理
def paragraph_3829 : Clause :=
  clause 3829 "@3829" "21fd14b22464655f" [
    express .user .permission .provider [.«查看状态或进系统设置管理»]]

-- 入口 · 安卓时，用户可系统应用管理等权限入口
def paragraph_3868 : Clause :=
  clause 3868 "@3868" "eec8b7fa6ef26334" [
    express .user .permission .provider [.«系统应用管理等权限入口»]
      { required := [.«安卓»] }] (sources := [3829])

-- 入口 · 苹果系统时，用户可应用设置或隐私安全入口
def paragraph_3907 : Clause :=
  clause 3907 "@3907" "98a60be731e1e323" [
    express .user .permission .provider [.«应用设置或隐私安全入口»]
      { required := [.«苹果系统»] }] (sources := [3829])

-- 入口 · 鸿蒙时，用户可系统权限管理入口
def paragraph_3942 : Clause :=
  clause 3942 "@3942" "b951fd8118fd436e" [
    express .user .permission .provider [.«系统权限管理入口»] { required := [.«鸿蒙»] }] (sources := [3829])

-- 区分 · 双方适用顺序为具体路径和可管项目依系统版本
def paragraph_3971 : Clause :=
  clause 3971 "@3971" "1985ac67eefbf079" [
    express .parties .priority .provider [.«具体路径和可管项目依系统版本»] (takesPriority := ["第六节"]),
    express .parties .effect .provider [.«依赖功能受影响»] { alternatives := [.«拒绝权限», .«撤回权限»] },
    express .parties .effect .provider [.«指定照片文件访问和广泛授权分开»]] (needs := ["第六节"])

-- 边界 · 双方对应的效果为依据九月十七日宿主核对不含听记SDK内部权限或全部SDK启动处理且非完整安装包权限
def paragraph_4051 : Clause :=
  clause 4051 "@4051" "aae92e3b17ace6e8" [
    express .parties .effect .provider [.«依据九月十七日宿主核对不含听记SDK内部权限或全部SDK启动处理且非完整安装包权限»]]

-- 咨询 · 用户可向钉钉隐私邮箱咨询
def paragraph_4155 : Clause :=
  clause 4155 "@4155" "f9309148a157e999" [
    express .user .permission .provider [.«向钉钉隐私邮箱咨询»]]

def agreement : Agreement where
  version := "alibaba-qwenwork-permissions-cn-b544534ba0838bb3"
  operator := "千问办公应用（按对应隐私政策识别）"
  clauses := [
    paragraph_56, paragraph_266, paragraph_554, paragraph_559,
    paragraph_566, paragraph_579, paragraph_590, paragraph_601,
    paragraph_693, paragraph_724, paragraph_737, paragraph_855,
    paragraph_883, paragraph_902, paragraph_963, paragraph_978,
    paragraph_988, paragraph_1038, paragraph_1065, paragraph_1075,
    paragraph_1120, paragraph_1129, paragraph_1146, paragraph_1207,
    paragraph_1212, paragraph_1222, paragraph_1226, paragraph_1272,
    paragraph_1277, paragraph_1324, paragraph_1327, paragraph_1372,
    paragraph_1437, paragraph_1442, paragraph_1449, paragraph_1462,
    paragraph_1491, paragraph_1502, paragraph_1575, paragraph_1615,
    paragraph_1627, paragraph_1699, paragraph_1703, paragraph_1715,
    paragraph_1798, paragraph_1803, paragraph_1814, paragraph_1891,
    paragraph_1894, paragraph_1911, paragraph_1981, paragraph_2080,
    paragraph_2086, paragraph_2093, paragraph_2106, paragraph_2109,
    paragraph_2115, paragraph_2217, paragraph_2229, paragraph_2240,
    paragraph_2282, paragraph_2290, paragraph_2306, paragraph_2345,
    paragraph_2375, paragraph_2388, paragraph_2433, paragraph_2438,
    paragraph_2448, paragraph_2452, paragraph_2498, paragraph_2503,
    paragraph_2593, paragraph_2596, paragraph_2681, paragraph_2718,
    paragraph_2721, paragraph_2726, paragraph_2736, paragraph_2741,
    paragraph_2763, paragraph_2855, paragraph_2860, paragraph_2882,
    paragraph_2929, paragraph_2934, paragraph_2938, paragraph_2989,
    paragraph_2994, paragraph_3002, paragraph_3082, paragraph_3094,
    paragraph_3104, paragraph_3192, paragraph_3197, paragraph_3219,
    paragraph_3290, paragraph_3296, paragraph_3318, paragraph_3398,
    paragraph_3406, paragraph_3420, paragraph_3515, paragraph_3520,
    paragraph_3534, paragraph_3581, paragraph_3590, paragraph_3602,
    paragraph_3665, paragraph_3668, paragraph_3690, paragraph_3746,
    paragraph_3753, paragraph_3775, paragraph_3829, paragraph_3868,
    paragraph_3907, paragraph_3942, paragraph_3971, paragraph_4051,
    paragraph_4155]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.Permissions.Observed20261220Hb544534b
