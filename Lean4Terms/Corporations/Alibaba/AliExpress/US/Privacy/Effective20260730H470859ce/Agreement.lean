import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce

open Lean4Terms.Agreements

-- 目的 · 重视隐私及信息保密
def paragraph_803 : Clause :=
  clause 803 "@803" "7a9e1d2755a62078" [] (reason := "重视隐私及信息保密")

-- 角色 · 双方对应的效果为平台连接商业卖家与消费者买家
def paragraph_917 : Clause :=
  clause 917 "@917" "cf56347a42450d98" [
    express .parties .effect .provider [.«平台连接商业卖家与消费者买家»]]

-- 范围 · 双方对应的效果为覆盖平台含移动端用户访客代表信息收用披露、其他阿里服务另用各自政策
def paragraph_1138 : Clause :=
  clause 1138 "@1138" "0dc477d212ec1853" [
    express .parties .effect .provider [.«覆盖平台含移动端用户访客代表信息收用披露», .«其他阿里服务另用各自政策»]]

-- 责任 · 以下按所在地识别信息处理方
def paragraph_1579 : Clause :=
  clause 1579 "@1579" "1f3ce323bc815f17" [] (reason := "以下按所在地识别信息处理方")

-- 大陆 · 来自中国大陆且注册会员，排除俄等指定地区用户时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_1680 : Clause :=
  clause 1680 "@1680" "68df8c262722f9a4" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»]
      { required := [.«来自中国大陆», .«注册会员»],
        excluded := [.«俄等指定地区用户»] }] (sources := [1579])

-- 美国 · 来自美国且注册买家，排除俄等指定地区用户时，双方对应的效果为速卖通One签约
def paragraph_1862 : Clause :=
  clause 1862 "@1862" "a8a1a3046f1d31d7" [
    express .parties .effect .provider [.«速卖通One签约»]
      { required := [.«来自美国», .«注册买家»],
        excluded := [.«俄等指定地区用户»] },
    express .parties .effect .provider [.«速卖通美国公司签约»]
      { required := [.«来自美国», .«注册卖家»],
        excluded := [.«俄等指定地区用户»] }] (sources := [1579])

-- 巴西 · 巴西用户，排除俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_2201 : Clause :=
  clause 2201 "@2201" "ed966403c8a55249" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«巴西用户»],
        excluded := [.«俄等指定地区用户»] }] (sources := [1579])

-- 韩国 · 韩国用户，排除俄等指定地区用户时，双方对应的效果为韩国控股签约
def paragraph_2378 : Clause :=
  clause 2378 "@2378" "6ab9efa25a595ccc" [
    express .parties .effect .provider [.«韩国控股签约»]
      { required := [.«韩国用户»],
        excluded := [.«俄等指定地区用户»] },
    express .parties .effect .provider [.«速卖通隐私适用且控制者为合同主体»]
      { required := [.«在韩国访问或使用»] }] (sources := [1579])

-- 其他 · 其他地点注册用户两类情形，仍须核地域优先
def paragraph_2771 : Clause :=
  clause 2771 "@2771" "d197fb659a582771" [] (sources := [1579]) (reason := "其他地点注册用户两类情形，仍须核地域优先")

-- 来源 · 其他地点且注册会员且来自大陆美国韩国以外，排除俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_2860 : Clause :=
  clause 2860 "(a)" "c7aa8ff663072913" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«其他地点», .«注册会员», .«来自大陆美国韩国以外»],
        excluded := [.«俄等指定地区用户»] }] (sources := [2771])

-- 提供地 · 其他地点且注册会员且访问使用均非指定地区，排除俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_2946 : Clause :=
  clause 2946 "(b)" "1ea38b37c5117480" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«其他地点», .«注册会员», .«访问使用均非指定地区»],
        excluded := [.«俄等指定地区用户»] },
    express .parties .priority .provider [.«CIS控股签约优先»]
      { required := [.«注册会员», .«俄等指定地区用户»] }
      (takesPriority := ["隐私政策地域覆盖"]),
    express .parties .effect .provider [.«CIS控股签约»] { required := [.«注册会员», .«俄等指定地区用户»] },
    express .parties .effect .provider [.«适用俄站政策»] { required := [.«指定地区访问或使用»] },
    express .parties .effect .provider [.«控制者为合同主体»]
      { required := [.«指定地区访问或使用», .«当地数据法适用»] }] (sources := [2771])
    (needs := ["隐私政策地域覆盖", "俄站隐私政策"])

-- 类别 · 平台对应的效果为按互动情况直接或间接收集
def paragraph_4106 : Clause :=
  clause 4106 "@4106" "b6555e7aa46b6eb9" [
    express .provider .effect .user [.«按互动情况直接或间接收集»]]

-- 提供 · 本人提供信息
def paragraph_4317 : Clause :=
  clause 4317 "@4317" "79ae6cef27b007af" [] (reason := "本人提供信息")

-- 直接 · 主动提供时，平台对应的效果为直接收集所交信息含投诉
def paragraph_4353 : Clause :=
  clause 4353 "@4353" "245836eb6d5642b7" [
    express .provider .effect .user [.«直接收集所交信息含投诉»] { required := [.«主动提供»] },
    express .provider .possibility .user [.«要求个人信息设置使用部分功能»]] (sources := [4317])

-- 买家 · 买方时，平台对应的效果为要求下列买家资料
def paragraph_4688 : Clause :=
  clause 4688 "@4688" "a0f1e9f0e054e10e" [
    express .provider .effect .user [.«要求下列买家资料»] { required := [.«买方»] }]

-- 表头 · 数据类别
def paragraph_4771 : Clause :=
  clause 4771 "@4771" "99972e124175505b" [] (reason := "数据类别")

-- 表头 · 数据描述
def paragraph_4785 : Clause :=
  clause 4785 "@4785" "c56eca417f36d7fd" [] (reason := "数据描述")

-- 账户 · 账号与资料
def paragraph_4802 : Clause :=
  clause 4802 "@4802" "2d408d73b43328f2" [] (sources := [4688]) (reason := "账号与资料")

-- 示例 · 买方时，平台对应的效果为询取姓名用户名生日性别地址电话邮箱头像
def paragraph_4840 : Clause :=
  clause 4840 "@4840" "5b53e36d8f157de9" [
    express .provider .effect .user [.«询取姓名用户名生日性别地址电话邮箱头像»]
      { required := [.«买方»] }] (sources := [4802])

-- 支付 · 支付资料
def paragraph_4939 : Clause :=
  clause 4939 "@4939" "aa09f1e871e259c6" [] (sources := [4688]) (reason := "支付资料")

-- 示例 · 买方时，平台对应的效果为询取支付信息账单和收件地址
def paragraph_4959 : Clause :=
  clause 4959 "@4959" "3352d4fc8349d8ec" [
    express .provider .effect .user [.«询取支付信息账单和收件地址»] { required := [.«买方»] }] (sources := [4939])

-- 订单 · 订单物流
def paragraph_5074 : Clause :=
  clause 5074 "@5074" "0579f6edf1ca6dc4" [] (sources := [4688]) (reason := "订单物流")

-- 示例 · 买方时，平台对应的效果为收集标的数量单号物流交付退货退款税费支付延保及购买历史
def paragraph_5106 : Clause :=
  clause 5106 "@5106" "daaa2298701ac080" [
    express .provider .effect .user [.«收集标的数量单号物流交付退货退款税费支付延保及购买历史»]
      { required := [.«买方»] }] (sources := [5074])

-- 投诉 · 投诉信息
def paragraph_5444 : Clause :=
  clause 5444 "@5444" "4581efb73441972a" [] (sources := [4688]) (reason := "投诉信息")

-- 示例 · 买方且相关投诉或评论时，平台对应的效果为收取平台交易投诉及评价照片
def paragraph_5466 : Clause :=
  clause 5466 "@5466" "c0b7238fa008e643" [
    express .provider .effect .user [.«收取平台交易投诉及评价照片»]
      { required := [.«买方», .«相关投诉或评论»] }] (sources := [5444])

-- 身份 · 身份信息
def paragraph_5690 : Clause :=
  clause 5690 "@5690" "9285f7dee8e519f7" [] (sources := [4688]) (reason := "身份信息")

-- 示例 · 买方，清关或售后时，平台对应的效果为询取护照等证件
def paragraph_5711 : Clause :=
  clause 5711 "@5711" "afe78428b3d97142" [
    express .provider .effect .user [.«询取护照等证件»]
      { required := [.«买方»],
        alternatives := [.«清关», .«售后»] }] (sources := [5690])

-- 联系 · 往来信息
def paragraph_5835 : Clause :=
  clause 5835 "@5835" "e14c50439350b3f5" [] (sources := [4688]) (reason := "往来信息")

-- 示例 · 买方时，平台对应的效果为收取电邮电话社媒信件在线沟通客服往来
def paragraph_5862 : Clause :=
  clause 5862 "@5862" "5a1b4fef754f450d" [
    express .provider .effect .user [.«收取电邮电话社媒信件在线沟通客服往来»]
      { required := [.«买方»] }] (sources := [5835])

-- 一般 · 政策称不能识别个人的体型信息
def paragraph_6040 : Clause :=
  clause 6040 "@6040" "0c90852ba7e2631d" [] (sources := [4688]) (reason := "政策称不能识别个人的体型信息")

-- 尺码 · 买方且自愿提供时，平台可能收集体型身高围度体重并推荐尺码风格个性化预测合身
def paragraph_6069 : Clause :=
  clause 6069 "@6069" "be1b1cf6656a1bbb" [
    express .provider .possibility .user [.«收集体型身高围度体重并推荐尺码风格个性化预测合身»]
      { required := [.«买方», .«自愿提供»] }] (sources := [6040])

-- 社媒 · 适用时的社媒资料
def paragraph_6409 : Clause :=
  clause 6409 "@6409" "6990584c9a8846e9" [] (sources := [4688]) (reason := "适用时的社媒资料")

-- 达人 · 买方且认证达人时，平台对应的效果为询取联系方式社媒博客名及平台相关贴评
def paragraph_6458 : Clause :=
  clause 6458 "@6458" "34b47d73b8814b9d" [
    express .provider .effect .user [.«询取联系方式社媒博客名及平台相关贴评»]
      { required := [.«买方», .«认证达人»] }] (sources := [6409])

-- 商业 · 商业买家凭证
def paragraph_6675 : Clause :=
  clause 6675 "@6675" "1824598974487c63" [] (sources := [4688]) (reason := "商业买家凭证")

-- 资质 · 商业买家时，平台对应的效果为询取注册地邮箱公司证照联系人部门及目标市场
def paragraph_6732 : Clause :=
  clause 6732 "@6732" "4c293b6ec036d92f" [
    express .provider .effect .user [.«询取注册地邮箱公司证照联系人部门及目标市场»]
      { required := [.«商业买家»] }] (sources := [6675])

-- 卖方 · 卖方时，平台对应的效果为询取下列资料含卖方雇员代表及独资经营人
def paragraph_6986 : Clause :=
  clause 6986 "@6986" "43f70634621a31a0" [
    express .provider .effect .user [.«询取下列资料含卖方雇员代表及独资经营人»] { required := [.«卖方»] }]

-- 表头 · 数据类别
def paragraph_7149 : Clause :=
  clause 7149 "@7149" "99972e124175505b" [] (reason := "数据类别")

-- 表头 · 数据描述
def paragraph_7163 : Clause :=
  clause 7163 "@7163" "c56eca417f36d7fd" [] (reason := "数据描述")

-- 账号 · 卖家账号
def paragraph_7180 : Clause :=
  clause 7180 "@7180" "b9907b8ca9202da8" [] (sources := [6986]) (reason := "卖家账号")

-- 示例 · 卖方时，平台对应的效果为询取电子邮箱
def paragraph_7207 : Clause :=
  clause 7207 "@7207" "64ac2e4cbea94780" [
    express .provider .effect .user [.«询取电子邮箱»] { required := [.«卖方»] }] (sources := [7180])

-- 公司 · 卖家经营资料
def paragraph_7229 : Clause :=
  clause 7229 "@7229" "8a7786b772f606c3" [] (sources := [6986]) (reason := "卖家经营资料")

-- 示例 · 卖方时，平台对应的效果为询取公司登记地址电话税号章程法人董事实益所有人等资料
def paragraph_7257 : Clause :=
  clause 7257 "@7257" "7254a7c1c670f582" [
    express .provider .effect .user [.«询取公司登记地址电话税号章程法人董事实益所有人等资料»]
      { required := [.«卖方»] }] (sources := [7229])

-- 收款 · 收款资料
def paragraph_7620 : Clause :=
  clause 7620 "@7620" "bd6d082eb1d7117b" [] (sources := [6986]) (reason := "收款资料")

-- 示例 · 卖方时，平台对应的效果为询取银行账户等收款资料
def paragraph_7647 : Clause :=
  clause 7647 "@7647" "5c4e5b26f6017ba0" [
    express .provider .effect .user [.«询取银行账户等收款资料»] { required := [.«卖方»] }] (sources := [7620])

-- 产品 · 产品资料
def paragraph_7746 : Clause :=
  clause 7746 "@7746" "7ab447f831084668" [] (sources := [6986]) (reason := "产品资料")

-- 示例 · 卖方时，平台对应的效果为询取拟售标的详情
def paragraph_7766 : Clause :=
  clause 7766 "@7766" "b7c98f4682de0f2b" [
    express .provider .effect .user [.«询取拟售标的详情»] { required := [.«卖方»] }] (sources := [7746])

-- 联系 · 联系方式
def paragraph_7853 : Clause :=
  clause 7853 "@7853" "14a361c0f44f2373" [] (sources := [6986]) (reason := "联系方式")

-- 示例 · 卖方时，平台对应的效果为询取姓名地址电话传真邮箱
def paragraph_7880 : Clause :=
  clause 7880 "@7880" "560db5ee84e1807b" [
    express .provider .effect .user [.«询取姓名地址电话传真邮箱»] { required := [.«卖方»] }] (sources := [7853])

-- 社媒 · 社媒资料
def paragraph_7940 : Clause :=
  clause 7940 "@7940" "e0b149ca65f8464e" [] (sources := [6986]) (reason := "社媒资料")

-- 达人 · 卖方且认证达人时，平台对应的效果为询取联系方式社媒博客名及平台相关贴评
def paragraph_7981 : Clause :=
  clause 7981 "@7981" "bc4705d6cf6fce87" [
    express .provider .effect .user [.«询取联系方式社媒博客名及平台相关贴评»]
      { required := [.«卖方», .«认证达人»] }] (sources := [7940])

-- 调研 · 调查问卷
def paragraph_8198 : Clause :=
  clause 8198 "@8198" "5419c924c9bc5490" [] (sources := [6986]) (reason := "调查问卷")

-- 示例 · 卖方且自选参加时，平台对应的效果为询取婚姻国籍性别生日年收入消费偏好等问卷回答
def paragraph_8224 : Clause :=
  clause 8224 "@8224" "f5acf497ebd79421" [
    express .provider .effect .user [.«询取婚姻国籍性别生日年收入消费偏好等问卷回答»]
      { required := [.«卖方», .«自选参加»] }] (sources := [8198])

-- 可选 · 平台可能含较敏感信息
def paragraph_8434 : Clause :=
  clause 8434 "@8434" "8eb67d96047807b5" [
    express .provider .possibility .user [.«含较敏感信息»],
    express .user .effect .provider [.«不影响使用产品服务»] { required := [.«拒交问卷信息»] }] (sources := [8198])

-- 联系 · 往来信息
def paragraph_8643 : Clause :=
  clause 8643 "@8643" "e14c50439350b3f5" [] (sources := [6986]) (reason := "往来信息")

-- 示例 · 卖方时，平台对应的效果为收取客服聊天电话及电邮往来
def paragraph_8670 : Clause :=
  clause 8670 "@8670" "99c2b48ba820ac89" [
    express .provider .effect .user [.«收取客服聊天电话及电邮往来»] { required := [.«卖方»] }] (sources := [8643])

-- 自动 · 间接含设备自动收集
def paragraph_8778 : Clause :=
  clause 8778 "@8778" "912e2bddfc9d05e0" [] (reason := "间接含设备自动收集")

-- 使用 · 买卖方或潜在买卖方且使用平台时，平台对应的效果为使用设备及部分跟踪技术间接收集下列信息
def paragraph_8821 : Clause :=
  clause 8821 "@8821" "009bfb8eabf18807" [
    express .provider .effect .user [.«使用设备及部分跟踪技术间接收集下列信息»]
      { required := [.«买卖方或潜在买卖方», .«使用平台»] }] (sources := [8778])

-- 表头 · 数据类别
def paragraph_9224 : Clause :=
  clause 9224 "@9224" "99972e124175505b" [] (reason := "数据类别")

-- 表头 · 数据描述
def paragraph_9238 : Clause :=
  clause 9238 "@9238" "c56eca417f36d7fd" [] (reason := "数据描述")

-- 活动 · 平台活动
def paragraph_9255 : Clause :=
  clause 9255 "@9255" "d227ef1bd397437f" [] (sources := [8821]) (reason := "平台活动")

