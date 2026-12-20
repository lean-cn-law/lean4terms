import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff

open Lean4Terms.Agreements

-- 阅读 · 用户应事先细读尤其粗体并理解同意
def paragraph_57 : Clause :=
  clause 57 "@57" "68c163d7f8bd55bd" [
    express .user .duty .provider [.«事先细读尤其粗体并理解同意»],
    express .user .permission .provider [.«通过所载方式联系»]]

-- 必要 · 双方对应的效果为与钉钉听记同主体共用账号能力存储和权益、必要信息含手机号及账号信息
def paragraph_253 : Clause :=
  clause 253 "@253" "a75dfa94856b4651" [
    express .parties .effect .provider [.«与钉钉听记同主体共用账号能力存储和权益», .«必要信息含手机号及账号信息»],
    express .user .effect .provider [.«仅同意主要功能收用必要个人信息»] { required := [.«同意本政策»] },
    express .provider .effect .user [.«不代表拓展收集同意»] { required := [.«同意本政策»] },
    express .provider .duty .user [.«另行征求同意»] { required := [.«使用收集个人信息的拓展功能»] }]

-- 目录 · 以下为政策目录
def paragraph_570 : Clause :=
  clause 570 "@570" "89120057848947d5" [] (reason := "以下为政策目录")

-- 范围 · 双方对应的效果为覆盖应用及官网所供服务含绑定录音听记声纹管理会员安全等
def paragraph_682 : Clause :=
  clause 682 "附录1" "59f294e1801d3238" [
    express .parties .effect .provider [.«覆盖应用及官网所供服务含绑定录音听记声纹管理会员安全等»]]

-- 统一 · 手机登录且该号已注册钉钉时，平台对应的效果为自动关联已有钉钉账号
def paragraph_864 : Clause :=
  clause 864 "附录2" "92d96cb4d9af26cb" [
    express .provider .effect .user [.«自动关联已有钉钉账号»] { required := [.«手机登录且该号已注册钉钉»] },
    express .user .duty .provider [.«同时阅读同意钉钉协议及政策»] { required := [.«同意本政策»] },
    express .parties .priority .provider [.«钉钉账号相关处理依钉钉政策»] (takesPriority := ["钉钉隐私权政策@ADPZ"]),
    express .parties .effect .provider [.«本政策主要说明独立应用的个人信息处理»]]
    (needs := ["钉钉隐私权政策@ADPZ", "钉钉服务协议@AQWNE"])

-- 硬件 · 通过设备使用钉钉或千问办公AI对讲通话等时，双方适用顺序为处理依相应服务政策
def paragraph_1052 : Clause :=
  clause 1052 "附录3" "67e5a1f56ac1f51f" [
    express .parties .priority .provider [.«处理依相应服务政策»]
      { required := [.«通过设备使用钉钉或千问办公AI对讲通话等»] }
      (takesPriority := ["相应服务隐私政策"])]
    (needs := ["相应服务隐私政策"])

-- 场景 · 以下分功能说明
def paragraph_1136 : Clause :=
  clause 1136 "@1136" "994b54f0441e39e7" [] (reason := "以下分功能说明")

-- 账号 · 双方对应的效果为属钉钉服务体系共用账号
def paragraph_1172 : Clause :=
  clause 1172 "@1172" "3afc7cdd7afd835e" [
    express .parties .effect .provider [.«属钉钉服务体系共用账号»]]

-- 注册 · 登录使用时，用户应提交手机号与验证码
def paragraph_1207 : Clause :=
  clause 1207 "@1207" "72cc44421ac8462a" [
    express .user .duty .provider [.«提交手机号与验证码»] { required := [.«登录使用»] },
    express .user .effect .provider [.«不能使用»] { required := [.«缺少手机号或验证码»] },
    express .provider .effect .user [.«自动关联已有钉钉账号»] { required := [.«手机登录且该号已注册钉钉»] },
    express .provider .effect .user [.«注册未激活钉钉账号»]
      { required := [.«手机登录并完成验证»],
        excluded := [.«此前已注册钉钉»] },
    express .parties .effect .provider [.«不自动成为钉钉应用用户且不获服务外账号权益»] { required := [.«仅获未激活账号»] }]

-- 资料 · 首次手机登录且有关联钉钉账号时，平台对应的效果为默认取关联账号头像昵称
def paragraph_1415 : Clause :=
  clause 1415 "@1415" "4359469926d9528f" [
    express .provider .effect .user [.«默认取关联账号头像昵称»] { required := [.«首次手机登录», .«有关联钉钉账号»] },
    express .user .permission .provider [.«在应用修改头像昵称»] { required := [.«登录成功»] },
    express .parties .effect .provider [.«仅本端生效不反向同步»] { required := [.«更改本端头像或昵称»] }]

-- 绑定 · 使用核心功能时，用户应绑定至少一台配套硬件
def paragraph_1559 : Clause :=
  clause 1559 "@1559" "a18abddec7042134" [
    express .user .duty .provider [.«绑定至少一台配套硬件»] { required := [.«使用核心功能»] },
    express .user .duty .provider [.«授权摄像头扫码»] { required := [.«绑定硬件»] }]

-- 设备 · 平台对应的效果为取得序列型号固件等标识和蓝牙状态用于绑定激活连接管理
def paragraph_1650 : Clause :=
  clause 1650 "@1650" "13a937dd0452a5fc" [
    express .provider .effect .user [.«取得序列型号固件等标识和蓝牙状态用于绑定激活连接管理»]]

-- 位置 · 平台对应的效果为申请定位权限以区分录制地点
def paragraph_1725 : Clause :=
  clause 1725 "@1725" "b9fadd16410ac2f9" [
    express .provider .effect .user [.«申请定位权限以区分录制地点»]]

