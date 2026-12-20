import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42

open Lean4Terms.Agreements

-- 补充 · 双方对应的效果为属学习会员协议不可分的补充
def paragraph_61 : Clause :=
  clause 61 "@61" "2e49a91bd9f39697" [
    express .parties .effect .provider [.«属学习会员协议不可分的补充»],
    express .provider .priority .user [.«学习会员条款冲突»]
      { required := [.«与学习会员协议冲突»] }
      (takesPriority := ["本续费协议"])]
    (needs := ["本续费协议", "夸克学习会员服务协议"])

-- 接受 · 开通并使用或其他方式接受时，用户对应的效果为同意并达成协议
def paragraph_190 : Clause :=
  clause 190 "1" "9bd23aea1670ca88" [
    express .user .effect .provider [.«同意并达成协议»] { alternatives := [.«开通并使用», .«其他方式接受»] },
    express .user .duty .provider [.«接受前阅读尤加粗部分»],
    express .user .duty .provider [.«不再操作»] { alternatives := [.«不同意条款», .«无法准确理解»] }]

-- 能力 · 未满十八岁或不具备相应行为能力时，用户应在父母监护人监护参与下使用
def paragraph_332 : Clause :=
  clause 332 "2" "1b150b89f118368b" [
    express .user .duty .provider [.«在父母监护人监护参与下使用»] { alternatives := [.«未满十八岁», .«不具备相应行为能力»] }]

-- 修改 · 平台有权因业务技术等修订
def paragraph_387 : Clause :=
  clause 387 "3" "5644d194e6902006" [
    express .provider .power .user [.«因业务技术等修订»],
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用学习会员服务»] }]

-- 授权 · 平台对应的效果为提供续费以开通学习会员并绑定账户且可扣款为前提
def paragraph_514 : Clause :=
  clause 514 "@514" "1e60a3fda2b14f4f" [
    express .provider .effect .user [.«提供续费以开通学习会员并绑定账户且可扣款为前提»],
    express .provider .permission .user [.«从绑定渠道代扣下期费用»]
      { required := [.«已开通续费»],
        alternatives := [.«即将过期», .«所购服务终止»] },
    express .group .permission .user [.«从绑定渠道代扣下期费用»]
      { required := [.«已开通续费», .«属关联公司»],
        alternatives := [.«即将过期», .«所购服务终止»] },
    express .user .liability .provider [.«余额不足致续费失败等风险损失»],
    express .provider .power .user [.«不另通知暂停会员»] { required := [.«余额不足致无法使用续费»] }]

-- 入口 · 夸克产品入口开通并使用时，用户对应的效果为视为授权夸克到期前后从绑定渠道代扣包括单次课程等
def paragraph_834 : Clause :=
  clause 834 "2(1)" "037b03f7c43c4db5" [
    express .user .effect .provider [.«视为授权夸克到期前后从绑定渠道代扣包括单次课程等»] { required := [.«夸克产品入口开通并使用»] }]

-- 苹果 · 苹果端开通自动续费时，用户对应的效果为视为授权夸克到期前后代扣苹果账户余额
def paragraph_973 : Clause :=
  clause 973 "@973" "c83f949c79971c29" [
    express .user .effect .provider [.«视为授权夸克到期前后代扣苹果账户余额»] { required := [.«苹果端开通自动续费»] }]

-- 事由 · 变更或终止的列举
def paragraph_1040 : Clause :=
  clause 1040 "2(2)" "202a38d6f7b64b5c" [] (reason := "变更或终止的列举")

-- 主动 · 关闭夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1065 : Clause :=
  clause 1065 "2(2).i" "5ed9b46b369bc582" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«到期未续»] }] (sources := [1040])

-- 余额 · 用户应定期关注并保证足额
def paragraph_1101 : Clause :=
  clause 1101 "2(2).ii" "3fce2b156fd37d8c" [
    express .user .duty .provider [.«定期关注并保证足额»],
    express .provider .effect .user [.«相关会员无法继续»]
      { required := [.«余额不足等致续费失败»] }] (sources := [1040])

