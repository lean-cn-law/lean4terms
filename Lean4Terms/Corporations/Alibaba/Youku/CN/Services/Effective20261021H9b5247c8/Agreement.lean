import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8

open Lean4Terms.Agreements

-- 版本 · 版本号为2026V1
def paragraph_48 : Clause :=
  clause 48 "@48" "a463fbd88fe3ac03" [] (reason := "版本号为2026V1")

-- 更新 · 此次提示涉及知识产权信息限制责任及访问等内容
def paragraph_59 : Clause :=
  clause 59 "@59" "722800026e9887cb" [] (needs := ["法律声明@AYS"]) (reason := "此次提示涉及知识产权信息限制责任及访问等内容")

-- 欢迎 · 服务招呼
def paragraph_141 : Clause :=
  clause 141 "@141" "66371f2263c99d3c" [] (reason := "服务招呼")

-- 阅读 · 使用服务前时，用户应阅读遵守协议、注意理解加粗内容
def paragraph_150 : Clause :=
  clause 150 "@150" "c3d14ec61ca37ebe" [
    express .user .duty .provider [.«阅读遵守协议», .«注意理解加粗内容»] { required := [.«使用服务前»] },
    express .parties .effect .provider [.«标题不影响解释»]]

-- 同意 · 点击同意或下载安装启动浏览注册登录等使用时，双方对应的效果为缔约并生效
def paragraph_379 : Clause :=
  clause 379 "@379" "75c7441d1d6d5fd1" [
    express .parties .effect .provider [.«缔约并生效»] { alternatives := [.«点击同意», .«下载安装启动浏览注册登录等使用»] },
    express .user .duty .provider [.«放弃注册停止使用或主动取消»] { required := [.«不同意修订补充»] }]

-- 经营方 · 平台对应的效果为可能运营关联单位纳入、排除第三方实际提供者
def paragraph_682 : Clause :=
  clause 682 "1.1" "6049c3f3eb6e7e2c" [
    express .provider .effect .user [.«可能运营关联单位纳入», .«排除第三方实际提供者»]]

-- 产品 · 平台对应的效果为包括优酷网与应用小小优酷和IKU等自有或运营多端平台
def paragraph_745 : Clause :=
  clause 745 "1.2" "5e0621ccb60df702" [
    express .provider .effect .user [.«包括优酷网与应用小小优酷和IKU等自有或运营多端平台»]]

-- 平台规则 · 平台对应的效果为纳入现有及后发规则细则和产品说明等
def paragraph_860 : Clause :=
  clause 860 "1.3" "ed21120ea13a55a3" [
    express .provider .effect .user [.«纳入现有及后发规则细则和产品说明等»]]

-- 未注册与特定服务 · 尚未注册时，用户对应的效果为从使用起为未注册用户
def paragraph_944 : Clause :=
  clause 944 "1.4" "9a20e9c0fb2577cd" [
    express .user .effect .provider [.«从使用起为未注册用户»] { required := [.«尚未注册»] },
    express .user .duty .provider [.«遵守一般条文»] { required := [.«未注册用户»] },
    express .user .effect .provider [.«排除注册专属条款»] { required := [.«未注册用户»] },
    express .user .duty .provider [.«阅读同意对应协议后再用»] { required := [.«特定服务»] },
    express .user .duty .external [.«并守第三方条款»]
      { required := [.«使用第三方服务»] }]
    (needs := ["特定协议", "第三方条款"])

-- 同一用户 · 认证信息相同或平台认定同一实控人时，用户对应的效果为视为同一用户
def paragraph_1225 : Clause :=
  clause 1225 "1.5" "ba87aa97008cd6f7" [
    express .user .effect .provider [.«视为同一用户»] { alternatives := [.«认证信息相同», .«平台认定同一实控人»] }]

-- 主体调整 · 双方对应的效果为双方受约束
def paragraph_1289 : Clause :=
  clause 1289 "2.1" "3fe68571ca7eef8d" [
    express .parties .effect .provider [.«双方受约束»],
    express .provider .possibility .user [.«变更平台经营者»] { required := [.«业务调整»] },
    express .provider .duty .user [.«新经营者与用户继续履约且不减用户权益»] { required := [.«经营者变更»] }]

-- 补充 · 双方对应的效果为平台规则为同效不可分补充
def paragraph_1401 : Clause :=
  clause 1401 "2.2" "3fad2c5bba194b42" [
    express .parties .effect .provider [.«平台规则为同效不可分补充»]] (sources := [860]) (needs := ["平台规则"])

-- 行为能力 · 用户应在使用注册前具备适应行为的民事能力
def paragraph_1466 : Clause :=
  clause 1466 "@1466" "43f7e9198fc8121b" [
    express .user .duty .provider [.«在使用注册前具备适应行为的民事能力»]]

-- 监护 · 不足相应能力时，用户应获监护人知情同意
def paragraph_1524 : Clause :=
  clause 1524 "@1524" "83bf9b6f47a86fa7" [
    express .user .duty .provider [.«获监护人知情同意»] { required := [.«不足相应能力»] },
    express .user .liability .provider [.«依法担责»] { required := [.«不足相应能力»] },
    express .guardian .liability .provider [.«依法担责»] { required := [.«不足相应能力»] },
    express .minor .duty .provider [.«在监护人同意指导下访问使用»] { required := [.«未成年»] }] (sources := [1466])

-- 取得 · 依提示填报且阅读同意且完成注册时，用户可取得优酷账户成为用户
def paragraph_1636 : Clause :=
  clause 1636 "3.2.1" "9768e2eb66e90166" [
    express .user .permission .provider [.«取得优酷账户成为用户»]
      { required := [.«依提示填报», .«阅读同意», .«完成注册»] }]

-- 登录 · 用户可凭账户名称和密码登录
def paragraph_1710 : Clause :=
  clause 1710 "3.2.2" "95ceb826d20fa61e" [
    express .user .permission .provider [.«凭账户名称和密码登录»],
    express .user .duty .provider [.«仅本人使用»],
    express .user .effect .provider [.«第三人使用授权无效»]
      { excluded := [.«平台同意»] } (ways := [.direct, .authorize]),
    express .provider .power .user [.«认定行为和规则并处理», .«暂停或停止相应服务»]
      { required := [.«依约判定危及账号或信息安全可能»] }]

-- 转让 · 符合转让流程，法律明定或司法裁定或平台同意时，用户可转让账号
def paragraph_1957 : Clause :=
  clause 1957 "3.2.3" "a8c20f6c8ac15520" [
    express .user .permission .provider [.«转让账号»]
      { required := [.«符合转让流程»],
        alternatives := [.«法律明定», .«司法裁定», .«平台同意»] },
    express .user .effect .provider [.«权义一并移转»] { required := [.«账户转让»] },
    express .user .ban .provider [.«转让账号»] { excluded := [.«符合转让流程»] },
    express .user .ban .provider [.«转让账号»] { excluded := [.«法律明定», .«司法裁定», .«平台同意»] },
    express .user .liability .provider [.«违规转让一切责任»] { required := [.«违规转让»] }]

-- 实名 · 用户被建议按要求完成实名
def paragraph_2097 : Clause :=
  clause 2097 "3.2.3@2097" "f9681db1804b4cd4" [
    express .user .advice .provider [.«按要求完成实名»]]

-- 未实名 · 已有账户，排除已实名时，用户被建议尽快绑定手机号
def paragraph_2143 : Clause :=
  clause 2143 "3.2.4" "693dcf554a2c65c1" [
    express .user .advice .provider [.«尽快绑定手机号»] { required := [.«已有账户»], excluded := [.«已实名»] },
    express .provider .power .user [.«停止使用账户»] { excluded := [.«已实名»] },
    express .user .permission .provider [.«浏览内容视音频»] { excluded := [.«已实名»] },
    express .user .effect .provider [.«无法评论跟帖弹幕»] { excluded := [.«已实名»] },
    express .user .possibility .provider [.«部分会员体验受影响»] { excluded := [.«已实名»] }]

-- 清理 · 长期未登录为独立路径，期限未定。另将三项读为合取或分别足够
def paragraph_2294 : Clause :=
  clause 2294 "3.2.5" "c31349fdd5120db4" [
    express .provider .power .user [.«清理注销», .«删除个人信息»] { required := [.«长期未登录优酷»] },
    express .provider .power .user [.«清理注销», .«删除个人信息»]
      { required := [.«未绑定实名账号», .«连续六个月未登录任一优酷平台», .«无未到期有效业务»] } (reading := .jointIdle),
    express .provider .power .user [.«清理注销», .«删除个人信息»]
      { alternatives := [.«未绑定实名账号», .«连续六个月未登录任一优酷平台», .«无未到期有效业务»] } (reading := .separateIdle),
    express .provider .effect .user [.«全平台不能再登录», .«终止相应服务»] { required := [.«已实施不活跃清理»] },
    express .provider .duty .user [.«清理前通知»] { required := [.«拟不活跃清理»] },
    express .provider .duty .user [.«提供自行注销功能»]] (needs := ["第3.2.5项下三款"])

-- 绑定 · 第一个事实涉及绑定对象的实名状态
def paragraph_2439 : Clause :=
  clause 2439 "3.2.5(1)" "cc402813b7d8674a" [] (sources := [2294]) (reason := "第一个事实涉及绑定对象的实名状态")

-- 时长 · 第二个事实要求所有平台连续六月未登录
def paragraph_2455 : Clause :=
  clause 2455 "3.2.5(2)" "4e82bdfb4c75777e" [] (sources := [2294]) (reason := "第二个事实要求所有平台连续六月未登录")

-- 业务 · 第三个事实检查未到期有效业务
def paragraph_2475 : Clause :=
  clause 2475 "3.2.5(3)" "f09d2127b9bdc7db" [] (sources := [2294]) (reason := "第三个事实检查未到期有效业务")

-- 注销 · 用户可在线或经客服申请注销
def paragraph_2491 : Clause :=
  clause 2491 "3.2.6" "bd071382dd9e8ad9" [
    express .user .permission .provider [.«在线或经客服申请注销»]] (needs := ["优酷账号注销协议@AYX"])

-- 信息 · 用户应按提示提供准确完整联系资料、保持信息真实有效
def paragraph_2589 : Clause :=
  clause 2589 "@2589" "d455ddb0c06700ec" [
    express .user .duty .provider [.«按提示提供准确完整联系资料», .«保持信息真实有效»]]

-- 标识 · 用户不得设置违法违规账户名昵称头像
def paragraph_2707 : Clause :=
  clause 2707 "@2707" "896e6dcc0d4e88d2" [
    express .user .ban .provider [.«设置违法违规账户名昵称头像»],
    express .provider .power .user [.«暂停或注销账户名并上报»] { required := [.«账户名昵称头像违规»] }]

-- 注册 · 用户不得注册信息含违法不良内容或冒用关联机构名人
def paragraph_2803 : Clause :=
  clause 2803 "@2803" "c7beff5abebe23fd" [
    express .user .ban .provider [.«注册信息含违法不良内容或冒用关联机构名人»],
    express .user .duty .provider [.«遵守七条底线»] { required := [.«注册中»] }]

-- 查询 · 改进服务及保障安全时，平台可向可靠机构查询身份征信和号码有效性
def paragraph_2918 : Clause :=
  clause 2918 "@2918" "9ee4850c7c1bf5d2" [
    express .provider .permission .user [.«向可靠机构查询身份征信和号码有效性»] { required := [.«改进服务及保障安全»] }]

-- 核实 · 用户应及时更新信息
def paragraph_3059 : Clause :=
  clause 3059 "@3059" "191182baebd67877" [
    express .user .duty .provider [.«及时更新信息»],
    express .provider .duty .user [.«依法不时核实»] { required := [.«法定核实义务»] },
    express .user .duty .provider [.«配合提供最新真实完整资料»] { required := [.«法定核实义务»] }]

