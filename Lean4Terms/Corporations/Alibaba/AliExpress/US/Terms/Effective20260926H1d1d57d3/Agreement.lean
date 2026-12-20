import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_159 : Clause :=
  clause 159 "@159" "24892dcd9d5c15ec" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 范围 · 双方对应的效果为涵盖速卖通网站子域俄站天猫俄站移动应用等门户
def paragraph_209 : Clause :=
  clause 209 "@209" "15876704174ecde3" [
    express .parties .effect .provider [.«涵盖速卖通网站子域俄站天猫俄站移动应用等门户»]]

-- 相对方 · 双方对应的效果为与第二条所定主体缔结约束性协议
def paragraph_870 : Clause :=
  clause 870 "@870" "0a20d7f654128633" [
    express .parties .effect .provider [.«与第二条所定主体缔结约束性协议»]]

-- 韩国 · 来自韩国时，用户被建议参阅韩国使用条款
def paragraph_1154 : Clause :=
  clause 1154 "@1154" "10c32f57fd5a5f71" [
    express .user .advice .provider [.«参阅韩国使用条款»] { required := [.«来自韩国»] }] (needs := ["韩国使用条款"])

-- 并入 · 双方对应的效果为网站与服务含软件产品电子平台受本文隐私上架及其他规则约束
def paragraph_1332 : Clause :=
  clause 1332 "1.1" "e91f00735eca46b0" [
    express .parties .effect .provider [.«网站与服务含软件产品电子平台受本文隐私上架及其他规则约束»],
    express .user .effect .provider [.«接受条款并受约束»] { required := [.«访问并使用网站或服务»] },
    express .user .ban .provider [.«访问使用网站服务»]
      { required := [.«不接受全部条款»] }]
    (needs := ["速卖通隐私政策@AAP", "产品上架政策", "其他网站规则"])

-- 资格 · 下列任一情形排除接受与使用
def paragraph_2178 : Clause :=
  clause 2178 "1.2" "0506dc2d69e607f0" [] (reason := "下列任一情形排除接受与使用")

-- 年龄 · 未达订约法龄时，用户不得访问使用网站服务、接受条款
def paragraph_2266 : Clause :=
  clause 2266 "1.2.(a)" "4058642ea3881516" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [2178])

-- 法限 · 香港居住地访问地等法律不许接收服务时，用户不得访问使用网站服务、接受条款
def paragraph_2346 : Clause :=
  clause 2346 "1.2.(b)" "027244996f8ab202" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«香港居住地访问地等法律不许接收服务»] }] (sources := [2178])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_2567 : Clause :=
  clause 2567 "1.3" "a1df7defc4ac01a4" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] }]

-- 译文 · 平台提供译文时，双方适用顺序为使用访问以英文为准
def paragraph_2806 : Clause :=
  clause 2806 "1.4" "ef035f55242d7524" [
    express .parties .priority .provider [.«使用访问以英文为准»]
      { required := [.«平台提供译文»] }
      (takesPriority := ["英文使用条款"])]
    (needs := ["英文使用条款"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_3078 : Clause :=
  clause 3078 "1.5" "704e954f603192fc" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议"])

-- 修改 · 排除授权人员书面修改时，双方不得其他方式更改条款
def paragraph_3514 : Clause :=
  clause 3514 "1.6" "b292163680dd43ed" [
    express .parties .ban .provider [.«其他方式更改条款»] { excluded := [.«授权人员书面修改»] }]

-- 大陆 · 来自中国大陆，排除俄等指定地区用户时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_3645 : Clause :=
  clause 3645 "2.1" "33b53de44187135b" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»]
      { required := [.«来自中国大陆»],
        excluded := [.«俄等指定地区用户»] }]

-- 美国 · 买家访客所用国名原作 Unites，分字面与上下文两种读法，卖家句拼写不同
def paragraph_3785 : Clause :=
  clause 3785 "2.1@3785" "69a1ca1056726f1a" [
    express .parties .effect .provider [.«速卖通One签约»]
      { required := [.«原文Unites所指地区»],
        excluded := [.«俄等指定地区用户»],
        alternatives := [.«买方», .«访客»] } (reading := .expressUSLiteral),
    express .parties .effect .provider [.«速卖通One签约»]
      { required := [.«来自美国»],
        excluded := [.«俄等指定地区用户»],
        alternatives := [.«买方», .«访客»] } (reading := .expressUSContext),
    express .parties .effect .provider [.«速卖通美国公司签约»]
      { required := [.«来自美国», .«卖方»],
        excluded := [.«俄等指定地区用户»] }]

-- 其他 · 其他地区，排除来自中国大陆或来自美国或来自韩国或俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_4106 : Clause :=
  clause 4106 "2.1@4106" "e7bc7911a1e88960" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«其他地区»],
        excluded := [.«来自中国大陆», .«来自美国», .«来自韩国», .«俄等指定地区用户»] },
    express .provider .permission .user [.«委托关联方部分服务»]]

-- 地域 · 居住或从俄及所列十国访问使用时覆盖本款其他分配
def paragraph_4582 : Clause :=
  clause 4582 "2.1@4582" "f1d7ec757d441007" [
    express .parties .priority .provider [.«CIS控股签约优先»]
      { required := [.«俄等指定地区用户»] }
      (takesPriority := ["使用条款2.1地域例外"]),
    express .parties .effect .provider [.«CIS控股签约»]
      { required := [.«俄等指定地区用户»] }]
    (needs := ["使用条款2.1地域例外"])

-- 注册 · 使用指定服务时，用户应先注册会员
def paragraph_5134 : Clause :=
  clause 5134 "2.2" "cd3dd2c3aeef3f4f" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«不预告限付费者或另设条件»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_5474 : Clause :=
  clause 5474 "2.3" "03b1ad81ed04ec2a" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»],
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 排除俄等指定地区用户时，平台有权无须预告推出调整升级设限暂停或停止
def paragraph_5962 : Clause :=
  clause 5962 "2.4" "649d7ffd93c5bd41" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»] { excluded := [.«俄等指定地区用户»] },
    express .group .power .user [.«无须预告推出调整升级设限暂停或停止»] { required := [.«俄等指定地区用户»] },
    express .provider .ban .user [.«实质不利影响付费享用»]
      { required := [.«付费服务»],
        excluded := [.«俄等指定地区用户»] },
    express .group .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务», .«俄等指定地区用户»] }]

-- 关联 · 相关主体可能代表平台提供部分服务
def paragraph_6727 : Clause :=
  clause 6727 "2.5" "ff8ad4c25b91618d" [
    express .group .possibility .user [.«代表平台提供部分服务»]]

-- 推广 · 下列各项界定推广服务
def paragraph_6839 : Clause :=
  clause 6839 "2.6" "8f067fcb2bab21e9" [] (reason := "下列各项界定推广服务")

-- 排位 · 双方对应的效果为推广含置顶和赞助展示
def paragraph_6936 : Clause :=
  clause 6936 "2.6.(a)" "6d1e6c85c82fc8ba" [
    express .parties .effect .provider [.«推广含置顶和赞助展示»]] (sources := [6839])

-- 渠道 · 双方对应的效果为推广含自营第三方渠道直接间接支持用户业务品牌内容及衍生品
def paragraph_6975 : Clause :=
  clause 6975 "2.6.(b)" "3409fb17599926f3" [
    express .parties .effect .provider [.«推广含自营第三方渠道直接间接支持用户业务品牌内容及衍生品»]] (sources := [6839])

-- 扩展 · 双方对应的效果为推广含平台后续公告服务
def paragraph_7556 : Clause :=
  clause 7556 "2.6.(c)" "7d97e125b8061e0a" [
    express .parties .effect .provider [.«推广含平台后续公告服务»]] (sources := [6839])

-- 提供 · 平台有权自行决定推广服务可用范围
def paragraph_7641 : Clause :=
  clause 7641 "2.6@7641" "0a9bd0494e6685fa" [
    express .provider .power .user [.«自行决定推广服务可用范围»]]

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_7825 : Clause :=
  clause 7825 "3.1" "9c5f587373cfa53b" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 限制 · 下两项一般限制与后文合格研究例外对读
def paragraph_8044 : Clause :=
  clause 8044 "@8044" "24f52b71945972ac" [] (reason := "下两项一般限制与后文合格研究例外对读")

-- 复制 · 排除符合法规限定研究访问时，用户不得复制下载再发布售卖分发转售服务或站内内容
def paragraph_8059 : Clause :=
  clause 8059 "(a).(a)" "2c02fbcb15b8fbc9" [
    express .user .ban .provider [.«复制下载再发布售卖分发转售服务或站内内容»]
      { excluded := [.«符合法规限定研究访问»] }] (sources := [8044])

-- 竞争 · 排除符合法规限定研究访问时，用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_8327 : Clause :=
  clause 8327 "(a).(b)" "05e17348e489dd0c" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»] { excluded := [.«符合法规限定研究访问»] },
    express .user .ban .provider [.«系统检索建库»] { excluded := [.«书面许可检索», .«符合法规限定研究访问»] },
    express .user .ban .provider [.«使用网站内容»]
      { required := [.«未明许用途»],
        excluded := [.«符合法规限定研究访问»] }] (sources := [8044])

-- 研究 · DSA第40条规定的研究者仍须两项数据条件
def paragraph_9032 : Clause :=
  clause 9032 "@9032" "9061d3b966db0816" [
    express .user .permission .provider [.«访问平台数据»]
      { required := [.«符合DSA研究者条件», .«在线界面公开可得», .«仅为欧盟系统性风险研究»] },
    express .parties .priority .provider [.«符合条件研究例外优先一般限制»]
      { required := [.«符合法规限定研究访问»] }
      (takesPriority := ["条款3.2研究例外"])]
    (needs := ["条款3.2研究例外"])

-- 可见 · 主张研究例外时，用户应限公开可得数据
def paragraph_9202 : Clause :=
  clause 9202 "(b).(i)" "00c736ac7d1d40e0" [
    express .user .duty .provider [.«限公开可得数据»] { required := [.«主张研究例外»] }] (sources := [9032])

-- 目的 · 主张研究例外时，用户应仅限依DSA第34条发现识别理解欧盟系统风险
def paragraph_9263 : Clause :=
  clause 9263 "(b).(ii)" "f5af8fe94e81097a" [
    express .user .duty .provider [.«仅限依DSA第34条发现识别理解欧盟系统风险»]
      { required := [.«主张研究例外»] }] (sources := [9032])

-- 申请 · 符合DSA研究者条件且公开但因限制不易获得时，用户可通过研究透明页申请公开难取数据
def paragraph_9453 : Clause :=
  clause 9453 "@9453" "b7c700fa258e4cde" [
    express .user .permission .provider [.«通过研究透明页申请公开难取数据»]
      { required := [.«符合DSA研究者条件», .«公开但因限制不易获得»] }]

-- 隐私 · 用户应阅读适用隐私文件
def paragraph_9814 : Clause :=
  clause 9814 "3.3" "51fbaef4f1025bb7" [
    express .user .duty .provider [.«阅读适用隐私文件»]]

-- 文件 · 双方对应的效果为个人信息保护使用适用速卖通与俄站及中国卖家隐私文件
def paragraph_9984 : Clause :=
  clause 9984 "3.3@9984" "2f487720cd16511d" [
    express .parties .effect .provider [.«个人信息保护使用适用速卖通与俄站及中国卖家隐私文件»]] (sources := [9814])
    (needs := ["速卖通隐私政策@AAP", "俄罗斯站和天猫俄站隐私政策", "中国卖家隐私政策"])

-- 卖方 · 卖方时，用户应遵守买方信息安全要求
def paragraph_10236 : Clause :=
  clause 10236 "3.3@10236" "17b635d27c7a7fc8" [
    express .user .duty .provider [.«遵守买方信息安全要求»] { required := [.«卖方»] }] (needs := ["卖家安全要求"])

-- 外站 · 平台可通过链接接口提供外站入口
def paragraph_10368 : Clause :=
  clause 10368 "3.4" "647182f4ff5d23e6" [
    express .provider .permission .user [.«通过链接接口提供外站入口»],
    express .user .advice .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«不控制监看外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_10983 : Clause :=
  clause 10983 "3.5" "c5efbc437ab5e9e2" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 评价 · 用户不得损害评价系统包括小号刷好评和无据差评
def paragraph_11198 : Clause :=
  clause 11198 "3.6" "e52d7ee87be1ef35" [
    express .user .ban .provider [.«损害评价系统包括小号刷好评和无据差评»]]

-- 授权 · 法律允许且直接间接有利平台运营服务推广或用户业务，发布展示用户内容或向平台关联方或代表提供内容时，平台可全球永久免费不可撤销多层再许可、展示传输分发复制出版编辑改编翻译衍生、移除部分含水印标记、任何现有未来媒介含第三方渠道使用
def paragraph_11476 : Clause :=
  clause 11476 "3.7" "f790a9bda02a6dfc" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«直接间接有利平台运营服务推广或用户业务»],
        alternatives := [.«发布展示用户内容», .«向平台关联方或代表提供内容»] },
    express .group .permission .user [.«同范围使用与再许可»]
      { required := [.«法律允许», .«直接间接有利平台运营服务推广或用户业务»],
        alternatives := [.«发布展示用户内容», .«向平台关联方或代表提供内容»] }]

-- 权源 · 授予内容许可时，用户应保证有权授权且内容与许可使用含衍生不侵第三方权利
def paragraph_12754 : Clause :=
  clause 12754 "3.7@12754" "66a841a12ae42d7a" [
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»]
      { required := [.«授予内容许可»] }] (sources := [11476])

-- 放弃 · 法律允许且服务相关使用时，用户对应的效果为放弃向平台关联方受让人被许可人主张内容知识产权
def paragraph_13118 : Clause :=
  clause 13118 "3.7@13118" "7102c628b0d4c151" [
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«服务相关使用»] }] (sources := [11476])

-- 数据 · 受数据保护法保护时，平台应仅依法使用保存
def paragraph_13394 : Clause :=
  clause 13394 "3.7@13394" "dbbb1e0efde26f95" [
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }] (sources := [11476])

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_13528 : Clause :=
  clause 13528 "4.1" "ceac7846e830dd3a" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»]]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_14040 : Clause :=
  clause 14040 "4.2" "ef28366c66c6195a" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] },
    express .provider .possibility .user [.«提供限储邮箱»]]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_14360 : Clause :=
  clause 14360 "4.3" "529e72838edf19d8" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 账户下活动时，用户对应的效果为视为已授权
def paragraph_15035 : Clause :=
  clause 15035 "4.4" "22370f286c9e2cca" [
    express .user .effect .provider [.«视为已授权»] { required := [.«账户下活动»] },
    express .user .effect .provider [.«视为已授权»] { required := [.«注册会员», .«使用网站服务»] }]

-- 共用 · 账户共用时，用户可能导致不可弥补损害
def paragraph_15436 : Clause :=
  clause 15436 "4.5" "781d96c22eb7875b" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 下三项均以会员身份作保证
def paragraph_16275 : Clause :=
  clause 16275 "5.1" "59b372cf1e11bffa" [] (reason := "下三项均以会员身份作保证")

-- 权限 · 注册会员时，用户应保证具备接受授权和履约权力
def paragraph_16328 : Clause :=
  clause 16328 "5.1.(a)" "c71e96ffdc69ba2c" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»] { required := [.«注册会员»] }] (sources := [16275])

-- 目的 · 注册会员时，用户应保证仅为商业目的访问使用
def paragraph_16468 : Clause :=
  clause 16468 "5.1.(b)" "2dfd08725b2fccca" [
    express .user .duty .provider [.«保证仅为商业目的访问使用»] { required := [.«注册会员»] }] (sources := [16275])

-- 地址 · 企业会员时，组织应注册地填主要营业地分支视为总机构
def paragraph_16555 : Clause :=
  clause 16555 "5.1.(c)" "9ae0539ec1516789" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业会员»] }] (sources := [16275])

-- 资料 · 注册会员时，用户应提交主体业务产品服务资料
def paragraph_16883 : Clause :=
  clause 16883 "5.2" "e69add9c275c3948" [
    express .user .duty .provider [.«提交主体业务产品服务资料»] { required := [.«注册会员»] }]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_17158 : Clause :=
  clause 17158 "5.2.(a)" "6fbcf5783987dc67" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [16883])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_17364 : Clause :=
  clause 17364 "5.2.(b)" "35b5617bee12855e" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [16883])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_17483 : Clause :=
  clause 17483 "5.3" "9c180616bdd3f3e4" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«按隐私政策与其他用户分享联系信息及使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«按隐私政策与其他用户分享联系信息及使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["隐私政策@AAP"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_17773 : Clause :=
  clause 17773 "5.4" "a4bd68849a505f48" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_17826 : Clause :=
  clause 17826 "5.4.(a)" "832b6e09f066346a" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [17773])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_17988 : Clause :=
  clause 17988 "5.4.(b)" "b1a6eeb64530128a" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [17773])

-- 销售 · 注册会员时，用户应保证有权且不侵权销售交易分销出口或要约
def paragraph_18229 : Clause :=
  clause 18229 "5.4.(c)" "0807648e2b6a79b0" [
    express .user .duty .provider [.«保证有权且不侵权销售交易分销出口或要约»]
      { required := [.«注册会员»] }] (sources := [17773])

-- 历史 · 注册会员时，用户应保证自己及相关人未被主要电商封禁移除或涉售假盗版
def paragraph_18501 : Clause :=
  clause 18501 "5.4.(d)" "6a09a34b1cb0a486" [
    express .user .duty .provider [.«保证自己及相关人未被主要电商封禁移除或涉售假盗版»]
      { required := [.«注册会员»] }] (sources := [17773])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_18696 : Clause :=
  clause 18696 "5.5" "8ad0d47a20b1292d" [] (reason := "会员提交、展示和发布的内容须满足下列条件")

-- 正面 · 发布展示提交用户内容时，用户应保证内容真实准确完整合法
def paragraph_18814 : Clause :=
  clause 18814 "5.5.(a)" "43640b54172fcb81" [
    express .user .duty .provider [.«保证内容真实准确完整合法»]
      { required := [.«发布展示提交用户内容»] }] (sources := [18696])

-- 误导 · 注册会员时，用户不得发布虚假误导欺诈内容
def paragraph_18858 : Clause :=
  clause 18858 "5.5.(b)" "5a26e5dbb6f08e15" [
    express .user .ban .provider [.«发布虚假误导欺诈内容»] { required := [.«注册会员»] }] (sources := [18696])

-- 有害 · 注册会员时，用户不得发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容
def paragraph_18901 : Clause :=
  clause 18901 "5.5.(c)" "8a88e438c26be65b" [
    express .user .ban .provider [.«发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容»]
      { required := [.«注册会员»] }] (sources := [18696])

-- 歧视 · 注册会员时，用户不得发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视
def paragraph_19060 : Clause :=
  clause 19060 "5.5.(d)" "ccea4549e5bfa224" [
    express .user .ban .provider [.«发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»]
      { required := [.«注册会员»] }] (sources := [18696])

-- 上架 · 注册会员时，用户不得内容违反上架政策条款或附加协议
def paragraph_19220 : Clause :=
  clause 19220 "5.5.(e)" "efee2e74460714d4" [
    express .user .ban .provider [.«内容违反上架政策条款或附加协议»]
      { required := [.«注册会员»] }] (sources := [18696])
    (needs := ["产品上架政策"])

-- 合规 · 注册会员时，用户不得内容违法或鼓励可能违法行为含出口消费者价格竞争广告
def paragraph_19328 : Clause :=
  clause 19328 "5.5.(f)" "c27993c9a9e80658" [
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告»]
      { required := [.«注册会员»] }] (sources := [18696])

-- 链接 · 注册会员时，用户不得直接间接链接含可能违规内容网站
def paragraph_19606 : Clause :=
  clause 19606 "5.5.(g)" "7c20ea8eca520b3a" [
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»]
      { required := [.«注册会员»] }] (sources := [18696])

-- 行为 · 以下会员行为承诺各自独立
def paragraph_19732 : Clause :=
  clause 19732 "5.6" "8d2ac89632999d43" [] (reason := "以下会员行为承诺各自独立")

-- 法规 · 注册会员时，用户应在站依法活动
def paragraph_19808 : Clause :=
  clause 19808 "5.6.(a)" "5ab7c1a1069113d2" [
    express .user .duty .provider [.«在站依法活动»] { required := [.«注册会员»] }] (sources := [19732])

-- 诚信 · 注册会员时，用户应诚信交易
def paragraph_19906 : Clause :=
  clause 19906 "5.6.(b)" "a129a6bdb8d9128a" [
    express .user .duty .otherUser [.«诚信交易»] { required := [.«注册会员»] }] (sources := [19732])

-- 协议 · 注册会员时，用户应遵守条款及附加协议
def paragraph_19990 : Clause :=
  clause 19990 "5.6.(c)" "3cc606865fb285d9" [
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] }] (sources := [19732])

-- 欺诈 · 注册会员时，用户不得借服务欺诈含销赃盗卡
def paragraph_20090 : Clause :=
  clause 20090 "5.6.(d)" "e1d150ae387a93cd" [
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] }] (sources := [19732])

-- 冒充 · 注册会员时，用户不得冒充歪曲身份或关联
def paragraph_20243 : Clause :=
  clause 20243 "5.6.(e)" "e356e00a0a1aecb1" [
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] }] (sources := [19732])

-- 骚扰 · 注册会员时，用户不得垃圾信息或钓鱼
def paragraph_20354 : Clause :=
  clause 20354 "5.6.(f)" "9cedfcbf67fa8b80" [
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] }] (sources := [19732])

-- 违法 · 注册会员时，用户不得其他违法或鼓励教唆违法
def paragraph_20394 : Clause :=
  clause 20394 "5.6.(g)" "f373e781140766d4" [
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] }] (sources := [19732])

-- 名录 · 注册会员时，用户不得试图复制利用或占有平台专有目录数据库清单
def paragraph_20603 : Clause :=
  clause 20603 "5.6.(h)" "d1fdeac937cf4d26" [
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»]
      { required := [.«注册会员»] }] (sources := [19732])

-- 危害 · 注册会员时，用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_20745 : Clause :=
  clause 20745 "5.6.(i)" "69b543ed0206d68c" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]
      { required := [.«注册会员»] }] (sources := [19732])

-- 完整 · 注册会员时，用户不得破坏数据系统网络完整性或未经授权访问
def paragraph_20966 : Clause :=
  clause 20966 "5.6.(j)" "8cf97ac9e17f4c41" [
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»]
      { required := [.«注册会员»] }] (sources := [19732])

-- 制裁 · 注册会员时，用户应保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁
def paragraph_21168 : Clause :=
  clause 21168 "5.6.(k)" "54c2fc0c85ca7930" [
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»]
      { required := [.«注册会员»] }] (sources := [19732])

-- 责任 · 注册会员时，用户不得使平台或关联方担责
def paragraph_21489 : Clause :=
  clause 21489 "5.6.(l)" "b42a8da80b29ddfb" [
    express .user .ban .provider [.«使平台或关联方担责»] { required := [.«注册会员»] }] (sources := [19732])

-- 权益 · 注册会员时，用户不得滥用或试图滥用优惠券促销折扣福利
def paragraph_21602 : Clause :=
  clause 21602 "5.6.(m)" "c5a7e40d67b9ba69" [
    express .user .ban .provider [.«滥用或试图滥用优惠券促销折扣福利»]
      { required := [.«注册会员»] }] (sources := [19732])

-- 协助 · 注册会员时，用户不得指使许可鼓励协助使第三方违反平台规则
def paragraph_21739 : Clause :=
  clause 21739 "5.6.(n)" "35061b306a1de420" [
    express .user .ban .provider [.«指使许可鼓励协助使第三方违反平台规则»]
      { required := [.«注册会员»] }] (sources := [19732])

-- 同业 · 注册会员时，用户不得借网站账户服务开展相同或类似电商市场业务
def paragraph_21893 : Clause :=
  clause 21893 "5.7" "c49d497e004ee10a" [
    express .user .ban .provider [.«借网站账户服务开展相同或类似电商市场业务»] { required := [.«注册会员»] }]

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_22062 : Clause :=
  clause 22062 "5.8" "6755c36cac8d03a4" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_22234 : Clause :=
  clause 22234 "5.8.(a)" "36b06f73a6309c24" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [22062])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_22268 : Clause :=
  clause 22268 "5.8.(b)" "7e811e25a1d5cad5" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [22062])

-- 联系 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_22380 : Clause :=
  clause 22380 "5.8.(c)" "e68ba0bbf7ccb7da" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»]
      { required := [.«提供业务推荐人»] }] (sources := [22062])

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_22671 : Clause :=
  clause 22671 "5.9" "0546e28676e4196d" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_23262 : Clause :=
  clause 23262 "5.10" "c37872ce345d0d71" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»] { required := [.«注册会员»] },
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_23987 : Clause :=
  clause 23987 "5.11" "41bc05bc64cf933b" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_24232 : Clause :=
  clause 24232 "5.12" "c11b1efcfa156a3f" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱
def paragraph_24287 : Clause :=
  clause 24287 "5.12.(a)" "6e655a1bbf1e09fb" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [24232])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_24761 : Clause :=
  clause 24761 "5.12.(b)" "46614b45c433a37f" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [24232])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的产品服务
def paragraph_24990 : Clause :=
  clause 24990 "5.12.(c)" "01b86fd665f7ee08" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的产品服务»]
      { required := [.«注册会员»] }] (sources := [24232])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_25184 : Clause :=
  clause 25184 "5.12.(d)" "bf16f274cf35c2fe" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [24232])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则含中美及安理会
def paragraph_25347 : Clause :=
  clause 25347 "5.12.(e)" "efd2fd537226e31f" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则含中美及安理会»]
      { required := [.«注册会员»] }] (sources := [24232])

-- 加州 · 适用于本人及关联方销售法定需加警示产品
def paragraph_25743 : Clause :=
  clause 25743 "5.12.(f)" "48c28e7f6ed41cf4" [] (sources := [24232]) (reason := "适用于本人及关联方销售法定需加警示产品")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_25910 : Clause :=
  clause 25910 "5.12.(a)@25910" "e841b9b75101cf83" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [25743])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_26024 : Clause :=
  clause 26024 "5.12.(b)@26024" "c5b7dcd5201b2bc7" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [25743])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_26109 : Clause :=
  clause 26109 "5.12.(c)@26109" "1fae730431c69675" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [25743])

-- 目的地 · 注册会员时，用户应保证自己关联方产品符合目的地法律及国际公约含劳工标准
def paragraph_26281 : Clause :=
  clause 26281 "5.12.(g)" "15fd66ea34520e56" [
    express .user .duty .provider [.«保证自己关联方产品符合目的地法律及国际公约含劳工标准»] { required := [.«注册会员»] },
    express .provider .power .user [.«在该市场移除或停售产品»]
      { required := [.«该市场不允许产品»] }] (sources := [24232])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_26775 : Clause :=
  clause 26775 "5.12@26775" "fdfb785aa4d733a1" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [24232])

-- 内容处置 · 合理认为内容不当时，平台有权移除修改或拒绝部分全部内容
def paragraph_27414 : Clause :=
  clause 27414 "6.1" "db3d856a319bbf7e" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»] { required := [.«合理认为内容不当»] }]

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_27619 : Clause :=
  clause 27619 "6.1.(a)" "dda30da57d955a13" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [27414])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_27669 : Clause :=
  clause 27669 "6.1.(b)" "c0394dfd093e78cf" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [27414])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_27703 : Clause :=
  clause 27703 "6.1.(c)" "0d17d360e8d4a453" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [27414])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_27768 : Clause :=
  clause 27768 "6.1.(d)" "28c0ca88d1929102" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [27414])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_27806 : Clause :=
  clause 27806 "6.1.(e)" "9d0da27d44afecfd" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [27414])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_27903 : Clause :=
  clause 27903 "6.1.(f)" "13407463838374ad" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [27414])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_27977 : Clause :=
  clause 27977 "6.2" "9d81f7541cfba6e0" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_28236 : Clause :=
  clause 28236 "6.2.(a)" "1cdccb79c3e73050" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [27977])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_28507 : Clause :=
  clause 28507 "6.2.(b)" "8e52e803f4ccb77b" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27977])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制上架及内容数量
def paragraph_28636 : Clause :=
  clause 28636 "6.2.(c)" "d7a019ee6276574e" [
    express .provider .power .user [.«移除或限制上架及内容数量»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27977])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_28856 : Clause :=
  clause 28856 "6.2.(d)" "afdc463473e1868a" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27977])

-- 订单 · 会员违约或有合理理由认为会员违约时，平台有权取消或关闭会员订单
def paragraph_29019 : Clause :=
  clause 29019 "6.2.(e)" "f1dd127a2eb9703f" [
    express .provider .power .user [.«取消或关闭会员订单»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27977])

-- 优惠 · 会员违约或有合理理由认为会员违约时，平台有权限停取消福利或拒绝暂停撤销取消扣留作废促销
def paragraph_29077 : Clause :=
  clause 29077 "6.2.(f)" "5eedda69155e6885" [
    express .provider .power .user [.«限停取消福利或拒绝暂停撤销取消扣留作废促销»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27977])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_29294 : Clause :=
  clause 29294 "6.2.(g)" "4d26eb1e383beece" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27977])

-- 保留 · 按6条2款处分且依法享有消费者权利时，平台不得妨碍限制行使法定消费者权利
def paragraph_29428 : Clause :=
  clause 29428 "6.2@29428" "af30d15c96980a64" [
    express .provider .ban .user [.«妨碍限制行使法定消费者权利»]
      { required := [.«按6条2款处分», .«依法享有消费者权利»] }] (sources := [27977])

-- 认定 · 下列情形视为违约，未穷尽
def paragraph_29661 : Clause :=
  clause 29661 "6.3" "fbd198df2114cd99" [] (reason := "下列情形视为违约，未穷尽")

-- 履约 · 第三方投诉索赔且合理认为故意或实质不履约含收款未交或重大不符时，用户对应的效果为视为会员违约
def paragraph_29829 : Clause :=
  clause 29829 "6.3.(a)" "be300049e0cfc925" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«第三方投诉索赔», .«合理认为故意或实质不履约含收款未交或重大不符»] }] (sources := [29661])

-- 盗卡 · 合理怀疑盗卡或用虚假误导资料交易时，用户对应的效果为视为会员违约
def paragraph_30379 : Clause :=
  clause 30379 "6.3.(b)" "c3baef31fb105d99" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«合理怀疑盗卡或用虚假误导资料交易»] }] (sources := [29661])

-- 信息 · 合理怀疑信息过期不全不实不准误导时，用户对应的效果为视为会员违约
def paragraph_30561 : Clause :=
  clause 30561 "6.3.(c)" "0e77da801a10c3b8" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«合理怀疑信息过期不全不实不准误导»] }] (sources := [29661])

-- 退货 · 合理怀疑退款退货欺诈滥用时，用户对应的效果为视为会员违约
def paragraph_30726 : Clause :=
  clause 30726 "6.3.(d)" "26dd93c200d2a9ae" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«合理怀疑退款退货欺诈滥用»] }] (sources := [29661])
    (needs := ["退货退款政策"])

-- 协助 · 合理怀疑尝试或促成他人退货退款欺诈滥用时，用户对应的效果为视为会员违约
def paragraph_30994 : Clause :=
  clause 30994 "6.3.(e)" "8e4ba3ecd0404167" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«合理怀疑尝试或促成他人退货退款欺诈滥用»] }] (sources := [29661])

-- 异常 · 发现或合理怀疑自动活动或发现或合理怀疑非普通消费购买模式或发现或合理怀疑欺诈套利或违规时，用户对应的效果为视为会员违约
def paragraph_31344 : Clause :=
  clause 31344 "6.3.(f)" "1d784fbe528350f6" [
    express .user .effect .provider [.«视为会员违约»]
      { alternatives := [.«发现或合理怀疑自动活动», .«发现或合理怀疑非普通消费购买模式», .«发现或合理怀疑欺诈套利或违规»] }] (sources := [29661])

-- 损失 · 平台认为可能致自身关联方或其他用户财产损失或法律责任时，用户对应的效果为视为会员违约
def paragraph_31657 : Clause :=
  clause 31657 "6.3.(g)" "0aa1384b81ddacb7" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«平台认为可能致自身关联方或其他用户财产损失或法律责任»] }] (sources := [29661])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_31811 : Clause :=
  clause 31811 "6.4" "2de39b9ad15cdd29" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止网站服务
def paragraph_32633 : Clause :=
  clause 32633 "6.5" "aefe4bad261761b1" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止网站服务»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 抗辩 · 实际违约或被指违约时，用户应赔偿抗辩使平台关联方人员免责含法律费用
def paragraph_33240 : Clause :=
  clause 33240 "6.6" "f76218dab1fc637f" [
    express .user .duty .provider [.«赔偿抗辩使平台关联方人员免责含法律费用»] { alternatives := [.«实际违约», .«被指违约»] },
    express .provider .power .user [.«自选律师控制抗辩解决»] { alternatives := [.«实际违约», .«被指违约»] }]

-- 内容 · 平台声明免于承担传输用户内容等材料
def paragraph_33708 : Clause :=
  clause 33708 "6.7" "54cc4882f86c3fca" [
    express .provider .disclaimer .user [.«传输用户内容等材料»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] },
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 交易 · 平台对应的效果为提供买卖信息平台及会员下单缔约履约平台、不代表具体买卖方不控制标的
def paragraph_34415 : Clause :=
  clause 34415 "7.1" "eb0a521ca131200b" [
    express .provider .effect .user [.«提供买卖信息平台及会员下单缔约履约平台», .«不代表具体买卖方不控制标的»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»],
    express .parties .effect .provider [.«会员线上交易受交易服务协议约束»]] (needs := ["交易服务协议@AAT"])

-- 核实 · 平台对应的效果为部分核实付费注册信息但不确认每人身份
def paragraph_35235 : Clause :=
  clause 35235 "7.2" "d84b01b3811925f6" [
    express .provider .effect .user [.«部分核实付费注册信息但不确认每人身份»],
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 买方或卖方时，用户承担的责任为交易及标的后续活动全部风险
def paragraph_35813 : Clause :=
  clause 35813 "7.3" "d259230894aef517" [
    express .user .liability .provider [.«交易及标的后续活动全部风险»] { alternatives := [.«买方», .«卖方»] }]

-- 示例 · 双方对应的效果为交易风险含欺诈质量履约费用运输侵权抗辩及索赔
def paragraph_36280 : Clause :=
  clause 36280 "7.3@36280" "48efdfdc59c49596" [
    express .parties .effect .provider [.«交易风险含欺诈质量履约费用运输侵权抗辩及索赔»]] (sources := [35813])

-- 损害 · 双方对应的效果为交易风险含消费者最终用户等使用受损索赔
def paragraph_37205 : Clause :=
  clause 37205 "7.3@37205" "596bfa660e93e6fc" [
    express .parties .effect .provider [.«交易风险含消费者最终用户等使用受损索赔»]] (sources := [35813])

-- 定义 · 前述各项合称交易风险
def paragraph_37451 : Clause :=
  clause 37451 "7.3@37451" "a8337a5d32ad706e" [] (sources := [35813, 36280, 37205]) (reason := "前述各项合称交易风险")

-- 免责 · 平台声明免于承担交易风险相关损失费用及经营中断
def paragraph_37518 : Clause :=
  clause 37518 "7.3@37518" "c2096ad0e02889fc" [
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»]] (sources := [37451])

-- 条件 · 买方或卖方时，用户应自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束
def paragraph_37750 : Clause :=
  clause 37750 "7.4" "96ee32b6ee5e3741" [
    express .user .duty .otherUser [.«自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束»]
      { alternatives := [.«买方», .«卖方»] }]
    (needs := ["交易服务协议3.2@AAT"])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_38261 : Clause :=
  clause 38261 "7.5" "b6425c77473c903e" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_38726 : Clause :=
  clause 38726 "7.6" "2fe8ff3f050e4c48" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 现状 · 平台对应的效果为按现状可用含瑕疵提供
def paragraph_39186 : Clause :=
  clause 39186 "8.1" "42eb888538092be0" [
    express .provider .effect .user [.«按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_39701 : Clause :=
  clause 39701 "8.2" "e4abf23bbd72c1ed" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_40338 : Clause :=
  clause 40338 "8.3" "80e1076ceb93ed23" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_40822 : Clause :=
  clause 40822 "8.4" "859c13e5555851e3" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 赔偿 · 访问使用及推广引致损失请求或违反包括第五条在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_41104 : Clause :=
  clause 41104 "8.5" "e3d8e3970847a555" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用及推广引致损失请求», .«违反包括第五条在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息产品主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_42115 : Clause :=
  clause 42115 "8.6" "5f179ff46926957f" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息产品主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_43100 : Clause :=
  clause 43100 "8.7" "ab70ce5c9e50b4a4" [] (reason := "以下损害含直接、间接、惩罚性、利润、营业及信息损失等")

-- 使用 · 使用服务网站或无法使用服务网站时，平台声明免于承担所列各类损害
def paragraph_43478 : Clause :=
  clause 43478 "8.7.(a)" "4aecc91e41195782" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«使用服务网站», .«无法使用服务网站»] }] (sources := [43100])

-- 瑕疵 · 用户或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_43537 : Clause :=
  clause 43537 "8.7.(b)" "f875672d6b71616f" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«用户或第三方提供商品样本数据服务缺陷»] }] (sources := [43100])

-- 权利 · 侵犯第三方权利或相关权利主张或抗辩赔偿请求时，平台声明免于承担所列各类损害
def paragraph_43691 : Clause :=
  clause 43691 "8.7.(c)" "d02b7e1f7aa39c91" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] }] (sources := [43100])

-- 数据 · 第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_44163 : Clause :=
  clause 44163 "8.7.(d)" "e9fdc8c043ac6fff" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«第三方擅访数据隐私»] }] (sources := [43100])

-- 言行 · 用户言行时，平台声明免于承担所列各类损害
def paragraph_44248 : Clause :=
  clause 44248 "8.7.(e)" "3e63d68c12607970" [
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] }] (sources := [43100])

-- 其他 · 其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_44315 : Clause :=
  clause 44315 "8.7.(f)" "607ef8adb1eedbdf" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«其他网站服务相关事含过失»] }] (sources := [43100])

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_44405 : Clause :=
  clause 44405 "8.8" "461f79d9c8dfcb60" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["使用条款8.8"])]
    (needs := ["使用条款8.8"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_44743 : Clause :=
  clause 44743 "8.8.(a)" "adcb7ac08c94df13" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [44405])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_44893 : Clause :=
  clause 44893 "8.8.(b)" "7512d0da01eeca12" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [44405])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_45260 : Clause :=
  clause 45260 "8.9" "4aae389860476dd8" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_45538 : Clause :=
  clause 45538 "@45538" "22c9263d3e8c7392" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_45763 : Clause :=
  clause 45763 "9.(a)" "9a50899336b55a38" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [45538])

-- 通讯 · 通信终端设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_45801 : Clause :=
  clause 45801 "9.(b)" "054c46da0414cd3c" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信终端设备故障致无法传输»] }] (sources := [45538])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_45909 : Clause :=
  clause 45909 "9.(c)" "47548168944c2062" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [45538])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_46363 : Clause :=
  clause 46363 "9.(d)" "bdf68e752e8db8ef" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停迟延或故障»] }] (sources := [45538])

-- 归属 · 平台对应的效果为网站内容由平台所有或合法许可、平台关联方或许可人保留所有权知识产权商业秘密与剩余权利
def paragraph_46924 : Clause :=
  clause 46924 "10.1" "231e2fc28940585a" [
    express .provider .effect .user [.«网站内容由平台所有或合法许可», .«平台关联方或许可人保留所有权知识产权商业秘密与剩余权利»]]

-- 标识 · 双方对应的效果为阿里及速卖通标识归集团且指定地区速卖通标识归CIS并获许可用天猫
def paragraph_47445 : Clause :=
  clause 47445 "10.2" "db62353722ec99c2" [
    express .parties .effect .provider [.«阿里及速卖通标识归集团且指定地区速卖通标识归CIS并获许可用天猫»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 第三方 · 平台可能引入第三方核验等服务
def paragraph_48063 : Clause :=
  clause 48063 "10.3" "57026ba31ab41443" [
    express .provider .possibility .user [.«引入第三方核验等服务»],
    express .user .ban .provider [.«使用其商标服务标志标识»] { excluded := [.«第三方事前书面批准»] }]

-- 衍生 · 法律允许且平台或关联方依约用用户内容创作衍生时，平台对应的效果为享有衍生作品全部权益
def paragraph_48368 : Clause :=
  clause 48368 "10.4" "3347c3a6ee4614a0" [
    express .provider .effect .user [.«享有衍生作品全部权益»] { required := [.«法律允许», .«平台或关联方依约用用户内容创作衍生»] },
    express .provider .permission .user [.«自由转让许可授予第三方或关联方»]
      { required := [.«法律允许», .«平台或关联方依约用用户内容创作衍生»] }]

-- 发送 · 向平台法律通知，排除CIS收件时，用户应书面面交快递或挂号寄香港指定法务地址
def paragraph_48728 : Clause :=
  clause 48728 "11.1" "4583e1d84343ba5f" [
    express .user .duty .provider [.«书面面交快递或挂号寄香港指定法务地址»]
      { required := [.«向平台法律通知»],
        excluded := [.«CIS收件»] }]

-- 地域 · 向平台法律通知且CIS收件时，用户应书面面交快递或挂号寄新加坡指定法务地址
def paragraph_49218 : Clause :=
  clause 49218 "11.1@49218" "0675b656cb764e6a" [
    express .user .duty .provider [.«书面面交快递或挂号寄新加坡指定法务地址»] { required := [.«向平台法律通知», .«CIS收件»] }]

-- 生效 · 依指定方式平台收到时，双方对应的效果为对平台通知生效
def paragraph_49583 : Clause :=
  clause 49583 "11.1@49583" "9843cdc47cce3c29" [
    express .parties .effect .provider [.«对平台通知生效»]
      { required := [.«依指定方式平台收到»] }] (sources := [48728, 49218])

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_49693 : Clause :=
  clause 49693 "11.2" "8a49e3c88abba8e7" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] }]

-- 发出 · 平台能证明向该用户发出实体或电子沟通时，用户对应的效果为视为收到通知
def paragraph_50126 : Clause :=
  clause 50126 "11.2.(a)" "3de05ba355edc528" [
    express .user .effect .provider [.«视为收到通知»]
      { required := [.«平台能证明向该用户发出实体或电子沟通»] }] (sources := [49693])

-- 公告 · 免费公开区域公告时，用户对应的效果为视为收到通知
def paragraph_50259 : Clause :=
  clause 50259 "11.2.(b)" "b3f959430932bc6f" [
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }] (sources := [49693])

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_50383 : Clause :=
  clause 50383 "11.3" "1116dd8b69b1f573" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_50626 : Clause :=
  clause 50626 "12.1" "dbb56f005851d349" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_50901 : Clause :=
  clause 50901 "12.2" "417e2ce3e0b3991d" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_51094 : Clause :=
  clause 51094 "12.3" "66802999629f4acb" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_51266 : Clause :=
  clause 51266 "12.4" "7d38ae155d5d5d6b" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_51398 : Clause :=
  clause 51398 "12.5" "9075331415dcb64c" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_51654 : Clause :=
  clause 51654 "12.6" "b7f91fb902831471" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 争议 · 杭州公司未列入本款四主体，另读小额与强行法
def paragraph_51958 : Clause :=
  clause 51958 "12.7" "c870281a92626046" [
    express .parties .effect .provider [.«香港法排除冲突规则»]
      { alternatives := [.«阿里新加坡电商签约», .«速卖通One签约», .«速卖通美国公司签约», .«CIS控股签约»] },
    express .parties .duty .provider [.«先履行非正式争议程序»]
      { required := [.«所列签约方», .«相关争议含非合同»],
        excluded := [.«小额法院例外成立»] },
    express .parties .duty .provider [.«提交HKIAC按通知时规则终局仲裁»]
      { required := [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方»],
        excluded := [.«小额法院例外成立»] },
    express .parties .permission .provider [.«进入仲裁»]
      { required := [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方»],
        excluded := [.«小额法院例外成立»] } (reading := .expiryAlone)]
    (needs := ["HKIAC机构仲裁规则"])

-- 人数 · HKIAC受理时，双方对应的效果为独任仲裁
def paragraph_53169 : Clause :=
  clause 53169 "12.7@53169" "46314589b5eef751" [
    express .parties .effect .provider [.«独任仲裁»] { required := [.«HKIAC受理»] }] (sources := [51958])

-- 语言 · HKIAC受理，排除另有约定时，双方对应的效果为香港进行英文仲裁
def paragraph_53289 : Clause :=
  clause 53289 "12.7@53289" "f6ead01d8cc8dd78" [
    express .parties .effect .provider [.«香港进行英文仲裁»]
      { required := [.«HKIAC受理»],
        excluded := [.«另有约定»] }] (sources := [51958])

-- 听审 · 仲裁庭时，第三方可考虑金额案情指令视频或电子听审
def paragraph_53392 : Clause :=
  clause 53392 "12.7@53392" "74c69b86d142d566" [
    express .external .permission .user [.«考虑金额案情指令视频或电子听审»]
      { required := [.«仲裁庭»] }] (sources := [51958])

-- 效力 · HKIAC裁决时，双方对应的效果为裁决终局有拘束力
def paragraph_53573 : Clause :=
  clause 53573 "12.7@53573" "545c4993cf5ef67c" [
    express .parties .effect .provider [.«裁决终局有拘束力»] { required := [.«HKIAC裁决»] },
    express .parties .effect .provider [.«败方负担仲裁费»]
      { required := [.«HKIAC裁决»],
        excluded := [.«裁决另定»] }] (sources := [51958])

-- 执行 · HKIAC裁决时，双方可向有管辖权法院申请执行
def paragraph_53777 : Clause :=
  clause 53777 "12.7@53777" "95636f67264d6b91" [
    express .parties .permission .provider [.«向有管辖权法院申请执行»]
      { required := [.«HKIAC裁决»] }] (sources := [51958])

-- 前置 · 拟依本条仲裁时，双方应仲裁前完整履行非正式程序
def paragraph_53888 : Clause :=
  clause 53888 "12.7.(A)" "6e58465b7ac4b0b7" [
    express .parties .duty .provider [.«仲裁前完整履行非正式程序»] { required := [.«拟依本条仲裁»] },
    express .parties .ban .provider [.«向HKIAC提交仲裁通知»]
      { required := [.«拟依本条仲裁»],
        excluded := [.«完整履行前置程序»] },
    express .authority .permission .provider [.«暂停或驳回仲裁诉讼»] { required := [.«有管辖权», .«未履行先决条件»] },
    express .parties .effect .provider [.«时效及提交期限暂停至一方依E可仲裁»] { required := [.«平台收到实质符合B的争议通知»] }]

-- 通知 · 用户启动非正式程序时，用户应向指定客服邮箱或网站更新指定渠道提交书面争议通知
def paragraph_54790 : Clause :=
  clause 54790 "12.7.(B)" "729ddcc3b5f3abd3" [
    express .user .duty .provider [.«向指定客服邮箱或网站更新指定渠道提交书面争议通知»] { required := [.«用户启动非正式程序»] },
    express .provider .duty .user [.«按指定方式提交书面争议通知»] { required := [.«平台为申请人»] }]

-- 身份 · 作为申请人时，双方应载明全名联系方式及账户标识
def paragraph_55113 : Clause :=
  clause 55113 "12.7.(I)" "bcbb1d327988777a" [
    express .parties .duty .provider [.«载明全名联系方式及账户标识»]
      { required := [.«作为申请人»] }] (sources := [54790])

-- 争议 · 作为申请人时，双方应详述争议与所涉交易商品服务
def paragraph_55203 : Clause :=
  clause 55203 "12.7.(II)" "1153d53b327ada27" [
    express .parties .duty .provider [.«详述争议与所涉交易商品服务»]
      { required := [.«作为申请人»] }] (sources := [54790])

-- 请求 · 作为申请人时，双方应具体列明救济含金钱请求金额
def paragraph_55316 : Clause :=
  clause 55316 "12.7.(III)" "80ec45961a00a168" [
    express .parties .duty .provider [.«具体列明救济含金钱请求金额»]
      { required := [.«作为申请人»] }] (sources := [54790])

-- 依据 · 作为申请人时，双方应列明请求依据含相关订单号或交易日期
def paragraph_55394 : Clause :=
  clause 55394 "12.7.(IV)" "3bc787f7482846ef" [
    express .parties .duty .provider [.«列明请求依据含相关订单号或交易日期»]
      { required := [.«作为申请人»] }] (sources := [54790])

-- 凭证 · 作为申请人时，双方应至少交提交前三十日内生成未编辑订单详情截图或PDF含单号日期描述金额状态
def paragraph_55483 : Clause :=
  clause 55483 "12.7.(V)" "c70c77991ee14431" [
    express .parties .duty .provider [.«至少交提交前三十日内生成未编辑订单详情截图或PDF含单号日期描述金额状态»]
      { required := [.«作为申请人»] },
    express .parties .permission .provider [.«另交书证»] { required := [.«作为申请人»] },
    express .parties .effect .provider [.«通知不完整»]
      { required := [.«缺必需订单详情导出»] }] (sources := [54790])

-- 宣誓 · 作为申请人时，双方应作签名个人宣誓声明
def paragraph_55962 : Clause :=
  clause 55962 "12.7.(VI)" "197884e6ae244d40" [
    express .parties .duty .provider [.«作签名个人宣誓声明»] { required := [.«作为申请人»] }] (sources := [54790])

-- 准确 · 作为申请人时，双方应声明据所知所信真实准确
def paragraph_56062 : Clause :=
  clause 56062 "12.7.(a)" "d4033e8f63f71d51" [
    express .parties .duty .provider [.«声明据所知所信真实准确»]
      { required := [.«作为申请人»] }] (sources := [55962])

-- 转让 · 作为申请人时，双方应声明未为本程序转让请求并披露既往转让资助含律所安排
def paragraph_56167 : Clause :=
  clause 56167 "12.7.(b)" "30b31c50afa83c8f" [
    express .parties .duty .provider [.«声明未为本程序转让请求并披露既往转让资助含律所安排»]
      { required := [.«作为申请人»] }] (sources := [55962])

-- 审核 · 作为申请人时，双方应声明亲阅且准确反映亲身经历
def paragraph_56500 : Clause :=
  clause 56500 "12.7.(c)" "a9f444ec2d7a7610" [
    express .parties .duty .provider [.«声明亲阅且准确反映亲身经历»]
      { required := [.«作为申请人»] }] (sources := [55962])

-- 补正 · 静默拟制仅明指C，起算分回溯收件及审查届满两读
def paragraph_56655 : Clause :=
  clause 56655 "@56655" "581623690f421b53" [
    express .provider .permission .user [.«收件起十四自然日审查完整性»] { required := [.«收到争议通知»] },
    express .provider .duty .user [.«十四自然日内书面列明缺陷»] { required := [.«认定通知不完整»] },
    express .user .permission .provider [.«三十自然日内补正重交»] { required := [.«收到缺陷通知»] },
    express .parties .effect .provider [.«确认期从收到完整含补正通知起»] { required := [.«收到完整通知»] },
    express .parties .effect .provider [.«就C视为完整»] { required := [.«十四自然日内未告缺陷»] },
    express .parties .effect .provider [.«确认期回溯收件»]
      { required := [.«十四自然日内未告缺陷»] } (reading := .originalReceipt),
    express .parties .effect .provider [.«确认期自静默届满»]
      { required := [.«十四自然日内未告缺陷»] } (reading := .silenceExpiry)] (sources := [54790])

-- 缺项 · 缺要求信息含声明不全时，双方对应的效果为通知不完整、不满足本节
def paragraph_57393 : Clause :=
  clause 57393 "@57393" "3f180cb2b7b7b566" [
    express .parties .effect .provider [.«通知不完整», .«不满足本节»]
      { required := [.«缺要求信息含声明不全»] }] (sources := [54790])

-- 协商 · 就C完整，排除选择集中审查时，平台应十四自然日内确认并指定代表
def paragraph_57617 : Clause :=
  clause 57617 "12.7.(C)" "91eecd32bdf45ac0" [
    express .provider .duty .user [.«十四自然日内确认并指定代表»]
      { required := [.«就C完整»],
        excluded := [.«选择集中审查»] },
    express .parties .duty .provider [.«确认起六十自然日诚信协商»]
      { required := [.«已确认收件»],
        excluded := [.«集中审查尚未完成»] },
    express .provider .permission .user [.«提出退换补偿额度或其他方案»] { required := [.«协商期内»] },
    express .parties .effect .provider [.«构成实质违约»] { required := [.«未诚信参加含无理拒绝沟通方案»] },
    express .parties .permission .provider [.«后续程序援引抗辩»] { required := [.«对方未诚信参加»] }]

-- 代理 · 平台可由受训争议团队管理程序
def paragraph_58562 : Clause :=
  clause 58562 "12.7.(D)" "fec398cd45811cac" [
    express .provider .permission .user [.«由受训争议团队管理程序»],
    express .parties .noDuty .provider [.«聘律师»] { required := [.«非正式程序»] },
    express .parties .permission .provider [.«自费聘律师»] { required := [.«非正式程序»] }]

-- 完成 · 收件路径赋双方，催告逾期路径明确赋申请人
def paragraph_58917 : Clause :=
  clause 58917 "12.7.(E)" "750b83c66c3710b5" [
    express .provider .duty .user [.«发未解决书面完成通知»] { required := [.«协商期满未解»] },
    express .parties .permission .provider [.«进入仲裁»] { required := [.«收到完成通知»] },
    express .user .permission .provider [.«书面催发完成通知»] { required := [.«申请人», .«协商期满十四日仍未发»] },
    express .user .permission .provider [.«进入仲裁»] { required := [.«申请人», .«收催告后十四日仍未发»] },
    express .parties .ban .provider [.«进入仲裁»]
      { excluded := [.«收到完成通知», .«申请人催告例外»] } (reading := .noticeOrDemand)]

-- 集中 · 拟依本条仲裁时，双方应每件独立满足前置要求
def paragraph_59660 : Clause :=
  clause 59660 "12.7.(F)" "a59c69dfe8ee24bd" [
    express .parties .duty .provider [.«每件独立满足前置要求»] { required := [.«拟依本条仲裁»] },
    express .provider .power .user [.«集中审查该三十日通知»]
      { required := [.«已书面通知代理或协调人»],
        alternatives := [.«同所或协调方三十日内至少二十五项», .«申请人并非以自己身份行事的自然人»] }]

-- 确认 · 选择集中审查时，平台应最后一件收件起九十自然日内确认
def paragraph_60352 : Clause :=
  clause 60352 "12.7.(I)@60352" "114988d7da5c7a69" [
    express .provider .duty .user [.«最后一件收件起九十自然日内确认»]
      { required := [.«选择集中审查»] }] (sources := [59660])

-- 起算 · 集中审查尚未完成时，双方对应的效果为全部审完前个案协商期不起算
def paragraph_60503 : Clause :=
  clause 60503 "12.7.(II)@60503" "47815edadb612826" [
    express .parties .effect .provider [.«全部审完前个案协商期不起算»] { required := [.«集中审查尚未完成»] },
    express .parties .effect .provider [.«不满足B»]
      { required := [.«多份通知»],
        alternatives := [.«形式实质大致雷同», .«无个别事实支持»] }] (sources := [59660])

-- 存续 · 双方对应的效果为前置程序义务终止届满后仍存续且不限事件时间
def paragraph_60927 : Clause :=
  clause 60927 "12.7.(G)" "7e84ea9fa6fbb449" [
    express .parties .effect .provider [.«前置程序义务终止届满后仍存续且不限事件时间»]]

-- 集体 · 法律允许，排除参与政府执法时，双方不得以集体合并代表等方式主张
def paragraph_61171 : Clause :=
  clause 61171 "@61171" "d5d7562b00474b96" [
    express .parties .ban .provider [.«以集体合并代表等方式主张»]
      { required := [.«法律允许»],
        excluded := [.«参与政府执法»] },
    express .parties .effect .provider [.«放弃适用所有场所且双方自愿不依赖集体救济承诺»],
    express .parties .effect .provider [.«不阻止参与公权执法»] { required := [.«参与政府执法»] }]

-- 小额 · 小额法院有管辖权且符合金额与事项且真正个别请求，排除多人协调同步提出时，用户可选择小额法院
def paragraph_61965 : Clause :=
  clause 61965 "@61965" "ac0b192dbe763516" [
    express .user .permission .provider [.«选择小额法院»]
      { required := [.«小额法院有管辖权», .«符合金额与事项», .«真正个别请求»],
        excluded := [.«多人协调同步提出»] },
    express .parties .priority .provider [.«小额例外优先»]
      { required := [.«小额法院例外成立»] }
      (takesPriority := ["小额法院例外"]),
    express .parties .effect .provider [.«回到仲裁程序»]
      { alternatives := [.«小额起诉超限», .«变更后超限», .«法院拒绝或不能审理»] }]
    (needs := ["小额法院例外"])

-- 撤诉 · 已提小额，排除完整履行前置程序时，用户不得自愿撤回后改提仲裁
def paragraph_62581 : Clause :=
  clause 62581 "@62581" "bb39727be7094e95" [
    express .user .ban .provider [.«自愿撤回后改提仲裁»]
      { required := [.«已提小额»],
        excluded := [.«完整履行前置程序»] }] (sources := [61965])

-- 多人 · 多人协调同步提出时，双方对应的效果为小额例外不授权
def paragraph_62788 : Clause :=
  clause 62788 "@62788" "c24481ca2814e73d" [
    express .parties .effect .provider [.«小额例外不授权»]
      { required := [.«多人协调同步提出»] }] (sources := [61965])

-- 分割 · 双方对应的效果为仲裁与集体放弃独立
def paragraph_63024 : Clause :=
  clause 63024 "12.10.(A)" "aaefd9e184ac5a22" [
    express .parties .effect .provider [.«仲裁与集体放弃独立»],
    express .parties .priority .provider [.«特别分割优先»]
      { required := [.«通用分割冲突»] }
      (takesPriority := ["使用条款12.10"]),
    express .parties .effect .provider [.«集体放弃仍有效且只可个别主张»]
      { required := [.«仲裁条款全部部分被有权机构判无效不可执行或不适用»] }]
    (needs := ["使用条款12.10"])

-- 反向 · 集体放弃全部部分被有权机构判无效不可执行或不适用时，双方对应的效果为仲裁仍有效并按约仲裁
def paragraph_64129 : Clause :=
  clause 64129 "12.10.(B)" "e184e4ffac08856d" [
    express .parties .effect .provider [.«仲裁仍有效并按约仲裁»]
      { required := [.«集体放弃全部部分被有权机构判无效不可执行或不适用»] }]

-- 独立 · 双方对应的效果为两项意思独立且本章他项或对特定人案适用失效不影响其余
def paragraph_64566 : Clause :=
  clause 64566 "12.10.(C)" "19f9408a0e7ef10b" [
    express .parties .effect .provider [.«两项意思独立且本章他项或对特定人案适用失效不影响其余»]]

-- 存续 · 双方对应的效果为分割约定在终止届满其他项失效时仍适用
def paragraph_65148 : Clause :=
  clause 65148 "12.10.(D)" "8c2b101f88bf7b7a" [
    express .parties .effect .provider [.«分割约定在终止届满其他项失效时仍适用»]]

-- 强行法 · 双方对应的效果为不限弃强行权利包括惯居消费保护与获授权代政府求民罚、不作限制法定权利解释
def paragraph_65429 : Clause :=
  clause 65429 "@65429" "5f153951a4660545" [
    express .parties .effect .provider [.«不限弃强行权利包括惯居消费保护与获授权代政府求民罚», .«不作限制法定权利解释»],
    express .parties .effect .provider [.«冲突条文最小修改其余继续有效»] { required := [.«争议条款与强行法冲突»] }]

-- 反馈 · 用户可向客服反馈咨询
def paragraph_66176 : Clause :=
  clause 66176 "12.12" "6f542bac1ef82788" [
    express .user .permission .provider [.«向客服反馈咨询»]]

-- 名称 · CIS控股曾用名指向俄站控股
def paragraph_66329 : Clause :=
  clause 66329 "1" "9fb574c80016a0f9" [] (sources := [4582]) (reason := "CIS控股曾用名指向俄站控股")

def agreement : Agreement where
  version := "alibaba-aliexpress-terms-us-1d1d57d3acd8104a"
  operator := "杭州阿里巴巴广告有限公司、AliExpress E-Commerce One Pte. Ltd.、AliExpress International (United States) Corporation 等按 2.1 分配"
  clauses := [
    paragraph_159, paragraph_209, paragraph_870, paragraph_1154,
    paragraph_1332, paragraph_2178, paragraph_2266, paragraph_2346,
    paragraph_2567, paragraph_2806, paragraph_3078, paragraph_3514,
    paragraph_3645, paragraph_3785, paragraph_4106, paragraph_4582,
    paragraph_5134, paragraph_5474, paragraph_5962, paragraph_6727,
    paragraph_6839, paragraph_6936, paragraph_6975, paragraph_7556,
    paragraph_7641, paragraph_7825, paragraph_8044, paragraph_8059,
    paragraph_8327, paragraph_9032, paragraph_9202, paragraph_9263,
    paragraph_9453, paragraph_9814, paragraph_9984, paragraph_10236,
    paragraph_10368, paragraph_10983, paragraph_11198, paragraph_11476,
    paragraph_12754, paragraph_13118, paragraph_13394, paragraph_13528,
    paragraph_14040, paragraph_14360, paragraph_15035, paragraph_15436,
    paragraph_16275, paragraph_16328, paragraph_16468, paragraph_16555,
    paragraph_16883, paragraph_17158, paragraph_17364, paragraph_17483,
    paragraph_17773, paragraph_17826, paragraph_17988, paragraph_18229,
    paragraph_18501, paragraph_18696, paragraph_18814, paragraph_18858,
    paragraph_18901, paragraph_19060, paragraph_19220, paragraph_19328,
    paragraph_19606, paragraph_19732, paragraph_19808, paragraph_19906,
    paragraph_19990, paragraph_20090, paragraph_20243, paragraph_20354,
    paragraph_20394, paragraph_20603, paragraph_20745, paragraph_20966,
    paragraph_21168, paragraph_21489, paragraph_21602, paragraph_21739,
    paragraph_21893, paragraph_22062, paragraph_22234, paragraph_22268,
    paragraph_22380, paragraph_22671, paragraph_23262, paragraph_23987,
    paragraph_24232, paragraph_24287, paragraph_24761, paragraph_24990,
    paragraph_25184, paragraph_25347, paragraph_25743, paragraph_25910,
    paragraph_26024, paragraph_26109, paragraph_26281, paragraph_26775,
    paragraph_27414, paragraph_27619, paragraph_27669, paragraph_27703,
    paragraph_27768, paragraph_27806, paragraph_27903, paragraph_27977,
    paragraph_28236, paragraph_28507, paragraph_28636, paragraph_28856,
    paragraph_29019, paragraph_29077, paragraph_29294, paragraph_29428,
    paragraph_29661, paragraph_29829, paragraph_30379, paragraph_30561,
    paragraph_30726, paragraph_30994, paragraph_31344, paragraph_31657,
    paragraph_31811, paragraph_32633, paragraph_33240, paragraph_33708,
    paragraph_34415, paragraph_35235, paragraph_35813, paragraph_36280,
    paragraph_37205, paragraph_37451, paragraph_37518, paragraph_37750,
    paragraph_38261, paragraph_38726, paragraph_39186, paragraph_39701,
    paragraph_40338, paragraph_40822, paragraph_41104, paragraph_42115,
    paragraph_43100, paragraph_43478, paragraph_43537, paragraph_43691,
    paragraph_44163, paragraph_44248, paragraph_44315, paragraph_44405,
    paragraph_44743, paragraph_44893, paragraph_45260, paragraph_45538,
    paragraph_45763, paragraph_45801, paragraph_45909, paragraph_46363,
    paragraph_46924, paragraph_47445, paragraph_48063, paragraph_48368,
    paragraph_48728, paragraph_49218, paragraph_49583, paragraph_49693,
    paragraph_50126, paragraph_50259, paragraph_50383, paragraph_50626,
    paragraph_50901, paragraph_51094, paragraph_51266, paragraph_51398,
    paragraph_51654, paragraph_51958, paragraph_53169, paragraph_53289,
    paragraph_53392, paragraph_53573, paragraph_53777, paragraph_53888,
    paragraph_54790, paragraph_55113, paragraph_55203, paragraph_55316,
    paragraph_55394, paragraph_55483, paragraph_55962, paragraph_56062,
    paragraph_56167, paragraph_56500, paragraph_56655, paragraph_57393,
    paragraph_57617, paragraph_58562, paragraph_58917, paragraph_59660,
    paragraph_60352, paragraph_60503, paragraph_60927, paragraph_61171,
    paragraph_61965, paragraph_62581, paragraph_62788, paragraph_63024,
    paragraph_64129, paragraph_64566, paragraph_65148, paragraph_65429,
    paragraph_66176, paragraph_66329]

end Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3
