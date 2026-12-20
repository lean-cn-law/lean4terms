import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.US.OpenPlatform.Updated20261028H5fb1b971

open Lean4Terms.Agreements

-- 日期 · 页头标示最后更新时间
def paragraph_2439 : Clause :=
  clause 2439 "@2439" "4396ce35f28b799e" [] (reason := "页头标示最后更新时间")

-- 主体 · 双方对应的效果为公司与接受或访问使用的个人或实体客户签署含链接条款的协议
def paragraph_2459 : Clause :=
  clause 2459 "@2459" "19c9e768cad205c2" [
    express .parties .effect .provider [.«公司与接受或访问使用的个人或实体客户签署含链接条款的协议»]] (needs := ["其他URL条款"])

-- 定义 · 双方及术语细见第十四节或文档
def paragraph_2795 : Clause :=
  clause 2795 "@2795" "56ce75bc1d4d4760" [] (needs := ["相关文档"]) (reason := "双方及术语细见第十四节或文档")

-- 生效 · 点击接受或订立纳入本协议的其他协议或访问平台或访问并使用服务时，双方对应的效果为协议生效
def paragraph_2998 : Clause :=
  clause 2998 "@2998" "56240127ab6bb535" [
    express .parties .effect .provider [.«协议生效»]
      { alternatives := [.«点击接受», .«订立纳入本协议的其他协议», .«访问平台», .«访问并使用服务»] }]

-- 点击 · 点击接受时，双方对应的效果为协议生效
def paragraph_3040 : Clause :=
  clause 3040 "(i)" "4397b866183a063d" [
    express .parties .effect .provider [.«协议生效»] { required := [.«点击接受»] }] (sources := [2998])

-- 并入 · 订立纳入本协议的其他协议时，双方对应的效果为协议生效
def paragraph_3095 : Clause :=
  clause 3095 "(ii)" "5434007ef563cd09" [
    express .parties .effect .provider [.«协议生效»]
      { required := [.«订立纳入本协议的其他协议»] }] (sources := [2998])

-- 访问 · 访问平台时，双方对应的效果为协议生效
def paragraph_3168 : Clause :=
  clause 3168 "(iii)" "5a6e4e3b60e86cc0" [
    express .parties .effect .provider [.«协议生效»] { required := [.«访问平台»] }] (sources := [2998])

-- 使用 · 访问并使用服务时，双方对应的效果为协议生效
def paragraph_3216 : Clause :=
  clause 3216 "(iv)" "6234504d1ada1bb6" [
    express .parties .effect .provider [.«协议生效»] { required := [.«访问并使用服务»] }] (sources := [2998])

-- 代表 · 代表客户接受时，用户应保证有约束客户的充分法定权限
def paragraph_3370 : Clause :=
  clause 3370 "(a)" "e8202f974e034b81" [
    express .user .duty .provider [.«保证有约束客户的充分法定权限»] { required := [.«代表客户接受»] }]

-- 阅读 · 代表客户接受时，用户应保证已读理解
def paragraph_3440 : Clause :=
  clause 3440 "(b)" "6b3296ee7be68680" [
    express .user .duty .provider [.«保证已读理解»] { required := [.«代表客户接受»] }]

-- 代理 · 代表客户接受时，用户应保证代表客户同意
def paragraph_3493 : Clause :=
  clause 3493 "(c)" "741ebb94c29b355c" [
    express .user .duty .provider [.«保证代表客户同意»] { required := [.«代表客户接受»] }]

-- 无权 · 排除有约束客户的法定权限时，用户不得接受或访问使用服务
def paragraph_3616 : Clause :=
  clause 3616 "(i)@3616" "ab8d3ed50903f6b0" [
    express .user .ban .provider [.«接受或访问使用服务»] { excluded := [.«有约束客户的法定权限»] }]

-- 年龄 · 排除达居住国法定年龄时，用户不得接受或访问使用服务
def paragraph_3674 : Clause :=
  clause 3674 "(ii)@3674" "6e34c1314b12782b" [
    express .user .ban .provider [.«接受或访问使用服务»] { excluded := [.«达居住国法定年龄»] }]

-- 法律 · 居住地或访问地等适用法禁止时，用户不得接受或访问使用服务
def paragraph_3743 : Clause :=
  clause 3743 "(iii)@3743" "94587040a7cdb9ac" [
    express .user .ban .provider [.«接受或访问使用服务»] { required := [.«居住地或访问地等适用法禁止»] }]

-- 修订 · 平台有权不时更新协议含链接条款
def paragraph_3934 : Clause :=
  clause 3934 "@3934" "3edc5fd3f2718c53" [
    express .provider .power .user [.«不时更新协议含链接条款»],
    express .provider .duty .user [.«平台账号邮件等合理通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«视为同意更新»] { required := [.«继续使用平台或服务»] },
    express .user .duty .provider [.«立即停止用平台服务并通知终止»] { required := [.«不同意更新»] }]

-- 分销 · 经授权采购转售时，双方对应的效果为合作伙伴转售受委任协议管辖
def paragraph_4486 : Clause :=
  clause 4486 "@4486" "6585405fb74cd84c" [
    express .parties .effect .provider [.«合作伙伴转售受委任协议管辖»] { required := [.«经授权采购转售»] },
    express .parties .effect .provider [.«客户使用义务适用本协议»] { required := [.«客户向合作伙伴下单»] },
    express .provider .priority .user [.«协议后为链接条款最后为转售协议»]
      { required := [.«文件冲突»] }
      (takesPriority := ["转售协议", "链接条款"])]
    (needs := ["转售协议", "链接条款", "委任协议"])

-- 许可 · 依约合规且已付适用费用且协议期限内时，平台可期限内有限非排他不可转让许可
def paragraph_5373 : Clause :=
  clause 5373 "@5373" "e929697dfe0cd595" [
    express .provider .permission .user [.«期限内有限非排他不可转让许可»]
      { required := [.«依约合规», .«已付适用费用», .«协议期限内»] },
    express .user .ban .provider [.«分许可服务»] { excluded := [.«协议另有允许»] },
    express .provider .power .user [.«撤回许可»] { alternatives := [.«违约终止», .«协议期满»] }]

-- 开发 · 依约合规且已付适用费用且协议期限内时，用户可仅为开发应用并集成SDK及接口使用
def paragraph_5680 : Clause :=
  clause 5680 "1.1.1" "3f6a029235bcf9a0" [
    express .user .permission .provider [.«仅为开发应用并集成SDK及接口使用»]
      { required := [.«依约合规», .«已付适用费用», .«协议期限内»] }] (sources := [5373])

-- 发布 · 依约合规且已付适用费用且协议期限内时，用户可直接间接向最终用户提供分发客户应用
def paragraph_5814 : Clause :=
  clause 5814 "1.1.2" "26d92cbf653ba8dc" [
    express .user .permission .provider [.«直接间接向最终用户提供分发客户应用»]
      { required := [.«依约合规», .«已付适用费用», .«协议期限内»] }] (sources := [5373])

-- 禁令 · 用户不得实施下列禁止行为
def paragraph_5939 : Clause :=
  clause 5939 "@5939" "10fdcd764eab85b6" [
    express .user .ban .provider [.«实施下列禁止行为»] (ways := [.direct, .allow])]

-- 提示 · 用户不得在缺法定适当指引警告通知安全说明的客户应用用服务
def paragraph_5997 : Clause :=
  clause 5997 "1.2.(a)" "d0c387da8a03983d" [
    express .user .ban .provider [.«在缺法定适当指引警告通知安全说明的客户应用用服务»] (ways := [.direct, .allow])] (sources := [5939])

-- 源码 · 用户不得复制修改衍生逆向反编译翻译反汇编或试提源码
def paragraph_6162 : Clause :=
  clause 6162 "1.2.(b)" "31aba3696f4963b4" [
    express .user .ban .provider [.«复制修改衍生逆向反编译翻译反汇编或试提源码»] (ways := [.direct, .allow])] (sources := [5939])

-- 开源 · 用户不得将服务与其他材料产品服务合用致受下列开放许可限制
def paragraph_6325 : Clause :=
  clause 6325 "1.2.(c)" "2afcade39e4c5ab6" [
    express .user .ban .provider [.«将服务与其他材料产品服务合用致受下列开放许可限制»] (ways := [.direct, .allow])] (sources := [5939])

-- 披露 · 用户不得结合导致开放条款要求披露或分发服务
def paragraph_6554 : Clause :=
  clause 6554 "1.2.(i)" "f5f6210b4d22ddbc" [
    express .user .ban .provider [.«结合导致开放条款要求披露或分发服务»] (ways := [.direct, .allow])] (sources := [6325])

-- 衍生 · 用户不得结合导致开放条款授予衍生作品许可
def paragraph_6634 : Clause :=
  clause 6634 "1.2.(ii)" "72f3d82122e5418e" [
    express .user .ban .provider [.«结合导致开放条款授予衍生作品许可»] (ways := [.direct, .allow])] (sources := [6325])

-- 免费 · 用户不得结合导致开放条款要求免费再分发服务
def paragraph_6721 : Clause :=
  clause 6721 "1.2.(iii)" "5aa9819859819447" [
    express .user .ban .provider [.«结合导致开放条款要求免费再分发服务»] (ways := [.direct, .allow])] (sources := [6325])

