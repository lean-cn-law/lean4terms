import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Footprint.Effective20230908H47013091

open Lean4Terms.Agreements

-- 问候 · 引入足迹功能
def paragraph_83 : Clause :=
  clause 83 "@83" "a4c5744186d02a86" [] (reason := "引入足迹功能")

-- 账号 · 平台对应的效果为适用客户端等足迹附加功能
def paragraph_106 : Clause :=
  clause 106 "@106" "295ae895a0cfccf9" [
    express .provider .effect .user [.«适用客户端等足迹附加功能»],
    express .user .effect .provider [.«了解功能和必要信息并授权收集使用»] { required := [.«同意足迹规则»] },
    express .user .duty .provider [.«详细阅读理解重点条款同意后使用»]]

-- 补充 · 双方对应的效果为通用规则合作转移权利存储保护等及未尽事项适用基本隐私政策
def paragraph_324 : Clause :=
  clause 324 "@324" "26b42b61795f1cea" [
    express .parties .effect .provider [.«通用规则合作转移权利存储保护等及未尽事项适用基本隐私政策»]]
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 必要 · 使用足迹功能时，用户应先登录再用足迹
def paragraph_540 : Clause :=
  clause 540 "@540" "22ed4a91cfbb646a" [
    express .user .duty .provider [.«先登录再用足迹»] { required := [.«使用足迹功能»] },
    express .provider .effect .user [.«必要收集手机掩码第三方头像昵称会员等级权益信息等»] { required := [.«经高德账号注册登录足迹»] }]

-- 统计 · 使用历史出行分析统计时，平台对应的效果为必要分析动态位置行程巡航车辆等并可视化、自动或依选择生成记录供查询、推送点亮探索打卡并依选择展示
def paragraph_692 : Clause :=
  clause 692 "@692" "c042dca771f6d418" [
    express .provider .effect .user [.«必要分析动态位置行程巡航车辆等并可视化», .«自动或依选择生成记录供查询», .«推送点亮探索打卡并依选择展示»]
      { required := [.«使用历史出行分析统计»] }]

-- 互动 · 昵称头像公开，展示比较的对象和排名受众另核第三部分
def paragraph_911 : Clause :=
  clause 911 "@911" "667eae1f9ffe7e70" [
    express .provider .effect .user [.«按活跃度全国排名», .«公开昵称头像», .«展示比较社交伙伴排名并提供通知互动»]
      { required := [.«开启并使用足迹»] },
    express .user .permission .provider [.«点亮探索打卡增加里程提排名»] { required := [.«开启并使用足迹»] },
    express .provider .effect .user [.«伙伴含群组家人地图和其他共享服务社交关系», .«必要收集点亮探索打卡排名社交关系等»]
      { required := [.«使用足迹互动»] }]

-- 油耗 · 为油耗管理且已授权时，平台对应的效果为结合导航车辆加油订单及公开信息可视化统计油耗
def paragraph_1190 : Clause :=
  clause 1190 "2(1)" "3bbf0d906a51d459" [
    express .provider .effect .user [.«结合导航车辆加油订单及公开信息可视化统计油耗»] { required := [.«为油耗管理», .«已授权»] },
    express .provider .effect .user [.«加入主动记录的凭证信息»]
      { required := [.«为油耗管理», .«已授权», .«相机授权且主动记录»] }]

-- 相册 · 使用路线上传图片或使用相册足迹时，用户应授予相册权限
def paragraph_1281 : Clause :=
  clause 1281 "2(2)" "592d9f93199ea51d" [
    express .user .duty .provider [.«授予相册权限»] { alternatives := [.«使用路线上传图片», .«使用相册足迹»] }]

-- 预加载 · 手动上传图片时，平台对应的效果为收集图片时间和位置及图片
def paragraph_1321 : Clause :=
  clause 1321 "@1321" "f67051dc600afcd4" [
    express .provider .effect .user [.«收集图片时间和位置及图片»] { required := [.«手动上传图片»] },
    express .provider .effect .user [.«读取本机相册时间位置且不含图片内容», .«随机选取六张匹配照片»]
      { required := [.«开启预加载», .«每次骑步行导航结束»] },
    express .user .permission .provider [.«一键添加路线视频»] { required := [.«开启预加载», .«已有候选照片»] },
    express .provider .effect .user [.«收集存储图片时间位置及内容»] { required := [.«选中且上传图片»] },
    express .provider .effect .user [.«仅本机存读取时间不存图片位置及内容»]
      { required := [.«开启预加载», .«已读取相册»],
        excluded := [.«一键添加至视频»] },
    express .provider .effect .user [.«预加载与路线图片仅本人可见»] { excluded := [.«用户主动公开»] },
    express .user .power .provider [.«经足迹设置关闭预加载»]] (sources := [1281])

-- 解析 · 用户可一键解析或手动选择相册足迹
def paragraph_1607 : Clause :=
  clause 1607 "@1607" "42cd3efc0b574134" [
    express .user .permission .provider [.«一键解析或手动选择相册足迹»],
    express .provider .effect .user [.«读取本机相册时间位置且不含图片内容»] { required := [.«已授权一键解析»] },
    express .user .permission .provider [.«保存至足迹点亮城市和角落»] { required := [.«已授权一键解析»] },
    express .provider .effect .user [.«不再读取此前相册信息»] { required := [.«成功保存足迹»] },
    express .provider .effect .user [.«相册添加足迹仅本人可见»] { excluded := [.«用户主动公开»] },
    express .provider .effect .user [.«仅本机存读取时间不存图片位置及内容»] { required := [.«使用一键解析»] },
    express .user .effect .provider [.«同设备同时间段限添加一次»]] (sources := [1281])

-- 点亮 · 使用点亮国家或城市时，平台对应的效果为仅展示到访效果不改地图数据
def paragraph_1869 : Clause :=
  clause 1869 "1" "f7ad6ae1a41ad508" [
    express .provider .effect .user [.«仅展示到访效果不改地图数据»] { required := [.«使用点亮国家或城市»] }]

-- 可见 · 使用足迹功能，排除主动与他人分享时，平台对应的效果为可视分析展示及本人和伙伴排名仅本人可见
def paragraph_1922 : Clause :=
  clause 1922 "2" "2ddab0ee7e3d4003" [
    express .provider .effect .user [.«可视分析展示及本人和伙伴排名仅本人可见»]
      { required := [.«使用足迹功能»],
        excluded := [.«主动与他人分享»] }]

-- 开关 · 同意足迹协议时，用户可开启足迹
def paragraph_1971 : Clause :=
  clause 1971 "3" "94c4ee78199f597f" [
    express .user .permission .provider [.«开启足迹»] { required := [.«同意足迹协议»] },
    express .user .power .provider [.«随时关闭或设置清除删除不需数据»]]

-- 限制 · 使用足迹功能时，用户应遵守监管行业秩序维护国家安全主权利益
def paragraph_2023 : Clause :=
  clause 2023 "4" "2dab22d329bad53a" [
    express .user .duty .provider [.«遵守监管行业秩序维护国家安全主权利益»] { required := [.«使用足迹功能»] },
    express .user .ban .provider [.«传销卖货等交易宣传引导», .«展示发布传播危害国家淫暴歧视骚扰造假侵犯隐私等违法侵权悖俗内容»]
      { required := [.«使用足迹功能»] },
    express .user .liability .provider [.«自负造成的损失责任»] { required := [.«足迹违规致损»] },
    express .provider .power .user [.«不经同意删违规内容»] { required := [.«足迹违规»] },
    express .provider .power .authority [.«依法向公安等举报和提供信息»] { required := [.«足迹违规»] }]

def agreement : Agreement where
  version := "alibaba-amap-footprint-cn-47013091e28a4b16"
  operator := "高德（足迹服务）"
  clauses := [
    paragraph_83, paragraph_106, paragraph_324, paragraph_540,
    paragraph_692, paragraph_911, paragraph_1190, paragraph_1281,
    paragraph_1321, paragraph_1607, paragraph_1869, paragraph_1922,
    paragraph_1971, paragraph_2023]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Footprint.Effective20230908H47013091
