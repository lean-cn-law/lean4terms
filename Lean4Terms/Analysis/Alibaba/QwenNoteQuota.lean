import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Legal.Effective20261010Hd64192b4.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteQuota
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9
  (paragraph_3687 paragraph_2596 paragraph_6862 paragraph_7496 paragraph_6913
   paragraph_6783 paragraph_7047 paragraph_4035 paragraph_7261 paragraph_7421
   paragraph_7444)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26
  (paragraph_2118 paragraph_2319 paragraph_2395 paragraph_2523 paragraph_2624
   paragraph_1885 paragraph_1057)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb
  (paragraph_2534 paragraph_797 paragraph_822 paragraph_2014 paragraph_2174
   paragraph_1939)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_3171 paragraph_5003)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
  (paragraph_1964)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Legal.Effective20261010Hd64192b4
  (paragraph_336 paragraph_522)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Charge a task against two independent minute balances in either
    order, with a day reset for the first balance only. Assumes divisible
    tasks, no minimum debit and that both benefits can cover the task. -/
def baseFirst (day gift use : Nat) := (day - use, gift - (use - day))
def giftFirst (day gift use : Nat) := (day - (use - gift), gift - use)
def afterMidnight (balance : Nat × Nat) := 1440 + balance.2

theorem reset (day gift use : Nat) :
    let s := observe [.«旗舰会员», .«获硬件额外赠时»] []
    let a := baseFirst day gift use
    let b := giftFirst day gift use
    paragraph_3687.scope .provider .effect .«旗舰转写标畅用» s = .yes ∧
    paragraph_2596.scope .provider .effect .«旗舰每日限二十四小时转写» s = .yes ∧
    paragraph_6862.scope .provider .effect .«每日上限二十四小时零点恢复» s = .yes ∧
    paragraph_2118.scope .provider .effect .«每会员或席位每日一千四百四十分钟零点刷新余量不结转» s =
      .yes ∧
    paragraph_2319.scope .parties .effect .«赠送等分钟与旗舰独立计算按各自有效期刷新» s = .yes ∧
    paragraph_7496.scope .user .permission .«配合会员额度使用» s = .yes ∧
    paragraph_6913.scope .provider .effect .«赠送时长不结转自然月一日恢复» s = .yes ∧
    a.1 + a.2 = day + gift - use ∧ b.1 + b.2 = day + gift - use ∧
    afterMidnight b ≤ afterMidnight a ∧
    afterMidnight a - afterMidnight b ≤ min day (min gift use) ∧
    afterMidnight (baseFirst 80 900 60) = 2340 ∧
    afterMidnight (giftFirst 80 900 60) = 2280 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_, rfl, rfl⟩
  all_goals simp only [afterMidnight, baseFirst, giftFirst]; omega

theorem exhaustion (suspect : Truth) :
    let s : Evidence := fun
      | .«转写额度用尽» | .«达到当日额度» | .«认为用量有误» |
        .«相当且合理» | .«任务超公平使用上限» => .yes
      | .«发现涉嫌滥用或违约» | .«另触发公平使用或防滥用机制» => suspect
      | _ => .unknown
    paragraph_6783.scope .provider .effect .«自然月一日恢复三百分钟不结转»
      (observe [.«标准会员»] []) = .yes ∧
    paragraph_7047.scope .provider .effect .«按开通日对应权益周期重置»
      (observe [.«高级会员»] []) = .yes ∧
    paragraph_4035.scope .provider .effect .«每月赠九百分钟不结转次月一日重置»
      (observe [.«绑定QwenNoteA2», .«绑定后前三年»] []) = .yes ∧
    paragraph_7261.scope .user .permission .«继续录音导入音频及管理既有内容» s = .yes ∧
    paragraph_7261.scope .user .effect .«新记录暂不能完成文字转写» s = .yes ∧
    paragraph_2395.scope .parties .effect .«不表示账号违规» s = .yes ∧
    paragraph_2523.scope .user .permission .«等待刷新或使用其他可用权益» s = .yes ∧
    paragraph_2624.scope .user .permission .«经客服申请核查» s = .yes ∧
    paragraph_2534.scope .provider .power .«排队延后降速限流或终止当次任务» s = suspect := by
  cases suspect <;> decide +kernel

theorem separateSeats (circumvent : Truth) :
    let privateUse : Evidence := fun
      | .«同一账号» | .«权益归属个人» => .yes
      | .«为规避计量或公平使用上限» => circumvent
      | _ => .unknown
    let office := observe [.«企业管理员依规则正常分配或调整席位», .«企业多席位»,
      .«权益归属组织», .«组织成员»] [.«产品规则另有说明», .«权益归属个人»]
    paragraph_797.scope .user .permission .«在该组织内使用» office = .yes ∧
    paragraph_822.scope .user .ban .«转让出借共享或重新分配» privateUse = .yes ∧
    paragraph_7421.scope .parties .effect .«付费权益绑定个人账号不绑特定设备» privateUse = .yes ∧
    paragraph_7444.scope .parties .effect .«多设备共享账号额度» privateUse = .yes ∧
    paragraph_1885.scope .parties .effect .«不算账号共享或交换» office = .yes ∧
    paragraph_2118.scope .parties .effect .«各席位单列不合并共享» office = .yes ∧
    paragraph_3171.scope .user .ban .«转让或提供他人使用账号» privateUse = .yes ∧
    paragraph_2014.scope .user .ban .«多账号共享换号切设备网络拆分批传定时排队等» privateUse =
      circumvent := by
  cases circumvent <;> decide +kernel

theorem manual (burden : Truth) :
    let s : Evidence := fun
      | .«非本人录音» | .«上传的录音纪要文件所有者» | .«平台书面许可» => .yes
      | .«明显异于个人正常的大批音频» | .«明显超人工节奏持续占用» |
        .«完成必要安全合规评估» => .no
      | .«对系统算力或他人公平使用造成不合理负担» => burden
      | _ => .unknown
    paragraph_2174.scope .user .ban .«提交异常音频或持续占用» s .allNeedBurden = burden ∧
    paragraph_1057.scope .user .ban .«提交异常音频或持续占用» s .occupationNeedsBurden = .yes ∧
    paragraph_1964.scope .user .duty .«事先取得全部录音当事人同意» s = .yes ∧
    paragraph_1939.scope .user .ban .«以脚本插件自动工具机器人接口模拟等非人工方式发起提交转写总结等任务» s =
      .yes ∧
    paragraph_5003.scope .user .ban .«使用自动化工具访问或干扰服务» s = .yes ∧
    paragraph_336.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s .bothChecks = .yes ∧
    paragraph_336.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s .writtenException =
      .no ∧
    paragraph_522.scope .parties .effect .«上述限制不影响本人正常下载注册使用» s = .yes := by
  cases burden <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenNoteQuota
