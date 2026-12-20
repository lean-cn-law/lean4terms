import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.US.Privacy.Effective20260102Hc66007c0

open Lean4Terms.Agreements

-- 日期 · 页首明确境外政策的生效日期，另列更新日
def paragraph_147 : Clause :=
  clause 147 "@147" "61f990b3e6d9541a" [] (reason := "页首明确境外政策的生效日期，另列更新日")

-- 保护 · 平台应按法律法规采取相应安全保护措施
def paragraph_212 : Clause :=
  clause 212 "@212" "291443e4e2380f5c" [
    express .provider .duty .user [.«按法律法规采取相应安全保护措施»],
    express .provider .effort .user [.«保护个人信息安全可控»]]

-- 范围 · 用户应先细读理解同意再使用
def paragraph_966 : Clause :=
  clause 966 "@966" "c7bd6829c7de8b6a" [
    express .user .duty .provider [.«先细读理解同意再使用»],
    express .parties .effect .provider [.«适用本境外政策»] { required := [.«所在地在中国境外含港澳台»] },
    express .provider .possibility .user [.«特定场景另说明收集目的范围使用方式»],
    express .parties .effect .provider [.«即时告知和更新说明并入同效»],
    express .user .permission .provider [.«按文末方式联系»]] (needs := ["即时告知和功能更新说明"])

-- 同意 · 同意本隐私政策时，用户对应的效果为理解相应功能和必要资料并授权必要收用、未因此单独同意附加或非必要处理
def paragraph_1948 : Clause :=
  clause 1948 "@1948" "8832e33ae1916dc5" [
    express .user .effect .provider [.«理解相应功能和必要资料并授权必要收用», .«未因此单独同意附加或非必要处理»]
      { required := [.«同意本隐私政策»] },
    express .provider .duty .user [.«另行征求同意»]
      { required := [.«实际使用所涉功能»],
        alternatives := [.«启用附加功能», .«超必要处理», .«敏感个人信息处理»] },
    express .user .effect .provider [.«不影响基本功能»] { alternatives := [.«拒绝附加功能», .«拒绝非必要收集»] }]

-- 目录 · 介绍下列九部分及附录
def paragraph_3004 : Clause :=
  clause 3004 "@3004" "9517635ef958d305" [] (reason := "介绍下列九部分及附录")

-- 范围 · 排除产品另设隐私政策时，平台对应的效果为适用网站应用小程序接口开发包后台系统及终端等
def paragraph_3503 : Clause :=
  clause 3503 "@3503" "6664ad0777150135" [
    express .provider .effect .user [.«适用网站应用小程序接口开发包后台系统及终端等»] { excluded := [.«产品另设隐私政策»] },
    express .provider .priority .user [.«适用对应隐私政策»]
      { required := [.«产品另设隐私政策»] }
      (takesPriority := ["基本政策"])]
    (needs := ["基本政策"])

-- 差异 · 因版本设备地区不提供相应功能时，双方对应的效果为相应条款及信息处理不适用
def paragraph_4232 : Clause :=
  clause 4232 "@4232" "9950dcd12b6a492d" [
    express .parties .effect .provider [.«相应条款及信息处理不适用»] { required := [.«因版本设备地区不提供相应功能»] }]

-- 地区 · 所在地在中国境外含港澳台时，用户可境外使用含非中粤语模式
def paragraph_4535 : Clause :=
  clause 4535 "@4535" "ff31b62536b892fc" [
    express .user .permission .provider [.«境外使用含非中粤语模式»] { required := [.«所在地在中国境外含港澳台»] },
    express .user .permission .provider [.«使用中文和粤语服务»] { required := [.«港澳台用户»] },
    express .provider .effect .user [.«按下载渠道位置手机号主动申报等识别地区»]]

-- 外部 · 使用第三方服务时，双方对应的效果为第三方服务不在此政策范围且适用其信息规则
def paragraph_5119 : Clause :=
  clause 5119 "@5119" "08920b4945b7ca51" [
    express .parties .effect .provider [.«第三方服务不在此政策范围且适用其信息规则»] { required := [.«使用第三方服务»] },
    express .provider .duty .user [.«服务页明示第三方»] { required := [.«使用第三方服务»] },
    express .user .advice .provider [.«事先了解确认隐私保护»]
      { required := [.«使用第三方服务»] }]
    (needs := ["第三方个人信息规则"])

-- 选择 · 为实现基本功能或为履行法定义务时，用户应授权必要信息收用
def paragraph_5725 : Clause :=
  clause 5725 "@5725" "915362f5695d0206" [
    express .user .duty .provider [.«授权必要信息收用»] { alternatives := [.«为实现基本功能», .«为履行法定义务»] },
    express .user .possibility .provider [.«无法正常使用»] { required := [.«拒绝必要信息»] },
    express .user .power .provider [.«单独选择是否同意收用非必要信息»],
    express .user .effect .provider [.«不影响基本功能»] { required := [.«拒绝非必要信息»] },
    express .user .possibility .provider [.«效果受限»] { required := [.«拒绝非必要信息»] }]

-- 场景 · 引出基本功能收集使用
def paragraph_6307 : Clause :=
  clause 6307 "@6307" "18795de4a30b11fe" [] (reason := "引出基本功能收集使用")

-- 定位 · 使用位置服务时，平台对应的效果为为定位收用动态位置及网络卫星设备传感等数据
def paragraph_6477 : Clause :=
  clause 6477 "@6477" "0af1b4f3e2aee623" [
    express .provider .effect .user [.«为定位收用动态位置及网络卫星设备传感等数据»] { required := [.«使用位置服务»] }]

-- 导航 · 使用导航路线规划等时，平台对应的效果为必要收集起终点规划线路位置并用终点作地点标记
def paragraph_6965 : Clause :=
  clause 6965 "1(1)" "5895b0e81e7ec25e" [
    express .provider .effect .user [.«必要收集起终点规划线路位置并用终点作地点标记»] { required := [.«使用导航路线规划等»] }]

-- 定位 · 使用定位时，平台对应的效果为必要收集设备动态位置及其他日志
def paragraph_7403 : Clause :=
  clause 7403 "1(2)" "93613e5423af3f0f" [
    express .provider .effect .user [.«必要收集设备动态位置及其他日志»] { required := [.«使用定位»] }]

-- 常去 · 用户可设置修改删除常去地点、云端上传同步同一账号的常去地点、选择推测常去地点路线
def paragraph_7595 : Clause :=
  clause 7595 "1(3)" "0a4e55a28f6ad7e7" [
    express .user .permission .provider [.«设置修改删除常去地点», .«云端上传同步同一账号的常去地点», .«选择推测常去地点路线»],
    express .provider .effect .user [.«按导航位置历史推测常去地点路线属非必要»] { required := [.«开启推测»] }]

-- 路况 · 为实时预测和智能交通时，平台对应的效果为统计分析位置以判断路况供出行参考
def paragraph_8309 : Clause :=
  clause 8309 "1(4)" "f1f6ac1ba0b94dc0" [
    express .provider .effect .user [.«统计分析位置以判断路况供出行参考»] { required := [.«为实时预测和智能交通»] }]

-- 音乐 · 导航中听歌且登录第三方账号时，平台对应的效果为从第三方取得账号资料会员歌单音乐等非必要数据
def paragraph_8737 : Clause :=
  clause 8737 "1(5)" "e99e1df8a1d8d757" [
    express .provider .effect .user [.«从第三方取得账号资料会员歌单音乐等非必要数据»]
      { required := [.«导航中听歌», .«登录第三方账号»] }]

-- 权限 · 使用位置服务时，用户应开位置权限
def paragraph_9072 : Clause :=
  clause 9072 "@9072" "7f3ea270aaeca694" [
    express .user .duty .provider [.«开位置权限»] { required := [.«使用位置服务»] },
    express .user .duty .provider [.«另开存储相机»] { required := [.«步行导航»] },
    express .user .duty .provider [.«另开麦克风»] { required := [.«语音交互»] },
    express .user .permission .provider [.«经系统关闭权限»],
    express .user .possibility .provider [.«无法获得对应功能或效果»] { required := [.«关闭相关权限»] }]

-- 浏览 · 基于位置浏览地图兴趣点生活信息时，平台对应的效果为必要收集位置浏览点击设备标识参数系统及日志
def paragraph_9482 : Clause :=
  clause 9482 "2(1)" "bd16ddc3154fed95" [
    express .provider .effect .user [.«必要收集位置浏览点击设备标识参数系统及日志»] { required := [.«基于位置浏览地图兴趣点生活信息»] }]

-- 收藏 · 用户可免登录用默认收藏夹保存地点
def paragraph_9958 : Clause :=
  clause 9958 "2(2)" "84eda5ac14649cdc" [
    express .user .permission .provider [.«免登录用默认收藏夹保存地点»],
    express .user .duty .provider [.«登录高德账号»] { required := [.«自定义收藏夹»] },
    express .provider .effect .user [.«必要收集所记发布的图文地点及日志»] { required := [.«自定义收藏夹»] },
    express .provider .possibility .user [.«以指南形式公开收藏用户名头像»] { required := [.«经同意展示指南»] },
    express .user .duty .provider [.«授权相册»] { required := [.«通过照片选点»] },
    express .provider .effect .user [.«取所选照片拍摄位置属非必要»] { required := [.«通过照片选点»] },
    express .provider .ban .user [.«保存照片信息»] { required := [.«通过照片选点»] }]

-- 搜索 · 使用搜索时，平台对应的效果为自动记录关键词唤醒后语音历史位置浏览点击标识和日志
def paragraph_10864 : Clause :=
  clause 10864 "@10864" "9d27423adc0823ca" [
    express .provider .effect .user [.«自动记录关键词唤醒后语音历史位置浏览点击标识和日志»] { required := [.«使用搜索»] }]

-- 语音 · 语音搜索时，用户应开启麦克风权限
def paragraph_11261 : Clause :=
  clause 11261 "@11261" "625d98c16956274d" [
    express .user .duty .provider [.«开启麦克风权限»] { required := [.«语音搜索»] },
    express .user .permission .provider [.«经系统关闭权限»],
    express .user .possibility .provider [.«无法获得对应功能或效果»] { required := [.«关闭相关权限»] }]

-- 共建 · 用户可提交更新反馈或报错、授权相机照片视频存储、经系统关闭照片定位
def paragraph_11565 : Clause :=
  clause 11565 "@11565" "4f39d20af63e92cb" [
    express .user .permission .provider [.«提交更新反馈或报错», .«授权相机照片视频存储», .«经系统关闭照片定位»],
    express .user .permission .provider [.«反馈地点路况等»] { required := [.«登录高德账号后»] },
    express .provider .effect .user [.«必要收集反馈图文语音位置手机号及日志等»] { required := [.«参与地图共建»] },
    express .provider .effect .user [.«上传图片含位置»] { required := [.«上传图片», .«相机或照片有定位权限»] },
    express .provider .possibility .user [.«据位置收藏搜索导航推送待反馈信息»]]

-- 通知 · 平台可能自行或经授权第三方按登记信息经短信电话邮件应用等通知核验调研争议促销
def paragraph_12813 : Clause :=
  clause 12813 "@12813" "caa14f078b787e11" [
    express .provider .possibility .user [.«自行或经授权第三方按登记信息经短信电话邮件应用等通知核验调研争议促销»],
    express .user .power .provider [.«隐私管理短信或联系退订商业信息», .«跳过关闭弹窗», .«设备或应用设置通知及消息免打扰»]]

-- 分享 · 用户可组件分享自有收藏标记的位置路线地图信息
def paragraph_14152 : Clause :=
  clause 14152 "2(1)@14152" "ea699e653c5fecce" [
    express .user .permission .provider [.«组件分享自有收藏标记的位置路线地图信息»],
    express .provider .possibility .user [.«收集分享历史关系和日志»] { required := [.«使用分享功能»] }]

-- 口令 · 使用分享口令时，平台对应的效果为调用剪贴板
def paragraph_14453 : Clause :=
  clause 14453 "2(2)@14453" "1be757e8b4657240" [
    express .provider .effect .user [.«调用剪贴板»] { required := [.«使用分享口令»] },
    express .user .power .provider [.«关闭剪贴板使用»],
    express .user .effect .provider [.«不能正常用口令»] { required := [.«关闭剪贴板»] }]

-- 互动 · 使用创新广告交互时，平台对应的效果为调加速度传感器判断运动且称单独数据不涉位置不能结合识人
def paragraph_14709 : Clause :=
  clause 14709 "2(3)" "e44bb978baf39907" [
    express .provider .effect .user [.«调加速度传感器判断运动且称单独数据不涉位置不能结合识人»] { required := [.«使用创新广告交互»] }]

-- 他人 · 发布分享含他人个人信息时，用户应事先征得权利人同意
def paragraph_15044 : Clause :=
  clause 15044 "2(4)" "2509d8bf2993b38c" [
    express .user .duty .provider [.«事先征得权利人同意»] { required := [.«发布分享含他人个人信息»] },
    express .user .duty .provider [.«另得监护人同意»] { required := [.«公开发布儿童个人信息»] },
    express .otherUser .claim .provider [.«要求更正删除»] { required := [.«涉及本人信息»] },
    express .guardian .claim .provider [.«要求更正删除»] { required := [.«涉及监护儿童信息»] }]

-- 客服 · 联系咨询投诉举报或申请处理时，平台可能要求提供必要个人信息核验、用账号订单日志核查
def paragraph_15609 : Clause :=
  clause 15609 "1" "14d13d771bf0018f" [
    express .provider .possibility .user [.«要求提供必要个人信息核验», .«用账号订单日志核查»]
      { required := [.«联系咨询投诉举报或申请处理»] }]

-- 记录 · 为联系解决或记录客服事项时，平台可能自存或委托保存通话沟通账号订单证据及联系方式等
def paragraph_16149 : Clause :=
  clause 16149 "2" "09416f5d98672907" [
    express .provider .possibility .user [.«自存或委托保存通话沟通账号订单证据及联系方式等»]
      { required := [.«为联系解决或记录客服事项»] }]

-- 联系 · 合理提供改进服务所需时，平台可能按注册登录号码主动联系、使用软件界面活动记录客服信息问卷等
def paragraph_16450 : Clause :=
  clause 16450 "3" "7428f5302729b64e" [
    express .provider .possibility .user [.«按注册登录号码主动联系», .«使用软件界面活动记录客服信息问卷等»]
      { required := [.«合理提供改进服务所需»] }]

-- 安全 · 平台对应的效果为为安全及识别违规收集信息
def paragraph_16942 : Clause :=
  clause 16942 "@16942" "6bd942825c3bc484" [
    express .provider .effect .user [.«为安全及识别违规收集信息»],
    express .provider .possibility .user [.«收集设备标识应用系统网络重力传感及运营商信息», .«整合账号日志授权和共享资料评估风险核验防范依法记录等»]
      { required := [.«为安全风控识别违规»] }]

-- 权限 · 平台可能按功能所需和实开权限申请
def paragraph_18439 : Clause :=
  clause 18439 "1@18439" "29c616293863645e" [
    express .provider .possibility .user [.«按功能所需和实开权限申请»],
    express .user .power .provider [.«查看并选择开关部分或全部权限»],
    express .user .effect .provider [.«授权为对应服务收用相关信息»] { required := [.«开启权限»] },
    express .user .effect .provider [.«撤销对应授权且无法使用相应服务»] { required := [.«关闭权限»] },
    express .provider .duty .user [.«不再依该权限继续收用»] { required := [.«关闭权限»] },
    express .parties .effect .provider [.«不影响此前依授权收用»] { required := [.«关闭权限»] }]

-- 系统 · 用户被建议按设备系统指引操作
def paragraph_19387 : Clause :=
  clause 19387 "2@19387" "1e69393bd1b0623d" [
    express .user .advice .provider [.«按设备系统指引操作»],
    express .external .possibility .provider [.«同时开放其他权限»] { required := [.«必要信息授权»] },
    express .provider .effect .user [.«无法手动或自动关闭系统授权»]]