-- 违约 · 本项对公示用了同意字样，对应具体公示待查
def paragraph_1227 : Clause :=
  clause 1227 "2(2).iii" "ec715a28115e6351" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违反相关协议政策规则主动变更或终止»] }] (sources := [1040])
    (needs := ["夸克用户协议", "学习会员服务协议", "夸克隐私权政策", "服务公示"])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1302 : Clause :=
  clause 1302 "2(2).iv" "e9b8c6dcbef9c43d" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1040])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1344 : Clause :=
  clause 1344 "2(2).v" "54ad02a0b097dde0" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1040])

-- 支付 · 微信购买或支付宝购买时，用户可在对应客户端关闭
def paragraph_1393 : Clause :=
  clause 1393 "3(1)" "343afe2ce9be39a7" [
    express .user .permission .provider [.«在对应客户端关闭»] { alternatives := [.«微信购买», .«支付宝购买»] }]

-- 支付宝 · 支付宝购买时，用户可在免密自动扣款中解约关闭夸克学习会员
def paragraph_1435 : Clause :=
  clause 1435 "@1435" "43f5a06c2ec1681c" [
    express .user .permission .provider [.«在免密自动扣款中解约关闭夸克学习会员»]
      { required := [.«支付宝购买»] }] (sources := [1393])

-- 微信 · 微信购买时，用户可在钱包支付设置自动续费中关闭
def paragraph_1519 : Clause :=
  clause 1519 "@1519" "70a8419cbf50bbff" [
    express .user .permission .provider [.«在钱包支付设置自动续费中关闭»]
      { required := [.«微信购买»] }] (sources := [1393])

-- 准据 · 平台适用顺序为取消操作
def paragraph_1575 : Clause :=
  clause 1575 "@1575" "cccdc0be9f999c19" [
    express .provider .priority .user [.«取消操作»]
      (takesPriority := ["支付平台展示"])] (sources := [1393])
    (needs := ["支付平台展示"])

-- 苹果 · 苹果购买时，用户可苹果端关闭
def paragraph_1589 : Clause :=
  clause 1589 "3(2)" "a013c6a925244fbb" [
    express .user .permission .provider [.«苹果端关闭»] { required := [.«苹果购买»] }]

-- 订阅 · 苹果手机且苹果购买时，用户可在账户设置订阅中取消夸克学习会员
def paragraph_1621 : Clause :=
  clause 1621 "@1621" "a82f27cee8abe1d5" [
    express .user .permission .provider [.«在账户设置订阅中取消夸克学习会员»]
      { required := [.«苹果手机», .«苹果购买»] }] (sources := [1589])

-- 安卓 · 使用安卓端时，用户可安卓端按指示关闭
def paragraph_1703 : Clause :=
  clause 1703 "3(3)" "d21fd3344226a460" [
    express .user .permission .provider [.«安卓端按指示关闭»] { required := [.«使用安卓端»] }]

-- 客服 · 安卓端退订时，用户应依设置客服指引取消夸克学习会员续费
def paragraph_1729 : Clause :=
  clause 1729 "@1729" "c35d17a3dfe48eeb" [
    express .user .duty .provider [.«依设置客服指引取消夸克学习会员续费»]
      { required := [.«安卓端退订»] }] (sources := [1703])

-- 当期 · 取消续费成功时，用户对应的效果为不影响当期生效权益
def paragraph_1789 : Clause :=
  clause 1789 "3(4)" "9631a6d63213950c" [
    express .user .effect .provider [.«不影响当期生效权益»] { required := [.«取消续费成功»] },
    express .provider .effect .user [.«不退已付未享期限费用», .«到期不再续费»] { required := [.«取消续费成功»] }]

-- 在途 · 选择终止前已委托学习自动扣款时，平台对应的效果为既有指令仍有效
def paragraph_1858 : Clause :=
  clause 1858 "3(5)" "68ca86bf4c68d19d" [
    express .provider .effect .user [.«既有指令仍有效»] { required := [.«选择终止前已委托学习自动扣款»] },
    express .provider .effect .user [.«不退基于既有指令扣取费用»] { required := [.«选择终止前已委托学习自动扣款», .«已据此扣费»] }]

-- 免责 · 用户对应的效果为代扣授权视为本人购买
def paragraph_1920 : Clause :=
  clause 1920 "4(1)" "435cdb9c459e031d" [
    express .user .effect .provider [.«代扣授权视为本人购买»],
    express .user .effect .provider [.«不向公司及关联公司主张权利追责»] { required := [.«授权代扣致本人损失»] }]

-- 调价 · 平台有权调整价格
def paragraph_1997 : Clause :=
  clause 1997 "4(2)" "da8ebc8b2ceb45dd" [
    express .provider .power .user [.«调整价格»],
    express .user .permission .provider [.«取消自动续费»] { required := [.«不同意调价»] },
    express .provider .effect .user [.«后续代扣按调整后价格»]
      { required := [.«已调价»],
        excluded := [.«取消自动续费»] }]

-- 停止 · 平台有权按运营策略停止自动续费
def paragraph_2119 : Clause :=
  clause 2119 "4(3)" "ce0149290b1351a5" [
    express .provider .power .user [.«按运营策略停止自动续费»],
    express .provider .effect .user [.«当前周期届满之日终止学习会员»] { required := [.«运营策略停止续费»] }]

-- 截止 · 取消时间分别取用户选择和取消完成，扣款指令另看退订条款
def paragraph_2189 : Clause :=
  clause 2189 "1@2189" "729b55f805e9671d" [
    express .provider .duty .user [.«到期前二十四小时自动划扣»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .duty .user [.«记入支付记录并同时延长会员期»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .possibility .user [.«状态显示延时»],
    express .provider .priority .user [.«自动续费状态»] (takesPriority := ["实际支付签约状态"]),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted)] (sources := [1789, 1858])
    (needs := ["实际支付签约状态"])

-- 归责 · 扣费出问题时，双方应配合查明原因
def paragraph_2354 : Clause :=
  clause 2354 "2@2354" "c11dc144e80700d9" [
    express .parties .duty .provider [.«配合查明原因»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«各自过错造成损失»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«按过错程度担责»] { required := [.«双方过错不等致损»] },
    express .parties .liability .provider [.«均摊责任»] { required := [.«共同过错致损», .«无法区分各方过错»] }]

-- 变更 · 平台有权因业务技术等修订
def paragraph_2464 : Clause :=
  clause 2464 "3@2464" "accea1a347f26fcb" [
    express .provider .power .user [.«因业务技术等修订»],
    express .provider .duty .user [.«页面公示等告知»] { required := [.«修订»] },
    express .provider .noDuty .user [.«另行个别通知»] { required := [.«修订»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用夸克服务»] }]

-- 事前 · 平台可扣款前通知
def paragraph_2609 : Clause :=
  clause 2609 "4" "33f28d63ca31f415" [
    express .provider .permission .user [.«扣款前通知»],
    express .user .permission .provider [.«在要求时间内选择取消»],
    express .provider .permission .user [.«扣款尝试»] { required := [.«已开通续费», .«选择不取消»] },
    express .provider .duty .user [.«开通下期会员服务»] { required := [.«自动扣款成功»] }]

-- 调价 · 扣款时或之前调价时，平台应按当时有效价格收下期费用
def paragraph_2701 : Clause :=
  clause 2701 "5" "100eb3e53c86885f" [
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«扣款时或之前调价»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_2751 : Clause :=
  clause 2751 "@2751" "e3ada6d9e3683b2b" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-learningrenewal-cn-ecccbb4221c987c2"
  operator := "夸克公司"
  clauses := [
    paragraph_61, paragraph_190, paragraph_332, paragraph_387,
    paragraph_514, paragraph_834, paragraph_973, paragraph_1040,
    paragraph_1065, paragraph_1101, paragraph_1227, paragraph_1302,
    paragraph_1344, paragraph_1393, paragraph_1435, paragraph_1519,
    paragraph_1575, paragraph_1589, paragraph_1621, paragraph_1703,
    paragraph_1729, paragraph_1789, paragraph_1858, paragraph_1920,
    paragraph_1997, paragraph_2119, paragraph_2189, paragraph_2354,
    paragraph_2464, paragraph_2609, paragraph_2701, paragraph_2751]

end Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42
