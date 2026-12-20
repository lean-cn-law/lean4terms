import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Complaints.Updated20260420H4a2292fc

open Lean4Terms.Agreements

-- 立场 · 用户被建议尊重知识产权
def paragraph_45 : Clause :=
  clause 45 "@45" "9b9a1d03e4d6cb0e" [
    express .user .advice .provider [.«尊重知识产权»]]

-- 服务 · 平台对应的效果为语音交互及第三方技能接入便利
def paragraph_97 : Clause :=
  clause 97 "@97" "17ceb558970fd703" [
    express .provider .effect .user [.«语音交互及第三方技能接入便利»],
    express .userOrThird .permission .provider [.«发布分享存储信息或提供技能»]]

-- 权利 · 用户或第三人应保证发布内容不侵权
def paragraph_200 : Clause :=
  clause 200 "@200" "62bd806c386bd426" [
    express .userOrThird .duty .provider [.«保证发布内容不侵权»],
    express .provider .effect .user [.«不逐一核实全部发布内容»]]

-- 处置 · 用户在投诉条款中按权利人身份
def paragraph_389 : Clause :=
  clause 389 "@389" "0ec3f8b847b4b41a" [
    express .provider .duty .user [.«采取措施»] { required := [.«核实侵权»] },
    express .provider .effect .user [.«处置并非最终认定»],
    express .user .advice .provider [.«避免恶意草率投诉»],
    express .user .liability .provider [.«因删除引发第三方索赔诉讼或行政责任的相应责任并使平台等免责»]
      { required := [.«提交知识产权投诉», .«删除引发第三方追责»] }]

-- 邮箱 · 用户被建议经知识产权邮箱发书面通知
def paragraph_652 : Clause :=
  clause 652 "@652" "6a4103849d9785ff" [
    express .user .advice .provider [.«经知识产权邮箱发书面通知»]]

-- 通知 · 认为展示播放信息侵权时，用户可请求书面要求删除屏蔽断链等
def paragraph_699 : Clause :=
  clause 699 "@699" "78da9c306d15da13" [
    express .user .claim .provider [.«书面要求删除屏蔽断链等»] { required := [.«认为展示播放信息侵权»] }]

-- 要件 · 书面通知至少应含下列信息
def paragraph_801 : Clause :=
  clause 801 "@801" "5a28f9c969132c1b" [] (reason := "书面通知至少应含下列信息")

-- 联系 · 书面通知时，用户应提供权利人或投诉人姓名邮箱电话通信地址
def paragraph_817 : Clause :=
  clause 817 "1" "79e6ab56572c1648" [
    express .user .duty .provider [.«提供权利人或投诉人姓名邮箱电话通信地址»]
      { required := [.«书面通知»] }] (sources := [801])

-- 定位 · 书面通知时，用户应提供获取路径及产品中具体位置等
def paragraph_852 : Clause :=
  clause 852 "2" "25d869b35fdfffb9" [
    express .user .duty .provider [.«提供获取路径及产品中具体位置等»] { required := [.«书面通知»] }] (sources := [801])

-- 授权 · 书面通知时，用户应提供权利人身份证明
def paragraph_899 : Clause :=
  clause 899 "3" "0c1fce6126311073" [
    express .user .duty .provider [.«提供权利人身份证明»] { required := [.«书面通知»] },
    express .user .duty .provider [.«另附投诉方身份证明及签章授权文件»]
      { required := [.«书面通知», .«非本人投诉»] }] (sources := [801])

-- 权属 · 书面通知时，用户应提供权属证明
def paragraph_1016 : Clause :=
  clause 1016 "4" "f9065395f7f65ba0" [
    express .user .duty .provider [.«提供权属证明»] { required := [.«书面通知»] }] (sources := [801])

-- 版权 · 书面通知且著作权投诉时，用户应有效权属证明及作品样本
def paragraph_1028 : Clause :=
  clause 1028 "4(1)" "4491b0d773bf3aef" [
    express .user .duty .provider [.«有效权属证明及作品样本»]
      { required := [.«书面通知», .«著作权投诉»] }] (sources := [1016])

-- 商标 · 书面通知且商标投诉时，用户应提供商标注册证
def paragraph_1083 : Clause :=
  clause 1083 "4(2)" "1ec3123e969d98a6" [
    express .user .duty .provider [.«提供商标注册证»]
      { required := [.«书面通知», .«商标投诉»] }] (sources := [1016])

-- 证据 · 书面通知时，用户应提供证据或足以判断侵权的理由
def paragraph_1097 : Clause :=
  clause 1097 "5" "51d848acbd51fca3" [
    express .user .duty .provider [.«提供证据或足以判断侵权的理由»] { required := [.«书面通知»] }] (sources := [801])

-- 真实 · 书面通知时，用户应提交签章真实性声明
def paragraph_1134 : Clause :=
  clause 1134 "6" "f093a8cadae1407c" [
    express .user .duty .provider [.«提交签章真实性声明»] { required := [.«书面通知»] }] (sources := [801])

-- 时限 · 合格投诉且已进入处理流程时，平台应进入流程后五至十工作日内处理完并反馈
def paragraph_1164 : Clause :=
  clause 1164 "1@1164" "c18cfe2d02613012" [
    express .provider .duty .user [.«进入流程后五至十工作日内处理完并反馈»] { required := [.«合格投诉», .«已进入处理流程»] },
    express .provider .effect .user [.«时间视复杂程度及形式»]]

-- 形式 · 其他形式有效通知时，平台对应的效果为接受但不鼓励
def paragraph_1240 : Clause :=
  clause 1240 "2@1240" "28bcc188c675b389" [
    express .provider .effect .user [.«接受但不鼓励»] { required := [.«其他形式有效通知»] },
    express .provider .disclaimer .user [.«上述时间处理完毕保证»] { required := [.«其他形式有效通知»] }]

-- 不实 · 指称不实时，用户可能负含律师费等赔偿责任
def paragraph_1310 : Clause :=
  clause 1310 "1@1310" "e3aa5b4bf45a53a4" [
    express .user .possibility .provider [.«负含律师费等赔偿责任»] { required := [.«指称不实»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-complaints-cn-4a2292fce229a90b"
  operator := "上海智信普惠科技有限公司"
  clauses := [
    paragraph_45, paragraph_97, paragraph_200, paragraph_389,
    paragraph_652, paragraph_699, paragraph_801, paragraph_817,
    paragraph_852, paragraph_899, paragraph_1016, paragraph_1028,
    paragraph_1083, paragraph_1097, paragraph_1134, paragraph_1164,
    paragraph_1240, paragraph_1310]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Complaints.Updated20260420H4a2292fc
