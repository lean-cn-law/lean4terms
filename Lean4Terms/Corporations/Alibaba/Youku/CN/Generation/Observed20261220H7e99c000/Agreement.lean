import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.CN.Generation.Observed20261220H7e99c000

open Lean4Terms.Agreements

-- 加入 · 阅读确认规则且点击启动浏览下载上传等使用时，用户对应的效果为接受本规则及最新版用户服务协议
def paragraph_52 : Clause :=
  clause 52 "@52" "b0527d82ffb79295" [
    express .user .effect .provider [.«接受本规则及最新版用户服务协议»]
      { required := [.«阅读确认规则», .«点击启动浏览下载上传等使用»] },
    express .user .duty .provider [.«停止使用»]
      { alternatives := [.«不同意条款», .«不同意修订补充»] }]
    (needs := ["用户服务协议@AYK"])

-- 隐私 · 用户被建议阅读最新版基本功能隐私政策
def paragraph_295 : Clause :=
  clause 295 "@295" "f2fe97de8d7e10eb" [
    express .user .advice .provider [.«阅读最新版基本功能隐私政策»]] (needs := ["优酷基本功能隐私政策"])

-- 内容 · 征得同意时，平台应提供文本图片生成搜索等功能
def paragraph_370 : Clause :=
  clause 370 "1" "930eee5525c08810" [
    express .provider .duty .user [.«提供文本图片生成搜索等功能»] { required := [.«征得同意»] },
    express .user .possibility .provider [.«上传照片画稿文本等»] { required := [.«选择相应功能»] },
    express .provider .effect .user [.«输入与生成结果合称用户内容»],
    express .provider .effect .user [.«技术生成新内容»] { required := [.«使用生成服务»] }]

-- 费用 · 平台对应的效果为当前仅为个人免费提供
def paragraph_533 : Clause :=
  clause 533 "2" "40dc0cf37246955f" [
    express .provider .effect .user [.«当前仅为个人免费提供»],
    express .provider .power .user [.«推出个人会员或企业付费版»],
    express .provider .duty .user [.«相关界面收费前通知或公告»] { required := [.«拟收费»] },
    express .user .duty .provider [.«停用»] { required := [.«不同意收费变动»] }]

-- 平台权利 · 排除用户依法享有版权或另约或另行声明时，相关主体对应的效果为服务使用的平台内容技术程序等权利归平台或关联方所有或控制
def paragraph_682 : Clause :=
  clause 682 "1)" "55cf64f51cd38ad1" [
    express .group .effect .provider [.«服务使用的平台内容技术程序等权利归平台或关联方所有或控制»]
      { excluded := [.«用户依法享有版权», .«另约», .«另行声明»] },
    express .anyone .ban .provider [.«擅自使用平台权属材料»] { excluded := [.«平台许可»] }]

-- 商标 · 相关主体对应的效果为标识名称为平台或关联公司商标
def paragraph_901 : Clause :=
  clause 901 "1)@901" "1831bbe7f7b3b7c6" [
    express .group .effect .provider [.«标识名称为平台或关联公司商标»],
    express .anyone .ban .provider [.«展示使用处理平台标识», .«声称有权处理标识»] { excluded := [.«平台书面授权»] }]

-- 用户权利 · 上传素材时，用户应保证拥有相应权利或合法获权且可用于本服务
def paragraph_1034 : Clause :=
  clause 1034 "2)" "d52d9fc6e99f0043" [
    express .user .duty .provider [.«保证拥有相应权利或合法获权且可用于本服务»] { required := [.«上传素材»] },
    express .user .liability .provider [.«全部后果与损失»] { required := [.«违反素材权利保证»] },
    express .user .effect .provider [.«生成结果所有权属于用户»]
      { required := [.«属生成结果»],
        excluded := [.«法律另定», .«双方另有约定»] }]

-- 许可 · 目的覆盖提供、保障、改进。授权对象限生成结果，另保留提交上传素材前的权利保证
def paragraph_1129 : Clause :=
  clause 1129 "4" "45c20d0e2ec51108" [
    express .provider .permission .user [.«全球永久不可撤销可转让可再许可免费非独家使用»]
      { required := [.«属生成结果»],
        alternatives := [.«提供本服务», .«保障本服务», .«改进本服务»] },
    express .user .duty .provider [.«确保有权授权»] { required := [.«提交素材前»] }]

-- 禁止内容 · 用户应输入输出守法符合导向并维护国安公益和各方权益
def paragraph_1263 : Clause :=
  clause 1263 "5" "93a173083710b9f6" [
    express .user .duty .provider [.«输入输出守法符合导向并维护国安公益和各方权益»],
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现依法禁发禁生成信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现依法禁发禁生成信息»] }]

-- 宪法 · 用户不得生成获取传播反对宪法基本原则信息
def paragraph_1548 : Clause :=
  clause 1548 "5(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«生成获取传播反对宪法基本原则信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现反对宪法基本原则信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现反对宪法基本原则信息»] }] (sources := [1263])

-- 统一 · 用户不得生成获取传播危害统一主权领土信息
def paragraph_1565 : Clause :=
  clause 1565 "5(2)" "859e7f4ea2906b4f" [
    express .user .ban .provider [.«生成获取传播危害统一主权领土信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现危害统一主权领土信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现危害统一主权领土信息»] }] (sources := [1263])

-- 安全 · 用户不得生成获取传播泄露国家秘密危及国安国家荣誉利益信息
def paragraph_1585 : Clause :=
  clause 1585 "5(3)" "f1be367cbd30e527" [
    express .user .ban .provider [.«生成获取传播泄露国家秘密危及国安国家荣誉利益信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现泄露国家秘密危及国安国家荣誉利益信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现泄露国家秘密危及国安国家荣誉利益信息»] }] (sources := [1263])

-- 民族 · 用户不得生成获取传播煽动仇恨歧视破坏团结侵害民族习俗信息
def paragraph_1615 : Clause :=
  clause 1615 "5(4)" "b4bb13e3718894f1" [
    express .user .ban .provider [.«生成获取传播煽动仇恨歧视破坏团结侵害民族习俗信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现煽动仇恨歧视破坏团结侵害民族习俗信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现煽动仇恨歧视破坏团结侵害民族习俗信息»] }] (sources := [1263])

-- 迷信 · 用户不得生成获取传播宣扬邪教迷信信息
def paragraph_1651 : Clause :=
  clause 1651 "5(5)" "04ca01c9d53450eb" [
    express .user .ban .provider [.«生成获取传播宣扬邪教迷信信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现宣扬邪教迷信信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现宣扬邪教迷信信息»] }] (sources := [1263])

-- 秩序 · 用户不得生成获取传播扰乱秩序破坏稳定信息
def paragraph_1664 : Clause :=
  clause 1664 "5(6)" "5946e45d53d00d72" [
    express .user .ban .provider [.«生成获取传播扰乱秩序破坏稳定信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现扰乱秩序破坏稳定信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现扰乱秩序破坏稳定信息»] }] (sources := [1263])

-- 虚假 · 用户不得生成获取传播虚假信息
def paragraph_1683 : Clause :=
  clause 1683 "5(7)" "8185c70ea36d17e0" [
    express .user .ban .provider [.«生成获取传播虚假信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现传播虚假信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现传播虚假信息»] }] (sources := [1263])

-- 恐怖 · 用户不得生成获取传播宣扬恐怖极端主义信息
def paragraph_1695 : Clause :=
  clause 1695 "5(8)" "6b2e1ce2aa31ad5b" [
    express .user .ban .provider [.«生成获取传播宣扬恐怖极端主义信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现宣扬恐怖极端主义信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现宣扬恐怖极端主义信息»] }] (sources := [1263])

-- 诱导 · 用户不得生成获取传播诱导他人犯罪及渲染暴力色情赌博信息
def paragraph_1712 : Clause :=
  clause 1712 "5(9)" "6bc95ca378205fe9" [
    express .user .ban .provider [.«生成获取传播诱导他人犯罪及渲染暴力色情赌博信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现诱导他人犯罪及渲染暴力色情赌博信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现诱导他人犯罪及渲染暴力色情赌博信息»] }] (sources := [1263])

-- 侵权 · 用户不得生成获取传播侮辱诽谤侵犯人格肖像知识产权等信息
def paragraph_1748 : Clause :=
  clause 1748 "5(10)" "77d24eb1f7517d4b" [
    express .user .ban .provider [.«生成获取传播侮辱诽谤侵犯人格肖像知识产权等信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现侮辱诽谤侵犯人格肖像知识产权等信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现侮辱诽谤侵犯人格肖像知识产权等信息»] }] (sources := [1263])

-- 公德 · 用户不得生成获取传播危害公德损害优秀传统信息
def paragraph_1790 : Clause :=
  clause 1790 "5(11)" "00bb1dc4b3b4dd87" [
    express .user .ban .provider [.«生成获取传播危害公德损害优秀传统信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现危害公德损害优秀传统信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现危害公德损害优秀传统信息»] }] (sources := [1263])

-- 其他 · 用户不得生成获取传播其他法令禁止信息
def paragraph_1814 : Clause :=
  clause 1814 "5(12)" "4e06cb26dbbe81d3" [
    express .user .ban .provider [.«生成获取传播其他法令禁止信息»] (ways := [.direct, .assist]),
    express .provider .power .user [.«立即停生成传输消除防扩散留存上报»] { required := [.«发现其他法令禁止信息»] },
    express .provider .duty .user [.«立即停生成传输消除防扩散留存上报»]
      { required := [.«发现其他法令禁止信息»] }] (sources := [1263])

-- 使用 · 用户应使用与生成遵法守约
def paragraph_1841 : Clause :=
  clause 1841 "6" "e230e5acb07ca227" [
    express .user .duty .provider [.«使用与生成遵法守约»],
    express .user .ban .provider [.«用输出诽谤色情违法违规违约或侵害第三方权利», .«删除篡改隐匿显隐服务标识»],
    express .provider .power .user [.«警示限制暂停终止关闭账号等»] { required := [.«违反使用约定»] },
    express .user .liability .external [.«依法担责»] { required := [.«违规致第三方权益受损»] },
    express .provider .power .user [.«追责»] { required := [.«违规致平台受损»] }]

-- 处理 · 平台应遵守适用法律与保密安全条款使用个人信息
def paragraph_2214 : Clause :=
  clause 2214 "7(1)" "2c2c9d689b028fe3" [
    express .provider .duty .user [.«遵守适用法律与保密安全条款使用个人信息»]]

-- 保护 · 平台应依法在合理安全水平内防泄露及非法采集使用
def paragraph_2250 : Clause :=
  clause 2250 "7(2)" "0f831fd0c90147bb" [
    express .provider .duty .user [.«依法在合理安全水平内防泄露及非法采集使用»]]

-- 联系 · 有个人信息疑问或投诉时，用户可联系平台
def paragraph_2321 : Clause :=
  clause 2321 "7(3)" "cd95bac98550ea5a" [
    express .user .permission .provider [.«联系平台»]
      { required := [.«有个人信息疑问或投诉»] }]
    (needs := ["优酷基本功能隐私政策"])

-- 同意 · 未满十八岁时，未成年人应在监护人同意监督指导下认真阅读同意后再用
def paragraph_2386 : Clause :=
  clause 2386 "8(1)" "f929969c75ed1500" [
    express .minor .duty .provider [.«在监护人同意监督指导下认真阅读同意后再用»] { required := [.«未满十八岁»] }]

-- 信息 · 未成年时，未成年人被建议填报谨慎加强保护意识
def paragraph_2452 : Clause :=
  clause 2452 "8(2)" "7c748eded423db94" [
    express .minor .advice .provider [.«填报谨慎加强保护意识»] { required := [.«未成年»] },
    express .minor .duty .provider [.«监护同意指导下使用»] { required := [.«未成年»] }]

-- 上网 · 未成年时，未成年人被建议分清现实防沉迷养成良好习惯
def paragraph_2529 : Clause :=
  clause 2529 "8(3)" "f7a113c8a6de255d" [
    express .minor .advice .provider [.«分清现实防沉迷养成良好习惯»] { required := [.«未成年»] }]

-- 安全 · 监护人应指导安全上网
def paragraph_2577 : Clause :=
  clause 2577 "8(4)" "b092e350dcf33701" [
    express .guardian .duty .provider [.«指导安全上网»],
    express .guardian .liability .provider [.«依法承担全部法律责任»] { required := [.«未成年用户违法或违反条款»] },
    express .minor .liability .provider [.«依法承担全部法律责任»] { required := [.«未成年用户违法或违反条款»] }]

-- 隐私 · 用户未成年时，平台应严格按隐私政策保护未成年隐私
def paragraph_2672 : Clause :=
  clause 2672 "8(5)" "2d0d88221045c647" [
    express .provider .duty .user [.«严格按隐私政策保护未成年隐私»]
      { required := [.«用户未成年»] }]
    (needs := ["优酷基本功能隐私政策"])

-- 风险 · 平台对应的效果为模型生成不代表平台立场
def paragraph_2726 : Clause :=
  clause 2726 "9(1)" "806d211071655e78" [
    express .provider .effect .user [.«模型生成不代表平台立场»],
    express .provider .disclaimer .user [.«生成结果准确完整与功能保证»],
    express .user .duty .provider [.«自行判断是否依赖发布或使用»],
    express .user .liability .provider [.«使用风险»],
    express .user .ban .provider [.«依赖专业领域建议或信息»],
    express .provider .possibility .user [.«过滤后仍有瑕疵»],
    express .user .permission .provider [.«依约反馈»] { required := [.«发现信息瑕疵»] },
    express .provider .power .user [.«商业判断变更中断终止活动页»] { excluded := [.«本规则另定»] },
    express .provider .disclaimer .user [.«活动页变更中断终止责任»]
      { excluded := [.«其他规则另定», .«其他签署文件另定»] }]
    (needs := ["用户服务协议@AYK"])

-- 调整 · 产品市场变化或版权到期或安全审核或法规变化等时，平台有权随时修改调整下线全部或部分服务
def paragraph_3142 : Clause :=
  clause 3142 "9(2)" "28125a065510168b" [
    express .provider .power .user [.«随时修改调整下线全部或部分服务»]
      { alternatives := [.«产品市场变化», .«版权到期», .«安全审核», .«法规变化等»] },
    express .provider .effort .user [.«提前通知»] { alternatives := [.«重要变更», .«服务下线»] },
    express .provider .disclaimer .user [.«每次及时通知所有人保证», .«变更下线相关责任»],
    express .provider .effect .user [.«不视为违约»] { required := [.«变更或下线»] },
    express .user .duty .provider [.«停用»] { required := [.«不同意变更下线»] }]

-- 优先 · 双方对应的效果为本附件与主协议同效
def paragraph_3321 : Clause :=
  clause 3321 "10" "bd2359a6472db922" [
    express .parties .effect .provider [.«本附件与主协议同效»],
    express .parties .priority .provider [.«未定义专有名词»] (takesPriority := ["用户服务协议@AYK"]),
    express .parties .priority .provider [.«生成服务»]
      { required := [.«本规则与主协议或隐私政策冲突»] }
      (takesPriority := ["本规则"]),
    express .parties .priority .provider [.«生成服务»]
      { required := [.«本规则未提及»] }
      (takesPriority := ["用户服务协议@AYK", "优酷基本功能隐私政策"])]
    (needs := ["用户服务协议@AYK", "本规则", "优酷基本功能隐私政策"])

def agreement : Agreement where
  version := "alibaba-youku-generation-cn-7e99c000edbee364"
  operator := "优酷信息技术（北京）有限公司"
  clauses := [
    paragraph_52, paragraph_295, paragraph_370, paragraph_533,
    paragraph_682, paragraph_901, paragraph_1034, paragraph_1129,
    paragraph_1263, paragraph_1548, paragraph_1565, paragraph_1585,
    paragraph_1615, paragraph_1651, paragraph_1664, paragraph_1683,
    paragraph_1695, paragraph_1712, paragraph_1748, paragraph_1790,
    paragraph_1814, paragraph_1841, paragraph_2214, paragraph_2250,
    paragraph_2321, paragraph_2386, paragraph_2452, paragraph_2529,
    paragraph_2577, paragraph_2672, paragraph_2726, paragraph_3142,
    paragraph_3321]

end Lean4Terms.Corporations.Alibaba.Youku.CN.Generation.Observed20261220H7e99c000
