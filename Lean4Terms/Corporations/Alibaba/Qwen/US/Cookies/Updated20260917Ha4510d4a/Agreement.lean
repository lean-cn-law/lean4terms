import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.US.Cookies.Updated20260917Ha4510d4a

open Lean4Terms.Agreements

-- 范围 · 涵盖网站应用的Cookie像素与信标跟踪
def paragraph_62 : Clause :=
  clause 62 "@62" "9e6a33107649b68f" [] (reason := "涵盖网站应用的Cookie像素与信标跟踪")

-- 定义 · 访问时保存在设备的小文本
def paragraph_310 : Clause :=
  clause 310 "@310" "df785ac372d95664" [] (reason := "访问时保存在设备的小文本")

-- 周期 · 持久型时，平台可能跨会话留存
def paragraph_421 : Clause :=
  clause 421 "@421" "75f603df1d7121f2" [
    express .provider .possibility .user [.«跨会话留存»] { required := [.«持久型»] },
    express .provider .effect .user [.«一般关闭浏览器即删»] { required := [.«会话型»] }]

-- 来源 · 平台对应的效果为所设第一方仅站主能访问
def paragraph_653 : Clause :=
  clause 653 "@653" "e38f974be52d827c" [
    express .provider .effect .user [.«所设第一方仅站主能访问»],
    express .external .possibility .provider [.«跨本站和合作站识别设备»] { required := [.«第三方Cookie»] }]

-- 作用 · 分必要运行和功能体验
def paragraph_1109 : Clause :=
  clause 1109 "@1109" "bce4385430e6383e" [] (reason := "分必要运行和功能体验")

-- 信标 · 平台可能用信标计数分析受欢迎程度改善性能可靠性
def paragraph_1403 : Clause :=
  clause 1403 "@1403" "b88012654235bc43" [
    express .provider .possibility .user [.«用信标计数分析受欢迎程度改善性能可靠性»]]

-- 必要 · 登录安全与加速加载等基本功能
def paragraph_1928 : Clause :=
  clause 1928 "@1928" "531b39d90777c7a6" [] (reason := "登录安全与加速加载等基本功能")

-- 表头 · 名称来源目的类型期限和域
def paragraph_2080 : Clause :=
  clause 2080 "@2080" "e0292908352bb8be" [] (reason := "名称来源目的类型期限和域")

-- 安全 · 使用isg时，平台对应的效果为主域安全一百八十天
def paragraph_2134 : Clause :=
  clause 2134 "@2134" "2e580fb71f8c0af4" [
    express .provider .effect .user [.«主域安全一百八十天»] { required := [.«使用isg»] }] (sources := [1928])

-- 安全 · 使用tfstk时，平台对应的效果为主域安全一百八十天
def paragraph_2165 : Clause :=
  clause 2165 "@2165" "06edb00f431053ac" [
    express .provider .effect .user [.«主域安全一百八十天»] { required := [.«使用tfstk»] }] (sources := [1928])

-- 安全 · 使用xlly_s时，平台对应的效果为主域安全三天
def paragraph_2198 : Clause :=
  clause 2198 "@2198" "f0600a469d1e24f0" [
    express .provider .effect .user [.«主域安全三天»] { required := [.«使用xlly_s»] }] (sources := [1928])

-- 安全 · 使用cbc时，平台对应的效果为主域安全三百六十五天
def paragraph_2230 : Clause :=
  clause 2230 "@2230" "885f9c27275c2244" [
    express .provider .effect .user [.«主域安全三百六十五天»] { required := [.«使用cbc»] }] (sources := [1928])

-- 功能 · 使用_bl_uid时，平台对应的效果为对话域功能一百八十天
def paragraph_2261 : Clause :=
  clause 2261 "@2261" "6b21578d63a73be9" [
    express .provider .effect .user [.«对话域功能一百八十天»]
      { required := [.«使用_bl_uid»] }] (sources := [1928])

-- 功能 · 使用x_ap时，平台对应的效果为对话域功能会话期
def paragraph_2313 : Clause :=
  clause 2313 "@2313" "53935e9943564bcb" [
    express .provider .effect .user [.«对话域功能会话期»] { required := [.«使用x_ap»] }] (sources := [1928])

-- 地区 · 使用qwen_locale时，平台对应的效果为对话域功能三百六十五天
def paragraph_2361 : Clause :=
  clause 2361 "@2361" "2fbf626e1a229298" [
    express .provider .effect .user [.«对话域功能三百六十五天»]
      { required := [.«使用qwen_locale»] }] (sources := [1928])

-- 主题 · 使用qwen_theme时，平台对应的效果为对话域功能三百六十五天
def paragraph_2417 : Clause :=
  clause 2417 "@2417" "6716620dcad2f93f" [
    express .provider .effect .user [.«对话域功能三百六十五天»]
      { required := [.«使用qwen_theme»] }] (sources := [1928])

-- 功能 · 使用token时，平台对应的效果为主域功能三十天
def paragraph_2472 : Clause :=
  clause 2472 "@2472" "9117310affa518ea" [
    express .provider .effect .user [.«主域功能三十天»] { required := [.«使用token»] }] (sources := [1928])

-- 安全 · 使用acw_tc时，平台对应的效果为模型及对话域安全三十分钟
def paragraph_2516 : Clause :=
  clause 2516 "@2516" "c05fc29ed27fd2cd" [
    express .provider .effect .user [.«模型及对话域安全三十分钟»]
      { required := [.«使用acw_tc»] }] (sources := [1928])

-- 安全 · 使用ssxmod_itna2时，平台对应的效果为主域安全三十分钟
def paragraph_2567 : Clause :=
  clause 2567 "@2567" "4ffa4aaeb37cdba3" [
    express .provider .effect .user [.«主域安全三十分钟»]
      { required := [.«使用ssxmod_itna2»] }] (sources := [1928])

-- 安全 · 使用ssxmod_itna时，平台对应的效果为主域安全三十分钟
def paragraph_2609 : Clause :=
  clause 2609 "@2609" "0d74d95fdc08b767" [
    express .provider .effect .user [.«主域安全三十分钟»]
      { required := [.«使用ssxmod_itna»] }] (sources := [1928])

-- 功能 · 使用aui时，平台对应的效果为主域功能七百六十五天
def paragraph_2650 : Clause :=
  clause 2650 "@2650" "781f08cfaced3240" [
    express .provider .effect .user [.«主域功能七百六十五天»] { required := [.«使用aui»] }] (sources := [1928])

-- 功能 · 使用cnaui时，平台对应的效果为主域功能七百六十五天
def paragraph_2694 : Clause :=
  clause 2694 "@2694" "2638b85e98aea59e" [
    express .provider .effect .user [.«主域功能七百六十五天»]
      { required := [.«使用cnaui»] }] (sources := [1928])

-- 功能 · 使用cna时，平台对应的效果为主域功能七百六十五天
def paragraph_2740 : Clause :=
  clause 2740 "@2740" "02a31d6fe7bccfb1" [
    express .provider .effect .user [.«主域功能七百六十五天»] { required := [.«使用cna»] }] (sources := [1928])

-- 功能 · 使用atpsida时，平台对应的效果为主域功能会话期
def paragraph_2784 : Clause :=
  clause 2784 "@2784" "e4999127b9dcd4ea" [
    express .provider .effect .user [.«主域功能会话期»] { required := [.«使用atpsida»] }] (sources := [1928])

-- 功能 · 使用sca时，平台对应的效果为主域功能会话期
def paragraph_2832 : Clause :=
  clause 2832 "@2832" "3a4d8ab507f0489c" [
    express .provider .effect .user [.«主域功能会话期»] { required := [.«使用sca»] }] (sources := [1928])

-- 年龄 · 使用qwen_age_verification时，平台对应的效果为主域功能三百六十五天
def paragraph_2876 : Clause :=
  clause 2876 "@2876" "e7a3ae94854cc407" [
    express .provider .effect .user [.«主域功能三百六十五天»]
      { required := [.«使用qwen_age_verification»] }] (sources := [1928])

-- 侧栏 · 使用qwen_sidebar_visible时，平台对应的效果为主域功能三百六十五天
def paragraph_2939 : Clause :=
  clause 2939 "@2939" "170c9e66875633e4" [
    express .provider .effect .user [.«主域功能三百六十五天»]
      { required := [.«使用qwen_sidebar_visible»] }] (sources := [1928])

-- 分析 · 使用分析Cookie时，平台对应的效果为收访客数页面来源等聚合统计改善性能
def paragraph_3025 : Clause :=
  clause 3025 "@3025" "72b89f0f827a4519" [
    express .provider .effect .user [.«收访客数页面来源等聚合统计改善性能»] { required := [.«使用分析Cookie»] }]

-- 表头 · 名称来源目的期限和域
def paragraph_3307 : Clause :=
  clause 3307 "@3307" "e0292908352bb8be" [] (reason := "名称来源目的期限和域")

-- 谷歌 · 使用_ga_64K8VGJ460时，第三方对应的效果为主域分析七百六十五天
def paragraph_3361 : Clause :=
  clause 3361 "@3361" "286cfe59bc6bc55d" [
    express .external .effect .user [.«主域分析七百六十五天»]
      { required := [.«使用_ga_64K8VGJ460»] }] (sources := [3025])

-- 谷歌 · 使用_ga时，第三方对应的效果为主域分析七百六十五天
def paragraph_3406 : Clause :=
  clause 3406 "@3406" "7ee25cf912e2d5db" [
    express .external .effect .user [.«主域分析七百六十五天»] { required := [.«使用_ga»] }] (sources := [3025])

-- 营销 · 使用营销Cookie时，平台对应的效果为跟踪浏览并与广告主共享用于定向及衡量
def paragraph_3476 : Clause :=
  clause 3476 "@3476" "2afa9402930312df" [
    express .provider .effect .user [.«跟踪浏览并与广告主共享用于定向及衡量»] { required := [.«使用营销Cookie»] }]

-- 表头 · 名称来源目的期限和域
def paragraph_3746 : Clause :=
  clause 3746 "@3746" "e0292908352bb8be" [] (reason := "名称来源目的期限和域")

-- 谷歌 · 使用_gcl_au时，第三方对应的效果为主域营销衡量九十天
def paragraph_3800 : Clause :=
  clause 3800 "@3800" "56817f1962171d3f" [
    express .external .effect .user [.«主域营销衡量九十天»]
      { required := [.«使用_gcl_au»] }] (sources := [3476])

-- 谷歌 · 使用SAPISID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_3849 : Clause :=
  clause 3849 "@3849" "8bb7addee0927f9c" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用SAPISID»] }] (sources := [3476])

-- 谷歌 · 使用SSID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_3902 : Clause :=
  clause 3902 "@3902" "6d333a8973195c6b" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用SSID»] }] (sources := [3476])

-- 谷歌 · 使用HSID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_3952 : Clause :=
  clause 3952 "@3952" "3aeeff1ef11d2021" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用HSID»] }] (sources := [3476])

-- 谷歌 · 使用__Secure_1PSID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_4002 : Clause :=
  clause 4002 "@4002" "d3e15ef0eea35bf5" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用__Secure_1PSID»] }] (sources := [3476])

-- 谷歌 · 使用__Secure_3PSID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_4062 : Clause :=
  clause 4062 "@4062" "5a270cbc77f7d7ca" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用__Secure_3PSID»] }] (sources := [3476])

-- 谷歌 · 使用SID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_4122 : Clause :=
  clause 4122 "@4122" "8677c7dabe696c80" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用SID»] }] (sources := [3476])

-- 谷歌 · 使用__Secure_1PSIDCC时，第三方对应的效果为谷歌域营销衡量三百六十五天
def paragraph_4171 : Clause :=
  clause 4171 "@4171" "a233c1087b8d5b16" [
    express .external .effect .user [.«谷歌域营销衡量三百六十五天»]
      { required := [.«使用__Secure_1PSIDCC»] }] (sources := [3476])

-- 谷歌 · 使用APISID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_4233 : Clause :=
  clause 4233 "@4233" "294ba951d047dc4f" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用APISID»] }] (sources := [3476])

-- 谷歌 · 使用__Secure_3PAPISID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_4285 : Clause :=
  clause 4285 "@4285" "175382ed83191ad6" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用__Secure_3PAPISID»] }] (sources := [3476])

-- 谷歌 · 使用__Secure_1PAPISID时，第三方对应的效果为谷歌域营销衡量七百六十五天
def paragraph_4348 : Clause :=
  clause 4348 "@4348" "f608723c8289ece4" [
    express .external .effect .user [.«谷歌域营销衡量七百六十五天»]
      { required := [.«使用__Secure_1PAPISID»] }] (sources := [3476])

-- 谷歌 · 使用id时，第三方对应的效果为广告域营销衡量七百六十五天
def paragraph_4411 : Clause :=
  clause 4411 "@4411" "04969d2bb54163a3" [
    express .external .effect .user [.«广告域营销衡量七百六十五天»]
      { required := [.«使用id»] }] (sources := [3476])

-- 谷歌 · 使用IDE时，第三方对应的效果为广告域营销衡量七百六十五天
def paragraph_4464 : Clause :=
  clause 4464 "@4464" "10e9589e09c9dc37" [
    express .external .effect .user [.«广告域营销衡量七百六十五天»]
      { required := [.«使用IDE»] }] (sources := [3476])

-- 选择 · 用户可浏览器管理或设偏好
def paragraph_4545 : Clause :=
  clause 4545 "@4545" "c1824d7f6bb2142b" [
    express .user .permission .provider [.«浏览器管理或设偏好»],
    express .provider .duty .user [.«严格遵循使用决定»]]

-- 影响 · 拒绝Cookie或禁用Cookie或删除Cookie时，用户可能部分功能可能异常
def paragraph_4820 : Clause :=
  clause 4820 "@4820" "387c65ada2a18016" [
    express .user .possibility .provider [.«部分功能可能异常»]
      { alternatives := [.«拒绝Cookie», .«禁用Cookie», .«删除Cookie»] },
    express .user .advice .provider [.«参考浏览器文档»],
    express .provider .disclaimer .user [.«所链信息准确可靠完整责任»]]

-- 链接 · 微软IE设置
def paragraph_5378 : Clause :=
  clause 5378 "@5378" "767514501b514097" [] (sources := [4820]) (reason := "微软IE设置")

-- 链接 · 微软Edge设置
def paragraph_5406 : Clause :=
  clause 5406 "@5406" "891d647195071e82" [] (sources := [4820]) (reason := "微软Edge设置")

-- 链接 · 火狐设置
def paragraph_5421 : Clause :=
  clause 5421 "@5421" "0e017280c72fc540" [] (sources := [4820]) (reason := "火狐设置")

-- 链接 · 谷歌浏览器设置
def paragraph_5437 : Clause :=
  clause 5437 "@5437" "7e8616b5df2be3e0" [] (sources := [4820]) (reason := "谷歌浏览器设置")

-- 链接 · 苹果电脑浏览器设置
def paragraph_5451 : Clause :=
  clause 5451 "@5451" "6093ca7db4f5d043" [] (sources := [4820]) (reason := "苹果电脑浏览器设置")

-- 链接 · 苹果移动端设置
def paragraph_5468 : Clause :=
  clause 5468 "@5468" "03a4ea44abdb4b3f" [] (sources := [4820]) (reason := "苹果移动端设置")

-- 必要 · 用户被建议其他浏览器查开发者站点
def paragraph_5483 : Clause :=
  clause 5483 "@5483" "b0a5d1c41d77c467" [
    express .user .advice .provider [.«其他浏览器查开发者站点»],
    express .user .possibility .provider [.«可用性或功能受影响»] { required := [.«更改Cookie设置»] },
    express .user .effect .provider [.«无法禁用»] { required := [.«列为必要»] }]

-- 退订 · 用户可经工具页跨站退出谷歌分析跟踪
def paragraph_5786 : Clause :=
  clause 5786 "@5786" "426ca0d81a0dcfdd" [
    express .user .permission .provider [.«经工具页跨站退出谷歌分析跟踪»]]

-- 生效 · 用户应逐设备逐浏览器设置偏好
def paragraph_5902 : Clause :=
  clause 5902 "@5902" "b4020acd8f9b975c" [
    express .user .duty .provider [.«逐设备逐浏览器设置偏好»]]

-- 参考 · 指向Cookie说明网站
def paragraph_6044 : Clause :=
  clause 6044 "@6044" "9b07d80748fd92d3" [] (reason := "指向Cookie说明网站")

-- 联系 · 用户可查政策及邮件联系
def paragraph_6193 : Clause :=
  clause 6193 "@6193" "51a574ba50796141" [
    express .user .permission .provider [.«查政策及邮件联系»]] (needs := ["隐私政策@AQQ"])

def agreement : Agreement where
  version := "alibaba-qwen-cookies-us-a4510d4ab1f57e03"
  operator := "Nth Power Global Tech Singapore Pte. Ltd.（Qwen英文隐私政策指向）"
  clauses := [
    paragraph_62, paragraph_310, paragraph_421, paragraph_653,
    paragraph_1109, paragraph_1403, paragraph_1928, paragraph_2080,
    paragraph_2134, paragraph_2165, paragraph_2198, paragraph_2230,
    paragraph_2261, paragraph_2313, paragraph_2361, paragraph_2417,
    paragraph_2472, paragraph_2516, paragraph_2567, paragraph_2609,
    paragraph_2650, paragraph_2694, paragraph_2740, paragraph_2784,
    paragraph_2832, paragraph_2876, paragraph_2939, paragraph_3025,
    paragraph_3307, paragraph_3361, paragraph_3406, paragraph_3476,
    paragraph_3746, paragraph_3800, paragraph_3849, paragraph_3902,
    paragraph_3952, paragraph_4002, paragraph_4062, paragraph_4122,
    paragraph_4171, paragraph_4233, paragraph_4285, paragraph_4348,
    paragraph_4411, paragraph_4464, paragraph_4545, paragraph_4820,
    paragraph_5378, paragraph_5406, paragraph_5421, paragraph_5437,
    paragraph_5451, paragraph_5468, paragraph_5483, paragraph_5786,
    paragraph_5902, paragraph_6044, paragraph_6193]

end Lean4Terms.Corporations.Alibaba.Qwen.US.Cookies.Updated20260917Ha4510d4a
