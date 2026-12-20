import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Permissions.Updated20260815He8c2c520

open Lean4Terms.Agreements

-- 申请 · 平台可能为功能与安全运行申请或使用系统权限
def paragraph_75 : Clause :=
  clause 75 "1" "6c93592333cd335f" [
    express .provider .possibility .user [.«为功能与安全运行申请或使用系统权限»]]

-- 列示 · 平台对应的效果为通过列表展示可能申请使用权限
def paragraph_126 : Clause :=
  clause 126 "2" "ad77aea81ebe7164" [
    express .provider .effect .user [.«通过列表展示可能申请使用权限»],
    express .user .permission .provider [.«按需管理权限»]]

-- 调整 · 产品升级时，平台可能变动权限种类及目的
def paragraph_190 : Clause :=
  clause 190 "3" "24651a48afbbd753" [
    express .provider .possibility .user [.«变动权限种类及目的»] { required := [.«产品升级»] },
    express .provider .duty .user [.«及时调整列表»] { required := [.«权限种类或目的变动»] }]

-- 组件 · 平台可能功能与安全所需接入第三方组件
def paragraph_260 : Clause :=
  clause 260 "4" "00d9438a0945aa5a" [
    express .provider .possibility .user [.«功能与安全所需接入第三方组件»],
    express .external .possibility .user [.«申请或使用系统权限»] { required := [.«接入第三方组件»] }]

-- 安卓 · 平台分组
def paragraph_324 : Clause :=
  clause 324 "4@324" "938d5980a8eb5710" [] (reason := "平台分组")

-- 表头 · 安卓权限名
def paragraph_337 : Clause :=
  clause 337 "4@337" "747a68b6620bc2ce" [] (reason := "安卓权限名")

-- 表头 · 安卓权限功能
def paragraph_342 : Clause :=
  clause 342 "4@342" "e2f25a7c5b1b583f" [] (reason := "安卓权限功能")

-- 表头 · 安卓场景用途
def paragraph_349 : Clause :=
  clause 349 "4@349" "17715332c7d095be" [] (reason := "安卓场景用途")

-- 相机 · 双方对应的效果为安卓相机权限
def paragraph_357 : Clause :=
  clause 357 "4@357" "b658bbf82bd58ccc" [
    express .parties .effect .provider [.«安卓相机权限»]] (sources := [337])

-- 扫描 · 双方对应的效果为扫描二维码
def paragraph_367 : Clause :=
  clause 367 "4@367" "4897f289de7332f0" [
    express .parties .effect .provider [.«扫描二维码»]] (sources := [342, 357])

-- 绑定 · 安卓且绑定硬件时，平台可能用相机扫描二维码
def paragraph_375 : Clause :=
  clause 375 "4@375" "6c189b2cdfc732c8" [
    express .provider .possibility .user [.«用相机扫描二维码»]
      { required := [.«安卓», .«绑定硬件»] }] (sources := [349, 367])

-- 精准 · 双方对应的效果为安卓精准位置权限
def paragraph_388 : Clause :=
  clause 388 "4@388" "77d0b657999c7b72" [
    express .parties .effect .provider [.«安卓精准位置权限»]] (sources := [337])

-- 来源 · 双方对应的效果为使用卫星或网络定位获取精准位置
def paragraph_416 : Clause :=
  clause 416 "4@416" "30cc65d58b33d546" [
    express .parties .effect .provider [.«使用卫星或网络定位获取精准位置»]] (sources := [342, 388])

-- 定位 · 安卓且录音时，平台可能获取精准位置
def paragraph_458 : Clause :=
  clause 458 "4@458" "4e457e17509db19e" [
    express .provider .possibility .user [.«获取精准位置»]
      { required := [.«安卓», .«录音»] }] (sources := [349, 416])

-- 粗略 · 双方对应的效果为安卓粗略位置权限
def paragraph_472 : Clause :=
  clause 472 "4@472" "29456bc36c4b2f05" [
    express .parties .effect .provider [.«安卓粗略位置权限»]] (sources := [337])

-- 来源 · 双方对应的效果为使用网络定位获取大致位置
def paragraph_502 : Clause :=
  clause 502 "4@502" "adf8b054e2e6f741" [
    express .parties .effect .provider [.«使用网络定位获取大致位置»]] (sources := [342, 472])

-- 定位 · 安卓且录音时，平台可能获取粗略位置
def paragraph_532 : Clause :=
  clause 532 "4@532" "4e457e17509db19e" [
    express .provider .possibility .user [.«获取粗略位置»]
      { required := [.«安卓», .«录音»] }] (sources := [349, 502])

-- 读取 · 双方对应的效果为安卓读外存权限
def paragraph_546 : Clause :=
  clause 546 "4@546" "c8866f762faa5f51" [
    express .parties .effect .provider [.«安卓读外存权限»]] (sources := [337])

-- 功能 · 双方对应的效果为读取手机存储数据
def paragraph_576 : Clause :=
  clause 576 "4@576" "cf01ee72b6f9db08" [
    express .parties .effect .provider [.«读取手机存储数据»]] (sources := [342, 546])

-- 场景 · 安卓时，平台可能读图片文件等本地记录崩溃日志
def paragraph_593 : Clause :=
  clause 593 "4@593" "4a3ac7d17ae006eb" [
    express .provider .possibility .user [.«读图片文件等本地记录崩溃日志»]
      { required := [.«安卓»] }] (sources := [349, 576])

-- 写入 · 双方对应的效果为安卓写外存权限
def paragraph_632 : Clause :=
  clause 632 "4@632" "376d5fe2ece5964f" [
    express .parties .effect .provider [.«安卓写外存权限»]] (sources := [337])

-- 功能 · 双方对应的效果为写入外存
def paragraph_663 : Clause :=
  clause 663 "4@663" "35d363e29c3b55c8" [
    express .parties .effect .provider [.«写入外存»]] (sources := [342, 632])

-- 文件 · 安卓时，平台可能写入下载保存修改删除图片文件崩溃日志等
def paragraph_674 : Clause :=
  clause 674 "4@674" "3699da595dfb8b98" [
    express .provider .possibility .user [.«写入下载保存修改删除图片文件崩溃日志等»]
      { required := [.«安卓»] }] (sources := [349, 663])

-- 通知 · 双方对应的效果为安卓推送通知权限
def paragraph_707 : Clause :=
  clause 707 "4@707" "7696e5c1ccf913a8" [
    express .parties .effect .provider [.«安卓推送通知权限»]] (sources := [337])

-- 名称 · 双方对应的效果为涉及通知
def paragraph_726 : Clause :=
  clause 726 "4@726" "bc30be26ab339a8b" [
    express .parties .effect .provider [.«涉及通知»]] (sources := [707])

-- 推送 · 双方对应的效果为通过手机通知功能发通知
def paragraph_731 : Clause :=
  clause 731 "4@731" "27e32d120294ac22" [
    express .parties .effect .provider [.«通过手机通知功能发通知»]] (sources := [342, 726])

-- 目的 · 安卓时，平台可能经手机发通知
def paragraph_745 : Clause :=
  clause 745 "4@745" "27e32d120294ac22" [
    express .provider .possibility .user [.«经手机发通知»]
      { required := [.«安卓»] }] (sources := [349, 731])

-- 蓝牙 · 双方对应的效果为安卓蓝牙权限
def paragraph_759 : Clause :=
  clause 759 "4@759" "abcc2220c5628f9f" [
    express .parties .effect .provider [.«安卓蓝牙权限»]] (sources := [337])

-- 扫描 · 双方对应的效果为蓝牙扫描或连接设备
def paragraph_769 : Clause :=
  clause 769 "4@769" "623c05c524bf32d8" [
    express .parties .effect .provider [.«蓝牙扫描或连接设备»]] (sources := [342, 759])

-- 硬件 · 安卓时，平台可能蓝牙扫描或连接硬件
def paragraph_783 : Clause :=
  clause 783 "4@783" "92eb305f0dd7bfb3" [
    express .provider .possibility .user [.«蓝牙扫描或连接硬件»]
      { required := [.«安卓»] }] (sources := [349, 769])

-- 管理 · 双方对应的效果为安卓蓝牙管理权限
def paragraph_795 : Clause :=
  clause 795 "4@795" "36a18eccead3bed6" [
    express .parties .effect .provider [.«安卓蓝牙管理权限»]] (sources := [337, 783])

-- 扫描 · 双方对应的效果为安卓蓝牙扫描权限
def paragraph_815 : Clause :=
  clause 815 "4@815" "153fd67e5ccd97c5" [
    express .parties .effect .provider [.«安卓蓝牙扫描权限»]] (sources := [337, 783])

-- 配对 · 双方对应的效果为安卓蓝牙配对权限
def paragraph_841 : Clause :=
  clause 841 "4@841" "7f3d5ea723a12a36" [
    express .parties .effect .provider [.«安卓蓝牙配对权限»]] (sources := [337, 783])

-- 无线 · 双方对应的效果为安卓访问无线状态权限
def paragraph_870 : Clause :=
  clause 870 "4@870" "65d0506db930daa3" [
    express .parties .effect .provider [.«安卓访问无线状态权限»]] (sources := [337])

-- 访问 · 双方对应的效果为访问本地网络
def paragraph_888 : Clause :=
  clause 888 "4@888" "93d71bcf0898afae" [
    express .parties .effect .provider [.«访问本地网络»]] (sources := [342, 870])

-- 用途 · 安卓时，平台可能快传文件及网络优化
def paragraph_895 : Clause :=
  clause 895 "4@895" "f703d9319d1450d9" [
    express .provider .possibility .user [.«快传文件及网络优化»]
      { required := [.«安卓»] }] (sources := [349, 888])

-- 改变 · 双方对应的效果为安卓变更无线状态权限
def paragraph_911 : Clause :=
  clause 911 "4@911" "4cabfea6f5cacd3d" [
    express .parties .effect .provider [.«安卓变更无线状态权限»]] (sources := [337, 895])

-- 状态 · 双方对应的效果为安卓访问网络状态权限
def paragraph_933 : Clause :=
  clause 933 "4@933" "a5d02ee08a2b6dab" [
    express .parties .effect .provider [.«安卓访问网络状态权限»]] (sources := [337, 895])

-- 改变 · 双方对应的效果为安卓改变网络状态权限
def paragraph_958 : Clause :=
  clause 958 "4@958" "eaf201bfbc8e9bc4" [
    express .parties .effect .provider [.«安卓改变网络状态权限»]] (sources := [337, 895])

-- 互联网 · 双方对应的效果为安卓互联网权限
def paragraph_983 : Clause :=
  clause 983 "4@983" "69c296be484a8684" [
    express .parties .effect .provider [.«安卓互联网权限»]] (sources := [337])

-- 功能 · 双方对应的效果为访问网络
def paragraph_992 : Clause :=
  clause 992 "4@992" "8f5e679c0d0586f6" [
    express .parties .effect .provider [.«访问网络»]] (sources := [342, 983])

-- 场景 · 安卓时，平台可能联网
def paragraph_997 : Clause :=
  clause 997 "4@997" "e0e57745aec3479a" [
    express .provider .possibility .user [.«联网»] { required := [.«安卓»] }] (sources := [349, 992])

-- 前台 · 双方对应的效果为安卓前台服务权限
def paragraph_1000 : Clause :=
  clause 1000 "4@1000" "acabad0b5d11e121" [
    express .parties .effect .provider [.«安卓前台服务权限»]] (sources := [337])

-- 功能 · 双方对应的效果为应用使用前台服务
def paragraph_1019 : Clause :=
  clause 1019 "4@1019" "2e85deac557b586c" [
    express .parties .effect .provider [.«应用使用前台服务»]] (sources := [342, 1000])

-- 保活 · 安卓且A1录制时，平台可能前台服务保活
def paragraph_1030 : Clause :=
  clause 1030 "4@1030" "6209d84c99d8731a" [
    express .provider .possibility .user [.«前台服务保活»]
      { required := [.«安卓», .«A1录制»] }] (sources := [349, 1019])

-- 音频 · 双方对应的效果为安卓修改音频设置权限
def paragraph_1042 : Clause :=
  clause 1042 "4@1042" "89c0e1b319e5da6b" [
    express .parties .effect .provider [.«安卓修改音频设置权限»]] (sources := [337])

-- 功能 · 双方对应的效果为应用修改音频设置
def paragraph_1064 : Clause :=
  clause 1064 "4@1064" "32526e5abc915ac0" [
    express .parties .effect .provider [.«应用修改音频设置»]] (sources := [342, 1042])

-- 用途 · 安卓且音频播报时，平台可能修改音频设置
def paragraph_1075 : Clause :=
  clause 1075 "4@1075" "ee0c685f61587cd8" [
    express .provider .possibility .user [.«修改音频设置»]
      { required := [.«安卓», .«音频播报»] }] (sources := [349, 1064])

-- 录音 · 双方对应的效果为安卓音频录制权限
def paragraph_1080 : Clause :=
  clause 1080 "4@1080" "27bcada9d9a1905b" [
    express .parties .effect .provider [.«安卓音频录制权限»]] (sources := [337])

-- 功能 · 双方对应的效果为应用录音
def paragraph_1093 : Clause :=
  clause 1093 "4@1093" "c3fa6ef78e0ab7df" [
    express .parties .effect .provider [.«应用录音»]] (sources := [342, 1080])

-- 声纹 · 安卓且声纹录制时，平台可能用麦克风录音
def paragraph_1102 : Clause :=
  clause 1102 "4@1102" "ac0fec5ef877addf" [
    express .provider .possibility .user [.«用麦克风录音»]
      { required := [.«安卓», .«声纹录制»] }] (sources := [349, 1093])

-- 邻近 · 单元尾部附名不作权限要件
def paragraph_1107 : Clause :=
  clause 1107 "4@1107" "288094edb5198232" [
    express .parties .effect .provider [.«安卓邻近无线设备权限»]] (sources := [337])

-- 访问 · 双方对应的效果为访问邻近无线设备
def paragraph_1137 : Clause :=
  clause 1137 "4@1137" "316bc527f138e841" [
    express .parties .effect .provider [.«访问邻近无线设备»]] (sources := [342, 1107])

-- 升级 · 安卓且经手机升级硬件时，平台可能访问邻近无线设备
def paragraph_1153 : Clause :=
  clause 1153 "4@1153" "d649bda5096f1775" [
    express .provider .possibility .user [.«访问邻近无线设备»]
      { required := [.«安卓», .«经手机升级硬件»] }] (sources := [349, 1137])

-- 苹果 · 平台分组
def paragraph_1168 : Clause :=
  clause 1168 "4@1168" "c7ec947e440d4b09" [] (reason := "平台分组")

-- 表头 · 苹果权限名
def paragraph_1183 : Clause :=
  clause 1183 "4@1183" "f244850412e8652b" [] (reason := "苹果权限名")

-- 表头 · 苹果功能
def paragraph_1195 : Clause :=
  clause 1195 "4@1195" "0d1b2d6e571f97e5" [] (reason := "苹果功能")

-- 表头 · 苹果场景目的
def paragraph_1200 : Clause :=
  clause 1200 "4@1200" "17715332c7d095be" [] (reason := "苹果场景目的")

-- 相册 · 双方对应的效果为苹果照片库权限
def paragraph_1208 : Clause :=
  clause 1208 "4@1208" "34f660825150df24" [
    express .parties .effect .provider [.«苹果照片库权限»]] (sources := [1183])

-- 读取 · 双方对应的效果为读相册内容
def paragraph_1239 : Clause :=
  clause 1239 "4@1239" "f7e07ba64b8051ee" [
    express .parties .effect .provider [.«读相册内容»]] (sources := [1195, 1208])

-- 绑定 · 苹果系统时，平台可能读取相册图片主要用于扫描图中二维码绑定硬件
def paragraph_1247 : Clause :=
  clause 1247 "4@1247" "a913e2f8a95b3100" [
    express .provider .possibility .user [.«读取相册图片主要用于扫描图中二维码绑定硬件»]
      { required := [.«苹果系统»] }] (sources := [1200, 1239])

-- 摄像 · 双方对应的效果为苹果相机权限
def paragraph_1282 : Clause :=
  clause 1282 "4@1282" "a2c74586aa99fc21" [
    express .parties .effect .provider [.«苹果相机权限»]] (sources := [1183])

-- 功能 · 双方对应的效果为使用摄像头
def paragraph_1307 : Clause :=
  clause 1307 "4@1307" "f9aa99fe2e53e878" [
    express .parties .effect .provider [.«使用摄像头»]] (sources := [1195, 1282])

-- 绑定 · 苹果系统且绑定硬件时，平台可能用相机扫描二维码
def paragraph_1313 : Clause :=
  clause 1313 "4@1313" "6c189b2cdfc732c8" [
    express .provider .possibility .user [.«用相机扫描二维码»]
      { required := [.«苹果系统», .«绑定硬件»] }] (sources := [1200, 1307])

-- 定位 · 双方对应的效果为苹果使用时位置权限
def paragraph_1326 : Clause :=
  clause 1326 "4@1326" "605a875c680c3422" [
    express .parties .effect .provider [.«苹果使用时位置权限»]] (sources := [1183])

-- 时机 · 苹果系统，排除正在使用应用时，平台不得通过使用时权限定位
def paragraph_1362 : Clause :=
  clause 1362 "4@1362" "5e6eb2558208fe1c" [
    express .provider .ban .user [.«通过使用时权限定位»]
      { required := [.«苹果系统»],
        excluded := [.«正在使用应用»] }] (sources := [1195, 1326])

-- 场景 · 苹果系统且正在使用应用且录音时，平台可能获取地理位置
def paragraph_1377 : Clause :=
  clause 1377 "4@1377" "4e457e17509db19e" [
    express .provider .possibility .user [.«获取地理位置»]
      { required := [.«苹果系统», .«正在使用应用», .«录音»] }] (sources := [1200, 1362])

-- 麦克风 · 双方对应的效果为苹果麦克风权限
def paragraph_1391 : Clause :=
  clause 1391 "4@1391" "92e54e8730a87d26" [
    express .parties .effect .provider [.«苹果麦克风权限»]] (sources := [1183])

-- 功能 · 双方对应的效果为使用麦克风
def paragraph_1420 : Clause :=
  clause 1420 "4@1420" "68554479a735bfba" [
    express .parties .effect .provider [.«使用麦克风»]] (sources := [1195, 1391])

-- 声纹 · 苹果系统且声纹录制时，平台可能用麦克风录音
def paragraph_1426 : Clause :=
  clause 1426 "4@1426" "ac0fec5ef877addf" [
    express .provider .possibility .user [.«用麦克风录音»]
      { required := [.«苹果系统», .«声纹录制»] }] (sources := [1200, 1420])

-- 本地 · 双方对应的效果为苹果本地网络权限
def paragraph_1431 : Clause :=
  clause 1431 "4@1431" "a2906664dc174774" [
    express .parties .effect .provider [.«苹果本地网络权限»]] (sources := [1183])

-- 网络 · 双方对应的效果为访问本地网络
def paragraph_1462 : Clause :=
  clause 1462 "4@1462" "93d71bcf0898afae" [
    express .parties .effect .provider [.«访问本地网络»]] (sources := [1195, 1431])

-- 用途 · 苹果系统时，平台可能经无线快传文件
def paragraph_1469 : Clause :=
  clause 1469 "4@1469" "d1b83ed0d4e2fcf0" [
    express .provider .possibility .user [.«经无线快传文件»]
      { required := [.«苹果系统»] }] (sources := [1200, 1462])

-- 蓝牙 · 双方对应的效果为苹果蓝牙持续权限
def paragraph_1480 : Clause :=
  clause 1480 "4@1480" "7d0d8941a4f0b3e1" [
    express .parties .effect .provider [.«苹果蓝牙持续权限»]] (sources := [1183])

-- 后台 · 双方对应的效果为后台访问蓝牙
def paragraph_1514 : Clause :=
  clause 1514 "4@1514" "b9a33b9edc7b1776" [
    express .parties .effect .provider [.«后台访问蓝牙»]] (sources := [1195, 1480])

-- 用途 · 苹果系统时，平台可能蓝牙扫描或连接硬件
def paragraph_1521 : Clause :=
  clause 1521 "4@1521" "92eb305f0dd7bfb3" [
    express .provider .possibility .user [.«蓝牙扫描或连接硬件»]
      { required := [.«苹果系统»] }] (sources := [1200, 1514])

-- 外设 · 双方对应的效果为苹果蓝牙外设权限
def paragraph_1533 : Clause :=
  clause 1533 "4@1533" "e63ee24f240dae8f" [
    express .parties .effect .provider [.«苹果蓝牙外设权限»]] (sources := [1183])

-- 前台 · 双方对应的效果为前台访问蓝牙
def paragraph_1571 : Clause :=
  clause 1571 "4@1571" "946e3275b4eb0f17" [
    express .parties .effect .provider [.«前台访问蓝牙»]] (sources := [1195, 1533, 1521])

def agreement : Agreement where
  version := "alibaba-qwennote-permissions-cn-e8c2c520db59ad45"
  operator := "QwenNote（由相应隐私政策识别运营主体）"
  clauses := [
    paragraph_75, paragraph_126, paragraph_190, paragraph_260,
    paragraph_324, paragraph_337, paragraph_342, paragraph_349,
    paragraph_357, paragraph_367, paragraph_375, paragraph_388,
    paragraph_416, paragraph_458, paragraph_472, paragraph_502,
    paragraph_532, paragraph_546, paragraph_576, paragraph_593,
    paragraph_632, paragraph_663, paragraph_674, paragraph_707,
    paragraph_726, paragraph_731, paragraph_745, paragraph_759,
    paragraph_769, paragraph_783, paragraph_795, paragraph_815,
    paragraph_841, paragraph_870, paragraph_888, paragraph_895,
    paragraph_911, paragraph_933, paragraph_958, paragraph_983,
    paragraph_992, paragraph_997, paragraph_1000, paragraph_1019,
    paragraph_1030, paragraph_1042, paragraph_1064, paragraph_1075,
    paragraph_1080, paragraph_1093, paragraph_1102, paragraph_1107,
    paragraph_1137, paragraph_1153, paragraph_1168, paragraph_1183,
    paragraph_1195, paragraph_1200, paragraph_1208, paragraph_1239,
    paragraph_1247, paragraph_1282, paragraph_1307, paragraph_1313,
    paragraph_1326, paragraph_1362, paragraph_1377, paragraph_1391,
    paragraph_1420, paragraph_1426, paragraph_1431, paragraph_1462,
    paragraph_1469, paragraph_1480, paragraph_1514, paragraph_1521,
    paragraph_1533, paragraph_1571]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Permissions.Updated20260815He8c2c520
