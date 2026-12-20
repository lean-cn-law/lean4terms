import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa

open Lean4Terms.Agreements

-- 同意 · 用户被建议使用前阅读
def paragraph_53 : Clause :=
  clause 53 "@53" "25d4c71f8dfa2b22" [
    express .user .advice .provider [.«使用前阅读»],
    express .user .effect .provider [.«视为了解同意处理及权限授权»] { required := [.«已勾选», .«使用语音通话»] }]

-- 拨号 · 使用语音通话时，平台对应的效果为收用语音联系人来电通讯录姓名手机号以拨号提醒
def paragraph_215 : Clause :=
  clause 215 "@215" "9914fe4489a2e258" [
    express .provider .effect .user [.«收用语音联系人来电通讯录姓名手机号以拨号提醒»] { required := [.«使用语音通话»] },
    express .provider .effect .user [.«识别指令查云备份传匹配姓名手机号至眼镜»] { required := [.«用眼镜拨系统电话»] },
    express .provider .effect .user [.«拨打系统电话»] { required := [.«收到眼镜端选择结果»] },
    express .provider .effect .user [.«眼镜展示来电»] { required := [.«手机来电»] }]

-- 备份 · 启用语音通话时，平台可能每次启用均取通讯录
def paragraph_504 : Clause :=
  clause 504 "@504" "0e52005ce32ba16e" [
    express .provider .possibility .user [.«每次启用均取通讯录»] { required := [.«启用语音通话»] },
    express .provider .duty .user [.«加密等保护通讯录并云备份»] { required := [.«已取通讯录»] }]

-- 权限 · 使用语音通话时，平台对应的效果为申请通讯录通话蓝牙
def paragraph_616 : Clause :=
  clause 616 "@616" "e9221ca32a5732b5" [
    express .provider .effect .user [.«申请通讯录通话蓝牙»] { required := [.«使用语音通话»] }]

-- 匹配 · 授予通讯录权限且使用语音通话时，平台对应的效果为上传手机通讯录匹配联系人
def paragraph_657 : Clause :=
  clause 657 "1)" "3d9db4eeda410c96" [
    express .provider .effect .user [.«上传手机通讯录匹配联系人»]
      { required := [.«授予通讯录权限», .«使用语音通话»] }] (sources := [616])

-- 通话 · 授予通话权限时，用户可语音拨打电话
def paragraph_681 : Clause :=
  clause 681 "2)" "f22f6a1337e2864a" [
    express .user .permission .provider [.«语音拨打电话»] { required := [.«授予通话权限»] }] (sources := [616])

-- 连接 · 需手机与屏显端传联系人来电时，用户应启用蓝牙权限
def paragraph_706 : Clause :=
  clause 706 "3)" "bca90031099a9bf0" [
    express .user .duty .provider [.«启用蓝牙权限»] { required := [.«需手机与屏显端传联系人来电»] }] (sources := [616])

-- 关闭 · 用户可手机端眼镜设置电话关闭语音通话并删除通讯录信息
def paragraph_757 : Clause :=
  clause 757 "3(1)" "064d8f9b1ab79827" [
    express .user .permission .provider [.«手机端眼镜设置电话关闭语音通话并删除通讯录信息»]]

-- 费用 · 使用语音通话时，第三方对应的效果为依手机卡运营商费率由运营商收取
def paragraph_812 : Clause :=
  clause 812 "3(2)" "fd664b6fb44e549d" [
    express .external .effect .user [.«依手机卡运营商费率由运营商收取»] { required := [.«使用语音通话»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-calls-cn-545870fa39f4b911"
  operator := "上海智信普惠科技有限公司与关联公司（穿戴主协议）"
  clauses := [
    paragraph_53, paragraph_215, paragraph_504, paragraph_616,
    paragraph_657, paragraph_681, paragraph_706, paragraph_757,
    paragraph_812]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa
