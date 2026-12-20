import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e

open Lean4Terms.Agreements

-- 版本 · 用户可经链接查看旧版
def paragraph_7017 : Clause :=
  clause 7017 "@7017" "53d1c211db593a8d" [
    express .user .permission .provider [.«经链接查看旧版»]] (needs := ["往期国际站隐私政策"])

-- 地域 · 排除注册地中国大陆或注册地韩国时，双方对应的效果为国际站网页应用等隐私政策适用
def paragraph_7062 : Clause :=
  clause 7062 "@7062" "e08f4a18cadfeda1" [
    express .parties .effect .provider [.«国际站网页应用等隐私政策适用»] { excluded := [.«注册地中国大陆», .«注册地韩国»] },
    express .parties .effect .provider [.«本政策不适用»] { alternatives := [.«注册地中国大陆», .«注册地韩国»] }]

-- 大陆 · 注册地中国大陆时，用户被建议另查中国大陆政策
def paragraph_7622 : Clause :=
  clause 7622 "@7622" "dbd9f91021255381" [
    express .user .advice .provider [.«另查中国大陆政策»]
      { required := [.«注册地中国大陆»] }] (sources := [7062])
    (needs := ["境内卖家隐私政策@ADXCZ"])

-- 韩国 · 注册地韩国时，用户被建议另查韩国政策
def paragraph_7702 : Clause :=
  clause 7702 "@7702" "24b3921fafb6482c" [
    express .user .advice .provider [.«另查韩国政策»]
      { required := [.«注册地韩国»] }] (sources := [7062])
    (needs := ["韩国隐私政策"])

-- 平台 · 双方对应的效果为国际站及国家站面向企业间交易买卖双方
def paragraph_8189 : Clause :=
  clause 8189 "@8189" "7eef9afbf2a18d70" [
    express .parties .effect .provider [.«国际站及国家站面向企业间交易买卖双方»],
    express .user .ban .provider [.«个人或私人使用国际站»]]

-- 控制 · 双方对应的效果为控制者依第十四节
def paragraph_8761 : Clause :=
  clause 8761 "@8761" "fe234786aeb474d2" [
    express .parties .effect .provider [.«控制者依第十四节»]]

-- 对象 · 排除来自中国大陆或来自韩国时，双方对应的效果为适用访客及用户代表员工含移动端
def paragraph_8873 : Clause :=
  clause 8873 "@8873" "c4e10e911f5f33ea" [
    express .parties .effect .provider [.«适用访客及用户代表员工含移动端»] { excluded := [.«来自中国大陆», .«来自韩国»] },
    express .parties .effect .provider [.«国家站与国际站共用控制方与处理活动»],
    express .user .permission .provider [.«参阅本政策»] { required := [.«国家站用户»] }]

-- 分区 · 以下按来源另指政策或补充说明
def paragraph_9751 : Clause :=
  clause 9751 "@9751" "0f839966ebbda6a7" [] (reason := "以下按来源另指政策或补充说明")

-- 大陆 · 来自中国大陆时，用户被建议另查中国大陆政策
def paragraph_9896 : Clause :=
  clause 9896 "@9896" "5e3d6c1f32cd8c2d" [
    express .user .advice .provider [.«另查中国大陆政策»]
      { required := [.«来自中国大陆»] }] (sources := [9751])
    (needs := ["境内卖家隐私政策@ADXCZ"])

-- 韩国 · 来自韩国时，用户被建议另查韩国政策
def paragraph_9980 : Clause :=
  clause 9980 "@9980" "34a3fde972d5105b" [
    express .user .advice .provider [.«另查韩国政策»]
      { required := [.«来自韩国»] }] (sources := [9751])
    (needs := ["韩国隐私政策"])

-- 欧英 · 欧英用户时，双方对应的效果为第七节另列说明
def paragraph_10061 : Clause :=
  clause 10061 "@10061" "87c0c33bf0fb0eea" [
    express .parties .effect .provider [.«第七节另列说明»] { required := [.«欧英用户»] }] (sources := [9751])

-- 美国 · 美国用户时，双方对应的效果为第八节及美国附录另列说明
def paragraph_10217 : Clause :=
  clause 10217 "@10217" "9f515ad98aa7471b" [
    express .parties .effect .provider [.«第八节及美国附录另列说明»] { required := [.«美国用户»] },
    express .parties .effect .provider [.«加州收集告知见美国附录»]
      { required := [.«加州居民»] }] (sources := [9751])
    (needs := ["美国居民补充条款@AIUS"])

-- 巴西 · 在巴西时，双方对应的效果为第九节另列说明
def paragraph_10569 : Clause :=
  clause 10569 "@10569" "2115417a78b83cd5" [
    express .parties .effect .provider [.«第九节另列说明»] { required := [.«在巴西»] }] (sources := [9751])

-- 其他 · 使用阿里其他服务时，用户被建议参阅其他服务适用政策
def paragraph_10664 : Clause :=
  clause 10664 "@10664" "909f5b3577f2d0d6" [
    express .user .advice .provider [.«参阅其他服务适用政策»] { required := [.«使用阿里其他服务»] }]

-- 受托 · 代其他公司受托处理时，双方对应的效果为本政策不适用
def paragraph_10840 : Clause :=
  clause 10840 "@10840" "f499dc75990b1f9c" [
    express .parties .effect .provider [.«本政策不适用»] { required := [.«代其他公司受托处理»] }]

-- 联系 · 用户被建议经第十四节咨询
def paragraph_10998 : Clause :=
  clause 10998 "@10998" "3b46592428123b10" [
    express .user .advice .provider [.«经第十四节咨询»],
    express .parties .effect .provider [.«未定义大写词依使用条款»]] (needs := ["国际站使用条款@AIU"])

-- 处理 · 下表按目的列明处理类别
def paragraph_11387 : Clause :=
  clause 11387 "@11387" "e339ee0bccdeffcf" [] (reason := "下表按目的列明处理类别")

-- 表头 · 处理目的
def paragraph_11538 : Clause :=
  clause 11538 "@11538" "56bebc4dd654740d" [] (sources := [11387]) (reason := "处理目的")

-- 表头 · 数据类别
def paragraph_11546 : Clause :=
  clause 11546 "@11546" "569e3051aa2b2798" [] (sources := [11387]) (reason := "数据类别")

-- 目的 · 双方对应的效果为用途含核资格建立管理账户
def paragraph_11562 : Clause :=
  clause 11562 "@11562" "c4b741f52ef40bf7" [
    express .parties .effect .provider [.«用途含核资格建立管理账户»]] (sources := [11538])

-- 类别 · 核资格建立管理账户时，双方对应的效果为所列类别含联系
def paragraph_11805 : Clause :=
  clause 11805 "@11805" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«核资格建立管理账户»] }] (sources := [11546, 11562])

-- 类别 · 核资格建立管理账户时，双方对应的效果为所列类别含账户
def paragraph_11825 : Clause :=
  clause 11825 "@11825" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«核资格建立管理账户»] }] (sources := [11546, 11562])

-- 类别 · 核资格建立管理账户时，双方对应的效果为所列类别含商业
def paragraph_11845 : Clause :=
  clause 11845 "@11845" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«核资格建立管理账户»] }] (sources := [11546, 11562])

-- 类别 · 核资格建立管理账户时，双方对应的效果为所列类别含社媒账户
def paragraph_11866 : Clause :=
  clause 11866 "@11866" "d3b3ebbd6866bb17" [
    express .parties .effect .provider [.«所列类别含社媒账户»]
      { required := [.«核资格建立管理账户»] }] (sources := [11546, 11562])

-- 目的 · 双方对应的效果为用途含订单交付付款物流仓储清关客服争议
def paragraph_11899 : Clause :=
  clause 11899 "@11899" "f8f6b50fbf30b9a5" [
    express .parties .effect .provider [.«用途含订单交付付款物流仓储清关客服争议»]] (sources := [11538])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含联系
def paragraph_12320 : Clause :=
  clause 12320 "@12320" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含账户
def paragraph_12340 : Clause :=
  clause 12340 "@12340" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含商业
def paragraph_12360 : Clause :=
  clause 12360 "@12360" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含交易
def paragraph_12381 : Clause :=
  clause 12381 "@12381" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含支付
def paragraph_12405 : Clause :=
  clause 12405 "@12405" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含通信
def paragraph_12425 : Clause :=
  clause 12425 "@12425" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含用户生成内容
def paragraph_12451 : Clause :=
  clause 12451 "@12451" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含设备
def paragraph_12474 : Clause :=
  clause 12474 "@12474" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含在线活动
def paragraph_12493 : Clause :=
  clause 12493 "@12493" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 类别 · 订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含位置
def paragraph_12521 : Clause :=
  clause 12521 "@12521" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«订单交付付款物流仓储清关客服争议»] }] (sources := [11546, 11899])

-- 目的 · 双方对应的效果为用途含沟通以完成交易结算提款评估和改进
def paragraph_12542 : Clause :=
  clause 12542 "@12542" "d7457f5d64183cd6" [
    express .parties .effect .provider [.«用途含沟通以完成交易结算提款评估和改进»]] (sources := [11538])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含联系
def paragraph_12917 : Clause :=
  clause 12917 "@12917" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含账户
def paragraph_12937 : Clause :=
  clause 12937 "@12937" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含交易
def paragraph_12957 : Clause :=
  clause 12957 "@12957" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含支付
def paragraph_12981 : Clause :=
  clause 12981 "@12981" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含设备
def paragraph_13001 : Clause :=
  clause 13001 "@13001" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含位置
def paragraph_13020 : Clause :=
  clause 13020 "@13020" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含通信
def paragraph_13041 : Clause :=
  clause 13041 "@13041" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 类别 · 沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含在线活动
def paragraph_13067 : Clause :=
  clause 13067 "@13067" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«沟通以完成交易结算提款评估和改进»] }] (sources := [11546, 12542])

-- 目的 · 双方对应的效果为用途含使用照片视频等响应改进语音图像相机服务
def paragraph_13095 : Clause :=
  clause 13095 "@13095" "631deef72ec971ed" [
    express .parties .effect .provider [.«用途含使用照片视频等响应改进语音图像相机服务»]] (sources := [11538])

-- 类别 · 使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含联系
def paragraph_13463 : Clause :=
  clause 13463 "@13463" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«使用照片视频等响应改进语音图像相机服务»] }] (sources := [11546, 13095])

-- 类别 · 使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含用户生成内容
def paragraph_13483 : Clause :=
  clause 13483 "@13483" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«使用照片视频等响应改进语音图像相机服务»] }] (sources := [11546, 13095])

-- 类别 · 使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含通信
def paragraph_13506 : Clause :=
  clause 13506 "@13506" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«使用照片视频等响应改进语音图像相机服务»] }] (sources := [11546, 13095])

-- 类别 · 使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含设备
def paragraph_13532 : Clause :=
  clause 13532 "@13532" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«使用照片视频等响应改进语音图像相机服务»] }] (sources := [11546, 13095])

-- 目的 · 双方对应的效果为用途含推荐偏好与个性化
def paragraph_13551 : Clause :=
  clause 13551 "@13551" "fd83901b455b3130" [
    express .parties .effect .provider [.«用途含推荐偏好与个性化»],
    express .provider .effect .user [.«共享最近浏览详情使卖家及关联方服务商联系»]
      { required := [.«买家»],
        excluded := [.«选择不共享最近浏览»] },
    express .user .permission .provider [.«买家隐私设置拒绝共享最近浏览»]
      { required := [.«买家»] }] (sources := [11538])

-- 类别 · 推荐偏好与个性化时，双方对应的效果为所列类别含联系
def paragraph_14128 : Clause :=
  clause 14128 "@14128" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«推荐偏好与个性化»] }] (sources := [11546, 13551])

-- 类别 · 推荐偏好与个性化时，双方对应的效果为所列类别含商业
def paragraph_14148 : Clause :=
  clause 14148 "@14148" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«推荐偏好与个性化»] }] (sources := [11546, 13551])

-- 类别 · 推荐偏好与个性化时，双方对应的效果为所列类别含交易
def paragraph_14169 : Clause :=
  clause 14169 "@14169" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«推荐偏好与个性化»] }] (sources := [11546, 13551])

-- 类别 · 推荐偏好与个性化时，双方对应的效果为所列类别含在线活动
def paragraph_14193 : Clause :=
  clause 14193 "@14193" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«推荐偏好与个性化»] }] (sources := [11546, 13551])

-- 类别 · 推荐偏好与个性化时，双方对应的效果为所列类别含营销广告
def paragraph_14221 : Clause :=
  clause 14221 "@14221" "3c8cc1b98909c2be" [
    express .parties .effect .provider [.«所列类别含营销广告»]
      { required := [.«推荐偏好与个性化»] }] (sources := [11546, 13551])

-- 类别 · 推荐偏好与个性化时，双方对应的效果为所列类别含位置
def paragraph_14259 : Clause :=
  clause 14259 "@14259" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«推荐偏好与个性化»] }] (sources := [11546, 13551])

-- 目的 · 双方对应的效果为用途含按使用浏览订单定向营销广告
def paragraph_14280 : Clause :=
  clause 14280 "@14280" "4f503b0b981cb403" [
    express .parties .effect .provider [.«用途含按使用浏览订单定向营销广告»],
    express .provider .possibility .user [.«利用Cookie提供兴趣广告»]] (sources := [11538])

-- 类别 · 按使用浏览订单定向营销广告时，双方对应的效果为所列类别含联系
def paragraph_14747 : Clause :=
  clause 14747 "@14747" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«按使用浏览订单定向营销广告»] }] (sources := [11546, 14280])

-- 类别 · 按使用浏览订单定向营销广告时，双方对应的效果为所列类别含商业
def paragraph_14767 : Clause :=
  clause 14767 "@14767" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«按使用浏览订单定向营销广告»] }] (sources := [11546, 14280])

-- 类别 · 按使用浏览订单定向营销广告时，双方对应的效果为所列类别含交易
def paragraph_14788 : Clause :=
  clause 14788 "@14788" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«按使用浏览订单定向营销广告»] }] (sources := [11546, 14280])

-- 类别 · 按使用浏览订单定向营销广告时，双方对应的效果为所列类别含在线活动
def paragraph_14812 : Clause :=
  clause 14812 "@14812" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«按使用浏览订单定向营销广告»] }] (sources := [11546, 14280])

-- 类别 · 按使用浏览订单定向营销广告时，双方对应的效果为所列类别含营销广告
def paragraph_14840 : Clause :=
  clause 14840 "@14840" "3c8cc1b98909c2be" [
    express .parties .effect .provider [.«所列类别含营销广告»]
      { required := [.«按使用浏览订单定向营销广告»] }] (sources := [11546, 14280])

-- 类别 · 按使用浏览订单定向营销广告时，双方对应的效果为所列类别含位置
def paragraph_14878 : Clause :=
  clause 14878 "@14878" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«按使用浏览订单定向营销广告»] }] (sources := [11546, 14280])

-- 目的 · 双方对应的效果为用途含研究统计改进布局服务含匿名机器学习
def paragraph_14899 : Clause :=
  clause 14899 "@14899" "e1de13a0fa70bc53" [
    express .parties .effect .provider [.«用途含研究统计改进布局服务含匿名机器学习»]] (sources := [11538])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含联系
def paragraph_15234 : Clause :=
  clause 15234 "@15234" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含账户
def paragraph_15254 : Clause :=
  clause 15254 "@15254" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含商业
def paragraph_15274 : Clause :=
  clause 15274 "@15274" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含设备
def paragraph_15295 : Clause :=
  clause 15295 "@15295" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含位置
def paragraph_15314 : Clause :=
  clause 15314 "@15314" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含在线活动
def paragraph_15335 : Clause :=
  clause 15335 "@15335" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含用户生成内容
def paragraph_15363 : Clause :=
  clause 15363 "@15363" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 类别 · 研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含社媒账户
def paragraph_15386 : Clause :=
  clause 15386 "@15386" "d3b3ebbd6866bb17" [
    express .parties .effect .provider [.«所列类别含社媒账户»]
      { required := [.«研究统计改进布局服务含匿名机器学习»] }] (sources := [11546, 14899])

-- 目的 · 双方对应的效果为用途含检测预防欺诈滥用和保护安全
def paragraph_15419 : Clause :=
  clause 15419 "@15419" "17b48195259262e4" [
    express .parties .effect .provider [.«用途含检测预防欺诈滥用和保护安全»],
    express .provider .possibility .user [.«评分评估管理信贷风险»]] (sources := [11538])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含联系
def paragraph_15662 : Clause :=
  clause 15662 "@15662" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含账户
def paragraph_15682 : Clause :=
  clause 15682 "@15682" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含商业
def paragraph_15702 : Clause :=
  clause 15702 "@15702" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含交易
def paragraph_15723 : Clause :=
  clause 15723 "@15723" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含支付
def paragraph_15747 : Clause :=
  clause 15747 "@15747" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含通信
def paragraph_15767 : Clause :=
  clause 15767 "@15767" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含用户生成内容
def paragraph_15793 : Clause :=
  clause 15793 "@15793" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含设备
def paragraph_15816 : Clause :=
  clause 15816 "@15816" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 类别 · 检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含位置
def paragraph_15835 : Clause :=
  clause 15835 "@15835" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«检测预防欺诈滥用和保护安全»] }] (sources := [11546, 15419])

-- 目的 · 双方对应的效果为用途含守法含身份安全识客反洗钱审查
def paragraph_15856 : Clause :=
  clause 15856 "@15856" "54f1e5889aa9d359" [
    express .parties .effect .provider [.«用途含守法含身份安全识客反洗钱审查»]] (sources := [11538])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含联系
def paragraph_16163 : Clause :=
  clause 16163 "@16163" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含账户
def paragraph_16183 : Clause :=
  clause 16183 "@16183" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含商业
def paragraph_16203 : Clause :=
  clause 16203 "@16203" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含通信
def paragraph_16224 : Clause :=
  clause 16224 "@16224" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含交易
def paragraph_16250 : Clause :=
  clause 16250 "@16250" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含支付
def paragraph_16274 : Clause :=
  clause 16274 "@16274" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 类别 · 守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含在线活动
def paragraph_16294 : Clause :=
  clause 16294 "@16294" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«守法含身份安全识客反洗钱审查»] }] (sources := [11546, 15856])

-- 明细 · 下列为表中信息类别细节
def paragraph_16322 : Clause :=
  clause 16322 "@16322" "02c4643e61113c38" [] (reason := "下列为表中信息类别细节")

-- 自供 · 用户提供的资料
def paragraph_16410 : Clause :=
  clause 16410 "@16410" "52c950520d7252fb" [] (reason := "用户提供的资料")

-- 主体 · 以下按功能向买卖双方代表员工及个体商户索取
def paragraph_16440 : Clause :=
  clause 16440 "@16440" "b339a92a89e1a2e4" [] (sources := [16410]) (reason := "以下按功能向买卖双方代表员工及个体商户索取")

-- 联系 · 代表员工或个体买卖方且相关功能需要时，平台对应的效果为询问本人或法人姓名地址电话电邮职位部门证件账单等
def paragraph_16646 : Clause :=
  clause 16646 "@16646" "fdd4960b1590f2a7" [
    express .provider .effect .user [.«询问本人或法人姓名地址电话电邮职位部门证件账单等»]
      { required := [.«代表员工或个体买卖方», .«相关功能需要»] }] (sources := [16440])

-- 账户 · 代表员工或个体买卖方且相关功能需要时，平台对应的效果为询问用户名密码性别及设置
def paragraph_16920 : Clause :=
  clause 16920 "@16920" "accabc1f44bce68e" [
    express .provider .effect .user [.«询问用户名密码性别及设置»]
      { required := [.«代表员工或个体买卖方», .«相关功能需要»] }] (sources := [16440])

-- 商业 · 代表员工或个体买卖方且相关功能需要时，平台对应的效果为询问身份税务工商营业许可租赁产权水电经营证明等
def paragraph_17013 : Clause :=
  clause 17013 "@17013" "2135d86ba5bafa5c" [
    express .provider .effect .user [.«询问身份税务工商营业许可租赁产权水电经营证明等»]
      { required := [.«代表员工或个体买卖方», .«相关功能需要»] }] (sources := [16440])

-- 交易 · 代表员工或个体买卖方且相关功能需要时，平台对应的效果为询问对账地址付款订单及供应采购明细
def paragraph_17412 : Clause :=
  clause 17412 "@17412" "969777204a6dea64" [
    express .provider .effect .user [.«询问对账地址付款订单及供应采购明细»]
      { required := [.«代表员工或个体买卖方», .«相关功能需要»] }] (sources := [16440])

-- 付款 · 代表员工或个体买卖方且相关功能需要时，平台对应的效果为询问银行账户卡片持有人有效期安全码票据追踪对账开户页等
def paragraph_17643 : Clause :=
  clause 17643 "@17643" "7e5bb33e5d204846" [
    express .provider .effect .user [.«询问银行账户卡片持有人有效期安全码票据追踪对账开户页等»]
      { required := [.«代表员工或个体买卖方», .«相关功能需要»] }] (sources := [16440])

-- 设备 · 平台可能请求访问设备照片视频日历文件等
def paragraph_17881 : Clause :=
  clause 17881 "@17881" "3521d3cfee905846" [
    express .provider .possibility .user [.«请求访问设备照片视频日历文件等»],
    express .provider .possibility .user [.«请求相机麦克风权限»]
      { required := [.«使用通信工具»] }] (sources := [16410])

-- 展会 · 展会或行业活动等时，平台可能收现有潜在用户代表姓名地址电话传真邮箱
def paragraph_18361 : Clause :=
  clause 18361 "@18361" "8c1d7e9feba5a1ad" [
    express .provider .possibility .user [.«收现有潜在用户代表姓名地址电话传真邮箱»]
      { required := [.«展会或行业活动等»] }] (sources := [16410])

-- 自动 · 自动取得的信息
def paragraph_18637 : Clause :=
  clause 18637 "@18637" "8e914b0091dbb1bf" [] (reason := "自动取得的信息")

-- 范围 · 自动收集对象含现有及潜在买卖方
def paragraph_18681 : Clause :=
  clause 18681 "@18681" "534f5194e63bd854" [] (sources := [18637]) (reason := "自动收集对象含现有及潜在买卖方")

-- 设备 · 现有或潜在买卖方时，平台对应的效果为收设备类型识别码网络地址浏览器浏览模式广告标识等
def paragraph_18773 : Clause :=
  clause 18773 "@18773" "061dc329ffcb7714" [
    express .provider .effect .user [.«收设备类型识别码网络地址浏览器浏览模式广告标识等»]
      { required := [.«现有或潜在买卖方»] }] (sources := [18681])

-- 活动 · 现有或潜在买卖方时，平台对应的效果为收浏览搜索下载页面行为时间时长等
def paragraph_18972 : Clause :=
  clause 18972 "@18972" "bf81b2f4c9839605" [
    express .provider .effect .user [.«收浏览搜索下载页面行为时间时长等»]
      { required := [.«现有或潜在买卖方»] }] (sources := [18681])

-- 位置 · 现有或潜在买卖方时，平台对应的效果为收一般位置
def paragraph_19256 : Clause :=
  clause 19256 "@19256" "2a3356bef679bc83" [
    express .provider .effect .user [.«收一般位置»] { required := [.«现有或潜在买卖方»] },
    express .provider .effect .user [.«收精确位置»] { required := [.«现有或潜在买卖方», .«限列情形», .«同意精确定位»] },
    express .user .permission .provider [.«设备设置管理关闭精确定位»]
      { required := [.«支持设置的设备»] }] (sources := [18681])

-- 通信 · 现有或潜在买卖方时，平台对应的效果为收发帖上传及评论
def paragraph_19580 : Clause :=
  clause 19580 "@19580" "e041174e84ff3da4" [
    express .provider .effect .user [.«收发帖上传及评论»]
      { required := [.«现有或潜在买卖方»] }] (sources := [18681])

-- 营销 · 现有或潜在买卖方时，平台对应的效果为收使用购买兴趣调查活动沟通偏好及订阅
def paragraph_19767 : Clause :=
  clause 19767 "@19767" "55398dd9762edc1f" [
    express .provider .effect .user [.«收使用购买兴趣调查活动沟通偏好及订阅»]
      { required := [.«现有或潜在买卖方»] }] (sources := [18681])

-- 内容 · 现有或潜在买卖方时，平台对应的效果为收评价社交上传头像视频录音
def paragraph_20093 : Clause :=
  clause 20093 "@20093" "6fa613e7d41a3e09" [
    express .provider .effect .user [.«收评价社交上传头像视频录音»]
      { required := [.«现有或潜在买卖方»] }] (sources := [18681])

-- 其他 · 现有或潜在买卖方时，平台对应的效果为收平台访客系统软硬件会话统计等
def paragraph_20287 : Clause :=
  clause 20287 "@20287" "d595fb262622f233" [
    express .provider .effect .user [.«收平台访客系统软硬件会话统计等»]
      { required := [.«现有或潜在买卖方»] }] (sources := [18681])

-- 技术 · 平台可能通过Cookie等收集部分信息
def paragraph_20509 : Clause :=
  clause 20509 "@20509" "6738c2abd7c57ff9" [
    express .provider .possibility .user [.«通过Cookie等收集部分信息»]] (sources := [18637])
    (needs := ["国际站Cookie政策@AICK"])

-- 外部 · 第三方来源
def paragraph_20645 : Clause :=
  clause 20645 "@20645" "9d8af9c3609cae2d" [] (reason := "第三方来源")

-- 账户 · 社交账号登录或经外部应用交互时，平台对应的效果为收社媒用户名头像登录资料
def paragraph_20692 : Clause :=
  clause 20692 "@20692" "48bca60d3982aba2" [
    express .provider .effect .user [.«收社媒用户名头像登录资料»]
      { alternatives := [.«社交账号登录», .«经外部应用交互»] }] (sources := [20645])

-- 通信 · 平台对应的效果为收反馈外包客服争议投诉通信副本等
def paragraph_20941 : Clause :=
  clause 20941 "@20941" "fdfd0a058cff9f0c" [
    express .provider .effect .user [.«收反馈外包客服争议投诉通信副本等»]] (sources := [20645])

-- 核验 · 平台对应的效果为从反洗钱反欺诈识客尽调验证服务商收姓名邮箱公司资料联系方式等
def paragraph_21403 : Clause :=
  clause 21403 "@21403" "e87892b5bf75b703" [
    express .provider .effect .user [.«从反洗钱反欺诈识客尽调验证服务商收姓名邮箱公司资料联系方式等»]] (sources := [20645])

-- 关联 · 平台对应的效果为收与集团及关联产品互动信息
def paragraph_21728 : Clause :=
  clause 21728 "@21728" "f2872bbe1908393c" [
    express .provider .effect .user [.«收与集团及关联产品互动信息»]] (sources := [20645])

-- 即时 · 双方对应的效果为钉钉科技与钉钉中国为即时通信控制方
def paragraph_21840 : Clause :=
  clause 21840 "@21840" "de8549d3f16054f9" [
    express .parties .effect .provider [.«钉钉科技与钉钉中国为即时通信控制方»],
    express .external .effect .user [.«钉钉收聊天及设备信息并共享聊天副本»] { required := [.«使用国际站即时通信»] },
    express .provider .effect .user [.«基于风控合规监管要求交易争议投诉服务及分析等处理聊天»] { required := [.«使用国际站即时通信»] },
    express .user .advice .provider [.«参阅适用钉钉政策»]] (sources := [20645]) (needs := ["钉钉隐私政策@ADPC"])

-- 评价 · 选择参与评价时，平台可能从合作评价方收信息
def paragraph_22766 : Clause :=
  clause 22766 "@22766" "aaec639ad4859ddc" [
    express .provider .possibility .user [.«从合作评价方收信息»]
      { required := [.«选择参与评价»] }] (sources := [20645])

-- 自动 · 部分使用涉及画像等自动化处理
def paragraph_22997 : Clause :=
  clause 22997 "@22997" "55bd452d3c5d6886" [] (reason := "部分使用涉及画像等自动化处理")

-- 风险 · 平台可能自动检测欺诈高风险违规
def paragraph_23105 : Clause :=
  clause 23105 "@23105" "3c7b6179003cb9d7" [
    express .provider .possibility .user [.«自动检测欺诈高风险违规»],
    express .provider .effect .user [.«处理账户设备交易聊天订单争议证据及支付融资来源等»] { required := [.«自动风控»] },
    express .provider .possibility .user [.«追加核验拒限支付警告限关账户或自动退款»] { required := [.«自动风控»] },
    express .provider .effect .user [.«纯自动决定含停限关账户与部分争议»],
    express .provider .possibility .user [.«员工复查»] { required := [.«纯自动决定», .«已申诉»] },
    express .provider .effect .user [.«风险评估实质协助员工决定»] { alternatives := [.«风险拒限付款», .«执行平台规则»] },
    express .provider .duty .user [.«人工复核»] { required := [.«严重执行措施»] }] (sources := [22997])

-- 救济 · 纯自动决定且法律或类似重大影响且法律要求通知时，平台应通知结果
def paragraph_24154 : Clause :=
  clause 24154 "@24154" "5295c9e28c4a723d" [
    express .provider .duty .user [.«通知结果»] { required := [.«纯自动决定», .«法律或类似重大影响», .«法律要求通知»] },
    express .user .permission .provider [.«请求人工复核», .«陈述意见», .«质疑决定», .«要求有意义逻辑信息»]
      { required := [.«纯自动决定», .«法律或类似重大影响», .«适用法支持»] },
    express .user .permission .provider [.«经申诉功能申请»]
      { required := [.«纯自动决定», .«法律或类似重大影响», .«适用法支持», .«有申诉入口», .«足以识别决定»] },
    express .user .permission .provider [.«经第十四节联系»]
      { required := [.«纯自动决定», .«法律或类似重大影响», .«适用法支持», .«足以识别决定»] }] (sources := [22997])

-- 画像 · 平台可能据浏览搜索交易设备推断兴趣排序推荐商品卖家内容广告
def paragraph_24872 : Clause :=
  clause 24872 "@24872" "43647b6f0a61afb1" [
    express .provider .possibility .user [.«据浏览搜索交易设备推断兴趣排序推荐商品卖家内容广告»],
    express .provider .effect .user [.«声明该画像无法律或类似重大影响»],
    express .user .permission .provider [.«随时经隐私设置限制站内推荐», .«反对直接营销处理»],
    express .user .permission .provider [.«撤回同意»] { required := [.«同意为处理依据»] }] (sources := [22997])

-- 对象 · 以下为可能披露或开放访问的对象
def paragraph_25603 : Clause :=
  clause 25603 "@25603" "d2f517a009f4724f" [] (reason := "以下为可能披露或开放访问的对象")

-- 其他 · 协助购买沟通必要时，平台可能向其他用户提供
def paragraph_25706 : Clause :=
  clause 25706 "@25706" "8784ab42ef5b66ba" [
    express .provider .possibility .user [.«向其他用户提供»]
      { required := [.«协助购买沟通必要»] }] (sources := [25603])

-- 集团 · 政策所列目的时，平台可能向集团关联及指定软件工具消息服务商提供
def paragraph_25842 : Clause :=
  clause 25842 "@25842" "e1d56bb7037991ac" [
    express .provider .possibility .user [.«向集团关联及指定软件工具消息服务商提供»]
      { required := [.«政策所列目的»] }] (sources := [25603])

-- 伙伴 · 协助提供服务或政策所列目的或收集时告知的目的时，平台可能向伙伴及服务商提供
def paragraph_26073 : Clause :=
  clause 26073 "@26073" "474623417b59f3c8" [
    express .provider .possibility .user [.«向伙伴及服务商提供»]
      { alternatives := [.«协助提供服务», .«政策所列目的», .«收集时告知的目的»] }] (sources := [25603])

-- 转售 · 排除法律要求同意时，平台可能向转售等补充服务伙伴提供
def paragraph_26413 : Clause :=
  clause 26413 "@26413" "c750b10e396adf59" [
    express .provider .possibility .user [.«向转售等补充服务伙伴提供»] { excluded := [.«法律要求同意»] },
    express .provider .possibility .user [.«向转售等补充服务伙伴提供»]
      { required := [.«同意该共享»] }] (sources := [26073])

-- 广告 · 平台可能向营销平台分析服务商提供以定制内容
def paragraph_26630 : Clause :=
  clause 26630 "@26630" "53a6dbcf81e06601" [
    express .provider .possibility .user [.«向营销平台分析服务商提供以定制内容»],
    express .external .possibility .user [.«使用Cookie并合并站内外信息作定向广告»],
    express .parties .effect .provider [.«营销第三方处理适用其自身政策»]] (sources := [26073])
    (needs := ["营销方政策"])

-- 核实 · 平台可能向尽调与商业核验方提供
def paragraph_27342 : Clause :=
  clause 27342 "@27342" "f294c83befa1135b" [
    express .provider .possibility .user [.«向尽调与商业核验方提供»]] (sources := [26073])

-- 支付 · 平台可能向支付方结算或处理提款提供
def paragraph_27500 : Clause :=
  clause 27500 "@27500" "a04188e04b38e885" [
    express .provider .possibility .user [.«向支付方结算或处理提款提供»],
    express .external .possibility .user [.«适用支付方自己政策»]] (sources := [26073]) (needs := ["支付方政策"])

-- 信用 · 平台可能向风险评估方提供以判断能否提款
def paragraph_27787 : Clause :=
  clause 27787 "@27787" "67183d706e175eff" [
    express .provider .possibility .user [.«向风险评估方提供以判断能否提款»]] (sources := [26073])

-- 物流 · 平台可能向配送退换仓储伙伴提供
def paragraph_27934 : Clause :=
  clause 27934 "@27934" "474a43586650e751" [
    express .provider .possibility .user [.«向配送退换仓储伙伴提供»]] (sources := [26073])

-- 海关 · 平台可能向清关代理提供
def paragraph_28080 : Clause :=
  clause 28080 "@28080" "83269a109bb178f9" [
    express .provider .possibility .user [.«向清关代理提供»]] (sources := [26073])

-- 存储 · 平台可能向云存储商提供
def paragraph_28129 : Clause :=
  clause 28129 "@28129" "13c42aa1438a90b2" [
    express .provider .possibility .user [.«向云存储商提供»]] (sources := [26073])

-- 即时 · 平台可能向即时服务商提供以沟通
def paragraph_28200 : Clause :=
  clause 28200 "@28200" "39161eea4daaeb77" [
    express .provider .possibility .user [.«向即时服务商提供以沟通»]] (sources := [26073])

-- 工具 · 平台可能向SDK服务商提供
def paragraph_28315 : Clause :=
  clause 28315 "@28315" "55c0df8891913ee4" [
    express .provider .possibility .user [.«向SDK服务商提供»]] (sources := [26073])

-- 售后 · 平台可能向客服商提供
def paragraph_28393 : Clause :=
  clause 28393 "@28393" "f1b091856b4c07aa" [
    express .provider .possibility .user [.«向客服商提供»]] (sources := [26073])

-- 安全 · 平台可能向评估账号与交易风险方提供
def paragraph_28454 : Clause :=
  clause 28454 "@28454" "3633d6a438675f9d" [
    express .provider .possibility .user [.«向评估账号与交易风险方提供»]] (sources := [26073])

-- 评价 · 选择参与评价时，平台可能向评价服务商提供
def paragraph_28556 : Clause :=
  clause 28556 "@28556" "1898aaaa1d11bf91" [
    express .provider .possibility .user [.«向评价服务商提供»]
      { required := [.«选择参与评价»] }] (sources := [26073])

-- 外部 · 守法必要或行使确立抗辩必要或保护重大利益必要或法律要求或许可时，平台可能向专业顾问执法保险公权机关等组织披露转移
def paragraph_28736 : Clause :=
  clause 28736 "@28736" "56865a9119770592" [
    express .provider .possibility .user [.«向专业顾问执法保险公权机关等组织披露转移»]
      { alternatives := [.«守法必要», .«行使确立抗辩必要», .«保护重大利益必要», .«法律要求或许可»] }] (sources := [25603])

-- 收购 · 关联实际或拟议并购且告知受让方仅可用于政策目的时，平台可能与收购方或潜在收购及其顾问代理分享
def paragraph_29142 : Clause :=
  clause 29142 "@29142" "245c210cfa3f6408" [
    express .provider .possibility .user [.«与收购方或潜在收购及其顾问代理分享»]
      { required := [.«关联实际或拟议并购», .«告知受让方仅可用于政策目的»] }] (sources := [25603])

-- 匿名 · 平台可能提供匿名数据
def paragraph_29451 : Clause :=
  clause 29451 "@29451" "da88bd510e4c07c2" [
    express .provider .possibility .user [.«提供匿名数据»],
    express .provider .duty .user [.«去标识且不可识别个人»] { required := [.«对外提供匿名数据»] }]

-- 联名 · 平台对应的效果为通过链接或同域联名页提供外部入口、无控制且本政策不适用
def paragraph_29612 : Clause :=
  clause 29612 "@29612" "546700e14d44e3dd" [
    express .provider .effect .user [.«通过链接或同域联名页提供外部入口», .«无控制且本政策不适用»],
    express .user .possibility .provider [.«需提供信息»] { required := [.«注册申请第三方联名产品服务»] },
    express .user .advice .provider [.«响应前阅读相应政策»]] (needs := ["第三方及联名网站政策"])

-- 音视频 · 双方对应的效果为国际站音视频由阿里云独立收集处理
def paragraph_30622 : Clause :=
  clause 30622 "@30622" "087af9ce16bf3b11" [
    express .parties .effect .provider [.«国际站音视频由阿里云独立收集处理»],
    express .external .ban .provider [.«向国际站共享所收个人信息»] { required := [.«提供国际站音视频会议»] },
    express .user .permission .provider [.«参阅云隐私政策»]] (needs := ["阿里云视频服务隐私政策@ACVP"])

-- 期限 · 持续正当业务需要或法律要求或许可时，平台对应的效果为保留信息
def paragraph_30989 : Clause :=
  clause 30989 "@30989" "a6c55c93049ebeba" [
    express .provider .effect .user [.«保留信息»] { alternatives := [.«持续正当业务需要», .«法律要求或许可»] }]

-- 处置 · 排除持续正当业务需要时，平台应删除或匿名化信息
def paragraph_31223 : Clause :=
  clause 31223 "@31223" "14acd925eca96e3e" [
    express .provider .duty .user [.«删除或匿名化信息»] { excluded := [.«持续正当业务需要»] }]

-- 技术 · 平台可能平台或授权服务商用Cookie与信标等识别提供改进
def paragraph_31359 : Clause :=
  clause 31359 "@31359" "07dce039e28d65ba" [
    express .provider .possibility .user [.«平台或授权服务商用Cookie与信标等识别提供改进»],
    express .user .advice .provider [.«查阅Cookie政策»]] (needs := ["国际站Cookie政策@AICK"])

-- 权利 · 当地赋予相应权利且无例外时，用户可依第十四节随时行权
def paragraph_31720 : Clause :=
  clause 31720 "@31720" "6be92def33ffca7b" [
    express .user .permission .provider [.«依第十四节随时行权»] { required := [.«当地赋予相应权利且无例外»] }]

-- 申请 · 当地赋予相应权利且无例外时，用户可请求访问更正更新或要求删除
def paragraph_31958 : Clause :=
  clause 31958 "@31958" "10cce90ca5db7e50" [
    express .user .claim .provider [.«访问更正更新或要求删除»]
      { required := [.«当地赋予相应权利且无例外»] }] (sources := [31720])

-- 异议 · 当地赋予相应权利且无例外且正当利益依据时，用户可反对处理
def paragraph_32047 : Clause :=
  clause 32047 "@32047" "f04ae948050a4dea" [
    express .user .permission .provider [.«反对处理»] { required := [.«当地赋予相应权利且无例外», .«正当利益依据»] },
    express .user .permission .provider [.«反对直接营销»]
      { required := [.«当地赋予相应权利且无例外»] }] (sources := [31720])

-- 限制 · 当地赋予相应权利且无例外且符合特定情形时，用户可请求限制处理或携带信息
def paragraph_32214 : Clause :=
  clause 32214 "@32214" "d70a60eb967d54e0" [
    express .user .claim .provider [.«限制处理或携带信息»]
      { required := [.«当地赋予相应权利且无例外», .«符合特定情形»] }] (sources := [31720])

-- 营销 · 当地赋予相应权利且无例外时，用户可随时经邮件链接退订
def paragraph_32362 : Clause :=
  clause 32362 "@32362" "404b85841b938d2b" [
    express .user .permission .provider [.«随时经邮件链接退订»] { required := [.«当地赋予相应权利且无例外»] },
    express .user .advice .provider [.«其他形式经第十四节联系停收»],
    express .user .permission .provider [.«经账户链接退订»] { required := [.«已登录»] }] (sources := [31720])

-- 机构 · 欧盟用户时，双方对应的效果为意大利个人数据保护机构为主监管
def paragraph_32900 : Clause :=
  clause 32900 "@32900" "bae41f206df0088e" [
    express .parties .effect .provider [.«意大利个人数据保护机构为主监管»] { required := [.«欧盟用户»] },
    express .parties .effect .provider [.«英国信息专员办公室为相关机关»]
      { required := [.«英国用户»] }] (sources := [31720])

-- 自动 · 用户被建议参阅第二节了解画像自动决定权利
def paragraph_33137 : Clause :=
  clause 33137 "@33137" "4e2d803ef0f44c4e" [
    express .user .advice .provider [.«参阅第二节了解画像自动决定权利»]] (sources := [31720])

-- 申诉 · 收到权利请求时，平台应依法回复全部个人行权请求
def paragraph_33260 : Clause :=
  clause 33260 "@33260" "fd9ff79e49b31d8d" [
    express .provider .duty .user [.«依法回复全部个人行权请求»] { required := [.«收到权利请求»] },
    express .user .permission .provider [.«经第十四节申诉»]
      { required := [.«居住法域有申诉权», .«请求被拒»] }] (sources := [31720])

-- 重复 · 原文重复上一项，不叠加响应次数
def paragraph_33640 : Clause :=
  clause 33640 "@33640" "d96289d9bafa6e16" [
    express .provider .duty .user [.«依法回复全部个人行权请求»] { required := [.«收到权利请求»] },
    express .user .permission .provider [.«经第十四节申诉»] { required := [.«居住法域有申诉权», .«请求被拒»] }]

-- 更新 · 知悉资料变化或不准确时，用户被建议通知平台
def paragraph_34019 : Clause :=
  clause 34019 "@34019" "67bf3719db392240" [
    express .user .advice .provider [.«通知平台»] { required := [.«知悉资料变化或不准确»] }]

-- 欧英 · 地区限定的用途类别及处理依据表
def paragraph_34220 : Clause :=
  clause 34220 "@34220" "368b7b44372ed8d9" [] (reason := "地区限定的用途类别及处理依据表")

-- 不供 · 欧英用户且服务合同法定所需信息未提供时，平台可能无法提供服务或履约
def paragraph_34454 : Clause :=
  clause 34454 "@34454" "7cf54ba519960140" [
    express .provider .possibility .user [.«无法提供服务或履约»]
      { required := [.«欧英用户», .«服务合同法定所需信息未提供»] }] (sources := [34220])

-- 表头 · 欧英目的
def paragraph_34718 : Clause :=
  clause 34718 "@34718" "56bebc4dd654740d" [] (sources := [34220]) (reason := "欧英目的")

-- 表头 · 欧英类别
def paragraph_34726 : Clause :=
  clause 34726 "@34726" "569e3051aa2b2798" [] (sources := [34220]) (reason := "欧英类别")

-- 表头 · 欧英依据
def paragraph_34742 : Clause :=
  clause 34742 "@34742" "c9703937da0e28a6" [] (sources := [34220]) (reason := "欧英依据")

-- 目的 · 欧英用户时，双方对应的效果为用途含核资格建立管理账户
def paragraph_34773 : Clause :=
  clause 34773 "@34773" "c4b741f52ef40bf7" [
    express .parties .effect .provider [.«用途含核资格建立管理账户»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且核资格建立管理账户时，双方对应的效果为所列类别含联系
def paragraph_35016 : Clause :=
  clause 35016 "@35016" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«核资格建立管理账户»] }] (sources := [34726, 34773])

-- 类别 · 欧英用户且核资格建立管理账户时，双方对应的效果为所列类别含账户
def paragraph_35036 : Clause :=
  clause 35036 "@35036" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«核资格建立管理账户»] }] (sources := [34726, 34773])

-- 类别 · 欧英用户且核资格建立管理账户时，双方对应的效果为所列类别含商业
def paragraph_35056 : Clause :=
  clause 35056 "@35056" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«核资格建立管理账户»] }] (sources := [34726, 34773])

-- 类别 · 欧英用户且核资格建立管理账户时，双方对应的效果为所列类别含社媒账户
def paragraph_35077 : Clause :=
  clause 35077 "@35077" "d3b3ebbd6866bb17" [
    express .parties .effect .provider [.«所列类别含社媒账户»]
      { required := [.«欧英用户», .«核资格建立管理账户»] }] (sources := [34726, 34773])

-- 依据 · 列出本行所据规则
def paragraph_35110 : Clause :=
  clause 35110 "@35110" "4f5b592b25cfee26" [] (sources := [34742, 34773]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且核资格建立管理账户时，双方对应的效果为所列依据含订立履行终止合同
def paragraph_35169 : Clause :=
  clause 35169 "@35169" "9b1aef6ab34647fd" [
    express .parties .effect .provider [.«所列依据含订立履行终止合同»]
      { required := [.«欧英用户», .«核资格建立管理账户»] }] (sources := [35110])
    (needs := ["文列GDPR第6条"])

-- 依据 · 欧英用户且核资格建立管理账户时，双方对应的效果为所列依据含安全稳定可用正当利益
def paragraph_35296 : Clause :=
  clause 35296 "@35296" "a7c70dba3f04fafd" [
    express .parties .effect .provider [.«所列依据含安全稳定可用正当利益»]
      { required := [.«欧英用户», .«核资格建立管理账户»] }] (sources := [35110])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含订单交付付款物流仓储清关客服争议
def paragraph_35400 : Clause :=
  clause 35400 "@35400" "dbafe47221a15c15" [
    express .parties .effect .provider [.«用途含订单交付付款物流仓储清关客服争议»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含联系
def paragraph_35822 : Clause :=
  clause 35822 "@35822" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含账户
def paragraph_35842 : Clause :=
  clause 35842 "@35842" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含商业
def paragraph_35862 : Clause :=
  clause 35862 "@35862" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含交易
def paragraph_35883 : Clause :=
  clause 35883 "@35883" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含支付
def paragraph_35907 : Clause :=
  clause 35907 "@35907" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含通信
def paragraph_35927 : Clause :=
  clause 35927 "@35927" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含用户生成内容
def paragraph_35953 : Clause :=
  clause 35953 "@35953" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含设备
def paragraph_35976 : Clause :=
  clause 35976 "@35976" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含在线活动
def paragraph_35995 : Clause :=
  clause 35995 "@35995" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 类别 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列类别含位置
def paragraph_36023 : Clause :=
  clause 36023 "@36023" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [34726, 35400])

-- 依据 · 列出本行所据规则
def paragraph_36044 : Clause :=
  clause 36044 "@36044" "4f5b592b25cfee26" [] (sources := [34742, 35400]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且订单交付付款物流仓储清关客服争议时，双方对应的效果为所列依据含订立履行终止合同
def paragraph_36103 : Clause :=
  clause 36103 "@36103" "30b1016350c42794" [
    express .parties .effect .provider [.«所列依据含订立履行终止合同»]
      { required := [.«欧英用户», .«订单交付付款物流仓储清关客服争议»] }] (sources := [36044])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含沟通以完成交易结算提款评估和改进
def paragraph_36193 : Clause :=
  clause 36193 "@36193" "d7457f5d64183cd6" [
    express .parties .effect .provider [.«用途含沟通以完成交易结算提款评估和改进»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含联系
def paragraph_36568 : Clause :=
  clause 36568 "@36568" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含账户
def paragraph_36588 : Clause :=
  clause 36588 "@36588" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含交易
def paragraph_36608 : Clause :=
  clause 36608 "@36608" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含支付
def paragraph_36632 : Clause :=
  clause 36632 "@36632" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含设备
def paragraph_36652 : Clause :=
  clause 36652 "@36652" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含位置
def paragraph_36671 : Clause :=
  clause 36671 "@36671" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含通信
def paragraph_36692 : Clause :=
  clause 36692 "@36692" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 类别 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列类别含在线活动
def paragraph_36718 : Clause :=
  clause 36718 "@36718" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [34726, 36193])

-- 依据 · 列出本行所据规则
def paragraph_36746 : Clause :=
  clause 36746 "@36746" "4f5b592b25cfee26" [] (sources := [34742, 36193]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且沟通以完成交易结算提款评估和改进时，双方对应的效果为所列依据含订立履行终止合同
def paragraph_36805 : Clause :=
  clause 36805 "@36805" "30b1016350c42794" [
    express .parties .effect .provider [.«所列依据含订立履行终止合同»]
      { required := [.«欧英用户», .«沟通以完成交易结算提款评估和改进»] }] (sources := [36746])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含使用照片视频等响应改进语音图像相机服务
def paragraph_36895 : Clause :=
  clause 36895 "@36895" "908e331d67846aae" [
    express .parties .effect .provider [.«用途含使用照片视频等响应改进语音图像相机服务»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含联系
def paragraph_37262 : Clause :=
  clause 37262 "@37262" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [34726, 36895])

-- 类别 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含用户生成内容
def paragraph_37282 : Clause :=
  clause 37282 "@37282" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [34726, 36895])

-- 类别 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含通信
def paragraph_37305 : Clause :=
  clause 37305 "@37305" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [34726, 36895])

-- 类别 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列类别含设备
def paragraph_37331 : Clause :=
  clause 37331 "@37331" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [34726, 36895])

-- 依据 · 列出本行所据规则
def paragraph_37350 : Clause :=
  clause 37350 "@37350" "4f5b592b25cfee26" [] (sources := [34742, 36895]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列依据含订立履行终止合同
def paragraph_37409 : Clause :=
  clause 37409 "@37409" "30b1016350c42794" [
    express .parties .effect .provider [.«所列依据含订立履行终止合同»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [37350])
    (needs := ["文列GDPR第6条"])

-- 依据 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列依据含改进服务正当利益
def paragraph_37499 : Clause :=
  clause 37499 "@37499" "f5b35273d60f2919" [
    express .parties .effect .provider [.«所列依据含改进服务正当利益»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [37350])
    (needs := ["文列GDPR第6条"])

-- 依据 · 欧英用户且使用照片视频等响应改进语音图像相机服务时，双方对应的效果为所列依据含同意
def paragraph_37605 : Clause :=
  clause 37605 "@37605" "665c843b9ebebd14" [
    express .parties .effect .provider [.«所列依据含同意»]
      { required := [.«欧英用户», .«使用照片视频等响应改进语音图像相机服务»] }] (sources := [37350])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含推荐偏好与个性化
def paragraph_37640 : Clause :=
  clause 37640 "@37640" "8163b068eea46db6" [
    express .parties .effect .provider [.«用途含推荐偏好与个性化»] { required := [.«欧英用户»] },
    express .provider .effect .user [.«共享最近浏览详情使卖家及关联方服务商联系»]
      { required := [.«欧英用户», .«买家»],
        excluded := [.«选择不共享最近浏览»] },
    express .user .permission .provider [.«买家隐私设置拒绝共享最近浏览»]
      { required := [.«欧英用户», .«买家»] }] (sources := [34718])

-- 类别 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列类别含联系
def paragraph_38217 : Clause :=
  clause 38217 "@38217" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [34726, 37640])

-- 类别 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列类别含商业
def paragraph_38237 : Clause :=
  clause 38237 "@38237" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [34726, 37640])

-- 类别 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列类别含交易
def paragraph_38258 : Clause :=
  clause 38258 "@38258" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [34726, 37640])

-- 类别 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列类别含在线活动
def paragraph_38282 : Clause :=
  clause 38282 "@38282" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [34726, 37640])

-- 类别 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列类别含营销广告
def paragraph_38310 : Clause :=
  clause 38310 "@38310" "3c8cc1b98909c2be" [
    express .parties .effect .provider [.«所列类别含营销广告»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [34726, 37640])

-- 类别 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列类别含位置
def paragraph_38348 : Clause :=
  clause 38348 "@38348" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [34726, 37640])

-- 依据 · 列出本行所据规则
def paragraph_38369 : Clause :=
  clause 38369 "@38369" "4f5b592b25cfee26" [] (sources := [34742, 37640]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列依据含同意
def paragraph_38428 : Clause :=
  clause 38428 "@38428" "665c843b9ebebd14" [
    express .parties .effect .provider [.«所列依据含同意»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [38369])
    (needs := ["文列GDPR第6条"])

-- 依据 · 欧英用户且推荐偏好与个性化时，双方对应的效果为所列依据含提供推荐正当利益
def paragraph_38463 : Clause :=
  clause 38463 "@38463" "9ae77c35662bd9cf" [
    express .parties .effect .provider [.«所列依据含提供推荐正当利益»]
      { required := [.«欧英用户», .«推荐偏好与个性化»] }] (sources := [38369])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含按使用浏览订单定向营销广告
def paragraph_38538 : Clause :=
  clause 38538 "@38538" "d429121140e2eb00" [
    express .parties .effect .provider [.«用途含按使用浏览订单定向营销广告»] { required := [.«欧英用户»] },
    express .provider .possibility .user [.«利用Cookie提供兴趣广告»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列类别含联系
def paragraph_39005 : Clause :=
  clause 39005 "@39005" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [34726, 38538])

-- 类别 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列类别含商业
def paragraph_39025 : Clause :=
  clause 39025 "@39025" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [34726, 38538])

-- 类别 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列类别含交易
def paragraph_39046 : Clause :=
  clause 39046 "@39046" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [34726, 38538])

-- 类别 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列类别含在线活动
def paragraph_39070 : Clause :=
  clause 39070 "@39070" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [34726, 38538])

-- 类别 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列类别含营销广告
def paragraph_39098 : Clause :=
  clause 39098 "@39098" "3c8cc1b98909c2be" [
    express .parties .effect .provider [.«所列类别含营销广告»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [34726, 38538])

-- 类别 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列类别含位置
def paragraph_39136 : Clause :=
  clause 39136 "@39136" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [34726, 38538])

-- 依据 · 列出本行所据规则
def paragraph_39157 : Clause :=
  clause 39157 "@39157" "4f5b592b25cfee26" [] (sources := [34742, 38538]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列依据含同意
def paragraph_39216 : Clause :=
  clause 39216 "@39216" "665c843b9ebebd14" [
    express .parties .effect .provider [.«所列依据含同意»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [39157])
    (needs := ["文列GDPR第6条"])

-- 依据 · 欧英用户且按使用浏览订单定向营销广告时，双方对应的效果为所列依据含提供推荐正当利益
def paragraph_39251 : Clause :=
  clause 39251 "@39251" "9ae77c35662bd9cf" [
    express .parties .effect .provider [.«所列依据含提供推荐正当利益»]
      { required := [.«欧英用户», .«按使用浏览订单定向营销广告»] }] (sources := [39157])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含研究统计改进布局服务含匿名机器学习
def paragraph_39326 : Clause :=
  clause 39326 "@39326" "e1de13a0fa70bc53" [
    express .parties .effect .provider [.«用途含研究统计改进布局服务含匿名机器学习»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含联系
def paragraph_39661 : Clause :=
  clause 39661 "@39661" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含账户
def paragraph_39681 : Clause :=
  clause 39681 "@39681" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含商业
def paragraph_39701 : Clause :=
  clause 39701 "@39701" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含设备
def paragraph_39722 : Clause :=
  clause 39722 "@39722" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含位置
def paragraph_39741 : Clause :=
  clause 39741 "@39741" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含在线活动
def paragraph_39762 : Clause :=
  clause 39762 "@39762" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含用户生成内容
def paragraph_39790 : Clause :=
  clause 39790 "@39790" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 类别 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列类别含社媒账户
def paragraph_39813 : Clause :=
  clause 39813 "@39813" "d3b3ebbd6866bb17" [
    express .parties .effect .provider [.«所列类别含社媒账户»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [34726, 39326])

-- 依据 · 列出本行所据规则
def paragraph_39846 : Clause :=
  clause 39846 "@39846" "4f5b592b25cfee26" [] (sources := [34742, 39326]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且研究统计改进布局服务含匿名机器学习时，双方对应的效果为所列依据含改进内容布局正当利益
def paragraph_39905 : Clause :=
  clause 39905 "@39905" "c20dd9a76b405ff3" [
    express .parties .effect .provider [.«所列依据含改进内容布局正当利益»]
      { required := [.«欧英用户», .«研究统计改进布局服务含匿名机器学习»] }] (sources := [39846])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含检测预防欺诈滥用和保护安全
def paragraph_40004 : Clause :=
  clause 40004 "@40004" "17b48195259262e4" [
    express .parties .effect .provider [.«用途含检测预防欺诈滥用和保护安全»] { required := [.«欧英用户»] },
    express .provider .possibility .user [.«评分评估管理信贷风险»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含联系
def paragraph_40247 : Clause :=
  clause 40247 "@40247" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含账户
def paragraph_40267 : Clause :=
  clause 40267 "@40267" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含商业
def paragraph_40287 : Clause :=
  clause 40287 "@40287" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含交易
def paragraph_40308 : Clause :=
  clause 40308 "@40308" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含支付
def paragraph_40332 : Clause :=
  clause 40332 "@40332" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含通信
def paragraph_40352 : Clause :=
  clause 40352 "@40352" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含用户生成内容
def paragraph_40378 : Clause :=
  clause 40378 "@40378" "b74f10a2d8a3c96d" [
    express .parties .effect .provider [.«所列类别含用户生成内容»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含设备
def paragraph_40401 : Clause :=
  clause 40401 "@40401" "ddbd18d24e6e09e1" [
    express .parties .effect .provider [.«所列类别含设备»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 类别 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列类别含位置
def paragraph_40420 : Clause :=
  clause 40420 "@40420" "19fcce3ad8819f5a" [
    express .parties .effect .provider [.«所列类别含位置»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [34726, 40004])

-- 依据 · 列出本行所据规则
def paragraph_40441 : Clause :=
  clause 40441 "@40441" "4f5b592b25cfee26" [] (sources := [34742, 40004]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且检测预防欺诈滥用和保护安全时，双方对应的效果为所列依据含防欺诈评信贷正当利益
def paragraph_40500 : Clause :=
  clause 40500 "@40500" "5c3e820072ab600c" [
    express .parties .effect .provider [.«所列依据含防欺诈评信贷正当利益»]
      { required := [.«欧英用户», .«检测预防欺诈滥用和保护安全»] }] (sources := [40441])
    (needs := ["文列GDPR第6条"])

-- 目的 · 欧英用户时，双方对应的效果为用途含守法含身份安全识客反洗钱审查
def paragraph_40635 : Clause :=
  clause 40635 "@40635" "54f1e5889aa9d359" [
    express .parties .effect .provider [.«用途含守法含身份安全识客反洗钱审查»]
      { required := [.«欧英用户»] }] (sources := [34718])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含联系
def paragraph_40942 : Clause :=
  clause 40942 "@40942" "7aa85348022f61c9" [
    express .parties .effect .provider [.«所列类别含联系»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含账户
def paragraph_40962 : Clause :=
  clause 40962 "@40962" "74ecd5511d0b28f2" [
    express .parties .effect .provider [.«所列类别含账户»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含商业
def paragraph_40982 : Clause :=
  clause 40982 "@40982" "a4ef64742358738a" [
    express .parties .effect .provider [.«所列类别含商业»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含通信
def paragraph_41003 : Clause :=
  clause 41003 "@41003" "4d1f92172afc7b96" [
    express .parties .effect .provider [.«所列类别含通信»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含交易
def paragraph_41029 : Clause :=
  clause 41029 "@41029" "59707ec8276cfb81" [
    express .parties .effect .provider [.«所列类别含交易»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含支付
def paragraph_41053 : Clause :=
  clause 41053 "@41053" "e8a21ac64e5d3723" [
    express .parties .effect .provider [.«所列类别含支付»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 类别 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列类别含在线活动
def paragraph_41073 : Clause :=
  clause 41073 "@41073" "38047ff59da475f1" [
    express .parties .effect .provider [.«所列类别含在线活动»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [34726, 40635])

-- 依据 · 列出本行所据规则
def paragraph_41101 : Clause :=
  clause 41101 "@41101" "4f5b592b25cfee26" [] (sources := [34742, 40635]) (reason := "列出本行所据规则")

-- 依据 · 欧英用户且守法含身份安全识客反洗钱审查时，双方对应的效果为所列依据含法定义务
def paragraph_41160 : Clause :=
  clause 41160 "@41160" "282b96b138d0d902" [
    express .parties .effect .provider [.«所列依据含法定义务»]
      { required := [.«欧英用户», .«守法含身份安全识客反洗钱审查»] }] (sources := [41101])
    (needs := ["文列GDPR第6条"])

-- 自动 · 欧英补充节的自动决定与画像
def paragraph_41216 : Clause :=
  clause 41216 "@41216" "409a2e688be5e247" [] (sources := [34220]) (reason := "欧英补充节的自动决定与画像")

-- 限制 · 欧英用户，排除合同订立履行必要或法律授权或用户明示同意时，平台不得纯自动重大决定
def paragraph_41256 : Clause :=
  clause 41256 "@41256" "61bde445520e7367" [
    express .provider .ban .user [.«纯自动重大决定»]
      { required := [.«欧英用户»],
        excluded := [.«合同订立履行必要», .«法律授权», .«用户明示同意»] },
    express .provider .ban .user [.«特殊类别用于自动决定»] { required := [.«欧英用户»] },
    express .user .claim .provider [.«人工介入陈述质疑»]
      { required := [.«欧英用户», .«纯自动决定», .«法律或类似重大影响»] }] (sources := [41216])

-- 说明 · 欧英用户，依法要求提供或订立合同要求提供时，平台应说明目的强制性与缺失可能后果
def paragraph_41804 : Clause :=
  clause 41804 "@41804" "0a96bcb8a2fa21da" [
    express .provider .duty .user [.«说明目的强制性与缺失可能后果»]
      { required := [.«欧英用户»],
        alternatives := [.«依法要求提供», .«订立合同要求提供»] },
    express .user .possibility .provider [.«需提供信息才能用全部功能»] { required := [.«欧英用户»] }]

-- 衡量 · 欧英用户且正当利益依据时，平台对应的效果为声明已作利益衡量
def paragraph_42380 : Clause :=
  clause 42380 "@42380" "685976da9674eedb" [
    express .provider .effect .user [.«声明已作利益衡量»] { required := [.«欧英用户», .«正当利益依据»] }]

-- 询问 · 欧英用户时，用户被建议经第十四节联系咨询依据
def paragraph_42596 : Clause :=
  clause 42596 "@42596" "cc8133e7a61bff77" [
    express .user .advice .provider [.«经第十四节联系咨询依据»] { required := [.«欧英用户»] }]

-- 美国 · 用户位于美国时，平台应在美国存储用户所供信息按本文处理
def paragraph_42863 : Clause :=
  clause 42863 "@42863" "0bdc7ca834ace9f6" [
    express .provider .duty .user [.«在美国存储用户所供信息按本文处理»] { required := [.«用户位于美国»] },
    express .user .advice .provider [.«阅读美国附录»]
      { required := [.«美国居民»] }]
    (needs := ["美国居民补充条款@AIUS"])

-- 卖家 · 美国用户且买家时，双方对应的效果为卖家也是本人购物沟通信息的控制者
def paragraph_43215 : Clause :=
  clause 43215 "@43215" "8a3723ec0d808a5d" [
    express .parties .effect .provider [.«卖家也是本人购物沟通信息的控制者»] { required := [.«美国用户», .«买家»] },
    express .user .advice .provider [.«查阅卖家政策»]
      { required := [.«美国用户», .«买家»] }]
    (needs := ["卖家政策"])

-- 自动 · 美国专节中的自动决定技术
def paragraph_43520 : Clause :=
  clause 43520 "@43520" "3a3f24c64d60353c" [] (reason := "美国专节中的自动决定技术")

-- 事前 · 美国用户且拟用自动技术作重大决定且适用州法要求时，平台应使用技术作重大决定前通知
def paragraph_43559 : Clause :=
  clause 43559 "@43559" "1bf294f9da533e3b" [
    express .provider .duty .user [.«使用技术作重大决定前通知»]
      { required := [.«美国用户», .«拟用自动技术作重大决定», .«适用州法要求»] },
    express .user .permission .provider [.«经保护邮箱行使相关权利»]
      { required := [.«美国用户»] }] (sources := [43520])

-- 巴西 · 在巴西时，平台应新加坡存储所供信息
def paragraph_43930 : Clause :=
  clause 43930 "@43930" "1921a95eac23dc72" [
    express .provider .duty .user [.«新加坡存储所供信息»] { required := [.«在巴西»] },
    express .parties .effect .provider [.«卖家也是本人购物沟通信息的控制者»] { required := [.«在巴西», .«买家»] },
    express .user .advice .provider [.«查阅卖家政策»] { required := [.«在巴西», .«买家»] }]

-- 依据 · 巴西附加依据
def paragraph_44350 : Clause :=
  clause 44350 "@44350" "52caf2046d42ec7e" [] (sources := [43930]) (reason := "巴西附加依据")

-- 处理 · 下列为可能基础
def paragraph_44382 : Clause :=
  clause 44382 "@44382" "6104e17d7477ead3" [] (sources := [44350]) (reason := "下列为可能基础")

-- 合同 · 在巴西且履约必要时，平台可能为新加坡电商及关联方履约验证处理
def paragraph_44497 : Clause :=
  clause 44497 "@44497" "00b17e947136dcd0" [
    express .provider .possibility .user [.«为新加坡电商及关联方履约验证处理»]
      { required := [.«在巴西», .«履约必要»] }] (sources := [44382])

-- 同意 · 在巴西且事先同意时，平台可能为已告知目的处理
def paragraph_44796 : Clause :=
  clause 44796 "@44796" "ce67c91d3c42c2a7" [
    express .provider .possibility .user [.«为已告知目的处理»] { required := [.«在巴西», .«事先同意»] },
    express .user .permission .provider [.«随时撤回同意»] { required := [.«在巴西»] },
    express .provider .duty .user [.«停止该目的处理»]
      { required := [.«在巴西», .«已撤回同意»] }] (sources := [44382])

-- 法定 · 在巴西且守法必要时，平台可能为会计执法强制要求等处理
def paragraph_45029 : Clause :=
  clause 45029 "@45029" "4a2304ce7f9f0b3b" [
    express .provider .possibility .user [.«为会计执法强制要求等处理»]
      { required := [.«在巴西», .«守法必要»] }] (sources := [44382])

-- 正当 · 在巴西且正当利益必要，排除用户权益更优先时，平台可能为防欺诈滥用等保护安全处理
def paragraph_45223 : Clause :=
  clause 45223 "@45223" "10ebc37d0d03b056" [
    express .provider .possibility .user [.«为防欺诈滥用等保护安全处理»]
      { required := [.«在巴西», .«正当利益必要»],
        excluded := [.«用户权益更优先»] }] (sources := [44382])

-- 行权 · 在巴西且行权必要时，平台可能依诉讼行政仲裁正常行权需要处理
def paragraph_45443 : Clause :=
  clause 45443 "@45443" "a7cfcfe16d6a776d" [
    express .provider .possibility .user [.«依诉讼行政仲裁正常行权需要处理»]
      { required := [.«在巴西», .«行权必要»] }] (sources := [44382])

-- 信用 · 在巴西且信用保护必要时，平台可能依信用保护需要处理
def paragraph_45542 : Clause :=
  clause 45542 "@45542" "3482a560d88f056a" [
    express .provider .possibility .user [.«依信用保护需要处理»]
      { required := [.«在巴西», .«信用保护必要»] }] (sources := [44382])

-- 利益 · 在巴西且正当利益依据时，平台对应的效果为通常为运营沟通改进营销安全反欺诈等
def paragraph_45579 : Clause :=
  clause 45579 "@45579" "b0ecfdfeaa3fa628" [
    express .provider .effect .user [.«通常为运营沟通改进营销安全反欺诈等»] { required := [.«在巴西», .«正当利益依据»] },
    express .provider .duty .user [.«适时明确说明»] { required := [.«在巴西», .«其他正当利益», .«适合说明»] }]

-- 说明 · 在巴西，依法要求提供或订立合同要求提供时，平台应说明目的强制性与缺失可能后果
def paragraph_46302 : Clause :=
  clause 46302 "@46302" "0a96bcb8a2fa21da" [
    express .provider .duty .user [.«说明目的强制性与缺失可能后果»]
      { required := [.«在巴西»],
        alternatives := [.«依法要求提供», .«订立合同要求提供»] },
    express .user .possibility .provider [.«需提供信息才能用全部功能»] { required := [.«在巴西»] }]

-- 联系 · 列巴西保护负责人姓名及咨询路径
def paragraph_46878 : Clause :=
  clause 46878 "@46878" "26830f11d65423b4" [
    express .user .advice .provider [.«经第十四节询问依据»] { required := [.«在巴西»] }]

-- 权利 · 巴西用户另列
def paragraph_47168 : Clause :=
  clause 47168 "@47168" "fb08350beb0e5723" [] (sources := [43930]) (reason := "巴西用户另列")

-- 补充 · 第六节外的权利
def paragraph_47180 : Clause :=
  clause 47180 "@47180" "2f59f31b6c8829b3" [] (sources := [47168]) (needs := ["巴西通用数据保护法"]) (reason := "第六节外的权利")

-- 复核 · 在巴西且纯自动处理可能影响利益且符合特定情形时，用户可请求要求复核
def paragraph_47394 : Clause :=
  clause 47394 "@47394" "ee382370ab55859e" [
    express .user .claim .provider [.«要求复核»]
      { required := [.«在巴西», .«纯自动处理可能影响利益», .«符合特定情形»] }] (sources := [47180])

-- 共享 · 在巴西时，用户可请求要求说明共享对象
def paragraph_47632 : Clause :=
  clause 47632 "@47632" "fbbc71441555344e" [
    express .user .claim .provider [.«要求说明共享对象»] { required := [.«在巴西»] }] (sources := [47180])

-- 匿名 · 在巴西且符合特定情形时，用户可请求请求匿名化
def paragraph_47726 : Clause :=
  clause 47726 "@47726" "99dcb5c9adce28f6" [
    express .user .claim .provider [.«请求匿名化»]
      { required := [.«在巴西», .«符合特定情形»] }] (sources := [47180])

-- 同意 · 在巴西且处理需同意时，用户可请求获取拒绝同意的可能性与后果清晰完整信息
def paragraph_47817 : Clause :=
  clause 47817 "@47817" "3926ba5dafa5ae98" [
    express .user .claim .provider [.«获取拒绝同意的可能性与后果清晰完整信息»]
      { required := [.«在巴西», .«处理需同意»] }] (sources := [47180])

-- 全球 · 全球运营的存储和访问安排
def paragraph_48046 : Clause :=
  clause 48046 "@48046" "300154190d27a3c7" [] (reason := "全球运营的存储和访问安排")

-- 地点 · 第二节资料按所在地存储
def paragraph_48080 : Clause :=
  clause 48080 "@48080" "822298832a1ca5a8" [] (sources := [48046]) (reason := "第二节资料按所在地存储")

-- 大陆 · 与注册地分开读取
def paragraph_48218 : Clause :=
  clause 48218 "@48218" "b6f4305a9a5da193" [
    express .provider .effect .user [.«中国服务器存储»] { required := [.«用户位于大陆»] }] (sources := [48080])

-- 欧洲 · 用户位于欧盟欧洲经济区或瑞士时，平台对应的效果为德国服务器存储
def paragraph_48263 : Clause :=
  clause 48263 "@48263" "2e2b449c33bc9b5d" [
    express .provider .effect .user [.«德国服务器存储»]
      { required := [.«用户位于欧盟欧洲经济区或瑞士»] }] (sources := [48080])

-- 英美 · 用户位于美国或用户位于英国加拿大澳大利亚或新西兰时，平台对应的效果为美国服务器存储
def paragraph_48354 : Clause :=
  clause 48354 "@48354" "e9c2d8335523ff5e" [
    express .provider .effect .user [.«美国服务器存储»]
      { alternatives := [.«用户位于美国», .«用户位于英国加拿大澳大利亚或新西兰»] }] (sources := [48080])

-- 其他 · 排除用户位于大陆或用户位于欧盟欧洲经济区或瑞士或用户位于美国或用户位于英国加拿大澳大利亚或新西兰时，平台对应的效果为新加坡或德国存储
def paragraph_48465 : Clause :=
  clause 48465 "@48465" "ccd8d8318cca8528" [
    express .provider .effect .user [.«新加坡或德国存储»]
      { excluded := [.«用户位于大陆», .«用户位于欧盟欧洲经济区或瑞士», .«用户位于美国», .«用户位于英国加拿大澳大利亚或新西兰»] }] (sources := [48080])

-- 远程 · 重要功能必要且严格安全控制及授权审批时，平台对应的效果为对大陆与新加坡部分集团实体开放有限远程访问
def paragraph_48526 : Clause :=
  clause 48526 "@48526" "86a8a28cffba6f57" [
    express .provider .effect .user [.«对大陆与新加坡部分集团实体开放有限远程访问»]
      { required := [.«重要功能必要», .«严格安全控制及授权审批»] }]

-- 分享 · 平台对应的效果为依第三节向其他用户合作服务商等共享
def paragraph_48901 : Clause :=
  clause 48901 "@48901" "045c9b6ab9e3a2e8" [
    express .provider .effect .user [.«依第三节向其他用户合作服务商等共享»],
    express .external .possibility .provider [.«接收方可在居住国外»] { required := [.«欧洲适用区用户»] }]

-- 保护 · 处理相关信息时，平台应要求相关实体承诺遵守隐私法并实施安全措施
def paragraph_49275 : Clause :=
  clause 49275 "@49275" "f8037870f7a638a4" [
    express .provider .duty .user [.«要求相关实体承诺遵守隐私法并实施安全措施»] { required := [.«处理相关信息»] }]

-- 保障 · 转出欧盟欧洲经济区瑞士英国时，平台应保证适当保护水平
def paragraph_49504 : Clause :=
  clause 49504 "@49504" "1497e98838d86073" [
    express .provider .duty .user [.«保证适当保护水平»] { required := [.«转出欧盟欧洲经济区瑞士英国»] }]

-- 充分 · 转出欧盟欧洲经济区瑞士英国且获充分性决定时，平台对应的效果为依充分性决定传输
def paragraph_49721 : Clause :=
  clause 49721 "@49721" "89ffa4375bfd3aa4" [
    express .provider .effect .user [.«依充分性决定传输»]
      { required := [.«转出欧盟欧洲经济区瑞士英国», .«获充分性决定»] }] (sources := [49504])
    (needs := ["文列GDPR第45条"])

-- 必要 · 转出欧盟欧洲经济区瑞士英国且购物交付或处理订单必要，排除获充分性决定时，平台对应的效果为向其他用户或履约方传输交易支付信息
def paragraph_50103 : Clause :=
  clause 50103 "@50103" "56960d3c215c02f8" [
    express .provider .effect .user [.«向其他用户或履约方传输交易支付信息»]
      { required := [.«转出欧盟欧洲经济区瑞士英国», .«购物交付或处理订单必要»],
        excluded := [.«获充分性决定»] }] (sources := [49504])
    (needs := ["文列GDPR第49条"])

-- 标准 · 转出欧盟欧洲经济区瑞士英国，排除获充分性决定时，平台对应的效果为依标准合同条款及等价机制向所列集团关联和第三方传输
def paragraph_50563 : Clause :=
  clause 50563 "@50563" "e6e0941724257c1a" [
    express .provider .effect .user [.«依标准合同条款及等价机制向所列集团关联和第三方传输»]
      { required := [.«转出欧盟欧洲经济区瑞士英国»],
        excluded := [.«获充分性决定»] }] (sources := [49504])
    (needs := ["文列GDPR第46条"])

-- 副本 · 相关欧洲传输时，用户被建议经保护邮箱索取充分性决定或标准条款副本
def paragraph_51143 : Clause :=
  clause 51143 "@51143" "61ce609a493ca17b" [
    express .user .advice .provider [.«经保护邮箱索取充分性决定或标准条款副本»]
      { required := [.«相关欧洲传输»] }] (sources := [49504])

-- 评估 · 相关欧洲传输时，平台对应的效果为定期评估接收地制度及补充措施需要
def paragraph_51273 : Clause :=
  clause 51273 "@51273" "8def4aace16a7529" [
    express .provider .effect .user [.«定期评估接收地制度及补充措施需要»]
      { required := [.«相关欧洲传输»] }] (sources := [49504])

-- 买家 · 买家且可访问中国用户个人信息时，用户应遵守网站用户数据处理条款
def paragraph_51669 : Clause :=
  clause 51669 "@51669" "b1f90e580bb73400" [
    express .user .duty .provider [.«遵守网站用户数据处理条款»]
      { required := [.«买家», .«可访问中国用户个人信息»] }]
    (needs := ["国际站网站用户数据处理条款"])

-- 年龄 · 平台对应的效果为平台面向成人无意明知向未满十八收集索取
def paragraph_51876 : Clause :=
  clause 51876 "@51876" "585d4f1d8e256b6f" [
    express .provider .effect .user [.«平台面向成人无意明知向未满十八收集索取»]]

-- 删除 · 平台对应的效果为无意向未成年人出售
def paragraph_52076 : Clause :=
  clause 52076 "@52076" "1bb263a7f64e4e91" [
    express .provider .effect .user [.«无意向未成年人出售»],
    express .guardian .advice .provider [.«联系保护邮箱删除»] { required := [.«未成年人未经监护同意提供信息»] }]

-- 安全 · 平台对应的效果为技术组织措施防止未授权访问维护准确正确使用
def paragraph_52356 : Clause :=
  clause 52356 "@52356" "d6aff7349690fcf7" [
    express .provider .effect .user [.«技术组织措施防止未授权访问维护准确正确使用»]]

-- 密码 · 注册用户时，用户可经账户查看编辑部分资料
def paragraph_52551 : Clause :=
  clause 52551 "@52551" "49f090cb9aa9995e" [
    express .user .permission .provider [.«经账户查看编辑部分资料»] { required := [.«注册用户»] },
    express .user .duty .provider [.«保护密码»] { required := [.«注册用户»] },
    express .user .ban .provider [.«泄露密码»] { required := [.«注册用户»] },
    express .provider .ban .user [.«未经请求来电邮件索要密码»],
    express .user .advice .provider [.«不保存登录凭据»] { required := [.«共用电脑»] },
    express .user .advice .provider [.«结束退出关浏览器»]]

-- 网络 · 平台声明免于承担传输信息绝对安全保证
def paragraph_53161 : Clause :=
  clause 53161 "@53161" "b306643ad4ac36af" [
    express .provider .disclaimer .user [.«传输信息绝对安全保证»],
    express .user .liability .provider [.«自担传输风险»] { required := [.«传输信息»] }]

-- 修订 · 平台有权随时修订
def paragraph_53523 : Clause :=
  clause 53523 "@53523" "3acca8fc130bf8a4" [
    express .provider .power .user [.«随时修订»],
    express .provider .duty .user [.«按重要性适当通知并平台公示»] { required := [.«更新隐私政策»] },
    express .provider .duty .user [.«取得同意»] { required := [.«重大变更», .«降低既往信息保护»] },
    express .parties .effect .provider [.«站内公布即生效»],
    express .user .permission .provider [.«页首查看更新日期»]]

-- 联系 · 已登录时，用户可经账户链接行权
def paragraph_54315 : Clause :=
  clause 54315 "@54315" "a371e420dbe4c609" [
    express .user .permission .provider [.«经账户链接行权»] { required := [.«已登录»] },
    express .user .permission .provider [.«经指定邮箱联系保护负责人»]]

-- 表头 · 地区
def paragraph_54680 : Clause :=
  clause 54680 "@54680" "20c34973e50a3619" [] (reason := "地区")

-- 表头 · 代表
def paragraph_54694 : Clause :=
  clause 54694 "@54694" "06a2cababa40e4e1" [] (reason := "代表")

-- 表头 · 地址
def paragraph_54709 : Clause :=
  clause 54709 "@54709" "16e16d53dd2eeb20" [] (reason := "地址")

-- 表头 · 联系方式
def paragraph_54717 : Clause :=
  clause 54717 "@54717" "bb99ba94b01ece99" [] (reason := "联系方式")

-- 地区 · 韩国代表资料，表项不推翻注册地排除
def paragraph_54733 : Clause :=
  clause 54733 "@54733" "03dfcd881ba64acd" [] (sources := [54680]) (reason := "韩国代表资料，表项不推翻注册地排除")

-- 代表 · 韩国代表项时，双方对应的效果为代表为韩国电商公司
def paragraph_54739 : Clause :=
  clause 54739 "@54739" "669d122b97518b89" [
    express .parties .effect .provider [.«代表为韩国电商公司»]
      { required := [.«韩国代表项»] }] (sources := [54694, 54733])

-- 代表 · 此处明列韩国代表姓名
def paragraph_54798 : Clause :=
  clause 54798 "@54798" "43713d44faa4672b" [] (sources := [54739]) (reason := "此处明列韩国代表姓名")

-- 地址 · 韩国首尔
def paragraph_54825 : Clause :=
  clause 54825 "@54825" "db4f6f2914c86352" [] (sources := [54709, 54733]) (reason := "韩国首尔")

-- 联系 · 提供韩国联系电话
def paragraph_54933 : Clause :=
  clause 54933 "@54933" "b91aad986a407521" [] (sources := [54717, 54733]) (reason := "提供韩国联系电话")

-- 联系 · 提供韩国联系人邮箱
def paragraph_54964 : Clause :=
  clause 54964 "@54964" "7c89f123e7946d2e" [] (sources := [54717, 54733]) (reason := "提供韩国联系人邮箱")

-- 地区 · 土耳其
def paragraph_55010 : Clause :=
  clause 55010 "@55010" "2c72739cc32fb150" [] (sources := [54680]) (reason := "土耳其")

-- 代表 · 土耳其KST一家咨询公司
def paragraph_55018 : Clause :=
  clause 55018 "@55018" "1add447214061d66" [] (sources := [54694, 55010]) (reason := "土耳其KST一家咨询公司")

-- 地址 · 伊斯坦布尔
def paragraph_55061 : Clause :=
  clause 55061 "@55061" "f01c80ec79c9ed3c" [] (sources := [54709, 55010]) (reason := "伊斯坦布尔")

-- 联系 · 提供土耳其联系邮箱
def paragraph_55132 : Clause :=
  clause 55132 "@55132" "5fb9fade067917e6" [] (sources := [54717, 55010]) (reason := "提供土耳其联系邮箱")

-- 地区 · 英国
def paragraph_55158 : Clause :=
  clause 55158 "@55158" "7a03bb3d047c4898" [] (sources := [54680]) (reason := "英国")

-- 代表 · 英国阿里电商公司
def paragraph_55161 : Clause :=
  clause 55161 "@55161" "978259b8a4594fcd" [] (sources := [54694, 55158]) (reason := "英国阿里电商公司")

-- 地址 · 伦敦
def paragraph_55193 : Clause :=
  clause 55193 "@55193" "402d9843b66f5239" [] (sources := [54709, 55158]) (reason := "伦敦")

-- 联系 · 提供集团服务域名下保护邮箱
def paragraph_55269 : Clause :=
  clause 55269 "@55269" "4f1d38f9382789ee" [] (sources := [54717, 55158]) (reason := "提供集团服务域名下保护邮箱")

-- 地区 · 泰国
def paragraph_55312 : Clause :=
  clause 55312 "@55312" "1aef140f5fd1ace1" [] (sources := [54680]) (reason := "泰国")

-- 代表 · 泰国All in One Supply公司
def paragraph_55321 : Clause :=
  clause 55321 "@55321" "db9cfd5ad4aecf6a" [] (sources := [54694, 55312]) (reason := "泰国All in One Supply公司")

-- 地址 · 曼谷，表中未另见该行独立联系方式
def paragraph_55358 : Clause :=
  clause 55358 "@55358" "c206fc891ca0230a" [] (sources := [54709, 55312]) (reason := "曼谷，表中未另见该行独立联系方式")

-- 地区 · 塞尔维亚
def paragraph_55460 : Clause :=
  clause 55460 "@55460" "df6547c491f3ea39" [] (sources := [54680]) (reason := "塞尔维亚")

-- 代表 · 塞尔维亚Karanović及合伙人
def paragraph_55467 : Clause :=
  clause 55467 "@55467" "7176773640d47b6f" [] (sources := [54694, 55460]) (reason := "塞尔维亚Karanović及合伙人")

-- 地址 · 贝尔格莱德
def paragraph_55503 : Clause :=
  clause 55503 "@55503" "a6d84818e5d1552e" [] (sources := [54709, 55460]) (reason := "贝尔格莱德")

-- 联系 · 当地代表联系邮箱
def paragraph_55551 : Clause :=
  clause 55551 "@55551" "07af35ccaff0d8cb" [] (sources := [54717, 55460]) (reason := "当地代表联系邮箱")

-- 地区 · 瑞士
def paragraph_55602 : Clause :=
  clause 55602 "@55602" "94c3bddb8db8900b" [] (sources := [54680]) (reason := "瑞士")

-- 代表 · 瑞士Valfor律所
def paragraph_55608 : Clause :=
  clause 55608 "@55608" "ce6367a4263fc468" [] (sources := [54694, 55602]) (reason := "瑞士Valfor律所")

-- 地址 · 苏黎世
def paragraph_55634 : Clause :=
  clause 55634 "@55634" "3441e6bae1e6ddfb" [] (sources := [54709, 55602]) (reason := "苏黎世")

-- 联系 · 该所邮箱
def paragraph_55690 : Clause :=
  clause 55690 "@55690" "271d1df16b03b5b0" [] (sources := [54717, 55602]) (reason := "该所邮箱")

-- 签约 · 注册会员且来自大陆以外时，双方对应的效果为阿里新加坡电商签约
def paragraph_55709 : Clause :=
  clause 55709 "@55709" "4c9e2e2c2e6a58a0" [
    express .parties .effect .provider [.«阿里新加坡电商签约»] { required := [.«注册会员», .«来自大陆以外»] }]

-- 语言 · 其他语种冲突时，双方适用顺序为本政策英文优先
def paragraph_55965 : Clause :=
  clause 55965 "@55965" "6839225ae5194991" [
    express .parties .priority .provider [.«本政策英文优先»]
      { required := [.«其他语种冲突»] }
      (takesPriority := ["隐私政策第15节"])]
    (needs := ["隐私政策第15节"])

def agreement : Agreement where
  version := "alibaba-alibabacom-privacy-us-6bfc028e4a75bc8b"
  operator := "Alibaba.com 与其国家站点（第十四节另列控制者及访客签约主体）"
  clauses := [
    paragraph_7017, paragraph_7062, paragraph_7622, paragraph_7702,
    paragraph_8189, paragraph_8761, paragraph_8873, paragraph_9751,
    paragraph_9896, paragraph_9980, paragraph_10061, paragraph_10217,
    paragraph_10569, paragraph_10664, paragraph_10840, paragraph_10998,
    paragraph_11387, paragraph_11538, paragraph_11546, paragraph_11562,
    paragraph_11805, paragraph_11825, paragraph_11845, paragraph_11866,
    paragraph_11899, paragraph_12320, paragraph_12340, paragraph_12360,
    paragraph_12381, paragraph_12405, paragraph_12425, paragraph_12451,
    paragraph_12474, paragraph_12493, paragraph_12521, paragraph_12542,
    paragraph_12917, paragraph_12937, paragraph_12957, paragraph_12981,
    paragraph_13001, paragraph_13020, paragraph_13041, paragraph_13067,
    paragraph_13095, paragraph_13463, paragraph_13483, paragraph_13506,
    paragraph_13532, paragraph_13551, paragraph_14128, paragraph_14148,
    paragraph_14169, paragraph_14193, paragraph_14221, paragraph_14259,
    paragraph_14280, paragraph_14747, paragraph_14767, paragraph_14788,
    paragraph_14812, paragraph_14840, paragraph_14878, paragraph_14899,
    paragraph_15234, paragraph_15254, paragraph_15274, paragraph_15295,
    paragraph_15314, paragraph_15335, paragraph_15363, paragraph_15386,
    paragraph_15419, paragraph_15662, paragraph_15682, paragraph_15702,
    paragraph_15723, paragraph_15747, paragraph_15767, paragraph_15793,
    paragraph_15816, paragraph_15835, paragraph_15856, paragraph_16163,
    paragraph_16183, paragraph_16203, paragraph_16224, paragraph_16250,
    paragraph_16274, paragraph_16294, paragraph_16322, paragraph_16410,
    paragraph_16440, paragraph_16646, paragraph_16920, paragraph_17013,
    paragraph_17412, paragraph_17643, paragraph_17881, paragraph_18361,
    paragraph_18637, paragraph_18681, paragraph_18773, paragraph_18972,
    paragraph_19256, paragraph_19580, paragraph_19767, paragraph_20093,
    paragraph_20287, paragraph_20509, paragraph_20645, paragraph_20692,
    paragraph_20941, paragraph_21403, paragraph_21728, paragraph_21840,
    paragraph_22766, paragraph_22997, paragraph_23105, paragraph_24154,
    paragraph_24872, paragraph_25603, paragraph_25706, paragraph_25842,
    paragraph_26073, paragraph_26413, paragraph_26630, paragraph_27342,
    paragraph_27500, paragraph_27787, paragraph_27934, paragraph_28080,
    paragraph_28129, paragraph_28200, paragraph_28315, paragraph_28393,
    paragraph_28454, paragraph_28556, paragraph_28736, paragraph_29142,
    paragraph_29451, paragraph_29612, paragraph_30622, paragraph_30989,
    paragraph_31223, paragraph_31359, paragraph_31720, paragraph_31958,
    paragraph_32047, paragraph_32214, paragraph_32362, paragraph_32900,
    paragraph_33137, paragraph_33260, paragraph_33640, paragraph_34019,
    paragraph_34220, paragraph_34454, paragraph_34718, paragraph_34726,
    paragraph_34742, paragraph_34773, paragraph_35016, paragraph_35036,
    paragraph_35056, paragraph_35077, paragraph_35110, paragraph_35169,
    paragraph_35296, paragraph_35400, paragraph_35822, paragraph_35842,
    paragraph_35862, paragraph_35883, paragraph_35907, paragraph_35927,
    paragraph_35953, paragraph_35976, paragraph_35995, paragraph_36023,
    paragraph_36044, paragraph_36103, paragraph_36193, paragraph_36568,
    paragraph_36588, paragraph_36608, paragraph_36632, paragraph_36652,
    paragraph_36671, paragraph_36692, paragraph_36718, paragraph_36746,
    paragraph_36805, paragraph_36895, paragraph_37262, paragraph_37282,
    paragraph_37305, paragraph_37331, paragraph_37350, paragraph_37409,
    paragraph_37499, paragraph_37605, paragraph_37640, paragraph_38217,
    paragraph_38237, paragraph_38258, paragraph_38282, paragraph_38310,
    paragraph_38348, paragraph_38369, paragraph_38428, paragraph_38463,
    paragraph_38538, paragraph_39005, paragraph_39025, paragraph_39046,
    paragraph_39070, paragraph_39098, paragraph_39136, paragraph_39157,
    paragraph_39216, paragraph_39251, paragraph_39326, paragraph_39661,
    paragraph_39681, paragraph_39701, paragraph_39722, paragraph_39741,
    paragraph_39762, paragraph_39790, paragraph_39813, paragraph_39846,
    paragraph_39905, paragraph_40004, paragraph_40247, paragraph_40267,
    paragraph_40287, paragraph_40308, paragraph_40332, paragraph_40352,
    paragraph_40378, paragraph_40401, paragraph_40420, paragraph_40441,
    paragraph_40500, paragraph_40635, paragraph_40942, paragraph_40962,
    paragraph_40982, paragraph_41003, paragraph_41029, paragraph_41053,
    paragraph_41073, paragraph_41101, paragraph_41160, paragraph_41216,
    paragraph_41256, paragraph_41804, paragraph_42380, paragraph_42596,
    paragraph_42863, paragraph_43215, paragraph_43520, paragraph_43559,
    paragraph_43930, paragraph_44350, paragraph_44382, paragraph_44497,
    paragraph_44796, paragraph_45029, paragraph_45223, paragraph_45443,
    paragraph_45542, paragraph_45579, paragraph_46302, paragraph_46878,
    paragraph_47168, paragraph_47180, paragraph_47394, paragraph_47632,
    paragraph_47726, paragraph_47817, paragraph_48046, paragraph_48080,
    paragraph_48218, paragraph_48263, paragraph_48354, paragraph_48465,
    paragraph_48526, paragraph_48901, paragraph_49275, paragraph_49504,
    paragraph_49721, paragraph_50103, paragraph_50563, paragraph_51143,
    paragraph_51273, paragraph_51669, paragraph_51876, paragraph_52076,
    paragraph_52356, paragraph_52551, paragraph_53161, paragraph_53523,
    paragraph_54315, paragraph_54680, paragraph_54694, paragraph_54709,
    paragraph_54717, paragraph_54733, paragraph_54739, paragraph_54798,
    paragraph_54825, paragraph_54933, paragraph_54964, paragraph_55010,
    paragraph_55018, paragraph_55061, paragraph_55132, paragraph_55158,
    paragraph_55161, paragraph_55193, paragraph_55269, paragraph_55312,
    paragraph_55321, paragraph_55358, paragraph_55460, paragraph_55467,
    paragraph_55503, paragraph_55551, paragraph_55602, paragraph_55608,
    paragraph_55634, paragraph_55690, paragraph_55709, paragraph_55965]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e
