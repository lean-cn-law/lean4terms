import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca

open Lean4Terms.Agreements

-- 对象 · 双方对应的效果为隐私政策涵盖访问者及用户含组织员工成员等
def paragraph_90 : Clause :=
  clause 90 "@90" "2efe8c0788477da0" [
    express .parties .effect .provider [.«隐私政策涵盖访问者及用户含组织员工成员等»]]

-- 地区 · 平台可能依第十三节更新政策
def paragraph_463 : Clause :=
  clause 463 "@463" "3a1952efea8699d1" [
    express .provider .possibility .user [.«依第十三节更新政策»],
    express .parties .effect .provider [.«地域附件可能适用»]
      { required := [.«按国家地区有相应条款»] }]
    (needs := ["第十三节及适用附件"])

-- 阅读 · 用户被建议仔细阅读有疑问邮件联系或找客服
def paragraph_820 : Clause :=
  clause 820 "@820" "2b7cf6a0056cf210" [
    express .user .advice .provider [.«仔细阅读有疑问邮件联系或找客服»]]

-- 目的 · 以下按账号类型和功能分别列出收用目的
def paragraph_1042 : Clause :=
  clause 1042 "@1042" "4fc39c0121b1c212" [] (reason := "以下按账号类型和功能分别列出收用目的")

-- 注册 · 手机号或邮箱注册个人账号时，平台对应的效果为为个人数据控制者
def paragraph_1143 : Clause :=
  clause 1143 "@1143" "dd56da8cdd647ef5" [
    express .provider .effect .user [.«为个人数据控制者»] { required := [.«手机号或邮箱注册个人账号»] }]

-- 必要 · 创建钉钉账号时，用户应提供手机号或邮件地址及验证码
def paragraph_1387 : Clause :=
  clause 1387 "@1387" "b3ab4739a2a922b4" [
    express .user .duty .provider [.«提供手机号或邮件地址及验证码»] { required := [.«创建钉钉账号»] },
    express .user .effect .provider [.«无法开户»] { required := [.«未提供注册必要数据»] }] (sources := [1143])

-- 可选 · 用户可补充头像昵称手机号邮件经历标识性别生日地区等
def paragraph_1598 : Clause :=
  clause 1598 "@1598" "bba6ede7797987a2" [
    express .user .permission .provider [.«补充头像昵称手机号邮件经历标识性别生日地区等»]] (sources := [1143])

-- 联系 · 添加联系人时，用户应按方式提供个人信息或授权
def paragraph_1853 : Clause :=
  clause 1853 "@1853" "f67fc2cbf8eb1d59" [
    express .user .duty .provider [.«按方式提供个人信息或授权»] { required := [.«添加联系人»] }] (sources := [1143])

-- 输入 · 用户可用手机号邮件或钉钉标识添加
def paragraph_2024 : Clause :=
  clause 2024 "@2024" "9794fc93b94e95ab" [
    express .user .permission .provider [.«用手机号邮件或钉钉标识添加»]] (sources := [1853])

-- 扫描 · 扫码添加时，用户应授权相机或相册或二者
def paragraph_2096 : Clause :=
  clause 2096 "@2096" "8c2dcccab3c33852" [
    express .user .duty .provider [.«授权相机或相册或二者»] { required := [.«扫码添加»] }] (sources := [1853])

-- 导入 · 从设备通讯录添加时，用户应授权读取联系人
def paragraph_2171 : Clause :=
  clause 2171 "@2171" "8d4bba78e0a8c1b0" [
    express .user .duty .provider [.«授权读取联系人»] { required := [.«从设备通讯录添加»] }] (sources := [1853])

-- 聊天 · 单聊或群聊时，平台对应的效果为收用消息内容与收发双方发送时间等日志
def paragraph_2272 : Clause :=
  clause 2272 "@2272" "79bf575c60d519d7" [
    express .provider .effect .user [.«收用消息内容与收发双方发送时间等日志»]
      { alternatives := [.«单聊», .«群聊»] }] (sources := [1143])

-- 会议 · 音视频通话或会议或直播时，平台对应的效果为处理通信日志和网络状态
def paragraph_2468 : Clause :=
  clause 2468 "@2468" "f98aeed184609f4d" [
    express .provider .effect .user [.«处理通信日志和网络状态»] { alternatives := [.«音视频通话», .«会议», .«直播»] },
    express .provider .effect .user [.«存储录制文件»] { required := [.«使用会议录制»] },
    express .user .effect .provider [.«主持人保存录制文件»] { required := [.«使用会议录制», .«主持人»] },
    express .user .permission .provider [.«选择共享录制文件»]
      { required := [.«使用会议录制», .«主持人»] }] (sources := [1143])

-- 日历 · 创建日程或订阅日程或日历同步时，用户应提供日程信息
def paragraph_2852 : Clause :=
  clause 2852 "@2852" "57f5c9a42a29f9fd" [
    express .user .duty .provider [.«提供日程信息»] { alternatives := [.«创建日程», .«订阅日程», .«日历同步»] },
    express .user .permission .provider [.«授权访问设备日历以在钉钉展示»],
    express .parties .effect .provider [.«不展示本地日历且不影响其余日历功能»]
      { excluded := [.«已授权本地日历»] }] (sources := [1143])

-- 普通群 · 使用普通群时，用户应提供所上传输入发布传输分享的消息文件等
def paragraph_3337 : Clause :=
  clause 3337 "@3337" "1d64525f7b99bccb" [
    express .user .duty .provider [.«提供所上传输入发布传输分享的消息文件等»] { required := [.«使用普通群»] },
    express .user .effect .provider [.«普通群归个人所有»] { required := [.«使用普通群»] },
    express .user .permission .provider [.«添加任意联系人»] { required := [.«使用普通群»] },
    express .parties .effect .provider [.«不影响普通群使用»]
      { required := [.«使用普通群», .«离开组织»] }] (sources := [1143])

-- 听记 · 使用听记时，平台对应的效果为处理音视频与AI转录摘要待办及操作日志
def paragraph_3666 : Clause :=
  clause 3666 "@3666" "db7e3644260919b5" [
    express .provider .effect .user [.«处理音视频与AI转录摘要待办及操作日志»]
      { required := [.«使用听记»] }] (sources := [1143])

-- 组织 · 创建组织或加入组织时，组织对应的效果为组织为功能相关数据控制者
def paragraph_3807 : Clause :=
  clause 3807 "@3807" "d9f8f4b28622f9e4" [
    express .organization .effect .user [.«组织为功能相关数据控制者»] { alternatives := [.«创建组织», .«加入组织»] },
    express .provider .effect .organization [.«按组织指令受托处理功能数据»]
      { alternatives := [.«创建组织», .«加入组织»] },
    express .provider .effect .user [.«仍为个人账号数据控制者»]
      { alternatives := [.«创建组织», .«加入组织»] }] (sources := [1143])

-- 开通 · 创建组织时，用户应提供组织名地区行业人数及成员岗位
def paragraph_4464 : Clause :=
  clause 4464 "@4464" "ca536ac3af00f16f" [
    express .user .duty .provider [.«提供组织名地区行业人数及成员岗位»]
      { required := [.«创建组织»] }] (sources := [3807])

-- 邀请 · 复制链接邀请或分享二维码邀请或组织标识邀请时，用户无须提供受邀者个人信息
def paragraph_4617 : Clause :=
  clause 4617 "@4617" "e92c04cdb8e6adbe" [
    express .user .noDuty .provider [.«提供受邀者个人信息»]
      { alternatives := [.«复制链接邀请», .«分享二维码邀请», .«组织标识邀请»] },
    express .user .duty .provider [.«导入相应手机或邮件»] { alternatives := [.«手机号邀请», .«邮件邀请»] },
    express .otherUser .effect .user [.«收短信或邮件»] { alternatives := [.«手机号邀请», .«邮件邀请»] },
    express .otherUser .permission .organization [.«加入组织»]
      { required := [.«受邀者同意»],
        alternatives := [.«手机号邀请», .«邮件邀请»] }] (sources := [3807])

-- 通讯 · 通过通讯录设组织架构时，组织应提供所涉员工身份
def paragraph_5023 : Clause :=
  clause 5023 "@5023" "0d44957e62a3f08c" [
    express .organization .duty .provider [.«提供所涉员工身份»] { required := [.«通过通讯录设组织架构»] },
    express .administrator .permission .organization [.«决定具体字段»]] (sources := [3807])

-- 在线 · 使用组织在线文档时，平台对应的效果为收用文档内容和操作日志
def paragraph_5539 : Clause :=
  clause 5539 "@5539" "a7bd8aa427856b8f" [
    express .provider .effect .organization [.«收用文档内容和操作日志»]
      { required := [.«使用组织在线文档»] }] (sources := [3807])

-- 知识 · 使用组织知识库时，平台对应的效果为处理知识库内容及操作日志
def paragraph_5752 : Clause :=
  clause 5752 "@5752" "f1b9eeb68197eab6" [
    express .provider .effect .organization [.«处理知识库内容及操作日志»]
      { required := [.«使用组织知识库»] }] (sources := [3807])

-- 项目 · 使用组织项目时，平台对应的效果为处理项目内容任务及操作日志
def paragraph_5847 : Clause :=
  clause 5847 "@5847" "4d5d165eacd667db" [
    express .provider .effect .organization [.«处理项目内容任务及操作日志»]
      { required := [.«使用组织项目»] }] (sources := [3807])

-- 邮件 · 组织用公司域名邮箱时，平台对应的效果为处理地址收发内容和日志
def paragraph_5943 : Clause :=
  clause 5943 "@5943" "9685f4e0adecb5b6" [
    express .provider .effect .organization [.«处理地址收发内容和日志»]
      { required := [.«组织用公司域名邮箱»] }] (sources := [3807])

-- 钉盘 · 使用组织钉盘时，平台对应的效果为处理存储保存内容及文件操作日志
def paragraph_6125 : Clause :=
  clause 6125 "@6125" "d5b25e43d1e57f13" [
    express .provider .effect .organization [.«处理存储保存内容及文件操作日志»]
      { required := [.«使用组织钉盘»] }] (sources := [3807])

-- 表格 · 使用组织AI表格时，平台对应的效果为处理表格配置生成分析结果和操作日志
def paragraph_6239 : Clause :=
  clause 6239 "@6239" "589744bf249fb9a0" [
    express .provider .effect .organization [.«处理表格配置生成分析结果和操作日志»]
      { required := [.«使用组织AI表格»] }] (sources := [3807])

-- 人事 · 入离职管理时，组织应提供员工姓名职位联系方式等
def paragraph_6487 : Clause :=
  clause 6487 "@6487" "934c20a6c902fa9e" [
    express .organization .duty .provider [.«提供员工姓名职位联系方式等»] { required := [.«入离职管理»] },
    express .administrator .permission .organization [.«决定具体字段»]] (sources := [3807])

-- 考勤 · 人脸考勤时，用户应提供面部特征
def paragraph_6684 : Clause :=
  clause 6684 "@6684" "edbba28599baf8b4" [
    express .user .duty .provider [.«提供面部特征»] { required := [.«人脸考勤»] },
    express .user .duty .provider [.«提供位置信息»] { required := [.«定位考勤»] },
    express .provider .duty .user [.«仅点击打卡时收集位置»] { required := [.«定位考勤»] },
    express .provider .ban .user [.«持续跟踪轨迹»] { required := [.«定位考勤»] },
    express .user .duty .provider [.«提供无线网络信息»] { required := [.«无线网考勤»] }] (sources := [3807])

-- 目标 · 使用目标功能时，组织应提供员工目标关键结果与绩效
def paragraph_7045 : Clause :=
  clause 7045 "@7045" "f32adf3f3bfecf32" [
    express .organization .duty .provider [.«提供员工目标关键结果与绩效»]
      { required := [.«使用目标功能»] }] (sources := [3807])

-- 薪酬 · 薪酬管理时，组织应提供员工薪资
def paragraph_7134 : Clause :=
  clause 7134 "@7134" "4c195c8bc2a27cd9" [
    express .organization .duty .provider [.«提供员工薪资»] { required := [.«薪酬管理»] }] (sources := [3807])

-- 招聘 · 招聘功能时，组织应提供应聘简历
def paragraph_7228 : Clause :=
  clause 7228 "@7228" "60c79c2cb88cb5f1" [
    express .organization .duty .provider [.«提供应聘简历»] { required := [.«招聘功能»] }] (sources := [3807])

-- 审批 · 使用审批时，用户应提供审批上传内容
def paragraph_7352 : Clause :=
  clause 7352 "@7352" "9f5d0c9443ad44a4" [
    express .user .duty .provider [.«提供审批上传内容»] { required := [.«使用审批»] }] (sources := [3807])

-- 宜搭 · 使用宜搭时，用户应提供审批上传内容
def paragraph_7445 : Clause :=
  clause 7445 "@7445" "cdc7c45c1d1b0001" [
    express .user .duty .provider [.«提供审批上传内容»] { required := [.«使用宜搭»] }] (sources := [3807])

-- 群组 · 下项分别规定组织内外部群的成员限制
def paragraph_7540 : Clause :=
  clause 7540 "@7540" "810a00f3285e071a" [] (reason := "下项分别规定组织内外部群的成员限制")

-- 内外 · 内群或外群时，组织对应的效果为组织为群所有者及个人数据控制者
def paragraph_7610 : Clause :=
  clause 7610 "@7610" "1648fe6913f50d99" [
    express .organization .effect .user [.«组织为群所有者及个人数据控制者»] { alternatives := [.«内群», .«外群»] },
    express .provider .effect .organization [.«受托处理会话文件多媒体等»] { alternatives := [.«内群», .«外群»] },
    express .administrator .permission .user [.«添加组织内外成员»] { required := [.«外群»] },
    express .user .permission .otherUser [.«添加组织内外成员»] { required := [.«外群», .«群创建者»] },
    express .group .ban .provider [.«添加非组织成员»] { required := [.«内群»] },
    express .user .effect .provider [.«自动移出群»]
      { required := [.«已是群成员», .«离开组织»],
        alternatives := [.«内群», .«外群»] }] (sources := [3807, 7540])

-- 自建 · 组织可用接口和开发文档自建应用
def paragraph_8255 : Clause :=
  clause 8255 "@8255" "0747773321ea50fc" [
    express .organization .permission .provider [.«用接口和开发文档自建应用»],
    express .external .effect .user [.«开发者决定收集信息»] { required := [.«自建应用»] }] (sources := [3807])

-- 外部 · 第三方可开发上架第三方应用
def paragraph_8494 : Clause :=
  clause 8494 "@8494" "22a708bafedaf671" [
    express .external .permission .provider [.«开发上架第三方应用»],
    express .external .effect .user [.«独立服务商收用个人信息»] { required := [.«使用第三方服务»] },
    express .user .duty .provider [.«阅读同意提供方隐私政策»]
      { required := [.«使用第三方服务»] }] (sources := [3807])
    (needs := ["第三方隐私政策"])

-- 企业 · 组织分配企业账号登录时，组织对应的效果为全部所生个人数据唯一控制者
def paragraph_8854 : Clause :=
  clause 8854 "@8854" "bc138a80a8c5b2ec" [
    express .organization .effect .user [.«全部所生个人数据唯一控制者»] { required := [.«组织分配企业账号登录»] },
    express .provider .effect .organization [.«仅依指令受托处理»] { required := [.«组织分配企业账号登录»] }]

-- 范围 · 组织分配企业账号登录时，平台对应的效果为受托处理下列功能数据
def paragraph_9256 : Clause :=
  clause 9256 "@9256" "e0a1caeebb6ec3d2" [
    express .provider .effect .organization [.«受托处理下列功能数据»]
      { required := [.«组织分配企业账号登录»] }] (sources := [8854])

-- 消息 · 企业账号聊天时，平台对应的效果为处理发送内容及日志
def paragraph_9482 : Clause :=
  clause 9482 "@9482" "b4ea9624d8f03551" [
    express .provider .effect .organization [.«处理发送内容及日志»]
      { required := [.«企业账号聊天»] }] (sources := [9256])

-- 邮件 · 企业账号邮件时，平台对应的效果为处理地址收发内容和日志
def paragraph_9627 : Clause :=
  clause 9627 "@9627" "37b40056949a58d0" [
    express .provider .effect .organization [.«处理地址收发内容和日志»]
      { required := [.«企业账号邮件»] }] (sources := [9256])

-- 会议 · 企业账号会议时，平台对应的效果为处理通信日志网络状态及实时翻译数据
def paragraph_9750 : Clause :=
  clause 9750 "@9750" "5640f9b84fa38b64" [
    express .provider .effect .organization [.«处理通信日志网络状态及实时翻译数据»] { required := [.«企业账号会议»] },
    express .provider .effect .organization [.«存储录制文件»]
      { required := [.«企业账号会议», .«使用会议录制»] }] (sources := [9256])

-- 日程 · 企业账号日历时，平台对应的效果为处理创建订阅及同步日程
def paragraph_9995 : Clause :=
  clause 9995 "@9995" "2d0eda1cac68aa8d" [
    express .provider .effect .organization [.«处理创建订阅及同步日程»]
      { required := [.«企业账号日历»] }] (sources := [9256])

-- 云盘 · 企业账号云盘时，平台对应的效果为处理存储保存内容及文件操作日志
def paragraph_10115 : Clause :=
  clause 10115 "@10115" "c2b65e8872534900" [
    express .provider .effect .organization [.«处理存储保存内容及文件操作日志»]
      { required := [.«企业账号云盘»] }] (sources := [9256])

-- 在线 · 企业账号在线文档时，平台对应的效果为处理文档内容和操作日志
def paragraph_10306 : Clause :=
  clause 10306 "@10306" "ab301fdc0395c943" [
    express .provider .effect .organization [.«处理文档内容和操作日志»]
      { required := [.«企业账号在线文档»] }] (sources := [9256])

-- 表格 · 企业账号AI表格时，平台对应的效果为处理表格配置生成分析结果和操作日志
def paragraph_10430 : Clause :=
  clause 10430 "@10430" "7c477cba786a26cf" [
    express .provider .effect .organization [.«处理表格配置生成分析结果和操作日志»]
      { required := [.«企业账号AI表格»] }] (sources := [9256])

-- 听记 · 企业账号听记时，平台对应的效果为处理音视频与AI转录摘要待办及操作日志
def paragraph_10627 : Clause :=
  clause 10627 "@10627" "db7e3644260919b5" [
    express .provider .effect .organization [.«处理音视频与AI转录摘要待办及操作日志»]
      { required := [.«企业账号听记»] }] (sources := [9256])

-- 宜搭 · 企业账号宜搭时，平台对应的效果为处理审批及自定义流程上传内容
def paragraph_10775 : Clause :=
  clause 10775 "@10775" "f7a4c1d9c7c4caef" [
    express .provider .effect .organization [.«处理审批及自定义流程上传内容»]
      { required := [.«企业账号宜搭»] }] (sources := [9256])

-- 边界 · 组织分配企业账号登录时，组织对应的效果为企业决定可用功能并控制全部所生数据
def paragraph_10874 : Clause :=
  clause 10874 "@10874" "24521e7b2e7c2a7b" [
    express .organization .effect .user [.«企业决定可用功能并控制全部所生数据»]
      { required := [.«组织分配企业账号登录»] }] (sources := [8854])

-- 标识 · 平台对应的效果为使用Cookie及类似技术
def paragraph_11136 : Clause :=
  clause 11136 "@11136" "7954bee9fe0b15a7" [
    express .provider .effect .user [.«使用Cookie及类似技术»]] (needs := ["第六节"])

-- 权限 · 平台可能为稳定安全运行申请系统权限
def paragraph_11283 : Clause :=
  clause 11283 "@11283" "f56be6a4e992987d" [
    express .provider .possibility .user [.«为稳定安全运行申请系统权限»],
    express .user .permission .provider [.«依系统弹窗决定是否授权»],
    express .provider .possibility .user [.«随升级改变用途类别»],
    express .provider .duty .user [.«调整清单»] { required := [.«权限变化»] }]

-- 必要 · 法定必须提供数据或约定必须提供数据时，平台应另行通知并解释不提供后果
def paragraph_11670 : Clause :=
  clause 11670 "@11670" "5fda6e97503ac961" [
    express .provider .duty .user [.«另行通知并解释不提供后果»] { alternatives := [.«法定必须提供数据», .«约定必须提供数据»] },
    express .user .permission .provider [.«自选是否提供»] { excluded := [.«法定必须提供数据», .«约定必须提供数据»] },
    express .user .possibility .provider [.«部分服务受影响»] { required := [.«拒绝提供可选数据»] }]

-- 第三方 · 总句所称任何第三方是否包含本节列明的共享场合分读，销售另列
def paragraph_12000 : Clause :=
  clause 12000 "@12000" "f956aa714111a3df" [
    express .provider .ban .user [.«向第三方出售个人数据»] { excluded := [.«本人已同意出售»] },
    express .provider .ban .user [.«向第三方共享个人数据»]
      { excluded := [.«本人已同意共享»] } (reading := .allThirdParties),
    express .provider .ban .user [.«向第三方共享个人数据»]
      { excluded := [.«本人已同意共享», .«本节列明的共享场合»] } (reading := .listedSharingExceptions),
    express .provider .possibility .user [.«向关联方共享数据»] { required := [.«提供服务», .«所在地与功能涉及关联方»] },
    express .user .permission .provider [.«联系查询关联方»],
    express .provider .ban .user [.«向非关联方共享转移披露个人数据»]
      { excluded := [.«法定要求», .«外部第三方处理», .«商业转移», .«跨钉钉互通»] }]
    (needs := ["第十四节"])

-- 法律 · 适用法律法规要求或法律程序要求或执法要求时，平台应向第三方共享个人数据
def paragraph_12423 : Clause :=
  clause 12423 "@12423" "46ef7b6966c3915b" [
    express .provider .duty .user [.«向第三方共享个人数据»]
      { alternatives := [.«适用法律法规要求», .«法律程序要求», .«执法要求»] }] (sources := [12000])

-- 委外 · 本人已同意共享或企业账号且企业同意或指令时，平台可能向服务商承包商等第三方共享并依政策使用
def paragraph_12566 : Clause :=
  clause 12566 "@12566" "43d7fc7c2fc0b7fc" [
    express .provider .possibility .user [.«向服务商承包商等第三方共享并依政策使用»]
      { alternatives := [.«本人已同意共享», .«企业账号且企业同意或指令»] }] (sources := [12000])

-- 名称 · 第三方类别列
def paragraph_13087 : Clause :=
  clause 13087 "@13087" "3bafe8d3e243bb02" [] (reason := "第三方类别列")

-- 信息 · 共享信息列
def paragraph_13130 : Clause :=
  clause 13130 "@13130" "ca7e5fa4c6c30bb8" [] (reason := "共享信息列")

-- 目的 · 共享目的列
def paragraph_13149 : Clause :=
  clause 13149 "@13149" "6245e582bd9b8f0f" [] (reason := "共享目的列")

-- 应用 · 小程序和软件服务应用
def paragraph_13168 : Clause :=
  clause 13168 "@13168" "daec5dd540bf97e0" [] (sources := [12566]) (reason := "小程序和软件服务应用")

-- 范围 · 第三方应用时，双方适用顺序为具体共享信息以授权页为准
def paragraph_13252 : Clause :=
  clause 13252 "@13252" "1bc262cb23df95be" [
    express .parties .priority .provider [.«具体共享信息以授权页为准»]
      { required := [.«第三方应用»] }
      (takesPriority := ["授权页面"])] (sources := [13168])
    (needs := ["授权页面"])

-- 目的 · 第三方应用，本人已同意共享或企业账号且企业同意或指令时，平台可能为提供访问应用共享页面授权数据
def paragraph_13341 : Clause :=
  clause 13341 "@13341" "47d984bacd302a10" [
    express .provider .possibility .user [.«为提供访问应用共享页面授权数据»]
      { required := [.«第三方应用»],
        alternatives := [.«本人已同意共享», .«企业账号且企业同意或指令»] }] (sources := [13168, 13252])

-- 组件 · 第三方软件开发包
def paragraph_13387 : Clause :=
  clause 13387 "@13387" "4caa674004166245" [] (sources := [12566]) (reason := "第三方软件开发包")

-- 数据 · 双方对应的效果为具体数据视所用SDK而定
def paragraph_13404 : Clause :=
  clause 13404 "@13404" "cbbba53e65268d3e" [
    express .parties .effect .provider [.«具体数据视所用SDK而定»]] (sources := [13387])

-- 目的 · 本人已同意共享或企业账号且企业同意或指令时，平台可能为稳定和功能实现向组件共享数据
def paragraph_13429 : Clause :=
  clause 13429 "@13429" "324ce63a99193fa4" [
    express .provider .possibility .user [.«为稳定和功能实现向组件共享数据»]
      { alternatives := [.«本人已同意共享», .«企业账号且企业同意或指令»] }] (sources := [13387, 13404])

-- 转让 · 重组并购出售资产或清算时，平台应继续确保保密
def paragraph_13556 : Clause :=
  clause 13556 "@13556" "f4576650107b404e" [
    express .provider .duty .user [.«继续确保保密»] { required := [.«重组并购出售资产或清算»] },
    express .provider .duty .user [.«提前通知受影响用户»]
      { required := [.«重组并购出售资产或清算»],
        alternatives := [.«个人数据转移», .«改适用不同政策»] }] (sources := [12000])

-- 互通 · 平台对应的效果为与境内钉钉互通
def paragraph_13869 : Clause :=
  clause 13869 "@13869" "bef5495277d1d280" [
    express .provider .effect .user [.«与境内钉钉互通»],
    express .provider .duty .user [.«在互通必要范围与钉钉共享信息»]
      { alternatives := [.«与境内钉钉用户互动», .«使用钉钉提供功能»] },
    express .user .effect .provider [.«受境内钉钉协议及政策约束»]
      { required := [.«与境内钉钉用户互通»] }] (sources := [12000])
    (needs := ["钉钉服务协议", "钉钉隐私权政策"])

-- 指令 · 组织分配企业账号登录时，平台应依企业指令共享转移披露
def paragraph_14301 : Clause :=
  clause 14301 "@14301" "2e5e75ad6e3c7a53" [
    express .provider .duty .organization [.«依企业指令共享转移披露»] { required := [.«组织分配企业账号登录»] },
    express .provider .ban .organization [.«独立决定向第三方共享»]
      { required := [.«组织分配企业账号登录»],
        excluded := [.«提供服务必要», .«适用法律要求»] }]

-- 更新 · 用户可通过设置隐私或联系平台管理审阅更新个人数据
def paragraph_14741 : Clause :=
  clause 14741 "@14741" "0f4f0d853da442fe" [
    express .user .permission .provider [.«通过设置隐私或联系平台管理审阅更新个人数据»]] (needs := ["第十四节", "第十节第三项"])

-- 组织 · 组织分配企业账号登录时，双方适用顺序为企业政策及指令支配管理审阅更新
def paragraph_15031 : Clause :=
  clause 15031 "@15031" "93471144cd375cd0" [
    express .parties .priority .provider [.«企业政策及指令支配管理审阅更新»]
      { required := [.«组织分配企业账号登录»] }
      (takesPriority := ["企业政策和指令"]),
    express .user .advice .provider [.«联系企业管理员提出数据请求»]
      { required := [.«组织分配企业账号登录»] }]
    (needs := ["企业政策和指令"])

-- 导出 · 用户可邮件申请导出本人提供的数据副本
def paragraph_15324 : Clause :=
  clause 15324 "@15324" "cc48b389e1cb5a4f" [
    express .user .permission .provider [.«邮件申请导出本人提供的数据副本»],
    express .provider .duty .user [.«依法协助导出»] { required := [.«邮件申请导出本人提供的数据»] }]

-- 删除 · 用户可通过提供功能删除本人提供的数据
def paragraph_15544 : Clause :=
  clause 15544 "@15544" "21686696b87bf99d" [
    express .user .permission .provider [.«通过提供功能删除本人提供的数据»],
    express .user .permission .provider [.«联系平台»] { required := [.«自助删不掉»] },
    express .provider .possibility .user [.«依留存规则保留»] { required := [.«删除数据», .«第十二节可保留»] },
    express .provider .possibility .user [.«活动与备份系统副本删除滞后»]
      { required := [.«删除数据»] }]
    (needs := ["第十四节", "第十二节"])

-- 企业 · 组织分配企业账号登录且请求导出或删除时，用户应向企业提出导出或删除请求
def paragraph_15967 : Clause :=
  clause 15967 "@15967" "24fdce3c6adda7eb" [
    express .user .duty .organization [.«向企业提出导出或删除请求»] { required := [.«组织分配企业账号登录», .«请求导出或删除»] },
    express .provider .duty .organization [.«依法按企业指令协助答复»]
      { required := [.«组织分配企业账号登录», .«请求导出或删除»] }]

-- 退出 · 以下按管理员、个人或企业账号分别终止
def paragraph_16283 : Clause :=
  clause 16283 "@16283" "9ba053d1e3aaa67b" [] (reason := "以下按管理员、个人或企业账号分别终止")

-- 解散 · 组织管理员决定终止服务时，平台应删除或匿名化相关组织控制数据、保留个人账号
def paragraph_16335 : Clause :=
  clause 16335 "@16335" "dfc3789183e7e0a7" [
    express .provider .duty .user [.«删除或匿名化相关组织控制数据», .«保留个人账号»] { required := [.«组织管理员决定终止服务»] },
    express .provider .duty .user [.«依法删除或匿名化个人数据»]
      { required := [.«组织管理员决定终止服务», .«进一步要求终止个人账号»] },
    express .administrator .permission .provider [.«选组织经更多解散组织»]] (sources := [16283])

-- 个人 · 用户可经安全中心账号设置删除个人账号
def paragraph_16883 : Clause :=
  clause 16883 "@16883" "be5d210541d0cea1" [
    express .user .permission .provider [.«经安全中心账号设置删除个人账号»],
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化个人数据»] { required := [.«终止个人账号»] },
    express .user .advice .provider [.«终止前慎重考虑影响»]] (sources := [16283])

-- 企业 · 组织分配企业账号登录时，组织对应的效果为企业创建管理及终止账号
def paragraph_17281 : Clause :=
  clause 17281 "@17281" "3a5bdfb2ebc54bee" [
    express .organization .effect .user [.«企业创建管理及终止账号»] { required := [.«组织分配企业账号登录»] },
    express .user .effect .provider [.«无法独立终止企业账号»] { required := [.«组织分配企业账号登录»] },
    express .provider .duty .organization [.«依法按企业指令处理相关数据»]
      { alternatives := [.«企业停用账号», .«企业撤销账号», .«企业终止付费订阅»] },
    express .user .advice .provider [.«联系企业管理员»] { required := [.«希望终止或停用企业账号»] },
    express .parties .effect .provider [.«不影响独立个人账号»]
      { required := [.«企业账号终止»] }] (sources := [16283])

-- 标识 · 平台对应的效果为用标识本地存储像素等保障便利个性安全完整
def paragraph_17977 : Clause :=
  clause 17977 "@17977" "cd92912cd752a644" [
    express .provider .effect .user [.«用标识本地存储像素等保障便利个性安全完整»]]

-- 详情 · 用户被建议参见完整标识政策
def paragraph_18190 : Clause :=
  clause 18190 "@18190" "7c167a08a0d583e6" [
    express .user .advice .provider [.«参见完整标识政策»]] (needs := ["DingTalk标识政策@ADUCK"])

-- 措施 · 平台应按行业标准落实商业合理的组织技术保护
def paragraph_18404 : Clause :=
  clause 18404 "@18404" "17d91e295474dee6" [
    express .provider .duty .user [.«按行业标准落实商业合理的组织技术保护»]]

-- 分类 · 平台对应的效果为含培训审计加密访问控制监控等管理技术和实体措施
def paragraph_18614 : Clause :=
  clause 18614 "@18614" "7793369f41f91b88" [
    express .provider .effect .user [.«含培训审计加密访问控制监控等管理技术和实体措施»]] (sources := [18404])

-- 注意 · 平台声明免于承担传输绝对安全保证
def paragraph_18937 : Clause :=
  clause 18937 "@18937" "4b01432e4be3d5ac" [
    express .provider .disclaimer .user [.«传输绝对安全保证»],
    express .user .advice .provider [.«不对外透露账号密码等私密信息»]]

-- 服务器 · 平台对应的效果为服务器位于新加坡
def paragraph_19247 : Clause :=
  clause 19247 "@19247" "90e4ed9066d2b09c" [
    express .provider .effect .user [.«服务器位于新加坡»]]

-- 跨境 · 平台可能为全球服务及履约跨境处理存储
def paragraph_19433 : Clause :=
  clause 19433 "@19433" "389a0dac3dc4bfa4" [
    express .provider .possibility .user [.«为全球服务及履约跨境处理存储»],
    express .provider .duty .user [.«各地确保同等保护»]]

-- 合规 · 平台应遵守适用法律并保障接收方充分保护
def paragraph_19763 : Clause :=
  clause 19763 "@19763" "e2ea9791aeba50ba" [
    express .provider .duty .user [.«遵守适用法律并保障接收方充分保护»]] (sources := [19433])

-- 统一 · 平台应全球实施相同保护
def paragraph_19958 : Clause :=
  clause 19958 "@19958" "b45990ccf6ce6c0e" [
    express .provider .duty .user [.«全球实施相同保护»]] (sources := [19433])

-- 投诉 · 收到无法直接解决的传输投诉时，平台应配合适当监管机关
def paragraph_20070 : Clause :=
  clause 20070 "@20070" "c3787727eea64437" [
    express .provider .duty .authority [.«配合适当监管机关»]
      { required := [.«收到无法直接解决的传输投诉»] }] (sources := [19433])

-- 停止 · 保障被违反或保障无法履行时，平台应立即停止传输和处理相关信息
def paragraph_20260 : Clause :=
  clause 20260 "@20260" "c3930594ad73501d" [
    express .provider .duty .user [.«立即停止传输和处理相关信息»]
      { alternatives := [.«保障被违反», .«保障无法履行»] }] (sources := [19433])

-- 年龄 · 未达十六或当地适用最低年龄时，平台不得明知而收集索取未成年人数据
def paragraph_20480 : Clause :=
  clause 20480 "@20480" "beda859ece997521" [
    express .provider .ban .user [.«明知而收集索取未成年人数据»] { required := [.«未达十六或当地适用最低年龄»] },
    express .minor .duty .provider [.«先获监护同意后使用»] { required := [.«未达十六或当地适用最低年龄»] },
    express .provider .duty .user [.«删除所涉数据»] { required := [.«发现未成年人未经监护同意提供数据»] },
    express .user .permission .provider [.«联系平台»]]

-- 范围 · 双方对应的效果为适用全部国际钉钉服务、链接不含背书且不控制第三方处理
def paragraph_20964 : Clause :=
  clause 20964 "@20964" "4ddfe611ff2a9179" [
    express .parties .effect .provider [.«适用全部国际钉钉服务», .«链接不含背书且不控制第三方处理»],
    express .user .advice .provider [.«检查第三方隐私政策»]]

-- 冲突 · 政策与法规冲突且法律允许时，双方对应的效果为依法以符合原意的条款替换且其余有效
def paragraph_21384 : Clause :=
  clause 21384 "@21384" "ccbc3a3dde5ead2d" [
    express .parties .effect .provider [.«依法以符合原意的条款替换且其余有效»] { required := [.«政策与法规冲突», .«法律允许»] }]

-- 企业 · 组织分配企业账号登录时，双方对应的效果为平台说明受托行为企业政策管企业控制行为
def paragraph_21634 : Clause :=
  clause 21634 "@21634" "1a42d9894c588d0e" [
    express .parties .effect .provider [.«平台说明受托行为企业政策管企业控制行为»] { required := [.«组织分配企业账号登录»] },
    express .parties .priority .provider [.«企业政策优先»]
      { required := [.«组织分配企业账号登录», .«就企业控制者义务有冲突»] }
      (takesPriority := ["企业隐私政策"])]
    (needs := ["企业隐私政策"])

-- 权利 · 下述权利受本节程序及限制约束
def paragraph_22125 : Clause :=
  clause 22125 "@22125" "8b57e732642109d3" [] (reason := "下述权利受本节程序及限制约束")

-- 访问 · 用户可请求访问个人数据
def paragraph_22167 : Clause :=
  clause 22167 "10.a)" "0b90dbac2b500a5c" [
    express .user .claim .provider [.«访问个人数据»]] (sources := [22125])

-- 携带 · 用户可请求携带个人数据
def paragraph_22210 : Clause :=
  clause 22210 "10.b)" "d5466b2d1900eccf" [
    express .user .claim .provider [.«携带个人数据»]] (sources := [22125])

-- 准确 · 个人数据不完整或个人数据不准确时，用户可请求更正个人数据
def paragraph_22244 : Clause :=
  clause 22244 "10.c)" "21e7051dd94bae5c" [
    express .user .claim .provider [.«更正个人数据»] { alternatives := [.«个人数据不完整», .«个人数据不准确»] },
    express .user .duty .provider [.«提供真实准确合法有效完整信息并及时维护更新»]] (sources := [22125])

-- 限制 · 法律许可且符合第十二节留存规则时，用户可请求删除或限制处理
def paragraph_22516 : Clause :=
  clause 22516 "10.d)" "8279761d3db8a4e7" [
    express .user .claim .provider [.«删除或限制处理»]
      { required := [.«法律许可», .«符合第十二节留存规则»] }] (sources := [22125])
    (needs := ["第十二节"])

-- 反对 · 法律许可时，用户可反对包括直销在内的处理
def paragraph_22670 : Clause :=
  clause 22670 "10.e)" "3cd49aff1fd484a1" [
    express .user .permission .provider [.«反对包括直销在内的处理»]
      { required := [.«法律许可»] }] (sources := [22125])

-- 撤回 · 用户可撤回同意
def paragraph_22813 : Clause :=
  clause 22813 "10.f)" "d1854dc60962d377" [
    express .user .permission .provider [.«撤回同意»],
    express .parties .effect .provider [.«不影响此前处理合法性»]
      { required := [.«撤回同意»] }] (sources := [22125])

-- 退出 · 用户可依第五节终止账号
def paragraph_22942 : Clause :=
  clause 22942 "10.g)" "4e5a241d2e7c5fe2" [
    express .user .permission .provider [.«依第五节终止账号»]] (sources := [22125]) (needs := ["第五节"])

-- 费用 · 排除请求无依据或请求明显过度时，双方对应的效果为行权免费
def paragraph_23036 : Clause :=
  clause 23036 "@23036" "57f658a91d1397de" [
    express .parties .effect .provider [.«行权免费»] { excluded := [.«请求无依据», .«请求明显过度»] },
    express .user .permission .provider [.«通过客服或邮件联系»],
    express .provider .power .user [.«合理收费或拒绝»] { alternatives := [.«请求无依据», .«请求明显过度»] },
    express .provider .possibility .user [.«履行前要求身份信息核验»]] (sources := [22125])

-- 回应 · 收到行权请求时，平台尽力尽快原则一个月内答复
def paragraph_23423 : Clause :=
  clause 23423 "@23423" "a43cab4e857cc686" [
    express .provider .effort .user [.«尽快原则一个月内答复»] { required := [.«收到行权请求»] },
    express .provider .possibility .user [.«再延长两个月»] { required := [.«请求数量或复杂度需要»] },
    express .provider .duty .user [.«一个月内通知»] { required := [.«延长行权处理期»] },
    express .provider .possibility .user [.«拒绝请求»] { required := [.«适用法律允许拒绝»] },
    express .provider .duty .user [.«拒绝请求»] { required := [.«适用法律要求拒绝»] },
    express .provider .duty .user [.«说明理由»]
      { required := [.«依法拒绝请求»],
        excluded := [.«法规限制说明»] }] (sources := [22125])

-- 限制 · 有法律依据处理或提供将披露他人数据或法律禁止披露时，平台可能限制上述权利
def paragraph_23841 : Clause :=
  clause 23841 "@23841" "1ca435bedeb7217d" [
    express .provider .possibility .user [.«限制上述权利»]
      { alternatives := [.«有法律依据处理», .«提供将披露他人数据», .«法律禁止披露»] }] (sources := [22125])

-- 企业 · 组织分配企业账号登录且提出权利请求时，用户应先向企业行权
def paragraph_24106 : Clause :=
  clause 24106 "@24106" "a66eb97f532b2c02" [
    express .user .duty .organization [.«先向企业行权»] { required := [.«组织分配企业账号登录», .«提出权利请求»] },
    express .provider .duty .organization [.«依法协助企业答复»] { required := [.«组织分配企业账号登录», .«提出权利请求»] },
    express .user .permission .provider [.«联系平台»]
      { required := [.«组织分配企业账号登录»],
        alternatives := [.«企业无法解决», .«对企业处理有疑虑»] },
    express .provider .duty .user [.«在法律合同范围合理协助»]
      { required := [.«组织分配企业账号登录», .«就前述疑虑或未解决事项联系平台»] }] (sources := [22125])

-- 营销 · 平台可能发送营销推广材料
def paragraph_24820 : Clause :=
  clause 24820 "@24820" "f257d7b6ad01dcfc" [
    express .provider .possibility .user [.«发送营销推广材料»],
    express .provider .duty .user [.«事先征同意»] { required := [.«发送营销推广材料», .«适用法律要求同意»] },
    express .user .permission .provider [.«随时撤回并联系停收»],
    express .parties .effect .provider [.«不影响此前处理»] { required := [.«撤回营销同意»] }]

-- 企业 · 组织分配企业账号登录时，平台不得自主发送营销推广材料
def paragraph_25146 : Clause :=
  clause 25146 "@25146" "c9c6d477a302a937" [
    express .provider .ban .user [.«自主发送营销推广材料»] { required := [.«组织分配企业账号登录»] },
    express .provider .duty .organization [.«营销通讯遵循企业指令政策»] { required := [.«组织分配企业账号登录»] }]

-- 留存 · 平台应目的所需时间内保留数据
def paragraph_25422 : Clause :=
  clause 25422 "@25422" "7c072d7c3645c466" [
    express .provider .duty .user [.«目的所需时间内保留数据»]]

-- 交易 · 平台对应的效果为考虑交易查询与投诉所需记录
def paragraph_25603 : Clause :=
  clause 25603 "12.A" "66ccbad7b7d83549" [
    express .provider .effect .user [.«考虑交易查询与投诉所需记录»]] (sources := [25422])

-- 质量 · 平台对应的效果为考虑服务安全质量
def paragraph_25746 : Clause :=
  clause 25746 "12.B" "eab288bac9079ca2" [
    express .provider .effect .user [.«考虑服务安全质量»]] (sources := [25422])

-- 法律 · 平台对应的效果为考虑法定留存期限
def paragraph_25822 : Clause :=
  clause 25822 "12.C" "58503277a1792380" [
    express .provider .effect .user [.«考虑法定留存期限»]] (sources := [25422])

-- 同意 · 平台对应的效果为考虑是否同意更长留存
def paragraph_25914 : Clause :=
  clause 25914 "12.D" "b82cdb1e825dc235" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [25422])

-- 争议 · 平台对应的效果为考虑解决争议与执行协议
def paragraph_25971 : Clause :=
  clause 25971 "12.E" "d21e8f3830191779" [
    express .provider .effect .user [.«考虑解决争议与执行协议»]] (sources := [25422])

-- 删除 · 收到适用的删除请求，排除法定必须保留时，平台应删除个人数据
def paragraph_26027 : Clause :=
  clause 26027 "@26027" "b331c4adfac2157c" [
    express .provider .duty .user [.«删除个人数据»]
      { required := [.«收到适用的删除请求»],
        excluded := [.«法定必须保留»] },
    express .provider .power .user [.«随时不预告删除个人数据»],
    express .provider .disclaimer .user [.«由此产生的赔偿责任»] { required := [.«行使不预告删除权»] },
    express .user .permission .provider [.«联系平台了解具体期限»]]

-- 企业 · 组织分配企业账号登录时，组织对应的效果为依法决定数据留存
def paragraph_26412 : Clause :=
  clause 26412 "@26412" "7afebb95c0d73bcd" [
    express .organization .effect .user [.«依法决定数据留存»] { required := [.«组织分配企业账号登录»] },
    express .provider .duty .organization [.«依企业指令保留或删除»]
      { required := [.«组织分配企业账号登录»],
        excluded := [.«平台优先法定留存义务»] },
    express .provider .priority .user [.«法定留存优先»]
      { required := [.«组织分配企业账号登录», .«平台优先法定留存义务»] }
      (takesPriority := ["第十二节企业账号段"])]
    (needs := ["第十二节企业账号段"])

-- 更新 · 平台可能因法律技术业务变化更新
def paragraph_26789 : Clause :=
  clause 26789 "@26789" "72d959ac70ebc371" [
    express .provider .possibility .user [.«因法律技术业务变化更新»],
    express .provider .duty .user [.«以系统消息设置发布等方式适当通知», .«依重要性依法决定是否征同意»] { required := [.«更新政策»] },
    express .user .permission .provider [.«在设置访问最新政策»]]

-- 企业 · 组织分配企业账号登录且政策重大变化时，平台应按协议通知企业
def paragraph_27334 : Clause :=
  clause 27334 "@27334" "80980f4fad425db5" [
    express .provider .duty .organization [.«按协议通知企业»] { required := [.«组织分配企业账号登录», .«政策重大变化»] },
    express .organization .duty .user [.«告知用户»] { required := [.«组织分配企业账号登录», .«变化可能影响其个人数据处理»] }]

-- 渠道 · 政策疑问或有关个人数据处理时，用户可通过助手客服或邮件联系
def paragraph_27666 : Clause :=
  clause 27666 "@27666" "adcff63e10f71ed6" [
    express .user .permission .provider [.«通过助手客服或邮件联系»] { alternatives := [.«政策疑问», .«有关个人数据处理»] }]

-- 争议 · 隐私或数据使用疑虑未获满意解决时，用户可免费联系美国第三方争议解决机构
def paragraph_27948 : Clause :=
  clause 27948 "@27948" "8bdc6fc2fd2448a7" [
    express .user .permission .provider [.«免费联系美国第三方争议解决机构»]
      { required := [.«隐私或数据使用疑虑未获满意解决»] }]
    (needs := ["TRUSTe争议渠道"])

-- 企业 · 组织分配企业账号登录且对企业处理有疑虑时，用户被建议直接联系企业管理员
def paragraph_28186 : Clause :=
  clause 28186 "@28186" "e94f4a88e77818e9" [
    express .user .advice .provider [.«直接联系企业管理员»] { required := [.«组织分配企业账号登录», .«对企业处理有疑虑»] }]

-- 属地 · 位于相应地区时，双方对应的效果为地区附件补充一般政策
def paragraph_28390 : Clause :=
  clause 28390 "@28390" "8859f67e92d1769c" [
    express .parties .effect .provider [.«地区附件补充一般政策»] { required := [.«位于相应地区»] },
    express .parties .priority .provider [.«附件优先»]
      { required := [.«位于相应地区», .«附件与一般条款冲突»] }
      (takesPriority := ["附件适用总说明"])]
    (needs := ["附件适用总说明"])

-- 责任 · 组织分配企业账号登录且由钉钉为企业受托处理且位于相应地区时，组织应承担附件控制者义务
def paragraph_28630 : Clause :=
  clause 28630 "@28630" "01074e8bf01b36c8" [
    express .organization .duty .user [.«承担附件控制者义务»]
      { required := [.«组织分配企业账号登录», .«由钉钉为企业受托处理», .«位于相应地区»] },
    express .provider .duty .organization [.«依法依指令协助企业履行附件义务»]
      { required := [.«组织分配企业账号登录», .«由钉钉为企业受托处理», .«位于相应地区»] },
    express .user .advice .provider [.«查阅企业隐私政策»]
      { required := [.«组织分配企业账号登录»] }] (sources := [28390])

-- 区域 · 位于欧洲经济区或英国时，双方对应的效果为附件一适用
def paragraph_29380 : Clause :=
  clause 29380 "@29380" "f1c3ef56afba2ab8" [
    express .parties .effect .provider [.«附件一适用»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [28390])

-- 基础 · 以下仅限附件一列举之依据和目的
def paragraph_29519 : Clause :=
  clause 29519 "@29519" "f4048d020fd17c55" [] (sources := [29380]) (reason := "以下仅限附件一列举之依据和目的")

-- 利益 · 位于欧洲经济区或英国且具备正当利益时，平台对应的效果为列正当利益为处理依据
def paragraph_29618 : Clause :=
  clause 29618 "@29618" "c6da3c2550fdca55" [
    express .provider .effect .user [.«列正当利益为处理依据»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益»] }] (sources := [29519])

-- 识别 · 位于欧洲经济区或英国且具备正当利益时，平台对应的效果为识别并提供一致体验
def paragraph_29733 : Clause :=
  clause 29733 "@29733" "5a538716db4894b7" [
    express .provider .effect .user [.«识别并提供一致体验»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益»] }] (sources := [29618])

-- 投诉 · 位于欧洲经济区或英国且具备正当利益时，平台对应的效果为回应意见投诉
def paragraph_29855 : Clause :=
  clause 29855 "@29855" "cbb570db9dad943b" [
    express .provider .effect .user [.«回应意见投诉»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益»] }] (sources := [29618])

-- 维护 · 位于欧洲经济区或英国且具备正当利益时，平台对应的效果为维护改进优化服务
def paragraph_29936 : Clause :=
  clause 29936 "@29936" "95a7cb1fc1b8c42f" [
    express .provider .effect .user [.«维护改进优化服务»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益»] }] (sources := [29618])

-- 展示 · 位于欧洲经济区或英国且具备正当利益时，平台对应的效果为个性化展示
def paragraph_30020 : Clause :=
  clause 30020 "@30020" "b6c238b04f33275e" [
    express .provider .effect .user [.«个性化展示»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益»] }] (sources := [29618])

-- 法律 · 位于欧洲经济区或英国且具备正当利益且确有必要时，平台对应的效果为法律主张合规监管调查处理含诉讼披露
def paragraph_30073 : Clause :=
  clause 30073 "@30073" "12b0ebc88abb1b36" [
    express .provider .effect .user [.«法律主张合规监管调查处理含诉讼披露»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益», .«确有必要»] }] (sources := [29618])

-- 通知 · 位于欧洲经济区或英国且具备正当利益且变更通知适用时，平台对应的效果为通知服务变化
def paragraph_30275 : Clause :=
  clause 30275 "@30275" "9ce3c76bce99a739" [
    express .provider .effect .user [.«通知服务变化»]
      { required := [.«位于欧洲经济区或英国», .«具备正当利益», .«变更通知适用»] }] (sources := [29618])

-- 同意 · 位于欧洲经济区或英国且本人同意时，平台对应的效果为列本人同意为依据
def paragraph_30342 : Clause :=
  clause 30342 "@30342" "6a2703a116f5ce6b" [
    express .provider .effect .user [.«列本人同意为依据»]
      { required := [.«位于欧洲经济区或英国», .«本人同意»] }] (sources := [29519])

-- 推广 · 位于欧洲经济区或英国且本人同意时，平台对应的效果为提供服务信息营销或其他通讯
def paragraph_30374 : Clause :=
  clause 30374 "@30374" "76af83ecdd885d74" [
    express .provider .effect .user [.«提供服务信息营销或其他通讯»]
      { required := [.«位于欧洲经济区或英国», .«本人同意»] }] (sources := [30342])

-- 标识 · 位于欧洲经济区或英国且本人同意时，平台对应的效果为依第六节和届时告知设置标识
def paragraph_30519 : Clause :=
  clause 30519 "@30519" "ac2456e05c861511" [
    express .provider .effect .user [.«依第六节和届时告知设置标识»]
      { required := [.«位于欧洲经济区或英国», .«本人同意»] }] (sources := [30342])
    (needs := ["第六节"])

-- 目的 · 位于欧洲经济区或英国且另征同意并取得时，平台对应的效果为依届时说明的目的使用数据
def paragraph_30726 : Clause :=
  clause 30726 "@30726" "fc56dc7ac16199ac" [
    express .provider .effect .user [.«依届时说明的目的使用数据»]
      { required := [.«位于欧洲经济区或英国», .«另征同意并取得»] }] (sources := [30342])

-- 义务 · 位于欧洲经济区或英国且履行法定义务所必需时，平台对应的效果为列法定义务必要为依据
def paragraph_30845 : Clause :=
  clause 30845 "@30845" "ff5f16182bb14f71" [
    express .provider .effect .user [.«列法定义务必要为依据»]
      { required := [.«位于欧洲经济区或英国», .«履行法定义务所必需»] }] (sources := [29519])

-- 机关 · 位于欧洲经济区或英国且履行法定义务所必需时，平台对应的效果为回应政府执法调查及遵守法律法院命令
def paragraph_30948 : Clause :=
  clause 30948 "@30948" "e50bf2e22ec5da97" [
    express .provider .effect .user [.«回应政府执法调查及遵守法律法院命令»]
      { required := [.«位于欧洲经济区或英国», .«履行法定义务所必需»] }] (sources := [30845])

-- 汇总 · 位于欧洲经济区或英国时，双方对应的效果为汇总指匿名去标识不可关联特定个人
def paragraph_31129 : Clause :=
  clause 31129 "@31129" "a855bf033ff66ebf" [
    express .parties .effect .provider [.«汇总指匿名去标识不可关联特定个人»] { required := [.«位于欧洲经济区或英国»] },
    express .provider .possibility .user [.«汇总或收集汇总数据用于分析研发研究并可分享发布»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [29380])

-- 禁止 · 位于欧洲经济区或英国时，平台可能通过服务标识等收集并与第三方分享汇总数据
def paragraph_31628 : Clause :=
  clause 31628 "@31628" "796ad7ada390b679" [
    express .provider .possibility .user [.«通过服务标识等收集并与第三方分享汇总数据»] { required := [.«位于欧洲经济区或英国»] },
    express .provider .duty .user [.«保持匿名或去标识形态»] { required := [.«位于欧洲经济区或英国»] },
    express .provider .ban .user [.«尝试重新识别»]
      { required := [.«位于欧洲经济区或英国»],
        excluded := [.«法律要求»] }] (sources := [29380])

-- 地点 · 位于欧洲经济区或英国时，平台对应的效果为第一节信息存储新加坡
def paragraph_32067 : Clause :=
  clause 32067 "@32067" "1cadc243c8531201" [
    express .provider .effect .user [.«第一节信息存储新加坡»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [29380])

-- 远程 · 位于欧洲经济区或英国且确有必要且严格安全及授权控制时，平台可能为维护支持排错与安全给集团部分实体有限远程权限
def paragraph_32235 : Clause :=
  clause 32235 "@32235" "bfe28d98323170e7" [
    express .provider .possibility .user [.«为维护支持排错与安全给集团部分实体有限远程权限»]
      { required := [.«位于欧洲经济区或英国», .«确有必要», .«严格安全及授权控制»] }] (sources := [29380])

-- 关联 · 位于欧洲经济区或英国时，平台对应的效果为依第二节向可能在境外的关联方披露共享
def paragraph_32554 : Clause :=
  clause 32554 "@32554" "30a9b3fcc63edee9" [
    express .provider .effect .user [.«依第二节向可能在境外的关联方披露共享»] { required := [.«位于欧洲经济区或英国»] },
    express .external .duty .user [.«按适用法律和适当安全措施处理»]
      { required := [.«位于欧洲经济区或英国», .«关联方接收»] }] (sources := [29380])

-- 出境 · 位于欧洲经济区或英国且信息转出欧洲经济区英国或瑞士时，平台对应的效果为依欧委会标准条款确保保护
def paragraph_32888 : Clause :=
  clause 32888 "@32888" "b1687aa614542940" [
    express .provider .effect .user [.«依欧委会标准条款确保保护»]
      { required := [.«位于欧洲经济区或英国», .«信息转出欧洲经济区英国或瑞士»] },
    express .user .permission .provider [.«联系保护官了解或索取标准条款»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [29380])

-- 安全 · 位于欧洲经济区或英国时，平台应各地统一高标准保护并约束所有接收方保密
def paragraph_33304 : Clause :=
  clause 33304 "@33304" "576be547faaa4baa" [
    express .provider .duty .user [.«各地统一高标准保护并约束所有接收方保密»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [29380])

-- 询问 · 位于欧洲经济区或英国且政策或数据处理疑问时，用户被建议联系保护官
def paragraph_33560 : Clause :=
  clause 33560 "@33560" "3e061a9c11ee9245" [
    express .user .advice .provider [.«联系保护官»]
      { required := [.«位于欧洲经济区或英国», .«政策或数据处理疑问»] }] (sources := [29380])

-- 邮件 · 位于欧洲经济区或英国时，用户可邮件联系
def paragraph_33748 : Clause :=
  clause 33748 "@33748" "4468728cf020ce35" [
    express .user .permission .provider [.«邮件联系»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [33560])

-- 电话 · 位于欧洲经济区或英国时，用户可电话联系
def paragraph_33791 : Clause :=
  clause 33791 "@33791" "59105a59ef56e2dd" [
    express .user .permission .provider [.«电话联系»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [33560])

-- 邮寄 · 位于欧洲经济区或英国时，用户可寄信联系新加坡保护官
def paragraph_33815 : Clause :=
  clause 33815 "@33815" "9e3f74824ae0ffa1" [
    express .user .permission .provider [.«寄信联系新加坡保护官»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [33560])

-- 欧盟 · 位于欧洲经济区或英国时，平台对应的效果为指定荷兰公司为欧盟代表
def paragraph_33936 : Clause :=
  clause 33936 "@33936" "bc9eebc670599fd0" [
    express .provider .effect .user [.«指定荷兰公司为欧盟代表»] { required := [.«位于欧洲经济区或英国»] },
    express .user .permission .provider [.«邮件联系欧盟代表»]
      { required := [.«位于欧洲经济区或英国»] }] (sources := [29380])

-- 加州 · 总说明写所在地，本附件写居民。以下以附件二适用为条件
def paragraph_34158 : Clause :=
  clause 34158 "@34158" "f412da0725d7194a" [
    express .parties .effect .provider [.«附件二适用»]
      { required := [.«加州居民»] } (reading := .californiaResidence),
    express .parties .effect .provider [.«附件二适用»]
      { required := [.«加州居民», .«位于加州»] } (reading := .residenceAndPresence)] (sources := [28390])

-- 权利 · 附件二适用时，双方对应的效果为权利依附件二第五节
def paragraph_34303 : Clause :=
  clause 34303 "@34303" "ae02231dec47f4a7" [
    express .parties .effect .provider [.«权利依附件二第五节»]
      { required := [.«附件二适用»] }] (sources := [34158])

-- 收集 · 附件二适用时，双方对应的效果为涵盖可直接或间接关联消费者家庭设备的数据
def paragraph_34453 : Clause :=
  clause 34453 "@34453" "45378d223c24fa93" [
    express .parties .effect .provider [.«涵盖可直接或间接关联消费者家庭设备的数据»] { required := [.«附件二适用»] },
    express .group .possibility .provider [.«平台或组织在过去十二个月内可能收集下列各类信息»]
      { required := [.«附件二适用»] }] (sources := [34158])

-- 标识 · 附件二适用时，相关主体可能十二个月内收钉钉标识和邮箱
def paragraph_34821 : Clause :=
  clause 34821 "2.A" "ae5e2110a46fb073" [
    express .group .possibility .provider [.«十二个月内收钉钉标识和邮箱»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 记录 · 附件二适用时，相关主体可能十二个月内收姓名电话
def paragraph_34887 : Clause :=
  clause 34887 "2.B" "0350ac8b93bc0274" [
    express .group .possibility .provider [.«十二个月内收姓名电话»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 特征 · 附件二适用时，相关主体可能十二个月内收性别生日
def paragraph_35043 : Clause :=
  clause 35043 "2.C" "890670c034d5cb68" [
    express .group .possibility .provider [.«十二个月内收性别生日»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 网络 · 附件二适用时，相关主体可能十二个月内收聊天音视频日志
def paragraph_35160 : Clause :=
  clause 35160 "2.D" "a045c15b3687aae8" [
    express .group .possibility .provider [.«十二个月内收聊天音视频日志»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 内容 · 附件二适用时，相关主体可能十二个月内收音视频内容
def paragraph_35377 : Clause :=
  clause 35377 "2.E" "829e402ef895e6d1" [
    express .group .possibility .provider [.«十二个月内收音视频内容»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 工作 · 附件二适用时，相关主体可能十二个月内收经历任职绩效简历等
def paragraph_35460 : Clause :=
  clause 35460 "2.F" "40cbdb9d85b8622c" [
    express .group .possibility .provider [.«十二个月内收经历任职绩效简历等»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 推断 · 附件二适用时，相关主体可能十二个月内收偏好等推断
def paragraph_35817 : Clause :=
  clause 35817 "2.G" "1a7e14cf3ae0c9fb" [
    express .group .possibility .provider [.«十二个月内收偏好等推断»]
      { required := [.«附件二适用»] }] (sources := [34453])

-- 来源 · 以下为两类来源
def paragraph_35931 : Clause :=
  clause 35931 "@35931" "7ffc98f29cd589c9" [] (sources := [34158]) (reason := "以下为两类来源")

-- 直接 · 附件二适用时，平台对应的效果为直接获取用户提供的信息
def paragraph_36028 : Clause :=
  clause 36028 "@36028" "1fc886fd5b5d63d8" [
    express .provider .effect .user [.«直接获取用户提供的信息»]
      { required := [.«附件二适用»] }] (sources := [35931])

-- 间接 · 附件二适用时，平台对应的效果为通过服务间接从用户获取
def paragraph_36098 : Clause :=
  clause 36098 "@36098" "973b6e29bb88ebf3" [
    express .provider .effect .user [.«通过服务间接从用户获取»]
      { required := [.«附件二适用»] }] (sources := [35931])

-- 排除 · 以下类别从附件个人数据定义排除
def paragraph_36168 : Clause :=
  clause 36168 "@36168" "bd4616c267d83547" [] (sources := [34158]) (reason := "以下类别从附件个人数据定义排除")

-- 政府 · 附件二适用时，双方对应的效果为排除政府记录公开信息
def paragraph_36200 : Clause :=
  clause 36200 "@36200" "bf256085e62b7e18" [
    express .parties .effect .provider [.«排除政府记录公开信息»]
      { required := [.«附件二适用»] }] (sources := [36168])

-- 汇总 · 附件二适用时，双方对应的效果为排除去标识或汇总消费者信息
def paragraph_36258 : Clause :=
  clause 36258 "@36258" "f8082942b5d40183" [
    express .parties .effect .provider [.«排除去标识或汇总消费者信息»]
      { required := [.«附件二适用»] }] (sources := [36168])

-- 行业 · 附件二适用时，双方对应的效果为排除特定医疗研究及列明行业法规等适用的范围外信息
def paragraph_36309 : Clause :=
  clause 36309 "@36309" "436dc9e06c377f33" [
    express .parties .effect .provider [.«排除特定医疗研究及列明行业法规等适用的范围外信息»]
      { required := [.«附件二适用»] }] (sources := [36168])

-- 细节 · 附件二适用时，用户被建议参阅一般条款了解收用披露共享
def paragraph_36727 : Clause :=
  clause 36727 "@36727" "4eee3d146969afcf" [
    express .user .advice .provider [.«参阅一般条款了解收用披露共享»]
      { required := [.«附件二适用»] }] (sources := [34158])

-- 商业 · 附件二适用且属列明业务目的时，平台可能为下列业务目的使用披露数据
def paragraph_36900 : Clause :=
  clause 36900 "@36900" "db429936fa3fd86b" [
    express .provider .possibility .user [.«为下列业务目的使用披露数据»] { required := [.«附件二适用», .«属列明业务目的»] },
    express .provider .possibility .user [.«为下列业务目的出售数据»]
      { required := [.«附件二适用», .«属列明业务目的», .«获得出售授权»] }] (sources := [34158])

-- 提供 · 附件二适用且提供服务或实现提供信息的原因时，双方对应的效果为属列明业务目的
def paragraph_37027 : Clause :=
  clause 37027 "@37027" "7b8c9f362631a502" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«提供服务或实现提供信息的原因»] }] (sources := [36900])

-- 支持 · 附件二适用且提供支持答询调查问题时，双方对应的效果为属列明业务目的
def paragraph_37138 : Clause :=
  clause 37138 "@37138" "9eb48e463571b8d8" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«提供支持答询调查问题»] }] (sources := [36900])

-- 优化 · 附件二适用且提供支持个性化改进分析开发或推送相关内容时，双方对应的效果为属列明业务目的
def paragraph_37236 : Clause :=
  clause 37236 "@37236" "2c770631449b21b4" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«提供支持个性化改进分析开发或推送相关内容»] }] (sources := [36900])

-- 变更 · 附件二适用且通知适用的服务或政策变化时，双方对应的效果为属列明业务目的
def paragraph_37386 : Clause :=
  clause 37386 "@37386" "b4046033cd91b6cd" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«通知适用的服务或政策变化»] }] (sources := [36900])

-- 合约 · 附件二适用且履行或执行双方合同时，双方对应的效果为属列明业务目的
def paragraph_37466 : Clause :=
  clause 37466 "@37466" "88e413b9990168be" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«履行或执行双方合同»] }] (sources := [36900])

-- 执法 · 附件二适用且回应执法或遵守法律法院命令监管要求时，双方对应的效果为属列明业务目的
def paragraph_37580 : Clause :=
  clause 37580 "@37580" "b137822062bf058a" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«回应执法或遵守法律法院命令监管要求»] }] (sources := [36900])

-- 安全 · 附件二适用且维护服务资产业务安全完整时，双方对应的效果为属列明业务目的
def paragraph_37698 : Clause :=
  clause 37698 "@37698" "69705281381afbb4" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«维护服务资产业务安全完整»] }] (sources := [36900])

-- 资产 · 附件二适用且涉及所持个人数据资产的并购重组清算等评估或转让时，双方对应的效果为属列明业务目的
def paragraph_37832 : Clause :=
  clause 37832 "@37832" "0998558cf313a496" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用», .«涉及所持个人数据资产的并购重组清算等评估或转让»] }] (sources := [36900])

-- 其他 · 附件二适用，收集时已说明或CCPA另规定时，双方对应的效果为属列明业务目的
def paragraph_38152 : Clause :=
  clause 38152 "@38152" "8b3103614688f570" [
    express .parties .effect .provider [.«属列明业务目的»]
      { required := [.«附件二适用»],
        alternatives := [.«收集时已说明», .«CCPA另规定»] }] (sources := [36900])

-- 合同 · 附件二适用且书面合同规定特定目的保密及仅限履约时，平台可能为商业目的向第三方披露共享
def paragraph_38283 : Clause :=
  clause 38283 "@38283" "b7ec27af344ca844" [
    express .provider .possibility .user [.«为商业目的向第三方披露共享»]
      { required := [.«附件二适用», .«书面合同规定特定目的保密及仅限履约»] }] (sources := [34158])

-- 限制 · 附件二适用，排除本人已同意出售时，平台不得出售个人数据
def paragraph_38567 : Clause :=
  clause 38567 "@38567" "02e789f5d365a471" [
    express .provider .ban .user [.«出售个人数据»] { required := [.«附件二适用»], excluded := [.«本人已同意出售»] },
    express .provider .ban .user [.«明知收集未满十六者数据»] { required := [.«附件二适用»] },
    express .provider .effect .user [.«销售不含已知未满十六者信息»]
      { required := [.«附件二适用»] }] (sources := [34158])

-- 共享 · 以下是前十二个月的共享表，销售列按原标记记录
def paragraph_38869 : Clause :=
  clause 38869 "@38869" "18999e836f0c6319" [] (sources := [34158]) (reason := "以下是前十二个月的共享表，销售列按原标记记录")

-- 类别 · 个人数据类别列
def paragraph_39014 : Clause :=
  clause 39014 "@39014" "79eebd8725d2db80" [] (reason := "个人数据类别列")

-- 对方 · 第三方接收者类别列
def paragraph_39037 : Clause :=
  clause 39037 "@39037" "dc5c1ca89d568844" [] (reason := "第三方接收者类别列")

