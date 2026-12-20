import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.Conduct.Observed20261219H3672f1fc

open Lean4Terms.Agreements

-- 补充 · 双方对应的效果为本规范构成会员协议不可分补充且同效
def paragraph_34 : Clause :=
  clause 34 "@34" "5efe464facf59770" [
    express .parties .effect .provider [.«本规范构成会员协议不可分补充且同效»]] (needs := ["盒马会员服务协议@AHE"])

-- 范围 · 用户对应的效果为覆盖全部盒马用户含注册及X会员
def paragraph_117 : Clause :=
  clause 117 "@117" "d27f7d08c830cff6" [
    express .user .effect .provider [.«覆盖全部盒马用户含注册及X会员»]]

-- 行为 · 用户应注册使用时诚实信用
def paragraph_170 : Clause :=
  clause 170 "@170" "33f6ad68f50a5981" [
    express .user .duty .provider [.«注册使用时诚实信用»],
    express .user .ban .provider [.«损害他人权益», .«扰乱正常交易秩序»]]

-- 非自用 · 用户不得购买非个人生活消费或非个人用途商品服务、同号明显超量或组织多号大量购买
def paragraph_240 : Clause :=
  clause 240 "2.1" "0085bc4c8768c729" [
    express .user .ban .provider [.«购买非个人生活消费或非个人用途商品服务», .«同号明显超量或组织多号大量购买»]] (sources := [170])

-- 恶意 · 用户不得不当或批量注册、恶意购买维权等
def paragraph_315 : Clause :=
  clause 315 "2.2" "110903a6b3cc00ae" [
    express .user .ban .provider [.«不当或批量注册», .«恶意购买维权等»]] (sources := [170])

-- 退款 · 违反诚信时，用户不得利用退款便利异常频繁退款
def paragraph_384 : Clause :=
  clause 384 "2.2.1" "24830195f465a3c6" [
    express .user .ban .provider [.«利用退款便利异常频繁退款»] { required := [.«违反诚信»] },
    express .user .ban .provider [.«营销活动购买后退款»]
      { required := [.«违反诚信», .«为免费取得赠品积分盒花等权益»] }] (sources := [315])

-- 经营 · 违反诚信且影响门店运力及管理秩序时，用户不得短期频繁小额取消拒收或开X会员后要求退卡等
def paragraph_487 : Clause :=
  clause 487 "2.2.2" "31263f016a5a47bc" [
    express .user .ban .provider [.«短期频繁小额取消拒收或开X会员后要求退卡等»]
      { required := [.«违反诚信», .«影响门店运力及管理秩序»] }] (sources := [315])

-- 索取 · 用户不得恶意借瑕疵索取不当利益
def paragraph_561 : Clause :=
  clause 561 "2.2.3" "728aa35bc9f4a468" [
    express .user .ban .provider [.«恶意借瑕疵索取不当利益»]] (sources := [315])

-- 评论 · 用户不得批量发布低质无效内容干扰秩序、故意虚假夸大恶评损害品牌、发布任何广告
def paragraph_603 : Clause :=
  clause 603 "2.2.4" "cb23cf23ae51496b" [
    express .user .ban .provider [.«批量发布低质无效内容干扰秩序», .«故意虚假夸大恶评损害品牌», .«发布任何广告»]] (sources := [315])

-- 退卡 · 为免费取得开续卡权益或其他不当利益且违反X会员服务协议时，用户不得开通X会员后要求退卡
def paragraph_694 : Clause :=
  clause 694 "2.2.5" "ca03f9a944709cb0" [
    express .user .ban .provider [.«开通X会员后要求退卡»]
      { required := [.«为免费取得开续卡权益或其他不当利益», .«违反X会员服务协议»] }] (sources := [315])
    (needs := ["X会员服务协议"])

-- 差价 · 为营利且扰乱经营秩序及价格体系时，用户不得利用X会员权益购买后转售等滥用
def paragraph_751 : Clause :=
  clause 751 "2.2.6" "683a46e711b05d6f" [
    express .user .ban .provider [.«利用X会员权益购买后转售等滥用»]
      { required := [.«为营利», .«扰乱经营秩序及价格体系»] }] (sources := [315])

-- 不当技术 · 用户不得用外挂漏洞等不正当技术获利
def paragraph_820 : Clause :=
  clause 820 "2.2.7" "907c03cc9590b453" [
    express .user .ban .provider [.«用外挂漏洞等不正当技术获利»]] (sources := [315])

-- 其他 · 用户不得其他经合理审慎判断有恶意的行为
def paragraph_859 : Clause :=
  clause 859 "2.2.8" "923926cb0ec506eb" [
    express .user .ban .provider [.«其他经合理审慎判断有恶意的行为»]] (sources := [315])

-- 产权 · 盒马或关联方享有知识产权的内容时，用户不得使用出租出借复制修改链接转载汇编发表出版镜像等
def paragraph_888 : Clause :=
  clause 888 "2.3" "59977c2e9d806aa4" [
    express .user .ban .provider [.«使用出租出借复制修改链接转载汇编发表出版镜像等»]
      { required := [.«盒马或关联方享有知识产权的内容»] }] (sources := [170])

-- 侵权 · 用户不得发布侵犯个人信息著作权商标等权益的内容
def paragraph_955 : Clause :=
  clause 955 "2.4" "7d8a70844e3deb86" [
    express .user .ban .provider [.«发布侵犯个人信息著作权商标等权益的内容»]] (sources := [170])

-- 违法信息 · 违反宪法原则或煽动破坏实施或危害国家安全泄密颠覆分裂或损害国家荣誉利益或侵害英烈或恐怖极端主义或民族仇恨歧视破坏团结或违法宗教邪教封建迷信或谣言扰乱经济社会秩序或淫秽色情暴力教唆犯罪或侮辱诽谤侵害名誉隐私等或侵害未成年人权益或其他依法禁止时，用户不得制作传输或发表违法信息
def paragraph_995 : Clause :=
  clause 995 "2.5" "8b697549d592e9e2" [
    express .user .ban .provider [.«制作传输或发表违法信息»]
      { alternatives := [.«违反宪法原则或煽动破坏实施», .«危害国家安全泄密颠覆分裂», .«损害国家荣誉利益», .«侵害英烈», .«恐怖极端主义», .«民族仇恨歧视破坏团结», .«违法宗教邪教封建迷信», .«谣言扰乱经济社会秩序», .«淫秽色情暴力教唆犯罪», .«侮辱诽谤侵害名誉隐私等», .«侵害未成年人权益», .«其他依法禁止»] }] (sources := [170])

-- 其他 · 用户不得违反法律法规会员协议X会员约定本规范或公序诚信的其他行为
def paragraph_1296 : Clause :=
  clause 1296 "2.6" "cc47a0b53920d0ac" [
    express .user .ban .provider [.«违反法律法规会员协议X会员约定本规范或公序诚信的其他行为»]] (sources := [170])
    (needs := ["盒马会员服务协议@AHE", "X会员服务协议"])

-- 处置 · 将合理理由作为末项限定或全部来源的共同门槛分别读
def paragraph_1364 : Clause :=
  clause 1364 "3.1" "128cd09cfceb4587" [
    express .provider .power .user [.«免预告删除屏蔽内容或关单限制交易权益», .«暂停终止或限期开通X会员», .«按情节警告限用封禁或注销»]
      { required := [.«有合理理由相信违反会员协议或规范»],
        alternatives := [.«收到他人举报或投诉», .«合理审慎排查发现消费维权等异常»] } (reading := .violationRequired),
    express .provider .power .user [.«免预告删除屏蔽内容或关单限制交易权益», .«暂停终止或限期开通X会员», .«按情节警告限用封禁或注销»]
      { required := [.«收到他人举报或投诉»] } (reading := .reportSuffices),
    express .provider .power .user [.«免预告删除屏蔽内容或关单限制交易权益», .«暂停终止或限期开通X会员», .«按情节警告限用封禁或注销»]
      { required := [.«合理审慎排查发现消费维权等异常», .«有合理理由相信违反会员协议或规范»] } (reading := .reportSuffices)]
    (needs := ["盒马会员服务协议@AHE", "X会员服务协议"])

-- 责任 · 违反法律或会员及X会员约定或本规范时，平台有权依合理判断采取适当法律行动并依法保存报告
def paragraph_1575 : Clause :=
  clause 1575 "3.2" "4b5d8db29972a41c" [
    express .provider .power .user [.«依合理判断采取适当法律行动并依法保存报告»] { required := [.«违反法律或会员及X会员约定或本规范»] },
    express .user .liability .provider [.«独立承担由此产生的法律责任»]
      { required := [.«违反法律或会员及X会员约定或本规范»] }]
    (needs := ["盒马会员服务协议@AHE", "X会员相关服务协议"])

-- 索赔 · 违反协议规范等引发第三方主张时，用户承担的责任为独立承担索赔要求损失
def paragraph_1676 : Clause :=
  clause 1676 "3.3" "2134b270b11dc92f" [
    express .user .liability .provider [.«独立承担索赔要求损失»] { required := [.«违反协议规范等引发第三方主张»] },
    express .user .liability .provider [.«赔偿盒马损失»]
      { required := [.«违反协议规范等引发第三方主张», .«致盒马损失»] }]
    (needs := ["盒马会员服务协议@AHE", "X会员服务协议及相关条款"])

-- 日期 · 双方对应的效果为经法定程序生效
def paragraph_1777 : Clause :=
  clause 1777 "3.3@1777" "d016e4f061c71428" [
    express .parties .effect .provider [.«经法定程序生效»]]

def agreement : Agreement where
  version := "alibaba-hema-conduct-cn-3672f1fcccdfbc7a"
  operator := "盒马（补充规范未独立列明签约公司）"
  clauses := [
    paragraph_34, paragraph_117, paragraph_170, paragraph_240,
    paragraph_315, paragraph_384, paragraph_487, paragraph_561,
    paragraph_603, paragraph_694, paragraph_751, paragraph_820,
    paragraph_859, paragraph_888, paragraph_955, paragraph_995,
    paragraph_1296, paragraph_1364, paragraph_1575, paragraph_1676,
    paragraph_1777]

end Lean4Terms.Corporations.Alibaba.Hema.CN.Conduct.Observed20261219H3672f1fc
