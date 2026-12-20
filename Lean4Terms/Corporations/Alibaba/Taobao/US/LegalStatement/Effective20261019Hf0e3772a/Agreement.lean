import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.US.LegalStatement.Effective20261019Hf0e3772a

open Lean4Terms.Agreements

-- 官方内容 · 排除淘宝另有声明时，相关主体对应的效果为官方发布产品技术软件程序数据等权利归集团或关联方
def paragraph_137 : Clause :=
  clause 137 "@137" "be79036072148810" [
    express .group .effect .provider [.«官方发布产品技术软件程序数据等权利归集团或关联方»] { excluded := [.«淘宝另有声明»] },
    express .anyone .possibility .provider [.«对前述权利构成侵害»] { required := [.«未经允许使用官方内容»] },
    express .provider .duty .user [.«追究侵权人责任»] { required := [.«使用官方内容构成侵权»] },
    express .anyone .duty .group [.«事先征得集团或关联方允许»] { required := [.«拟使用官方内容»] }]

-- 正常运行 · 排除服务方或关联方许可时，任何人不得扫描或探测平台系统、获取或使用站内内容
def paragraph_933 : Clause :=
  clause 933 "@933" "22f7e92bd09b37c6" [
    express .anyone .ban .provider [.«扫描或探测平台系统», .«获取或使用站内内容»]
      { excluded := [.«服务方或关联方许可»] } (ways := [.direct, .authorize, .assist])]

-- 自动化 · 通用条款与代理专门要求分别核对
def paragraph_1585 : Clause :=
  clause 1585 "@1585" "121c9b1569e2b3ad" [
    express .external .ban .provider [.«访问使用操作相关产品或服务»]
      { required := [.«属第三方代理或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问使用操作相关产品或服务»]
      { required := [.«属第三方代理或自动化程序»],
        excluded := [.«完成必要安全及合规评估»] },
    express .external .ban .provider [.«隐瞒虚报身份或授权状态», .«规避验证或安全措施»]
      { required := [.«属第三方代理或自动化程序»] },
    express .external .duty .provider [.«如实配合验证»] { required := [.«属第三方代理或自动化程序», .«触发验证»] },
    express .provider .power .external [.«依法依约限制及风控», .«追责及索赔»]
      { required := [.«违反上述要求»] }]
    (needs := ["适用法", "平台协议及规则"])

-- 用户与转载 · 排除服务方另有规定时，用户对应的效果为用户自行上传店铺商品信息
def paragraph_3264 : Clause :=
  clause 3264 "@3264" "7d6b3c192cd3106a" [
    express .user .effect .provider [.«用户自行上传店铺商品信息»] { excluded := [.«服务方另有规定»] },
    express .user .liability .provider [.«对其提供上传信息依法负责»] { required := [.«提供上传信息»] },
    express .provider .duty .user [.«以协议或其他法律文件列明»] { required := [.«服务方另有规定»] },
    express .provider .effect .user [.«转载不代表采纳观点或已核实真实性»] { required := [.«转载作品»] },
    express .anyone .permission .provider [.«经指定渠道反馈或投诉»]
      { alternatives := [.«发现虚假信息», .«疑似侵犯己方权益»] },
    express .provider .duty .anyone [.«及时核实并依法处理»] { required := [.«收到反馈或投诉»] }]

-- 知识产权 · 权利人且认为平台内容侵权时，任何人可经阿里知识产权保护平台投诉
def paragraph_4468 : Clause :=
  clause 4468 "@4468" "7b179186ba71f9ea" [
    express .anyone .permission .provider [.«经阿里知识产权保护平台投诉»] { required := [.«权利人», .«认为平台内容侵权»] },
    express .provider .duty .anyone [.«依法依规及时处理»]
      { required := [.«收到权利人合格通知»] }]
    (needs := ["阿里知识产权保护平台", "淘宝平台规则"])

def agreement : Agreement where
  version := "alibaba-taobao-legalstatement-us-f0e3772ab29db8d2"
  operator := "淘宝服务提供者及相关权利人，第三方自动化主体与本人分开"
  clauses := [
    paragraph_137, paragraph_933, paragraph_1585, paragraph_3264,
    paragraph_4468]

end Lean4Terms.Corporations.Alibaba.Taobao.US.LegalStatement.Effective20261019Hf0e3772a
