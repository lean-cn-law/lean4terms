import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Biometrics.Effective20230606H0a64decb

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为夸克网盘用户与动悦就生物识别登录签约
def paragraph_62 : Clause :=
  clause 62 "@62" "882aac28fdd6dcab" [
    express .parties .effect .provider [.«夸克网盘用户与动悦就生物识别登录签约»],
    express .user .duty .provider [.«开通使用前阅读理解并接受特别是加粗内容»],
    express .user .permission .provider [.«联系咨询»] { required := [.«有协议疑问»] }]

-- 定义 · 生物识别信息含人脸指纹等独特生理特征
def paragraph_235 : Clause :=
  clause 235 "1" "573f4caf0787dd9e" [] (reason := "生物识别信息含人脸指纹等独特生理特征")

-- 登录 · 生物识别登录服务时，平台对应的效果为加密账号信息保存在本机
def paragraph_276 : Clause :=
  clause 276 "2" "188f865b70350fff" [
    express .provider .effect .user [.«加密账号信息保存在本机»] { required := [.«生物识别登录服务»] },
    express .user .permission .provider [.«免密码直登加密空间»] { required := [.«已开通相应登录», .«指纹或人脸校验通过»] }]

-- 开通 · 申请开通生物识别时，用户应按提示录入或验证手机本地特征
def paragraph_412 : Clause :=
  clause 412 "1@412" "1084043fc3418e9c" [
    express .user .duty .provider [.«按提示录入或验证手机本地特征»] { required := [.«申请开通生物识别»] },
    express .user .permission .provider [.«开通生物识别»] { required := [.«已录入或验证», .«通过身份验证»] },
    express .provider .permission .user [.«加密账户密码并存移动设备»] { required := [.«开通生物识别»] }]

-- 设备 · 用户对应的效果为设备支持是开通条件
def paragraph_562 : Clause :=
  clause 562 "2@562" "e00869b8df480dcc" [
    express .user .effect .provider [.«设备支持是开通条件»],
    express .external .effect .user [.«手机设备系统采集保存比对»] { required := [.«生物识别登录服务»] },
    express .provider .ban .user [.«采集保存指纹人脸特征»]]

-- 类型 · 系统已开相应功能且已录有效信息时，用户可经本机开通系统支持的生物识别登录
def paragraph_732 : Clause :=
  clause 732 "3" "dd6a449571fb5b6e" [
    express .user .permission .provider [.«经本机开通系统支持的生物识别登录»]
      { required := [.«系统已开相应功能», .«已录有效信息»] },
    express .provider .priority .user [.«可验信息类型»]
      (takesPriority := ["设备软硬件系统"])]
    (needs := ["设备软硬件系统"])

-- 理解 · 开通生物识别时，用户对应的效果为开通前了解通过验证可免输账号密码
def paragraph_880 : Clause :=
  clause 880 "4" "6187c1a687490791" [
    express .user .effect .provider [.«开通前了解通过验证可免输账号密码»] { required := [.«开通生物识别»] }]

-- 限制 · 用户不得在他人设备使用指纹人脸登录
def paragraph_959 : Clause :=
  clause 959 "5" "588467d3d7cf102d" [
    express .user .ban .provider [.«在他人设备使用指纹人脸登录»]]

-- 换机 · 更换设备时，用户应重新开通并确认协议
def paragraph_1011 : Clause :=
  clause 1011 "5.a)" "70d7a52b8ecc7b5e" [
    express .user .duty .provider [.«重新开通并确认协议»] { required := [.«更换设备»] }] (sources := [959])

-- 重装 · 重新安装客户端或清除本地数据时，用户应重新开通并确认协议
def paragraph_1036 : Clause :=
  clause 1036 "5.b)" "a3a0296dc1702258" [
    express .user .duty .provider [.«重新开通并确认协议»]
      { alternatives := [.«重新安装客户端», .«清除本地数据»] }] (sources := [959])

-- 选择 · 用户可分别开关指纹面容登录
def paragraph_1074 : Clause :=
  clause 1074 "6" "d2c9ba3695dd8d78" [
    express .user .permission .provider [.«分别开关指纹面容登录»],
    express .provider .priority .user [.«可设选项»] (takesPriority := ["客户端展示"]),
    express .provider .possibility .user [.«验证密码或其他要素»] { required := [.«开关识别»] },
    express .provider .duty .user [.«优先以相应生物识别确认指令»]
      { required := [.«已开启相应功能», .«用户发指令»] }]
    (needs := ["客户端展示"])

-- 归属 · 用户应仅自有设备开启并使用本人信息发指令、开启前检查有无他人信息
def paragraph_1268 : Clause :=
  clause 1268 "1@1268" "0b8782ec6684198f" [
    express .user .duty .provider [.«仅自有设备开启并使用本人信息发指令», .«开启前检查有无他人信息»],
    express .user .effect .provider [.«视为本人意愿»] { required := [.«设备通过生物识别发操作指令»] },
    express .provider .duty .user [.«按指令操作»] { required := [.«设备通过生物识别发操作指令»] },
    express .user .advice .provider [.«妥善保管防止他人擅录»],
    express .user .duty .provider [.«及时禁用或清除»] { required := [.«已录他人生物识别信息»] },
    express .user .liability .provider [.«他人登录操作风险»]
      { required := [.«已录他人生物识别信息»],
        excluded := [.«已禁用或清除»] }]

-- 提醒 · 用户被建议选安全可靠设备
def paragraph_1536 : Clause :=
  clause 1536 "2@1536" "fb2a707d429ffa4d" [
    express .user .advice .provider [.«选安全可靠设备»],
    express .user .advice .provider [.«使用密码等其他方式»] { required := [.«对设备生物功能有疑虑»] }]

-- 故障 · 用户可能因网络攻击病毒系统故障等无法正常登录使用
def paragraph_1604 : Clause :=
  clause 1604 "3@1604" "45179e1a05c5f895" [
    express .user .possibility .provider [.«因网络攻击病毒系统故障等无法正常登录使用»],
    express .user .advice .provider [.«使用账号密码»] { required := [.«生物识别故障»] }]

-- 终止 · 平台有权终止生物识别服务
def paragraph_1699 : Clause :=
  clause 1699 "4@1699" "93828ce9b7dd8786" [
    express .provider .power .user [.«终止生物识别服务»],
    express .provider .noDuty .user [.«事先通知»] { required := [.«终止生物识别服务»] },
    express .user .advice .provider [.«使用账号密码»] { required := [.«终止生物识别服务»] },
    express .user .permission .provider [.«手动关闭服务»] { required := [.«终止生物识别服务»] }]

-- 隐私 · 平台应依现行法规隐私政策及其他约定严格保护个人信息
def paragraph_1752 : Clause :=
  clause 1752 "@1752" "081e4a4144eac725" [
    express .provider .duty .user [.«依现行法规隐私政策及其他约定严格保护个人信息»]] (needs := ["夸克隐私政策"])

-- 变更 · 平台对应的效果为持续升级服务
def paragraph_1832 : Clause :=
  clause 1832 "1@1832" "507b9c2cee1d1ee3" [
    express .provider .effect .user [.«持续升级服务»],
    express .provider .possibility .user [.«随之更新协议»],
    express .provider .duty .user [.«公告客户端短信弹窗等通知»] { required := [.«协议更新»] },
    express .parties .effect .provider [.«通知指定日生效»] { required := [.«协议更新»] }]

-- 反对 · 不同意更新时，用户可停用并关闭生物识别登录
def paragraph_1947 : Clause :=
  clause 1947 "2@1947" "b2e9b7f1aded4f4b" [
    express .user .permission .provider [.«停用并关闭生物识别登录»] { required := [.«不同意更新»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«继续使用»] }]

-- 并入 · 双方对应的效果为网盘服务协议组成部分
def paragraph_2021 : Clause :=
  clause 2021 "1@2021" "9bb5497896c5951f" [
    express .parties .effect .provider [.«网盘服务协议组成部分»],
    express .provider .priority .user [.«未尽事项»]
      (takesPriority := ["夸克网盘服务协议"])]
    (needs := ["夸克网盘服务协议"])

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_2070 : Clause :=
  clause 2070 "2@2070" "a8fec928f559b30a" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-biometrics-cn-0a64decb3390d698"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_62, paragraph_235, paragraph_276, paragraph_412,
    paragraph_562, paragraph_732, paragraph_880, paragraph_959,
    paragraph_1011, paragraph_1036, paragraph_1074, paragraph_1268,
    paragraph_1536, paragraph_1604, paragraph_1699, paragraph_1752,
    paragraph_1832, paragraph_1947, paragraph_2021, paragraph_2070]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Biometrics.Effective20230606H0a64decb
