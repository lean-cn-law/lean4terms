import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.LegalStatement.Effective20261007H49eebbcc

open Lean4Terms.Agreements

-- 归属 · 排除平台另行声明时，相关主体对应的效果为集团关联方享有官方产品技术软件数据信息各项权利
def paragraph_38 : Clause :=
  clause 38 "@38" "aa20bb5c1aa4ea65" [
    express .group .effect .provider [.«集团关联方享有官方产品技术软件数据信息各项权利»] { excluded := [.«平台另行声明»] },
    express .anyone .duty .provider [.«使用前取得集团关联方许可»] { required := [.«有使用需要»] },
    express .anyone .possibility .provider [.«侵权»] { required := [.«未经许可擅用»] },
    express .group .effect .provider [.«追究侵权法律责任»] { required := [.«侵权»] }]

-- 限制 · 排除服务提供者或关联方许可时，任何人不得扫描探测网站系统、自动化模拟等擅取使用内容
def paragraph_284 : Clause :=
  clause 284 "@284" "fe6997f13bade4b6" [
    express .anyone .ban .provider [.«扫描探测网站系统», .«自动化模拟等擅取使用内容»]
      { excluded := [.«服务提供者或关联方许可»] } (ways := [.direct, .authorize, .assist])]

-- 访问 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用或操作平台产品服务
def paragraph_450 : Clause :=
  clause 450 "@450" "c9eae3de3c61292d" [
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«隐匿伪装身份或授权», .«规避突破安全校验措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制风险处置并追责索赔»] { required := [.«漠视违反访问规则»] }]

-- 用户信息 · 自行上传，排除另有明确约定时，用户承担的责任为第三方店铺商品自传信息相应法律责任
def paragraph_828 : Clause :=
  clause 828 "@828" "dbe03b3739c2431d" [
    express .user .liability .provider [.«第三方店铺商品自传信息相应法律责任»]
      { required := [.«自行上传»],
        excluded := [.«另有明确约定»] },
    express .provider .duty .user [.«在相关协议或法律文本明确»] { required := [.«另有约定»] }]

-- 转载 · 平台对应的效果为仅传递不表赞同核实
def paragraph_986 : Clause :=
  clause 986 "@986" "e8e5e8d7fa006ccd" [
    express .provider .effect .user [.«仅传递不表赞同核实»],
    express .anyone .permission .provider [.«指定渠道反馈投诉»]
      { alternatives := [.«转载虚假», .«涉嫌侵犯本人合法权益»] },
    express .provider .duty .user [.«及时核实依法处理»] { required := [.«收到相应反馈投诉»] }]

-- 知识产权 · 权利人认为侵权时，任何人可经阿里知识产权保护平台投诉
def paragraph_1126 : Clause :=
  clause 1126 "@1126" "649c57dfb3192c52" [
    express .anyone .permission .provider [.«经阿里知识产权保护平台投诉»] { required := [.«权利人认为侵权»] },
    express .provider .duty .user [.«依法依规及时处理»]
      { required := [.«收到权利人合格通知»] }]
    (needs := ["知识产权保护平台规则"])

-- 天猫 · 另列天猫声明
def paragraph_1285 : Clause :=
  clause 1285 "@1285" "0ea7b3a6eaae38ab" [] (needs := ["天猫法律声明"]) (reason := "另列天猫声明")

-- 飞猪 · 另列飞猪声明
def paragraph_1294 : Clause :=
  clause 1294 "@1294" "ee3db900ff561af0" [] (needs := ["飞猪法律声明"]) (reason := "另列飞猪声明")

-- 闲鱼 · 另列社区声明
def paragraph_1303 : Clause :=
  clause 1303 "@1303" "0286b08c2170d11e" [] (needs := ["闲鱼社区法律声明"]) (reason := "另列社区声明")

def agreement : Agreement where
  version := "alibaba-taobao-legalstatement-cn-49eebbcc1b586217"
  operator := "淘宝网服务提供者，权利人依声明分别包括阿里巴巴集团及关联公司"
  clauses := [
    paragraph_38, paragraph_284, paragraph_450, paragraph_828,
    paragraph_986, paragraph_1126, paragraph_1285, paragraph_1294,
    paragraph_1303]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.LegalStatement.Effective20261007H49eebbcc