-- 失联 · 按最后提供信息联系无果或未及时按要求提供或明显不实时，用户承担的责任为对各方全部不利后果
def paragraph_3142 : Clause :=
  clause 3142 "@3142" "0d80cf4d204a823b" [
    express .user .liability .provider [.«对各方全部不利后果»]
      { alternatives := [.«按最后提供信息联系无果», .«未及时按要求提供», .«明显不实»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 密码 · 用户应自设保管账号
def paragraph_3258 : Clause :=
  clause 3258 "@3258" "0d2b698ca2acb5dc" [
    express .user .duty .provider [.«自设保管账号»],
    express .provider .duty .user [.«不主动索取密码»],
    express .user .advice .provider [.«妥善保管每次正确登出»]]

-- 安全 · 主动泄露或攻击诈骗损失时，双方承担的责任为依法各担风险责任
def paragraph_3354 : Clause :=
  clause 3354 "@3354" "ecc0b36402332e75" [
    express .parties .liability .provider [.«依法各担风险责任»] { alternatives := [.«主动泄露», .«攻击诈骗损失»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 本人使用 · 用户不得转租借售分享账号供他人使用
def paragraph_3437 : Clause :=
  clause 3437 "@3437" "0cad87136a8d322c" [
    express .user .ban .provider [.«转租借售分享账号供他人使用»],
    express .user .liability .provider [.«账户损失»] { alternatives := [.«外借致损», .«多端异地等触发风控致损»] },
    express .provider .power .user [.«中止或终止服务»] { required := [.«用户违约»] },
    express .user .duty .provider [.«立即通知»] { required := [.«发现未授权使用»] },
    express .user .effect .provider [.«视为本人行为»] { required := [.«未授权使用»], excluded := [.«立即通知»] },
    express .user .liability .provider [.«全部损失后果»]
      { required := [.«未授权使用»],
        excluded := [.«立即通知»] },
    express .user .liability .provider [.«账户一切行为结果»] { excluded := [.«平台有过错»] }]

-- 维护 · 发现未授权登录或存在被盗遗失风险时，用户被建议立即通知
def paragraph_3742 : Clause :=
  clause 3742 "@3742" "28ecc24273b42986" [
    express .user .advice .provider [.«立即通知»] { alternatives := [.«发现未授权登录», .«存在被盗遗失风险»] },
    express .provider .effect .user [.«处理需合理时间»],
    express .provider .disclaimer .user [.«采取行动前已生后果»] { excluded := [.«平台有法定过错»] }]

-- 服务范围 · 用户应仅在平台使用观看缓存搜索订阅发布等服务
def paragraph_3883 : Clause :=
  clause 3883 "4.1.1" "a77df38ea9657bff" [
    express .user .duty .provider [.«仅在平台使用观看缓存搜索订阅发布等服务»],
    express .provider .effect .user [.«排除非法分离的服务»] { required := [.«非法分离»] },
    express .user .liability .provider [.«全部法律后果»] { required := [.«非法分离»] },
    express .provider .duty .user [.«依法追责»] { required := [.«非法分离»] }]

-- 渠道 · 用户被建议使用官方渠道
def paragraph_4068 : Clause :=
  clause 4068 "4.1.1@4068" "7ef95c5f927216eb" [
    express .user .advice .provider [.«使用官方渠道»],
    express .provider .power .user [.«立即删除取消清零封号»] { required := [.«发现非法取得服务»] },
    express .user .liability .provider [.«全部不利后果»] { required := [.«非法取得服务»] }]

-- 软件 · 平台有权公告后修改替换升级软件
def paragraph_4192 : Clause :=
  clause 4192 "4.1.2" "7ce14844aa90ffc2" [
    express .provider .power .user [.«公告后修改替换升级软件»],
    express .user .duty .provider [.«直接拒绝停止或取消»] { required := [.«不接受软件变更»] },
    express .user .effect .provider [.«视为接受且仍受协议约束»]
      { required := [.«软件变更»],
        excluded := [.«拒绝停止或取消»] }]

-- 衍生品 · 排除另公告时，用户对应的效果为不享有记录积分等级券及下载等所有权
def paragraph_4351 : Clause :=
  clause 4351 "4.1.3" "8feb8a2330d32b56" [
    express .user .effect .provider [.«不享有记录积分等级券及下载等所有权»] { excluded := [.«另公告»] },
    express .user .permission .provider [.«依平台规则使用衍生品»],
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 利用限制 · 用户不得利用服务或衍生品倒卖等非法牟利、借此侵权、非法窃取盗用账户积分等
def paragraph_4518 : Clause :=
  clause 4518 "4.1.3@4518" "d0206455b98a5846" [
    express .user .ban .provider [.«利用服务或衍生品倒卖等非法牟利», .«借此侵权», .«非法窃取盗用账户积分等»]]

-- 支付 · 使用第三方工具充值或支付时，用户可能商业风险与经济损失
def paragraph_4664 : Clause :=
  clause 4664 "4.1.4" "ac745d0192215e14" [
    express .user .possibility .provider [.«商业风险与经济损失»] { required := [.«使用第三方工具充值或支付»] },
    express .provider .liability .user [.«依法定范围担责»] { required := [.«已充分履约且合法», .«法律明定»] }]

-- 上传 · 排除电视等受政策管控禁发平台时，用户可上传发布传输内容
def paragraph_4907 : Clause :=
  clause 4907 "4.2.1" "b657b1316973ce72" [
    express .user .permission .provider [.«上传发布传输内容»] { excluded := [.«电视等受政策管控禁发平台»] },
    express .user .liability .provider [.«相关法律责任»] { alternatives := [.«上传内容», .«发布内容», .«传输内容»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 许可 · 永久期间的例外保留在期限上，未推定既有衍生物回收。再许可中区分征求与取得
def paragraph_5075 : Clause :=
  clause 5075 "4.2.2" "f1fd3a460ee945f9" [
    express .user .effect .provider [.«被视为版权所有人»]
      { alternatives := [.«上传内容», .«发布内容», .«传输内容»],
        excluded := [.«有相反证明»] },
    express .provider .permission .user [.«全球免费存储使用发布复制修改改编出版翻译», .«制作衍生作品传播表演展示», .«全部或部分编入其他作品技术媒体», .«多端下载点播传输和推广»]
      { alternatives := [.«上传内容», .«发布内容», .«传输内容»],
        excluded := [.«双方另有约定»] },
    express .provider .permission .user [.«商业开发»]
      { alternatives := [.«上传内容», .«发布内容»],
        excluded := [.«双方另有约定»] },
    express .provider .effect .user [.«使用许可期限永久»]
      { alternatives := [.«上传内容», .«发布内容», .«传输内容»],
        excluded := [.«双方另有约定», .«主动删除», .«请求平台下线该视频»] },
    express .provider .permission .user [.«再授权第三方相同使用»]
      { required := [.«上传内容», .«先行告知», .«已征求明示同意»],
        excluded := [.«双方另有约定»] } (reading := .consentRequested),
    express .provider .permission .user [.«再授权第三方相同使用»]
      { required := [.«上传内容», .«先行告知», .«取得明示同意»],
        excluded := [.«双方另有约定»] } (reading := .consentSecured)]

-- 用户内容 · 平台声明免于承担信息准确真实可用安全完整正当性、信息错误瑕疵及所致损失
def paragraph_5578 : Clause :=
  clause 5578 "4.2.3" "c48481c54af930b0" [
    express .provider .disclaimer .user [.«信息准确真实可用安全完整正当性», .«信息错误瑕疵及所致损失»],
    express .provider .effect .user [.«不背书推荐表态»],
    express .user .possibility .provider [.«接触不当信息»],
    express .user .ban .provider [.«因接触不当信息追责»],
    express .user .liability .provider [.«使用风险»] { required := [.«使用内容信息»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 营销 · 平台可在平台及用户内容中投放广告、站内短信公告等发送营销信息
def paragraph_5835 : Clause :=
  clause 5835 "4.2.4" "933cc83818b90085" [
    express .provider .permission .user [.«在平台及用户内容中投放广告», .«站内短信公告等发送营销信息»],
    express .user .duty .provider [.«短信退订或明确书面告知»] { required := [.«不再同意接收»] }]

-- 加速 · 提速改善体验时，平台可使用新传输技术
def paragraph_6032 : Clause :=
  clause 6032 "4.2.5" "a90a20acd2c33142" [
    express .provider .permission .user [.«使用新传输技术»] { required := [.«提速改善体验»] },
    express .provider .possibility .user [.«使用终端设备和内容访问信息»] { required := [.«提速改善体验»] }]

-- 信息管理 · 上传内容或发布内容或传输内容时，用户应守法并维护正确导向及公共利益
def paragraph_6126 : Clause :=
  clause 6126 "4.3.1" "d9df152eb14293b4" [
    express .user .duty .provider [.«守法并维护正确导向及公共利益»]
      { alternatives := [.«上传内容», .«发布内容», .«传输内容»] },
    express .provider .power .user [.«管理上传发布传输信息»],
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»] { required := [.«发现依法禁发禁传信息»] }]

-- 宪法 · 发现反对宪法基本原则内容时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6357 : Clause :=
  clause 6357 "4.3.1(1)" "7d333d2df518d40a" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现反对宪法基本原则内容»] }] (sources := [6126])

-- 统一 · 发现危害统一主权领土内容时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6374 : Clause :=
  clause 6374 "4.3.1(2)" "859e7f4ea2906b4f" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现危害统一主权领土内容»] }] (sources := [6126])

-- 国安 · 发现泄密危害国安或国家荣誉利益内容时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6394 : Clause :=
  clause 6394 "4.3.1(3)" "f1be367cbd30e527" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现泄密危害国安或国家荣誉利益内容»] }] (sources := [6126])

-- 民族 · 发现煽动仇恨歧视破坏团结侵害风俗内容时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6424 : Clause :=
  clause 6424 "4.3.1(4)" "b4bb13e3718894f1" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现煽动仇恨歧视破坏团结侵害风俗内容»] }] (sources := [6126])

-- 宗教 · 发现破坏宗教政策或宣传邪教迷信时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6460 : Clause :=
  clause 6460 "4.3.1(5)" "bd99852a3412599b" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现破坏宗教政策或宣传邪教迷信»] }] (sources := [6126])

-- 谣言 · 发现造谣传谣扰乱秩序破坏稳定时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6484 : Clause :=
  clause 6484 "4.3.1(6)" "21bfdb140241226d" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现造谣传谣扰乱秩序破坏稳定»] }] (sources := [6126])

-- 历史 · 发现歪曲历史等虚假内容时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6521 : Clause :=
  clause 6521 "4.3.1(7)" "6bfd851e23628bfd" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现歪曲历史等虚假内容»] }] (sources := [6126])

-- 诱导 · 发现诱导未成年犯罪或渲染暴恐色情赌博时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6555 : Clause :=
  clause 6555 "4.3.1(8)" "c1978d059a91aeef" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现诱导未成年犯罪或渲染暴恐色情赌博»] }] (sources := [6126])

-- 权益 · 发现侮辱诽谤侵犯人格知识产权等时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6587 : Clause :=
  clause 6587 "4.3.1(9)" "61b87cc5106c3543" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现侮辱诽谤侵犯人格知识产权等»] }] (sources := [6126])

-- 公德 · 发现危害公德损害文化传统时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6625 : Clause :=
  clause 6625 "4.3.1(10)" "3ef52ef75ed2d12b" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现危害公德损害文化传统»] }] (sources := [6126])

-- 其他 · 发现其他国家禁止内容时，平台应立即停传清除防扩散并保存记录上报
def paragraph_6649 : Clause :=
  clause 6649 "4.3.1(11)" "27eaae8415823e03" [
    express .provider .duty .user [.«立即停传清除防扩散并保存记录上报»]
      { required := [.«发现其他国家禁止内容»] }] (sources := [6126])

-- 后果 · 传播前述违法信息或传播侵权内容时，用户承担的责任为直接承担全部不利后果
def paragraph_6676 : Clause :=
  clause 6676 "4.3.2" "92ce20dcad83b7c6" [
    express .user .liability .provider [.«直接承担全部不利后果»] { alternatives := [.«传播前述违法信息», .«传播侵权内容»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] },
    express .user .duty .provider [.«消除影响», .«赔偿全部损失含名誉及维权合理费用»]
      { required := [.«平台因此受损»],
        alternatives := [.«传播前述违法信息», .«传播侵权内容»] }] (sources := [6126])

-- 行为 · 下列禁止同时及于本人和允许他人借号
def paragraph_6889 : Clause :=
  clause 6889 "@6889" "3c942271967e93bf" [] (reason := "下列禁止同时及于本人和允许他人借号")

-- 冒名 · 注册时或使用时时，用户不得冒充或虚称关联
def paragraph_6935 : Clause :=
  clause 6935 "4.4(1)" "09491ac8924e2baf" [
    express .user .ban .provider [.«冒充或虚称关联»]
      { alternatives := [.«注册时», .«使用时»] } (ways := [.direct, .allow])] (sources := [6889])

-- 来源 · 用户不得伪造标题等误导来源
def paragraph_7001 : Clause :=
  clause 7001 "4.4(2)" "e05ba965e347c123" [
    express .user .ban .provider [.«伪造标题等误导来源»] (ways := [.direct, .allow])] (sources := [6889])

-- 权限 · 用户不得上传发布邮件或传输无权传输内容
def paragraph_7036 : Clause :=
  clause 7036 "4.4(3)" "ab157e88edc319b0" [
    express .user .ban .provider [.«上传发布邮件或传输无权传输内容»] (ways := [.direct, .allow])] (sources := [6889])

-- 商讯 · 未获邀约或未经授权时，用户不得发送垃圾推广等商业讯息
def paragraph_7084 : Clause :=
  clause 7084 "4.4(4)" "e3c18642c0c9fab5" [
    express .user .ban .provider [.«发送垃圾推广等商业讯息»]
      { alternatives := [.«未获邀约», .«未经授权»] } (ways := [.direct, .allow])] (sources := [6889])

-- 商用 · 排除平台明确许可时，用户不得商用或为第三方利益使用平台
def paragraph_7125 : Clause :=
  clause 7125 "4.4(5)" "269cbcdaf2ad098a" [
    express .user .ban .provider [.«商用或为第三方利益使用平台»]
      { excluded := [.«平台明确许可»] } (ways := [.direct, .allow])] (sources := [6889])

-- 骚扰 · 用户不得跟踪或骚扰
def paragraph_7164 : Clause :=
  clause 7164 "4.4(6)" "caeb1712184a90d6" [
    express .user .ban .provider [.«跟踪或骚扰»] (ways := [.direct, .allow])] (sources := [6889])

-- 违法 · 用户不得参加非法或可能非法活动交易
def paragraph_7181 : Clause :=
  clause 7181 "4.4(7)" "ee0ef3a41ed1ccc4" [
    express .user .ban .provider [.«参加非法或可能非法活动交易»] (ways := [.direct, .allow]),
    express .provider .power .user [.«认定行为规则并处理»] { required := [.«行为可能非法»] }] (sources := [6889])

-- 赌博 · 用户不得赌博提供数据或诱赌
def paragraph_7259 : Clause :=
  clause 7259 "4.4(8)" "7f984bba4b38b25f" [
    express .user .ban .provider [.«赌博提供数据或诱赌»] (ways := [.direct, .allow])] (sources := [6889])

-- 产权 · 用户不得利用或侵犯平台知识产权含试图逆向
def paragraph_7290 : Clause :=
  clause 7290 "4.4(9)" "27e3be7260f33a00" [
    express .user .ban .provider [.«利用或侵犯平台知识产权含试图逆向»] (ways := [.direct, .allow])] (sources := [6889])

-- 自动化 · 用户不得自动化接入平台或收集处理内容
def paragraph_7385 : Clause :=
  clause 7385 "4.4(10)" "0030f4e0ec698c0e" [
    express .user .ban .provider [.«自动化接入平台或收集处理内容»] (ways := [.direct, .allow])] (sources := [6889])

-- 模仿 · 用户不得以框架镜像等技术模仿外观功能
def paragraph_7461 : Clause :=
  clause 7461 "4.4(11)" "3de95ebd3c765d22" [
    express .user .ban .provider [.«以框架镜像等技术模仿外观功能»] (ways := [.direct, .allow])] (sources := [6889])

-- 接入 · 用户不得干预或试图干预他方接入
def paragraph_7503 : Clause :=
  clause 7503 "4.4(12)" "fa1a5f63b206ded7" [
    express .user .ban .provider [.«干预或试图干预他方接入»] (ways := [.direct, .allow])] (sources := [6889])

-- 恶意程序 · 用户不得故意传播恶意代码或损坏文件
def paragraph_7534 : Clause :=
  clause 7534 "4.4(13)" "b49f8187d2e8b128" [
    express .user .ban .provider [.«故意传播恶意代码或损坏文件»] (ways := [.direct, .allow])] (sources := [6889])

-- 隐私 · 排除本人明确同意时，用户不得分享发布可识别个人资料
def paragraph_7576 : Clause :=
  clause 7576 "4.4(14)" "0b41850e455f75fd" [
    express .user .ban .provider [.«分享发布可识别个人资料»]
      { excluded := [.«本人明确同意»] } (ways := [.direct, .allow])] (sources := [6889])

-- 安全 · 用户不得探测系统弱点或规避尝试规避安全功能
def paragraph_7610 : Clause :=
  clause 7610 "4.4(15)" "d8317e2815aae0da" [
    express .user .ban .provider [.«探测系统弱点或规避尝试规避安全功能»] (ways := [.direct, .allow])] (sources := [6889])

-- 软件 · 用户不得反编译逆向或尝试
def paragraph_7687 : Clause :=
  clause 7687 "4.4(16)" "5b72ba81aaaa2250" [
    express .user .ban .provider [.«反编译逆向或尝试»] (ways := [.direct, .allow])] (sources := [6889])

-- 滥用 · 用户不得为破坏滥用开多账号、恶意上传重复无效海量数据
def paragraph_7730 : Clause :=
  clause 7730 "4.4(17)" "bf71251833e257b7" [
    express .user .ban .provider [.«为破坏滥用开多账号», .«恶意上传重复无效海量数据»] (ways := [.direct, .allow])] (sources := [6889])

-- 侵权 · 用户不得网络侵害他人合法权益
def paragraph_7773 : Clause :=
  clause 7773 "4.4(18)" "e5d723b61d33d203" [
    express .user .ban .provider [.«网络侵害他人合法权益»] (ways := [.direct, .allow])] (sources := [6889])

-- 法令 · 用户不得故意非故意违反中国有效规范
def paragraph_7809 : Clause :=
  clause 7809 "4.4(19)" "5ea9700b7ac2eafe" [
    express .user .ban .provider [.«故意非故意违反中国有效规范»] (ways := [.direct, .allow])] (sources := [6889])

-- 广告 · 用户不得修改篡改服务功能或全部部分屏蔽广告
def paragraph_7854 : Clause :=
  clause 7854 "4.4(20)" "5bdb365a64c09ddc" [
    express .user .ban .provider [.«修改篡改服务功能或全部部分屏蔽广告»] (ways := [.direct, .allow])] (sources := [6889])

-- 版权 · 用户不得破坏版权保护措施
def paragraph_7925 : Clause :=
  clause 7925 "4.4(21)" "520b8ff3d90f8ad9" [
    express .user .ban .provider [.«破坏版权保护措施»] (ways := [.direct, .allow]),
    express .user .ban .provider [.«盗用平台内容含向非会员提供专享内容»]
      { excluded := [.«获许可»] } (ways := [.direct, .allow])] (sources := [6889])

-- 生成内容 · 平台对应的效果为管理生成合成标识
def paragraph_8008 : Clause :=
  clause 8008 "@8008" "b9e4a1e5003e09f4" [
    express .provider .effect .user [.«管理生成合成标识»]] (needs := ["人工智能生成合成内容标识办法"])

-- 两类标识 · 明示申请仅针对显式，分别检查例外修饰整句或仅显式
def paragraph_8110 : Clause :=
  clause 8110 "@8110" "eeb65e4c56e9cead" [
    express .provider .duty .user [.«自动加显式标识»] { required := [.«属生成合成»], excluded := [.«已申请去显式»] },
    express .provider .duty .user [.«自动加隐式标识»] { required := [.«属生成合成»] } (reading := .visibleOnly),
    express .provider .duty .user [.«自动加隐式标识»]
      { required := [.«属生成合成»],
        excluded := [.«已申请去显式»] } (reading := .bothMarks)]

-- 显式 · 可明显感知的内容或界面标识
def paragraph_8154 : Clause :=
  clause 8154 "4.5.1.1" "6308e3e188bebbd3" [] (sources := [8110]) (reason := "可明显感知的内容或界面标识")

-- 水印 · 生成图片或视频，排除已申请去显式时，平台应添加显著文字水印
def paragraph_8229 : Clause :=
  clause 8229 "4.5.1.1(1)" "01615bc8acca4387" [
    express .provider .duty .user [.«添加显著文字水印»]
      { required := [.«生成图片或视频»],
        excluded := [.«已申请去显式»] }] (sources := [8110, 8154])

-- 对话 · 交互对话，排除已申请去显式时，平台应界面明确展示生成提示
def paragraph_8272 : Clause :=
  clause 8272 "4.5.1.1(2)" "57fb38fda2f6293f" [
    express .provider .duty .user [.«界面明确展示生成提示»]
      { required := [.«交互对话»],
        excluded := [.«已申请去显式»] }] (sources := [8110, 8154])

-- 隐式 · 原编号1.5.1.2，图片视频等文件中的溯源标识
def paragraph_8305 : Clause :=
  clause 8305 "1.5.1.2" "0baf7f79b813f6a2" [
    express .provider .duty .user [.«在元数据嵌入隐式标识»]
      { required := [.«生成图片视频等文件»] }] (sources := [8110])
    (needs := ["标识服务提供者编码规则"])

-- 不得移除 · 平台默认已加时，用户不得移除遮挡篡改隐藏规避显隐标识
def paragraph_8457 : Clause :=
  clause 8457 "@8457" "3f6549ae04a5289d" [
    express .user .ban .provider [.«移除遮挡篡改隐藏规避显隐标识»] { required := [.«平台默认已加»] },
    express .user .possibility .provider [.«法律责任»] { required := [.«违反标识义务»] }]

-- 申请 · 特定合法场景时，用户可联系客服申请无显式输出
def paragraph_8541 : Clause :=
  clause 8541 "@8541" "ffce61bf11f2bec9" [
    express .user .permission .provider [.«联系客服申请无显式输出»] { required := [.«特定合法场景»] },
    express .user .duty .provider [.«同意遵守特别约定»] { required := [.«申请无显式输出»] }]

-- 承诺 · 后续使用传播者的两项承诺
def paragraph_8606 : Clause :=
  clause 8606 "4.5.3(1)" "9764634ec23aa4b6" [] (sources := [8541]) (reason := "后续使用传播者的两项承诺")

-- 使用 · 后续使用无显式输出时，用户承担的责任为使用输出全部法律责任
def paragraph_8641 : Clause :=
  clause 8641 "4.5.3(1)@8641" "aaf339db541c4943" [
    express .user .liability .provider [.«使用输出全部法律责任»]
      { required := [.«后续使用无显式输出»] }] (sources := [8541, 8606])

-- 补标 · 后续使用无显式输出，规范要求标识或使用平台或场景要求标识时，用户应自行依要求标识并确保最终用户知情
def paragraph_8666 : Clause :=
  clause 8666 "4.5.3(2)" "345363545873b688" [
    express .user .duty .provider [.«自行依要求标识并确保最终用户知情»]
      { required := [.«后续使用无显式输出»],
        alternatives := [.«规范要求标识», .«使用平台或场景要求标识»] }] (sources := [8541, 8606])

-- 限制 · 特殊版本使用承诺引文
def paragraph_8752 : Clause :=
  clause 8752 "4.5.3(2)@8752" "37e8c6f04a50b055" [] (sources := [8541]) (reason := "特殊版本使用承诺引文")

-- 风险 · 用户不得将无显式输出用于误导欺骗或侵权
def paragraph_8764 : Clause :=
  clause 8764 "@8764" "05bf5bfab368b4fe" [
    express .user .ban .provider [.«将无显式输出用于误导欺骗或侵权»],
    express .provider .power .user [.«暂停终止申请»] { alternatives := [.«监管要求», .«风险评估»] },
    express .provider .disclaimer .user [.«申请暂停终止的违约责任»]
      { alternatives := [.«监管要求», .«风险评估»] }] (sources := [8541, 8752])

-- 专项 · 使用人工智能生成服务时，用户应同时遵守生成规则
def paragraph_8864 : Clause :=
  clause 8864 "@8864" "6acfc0c452708e49" [
    express .user .duty .provider [.«同时遵守生成规则»]
      { required := [.«使用人工智能生成服务»] }]
    (needs := ["人工智能生成服务使用规则@AYC"])

-- 隐私 · 平台应高度审慎处理个人信息、以技术和其他安全措施保护
def paragraph_8944 : Clause :=
  clause 8944 "5.1" "ea8e1c3a22dd2811" [
    express .provider .duty .user [.«高度审慎处理个人信息», .«以技术和其他安全措施保护»]]

-- 未成年 · 未成年保护引言
def paragraph_9049 : Clause :=
  clause 9049 "5.2" "ba27d83a58e0124a" [] (reason := "未成年保护引言")

-- 同意 · 未成年时，未成年人应在监护人指导监督下阅读、取得监护人使用同意
def paragraph_9067 : Clause :=
  clause 9067 "5.2.1" "03d078233b38968d" [
    express .minor .duty .provider [.«在监护人指导监督下阅读», .«取得监护人使用同意»] { required := [.«未成年»] }]

-- 消费 · 监护人应指导安全上网
def paragraph_9120 : Clause :=
  clause 9120 "5.2.2" "204b2f5072839b0b" [
    express .guardian .duty .provider [.«指导安全上网»],
    express .guardian .duty .provider [.«正确引导监督»] { required := [.«同意未成年使用»] },
    express .guardian .duty .provider [.«以监护人名义申请消费»] { required := [.«同意未成年使用», .«涉及消费»] },
    express .minor .effect .provider [.«视为监护认可»] { required := [.«未成年使用并行权履义»] }]

-- 提醒 · 未成年时，未成年人被建议善用网络区分现实防沉迷
def paragraph_9259 : Clause :=
  clause 9259 "5.2.3" "308e91aae4e2c3f6" [
    express .minor .advice .provider [.«善用网络区分现实防沉迷»] { required := [.«未成年»] }]

-- 隐私联系 · 隐私疑问或个人信息投诉时，用户可按免费或会员业务渠道咨询投诉
def paragraph_9326 : Clause :=
  clause 9326 "5.3" "70b3cc89ca6c957e" [
    express .user .permission .provider [.«按免费或会员业务渠道咨询投诉»]
      { alternatives := [.«隐私疑问», .«个人信息投诉»] }]
    (needs := ["优酷隐私政策"])

-- 外链 · 平台可能提供外链
def paragraph_9483 : Clause :=
  clause 9483 "@9483" "cdb02eee85b9fbea" [
    express .provider .possibility .user [.«提供外链»],
    express .provider .effect .user [.«无权控制审改所链网站»],
    express .provider .disclaimer .user [.«外链内容责任»] { excluded := [.«法律明定»] },
    express .user .advice .provider [.«访问前阅读外站条款及隐私»]]

-- 权属 · 排除用户依法享有版权或另有约定或另行声明时，相关主体对应的效果为平台内容技术软件数据等权利归平台或关联公司
def paragraph_9637 : Clause :=
  clause 9637 "7.1" "2634c405bb7caf49" [
    express .group .effect .provider [.«平台内容技术软件数据等权利归平台或关联公司»]
      { excluded := [.«用户依法享有版权», .«另有约定», .«另行声明»] },
    express .anyone .ban .provider [.«擅自使用平台权属材料»] { excluded := [.«平台许可»] }]

-- 商标 · 相关主体对应的效果为标识名称为平台或关联公司商标
def paragraph_9838 : Clause :=
  clause 9838 "7.2" "09aaababb06b2972" [
    express .group .effect .provider [.«标识名称为平台或关联公司商标»],
    express .anyone .ban .provider [.«展示使用处理平台标识», .«声称有权处理标识»] { excluded := [.«平台书面授权»] }]

-- 专有内容 · 平台对应的效果为享有专有原创独占内容完整知识产权
def paragraph_9975 : Clause :=
  clause 9975 "7.2@9975" "736c3e283fc504b0" [
    express .provider .effect .user [.«享有专有原创独占内容完整知识产权»],
    express .anyone .ban .provider [.«私自转载传播提供观看等侵权»] { excluded := [.«平台许可»] },
    express .anyone .liability .provider [.«全部法律责任»] { required := [.«擅用专有内容»] }]

-- 版权争议 · 发现可能版权侵权时，用户被建议依声明告知平台
def paragraph_10078 : Clause :=
  clause 10078 "7.3" "639879d69c5c81aa" [
    express .user .advice .provider [.«依声明告知平台»]
      { required := [.«发现可能版权侵权»] }]
    (needs := ["知识产权声明"])

-- 开源 · 用户可查第三方软件列表
def paragraph_10161 : Clause :=
  clause 10161 "7.4" "a9ea8acd454b31f1" [
    express .user .permission .provider [.«查第三方软件列表»]] (needs := ["开源列表"])

-- 声明 · 用户应阅读遵循优酷法律声明
def paragraph_10200 : Clause :=
  clause 10200 "7.5" "1240d19d34182f90" [
    express .user .duty .provider [.«阅读遵循优酷法律声明»]] (needs := ["法律声明@AYS"])

-- 违约 · 使用时违法违规或违反协议或补充协议时，用户对应的效果为视为违约
def paragraph_10272 : Clause :=
  clause 10272 "8.1" "55da156e04b7058b" [
    express .user .effect .provider [.«视为违约»] { alternatives := [.«使用时违法违规», .«违反协议或补充协议»] }]

-- 依法 · 使用时违法违规时，用户对应的效果为视为违约
def paragraph_10299 : Clause :=
  clause 10299 "8.1(1)" "5b54b6e36ac9369b" [
    express .user .effect .provider [.«视为违约»] { required := [.«使用时违法违规»] }] (sources := [10272])

-- 合同 · 违反协议或补充协议时，用户对应的效果为视为违约
def paragraph_10324 : Clause :=
  clause 10324 "8.1(2)" "6539af839576174e" [
    express .user .effect .provider [.«视为违约»]
      { required := [.«违反协议或补充协议»] }] (sources := [10272, 1401])

-- 异常 · “有权利”与所列违约后果分别保留
def paragraph_10356 : Clause :=
  clause 10356 "8.1@10356" "59e03aa7d2af33be" [
    express .provider .power .user [.«依规则约定认定程序标准», .«比对用户与群体数据认定违约»],
    express .user .permission .provider [.«充分举证», .«合理解释»] { required := [.«用户数据异常»] },
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«合理解释»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证», .«合理解释»] } (reading := .bothResponsesMissing)]
    (needs := ["平台规则"])

-- 信息处置 · 发布信息构成违约时，平台有权依规立即删屏信息或暂停查封注销账户
def paragraph_10496 : Clause :=
  clause 10496 "8.2.1" "2eb3c50acec737ff" [
    express .provider .power .user [.«依规立即删屏信息或暂停查封注销账户»] { required := [.«发布信息构成违约»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 行为 · 行为违约，平台内行为或外部行为影响平台及用户时，平台有权限制活动中止服务、扣划违约金
def paragraph_10607 : Clause :=
  clause 10607 "8.2.2" "941f1efb27652fbb" [
    express .provider .power .user [.«限制活动中止服务», .«扣划违约金»]
      { required := [.«行为违约»],
        alternatives := [.«平台内行为», .«外部行为影响平台及用户»] },
    express .provider .power .user [.«查封账户终止服务»] { required := [.«根本违约»] }]

-- 报告 · 平台上行为违法时，平台可依法上报提交记录信息
def paragraph_10746 : Clause :=
  clause 10746 "8.2.3" "13e5a7a51c19114e" [
    express .provider .permission .authority [.«依法上报提交记录信息»] { required := [.«平台上行为违法»] }]

-- 赔偿 · 行为使平台或关联公司受损时，用户应赔偿直接间接全部损失含商誉和解应诉费
def paragraph_10828 : Clause :=
  clause 10828 "@10828" "9777de9f31f70b8c" [
    express .user .duty .group [.«赔偿直接间接全部损失含商誉和解应诉费»] { required := [.«行为使平台或关联公司受损»] }]

-- 追偿 · 用户行为引起第三方主张且已向第三方履行给付等义务时，相关主体可请求追偿全部损失
def paragraph_10918 : Clause :=
  clause 10918 "@10918" "d4cc2bec20abbffd" [
    express .group .claim .user [.«追偿全部损失»] { required := [.«用户行为引起第三方主张», .«已向第三方履行给付等义务»] }]

-- 现状 · 平台应按现状可得状态提供服务并履行法定义务
def paragraph_10989 : Clause :=
  clause 10989 "8.4.1" "7c038bdd972afe0e" [
    express .provider .duty .user [.«按现状可得状态提供服务并履行法定义务»],
    express .provider .disclaimer .user [.«法律明定外责任»]
      { alternatives := [.«维护设备系统故障攻击停电», .«罢工暴乱灾害战争», .«政府行为或机关命令», .«第三方致损»] }]

-- 域外 · 平台对应的效果为由境内设施控制并提供
def paragraph_11163 : Clause :=
  clause 11163 "8.4.2" "dcedb44990d03eb7" [
    express .provider .effect .user [.«由境内设施控制并提供»],
    express .provider .disclaimer .user [.«保证境外适合可行»],
    express .user .duty .provider [.«自行确保符合当地法»] { required := [.«在其他法域使用»] },
    express .provider .liability .user [.«对应责任»] { required := [.«法律明定»] }]

-- 更新 · 法规变化或服务变化时，平台可能随时更新协议
def paragraph_11302 : Clause :=
  clause 11302 "@11302" "d82ca5a5dceb5b6a" [
    express .provider .possibility .user [.«随时更新协议»] { alternatives := [.«法规变化», .«服务变化»] },
    express .provider .duty .user [.«生效前页面弹窗站内或其他通知»] { required := [.«协议变更»] },
    express .user .duty .provider [.«继续使用前阅读新版»] { required := [.«协议变更»] },
    express .user .permission .provider [.«停用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为已读理解同意»] { required := [.«变更后继续使用»] },
    express .parties .effect .provider [.«更新纳入并自首页约定日期生效»] { required := [.«协议变更»] }]

-- 不接受 · 不接受变更时，用户应自新规生效日停用
def paragraph_11534 : Clause :=
  clause 11534 "@11534" "04189557e82bab78" [
    express .user .duty .provider [.«自新规生效日停用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为同意»] { required := [.«生效后继续使用»] }]

-- 通知 · 约定下列合理送达方式
def paragraph_11629 : Clause :=
  clause 11629 "@11629" "2fe498e937569ea5" [] (reason := "约定下列合理送达方式")

-- 公示 · 平台可公示通知
def paragraph_11652 : Clause :=
  clause 11652 "10.1(1)" "791bee8f3c35e0af" [
    express .provider .permission .user [.«公示通知»]] (sources := [11629])

-- 消息 · 平台可站内弹窗客户端推送通知
def paragraph_11662 : Clause :=
  clause 11662 "10.1(2)" "f981692aef15af75" [
    express .provider .permission .user [.«站内弹窗客户端推送通知»]] (sources := [11629])

-- 预留 · 平台可按预留方式邮件短信函件等通知
def paragraph_11685 : Clause :=
  clause 11685 "10.1(3)" "e86bbb2af7053be0" [
    express .provider .permission .user [.«按预留方式邮件短信函件等通知»]] (sources := [11629])

-- 更新 · 注册接受服务时，用户应提供真实有效联系方式保持可联系
def paragraph_11721 : Clause :=
  clause 11721 "@11721" "ce166acdea34e1ad" [
    express .user .duty .provider [.«提供真实有效联系方式保持可联系»] { required := [.«注册接受服务»] },
    express .user .duty .provider [.«及时更新联系信息»] { required := [.«联系方式变更»] }]

-- 站内 · 注册生成会员账户时，用户对应的效果为含子账号为有效联系方式
def paragraph_11823 : Clause :=
  clause 11823 "@11823" "a23690011d686f47" [
    express .user .effect .provider [.«含子账号为有效联系方式»] { required := [.«注册生成会员账户»] }]

-- 送达 · 发出通知时，平台应向一种或若干联系方式通知
def paragraph_11881 : Clause :=
  clause 11881 "@11881" "ce0074e042b53d2b" [
    express .provider .duty .user [.«向一种或若干联系方式通知»] { required := [.«发出通知»] },
    express .user .duty .provider [.«及时关注通知»]] (sources := [11721, 11823])

-- 退订 · 用户可用注册手机或邮箱接收营销
def paragraph_11952 : Clause :=
  clause 11952 "@11952" "29eb74745ecc4ac4" [
    express .user .permission .provider [.«用注册手机或邮箱接收营销»],
    express .user .permission .provider [.«经提供功能退订»] { required := [.«不愿接收»] }]

-- 到达 · 电子书面通知发送成功时，平台对应的效果为电子书面通知视为送达
def paragraph_12046 : Clause :=
  clause 12046 "@12046" "5f99e6b74134f9cf" [
    express .provider .effect .user [.«电子书面通知视为送达»] { required := [.«电子书面通知发送成功»] },
    express .provider .effect .user [.«按邮戳时间视为送达»]
      { required := [.«按所供地址邮寄书面通知»] }] (sources := [11629])

-- 交易纠纷 · 平台交易纠纷时，平台可电子或邮寄送达投诉文件法律文书
def paragraph_12194 : Clause :=
  clause 12194 "@12194" "1bca6c400b888913" [
    express .provider .permission .user [.«电子或邮寄送达投诉文件法律文书»] { required := [.«平台交易纠纷»] },
    express .authority .permission .provider [.«电子或邮寄送达投诉文件法律文书»] { required := [.«平台交易纠纷»] },
    express .user .effect .provider [.«认可注册更新电子地址及法定或有效邮址»] { required := [.«平台交易纠纷»] },
    express .provider .effect .user [.«发出视为送达»] { required := [.«平台交易纠纷», .«按指定方式发出文书»] }]

-- 多途径 · 平台交易纠纷时，有权机关可并用一种或多种合法方式送达
def paragraph_12408 : Clause :=
  clause 12408 "@12408" "bf2868473bbeb136" [
    express .authority .permission .provider [.«并用一种或多种合法方式送达»] { required := [.«平台交易纠纷»] },
    express .authority .priority .provider [.«多途径送达时间»]
      { required := [.«司法多种送达»] }
      (takesPriority := ["最先送达方式"])] (sources := [12194])
    (needs := ["最先送达方式"])

-- 后果 · 用户应保证准确有效并实时更新
def paragraph_12485 : Clause :=
  clause 12485 "@12485" "d5e27841a65b6a86" [
    express .user .duty .provider [.«保证准确有效并实时更新»],
    express .user .liability .provider [.«未及时送达可能法律后果»]
      { required := [.«联系错误或更新滞后致无法或迟延送达»] }] (sources := [12194])

-- 主动终止 · 任一路径允许用户终止
def paragraph_12599 : Clause :=
  clause 12599 "11.1.1" "d30a60028fff8056" [] (reason := "任一路径允许用户终止")

-- 自行注销 · 满足公示清理条件且经网站注销时，用户有权终止协议
def paragraph_12632 : Clause :=
  clause 12632 "11.1.1(1)" "60aa6d4ce1aa3f65" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示清理条件», .«经网站注销»] }] (sources := [12599])
    (needs := ["优酷账号注销协议@AYX"])

-- 变更 · 变更生效前停用且明示拒绝变更时，用户有权终止协议
def paragraph_12671 : Clause :=
  clause 12671 "11.1.1(2)" "06a0a6dd4f5016dd" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前停用», .«明示拒绝变更»] }] (sources := [12599])

-- 停用 · 明示不再使用且符合平台终止条件时，用户有权终止协议
def paragraph_12700 : Clause :=
  clause 12700 "11.1.1(3)" "52148b8cf2baeb34" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不再使用», .«符合平台终止条件»] }] (sources := [12599])

-- 平台终止 · 下列事由可按第十条通知终止
def paragraph_12733 : Clause :=
  clause 12733 "11.1.2" "7f3abdfe178f4f40" [] (sources := [11629]) (reason := "下列事由可按第十条通知终止")

-- 违约 · 用户违约且依违约条款可终止时，平台有权通知终止协议
def paragraph_12783 : Clause :=
  clause 12783 "11.1.2(1)" "3c9d4766ac7d7ec4" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款可终止»] }] (sources := [12733])

-- 查封 · 依规查封，转让本人账户或盗用他人账户或发布违禁信息或骗取财物或不当牟利等时，平台有权通知终止协议
def paragraph_12811 : Clause :=
  clause 12811 "11.1.2(2)" "12a4da0c16bd3f86" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依规查封»],
        alternatives := [.«转让本人账户», .«盗用他人账户», .«发布违禁信息», .«骗取财物», .«不当牟利等»] }] (sources := [12733])

-- 多次违规 · 其他多次严重违规且依规查封时，平台有权通知终止协议
def paragraph_12881 : Clause :=
  clause 12881 "11.1.2(3)" "166e672abd2bb127" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他多次严重违规», .«依规查封»] }] (sources := [12733])

-- 清理 · 依据协议清理账户时，平台有权通知终止协议
def paragraph_12935 : Clause :=
  clause 12935 "11.1.2(4)" "3b1d3a4f434ba08a" [
    express .provider .power .user [.«通知终止协议»] { required := [.«依据协议清理账户»] }] (sources := [12733])

-- 严重侵权 · 平台内侵害他人权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_12960 : Clause :=
  clause 12960 "11.1.2(5)" "ae45112bfa8b0abc" [
    express .provider .power .user [.«通知终止协议»]
      { alternatives := [.«平台内侵害他人权益», .«其他严重违法违约»] }] (sources := [12733])

-- 法规 · 其他法定终止事由时，平台有权通知终止协议
def paragraph_12992 : Clause :=
  clause 12992 "11.1.2(6)" "1da251b17419c2cf" [
    express .provider .power .user [.«通知终止协议»] { required := [.«其他法定终止事由»] }] (sources := [12733])

-- 信息 · 协议终止，排除法律明定时，平台无须披露账户信息
def paragraph_13032 : Clause :=
  clause 13032 "11.2.1" "a7bee7d6b7b2785c" [
    express .provider .noDuty .user [.«披露账户信息»] { required := [.«协议终止»], excluded := [.«法律明定»] },
    express .provider .noDuty .external [.«向指定第三方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明定»] }]

-- 存续 · 协议终止后下列平台权利
def paragraph_13095 : Clause :=
  clause 13095 "11.2.2" "43a19f4a122d6051" [] (reason := "协议终止后下列平台权利")

-- 数据 · 协议终止时，平台可依法删除或匿名化个人信息、按法定期限方式保存其他内容信息
def paragraph_13126 : Clause :=
  clause 13126 "11.2.2(1)" "6d6a2a76b0d50a52" [
    express .provider .permission .user [.«依法删除或匿名化个人信息», .«按法定期限方式保存其他内容信息»]
      { required := [.«协议终止»] }] (sources := [13095])

-- 追究 · 协议终止且既往违约时，平台有权依约追究过往违约
def paragraph_13195 : Clause :=
  clause 13195 "11.2.2(2)" "ea0c8809aa9de88c" [
    express .provider .power .user [.«依约追究过往违约»]
      { required := [.«协议终止», .«既往违约»] }] (sources := [13095])

-- 订单 · 协议终止且存续期内发生订单时，平台有权关闭订单、退回费用、扣费作为违约金
def paragraph_13228 : Clause :=
  clause 13228 "11.2.3" "83dd2d0dc7cef995" [
    express .provider .power .user [.«关闭订单», .«退回费用», .«扣费作为违约金»]
      { required := [.«协议终止», .«存续期内发生订单»] }]

-- 法律 · 双方对应的效果为适用中国法
def paragraph_13320 : Clause :=
  clause 13320 "12.1" "e6c409e668386eb5" [
    express .parties .effect .provider [.«适用中国法»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { required := [.«法无规定»] }]

-- 争议 · 相关争议时，双方应协商
def paragraph_13397 : Clause :=
  clause 13397 "12.2" "5412b3fbe88dc501" [
    express .parties .duty .provider [.«协商»] { required := [.«相关争议»] },
    express .parties .permission .provider [.«向被告所在地人民法院起诉»] { required := [.«相关争议», .«协商不成»] }]

-- 可分 · 条款废止或条款无效或条款不可执行时，双方对应的效果为单条可分不影响余条
def paragraph_13470 : Clause :=
  clause 13470 "12.3" "fb977968762c5300" [
    express .parties .effect .provider [.«单条可分不影响余条»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

def agreement : Agreement where
  version := "alibaba-youku-services-cn-9b5247c80fd45dc4"
  operator := "优酷信息技术（北京）有限公司及相关服务运营关联单位"
  clauses := [
    paragraph_48, paragraph_59, paragraph_141, paragraph_150,
    paragraph_379, paragraph_682, paragraph_745, paragraph_860,
    paragraph_944, paragraph_1225, paragraph_1289, paragraph_1401,
    paragraph_1466, paragraph_1524, paragraph_1636, paragraph_1710,
    paragraph_1957, paragraph_2097, paragraph_2143, paragraph_2294,
    paragraph_2439, paragraph_2455, paragraph_2475, paragraph_2491,
    paragraph_2589, paragraph_2707, paragraph_2803, paragraph_2918,
    paragraph_3059, paragraph_3142, paragraph_3258, paragraph_3354,
    paragraph_3437, paragraph_3742, paragraph_3883, paragraph_4068,
    paragraph_4192, paragraph_4351, paragraph_4518, paragraph_4664,
    paragraph_4907, paragraph_5075, paragraph_5578, paragraph_5835,
    paragraph_6032, paragraph_6126, paragraph_6357, paragraph_6374,
    paragraph_6394, paragraph_6424, paragraph_6460, paragraph_6484,
    paragraph_6521, paragraph_6555, paragraph_6587, paragraph_6625,
    paragraph_6649, paragraph_6676, paragraph_6889, paragraph_6935,
    paragraph_7001, paragraph_7036, paragraph_7084, paragraph_7125,
    paragraph_7164, paragraph_7181, paragraph_7259, paragraph_7290,
    paragraph_7385, paragraph_7461, paragraph_7503, paragraph_7534,
    paragraph_7576, paragraph_7610, paragraph_7687, paragraph_7730,
    paragraph_7773, paragraph_7809, paragraph_7854, paragraph_7925,
    paragraph_8008, paragraph_8110, paragraph_8154, paragraph_8229,
    paragraph_8272, paragraph_8305, paragraph_8457, paragraph_8541,
    paragraph_8606, paragraph_8641, paragraph_8666, paragraph_8752,
    paragraph_8764, paragraph_8864, paragraph_8944, paragraph_9049,
    paragraph_9067, paragraph_9120, paragraph_9259, paragraph_9326,
    paragraph_9483, paragraph_9637, paragraph_9838, paragraph_9975,
    paragraph_10078, paragraph_10161, paragraph_10200, paragraph_10272,
    paragraph_10299, paragraph_10324, paragraph_10356, paragraph_10496,
    paragraph_10607, paragraph_10746, paragraph_10828, paragraph_10918,
    paragraph_10989, paragraph_11163, paragraph_11302, paragraph_11534,
    paragraph_11629, paragraph_11652, paragraph_11662, paragraph_11685,
    paragraph_11721, paragraph_11823, paragraph_11881, paragraph_11952,
    paragraph_12046, paragraph_12194, paragraph_12408, paragraph_12485,
    paragraph_12599, paragraph_12632, paragraph_12671, paragraph_12700,
    paragraph_12733, paragraph_12783, paragraph_12811, paragraph_12881,
    paragraph_12935, paragraph_12960, paragraph_12992, paragraph_13032,
    paragraph_13095, paragraph_13126, paragraph_13195, paragraph_13228,
    paragraph_13320, paragraph_13397, paragraph_13470]

end Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8
