import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.VideoPrivacy.Updated20250823Hbd9a66c8

open Lean4Terms.Agreements

-- 保护 · 使用视频服务时，平台应依法参照行业最佳实践充分保护所收集个人信息
def paragraph_82 : Clause :=
  clause 82 "@82" "ac344fff94a7a696" [
    express .provider .duty .user [.«依法参照行业最佳实践充分保护所收集个人信息»] { required := [.«使用视频服务»] }]

-- 适用 · 双方对应的效果为适用平台访问及视频服务网站接口组件代码等各产品
def paragraph_763 : Clause :=
  clause 763 "@763" "010765fff94a15af" [
    express .parties .effect .provider [.«适用平台访问及视频服务网站接口组件代码等各产品»]]

-- 叠加 · 另有单独政策时，双方对应的效果为与专项政策共同构成完整政策
def paragraph_1130 : Clause :=
  clause 1130 "@1130" "bbe921defb0d84aa" [
    express .parties .effect .provider [.«与专项政策共同构成完整政策»] { required := [.«另有单独政策»] },
    express .user .duty .external [.«同受第三方条款政策约束»]
      { required := [.«允许与第三方共享»] }]
    (needs := ["各项服务专项政策", "第三方服务条款及政策"])

-- 阅读 · 用户应使用前阅读特别是加粗下划线并确认理解同意
def paragraph_1555 : Clause :=
  clause 1555 "@1555" "24d6c3e720793bdb" [
    express .user .duty .provider [.«使用前阅读特别是加粗下划线并确认理解同意»],
    express .user .duty .provider [.«停用视频服务»] { required := [.«不同意»] }]

-- 目录 · 介绍八部分
def paragraph_1951 : Clause :=
  clause 1951 "@1951" "d5b73681b9430229" [] (reason := "介绍八部分")

-- 目的 · 平台应限本政策业务功能需要及目的收用客户和最终用户信息
def paragraph_2585 : Clause :=
  clause 2585 "@2585" "23d349d8fa1bfbb1" [
    express .provider .duty .user [.«限本政策业务功能需要及目的收用客户和最终用户信息»],
    express .provider .effect .user [.«通常取得同意后收用»]]

-- 提交 · 开通阿里云账号或使用视频服务时，平台对应的效果为收客户提交接入的电话邮件企业产品渠道及应用名等
def paragraph_2960 : Clause :=
  clause 2960 "@2960" "4ce6d22d865bcc07" [
    express .provider .effect .user [.«收客户提交接入的电话邮件企业产品渠道及应用名等»]
      { alternatives := [.«开通阿里云账号», .«使用视频服务»] }]

-- 企业 · 企业认证时，平台可能要求营业执照信用代码名称期限地区地址及支付宝等
def paragraph_3220 : Clause :=
  clause 3220 "@3220" "da7298bc47caba39" [
    express .provider .possibility .organization [.«要求营业执照信用代码名称期限地区地址及支付宝等»]
      { required := [.«企业认证»] }]

-- 用途 · 以下为所提交信息的服务用途
def paragraph_3475 : Clause :=
  clause 3475 "@3475" "1ab264fbea53ebac" [] (reason := "以下为所提交信息的服务用途")

-- 运维 · 平台对应的效果为用所提供信息提供维护改进服务
def paragraph_3638 : Clause :=
  clause 3638 "1(1)" "45c41b6bdf1a158c" [
    express .provider .effect .user [.«用所提供信息提供维护改进服务»]] (sources := [3475])

-- 保护 · 平台可能为权益保护防范发现调查欺诈侵权违法违规等
def paragraph_3722 : Clause :=
  clause 3722 "1(2)" "9bfa1aab12a23eef" [
    express .provider .possibility .user [.«为权益保护防范发现调查欺诈侵权违法违规等»]] (sources := [3475])

-- 联系 · 平台对应的效果为联系解决问题
def paragraph_4028 : Clause :=
  clause 4028 "1(3)" "97b8c5b50aaf0b7b" [
    express .provider .effect .user [.«联系解决问题»]] (sources := [3475])

-- 其他 · 用户许可时，平台对应的效果为其他用途
def paragraph_4066 : Clause :=
  clause 4066 "1(4)" "baed52bf864cc6af" [
    express .provider .effect .user [.«其他用途»] { required := [.«用户许可»] }] (sources := [3475])

-- 字段 · 表题，列视频服务收集的个人信息字段
def paragraph_4170 : Clause :=
  clause 4170 "@4170" "d7d0ed72a38b036a" [] (reason := "表题，列视频服务收集的个人信息字段")

-- 项名 · 表字段列
def paragraph_4197 : Clause :=
  clause 4197 "@4197" "d7d0ed72a38b036a" [] (reason := "表字段列")

-- 场景 · 描述使用目的
def paragraph_4224 : Clause :=
  clause 4224 "@4224" "0ce29f9a53d7f4c2" [] (reason := "描述使用目的")

-- 产品 · 标识具体涉及组件
def paragraph_4245 : Clause :=
  clause 4245 "@4245" "1790a27ce1517a44" [] (reason := "标识具体涉及组件")

-- 标识 · 标识符为UUID
def paragraph_4263 : Clause :=
  clause 4263 "@4263" "eda1824fe42d6572" [] (reason := "标识符为UUID")

-- 性能 · 平台对应的效果为计算终端应用唯一标识调优排障兼容
def paragraph_4268 : Clause :=
  clause 4268 "@4268" "d15880097789edd4" [
    express .provider .effect .user [.«计算终端应用唯一标识调优排障兼容»]] (sources := [4263])

-- 产品 · 平台对应的效果为含推流与实时音视频的UUID处理
def paragraph_4402 : Clause :=
  clause 4402 "@4402" "3a4cd13d17b8d02c" [
    express .provider .effect .user [.«含推流与实时音视频的UUID处理»],
    express .provider .effect .user [.«含播放器上传超低延时直播的UUID处理»]] (sources := [4268])

-- 型号 · 设备型号
def paragraph_4454 : Clause :=
  clause 4454 "@4454" "fc8b03fde26ce233" [] (reason := "设备型号")

-- 排障 · 平台对应的效果为使用设备型号调优排障兼容
def paragraph_4470 : Clause :=
  clause 4470 "@4470" "62e3df76d972ca2d" [
    express .provider .effect .user [.«使用设备型号调优排障兼容»]] (sources := [4454])

-- 产品 · 平台对应的效果为推流与实时音视频涉及设备型号
def paragraph_4523 : Clause :=
  clause 4523 "@4523" "3a4cd13d17b8d02c" [
    express .provider .effect .user [.«推流与实时音视频涉及设备型号»],
    express .provider .effect .user [.«播放器上传超低延时直播涉及设备型号»]] (sources := [4470])

-- 地址 · 网络地址字段
def paragraph_4575 : Clause :=
  clause 4575 "@4575" "9d5f3a8e10930d92" [] (reason := "网络地址字段")

-- 调用 · 平台对应的效果为用网络地址调服务端接口及调优排障兼容
def paragraph_4586 : Clause :=
  clause 4586 "@4586" "5eb753095b34746a" [
    express .provider .effect .user [.«用网络地址调服务端接口及调优排障兼容»]] (sources := [4575])

-- 产品 · 平台对应的效果为推流与实时音视频涉及IP
def paragraph_4680 : Clause :=
  clause 4680 "@4680" "01b406316f32040c" [
    express .provider .effect .user [.«推流与实时音视频涉及IP»],
    express .provider .effect .user [.«播放器还含中间节点IP», .«上传超低延时直播涉及IP»]] (sources := [4586])

-- 状态 · 无线网络状态
def paragraph_4797 : Clause :=
  clause 4797 "@4797" "84e8daa19883f13f" [] (reason := "无线网络状态")

-- 连通 · 平台对应的效果为判断无线网络连通性
def paragraph_4809 : Clause :=
  clause 4809 "@4809" "bcaf0dcc22d924a0" [
    express .provider .effect .user [.«判断无线网络连通性»]] (sources := [4797])

-- 产品 · 平台对应的效果为推流及实时音视频涉及无线网络状态
def paragraph_4848 : Clause :=
  clause 4848 "@4848" "4389d0c4dd03db44" [
    express .provider .effect .user [.«推流及实时音视频涉及无线网络状态»]] (sources := [4809])

-- 运营 · 运营商
def paragraph_4867 : Clause :=
  clause 4867 "@4867" "5713559377807233" [] (reason := "运营商")

-- 链路 · 平台对应的效果为选择优化网络链路
def paragraph_4888 : Clause :=
  clause 4888 "@4888" "1dab61ad424f5188" [
    express .provider .effect .user [.«选择优化网络链路»]] (sources := [4867])

-- 产品 · 平台对应的效果为推流和实时音视频涉及运营商信息
def paragraph_4946 : Clause :=
  clause 4946 "@4946" "4389d0c4dd03db44" [
    express .provider .effect .user [.«推流和实时音视频涉及运营商信息»]] (sources := [4888])

-- 旧版 · 首个组件仅称SDK，未补入具体产品
def paragraph_4965 : Clause :=
  clause 4965 "@4965" "b8cc3331519cc35b" [
    express .provider .effect .user [.«仍采集IDFV和IMEI及DeviceID»]
      { required := [.«所述组件或推流版本低于六点八点零»] },
    express .user .advice .provider [.«及时升级到最新版本»]]

-- 名称 · 安卓权限名称
def paragraph_5190 : Clause :=
  clause 5190 "@5190" "0c60498d06220167" [] (reason := "安卓权限名称")

-- 产品 · 涉及组件
def paragraph_5206 : Clause :=
  clause 5206 "@5206" "1790a27ce1517a44" [] (reason := "涉及组件")

-- 功能 · 对应功能
def paragraph_5224 : Clause :=
  clause 5224 "@5224" "a50c8fb760054b84" [] (reason := "对应功能")

-- 联网 · 安卓联网权限
def paragraph_5247 : Clause :=
  clause 5247 "@5247" "b3a30a280f3274e3" [] (reason := "安卓联网权限")

-- 产品 · 推流实时音视频播放器上传四类
def paragraph_5275 : Clause :=
  clause 5275 "@5275" "0c317a7389be5d38" [] (sources := [5247]) (reason := "推流实时音视频播放器上传四类")

-- 网络 · 推流实时音视频播放器或上传组件时，平台对应的效果为依安卓联网权限发起网络访问
def paragraph_5318 : Clause :=
  clause 5318 "@5318" "823d1a9dab7e1521" [
    express .provider .effect .user [.«依安卓联网权限发起网络访问»]
      { required := [.«推流实时音视频播放器或上传组件»] }] (sources := [5247, 5275])

-- 状态 · 安卓网络状态权限
def paragraph_5350 : Clause :=
  clause 5350 "@5350" "95b9da5317194c54" [] (reason := "安卓网络状态权限")

-- 产品 · 推流实时音视频及上传
def paragraph_5390 : Clause :=
  clause 5390 "@5390" "7670d038ae302f2a" [] (sources := [5350]) (reason := "推流实时音视频及上传")

-- 可用 · 推流实时音视频或上传组件时，平台对应的效果为安卓检查网络状态是否可用
def paragraph_5421 : Clause :=
  clause 5421 "@5421" "3aab8d73769a8660" [
    express .provider .effect .user [.«安卓检查网络状态是否可用»]
      { required := [.«推流实时音视频或上传组件»] }] (sources := [5350, 5390])

-- 无线 · 安卓无线网络状态权限
def paragraph_5462 : Clause :=
  clause 5462 "@5462" "7bcabef69af2ed65" [] (reason := "安卓无线网络状态权限")

-- 产品 · 推流实时音视频及上传
def paragraph_5499 : Clause :=
  clause 5499 "@5499" "7670d038ae302f2a" [] (sources := [5462]) (reason := "推流实时音视频及上传")

-- 开启 · 推流实时音视频或上传组件时，平台对应的效果为安卓判断无线网络是否开启
def paragraph_5530 : Clause :=
  clause 5530 "@5530" "f097639b1226c0ba" [
    express .provider .effect .user [.«安卓判断无线网络是否开启»]
      { required := [.«推流实时音视频或上传组件»] }] (sources := [5462, 5499])

-- 录音 · 安卓录音权限
def paragraph_5559 : Clause :=
  clause 5559 "@5559" "783a1c9491543355" [] (reason := "安卓录音权限")

-- 产品 · 推流实时音视频和即时消息平台
def paragraph_5591 : Clause :=
  clause 5591 "@5591" "073c34021715b06e" [] (sources := [5559]) (reason := "推流实时音视频和即时消息平台")

-- 声音 · 推流实时音视频或即时消息平台，直播或发语音消息时，平台对应的效果为安卓获取麦克风声音
def paragraph_5620 : Clause :=
  clause 5620 "@5620" "522975db6c38fa4c" [
    express .provider .effect .user [.«安卓获取麦克风声音»]
      { required := [.«推流实时音视频或即时消息平台»],
        alternatives := [.«直播», .«发语音消息»] }] (sources := [5559, 5591])

-- 旧版 · 目标版本三十三之前
def paragraph_5698 : Clause :=
  clause 5698 "@5698" "3b49c33fa5f6614a" [] (reason := "目标版本三十三之前")

-- 写入 · 目标版本低于三十三时，平台对应的效果为安卓列外部写入权限
def paragraph_5719 : Clause :=
  clause 5719 "@5719" "1fc9ec6a4b53454c" [
    express .provider .effect .user [.«安卓列外部写入权限»]
      { required := [.«目标版本低于三十三»] }] (sources := [5698])

-- 新版 · 三十三之后是否包含本数分别核对
def paragraph_5761 : Clause :=
  clause 5761 "@5761" "95c650de95dce96f" [] (reason := "三十三之后是否包含本数分别核对")

-- 图片 · 目标版本等于三十三或目标版本高于三十三时，平台对应的效果为安卓列读媒体图片权限
def paragraph_5781 : Clause :=
  clause 5781 "@5781" "ce31564e94788e3d" [
    express .provider .effect .user [.«安卓列读媒体图片权限»]
      { alternatives := [.«目标版本等于三十三», .«目标版本高于三十三»] } (reading := .atTargetThirtyThree),
    express .provider .effect .user [.«安卓列读媒体图片权限»]
      { required := [.«目标版本高于三十三»] } (reading := .aboveTargetThirtyThree)] (sources := [5761])

-- 音频 · 目标版本等于三十三或目标版本高于三十三时，平台对应的效果为安卓列读媒体音频权限
def paragraph_5820 : Clause :=
  clause 5820 "@5820" "3112568c4fca7808" [
    express .provider .effect .user [.«安卓列读媒体音频权限»]
      { alternatives := [.«目标版本等于三十三», .«目标版本高于三十三»] } (reading := .atTargetThirtyThree),
    express .provider .effect .user [.«安卓列读媒体音频权限»]
      { required := [.«目标版本高于三十三»] } (reading := .aboveTargetThirtyThree)] (sources := [5761])

-- 视频 · 目标版本等于三十三或目标版本高于三十三时，平台对应的效果为安卓列读媒体视频权限
def paragraph_5856 : Clause :=
  clause 5856 "@5856" "0d4a4fa62db1d5d9" [
    express .provider .effect .user [.«安卓列读媒体视频权限»]
      { alternatives := [.«目标版本等于三十三», .«目标版本高于三十三»] } (reading := .atTargetThirtyThree),
    express .provider .effect .user [.«安卓列读媒体视频权限»]
      { required := [.«目标版本高于三十三»] } (reading := .aboveTargetThirtyThree)] (sources := [5761])

