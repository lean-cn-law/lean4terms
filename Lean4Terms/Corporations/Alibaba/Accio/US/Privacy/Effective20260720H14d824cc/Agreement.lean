import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc

open Lean4Terms.Agreements

-- 注意 · 以下按所处地区区分
def paragraph_87 : Clause :=
  clause 87 "@87" "4ced86a0426f95e8" [] (reason := "以下按所处地区区分")

-- 范围 · 双方对应的效果为仅适用中国大陆以外用户
def paragraph_93 : Clause :=
  clause 93 "@93" "99e81bfd329c61ce" [
    express .parties .effect .provider [.«仅适用中国大陆以外用户»]]

-- 大陆 · 用户在中国大陆时，双方对应的效果为本政策不适用
def paragraph_172 : Clause :=
  clause 172 "@172" "20291c96e72483e2" [
    express .parties .effect .provider [.«本政策不适用»] { required := [.«用户在中国大陆»] },
    express .user .advice .provider [.«查阅大陆适用隐私政策»]
      { required := [.«用户在中国大陆»] }]
    (needs := ["链接所见境内隐私版本@ADXPZ"])

-- 主体 · 双方对应的效果为全球科技及关联方为企业采购运营等提供智能服务
def paragraph_344 : Clause :=
  clause 344 "@344" "201d1411a958e68c" [
    express .parties .effect .provider [.«全球科技及关联方为企业采购运营等提供智能服务»]]

-- 说明 · 介绍与服务交互中的个人信息处理
def paragraph_674 : Clause :=
  clause 674 "@674" "51801e29aa1403a1" [] (reason := "介绍与服务交互中的个人信息处理")

-- 地域 · 双方对应的效果为美国第十一节欧英十二节巴西十三节韩国十四节分别补充
def paragraph_850 : Clause :=
  clause 850 "@850" "6f7f31bab89b77fb" [
    express .parties .effect .provider [.«美国第十一节欧英十二节巴西十三节韩国十四节分别补充»]]

-- 委托 · 代其他公司受托处理时，双方对应的效果为本政策不适用改由委托公司控制并依其隐私条款
def paragraph_1371 : Clause :=
  clause 1371 "@1371" "397e3fe49c2d73ce" [
    express .parties .effect .provider [.«本政策不适用改由委托公司控制并依其隐私条款»]
      { required := [.«代其他公司受托处理»] }]
    (needs := ["委托方政策"])

-- 收集 · 个人信息类别如下
def paragraph_1678 : Clause :=
  clause 1678 "@1678" "314ba64f0c9467bb" [] (reason := "个人信息类别如下")

-- 直接 · 开户或联系时直接取得的信息
def paragraph_1816 : Clause :=
  clause 1816 "@1816" "1be359a05fb1f35b" [] (reason := "开户或联系时直接取得的信息")

-- 账户 · 创建账户时，平台对应的效果为收用户名联系凭据等标识
def paragraph_1942 : Clause :=
  clause 1942 "@1942" "34ed4da82e8088c3" [
    express .provider .effect .user [.«收用户名联系凭据等标识»] { required := [.«创建账户»] }] (sources := [1816])

-- 输入 · 使用服务时，平台对应的效果为收输入文件图片语音反馈及响应行动输出中的个人信息
def paragraph_2144 : Clause :=
  clause 2144 "@2144" "450e37b01e4cf1c3" [
    express .provider .effect .user [.«收输入文件图片语音反馈及响应行动输出中的个人信息»] { required := [.«使用服务»] },
    express .parties .effect .provider [.«输入可来自本人或所选集成应用»]] (sources := [1816])

-- 沟通 · 联系平台时，平台对应的效果为收姓名联系消息内容
def paragraph_2575 : Clause :=
  clause 2575 "@2575" "ec0a82b6ccf97115" [
    express .provider .effect .user [.«收姓名联系消息内容»] { required := [.«联系平台»] }] (sources := [1816])

-- 付款 · 购买产品服务时，平台可能收支付信息
def paragraph_2748 : Clause :=
  clause 2748 "@2748" "e4dd12d1c6316f93" [
    express .provider .possibility .user [.«收支付信息»] { required := [.«购买产品服务»] }] (sources := [1816])

-- 其他 · 提供其他信息时，平台对应的效果为收活动调查等所供可能含个人的信息
def paragraph_2896 : Clause :=
  clause 2896 "@2896" "130716ae30554b46" [
    express .provider .effect .user [.«收活动调查等所供可能含个人的信息»]
      { required := [.«提供其他信息»] }] (sources := [1816])

-- 设备 · 平台可能请求访问本地照片视频等、接收主动提供内容
def paragraph_3092 : Clause :=
  clause 3092 "@3092" "5b0feaa4435aece5" [
    express .provider .possibility .user [.«请求访问本地照片视频等», .«接收主动提供内容»],
    express .provider .possibility .user [.«需访问麦克风»] { required := [.«使用录音»] }] (sources := [1816])

-- 自动 · 访问使用交互时自动获取技术信息
def paragraph_3459 : Clause :=
  clause 3459 "@3459" "515dfde080ce9ebe" [] (reason := "访问使用交互时自动获取技术信息")

-- 连接 · 访问使用交互时，平台对应的效果为收设备名系统标识浏览器地址等依设备与设置而异
def paragraph_3628 : Clause :=
  clause 3628 "@3628" "492264117da0a828" [
    express .provider .effect .user [.«收设备名系统标识浏览器地址等依设备与设置而异»]
      { required := [.«访问使用交互»] }] (sources := [3459])

-- 日志 · 使用服务时，平台对应的效果为收请求时间功能及交互日志
def paragraph_3944 : Clause :=
  clause 3944 "@3944" "26b899bd85c18848" [
    express .provider .effect .user [.«收请求时间功能及交互日志»] { required := [.«使用服务»] }] (sources := [3459])

-- 活动 · 使用服务时，平台对应的效果为自动收页面搜索内容操作时间时长等
def paragraph_4189 : Clause :=
  clause 4189 "@4189" "72b22e50b67e9b46" [
    express .provider .effect .user [.«自动收页面搜索内容操作时间时长等»]
      { required := [.«使用服务»] }] (sources := [3459])

-- 技术 · 平台可能与服务商用Cookie等识别分析优化个性化营销
def paragraph_4473 : Clause :=
  clause 4473 "@4473" "07e33c7553815deb" [
    express .provider .possibility .user [.«与服务商用Cookie等识别分析优化个性化营销»],
    express .user .advice .provider [.«查阅Cookie政策»]] (sources := [3459])
    (needs := ["AccioCookie政策@ADXPCK"])

-- 外部 · 使用中涉及其他提供者时可能接收下列数据
def paragraph_5040 : Clause :=
  clause 5040 "@5040" "39e1e1aaeac62f27" [] (reason := "使用中涉及其他提供者时可能接收下列数据")

-- 账户 · 第三方开户登录或与社媒页面互动时，平台可能依权限从外部取得登录联系资料
def paragraph_5218 : Clause :=
  clause 5218 "@5218" "b24e00f9b5730279" [
    express .provider .possibility .user [.«依权限从外部取得登录联系资料»]
      { alternatives := [.«第三方开户登录», .«与社媒页面互动»] },
    express .provider .possibility .user [.«从社媒收汇总活动分析»]] (sources := [5040])

-- 验证 · 尽调需要或验证需要或识客需要时，平台可能经验证方收联系信息
def paragraph_5721 : Clause :=
  clause 5721 "@5721" "3af3509635aac337" [
    express .provider .possibility .user [.«经验证方收联系信息»]
      { alternatives := [.«尽调需要», .«验证需要», .«识客需要»] }] (sources := [5040])

-- 评价 · 选择参加第三方评价时，平台可能经第三方收评级个人信息
def paragraph_5972 : Clause :=
  clause 5972 "@5972" "6991b24bb85685c7" [
    express .provider .possibility .user [.«经第三方收评级个人信息»]
      { required := [.«选择参加第三方评价»] }] (sources := [5040])

-- 即时 · 使用Accio即时通信时，平台对应的效果为从钉钉接收本人或与他人聊天信息
def paragraph_6188 : Clause :=
  clause 6188 "@6188" "67be6d36cb946dbb" [
    express .provider .effect .user [.«从钉钉接收本人或与他人聊天信息»]
      { required := [.«使用Accio即时通信»] }] (sources := [5040])

-- 副本 · 双方对应的效果为钉钉科技与钉钉中国为即时通信控制方
def paragraph_6443 : Clause :=
  clause 6443 "@6443" "58d382d13c96997e" [
    express .parties .effect .provider [.«钉钉科技与钉钉中国为即时通信控制方»],
    express .external .effect .user [.«钉钉先收聊天再共享副本»] { required := [.«使用Accio即时通信»] },
    express .provider .effect .user [.«根据法律要求及分析服务目的处理聊天信息»] { required := [.«使用Accio即时通信»] },
    express .user .advice .provider [.«查阅钉钉适用隐私政策»]] (needs := ["钉钉即时通信隐私政策@ADPC"])

-- 责任 · 第三方来源信息时，平台应依本政策处理
def paragraph_7002 : Clause :=
  clause 7002 "@7002" "bdfd1be809d6a6bb" [
    express .provider .duty .user [.«依本政策处理»] { required := [.«第三方来源信息»] },
    express .provider .disclaimer .user [.«第三方信息准确性政策及实践»]]

-- 用途 · 下列为所列处理目的，不推出每一类型必然被使用
def paragraph_7302 : Clause :=
  clause 7302 "@7302" "c226fb31be28e712" [] (reason := "下列为所列处理目的，不推出每一类型必然被使用")

-- 账户 · 双方对应的效果为用途含建管账户
def paragraph_7363 : Clause :=
  clause 7363 "@7363" "e8ff02fee23d68d4" [
    express .parties .effect .provider [.«用途含建管账户»]] (sources := [7302])

-- 服务 · 双方对应的效果为用途含提供管理维护分析服务
def paragraph_7404 : Clause :=
  clause 7404 "@7404" "3159fefa6f11c934" [
    express .parties .effect .provider [.«用途含提供管理维护分析服务»]] (sources := [7302])

-- 合同 · 双方对应的效果为用途含执行使用条款及适用政策协议
def paragraph_7468 : Clause :=
  clause 7468 "@7468" "1500e471ccaa9f97" [
    express .parties .effect .provider [.«用途含执行使用条款及适用政策协议»]] (sources := [7302])
    (needs := ["海外使用条款@ADX"])

-- 支付 · 双方对应的效果为用途含协助支付
def paragraph_7598 : Clause :=
  clause 7598 "@7598" "6c2e82d0804102ae" [
    express .parties .effect .provider [.«用途含协助支付»]] (sources := [7302])

-- 研究 · 双方对应的效果为用途含研究改进及可能训练模型
def paragraph_7673 : Clause :=
  clause 7673 "@7673" "01c7ad6f2f2f8383" [
    express .parties .effect .provider [.«用途含研究改进及可能训练模型»]] (sources := [7302])

-- 沟通 · 双方对应的效果为用途含电邮推送服务活动信息
def paragraph_7761 : Clause :=
  clause 7761 "@7761" "0069289237d6643d" [
    express .parties .effect .provider [.«用途含电邮推送服务活动信息»]] (sources := [7302])

-- 开发 · 双方对应的效果为用途含开发新项目服务
def paragraph_7903 : Clause :=
  clause 7903 "@7903" "8c13ddd70413699d" [
    express .parties .effect .provider [.«用途含开发新项目服务»]] (sources := [7302])

-- 推荐 · 双方对应的效果为用途含推荐识别偏好个性化
def paragraph_7943 : Clause :=
  clause 7943 "@7943" "312c1cb850df3ee8" [
    express .parties .effect .provider [.«用途含推荐识别偏好个性化»]] (sources := [7302])

-- 营销 · 双方对应的效果为用途含营销广告
def paragraph_8072 : Clause :=
  clause 8072 "@8072" "3dec99bd602ad64a" [
    express .parties .effect .provider [.«用途含营销广告»]] (sources := [7302])

-- 调试 · 双方对应的效果为用途含排查修复功能错误
def paragraph_8134 : Clause :=
  clause 8134 "@8134" "99686600af0c7b62" [
    express .parties .effect .provider [.«用途含排查修复功能错误»]] (sources := [7302])

-- 安全 · 双方对应的效果为用途含预防调查欺诈犯罪滥用及保护信息系统
def paragraph_8210 : Clause :=
  clause 8210 "@8210" "75321f229bff42d4" [
    express .parties .effect .provider [.«用途含预防调查欺诈犯罪滥用及保护信息系统»]] (sources := [7302])

-- 法定 · 双方对应的效果为用途含履行法律程序义务及保护各方权利安全财产
def paragraph_8400 : Clause :=
  clause 8400 "@8400" "50aa31878f6446a0" [
    express .parties .effect .provider [.«用途含履行法律程序义务及保护各方权利安全财产»]] (sources := [7302])

-- 聚合 · 平台可能用所收服务数据分析改进训练等
def paragraph_8573 : Clause :=
  clause 8573 "@8573" "dc4c75e369152018" [
    express .provider .possibility .user [.«用所收服务数据分析改进训练等»],
    express .provider .duty .user [.«事前汇总或去标识化»] { required := [.«用于分析改进训练等», .«涉及个人信息»] },
    express .provider .ban .user [.«尝试重新识别»] { excluded := [.«法律另有要求»] }]

-- 对外 · 向列明对象披露或提供访问，排除法律另有要求时，平台无须进一步通知
def paragraph_9184 : Clause :=
  clause 9184 "@9184" "616c0797c3ce30ef" [
    express .provider .noDuty .user [.«进一步通知»]
      { required := [.«向列明对象披露或提供访问»],
        excluded := [.«法律另有要求»] }]

-- 伙伴 · 政策所列目的时，平台可能向核实风控云生成式人工智能通信社媒等服务商与业务伙伴披露
def paragraph_9368 : Clause :=
  clause 9368 "@9368" "4b8ca05f3fbc2110" [
    express .provider .possibility .user [.«向核实风控云生成式人工智能通信社媒等服务商与业务伙伴披露»]
      { required := [.«政策所列目的»] }] (sources := [9184])

-- 公权 · 善意认为必要，守法或确立行使抗辩权利或保护重大利益时，平台可能向专业顾问执法公权机构等披露
def paragraph_9972 : Clause :=
  clause 9972 "@9972" "a981621bd0a08cf8" [
    express .provider .possibility .user [.«向专业顾问执法公权机构等披露»]
      { required := [.«善意认为必要»],
        alternatives := [.«守法», .«确立行使抗辩权利», .«保护重大利益»] }] (sources := [9184])

-- 收购 · 关联实际或拟议并购且告知受让方仅可用于政策目的时，平台可能与收购方或潜在收购及其顾问代理分享
def paragraph_10487 : Clause :=
  clause 10487 "@10487" "de3a707467c9917a" [
    express .provider .possibility .user [.«与收购方或潜在收购及其顾问代理分享»]
      { required := [.«关联实际或拟议并购», .«告知受让方仅可用于政策目的»] }] (sources := [9184])

-- 关联 · 平台可能依政策向控制受控同控等关联实体披露
def paragraph_10868 : Clause :=
  clause 10868 "@10868" "1ff1792eb8092ed3" [
    express .provider .possibility .user [.«依政策向控制受控同控等关联实体披露»]] (sources := [9184])

-- 集成 · 与第三方交互时，用户对应的效果为直接向第三方提供并受其政策约束
def paragraph_11108 : Clause :=
  clause 11108 "@11108" "1fd5b6475ff96c22" [
    express .user .effect .provider [.«直接向第三方提供并受其政策约束»] { required := [.«与第三方交互»] },
    express .external .possibility .user [.«可收含使用活动的个人信息»] { required := [.«访问第三方服务»] },
    express .user .advice .provider [.«阅读第三方资料»],
    express .provider .effect .user [.«集成导向不表示认可或代理»]] (sources := [9184])

-- 指令 · 本人许可披露或本人指示披露时，平台对应的效果为披露个人信息
def paragraph_11793 : Clause :=
  clause 11793 "@11793" "ed9b088b78309d7c" [
    express .provider .effect .user [.«披露个人信息»]
      { alternatives := [.«本人许可披露», .«本人指示披露»] }] (sources := [9184])

-- 传输 · 平台对应的效果为采取商业合理技术行政组织措施
def paragraph_12041 : Clause :=
  clause 12041 "@12041" "37062e5cce444fd2" [
    express .provider .effect .user [.«采取商业合理技术行政组织措施»],
    express .provider .disclaimer .user [.«传输信息绝对安全保证»],
    express .user .liability .provider [.«自担传输风险»] { required := [.«传输信息»] },
    express .user .advice .provider [.«避免不安全渠道发敏感机密»]]

-- 密码 · 注册用户时，用户可经账户查看编辑部分资料
def paragraph_12578 : Clause :=
  clause 12578 "@12578" "afe130b84ee14aeb" [
    express .user .permission .provider [.«经账户查看编辑部分资料»] { required := [.«注册用户»] },
    express .user .duty .provider [.«保护密码»] { required := [.«注册用户»] },
    express .user .ban .provider [.«泄露密码»] { required := [.«注册用户»] },
    express .provider .ban .user [.«未经请求来电邮件索要密码»],
    express .user .advice .provider [.«不保存登录凭据»] { required := [.«共用电脑»] },
    express .user .advice .provider [.«结束退出关浏览器»]]

-- 期限 · 持续正当业务需要含服务争议安全守法时，平台对应的效果为保留信息
def paragraph_13184 : Clause :=
  clause 13184 "@13184" "896c7ba7f907cf76" [
    express .provider .effect .user [.«保留信息»] { required := [.«持续正当业务需要含服务争议安全守法»] },
    express .provider .duty .user [.«删除或匿名化信息»] { excluded := [.«持续正当业务需要含服务争议安全守法»] }]

-- 跨境 · 平台对应的效果为依所在地在美德或新加坡存储处理
def paragraph_13671 : Clause :=
  clause 13671 "@13671" "a2b4b65cf5d45b4a" [
    express .provider .effect .user [.«依所在地在美德或新加坡存储处理»],
    express .provider .possibility .user [.«向异地关联方服务商伙伴传输»] { required := [.«当服务运行需要»] },
    express .provider .duty .user [.«限正当目的和法律基础»] { required := [.«跨境传输»], excluded := [.«法律另许»] },
    express .provider .duty .user [.«建立有效机制采取技术组织措施»] { required := [.«跨境传输»] },
    express .user .permission .provider [.«经保护邮箱索取条款副本»]]

-- 未成 · 平台对应的效果为仅面向成人无意明知收集未满十八信息
def paragraph_14573 : Clause :=
  clause 14573 "@14573" "90098958b11cd948" [
    express .provider .effect .user [.«仅面向成人无意明知收集未满十八信息»],
    express .guardian .advice .provider [.«联系保护邮箱删除»] { required := [.«未成年人未经监护同意提供信息»] }]

-- 权利 · 以下为依地点法律和例外可能具有的权利
def paragraph_14966 : Clause :=
  clause 14966 "@14966" "34efd3bc805292f0" [] (reason := "以下为依地点法律和例外可能具有的权利")

-- 查询 · 当地赋予相应权利且无例外时，用户可请求访问或要求说明处理情况
def paragraph_15198 : Clause :=
  clause 15198 "@15198" "7afeae23a3cee9df" [
    express .user .claim .provider [.«访问或要求说明处理情况»] { required := [.«当地赋予相应权利且无例外»] },
    express .user .claim .provider [.«携带个人信息»]
      { required := [.«当地赋予相应权利且无例外», .«符合特定情形»] }] (sources := [14966])

-- 更正 · 当地赋予相应权利且无例外时，用户可请求更正更新不准确资料
def paragraph_15378 : Clause :=
  clause 15378 "@15378" "0efbbd19945d289a" [
    express .user .claim .provider [.«更正更新不准确资料»] { required := [.«当地赋予相应权利且无例外»] },
    express .provider .disclaimer .user [.«输出事实准确性保证»],
    express .user .permission .provider [.«提交输出更正申请»] { required := [.«输出含本人不实信息»] },
    express .provider .effort .user [.«更正输出涉及的本人信息»] { required := [.«输出含本人不实信息», .«已请求更正»] },
    express .provider .possibility .user [.«技术复杂无法更正»]] (sources := [14966])

-- 删除 · 当地赋予相应权利且无例外时，用户可请求删除本人信息
def paragraph_15822 : Clause :=
  clause 15822 "@15822" "3b33db1e2cd8f5d0" [
    express .user .claim .provider [.«删除本人信息»]
      { required := [.«当地赋予相应权利且无例外»] }] (sources := [14966])

-- 异议 · 当地赋予相应权利且无例外，公共利益依据或正当利益依据时，用户可反对处理
def paragraph_15858 : Clause :=
  clause 15858 "@15858" "e32a702d25fc74c6" [
    express .user .permission .provider [.«反对处理»]
      { required := [.«当地赋予相应权利且无例外»],
        alternatives := [.«公共利益依据», .«正当利益依据»] },
    express .user .permission .provider [.«反对直接营销»]
      { required := [.«当地赋予相应权利且无例外»] }] (sources := [14966])

-- 限制 · 当地赋予相应权利且无例外且符合特定情形时，用户可请求限制处理
def paragraph_16032 : Clause :=
  clause 16032 "@16032" "424e59b620205aa1" [
    express .user .claim .provider [.«限制处理»]
      { required := [.«当地赋予相应权利且无例外», .«符合特定情形»] }] (sources := [14966])

-- 营销 · 当地赋予相应权利且无例外时，用户可邮件链接或联系平台随时退订营销
def paragraph_16119 : Clause :=
  clause 16119 "@16119" "56607afaba9ccfd3" [
    express .user .permission .provider [.«邮件链接或联系平台随时退订营销»]
      { required := [.«当地赋予相应权利且无例外»] }] (sources := [14966])

-- 撤回 · 同意为处理依据时，用户可随时撤回同意
def paragraph_16323 : Clause :=
  clause 16323 "@16323" "42c2e5ba37c6eed7" [
    express .user .permission .provider [.«随时撤回同意»] { required := [.«同意为处理依据»] },
    express .parties .effect .provider [.«不影响撤回前处理合法性或依据其他合法基础的处理»]
      { required := [.«已撤回同意»] }] (sources := [14966])

-- 投诉 · 当地赋予相应权利且无例外时，用户可向所在地数据保护机关投诉
def paragraph_16708 : Clause :=
  clause 16708 "@16708" "ea62fe28486890c1" [
    express .user .permission .authority [.«向所在地数据保护机关投诉»]
      { required := [.«当地赋予相应权利且无例外»] }] (sources := [14966])

-- 联系 · 用户可随时联系行权
def paragraph_16771 : Clause :=
  clause 16771 "@16771" "043ee56aaacb4032" [
    express .user .permission .provider [.«随时联系行权»],
    express .user .permission .provider [.«经第十六节申诉»] { required := [.«居住法域有申诉权», .«请求被拒»] },
    express .external .permission .provider [.«经第十六节申诉»]
      { required := [.«居住法域有申诉权», .«请求被拒», .«代理获授权»] }]

-- 他站 · 双方对应的效果为向外站提供的资料适用外站规则而非本文
def paragraph_17107 : Clause :=
  clause 17107 "@17107" "f7104758aebb7c6a" [
    express .parties .effect .provider [.«向外站提供的资料适用外站规则而非本文»],
    express .provider .effect .user [.«链接不代表审核认可»],
    express .user .advice .provider [.«直接联系外站»]] (needs := ["第三方政策"])

-- 依据 · 平台应依法使用个人信息
def paragraph_17625 : Clause :=
  clause 17625 "@17625" "9188d29b5a3eca02" [
    express .provider .duty .user [.«依法使用个人信息»],
    express .parties .effect .provider [.«以下处理基础均以当地法认可为条件»]]

-- 合同 · 合同依据可用时，平台对应的效果为为履行和提供服务处理账户输入输出支付技术信息
def paragraph_17804 : Clause :=
  clause 17804 "@17804" "224258f44a488b41" [
    express .provider .effect .user [.«为履行和提供服务处理账户输入输出支付技术信息»] { required := [.«合同依据可用»] },
    express .provider .possibility .user [.«无法履约供服务»]
      { required := [.«未提供上述信息»] }] (sources := [17625])

-- 正当 · 正当利益依据可用，排除用户权益更优先时，平台对应的效果为依正当利益处理所列目的
def paragraph_18125 : Clause :=
  clause 18125 "@18125" "d4e45c6a04b119f8" [
    express .provider .effect .user [.«依正当利益处理所列目的»]
      { required := [.«正当利益依据可用»],
        excluded := [.«用户权益更优先»] }] (sources := [17625])

-- 服务 · 双方对应的效果为所列正当利益目的含提供维护改进
def paragraph_18286 : Clause :=
  clause 18286 "10.(a)" "0787ba909c018f33" [
    express .parties .effect .provider [.«所列正当利益目的含提供维护改进»]] (sources := [18125])

-- 研发 · 双方对应的效果为所列正当利益目的含研发
def paragraph_18354 : Clause :=
  clause 18354 "10.(b)" "dbb8847d1f9b9293" [
    express .parties .effect .provider [.«所列正当利益目的含研发»]] (sources := [18125])

-- 推介 · 双方对应的效果为所列正当利益目的含推广
def paragraph_18384 : Clause :=
  clause 18384 "10.(c)" "33601f813e6a2619" [
    express .parties .effect .provider [.«所列正当利益目的含推广»]] (sources := [18125])

-- 执行 · 双方对应的效果为所列正当利益目的含发现防止处理违规滥用欺诈
def paragraph_18425 : Clause :=
  clause 18425 "10.(d)" "2967e7e1dc470339" [
    express .parties .effect .provider [.«所列正当利益目的含发现防止处理违规滥用欺诈»]] (sources := [18125])

-- 权益 · 双方对应的效果为所列正当利益目的含保护各方权益
def paragraph_18570 : Clause :=
  clause 18570 "10.(e)" "58b7281bd73e9839" [
    express .parties .effect .provider [.«所列正当利益目的含保护各方权益»],
    express .provider .possibility .user [.«处理账户输入输出第三方账户核实评价技术信息»]
      { required := [.«适用正当利益»] }] (sources := [18125])

-- 同意 · 平台对应的效果为就告知特定目的征同意
def paragraph_18803 : Clause :=
  clause 18803 "@18803" "e0e4609bee6f953e" [
    express .provider .effect .user [.«就告知特定目的征同意»],
    express .user .permission .provider [.«随时撤回同意»]] (sources := [17625])

-- 法定 · 平台对应的效果为为遵守法律义务使用信息
def paragraph_18985 : Clause :=
  clause 18985 "@18985" "01b8088cc9502f23" [
    express .provider .effect .user [.«为遵守法律义务使用信息»]] (sources := [17625])

-- 回退 · 使用服务且当地不认可该目的所述基础时，用户对应的效果为以使用服务表示同意相应目的处理
def paragraph_19099 : Clause :=
  clause 19099 "@19099" "6629e7f001915595" [
    express .user .effect .provider [.«以使用服务表示同意相应目的处理»] { required := [.«使用服务», .«当地不认可该目的所述基础»] }]

-- 适用 · 双方对应的效果为本节补充适用美国居民含加州专项
def paragraph_19405 : Clause :=
  clause 19405 "@19405" "ad1b20bfe6ef470e" [
    express .parties .effect .provider [.«本节补充适用美国居民含加州专项»]]

-- 术语 · 定义含循环指代，不据此统一州法适用
def paragraph_19675 : Clause :=
  clause 19675 "@19675" "b52ffc0f596e1657" [
    express .parties .effect .provider [.«加州CCPA及其他类似综合隐私法按当地核定»]]

-- 告知 · 原文售享指向11.2，另见11.3
def paragraph_19911 : Clause :=
  clause 19911 "@19911" "44f29ca5afd447f4" [
    express .user .claim .provider [.«收集前或同时获类别目的售享及留存告知»]
      { required := [.«适用加州收集通知»] }]
    (needs := ["第2节", "第3节", "第5节", "第11节第2及3项"])

-- 敏感 · 双方对应的效果为各州敏感定义不同
def paragraph_20540 : Clause :=
  clause 20540 "@20540" "c57e16f141c1f8fb" [
    express .parties .effect .provider [.«各州敏感定义不同»],
    express .provider .ban .user [.«收集敏感信息»] { required := [.«美国居民»], excluded := [.«事前肯定同意»] }]

-- 限用 · 美国居民，排除用户同意该目的或法律另许时，平台不得保留使用披露敏感信息
def paragraph_20866 : Clause :=
  clause 20866 "@20866" "ddbfc7bbf9385e00" [
    express .provider .ban .user [.«保留使用披露敏感信息»]
      { required := [.«美国居民»],
        excluded := [.«用户同意该目的», .«法律另许»] },
    express .user .claim .provider [.«限制超所求服务或法许范围的使用»] { required := [.«加州居民»] },
    express .provider .effect .user [.«声明未作额外敏感收用»]]

-- 披露 · 美国居民时，平台对应的效果为依第四节披露含分析广告商经Cookie采集
def paragraph_21398 : Clause :=
  clause 21398 "@21398" "6e59b52fb142a7b1" [
    express .provider .effect .user [.«依第四节披露含分析广告商经Cookie采集»] { required := [.«美国居民»] }]

-- 售享 · 在线服务使用且美国居民时，平台对应的效果为允许广告分析方收网络标识和活动信息
def paragraph_21712 : Clause :=
  clause 21712 "@21712" "62966b493f7cc3cd" [
    express .provider .effect .user [.«允许广告分析方收网络标识和活动信息»] { required := [.«在线服务使用», .«美国居民»] },
    express .provider .possibility .user [.«可能构成当地定义的出售或共享»],
    express .provider .ban .user [.«出售共享敏感及其他类别个人信息»] { required := [.«美国居民»] },
    express .user .advice .provider [.«查退出说明»]] (needs := ["第11节第4项"])

-- 州权 · 美国居民且适用州法且无例外时，用户可经第十六节行使附加权利
def paragraph_22705 : Clause :=
  clause 22705 "@22705" "c72bbb766f5322c1" [
    express .user .permission .provider [.«经第十六节行使附加权利»] { required := [.«美国居民», .«适用州法且无例外»] },
    express .provider .power .user [.«限制拒绝请求»] { required := [.«美国居民», .«州法允许»] }]

-- 副本 · 美国居民且适用州法且无例外时，用户可请求索取所收具体信息副本
def paragraph_23113 : Clause :=
  clause 23113 "@23113" "a789f018887e3ae5" [
    express .user .claim .provider [.«索取所收具体信息副本»]
      { required := [.«美国居民», .«适用州法且无例外»] }] (sources := [22705])

-- 详情 · 美国居民且适用州法且无例外时，用户可请求请求收用披露出售详情
def paragraph_23220 : Clause :=
  clause 23220 "@23220" "288559ac362b1308" [
    express .user .claim .provider [.«请求收用披露出售详情»]
      { required := [.«美国居民», .«适用州法且无例外»] }] (sources := [22705])

-- 更正 · 美国居民且适用州法且无例外时，用户可请求更正不准确信息
def paragraph_23410 : Clause :=
  clause 23410 "@23410" "30df47208e4e6edd" [
    express .user .claim .provider [.«更正不准确信息»]
      { required := [.«美国居民», .«适用州法且无例外»] }] (sources := [22705])

-- 删除 · 美国居民且适用州法且无例外且符合特定情形时，用户可请求删除本人信息
def paragraph_23478 : Clause :=
  clause 23478 "@23478" "d355f59b7e9f1771" [
    express .user .claim .provider [.«删除本人信息»]
      { required := [.«美国居民», .«适用州法且无例外», .«符合特定情形»] }] (sources := [22705])

-- 公平 · 美国居民且适用州法且无例外时，用户可请求行权免歧视
def paragraph_23586 : Clause :=
  clause 23586 "@23586" "b8236f5cdc0a9a28" [
    express .user .claim .provider [.«行权免歧视»] { required := [.«美国居民», .«适用州法且无例外»] },
    express .provider .ban .user [.«差别价格或服务品质»]
      { required := [.«美国居民»],
        excluded := [.«与用户信息相关», .«法律另许»] }] (sources := [22705])

-- 退出 · 美国居民且适用州法且无例外时，用户可经第十六节退出售享定向广告
def paragraph_23887 : Clause :=
  clause 23887 "@23887" "0a9405463403ea18" [
    express .user .permission .provider [.«经第十六节退出售享定向广告»] { required := [.«美国居民», .«适用州法且无例外»] },
    express .provider .ban .user [.«以所定义定向广告或售享方式使用披露提供相应资料»] { required := [.«美国居民», .«已选择退出售享»] },
    express .parties .effect .provider [.«不追溯先前售享及不停止全部兴趣广告»]
      { required := [.«已选择退出售享»] }] (sources := [22705])

-- 营销 · 美国居民且适用州法且无例外时，用户可邮件链接或联系退出推广
def paragraph_24993 : Clause :=
  clause 24993 "@24993" "1bc6cb6af778cd04" [
    express .user .permission .provider [.«邮件链接或联系退出推广»]
      { required := [.«美国居民», .«适用州法且无例外»] }] (sources := [22705])

-- 申诉 · 美国居民且适用州法且无例外，请求被拒或未采取行动时，用户可经第十六节申诉
def paragraph_25381 : Clause :=
  clause 25381 "@25381" "0c64282c1e909553" [
    express .user .permission .provider [.«经第十六节申诉»]
      { required := [.«美国居民», .«适用州法且无例外»],
        alternatives := [.«请求被拒», .«未采取行动»] }] (sources := [22705])

-- 信号 · 美国居民且检测到GPC等选择信号且法律要求时，平台尽力依法合理努力尊重GPC等信号
def paragraph_25699 : Clause :=
  clause 25699 "@25699" "becaf8acb5c85a92" [
    express .provider .effort .user [.«依法合理努力尊重GPC等信号»]
      { required := [.«美国居民», .«检测到GPC等选择信号», .«法律要求»] }]

-- 追踪 · 美国居民时，平台对应的效果为不响应DNT信号
def paragraph_26145 : Clause :=
  clause 26145 "@26145" "7b3f0253d3e77246" [
    express .provider .effect .user [.«不响应DNT信号»] { required := [.«美国居民»] },
    express .user .permission .provider [.«通过Cookie控制等其他工具管理»]]

-- 加州 · 加州居民时，用户可请求每年一次免费索取上一自然年特定第三方直销披露资料
def paragraph_26572 : Clause :=
  clause 26572 "@26572" "fe782fb51ba85641" [
    express .user .claim .provider [.«每年一次免费索取上一自然年特定第三方直销披露资料»] { required := [.«加州居民»] },
    express .provider .ban .user [.«为第三方自己直销共享»]
      { required := [.«加州居民»],
        excluded := [.«获得同意», .«提供退出能力»] }]

-- 代理 · 美国居民时，用户可书面或委托书指定代理行权
def paragraph_27045 : Clause :=
  clause 27045 "@27045" "c8729a62c0fe0ba7" [
    express .user .permission .provider [.«书面或委托书指定代理行权»] { required := [.«美国居民»] },
    express .provider .duty .user [.«受理前要求代理证明»] { required := [.«代理申请»] },
    express .provider .possibility .user [.«要求本人直接验证»] { required := [.«代理申请»] }]

-- 核验 · 提供具体信息或更正具体信息或删除具体信息时，平台应按法律确定程度核验身份
def paragraph_27404 : Clause :=
  clause 27404 "@27404" "724e7239f3f25344" [
    express .provider .duty .user [.«按法律确定程度核验身份»]
      { alternatives := [.«提供具体信息», .«更正具体信息», .«删除具体信息»] },
    express .provider .power .user [.«要求关联邮箱申请或提交必要资料»] { required := [.«核验请求»] }]

-- 欧英 · 本节只对欧盟或英国用户说明处理目的类别与可能依据
def paragraph_27794 : Clause :=
  clause 27794 "@27794" "50a6295b5a897b39" [] (sources := [850]) (reason := "本节只对欧盟或英国用户说明处理目的类别与可能依据")

-- 不供 · 欧英用户且服务合同法定所需信息未提供时，平台可能无法提供服务或履约
def paragraph_28018 : Clause :=
  clause 28018 "@28018" "bce9dab01433b4e5" [
    express .provider .possibility .user [.«无法提供服务或履约»]
      { required := [.«欧英用户», .«服务合同法定所需信息未提供»] }] (sources := [27794])

-- 表头 · 欧英目的
def paragraph_28282 : Clause :=
  clause 28282 "@28282" "56bebc4dd654740d" [] (sources := [27794]) (reason := "欧英目的")

-- 表头 · 欧英个人信息类别
def paragraph_28290 : Clause :=
  clause 28290 "@28290" "c161276a5890f780" [] (sources := [27794]) (reason := "欧英个人信息类别")

-- 表头 · 欧英当地适用时的依据
def paragraph_28301 : Clause :=
  clause 28301 "@28301" "c9703937da0e28a6" [] (sources := [27794]) (reason := "欧英当地适用时的依据")

-- 目的 · 欧英用户时，双方对应的效果为所列目的为建管账户
def paragraph_28332 : Clause :=
  clause 28332 "@28332" "8676556cc47ee9c3" [
    express .parties .effect .provider [.«所列目的为建管账户»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且建管账户时，双方对应的效果为所列类别含账户
def paragraph_28395 : Clause :=
  clause 28395 "@28395" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«建管账户»] }] (sources := [28290, 28332])

-- 类别 · 欧英用户且建管账户时，双方对应的效果为所列类别含第三方账户
def paragraph_28417 : Clause :=
  clause 28417 "@28417" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«建管账户»] }] (sources := [28290, 28332])

-- 依据 · 欧英用户且建管账户时，双方对应的效果为所列可用依据含履约
def paragraph_28451 : Clause :=
  clause 28451 "@28451" "9ac6a58603ac28e6" [
    express .parties .effect .provider [.«所列可用依据含履约»]
      { required := [.«欧英用户», .«建管账户»] }] (sources := [28301, 28332])

-- 依据 · 欧英用户且建管账户时，双方对应的效果为所列可用依据含正当利益
def paragraph_28474 : Clause :=
  clause 28474 "@28474" "a219536aab5b68da" [
    express .parties .effect .provider [.«所列可用依据含正当利益»]
      { required := [.«欧英用户», .«建管账户»] }] (sources := [28301, 28332])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为提供维护分析执行条款协助支付
def paragraph_28497 : Clause :=
  clause 28497 "@28497" "bf8b12ff4a65af52" [
    express .parties .effect .provider [.«所列目的为提供维护分析执行条款协助支付»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含账户
def paragraph_28736 : Clause :=
  clause 28736 "@28736" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28290, 28497])

-- 类别 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含第三方账户
def paragraph_28758 : Clause :=
  clause 28758 "@28758" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28290, 28497])

-- 类别 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含输入输出
def paragraph_28792 : Clause :=
  clause 28792 "@28792" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28290, 28497])

-- 类别 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含通信
def paragraph_28813 : Clause :=
  clause 28813 "@28813" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28290, 28497])

-- 类别 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含支付
def paragraph_28841 : Clause :=
  clause 28841 "@28841" "66d7b5bd67c11e3f" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28290, 28497])

-- 类别 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含技术
def paragraph_28863 : Clause :=
  clause 28863 "@28863" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28290, 28497])

-- 依据 · 欧英用户且提供维护分析执行条款协助支付时，双方对应的效果为所列可用依据含履约
def paragraph_28887 : Clause :=
  clause 28887 "@28887" "f09081e18a395a78" [
    express .parties .effect .provider [.«所列可用依据含履约»]
      { required := [.«欧英用户», .«提供维护分析执行条款协助支付»] }] (sources := [28301, 28497])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为沟通含服务活动信息
def paragraph_28908 : Clause :=
  clause 28908 "@28908" "5d74af7042e369c3" [
    express .parties .effect .provider [.«所列目的为沟通含服务活动信息»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且沟通含服务活动信息时，双方对应的效果为所列类别含账户
def paragraph_29070 : Clause :=
  clause 29070 "@29070" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«沟通含服务活动信息»] }] (sources := [28290, 28908])

-- 类别 · 欧英用户且沟通含服务活动信息时，双方对应的效果为所列类别含第三方账户
def paragraph_29092 : Clause :=
  clause 29092 "@29092" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«沟通含服务活动信息»] }] (sources := [28290, 28908])

-- 类别 · 欧英用户且沟通含服务活动信息时，双方对应的效果为所列类别含通信
def paragraph_29126 : Clause :=
  clause 29126 "@29126" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«沟通含服务活动信息»] }] (sources := [28290, 28908])

-- 依据 · 欧英用户且沟通含服务活动信息时，双方对应的效果为所列可用依据含履约
def paragraph_29154 : Clause :=
  clause 29154 "@29154" "f09081e18a395a78" [
    express .parties .effect .provider [.«所列可用依据含履约»]
      { required := [.«欧英用户», .«沟通含服务活动信息»] }] (sources := [28301, 28908])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为推荐与个性化
def paragraph_29175 : Clause :=
  clause 29175 "@29175" "df3c2064d5471202" [
    express .parties .effect .provider [.«所列目的为推荐与个性化»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且推荐与个性化时，双方对应的效果为所列类别含账户
def paragraph_29339 : Clause :=
  clause 29339 "@29339" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28290, 29175])

-- 类别 · 欧英用户且推荐与个性化时，双方对应的效果为所列类别含第三方账户
def paragraph_29361 : Clause :=
  clause 29361 "@29361" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28290, 29175])

-- 类别 · 欧英用户且推荐与个性化时，双方对应的效果为所列类别含输入输出
def paragraph_29395 : Clause :=
  clause 29395 "@29395" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28290, 29175])

-- 类别 · 欧英用户且推荐与个性化时，双方对应的效果为所列类别含通信
def paragraph_29416 : Clause :=
  clause 29416 "@29416" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28290, 29175])

-- 类别 · 欧英用户且推荐与个性化时，双方对应的效果为所列类别含技术
def paragraph_29444 : Clause :=
  clause 29444 "@29444" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28290, 29175])

-- 依据 · 欧英用户且推荐与个性化时，双方对应的效果为所列可用依据含同意
def paragraph_29468 : Clause :=
  clause 29468 "@29468" "a0109ddb3f681ee7" [
    express .parties .effect .provider [.«所列可用依据含同意»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28301, 29175])

-- 依据 · 欧英用户且推荐与个性化时，双方对应的效果为所列可用依据含正当利益
def paragraph_29483 : Clause :=
  clause 29483 "@29483" "a219536aab5b68da" [
    express .parties .effect .provider [.«所列可用依据含正当利益»]
      { required := [.«欧英用户», .«推荐与个性化»] }] (sources := [28301, 29175])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为营销广告
def paragraph_29506 : Clause :=
  clause 29506 "@29506" "2a5b2a8524dcf725" [
    express .parties .effect .provider [.«所列目的为营销广告»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且营销广告时，双方对应的效果为所列类别含账户
def paragraph_29593 : Clause :=
  clause 29593 "@29593" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«营销广告»] }] (sources := [28290, 29506])

-- 类别 · 欧英用户且营销广告时，双方对应的效果为所列类别含第三方账户
def paragraph_29615 : Clause :=
  clause 29615 "@29615" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«营销广告»] }] (sources := [28290, 29506])

-- 类别 · 欧英用户且营销广告时，双方对应的效果为所列类别含输入输出
def paragraph_29649 : Clause :=
  clause 29649 "@29649" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«欧英用户», .«营销广告»] }] (sources := [28290, 29506])

-- 类别 · 欧英用户且营销广告时，双方对应的效果为所列类别含通信
def paragraph_29670 : Clause :=
  clause 29670 "@29670" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«营销广告»] }] (sources := [28290, 29506])

-- 类别 · 欧英用户且营销广告时，双方对应的效果为所列类别含技术
def paragraph_29698 : Clause :=
  clause 29698 "@29698" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«欧英用户», .«营销广告»] }] (sources := [28290, 29506])

-- 依据 · 欧英用户且营销广告时，双方对应的效果为所列可用依据含同意
def paragraph_29722 : Clause :=
  clause 29722 "@29722" "90f5546d74473d83" [
    express .parties .effect .provider [.«所列可用依据含同意»]
      { required := [.«欧英用户», .«营销广告»] }] (sources := [28301, 29506])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为研发改进新服务排障系统保护
def paragraph_29735 : Clause :=
  clause 29735 "@29735" "e109effa392c23cb" [
    express .parties .effect .provider [.«所列目的为研发改进新服务排障系统保护»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含账户
def paragraph_30018 : Clause :=
  clause 30018 "@30018" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«研发改进新服务排障系统保护»] }] (sources := [28290, 29735])

-- 类别 · 欧英用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含第三方账户
def paragraph_30040 : Clause :=
  clause 30040 "@30040" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«研发改进新服务排障系统保护»] }] (sources := [28290, 29735])

-- 类别 · 欧英用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含输入输出
def paragraph_30074 : Clause :=
  clause 30074 "@30074" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«欧英用户», .«研发改进新服务排障系统保护»] }] (sources := [28290, 29735])

-- 类别 · 欧英用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含通信
def paragraph_30095 : Clause :=
  clause 30095 "@30095" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«研发改进新服务排障系统保护»] }] (sources := [28290, 29735])

-- 类别 · 欧英用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含技术
def paragraph_30123 : Clause :=
  clause 30123 "@30123" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«欧英用户», .«研发改进新服务排障系统保护»] }] (sources := [28290, 29735])

-- 依据 · 欧英用户且研发改进新服务排障系统保护时，双方对应的效果为所列可用依据含正当利益
def paragraph_30147 : Clause :=
  clause 30147 "@30147" "98b651f4752b7edf" [
    express .parties .effect .provider [.«所列可用依据含正当利益»]
      { required := [.«欧英用户», .«研发改进新服务排障系统保护»] }] (sources := [28301, 29735])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为预防调查欺诈犯罪滥用
def paragraph_30168 : Clause :=
  clause 30168 "@30168" "070c98ff07af60b1" [
    express .parties .effect .provider [.«所列目的为预防调查欺诈犯罪滥用»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含账户
def paragraph_30288 : Clause :=
  clause 30288 "@30288" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28290, 30168])

-- 类别 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含第三方账户
def paragraph_30310 : Clause :=
  clause 30310 "@30310" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28290, 30168])

-- 类别 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含通信
def paragraph_30344 : Clause :=
  clause 30344 "@30344" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28290, 30168])

-- 类别 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含支付
def paragraph_30372 : Clause :=
  clause 30372 "@30372" "66d7b5bd67c11e3f" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28290, 30168])

-- 类别 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含核实
def paragraph_30394 : Clause :=
  clause 30394 "@30394" "eb424190e82310c5" [
    express .parties .effect .provider [.«所列类别含核实»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28290, 30168])

-- 类别 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含技术
def paragraph_30421 : Clause :=
  clause 30421 "@30421" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28290, 30168])

-- 依据 · 欧英用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列可用依据含正当利益
def paragraph_30445 : Clause :=
  clause 30445 "@30445" "98b651f4752b7edf" [
    express .parties .effect .provider [.«所列可用依据含正当利益»]
      { required := [.«欧英用户», .«预防调查欺诈犯罪滥用»] }] (sources := [28301, 30168])

-- 目的 · 欧英用户时，双方对应的效果为所列目的为履行法律程序及保护各方权益
def paragraph_30466 : Clause :=
  clause 30466 "@30466" "b181cd635c583bad" [
    express .parties .effect .provider [.«所列目的为履行法律程序及保护各方权益»]
      { required := [.«欧英用户»] }] (sources := [28282])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含账户
def paragraph_30668 : Clause :=
  clause 30668 "@30668" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含第三方账户
def paragraph_30690 : Clause :=
  clause 30690 "@30690" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含输入输出
def paragraph_30724 : Clause :=
  clause 30724 "@30724" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含通信
def paragraph_30745 : Clause :=
  clause 30745 "@30745" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含支付
def paragraph_30773 : Clause :=
  clause 30773 "@30773" "66d7b5bd67c11e3f" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含核实
def paragraph_30795 : Clause :=
  clause 30795 "@30795" "eb424190e82310c5" [
    express .parties .effect .provider [.«所列类别含核实»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 类别 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含技术
def paragraph_30822 : Clause :=
  clause 30822 "@30822" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28290, 30466])

-- 依据 · 欧英用户且履行法律程序及保护各方权益时，双方对应的效果为所列可用依据含法定义务
def paragraph_30846 : Clause :=
  clause 30846 "@30846" "9cbb34590704e6af" [
    express .parties .effect .provider [.«所列可用依据含法定义务»]
      { required := [.«欧英用户», .«履行法律程序及保护各方权益»] }] (sources := [28301, 30466])

-- 巴西 · 本节针对在巴西的用户
def paragraph_30897 : Clause :=
  clause 30897 "@30897" "e9928e1d59f97aa3" [] (sources := [850]) (reason := "本节针对在巴西的用户")

-- 依据 · 附加基础包括以下事项
def paragraph_30994 : Clause :=
  clause 30994 "@30994" "5f391dd6e43d30dd" [] (sources := [30897]) (reason := "附加基础包括以下事项")

-- 行权 · 在巴西且行权必要时，平台可能依诉讼行政仲裁正常行权需要处理
def paragraph_31109 : Clause :=
  clause 31109 "@31109" "a7cfcfe16d6a776d" [
    express .provider .possibility .user [.«依诉讼行政仲裁正常行权需要处理»]
      { required := [.«在巴西», .«行权必要»] }] (sources := [30994])

-- 信用 · 在巴西且信用保护必要时，平台可能依信用保护需要处理
def paragraph_31208 : Clause :=
  clause 31208 "@31208" "3482a560d88f056a" [
    express .provider .possibility .user [.«依信用保护需要处理»]
      { required := [.«在巴西», .«信用保护必要»] }] (sources := [30994])

-- 咨询 · 在巴西时，用户被建议依第十六节咨询处理依据
def paragraph_31243 : Clause :=
  clause 31243 "@31243" "b1d4e6173c2785ec" [
    express .user .advice .provider [.«依第十六节咨询处理依据»] { required := [.«在巴西»] }] (sources := [30994])

-- 权利 · 巴西注册用户除第八节外的权利
def paragraph_31506 : Clause :=
  clause 31506 "@31506" "993c863e4942ca82" [] (sources := [30897]) (needs := ["巴西通用数据保护法"]) (reason := "巴西注册用户除第八节外的权利")

-- 复核 · 巴西注册用户且纯自动处理可能影响利益且符合特定情形时，用户可请求要求复核
def paragraph_31731 : Clause :=
  clause 31731 "@31731" "4096cab1a5192c2a" [
    express .user .claim .provider [.«要求复核»]
      { required := [.«巴西注册用户», .«纯自动处理可能影响利益», .«符合特定情形»] }] (sources := [31506])

-- 共享 · 巴西注册用户时，用户可请求要求说明共享对象
def paragraph_31876 : Clause :=
  clause 31876 "@31876" "e4c49c0618c76780" [
    express .user .claim .provider [.«要求说明共享对象»] { required := [.«巴西注册用户»] }] (sources := [31506])

-- 匿名 · 巴西注册用户且符合特定情形时，用户可请求请求匿名化
def paragraph_31970 : Clause :=
  clause 31970 "@31970" "5755dbdfa0a4cb4d" [
    express .user .claim .provider [.«请求匿名化»]
      { required := [.«巴西注册用户», .«符合特定情形»] }] (sources := [31506])

-- 同意 · 巴西注册用户且处理需同意时，用户可请求获取拒绝同意的可能性与后果清晰完整信息
def paragraph_32061 : Clause :=
  clause 32061 "@32061" "04856abbaf7a9788" [
    express .user .claim .provider [.«获取拒绝同意的可能性与后果清晰完整信息»]
      { required := [.«巴西注册用户», .«处理需同意»] }] (sources := [31506])

-- 韩国 · 仅针对韩国用户
def paragraph_32277 : Clause :=
  clause 32277 "@32277" "139850bf912a8668" [] (sources := [850]) (reason := "仅针对韩国用户")

-- 定义 · 个人信息类别详第二节
def paragraph_32379 : Clause :=
  clause 32379 "@32379" "d7c2ada9c01dc3ed" [] (sources := [32277]) (reason := "个人信息类别详第二节")

-- 表头 · 韩国目的
def paragraph_32652 : Clause :=
  clause 32652 "@32652" "56bebc4dd654740d" [] (sources := [32379]) (reason := "韩国目的")

-- 表头 · 韩国个人信息类别
def paragraph_32660 : Clause :=
  clause 32660 "@32660" "c161276a5890f780" [] (sources := [32379]) (reason := "韩国个人信息类别")

-- 表头 · 韩国保留使用期限
def paragraph_32671 : Clause :=
  clause 32671 "@32671" "7ab650a197369560" [] (sources := [32379]) (reason := "韩国保留使用期限")

-- 表头 · 韩国可用依据
def paragraph_32696 : Clause :=
  clause 32696 "@32696" "c9703937da0e28a6" [] (sources := [32379]) (reason := "韩国可用依据")

-- 目的 · 韩国用户时，双方对应的效果为所列目的为建管账户
def paragraph_32727 : Clause :=
  clause 32727 "@32727" "8676556cc47ee9c3" [
    express .parties .effect .provider [.«所列目的为建管账户»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且建管账户时，双方对应的效果为所列类别含账户
def paragraph_32790 : Clause :=
  clause 32790 "@32790" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«建管账户»] }] (sources := [32660, 32727])

-- 类别 · 韩国用户且建管账户时，双方对应的效果为所列类别含第三方账户
def paragraph_32812 : Clause :=
  clause 32812 "@32812" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«建管账户»] }] (sources := [32660, 32727])

-- 期限 · 韩国用户且建管账户时，双方对应的效果为所列期限至目的实现或依法规
def paragraph_32846 : Clause :=
  clause 32846 "@32846" "28a6293e014f247a" [
    express .parties .effect .provider [.«所列期限至目的实现或依法规»]
      { required := [.«韩国用户», .«建管账户»] }] (sources := [32671, 32727])

-- 依据 · 韩国用户且建管账户时，双方对应的效果为所列可用依据含履约
def paragraph_32949 : Clause :=
  clause 32949 "@32949" "c1e860b40c46f65d" [
    express .parties .effect .provider [.«所列可用依据含履约»]
      { required := [.«韩国用户», .«建管账户»] }] (sources := [32696, 32727])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为提供维护分析执行条款协助支付
def paragraph_32973 : Clause :=
  clause 32973 "@32973" "bf8b12ff4a65af52" [
    express .parties .effect .provider [.«所列目的为提供维护分析执行条款协助支付»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含账户
def paragraph_33212 : Clause :=
  clause 33212 "@33212" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32660, 32973])

-- 类别 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含第三方账户
def paragraph_33234 : Clause :=
  clause 33234 "@33234" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32660, 32973])

-- 类别 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含输入输出
def paragraph_33268 : Clause :=
  clause 33268 "@33268" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32660, 32973])

-- 类别 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含通信
def paragraph_33289 : Clause :=
  clause 33289 "@33289" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32660, 32973])

-- 类别 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含支付
def paragraph_33317 : Clause :=
  clause 33317 "@33317" "66d7b5bd67c11e3f" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32660, 32973])

-- 类别 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列类别含技术
def paragraph_33339 : Clause :=
  clause 33339 "@33339" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32660, 32973])

-- 期限 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列期限至目的实现或依法规
def paragraph_33363 : Clause :=
  clause 33363 "@33363" "28a6293e014f247a" [
    express .parties .effect .provider [.«所列期限至目的实现或依法规»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32671, 32973])

-- 依据 · 韩国用户且提供维护分析执行条款协助支付时，双方对应的效果为所列可用依据含履约
def paragraph_33466 : Clause :=
  clause 33466 "@33466" "c1e860b40c46f65d" [
    express .parties .effect .provider [.«所列可用依据含履约»]
      { required := [.«韩国用户», .«提供维护分析执行条款协助支付»] }] (sources := [32696, 32973])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为沟通含服务活动信息
def paragraph_33490 : Clause :=
  clause 33490 "@33490" "5d74af7042e369c3" [
    express .parties .effect .provider [.«所列目的为沟通含服务活动信息»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且沟通含服务活动信息时，双方对应的效果为所列类别含账户
def paragraph_33652 : Clause :=
  clause 33652 "@33652" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«沟通含服务活动信息»] }] (sources := [32660, 33490])

-- 类别 · 韩国用户且沟通含服务活动信息时，双方对应的效果为所列类别含第三方账户
def paragraph_33674 : Clause :=
  clause 33674 "@33674" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«沟通含服务活动信息»] }] (sources := [32660, 33490])

-- 类别 · 韩国用户且沟通含服务活动信息时，双方对应的效果为所列类别含通信
def paragraph_33708 : Clause :=
  clause 33708 "@33708" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«沟通含服务活动信息»] }] (sources := [32660, 33490])

-- 期限 · 韩国用户且沟通含服务活动信息时，双方对应的效果为所列期限至服务结束或依法规
def paragraph_33736 : Clause :=
  clause 33736 "@33736" "2203da243828b8a3" [
    express .parties .effect .provider [.«所列期限至服务结束或依法规»]
      { required := [.«韩国用户», .«沟通含服务活动信息»] }] (sources := [32671, 33490])

-- 依据 · 韩国用户且沟通含服务活动信息时，双方对应的效果为所列可用依据含履约
def paragraph_33817 : Clause :=
  clause 33817 "@33817" "c1e860b40c46f65d" [
    express .parties .effect .provider [.«所列可用依据含履约»]
      { required := [.«韩国用户», .«沟通含服务活动信息»] }] (sources := [32696, 33490])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为推荐与个性化
def paragraph_33841 : Clause :=
  clause 33841 "@33841" "df3c2064d5471202" [
    express .parties .effect .provider [.«所列目的为推荐与个性化»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且推荐与个性化时，双方对应的效果为所列类别含账户
def paragraph_34005 : Clause :=
  clause 34005 "@34005" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32660, 33841])

-- 类别 · 韩国用户且推荐与个性化时，双方对应的效果为所列类别含第三方账户
def paragraph_34027 : Clause :=
  clause 34027 "@34027" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32660, 33841])

-- 类别 · 韩国用户且推荐与个性化时，双方对应的效果为所列类别含输入输出
def paragraph_34061 : Clause :=
  clause 34061 "@34061" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32660, 33841])

-- 类别 · 韩国用户且推荐与个性化时，双方对应的效果为所列类别含通信
def paragraph_34082 : Clause :=
  clause 34082 "@34082" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32660, 33841])

-- 类别 · 韩国用户且推荐与个性化时，双方对应的效果为所列类别含技术
def paragraph_34110 : Clause :=
  clause 34110 "@34110" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32660, 33841])

-- 期限 · 韩国用户且推荐与个性化时，双方对应的效果为所列期限至撤回同意或依法规
def paragraph_34134 : Clause :=
  clause 34134 "@34134" "0bbcfad8866d8b1c" [
    express .parties .effect .provider [.«所列期限至撤回同意或依法规»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32671, 33841])

-- 依据 · 韩国用户且推荐与个性化时，双方对应的效果为所列可用依据含同意
def paragraph_34218 : Clause :=
  clause 34218 "@34218" "7a8ce7e6e993cbdc" [
    express .parties .effect .provider [.«所列可用依据含同意»]
      { required := [.«韩国用户», .«推荐与个性化»] }] (sources := [32696, 33841])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为营销广告
def paragraph_34242 : Clause :=
  clause 34242 "@34242" "2a5b2a8524dcf725" [
    express .parties .effect .provider [.«所列目的为营销广告»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且营销广告时，双方对应的效果为所列类别含账户
def paragraph_34329 : Clause :=
  clause 34329 "@34329" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32660, 34242])

-- 类别 · 韩国用户且营销广告时，双方对应的效果为所列类别含第三方账户
def paragraph_34351 : Clause :=
  clause 34351 "@34351" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32660, 34242])

-- 类别 · 韩国用户且营销广告时，双方对应的效果为所列类别含输入输出
def paragraph_34385 : Clause :=
  clause 34385 "@34385" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32660, 34242])

-- 类别 · 韩国用户且营销广告时，双方对应的效果为所列类别含通信
def paragraph_34406 : Clause :=
  clause 34406 "@34406" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32660, 34242])

-- 类别 · 韩国用户且营销广告时，双方对应的效果为所列类别含技术
def paragraph_34434 : Clause :=
  clause 34434 "@34434" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32660, 34242])

-- 期限 · 韩国用户且营销广告时，双方对应的效果为所列期限至撤回同意或依法规
def paragraph_34458 : Clause :=
  clause 34458 "@34458" "0bbcfad8866d8b1c" [
    express .parties .effect .provider [.«所列期限至撤回同意或依法规»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32671, 34242])

-- 依据 · 韩国用户且营销广告时，双方对应的效果为所列可用依据含同意
def paragraph_34542 : Clause :=
  clause 34542 "@34542" "7a8ce7e6e993cbdc" [
    express .parties .effect .provider [.«所列可用依据含同意»]
      { required := [.«韩国用户», .«营销广告»] }] (sources := [32696, 34242])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为研发改进新服务排障系统保护
def paragraph_34566 : Clause :=
  clause 34566 "@34566" "e109effa392c23cb" [
    express .parties .effect .provider [.«所列目的为研发改进新服务排障系统保护»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含账户
def paragraph_34849 : Clause :=
  clause 34849 "@34849" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32660, 34566])

-- 类别 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含第三方账户
def paragraph_34871 : Clause :=
  clause 34871 "@34871" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32660, 34566])

-- 类别 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含输入输出
def paragraph_34905 : Clause :=
  clause 34905 "@34905" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32660, 34566])

-- 类别 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含通信
def paragraph_34926 : Clause :=
  clause 34926 "@34926" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32660, 34566])

-- 类别 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列类别含技术
def paragraph_34954 : Clause :=
  clause 34954 "@34954" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32660, 34566])

-- 期限 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列期限至目的实现或依法规
def paragraph_34978 : Clause :=
  clause 34978 "@34978" "28a6293e014f247a" [
    express .parties .effect .provider [.«所列期限至目的实现或依法规»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32671, 34566])

-- 依据 · 韩国用户且研发改进新服务排障系统保护时，双方对应的效果为所列可用依据含同意
def paragraph_35081 : Clause :=
  clause 35081 "@35081" "7a8ce7e6e993cbdc" [
    express .parties .effect .provider [.«所列可用依据含同意»]
      { required := [.«韩国用户», .«研发改进新服务排障系统保护»] }] (sources := [32696, 34566])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为预防调查欺诈犯罪滥用
def paragraph_35105 : Clause :=
  clause 35105 "@35105" "070c98ff07af60b1" [
    express .parties .effect .provider [.«所列目的为预防调查欺诈犯罪滥用»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含账户
def paragraph_35225 : Clause :=
  clause 35225 "@35225" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32660, 35105])

-- 类别 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含第三方账户
def paragraph_35247 : Clause :=
  clause 35247 "@35247" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32660, 35105])

-- 类别 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含通信
def paragraph_35281 : Clause :=
  clause 35281 "@35281" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32660, 35105])

-- 类别 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含支付
def paragraph_35309 : Clause :=
  clause 35309 "@35309" "66d7b5bd67c11e3f" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32660, 35105])

-- 类别 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含核实
def paragraph_35331 : Clause :=
  clause 35331 "@35331" "eb424190e82310c5" [
    express .parties .effect .provider [.«所列类别含核实»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32660, 35105])

-- 类别 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列类别含技术
def paragraph_35358 : Clause :=
  clause 35358 "@35358" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32660, 35105])

-- 期限 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列期限至目的实现或依法规
def paragraph_35382 : Clause :=
  clause 35382 "@35382" "28a6293e014f247a" [
    express .parties .effect .provider [.«所列期限至目的实现或依法规»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32671, 35105])

-- 依据 · 韩国用户且预防调查欺诈犯罪滥用时，双方对应的效果为所列可用依据含正当利益
def paragraph_35485 : Clause :=
  clause 35485 "@35485" "08c055f867e1b3df" [
    express .parties .effect .provider [.«所列可用依据含正当利益»]
      { required := [.«韩国用户», .«预防调查欺诈犯罪滥用»] }] (sources := [32696, 35105])

-- 目的 · 韩国用户时，双方对应的效果为所列目的为履行法律程序及保护各方权益
def paragraph_35521 : Clause :=
  clause 35521 "@35521" "b181cd635c583bad" [
    express .parties .effect .provider [.«所列目的为履行法律程序及保护各方权益»]
      { required := [.«韩国用户»] }] (sources := [32652])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含账户
def paragraph_35723 : Clause :=
  clause 35723 "@35723" "4013c2c64912d495" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含第三方账户
def paragraph_35745 : Clause :=
  clause 35745 "@35745" "b684288d762474b7" [
    express .parties .effect .provider [.«所列类别含第三方账户»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含输入输出
def paragraph_35779 : Clause :=
  clause 35779 "@35779" "a6b58b16a1acbb51" [
    express .parties .effect .provider [.«所列类别含输入输出»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含通信
def paragraph_35800 : Clause :=
  clause 35800 "@35800" "9f9934ffc2317573" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含支付
def paragraph_35828 : Clause :=
  clause 35828 "@35828" "66d7b5bd67c11e3f" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含核实
def paragraph_35850 : Clause :=
  clause 35850 "@35850" "eb424190e82310c5" [
    express .parties .effect .provider [.«所列类别含核实»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 类别 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列类别含技术
def paragraph_35877 : Clause :=
  clause 35877 "@35877" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«所列类别含技术»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32660, 35521])

-- 期限 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列期限至履行法定义务所需期满或依法规
def paragraph_35901 : Clause :=
  clause 35901 "@35901" "67271646ea1fbeca" [
    express .parties .effect .provider [.«所列期限至履行法定义务所需期满或依法规»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32671, 35521])

-- 依据 · 韩国用户且履行法律程序及保护各方权益时，双方对应的效果为所列可用依据含法律特别规定或法定义务
def paragraph_36006 : Clause :=
  clause 36006 "@36006" "2945249e42010a09" [
    express .parties .effect .provider [.«所列可用依据含法律特别规定或法定义务»]
      { required := [.«韩国用户», .«履行法律程序及保护各方权益»] }] (sources := [32696, 35521])

-- 委托 · 韩国用户且同意委托且受托处理所需时，平台可能向所列境外受托人传数据
def paragraph_36126 : Clause :=
  clause 36126 "@36126" "39dde394925d9d3c" [
    express .provider .possibility .user [.«向所列境外受托人传数据»]
      { required := [.«韩国用户», .«同意委托», .«受托处理所需»] }] (sources := [32277])

-- 安全 · 韩国用户且委托处理时，平台应技术组织措施并与各受托人签约
def paragraph_36644 : Clause :=
  clause 36644 "@36644" "420d2bd3da891cd3" [
    express .provider .duty .user [.«技术组织措施并与各受托人签约»]
      { required := [.«韩国用户», .«委托处理»] }] (sources := [36126])

-- 法律 · 韩国用户且受托处理时，第三方应依法处理
def paragraph_36910 : Clause :=
  clause 36910 "14.2.(a)" "766e031d8bed5bac" [
    express .external .duty .user [.«依法处理»] { required := [.«韩国用户», .«受托处理»] }] (sources := [36644])

-- 限制 · 韩国用户且受托处理时，第三方不得超同意用途处理
def paragraph_36961 : Clause :=
  clause 36961 "14.2.(b)" "d88369f1104b404a" [
    express .external .ban .user [.«超同意用途处理»]
      { required := [.«韩国用户», .«受托处理»] }] (sources := [36644])

-- 技术 · 韩国用户且受托处理时，第三方应采取适当安全措施
def paragraph_37063 : Clause :=
  clause 37063 "14.2.(c)" "23566db2d64b81f2" [
    express .external .duty .user [.«采取适当安全措施»]
      { required := [.«韩国用户», .«受托处理»] }] (sources := [36644])

-- 销毁 · 韩国用户且受托处理，目的实现或留用期满时，第三方应最早触发时销毁
def paragraph_37155 : Clause :=
  clause 37155 "14.2.(d)" "2afa383376f95c0c" [
    express .external .duty .user [.«最早触发时销毁»]
      { required := [.«韩国用户», .«受托处理»],
        alternatives := [.«目的实现», .«留用期满»] }] (sources := [36644])

-- 撤回 · 韩国用户时，用户可依韩国联系节反对委托或撤回
def paragraph_37299 : Clause :=
  clause 37299 "@37299" "d6084af4fce8ae6b" [
    express .user .permission .provider [.«依韩国联系节反对委托或撤回»] { required := [.«韩国用户»] },
    express .user .possibility .provider [.«使用范围受限或不利影响»]
      { required := [.«韩国用户», .«已反对或撤回委托»] }] (sources := [36126])

-- 境外 · 韩国项下境外委托
def paragraph_37695 : Clause :=
  clause 37695 "@37695" "26a68e7ed7962806" [] (sources := [32277]) (reason := "韩国项下境外委托")

-- 合同 · 韩国用户且订立履行合同需处理存储时，平台可能向境外受托人委托处理
def paragraph_37783 : Clause :=
  clause 37783 "@37783" "a299409d11d419a2" [
    express .provider .possibility .user [.«向境外受托人委托处理»]
      { required := [.«韩国用户», .«订立履行合同需处理存储»] }] (sources := [37695])
    (needs := ["文列韩国PIPA第28之8条"])

-- 表头 · 韩国委托接收人
def paragraph_38039 : Clause :=
  clause 38039 "@38039" "a5bc9496dce145e1" [] (sources := [37695]) (reason := "韩国委托接收人")

-- 表头 · 韩国转往国家地区
def paragraph_38050 : Clause :=
  clause 38050 "@38050" "be987135f1224454" [] (sources := [37695]) (reason := "韩国转往国家地区")

-- 表头 · 韩国传输时机方式
def paragraph_38110 : Clause :=
  clause 38110 "@38110" "f60ad667775b43dd" [] (sources := [37695]) (reason := "韩国传输时机方式")

-- 表头 · 韩国传输内容
def paragraph_38140 : Clause :=
  clause 38140 "@38140" "cff4d6ac72765c62" [] (sources := [37695]) (reason := "韩国传输内容")

-- 表头 · 韩国用途
def paragraph_38179 : Clause :=
  clause 38179 "@38179" "646915b5f2324ef9" [] (sources := [37695]) (reason := "韩国用途")

-- 表头 · 韩国留用期限
def paragraph_38194 : Clause :=
  clause 38194 "@38194" "7ab650a197369560" [] (sources := [37695]) (reason := "韩国留用期限")

-- 云端 · 韩国用户时，双方对应的效果为所列受托人为阿里云
def paragraph_38219 : Clause :=
  clause 38219 "@38219" "22556a56d5a9cbdb" [
    express .parties .effect .provider [.«所列受托人为阿里云»]
      { required := [.«韩国用户»] }] (sources := [38039])

-- 联系 · 阿里云合规邮箱
def paragraph_38233 : Clause :=
  clause 38233 "@38233" "a334c48789eb3f6f" [] (sources := [38219]) (reason := "阿里云合规邮箱")

-- 国家 · 韩国用户且委托阿里云时，双方对应的效果为列新加坡
def paragraph_38269 : Clause :=
  clause 38269 "@38269" "ca9f6563c7614c5e" [
    express .parties .effect .provider [.«列新加坡»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38050, 38219])

-- 国家 · 韩国用户且委托阿里云时，双方对应的效果为列美国
def paragraph_38279 : Clause :=
  clause 38279 "@38279" "769ee0d2650200ea" [
    express .parties .effect .provider [.«列美国»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38050, 38219])

-- 时机 · 韩国用户且委托阿里云时，双方对应的效果为必要时传输
def paragraph_38284 : Clause :=
  clause 38284 "@38284" "0101fef701a3ce27" [
    express .parties .effect .provider [.«必要时传输»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38110, 38219])

-- 方式 · 韩国用户且委托阿里云时，双方对应的效果为经接口传输
def paragraph_38300 : Clause :=
  clause 38300 "@38300" "94271fba32f21fa6" [
    express .parties .effect .provider [.«经接口传输»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38110, 38219])

-- 内容 · 韩国用户且委托阿里云时，双方对应的效果为所有个人信息
def paragraph_38325 : Clause :=
  clause 38325 "@38325" "d0f827b5cdb2f5c3" [
    express .parties .effect .provider [.«所有个人信息»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38140, 38219])

-- 目的 · 韩国用户且委托阿里云时，双方对应的效果为数据托管
def paragraph_38350 : Clause :=
  clause 38350 "@38350" "693a319b5cc4f246" [
    express .parties .effect .provider [.«数据托管»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38179, 38219])

-- 期间 · 韩国用户且委托阿里云时，双方对应的效果为至委托结束
def paragraph_38372 : Clause :=
  clause 38372 "@38372" "cc5b5357df67844b" [
    express .parties .effect .provider [.«至委托结束»]
      { required := [.«韩国用户», .«委托阿里云»] }] (sources := [38194, 38219])

-- 语音 · 原页联系域名结尾为ai点com，未验证可达性
def paragraph_38404 : Clause :=
  clause 38404 "@38404" "17632feea7915742" [
    express .parties .effect .provider [.«所列受托人为WisprAI»]
      { required := [.«韩国用户»] }] (sources := [38039])

-- 国家 · 韩国用户且委托WisprAI时，双方对应的效果为列美国
def paragraph_38453 : Clause :=
  clause 38453 "@38453" "769ee0d2650200ea" [
    express .parties .effect .provider [.«列美国»]
      { required := [.«韩国用户», .«委托WisprAI»] }] (sources := [38050, 38404])

-- 传输 · 韩国用户且委托WisprAI时，双方对应的效果为必要时经接口传输
def paragraph_38458 : Clause :=
  clause 38458 "@38458" "cecb2b9c3007e94a" [
    express .parties .effect .provider [.«必要时经接口传输»]
      { required := [.«韩国用户», .«委托WisprAI»] }] (sources := [38110, 38404])

-- 内容 · 韩国用户且委托WisprAI时，双方对应的效果为语音内容
def paragraph_38499 : Clause :=
  clause 38499 "@38499" "5b1a9b04869ec9f3" [
    express .parties .effect .provider [.«语音内容»]
      { required := [.«韩国用户», .«委托WisprAI»] }] (sources := [38140, 38404])

-- 目的 · 韩国用户且委托WisprAI时，双方对应的效果为语音转文字
def paragraph_38514 : Clause :=
  clause 38514 "@38514" "a97f69e194c5f3f1" [
    express .parties .effect .provider [.«语音转文字»]
      { required := [.«韩国用户», .«委托WisprAI»] }] (sources := [38179, 38404])

-- 期间 · 韩国用户且委托WisprAI时，双方对应的效果为即时
def paragraph_38538 : Clause :=
  clause 38538 "@38538" "4884d03073b08590" [
    express .parties .effect .provider [.«即时»]
      { required := [.«韩国用户», .«委托WisprAI»] }] (sources := [38194, 38404])

-- 模型 · 韩国用户时，双方对应的效果为所列受托人为Anthropic
def paragraph_38546 : Clause :=
  clause 38546 "@38546" "8c05f6cbf46d4e7b" [
    express .parties .effect .provider [.«所列受托人为Anthropic»]
      { required := [.«韩国用户»] }] (sources := [38039])

-- 国家 · 韩国用户且委托Anthropic时，双方对应的效果为列美国
def paragraph_38580 : Clause :=
  clause 38580 "@38580" "769ee0d2650200ea" [
    express .parties .effect .provider [.«列美国»]
      { required := [.«韩国用户», .«委托Anthropic»] }] (sources := [38050, 38546])

-- 传输 · 韩国用户且委托Anthropic时，双方对应的效果为必要时经接口传输
def paragraph_38585 : Clause :=
  clause 38585 "@38585" "cecb2b9c3007e94a" [
    express .parties .effect .provider [.«必要时经接口传输»]
      { required := [.«韩国用户», .«委托Anthropic»] }] (sources := [38110, 38546])

-- 内容 · 韩国用户且委托Anthropic时，双方对应的效果为输入输出
def paragraph_38626 : Clause :=
  clause 38626 "@38626" "ae6328a6a6e99682" [
    express .parties .effect .provider [.«输入输出»]
      { required := [.«韩国用户», .«委托Anthropic»] }] (sources := [38140, 38546])

-- 目的 · 韩国用户且委托Anthropic时，双方对应的效果为大语言模型服务
def paragraph_38645 : Clause :=
  clause 38645 "@38645" "edff9905f8704d1d" [
    express .parties .effect .provider [.«大语言模型服务»]
      { required := [.«韩国用户», .«委托Anthropic»] }] (sources := [38179, 38546])

-- 期间 · 韩国用户且委托Anthropic时，双方对应的效果为即时
def paragraph_38675 : Clause :=
  clause 38675 "@38675" "4884d03073b08590" [
    express .parties .effect .provider [.«即时»]
      { required := [.«韩国用户», .«委托Anthropic»] }] (sources := [38194, 38546])

-- 模型 · 韩国用户时，双方对应的效果为所列受托人为OpenAI
def paragraph_38683 : Clause :=
  clause 38683 "@38683" "35b40dcf7d722265" [
    express .parties .effect .provider [.«所列受托人为OpenAI»]
      { required := [.«韩国用户»] }] (sources := [38039])

-- 国家 · 韩国用户且委托OpenAI时，双方对应的效果为列美国
def paragraph_38711 : Clause :=
  clause 38711 "@38711" "769ee0d2650200ea" [
    express .parties .effect .provider [.«列美国»]
      { required := [.«韩国用户», .«委托OpenAI»] }] (sources := [38050, 38683])

-- 传输 · 韩国用户且委托OpenAI时，双方对应的效果为必要时经接口传输
def paragraph_38716 : Clause :=
  clause 38716 "@38716" "cecb2b9c3007e94a" [
    express .parties .effect .provider [.«必要时经接口传输»]
      { required := [.«韩国用户», .«委托OpenAI»] }] (sources := [38110, 38683])

-- 内容 · 韩国用户且委托OpenAI时，双方对应的效果为输入输出
def paragraph_38757 : Clause :=
  clause 38757 "@38757" "ae6328a6a6e99682" [
    express .parties .effect .provider [.«输入输出»]
      { required := [.«韩国用户», .«委托OpenAI»] }] (sources := [38140, 38683])

-- 目的 · 韩国用户且委托OpenAI时，双方对应的效果为大语言模型服务
def paragraph_38776 : Clause :=
  clause 38776 "@38776" "edff9905f8704d1d" [
    express .parties .effect .provider [.«大语言模型服务»]
      { required := [.«韩国用户», .«委托OpenAI»] }] (sources := [38179, 38683])

-- 期间 · 韩国用户且委托OpenAI时，双方对应的效果为即时
def paragraph_38806 : Clause :=
  clause 38806 "@38806" "4884d03073b08590" [
    express .parties .effect .provider [.«即时»]
      { required := [.«韩国用户», .«委托OpenAI»] }] (sources := [38194, 38683])

-- 模型 · 韩国用户时，双方对应的效果为所列受托人为Google
def paragraph_38814 : Clause :=
  clause 38814 "@38814" "b83efc0be6b037dc" [
    express .parties .effect .provider [.«所列受托人为Google»]
      { required := [.«韩国用户»] }] (sources := [38039])

-- 联系 · 谷歌法律通知邮箱
def paragraph_38821 : Clause :=
  clause 38821 "@38821" "09b9a96169944a97" [] (sources := [38814]) (reason := "谷歌法律通知邮箱")

-- 国家 · 韩国用户且委托Google时，双方对应的效果为列美国
def paragraph_38848 : Clause :=
  clause 38848 "@38848" "769ee0d2650200ea" [
    express .parties .effect .provider [.«列美国»]
      { required := [.«韩国用户», .«委托Google»] }] (sources := [38050, 38814])

-- 传输 · 韩国用户且委托Google时，双方对应的效果为必要时经接口传输
def paragraph_38853 : Clause :=
  clause 38853 "@38853" "cecb2b9c3007e94a" [
    express .parties .effect .provider [.«必要时经接口传输»]
      { required := [.«韩国用户», .«委托Google»] }] (sources := [38110, 38814])

-- 内容 · 韩国用户且委托Google时，双方对应的效果为输入输出
def paragraph_38894 : Clause :=
  clause 38894 "@38894" "ae6328a6a6e99682" [
    express .parties .effect .provider [.«输入输出»]
      { required := [.«韩国用户», .«委托Google»] }] (sources := [38140, 38814])

-- 目的 · 韩国用户且委托Google时，双方对应的效果为大语言模型服务
def paragraph_38913 : Clause :=
  clause 38913 "@38913" "edff9905f8704d1d" [
    express .parties .effect .provider [.«大语言模型服务»]
      { required := [.«韩国用户», .«委托Google»] }] (sources := [38179, 38814])

-- 期间 · 韩国用户且委托Google时，双方对应的效果为即时
def paragraph_38943 : Clause :=
  clause 38943 "@38943" "4884d03073b08590" [
    express .parties .effect .provider [.«即时»]
      { required := [.«韩国用户», .«委托Google»] }] (sources := [38194, 38814])

-- 境外 · 韩国项下向境外第三方提供
def paragraph_39011 : Clause :=
  clause 39011 "@39011" "d95787a879d61321" [] (sources := [32277]) (reason := "韩国项下向境外第三方提供")

-- 提供 · 韩国用户且事先同意跨境时，平台可能向境外提供
def paragraph_39084 : Clause :=
  clause 39084 "@39084" "a5a9492a55e31107" [
    express .provider .possibility .user [.«向境外提供»] { required := [.«韩国用户», .«事先同意跨境»] },
    express .user .permission .provider [.«依韩国联系节反对跨境或撤回同意»] { required := [.«韩国用户»] },
    express .user .possibility .provider [.«范围受限使用不利»]
      { required := [.«韩国用户», .«已反对或撤回跨境»] }] (sources := [39011])
    (needs := ["文列韩国PIPA第28之8条"])

-- 安全 · 韩国用户且跨境传输时，平台应采取措施确保依法依政策传输确保第三方保密安全
def paragraph_39598 : Clause :=
  clause 39598 "@39598" "4a817050e7a9f204" [
    express .provider .duty .user [.«采取措施确保依法依政策传输确保第三方保密安全»]
      { required := [.«韩国用户», .«跨境传输»] }] (sources := [39011])

-- 即时 · 韩国用户且使用Accio即时通信且事先同意跨境时，平台对应的效果为向下列对象提供个人信息
def paragraph_39981 : Clause :=
  clause 39981 "@39981" "9c17acdcb3ca77fc" [
    express .provider .effect .user [.«向下列对象提供个人信息»]
      { required := [.«韩国用户», .«使用Accio即时通信», .«事先同意跨境»] }] (sources := [39011])

-- 表头 · 韩国即时服务接收人
def paragraph_40118 : Clause :=
  clause 40118 "@40118" "da1ba24e00f0b80d" [] (sources := [39981]) (reason := "韩国即时服务接收人")

-- 表头 · 转入地区
def paragraph_40129 : Clause :=
  clause 40129 "@40129" "be987135f1224454" [] (sources := [39981]) (reason := "转入地区")

-- 表头 · 时机方式
def paragraph_40189 : Clause :=
  clause 40189 "@40189" "f60ad667775b43dd" [] (sources := [39981]) (reason := "时机方式")

-- 表头 · 信息类别
def paragraph_40219 : Clause :=
  clause 40219 "@40219" "cff4d6ac72765c62" [] (sources := [39981]) (reason := "信息类别")

-- 表头 · 使用目的
def paragraph_40258 : Clause :=
  clause 40258 "@40258" "646915b5f2324ef9" [] (sources := [39981]) (reason := "使用目的")

-- 表头 · 留用期间
def paragraph_40273 : Clause :=
  clause 40273 "@40273" "7ab650a197369560" [] (sources := [39981]) (reason := "留用期间")

-- 钉钉 · 韩国用户且使用Accio即时通信时，双方对应的效果为钉钉科技与钉钉中国为接收方
def paragraph_40298 : Clause :=
  clause 40298 "@40298" "dd423bd8d577be4b" [
    express .parties .effect .provider [.«钉钉科技与钉钉中国为接收方»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40118])

-- 地区 · 韩国用户且使用Accio即时通信时，双方对应的效果为转往中国大陆
def paragraph_40378 : Clause :=
  clause 40378 "@40378" "3dad20cbfdc5eb56" [
    express .parties .effect .provider [.«转往中国大陆»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40129, 40298])

-- 传输 · 韩国用户且使用Accio即时通信时，双方对应的效果为必要时经接口传输
def paragraph_40393 : Clause :=
  clause 40393 "@40393" "cecb2b9c3007e94a" [
    express .parties .effect .provider [.«必要时经接口传输»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40189, 40298])

-- 账户 · 韩国用户且使用Accio即时通信时，双方对应的效果为含账户信息
def paragraph_40434 : Clause :=
  clause 40434 "@40434" "4013c2c64912d495" [
    express .parties .effect .provider [.«含账户信息»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40219, 40298])

-- 联系 · 韩国用户且使用Accio即时通信时，双方对应的效果为含联系信息
def paragraph_40456 : Clause :=
  clause 40456 "@40456" "fda4a05d6cd73178" [
    express .parties .effect .provider [.«含联系信息»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40219, 40298])

-- 技术 · 韩国用户且使用Accio即时通信时，双方对应的效果为含技术信息
def paragraph_40478 : Clause :=
  clause 40478 "@40478" "acfd24c2f1bf2bab" [
    express .parties .effect .provider [.«含技术信息»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40219, 40298])

-- 用途 · 韩国用户且使用Accio即时通信时，双方对应的效果为即时通信服务
def paragraph_40502 : Clause :=
  clause 40502 "@40502" "3325839d5af80b47" [
    express .parties .effect .provider [.«即时通信服务»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40258, 40298])

-- 期限 · 韩国用户且使用Accio即时通信时，双方对应的效果为至服务结束
def paragraph_40529 : Clause :=
  clause 40529 "@40529" "bd49b297a6039b9d" [
    express .parties .effect .provider [.«至服务结束»]
      { required := [.«韩国用户», .«使用Accio即时通信»] }] (sources := [40273, 40298])

-- 追加 · 韩国用户时，平台对应的效果为限同意范围使用提供
def paragraph_40616 : Clause :=
  clause 40616 "@40616" "512d0e7b3dc2a8d4" [
    express .provider .effect .user [.«限同意范围使用提供»] { required := [.«韩国用户»] },
    express .provider .possibility .user [.«无同意合理相关追加使用提供»]
      { required := [.«韩国用户», .«依文列法律且与初始目的合理相关», .«综合考虑下列因素»] }] (sources := [32277])
    (needs := ["文列韩国PIPA第15及17条"])

-- 相关 · 韩国用户且拟追加使用提供时，平台应考虑初始目的关联
def paragraph_40971 : Clause :=
  clause 40971 "@40971" "dbe925bc2dfdc255" [
    express .provider .duty .user [.«考虑初始目的关联»]
      { required := [.«韩国用户», .«拟追加使用提供»] }] (sources := [40616])

-- 可预见 · 韩国用户且拟追加使用提供时，平台应考虑收集情形惯例可预见性
def paragraph_41063 : Clause :=
  clause 41063 "@41063" "b905bdc864147d14" [
    express .provider .duty .user [.«考虑收集情形惯例可预见性»]
      { required := [.«韩国用户», .«拟追加使用提供»] }] (sources := [40616])

-- 利益 · 韩国用户且拟追加使用提供时，平台应考虑是否不公平侵害利益
def paragraph_41230 : Clause :=
  clause 41230 "@41230" "5545c9861f48846b" [
    express .provider .duty .user [.«考虑是否不公平侵害利益»]
      { required := [.«韩国用户», .«拟追加使用提供»] }] (sources := [40616])

-- 安全 · 韩国用户且拟追加使用提供时，平台应考虑化名加密等安全措施
def paragraph_41310 : Clause :=
  clause 41310 "@41310" "8310b903f91d43be" [
    express .provider .duty .user [.«考虑化名加密等安全措施»]
      { required := [.«韩国用户», .«拟追加使用提供»] }] (sources := [40616])

-- 综合 · 韩国用户且拟追加使用提供时，平台应慎重综合考虑法规目的方法类别同意告知影响及保护
def paragraph_41403 : Clause :=
  clause 41403 "@41403" "95d36c751a15bf9b" [
    express .provider .duty .user [.«慎重综合考虑法规目的方法类别同意告知影响及保护»]
      { required := [.«韩国用户», .«拟追加使用提供»] }] (sources := [40616])

-- 年龄 · 韩国用户时，平台对应的效果为面向成人并列不主动收集未满十四信息
def paragraph_42004 : Clause :=
  clause 42004 "@42004" "f8e46c96d2105e71" [
    express .provider .effect .user [.«面向成人并列不主动收集未满十四信息»] { required := [.«韩国用户»] },
    express .guardian .advice .provider [.«联系保护邮箱删除»]
      { required := [.«韩国用户», .«未满十四未经监护同意提供信息»] }] (sources := [32277])

-- 措施 · 韩国规则补充第五节
def paragraph_42465 : Clause :=
  clause 42465 "@42465" "c34bc10a957b21ce" [] (sources := [32277]) (reason := "韩国规则补充第五节")

-- 组织 · 韩国用户时，平台对应的效果为内管制度专职部门定期培训
def paragraph_42666 : Clause :=
  clause 42666 "@42666" "2a73a3a80433a60f" [
    express .provider .effect .user [.«内管制度专职部门定期培训»]
      { required := [.«韩国用户»] }] (sources := [42465])

-- 技术 · 韩国用户时，平台对应的效果为访问控制加密安全程序
def paragraph_42848 : Clause :=
  clause 42848 "@42848" "816952c3512451db" [
    express .provider .effect .user [.«访问控制加密安全程序»] { required := [.«韩国用户»] }] (sources := [42465])

-- 物理 · 韩国用户时，平台对应的效果为服务器机房等出入控制
def paragraph_43055 : Clause :=
  clause 43055 "@43055" "759ba12e31082a18" [
    express .provider .effect .user [.«服务器机房等出入控制»] { required := [.«韩国用户»] }] (sources := [42465])

-- 期限 · 韩国用户，持续正当利益或继续提供服务或法律要求时，平台对应的效果为保留个人信息
def paragraph_43231 : Clause :=
  clause 43231 "@43231" "133114f1c2efce36" [
    express .provider .effect .user [.«保留个人信息»]
      { required := [.«韩国用户»],
        alternatives := [.«持续正当利益», .«继续提供服务», .«法律要求»] }] (sources := [32277])

-- 表头 · 业务记录
def paragraph_43576 : Clause :=
  clause 43576 "@43576" "b349869760c5cfcd" [] (sources := [43231]) (reason := "业务记录")

-- 表头 · 条文列举法律
def paragraph_43593 : Clause :=
  clause 43593 "@43593" "a5d2a34acca3094f" [] (sources := [43231]) (reason := "条文列举法律")

-- 表头 · 保留期
def paragraph_43609 : Clause :=
  clause 43609 "@43609" "f12bcc227b4715ec" [] (sources := [43231]) (reason := "保留期")

-- 访问 · 韩国用户时，双方对应的效果为含网站应用访问史
def paragraph_43627 : Clause :=
  clause 43627 "@43627" "276050dcbb827e8c" [
    express .parties .effect .provider [.«含网站应用访问史»] { required := [.«韩国用户»] }] (sources := [43576])

-- 法源 · 韩国用户且网站应用访问史时，双方对应的效果为列通信秘密保护法
def paragraph_43657 : Clause :=
  clause 43657 "@43657" "91a47f3ee75b026c" [
    express .parties .effect .provider [.«列通信秘密保护法»]
      { required := [.«韩国用户», .«网站应用访问史»] }] (sources := [43593, 43627])

-- 期限 · 韩国用户且网站应用访问史时，双方对应的效果为三个月
def paragraph_43698 : Clause :=
  clause 43698 "@43698" "e265f83968bf4447" [
    express .parties .effect .provider [.«三个月»]
      { required := [.«韩国用户», .«网站应用访问史»] }] (sources := [43609, 43627])

-- 交易 · 韩国用户时，双方对应的效果为含交易账簿凭证
def paragraph_43715 : Clause :=
  clause 43715 "@43715" "91346bbf3ef64215" [
    express .parties .effect .provider [.«含交易账簿凭证»] { required := [.«韩国用户»] }] (sources := [43576])

-- 法源 · 韩国用户且交易账簿凭证时，双方对应的效果为列国税基本法
def paragraph_43771 : Clause :=
  clause 43771 "@43771" "b3e0dcc026b842d1" [
    express .parties .effect .provider [.«列国税基本法»]
      { required := [.«韩国用户», .«交易账簿凭证»] }] (sources := [43593, 43715])

-- 期限 · 韩国用户且交易账簿凭证时，双方对应的效果为五年
def paragraph_43803 : Clause :=
  clause 43803 "@43803" "97d77eca90750fcc" [
    express .parties .effect .provider [.«五年»]
      { required := [.«韩国用户», .«交易账簿凭证»] }] (sources := [43609, 43715])

-- 支出 · 韩国用户时，双方对应的效果为含经营等收入支出证明
def paragraph_43818 : Clause :=
  clause 43818 "@43818" "3cb797f531036533" [
    express .parties .effect .provider [.«含经营等收入支出证明»]
      { required := [.«韩国用户»] }] (sources := [43576])

-- 法源 · 韩国用户且经营等收入支出证明时，双方对应的效果为列所得税法
def paragraph_43899 : Clause :=
  clause 43899 "@43899" "46b40a8581d5c5ae" [
    express .parties .effect .provider [.«列所得税法»]
      { required := [.«韩国用户», .«经营等收入支出证明»] }] (sources := [43593, 43818])

-- 期限 · 韩国用户且经营等收入支出证明时，双方对应的效果为五年
def paragraph_43914 : Clause :=
  clause 43914 "@43914" "97d77eca90750fcc" [
    express .parties .effect .provider [.«五年»]
      { required := [.«韩国用户», .«经营等收入支出证明»] }] (sources := [43609, 43818])

-- 票据 · 韩国用户时，双方对应的效果为含账簿发票收据
def paragraph_43929 : Clause :=
  clause 43929 "@43929" "ccdc43654eeff472" [
    express .parties .effect .provider [.«含账簿发票收据»] { required := [.«韩国用户»] }] (sources := [43576])

-- 法源 · 韩国用户且账簿发票收据时，双方对应的效果为列增值税法
def paragraph_43964 : Clause :=
  clause 43964 "@43964" "ad5f759fc6fd6271" [
    express .parties .effect .provider [.«列增值税法»]
      { required := [.«韩国用户», .«账簿发票收据»] }] (sources := [43593, 43929])

-- 期限 · 韩国用户且账簿发票收据时，双方对应的效果为五年
def paragraph_43984 : Clause :=
  clause 43984 "@43984" "97d77eca90750fcc" [
    express .parties .effect .provider [.«五年»]
      { required := [.«韩国用户», .«账簿发票收据»] }] (sources := [43609, 43929])

-- 金融 · 韩国用户时，双方对应的效果为含电子金融交易记录
def paragraph_43999 : Clause :=
  clause 43999 "@43999" "ff95b8f269b3f7ee" [
    express .parties .effect .provider [.«含电子金融交易记录»]
      { required := [.«韩国用户»] }] (sources := [43576])

-- 法源 · 韩国用户且电子金融交易记录时，双方对应的效果为列电子金融交易法
def paragraph_44044 : Clause :=
  clause 44044 "@44044" "6414fb91264c8d74" [
    express .parties .effect .provider [.«列电子金融交易法»]
      { required := [.«韩国用户», .«电子金融交易记录»] }] (sources := [43593, 43999])

-- 期限 · 韩国用户且电子金融交易记录时，双方对应的效果为最长五年
def paragraph_44081 : Clause :=
  clause 44081 "@44081" "da6c4f3708d9536f" [
    express .parties .effect .provider [.«最长五年»]
      { required := [.«韩国用户», .«电子金融交易记录»] }] (sources := [43609, 43999])

-- 删除 · 以下以先发生者为准
def paragraph_44104 : Clause :=
  clause 44104 "@44104" "a15dc9bcd0983586" [] (sources := [32277]) (reason := "以下以先发生者为准")

-- 目的 · 韩国用户且不再需要保留时，平台应删除或匿名化信息
def paragraph_44124 : Clause :=
  clause 44124 "14.7.(a)" "4bed021a01cc2709" [
    express .provider .duty .user [.«删除或匿名化信息»]
      { required := [.«韩国用户», .«不再需要保留»] }] (sources := [44104])

-- 请求 · 韩国用户且请求删除，排除负有保留义务时，平台应删除或匿名化信息
def paragraph_44283 : Clause :=
  clause 44283 "14.7.(b)" "3abac71e15de09ca" [
    express .provider .duty .user [.«删除或匿名化信息»]
      { required := [.«韩国用户», .«请求删除»],
        excluded := [.«负有保留义务»] }] (sources := [44104])

-- 程序 · 以下列删除办法
def paragraph_44517 : Clause :=
  clause 44517 "@44517" "6e5627dc6329fdcc" [] (sources := [32277]) (reason := "以下列删除办法")

-- 十日 · 韩国用户且请求注销或删除账户时，平台应十天内按请求采取行动
def paragraph_44599 : Clause :=
  clause 44599 "@44599" "58820d5912b56e02" [
    express .provider .duty .user [.«十天内按请求采取行动»] { required := [.«韩国用户», .«请求注销或删除账户»] },
    express .provider .ban .user [.«开始删除流程»] { required := [.«韩国用户», .«争议未结束»] },
    express .provider .duty .user [.«删除个人信息»]
      { required := [.«韩国用户», .«收集目的实现», .«已满足保留期»],
        excluded := [.«争议未结束»] }] (sources := [44517])

-- 方法 · 韩国用户且删除个人信息时，平台应电子不可恢复销毁或匿名纸质粉碎焚烧
def paragraph_45038 : Clause :=
  clause 45038 "@45038" "f0e9bbdb9aff22d7" [
    express .provider .duty .user [.«电子不可恢复销毁或匿名纸质粉碎焚烧»]
      { required := [.«韩国用户», .«删除个人信息»] }] (sources := [44517])

-- 附加 · 韩国法律项下补充第八节
def paragraph_45266 : Clause :=
  clause 45266 "@45266" "abc895293321edc9" [] (sources := [32277]) (reason := "韩国法律项下补充第八节")

-- 请求 · 韩国用户时，用户可请求确认是否处理并要求访问转移
def paragraph_45417 : Clause :=
  clause 45417 "@45417" "a391c93229895316" [
    express .user .claim .provider [.«确认是否处理并要求访问转移»]
      { required := [.«韩国用户»] }] (sources := [45266])

-- 暂停 · 韩国用户时，用户可请求暂停处理
def paragraph_45547 : Clause :=
  clause 45547 "@45547" "5e14fd8a17f0db82" [
    express .user .claim .provider [.«暂停处理»] { required := [.«韩国用户»] }] (sources := [45266])

-- 救济 · 韩国用户且处理致损时，用户可请求迅速公平程序适当救济
def paragraph_45610 : Clause :=
  clause 45610 "@45610" "c0c052a05117fce1" [
    express .user .claim .provider [.«迅速公平程序适当救济»]
      { required := [.«韩国用户», .«处理致损»] }] (sources := [45266])

-- 联系 · 韩国用户时，用户可通过保护邮箱联系专职部门
def paragraph_45775 : Clause :=
  clause 45775 "@45775" "1b873e098d030373" [
    express .user .permission .provider [.«通过保护邮箱联系专职部门»]
      { required := [.«韩国用户»] }] (sources := [32277])

-- 咨询 · 韩国报告与咨询渠道
def paragraph_45989 : Clause :=
  clause 45989 "@45989" "4b3d2129084813cb" [] (sources := [32277]) (reason := "韩国报告与咨询渠道")

-- 举报 · 韩国用户时，用户可联系韩国KISA举报中心
def paragraph_46098 : Clause :=
  clause 46098 "@46098" "4a1a702bb0970984" [
    express .user .permission .provider [.«联系韩国KISA举报中心»]
      { required := [.«韩国用户»] }] (sources := [45989])

-- 调解 · 韩国用户时，用户可联系韩国争议调解委员会
def paragraph_46203 : Clause :=
  clause 46203 "@46203" "3c0d5c11b8142785" [
    express .user .permission .provider [.«联系韩国争议调解委员会»]
      { required := [.«韩国用户»] }] (sources := [45989])

-- 检察 · 韩国用户时，用户可联系韩国检察机关网络部门
def paragraph_46310 : Clause :=
  clause 46310 "@46310" "2b78cc89220ef9e5" [
    express .user .permission .provider [.«联系韩国检察机关网络部门»]
      { required := [.«韩国用户»] }] (sources := [45989])

-- 警方 · 韩国用户时，用户可联系韩国警察网络调查部门
def paragraph_46416 : Clause :=
  clause 46416 "@46416" "dc36a06d171682ee" [
    express .user .permission .provider [.«联系韩国警察网络调查部门»]
      { required := [.«韩国用户»] }] (sources := [45989])

-- 修订 · 平台有权随时修订
def paragraph_46551 : Clause :=
  clause 46551 "@46551" "f33aad6dffff3a9c" [
    express .provider .power .user [.«随时修订»],
    express .provider .duty .user [.«按重要性依法适当通知»] { required := [.«更新隐私政策»] },
    express .parties .effect .provider [.«通知即生效»] { required := [.«已通知»], excluded := [.«通知另有说明»] },
    express .provider .duty .user [.«取得同意»] { required := [.«重大变更», .«降低既往信息保护»] }]

-- 签约 · 注册用户时，双方对应的效果为与Accio全球科技签约
def paragraph_47169 : Clause :=
  clause 47169 "@47169" "22e234295f3750a1" [
    express .parties .effect .provider [.«与Accio全球科技签约»] { required := [.«注册用户»] },
    express .user .advice .provider [.«经保护邮箱联系行权»]]

-- 联系 · 用户可联系数据保护负责人
def paragraph_47350 : Clause :=
  clause 47350 "@47350" "d29dba2c4a3a80f9" [
    express .user .permission .provider [.«联系数据保护负责人»]]

-- 语言 · 其他语种冲突时，双方适用顺序为本政策英文优先
def paragraph_47552 : Clause :=
  clause 47552 "@47552" "6839225ae5194991" [
    express .parties .priority .provider [.«本政策英文优先»]
      { required := [.«其他语种冲突»] }
      (takesPriority := ["隐私政策第17节"])]
    (needs := ["隐私政策第17节"])

def agreement : Agreement where
  version := "alibaba-accio-privacy-us-14d824cc65ee31df"
  operator := "Accio Global Technology Pte. Ltd. 及其关联公司"
  clauses := [
    paragraph_87, paragraph_93, paragraph_172, paragraph_344,
    paragraph_674, paragraph_850, paragraph_1371, paragraph_1678,
    paragraph_1816, paragraph_1942, paragraph_2144, paragraph_2575,
    paragraph_2748, paragraph_2896, paragraph_3092, paragraph_3459,
    paragraph_3628, paragraph_3944, paragraph_4189, paragraph_4473,
    paragraph_5040, paragraph_5218, paragraph_5721, paragraph_5972,
    paragraph_6188, paragraph_6443, paragraph_7002, paragraph_7302,
    paragraph_7363, paragraph_7404, paragraph_7468, paragraph_7598,
    paragraph_7673, paragraph_7761, paragraph_7903, paragraph_7943,
    paragraph_8072, paragraph_8134, paragraph_8210, paragraph_8400,
    paragraph_8573, paragraph_9184, paragraph_9368, paragraph_9972,
    paragraph_10487, paragraph_10868, paragraph_11108, paragraph_11793,
    paragraph_12041, paragraph_12578, paragraph_13184, paragraph_13671,
    paragraph_14573, paragraph_14966, paragraph_15198, paragraph_15378,
    paragraph_15822, paragraph_15858, paragraph_16032, paragraph_16119,
    paragraph_16323, paragraph_16708, paragraph_16771, paragraph_17107,
    paragraph_17625, paragraph_17804, paragraph_18125, paragraph_18286,
    paragraph_18354, paragraph_18384, paragraph_18425, paragraph_18570,
    paragraph_18803, paragraph_18985, paragraph_19099, paragraph_19405,
    paragraph_19675, paragraph_19911, paragraph_20540, paragraph_20866,
    paragraph_21398, paragraph_21712, paragraph_22705, paragraph_23113,
    paragraph_23220, paragraph_23410, paragraph_23478, paragraph_23586,
    paragraph_23887, paragraph_24993, paragraph_25381, paragraph_25699,
    paragraph_26145, paragraph_26572, paragraph_27045, paragraph_27404,
    paragraph_27794, paragraph_28018, paragraph_28282, paragraph_28290,
    paragraph_28301, paragraph_28332, paragraph_28395, paragraph_28417,
    paragraph_28451, paragraph_28474, paragraph_28497, paragraph_28736,
    paragraph_28758, paragraph_28792, paragraph_28813, paragraph_28841,
    paragraph_28863, paragraph_28887, paragraph_28908, paragraph_29070,
    paragraph_29092, paragraph_29126, paragraph_29154, paragraph_29175,
    paragraph_29339, paragraph_29361, paragraph_29395, paragraph_29416,
    paragraph_29444, paragraph_29468, paragraph_29483, paragraph_29506,
    paragraph_29593, paragraph_29615, paragraph_29649, paragraph_29670,
    paragraph_29698, paragraph_29722, paragraph_29735, paragraph_30018,
    paragraph_30040, paragraph_30074, paragraph_30095, paragraph_30123,
    paragraph_30147, paragraph_30168, paragraph_30288, paragraph_30310,
    paragraph_30344, paragraph_30372, paragraph_30394, paragraph_30421,
    paragraph_30445, paragraph_30466, paragraph_30668, paragraph_30690,
    paragraph_30724, paragraph_30745, paragraph_30773, paragraph_30795,
    paragraph_30822, paragraph_30846, paragraph_30897, paragraph_30994,
    paragraph_31109, paragraph_31208, paragraph_31243, paragraph_31506,
    paragraph_31731, paragraph_31876, paragraph_31970, paragraph_32061,
    paragraph_32277, paragraph_32379, paragraph_32652, paragraph_32660,
    paragraph_32671, paragraph_32696, paragraph_32727, paragraph_32790,
    paragraph_32812, paragraph_32846, paragraph_32949, paragraph_32973,
    paragraph_33212, paragraph_33234, paragraph_33268, paragraph_33289,
    paragraph_33317, paragraph_33339, paragraph_33363, paragraph_33466,
    paragraph_33490, paragraph_33652, paragraph_33674, paragraph_33708,
    paragraph_33736, paragraph_33817, paragraph_33841, paragraph_34005,
    paragraph_34027, paragraph_34061, paragraph_34082, paragraph_34110,
    paragraph_34134, paragraph_34218, paragraph_34242, paragraph_34329,
    paragraph_34351, paragraph_34385, paragraph_34406, paragraph_34434,
    paragraph_34458, paragraph_34542, paragraph_34566, paragraph_34849,
    paragraph_34871, paragraph_34905, paragraph_34926, paragraph_34954,
    paragraph_34978, paragraph_35081, paragraph_35105, paragraph_35225,
    paragraph_35247, paragraph_35281, paragraph_35309, paragraph_35331,
    paragraph_35358, paragraph_35382, paragraph_35485, paragraph_35521,
    paragraph_35723, paragraph_35745, paragraph_35779, paragraph_35800,
    paragraph_35828, paragraph_35850, paragraph_35877, paragraph_35901,
    paragraph_36006, paragraph_36126, paragraph_36644, paragraph_36910,
    paragraph_36961, paragraph_37063, paragraph_37155, paragraph_37299,
    paragraph_37695, paragraph_37783, paragraph_38039, paragraph_38050,
    paragraph_38110, paragraph_38140, paragraph_38179, paragraph_38194,
    paragraph_38219, paragraph_38233, paragraph_38269, paragraph_38279,
    paragraph_38284, paragraph_38300, paragraph_38325, paragraph_38350,
    paragraph_38372, paragraph_38404, paragraph_38453, paragraph_38458,
    paragraph_38499, paragraph_38514, paragraph_38538, paragraph_38546,
    paragraph_38580, paragraph_38585, paragraph_38626, paragraph_38645,
    paragraph_38675, paragraph_38683, paragraph_38711, paragraph_38716,
    paragraph_38757, paragraph_38776, paragraph_38806, paragraph_38814,
    paragraph_38821, paragraph_38848, paragraph_38853, paragraph_38894,
    paragraph_38913, paragraph_38943, paragraph_39011, paragraph_39084,
    paragraph_39598, paragraph_39981, paragraph_40118, paragraph_40129,
    paragraph_40189, paragraph_40219, paragraph_40258, paragraph_40273,
    paragraph_40298, paragraph_40378, paragraph_40393, paragraph_40434,
    paragraph_40456, paragraph_40478, paragraph_40502, paragraph_40529,
    paragraph_40616, paragraph_40971, paragraph_41063, paragraph_41230,
    paragraph_41310, paragraph_41403, paragraph_42004, paragraph_42465,
    paragraph_42666, paragraph_42848, paragraph_43055, paragraph_43231,
    paragraph_43576, paragraph_43593, paragraph_43609, paragraph_43627,
    paragraph_43657, paragraph_43698, paragraph_43715, paragraph_43771,
    paragraph_43803, paragraph_43818, paragraph_43899, paragraph_43914,
    paragraph_43929, paragraph_43964, paragraph_43984, paragraph_43999,
    paragraph_44044, paragraph_44081, paragraph_44104, paragraph_44124,
    paragraph_44283, paragraph_44517, paragraph_44599, paragraph_45038,
    paragraph_45266, paragraph_45417, paragraph_45547, paragraph_45610,
    paragraph_45775, paragraph_45989, paragraph_46098, paragraph_46203,
    paragraph_46310, paragraph_46416, paragraph_46551, paragraph_47169,
    paragraph_47350, paragraph_47552]

end Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc
