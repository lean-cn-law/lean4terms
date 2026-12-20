import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724

open Lean4Terms.Agreements

-- 主体 · 覆盖千问AI穿戴应用、夸克与千问眼镜及后续设备和配套服务
def paragraph_64 : Clause :=
  clause 64 "@64" "41d476e532674748" [] (reason := "覆盖千问AI穿戴应用、夸克与千问眼镜及后续设备和配套服务")

-- 阅读 · 用户应接受前审慎读懂遵守特别注意免责违规争议和适用法
def paragraph_250 : Clause :=
  clause 250 "@250" "04d2b72dcf5a4119" [
    express .user .duty .provider [.«接受前审慎读懂遵守特别注意免责违规争议和适用法»],
    express .user .advice .provider [.«有疑问经客服询问»]]

-- 咨询 · 原文称本政策，列热线与应用人工客服
def paragraph_384 : Clause :=
  clause 384 "@384" "fd00c2f0080879cb" [
    express .user .permission .provider [.«咨询及反馈»],
    express .provider .duty .user [.«解释相关内容»] { required := [.«收到咨询»] },
    express .user .ban .provider [.«继续操作»] { alternatives := [.«不同意协议», .«不能准确理解解释»] }]

-- 成立 · 点击确认或其他方式接受时，用户对应的效果为视作充分阅读理解认可数据电文并受约束
def paragraph_514 : Clause :=
  clause 514 "@514" "c205b3ed1ce3d058" [
    express .user .effect .provider [.«视作充分阅读理解认可数据电文并受约束»]
      { alternatives := [.«点击确认», .«其他方式接受»] },
    express .parties .effect .provider [.«确认或使用在先生效»] { alternatives := [.«确认接受», .«已使用»] },
    express .user .ban .provider [.«以未读或未获答复等主张无效或撤销»] { required := [.«协议已生效»] },
    express .user .effect .provider [.«无法使用产品和服务»] { required := [.«不同意全部条款»] }]

-- 变更 · 规则含已发将发规范、说明与通知公告
def paragraph_718 : Clause :=
  clause 718 "@718" "fc0612c5bff332a4" [
    express .provider .power .user [.«按需制改协议规则»],
    express .provider .duty .user [.«注明更新时间在网页公示»] { required := [.«制改协议规则»] },
    express .parties .effect .provider [.«公布自动生效纳入协议»]
      { required := [.«变更已公布»],
        excluded := [.«法律法规强制另定»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«修改后继续使用»] }]

-- 设备 · 自研生产可与服务页绑定的智能穿戴终端，含夸克和千问眼镜
def paragraph_932 : Clause :=
  clause 932 "1.1" "1eed1469049e0037" [] (reason := "自研生产可与服务页绑定的智能穿戴终端，含夸克和千问眼镜")

-- 入口 · 网站客户端小程序H5及千问夸克等入口以实际开放为准
def paragraph_1045 : Clause :=
  clause 1045 "1.2" "b9c57746f2c3baa1" [] (reason := "网站客户端小程序H5及千问夸克等入口以实际开放为准")

-- 服务 · 原文指第三章，具体功能另见第四章，保留章号差别
def paragraph_1198 : Clause :=
  clause 1198 "1.3" "81761b634124abc3" [] (reason := "原文指第三章，具体功能另见第四章，保留章号差别")

-- 用户 · 包括完成登录绑定与实际使用的法律实体，含共用者
def paragraph_1272 : Clause :=
  clause 1272 "1.4" "f274d3f53b5d8ba1" [] (reason := "包括完成登录绑定与实际使用的法律实体，含共用者")

-- 关联 · 依集团最新年报披露，举优视和动景
def paragraph_1363 : Clause :=
  clause 1363 "1.4@1363" "f5ed296f142a7794" [] (reason := "依集团最新年报披露，举优视和动景")

-- 操作 · 用户应使用前了解手册协议提示说明、仅预期合理使用
def paragraph_1481 : Clause :=
  clause 1481 "2.1" "a96335c3921d5e01" [
    express .user .duty .provider [.«使用前了解手册协议提示说明», .«仅预期合理使用»],
    express .user .liability .provider [.«不当使用责任»] { required := [.«因不当使用产生»] }]

-- 健康 · 长时间使用可能分心疲劳
def paragraph_1586 : Clause :=
  clause 1586 "2.2" "8304d137cfebe9ea" [
    express .user .duty .provider [.«检查环境确保安全使用»],
    express .user .duty .provider [.«立即停用»] { alternatives := [.«身体不适», .«患特定疾病»] },
    express .user .duty .provider [.«咨询医生»] { required := [.«不适持续»] }]

-- 视力 · 无视力障碍调节功能与度数瞳距要求并列，未推断具体矫正能力
def paragraph_1719 : Clause :=
  clause 1719 "2.3" "64fa5d87ff3dd817" [
    express .user .duty .provider [.«使用前读说明书»]]

-- 遮挡 · 部分型号会遮挡实际场景
def paragraph_1812 : Clause :=
  clause 1812 "2.4" "11ccf96c14da2230" [
    express .user .duty .provider [.«确保安全才使用»],
    express .user .liability .provider [.«全部风险责任»] { required := [.«使用时违法»] }]

-- 能力 · 用户应具备相应民事行为能力
def paragraph_1943 : Clause :=
  clause 1943 "3.1" "1b1e06515132beac" [
    express .user .duty .provider [.«具备相应民事行为能力»],
    express .user .advice .provider [.«请父母监护人阅后同意再用或提供信息»] { excluded := [.«具备相应民事行为能力»] }]

-- 账号 · 用户应登录千问账号使用
def paragraph_2084 : Clause :=
  clause 2084 "@2084" "a2155382ce0d2e18" [
    express .user .duty .provider [.«登录千问账号使用»],
    express .user .duty .provider [.«依提示同意协议完成注册»] { required := [.«未注册千问账号»] },
    express .external .effect .user [.«千问公司拥有账号所有权»],
    express .user .effect .provider [.«获账号成为用户»] { required := [.«完成信息填写同意并注册»] },
    express .provider .effect .user [.«关联千问登录各服务功能的会员及资产»]]

-- 登录 · 用户可以手机号或第三方账号登录
def paragraph_2286 : Clause :=
  clause 2286 "@2286" "78f4e4984da909e5" [
    express .user .permission .provider [.«以手机号或第三方账号登录»],
    express .user .duty .provider [.«遵守第三方实名规则»] { required := [.«第三方登录»] },
    express .user .duty .provider [.«提供手机号验证后使用»] { required := [.«特定实名服务»] }]

-- 首登 · 首次登录时，用户应按引导输入账号手机号单绑并验证或授权登录签约
def paragraph_2410 : Clause :=
  clause 2410 "@2410" "479fd4bcb9f33e7a" [
    express .user .duty .provider [.«按引导输入账号手机号单绑并验证或授权登录签约»] { required := [.«首次登录»] },
    express .user .effect .provider [.«千问账号成为本产品账号»] { required := [.«首次登录», .«登录签约已完成»] },
    express .user .duty .provider [.«用首次千问账号登录»] { required := [.«再次登录»] }]

-- 绑定 · 已登录时，用户应按引导绑定设备与服务页
def paragraph_2586 : Clause :=
  clause 2586 "3.3.1" "f74faf5bd9c819aa" [
    express .user .duty .provider [.«按引导绑定设备与服务页»] { required := [.«已登录»] },
    express .user .effect .provider [.«可正常使用相关功能»]
      { required := [.«已登录», .«已绑定设备», .«所需蓝牙网络或位置权限保持»] }]

-- 换绑 · 设备可能有仅本机数据
def paragraph_2718 : Clause :=
  clause 2718 "3.3.2" "4b91878ce1b27115" [
    express .provider .effect .user [.«自动恢复出厂并删除原设备数据»] { required := [.«已解除绑定», .«再绑定其他设备»] },
    express .user .duty .provider [.«解绑前保存或备份全部数据»] { required := [.«拟解绑»] },
    express .provider .disclaimer .user [.«解绑不便损失»] { required := [.«因解绑造成»] }]

-- 资料 · 用户应提供并维持准确完整合法真实有效的个人资料
def paragraph_2898 : Clause :=
  clause 2898 "3.4" "c7f6af1870546ce8" [
    express .user .duty .provider [.«提供并维持准确完整合法真实有效的个人资料»],
    express .user .ban .provider [.«昵称头像简介等含违法侵权不良信息»],
    express .provider .power .user [.«限期改正», .«暂停使用», .«注销账号», .«收回权限»]
      { alternatives := [.«发现虚假骗登或违规资料», .«第三方投诉虚假骗登或违规资料»] }]

-- 保管 · 用户应自行保管账号
def paragraph_3131 : Clause :=
  clause 3131 "3.5.1" "1dc267aadd253752" [
    express .user .duty .provider [.«自行保管账号»],
    express .provider .ban .user [.«主动索要账号»],
    express .user .liability .provider [.«损失后果»]
      { alternatives := [.«保管不当所致», .«主动泄露所致», .«他人攻击诈骗等所致»] }]

-- 身份 · 平台对应的效果为账号密码确认身份
def paragraph_3234 : Clause :=
  clause 3234 "3.5.2" "71cbd357f4b279ff" [
    express .provider .effect .user [.«账号密码确认身份»],
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .liability .provider [.«账号全部活动责任含签约绑定发布披露支付»] { required := [.«账号被使用»] }]

-- 风险 · 发现未经授权登录或发现失窃遗失风险时，用户被建议立即通知
def paragraph_3345 : Clause :=
  clause 3345 "3.5.3" "060a239fffdf5686" [
    express .user .advice .provider [.«立即通知»] { alternatives := [.«发现未经授权登录», .«发现失窃遗失风险»] },
    express .provider .disclaimer .user [.«处置前已生后果»]
      { required := [.«处置需要合理时间», .«处置前已生后果»],
        excluded := [.«平台存在过错»] }]

-- 注销 · 用户可依页面申请注销穿戴账号、遇问题联系客服
def paragraph_3463 : Clause :=
  clause 3463 "3.6.1" "683374332827bcfc" [
    express .user .permission .provider [.«依页面申请注销穿戴账号», .«遇问题联系客服»],
    express .user .effect .provider [.«删除关联穿戴数据权益内容», .«同步注销千问账号»] { required := [.«已注销穿戴账号»] },
    express .user .duty .provider [.«仔细读注销界面政策提示»]
      { required := [.«申请注销穿戴账号»] }]
    (needs := ["千问产品隐私政策@AQT"])

-- 反向 · 用户可依政策申请注销千问账号
def paragraph_3613 : Clause :=
  clause 3613 "3.6.2" "8001837e6c5b8833" [
    express .user .permission .provider [.«依政策申请注销千问账号»],
    express .user .effect .provider [.«同步注销关联穿戴账号且不可恢复», .«穿戴数据权益内容无法单独恢复»]
      { required := [.«已注销千问账号»] }]
    (needs := ["千问产品隐私政策@AQT"])

-- 处置 · 认为账号活动异常或违法违规或违约或法律法规规定或国家有权机关要求时，平台有权暂停或终止服务及账号权限、注销账号
def paragraph_3709 : Clause :=
  clause 3709 "3.6.3" "5408054572554619" [
    express .provider .power .user [.«暂停或终止服务及账号权限», .«注销账号»]
      { alternatives := [.«认为账号活动异常», .«违法违规或违约», .«法律法规规定», .«国家有权机关要求»] }]

-- 补充 · 原文引夸克账号注销，未标版本或补充次序
def paragraph_3826 : Clause :=
  clause 3826 "3.7" "a35f135bdb1f5803" [
    express .parties .priority .provider [.«依千问用户协议和夸克账号注销协议»]
      { required := [.«千问账号事项», .«本协议未约定»] }
      (takesPriority := ["千问用户协议@AQW", "夸克账号注销协议"])]
    (needs := ["千问用户协议@AQW", "夸克账号注销协议"])

-- 服务 · 进入可用服务列举
def paragraph_3899 : Clause :=
  clause 3899 "@3899" "01071971d6cfffe7" [] (reason := "进入可用服务列举")

-- 拍照 · 用户可拍照录像
def paragraph_3927 : Clause :=
  clause 3927 "1)" "b538b6afe6380462" [
    express .user .permission .provider [.«拍照录像»],
    express .provider .effect .user [.«传存到绑定手机»] { required := [.«拍照录像»] }] (sources := [3899])

-- 编辑 · 用户可相册查看编辑照片视频
def paragraph_3996 : Clause :=
  clause 3996 "2)" "dbfb9aa707952af4" [
    express .user .permission .provider [.«相册查看编辑照片视频»],
    express .provider .effect .user [.«按版本提供修图视频图像工具», .«上传至云处理»]
      { required := [.«使用所列编辑服务工具»] }] (sources := [3899])

-- 拍摄 · 拍摄时，用户应守所在地法律并以清晰声音或手势提示旁人
def paragraph_4181 : Clause :=
  clause 4181 "3)" "ad0dbbf1f6069797" [
    express .user .duty .provider [.«守所在地法律并以清晰声音或手势提示旁人»] { required := [.«拍摄»] },
    express .user .ban .provider [.«进入禁拍场所拍摄»],
    express .user .duty .otherUser [.«获被摄人授权同意»] { required := [.«涉及其他自然人拍摄»] }] (sources := [3899])

-- 提示 · 拍摄时，平台对应的效果为亮灯响提示音
def paragraph_4311 : Clause :=
  clause 4311 "4)" "629e4d941c8bb9c7" [
    express .provider .effect .user [.«亮灯响提示音»] { required := [.«拍摄»] },
    express .user .ban .provider [.«遮挡或掩盖提示灯音»] { required := [.«拍摄»] }] (sources := [3899])

-- 责任 · 违法并违约拍摄导致责任时，用户承担的责任为民行刑等责任
def paragraph_4379 : Clause :=
  clause 4379 "5)" "82ab3b6d7d3310f0" [
    express .user .liability .provider [.«民行刑等责任»]
      { required := [.«违法并违约拍摄导致责任»] }] (sources := [3899])

-- 相簿 · 用户可经设备上传云端传网盘展示相簿
def paragraph_4460 : Clause :=
  clause 4460 "1)@4460" "b25994c4abf5a943" [
    express .user .permission .provider [.«经设备上传云端传网盘展示相簿»]] (sources := [3899])

-- 存储 · 第三方对应的效果为仅供存储同步管理分享服务
def paragraph_4512 : Clause :=
  clause 4512 "2)@4512" "83b235805b2d1a36" [
    express .external .effect .user [.«仅供存储同步管理分享服务»],
    express .external .ban .user [.«直接上传下载复制分享提供或改编用户内容»]
      { required := [.«网盘空间服务»] }] (sources := [3899])

-- 内容 · 上传或使用网盘内容时，用户或第三人承担的责任为自负公开私传内容上传使用责任
def paragraph_4603 : Clause :=
  clause 4603 "3)@4603" "faf006e7fe023eeb" [
    express .userOrThird .liability .provider [.«自负公开私传内容上传使用责任»] { required := [.«上传或使用网盘内容»] },
    express .external .effect .user [.«无法逐一审查质量安全合法真实准确»],
    express .user .duty .provider [.«谨慎判断»] { required := [.«网盘信息存在瑕疵风险»] }] (sources := [3899])

-- 导航 · 用户可经设备和服务页用第三方导航
def paragraph_4894 : Clause :=
  clause 4894 "1)@4894" "431f01d28817543a" [
    express .user .permission .provider [.«经设备和服务页用第三方导航»],
    express .external .effect .user [.«实际提供查询规划车道限行路况等服务»],
    express .provider .effect .user [.«仅数据交互传输和显示播报»]] (sources := [3899])

-- 行车 · 眼镜非驾驶专用
def paragraph_5069 : Clause :=
  clause 5069 "2)@5069" "a785e2e26fb6091c" [
    express .user .duty .provider [.«确保安全遵守道路交通法规»] { required := [.«使用导航»] },
    express .user .liability .provider [.«全部风险责任»]
      { required := [.«违法影响驾驶安全»] }] (sources := [3899])

-- 局限 · 第三方声明免于承担导航数据服务准确及时完整保证
def paragraph_5250 : Clause :=
  clause 5250 "3)@5250" "32e51d062d5d4b78" [
    express .external .disclaimer .user [.«导航数据服务准确及时完整保证»],
    express .provider .disclaimer .user [.«各环境视野清晰保证»],
    express .user .ban .provider [.«仅据辅助驾驶导航界面出行»],
    express .user .duty .provider [.«以实际道路车辆为准守法安全出行»],
    express .group .disclaimer .user [.«事故处罚损失的法定外责任»]
      { required := [.«因未按实际路况并违反交规所致»] }] (sources := [3899])

-- 导航规则 · 用户可官网客服查索服务协议规范
def paragraph_5557 : Clause :=
  clause 5557 "4)@5557" "d9323dbb46bd45a7" [
    express .user .permission .provider [.«官网客服查索服务协议规范»],
    express .user .effect .provider [.«与导航方权义依其协议»]] (sources := [3899])
    (needs := ["高德导航方协议", "功能说明@AQDA"])

-- 叫车 · 使用打车汇合引导时，平台对应的效果为实时传精确位置给出行平台并接收展示司机位置
def paragraph_5664 : Clause :=
  clause 5664 "5)@5664" "06d036c3e49bb2a9" [
    express .provider .effect .user [.«实时传精确位置给出行平台并接收展示司机位置»] { required := [.«使用打车汇合引导»] },
    express .provider .possibility .user [.«调摄像头获环境图定位»] { required := [.«使用实景引导»] },
    express .external .effect .user [.«依出行隐私政策处理»]] (sources := [3899]) (needs := ["第三方出行隐私政策"])

-- 音乐 · 用户可使用第三方音乐播客服务
def paragraph_5855 : Clause :=
  clause 5855 "1)@5855" "7128591b10d2598b" [
    express .user .permission .provider [.«使用第三方音乐播客服务»],
    express .user .duty .provider [.«按引导绑定音乐播客账号»] { required := [.«使用音乐播客»] }] (sources := [3899])

-- 侵权 · 第三方对应的效果为音视频歌曲资料列表文字由第三方提供
def paragraph_5950 : Clause :=
  clause 5950 "2)@5950" "ed451529371aa57d" [
    express .external .effect .user [.«音视频歌曲资料列表文字由第三方提供»],
    express .provider .effect .user [.«仅传输等技术服务»],
    express .external .liability .user [.«第三方音乐内容责任»] { alternatives := [.«内容违法», .«内容涉嫌侵权»] },
    express .user .permission .external [.«向音乐播客方投诉»] { required := [.«认为违法或侵权»] },
    express .user .permission .provider [.«联系客服»] { required := [.«找不到投诉途径»] },
    express .provider .duty .user [.«积极协助»]
      { required := [.«找不到投诉途径», .«已联系客服»] }] (sources := [3899])

-- 问答 · 原文先称通问后称通用
def paragraph_6175 : Clause :=
  clause 6175 "@6175" "1b3cc9084a7f6a76" [
    express .user .permission .provider [.«语音或对话框用通用问答»],
    express .provider .effect .user [.«按输入输出回复»] { required := [.«使用通用问答»] }] (sources := [3899])

-- 对话 · 用户可经设备应用唤醒或对话框用语音文字图片文件等输入
def paragraph_6282 : Clause :=
  clause 6282 "@6282" "6635aecd82de99dd" [
    express .user .permission .provider [.«经设备应用唤醒或对话框用语音文字图片文件等输入»],
    express .provider .effect .user [.«按输入生成输出»] { required := [.«使用AI对话»] }] (sources := [3899])

-- 转引 · 使用AI对话时，双方对应的效果为免责知识产权合成标识等适用第四章第二节
def paragraph_6406 : Clause :=
  clause 6406 "@6406" "6ea431c7ed880012" [
    express .parties .effect .provider [.«免责知识产权合成标识等适用第四章第二节»]
      { required := [.«使用AI对话»] }] (sources := [6282])

-- 识物 · 用户可拍图并语音输入
def paragraph_6471 : Clause :=
  clause 6471 "@6471" "152a586e1ca35b65" [
    express .user .permission .provider [.«拍图并语音输入»],
    express .provider .effect .user [.«识别图像并播报模型回答»]
      { required := [.«使用识物问答»] }] (sources := [3899])

-- 翻译 · 用户可拍图翻译
def paragraph_6594 : Clause :=
  clause 6594 "@6594" "60eb5832b41d78e1" [
    express .user .permission .provider [.«拍图翻译»],
    express .provider .effect .user [.«自动提取翻译回传手机展示图文记录»]
      { required := [.«拍图翻译»] }] (sources := [3899])

-- 识价 · 用户可拍商品识价并跳淘宝购买
def paragraph_6685 : Clause :=
  clause 6685 "@6685" "ae849c84e09c04b1" [
    express .user .permission .provider [.«拍商品识价并跳淘宝购买»],
    express .provider .effect .user [.«传图至淘宝识别返回列表»]
      { required := [.«使用商品识价»] }] (sources := [3899])

-- 分工 · 第三方对应的效果为淘宝提供识别排序推荐
def paragraph_6786 : Clause :=
  clause 6786 "@6786" "83743e22ec7cf87b" [
    express .external .effect .user [.«淘宝提供识别排序推荐»],
    express .provider .effect .user [.«仅传输等技术服务»]] (sources := [6685])

-- 拍记 · 用户可拍照语音创建并语音查询拍记、页面查改删记录
def paragraph_6840 : Clause :=
  clause 6840 "@6840" "6cb638a5a180b261" [
    express .user .permission .provider [.«拍照语音创建并语音查询拍记», .«页面查改删记录»]] (sources := [3899])

-- 识别 · 排除法律要求时，平台声明免于承担正确可靠可用保证
def paragraph_6929 : Clause :=
  clause 6929 "@6929" "f606a5fe3a7414c8" [
    express .provider .disclaimer .user [.«正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .user .duty .provider [.«自行确认拍记内容»] { required := [.«使用拍记»] }] (sources := [6840])

-- 实时翻译 · 原文作可疑，结合启用后的说明按功能可用读
def paragraph_7038 : Clause :=
  clause 7038 "1)@7038" "0ae67ebff197a6af" [
    express .user .permission .provider [.«启用实时翻译»],
    express .provider .effect .user [.«自动上传双方语音翻译并两端展示»]
      { required := [.«启用实时翻译», .«佩戴设备沟通»] }] (sources := [3899])

-- 翻译 · 平台应合理技术谨慎提供并持续开发改进
def paragraph_7142 : Clause :=
  clause 7142 "2)@7142" "7a1cf6153b1f6ece" [
    express .provider .duty .user [.«合理技术谨慎提供并持续开发改进»],
    express .provider .disclaimer .user [.«翻译内容责任»],
    express .provider .disclaimer .user [.«正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .provider .possibility .user [.«留存上传翻译内容用于训练提升»]
      { required := [.«翻译内容上传»] }] (sources := [7038])

-- 支付 · 用户可语音唤起扫码调用支付宝快捷支付
def paragraph_7381 : Clause :=
  clause 7381 "1)@7381" "aa35b71b5db9251f" [
    express .user .permission .provider [.«语音唤起扫码调用支付宝快捷支付»]] (sources := [3899])

-- 分工 · 第三方对应的效果为支付宝提供支付
def paragraph_7477 : Clause :=
  clause 7477 "2)@7477" "4c7419dfbdb88fb7" [
    express .external .effect .user [.«支付宝提供支付»],
    express .provider .effect .user [.«仅唤起扫码传输等»],
    express .user .possibility .provider [.«首次需绑定支付宝»] { required := [.«首用支付»] },
    express .user .possibility .provider [.«按页身份核验等»]
      { required := [.«使用支付», .«支付宝要求»] }] (sources := [7381])

-- 提词 · 用户可通过服务页上传文本
def paragraph_7608 : Clause :=
  clause 7608 "1)@7608" "4a1e8aeaa85285e6" [
    express .user .permission .provider [.«通过服务页上传文本»],
    express .provider .effect .user [.«识别展示并收音跟读翻页»] { required := [.«使用提词器»] }] (sources := [3899])

-- 依赖 · 平台应合理技术谨慎提供并持续开发改进
def paragraph_7718 : Clause :=
  clause 7718 "2)@7718" "f7c38f16c1766625" [
    express .provider .duty .user [.«合理技术谨慎提供并持续开发改进»],
    express .provider .disclaimer .user [.«文本语音识别及匹配等正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .user .ban .provider [.«完全依赖提词器»]] (sources := [7608])

-- 日程 · 用户可创建查询日程并同步手机日历、设置手机日程推至设备
def paragraph_7925 : Clause :=
  clause 7925 "@7925" "206b72f3621620f3" [
    express .user .permission .provider [.«创建查询日程并同步手机日历», .«设置手机日程推至设备»]] (sources := [3899])

-- 录音 · 用户可使用录音
def paragraph_8038 : Clause :=
  clause 8038 "@8038" "473df5adc06c58cf" [
    express .user .permission .provider [.«使用录音»],
    express .provider .effect .user [.«记录周边录音传存手机»] { required := [.«开录音麦克风»] },
    express .provider .effect .user [.«上传录音云端算法处理回传»]
      { required := [.«开启人声增强»] }] (sources := [3899])

-- 听记 · 用户可用AI听记并查改删记录
def paragraph_8169 : Clause :=
  clause 8169 "@8169" "8584d1c78ec7fc0d" [
    express .user .permission .provider [.«用AI听记并查改删记录»],
    express .provider .effect .user [.«录音转文字存储»] { required := [.«使用AI听记»] }] (sources := [3899])

-- 转写 · 排除法律要求时，平台声明免于承担正确可靠可用保证
def paragraph_8250 : Clause :=
  clause 8250 "@8250" "5e516e6276caeff2" [
    express .provider .disclaimer .user [.«正确可靠可用保证»] { excluded := [.«法律要求»] },
    express .user .duty .provider [.«自行确认听记内容»] { required := [.«使用AI听记»] }] (sources := [8169])

-- 通话 · 开头写录音，后述语音拨号及来电
def paragraph_8354 : Clause :=
  clause 8354 "@8354" "ad5131069472e495" [
    express .user .permission .provider [.«使用录音», .«语音呼叫绑定手机联系人»],
    express .provider .possibility .user [.«同步展示来电信息»]
      { required := [.«绑定手机来电»] }] (sources := [3899])
    (needs := ["通话说明@AQDB"])

-- 消息 · 用户可将绑定手机消息通知同步到眼镜展示
def paragraph_8504 : Clause :=
  clause 8504 "@8504" "0be31b31f9be8da7" [
    express .user .permission .provider [.«将绑定手机消息通知同步到眼镜展示»]] (sources := [3899])

-- 出行 · 用户可使用第三方出行通知
def paragraph_8576 : Clause :=
  clause 8576 "@8576" "1252d434e7f6e3ec" [
    express .user .permission .provider [.«使用第三方出行通知»],
    express .user .duty .provider [.«绑定出行平台账号»] { required := [.«使用第三方出行通知»] },
    express .provider .effect .user [.«同步行程到眼镜», .«仅传指令与结果»] { required := [.«使用第三方出行通知»] },
    express .user .effect .provider [.«直接与第三方建立服务关系»]
      { required := [.«使用第三方出行通知»] }] (sources := [3899])

-- 接驾 · 用户可使用第三方3D汇合引导
def paragraph_8752 : Clause :=
  clause 8752 "@8752" "072dee61bbb95409" [
    express .user .permission .provider [.«使用第三方3D汇合引导»],
    express .provider .effect .user [.«实时车向引导»] { required := [.«等待接驾», .«使用打车汇合引导»] },
    express .provider .possibility .user [.«临时用摄像头叠加AR方位»]
      { required := [.«支持实景», .«使用打车汇合引导»] }] (sources := [3899])

-- 停止 · 重复两段同文合并列效果
def paragraph_8901 : Clause :=
  clause 8901 "@8901" "8d5d017b42c79a5b" [
    express .provider .effect .user [.«持续采传精确位置并接收司机位置»] { required := [.«等待接驾», .«使用打车汇合引导»] },
    express .user .permission .provider [.«随时经应用关闭汇合引导»],
    express .external .effect .user [.«提供打车汇合引导»],
    express .provider .effect .user [.«仅位置交互展示»],
    express .user .effect .provider [.«依第三方平台协议确定双方权义»]] (sources := [8752]) (needs := ["出行平台协议"])

-- 天气 · 用户可语音查当地或指定天气、订阅异常提醒
def paragraph_9251 : Clause :=
  clause 9251 "@9251" "aaa5626d16ad5f97" [
    express .user .permission .provider [.«语音查当地或指定天气», .«订阅异常提醒»],
    express .external .effect .user [.«第三方平台经设备提示»]
      { required := [.«已订阅异常天气提醒», .«出现异常天气»] }] (sources := [3899])

-- 音色 · 用户可录样本克隆助理音色
def paragraph_9397 : Clause :=
  clause 9397 "@9397" "d7c9531f6a3f8c02" [
    express .user .permission .provider [.«录样本克隆助理音色»],
    express .provider .effect .user [.«提取声纹生成专属合成音色用于语音回复»]
      { required := [.«使用音色克隆»] }] (sources := [3899])

-- 留存 · 使用音色克隆时，平台对应的效果为境内服务器存样本及声纹
def paragraph_9483 : Clause :=
  clause 9483 "@9483" "bbf3363bae89fad3" [
    express .provider .effect .user [.«境内服务器存样本及声纹»] { required := [.«使用音色克隆»] },
    express .user .permission .provider [.«随时经设置删除克隆音色»],
    express .provider .duty .user [.«九十日内清相关声纹»]
      { alternatives := [.«已删除克隆音色», .«已注销账号»],
        excluded := [.«法定强制留存»] }] (sources := [9397])

-- 承诺 · 用户应仅用本人真实声音克隆
def paragraph_9578 : Clause :=
  clause 9578 "@9578" "fa17eb425f547846" [
    express .user .duty .provider [.«仅用本人真实声音克隆»],
    express .user .ban .provider [.«使用他人公众人物或合成伪造声音», .«用于诈骗诽谤冒名等违法违规»],
    express .user .liability .provider [.«权利人主张»] { required := [.«因违反音色承诺所致»] },
    express .provider .ban .user [.«向第三方提供声纹特征», .«用于声纹识别身份验证»]] (sources := [9397])

-- 任务 · 用户可语音应用配置定时情境任务、任务中心随时查改暂停关闭删除
def paragraph_9733 : Clause :=
  clause 9733 "@9733" "296bf30926ae505c" [
    express .user .permission .provider [.«语音应用配置定时情境任务», .«任务中心随时查改暂停关闭删除»],
    express .provider .effect .user [.«主动执行相应操作»] { required := [.«触发条件达成»] },
    express .provider .possibility .user [.«按设置自动判断»] { required := [.«任务执行中»] },
    express .user .permission .provider [.«随时拒绝决定», .«关全部自动任务», .«联系人工介入»]
      { required := [.«纯自动决定», .«重大影响权益»] }] (sources := [3899])

-- 文档 · 用户可口述或文字生成办公文档并预览下载分享
def paragraph_9971 : Clause :=
  clause 9971 "@9971" "823cdca0f1b6f0f5" [
    express .user .permission .provider [.«口述或文字生成办公文档并预览下载分享»],
    express .provider .possibility .user [.«引用公开或获授权素材»],
    express .user .duty .external [.«另获权利人授权»] { required := [.«商用生成物中第三方权利元素»] },
    express .provider .duty .user [.«依法嵌合成标识或水印»] { required := [.«生成办公文档»] },
    express .user .ban .provider [.«去除篡改标识»] { required := [.«对外分发办公文档»] },
    express .provider .disclaimer .user [.«准确完整及时可用及专业意见保证»]] (sources := [3899])

-- 沉浸 · 启用沉浸且已唤醒时，平台对应的效果为唤醒交互后一段时间持续拾音判断
def paragraph_10240 : Clause :=
  clause 10240 "@10240" "5f0d6618d24b11a7" [
    express .provider .effect .user [.«唤醒交互后一段时间持续拾音判断»] { required := [.«启用沉浸且已唤醒»] },
    express .provider .effect .user [.«上传说话语音»] { required := [.«沉浸拾音», .«识别为向助理说话»] },
    express .provider .ban .user [.«上传说话语音»] { required := [.«沉浸拾音»], excluded := [.«识别为向助理说话»] },
    express .user .permission .provider [.«随时经应用或语音关闭沉浸»]] (sources := [3899])

-- 伴游 · 用户可语音或应用开启城市伴游
def paragraph_10367 : Clause :=
  clause 10367 "@10367" "5ac605fca0a5e345" [
    express .user .permission .provider [.«语音或应用开启城市伴游»],
    express .provider .effect .user [.«前后台持续采精确位置匹配景点围栏并语音讲解问答推荐»] { required := [.«伴游开启»] },
    express .provider .effect .user [.«收图作AI识别»]
      { required := [.«伴游开启», .«拍照提问»] }] (sources := [3899])

-- 退出 · 平台声明免于承担生成内容准确完整及时及旅行安全指引
def paragraph_10555 : Clause :=
  clause 10555 "@10555" "621be0a4634b9944" [
    express .provider .disclaimer .user [.«生成内容准确完整及时及旅行安全指引»],
    express .user .duty .provider [.«以现场公示官方指引为准并注意安全»],
    express .user .permission .provider [.«随时语音双击或应用退出»],
    express .provider .duty .user [.«停为伴游采位置»] { required := [.«伴游关闭»] }] (sources := [10367])

-- 搜索 · 用户可语音文字图片搜索、应用查清历史
def paragraph_10745 : Clause :=
  clause 10745 "@10745" "65d2442c846cbe8e" [
    express .user .permission .provider [.«语音文字图片搜索», .«应用查清历史»],
    express .provider .effect .user [.«检索展示并本地存搜索历史»] { required := [.«使用设备或应用搜索»] },
    express .provider .disclaimer .user [.«结果准确完整合法保证»]] (sources := [3899])

-- 社区 · 用户可社区发布评论点赞分享
def paragraph_10920 : Clause :=
  clause 10920 "@10920" "639063efe13deb24" [
    express .user .permission .provider [.«社区发布评论点赞分享»],
    express .user .liability .provider [.«所发全部内容法律责任»] { required := [.«发布社区内容»] },
    express .user .duty .provider [.«确保合法不侵权无违规信息»] { required := [.«发布社区内容»] }] (sources := [3899])

-- 审核 · 平台有权审核管理社区内容
def paragraph_11072 : Clause :=
  clause 11072 "@11072" "ea1853942f9127dd" [
    express .provider .power .user [.«审核管理社区内容»],
    express .provider .power .user [.«按协议处理»] { required := [.«发现违规内容»] },
    express .otherUser .possibility .user [.«浏览评论或分享»] { required := [.«已发社区内容»] },
    express .user .advice .provider [.«审慎公开本人或他人个人信息»]] (sources := [10920])

-- 健康 · 用户可健康中心或语音开启运动健康、主动录目标基础资料发起运动或监测
def paragraph_11192 : Clause :=
  clause 11192 "@11192" "a4ff226172e7121e" [
    express .user .permission .provider [.«健康中心或语音开启运动健康», .«主动录目标基础资料发起运动或监测»],
    express .provider .effect .user [.«生成个性训练计划提醒打卡并总结图示»]
      { required := [.«已开运动健康», .«用户提供资料发起相应功能»] },
    express .provider .effect .user [.«采基础目标轨迹颈椎体征训练打卡等用于计划追踪统计报告展示»]
      { required := [.«运动健康开启», .«在授权范围内»] }] (sources := [3899])

-- 健康控制 · 平台声明免于承担生成内容准确完整及医疗健身意见保证
def paragraph_11489 : Clause :=
  clause 11489 "@11489" "acc8ab07d91472ea" [
    express .provider .disclaimer .user [.«生成内容准确完整及医疗健身意见保证»],
    express .user .advice .provider [.«咨询并依专业医师意见»] { required := [.«健康存疑»] },
    express .user .permission .provider [.«随时暂停或关闭运动健康», .«撤回位置健康授权并删记录»],
    express .provider .duty .user [.«停为运动健康采相关信息»] { required := [.«运动健康关闭»] }] (sources := [11192])

-- 算法 · 用户应了解所用生成式AI和算法情况
def paragraph_11707 : Clause :=
  clause 11707 "4.2.1" "284183e49565ecbc" [
    express .user .duty .provider [.«了解所用生成式AI和算法情况»]] (needs := ["服务算法及模型备案公示说明@AQDM"])

-- 语音 · 平台应依法在涉及页面提示
def paragraph_11844 : Clause :=
  clause 11844 "4.2.2" "1137ab4a2b526e72" [
    express .provider .duty .user [.«依法在涉及页面提示»],
    express .provider .possibility .user [.«交互语音不逐次特别标识»],
    express .user .duty .provider [.«确认使用者尤其未成年人知悉说明理解合成性质»]]

-- 归属 · 使用人工智能类服务且遵约守法时，用户对应的效果为输入输出权益归用户或合法权利人
def paragraph_12021 : Clause :=
  clause 12021 "4.2.3" "26592752dd66fb2d" [
    express .user .effect .provider [.«输入输出权益归用户或合法权利人»] { required := [.«使用人工智能类服务», .«遵约守法»] },
    express .user .liability .provider [.«输入输出内容合法合规责任»] { required := [.«使用人工智能类服务»] }]

-- 书面 · 下列三项共用平台与相关权利人书面同意前提
def paragraph_12135 : Clause :=
  clause 12135 "4.2.3@12135" "1f5b8bb83fbf125a" [] (reason := "下列三项共用平台与相关权利人书面同意前提")

-- 商用 · 排除平台及权利人书面同意时，用户不得商用AI生成内容
def paragraph_12158 : Clause :=
  clause 12158 "1)@12158" "54c3bbfec44cc032" [
    express .user .ban .provider [.«商用AI生成内容»] { excluded := [.«平台及权利人书面同意»] }] (sources := [12135])

-- 竞争 · 排除平台及权利人书面同意时，用户不得利用平台及其AI产品开发竞品服务
def paragraph_12182 : Clause :=
  clause 12182 "2)@12182" "f8442ed0da812aeb" [
    express .user .ban .provider [.«利用平台及其AI产品开发竞品服务»]
      { excluded := [.«平台及权利人书面同意»] }] (sources := [12135])

-- 训练 · 排除平台及权利人书面同意时，用户不得用生成内容训练优化模型
def paragraph_12214 : Clause :=
  clause 12214 "3)@12214" "720658e41d8e2ca6" [
    express .user .ban .provider [.«用生成内容训练优化模型»]
      { excluded := [.«平台及权利人书面同意»] }] (sources := [12135])

-- 训练 · 充分保障个人权益且提供改进AI服务时，平台可处理输入含反馈优化训练模型
def paragraph_12241 : Clause :=
  clause 12241 "3)@12241" "8fcf82a122138685" [
    express .provider .permission .user [.«处理输入含反馈优化训练模型»]
      { required := [.«充分保障个人权益», .«提供改进AI服务»] },
    express .provider .permission .user [.«存用输出及使用记录»] { required := [.«实现AI服务目的»] }]

-- 重复 · 用户对应的效果为不享有其他用户输入所生内容权益即使相同相似
def paragraph_12368 : Clause :=
  clause 12368 "3)@12368" "c03336f71ccb300a" [
    express .user .effect .provider [.«不享有其他用户输入所生内容权益即使相同相似»]]

-- 内容 · 使用生成式模型服务时，用户不得违法违规侵权或涉不良政治暴力色情
def paragraph_12479 : Clause :=
  clause 12479 "3)@12479" "5365afb562f073ec" [
    express .user .ban .provider [.«违法违规侵权或涉不良政治暴力色情»]
      { required := [.«使用生成式模型服务»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .user .ban .provider [.«用模型从事非法目的», .«包含可致不良后果虚假信息»] { required := [.«使用生成式模型服务»] },
    express .user .liability .provider [.«依法承担纠纷责任»] { required := [.«不当使用导致纠纷»] }]

-- 局限 · 自动及人工过滤仍有错误风险
def paragraph_12672 : Clause :=
  clause 12672 "4.2.4" "4a5686235d288258" [
    express .provider .disclaimer .user [.«合规准确完整保证及专业意见立场承诺»],
    express .user .duty .provider [.«甄别自主判断依法使用通用问答»],
    express .user .liability .provider [.«通用问答使用风险责任»],
    express .provider .disclaimer .user [.«因AI或算法服务致用户或第三方损害责任»] { excluded := [.«法律另有明确规定»] }]

-- 境外 · 大陆以外使用时，用户可能无法正常用
def paragraph_12968 : Clause :=
  clause 12968 "4.2.5" "ccafd4709a4923b0" [
    express .user .possibility .provider [.«无法正常用»] { required := [.«大陆以外使用»] },
    express .user .duty .provider [.«依法与销售商协商»] { required := [.«大陆以外使用», .«其他渠道获得», .«无法正常使用»] },
    express .provider .disclaimer .user [.«因境外使用受限的责任»]
      { required := [.«大陆以外使用», .«其他渠道获得», .«无法正常使用»] }]

-- 个性 · 平台可能据依法收集设备信息记录算法推荐内容或商业广告
def paragraph_13122 : Clause :=
  clause 13122 "@13122" "92ad77667086a833" [
    express .provider .possibility .user [.«据依法收集设备信息记录算法推荐内容或商业广告»]]

-- 关闭 · 用户可拒绝个性化推荐、经设置关内容推荐或广告推荐或两者
def paragraph_13187 : Clause :=
  clause 13187 "@13187" "5a4add000c624861" [
    express .user .permission .provider [.«拒绝个性化推荐», .«经设置关内容推荐或广告推荐或两者»],
    express .provider .possibility .user [.«继续展示与个人特征无直接关联的通用内容广告»] { required := [.«已关个性化推荐»] }]

-- 隐私 · 数据处理参见隐私政策对应项
def paragraph_13287 : Clause :=
  clause 13287 "@13287" "443865006c631476" [] (needs := ["隐私政策@AQDP"]) (reason := "数据处理参见隐私政策对应项")

-- 成本 · 用户应自购设备手机等承担装置和接入上网通信费用
def paragraph_13340 : Clause :=
  clause 13340 "5.1" "db24d3489df4f97c" [
    express .user .duty .provider [.«自购设备手机等承担装置和接入上网通信费用»],
    express .user .effect .provider [.«消耗设备流量资源»] { required := [.«使用本产品»] }]

-- 非商 · 排除平台另行书面授权时，用户不得商用产品服务
def paragraph_13480 : Clause :=
  clause 13480 "5.2" "e3273caeac1fd46d" [
    express .user .ban .provider [.«商用产品服务»] { excluded := [.«平台另行书面授权»] },
    express .user .ban .provider [.«复制拷贝出售转售或用服务及使用取得作广告商业目的»]]

-- 信息 · 服务或社区时，用户不得敏感违法信息
def paragraph_13569 : Clause :=
  clause 13569 "5.3" "24e250671eccf416" [
    express .user .ban .provider [.«敏感违法信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])]

-- 原则 · 服务或社区时，用户不得反对宪法基本原则信息
def paragraph_13645 : Clause :=
  clause 13645 "5.3.1" "9956121c9aff73de" [
    express .user .ban .provider [.«反对宪法基本原则信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 国家 · 服务或社区时，用户不得危害国家安全泄密颠覆破坏统一信息
def paragraph_13665 : Clause :=
  clause 13665 "5.3.2" "72237970f2540b37" [
    express .user .ban .provider [.«危害国家安全泄密颠覆破坏统一信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 荣誉 · 服务或社区时，用户不得损害国家荣誉利益信息
def paragraph_13700 : Clause :=
  clause 13700 "5.3.3" "61f0eb9dde9b3c35" [
    express .user .ban .provider [.«损害国家荣誉利益信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 民族 · 服务或社区时，用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_13717 : Clause :=
  clause 13717 "5.3.4" "c811c42c094d6eed" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 宗教 · 服务或社区时，用户不得破坏宗教政策宣扬邪教封建迷信信息
def paragraph_13743 : Clause :=
  clause 13743 "5.3.5" "b9f02fc02a4f6e3a" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教封建迷信信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 秩序 · 服务或社区时，用户不得造谣扰乱秩序破坏稳定信息
def paragraph_13769 : Clause :=
  clause 13769 "5.3.6" "57eaed0f119ff131" [
    express .user .ban .provider [.«造谣扰乱秩序破坏稳定信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 不良 · 服务或社区时，用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪信息
def paragraph_13795 : Clause :=
  clause 13795 "5.3.7" "51c4ef2381b51c6d" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 侮辱 · 服务或社区时，用户不得侮辱诽谤侵害他人权益信息
def paragraph_13828 : Clause :=
  clause 13828 "5.3.8" "3935725248e9d657" [
    express .user .ban .provider [.«侮辱诽谤侵害他人权益信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 反感 · 服务或社区时，用户不得虚假欺诈有害胁迫侵犯隐私骚扰侵害中伤粗俗猥亵等道德反感信息
def paragraph_13853 : Clause :=
  clause 13853 "5.3.9" "e9bb99de36cb9a29" [
    express .user .ban .provider [.«虚假欺诈有害胁迫侵犯隐私骚扰侵害中伤粗俗猥亵等道德反感信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 侵权 · 服务或社区时，用户不得侵犯名誉肖像知识产权商业秘密等信息
def paragraph_13909 : Clause :=
  clause 13909 "5.3.10" "ce35dd398e664991" [
    express .user .ban .provider [.«侵犯名誉肖像知识产权商业秘密等信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 营销 · 服务或社区时，用户不得骚扰广告过度营销垃圾性或性暗示信息
def paragraph_13948 : Clause :=
  clause 13948 "5.3.11" "080dc2689f5c3c89" [
    express .user .ban .provider [.«骚扰广告过度营销垃圾性或性暗示信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 其他 · 服务或社区时，用户不得其他违法违规违反政策公序良俗公德或干扰运营并侵权信息
def paragraph_13988 : Clause :=
  clause 13988 "5.3.12" "6b36b90a248bfd9f" [
    express .user .ban .provider [.«其他违法违规违反政策公序良俗公德或干扰运营并侵权信息»]
      { required := [.«服务或社区»] } (ways := [.upload, .transmit, .publish, .distribute])] (sources := [13569])

-- 行为 · 不得实施以下行为
def paragraph_14051 : Clause :=
  clause 14051 "5.4" "647ecd5c6a0b4ae7" [] (reason := "不得实施以下行为")

-- 版权 · 用户不得删设备客户端应用版权信息
def paragraph_14072 : Clause :=
  clause 14072 "5.4.1" "498228ad868d2b68" [
    express .user .ban .provider [.«删设备客户端应用版权信息»]] (sources := [14051])

-- 逆向 · 用户不得反向工程反汇编反编译等探源
def paragraph_14119 : Clause :=
  clause 14119 "5.4.2" "35c9291c70e12067" [
    express .user .ban .provider [.«反向工程反汇编反编译等探源»]] (sources := [14051])

-- 权利 · 用户不得出租出借复制修改链接转载汇编发表出版镜像等平台权利内容
def paragraph_14181 : Clause :=
  clause 14181 "5.4.3" "29be7c20934e6428" [
    express .user .ban .provider [.«出租出借复制修改链接转载汇编发表出版镜像等平台权利内容»]] (sources := [14051])

-- 数据 · 用户不得复制修改增删挂接或衍生内存交互系统数据含插件外挂未授权接入
def paragraph_14241 : Clause :=
  clause 14241 "5.4.4" "ca5d2f3738e24b23" [
    express .user .ban .provider [.«复制修改增删挂接或衍生内存交互系统数据含插件外挂未授权接入»]] (sources := [14051])

-- 指令 · 用户不得篡改伪造指令数据改变功能效果、运营或公开传播相关软件方法
def paragraph_14384 : Clause :=
  clause 14384 "5.4.5" "2c726ac56e96090e" [
    express .user .ban .provider [.«篡改伪造指令数据改变功能效果», .«运营或公开传播相关软件方法»]] (sources := [14051])

-- 工具 · 用户不得以非官方非授权软件插件外挂系统登录使用、制作发布传播此等工具
def paragraph_14468 : Clause :=
  clause 14468 "5.4.6" "16772f03b0178cde" [
    express .user .ban .provider [.«以非官方非授权软件插件外挂系统登录使用», .«制作发布传播此等工具»]] (sources := [14051])

-- 干扰 · 用户不得干扰设备服务页组件模块数据
def paragraph_14537 : Clause :=
  clause 14537 "5.4.7" "48826ba3e6f26050" [
    express .user .ban .provider [.«干扰设备服务页组件模块数据»] (ways := [.direct, .authorize])] (sources := [14051])

-- 兜底 · 排除平台明示授权时，用户不得其他行为
def paragraph_14586 : Clause :=
  clause 14586 "5.4.8" "a5d701ea93164319" [
    express .user .ban .provider [.«其他行为»] { excluded := [.«平台明示授权»] }] (sources := [14051])

-- 许可 · 用户应合法用设备方可获服务页许可和服务
def paragraph_14608 : Clause :=
  clause 14608 "5.5" "1777694606b08186" [
    express .user .duty .provider [.«合法用设备方可获服务页许可和服务»],
    express .user .liability .provider [.«自负转让风险后果»] { alternatives := [.«转设备所有权», .«转设备使用权»] }]

-- 利益 · 用户不得侵害平台关联方权益或作可能致损不利行为
def paragraph_14696 : Clause :=
  clause 14696 "5.6" "517676a96d39b980" [
    express .user .ban .provider [.«侵害平台关联方权益或作可能致损不利行为»],
    express .user .liability .group [.«全额赔付支出损失含合理律师费»] { required := [.«使用服务致平台关联方或第三方担责或受损»] }]

-- 风险 · 用户承担的责任为账号全部行为含发布启用及后果
def paragraph_14854 : Clause :=
  clause 14854 "5.7" "74f3ee984683d676" [
    express .user .liability .provider [.«账号全部行为含发布启用及后果»],
    express .user .duty .provider [.«审慎判断第三方技能服务»],
    express .user .liability .provider [.«使用及依赖第三方风险»] { required := [.«使用第三方技能服务»] },
    express .provider .disclaimer .user [.«相关损害责任»]
      { required := [.«因第三方技能服务风险受损»],
        excluded := [.«平台存在过错», .«法律法规明确规定»] }]

-- 合成 · 以下就深度合成和生成技术特别强调
def paragraph_15058 : Clause :=
  clause 15058 "5.8" "9bea07ee73c75c33" [] (reason := "以下就深度合成和生成技术特别强调")

-- 制作 · 制作信息所适用规则
def paragraph_15110 : Clause :=
  clause 15110 "5.8.1" "41d4c9c94fddd177" [] (sources := [15058]) (reason := "制作信息所适用规则")

-- 范围 · 涵盖头像名称输入回复生成等上传复制生成存储发布传播的全部内容
def paragraph_15143 : Clause :=
  clause 15143 "1)@15143" "2b1e9522f29fb621" [] (sources := [15110]) (reason := "涵盖头像名称输入回复生成等上传复制生成存储发布传播的全部内容")

-- 行为 · 用户应遵守法律政策秩序道德
def paragraph_15239 : Clause :=
  clause 15239 "2)@15239" "57ba4ac7821ef9a8" [
    express .user .duty .provider [.«遵守法律政策秩序道德»],
    express .user .ban .provider [.«反动色情暴力冒犯侮辱等信息»] (ways := [.input, .make])] (sources := [15110])

-- 权源 · 用户应保证自有或获授权且依指令处理生成不侵权
def paragraph_15307 : Clause :=
  clause 15307 "3)@15307" "c5e5ffe3deb0331c" [
    express .user .duty .provider [.«保证自有或获授权且依指令处理生成不侵权»],
    express .user .duty .provider [.«积极应诉举证解困»] { required := [.«侵权致平台或合作方被投诉举报索赔诉讼»] },
    express .user .liability .group [.«全赔名誉声誉财产直接间接损失»]
      { required := [.«因侵权致平台或合作方受损»] }] (sources := [15110])

-- 真假 · 用户不得编造传播虚假信息
def paragraph_15574 : Clause :=
  clause 15574 "4)@15574" "8a82cc20d82df4f4" [
    express .user .ban .provider [.«编造传播虚假信息»],
    express .user .duty .provider [.«依法显著标识»] { required := [.«发布传播制作的非真实信息»] },
    express .provider .duty .authority [.«依法留记录并报告网信及有关部门»]
      { required := [.«非法编造传播虚假信息»] }] (sources := [15110])

-- 上传 · 用户承担的责任为上传内容责任
def paragraph_15709 : Clause :=
  clause 15709 "5.8.2" "23933bbd3ad9f349" [
    express .user .liability .provider [.«上传内容责任»],
    express .provider .disclaimer .user [.«公开展示使用用户创建上传内容责任»] { required := [.«法律允许»] },
    express .provider .power .user [.«删除内容»]
      { alternatives := [.«平台认定违法或违反协议政策», .«有权监管机构认定违法或违反协议政策»] }] (sources := [15058])

-- 开发 · 利用技术开发应用或利用技术对外服务时，用户应事先获平台书面授权、遵守网络数据个人信息及深度合成等法规
def paragraph_15845 : Clause :=
  clause 15845 "5.8.3" "37f624595997f958" [
    express .user .duty .provider [.«事先获平台书面授权», .«遵守网络数据个人信息及深度合成等法规»]
      { alternatives := [.«利用技术开发应用», .«利用技术对外服务»] },
    express .provider .disclaimer .user [.«相关法律责任风险»]
      { alternatives := [.«利用技术开发应用», .«利用技术对外服务»] }] (sources := [15058])

-- 举报 · 发现违法违规或收到违法违规举报时，平台有权不通知即删屏、收回账号权限、限制暂停终止部分或全部服务、求偿追责
def paragraph_16031 : Clause :=
  clause 16031 "5.9" "d63da41b4996df7d" [
    express .provider .power .user [.«不通知即删屏», .«收回账号权限», .«限制暂停终止部分或全部服务», .«求偿追责»]
      { alternatives := [.«发现违法违规», .«收到违法违规举报»] },
    express .provider .duty .user [.«严厉处理»] { required := [.«危害国家公共安全或国防利益»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«违规致其他用户平台合作方受损»] },
    express .user .possibility .provider [.«刑事责任»] { required := [.«违规致其他用户平台合作方受损», .«情节严重»] }]

-- 备份 · 用户应备份数据
def paragraph_16224 : Clause :=
  clause 16224 "5.10" "da58c2cf919a9813" [
    express .user .duty .provider [.«备份数据»],
    express .provider .noDuty .user [.«提供备份»],
    express .provider .disclaimer .user [.«备份责任»] { excluded := [.«法律明确规定»] }]

-- 信息 · 使用服务时，用户对应的效果为同意接受各类信息服务
def paragraph_16292 : Clause :=
  clause 16292 "5.11" "49be9457d7570371" [
    express .user .effect .provider [.«同意接受各类信息服务»] { required := [.«使用服务»] }]

-- 第三方 · 预置链接与关联方亦可能在内
def paragraph_16342 : Clause :=
  clause 16342 "6.1" "95f7492de12d1acd" [
    express .provider .effect .user [.«仅提供开通订购调用使用入口»]]

-- 入口 · 预置与自行开通订购调用使用都适用下列条件
def paragraph_16477 : Clause :=
  clause 16477 "6.2" "9d1e46149a0a139d" [] (reason := "预置与自行开通订购调用使用都适用下列条件")

-- 交易 · 平台对应的效果为仅供语音交互技术且签约不使平台参交易
def paragraph_16527 : Clause :=
  clause 16527 "6.2.1" "78a9e6ea465a9801" [
    express .provider .effect .user [.«仅供语音交互技术且签约不使平台参交易»],
    express .provider .disclaimer .user [.«双方行为及服务合法准确有效安全的明示默示保证»]] (sources := [16477])

-- 离页 · 平台对应的效果为不监督控制亦不因预置链接表示推荐采纳赞助关联
def paragraph_16661 : Clause :=
  clause 16661 "6.2.2" "07532370af226a0e" [
    express .provider .effect .user [.«不监督控制亦不因预置链接表示推荐采纳赞助关联»],
    express .provider .disclaimer .user [.«第三方技能担保及审查变动质量内容政策等责任»] { excluded := [.«法律明确规定»] },
    express .parties .effect .provider [.«协议政策不再适用»] { required := [.«离开服务页或客户端»] },
    express .user .duty .provider [.«细阅第三方条款及隐私处理», .«交易前适当背景调查»] { required := [.«使用第三方技能服务»] },
    express .user .permission .provider [.«选择是否链接信息»],
    express .provider .possibility .user [.«链接随时中断»]
      { required := [.«已链接第三方»] }] (sources := [16477])
    (needs := ["第三方技能服务条款"])

-- 约定 · 使用第三方技能服务时，用户应另行订约遵循业务流程规范
def paragraph_17045 : Clause :=
  clause 17045 "6.2.3" "dfbb878f4f8a1259" [
    express .user .duty .external [.«另行订约遵循业务流程规范»] { required := [.«使用第三方技能服务»] },
    express .user .duty .external [.«支付费用»] { required := [.«使用第三方技能服务», .«需要付费»] },
    express .user .duty .provider [.«审慎判断合法准确有效安全»] { required := [.«使用第三方技能服务»] },
    express .user .liability .provider [.«使用风险后果»]
      { required := [.«使用第三方技能服务»] }] (sources := [16477])

-- 争议 · 与第三方技能服务方争议时，用户应依第三方规范流程协商
def paragraph_17172 : Clause :=
  clause 17172 "6.2.4" "941434a8e6a36553" [
    express .user .duty .external [.«依第三方规范流程协商»] { required := [.«与第三方技能服务方争议»] },
    express .provider .disclaimer .user [.«第三方技能纠纷责任»]
      { required := [.«与第三方技能服务方争议»],
        excluded := [.«平台过错导致纠纷»] }] (sources := [16477])

-- 传递 · 同时用第三方技能服务时，平台可向第三方传互动指令信息、从第三方取注册使用信息
def paragraph_17263 : Clause :=
  clause 17263 "6.3" "11e8955d06a1ace8" [
    express .provider .permission .user [.«向第三方传互动指令信息», .«从第三方取注册使用信息»]
      { required := [.«同时用第三方技能服务»] }]

-- 协助 · 平台可协助解决用户与第三方争议
def paragraph_17368 : Clause :=
  clause 17368 "6.4" "7b6befcfbc3eac0c" [
    express .provider .permission .user [.«协助解决用户与第三方争议»],
    express .provider .effort .user [.«协调»] { required := [.«第三方争议»] },
    express .provider .disclaimer .user [.«协调实际效果保证»]
      { required := [.«第三方争议»],
        excluded := [.«法律明确规定»] }]

-- 开放 · 区分预置或自行开通服务与开发者上架应用
def paragraph_17474 : Clause :=
  clause 17474 "@17474" "c196f3a5cd511b7f" [
    express .external .permission .provider [.«经开放平台上架技能插件应用»],
    express .external .permission .user [.«经启用向用户提供服务»] { required := [.«用户启用第三方应用»] }]

-- 独立 · 用户启用第三方应用时，第三方对应的效果为作为独立处理者依自身政策收处个人信息
def paragraph_17609 : Clause :=
  clause 17609 "6.5.1" "8661767dcff355d5" [
    express .external .effect .user [.«作为独立处理者依自身政策收处个人信息»] { required := [.«用户启用第三方应用»] },
    express .provider .effect .user [.«仅提供必要能力接入通道»] { required := [.«用户启用第三方应用»] },
    express .provider .disclaimer .user [.«第三方开发者数据处理控制责任»]] (sources := [17474])

-- 关闭 · 首次启用第三方应用时，平台应弹窗或页面展示权限及数据范围
def paragraph_17740 : Clause :=
  clause 17740 "6.5.2" "ef8451b8c45164b9" [
    express .provider .duty .user [.«弹窗或页面展示权限及数据范围»] { required := [.«首次启用第三方应用»] },
    express .provider .ban .user [.«启用第三方应用»]
      { required := [.«首次启用第三方应用»],
        excluded := [.«用户明确授权»] },
    express .user .permission .provider [.«随时查看关闭移除已启用应用»],
    express .external .effect .user [.«无法继续获取数据»]
      { required := [.«已关闭第三方应用»] }] (sources := [17474])

-- 争议 · 第三方承担的责任为应用内容功能质量安全合法合规责任
def paragraph_17886 : Clause :=
  clause 17886 "6.5.3" "9b5803138b3a4905" [
    express .external .liability .user [.«应用内容功能质量安全合法合规责任»],
    express .provider .duty .user [.«依开放规则作基本审核»] { required := [.«上架应用»] },
    express .provider .disclaimer .user [.«可用准确安全担保»],
    express .user .duty .external [.«先向开发者主张权利»] { required := [.«第三方应用争议»] },
    express .user .permission .provider [.«经客服请求协助转达»]
      { required := [.«第三方应用争议», .«无法有效行权»] }] (sources := [17474])

-- 开发 · 原条文指穿戴开放平台，未见该处独立链接
def paragraph_18050 : Clause :=
  clause 18050 "6.5.4" "c78912be5988f92c" [
    express .external .duty .provider [.«遵守开发者协议上架规范含最少数据合规及深度标识»] { required := [.«接入开放平台»] },
    express .provider .power .user [.«立即下架或限制应用并通知已启用用户»]
      { required := [.«发现第三方应用违规»] }] (sources := [17474])
    (needs := ["千问AI穿戴开放平台开发者协议", "上架规范"])

-- 收费 · 使用收费服务时，用户应按公布标准方式付费
def paragraph_18193 : Clause :=
  clause 18193 "7.1" "71d82c3715938b84" [
    express .user .duty .provider [.«按公布标准方式付费»] { required := [.«使用收费服务»] }]

-- 免费 · 暂不收费服务时，用户可能需满足公布条件
def paragraph_18279 : Clause :=
  clause 18279 "7.2" "6ea0d436123beb63" [
    express .user .possibility .provider [.«需满足公布条件»] { required := [.«暂不收费服务»] },
    express .provider .power .user [.«据实单方变更内容期限标准»] { required := [.«暂不收费服务»] },
    express .user .effect .provider [.«接受前述变更»] { required := [.«暂不收费服务», .«平台变更»] }]

-- 改价 · 平台可能变更标准方式或转收费
def paragraph_18389 : Clause :=
  clause 18389 "7.3" "55b80b5efb0045f8" [
    express .provider .possibility .user [.«变更标准方式或转收费»],
    express .provider .duty .user [.«预先在对应页面通知或公告»] { alternatives := [.«拟变更收费», .«拟转收费»] },
    express .user .effect .provider [.«不能继续使用收费功能»] { required := [.«拒绝付费»] }]

-- 个人 · 平台应按隐私政策收用存享个人信息
def paragraph_18522 : Clause :=
  clause 18522 "8.1" "762b9af58ca52395" [
    express .provider .duty .user [.«按隐私政策收用存享个人信息»],
    express .user .duty .provider [.«细读隐私政策»]] (needs := ["隐私政策@AQDP"])

-- 内容 · 平台对应的效果为享有自创委托内容所有权知识产权、享受许内容合法使用权
def paragraph_18597 : Clause :=
  clause 18597 "9.1" "54bcc862a49336f8" [
    express .provider .effect .user [.«享有自创委托内容所有权知识产权», .«享受许内容合法使用权»],
    express .user .ban .provider [.«保存备份使用或授权他人用平台权利及受许内容»] { excluded := [.«平台事先书面授权»] }]

-- 运营 · 平台对应的效果为享全部运营数据权利含用户列表关系技能使用
def paragraph_18740 : Clause :=
  clause 18740 "9.2" "440a092cbf4101fd" [
    express .provider .effect .user [.«享全部运营数据权利含用户列表关系技能使用»],
    express .user .ban .provider [.«利用用户列表关系及给其他用户发信息», .«保存备份使用或授权他人用运营数据»]
      { excluded := [.«平台事先书面同意»] }]

-- 抓取 · 排除平台事先书面同意时，任何人不得抓取复制监视产品服务或内容
def paragraph_18862 : Clause :=
  clause 18862 "9.3" "316306c5a096fb04" [
    express .anyone .ban .provider [.«抓取复制监视产品服务或内容»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«依法追责»] { required := [.«未经事先书面同意抓取复制监视»] }]

-- 处理 · 用户违规时，平台有权依严重程度选一种或多种措施
def paragraph_18976 : Clause :=
  clause 18976 "10.1" "8dacf76ad87fcc59" [
    express .provider .power .user [.«依严重程度选一种或多种措施»] { required := [.«用户违规»] },
    express .provider .effect .user [.«一并追究法律责任»] { required := [.«用户违规», .«情节严重»] }]

-- 删除 · 用户违规时，平台有权删除违规信息
def paragraph_19038 : Clause :=
  clause 19038 "10.1.1" "271294d5f8436203" [
    express .provider .power .user [.«删除违规信息»] { required := [.«用户违规»] }] (sources := [18976])

-- 限制 · 用户违规时，平台有权限制中止含下线收回资源限账号操作
def paragraph_19052 : Clause :=
  clause 19052 "10.1.2" "b7371f04af5930fb" [
    express .provider .power .user [.«限制中止含下线收回资源限账号操作»]
      { required := [.«用户违规»] }] (sources := [18976])

-- 终止 · 用户违规时，平台有权终止服务及协议
def paragraph_19109 : Clause :=
  clause 19109 "10.1.3" "e5bccdde19549c0e" [
    express .provider .power .user [.«终止服务及协议»] { required := [.«用户违规»] }] (sources := [18976])

-- 追责 · 用户违规时，平台有权追究法律责任
def paragraph_19134 : Clause :=
  clause 19134 "10.1.4" "2d78b5487536c097" [
    express .provider .power .user [.«追究法律责任»] { required := [.«用户违规»] }] (sources := [18976])

-- 其他 · 用户违规时，平台有权其他平台认为适合措施
def paragraph_19151 : Clause :=
  clause 19151 "10.1.5" "a526a3072e0d0ba3" [
    express .provider .power .user [.«其他平台认为适合措施»] { required := [.«用户违规»] }] (sources := [18976])

-- 审查 · 平台有权以普通非专业知识标准审查违约
def paragraph_19172 : Clause :=
  clause 19172 "10.2" "ad4a533edf58d785" [
    express .provider .power .user [.«以普通非专业知识标准审查违约»],
    express .user .effect .provider [.«认可审查结果与证据含关联方电子证据»],
    express .user .ban .provider [.«撤销认可»] { excluded := [.«双方另有明确约定»] },
    express .provider .power .user [.«按认定适用协议规则处理或中止终止»] { required := [.«已认定违约»] },
    express .provider .noDuty .user [.«另征同意»] { required := [.«按认定处理»] },
    express .user .effect .provider [.«不免应负法律责任»] { required := [.«按规则处理后»] }]

-- 赔偿 · 违法或违反协议规则，致平台损失或致平台被索赔或致平台受行政处罚时，用户承担的责任为全赔平台其他用户第三方实际损失及合理律师费
def paragraph_19367 : Clause :=
  clause 19367 "10.3" "8623182132f0e95c" [
    express .user .liability .group [.«全赔平台其他用户第三方实际损失及合理律师费»]
      { required := [.«违法或违反协议规则»],
        alternatives := [.«致平台损失», .«致平台被索赔», .«致平台受行政处罚»] }]

-- 现状 · 平台对应的效果为按现状瑕疵及当前功能提供
def paragraph_19480 : Clause :=
  clause 19480 "11.1" "32d24f756619173e" [
    express .provider .effect .user [.«按现状瑕疵及当前功能提供»],
    express .provider .disclaimer .user [.«无错持续纠正全部缺陷适用可靠准确满足要求效果等明示默示保证»]
      { excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«依现有技术尽最大努力保安全正常运行»]]

-- 破坏 · 恶意程序或攻击破坏致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_19861 : Clause :=
  clause 19861 "11.1.1" "098a82a0c4777b13" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«恶意程序或攻击破坏致损»],
        excluded := [.«生效司法判决»] }] (sources := [19480])

-- 故障 · 通信故障或停机维护致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_19894 : Clause :=
  clause 19894 "11.1.2" "c93795bf5e033eaf" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«通信故障或停机维护致损»],
        excluded := [.«生效司法判决»] }] (sources := [19480])

-- 操作 · 操作不当致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_19920 : Clause :=
  clause 19920 "11.1.3" "4b70bab88e35857f" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«操作不当致损»],
        excluded := [.«生效司法判决»] }] (sources := [19480])

-- 使用 · 使用或未能使用致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_19934 : Clause :=
  clause 19934 "11.1.4" "2ad7d1e4a8e8498e" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«使用或未能使用致损»],
        excluded := [.«生效司法判决»] }] (sources := [19480])

-- 其他 · 其他非过错且不可控或难合理预见致损，排除生效司法判决时，平台声明免于承担含利润商誉使用数据等损失赔偿
def paragraph_19954 : Clause :=
  clause 19954 "11.1.5" "36ef0ac36b658792" [
    express .provider .disclaimer .user [.«含利润商誉使用数据等损失赔偿»]
      { required := [.«其他非过错且不可控或难合理预见致损»],
        excluded := [.«生效司法判决»] }] (sources := [19480])

-- 参考 · 平台对应的效果为仅参考不表示赞同不构成专业建议
def paragraph_19984 : Clause :=
  clause 19984 "11.2" "8f01c861005a6b0f" [
    express .provider .effect .user [.«仅参考不表示赞同不构成专业建议»],
    express .user .advice .provider [.«咨询专业人士»] { required := [.«有具体问题»] }]

-- 查询 · 平台声明免于承担信息合法真实准确有效保证
def paragraph_20082 : Clause :=
  clause 20082 "11.3" "7435461cb608e028" [
    express .provider .disclaimer .user [.«信息合法真实准确有效保证»],
    express .provider .disclaimer .user [.«查询查看后行为结果责任»] { excluded := [.«法律明确规定»] }]

-- 数据 · 原文此处用司法裁判，区别第11.1条判决
def paragraph_20160 : Clause :=
  clause 20160 "11.4" "e3dcef1cf62111bc" [
    express .provider .disclaimer .user [.«因协议或使用所致数据丢失泄露及各类赔偿责任»]
      { required := [.«因协议或使用致损»],
        excluded := [.«生效司法裁判»] }]

-- 终止 · 以下任一终止情形，分权力与可能性
def paragraph_20292 : Clause :=
  clause 20292 "12.1" "d38478deccdb0e03" [] (reason := "以下任一终止情形，分权力与可能性")

-- 通知 · 提前十五天书面公告或其他合理告知，业务重大调整或平台认为必要的其他事项时，平台有权终止服务及协议
def paragraph_20314 : Clause :=
  clause 20314 "12.1.1" "7604ac54c72cc0cf" [
    express .provider .power .user [.«终止服务及协议»]
      { required := [.«提前十五天书面公告或其他合理告知»],
        alternatives := [.«业务重大调整», .«平台认为必要的其他事项»] }] (sources := [20292])

-- 变动 · 政策法规或主管要求或生产商违约或生产商合作中止终止时，平台可能难预告中止或终止
def paragraph_20398 : Clause :=
  clause 20398 "12.1.2" "ff6290f867db300c" [
    express .provider .possibility .user [.«难预告中止或终止»]
      { alternatives := [.«政策法规或主管要求», .«生产商违约», .«生产商合作中止终止»] },
    express .user .ban .provider [.«因此要求违约责任»] { required := [.«因所列外因中止终止»] }] (sources := [20292])

-- 即时 · 以下任一触发可立即解除及惩罚
def paragraph_20488 : Clause :=
  clause 20488 "12.1.3" "6acc5d0d6be4181f" [] (sources := [20292]) (reason := "以下任一触发可立即解除及惩罚")

-- 承诺 · 违反承诺保证时，平台有权立即终止并按平台规则惩罚
def paragraph_20538 : Clause :=
  clause 20538 "12.1.3(1)" "9e2d9e5a60f29f73" [
    express .provider .power .user [.«立即终止并按平台规则惩罚»]
      { required := [.«违反承诺保证»] }] (sources := [20488])

-- 外部 · 违反淘宝规定被淘宝终止服务或违反支付宝规定被支付宝终止服务时，平台有权立即终止并按平台规则惩罚
def paragraph_20557 : Clause :=
  clause 20557 "12.1.3(2)" "6ba2baa0755a686b" [
    express .provider .power .user [.«立即终止并按平台规则惩罚»]
      { alternatives := [.«违反淘宝规定被淘宝终止服务», .«违反支付宝规定被支付宝终止服务»] }] (sources := [20488])

-- 其他 · 协议其他终止条件成就导致终止时，平台有权立即终止并按平台规则惩罚
def paragraph_20608 : Clause :=
  clause 20608 "12.1.3(3)" "a8b6ff749db6ce48" [
    express .provider .power .user [.«立即终止并按平台规则惩罚»]
      { required := [.«协议其他终止条件成就导致终止»] }] (sources := [20488])

-- 后果 · 协议终止时，用户承担的责任为终止前行为所致责任后果完全独立承担
def paragraph_20639 : Clause :=
  clause 20639 "12.2" "1bcf3b63892ec3ca" [
    express .user .liability .provider [.«终止前行为所致责任后果完全独立承担»] { required := [.«协议终止»] },
    express .provider .noDuty .user [.«继续提供服务»] { required := [.«协议终止»] }]

-- 转让 · 排除平台事先书面同意时，用户不得转让协议权义给第三方
def paragraph_20707 : Clause :=
  clause 20707 "12.3" "27c966007160408e" [
    express .user .ban .provider [.«转让协议权义给第三方»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«向关联方转部分或全部权义»] { required := [.«因市场商业安排等保障体验»] },
    express .provider .duty .user [.«以页面公告等通知»] { required := [.«已转让»] },
    express .user .effect .provider [.«权义不变»] { required := [.«已转让»] }]

-- 送达 · 平台可公告邮件站内信短信信件等通知
def paragraph_20861 : Clause :=
  clause 20861 "13.1" "b5bb3f22fc5bd800" [
    express .provider .permission .user [.«公告邮件站内信短信信件等通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发通知»] }]

-- 反向 · 用户通知平台时，用户应通过服务页公布联系方式送达
def paragraph_20931 : Clause :=
  clause 20931 "13.2" "608969b1131d5382" [
    express .user .duty .provider [.«通过服务页公布联系方式送达»] { required := [.«用户通知平台»] }]

-- 反映 · 用户涉嫌违法违规违约或认为其他问题有必要反映时，用户可按指引反映
def paragraph_20987 : Clause :=
  clause 20987 "@20987" "2259b8a04f93c734" [
    express .user .permission .provider [.«按指引反映»]
      { alternatives := [.«用户涉嫌违法违规违约», .«认为其他问题有必要反映»] },
    express .provider .duty .user [.«及时受理处理并反馈»]
      { required := [.«已反映»],
        alternatives := [.«用户涉嫌违法违规违约», .«认为其他问题有必要反映»] }]
    (needs := ["侵权投诉指引@AQDC"])

-- 违规 · 用户涉嫌违法违规违约时，用户可反映
def paragraph_21049 : Clause :=
  clause 21049 "14.1.1" "48f0bc0f0f19cc7d" [
    express .user .permission .provider [.«反映»]
      { required := [.«用户涉嫌违法违规违约»] }] (sources := [20987])

-- 安全 · 涉嫌危害国家公共安全国防利益时，用户可反映
def paragraph_21096 : Clause :=
  clause 21096 "14.1.1(1)" "a328db32ccab5eea" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌危害国家公共安全国防利益»] }] (sources := [21049])

-- 侵权 · 涉嫌侵犯知识产权人格权财产权时，用户可反映
def paragraph_21118 : Clause :=
  clause 21118 "14.1.1(2)" "4e6ad1df6a3836e2" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌侵犯知识产权人格权财产权»] }] (sources := [21049])

-- 虚假 · 涉嫌制作复制发布传播虚假信息时，用户可反映
def paragraph_21140 : Clause :=
  clause 21140 "14.1.1(3)" "c0ac7fc311eb45a7" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌制作复制发布传播虚假信息»] }] (sources := [21049])

-- 未保 · 涉嫌危害未成年人身心健康时，用户可反映
def paragraph_21161 : Clause :=
  clause 21161 "14.1.1(4)" "94cd0fc4acd63dca" [
    express .user .permission .provider [.«反映»]
      { required := [.«涉嫌危害未成年人身心健康»] }] (sources := [21049])

-- 其他 · 认为其他问题有必要反映时，用户可反映
def paragraph_21177 : Clause :=
  clause 21177 "14.1.2" "89560a6fd535b4fc" [
    express .user .permission .provider [.«反映»]
      { required := [.«认为其他问题有必要反映»] }] (sources := [20987])

-- 分离 · 条款无效或条款不可执行时，双方对应的效果为可分离该项其余仍有效
def paragraph_21217 : Clause :=
  clause 21217 "15.1" "c387a9c0c6266576" [
    express .parties .effect .provider [.«可分离该项其余仍有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 法律 · 双方对应的效果为适用中国大陆法律
def paragraph_21265 : Clause :=
  clause 21265 "15.2" "4e6921385fe05e8e" [
    express .parties .effect .provider [.«适用中国大陆法律»]]

-- 争议 · 签订履行解释争议时，双方尽力友好协商
def paragraph_21289 : Clause :=
  clause 21289 "15.3" "9784b8edb6a9514e" [
    express .parties .effort .provider [.«友好协商»] { required := [.«签订履行解释争议»] },
    express .parties .power .provider [.«向被告住所地法院起诉»] { required := [.«签订履行解释争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-julyservices-cn-851207243f97e9d2"
  operator := "上海智信普惠科技有限公司与关联公司"
  clauses := [
    paragraph_64, paragraph_250, paragraph_384, paragraph_514,
    paragraph_718, paragraph_932, paragraph_1045, paragraph_1198,
    paragraph_1272, paragraph_1363, paragraph_1481, paragraph_1586,
    paragraph_1719, paragraph_1812, paragraph_1943, paragraph_2084,
    paragraph_2286, paragraph_2410, paragraph_2586, paragraph_2718,
    paragraph_2898, paragraph_3131, paragraph_3234, paragraph_3345,
    paragraph_3463, paragraph_3613, paragraph_3709, paragraph_3826,
    paragraph_3899, paragraph_3927, paragraph_3996, paragraph_4181,
    paragraph_4311, paragraph_4379, paragraph_4460, paragraph_4512,
    paragraph_4603, paragraph_4894, paragraph_5069, paragraph_5250,
    paragraph_5557, paragraph_5664, paragraph_5855, paragraph_5950,
    paragraph_6175, paragraph_6282, paragraph_6406, paragraph_6471,
    paragraph_6594, paragraph_6685, paragraph_6786, paragraph_6840,
    paragraph_6929, paragraph_7038, paragraph_7142, paragraph_7381,
    paragraph_7477, paragraph_7608, paragraph_7718, paragraph_7925,
    paragraph_8038, paragraph_8169, paragraph_8250, paragraph_8354,
    paragraph_8504, paragraph_8576, paragraph_8752, paragraph_8901,
    paragraph_9251, paragraph_9397, paragraph_9483, paragraph_9578,
    paragraph_9733, paragraph_9971, paragraph_10240, paragraph_10367,
    paragraph_10555, paragraph_10745, paragraph_10920, paragraph_11072,
    paragraph_11192, paragraph_11489, paragraph_11707, paragraph_11844,
    paragraph_12021, paragraph_12135, paragraph_12158, paragraph_12182,
    paragraph_12214, paragraph_12241, paragraph_12368, paragraph_12479,
    paragraph_12672, paragraph_12968, paragraph_13122, paragraph_13187,
    paragraph_13287, paragraph_13340, paragraph_13480, paragraph_13569,
    paragraph_13645, paragraph_13665, paragraph_13700, paragraph_13717,
    paragraph_13743, paragraph_13769, paragraph_13795, paragraph_13828,
    paragraph_13853, paragraph_13909, paragraph_13948, paragraph_13988,
    paragraph_14051, paragraph_14072, paragraph_14119, paragraph_14181,
    paragraph_14241, paragraph_14384, paragraph_14468, paragraph_14537,
    paragraph_14586, paragraph_14608, paragraph_14696, paragraph_14854,
    paragraph_15058, paragraph_15110, paragraph_15143, paragraph_15239,
    paragraph_15307, paragraph_15574, paragraph_15709, paragraph_15845,
    paragraph_16031, paragraph_16224, paragraph_16292, paragraph_16342,
    paragraph_16477, paragraph_16527, paragraph_16661, paragraph_17045,
    paragraph_17172, paragraph_17263, paragraph_17368, paragraph_17474,
    paragraph_17609, paragraph_17740, paragraph_17886, paragraph_18050,
    paragraph_18193, paragraph_18279, paragraph_18389, paragraph_18522,
    paragraph_18597, paragraph_18740, paragraph_18862, paragraph_18976,
    paragraph_19038, paragraph_19052, paragraph_19109, paragraph_19134,
    paragraph_19151, paragraph_19172, paragraph_19367, paragraph_19480,
    paragraph_19861, paragraph_19894, paragraph_19920, paragraph_19934,
    paragraph_19954, paragraph_19984, paragraph_20082, paragraph_20160,
    paragraph_20292, paragraph_20314, paragraph_20398, paragraph_20488,
    paragraph_20538, paragraph_20557, paragraph_20608, paragraph_20639,
    paragraph_20707, paragraph_20861, paragraph_20931, paragraph_20987,
    paragraph_21049, paragraph_21096, paragraph_21118, paragraph_21140,
    paragraph_21161, paragraph_21177, paragraph_21217, paragraph_21265,
    paragraph_21289]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724
