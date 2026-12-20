import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Navigation.Effective20251212H76042c70

open Lean4Terms.Agreements

-- 分工 · 用户可设备或服务页用高德导航
def paragraph_77 : Clause :=
  clause 77 "@77" "98d5653252f3deb4" [
    express .user .permission .provider [.«设备或服务页用高德导航»],
    express .external .effect .user [.«依实际服务提供查询规划和导航»],
    express .provider .effect .user [.«仅数据交互传输和设备显示播报»]]

-- 主体 · 导航主体列高德图强科技有限公司及关联方
def paragraph_272 : Clause :=
  clause 272 "@272" "e4b165900a145eb1" [] (reason := "导航主体列高德图强科技有限公司及关联方")

-- 范围 · 提供授权信息另行入口
def paragraph_344 : Clause :=
  clause 344 "@344" "6da86efc0f296685" [] (needs := ["高德SDK个人信息说明"]) (reason := "提供授权信息另行入口")

-- 授权 · 使用导航时，平台可能申请精确位置网络蓝牙
def paragraph_386 : Clause :=
  clause 386 "@386" "47eba2053b7ef1f7" [
    express .provider .possibility .user [.«申请精确位置网络蓝牙»] { required := [.«使用导航»] }]

-- 位置 · 给予精确位置且使用导航时，平台对应的效果为获取定位按起终点等调用高德
def paragraph_426 : Clause :=
  clause 426 "1)" "fffa6cbc7fa055e8" [
    express .provider .effect .user [.«获取定位按起终点等调用高德»]
      { required := [.«给予精确位置», .«使用导航»] }] (sources := [386])

-- 网络 · 授予网络权限且使用导航时，平台对应的效果为联网连接设备传导航信息
def paragraph_473 : Clause :=
  clause 473 "2)" "ee3bcbd7801bed59" [
    express .provider .effect .user [.«联网连接设备传导航信息»]
      { required := [.«授予网络权限», .«使用导航»] }] (sources := [386])

-- 配对 · 授予蓝牙权限且使用导航时，平台对应的效果为连接配对传输至设备屏显
def paragraph_507 : Clause :=
  clause 507 "3)" "b7fc1899bee277c2" [
    express .provider .effect .user [.«连接配对传输至设备屏显»]
      { required := [.«授予蓝牙权限», .«使用导航»] }] (sources := [386])

-- 驾驶 · 眼镜非驾驶专用
def paragraph_558 : Clause :=
  clause 558 "1)@558" "96cbae60b1ed2e24" [
    express .user .duty .provider [.«确保安全并遵守道路交通法规»] { required := [.«使用导航»] },
    express .user .liability .provider [.«全部风险和责任»] { required := [.«违法影响驾驶安全»] }]

-- 局限 · 第三方声明免于承担导航数据服务准确及时完整保证
def paragraph_742 : Clause :=
  clause 742 "2)@742" "126e53c86cd05f51" [
    express .external .disclaimer .user [.«导航数据服务准确及时完整保证»],
    express .provider .disclaimer .user [.«各环境视野清晰保证»],
    express .user .ban .provider [.«仅据辅助驾驶导航界面出行»],
    express .user .duty .provider [.«以实际道路车辆为准守法安全出行»],
    express .group .disclaimer .user [.«事故处罚损失的法定外责任»] { required := [.«因未按实际路况并违反交规所致»] }]

-- 规则 · 用户可官网客服查索服务协议规范
def paragraph_1050 : Clause :=
  clause 1050 "3)@1050" "3ba7838646656cc3" [
    express .user .permission .provider [.«官网客服查索服务协议规范»],
    express .user .effect .provider [.«与导航方权义依其协议»]] (needs := ["高德导航方协议"])

def agreement : Agreement where
  version := "alibaba-qwenwear-navigation-cn-76042c705df9d513"
  operator := "上海智信普惠科技有限公司与关联公司（穿戴主协议），导航由高德图强科技有限公司及关联方提供"
  clauses := [
    paragraph_77, paragraph_272, paragraph_344, paragraph_386,
    paragraph_426, paragraph_473, paragraph_507, paragraph_558,
    paragraph_742, paragraph_1050]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Navigation.Effective20251212H76042c70
