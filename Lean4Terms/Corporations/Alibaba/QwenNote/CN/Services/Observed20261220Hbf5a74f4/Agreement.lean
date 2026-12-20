import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4

open Lean4Terms.Agreements

-- 欢迎 · 服务引言
def paragraph_43 : Clause :=
  clause 43 "@43" "da2304142cb0f836" [] (reason := "服务引言")

-- 阅读 · 用户应事先阅读遵守并充分理解协议特别是免责争议与法律适用
def paragraph_63 : Clause :=
  clause 63 "@63" "70093aee67aadef3" [
    express .user .duty .provider [.«事先阅读遵守并充分理解协议特别是免责争议与法律适用»],
    express .provider .effect .user [.«以粗体显示免责限责»]]

-- 生效 · 按提示同意并完成注册或以允许方式实际使用时，用户对应的效果为视为已读懂并接受且协议生效
def paragraph_183 : Clause :=
  clause 183 "@183" "46109720c273ad18" [
    express .user .effect .provider [.«视为已读懂并接受且协议生效»]
      { alternatives := [.«按提示同意并完成注册», .«以允许方式实际使用»] },
    express .user .ban .provider [.«以未读或未获问询解答等主张无效或撤销»]
      { alternatives := [.«按提示同意并完成注册», .«以允许方式实际使用»] }]

-- 定位 · 手机端为钉钉听记精简版，配套硬件录音转写辨人纪要及问答
def paragraph_325 : Clause :=
  clause 325 "1" "0a248acf53ffbd97" [] (reason := "手机端为钉钉听记精简版，配套硬件录音转写辨人纪要及问答")

-- 提供 · 服务方含钉钉中国与钉钉科技及提供相关服务的其他关联公司
def paragraph_458 : Clause :=
  clause 458 "2" "aee463630c681a61" [] (reason := "服务方含钉钉中国与钉钉科技及提供相关服务的其他关联公司")

-- 钉钉 · 钉钉同时包括应用官网账号客服分享及技术支持
def paragraph_527 : Clause :=
  clause 527 "3" "8205feb964d4fd38" [] (reason := "钉钉同时包括应用官网账号客服分享及技术支持")

-- 听记 · 听记处理会议通话直播及硬件等音频
def paragraph_633 : Clause :=
  clause 633 "4" "55282e0a1b6bcc09" [] (reason := "听记处理会议通话直播及硬件等音频")

-- 账号 · 双方对应的效果为钉钉账号是手机或认可方式注册登录的网络标识
def paragraph_748 : Clause :=
  clause 748 "5" "e27a1e7d397da696" [
    express .parties .effect .provider [.«钉钉账号是手机或认可方式注册登录的网络标识»],
    express .parties .priority .provider [.«账号注册使用管理和信息处理依钉钉协议政策及相关规则»]
      (takesPriority := ["钉钉服务协议@ADD", "钉钉隐私权政策@ADPZ", "账号相关规则"])]
    (needs := ["钉钉服务协议@ADD", "钉钉隐私权政策@ADPZ", "账号相关规则"])

-- 硬件 · 双方对应的效果为硬件含配套设备配件及QwenNote品牌和钉钉A1及A2系列
def paragraph_858 : Clause :=
  clause 858 "6" "5bfd7ea79ee069f7" [
    express .parties .effect .provider [.«硬件含配套设备配件及QwenNote品牌和钉钉A1及A2系列»],
    express .parties .priority .provider [.«具体型号功能版本场景依官方渠道包装或应用展示»]
      (takesPriority := ["官方渠道包装或应用展示"])]
    (needs := ["官方渠道包装或应用展示"])

-- 精简 · 双方对应的效果为与钉钉同一运营主体且账号核心功能存储权益互通
def paragraph_1131 : Clause :=
  clause 1131 "1@1131" "358789de49ebc155" [
    express .parties .effect .provider [.«与钉钉同一运营主体且账号核心功能存储权益互通»]]

-- 范围 · 以下仅列部分服务功能
def paragraph_1237 : Clause :=
  clause 1237 "2@1237" "39804d3e10e5d4dd" [] (reason := "以下仅列部分服务功能")

-- 管理 · 用户可绑定管理配套硬件
def paragraph_1264 : Clause :=
  clause 1264 "2(1)" "cfa9ef0a099a457c" [
    express .user .permission .provider [.«绑定管理配套硬件»]] (sources := [1237])

-- 转写 · 平台对应的效果为接收所绑硬件录入音频转文字
def paragraph_1291 : Clause :=
  clause 1291 "2(2)" "3d431175f3e80dcd" [
    express .provider .effect .user [.«接收所绑硬件录入音频转文字»]] (sources := [1237])

-- 纪要 · 平台对应的效果为基于转写生成纪要分析
def paragraph_1332 : Clause :=
  clause 1332 "2(3)" "ae06c38d209ffb9c" [
    express .provider .effect .user [.«基于转写生成纪要分析»]] (sources := [1237])

-- 问答 · 平台对应的效果为基于转写提供AI问答
def paragraph_1352 : Clause :=
  clause 1352 "2(4)" "bf7ae627cc3a1395" [
    express .provider .effect .user [.«基于转写提供AI问答»]] (sources := [1237])

-- 存储 · 用户可存编查阅分享删除转写及纪要并加笔记
def paragraph_1373 : Clause :=
  clause 1373 "2(5)" "503cf3d374483d33" [
    express .user .permission .provider [.«存编查阅分享删除转写及纪要并加笔记»]] (sources := [1237])

-- 翻译 · 平台对应的效果为提供实时翻译
def paragraph_1407 : Clause :=
  clause 1407 "2(6)" "d1684fa084309adf" [
    express .provider .effect .user [.«提供实时翻译»]] (sources := [1237])

-- 关联 · 双方对应的效果为属钉钉服务体系共用账号
def paragraph_1418 : Clause :=
  clause 1418 "3@1418" "eb329e2008988bed" [
    express .parties .effect .provider [.«属钉钉服务体系共用账号»],
    express .provider .effect .user [.«自动关联已有钉钉账号»] { required := [.«手机登录且该号已注册钉钉»] },
    express .provider .effect .user [.«初始同步头像昵称并同步音频原文纪要及另授权资料»] { required := [.«为提供一致体验»] }]

-- 互通 · 下列区分头像、其他内容、权益及无痕模式
def paragraph_1590 : Clause :=
  clause 1590 "4@1590" "877cd6131d51bb0c" [] (reason := "下列区分头像、其他内容、权益及无痕模式")

-- 资料 · 首次手机登录且有关联钉钉账号时，平台对应的效果为默认取关联账号头像昵称
def paragraph_1604 : Clause :=
  clause 1604 "4(1)" "c4561e4b5fc9d87d" [
    express .provider .effect .user [.«默认取关联账号头像昵称»] { required := [.«首次手机登录», .«有关联钉钉账号»] },
    express .user .permission .provider [.«在应用修改头像昵称»] { required := [.«登录成功»] },
    express .parties .effect .provider [.«仅本端生效不反向同步»]
      { required := [.«更改本端头像或昵称»] }] (sources := [1590])

-- 绑定 · 双方对应的效果为核心功能须绑定硬件
def paragraph_1733 : Clause :=
  clause 1733 "4(2)" "b2f1f02b97f98d69" [
    express .parties .effect .provider [.«核心功能须绑定硬件»],
    express .user .permission .provider [.«使用转写辨人纪要问答内容管理»]
      { required := [.«已绑定配套硬件»] }] (sources := [1590])

-- 同步 · 对服务数据作修改删除标注等操作时，平台对应的效果为双端同步内容修改删除标注等
def paragraph_1816 : Clause :=
  clause 1816 "4(3)" "279ab9ab000aa3ab" [
    express .provider .effect .user [.«双端同步内容修改删除标注等»] { required := [.«对服务数据作修改删除标注等操作»] },
    express .parties .effect .provider [.«与钉钉听记默认同步且不能单独关闭»]] (sources := [1590])

-- 特征 · 平台对应的效果为同步钉钉听记热词声纹及标注
def paragraph_1925 : Clause :=
  clause 1925 "4(4)" "461da4efa4193bf3" [
    express .provider .effect .user [.«同步钉钉听记热词声纹及标注»],
    express .provider .effect .user [.«向另一端同步»]
      { required := [.«在任一端修改热词声纹或声纹标注»] }] (sources := [1590])

-- 内部 · 双方对应的效果为所述存储同步按同一控制者内部处理不属协议下对外转让提供
def paragraph_2040 : Clause :=
  clause 2040 "4(5)" "d0bddd8bba59c071" [
    express .parties .effect .provider [.«所述存储同步按同一控制者内部处理不属协议下对外转让提供»]] (sources := [1590])

-- 权益 · 双方对应的效果为与钉钉听记个人会员权益互通
def paragraph_2110 : Clause :=
  clause 2110 "4(6)" "2cc14e775b21f11c" [
    express .parties .effect .provider [.«与钉钉听记个人会员权益互通»],
    express .parties .priority .provider [.«具体权益依购买页或权益页实时公示»]
      (takesPriority := ["购买页面", "权益说明页面"])] (sources := [1590])
    (needs := ["购买页面", "权益说明页面"])

-- 无痕 · 本项标题是否限制整个品牌的原始录音删除承诺分读
def paragraph_2187 : Clause :=
  clause 2187 "4(7)" "17415b46ae95259d" [
    express .provider .effect .user [.«不提供原始录音存储回放下载»] { required := [.«主动选择无痕模式»] },
    express .provider .duty .user [.«物理删除原始录音»]
      { required := [.«QwenNote品牌硬件录入», .«转写完成», .«主动选择无痕模式»] } (reading := .modeOnly),
    express .provider .duty .user [.«物理删除原始录音»]
      { required := [.«QwenNote品牌硬件录入», .«转写完成»] } (reading := .brandAlways)] (sources := [1590])

-- 能力 · 平台对应的效果为作为前端使用钉钉听记核心能力并接入基础服务
def paragraph_2253 : Clause :=
  clause 2253 "5@2253" "99ee2c11769e74fb" [
    express .provider .effect .user [.«作为前端使用钉钉听记核心能力并接入基础服务»]]

-- 账号 · 平台对应的效果为由钉钉体系提供注册登录核验安全注销
def paragraph_2468 : Clause :=
  clause 2468 "5(1)" "9ed32ca0c9d62cf6" [
    express .provider .effect .user [.«由钉钉体系提供注册登录核验安全注销»]] (sources := [2253])

-- 客服 · 平台对应的效果为由钉钉提供客服
def paragraph_2516 : Clause :=
  clause 2516 "5(2)" "311e70c3ab78b88a" [
    express .provider .effect .user [.«由钉钉提供客服»]] (sources := [2253])

-- 分享 · 用户可经钉钉支持渠道分享音频原文纪要等
def paragraph_2564 : Clause :=
  clause 2564 "5(3)" "962871f937ffd08f" [
    express .user .permission .provider [.«经钉钉支持渠道分享音频原文纪要等»],
    express .parties .priority .provider [.«方式以应用提供为准»]
      (takesPriority := ["应用实际功能"])] (sources := [2253])
    (needs := ["应用实际功能"])

-- 通知 · 平台可自行或经第三方发送展示商业及非商业消息
def paragraph_2640 : Clause :=
  clause 2640 "6@2640" "6682720d6052d577" [
    express .provider .permission .user [.«自行或经第三方发送展示商业及非商业消息»],
    express .user .permission .provider [.«短信或客服退订商业信息或关闭弹窗», .«在设置管理推送»]]

-- 能力 · 完成注册或以允许方式实际使用时，用户应是具备相应能力自然人
def paragraph_2833 : Clause :=
  clause 2833 "1@2833" "3aaf54979c566cbe" [
    express .user .duty .provider [.«是具备相应能力自然人»] { alternatives := [.«完成注册», .«以允许方式实际使用»] },
    express .user .ban .provider [.«使用服务»] { excluded := [.«具备相应主体资格»] }]

-- 年龄 · 双方对应的效果为主要面向成年用户
def paragraph_2915 : Clause :=
  clause 2915 "2@2915" "7e87bc53be02a943" [
    express .parties .effect .provider [.«主要面向成年用户»],
    express .minor .duty .provider [.«在监护人指导下使用»] { required := [.«未满十八»] },
    express .minor .duty .provider [.«先获监护同意»] { required := [.«不满十四周岁»] }]

-- 注册 · 用户不得账号资料含违法不良信息或冒充误导侵权或擅代注册
def paragraph_3014 : Clause :=
  clause 3014 "3@3014" "25f8b17cafcd001d" [
    express .user .ban .provider [.«账号资料含违法不良信息或冒充误导侵权或擅代注册»],
    express .provider .power .user [.«拒注册或停服收回账号»] { required := [.«违反注册资料规范»] },
    express .user .liability .provider [.«因此产生的损失»] { required := [.«违反注册资料规范»] }]

-- 使用 · 平台对应的效果为账号归平台
def paragraph_3171 : Clause :=
  clause 3171 "4@3171" "6075612c9bda9397" [
    express .provider .effect .user [.«账号归平台»],
    express .user .effect .provider [.«仅初始注册人获使用权»] { required := [.«注册完成»] },
    express .user .ban .provider [.«转让或提供他人使用账号»],
    express .provider .power .user [.«立即无通知收回账号»] { required := [.«转让或提供他人使用账号»] },
    express .user .liability .provider [.«自担收回致数据清空等损失»] { required := [.«违规转供账号后被收回»] }]

-- 保管 · 用户应妥善保管账号和验证码
def paragraph_3301 : Clause :=
  clause 3301 "5@3301" "153534fb7f137261" [
    express .user .duty .provider [.«妥善保管账号和验证码»],
    express .user .ban .provider [.«向他人泄露»],
    express .user .liability .provider [.«账号下行为法律责任»],
    express .user .duty .provider [.«立即通知»] { required := [.«怀疑他人使用本人账号»] },
    express .user .liability .provider [.«数据丢失盗号等后果»] { required := [.«账号或验证码等管理不当致损»] }]

-- 注销 · 用户可注销登录用钉钉账号
def paragraph_3415 : Clause :=
  clause 3415 "6@3415" "6e6cbc62dd52b28d" [
    express .user .permission .provider [.«注销登录用钉钉账号»],
    express .provider .duty .user [.«删除相关信息»]
      { required := [.«注销登录用钉钉账号»],
        excluded := [.«技术删除困难», .«法律法规另有规定»] },
    express .provider .duty .user [.«匿名化或仅存储并作必要安全保护»]
      { required := [.«注销登录用钉钉账号», .«技术删除困难»],
        excluded := [.«法律法规另有规定»] }]

-- 数据 · 双方对应的效果为用户数据含上传录制转写生成存储的音频原文纪要声纹标注热词分享记录等
def paragraph_3535 : Clause :=
  clause 3535 "1@3535" "4167729ba37d17d9" [
    express .parties .effect .provider [.«用户数据含上传录制转写生成存储的音频原文纪要声纹标注热词分享记录等»]]

-- 保证 · 用户应保证数据合法权利及可使用服务处理
def paragraph_3628 : Clause :=
  clause 3628 "2@3628" "750e6ad590c0c61f" [
    express .user .duty .provider [.«保证数据合法权利及可使用服务处理»],
    express .user .duty .otherUser [.«事先取得合法授权或同意并确保合法使用»]
      { required := [.«用硬件录制»],
        alternatives := [.«涉及第三方个人信息», .«涉及商业秘密», .«涉及其他合法权益»] }]

-- 指令 · 平台应仅按用户指示存储处理传输
def paragraph_3748 : Clause :=
  clause 3748 "3@3748" "11051e2a3148be5a" [
    express .provider .duty .user [.«仅按用户指示存储处理传输»],
    express .provider .ban .user [.«主动审查修改披露用户数据»] { excluded := [.«法律法规另有规定», .«协议另有约定»] }]

-- 授权 · 服务期内且为提供本服务时，平台可非独占托管处理存储传输及其他必要使用
def paragraph_3830 : Clause :=
  clause 3830 "4@3830" "8a6a5d8ce6c88a7e" [
    express .provider .permission .user [.«非独占托管处理存储传输及其他必要使用»]
      { required := [.«服务期内», .«为提供本服务»] },
    express .user .ban .provider [.«撤销数据处理许可»] { required := [.«服务期内», .«为提供本服务»] }]

-- 删除 · 用户可随时通过产品内功能删除用户数据
def paragraph_3900 : Clause :=
  clause 3900 "5@3900" "9bf1d4abc367abc7" [
    express .user .permission .provider [.«随时通过产品内功能删除用户数据»],
    express .provider .duty .user [.«依法依政策删除或匿名化用户数据»]
      { required := [.«服务终止»],
        excluded := [.«法律法规另有规定», .«有合理理由需要保留»] }]
    (needs := ["QwenNote隐私政策@AQWNP"])

-- 模型 · 平台对应的效果为由千问及通义听悟模型提供纪要问答识别区分翻译等
def paragraph_4011 : Clause :=
  clause 4011 "1@4011" "f274797f2e7d9ca0" [
    express .provider .effect .user [.«由千问及通义听悟模型提供纪要问答识别区分翻译等»],
    express .provider .possibility .user [.«模型版本及服务主体随技术调整»]]

-- 风险 · 双方可能输出不准不全不当或不符输入
def paragraph_4112 : Clause :=
  clause 4112 "1(1)" "163e5ba872c900fb" [
    express .parties .possibility .provider [.«输出不准不全不当或不符输入»]] (sources := [4011])

-- 参考 · 双方对应的效果为输出仅供参考不代表平台观点及专业建议
def paragraph_4160 : Clause :=
  clause 4160 "1(2)" "1f4d12d64704616e" [
    express .parties .effect .provider [.«输出仅供参考不代表平台观点及专业建议»]] (sources := [4011])

-- 核实 · 重要信息时，用户应核实原始录音或寻求专业意见
def paragraph_4213 : Clause :=
  clause 4213 "1(3)" "af42e0b45fec5998" [
    express .user .duty .provider [.«核实原始录音或寻求专业意见»] { required := [.«重要信息»] }] (sources := [4011])

-- 保证 · 平台声明免于承担输出准确真实可靠的明示默示保证
def paragraph_4242 : Clause :=
  clause 4242 "2@4242" "be198312671ff1da" [
    express .provider .disclaimer .user [.«输出准确真实可靠的明示默示保证»],
    express .user .duty .provider [.«自行判断»],
    express .user .liability .provider [.«使用风险»]]

-- 违规 · 输出违法或违反公序良俗时，用户可反馈违规输出
def paragraph_4295 : Clause :=
  clause 4295 "3@4295" "baddda8d8740ef98" [
    express .user .permission .provider [.«反馈违规输出»] { required := [.«输出违法或违反公序良俗»] },
    express .provider .duty .user [.«及时处理»] { required := [.«收到违规输出反馈»] }]

-- 反馈 · 平台应点赞点踩或问题反馈仅用于定位问题改进质量
def paragraph_4336 : Clause :=
  clause 4336 "4@4336" "2fdbcd86ff3577aa" [
    express .provider .duty .user [.«点赞点踩或问题反馈仅用于定位问题改进质量»],
    express .provider .ban .user [.«使用内容数据训练或优化AI模型»]] (needs := ["QwenNote隐私政策@AQWNP"])

-- 费用 · 双方对应的效果为含免费功能和付费会员功能
def paragraph_4436 : Clause :=
  clause 4436 "1@4436" "bf55852dbdf8427d" [
    express .parties .effect .provider [.«含免费功能和付费会员功能»],
    express .parties .priority .provider [.«计费模式价格权益依购买页实时公示»]
      (takesPriority := ["购买页面"])]
    (needs := ["购买页面"])

-- 会员 · 双方对应的效果为付费会员受听记规则约束
def paragraph_4491 : Clause :=
  clause 4491 "2@4491" "13ceb0fa8cd63c9c" [
    express .parties .effect .provider [.«付费会员受听记规则约束»],
    express .user .duty .provider [.«购买前阅读协议及页面说明»]
      { required := [.«购买付费会员»] }]
    (needs := ["钉钉AI听记服务使用规则@AQWNI"])

-- 内容 · 用户应仅为合法正当目的使用
def paragraph_4549 : Clause :=
  clause 4549 "1@4549" "2ad414950d239e94" [
    express .user .duty .provider [.«仅为合法正当目的使用»]]

-- 基本 · 用户不得处理反基本原则内容
def paragraph_4606 : Clause :=
  clause 4606 "1(1)@4606" "1b2a6ce5c30141c4" [
    express .user .ban .provider [.«处理反基本原则内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 国安 · 用户不得处理危害国安泄密颠覆分裂等内容
def paragraph_4624 : Clause :=
  clause 4624 "1(2)@4624" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«处理危害国安泄密颠覆分裂等内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 荣誉 · 用户不得处理损害国家荣誉利益内容
def paragraph_4657 : Clause :=
  clause 4657 "1(3)@4657" "521198a1d3e86aae" [
    express .user .ban .provider [.«处理损害国家荣誉利益内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 民族 · 用户不得处理民族仇恨歧视破坏团结内容
def paragraph_4672 : Clause :=
  clause 4672 "1(4)" "89c43779fa84807d" [
    express .user .ban .provider [.«处理民族仇恨歧视破坏团结内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 宗教 · 用户不得处理破坏宗教政策邪教迷信内容
def paragraph_4696 : Clause :=
  clause 4696 "1(5)" "39bedea9f18dda29" [
    express .user .ban .provider [.«处理破坏宗教政策邪教迷信内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 谣言 · 用户不得处理谣言扰乱秩序破坏稳定内容
def paragraph_4720 : Clause :=
  clause 4720 "1(6)" "5e3a2540737cb6bf" [
    express .user .ban .provider [.«处理谣言扰乱秩序破坏稳定内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 有害 · 用户不得处理淫秽色情赌博暴力凶杀恐怖教唆犯罪等内容
def paragraph_4744 : Clause :=
  clause 4744 "1(7)" "8eefc53098497b71" [
    express .user .ban .provider [.«处理淫秽色情赌博暴力凶杀恐怖教唆犯罪等内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 侵权 · 用户不得处理侮辱诽谤侵犯人格知识产权商业秘密等内容
def paragraph_4777 : Clause :=
  clause 4777 "1(8)" "d1dd1987a2a0729c" [
    express .user .ban .provider [.«处理侮辱诽谤侵犯人格知识产权商业秘密等内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 虚假 · 用户不得处理虚假诈骗胁迫骚扰粗俗猥亵等内容
def paragraph_4828 : Clause :=
  clause 4828 "1(9)" "6b8da86f59ea9a08" [
    express .user .ban .provider [.«处理虚假诈骗胁迫骚扰粗俗猥亵等内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 许可 · 用户不得处理欠法定许可或违反监管要求内容
def paragraph_4871 : Clause :=
  clause 4871 "1(10)" "806dbaeb8d8c12c7" [
    express .user .ban .provider [.«处理欠法定许可或违反监管要求内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 其他 · 用户不得处理其他违法违反公序良俗内容
def paragraph_4894 : Clause :=
  clause 4894 "1(11)" "19596585d46915b3" [
    express .user .ban .provider [.«处理其他违法违反公序良俗内容»] (ways := [.make, .upload, .copy, .publish, .distribute, .post])] (sources := [4549])

-- 软件 · 以下为软件使用禁令
def paragraph_4916 : Clause :=
  clause 4916 "2@4916" "87356275fa2e31af" [] (reason := "以下为软件使用禁令")

-- 逆向 · 用户不得逆向汇编编译或以其他方式试图发现源代码
def paragraph_4937 : Clause :=
  clause 4937 "2(1)@4937" "9fa034d92f1cc8fc" [
    express .user .ban .provider [.«逆向汇编编译或以其他方式试图发现源代码»]] (sources := [4916])

-- 交易 · 用户不得出租出借转让出售账号或会员权益
def paragraph_4980 : Clause :=
  clause 4980 "2(2)@4980" "6bfd1bcdca287fa8" [
    express .user .ban .provider [.«出租出借转让出售账号或会员权益»]] (sources := [4916])

-- 自动 · 用户不得使用自动化工具访问或干扰服务
def paragraph_5003 : Clause :=
  clause 5003 "2(3)@5003" "0bcd21eb89cec394" [
    express .user .ban .provider [.«使用自动化工具访问或干扰服务»]] (sources := [4916])

-- 程序 · 用户不得上传病毒木马蠕虫等有害程序
def paragraph_5033 : Clause :=
  clause 5033 "2(4)@5033" "6678a7d98978a552" [
    express .user .ban .provider [.«上传病毒木马蠕虫等有害程序»]] (sources := [4916])

-- 访问 · 排除已授权时，用户不得访问系统数据或他人账号
def paragraph_5055 : Clause :=
  clause 5055 "2(5)@5055" "9542d6418ce0f1b5" [
    express .user .ban .provider [.«访问系统数据或他人账号»] { excluded := [.«已授权»] }] (sources := [4916])

-- 其他 · 用户不得其他可能影响干扰正常运行行为
def paragraph_5079 : Clause :=
  clause 5079 "2(6)@5079" "4cbcc6d80f60b507" [
    express .user .ban .provider [.«其他可能影响干扰正常运行行为»]] (sources := [4916])

-- 行为 · 以下为行为规范禁令
def paragraph_5103 : Clause :=
  clause 5103 "3@5103" "71f73cb1f3472e80" [] (reason := "以下为行为规范禁令")

-- 侵权 · 用户不得侵害他人人格知识产权商业秘密等合法权益
def paragraph_5122 : Clause :=
  clause 5122 "3(1)" "fff4290b07573518" [
    express .user .ban .provider [.«侵害他人人格知识产权商业秘密等合法权益»]] (sources := [5103])

-- 违法 · 用户不得利用账号软件服务从事违法犯罪活动
def paragraph_5154 : Clause :=
  clause 5154 "3(2)" "425b39b5b1981938" [
    express .user .ban .provider [.«利用账号软件服务从事违法犯罪活动»]] (sources := [5103])

-- 方法 · 用户不得制作发布运营传播上述行为相关方法工具不论是否商业
def paragraph_5191 : Clause :=
  clause 5191 "3(3)" "c85bbd8b9dfb5af6" [
    express .user .ban .provider [.«制作发布运营传播上述行为相关方法工具不论是否商业»]] (sources := [5103])

-- 明示 · 用户不得违法侵权或干扰正常运营
def paragraph_5245 : Clause :=
  clause 5245 "3(4)" "de52361f416247e2" [
    express .user .ban .provider [.«违法侵权或干扰正常运营»],
    express .user .ban .provider [.«从事未明示授权的行为»] { excluded := [.«平台明示授权»] }] (sources := [5103])

-- 底线 · 用户不得违反七条底线的其他行为
def paragraph_5299 : Clause :=
  clause 5299 "3(5)" "7d3a6a2d1b46a45d" [
    express .user .ban .provider [.«违反七条底线的其他行为»]] (sources := [5103])

-- 违约 · 违反第七条时，平台有权限制禁用功能停服终止封号等
def paragraph_5361 : Clause :=
  clause 5361 "4@5361" "6ec43d290e78c7c6" [
    express .provider .power .user [.«限制禁用功能停服终止封号等»] { required := [.«违反第七条»] },
    express .provider .noDuty .user [.«退还已收费用»] { required := [.«违反第七条»] },
    express .user .duty .group [.«赔偿平台或第三人损失»] { required := [.«违反第七条», .«因此造成损失»] }]

-- 监督 · 平台有权监督并依法依约删除信息中止终止或报告机关等
def paragraph_5457 : Clause :=
  clause 5457 "1@5457" "b2668ae045c63df8" [
    express .provider .power .user [.«监督并依法依约删除信息中止终止或报告机关等»]]

-- 处置 · 违反法律法规或侵犯第三方权益或违反协议或相关规则时，平台有权依法核实转通知删除屏蔽收回限停公示或通报
def paragraph_5533 : Clause :=
  clause 5533 "2@5533" "6c14fa0f95adc2e6" [
    express .provider .power .user [.«依法核实转通知删除屏蔽收回限停公示或通报»]
      { alternatives := [.«违反法律法规», .«侵犯第三方权益», .«违反协议或相关规则»] }]

-- 付费 · 使用付费服务且违规未纠正时，平台有权暂停终止相应服务
def paragraph_5648 : Clause :=
  clause 5648 "3@5648" "b9fd32eff00ab93f" [
    express .provider .power .user [.«暂停终止相应服务»] { required := [.«使用付费服务», .«违规未纠正»] },
    express .provider .disclaimer .user [.«暂停终止违约责任»] { required := [.«使用付费服务», .«违规未纠正»] }]

-- 赔偿 · 发布内容或行为引起投诉索赔处罚等不利后果时，用户承担的责任为承担全部责任
def paragraph_5702 : Clause :=
  clause 5702 "4@5702" "92e3a40a26a94bc6" [
    express .user .liability .provider [.«承担全部责任»] { required := [.«发布内容或行为引起投诉索赔处罚等不利后果»] },
    express .user .duty .provider [.«使平台免责并赔偿损失»] { required := [.«发布内容或行为引起投诉索赔处罚等不利后果»] }]

-- 权属 · 双方对应的效果为软件界面商标标识技术方案等归平台或许可方
def paragraph_5792 : Clause :=
  clause 5792 "1@5792" "06b7786859423f59" [
    express .parties .effect .provider [.«软件界面商标标识技术方案等归平台或许可方»],
    express .user .ban .provider [.«复制修改传播或作其他商业用途»] { excluded := [.«平台书面许可»] }]

-- 投诉 · 认为有侵害本人知识产权内容时，用户可通过所载联系方式或投诉邮箱投诉
def paragraph_5875 : Clause :=
  clause 5875 "2@5875" "c0ec62b76e539c53" [
    express .user .permission .provider [.«通过所载联系方式或投诉邮箱投诉»] { required := [.«认为有侵害本人知识产权内容»] },
    express .user .duty .provider [.«邮件标明相应投诉主题提供链接截图时间权利证明等必要证据»] { required := [.«投诉举报»] },
    express .provider .duty .user [.«依法受理处理»] { required := [.«收到侵权投诉举报»] },
    express .user .permission .provider [.«提交相反权利材料申诉»] { required := [.«发布内容被权利人举报»] },
    express .provider .duty .user [.«依法处理»] { required := [.«取得申诉»] },
    express .user .duty .provider [.«保证材料准确合法»] { required := [.«提供证据»] },
    express .user .duty .group [.«赔偿损失»] { required := [.«材料不准确或不合法导致被投诉方和平台损失»] }]

-- 开源 · 平台可能包含第三方开源软件
def paragraph_6243 : Clause :=
  clause 6243 "3@6243" "18ca1f5f61f89780" [
    express .provider .possibility .user [.«包含第三方开源软件»]] (needs := ["QwenNote开源许可声明"])

-- 服务 · 平台对应的效果为按现状提供
def paragraph_6303 : Clause :=
  clause 6303 "1@6303" "2eab28f29e423e1f" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .disclaimer .user [.«不间断无瑕疵保证»],
    express .provider .effort .user [.«商业合理保障可用性»],
    express .provider .disclaimer .user [.«不能延迟服务数据丢失系统故障等责任»]
      { alternatives := [.«网络设备通信电力等故障所致», .«攻击罢工骚乱火灾灾害战争等所致», .«政府法院命令或第三方不作为等所致»] }]

-- 备份 · 用户应在服务外合理安全备份所生或存储数据
def paragraph_6480 : Clause :=
  clause 6480 "2@6480" "abea8aed5b9be18c" [
    express .user .duty .provider [.«在服务外合理安全备份所生或存储数据»]]

-- 赔偿 · 排除平台故意致损或平台重大过失致损时，双方对应的效果为赔偿总额上限为相关服务实际支付总额
def paragraph_6519 : Clause :=
  clause 6519 "3@6519" "718ded1a9edca633" [
    express .parties .effect .provider [.«赔偿总额上限为相关服务实际支付总额»]
      { excluded := [.«平台故意致损», .«平台重大过失致损»] }]

-- 间接 · 平台声明免于承担含利润利息及营业中止等间接损害不论可预见性
def paragraph_6583 : Clause :=
  clause 6583 "4@6583" "fdf9e4f1cbe2676d" [
    express .provider .disclaimer .user [.«含利润利息及营业中止等间接损害不论可预见性»]]

-- 风险 · 其他用户可能复制转载或另用所分享信息及个人资料
def paragraph_6644 : Clause :=
  clause 6644 "5@6644" "d2bf3c6d800827f6" [
    express .otherUser .possibility .user [.«复制转载或另用所分享信息及个人资料»],
    express .user .liability .provider [.«自担该等风险»],
    express .provider .disclaimer .user [.«信息被复制转载另用的责任»]]

-- 修订 · 七日修饰官网公示还是两条通知路径分读
def paragraph_6759 : Clause :=
  clause 6759 "@6759" "a157cd176d589253" [
    express .provider .power .user [.«不时修订»],
    express .provider .duty .user [.«客户端红点等通知或官网公告»] { required := [.«变更协议或规则»] },
    express .provider .duty .user [.«提前七天公示»] { required := [.«官网公告»] },
    express .provider .duty .user [.«提前七天通知»]
      { alternatives := [.«客户端通知», .«官网公告»] } (reading := .advanceOnBoth),
    express .provider .duty .user [.«提前七天通知»] { required := [.«官网公告»] } (reading := .noticeOnWeb),
    express .parties .effect .provider [.«取代原约生效»] { required := [.«公告完毕»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«变更后继续使用»] }]

-- 退出 · 用户可随时停止使用并依约注销账号
def paragraph_6935 : Clause :=
  clause 6935 "1@6935" "ab026f5f3b351ead" [
    express .user .permission .provider [.«随时停止使用并依约注销账号»],
    express .provider .duty .user [.«依法依政策处理数据»]
      { required := [.«账号注销»] }]
    (needs := ["QwenNote隐私政策@AQWNP"])

-- 变更 · 平台有权变更服务内容
def paragraph_7001 : Clause :=
  clause 7001 "2@7001" "a74ff9783d5beac3" [
    express .provider .power .user [.«变更服务内容»],
    express .provider .possibility .user [.«中止终止免费或收费服务全部或部分»],
    express .provider .duty .user [.«官网或官方渠道等公告通知»] { alternatives := [.«变更服务», .«中止或终止服务»] }]

-- 维护 · 平台可能定期或不定期维护检修
def paragraph_7093 : Clause :=
  clause 7093 "3@7093" "5727ebb224c4fbf7" [
    express .provider .possibility .user [.«定期或不定期维护检修»],
    express .provider .disclaimer .user [.«因维护而中止的责任»]
      { required := [.«维护检修致付费服务在合理时间内中止», .«提前通知»] }]

-- 违约 · 下列事由可立即处理并索赔
def paragraph_7179 : Clause :=
  clause 7179 "4@7179" "caffff9229313e73" [] (reason := "下列事由可立即处理并索赔")

-- 账号 · 违反第三条账号义务时，平台有权立即中止终止并要求赔偿
def paragraph_7220 : Clause :=
  clause 7220 "4(1)@7220" "8ae8b93dbfeb69af" [
    express .provider .power .user [.«立即中止终止并要求赔偿»]
      { required := [.«违反第三条账号义务»] }] (sources := [7179])

-- 付费 · 未按规定支付服务费时，平台有权立即中止终止并要求赔偿
def paragraph_7245 : Clause :=
  clause 7245 "4(2)@7245" "1b6e9c86f883d88a" [
    express .provider .power .user [.«立即中止终止并要求赔偿»]
      { required := [.«未按规定支付服务费»] }] (sources := [7179])

-- 行为 · 违反第七条时，平台有权立即中止终止并要求赔偿
def paragraph_7272 : Clause :=
  clause 7272 "4(3)@7272" "ddc618f6d1ae3fc5" [
    express .provider .power .user [.«立即中止终止并要求赔偿»] { required := [.«违反第七条»] }] (sources := [7179])

-- 补偿 · 引起第三方索赔请求或平台及关联方损失，上传传送分享信息或使用其他功能或违反协议或侵犯他人权利时，用户应足额赔偿平台及关联方含合理律师费
def paragraph_7299 : Clause :=
  clause 7299 "5@7299" "4a8a6139709a085f" [
    express .user .duty .group [.«足额赔偿平台及关联方含合理律师费»]
      { required := [.«引起第三方索赔请求或平台及关联方损失»],
        alternatives := [.«上传传送分享信息», .«使用其他功能», .«违反协议», .«侵犯他人权利»] }]

-- 安全 · 平台尽力以合理物理电子及管理手段防泄露毁损丢失
def paragraph_7438 : Clause :=
  clause 7438 "1@7438" "cf6765b137a2e1b2" [
    express .provider .effort .user [.«以合理物理电子及管理手段防泄露毁损丢失»],
    express .provider .effect .user [.«严管接触信息人员»],
    express .provider .duty .user [.«按现有技术提供合理安全保障»],
    express .provider .disclaimer .user [.«绝对安全保证»],
    express .user .advice .provider [.«妥善保管信息»]]

-- 保管 · 用户应保管账号验证码硬件信息及内容
def paragraph_7639 : Clause :=
  clause 7639 "2@7639" "d80342a476af29d9" [
    express .user .duty .provider [.«保管账号验证码硬件信息及内容»],
    express .user .liability .provider [.«自身原因致数据丢失被盗删除存储失败的责任»]]

-- 隐私 · 双方对应的效果为具体隐私依配套政策
def paragraph_7728 : Clause :=
  clause 7728 "3@7728" "8af057c6e14fd7fc" [
    express .parties .effect .provider [.«具体隐私依配套政策»]] (needs := ["QwenNote隐私政策@AQWNP"])

-- 争议 · 双方对应的效果为适用中国法律排除冲突法并由被告所在地有管辖权法院管辖
def paragraph_7765 : Clause :=
  clause 7765 "1@7765" "0adf2632c7049dae" [
    express .parties .effect .provider [.«适用中国法律排除冲突法并由被告所在地有管辖权法院管辖»]]

-- 可分 · 部分条款无效或部分条款不可执行时，双方对应的效果为其他部分有效
def paragraph_7841 : Clause :=
  clause 7841 "2@7841" "36a48e01ae4deaa7" [
    express .parties .effect .provider [.«其他部分有效»] { alternatives := [.«部分条款无效», .«部分条款不可执行»] }]

-- 放弃 · 已对过失或违约放弃权利时，双方对应的效果为不视为对以后同类行为放弃
def paragraph_7878 : Clause :=
  clause 7878 "3@7878" "b3bbbd43e72a81d0" [
    express .parties .effect .provider [.«不视为对以后同类行为放弃»] { required := [.«已对过失或违约放弃权利»] }]

-- 转让 · 平台有权自主决定经营策略
def paragraph_7943 : Clause :=
  clause 7943 "4@7943" "15115a32e0fc84eb" [
    express .provider .power .user [.«自主决定经营策略»],
    express .provider .power .user [.«向关联公司一并转移全部权利义务»] { required := [.«业务调整»] },
    express .provider .duty .user [.«按约通知»] { required := [.«转让权利义务»] }]

-- 客服 · 用户可通过在线咨询专属人员或热线联系
def paragraph_8022 : Clause :=
  clause 8022 "@8022" "ecbd20fbd56bfb59" [
    express .user .permission .provider [.«通过在线咨询专属人员或热线联系»]]

-- 邮件 · 用户可邮件联系
def paragraph_8070 : Clause :=
  clause 8070 "@8070" "6c55286a963281e7" [
    express .user .permission .provider [.«邮件联系»]]

-- 主体 · 邮件所列主体为钉钉中国
def paragraph_8099 : Clause :=
  clause 8099 "@8099" "72b9e755b8ba7037" [] (reason := "邮件所列主体为钉钉中国")

-- 部门 · 用户运营中心
def paragraph_8114 : Clause :=
  clause 8114 "@8114" "13b282e35b5b2b13" [] (reason := "用户运营中心")

-- 地址 · 电子邮件联系地址
def paragraph_8134 : Clause :=
  clause 8134 "@8134" "6db53bebfd51acb2" [] (reason := "电子邮件联系地址")

-- 地点 · 杭州法务联系地址
def paragraph_8160 : Clause :=
  clause 8160 "@8160" "1cffc475b4437bca" [] (reason := "杭州法务联系地址")

def agreement : Agreement where
  version := "alibaba-qwennote-services-cn-bf5a74f4c42640c2"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司及其他提供相关服务的关联公司"
  clauses := [
    paragraph_43, paragraph_63, paragraph_183, paragraph_325,
    paragraph_458, paragraph_527, paragraph_633, paragraph_748,
    paragraph_858, paragraph_1131, paragraph_1237, paragraph_1264,
    paragraph_1291, paragraph_1332, paragraph_1352, paragraph_1373,
    paragraph_1407, paragraph_1418, paragraph_1590, paragraph_1604,
    paragraph_1733, paragraph_1816, paragraph_1925, paragraph_2040,
    paragraph_2110, paragraph_2187, paragraph_2253, paragraph_2468,
    paragraph_2516, paragraph_2564, paragraph_2640, paragraph_2833,
    paragraph_2915, paragraph_3014, paragraph_3171, paragraph_3301,
    paragraph_3415, paragraph_3535, paragraph_3628, paragraph_3748,
    paragraph_3830, paragraph_3900, paragraph_4011, paragraph_4112,
    paragraph_4160, paragraph_4213, paragraph_4242, paragraph_4295,
    paragraph_4336, paragraph_4436, paragraph_4491, paragraph_4549,
    paragraph_4606, paragraph_4624, paragraph_4657, paragraph_4672,
    paragraph_4696, paragraph_4720, paragraph_4744, paragraph_4777,
    paragraph_4828, paragraph_4871, paragraph_4894, paragraph_4916,
    paragraph_4937, paragraph_4980, paragraph_5003, paragraph_5033,
    paragraph_5055, paragraph_5079, paragraph_5103, paragraph_5122,
    paragraph_5154, paragraph_5191, paragraph_5245, paragraph_5299,
    paragraph_5361, paragraph_5457, paragraph_5533, paragraph_5648,
    paragraph_5702, paragraph_5792, paragraph_5875, paragraph_6243,
    paragraph_6303, paragraph_6480, paragraph_6519, paragraph_6583,
    paragraph_6644, paragraph_6759, paragraph_6935, paragraph_7001,
    paragraph_7093, paragraph_7179, paragraph_7220, paragraph_7245,
    paragraph_7272, paragraph_7299, paragraph_7438, paragraph_7639,
    paragraph_7728, paragraph_7765, paragraph_7841, paragraph_7878,
    paragraph_7943, paragraph_8022, paragraph_8070, paragraph_8099,
    paragraph_8114, paragraph_8134, paragraph_8160]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
