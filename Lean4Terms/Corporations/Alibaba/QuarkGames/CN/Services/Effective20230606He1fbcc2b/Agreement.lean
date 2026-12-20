import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b

open Lean4Terms.Agreements

-- 引言 · 邀请与小游戏平台提供方签约使用
def paragraph_64 : Clause :=
  clause 64 "@64" "aed3f7ddbbee3f1c" [] (reason := "邀请与小游戏平台提供方签约使用")

-- 索引 · 双方对应的效果为索引不影响含义解释
def paragraph_125 : Clause :=
  clause 125 "@125" "b4a558db03a8f9ff" [
    express .parties .effect .provider [.«索引不影响含义解释»],
    express .user .advice .provider [.«细读条款»]]

-- 提示 · 用户应签约前细读理解特别是免责限责法律和争议条款
def paragraph_206 : Clause :=
  clause 206 "@206" "4b8a395d68d7e2eb" [
    express .user .duty .provider [.«签约前细读理解特别是免责限责法律和争议条款»],
    express .provider .duty .user [.«加粗下划线提示»],
    express .minor .duty .provider [.«由监护人陪读并注意未成年条款»] { required := [.«未满十八岁»] },
    express .guardian .duty .provider [.«加强监督保护»],
    express .guardian .liability .provider [.«未尽监护致未成年人或夸克受损»]]

-- 接受 · 排除已读且接受全部时，用户不得使用小游戏
def paragraph_404 : Clause :=
  clause 404 "@404" "d760c176e607ac6e" [
    express .user .ban .provider [.«使用小游戏»] { excluded := [.«已读且接受全部»] },
    express .user .permission .provider [.«联系客服»] { required := [.«有协议疑问»] },
    express .provider .duty .user [.«提供必要帮助»] { required := [.«有协议疑问», .«联系平台»] },
    express .user .effect .provider [.«视为已读并同意签署»]
      { alternatives := [.«点击提交或下一步», .«注册», .«完成小游戏实名认证», .«使用小游戏»] },
    express .provider .possibility .user [.«不定时更新»],
    express .user .ban .provider [.«后续操作»] { alternatives := [.«不同意协议含更新», .«无法准确理解协议解释»] },
    express .user .effect .provider [.«视为接受约束»] { required := [.«使用或操作»] }]

-- 平台 · 夸克应用和旗下垂直业务网站客户端等
def paragraph_621 : Clause :=
  clause 621 "1.1" "6a6b83671e00be2d" [] (reason := "夸克应用和旗下垂直业务网站客户端等")

-- 小游戏 · 夸克平台中的小游戏专区
def paragraph_680 : Clause :=
  clause 680 "1.2" "553ef4d88f33e812" [] (reason := "夸克平台中的小游戏专区")

-- 服务 · 网站客户端应用及未来形态的小游戏相关平台服务
def paragraph_721 : Clause :=
  clause 721 "1.3" "15a70cd20443d11f" [] (reason := "网站客户端应用及未来形态的小游戏相关平台服务")

-- 游戏 · 含H5等各种形式
def paragraph_815 : Clause :=
  clause 815 "1.4" "b86c34686ba127ee" [] (reason := "含H5等各种形式")

-- 运营 · 经营者单称合称含动悦及关联公司等
def paragraph_866 : Clause :=
  clause 866 "1.5" "f0c762c14d726337" [] (reason := "经营者单称合称含动悦及关联公司等")

-- 用户 · 获授权使用的自然人
def paragraph_946 : Clause :=
  clause 946 "1.6" "122bdbdbe0e6c8d5" [
    express .user .effect .provider [.«视为同一用户»] { alternatives := [.«使用同一身份认证», .«排查认定多账号设备同一实控»] }]

-- 关联 · 最新上市年报披露的关联公司
def paragraph_1036 : Clause :=
  clause 1036 "1.7" "e05884977fbf1c20" [] (reason := "最新上市年报披露的关联公司")

-- 支付 · 支付宝中国网络技术有限公司
def paragraph_1111 : Clause :=
  clause 1111 "1.8" "dad62ce5dcf7c707" [] (reason := "支付宝中国网络技术有限公司")

-- 规则 · 提供方发布修订的守则条例公告提示通知等
def paragraph_1149 : Clause :=
  clause 1149 "1.9" "43139e34c2335cb5" [] (reason := "提供方发布修订的守则条例公告提示通知等")

-- 数据 · 服务器记录的虚拟物品角色购买记录等
def paragraph_1212 : Clause :=
  clause 1212 "1.10" "fc5f4de79235238f" [] (reason := "服务器记录的虚拟物品角色购买记录等")

-- 效力 · 双方对应的效果为双方共同缔结并受约束
def paragraph_1296 : Clause :=
  clause 1296 "2.1.1" "2015a7fc538ab835" [
    express .parties .effect .provider [.«双方共同缔结并受约束»]]

-- 主体 · 平台可能随业务调整变更或新增经营者
def paragraph_1357 : Clause :=
  clause 1357 "2.1.2" "cc140fa7b61820c1" [
    express .provider .possibility .user [.«随业务调整变更或新增经营者»],
    express .parties .effect .provider [.«新经营者共同履约且用户权益不受影响»] { required := [.«经营者变更»] },
    express .user .effect .provider [.«视为同意新增者共同履约»] { required := [.«使用新增服务»] },
    express .user .permission .provider [.«据服务及具体行为确定履约及争议相对方»] { required := [.«发生争议»] }]

-- 补充 · 双方对应的效果为用户协议隐私政策及游戏规则等并入同效
def paragraph_1629 : Clause :=
  clause 1629 "@1629" "edc384a7062364b5" [
    express .parties .effect .provider [.«用户协议隐私政策及游戏规则等并入同效»],
    express .user .effect .provider [.«视为同意补充协议»]
      { required := [.«使用平台或相关服务»] }]
    (needs := ["夸克用户协议", "夸克隐私权政策", "游戏规则"])

-- 变更 · 法律变化或维护网络环境或保护消费者权益或优化经营或服务时，平台有权修改主补充协议
def paragraph_1826 : Clause :=
  clause 1826 "@1826" "6dc3894094b8cf06" [
    express .provider .power .user [.«修改主补充协议»]
      { alternatives := [.«法律变化», .«维护网络环境», .«保护消费者权益», .«优化经营或服务»] },
    express .provider .duty .user [.«页面信息推送联系方式等通知»] { required := [.«变更主补充协议»] }]

-- 异议 · 不同意变更时，用户可生效前反馈
def paragraph_1951 : Clause :=
  clause 1951 "@1951" "1b047b512be23637" [
    express .user .permission .provider [.«生效前反馈»] { required := [.«不同意变更»] },
    express .provider .power .user [.«酌情调整»] { required := [.«采纳反馈»] },
    express .user .duty .provider [.«自生效日起停用»] { required := [.«生效时仍反对»] },
    express .user .effect .provider [.«变更不对其生效»] { required := [.«生效时仍反对», .«自生效日起停用»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«生效后继续使用»] }]

-- 登录 · 进入游戏时，用户应注册或登录夸克并按要求实名
def paragraph_2125 : Clause :=
  clause 2125 "3.1.1" "063ea3076b6f5955" [
    express .user .duty .provider [.«注册或登录夸克并按要求实名»] { required := [.«进入游戏»] },
    express .user .duty .provider [.«账号申请使用遵守夸克用户协议及相关规范»]] (needs := ["夸克用户协议", "账号规范"])

-- 安全 · 平台有权审查身份真实有效
def paragraph_2249 : Clause :=
  clause 2249 "3.1.2" "5f6e9cb118c7ccc2" [
    express .provider .power .user [.«审查身份真实有效»],
    express .provider .duty .user [.«采取技术和合理措施保护账号»],
    express .user .duty .provider [.«妥善保管正确安全使用», .«加强信息保护谨慎识别»],
    express .provider .possibility .user [.«用户网络环境及恶意程序等影响安全»],
    express .provider .effort .user [.«保障软件技术信息安全有效准确可靠»],
    express .provider .disclaimer .user [.«安全有效准确可靠保证»] { excluded := [.«法律法规明定»] }]

-- 盗用 · 发现未经授权使用时，用户应立即有效通知并告知所需措施
def paragraph_2608 : Clause :=
  clause 2608 "3.1.3" "d12d8520e981af28" [
    express .user .duty .provider [.«立即有效通知并告知所需措施»] { required := [.«发现未经授权使用»] },
    express .user .duty .provider [.«提供与注册一致的有效身份信息»] { required := [.«通知盗用»] },
    express .provider .duty .user [.«依请求及情况采取相应措施»] { required := [.«有效请求», .«身份核验完成»] },
    express .user .liability .provider [.«按请求措施造成的自己或他人损失»],
    express .provider .power .user [.«拒绝请求»] { alternatives := [.«未提供有效身份信息», .«身份不符»] },
    express .user .liability .provider [.«因未供或不符而拒绝所致损失»]]

-- 商用 · 用户不得向他人提供账号商用含代练直播录制
def paragraph_2859 : Clause :=
  clause 2859 "3.1.4" "3d7912d67184322f" [
    express .user .ban .provider [.«向他人提供账号商用含代练直播录制»],
    express .user .liability .provider [.«商用后果及处置后果»] { required := [.«供他人商用»] },
    express .provider .power .user [.«警告», .«限制或禁止功能», .«删除账号及数据直至注销»] { required := [.«供他人商用»] }]

-- 注销 · 注销夸克账号前时，用户应确保收益妥处或权益已结清
def paragraph_3065 : Clause :=
  clause 3065 "3.1.5" "39dd225400cb798c" [
    express .user .duty .provider [.«确保收益妥处或权益已结清»] { required := [.«注销夸克账号前»] },
    express .user .effect .provider [.«清除游戏数据及相关收益»] { required := [.«已注销夸克账号»] },
    express .provider .power .user [.«清除包括成长虚拟物品预期等全部游戏收益»] { required := [.«已注销夸克账号», .«仍有游戏收益»] },
    express .user .liability .provider [.«注销清除游戏收益后果»] { required := [.«已注销夸克账号», .«仍有游戏收益»] }]

-- 实名 · 原文条号为3.16
def paragraph_3346 : Clause :=
  clause 3346 "3.16" "d5da494e28ade915" [
    express .user .duty .provider [.«提供本人真实合法准确有效身份资料等»] { required := [.«实名注册»] },
    express .user .ban .provider [.«用他人身份实名注册»],
    express .provider .power .user [.«按协议处理», .«公布处理结果»] { required := [.«实名违规»] },
    express .provider .claim .user [.«赔偿全部所致损失»] { required := [.«实名违规», .«平台受损»] },
    express .user .liability .provider [.«实名违规后果»] { required := [.«实名违规»] }]

-- 充值 · 用户可经第三方支付获对应虚拟币、在对应服务兑换指定产品服务
def paragraph_3488 : Clause :=
  clause 3488 "3.2.1" "8465b645848e0d34" [
    express .user .permission .provider [.«经第三方支付获对应虚拟币», .«在对应服务兑换指定产品服务»],
    express .user .ban .provider [.«在平台外使用虚拟币», .«将虚拟币兑成人民币»],
    express .user .advice .provider [.«按需购买»],
    express .user .effect .provider [.«视为购买游戏服务»] { required := [.«法币购买或兑换币道具物品或增值服务»] },
    express .user .effect .provider [.«不可退还或兑法币»]
      { required := [.«法币购买或兑换币道具物品或增值服务»],
        excluded := [.«另有法律强制规定»] }]

-- 提现 · 参加营销活动或参与小游戏时，用户可能获得可提现奖励
def paragraph_3763 : Clause :=
  clause 3763 "3.2.2" "ea123971c30b7dff" [
    express .user .possibility .provider [.«获得可提现奖励»] { alternatives := [.«参加营销活动», .«参与小游戏»] },
    express .user .duty .provider [.«承诺遵守活动和提现规则»]
      { required := [.«提现奖励»] }]
    (needs := ["活动规则", "提现规则"])

-- 费用 · 平台可能依规划变更收费标准方式
def paragraph_3844 : Clause :=
  clause 3844 "3.2.3" "38a51cb141736ee7" [
    express .provider .possibility .user [.«依规划变更收费标准方式»],
    express .provider .duty .user [.«页面展示收费变化»] { required := [.«收费变化»] },
    express .user .duty .provider [.«事先了解收费标准方式»] { required := [.«拟获取使用服务»] },
    express .user .duty .provider [.«自备设备承担接入等费用»] { required := [.«使用服务»] }]

-- 有效 · 分开检验归责于夸克和游戏技术是否需二者兼具
def paragraph_4062 : Clause :=
  clause 4062 "3.2.4" "c3e506d8fe888b26" [
    express .user .duty .provider [.«购买使用道具等依协议及游戏规则»],
    express .provider .possibility .user [.«道具等有有效期»],
    express .user .effect .provider [.«期满自动失效»]
      { required := [.«道具等有效期满»],
        excluded := [.«不可抗力», .«可归责夸克»] },
    express .provider .ban .user [.«强迫充值消费»],
    express .provider .duty .user [.«依法设未成年人充值消费限额»],
    express .provider .power .user [.«拒绝退款»]
      { excluded := [.«不可抗力», .«可归责夸克», .«游戏技术原因»] } (reading := .eitherAttribution),
    express .provider .power .user [.«拒绝退款»]
      { excluded := [.«不可抗力», .«同时归责夸克与游戏技术»] } (reading := .jointAttribution)]
    (needs := ["游戏规则"])

-- 收费 · 平台有权确定收费项目标准
def paragraph_4303 : Clause :=
  clause 4303 "3.2.5" "c36324f8ff217490" [
    express .provider .power .user [.«确定收费项目标准»],
    express .user .permission .provider [.«自选是否支付»],
    express .user .effect .provider [.«无法取得相应服务»] { required := [.«未按标准付费»] }]

-- 调整 · 用户不得因收费项目标准调整要求赔偿或补偿
def paragraph_4452 : Clause :=
  clause 4452 "3.2.5@4452" "011714e0aa3d7ec5" [
    express .user .ban .provider [.«因收费项目标准调整要求赔偿或补偿»]]

-- 冲回 · 充值购买兑换交易取消时，平台有权扣除对应已发虚拟币
def paragraph_4519 : Clause :=
  clause 4519 "3.2.5@4519" "921eb4e919b5de97" [
    express .provider .power .user [.«扣除对应已发虚拟币»] { required := [.«充值购买兑换交易取消»] },
    express .provider .power .user [.«后续增加时优先扣不足部分»]
      { required := [.«充值购买兑换交易取消», .«虚拟币不足», .«后续增加»] }]

-- 切换 · 跨操作系统时，用户可能充值数据无法转移
def paragraph_4643 : Clause :=
  clause 4643 "3.2.6" "e2733ca6abefc1c2" [
    express .user .possibility .provider [.«充值数据无法转移»] { required := [.«跨操作系统»] },
    express .user .liability .provider [.«切换致充值损失数据丢失风险»],
    express .provider .disclaimer .user [.«切换造成的充值数据损失»] { required := [.«跨操作系统»] }]

-- 调整 · 平台有权调整更新优化上线角色装备等内容及数值
def paragraph_4773 : Clause :=
  clause 4773 "3.3" "6b61d572bdd4130e" [
    express .provider .power .user [.«调整更新优化上线角色装备等内容及数值»]]

-- 措施 · 违反任一约定时，平台有权按七点四处理并可公布
def paragraph_4867 : Clause :=
  clause 4867 "3.4" "05b8732bcf612e05" [
    express .provider .power .user [.«按七点四处理并可公布»] { required := [.«违反任一约定»] },
    express .provider .claim .user [.«赔偿全部所致损失»]
      { required := [.«违反任一约定», .«平台受损»] }]
    (needs := ["第7.4条"])

-- 保护 · 平台应以防沉迷实名限时屏蔽不适宜游戏等保护未成年人
def paragraph_4964 : Clause :=
  clause 4964 "4.1.1" "374e99712d41152e" [
    express .provider .duty .user [.«以防沉迷实名限时屏蔽不适宜游戏等保护未成年人»],
    express .minor .duty .provider [.«在监护指导下读并遵守指引»],
    express .user .ban .provider [.«发布或产生损害未成年人身心内容»]]

-- 实名 · 实名认证时，用户应提供本人真实合法准确有效身份资料等
def paragraph_5204 : Clause :=
  clause 5204 "4.2.1" "76cb1a93fd714567" [
    express .user .duty .provider [.«提供本人真实合法准确有效身份资料等»] { required := [.«实名认证»] },
    express .user .ban .provider [.«用他人身份实名注册»],
    express .provider .power .user [.«按七点四处理并可公布»] { required := [.«实名违规»] },
    express .user .liability .provider [.«实名违规后果»] { required := [.«实名违规»] },
    express .provider .claim .user [.«赔偿全部所致损失»]
      { required := [.«实名违规», .«平台受损»] }]
    (needs := ["第7.4条"])

-- 核验 · 夸克账号登录游戏时，平台应对账号实名核验
def paragraph_5371 : Clause :=
  clause 5371 "4.2.2" "67da32f5c018171d" [
    express .provider .duty .user [.«对账号实名核验»] { required := [.«夸克账号登录游戏»] },
    express .user .duty .provider [.«按要求实名认证»],
    express .provider .permission .user [.«向合法留存信息机关机构组织提交实名信息核验»]]

-- 复用 · 某游戏已符合实名且同一账号注册登录其他小游戏时，用户无须再提供身份资料
def paragraph_5505 : Clause :=
  clause 5505 "4.2.3" "bc06d1fc9bf25df6" [
    express .user .noDuty .provider [.«再提供身份资料»] { required := [.«某游戏已符合实名», .«同一账号注册登录其他小游戏»] }]

-- 拒绝 · 拒供实名时，用户可能无法登录或享受相应服务
def paragraph_5583 : Clause :=
  clause 5583 "4.2.4" "7e028972e19d075a" [
    express .user .possibility .provider [.«无法登录或享受相应服务»] { required := [.«拒供实名»] }]

-- 年龄 · 平台对应的效果为按国家要求将实名注册信息用于防沉迷
def paragraph_5643 : Clause :=
  clause 5643 "4.3.1" "538d6c1d9e11c643" [
    express .provider .effect .user [.«按国家要求将实名注册信息用于防沉迷»],
    express .provider .power .user [.«依实名判断年龄规范及核验结果并决定限制»]]

-- 纳入 · 任一纳入情形时，平台有权纳入防沉迷并采取措施
def paragraph_5812 : Clause :=
  clause 5812 "4.3.2" "db0dab3254a2bb73" [
    express .provider .power .user [.«纳入防沉迷并采取措施»] { required := [.«任一纳入情形»] }]

-- 年龄 · 系统判断未成年时，平台有权纳入防沉迷并采取措施
def paragraph_5866 : Clause :=
  clause 5866 "4.3.2(1)" "321d86d20af644d5" [
    express .provider .power .user [.«纳入防沉迷并采取措施»] { required := [.«系统判断未成年»] }] (sources := [5812])

-- 信息 · 实名信息不规范时，平台有权纳入防沉迷并采取措施
def paragraph_5884 : Clause :=
  clause 5884 "4.3.2(2)" "25323f4e10d0fc3f" [
    express .provider .power .user [.«纳入防沉迷并采取措施»] { required := [.«实名信息不规范»] }] (sources := [5812])

-- 失败 · 未通过实名验证时，平台有权纳入防沉迷并采取措施
def paragraph_5904 : Clause :=
  clause 5904 "4.3.2(3)" "8a7fa653c07ce021" [
    express .provider .power .user [.«纳入防沉迷并采取措施»] { required := [.«未通过实名验证»] }] (sources := [5812])