-- 产品 · 推流实时音视频播放器及上传
def paragraph_5892 : Clause :=
  clause 5892 "@5892" "62973f933bdd0fc9" [] (sources := [5719, 5781, 5820, 5856]) (reason := "推流实时音视频播放器及上传")

-- 文件 · 推流实时音视频播放器或上传组件时，平台对应的效果为存取直播日志下载消息本地文件导入输出资源与设备标识
def paragraph_5935 : Clause :=
  clause 5935 "@5935" "1818c4d962cfe599" [
    express .provider .effect .user [.«存取直播日志下载消息本地文件导入输出资源与设备标识»]
      { required := [.«推流实时音视频播放器或上传组件»] }] (sources := [5892])

-- 相机 · 安卓相机权限
def paragraph_6218 : Clause :=
  clause 6218 "@6218" "a35382eae9931cc8" [] (reason := "安卓相机权限")

-- 产品 · 推流及实时音视频
def paragraph_6244 : Clause :=
  clause 6244 "@6244" "273f36a62e6b54cf" [] (sources := [6218]) (reason := "推流及实时音视频")

-- 摄录 · 推流或实时音视频，直播或视频录制时，平台对应的效果为安卓取相机画面
def paragraph_6264 : Clause :=
  clause 6264 "@6264" "d6666d0c76179ab6" [
    express .provider .effect .user [.«安卓取相机画面»]
      { required := [.«推流或实时音视频»],
        alternatives := [.«直播», .«视频录制»] }] (sources := [6218, 6244])

-- 闪光 · 安卓闪光灯权限
def paragraph_6326 : Clause :=
  clause 6326 "@6326" "dc25c1cad32b9825" [] (reason := "安卓闪光灯权限")

-- 产品 · 推流及实时音视频
def paragraph_6356 : Clause :=
  clause 6356 "@6356" "4389d0c4dd03db44" [] (sources := [6326]) (reason := "推流及实时音视频")

-- 补光 · 推流或实时音视频时，平台对应的效果为暗光录制开闪光灯
def paragraph_6375 : Clause :=
  clause 6375 "@6375" "0e7f5bd64cea6222" [
    express .provider .effect .user [.«暗光录制开闪光灯»]
      { required := [.«推流或实时音视频»] }] (sources := [6326, 6356])

-- 播放 · 安卓改变音频设置权限
def paragraph_6430 : Clause :=
  clause 6430 "@6430" "7968274491d966ed" [] (reason := "安卓改变音频设置权限")

-- 产品 · 推流及实时音视频
def paragraph_6471 : Clause :=
  clause 6471 "@6471" "4389d0c4dd03db44" [] (sources := [6430]) (reason := "推流及实时音视频")

-- 播放 · 推流或实时音视频时，平台对应的效果为安卓按应用调播放模式
def paragraph_6490 : Clause :=
  clause 6490 "@6490" "b83b2c00d9325fcf" [
    express .provider .effect .user [.«安卓按应用调播放模式»]
      { required := [.«推流或实时音视频»] }] (sources := [6430, 6471])

-- 蓝牙 · 安卓蓝牙权限
def paragraph_6581 : Clause :=
  clause 6581 "@6581" "97edd9748d464bf9" [] (reason := "安卓蓝牙权限")

-- 连接 · 安卓蓝牙连接权限
def paragraph_6610 : Clause :=
  clause 6610 "@6610" "e0614991e21a3fb4" [] (reason := "安卓蓝牙连接权限")

-- 管理 · 安卓蓝牙管理权限
def paragraph_6647 : Clause :=
  clause 6647 "@6647" "45a7d7a21ca655de" [] (reason := "安卓蓝牙管理权限")

-- 产品 · 推流及实时音视频
def paragraph_6682 : Clause :=
  clause 6682 "@6682" "4389d0c4dd03db44" [] (sources := [6581, 6610, 6647]) (reason := "推流及实时音视频")

-- 耳机 · 推流或实时音视频时，平台对应的效果为连接蓝牙耳机并设耳返
def paragraph_6701 : Clause :=
  clause 6701 "@6701" "d4f8809a66119412" [
    express .provider .effect .user [.«连接蓝牙耳机并设耳返»]
      { required := [.«推流或实时音视频»] }] (sources := [6682])

-- 来电 · 权限名原文含x0后缀，列为可选
def paragraph_6762 : Clause :=
  clause 6762 "@6762" "ca95e41eb8c4dfae" [] (reason := "权限名原文含x0后缀，列为可选")

-- 产品 · 推流及实时音视频
def paragraph_6810 : Clause :=
  clause 6810 "@6810" "4389d0c4dd03db44" [] (sources := [6762]) (reason := "推流及实时音视频")

-- 静音 · 推流或实时音视频且来电权限已授权时，平台对应的效果为直播通话时判断来电自动静音
def paragraph_6829 : Clause :=
  clause 6829 "@6829" "2fd55cc725b7ff2e" [
    express .provider .effect .user [.«直播通话时判断来电自动静音»] { required := [.«推流或实时音视频», .«来电权限已授权»] },
    express .provider .effect .user [.«不处理且不影响使用»]
      { required := [.«推流或实时音视频»],
        excluded := [.«来电权限已授权»] }] (sources := [6762, 6810])

-- 名称 · 苹果系统权限名
def paragraph_7019 : Clause :=
  clause 7019 "@7019" "0c60498d06220167" [] (reason := "苹果系统权限名")

-- 产品 · 苹果涉及组件
def paragraph_7035 : Clause :=
  clause 7035 "@7035" "1790a27ce1517a44" [] (reason := "苹果涉及组件")

-- 功能 · 苹果功能描述
def paragraph_7053 : Clause :=
  clause 7053 "@7053" "a50c8fb760054b84" [] (reason := "苹果功能描述")

-- 话筒 · 苹果麦克风权限
def paragraph_7076 : Clause :=
  clause 7076 "@7076" "92e54e8730a87d26" [] (reason := "苹果麦克风权限")

-- 产品 · 低代码工厂即时消息及推流
def paragraph_7105 : Clause :=
  clause 7105 "@7105" "8b71763949ef9f1e" [] (sources := [7076]) (reason := "低代码工厂即时消息及推流")

-- 收音 · 低代码音视频工厂即时消息或推流，直播或发语音消息或录短视频时，平台对应的效果为苹果取麦克风声音
def paragraph_7156 : Clause :=
  clause 7156 "@7156" "6fb31af6ef9fb560" [
    express .provider .effect .user [.«苹果取麦克风声音»]
      { required := [.«低代码音视频工厂即时消息或推流»],
        alternatives := [.«直播», .«发语音消息», .«录短视频»] }] (sources := [7076, 7105])

-- 摄像 · 苹果相机权限
def paragraph_7265 : Clause :=
  clause 7265 "@7265" "a2c74586aa99fc21" [] (reason := "苹果相机权限")

-- 产品 · 低代码工厂及推流
def paragraph_7290 : Clause :=
  clause 7290 "@7290" "c6b61b852f058aeb" [] (sources := [7265]) (reason := "低代码工厂及推流")

-- 画面 · 低代码音视频工厂或推流，直播或视频录制时，平台对应的效果为苹果取相机画面
def paragraph_7333 : Clause :=
  clause 7333 "@7333" "d6666d0c76179ab6" [
    express .provider .effect .user [.«苹果取相机画面»]
      { required := [.«低代码音视频工厂或推流»],
        alternatives := [.«直播», .«视频录制»] }] (sources := [7265, 7290])

-- 名称 · 鸿蒙权限名
def paragraph_7414 : Clause :=
  clause 7414 "@7414" "0c60498d06220167" [] (reason := "鸿蒙权限名")

-- 产品 · 鸿蒙涉及组件
def paragraph_7430 : Clause :=
  clause 7430 "@7430" "1790a27ce1517a44" [] (reason := "鸿蒙涉及组件")

-- 描述 · 鸿蒙功能描述
def paragraph_7448 : Clause :=
  clause 7448 "@7448" "a50c8fb760054b84" [] (reason := "鸿蒙功能描述")

-- 联网 · 鸿蒙网络权限
def paragraph_7471 : Clause :=
  clause 7471 "@7471" "69c296be484a8684" [] (reason := "鸿蒙网络权限")

-- 产品 · 鸿蒙实时音视频及播放器
def paragraph_7480 : Clause :=
  clause 7480 "@7480" "a8751241cdc5d5fd" [] (sources := [7471]) (reason := "鸿蒙实时音视频及播放器")

-- 解析 · 实时音视频或播放器时，平台对应的效果为鸿蒙联网云端解析域名
def paragraph_7501 : Clause :=
  clause 7501 "@7501" "8a4c0a35a45fdb09" [
    express .provider .effect .user [.«鸿蒙联网云端解析域名»]
      { required := [.«实时音视频或播放器»] }] (sources := [7471, 7480])

-- 状态 · 鸿蒙网络信息权限
def paragraph_7622 : Clause :=
  clause 7622 "@7622" "f21a928e5b57e97e" [] (reason := "鸿蒙网络信息权限")

-- 产品 · 实时音视频及播放器
def paragraph_7639 : Clause :=
  clause 7639 "@7639" "a8751241cdc5d5fd" [] (sources := [7622]) (reason := "实时音视频及播放器")

-- 切换 · 实时音视频或播放器时，平台对应的效果为鸿蒙查看网络状态供切换后解析缓存域名IP
def paragraph_7660 : Clause :=
  clause 7660 "@7660" "7dd3feb9d23dabff" [
    express .provider .effect .user [.«鸿蒙查看网络状态供切换后解析缓存域名IP»]
      { required := [.«实时音视频或播放器»] }] (sources := [7622, 7639])

-- 录音 · 鸿蒙麦克风权限
def paragraph_7817 : Clause :=
  clause 7817 "@7817" "2752b3550d73ba64" [] (reason := "鸿蒙麦克风权限")

-- 产品 · 实时音视频
def paragraph_7828 : Clause :=
  clause 7828 "@7828" "1dcaa55f7a1a615d" [] (sources := [7817]) (reason := "实时音视频")

-- 通话 · 实时音视频时，平台对应的效果为鸿蒙音视频通话采集声音
def paragraph_7837 : Clause :=
  clause 7837 "@7837" "dd5f762c5ce3e7ee" [
    express .provider .effect .user [.«鸿蒙音视频通话采集声音»]
      { required := [.«实时音视频»] }] (sources := [7817, 7828])

-- 无线 · 鸿蒙无线网络信息权限
def paragraph_7924 : Clause :=
  clause 7924 "@7924" "ef0768dc76ed5cb6" [] (reason := "鸿蒙无线网络信息权限")

-- 产品 · 播放器
def paragraph_7938 : Clause :=
  clause 7938 "@7938" "be579059841ee31d" [] (sources := [7924]) (reason := "播放器")

-- 质量 · 播放器时，平台对应的效果为鸿蒙查无线状态排障优化播放
def paragraph_7949 : Clause :=
  clause 7949 "@7949" "f8570deb448bfd53" [
    express .provider .effect .user [.«鸿蒙查无线状态排障优化播放»]
      { required := [.«播放器»] }] (sources := [7924, 7938])

-- 其他 · 平台对应的效果为依服务采代码应用版本厂商系统处理器网络状态屏幕亮度音频设置等
def paragraph_8078 : Clause :=
  clause 8078 "@8078" "954333d86cebb1c4" [
    express .provider .effect .user [.«依服务采代码应用版本厂商系统处理器网络状态屏幕亮度音频设置等»]]

-- 质量 · 平台可能合理需要收客服问卷及交互信息改善服务
def paragraph_8555 : Clause :=
  clause 8555 "@8555" "19ef72f7867fbeb8" [
    express .provider .possibility .user [.«合理需要收客服问卷及交互信息改善服务»]]

-- 风控 · 平台可能用网络习惯常用软件等判断账号风险记录风险网址
def paragraph_8995 : Clause :=
  clause 8995 "@8995" "bb33fc4b1d9b4c96" [
    express .provider .possibility .user [.«用网络习惯常用软件等判断账号风险记录风险网址»]]

-- 识别 · 双方对应的效果为单独设备与服务日志不识别自然人
def paragraph_9346 : Clause :=
  clause 9346 "@9346" "62b1ac5505d79277" [
    express .parties .effect .provider [.«单独设备与服务日志不识别自然人»],
    express .provider .effect .user [.«结合期间视作个人信息»]
      { alternatives := [.«结合用于识别自然人», .«与个人信息结合使用»] },
    express .provider .duty .user [.«匿名化去标识化»]
      { excluded := [.«您已授权», .«法规另定»],
        alternatives := [.«结合用于识别自然人», .«与个人信息结合使用»] }]

-- 集成 · 接受政策并集成组件时，用户应保证平台依法依政策收用最终用户信息
def paragraph_9906 : Clause :=
  clause 9906 "@9906" "13ea26708e715ba5" [
    express .user .duty .provider [.«保证平台依法依政策收用最终用户信息»] { required := [.«接受政策并集成组件»] }]

-- 升级 · 接受政策并集成组件时，用户应确保升级至符合监管新规最新版
def paragraph_10278 : Clause :=
  clause 10278 "@10278" "4fc713416a4a87cb" [
    express .user .duty .provider [.«确保升级至符合监管新规最新版»]
      { required := [.«接受政策并集成组件»] }] (sources := [9906])

-- 告知 · 接受政策并集成组件时，用户应在自身隐私政策明确使用视频服务
def paragraph_10405 : Clause :=
  clause 10405 "@10405" "c2094ec5ff736afa" [
    express .user .duty .otherUser [.«在自身隐私政策明确使用视频服务»]
      { required := [.«接受政策并集成组件»] }] (sources := [9906])

-- 名称 · 接受政策并集成组件时，用户应填组件名称
def paragraph_10512 : Clause :=
  clause 10512 "@10512" "9cd48089e59cb808" [
    express .user .duty .provider [.«填组件名称»] { required := [.«接受政策并集成组件»] }] (sources := [10405])

-- 类型 · 接受政策并集成组件时，用户应按产品功能填服务类型
def paragraph_10563 : Clause :=
  clause 10563 "@10563" "28bc5a54b10195e1" [
    express .user .duty .provider [.«按产品功能填服务类型»]
      { required := [.«接受政策并集成组件»] }] (sources := [10405])

-- 主体 · 接受政策并集成组件时，用户应按示例填AlibabaCloudComputing
def paragraph_10847 : Clause :=
  clause 10847 "@10847" "66f8d129159fe14d" [
    express .user .duty .provider [.«按示例填AlibabaCloudComputing»]
      { required := [.«接受政策并集成组件»] }] (sources := [10405])

-- 信息 · 接受政策并集成组件时，用户应据实际收集填信息类型
def paragraph_10908 : Clause :=
  clause 10908 "@10908" "606644e19878f163" [
    express .user .duty .provider [.«据实际收集填信息类型»]
      { required := [.«接受政策并集成组件»] }] (sources := [10405])

-- 链接 · 接受政策并集成组件时，用户应列组件隐私政策链接
def paragraph_11066 : Clause :=
  clause 11066 "@11066" "abb3ee517b8076de" [
    express .user .duty .provider [.«列组件隐私政策链接»]
      { required := [.«接受政策并集成组件»] }] (sources := [10405])

-- 延迟 · 接受政策并集成组件时，用户应配置延迟初始化确保用户授权政策后才在具体场景调用
def paragraph_11167 : Clause :=
  clause 11167 "@11167" "132e1a79cd773037" [
    express .user .duty .provider [.«配置延迟初始化确保用户授权政策后才在具体场景调用»]
      { required := [.«接受政策并集成组件»] }] (sources := [9906])

