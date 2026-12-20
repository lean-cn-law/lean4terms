import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Personal.Effective20230707H5e03c134

open Lean4Terms.Agreements

-- 用途 · 个人版服务时，用户可建个人知识库网站及工作流、存管文件并发起会议
def paragraph_52 : Clause :=
  clause 52 "@52" "118f0aedd1ef6a5b" [
    express .user .permission .provider [.«建个人知识库网站及工作流», .«存管文件并发起会议»] { required := [.«个人版服务»] },
    express .user .duty .provider [.«阅读理解协议»] { required := [.«使用前»] },
    express .user .ban .provider [.«后续操作»] { required := [.«不接受任一条款»] },
    express .user .effect .provider [.«接受全部条款»] { required := [.«继续操作»] },
    express .user .ban .provider [.«以未读为由主张无效或撤销»] { required := [.«接受本协议»] },
    express .user .advice .provider [.«由法定监护人陪同阅读判断»] { excluded := [.«完全民事行为能力»] }]

-- 主体 · 双方对应的效果为钉钉两公司与个人用户缔约
def paragraph_325 : Clause :=
  clause 325 "@325" "06911aacb7550752" [
    express .parties .effect .provider [.«钉钉两公司与个人用户缔约»]]

-- 协议构成 · 双方对应的效果为本文及已发和将发规则等同效力不可分
def paragraph_404 : Clause :=
  clause 404 "1" "4091ab0dc0365f45" [
    express .parties .effect .provider [.«本文及已发和将发规则等同效力不可分»]] (needs := ["钉钉服务协议@ADD", "钉钉隐私权政策"])

-- 修订 · 平台有权按需制定或修改协议及规则
def paragraph_513 : Clause :=
  clause 513 "2" "499ec26280eec80f" [
    express .provider .power .user [.«按需制定或修改协议及规则»],
    express .provider .duty .user [.«端内通知或官网提前公告»] { required := [.«协议或规则变更»] },
    express .provider .effect .user [.«新协议规则取代旧版并生效»] { required := [.«变更通知公告已完成»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«接受修订»] { required := [.«变更后继续使用»] }]

-- 服务 · 清单列举主要功能
def paragraph_662 : Clause :=
  clause 662 "1@662" "007e24ca3d81bb19" [] (reason := "清单列举主要功能")

-- 笔记 · 个人版服务时，用户可编辑发布文档和笔记
def paragraph_684 : Clause :=
  clause 684 "1(1)" "12d8c5a8ae7f3233" [
    express .user .permission .provider [.«编辑发布文档和笔记»]
      { required := [.«个人版服务»] }] (sources := [662])

-- 会议 · 个人版服务时，用户可使用在线语音视频电话
def paragraph_716 : Clause :=
  clause 716 "1(2)" "c89761bbf5c44cf6" [
    express .user .permission .provider [.«使用在线语音视频电话»]
      { required := [.«个人版服务»] }] (sources := [662])

-- 智能 · 个人版服务时，用户可问答及图像生成
def paragraph_744 : Clause :=
  clause 744 "1(3)" "846a9ff35cd0aaac" [
    express .user .permission .provider [.«问答及图像生成»] { required := [.«个人版服务»] }] (sources := [662])

-- 云盘 · 用户授权绑定时，平台可绑定云盘账号
def paragraph_783 : Clause :=
  clause 783 "1(4)" "d4b46e349bf1a2b0" [
    express .provider .permission .user [.«绑定云盘账号»] { required := [.«用户授权绑定»] },
    express .user .permission .provider [.«直接访问管理云盘及读写处理文件»]
      { required := [.«已绑定云盘», .«个人版服务»] }] (sources := [662])

-- 扩展 · 平台可能推出其他个人服务
def paragraph_958 : Clause :=
  clause 958 "1(5)" "f74e74c02871343b" [
    express .provider .possibility .user [.«推出其他个人服务»]] (sources := [662])

-- 服务变更 · 平台有权自行变更升级修改中止或终止服务或任一功能
def paragraph_983 : Clause :=
  clause 983 "2@983" "d1012fe7687212a1" [
    express .provider .power .user [.«自行变更升级修改中止或终止服务或任一功能»],
    express .provider .noDuty .user [.«事先取得用户同意»] { required := [.«调整个人版服务»] }]

-- 查询 · 短趣公司为本条外部主体
def paragraph_1055 : Clause :=
  clause 1055 "1@1055" "54e1ac6b6f46bd47" [
    express .provider .permission .external [.«加密手机号后向短趣查询注册状态»]
      { required := [.«为打通个人版与云盘服务», .«用户同意授权查询»] }]

-- 新建 · 勾选个人版和事前同意云盘条款分别判断，链接名与落地页标题不同
def paragraph_1230 : Clause :=
  clause 1230 "1.A" "e442e7082cd34382" [
    express .provider .duty .user [.«免费创建云盘账号», .«绑定云盘账号»]
      { required := [.«勾选同意个人版协议»],
        excluded := [.«该手机号已注册云盘»] },
    express .user .duty .provider [.«事先阅读并同意云盘协议及隐私政策»]
      { required := [.«拟勾选个人版协议»],
        excluded := [.«该手机号已注册云盘»] },
    express .user .effect .external [.«云盘协议及隐私政策约束用户与短趣»]
      { required := [.«已接受云盘协议及隐私政策»] }] (sources := [1055])
    (needs := ["阿里云盘用户协议所链服务协议@AYP", "阿里云盘隐私政策"])

-- 已有 · 勾选同意个人版协议且该手机号已注册云盘时，平台应绑定云盘账号
def paragraph_1404 : Clause :=
  clause 1404 "1.B" "32ebf3b2bb111754" [
    express .provider .duty .user [.«绑定云盘账号»]
      { required := [.«勾选同意个人版协议», .«该手机号已注册云盘»] }] (sources := [1055])

-- 路径 · 已绑定云盘且个人版服务时，用户可经个人版登录访问管理云盘、直接备份至云盘、直接读取云盘并存储编辑加工传输
def paragraph_1480 : Clause :=
  clause 1480 "2@1480" "6318dcabd8e466a5" [
    express .user .permission .provider [.«经个人版登录访问管理云盘», .«直接备份至云盘», .«直接读取云盘并存储编辑加工传输»]
      { required := [.«已绑定云盘», .«个人版服务»] }]

-- 故障 · 短趣负责非钉钉原因导致的云盘空间故障，不倒推另一种情况的归责
def paragraph_1634 : Clause :=
  clause 1634 "3" "f47be793d27378d5" [
    express .external .duty .user [.«解决云盘故障»]
      { required := [.«云盘空间故障或不可用»],
        excluded := [.«钉钉原因»] },
    express .external .liability .user [.«对用户承担故障责任»]
      { required := [.«云盘空间故障或不可用»],
        excluded := [.«钉钉原因»] }]

-- 解绑 · 已绑定云盘时，用户有权随时解除云盘绑定
def paragraph_1715 : Clause :=
  clause 1715 "4" "f83196ca3fa5c752" [
    express .user .power .provider [.«随时解除云盘绑定»] { required := [.«已绑定云盘»] },
    express .user .effect .provider [.«失去个人版直接使用云盘路径», .«失去钉钉直接备份读取路径»] { required := [.«已解绑云盘»] }]

-- 切换 · 平台对应的效果为两版功能权益独立
def paragraph_1823 : Clause :=
  clause 1823 "1@1823" "88155d5f44a30b2c" [
    express .provider .effect .user [.«两版功能权益独立»],
    express .user .effect .provider [.«不能用个人版已购权益»] { required := [.«切换到标准版», .«用户已购个人版权益»] },
    express .user .effect .provider [.«不能用标准版已购权益»]
      { required := [.«切换到个人版»],
        alternatives := [.«用户已购标准版权益», .«组织已购标准版权益»] }]

-- 收费 · 免费试用或免费功能或服务时，平台对应的效果为不放弃后续收费权
def paragraph_1937 : Clause :=
  clause 1937 "2@1937" "bcadf6a9533d9bf0" [
    express .provider .effect .user [.«不放弃后续收费权»] { alternatives := [.«免费试用», .«免费功能或服务»] },
    express .provider .power .user [.«通过官网或服务内提前公布收费方式及标准»],
    express .user .duty .provider [.«按公布标准缴费»] { required := [.«已公布收费», .«继续使用对应服务»] }]

-- 通讯 · 产生相关费用时，用户应自付上网及第三方费用
def paragraph_2051 : Clause :=
  clause 2051 "3@2051" "7d81ca2bf332b9cf" [
    express .user .duty .external [.«自付上网及第三方费用»] { required := [.«产生相关费用»] }]

-- 其他 · 双方对应的效果为与钉钉服务协议和隐私政策同等效力不可分
def paragraph_2101 : Clause :=
  clause 2101 "@2101" "a0e6de42d4dffb17" [
    express .parties .effect .provider [.«与钉钉服务协议和隐私政策同等效力不可分»],
    express .parties .effect .provider [.«按钉钉服务协议和隐私政策填补»]
      { excluded := [.«个人版协议有约定»] }]
    (needs := ["钉钉服务协议@ADD", "钉钉隐私权政策"])

def agreement : Agreement where
  version := "alibaba-dingtalk-personal-cn-5e03c134b18541cc"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司。云盘存储由杭州短趣网络传媒技术有限公司提供"
  clauses := [
    paragraph_52, paragraph_325, paragraph_404, paragraph_513,
    paragraph_662, paragraph_684, paragraph_716, paragraph_744,
    paragraph_783, paragraph_958, paragraph_983, paragraph_1055,
    paragraph_1230, paragraph_1404, paragraph_1480, paragraph_1634,
    paragraph_1715, paragraph_1823, paragraph_1937, paragraph_2051,
    paragraph_2101]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Personal.Effective20230707H5e03c134