-- 其他 · 法规政策要求纳入或有合理纳入理由时，平台有权纳入防沉迷并采取措施
def paragraph_5919 : Clause :=
  clause 5919 "4.3.2(4)" "3ede59cba0860cb4" [
    express .provider .power .user [.«纳入防沉迷并采取措施»]
      { alternatives := [.«法规政策要求纳入», .«有合理纳入理由»] }] (sources := [5812])

-- 识别 · 平台可能为保护未成年人识别记录行为并判断是否符合未成年特征
def paragraph_5959 : Clause :=
  clause 5959 "4.3.2@5959" "3add969b69e9c067" [
    express .provider .possibility .user [.«为保护未成年人识别记录行为并判断是否符合未成年特征»]]

-- 措施 · 已纳入防沉迷时，平台有权按法规协议规则或监护合理要求采取一项以上措施
def paragraph_6045 : Clause :=
  clause 6045 "4.3.3" "ce96105323aafcb3" [
    express .provider .power .user [.«按法规协议规则或监护合理要求采取一项以上措施»]
      { required := [.«已纳入防沉迷»] }]
    (needs := ["游戏规则"])

-- 告知 · 已纳入防沉迷且有措施依据时，平台有权向监护人提供登录充值流水等
def paragraph_6129 : Clause :=
  clause 6129 "4.3.3(1)" "22b297ec8a6c9083" [
    express .provider .power .user [.«向监护人提供登录充值流水等»]
      { required := [.«已纳入防沉迷», .«有措施依据»] }] (sources := [6045])

-- 消费 · 已纳入防沉迷且有措施依据时，平台有权限制消费额度
def paragraph_6202 : Clause :=
  clause 6202 "4.3.3(2)" "28d8ba893ba2d5b8" [
    express .provider .power .user [.«限制消费额度»]
      { required := [.«已纳入防沉迷», .«有措施依据»] }] (sources := [6045])

-- 时间 · 已纳入防沉迷且有措施依据时，平台有权屏蔽游戏或功能、限制时间时长
def paragraph_6219 : Clause :=
  clause 6219 "4.3.3(3)" "08a999e77e703edd" [
    express .provider .power .user [.«屏蔽游戏或功能», .«限制时间时长»]
      { required := [.«已纳入防沉迷», .«有措施依据»] }] (sources := [6045])

-- 注销 · 已纳入防沉迷且有措施依据时，平台有权注销或删除游戏账号及数据
def paragraph_6258 : Clause :=
  clause 6258 "4.3.3(4)" "3b93d9efe959b0de" [
    express .provider .power .user [.«注销或删除游戏账号及数据»]
      { required := [.«已纳入防沉迷», .«有措施依据»] }] (sources := [6045])

-- 其他 · 已纳入防沉迷且有措施依据，监护人要求或平台认为可行时，平台有权其他合理措施限制或禁止使用
def paragraph_6283 : Clause :=
  clause 6283 "4.3.3(5)" "c0253ec3a577be2d" [
    express .provider .power .user [.«其他合理措施限制或禁止使用»]
      { required := [.«已纳入防沉迷», .«有措施依据»],
        alternatives := [.«监护人要求», .«平台认为可行»] }] (sources := [6045])

-- 政策 · 已纳入防沉迷且法规政策要求时，平台有权采取法规政策要求措施
def paragraph_6330 : Clause :=
  clause 6330 "4.3.3(6)" "b7df433517be1240" [
    express .provider .power .user [.«采取法规政策要求措施»]
      { required := [.«已纳入防沉迷», .«法规政策要求»] }] (sources := [6045])

-- 授权 · 履行协议目的时，平台可收集使用实名及游戏数据等
def paragraph_6366 : Clause :=
  clause 6366 "5.1" "fbe9449d106430d0" [
    express .provider .permission .user [.«收集使用实名及游戏数据等»] { required := [.«履行协议目的»] },
    express .user .effect .provider [.«撤回不影响此前授权处理»]
      { required := [.«撤回授权»],
        excluded := [.«法律另定»] }]
    (needs := ["夸克隐私权政策", "未成年人保护政策"])

-- 展示 · 为提供服务改善体验时，平台可收用夸克及关联账号标识昵称头像授权信息和操作游戏信息、向本人或其他用户展示
def paragraph_6635 : Clause :=
  clause 6635 "5.2" "6c6c0b3a6e737b65" [
    express .provider .permission .user [.«收用夸克及关联账号标识昵称头像授权信息和操作游戏信息», .«向本人或其他用户展示»]
      { required := [.«为提供服务改善体验»] }]

-- 调查 · 有权机关要求时，平台可依法协查提供充值消费交易等数据
def paragraph_6823 : Clause :=
  clause 6823 "5.3" "bd3786f7fb40290c" [
    express .provider .permission .user [.«依法协查提供充值消费交易等数据»] { required := [.«有权机关要求»] }]

-- 第三方 · 平台可能调用第三方系统或支持
def paragraph_6905 : Clause :=
  clause 6905 "@6905" "86f34d08f4c2c038" [
    express .provider .possibility .user [.«调用第三方系统或支持»],
    express .external .effect .provider [.«提供使用访问结果»] { required := [.«第三方支持»] },
    express .provider .disclaimer .user [.«第三方内容服务保证及争议损失责任»] { required := [.«第三方所致»] },
    express .user .duty .provider [.«自判第三方软件»],
    express .user .liability .provider [.«使用第三方资源全部风险»]]

-- 并行 · 使用第三方产品服务时，用户应同守本协议及第三方用户协议
def paragraph_7112 : Clause :=
  clause 7112 "@7112" "6cf52c3614c9e8e4" [
    express .user .duty .provider [.«同守本协议及第三方用户协议»] { required := [.«使用第三方产品服务»] },
    express .provider .liability .user [.«在法律约定范围内承担相应责任»] { required := [.«第三方服务争议»] },
    express .external .liability .user [.«在法律约定范围内承担相应责任»]
      { required := [.«第三方服务争议»] }]
    (needs := ["第三方用户协议"])

-- 中断 · 平台应依法履行基础保障
def paragraph_7188 : Clause :=
  clause 7188 "6.2" "2d6e4bed5f5b9b4a" [
    express .provider .duty .user [.«依法履行基础保障»],
    express .provider .disclaimer .user [.«中断数据丢失等履约障碍违约责任»] { required := [.«所列原因致服务不满足要求»] }]

-- 不可抗 · 不可抗力致履约障碍时，平台声明免于承担中断数据丢失等履约障碍违约责任
def paragraph_7305 : Clause :=
  clause 7305 "6.2(1)" "74bd4a708f33d123" [
    express .provider .disclaimer .user [.«中断数据丢失等履约障碍违约责任»]
      { required := [.«不可抗力致履约障碍»] }] (sources := [7188])

-- 外因 · 公共服务因素所致或病毒攻击等第三方因素所致时，平台声明免于承担中断数据丢失等履约障碍违约责任
def paragraph_7343 : Clause :=
  clause 7343 "6.2(2)" "619d88288a7a180f" [
    express .provider .disclaimer .user [.«中断数据丢失等履约障碍违约责任»]
      { alternatives := [.«公共服务因素所致», .«病毒攻击等第三方因素所致»] }] (sources := [7188])

-- 管理 · 已尽善意管理，常规紧急维护所致或设备系统故障所致或网络信息数据安全所致时，平台声明免于承担中断数据丢失等履约障碍违约责任
def paragraph_7395 : Clause :=
  clause 7395 "6.2(3)" "89881b05b43ee537" [
    express .provider .disclaimer .user [.«中断数据丢失等履约障碍违约责任»]
      { required := [.«已尽善意管理»],
        alternatives := [.«常规紧急维护所致», .«设备系统故障所致», .«网络信息数据安全所致»] }] (sources := [7188])

-- 自担 · 所列用户相关情形时，用户承担的责任为人身附带间接商业等损失
def paragraph_7449 : Clause :=
  clause 7449 "6.3" "cf5343872a255b4c" [
    express .user .liability .provider [.«人身附带间接商业等损失»] { required := [.«所列用户相关情形»] }]

-- 第三方 · 第三方未获准使用或第三方擅改数据时，用户承担的责任为人身附带间接商业等损失
def paragraph_7541 : Clause :=
  clause 7541 "6.3(1)" "081cf73000b3dca7" [
    express .user .liability .provider [.«人身附带间接商业等损失»]
      { alternatives := [.«第三方未获准使用», .«第三方擅改数据»] }] (sources := [7449])

-- 费用 · 使用夸克行为产生费用损失时，用户承担的责任为人身附带间接商业等损失
def paragraph_7565 : Clause :=
  clause 7565 "6.3(2)" "754ddf176b4cfef9" [
    express .user .liability .provider [.«人身附带间接商业等损失»]
      { required := [.«使用夸克行为产生费用损失»] }] (sources := [7449])

-- 位置 · 位置设备关闭等致无法服务时，用户承担的责任为人身附带间接商业等损失
def paragraph_7587 : Clause :=
  clause 7587 "6.3(3)" "e04b6348feca537d" [
    express .user .liability .provider [.«人身附带间接商业等损失»]
      { required := [.«位置设备关闭等致无法服务»] }] (sources := [7449])

-- 其他 · 其他相关损失，排除平台原因时，用户承担的责任为人身附带间接商业等损失
def paragraph_7621 : Clause :=
  clause 7621 "6.3(4)" "8253873bf3e8495f" [
    express .user .liability .provider [.«人身附带间接商业等损失»]
      { required := [.«其他相关损失»],
        excluded := [.«平台原因»] }] (sources := [7449])

-- 内容 · 平台声明免于承担内容准确真实可用安全完整正当责任
def paragraph_7647 : Clause :=
  clause 7647 "6.4" "2ca0a8b1cb622a07" [
    express .provider .disclaimer .user [.«内容准确真实可用安全完整正当责任»],
    express .user .possibility .provider [.«接触不正确不适等信息»],
    express .user .ban .provider [.«因接触上述内容追责»]]

-- 域外 · 平台对应的效果为境内设施提供
def paragraph_7786 : Clause :=
  clause 7786 "6.5" "92f74b016f050aae" [
    express .provider .effect .user [.«境内设施提供»],
    express .provider .disclaimer .user [.«境外适当可行保证»],
    express .user .duty .provider [.«确保遵守当地法规»] { required := [.«域外使用»] },
    express .provider .liability .user [.«法律明定责任»] { required := [.«法律明确规定»] }]

-- 行为 · 排除平台有过错时，用户承担的责任为账号下全部行为结果
def paragraph_7942 : Clause :=
  clause 7942 "7.1.1" "127d234e3e60f411" [
    express .user .liability .provider [.«账号下全部行为结果»] { excluded := [.«平台有过错»] },
    express .user .advice .provider [.«立即通知并授权同步经营主体»] { alternatives := [.«发现未经授权登录», .«盗失风险»] },
    express .provider .effect .user [.«应请求行动需合理时间»],
    express .provider .possibility .user [.«未能避免后果形成扩大»],
    express .provider .disclaimer .user [.«应请求未能阻止侵害后果»] { excluded := [.«存在法定过错»] }]

-- 关联 · 违反本或相关协议且损害平台关联方或第三方权益时，平台有权关联信息影响信用评定、限制冻结部分服务含营销福利
def paragraph_8162 : Clause :=
  clause 8162 "7.1.2" "d6d56901aab0c5c8" [
    express .provider .power .user [.«关联信息影响信用评定», .«限制冻结部分服务含营销福利»]
      { required := [.«违反本或相关协议», .«损害平台关联方或第三方权益»] }]

-- 完整 · 排除平台及全部权利人书面许可时，用户或第三人不得逆向工程或反编译、修改破坏服务原状、干预或试图干预接入、改动源页面入口、遮挡插入弹窗妨碍展示
def paragraph_8348 : Clause :=
  clause 8348 "7.2.1" "2e6d8c1c0ca24ffa" [
    express .userOrThird .ban .provider [.«逆向工程或反编译», .«修改破坏服务原状», .«干预或试图干预接入», .«改动源页面入口», .«遮挡插入弹窗妨碍展示»]
      { excluded := [.«平台及全部权利人书面许可»] }]

-- 模仿 · 排除夸克书面许可时，用户或第三人不得所列模拟盗取等行为
def paragraph_8579 : Clause :=
  clause 8579 "7.2.2" "c805ac6e24bfa110" [
    express .userOrThird .ban .provider [.«所列模拟盗取等行为»] { excluded := [.«夸克书面许可»] }]

-- 外观 · 排除夸克书面许可时，用户或第三人不得模仿小游戏外观和功能
def paragraph_8626 : Clause :=
  clause 8626 "7.2.2(1)" "499b28dce6924eac" [
    express .userOrThird .ban .provider [.«模仿小游戏外观和功能»]
      { excluded := [.«夸克书面许可»] }] (sources := [8579])

-- 信息 · 排除夸克书面许可时，用户或第三人不得直接间接盗取内容、删除改变权利管理电子信息
def paragraph_8665 : Clause :=
  clause 8665 "7.2.2(2)" "bfaab3d03cb43483" [
    express .userOrThird .ban .provider [.«直接间接盗取内容», .«删除改变权利管理电子信息»]
      { excluded := [.«夸克书面许可»] }] (sources := [8579])

-- 自动化 · 排除夸克书面许可时，用户或第三人不得用自动化等工具接入、用自动化等工具收集处理内容
def paragraph_8794 : Clause :=
  clause 8794 "7.2.2(3)" "d23a75077358e899" [
    express .userOrThird .ban .provider [.«用自动化等工具接入», .«用自动化等工具收集处理内容»]
      { excluded := [.«夸克书面许可»] }] (sources := [8579])

-- 流量 · 排除夸克书面许可时，用户或第三人不得利用标识代码等引导转移劫持流量阅读量
def paragraph_8871 : Clause :=
  clause 8871 "7.2.2(4)" "1692cf687e328ec5" [
    express .userOrThird .ban .provider [.«利用标识代码等引导转移劫持流量阅读量»]
      { excluded := [.«夸克书面许可»] } (ways := [.direct, .assist])] (sources := [8579])

-- 数据 · 排除夸克书面许可时，用户或第三人不得抓取统计分析用户运营行为、公示提供泄露上述数据
def paragraph_8949 : Clause :=
  clause 8949 "7.2.2(5)" "586baab8216ba1fb" [
    express .userOrThird .ban .provider [.«抓取统计分析用户运营行为», .«公示提供泄露上述数据»]
      { excluded := [.«夸克书面许可»] }] (sources := [8579])

-- 安全 · 排除夸克书面许可时，用户或第三人不得使用未许可数据或进入未许可服务器账号、擅入并增删改存储信息、未经许可试探测试系统弱点、规避或试图规避安全功能、故意传播恶意程序病毒、破坏干扰正常网络服务
def paragraph_9013 : Clause :=
  clause 9013 "7.2.3" "2482fa5fe6461ffb" [
    express .userOrThird .ban .provider [.«使用未许可数据或进入未许可服务器账号», .«擅入并增删改存储信息», .«未经许可试探测试系统弱点», .«规避或试图规避安全功能», .«故意传播恶意程序病毒», .«破坏干扰正常网络服务»]
      { excluded := [.«夸克书面许可»] }]

-- 目的 · 排除夸克书面许可时，用户或第三人不得所列超提供目的使用
def paragraph_9254 : Clause :=
  clause 9254 "7.2.4" "0ce54443d2b26519" [
    express .userOrThird .ban .provider [.«所列超提供目的使用»] { excluded := [.«夸克书面许可»] }]

-- 营利 · 排除夸克书面许可时，用户或第三人不得售租借散布转移转授权软件服务及链接、从软件服务或其条款获利含间接非金钱收益
def paragraph_9307 : Clause :=
  clause 9307 "7.2.4(1)" "0c2b66b39301f9b0" [
    express .userOrThird .ban .provider [.«售租借散布转移转授权软件服务及链接», .«从软件服务或其条款获利含间接非金钱收益»]
      { excluded := [.«夸克书面许可»] }] (sources := [9254])

-- 商用 · 排除夸克书面许可时，用户或第三人不得商用或为第三方利益使用
def paragraph_9381 : Clause :=
  clause 9381 "7.2.4(2)" "806bffdac726e5eb" [
    express .userOrThird .ban .provider [.«商用或为第三方利益使用»]
      { excluded := [.«夸克书面许可»] }] (sources := [9254])

-- 活动 · 排除夸克书面许可时，用户或第三人不得参与非法或可能非法活动交易
def paragraph_9413 : Clause :=
  clause 9413 "7.2.4(3)" "1c6f7c39cd737213" [
    express .userOrThird .ban .provider [.«参与非法或可能非法活动交易»] { excluded := [.«夸克书面许可»] },
    express .provider .power .user [.«认定行为规则并处理»]
      { required := [.«涉及非法或可能非法活动»] }] (sources := [9254])

-- 赌博 · 排除夸克书面许可时，用户或第三人不得赌博、提供赌博数据、诱使赌博
def paragraph_9491 : Clause :=
  clause 9491 "7.2.4(4)" "8669f2438b5ab89e" [
    express .userOrThird .ban .provider [.«赌博», .«提供赌博数据», .«诱使赌博»]
      { excluded := [.«夸克书面许可»] }] (sources := [9254])

-- 侵权 · 用户可按约使用小游戏
def paragraph_9522 : Clause :=
  clause 9522 "7.2.5" "4841bd1b53ec2454" [
    express .user .permission .provider [.«按约使用小游戏»],
    express .user .ban .provider [.«侵犯平台及关联方知识产权», .«损害夸克或第三方合法权益»]]

-- 行为 · 用户应守法遵循公序良俗
def paragraph_9624 : Clause :=
  clause 9624 "7.3.1" "6054a0ef66e5e438" [
    express .user .duty .provider [.«守法遵循公序良俗»],
    express .user .ban .provider [.«损害国家公共利益或他人合法权益»],
    express .provider .power .user [.«立即处理»] { required := [.«违反本节行为要求»] }]

-- 违法 · 用户不得所列违法内容行为
def paragraph_9710 : Clause :=
  clause 9710 "7.3.1@9710" "0084397977613986" [
    express .user .ban .provider [.«所列违法内容行为»]] (sources := [9624])

-- 宪法 · 用户不得反对宪法基本原则
def paragraph_9726 : Clause :=
  clause 9726 "7.3.1(1)" "d747dd110cef76e3" [
    express .user .ban .provider [.«反对宪法基本原则»]] (sources := [9710])

-- 国安 · 用户不得危害国家安全、泄密、颠覆政权、破坏统一
def paragraph_9744 : Clause :=
  clause 9744 "7.3.1(2)" "92d5c5d87e3c3e9d" [
    express .user .ban .provider [.«危害国家安全», .«泄密», .«颠覆政权», .«破坏统一»]] (sources := [9710])

-- 国誉 · 用户不得损害国家荣誉利益
def paragraph_9777 : Clause :=
  clause 9777 "7.3.1(3)" "13762073f8388271" [
    express .user .ban .provider [.«损害国家荣誉利益»]] (sources := [9710])

-- 英烈 · 用户不得歪曲丑化亵渎否定英烈事迹精神、侵害英烈姓名肖像名誉荣誉
def paragraph_9792 : Clause :=
  clause 9792 "7.3.1(4)" "f23666ea154a55d2" [
    express .user .ban .provider [.«歪曲丑化亵渎否定英烈事迹精神», .«侵害英烈姓名肖像名誉荣誉»]] (sources := [9710])

-- 恐怖 · 用户不得宣扬恐怖极端主义、煽动恐怖极端活动
def paragraph_9849 : Clause :=
  clause 9849 "7.3.1(5)" "e6d466d6ddb5e511" [
    express .user .ban .provider [.«宣扬恐怖极端主义», .«煽动恐怖极端活动»]] (sources := [9710])

-- 民族 · 用户不得煽动民族仇恨歧视、破坏民族团结
def paragraph_9883 : Clause :=
  clause 9883 "7.3.1(6)" "a9743cdea32f539c" [
    express .user .ban .provider [.«煽动民族仇恨歧视», .«破坏民族团结»]] (sources := [9710])

-- 宗教 · 用户不得破坏宗教政策、宣扬邪教迷信
def paragraph_9907 : Clause :=
  clause 9907 "7.3.1(7)" "35de4e84dd98ff0d" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教迷信»]] (sources := [9710])

-- 谣言 · 用户不得造谣扰乱经济社会秩序
def paragraph_9931 : Clause :=
  clause 9931 "7.3.1(8)" "646b4b8fc602824a" [
    express .user .ban .provider [.«造谣扰乱经济社会秩序»]] (sources := [9710])

-- 传播 · 用户不得散布淫秽色情赌博暴力凶杀恐怖内容、教唆犯罪
def paragraph_9953 : Clause :=
  clause 9953 "7.3.1(9)" "f148a0bbece884da" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖内容», .«教唆犯罪»]] (sources := [9710])

-- 人格 · 用户不得侮辱诽谤、侵害名誉隐私等合法权益
def paragraph_9984 : Clause :=
  clause 9984 "7.3.1(10)" "107d4b6263659bca" [
    express .user .ban .provider [.«侮辱诽谤», .«侵害名誉隐私等合法权益»]] (sources := [9710])

-- 其他 · 用户不得其他法律行政法规禁止内容
def paragraph_10016 : Clause :=
  clause 10016 "7.3.1(11)" "40ef558d6f7b395b" [
    express .user .ban .provider [.«其他法律行政法规禁止内容»]] (sources := [9710])

-- 不良 · 用户不得所列不良信息行为
def paragraph_10036 : Clause :=
  clause 10036 "7.3.1@10036" "cc183294cb0d26e5" [
    express .user .ban .provider [.«所列不良信息行为»]] (sources := [9624])

-- 标题 · 用户不得夸张且文题严重不符
def paragraph_10052 : Clause :=
  clause 10052 "7.3.1(1)@10052" "198ea6634cdc2827" [
    express .user .ban .provider [.«夸张且文题严重不符»]] (sources := [10036])

-- 炒作 · 用户不得炒作绯闻丑闻劣迹
def paragraph_10074 : Clause :=
  clause 10074 "7.3.1(2)@10074" "fd0cf6f9dcbe092c" [
    express .user .ban .provider [.«炒作绯闻丑闻劣迹»]] (sources := [10036])

-- 灾难 · 用户不得不当评述灾难
def paragraph_10091 : Clause :=
  clause 10091 "7.3.1(3)@10091" "989d42917844c663" [
    express .user .ban .provider [.«不当评述灾难»]] (sources := [10036])

-- 暗示 · 用户不得性暗示挑逗引发联想
def paragraph_10113 : Clause :=
  clause 10113 "7.3.1(4)@10113" "48555c5707e345c8" [
    express .user .ban .provider [.«性暗示挑逗引发联想»]] (sources := [10036])

-- 不适 · 用户不得血腥惊悚残忍致身心不适
def paragraph_10137 : Clause :=
  clause 10137 "7.3.1(5)@10137" "910fcf6a14182df4" [
    express .user .ban .provider [.«血腥惊悚残忍致身心不适»]] (sources := [10036])

-- 歧视 · 用户不得煽动人群地域等歧视
def paragraph_10160 : Clause :=
  clause 10160 "7.3.1(6)@10160" "4cb3c3a236c90e29" [
    express .user .ban .provider [.«煽动人群地域等歧视»]] (sources := [10036])

-- 低俗 · 用户不得宣扬低俗庸俗媚俗
def paragraph_10178 : Clause :=
  clause 10178 "7.3.1(7)@10178" "6d44571686f9050b" [
    express .user .ban .provider [.«宣扬低俗庸俗媚俗»]] (sources := [10036])

-- 未成年 · 用户不得可能引发未成年模仿危险或违德行为、诱导未成年不良嗜好
def paragraph_10196 : Clause :=
  clause 10196 "7.3.1(8)@10196" "f23f48af36da92cc" [
    express .user .ban .provider [.«可能引发未成年模仿危险或违德行为», .«诱导未成年不良嗜好»]] (sources := [10036])

-- 其他 · 用户不得其他不良网络生态影响内容
def paragraph_10238 : Clause :=
  clause 10238 "7.3.1(9)@10238" "83d1cb3a97ebfa6f" [
    express .user .ban .provider [.«其他不良网络生态影响内容»]] (sources := [10036])

-- 其他 · 用户不得其他所列禁止内容行为
def paragraph_10259 : Clause :=
  clause 10259 "7.3.1@10259" "4ea918cafbedd88d" [
    express .user .ban .provider [.«其他所列禁止内容行为»]] (sources := [9624])

-- 误导 · 用户不得操纵标题内容使误认为平台传输
def paragraph_10277 : Clause :=
  clause 10277 "7.3.1(1)@10277" "b31433a99cd7a9de" [
    express .user .ban .provider [.«操纵标题内容使误认为平台传输»]] (sources := [10259])

-- 机密 · 用户不得无权传输的内容
def paragraph_10315 : Clause :=
  clause 10315 "7.3.1(2)@10315" "ea3ff8df6dd06c75" [
    express .user .ban .provider [.«无权传输的内容»] (ways := [.upload, .publish, .transmit])] (sources := [10259])

-- 垃圾 · 未获邀约或未经授权时，用户不得发送垃圾邮件广告宣传及商业通信
def paragraph_10363 : Clause :=
  clause 10363 "7.3.1(3)@10363" "198b31d48248a09f" [
    express .user .ban .provider [.«发送垃圾邮件广告宣传及商业通信»]
      { alternatives := [.«未获邀约», .«未经授权»] }] (sources := [10259])

-- 隐私 · 排除他人明确同意时，用户不得可识别他人信息
def paragraph_10404 : Clause :=
  clause 10404 "7.3.1(4)@10404" "ec3d02af0b0e3118" [
    express .user .ban .provider [.«可识别他人信息»]
      { excluded := [.«他人明确同意»] } (ways := [.share, .publish]),
    express .user .ban .provider [.«偷拍偷录侵害权益»] { excluded := [.«他人允许»] }] (sources := [10259])

-- 广告 · 用户不得散布商业广告招揽过度营销垃圾信息
def paragraph_10462 : Clause :=
  clause 10462 "7.3.1(5)@10462" "2f06f6adab9f2e33" [
    express .user .ban .provider [.«散布商业广告招揽过度营销垃圾信息»]] (sources := [10259])

-- 无意义 · 用户不得传播无意义信息、刻意字符组合规避审核
def paragraph_10496 : Clause :=
  clause 10496 "7.3.1(6)@10496" "7800d52a21c4c447" [
    express .user .ban .provider [.«传播无意义信息», .«刻意字符组合规避审核»]] (sources := [10259])

-- 未成年 · 用户不得侵害未成年人权益或损害身心
def paragraph_10530 : Clause :=
  clause 10530 "7.3.1(7)@10530" "66f9628816c1904b" [
    express .user .ban .provider [.«侵害未成年人权益或损害身心»]] (sources := [10259])

-- 危险 · 用户不得恐怖暴力血腥自残等危险内容、危险器械表演危及人身财产、诱导伤亡风险活动
def paragraph_10558 : Clause :=
  clause 10558 "7.3.1(8)@10558" "7a9f39243265bfbd" [
    express .user .ban .provider [.«恐怖暴力血腥自残等危险内容», .«危险器械表演危及人身财产», .«诱导伤亡风险活动»]] (sources := [10259])

-- 其他 · 用户不得其他违法违规违政策公序良俗、干扰平台运营、侵害他人权益信息
def paragraph_10691 : Clause :=
  clause 10691 "7.3.1(9)@10691" "1079e66597aa213e" [
    express .user .ban .provider [.«其他违法违规违政策公序良俗», .«干扰平台运营», .«侵害他人权益信息»]] (sources := [10259])

-- 标识 · 用户应遵守生态治理及相关规定
def paragraph_10745 : Clause :=
  clause 10745 "7.3.1@10745" "bd50d3f7547bdd0a" [
    express .user .duty .provider [.«遵守生态治理及相关规定»],
    express .user .ban .provider [.«用深度学习虚拟现实等新技术处理虚假新闻»] (ways := [.make, .publish, .transmit]),
    express .user .duty .provider [.«显著标识»]
      { required := [.«新技术非真实音视频»] } (ways := [.publish, .transmit])]
    (needs := ["网络信息内容生态治理规定"])

-- 投诉 · 平台对应的效果为设公众投诉举报渠道
def paragraph_10883 : Clause :=
  clause 10883 "7.3.1@10883" "330779c7fc3965ba" [
    express .provider .effect .user [.«设公众投诉举报渠道»],
    express .user .permission .provider [.«依制度投诉举报违法违规有害等»],
    express .provider .duty .user [.«及时受理处理»] { required := [.«收到投诉举报»] }] (needs := ["投诉举报制度"])

-- 处置 · 七点四任一行为时，平台有权依严重程度及协议规则择一种或多种措施、公告结果
def paragraph_10988 : Clause :=
  clause 10988 "7.4" "e355f4369fb869d7" [
    express .provider .power .user [.«依严重程度及协议规则择一种或多种措施», .«公告结果»]
      { required := [.«七点四任一行为»] }]
    (needs := ["游戏规则"])

-- 破坏 · 破坏或影响游戏正常进行时，用户对应的效果为属七点四行为
def paragraph_11088 : Clause :=
  clause 11088 "7.4(1)" "6b105c40896b4d35" [
    express .user .effect .provider [.«属七点四行为»]
      { required := [.«破坏或影响游戏正常进行»] }] (sources := [10988])

-- 注册 · 违规注册登录或恶意注册登录时，用户对应的效果为属七点四行为
def paragraph_11127 : Clause :=
  clause 11127 "1)" "e47ae85ae999d858" [
    express .user .effect .provider [.«属七点四行为»]
      { alternatives := [.«违规注册登录», .«恶意注册登录»] }] (sources := [11088])

-- 干扰 · 恶意行为可能致服务或他人游戏异常时，用户对应的效果为属七点四行为
def paragraph_11191 : Clause :=
  clause 11191 "2)" "6e6ce2efa18b559d" [
    express .user .effect .provider [.«属七点四行为»]
      { required := [.«恶意行为可能致服务或他人游戏异常»] }] (sources := [11088])

-- 漏洞 · 利用漏洞，获益或破坏环境或不利影响他人时，用户对应的效果为属七点四行为
def paragraph_11269 : Clause :=
  clause 11269 "3)" "effbb38371dd7eef" [
    express .user .effect .provider [.«属七点四行为»]
      { required := [.«利用漏洞»],
        alternatives := [.«获益», .«破坏环境», .«不利影响他人»] }] (sources := [11088])

-- 消极 · 消极游戏破坏体验时，用户对应的效果为属七点四行为
def paragraph_11305 : Clause :=
  clause 11305 "4)" "ecc4994f43acafbf" [
    express .user .effect .provider [.«属七点四行为»] { required := [.«消极游戏破坏体验»] }] (sources := [11088])

-- 公平 · 游戏数据异常且影响公平时，用户对应的效果为属七点四行为
def paragraph_11326 : Clause :=
  clause 11326 "5)" "0151edb1a5144a65" [
    express .user .effect .provider [.«属七点四行为»]
      { required := [.«游戏数据异常», .«影响公平»] }] (sources := [11088])

-- 外挂 · 使用私服或使用外挂时，用户对应的效果为属七点四行为
def paragraph_11353 : Clause :=
  clause 11353 "5)(2)" "7b06a729c05257f7" [
    express .user .effect .provider [.«属七点四行为»]
      { alternatives := [.«使用私服», .«使用外挂»] }] (sources := [10988])

-- 同步 · 使用游戏同步器或用使效率或收益异常硬件时，用户对应的效果为属七点四行为
def paragraph_11369 : Clause :=
  clause 11369 "5)(3)" "ad1f94fdbc2f133d" [
    express .user .effect .provider [.«属七点四行为»]
      { alternatives := [.«使用游戏同步器», .«用使效率或收益异常硬件»] }] (sources := [10988])

-- 传播 · 传播非法言论或传播不当信息时，用户对应的效果为属七点四行为
def paragraph_11493 : Clause :=
  clause 11493 "5)(4)" "a312d64fc2cd0b5f" [
    express .user .effect .provider [.«属七点四行为»]
      { alternatives := [.«传播非法言论», .«传播不当信息»] }] (sources := [10988])

-- 盗取 · 盗取账号或盗取游戏物品时，用户对应的效果为属七点四行为
def paragraph_11509 : Clause :=
  clause 11509 "5)(5)" "04cbf96822d78e35" [
    express .user .effect .provider [.«属七点四行为»]
      { alternatives := [.«盗取账号», .«盗取游戏物品»] }] (sources := [10988])

-- 交易 · 账号交易共享等影响安全时，用户对应的效果为属七点四行为
def paragraph_11527 : Clause :=
  clause 11527 "5)(6)" "ed030358aaf2548b" [
    express .user .effect .provider [.«属七点四行为»]
      { required := [.«账号交易共享等影响安全»] }] (sources := [10988])

-- 物品 · 排除夸克许可，私下与他人交易虚拟物品或从第三方购买接受赠与等获得物品或服务时，用户对应的效果为属七点四行为
def paragraph_11555 : Clause :=
  clause 11555 "5)(7)" "ffaf8a0ab0e73331" [
    express .user .effect .provider [.«属七点四行为»]
      { excluded := [.«夸克许可»],
        alternatives := [.«私下与他人交易虚拟物品», .«从第三方购买接受赠与等获得物品或服务»] }] (sources := [10988])

-- 充值 · 排除夸克授权或认可，折扣渠道充值或折扣道具交易或委托第三方充值或第三方软件充值时，用户对应的效果为属七点四行为
def paragraph_11651 : Clause :=
  clause 11651 "5)(8)" "8603264dd99d1506" [
    express .user .effect .provider [.«属七点四行为»]
      { excluded := [.«夸克授权或认可»],
        alternatives := [.«折扣渠道充值», .«折扣道具交易», .«委托第三方充值», .«第三方软件充值»] }] (sources := [10988])

-- 一般 · 违反任一约定或违反法律法规时，用户对应的效果为属七点四行为
def paragraph_11730 : Clause :=
  clause 11730 "5)(9)" "f48ea15cb7e6158b" [
    express .user .effect .provider [.«属七点四行为»]
      { alternatives := [.«违反任一约定», .«违反法律法规»] }] (sources := [10988])

-- 其他 · 行业广泛认可不当时，用户对应的效果为属七点四行为
def paragraph_11761 : Clause :=
  clause 11761 "5)(10)" "9c7a6421528ae4d1" [
    express .user .effect .provider [.«属七点四行为»] { required := [.«行业广泛认可不当»] }] (sources := [10988])

-- 措施 · 列举开放，以下均保留平台酌情选择及并用空间
def paragraph_11783 : Clause :=
  clause 11783 "5)@11783" "c164595549fc6380" [] (sources := [10988]) (reason := "列举开放，以下均保留平台酌情选择及并用空间")

-- 重置 · 七点四任一行为时，平台有权警告、重置强改非法昵称图片等
def paragraph_11800 : Clause :=
  clause 11800 "5)(1)" "5c79a38dfcffa7ce" [
    express .provider .power .user [.«警告», .«重置强改非法昵称图片等»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 减益 · 七点四任一行为时，平台有权减少限制成长或虚拟物品等收益
def paragraph_11855 : Clause :=
  clause 11855 "5)(2)@11855" "46b643641aefe681" [
    express .provider .power .user [.«减少限制成长或虚拟物品等收益»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 账号 · 七点四任一行为时，平台有权删除或注销游戏账号游戏数据等
def paragraph_11950 : Clause :=
  clause 11950 "5)(3)@11950" "709d578b85fbb5af" [
    express .provider .power .user [.«删除或注销游戏账号游戏数据等»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 功能 · 七点四任一行为时，平台有权限制禁止场景或功能
def paragraph_11981 : Clause :=
  clause 11981 "5)(4)@11981" "1818e0358bb05a8d" [
    express .provider .power .user [.«限制禁止场景或功能»] { required := [.«七点四任一行为»] }] (sources := [11783])

-- 退出 · 七点四任一行为时，平台有权强退全部或单局等游戏行为
def paragraph_12014 : Clause :=
  clause 12014 "5)(5)@12014" "9bfa2cfd2da110ab" [
    express .provider .power .user [.«强退全部或单局等游戏行为»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 封号 · 七点四任一行为时，平台有权暂时或永久封游戏账号
def paragraph_12077 : Clause :=
  clause 12077 "5)(6)@12077" "0bc46e4dd860b5c7" [
    express .provider .power .user [.«暂时或永久封游戏账号»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 终端 · 七点四任一行为时，平台有权暂时或永久禁止涉事终端登录
def paragraph_12115 : Clause :=
  clause 12115 "5)(7)@12115" "27db0ea3d9ecdaae" [
    express .provider .power .user [.«暂时或永久禁止涉事终端登录»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 终止 · 七点四任一行为时，平台有权暂停或终止使用、单方通知终止协议
def paragraph_12166 : Clause :=
  clause 12166 "5)(8)@12166" "3d11bfb916181fac" [
    express .provider .power .user [.«暂停或终止使用», .«单方通知终止协议»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 追偿 · 七点四任一行为时，平台有权民事起诉追责索赔含商誉及间接损失、移交行政或司法机关
def paragraph_12204 : Clause :=
  clause 12204 "5)(9)@12204" "9df97e16612e95bf" [
    express .provider .power .user [.«民事起诉追责索赔含商誉及间接损失», .«移交行政或司法机关»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 其他 · 七点四任一行为时，平台有权游戏规则公布的其他处理措施
def paragraph_12368 : Clause :=
  clause 12368 "5)(10)@12368" "57bd7071b4ca6b1c" [
    express .provider .power .user [.«游戏规则公布的其他处理措施»]
      { required := [.«七点四任一行为»] }] (sources := [11783])

-- 证据 · 游戏数据和表现异常时，平台有权依数据和表现异常判断外挂或作弊硬件
def paragraph_12419 : Clause :=
  clause 12419 "5)@12419" "688ded469d2fe814" [
    express .provider .power .user [.«依数据和表现异常判断外挂或作弊硬件»] { required := [.«游戏数据和表现异常»] }]

-- 封号 · 已依约封号时，平台有权按违规情节定封号期间
def paragraph_12500 : Clause :=
  clause 12500 "7.5" "65aabf9e05531e8f" [
    express .provider .power .user [.«按违规情节定封号期间»] { required := [.«已依约封号»] }]

-- 情形 · 下列有关封号期内的使用和到期
def paragraph_12557 : Clause :=
  clause 12557 "7.5@12557" "888169c6567e7c38" [] (sources := [12500]) (reason := "下列有关封号期内的使用和到期")

-- 使用 · 封号期间时，用户可能不能使用虚拟币装备道具等
def paragraph_12564 : Clause :=
  clause 12564 "7.5(1)" "808c92f9318123b7" [
    express .user .possibility .provider [.«不能使用虚拟币装备道具等»]
      { required := [.«封号期间»] }] (sources := [12557])

-- 到期 · 封号期间且道具等有有效期时，用户可能封号期间道具等到期
def paragraph_12611 : Clause :=
  clause 12611 "7.5(2)" "0169a01f605f42e9" [
    express .user .possibility .provider [.«封号期间道具等到期»] { required := [.«封号期间», .«道具等有有效期»] },
    express .user .effect .provider [.«无法使用已过期道具»]
      { required := [.«解封后», .«封号期间道具已过期»] }] (sources := [12557])

-- 隐私 · 使用夸克服务时，用户对应的效果为同意按隐私政策收存用披露保护个人信息
def paragraph_12730 : Clause :=
  clause 12730 "@12730" "de34990420f5b240" [
    express .user .effect .provider [.«同意按隐私政策收存用披露保护个人信息»] { required := [.«使用夸克服务»] },
    express .user .advice .provider [.«完整阅读隐私权政策»]] (needs := ["夸克隐私权政策"])

-- 授权 · 排除相反证明时，平台可全球免费非独家多层再许可、复制翻译汇编网传改编制作衍生品表演展示、跨网站应用产品终端使用
def paragraph_12911 : Clause :=
  clause 12911 "@12911" "3771a33305f074f7" [
    express .provider .permission .user [.«全球免费非独家多层再许可», .«复制翻译汇编网传改编制作衍生品表演展示», .«跨网站应用产品终端使用»]
      { excluded := [.«相反证明»] } (ways := [.upload, .publish, .transmit]),
    express .group .permission .user [.«全球免费非独家多层再许可», .«复制翻译汇编网传改编制作衍生品表演展示», .«跨网站应用产品终端使用»]
      { excluded := [.«相反证明»] } (ways := [.upload, .publish, .transmit])]

-- 开发 · 与内容平台公司或品牌相关，排除相反证明时，平台可自行或许可第三方宣传营销研究开发及衍生、使用复制展示有权植入的肖像姓名品牌等资产
def paragraph_13180 : Clause :=
  clause 13180 "@13180" "4f4dd7daca796fdd" [
    express .provider .permission .user [.«自行或许可第三方宣传营销研究开发及衍生», .«使用复制展示有权植入的肖像姓名品牌等资产»]
      { required := [.«与内容平台公司或品牌相关»],
        excluded := [.«相反证明»] },
    express .otherUser .permission .user [.«在平台创作发布时使用相关内容»]
      { required := [.«用户已发布», .«支持再创作功能»] }] (sources := [12911])

-- 权属 · 排除用户依法享有版权或另有约定或声明时，平台对应的效果为游戏平台内容技术软件等权属归夸克或关联公司
def paragraph_13471 : Clause :=
  clause 13471 "9.1" "82fed96ec841425b" [
    express .provider .effect .user [.«游戏平台内容技术软件等权属归夸克或关联公司»]
      { excluded := [.«用户依法享有版权», .«另有约定或声明»] },
    express .anyone .ban .provider [.«擅用含复制传播展示镜像上下传修改出租»] { excluded := [.«夸克许可»] }]

-- 商标 · 平台对应的效果为标识名称等为夸克或关联方商标
def paragraph_13674 : Clause :=
  clause 13674 "9.2" "2aa9d2ab409d9caa" [
    express .provider .effect .user [.«标识名称等为夸克或关联方商标»],
    express .anyone .ban .provider [.«展示使用或处理平台标识商标», .«向他人表明有权处理»] { excluded := [.«夸克书面许可»] }]

-- 专有 · 平台对应的效果为专有原创独占内容有完全知识产权
def paragraph_13798 : Clause :=
  clause 13798 "9.3" "49bdcb4df94b06b2" [
    express .provider .effect .user [.«专有原创独占内容有完全知识产权»],
    express .anyone .ban .provider [.«私自转载传播提供观看等侵权»] { excluded := [.«夸克许可»] },
    express .anyone .liability .provider [.«相关全部法律责任»] { required := [.«侵犯夸克知识产权»] }]

-- 投诉 · 发现可能侵权产品时，用户被建议按具体文件或版权保护指引投诉
def paragraph_13905 : Clause :=
  clause 13905 "9.4" "ee8d04424a0ab78f" [
    express .user .advice .provider [.«按具体文件或版权保护指引投诉»]
      { required := [.«发现可能侵权产品»] }]
    (needs := ["版权保护指引"])

-- 外权 · 游戏涉及第三方权利且对使用有要求时，用户应一并遵守第三方知识产权要求
def paragraph_13986 : Clause :=
  clause 13986 "9.5" "58c703b7b0b8df2d" [
    express .user .duty .external [.«一并遵守第三方知识产权要求»] { required := [.«游戏涉及第三方权利且对使用有要求»] }]

-- 违约 · 任一列举事由时，用户对应的效果为构成违约
def paragraph_14063 : Clause :=
  clause 14063 "@14063" "0214cfee5ea77f8e" [
    express .user .effect .provider [.«构成违约»] { required := [.«任一列举事由»] }]

-- 违法 · 使用服务时违法违规时，用户对应的效果为构成违约
def paragraph_14080 : Clause :=
  clause 14080 "10.1(1)" "bc9fa99b93e2c20c" [
    express .user .effect .provider [.«构成违约»] { required := [.«使用服务时违法违规»] }] (sources := [14063])

-- 协议 · 违反主协议或违反补充协议时，用户对应的效果为构成违约
def paragraph_14108 : Clause :=
  clause 14108 "10.1(2)" "acc94d64cee2c621" [
    express .user .effect .provider [.«构成违约»]
      { alternatives := [.«违反主协议», .«违反补充协议»] }] (sources := [14063])

-- 认定 · 享有举证解释权，分别检验任一缺失与均缺失
def paragraph_14129 : Clause :=
  clause 14129 "@14129" "2e98a6eb93ab915f" [
    express .provider .power .user [.«以规则约定程序标准», .«依个人信息行为数据或互动关系认定违约»],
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
    (needs := ["夸克平台规则"])

-- 限制 · 构成违约，站内行为或影响平台及用户的站外行为时，平台有权限制活动、中止部分或全部服务
def paragraph_14272 : Clause :=
  clause 14272 "10.2.1" "7238b350f9cd6e5c" [
    express .provider .power .user [.«限制活动», .«中止部分或全部服务»]
      { required := [.«构成违约»],
        alternatives := [.«站内行为», .«影响平台及用户的站外行为»] },
    express .provider .power .user [.«查封账户», .«终止服务»] { required := [.«根本违约»] }]

-- 报告 · 平台行为违法违规时，平台有权依法向主管机关报告并交记录等
def paragraph_14406 : Clause :=
  clause 14406 "10.2.2" "e14d4336e351cf7d" [
    express .provider .power .user [.«依法向主管机关报告并交记录等»] { required := [.«平台行为违法违规»] }]

-- 赔偿 · 用户行为使平台或关联公司受损时，用户承担的责任为赔偿含商誉赔款和解款律师诉讼费等全部损失
def paragraph_14490 : Clause :=
  clause 14490 "10.3.1" "9da8728b34125ac2" [
    express .user .liability .provider [.«赔偿含商誉赔款和解款律师诉讼费等全部损失»]
      { required := [.«用户行为使平台或关联公司受损»] }]

-- 追偿 · 用户行为引起第三方主张且已承担给付等义务时，平台可请求追偿全部损失
def paragraph_14586 : Clause :=
  clause 14586 "10.3.2" "0d7e7967c8542908" [
    express .provider .claim .user [.«追偿全部损失»] { required := [.«用户行为引起第三方主张», .«已承担给付等义务»] },
    express .group .claim .user [.«追偿全部损失»] { required := [.«用户行为引起第三方主张», .«已承担给付等义务»] }]

-- 联系 · 平台对应的效果为注册或绑定淘宝支付宝时生成的账号含子账号可作有效联系方式
def paragraph_14674 : Clause :=
  clause 14674 "@14674" "c23cc99005c2e09e" [
    express .provider .effect .user [.«注册或绑定淘宝支付宝时生成的账号含子账号可作有效联系方式»]]

-- 通知 · 平台应通过上述联系方式送达通知
def paragraph_14743 : Clause :=
  clause 14743 "@14743" "ae10c2eec7213fa1" [
    express .provider .duty .user [.«通过上述联系方式送达通知»],
    express .user .duty .provider [.«及时关注通知»]] (sources := [14674])

-- 用户 · 符合任一用户终止方式时，用户有权终止协议
def paragraph_14824 : Clause :=
  clause 14824 "12.1.1" "8a682c0f5ecd1332" [
    express .user .power .provider [.«终止协议»] { required := [.«符合任一用户终止方式»] }]

-- 账户 · 符合网站清理条件且通过网站注销账户时，用户有权终止协议
def paragraph_14857 : Clause :=
  clause 14857 "12.1.1(1)" "a2c0e6eff4a47619" [
    express .user .power .provider [.«终止协议»]
      { required := [.«符合网站清理条件», .«通过网站注销账户»] }] (sources := [14824])

-- 变更 · 变更生效前停用且明示拒绝变更时，用户有权终止协议
def paragraph_14896 : Clause :=
  clause 14896 "12.1.1(2)" "06a0a6dd4f5016dd" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前停用», .«明示拒绝变更»] }] (sources := [14824])

-- 意愿 · 明示不愿继续且符合终止条件时，用户有权终止协议
def paragraph_14925 : Clause :=
  clause 14925 "12.1.1(3)" "53d39be4cfc22e43" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续», .«符合终止条件»] }] (sources := [14824])

-- 平台 · 任一平台终止情形时，平台有权依第十一条方式通知终止
def paragraph_14958 : Clause :=
  clause 14958 "12.1.2" "2320352dcea2485c" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { required := [.«任一平台终止情形»] }]
    (needs := ["第11条"])

-- 违约 · 用户违约且依违约条款终止时，平台有权依第十一条方式通知终止
def paragraph_15008 : Clause :=
  clause 15008 "12.1.2(1)" "57a5222c1ea2529a" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [14958])

-- 查封 · 转让盗用违禁骗财不当牟利等且依规则查封时，平台有权依第十一条方式通知终止
def paragraph_15036 : Clause :=
  clause 15036 "12.1.2(2)" "a25e50fbfb3e994c" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { required := [.«转让盗用违禁骗财不当牟利等», .«依规则查封»] }] (sources := [14958])

-- 反复 · 多次严重违反平台规则且据此查封，排除前项情形时，平台有权依第十一条方式通知终止
def paragraph_15106 : Clause :=
  clause 15106 "12.1.2(3)" "ab78404fc2fc0747" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { required := [.«多次严重违反平台规则», .«据此查封»],
        excluded := [.«前项情形»] }] (sources := [14958])

-- 清理 · 依协议注销等清理时，平台有权依第十一条方式通知终止
def paragraph_15160 : Clause :=
  clause 15160 "12.1.2(4)" "a1555a0db7e43499" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { required := [.«依协议注销等清理»] }] (sources := [14958])

-- 违法 · 侵权或其他严重违法违约时，平台有权依第十一条方式通知终止
def paragraph_15185 : Clause :=
  clause 15185 "12.1.2(5)" "d963b3b839e2b55f" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { alternatives := [.«侵权», .«其他严重违法违约»] }] (sources := [14958])

-- 其他 · 其他依法应终止情形时，平台有权依第十一条方式通知终止
def paragraph_15217 : Clause :=
  clause 15217 "12.1.2(6)" "1d9eecbc996db66e" [
    express .provider .power .user [.«依第十一条方式通知终止»]
      { required := [.«其他依法应终止情形»] }] (sources := [14958])

-- 信息 · 协议终止，排除法律明确规定时，平台无须原则上向用户或指定第三人披露账号信息
def paragraph_15257 : Clause :=
  clause 15257 "12.2.1" "94c8a5f6475e5fe0" [
    express .provider .noDuty .user [.«原则上向用户或指定第三人披露账号信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明确规定»] }]

-- 存续 · 协议终止时，平台有权依法删除或匿名化个人信息、按法定期限方式继续保存其他内容信息
def paragraph_15320 : Clause :=
  clause 15320 "12.2.2" "7fd1ca68500892b7" [
    express .provider .power .user [.«依法删除或匿名化个人信息», .«按法定期限方式继续保存其他内容信息»]
      { required := [.«协议终止»] },
    express .provider .power .user [.«依约追究既往违约»] { required := [.«协议终止», .«过往违约»] }]

-- 订单 · 协议终止且存续期产生的订单时，平台有权关闭存续期订单、依终止事由自行决定退回未耗费用或扣相关费用为违约金
def paragraph_15436 : Clause :=
  clause 15436 "12.2.3" "9366192581e82d48" [
    express .provider .power .user [.«关闭存续期订单», .«依终止事由自行决定退回未耗费用或扣相关费用为违约金»]
      { required := [.«协议终止», .«存续期产生的订单»] }]

-- 法律 · 双方对应的效果为订立生效解释修订补充终止执行争议适用中国法
def paragraph_15538 : Clause :=
  clause 15538 "13.1" "0dd6199c4a2bb4d2" [
    express .parties .effect .provider [.«订立生效解释修订补充终止执行争议适用中国法»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { required := [.«法无相关规定»] }]

-- 管辖 · 双方应协商解决
def paragraph_15615 : Clause :=
  clause 15615 "13.2" "bf581be8c1901a33" [
    express .parties .duty .provider [.«协商解决»],
    express .parties .permission .provider [.«向广州市互联网法院起诉»] { required := [.«协商不成»] }]

-- 分离 · 任一条款被废止无效或不可执行时，双方对应的效果为条款可分其余效力可执行性不受影响
def paragraph_15700 : Clause :=
  clause 15700 "13.3" "4b2471a7ade3e542" [
    express .parties .effect .provider [.«条款可分其余效力可执行性不受影响»] { required := [.«任一条款被废止无效或不可执行»] }]

-- 建议 · 用户被建议拒绝不良及盗版游戏防骗合理安排
def paragraph_15763 : Clause :=
  clause 15763 "13.4" "00163b0341984c4b" [
    express .user .advice .provider [.«拒绝不良及盗版游戏防骗合理安排»]]

-- 监护 · 有必要时，平台对应的效果为取得家长监护人联系方式协助保护
def paragraph_15834 : Clause :=
  clause 15834 "13.4@15834" "381927ea01616500" [
    express .provider .effect .user [.«取得家长监护人联系方式协助保护»] { required := [.«有必要»] },
    express .guardian .advice .provider [.«关注未成年人是否获同意有疑问联系»]]

-- 回复 · 用户可以下方式联系
def paragraph_15975 : Clause :=
  clause 15975 "13.4@15975" "b815de14dd2ff198" [
    express .user .permission .provider [.«以下方式联系»],
    express .provider .duty .user [.«十五天内答复»] { required := [.«通过所列途径提出相关请求»] }]

-- 咨询 · 用户可发邮件咨询建议协议
def paragraph_16006 : Clause :=
  clause 16006 "13.4(1)" "ad8f161efc883b9d" [
    express .user .permission .provider [.«发邮件咨询建议协议»]] (sources := [15975])

-- 诉讼 · 不满意回复时，用户可向广州互联网法院起诉
def paragraph_16077 : Clause :=
  clause 16077 "13.4(2)" "250ef28d5a5408b3" [
    express .user .permission .provider [.«向广州互联网法院起诉»]
      { required := [.«不满意回复»] }] (sources := [15975])

def agreement : Agreement where
  version := "alibaba-quarkgames-services-cn-e1fbcc2b24db0d18"
  operator := "广州市动悦信息技术有限公司及其关联公司等"
  clauses := [
    paragraph_64, paragraph_125, paragraph_206, paragraph_404,
    paragraph_621, paragraph_680, paragraph_721, paragraph_815,
    paragraph_866, paragraph_946, paragraph_1036, paragraph_1111,
    paragraph_1149, paragraph_1212, paragraph_1296, paragraph_1357,
    paragraph_1629, paragraph_1826, paragraph_1951, paragraph_2125,
    paragraph_2249, paragraph_2608, paragraph_2859, paragraph_3065,
    paragraph_3346, paragraph_3488, paragraph_3763, paragraph_3844,
    paragraph_4062, paragraph_4303, paragraph_4452, paragraph_4519,
    paragraph_4643, paragraph_4773, paragraph_4867, paragraph_4964,
    paragraph_5204, paragraph_5371, paragraph_5505, paragraph_5583,
    paragraph_5643, paragraph_5812, paragraph_5866, paragraph_5884,
    paragraph_5904, paragraph_5919, paragraph_5959, paragraph_6045,
    paragraph_6129, paragraph_6202, paragraph_6219, paragraph_6258,
    paragraph_6283, paragraph_6330, paragraph_6366, paragraph_6635,
    paragraph_6823, paragraph_6905, paragraph_7112, paragraph_7188,
    paragraph_7305, paragraph_7343, paragraph_7395, paragraph_7449,
    paragraph_7541, paragraph_7565, paragraph_7587, paragraph_7621,
    paragraph_7647, paragraph_7786, paragraph_7942, paragraph_8162,
    paragraph_8348, paragraph_8579, paragraph_8626, paragraph_8665,
    paragraph_8794, paragraph_8871, paragraph_8949, paragraph_9013,
    paragraph_9254, paragraph_9307, paragraph_9381, paragraph_9413,
    paragraph_9491, paragraph_9522, paragraph_9624, paragraph_9710,
    paragraph_9726, paragraph_9744, paragraph_9777, paragraph_9792,
    paragraph_9849, paragraph_9883, paragraph_9907, paragraph_9931,
    paragraph_9953, paragraph_9984, paragraph_10016, paragraph_10036,
    paragraph_10052, paragraph_10074, paragraph_10091, paragraph_10113,
    paragraph_10137, paragraph_10160, paragraph_10178, paragraph_10196,
    paragraph_10238, paragraph_10259, paragraph_10277, paragraph_10315,
    paragraph_10363, paragraph_10404, paragraph_10462, paragraph_10496,
    paragraph_10530, paragraph_10558, paragraph_10691, paragraph_10745,
    paragraph_10883, paragraph_10988, paragraph_11088, paragraph_11127,
    paragraph_11191, paragraph_11269, paragraph_11305, paragraph_11326,
    paragraph_11353, paragraph_11369, paragraph_11493, paragraph_11509,
    paragraph_11527, paragraph_11555, paragraph_11651, paragraph_11730,
    paragraph_11761, paragraph_11783, paragraph_11800, paragraph_11855,
    paragraph_11950, paragraph_11981, paragraph_12014, paragraph_12077,
    paragraph_12115, paragraph_12166, paragraph_12204, paragraph_12368,
    paragraph_12419, paragraph_12500, paragraph_12557, paragraph_12564,
    paragraph_12611, paragraph_12730, paragraph_12911, paragraph_13180,
    paragraph_13471, paragraph_13674, paragraph_13798, paragraph_13905,
    paragraph_13986, paragraph_14063, paragraph_14080, paragraph_14108,
    paragraph_14129, paragraph_14272, paragraph_14406, paragraph_14490,
    paragraph_14586, paragraph_14674, paragraph_14743, paragraph_14824,
    paragraph_14857, paragraph_14896, paragraph_14925, paragraph_14958,
    paragraph_15008, paragraph_15036, paragraph_15106, paragraph_15160,
    paragraph_15185, paragraph_15217, paragraph_15257, paragraph_15320,
    paragraph_15436, paragraph_15538, paragraph_15615, paragraph_15700,
    paragraph_15763, paragraph_15834, paragraph_15975, paragraph_16006,
    paragraph_16077]

end Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b