-- 限制 · 用户不得结合导致开放条款影响许可或其他使用
def paragraph_6893 : Clause :=
  clause 6893 "1.2.(iv)" "cc5d5a36b43dd806" [
    express .user .ban .provider [.«结合导致开放条款影响许可或其他使用»] (ways := [.direct, .allow])] (sources := [6325])

-- 销售 · 用户不得销售转售分许可转让分发服务
def paragraph_6993 : Clause :=
  clause 6993 "1.2.(d)" "f729815d3e69ee0b" [
    express .user .ban .provider [.«销售转售分许可转让分发服务»] (ways := [.direct, .allow])] (sources := [5939])

-- 访问 · 引出两种禁止访问使用的场景
def paragraph_7061 : Clause :=
  clause 7061 "1.2.(e)" "8a43aaaa7e36a99c" [] (sources := [5939]) (reason := "引出两种禁止访问使用的场景")

-- 高危 · 用户不得为高风险活动访问使用
def paragraph_7093 : Clause :=
  clause 7093 "1.2(1)" "eeb2e069bfb56462" [
    express .user .ban .provider [.«为高风险活动访问使用»] (ways := [.direct, .allow])] (sources := [7061])

-- 费用 · 用户不得为避费访问使用
def paragraph_7123 : Clause :=
  clause 7123 "1.2(2)" "994ee9e888878aaa" [
    express .user .ban .provider [.«为避费访问使用»] (ways := [.direct, .allow])] (sources := [7061])

-- 修改 · 用户不得修改服务或公司内容
def paragraph_7230 : Clause :=
  clause 7230 "1.2(2).(f)" "eb92f29ce471bd73" [
    express .user .ban .provider [.«修改服务或公司内容»] (ways := [.direct, .allow])] (sources := [5939])

-- 提取 · 用户不得导出提取抓取公司内容供服务外使用
def paragraph_7276 : Clause :=
  clause 7276 "1.2(2).(g)" "2eb2fae87db1a1a4" [
    express .user .ban .provider [.«导出提取抓取公司内容供服务外使用»] (ways := [.direct, .allow])] (sources := [5939])

-- 举例 · 下列三项均为所列提取禁例
def paragraph_7376 : Clause :=
  clause 7376 "1.2(2).(a)" "6ba80da65dfffe00" [] (sources := [7276]) (reason := "下列三项均为所列提取禁例")

-- 预取 · 用户不得在服务平台外预取索引存储再共享托管公司内容
def paragraph_7399 : Clause :=
  clause 7399 "1.2(2).(i)" "81422d274b0f2d7b" [
    express .user .ban .provider [.«在服务平台外预取索引存储再共享托管公司内容»] (ways := [.direct, .allow])] (sources := [7376])

-- 批量 · 用户不得批量下载地图及地点路线距离等数据
def paragraph_7502 : Clause :=
  clause 7502 "1.2(2).(ii)" "dc7429243276cfb8" [
    express .user .ban .provider [.«批量下载地图及地点路线距离等数据»] (ways := [.direct, .allow])] (sources := [7376])

-- 复制 · 用户不得复制保存商名地址时间联系方式评论
def paragraph_7677 : Clause :=
  clause 7677 "1.2(2).(iii)" "f030b601272dad66" [
    express .user .ban .provider [.«复制保存商名地址时间联系方式评论»] (ways := [.direct, .allow])] (sources := [7376])

-- 缓存 · 用户不得在平台服务外缓存存储公司内容
def paragraph_7767 : Clause :=
  clause 7767 "1.2(2).(h)" "a7b792a723703a60" [
    express .user .ban .provider [.«在平台服务外缓存存储公司内容»] (ways := [.direct, .allow])] (sources := [5939])

-- 竞争 · 用户不得创建实质相似可替代竞争或重现公司关联产品功能的产品
def paragraph_7840 : Clause :=
  clause 7840 "1.2(2).(i)@7840" "1d53d7d1b5e74e54" [
    express .user .ban .provider [.«创建实质相似可替代竞争或重现公司关联产品功能的产品»] (ways := [.direct, .allow]),
    express .user .duty .provider [.«保证产品有实质独立价值及新增功能»]] (sources := [5939])

-- 分发 · 用户不得再分发服务或冒充自有服务
def paragraph_8282 : Clause :=
  clause 8282 "1.2(2).(i)@8282" "4c35c390af4591a4" [
    express .user .ban .provider [.«再分发服务或冒充自有服务»] (ways := [.direct, .allow])] (sources := [7840])

-- 替代 · 用户不得建服务地图应用网站或功能替代品
def paragraph_8367 : Clause :=
  clause 8367 "1.2(2).(ii)@8367" "aa02bb24295e99fa" [
    express .user .ban .provider [.«建服务地图应用网站或功能替代品»] (ways := [.direct, .allow])] (sources := [7840])

-- 混用 · 用户不得应用内与非公司地图服务一起或相邻使用
def paragraph_8477 : Clause :=
  clause 8477 "1.2(2).(j)" "657f7863721d1567" [
    express .user .ban .provider [.«应用内与非公司地图服务一起或相邻使用»] (ways := [.direct, .allow])] (sources := [5939])

-- 地点 · 用户不得在其他地图展示使用地点内容
def paragraph_8663 : Clause :=
  clause 8663 "1.2(2).(i)@8663" "a35f7f0e13d7541a" [
    express .user .ban .provider [.«在其他地图展示使用地点内容»] (ways := [.direct, .allow])] (sources := [8477])

-- 链接 · 用户不得将公司内容及服务链接非公司内容或地图
def paragraph_8719 : Clause :=
  clause 8719 "1.2(2).(ii)@8719" "345120eba9efae96" [
    express .user .ban .provider [.«将公司内容及服务链接非公司内容或地图»] (ways := [.direct, .allow])] (sources := [8477])

-- 混合 · 用户不得结合其他数据集或地图与公司内容
def paragraph_8803 : Clause :=
  clause 8803 "1.2(2).(iii)@8803" "77f9e4a1e1253635" [
    express .user .ban .provider [.«结合其他数据集或地图与公司内容»] (ways := [.direct, .allow])] (sources := [8477])

-- 署名 · 用户不得错误标示平台或服务来源信息
def paragraph_8867 : Clause :=
  clause 8867 "1.2(2).(k)" "3fbf0fc41e11ff92" [
    express .user .ban .provider [.«错误标示平台或服务来源信息»] (ways := [.direct, .allow])] (sources := [5939])

-- 版本 · 用户不得使用过时平台或服务
def paragraph_8958 : Clause :=
  clause 8958 "1.2(2).(l)" "aa46da733b2946d8" [
    express .user .ban .provider [.«使用过时平台或服务»] (ways := [.direct, .allow])] (sources := [5939])

-- 专项 · 排除另有书面协议允许时，用户不得下列特殊用途
def paragraph_9013 : Clause :=
  clause 9013 "1.2.2" "d6cddfc17b33ad6b" [
    express .user .ban .provider [.«下列特殊用途»] { excluded := [.«另有书面协议允许»] }]

-- 车载 · 集成车载设备，排除另有书面协议允许或仅将移动屏幕投射车载显示时，用户不得集成进车辆或组件含陆空载人无人系统
def paragraph_9114 : Clause :=
  clause 9114 "1.2.2.(a)" "7bb147c51f8e2093" [
    express .user .ban .provider [.«集成进车辆或组件含陆空载人无人系统»]
      { required := [.«集成车载设备»],
        excluded := [.«另有书面协议允许», .«仅将移动屏幕投射车载显示»] },
    express .provider .effect .user [.«单纯投屏不算集成»]
      { required := [.«仅将移动屏幕投射车载显示»] }] (sources := [9013])

-- 驾驶 · 排除另有书面协议允许时，用户不得用于或关联车辆自动控制系统功能
def paragraph_9693 : Clause :=
  clause 9693 "1.2.2.(b)" "8945bb4f6623ea02" [
    express .user .ban .provider [.«用于或关联车辆自动控制系统功能»]
      { excluded := [.«另有书面协议允许»] }] (sources := [9013])

-- 训练 · 排除另有书面协议允许时，用户不得用于机器学习或人工智能优化训练含数据外推
def paragraph_10157 : Clause :=
  clause 10157 "1.2.2.(c)" "77c8c0a506c9f701" [
    express .user .ban .provider [.«用于机器学习或人工智能优化训练含数据外推»]
      { excluded := [.«另有书面协议允许»] }] (sources := [9013])

-- 分许 · 另约明许分许分发且向下游分许或分发时，用户应书面传递不弱于本协议的约束和保护
def paragraph_10422 : Clause :=
  clause 10422 "@10422" "b12ccb0fc0fe61a9" [
    express .user .duty .provider [.«书面传递不弱于本协议的约束和保护»] { required := [.«另约明许分许分发», .«向下游分许或分发»] },
    express .user .liability .provider [.«为被许可人行为遗漏负责»] { required := [.«有被许可人»] },
    express .user .effect .provider [.«被许可人违约视作客户违约»]
      { required := [.«被许可人违约»] }]
    (needs := ["单独分许分发协议"])

-- 转包 · 分包书面约束保护不少于本协议时，用户可使用分包方代履行权义
def paragraph_10947 : Clause :=
  clause 10947 "@10947" "c2438b69848b036b" [
    express .user .permission .provider [.«使用分包方代履行权义»] { required := [.«分包书面约束保护不少于本协议»] },
    express .user .liability .provider [.«为分包人行为遗漏负责»] { required := [.«使用分包人»] },
    express .user .effect .provider [.«分包人违约视作客户违约»] { required := [.«分包人违约»] }]

-- 合规 · 用户应确保应用内容平台使用及最终用户使用合法合约
def paragraph_11420 : Clause :=
  clause 11420 "2.1" "63e04e660162000e" [
    express .user .duty .provider [.«确保应用内容平台使用及最终用户使用合法合约»],
    express .user .liability .provider [.«负责最终用户不合规行为»],
    express .user .duty .provider [.«立即终止或暂停最终用户访问»] { alternatives := [.«实际违规», .«涉嫌违规»] }]

-- 访问 · 用户应防止并终止未授权访问使用、知悉后迅速通知平台
def paragraph_12099 : Clause :=
  clause 12099 "2.2" "578f56ec4ecfe9f0" [
    express .user .duty .provider [.«防止并终止未授权访问使用», .«知悉后迅速通知平台»]]

-- 文档 · 平台可能提供含限制的文档
def paragraph_12378 : Clause :=
  clause 12378 "@12378" "431d4fbb50346a0c" [
    express .provider .possibility .user [.«提供含限制的文档»],
    express .user .duty .provider [.«遵守文档使用限制»] { required := [.«有文档限制»] }] (needs := ["平台文档"])

-- 软件 · 平台可能包含开源等第三方软件并可能转交条件
def paragraph_12585 : Clause :=
  clause 12585 "2.4" "40104b4551e39c07" [
    express .provider .possibility .user [.«包含开源等第三方软件并可能转交条件»],
    express .user .duty .provider [.«遵守第三方许可及类似条件»] { required := [.«涉及第三方许可»] },
    express .provider .power .user [.«按需修改或替换条件»]] (needs := ["第三方软件许可"])

-- 数据 · 排除单独附件或协议允许时，用户不得直接或经应用向公司传输最终用户个人数据
def paragraph_13031 : Clause :=
  clause 13031 "2.5.1" "03ba850b612ef14e" [
    express .user .ban .provider [.«直接或经应用向公司传输最终用户个人数据»] { excluded := [.«单独附件或协议允许»] },
    express .parties .effect .provider [.«数据处理协议并入且管辖最终用户信息处理»] { required := [.«同意转移个人数据»] },
    express .provider .priority .user [.«数据处理协议优先»]
      { required := [.«同意转移个人数据», .«最终用户数据处理冲突»] }
      (takesPriority := ["英文平台主协议"])]
    (needs := ["英文平台主协议", "DataProcessingAgreement"])

-- 安全 · 在应用使用服务时，用户应遵守隐私法并落实安全保护含有效传输告知
def paragraph_13805 : Clause :=
  clause 13805 "2.5.2" "3291f15063a8219f" [
    express .user .duty .provider [.«遵守隐私法并落实安全保护含有效传输告知»] { required := [.«在应用使用服务»] },
    express .provider .disclaimer .user [.«客户的最终用户条款隐私政策及应用指引警告等责任»]]

-- 聚合 · 服务取得且匿名并聚合且法律允许且为改进优化服务时，相关主体对应的效果为本协议不限制公司及关联方统计使用地理数据
def paragraph_14471 : Clause :=
  clause 14471 "2.5.3" "0c5cbeca32142b35" [
    express .group .effect .provider [.«本协议不限制公司及关联方统计使用地理数据»]
      { required := [.«服务取得且匿名并聚合», .«法律允许», .«为改进优化服务»] },
    express .provider .priority .user [.«统计例外优先»]
      { required := [.«服务取得且匿名并聚合», .«法律允许», .«为改进优化服务», .«存在相反约定»] }
      (takesPriority := ["相反数据限制"])]
    (needs := ["相反数据限制"])

-- 出口 · 用户应遵守出口管制及地图数据限制并取得所需许可、保证非列名对象
def paragraph_14923 : Clause :=
  clause 14923 "2.6.1" "ac13395193231afd" [
    express .user .duty .provider [.«遵守出口管制及地图数据限制并取得所需许可», .«保证非列名对象»],
    express .user .ban .provider [.«直接间接出口再出口或致公司出口受限目的地用户用途»] { required := [.«所需事先授权未取得»] }]

-- 制裁 · 用户应遵守制裁禁运限制并保证不受制裁
def paragraph_15946 : Clause :=
  clause 15946 "2.6.2" "89f22c9645382458" [
    express .user .duty .provider [.«遵守制裁禁运限制并保证不受制裁»],
    express .user .ban .provider [.«违法向禁运目的地受限对象提供或致公司提供»] { required := [.«未取得所需许可»] },
    express .provider .power .user [.«暂停或停止提供»] { required := [.«客户受适用制裁»] },
    express .provider .disclaimer .user [.«因制裁暂停停止责任»] { required := [.«客户受适用制裁»] },
    express .provider .effect .user [.«暂停至撤销制裁或获得豁免»] { required := [.«因制裁暂停»] }]

-- 可用 · 平台可能部分地区不可用或无法访问
def paragraph_17159 : Clause :=
  clause 17159 "3.1" "bbdab1b92cc901b4" [
    express .provider .possibility .user [.«部分地区不可用或无法访问»],
    express .provider .power .user [.«暂停限制访问或可用性»]
      { alternatives := [.«紧急滥用或实际感知威胁», .«违反协议含欠费», .«为遵守适用法», .«应政府司法要求», .«隐私版权或其他权利问题»] },
    express .provider .disclaimer .user [.«依下列事由暂停或限制责任»] { required := [.«依本条暂停或限制»] }]

-- 安全 · 紧急滥用或实际感知威胁时，平台有权暂停限制访问或可用性
def paragraph_17451 : Clause :=
  clause 17451 "3.1.(i)" "865a2ec24f1b4873" [
    express .provider .power .user [.«暂停限制访问或可用性»]
      { required := [.«紧急滥用或实际感知威胁»] }] (sources := [17159])

-- 违约 · 违反协议含欠费时，平台有权暂停限制访问或可用性
def paragraph_17568 : Clause :=
  clause 17568 "3.1.(ii)" "f4472e775200baa6" [
    express .provider .power .user [.«暂停限制访问或可用性»]
      { required := [.«违反协议含欠费»] }] (sources := [17159])

-- 法规 · 为遵守适用法时，平台有权暂停限制访问或可用性
def paragraph_17645 : Clause :=
  clause 17645 "3.1.(iii)" "56e33ec2c8ae6d17" [
    express .provider .power .user [.«暂停限制访问或可用性»] { required := [.«为遵守适用法»] }] (sources := [17159])

-- 机关 · 应政府司法要求时，平台有权暂停限制访问或可用性
def paragraph_17751 : Clause :=
  clause 17751 "3.1.(iv)" "cea7e099d02046ec" [
    express .provider .power .user [.«暂停限制访问或可用性»]
      { required := [.«应政府司法要求»] }] (sources := [17159])

-- 第三方 · 隐私版权或其他权利问题时，平台有权暂停限制访问或可用性
def paragraph_17848 : Clause :=
  clause 17848 "3.1.(v)" "c0826b8b4e379313" [
    express .provider .power .user [.«暂停限制访问或可用性»]
      { required := [.«隐私版权或其他权利问题»] }] (sources := [17159])

-- 更新 · 平台有权不时更新修改平台或服务
def paragraph_18033 : Clause :=
  clause 18033 "@18033" "8460203e69ca4522" [
    express .provider .power .user [.«不时更新修改平台或服务»],
    express .provider .duty .user [.«通知客户»] { required := [.«实质减少服务功能»] }]

-- 费用 · 双方对应的效果为价格账单支付税费按订单附录附件或其他约定
def paragraph_18280 : Clause :=
  clause 18280 "4.1" "be7a180b663c7693" [
    express .parties .effect .provider [.«价格账单支付税费按订单附录附件或其他约定»]] (needs := ["订单附录附件或其他协议"])

-- 逾期 · 逾期欠款时，用户对应的效果为到期至付清按月息百分之一点五和法定最高利率较低者计息
def paragraph_18411 : Clause :=
  clause 18411 "4.2" "6787696a2e7d40f7" [
    express .user .effect .provider [.«到期至付清按月息百分之一点五和法定最高利率较低者计息»] { required := [.«逾期欠款»] },
    express .user .duty .provider [.«付全部合理催收费用含律师费»] { required := [.«逾期欠款»] },
    express .provider .power .user [.«暂停服务»] { required := [.«逾期欠款»] }]

-- 记录 · 用户应保存足证使用范围的资料三年
def paragraph_18866 : Clause :=
  clause 18866 "5.1" "87883f58839249d2" [
    express .user .duty .provider [.«保存足证使用范围的资料三年»]]

-- 审计 · 引出核实守约含记录义务的审计
def paragraph_18999 : Clause :=
  clause 18999 "5.2" "bedd31dfc246080d" [] (reason := "引出核实守约含记录义务的审计")

-- 应用 · 核实守约时，用户应提供应用访问供检查
def paragraph_19147 : Clause :=
  clause 19147 "5.2.(i)" "f9446218a55de64e" [
    express .user .duty .provider [.«提供应用访问供检查»] { required := [.«核实守约»] }] (sources := [18999])

-- 审查 · 提前三十天书面通知且不致不合理干扰且相关费用到期后三年内时，平台可到场检查记录
def paragraph_19224 : Clause :=
  clause 19224 "5.2.(ii)" "3597dcc5e828bfd2" [
    express .provider .permission .user [.«到场检查记录»]
      { required := [.«提前三十天书面通知», .«不致不合理干扰», .«相关费用到期后三年内»] },
    express .provider .liability .user [.«承担检查费用»]
      { required := [.«开展检查»],
        excluded := [.«检查确认少付»] },
    express .user .duty .provider [.«检查结束三十日内补差额利息及检查成本»]
      { required := [.«检查确认少付»] }] (sources := [18999])

-- 标识 · 用户不得移除或模糊所附公司标志版权声明
def paragraph_19724 : Clause :=
  clause 19724 "6.1" "99b9219d8c655493" [
    express .user .ban .provider [.«移除或模糊所附公司标志版权声明»],
    express .user .duty .provider [.«确保标志版权声明完整»]]

-- 营销 · 平台可在下列范围使用客户名称或标志
def paragraph_19966 : Clause :=
  clause 19966 "6.2.1" "7f7aee832d656c94" [
    express .provider .permission .user [.«在下列范围使用客户名称或标志»]]

-- 关系 · 平台可在公司和关联方关系营销材料如客户名单使用名称标志
def paragraph_20047 : Clause :=
  clause 20047 "6.2.1.(i)" "76c4b08453223c9d" [
    express .provider .permission .user [.«在公司和关联方关系营销材料如客户名单使用名称标志»]] (sources := [19966])

-- 推广 · 平台可在新闻稿博客分析师沟通案例等营销机会用名称标志
def paragraph_20207 : Clause :=
  clause 20207 "6.2.1.(ii)" "e9ae5e9576c0a20b" [
    express .provider .permission .user [.«在新闻稿博客分析师沟通案例等营销机会用名称标志»]] (sources := [19966])

-- 审批 · 排除本协议另有授予或公司事先书面批准时，用户不得发布分发含公司标志及名称材料
def paragraph_20334 : Clause :=
  clause 20334 "6.2.2" "bdb0623f0e49d3d0" [
    express .user .ban .provider [.«发布分发含公司标志及名称材料»] { excluded := [.«本协议另有授予», .«公司事先书面批准»] },
    express .provider .ban .user [.«无理拒绝或拖延批准»]]

-- 权利 · 相关主体对应的效果为平台含相关建议投诉服务标志等归公司关联方或许可方、结构组织代码属商业秘密及保密资料
def paragraph_20658 : Clause :=
  clause 20658 "7.1" "c73eb2168227a0a0" [
    express .group .effect .provider [.«平台含相关建议投诉服务标志等归公司关联方或许可方», .«结构组织代码属商业秘密及保密资料»],
    express .parties .effect .provider [.«不构成受托或职务创作», .«除明确授予外无其他许可权利且不转移所有权»]]
    (needs := ["第一点一条及单独附件其他协议"])

-- 建议 · 用户可提供平台服务反馈建议
def paragraph_21713 : Clause :=
  clause 21713 "7.2" "4328e023ab2931e7" [
    express .user .permission .provider [.«提供平台服务反馈建议»],
    express .group .permission .user [.«非排他不可撤永久全球免费可分许可可转让复制制造销售进口展示披露出口等使用反馈»]
      { required := [.«作为平台或服务一部分», .«已提供反馈»] }]

-- 保密 · 排除另有生效保密协议或明示允许时，双方应保密且不使用披露收到的保密信息
def paragraph_22283 : Clause :=
  clause 22283 "8.1" "c4509262c0bab37a" [
    express .parties .duty .provider [.«保密且不使用披露收到的保密信息»] { excluded := [.«另有生效保密协议», .«明示允许»] },
    express .parties .permission .provider [.«向己方及关联方员工披露»]
      { required := [.«有知悉必要», .«员工保密义务不弱于本协议»] },
    express .parties .duty .provider [.«同等保护如己方类似信息»]] (needs := ["另签保密协议"])

-- 返还 · 协议终止或披露方提出要求时，双方应返还或销毁并书面确认所有保密信息含副本摘录
def paragraph_22906 : Clause :=
  clause 22906 "8.2" "797ae8d1db6086a2" [
    express .parties .duty .provider [.«返还或销毁并书面确认所有保密信息含副本摘录»]
      { alternatives := [.«协议终止», .«披露方提出要求»] }]

-- 公开 · 可证非接收方等过错已无限制公开时，双方无须作为保密信息处理
def paragraph_23314 : Clause :=
  clause 23314 "8.2.(a)" "6153d3970dda26ce" [
    express .parties .noDuty .provider [.«作为保密信息处理»]
      { required := [.«可证非接收方等过错已无限制公开»] }] (sources := [22906])

-- 合法 · 可证从有权第三方无限制取得时，双方无须作为保密信息处理
def paragraph_23462 : Clause :=
  clause 23462 "8.2.(b)" "14fd70cd9262a10b" [
    express .parties .noDuty .provider [.«作为保密信息处理»]
      { required := [.«可证从有权第三方无限制取得»] }] (sources := [22906])

-- 既有 · 可证披露前已合法无限制持有时，双方无须作为保密信息处理
def paragraph_23566 : Clause :=
  clause 23566 "8.2.(c)" "90439164335c1ddd" [
    express .parties .noDuty .provider [.«作为保密信息处理»]
      { required := [.«可证披露前已合法无限制持有»] }] (sources := [22906])

-- 独立 · 可证员工顾问未接触保密信息而独立开发时，双方无须作为保密信息处理
def paragraph_23693 : Clause :=
  clause 23693 "8.2.(d)" "741330308e686737" [
    express .parties .noDuty .provider [.«作为保密信息处理»]
      { required := [.«可证员工顾问未接触保密信息而独立开发»] }] (sources := [22906])

-- 法定 · 法律司法或监管程序要求且已履行适用的通知及磋商条件时，双方可在规定限度内披露
def paragraph_23820 : Clause :=
  clause 23820 "8.3" "959741eaf48a925c" [
    express .parties .permission .provider [.«在规定限度内披露»]
      { required := [.«法律司法或监管程序要求», .«已履行适用的通知及磋商条件»] },
    express .parties .duty .provider [.«迅速通知留出争取保护令的合理机会»]
      { required := [.«法律司法或监管程序要求», .«允许通知»] },
    express .parties .duty .provider [.«事先磋商披露程度内容时间»] { required := [.«法律司法或监管程序要求», .«合法且可行»] }]

-- 期限 · 双方对应的效果为接受进入平台访问或开始使用最早日起生效
def paragraph_24465 : Clause :=
  clause 24465 "9.1" "99462b2e0d13696a" [
    express .parties .effect .provider [.«接受进入平台访问或开始使用最早日起生效»]]

-- 接受 · 已接受协议时，双方对应的效果为生效候选时间为接受日
def paragraph_24527 : Clause :=
  clause 24527 "9.1.(i)" "e536f3926674dc0b" [
    express .parties .effect .provider [.«生效候选时间为接受日»]
      { required := [.«已接受协议»] }] (sources := [24465])

-- 进入 · 访问平台时，双方对应的效果为生效候选时间为访问平台日
def paragraph_24575 : Clause :=
  clause 24575 "9.1.(ii)" "54c92759d9784e9c" [
    express .parties .effect .provider [.«生效候选时间为访问平台日»]
      { required := [.«访问平台»] }] (sources := [24465])

-- 使用 · 访问服务或开始使用服务时，双方对应的效果为生效候选时间为访问或使用服务日
def paragraph_24604 : Clause :=
  clause 24604 "9.1.(iii)" "04b430b360a3f944" [
    express .parties .effect .provider [.«生效候选时间为访问或使用服务日»]
      { alternatives := [.«访问服务», .«开始使用服务»] },
    express .parties .effect .provider [.«持续至依约终止»]] (sources := [24465])

-- 违约 · 重大违约书面预告三十日未改或重大违约无法补救或破产资不抵债或为债权人利益转让时，双方有权书面通知终止
def paragraph_24774 : Clause :=
  clause 24774 "9.2.1" "5618ea3224feb497" [
    express .parties .power .provider [.«书面通知终止»]
      { alternatives := [.«重大违约书面预告三十日未改», .«重大违约无法补救», .«破产资不抵债或为债权人利益转让»] }]

-- 补救 · 重大违约书面预告三十日未改时，双方有权预告后终止
def paragraph_24883 : Clause :=
  clause 24883 "9.2.1.(i)" "1a0bc2122d81cda7" [
    express .parties .power .provider [.«预告后终止»] { required := [.«重大违约书面预告三十日未改»] },
    express .parties .power .provider [.«书面通知立即终止»]
      { required := [.«重大违约无法补救»] }] (sources := [24774])

-- 破产 · 破产资不抵债或为债权人利益转让时，双方有权书面通知立即终止
def paragraph_25028 : Clause :=
  clause 25028 "9.2.1.(ii)" "e2facf3613b123c5" [
    express .parties .power .provider [.«书面通知立即终止»]
      { required := [.«破产资不抵债或为债权人利益转让»] }] (sources := [24774])

-- 任意 · 提前三个月书面通知时，双方有权随时终止协议或部分订阅
def paragraph_25137 : Clause :=
  clause 25137 "9.2.2" "873da5816f533796" [
    express .parties .power .provider [.«随时终止协议或部分订阅»] { required := [.«提前三个月书面通知»] }]

-- 合规 · 合理认为继续提供违法或合理认为客户违法或导致公司违法时，平台有权书面通知立即终止
def paragraph_25329 : Clause :=
  clause 25329 "9.2.3" "0cb1a62fc49cbda0" [
    express .provider .power .user [.«书面通知立即终止»]
      { alternatives := [.«合理认为继续提供违法», .«合理认为客户违法或导致公司违法»] }]

-- 供给 · 合理认为继续提供违法时，平台有权书面通知立即终止
def paragraph_25470 : Clause :=
  clause 25470 "9.2.3.(a)" "d14c8f3358877633" [
    express .provider .power .user [.«书面通知立即终止»]
      { required := [.«合理认为继续提供违法»] }] (sources := [25329])

-- 客户 · 合理认为客户违法或导致公司违法时，平台有权书面通知立即终止
def paragraph_25561 : Clause :=
  clause 25561 "9.2.3.(b)" "77e868991b1c5e79" [
    express .provider .power .user [.«书面通知立即终止»]
      { required := [.«合理认为客户违法或导致公司违法»] }] (sources := [25329])

-- 停止 · 协议届满或终止或部分订阅届满或终止时，用户对应的效果为相应许可立即自动终止并失去访问
def paragraph_25666 : Clause :=
  clause 25666 "9.3.1" "7861b7c0176f7960" [
    express .user .effect .provider [.«相应许可立即自动终止并失去访问»]
      { alternatives := [.«协议届满或终止», .«部分订阅届满或终止»] },
    express .parties .effect .provider [.«未终止订阅及本协议继续适用»] { required := [.«部分订阅终止»] }]

-- 清理 · 协议届满或终止或部分订阅届满或终止时，用户应届满终止起三十日内完成三项清理
def paragraph_26113 : Clause :=
  clause 26113 "9.3.2" "8578406dfbe5715e" [
    express .user .duty .provider [.«届满终止起三十日内完成三项清理»]
      { alternatives := [.«协议届满或终止», .«部分订阅届满或终止»] }]

-- 服务 · 协议届满或终止或部分订阅届满或终止时，用户应三十日内停用停发终止服务及相关标志
def paragraph_26209 : Clause :=
  clause 26209 "9.3.2.(i)" "cbaaed620ab93436" [
    express .user .duty .provider [.«三十日内停用停发终止服务及相关标志»]
      { alternatives := [.«协议届满或终止», .«部分订阅届满或终止»] }] (sources := [26113])

-- 应用 · 协议届满或终止或部分订阅届满或终止时，用户应三十日内停止分发提供含终止服务的应用
def paragraph_26296 : Clause :=
  clause 26296 "9.3.2.(ii)" "b2a83ec6d4b52a2e" [
    express .user .duty .provider [.«三十日内停止分发提供含终止服务的应用»]
      { alternatives := [.«协议届满或终止», .«部分订阅届满或终止»] }] (sources := [26113])

-- 软件 · 协议届满或终止或部分订阅届满或终止时，用户应三十日内卸载删除销毁全部相关软件备份及公司提供的其他材料
def paragraph_26442 : Clause :=
  clause 26442 "9.3.2.(iii)" "d342d1cda76fac80" [
    express .user .duty .provider [.«三十日内卸载删除销毁全部相关软件备份及公司提供的其他材料»]
      { alternatives := [.«协议届满或终止», .«部分订阅届满或终止»] }] (sources := [26113])

-- 支付 · 订阅或协议届满终止，排除未花充值款时，平台无须退还此前付款
def paragraph_26577 : Clause :=
  clause 26577 "9.3.3" "593ff5efb66f3143" [
    express .provider .noDuty .user [.«退还此前付款»]
      { required := [.«订阅或协议届满终止»],
        excluded := [.«未花充值款»] },
    express .parties .effect .provider [.«到期终止不影响已发生付款义务»] { required := [.«订阅或协议届满终止»] }]

-- 保证 · 双方向对方作以下保证，个人能否满足组织型表述另核
def paragraph_26972 : Clause :=
  clause 26972 "10.1" "aa7a86974d217ae8" [] (reason := "双方向对方作以下保证，个人能否满足组织型表述另核")

-- 存续 · 双方应保证依法成立且存续良好
def paragraph_27044 : Clause :=
  clause 27044 "10.1.(i)" "2db656ae27924bc7" [
    express .parties .duty .provider [.«保证依法成立且存续良好»] (reading := .allCustomers),
    express .parties .duty .provider [.«保证依法成立且存续良好»]
      { required := [.«声明方为组织»] } (reading := .entityWarranties)] (sources := [26972])

-- 授权 · 双方应保证具有签署履行全部公司授权
def paragraph_27146 : Clause :=
  clause 27146 "10.1.(ii)" "bc59ec66a6f7ec44" [
    express .parties .duty .provider [.«保证具有签署履行全部公司授权»] (reading := .allCustomers),
    express .parties .duty .provider [.«保证具有签署履行全部公司授权»]
      { required := [.«声明方为组织»] } (reading := .entityWarranties)] (sources := [26972])

-- 冲突 · 双方应保证签约不抵触其他协议
def paragraph_27220 : Clause :=
  clause 27220 "10.1.(iii)" "0744b54e95f477ad" [
    express .parties .duty .provider [.«保证签约不抵触其他协议»]] (sources := [26972])

-- 免责 · 法律允许范围，排除协议另定时，平台对应的效果为按现状可用性含缺陷提供
def paragraph_27343 : Clause :=
  clause 27343 "10.2" "3d9e9df6f3ef1244" [
    express .provider .effect .user [.«按现状可用性含缺陷提供»]
      { required := [.«法律允许范围»],
        excluded := [.«协议另定»] },
    express .group .disclaimer .user [.«持续安全无错及修复保证»],
    express .group .disclaimer .user [.«明示默示法定保证含适销适用不侵权权属等»]
      { required := [.«法律允许范围»],
        excluded := [.«协议另定»] },
    express .provider .disclaimer .user [.«非公司提供的软硬件技术等责任»],
    express .provider .possibility .user [.«信息可能不符现实或不适用»],
    express .user .duty .provider [.«独立判断»] { required := [.«使用服务»] }]

-- 适用 · 使用服务时，用户应确保服务适用客户应用
def paragraph_28558 : Clause :=
  clause 28558 "10.2.(i)" "9731fa867be7928b" [
    express .user .duty .provider [.«确保服务适用客户应用»] { required := [.«使用服务»] }] (sources := [27343])

-- 安全 · 使用服务时，用户应确保应用对最终用户和第三方安全
def paragraph_28625 : Clause :=
  clause 28625 "10.2.(ii)" "05e5fb7079dcfade" [
    express .user .duty .provider [.«确保应用对最终用户和第三方安全»]
      { required := [.«使用服务»] }] (sources := [27343])

-- 客户 · 以下系客户承担的第三方知识产权索赔保障
def paragraph_28719 : Clause :=
  clause 28719 "11.1" "eb0e13c4e4b1e6aa" [] (reason := "以下系客户承担的第三方知识产权索赔保障")

-- 辩护 · 第三方指控客户内容应用指示侵犯其知识产权且赔偿程序条件满足时，用户应为公司及关联方抗辩
def paragraph_28800 : Clause :=
  clause 28800 "11.1.(a)" "405443af33bb172a" [
    express .user .duty .provider [.«为公司及关联方抗辩»]
      { required := [.«第三方指控客户内容应用指示侵犯其知识产权», .«赔偿程序条件满足»] }] (sources := [28719])
    (needs := ["第十一点三条前提"])

-- 赔偿 · 第三方指控客户内容应用指示侵犯其知识产权且赔偿程序条件满足且因索赔最终裁给时，用户应赔付并使免受最终裁给的损害律师费成本
def paragraph_29056 : Clause :=
  clause 29056 "11.1.(b)" "36afa7aff063f915" [
    express .user .duty .provider [.«赔付并使免受最终裁给的损害律师费成本»]
      { required := [.«第三方指控客户内容应用指示侵犯其知识产权», .«赔偿程序条件满足», .«因索赔最终裁给»] }] (sources := [28719])
    (needs := ["第十一点三条前提"])

-- 供方 · 以下系公司承担的第三方知识产权索赔保障
def paragraph_29210 : Clause :=
  clause 29210 "11.2" "cfa0d31798828367" [] (reason := "以下系公司承担的第三方知识产权索赔保障")

-- 辩护 · 第三方指控公司依约服务侵犯其知识产权且赔偿程序条件满足，排除第十一点五条例外时，平台应为客户及关联方抗辩
def paragraph_29289 : Clause :=
  clause 29289 "11.2.(a)" "e510f70c1190dc79" [
    express .provider .duty .user [.«为客户及关联方抗辩»]
      { required := [.«第三方指控公司依约服务侵犯其知识产权», .«赔偿程序条件满足»],
        excluded := [.«第十一点五条例外»] }] (sources := [29210])
    (needs := ["第十一点三条前提", "第十一点五条例外"])

-- 赔偿 · 第三方指控公司依约服务侵犯其知识产权且赔偿程序条件满足且因索赔最终裁给，排除第十一点五条例外时，平台应赔付并使免受最终裁给的损害律师费成本
def paragraph_29536 : Clause :=
  clause 29536 "11.2.(b)" "36afa7aff063f915" [
    express .provider .duty .user [.«赔付并使免受最终裁给的损害律师费成本»]
      { required := [.«第三方指控公司依约服务侵犯其知识产权», .«赔偿程序条件满足», .«因索赔最终裁给»],
        excluded := [.«第十一点五条例外»] }] (sources := [29210])
    (needs := ["第十一点三条前提", "第十一点五条例外"])

-- 程序 · 及时书面通知且交付辩护控制且合理配合且未擅自和解或认责时，双方对应的效果为满足赔偿程序条件
def paragraph_29690 : Clause :=
  clause 29690 "11.3" "edeca9b738e1fa34" [
    express .parties .effect .provider [.«满足赔偿程序条件»]
      { required := [.«及时书面通知», .«交付辩护控制», .«合理配合», .«未擅自和解或认责»] }]

-- 通知 · 适用本条索赔时，双方应受偿方及时书面通知赔偿方
def paragraph_29816 : Clause :=
  clause 29816 "11.3.(i)" "4631a0439b492b9d" [
    express .parties .duty .provider [.«受偿方及时书面通知赔偿方»]
      { required := [.«适用本条索赔»] }] (sources := [29690])

-- 抗辩 · 适用本条索赔时，双方应受偿方交付辩护控制
def paragraph_29863 : Clause :=
  clause 29863 "11.3.(ii)" "8c7366659e6eb69d" [
    express .parties .duty .provider [.«受偿方交付辩护控制»]
      { required := [.«适用本条索赔»] }] (sources := [29690])

-- 协作 · 适用本条索赔时，双方应受偿方合理配合赔偿方负担费用
def paragraph_29929 : Clause :=
  clause 29929 "11.3.(iii)" "40bd8810fc54c79c" [
    express .parties .duty .provider [.«受偿方合理配合赔偿方负担费用»]
      { required := [.«适用本条索赔»] }] (sources := [29690])

-- 和解 · 适用本条索赔，排除赔偿方事先书面同意时，双方不得受偿方和解或认责
def paragraph_30000 : Clause :=
  clause 30000 "11.3.(iv)" "4f79a33845c50a97" [
    express .parties .ban .provider [.«受偿方和解或认责»]
      { required := [.«适用本条索赔»],
        excluded := [.«赔偿方事先书面同意»] },
    express .parties .ban .provider [.«无理拒绝同意»] { required := [.«适用本条索赔»] },
    express .parties .permission .provider [.«受偿方自费选律师监督参与»] { required := [.«适用本条索赔»] },
    express .provider .priority .user [.«监督参与例外优先»]
      { required := [.«适用本条索赔»] }
      (takesPriority := ["辩护控制要求"])] (sources := [29690])
    (needs := ["辩护控制要求"])

-- 化解 · 公司判断需避免潜在侵权时，平台有权自费采取下列措施
def paragraph_30325 : Clause :=
  clause 30325 "11.4" "39eec3025fb76093" [
    express .provider .power .user [.«自费采取下列措施»] { required := [.«公司判断需避免潜在侵权»] }]

-- 权利 · 公司判断需避免潜在侵权时，平台有权自费为客户获取续用权
def paragraph_30432 : Clause :=
  clause 30432 "11.4.(i)" "bbeb91ca5038acbf" [
    express .provider .power .user [.«自费为客户获取续用权»]
      { required := [.«公司判断需避免潜在侵权»] }] (sources := [30325])

-- 替换 · 公司判断需避免潜在侵权时，平台有权自费部分或全部改换为功能相当材料
def paragraph_30494 : Clause :=
  clause 30494 "11.4.(ii)" "30310199d1a00c15" [
    express .provider .power .user [.«自费部分或全部改换为功能相当材料»]
      { required := [.«公司判断需避免潜在侵权»] }] (sources := [30325])

-- 停止 · 公司判断需避免潜在侵权时，平台有权请求客户部分或全部停用
def paragraph_30603 : Clause :=
  clause 30603 "11.4.(iii)" "52e981f7d54b3506" [
    express .provider .power .user [.«请求客户部分或全部停用»]
      { required := [.«公司判断需避免潜在侵权»] }] (sources := [30325])

-- 例外 · 索赔等基于客户方其他材料结合或索赔等基于未经书面授权修改或按客户规格修改或通知后或知可避免侵权的替代后仍继续或违反许可限制或授予权利或基于应用且非全因服务时，平台无须承担第十一条责任义务
def paragraph_30683 : Clause :=
  clause 30683 "11.5" "dca739979d787158" [
    express .provider .noDuty .user [.«承担第十一条责任义务»]
      { alternatives := [.«索赔等基于客户方其他材料结合», .«索赔等基于未经书面授权修改或按客户规格修改», .«通知后或知可避免侵权的替代后仍继续», .«违反许可限制或授予权利», .«基于应用且非全因服务»] }]

-- 混合 · 索赔等基于客户方其他材料结合时，平台无须承担第十一条责任义务
def paragraph_30818 : Clause :=
  clause 30818 "11.5.(i)" "58419c35d010d62e" [
    express .provider .noDuty .user [.«承担第十一条责任义务»]
      { required := [.«索赔等基于客户方其他材料结合»] }] (sources := [30683])

-- 修改 · 索赔等基于未经书面授权修改或按客户规格修改时，平台无须承担第十一条责任义务
def paragraph_30985 : Clause :=
  clause 30985 "11.5.(ii)" "67a171302bdefef8" [
    express .provider .noDuty .user [.«承担第十一条责任义务»]
      { required := [.«索赔等基于未经书面授权修改或按客户规格修改»] }] (sources := [30683])

-- 继续 · 通知后或知可避免侵权的替代后仍继续时，平台无须承担第十一条责任义务
def paragraph_31132 : Clause :=
  clause 31132 "11.5.(iii)" "eb6aa52926f35140" [
    express .provider .noDuty .user [.«承担第十一条责任义务»]
      { required := [.«通知后或知可避免侵权的替代后仍继续»] }] (sources := [30683])

-- 违约 · 违反许可限制或授予权利时，平台无须承担第十一条责任义务
def paragraph_31374 : Clause :=
  clause 31374 "11.5.(iv)" "564f695cf8a76534" [
    express .provider .noDuty .user [.«承担第十一条责任义务»]
      { required := [.«违反许可限制或授予权利»] }] (sources := [30683])

-- 应用 · 基于应用，排除完全基于服务时，平台无须承担第十一条责任义务
def paragraph_31468 : Clause :=
  clause 31468 "11.5.(v)" "978f51a1a7396df1" [
    express .provider .noDuty .user [.«承担第十一条责任义务»]
      { required := [.«基于应用»],
        excluded := [.«完全基于服务»] }] (sources := [30683])

-- 限责 · 适用法律允许，排除第十二点二条例外时，双方声明免于承担下列损失责任
def paragraph_31585 : Clause :=
  clause 31585 "12.1.1" "2698ea92873472a0" [
    express .parties .disclaimer .provider [.«下列损失责任»]
      { required := [.«适用法律允许»],
        excluded := [.«第十二点二条例外»] }]
    (needs := ["第十二点二条"])

-- 损害 · 适用法律允许，排除第十二点二条例外时，双方声明免于承担间接后果特殊附带惩罚损失
def paragraph_31778 : Clause :=
  clause 31778 "12.1.1.(i)" "ce2f648165c6592b" [
    express .parties .disclaimer .provider [.«间接后果特殊附带惩罚损失»]
      { required := [.«适用法律允许»],
        excluded := [.«第十二点二条例外»] }] (sources := [31585])

-- 收益 · 适用法律允许，排除第十二点二条例外时，双方声明免于承担收入利润节约或商誉损失
def paragraph_31851 : Clause :=
  clause 31851 "12.1.1.(ii)" "5348e4dbc3d4485e" [
    express .parties .disclaimer .provider [.«收入利润节约或商誉损失»]
      { required := [.«适用法律允许»],
        excluded := [.«第十二点二条例外»] }] (sources := [31585])

-- 上限 · 排除第十二点二条例外时，双方对应的效果为双方损害赔偿合计不超事发前十二个月协议总实付
def paragraph_31902 : Clause :=
  clause 31902 "12.1.2" "cb15034759810da3" [
    express .parties .effect .provider [.«双方损害赔偿合计不超事发前十二个月协议总实付»]
      { excluded := [.«第十二点二条例外»] }]
    (needs := ["第十二点二条"])

-- 例外 · 侵犯对方知识产权或协议付款义务或法律禁止排除或限制时，双方对应的效果为不得排除或限制责任
def paragraph_32133 : Clause :=
  clause 32133 "12.2" "b64addf29c529cf2" [
    express .parties .effect .provider [.«不得排除或限制责任»]
      { alternatives := [.«侵犯对方知识产权», .«协议付款义务», .«法律禁止排除或限制»] }]

-- 侵权 · 侵犯对方知识产权时，双方对应的效果为不得排除或限制责任
def paragraph_32236 : Clause :=
  clause 32236 "12.2.(i)" "d26e755106a2ee4f" [
    express .parties .effect .provider [.«不得排除或限制责任»]
      { required := [.«侵犯对方知识产权»] }] (sources := [32133])

-- 付款 · 协议付款义务时，双方对应的效果为不得排除或限制责任
def paragraph_32308 : Clause :=
  clause 32308 "12.2.(ii)" "d634fe0b0610364c" [
    express .parties .effect .provider [.«不得排除或限制责任»]
      { required := [.«协议付款义务»] }] (sources := [32133])

-- 法定 · 法律禁止排除或限制时，双方对应的效果为不得排除或限制责任
def paragraph_32361 : Clause :=
  clause 32361 "12.2.(iii)" "bd2da85f32b67be7" [
    express .parties .effect .provider [.«不得排除或限制责任»]
      { required := [.«法律禁止排除或限制»] }] (sources := [32133])

-- 通知 · 双方应发至双方联系邮件
def paragraph_32466 : Clause :=
  clause 32466 "13.1" "260788c8fb9812d4" [
    express .parties .duty .provider [.«发至双方联系邮件»],
    express .parties .effect .provider [.«发送时视为收到»] { required := [.«已发至联系邮箱»] },
    express .parties .duty .provider [.«地址变更无不当迟延地通知»] { required := [.«地址变更»] },
    express .parties .effect .provider [.«收到后生效»] { required := [.«收到该通知»] }]

-- 语言 · 双方应用英文发法律通知
def paragraph_32762 : Clause :=
  clause 32762 "13.2" "ed9836aa51d69549" [
    express .parties .duty .provider [.«用英文发法律通知»],
    express .provider .priority .user [.«英文优先»]
      { required := [.«英文与译文不一致»] }
      (takesPriority := ["本英文协议译文"])]
    (needs := ["本英文协议译文"])

-- 全约 · 双方对应的效果为取代同主题先前及同期协议、双方不依赖未列陈述保证且无相应救济
def paragraph_33022 : Clause :=
  clause 33022 "13.3" "aba89d7500dc1140" [
    express .parties .effect .provider [.«取代同主题先前及同期协议», .«双方不依赖未列陈述保证且无相应救济»]]

-- 转让 · 排除公司书面同意时，用户不得转让协议
def paragraph_33463 : Clause :=
  clause 33463 "13.4" "dc601b9d4953c50e" [
    express .user .ban .provider [.«转让协议»] { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«无须客户书面同意转让协议»] { required := [.«通知客户转让»] }]

-- 不可抗 · 因合理控制外情形时，双方声明免于承担未履行或迟延责任
def paragraph_33673 : Clause :=
  clause 33673 "13.5" "2738021b8c423d28" [
    express .parties .disclaimer .provider [.«未履行或迟延责任»] { required := [.«因合理控制外情形»] }]

-- 转包 · 平台可分包协议义务
def paragraph_33916 : Clause :=
  clause 33916 "13.6" "858f88283719467a" [
    express .provider .permission .user [.«分包协议义务»],
    express .provider .liability .user [.«对客户仍承担分包义务»] { required := [.«进行分包»] }]

-- 独立 · 双方对应的效果为不构成代理合伙合资
def paragraph_34065 : Clause :=
  clause 34065 "13.7" "10f95f0bdb8b88ed" [
    express .parties .effect .provider [.«不构成代理合伙合资»]]

-- 弃权 · 双方对应的效果为不行使或迟延行使不视为放弃
def paragraph_34174 : Clause :=
  clause 34174 "13.8" "e5e99228ea2dc7be" [
    express .parties .effect .provider [.«不行使或迟延行使不视为放弃»]]

-- 第三方 · 排除明文另定时，双方对应的效果为不赋第三方利益
def paragraph_34329 : Clause :=
  clause 34329 "13.9" "c8d3a549d2588395" [
    express .parties .effect .provider [.«不赋第三方利益»] { excluded := [.«明文另定»] }]

-- 法律 · 双方对应的效果为香港法且不考虑冲突规范
def paragraph_34467 : Clause :=
  clause 34467 "13.10" "03bd0168ec14b962" [
    express .parties .effect .provider [.«香港法且不考虑冲突规范»]]

-- 争议 · 协议下争议时，双方应依当时港仲规则香港英语单人约束仲裁
def paragraph_34586 : Clause :=
  clause 34586 "13.11" "bd009f9e7ad31a95" [
    express .parties .duty .provider [.«依当时港仲规则香港英语单人约束仲裁»] { required := [.«协议下争议»] },
    express .parties .duty .provider [.«共同选仲裁员»] { required := [.«协议下争议»] },
    express .external .effect .provider [.«由港仲首席执行官指定»]
      { required := [.«未就仲裁员达成一致»] }]
    (needs := ["HKIAC届时规则"])

-- 分割 · 部分无效违法或不可执行时，双方对应的效果为其余继续有效
def paragraph_35030 : Clause :=
  clause 35030 "13.12" "3ef55100b7ccd325" [
    express .parties .effect .provider [.«其余继续有效»] { required := [.«部分无效违法或不可执行»] }]

-- 存续 · 协议届满或终止时，双方对应的效果为许可限制数据费用记录审计产权反馈保密终止后果免责赔偿责任杂项定义存续
def paragraph_35168 : Clause :=
  clause 35168 "13.13" "50e918c38a11030f" [
    express .parties .effect .provider [.«许可限制数据费用记录审计产权反馈保密终止后果免责赔偿责任杂项定义存续»]
      { required := [.«协议届满或终止»] }]

-- 顺位 · 协议文件冲突时，平台适用顺序为本协议先于链接条款
def paragraph_35669 : Clause :=
  clause 35669 "13.14" "a6477e39bda2aea0" [
    express .provider .priority .user [.«本协议先于链接条款»]
      { required := [.«协议文件冲突»] }
      (takesPriority := ["链接条款"])]
    (needs := ["链接条款"])

-- 标题 · 双方对应的效果为标题仅为方便不影响解释
def paragraph_35864 : Clause :=
  clause 35864 "13.15" "dda38df09fd7b88b" [
    express .parties .effect .provider [.«标题仅为方便不影响解释»]]

-- 主体 · 平台对应的效果为新加坡Omnipath公司经营平台和服务
def paragraph_36048 : Clause :=
  clause 36048 "14.1" "3226e9a02309cefe" [
    express .provider .effect .user [.«新加坡Omnipath公司经营平台和服务»]]

-- 关联 · 下列直接间接控制关系均构成关联
def paragraph_36260 : Clause :=
  clause 36260 "14.2" "5f23fc470c13fd70" [] (reason := "下列直接间接控制关系均构成关联")

-- 被控 · 被一方控制时，相关主体对应的效果为属关联
def paragraph_36324 : Clause :=
  clause 36324 "14.2.(a)" "c1dbe6eb0ba6dcff" [
    express .group .effect .provider [.«属关联»] { required := [.«被一方控制»] }] (sources := [36260])

-- 控制 · 控制一方时，相关主体对应的效果为属关联
def paragraph_36354 : Clause :=
  clause 36354 "14.2.(b)" "b84afd0ab554c515" [
    express .group .effect .provider [.«属关联»] { required := [.«控制一方»] }] (sources := [36260])

-- 共同 · 受共同控制时，相关主体对应的效果为属关联
def paragraph_36379 : Clause :=
  clause 36379 "14.2.(c)" "8a3b142941d30cd2" [
    express .group .effect .provider [.«属关联»] { required := [.«受共同控制»] }] (sources := [36260])

-- 投票 · 持有至少半数表决权时，相关主体对应的效果为构成控制
def paragraph_36553 : Clause :=
  clause 36553 "14.2.(a)@36553" "0dd15a1b822df45c" [
    express .group .effect .provider [.«构成控制»] { required := [.«持有至少半数表决权»] }] (sources := [36379])

-- 指挥 · 能够指挥事务时，相关主体对应的效果为构成控制
def paragraph_36614 : Clause :=
  clause 36614 "14.2.(b)@36614" "78326faf87de93af" [
    express .group .effect .provider [.«构成控制»] { required := [.«能够指挥事务»] }] (sources := [36379])

-- 董事 · 控制董事会等组成时，相关主体对应的效果为构成控制
def paragraph_36656 : Clause :=
  clause 36656 "14.2.(c)@36656" "f518af747d423b8d" [
    express .group .effect .provider [.«构成控制»] { required := [.«控制董事会等组成»] }] (sources := [36379])

-- 应用 · 包括使用服务的软件应用小程序网站及可比产品服务
def paragraph_36731 : Clause :=
  clause 36731 "14.3" "b7da322df17503c0" [] (reason := "包括使用服务的软件应用小程序网站及可比产品服务")

-- 用户 · 最终用户含以下实体或个人
def paragraph_36887 : Clause :=
  clause 36887 "14.4" "862c25c05c291d4f" [] (reason := "最终用户含以下实体或个人")

-- 使用 · 接受或使用客户应用时，其他用户对应的效果为属最终用户
def paragraph_36933 : Clause :=
  clause 36933 "14.4.(i)" "5eb799c85418c018" [
    express .otherUser .effect .user [.«属最终用户»] { required := [.«接受或使用客户应用»] }] (sources := [36887])

-- 访问 · 在应用内为个人使用访问任一部分服务且无分许可权时，其他用户对应的效果为属最终用户
def paragraph_36982 : Clause :=
  clause 36982 "14.4.(i)@36982" "1552ed9374c38499" [
    express .otherUser .effect .user [.«属最终用户»]
      { required := [.«在应用内为个人使用访问任一部分服务», .«无分许可权»] }] (sources := [36887])

-- 内容 · 含公司及第三方许可方通过服务提供的地图地形影像路况地点等
def paragraph_37116 : Clause :=
  clause 37116 "14.5" "5c0de40d2d9dd677" [] (reason := "含公司及第三方许可方通过服务提供的地图地形影像路况地点等")

-- 工具 · 开发包涵盖软件库及工具
def paragraph_37347 : Clause :=
  clause 37347 "14.6" "6b68e6b4712c6d91" [] (reason := "开发包涵盖软件库及工具")

-- 服务 · 软件开发包接口工具内容及文档等依各附件
def paragraph_37467 : Clause :=
  clause 37467 "14.7" "1428a2ee0627cd18" [] (needs := ["各适用Addendum"]) (reason := "软件开发包接口工具内容及文档等依各附件")

-- 文档 · 提供的书面材料及规格
def paragraph_37705 : Clause :=
  clause 37705 "14.8" "dad688436b4ffeb2" [] (reason := "提供的书面材料及规格")

-- 高危 · 使用或故障可能致死亡伤害环境损坏时，双方对应的效果为属高风险活动
def paragraph_37815 : Clause :=
  clause 37815 "14.9" "8ff90f831ecbb6a0" [
    express .parties .effect .provider [.«属高风险活动»] { required := [.«使用或故障可能致死亡伤害环境损坏»] }]

-- 应急 · 应急响应服务时，双方对应的效果为属高风险活动
def paragraph_37973 : Clause :=
  clause 37973 "14.9.(a)" "a0013cff780eeef0" [
    express .parties .effect .provider [.«属高风险活动»] { required := [.«应急响应服务»] }] (sources := [37815])

-- 控制 · 自动半自动车辆或无人机控制时，双方对应的效果为属高风险活动
def paragraph_38006 : Clause :=
  clause 38006 "14.9.(b)" "2fc54a3e69e930de" [
    express .parties .effect .provider [.«属高风险活动»]
      { required := [.«自动半自动车辆或无人机控制»] }] (sources := [37815])

-- 航海 · 船舶导航时，双方对应的效果为属高风险活动
def paragraph_38067 : Clause :=
  clause 38067 "14.9.(c)" "3b5c6c80bd0625f3" [
    express .parties .effect .provider [.«属高风险活动»] { required := [.«船舶导航»] }] (sources := [37815])

-- 航空 · 航空时，双方对应的效果为属高风险活动
def paragraph_38090 : Clause :=
  clause 38090 "14.9.(d)" "ec3665b0cf95f8b6" [
    express .parties .effect .provider [.«属高风险活动»] { required := [.«航空»] }] (sources := [37815])

-- 空管 · 空中交通管制时，双方对应的效果为属高风险活动
def paragraph_38104 : Clause :=
  clause 38104 "14.9.(e)" "cd3170dd6bb7d9b4" [
    express .parties .effect .provider [.«属高风险活动»] { required := [.«空中交通管制»] }] (sources := [37815])

-- 核能 · 核设施运行时，双方对应的效果为属高风险活动
def paragraph_38129 : Clause :=
  clause 38129 "14.9.(f)" "fe50ed9a336e7d20" [
    express .parties .effect .provider [.«属高风险活动»] { required := [.«核设施运行»] }] (sources := [37815])

-- 保密 · 一方或关联方依约披露且标密或通常认为保密，排除接收方独立开发或第三方无保密义务合法给予或非接收方过错公开时，双方对应的效果为属保密资料
def paragraph_38163 : Clause :=
  clause 38163 "14.10" "16fe5d54b6c5eae5" [
    express .parties .effect .provider [.«属保密资料»]
      { required := [.«一方或关联方依约披露», .«标密或通常认为保密»],
        excluded := [.«接收方独立开发», .«第三方无保密义务合法给予», .«非接收方过错公开»] }]

-- 标志 · 公司及关联方商标图标服务标志商号及相似标识
def paragraph_38641 : Clause :=
  clause 38641 "14.11" "51adcee0bb628d3e" [] (reason := "公司及关联方商标图标服务标志商号及相似标识")

-- 权利 · 全球已注册未注册专利版权商标商业秘密设计数据库域名精神权利等
def paragraph_38770 : Clause :=
  clause 38770 "14.12" "db034f3c607079a8" [] (reason := "全球已注册未注册专利版权商标商业秘密设计数据库域名精神权利等")

def agreement : Agreement where
  version := "alibaba-amap-openplatform-us-5fb1b971ecad9aa6"
  operator := "Omnipath Pte. Ltd.（英文平台协议，个人资格与实际可用性分别待核）"
  clauses := [
    paragraph_2439, paragraph_2459, paragraph_2795, paragraph_2998,
    paragraph_3040, paragraph_3095, paragraph_3168, paragraph_3216,
    paragraph_3370, paragraph_3440, paragraph_3493, paragraph_3616,
    paragraph_3674, paragraph_3743, paragraph_3934, paragraph_4486,
    paragraph_5373, paragraph_5680, paragraph_5814, paragraph_5939,
    paragraph_5997, paragraph_6162, paragraph_6325, paragraph_6554,
    paragraph_6634, paragraph_6721, paragraph_6893, paragraph_6993,
    paragraph_7061, paragraph_7093, paragraph_7123, paragraph_7230,
    paragraph_7276, paragraph_7376, paragraph_7399, paragraph_7502,
    paragraph_7677, paragraph_7767, paragraph_7840, paragraph_8282,
    paragraph_8367, paragraph_8477, paragraph_8663, paragraph_8719,
    paragraph_8803, paragraph_8867, paragraph_8958, paragraph_9013,
    paragraph_9114, paragraph_9693, paragraph_10157, paragraph_10422,
    paragraph_10947, paragraph_11420, paragraph_12099, paragraph_12378,
    paragraph_12585, paragraph_13031, paragraph_13805, paragraph_14471,
    paragraph_14923, paragraph_15946, paragraph_17159, paragraph_17451,
    paragraph_17568, paragraph_17645, paragraph_17751, paragraph_17848,
    paragraph_18033, paragraph_18280, paragraph_18411, paragraph_18866,
    paragraph_18999, paragraph_19147, paragraph_19224, paragraph_19724,
    paragraph_19966, paragraph_20047, paragraph_20207, paragraph_20334,
    paragraph_20658, paragraph_21713, paragraph_22283, paragraph_22906,
    paragraph_23314, paragraph_23462, paragraph_23566, paragraph_23693,
    paragraph_23820, paragraph_24465, paragraph_24527, paragraph_24575,
    paragraph_24604, paragraph_24774, paragraph_24883, paragraph_25028,
    paragraph_25137, paragraph_25329, paragraph_25470, paragraph_25561,
    paragraph_25666, paragraph_26113, paragraph_26209, paragraph_26296,
    paragraph_26442, paragraph_26577, paragraph_26972, paragraph_27044,
    paragraph_27146, paragraph_27220, paragraph_27343, paragraph_28558,
    paragraph_28625, paragraph_28719, paragraph_28800, paragraph_29056,
    paragraph_29210, paragraph_29289, paragraph_29536, paragraph_29690,
    paragraph_29816, paragraph_29863, paragraph_29929, paragraph_30000,
    paragraph_30325, paragraph_30432, paragraph_30494, paragraph_30603,
    paragraph_30683, paragraph_30818, paragraph_30985, paragraph_31132,
    paragraph_31374, paragraph_31468, paragraph_31585, paragraph_31778,
    paragraph_31851, paragraph_31902, paragraph_32133, paragraph_32236,
    paragraph_32308, paragraph_32361, paragraph_32466, paragraph_32762,
    paragraph_33022, paragraph_33463, paragraph_33673, paragraph_33916,
    paragraph_34065, paragraph_34174, paragraph_34329, paragraph_34467,
    paragraph_34586, paragraph_35030, paragraph_35168, paragraph_35669,
    paragraph_35864, paragraph_36048, paragraph_36260, paragraph_36324,
    paragraph_36354, paragraph_36379, paragraph_36553, paragraph_36614,
    paragraph_36656, paragraph_36731, paragraph_36887, paragraph_36933,
    paragraph_36982, paragraph_37116, paragraph_37347, paragraph_37467,
    paragraph_37705, paragraph_37815, paragraph_37973, paragraph_38006,
    paragraph_38067, paragraph_38090, paragraph_38104, paragraph_38129,
    paragraph_38163, paragraph_38641, paragraph_38770]

end Lean4Terms.Corporations.Alibaba.Amap.US.OpenPlatform.Updated20261028H5fb1b971
