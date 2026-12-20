import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_61 : Clause :=
  clause 61 "@61" "f5e1f6d1caa0d05c" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 范围 · 双方对应的效果为覆盖网站应用桌面及未来形态产品服务
def paragraph_72 : Clause :=
  clause 72 "@72" "ffdf3fa4b9bf5d05" [
    express .parties .effect .provider [.«覆盖网站应用桌面及未来形态产品服务»]]

-- 提示 · 用户被建议审慎阅读理解尤其免责权利限制争议等
def paragraph_200 : Clause :=
  clause 200 "@200" "b2d52fa8b9b20da6" [
    express .user .advice .provider [.«审慎阅读理解尤其免责权利限制争议等»],
    express .provider .possibility .user [.«加粗下划线或重要标识提示»]]

-- 同意 · 境内用户时，双方对应的效果为与第二条所定主体缔结约束性协议
def paragraph_298 : Clause :=
  clause 298 "@298" "2c729d384dceede7" [
    express .parties .effect .provider [.«与第二条所定主体缔结约束性协议»] { required := [.«境内用户»] },
    express .user .effect .provider [.«视为理解接受条款和更新»] { required := [.«安装使用更新等处点同意»] },
    express .user .permission .provider [.«就条款疑问联系平台»]]

-- 并入 · 虽正文段号按各章单列，依文内指向第三章第五段
def paragraph_507 : Clause :=
  clause 507 "1" "4e54b8fa9d57f971" [
    express .parties .effect .provider [.«产品受本文隐私及其他站内规则政策约束»],
    express .user .effect .provider [.«同意接受条款受其约束»] { required := [.«访问并使用产品»] },
    express .user .ban .provider [.«访问使用产品»] { required := [.«不接受全部条款»] },
    express .user .effect .provider [.«另受授权协议约束»]
      { required := [.«以国际站凭据注册登录»] }]
    (needs := ["授权协议@ADXUQ", "隐私政策@ADXPZ", "其他站内规则"])

-- 排除 · 满足下列任一条件排除接受与使用
def paragraph_739 : Clause :=
  clause 739 "2" "c2b423b25d01bf8b" [] (reason := "满足下列任一条件排除接受与使用")

-- 年龄 · 未达订约法龄时，用户不得访问使用产品、接受条款
def paragraph_777 : Clause :=
  clause 777 "2.(a)" "70fc4a9329447900" [
    express .user .ban .provider [.«访问使用产品», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [739])

-- 身份 · 排除企业或专业身份时，用户不得访问使用产品、接受条款
def paragraph_810 : Clause :=
  clause 810 "2.(b)" "960f7219d315ccb6" [
    express .user .ban .provider [.«访问使用产品», .«接受条款»] { excluded := [.«企业或专业身份»] },
    express .user .effect .provider [.«知悉不面向普通消费者»],
    express .user .possibility .provider [.«需授本地资源权限»],
    express .user .liability .provider [.«自行决定授撤权限全责»]] (sources := [739])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_953 : Clause :=
  clause 953 "3" "2a301293f4c40e05" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .provider .duty .user [.«在站公布通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] },
    express .provider .possibility .user [.«按配置版本自动更新或需用户操作»]]

-- 独立 · 另有单项条款时，双方对应的效果为单项服务适用对应文件
def paragraph_1107 : Clause :=
  clause 1107 "4" "b57a639bea8bd9a2" [
    express .parties .effect .provider [.«单项服务适用对应文件»] { required := [.«另有单项条款»] },
    express .user .duty .provider [.«另遵Hub条款»]
      { required := [.«使用Hub»] }]
    (needs := ["AgentHub使用条款@ADXH"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_1264 : Clause :=
  clause 1264 "5" "7ba0f6546682fac1" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议"])

-- 海外 · 注册地大陆以外时，双方对应的效果为本文不适用
def paragraph_1378 : Clause :=
  clause 1378 "6" "3a1bb6731a4d9134" [
    express .parties .effect .provider [.«本文不适用»]
      { required := [.«注册地大陆以外»] }]
    (needs := ["海外使用条款@ADX"])

-- 外部 · 第三方提供服务时，双方对应的效果为本文不适用适用第三方另示条款
def paragraph_1457 : Clause :=
  clause 1457 "7" "b5afa20bc998e28e" [
    express .parties .effect .provider [.«本文不适用适用第三方另示条款»] { required := [.«第三方提供服务»] }]

-- 主体 · 双方对应的效果为与杭州地网签约
def paragraph_1508 : Clause :=
  clause 1508 "1@1508" "7cd0d40382db9f74" [
    express .parties .effect .provider [.«与杭州地网签约»]]

-- 条件 · 使用指定服务时，用户应先注册会员
def paragraph_1546 : Clause :=
  clause 1546 "2@1546" "cade45a6d273a71c" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«另要求验证组织批准管理员指派等步骤», .«不预告限付费者或另设条件»],
    express .user .effect .provider [.«使用另受订阅协议约束»]
      { required := [.«订购付费服务»] }]
    (needs := ["订阅协议@ADXT"])

-- 差异 · 平台可能各地区服务范围不同
def paragraph_1756 : Clause :=
  clause 1756 "3@1756" "747fbd27cc9f9528" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证跨用户组织设备账户角色模式功能服务范围相同或可用»]]

-- 分层 · 平台有权限制拒绝或分级提供
def paragraph_1842 : Clause :=
  clause 1842 "4@1842" "a67558bffe3de009" [
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 平台有权无须预告推出调整升级设限暂停或停止
def paragraph_1900 : Clause :=
  clause 1900 "5@1900" "d0484d85c7aec8c5" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»],
    express .provider .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务»] },
    express .provider .disclaimer .user [.«保证功能模型流程集成或设备兼容持续»]]

-- 委托 · 相关主体可能代表平台提供部分服务含AI模式
def paragraph_2036 : Clause :=
  clause 2036 "6@2036" "5a9984f4131d2fbb" [
    express .group .possibility .user [.«代表平台提供部分服务含AI模式»],
    express .external .possibility .user [.«代表平台提供部分服务含AI模式»]]

-- 信息 · 提交或使用材料时，用户承担的责任为对提示指令本地文件浏览器等材料真实合法无害准确质量适当有效负责
def paragraph_2141 : Clause :=
  clause 2141 "1@2141" "4810ba660be0a434" [
    express .user .liability .provider [.«对提示指令本地文件浏览器等材料真实合法无害准确质量适当有效负责»]
      { required := [.«提交或使用材料»] },
    express .user .liability .provider [.«独担法律责任»]
      { required := [.«传输信息»],
        excluded := [.«法律另有规定»] },
    express .user .ban .provider [.«利用服务危及国家公共利益扰序侵权等违法»]]

-- 安全 · 用户不得传输危及国家安全泄密颠覆分裂内容
def paragraph_2382 : Clause :=
  clause 2382 "1(1)" "b923fe3057242dd7" [
    express .user .ban .provider [.«传输危及国家安全泄密颠覆分裂内容»] (ways := [.input])] (sources := [2141])

-- 荣誉 · 用户不得传输损害国家荣誉利益内容
def paragraph_2416 : Clause :=
  clause 2416 "1(2)" "01e39b4203dc21d2" [
    express .user .ban .provider [.«传输损害国家荣誉利益内容»] (ways := [.input])] (sources := [2141])

-- 民族 · 用户不得传输煽动民族仇恨歧视破坏团结内容
def paragraph_2432 : Clause :=
  clause 2432 "1(3)" "8631416ff736425b" [
    express .user .ban .provider [.«传输煽动民族仇恨歧视破坏团结内容»] (ways := [.input])] (sources := [2141])

-- 宗教 · 用户不得传输破坏宗教政策宣扬邪教迷信内容
def paragraph_2457 : Clause :=
  clause 2457 "1(4)" "f12214eecfad2865" [
    express .user .ban .provider [.«传输破坏宗教政策宣扬邪教迷信内容»] (ways := [.input])] (sources := [2141])

-- 秩序 · 用户不得传输谣言扰乱社会秩序破坏稳定内容
def paragraph_2482 : Clause :=
  clause 2482 "1(5)" "0b31b3bf00e522c1" [
    express .user .ban .provider [.«传输谣言扰乱社会秩序破坏稳定内容»] (ways := [.input])] (sources := [2141])

-- 暴力 · 用户不得传输淫秽色情赌博暴力凶杀恐怖教唆内容
def paragraph_2507 : Clause :=
  clause 2507 "1(6)" "db0c9fbe88b15643" [
    express .user .ban .provider [.«传输淫秽色情赌博暴力凶杀恐怖教唆内容»] (ways := [.input])] (sources := [2141])

-- 人身 · 用户不得传输侮辱诽谤侵害他人权益内容
def paragraph_2539 : Clause :=
  clause 2539 "1(7)" "0fa9463843f9073c" [
    express .user .ban .provider [.«传输侮辱诽谤侵害他人权益内容»] (ways := [.input])] (sources := [2141])

-- 其他 · 用户不得传输其他违法或违反公序良俗社会道德内容
def paragraph_2563 : Clause :=
  clause 2563 "1(8)" "0d0a6cc5e3e0b7c0" [
    express .user .ban .provider [.«传输其他违法或违反公序良俗社会道德内容»] (ways := [.input])] (sources := [2141])

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_2599 : Clause :=
  clause 2599 "2@2599" "95cebef49f3c2fa7" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 确认 · 用户承诺信息限制并确认平台裁量
def paragraph_2655 : Clause :=
  clause 2655 "3@2655" "12a97c9457107ba0" [] (reason := "用户承诺信息限制并确认平台裁量")

-- 机密 · 排除拥有所有必要权利同意授权时，用户不得传输披露机密敏感或未经授权个人信息
def paragraph_2669 : Clause :=
  clause 2669 "3(1)" "a6e05f4989123008" [
    express .user .ban .provider [.«传输披露机密敏感或未经授权个人信息»]
      { excluded := [.«拥有所有必要权利同意授权»] }] (sources := [2655])

-- 权利 · 用户应保证拥有提交及授权处理全部所需权利
def paragraph_2755 : Clause :=
  clause 2755 "3(2)" "41f5a0c3ee126989" [
    express .user .duty .provider [.«保证拥有提交及授权处理全部所需权利»]] (sources := [2655])

-- 限制 · 依法依约时，平台有权自行判断是否涉嫌违规并决定暂停终止或其他限制
def paragraph_2836 : Clause :=
  clause 2836 "3(3)" "9f3440699a961341" [
    express .provider .power .user [.«自行判断是否涉嫌违规并决定暂停终止或其他限制»]
      { required := [.«依法依约»] }] (sources := [2655])

-- 选择 · 法律允许且考虑体验规则发展等时，平台有权择定用户功能整合与暂停终止提供
def paragraph_2921 : Clause :=
  clause 2921 "3(4)" "e7d4ae8889cdd875" [
    express .provider .power .user [.«择定用户功能整合与暂停终止提供»]
      { required := [.«法律允许», .«考虑体验规则发展等»] }] (sources := [2655])

-- 同意 · 下列约定受事先书面同意条件限制
def paragraph_3049 : Clause :=
  clause 3049 "4@3049" "fa2d5a436bbfdde6" [] (reason := "下列约定受事先书面同意条件限制")

-- 复制 · 排除事先书面同意时，用户不得复制转载下载再发布售卖传播转售服务内容
def paragraph_3073 : Clause :=
  clause 3073 "4.(a)" "13b1fc306fae1318" [
    express .user .ban .provider [.«复制转载下载再发布售卖传播转售服务内容»]
      { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 竞争 · 排除事先书面同意时，用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_3163 : Clause :=
  clause 3163 "4.(b)" "838c99f6ddf78de9" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»]
      { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 技术 · 排除事先书面同意时，用户不得抓取逆向反编译干扰尝试访问底层模型机制软件等
def paragraph_3234 : Clause :=
  clause 3234 "4.(c)" "733aef6631dc9625" [
    express .user .ban .provider [.«抓取逆向反编译干扰尝试访问底层模型机制软件等»]
      { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 修改 · 排除事先书面同意时，用户不得修改破坏产品原状
def paragraph_3313 : Clause :=
  clause 3313 "4.(d)" "48ee11cdf4110fe0" [
    express .user .ban .provider [.«修改破坏产品原状»] { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 接入 · 排除事先书面同意时，用户不得干预或尝试干预他方接入
def paragraph_3337 : Clause :=
  clause 3337 "4.(e)" "663d55fa3354e216" [
    express .user .ban .provider [.«干预或尝试干预他方接入»] { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 页面 · 排除事先书面同意时，用户不得修改遮挡插入弹窗等妨碍源页面
def paragraph_3373 : Clause :=
  clause 3373 "4.(f)" "0e46b976c7d356cb" [
    express .user .ban .provider [.«修改遮挡插入弹窗等妨碍源页面»]
      { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 检索 · 排除事先书面同意时，用户不得自动或人工系统检索直接间接建库
def paragraph_3444 : Clause :=
  clause 3444 "4.(g)" "f0c9a2678d53fdf6" [
    express .user .ban .provider [.«自动或人工系统检索直接间接建库»]
      { excluded := [.«事先书面同意»] }] (sources := [3049])

-- 数据 · 排除事先书面同意时，用户不得模拟盗取产品信息数据
def paragraph_3517 : Clause :=
  clause 3517 "4.(h)" "c86e8ed9b0c6f810" [
    express .user .ban .provider [.«模拟盗取产品信息数据»] { excluded := [.«事先书面同意»] },
    express .user .ban .provider [.«利用产品内容»]
      { required := [.«未明许用途»],
        excluded := [.«事先书面同意»] }] (sources := [3049])

-- 隐私 · 用户被建议查阅隐私政策
def paragraph_3585 : Clause :=
  clause 3585 "5@3585" "79cd2a708c0c9efb" [
    express .user .advice .provider [.«查阅隐私政策»]] (needs := ["境内隐私政策@ADXPZ"])

-- 外站 · 平台可通过链接接口插件集成提供外站入口
def paragraph_3641 : Clause :=
  clause 3641 "6@3641" "7abf8555b3006a80" [
    express .provider .permission .user [.«通过链接接口插件集成提供外站入口»],
    express .user .advice .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«无法控制外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_3818 : Clause :=
  clause 3818 "7@3818" "aac482402dd7d3c6" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 授权 · 授权访问亦可入列，保留用途、法律和个人数据条件
def paragraph_3880 : Clause :=
  clause 3880 "8" "3f9107bce071f982" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«以提交同步授权访问等方式提供内容», .«直接间接有利平台运营服务或用户业务»] },
    express .group .permission .user [.«关联方及代表同范围使用与再许可»]
      { required := [.«法律允许», .«以提交同步授权访问等方式提供内容», .«直接间接有利平台运营服务或用户业务»] },
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»] { required := [.«授予内容许可»] },
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«使用用户内容»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 控制 · 用户对应的效果为控制个人信息
def paragraph_4449 : Clause :=
  clause 4449 "1@4449" "56d5ea97f1efdb70" [
    express .user .effect .provider [.«控制个人信息»],
    express .provider .duty .user [.«依法及时受理处理访问复制更正补充删除请求»]
      { required := [.«收到个人信息请求»] }]
    (needs := ["境内隐私政策@ADXPZ"])

-- 非个人 · 传输披露非个人信息时，双方对应的效果为上传提交不转移权利
def paragraph_4542 : Clause :=
  clause 4542 "2@4542" "2d56d6f48861441d" [
    express .parties .effect .provider [.«上传提交不转移权利»] { required := [.«传输披露非个人信息»] },
    express .provider .permission .user [.«使用非个人信息»]
      { required := [.«传输披露非个人信息», .«法律允许»],
        alternatives := [.«提供维护改进服务», .«执行用户指示», .«维护国家公众或相关人权益», .«法定要求»] },
    express .user .duty .provider [.«自负授予维护撤回本地资源访问许可»]]

-- 集成 · 启用集成连接器或第三方服务且法律允许且第三方条款允许且服务必要时，平台可访问处理传输使用第三方来源信息
def paragraph_4857 : Clause :=
  clause 4857 "3@4857" "31c6c96dc3de0893" [
    express .provider .permission .user [.«访问处理传输使用第三方来源信息»]
      { required := [.«启用集成连接器或第三方服务», .«法律允许», .«第三方条款允许», .«服务必要»] }]

-- 第三方 · 用户知悉并接受第三方处理与风险约定
def paragraph_4947 : Clause :=
  clause 4947 "4@4947" "79aace850add81e1" [] (reason := "用户知悉并接受第三方处理与风险约定")

-- 使用 · 平台可能引入第三方服务
def paragraph_4958 : Clause :=
  clause 4958 "4(1)" "c0e929a7bac5a984" [
    express .provider .possibility .user [.«引入第三方服务»],
    express .parties .effect .provider [.«部分信息经第三方处理»]
      { required := [.«引入第三方服务»] }] (sources := [4947])

-- 权限 · 平台对应的效果为无权授予第三方服务权利或提供担保支持
def paragraph_5068 : Clause :=
  clause 5068 "4(2)" "8ab0ff554a81e2c7" [
    express .provider .effect .user [.«无权授予第三方服务权利或提供担保支持»],
    express .user .permission .external [.«直接解决使用争议»]
      { required := [.«第三方服务争议»] }] (sources := [4947])

-- 停止 · 不愿其取得信息时，用户可停用第三方服务
def paragraph_5150 : Clause :=
  clause 5150 "4(3)" "e55c94523400182a" [
    express .user .permission .provider [.«停用第三方服务»] { required := [.«不愿其取得信息»] },
    express .provider .duty .user [.«停止向该第三方传输信息»] { required := [.«停用第三方服务»] }] (sources := [4947])

-- 核查 · 双方对应的效果为第三方生成内容可能有误不代表平台观点建议承诺
def paragraph_5200 : Clause :=
  clause 5200 "4(4)" "bde3416c668a9560" [
    express .parties .effect .provider [.«第三方生成内容可能有误不代表平台观点建议承诺»],
    express .user .duty .provider [.«先作必要核查»] { required := [.«使用第三方生成内容»] },
    express .provider .disclaimer .user [.«第三方生成内容准确完整可用性»]] (sources := [4947])

-- 侵权 · 平台声明免于承担保证第三方输出现在未来无侵权及相关争议
def paragraph_5313 : Clause :=
  clause 5313 "4(5)" "2032c4209bc3ac6f" [
    express .provider .disclaimer .user [.«保证第三方输出现在未来无侵权及相关争议»]] (sources := [4947])

-- 举报 · 排除条款另有明文时，平台声明免于承担用户针对第三方输出行为及后果
def paragraph_5414 : Clause :=
  clause 5414 "4(6)" "0777f3b8ceeb17e0" [
    express .provider .disclaimer .user [.«用户针对第三方输出行为及后果»] { excluded := [.«条款另有明文»] },
    express .user .permission .provider [.«通过入口反馈»]
      { alternatives := [.«发现第三方输出侵权», .«发现第三方输出违法»] },
    express .provider .duty .user [.«及时受理处理并反馈»] { required := [.«接获上述举报»] }] (sources := [4947])

-- 赔偿 · 使用服务致损或使用第三方服务致损时，用户应全赔平台损失责任处罚
def paragraph_5536 : Clause :=
  clause 5536 "4(7)" "504b5bf9c0362870" [
    express .user .duty .provider [.«全赔平台损失责任处罚»]
      { alternatives := [.«使用服务致损», .«使用第三方服务致损»] }] (sources := [4947])

-- 输出 · 平台对应的效果为仅供参考及运营支持
def paragraph_5597 : Clause :=
  clause 5597 "4(8)" "3da780ba37447fb6" [
    express .provider .effect .user [.«仅供参考及运营支持»],
    express .provider .effect .user [.«不构成专业建议»] { excluded := [.«另有明确书面约定»] },
    express .user .duty .provider [.«自行审查核验适用性»] { alternatives := [.«信赖输出», .«用于经营»] },
    express .user .liability .provider [.«输出所据行动决策全部责任»] { required := [.«根据输出行动»] },
    express .provider .disclaimer .user [.«保证准确完整时效无误不侵权及目的适用»]] (sources := [4947])

-- 变更 · 依法依约且为提供服务和保护消费者时，平台有权变更条款
def paragraph_5835 : Clause :=
  clause 5835 "1@5835" "530f0722767bd924" [
    express .provider .power .user [.«变更条款»] { required := [.«依法依约», .«为提供服务和保护消费者»] }]

-- 更新 · 为改善体验完善服务时，平台有权变更升级修改转让服务功能开发新服务
def paragraph_5906 : Clause :=
  clause 5906 "2@5906" "19cb2aa8d58ac7a5" [
    express .provider .power .user [.«变更升级修改转让服务功能开发新服务»] { required := [.«为改善体验完善服务»] },
    express .provider .power .user [.«要求安装更新补丁或新版本方可继续使用»],
    express .provider .disclaimer .user [.«相关问题»]
      { alternatives := [.«系统硬件浏览器搜索或外部工具不支持», .«撤销权限»] }]

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_6163 : Clause :=
  clause 6163 "1@6163" "8b516302aac403aa" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»],
    express .provider .power .user [.«要求设备注册软件安装验证等»],
    express .provider .power .user [.«取消暂停或终止账户»]
      { alternatives := [.«账户设备用途与条款不符», .«账户设备用途与附加协议不符», .«账户设备用途与预期用途不符»] }]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_6447 : Clause :=
  clause 6447 "2@6447" "37285a75f357acfa" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] },
    express .provider .possibility .user [.«附有限容量网页邮箱供收发»] { required := [.«完成注册»] }]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_6560 : Clause :=
  clause 6560 "3@6560" "1e6e8c0c6399fb32" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 使用产品或账户活动时，用户对应的效果为视为已授权
def paragraph_6766 : Clause :=
  clause 6766 "4@6766" "f9a53c0a31be4a74" [
    express .user .effect .provider [.«视为已授权»] { required := [.«使用产品或账户活动»] }]

-- 共用 · 共用包括分享账号或允许所属企业外多人使用
def paragraph_6819 : Clause :=
  clause 6819 "5@6819" "fc648663d59f8302" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 资格用途地址代理权限和设备权限按各自前提适用
def paragraph_7087 : Clause :=
  clause 7087 "1@7087" "d7892682b1216f13" [] (reason := "资格用途地址代理权限和设备权限按各自前提适用")

-- 权限 · 用户应保证具备接受授权和履约权力
def paragraph_7103 : Clause :=
  clause 7103 "1.(a)" "cbeac94386c901a0" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»]] (sources := [7087])

-- 目的 · 用户应保证仅为商业目的访问使用
def paragraph_7143 : Clause :=
  clause 7143 "1.(b)" "0cd34af30fa8a670" [
    express .user .duty .provider [.«保证仅为商业目的访问使用»]] (sources := [7087])

-- 地址 · 企业会员时，组织应注册地填主要营业地分支视为总机构
def paragraph_7170 : Clause :=
  clause 7170 "1.(c)" "7e848c98b455db8e" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业会员»] }] (sources := [7087])

-- 代表 · 代表组织时，用户应保证有正式授权为组织签约
def paragraph_7253 : Clause :=
  clause 7253 "1.(d)" "5faa22fbdd409b86" [
    express .user .duty .provider [.«保证有正式授权为组织签约»] { required := [.«代表组织»] }] (sources := [7087])

-- 设备 · 需要安装至设备或需访问本地资源时，用户应保证有权安装并授予必要权限
def paragraph_7307 : Clause :=
  clause 7307 "1.(e)" "22b8cff7a07354fd" [
    express .user .duty .provider [.«保证有权安装并授予必要权限»]
      { alternatives := [.«需要安装至设备», .«需访问本地资源»] }] (sources := [7087])

-- 资料 · 用户可能注册时需提供信息或材料
def paragraph_7361 : Clause :=
  clause 7361 "2@7361" "0d1060a6a7442863" [
    express .user .possibility .provider [.«注册时需提供信息或材料»]]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_7421 : Clause :=
  clause 7421 "2.(a)@7421" "8b20b788d9727174" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [7361])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_7479 : Clause :=
  clause 7479 "2.(b)@7479" "e1afdae5500e9732" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [7361])

-- 数据 · 注册会员时，用户应保证所供数据指令材料合法取得使用
def paragraph_7516 : Clause :=
  clause 7516 "2.(c)" "682a46646a8f1181" [
    express .user .duty .provider [.«保证所供数据指令材料合法取得使用»]
      { required := [.«注册会员»] }] (sources := [7361])

-- 权限 · 注册会员时，用户应保证可依约授予访问处理存储传输使用等权利
def paragraph_7582 : Clause :=
  clause 7582 "2.(d)" "8da303b696b6c1b8" [
    express .user .duty .provider [.«保证可依约授予访问处理存储传输使用等权利»]
      { required := [.«注册会员»] }] (sources := [7361])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_7674 : Clause :=
  clause 7674 "3@7674" "ca55ea14b7ffbaa6" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«依隐私政策使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«依隐私政策使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["境内隐私政策@ADXPZ"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_7739 : Clause :=
  clause 7739 "4@7739" "68eb8fc6d6e31c84" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_7755 : Clause :=
  clause 7755 "4.(a)@7755" "da0879a602e7535d" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [7739])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_7797 : Clause :=
  clause 7797 "4.(b)@7797" "0f312a376da438f6" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [7739])

-- 本地 · 已授本地资源访问权限时，用户应确保访问获准且本地第三方数据可合法用于服务
def paragraph_7868 : Clause :=
  clause 7868 "4.(c)@7868" "e101ba74523d6932" [
    express .user .duty .provider [.«确保访问获准且本地第三方数据可合法用于服务»]
      { required := [.«已授本地资源访问权限»] }] (sources := [7739])

-- 限制 · 注册会员时，用户应确保所供本地及第三方材料不违保密隐私等限制
def paragraph_7971 : Clause :=
  clause 7971 "4.(d)@7971" "591ebe251d5d47a8" [
    express .user .duty .provider [.«确保所供本地及第三方材料不违保密隐私等限制»]
      { required := [.«注册会员»] }] (sources := [7739])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_8018 : Clause :=
  clause 8018 "5@8018" "ede34272dcdc8563" [
    express .user .duty .provider [.«保证内容真实准确完整合法»] { required := [.«发布展示提交用户内容»] },
    express .user .ban .provider [.«提交发布展示虚假误导欺诈内容»] { required := [.«注册会员»] },
    express .user .ban .provider [.«提交发布展示诽谤威胁骚扰淫秽冒犯性暗示或有害未成年内容»] { required := [.«注册会员»] },
    express .user .ban .provider [.«提交发布展示或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»] { required := [.«注册会员»] },
    express .user .ban .provider [.«内容违反条款或附加协议»] { required := [.«注册会员»] },
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告»] { required := [.«注册会员»] },
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»] { required := [.«注册会员»] }]

-- 行为 · 下列会员承诺覆盖过去和后续行为
def paragraph_8298 : Clause :=
  clause 8298 "6@8298" "9bd63e8abdc15dfd" [
    express .user .duty .provider [.«在产品中依法活动»] { required := [.«注册会员»] },
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] },
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] },
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] },
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] },
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] },
    express .user .ban .provider [.«尝试复制翻印开发或侵占平台专有目录数据库»] { required := [.«注册会员»] },
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»] { required := [.«注册会员»] },
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»] { required := [.«注册会员»] },
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»] { required := [.«注册会员»] },
    express .user .ban .provider [.«可能使平台或关联方担责», .«利用产品规避设备浏览器搜索权限速率等保护»]
      { required := [.«注册会员»] },
    express .user .duty .provider [.«及时撤销本地权限»] { required := [.«注册会员», .«不再希望访问本地资源»] }]

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_8967 : Clause :=
  clause 8967 "7@8967" "79c5783936014549" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_9127 : Clause :=
  clause 9127 "8@9127" "1a09bae582e4098f" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证内容提示输出本地文件浏览数据工作流及行动»]]

-- 用途 · 用户不得个人消费或个人用途使用
def paragraph_9341 : Clause :=
  clause 9341 "9" "f65cd129bda649b7" [
    express .user .ban .provider [.«个人消费或个人用途使用»],
    express .user .ban .provider [.«使用产品»] { excluded := [.«企业或企业代表»] },
    express .user .ban .provider [.«使用产品»] { excluded := [.«商业用途»] }]

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_9397 : Clause :=
  clause 9397 "10" "799ed91149a67d94" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_9459 : Clause :=
  clause 9459 "11" "a6a5ed332d55f48a" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全知产隐私消费者认证进出口竞争价格广告劳工环境反贿赂洗钱
def paragraph_9475 : Clause :=
  clause 9475 "11.(a)" "ee6c19d15837d644" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全知产隐私消费者认证进出口竞争价格广告劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [9459])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_9592 : Clause :=
  clause 9592 "11.(b)" "3fc011484f91faee" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [9459])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的内容信息
def paragraph_9654 : Clause :=
  clause 9654 "11.(c)" "d0efe6940bd0cf8f" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的内容信息»]
      { required := [.«注册会员»] }] (sources := [9459])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_9704 : Clause :=
  clause 9704 "11.(d)" "85390e1547770a7b" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [9459])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则
def paragraph_9759 : Clause :=
  clause 9759 "11.(e)" "a2d14581bbb64d3a" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则»] { required := [.«注册会员»] }] (sources := [9459])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_9793 : Clause :=
  clause 9793 "12" "74a53985de925e54" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户禁用设备工作流集成智能体撤权停同步并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [9459])

-- 处置 · 平台在合理认定下列情形时可裁量处置部分或全部内容
def paragraph_9999 : Clause :=
  clause 9999 "1@9999" "fefc065bcd3fa68a" [] (reason := "平台在合理认定下列情形时可裁量处置部分或全部内容")

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_10069 : Clause :=
  clause 10069 "1.(i)" "b161e99f5abb8f4a" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [9999])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_10084 : Clause :=
  clause 10084 "1.(ii)" "8ee9c347fedcaa66" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [9999])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_10098 : Clause :=
  clause 10098 "1.(iii)" "2d2c0616513457a1" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [9999])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_10134 : Clause :=
  clause 10134 "1.(iv)" "39c132007148baf0" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [9999])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_10149 : Clause :=
  clause 10149 "1.(v)" "c3ffe96179a27032" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [9999])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_10191 : Clause :=
  clause 10191 "1.(vi)" "d27424f5f43dacd3" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [9999])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_10214 : Clause :=
  clause 10214 "2@10214" "d36ee45dfeb08e69" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_10281 : Clause :=
  clause 10281 "2.(i)" "f62626bd075a7388" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [10214])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_10350 : Clause :=
  clause 10350 "2.(ii)" "9e469f25c6e4c503" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10214])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制用户内容
def paragraph_10392 : Clause :=
  clause 10392 "2.(iii)" "f046b277831dbf12" [
    express .provider .power .user [.«移除或限制用户内容»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10214])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_10440 : Clause :=
  clause 10440 "2.(iv)" "46c601b22e89148b" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10214])

-- 设备 · 会员违约或有合理理由认为会员违约时，平台有权禁用设备访问工作流集成智能体撤权停同步
def paragraph_10486 : Clause :=
  clause 10486 "2.(v)" "afb5552efbc2c907" [
    express .provider .power .user [.«禁用设备访问工作流集成智能体撤权停同步»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10214])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_10527 : Clause :=
  clause 10527 "2.(vi)" "88f5351e892ac3cc" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10214])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_10564 : Clause :=
  clause 10564 "3@10564" "0acc0cf2e92adf92" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动提示本地文件浏览查询输出工作流日志»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止产品使用
def paragraph_10849 : Clause :=
  clause 10849 "4@10849" "f6a29f0454e30948" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止产品使用»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 赔偿 · 注册会员，提交展示发布内容引致损失或访问使用引致损失或违反条款或附加协议引致损失时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_11011 : Clause :=
  clause 11011 "5@11011" "0639bfbd68ad5b02" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { required := [.«注册会员»],
        alternatives := [.«提交展示发布内容引致损失», .«访问使用引致损失», .«违反条款或附加协议引致损失»] }]

-- 内容 · 平台声明免于承担用户内容材料输出行动及经权限访问的本地或第三方内容
def paragraph_11146 : Clause :=
  clause 11146 "6@11146" "a719eb78b193c5dc" [
    express .provider .disclaimer .user [.«用户内容材料输出行动及经权限访问的本地或第三方内容»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] }]