-- 示例 · 买卖方或潜在买卖方且使用平台时，平台对应的效果为自动收集商品交易配送争议沟通及论坛披露信息
def paragraph_9285 : Clause :=
  clause 9285 "@9285" "dfb060ecf0f9dc48" [
    express .provider .effect .user [.«自动收集商品交易配送争议沟通及论坛披露信息»]
      { required := [.«买卖方或潜在买卖方», .«使用平台»] }] (sources := [9255])

-- 使用 · 平台使用情况
def paragraph_9518 : Clause :=
  clause 9518 "@9518" "8de714cea4991780" [] (sources := [8821]) (reason := "平台使用情况")

-- 示例 · 买卖方或潜在买卖方且使用平台时，平台对应的效果为自动收集IP时间设备号浏览器概略地理位置互动软硬件页面会话访客信息
def paragraph_9545 : Clause :=
  clause 9545 "@9545" "ee346060c5e560de" [
    express .provider .effect .user [.«自动收集IP时间设备号浏览器概略地理位置互动软硬件页面会话访客信息»]
      { required := [.«买卖方或潜在买卖方», .«使用平台»] }] (sources := [9518])

-- 推断 · 推断或画像
def paragraph_10150 : Clause :=
  clause 10150 "@10150" "f748f6a4f1d3e26a" [] (sources := [8821]) (reason := "推断或画像")

-- 示例 · 买卖方或潜在买卖方且使用平台时，平台可能由购物行为推断个人偏好特征含自愿提供风格品类颜色
def paragraph_10191 : Clause :=
  clause 10191 "@10191" "0c82e8121efc340b" [
    express .provider .possibility .user [.«由购物行为推断个人偏好特征含自愿提供风格品类颜色»]
      { required := [.«买卖方或潜在买卖方», .«使用平台»] }] (sources := [10150])

-- 社媒 · 社媒内容
def paragraph_10550 : Clause :=
  clause 10550 "@10550" "b4606c2872ed3d99" [] (sources := [8821]) (reason := "社媒内容")

-- 示例 · 认证达人且使用平台时，平台对应的效果为自动收集社媒账号及相关发帖评论
def paragraph_10571 : Clause :=
  clause 10571 "@10571" "ea11d39ba20f080b" [
    express .provider .effect .user [.«自动收集社媒账号及相关发帖评论»]
      { required := [.«认证达人», .«使用平台»] }] (sources := [10550])

-- 联系 · 平台联系人
def paragraph_10714 : Clause :=
  clause 10714 "@10714" "041593ea4bb9d9d8" [] (sources := [8821]) (reason := "平台联系人")

-- 示例 · 使用平台时，平台对应的效果为收取互动分享对象信息
def paragraph_10732 : Clause :=
  clause 10732 "@10732" "e798e5f7c19e5f00" [
    express .provider .effect .user [.«收取互动分享对象信息»] { required := [.«使用平台»] },
    express .provider .effect .user [.«收取通讯录联系信息»]
      { required := [.«选择上传或导入»] }] (sources := [10714])

-- 间接 · 第三方来源
def paragraph_10901 : Clause :=
  clause 10901 "@10901" "24b002759138e86e" [] (reason := "第三方来源")

-- 来源 · 买卖方时，平台可能接收验证提供方社交注册平台等第三方资料
def paragraph_10949 : Clause :=
  clause 10949 "@10949" "c227b943b1fd1f98" [
    express .provider .possibility .user [.«接收验证提供方社交注册平台等第三方资料»]
      { required := [.«买卖方»] }] (sources := [10901])

-- 基础 · 排除已核实本人同意或已核实依法允许或要求披露时，平台不得向第三方收集个人信息
def paragraph_11197 : Clause :=
  clause 11197 "@11197" "8c2b6ce61ac46789" [
    express .provider .ban .user [.«向第三方收集个人信息»]
      { excluded := [.«已核实本人同意», .«已核实依法允许或要求披露»] }] (sources := [10901])

-- 类别 · 下列数据为第三方来源
def paragraph_11422 : Clause :=
  clause 11422 "@11422" "1b3910fed85378b0" [] (sources := [10901]) (reason := "下列数据为第三方来源")

-- 表头 · 数据类别
def paragraph_11516 : Clause :=
  clause 11516 "@11516" "99972e124175505b" [] (reason := "数据类别")

-- 表头 · 数据描述
def paragraph_11530 : Clause :=
  clause 11530 "@11530" "c56eca417f36d7fd" [] (reason := "数据描述")

-- 社媒 · 社媒资料
def paragraph_11547 : Clause :=
  clause 11547 "@11547" "55b73f50d4d22917" [] (sources := [11422]) (reason := "社媒资料")

-- 示例 · 通过社媒注册时，平台可能随平台隐私设置获取公开用户名头像国家公司等
def paragraph_11580 : Clause :=
  clause 11580 "@11580" "685cb48b58b11226" [
    express .provider .possibility .user [.«随平台隐私设置获取公开用户名头像国家公司等»]
      { required := [.«通过社媒注册»] }] (sources := [11547])

-- 合规 · 核实所需
def paragraph_11913 : Clause :=
  clause 11913 "@11913" "b22b57b30a8b6cee" [] (sources := [11422]) (reason := "核实所需")

-- 示例 · 合规检查时，平台对应的效果为收取反洗钱反欺诈客户核实所需姓名邮箱公司联系信息
def paragraph_11936 : Clause :=
  clause 11936 "@11936" "e73619f16436aa35" [
    express .provider .effect .user [.«收取反洗钱反欺诈客户核实所需姓名邮箱公司联系信息»]
      { required := [.«合规检查»] }] (sources := [11913])

-- 物流 · 物流资料
def paragraph_12141 : Clause :=
  clause 12141 "@12141" "457d25c56cd9b928" [] (sources := [11422]) (reason := "物流资料")

-- 示例 · 平台对应的效果为从承运人等获更新配送地址凭证和人员联系方式用于修正及后续交付沟通
def paragraph_12163 : Clause :=
  clause 12163 "@12163" "9dcb6353299c690b" [
    express .provider .effect .user [.«从承运人等获更新配送地址凭证和人员联系方式用于修正及后续交付沟通»]] (sources := [12141])

-- 目的 · 下列为收集使用目的
def paragraph_12448 : Clause :=
  clause 12448 "@12448" "a649d79c74123372" [] (reason := "下列为收集使用目的")

-- 注册 · 平台对应的效果为核实注册含卖家反欺诈安全客户与反洗钱检查
def paragraph_12521 : Clause :=
  clause 12521 "@12521" "5fc8b07755770f8e" [
    express .provider .effect .user [.«核实注册含卖家反欺诈安全客户与反洗钱检查»]] (sources := [12448])

-- 达人 · 平台对应的效果为核实博主或达人资格
def paragraph_12717 : Clause :=
  clause 12717 "@12717" "47ae6871b09c6b1b" [
    express .provider .effect .user [.«核实博主或达人资格»]] (sources := [12448])

-- 账户 · 平台对应的效果为设置管理买卖账户含登录号支付交易账户
def paragraph_12783 : Clause :=
  clause 12783 "@12783" "c36e7badb4657ee6" [
    express .provider .effect .user [.«设置管理买卖账户含登录号支付交易账户»]] (sources := [12448])

-- 服务 · 平台对应的效果为提供客服处理咨询反馈投诉索赔争议
def paragraph_12917 : Clause :=
  clause 12917 "@12917" "a717d70626caea10" [
    express .provider .effect .user [.«提供客服处理咨询反馈投诉索赔争议»]] (sources := [12448])

-- 交易 · 平台对应的效果为支持运营沟通交易付款卖方提前提现评估物流配送
def paragraph_13049 : Clause :=
  clause 13049 "@13049" "aec62ada75a1c7b7" [
    express .provider .effect .user [.«支持运营沟通交易付款卖方提前提现评估物流配送»]] (sources := [12448])

-- 清关 · 经平台申请时，平台对应的效果为协助买卖申报清关
def paragraph_13340 : Clause :=
  clause 13340 "@13340" "d011f13ad1e7f6e4" [
    express .provider .effect .user [.«协助买卖申报清关»] { required := [.«经平台申请»] }] (sources := [12448])

-- 权益 · 适用会员活动时，平台对应的效果为按所申会员或活动提供优惠券生日周年及会员价
def paragraph_13440 : Clause :=
  clause 13440 "@13440" "28e6d5fdf80cdf32" [
    express .provider .effect .user [.«按所申会员或活动提供优惠券生日周年及会员价»]
      { required := [.«适用会员活动»] }] (sources := [12448])

-- 保修 · 平台对应的效果为为保修售后核实身份及购买
def paragraph_13685 : Clause :=
  clause 13685 "@13685" "66a0f684856b9103" [
    express .provider .effect .user [.«为保修售后核实身份及购买»]] (sources := [12448])

-- 风控 · 平台对应的效果为评估监测账户与交易风险防欺诈洗钱安全事件
def paragraph_13790 : Clause :=
  clause 13790 "@13790" "7a2a318781fb8f94" [
    express .provider .effect .user [.«评估监测账户与交易风险防欺诈洗钱安全事件»]] (sources := [12448])

-- 个性 · 平台对应的效果为推荐功能产品服务识别偏好个性化
def paragraph_13966 : Clause :=
  clause 13966 "@13966" "74b900922e2a4e34" [
    express .provider .effect .user [.«推荐功能产品服务识别偏好个性化»]] (sources := [12448])

-- 活动 · 平台对应的效果为以头像账户识别活动参与及协助邀请好友
def paragraph_14203 : Clause :=
  clause 14203 "@14203" "0c2bb49d7d8eadf2" [
    express .provider .effect .user [.«以头像账户识别活动参与及协助邀请好友»]] (sources := [12448])

-- 广告 · 平台对应的效果为据平台使用浏览订单推送定制营销广告、不以姓名电邮等直接识别信息投兴趣广告
def paragraph_14456 : Clause :=
  clause 14456 "@14456" "5db073bc058d7454" [
    express .provider .effect .user [.«据平台使用浏览订单推送定制营销广告», .«不以姓名电邮等直接识别信息投兴趣广告»],
    express .provider .possibility .user [.«以Cookie等投兴趣广告»]] (sources := [12448])

-- 研究 · 平台对应的效果为研究分析确保安全改进布局内容产品服务
def paragraph_15055 : Clause :=
  clause 15055 "@15055" "1ffdacdccd6e7d5b" [
    express .provider .effect .user [.«研究分析确保安全改进布局内容产品服务»]] (sources := [12448])

-- 好友 · 平台对应的效果为帮助找出可能认识的平台用户
def paragraph_15247 : Clause :=
  clause 15247 "@15247" "c7a28b8920358d9b" [
    express .provider .effect .user [.«帮助找出可能认识的平台用户»]] (sources := [12448])

-- 自动 · 平台对应的效果为基于正当利益按浏览购买搜索商品互动配送地及偏好画像决定排序广告、不导致法律或类似重大影响、不以健康种族政见等特殊数据自动决定
def paragraph_15314 : Clause :=
  clause 15314 "@15314" "f8b4d5210664625d" [
    express .provider .effect .user [.«基于正当利益按浏览购买搜索商品互动配送地及偏好画像决定排序广告», .«不导致法律或类似重大影响», .«不以健康种族政见等特殊数据自动决定»],
    express .user .permission .provider [.«随时反对画像», .«隐私设置调整或退出个性推荐及广告»],
    express .user .claim .provider [.«要求人工复核»] { required := [.«仅自动处理决定»] },
    express .provider .effect .user [.«普通推荐及较少定制广告»] { required := [.«未进行画像»] },
    express .provider .effect .user [.«不做行为画像和定向广告»]
      { required := [.«已识别未成年人»] }]
    (needs := ["透明度中心"])

-- 其他 · 适用数据法允许且目的兼容时，平台可用于已披露目的兼容的其他目的
def paragraph_16989 : Clause :=
  clause 16989 "@16989" "fe5688693a3959fe" [
    express .provider .permission .user [.«用于已披露目的兼容的其他目的»] { required := [.«适用数据法允许», .«目的兼容»] },
    express .user .permission .provider [.«查询目的兼容信息»]]

-- 共享 · 下列为接收方和披露条件
def paragraph_17315 : Clause :=
  clause 17315 "@17315" "bf0903764d07dffa" [] (reason := "下列为接收方和披露条件")

-- 对方 · 支持购买与沟通必要时，平台对应的效果为向其他买卖方共享
def paragraph_17399 : Clause :=
  clause 17399 "@17399" "e766d5668dcbd0ed" [
    express .provider .effect .user [.«向其他买卖方共享»] { required := [.«支持购买与沟通必要»] },
    express .otherUser .effect .user [.«卖方亦控制购买和往来相关信息»] { required := [.«买方», .«向该卖方购买»] },
    express .user .advice .provider [.«参阅相应卖方隐私»]] (sources := [17315]) (needs := ["卖方隐私政策"])

-- 公开 · 发布评价时，用户可能其他人看到评价头像昵称
def paragraph_17813 : Clause :=
  clause 17813 "@17813" "2a1e84e911d132fd" [
    express .user .possibility .provider [.«其他人看到评价头像昵称»] { required := [.«发布评价»] }]

-- 伙伴 · 符合伙伴服务目的时，平台对应的效果为向协助服务或按本政策及已告知目的处理者披露
def paragraph_18037 : Clause :=
  clause 18037 "@18037" "6084b40cf6a55dbe" [
    express .provider .effect .user [.«向协助服务或按本政策及已告知目的处理者披露»]
      { required := [.«符合伙伴服务目的»] }] (sources := [17315])

-- 集团 · 软件工具系统通信等政策内处理时，平台对应的效果为向集团关联方及指定服务商披露
def paragraph_18386 : Clause :=
  clause 18386 "@18386" "9045d024ebe2d5fd" [
    express .provider .effect .user [.«向集团关联方及指定服务商披露»]
      { required := [.«软件工具系统通信等政策内处理»] }] (sources := [18037])
    (needs := ["阿里巴巴年报"])

-- 优惠 · 提供优惠等，法律未要求同意或已同意接收时，平台对应的效果为向商业伙伴披露
def paragraph_18702 : Clause :=
  clause 18702 "@18702" "241020bb53f6f401" [
    express .provider .effect .user [.«向商业伙伴披露»]
      { required := [.«提供优惠等»],
        alternatives := [.«法律未要求同意», .«已同意接收»] }] (sources := [18037])

-- 营销 · 平台对应的效果为与谷歌等营销及行为分析方共享
def paragraph_18959 : Clause :=
  clause 18959 "@18959" "7479f632ba2176ef" [
    express .provider .effect .user [.«与谷歌等营销及行为分析方共享»],
    express .external .possibility .provider [.«合并自身及外部来源数据定向广告»],
    express .parties .effect .provider [.«第三方营销处理适用其自身隐私文件»]] (sources := [18037])

-- 支付 · 支付处理时，平台对应的效果为向支付处理方如AISG披露
def paragraph_19637 : Clause :=
  clause 19637 "@19637" "e8e5c702c6d010a4" [
    express .provider .effect .user [.«向支付处理方如AISG披露»] { required := [.«支付处理»] },
    express .external .possibility .provider [.«部分活动适用自身隐私文件»]] (sources := [18037])

-- 信贷 · 评估卖家提前提现或评估买家申请支付服务含先买后付时，平台对应的效果为向信用风险方披露
def paragraph_19877 : Clause :=
  clause 19877 "@19877" "5b9e32f931e4c63b" [
    express .provider .effect .user [.«向信用风险方披露»]
      { alternatives := [.«评估卖家提前提现», .«评估买家申请支付服务含先买后付»] }] (sources := [18037])

-- 物流 · 配送退换或仓储时，平台对应的效果为向物流伙伴披露
def paragraph_20178 : Clause :=
  clause 20178 "@20178" "ed15642974a8d0af" [
    express .provider .effect .user [.«向物流伙伴披露»] { required := [.«配送退换或仓储»] }] (sources := [18037])

-- 清关 · 国际交易清关适用时，平台对应的效果为向报关代理披露
def paragraph_20368 : Clause :=
  clause 20368 "@20368" "2e5548c435ce7042" [
    express .provider .effect .user [.«向报关代理披露»] { required := [.«国际交易清关适用»] }] (sources := [18037])

-- 托管 · 云存储时，平台对应的效果为向阿里云新加坡等托管方披露
def paragraph_20500 : Clause :=
  clause 20500 "@20500" "0831c4f3688df1e6" [
    express .provider .effect .user [.«向阿里云新加坡等托管方披露»]
      { required := [.«云存储»] }] (sources := [18037])

-- 保障 · 买卖方申请产品保修时，平台对应的效果为向众安等保障方披露
def paragraph_20637 : Clause :=
  clause 20637 "@20637" "02d755fc1fb56a5e" [
    express .provider .effect .user [.«向众安等保障方披露»]
      { required := [.«买卖方申请产品保修»] }] (sources := [18037])

-- 客服 · 售后或客服支持时，平台对应的效果为向客服供应方披露
def paragraph_20792 : Clause :=
  clause 20792 "@20792" "b93ac247a35f3b4d" [
    express .provider .effect .user [.«向客服供应方披露»] { required := [.«售后或客服支持»] }] (sources := [18037])

-- 风控 · 账户安全及交易风险评估时，平台对应的效果为向风控提供商披露
def paragraph_20934 : Clause :=
  clause 20934 "@20934" "c874761b080f4d4b" [
    express .provider .effect .user [.«向风控提供商披露»]
      { required := [.«账户安全及交易风险评估»] }] (sources := [18037])

-- 评价 · 自选参与评价时，平台对应的效果为向第三方评价调查服务商披露
def paragraph_21082 : Clause :=
  clause 21082 "@21082" "8cdcd0ec9bd2e0f4" [
    express .provider .effect .user [.«向第三方评价调查服务商披露»]
      { required := [.«自选参与评价»] }] (sources := [18037])

-- 权利 · 认为合规所需或认为主张或抗辩所需或认为保护本人他人重大利益必要或依法要求或允许时，平台对应的效果为向顾问执法保险政府监管等披露
def paragraph_21284 : Clause :=
  clause 21284 "@21284" "491b0d76ee76e6e9" [
    express .provider .effect .user [.«向顾问执法保险政府监管等披露»]
      { alternatives := [.«认为合规所需», .«认为主张或抗辩所需», .«认为保护本人他人重大利益必要», .«依法要求或允许»] }] (sources := [17315])

-- 并购 · 业务交易拟议或实际进行且已告仅限披露用途时，平台对应的效果为向实际潜在买家及代理顾问披露
def paragraph_21639 : Clause :=
  clause 21639 "@21639" "1909a4d7efe1002b" [
    express .provider .effect .user [.«向实际潜在买家及代理顾问披露»]
      { required := [.«业务交易拟议或实际进行», .«已告仅限披露用途»] }] (sources := [17315])

-- 其他 · 同意该披露时，平台对应的效果为向其他人披露
def paragraph_21934 : Clause :=
  clause 21934 "@21934" "34ae5139841a9a28" [
    express .provider .effect .user [.«向其他人披露»] { required := [.«同意该披露»] }] (sources := [17315])

-- 外站 · 平台对应的效果为通过链接或联名提供其他服务但不控制所交信息
def paragraph_21993 : Clause :=
  clause 21993 "@21993" "c2a5b20db00f937e" [
    express .provider .effect .user [.«通过链接或联名提供其他服务但不控制所交信息»],
    express .user .possibility .provider [.«另需交个人资料»],
    express .parties .effect .provider [.«第三方及联名站不适用本政策»],
    express .user .advice .provider [.«回应前阅读相应隐私政策»]]

-- 保留 · 持续正当需要时，平台对应的效果为保留个人信息
def paragraph_23025 : Clause :=
  clause 23025 "@23025" "332f72be8073fa2d" [
    express .provider .effect .user [.«保留个人信息»] { required := [.«持续正当需要»] },
    express .provider .duty .user [.«删除或匿名化»] { excluded := [.«持续正当业务需要», .«暂不能删除或匿名化»] },
    express .provider .duty .user [.«安全保存隔离至可删除»]
      { required := [.«暂不能删除或匿名化»],
        excluded := [.«持续正当业务需要»] },
    express .provider .effect .user [.«终止或删除账户后保留部分数据»]
      { required := [.«注册会员», .«终止或删除账户»],
        alternatives := [.«依法需要», .«争议需要»] },
    express .provider .possibility .user [.«按身份用途活动仲裁期或争议调整留存时长»]]

-- 行权 · 用户可能依法查询收集情况可携访问更正删除
def paragraph_24396 : Clause :=
  clause 24396 "@24396" "2bbadb63e101eb76" [
    express .user .possibility .provider [.«依法查询收集情况可携访问更正删除»],
    express .user .advice .provider [.«按地区查阅欧洲英国美国巴西墨西哥章节»]]

-- 联系 · 用户可用数据保护邮箱或页面入口提问行权
def paragraph_25116 : Clause :=
  clause 25116 "@25116" "882753e405326cb6" [
    express .user .permission .provider [.«用数据保护邮箱或页面入口提问行权»]]

-- 跟踪 · 本节说明Cookie等识别技术与控制权
def paragraph_25294 : Clause :=
  clause 25294 "@25294" "eb78c180e185a321" [] (reason := "本节说明Cookie等识别技术与控制权")

-- 定义 · 以下区分来源和时长
def paragraph_25552 : Clause :=
  clause 25552 "@25552" "aba3bf5314048be7" [] (reason := "以下区分来源和时长")

-- 回访 · 同设备或浏览器，排除已禁用或擦除Cookie时，平台可能得知回访与用法
def paragraph_25570 : Clause :=
  clause 25570 "@25570" "7d8ba9926dc5f330" [
    express .provider .possibility .user [.«得知回访与用法»]
      { required := [.«同设备或浏览器»],
        excluded := [.«已禁用或擦除Cookie»] }]

-- 主体 · 第三方Cookie时，第三方可能在本站和部分其他站识别设备
def paragraph_25956 : Clause :=
  clause 25956 "@25956" "6177298d17244dd5" [
    express .external .possibility .provider [.«在本站和部分其他站识别设备»] { required := [.«第三方Cookie»] }]

-- 时长 · 平台对应的效果为同时用会话与持久Cookie、会话加密认证关闭即清、持久项访问激活不存账号密码
def paragraph_26482 : Clause :=
  clause 26482 "@26482" "c36293b7105b6d55" [
    express .provider .effect .user [.«同时用会话与持久Cookie», .«会话加密认证关闭即清», .«持久项访问激活不存账号密码»]]

-- 目的 · 以下说明用途
def paragraph_26941 : Clause :=
  clause 26941 "@26941" "62350bfc897cf68f" [] (reason := "以下说明用途")

-- 类型 · 平台对应的效果为使用第一方及第三方Cookie
def paragraph_26964 : Clause :=
  clause 26964 "@26964" "53df6deb743cd1f3" [
    express .provider .effect .user [.«使用第一方及第三方Cookie»]]

-- 必要 · 平台对应的效果为为技术安全记购物车登录并分析改进页面而使用
def paragraph_27023 : Clause :=
  clause 27023 "@27023" "ef96ab595c7c0e5f" [
    express .provider .effect .user [.«为技术安全记购物车登录并分析改进页面而使用»]]

-- 社媒 · 平台对应的效果为用社媒Cookie并可嵌入视频
def paragraph_27573 : Clause :=
  clause 27573 "@27573" "a33080f1d481d69b" [
    express .provider .effect .user [.«用社媒Cookie并可嵌入视频»],
    express .user .permission .provider [.«社媒注册和分享»],
    express .parties .effect .provider [.«对应外站依其政策»]]

-- 营销 · 平台对应的效果为用两类Cookie研究访问定向广告协助伙伴跟踪及衡量活动邮件
def paragraph_27909 : Clause :=
  clause 27909 "@27909" "9e9c825b140efe63" [
    express .provider .effect .user [.«用两类Cookie研究访问定向广告协助伙伴跟踪及衡量活动邮件»]]

-- 说明 · 用户被建议查阅Cookie说明
def paragraph_28342 : Clause :=
  clause 28342 "@28342" "3c67a2f2f6c47917" [
    express .user .advice .provider [.«查阅Cookie说明»]] (needs := ["Cookie Notice"])

-- 年龄 · 使用平台时，用户应超过十八岁
def paragraph_28429 : Clause :=
  clause 28429 "@28429" "2b6d1076a4c77f6a" [
    express .user .duty .provider [.«超过十八岁»] { required := [.«使用平台»] },
    express .provider .effect .user [.«无意售予法定未成年人»],
    express .guardian .advice .provider [.«联系数据保护邮箱删除资料»] { required := [.«未成年人未获监护同意提供»] }]

-- 安全 · 平台应采取技术组织措施防擅访保准确正用
def paragraph_28820 : Clause :=
  clause 28820 "@28820" "7a32b10d88fd5a2e" [
    express .provider .duty .user [.«采取技术组织措施防擅访保准确正用»],
    express .provider .duty .user [.«按法律时限范围通知本人»] { required := [.«知悉数据泄露»] },
    express .provider .duty .authority [.«按法律时限范围通知监管»] { required := [.«知悉数据泄露»] }]

-- 凭据 · 注册用户时，用户可经账户查看编辑部分资料
def paragraph_29191 : Clause :=
  clause 29191 "@29191" "34726ddaa45a686e" [
    express .user .permission .provider [.«经账户查看编辑部分资料»] { required := [.«注册用户»] },
    express .user .duty .provider [.«保密并保障密码安全»],
    express .user .advice .provider [.«不透露密码», .«结束时退出关浏览器»],
    express .user .advice .provider [.«不保存登录信息»] { required := [.«共用电脑»] },
    express .provider .effect .user [.«已要求员工不得索要密码»]]

-- 传输 · 平台声明免于承担互联网无线传输绝对安全担保
def paragraph_29778 : Clause :=
  clause 29778 "@29778" "2f695d35f7e691f8" [
    express .provider .disclaimer .user [.«互联网无线传输绝对安全担保»]]

-- 更新 · 平台有权随法律技术业务变化更新政策
def paragraph_30121 : Clause :=
  clause 30121 "@30121" "40cc5b98fd679b9b" [
    express .provider .power .user [.«随法律技术业务变化更新政策»]]

-- 告知 · 政策更新时，平台应依法按变化重要性适当告知如公布修订
def paragraph_30240 : Clause :=
  clause 30240 "@30240" "e52bbc3e89a50200" [
    express .provider .duty .user [.«依法按变化重要性适当告知如公布修订»] { required := [.«政策更新»] }]

-- 欧英 · 欧洲经济区或英国地区时，双方对应的效果为控制者为阿里新加坡电商
def paragraph_30528 : Clause :=
  clause 30528 "@30528" "6b5c391f67b2175e" [
    express .parties .effect .provider [.«控制者为阿里新加坡电商»] { required := [.«欧洲经济区或英国地区»] }]

-- 卖家 · 欧洲经济区或英国地区且买方时，其他用户对应的效果为卖家亦控制购买及沟通信息
def paragraph_30843 : Clause :=
  clause 30843 "@30843" "ecc15ce173139fde" [
    express .otherUser .effect .user [.«卖家亦控制购买及沟通信息»]
      { required := [.«欧洲经济区或英国地区», .«买方»] }] (sources := [30528])

-- 依据 · 欧英处理基础
def paragraph_31151 : Clause :=
  clause 31151 "@31151" "52caf2046d42ec7e" [] (reason := "欧英处理基础")

-- 区分 · 欧洲经济区或英国地区时，平台对应的效果为按信息与具体情境选择下列基础
def paragraph_31183 : Clause :=
  clause 31183 "@31183" "60fe354d06f172bb" [
    express .provider .effect .user [.«按信息与具体情境选择下列基础»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [31151])

-- 合同 · 欧洲经济区或英国地区且履约必要时，平台对应的效果为依约提供服务含认证
def paragraph_31482 : Clause :=
  clause 31482 "@31482" "3fe43e3a8ad6ecac" [
    express .provider .effect .user [.«依约提供服务含认证»]
      { required := [.«欧洲经济区或英国地区», .«履约必要»] }] (sources := [31183])

-- 法定 · 欧洲经济区或英国地区且法律要求时，平台应依法处理保留含会计和执法披露
def paragraph_31778 : Clause :=
  clause 31778 "@31778" "e3d131f5435ae7df" [
    express .provider .duty .user [.«依法处理保留含会计和执法披露»]
      { required := [.«欧洲经济区或英国地区», .«法律要求»] }] (sources := [31183])

-- 利益 · 欧洲经济区或英国地区且确信隐私得到适当保障且正当利益必要时，平台对应的效果为为运营沟通改进营销安全等正当利益使用披露
def paragraph_32030 : Clause :=
  clause 32030 "@32030" "f60afd8901db71a5" [
    express .provider .effect .user [.«为运营沟通改进营销安全等正当利益使用披露»]
      { required := [.«欧洲经济区或英国地区», .«确信隐私得到适当保障», .«正当利益必要»] },
    express .provider .duty .user [.«适时说明其他正当利益»]
      { required := [.«欧洲经济区或英国地区», .«适宜说明»] }] (sources := [31183])

-- 同意 · 欧洲经济区或英国地区时，平台可能在合同外事先征同意
def paragraph_32965 : Clause :=
  clause 32965 "@32965" "7377c2c80dc2c1e4" [
    express .provider .possibility .user [.«在合同外事先征同意»] { required := [.«欧洲经济区或英国地区»] },
    express .user .permission .provider [.«自愿同意或拒绝且无不良后果»]
      { required := [.«欧洲经济区或英国地区», .«另征同意»] }] (sources := [31183])

-- 告知 · 欧洲经济区或英国地区，为法定要求索取信息或为订约索取信息时，平台应说明要求强制性及可能后果
def paragraph_33247 : Clause :=
  clause 33247 "@33247" "8c49f18706e94e54" [
    express .provider .duty .user [.«说明要求强制性及可能后果»]
      { required := [.«欧洲经济区或英国地区»],
        alternatives := [.«为法定要求索取信息», .«为订约索取信息»] },
    express .user .possibility .provider [.«需提供资料才可用全部功能»] { required := [.«欧洲经济区或英国地区»] }]

-- 表格 · 按具体资料情境定位欧英处理目的和依据
def paragraph_33823 : Clause :=
  clause 33823 "@33823" "bbcc729164d8b74e" [] (reason := "按具体资料情境定位欧英处理目的和依据")

-- 表头 · 目的
def paragraph_34080 : Clause :=
  clause 34080 "@34080" "56bebc4dd654740d" [] (reason := "目的")

-- 表头 · 个人信息类型
def paragraph_34088 : Clause :=
  clause 34088 "@34088" "18c375441eb0837a" [] (reason := "个人信息类型")

-- 表头 · 处理基础及利益
def paragraph_34117 : Clause :=
  clause 34117 "@34117" "b2f1d37d7c55877f" [] (reason := "处理基础及利益")

-- 注册 · 欧洲经济区或英国地区时，平台对应的效果为核实买方注册
def paragraph_34185 : Clause :=
  clause 34185 "@34185" "08d90261c55f0c5c" [
    express .provider .effect .user [.«核实买方注册»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 目的 · 建立管理买方账户
def paragraph_34256 : Clause :=
  clause 34256 "@34256" "15af1d8cfcb9e91d" [] (sources := [34185]) (reason := "建立管理买方账户")

-- 目的 · 账户安全监测评估
def paragraph_34306 : Clause :=
  clause 34306 "@34306" "8d50f88f93f1e7ad" [] (sources := [34185]) (reason := "账户安全监测评估")

-- 资料 · 基础账号和档案
def paragraph_34357 : Clause :=
  clause 34357 "@34357" "77f292e6a8578207" [] (sources := [34185]) (reason := "基础账号和档案")

-- 资料 · 社媒资料
def paragraph_34396 : Clause :=
  clause 34396 "@34396" "073d48780bf7cc69" [] (sources := [34185]) (reason := "社媒资料")

-- 资料 · 平台使用
def paragraph_34430 : Clause :=
  clause 34430 "@34430" "8de714cea4991780" [] (sources := [34185]) (reason := "平台使用")

-- 依据 · 欧洲经济区或英国地区且核实买方注册且法律要求时，平台对应的效果为依法律义务处理
def paragraph_34457 : Clause :=
  clause 34457 "@34457" "46fbb74ccd190779" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«欧洲经济区或英国地区», .«核实买方注册», .«法律要求»] }] (sources := [34185])

-- 依据 · 欧洲经济区或英国地区且核实买方注册且履约必要时，平台对应的效果为依履约处理
def paragraph_34477 : Clause :=
  clause 34477 "@34477" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«核实买方注册», .«履约必要»] }] (sources := [34185])

-- 依据 · 欧洲经济区或英国地区且核实买方注册且其他情况下有必要时，平台对应的效果为依运行保护与安全正当利益处理
def paragraph_34515 : Clause :=
  clause 34515 "@34515" "0607986b0a756fff" [
    express .provider .effect .user [.«依运行保护与安全正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«核实买方注册», .«其他情况下有必要»] }] (sources := [34185])

-- 注册 · 欧洲经济区或英国地区时，平台对应的效果为核实卖方注册资格
def paragraph_34758 : Clause :=
  clause 34758 "@34758" "ddb197223bb81e1e" [
    express .provider .effect .user [.«核实卖方注册资格»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 目的 · 建立管理卖方账户
def paragraph_34845 : Clause :=
  clause 34845 "@34845" "0241f72b20a4ea79" [] (sources := [34758]) (reason := "建立管理卖方账户")

-- 目的 · 监测评估账户安全与交易风险
def paragraph_34893 : Clause :=
  clause 34893 "@34893" "5b01bf2fad8ea1bd" [] (sources := [34758]) (reason := "监测评估账户安全与交易风险")

-- 目的 · 反欺诈安全客户及反洗钱检查
def paragraph_34960 : Clause :=
  clause 34960 "@34960" "97e92aeeac86aa1f" [] (sources := [34758]) (reason := "反欺诈安全客户及反洗钱检查")

-- 资料 · 卖方账户
def paragraph_35045 : Clause :=
  clause 35045 "@35045" "bb4cb9abbc6972f3" [] (sources := [34758]) (reason := "卖方账户")

-- 资料 · 卖方业务
def paragraph_35073 : Clause :=
  clause 35073 "@35073" "b1d46dbdc6f54053" [] (sources := [34758]) (reason := "卖方业务")

-- 资料 · 卖方支付
def paragraph_35102 : Clause :=
  clause 35102 "@35102" "e2baaec13af5f522" [] (sources := [34758]) (reason := "卖方支付")

-- 资料 · 卖方联系
def paragraph_35130 : Clause :=
  clause 35130 "@35130" "ac96e0ceadce9d82" [] (sources := [34758]) (reason := "卖方联系")

-- 依据 · 欧洲经济区或英国地区且核实卖方注册资格且法律要求时，平台对应的效果为依法律义务处理
def paragraph_35158 : Clause :=
  clause 35158 "@35158" "46fbb74ccd190779" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«欧洲经济区或英国地区», .«核实卖方注册资格», .«法律要求»] }] (sources := [34758])

-- 依据 · 欧洲经济区或英国地区且核实卖方注册资格且履约必要时，平台对应的效果为依履约处理
def paragraph_35178 : Clause :=
  clause 35178 "@35178" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«核实卖方注册资格», .«履约必要»] }] (sources := [34758])

-- 依据 · 欧洲经济区或英国地区且核实卖方注册资格且正当利益必要时，平台对应的效果为依运行保护与安全正当利益处理
def paragraph_35216 : Clause :=
  clause 35216 "@35216" "0199c4271c26e28b" [
    express .provider .effect .user [.«依运行保护与安全正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«核实卖方注册资格», .«正当利益必要»] }] (sources := [34758])

-- 支付 · 欧洲经济区或英国地区时，平台对应的效果为交易支付履行
def paragraph_35448 : Clause :=
  clause 35448 "@35448" "94d2c504372d6162" [
    express .provider .effect .user [.«交易支付履行»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 目的 · 完成支付
def paragraph_35510 : Clause :=
  clause 35510 "@35510" "8cc3d96654c2eec2" [] (sources := [35448]) (reason := "完成支付")

-- 目的 · 个人企业核实和反欺诈
def paragraph_35590 : Clause :=
  clause 35590 "@35590" "81869eaf66729f8c" [] (sources := [35448]) (reason := "个人企业核实和反欺诈")

-- 资料 · 支付
def paragraph_35705 : Clause :=
  clause 35705 "@35705" "f6abac1c63d3eab7" [] (sources := [35448]) (reason := "支付")

-- 资料 · 订单物流
def paragraph_35726 : Clause :=
  clause 35726 "@35726" "a8a365151a455992" [] (sources := [35448]) (reason := "订单物流")

-- 依据 · 欧洲经济区或英国地区且支付履行且法律要求时，平台对应的效果为依法律义务处理
def paragraph_35759 : Clause :=
  clause 35759 "@35759" "d6aaf136cfda5581" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«欧洲经济区或英国地区», .«支付履行», .«法律要求»] }] (sources := [35448])

-- 依据 · 欧洲经济区或英国地区且支付履行且履约必要时，平台对应的效果为依履约处理
def paragraph_35779 : Clause :=
  clause 35779 "@35779" "90460e0729ea2fd6" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«支付履行», .«履约必要»] }] (sources := [35448])

-- 依据 · 欧洲经济区或英国地区且支付履行且非订履约必要沟通时，平台对应的效果为依运营沟通正当利益处理
def paragraph_35819 : Clause :=
  clause 35819 "@35819" "18d4bda2df5105e8" [
    express .provider .effect .user [.«依运营沟通正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«支付履行», .«非订履约必要沟通»] }] (sources := [35448])

-- 依据 · 欧洲经济区或英国地区且支付履行且正当利益必要时，平台对应的效果为依运行保护与安全正当利益处理
def paragraph_36030 : Clause :=
  clause 36030 "@36030" "0199c4271c26e28b" [
    express .provider .effect .user [.«依运行保护与安全正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«支付履行», .«正当利益必要»] }] (sources := [35448])

-- 物流 · 欧洲经济区或英国地区时，平台对应的效果为交易物流配送履行
def paragraph_36262 : Clause :=
  clause 36262 "@36262" "f81bf9ba1df9dac1" [
    express .provider .effect .user [.«交易物流配送履行»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 目的 · 物流交付与清关
def paragraph_36341 : Clause :=
  clause 36341 "@36341" "b3a3f1173f844611" [] (sources := [36262]) (reason := "物流交付与清关")

-- 目的 · 交易欺诈物流风控
def paragraph_36470 : Clause :=
  clause 36470 "@36470" "1d24523f1426fd71" [] (sources := [36262]) (reason := "交易欺诈物流风控")

-- 目的 · 售后身份和购买核实
def paragraph_36543 : Clause :=
  clause 36543 "@36543" "be06982fbaf047df" [] (sources := [36262]) (reason := "售后身份和购买核实")

-- 资料 · 订单物流
def paragraph_36650 : Clause :=
  clause 36650 "@36650" "2cf229f98583602a" [] (sources := [36262]) (reason := "订单物流")

-- 依据 · 欧洲经济区或英国地区且物流履行且法律要求时，平台对应的效果为依法律义务处理
def paragraph_36682 : Clause :=
  clause 36682 "@36682" "d6aaf136cfda5581" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«欧洲经济区或英国地区», .«物流履行», .«法律要求»] }] (sources := [36262])

-- 依据 · 欧洲经济区或英国地区且物流履行且履约必要时，平台对应的效果为依履约处理
def paragraph_36702 : Clause :=
  clause 36702 "@36702" "90460e0729ea2fd6" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«物流履行», .«履约必要»] }] (sources := [36262])

-- 依据 · 欧洲经济区或英国地区且物流履行且非订履约必要沟通时，平台对应的效果为依运营沟通正当利益处理
def paragraph_36742 : Clause :=
  clause 36742 "@36742" "18d4bda2df5105e8" [
    express .provider .effect .user [.«依运营沟通正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«物流履行», .«非订履约必要沟通»] }] (sources := [36262])

-- 依据 · 欧洲经济区或英国地区且物流履行且正当利益必要时，平台对应的效果为依运行保护与安全正当利益处理
def paragraph_36953 : Clause :=
  clause 36953 "@36953" "92a943fa91ab3155" [
    express .provider .effect .user [.«依运行保护与安全正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«物流履行», .«正当利益必要»] }] (sources := [36262])

-- 达人 · 欧洲经济区或英国地区时，平台对应的效果为核验达人资格
def paragraph_37183 : Clause :=
  clause 37183 "@37183" "d0fccc21f52ea7d1" [
    express .provider .effect .user [.«核验达人资格»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 资料 · 社媒档案
def paragraph_37247 : Clause :=
  clause 37247 "@37247" "55b73f50d4d22917" [] (sources := [37183]) (reason := "社媒档案")

-- 依据 · 欧洲经济区或英国地区且核验达人资格且履约必要时，平台对应的效果为依履约处理
def paragraph_37280 : Clause :=
  clause 37280 "@37280" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«核验达人资格», .«履约必要»] }] (sources := [37183])

-- 商业 · 欧洲经济区或英国地区且商业项目适用时，平台对应的效果为核验拟代发或小卖家商业买家资格
def paragraph_37318 : Clause :=
  clause 37318 "@37318" "f296299ae5ec4cd5" [
    express .provider .effect .user [.«核验拟代发或小卖家商业买家资格»]
      { required := [.«欧洲经济区或英国地区», .«商业项目适用»] }] (sources := [33823])

-- 资料 · 企业信息
def paragraph_37503 : Clause :=
  clause 37503 "@37503" "a4ef64742358738a" [] (sources := [37318]) (reason := "企业信息")

-- 依据 · 欧洲经济区或英国地区且核验商业买家资格且履约必要时，平台对应的效果为依履约处理
def paragraph_37524 : Clause :=
  clause 37524 "@37524" "648bd8159cb6f30b" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«核验商业买家资格», .«履约必要»] }] (sources := [37318])

-- 客服 · 欧洲经济区或英国地区时，平台对应的效果为提供客服支持
def paragraph_37564 : Clause :=
  clause 37564 "@37564" "1e5370099d190c67" [
    express .provider .effect .user [.«提供客服支持»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 目的 · 系统开发
def paragraph_37630 : Clause :=
  clause 37630 "@37630" "f82e13d84056529e" [] (sources := [37564]) (reason := "系统开发")

-- 目的 · 热线
def paragraph_37651 : Clause :=
  clause 37651 "@37651" "2ea61e2c5fd481c2" [] (sources := [37564]) (reason := "热线")

-- 目的 · 人员配置
def paragraph_37671 : Clause :=
  clause 37671 "@37671" "f06c51489991af02" [] (sources := [37564]) (reason := "人员配置")

-- 目的 · 舆情监测回应
def paragraph_37682 : Clause :=
  clause 37682 "@37682" "ea412de74ed312e1" [] (sources := [37564]) (reason := "舆情监测回应")

-- 目的 · 保修售后身份及购买核实
def paragraph_37745 : Clause :=
  clause 37745 "@37745" "839fcd0da48ff0f6" [] (sources := [37564]) (reason := "保修售后身份及购买核实")

-- 资料 · 投诉
def paragraph_37852 : Clause :=
  clause 37852 "@37852" "4581efb73441972a" [] (sources := [37564]) (reason := "投诉")

-- 资料 · 往来
def paragraph_37874 : Clause :=
  clause 37874 "@37874" "e14c50439350b3f5" [] (sources := [37564]) (reason := "往来")

-- 资料 · 基本账号资料
def paragraph_37901 : Clause :=
  clause 37901 "@37901" "9ed67f3221676b38" [] (sources := [37564]) (reason := "基本账号资料")

-- 资料 · 卖家账户
def paragraph_37939 : Clause :=
  clause 37939 "@37939" "bb4cb9abbc6972f3" [] (sources := [37564]) (reason := "卖家账户")

-- 资料 · 卖家业务
def paragraph_37967 : Clause :=
  clause 37967 "@37967" "b1d46dbdc6f54053" [] (sources := [37564]) (reason := "卖家业务")

-- 资料 · 卖家支付
def paragraph_37996 : Clause :=
  clause 37996 "@37996" "e2baaec13af5f522" [] (sources := [37564]) (reason := "卖家支付")

-- 资料 · 卖家联系
def paragraph_38024 : Clause :=
  clause 38024 "@38024" "ac96e0ceadce9d82" [] (sources := [37564]) (reason := "卖家联系")

-- 资料 · 支付
def paragraph_38052 : Clause :=
  clause 38052 "@38052" "f6abac1c63d3eab7" [] (sources := [37564]) (reason := "支付")

-- 资料 · 订单物流
def paragraph_38073 : Clause :=
  clause 38073 "@38073" "a8a365151a455992" [] (sources := [37564]) (reason := "订单物流")

-- 依据 · 欧洲经济区或英国地区且客服支持且履约必要时，平台对应的效果为依履约处理
def paragraph_38106 : Clause :=
  clause 38106 "@38106" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«客服支持», .«履约必要»] }] (sources := [37564])

-- 依据 · 欧洲经济区或英国地区且客服支持，保护索赔抗辩利益或非订履约必要沟通时，平台对应的效果为依正当利益处理
def paragraph_38144 : Clause :=
  clause 38144 "@38144" "ab32f2a8938964d7" [
    express .provider .effect .user [.«依正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«客服支持»],
        alternatives := [.«保护索赔抗辩利益», .«非订履约必要沟通»] }] (sources := [37564])

-- 依据 · 欧洲经济区或英国地区且客服支持且依法须核实身份时，平台对应的效果为依法律义务处理
def paragraph_38386 : Clause :=
  clause 38386 "@38386" "ed9470bdf6f04541" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«欧洲经济区或英国地区», .«客服支持», .«依法须核实身份»] }] (sources := [37564])

-- 平台 · 欧洲经济区或英国地区时，平台对应的效果为支持平台沟通交易支付提现及物流
def paragraph_38483 : Clause :=
  clause 38483 "@38483" "0bd63b24350a629d" [
    express .provider .effect .user [.«支持平台沟通交易支付提现及物流»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 资料 · 购买
def paragraph_38770 : Clause :=
  clause 38770 "@38770" "110a24869fa75a11" [] (sources := [38483]) (reason := "购买")

-- 资料 · 往来
def paragraph_38791 : Clause :=
  clause 38791 "@38791" "e14c50439350b3f5" [] (sources := [38483]) (reason := "往来")

-- 资料 · 投诉
def paragraph_38818 : Clause :=
  clause 38818 "@38818" "4581efb73441972a" [] (sources := [38483]) (reason := "投诉")

-- 依据 · 欧洲经济区或英国地区且支持平台服务且履约必要时，平台对应的效果为依履约处理
def paragraph_38840 : Clause :=
  clause 38840 "@38840" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«支持平台服务», .«履约必要»] }] (sources := [38483])

-- 依据 · 欧洲经济区或英国地区且支持平台服务且非订履约必要沟通时，平台对应的效果为依运营沟通正当利益处理
def paragraph_38878 : Clause :=
  clause 38878 "@38878" "2dea2ace40e3604f" [
    express .provider .effect .user [.«依运营沟通正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«支持平台服务», .«非订履约必要沟通»] }] (sources := [38483])

-- 使用 · 欧洲经济区或英国地区时，平台对应的效果为提供一般使用
def paragraph_39074 : Clause :=
  clause 39074 "@39074" "2d0a07c58b9f7b6b" [
    express .provider .effect .user [.«提供一般使用»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 目的 · 基本功能
def paragraph_39128 : Clause :=
  clause 39128 "@39128" "82c0e98aaf12d0bf" [] (sources := [39074]) (reason := "基本功能")

-- 目的 · 推荐个性化营销广告
def paragraph_39177 : Clause :=
  clause 39177 "@39177" "bb770c4009fbf8a1" [] (sources := [39074]) (reason := "推荐个性化营销广告")

-- 资料 · 平台使用
def paragraph_39339 : Clause :=
  clause 39339 "@39339" "725f6f30df394957" [] (sources := [39074]) (reason := "平台使用")

-- 资料 · 推断
def paragraph_39367 : Clause :=
  clause 39367 "@39367" "acf474b483c1f502" [] (sources := [39074]) (reason := "推断")

-- 资料 · 可选一般个人数据
def paragraph_39388 : Clause :=
  clause 39388 "@39388" "08a053545c4d478a" [] (sources := [39074]) (reason := "可选一般个人数据")

-- 依据 · 欧洲经济区或英国地区且一般平台使用且法律要求同意时，平台对应的效果为依同意处理
def paragraph_39428 : Clause :=
  clause 39428 "@39428" "589e1bd1547f22d1" [
    express .provider .effect .user [.«依同意处理»]
      { required := [.«欧洲经济区或英国地区», .«一般平台使用», .«法律要求同意»] }] (sources := [39074])

-- 依据 · 欧洲经济区或英国地区且一般平台使用且其他情况下有必要时，平台对应的效果为依运营沟通正当利益处理
def paragraph_39477 : Clause :=
  clause 39477 "@39477" "60dd8ac3105b41b0" [
    express .provider .effect .user [.«依运营沟通正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«一般平台使用», .«其他情况下有必要»] }] (sources := [39074])

-- 依据 · 欧洲经济区或英国地区且一般平台使用且履约必要时，平台对应的效果为依履约处理
def paragraph_39584 : Clause :=
  clause 39584 "@39584" "648bd8159cb6f30b" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«一般平台使用», .«履约必要»] }] (sources := [39074])

-- 清关 · 欧洲经济区或英国地区且经平台申请时，平台对应的效果为支持申报清关
def paragraph_39624 : Clause :=
  clause 39624 "@39624" "0944583ecc8c4190" [
    express .provider .effect .user [.«支持申报清关»]
      { required := [.«欧洲经济区或英国地区», .«经平台申请»] }] (sources := [33823])

-- 资料 · 买家联系
def paragraph_39722 : Clause :=
  clause 39722 "@39722" "73d8b96dacfa5bc6" [] (sources := [39624]) (reason := "买家联系")

-- 资料 · 买家支付
def paragraph_39748 : Clause :=
  clause 39748 "@39748" "995f1b51a8cf85f9" [] (sources := [39624]) (reason := "买家支付")

-- 资料 · 购买
def paragraph_39774 : Clause :=
  clause 39774 "@39774" "110a24869fa75a11" [] (sources := [39624]) (reason := "购买")

-- 资料 · 卖方业务
def paragraph_39795 : Clause :=
  clause 39795 "@39795" "8a7786b772f606c3" [] (sources := [39624]) (reason := "卖方业务")

-- 资料 · 卖方支付
def paragraph_39823 : Clause :=
  clause 39823 "@39823" "bd6d082eb1d7117b" [] (sources := [39624]) (reason := "卖方支付")

-- 资料 · 产品
def paragraph_39850 : Clause :=
  clause 39850 "@39850" "7ab447f831084668" [] (sources := [39624]) (reason := "产品")

-- 资料 · 卖方联系
def paragraph_39870 : Clause :=
  clause 39870 "@39870" "14a361c0f44f2373" [] (sources := [39624]) (reason := "卖方联系")

-- 依据 · 欧洲经济区或英国地区且清关且履约必要时，平台对应的效果为依履约处理
def paragraph_39897 : Clause :=
  clause 39897 "@39897" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«清关», .«履约必要»] }] (sources := [39624])

-- 依据 · 欧洲经济区或英国地区且清关且法律要求时，平台对应的效果为依法律义务处理
def paragraph_39935 : Clause :=
  clause 39935 "@39935" "46fbb74ccd190779" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«欧洲经济区或英国地区», .«清关», .«法律要求»] }] (sources := [39624])

-- 依据 · 欧洲经济区或英国地区且清关且非订履约必要沟通时，平台对应的效果为依运营沟通正当利益处理
def paragraph_39955 : Clause :=
  clause 39955 "@39955" "4be413d0f1a71116" [
    express .provider .effect .user [.«依运营沟通正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«清关», .«非订履约必要沟通»] }] (sources := [39624])

-- 权益 · 欧洲经济区或英国地区且适用会员活动时，平台对应的效果为提供优惠奖励及会员价
def paragraph_40148 : Clause :=
  clause 40148 "@40148" "f0157f3ae419465e" [
    express .provider .effect .user [.«提供优惠奖励及会员价»]
      { required := [.«欧洲经济区或英国地区», .«适用会员活动»] }] (sources := [33823])

-- 资料 · 基本账户档案
def paragraph_40393 : Clause :=
  clause 40393 "@40393" "94b219c9b06b7c57" [] (sources := [40148]) (reason := "基本账户档案")

-- 资料 · 支付
def paragraph_40432 : Clause :=
  clause 40432 "@40432" "f9167dce356cd98e" [] (sources := [40148]) (reason := "支付")

-- 资料 · 订单物流
def paragraph_40453 : Clause :=
  clause 40453 "@40453" "238d697bc57f3833" [] (sources := [40148]) (reason := "订单物流")

-- 资料 · 一般个人资料
def paragraph_40486 : Clause :=
  clause 40486 "@40486" "0c90852ba7e2631d" [] (sources := [40148]) (reason := "一般个人资料")

-- 依据 · 欧洲经济区或英国地区且适用会员活动且法律要求同意时，平台对应的效果为依同意处理
def paragraph_40515 : Clause :=
  clause 40515 "@40515" "afb8e78233e129bb" [
    express .provider .effect .user [.«依同意处理»]
      { required := [.«欧洲经济区或英国地区», .«适用会员活动», .«法律要求同意»] }] (sources := [40148])

-- 依据 · 欧洲经济区或英国地区且适用会员活动且其他情况下有必要时，平台对应的效果为依运营沟通正当利益处理
def paragraph_40563 : Clause :=
  clause 40563 "@40563" "414b584b5249f16a" [
    express .provider .effect .user [.«依运营沟通正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«适用会员活动», .«其他情况下有必要»] }] (sources := [40148])

-- 依据 · 欧洲经济区或英国地区且适用会员活动且履约必要时，平台对应的效果为依履约处理
def paragraph_40668 : Clause :=
  clause 40668 "@40668" "5771a108a38aac9e" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«欧洲经济区或英国地区», .«适用会员活动», .«履约必要»] }] (sources := [40148])

-- 站外 · 欧洲经济区或英国地区时，平台对应的效果为站外个性广告引流
def paragraph_40706 : Clause :=
  clause 40706 "@40706" "003f24eeb7a288f6" [
    express .provider .effect .user [.«站外个性广告引流»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 资料 · 推断
def paragraph_40832 : Clause :=
  clause 40832 "@40832" "2bde4821a33e03eb" [] (sources := [40706]) (reason := "推断")

-- 依据 · 欧洲经济区或英国地区且站外广告且法律要求同意时，平台对应的效果为依同意处理
def paragraph_40852 : Clause :=
  clause 40852 "@40852" "44fd8fa26235d1a5" [
    express .provider .effect .user [.«依同意处理»]
      { required := [.«欧洲经济区或英国地区», .«站外广告», .«法律要求同意»] }] (sources := [40706])

-- 依据 · 欧洲经济区或英国地区且站外广告，排除法律要求同意时，平台对应的效果为依推广正当利益处理
def paragraph_40901 : Clause :=
  clause 40901 "@40901" "bac9d8bfeb6d1a84" [
    express .provider .effect .user [.«依推广正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«站外广告»],
        excluded := [.«法律要求同意»] }] (sources := [40706])

-- 研究 · 欧洲经济区或英国地区时，平台对应的效果为安全及改进服务布局研究
def paragraph_41019 : Clause :=
  clause 41019 "@41019" "ccef6557bfaf02b3" [
    express .provider .effect .user [.«安全及改进服务布局研究»]
      { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 资料 · 问卷
def paragraph_41245 : Clause :=
  clause 41245 "@41245" "5419c924c9bc5490" [] (sources := [41019]) (reason := "问卷")

-- 资料 · 支付
def paragraph_41271 : Clause :=
  clause 41271 "@41271" "e8a21ac64e5d3723" [] (sources := [41019]) (reason := "支付")

-- 资料 · 订单物流
def paragraph_41291 : Clause :=
  clause 41291 "@41291" "fddfa31be71a0b5a" [] (sources := [41019]) (reason := "订单物流")

-- 资料 · 一般个人数据
def paragraph_41335 : Clause :=
  clause 41335 "@41335" "0c90852ba7e2631d" [] (sources := [41019]) (reason := "一般个人数据")

-- 依据 · 欧洲经济区或英国地区且平台研究分析且法律要求同意时，平台对应的效果为依同意处理
def paragraph_41364 : Clause :=
  clause 41364 "@41364" "44fd8fa26235d1a5" [
    express .provider .effect .user [.«依同意处理»]
      { required := [.«欧洲经济区或英国地区», .«平台研究分析», .«法律要求同意»] }] (sources := [41019])

-- 依据 · 欧洲经济区或英国地区且平台研究分析，排除法律要求同意时，平台对应的效果为依运营改进正当利益处理
def paragraph_41413 : Clause :=
  clause 41413 "@41413" "a56fe808a896a8c7" [
    express .provider .effect .user [.«依运营改进正当利益处理»]
      { required := [.«欧洲经济区或英国地区», .«平台研究分析»],
        excluded := [.«法律要求同意»] }] (sources := [41019])

-- 联系 · 欧洲经济区或英国地区时，平台对应的效果为寻找熟人
def paragraph_41512 : Clause :=
  clause 41512 "@41512" "49ff878e2f433da7" [
    express .provider .effect .user [.«寻找熟人»] { required := [.«欧洲经济区或英国地区»] }] (sources := [33823])

-- 资料 · 基本账户档案
def paragraph_41576 : Clause :=
  clause 41576 "@41576" "9ed67f3221676b38" [] (sources := [41512]) (reason := "基本账户档案")

-- 依据 · 欧洲经济区或英国地区且寻找熟人时，平台对应的效果为依运营正当利益或同意处理
def paragraph_41614 : Clause :=
  clause 41614 "@41614" "3310cbb3eb474add" [
    express .provider .effect .user [.«依运营正当利益或同意处理»]
      { required := [.«欧洲经济区或英国地区», .«寻找熟人»] }] (sources := [41512])

-- 反馈 · 欧洲经济区或英国地区时，用户可经P节咨询法律基础或报隐私问题
def paragraph_41687 : Clause :=
  clause 41687 "@41687" "51c21226dc30ec74" [
    express .user .permission .provider [.«经P节咨询法律基础或报隐私问题»] { required := [.«欧洲经济区或英国地区»] }]

-- 拒绝 · 欧洲经济区或英国地区时，用户可经P节拒绝或撤回同意
def paragraph_42067 : Clause :=
  clause 42067 "@42067" "af987c813d0fb14d" [
    express .user .permission .provider [.«经P节拒绝或撤回同意»] { required := [.«欧洲经济区或英国地区»] },
    express .user .possibility .provider [.«使用受限»] { required := [.«欧洲经济区或英国地区», .«拒绝或撤回同意»] }]

-- 权利 · 欧英权利清单
def paragraph_42366 : Clause :=
  clause 42366 "@42366" "fb08350beb0e5723" [] (reason := "欧英权利清单")

-- 行权 · 欧英居民时，用户可随时按P节联系行权
def paragraph_42378 : Clause :=
  clause 42378 "@42378" "c33e9c61a0939fbf" [
    express .user .permission .provider [.«随时按P节联系行权»] { required := [.«欧英居民»] }]

-- 访问 · 欧英居民时，用户可请求访问并确认处理
def paragraph_42595 : Clause :=
  clause 42595 "@42595" "dc4d1cab64360394" [
    express .user .claim .provider [.«访问并确认处理»] { required := [.«欧英居民»] }] (sources := [42378])

-- 更正 · 欧英居民时，用户可请求更正更新匿名化屏蔽删除
def paragraph_42684 : Clause :=
  clause 42684 "@42684" "07313413859ddfaa" [
    express .user .claim .provider [.«更正更新匿名化屏蔽删除»] { required := [.«欧英居民»] }] (sources := [42378])

-- 反对 · 欧英居民且基于正当利益时，用户可反对处理
def paragraph_42792 : Clause :=
  clause 42792 "@42792" "de4712a0bef24397" [
    express .user .permission .provider [.«反对处理»]
      { required := [.«欧英居民», .«基于正当利益»] }] (sources := [42378])

-- 限制 · 欧英居民且符合特定条件时，用户可请求限制处理或可携
def paragraph_42903 : Clause :=
  clause 42903 "@42903" "31eb427a47dc6d1c" [
    express .user .claim .provider [.«限制处理或可携»]
      { required := [.«欧英居民», .«符合特定条件»] }] (sources := [42378])

-- 退订 · 欧英居民时，用户可随时退订电邮或联系退出其他营销
def paragraph_43051 : Clause :=
  clause 43051 "@43051" "c174544e4492e4c3" [
    express .user .permission .provider [.«随时退订电邮或联系退出其他营销»]
      { required := [.«欧英居民»] }] (sources := [42378])

-- 撤回 · 欧英居民且基于同意时，用户可随时撤回
def paragraph_43427 : Clause :=
  clause 43427 "@43427" "3f612c1559096a30" [
    express .user .permission .provider [.«随时撤回»] { required := [.«欧英居民», .«基于同意»] },
    express .parties .effect .provider [.«不影响既往合法性及其他基础处理»]
      { required := [.«欧英居民», .«撤回同意»] }] (sources := [42378])

-- 复核 · 欧英居民且纯自动决定可能影响利益时，用户可请求复核纯自动决定
def paragraph_43812 : Clause :=
  clause 43812 "@43812" "ef7b818dfd60ce55" [
    express .user .claim .provider [.«复核纯自动决定»]
      { required := [.«欧英居民», .«纯自动决定可能影响利益»] }] (sources := [42378])

-- 投诉 · 欧英居民时，用户可向保护机关投诉
def paragraph_43937 : Clause :=
  clause 43937 "@43937" "d7f785454cf33e0a" [
    express .user .permission .authority [.«向保护机关投诉»] { required := [.«欧英居民»] },
    express .user .possibility .provider [.«部分机关要求先穷尽内部程序»]
      { required := [.«欧英居民»] }] (sources := [42378])

-- 答复 · 欧英地区行权时，平台应依法答复所有行权请求
def paragraph_44260 : Clause :=
  clause 44260 "@44260" "86f3b6144ad7208a" [
    express .provider .duty .user [.«依法答复所有行权请求»] { required := [.«欧英地区行权»] }]

-- 告知 · 欧英居民且知悉信息变化不准时，用户被建议通知平台更新更正
def paragraph_44416 : Clause :=
  clause 44416 "@44416" "67bf3719db392240" [
    express .user .advice .provider [.«通知平台更新更正»] { required := [.«欧英居民», .«知悉信息变化不准»] }]

-- 适用 · 美国居民时，双方对应的效果为美国州隐私说明补充前文
def paragraph_44602 : Clause :=
  clause 44602 "@44602" "e26e4f13beb06566" [
    express .parties .effect .provider [.«美国州隐私说明补充前文»] { required := [.«美国居民»] }]

-- 主体 · 美国居民且注册买家时，双方对应的效果为速卖通One为控制者
def paragraph_44826 : Clause :=
  clause 44826 "@44826" "f35431d746754e3a" [
    express .parties .effect .provider [.«速卖通One为控制者»] { required := [.«美国居民», .«注册买家»] },
    express .parties .effect .provider [.«速卖通美国公司为控制者»] { required := [.«美国居民», .«注册卖家»] },
    express .provider .effect .user [.«数据存于美国»] { required := [.«美国居民»] },
    express .otherUser .effect .user [.«卖方为购买及往来资料独立控制者»]
      { required := [.«美国居民», .«买方»] }]
    (needs := ["卖家隐私政策"])

-- 儿童 · 美国未成年人说明
def paragraph_45707 : Clause :=
  clause 45707 "@45707" "7971c0049ecae122" [] (reason := "美国未成年人说明")

-- 收集 · 美国居民时，平台对应的效果为非面向不意图或明知收集索取未满十八岁信息、不明知收集未满十三岁信息且无合理依据认为访问
def paragraph_45742 : Clause :=
  clause 45742 "@45742" "9401c027657c34ee" [
    express .provider .effect .user [.«非面向不意图或明知收集索取未满十八岁信息», .«不明知收集未满十三岁信息且无合理依据认为访问»]
      { required := [.«美国居民»] },
    express .user .advice .provider [.«联系美国行权或P节渠道»] { required := [.«怀疑未满十三岁者提供资料»] }]

-- 权利 · 美国权利
def paragraph_46358 : Clause :=
  clause 46358 "@46358" "8481e4bd3afa64c5" [] (reason := "美国权利")

-- 入口 · 美国居民时，用户可经隐私中心数据保护电邮或网站应用帮助中心行权
def paragraph_46370 : Clause :=
  clause 46370 "@46370" "12d6ad00aaf40e15" [
    express .user .permission .provider [.«经隐私中心数据保护电邮或网站应用帮助中心行权»] { required := [.«美国居民»] }]

-- 限制 · 美国居民时，双方对应的效果为美国列明权利受适用法例外限制
def paragraph_46600 : Clause :=
  clause 46600 "@46600" "0f6be7625baaecf6" [
    express .parties .effect .provider [.«美国列明权利受适用法例外限制»] { required := [.«美国居民»] }]

-- 访问 · 美国居民，排除适用法例外时，用户可请求确认是否处理并访问个人信息
def paragraph_46729 : Clause :=
  clause 46729 "@46729" "561827fbadb1b037" [
    express .user .claim .provider [.«确认是否处理并访问个人信息»]
      { required := [.«美国居民»],
        excluded := [.«适用法例外»] },
    express .user .possibility .provider [.«收到额外披露详情»]
      { required := [.«俄勒冈居民», .«提出访问请求»] }] (sources := [46600])

-- 携带 · 美国居民，排除适用法例外时，用户可请求获取可携易用格式信息
def paragraph_47050 : Clause :=
  clause 47050 "@47050" "7e9ce65606d27923" [
    express .user .claim .provider [.«获取可携易用格式信息»]
      { required := [.«美国居民»],
        excluded := [.«适用法例外»] }] (sources := [46600])

-- 更正 · 美国居民，排除适用法例外时，用户可请求请求更正不准确数据
def paragraph_47157 : Clause :=
  clause 47157 "@47157" "b60aab36ca4c185d" [
    express .user .claim .provider [.«请求更正不准确数据»]
      { required := [.«美国居民»],
        excluded := [.«适用法例外»] }] (sources := [46600])

-- 删除 · 美国居民，排除适用法例外时，用户可请求请求删除本人提供或被取得的数据
def paragraph_47251 : Clause :=
  clause 47251 "@47251" "35fcf5ca40dad9ba" [
    express .user .claim .provider [.«请求删除本人提供或被取得的数据»]
      { required := [.«美国居民»],
        excluded := [.«适用法例外»] }] (sources := [46600])

-- 退出 · 美国居民时，平台对应的效果为处理个性广告但不为金钱售个人数据
def paragraph_47358 : Clause :=
  clause 47358 "@47358" "4ecb655b37b72628" [
    express .provider .effect .user [.«处理个性广告但不为金钱售个人数据»] { required := [.«美国居民»] },
    express .provider .possibility .user [.«广告披露构成特定州出售或共享»] { required := [.«美国居民»] },
    express .user .permission .provider [.«随时经Cookie或隐私中心广告偏好退出个性广告处理»]
      { required := [.«美国居民»],
        excluded := [.«适用法例外»] }] (sources := [46600])

-- 申诉 · 美国居民且请求被拒时，用户可经隐私中心其他问题表单或电邮申诉
def paragraph_48202 : Clause :=
  clause 48202 "@48202" "995bf6991150f712" [
    express .user .permission .provider [.«经隐私中心其他问题表单或电邮申诉»] { required := [.«美国居民», .«请求被拒»] },
    express .user .possibility .provider [.«因选择导致部分服务受限或不可用»] { required := [.«美国居民»] },
    express .provider .effect .user [.«通常以既有联系方式核验请求»] { required := [.«美国居民»] },
    express .user .advice .provider [.«通过数据保护电邮联系»]
      { required := [.«美国居民»],
        alternatives := [.«无账户», .«依法获授权代理»] }] (sources := [46600])

-- 加州 · 仅限加州居民
def paragraph_48810 : Clause :=
  clause 48810 "@48810" "3777602909959561" [] (reason := "仅限加州居民")

-- 专节 · 加州居民且按CCPA处理时，双方对应的效果为加州披露补充A节
def paragraph_48831 : Clause :=
  clause 48831 "@48831" "eb8b276c82626691" [
    express .parties .effect .provider [.«加州披露补充A节»] { required := [.«加州居民», .«按CCPA处理»] }]

-- 期间 · 加州居民时，平台对应的效果为过去十二月收集使用或披露A节类别
def paragraph_49185 : Clause :=
  clause 49185 "@49185" "6ac6aed6160f1564" [
    express .provider .effect .user [.«过去十二月收集使用或披露A节类别»] { required := [.«加州居民»] }]

-- 类别 · 下列为当前或过去十二月列举
def paragraph_49391 : Clause :=
  clause 49391 "@49391" "01ba97860224d83a" [] (sources := [49185]) (reason := "下列为当前或过去十二月列举")

-- 标识 · 加州居民时，平台对应的效果为列姓名地址电邮账号IP等标识
def paragraph_49567 : Clause :=
  clause 49567 "@49567" "3722e726b9399698" [
    express .provider .effect .user [.«列姓名地址电邮账号IP等标识»]
      { required := [.«加州居民»] }] (sources := [49391])

-- 联系 · 加州居民时，平台对应的效果为列客户记录如联系信息
def paragraph_49667 : Clause :=
  clause 49667 "@49667" "2b2b8a272018de73" [
    express .provider .effect .user [.«列客户记录如联系信息»] { required := [.«加州居民»] }] (sources := [49391])

-- 商业 · 加州居民时，平台对应的效果为列交易及购买历史
def paragraph_49816 : Clause :=
  clause 49816 "@49816" "9cf33de8359f0e88" [
    express .provider .effect .user [.«列交易及购买历史»] { required := [.«加州居民»] }] (sources := [49391])

-- 网络 · 加州居民时，平台对应的效果为列浏览及互动
def paragraph_49896 : Clause :=
  clause 49896 "@49896" "43befb23560cfc85" [
    express .provider .effect .user [.«列浏览及互动»] { required := [.«加州居民»] }] (sources := [49391])

-- 地理 · 加州居民时，平台对应的效果为列概略位置
def paragraph_50006 : Clause :=
  clause 50006 "@50006" "6a2d2e40e7049e8e" [
    express .provider .effect .user [.«列概略位置»] { required := [.«加州居民»] }] (sources := [49391])

-- 音像 · 加州居民时，平台对应的效果为列客服相关音频电子视觉等记录
def paragraph_50061 : Clause :=
  clause 50061 "@50061" "a398ea9319034439" [
    express .provider .effect .user [.«列客服相关音频电子视觉等记录»]
      { required := [.«加州居民»] }] (sources := [49391])

-- 推断 · 加州居民时，平台对应的效果为列偏好特征等推断
def paragraph_50217 : Clause :=
  clause 50217 "@50217" "3098ff06614b40d1" [
    express .provider .effect .user [.«列偏好特征等推断»] { required := [.«加州居民»] }] (sources := [49391])

-- 敏感 · 加州居民且有限情形时，平台可能收集登录等敏感信息
def paragraph_50363 : Clause :=
  clause 50363 "@50363" "c775b7082f035868" [
    express .provider .possibility .user [.«收集登录等敏感信息»] { required := [.«加州居民», .«有限情形»] }]

-- 来源 · 加州居民时，平台可能经A节来源获取
def paragraph_50500 : Clause :=
  clause 50500 "@50500" "d15ec4a1808eedbe" [
    express .provider .possibility .user [.«经A节来源获取»] { required := [.«加州居民»] }]

-- 用途 · 加州居民时，双方对应的效果为商业目的见B节
def paragraph_50660 : Clause :=
  clause 50660 "@50660" "9ab3386ad377b773" [
    express .parties .effect .provider [.«商业目的见B节»] { required := [.«加州居民»] }]

-- 披露 · 加州居民时，平台对应的效果为按C节披露含允许分析广告方用Cookie等收集
def paragraph_50825 : Clause :=
  clause 50825 "@50825" "99edfcb2cf82c550" [
    express .provider .effect .user [.«按C节披露含允许分析广告方用Cookie等收集»] { required := [.«加州居民»] }]

-- 共享 · 加州居民时，平台对应的效果为不以金钱对价披露
def paragraph_51149 : Clause :=
  clause 51149 "@51149" "1dc2b0550d48344f" [
    express .provider .effect .user [.«不以金钱对价披露»] { required := [.«加州居民»] },
    express .provider .possibility .user [.«为评估改进营销经跟踪向广告分析系统社交等方共享标识使用数据推断»]
      { required := [.«加州居民»] },
    express .parties .effect .provider [.«使用政策所述出售及跨情境行为广告共享概念»] { required := [.«加州居民»] }]

-- 类别 · 加州居民时，平台可能共享标识设备位置商业行为及推断信息
def paragraph_52075 : Clause :=
  clause 52075 "@52075" "408b4e5038f52811" [
    express .provider .possibility .user [.«共享标识设备位置商业行为及推断信息»] { required := [.«加州居民»] }]

-- 退出 · 加州居民且广告跟踪披露构成出售或共享时，用户可随时经偏好退出相关Cookie
def paragraph_52284 : Clause :=
  clause 52284 "@52284" "7572c96321ae9455" [
    express .user .permission .provider [.«随时经偏好退出相关Cookie»]
      { required := [.«加州居民», .«广告跟踪披露构成出售或共享»] }]

-- 敏感 · 加州居民时，平台对应的效果为不出售或共享敏感个人信息
def paragraph_52694 : Clause :=
  clause 52694 "@52694" "df7c61a91f8c8b4c" [
    express .provider .effect .user [.«不出售或共享敏感个人信息»] { required := [.«加州居民»] },
    express .provider .effect .user [.«不出售或共享任何个人信息»] { required := [.«加州居民», .«已知未满十六岁»] }]

-- 将来 · 加州居民时，用户可经K或P联系退出未来出售
def paragraph_52871 : Clause :=
  clause 52871 "@52871" "83c7dde67109ff43" [
    express .user .permission .provider [.«经K或P联系退出未来出售»] { required := [.«加州居民»] }]

-- 权利 · 加州居民时，双方对应的效果为下列权利受适用法限制例外
def paragraph_53071 : Clause :=
  clause 53071 "@53071" "ef1b40c28eb9980c" [
    express .parties .effect .provider [.«下列权利受适用法限制例外»] { required := [.«加州居民»] }]

-- 访问 · 加州居民，排除适用法例外时，用户可请求请求知悉访问此前十二月所列信息
def paragraph_53249 : Clause :=
  clause 53249 "@53249" "c36735986318c225" [
    express .user .claim .provider [.«请求知悉访问此前十二月所列信息»]
      { required := [.«加州居民»],
        excluded := [.«适用法例外»] }] (sources := [53071])

-- 类别 · 收集的信息种类
def paragraph_53390 : Clause :=
  clause 53390 "@53390" "8c3a60aba16c3aab" [] (sources := [53249]) (reason := "收集的信息种类")

-- 来源 · 收集的来源类别
def paragraph_53460 : Clause :=
  clause 53460 "@53460" "c457fb35d87b78d1" [] (sources := [53249]) (reason := "收集的来源类别")

-- 目的 · 收集出售共享商业目的
def paragraph_53540 : Clause :=
  clause 53540 "@53540" "a98c66b56dddb0fa" [] (sources := [53249]) (reason := "收集出售共享商业目的")

-- 对象 · 披露出售共享的第三方类型
def paragraph_53648 : Clause :=
  clause 53648 "@53648" "01fcfe5b1466947e" [] (sources := [53249]) (reason := "披露出售共享的第三方类型")

-- 明细 · 收集的具体信息
def paragraph_53764 : Clause :=
  clause 53764 "@53764" "12ebac7e777f3145" [] (sources := [53249]) (reason := "收集的具体信息")

-- 携带 · 加州居民，排除适用法例外时，用户可请求以便携通用格式接收
def paragraph_53839 : Clause :=
  clause 53839 "@53839" "71345fc53250ddb6" [
    express .user .claim .provider [.«以便携通用格式接收»]
      { required := [.«加州居民»],
        excluded := [.«适用法例外»] }] (sources := [53071])

-- 更正 · 加州居民，排除适用法例外时，用户可请求要求更正本人提供的不准确资料
def paragraph_53935 : Clause :=
  clause 53935 "@53935" "ac6e2c0b0c212973" [
    express .user .claim .provider [.«要求更正本人提供的不准确资料»]
      { required := [.«加州居民»],
        excluded := [.«适用法例外»] }] (sources := [53071])

-- 删除 · 加州居民，排除适用法例外时，用户可能有权请求删除部分本人提供信息
def paragraph_54077 : Clause :=
  clause 54077 "@54077" "3e4da255d7e229ee" [
    express .user .possibility .provider [.«有权请求删除部分本人提供信息»]
      { required := [.«加州居民»],
        excluded := [.«适用法例外»] }] (sources := [53071])

-- 拒绝 · 加州居民，排除适用法例外时，用户可请求要求不向第三方出售共享
def paragraph_54193 : Clause :=
  clause 54193 "@54193" "2a7dfbc6015477e1" [
    express .user .claim .provider [.«要求不向第三方出售共享»]
      { required := [.«加州居民»],
        excluded := [.«适用法例外»] },
    express .user .permission .provider [.«随时经偏好退出相关Cookie»]
      { required := [.«加州居民», .«广告跟踪披露构成出售或共享»] }] (sources := [53071])

-- 敏感 · 加州居民时，平台对应的效果为不为推断特征或触发限制权目的使用披露敏感数据、未提供限制该处理入口
def paragraph_54857 : Clause :=
  clause 54857 "@54857" "6aec71987cf30efc" [
    express .provider .effect .user [.«不为推断特征或触发限制权目的使用披露敏感数据», .«未提供限制该处理入口»]
      { required := [.«加州居民»] }] (sources := [53071])

-- 歧视 · 加州居民时，用户可请求行权不受歧视
def paragraph_55235 : Clause :=
  clause 55235 "@55235" "d109c8d42fde3dc5" [
    express .user .claim .provider [.«行权不受歧视»] { required := [.«加州居民»] },
    express .provider .ban .user [.«因行权歧视»] { required := [.«加州居民», .«行使加州权利»] },
    express .provider .ban .user [.«差别价格或服务质量»]
      { required := [.«加州居民», .«行使加州权利»],
        excluded := [.«差别与信息相关», .«法律另许»] }] (sources := [53071])

-- 直销 · 加州居民且客户时，用户可请求了解第三方直销披露
def paragraph_55657 : Clause :=
  clause 55657 "@55657" "63d966bedba9fd9b" [
    express .user .claim .provider [.«了解第三方直销披露»] { required := [.«加州居民», .«客户»] },
    express .provider .effect .user [.«未获批准不向第三方为其自身直销共享»] { required := [.«加州居民», .«客户»] },
    express .user .advice .provider [.«经K或P咨询»]]

-- 信号 · 加州居民且客户时，用户可请求了解如何响应禁止跟踪设置
def paragraph_56250 : Clause :=
  clause 56250 "@56250" "77fbf3d6d49e7a32" [
    express .user .claim .provider [.«了解如何响应禁止跟踪设置»] { required := [.«加州居民», .«客户»] },
    express .provider .effect .user [.«不响应浏览器禁止跟踪设置并遵循本政策»] { required := [.«加州居民»] }]

-- 请求 · 美国地区申请程序
def paragraph_56811 : Clause :=
  clause 56811 "@56811" "976351b4a71a6a23" [] (reason := "美国地区申请程序")

-- 渠道 · 美国居民拟行权可走以下渠道
def paragraph_56845 : Clause :=
  clause 56845 "@56845" "e67044cc31a4c669" [] (reason := "美国居民拟行权可走以下渠道")

-- 中心 · 美国居民时，用户可经隐私中心行权
def paragraph_56976 : Clause :=
  clause 56976 "@56976" "d123a46ad405c4d3" [
    express .user .permission .provider [.«经隐私中心行权»] { required := [.«美国居民»] }] (sources := [56845])

-- 电邮 · 美国居民时，用户可经数据保护邮箱行权
def paragraph_57009 : Clause :=
  clause 57009 "@57009" "e9572021c9c7ec5b" [
    express .user .permission .provider [.«经数据保护邮箱行权»]
      { required := [.«美国居民»] }] (sources := [56845])

-- 客服 · 美国居民时，用户可经页尾或应用帮助中心客服行权
def paragraph_57063 : Clause :=
  clause 57063 "@57063" "fd5fb9a35bc62c34" [
    express .user .permission .provider [.«经页尾或应用帮助中心客服行权»]
      { required := [.«美国居民»] }] (sources := [56845])

-- 核实 · 美国居民且收到行权请求时，平台可要求足够身份资料含验证使用情况
def paragraph_57197 : Clause :=
  clause 57197 "@57197" "632ef4c218e3c8e1" [
    express .provider .permission .user [.«要求足够身份资料含验证使用情况»] { required := [.«美国居民», .«收到行权请求»] }]

-- 例外 · 美国居民且适用法例外时，平台可能有权部分或全部拒绝请求
def paragraph_57385 : Clause :=
  clause 57385 "@57385" "afb9f4df35c5de9a" [
    express .provider .possibility .user [.«有权部分或全部拒绝请求»] { required := [.«美国居民», .«适用法例外»] }]

-- 代理 · 美国居民且所在州允许且合法授权代理时，第三方可代交行权请求
def paragraph_57559 : Clause :=
  clause 57559 "@57559" "6716b4c2b0e1fa86" [
    express .external .permission .provider [.«代交行权请求»]
      { required := [.«美国居民», .«所在州允许», .«合法授权代理»] },
    express .provider .permission .user [.«要求签字授权本人直接核验或确认授权»] { required := [.«美国居民», .«通过代理»] }]

-- 期限 · 美国居民且请求已核实且通常情形，排除需要更多时间或适用法要求更短时，平台应收到起通常四十五日内答复
def paragraph_57887 : Clause :=
  clause 57887 "@57887" "0206563d5d707583" [
    express .provider .duty .user [.«收到起通常四十五日内答复»]
      { required := [.«美国居民», .«请求已核实», .«通常情形»],
        excluded := [.«需要更多时间», .«适用法要求更短»] },
    express .provider .duty .user [.«告知原因预计期限并至多再四十五日共九十日»]
      { required := [.«美国居民», .«请求已核实», .«需要更多时间»],
        excluded := [.«适用法要求更短»] },
    express .provider .duty .user [.«遵循较短法定期限»] { required := [.«美国居民», .«适用法要求更短»] }]

-- 巴西 · 巴西用户时，双方对应的效果为控制者为阿里新加坡电商并指定巴西保护官
def paragraph_58242 : Clause :=
  clause 58242 "@58242" "b5308ca8c72a8eec" [
    express .parties .effect .provider [.«控制者为阿里新加坡电商并指定巴西保护官»] { required := [.«巴西用户»] },
    express .provider .effect .user [.«数据存于美国»] { required := [.«巴西用户»] },
    express .otherUser .effect .user [.«卖家亦控制购买及沟通信息»] { required := [.«巴西用户», .«买方»] }]

-- 在地 · 巴西市场且境内处理时，双方对应的效果为适用巴西当地规则
def paragraph_59071 : Clause :=
  clause 59071 "L.(i)" "7b03c078c36627ac" [
    express .parties .effect .provider [.«适用巴西当地规则»]
      { required := [.«巴西市场», .«境内处理»] }] (sources := [58242])

-- 面向 · 巴西市场且面向境内个人提供处理时，双方对应的效果为适用巴西当地规则
def paragraph_59098 : Clause :=
  clause 59098 "L.(ii)" "7361f475b845e2ea" [
    express .parties .effect .provider [.«适用巴西当地规则»]
      { required := [.«巴西市场», .«面向境内个人提供处理»] }] (sources := [58242])

-- 来源 · 巴西市场且境内收集时，双方对应的效果为适用巴西当地规则
def paragraph_59208 : Clause :=
  clause 59208 "L.(iii)" "7722bac4793f1c3c" [
    express .parties .effect .provider [.«适用巴西当地规则»]
      { required := [.«巴西市场», .«境内收集»] }] (sources := [58242])

-- 信息 · 巴西用户时，平台可能按所用服务处理A节标识商业网络及推断
def paragraph_59472 : Clause :=
  clause 59472 "@59472" "eb46176dfa20d24b" [
    express .provider .possibility .user [.«按所用服务处理A节标识商业网络及推断»] { required := [.«巴西用户»] }]

-- 依据 · 巴西数据处理基础
def paragraph_59867 : Clause :=
  clause 59867 "@59867" "52caf2046d42ec7e" [] (reason := "巴西数据处理基础")

-- 条件 · 巴西用户时，平台对应的效果为依数据情境及巴西列举基础处理
def paragraph_59899 : Clause :=
  clause 59899 "@59899" "e9ef4dc8788ffd91" [
    express .provider .effect .user [.«依数据情境及巴西列举基础处理»] { required := [.«巴西用户»] }]

-- 履约 · 巴西用户且履约必要时，平台对应的效果为依履约处理
def paragraph_60209 : Clause :=
  clause 60209 "@60209" "f28f0d9ce17d6aef" [
    express .provider .effect .user [.«依履约处理»]
      { required := [.«巴西用户», .«履约必要»] }] (sources := [59899])

-- 合规 · 巴西用户且法律要求时，平台对应的效果为依法律义务处理
def paragraph_60449 : Clause :=
  clause 60449 "@60449" "16b83d130120c7b9" [
    express .provider .effect .user [.«依法律义务处理»]
      { required := [.«巴西用户», .«法律要求»] }] (sources := [59899])

-- 利益 · 巴西用户且正当利益必要时，平台对应的效果为为平台或第三方正当利益处理
def paragraph_60615 : Clause :=
  clause 60615 "@60615" "89f7826e4bf59576" [
    express .provider .effect .user [.«为平台或第三方正当利益处理»]
      { required := [.«巴西用户», .«正当利益必要»] }] (sources := [59899])

-- 同意 · 巴西用户且已同意时，平台对应的效果为依同意处理
def paragraph_60690 : Clause :=
  clause 60690 "@60690" "98b833e484dbd110" [
    express .provider .effect .user [.«依同意处理»]
      { required := [.«巴西用户», .«已同意»] }] (sources := [59899])

-- 程序 · 巴西用户且程序行权必要时，平台对应的效果为为司法行政仲裁行权处理
def paragraph_60715 : Clause :=
  clause 60715 "@60715" "35af2db657f5dbe2" [
    express .provider .effect .user [.«为司法行政仲裁行权处理»]
      { required := [.«巴西用户», .«程序行权必要»] }] (sources := [59899])

-- 生命 · 巴西用户且保护必要时，平台对应的效果为为本人及第三方生命身体安全处理
def paragraph_60819 : Clause :=
  clause 60819 "@60819" "d17e7488f2d0fa21" [
    express .provider .effect .user [.«为本人及第三方生命身体安全处理»]
      { required := [.«巴西用户», .«保护必要»] }] (sources := [59899])

-- 信用 · 巴西用户且信用保护目的时，平台对应的效果为依信用保护处理
def paragraph_60909 : Clause :=
  clause 60909 "@60909" "14983ffcf7e03658" [
    express .provider .effect .user [.«依信用保护处理»]
      { required := [.«巴西用户», .«信用保护目的»] }] (sources := [59899])

-- 其他 · 巴西用户且其他法定情形时，平台对应的效果为依法定其他情形处理
def paragraph_60948 : Clause :=
  clause 60948 "@60948" "b4af3de8ee50b4a9" [
    express .provider .effect .user [.«依法定其他情形处理»]
      { required := [.«巴西用户», .«其他法定情形»] }] (sources := [59899])

-- 说明 · 巴西用户且基于正当利益时，平台对应的效果为通常为运营沟通服务营销安全防欺诈
def paragraph_61019 : Clause :=
  clause 61019 "@61019" "ed7ddbbca5f85623" [
    express .provider .effect .user [.«通常为运营沟通服务营销安全防欺诈»] { required := [.«巴西用户», .«基于正当利益»] },
    express .provider .duty .user [.«适时说明其他正当利益»] { required := [.«巴西用户», .«适宜说明»] }]

-- 告知 · 巴西用户，为法定要求索取信息或为订约索取信息时，平台应说明要求强制性及可能后果
def paragraph_61719 : Clause :=
  clause 61719 "@61719" "54ac8599cc374e09" [
    express .provider .duty .user [.«说明要求强制性及可能后果»]
      { required := [.«巴西用户»],
        alternatives := [.«为法定要求索取信息», .«为订约索取信息»] },
    express .user .possibility .provider [.«需提供资料才可用全部功能»] { required := [.«巴西用户»] }]

-- 咨询 · 巴西用户时，用户可按P节查询法律基础
def paragraph_62286 : Clause :=
  clause 62286 "@62286" "d601b0c9037947de" [
    express .user .permission .provider [.«按P节查询法律基础»] { required := [.«巴西用户»] }]

-- 权利 · 巴西行权清单
def paragraph_62506 : Clause :=
  clause 62506 "@62506" "fb08350beb0e5723" [] (reason := "巴西行权清单")

-- 入口 · 巴西用户时，用户可随时按P节联系行权
def paragraph_62518 : Clause :=
  clause 62518 "@62518" "acd0f628213702b1" [
    express .user .permission .provider [.«随时按P节联系行权»] { required := [.«巴西用户»] }]

-- 访问 · 巴西用户时，用户可请求访问并确认处理
def paragraph_62691 : Clause :=
  clause 62691 "@62691" "ff86813e9c30bfa1" [
    express .user .claim .provider [.«访问并确认处理»] { required := [.«巴西用户»] }] (sources := [62518])

-- 更正 · 巴西用户时，用户可请求更正更新匿名化屏蔽删除
def paragraph_62773 : Clause :=
  clause 62773 "@62773" "07313413859ddfaa" [
    express .user .claim .provider [.«更正更新匿名化屏蔽删除»] { required := [.«巴西用户»] }] (sources := [62518])

-- 反对 · 巴西用户，基于正当利益或违法处理时，用户可反对处理
def paragraph_62881 : Clause :=
  clause 62881 "@62881" "98d77fe37878950a" [
    express .user .permission .provider [.«反对处理»]
      { required := [.«巴西用户»],
        alternatives := [.«基于正当利益», .«违法处理»] }] (sources := [62518])

-- 限制 · 巴西用户且符合特定条件时，用户可请求限制处理或可携
def paragraph_63054 : Clause :=
  clause 63054 "@63054" "ebc56bb17396f987" [
    express .user .claim .provider [.«限制处理或可携»]
      { required := [.«巴西用户», .«符合特定条件»] }] (sources := [62518])

-- 退订 · 巴西用户时，用户可随时退订电邮或联系退出其他营销
def paragraph_63209 : Clause :=
  clause 63209 "@63209" "d82c0db824ef3bdb" [
    express .user .permission .provider [.«随时退订电邮或联系退出其他营销»]
      { required := [.«巴西用户»] }] (sources := [62518])

-- 撤回 · 巴西用户且基于同意时，用户可随时撤回及请求删除
def paragraph_63607 : Clause :=
  clause 63607 "@63607" "c34793b976b1b216" [
    express .user .permission .provider [.«随时撤回及请求删除»] { required := [.«巴西用户», .«基于同意»] },
    express .parties .effect .provider [.«不影响既往合法性及其他基础处理»]
      { required := [.«巴西用户», .«撤回同意»] }] (sources := [62518])

-- 复核 · 巴西用户且纯自动决定可能影响利益时，用户可请求复核纯自动决定
def paragraph_64000 : Clause :=
  clause 64000 "@64000" "9ad384d74dab0a87" [
    express .user .claim .provider [.«复核纯自动决定»]
      { required := [.«巴西用户», .«纯自动决定可能影响利益»] }] (sources := [62518])

-- 投诉 · 巴西用户时，用户可向巴西数据保护机关投诉
def paragraph_64116 : Clause :=
  clause 64116 "@64116" "f174fb79d8262eb5" [
    express .user .permission .authority [.«向巴西数据保护机关投诉»]
      { required := [.«巴西用户»] }] (sources := [62518])

-- 携带 · 巴西用户时，用户可请求向另一提供方携转
def paragraph_64245 : Clause :=
  clause 64245 "@64245" "e699b56b2bd8d547" [
    express .user .claim .provider [.«向另一提供方携转»] { required := [.«巴西用户»] }] (sources := [62518])

-- 共享 · 巴西用户时，用户可请求查询共享对象
def paragraph_64331 : Clause :=
  clause 64331 "@64331" "da56713e2869873f" [
    express .user .claim .provider [.«查询共享对象»] { required := [.«巴西用户»] }] (sources := [62518])

-- 答复 · 巴西用户且收到行权请求时，平台应依法答复所有行权请求
def paragraph_64418 : Clause :=
  clause 64418 "@64418" "894e47c392d3e512" [
    express .provider .duty .user [.«依法答复所有行权请求»] { required := [.«巴西用户», .«收到行权请求»] },
    express .user .duty .provider [.«通知平台更新更正»] { required := [.«巴西用户», .«知悉信息变化不准»] }]

-- 代理 · 巴西用户时，用户可本人或授权代理经P节行权
def paragraph_64724 : Clause :=
  clause 64724 "@64724" "d5690ae5cd9ca5f9" [
    express .user .permission .provider [.«本人或授权代理经P节行权»] { required := [.«巴西用户»] },
    express .provider .permission .user [.«索取身份证明含使用信息验证»] { required := [.«巴西用户», .«收到行权请求»] }]

-- 墨西哥 · 墨西哥用户时，双方对应的效果为控制者为阿里新加坡电商
def paragraph_65097 : Clause :=
  clause 65097 "@65097" "595d49be7656764d" [
    express .parties .effect .provider [.«控制者为阿里新加坡电商»] { required := [.«墨西哥用户»] },
    express .otherUser .effect .user [.«卖家亦控制购买及沟通信息»] { required := [.«墨西哥用户», .«买方»] }]

-- 依据 · 墨西哥数据处理基础
def paragraph_65762 : Clause :=
  clause 65762 "@65762" "52caf2046d42ec7e" [] (reason := "墨西哥数据处理基础")

-- 同意 · 墨西哥用户，排除法律要求时，平台对应的效果为依同意处理
def paragraph_65794 : Clause :=
  clause 65794 "@65794" "1f336d3e2d366668" [
    express .provider .effect .user [.«依同意处理»] { required := [.«墨西哥用户»], excluded := [.«法律要求»] },
    express .provider .noDuty .user [.«取得同意»] { required := [.«墨西哥用户», .«法律要求»] }]

-- 使用 · 墨西哥用途
def paragraph_65957 : Clause :=
  clause 65957 "@65957" "756cf03e47d815cc" [] (reason := "墨西哥用途")

-- 次要 · 墨西哥用户时，双方对应的效果为定制广告及寻找熟人为次要目的其余B节为主要
def paragraph_65978 : Clause :=
  clause 65978 "@65978" "036f41d179a71854" [
    express .parties .effect .provider [.«定制广告及寻找熟人为次要目的其余B节为主要»] { required := [.«墨西哥用户»] }]

-- 退出 · 墨西哥用户时，用户可电邮或设置退出营销
def paragraph_66307 : Clause :=
  clause 66307 "@66307" "71e563d4075e935c" [
    express .user .permission .provider [.«电邮或设置退出营销»] { required := [.«墨西哥用户»] }]

-- 共享 · 墨西哥转移基础
def paragraph_66639 : Clause :=
  clause 66639 "@66639" "35337716bd498eff" [] (reason := "墨西哥转移基础")

-- 同意 · 墨西哥用户，商业伙伴或实际或潜在买受人时，平台应取得转移同意
def paragraph_66685 : Clause :=
  clause 66685 "@66685" "a30364f408a95d96" [
    express .provider .duty .user [.«取得转移同意»]
      { required := [.«墨西哥用户»],
        alternatives := [.«商业伙伴», .«实际或潜在买受人»] },
    express .user .effect .provider [.«同意向二类对象转移»] { required := [.«墨西哥用户», .«同意本政策»] }]

-- 其他 · 墨西哥用户时，平台无须向C节其余接收者披露共享另取同意
def paragraph_66998 : Clause :=
  clause 66998 "@66998" "74717be9a62eb862" [
    express .provider .noDuty .user [.«向C节其余接收者披露共享另取同意»] { required := [.«墨西哥用户»] }]

-- 权利 · 墨西哥行权
def paragraph_67205 : Clause :=
  clause 67205 "@67205" "fb08350beb0e5723" [] (reason := "墨西哥行权")

-- 范围 · 下列权利限本节
def paragraph_67217 : Clause :=
  clause 67217 "@67217" "6271d968a88def64" [] (reason := "下列权利限本节")

-- 访问 · 墨西哥用户时，用户可请求访问
def paragraph_67284 : Clause :=
  clause 67284 "M.i)" "b96efafad04900e2" [
    express .user .claim .provider [.«访问»] { required := [.«墨西哥用户»] }] (sources := [67217])

-- 更正 · 墨西哥用户时，用户可请求更正
def paragraph_67295 : Clause :=
  clause 67295 "M.ii)" "ed99d1c9355c491b" [
    express .user .claim .provider [.«更正»] { required := [.«墨西哥用户»] }] (sources := [67217])

-- 取消 · 墨西哥用户时，用户可请求取消
def paragraph_67314 : Clause :=
  clause 67314 "M.iii)" "d5e0c86e6e4f667b" [
    express .user .claim .provider [.«取消»] { required := [.«墨西哥用户»] }] (sources := [67217])

-- 反对 · 墨西哥用户时，用户可反对处理
def paragraph_67332 : Clause :=
  clause 67332 "M.iv)" "a13408a06f4ed98d" [
    express .user .permission .provider [.«反对处理»] { required := [.«墨西哥用户»] }] (sources := [67217])

-- 撤销 · 墨西哥用户时，用户可撤回同意
def paragraph_67347 : Clause :=
  clause 67347 "M.v)" "cec06da866589dfe" [
    express .user .permission .provider [.«撤回同意»] { required := [.«墨西哥用户»] }] (sources := [67217])

-- 限制 · 墨西哥用户时，用户可请求限制使用披露
def paragraph_67373 : Clause :=
  clause 67373 "M.vi)" "854aa26a7355bf7f" [
    express .user .claim .provider [.«限制使用披露»] { required := [.«墨西哥用户»] }] (sources := [67217])

-- 联系 · 墨西哥用户时，用户被建议按P节行权
def paragraph_67435 : Clause :=
  clause 67435 "@67435" "ac5e62ad15d6e866" [
    express .user .advice .provider [.«按P节行权»] { required := [.«墨西哥用户»] }]

-- 账号 · 墨西哥用户且提出行权请求时，用户应提供账号注册邮箱或电话
def paragraph_67620 : Clause :=
  clause 67620 "M.(i)" "32d0a46c053beb97" [
    express .user .duty .provider [.«提供账号注册邮箱或电话»]
      { required := [.«墨西哥用户», .«提出行权请求»] }] (sources := [67435])

-- 验证 · 墨西哥用户且提出行权请求时，用户应描述行权信息
def paragraph_67689 : Clause :=
  clause 67689 "M.(ii)" "f9c37607fd5c8900" [
    express .user .duty .provider [.«描述行权信息»] { required := [.«墨西哥用户», .«提出行权请求»] },
    express .user .duty .provider [.«用注册邮箱发出»] { required := [.«墨西哥用户», .«电邮行权»] },
    express .provider .effect .user [.«通过登录或注册邮箱核实»]
      { required := [.«墨西哥用户»] }] (sources := [67435])

-- 期限 · 墨西哥用户且收到完整请求，排除依法延长时，平台应二十日内答复能否受理
def paragraph_68026 : Clause :=
  clause 68026 "@68026" "0f9fc720a821d635" [
    express .provider .duty .user [.«二十日内答复能否受理»]
      { required := [.«墨西哥用户», .«收到完整请求»],
        excluded := [.«依法延长»] },
    express .provider .duty .user [.«依所述沟通回应日起十五日内作决定»]
      { required := [.«墨西哥用户», .«请求可受理»],
        excluded := [.«依法延长»] },
    express .provider .possibility .user [.«依法延长»] { required := [.«墨西哥用户»] },
    express .provider .duty .user [.«提供电子文件»] { required := [.«墨西哥用户», .«请求访问»] }]

-- 国际 · 以下支持全球运营
def paragraph_68441 : Clause :=
  clause 68441 "@68441" "300154190d27a3c7" [] (reason := "以下支持全球运营")

-- 存储 · A节信息服务器所在地
def paragraph_68475 : Clause :=
  clause 68475 "@68475" "db57eb5f16b782ec" [] (reason := "A节信息服务器所在地")

-- 大陆 · 位于大陆时，平台对应的效果为存于中国及新加坡
def paragraph_68589 : Clause :=
  clause 68589 "@68589" "4f1bf032c18e1011" [
    express .provider .effect .user [.«存于中国及新加坡»] { required := [.«位于大陆»] }] (sources := [68475])

-- 欧洲 · 位于欧盟或欧洲经济区时，平台对应的效果为存于德国及新加坡
def paragraph_68648 : Clause :=
  clause 68648 "@68648" "05879347bb425ee0" [
    express .provider .effect .user [.«存于德国及新加坡»]
      { required := [.«位于欧盟或欧洲经济区»] }] (sources := [68475])

-- 美洲 · 位于美国或位于巴西或位于墨西哥或位于美洲其他地区时，平台对应的效果为存于美国及新加坡
def paragraph_68701 : Clause :=
  clause 68701 "@68701" "b6c057e001c46a10" [
    express .provider .effect .user [.«存于美国及新加坡»]
      { alternatives := [.«位于美国», .«位于巴西», .«位于墨西哥», .«位于美洲其他地区»] }] (sources := [68475])

-- 韩国 · 位于韩国时，平台对应的效果为存于韩国及新加坡
def paragraph_68844 : Clause :=
  clause 68844 "@68844" "45e5b7820941da09" [
    express .provider .effect .user [.«存于韩国及新加坡»] { required := [.«位于韩国»] }] (sources := [68475])

-- 其他 · 其他地点，排除俄等指定地区用户时，平台对应的效果为存于新加坡
def paragraph_68906 : Clause :=
  clause 68906 "@68906" "8bc4c3372423b4dc" [
    express .provider .effect .user [.«存于新加坡»]
      { required := [.«其他地点»],
        excluded := [.«俄等指定地区用户»] }] (sources := [68475])

-- 远程 · 提供B节功能必要且严格控制授权批准时，平台对应的效果为给部分境外员工安全受限远程访问
def paragraph_68982 : Clause :=
  clause 68982 "@68982" "97d78aab8327126e" [
    express .provider .effect .user [.«给部分境外员工安全受限远程访问»] { required := [.«提供B节功能必要», .«严格控制授权批准»] }]

-- 披露 · 平台可能按C节披露给境外卖家买家伙伴等
def paragraph_69331 : Clause :=
  clause 69331 "@69331" "38dc79e9e4797bc6" [
    express .provider .possibility .user [.«按C节披露给境外卖家买家伙伴等»]]

-- 合规 · 接收信息时，第三方应依法处理并采取适当安全措施
def paragraph_69605 : Clause :=
  clause 69605 "@69605" "e7728ee4ce620b57" [
    express .external .duty .provider [.«依法处理并采取适当安全措施»]
      { required := [.«接收信息»] }] (sources := [69331])

-- 欧跨境 · 转出欧英瑞时，平台应确保充分保护
def paragraph_69775 : Clause :=
  clause 69775 "@69775" "100792c12e10b5e3" [
    express .provider .duty .user [.«确保充分保护»] { required := [.«转出欧英瑞»] }]

-- 充分 · 转出欧英瑞且存在充分性决定时，平台对应的效果为依充分性决定转移
def paragraph_69932 : Clause :=
  clause 69932 "@69932" "7ed7e5112264668d" [
    express .provider .effect .user [.«依充分性决定转移»]
      { required := [.«转出欧英瑞», .«存在充分性决定»] }] (sources := [69775])

-- 合同 · 转出欧英瑞且购买配送订单必要，排除存在充分性决定时，平台对应的效果为依第49条向商家履约方传购买信息
def paragraph_70315 : Clause :=
  clause 70315 "@70315" "5fb70262be2f28ec" [
    express .provider .effect .user [.«依第49条向商家履约方传购买信息»]
      { required := [.«转出欧英瑞», .«购买配送订单必要»],
        excluded := [.«存在充分性决定»] }] (sources := [69775])

-- 标准 · 转出欧英瑞，排除存在充分性决定或第49条适用时，平台对应的效果为以标准合同向部分集团及第三方转移
def paragraph_70734 : Clause :=
  clause 70734 "@70734" "49c03b1905bb49c6" [
    express .provider .effect .user [.«以标准合同向部分集团及第三方转移»]
      { required := [.«转出欧英瑞»],
        excluded := [.«存在充分性决定», .«第49条适用»] }] (sources := [69775])

-- 副本 · 用户可按P节索取充分性决定或标准条款副本
def paragraph_71284 : Clause :=
  clause 71284 "@71284" "15a80a8c4c09a87a" [
    express .user .permission .provider [.«按P节索取充分性决定或标准条款副本»]] (sources := [69775])

-- 评估 · 转出欧英瑞时，平台对应的效果为定期评估接收地框架及补充措施必要性
def paragraph_71437 : Clause :=
  clause 71437 "@71437" "8def4aace16a7529" [
    express .provider .effect .user [.«定期评估接收地框架及补充措施必要性»] { required := [.«转出欧英瑞»] }]

-- 语言 · 英文与其他语言版冲突时，双方适用顺序为英文本优先
def paragraph_71845 : Clause :=
  clause 71845 "@71845" "aecb48af8965a97c" [
    express .parties .priority .provider [.«英文本优先»]
      { required := [.«英文与其他语言版冲突»] }
      (takesPriority := ["速卖通隐私政策英文版"])]
    (needs := ["速卖通隐私政策英文版"])

-- 联系 · 已登录时，用户可登录后点击行权
def paragraph_72006 : Clause :=
  clause 72006 "@72006" "2179255933e8ea79" [
    express .user .permission .provider [.«登录后点击行权»] { required := [.«已登录»] },
    express .user .permission .provider [.«通过电邮联系数据保护官»]]

-- 表头 · 地区
def paragraph_72375 : Clause :=
  clause 72375 "@72375" "20c34973e50a3619" [] (reason := "地区")

-- 表头 · 代表
def paragraph_72389 : Clause :=
  clause 72389 "@72389" "06a2cababa40e4e1" [] (reason := "代表")

-- 表头 · 地址
def paragraph_72404 : Clause :=
  clause 72404 "@72404" "16e16d53dd2eeb20" [] (reason := "地址")

-- 表头 · 联系方式
def paragraph_72412 : Clause :=
  clause 72412 "@72412" "bb99ba94b01ece99" [] (reason := "联系方式")

-- 地区 · 韩国代表
def paragraph_72428 : Clause :=
  clause 72428 "@72428" "03dfcd881ba64acd" [] (reason := "韩国代表")

-- 名称 · 韩国速卖通公司
def paragraph_72434 : Clause :=
  clause 72434 "@72434" "1beac11af47849e2" [] (sources := [72428]) (reason := "韩国速卖通公司")

-- 人员 · 列两位代表
def paragraph_72467 : Clause :=
  clause 72467 "@72467" "2c72a2f8d14c4030" [] (sources := [72428]) (reason := "列两位代表")

-- 地址 · 首尔办事地址
def paragraph_72516 : Clause :=
  clause 72516 "@72516" "3a3c684ac23ba697" [] (sources := [72428]) (reason := "首尔办事地址")

-- 联系 · 韩国电话
def paragraph_72569 : Clause :=
  clause 72569 "@72569" "e45dbc36a0483e79" [] (sources := [72428]) (reason := "韩国电话")

-- 联系 · 韩国邮箱
def paragraph_72597 : Clause :=
  clause 72597 "@72597" "fd0fa5f9e459316c" [] (sources := [72428]) (reason := "韩国邮箱")

-- 地区 · 土耳其代表
def paragraph_72634 : Clause :=
  clause 72634 "@72634" "2c72739cc32fb150" [] (reason := "土耳其代表")

-- 主体 · KST公司
def paragraph_72642 : Clause :=
  clause 72642 "@72642" "c73df63c4f1e6a16" [] (sources := [72634]) (reason := "KST公司")

-- 地址 · 伊斯坦布尔地址
def paragraph_72691 : Clause :=
  clause 72691 "@72691" "f01c80ec79c9ed3c" [] (sources := [72634]) (reason := "伊斯坦布尔地址")

-- 联系 · 土耳其邮箱
def paragraph_72762 : Clause :=
  clause 72762 "@72762" "f27f6c80b5c0951e" [] (sources := [72634]) (reason := "土耳其邮箱")

def agreement : Agreement where
  version := "alibaba-aliexpress-privacy-us-470859ce4f813370"
  operator := "按所在地及身份区分杭州阿里巴巴广告、AliExpress E-Commerce One、AliExpress International (United States) Corporation 等"
  clauses := [
    paragraph_803, paragraph_917, paragraph_1138, paragraph_1579,
    paragraph_1680, paragraph_1862, paragraph_2201, paragraph_2378,
    paragraph_2771, paragraph_2860, paragraph_2946, paragraph_4106,
    paragraph_4317, paragraph_4353, paragraph_4688, paragraph_4771,
    paragraph_4785, paragraph_4802, paragraph_4840, paragraph_4939,
    paragraph_4959, paragraph_5074, paragraph_5106, paragraph_5444,
    paragraph_5466, paragraph_5690, paragraph_5711, paragraph_5835,
    paragraph_5862, paragraph_6040, paragraph_6069, paragraph_6409,
    paragraph_6458, paragraph_6675, paragraph_6732, paragraph_6986,
    paragraph_7149, paragraph_7163, paragraph_7180, paragraph_7207,
    paragraph_7229, paragraph_7257, paragraph_7620, paragraph_7647,
    paragraph_7746, paragraph_7766, paragraph_7853, paragraph_7880,
    paragraph_7940, paragraph_7981, paragraph_8198, paragraph_8224,
    paragraph_8434, paragraph_8643, paragraph_8670, paragraph_8778,
    paragraph_8821, paragraph_9224, paragraph_9238, paragraph_9255,
    paragraph_9285, paragraph_9518, paragraph_9545, paragraph_10150,
    paragraph_10191, paragraph_10550, paragraph_10571, paragraph_10714,
    paragraph_10732, paragraph_10901, paragraph_10949, paragraph_11197,
    paragraph_11422, paragraph_11516, paragraph_11530, paragraph_11547,
    paragraph_11580, paragraph_11913, paragraph_11936, paragraph_12141,
    paragraph_12163, paragraph_12448, paragraph_12521, paragraph_12717,
    paragraph_12783, paragraph_12917, paragraph_13049, paragraph_13340,
    paragraph_13440, paragraph_13685, paragraph_13790, paragraph_13966,
    paragraph_14203, paragraph_14456, paragraph_15055, paragraph_15247,
    paragraph_15314, paragraph_16989, paragraph_17315, paragraph_17399,
    paragraph_17813, paragraph_18037, paragraph_18386, paragraph_18702,
    paragraph_18959, paragraph_19637, paragraph_19877, paragraph_20178,
    paragraph_20368, paragraph_20500, paragraph_20637, paragraph_20792,
    paragraph_20934, paragraph_21082, paragraph_21284, paragraph_21639,
    paragraph_21934, paragraph_21993, paragraph_23025, paragraph_24396,
    paragraph_25116, paragraph_25294, paragraph_25552, paragraph_25570,
    paragraph_25956, paragraph_26482, paragraph_26941, paragraph_26964,
    paragraph_27023, paragraph_27573, paragraph_27909, paragraph_28342,
    paragraph_28429, paragraph_28820, paragraph_29191, paragraph_29778,
    paragraph_30121, paragraph_30240, paragraph_30528, paragraph_30843,
    paragraph_31151, paragraph_31183, paragraph_31482, paragraph_31778,
    paragraph_32030, paragraph_32965, paragraph_33247, paragraph_33823,
    paragraph_34080, paragraph_34088, paragraph_34117, paragraph_34185,
    paragraph_34256, paragraph_34306, paragraph_34357, paragraph_34396,
    paragraph_34430, paragraph_34457, paragraph_34477, paragraph_34515,
    paragraph_34758, paragraph_34845, paragraph_34893, paragraph_34960,
    paragraph_35045, paragraph_35073, paragraph_35102, paragraph_35130,
    paragraph_35158, paragraph_35178, paragraph_35216, paragraph_35448,
    paragraph_35510, paragraph_35590, paragraph_35705, paragraph_35726,
    paragraph_35759, paragraph_35779, paragraph_35819, paragraph_36030,
    paragraph_36262, paragraph_36341, paragraph_36470, paragraph_36543,
    paragraph_36650, paragraph_36682, paragraph_36702, paragraph_36742,
    paragraph_36953, paragraph_37183, paragraph_37247, paragraph_37280,
    paragraph_37318, paragraph_37503, paragraph_37524, paragraph_37564,
    paragraph_37630, paragraph_37651, paragraph_37671, paragraph_37682,
    paragraph_37745, paragraph_37852, paragraph_37874, paragraph_37901,
    paragraph_37939, paragraph_37967, paragraph_37996, paragraph_38024,
    paragraph_38052, paragraph_38073, paragraph_38106, paragraph_38144,
    paragraph_38386, paragraph_38483, paragraph_38770, paragraph_38791,
    paragraph_38818, paragraph_38840, paragraph_38878, paragraph_39074,
    paragraph_39128, paragraph_39177, paragraph_39339, paragraph_39367,
    paragraph_39388, paragraph_39428, paragraph_39477, paragraph_39584,
    paragraph_39624, paragraph_39722, paragraph_39748, paragraph_39774,
    paragraph_39795, paragraph_39823, paragraph_39850, paragraph_39870,
    paragraph_39897, paragraph_39935, paragraph_39955, paragraph_40148,
    paragraph_40393, paragraph_40432, paragraph_40453, paragraph_40486,
    paragraph_40515, paragraph_40563, paragraph_40668, paragraph_40706,
    paragraph_40832, paragraph_40852, paragraph_40901, paragraph_41019,
    paragraph_41245, paragraph_41271, paragraph_41291, paragraph_41335,
    paragraph_41364, paragraph_41413, paragraph_41512, paragraph_41576,
    paragraph_41614, paragraph_41687, paragraph_42067, paragraph_42366,
    paragraph_42378, paragraph_42595, paragraph_42684, paragraph_42792,
    paragraph_42903, paragraph_43051, paragraph_43427, paragraph_43812,
    paragraph_43937, paragraph_44260, paragraph_44416, paragraph_44602,
    paragraph_44826, paragraph_45707, paragraph_45742, paragraph_46358,
    paragraph_46370, paragraph_46600, paragraph_46729, paragraph_47050,
    paragraph_47157, paragraph_47251, paragraph_47358, paragraph_48202,
    paragraph_48810, paragraph_48831, paragraph_49185, paragraph_49391,
    paragraph_49567, paragraph_49667, paragraph_49816, paragraph_49896,
    paragraph_50006, paragraph_50061, paragraph_50217, paragraph_50363,
    paragraph_50500, paragraph_50660, paragraph_50825, paragraph_51149,
    paragraph_52075, paragraph_52284, paragraph_52694, paragraph_52871,
    paragraph_53071, paragraph_53249, paragraph_53390, paragraph_53460,
    paragraph_53540, paragraph_53648, paragraph_53764, paragraph_53839,
    paragraph_53935, paragraph_54077, paragraph_54193, paragraph_54857,
    paragraph_55235, paragraph_55657, paragraph_56250, paragraph_56811,
    paragraph_56845, paragraph_56976, paragraph_57009, paragraph_57063,
    paragraph_57197, paragraph_57385, paragraph_57559, paragraph_57887,
    paragraph_58242, paragraph_59071, paragraph_59098, paragraph_59208,
    paragraph_59472, paragraph_59867, paragraph_59899, paragraph_60209,
    paragraph_60449, paragraph_60615, paragraph_60690, paragraph_60715,
    paragraph_60819, paragraph_60909, paragraph_60948, paragraph_61019,
    paragraph_61719, paragraph_62286, paragraph_62506, paragraph_62518,
    paragraph_62691, paragraph_62773, paragraph_62881, paragraph_63054,
    paragraph_63209, paragraph_63607, paragraph_64000, paragraph_64116,
    paragraph_64245, paragraph_64331, paragraph_64418, paragraph_64724,
    paragraph_65097, paragraph_65762, paragraph_65794, paragraph_65957,
    paragraph_65978, paragraph_66307, paragraph_66639, paragraph_66685,
    paragraph_66998, paragraph_67205, paragraph_67217, paragraph_67284,
    paragraph_67295, paragraph_67314, paragraph_67332, paragraph_67347,
    paragraph_67373, paragraph_67435, paragraph_67620, paragraph_67689,
    paragraph_68026, paragraph_68441, paragraph_68475, paragraph_68589,
    paragraph_68648, paragraph_68701, paragraph_68844, paragraph_68906,
    paragraph_68982, paragraph_69331, paragraph_69605, paragraph_69775,
    paragraph_69932, paragraph_70315, paragraph_70734, paragraph_71284,
    paragraph_71437, paragraph_71845, paragraph_72006, paragraph_72375,
    paragraph_72389, paragraph_72404, paragraph_72412, paragraph_72428,
    paragraph_72434, paragraph_72467, paragraph_72516, paragraph_72569,
    paragraph_72597, paragraph_72634, paragraph_72642, paragraph_72691,
    paragraph_72762]

end Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce
