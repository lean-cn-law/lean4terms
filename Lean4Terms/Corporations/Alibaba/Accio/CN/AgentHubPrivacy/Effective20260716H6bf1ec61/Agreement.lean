import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61

open Lean4Terms.Agreements

-- 主体 · 双方对应的效果为引言指杭州地网制定本政策
def paragraph_86 : Clause :=
  clause 86 "@86" "c240b83692d58e74" [
    express .parties .effect .provider [.«引言指杭州地网制定本政策»],
    express .provider .duty .user [.«依法采取相应安全措施»]]

-- 说明 · 用户被建议使用前细读理解尤其加粗标注并同意
def paragraph_305 : Clause :=
  clause 305 "@305" "55585fd7ab4e6396" [
    express .user .advice .provider [.«使用前细读理解尤其加粗标注并同意»],
    express .provider .effort .user [.«尽量简明解释»],
    express .user .permission .provider [.«经文末方式联系»]]

-- 同意 · 同意隐私政策时，用户对应的效果为知悉必要信息并授权收用
def paragraph_455 : Clause :=
  clause 455 "@455" "77716a3a5f6fa1dc" [
    express .user .effect .provider [.«知悉必要信息并授权收用»] { required := [.«同意隐私政策»] },
    express .parties .effect .provider [.«非单独同意扩展功能和非必要处理»] { required := [.«同意隐私政策»] },
    express .provider .duty .user [.«依实际使用单独征求同意»]
      { alternatives := [.«开启额外功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 目录 · 本政策包括范围收用对外提供权利存储更新未成年联系及定义
def paragraph_586 : Clause :=
  clause 586 "@586" "c0d26f65904b147d" [] (reason := "本政策包括范围收用对外提供权利存储更新未成年联系及定义")

-- 范围 · 双方对应的效果为第一部分指杭州阿里巴巴海外数字商业提供大陆技术服务
def paragraph_683 : Clause :=
  clause 683 "@683" "d438b28187220f77" [
    express .parties .effect .provider [.«第一部分指杭州阿里巴巴海外数字商业提供大陆技术服务»],
    express .parties .effect .provider [.«单独服务另适用相应政策»] { required := [.«另有独立政策»] }]

-- 海外 · 注册地大陆以外，排除本政策明示收用活动时，双方对应的效果为本政策不适用
def paragraph_869 : Clause :=
  clause 869 "@869" "d46b55fa6eb80fa4" [
    express .parties .effect .provider [.«本政策不适用»]
      { required := [.«注册地大陆以外»],
        excluded := [.«本政策明示收用活动»] }]

-- 收用 · 下列类别依功能需要或可能需要收集使用
def paragraph_967 : Clause :=
  clause 967 "@967" "93dab59792ab588e" [] (reason := "下列类别依功能需要或可能需要收集使用")

-- 登录 · 使用Hub时，用户应使用工作端账户登录
def paragraph_1027 : Clause :=
  clause 1027 "@1027" "2bd9c28b126ca429" [
    express .user .duty .provider [.«使用工作端账户登录»] { required := [.«使用Hub»] },
    express .provider .effect .user [.«取得标识昵称等验证并创建Hub账户»] { required := [.«使用工作端账号登录Hub»] },
    express .user .effect .provider [.«无法正常使用Hub服务»] { excluded := [.«持有工作端账号»] },
    express .user .effect .provider [.«无法正常使用Hub服务»] { required := [.«不同意工作端登录»] }]

-- 技能 · 使用上传管理技能或智能体时处理下列资料
def paragraph_1209 : Clause :=
  clause 1209 "@1209" "f6f9909fdb6d43c5" [] (reason := "使用上传管理技能或智能体时处理下列资料")

-- 内容 · 上传管理或使用技能智能体时，平台对应的效果为收处理描述代码配置资源用于存储展示分发
def paragraph_1281 : Clause :=
  clause 1281 "1" "60585fe9de3a9be8" [
    express .provider .effect .user [.«收处理描述代码配置资源用于存储展示分发»]
      { required := [.«上传管理或使用技能智能体»] }] (sources := [1209])

-- 日志 · 上传管理或使用技能智能体时，平台对应的效果为收上传修改下载访问操作供运行追溯
def paragraph_1341 : Clause :=
  clause 1341 "2" "2a6e6571ca8e4f1a" [
    express .provider .effect .user [.«收上传修改下载访问操作供运行追溯»]
      { required := [.«上传管理或使用技能智能体»] }] (sources := [1209])

-- 设备 · 上传管理或使用技能智能体时，平台对应的效果为经浏览器自动收集机型硬件标识系统无线网络及日志等供安全优化
def paragraph_1402 : Clause :=
  clause 1402 "3" "8cc03da0de5e2012" [
    express .provider .effect .user [.«经浏览器自动收集机型硬件标识系统无线网络及日志等供安全优化»]
      { required := [.«上传管理或使用技能智能体»] }] (sources := [1209])

-- 客服 · 联系平台或申请争议处理时，用户应先核账户信息
def paragraph_1570 : Clause :=
  clause 1570 "@1570" "0b6543cbdd735131" [
    express .user .duty .provider [.«先核账户信息»] { alternatives := [.«联系平台», .«申请争议处理»] },
    express .provider .possibility .user [.«记录通信通话及联系方式»] { alternatives := [.«联系平台», .«申请争议处理»] }]

-- 安全 · 风险识别验证防范时，平台对应的效果为内嵌关联安全SDK在关键环节收设备网络和行为序列
def paragraph_1698 : Clause :=
  clause 1698 "@1698" "d2ca34aa3dab0d3d" [
    express .provider .effect .user [.«内嵌关联安全SDK在关键环节收设备网络和行为序列»] { required := [.«风险识别验证防范»] },
    express .provider .possibility .user [.«整合会员设备日志及经授权或依法共享信息并后台采设备标识»]
      { required := [.«风险识别验证防范»] },
    express .provider .duty .user [.«依法记录审计分析处置»] { required := [.«安全必要»] }]

-- 权限 · 使用特定功能时，平台对应的效果为请求系统权限
def paragraph_2042 : Clause :=
  clause 2042 "1@2042" "d1b845f9019ceabf" [
    express .provider .effect .user [.«请求系统权限»] { required := [.«使用特定功能»] },
    express .user .permission .provider [.«拒绝授权»],
    express .user .possibility .provider [.«相关功能不可用»] { required := [.«拒绝权限»] }]

-- 存储 · 授予存储权限时，平台对应的效果为读写设备文件供上传或保存下载
def paragraph_2103 : Clause :=
  clause 2103 "@2103" "abfb6f5c103efa41" [
    express .provider .effect .user [.«读写设备文件供上传或保存下载»]
      { required := [.«授予存储权限»] }] (sources := [2042])

-- 剪贴 · 排除主动触发复制等操作时，平台不得使用剪贴板
def paragraph_2149 : Clause :=
  clause 2149 "@2149" "3ae0eb45dc8a3d69" [
    express .provider .ban .user [.«使用剪贴板»] { excluded := [.«主动触发复制等操作»] }] (sources := [2042])

-- 本地 · 平台对应的效果为写入必要Cookie及本地会话存储用作运行登录偏好与风控
def paragraph_2181 : Clause :=
  clause 2181 "2@2181" "3bba002d2a1577e8" [
    express .provider .effect .user [.«写入必要Cookie及本地会话存储用作运行登录偏好与风控»],
    express .provider .ban .user [.«第三方营销技术跟踪站外浏览»]]

-- 对外 · 排除法定必要共享或明确同意共享或关联必要共享时，平台不得向外部共享个人信息
def paragraph_2342 : Clause :=
  clause 2342 "@2342" "a86edd98cebe8db1" [
    express .provider .ban .user [.«向外部共享个人信息»] { excluded := [.«法定必要共享», .«明确同意共享», .«关联必要共享»] }]

-- 法定 · 法律诉讼争议解决必要或行政司法机关依法要求或履行其他法定义务必要时，平台可能依法共享
def paragraph_2381 : Clause :=
  clause 2381 "1@2381" "13787ddd2ab88f09" [
    express .provider .possibility .user [.«依法共享»]
      { alternatives := [.«法律诉讼争议解决必要», .«行政司法机关依法要求», .«履行其他法定义务必要»] }] (sources := [2342])

-- 同意 · 明确同意共享时，平台对应的效果为与其他方共享
def paragraph_2463 : Clause :=
  clause 2463 "2@2463" "6e682793584813d9" [
    express .provider .effect .user [.«与其他方共享»] { required := [.«明确同意共享»] }] (sources := [2342])

-- 关联 · 下列为关联公司共享及提醒
def paragraph_2505 : Clause :=
  clause 2505 "3@2505" "6b2d3ea90ac21ae4" [] (sources := [2342]) (reason := "下列为关联公司共享及提醒")

-- 提供 · 平台对应的效果为部分服务由关联方提供
def paragraph_2518 : Clause :=
  clause 2518 "@2518" "322bf16e8a9f0265" [
    express .provider .effect .user [.«部分服务由关联方提供»],
    express .provider .possibility .user [.«共享必要账户实名状态等信息»] { required := [.«关联提供服务»] },
    express .provider .ban .user [.«超必要共享»] { required := [.«关联提供服务»] }] (sources := [2505])

-- 验证 · 受托实名验证时，相关主体可仅必要范围接触证件信息
def paragraph_2606 : Clause :=
  clause 2606 "@2606" "01a4086e579abdbe" [
    express .group .permission .user [.«仅必要范围接触证件信息»] { required := [.«受托实名验证»] },
    express .group .duty .user [.«遵守安全规定并验证后留六个月删除»]
      { required := [.«受托实名验证», .«验证完成»] }] (sources := [2505])

-- 提醒 · 自愿分享本人或他人个人或敏感信息时，用户被建议谨慎决定
def paragraph_2692 : Clause :=
  clause 2692 "@2692" "199d6d8fd621b528" [
    express .user .advice .provider [.«谨慎决定»]
      { required := [.«自愿分享本人或他人个人或敏感信息»] }] (sources := [2505])

-- 委托 · 符合法律且政策声明合法正当必要特定明确目的时，平台可能委托关联方或伙伴处理以代提供服务职能
def paragraph_2768 : Clause :=
  clause 2768 "@2768" "0a8da15b2b3b7893" [
    express .provider .possibility .user [.«委托关联方或伙伴处理以代提供服务职能»]
      { required := [.«符合法律», .«政策声明合法正当必要特定明确目的»] },
    express .provider .duty .user [.«协议限制不得超委托范围使用»] { required := [.«委托处理»] },
    express .external .ban .user [.«超职责必要范围接触»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征求同意»] { required := [.«拟超委托用途»] }] (needs := ["个人信息保护法"])

-- 伙伴 · 现列授权伙伴如下
def paragraph_2968 : Clause :=
  clause 2968 "@2968" "13636fcf03e27b81" [] (reason := "现列授权伙伴如下")

-- 技术 · 托管存储安全等基础支持时，平台对应的效果为发送信息给含关联方在内的技术服务商处理
def paragraph_2986 : Clause :=
  clause 2986 "@2986" "00120600d7a80e8a" [
    express .provider .effect .user [.«发送信息给含关联方在内的技术服务商处理»]
      { required := [.«托管存储安全等基础支持»] }] (sources := [2968])

-- 嵌入 · 平台对应的效果为为稳定及实现功能内嵌授权伙伴SDK等
def paragraph_3069 : Clause :=
  clause 3069 "@3069" "b47abadcc671fe2a" [
    express .provider .effect .user [.«为稳定及实现功能内嵌授权伙伴SDK等»]]

-- 转移 · 合并分立解散破产需转移时，平台应告知接收方名称联系
def paragraph_3145 : Clause :=
  clause 3145 "@3145" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收方名称联系»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行政策法定义务»] { required := [.«接收转移»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«接收后更改目的或方式»] }]

-- 披露 · 排除主动选择及另行同意或认定违法或认定严重违约或保护用户公众人身财产时，平台不得公开披露
def paragraph_3257 : Clause :=
  clause 3257 "@3257" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露»]
      { excluded := [.«主动选择及另行同意», .«认定违法», .«认定严重违约», .«保护用户公众人身财产»] }]

-- 主动 · 主动选择及另行同意时，平台可能公开披露
def paragraph_3280 : Clause :=
  clause 3280 "1@3280" "1837d5a705480718" [
    express .provider .possibility .user [.«公开披露»]
      { required := [.«主动选择及另行同意»] }] (sources := [3257])

-- 安全 · 认定违法或认定严重违约或保护用户公众人身财产时，平台可能披露信息含违规及措施
def paragraph_3320 : Clause :=
  clause 3320 "2@3320" "15a1bc42865619de" [
    express .provider .possibility .user [.«披露信息含违规及措施»]
      { alternatives := [.«认定违法», .«认定严重违约», .«保护用户公众人身财产»] }] (sources := [3257])

-- 权利 · 符合法律要求时，平台应响应信息管理请求
def paragraph_3423 : Clause :=
  clause 3423 "@3423" "6fb448475d733323" [
    express .provider .duty .user [.«响应信息管理请求»] { required := [.«符合法律要求»] }]

-- 查阅 · 用户可查阅更正补充信息
def paragraph_3478 : Clause :=
  clause 3478 "@3478" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充信息»]]

-- 基本 · 用户可登录设置或个人中心查改基本资料
def paragraph_3501 : Clause :=
  clause 3501 "@3501" "63afdfc441bf6503" [
    express .user .permission .provider [.«登录设置或个人中心查改基本资料»]] (sources := [3478])

-- 实名 · 更正实名信息时，用户应联系客服提交新材料审核
def paragraph_3573 : Clause :=
  clause 3573 "@3573" "98ef28e937faaf21" [
    express .user .duty .provider [.«联系客服提交新材料审核»] { required := [.«更正实名信息»] }] (sources := [3478])

-- 删除 · 用户可经查改路径删除部分信息、申请注销删除全部信息
def paragraph_3627 : Clause :=
  clause 3627 "@3627" "f728a895d627957e" [
    express .user .permission .provider [.«经查改路径删除部分信息», .«申请注销删除全部信息»]]

-- 客服 · 以下分别可向客服请求删除
def paragraph_3680 : Clause :=
  clause 3680 "@3680" "59d15f015e646d17" [] (reason := "以下分别可向客服请求删除")

-- 违法 · 平台处理违法时，用户可向客服请求删除信息
def paragraph_3712 : Clause :=
  clause 3712 "1@3712" "c9a2cceecda9e4c3" [
    express .user .permission .provider [.«向客服请求删除信息»]
      { required := [.«平台处理违法»] }] (sources := [3680])

-- 同意 · 收集使用，排除明确同意收用时，用户可向客服请求删除信息
def paragraph_3736 : Clause :=
  clause 3736 "2@3736" "6b1185d8d5144138" [
    express .user .permission .provider [.«向客服请求删除信息»]
      { required := [.«收集使用»],
        excluded := [.«明确同意收用»] }] (sources := [3680])

-- 违约 · 处理严重违约时，用户可向客服请求删除信息
def paragraph_3767 : Clause :=
  clause 3767 "3@3767" "faf5b3878927ab1f" [
    express .user .permission .provider [.«向客服请求删除信息»]
      { required := [.«处理严重违约»] }] (sources := [3680])

-- 目的 · 目的实现或目的无法实现或不再必要时，用户可向客服请求删除信息
def paragraph_3795 : Clause :=
  clause 3795 "4" "00509902a562878f" [
    express .user .permission .provider [.«向客服请求删除信息»]
      { alternatives := [.«目的实现», .«目的无法实现», .«不再必要»] }] (sources := [3680])

-- 期限 · 停止提供产品服务或保存期限届满时，用户可向客服请求删除信息
def paragraph_3830 : Clause :=
  clause 3830 "5" "b59c5bcc9b3113e0" [
    express .user .permission .provider [.«向客服请求删除信息»]
      { alternatives := [.«停止提供产品服务», .«保存期限届满»] }] (sources := [3680])

-- 撤回 · 用户可变更撤回收集处理授权
def paragraph_3869 : Clause :=
  clause 3869 "@3869" "2b56787fb5713e3b" [
    express .user .permission .provider [.«变更撤回收集处理授权»]]

-- 设备 · 用户可系统关闭相机存储等撤回相关收集授权
def paragraph_3905 : Clause :=
  clause 3905 "@3905" "388fe07c8463badd" [
    express .user .permission .provider [.«系统关闭相机存储等撤回相关收集授权»]] (sources := [3869])

-- 注销 · 用户可注销撤回全部持续收集授权
def paragraph_3948 : Clause :=
  clause 3948 "@3948" "3a928da7b0afafaa" [
    express .user .permission .provider [.«注销撤回全部持续收集授权»]] (sources := [3869])

-- 后果 · 用户可联系平台注销
def paragraph_3991 : Clause :=
  clause 3991 "@3991" "5249784b2d8f3185" [
    express .user .permission .provider [.«联系平台注销»],
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化个人信息»] { required := [.«用户已注销账户»] }]

-- 自动 · 部分业务时，平台可能仅以非人工机制决策
def paragraph_4064 : Clause :=
  clause 4064 "@4064" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅以非人工机制决策»] { required := [.«部分业务»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 联系 · 本项举例与第八部分列举渠道不同
def paragraph_4139 : Clause :=
  clause 4139 "@4139" "aff5dcfde1b7e506" [
    express .user .permission .provider [.«依第八部分提出申请», .«经报告邮箱或在线客服提出申请»]
      { required := [.«个人信息权利申请»] },
    express .anyone .permission .provider [.«经第八部分提出申请»]
      { required := [.«属监护近亲属或其他有权主体», .«个人信息权利申请»] }]

-- 核验 · 收到权利请求时，平台有权先验证身份含账户核验书面请求再处理
def paragraph_4263 : Clause :=
  clause 4263 "@4263" "65610ee63564c6d9" [
    express .provider .power .user [.«先验证身份含账户核验书面请求再处理»] { required := [.«收到权利请求»] }]

-- 费用 · 请求合理时，平台对应的效果为原则免费
def paragraph_4344 : Clause :=
  clause 4344 "@4344" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«请求合理»] },
    express .provider .power .user [.«酌情收费»] { required := [.«重复多次且超合理限度»] },
    express .provider .power .user [.«拒绝请求»]
      { alternatives := [.«信息与身份无直接关联», .«无合理理由重复», .«技术负担过重», .«危及他人合法权益», .«请求不切实际»] }]

-- 留存 · 例举网络日志最低六个月不外推全部信息
def paragraph_4502 : Clause :=
  clause 4502 "@4502" "95ba60d1849df7f3" [
    express .provider .ban .user [.«超目的必要期限留存»] { excluded := [.«法定强制留存»] },
    express .parties .effect .provider [.«所引相关网络日志下限六个月»]] (needs := ["文列网络安全法第21条"])

-- 地点 · 双方对应的效果为服务仅面向中国大陆且原则大陆服务器存储
def paragraph_4620 : Clause :=
  clause 4620 "@4620" "79254605064801ff" [
    express .parties .effect .provider [.«服务仅面向中国大陆且原则大陆服务器存储»],
    express .provider .duty .user [.«履行法定义务后再出境»] { required := [.«向境外实体提供»] }]

-- 法定 · 已履行法定义务且适用法明定出境时，平台对应的效果为向境外实体提供
def paragraph_4706 : Clause :=
  clause 4706 "1@4706" "213e623aa26b87ff" [
    express .provider .effect .user [.«向境外实体提供»]
      { required := [.«已履行法定义务», .«适用法明定出境»] }] (sources := [4620])

-- 同意 · 已履行法定义务且单独同意出境时，平台对应的效果为向境外实体提供
def paragraph_4721 : Clause :=
  clause 4721 "2@4721" "d13c44e1bb709f9f" [
    express .provider .effect .user [.«向境外实体提供»]
      { required := [.«已履行法定义务», .«单独同意出境»] }] (sources := [4620])

-- 主动 · 已履行法定义务且个人主动跨境传输时，平台对应的效果为向境外实体提供
def paragraph_4734 : Clause :=
  clause 4734 "3@4734" "ffd4d142675a8468" [
    express .provider .effect .user [.«向境外实体提供»]
      { required := [.«已履行法定义务», .«个人主动跨境传输»] }] (sources := [4620])

-- 技术 · 平台对应的效果为声明采取合理行业安全措施及重要系统等保三级以上测评
def paragraph_4766 : Clause :=
  clause 4766 "1@4766" "cc4a350e48390ba1" [
    express .provider .effect .user [.«声明采取合理行业安全措施及重要系统等保三级以上测评»]]

-- 管理 · 平台对应的效果为声明从组织制度人员技术建生命周期安全体系
def paragraph_4873 : Clause :=
  clause 4873 "2@4873" "b0f0432351a64cfc" [
    express .provider .effect .user [.«声明从组织制度人员技术建生命周期安全体系»]]

-- 事件 · 防护设施破坏致违规访问披露篡毁且损害合法权益时，平台应及时启动预案采取合理必要措施
def paragraph_4960 : Clause :=
  clause 4960 "3@4960" "885686acb26f5555" [
    express .provider .duty .user [.«及时启动预案采取合理必要措施»]
      { required := [.«防护设施破坏致违规访问披露篡毁», .«损害合法权益»] }]

-- 风险 · 用户被建议保护信息仅必要提供谨慎第三方交易
def paragraph_5068 : Clause :=
  clause 5068 "4@5068" "b3016733b0a6d9bd" [
    express .user .advice .provider [.«保护信息仅必要提供谨慎第三方交易»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联系国际站内控团队
def paragraph_5181 : Clause :=
  clause 5181 "4@5181" "949cb3ff164b2097" [
    express .user .advice .provider [.«立即联系国际站内控团队»] { required := [.«担心信息泄露»] }]

-- 更新 · 平台有权按新服务流程调整更新政策
def paragraph_5249 : Clause :=
  clause 5249 "@5249" "2daf03edb1d702da" [
    express .provider .power .user [.«按新服务流程调整更新政策»],
    express .provider .ban .user [.«限制现有权利»] { excluded := [.«明确同意»] }]

-- 通知 · 重大变更时，平台应更显著通知
def paragraph_5352 : Clause :=
  clause 5352 "@5352" "2aa2686aa2cac118" [
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 所列非穷尽
def paragraph_5374 : Clause :=
  clause 5374 "@5374" "184ee70294e63202" [] (reason := "所列非穷尽")

-- 模式 · 业务模式目的种类方式重大变化时，双方对应的效果为属重大变更
def paragraph_5392 : Clause :=
  clause 5392 "1@5392" "c88deb7709f7e96b" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«业务模式目的种类方式重大变化»] }] (sources := [5374])

-- 主体 · 业务或并购更换主体且改变原目的方式时，双方对应的效果为属重大变更
def paragraph_5441 : Clause :=
  clause 5441 "2@5441" "1e60bd84e809ea81" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«业务或并购更换主体且改变原目的方式»] }] (sources := [5374])

-- 对象 · 共享或披露主要对象变化时，双方对应的效果为属重大变更
def paragraph_5488 : Clause :=
  clause 5488 "3@5488" "6fcbcf362820568e" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«共享或披露主要对象变化»] }] (sources := [5374])

-- 权利 · 权利行使重大变化时，双方对应的效果为属重大变更
def paragraph_5513 : Clause :=
  clause 5513 "4@5513" "b15176be5fc38808" [
    express .parties .effect .provider [.«属重大变更»] { required := [.«权利行使重大变化»] }] (sources := [5374])

-- 联系 · 负责人联系方式及投诉渠道变化时，双方对应的效果为属重大变更
def paragraph_5538 : Clause :=
  clause 5538 "5@5538" "a21a38c2cc2de68e" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«负责人联系方式及投诉渠道变化»] }] (sources := [5374])

-- 影响 · 评估表明重大权益影响时，双方对应的效果为属重大变更
def paragraph_5569 : Clause :=
  clause 5569 "6" "969cc4fbbf8025e2" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«评估表明重大权益影响»] }] (sources := [5374])

-- 未成 · 平台不得向未满十八者提供服务
def paragraph_5612 : Clause :=
  clause 5612 "@5612" "5374f1a652008bf0" [
    express .provider .ban .user [.«向未满十八者提供服务»],
    express .minor .ban .provider [.«注册登录或使用»] { required := [.«未满十八»] }]

-- 监护 · 发现未成年人未经监护同意使用时，监护人应立即按第八部分通知
def paragraph_5664 : Clause :=
  clause 5664 "@5664" "fd3c451dc8bd1a08" [
    express .guardian .duty .provider [.«立即按第八部分通知»] { required := [.«发现未成年人未经监护同意使用»] },
    express .provider .duty .minor [.«停服并依法删除信息»] { required := [.«核实未经监护同意使用»] }]

-- 回复 · 区分限于下列渠道或兼含第四部分指引
def paragraph_5757 : Clause :=
  clause 5757 "@5757" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内回复»]
      { required := [.«属政策或权利相关», .«经第八部分渠道联系»] } (reading := .articleEightOnly),
    express .provider .duty .user [.«十五天内回复»]
      { required := [.«属政策或权利相关»],
        alternatives := [.«经第八部分渠道联系», .«经第四部分举例渠道申请»] } (reading := .crossReferencedContacts)]

-- 内控 · 政策疑问意见建议时，用户可通过国际站内控联系
def paragraph_5788 : Clause :=
  clause 5788 "1@5788" "8620696e41bdd50b" [
    express .user .permission .provider [.«通过国际站内控联系»]
      { required := [.«政策疑问意见建议»] }] (sources := [5757])

-- 机构 · 平台对应的效果为设个人信息保护专职部门
def paragraph_5831 : Clause :=
  clause 5831 "2@5831" "cf8c80ea809a4b4d" [
    express .provider .effect .user [.«设个人信息保护专职部门»]] (sources := [5757])

-- 邮件 · 用户可经客户邮箱联系保护部门
def paragraph_5862 : Clause :=
  clause 5862 "2(1)" "8f4bf94d0b226d4a" [
    express .user .permission .provider [.«经客户邮箱联系保护部门»],
    express .user .advice .provider [.«主题注明Hub个人信息保护并说明事实»]
      { required := [.«发邮件联系»] }] (sources := [5831])

-- 邮寄 · 用户可邮寄杭州余杭法务服务台
def paragraph_5948 : Clause :=
  clause 5948 "2(2)" "ed68bf021fd0fc00" [
    express .user .permission .provider [.«邮寄杭州余杭法务服务台»],
    express .provider .possibility .user [.«不予回复»]
      { excluded := [.«属政策或权利相关»] }] (sources := [5831])

-- 争议 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_6017 : Clause :=
  clause 6017 "2@6017" "2f7496df7307b223" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«不满意回复»] }]

-- 大陆 · 双方对应的效果为境内不含港澳台
def paragraph_6097 : Clause :=
  clause 6097 "@6097" "db6e27acd02f7e74" [
    express .parties .effect .provider [.«境内不含港澳台»]]

-- 个人 · 双方对应的效果为可识别自然人记录不含匿名信息
def paragraph_6149 : Clause :=
  clause 6149 "@6149" "a320eff9a647cc7a" [
    express .parties .effect .provider [.«可识别自然人记录不含匿名信息»]]

-- 敏感 · 双方对应的效果为易损尊严人财安全含生物宗教身份医疗金融轨迹及未满十四信息
def paragraph_6201 : Clause :=
  clause 6201 "@6201" "4f368cc3c5295d47" [
    express .parties .effect .provider [.«易损尊严人财安全含生物宗教身份医疗金融轨迹及未满十四信息»]]

-- 用户 · 双方对应的效果为指获授权用户或其他相关方
def paragraph_6307 : Clause :=
  clause 6307 "@6307" "02f4db4ab36927b2" [
    express .parties .effect .provider [.«指获授权用户或其他相关方»]]

-- 设备 · 双方对应的效果为涵盖标识应用参数系统及网络信息以实际为准
def paragraph_6355 : Clause :=
  clause 6355 "@6355" "f5b66d296c798235" [
    express .parties .effect .provider [.«涵盖标识应用参数系统及网络信息以实际为准»]]

-- 日志 · 双方对应的效果为含浏览点击搜索收藏发布及地址浏览器运营商语言时间
def paragraph_6531 : Clause :=
  clause 6531 "@6531" "c12869c160258cbd" [
    express .parties .effect .provider [.«含浏览点击搜索收藏发布及地址浏览器运营商语言时间»]]

-- 去标识 · 双方对应的效果为不借额外信息无法识别
def paragraph_6600 : Clause :=
  clause 6600 "@6600" "3629a484b066cbab" [
    express .parties .effect .provider [.«不借额外信息无法识别»]]

-- 匿名 · 双方对应的效果为无法识别且不能复原
def paragraph_6642 : Clause :=
  clause 6642 "@6642" "73d2f94a367d2b8c" [
    express .parties .effect .provider [.«无法识别且不能复原»]]

def agreement : Agreement where
  version := "alibaba-accio-agenthubprivacy-cn-6bf1ec61ba03465a"
  operator := "引言列杭州地网互联网产业有限公司，第一部分列杭州阿里巴巴海外数字商业有限公司"
  clauses := [
    paragraph_86, paragraph_305, paragraph_455, paragraph_586,
    paragraph_683, paragraph_869, paragraph_967, paragraph_1027,
    paragraph_1209, paragraph_1281, paragraph_1341, paragraph_1402,
    paragraph_1570, paragraph_1698, paragraph_2042, paragraph_2103,
    paragraph_2149, paragraph_2181, paragraph_2342, paragraph_2381,
    paragraph_2463, paragraph_2505, paragraph_2518, paragraph_2606,
    paragraph_2692, paragraph_2768, paragraph_2968, paragraph_2986,
    paragraph_3069, paragraph_3145, paragraph_3257, paragraph_3280,
    paragraph_3320, paragraph_3423, paragraph_3478, paragraph_3501,
    paragraph_3573, paragraph_3627, paragraph_3680, paragraph_3712,
    paragraph_3736, paragraph_3767, paragraph_3795, paragraph_3830,
    paragraph_3869, paragraph_3905, paragraph_3948, paragraph_3991,
    paragraph_4064, paragraph_4139, paragraph_4263, paragraph_4344,
    paragraph_4502, paragraph_4620, paragraph_4706, paragraph_4721,
    paragraph_4734, paragraph_4766, paragraph_4873, paragraph_4960,
    paragraph_5068, paragraph_5181, paragraph_5249, paragraph_5352,
    paragraph_5374, paragraph_5392, paragraph_5441, paragraph_5488,
    paragraph_5513, paragraph_5538, paragraph_5569, paragraph_5612,
    paragraph_5664, paragraph_5757, paragraph_5788, paragraph_5831,
    paragraph_5862, paragraph_5948, paragraph_6017, paragraph_6097,
    paragraph_6149, paragraph_6201, paragraph_6307, paragraph_6355,
    paragraph_6531, paragraph_6600, paragraph_6642]

end Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61