-- 抗辩 · 会员应赔事项时，平台有权自费接管独占抗辩
def paragraph_11317 : Clause :=
  clause 11317 "7@11317" "fabcefcd9ad23a92" [
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 风险 · 平台对应的效果为不控制服务功能数据推荐行动输出
def paragraph_11393 : Clause :=
  clause 11393 "1@11393" "5da59ad4a2805922" [
    express .provider .effect .user [.«不控制服务功能数据推荐行动输出»],
    express .provider .disclaimer .user [.«服务功能质量安全合法可用性及数据推荐行动输出»]]

-- 后续 · 访问或使用时，用户承担的责任为产品后续依赖执行风险含虚假偏差遗漏错误及未授权动作、质量交付付款运输担保争议风险、知识产权索赔抗辩费用及使用者损害风险
def paragraph_11524 : Clause :=
  clause 11524 "2@11524" "9221040c48cca160" [
    express .user .liability .provider [.«产品后续依赖执行风险含虚假偏差遗漏错误及未授权动作», .«质量交付付款运输担保争议风险», .«知识产权索赔抗辩费用及使用者损害风险»]
      { required := [.«访问或使用»] },
    express .provider .disclaimer .user [.«产品风险相关损失费用及经营中断»]]

-- 标识 · 生成合成内容时，平台应依法加显式及隐式标识
def paragraph_12102 : Clause :=
  clause 12102 "@12102" "7c3188d43ccd9e96" [
    express .provider .duty .user [.«依法加显式及隐式标识»]
      { required := [.«生成合成内容»] }]
    (needs := ["生成合成内容标识办法"])

-- 显式 · 双方对应的效果为显式为内容或交互界面可感知文字声音图形等
def paragraph_12185 : Clause :=
  clause 12185 "@12185" "86f585151f0fc7f3" [
    express .parties .effect .provider [.«显式为内容或交互界面可感知文字声音图形等»],
    express .provider .duty .user [.«依法依国标适当加显式标识»] { required := [.«生成合成内容»] },
    express .provider .effect .user [.«位置形式以展示为准可调整»]]

-- 隐式 · 双方对应的效果为隐式为数据中不明显可感知的技术标记
def paragraph_12344 : Clause :=
  clause 12344 "@12344" "cf78392a659ff2b6" [
    express .parties .effect .provider [.«隐式为数据中不明显可感知的技术标记»],
    express .provider .duty .user [.«在文件元数据嵌入隐式标识以溯源»]
      { required := [.«生成合成内容»] }]
    (needs := ["生成合成内容标识服务提供者编码规则"])

-- 保护 · 排除产品提供方式时，用户不得移除遮挡裁切篡改隐藏或尝试规避任一标识
def paragraph_12528 : Clause :=
  clause 12528 "@12528" "285d5bd447cedd87" [
    express .user .ban .provider [.«移除遮挡裁切篡改隐藏或尝试规避任一标识»] { excluded := [.«产品提供方式»] },
    express .user .possibility .provider [.«承担相应法律责任»] { required := [.«破坏标识»] }]

-- 承担 · 非产品方式使显式标识消失时，用户对应的效果为成为后续使用传播责任主体
def paragraph_12612 : Clause :=
  clause 12612 "@12612" "d24ade9c66f519a7" [
    express .user .effect .provider [.«成为后续使用传播责任主体»] { required := [.«非产品方式使显式标识消失»] }]

-- 责任 · 非产品方式使显式标识消失时，用户承担的责任为承担输出使用全部法律责任
def paragraph_12678 : Clause :=
  clause 12678 "4(1)@12678" "ec26fd93b27e0c4f" [
    express .user .liability .provider [.«承担输出使用全部法律责任»]
      { required := [.«非产品方式使显式标识消失»] }] (sources := [12612])

-- 补标 · 非产品方式使显式标识消失，法规要求标识或行业要求标识或平台或场景要求标识时，用户应自行合规标识告知最终用户
def paragraph_12704 : Clause :=
  clause 12704 "4(2)@12704" "8dc7926563d4bb79" [
    express .user .duty .provider [.«自行合规标识告知最终用户»]
      { required := [.«非产品方式使显式标识消失»],
        alternatives := [.«法规要求标识», .«行业要求标识», .«平台或场景要求标识»] }] (sources := [12612])

-- 用途 · 用户不得用生成内容误导欺骗侵权等违法不当使用
def paragraph_12801 : Clause :=
  clause 12801 "@12801" "5017d8cd1d56bde0" [
    express .user .ban .provider [.«用生成内容误导欺骗侵权等违法不当使用»]]

-- 赔偿 · 导致投诉诉讼索赔或处罚调查，移除或破坏标识或未尽补标义务或违反上述用途限制时，用户承担的责任为独担全部法律责任、赔平台关联方全部损失
def paragraph_12880 : Clause :=
  clause 12880 "@12880" "613aa7d6db8ffa65" [
    express .user .liability .provider [.«独担全部法律责任», .«赔平台关联方全部损失»]
      { required := [.«导致投诉诉讼索赔或处罚调查»],
        alternatives := [.«移除或破坏标识», .«未尽补标义务», .«违反上述用途限制»] }]

-- 外部 · 平台可能包含或链接第三方产品
def paragraph_13013 : Clause :=
  clause 13013 "1@13013" "ce56776d9e87a423" [
    express .provider .possibility .user [.«包含或链接第三方产品»],
    express .user .duty .provider [.«自评匹配自行决定接受第三方协议规则隐私»] { required := [.«获取使用第三方产品»] }]

-- 区分 · 排除另有明文时，双方对应的效果为本协议及产品规则不适用第三方产品
def paragraph_13173 : Clause :=
  clause 13173 "2@13173" "ef9582c0f1e97dbb" [
    express .parties .effect .provider [.«本协议及产品规则不适用第三方产品»] { excluded := [.«另有明文»] },
    express .user .duty .external [.«自行解决承担争议损失责任数据风险等»] { required := [.«获取使用第三方产品»] }]

-- 免责 · 法律允许时，平台声明免于承担第三方可用稳定安全合法持续功能及结果担保
def paragraph_13288 : Clause :=
  clause 13288 "3@13288" "85101c6e0d03735c" [
    express .provider .disclaimer .user [.«第三方可用稳定安全合法持续功能及结果担保»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«接口规则权限数据中断下架不可达或第三方违约等损失责任»] { required := [.«法律允许»] }]

-- 现状 · 平台对应的效果为服务输出依法按现状可用含瑕疵提供
def paragraph_13447 : Clause :=
  clause 13447 "1@13447" "44a010faa9189d92" [
    express .provider .effect .user [.«服务输出依法按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_13623 : Clause :=
  clause 13623 "2@13623" "7c47128e70e9c741" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«独力取得外站商品信息第三方许可»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«侵害该等第三方权利损失», .«产品服务输出与本地软件无误连续兼容等担保»]
      { required := [.«法律允许»] },
    express .parties .effect .provider [.«输出提及不代表认可合作»]]

-- 插件 · 平台可能提供自有或外部智能工具
def paragraph_14058 : Clause :=
  clause 14058 "3@14058" "4125541978fe0c3c" [
    express .provider .possibility .user [.«提供自有或外部智能工具»],
    express .user .liability .provider [.«自选自负全部后果及行动法律责任»] { required := [.«使用技能»] },
    express .provider .disclaimer .user [.«任何技能准确可靠安全合法适用担保及使用损失»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_14364 : Clause :=
  clause 14364 "4@14364" "23cd0ca027db8e63" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 赔偿 · 访问使用含提交发布展示引致损失请求或违反包括第十二条第六款在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_14573 : Clause :=
  clause 14573 "5@14573" "0ef9f5fc74d4aa7a" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用含提交发布展示引致损失请求», .«违反包括第十二条第六款在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_14874 : Clause :=
  clause 14874 "6@14874" "22932fb77f6e3d6b" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_15137 : Clause :=
  clause 15137 "7@15137" "11390949a86cc2e7" [
    express .provider .disclaimer .user [.«所列各类损害»] { alternatives := [.«使用服务产品», .«无法使用服务产品»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户或第三方提供商品样本数据服务缺陷»] },
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«第三方擅访数据隐私»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«其他产品服务相关事含过失»] }]

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_15510 : Clause :=
  clause 15510 "8@15510" "00b60e2eaf914b28" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["境内使用条款第十二章前述约定"])]
    (needs := ["境内使用条款第十二章前述约定"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_15611 : Clause :=
  clause 15611 "8.(a)" "66cbbd7035c1cc5c" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [15510])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_15665 : Clause :=
  clause 15665 "8.(b)" "ed851c15c61c40c5" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [15510])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_15770 : Clause :=
  clause 15770 "9@15770" "924056cf909da87d" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_15848 : Clause :=
  clause 15848 "1@15848" "56e9375028b9f9ca" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_15918 : Clause :=
  clause 15918 "1.(i)@15918" "2f174961201f2cae" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [15848])

-- 通讯 · 通信终端设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_15929 : Clause :=
  clause 15929 "1.(ii)@15929" "b621b3e61867a922" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信终端设备故障致无法传输»] }] (sources := [15848])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_15955 : Clause :=
  clause 15955 "1.(iii)@15955" "5cd082ab580ca60d" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [15848])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停本地访问同步迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_16082 : Clause :=
  clause 16082 "1.(iv)@16082" "d44b1511b0633c50" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停本地访问同步迟延或故障»] }] (sources := [15848])

-- 知产 · 双方对应的效果为产品及内容有受保护商业秘密与知识产权
def paragraph_16261 : Clause :=
  clause 16261 "1@16261" "b8422fc8b16d23ca" [
    express .parties .effect .provider [.«产品及内容有受保护商业秘密与知识产权»]]

-- 标识 · 双方对应的效果为Accio标识受版权商标等保护
def paragraph_16314 : Clause :=
  clause 16314 "2@16314" "3d26606ed2095a54" [
    express .parties .effect .provider [.«Accio标识受版权商标等保护»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 发送 · 向平台法律通知时，用户应书面面交快递或挂号寄杭州指定法务地址
def paragraph_16423 : Clause :=
  clause 16423 "1.a" "af1f9b2e83f479cd" [
    express .user .duty .provider [.«书面面交快递或挂号寄杭州指定法务地址»] { required := [.«向平台法律通知»] },
    express .parties .effect .provider [.«对平台通知生效»] { required := [.«依指定方式平台收到»] }]

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_16574 : Clause :=
  clause 16574 "1.b" "1628bafa35368233" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] },
    express .user .effect .provider [.«视为收到通知»] { required := [.«平台能证明向该用户发出实体或电子沟通»] },
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }]

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_16790 : Clause :=
  clause 16790 "1.c" "8a83f3be747e4e84" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 监测 · 平台对应的效果为自动结合人工监测用户发布
def paragraph_16855 : Clause :=
  clause 16855 "1.d" "54149e984faafb36" [
    express .provider .effect .user [.«自动结合人工监测用户发布»],
    express .provider .duty .user [.«移除产品内容»] { required := [.«非法内容»] }]

-- 暂停 · 违反Accio规则时，平台有权暂停服务
def paragraph_16910 : Clause :=
  clause 16910 "1.e" "2249f7fc6a89cafd" [
    express .provider .power .user [.«暂停服务»] { required := [.«违反Accio规则»] }] (needs := ["Accio规则"])

-- 量 · 决定是否依第十五章暂停服务时，平台应考虑特定时期明显违法内容或通知无据投诉量
def paragraph_16964 : Clause :=
  clause 16964 "1.(i)@16964" "8a2fe7c64bfe42dd" [
    express .provider .duty .user [.«考虑特定时期明显违法内容或通知无据投诉量»]
      { required := [.«决定是否依第十五章暂停服务»] }] (sources := [16910])

-- 比 · 决定是否依第十五章暂停服务时，平台应考虑同期该项相对总量比例
def paragraph_17000 : Clause :=
  clause 17000 "1.(ii)@17000" "1d04013989c8dbf9" [
    express .provider .duty .user [.«考虑同期该项相对总量比例»]
      { required := [.«决定是否依第十五章暂停服务»] }] (sources := [16910])

-- 程度 · 决定是否依第十五章暂停服务时，平台应考虑内容性质后果等滥用严重度
def paragraph_17042 : Clause :=
  clause 17042 "1.(iii)@17042" "92316d32961b67ce" [
    express .provider .duty .user [.«考虑内容性质后果等滥用严重度»]
      { required := [.«决定是否依第十五章暂停服务»] }] (sources := [16910])

-- 意图 · 决定是否依第十五章暂停服务且意图证据充分时，平台应考虑用户明显意图
def paragraph_17074 : Clause :=
  clause 17074 "1.(iv)@17074" "b4d565a7f9abd858" [
    express .provider .duty .user [.«考虑用户明显意图»]
      { required := [.«决定是否依第十五章暂停服务», .«意图证据充分»] }] (sources := [16910])

-- 举报 · 认为特定信息违法时，用户可联络客服
def paragraph_17108 : Clause :=
  clause 17108 "2.a" "d36356a0867badcf" [
    express .user .permission .provider [.«联络客服»] { required := [.«认为特定信息违法»] }]

-- 理由 · 提交违法内容通知时，用户应充分说明违法理由
def paragraph_17162 : Clause :=
  clause 17162 "2.(i)@17162" "387eb894a9a24fa6" [
    express .user .duty .provider [.«充分说明违法理由»] { required := [.«提交违法内容通知»] }] (sources := [17108])

-- 定位 · 提交违法内容通知时，用户应给出精确电子位置及必要辅助标识
def paragraph_17190 : Clause :=
  clause 17190 "2.(ii)@17190" "1fa9c4cacd40e823" [
    express .user .duty .provider [.«给出精确电子位置及必要辅助标识»]
      { required := [.«提交违法内容通知»] }] (sources := [17108])

-- 声明 · 提交违法内容通知时，用户应确认善意相信指称信息准确完整
def paragraph_17246 : Clause :=
  clause 17246 "2.(iii)@17246" "bf123feae0bca90e" [
    express .user .duty .provider [.«确认善意相信指称信息准确完整»]
      { required := [.«提交违法内容通知»] }] (sources := [17108])

-- 回应 · 通知含电子联系方式时，平台应确认收件
def paragraph_17283 : Clause :=
  clause 17283 "2.b" "28a9a76d36f5a055" [
    express .provider .duty .user [.«确认收件»] { required := [.«通知含电子联系方式»] },
    express .provider .duty .user [.«告知决定和可能救济»] { required := [.«已审通知»] }]

-- 投诉 · 已提通知且获告决定后六个月内时，用户可经指定邮箱投诉
def paragraph_17381 : Clause :=
  clause 17381 "2.c" "883a149161a8214b" [
    express .user .permission .provider [.«经指定邮箱投诉»] { required := [.«已提通知», .«获告决定后六个月内»] },
    express .provider .duty .user [.«告知投诉决定»] { required := [.«已投诉»] },
    express .provider .power .user [.«暂停受理通知投诉»] { required := [.«频繁明显无据投诉或通知», .«事先警告»] }]

-- 庭外 · 已提通知或已投诉时，用户可选择认证庭外机构解决有关决定争议
def paragraph_17620 : Clause :=
  clause 17620 "2.d" "35c9f1f81ed320ed" [
    express .user .permission .provider [.«选择认证庭外机构解决有关决定争议»] { alternatives := [.«已提通知», .«已投诉»] },
    express .parties .duty .provider [.«善意参与解决»] { required := [.«已选认证庭外机构»] }]

-- 准据 · 双方对应的效果为订立履行效力解释适用中国法
def paragraph_17766 : Clause :=
  clause 17766 "1@17766" "1212ee14d7bd1bf3" [
    express .parties .effect .provider [.«订立履行效力解释适用中国法»]]

-- 争议 · 本协议相关争议时，双方应先友好协商
def paragraph_17800 : Clause :=
  clause 17800 "2@17800" "d5bef7637dc8bfdb" [
    express .parties .duty .provider [.«先友好协商»] { required := [.«本协议相关争议»] },
    express .parties .duty .provider [.«交杭州地网住所地法院»] { required := [.«本协议相关争议», .«协商不成»] }]

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_17893 : Clause :=
  clause 17893 "1@17893" "ecc23cb973c9d7db" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_17982 : Clause :=
  clause 17982 "2@17982" "348d47a308afb146" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_18031 : Clause :=
  clause 18031 "3@18031" "58251327b771fbd5" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_18082 : Clause :=
  clause 18082 "4@18082" "3fa4324af49d8ecf" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_18123 : Clause :=
  clause 18123 "5@18123" "3fa11c69c29c0de6" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_18202 : Clause :=
  clause 18202 "6@18202" "911b121b1f0b878a" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 管辖 · 双方对应的效果为订立履行解释争议由杭州地网住所地法院管辖
def paragraph_18297 : Clause :=
  clause 18297 "7@18297" "b8d47fa2d01b7f19" [
    express .parties .effect .provider [.«订立履行解释争议由杭州地网住所地法院管辖»]]

-- 反馈 · 用户可经指定邮箱提意见与问题
def paragraph_18343 : Clause :=
  clause 18343 "8@18343" "c0ef11ac8fb930c1" [
    express .user .permission .provider [.«经指定邮箱提意见与问题»]]

-- 平台 · 双方对应的效果为Accio定义为提供产品的平台
def paragraph_18432 : Clause :=
  clause 18432 "@18432" "ecc4e4fa036c7fff" [
    express .parties .effect .provider [.«Accio定义为提供产品的平台»]]

-- 产品 · 双方对应的效果为含网站应用桌面及未来形态
def paragraph_18454 : Clause :=
  clause 18454 "@18454" "d9c94499b65a977a" [
    express .parties .effect .provider [.«含网站应用桌面及未来形态»]]

-- 提供 · 双方对应的效果为服务提供者杭州地网
def paragraph_18504 : Clause :=
  clause 18504 "@18504" "8140ff7f0244a837" [
    express .parties .effect .provider [.«服务提供者杭州地网»]]

-- 关联 · 双方对应的效果为直接间接联系且控制共同控制或重大影响构成关联公司
def paragraph_18531 : Clause :=
  clause 18531 "@18531" "fbdb62c06958b9b9" [
    express .parties .effect .provider [.«直接间接联系且控制共同控制或重大影响构成关联公司»]]

-- 地域 · 双方对应的效果为中国境内限关税制度适用区域排除港澳台
def paragraph_18593 : Clause :=
  clause 18593 "@18593" "7d454888901f0b3a" [
    express .parties .effect .provider [.«中国境内限关税制度适用区域排除港澳台»]]

def agreement : Agreement where
  version := "alibaba-accio-terms-cn-7be39ebc85c04565"
  operator := "杭州地网互联网产业有限公司"
  clauses := [
    paragraph_61, paragraph_72, paragraph_200, paragraph_298,
    paragraph_507, paragraph_739, paragraph_777, paragraph_810,
    paragraph_953, paragraph_1107, paragraph_1264, paragraph_1378,
    paragraph_1457, paragraph_1508, paragraph_1546, paragraph_1756,
    paragraph_1842, paragraph_1900, paragraph_2036, paragraph_2141,
    paragraph_2382, paragraph_2416, paragraph_2432, paragraph_2457,
    paragraph_2482, paragraph_2507, paragraph_2539, paragraph_2563,
    paragraph_2599, paragraph_2655, paragraph_2669, paragraph_2755,
    paragraph_2836, paragraph_2921, paragraph_3049, paragraph_3073,
    paragraph_3163, paragraph_3234, paragraph_3313, paragraph_3337,
    paragraph_3373, paragraph_3444, paragraph_3517, paragraph_3585,
    paragraph_3641, paragraph_3818, paragraph_3880, paragraph_4449,
    paragraph_4542, paragraph_4857, paragraph_4947, paragraph_4958,
    paragraph_5068, paragraph_5150, paragraph_5200, paragraph_5313,
    paragraph_5414, paragraph_5536, paragraph_5597, paragraph_5835,
    paragraph_5906, paragraph_6163, paragraph_6447, paragraph_6560,
    paragraph_6766, paragraph_6819, paragraph_7087, paragraph_7103,
    paragraph_7143, paragraph_7170, paragraph_7253, paragraph_7307,
    paragraph_7361, paragraph_7421, paragraph_7479, paragraph_7516,
    paragraph_7582, paragraph_7674, paragraph_7739, paragraph_7755,
    paragraph_7797, paragraph_7868, paragraph_7971, paragraph_8018,
    paragraph_8298, paragraph_8967, paragraph_9127, paragraph_9341,
    paragraph_9397, paragraph_9459, paragraph_9475, paragraph_9592,
    paragraph_9654, paragraph_9704, paragraph_9759, paragraph_9793,
    paragraph_9999, paragraph_10069, paragraph_10084, paragraph_10098,
    paragraph_10134, paragraph_10149, paragraph_10191, paragraph_10214,
    paragraph_10281, paragraph_10350, paragraph_10392, paragraph_10440,
    paragraph_10486, paragraph_10527, paragraph_10564, paragraph_10849,
    paragraph_11011, paragraph_11146, paragraph_11317, paragraph_11393,
    paragraph_11524, paragraph_12102, paragraph_12185, paragraph_12344,
    paragraph_12528, paragraph_12612, paragraph_12678, paragraph_12704,
    paragraph_12801, paragraph_12880, paragraph_13013, paragraph_13173,
    paragraph_13288, paragraph_13447, paragraph_13623, paragraph_14058,
    paragraph_14364, paragraph_14573, paragraph_14874, paragraph_15137,
    paragraph_15510, paragraph_15611, paragraph_15665, paragraph_15770,
    paragraph_15848, paragraph_15918, paragraph_15929, paragraph_15955,
    paragraph_16082, paragraph_16261, paragraph_16314, paragraph_16423,
    paragraph_16574, paragraph_16790, paragraph_16855, paragraph_16910,
    paragraph_16964, paragraph_17000, paragraph_17042, paragraph_17074,
    paragraph_17108, paragraph_17162, paragraph_17190, paragraph_17246,
    paragraph_17283, paragraph_17381, paragraph_17620, paragraph_17766,
    paragraph_17800, paragraph_17893, paragraph_17982, paragraph_18031,
    paragraph_18082, paragraph_18123, paragraph_18202, paragraph_18297,
    paragraph_18343, paragraph_18432, paragraph_18454, paragraph_18504,
    paragraph_18531, paragraph_18593]

end Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc
