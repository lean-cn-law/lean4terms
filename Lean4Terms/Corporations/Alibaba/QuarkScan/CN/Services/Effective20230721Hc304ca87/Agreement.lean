import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87

open Lean4Terms.Agreements

-- 欢迎 · 使用夸克扫描王
def paragraph_65 : Clause :=
  clause 65 "@65" "220f2e3f106b2e13" [] (reason := "使用夸克扫描王")

-- 审阅 · 用户应使用前审慎阅读理解尤其免责限制和争议适法
def paragraph_77 : Clause :=
  clause 77 "@77" "a043cd15b74f14bb" [
    express .user .duty .provider [.«使用前审慎阅读理解尤其免责限制和争议适法»],
    express .minor .duty .provider [.«监护人陪同阅读»] { required := [.«未满十八岁»] },
    express .provider .possibility .user [.«加粗下划线等突出重大权益条款»]]

-- 接受 · 下载或安装或使用或注册或登录或使用相关服务时，用户对应的效果为视为已读懂接受全部并成为扫描王用户
def paragraph_204 : Clause :=
  clause 204 "@204" "2cafbedf420b1a51" [
    express .user .effect .provider [.«视为已读懂接受全部并成为扫描王用户»]
      { alternatives := [.«下载», .«安装», .«使用», .«注册», .«登录», .«使用相关服务»] },
    express .provider .possibility .user [.«不定期更新»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受最新约束»] { required := [.«继续使用或操作»] }]

-- 形态 · 夸克扫描王应用含鸿蒙版
def paragraph_369 : Clause :=
  clause 369 "1.1" "f29327831782a860" [] (reason := "夸克扫描王应用含鸿蒙版")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_445 : Clause :=
  clause 445 "1.2" "cebfbe61ba83e6ca" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 最新上市年报披露的关联公司
def paragraph_505 : Clause :=
  clause 505 "1.3" "43797061bb53e03a" [] (needs := ["阿里巴巴集团最新上市年报"]) (reason := "最新上市年报披露的关联公司")

-- 生效 · 双方对应的效果为确认接受与使用孰先生效
def paragraph_592 : Clause :=
  clause 592 "2.1" "40c9cc006931ea53" [
    express .parties .effect .provider [.«确认接受与使用孰先生效»]]

-- 组成 · 双方对应的效果为扫描隐私夸克隐私儿童会员续费及新增规则并入
def paragraph_652 : Clause :=
  clause 652 "2.2" "8187497609993163" [
    express .parties .effect .provider [.«扫描隐私夸克隐私儿童会员续费及新增规则并入»],
    express .user .effect .provider [.«视为同意遵守相应规则»]
      { required := [.«使用扫描王相应服务»] }]
    (needs := ["扫描王隐私", "夸克隐私", "儿童规则", "扫描王会员", "扫描王续费", "新增规则"])

-- 新增 · 排除另有明示时，双方对应的效果为新功能产品服务适用本协议
def paragraph_787 : Clause :=
  clause 787 "2.3" "b71a9a513e6247bf" [
    express .parties .effect .provider [.«新功能产品服务适用本协议»] { excluded := [.«另有明示»] }]

-- 账户 · 平台可能要求注册或夸克账号登录
def paragraph_843 : Clause :=
  clause 843 "3.1" "20dab4c082b522b3" [
    express .provider .possibility .user [.«要求注册或夸克账号登录»],
    express .provider .power .user [.«拒绝服务»]
      { required := [.«需要注册或登录»],
        excluded := [.«注册账户», .«使用夸克账号登录»] }]

-- 信息 · 注册账户时，用户应按提示提交真实完整准确信息
def paragraph_906 : Clause :=
  clause 906 "3.2(1)" "628cc8209bc06c12" [
    express .user .duty .provider [.«按提示提交真实完整准确信息»] { required := [.«注册账户»] },
    express .user .ban .provider [.«用他人信息或虚假信息注册»]] (sources := [843])

-- 归属 · 平台对应的效果为夸克持有账号所有权
def paragraph_961 : Clause :=
  clause 961 "3.2(2)" "4203e00f82acb7ad" [
    express .provider .effect .user [.«夸克持有账号所有权»],
    express .user .effect .provider [.«仅获账号使用权»] { required := [.«完成注册»] }] (sources := [843])

-- 骗注 · 发现虚假骗注时，平台有权免通知限改删资料限制暂停冻结注销并终止等
def paragraph_1001 : Clause :=
  clause 1001 "3.3" "a5bd8dd7d2f4d46e" [
    express .provider .power .user [.«免通知限改删资料限制暂停冻结注销并终止等»] { required := [.«发现虚假骗注»] }]

-- 找回 · 用户应妥善保管账号
def paragraph_1081 : Clause :=
  clause 1081 "3.4" "ea41336ffc132b2c" [
    express .user .duty .provider [.«妥善保管账号»],
    express .provider .power .user [.«拒绝找回并视情况冻结封号»] { alternatives := [.«转让买卖出借致纠纷», .«无法判断归属»] }]

-- 凭据 · 用户应保管账号密码及其他有效识别信息
def paragraph_1171 : Clause :=
  clause 1171 "3.5" "a27b2770d806eb67" [
    express .user .duty .provider [.«保管账号密码及其他有效识别信息»],
    express .user .liability .provider [.«个人原因泄露丢失被窃篡改等损失», .«凭账号密码所为的一切行为»],
    express .provider .disclaimer .user [.«使用账号密码行为责任»]]

-- 盗用 · 发现账号密码被冒用盗用时，用户应立即有效通知并要求暂停
def paragraph_1290 : Clause :=
  clause 1290 "3.6" "ed8cae4861d5d90b" [
    express .user .duty .provider [.«立即有效通知并要求暂停»] { required := [.«发现账号密码被冒用盗用»] },
    express .provider .disclaimer .user [.«用户损失责任»] { required := [.«采取行动合理期内»] },
    express .user .duty .provider [.«主动登录按指引解绑»] { required := [.«停用关联手机号»] }]

-- 许可 · 用户可不可转让可撤销非排他使用软件服务
def paragraph_1433 : Clause :=
  clause 1433 "4.1" "8a43df5e1b20dfe2" [
    express .user .permission .provider [.«不可转让可撤销非排他使用软件服务»],
    express .user .ban .provider [.«商业安装使用运行软件服务»] { excluded := [.«另有书面约定»] }]

-- 安装 · 用户可从授权第三方获取软件
def paragraph_1520 : Clause :=
  clause 1520 "4.2" "da9025df2f9f078d" [
    express .user .permission .provider [.«从授权第三方获取软件»],
    express .provider .disclaimer .user [.«正常使用保证和损失责任»] { required := [.«非授权第三方获取软件或同名程序»] }]

-- 内容 · 扫描拍摄上传制作含转换分享传播受限
def paragraph_1617 : Clause :=
  clause 1617 "4.3" "832e122a05165334" [] (reason := "扫描拍摄上传制作含转换分享传播受限")

-- 原则 · 用户不得反宪法原则信息
def paragraph_1670 : Clause :=
  clause 1670 "4.3(1)" "80fbbcefb1d2ca11" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_1696 : Clause :=
  clause 1696 "4.3(2)" "533a49dead3df309" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 荣誉 · 用户不得损害国家荣誉和利益
def paragraph_1730 : Clause :=
  clause 1730 "4.3(3)" "b9fcdd0c55b48cca" [
    express .user .ban .provider [.«损害国家荣誉和利益»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 英烈 · 用户不得歪曲否定英烈事迹精神或侵害英烈姓名肖像名誉荣誉
def paragraph_1746 : Clause :=
  clause 1746 "4.3(4)" "df294360f60d407b" [
    express .user .ban .provider [.«歪曲否定英烈事迹精神或侵害英烈姓名肖像名誉荣誉»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 恐怖 · 用户不得宣扬或煽动恐怖极端活动
def paragraph_1804 : Clause :=
  clause 1804 "4.3(5)" "a9f7ba791e2baf4a" [
    express .user .ban .provider [.«宣扬或煽动恐怖极端活动»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_1839 : Clause :=
  clause 1839 "4.3(6)" "5dc9af2a9db35208" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教和封建迷信
def paragraph_1864 : Clause :=
  clause 1864 "4.3(7)" "5a3ff4abc4404bde" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教和封建迷信»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 谣言 · 用户不得散布谣言扰乱经济社会秩序
def paragraph_1889 : Clause :=
  clause 1889 "4.3(8)" "b78eb5138098f448" [
    express .user .ban .provider [.«散布谣言扰乱经济社会秩序»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 暴力 · 用户不得散布淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_1912 : Clause :=
  clause 1912 "4.3(9)" "6eb83522f7524a41" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 侵权 · 用户不得侮辱诽谤侵害名誉隐私等权益
def paragraph_1944 : Clause :=
  clause 1944 "4.3(10)" "9049341e0f12e6c3" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等权益»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 其他 · 用户不得其他法律行政法规禁止内容
def paragraph_1977 : Clause :=
  clause 1977 "4.3(11)" "5a029dd5b30e54e8" [
    express .user .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.scan, .shoot, .upload, .make, .convert, .share, .distribute])] (sources := [1617])

-- 处置 · 单方判断可能危害国安公安公益或合法权益等时，平台有权不通知限制冻结注销账户暂停终止服务并删除数据
def paragraph_1998 : Clause :=
  clause 1998 "4.4" "9ba7f2ff476cf46b" [
    express .provider .power .user [.«不通知限制冻结注销账户暂停终止服务并删除数据»]
      { required := [.«单方判断可能危害国安公安公益或合法权益等»] },
    express .provider .disclaimer .user [.«处置责任»] { required := [.«单方判断可能危害国安公安公益或合法权益等»] }]

-- 账号 · 盗取非法访问滥用他人账户信息等时，用户对应的效果为属风险列举
def paragraph_2138 : Clause :=
  clause 2138 "4.4(1)" "be52b059ddf6e1f4" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«盗取非法访问滥用他人账户信息等»] }] (sources := [1998])

-- 源码 · 删除版权信息或反向尝试获取源码时，用户对应的效果为属风险列举
def paragraph_2167 : Clause :=
  clause 2167 "4.4(2)" "236862667cbfdf18" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«删除版权信息或反向尝试获取源码»] }] (sources := [1998])

-- 插件 · 商业复制修改挂接衍生品插件等接入干扰时，用户对应的效果为属风险列举
def paragraph_2233 : Clause :=
  clause 2233 "4.4(3)" "c98fc8bfdf96108d" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«商业复制修改挂接衍生品插件等接入干扰»] }] (sources := [1998])

-- 干扰 · 干扰他人使用或网络正常运行时，用户对应的效果为属风险列举
def paragraph_2308 : Clause :=
  clause 2308 "4.4(4)" "54e8c30dc027c573" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«干扰他人使用或网络正常运行»] }] (sources := [1998])

-- 爬虫 · 自动访问或尝试或违反机器人文件等时，用户对应的效果为属风险列举
def paragraph_2411 : Clause :=
  clause 2411 "4.4(5)" "d7913e9d990ab55f" [
    express .user .effect .provider [.«属风险列举»]
      { alternatives := [.«自动访问或尝试», .«违反机器人文件等»] }] (sources := [1998])

-- 数据 · 商业使用租借复制修改转载镜像等信息数据时，用户对应的效果为属风险列举
def paragraph_2474 : Clause :=
  clause 2474 "4.4(6)" "61c15fa1f616917a" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«商业使用租借复制修改转载镜像等信息数据»] }] (sources := [1998])

-- 恶意 · 恶意操作或可能损害评级评论完整性准确性时，用户对应的效果为属风险列举
def paragraph_2540 : Clause :=
  clause 2540 "4.4(7)" "6654bcae9c1020e1" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«恶意操作或可能损害评级评论完整性准确性»] }] (sources := [1998])

-- 权益 · 侵犯或可能侵犯知产个人信息隐私等权利时，用户对应的效果为属风险列举
def paragraph_2610 : Clause :=
  clause 2610 "4.4(8)" "ee647759443ecaf2" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«侵犯或可能侵犯知产个人信息隐私等权利»] }] (sources := [1998])

-- 生成 · 生成内容违法违规违策非法用途或有害虚假时，用户对应的效果为属风险列举
def paragraph_2655 : Clause :=
  clause 2655 "4.4(9)" "3f12e8d2d92c7e86" [
    express .user .effect .provider [.«属风险列举»]
      { required := [.«生成内容违法违规违策非法用途或有害虚假»] }] (sources := [1998])

-- 其他 · 其他违法违约行为时，用户对应的效果为属风险列举
def paragraph_2728 : Clause :=
  clause 2728 "4.4(10)" "fa3bee54d82c6524" [
    express .user .effect .provider [.«属风险列举»] { required := [.«其他违法违约行为»] }] (sources := [1998])

-- 上传 · 用户承担的责任为公开或私下内容责任
def paragraph_2749 : Clause :=
  clause 2749 "4.5" "edd6b564a634fbb6" [
    express .user .liability .provider [.«公开或私下内容责任»] (ways := [.transmit, .upload]),
    express .user .duty .provider [.«保证获必要上传授权»] { required := [.«上传内容»] },
    express .user .ban .provider [.«侵害他人知识产权个人信息隐私等»] (ways := [.transmit, .upload])]

-- 图片 · 按本项图片处理场景或末句所有服务端上传两读
def paragraph_2865 : Clause :=
  clause 2865 "4.6" "125cfd41660dbb35" [
    express .user .duty .provider [.«保证不违法侵权不良涉政治暴力色情及有害虚假信息», .«确保模型不作非法用途»]
      { required := [.«使用扫描王生成式图片处理»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .user .liability .provider [.«不当使用致纠纷的依法责任»] { required := [.«不当使用扫描AI致纠纷»] },
    express .provider .permission .user [.«将内容用于模型训练»]
      { required := [.«使用扫描王生成式图片处理», .«上传至服务端»] } (reading := .onlyImageEdits),
    express .provider .permission .user [.«将内容用于模型训练»]
      { required := [.«上传至服务端»] } (reading := .anyServerUpload),
    express .user .permission .provider [.«通过我的客服提出异议»] { required := [.«不同意训练授权»] },
    express .provider .duty .user [.«及时处理»] { required := [.«收到授权异议»] }]

-- 付费 · 收费服务时，用户对应的效果为购买或充值后方可使用
def paragraph_3162 : Clause :=
  clause 3162 "5.1" "d669a4a682e85b9c" [
    express .user .effect .provider [.«购买或充值后方可使用»] { required := [.«收费服务»] },
    express .user .duty .provider [.«下单前核对会员名称价格数量等»] { required := [.«购买收费服务»] }]

-- 成立 · 提交订单信息且支付成功时，双方对应的效果为买卖合同成立生效
def paragraph_3234 : Clause :=
  clause 3234 "5.2" "1c6f35a749571f00" [
    express .parties .effect .provider [.«买卖合同成立生效»] { required := [.«提交订单信息», .«支付成功»] },
    express .parties .power .provider [.«取消订单»] { excluded := [.«合同已成立生效»] },
    express .provider .effect .user [.«生效是提供会员等服务前提»]]

-- 价格 · 平台可能随时变更价格方式
def paragraph_3349 : Clause :=
  clause 3349 "5.3" "b2128705163abd47" [
    express .provider .possibility .user [.«随时变更价格方式»],
    express .provider .effect .user [.«不提供保价或退款»] { alternatives := [.«降价», .«促销»] }]

-- 异常 · 平台尽力保障展示价格准确
def paragraph_3438 : Clause :=
  clause 3438 "5.4" "3883d6c16d2b69b5" [
    express .provider .effort .user [.«保障展示价格准确»],
    express .provider .power .user [.«解除并返还已付款»] { required := [.«异常价格致继续履行显失公平», .«已协商一致»] }]

-- 资产 · 平台对应的效果为夸克账号关联会员资产且独立端和频道共享
def paragraph_3590 : Clause :=
  clause 3590 "6.1" "7e4929412d0c7fe7" [
    express .provider .effect .user [.«夸克账号关联会员资产且独立端和频道共享»]]

-- 存储 · 使用扫描王时，平台对应的效果为占用终端空间
def paragraph_3651 : Clause :=
  clause 3651 "6.2" "adab3dcc08011cfe" [
    express .provider .effect .user [.«占用终端空间»] { required := [.«使用扫描王»] }]

-- 服务端 · 登录夸克账号且使用扫描王且同意导入时，平台对应的效果为导入信息存储到夸克服务器
def paragraph_3692 : Clause :=
  clause 3692 "6.3" "86c6400a9c374312" [
    express .provider .effect .user [.«导入信息存储到夸克服务器»]
      { required := [.«登录夸克账号», .«使用扫描王», .«同意导入»] }]

-- 同步 · 已登录且本机直接修改时，平台可能按最后修改结果在本机与服务器同步
def paragraph_3739 : Clause :=
  clause 3739 "6.4" "1a21c1f4ef776006" [
    express .provider .possibility .user [.«按最后修改结果在本机与服务器同步»] { required := [.«已登录», .«本机直接修改»] },
    express .user .duty .provider [.«及时退出并调整设置防泄漏»] { required := [.«临时用非本人设备»] }]

-- 恢复 · 误删本机信息致丢失时，用户可登录账号恢复
def paragraph_3865 : Clause :=
  clause 3865 "6.5" "70f52bf8fc9ce6fa" [
    express .user .permission .provider [.«登录账号恢复»] { required := [.«误删本机信息致丢失»] },
    express .provider .disclaimer .user [.«成功恢复保证»] { required := [.«误删本机信息致丢失»] }]

-- 备份 · 平台应依法存储保护数据
def paragraph_3936 : Clause :=
  clause 3936 "6.6" "93d4454817dcf5c8" [
    express .provider .duty .user [.«依法存储保护数据»],
    express .user .advice .provider [.«自行另行备份»],
    express .provider .disclaimer .user [.«数据责任»] { alternatives := [.«未成功存储», .«自行删除»] }]

-- 注销 · 公司主动注销的情形
def paragraph_4022 : Clause :=
  clause 4022 "7.1" "dc6d6e98a438ec70" [] (reason := "公司主动注销的情形")

-- 违约 · 行为违法违约时，平台有权注销账号
def paragraph_4052 : Clause :=
  clause 4052 "7.1(1)" "dedaf0dfb21448a3" [
    express .provider .power .user [.«注销账号»] { required := [.«行为违法违约»] }] (sources := [4022])

-- 法令 · 法律规定或有权机关要求时，平台有权注销账号
def paragraph_4075 : Clause :=
  clause 4075 "7.1(2)" "13d162bfb7ca0ecb" [
    express .provider .power .user [.«注销账号»]
      { alternatives := [.«法律规定», .«有权机关要求»] }] (sources := [4022])

-- 主动 · 用户申请且审核通过且账号正常且无纠纷争议且无机关限制且无未完成交易且无余额且无未到期服务权益且无因注销而生纠纷且有其他可能影响注销情况时，用户可注销账号
def paragraph_4098 : Clause :=
  clause 4098 "7.2" "f3ed4be0a7f6b805" [
    express .user .permission .provider [.«注销账号»]
      { required := [.«用户申请», .«审核通过», .«账号正常», .«无纠纷争议», .«无机关限制», .«无未完成交易», .«无余额», .«无未到期服务权益», .«无因注销而生纠纷», .«有其他可能影响注销情况»] } (reading := .otherPresent),
    express .user .permission .provider [.«注销账号»]
      { required := [.«用户申请», .«审核通过», .«账号正常», .«无纠纷争议», .«无机关限制», .«无未完成交易», .«无余额», .«无未到期服务权益», .«无因注销而生纠纷»],
        excluded := [.«有其他可能影响注销情况»] } (reading := .otherAbsent)]

-- 正常 · 账号正常且无纠纷争议且无机关限制时，用户对应的效果为满足状态条件
def paragraph_4148 : Clause :=
  clause 4148 "7.2(1)" "8f7a12c323314aea" [
    express .user .effect .provider [.«满足状态条件»]
      { required := [.«账号正常», .«无纠纷争议», .«无机关限制»] }] (sources := [4098])

-- 交易 · 无未完成交易时，用户对应的效果为满足交易条件
def paragraph_4201 : Clause :=
  clause 4201 "7.2(2)" "9d941d54dfd44735" [
    express .user .effect .provider [.«满足交易条件»] { required := [.«无未完成交易»] }] (sources := [4098])

-- 财产 · 无余额且无未到期服务权益且无因注销而生纠纷时，用户对应的效果为满足权益条件
def paragraph_4217 : Clause :=
  clause 4217 "7.2(3)" "2db2fcf5737eb30a" [
    express .user .effect .provider [.«满足权益条件»]
      { required := [.«无余额», .«无未到期服务权益», .«无因注销而生纠纷»] }] (sources := [4098])

-- 其他 · 第四项只写可能影响注销的情况，按原样正向列入或补足无字两读
def paragraph_4275 : Clause :=
  clause 4275 "7.2(4)" "20969cf33cbcfcbf" [
    express .user .effect .provider [.«满足其他条件»]
      { required := [.«有其他可能影响注销情况»] } (reading := .otherPresent),
    express .user .effect .provider [.«满足其他条件»]
      { excluded := [.«有其他可能影响注销情况»] } (reading := .otherAbsent)] (sources := [4098])

-- 暂停 · 注销中且涉及纠纷争议时，平台有权无须另同意中止或终止注销
def paragraph_4294 : Clause :=
  clause 4294 "7.3" "e8daaa91605d5164" [
    express .provider .power .user [.«无须另同意中止或终止注销»] { required := [.«注销中», .«涉及纠纷争议»] }]

-- 后果 · 注销完成时，用户对应的效果为无法继续使用扫描王及夸克服务且丧失账号权益
def paragraph_4381 : Clause :=
  clause 4381 "7.4" "dbb28fe3a5ad96a6" [
    express .user .effect .provider [.«无法继续使用扫描王及夸克服务且丧失账号权益»] { required := [.«注销完成»] },
    express .provider .effect .user [.«删除或匿名且无法恢复»] { required := [.«注销完成», .«法定期限届满»] }]

-- 隐私 · 另见扫描王隐私政策
def paragraph_4476 : Clause :=
  clause 4476 "@4476" "9c38d1dc028e9335" [] (needs := ["扫描王隐私政策"]) (reason := "另见扫描王隐私政策")

-- 保障 · 平台应按现有技术条件保障安全有效准确可靠
def paragraph_4558 : Clause :=
  clause 4558 "9.1" "29db6cf97c90daf8" [
    express .provider .duty .user [.«按现有技术条件保障安全有效准确可靠»]]

-- 风险 · 法律技术外力等风险致中断丢失或损失时，平台声明免于承担法律允许范围内风险责任
def paragraph_4598 : Clause :=
  clause 4598 "9.1@4598" "cce8cc5dd788c346" [
    express .provider .disclaimer .user [.«法律允许范围内风险责任»] { required := [.«法律技术外力等风险致中断丢失或损失»] }]

-- 更新 · 平台可能不时提供更新
def paragraph_4716 : Clause :=
  clause 4716 "9.3" "da546a26cc82ecd3" [
    express .provider .possibility .user [.«不时提供更新»],
    express .user .permission .provider [.«自主选择是否更新»],
    express .provider .disclaimer .user [.«最新服务保证»] { required := [.«选择不更新»] },
    express .user .liability .provider [.«因未更新带来的损失»]]

-- 停服 · 法律允许时，平台有权免另通知自行随时暂停终止修改全部或部分服务
def paragraph_4794 : Clause :=
  clause 4794 "9.4" "196f7dc6f455f2a3" [
    express .provider .power .user [.«免另通知自行随时暂停终止修改全部或部分服务»] { required := [.«法律允许»] }]

-- 删除 · 停止使用或服务终止或服务取消时，平台有权永久删除服务器数据
def paragraph_4859 : Clause :=
  clause 4859 "9.5" "0c481d4f6f4a1bb0" [
    express .provider .power .user [.«永久删除服务器数据»] { alternatives := [.«停止使用», .«服务终止», .«服务取消»] },
    express .provider .noDuty .user [.«返还任何数据»] { alternatives := [.«服务停止», .«服务终止», .«服务取消»] }]

-- 三方 · 平台可能包含第三方链接接口或工具包
def paragraph_4941 : Clause :=
  clause 4941 "9.6" "9724b30ce9e22198" [
    express .provider .possibility .user [.«包含第三方链接接口或工具包»],
    express .provider .disclaimer .user [.«保证推荐支持或授权»],
    express .user .duty .provider [.«自行甄别自担风险并了解接受规则»]
      { required := [.«使用第三方服务»] }]
    (needs := ["第三方条款"])

-- 产权 · 排除依法归相关权利人时，平台对应的效果为依法或获许可享有夸克知识产权
def paragraph_5115 : Clause :=
  clause 5115 "10.1" "adfbccaaa5d6bcd7" [
    express .provider .effect .user [.«依法或获许可享有夸克知识产权»] { excluded := [.«依法归相关权利人»] }]

-- 侵权 · 排除夸克或相关权利人书面许可时，用户不得侵犯上述知识产权
def paragraph_5193 : Clause :=
  clause 5193 "10.2" "a9518322ab6ba1ba" [
    express .user .ban .provider [.«侵犯上述知识产权»]
      { excluded := [.«夸克或相关权利人书面许可»] } (ways := [.direct, .allow])] (sources := [5115])

-- 下载 · 用户对应的效果为下载使用不表示获平台知识产权许可
def paragraph_5242 : Clause :=
  clause 5242 "10.3" "32423b4326cf27f8" [
    express .user .effect .provider [.«下载使用不表示获平台知识产权许可»],
    express .user .ban .provider [.«实施侵权»] { excluded := [.«书面许可»] }]

-- 监护 · 未成年人应与监护人细读协议并在指导下使用或提供信息
def paragraph_5320 : Clause :=
  clause 5320 "11.1" "f04fb8a68b18400a" [
    express .minor .duty .provider [.«与监护人细读协议并在指导下使用或提供信息»],
    express .provider .power .user [.«认为未成年人获监护许可注册»] { required := [.«未成年人注册»] }]

-- 制止 · 可能违法违约时，平台有权依合理判断制止处罚
def paragraph_5437 : Clause :=
  clause 5437 "12.1" "61b52e01da094440" [
    express .provider .power .user [.«依合理判断制止处罚»] { required := [.«可能违法违约»] },
    express .provider .duty .authority [.«依法保存信息报告»] { required := [.«存在违法行为»] }]

-- 他人 · 违反本协议或相关服务条款且侵害第三方权益，致第三方损失或导致投诉索赔维权时，用户承担的责任为相应责任
def paragraph_5512 : Clause :=
  clause 5512 "12.2" "e0a97ce3ee6a9357" [
    express .user .liability .provider [.«相应责任»]
      { required := [.«违反本协议或相关服务条款», .«侵害第三方权益»],
        alternatives := [.«致第三方损失», .«导致投诉索赔维权»] }]

-- 赔偿 · 不当行为致平台被投诉索赔或行政处罚时，用户应赔全部损失
def paragraph_5605 : Clause :=
  clause 5605 "12.3" "38c5b683de8b3b30" [
    express .user .duty .provider [.«赔全部损失»] { required := [.«不当行为致平台被投诉索赔或行政处罚»] }]

-- 维权 · 认为权益被侵犯时，用户应提供书面通知
def paragraph_5672 : Clause :=
  clause 5672 "13.1" "da4e9f2898aeba8b" [
    express .user .duty .provider [.«提供书面通知»] { required := [.«认为权益被侵犯»] }]

-- 内容 · 书面通知要件
def paragraph_5720 : Clause :=
  clause 5720 "13.2" "ab90a53684c6b1cf" [] (sources := [5672]) (reason := "书面通知要件")

-- 身份 · 书面投诉时，用户应提交权利人姓名联系方式地址
def paragraph_5733 : Clause :=
  clause 5733 "13.2(1)" "a7a95bb1ee61e9af" [
    express .user .duty .provider [.«提交权利人姓名联系方式地址»] { required := [.«书面投诉»] }] (sources := [5720])

-- 权属 · 书面投诉时，用户应提交权属证明
def paragraph_5755 : Clause :=
  clause 5755 "13.2(2)" "87e80bec58e5334e" [
    express .user .duty .provider [.«提交权属证明»] { required := [.«书面投诉»] }] (sources := [5720])

-- 案情 · 书面投诉时，用户应说明涉嫌侵权具体情况
def paragraph_5773 : Clause :=
  clause 5773 "13.2(3)" "b52c2e4a6d7e28e8" [
    express .user .duty .provider [.«说明涉嫌侵权具体情况»] { required := [.«书面投诉»] }] (sources := [5720])

-- 位置 · 书面投诉时，用户应提供网络具体位置
def paragraph_5786 : Clause :=
  clause 5786 "13.2(4)" "e12c896bc0afb6fa" [
    express .user .duty .provider [.«提供网络具体位置»] { required := [.«书面投诉»] }] (sources := [5720])

-- 盖章 · 书面投诉且依法成立组织时，组织应签署加盖公章
def paragraph_5807 : Clause :=
  clause 5807 "13.2(5)" "0a1b8d15e5611eb5" [
    express .organization .duty .provider [.«签署加盖公章»]
      { required := [.«书面投诉», .«依法成立组织»] }] (sources := [5720])

-- 邮寄 · 书面投诉时，用户应按地址书面寄送上述材料
def paragraph_5839 : Clause :=
  clause 5839 "13.3" "0abc2e4ec6aa16bd" [
    express .user .duty .provider [.«按地址书面寄送上述材料»] { required := [.«书面投诉»] }] (sources := [5720])

-- 地址 · 北京朝阳区来广营东路园区指定法务收件处
def paragraph_5860 : Clause :=
  clause 5860 "13.3@5860" "3e536df27fb90a2e" [] (sources := [5839]) (reason := "北京朝阳区来广营东路园区指定法务收件处")

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_5906 : Clause :=
  clause 5906 "14.1" "47985d680082d14e" [
    express .parties .effect .provider [.«适用中华人民共和国法律»]]

-- 争议 · 与扫描王争议时，双方应友好协商
def paragraph_5943 : Clause :=
  clause 5943 "14.2" "8e45bd42915b255d" [
    express .parties .duty .provider [.«友好协商»] { required := [.«与扫描王争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«与扫描王争议», .«协商不成»] }]

-- 分割 · 部分条款无效或不可执行时，双方对应的效果为其余条款有效有约束力
def paragraph_5998 : Clause :=
  clause 5998 "14.3" "6924e6ea0d1894af" [
    express .parties .effect .provider [.«其余条款有效有约束力»] { required := [.«部分条款无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-quarkscan-services-cn-c304ca87250ef7b0"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_65, paragraph_77, paragraph_204, paragraph_369,
    paragraph_445, paragraph_505, paragraph_592, paragraph_652,
    paragraph_787, paragraph_843, paragraph_906, paragraph_961,
    paragraph_1001, paragraph_1081, paragraph_1171, paragraph_1290,
    paragraph_1433, paragraph_1520, paragraph_1617, paragraph_1670,
    paragraph_1696, paragraph_1730, paragraph_1746, paragraph_1804,
    paragraph_1839, paragraph_1864, paragraph_1889, paragraph_1912,
    paragraph_1944, paragraph_1977, paragraph_1998, paragraph_2138,
    paragraph_2167, paragraph_2233, paragraph_2308, paragraph_2411,
    paragraph_2474, paragraph_2540, paragraph_2610, paragraph_2655,
    paragraph_2728, paragraph_2749, paragraph_2865, paragraph_3162,
    paragraph_3234, paragraph_3349, paragraph_3438, paragraph_3590,
    paragraph_3651, paragraph_3692, paragraph_3739, paragraph_3865,
    paragraph_3936, paragraph_4022, paragraph_4052, paragraph_4075,
    paragraph_4098, paragraph_4148, paragraph_4201, paragraph_4217,
    paragraph_4275, paragraph_4294, paragraph_4381, paragraph_4476,
    paragraph_4558, paragraph_4598, paragraph_4716, paragraph_4794,
    paragraph_4859, paragraph_4941, paragraph_5115, paragraph_5193,
    paragraph_5242, paragraph_5320, paragraph_5437, paragraph_5512,
    paragraph_5605, paragraph_5672, paragraph_5720, paragraph_5733,
    paragraph_5755, paragraph_5773, paragraph_5786, paragraph_5807,
    paragraph_5839, paragraph_5860, paragraph_5906, paragraph_5943,
    paragraph_5998]

end Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87
