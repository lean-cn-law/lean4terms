import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为两家钉钉提供千问办公产品及服务
def paragraph_53 : Clause :=
  clause 53 "@53" "73bc2e3ec530aed4" [
    express .parties .effect .provider [.«两家钉钉提供千问办公产品及服务»]]

-- 提示 · 用户应使用前读懂条款
def paragraph_150 : Clause :=
  clause 150 "@150" "a4ce5c5d978cbe18" [
    express .user .duty .provider [.«使用前读懂条款»],
    express .provider .duty .user [.«加粗提示重要条款»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任一内容»] },
    express .user .effect .provider [.«视为理解同意本政策»] { required := [.«开始使用»] }]

-- 目录 · 下列各部分说明政策内容
def paragraph_272 : Clause :=
  clause 272 "@272" "89120057848947d5" [] (reason := "下列各部分说明政策内容")

-- 定义 · 双方对应的效果为含对话自主任务文件云盘知识技能定时网页听记硬件多模态功能
def paragraph_427 : Clause :=
  clause 427 "1.1" "91ff05dade6751da" [
    express .parties .effect .provider [.«含对话自主任务文件云盘知识技能定时网页听记硬件多模态功能»]]

-- 个人 · 双方对应的效果为个人信息限已识别或可识别自然人信息不含匿名化
def paragraph_594 : Clause :=
  clause 594 "1.2" "0760f85e3b7ff9e7" [
    express .parties .effect .provider [.«个人信息限已识别或可识别自然人信息不含匿名化»]]

-- 敏感 · 双方对应的效果为含生物宗教特定身份医疗财务轨迹和不满十四周岁个人信息等
def paragraph_652 : Clause :=
  clause 652 "1.3" "f3988fd1723d02b7" [
    express .parties .effect .provider [.«含生物宗教特定身份医疗财务轨迹和不满十四周岁个人信息等»]]

-- 内容 · 双方对应的效果为用户内容包括使用中主动输入上传生成存储各类信息
def paragraph_765 : Clause :=
  clause 765 "1.4" "b7a0424ebeeafdb0" [
    express .parties .effect .provider [.«用户内容包括使用中主动输入上传生成存储各类信息»]]

-- 生成 · 双方对应的效果为AI内容为模型自动或辅助生成的各类内容
def paragraph_847 : Clause :=
  clause 847 "1.5" "1e19e73f5559c05e" [
    express .parties .effect .provider [.«AI内容为模型自动或辅助生成的各类内容»]]

-- 组织 · 双方对应的效果为组织用户为注册开通服务的组织
def paragraph_919 : Clause :=
  clause 919 "1.6" "fb0cb701221770e5" [
    express .parties .effect .provider [.«组织用户为注册开通服务的组织»],
    express .parties .possibility .provider [.«部分处理受管理员管理控制»] { required := [.«作为成员加入组织»] }]

-- 原则 · 平台应按合法正当必要诚信收用
def paragraph_1014 : Clause :=
  clause 1014 "@1014" "673ab99e72fc73a3" [
    express .provider .duty .user [.«按合法正当必要诚信收用»]]

-- 注册 · 注册千问办公时，用户应提供手机号验证码
def paragraph_1064 : Clause :=
  clause 1064 "@1064" "e4db2833ab4c412c" [
    express .user .duty .provider [.«提供手机号验证码»] { required := [.«注册千问办公»] },
    express .user .effect .provider [.«无法注册使用»] { alternatives := [.«未提供手机号», .«未提供验证码»] },
    express .user .permission .provider [.«选填昵称头像»],
    express .parties .effect .provider [.«不影响基本服务»] { required := [.«未填昵称头像»] }]

-- 入口 · 经钉钉账号使用办公时，平台对应的效果为用绑定手机号组织归属昵称头像创建完善办公账号
def paragraph_1193 : Clause :=
  clause 1193 "@1193" "e21b070324c93cbe" [
    express .provider .effect .user [.«用绑定手机号组织归属昵称头像创建完善办公账号»] { required := [.«经钉钉账号使用办公»] }]

-- 听记 · 使用千问办公听记时，用户应主动授权关联或创建钉钉账号
def paragraph_1267 : Clause :=
  clause 1267 "@1267" "bbed70b27e2556a8" [
    express .user .duty .provider [.«主动授权关联或创建钉钉账号»] { required := [.«使用千问办公听记»] },
    express .provider .effect .user [.«仅在核验创建匹配展示中处理手机验证码钉钉标识头像昵称»] { required := [.«办理听记关联»] },
    express .provider .effect .user [.«生成仅供听记的未激活钉钉账号»]
      { required := [.«办理听记关联», .«主动授权»],
        excluded := [.«已注册钉钉»] }]
    (needs := ["钉钉隐私权政策@ADPZ"])

-- 对话 · AI对话或执行任务时，平台对应的效果为收集输入历史任务素材指令文件中间及生成结果用于理解规划执行回复
def paragraph_1448 : Clause :=
  clause 1448 "@1448" "5d56a6006e9b9bd0" [
    express .provider .effect .user [.«收集输入历史任务素材指令文件中间及生成结果用于理解规划执行回复»]
      { alternatives := [.«AI对话», .«执行任务»] }]

-- 代理 · 执行代理任务时，平台可能访问云盘文件及知识库
def paragraph_1588 : Clause :=
  clause 1588 "@1588" "8f4e15da38db66df" [
    express .provider .possibility .user [.«访问云盘文件及知识库»] { required := [.«执行代理任务»] },
    express .provider .duty .user [.«限授权范围处理»] { required := [.«执行代理任务»] },
    express .provider .effect .user [.«账户下保存对话及执行结果供查管»]]

-- 语音 · 语音输入时，平台应仅算法处理必要音频解析指令并交结果
def paragraph_1679 : Clause :=
  clause 1679 "@1679" "beeba84f3a0daa73" [
    express .provider .duty .user [.«仅算法处理必要音频解析指令并交结果»] { required := [.«语音输入»] },
    express .provider .ban .user [.«处理其他数据或另作声纹等目的»] { required := [.«语音输入»] },
    express .provider .ban .user [.«把音频相关数据给其他第三方»]
      { required := [.«语音输入»],
        excluded := [.«实现该功能必要»] },
    express .provider .duty .user [.«停止使用语音数据»] { required := [.«语音输入», .«实时处理已返回»] }]

-- 确认 · 双方可能自主执行可能有非预期结果
def paragraph_1865 : Clause :=
  clause 1865 "@1865" "3d98ebe4aab621bc" [
    express .parties .possibility .provider [.«自主执行可能有非预期结果»],
    express .user .advice .provider [.«事先人工确认»] { required := [.«代理高风险操作»] }]

-- 云盘 · 使用云盘时，平台对应的效果为收文件和名称大小类型时间等元数据用于存储管理检索
def paragraph_1958 : Clause :=
  clause 1958 "@1958" "5358ac182593c076" [
    express .provider .effect .user [.«收文件和名称大小类型时间等元数据用于存储管理检索»] { required := [.«使用云盘»] }]

-- 知识 · 使用知识库时，平台对应的效果为收所加知识文档链接构建专属库增强回答
def paragraph_2041 : Clause :=
  clause 2041 "@2041" "a6a700b5ab59b4c6" [
    express .provider .effect .user [.«收所加知识文档链接构建专属库增强回答»] { required := [.«使用知识库»] }]

-- 技能 · 安装技能或使用技能时，平台对应的效果为收配置和运行数据用于加载执行
def paragraph_2096 : Clause :=
  clause 2096 "@2096" "f14c1c5cab5b315a" [
    express .provider .effect .user [.«收配置和运行数据用于加载执行»] { alternatives := [.«安装技能», .«使用技能»] }]

-- 定时 · 设置定时任务时，平台对应的效果为收任务内容时间触发条件计划自动执行
def paragraph_2154 : Clause :=
  clause 2154 "@2154" "45a97eec8950113f" [
    express .provider .effect .user [.«收任务内容时间触发条件计划自动执行»] { required := [.«设置定时任务»] }]

-- 网页 · 使用网页生成时，平台对应的效果为收页面内容配置及发布数据用于生成托管访问
def paragraph_2213 : Clause :=
  clause 2213 "@2213" "236c8ce248f3289f" [
    express .provider .effect .user [.«收页面内容配置及发布数据用于生成托管访问»] { required := [.«使用网页生成»] },
    express .user .advice .provider [.«谨慎公开含个人信息页面»]]

-- 记忆 · 原页以意识为题又称记忆，暂按同项核对
def paragraph_2310 : Clause :=
  clause 2310 "@2310" "4b1a99f237916ccd" [
    express .provider .effect .user [.«收偏好历史指令上下文反馈摘要等»] { required := [.«开启记忆»] },
    express .provider .duty .user [.«仅支持上下文定制响应和任务连续性»] { required := [.«记忆数据»] },
    express .provider .ban .user [.«用作画像或向第三方共享»] { required := [.«记忆数据»] },
    express .user .permission .provider [.«随时关闭记忆»],
    express .provider .duty .user [.«停止新记忆收集», .«合理期限内删除已存记忆»] { required := [.«关闭记忆»] },
    express .parties .effect .provider [.«不影响基本功能»] { required := [.«关闭记忆»] }]

-- 消息 · 使用IM频道时，平台对应的效果为读取配置的钉钉微信飞书等渠道连接信息
def paragraph_2500 : Clause :=
  clause 2500 "@2500" "b38138601fdccadc" [
    express .provider .effect .user [.«读取配置的钉钉微信飞书等渠道连接信息»] { required := [.«使用IM频道»] },
    express .provider .duty .user [.«消息仅用于保障正常运行»] { required := [.«经IM频道收发消息»] },
    express .provider .ban .user [.«消息用于本功能以外目的»] { required := [.«经IM频道收发消息»] },
    express .user .permission .provider [.«随时删除已配IM频道»]]

-- 听记 · 链接标题和实际打开的反馈规则不同，不按标题替换目标
def paragraph_2658 : Clause :=
  clause 2658 "@2658" "78d23b905e129b61" [
    express .parties .effect .provider [.«包括上传管理转写生成标注声纹存储分享删除»],
    express .parties .priority .provider [.«听记生成处理依所称钉钉AI服务个人信息处理规则»]
      { required := [.«听记生成服务»] }
      (takesPriority := ["第2章第2项第8目"])]
    (needs := ["第2章第2项第8目", "原链接实际为听记反馈规则@AQWOR", "另由钉钉协议引出的同名规则@ADAIP"])

-- 录音 · 使用千问办公听记时，平台对应的效果为收上传手机或硬件录音转写生成纪要字幕翻译问答等返回
def paragraph_2765 : Clause :=
  clause 2765 "1" "2b10c1b43c9b41d6" [
    express .provider .effect .user [.«收上传手机或硬件录音转写生成纪要字幕翻译问答等返回»] { required := [.«使用千问办公听记»] },
    express .parties .possibility .provider [.«设备到应用可用蓝牙或同局域无线传输且限本地»],
    express .provider .duty .user [.«按反馈规则处理相关反馈»]
      { required := [.«反映转写纪要不准»] }]
    (needs := ["听记反馈规则@AQWOR"])

-- 硬件 · 绑定智能硬件且授权调用相机时，平台对应的效果为调相机扫码收序号型号固件蓝牙状态用于绑定激活连接状态管理
def paragraph_2986 : Clause :=
  clause 2986 "2" "3a7cad99b5a8184b" [
    express .provider .effect .user [.«调相机扫码收序号型号固件蓝牙状态用于绑定激活连接状态管理»]
      { required := [.«绑定智能硬件», .«授权调用相机»] },
    express .user .permission .provider [.«在我的设备解绑撤回相关授权»]]

-- 声纹 · 双方对应的效果为声纹属敏感个人信息
def paragraph_3124 : Clause :=
  clause 3124 "3" "5dd8b65dae78eabb" [
    express .parties .effect .provider [.«声纹属敏感个人信息»],
    express .user .duty .provider [.«主动开启»] { alternatives := [.«声纹识别», .«说话人标注»] },
    express .provider .duty .user [.«开启前单独征得同意并依声纹规则处理»]
      { alternatives := [.«声纹识别», .«说话人标注»] }]
    (needs := ["声纹服务规则@AQWOV"])

-- 他人 · 录制或上传录音或转写或标注或分享录音时，用户应事先取得全部相关当事人同意
def paragraph_3214 : Clause :=
  clause 3214 "4" "268b0389d2e45b06" [
    express .user .duty .provider [.«事先取得全部相关当事人同意»]
      { alternatives := [.«录制», .«上传录音», .«转写», .«标注», .«分享录音»] },
    express .user .liability .provider [.«自担相应法律责任»]
      { alternatives := [.«录制», .«上传录音», .«转写», .«标注», .«分享录音»] }]

-- 同步 · 使用千问办公听记时，平台对应的效果为默认双向同步热词声纹标注和修改
def paragraph_3300 : Clause :=
  clause 3300 "5" "6d58bbdab265ca07" [
    express .provider .effect .user [.«默认双向同步热词声纹标注和修改»] { required := [.«使用千问办公听记»] },
    express .parties .effect .provider [.«同一处理者内部处理不构成本政策第三方共享»] { required := [.«使用千问办公听记»] }]

-- 特别 · 排除明确开启听记时，平台不得处理听记相关信息
def paragraph_3460 : Clause :=
  clause 3460 "5@3460" "69ffc63c30f5e21d" [
    express .provider .ban .user [.«处理听记相关信息»] { excluded := [.«明确开启听记»] },
    express .provider .ban .user [.«处理听记相关信息»] { excluded := [.«听记单独授权»] },
    express .user .permission .provider [.«随时停用或撤回听记授权»]]

-- 外部 · 提供内容含第三方个人信息时，用户应确保取得合法授权
def paragraph_3529 : Clause :=
  clause 3529 "2.2.9" "3d274b1e8fae1139" [
    express .user .duty .provider [.«确保取得合法授权»] { required := [.«提供内容含第三方个人信息»] },
    express .user .advice .provider [.«注意保护个人信息»] { required := [.«分享办公生成产物»] },
    express .user .liability .provider [.«承担处理不当引发责任»] { required := [.«处理个人信息不当»] }]

-- 运行 · 平台对应的效果为收以下资料保安全稳定排障优化体验
def paragraph_3651 : Clause :=
  clause 3651 "@3651" "bd440091c8600dae" [
    express .provider .effect .user [.«收以下资料保安全稳定排障优化体验»]]

-- 设备 · 平台对应的效果为收设备型号系统浏览器版本分辨率语言
def paragraph_3684 : Clause :=
  clause 3684 "@3684" "be412f291e19f396" [
    express .provider .effect .user [.«收设备型号系统浏览器版本分辨率语言»]] (sources := [3651])

-- 日志 · 平台对应的效果为收IP时间操作错误日志性能
def paragraph_3724 : Clause :=
  clause 3724 "@3724" "41d392eb3b89305b" [
    express .provider .effect .user [.«收IP时间操作错误日志性能»]] (sources := [3651])

-- 位置 · 一般设备收集与听记地点标记例外分开
def paragraph_3757 : Clause :=
  clause 3757 "@3757" "133b883abce22371" [
    express .provider .effect .user [.«依IP推粗略位置»],
    express .provider .ban .user [.«收集精确地理位置»] { excluded := [.«录音地点标记等功能»] },
    express .provider .ban .user [.«收集精确地理位置»] { excluded := [.«定位单独同意»] },
    express .provider .effect .user [.«收精确位置仅区分录制地点»] { required := [.«录音地点标记等功能», .«定位单独同意»] },
    express .parties .effect .provider [.«其他功能不受影响»]
      { required := [.«关闭定位权限»] }] (sources := [3651])

-- 分析 · 平台对应的效果为收频次时长路径用于产品体验分析
def paragraph_3873 : Clause :=
  clause 3873 "@3873" "b2d4070d953d8da5" [
    express .provider .effect .user [.«收频次时长路径用于产品体验分析»]] (sources := [3651])

-- 营销 · 平台可能经站内邮件短信电话等营销
def paragraph_3919 : Clause :=
  clause 3919 "@3919" "843487e32040974e" [
    express .provider .possibility .user [.«经站内邮件短信电话等营销»],
    express .user .permission .provider [.«经通知退订营销»],
    express .provider .effect .user [.«继续发送必要服务通知»] { required := [.«已退订营销»] }]

-- 反馈 · 客服求助或提交反馈时，平台对应的效果为收联系描述截图等材料用于响应改进
def paragraph_4056 : Clause :=
  clause 4056 "@4056" "4e15ba66b1ef970d" [
    express .provider .effect .user [.«收联系描述截图等材料用于响应改进»] { alternatives := [.«客服求助», .«提交反馈»] }]

-- 组织 · 组织成员且组织委托时，平台对应的效果为限组织委托及实现功能必要处理成员个人信息
def paragraph_4128 : Clause :=
  clause 4128 "@4128" "a14aa4d034a07e1d" [
    express .provider .effect .user [.«限组织委托及实现功能必要处理成员个人信息»] { required := [.«组织成员», .«组织委托»] },
    express .parties .liability .provider [.«依法各担处理者或受托者责任»] { required := [.«组织成员»] },
    express .administrator .power .user [.«查看导出活动日志和统计含账号ID联系方式等»]
      { required := [.«使用期间», .«组织成员», .«实现功能必要»] },
    express .parties .effect .provider [.«平台自身处理适用本政策»],
    express .user .duty .provider [.«向组织核实政策»] { required := [.«组织作为处理者»] }] (needs := ["组织政策"])

-- 其他 · 以下列举符合法律时可有目的
def paragraph_4398 : Clause :=
  clause 4398 "@4398" "2b6b216e44173ca7" [] (reason := "以下列举符合法律时可有目的")

-- 安全 · 法律允许时，平台可能身份验证异常检测反诈风控
def paragraph_4428 : Clause :=
  clause 4428 "@4428" "90fcfe35f6c12315" [
    express .provider .possibility .user [.«身份验证异常检测反诈风控»]
      { required := [.«法律允许»] }] (sources := [4398])

-- 合规 · 法律允许时，平台可能履行规定义务配合监管调查
def paragraph_4455 : Clause :=
  clause 4455 "@4455" "8a5bee0d88c6f3ef" [
    express .provider .possibility .user [.«履行规定义务配合监管调查»]
      { required := [.«法律允许»] }] (sources := [4398])

-- 统计 · 法律允许且已去标识化时，平台可能内部统计研究
def paragraph_4482 : Clause :=
  clause 4482 "@4482" "5d31339864c7f9dd" [
    express .provider .possibility .user [.«内部统计研究»]
      { required := [.«法律允许», .«已去标识化»] }] (sources := [4398])

-- 用途 · 法律允许且用户同意时，平台可能其他合理用途
def paragraph_4508 : Clause :=
  clause 4508 "@4508" "ac77e232653c79b4" [
    express .provider .possibility .user [.«其他合理用途»]
      { required := [.«法律允许», .«用户同意»] }] (sources := [4398])

-- 转用 · 未载用途或改变原特定目的时，平台应事前征求明确同意
def paragraph_4524 : Clause :=
  clause 4524 "@4524" "2d055507412eee37" [
    express .provider .duty .user [.«事前征求明确同意»] { alternatives := [.«未载用途», .«改变原特定目的»] }]

-- 权限 · 平台可能申请移动系统权限
def paragraph_4581 : Clause :=
  clause 4581 "@4581" "9ece75568bce9478" [
    express .provider .possibility .user [.«申请移动系统权限»],
    express .provider .ban .user [.«默认开启系统权限»],
    express .provider .ban .user [.«使用系统权限»] { excluded := [.«明示授权»] },
    express .provider .ban .user [.«使用系统权限»] { excluded := [.«实现对应功能»] },
    express .user .permission .provider [.«设备设置中开关权限»],
    express .provider .duty .user [.«停止收集对应权限信息»] { required := [.«已撤回权限»] },
    express .parties .effect .provider [.«不影响先前授权处理»]
      { required := [.«已撤回权限»] }]
    (needs := ["权限清单@AQWOA"])

-- 优化 · 将政策或法律另有规定并经单独同意分作整组和仅后项两读，排除禁止不推定获准
def paragraph_4749 : Clause :=
  clause 4749 "@4749" "7e4a8b2a8381e276" [
    express .provider .ban .user [.«以用户数据训练模型或改进优化自身产品服务»]
      { excluded := [.«政策另定», .«法律另定»] } (reading := .exceptionNeedsSeparate),
    express .provider .ban .user [.«以用户数据训练模型或改进优化自身产品服务»]
      { excluded := [.«优化单独同意»] } (reading := .exceptionNeedsSeparate),
    express .provider .ban .user [.«以用户数据训练模型或改进优化自身产品服务»]
      { excluded := [.«政策另定», .«法律另定»] } (reading := .policyIndependent),
    express .provider .ban .user [.«以用户数据训练模型或改进优化自身产品服务»]
      { excluded := [.«政策另定», .«优化单独同意»] } (reading := .policyIndependent)]

-- 技术 · 使用服务时，平台对应的效果为设备上存Cookie保运行改体验
def paragraph_4837 : Clause :=
  clause 4837 "@4837" "9ccc3ec3f6bba294" [
    express .provider .effect .user [.«设备上存Cookie保运行改体验»] { required := [.«使用服务»] }]

-- 必要 · 双方对应的效果为必要Cookie维护登录认证无法关闭
def paragraph_4928 : Clause :=
  clause 4928 "@4928" "bac9306bf91de4d1" [
    express .parties .effect .provider [.«必要Cookie维护登录认证无法关闭»]] (sources := [4837])

-- 功能 · 平台对应的效果为功能Cookie记语言主题等偏好
def paragraph_4968 : Clause :=
  clause 4968 "@4968" "36b431053ff97a90" [
    express .provider .effect .user [.«功能Cookie记语言主题等偏好»]] (sources := [4837])

-- 分析 · 平台对应的效果为分析Cookie了解使用性能用于优化改进
def paragraph_5006 : Clause :=
  clause 5006 "@5006" "a6b5dd9edaa835a9" [
    express .provider .effect .user [.«分析Cookie了解使用性能用于优化改进»]] (sources := [4837])

-- 广告 · 平台不得使用广告Cookie
def paragraph_5045 : Clause :=
  clause 5045 "@5045" "3b988c853b7c981c" [
    express .provider .ban .user [.«使用广告Cookie»]]

-- 指纹 · 排除安全风控场景时，平台不得使用设备指纹
def paragraph_5070 : Clause :=
  clause 5070 "@5070" "e2a1f1b205bda744" [
    express .provider .ban .user [.«使用设备指纹»] { excluded := [.«安全风控场景»] },
    express .provider .effect .user [.«设备指纹用于识别异常登录防欺诈»] { required := [.«安全风控场景»] },
    express .provider .ban .user [.«以设备指纹画像或跟踪广告»]]

-- 管理 · 用户可经浏览器拒绝或清除Cookie
def paragraph_5133 : Clause :=
  clause 5133 "@5133" "a89125188a10cad1" [
    express .user .permission .provider [.«经浏览器拒绝或清除Cookie»],
    express .user .possibility .provider [.«部分功能受影响»] { required := [.«拒绝或清除Cookie»] }]

-- 受托 · 平台可能委托关联供应伙伴代履行职能
def paragraph_5229 : Clause :=
  clause 5229 "@5229" "1d35291ad8fc9406" [
    express .provider .possibility .user [.«委托关联供应伙伴代履行职能»],
    express .provider .duty .user [.«只为声明的合法正当必要特定明确目的委托且协议禁超范围»] { required := [.«发生委托»] },
    express .external .duty .provider [.«仅接触履职必要信息»] { required := [.«作为受托方»] },
    express .external .duty .user [.«单独征得同意»] { required := [.«用于未委托用途»] }]

-- 基础 · 平台对应的效果为委托云与基础模型方处理部分个人信息
def paragraph_5427 : Clause :=
  clause 5427 "@5427" "376f6a14a6c6f59b" [
    express .provider .effect .user [.«委托云与基础模型方处理部分个人信息»],
    express .external .duty .provider [.«仅在提供基础设施计算资源模型能力必要范围处理»]
      { required := [.«云或模型受托处理»] }] (sources := [5229])

-- 销售 · 平台对应的效果为委托销售支持按需提供售前中后服务
def paragraph_5528 : Clause :=
  clause 5528 "@5528" "6358959211dfc368" [
    express .provider .effect .user [.«委托销售支持按需提供售前中后服务»]] (sources := [5229])

-- 支付 · 完成订单支付时，平台对应的效果为给支付方账号订单付款账户及其他必要信息
def paragraph_5605 : Clause :=
  clause 5605 "@5605" "d45530c34935eb7e" [
    express .provider .effect .user [.«给支付方账号订单付款账户及其他必要信息»]
      { required := [.«完成订单支付»] }] (sources := [5229])

-- 共享 · 排除明确同意或强制性要求或关联必要共享或授权SDK或受保护协议约束的政策目的合作共享时，平台不得与第三方共享个人信息
def paragraph_5679 : Clause :=
  clause 5679 "@5679" "94e06ef386c4ea97" [
    express .provider .ban .user [.«与第三方共享个人信息»]
      { excluded := [.«明确同意», .«强制性要求», .«关联必要共享», .«授权SDK», .«受保护协议约束的政策目的合作共享»] }]

-- 许可 · 明确同意时，双方对应的效果为属共享例外
def paragraph_5706 : Clause :=
  clause 5706 "@5706" "c01c6f973e7eb090" [
    express .parties .effect .provider [.«属共享例外»] { required := [.«明确同意»] }] (sources := [5679])

-- 强制 · 强制性要求时，双方对应的效果为属共享例外
def paragraph_5718 : Clause :=
  clause 5718 "@5718" "5b5620596df2e83f" [
    express .parties .effect .provider [.«属共享例外»] { required := [.«强制性要求»] }] (sources := [5679])

-- 订阅 · 经阿里云购买适用订阅时，平台对应的效果为必要范围向阿里云共享账单套餐及积分明细并收交易订单
def paragraph_5746 : Clause :=
  clause 5746 "@5746" "8e3193698ee05bbf" [
    express .provider .effect .user [.«必要范围向阿里云共享账单套餐及积分明细并收交易订单»] { required := [.«经阿里云购买适用订阅»] },
    express .parties .effect .provider [.«属共享例外»] { required := [.«关联必要共享»] }] (sources := [5679])

-- 嵌入 · 平台对应的效果为嵌授权伙伴SDK等
def paragraph_5894 : Clause :=
  clause 5894 "@5894" "19e09b441afc2166" [
    express .provider .effect .user [.«嵌授权伙伴SDK等»],
    express .external .possibility .provider [.«采硬件系统设备标识网络日志等信息»]
      { required := [.«授权SDK»] }] (sources := [5679])
    (needs := ["第三方SDK清单@AQWOK"])

-- 伙伴 · 与授权伙伴共享时，平台应限本政策目的及严格保护协议
def paragraph_6108 : Clause :=
  clause 6108 "@6108" "906780d6e934ccf7" [
    express .provider .duty .user [.«限本政策目的及严格保护协议»]
      { required := [.«与授权伙伴共享»] }] (sources := [5679])

-- 转让 · 排除明确同意或依法规定或合并收购资产转让等交易时，平台不得向第三方转让个人信息
def paragraph_6155 : Clause :=
  clause 6155 "@6155" "bbd69bf4296c98ec" [
    express .provider .ban .user [.«向第三方转让个人信息»] { excluded := [.«明确同意», .«依法规定», .«合并收购资产转让等交易»] }]

-- 同意 · 明确同意时，双方对应的效果为属转让例外
def paragraph_6179 : Clause :=
  clause 6179 "@6179" "c01c6f973e7eb090" [
    express .parties .effect .provider [.«属转让例外»] { required := [.«明确同意»] }] (sources := [6155])

-- 法律 · 依法规定时，双方对应的效果为属转让例外
def paragraph_6191 : Clause :=
  clause 6191 "@6191" "f261a7fd53017a60" [
    express .parties .effect .provider [.«属转让例外»] { required := [.«依法规定»] }] (sources := [6155])

-- 重组 · 合并收购资产转让等交易且涉及个人信息转移时，平台应要求新持有人继续受政策约束
def paragraph_6204 : Clause :=
  clause 6204 "@6204" "bcc30486fb1d45b6" [
    express .provider .duty .user [.«要求新持有人继续受政策约束»] { required := [.«合并收购资产转让等交易», .«涉及个人信息转移»] },
    express .provider .duty .user [.«重新征求同意»]
      { required := [.«合并收购资产转让等交易», .«涉及个人信息转移»],
        excluded := [.«新持有人受政策约束»] }] (sources := [6155])

-- 公开 · 排除明确同意或强制性要求时，平台不得公开披露个人信息
def paragraph_6277 : Clause :=
  clause 6277 "@6277" "a38377b8ccf66d44" [
    express .provider .ban .user [.«公开披露个人信息»] { excluded := [.«明确同意», .«强制性要求»] }]

-- 同意 · 明确同意时，双方对应的效果为属公开披露例外
def paragraph_6298 : Clause :=
  clause 6298 "@6298" "c01c6f973e7eb090" [
    express .parties .effect .provider [.«属公开披露例外»] { required := [.«明确同意»] }] (sources := [6277])

-- 强制 · 强制性要求时，双方对应的效果为属公开披露例外
def paragraph_6310 : Clause :=
  clause 6310 "@6310" "84241c6e58048588" [
    express .parties .effect .provider [.«属公开披露例外»] { required := [.«强制性要求»] }] (sources := [6277])

-- 商用 · 商业目的时，平台不得公开披露个人信息
def paragraph_6338 : Clause :=
  clause 6338 "@6338" "3340b41fa9ba78a8" [
    express .provider .ban .user [.«公开披露个人信息»] { required := [.«商业目的»] }]

-- 存储 · 境内收集产生时，平台应境内存储
def paragraph_6387 : Clause :=
  clause 6387 "@6387" "d4f755145813173a" [
    express .provider .duty .user [.«境内存储»] { required := [.«境内收集产生»] },
    express .provider .duty .user [.«依法履行安全评估等法定程序足够保护»] { required := [.«未来业务确需出境»] }]

-- 期限 · 排除法律或监管另有要求时，平台应仅在实现所述目的必要最短期保留
def paragraph_6512 : Clause :=
  clause 6512 "@6512" "4882c51de7b537d7" [
    express .provider .duty .user [.«仅在实现所述目的必要最短期保留»] { excluded := [.«法律或监管另有要求»] },
    express .parties .priority .provider [.«依法律监管另定»]
      { required := [.«法律或监管另有要求»] }
      (takesPriority := ["第5章第2项"])]
    (needs := ["第5章第2项"])

-- 考量 · 平台对应的效果为通常取所列较长期限
def paragraph_6568 : Clause :=
  clause 6568 "@6568" "2f6559f3858789ad" [
    express .provider .effect .user [.«通常取所列较长期限»]]

-- 服务 · 双方对应的效果为因素含完成服务目的所需
def paragraph_6598 : Clause :=
  clause 6598 "5.2(1)" "966a811f37a52119" [
    express .parties .effect .provider [.«因素含完成服务目的所需»]] (sources := [6568])

-- 安全 · 双方对应的效果为因素含交易投诉争议防风险保安全所需
def paragraph_6618 : Clause :=
  clause 6618 "5.2(2)" "f8c4f02c05864eda" [
    express .parties .effect .provider [.«因素含交易投诉争议防风险保安全所需»]] (sources := [6568])

-- 法定 · 双方对应的效果为因素含强制保存期
def paragraph_6653 : Clause :=
  clause 6653 "5.2(3)" "06b7a1caadf47393" [
    express .parties .effect .provider [.«因素含强制保存期»]] (sources := [6568])

-- 审计 · 双方对应的效果为因素含审计监管诉讼举证合规所需
def paragraph_6671 : Clause :=
  clause 6671 "5.2(4)" "62ee0e630f6d06c7" [
    express .parties .effect .provider [.«因素含审计监管诉讼举证合规所需»]] (sources := [6568])

-- 删除 · 超出保存期限时，平台应删除或匿名化个人信息
def paragraph_6697 : Clause :=
  clause 6697 "@6697" "4055e23a93881e2d" [
    express .provider .duty .user [.«删除或匿名化个人信息»] { required := [.«超出保存期限»] },
    express .provider .possibility .user [.«不立即从备份删除»]
      { required := [.«超出保存期限»],
        alternatives := [.«技术限制», .«备份替换周期», .«法律义务»] },
    express .provider .duty .user [.«采取必要措施限制处理»] { required := [.«备份未立即清除»] }]

-- 措施 · 下列为非穷尽的个人信息安全保障措施
def paragraph_6795 : Clause :=
  clause 6795 "@6795" "653bb6081a73ac23" [] (reason := "下列为非穷尽的个人信息安全保障措施")

-- 技术 · 平台对应的效果为加密传存访问控制安全审计防泄篡失
def paragraph_6821 : Clause :=
  clause 6821 "@6821" "c4ace01ed0f29d32" [
    express .provider .effect .user [.«加密传存访问控制安全审计防泄篡失»]] (sources := [6795])

-- 管理 · 平台对应的效果为制度最小权限定期培训评估
def paragraph_6881 : Clause :=
  clause 6881 "@6881" "360f9a1b206b5dc1" [
    express .provider .effect .user [.«制度最小权限定期培训评估»]] (sources := [6795])

-- 物理 · 平台对应的效果为门禁监控环境控制
def paragraph_6926 : Clause :=
  clause 6926 "@6926" "08ea4c971abac9ba" [
    express .provider .effect .user [.«门禁监控环境控制»]] (sources := [6795])

-- 应急 · 平台对应的效果为制定安全应急预案
def paragraph_6964 : Clause :=
  clause 6964 "@6964" "b2d9dd59f6fac151" [
    express .provider .effect .user [.«制定安全应急预案»],
    express .provider .duty .user [.«及时通知补救»] { required := [.«安全事件»] }] (sources := [6795])

-- 事件 · 个人信息安全事件时，平台应依法及时告知基本情况影响处置建议和补救、按监管要求上报
def paragraph_7021 : Clause :=
  clause 7021 "@7021" "047b27da8c146966" [
    express .provider .duty .user [.«依法及时告知基本情况影响处置建议和补救», .«按监管要求上报»]
      { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«站内邮件短信等通知»]
      { required := [.«个人信息安全事件»],
        excluded := [.«难逐一告知»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难逐一告知»] }]

-- 权利 · 以下依所引个保法等列权利
def paragraph_7199 : Clause :=
  clause 7199 "@7199" "33d8b52d20a12fde" [] (needs := ["个人信息保护法"]) (reason := "以下依所引个保法等列权利")

-- 查阅 · 用户可账户设置查个人资料对话云盘等
def paragraph_7242 : Clause :=
  clause 7242 "@7242" "a66a6f577519c036" [
    express .user .permission .provider [.«账户设置查个人资料对话云盘等»]]

-- 更正 · 个人信息有误时，用户可经账户设置自行改或联系更正
def paragraph_7288 : Clause :=
  clause 7288 "@7288" "9bb8d9739072d594" [
    express .user .permission .provider [.«经账户设置自行改或联系更正»]
      { required := [.«个人信息有误»] }]
    (needs := ["第九章"])

-- 删除 · 已实现或无法实现或不再必要或停止产品服务或保存期届满或已撤回同意或违反法律法规或约定处理或其他法定情形时，用户可请求删除本人信息
def paragraph_7359 : Clause :=
  clause 7359 "@7359" "3c507739e4bcf835" [
    express .user .claim .provider [.«删除本人信息»]
      { alternatives := [.«已实现或无法实现或不再必要», .«停止产品服务», .«保存期届满», .«已撤回同意», .«违反法律法规或约定处理», .«其他法定情形»] }]

-- 目的 · 已实现或无法实现或不再必要时，双方对应的效果为属删除事由
def paragraph_7383 : Clause :=
  clause 7383 "@7383" "3170c40acd1f0ad4" [
    express .parties .effect .provider [.«属删除事由»]
      { required := [.«已实现或无法实现或不再必要»] }] (sources := [7359])

-- 停止 · 停止产品服务或保存期届满时，双方对应的效果为属删除事由
def paragraph_7412 : Clause :=
  clause 7412 "@7412" "2f4b0c7b6bff820c" [
    express .parties .effect .provider [.«属删除事由»]
      { alternatives := [.«停止产品服务», .«保存期届满»] }] (sources := [7359])

-- 撤回 · 已撤回同意时，双方对应的效果为属删除事由
def paragraph_7438 : Clause :=
  clause 7438 "@7438" "97b994fcb21cf1c1" [
    express .parties .effect .provider [.«属删除事由»] { required := [.«已撤回同意»] }] (sources := [7359])

-- 违规 · 违反法律法规或约定处理时，双方对应的效果为属删除事由
def paragraph_7447 : Clause :=
  clause 7447 "@7447" "76fa9e33061ef8f1" [
    express .parties .effect .provider [.«属删除事由»]
      { required := [.«违反法律法规或约定处理»] }] (sources := [7359])

-- 法律 · 其他法定情形时，双方对应的效果为属删除事由
def paragraph_7474 : Clause :=
  clause 7474 "@7474" "1dac8acc15e6f621" [
    express .parties .effect .provider [.«属删除事由»] { required := [.«其他法定情形»] }] (sources := [7359])

-- 自助 · 用户可自删对话文件等、注销账号删除全部个人信息
def paragraph_7492 : Clause :=
  clause 7492 "@7492" "d9d41fc1128ba9a7" [
    express .user .permission .provider [.«自删对话文件等», .«注销账号删除全部个人信息»]]

-- 撤销 · 同意为处理依据时，用户可随时用关闭按钮撤回
def paragraph_7549 : Clause :=
  clause 7549 "@7549" "bf1bfb2d206129d1" [
    express .user .permission .provider [.«随时用关闭按钮撤回»] { required := [.«同意为处理依据»] },
    express .parties .effect .provider [.«先前基于同意处理有效性不受影响»] { required := [.«已撤回同意»] },
    express .user .permission .provider [.«解除关联撤回听记授权»] { required := [.«听记已关联»] },
    express .provider .duty .user [.«停止新数据同步»] { required := [.«已解除听记关联»] }]

-- 注销 · 用户可随时申请注销千问办公
def paragraph_7681 : Clause :=
  clause 7681 "@7681" "7ffe2557312a6404" [
    express .user .permission .provider [.«随时申请注销千问办公»],
    express .provider .duty .user [.«停服并依法删除或匿名化»] { required := [.«已注销千问办公»] },
    express .parties .effect .provider [.«不导致钉钉注销»] { required := [.«已注销千问办公»] },
    express .parties .effect .provider [.«听记等依赖功能不可用»] { required := [.«仅注销钉钉»] }]

-- 数据 · 已注销千问办公时，双方对应的效果为注销不可逆且全部数据无法恢复
def paragraph_7807 : Clause :=
  clause 7807 "@7807" "af8aa23cc18c9586" [
    express .parties .effect .provider [.«注销不可逆且全部数据无法恢复»] { required := [.«已注销千问办公»] },
    express .user .advice .provider [.«注销前备份»]]

-- 副本 · 用户可请求索取个人信息副本
def paragraph_7864 : Clause :=
  clause 7864 "@7864" "9c40319274255f8a" [
    express .user .claim .provider [.«索取个人信息副本»],
    express .user .advice .provider [.«通过第九章渠道申请»],
    express .provider .duty .user [.«在核验后十五个工作日内提供副本»]
      { required := [.«申请副本», .«已核实身份»] }]
    (needs := ["第九章"])

-- 解释 · 用户可请求解释处理规则
def paragraph_7939 : Clause :=
  clause 7939 "@7939" "78ccdf3ddd87ff83" [
    express .user .claim .provider [.«解释处理规则»],
    express .user .advice .provider [.«通过第九章联系»]]

-- 投诉 · 认为个人信息处理侵权时，用户可经数据隐私邮箱或监管投诉
def paragraph_7995 : Clause :=
  clause 7995 "@7995" "01a53db5f0650a32" [
    express .user .permission .provider [.«经数据隐私邮箱或监管投诉»] { required := [.«认为个人信息处理侵权»] }]

-- 未成年 · 双方对应的效果为主要面向成年人
def paragraph_8091 : Clause :=
  clause 8091 "@8091" "6809c9d19808dee1" [
    express .parties .effect .provider [.«主要面向成年人»],
    express .provider .ban .user [.«故意收集不满十四岁未成年人个人信息»]]

-- 监护 · 已满十四未满十八时，未成年人应监护陪读同意后使用
def paragraph_8128 : Clause :=
  clause 8128 "@8128" "88345b7f4e5f2257" [
    express .minor .duty .provider [.«监护陪读同意后使用»] { required := [.«已满十四未满十八»] },
    express .guardian .duty .provider [.«履行监护指导安全合理使用»] { required := [.«已满十四未满十八»] }]

-- 发现 · 发现未获监护同意收集不满十四岁资料时，平台应尽快删除
def paragraph_8218 : Clause :=
  clause 8218 "@8218" "be2106b361aa9fbb" [
    express .provider .duty .user [.«尽快删除»] { required := [.«发现未获监护同意收集不满十四岁资料»] }]

-- 咨询 · 对被监护人资料有疑问时，监护人被建议依第九章联系
def paragraph_8269 : Clause :=
  clause 8269 "@8269" "82592e2bb127fd5a" [
    express .guardian .advice .provider [.«依第九章联系»] { required := [.«对被监护人资料有疑问»] }]

-- 变更 · 平台可能适时修订政策
def paragraph_8337 : Clause :=
  clause 8337 "@8337" "8d22281b7cf26f08" [
    express .provider .possibility .user [.«适时修订政策»],
    express .provider .duty .user [.«以下述方式通知»] { required := [.«政策变更»] }]

-- 提示 · 政策变更时，平台应产品内弹窗公告等提示查看
def paragraph_8373 : Clause :=
  clause 8373 "@8373" "41afab331d364a97" [
    express .provider .duty .user [.«产品内弹窗公告等提示查看»] { required := [.«政策变更»] }] (sources := [8337])

-- 重大 · 重大变更时，平台应重新征求同意
def paragraph_8401 : Clause :=
  clause 8401 "@8401" "aeced33c89f1e49e" [
    express .provider .duty .user [.«重新征求同意»] { required := [.«重大变更»] }] (sources := [8337])

-- 标准 · 非穷尽列举重大变更
def paragraph_8423 : Clause :=
  clause 8423 "@8423" "546da14e4670017d" [] (reason := "非穷尽列举重大变更")

-- 主体 · 处理者名称姓名和联系方式变化时，双方对应的效果为属重大变更
def paragraph_8435 : Clause :=
  clause 8435 "@8435" "16d0e128e7203119" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«处理者名称姓名和联系方式变化»] }] (sources := [8423])

-- 处理 · 处理目的方式信息种类变化时，双方对应的效果为属重大变更
def paragraph_8462 : Clause :=
  clause 8462 "@8462" "00b6a9616559a5b6" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«处理目的方式信息种类变化»] }] (sources := [8423])

-- 行权 · 行权方式程序变化时，双方对应的效果为属重大变更
def paragraph_8494 : Clause :=
  clause 8494 "@8494" "0708b5ca9f69dd66" [
    express .parties .effect .provider [.«属重大变更»] { required := [.«行权方式程序变化»] }] (sources := [8423])

-- 境外 · 境外提供范围方式变化时，双方对应的效果为属重大变更
def paragraph_8514 : Clause :=
  clause 8514 "@8514" "174c3b975db52cbe" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«境外提供范围方式变化»] }] (sources := [8423])

-- 影响 · 其他可能重大影响权益事项时，双方对应的效果为属重大变更
def paragraph_8537 : Clause :=
  clause 8537 "@8537" "f0506defd1f0046c" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«其他可能重大影响权益事项»] }] (sources := [8423])

-- 继续 · 政策更新后继续使用时，用户对应的效果为表示同意更新
def paragraph_8559 : Clause :=
  clause 8559 "@8559" "e88715e57f92e330" [
    express .user .effect .provider [.«表示同意更新»] { required := [.«政策更新后继续使用»] }]

-- 联系 · 用户被建议经以下方式咨询建议
def paragraph_8601 : Clause :=
  clause 8601 "@8601" "6f8abecb0be37e23" [
    express .user .advice .provider [.«经以下方式咨询建议»]]

-- 邮箱 · 双方对应的效果为提供钉钉数据隐私邮箱
def paragraph_8644 : Clause :=
  clause 8644 "@8644" "5a10379c425b1a05" [
    express .parties .effect .provider [.«提供钉钉数据隐私邮箱»]] (sources := [8601])

-- 地址 · 双方对应的效果为提供杭州余杭联系地址
def paragraph_8684 : Clause :=
  clause 8684 "@8684" "81f0fbd46a134d3f" [
    express .parties .effect .provider [.«提供杭州余杭联系地址»]] (sources := [8601])

-- 负责人 · 用户可经上述邮箱联系负责人
def paragraph_8730 : Clause :=
  clause 8730 "@8730" "0ec5485c6742a662" [
    express .user .permission .provider [.«经上述邮箱联系负责人»]] (sources := [8601, 8644])

-- 响应 · 收到请求，排除合理原因无法按期完成时，平台应收到请求后十五工作日内响应
def paragraph_8753 : Clause :=
  clause 8753 "@8753" "1636aac1eb9d3825" [
    express .provider .duty .user [.«收到请求后十五工作日内响应»]
      { required := [.«收到请求»],
        excluded := [.«合理原因无法按期完成»] },
    express .provider .duty .user [.«说明情况并适当延长响应期限»] { required := [.«收到请求», .«合理原因无法按期完成»] }]

-- 救济 · 不满意答复时，用户可向有权法院起诉或网信及主管部门投诉
def paragraph_8813 : Clause :=
  clause 8813 "@8813" "450f3fb0dbc20d47" [
    express .user .permission .provider [.«向有权法院起诉或网信及主管部门投诉»] { required := [.«不满意答复»] }]

def agreement : Agreement where
  version := "alibaba-qwenwork-privacy-cn-47bc2bbf42ad9823"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司"
  clauses := [
    paragraph_53, paragraph_150, paragraph_272, paragraph_427,
    paragraph_594, paragraph_652, paragraph_765, paragraph_847,
    paragraph_919, paragraph_1014, paragraph_1064, paragraph_1193,
    paragraph_1267, paragraph_1448, paragraph_1588, paragraph_1679,
    paragraph_1865, paragraph_1958, paragraph_2041, paragraph_2096,
    paragraph_2154, paragraph_2213, paragraph_2310, paragraph_2500,
    paragraph_2658, paragraph_2765, paragraph_2986, paragraph_3124,
    paragraph_3214, paragraph_3300, paragraph_3460, paragraph_3529,
    paragraph_3651, paragraph_3684, paragraph_3724, paragraph_3757,
    paragraph_3873, paragraph_3919, paragraph_4056, paragraph_4128,
    paragraph_4398, paragraph_4428, paragraph_4455, paragraph_4482,
    paragraph_4508, paragraph_4524, paragraph_4581, paragraph_4749,
    paragraph_4837, paragraph_4928, paragraph_4968, paragraph_5006,
    paragraph_5045, paragraph_5070, paragraph_5133, paragraph_5229,
    paragraph_5427, paragraph_5528, paragraph_5605, paragraph_5679,
    paragraph_5706, paragraph_5718, paragraph_5746, paragraph_5894,
    paragraph_6108, paragraph_6155, paragraph_6179, paragraph_6191,
    paragraph_6204, paragraph_6277, paragraph_6298, paragraph_6310,
    paragraph_6338, paragraph_6387, paragraph_6512, paragraph_6568,
    paragraph_6598, paragraph_6618, paragraph_6653, paragraph_6671,
    paragraph_6697, paragraph_6795, paragraph_6821, paragraph_6881,
    paragraph_6926, paragraph_6964, paragraph_7021, paragraph_7199,
    paragraph_7242, paragraph_7288, paragraph_7359, paragraph_7383,
    paragraph_7412, paragraph_7438, paragraph_7447, paragraph_7474,
    paragraph_7492, paragraph_7549, paragraph_7681, paragraph_7807,
    paragraph_7864, paragraph_7939, paragraph_7995, paragraph_8091,
    paragraph_8128, paragraph_8218, paragraph_8269, paragraph_8337,
    paragraph_8373, paragraph_8401, paragraph_8423, paragraph_8435,
    paragraph_8462, paragraph_8494, paragraph_8514, paragraph_8537,
    paragraph_8559, paragraph_8601, paragraph_8644, paragraph_8684,
    paragraph_8730, paragraph_8753, paragraph_8813]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
