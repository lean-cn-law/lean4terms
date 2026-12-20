import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1

open Lean4Terms.Agreements

-- 用户 · 公告致夸克用户
def paragraph_22 : Clause :=
  clause 22 "@22" "788e4a64e1cc2386" [] (reason := "公告致夸克用户")

-- 变更 · 仅就二〇二三年六月六日起的主体变更，表中链接按本次观察时的落地版本登记
def paragraph_31 : Clause :=
  clause 31 "@31" "6abbf38d91f81a36" [
    express .provider .effect .user [.«广州市动悦承接广州市动景运营»] { required := [.«变更日或之后»] },
    express .parties .effect .provider [.«共同履行用户隐私等协议规则»] { required := [.«变更日或之后»] },
    express .provider .effect .user [.«不影响已有服务和权益»] { required := [.«仅本次主体变更», .«既有用户»] }]

-- 表头 · 以下列协议名称及公告链接
def paragraph_208 : Clause :=
  clause 208 "@208" "2c4c9db09b6c2736" [] (reason := "以下列协议名称及公告链接")

-- 通用 · 用户协议
def paragraph_222 : Clause :=
  clause 222 "@222" "564dfcfee34dbcd0" [] (sources := [31]) (needs := ["夸克协议@AKK"]) (reason := "用户协议")

-- 隐私 · 夸克隐私
def paragraph_323 : Clause :=
  clause 323 "@323" "a455c3cd2a56442e" [] (sources := [31]) (needs := ["夸克隐私@AKVP"]) (reason := "夸克隐私")

-- 儿童 · 儿童保护与监护提示
def paragraph_426 : Clause :=
  clause 426 "@426" "5a26e9a4da759744" [] (sources := [31]) (needs := ["儿童保护规则"]) (reason := "儿童保护与监护提示")

-- 注销 · 账号注销链接至十四日版
def paragraph_541 : Clause :=
  clause 541 "@541" "5d49c9ca7a174f30" [] (sources := [31]) (needs := ["关联注销协议@AKX"]) (reason := "账号注销链接至十四日版")

-- 碳户 · 碳账户条款
def paragraph_646 : Clause :=
  clause 646 "@646" "b01269f9dd3340ae" [] (sources := [31]) (needs := ["碳账户协议@AKCO"]) (reason := "碳账户条款")

-- 隐私 · 碳账户隐私
def paragraph_765 : Clause :=
  clause 765 "@765" "4ff25dd97904261e" [] (sources := [31]) (needs := ["碳账户隐私@AKCP"]) (reason := "碳账户隐私")

-- 扫描 · 扫描王会员
def paragraph_873 : Clause :=
  clause 873 "@873" "39e6794ca0efd06b" [] (sources := [31]) (needs := ["扫描会员@AKSV"]) (reason := "扫描王会员")

-- 续费 · 扫描王续费
def paragraph_981 : Clause :=
  clause 981 "@981" "6d6f39fdc36fb81d" [] (sources := [31]) (needs := ["扫描续费@AKSR"]) (reason := "扫描王续费")

-- 网盘 · 网盘服务
def paragraph_1091 : Clause :=
  clause 1091 "@1091" "aea54b8a111e72ad" [] (sources := [31]) (needs := ["网盘服务@AKW"]) (reason := "网盘服务")

-- 会员 · 网盘会员
def paragraph_1213 : Clause :=
  clause 1213 "@1213" "d62adb08c71f772b" [] (sources := [31]) (needs := ["网盘会员@AKV"]) (reason := "网盘会员")

-- 续费 · 网盘续费
def paragraph_1320 : Clause :=
  clause 1320 "@1320" "e7f839ee81c419ef" [] (sources := [31]) (needs := ["网盘续费@AKR"]) (reason := "网盘续费")

-- 登录 · 生物识别登录
def paragraph_1429 : Clause :=
  clause 1429 "@1429" "5963263f1f1e0ec4" [] (sources := [31]) (needs := ["生物识别登录@AKBI"]) (reason := "生物识别登录")

-- 文档 · 付费文档
def paragraph_1544 : Clause :=
  clause 1544 "@1544" "3a34937a30ee41e9" [] (sources := [31]) (needs := ["文档付费@AKDO"]) (reason := "付费文档")

-- 小说 · 小说会员
def paragraph_1649 : Clause :=
  clause 1649 "@1649" "5a78cf81069b45d7" [] (sources := [31]) (needs := ["小说会员@AKNV"]) (reason := "小说会员")

-- 续费 · 小说续费
def paragraph_1754 : Clause :=
  clause 1754 "@1754" "029b0def6a32c4de" [] (sources := [31]) (needs := ["小说续费@AKNB"]) (reason := "小说续费")

-- 学习 · 学习会员
def paragraph_1859 : Clause :=
  clause 1859 "@1859" "a11f15abdd1440aa" [] (sources := [31]) (needs := ["学习会员@AKLV"]) (reason := "学习会员")

-- 续费 · 学习续费
def paragraph_1966 : Clause :=
  clause 1966 "@1966" "431914c5652a2a72" [] (sources := [31]) (needs := ["学习续费@AKLR"]) (reason := "学习续费")

-- 游戏 · 小游戏服务
def paragraph_2077 : Clause :=
  clause 2077 "@2077" "a39699569e42ec26" [] (sources := [31]) (needs := ["小游戏协议@AKGM"]) (reason := "小游戏服务")

-- 题库 · 初会题库
def paragraph_2186 : Clause :=
  clause 2186 "@2186" "877afdbd838e6403" [] (sources := [31]) (needs := ["初会题库付费@AKCF"]) (reason := "初会题库")

-- 课程 · 课程付费
def paragraph_2319 : Clause :=
  clause 2319 "@2319" "4d75611c86c72d8e" [] (sources := [31]) (needs := ["课程付费@AKLC"]) (reason := "课程付费")

-- 题库 · 监理工程师题库
def paragraph_2441 : Clause :=
  clause 2441 "@2441" "7411213c32a6330a" [] (sources := [31]) (needs := ["监理题库付费@AKCE"]) (reason := "监理工程师题库")

def agreement : Agreement where
  version := "alibaba-quark-serviceprovider-cn-afd089e1f8514960"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_22, paragraph_31, paragraph_208, paragraph_222,
    paragraph_323, paragraph_426, paragraph_541, paragraph_646,
    paragraph_765, paragraph_873, paragraph_981, paragraph_1091,
    paragraph_1213, paragraph_1320, paragraph_1429, paragraph_1544,
    paragraph_1649, paragraph_1754, paragraph_1859, paragraph_1966,
    paragraph_2077, paragraph_2186, paragraph_2319, paragraph_2441]

end Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1