-- 录音 · 前句录音文件是否均指原始录音分读，后句限定原始文件用途
def paragraph_1758 : Clause :=
  clause 1758 "@1758" "5a27ae0ed6c141f5" [
    express .provider .effect .user [.«取已绑设备原始录音并仅本地蓝牙或局域网传至应用含元数据»] { required := [.«使用本服务»] },
    express .provider .effect .user [.«按要求用原始录音转写分享纪要问答»]
      { required := [.«按用户要求处理录音»] } (reading := .rawUseBroad),
    express .provider .effect .user [.«按要求用衍生文件分享问答并以录音转写纪要»]
      { required := [.«按用户要求处理录音»] } (reading := .derivedOnly),
    express .provider .duty .user [.«原始录音仅供转写及生成纪要»] { required := [.«使用原始录音»] },
    express .provider .duty .user [.«物理删除原始录音»] { required := [.«转写完成»] },
    express .provider .effect .user [.«不提供原始录音存储回放下载»]]

-- 他人 · 上传的录音纪要文件所有者时，用户应事先取得全部录音当事人同意
def paragraph_1964 : Clause :=
  clause 1964 "@1964" "cb437d7e393c51a6" [
    express .user .duty .otherUser [.«事先取得全部录音当事人同意»] { required := [.«上传的录音纪要文件所有者»] },
    express .user .liability .provider [.«自担相关法律责任»] { required := [.«上传的录音纪要文件所有者»] }]

-- 笔记 · 听记中时，用户可硬件按键标记时间点并在笔记加照片
def paragraph_2014 : Clause :=
  clause 2014 "@2014" "a3540bb560e05111" [
    express .user .permission .provider [.«硬件按键标记时间点并在笔记加照片»] { required := [.«听记中»] },
    express .user .permission .provider [.«授权摄像头拍照»] { required := [.«在笔记添加照片»] },
    express .provider .duty .user [.«照片仅作笔记展示»] { required := [.«在笔记添加照片»] }]

-- 声纹 · 主动开启声纹时，平台应按声纹规则处理保护
def paragraph_2119 : Clause :=
  clause 2119 "@2119" "9e9b40ce776c6b81" [
    express .provider .duty .user [.«按声纹规则处理保护»] { required := [.«主动开启声纹»] },
    express .provider .effect .user [.«账号维度存声纹供跨录音区分发言人», .«不随原始录音删除声纹»]
      { required := [.«主动开启声纹»] },
    express .user .duty .otherUser [.«事先取得被改名全体发言人同意»] { required := [.«重命名发言人»] },
    express .user .liability .provider [.«自担相关法律责任»] { required := [.«重命名发言人»] },
    express .user .permission .provider [.«经设备设置声纹识别管理所标声纹»],
    express .provider .effect .user [.«同步钉钉听记热词声纹及标注»],
    express .provider .effect .user [.«向另一端同步»]
      { required := [.«在任一端修改热词声纹或声纹标注»] }]
    (needs := ["声纹识别服务个人信息处理规则@AQWOV"])

-- 反馈 · 使用转写字幕翻译等智能功能时，平台对应的效果为算法处理音视频按具体指令返回结果
def paragraph_2418 : Clause :=
  clause 2418 "@2418" "00a25f636a868fe4" [
    express .provider .effect .user [.«算法处理音视频按具体指令返回结果»] { required := [.«使用转写字幕翻译等智能功能»] },
    express .provider .ban .user [.«使用内容数据进行模型训练»] { excluded := [.«用户单独同意训练»] },
    express .provider .duty .user [.«依听记反馈规则处理保护»]
      { required := [.«主动反馈听记结果不准»] }]
    (needs := ["听记反馈规则@AQWOR"])

-- 双端 · 经配套硬件录入时，平台对应的效果为双端同步硬件录入内容
def paragraph_2583 : Clause :=
  clause 2583 "@2583" "dd324d39cdce7e58" [
    express .provider .effect .user [.«双端同步硬件录入内容»] { required := [.«经配套硬件录入»] },
    express .provider .effect .user [.«仅同步转写纪要及发言人标注»] { required := [.«QwenNote品牌硬件录入»] },
    express .provider .ban .user [.«双端同步原始录音»] { required := [.«QwenNote品牌硬件录入»] },
    express .provider .effect .user [.«双端同步内容修改删除标注等»] { required := [.«对服务数据作修改删除标注等操作»] },
    express .parties .effect .provider [.«与钉钉听记默认同步且不能单独关闭», .«所述互通为同一处理者内部处理不属第三方共享»],
    express .provider .ban .user [.«向独立应用同步非配套硬件录入的听记内容»] { excluded := [.«经配套硬件录入»] }]

-- 共享 · 用户可向第三方分享音频转写纪要等文件
def paragraph_2996 : Clause :=
  clause 2996 "@2996" "5c989e7624f40963" [
    express .user .permission .provider [.«向第三方分享音频转写纪要等文件»],
    express .user .duty .otherUser [.«发布前征得同意»] { required := [.«发布含他人个人信息内容»] },
    express .user .duty .provider [.«确保分享不侵犯隐私或商业秘密»]]

-- 消息 · 平台可能电话短信邮件推送工作通知弹窗等发服务与商业信息
def paragraph_3109 : Clause :=
  clause 3109 "@3109" "9063adbd3bb88202" [
    express .provider .possibility .user [.«电话短信邮件推送工作通知弹窗等发服务与商业信息»],
    express .user .permission .provider [.«短信退订或联系客服退订», .«跳过关闭弹窗或设置关闭消息»]]

-- 推送 · 平台对应的效果为启用自启动保障推送
def paragraph_3310 : Clause :=
  clause 3310 "@3310" "e9f5b6a0f32f3bb0" [
    express .provider .effect .user [.«启用自启动保障推送»]]

-- 核验 · 联系客服时，用户应提供必要个人信息核验身份
def paragraph_3356 : Clause :=
  clause 3356 "@3356" "7874cf4237ad2493" [
    express .user .duty .provider [.«提供必要个人信息核验身份»] { required := [.«联系客服»] }]

-- 保存 · 客服处理时，平台对应的效果为保存工单沟通证明图片联系方式等
def paragraph_3408 : Clause :=
  clause 3408 "@3408" "e367cec89a067fbe" [
    express .provider .effect .user [.«保存工单沟通证明图片联系方式等»] { required := [.«客服处理»] }]

-- 质量 · 平台可能为提供改进服务的合理需要使用客服信息问卷答复等
def paragraph_3508 : Clause :=
  clause 3508 "@3508" "243dc23b452b8dc9" [
    express .provider .possibility .user [.«为提供改进服务的合理需要使用客服信息问卷答复等»]]

-- 安全 · 平台对应的效果为为反欺诈与安全收设备标识参数应用系统网络传感运营商广播组件等信息
def paragraph_3590 : Clause :=
  clause 3590 "@3590" "c6ed046a4924798c" [
    express .provider .effect .user [.«为反欺诈与安全收设备标识参数应用系统网络传感运营商广播组件等信息»],
    express .provider .possibility .user [.«结合前述信息及账号日志与关联合作方合法提供信息评估安全核验识别违规防范事件并依法处置»]]

-- 权限 · 平台可能通过系统权限收用个人信息
def paragraph_4056 : Clause :=
  clause 4056 "@4056" "67b7d15ed64dd56b" [
    express .provider .possibility .user [.«通过系统权限收用个人信息»],
    express .user .effect .provider [.«视为取消该权限授权»] { required := [.«关闭系统权限»] },
    express .provider .ban .user [.«基于该权限继续收用»] { required := [.«关闭系统权限»] },
    express .parties .effect .provider [.«对应服务不能继续且不影响先前授权收用»] { required := [.«关闭系统权限»] }]

-- 说明 · 用户可查阅应用权限申请使用说明
def paragraph_4179 : Clause :=
  clause 4179 "@4179" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查阅应用权限申请使用说明»]] (needs := ["QwenNote应用权限说明@AQWNA"])

-- 标识 · 平台可能发送Cookie及匿名标识记录访问用于安全性能排障和便利
def paragraph_4219 : Clause :=
  clause 4219 "@4219" "d02d2d48eaa9bbbb" [
    express .provider .possibility .user [.«发送Cookie及匿名标识记录访问用于安全性能排障和便利»],
    express .provider .ban .user [.«用Cookie作政策外用途»]]

-- 清除 · 平台可能用Cookie展示感兴趣信息功能
def paragraph_4449 : Clause :=
  clause 4449 "@4449" "8ce01e4298465661" [
    express .provider .possibility .user [.«用Cookie展示感兴趣信息功能»],
    express .user .permission .provider [.«清除或拒绝Cookie»],
    express .user .possibility .provider [.«无法使用依赖功能»] { required := [.«清除或拒绝Cookie»] }]

-- 对话 · 使用生成式智能服务时，平台可能收输入指令模型行为及反馈信息
def paragraph_4576 : Clause :=
  clause 4576 "@4576" "62ea00460d4c98f8" [
    express .provider .possibility .user [.«收输入指令模型行为及反馈信息»] { required := [.«使用生成式智能服务»] },
    express .provider .effect .user [.«分析计算理解需求及上下文返回相关内容»] { required := [.«使用生成式智能服务»] },
    express .provider .priority .user [.«AI信息处理依钉钉专项规则»]
      (takesPriority := ["钉钉AI服务个人信息处理规则@ADAIP"])]
    (needs := ["钉钉AI服务个人信息处理规则@ADAIP"])

-- 他人 · 提供他人个人信息时，用户应事先确保已获合法授权
def paragraph_4880 : Clause :=
  clause 4880 "附录1@4880" "d9af6f21fb3feb23" [
    express .user .duty .provider [.«事先确保已获合法授权»] { required := [.«提供他人个人信息»] }]

-- 目的 · 新功能与现有服务相关时，平台对应的效果为原则上与原目的直接合理关联
def paragraph_4937 : Clause :=
  clause 4937 "附录2@4937" "9ba72f3b007a2ca7" [
    express .provider .effect .user [.«原则上与原目的直接合理关联»] { required := [.«新功能与现有服务相关»] },
    express .provider .duty .user [.«另行说明内容范围目的以事先征同意»] { excluded := [.«与原目的直接或合理关联»] },
    express .provider .ban .user [.«将数据用于模型训练»] { excluded := [.«单独授权模型训练»] }]

-- 算法 · 双方对应的效果为与钉钉共用算法
def paragraph_5141 : Clause :=
  clause 5141 "附录3@5141" "345c3c461e7b1f0d" [
    express .parties .effect .provider [.«与钉钉共用算法»],
    express .user .permission .provider [.«查阅算法说明»]] (needs := ["钉钉算法服务说明@AQWNB"])

-- 例外 · 依法可不征同意处理的列明事由，各自仍需事实依据
def paragraph_5183 : Clause :=
  clause 5183 "附录4" "94e18742802b6f5b" [] (reason := "依法可不征同意处理的列明事由，各自仍需事实依据")

-- 合同 · 订立履行合同所必需或依法制定的劳动规章及依法签订的集体合同下人资管理所必需时，平台可能不征同意处理
def paragraph_5229 : Clause :=
  clause 5229 "附录4(1)" "19df622b33a3519e" [
    express .provider .possibility .user [.«不征同意处理»]
      { alternatives := [.«订立履行合同所必需», .«依法制定的劳动规章及依法签订的集体合同下人资管理所必需»] }] (sources := [5183])

-- 法定 · 履行法定职责义务所必需时，平台可能不征同意处理
def paragraph_5290 : Clause :=
  clause 5290 "附录4(2)" "861e382a3afea7ed" [
    express .provider .possibility .user [.«不征同意处理»] { required := [.«履行法定职责义务所必需»] },
    express .provider .possibility .user [.«共享个人信息»]
      { alternatives := [.«法规诉讼争议解决所需», .«机关依法要求», .«履行法定义务所必需»] }] (sources := [5183])

-- 紧急 · 应对突发公共卫生事件所必需或紧急保护自然人生命健康财产所必需时，平台可能不征同意处理
def paragraph_5382 : Clause :=
  clause 5382 "附录4(3)" "50d5271eb2448656" [
    express .provider .possibility .user [.«不征同意处理»]
      { alternatives := [.«应对突发公共卫生事件所必需», .«紧急保护自然人生命健康财产所必需»] }] (sources := [5183])

-- 公益 · 公益新闻监督等且合理范围时，平台可能不征同意处理
def paragraph_5424 : Clause :=
  clause 5424 "附录4(4)" "47c19b63511ac337" [
    express .provider .possibility .user [.«不征同意处理»]
      { required := [.«公益新闻监督等», .«合理范围»] }] (sources := [5183])

-- 公开 · 合理范围，本人公开或其他合法公开时，平台可能不征同意处理
def paragraph_5461 : Clause :=
  clause 5461 "附录4(5)" "768b0f3867c3bb5e" [
    express .provider .possibility .user [.«不征同意处理»]
      { required := [.«合理范围»],
        alternatives := [.«本人公开», .«其他合法公开»] }] (sources := [5183])

-- 其他 · 法律行政法规规定的其他情形时，平台可能不征同意处理
def paragraph_5494 : Clause :=
  clause 5494 "附录4(6)" "f3702b34d5ddc1f9" [
    express .provider .possibility .user [.«不征同意处理»]
      { required := [.«法律行政法规规定的其他情形»] }] (sources := [5183])

-- 清单 · 用户可查阅个人信息收集清单
def paragraph_5513 : Clause :=
  clause 5513 "附录5" "f31b1804047a8f23" [
    express .user .permission .provider [.«查阅个人信息收集清单»]] (needs := ["QwenNote个人信息收集清单@AQWNF"])

-- 合作 · 以下三项系合作原则
def paragraph_5625 : Clause :=
  clause 5625 "@5625" "82e0e25d711f1a5a" [] (reason := "以下三项系合作原则")

-- 最小 · 合作处理时，平台应限合法基础正当目的及最小必要范围
def paragraph_5644 : Clause :=
  clause 5644 "附录1(1)" "9289b91d37f933e1" [
    express .provider .duty .user [.«限合法基础正当目的及最小必要范围»]
      { required := [.«合作处理»] }] (sources := [5625])

-- 决定 · 合作处理时，平台应尊重知情及决定权
def paragraph_5698 : Clause :=
  clause 5698 "附录1(2)" "148bac3d77d0a9ef" [
    express .provider .duty .user [.«尊重知情及决定权»] { required := [.«合作处理»] }] (sources := [5625])

-- 安全 · 合作处理时，平台应保障信息安全评估合作目的和安全能力要求履约
def paragraph_5742 : Clause :=
  clause 5742 "附录1(3)" "f84bc5748a167d53" [
    express .provider .duty .user [.«保障信息安全评估合作目的和安全能力要求履约»]
      { required := [.«合作处理»] }] (sources := [5625])

-- 范围 · 双方对应的效果为合作含提供相关服务的关联方与第三方
def paragraph_5835 : Clause :=
  clause 5835 "@5835" "6d34cbdf12d38eb5" [
    express .parties .effect .provider [.«合作含提供相关服务的关联方与第三方»]]

-- 委托 · 平台可能委托合作方处理代履职能
def paragraph_5889 : Clause :=
  clause 5889 "@5889" "39f4a3dffa242d0b" [
    express .provider .possibility .user [.«委托合作方处理代履职能»],
    express .provider .duty .user [.«限声明目的和履职所需信息且约定不得超范围»] { required := [.«委托合作方»] },
    express .external .duty .user [.«单独征同意»] { required := [.«合作方拟作委托外用途»] }]

-- 模型 · 使用生成式智能服务时，平台对应的效果为传录音转写纪要指令至通义云启杭州用通义千问处理
def paragraph_6072 : Clause :=
  clause 6072 "@6072" "d4c52b353480397a" [
    express .provider .effect .external [.«传录音转写纪要指令至通义云启杭州用通义千问处理»] { required := [.«使用生成式智能服务»] },
    express .provider .effect .user [.«已要求受托方不训练优化模型»],
    express .external .ban .user [.«使用输入内容训练优化模型»] { required := [.«接受钉钉委托处理»] }]

-- 安全 · 保障安全权益时，第三方可能使用必要设备账号日志
def paragraph_6279 : Clause :=
  clause 6279 "附录(2).A" "c8fd946f922bc9d0" [
    express .external .possibility .user [.«使用必要设备账号日志»] { required := [.«保障安全权益»] }]

-- 分析 · 分析稳定性时，第三方可能使用服务情况设备标识安装使用等信息
def paragraph_6341 : Clause :=
  clause 6341 "附录(2).B" "1a7199142be410a8" [
    express .external .possibility .user [.«使用服务情况设备标识安装使用等信息»] { required := [.«分析稳定性»] }]

-- 嵌入 · 平台对应的效果为嵌入授权伙伴组件
def paragraph_6414 : Clause :=
  clause 6414 "@6414" "71dd12c09cb98de8" [
    express .provider .effect .user [.«嵌入授权伙伴组件»],
    express .provider .duty .user [.«严格检测接口及组件安全并约定数据保护»]]

-- 详情 · 用户可查阅接入组件详情
def paragraph_6549 : Clause :=
  clause 6549 "@6549" "d3c450c472fbc8a7" [
    express .user .permission .provider [.«查阅接入组件详情»]] (needs := ["QwenNote组件共享说明@AQWNK"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收方名称及联系方式
def paragraph_6598 : Clause :=
  clause 6598 "@6598" "bbc40761d451499e" [
    express .provider .duty .user [.«告知接收方名称及联系方式»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行本政策及法定义务»] { required := [.«主体变动接收数据»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«主体变动接收数据», .«变更原目的和方式»] }]

-- 公开 · 排除用户主动选择或已另获单独同意或平台确认违法违约违规或保护他人人身财产安全时，平台不得公开披露个人信息
def paragraph_6708 : Clause :=
  clause 6708 "@6708" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«用户主动选择», .«已另获单独同意», .«平台确认违法违约违规», .«保护他人人身财产安全»] }]

-- 选择 · 用户主动选择或已另获单独同意时，平台可能公开披露个人信息
def paragraph_6731 : Clause :=
  clause 6731 "附录1@6731" "e9ca1bb6a33b2a44" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«用户主动选择», .«已另获单独同意»] }] (sources := [6708])

-- 处置 · 平台确认违法违约违规或保护他人人身财产安全时，平台可能披露个人信息含违规行为及措施
def paragraph_6774 : Clause :=
  clause 6774 "附录2@6774" "acec14c8a1b573f4" [
    express .provider .possibility .user [.«披露个人信息含违规行为及措施»]
      { alternatives := [.«平台确认违法违约违规», .«保护他人人身财产安全»] }] (sources := [6708])

-- 停运 · 停止运营产品或服务时，平台应及时停止收集、个别或公告通知、删除或匿名化所持关停服务相关个人信息
def paragraph_6872 : Clause :=
  clause 6872 "@6872" "f12e546e7349c6a4" [
    express .provider .duty .user [.«及时停止收集», .«个别或公告通知», .«删除或匿名化所持关停服务相关个人信息»]
      { required := [.«停止运营产品或服务»] }]

-- 权利 · 用户可提出数据权利请求
def paragraph_6970 : Clause :=
  clause 6970 "@6970" "b75eab62243b751d" [
    express .user .permission .provider [.«提出数据权利请求»],
    express .provider .duty .user [.«依法响应请求»] { required := [.«收到数据权利请求»] }]

-- 查阅 · 用户可依列明路径查阅更正补充
def paragraph_7041 : Clause :=
  clause 7041 "@7041" "7c0c72f94745719e" [
    express .user .permission .provider [.«依列明路径查阅更正补充»]]

-- 手机 · 用户可登录手机端查询更正资料与账号相关信息
def paragraph_7064 : Clause :=
  clause 7064 "@7064" "bcf0419a00d4a190" [
    express .user .permission .provider [.«登录手机端查询更正资料与账号相关信息»]] (sources := [7041])

-- 查询 · 用户可通过查阅更正补充路径查询后复制
def paragraph_7136 : Clause :=
  clause 7136 "@7136" "c449a3ec3d45a84b" [
    express .user .permission .provider [.«通过查阅更正补充路径查询后复制»]] (sources := [7041])

-- 删除 · 用户可按查阅更正途径删除部分或申请注销删全部
def paragraph_7179 : Clause :=
  clause 7179 "@7179" "44ab9fcbed52bc23" [
    express .user .permission .provider [.«按查阅更正途径删除部分或申请注销删全部»]] (sources := [7041])

-- 主动 · 下列事由可联系请求删除，保留法定和技术障碍
def paragraph_7231 : Clause :=
  clause 7231 "@7231" "7d3525e36ad75fab" [] (reason := "下列事由可联系请求删除，保留法定和技术障碍")

-- 目的 · 排除法定保存期未满或技术删除困难，目的已实现或目的无法实现或为目的不再必要时，平台应主动删除个人信息
def paragraph_7277 : Clause :=
  clause 7277 "附录1@7277" "72bae9e4799f5bc3" [
    express .provider .duty .user [.«主动删除个人信息»]
      { excluded := [.«法定保存期未满», .«技术删除困难»],
        alternatives := [.«目的已实现», .«目的无法实现», .«为目的不再必要»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«为目的不再必要»] }] (sources := [7231])
    (needs := ["本节删除障碍"])

-- 期满 · 排除法定保存期未满或技术删除困难，停止提供产品或服务或保存期届满时，平台应主动删除个人信息
def paragraph_7308 : Clause :=
  clause 7308 "附录2@7308" "340d9c72caf37076" [
    express .provider .duty .user [.«主动删除个人信息»]
      { excluded := [.«法定保存期未满», .«技术删除困难»],
        alternatives := [.«停止提供产品或服务», .«保存期届满»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { alternatives := [.«停止提供产品或服务», .«保存期届满»] }] (sources := [7231])
    (needs := ["本节删除障碍"])

-- 撤回 · 撤回同意，排除法定保存期未满或技术删除困难时，平台应主动删除个人信息
def paragraph_7336 : Clause :=
  clause 7336 "附录3@7336" "179ee3018ebc6371" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«撤回同意»],
        excluded := [.«法定保存期未满», .«技术删除困难»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«撤回同意»] }] (sources := [7231])
    (needs := ["本节删除障碍"])

-- 违规 · 违法或违约处理个人信息，排除法定保存期未满或技术删除困难时，平台应主动删除个人信息
def paragraph_7347 : Clause :=
  clause 7347 "附录4@7347" "b8a7a49528990c6b" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«违法或违约处理个人信息»],
        excluded := [.«法定保存期未满», .«技术删除困难»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«违法或违约处理个人信息»] }] (sources := [7231])
    (needs := ["本节删除障碍"])

-- 法定 · 其他法定应删情形，排除法定保存期未满或技术删除困难时，平台应主动删除个人信息
def paragraph_7376 : Clause :=
  clause 7376 "附录5@7376" "624a9df7d5967c76" [
    express .provider .duty .user [.«主动删除个人信息»]
      { required := [.«其他法定应删情形»],
        excluded := [.«法定保存期未满», .«技术删除困难»] },
    express .user .permission .provider [.«联系客服请求删除»]
      { required := [.«其他法定应删情形»] }] (sources := [7231])
    (needs := ["本节删除障碍"])

-- 转告 · 决定响应删除请求，排除法律法规另有规定或接收方独立获得授权时，平台尽力同时通知接收方并要求及时删除
def paragraph_7394 : Clause :=
  clause 7394 "附录5@7394" "361e95f573d83456" [
    express .provider .effort .user [.«同时通知接收方并要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法律法规另有规定», .«接收方独立获得授权»] }]

-- 限制 · 法定保存期未满或技术删除困难时，平台不得存储及必要安全措施以外处理
def paragraph_7471 : Clause :=
  clause 7471 "附录5@7471" "8e074250c66996e2" [
    express .provider .ban .user [.«存储及必要安全措施以外处理»] { alternatives := [.«法定保存期未满», .«技术删除困难»] }]

-- 解绑 · 用户可在我的设备解绑撤回授权
def paragraph_7547 : Clause :=
  clause 7547 "@7547" "c2cbb38767afaa95" [
    express .user .permission .provider [.«在我的设备解绑撤回授权»]]

-- 限制 · 无法直接设置授权时，用户可联系客服取得解释
def paragraph_7572 : Clause :=
  clause 7572 "@7572" "e94c6737a287c0fc" [
    express .user .permission .provider [.«联系客服取得解释»] { required := [.«无法直接设置授权»] },
    express .provider .possibility .user [.«无法响应改变授权范围请求»]
      { alternatives := [.«实现QwenNote所必需», .«履行法定义务所必需»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«撤回授权»] },
    express .parties .effect .provider [.«不影响此前授权处理»] { required := [.«撤回授权»] }]

-- 注销 · 用户可注销登录用钉钉账号
def paragraph_7732 : Clause :=
  clause 7732 "@7732" "4528757a42bd239e" [
    express .user .permission .provider [.«注销登录用钉钉账号»],
    express .provider .duty .user [.«停止服务并依法删除或匿名化个人信息»] { required := [.«主动注销账号»] }]

-- 自动 · 平台可能仅自动化作出决定
def paragraph_7812 : Clause :=
  clause 7812 "@7812" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅自动化作出决定»],
    express .user .permission .provider [.«联系客服»] { required := [.«纯自动决定影响合法权益»] }]

-- 答复 · 用户可联系客服或向保护负责人邮箱投诉
def paragraph_7885 : Clause :=
  clause 7885 "@7885" "1e85e078789ff025" [
    express .user .permission .provider [.«联系客服或向保护负责人邮箱投诉»],
    express .provider .duty .user [.«十五天内答复»] { required := [.«经指定渠道提出上述请求»] }]

-- 核验 · 收到上述权利请求时，平台应先验证身份再处理
def paragraph_7976 : Clause :=
  clause 7976 "@7976" "a969be7aae20b264" [
    express .provider .duty .user [.«先验证身份再处理»] { required := [.«收到上述权利请求»] }]

-- 限制 · 合理转移请求，排除多次重复超限时，平台对应的效果为转移原则不收费
def paragraph_8051 : Clause :=
  clause 8051 "@8051" "2b9aac9009d3457b" [
    express .provider .effect .user [.«转移原则不收费»]
      { required := [.«合理转移请求»],
        excluded := [.«多次重复超限»] },
    express .provider .effect .user [.«酌情收费»] { required := [.«多次重复超限»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«非本人直接相关信息», .«无合理理由重复申请», .«需过多技术手段», .«危及他人合法权益», .«不切实际»] }]

-- 义务 · 与履行法定义务相关时，平台对应的效果为无法响应请求
def paragraph_8211 : Clause :=
  clause 8211 "附录(七)(1)" "397921c41f9ca573" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«与履行法定义务相关»] }] (sources := [8051])

-- 国安 · 直接涉及国家国防安全时，平台对应的效果为无法响应请求
def paragraph_8232 : Clause :=
  clause 8232 "附录(七)(2)" "d58cf001df7f8fc1" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«直接涉及国家国防安全»] }] (sources := [8051])

-- 公益 · 直接涉及公共安全公共卫生重大公益时，平台对应的效果为无法响应请求
def paragraph_8251 : Clause :=
  clause 8251 "附录(七)(3)" "713bddf31d259c77" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及公共安全公共卫生重大公益»] }] (sources := [8051])

-- 刑事 · 直接涉及刑事侦查起诉审判执行时，平台对应的效果为无法响应请求
def paragraph_8277 : Clause :=
  clause 8277 "附录(七)(4)" "34fe47f74db88e5e" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«直接涉及刑事侦查起诉审判执行»] }] (sources := [8051])

-- 恶意 · 充分证据证明恶意或权利滥用时，平台对应的效果为无法响应请求
def paragraph_8303 : Clause :=
  clause 8303 "附录(七)(5)" "61c3f0cd3b26dd6a" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«充分证据证明恶意或权利滥用»] }] (sources := [8051])

-- 紧急 · 维护重大生命财产等权益且很难获得本人同意时，平台对应的效果为无法响应请求
def paragraph_8327 : Clause :=
  clause 8327 "附录(七)(6)" "cbdc5f0cfdf66a41" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«维护重大生命财产等权益», .«很难获得本人同意»] }] (sources := [8051])

-- 他人 · 响应将严重损害个人或组织合法权益时，平台对应的效果为无法响应请求
def paragraph_8365 : Clause :=
  clause 8365 "附录(七)(7)" "3c56ca3a24a35137" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«响应将严重损害个人或组织合法权益»] }] (sources := [8051])

-- 秘密 · 涉及商业秘密时，平台对应的效果为无法响应请求
def paragraph_8399 : Clause :=
  clause 8399 "附录(七)(8)" "c34ce6d4c70f68d2" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉及商业秘密»] }] (sources := [8051])

-- 保存 · 排除强制留存时，平台应留存仅限目的所需
def paragraph_8427 : Clause :=
  clause 8427 "@8427" "9e3a5cee43abddb0" [
    express .provider .duty .user [.«留存仅限目的所需»] { excluded := [.«强制留存»] },
    express .provider .effect .user [.«列举交易完成起至少三年»] { required := [.«商品服务及交易信息适用所举电商留存»] }]

-- 标准 · 以下为判断期限的考量
def paragraph_8510 : Clause :=
  clause 8510 "@8510" "0bce36fb13bfe39c" [] (reason := "以下为判断期限的考量")

-- 交易 · 平台对应的效果为考虑交易与应对查询投诉所需记录
def paragraph_8533 : Clause :=
  clause 8533 "附录1@8533" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考虑交易与应对查询投诉所需记录»]] (sources := [8510])

-- 质量 · 平台对应的效果为考虑服务安全质量
def paragraph_8573 : Clause :=
  clause 8573 "附录2@8573" "6370028cb3a49df8" [
    express .provider .effect .user [.«考虑服务安全质量»]] (sources := [8510])

-- 同意 · 平台对应的效果为考虑是否同意更长留存
def paragraph_8593 : Clause :=
  clause 8593 "附录3@8593" "865f6ffecfcdb6ca" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [8510])

-- 时效 · 平台对应的效果为考虑诉讼时效需要
def paragraph_8609 : Clause :=
  clause 8609 "附录4@8609" "f29da7f315c126dc" [
    express .provider .effect .user [.«考虑诉讼时效需要»]] (sources := [8510])

-- 其他 · 平台对应的效果为考虑特别约定或法规
def paragraph_8624 : Clause :=
  clause 8624 "附录5@8624" "2a73d599dd8138ca" [
    express .provider .effect .user [.«考虑特别约定或法规»]] (sources := [8510])

-- 超期 · 超出保留期限时，平台应依法删除或匿名化个人信息
def paragraph_8652 : Clause :=
  clause 8652 "附录5@8652" "1f6e1e1790adc440" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期限»] }]

-- 位置 · 平台对应的效果为中国境内存储个人信息
def paragraph_8697 : Clause :=
  clause 8697 "@8697" "b01ad364dddf6185" [
    express .provider .effect .user [.«中国境内存储个人信息»]]

-- 技术 · 平台对应的效果为已采取合理可行行业措施并列举安全认证
def paragraph_8734 : Clause :=
  clause 8734 "@8734" "1e413b2242141cbf" [
    express .provider .effect .user [.«已采取合理可行行业措施并列举安全认证»],
    express .provider .duty .user [.«提供加密部署访问控制»],
    express .provider .effort .user [.«仅授权人员可访问»]]

-- 管理 · 平台对应的效果为建立生命周期安全体系专职部门负责人和儿童专人、以培训考试加强员工认识
def paragraph_8964 : Clause :=
  clause 8964 "@8964" "390b77b81eeea289" [
    express .provider .effect .user [.«建立生命周期安全体系专职部门负责人和儿童专人», .«以培训考试加强员工认识»]]

-- 事件 · 设施被破坏导致非授权访问等损害权益时，平台应及时启动应急预案
def paragraph_9126 : Clause :=
  clause 9126 "@9126" "1ed35e69d56cb892" [
    express .provider .duty .user [.«及时启动应急预案»] { required := [.«设施被破坏导致非授权访问等损害权益»] },
    express .provider .duty .user [.«依规定告知基本影响处置建议和补救并通知利害关系人»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一通知»] },
    express .provider .duty .authority [.«按监管要求上报处置情况»] { required := [.«个人信息安全事件»] }]

-- 防护 · 用户被建议妥善保护个人信息仅必要时提供
def paragraph_9394 : Clause :=
  clause 9394 "@9394" "5ee83d40cbd09c8a" [
    express .user .advice .provider [.«妥善保护个人信息仅必要时提供»]]

-- 泄露 · 担心泄露时，用户被建议立即联系客服
def paragraph_9458 : Clause :=
  clause 9458 "@9458" "318cd8bdede9a9e1" [
    express .user .advice .provider [.«立即联系客服»] { required := [.«担心泄露»] }]

-- 改动 · 服务及流程变更时，平台可能更新政策告知变化
def paragraph_9526 : Clause :=
  clause 9526 "@9526" "642f8e8af31fa8ee" [
    express .provider .possibility .user [.«更新政策告知变化»] { required := [.«服务及流程变更»] },
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«明确同意»] }]

-- 提醒 · 重大变更时，平台应更显著通知
def paragraph_9626 : Clause :=
  clause 9626 "@9626" "5b006faf28ac9cc2" [
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 以下列举重大变更
def paragraph_9670 : Clause :=
  clause 9670 "@9670" "dd80d992391a6ee5" [] (reason := "以下列举重大变更")

-- 模式 · 业务模式重大变化时，平台对应的效果为属重大变更
def paragraph_9684 : Clause :=
  clause 9684 "附录1@9684" "f53ee8be64d9bac6" [
    express .provider .effect .user [.«属重大变更»] { required := [.«业务模式重大变化»] }] (sources := [9670])

-- 主体 · 业务调整并购等引起主体变更且新主体改变原目的方式时，平台对应的效果为属重大变更
def paragraph_9732 : Clause :=
  clause 9732 "附录2@9732" "08457f59c745aa72" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务调整并购等引起主体变更», .«新主体改变原目的方式»] }] (sources := [9670])

-- 对象 · 共享公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_9775 : Clause :=
  clause 9775 "附录3@9775" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«属重大变更»] { required := [.«共享公开主要对象变化»] }] (sources := [9670])

-- 权利 · 个人信息权利及行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_9799 : Clause :=
  clause 9799 "附录4@9799" "43ae61ca91521569" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利及行使方式重大变化»] }] (sources := [9670])

-- 渠道 · 负责人联系及投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_9823 : Clause :=
  clause 9823 "附录5@9823" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«负责人联系及投诉渠道变化»] }] (sources := [9670])

-- 评估 · 评估报告表明重大影响时，平台对应的效果为属重大变更
def paragraph_9853 : Clause :=
  clause 9853 "附录6" "464d079b69db2aa9" [
    express .provider .effect .user [.«属重大变更»] { required := [.«评估报告表明重大影响»] }] (sources := [9670])

-- 能力 · 使用本服务时，平台对应的效果为推定具有相应民事行为能力
def paragraph_9895 : Clause :=
  clause 9895 "@9895" "eeebb3094485747d" [
    express .provider .effect .user [.«推定具有相应民事行为能力»] { required := [.«使用本服务»] },
    express .minor .duty .provider [.«监护指导下阅读并获同意后使用或提供信息»] { required := [.«未成年人»] }]

-- 监护 · 监护人被建议关注儿童是否经同意使用
def paragraph_9985 : Clause :=
  clause 9985 "@9985" "31b1cdb211a40e82" [
    express .guardian .advice .provider [.«关注儿童是否经同意使用»],
    express .guardian .permission .provider [.«联系保护负责人»] { required := [.«儿童信息有疑问»] }]

-- 联系 · 按下列渠道提出请求时，平台应十五天内回复请求
def paragraph_10101 : Clause :=
  clause 10101 "@10101" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内回复请求»] { required := [.«按下列渠道提出请求»] }]

-- 客服 · 用户可就政策问题联系
def paragraph_10132 : Clause :=
  clause 10132 "附录1@10132" "7a6d1befa0cb0ab2" [
    express .user .permission .provider [.«就政策问题联系»]] (sources := [10101])

-- 邮件 · 用户可发邮件联系个人信息保护负责人
def paragraph_10163 : Clause :=
  clause 10163 "附录2@10163" "3e70385f78a232ff" [
    express .user .permission .provider [.«发邮件联系个人信息保护负责人»],
    express .provider .possibility .user [.«不回复»]
      { required := [.«与政策或个人信息权利无关»] }] (sources := [10101])

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_10302 : Clause :=
  clause 10302 "附录2@10302" "66dfd4dc479640a5" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意回复»] }]

-- 定义 · 双方对应的效果为应用配套硬件提供听记及录音存储管理等服务
def paragraph_10372 : Clause :=
  clause 10372 "附录1@10372" "e26b85e2628cedfc" [
    express .parties .effect .provider [.«应用配套硬件提供听记及录音存储管理等服务»]]

-- 提供 · 服务方含钉钉中国与钉钉科技及提供相关服务的其他关联公司
def paragraph_10511 : Clause :=
  clause 10511 "附录2@10511" "f3081a31b9688608" [] (reason := "服务方含钉钉中国与钉钉科技及提供相关服务的其他关联公司")

-- 钉钉 · 钉钉同时包括应用官网账号客服分享及技术支持
def paragraph_10580 : Clause :=
  clause 10580 "附录3@10580" "84a22aef4f90a0a5" [] (reason := "钉钉同时包括应用官网账号客服分享及技术支持")

-- 听记 · 听记处理会议通话直播及硬件等音频
def paragraph_10686 : Clause :=
  clause 10686 "附录4@10686" "b6cb108017322e4c" [] (reason := "听记处理会议通话直播及硬件等音频")

-- 标识 · 双方对应的效果为钉钉账号是手机或认可方式注册登录的网络标识
def paragraph_10801 : Clause :=
  clause 10801 "附录5@10801" "bf2ec3f9d08023eb" [
    express .parties .effect .provider [.«钉钉账号是手机或认可方式注册登录的网络标识»],
    express .parties .priority .provider [.«账号注册使用管理和信息处理依钉钉协议政策及相关规则»]
      (takesPriority := ["钉钉服务协议", "钉钉隐私权政策", "相关规则"])]
    (needs := ["钉钉服务协议", "钉钉隐私权政策", "相关规则"])

-- 硬件 · 双方对应的效果为硬件含配套设备配件及QwenNote品牌和钉钉A1及A2系列
def paragraph_10910 : Clause :=
  clause 10910 "附录6@10910" "37ca72a1134ce2e9" [
    express .parties .effect .provider [.«硬件含配套设备配件及QwenNote品牌和钉钉A1及A2系列»],
    express .parties .priority .provider [.«具体型号功能版本场景依官方渠道包装或应用展示»]
      (takesPriority := ["官方渠道包装或应用展示"])]
    (needs := ["官方渠道包装或应用展示"])

-- 儿童 · 不满十四周岁时，未成年人对应的效果为属儿童
def paragraph_11184 : Clause :=
  clause 11184 "附录7" "db7c7ed4c86a84ca" [
    express .minor .effect .provider [.«属儿童»] { required := [.«不满十四周岁»] }]

-- 日志 · 服务日志含交易售后发布等行为和网络访问环境时间
def paragraph_11204 : Clause :=
  clause 11204 "附录8" "aad8a6c4650a81b3" [] (reason := "服务日志含交易售后发布等行为和网络访问环境时间")

-- 信息 · 关联已识别或可识别自然人，排除已匿名化时，双方对应的效果为属个人信息
def paragraph_11289 : Clause :=
  clause 11289 "附录9" "32547a4a166122a2" [
    express .parties .effect .provider [.«属个人信息»]
      { required := [.«关联已识别或可识别自然人»],
        excluded := [.«已匿名化»] }]

-- 匿名 · 双方对应的效果为匿名化须无法识别且不可复原
def paragraph_11344 : Clause :=
  clause 11344 "附录10" "57f07f8d4ae729ce" [
    express .parties .effect .provider [.«匿名化须无法识别且不可复原»]]

def agreement : Agreement where
  version := "alibaba-qwennote-privacy-cn-815c43ffca5b7f57"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司及其他相关服务关联公司"
  clauses := [
    paragraph_57, paragraph_253, paragraph_570, paragraph_682,
    paragraph_864, paragraph_1052, paragraph_1136, paragraph_1172,
    paragraph_1207, paragraph_1415, paragraph_1559, paragraph_1650,
    paragraph_1725, paragraph_1758, paragraph_1964, paragraph_2014,
    paragraph_2119, paragraph_2418, paragraph_2583, paragraph_2996,
    paragraph_3109, paragraph_3310, paragraph_3356, paragraph_3408,
    paragraph_3508, paragraph_3590, paragraph_4056, paragraph_4179,
    paragraph_4219, paragraph_4449, paragraph_4576, paragraph_4880,
    paragraph_4937, paragraph_5141, paragraph_5183, paragraph_5229,
    paragraph_5290, paragraph_5382, paragraph_5424, paragraph_5461,
    paragraph_5494, paragraph_5513, paragraph_5625, paragraph_5644,
    paragraph_5698, paragraph_5742, paragraph_5835, paragraph_5889,
    paragraph_6072, paragraph_6279, paragraph_6341, paragraph_6414,
    paragraph_6549, paragraph_6598, paragraph_6708, paragraph_6731,
    paragraph_6774, paragraph_6872, paragraph_6970, paragraph_7041,
    paragraph_7064, paragraph_7136, paragraph_7179, paragraph_7231,
    paragraph_7277, paragraph_7308, paragraph_7336, paragraph_7347,
    paragraph_7376, paragraph_7394, paragraph_7471, paragraph_7547,
    paragraph_7572, paragraph_7732, paragraph_7812, paragraph_7885,
    paragraph_7976, paragraph_8051, paragraph_8211, paragraph_8232,
    paragraph_8251, paragraph_8277, paragraph_8303, paragraph_8327,
    paragraph_8365, paragraph_8399, paragraph_8427, paragraph_8510,
    paragraph_8533, paragraph_8573, paragraph_8593, paragraph_8609,
    paragraph_8624, paragraph_8652, paragraph_8697, paragraph_8734,
    paragraph_8964, paragraph_9126, paragraph_9394, paragraph_9458,
    paragraph_9526, paragraph_9626, paragraph_9670, paragraph_9684,
    paragraph_9732, paragraph_9775, paragraph_9799, paragraph_9823,
    paragraph_9853, paragraph_9895, paragraph_9985, paragraph_10101,
    paragraph_10132, paragraph_10163, paragraph_10302, paragraph_10372,
    paragraph_10511, paragraph_10580, paragraph_10686, paragraph_10801,
    paragraph_10910, paragraph_11184, paragraph_11204, paragraph_11289,
    paragraph_11344]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