-- 后果 · 用户应遵守集成提示
def paragraph_11333 : Clause :=
  clause 11333 "@11333" "7692194f434505df" [
    express .user .duty .provider [.«遵守集成提示»],
    express .user .liability .provider [.«自担风险及平台损失»]
      { required := [.«不合规使用组件致风险损失»] }] (sources := [9906])

-- 欧盟 · 在欧盟成员国提供服务时，用户应以合同法律正当利益同意等适当基础处理并要求最终用户同意本政策
def paragraph_11540 : Clause :=
  clause 11540 "@11540" "c29ae23775ae3f64" [
    express .user .duty .provider [.«以合同法律正当利益同意等适当基础处理并要求最终用户同意本政策»]
      { required := [.«在欧盟成员国提供服务»] },
    express .user .duty .provider [.«全面处理争议»] { required := [.«在欧盟成员国提供服务», .«所列处理致平台被诉或投诉»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«在欧盟成员国提供服务», .«最终用户主张导致平台损失»] }]

-- 欧盟 · 仅比较代词指向，不能用于美国场景
def paragraph_12664 : Clause :=
  clause 12664 "@12664" "dc7fb93ddb4e11f9" [
    express .otherUser .claim .user [.«依法反对限制访问校正删除及携带»] { required := [.«在欧盟成员国提供服务»] },
    express .otherUser .permission .user [.«随时撤回同意»]
      { required := [.«在欧盟成员国提供服务», .«依最终用户同意处理»] } (reading := .dataSubjectAgreement),
    express .otherUser .permission .user [.«随时撤回同意»]
      { required := [.«在欧盟成员国提供服务», .«依直接客户同意处理»] } (reading := .customerAgreement),
    express .user .permission .provider [.«通过列明工单请求协助»] { required := [.«在欧盟成员国提供服务», .«需要协助行权»] },
    express .provider .duty .user [.«提供协助»] { required := [.«在欧盟成员国提供服务», .«经工单提出行权协助»] },
    express .otherUser .permission .authority [.«向监管投诉»]
      { required := [.«在欧盟成员国提供服务», .«最终用户认为处理违法»] }]

-- 无同意 · 下列免征同意收用按法规标准判断，针对客户或其最终用户
def paragraph_13609 : Clause :=
  clause 13609 "@13609" "669e7b385968a318" [] (reason := "下列免征同意收用按法规标准判断，针对客户或其最终用户")

-- 公共 · 直接涉及公共安全卫生或重大公益时，平台无须收用前取得授权同意
def paragraph_13856 : Clause :=
  clause 13856 "4.A" "5eea664a14be9334" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«直接涉及公共安全卫生或重大公益»] }] (sources := [13609])

-- 紧急 · 原文第一人称，按信息主体阅读并保留指代疑点
def paragraph_13938 : Clause :=
  clause 13938 "4.B" "931e77d6d344b4dc" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«保护本人或他人生命财产等重大权益», .«难获本人同意»] }] (sources := [13609])

-- 自行 · 直接用户自行公开了该信息时，平台无须收用前取得授权同意
def paragraph_14090 : Clause :=
  clause 14090 "4.C" "1e99690b8ccccb83" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«直接用户自行公开了该信息»] }] (sources := [13609])

-- 公开 · 从合法公开披露渠道收集时，平台无须收用前取得授权同意
def paragraph_14195 : Clause :=
  clause 14195 "4.D" "b1a4bc4cb18c77cf" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«从合法公开披露渠道收集»] }] (sources := [13609])

-- 履约 · 应直接用户要求订立履行合同所必需时，平台无须收用前取得授权同意
def paragraph_14393 : Clause :=
  clause 14393 "4.E" "fe1f3e0238bb7322" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«应直接用户要求订立履行合同所必需»] }] (sources := [13609])

-- 安全 · 维护软件及服务安全稳定所必需时，平台无须收用前取得授权同意
def paragraph_14471 : Clause :=
  clause 14471 "4.F" "804bbf6ec299185f" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«维护软件及服务安全稳定所必需»] }] (sources := [13609])

-- 法定 · 法律法规规定的其他情形时，平台无须收用前取得授权同意
def paragraph_14634 : Clause :=
  clause 14634 "4.G" "154cf35e69d28b54" [
    express .provider .noDuty .user [.«收用前取得授权同意»]
      { required := [.«法律法规规定的其他情形»] }] (sources := [13609])

-- 共享 · 合作方保密承诺是独立例外还是共享前提分读
def paragraph_14803 : Clause :=
  clause 14803 "@14803" "09c439c4799fbf4e" [
    express .provider .duty .user [.«对客户信息保密»],
    express .provider .ban .user [.«为第三方营销或非法目的出售出租客户及最终用户信息»],
    express .provider .ban .otherUser [.«向第三方共享最终用户信息»]
      { excluded := [.«权利主体事先授权同意», .«依法或行政司法要求», .«适格知识产权投诉已提且被诉人要求», .«只有共享才能提供服务或处理纠纷», .«关联必要且目的受限»] } (reading := .commitmentOnly),
    express .provider .ban .otherUser [.«向第三方共享最终用户信息»]
      { excluded := [.«权利主体事先授权同意», .«依法或行政司法要求», .«适格知识产权投诉已提且被诉人要求», .«只有共享才能提供服务或处理纠纷», .«关联必要且目的受限», .«合作方签订严格保密协议»] } (reading := .agreementSufficient)]

-- 授权 · 权利主体事先授权同意时，双方对应的效果为属共享例外
def paragraph_15070 : Clause :=
  clause 15070 "(1).A" "94c322a61e7537e3" [
    express .parties .effect .provider [.«属共享例外»]
      { required := [.«权利主体事先授权同意»] }] (sources := [14803])

-- 公权 · 依法或行政司法要求时，双方对应的效果为属共享例外
def paragraph_15159 : Clause :=
  clause 15159 "(1).B" "b981115c6a20ea6c" [
    express .parties .effect .provider [.«属共享例外»]
      { required := [.«依法或行政司法要求»] }] (sources := [14803])

-- 投诉 · 最终用户适格知识产权投诉人且已投诉且被诉人要求时，平台应向被投诉人披露以处理权利纠纷
def paragraph_15277 : Clause :=
  clause 15277 "(1).C" "ce8ba71e05762baf" [
    express .provider .duty .external [.«向被投诉人披露以处理权利纠纷»]
      { required := [.«最终用户适格知识产权投诉人», .«已投诉», .«被诉人要求»] }] (sources := [14803])

-- 必要 · 只有共享才能提供服务或处理纠纷时，双方对应的效果为属共享例外
def paragraph_15503 : Clause :=
  clause 15503 "(1).D" "30bddb947b69f5b9" [
    express .parties .effect .provider [.«属共享例外»]
      { required := [.«只有共享才能提供服务或处理纠纷»] }] (sources := [14803])

-- 保密 · 使用共享伙伴时，平台应与共享伙伴签严格保密协议要求依政策及严格安全措施处理
def paragraph_15645 : Clause :=
  clause 15645 "(1).E" "81233cbbffa1a8c9" [
    express .provider .duty .user [.«与共享伙伴签严格保密协议要求依政策及严格安全措施处理»]
      { required := [.«使用共享伙伴»] }] (sources := [14803])

-- 关联 · 关联必要且目的受限时，平台可能与关联及指定服务商共享必要信息
def paragraph_15828 : Clause :=
  clause 15828 "(1).F" "ce83af767360aa64" [
    express .provider .possibility .user [.«与关联及指定服务商共享必要信息»] { required := [.«关联必要且目的受限»] },
    express .provider .duty .otherUser [.«再次征求最终用户授权同意»]
      { required := [.«关联共享»],
        alternatives := [.«共享最终用户敏感个人信息», .«关联方变更使用处理目的»] }] (sources := [14803])

-- 转让 · 排除最终用户同意或合并收购破产清算涉及转让时，平台不得向第三方转让最终用户个人信息
def paragraph_16214 : Clause :=
  clause 16214 "@16214" "37832470562cb447" [
    express .provider .ban .otherUser [.«向第三方转让最终用户个人信息»]
      { excluded := [.«最终用户同意», .«合并收购破产清算涉及转让»] }]

-- 同意 · 最终用户同意时，双方对应的效果为属转让例外
def paragraph_16299 : Clause :=
  clause 16299 "(2).A" "3614f8681fe911e5" [
    express .parties .effect .provider [.«属转让例外»] { required := [.«最终用户同意»] }] (sources := [16214])

-- 承继 · 合并收购破产清算涉及转让时，平台应要求新持有人继续受本政策约束
def paragraph_16339 : Clause :=
  clause 16339 "(2).B" "435073bce2d6c51b" [
    express .provider .duty .user [.«要求新持有人继续受本政策约束»] { required := [.«合并收购破产清算涉及转让»] },
    express .provider .duty .user [.«要求新持有人重征最终用户授权»]
      { required := [.«合并收购破产清算涉及转让»],
        excluded := [.«新持有人继续受本政策约束»] }] (sources := [16214])

-- 公开 · 排除直接用户明确同意或最终用户明确同意或法律程序诉讼或政府强制要求或紧急且合理判断为保护重要合法权益时，平台不得公开披露最终用户个人信息
def paragraph_16724 : Clause :=
  clause 16724 "@16724" "243c5306852c2d41" [
    express .provider .ban .otherUser [.«公开披露最终用户个人信息»]
      { excluded := [.«直接用户明确同意», .«最终用户明确同意», .«法律程序诉讼或政府强制要求», .«紧急且合理判断为保护重要合法权益»] }]

-- 同意 · 直接用户明确同意或最终用户明确同意时，双方对应的效果为属公开披露例外
def paragraph_16831 : Clause :=
  clause 16831 "(3).A" "5bb58e1d09327b83" [
    express .parties .effect .provider [.«属公开披露例外»]
      { alternatives := [.«直接用户明确同意», .«最终用户明确同意»] }] (sources := [16724])

-- 法律 · 法律程序诉讼或政府强制要求时，平台可能公开披露客户或最终用户个人信息
def paragraph_16882 : Clause :=
  clause 16882 "(3).B" "b9284889aa564e97" [
    express .provider .possibility .user [.«公开披露客户或最终用户个人信息»]
      { required := [.«法律程序诉讼或政府强制要求»] }] (sources := [16724])

-- 紧急 · 紧急且合理判断为保护重要合法权益时，双方对应的效果为属公开披露例外
def paragraph_17077 : Clause :=
  clause 17077 "(3).C" "54e688291c770cd6" [
    express .parties .effect .provider [.«属公开披露例外»]
      { required := [.«紧急且合理判断为保护重要合法权益»] }] (sources := [16724])

-- 措施 · 平台尽力采用行业合理措施防泄毁丢
def paragraph_17285 : Clause :=
  clause 17285 "@17285" "becdcb9cfcfe37b7" [
    express .provider .effort .user [.«采用行业合理措施防泄毁丢»],
    express .provider .duty .user [.«加密安全浏览防攻击访问控制并培训», .«部署访问控制确保仅授权人员访问»]]

-- 管理 · 平台对应的效果为建立围绕数据生命周期的安全管理
def paragraph_18213 : Clause :=
  clause 18213 "@18213" "27aa437ce66b442f" [
    express .provider .effect .user [.«建立围绕数据生命周期的安全管理»]]

-- 存放 · 平台对应的效果为存在非公开环境并用防火墙
def paragraph_18507 : Clause :=
  clause 18507 "@18507" "3952aef3687607af" [
    express .provider .effect .user [.«存在非公开环境并用防火墙»],
    express .provider .possibility .user [.«加密存放», .«仍可能遭未授权访问或误信不实信息»]]

-- 事件 · 个人信息安全事件时，平台应依法告知客户或最终用户情况影响处置建议补救、通过邮件电话推送等通知双方
def paragraph_19157 : Clause :=
  clause 19157 "@19157" "69d542148d4865e5" [
    express .provider .duty .user [.«依法告知客户或最终用户情况影响处置建议补救», .«通过邮件电话推送等通知双方»]
      { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] },
    express .provider .duty .authority [.«按监管要求上报处置情况»] { required := [.«个人信息安全事件»] }]

-- 留存 · 平台应采取合理可行措施避免收集无关个人信息
def paragraph_19980 : Clause :=
  clause 19980 "@19980" "c5d5c76012f5e697" [
    express .provider .duty .user [.«采取合理可行措施避免收集无关个人信息»],
    express .provider .duty .user [.«仅保留客户及最终用户信息至目的所需期限»] { excluded := [.«法律强制留存»] }]

-- 目的 · 平台对应的效果为考虑服务目的记录及业务所需
def paragraph_20350 : Clause :=
  clause 20350 "A" "86e27a652492c45a" [
    express .provider .effect .user [.«考虑服务目的记录及业务所需»]] (sources := [19980])

-- 质量 · 平台对应的效果为考虑服务安全质量
def paragraph_20499 : Clause :=
  clause 20499 "B" "4b7fcbf8f991fdf8" [
    express .provider .effect .user [.«考虑服务安全质量»]] (sources := [19980])

-- 同意 · 平台对应的效果为考虑是否同意更长留存
def paragraph_20566 : Clause :=
  clause 20566 "C" "a0fefc1e4f10d211" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [19980])

-- 约定 · 平台对应的效果为考虑保留期限特殊约定
def paragraph_20616 : Clause :=
  clause 20616 "D" "1036586f9d6f7018" [
    express .provider .effect .user [.«考虑保留期限特殊约定»]] (sources := [19980])

-- 超期 · 超出保留期限时，平台应依法删除或匿名化个人信息
def paragraph_20686 : Clause :=
  clause 20686 "@20686" "57e4e828869691ed" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期限»] }]

-- 保护 · 平台尽力保护查阅访问修改删除等信息管理权
def paragraph_20912 : Clause :=
  clause 20912 "@20912" "e01bc893b95f482d" [
    express .provider .effort .user [.«保护查阅访问修改删除等信息管理权»]]

-- 查询 · 平台尽力使直接客户可审阅更正补充
def paragraph_21263 : Clause :=
  clause 21263 "@21263" "8584cbde7e44e819" [
    express .provider .effort .user [.«使直接客户可审阅更正补充»],
    express .user .permission .provider [.«登录网站账号操作»],
    express .user .permission .provider [.«依政策联系方式求助»] { required := [.«无法在账号页操作»] },
    express .provider .duty .user [.«协助处理»] { required := [.«无法在账号页操作», .«已联系平台»] }]

-- 删除 · 用户可登录网站操作删除
def paragraph_21696 : Clause :=
  clause 21696 "@21696" "8c49f98c1813afcf" [
    express .user .permission .provider [.«登录网站操作删除»],
    express .user .permission .provider [.«通过政策联系方式要求删除所供信息»] { required := [.«无法在账号页操作»] },
    express .provider .possibility .user [.«要求核验身份»] { required := [.«删除相关信息»] },
    express .provider .duty .user [.«删除个人信息»] { required := [.«已响应删除请求»], excluded := [.«依法需保留»] }]

-- 注销 · 不愿继续使用时，用户可联系申请注销
def paragraph_22248 : Clause :=
  clause 22248 "@22248" "58b03c12dc12d858" [
    express .user .permission .provider [.«联系申请注销»] { required := [.«不愿继续使用»] },
    express .provider .effect .user [.«通常十五个工作日内回应»] { required := [.«注销申请»] },
    express .provider .duty .user [.«核验身份并处理»] { required := [.«注销申请»] },
    express .user .duty .provider [.«提交充分有效身份资料»] { required := [.«注销申请»] },
    express .provider .duty .user [.«停止服务»] { required := [.«已注销账号»] },
    express .user .permission .provider [.«另提删除申请»] { required := [.«已注销账号»] }]

-- 副本 · 用户可请求索取个人信息副本
def paragraph_22878 : Clause :=
  clause 22878 "C.D" "b2b3b8300fda0609" [
    express .user .claim .provider [.«索取个人信息副本»],
    express .provider .permission .user [.«按要求直接传副本至指定第三方»] { required := [.«技术可行», .«请求直传»] }]

-- 最终 · 需个人信息副本时，其他用户可向视频服务方请求个人信息副本
def paragraph_23210 : Clause :=
  clause 23210 "@23210" "184d5d696ff78726" [
    express .otherUser .permission .provider [.«向视频服务方请求个人信息副本»] { required := [.«需个人信息副本»] },
    express .provider .duty .otherUser [.«返还最终用户个人信息副本»]
      { required := [.«最终用户请求副本», .«已完成最终用户身份核验»] }]

-- 撤回 · 用户可联系撤回同意
def paragraph_23458 : Clause :=
  clause 23458 "@23458" "a9b8dd5ad9dcde12" [
    express .user .permission .provider [.«联系撤回同意»],
    express .provider .ban .user [.«后续收用相应个人信息»] { required := [.«撤回同意»] },
    express .provider .effect .user [.«对应功能服务无法继续»] { alternatives := [.«撤回同意», .«撤回授权»] },
    express .parties .effect .provider [.«不影响此前授权处理»] { required := [.«撤回同意»] }]

-- 路径 · 以下向非直接客户的最终用户提出建议
def paragraph_24188 : Clause :=
  clause 24188 "E(2)" "d3bf8fec02a5c95a" [] (reason := "以下向非直接客户的最终用户提出建议")

-- 转送 · 非直接客户最终用户时，其他用户被建议向应用提供者发送个人信息请求
def paragraph_24307 : Clause :=
  clause 24307 "@24307" "6dca7dede8d2cb70" [
    express .otherUser .advice .external [.«向应用提供者发送个人信息请求»] { required := [.«非直接客户最终用户»] },
    express .provider .duty .otherUser [.«积极配合响应»]
      { required := [.«收到应用提供者转来请求», .«已核真合法»] }] (sources := [24188])
    (needs := ["应用程序提供商隐私政策"])

-- 反馈 · 平台可能处理前要求核验身份
def paragraph_24745 : Clause :=
  clause 24745 "@24745" "a8c7c9d6e78d979a" [
    express .provider .possibility .user [.«处理前要求核验身份»],
    express .user .possibility .provider [.«需书面请求或其他身份证明»],
    express .provider .duty .user [.«收到并核验身份后十五日内反馈»] { required := [.«收到本节请求», .«已验证用户身份»] }]

-- 费用 · 合理请求，排除多次重复超限时，平台对应的效果为原则上不收费
def paragraph_25034 : Clause :=
  clause 25034 "@25034" "fa3ec49f244ea306" [
    express .provider .effect .user [.«原则上不收费»] { required := [.«合理请求»], excluded := [.«多次重复超限»] },
    express .provider .power .user [.«酌情收费»] { required := [.«多次重复超限»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«非本人直接相关信息», .«无理由重复申请», .«需过多技术手段», .«危及他人合法权益», .«不切实际»] }]

-- 限制 · 下列为无法响应的事由，和酌情拒绝区分
def paragraph_25547 : Clause :=
  clause 25547 "@25547" "c3316af8d7c19911" [] (reason := "下列为无法响应的事由，和酌情拒绝区分")

-- 义务 · 与履行法定义务相关时，平台对应的效果为无法响应请求
def paragraph_25679 : Clause :=
  clause 25679 "(3).A@25679" "a29cc60b07e45612" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«与履行法定义务相关»] }] (sources := [25547])

-- 国安 · 直接涉及国家国防安全时，平台对应的效果为无法响应请求
def paragraph_25763 : Clause :=
  clause 25763 "(3).B@25763" "c31b0fd371c79469" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及国家国防安全»] }] (sources := [25547])

-- 公益 · 直接涉及公共安全公共卫生重大公益时，平台对应的效果为无法响应请求
def paragraph_25840 : Clause :=
  clause 25840 "(3).C@25840" "bdbf360d80c31aaa" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及公共安全公共卫生重大公益»] }] (sources := [25547])

-- 刑事 · 直接涉及刑事侦查起诉审判执行时，平台对应的效果为无法响应请求
def paragraph_25921 : Clause :=
  clause 25921 "(3).D" "7948afc188ece952" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及刑事侦查起诉审判执行»] }] (sources := [25547])

-- 恶意 · 充分证据证明恶意或权利滥用时，平台对应的效果为无法响应请求
def paragraph_26036 : Clause :=
  clause 26036 "(3).E" "f34a366c6f1e6279" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«充分证据证明恶意或权利滥用»] }] (sources := [25547])

-- 紧急 · 第一人称待核，按信息主体解
def paragraph_26147 : Clause :=
  clause 26147 "(3).F" "295b90282f20b203" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«维护重大生命财产等权益», .«很难获得本人同意»] }] (sources := [25547])

-- 严损 · 响应将严重损害个人或组织合法权益时，平台对应的效果为无法响应请求
def paragraph_26368 : Clause :=
  clause 26368 "(3).G" "2501ae9174917398" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«响应将严重损害个人或组织合法权益»] }] (sources := [25547])

-- 秘密 · 涉及商业秘密时，平台对应的效果为无法响应请求
def paragraph_26508 : Clause :=
  clause 26508 "(3).H" "6f0d0a011f20ad3b" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉及商业秘密»] }] (sources := [25547])

-- 未成年 · 平台对应的效果为不接受未成年人注册为直接用户
def paragraph_26573 : Clause :=
  clause 26573 "@26573" "273fc40eb80c1811" [
    express .provider .effect .user [.«不接受未成年人注册为直接用户»]]

-- 应用 · 面向不满十四周岁开发时，用户应确保注册使用均获监护人同意并依政策告知、遵守未成年类应用审核指南
def paragraph_26702 : Clause :=
  clause 26702 "@26702" "6259378fb035c14a" [
    express .user .duty .provider [.«确保注册使用均获监护人同意并依政策告知», .«遵守未成年类应用审核指南»]
      { required := [.«面向不满十四周岁开发»] }]
    (needs := ["相关应用市场审核要求"])

-- 监护 · 平台对应的效果为难主动识别未成年信息
def paragraph_27216 : Clause :=
  clause 27216 "@27216" "e978fa26adf1a016" [
    express .provider .effect .user [.«难主动识别未成年信息»],
    express .guardian .permission .provider [.«联系申请删除»] { required := [.«监护人发现未授权收集»] },
    express .provider .duty .user [.«主动删除»] { required := [.«自行发现未授权收集未成年人信息»] }]

-- 出境 · 使用服务时，平台应中国境内存储客户数据
def paragraph_27702 : Clause :=
  clause 27702 "@27702" "cee8ce17c535d806" [
    express .provider .duty .user [.«中国境内存储客户数据»] { required := [.«使用服务»] },
    express .user .advice .provider [.«仅在中国大陆使用视频服务»],
    express .user .duty .provider [.«遵守跨境传输转移法律»] { required := [.«大陆以外使用视频服务»] },
    express .user .liability .provider [.«自负全部风险»] { required := [.«大陆以外使用视频服务»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«大陆以外使用视频服务致平台损失»] }]

-- 非接受 · 最终用户未接受政策所致时，用户承担的责任为自担风险后果
def paragraph_28383 : Clause :=
  clause 28383 "@28383" "7c90a6a93a4d73dd" [
    express .user .liability .provider [.«自担风险后果»] { required := [.«最终用户未接受政策所致»] },
    express .user .duty .provider [.«全面解决»] { required := [.«因最终用户未接受政策致平台诉请投诉处罚等»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«最终用户未接受政策致平台损失»] }]