-- 销售 · 销售栏
def paragraph_39072 : Clause :=
  clause 39072 "@39072" "ccbd852b0ec96edf" [] (reason := "销售栏")

-- 信息 · 附件二适用时，平台对应的效果为应用共享信息依授权页含头像昵称手机号等
def paragraph_39078 : Clause :=
  clause 39078 "@39078" "1bc262cb23df95be" [
    express .provider .effect .user [.«应用共享信息依授权页含头像昵称手机号等»]
      { required := [.«附件二适用»] }] (sources := [38869])

-- 应用 · 附件二适用时，平台对应的效果为接收者含小程序及软件服务应用
def paragraph_39167 : Clause :=
  clause 39167 "@39167" "8e79368e61f036a5" [
    express .provider .effect .user [.«接收者含小程序及软件服务应用»]
      { required := [.«附件二适用»] }] (sources := [39078])

-- 场景 · 包括个人和业务组织申请使用
def paragraph_39199 : Clause :=
  clause 39199 "@39199" "7ade8aff16b50ae5" [] (sources := [39167]) (reason := "包括个人和业务组织申请使用")

-- 标记 · 附件二适用时，平台对应的效果为应用销售栏标不适用
def paragraph_39252 : Clause :=
  clause 39252 "@39252" "602e7035f8a98ad9" [
    express .provider .effect .user [.«应用销售栏标不适用»] { required := [.«附件二适用»] }] (sources := [39167])

-- 组件 · 附件二适用时，平台对应的效果为共享数据依具体组件
def paragraph_39256 : Clause :=
  clause 39256 "@39256" "cbbba53e65268d3e" [
    express .provider .effect .user [.«共享数据依具体组件»] { required := [.«附件二适用»] }] (sources := [38869])

-- 对方 · 附件二适用时，平台对应的效果为接收者含第三方组件
def paragraph_39281 : Clause :=
  clause 39281 "@39281" "4caa674004166245" [
    express .provider .effect .user [.«接收者含第三方组件»] { required := [.«附件二适用»] }] (sources := [39256])

-- 标记 · 附件二适用时，平台对应的效果为组件销售栏标不适用
def paragraph_39298 : Clause :=
  clause 39298 "@39298" "602e7035f8a98ad9" [
    express .provider .effect .user [.«组件销售栏标不适用»] { required := [.«附件二适用»] }] (sources := [39281])

-- 知情 · 附件二适用时，用户可请求知悉过去十二个月收用情况
def paragraph_39369 : Clause :=
  clause 39369 "@39369" "f590f5b963e4e31a" [
    express .user .claim .provider [.«知悉过去十二个月收用情况»] { required := [.«附件二适用»] },
    express .provider .duty .user [.«披露下列信息»]
      { required := [.«附件二适用», .«已收并核验知情请求»] }] (sources := [34158])

-- 类别 · 附件二适用且已收并核验知情请求时，平台应披露收集数据类别
def paragraph_39606 : Clause :=
  clause 39606 "@39606" "d26f4bfa1a36e96d" [
    express .provider .duty .user [.«披露收集数据类别»]
      { required := [.«附件二适用», .«已收并核验知情请求»] }] (sources := [39369])

-- 来源 · 附件二适用且已收并核验知情请求时，平台应披露数据来源类别
def paragraph_39664 : Clause :=
  clause 39664 "@39664" "2aee6d4ff0988fcc" [
    express .provider .duty .user [.«披露数据来源类别»]
      { required := [.«附件二适用», .«已收并核验知情请求»] }] (sources := [39369])

-- 目的 · 附件二适用且已收并核验知情请求时，平台应披露收集或适用销售的业务商业目的
def paragraph_39738 : Clause :=
  clause 39738 "@39738" "fe3d38908f82768f" [
    express .provider .duty .user [.«披露收集或适用销售的业务商业目的»]
      { required := [.«附件二适用», .«已收并核验知情请求»] }] (sources := [39369])

-- 第三方 · 附件二适用且已收并核验知情请求时，平台应披露共享第三方类别
def paragraph_39837 : Clause :=
  clause 39837 "@39837" "a31d6735c060c1d2" [
    express .provider .duty .user [.«披露共享第三方类别»]
      { required := [.«附件二适用», .«已收并核验知情请求»] }] (sources := [39369])

-- 分列 · 附件二适用且已收并核验知情请求，已为商业目的销售或已为商业目的披露时，平台应分列两张清单
def paragraph_39910 : Clause :=
  clause 39910 "@39910" "dd80da0ea3448901" [
    express .provider .duty .user [.«分列两张清单»]
      { required := [.«附件二适用», .«已收并核验知情请求»],
        alternatives := [.«已为商业目的销售», .«已为商业目的披露»] }] (sources := [39369])

-- 销售 · 附件二适用且已收并核验知情请求，已为商业目的销售或已为商业目的披露时，平台应列明各类接收者所购数据类别
def paragraph_40036 : Clause :=
  clause 40036 "@40036" "6b4f52bff7b9c166" [
    express .provider .duty .user [.«列明各类接收者所购数据类别»]
      { required := [.«附件二适用», .«已收并核验知情请求»],
        alternatives := [.«已为商业目的销售», .«已为商业目的披露»] }] (sources := [39910])

-- 披露 · 附件二适用且已收并核验知情请求，已为商业目的销售或已为商业目的披露时，平台应列明各类接收者经披露所获数据类别
def paragraph_40170 : Clause :=
  clause 40170 "@40170" "3fb15d5f6f541752" [
    express .provider .duty .user [.«列明各类接收者经披露所获数据类别»]
      { required := [.«附件二适用», .«已收并核验知情请求»],
        alternatives := [.«已为商业目的销售», .«已为商业目的披露»] }] (sources := [39910])

-- 携带 · 附件二适用且已收并核验知情请求时，平台应披露具体所收个人数据
def paragraph_40328 : Clause :=
  clause 40328 "@40328" "343ea649067bb897" [
    express .provider .duty .user [.«披露具体所收个人数据»]
      { required := [.«附件二适用», .«已收并核验知情请求»] }] (sources := [39369])

-- 请求 · 附件二适用，排除加州列举的必要留存例外时，用户可请求删除收集保存的个人数据
def paragraph_40453 : Clause :=
  clause 40453 "@40453" "017e4bd43514825c" [
    express .user .claim .provider [.«删除收集保存的个人数据»]
      { required := [.«附件二适用»],
        excluded := [.«加州列举的必要留存例外»] },
    express .provider .power .user [.«拒绝删除»]
      { required := [.«附件二适用», .«加州列举的必要留存例外»] }] (sources := [34158])

-- 服务 · 附件二适用且平台或服务商保留必要，提供本人所求服务或商业关系中可合理预期行动或联邦法书面保修或召回或履行双方合同时，双方对应的效果为加州列举的必要留存例外
def paragraph_40739 : Clause :=
  clause 40739 "@40739" "e90a38674c6deb4e" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要»],
        alternatives := [.«提供本人所求服务», .«商业关系中可合理预期行动», .«联邦法书面保修或召回», .«履行双方合同»] }] (sources := [40453])

-- 安全 · 附件二适用且平台或服务商保留必要，检测安全事件或保护免受恶意欺骗欺诈非法活动或追究责任人时，双方对应的效果为加州列举的必要留存例外
def paragraph_41050 : Clause :=
  clause 41050 "@41050" "d3defb8ad1f02632" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要»],
        alternatives := [.«检测安全事件», .«保护免受恶意欺骗欺诈非法活动», .«追究责任人»] }] (sources := [40453])

-- 排障 · 附件二适用且平台或服务商保留必要且排查修复损害既定功能的错误时，双方对应的效果为加州列举的必要留存例外
def paragraph_41202 : Clause :=
  clause 41202 "@41202" "93e602e72d711932" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要», .«排查修复损害既定功能的错误»] }] (sources := [40453])

-- 自由 · 附件二适用且平台或服务商保留必要，行使言论自由或保障他人言论自由或行使其他法定权利时，双方对应的效果为加州列举的必要留存例外
def paragraph_41303 : Clause :=
  clause 41303 "@41303" "702ddcd7b8eb619c" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要»],
        alternatives := [.«行使言论自由», .«保障他人言论自由», .«行使其他法定权利»] }] (sources := [40453])

-- 通信 · 附件二适用且平台或服务商保留必要且遵守加州电子通信隐私法时，双方对应的效果为加州列举的必要留存例外
def paragraph_41449 : Clause :=
  clause 41449 "@41449" "28afed3ef10a067e" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要», .«遵守加州电子通信隐私法»] }] (sources := [40453])

-- 研究 · 附件二适用且平台或服务商保留必要且公开或同行评议的公益科学历史统计研究且遵守伦理和隐私法且删除可能致无法完成或严重损害研究且此前已有知情同意时，双方对应的效果为加州列举的必要留存例外
def paragraph_41551 : Clause :=
  clause 41551 "@41551" "8e64a58595969ba5" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要», .«公开或同行评议的公益科学历史统计研究», .«遵守伦理和隐私法», .«删除可能致无法完成或严重损害研究», .«此前已有知情同意»] }] (sources := [40453])

-- 内部 · 附件二适用且平台或服务商保留必要且仅内部使用且合理符合基于关系的期待时，双方对应的效果为加州列举的必要留存例外
def paragraph_41874 : Clause :=
  clause 41874 "@41874" "49b8e801f6a6080e" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要», .«仅内部使用且合理符合基于关系的期待»] }] (sources := [40453])

-- 法律 · 附件二适用且平台或服务商保留必要且遵守法律义务时，双方对应的效果为加州列举的必要留存例外
def paragraph_41995 : Clause :=
  clause 41995 "@41995" "61d27f44ba17ed43" [
    express .parties .effect .provider [.«加州列举的必要留存例外»]
      { required := [.«附件二适用», .«平台或服务商保留必要», .«遵守法律义务»] }] (sources := [40453])

-- 执行 · 附件二适用且已收并核验删除请求，排除加州列举的必要留存例外时，平台应删除或去标识并指示服务商采取类似行动
def paragraph_42029 : Clause :=
  clause 42029 "@42029" "2b7c48d116ed84a8" [
    express .provider .duty .user [.«删除或去标识并指示服务商采取类似行动»]
      { required := [.«附件二适用», .«已收并核验删除请求»],
        excluded := [.«加州列举的必要留存例外»] }] (sources := [40453])

-- 途径 · 附件二适用，提出知情请求或提出删除请求时，用户应经联系章节提交请求
def paragraph_42263 : Clause :=
  clause 42263 "@42263" "6ab730ae0b92134b" [
    express .user .duty .provider [.«经联系章节提交请求»]
      { required := [.«附件二适用»],
        alternatives := [.«提出知情请求», .«提出删除请求»] }] (sources := [34158])
    (needs := ["第十四节"])

-- 代表 · 附件二适用，本人或合法获授权代理人时，用户可提出知情或删除请求
def paragraph_42399 : Clause :=
  clause 42399 "@42399" "228fd892fa578670" [
    express .user .permission .provider [.«提出知情或删除请求»]
      { required := [.«附件二适用»],
        alternatives := [.«本人», .«合法获授权代理人»] },
    express .anyone .ban .provider [.«代提知情或删除请求»]
      { required := [.«附件二适用»],
        excluded := [.«本人», .«合法获授权代理人»] }] (sources := [42263])

-- 次数 · 附件二适用且十二个月内已提两次知情请求时，用户不得再提知情请求
def paragraph_42530 : Clause :=
  clause 42530 "@42530" "f15a737f064222d6" [
    express .user .ban .provider [.«再提知情请求»]
      { required := [.«附件二适用», .«十二个月内已提两次知情请求»] }] (sources := [42263])

-- 身份 · 附件二适用，提出知情请求或提出删除请求时，用户应提供足以合理核验本人或代理权的信息
def paragraph_42637 : Clause :=
  clause 42637 "@42637" "3709160dcef43822" [
    express .user .duty .provider [.«提供足以合理核验本人或代理权的信息»]
      { required := [.«附件二适用»],
        alternatives := [.«提出知情请求», .«提出删除请求»] }] (sources := [42530])

-- 细节 · 附件二适用，提出知情请求或提出删除请求时，用户应描述足以理解评估答复的细节
def paragraph_42991 : Clause :=
  clause 42991 "@42991" "a35775978dad7d5d" [
    express .user .duty .provider [.«描述足以理解评估答复的细节»]
      { required := [.«附件二适用»],
        alternatives := [.«提出知情请求», .«提出删除请求»] }] (sources := [42530])

-- 障碍 · 附件二适用且知情或删除请求，无法核实身份或代理权限或无法确认数据与本人有关时，平台对应的效果为无法回应或提供个人数据
def paragraph_43106 : Clause :=
  clause 43106 "@43106" "b7a10fe50158b47e" [
    express .provider .effect .user [.«无法回应或提供个人数据»]
      { required := [.«附件二适用», .«知情或删除请求»],
        alternatives := [.«无法核实身份或代理权限», .«无法确认数据与本人有关»] }] (sources := [42263])

-- 目的 · 附件二适用且知情或删除请求时，平台应请求内数据只用来核验身份权限或审查履行请求
def paragraph_43287 : Clause :=
  clause 43287 "@43287" "cee4cc5d7023855e" [
    express .provider .duty .user [.«请求内数据只用来核验身份权限或审查履行请求»]
      { required := [.«附件二适用», .«知情或删除请求»] }] (sources := [42263])

-- 确认 · 附件二适用且收到知情或删除请求时，平台应十五工作日内确认收件
def paragraph_43520 : Clause :=
  clause 43520 "@43520" "9938ed23b2f376f8" [
    express .provider .duty .user [.«十五工作日内确认收件»] { required := [.«附件二适用», .«收到知情或删除请求»] },
    express .user .advice .provider [.«联系平台»]
      { required := [.«附件二适用», .«逾十五工作日未确认»] }] (sources := [34158])

-- 实质 · 附件二适用且收到可核验知情或删除请求时，平台尽力收到起四十五日内实质答复
def paragraph_43689 : Clause :=
  clause 43689 "@43689" "c2c1970ab7eb2e65" [
    express .provider .effort .user [.«收到起四十五日内实质答复»] { required := [.«附件二适用», .«收到可核验知情或删除请求»] },
    express .provider .possibility .user [.«再延长最多四十五日»]
      { required := [.«附件二适用», .«收到可核验知情或删除请求», .«需要更多时间»] },
    express .provider .duty .user [.«书面告知延期理由与期限»] { required := [.«附件二适用», .«知情或删除请求需延长»] },
    express .provider .possibility .user [.«邮件发送书面回应»]
      { required := [.«附件二适用», .«知情或删除请求»] }] (sources := [43520])

-- 格式 · 附件二适用且就知情或删除请求披露时，平台应披露仅限收件前十二个月
def paragraph_43965 : Clause :=
  clause 43965 "@43965" "4c52b43350a24bc9" [
    express .provider .duty .user [.«披露仅限收件前十二个月»] { required := [.«附件二适用», .«就知情或删除请求披露»] },
    express .provider .duty .user [.«解释无法执行理由»] { required := [.«附件二适用», .«无法满足知情或删除请求»] },
    express .provider .duty .user [.«提供易用且无阻移转格式»]
      { required := [.«附件二适用», .«可携带请求»] }] (sources := [43520])

-- 费用 · 附件二适用且收到可核验知情或删除请求，排除请求过度或重复请求或请求明显无依据或CCPA另行允许收费时，平台不得处理答复收费
def paragraph_44303 : Clause :=
  clause 44303 "@44303" "f8783afc56a61e40" [
    express .provider .ban .user [.«处理答复收费»]
      { required := [.«附件二适用», .«收到可核验知情或删除请求»],
        excluded := [.«请求过度», .«重复请求», .«请求明显无依据», .«CCPA另行允许收费»] },
    express .provider .duty .user [.«完成请求前告知收费理由和估价»]
      { required := [.«附件二适用», .«决定收费»] }] (sources := [43520])

-- 退出 · 附件二适用时，用户可随时指示不出售数据
def paragraph_44685 : Clause :=
  clause 44685 "@44685" "4b24969bd879a875" [
    express .user .permission .provider [.«随时指示不出售数据»] { required := [.«附件二适用»] },
    express .provider .ban .user [.«出售个人数据»] { required := [.«附件二适用»], excluded := [.«本人已同意出售»] },
    express .user .permission .provider [.«随时退出未来销售»]
      { required := [.«附件二适用», .«此前选择加入销售»] }] (sources := [34158])

-- 操作 · 附件二适用，本人或获授权的代表时，用户可通过第十四节提出退出请求
def paragraph_45034 : Clause :=
  clause 45034 "@45034" "4b867a9e67e2baeb" [
    express .user .permission .provider [.«通过第十四节提出退出请求»]
      { required := [.«附件二适用»],
        alternatives := [.«本人», .«获授权的代表»] }] (sources := [44685])
    (needs := ["第十四节"])

-- 歧视 · 附件二适用且行使CCPA权利时，平台不得因行权歧视
def paragraph_45178 : Clause :=
  clause 45178 "@45178" "6d32a0746e30931d" [
    express .provider .ban .user [.«因行权歧视»]
      { required := [.«附件二适用», .«行使CCPA权利»] }] (sources := [34158])

-- 拒供 · 附件二适用且行使CCPA权利，排除CCPA许可时，平台不得因行权拒供商品服务
def paragraph_45298 : Clause :=
  clause 45298 "@45298" "e4e2fe7cfd4d7899" [
    express .provider .ban .user [.«因行权拒供商品服务»]
      { required := [.«附件二适用», .«行使CCPA权利»],
        excluded := [.«CCPA许可»] }] (sources := [45178])

-- 价格 · 附件二适用且行使CCPA权利，排除CCPA许可时，平台不得因行权差别收费或优惠惩罚
def paragraph_45328 : Clause :=
  clause 45328 "@45328" "b21cf8805736fcdc" [
    express .provider .ban .user [.«因行权差别收费或优惠惩罚»]
      { required := [.«附件二适用», .«行使CCPA权利»],
        excluded := [.«CCPA许可»] }] (sources := [45178])

-- 质量 · 附件二适用且行使CCPA权利，排除CCPA许可时，平台不得因行权差别质量等级
def paragraph_45469 : Clause :=
  clause 45469 "@45469" "da446334f3268258" [
    express .provider .ban .user [.«因行权差别质量等级»]
      { required := [.«附件二适用», .«行使CCPA权利»],
        excluded := [.«CCPA许可»] }] (sources := [45178])

-- 暗示 · 附件二适用且行使CCPA权利，排除CCPA许可时，平台不得因行权暗示差别价格等级质量
def paragraph_45534 : Clause :=
  clause 45534 "@45534" "799cf01b6bacd852" [
    express .provider .ban .user [.«因行权暗示差别价格等级质量»]
      { required := [.«附件二适用», .«行使CCPA权利»],
        excluded := [.«CCPA许可»] }] (sources := [45178])

-- 激励 · 附件二适用且CCPA许可时，平台可能提供可致差别价质的财务激励
def paragraph_45667 : Clause :=
  clause 45667 "@45667" "f492d5eaf212a70f" [
    express .provider .possibility .user [.«提供可致差别价质的财务激励»] { required := [.«附件二适用», .«CCPA许可»] },
    express .user .duty .provider [.«事前选择加入»] { required := [.«附件二适用», .«参加激励项目»] },
    express .user .permission .provider [.«随时撤回激励同意»]
      { required := [.«附件二适用»] }] (sources := [45178])

-- 直销 · 附件二适用时，用户可请求取得对外披露供其直销的特定信息
def paragraph_45995 : Clause :=
  clause 45995 "@45995" "7aa3eced533291a6" [
    express .user .claim .provider [.«取得对外披露供其直销的特定信息»]
      { required := [.«附件二适用»] }] (sources := [34158])
    (needs := ["第十四节"])

-- 未成年 · 附件二适用且不满十八岁时，未成年人可请求请求移除自己公开发布的内容
def paragraph_46335 : Clause :=
  clause 46335 "@46335" "1f87d1b34131bc43" [
    express .minor .claim .provider [.«请求移除自己公开发布的内容»] { required := [.«附件二适用», .«不满十八岁»] },
    express .provider .disclaimer .user [.«特定情形彻底移除保证»]
      { required := [.«附件二适用», .«不满十八岁»] }] (sources := [34158])
    (needs := ["第十四节"])

-- 香港 · 位于香港时，双方对应的效果为附件三适用并按当地私隐条例定义
def paragraph_46824 : Clause :=
  clause 46824 "@46824" "f69dbb87ef20ef36" [
    express .parties .effect .provider [.«附件三适用并按当地私隐条例定义»]
      { required := [.«位于香港»] }] (sources := [28390])

-- 营销 · 位于香港时，平台可能使用个人数据营销推广
def paragraph_47018 : Clause :=
  clause 47018 "@47018" "92f42e852d803d62" [
    express .provider .possibility .user [.«使用个人数据营销推广»]
      { required := [.«位于香港»] }] (sources := [46824])

-- 更新 · 位于香港时，平台可能发送或展示服务新闻优惠推广
def paragraph_47099 : Clause :=
  clause 47099 "@47099" "ff273e664bfa34a4" [
    express .provider .possibility .user [.«发送或展示服务新闻优惠推广»]
      { required := [.«位于香港»] }] (sources := [47018])

-- 联合 · 位于香港时，平台可能联合营销奖励特权活动邀请
def paragraph_47209 : Clause :=
  clause 47209 "@47209" "0ab5acf73dbfeb7c" [
    express .provider .possibility .user [.«联合营销奖励特权活动邀请»]
      { required := [.«位于香港»] }] (sources := [47018])

-- 分析 · 位于香港时，平台可能合并本人和其他用户资料分析偏好趋势定制优惠并提供洞见供伙伴营销
def paragraph_47378 : Clause :=
  clause 47378 "@47378" "16d61f6d53ae0a02" [
    express .provider .possibility .user [.«合并本人和其他用户资料分析偏好趋势定制优惠并提供洞见供伙伴营销»]
      { required := [.«位于香港»] }] (sources := [46824])

-- 渠道 · 位于香港时，平台可能邮件系统消息横幅宣传或邀调研
def paragraph_47839 : Clause :=
  clause 47839 "@47839" "432d6e8ccafc9fe3" [
    express .provider .possibility .user [.«邮件系统消息横幅宣传或邀调研»] { required := [.«位于香港»] },
    express .provider .duty .user [.«收集时询问同意或给退出机会»]
      { required := [.«位于香港», .«适当且有要求»] }] (sources := [46824])

-- 拒绝 · 位于香港时，用户可请求不为直销处理个人数据
def paragraph_48126 : Clause :=
  clause 48126 "@48126" "85ea38d72a3ee502" [
    express .user .claim .provider [.«不为直销处理个人数据»] { required := [.«位于香港»] },
    express .user .permission .provider [.«收集时拒绝或退订退出或联系平台»]
      { required := [.«位于香港»] }] (sources := [46824])

-- 服务 · 位于香港且退出营销时，平台对应的效果为仍发送服务产品管理更新与账户摘要
def paragraph_48416 : Clause :=
  clause 48416 "@48416" "5d3dd939bbac6d92" [
    express .provider .effect .user [.«仍发送服务产品管理更新与账户摘要»]
      { required := [.«位于香港», .«退出营销»] }] (sources := [46824])

-- 印尼 · 位于印尼时，双方对应的效果为附件四适用并按当地个人数据保护法定义
def paragraph_48648 : Clause :=
  clause 48648 "@48648" "a4ad0d00d28a129d" [
    express .parties .effect .provider [.«附件四适用并按当地个人数据保护法定义»]
      { required := [.«位于印尼»] }] (sources := [28390])

-- 年龄 · 位于印尼且使用服务时，用户对应的效果为声明已满二十一或已婚或不受监护
def paragraph_48922 : Clause :=
  clause 48922 "@48922" "a1100ecfc40b7757" [
    express .user .effect .provider [.«声明已满二十一或已婚或不受监护»] { required := [.«位于印尼», .«使用服务»] },
    express .parties .effect .provider [.«触发监护分项»]
      { required := [.«位于印尼»],
        alternatives := [.«未满二十一且未婚», .«受监护»] }] (sources := [48648])

-- 同意 · 位于印尼且触发监护分项时，用户应取得父母或法定监护批准
def paragraph_49118 : Clause :=
  clause 49118 "@49118" "2100ac2c28692544" [
    express .user .duty .provider [.«取得父母或法定监护批准»]
      { required := [.«位于印尼», .«触发监护分项»] }] (sources := [48922])

-- 责任 · 下列由家长或法定监护人负责
def paragraph_49187 : Clause :=
  clause 49187 "@49187" "3926be179a178355" [] (sources := [48922]) (reason := "下列由家长或法定监护人负责")

-- 行为 · 位于印尼且触发监护分项时，监护人承担的责任为所有相关使用行为
def paragraph_49241 : Clause :=
  clause 49241 "@49241" "7a4039c32a330d11" [
    express .guardian .liability .provider [.«所有相关使用行为»]
      { required := [.«位于印尼», .«触发监护分项»] }] (sources := [49187])

-- 遵守 · 位于印尼且触发监护分项时，监护人承担的责任为用户遵守政策
def paragraph_49310 : Clause :=
  clause 49310 "@49310" "0453b59e12826e2d" [
    express .guardian .liability .provider [.«用户遵守政策»]
      { required := [.«位于印尼», .«触发监护分项»] }] (sources := [49187])

-- 保护 · 位于印尼且触发监护分项时，监护人应确保使用不违反儿童保护规则
def paragraph_49358 : Clause :=
  clause 49358 "@49358" "28f255a1d0848a2e" [
    express .guardian .duty .provider [.«确保使用不违反儿童保护规则»]
      { required := [.«位于印尼», .«触发监护分项»] }] (sources := [49187])

-- 停止 · 位于印尼且触发监护分项，排除监护人同意时，用户应停止使用
def paragraph_49517 : Clause :=
  clause 49517 "@49517" "c43e41e8b7c719d2" [
    express .user .duty .provider [.«停止使用»]
      { required := [.«位于印尼», .«触发监护分项»],
        excluded := [.«监护人同意»] }] (sources := [48922])

-- 数据 · 位于印尼时，用户可请求依法访问更新更正并请求清除处置服务器数据
def paragraph_49655 : Clause :=
  clause 49655 "@49655" "4018ec889eff528a" [
    express .user .claim .provider [.«依法访问更新更正并请求清除处置服务器数据»]
      { required := [.«位于印尼»] }] (sources := [48648])

-- 撤回 · 位于印尼时，用户可撤回对第三方披露同意
def paragraph_49880 : Clause :=
  clause 49880 "@49880" "aad8329c9c0eba61" [
    express .user .permission .provider [.«撤回对第三方披露同意»] { required := [.«位于印尼»] },
    express .provider .duty .user [.«停向第三方展示发布传输传播或开放访问»]
      { required := [.«位于印尼», .«请求停止披露»] }] (sources := [48648])

-- 影响 · 位于印尼，请求清除处置或撤回披露或收集同意时，用户可能部分功能不可用
def paragraph_50106 : Clause :=
  clause 50106 "@50106" "44e09e941fdd6571" [
    express .user .possibility .provider [.«部分功能不可用»]
      { required := [.«位于印尼»],
        alternatives := [.«请求清除处置», .«撤回披露或收集同意»] }] (sources := [48648])

-- 联系 · 位于印尼时，用户被建议联系平台行权
def paragraph_50322 : Clause :=
  clause 50322 "@50322" "a03dd2c654678bfd" [
    express .user .advice .provider [.«联系平台行权»]
      { required := [.«位于印尼»] }] (sources := [48648])
    (needs := ["第十四节"])

-- 留存 · 位于印尼时，平台应仅在服务必要期间及之后有正当业务理由或法律义务时保留
def paragraph_50402 : Clause :=
  clause 50402 "@50402" "d1cd0a31480cc71a" [
    express .provider .duty .user [.«仅在服务必要期间及之后有正当业务理由或法律义务时保留»]
      { required := [.«位于印尼»] }] (sources := [48648])
    (needs := ["第十二节"])

-- 保密 · 位于印尼且未能保密且当地规定要求通知时，平台应经所给联系方式或应用通知
def paragraph_50676 : Clause :=
  clause 50676 "@50676" "62cafffbebb1e62d" [
    express .provider .duty .user [.«经所给联系方式或应用通知»]
      { required := [.«位于印尼», .«未能保密», .«当地规定要求通知»] }] (sources := [48648])

-- 出境 · 下列为向印尼境外控制者或处理者传输条件
def paragraph_50951 : Clause :=
  clause 50951 "@50951" "48f001c769e44d4f" [] (sources := [48648]) (reason := "下列为向印尼境外控制者或处理者传输条件")

-- 相当 · 位于印尼且接收国保护至少与印尼要求相当时，平台可能向境外控制者或处理者传输
def paragraph_51099 : Clause :=
  clause 51099 "@51099" "45ebba20161166f0" [
    express .provider .possibility .user [.«向境外控制者或处理者传输»]
      { required := [.«位于印尼», .«接收国保护至少与印尼要求相当»] }] (sources := [50951])

-- 措施 · 位于印尼且充分且有约束力的保护措施时，平台可能向境外控制者或处理者传输
def paragraph_51274 : Clause :=
  clause 51274 "@51274" "bfb8463c19447833" [
    express .provider .possibility .user [.«向境外控制者或处理者传输»]
      { required := [.«位于印尼», .«充分且有约束力的保护措施»] }] (sources := [50951])

-- 同意 · 位于印尼且同意传输时，平台可能向境外控制者或处理者传输
def paragraph_51350 : Clause :=
  clause 51350 "@51350" "90058d302cb7dfab" [
    express .provider .possibility .user [.«向境外控制者或处理者传输»]
      { required := [.«位于印尼», .«同意传输»] }] (sources := [50951])

-- 泰国 · 位于泰国时，双方对应的效果为附件五适用并依当地保护法定义
def paragraph_51434 : Clause :=
  clause 51434 "@51434" "1ad41f57b7f63167" [
    express .parties .effect .provider [.«附件五适用并依当地保护法定义»]
      { required := [.«位于泰国»] }] (sources := [28390])

-- 权利 · 以下为泰国当地权利
def paragraph_51630 : Clause :=
  clause 51630 "@51630" "240a9b5bb00e7864" [] (sources := [51434]) (reason := "以下为泰国当地权利")

-- 撤回 · 位于泰国且处理依据为同意时，用户可撤回同意
def paragraph_51742 : Clause :=
  clause 51742 "@51742" "66d28795282706ad" [
    express .user .permission .provider [.«撤回同意»] { required := [.«位于泰国», .«处理依据为同意»] },
    express .provider .possibility .user [.«无法提供预期服务»]
      { required := [.«位于泰国», .«处理需要同意»],
        excluded := [.«本人同意»] }] (sources := [51630])

-- 请求 · 位于泰国时，用户可请求访问更正停自动处理画像或停止限制使用提供删除数据
def paragraph_52029 : Clause :=
  clause 52029 "@52029" "99144105f98965d4" [
    express .user .claim .provider [.«访问更正停自动处理画像或停止限制使用提供删除数据»]
      { required := [.«位于泰国»] }] (sources := [51630])

-- 提供 · 位于泰国且数据以机器可读格式存储时，用户可请求向本人或第三人提供数据
def paragraph_52236 : Clause :=
  clause 52236 "@52236" "fc8cb1490a3a4930" [
    express .user .claim .provider [.«向本人或第三人提供数据»]
      { required := [.«位于泰国», .«数据以机器可读格式存储»] }] (sources := [51630])

-- 联系 · 位于泰国时，用户被建议联系平台行权
def paragraph_52356 : Clause :=
  clause 52356 "@52356" "a03dd2c654678bfd" [
    express .user .advice .provider [.«联系平台行权»]
      { required := [.«位于泰国»] }] (sources := [51630])
    (needs := ["第十四节"])

-- 时间 · 位于泰国且请求合理，排除依据法定义务可免时，平台应收到请求三十日内处理
def paragraph_52418 : Clause :=
  clause 52418 "@52418" "447d3eebd21ab87e" [
    express .provider .duty .user [.«收到请求三十日内处理»]
      { required := [.«位于泰国», .«请求合理»],
        excluded := [.«依据法定义务可免»] }] (sources := [51630])

-- 境外 · 下列为向外国或国际组织传输事由
def paragraph_52679 : Clause :=
  clause 52679 "@52679" "1ae245f68075e68a" [] (sources := [51434]) (reason := "下列为向外国或国际组织传输事由")

-- 标准 · 位于泰国且目的地保护充分且传输符合泰国委员会规则时，平台可能向国外或国际组织传输
def paragraph_52805 : Clause :=
  clause 52805 "@52805" "a2ba03a8b2ba44d8" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国», .«目的地保护充分», .«传输符合泰国委员会规则»] }] (sources := [52679])

-- 依法 · 位于泰国且为遵守法律时，平台可能向国外或国际组织传输
def paragraph_53009 : Clause :=
  clause 53009 "@53009" "0110ed62050e9fc9" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国», .«为遵守法律»] }] (sources := [52679])

-- 同意 · 位于泰国且本人同意时，平台可能向国外或国际组织传输
def paragraph_53052 : Clause :=
  clause 53052 "@53052" "47af7e5830aaca0a" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国», .«本人同意»] }] (sources := [52679])

-- 合同 · 位于泰国，履行本人合同所必需或依本人要求采取订约前措施时，平台可能向国外或国际组织传输
def paragraph_53091 : Clause :=
  clause 53091 "@53091" "bedda4dae8671910" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国»],
        alternatives := [.«履行本人合同所必需», .«依本人要求采取订约前措施»] }] (sources := [52679])

-- 利益 · 位于泰国且为本人利益履行平台与他人的合同时，平台可能向国外或国际组织传输
def paragraph_53225 : Clause :=
  clause 53225 "@53225" "ef330637cee1d5e7" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国», .«为本人利益履行平台与他人的合同»] }] (sources := [52679])

-- 危险 · 位于泰国且本人无法同意且为防止或制止本人或他人生命身体健康危险时，平台可能向国外或国际组织传输
def paragraph_53349 : Clause :=
  clause 53349 "@53349" "4f41c8c31ecd5f6d" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国», .«本人无法同意», .«为防止或制止本人或他人生命身体健康危险»] }] (sources := [52679])

-- 公益 · 位于泰国且重大公益活动所必需时，平台可能向国外或国际组织传输
def paragraph_53508 : Clause :=
  clause 53508 "@53508" "78353dd99cb38083" [
    express .provider .possibility .user [.«向国外或国际组织传输»]
      { required := [.«位于泰国», .«重大公益活动所必需»] }] (sources := [52679])

-- 菲律宾 · 位于菲律宾时，双方对应的效果为附件六适用并按当地隐私法定义
def paragraph_53644 : Clause :=
  clause 53644 "@53644" "bd63969f1d290a89" [
    express .parties .effect .provider [.«附件六适用并按当地隐私法定义»]
      { required := [.«位于菲律宾»] }] (sources := [28390])

-- 处理 · 位于菲律宾时，双方对应的效果为处理须无法律禁止且至少满足一项条件
def paragraph_53862 : Clause :=
  clause 53862 "@53862" "86c75af974abfccf" [
    express .parties .effect .provider [.«处理须无法律禁止且至少满足一项条件»]
      { required := [.«位于菲律宾»] }] (sources := [53644])

-- 同意 · 位于菲律宾且本人同意，排除适用法禁止时，平台可处理个人数据
def paragraph_54024 : Clause :=
  clause 54024 "@54024" "5c00766f03a704aa" [
    express .provider .permission .user [.«处理个人数据»]
      { required := [.«位于菲律宾», .«本人同意»],
        excluded := [.«适用法禁止»] }] (sources := [53862])

-- 合约 · 位于菲律宾且处理必要，与履行本人合同有关或依本人要求采取订约前措施，排除适用法禁止时，平台可处理个人数据
def paragraph_54055 : Clause :=
  clause 54055 "@54055" "2a5a640b8001cf53" [
    express .provider .permission .user [.«处理个人数据»]
      { required := [.«位于菲律宾», .«处理必要»],
        alternatives := [.«与履行本人合同有关», .«依本人要求采取订约前措施»],
        excluded := [.«适用法禁止»] }] (sources := [53862])

-- 义务 · 位于菲律宾且履行法定义务所必需，排除适用法禁止时，平台可处理个人数据
def paragraph_54189 : Clause :=
  clause 54189 "@54189" "d1b982caa08eb132" [
    express .provider .permission .user [.«处理个人数据»]
      { required := [.«位于菲律宾», .«履行法定义务所必需»],
        excluded := [.«适用法禁止»] }] (sources := [53862])

-- 重大 · 位于菲律宾且保护本人重大利益所必需，排除适用法禁止时，平台可处理个人数据
def paragraph_54283 : Clause :=
  clause 54283 "@54283" "9270a220b59f3979" [
    express .provider .permission .user [.«处理个人数据»]
      { required := [.«位于菲律宾», .«保护本人重大利益所必需»],
        excluded := [.«适用法禁止»] }] (sources := [53862])

-- 公共 · 位于菲律宾，国家紧急情况应对所必需或公共秩序安全要求所必需或公共职权所必需，排除适用法禁止时，平台可处理个人数据
def paragraph_54386 : Clause :=
  clause 54386 "@54386" "ccdc9488524f658f" [
    express .provider .permission .user [.«处理个人数据»]
      { required := [.«位于菲律宾»],
        alternatives := [.«国家紧急情况应对所必需», .«公共秩序安全要求所必需», .«公共职权所必需»],
        excluded := [.«适用法禁止»] }] (sources := [53862])

-- 正当 · 位于菲律宾且平台或接收方正当利益所必需，排除适用法禁止或本人基本权利自由优先时，平台可处理个人数据
def paragraph_54608 : Clause :=
  clause 54608 "@54608" "ca826302fb58f15e" [
    express .provider .permission .user [.«处理个人数据»]
      { required := [.«位于菲律宾», .«平台或接收方正当利益所必需»],
        excluded := [.«适用法禁止», .«本人基本权利自由优先»] }] (sources := [53862])

-- 权利 · 以下为菲律宾当地权利
def paragraph_54853 : Clause :=
  clause 54853 "@54853" "5d3bf2906255bfa1" [] (sources := [53644]) (reason := "以下为菲律宾当地权利")

-- 知情 · 位于菲律宾时，用户可请求知悉是否将处理正在或曾处理
def paragraph_54876 : Clause :=
  clause 54876 "@54876" "f2cf7116f8ff42ca" [
    express .user .claim .provider [.«知悉是否将处理正在或曾处理»]
      { required := [.«位于菲律宾»] }] (sources := [54853])

-- 访问 · 位于菲律宾时，用户可请求合理访问内容来源对象方式原因自动决定和最新访问修改时间
def paragraph_54962 : Clause :=
  clause 54962 "@54962" "0c2d9c083ed1d1a0" [
    express .user .claim .provider [.«合理访问内容来源对象方式原因自动决定和最新访问修改时间»]
      { required := [.«位于菲律宾»] }] (sources := [54853])

-- 冻结 · 位于菲律宾且发现且有充分证据，数据不完整过时虚假或非法获取或目的未经授权或目的不再必要时，用户可请求停止撤回要求封锁移除或销毁
def paragraph_55181 : Clause :=
  clause 55181 "@55181" "89339bba3d9b68c9" [
    express .user .claim .provider [.«停止撤回要求封锁移除或销毁»]
      { required := [.«位于菲律宾», .«发现且有充分证据»],
        alternatives := [.«数据不完整过时虚假», .«非法获取», .«目的未经授权», .«目的不再必要»] }] (sources := [54853])

-- 更正 · 位于菲律宾，排除请求无理取闹或不合理时，用户可请求争议并更正错误
def paragraph_55475 : Clause :=
  clause 55475 "@55475" "30fd52ba0ecb4c98" [
    express .user .claim .provider [.«争议并更正错误»]
      { required := [.«位于菲律宾»],
        excluded := [.«请求无理取闹或不合理»] }] (sources := [54853])

-- 复制 · 位于菲律宾且以常用结构化格式电子处理时，用户可请求获得处理中的电子或结构化副本
def paragraph_55608 : Clause :=
  clause 55608 "@55608" "b12319d383e0b0b8" [
    express .user .claim .provider [.«获得处理中的电子或结构化副本»]
      { required := [.«位于菲律宾», .«以常用结构化格式电子处理»] }] (sources := [54853])

-- 联系 · 位于菲律宾时，用户被建议联系平台行权
def paragraph_55802 : Clause :=
  clause 55802 "@55802" "a03dd2c654678bfd" [
    express .user .advice .provider [.«联系平台行权»]
      { required := [.«位于菲律宾»] }] (sources := [54853])
    (needs := ["第十四节"])

-- 马来 · 位于马来西亚时，双方对应的效果为附件七适用并按当地数据保护法定义
def paragraph_55903 : Clause :=
  clause 55903 "@55903" "eabb92e57b485652" [
    express .parties .effect .provider [.«附件七适用并按当地数据保护法定义»]
      { required := [.«位于马来西亚»] }] (sources := [28390])

-- 依据 · 下列为当地处理事由
def paragraph_56119 : Clause :=
  clause 56119 "@56119" "20f54c6c3bbdb9a4" [] (sources := [55903]) (reason := "下列为当地处理事由")

-- 同意 · 位于马来西亚且同意处理时，平台可能处理个人数据
def paragraph_56185 : Clause :=
  clause 56185 "@56185" "0249b00b60656e99" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«同意处理»] }] (sources := [56119])

-- 必要 · 余下各事由均需必要性
def paragraph_56262 : Clause :=
  clause 56262 "@56262" "f1c3acb3c28f65c7" [] (sources := [56119]) (reason := "余下各事由均需必要性")

-- 履约 · 位于马来西亚且履行本人合同所必需时，平台可能处理个人数据
def paragraph_56295 : Clause :=
  clause 56295 "@56295" "7ef0f841619908c2" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«履行本人合同所必需»] }] (sources := [56262])

-- 订约 · 位于马来西亚且应本人请求采取订约措施所必需时，平台可能处理个人数据
def paragraph_56369 : Clause :=
  clause 56369 "@56369" "a98e4fe0b3ca6c80" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«应本人请求采取订约措施所必需»] }] (sources := [56262])

-- 法律 · 位于马来西亚且非合同法定义务所必需时，平台可能处理个人数据
def paragraph_56471 : Clause :=
  clause 56471 "@56471" "1196740afd5ed8df" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«非合同法定义务所必需»] }] (sources := [56262])

-- 利益 · 位于马来西亚且保护本人重大利益所必需时，平台可能处理个人数据
def paragraph_56601 : Clause :=
  clause 56601 "@56601" "615e46751a0147b7" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«保护本人重大利益所必需»] }] (sources := [56262])

-- 司法 · 位于马来西亚且司法所必需时，平台可能处理个人数据
def paragraph_56664 : Clause :=
  clause 56664 "@56664" "9d6c9378bae3ac70" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«司法所必需»] }] (sources := [56262])

-- 职权 · 位于马来西亚且行使法授职权所必需时，平台可能处理个人数据
def paragraph_56704 : Clause :=
  clause 56704 "@56704" "a70c546ad51cbc1c" [
    express .provider .possibility .user [.«处理个人数据»]
      { required := [.«位于马来西亚», .«行使法授职权所必需»] }] (sources := [56262])

-- 权利 · 以下为马来西亚当地权利
def paragraph_56813 : Clause :=
  clause 56813 "@56813" "a2921663adfca066" [] (sources := [55903]) (reason := "以下为马来西亚当地权利")

-- 访问 · 位于马来西亚且缴纳规定费用时，用户可请求书面访问并获取可理解的副本
def paragraph_56834 : Clause :=
  clause 56834 "@56834" "06591ffac25c38cb" [
    express .user .claim .provider [.«书面访问并获取可理解的副本»]
      { required := [.«位于马来西亚», .«缴纳规定费用»] }] (sources := [56813])

-- 更正 · 位于马来西亚，不准确或不完整或误导或非最新时，用户可请求书面更正
def paragraph_57036 : Clause :=
  clause 57036 "@57036" "18a0deb614eb86ff" [
    express .user .claim .provider [.«书面更正»]
      { required := [.«位于马来西亚»],
        alternatives := [.«不准确», .«不完整», .«误导», .«非最新»] }] (sources := [56813])

-- 撤回 · 位于马来西亚时，用户可书面通知撤回同意
def paragraph_57157 : Clause :=
  clause 57157 "@57157" "45a952bd200c38ea" [
    express .user .permission .provider [.«书面通知撤回同意»]
      { required := [.«位于马来西亚»] }] (sources := [56813])

-- 停止 · 位于马来西亚且正在或可能对本人或他人造成重大不当损害或困扰时，用户可请求书面要求合理期后停止或不开始处理
def paragraph_57240 : Clause :=
  clause 57240 "@57240" "72888cf125e9194e" [
    express .user .claim .provider [.«书面要求合理期后停止或不开始处理»]
      { required := [.«位于马来西亚», .«正在或可能对本人或他人造成重大不当损害或困扰»] }] (sources := [56813])

-- 营销 · 位于马来西亚时，用户可请求书面要求合理期后停止或不开始直销处理
def paragraph_57490 : Clause :=
  clause 57490 "@57490" "780c24022d6e4cbd" [
    express .user .claim .provider [.«书面要求合理期后停止或不开始直销处理»]
      { required := [.«位于马来西亚»] }] (sources := [56813])

-- 联系 · 位于马来西亚时，用户被建议联系平台行权
def paragraph_57646 : Clause :=
  clause 57646 "@57646" "a03dd2c654678bfd" [
    express .user .advice .provider [.«联系平台行权»]
      { required := [.«位于马来西亚»] }] (sources := [56813])
    (needs := ["第十四节"])

-- 出境 · 下列为境外传输事由
def paragraph_57769 : Clause :=
  clause 57769 "@57769" "794c69e1f9e80fa5" [] (sources := [55903]) (reason := "下列为境外传输事由")

-- 地点 · 位于马来西亚且目的地由部长在公报指定时，平台可能向境外传输个人数据
def paragraph_57835 : Clause :=
  clause 57835 "@57835" "0a752e5dfbaa2f28" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«目的地由部长在公报指定»] }] (sources := [57769])

-- 同意 · 位于马来西亚且同意传输时，平台可能向境外传输个人数据
def paragraph_57935 : Clause :=
  clause 57935 "@57935" "c9446033ac19ac39" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«同意传输»] }] (sources := [57769])

-- 履约 · 位于马来西亚且履行双方合同所必需时，平台可能向境外传输个人数据
def paragraph_57982 : Clause :=
  clause 57982 "@57982" "c1b40d299f310c08" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«履行双方合同所必需»] }] (sources := [57769])

-- 他人 · 位于马来西亚且应本人要求或为其利益与第三方订履合同所必需时，平台可能向境外传输个人数据
def paragraph_58070 : Clause :=
  clause 58070 "@58070" "789560be83b60d4b" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«应本人要求或为其利益与第三方订履合同所必需»] }] (sources := [57769])

-- 法律 · 位于马来西亚，法律程序或获取法律意见或确立行使或抗辩权利时，平台可能向境外传输个人数据
def paragraph_58232 : Clause :=
  clause 58232 "@58232" "3b090bc953a19932" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚»],
        alternatives := [.«法律程序», .«获取法律意见», .«确立行使或抗辩权利»] }] (sources := [57769])

-- 避险 · 位于马来西亚且有合理理由相信为避免减轻对本人不利行动且书面同意不现实且若可行本人会同意时，平台可能向境外传输个人数据
def paragraph_58368 : Clause :=
  clause 58368 "@58368" "009f00133accc648" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«有合理理由相信为避免减轻对本人不利行动», .«书面同意不现实», .«若可行本人会同意»] }] (sources := [57769])

-- 保护 · 位于马来西亚且已尽所有合理措施及勤勉确保境外处理按当地标准不违规时，平台可能向境外传输个人数据
def paragraph_58606 : Clause :=
  clause 58606 "@58606" "4de0e352f2d59116" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«已尽所有合理措施及勤勉确保境外处理按当地标准不违规»] }] (sources := [57769])

-- 利益 · 位于马来西亚且保护本人重大利益所必需时，平台可能向境外传输个人数据
def paragraph_58864 : Clause :=
  clause 58864 "@58864" "5151d0671abb6ff2" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«保护本人重大利益所必需»] }] (sources := [57769])

-- 公益 · 位于马来西亚且部长所定情形下公共利益所必需时，平台可能向境外传输个人数据
def paragraph_58937 : Clause :=
  clause 58937 "@58937" "f38bc8115328e991" [
    express .provider .possibility .user [.«向境外传输个人数据»]
      { required := [.«位于马来西亚», .«部长所定情形下公共利益所必需»] }] (sources := [57769])

-- 巴西 · 位于巴西时，双方对应的效果为附件八适用并依当地通用数据保护法定义
def paragraph_59098 : Clause :=
  clause 59098 "@59098" "f50efcfbbe52ab2d" [
    express .parties .effect .provider [.«附件八适用并依当地通用数据保护法定义»]
      { required := [.«位于巴西»] }] (sources := [28390])

-- 依据 · 位于巴西时，双方对应的效果为处理必须有下列依据
def paragraph_59396 : Clause :=
  clause 59396 "@59396" "4840a580d7825b3f" [
    express .parties .effect .provider [.«处理必须有下列依据»]
      { required := [.«位于巴西»] }] (sources := [59098])

-- 同意 · 位于巴西且本人同意时，双方对应的效果为构成所列处理依据
def paragraph_59511 : Clause :=
  clause 59511 "@59511" "392ca5aefc0ff0a6" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«本人同意»] }] (sources := [59396])

-- 义务 · 位于巴西且履行法律监管义务时，双方对应的效果为构成所列处理依据
def paragraph_59532 : Clause :=
  clause 59532 "@59532" "df82d0bc2084d065" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«履行法律监管义务»] }] (sources := [59396])

-- 行政 · 位于巴西且公共行政机关依法律法规协议等执行公共政策所需处理共享时，双方对应的效果为构成所列处理依据
def paragraph_59594 : Clause :=
  clause 59594 "@59594" "2ebff413a43b8363" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«公共行政机关依法律法规协议等执行公共政策所需处理共享»] }] (sources := [59396])

-- 研究 · 位于巴西且研究实体开展研究且可行时确保匿名时，双方对应的效果为构成所列处理依据
def paragraph_59806 : Clause :=
  clause 59806 "@59806" "4c97ba3832cd0495" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«研究实体开展研究», .«可行时确保匿名»] }] (sources := [59396])

-- 合同 · 位于巴西且依数据主体要求履行合同或前期程序所必需时，双方对应的效果为构成所列处理依据
def paragraph_59920 : Clause :=
  clause 59920 "@59920" "2c893e4b083c9f41" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«依数据主体要求履行合同或前期程序所必需»] }] (sources := [59396])

-- 权利 · 位于巴西且司法行政仲裁正常行权时，双方对应的效果为构成所列处理依据
def paragraph_60079 : Clause :=
  clause 60079 "@60079" "eaf56a6d23118295" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«司法行政仲裁正常行权»] }] (sources := [59396])

-- 保护 · 位于巴西且保护本人或第三方生命人身安全时，双方对应的效果为构成所列处理依据
def paragraph_60171 : Clause :=
  clause 60171 "@60171" "726484b3aaed989c" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«保护本人或第三方生命人身安全»] }] (sources := [59396])

-- 健康 · 位于巴西且仅卫生专业服务或当局程序下的健康保护时，双方对应的效果为构成所列处理依据
def paragraph_60244 : Clause :=
  clause 60244 "@60244" "f093a80d3d9ce429" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«仅卫生专业服务或当局程序下的健康保护»] }] (sources := [59396])

-- 正当 · 位于巴西且平台或第三方正当利益所必需，排除本人基本权利自由优先时，双方对应的效果为构成所列处理依据
def paragraph_60375 : Clause :=
  clause 60375 "@60375" "36c2c426a4a580ff" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«平台或第三方正当利益所必需»],
        excluded := [.«本人基本权利自由优先»] }] (sources := [59396])

-- 信用 · 位于巴西且信用保护时，双方对应的效果为构成所列处理依据
def paragraph_60549 : Clause :=
  clause 60549 "@60549" "af1d479adc979d7a" [
    express .parties .effect .provider [.«构成所列处理依据»]
      { required := [.«位于巴西», .«信用保护»] }] (sources := [59396])

-- 权利 · 以下为巴西当地权利
def paragraph_60609 : Clause :=
  clause 60609 "@60609" "5d3bf2906255bfa1" [] (sources := [59098]) (reason := "以下为巴西当地权利")

-- 确认 · 位于巴西时，用户可请求确认处理是否存在
def paragraph_60632 : Clause :=
  clause 60632 "@60632" "056f7ecd8eee3278" [
    express .user .claim .provider [.«确认处理是否存在»] { required := [.«位于巴西»] }] (sources := [60609])

-- 访问 · 位于巴西时，用户可请求访问个人数据
def paragraph_60719 : Clause :=
  clause 60719 "@60719" "097ce8a6a3586db6" [
    express .user .claim .provider [.«访问个人数据»] { required := [.«位于巴西»] }] (sources := [60609])

-- 更正 · 位于巴西时，用户可请求更正不完整不准确过时数据
def paragraph_60751 : Clause :=
  clause 60751 "@60751" "95df116fe1378a37" [
    express .user .claim .provider [.«更正不完整不准确过时数据»] { required := [.«位于巴西»] }] (sources := [60609])

-- 移除 · 位于巴西，不必要或过度或未依法处理时，用户可请求匿名封锁或删除
def paragraph_60818 : Clause :=
  clause 60818 "@60818" "37c5befec1a1df30" [
    express .user .claim .provider [.«匿名封锁或删除»]
      { required := [.«位于巴西»],
        alternatives := [.«不必要», .«过度», .«未依法处理»] }] (sources := [60609])

-- 携带 · 位于巴西且本人明确请求且商业工业秘密获保护时，用户可请求向另一服务或产品提供者携带
def paragraph_60995 : Clause :=
  clause 60995 "@60995" "df4c56893d9f058c" [
    express .user .claim .provider [.«向另一服务或产品提供者携带»]
      { required := [.«位于巴西», .«本人明确请求», .«商业工业秘密获保护»] }] (sources := [60609])

-- 删除 · 位于巴西且处理依据为同意时，用户可删除所处理个人数据
def paragraph_61173 : Clause :=
  clause 61173 "@61173" "160bc8535d2d7413" [
    express .user .permission .provider [.«删除所处理个人数据»]
      { required := [.«位于巴西», .«处理依据为同意»] }] (sources := [60609])

-- 共享 · 位于巴西时，用户可请求获知共享的公私实体
def paragraph_61264 : Clause :=
  clause 61264 "@61264" "9cc28bde3fd4e7c3" [
    express .user .claim .provider [.«获知共享的公私实体»] { required := [.«位于巴西»] }] (sources := [60609])

-- 拒绝 · 位于巴西时，用户可请求了解拒绝同意可能及后果
def paragraph_61370 : Clause :=
  clause 61370 "@61370" "741720e8c285f08b" [
    express .user .claim .provider [.«了解拒绝同意可能及后果»] { required := [.«位于巴西»] }] (sources := [60609])

-- 撤回 · 位于巴西时，用户可随时撤回同意
def paragraph_61469 : Clause :=
  clause 61469 "@61469" "19b2387a5a7775b2" [
    express .user .permission .provider [.«随时撤回同意»] { required := [.«位于巴西»] }] (sources := [60609])

-- 投诉 · 位于巴西时，用户可向数据或消费者保护机构投诉
def paragraph_61504 : Clause :=
  clause 61504 "@61504" "a3a43b70d5506f32" [
    express .user .permission .authority [.«向数据或消费者保护机构投诉»]
      { required := [.«位于巴西»] }] (sources := [60609])

-- 联系 · 位于巴西时，用户被建议联系平台行权
def paragraph_61624 : Clause :=
  clause 61624 "@61624" "a03dd2c654678bfd" [
    express .user .advice .provider [.«联系平台行权»]
      { required := [.«位于巴西»] }] (sources := [60609])
    (needs := ["第十四节"])

-- 传输 · 以下列巴西境外传输事由
def paragraph_61734 : Clause :=
  clause 61734 "@61734" "ed1afa94af17742d" [] (sources := [59098]) (reason := "以下列巴西境外传输事由")

-- 充分 · 位于巴西且国家或国际组织提供充分保护时，平台可向境外传输个人数据
def paragraph_61839 : Clause :=
  clause 61839 "@61839" "5a8c96bfd28686ae" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«国家或国际组织提供充分保护»] }] (sources := [61734])

-- 保证 · 位于巴西且提供并证明原则主体权利和法定保护制度保证且具备所列保证形式时，平台可向境外传输个人数据
def paragraph_61988 : Clause :=
  clause 61988 "@61988" "608b4a63488d4285" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«提供并证明原则主体权利和法定保护制度保证», .«具备所列保证形式»] }] (sources := [61734])

-- 个别 · 位于巴西且具体传输合同条款时，双方对应的效果为具备所列保证形式
def paragraph_62157 : Clause :=
  clause 62157 "@62157" "b72b0cee8df18b62" [
    express .parties .effect .provider [.«具备所列保证形式»]
      { required := [.«位于巴西», .«具体传输合同条款»] }] (sources := [61988])

-- 标准 · 位于巴西且标准合同条款时，双方对应的效果为具备所列保证形式
def paragraph_62210 : Clause :=
  clause 62210 "@62210" "bffd19e68c9707ff" [
    express .parties .effect .provider [.«具备所列保证形式»]
      { required := [.«位于巴西», .«标准合同条款»] }] (sources := [61988])

-- 公司 · 位于巴西且约束性公司规则时，双方对应的效果为具备所列保证形式
def paragraph_62242 : Clause :=
  clause 62242 "@62242" "05e03f8fd3b80cdb" [
    express .parties .effect .provider [.«具备所列保证形式»]
      { required := [.«位于巴西», .«约束性公司规则»] }] (sources := [61988])

-- 证书 · 位于巴西且正规签发标章证书行为准则时，双方对应的效果为具备所列保证形式
def paragraph_62269 : Clause :=
  clause 62269 "@62269" "9b36ba31f99bacf0" [
    express .parties .effect .provider [.«具备所列保证形式»]
      { required := [.«位于巴西», .«正规签发标章证书行为准则»] }] (sources := [61988])

-- 合作 · 位于巴西且依国际法公共情报调查检控机关国际法律合作所必需时，平台可向境外传输个人数据
def paragraph_62331 : Clause :=
  clause 62331 "@62331" "45230116bc5bc44c" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«依国际法公共情报调查检控机关国际法律合作所必需»] }] (sources := [61734])

-- 生命 · 位于巴西且保护本人或他人生命人身安全所必需时，平台可向境外传输个人数据
def paragraph_62528 : Clause :=
  clause 62528 "@62528" "328bc75a066bf2e3" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«保护本人或他人生命人身安全所必需»] }] (sources := [61734])

-- 授权 · 位于巴西且国家机关授权传输时，平台可向境外传输个人数据
def paragraph_62628 : Clause :=
  clause 62628 "@62628" "7a7c8c8946784172" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«国家机关授权传输»] }] (sources := [61734])

-- 承诺 · 位于巴西且国际合作承诺导致时，平台可向境外传输个人数据
def paragraph_62683 : Clause :=
  clause 62683 "@62683" "c6cb719941185b1b" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«国际合作承诺导致»] }] (sources := [61734])

-- 公共 · 位于巴西且执行公共政策或公共服务法定职责所必需时，平台可向境外传输个人数据
def paragraph_62773 : Clause :=
  clause 62773 "@62773" "0d7ed04ad32cb73e" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«执行公共政策或公共服务法定职责所必需»] }] (sources := [61734])

-- 同意 · 位于巴西且对传输具体明确知情同意时，平台可向境外传输个人数据
def paragraph_62883 : Clause :=
  clause 62883 "@62883" "ed6dd8e37397c9f8" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西», .«对传输具体明确知情同意»] }] (sources := [61734])

-- 必要 · 位于巴西，法律监管义务所必需或合同及前期程序所必需或司法行政仲裁正常行权所必需时，平台可向境外传输个人数据
def paragraph_62974 : Clause :=
  clause 62974 "@62974" "fc12931be22d4328" [
    express .provider .permission .user [.«向境外传输个人数据»]
      { required := [.«位于巴西»],
        alternatives := [.«法律监管义务所必需», .«合同及前期程序所必需», .«司法行政仲裁正常行权所必需»] }] (sources := [61734])

def agreement : Agreement where
  version := "alibaba-dingtalk-privacy-us-f7d350ca2a9a75b8"
  operator := "DingTalk (Singapore) Private Limited 与 DingTalk Limited。独立注册及组织分配账号按不同处理角色判断"
  clauses := [
    paragraph_90, paragraph_463, paragraph_820, paragraph_1042,
    paragraph_1143, paragraph_1387, paragraph_1598, paragraph_1853,
    paragraph_2024, paragraph_2096, paragraph_2171, paragraph_2272,
    paragraph_2468, paragraph_2852, paragraph_3337, paragraph_3666,
    paragraph_3807, paragraph_4464, paragraph_4617, paragraph_5023,
    paragraph_5539, paragraph_5752, paragraph_5847, paragraph_5943,
    paragraph_6125, paragraph_6239, paragraph_6487, paragraph_6684,
    paragraph_7045, paragraph_7134, paragraph_7228, paragraph_7352,
    paragraph_7445, paragraph_7540, paragraph_7610, paragraph_8255,
    paragraph_8494, paragraph_8854, paragraph_9256, paragraph_9482,
    paragraph_9627, paragraph_9750, paragraph_9995, paragraph_10115,
    paragraph_10306, paragraph_10430, paragraph_10627, paragraph_10775,
    paragraph_10874, paragraph_11136, paragraph_11283, paragraph_11670,
    paragraph_12000, paragraph_12423, paragraph_12566, paragraph_13087,
    paragraph_13130, paragraph_13149, paragraph_13168, paragraph_13252,
    paragraph_13341, paragraph_13387, paragraph_13404, paragraph_13429,
    paragraph_13556, paragraph_13869, paragraph_14301, paragraph_14741,
    paragraph_15031, paragraph_15324, paragraph_15544, paragraph_15967,
    paragraph_16283, paragraph_16335, paragraph_16883, paragraph_17281,
    paragraph_17977, paragraph_18190, paragraph_18404, paragraph_18614,
    paragraph_18937, paragraph_19247, paragraph_19433, paragraph_19763,
    paragraph_19958, paragraph_20070, paragraph_20260, paragraph_20480,
    paragraph_20964, paragraph_21384, paragraph_21634, paragraph_22125,
    paragraph_22167, paragraph_22210, paragraph_22244, paragraph_22516,
    paragraph_22670, paragraph_22813, paragraph_22942, paragraph_23036,
    paragraph_23423, paragraph_23841, paragraph_24106, paragraph_24820,
    paragraph_25146, paragraph_25422, paragraph_25603, paragraph_25746,
    paragraph_25822, paragraph_25914, paragraph_25971, paragraph_26027,
    paragraph_26412, paragraph_26789, paragraph_27334, paragraph_27666,
    paragraph_27948, paragraph_28186, paragraph_28390, paragraph_28630,
    paragraph_29380, paragraph_29519, paragraph_29618, paragraph_29733,
    paragraph_29855, paragraph_29936, paragraph_30020, paragraph_30073,
    paragraph_30275, paragraph_30342, paragraph_30374, paragraph_30519,
    paragraph_30726, paragraph_30845, paragraph_30948, paragraph_31129,
    paragraph_31628, paragraph_32067, paragraph_32235, paragraph_32554,
    paragraph_32888, paragraph_33304, paragraph_33560, paragraph_33748,
    paragraph_33791, paragraph_33815, paragraph_33936, paragraph_34158,
    paragraph_34303, paragraph_34453, paragraph_34821, paragraph_34887,
    paragraph_35043, paragraph_35160, paragraph_35377, paragraph_35460,
    paragraph_35817, paragraph_35931, paragraph_36028, paragraph_36098,
    paragraph_36168, paragraph_36200, paragraph_36258, paragraph_36309,
    paragraph_36727, paragraph_36900, paragraph_37027, paragraph_37138,
    paragraph_37236, paragraph_37386, paragraph_37466, paragraph_37580,
    paragraph_37698, paragraph_37832, paragraph_38152, paragraph_38283,
    paragraph_38567, paragraph_38869, paragraph_39014, paragraph_39037,
    paragraph_39072, paragraph_39078, paragraph_39167, paragraph_39199,
    paragraph_39252, paragraph_39256, paragraph_39281, paragraph_39298,
    paragraph_39369, paragraph_39606, paragraph_39664, paragraph_39738,
    paragraph_39837, paragraph_39910, paragraph_40036, paragraph_40170,
    paragraph_40328, paragraph_40453, paragraph_40739, paragraph_41050,
    paragraph_41202, paragraph_41303, paragraph_41449, paragraph_41551,
    paragraph_41874, paragraph_41995, paragraph_42029, paragraph_42263,
    paragraph_42399, paragraph_42530, paragraph_42637, paragraph_42991,
    paragraph_43106, paragraph_43287, paragraph_43520, paragraph_43689,
    paragraph_43965, paragraph_44303, paragraph_44685, paragraph_45034,
    paragraph_45178, paragraph_45298, paragraph_45328, paragraph_45469,
    paragraph_45534, paragraph_45667, paragraph_45995, paragraph_46335,
    paragraph_46824, paragraph_47018, paragraph_47099, paragraph_47209,
    paragraph_47378, paragraph_47839, paragraph_48126, paragraph_48416,
    paragraph_48648, paragraph_48922, paragraph_49118, paragraph_49187,
    paragraph_49241, paragraph_49310, paragraph_49358, paragraph_49517,
    paragraph_49655, paragraph_49880, paragraph_50106, paragraph_50322,
    paragraph_50402, paragraph_50676, paragraph_50951, paragraph_51099,
    paragraph_51274, paragraph_51350, paragraph_51434, paragraph_51630,
    paragraph_51742, paragraph_52029, paragraph_52236, paragraph_52356,
    paragraph_52418, paragraph_52679, paragraph_52805, paragraph_53009,
    paragraph_53052, paragraph_53091, paragraph_53225, paragraph_53349,
    paragraph_53508, paragraph_53644, paragraph_53862, paragraph_54024,
    paragraph_54055, paragraph_54189, paragraph_54283, paragraph_54386,
    paragraph_54608, paragraph_54853, paragraph_54876, paragraph_54962,
    paragraph_55181, paragraph_55475, paragraph_55608, paragraph_55802,
    paragraph_55903, paragraph_56119, paragraph_56185, paragraph_56262,
    paragraph_56295, paragraph_56369, paragraph_56471, paragraph_56601,
    paragraph_56664, paragraph_56704, paragraph_56813, paragraph_56834,
    paragraph_57036, paragraph_57157, paragraph_57240, paragraph_57490,
    paragraph_57646, paragraph_57769, paragraph_57835, paragraph_57935,
    paragraph_57982, paragraph_58070, paragraph_58232, paragraph_58368,
    paragraph_58606, paragraph_58864, paragraph_58937, paragraph_59098,
    paragraph_59396, paragraph_59511, paragraph_59532, paragraph_59594,
    paragraph_59806, paragraph_59920, paragraph_60079, paragraph_60171,
    paragraph_60244, paragraph_60375, paragraph_60549, paragraph_60609,
    paragraph_60632, paragraph_60719, paragraph_60751, paragraph_60818,
    paragraph_60995, paragraph_61173, paragraph_61264, paragraph_61370,
    paragraph_61469, paragraph_61504, paragraph_61624, paragraph_61734,
    paragraph_61839, paragraph_61988, paragraph_62157, paragraph_62210,
    paragraph_62242, paragraph_62269, paragraph_62331, paragraph_62528,
    paragraph_62628, paragraph_62683, paragraph_62773, paragraph_62883,
    paragraph_62974]

end Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca
