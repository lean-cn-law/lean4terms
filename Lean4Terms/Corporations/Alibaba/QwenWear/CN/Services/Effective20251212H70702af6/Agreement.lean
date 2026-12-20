import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6

open Lean4Terms.Agreements

-- 主体 · 覆盖千问AI穿戴应用、夸克与千问眼镜及后续设备和配套服务
def paragraph_66 : Clause :=
  clause 66 "@66" "1da3c02456073b5c" [] (reason := "覆盖千问AI穿戴应用、夸克与千问眼镜及后续设备和配套服务")

-- 阅读 · 用户应接受前审慎读懂遵守特别注意免责违规争议和适用法
def paragraph_253 : Clause :=
  clause 253 "@253" "04d2b72dcf5a4119" [
    express .user .duty .provider [.«接受前审慎读懂遵守特别注意免责违规争议和适用法»],
    express .user .advice .provider [.«有疑问经客服询问»]]

-- 咨询 · 原文称本政策，列热线与应用人工客服
def paragraph_387 : Clause :=
  clause 387 "@387" "fd00c2f0080879cb" [
    express .user .permission .provider [.«咨询及反馈»],
    express .provider .duty .user [.«解释相关内容»] { required := [.«收到咨询»] },
    express .user .ban .provider [.«继续操作»] { alternatives := [.«不同意协议», .«不能准确理解解释»] }]

-- 成立 · 点击确认或其他方式接受时，用户对应的效果为视作充分阅读理解认可数据电文并受约束
def paragraph_517 : Clause :=
  clause 517 "@517" "c205b3ed1ce3d058" [
    express .user .effect .provider [.«视作充分阅读理解认可数据电文并受约束»]
      { alternatives := [.«点击确认», .«其他方式接受»] },
    express .parties .effect .provider [.«确认或使用在先生效»] { alternatives := [.«确认接受», .«已使用»] },
    express .user .ban .provider [.«以未读或未获答复等主张无效或撤销»] { required := [.«协议已生效»] },
    express .user .effect .provider [.«无法使用产品和服务»] { required := [.«不同意全部条款»] }]

-- 变更 · 规则含已发将发规范、说明与通知公告
def paragraph_721 : Clause :=
  clause 721 "@721" "fc0612c5bff332a4" [
    express .provider .power .user [.«按需制改协议规则»],
    express .provider .duty .user [.«注明更新时间在网页公示»] { required := [.«制改协议规则»] },
    express .parties .effect .provider [.«公布自动生效纳入协议»]
      { required := [.«变更已公布»],
        excluded := [.«法律法规强制另定»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«修改后继续使用»] }]

-- 设备 · 自研生产可与服务页绑定的智能穿戴终端，含夸克和千问眼镜
def paragraph_935 : Clause :=
  clause 935 "1.1" "1eed1469049e0037" [] (reason := "自研生产可与服务页绑定的智能穿戴终端，含夸克和千问眼镜")

-- 入口 · 网站客户端小程序H5及千问夸克等入口以实际开放为准
def paragraph_1048 : Clause :=
  clause 1048 "1.2" "b9c57746f2c3baa1" [] (reason := "网站客户端小程序H5及千问夸克等入口以实际开放为准")

-- 服务 · 原文指第三章，具体功能另见第四章，保留章号差别
def paragraph_1201 : Clause :=
  clause 1201 "1.3" "81761b634124abc3" [] (reason := "原文指第三章，具体功能另见第四章，保留章号差别")

-- 用户 · 包括完成登录绑定与实际使用的法律实体，含共用者
def paragraph_1275 : Clause :=
  clause 1275 "1.4" "f274d3f53b5d8ba1" [] (reason := "包括完成登录绑定与实际使用的法律实体，含共用者")

-- 关联 · 依集团最新年报披露，举优视和动景
def paragraph_1366 : Clause :=
  clause 1366 "1.5" "918cdb8869c11979" [] (reason := "依集团最新年报披露，举优视和动景")

-- 操作 · 用户应使用前了解手册协议提示说明、仅预期合理使用
def paragraph_1485 : Clause :=
  clause 1485 "2.1" "4ad3facc1f85a40f" [
    express .user .duty .provider [.«使用前了解手册协议提示说明», .«仅预期合理使用»],
    express .user .liability .provider [.«不当使用责任»] { required := [.«因不当使用产生»] }]

-- 健康 · 长时间使用可能分心疲劳
def paragraph_1591 : Clause :=
  clause 1591 "2.2" "96034d7ac8c01dca" [
    express .user .duty .provider [.«检查环境确保安全使用»],
    express .user .duty .provider [.«立即停用»] { alternatives := [.«身体不适», .«患特定疾病»] },
    express .user .duty .provider [.«咨询医生»] { required := [.«不适持续»] }]

-- 视力 · 无视力障碍调节功能与度数瞳距要求并列，未推断具体矫正能力
def paragraph_1725 : Clause :=
  clause 1725 "2.3" "4e92dc032f48169e" [
    express .user .duty .provider [.«使用前读说明书»]]

-- 遮挡 · 部分型号会遮挡实际场景
def paragraph_1819 : Clause :=
  clause 1819 "2.4" "22a97af3a6f1bd51" [
    express .user .duty .provider [.«确保安全才使用»],
    express .user .liability .provider [.«全部风险责任»] { required := [.«使用时违法»] }]

-- 能力 · 用户应具备相应民事行为能力
def paragraph_1951 : Clause :=
  clause 1951 "3.1" "1b1e06515132beac" [
    express .user .duty .provider [.«具备相应民事行为能力»],
    express .user .advice .provider [.«请父母监护人阅后同意再用或提供信息»] { excluded := [.«具备相应民事行为能力»] }]

-- 账号 · 用户应登录千问账号使用
def paragraph_2092 : Clause :=
  clause 2092 "@2092" "a2155382ce0d2e18" [
    express .user .duty .provider [.«登录千问账号使用»],
    express .user .duty .provider [.«依提示同意协议完成注册»] { required := [.«未注册千问账号»] },
    express .external .effect .user [.«千问公司拥有账号所有权»],
    express .user .effect .provider [.«获账号成为用户»] { required := [.«完成信息填写同意并注册»] },
    express .provider .effect .user [.«关联千问登录各服务功能的会员及资产»]]

-- 登录 · 用户可以手机号或第三方账号登录
def paragraph_2294 : Clause :=
  clause 2294 "@2294" "78f4e4984da909e5" [
    express .user .permission .provider [.«以手机号或第三方账号登录»],
    express .user .duty .provider [.«遵守第三方实名规则»] { required := [.«第三方登录»] },
    express .user .duty .provider [.«提供手机号验证后使用»] { required := [.«特定实名服务»] }]

-- 首登 · 首次登录时，用户应按引导输入账号手机号单绑并验证或授权登录签约
def paragraph_2418 : Clause :=
  clause 2418 "@2418" "479fd4bcb9f33e7a" [
    express .user .duty .provider [.«按引导输入账号手机号单绑并验证或授权登录签约»] { required := [.«首次登录»] },
    express .user .effect .provider [.«千问账号成为本产品账号»] { required := [.«首次登录», .«登录签约已完成»] },
    express .user .duty .provider [.«用首次千问账号登录»] { required := [.«再次登录»] }]

-- 绑定 · 已登录时，用户应按引导绑定设备与服务页
def paragraph_2594 : Clause :=
  clause 2594 "3.3.1" "5ae647eb4e8c3e73" [
    express .user .duty .provider [.«按引导绑定设备与服务页»] { required := [.«已登录»] },
    express .user .effect .provider [.«可正常使用相关功能»]
      { required := [.«已登录», .«已绑定设备», .«所需蓝牙网络或位置权限保持»] }]

-- 换绑 · 设备可能有仅本机数据
def paragraph_2727 : Clause :=
  clause 2727 "3.3.2" "185fb1707c8b60dc" [
    express .provider .effect .user [.«自动恢复出厂并删除原设备数据»] { required := [.«已解除绑定», .«再绑定其他设备»] },
    express .user .duty .provider [.«解绑前保存或备份全部数据»] { required := [.«拟解绑»] },
    express .provider .disclaimer .user [.«解绑不便损失»] { required := [.«因解绑造成»] }]

-- 资料 · 用户应提供并维持准确完整合法真实有效的个人资料
def paragraph_2908 : Clause :=
  clause 2908 "3.4" "c7f6af1870546ce8" [
    express .user .duty .provider [.«提供并维持准确完整合法真实有效的个人资料»],
    express .user .ban .provider [.«昵称头像简介等含违法侵权不良信息»],
    express .provider .power .user [.«限期改正», .«暂停使用», .«注销账号», .«收回权限»]
      { alternatives := [.«发现虚假骗登或违规资料», .«第三方投诉虚假骗登或违规资料»] }]

-- 保管 · 用户应自行保管账号
def paragraph_3141 : Clause :=
  clause 3141 "3.5.1" "1f5854b1bcf4d4cf" [
    express .user .duty .provider [.«自行保管账号»],
    express .provider .ban .user [.«主动索要账号»],
    express .user .liability .provider [.«损失后果»]
      { alternatives := [.«保管不当所致», .«主动泄露所致», .«他人攻击诈骗等所致»] }]

-- 身份 · 平台对应的效果为账号密码确认身份
def paragraph_3245 : Clause :=
  clause 3245 "3.5.2" "77372fa9dfd68e17" [
    express .provider .effect .user [.«账号密码确认身份»],
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .liability .provider [.«账号全部活动责任含签约绑定发布披露支付»] { required := [.«账号被使用»] }]

-- 风险 · 发现未经授权登录或发现失窃遗失风险时，用户被建议立即通知
def paragraph_3357 : Clause :=
  clause 3357 "3.5.3" "d0080da4d0f09d8f" [
    express .user .advice .provider [.«立即通知»] { alternatives := [.«发现未经授权登录», .«发现失窃遗失风险»] },
    express .provider .disclaimer .user [.«处置前已生后果»]
      { required := [.«处置需要合理时间», .«处置前已生后果»],
        excluded := [.«平台存在过错»] }]

-- 注销 · 用户可依页面申请注销穿戴账号、遇问题联系客服
def paragraph_3476 : Clause :=
  clause 3476 "3.6.1" "82013cd9d9173829" [
    express .user .permission .provider [.«依页面申请注销穿戴账号», .«遇问题联系客服»],
    express .user .effect .provider [.«删除关联穿戴数据权益内容», .«同步注销千问账号»] { required := [.«已注销穿戴账号»] },
    express .user .duty .provider [.«仔细读注销界面政策提示»]
      { required := [.«申请注销穿戴账号»] }]
    (needs := ["千问产品隐私政策@AQT"])

-- 反向 · 用户可依政策申请注销千问账号
def paragraph_3627 : Clause :=
  clause 3627 "3.6.2" "dbe491baf0d3f79c" [
    express .user .permission .provider [.«依政策申请注销千问账号»],
    express .user .effect .provider [.«同步注销关联穿戴账号且不可恢复», .«穿戴数据权益内容无法单独恢复»]
      { required := [.«已注销千问账号»] }]
    (needs := ["千问产品隐私政策@AQT"])

-- 处置 · 认为账号活动异常或违法违规或违约或法律法规规定或国家有权机关要求时，平台有权暂停或终止服务及账号权限、注销账号
def paragraph_3724 : Clause :=
  clause 3724 "3.6.3" "449e7c3369989768" [
    express .provider .power .user [.«暂停或终止服务及账号权限», .«注销账号»]
      { alternatives := [.«认为账号活动异常», .«违法违规或违约», .«法律法规规定», .«国家有权机关要求»] }]

-- 补充 · 原文引夸克账号注销，未标版本或补充次序
def paragraph_3842 : Clause :=
  clause 3842 "3.7" "a35f135bdb1f5803" [
    express .parties .priority .provider [.«依千问用户协议和夸克账号注销协议»]
      { required := [.«千问账号事项», .«本协议未约定»] }
      (takesPriority := ["千问用户协议@AQW", "夸克账号注销协议"])]
    (needs := ["千问用户协议@AQW", "夸克账号注销协议"])

-- 服务 · 进入可用服务列举
def paragraph_3916 : Clause :=
  clause 3916 "@3916" "01071971d6cfffe7" [] (reason := "进入可用服务列举")

-- 拍照 · 用户可拍照录像
def paragraph_3945 : Clause :=
  clause 3945 "1)" "b538b6afe6380462" [
    express .user .permission .provider [.«拍照录像»],
    express .provider .effect .user [.«传存到绑定手机»] { required := [.«拍照录像»] }] (sources := [3916])

-- 编辑 · 用户可相册查看编辑照片视频
def paragraph_4014 : Clause :=
  clause 4014 "2)" "dbfb9aa707952af4" [
    express .user .permission .provider [.«相册查看编辑照片视频»],
    express .provider .effect .user [.«按版本提供修图视频图像工具», .«上传至云处理»]
      { required := [.«使用所列编辑服务工具»] }] (sources := [3916])

-- 拍摄 · 拍摄时，用户应守所在地法律并以清晰声音或手势提示旁人
def paragraph_4199 : Clause :=
  clause 4199 "3)" "ad0dbbf1f6069797" [
    express .user .duty .provider [.«守所在地法律并以清晰声音或手势提示旁人»] { required := [.«拍摄»] },
    express .user .ban .provider [.«进入禁拍场所拍摄»],
    express .user .duty .otherUser [.«获被摄人授权同意»] { required := [.«涉及其他自然人拍摄»] }] (sources := [3916])

-- 提示 · 拍摄时，平台对应的效果为亮灯响提示音
def paragraph_4329 : Clause :=
  clause 4329 "4)" "629e4d941c8bb9c7" [
    express .provider .effect .user [.«亮灯响提示音»] { required := [.«拍摄»] },
    express .user .ban .provider [.«遮挡或掩盖提示灯音»] { required := [.«拍摄»] }] (sources := [3916])

-- 责任 · 违法并违约拍摄导致责任时，用户承担的责任为民行刑等责任
def paragraph_4397 : Clause :=
  clause 4397 "5)" "82ab3b6d7d3310f0" [
    express .user .liability .provider [.«民行刑等责任»]
      { required := [.«违法并违约拍摄导致责任»] }] (sources := [3916])

-- 相簿 · 用户可经设备上传云端传网盘展示相簿
def paragraph_4479 : Clause :=
  clause 4479 "1)@4479" "b25994c4abf5a943" [
    express .user .permission .provider [.«经设备上传云端传网盘展示相簿»]] (sources := [3916])

-- 存储 · 第三方对应的效果为仅供存储同步管理分享服务
def paragraph_4531 : Clause :=
  clause 4531 "2)@4531" "83b235805b2d1a36" [
    express .external .effect .user [.«仅供存储同步管理分享服务»],
    express .external .ban .user [.«直接上传下载复制分享提供或改编用户内容»]
      { required := [.«网盘空间服务»] }] (sources := [3916])

-- 内容 · 上传或使用网盘内容时，用户或第三人承担的责任为自负公开私传内容上传使用责任
def paragraph_4622 : Clause :=
  clause 4622 "3)@4622" "faf006e7fe023eeb" [
    express .userOrThird .liability .provider [.«自负公开私传内容上传使用责任»] { required := [.«上传或使用网盘内容»] },
    express .external .effect .user [.«无法逐一审查质量安全合法真实准确»],
    express .user .duty .provider [.«谨慎判断»] { required := [.«网盘信息存在瑕疵风险»] }] (sources := [3916])

-- 导航 · 用户可经设备和服务页用第三方导航
def paragraph_4914 : Clause :=
  clause 4914 "1)@4914" "431f01d28817543a" [
    express .user .permission .provider [.«经设备和服务页用第三方导航»],
    express .external .effect .user [.«实际提供查询规划车道限行路况等服务»],
    express .provider .effect .user [.«仅数据交互传输和显示播报»]] (sources := [3916])

-- 行车 · 眼镜非驾驶专用
def paragraph_5089 : Clause :=
  clause 5089 "2)@5089" "a785e2e26fb6091c" [
    express .user .duty .provider [.«确保安全遵守道路交通法规»] { required := [.«使用导航»] },
    express .user .liability .provider [.«全部风险责任»]
      { required := [.«违法影响驾驶安全»] }] (sources := [3916])

-- 局限 · 第三方声明免于承担导航数据服务准确及时完整保证
def paragraph_5270 : Clause :=
  clause 5270 "3)@5270" "32e51d062d5d4b78" [
    express .external .disclaimer .user [.«导航数据服务准确及时完整保证»],
    express .provider .disclaimer .user [.«各环境视野清晰保证»],
    express .user .ban .provider [.«仅据辅助驾驶导航界面出行»],
    express .user .duty .provider [.«以实际道路车辆为准守法安全出行»],
    express .group .disclaimer .user [.«事故处罚损失的法定外责任»]
      { required := [.«因未按实际路况并违反交规所致»] }] (sources := [3916])

-- 导航规则 · 用户可官网客服查索服务协议规范
def paragraph_5577 : Clause :=
  clause 5577 "4)@5577" "d9323dbb46bd45a7" [
    express .user .permission .provider [.«官网客服查索服务协议规范»],
    express .user .effect .provider [.«与导航方权义依其协议»]] (sources := [3916])
    (needs := ["高德导航方协议", "功能说明@AQDA"])

-- 叫车 · 使用打车汇合引导时，平台对应的效果为实时传精确位置给出行平台并接收展示司机位置
def paragraph_5684 : Clause :=
  clause 5684 "5)@5684" "06d036c3e49bb2a9" [
    express .provider .effect .user [.«实时传精确位置给出行平台并接收展示司机位置»] { required := [.«使用打车汇合引导»] },
    express .provider .possibility .user [.«调摄像头获环境图定位»] { required := [.«使用实景引导»] },
    express .external .effect .user [.«依出行隐私政策处理»]] (sources := [3916]) (needs := ["第三方出行隐私政策"])

-- 音乐 · 用户可使用第三方音乐播客服务
def paragraph_5876 : Clause :=
  clause 5876 "1)@5876" "7128591b10d2598b" [
    express .user .permission .provider [.«使用第三方音乐播客服务»],
    express .user .duty .provider [.«按引导绑定音乐播客账号»] { required := [.«使用音乐播客»] }] (sources := [3916])

-- 侵权 · 第三方对应的效果为音视频歌曲资料列表文字由第三方提供
def paragraph_5971 : Clause :=
  clause 5971 "2)@5971" "ed451529371aa57d" [
    express .external .effect .user [.«音视频歌曲资料列表文字由第三方提供»],
    express .provider .effect .user [.«仅传输等技术服务»],
    express .external .liability .user [.«第三方音乐内容责任»] { alternatives := [.«内容违法», .«内容涉嫌侵权»] },
    express .user .permission .external [.«向音乐播客方投诉»] { required := [.«认为违法或侵权»] },
    express .user .permission .provider [.«联系客服»] { required := [.«找不到投诉途径»] },
    express .provider .duty .user [.«积极协助»]
      { required := [.«找不到投诉途径», .«已联系客服»] }] (sources := [3916])

-- 问答 · 原文先称通问后称通用
def paragraph_6197 : Clause :=
  clause 6197 "@6197" "1b3cc9084a7f6a76" [
    express .user .permission .provider [.«语音或对话框用通用问答»],
    express .provider .effect .user [.«按输入输出回复»] { required := [.«使用通用问答»] }] (sources := [3916])

-- 对话 · 用户可经设备应用唤醒或对话框用语音文字图片文件等输入
def paragraph_6304 : Clause :=
  clause 6304 "@6304" "3c7a53b5d3699cc7" [
    express .user .permission .provider [.«经设备应用唤醒或对话框用语音文字图片文件等输入»],
    express .provider .effect .user [.«按输入生成输出»] { required := [.«使用AI对话»] }] (sources := [3916])

-- 转引 · 使用AI对话时，双方对应的效果为免责知识产权合成标识等适用第四章第二节
def paragraph_6428 : Clause :=
  clause 6428 "@6428" "6ea431c7ed880012" [
    express .parties .effect .provider [.«免责知识产权合成标识等适用第四章第二节»]
      { required := [.«使用AI对话»] }] (sources := [6304])

-- 识物 · 用户可拍图并语音输入
def paragraph_6493 : Clause :=
  clause 6493 "@6493" "152a586e1ca35b65" [
    express .user .permission .provider [.«拍图并语音输入»],
    express .provider .effect .user [.«识别图像并播报模型回答»]
      { required := [.«使用识物问答»] }] (sources := [3916])

-- 翻译 · 用户可拍图翻译
def paragraph_6616 : Clause :=
  clause 6616 "@6616" "60eb5832b41d78e1" [
    express .user .permission .provider [.«拍图翻译»],
    express .provider .effect .user [.«自动提取翻译回传手机展示图文记录»]
      { required := [.«拍图翻译»] }] (sources := [3916])

-- 识价 · 用户可拍商品识价并跳淘宝购买
def paragraph_6707 : Clause :=
  clause 6707 "@6707" "ae849c84e09c04b1" [
    express .user .permission .provider [.«拍商品识价并跳淘宝购买»],
    express .provider .effect .user [.«传图至淘宝识别返回列表»]
      { required := [.«使用商品识价»] }] (sources := [3916])

-- 分工 · 第三方对应的效果为淘宝提供识别排序推荐
def paragraph_6808 : Clause :=
  clause 6808 "@6808" "83743e22ec7cf87b" [
    express .external .effect .user [.«淘宝提供识别排序推荐»],
    express .provider .effect .user [.«仅传输等技术服务»]] (sources := [6707])

-- 拍记 · 用户可拍照语音创建并语音查询拍记、页面查改删记录
def paragraph_6862 : Clause :=
  clause 6862 "@6862" "6cb638a5a180b261" [
    express .user .permission .provider [.«拍照语音创建并语音查询拍记», .«页面查改删记录»]] (sources := [3916])

-- 识别 · 排除法律要求时，平台声明免于承担正确可靠可用保证
def paragraph_6951 : Clause :=
  clause 6951 "@6951" "f606a5fe3a7414c8" [
    express .provider .disclaimer .user [.«正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .user .duty .provider [.«自行确认拍记内容»] { required := [.«使用拍记»] }] (sources := [6862])

-- 实时翻译 · 用户可启用实时翻译
def paragraph_7061 : Clause :=
  clause 7061 "1)@7061" "19a1c77e05451a23" [
    express .user .permission .provider [.«启用实时翻译»],
    express .provider .effect .user [.«自动上传双方语音翻译并两端展示»]
      { required := [.«启用实时翻译», .«佩戴设备沟通»] }] (sources := [3916])

-- 翻译 · 平台应合理技术谨慎提供并持续开发改进
def paragraph_7165 : Clause :=
  clause 7165 "2)@7165" "7a1cf6153b1f6ece" [
    express .provider .duty .user [.«合理技术谨慎提供并持续开发改进»],
    express .provider .disclaimer .user [.«翻译内容责任»],
    express .provider .disclaimer .user [.«正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .provider .possibility .user [.«留存上传翻译内容用于训练提升»]
      { required := [.«翻译内容上传»] }] (sources := [7061])

-- 支付 · 用户可语音唤起扫码调用支付宝快捷支付
def paragraph_7405 : Clause :=
  clause 7405 "1)@7405" "aa35b71b5db9251f" [
    express .user .permission .provider [.«语音唤起扫码调用支付宝快捷支付»]] (sources := [3916])

-- 分工 · 第三方对应的效果为支付宝提供支付
def paragraph_7501 : Clause :=
  clause 7501 "2)@7501" "4c7419dfbdb88fb7" [
    express .external .effect .user [.«支付宝提供支付»],
    express .provider .effect .user [.«仅唤起扫码传输等»],
    express .user .possibility .provider [.«首次需绑定支付宝»] { required := [.«首用支付»] },
    express .user .possibility .provider [.«按页身份核验等»]
      { required := [.«使用支付», .«支付宝要求»] }] (sources := [7405])

-- 提词 · 用户可通过服务页上传文本
def paragraph_7633 : Clause :=
  clause 7633 "1)@7633" "4a1e8aeaa85285e6" [
    express .user .permission .provider [.«通过服务页上传文本»],
    express .provider .effect .user [.«识别展示并收音跟读翻页»] { required := [.«使用提词器»] }] (sources := [3916])

-- 依赖 · 平台应合理技术谨慎提供并持续开发改进
def paragraph_7743 : Clause :=
  clause 7743 "2)@7743" "f7c38f16c1766625" [
    express .provider .duty .user [.«合理技术谨慎提供并持续开发改进»],
    express .provider .disclaimer .user [.«文本语音识别及匹配等正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .user .ban .provider [.«完全依赖提词器»]] (sources := [7633])

-- 日程 · 用户可创建查询日程并同步手机日历、设置手机日程推至设备
def paragraph_7951 : Clause :=
  clause 7951 "@7951" "206b72f3621620f3" [
    express .user .permission .provider [.«创建查询日程并同步手机日历», .«设置手机日程推至设备»]] (sources := [3916])

-- 录音 · 用户可使用录音
def paragraph_8066 : Clause :=
  clause 8066 "@8066" "473df5adc06c58cf" [
    express .user .permission .provider [.«使用录音»],
    express .provider .effect .user [.«记录周边录音传存手机»] { required := [.«开录音麦克风»] },
    express .provider .effect .user [.«上传录音云端算法处理回传»]
      { required := [.«开启人声增强»] }] (sources := [3916])

-- 听记 · 用户可用AI听记并查改删记录
def paragraph_8197 : Clause :=
  clause 8197 "@8197" "8584d1c78ec7fc0d" [
    express .user .permission .provider [.«用AI听记并查改删记录»],
    express .provider .effect .user [.«录音转文字存储»] { required := [.«使用AI听记»] }] (sources := [3916])

-- 转写 · 排除法律要求时，平台声明免于承担正确可靠可用保证
def paragraph_8278 : Clause :=
  clause 8278 "@8278" "5e516e6276caeff2" [
    express .provider .disclaimer .user [.«正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .user .duty .provider [.«自行确认听记内容»] { required := [.«使用AI听记»] }] (sources := [8197])

-- 通话 · 开头写录音，后述语音拨号及来电
def paragraph_8383 : Clause :=
  clause 8383 "@8383" "ad5131069472e495" [
    express .user .permission .provider [.«使用录音», .«语音呼叫绑定手机联系人»],
    express .provider .possibility .user [.«同步展示来电信息»]
      { required := [.«绑定手机来电»] }] (sources := [3916])
    (needs := ["通话说明@AQDB"])

-- 消息 · 用户可将绑定手机消息通知同步到眼镜展示
def paragraph_8534 : Clause :=
  clause 8534 "@8534" "0be31b31f9be8da7" [
    express .user .permission .provider [.«将绑定手机消息通知同步到眼镜展示»]] (sources := [3916])

-- 出行 · 用户可使用第三方出行通知
def paragraph_8607 : Clause :=
  clause 8607 "@8607" "1252d434e7f6e3ec" [
    express .user .permission .provider [.«使用第三方出行通知»],
    express .user .duty .provider [.«绑定出行平台账号»] { required := [.«使用第三方出行通知»] },
    express .provider .effect .user [.«同步行程到眼镜», .«仅传指令与结果»] { required := [.«使用第三方出行通知»] },
    express .user .effect .provider [.«直接与第三方建立服务关系»]
      { required := [.«使用第三方出行通知»] }] (sources := [3916])

-- 接驾 · 用户可使用第三方3D汇合引导
def paragraph_8783 : Clause :=
  clause 8783 "@8783" "072dee61bbb95409" [
    express .user .permission .provider [.«使用第三方3D汇合引导»],
    express .provider .effect .user [.«实时车向引导»] { required := [.«等待接驾», .«使用打车汇合引导»] },
    express .provider .possibility .user [.«临时用摄像头叠加AR方位»]
      { required := [.«支持实景», .«使用打车汇合引导»] }] (sources := [3916])

-- 停止 · 重复两段同文合并列效果
def paragraph_8932 : Clause :=
  clause 8932 "@8932" "f4650271c113cdd2" [
    express .provider .effect .user [.«持续采传精确位置并接收司机位置»] { required := [.«等待接驾», .«使用打车汇合引导»] },
    express .user .permission .provider [.«随时经应用关闭汇合引导»],
    express .external .effect .user [.«提供打车汇合引导»],
    express .provider .effect .user [.«仅位置交互展示»],
    express .user .effect .provider [.«依第三方平台协议确定双方权义»]] (sources := [8783]) (needs := ["出行平台协议"])

-- 天气 · 用户可语音查当地或指定天气、订阅异常提醒
def paragraph_9283 : Clause :=
  clause 9283 "@9283" "aaa5626d16ad5f97" [
    express .user .permission .provider [.«语音查当地或指定天气», .«订阅异常提醒»],
    express .external .effect .user [.«第三方平台经设备提示»]
      { required := [.«已订阅异常天气提醒», .«出现异常天气»] }] (sources := [3916])

-- 音色 · 用户可录样本克隆助理音色
def paragraph_9429 : Clause :=
  clause 9429 "@9429" "50fe5a05eae9199c" [
    express .user .permission .provider [.«录样本克隆助理音色»],
    express .provider .effect .user [.«提取声纹生成专属合成音色用于语音回复»]
      { required := [.«使用音色克隆»] }] (sources := [3916])

-- 留存 · 使用音色克隆时，平台对应的效果为境内服务器存样本及声纹
def paragraph_9515 : Clause :=
  clause 9515 "@9515" "398b55153e06b459" [
    express .provider .effect .user [.«境内服务器存样本及声纹»] { required := [.«使用音色克隆»] },
    express .user .permission .provider [.«随时经设置删除克隆音色»],
    express .provider .duty .user [.«九十日内清相关声纹»]
      { alternatives := [.«已删除克隆音色», .«已注销账号»],
        excluded := [.«法定强制留存»] }] (sources := [9429])

-- 承诺 · 用户应仅用本人真实声音克隆
def paragraph_9610 : Clause :=
  clause 9610 "@9610" "fa17eb425f547846" [
    express .user .duty .provider [.«仅用本人真实声音克隆»],
    express .user .ban .provider [.«使用他人公众人物或合成伪造声音», .«用于诈骗诽谤冒名等违法违规»],
    express .user .liability .provider [.«权利人主张»] { required := [.«因违反音色承诺所致»] },
    express .provider .ban .user [.«向第三方提供声纹特征», .«用于声纹识别身份验证»]] (sources := [9429])

-- 环境 · 开启环境视觉感知时，平台对应的效果为仅端侧持续采灰度图识场景
def paragraph_9763 : Clause :=
  clause 9763 "@9763" "c9f29b0a8bfcd846" [
    express .provider .effect .user [.«仅端侧持续采灰度图识场景»] { required := [.«开启环境视觉感知»] },
    express .provider .ban .user [.«上传灰度图»] { required := [.«开启环境视觉感知»] }] (sources := [3916])

-- 同意 · 首次开启视觉总开关时，用户应阅读并主动勾选同意授权协议
def paragraph_9894 : Clause :=
  clause 9894 "@9894" "209bc8a5ce977b9d" [
    express .user .duty .provider [.«阅读并主动勾选同意授权协议»] { required := [.«首次开启视觉总开关»] },
    express .provider .ban .user [.«默认开启感知»]] (sources := [9763])
    (needs := ["环境视觉感知功能说明与授权协议@AQDV"])

-- 画集 · 开启环境视觉感知时，平台对应的效果为画集默认开
def paragraph_9982 : Clause :=
  clause 9982 "@9982" "de4c4d8674c76c27" [
    express .provider .effect .user [.«画集默认开»] { required := [.«开启环境视觉感知»] },
    express .provider .effect .user [.«主摄拍彩照留本地»]
      { required := [.«视觉感知运行», .«识别到值得记录画面», .«画集开启»] },
    express .provider .ban .user [.«云AI处理彩照»] { excluded := [.«手动上传彩照»] },
    express .user .permission .provider [.«随时手动关画集»],
    express .provider .effect .user [.«保留其余感知能力»] { required := [.«仅关闭画集»] }] (sources := [9763])

-- 任务 · 用户可语音或应用配置场景触发
def paragraph_10124 : Clause :=
  clause 10124 "@10124" "3b79aacacde6c0a8" [
    express .user .permission .provider [.«语音或应用配置场景触发»],
    express .provider .effect .user [.«自动触发对应任务»] { required := [.«场景任务已设», .«识别命中»] },
    express .provider .possibility .user [.«按设置自动判断»] { required := [.«任务执行中»] },
    express .user .permission .provider [.«随时拒绝决定», .«关全部自动任务», .«联系人工介入»]
      { required := [.«纯自动决定», .«重大影响权益»] }] (sources := [9763])

-- 周期 · 一次性任务且触发一次时，平台对应的效果为一次触发后失效
def paragraph_10310 : Clause :=
  clause 10310 "1)@10310" "203bd8595bd75281" [
    express .provider .effect .user [.«一次触发后失效»] { required := [.«一次性任务», .«触发一次»] },
    express .provider .effect .user [.«按设置持续生效»]
      { required := [.«周期任务»],
        excluded := [.«用户关闭»] }] (sources := [10124])

-- 结束 · 持续性服务任务时，平台对应的效果为仅拉起不主动关闭
def paragraph_10355 : Clause :=
  clause 10355 "2)@10355" "2e8aba8f279dd83f" [
    express .provider .effect .user [.«仅拉起不主动关闭»] { required := [.«持续性服务任务»] },
    express .user .duty .provider [.«自行结束对应服务»] { required := [.«持续性服务任务»] }] (sources := [10124])

-- 误差 · 平台可能漏识误识或延迟
def paragraph_10423 : Clause :=
  clause 10423 "3)@10423" "7074ed5c1f6eb477" [
    express .provider .possibility .user [.«漏识误识或延迟»],
    express .provider .disclaimer .user [.«所有环境准确识别保证»]] (sources := [10124])

-- 关闭 · 视觉感知运行或正在拍摄或正在录音时，平台对应的效果为指示灯等对外提示
def paragraph_10473 : Clause :=
  clause 10473 "3)@10473" "e1352de19baa7b14" [
    express .provider .effect .user [.«指示灯等对外提示»] { alternatives := [.«视觉感知运行», .«正在拍摄», .«正在录音»] },
    express .provider .effect .user [.«首页显示状态快捷关闭»],
    express .user .permission .provider [.«语音临时关闭», .«随时关感知总开关»],
    express .provider .effect .user [.«停全部感知含画集与场景服务»]
      { required := [.«视觉总开关关闭»] }] (sources := [9763])

-- 标识 · AI生成内容时，平台应添加AI生成显式及元数据隐式标识
def paragraph_10604 : Clause :=
  clause 10604 "3)@10604" "3e7c582b9e37dc86" [
    express .provider .duty .user [.«添加AI生成显式及元数据隐式标识»] { required := [.«AI生成内容»] },
    express .user .duty .provider [.«阅读理解标识管理要求»],
    express .user .ban .provider [.«删除篡改隐匿伪造标识», .«混淆误导提供»] { required := [.«AI生成内容»] },
    express .user .liability .provider [.«违反标识条后果»]
      { required := [.«违反标识管理要求»] }] (sources := [9763])

-- 文档 · 用户可口述或文字生成办公文档并预览下载分享
def paragraph_10752 : Clause :=
  clause 10752 "@10752" "8083ed7ecc5391f6" [
    express .user .permission .provider [.«口述或文字生成办公文档并预览下载分享»],
    express .provider .possibility .user [.«引用公开或获授权素材»],
    express .user .duty .external [.«另获权利人授权»] { required := [.«商用生成物中第三方权利元素»] },
    express .provider .duty .user [.«依法嵌合成标识或水印»] { required := [.«生成办公文档»] },
    express .user .ban .provider [.«去除篡改标识»] { required := [.«对外分发办公文档»] },
    express .provider .disclaimer .user [.«准确完整及时可用及专业意见保证»]] (sources := [3916])

-- 沉浸 · 启用沉浸且已唤醒时，平台对应的效果为唤醒交互后一段时间持续拾音判断
def paragraph_11022 : Clause :=
  clause 11022 "@11022" "b9e1999044de7a06" [
    express .provider .effect .user [.«唤醒交互后一段时间持续拾音判断»] { required := [.«启用沉浸且已唤醒»] },
    express .provider .effect .user [.«上传说话语音»] { required := [.«沉浸拾音», .«识别为向助理说话»] },
    express .provider .ban .user [.«上传说话语音»] { required := [.«沉浸拾音»], excluded := [.«识别为向助理说话»] },
    express .user .permission .provider [.«随时经应用或语音关闭沉浸»]] (sources := [3916])

-- 伴游 · 用户可语音或应用开启城市伴游
def paragraph_11149 : Clause :=
  clause 11149 "@11149" "624c5585e928a459" [
    express .user .permission .provider [.«语音或应用开启城市伴游»],
    express .provider .effect .user [.«前后台持续采精确位置匹配景点围栏并语音讲解问答推荐»] { required := [.«伴游开启»] },
    express .provider .effect .user [.«收图作AI识别»]
      { required := [.«伴游开启», .«拍照提问»] }] (sources := [3916])

-- 退出 · 平台声明免于承担生成内容准确完整及时及旅行安全指引
def paragraph_11337 : Clause :=
  clause 11337 "@11337" "46f41e91e8eb332c" [
    express .provider .disclaimer .user [.«生成内容准确完整及时及旅行安全指引»],
    express .user .duty .provider [.«以现场公示官方指引为准并注意安全»],
    express .user .permission .provider [.«随时语音双击或应用退出»],
    express .provider .duty .user [.«停为伴游采位置»] { required := [.«伴游关闭»] }] (sources := [11149])

-- 搜索 · 用户可语音文字图片搜索、应用查清历史
def paragraph_11527 : Clause :=
  clause 11527 "@11527" "afef734646d6d851" [
    express .user .permission .provider [.«语音文字图片搜索», .«应用查清历史»],
    express .provider .effect .user [.«检索展示并本地存搜索历史»] { required := [.«使用设备或应用搜索»] },
    express .provider .disclaimer .user [.«结果准确完整合法保证»]] (sources := [3916])

-- 社区 · 用户可社区发布评论点赞分享
def paragraph_11702 : Clause :=
  clause 11702 "@11702" "52d24e328c411c50" [
    express .user .permission .provider [.«社区发布评论点赞分享»],
    express .user .liability .provider [.«所发全部内容法律责任»] { required := [.«发布社区内容»] },
    express .user .duty .provider [.«确保合法不侵权无违规信息»] { required := [.«发布社区内容»] }] (sources := [3916])

-- 审核 · 平台有权审核管理社区内容
def paragraph_11854 : Clause :=
  clause 11854 "@11854" "ea1853942f9127dd" [
    express .provider .power .user [.«审核管理社区内容»],
    express .provider .power .user [.«按协议处理»] { required := [.«发现违规内容»] },
    express .otherUser .possibility .user [.«浏览评论或分享»] { required := [.«已发社区内容»] },
    express .user .advice .provider [.«审慎公开本人或他人个人信息»]] (sources := [11702])

-- 健康 · 用户可按设备支持用健康记录趋势洞察运动心率陪练提醒等
def paragraph_11974 : Clause :=
  clause 11974 "@11974" "ee8bf8f565436818" [
    express .user .permission .provider [.«按设备支持用健康记录趋势洞察运动心率陪练提醒等»]] (sources := [3916])

-- 定位 · 参考工具，非医疗诊疗计量
def paragraph_12136 : Clause :=
  clause 12136 "@12136" "005798dcea5e611f" [
    express .provider .possibility .user [.«数据分析误差及AI内容失准缺漏»],
    express .user .duty .provider [.«使用前甄别核验»] { required := [.«AI健康洞察»] },
    express .provider .ban .user [.«用解读作重大影响自动决定»],
    express .user .advice .provider [.«及时就医»]
      { alternatives := [.«身体不适», .«健康存疑»] }] (sources := [11974])

-- 同意 · 敏感健康信息，收集健康信息或上传健康信息或AI解读健康信息时，平台应取得单独同意
def paragraph_12387 : Clause :=
  clause 12387 "@12387" "3d2cee23ce6dee89" [
    express .provider .duty .user [.«取得单独同意»]
      { required := [.«敏感健康信息»],
        alternatives := [.«收集健康信息», .«上传健康信息», .«AI解读健康信息»] },
    express .parties .effect .provider [.«依隐私政策及同步说明»]
      { required := [.«敏感健康信息»] }] (sources := [11974])
    (needs := ["隐私政策@AQDP", "数据云端同步与AI服务说明@AQDS"])

-- 同步 · 排除健康云同步开启时，平台对应的效果为限制相关设备语音屏显
def paragraph_12488 : Clause :=
  clause 12488 "@12488" "f7de51a99e12d237" [
    express .provider .effect .user [.«限制相关设备语音屏显»] { excluded := [.«健康云同步开启»] },
    express .provider .possibility .user [.«语音引导开云»] { excluded := [.«健康云同步开启»] },
    express .user .permission .provider [.«选择不开启»],
    express .provider .ban .user [.«因未开云限制其他基础功能»]
      { excluded := [.«健康云同步开启»] }] (sources := [11974])

-- 缓存 · 重连前变更设置参看同步说明
def paragraph_12610 : Clause :=
  clause 12610 "@12610" "0d0e59dedb730bed" [
    express .provider .effect .user [.«暂存本地»] { required := [.«设备断连»] },
    express .provider .effect .user [.«重连后上传»] { required := [.«断连时暂存», .«已重连»] },
    express .provider .disclaimer .user [.«无过错范围内无法上传或丢失责任»]
      { required := [.«因遗失损坏超期或清除等未上传或丢失»],
        excluded := [.«平台存在过错», .«依法不得排除限制»] },
    express .provider .liability .user [.«依法担责»]
      { required := [.«故意或重大过失致损»] }] (sources := [11974])

-- 成年 · 平台对应的效果为健康服务面向成年人
def paragraph_12753 : Clause :=
  clause 12753 "@12753" "7a5c05c630e1b48c" [
    express .provider .effect .user [.«健康服务面向成年人»],
    express .user .duty .provider [.«自主判断健康信息»],
    express .user .liability .provider [.«就医用药等医疗决策»]] (sources := [11974])

-- 标识 · AI健康生成内容时，平台应加可感知提示及文件元数据溯源标识
def paragraph_12800 : Clause :=
  clause 12800 "@12800" "2f4d214177f80cf7" [
    express .provider .duty .user [.«加可感知提示及文件元数据溯源标识»] { required := [.«AI健康生成内容»] },
    express .user .ban .provider [.«删改隐伪标识», .«混淆误认提供»] { required := [.«对外提供健康生成内容»] },
    express .user .liability .provider [.«违反标识条后果»]
      { required := [.«违反健康内容标识要求»] }] (sources := [11974])
    (needs := ["人工智能生成合成内容标识办法", "GB45438—2025"])

-- 算法 · 用户应了解所用生成式AI和算法情况
def paragraph_13085 : Clause :=
  clause 13085 "4.2.1" "284183e49565ecbc" [
    express .user .duty .provider [.«了解所用生成式AI和算法情况»]] (needs := ["服务算法及模型备案公示说明@AQDM"])

-- 语音 · 平台应依法在涉及页面提示
def paragraph_13222 : Clause :=
  clause 13222 "4.2.2" "4066198f2028358d" [
    express .provider .duty .user [.«依法在涉及页面提示»],
    express .provider .possibility .user [.«交互语音不逐次特别标识»],
    express .user .duty .provider [.«确认使用者尤其未成年人知悉说明理解合成性质»]]

-- 归属 · 使用人工智能类服务且遵约守法时，用户对应的效果为输入输出权益归用户或合法权利人
def paragraph_13399 : Clause :=
  clause 13399 "4.2.3" "26592752dd66fb2d" [
    express .user .effect .provider [.«输入输出权益归用户或合法权利人»] { required := [.«使用人工智能类服务», .«遵约守法»] },
    express .user .liability .provider [.«输入输出内容合法合规责任»] { required := [.«使用人工智能类服务»] }]

-- 书面 · 下列三项共用平台与相关权利人书面同意前提
def paragraph_13513 : Clause :=
  clause 13513 "4.2.3@13513" "1f5b8bb83fbf125a" [] (reason := "下列三项共用平台与相关权利人书面同意前提")

-- 商用 · 排除平台及权利人书面同意时，用户不得商用AI生成内容
def paragraph_13536 : Clause :=
  clause 13536 "1)@13536" "54c3bbfec44cc032" [
    express .user .ban .provider [.«商用AI生成内容»] { excluded := [.«平台及权利人书面同意»] }] (sources := [13513])

-- 竞争 · 排除平台及权利人书面同意时，用户不得利用平台及其AI产品开发竞品服务
def paragraph_13560 : Clause :=
  clause 13560 "2)@13560" "f8442ed0da812aeb" [
    express .user .ban .provider [.«利用平台及其AI产品开发竞品服务»]
      { excluded := [.«平台及权利人书面同意»] }] (sources := [13513])

-- 训练 · 排除平台及权利人书面同意时，用户不得用生成内容训练优化模型
def paragraph_13592 : Clause :=
  clause 13592 "3)@13592" "720658e41d8e2ca6" [
    express .user .ban .provider [.«用生成内容训练优化模型»]
      { excluded := [.«平台及权利人书面同意»] }] (sources := [13513])

-- 训练 · 充分保障个人权益且提供改进AI服务时，平台可处理输入含反馈优化训练模型
def paragraph_13619 : Clause :=
  clause 13619 "3)@13619" "8fcf82a122138685" [
    express .provider .permission .user [.«处理输入含反馈优化训练模型»]
      { required := [.«充分保障个人权益», .«提供改进AI服务»] },
    express .provider .permission .user [.«存用输出及使用记录»] { required := [.«实现AI服务目的»] }]

-- 重复 · 用户对应的效果为不享有其他用户输入所生内容权益即使相同相似
def paragraph_13746 : Clause :=
  clause 13746 "3)@13746" "c03336f71ccb300a" [
    express .user .effect .provider [.«不享有其他用户输入所生内容权益即使相同相似»]]

-- 内容 · 使用生成式模型服务时，用户不得违法违规侵权或涉不良政治暴力色情
def paragraph_13857 : Clause :=
  clause 13857 "3)@13857" "5365afb562f073ec" [
    express .user .ban .provider [.«违法违规侵权或涉不良政治暴力色情»]
      { required := [.«使用生成式模型服务»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .user .ban .provider [.«用模型从事非法目的», .«包含可致不良后果虚假信息»] { required := [.«使用生成式模型服务»] },
    express .user .liability .provider [.«依法承担纠纷责任»] { required := [.«不当使用导致纠纷»] }]

-- 局限 · 自动及人工过滤仍有错误风险
def paragraph_14050 : Clause :=
  clause 14050 "4.2.4" "4a5686235d288258" [
    express .provider .disclaimer .user [.«合规准确完整保证及专业意见立场承诺»],
    express .user .duty .provider [.«甄别自主判断依法使用通用问答»],
    express .user .liability .provider [.«通用问答使用风险责任»],
    express .provider .disclaimer .user [.«因AI或算法服务致用户或第三方损害责任»] { excluded := [.«法律另有明确规定»] }]

-- 境外 · 大陆以外使用时，用户可能无法正常用
def paragraph_14346 : Clause :=
  clause 14346 "4.2.5" "c92d7ede2a87c5b3" [
    express .user .possibility .provider [.«无法正常用»] { required := [.«大陆以外使用»] },
    express .user .duty .provider [.«依法与销售商协商»] { required := [.«大陆以外使用», .«其他渠道获得», .«无法正常使用»] },
    express .provider .disclaimer .user [.«因境外使用受限的责任»]
      { required := [.«大陆以外使用», .«其他渠道获得», .«无法正常使用»] }]

-- 个性 · 平台可能据依法收集设备信息记录算法推荐内容或商业广告
def paragraph_14500 : Clause :=
  clause 14500 "@14500" "92ad77667086a833" [
    express .provider .possibility .user [.«据依法收集设备信息记录算法推荐内容或商业广告»]]

-- 关闭 · 用户可拒绝个性化推荐、经设置关内容推荐或广告推荐或两者
def paragraph_14565 : Clause :=
  clause 14565 "@14565" "9f8dd2606e8761a2" [
    express .user .permission .provider [.«拒绝个性化推荐», .«经设置关内容推荐或广告推荐或两者»],
    express .provider .possibility .user [.«继续展示与个人特征无直接关联的通用内容广告»] { required := [.«已关个性化推荐»] }]

-- 隐私 · 数据处理参见隐私政策对应项
def paragraph_14665 : Clause :=
  clause 14665 "@14665" "443865006c631476" [] (needs := ["隐私政策@AQDP"]) (reason := "数据处理参见隐私政策对应项")

-- 成本 · 用户应自购设备手机等承担装置和接入上网通信费用
def paragraph_14718 : Clause :=
  clause 14718 "5.1" "e1eafdb7905e35ff" [
    express .user .duty .provider [.«自购设备手机等承担装置和接入上网通信费用»],
    express .user .effect .provider [.«消耗设备流量资源»] { required := [.«使用本产品»] }]

-- 非商 · 排除平台另行书面授权时，用户不得商用产品服务
def paragraph_14859 : Clause :=
  clause 14859 "5.2" "e3273caeac1fd46d" [
    express .user .ban .provider [.«商用产品服务»] { excluded := [.«平台另行书面授权»] },
    express .user .ban .provider [.«复制拷贝出售转售或用服务及使用取得作广告商业目的»]]

-- 信息 · 服务或社区时，用户不得敏感违法信息
def paragraph_14948 : Clause :=
  clause 14948 "5.3" "89f55b116c97f0f3" [
    express .user .ban .provider [.«敏感违法信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])]

-- 原则 · 服务或社区时，用户不得反对宪法基本原则信息
def paragraph_15025 : Clause :=
  clause 15025 "5.3.1" "b0d0a6cb095a7229" [
    express .user .ban .provider [.«反对宪法基本原则信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 国家 · 服务或社区时，用户不得危害国家安全泄密颠覆破坏统一信息
def paragraph_15046 : Clause :=
  clause 15046 "5.3.2" "92046c97e7a88afe" [
    express .user .ban .provider [.«危害国家安全泄密颠覆破坏统一信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 荣誉 · 服务或社区时，用户不得损害国家荣誉利益信息
def paragraph_15082 : Clause :=
  clause 15082 "5.3.3" "2208b1b30c16ac95" [
    express .user .ban .provider [.«损害国家荣誉利益信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 民族 · 服务或社区时，用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_15100 : Clause :=
  clause 15100 "5.3.4" "7043f6a8acd9fc63" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 宗教 · 服务或社区时，用户不得破坏宗教政策宣扬邪教封建迷信信息
def paragraph_15127 : Clause :=
  clause 15127 "5.3.5" "2eebc78f6686cb5a" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教封建迷信信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 秩序 · 服务或社区时，用户不得造谣扰乱秩序破坏稳定信息
def paragraph_15154 : Clause :=
  clause 15154 "5.3.6" "1be086f675ffffcb" [
    express .user .ban .provider [.«造谣扰乱秩序破坏稳定信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 不良 · 服务或社区时，用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪信息
def paragraph_15181 : Clause :=
  clause 15181 "5.3.7" "6fb61420694c726f" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 侮辱 · 服务或社区时，用户不得侮辱诽谤侵害他人权益信息
def paragraph_15215 : Clause :=
  clause 15215 "5.3.8" "b633b3ccf3daba3c" [
    express .user .ban .provider [.«侮辱诽谤侵害他人权益信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 反感 · 服务或社区时，用户不得虚假欺诈有害胁迫侵犯隐私骚扰侵害中伤粗俗猥亵等道德反感信息
def paragraph_15241 : Clause :=
  clause 15241 "5.3.9" "3c36f421b7c78c60" [
    express .user .ban .provider [.«虚假欺诈有害胁迫侵犯隐私骚扰侵害中伤粗俗猥亵等道德反感信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 侵权 · 服务或社区时，用户不得侵犯名誉肖像知识产权商业秘密等信息
def paragraph_15298 : Clause :=
  clause 15298 "5.3.10" "97fe04a0873516c3" [
    express .user .ban .provider [.«侵犯名誉肖像知识产权商业秘密等信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 营销 · 服务或社区时，用户不得骚扰广告过度营销垃圾性或性暗示信息
def paragraph_15338 : Clause :=
  clause 15338 "5.3.11" "1771d890e54e77e9" [
    express .user .ban .provider [.«骚扰广告过度营销垃圾性或性暗示信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 其他 · 服务或社区时，用户不得其他违法违规违反政策公序良俗公德或干扰运营并侵权信息
def paragraph_15379 : Clause :=
  clause 15379 "5.3.12" "88b67450562684e5" [
    express .user .ban .provider [.«其他违法违规违反政策公序良俗公德或干扰运营并侵权信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [14948])

-- 行为 · 不得实施以下行为
def paragraph_15443 : Clause :=
  clause 15443 "5.4" "d6e1949cb37a64f7" [] (reason := "不得实施以下行为")

-- 版权 · 用户不得删设备客户端应用版权信息
def paragraph_15465 : Clause :=
  clause 15465 "5.4.1" "e7a3167748505cd0" [
    express .user .ban .provider [.«删设备客户端应用版权信息»]] (sources := [15443])

-- 逆向 · 用户不得反向工程反汇编反编译等探源
def paragraph_15513 : Clause :=
  clause 15513 "5.4.2" "13eee93056f359b5" [
    express .user .ban .provider [.«反向工程反汇编反编译等探源»]] (sources := [15443])

-- 权利 · 用户不得出租出借复制修改链接转载汇编发表出版镜像等平台权利内容
def paragraph_15576 : Clause :=
  clause 15576 "5.4.3" "5b44e94660e9e88e" [
    express .user .ban .provider [.«出租出借复制修改链接转载汇编发表出版镜像等平台权利内容»]] (sources := [15443])

-- 数据 · 用户不得复制修改增删挂接或衍生内存交互系统数据含插件外挂未授权接入
def paragraph_15637 : Clause :=
  clause 15637 "5.4.4" "700189c85245c17c" [
    express .user .ban .provider [.«复制修改增删挂接或衍生内存交互系统数据含插件外挂未授权接入»]] (sources := [15443])

-- 指令 · 用户不得篡改伪造指令数据改变功能效果、运营或公开传播相关软件方法
def paragraph_15781 : Clause :=
  clause 15781 "5.4.5" "59a56f1c9fbc7c2d" [
    express .user .ban .provider [.«篡改伪造指令数据改变功能效果», .«运营或公开传播相关软件方法»]] (sources := [15443])

-- 工具 · 用户不得以非官方非授权软件插件外挂系统登录使用、制作发布传播此等工具
def paragraph_15866 : Clause :=
  clause 15866 "5.4.6" "7a08485692d033af" [
    express .user .ban .provider [.«以非官方非授权软件插件外挂系统登录使用», .«制作发布传播此等工具»]] (sources := [15443])

-- 干扰 · 用户不得干扰设备服务页组件模块数据
def paragraph_15936 : Clause :=
  clause 15936 "5.4.7" "41d5c183959f81f0" [
    express .user .ban .provider [.«干扰设备服务页组件模块数据»] (ways := [.direct, .authorize])] (sources := [15443])

-- 兜底 · 排除平台明示授权时，用户不得其他行为
def paragraph_15986 : Clause :=
  clause 15986 "5.4.8" "9afe0f8e661decf7" [
    express .user .ban .provider [.«其他行为»] { excluded := [.«平台明示授权»] }] (sources := [15443])

-- 许可 · 用户应合法用设备方可获服务页许可和服务
def paragraph_16009 : Clause :=
  clause 16009 "5.5" "18bfaeada573852c" [
    express .user .duty .provider [.«合法用设备方可获服务页许可和服务»],
    express .user .liability .provider [.«自负转让风险后果»] { alternatives := [.«转设备所有权», .«转设备使用权»] }]

-- 利益 · 用户不得侵害平台关联方权益或作可能致损不利行为
def paragraph_16098 : Clause :=
  clause 16098 "5.6" "65ef53a4b15fc05b" [
    express .user .ban .provider [.«侵害平台关联方权益或作可能致损不利行为»],
    express .user .liability .group [.«全额赔付支出损失含合理律师费»] { required := [.«使用服务致平台关联方或第三方担责或受损»] }]

-- 风险 · 用户承担的责任为账号全部行为含发布启用及后果
def paragraph_16257 : Clause :=
  clause 16257 "5.7" "c83cb5fa4a4b4602" [
    express .user .liability .provider [.«账号全部行为含发布启用及后果»],
    express .user .duty .provider [.«审慎判断第三方技能服务»],
    express .user .liability .provider [.«使用及依赖第三方风险»] { required := [.«使用第三方技能服务»] },
    express .provider .disclaimer .user [.«相关损害责任»]
      { required := [.«因第三方技能服务风险受损»],
        excluded := [.«平台存在过错», .«法律法规明确规定»] }]

-- 合成 · 以下就深度合成和生成技术特别强调
def paragraph_16462 : Clause :=
  clause 16462 "5.8" "20fe988514115ff8" [] (reason := "以下就深度合成和生成技术特别强调")

-- 制作 · 制作信息所适用规则
def paragraph_16515 : Clause :=
  clause 16515 "5.8.1" "22a0df0ac2151c49" [] (sources := [16462]) (reason := "制作信息所适用规则")

-- 范围 · 涵盖头像名称输入回复生成等上传复制生成存储发布传播的全部内容
def paragraph_16549 : Clause :=
  clause 16549 "1)@16549" "2b1e9522f29fb621" [] (sources := [16515]) (reason := "涵盖头像名称输入回复生成等上传复制生成存储发布传播的全部内容")

-- 行为 · 用户应遵守法律政策秩序道德
def paragraph_16645 : Clause :=
  clause 16645 "2)@16645" "57ba4ac7821ef9a8" [
    express .user .duty .provider [.«遵守法律政策秩序道德»],
    express .user .ban .provider [.«反动色情暴力冒犯侮辱等信息»] (ways := [.input, .make])] (sources := [16515])

-- 权源 · 用户应保证自有或获授权且依指令处理生成不侵权
def paragraph_16713 : Clause :=
  clause 16713 "3)@16713" "c5e5ffe3deb0331c" [
    express .user .duty .provider [.«保证自有或获授权且依指令处理生成不侵权»],
    express .user .duty .provider [.«积极应诉举证解困»] { required := [.«侵权致平台或合作方被投诉举报索赔诉讼»] },
    express .user .liability .group [.«全赔名誉声誉财产直接间接损失»]
      { required := [.«因侵权致平台或合作方受损»] }] (sources := [16515])

-- 真假 · 用户不得编造传播虚假信息
def paragraph_16980 : Clause :=
  clause 16980 "4)@16980" "8a82cc20d82df4f4" [
    express .user .ban .provider [.«编造传播虚假信息»],
    express .user .duty .provider [.«依法显著标识»] { required := [.«发布传播制作的非真实信息»] },
    express .provider .duty .authority [.«依法留记录并报告网信及有关部门»]
      { required := [.«非法编造传播虚假信息»] }] (sources := [16515])

-- 上传 · 用户承担的责任为上传内容责任
def paragraph_17115 : Clause :=
  clause 17115 "5.8.2" "f349e9217f82e422" [
    express .user .liability .provider [.«上传内容责任»],
    express .provider .disclaimer .user [.«公开展示使用用户创建上传内容责任»] { required := [.«法律允许»] },
    express .provider .power .user [.«删除内容»]
      { alternatives := [.«平台认定违法或违反协议政策», .«有权监管机构认定违法或违反协议政策»] }] (sources := [16462])

-- 开发 · 利用技术开发应用或利用技术对外服务时，用户应事先获平台书面授权、遵守网络数据个人信息及深度合成等法规
def paragraph_17252 : Clause :=
  clause 17252 "5.8.3" "f06e83bb0a7f7d8a" [
    express .user .duty .provider [.«事先获平台书面授权», .«遵守网络数据个人信息及深度合成等法规»]
      { alternatives := [.«利用技术开发应用», .«利用技术对外服务»] },
    express .provider .disclaimer .user [.«相关法律责任风险»]
      { alternatives := [.«利用技术开发应用», .«利用技术对外服务»] }] (sources := [16462])

-- 举报 · 发现违法违规或收到违法违规举报时，平台有权不通知即删屏、收回账号权限、限制暂停终止部分或全部服务、求偿追责
def paragraph_17439 : Clause :=
  clause 17439 "5.9" "030bcca041a1cc47" [
    express .provider .power .user [.«不通知即删屏», .«收回账号权限», .«限制暂停终止部分或全部服务», .«求偿追责»]
      { alternatives := [.«发现违法违规», .«收到违法违规举报»] },
    express .provider .duty .user [.«严厉处理»] { required := [.«危害国家公共安全或国防利益»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«违规致其他用户平台合作方受损»] },
    express .user .possibility .provider [.«刑事责任»] { required := [.«违规致其他用户平台合作方受损», .«情节严重»] }]

-- 备份 · 用户应备份数据
def paragraph_17633 : Clause :=
  clause 17633 "5.10" "818c65e6c668ccbd" [
    express .user .duty .provider [.«备份数据»],
    express .provider .noDuty .user [.«提供备份»],
    express .provider .disclaimer .user [.«备份责任»] { excluded := [.«法律明确规定»] }]

-- 信息 · 使用服务时，用户对应的效果为同意接受各类信息服务
def paragraph_17702 : Clause :=
  clause 17702 "5.11" "06d75594eab78a31" [
    express .user .effect .provider [.«同意接受各类信息服务»] { required := [.«使用服务»] }]

-- 第三方 · 预置链接与关联方亦可能在内
def paragraph_17753 : Clause :=
  clause 17753 "6.1" "e15c74d2622f455e" [
    express .provider .effect .user [.«仅提供开通订购调用使用入口»]]

-- 入口 · 预置与自行开通订购调用使用都适用下列条件
def paragraph_17889 : Clause :=
  clause 17889 "6.2" "cb8c2c1c1f849f83" [] (reason := "预置与自行开通订购调用使用都适用下列条件")

-- 交易 · 平台对应的效果为仅供语音交互技术且签约不使平台参交易
def paragraph_17940 : Clause :=
  clause 17940 "6.2.1" "4c705ffe8c2f297a" [
    express .provider .effect .user [.«仅供语音交互技术且签约不使平台参交易»],
    express .provider .disclaimer .user [.«双方行为及服务合法准确有效安全的明示默示保证»]] (sources := [17889])

-- 离页 · 平台对应的效果为不监督控制亦不因预置链接表示推荐采纳赞助关联
def paragraph_18075 : Clause :=
  clause 18075 "6.2.2" "00f58ca823c7bd41" [
    express .provider .effect .user [.«不监督控制亦不因预置链接表示推荐采纳赞助关联»],
    express .provider .disclaimer .user [.«第三方技能担保及审查变动质量内容政策等责任»] { excluded := [.«法律明确规定»] },
    express .parties .effect .provider [.«协议政策不再适用»] { required := [.«离开服务页或客户端»] },
    express .user .duty .provider [.«细阅第三方条款及隐私处理», .«交易前适当背景调查»] { required := [.«使用第三方技能服务»] },
    express .user .permission .provider [.«选择是否链接信息»],
    express .provider .possibility .user [.«链接随时中断»]
      { required := [.«已链接第三方»] }] (sources := [17889])
    (needs := ["第三方技能服务条款"])

-- 约定 · 使用第三方技能服务时，用户应另行订约遵循业务流程规范
def paragraph_18460 : Clause :=
  clause 18460 "6.2.3" "adae16e0e5c1f0ab" [
    express .user .duty .external [.«另行订约遵循业务流程规范»] { required := [.«使用第三方技能服务»] },
    express .user .duty .external [.«支付费用»] { required := [.«使用第三方技能服务», .«需要付费»] },
    express .user .duty .provider [.«审慎判断合法准确有效安全»] { required := [.«使用第三方技能服务»] },
    express .user .liability .provider [.«使用风险后果»]
      { required := [.«使用第三方技能服务»] }] (sources := [17889])

-- 争议 · 与第三方技能服务方争议时，用户应依第三方规范流程协商
def paragraph_18588 : Clause :=
  clause 18588 "6.2.4" "866af96d2b16cd71" [
    express .user .duty .external [.«依第三方规范流程协商»] { required := [.«与第三方技能服务方争议»] },
    express .provider .disclaimer .user [.«第三方技能纠纷责任»]
      { required := [.«与第三方技能服务方争议»],
        excluded := [.«平台过错导致纠纷»] }] (sources := [17889])

-- 传递 · 同时用第三方技能服务时，平台可向第三方传互动指令信息、从第三方取注册使用信息
def paragraph_18680 : Clause :=
  clause 18680 "6.3" "a2e5323b02cd6503" [
    express .provider .permission .user [.«向第三方传互动指令信息», .«从第三方取注册使用信息»]
      { required := [.«同时用第三方技能服务»] }]

-- 协助 · 平台可协助解决用户与第三方争议
def paragraph_18786 : Clause :=
  clause 18786 "6.4" "bc952eadc0c6a433" [
    express .provider .permission .user [.«协助解决用户与第三方争议»],
    express .provider .effort .user [.«协调»] { required := [.«第三方争议»] },
    express .provider .disclaimer .user [.«协调实际效果保证»]
      { required := [.«第三方争议»],
        excluded := [.«法律明确规定»] }]

-- 开放 · 区分预置或自行开通服务与开发者上架应用
def paragraph_18893 : Clause :=
  clause 18893 "@18893" "c196f3a5cd511b7f" [
    express .external .permission .provider [.«经开放平台上架技能插件应用»],
    express .external .permission .user [.«经启用向用户提供服务»] { required := [.«用户启用第三方应用»] }]

-- 独立 · 用户启用第三方应用时，第三方对应的效果为作为独立处理者依自身政策收处个人信息
def paragraph_19028 : Clause :=
  clause 19028 "6.5.1" "8661767dcff355d5" [
    express .external .effect .user [.«作为独立处理者依自身政策收处个人信息»] { required := [.«用户启用第三方应用»] },
    express .provider .effect .user [.«仅提供必要能力接入通道»] { required := [.«用户启用第三方应用»] },
    express .provider .disclaimer .user [.«第三方开发者数据处理控制责任»]] (sources := [18893])

-- 关闭 · 首次启用第三方应用时，平台应弹窗或页面展示权限及数据范围
def paragraph_19159 : Clause :=
  clause 19159 "6.5.2" "1a7fcb2b06ae5bdf" [
    express .provider .duty .user [.«弹窗或页面展示权限及数据范围»] { required := [.«首次启用第三方应用»] },
    express .provider .ban .user [.«启用第三方应用»]
      { required := [.«首次启用第三方应用»],
        excluded := [.«用户明确授权»] },
    express .user .permission .provider [.«随时查看关闭移除已启用应用»],
    express .external .effect .user [.«无法继续获取数据»]
      { required := [.«已关闭第三方应用»] }] (sources := [18893])

-- 争议 · 第三方承担的责任为应用内容功能质量安全合法合规责任
def paragraph_19305 : Clause :=
  clause 19305 "6.5.3" "9b5803138b3a4905" [
    express .external .liability .user [.«应用内容功能质量安全合法合规责任»],
    express .provider .duty .user [.«依开放规则作基本审核»] { required := [.«上架应用»] },
    express .provider .disclaimer .user [.«可用准确安全担保»],
    express .user .duty .external [.«先向开发者主张权利»] { required := [.«第三方应用争议»] },
    express .user .permission .provider [.«经客服请求协助转达»]
      { required := [.«第三方应用争议», .«无法有效行权»] }] (sources := [18893])

-- 开发 · 接入开放平台时，第三方应遵守开发者协议上架规范含最少数据合规及深度标识
def paragraph_19469 : Clause :=
  clause 19469 "6.5.4" "b3c435df791372a7" [
    express .external .duty .provider [.«遵守开发者协议上架规范含最少数据合规及深度标识»] { required := [.«接入开放平台»] },
    express .provider .power .user [.«立即下架或限制应用并通知已启用用户»]
      { required := [.«发现第三方应用违规»] }] (sources := [18893])
    (needs := ["千问AI硬件开放平台开发者协议@AQDX", "上架规范"])

-- 收费 · 使用收费服务时，用户应按公布标准方式付费
def paragraph_19608 : Clause :=
  clause 19608 "7.1" "fc0f2a165acbacb2" [
    express .user .duty .provider [.«按公布标准方式付费»] { required := [.«使用收费服务»] }]

-- 免费 · 暂不收费服务时，用户可能需满足公布条件
def paragraph_19694 : Clause :=
  clause 19694 "7.2" "20e95902d017fba6" [
    express .user .possibility .provider [.«需满足公布条件»] { required := [.«暂不收费服务»] },
    express .provider .power .user [.«据实单方变更内容期限标准»] { required := [.«暂不收费服务»] },
    express .user .effect .provider [.«接受前述变更»] { required := [.«暂不收费服务», .«平台变更»] }]

-- 改价 · 平台可能变更标准方式或转收费
def paragraph_19804 : Clause :=
  clause 19804 "7.3" "aaa36e67217aca6e" [
    express .provider .possibility .user [.«变更标准方式或转收费»],
    express .provider .duty .user [.«预先在对应页面通知或公告»] { alternatives := [.«拟变更收费», .«拟转收费»] },
    express .user .effect .provider [.«不能继续使用收费功能»] { required := [.«拒绝付费»] }]

-- 个人 · 平台应按隐私政策收用存享个人信息
def paragraph_19937 : Clause :=
  clause 19937 "8.1" "71f4b69d495121e5" [
    express .provider .duty .user [.«按隐私政策收用存享个人信息»],
    express .user .duty .provider [.«细读隐私政策»]] (needs := ["隐私政策@AQDP"])

-- 内容 · 平台对应的效果为享有自创委托内容所有权知识产权、享受许内容合法使用权
def paragraph_20013 : Clause :=
  clause 20013 "9.1" "70e1fef0ef88a377" [
    express .provider .effect .user [.«享有自创委托内容所有权知识产权», .«享受许内容合法使用权»],
    express .user .ban .provider [.«保存备份使用或授权他人用平台权利及受许内容»] { excluded := [.«平台事先书面授权»] }]

-- 运营 · 平台对应的效果为享全部运营数据权利含用户列表关系技能使用
def paragraph_20157 : Clause :=
  clause 20157 "9.2" "8e2a986477a08ee2" [
    express .provider .effect .user [.«享全部运营数据权利含用户列表关系技能使用»],
    express .user .ban .provider [.«利用用户列表关系及给其他用户发信息», .«保存备份使用或授权他人用运营数据»]
      { excluded := [.«平台事先书面同意»] }]

-- 抓取 · 排除平台事先书面同意时，任何人不得抓取复制监视产品服务或内容
def paragraph_20280 : Clause :=
  clause 20280 "9.3" "19cdf37baa2cce92" [
    express .anyone .ban .provider [.«抓取复制监视产品服务或内容»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«依法追责»] { required := [.«未经事先书面同意抓取复制监视»] }]

-- 处理 · 用户违规时，平台有权依严重程度选一种或多种措施
def paragraph_20395 : Clause :=
  clause 20395 "10.1" "41760dbbfd17d854" [
    express .provider .power .user [.«依严重程度选一种或多种措施»] { required := [.«用户违规»] },
    express .provider .effect .user [.«一并追究法律责任»] { required := [.«用户违规», .«情节严重»] }]

-- 删除 · 用户违规时，平台有权删除违规信息
def paragraph_20458 : Clause :=
  clause 20458 "10.1.1" "45df611a9874df41" [
    express .provider .power .user [.«删除违规信息»] { required := [.«用户违规»] }] (sources := [20395])

-- 限制 · 用户违规时，平台有权限制中止含下线收回资源限账号操作
def paragraph_20473 : Clause :=
  clause 20473 "10.1.2" "d3d5236fa885dcdc" [
    express .provider .power .user [.«限制中止含下线收回资源限账号操作»]
      { required := [.«用户违规»] }] (sources := [20395])

-- 终止 · 用户违规时，平台有权终止服务及协议
def paragraph_20531 : Clause :=
  clause 20531 "10.1.3" "ac2e56d6589f033b" [
    express .provider .power .user [.«终止服务及协议»] { required := [.«用户违规»] }] (sources := [20395])

-- 追责 · 用户违规时，平台有权追究法律责任
def paragraph_20557 : Clause :=
  clause 20557 "10.1.4" "12096edfdeff7567" [
    express .provider .power .user [.«追究法律责任»] { required := [.«用户违规»] }] (sources := [20395])

-- 其他 · 用户违规时，平台有权其他平台认为适合措施
def paragraph_20575 : Clause :=
  clause 20575 "10.1.5" "ef6654796ccd08e9" [
    express .provider .power .user [.«其他平台认为适合措施»] { required := [.«用户违规»] }] (sources := [20395])

-- 审查 · 平台有权以普通非专业知识标准审查违约
def paragraph_20597 : Clause :=
  clause 20597 "10.2" "3ef104952166a941" [
    express .provider .power .user [.«以普通非专业知识标准审查违约»],
    express .user .effect .provider [.«认可审查结果与证据含关联方电子证据»],
    express .user .ban .provider [.«撤销认可»] { excluded := [.«双方另有明确约定»] },
    express .provider .power .user [.«按认定适用协议规则处理或中止终止»] { required := [.«已认定违约»] },
    express .provider .noDuty .user [.«另征同意»] { required := [.«按认定处理»] },
    express .user .effect .provider [.«不免应负法律责任»] { required := [.«按规则处理后»] }]

-- 赔偿 · 违法或违反协议规则，致平台损失或致平台被索赔或致平台受行政处罚时，用户承担的责任为全赔平台其他用户第三方实际损失及合理律师费
def paragraph_20793 : Clause :=
  clause 20793 "10.3" "8cf7eaba162e1104" [
    express .user .liability .group [.«全赔平台其他用户第三方实际损失及合理律师费»]
      { required := [.«违法或违反协议规则»],
        alternatives := [.«致平台损失», .«致平台被索赔», .«致平台受行政处罚»] }]

-- 现状 · 平台对应的效果为按现状瑕疵及当前功能提供
def paragraph_20907 : Clause :=
  clause 20907 "11.1" "5efe3df57a3550a0" [
    express .provider .effect .user [.«按现状瑕疵及当前功能提供»],
    express .provider .disclaimer .user [.«无错持续纠正全部缺陷适用可靠准确满足要求效果等明示默示保证»]
      { excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«依现有技术尽最大努力保安全正常运行»]]

-- 破坏 · 恶意程序或攻击破坏致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_21289 : Clause :=
  clause 21289 "11.1.1" "82a972a276548ff6" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«恶意程序或攻击破坏致损»],
        excluded := [.«生效司法判决»] }] (sources := [20907])

-- 故障 · 通信故障或停机维护致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_21323 : Clause :=
  clause 21323 "11.1.2" "801aab99d41b1f5a" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«通信故障或停机维护致损»],
        excluded := [.«生效司法判决»] }] (sources := [20907])

-- 操作 · 操作不当致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_21350 : Clause :=
  clause 21350 "11.1.3" "8a92a89657d8d0c9" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«操作不当致损»],
        excluded := [.«生效司法判决»] }] (sources := [20907])

-- 使用 · 使用或未能使用致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_21365 : Clause :=
  clause 21365 "11.1.4" "2f68ebd03a461f0b" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«使用或未能使用致损»],
        excluded := [.«生效司法判决»] }] (sources := [20907])

-- 其他 · 其他非过错且不可控或难合理预见致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_21386 : Clause :=
  clause 21386 "11.1.5" "a3e95d13429ae8c2" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«其他非过错且不可控或难合理预见致损»],
        excluded := [.«生效司法判决»] }] (sources := [20907])

-- 参考 · 平台对应的效果为仅参考不表示赞同不构成专业建议
def paragraph_21417 : Clause :=
  clause 21417 "11.2" "c4323804e38991e5" [
    express .provider .effect .user [.«仅参考不表示赞同不构成专业建议»],
    express .user .advice .provider [.«咨询专业人士»] { required := [.«有具体问题»] }]

-- 查询 · 平台声明免于承担信息合法真实准确有效保证
def paragraph_21516 : Clause :=
  clause 21516 "11.3" "08893c9df6c80941" [
    express .provider .disclaimer .user [.«信息合法真实准确有效保证»],
    express .provider .disclaimer .user [.«查询查看后行为结果责任»] { excluded := [.«法律明确规定»] }]

-- 数据 · 原文此处用司法裁判，区别第11.1条判决
def paragraph_21595 : Clause :=
  clause 21595 "11.4" "66e04db545a58ff3" [
    express .provider .disclaimer .user [.«因协议或使用所致数据丢失泄露及各类赔偿责任»]
      { required := [.«因协议或使用致损»],
        excluded := [.«生效司法裁判»] }]

-- 健康 · 健康服务适用下列两项
def paragraph_21715 : Clause :=
  clause 21715 "11.5" "409f925eadcba079" [] (reason := "健康服务适用下列两项")

-- 断连 · 设备断连时，平台对应的效果为暂存本地
def paragraph_21737 : Clause :=
  clause 21737 "11.5.1" "b51889baf00d3d2a" [
    express .provider .effect .user [.«暂存本地»] { required := [.«设备断连»] },
    express .provider .effect .user [.«重连后上传»] { required := [.«断连时暂存», .«已重连»] },
    express .provider .disclaimer .user [.«无过错范围内无法上传或丢失责任»]
      { required := [.«因遗失损坏超期或清除等未上传或丢失»],
        excluded := [.«平台存在过错»] }] (sources := [21715])

-- 保留 · 平台不得排除或限制依法不得排限责任
def paragraph_21839 : Clause :=
  clause 21839 "11.5.2" "1d8329e49e1ad6bf" [
    express .provider .ban .user [.«排除或限制依法不得排限责任»],
    express .provider .liability .user [.«依法担责»]
      { required := [.«故意或重大过失致损»] }] (sources := [21715])

-- 终止 · 以下任一终止情形，分权力与可能性
def paragraph_21907 : Clause :=
  clause 21907 "12.1" "a39d794e32f19e98" [] (reason := "以下任一终止情形，分权力与可能性")

-- 通知 · 提前十五天书面公告或其他合理告知，业务重大调整或平台认为必要的其他事项时，平台有权终止服务及协议
def paragraph_21930 : Clause :=
  clause 21930 "12.1.1" "7560a871717cabf6" [
    express .provider .power .user [.«终止服务及协议»]
      { required := [.«提前十五天书面公告或其他合理告知»],
        alternatives := [.«业务重大调整», .«平台认为必要的其他事项»] }] (sources := [21907])

-- 变动 · 政策法规或主管要求或生产商违约或生产商合作中止终止时，平台可能难预告中止或终止
def paragraph_22015 : Clause :=
  clause 22015 "12.1.2" "88d091197d53f5ac" [
    express .provider .possibility .user [.«难预告中止或终止»]
      { alternatives := [.«政策法规或主管要求», .«生产商违约», .«生产商合作中止终止»] },
    express .user .ban .provider [.«因此要求违约责任»] { required := [.«因所列外因中止终止»] }] (sources := [21907])

-- 即时 · 以下任一触发可立即解除及惩罚
def paragraph_22106 : Clause :=
  clause 22106 "12.1.3" "a6321f25b33e201f" [] (sources := [21907]) (reason := "以下任一触发可立即解除及惩罚")

-- 承诺 · 违反承诺保证时，平台有权立即终止并按平台规则惩罚
def paragraph_22157 : Clause :=
  clause 22157 "1)@22157" "92f3081528b4a018" [
    express .provider .power .user [.«立即终止并按平台规则惩罚»]
      { required := [.«违反承诺保证»] }] (sources := [22106])

-- 外部 · 违反淘宝规定被淘宝终止服务或违反支付宝规定被支付宝终止服务时，平台有权立即终止并按平台规则惩罚
def paragraph_22175 : Clause :=
  clause 22175 "2)@22175" "7eccdbbf2958ff28" [
    express .provider .power .user [.«立即终止并按平台规则惩罚»]
      { alternatives := [.«违反淘宝规定被淘宝终止服务», .«违反支付宝规定被支付宝终止服务»] }] (sources := [22106])

-- 其他 · 协议其他终止条件成就导致终止时，平台有权立即终止并按平台规则惩罚
def paragraph_22225 : Clause :=
  clause 22225 "3)@22225" "1e6bf689af92f78a" [
    express .provider .power .user [.«立即终止并按平台规则惩罚»]
      { required := [.«协议其他终止条件成就导致终止»] }] (sources := [22106])

-- 后果 · 协议终止时，用户承担的责任为终止前行为所致责任后果完全独立承担
def paragraph_22255 : Clause :=
  clause 22255 "12.2" "b0baec286017aa37" [
    express .user .liability .provider [.«终止前行为所致责任后果完全独立承担»] { required := [.«协议终止»] },
    express .provider .noDuty .user [.«继续提供服务»] { required := [.«协议终止»] }]

-- 转让 · 排除平台事先书面同意时，用户不得转让协议权义给第三方
def paragraph_22324 : Clause :=
  clause 22324 "12.3" "147b08e68218eef8" [
    express .user .ban .provider [.«转让协议权义给第三方»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«向关联方转部分或全部权义»] { required := [.«因市场商业安排等保障体验»] },
    express .provider .duty .user [.«以页面公告等通知»] { required := [.«已转让»] },
    express .user .effect .provider [.«权义不变»] { required := [.«已转让»] }]

-- 送达 · 平台可公告邮件站内信短信信件等通知
def paragraph_22479 : Clause :=
  clause 22479 "13.1" "5f4a803493d34add" [
    express .provider .permission .user [.«公告邮件站内信短信信件等通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发通知»] }]

-- 反向 · 用户通知平台时，用户应通过服务页公布联系方式送达
def paragraph_22550 : Clause :=
  clause 22550 "13.2" "f137e4a420191c17" [
    express .user .duty .provider [.«通过服务页公布联系方式送达»] { required := [.«用户通知平台»] }]

-- 反映 · 用户涉嫌违法违规违约或认为其他问题有必要反映时，用户可按指引反映
def paragraph_22607 : Clause :=
  clause 22607 "@22607" "2259b8a04f93c734" [
    express .user .permission .provider [.«按指引反映»]
      { alternatives := [.«用户涉嫌违法违规违约», .«认为其他问题有必要反映»] },
    express .provider .duty .user [.«及时受理处理并反馈»]
      { required := [.«已反映»],
        alternatives := [.«用户涉嫌违法违规违约», .«认为其他问题有必要反映»] }]
    (needs := ["侵权投诉指引@AQDC"])

-- 违规 · 用户涉嫌违法违规违约时，用户可反映
def paragraph_22669 : Clause :=
  clause 22669 "14.1" "833d815585b1af60" [
    express .user .permission .provider [.«反映»]
      { required := [.«用户涉嫌违法违规违约»] }] (sources := [22607])

-- 安全 · 涉嫌危害国家公共安全国防利益时，用户可反映
def paragraph_22715 : Clause :=
  clause 22715 "1)@22715" "0b64e4f3a786cb0d" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌危害国家公共安全国防利益»] }] (sources := [22669])

-- 侵权 · 涉嫌侵犯知识产权人格权财产权时，用户可反映
def paragraph_22736 : Clause :=
  clause 22736 "2)@22736" "8a968039122b8d45" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌侵犯知识产权人格权财产权»] }] (sources := [22669])

-- 虚假 · 涉嫌制作复制发布传播虚假信息时，用户可反映
def paragraph_22757 : Clause :=
  clause 22757 "3)@22757" "3bcd7890728ad26f" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌制作复制发布传播虚假信息»] }] (sources := [22669])

-- 未保 · 涉嫌危害未成年人身心健康时，用户可反映
def paragraph_22777 : Clause :=
  clause 22777 "4)@22777" "c2f4c11e3c64ea63" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌危害未成年人身心健康»] }] (sources := [22669])

-- 其他 · 认为其他问题有必要反映时，用户可反映
def paragraph_22792 : Clause :=
  clause 22792 "14.2" "7a1c6ba2b6d3edb0" [
    express .user .permission .provider [.«反映»]
      { required := [.«认为其他问题有必要反映»] }] (sources := [22607])

-- 分离 · 条款无效或条款不可执行时，双方对应的效果为可分离该项其余仍有效
def paragraph_22830 : Clause :=
  clause 22830 "15.1" "9a15d26fb95c3117" [
    express .parties .effect .provider [.«可分离该项其余仍有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 法律 · 双方对应的效果为适用中国大陆法律
def paragraph_22879 : Clause :=
  clause 22879 "15.2" "189db3131c29d65b" [
    express .parties .effect .provider [.«适用中国大陆法律»]]

-- 争议 · 签订履行解释争议时，双方尽力友好协商
def paragraph_22904 : Clause :=
  clause 22904 "15.3" "5ff2b8e4c10ed79f" [
    express .parties .effort .provider [.«友好协商»] { required := [.«签订履行解释争议»] },
    express .parties .power .provider [.«向被告住所地法院起诉»] { required := [.«签订履行解释争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-services-cn-70702af6835a7601"
  operator := "上海智信普惠科技有限公司与关联公司"
  clauses := [
    paragraph_66, paragraph_253, paragraph_387, paragraph_517,
    paragraph_721, paragraph_935, paragraph_1048, paragraph_1201,
    paragraph_1275, paragraph_1366, paragraph_1485, paragraph_1591,
    paragraph_1725, paragraph_1819, paragraph_1951, paragraph_2092,
    paragraph_2294, paragraph_2418, paragraph_2594, paragraph_2727,
    paragraph_2908, paragraph_3141, paragraph_3245, paragraph_3357,
    paragraph_3476, paragraph_3627, paragraph_3724, paragraph_3842,
    paragraph_3916, paragraph_3945, paragraph_4014, paragraph_4199,
    paragraph_4329, paragraph_4397, paragraph_4479, paragraph_4531,
    paragraph_4622, paragraph_4914, paragraph_5089, paragraph_5270,
    paragraph_5577, paragraph_5684, paragraph_5876, paragraph_5971,
    paragraph_6197, paragraph_6304, paragraph_6428, paragraph_6493,
    paragraph_6616, paragraph_6707, paragraph_6808, paragraph_6862,
    paragraph_6951, paragraph_7061, paragraph_7165, paragraph_7405,
    paragraph_7501, paragraph_7633, paragraph_7743, paragraph_7951,
    paragraph_8066, paragraph_8197, paragraph_8278, paragraph_8383,
    paragraph_8534, paragraph_8607, paragraph_8783, paragraph_8932,
    paragraph_9283, paragraph_9429, paragraph_9515, paragraph_9610,
    paragraph_9763, paragraph_9894, paragraph_9982, paragraph_10124,
    paragraph_10310, paragraph_10355, paragraph_10423, paragraph_10473,
    paragraph_10604, paragraph_10752, paragraph_11022, paragraph_11149,
    paragraph_11337, paragraph_11527, paragraph_11702, paragraph_11854,
    paragraph_11974, paragraph_12136, paragraph_12387, paragraph_12488,
    paragraph_12610, paragraph_12753, paragraph_12800, paragraph_13085,
    paragraph_13222, paragraph_13399, paragraph_13513, paragraph_13536,
    paragraph_13560, paragraph_13592, paragraph_13619, paragraph_13746,
    paragraph_13857, paragraph_14050, paragraph_14346, paragraph_14500,
    paragraph_14565, paragraph_14665, paragraph_14718, paragraph_14859,
    paragraph_14948, paragraph_15025, paragraph_15046, paragraph_15082,
    paragraph_15100, paragraph_15127, paragraph_15154, paragraph_15181,
    paragraph_15215, paragraph_15241, paragraph_15298, paragraph_15338,
    paragraph_15379, paragraph_15443, paragraph_15465, paragraph_15513,
    paragraph_15576, paragraph_15637, paragraph_15781, paragraph_15866,
    paragraph_15936, paragraph_15986, paragraph_16009, paragraph_16098,
    paragraph_16257, paragraph_16462, paragraph_16515, paragraph_16549,
    paragraph_16645, paragraph_16713, paragraph_16980, paragraph_17115,
    paragraph_17252, paragraph_17439, paragraph_17633, paragraph_17702,
    paragraph_17753, paragraph_17889, paragraph_17940, paragraph_18075,
    paragraph_18460, paragraph_18588, paragraph_18680, paragraph_18786,
    paragraph_18893, paragraph_19028, paragraph_19159, paragraph_19305,
    paragraph_19469, paragraph_19608, paragraph_19694, paragraph_19804,
    paragraph_19937, paragraph_20013, paragraph_20157, paragraph_20280,
    paragraph_20395, paragraph_20458, paragraph_20473, paragraph_20531,
    paragraph_20557, paragraph_20575, paragraph_20597, paragraph_20793,
    paragraph_20907, paragraph_21289, paragraph_21323, paragraph_21350,
    paragraph_21365, paragraph_21386, paragraph_21417, paragraph_21516,
    paragraph_21595, paragraph_21715, paragraph_21737, paragraph_21839,
    paragraph_21907, paragraph_21930, paragraph_22015, paragraph_22106,
    paragraph_22157, paragraph_22175, paragraph_22225, paragraph_22255,
    paragraph_22324, paragraph_22479, paragraph_22550, paragraph_22607,
    paragraph_22669, paragraph_22715, paragraph_22736, paragraph_22757,
    paragraph_22777, paragraph_22792, paragraph_22830, paragraph_22879,
    paragraph_22904]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
