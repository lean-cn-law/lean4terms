import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Memory.Updated20260731H6cf7ece7

open Lean4Terms.Agreements

-- 功能 · 平台对应的效果为可记主动要求的兴趣偏好并参考近期历史作为对话办公背景
def paragraph_67 : Clause :=
  clause 67 "@67" "be8102b40413c73d" [
    express .provider .effect .user [.«可记主动要求的兴趣偏好并参考近期历史作为对话办公背景»],
    express .user .permission .provider [.«自主决定开启和管理»]]

-- 指令 · 记忆开启时，用户可对话要求保存、设置逐条查删、对话要求忘记删除修改
def paragraph_214 : Clause :=
  clause 214 "@214" "438131251c1dff76" [
    express .user .permission .provider [.«对话要求保存», .«设置逐条查删», .«对话要求忘记删除修改»]
      { required := [.«记忆开启»] },
    express .provider .effect .user [.«实时保存»] { required := [.«记忆开启», .«收到记住指令»] }]

-- 总量 · 超出记忆条数上限时，平台对应的效果为最近记忆自动覆盖最早
def paragraph_366 : Clause :=
  clause 366 "@366" "8f52f5e8eab70d17" [
    express .provider .effect .user [.«最近记忆自动覆盖最早»] { required := [.«超出记忆条数上限»] },
    express .provider .effort .user [.«持续优化存储机制»]]

-- 场景 · 主要用于对话
def paragraph_453 : Clause :=
  clause 453 "@453" "c609c80161028c03" [
    express .provider .duty .user [.«及时更新说明»] { required := [.«记忆扩至其他场景»] }]

-- 控制 · 用户可决定是否开启记忆并管理
def paragraph_512 : Clause :=
  clause 512 "@512" "d29de3d8ae014e10" [
    express .user .permission .provider [.«决定是否开启记忆并管理»]]

-- 开关 · 用户可随时我的记忆页面关闭
def paragraph_545 : Clause :=
  clause 545 "@545" "29815264e97a860b" [
    express .user .permission .provider [.«随时我的记忆页面关闭»],
    express .provider .ban .user [.«基于已有记忆回复», .«响应记住指令»] { required := [.«记忆已关»] },
    express .provider .effect .user [.«重新参考»] { required := [.«重新开启记忆», .«该记忆未删除»] }]

-- 删除 · 记忆开启时，用户可逐条删除或对话要求忘记
def paragraph_657 : Clause :=
  clause 657 "@657" "74064949992c0387" [
    express .user .permission .provider [.«逐条删除或对话要求忘记»] { required := [.«记忆开启»] },
    express .provider .effect .user [.«不自动删除已存记忆»] { required := [.«记忆已关»] },
    express .provider .possibility .user [.«停止参考可能延迟»] { required := [.«记忆被删除»] }]

-- 历史 · 参考历史开启时，平台对应的效果为从过去对话提取信息用于个性化
def paragraph_806 : Clause :=
  clause 806 "@806" "4e4b001cf299d233" [
    express .provider .effect .user [.«从过去对话提取信息用于个性化»] { required := [.«参考历史开启»] },
    express .user .permission .provider [.«自主开关参考历史»],
    express .provider .effect .user [.«停止参考存在延迟»] { required := [.«删除该段历史对话»] }]

-- 场景 · 目前用于对话与智能办公
def paragraph_972 : Clause :=
  clause 972 "@972" "dece202fdd5f6e1f" [
    express .provider .duty .user [.«及时更新说明»] { required := [.«历史参考扩至其他场景»] }]

-- 分别 · 用户可分别开关对话与办公模式历史参考
def paragraph_1053 : Clause :=
  clause 1053 "@1053" "ab6827168611577b" [
    express .user .permission .provider [.«分别开关对话与办公模式历史参考»],
    express .provider .ban .user [.«该模式参考历史生成回复»] { required := [.«相应模式历史参考已关»] }]

-- 反馈 · 有记忆或历史问题时，用户可客服中心或隐私邮箱反馈
def paragraph_1136 : Clause :=
  clause 1136 "@1136" "2fab1c2f5482b8ef" [
    express .user .permission .provider [.«客服中心或隐私邮箱反馈»] { required := [.«有记忆或历史问题»] }]

def agreement : Agreement where
  version := "alibaba-qwen-memory-cn-6cf7ece712402ecf"
  operator := "上海智信普惠科技有限公司（由千问隐私政策指向）"
  clauses := [
    paragraph_67, paragraph_214, paragraph_366, paragraph_453,
    paragraph_512, paragraph_545, paragraph_657, paragraph_806,
    paragraph_972, paragraph_1053, paragraph_1136]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Memory.Updated20260731H6cf7ece7
