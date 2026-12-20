import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Vision.Observed20261220H10b397e4

open Lean4Terms.Agreements

-- 感知 · 视觉感知运行时，平台对应的效果为端侧持续采灰度识别场景供画集及预设任务
def paragraph_60 : Clause :=
  clause 60 "@60" "13f0bb7ffc5fc011" [
    express .provider .effect .user [.«端侧持续采灰度识别场景供画集及预设任务»] { required := [.«视觉感知运行»] }]

-- 可选 · 用户可不开启环境感知
def paragraph_200 : Clause :=
  clause 200 "@200" "c6ca8e07c2f6e559" [
    express .user .permission .provider [.«不开启环境感知»],
    express .provider .effect .user [.«感知不运行不影响其他基础功能»] { required := [.«不开启环境感知»] }]

-- 结构 · 总开关加子功能
def paragraph_264 : Clause :=
  clause 264 "@264" "e081ba36ba9aa1b3" [] (reason := "总开关加子功能")

-- 总控 · 视觉感知运行时，平台对应的效果为传感器常开持续采灰度
def paragraph_286 : Clause :=
  clause 286 "二.(一)" "d0ddb353370051f9" [
    express .provider .effect .user [.«传感器常开持续采灰度»] { required := [.«视觉感知运行»] },
    express .provider .effect .user [.«停全部感知子功能并保留其状态»] { required := [.«视觉总开关关闭»] }]

-- 画集 · 视觉感知运行且画集开启且识别到值得记录画面时，平台对应的效果为唤主摄拍彩照
def paragraph_384 : Clause :=
  clause 384 "二.(二)" "e478c3c26e94b413" [
    express .provider .effect .user [.«唤主摄拍彩照»] { required := [.«视觉感知运行», .«画集开启», .«识别到值得记录画面»] },
    express .provider .ban .user [.«云AI处理彩照»] { excluded := [.«手动上传彩照»] },
    express .user .permission .provider [.«单关画集»],
    express .provider .effect .user [.«可继续感知识别»] { required := [.«仅关闭画集»] },
    express .provider .ban .user [.«再拍彩照或记录画集»] { required := [.«仅关闭画集»] }]

-- 场景 · 视觉感知运行且编排并激活场景任务且识别命中时，平台对应的效果为自动触发对应任务
def paragraph_603 : Clause :=
  clause 603 "二.(三)" "0704e3857bf5c2ac" [
    express .provider .effect .user [.«自动触发对应任务»]
      { required := [.«视觉感知运行», .«编排并激活场景任务», .«识别命中»] },
    express .provider .ban .user [.«场景主动服务»] { required := [.«未编排对应场景任务»] }]

-- 快捷 · 视觉感知运行时，平台对应的效果为首页展示状态及快速关闭入口
def paragraph_734 : Clause :=
  clause 734 "二.(四)" "16ce0f2aa0c15b95" [
    express .provider .effect .user [.«首页展示状态及快速关闭入口»] { required := [.«视觉感知运行»] },
    express .user .permission .provider [.«语音临时关闭»],
    express .provider .ban .user [.«采灰度或触发任务»] { required := [.«临时关闭感知»] },
    express .provider .effect .user [.«不影响授权与任务设置»] { required := [.«临时关闭感知»] }]

-- 灰度 · 视觉感知运行时，平台对应的效果为端侧持续采灰度只作本地场景推理
def paragraph_857 : Clause :=
  clause 857 "三.(一)" "5a4e5ac7b90b01c2" [
    express .provider .effect .user [.«端侧持续采灰度只作本地场景推理»] { required := [.«视觉感知运行»] },
    express .provider .ban .user [.«灰度上传或云处理»]]

-- 彩照 · 视觉感知运行且画集开启且识别到值得记录画面时，平台对应的效果为主摄拍彩照留本地
def paragraph_956 : Clause :=
  clause 956 "三.(二)" "b249b83ca5a6802c" [
    express .provider .effect .user [.«主摄拍彩照留本地»]
      { required := [.«视觉感知运行», .«画集开启», .«识别到值得记录画面»] },
    express .provider .effect .user [.«云分析并生成画集»] { required := [.«手动上传彩照»] }] (sources := [384])

-- 数据 · 完成预设任务时，平台对应的效果为用命中场景时间及必要数据
def paragraph_1051 : Clause :=
  clause 1051 "三.(三)" "e80d672b294d3cec" [
    express .provider .effect .user [.«用命中场景时间及必要数据»] { required := [.«完成预设任务»] },
    express .provider .effect .user [.«开录音生成记录»] { required := [.«触发会议室纪要任务»] },
    express .provider .effect .user [.«调行程订单»] { required := [.«触发车站车次查询»] },
    express .provider .possibility .user [.«使用通讯录通话导航等»]
      { required := [.«具体任务需要»] }]
    (needs := ["穿戴隐私@AQDP", "对应功能说明"])

-- 状态 · 平台对应的效果为运行指示开关记录用于运行与安全
def paragraph_1228 : Clause :=
  clause 1228 "三.(四)" "a844263318188ab3" [
    express .provider .effect .user [.«运行指示开关记录用于运行与安全»]]

-- 单独 · 首次开启视觉总开关时，平台应弹窗含功能数据场景说明及协议链接
def paragraph_1288 : Clause :=
  clause 1288 "四.(一)" "a3e7ffc0c1cab4c3" [
    express .provider .duty .user [.«弹窗含功能数据场景说明及协议链接»] { required := [.«首次开启视觉总开关»] },
    express .user .duty .provider [.«主动勾选授权后才可开启»] { required := [.«首次开启视觉总开关»] },
    express .user .noDuty .provider [.«重复确认»] { required := [.«首次已确认», .«再次开启感知»] }]

-- 默认 · 区分初次默认和每次重开均重置，第二节另有保留状态的文字
def paragraph_1424 : Clause :=
  clause 1424 "四.(二)" "09038b5da76940e7" [
    express .provider .effect .user [.«画集默认开»]
      { required := [.«首次开启视觉总开关»] } (reading := .firstDefault),
    express .provider .effect .user [.«画集默认开»]
      { required := [.«开启视觉总开关»] } (reading := .resetDefault),
    express .provider .duty .user [.«弹窗明确告知画集默认开»] { required := [.«首次开启视觉总开关»] },
    express .user .permission .provider [.«随时手动关画集»]]

-- 关闭 · 用户可管理页关总开关或子项、首页语音临时关闭
def paragraph_1542 : Clause :=
  clause 1542 "四.(三)" "9bc9ec6c46709938" [
    express .user .permission .provider [.«管理页关总开关或子项», .«首页语音临时关闭»],
    express .provider .duty .user [.«弹窗说明停全部能力»] { required := [.«选择关总开关»] },
    express .provider .effect .user [.«停传感器»] { required := [.«选择关总开关», .«已确认关闭»] }]

-- 周边 · 视觉感知运行时，平台可能摄入他人与环境
def paragraph_1672 : Clause :=
  clause 1672 "@1672" "1f5c6d337717e74b" [
    express .provider .possibility .user [.«摄入他人与环境»] { required := [.«视觉感知运行»] },
    express .user .duty .provider [.«遵守下列使用规则»]]

-- 他人 · 用户不得偷拍跟踪骚扰或侵害他人合法权益
def paragraph_1731 : Clause :=
  clause 1731 "五.(一)" "983bbf935d001882" [
    express .user .ban .provider [.«偷拍跟踪骚扰或侵害他人合法权益»],
    express .user .duty .provider [.«事先告知在场人员并获同意尊重拒绝»]
      { required := [.«拟拍录含他人画面或声音»] }] (sources := [1672])

-- 场所 · 敏感场所或法律或管理方禁拍禁录区域时，用户不得开启或使用感知
def paragraph_1848 : Clause :=
  clause 1848 "五.(二)" "b8bcbbac83a5f1b4" [
    express .user .ban .provider [.«开启或使用感知»]
      { alternatives := [.«敏感场所», .«法律或管理方禁拍禁录区域»] }] (sources := [1672])

-- 规则 · 用户应遵适用法
def paragraph_1927 : Clause :=
  clause 1927 "五.(三)" "f2265f29596234df" [
    express .user .duty .provider [.«遵适用法»],
    express .user .duty .provider [.«遵守特别管理规定»] { required := [.«特殊管理场所»] }] (sources := [1672])

-- 指示 · 视觉感知运行或正在录音或正在拍摄时，平台对应的效果为指示灯等对外提示
def paragraph_2016 : Clause :=
  clause 2016 "五.(四)" "11fb21ea706c4375" [
    express .provider .effect .user [.«指示灯等对外提示»] { alternatives := [.«视觉感知运行», .«正在录音», .«正在拍摄»] },
    express .user .ban .provider [.«遮挡破坏或使提示失效»]] (sources := [1672])

-- 责任 · 违反规则，致他人受损或引起纠纷索赔时，用户承担的责任为相应责任
def paragraph_2085 : Clause :=
  clause 2085 "五.(五)" "9cba251f0467f340" [
    express .user .liability .provider [.«相应责任»]
      { required := [.«违反规则»],
        alternatives := [.«致他人受损», .«引起纠纷索赔»] }] (sources := [1672])

-- 存储 · 平台应加密和访问控制等、灰度仅端侧不云留存
def paragraph_2150 : Clause :=
  clause 2150 "@2150" "eb5e3686c61b1e62" [
    express .provider .duty .user [.«加密和访问控制等», .«灰度仅端侧不云留存»],
    express .provider .duty .user [.«按隐私政策期限境内存不出境»] { required := [.«手动上传彩照»] },
    express .user .permission .provider [.«应用内删除画集与已上传照片», .«关闭停止后续采集»],
    express .provider .duty .user [.«删除或匿名相关数据»]
      { required := [.«已注销账号»] }]
    (needs := ["穿戴隐私@AQDP"])

-- 标识 · 生成灵感画集时，平台应加可感知生成提示及元数据溯源信息
def paragraph_2323 : Clause :=
  clause 2323 "@2323" "6a401971e7e44f10" [
    express .provider .duty .user [.«加可感知生成提示及元数据溯源信息»] { required := [.«生成灵感画集»] },
    express .user .ban .provider [.«删改隐匿伪造显隐标识»]
      { alternatives := [.«导出画集», .«分享画集»] }]
    (needs := ["标识办法"])

-- 退出 · 平台可能误识漏识误触发或延迟
def paragraph_2484 : Clause :=
  clause 2484 "@2484" "74d6cc12e2a7b4f3" [
    express .provider .possibility .user [.«误识漏识误触发或延迟»],
    express .provider .effect .user [.«仅辅助无承诺保证»],
    express .provider .effect .user [.«仅拉起不主动关闭»] { required := [.«持续性服务任务»] },
    express .user .duty .provider [.«明确指令退出»] { required := [.«持续性服务任务»] },
    express .user .duty .provider [.«结合实际自行判断»],
    express .provider .disclaimer .user [.«法定外责任»] { required := [.«识别偏差或未达预期», .«法律允许范围»] }]

-- 权限 · 开启使用环境感知时，平台对应的效果为申请摄像头权限
def paragraph_2673 : Clause :=
  clause 2673 "@2673" "88283d5355fa4e31" [
    express .provider .effect .user [.«申请摄像头权限»] { required := [.«开启使用环境感知»] },
    express .provider .possibility .user [.«另需麦克风位置通讯录通话导航等权限»] { required := [.«调任务»] },
    express .user .permission .provider [.«随时系统或应用管理权限»],
    express .user .possibility .provider [.«相应功能不可用»] { required := [.«撤销权限»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-vision-cn-10b397e4ddc2d714"
  operator := "千问AI眼镜环境视觉感知服务提供者（穿戴主协议所引）"
  clauses := [
    paragraph_60, paragraph_200, paragraph_264, paragraph_286,
    paragraph_384, paragraph_603, paragraph_734, paragraph_857,
    paragraph_956, paragraph_1051, paragraph_1228, paragraph_1288,
    paragraph_1424, paragraph_1542, paragraph_1672, paragraph_1731,
    paragraph_1848, paragraph_1927, paragraph_2016, paragraph_2085,
    paragraph_2150, paragraph_2323, paragraph_2484, paragraph_2673]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Vision.Observed20261220H10b397e4
