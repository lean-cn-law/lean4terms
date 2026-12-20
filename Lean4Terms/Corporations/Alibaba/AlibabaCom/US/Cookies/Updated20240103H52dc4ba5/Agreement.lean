import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Cookies.Updated20240103H52dc4ba5

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为适用国际站Cookies及类似技术
def paragraph_7202 : Clause :=
  clause 7202 "@7202" "1a3386429f91df0d" [
    express .parties .effect .provider [.«适用国际站Cookies及类似技术»],
    express .user .advice .provider [.«未定义大写术语查隐私政策»]] (needs := ["国际站隐私政策@ADXC"])

-- 定义 · 双方对应的效果为Cookie为发给浏览器存设备少量数据按类别可记录活动维持运行展示广告或互动
def paragraph_7612 : Clause :=
  clause 7612 "@7612" "7ff989d477f96a48" [
    express .parties .effect .provider [.«Cookie为发给浏览器存设备少量数据按类别可记录活动维持运行展示广告或互动»]]

-- 设置 · 双方对应的效果为按设置方分第一和第三方
def paragraph_8102 : Clause :=
  clause 8102 "@8102" "0df86d0c006829b6" [
    express .parties .effect .provider [.«按设置方分第一和第三方»],
    express .external .possibility .provider [.«可经第三方Cookie提供广告内容分析并在部分他站识别设备»]]

-- 时长 · 平台对应的效果为使用会话与持久两类
def paragraph_8624 : Clause :=
  clause 8624 "@8624" "d119391ec132608f" [
    express .provider .effect .user [.«使用会话与持久两类»],
    express .parties .effect .provider [.«会话随关浏览器或设备清除且用加密数据验证身份»],
    express .parties .effect .provider [.«持久在关闭后保留再访启动不存账号密码»]]

-- 必要 · 平台对应的效果为第一第三方服务含技术安全需求与页面分析
def paragraph_9112 : Clause :=
  clause 9112 "@9112" "7bb8726fe0a3668d" [
    express .provider .effect .user [.«第一第三方服务含技术安全需求与页面分析»],
    express .provider .effect .user [.«用个性功能记购物车和识别登录»]]

-- 社交 · 平台对应的效果为使用社媒Cookie
def paragraph_9758 : Clause :=
  clause 9758 "@9758" "38bdcbff09d4aa03" [
    express .provider .effect .user [.«使用社媒Cookie»],
    express .user .permission .provider [.«借社媒注册分享或嵌视频»],
    express .parties .possibility .provider [.«可能涉及第三方Cookie且受社媒政策管辖»]
      { alternatives := [.«社媒注册或分享», .«嵌入第三方视频»] }]
    (needs := ["各社交网站政策"])

-- 广告 · 平台对应的效果为以两类Cookie分析访问按兴趣投放协助伙伴跟踪及记录活动进度
def paragraph_10244 : Clause :=
  clause 10244 "@10244" "30fd411f002cf7fd" [
    express .provider .effect .user [.«以两类Cookie分析访问按兴趣投放协助伙伴跟踪及记录活动进度»]]

-- 表格 · 双方可能实际所用Cookie可能有变化
def paragraph_10653 : Clause :=
  clause 10653 "@10653" "1f84de2675f05cef" [
    express .parties .possibility .provider [.«实际所用Cookie可能有变化»]]

-- 表头 · 按类别和作用分类
def paragraph_10872 : Clause :=
  clause 10872 "@10872" "8da8cf8da20936e9" [] (sources := [10653]) (reason := "按类别和作用分类")

-- 表头 · 列明服务方
def paragraph_10889 : Clause :=
  clause 10889 "@10889" "24a2f6f65d9a7482" [] (sources := [10653]) (reason := "列明服务方")

-- 表头 · 各类别拒绝方式
def paragraph_10914 : Clause :=
  clause 10914 "@10914" "833660b05b5c37f2" [] (sources := [10653]) (reason := "各类别拒绝方式")

-- 必要 · 双方对应的效果为网站访问使用性能安全功能所必需
def paragraph_10928 : Clause :=
  clause 10928 "@10928" "9ddf17859d8c63b5" [
    express .parties .effect .provider [.«网站访问使用性能安全功能所必需»]] (sources := [10872])

-- 主体 · 双方对应的效果为必要由国际站提供
def paragraph_11144 : Clause :=
  clause 11144 "@11144" "d52574028d7728b9" [
    express .parties .effect .provider [.«必要由国际站提供»]] (sources := [10889, 10928])

-- 链接 · 国际站官网链接
def paragraph_11156 : Clause :=
  clause 11156 "@11156" "5eb97b491b7247f1" [] (sources := [11144]) (reason := "国际站官网链接")

-- 拒绝 · 双方对应的效果为必要Cookie不能禁用
def paragraph_11183 : Clause :=
  clause 11183 "@11183" "bb6d36aabf8ca675" [
    express .parties .effect .provider [.«必要Cookie不能禁用»]] (sources := [10914, 10928])

-- 统计 · 平台对应的效果为以聚合形式收交互数据改善优化平台和安全
def paragraph_11217 : Clause :=
  clause 11217 "@11217" "573b49f1d5e0ce22" [
    express .provider .effect .user [.«以聚合形式收交互数据改善优化平台和安全»]] (sources := [10872])

-- 主体 · 双方对应的效果为统计由国际站提供
def paragraph_11496 : Clause :=
  clause 11496 "@11496" "d52574028d7728b9" [
    express .parties .effect .provider [.«统计由国际站提供»]] (sources := [10889, 11217])

-- 链接 · 国际站官网链接
def paragraph_11508 : Clause :=
  clause 11508 "@11508" "5eb97b491b7247f1" [] (sources := [11496]) (reason := "国际站官网链接")

-- 主体 · 双方对应的效果为统计含谷歌分析
def paragraph_11535 : Clause :=
  clause 11535 "@11535" "1f33939009600d5d" [
    express .parties .effect .provider [.«统计含谷歌分析»]] (sources := [10889, 11217])

-- 链接 · 列谷歌隐私说明
def paragraph_11595 : Clause :=
  clause 11595 "@11595" "febee35499198f57" [] (sources := [11535]) (needs := ["谷歌隐私政策"]) (reason := "列谷歌隐私说明")

-- 链接 · 列谷歌分析文档
def paragraph_11633 : Clause :=
  clause 11633 "@11633" "b8c0b61bc716b20f" [] (sources := [11535]) (needs := ["谷歌分析Cookie文档"]) (reason := "列谷歌分析文档")

-- 拒绝 · 用户被建议依控制节拒绝统计Cookie
def paragraph_11721 : Clause :=
  clause 11721 "@11721" "0a58c899bcb9d3a4" [
    express .user .advice .provider [.«依控制节拒绝统计Cookie»]] (sources := [10914, 11217])

-- 个性 · 平台对应的效果为记录设备注册登录偏好和地区
def paragraph_11830 : Clause :=
  clause 11830 "@11830" "ab44d52664b76161" [
    express .provider .effect .user [.«记录设备注册登录偏好和地区»]] (sources := [10872])

-- 广告 · 平台对应的效果为据浏览投放和衡量广告推荐内容
def paragraph_12072 : Clause :=
  clause 12072 "@12072" "a9ff8f1b07dee965" [
    express .provider .effect .user [.«据浏览投放和衡量广告推荐内容»]] (sources := [11830])

-- 社交 · 平台可能包括社媒登录和站外分享及广告
def paragraph_12254 : Clause :=
  clause 12254 "@12254" "2d914c856ad33387" [
    express .provider .possibility .user [.«包括社媒登录和站外分享及广告»]] (sources := [11830])

-- 主体 · 双方对应的效果为个性服务含国际站
def paragraph_12591 : Clause :=
  clause 12591 "@12591" "eeacb1414fd42151" [
    express .parties .effect .provider [.«个性服务含国际站»]] (sources := [10889, 11830])

-- 主体 · 双方对应的效果为个性服务含Google
def paragraph_12628 : Clause :=
  clause 12628 "@12628" "0e23a16a4213ca45" [
    express .parties .effect .provider [.«个性服务含Google»]] (sources := [10889, 11830])

-- 主体 · 双方对应的效果为个性服务含Facebook
def paragraph_12658 : Clause :=
  clause 12658 "@12658" "10a4f62e10cd8782" [
    express .parties .effect .provider [.«个性服务含Facebook»]] (sources := [10889, 11830])

-- 主体 · 双方对应的效果为个性服务含Twitter
def paragraph_12692 : Clause :=
  clause 12692 "@12692" "177d590381f6a6a4" [
    express .parties .effect .provider [.«个性服务含Twitter»]] (sources := [10889, 11830])

-- 主体 · 双方对应的效果为个性服务含LinkedIn
def paragraph_12724 : Clause :=
  clause 12724 "@12724" "bc3426d9b117d36a" [
    express .parties .effect .provider [.«个性服务含LinkedIn»]] (sources := [10889, 11830])

-- 链接 · 所列领英网站
def paragraph_12733 : Clause :=
  clause 12733 "@12733" "4a9deadd499d7209" [] (sources := [12724]) (reason := "所列领英网站")

-- 拒绝 · 用户被建议依控制节拒绝个性Cookie
def paragraph_12760 : Clause :=
  clause 12760 "@12760" "0a58c899bcb9d3a4" [
    express .user .advice .provider [.«依控制节拒绝个性Cookie»]] (sources := [10914, 11830])

-- 营销 · 平台对应的效果为提高营销针对性并评估打开率转化情况
def paragraph_12869 : Clause :=
  clause 12869 "@12869" "0fb60f5c2eac645e" [
    express .provider .effect .user [.«提高营销针对性并评估打开率转化情况»]] (sources := [10872])

-- 主体 · 双方对应的效果为营销含Facebook
def paragraph_13110 : Clause :=
  clause 13110 "@13110" "6007b0b05331778e" [
    express .parties .effect .provider [.«营销含Facebook»]] (sources := [10889, 12869])

-- 主体 · 双方对应的效果为营销含Google
def paragraph_13143 : Clause :=
  clause 13143 "@13143" "0e23a16a4213ca45" [
    express .parties .effect .provider [.«营销含Google»]] (sources := [10889, 12869])

-- 主体 · 双方对应的效果为营销含Criteo
def paragraph_13173 : Clause :=
  clause 13173 "@13173" "80623762976f4980" [
    express .parties .effect .provider [.«营销含Criteo»]] (sources := [10889, 12869])

-- 主体 · 双方对应的效果为营销含Bing
def paragraph_13204 : Clause :=
  clause 13204 "@13204" "ef2962aaeb0fcf99" [
    express .parties .effect .provider [.«营销含Bing»]] (sources := [10889, 12869])

-- 主体 · 双方对应的效果为营销含Yandex
def paragraph_13231 : Clause :=
  clause 13231 "@13231" "acdc4e2ffed371d9" [
    express .parties .effect .provider [.«营销含Yandex»]] (sources := [10889, 12869])

-- 主体 · 双方对应的效果为营销含RTBHouse
def paragraph_13258 : Clause :=
  clause 13258 "@13258" "d00d9cb7d8932ccb" [
    express .parties .effect .provider [.«营销含RTBHouse»]] (sources := [10889, 12869])

-- 主体 · 双方对应的效果为营销含TikTok
def paragraph_13294 : Clause :=
  clause 13294 "@13294" "91e1968c715c8a94" [
    express .parties .effect .provider [.«营销含TikTok»]] (sources := [10889, 12869])

-- 拒绝 · 用户被建议依控制节拒绝营销Cookie
def paragraph_13325 : Clause :=
  clause 13325 "@13325" "0a58c899bcb9d3a4" [
    express .user .advice .provider [.«依控制节拒绝营销Cookie»]] (sources := [10914, 12869])

-- 信标 · 平台可能用信标标识访问或打开邮件分析跨页流量来源改进性能及评估营销
def paragraph_13492 : Clause :=
  clause 13492 "@13492" "97a35b005603fae6" [
    express .provider .possibility .user [.«用信标标识访问或打开邮件分析跨页流量来源改进性能及评估营销»],
    express .parties .possibility .provider [.«拒绝Cookie影响依赖Cookie技术»]]

-- 分设 · 用户可经浏览器或设备配置接受情况
def paragraph_14397 : Clause :=
  clause 14397 "@14397" "bc32a5c34c916a97" [
    express .user .permission .provider [.«经浏览器或设备配置接受情况»],
    express .user .advice .provider [.«查浏览器帮助»],
    express .parties .effect .provider [.«移动设备继续收集»]
      { required := [.«已调浏览器隐私»],
        excluded := [.«已调移动设备隐私»] },
    express .parties .effect .provider [.«浏览器继续收集»]
      { required := [.«已调移动设备隐私»],
        excluded := [.«已调浏览器隐私»] },
    express .user .possibility .provider [.«部分功能区域受限»] { required := [.«浏览器拒绝Cookie»] },
    express .user .permission .provider [.«仍可用网站»] { required := [.«浏览器拒绝Cookie»] }]

-- 网络 · 双方对应的效果为多数广告网络提供退出定向广告方式
def paragraph_15102 : Clause :=
  clause 15102 "@15102" "e84f724d1c919279" [
    express .parties .effect .provider [.«多数广告网络提供退出定向广告方式»],
    express .user .advice .provider [.«可查看所列广告网站或对应个性Cookie提供者说明»]]

-- 管理 · 用户可使用Cookie同意管理工具
def paragraph_15547 : Clause :=
  clause 15547 "@15547" "dc317a9b82d4826f" [
    express .user .permission .provider [.«使用Cookie同意管理工具»]]

-- 限制 · 屏蔽Cookie时，用户可能无法登录或失去相关功能与偏好
def paragraph_15661 : Clause :=
  clause 15661 "@15661" "23ff35bc9039ec7c" [
    express .user .possibility .provider [.«无法登录或失去相关功能与偏好»] { required := [.«屏蔽Cookie»] }]

-- 谷歌 · 平台对应的效果为使用Google分析浏览热度访问时点回访与来源
def paragraph_15978 : Clause :=
  clause 15978 "@15978" "4c2b751a875901f2" [
    express .provider .effect .user [.«使用Google分析浏览热度访问时点回访与来源»],
    express .external .effect .user [.«传给谷歌存美国服务器»]]

-- 截断 · 欧盟或欧洲经济区时，平台对应的效果为使用匿名工具截短IP
def paragraph_16530 : Clause :=
  clause 16530 "@16530" "13b68343a48eeff7" [
    express .provider .effect .user [.«使用匿名工具截短IP»] { required := [.«欧盟或欧洲经济区»] },
    express .provider .possibility .user [.«未截地址可能到美国再截»]]

-- 用途 · 第三方对应的效果为谷歌代表平台分析评估出报告及提供其他网络服务
def paragraph_16876 : Clause :=
  clause 16876 "@16876" "b8973f4187f956b7" [
    express .external .effect .user [.«谷歌代表平台分析评估出报告及提供其他网络服务»],
    express .external .possibility .user [.«披露给第三方»]
      { alternatives := [.«法律依据», .«代谷歌进一步处理»] }]
    (needs := ["谷歌隐私政策", "谷歌分析帮助"])

-- 插件 · 用户可用退出插件在当前浏览器今后禁用谷歌分析
def paragraph_17507 : Clause :=
  clause 17507 "@17507" "b160b6a8df49729c" [
    express .user .permission .provider [.«用退出插件在当前浏览器今后禁用谷歌分析»]]

-- 链接 · 另列分析帮助
def paragraph_17695 : Clause :=
  clause 17695 "@17695" "b473e57723e2b70a" [] (sources := [17507]) (reason := "另列分析帮助")

-- 权利 · 用户可经隐私政策查询处理及行权方法
def paragraph_17831 : Clause :=
  clause 17831 "@17831" "2a41a81ef8cfa0dd" [
    express .user .permission .provider [.«经隐私政策查询处理及行权方法»]] (needs := ["国际站隐私政策@ADXC"])

def agreement : Agreement where
  version := "alibaba-alibabacom-cookies-us-52dc4ba57544bbaa"
  operator := "Alibaba.com（按国际站隐私政策识别）"
  clauses := [
    paragraph_7202, paragraph_7612, paragraph_8102, paragraph_8624,
    paragraph_9112, paragraph_9758, paragraph_10244, paragraph_10653,
    paragraph_10872, paragraph_10889, paragraph_10914, paragraph_10928,
    paragraph_11144, paragraph_11156, paragraph_11183, paragraph_11217,
    paragraph_11496, paragraph_11508, paragraph_11535, paragraph_11595,
    paragraph_11633, paragraph_11721, paragraph_11830, paragraph_12072,
    paragraph_12254, paragraph_12591, paragraph_12628, paragraph_12658,
    paragraph_12692, paragraph_12724, paragraph_12733, paragraph_12760,
    paragraph_12869, paragraph_13110, paragraph_13143, paragraph_13173,
    paragraph_13204, paragraph_13231, paragraph_13258, paragraph_13294,
    paragraph_13325, paragraph_13492, paragraph_14397, paragraph_15102,
    paragraph_15547, paragraph_15661, paragraph_15978, paragraph_16530,
    paragraph_16876, paragraph_17507, paragraph_17695, paragraph_17831]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Cookies.Updated20240103H52dc4ba5