-- 欧盟 · 在欧盟提供服务时，平台可能需将最终用户个人数据转出欧盟
def paragraph_28744 : Clause :=
  clause 28744 "@28744" "0fb74aecbd114db2" [
    express .provider .possibility .user [.«需将最终用户个人数据转出欧盟»] { required := [.«在欧盟提供服务»] },
    express .provider .duty .user [.«确保保密和标准合同等措施执行»] { required := [.«在欧盟提供服务», .«作为数据接收者»] }]

-- 更新 · 平台可能适时调整政策
def paragraph_29240 : Clause :=
  clause 29240 "@29240" "5691e11a02a9879a" [
    express .provider .possibility .user [.«适时调整政策»],
    express .provider .duty .user [.«网站公布并标注更新时间»] { required := [.«政策更新»] },
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«明确同意»] },
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 下列为重大变更例举
def paragraph_29689 : Clause :=
  clause 29689 "@29689" "7b9f58a6bfa76db0" [] (reason := "下列为重大变更例举")

-- 模式 · 服务模式重大变化时，平台对应的效果为属重大变更
def paragraph_29771 : Clause :=
  clause 29771 "A@29771" "73b3819e2d0ec7a4" [
    express .provider .effect .user [.«属重大变更»] { required := [.«服务模式重大变化»] }] (sources := [29689])

-- 控制 · 控制权组织架构等重大变化时，平台对应的效果为属重大变更
def paragraph_29906 : Clause :=
  clause 29906 "B@29906" "c239fe4c3fb465e3" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«控制权组织架构等重大变化»] }] (sources := [29689])

-- 对象 · 共享转让公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_30090 : Clause :=
  clause 30090 "C@30090" "0f69687c5e53fca9" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享转让公开主要对象变化»] }] (sources := [29689])

-- 权利 · 个人信息权利及行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_30184 : Clause :=
  clause 30184 "D@30184" "2ff569b2344fba6f" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利及行使方式重大变化»] }] (sources := [29689])

-- 渠道 · 责任部门联系方式及投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_30322 : Clause :=
  clause 30322 "E" "188123d0244d35a6" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«责任部门联系方式及投诉渠道变化»] }] (sources := [29689])

-- 评估 · 评估报告表明高风险时，平台对应的效果为属重大变更
def paragraph_30460 : Clause :=
  clause 30460 "F" "976f08345069f5f7" [
    express .provider .effect .user [.«属重大变更»] { required := [.«评估报告表明高风险»] }] (sources := [29689])

-- 存档 · 平台应在专页存档旧版供查阅
def paragraph_30563 : Clause :=
  clause 30563 "@30563" "593d0a2569743ccc" [
    express .provider .duty .user [.«在专页存档旧版供查阅»]]

-- 联系 · 用户可登录账号经客服工单或联系个人信息保护负责人邮箱
def paragraph_30696 : Clause :=
  clause 30696 "@30696" "5a2731d75f274f15" [
    express .user .permission .provider [.«登录账号经客服工单或联系个人信息保护负责人邮箱»],
    express .provider .duty .user [.«收到咨询后十五个工作日内回复»] { required := [.«收到咨询»] }]

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_31107 : Clause :=
  clause 31107 "@31107" "ef381bcbab03346b" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意回复»] }]

-- 中文 · 与中文版本不一致时，平台适用顺序为中文版本优先
def paragraph_31378 : Clause :=
  clause 31378 "@31378" "7b13c95e0444c951" [
    express .provider .priority .user [.«中文版本优先»]
      { required := [.«与中文版本不一致»] }
      (takesPriority := ["末尾说明"])]
    (needs := ["末尾说明", "阿里云视频服务中文隐私权政策@ACVZ"])

def agreement : Agreement where
  version := "alibaba-alibabacloud-videoprivacy-us-bd9a66c8a28a8fd0"
  operator := "Aliyun Computing Co., Ltd.。用户为直接客户，其他用户为其产品最终用户。政策说明示中文优先"
  clauses := [
    paragraph_82, paragraph_763, paragraph_1130, paragraph_1555,
    paragraph_1951, paragraph_2585, paragraph_2960, paragraph_3220,
    paragraph_3475, paragraph_3638, paragraph_3722, paragraph_4028,
    paragraph_4066, paragraph_4170, paragraph_4197, paragraph_4224,
    paragraph_4245, paragraph_4263, paragraph_4268, paragraph_4402,
    paragraph_4454, paragraph_4470, paragraph_4523, paragraph_4575,
    paragraph_4586, paragraph_4680, paragraph_4797, paragraph_4809,
    paragraph_4848, paragraph_4867, paragraph_4888, paragraph_4946,
    paragraph_4965, paragraph_5190, paragraph_5206, paragraph_5224,
    paragraph_5247, paragraph_5275, paragraph_5318, paragraph_5350,
    paragraph_5390, paragraph_5421, paragraph_5462, paragraph_5499,
    paragraph_5530, paragraph_5559, paragraph_5591, paragraph_5620,
    paragraph_5698, paragraph_5719, paragraph_5761, paragraph_5781,
    paragraph_5820, paragraph_5856, paragraph_5892, paragraph_5935,
    paragraph_6218, paragraph_6244, paragraph_6264, paragraph_6326,
    paragraph_6356, paragraph_6375, paragraph_6430, paragraph_6471,
    paragraph_6490, paragraph_6581, paragraph_6610, paragraph_6647,
    paragraph_6682, paragraph_6701, paragraph_6762, paragraph_6810,
    paragraph_6829, paragraph_7019, paragraph_7035, paragraph_7053,
    paragraph_7076, paragraph_7105, paragraph_7156, paragraph_7265,
    paragraph_7290, paragraph_7333, paragraph_7414, paragraph_7430,
    paragraph_7448, paragraph_7471, paragraph_7480, paragraph_7501,
    paragraph_7622, paragraph_7639, paragraph_7660, paragraph_7817,
    paragraph_7828, paragraph_7837, paragraph_7924, paragraph_7938,
    paragraph_7949, paragraph_8078, paragraph_8555, paragraph_8995,
    paragraph_9346, paragraph_9906, paragraph_10278, paragraph_10405,
    paragraph_10512, paragraph_10563, paragraph_10847, paragraph_10908,
    paragraph_11066, paragraph_11167, paragraph_11333, paragraph_11540,
    paragraph_12664, paragraph_13609, paragraph_13856, paragraph_13938,
    paragraph_14090, paragraph_14195, paragraph_14393, paragraph_14471,
    paragraph_14634, paragraph_14803, paragraph_15070, paragraph_15159,
    paragraph_15277, paragraph_15503, paragraph_15645, paragraph_15828,
    paragraph_16214, paragraph_16299, paragraph_16339, paragraph_16724,
    paragraph_16831, paragraph_16882, paragraph_17077, paragraph_17285,
    paragraph_18213, paragraph_18507, paragraph_19157, paragraph_19980,
    paragraph_20350, paragraph_20499, paragraph_20566, paragraph_20616,
    paragraph_20686, paragraph_20912, paragraph_21263, paragraph_21696,
    paragraph_22248, paragraph_22878, paragraph_23210, paragraph_23458,
    paragraph_24188, paragraph_24307, paragraph_24745, paragraph_25034,
    paragraph_25547, paragraph_25679, paragraph_25763, paragraph_25840,
    paragraph_25921, paragraph_26036, paragraph_26147, paragraph_26368,
    paragraph_26508, paragraph_26573, paragraph_26702, paragraph_27216,
    paragraph_27702, paragraph_28383, paragraph_28744, paragraph_29240,
    paragraph_29689, paragraph_29771, paragraph_29906, paragraph_30090,
    paragraph_30184, paragraph_30322, paragraph_30460, paragraph_30563,
    paragraph_30696, paragraph_31107, paragraph_31378]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.VideoPrivacy.Updated20250823Hbd9a66c8