-- 说明 · 用户可查阅权限申请与使用说明
def paragraph_19693 : Clause :=
  clause 19693 "2@19693" "cb48c8c6a69239ee" [
    express .user .permission .provider [.«查阅权限申请与使用说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 标识 · 使用服务时，平台可能发送标识收存访问信息用于安全效率免重复操作
def paragraph_19823 : Clause :=
  clause 19823 "@19823" "ebc96df85b453b43" [
    express .provider .possibility .user [.«发送标识收存访问信息用于安全效率免重复操作»] { required := [.«使用服务»] },
    express .provider .ban .user [.«超政策目的用Cookie»]]

-- 拒绝 · 平台可能用Cookie展示信息功能分析及优化广告体验
def paragraph_20501 : Clause :=
  clause 20501 "@20501" "b378fff867236628" [
    express .provider .possibility .user [.«用Cookie展示信息功能分析及优化广告体验»],
    express .user .power .provider [.«清除或调整拒收Cookie»],
    express .user .possibility .provider [.«无法使用依赖功能»] { required := [.«修改Cookie设置»] }]

-- 特征 · 平台可自行或委托汇聚设备网络运营商及授权信息形成兴趣习惯特征
def paragraph_21030 : Clause :=
  clause 21030 "1@21030" "fac0daabb96c6efd" [
    express .provider .permission .user [.«自行或委托汇聚设备网络运营商及授权信息形成兴趣习惯特征»],
    express .provider .possibility .user [.«跨设备产品关联设备电话与账号等»] { required := [.«为一致体验»] },
    express .provider .duty .user [.«保障聚合数据安全并不含直接可识别信息»] { required := [.«汇聚信息»] }]

-- 目的 · 引出信息和技术的四类用途
def paragraph_22161 : Clause :=
  clause 22161 "1@22161" "42aaec9ea2ac8963" [] (reason := "引出信息和技术的四类用途")

-- 自动 · 自动决策时，平台可能推送个性化展示营销排序或定制搜索
def paragraph_22238 : Clause :=
  clause 22238 "1(1)@22238" "1da1f8274249a135" [
    express .provider .possibility .user [.«推送个性化展示营销排序或定制搜索»]
      { required := [.«自动决策»] }] (sources := [22161])

-- 选择 · 用户有权关个性化推荐或广告
def paragraph_22454 : Clause :=
  clause 22454 "1@22454" "78d45612f4514686" [
    express .user .power .provider [.«关个性化推荐或广告»],
    express .user .permission .provider [.«联系人工客服»]
      { required := [.«未找到关闭按钮»] }] (sources := [22238])

-- 排序 · 站内搜索时，用户有权选距离好评等非针对个人排序
def paragraph_22815 : Clause :=
  clause 22815 "1@22815" "99766013500cf68d" [
    express .user .power .provider [.«选距离好评等非针对个人排序»]
      { required := [.«站内搜索»] }] (sources := [22238])

-- 算法 · 用户可查看个推检索算法说明
def paragraph_23019 : Clause :=
  clause 23019 "1@23019" "d14c3f6a9ced5ac4" [
    express .user .permission .provider [.«查看个推检索算法说明»]] (sources := [22238])
    (needs := ["高德算法原理说明"])

-- 统计 · 已去标识化且确保匿名隐私时，平台可能用于统计改进设计开发服务商业决策运营
def paragraph_23158 : Clause :=
  clause 23158 "1(2)@23158" "8e0d25543247ac0a" [
    express .provider .possibility .user [.«用于统计改进设计开发服务商业决策运营»]
      { required := [.«已去标识化», .«确保匿名隐私»] }] (sources := [22161])

-- 分析 · 无法识别特定个人时，平台对应的效果为去标识匿名假名等并用隐私计算分析、按聚合匿名群体分析支持推荐广告决策交通等
def paragraph_23428 : Clause :=
  clause 23428 "1(3)@23428" "774c0507d3dc3ee6" [
    express .provider .effect .user [.«去标识匿名假名等并用隐私计算分析», .«按聚合匿名群体分析支持推荐广告决策交通等»]
      { required := [.«无法识别特定个人»] }] (sources := [22161])

-- 直销 · 香港注册并登录时，双方对应的效果为直销段仅适用香港注册登录
def paragraph_24031 : Clause :=
  clause 24031 "1(4)@24031" "87174b30f52e5232" [
    express .parties .effect .provider [.«直销段仅适用香港注册登录»] { required := [.«香港注册并登录»] }]

-- 营销 · 香港注册并登录且同意接收直销消息时，平台对应的效果为经应用邮件短信等发送自身关联方伙伴优惠广告等
def paragraph_24123 : Clause :=
  clause 24123 "1@24123" "50aa2c26673f794b" [
    express .provider .effect .user [.«经应用邮件短信等发送自身关联方伙伴优惠广告等»]
      { required := [.«香港注册并登录», .«同意接收直销消息»] }] (sources := [24031])

-- 调查 · 香港注册并登录且为服务改进反馈时，平台可能发送用户调查
def paragraph_24609 : Clause :=
  clause 24609 "1@24609" "f70d75c81906fae0" [
    express .provider .possibility .user [.«发送用户调查»]
      { required := [.«香港注册并登录», .«为服务改进反馈»] }] (sources := [24031])

-- 个性 · 香港注册并登录时，平台可能根据设备日志偏好等授权数据个性化营销调查
def paragraph_24837 : Clause :=
  clause 24837 "1@24837" "d0e8845588b677ed" [
    express .provider .possibility .user [.«根据设备日志偏好等授权数据个性化营销调查»] { required := [.«香港注册并登录»] },
    express .provider .effect .user [.«记录分析打开点击等效果»]
      { required := [.«香港注册并登录», .«直销活动»] }] (sources := [24031])

-- 拒绝 · 香港注册并登录且不愿接收直销时，用户可通过以下渠道要求停止直销
def paragraph_25414 : Clause :=
  clause 25414 "1@25414" "352a37ce04a6ab04" [
    express .user .permission .provider [.«通过以下渠道要求停止直销»]
      { required := [.«香港注册并登录», .«不愿接收直销»] }] (sources := [24031])

-- 邮件 · 香港注册并登录且不愿接收直销时，用户可发保护负责人邮件要求停止直销
def paragraph_25544 : Clause :=
  clause 25544 "1(1)@25544" "5768aea7544969fc" [
    express .user .permission .provider [.«发保护负责人邮件要求停止直销»]
      { required := [.«香港注册并登录», .«不愿接收直销»] }] (sources := [25414])

-- 设置 · 香港注册并登录且不愿接收直销时，用户可经隐私管理关个性推荐要求停止直销
def paragraph_25626 : Clause :=
  clause 25626 "1(2)@25626" "a29b3d5ee395174e" [
    express .user .permission .provider [.«经隐私管理关个性推荐要求停止直销»]
      { required := [.«香港注册并登录», .«不愿接收直销»] }] (sources := [25414])

-- 活动 · 平台对应的效果为定期推出推广活动
def paragraph_25761 : Clause :=
  clause 25761 "1@25761" "e94891d77473c899" [
    express .provider .effect .user [.«定期推出推广活动»],
    express .user .duty .provider [.«登录并使用会员服务»] { required := [.«参加要求会员的活动»] },
    express .provider .possibility .user [.«收用设备账号头像昵称姓名地址位置邮编身份电话及支付账号»]
      { required := [.«参加推广活动»] },
    express .provider .effect .user [.«收集展示好友及双方头像昵称关系互动数»] { required := [.«参与活动并分享互动»] },
    express .user .possibility .provider [.«需公开账号头像昵称»] { required := [.«排名等部分活动»] },
    express .provider .priority .user [.«具体收用以活动页为准»]
      (takesPriority := ["一般活动信息清单"])]
    (needs := ["一般活动信息清单"])

-- 配送 · 活动涉及第三方权益时，平台可能提供已收信息给权益方
def paragraph_26884 : Clause :=
  clause 26884 "2@26884" "41ea8d14bb66faa0" [
    express .provider .possibility .external [.«提供已收信息给权益方»] { required := [.«活动涉及第三方权益»] },
    express .provider .priority .user [.«分享范围依活动页»] (takesPriority := ["一般分享范围"]),
    express .provider .effect .external [.«提供姓名电话地址等给物流方»] { required := [.«需配送权益»] },
    express .external .permission .user [.«获取使用配送资料完成配送»] { required := [.«需配送权益»] },
    express .provider .permission .user [.«收集物流进度用于售后争议»]
      { required := [.«需配送权益»] }]
    (needs := ["一般分享范围", "具体活动页面"])

-- 其他 · 引出其他收用规则
def paragraph_27894 : Clause :=
  clause 27894 "2@27894" "006984dae596d84f" [] (reason := "引出其他收用规则")

-- 扩展 · 用户有权单独选择扩展功能相关同意
def paragraph_27958 : Clause :=
  clause 27958 "2@27958" "7c046255d491af12" [
    express .user .power .provider [.«单独选择扩展功能相关同意»],
    express .user .possibility .provider [.«无法正常使用或效果不佳»] { required := [.«拒绝扩展信息»] },
    express .user .effect .provider [.«不影响基本功能»] { required := [.«拒绝扩展信息»] },
    express .user .duty .provider [.«登录高德账号»] { required := [.«使用扩展功能»] }] (needs := ["附录二各扩展规则"])

-- 补充 · 选择未涵盖的新服务且需收集信息时，平台应另说明范围目的并征同意
def paragraph_28544 : Clause :=
  clause 28544 "2@28544" "b947b61d0bd60a25" [
    express .provider .duty .user [.«另说明范围目的并征同意»] { required := [.«选择未涵盖的新服务», .«需收集信息»] }]

-- 差异 · 平台对应的效果为基本及扩展功能和处理类型范围随产品及选择不同
def paragraph_28940 : Clause :=
  clause 28940 "2@28940" "ea5b11810d6a7fb4" [
    express .provider .effect .user [.«基本及扩展功能和处理类型范围随产品及选择不同»]]

-- 清单 · 用户可设置中查个人信息收集清单
def paragraph_29331 : Clause :=
  clause 29331 "2@29331" "38ffb243c6358d79" [
    express .user .permission .provider [.«设置中查个人信息收集清单»]]

-- 原则 · 引出合作原则
def paragraph_29629 : Clause :=
  clause 29629 "@29629" "a4bd79911f6b9244" [] (reason := "引出合作原则")

-- 必要 · 与合作方处理数据时，平台应具合法基础正当目的限最小范围
def paragraph_29707 : Clause :=
  clause 29707 "1(1)@29707" "ce0fe7343ab8cc81" [
    express .provider .duty .user [.«具合法基础正当目的限最小范围»]
      { required := [.«与合作方处理数据»] }] (sources := [29629])

-- 知情 · 与合作方处理数据时，平台应尊重知情决定权
def paragraph_29890 : Clause :=
  clause 29890 "1(2)@29890" "d28814ef8aab6d8b" [
    express .provider .duty .user [.«尊重知情决定权»] { required := [.«与合作方处理数据»] }] (sources := [29629])

-- 保障 · 与合作方处理数据时，平台应保障安全评估目的能力并要求依约
def paragraph_30114 : Clause :=
  clause 30114 "1(3)@30114" "bf841e3e6a3c2749" [
    express .provider .duty .user [.«保障安全评估目的能力并要求依约»]
      { required := [.«与合作方处理数据»] }] (sources := [29629])

-- 委托 · 平台可能委托授权方履职提供服务
def paragraph_30495 : Clause :=
  clause 30495 "@30495" "a8b49a1bdceb8f03" [
    express .provider .possibility .user [.«委托授权方履职提供服务»],
    express .provider .duty .user [.«限声明的合法具体明确目的并约定禁止超范围使用»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触履职非必要数据»] { required := [.«委托处理»] },
    express .external .duty .user [.«另征同意»] { required := [.«拟用于未委托目的»] }]

-- 共同 · 共同处理个人信息时，平台应依法约定各自权责并保障合规安全
def paragraph_31182 : Clause :=
  clause 31182 "@31182" "2b3b6f5604aa56db" [
    express .provider .duty .user [.«依法约定各自权责并保障合规安全»] { required := [.«共同处理个人信息»] }]

-- 服务 · 订购咨询使用第三方商品服务且提供服务确需时，平台可能提供姓名号码部分身份订单位置及咨询浏览等
def paragraph_31565 : Clause :=
  clause 31565 "@31565" "a52de4c11d69bac0" [
    express .provider .possibility .external [.«提供姓名号码部分身份订单位置及咨询浏览等»]
      { required := [.«订购咨询使用第三方商品服务», .«提供服务确需»] }]

-- 发票 · 申请第三方开票时，平台对应的效果为提供抬头税号日期手机邮箱收件人订单等
def paragraph_32154 : Clause :=
  clause 32154 "@32154" "dcf3d19ddd635982" [
    express .provider .effect .external [.«提供抬头税号日期手机邮箱收件人订单等»] { required := [.«申请第三方开票»] },
    express .user .duty .external [.«另提供收件人手机号配送地址»] { required := [.«申请第三方纸票»] }]

-- 广告 · 广告推广分析优化时，平台可能提供去标识或匿名设备标识位置和标签
def paragraph_32622 : Clause :=
  clause 32622 "(2).A" "441f821e445ebf16" [
    express .provider .possibility .external [.«提供去标识或匿名设备标识位置和标签»] { required := [.«广告推广分析优化»] }]

-- 衡量 · 衡量优化广告效果时，平台可能提供设备标识点击浏览展示及转化数据
def paragraph_32971 : Clause :=
  clause 32971 "(2).B" "94a79fe13fc27e2b" [
    express .provider .possibility .external [.«提供设备标识点击浏览展示及转化数据»] { required := [.«衡量优化广告效果»] }]

-- 安全 · 为安全风控识别违规时，第三方可能使用必要账号会员交易设备位置日志等
def paragraph_33351 : Clause :=
  clause 33351 "(3).A" "1d26a397924d60d6" [
    express .external .possibility .user [.«使用必要账号会员交易设备位置日志等»] { required := [.«为安全风控识别违规»] },
    express .provider .effect .external [.«向运营商提供手机和注册或绑定时间核验»] { required := [.«识别二次放号风险»] }]

-- 稳定 · 为稳定性分析时，第三方可能使用服务情况设备标识和应用总体安装使用情况等
def paragraph_34534 : Clause :=
  clause 34534 "(3).B" "fae35524114be18c" [
    express .external .possibility .user [.«使用服务情况设备标识和应用总体安装使用情况等»] { required := [.«为稳定性分析»] }]

-- 科研 · 学术科研且安全且目的正当时，平台可能与合作方使用去标识或匿名数据
def paragraph_34769 : Clause :=
  clause 34769 "(3).C" "c5fb288cce4d6daf" [
    express .provider .possibility .user [.«与合作方使用去标识或匿名数据»] { required := [.«学术科研», .«安全且目的正当»] }]

-- 接入 · 平台可能嵌入授权合作方SDK等
def paragraph_35036 : Clause :=
  clause 35036 "@35036" "e032cf2e495b7482" [
    express .provider .possibility .user [.«嵌入授权合作方SDK等»],
    express .provider .duty .user [.«严格检测接口与开发包并约定保护措施»] { required := [.«接入授权合作方»] }]

-- 明细 · 用户可查接入SDK明细
def paragraph_35457 : Clause :=
  clause 35457 "@35457" "61061526764e082d" [
    express .user .permission .provider [.«查接入SDK明细»]] (needs := ["接入SDK详情"])

-- 支持 · 平台可能委托业务支持方处理含基础设施分析统计客服调查
def paragraph_35572 : Clause :=
  clause 35572 "@35572" "77b8bb5fc5fb6d96" [
    express .provider .possibility .user [.«委托业务支持方处理含基础设施分析统计客服调查»]]

-- 明细 · 用户可查合作方情况
def paragraph_35927 : Clause :=
  clause 35927 "@35927" "b07fa5ba95a4a830" [
    express .user .permission .provider [.«查合作方情况»]] (needs := ["数据合作方情况说明"])

-- 变更 · 合并分立收购重组转让等调整时，平台可能转移个人信息
def paragraph_36060 : Clause :=
  clause 36060 "@36060" "ffb056e51b6d2454" [
    express .provider .possibility .user [.«转移个人信息»] { required := [.«合并分立收购重组转让等调整»] },
    express .provider .duty .user [.«通知或公告接收方名称或联系方式并要求依法且不低于原标准保护»] { required := [.«发生前述变更»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«发生前述变更», .«接收方变更处理目的或方式»] }]

-- 公开 · 排除用户主动选择及其他单独同意或确定违法或严重违规或为保护用户或公众人身财产安全时，平台不得公开披露个人信息
def paragraph_36743 : Clause :=
  clause 36743 "@36743" "863c1174d1d7dc06" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«用户主动选择及其他单独同意», .«确定违法或严重违规», .«为保护用户或公众人身财产安全»] }]

-- 同意 · 用户主动选择及其他单独同意时，平台可能公开披露个人信息
def paragraph_36826 : Clause :=
  clause 36826 "1@36826" "65c3c0292123b915" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«用户主动选择及其他单独同意»] }] (sources := [36743])

-- 违规 · 确定违法或严重违规或为保护用户或公众人身财产安全时，平台可能披露个人信息含违规及处置
def paragraph_36931 : Clause :=
  clause 36931 "2@36931" "b539eae9aca4193e" [
    express .provider .possibility .user [.«披露个人信息含违规及处置»]
      { alternatives := [.«确定违法或严重违规», .«为保护用户或公众人身财产安全»] }] (sources := [36743])

-- 停运 · 停止运营产品服务时，平台应及时停止收集、通知或公告、删除或匿名化已关停相关资料
def paragraph_37290 : Clause :=
  clause 37290 "@37290" "891ae66558eb7186" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告», .«删除或匿名化已关停相关资料»]
      { required := [.«停止运营产品服务»] }]

-- 例外 · 用于下列场景的范围限定，逐项保留无需授权的自述
def paragraph_37695 : Clause :=
  clause 37695 "@37695" "ab87d6e1926f8e07" [] (reason := "用于下列场景的范围限定，逐项保留无需授权的自述")

-- 合同 · 按法规和标准允许且依请求订立或履约所必需时，平台无须本方或伙伴使用转移公开另取授权
def paragraph_37931 : Clause :=
  clause 37931 "1@37931" "e30a61d2bd976ddf" [
    express .provider .noDuty .user [.«本方或伙伴使用转移公开另取授权»]
      { required := [.«按法规和标准允许», .«依请求订立或履约所必需»] }] (sources := [37695])

-- 法定 · 按法规和标准允许且法定职责或义务必需时，平台无须本方或伙伴使用转移公开另取授权
def paragraph_38153 : Clause :=
  clause 38153 "2@38153" "d407806eb6104341" [
    express .provider .noDuty .user [.«本方或伙伴使用转移公开另取授权»]
      { required := [.«按法规和标准允许», .«法定职责或义务必需»] }] (sources := [37695])

-- 紧急 · 按法规和标准允许，应对突发公共卫生事件必要或紧急保护生命健康财产必要时，平台无须本方或伙伴使用转移公开另取授权
def paragraph_38304 : Clause :=
  clause 38304 "3@38304" "9418007172bfdaac" [
    express .provider .noDuty .user [.«本方或伙伴使用转移公开另取授权»]
      { required := [.«按法规和标准允许»],
        alternatives := [.«应对突发公共卫生事件必要», .«紧急保护生命健康财产必要»] }] (sources := [37695])

-- 公益 · 按法规和标准允许且公益报道监督等必要且合理范围内时，平台无须本方或伙伴使用转移公开另取授权
def paragraph_38453 : Clause :=
  clause 38453 "4" "1855b5d0ba110131" [
    express .provider .noDuty .user [.«本方或伙伴使用转移公开另取授权»]
      { required := [.«按法规和标准允许», .«公益报道监督等必要», .«合理范围内»] }] (sources := [37695])

-- 公开 · 按法规和标准允许，自行公开信息或其他合法公开信息时，平台无须本方或伙伴使用转移公开另取授权
def paragraph_38590 : Clause :=
  clause 38590 "5" "aad8305a441dc9f2" [
    express .provider .noDuty .user [.«本方或伙伴使用转移公开另取授权»]
      { required := [.«按法规和标准允许»],
        alternatives := [.«自行公开信息», .«其他合法公开信息»] }] (sources := [37695])

-- 其他 · 按法规和标准允许且其他法定情形时，平台无须本方或伙伴使用转移公开另取授权
def paragraph_38797 : Clause :=
  clause 38797 "6" "1bfc271570d08e63" [
    express .provider .noDuty .user [.«本方或伙伴使用转移公开另取授权»]
      { required := [.«按法规和标准允许», .«其他法定情形»] }] (sources := [37695])

-- 响应 · 用户可按下列方式查阅管理
def paragraph_38875 : Clause :=
  clause 38875 "@38875" "dcd5dbcc0e82747e" [
    express .user .permission .provider [.«按下列方式查阅管理»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求»] }]

-- 访问 · 排除法规规定例外时，平台尽力保障随时访问
def paragraph_39074 : Clause :=
  clause 39074 "@39074" "421242d751fd3f55" [
    express .provider .effort .user [.«保障随时访问»] { excluded := [.«法规规定例外»] }]

-- 账号 · 用户可登录后编辑资料查改补及设置更改密码
def paragraph_39331 : Clause :=
  clause 39331 "1@39331" "67500ee9f334ac4f" [
    express .user .permission .provider [.«登录后编辑资料查改补及设置更改密码»]] (sources := [39074])

-- 使用 · 用户可查阅清除搜索导航历史轨迹
def paragraph_39551 : Clause :=
  clause 39551 "2@39551" "5b9cf2698036cac1" [
    express .user .permission .provider [.«查阅清除搜索导航历史轨迹»]] (sources := [39074])

-- 订单 · 用户可查阅清除订单交易发票记录
def paragraph_39748 : Clause :=
  clause 39748 "3@39748" "ef4c41c64ced14b1" [
    express .user .permission .provider [.«查阅清除订单交易发票记录»],
    express .user .effect .provider [.«高德内不能更改订单»]
      { required := [.«第三方生成订单»] }] (sources := [39074])

-- 车载 · 高德车载用户时，用户可按手机版同路径操作
def paragraph_39974 : Clause :=
  clause 39974 "3@39974" "8912d0c78604b872" [
    express .user .permission .provider [.«按手机版同路径操作»] { required := [.«高德车载用户»] },
    express .user .permission .provider [.«按第九条联系»] { required := [.«无法直接行权»] }]

-- 副本 · 用户可第九条联系获取个人基本资料行程副本、自行下载个人基本资料
def paragraph_40251 : Clause :=
  clause 40251 "@40251" "804e9edd4216ba7c" [
    express .user .permission .provider [.«第九条联系获取个人基本资料行程副本», .«自行下载个人基本资料»],
    express .provider .duty .user [.«十五日内回复副本请求»] { required := [.«收到副本请求»] }]

-- 删除 · 用户可经功能路径主动删除或申请注销以删除全部信息
def paragraph_40594 : Clause :=
  clause 40594 "1@40594" "18d85426d043a138" [
    express .user .permission .provider [.«经功能路径主动删除或申请注销以删除全部信息»]]

-- 请求 · 可按第九条在以下情形提出删除请求
def paragraph_40810 : Clause :=
  clause 40810 "2@40810" "35262fe7200090ed" [] (reason := "可按第九条在以下情形提出删除请求")

-- 违法 · 信息处理违法时，用户可联系请求删除
def paragraph_40965 : Clause :=
  clause 40965 "2(1)@40965" "fff0c77458d6d283" [
    express .user .permission .provider [.«联系请求删除»]
      { required := [.«信息处理违法»] }] (sources := [40810])

-- 同意 · 收用个人信息，排除取得明确同意时，用户可联系请求删除
def paragraph_41017 : Clause :=
  clause 41017 "2(2)@41017" "7a9aa7fbdaae1f71" [
    express .user .permission .provider [.«联系请求删除»]
      { required := [.«收用个人信息»],
        excluded := [.«取得明确同意»] }] (sources := [40810])

-- 违约 · 处理严重违约时，用户可联系请求删除
def paragraph_41112 : Clause :=
  clause 41112 "2(3)@41112" "aabf0d03ebcd0ff4" [
    express .user .permission .provider [.«联系请求删除»]
      { required := [.«处理严重违约»] }] (sources := [40810])

-- 目的 · 目的已实现或目的无法实现或已非必要时，用户可联系请求删除
def paragraph_41189 : Clause :=
  clause 41189 "2(4)@41189" "a846db592dd398c2" [
    express .user .permission .provider [.«联系请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«已非必要»] }] (sources := [40810])

-- 关停 · 停止提供产品服务或保存期届满时，用户可联系请求删除
def paragraph_41288 : Clause :=
  clause 41288 "2(5)" "88d4226fc55aae92" [
    express .user .permission .provider [.«联系请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期届满»] }] (sources := [40810])

-- 下游 · 决定响应删除请求，排除法规另有规定或接收者独立取得授权时，平台尽力同时通知接收者要求及时删除
def paragraph_41374 : Clause :=
  clause 41374 "2@41374" "d531a88cb9d2aa14" [
    express .provider .effort .user [.«同时通知接收者要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另有规定», .«接收者独立取得授权»] }]

-- 备份 · 已自行或协助删除且法律安全技术限制时，平台可能备份无法立即删除
def paragraph_41616 : Clause :=
  clause 41616 "2@41616" "d779d2c6f47d4810" [
    express .provider .possibility .user [.«备份无法立即删除»] { required := [.«已自行或协助删除», .«法律安全技术限制»] },
    express .provider .duty .user [.«安全存储并限制进一步处理直至清除或匿名化»]
      { required := [.«已自行或协助删除», .«备份未能立即删除»] }]

-- 撤回 · 引出五种授权调整途径
def paragraph_41939 : Clause :=
  clause 41939 "@41939" "975b7ed4ede3937d" [] (reason := "引出五种授权调整途径")

-- 绑定 · 用户有权设置中解绑第三方并管理已授权应用
def paragraph_42050 : Clause :=
  clause 42050 "1@42050" "d8bd33deb7410b17" [
    express .user .power .provider [.«设置中解绑第三方并管理已授权应用»]] (sources := [41939])

-- 应用 · 用户有权在应用设置管理系统权限
def paragraph_42160 : Clause :=
  clause 42160 "2@42160" "82c83aa2c2ee0748" [
    express .user .power .provider [.«在应用设置管理系统权限»]] (sources := [41939])

-- 设备 · 用户有权在设备系统管理权限
def paragraph_42280 : Clause :=
  clause 42280 "3@42280" "8e53f3fc84ac9970" [
    express .user .power .provider [.«在设备系统管理权限»]] (sources := [41939])

-- 撤销 · 用户有权改资料删信息关功能等撤销授权
def paragraph_42352 : Clause :=
  clause 42352 "4@42352" "3f286083271fa7d9" [
    express .user .power .provider [.«改资料删信息关功能等撤销授权»]] (sources := [41939])

-- 标识 · 用户有权经系统应用或链接管理广告标识授权
def paragraph_42451 : Clause :=
  clause 42451 "5@42451" "e4c0b2a0ef282087" [
    express .user .power .provider [.«经系统应用或链接管理广告标识授权»]] (sources := [41939])

-- 撤回 · 无法直接改变授权时，用户可联系客服修改
def paragraph_42659 : Clause :=
  clause 42659 "5@42659" "7bbc62cb99ab43a7" [
    express .user .permission .provider [.«联系客服修改»] { required := [.«无法直接改变授权»] },
    express .provider .possibility .user [.«无法响应改变授权»]
      { alternatives := [.«基本功能必要信息», .«履行法定义务必要信息»] },
    express .provider .duty .user [.«不再处理相应个人信息»] { required := [.«已撤回授权»] },
    express .parties .effect .provider [.«不影响此前依授权处理»] { required := [.«已撤回授权»] }]

-- 注销 · 已注册高德账号时，用户可申请注销
def paragraph_43073 : Clause :=
  clause 43073 "@43073" "5f9a4c33af1b336a" [
    express .user .permission .provider [.«申请注销»] { required := [.«已注册高德账号»] }]

-- 路径 · 已注册高德账号时，用户可设置内提交注销申请
def paragraph_43146 : Clause :=
  clause 43146 "1@43146" "117933c451b3ec15" [
    express .user .permission .provider [.«设置内提交注销申请»]
      { required := [.«已注册高德账号»] }] (sources := [43073])

-- 客服 · 已注册高德账号时，用户可联系客服申请注销
def paragraph_43252 : Clause :=
  clause 43252 "2@43252" "adba88afc8c82711" [
    express .user .permission .provider [.«联系客服申请注销»]
      { required := [.«已注册高德账号»] }] (sources := [43073])

-- 资格 · 申请注销高德账号时，平台可能验身审查使用情况评估资格
def paragraph_43313 : Clause :=
  clause 43313 "2@43313" "50054f3b074d9273" [
    express .provider .possibility .user [.«验身审查使用情况评估资格»] { required := [.«申请注销高德账号»] },
    express .provider .possibility .user [.«不处理注销»]
      { required := [.«申请注销高德账号»],
        alternatives := [.«有待处理订单», .«有未付叫车订单», .«第三方账号解绑或服务关闭未处理»] }]

-- 后果 · 高德账号注销完成，排除法规另有规定时，平台应停止提供产品服务、依法删除匿名化或仅存储并采取必要安全保护
def paragraph_43647 : Clause :=
  clause 43647 "2@43647" "953e9cf88d77abe2" [
    express .provider .duty .user [.«停止提供产品服务», .«依法删除匿名化或仅存储并采取必要安全保护»]
      { required := [.«高德账号注销完成»],
        excluded := [.«法规另有规定»] }]

-- 自动 · 某些业务功能时，平台可能仅依非人工自动机制决定
def paragraph_43962 : Clause :=
  clause 43962 "@43962" "000f962511fd55fd" [
    express .provider .possibility .user [.«仅依非人工自动机制决定»] { required := [.«某些业务功能»] },
    express .user .permission .provider [.«经第九条联系»] { required := [.«自动决定影响合法权益»] }]

-- 时限 · 将此处十五天和第九条查验后十五日分别测试
def paragraph_44261 : Clause :=
  clause 44261 "@44261" "0f8f4fd4cb55844c" [
    express .group .permission .provider [.«用户监护人近亲属等按第九条或直接向保护负责人请求»],
    express .provider .duty .user [.«十五日内答复»] { required := [.«收到权利请求»] },
    express .provider .duty .user [.«自收到起十五日内答复»]
      { required := [.«收到权利请求»] } (reading := .requestClock),
    express .provider .duty .user [.«自收件验身均完成起十五日内答复»]
      { required := [.«收到权利请求», .«完成身份核验»] } (reading := .verificationClock)]
    (needs := ["第九条通知核验流程"])

-- 验证 · 收到权利请求时，平台可能先以账号书面等合理方式核验
def paragraph_44735 : Clause :=
  clause 44735 "@44735" "fea16a054c62e0be" [
    express .provider .possibility .user [.«先以账号书面等合理方式核验»] { required := [.«收到权利请求»] }]

-- 费用 · 合理请求时，平台对应的效果为原则不收费
def paragraph_44950 : Clause :=
  clause 44950 "@44950" "c0c6a66c39d1647f" [
    express .provider .effect .user [.«原则不收费»] { required := [.«合理请求»] },
    express .provider .possibility .user [.«收合理费»] { alternatives := [.«重复请求», .«请求超出合理范围»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«与身份无直接关联», .«缺乏合理理由», .«技术手段过多», .«危及他人合法权益», .«不切实际»] }]

-- 期限 · 排除法规另有规定时，平台应限目的必要期限保留
def paragraph_45441 : Clause :=
  clause 45441 "@45441" "42422f9c9cda36eb" [
    express .provider .duty .user [.«限目的必要期限保留»] { excluded := [.«法规另有规定»] }]

-- 标准 · 列举留存期限判断标准
def paragraph_45620 : Clause :=
  clause 45620 "@45620" "a6a1512344cc93f0" [] (reason := "列举留存期限判断标准")

-- 记录 · 平台对应的效果为考虑记录服务应对查询投诉
def paragraph_45712 : Clause :=
  clause 45712 "1@45712" "53c912d58cccdc9a" [
    express .provider .effect .user [.«考虑记录服务应对查询投诉»]] (sources := [45620])

-- 安全 · 平台对应的效果为考虑服务安全和质量
def paragraph_45813 : Clause :=
  clause 45813 "2@45813" "7e5626c9d4056c29" [
    express .provider .effect .user [.«考虑服务安全和质量»]] (sources := [45620])

-- 延长 · 平台对应的效果为考虑是否同意更长留存
def paragraph_45884 : Clause :=
  clause 45884 "3@45884" "281b20421bc215b5" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [45620])

-- 时效 · 平台对应的效果为考虑诉讼时效需求
def paragraph_45944 : Clause :=
  clause 45944 "4@45944" "4cca342a8952be18" [
    express .provider .effect .user [.«考虑诉讼时效需求»]] (sources := [45620])

-- 特别 · 平台对应的效果为考虑特别约定或法律期限
def paragraph_45999 : Clause :=
  clause 45999 "5@45999" "12841c99530da13a" [
    express .provider .effect .user [.«考虑特别约定或法律期限»]] (sources := [45620])

-- 期满 · 超出保留期时，平台应依法删除或匿名化
def paragraph_46090 : Clause :=
  clause 46090 "5@46090" "d8c65628f9fb8b08" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«超出保留期»] }]

-- 地点 · 排除法规强制存储地点时，平台对应的效果为原则存于新加坡或中国大陆或两者
def paragraph_46277 : Clause :=
  clause 46277 "@46277" "70da493a9fb96838" [
    express .provider .effect .user [.«原则存于新加坡或中国大陆或两者»] { excluded := [.«法规强制存储地点»] }]

-- 转移 · 提供服务需要或安全保护需要或政策所列其他目的时，平台可能向大陆及所在地外关联方服务商伙伴传输
def paragraph_46547 : Clause :=
  clause 46547 "@46547" "9d41d03d78fd78cb" [
    express .provider .possibility .user [.«向大陆及所在地外关联方服务商伙伴传输»]
      { alternatives := [.«提供服务需要», .«安全保护需要», .«政策所列其他目的»] }]

-- 条件 · 排除符合适用法规时，平台不得境外传输
def paragraph_46946 : Clause :=
  clause 46946 "@46946" "2a22dbdf0322113c" [
    express .provider .ban .user [.«境外传输»] { excluded := [.«符合适用法规»] },
    express .provider .duty .user [.«评估跨境情况»] { required := [.«跨境传输»] },
    express .provider .effort .user [.«尽力提供同等保护含签约标准条款或获批机制等»] { required := [.«跨境传输»] }]

-- 联系 · 用户可就存储传输按文末联络
def paragraph_47617 : Clause :=
  clause 47617 "@47617" "351ebff63d248822" [
    express .user .permission .provider [.«就存储传输按文末联络»]]

-- 保护 · 平台对应的效果为采用行业合理可行防护及加密访问控制等、自述重要系统通过等保及所列认证
def paragraph_47882 : Clause :=
  clause 47882 "@47882" "c13503d9ffe49225" [
    express .provider .effect .user [.«采用行业合理可行防护及加密访问控制等», .«自述重要系统通过等保及所列认证»]]

-- 管理 · 平台对应的效果为建立全周期管理培训考试
def paragraph_48691 : Clause :=
  clause 48691 "@48691" "07ff12e45aaeb9bb" [
    express .provider .effect .user [.«建立全周期管理培训考试»]]

-- 事件 · 防护破坏致未授权访问等损及权益时，平台应立即应急减轻影响
def paragraph_49123 : Clause :=
  clause 49123 "@49123" "6cfc7cdfa64e9ee9" [
    express .provider .duty .user [.«立即应急减轻影响»] { required := [.«防护破坏致未授权访问等损及权益»] },
    express .provider .duty .user [.«依法通知并按要求上报»] { required := [.«发生个人信息安全事件»] },
    express .provider .possibility .user [.«告知概况影响措施建议补救等»] { required := [.«发生个人信息安全事件»] },
    express .provider .duty .user [.«以合理有效公告告知»] { required := [.«发生个人信息安全事件», .«难以逐一告知»] }]

-- 安全 · 用户被建议保护信息仅必要时提供警惕其他交易工具
def paragraph_50130 : Clause :=
  clause 50130 "@50130" "b32befe7b7b1fa16" [
    express .user .advice .provider [.«保护信息仅必要时提供警惕其他交易工具»]]

-- 泄露 · 担心泄露时，用户被建议立即联系高德客服
def paragraph_50560 : Clause :=
  clause 50560 "@50560" "b3aaec45074e852c" [
    express .user .advice .provider [.«立即联系高德客服»] { required := [.«担心泄露»] },
    express .user .permission .provider [.«在账号与安全自主管理设备»]]

-- 交流 · 用户被建议交互时注意信息安全
def paragraph_50859 : Clause :=
  clause 50859 "1@50859" "8adee198254c31e4" [
    express .user .advice .provider [.«交互时注意信息安全»]]

-- 限制 · 平台声明免于承担百分之百信息安全保证
def paragraph_51148 : Clause :=
  clause 51148 "2@51148" "e2756869ad019d99" [
    express .provider .disclaimer .user [.«百分之百信息安全保证»],
    express .provider .effort .user [.«持续提升安全措施»]]

-- 网络 · 平台对应的效果为无法控制用户系统网络硬件
def paragraph_51395 : Clause :=
  clause 51395 "3@51395" "a7e7a4a38018b8d6" [
    express .provider .effect .user [.«无法控制用户系统网络硬件»],
    express .user .advice .provider [.«注意保护安全»]]

-- 匿名 · 信息已匿名化时，平台可能数据可使用流通
def paragraph_51601 : Clause :=
  clause 51601 "4@51601" "18a11480a9d729ad" [
    express .provider .possibility .user [.«数据可使用流通»] { required := [.«信息已匿名化»] },
    express .provider .noDuty .user [.«另行通知并征同意»] { required := [.«保存处理匿名化信息»] }]

-- 适法 · 双方对应的效果为香港法且不考虑冲突规范
def paragraph_51863 : Clause :=
  clause 51863 "@51863" "7dd2a57c5b2ade42" [
    express .parties .effect .provider [.«香港法且不考虑冲突规范»]]

-- 一般 · 两读分别保留无条件一般句与境外另行分流假设
def paragraph_52075 : Clause :=
  clause 52075 "@52075" "3fe7d6e9875f72e6" [
    express .parties .duty .provider [.«友好协商»] { required := [.«政策内容或执行争议»] },
    express .parties .duty .provider [.«提交被告住所地法院»]
      { required := [.«政策内容或执行争议», .«协商不成»] } (reading := .cumulativeVenues),
    express .parties .duty .provider [.«提交被告住所地法院»]
      { required := [.«政策内容或执行争议», .«协商不成»],
        excluded := [.«中国境外用户»] } (reading := .overseasCarveout)]

-- 境外 · 中国境外用户且政策内容或执行争议时，双方应友好协商
def paragraph_52337 : Clause :=
  clause 52337 "@52337" "ae5856244a6fd2ea" [
    express .parties .duty .provider [.«友好协商»] { required := [.«中国境外用户», .«政策内容或执行争议»] },
    express .parties .duty .provider [.«提交香港有管辖权法院»]
      { required := [.«中国境外用户», .«政策内容或执行争议», .«协商不成»] }]

-- 修改 · 平台可能随业务调整更新不定期修订并纳入政策
def paragraph_52682 : Clause :=
  clause 52682 "@52682" "5b0f111b348ac484" [
    express .provider .possibility .user [.«随业务调整更新不定期修订并纳入政策»]]

-- 保障 · 排除取得明确同意时，平台不得削减政策权利
def paragraph_52833 : Clause :=
  clause 52833 "@52833" "334e74c7ffbf4881" [
    express .provider .ban .user [.«削减政策权利»] { excluded := [.«取得明确同意»] },
    express .provider .duty .user [.«在主页消息公告栏等适当方式发布»] { required := [.«变更隐私政策»] }]

-- 通知 · 变更削减权利或变更增加义务或发生重大变更时，平台应更显著通知
def paragraph_53107 : Clause :=
  clause 53107 "@53107" "a8dc0350b39b43ae" [
    express .provider .duty .user [.«更显著通知»] { alternatives := [.«变更削减权利», .«变更增加义务», .«发生重大变更»] },
    express .user .effect .provider [.«视为同意修订»] { required := [.«修订后继续使用»] }]

-- 重大 · 以下情形非穷尽
def paragraph_53476 : Clause :=
  clause 53476 "@53476" "f8dbb414c76629c5" [] (reason := "以下情形非穷尽")

-- 业务 · 业务模式重大变化含处理目的类型方式等时，平台对应的效果为属重大变更
def paragraph_53541 : Clause :=
  clause 53541 "1@53541" "c6e02f1a16097b93" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务模式重大变化含处理目的类型方式等»] }] (sources := [53476])

-- 主体 · 业务或交易并购变主体且接收方变更处理目的或方式时，平台对应的效果为属重大变更
def paragraph_53724 : Clause :=
  clause 53724 "2@53724" "6132b93640567747" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务或交易并购变主体», .«接收方变更处理目的或方式»] }] (sources := [53476])

-- 对象 · 共享或公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_53936 : Clause :=
  clause 53936 "3@53936" "de914ebc435ddf5c" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享或公开主要对象变化»] }] (sources := [53476])

-- 权利 · 个人信息权利或行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_54028 : Clause :=
  clause 54028 "4@54028" "71c36fdc250f7d71" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利或行使方式重大变化»] }] (sources := [53476])

-- 联系 · 联络方式或投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_54138 : Clause :=
  clause 54138 "5@54138" "f86e41d00b22ebc3" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«联络方式或投诉渠道变化»] }] (sources := [53476])

-- 评估 · 影响评估显示重大影响时，平台对应的效果为属重大变更
def paragraph_54199 : Clause :=
  clause 54199 "6@54199" "afd9283f41f5361e" [
    express .provider .effect .user [.«属重大变更»] { required := [.«影响评估显示重大影响»] }] (sources := [53476])

-- 未成年 · 未成年人保护引言
def paragraph_54351 : Clause :=
  clause 54351 "VIII.(A)" "9513138f4c3579a1" [] (reason := "未成年人保护引言")

-- 能力 · 平台对应的效果为推定有相应民事行为能力
def paragraph_54433 : Clause :=
  clause 54433 "@54433" "5902ce43defb9f8c" [
    express .provider .effect .user [.«推定有相应民事行为能力»],
    express .user .duty .provider [.«监护人指导陪同共读同意»]
      { alternatives := [.«十四至十八岁未成年人», .«因智力精神健康不具完全行为能力»] },
    express .guardian .duty .provider [.«代为阅读同意»] { required := [.«被监护人未满十四岁»] },
    express .group .duty .provider [.«未成年人及监护人特别关注保护条款»]]

-- 监护 · 监护人应确保同意后才使用
def paragraph_54967 : Clause :=
  clause 54967 "@54967" "45ad9439d220f027" [
    express .guardian .duty .provider [.«确保同意后才使用»]]

-- 停用 · 排除获监护人同意时，未成年人应立即停用并及时联系
def paragraph_55113 : Clause :=
  clause 55113 "1@55113" "292dd15464402006" [
    express .minor .duty .provider [.«立即停用并及时联系»] { excluded := [.«获监护人同意»] },
    express .guardian .duty .provider [.«使被监护人立即停用并及时联系»] { excluded := [.«已同意使用及提供信息»] }]

-- 停收 · 书面通知获悉事先未获监护人同意时，平台应立即停止相关收用
def paragraph_55318 : Clause :=
  clause 55318 "2@55318" "daad8cf8c38a0511" [
    express .provider .duty .user [.«立即停止相关收用»] { required := [.«书面通知获悉事先未获监护人同意»] }]

-- 联系 · 对政策信息处理有疑问意见可经以下渠道联系
def paragraph_55553 : Clause :=
  clause 55553 "@55553" "a2f6d852ce7c1aa4" [] (reason := "对政策信息处理有疑问意见可经以下渠道联系")

-- 专人 · 个人信息保护问题时，用户可发保护负责人邮件
def paragraph_55843 : Clause :=
  clause 55843 "@55843" "96254154df3ebc14" [
    express .user .permission .provider [.«发保护负责人邮件»]
      { required := [.«个人信息保护问题»] }] (sources := [55553])

-- 沟通 · 反馈涉及敏感个人信息时，用户被建议勿直接在电话邮件透露个人信息
def paragraph_56021 : Clause :=
  clause 56021 "1@56021" "5d2ec4b577c0fdcd" [
    express .user .advice .provider [.«勿直接在电话邮件透露个人信息»] { required := [.«反馈涉及敏感个人信息»] },
    express .provider .duty .user [.«确保安全后进一步沟通»] { required := [.«反馈涉及敏感个人信息»] }]

-- 响应 · 为保障个人信息安全时，平台可能要求书面或其他身份证明
def paragraph_56263 : Clause :=
  clause 56263 "2@56263" "5729d8a1de8efafb" [
    express .provider .possibility .user [.«要求书面或其他身份证明»] { required := [.«为保障个人信息安全»] },
    express .provider .duty .user [.«验身后十五日内答复»] { required := [.«收到反馈», .«完成身份核验»] }]

-- 公告 · 用户可经所列网址查保护公告
def paragraph_56518 : Clause :=
  clause 56518 "@56518" "ca699916f06e9972" [
    express .user .permission .provider [.«经所列网址查保护公告»]] (needs := ["个人信息保护公告"])

-- 主体 · 平台对应的效果为由AutoNaviAsiaLimited提供产品服务
def paragraph_56668 : Clause :=
  clause 56668 "@56668" "d7e20a03d727df22" [
    express .provider .effect .user [.«由AutoNaviAsiaLimited提供产品服务»]]

-- 关联 · 相关主体对应的效果为现有未来直接间接控制受控共同控制的公司合法机构及继承人
def paragraph_56752 : Clause :=
  clause 56752 "@56752" "c87e844c01050288" [
    express .group .effect .provider [.«现有未来直接间接控制受控共同控制的公司合法机构及继承人»]]

-- 投票 · 直接间接持有过半投票权时，相关主体对应的效果为构成控制
def paragraph_56961 : Clause :=
  clause 56961 "附录(1)" "e254382bd58db39d" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接持有过半投票权»] }] (sources := [56752])

-- 利润 · 直接间接享有过半可分配利润时，相关主体对应的效果为构成控制
def paragraph_57031 : Clause :=
  clause 57031 "附录(2)" "801466d080ba47d4" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接享有过半可分配利润»] }] (sources := [56752])

-- 董事 · 直接间接控制董事会过半成员任命时，相关主体对应的效果为构成控制
def paragraph_57108 : Clause :=
  clause 57108 "附录(3)" "5d6ce90710f7a7f3" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接控制董事会过半成员任命»] }] (sources := [56752])

-- 资本 · 直接间接持有过半注册资本时，相关主体对应的效果为构成控制
def paragraph_57201 : Clause :=
  clause 57201 "附录(4)" "7a294798d35c1781" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接持有过半注册资本»] }] (sources := [56752])

-- 设备 · 范围包括标识应用参数系统网络传感器运营商剪贴板
def paragraph_57273 : Clause :=
  clause 57273 "@57273" "24b5067c59823881" [] (reason := "范围包括标识应用参数系统网络传感器运营商剪贴板")

-- 实际 · 平台适用顺序为按产品实际收集
def paragraph_58010 : Clause :=
  clause 58010 "@58010" "ad6954ee3089f9cb" [
    express .provider .priority .user [.«按产品实际收集»]
      (takesPriority := ["设备信息列举"])] (sources := [57273])
    (needs := ["设备信息列举"])

-- 日志 · 包括浏览点击搜索收藏交易售后关注分享发布及地址浏览器运营商语言日期时间等
def paragraph_58064 : Clause :=
  clause 58064 "@58064" "9df944a31dcc86e5" [] (reason := "包括浏览点击搜索收藏交易售后关注分享发布及地址浏览器运营商语言日期时间等")

-- 去标识 · 在没有额外信息时不能识别个人
def paragraph_58359 : Clause :=
  clause 58359 "@58359" "c930eb697a10b96b" [] (reason := "在没有额外信息时不能识别个人")

-- 匿名 · 无法识别且不能复原
def paragraph_58525 : Clause :=
  clause 58525 "@58525" "d4fdac3f324b32c2" [] (reason := "无法识别且不能复原")

-- 账号 · 引用账号规则
def paragraph_58748 : Clause :=
  clause 58748 "附录1" "a6fdc663b84e8659" [] (needs := ["AMAPAccountService"]) (reason := "引用账号规则")

-- 足迹 · 引用足迹规则
def paragraph_58815 : Clause :=
  clause 58815 "附录2" "b1d1110ae7da35bb" [] (needs := ["FootprintService"]) (reason := "引用足迹规则")

-- 群组 · 引用群组规则
def paragraph_58900 : Clause :=
  clause 58900 "附录3" "c7555a97e903fd14" [] (needs := ["GroupService"]) (reason := "引用群组规则")

-- 酒旅 · 引用酒旅处理
def paragraph_58981 : Clause :=
  clause 58981 "附录4" "11728eb3d0c481a3" [] (needs := ["HotelAndTravelService"]) (reason := "引用酒旅处理")

-- 用车 · 引用用车规则
def paragraph_59052 : Clause :=
  clause 59052 "附录5" "1cd6ded3b7b4e849" [] (needs := ["VehicleService"]) (reason := "引用用车规则")

-- 团购 · 引用团购规则
def paragraph_59114 : Clause :=
  clause 59114 "附录6" "08f95e93552dfe56" [] (needs := ["GroupPurchasingService"]) (reason := "引用团购规则")

-- 家人 · 引用家人地图
def paragraph_59185 : Clause :=
  clause 59185 "附录7" "5f14c3ace31440bf" [] (needs := ["MapForFamilyService"]) (reason := "引用家人地图")

-- 工作 · 引用地图小程序
def paragraph_59233 : Clause :=
  clause 59233 "附录8" "4a1282c453e07470" [] (needs := ["MapAppletService"]) (reason := "引用地图小程序")

-- 发布 · 引用发布规则
def paragraph_59277 : Clause :=
  clause 59277 "附录9" "3ebe576fac9706ef" [] (needs := ["PostingService"]) (reason := "引用发布规则")

-- 咨询 · 引用咨询规则
def paragraph_59339 : Clause :=
  clause 59339 "附录10" "02301251f27e4504" [] (needs := ["ConsultingService"]) (reason := "引用咨询规则")

-- 交互 · 引用交互规则
def paragraph_59404 : Clause :=
  clause 59404 "附录11" "eac050ff32c50a5c" [] (needs := ["InformationExchangeService"]) (reason := "引用交互规则")

-- 车辆 · 引用车辆信息规则
def paragraph_59479 : Clause :=
  clause 59479 "附录12" "312cd02ae68232fd" [] (needs := ["VehicleInformation"]) (reason := "引用车辆信息规则")

-- 油耗 · 引用油耗规则
def paragraph_59521 : Clause :=
  clause 59521 "附录13" "e2f25faa17dcd7a4" [] (needs := ["FuelConsumptionService"]) (reason := "引用油耗规则")

-- 通行 · 引用通行费规则
def paragraph_59598 : Clause :=
  clause 59598 "附录14" "ee84368258ce278c" [] (needs := ["TollManagingService"]) (reason := "引用通行费规则")

-- 运动 · 引用运动规则
def paragraph_59667 : Clause :=
  clause 59667 "附录15" "5b283975f2a18ff1" [] (needs := ["SportService"]) (reason := "引用运动规则")

-- 记录 · 引用足迹记录规则
def paragraph_59733 : Clause :=
  clause 59733 "附录16" "8682be6c2b300c1c" [] (needs := ["FootprintRecordingService"]) (reason := "引用足迹记录规则")

-- 贷款 · 引用贷款规则
def paragraph_59807 : Clause :=
  clause 59807 "附录17" "fcfda924a7a4f0a6" [] (needs := ["LoanTechnologyService"]) (reason := "引用贷款规则")

-- 车辆 · 引用车辆信息政策
def paragraph_59878 : Clause :=
  clause 59878 "附录18" "423396c3d57e262d" [] (needs := ["VehicleInformationService"]) (reason := "引用车辆信息政策")

-- 澳门 · 引用澳门车辆政策
def paragraph_59925 : Clause :=
  clause 59925 "附录19" "4fdaeb13a1eea73e" [] (needs := ["MacaoVehicleInformationService"]) (reason := "引用澳门车辆政策")

def agreement : Agreement where
  version := "alibaba-amap-privacy-us-c66007c05f6fc013"
  operator := "AutoNavi Asia Limited"
  clauses := [
    paragraph_147, paragraph_212, paragraph_966, paragraph_1948,
    paragraph_3004, paragraph_3503, paragraph_4232, paragraph_4535,
    paragraph_5119, paragraph_5725, paragraph_6307, paragraph_6477,
    paragraph_6965, paragraph_7403, paragraph_7595, paragraph_8309,
    paragraph_8737, paragraph_9072, paragraph_9482, paragraph_9958,
    paragraph_10864, paragraph_11261, paragraph_11565, paragraph_12813,
    paragraph_14152, paragraph_14453, paragraph_14709, paragraph_15044,
    paragraph_15609, paragraph_16149, paragraph_16450, paragraph_16942,
    paragraph_18439, paragraph_19387, paragraph_19693, paragraph_19823,
    paragraph_20501, paragraph_21030, paragraph_22161, paragraph_22238,
    paragraph_22454, paragraph_22815, paragraph_23019, paragraph_23158,
    paragraph_23428, paragraph_24031, paragraph_24123, paragraph_24609,
    paragraph_24837, paragraph_25414, paragraph_25544, paragraph_25626,
    paragraph_25761, paragraph_26884, paragraph_27894, paragraph_27958,
    paragraph_28544, paragraph_28940, paragraph_29331, paragraph_29629,
    paragraph_29707, paragraph_29890, paragraph_30114, paragraph_30495,
    paragraph_31182, paragraph_31565, paragraph_32154, paragraph_32622,
    paragraph_32971, paragraph_33351, paragraph_34534, paragraph_34769,
    paragraph_35036, paragraph_35457, paragraph_35572, paragraph_35927,
    paragraph_36060, paragraph_36743, paragraph_36826, paragraph_36931,
    paragraph_37290, paragraph_37695, paragraph_37931, paragraph_38153,
    paragraph_38304, paragraph_38453, paragraph_38590, paragraph_38797,
    paragraph_38875, paragraph_39074, paragraph_39331, paragraph_39551,
    paragraph_39748, paragraph_39974, paragraph_40251, paragraph_40594,
    paragraph_40810, paragraph_40965, paragraph_41017, paragraph_41112,
    paragraph_41189, paragraph_41288, paragraph_41374, paragraph_41616,
    paragraph_41939, paragraph_42050, paragraph_42160, paragraph_42280,
    paragraph_42352, paragraph_42451, paragraph_42659, paragraph_43073,
    paragraph_43146, paragraph_43252, paragraph_43313, paragraph_43647,
    paragraph_43962, paragraph_44261, paragraph_44735, paragraph_44950,
    paragraph_45441, paragraph_45620, paragraph_45712, paragraph_45813,
    paragraph_45884, paragraph_45944, paragraph_45999, paragraph_46090,
    paragraph_46277, paragraph_46547, paragraph_46946, paragraph_47617,
    paragraph_47882, paragraph_48691, paragraph_49123, paragraph_50130,
    paragraph_50560, paragraph_50859, paragraph_51148, paragraph_51395,
    paragraph_51601, paragraph_51863, paragraph_52075, paragraph_52337,
    paragraph_52682, paragraph_52833, paragraph_53107, paragraph_53476,
    paragraph_53541, paragraph_53724, paragraph_53936, paragraph_54028,
    paragraph_54138, paragraph_54199, paragraph_54351, paragraph_54433,
    paragraph_54967, paragraph_55113, paragraph_55318, paragraph_55553,
    paragraph_55843, paragraph_56021, paragraph_56263, paragraph_56518,
    paragraph_56668, paragraph_56752, paragraph_56961, paragraph_57031,
    paragraph_57108, paragraph_57201, paragraph_57273, paragraph_58010,
    paragraph_58064, paragraph_58359, paragraph_58525, paragraph_58748,
    paragraph_58815, paragraph_58900, paragraph_58981, paragraph_59052,
    paragraph_59114, paragraph_59185, paragraph_59233, paragraph_59277,
    paragraph_59339, paragraph_59404, paragraph_59479, paragraph_59521,
    paragraph_59598, paragraph_59667, paragraph_59733, paragraph_59807,
    paragraph_59878, paragraph_59925]

end Lean4Terms.Corporations.Alibaba.Amap.US.Privacy.Effective20260102Hc66007c0
