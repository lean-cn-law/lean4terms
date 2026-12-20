import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6

open Lean4Terms.Agreements

-- 运营 · 平台对应的效果为运营地图小程序含工作地图客户地图以使用名称为准
def paragraph_15 : Clause :=
  clause 15 "@15" "aafa1511ecdb7cc4" [
    express .provider .effect .user [.«运营地图小程序含工作地图客户地图以使用名称为准»]]

-- 接受 · 用户应先细读协议特别是加粗下划线部分
def paragraph_119 : Clause :=
  clause 119 "@119" "a271d5413569702c" [
    express .user .duty .provider [.«先细读协议特别是加粗下划线部分»],
    express .user .effect .provider [.«视为完全理解同意»] { alternatives := [.«勾选同意», .«其他方式接受»] },
    express .user .permission .provider [.«按高德服务条款联系方式询问»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«依约询问»] },
    express .user .advice .provider [.«勿继续操作»]
      { alternatives := [.«不同意任一内容», .«无法准确理解解释»] }]
    (needs := ["高德服务条款@AGD"])

-- 形态 · 属高德地图应用服务，非免安装独立应用
def paragraph_305 : Clause :=
  clause 305 "@305" "ab73c3e57c5ff33f" [] (reason := "属高德地图应用服务，非免安装独立应用")

-- 组织 · 组织对应的效果为组织授权超管创建邀请配置管理小程序含认证与未认证组织、包括法人非法人组织个体工商户自然人等
def paragraph_475 : Clause :=
  clause 475 "1" "93412a304e40f447" [
    express .organization .effect .provider [.«组织授权超管创建邀请配置管理小程序含认证与未认证组织», .«包括法人非法人组织个体工商户自然人等»]]

-- 认证 · 符合认证条件时，组织可提交资料申请认证
def paragraph_734 : Clause :=
  clause 734 "2" "03cc753f782de7bd" [
    express .organization .permission .provider [.«提交资料申请认证»] { required := [.«符合认证条件»] },
    express .provider .effect .user [.«自行或委托第三方审核并确定身份»] { required := [.«提交认证申请»] }]

-- 标识 · 组织授权超管代表提交认证材料且高德审核通过时，组织对应的效果为取得认证身份标识和专属权益
def paragraph_849 : Clause :=
  clause 849 "3" "ba09898cb7be5510" [
    express .organization .effect .provider [.«取得认证身份标识和专属权益»]
      { required := [.«组织授权超管代表提交认证材料», .«高德审核通过»] }]

-- 组织超管 · 经组织授权或指定为组织超管时，管理员有权创建管理多图代表授权加入授权管理单图和监督成员
def paragraph_934 : Clause :=
  clause 934 "4" "8704e5bb7625dcc9" [
    express .administrator .power .organization [.«创建管理多图代表授权加入授权管理单图和监督成员»]
      { required := [.«经组织授权或指定为组织超管»] }]

-- 组织管理 · 被组织超管指定为组织管理员时，管理员有权按授权创建管理多图代表授权加入授权管理单图和监督成员
def paragraph_1081 : Clause :=
  clause 1081 "5" "ea7a6edc0f68c0f4" [
    express .administrator .power .organization [.«按授权创建管理多图代表授权加入授权管理单图和监督成员»]
      { required := [.«被组织超管指定为组织管理员»] },
    express .administrator .ban .organization [.«删除地图小程序»] { required := [.«被组织超管指定为组织管理员»] }]

-- 地图超管 · 组织超管邀请并授权创建单图时，管理员有权创建管理单图设置管理员邀请加入监督成员、转移身份或解散地图撤销身份
def paragraph_1237 : Clause :=
  clause 1237 "6" "4f4e84b502c315be" [
    express .administrator .power .organization [.«创建管理单图设置管理员邀请加入监督成员», .«转移身份或解散地图撤销身份»]
      { required := [.«组织超管邀请并授权创建单图»] },
    express .administrator .duty .organization [.«确保接任者获组织超管授权»] { required := [.«转移地图超管身份»] }]

-- 地图管理 · 被地图超管指定为地图管理员时，管理员有权依授权管理单图邀请加入监督使用
def paragraph_1422 : Clause :=
  clause 1422 "7" "af20328d909c58d7" [
    express .administrator .power .organization [.«依授权管理单图邀请加入监督使用»]
      { required := [.«被地图超管指定为地图管理员»] }]

-- 普通成员 · 经各级管理员之一邀请加入或自主申请并获管理员同意时，用户对应的效果为成为普通成员受管理
def paragraph_1516 : Clause :=
  clause 1516 "8" "d37ed652e44efdf7" [
    express .user .effect .organization [.«成为普通成员受管理»]
      { alternatives := [.«经各级管理员之一邀请加入», .«自主申请并获管理员同意»] }]

-- 基础数据 · 平台对应的效果为享有高德展示的地图地理路线门店等业务数据
def paragraph_1628 : Clause :=
  clause 1628 "9" "8b6011957fb213dc" [
    express .provider .effect .user [.«享有高德展示的地图地理路线门店等业务数据»]]

-- 签约 · 双方对应的效果为组织和五类成员分别与高德在北京朝阳签约
def paragraph_1759 : Clause :=
  clause 1759 "1@1759" "feb5aef5ed73b6cd" [
    express .parties .effect .provider [.«组织和五类成员分别与高德在北京朝阳签约»]]

-- 范围 · 您含组织和成员，成员含四类管理员与普通成员
def paragraph_1815 : Clause :=
  clause 1815 "2@1815" "94e7bd0233c29f6e" [] (reason := "您含组织和成员，成员含四类管理员与普通成员")

-- 登录 · 使用地图小程序时，用户应先注册并登录高德地图账号
def paragraph_1942 : Clause :=
  clause 1942 "1@1942" "f6142fa4e3c2f964" [
    express .user .duty .provider [.«先注册并登录高德地图账号»] { required := [.«使用地图小程序»] }]

-- 账号 · 用户应依主条款账号规则注册维护
def paragraph_1985 : Clause :=
  clause 1985 "2@1985" "01172ca1e666e969" [
    express .user .duty .provider [.«依主条款账号规则注册维护»],
    express .provider .duty .user [.«依主条款基本政策和账号规则管理资料»]]
    (needs := ["高德服务条款@AGD", "高德地图基本功能隐私政策@AGP", "高德账号相关规则@AGH"])

-- 建号 · 经组织授权超管创建地图小程序时，平台对应的效果为为组织和组织超管分别创建组织及成员虚拟账号
def paragraph_2104 : Clause :=
  clause 2104 "@2104" "6bf463ee2baba3f9" [
    express .provider .effect .user [.«为组织和组织超管分别创建组织及成员虚拟账号»] { required := [.«经组织授权超管创建地图小程序»] },
    express .administrator .effect .provider [.«管理组织虚拟账号»] { required := [.«经组织授权超管创建地图小程序»] },
    express .provider .effect .user [.«创建对应成员虚拟账号»] { required := [.«其他成员进入地图小程序»] },
    express .provider .effect .user [.«成员虚拟账号关联所属组织虚拟账号»] { required := [.«已建成员虚拟账号»] }]

-- 注销 · 组织有权注销组织及成员虚拟账号
def paragraph_2328 : Clause :=
  clause 2328 "2(1)" "e36de5ce73712593" [
    express .organization .power .user [.«注销组织及成员虚拟账号»],
    express .provider .effect .user [.«组织和成员虚拟账号注销», .«删除两类虚拟账号下专有服务产生的数据»]
      { required := [.«组织超管经授权删除地图小程序»] },
    express .provider .effect .user [.«不影响成员高德账号及高德处理的基础服务数据»] { required := [.«成员虚拟账号注销»] }]

-- 退出 · 组织成员时，用户可退出地图小程序
def paragraph_2492 : Clause :=
  clause 2492 "2(2)" "4b6a34f386045972" [
    express .user .permission .organization [.«退出地图小程序»] { required := [.«组织成员»] },
    express .provider .effect .user [.«不因此注销成员虚拟账号», .«不因此删除组织虚拟账号下数据»]
      { required := [.«成员退出地图小程序»] }]

-- 销号 · 成员注销高德账号时，平台对应的效果为删除高德处理的地图小程序基础服务数据、不影响成员虚拟账号和项下数据
def paragraph_2544 : Clause :=
  clause 2544 "2(3)" "c34e68ebbed90f5f" [
    express .provider .effect .user [.«删除高德处理的地图小程序基础服务数据», .«不影响成员虚拟账号和项下数据»]
      { required := [.«成员注销高德账号»] }]

-- 分类 · 两类地图工具服务
def paragraph_2648 : Clause :=
  clause 2648 "@2648" "4e8b87906dc0cbbb" [] (reason := "两类地图工具服务")

-- 基础 · 平台对应的效果为向组织成员提供账号定位搜索实时共享规划导航反馈等基础服务
def paragraph_2681 : Clause :=
  clause 2681 "1@2681" "6f74933feb76459b" [
    express .provider .effect .user [.«向组织成员提供账号定位搜索实时共享规划导航反馈等基础服务»]]

-- 专有 · 两项专有子服务
def paragraph_2758 : Clause :=
  clause 2758 "2@2758" "b54114978a4deca2" [] (reason := "两项专有子服务")

-- 账号 · 平台对应的效果为提供组织成员虚拟账号订单认证服务
def paragraph_2783 : Clause :=
  clause 2783 "2(1)@2783" "a41f614828a0cfa8" [
    express .provider .effect .organization [.«提供组织成员虚拟账号订单认证服务»]] (sources := [2758])

-- 组织 · 组织人员任务及客户管理功能
def paragraph_2832 : Clause :=
  clause 2832 "2(2)@2832" "b5c2839222b7e6c1" [] (sources := [2758]) (reason := "组织人员任务及客户管理功能")

-- 业务 · 平台对应的效果为提供记录导入制图任务打卡出勤拓客选址等
def paragraph_2883 : Clause :=
  clause 2883 "2(2).a)" "b4e82764b7fda777" [
    express .provider .effect .user [.«提供记录导入制图任务打卡出勤拓客选址等»]] (sources := [2832])

-- 统计 · 平台对应的效果为提供任务点位打卡统计组织架构公告调度等
def paragraph_2982 : Clause :=
  clause 2982 "2(2).b)" "07a2b902573008be" [
    express .provider .effect .organization [.«提供任务点位打卡统计组织架构公告调度等»]] (sources := [2832])

-- 精度 · 平台声明免于承担准确及时完整及功能效果保证
def paragraph_3025 : Clause :=
  clause 3025 "2@3025" "6f36c12a9100125b" [
    express .provider .disclaimer .user [.«准确及时完整及功能效果保证»],
    express .provider .effect .user [.«仅作辅助指示»]]

-- 版本 · 所用版本不同或升级商业权益不同或认证状态不同时，平台对应的效果为功能权益不同
def paragraph_3173 : Clause :=
  clause 3173 "1@3173" "14405b2b52b67f73" [
    express .provider .effect .user [.«功能权益不同»]
      { alternatives := [.«所用版本不同», .«升级商业权益不同», .«认证状态不同»] },
    express .provider .priority .user [.«功能依实际使用»]
      (takesPriority := ["一般功能介绍"])]
    (needs := ["一般功能介绍"])

-- 命名 · 组织超管或组织管理员时，管理员有权授权本图成员自定义分组功能及名称
def paragraph_3256 : Clause :=
  clause 3256 "2@3256" "0700c08493f79223" [
    express .administrator .power .provider [.«授权本图成员自定义分组功能及名称»]
      { alternatives := [.«组织超管», .«组织管理员»] },
    express .provider .effect .user [.«图内全员可见»] { required := [.«自定义完成»] },
    express .provider .priority .user [.«依实际展示名称»]
      (takesPriority := ["条文功能分组名称"])]
    (needs := ["条文功能分组名称"])

-- 渠道 · 平台对应的效果为经应用网页接口和钉钉客户地图等渠道提供差异功能
def paragraph_3379 : Clause :=
  clause 3379 "3@3379" "43d17eaef8036a8a" [
    express .provider .effect .user [.«经应用网页接口和钉钉客户地图等渠道提供差异功能»],
    express .provider .priority .user [.«具体功能以实际版本为准»]
      (takesPriority := ["一般功能介绍"])]
    (needs := ["一般功能介绍"])

-- 身份 · 有多重身份时，平台对应的效果为区分加入的小程序及地图类型权限提供服务
def paragraph_3481 : Clause :=
  clause 3481 "4@3481" "02ae40bacf7e32c0" [
    express .provider .effect .user [.«区分加入的小程序及地图类型权限提供服务»] { required := [.«有多重身份»] }]

-- 角色 · 高德独立处理范围
def paragraph_3553 : Clause :=
  clause 3553 "五.(一)" "2118b6936a30e826" [] (reason := "高德独立处理范围")

-- 目的 · 平台对应的效果为为安全和提供基础服务处理个人信息
def paragraph_3576 : Clause :=
  clause 3576 "@3576" "0af8591b4dcadd36" [
    express .provider .effect .user [.«为安全和提供基础服务处理个人信息»]] (sources := [3553])

-- 账号 · 使用高德账号功能时，平台对应的效果为收集设备昵称头像及已有手机号
def paragraph_3619 : Clause :=
  clause 3619 "1@3619" "74ad965148231bbb" [
    express .provider .effect .user [.«收集设备昵称头像及已有手机号»] { required := [.«使用高德账号功能»] },
    express .provider .permission .organization [.«为组织管理共享昵称头像»]
      { required := [.«使用高德账号功能»] }] (sources := [3576])

-- 定位 · 系统定位已授权，使用定位或使用实时共享或使用顺路规划或使用导航时，平台对应的效果为收集动态位置所选地点导航记录
def paragraph_3701 : Clause :=
  clause 3701 "2@3701" "75b0c540f3ff4d5e" [
    express .provider .effect .user [.«收集动态位置所选地点导航记录»]
      { required := [.«系统定位已授权»],
        alternatives := [.«使用定位», .«使用实时共享», .«使用顺路规划», .«使用导航»] },
    express .provider .effect .user [.«位置可被管理员及其他已开启共享成员查看»] { required := [.«开启实时位置共享»] },
    express .provider .permission .organization [.«受托按授权向组织提供个人信息»]
      { required := [.«主动向组织及管理员共享»] }] (sources := [3576])

-- 搜索 · 使用搜索时，平台对应的效果为收集关键词记录浏览点击日志和设备等
def paragraph_3870 : Clause :=
  clause 3870 "3@3870" "3a2954852f15941d" [
    express .provider .effect .user [.«收集关键词记录浏览点击日志和设备等»]
      { required := [.«使用搜索»] }] (sources := [3576])

-- 反馈 · 用户反馈或地点反馈时，平台对应的效果为收集反馈记录含可能涉及位置地址问题电话
def paragraph_3932 : Clause :=
  clause 3932 "4@3932" "7e4387455ed5496f" [
    express .provider .effect .user [.«收集反馈记录含可能涉及位置地址问题电话»]
      { alternatives := [.«用户反馈», .«地点反馈»] }] (sources := [3576])

-- 保障 · 使用地图小程序时，平台对应的效果为为全功能运行和安全收用设备设置及日志
def paragraph_4013 : Clause :=
  clause 4013 "5@4013" "3eb1dcf19246f20f" [
    express .provider .effect .user [.«为全功能运行和安全收用设备设置及日志»]
      { required := [.«使用地图小程序»] }] (sources := [3576])

-- 响应 · 平台应按基本政策或另授选择设置处理信息、依政策与功能现状响应查阅更正补充复制删除等
def paragraph_4087 : Clause :=
  clause 4087 "5@4087" "c686d3e72203e2d4" [
    express .provider .duty .user [.«按基本政策或另授选择设置处理信息», .«依政策与功能现状响应查阅更正补充复制删除等»]] (sources := [3576])
    (needs := ["高德地图基本功能隐私政策@AGP", "另行授权选择设置"])

-- 角色 · 组织独立处理与高德受托范围
def paragraph_4218 : Clause :=
  clause 4218 "5.(二)" "a7b7356acf629565" [] (reason := "组织独立处理与高德受托范围")

-- 受托 · 使用组织相关功能时，组织对应的效果为作为处理者收成员个人信息
def paragraph_4241 : Clause :=
  clause 4241 "5@4241" "b87141d1200ddfe0" [
    express .organization .effect .user [.«作为处理者收成员个人信息»] { required := [.«使用组织相关功能»] },
    express .provider .effect .organization [.«受托按组织及获授权管理员指令处理含收存用删»]
      { required := [.«使用组织相关功能»] }] (sources := [4218])

-- 依据 · 组织处理成员个人信息时，组织应具备合同必要人力管理必要授权或其他合法依据、确保能委托高德履约、依法告知目的方式种类范围等
def paragraph_4390 : Clause :=
  clause 4390 "5@4390" "26de14693a8e6164" [
    express .organization .duty .user [.«具备合同必要人力管理必要授权或其他合法依据», .«确保能委托高德履约», .«依法告知目的方式种类范围等»]
      { required := [.«组织处理成员个人信息»] }] (sources := [4241])

-- 资料 · 创建小程序或地图或加入小程序或地图时，组织对应的效果为委托高德为服务收用头像昵称
def paragraph_4617 : Clause :=
  clause 4617 "1(1)" "ae77dc13afbddabc" [
    express .organization .effect .user [.«委托高德为服务收用头像昵称»]
      { alternatives := [.«创建小程序或地图», .«加入小程序或地图»] },
    express .user .permission .provider [.«另设或更改专属头像昵称»]] (sources := [4241])

-- 制图 · 记录或导入制作地图内容时，组织对应的效果为委托按功能收用名称地址颜色图标文件夹负责人照片业务描述经纬度及页面信息
def paragraph_4702 : Clause :=
  clause 4702 "1(2)" "258dc6e479909a02" [
    express .organization .effect .user [.«委托按功能收用名称地址颜色图标文件夹负责人照片业务描述经纬度及页面信息»]
      { required := [.«记录或导入制作地图内容»] }] (sources := [4241])

-- 任务 · 使用任务时，组织对应的效果为委托按功能收用任务描述执行人时间地点条件轨迹情况及页面信息
def paragraph_4858 : Clause :=
  clause 4858 "1(3)" "a3ad115ac15e8129" [
    express .organization .effect .user [.«委托按功能收用任务描述执行人时间地点条件轨迹情况及页面信息»]
      { required := [.«使用任务»] }] (sources := [4241])

-- 打卡 · 使用打卡时，组织对应的效果为委托高德收用打卡位置时间备注照片次数和页面信息
def paragraph_4960 : Clause :=
  clause 4960 "1(4)" "8ff157ec338f93af" [
    express .organization .effect .user [.«委托高德收用打卡位置时间备注照片次数和页面信息»]
      { required := [.«使用打卡»] }] (sources := [4241])

-- 轨迹 · 接受管理员邀请开通轨迹且系统定位已授权时，组织对应的效果为委托在设定时段持续收位置时间里程并分析供本人及管理员查阅
def paragraph_5037 : Clause :=
  clause 5037 "1(5)" "6d10877e4a15b5a6" [
    express .organization .effect .user [.«委托在设定时段持续收位置时间里程并分析供本人及管理员查阅»]
      { required := [.«接受管理员邀请开通轨迹», .«系统定位已授权»] },
    express .provider .effect .user [.«退出应用仍记录动态位置并自启动»]
      { required := [.«接受管理员邀请开通轨迹», .«系统定位已授权», .«选择退出后记录», .«系统自启动授权允许», .«设定记录时段内», .«退出高德地图应用»] },
    express .administrator .permission .user [.«按权限导出出勤轨迹»] { required := [.«有出勤轨迹», .«获相应管理权限»] },
    express .user .advice .provider [.«谨慎使用»] { required := [.«选择出勤轨迹»] }] (sources := [4241])

-- 共享 · 向组织及管理员共享基础服务个人信息时，组织有权委托高德按第五条收用
def paragraph_5284 : Clause :=
  clause 5284 "1(6)" "f2bc400ccd356b3f" [
    express .organization .power .provider [.«委托高德按第五条收用»]
      { required := [.«向组织及管理员共享基础服务个人信息»] }] (sources := [4241])

-- 拓客 · 使用一键拓客时，组织对应的效果为委托收用城市区域搜索历史导入地点名称地址及展示内容
def paragraph_5392 : Clause :=
  clause 5392 "1(7)" "a1c87a60eb7d84f1" [
    express .organization .effect .user [.«委托收用城市区域搜索历史导入地点名称地址及展示内容»]
      { required := [.«使用一键拓客»] }] (sources := [4241])

-- 选址 · 使用门店选址时，组织对应的效果为委托收用区域行业推荐数量辐射范围品牌偏好及展示内容
def paragraph_5472 : Clause :=
  clause 5472 "1(8)" "37867d87c3667441" [
    express .organization .effect .user [.«委托收用区域行业推荐数量辐射范围品牌偏好及展示内容»]
      { required := [.«使用门店选址»] }] (sources := [4241])

-- 公开 · 依前款收集信息时，平台对应的效果为按功能和组织设置允许相应权限用户在权限内查看使用、受托在小程序范围内公开以上信息
def paragraph_5551 : Clause :=
  clause 5551 "1(9)" "15b0ce820891a7f0" [
    express .provider .effect .organization [.«按功能和组织设置允许相应权限用户在权限内查看使用», .«受托在小程序范围内公开以上信息»]
      { required := [.«依前款收集信息»] }] (sources := [4241])

-- 统计 · 依前款收集信息时，组织对应的效果为委托分析加工信息优化功能并按现状展示打卡统计等
def paragraph_5648 : Clause :=
  clause 5648 "1(10)" "8a7ac3d3c732b24e" [
    express .organization .effect .user [.«委托分析加工信息优化功能并按现状展示打卡统计等»]
      { required := [.«依前款收集信息»] }] (sources := [4241])

-- 导出 · 组织有权导出作为处理者处理的个人信息
def paragraph_5773 : Clause :=
  clause 5773 "1(11)" "b8cb34fea2f87100" [
    express .organization .power .user [.«导出作为处理者处理的个人信息»],
    express .provider .effect .organization [.«受托按现状协助导出成员个人信息»]
      { required := [.«组织设置成员有导出权限», .«安全且合法合规»] },
    express .organization .duty .provider [.«另商导出方式范围费用»]
      { required := [.«要求协助导出超现状»] }] (sources := [4241])

-- 查看 · 组织设置委托公开的信息且组织成员时，用户可在权限范围内查看使用
def paragraph_5959 : Clause :=
  clause 5959 "2(1)@5959" "b6627b41d60908d6" [
    express .user .permission .organization [.«在权限范围内查看使用»]
      { required := [.«组织设置委托公开的信息», .«组织成员»] }] (sources := [4241])

-- 转发 · 管理员授权成员且成员通过分享提供功能向第三方提供时，平台对应的效果为受托协助成员向第三方提供信息
def paragraph_6034 : Clause :=
  clause 6034 "2(2)@6034" "59695ff0dbc2ded4" [
    express .provider .effect .organization [.«受托协助成员向第三方提供信息»]
      { required := [.«管理员授权成员», .«成员通过分享提供功能向第三方提供»] },
    express .external .permission .user [.«继续分享内容»] { required := [.«获分享»] },
    express .user .effect .provider [.«昵称头像地图名任务内容等公开»] { required := [.«使用分享功能»] },
    express .user .advice .provider [.«谨慎使用分享功能»]] (sources := [4241])

-- 存储 · 组织使用服务期间，排除法规另有规定时，平台应持续保存组织处理的成员个人信息
def paragraph_6181 : Clause :=
  clause 6181 "@6181" "891049b79571910c" [
    express .provider .duty .organization [.«持续保存组织处理的成员个人信息»]
      { required := [.«组织使用服务期间»],
        excluded := [.«法规另有规定»] },
    express .provider .duty .user [.«及时从业务系统删除使不可检索访问»]
      { alternatives := [.«组织超管删除小程序», .«地图超管删除单图», .«获删除权限成员自行删除», .«另定存储期满»] }] (sources := [4241])
    (needs := ["另约存储期限"])

-- 响应 · 平台对应的效果为按现状及授权权限协助响应查改补删请求
def paragraph_6390 : Clause :=
  clause 6390 "@6390" "237694ff9de1a299" [
    express .provider .effect .organization [.«按现状及授权权限协助响应查改补删请求»],
    express .provider .priority .user [.«响应路径依实际展示»] (takesPriority := ["一般功能介绍"]),
    express .organization .duty .provider [.«另商响应方式并支付合理成本含技术人力赔偿罚金等»]
      { required := [.«要求实现方式范围超现状»] }] (sources := [4241])
    (needs := ["一般功能介绍"])

-- 联系 · 对组织处理的个人信息有疑问或主张权利时，用户可优先联系组织或管理员
def paragraph_6670 : Clause :=
  clause 6670 "@6670" "0170ebd01e09e5c4" [
    express .user .permission .organization [.«优先联系组织或管理员»]
      { required := [.«对组织处理的个人信息有疑问或主张权利»] }] (sources := [4241])

-- 副本 · 高德账号注销完成且原内容被他人可见且已在其账号存副本时，其他用户可能继续使用或允许他人使用
def paragraph_6742 : Clause :=
  clause 6742 "@6742" "757461e153436f53" [
    express .otherUser .possibility .user [.«继续使用或允许他人使用»]
      { required := [.«高德账号注销完成», .«原内容被他人可见且已在其账号存副本»] }]

-- 直接 · 高德直接处理的组织信息
def paragraph_6839 : Clause :=
  clause 6839 "六.(一)" "149c26f296a81843" [] (reason := "高德直接处理的组织信息")

-- 授权 · 使用组织账号服务时，组织应授权组织超管或其他成员提供资料
def paragraph_6857 : Clause :=
  clause 6857 "@6857" "b0d0fb86b33d3151" [
    express .organization .duty .provider [.«授权组织超管或其他成员提供资料»] { required := [.«使用组织账号服务»] },
    express .provider .power .organization [.«依约处理下列资料»]
      { required := [.«使用组织账号服务»] }] (sources := [6839])

-- 名称 · 创建地图小程序及组织虚拟账号时，组织应提供组织名和头像
def paragraph_6955 : Clause :=
  clause 6955 "六(1)" "05a3a44951484747" [
    express .organization .duty .provider [.«提供组织名和头像»] { required := [.«创建地图小程序及组织虚拟账号»] },
    express .provider .effect .organization [.«小程序内公开组织名头像»]
      { required := [.«创建地图小程序及组织虚拟账号»] }] (sources := [6857])

-- 升级 · 拟升级时，组织应提供授权成员购买升级的订单资料
def paragraph_7015 : Clause :=
  clause 7015 "六(2)" "694d86381f35246b" [
    express .organization .duty .provider [.«提供授权成员购买升级的订单资料»] { required := [.«拟升级»] },
    express .organization .permission .provider [.«授权成员提供抬头税号日期电话邮箱收件人订单等»]
      { required := [.«需开票»] },
    express .organization .duty .provider [.«提供收件人手机配送地址»]
      { required := [.«需纸票»] }] (sources := [6857])

-- 认证 · 拟用认证关联功能时，组织应经高德流程完成认证并授权组织超管提交执照代码名称法人和超管身份授权书等
def paragraph_7169 : Clause :=
  clause 7169 "六(3)" "478235717cf6c801" [
    express .organization .duty .provider [.«经高德流程完成认证并授权组织超管提交执照代码名称法人和超管身份授权书等»]
      { required := [.«拟用认证关联功能»] },
    express .provider .effect .organization [.«接入支付宝实名»] { required := [.«申请组织认证»] },
    express .external .effect .administrator [.«收集超管姓名证号面照»] { required := [.«经支付宝实名»] },
    express .provider .effect .organization [.«第三方认证不同步且未获该资料»]
      { required := [.«经第三方认证»] }] (sources := [6857])
    (needs := ["地图小程序组织用户认证服务协议"])

-- 委托 · 组织委托高德处理的组织信息
def paragraph_7512 : Clause :=
  clause 7512 "六(3).(二)" "f90441c39fdccea9" [] (reason := "组织委托高德处理的组织信息")

-- 统计 · 组织对应的效果为委托处理轨迹任务点位打卡等非个人分析统计数据
def paragraph_7534 : Clause :=
  clause 7534 "1@7534" "e98cd4faba076e2a" [
    express .organization .effect .provider [.«委托处理轨迹任务点位打卡等非个人分析统计数据»]] (sources := [7512])

-- 管理 · 管理员代表管理时，组织对应的效果为委托收取下列资料
def paragraph_7742 : Clause :=
  clause 7742 "2@7742" "621cfc702be5ffe2" [
    express .organization .effect .provider [.«委托收取下列资料»]
      { required := [.«管理员代表管理»] }] (sources := [7512])

-- 公告 · 管理员发布公告时，组织对应的效果为委托收取公告
def paragraph_7787 : Clause :=
  clause 7787 "2(1)@7787" "26be628872d03cb2" [
    express .organization .effect .provider [.«委托收取公告»] { required := [.«管理员发布公告»] },
    express .provider .effect .user [.«在图内公开»] { required := [.«管理员发布公告»] }] (sources := [7742])

-- 成员 · 使用成员管理时，组织对应的效果为委托收成员架构部门权限设置
def paragraph_7847 : Clause :=
  clause 7847 "2(2)@7847" "2d9ceebbfeaa9e9b" [
    express .organization .effect .provider [.«委托收成员架构部门权限设置»]
      { required := [.«使用成员管理»] }] (sources := [7742])

-- 调度 · 智能调度时，组织对应的效果为委托收车辆信息含类型车牌动力等
def paragraph_7893 : Clause :=
  clause 7893 "2(3)@7893" "946454ed59b4eb2e" [
    express .organization .effect .provider [.«委托收车辆信息含类型车牌动力等»]
      { required := [.«智能调度»] }] (sources := [7742])

-- 记录 · 导出高清地图时，组织对应的效果为委托收导出历史范围设置等级等
def paragraph_7946 : Clause :=
  clause 7946 "2(4)" "8d2855a395c5f06e" [
    express .organization .effect .provider [.«委托收导出历史范围设置等级等»]
      { required := [.«导出高清地图»] }] (sources := [7742])

-- 广场 · 在权限范围内时，管理员有权决定公开小程序信息至地图广场
def paragraph_8009 : Clause :=
  clause 8009 "1@8009" "1c26fbcf4d3f0fdf" [
    express .administrator .power .organization [.«决定公开小程序信息至地图广场»] { required := [.«在权限范围内»] },
    express .provider .effect .organization [.«受托协助公开»] { required := [.«管理员决定公开至广场»] },
    express .otherUser .effect .organization [.«可查看地图信息»] { required := [.«广场已公开»] },
    express .otherUser .permission .organization [.«复制公开信息»] { required := [.«广场已公开», .«管理员授权复制»] },
    express .user .advice .provider [.«谨慎使用分享功能»]]

-- 限制 · 排除协议另约或管理员代表组织同意时，平台不得主动公开组织信息
def paragraph_8113 : Clause :=
  clause 8113 "2@8113" "ee27f7c42f3a5f32" [
    express .provider .ban .organization [.«主动公开组织信息»] { excluded := [.«协议另约», .«管理员代表组织同意»] },
    express .administrator .power .organization [.«依产品现状决定小程序内是否公开组织信息»]]

-- 转交 · 管理员依组织授权使用分享提供功能向第三方提供时，平台对应的效果为受托按现状协助管理员完成组织信息提供
def paragraph_8201 : Clause :=
  clause 8201 "3@8201" "c2ec6de1394fc9b3" [
    express .provider .effect .organization [.«受托按现状协助管理员完成组织信息提供»]
      { required := [.«管理员依组织授权使用分享提供功能向第三方提供»] }]

-- 保存 · 排除法规另有规定时，平台应按以下期限保存组织信息
def paragraph_8289 : Clause :=
  clause 8289 "@8289" "dc25805b8d5a15c6" [
    express .provider .duty .organization [.«按以下期限保存组织信息»] { excluded := [.«法规另有规定»] }]

-- 直接 · 高德直接收集处理的组织用户信息，排除法规另有规定时，平台应持续保存至组织终止使用之日起三年
def paragraph_8324 : Clause :=
  clause 8324 "1@8324" "50afbddbd217e4a0" [
    express .provider .duty .organization [.«持续保存至组织终止使用之日起三年»]
      { required := [.«高德直接收集处理的组织用户信息»],
        excluded := [.«法规另有规定»] }] (sources := [8289])

-- 受托 · 组织使用服务期间，排除法规另有规定时，平台应持续保存组织委托资料
def paragraph_8378 : Clause :=
  clause 8378 "2@8378" "a37dc389a3f289cf" [
    express .provider .duty .organization [.«持续保存组织委托资料»]
      { required := [.«组织使用服务期间»],
        excluded := [.«法规另有规定»] },
    express .provider .duty .organization [.«及时采取措施删除相关组织信息»]
      { required := [.«组织委托处理»],
        excluded := [.«法规另有规定»],
        alternatives := [.«组织超管删除小程序», .«地图超管删除单图», .«管理员授权删除组织信息», .«另有约定的存储期限»] }] (sources := [8289])
    (needs := ["另约存储期限"])

-- 证据 · 组织超管删除小程序且删除起三十六个月内且维护双方权益，排除法规另有规定时，平台有权在单独系统继续保存订单作证据
def paragraph_8532 : Clause :=
  clause 8532 "2(2)@8532" "aa2a63c20d2504ef" [
    express .provider .power .organization [.«在单独系统继续保存订单作证据»]
      { required := [.«组织超管删除小程序», .«删除起三十六个月内», .«维护双方权益»],
        excluded := [.«法规另有规定»] },
    express .provider .duty .organization [.«及时删除所存组织订单证据»]
      { required := [.«证据保存期限到期»],
        excluded := [.«法规另有规定»] }] (sources := [8289])

-- 导出 · 安全且合法合规时，平台对应的效果为受托依现状协助管理员导出受托组织信息
def paragraph_8640 : Clause :=
  clause 8640 "@8640" "5a5fbed243df0489" [
    express .provider .effect .organization [.«受托依现状协助管理员导出受托组织信息»] { required := [.«安全且合法合规»] },
    express .organization .duty .provider [.«另商导出方式范围费用»] { required := [.«要求协助导出超现状»] }]

-- 权限 · 组织应确保可管成员处理其产生导入的个人及组织资料并委托高德处理个人信息
def paragraph_8789 : Clause :=
  clause 8789 "1@8789" "1293240ae9b8dffe" [
    express .organization .duty .provider [.«确保可管成员处理其产生导入的个人及组织资料并委托高德处理个人信息»]]

-- 审查 · 组织应自审内容地理信息合规和安全
def paragraph_8867 : Clause :=
  clause 8867 "2@8867" "e5ecaf7127f4aa94" [
    express .organization .duty .provider [.«自审内容地理信息合规和安全»]]

-- 制度 · 组织应制定内容信息及地理安全规范并确保成员依约遵守
def paragraph_8899 : Clause :=
  clause 8899 "3@8899" "9deb4ddaf303e93b" [
    express .organization .duty .provider [.«制定内容信息及地理安全规范并确保成员依约遵守»]]

-- 成员 · 组织承担的责任为为成员使用行为负责
def paragraph_8959 : Clause :=
  clause 8959 "4@8959" "8fc7fdfbfac3d4a9" [
    express .organization .liability .provider [.«为成员使用行为负责»]]

-- 授权 · 组织超管时，管理员对应的效果为按页面设置操作代表组织
def paragraph_9000 : Clause :=
  clause 9000 "1@9000" "54dadb4d8857a046" [
    express .administrator .effect .organization [.«按页面设置操作代表组织»] { required := [.«组织超管»] },
    express .administrator .duty .organization [.«确保授权含成员授权和可再授组织管理员部分权利»]
      { required := [.«组织超管»] },
    express .group .liability .provider [.«组织或超管担责»] { required := [.«组织或成员授权争议»] },
    express .provider .disclaimer .user [.«其他责任»]
      { required := [.«组织或成员授权争议»],
        excluded := [.«法规强制规定»] }]

-- 管理 · 组织超管时，管理员有权授权地图超管建管图并管理处置其他成员
def paragraph_9172 : Clause :=
  clause 9172 "2@9172" "2a6328bae322d557" [
    express .administrator .power .organization [.«授权地图超管建管图并管理处置其他成员»] { required := [.«组织超管»] },
    express .administrator .liability .organization [.«负责图内地图管理员和普通成员行为»] { required := [.«地图超管»] },
    express .administrator .liability .organization [.«负责组织内管理员及普通成员行为»] { required := [.«组织超管»] }]

-- 加入 · 邀请加入小程序或地图时，管理员应邀请前充分告知第七条和其他法定或组织规范并确保保密取得同意
def paragraph_9284 : Clause :=
  clause 9284 "3@9284" "ecd5ac93afb874a9" [
    express .administrator .duty .user [.«邀请前充分告知第七条和其他法定或组织规范并确保保密取得同意»]
      { required := [.«邀请加入小程序或地图»] }]

-- 处置 · 管理员应规范管控使用履职
def paragraph_9409 : Clause :=
  clause 9409 "4@9409" "0ceaffd9975c1515" [
    express .administrator .duty .organization [.«规范管控使用履职»],
    express .administrator .duty .organization [.«及时删除相关内容移除违规成员等»]
      { alternatives := [.«发现内容或行为违反协议», .«收到内容或行为违反协议的举报投诉»] }]

-- 保密 · 管理员应保守使用期间商业秘密
def paragraph_9515 : Clause :=
  clause 9515 "5@9515" "b942efe1beb89077" [
    express .administrator .duty .organization [.«保守使用期间商业秘密»]]

-- 合规 · 使用地图小程序时，用户应守法监管行业公序维护国家安全主权利益正确反映版图
def paragraph_9550 : Clause :=
  clause 9550 "@9550" "64f7d2a3b8e2467d" [
    express .user .duty .provider [.«守法监管行业公序维护国家安全主权利益正确反映版图»] { required := [.«使用地图小程序»] }]

-- 地图 · 使用地图小程序时，用户应依测绘地图管理等法规
def paragraph_9612 : Clause :=
  clause 9612 "1@9612" "a1dc2709ab82fac5" [
    express .user .duty .provider [.«依测绘地图管理等法规»] { required := [.«使用地图小程序»] }]

-- 禁令 · 使用地图小程序时，用户不得标记展示发布复制传播所禁内容
def paragraph_9712 : Clause :=
  clause 9712 "2@9712" "46adfe2b25c54344" [
    express .user .ban .provider [.«标记展示发布复制传播所禁内容»] { required := [.«使用地图小程序»] }]

-- 宪法 · 使用地图小程序时，用户不得标记展示发布复制传播违宪分裂颠覆破坏完整内容
def paragraph_9756 : Clause :=
  clause 9756 "(1).a)" "6487816225124b94" [
    express .user .ban .provider [.«标记展示发布复制传播违宪分裂颠覆破坏完整内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 安全 · 使用地图小程序时，用户不得标记展示发布复制传播支持反动危害安全泄密损害国家社会利益内容
def paragraph_9792 : Clause :=
  clause 9792 "(1).b)" "1ed8c9a50bc62238" [
    express .user .ban .provider [.«标记展示发布复制传播支持反动危害安全泄密损害国家社会利益内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 失实 · 使用地图小程序时，用户不得标记展示发布复制传播恶造国家负面及影响秩序的虚假内容
def paragraph_9843 : Clause :=
  clause 9843 "(1).c)" "3cd2d81329ecdebb" [
    express .user .ban .provider [.«标记展示发布复制传播恶造国家负面及影响秩序的虚假内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 形象 · 使用地图小程序时，用户不得标记展示发布复制传播损害所列公职人员及党形象内容
def paragraph_9895 : Clause :=
  clause 9895 "(1).d)" "b88c276565ac909a" [
    express .user .ban .provider [.«标记展示发布复制传播损害所列公职人员及党形象内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 家庭 · 使用地图小程序时，用户不得标记展示发布复制传播擅发领导人及家属信息
def paragraph_9933 : Clause :=
  clause 9933 "(1).e)" "a57adc9a533ee57c" [
    express .user .ban .provider [.«标记展示发布复制传播擅发领导人及家属信息»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 英烈 · 使用地图小程序时，用户不得标记展示发布复制传播歪曲亵渎否定及侵害英烈权益内容
def paragraph_9959 : Clause :=
  clause 9959 "(1).f)" "be941b1a088abc40" [
    express .user .ban .provider [.«标记展示发布复制传播歪曲亵渎否定及侵害英烈权益内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 宣传 · 使用地图小程序时，用户不得标记展示发布复制传播过度宣传官媒定性负面人物内容
def paragraph_10015 : Clause :=
  clause 10015 "(1).g)" "15d143f69b9e447d" [
    express .user .ban .provider [.«标记展示发布复制传播过度宣传官媒定性负面人物内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 谣言 · 使用地图小程序时，用户不得标记展示发布复制传播未经证实的热点谣言扰乱秩序
def paragraph_10034 : Clause :=
  clause 10034 "(1).h)" "40363b0404b93dd8" [
    express .user .ban .provider [.«标记展示发布复制传播未经证实的热点谣言扰乱秩序»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 歧视 · 使用地图小程序时，用户不得标记展示发布复制传播不当评灾煽动歧视内容
def paragraph_10083 : Clause :=
  clause 10083 "(1).i)" "1cf0bbd76bfcc535" [
    express .user .ban .provider [.«标记展示发布复制传播不当评灾煽动歧视内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 儿童 · 使用地图小程序时，用户不得标记展示发布复制传播诱导未成年人模仿不安全失德不良嗜好内容
def paragraph_10116 : Clause :=
  clause 10116 "(1).j)" "011b83af049caf9e" [
    express .user .ban .provider [.«标记展示发布复制传播诱导未成年人模仿不安全失德不良嗜好内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 冒用 · 使用地图小程序时，用户不得标记展示发布复制传播仿冒名称标识擅用新闻属性恶联地名非法夹带联系方式谐音或夸大误导等
def paragraph_10157 : Clause :=
  clause 10157 "(1).k)" "9c43f28d08ef75a0" [
    express .user .ban .provider [.«标记展示发布复制传播仿冒名称标识擅用新闻属性恶联地名非法夹带联系方式谐音或夸大误导等»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 违禁 · 使用地图小程序时，用户不得标记展示发布复制传播违禁物品展示描述
def paragraph_10449 : Clause :=
  clause 10449 "(2).a)" "4951ccd847b18bfa" [
    express .user .ban .provider [.«标记展示发布复制传播违禁物品展示描述»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 赌博 · 使用地图小程序时，用户不得标记展示发布复制传播赌博煽动工具手法内容
def paragraph_10481 : Clause :=
  clause 10481 "(2).b)" "12726d8fb8de78f5" [
    express .user .ban .provider [.«标记展示发布复制传播赌博煽动工具手法内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 低俗 · 使用地图小程序时，用户不得标记展示发布复制传播淫秽色情软色情低俗等内容
def paragraph_10513 : Clause :=
  clause 10513 "(2).c)" "8fca34845564c83e" [
    express .user .ban .provider [.«标记展示发布复制传播淫秽色情软色情低俗等内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 宗教 · 使用地图小程序时，用户不得标记展示发布复制传播违反宗教政策迷信等内容
def paragraph_10593 : Clause :=
  clause 10593 "(2)(3)" "14fa4dc6947c7267" [
    express .user .ban .provider [.«标记展示发布复制传播违反宗教政策迷信等内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 仇恨 · 使用地图小程序时，用户不得标记展示发布复制传播极端宗教和煽动民族宗教冲突仇恨等
def paragraph_10611 : Clause :=
  clause 10611 "(2)(3).a)" "67c1e2327519f2f5" [
    express .user .ban .provider [.«标记展示发布复制传播极端宗教和煽动民族宗教冲突仇恨等»]
      { required := [.«使用地图小程序»] }] (sources := [10593])

-- 极端 · 使用地图小程序时，用户不得标记展示发布复制传播恐怖极端及参与煽动活动等内容
def paragraph_10672 : Clause :=
  clause 10672 "(2)(3).b)" "6fcc0022a60fc21c" [
    express .user .ban .provider [.«标记展示发布复制传播恐怖极端及参与煽动活动等内容»]
      { required := [.«使用地图小程序»] }] (sources := [10593])

-- 邪教 · 使用地图小程序时，用户不得标记展示发布复制传播邪教物品教唆参与内容
def paragraph_10724 : Clause :=
  clause 10724 "(2)(3).c)" "700faca34a7a6cf6" [
    express .user .ban .provider [.«标记展示发布复制传播邪教物品教唆参与内容»]
      { required := [.«使用地图小程序»] }] (sources := [10593])

-- 迷信 · 使用地图小程序时，用户不得标记展示发布复制传播邪教迷信思想物品行为
def paragraph_10747 : Clause :=
  clause 10747 "(2)(3).d)" "1fa779f6553f0888" [
    express .user .ban .provider [.«标记展示发布复制传播邪教迷信思想物品行为»]
      { required := [.«使用地图小程序»] }] (sources := [10593])

-- 侵权 · 使用地图小程序时，用户不得标记展示发布复制传播侮辱诽谤侵权等内容
def paragraph_10797 : Clause :=
  clause 10797 "(2)(4)" "7f57c19682f47dab" [
    express .user .ban .provider [.«标记展示发布复制传播侮辱诽谤侵权等内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 冒用 · 使用地图小程序时，用户不得标记展示发布复制传播擅用他人个人信息
def paragraph_10827 : Clause :=
  clause 10827 "(2)(4).a)" "b261c4cb7668be1c" [
    express .user .ban .provider [.«标记展示发布复制传播擅用他人个人信息»]
      { required := [.«使用地图小程序»] }] (sources := [10797])

-- 隐私 · 使用地图小程序时，用户不得标记展示发布复制传播侵犯隐私擅传信息
def paragraph_10861 : Clause :=
  clause 10861 "(2)(4).b)" "4b961615792b1b98" [
    express .user .ban .provider [.«标记展示发布复制传播侵犯隐私擅传信息»]
      { required := [.«使用地图小程序»] }] (sources := [10797])

-- 证件 · 使用地图小程序时，用户不得标记展示发布复制传播未经授权的他人证件信息
def paragraph_10894 : Clause :=
  clause 10894 "(2)(4).c)" "9f91ac6cce2c7151" [
    express .user .ban .provider [.«标记展示发布复制传播未经授权的他人证件信息»]
      { required := [.«使用地图小程序»] }] (sources := [10797])

-- 秘密 · 使用地图小程序时，用户不得使用服务侵犯第三方商业秘密
def paragraph_10937 : Clause :=
  clause 10937 "(2)(4).d)" "bd7fc05d45826402" [
    express .user .ban .provider [.«使用服务侵犯第三方商业秘密»]
      { required := [.«使用地图小程序»] }] (sources := [10797])

-- 其他 · 使用地图小程序时，用户不得标记展示发布复制传播所列违法失德不文明内容
def paragraph_10956 : Clause :=
  clause 10956 "(2)(4).e)" "22951ff112a6d901" [
    express .user .ban .provider [.«标记展示发布复制传播所列违法失德不文明内容»]
      { required := [.«使用地图小程序»] }] (sources := [10797])

-- 暴力 · 使用地图小程序时，用户不得标记展示发布复制传播暴力凶杀恐怖教唆犯罪内容
def paragraph_10991 : Clause :=
  clause 10991 "(2)(5)" "d608021a9fbd29a9" [
    express .user .ban .provider [.«标记展示发布复制传播暴力凶杀恐怖教唆犯罪内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 血腥 · 使用地图小程序时，用户不得标记展示发布复制传播血腥惊悚残忍不适内容
def paragraph_11013 : Clause :=
  clause 11013 "(2)(5).a)" "dd0963a8f00f1f68" [
    express .user .ban .provider [.«标记展示发布复制传播血腥惊悚残忍不适内容»]
      { required := [.«使用地图小程序»] }] (sources := [10991])

-- 兜底 · 使用地图小程序时，用户不得标记展示发布复制传播其他违法违规违公序内容
def paragraph_11036 : Clause :=
  clause 11036 "(2)(6)" "9f4a101d17af9786" [
    express .user .ban .provider [.«标记展示发布复制传播其他违法违规违公序内容»]
      { required := [.«使用地图小程序»] }] (sources := [9712])

-- 数据 · 用户应确保数据来源合法有权记录
def paragraph_11071 : Clause :=
  clause 11071 "3@11071" "b339aee54960dbb4" [
    express .user .duty .provider [.«确保数据来源合法有权记录»],
    express .user .duty .provider [.«自判是否满足特殊要求»] { required := [.«法规有特殊要求»] },
    express .user .ban .provider [.«产生该类数据»] { required := [.«法规有特殊要求»], excluded := [.«产品满足要求»] },
    express .user .permission .provider [.«联系另商合作方式费用»] { required := [.«有特殊需求»] }]

-- 管理 · 用户应接受管理监督并及时纠正违约
def paragraph_11228 : Clause :=
  clause 11228 "4@11228" "3d92a772f896e29d" [
    express .user .duty .administrator [.«接受管理监督并及时纠正违约»]]

-- 风险 · 用户应自行判断内容
def paragraph_11265 : Clause :=
  clause 11265 "5@11265" "43bed44036ee9c63" [
    express .user .duty .provider [.«自行判断内容»],
    express .user .liability .provider [.«自担成员不当及虚假内容等风险含依赖风险»],
    express .provider .disclaimer .user [.«前述风险损害责任»] { excluded := [.«法规要求»] }]

-- 处置 · 平台有权监督及按要求安全审核
def paragraph_11414 : Clause :=
  clause 11414 "1@11414" "ef6b9581cc1efdf5" [
    express .provider .power .user [.«监督及按要求安全审核»],
    express .provider .power .user [.«警告限禁功能封禁个人虚拟账号或高德号»]
      { alternatives := [.«发现存在违法违规或违约», .«用户举报存在违法违规或违约»] },
    express .provider .power .administrator [.«暂停管理权限取消创建资格»]
      { alternatives := [.«发现存在违法违规或违约», .«用户举报存在违法违规或违约»] },
    express .provider .power .organization [.«强制解散限制创建禁止使用»]
      { alternatives := [.«发现存在违法违规或违约», .«用户举报存在违法违规或违约»] },
    express .provider .power .user [.«向有权机关举报并提供信息»] { required := [.«有前述违反行为»] }]

-- 付费 · 付费服务且存在所述违法违规或违约且纠正前措施实际导致中止或终止时，平台声明免于承担违约责任
def paragraph_11657 : Clause :=
  clause 11657 "2@11657" "35468de5dc1ba277" [
    express .provider .disclaimer .user [.«违约责任»]
      { required := [.«付费服务», .«存在所述违法违规或违约», .«纠正前措施实际导致中止或终止»] },
    express .provider .effect .user [.«不延长付费期限»]
      { required := [.«付费服务», .«存在所述违法违规或违约», .«纠正前措施实际导致中止»] },
    express .provider .effect .user [.«已付费不退»]
      { required := [.«付费服务», .«存在所述违法违规或违约», .«纠正前措施实际导致终止»] }] (sources := [11414])

-- 赔偿 · 使用服务致第三方损失时，用户承担的责任为自行赔偿
def paragraph_11796 : Clause :=
  clause 11796 "3@11796" "00e6f26d106f49d0" [
    express .user .liability .external [.«自行赔偿»] { required := [.«使用服务致第三方损失»] }]

-- 归属 · 排除高德另行声明时，相关主体对应的效果为享有产品技术软件程序数据等知识产权及相关权利
def paragraph_11828 : Clause :=
  clause 11828 "1@11828" "c3e2441288a93e1f" [
    express .group .effect .provider [.«享有产品技术软件程序数据等知识产权及相关权利»] { excluded := [.«高德另行声明»] }]

-- 禁令 · 对上述高德或关联权利，排除高德书面授权时，用户不得租借销售、复制修改转载汇编发表出版、反汇编反编译或其他方式发现源代码等
def paragraph_11973 : Clause :=
  clause 11973 "2@11973" "5092500bd18cbc02" [
    express .user .ban .provider [.«租借销售», .«复制修改转载汇编发表出版», .«反汇编反编译或其他方式发现源代码等»]
      { required := [.«对上述高德或关联权利»],
        excluded := [.«高德书面授权»] } (ways := [.direct, .allow])] (sources := [11828])

-- 标识 · 相关主体对应的效果为享有名称图形标识
def paragraph_12081 : Clause :=
  clause 12081 "3@12081" "de58c5f758fc4336" [
    express .group .effect .provider [.«享有名称图形标识»],
    express .anyone .ban .provider [.«展示使用复制传播上传下载等», .«声称有权展示使用处理»]
      { required := [.«涉及高德标识»],
        excluded := [.«高德书面授权»] }]

-- 客户 · 仅表明客户或伙伴身份时，平台可宣传使用用户名称商标标识
def paragraph_12237 : Clause :=
  clause 12237 "4@12237" "32ef5626bbb08160" [
    express .provider .permission .user [.«宣传使用用户名称商标标识»] { required := [.«仅表明客户或伙伴身份»] }]

-- 收费 · 平台对应的效果为免费不弃后续收费权
def paragraph_12297 : Clause :=
  clause 12297 "1@12297" "216102016c17d20c" [
    express .provider .effect .user [.«免费不弃后续收费权»],
    express .provider .power .user [.«提前五日应用内公告通知收费标准及方式»],
    express .user .duty .provider [.«依公布标准付费»] { required := [.«公布收费后继续使用»] }]

-- 调整 · 平台有权按实际提前五日单方调整收费标准权益及方式并通知
def paragraph_12401 : Clause :=
  clause 12401 "2@12401" "2178b807502f2edb" [
    express .provider .power .user [.«按实际提前五日单方调整收费标准权益及方式并通知»],
    express .provider .noDuty .user [.«获事先同意»] { required := [.«调整收费或权益»] }]

-- 权益 · 平台对应的效果为不同版本用户权益不同
def paragraph_12468 : Clause :=
  clause 12468 "3@12468" "018fb8ff60d050b0" [
    express .provider .effect .user [.«不同版本用户权益不同»],
    express .provider .priority .user [.«具体按产品展示»]
      (takesPriority := ["一般权益说明"])]
    (needs := ["一般权益说明"])

-- 通信 · 用户应自付网络流量通讯信息等费
def paragraph_12530 : Clause :=
  clause 12530 "4@12530" "861ea4bd416bf499" [
    express .user .duty .external [.«自付网络流量通讯信息等费»]]

-- 维护 · 平台可能定期不定期维护软硬件
def paragraph_12576 : Clause :=
  clause 12576 "5@12576" "ce84af755367c71a" [
    express .provider .possibility .user [.«定期不定期维护软硬件»],
    express .provider .effect .user [.«不延长付费期限»] { required := [.«维护致付费服务合理时间内中止»] },
    express .provider .disclaimer .user [.«中止责任»] { required := [.«维护致付费服务合理时间内中止»] }]

-- 终止 · 排除另有书面约定，协议终止或服务终止时，平台对应的效果为服务费不退
def paragraph_12666 : Clause :=
  clause 12666 "6@12666" "0fbcbd6da759e933" [
    express .provider .effect .user [.«服务费不退»]
      { excluded := [.«另有书面约定»],
        alternatives := [.«协议终止», .«服务终止»] }]

-- 补充 · 用户应同意并遵守附加协议及平台协议
def paragraph_12759 : Clause :=
  clause 12759 "1@12759" "ad1f3fc053c43034" [
    express .user .duty .provider [.«同意并遵守附加协议及平台协议»],
    express .parties .effect .provider [.«平台协议补充»]
      { required := [.«本协议未约定»] }]
    (needs := ["高德服务条款@AGD", "高德地图基本功能隐私政策@AGP"])

-- 修改 · 平台可能不时修改协议
def paragraph_12861 : Clause :=
  clause 12861 "2@12861" "7e2365618d2a144d" [
    express .provider .possibility .user [.«不时修改协议»],
    express .user .permission .provider [.«页面随时查看»],
    express .user .power .provider [.«停止使用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«修订后继续使用»] }]

-- 下线 · 因高德自身原因服务下线时，平台应提前通知限期备份
def paragraph_12995 : Clause :=
  clause 12995 "3@12995" "f91fa0710d02f5b0" [
    express .provider .duty .user [.«提前通知限期备份»] { required := [.«因高德自身原因服务下线»] },
    express .provider .power .user [.«保留或删除含未完成数据»] { required := [.«因高德自身原因服务下线», .«未按期备份»] },
    express .user .liability .provider [.«自负未及时备份风险后果»] { required := [.«因高德自身原因服务下线», .«未按期备份»] }]

-- 功能 · 平台可能因信号网络等无法实现或未达预期
def paragraph_13142 : Clause :=
  clause 13142 "1@13142" "76860480e113b56c" [
    express .provider .possibility .user [.«因信号网络等无法实现或未达预期»],
    express .user .advice .provider [.«勿作唯一依据»],
    express .user .duty .provider [.«以实际为准»]]

-- 效力 · 条款部分无效或不可执行时，双方对应的效果为其余仍有效约束双方
def paragraph_13223 : Clause :=
  clause 13223 "2@13223" "0d3a61585f2fd039" [
    express .parties .effect .provider [.«其余仍有效约束双方»] { required := [.«条款部分无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-amap-minimap-cn-01b0d0f6a9903118"
  operator := "高德软件有限公司"
  clauses := [
    paragraph_15, paragraph_119, paragraph_305, paragraph_475,
    paragraph_734, paragraph_849, paragraph_934, paragraph_1081,
    paragraph_1237, paragraph_1422, paragraph_1516, paragraph_1628,
    paragraph_1759, paragraph_1815, paragraph_1942, paragraph_1985,
    paragraph_2104, paragraph_2328, paragraph_2492, paragraph_2544,
    paragraph_2648, paragraph_2681, paragraph_2758, paragraph_2783,
    paragraph_2832, paragraph_2883, paragraph_2982, paragraph_3025,
    paragraph_3173, paragraph_3256, paragraph_3379, paragraph_3481,
    paragraph_3553, paragraph_3576, paragraph_3619, paragraph_3701,
    paragraph_3870, paragraph_3932, paragraph_4013, paragraph_4087,
    paragraph_4218, paragraph_4241, paragraph_4390, paragraph_4617,
    paragraph_4702, paragraph_4858, paragraph_4960, paragraph_5037,
    paragraph_5284, paragraph_5392, paragraph_5472, paragraph_5551,
    paragraph_5648, paragraph_5773, paragraph_5959, paragraph_6034,
    paragraph_6181, paragraph_6390, paragraph_6670, paragraph_6742,
    paragraph_6839, paragraph_6857, paragraph_6955, paragraph_7015,
    paragraph_7169, paragraph_7512, paragraph_7534, paragraph_7742,
    paragraph_7787, paragraph_7847, paragraph_7893, paragraph_7946,
    paragraph_8009, paragraph_8113, paragraph_8201, paragraph_8289,
    paragraph_8324, paragraph_8378, paragraph_8532, paragraph_8640,
    paragraph_8789, paragraph_8867, paragraph_8899, paragraph_8959,
    paragraph_9000, paragraph_9172, paragraph_9284, paragraph_9409,
    paragraph_9515, paragraph_9550, paragraph_9612, paragraph_9712,
    paragraph_9756, paragraph_9792, paragraph_9843, paragraph_9895,
    paragraph_9933, paragraph_9959, paragraph_10015, paragraph_10034,
    paragraph_10083, paragraph_10116, paragraph_10157, paragraph_10449,
    paragraph_10481, paragraph_10513, paragraph_10593, paragraph_10611,
    paragraph_10672, paragraph_10724, paragraph_10747, paragraph_10797,
    paragraph_10827, paragraph_10861, paragraph_10894, paragraph_10937,
    paragraph_10956, paragraph_10991, paragraph_11013, paragraph_11036,
    paragraph_11071, paragraph_11228, paragraph_11265, paragraph_11414,
    paragraph_11657, paragraph_11796, paragraph_11828, paragraph_11973,
    paragraph_12081, paragraph_12237, paragraph_12297, paragraph_12401,
    paragraph_12468, paragraph_12530, paragraph_12576, paragraph_12666,
    paragraph_12759, paragraph_12861, paragraph_12995, paragraph_13142,
    paragraph_13223]

end Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6
