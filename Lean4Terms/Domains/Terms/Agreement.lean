import Lean4Terms.Domains.Terms.VocabularyFacts
import Lean4Terms.Domains.Terms.VocabularyActions

namespace Lean4Terms.Agreements

inductive Party where
  | user | provider | organization | external | minor | guardian | otherUser
  | group | authority | userOrThird | anyone | parties | administrator
  | station | carrier | organizer
  deriving BEq, Repr

inductive Force where
  | permission | duty | ban | power | advice | effect | priority | disclaimer
  | possibility | liability | effort | noDuty | claim
  deriving BEq, Repr

inductive Way where
  | direct | allow | authorize | assist | make | copy | publish | distribute | resistSpread | erase
  | upload | transmit | store | download | share | useSoftware | encourage | instruct | consent
  | input | post | modify | induce | deploy | scan | shoot | convert | output
  deriving BEq, Repr

inductive Reading where
  | common | separateIdle | jointIdle | posted | uploaded | independentBans | purposeLimited
  | eitherLicense | independentGrounds | publicInterestRequired
  | permitOnlySpecificUse | permitAlsoExtendsScope
  | literalPolicy | agreementSelfReference | unlessStopped | unlessObjecting
  | browseAndBuy | browseOrBuy | safeguardBoth | safeguardConsentOnly
  | eitherResponseMissing | bothResponsesMissing
  | reviewFirstOnly | reviewAppliesToBoth | neverUsed
  | reportSuffices | violationRequired | separateDownload | commonMethod
  | printedReference | currentParagraph | independentAdmin | triggeredAdmin
  | rightOnIncrease | conditionalCancellation
  | fromNextDay | includingCompletion | includeBothEnds
  | allRefunds | markedRefunds | shipAndHandle | shipOrHandle
  | lawfulAndNecessary | lawfulOrNecessary
  | uncheckedExit | remainingInterests | directClearance | followingWaiver
  | wordDuration | digitDuration
  | noReplyOrApproval | neitherReplyNorApproval
  | absenceOfBoth | absenceOfJointUse | literalBan | writtenException
  | anyLinkedOrder | pendingLinkedOrder | verificationClock | requestClock
  | cumulativeVenues | overseasCarveout | timelySubmission | missedSubmission
  | allCustomers | entityWarranties | countRequests | countService
  | lawAndConsent | lawOrConsent | legalTrigger | managementTrigger
  | eitherDelay | combinedDelay | allUnproven | ordinaryUnproven
  | excludePlatformProof | excludeTransaction | distinctShapes | allShapes
  | thresholdInclusive | thresholdStrict | invoiceAlways | invoiceIfIssued
  | gapOnly | generalOverride | anyViolation | jointViolation
  | eitherLock | bothLocks
  | returnAlways | hostVoids
  | exactlyThreeIncluded | strictlyEarlier
  | beforeDispatch | beforeDelivery
  | consentRequested | consentSecured
  | visibleOnly | bothMarks
  | carveOutAll | carveOutDisclaimer
  | allDownloads | licensedInstall
  | literalBaidu | storeAccount
  | paidShortage | uponCancellation
  | idleDaysNeither | idleDaysJoint
  | idleMonthsNeither | idleMonthsJoint
  | noGrant | uncertainGrant
  | cancelChosen | cancelCompleted
  | literalAdult | intendedMinor
  | noThresholdAmount | noExtraSteps
  | anyPayment | sameSoftware
  | asAgent | independentExample
  | anyIdle | neitherActive
  | fromSixth | rollingWeek
  | countMany | countExcess
  | verificationAndOther | verificationOrOther
  | applicationWaiver | completedWaiver
  | otherPresent | otherAbsent
  | onlyImageEdits | anyServerUpload
  | previousDate | elapsedDay
  | multiLogin | oneDeviceOneSession
  | atLeastTwoPhones | moreThanTwoPhones
  | atLeastThreeDevices | moreThanThreeDevices
  | requestGrant | impliedGrant
  | allServiceData | reservedData
  | contactAsPrinted | complaintByAnalogy
  | literalRequest | omittedNegation
  | directReference | limitedUse
  | postedOnly | followsUpload
  | purposeSuffices | maskingFirst
  | bothNeedReport | riskIndependent
  | positiveBalance | unconfirmedBalance
  | jointAttribution | eitherAttribution
  | noticeAsReceived | validNoticeOnly
  | zeroCap | payingOnly
  | scopeAuthorization | resultAuthorization
  | paymentStepOnly | allStepsOfPayment
  | lastDayStart | termExpiry
  | feedbackIncludesConversation | feedbackOnly
  | minimumEither | higherAge
  | confirmIfRequired | bothIfRequired
  | currentSwitch | collectionSwitch
  | firstDefault | resetDefault
  | closedBands | upperBand | lowerBand
  | expressUSLiteral | expressUSContext
  | expiryAlone | noticeOrDemand
  | originalReceipt | silenceExpiry
  | sameNumber | crossReference
  | onePartyLate | bothPartiesLate
  | anyEnd | continuedNeed
  | wholesaleAndResale | wholesaleOrResale
  | bothChecks | eachMissingOnly
  | courtAll | courtResidual
  | literalRole | omittedNot
  | siteOnly | resellerRoute
  | listedMethods | listedAddresses
  | wholeSubscription | futureMonths
  | directInstruction | recurringMandate
  | noPaymentEver | noRecentPayment
  | articleEightOnly | crossReferencedContacts
  | recordingBoth | recordingEither
  | stopOpportunity | literalOmission
  | exceptionNeedsSeparate | policyIndependent
  | neitherChallenge | oneMissingChallenge
  | agreementOrNecessaryCompliant | complianceAlways
  | detectedAlone | writtenTrigger
  | mobileAll | mobilePersonal
  | allRecordingFiles | cloudRecordingOnly
  | atTargetThirtyThree | aboveTargetThirtyThree
  | commitmentOnly | agreementSufficient
  | customerAgreement | dataSubjectAgreement
  | allThirdParties | listedSharingExceptions
  | californiaResidence | residenceAndPresence
  | modeOnly | brandAlways
  | noticeOnWeb | advanceOnBoth
  | allNeedBurden | occupationNeedsBurden
  | chargeOnAction | chargeOnProven
  | independentReturn | qualityDetailOnly
  | rawUseBroad | derivedOnly
  | notesInventory | dingInventory
  | imageLiteral | convertedSpeech
  | consentLimitsAll | consentLimitsHandling
  | consentAppliesToDelegation | standAloneDelegation
  | paidBreachOnly | paidUseAlone
  | automaticRecovery | selectedRecovery
  | verifiedMember | inviteDefined
  | headingConsequence | idleDecision
  | noRawStorage | noOtherPurpose
  | repeatedExcess | repeatedOrExcess
  | continuationOnly | impliedLimitedLicense
  | postCapLiteral | membershipCap
  | renewBySeventh | renewWithinSeven
  | cloudTrigger | cloudExercise
  | arrearsOnly | arrearsTermination
  | windowOnDebt | windowOnPause
  | queueAtRecovery | queueAtArrears
  | gatewayDeemed | gatewayContinued
  | lossBySubject | lossByBreach
  | clusterParallel | writtenSwitch
  | separateAdvisor | planRequired
  | necessaryTransfer | allSafeguards
  | trainExpress | trainCarveout
  | innovationInput | innovationData
  | spaceNoticePower | spaceNoticeDuty
  | mirrorCapWhole | mirrorCapWarranty
  | channelListed | channelTopic
  | backupPossible | backupExcluded
  | moreThanOneStream | moreThanTwoStreams
  | obstructionLast | obstructionAll
  | senderLiteral | senderContext
  | voiceRefuseBoth | voicePermit
  | namedAVDS | websiteInspection
  | holdOnLapse | holdOnSuspension
  | allNodeCopies | exceptIncidental
  | allAgentRegions | residualAgentRegions
  | titleLingma | namedQoder
  | certificateFinding | certificateDecision
  | recordAll | recordLocal
  | allAutoCalls | intrusiveAutoCalls
  deriving BEq, Repr

/-- A valuation describes one transaction and object, not all users or all works. -/
abbrev Evidence := Fact → Truth

def both : Truth → Truth → Truth
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def either : Truth → Truth → Truth
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

def invert : Truth → Truth
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

structure Gate where
  required : List Fact := []
  excluded : List Fact := []
  alternatives : List Fact := []

def Gate.eval (g : Gate) (s : Evidence) : Truth :=
  let a := g.required.foldl (fun v f ↦ both v (s f)) .yes
  let b := g.excluded.foldl (fun v f ↦ both v (invert (s f))) .yes
  let c := if g.alternatives.isEmpty then .yes else
    g.alternatives.foldl (fun v f ↦ either v (s f)) .no
  both (both a b) c

def observe (positive negative : List Fact) : Evidence := fun f ↦
  match positive.contains f, negative.contains f with
  | true, false => .yes
  | false, true => .no
  | _, _ => .unknown

/-- Try one admissible disjunct. Re-evaluation detects incompatible assumptions. -/
def Gate.exampleState (g : Gate) : Evidence :=
  let choice := (g.alternatives.filter fun f ↦ !g.excluded.contains f).take 1
  observe (g.required ++ choice) g.excluded

/-- Each occurrence carries its polarity. An exception blocks applicability. -/
def Gate.inputs (g : Gate) : List (Fact × Bool) :=
  (g.required ++ g.alternatives).map (·, true) ++ g.excluded.map (·, false)

/-- Hold all other observations fixed. When testing one disjunct, explicitly
    rule out the others. This is a local sensitivity test, not a claim that
    every valuation can arise in a particular product or under applicable law. -/
def Gate.isolate (g : Gate) (key : Fact) (value : Truth) : Evidence := fun f ↦
  if f == key then value
  else if g.alternatives.contains key && g.alternatives.contains f then .no
  else g.exampleState f

def Gate.response (g : Gate) (input : Fact × Bool) (value : Truth) : Prop :=
  g.eval (g.isolate input.1 value) = if input.2 then value else invert value

instance (g : Gate) (input : Fact × Bool) (value : Truth) :
    Decidable (g.response input value) := by unfold Gate.response; infer_instance

def Gate.sensitive (g : Gate) : Bool :=
  g.inputs.all fun i ↦ [Truth.yes, .no, .unknown].all fun v ↦ decide (g.response i v)

structure Rule where
  actor : Party
  force : Force
  counterpart : Party
  action : Action
  gate : Gate
  way : Way
  reading : Reading
  takesPriority : List String

inductive Result where
  | unknown | outside | fulfilled | breached | applicable
  deriving BEq, Repr

/-- The event is the actor's performance, or the debtor's performance for a claim.
    An applicable power or disclaimer never asserts an event or excuses a separate duty. -/
def Rule.assess (r : Rule) (s : Evidence) (event : Truth) : Result :=
  match r.gate.eval s with
  | .unknown => .unknown
  | .no => .outside
  | .yes =>
    match r.force with
    | .duty | .claim | .ban =>
      match (if r.force == .ban then invert event else event) with
      | .yes => .fulfilled
      | .no => .breached
      | .unknown => .unknown
    | _ => .applicable

def Rule.checked (r : Rule) : Bool :=
  let s := r.gate.exampleState
  let pair := (r.assess s .yes, r.assess s .no)
  match r.force with
  | .duty | .claim => pair == (.fulfilled, .breached)
  | .ban => pair == (.breached, .fulfilled)
  | _ => pair == (.applicable, .applicable)

def express (actor : Party) (force : Force) (toward : Party) (actions : List Action)
    (gate : Gate := {}) (ways : List Way := [.direct]) (reading : Reading := .common)
    (takesPriority : List String := []) :
    List Rule :=
  actions.flatMap fun action ↦
    ways.map fun way ↦ ⟨actor, force, toward, action, gate, way, reading, takesPriority⟩

structure Clause where
  start : Nat
  locator : String
  fingerprint : String
  sources : List Nat
  needs : List String
  rules : List Rule
  reason : String

def clause (start : Nat) (locator fingerprint : String) (groups : List (List Rule))
    (sources : List Nat := []) (needs : List String := []) (reason : String := "") : Clause :=
  ⟨start, locator, fingerprint, sources, needs, groups.flatten, reason⟩

structure Agreement where
  version : String
  operator : String
  clauses : List Clause

def Agreement.rules (a : Agreement) : List Rule := a.clauses.flatMap (·.rules)

def Agreement.matches (a : Agreement) (act : Action) (view : Reading) : List (Nat × Rule) :=
  a.clauses.flatMap fun c ↦
    (c.rules.filter fun r ↦ r.action == act && (r.reading == .common || r.reading == view)).map
      fun r ↦ (c.start, r)

def Agreement.parties (a : Agreement) : List Party :=
  (a.rules.flatMap fun r ↦ [r.actor, r.counterpart]).eraseDups

def Agreement.openTerms (a : Agreement) : List (Nat × String) :=
  a.clauses.flatMap fun c ↦ c.needs.map fun n ↦ (c.start, n)

def Agreement.priorities (a : Agreement) : List (Nat × Rule) :=
  a.clauses.flatMap fun c ↦
    (c.rules.filter fun r ↦ r.force == .priority).map fun r ↦ (c.start, r)

def Agreement.checked (a : Agreement) : Bool :=
  !a.clauses.isEmpty && a.clauses.all fun c ↦
    if c.rules.isEmpty then !c.reason.isEmpty else c.reason.isEmpty && c.rules.all Rule.checked

/-- Independent grounds for the selected action form a disjunction. Omitting
    `toward` asks whether there is any counterpart. Supply it when distinguishing,
    for example, a report to an authority from a notice to a user.
    A missing rule gives no answer, even when every other rule was inspected. -/
def Clause.scope (c : Clause) (actor : Party) (force : Force) (act : Action)
    (s : Evidence) (view : Reading := .common) (way : Way := .direct)
    (toward : Option Party := none) : Truth :=
  let rs := c.rules.filter fun r ↦
    r.actor == actor && r.force == force && r.action == act && r.way == way &&
      (toward.isNone || toward == some r.counterpart) &&
      (r.reading == .common || r.reading == view)
  if rs.isEmpty then .unknown else
    rs.foldl (fun v r ↦ either v (r.gate.eval s)) .no

/-- A fee cap is a bound, not a promise to pay the cap. No sum is inferred from silence. -/
def withinCap (scope : Truth) (paid award : Option Nat) : Truth :=
  match scope, paid, award with
  | .yes, some p, some a => if a ≤ p then .yes else .no
  | _, _, _ => .unknown

/-- An override requires evidence of scope AND a supplied, identified competing rule.
    The caller supplies the specific conflict, never just a newer publication date. -/
structure Binding where
  start : Nat
  reference : String
  version : String
  verifiedScope : Truth

def Agreement.unresolved (a : Agreement) (bindings : List Binding) : List (Nat × String) :=
  a.openTerms.filter fun (start, key) ↦
    !bindings.any fun b ↦
      b.start == start && b.reference == key && !b.version.isEmpty && b.verifiedScope == .yes

def Clause.preference (c : Clause) (act : Action) (s : Evidence) (binding : Binding)
    (view : Reading := .common) (actor : Party := .provider) : Truth :=
  let localScope := c.scope actor .priority act s view
  -- Scope and reference must belong to the same operative rule.
  let linked := c.rules.filter fun r ↦
    r.actor == actor && r.force == .priority && r.action == act && r.way == .direct &&
      (r.reading == .common || r.reading == view) && r.takesPriority.contains binding.reference
  if localScope == .no then .no
  else if linked.isEmpty || binding.start != c.start || !c.needs.contains binding.reference ||
      binding.version.isEmpty || binding.verifiedScope != .yes then .unknown
  else linked.foldl (fun v r ↦ either v (r.gate.eval s)) .no

end Lean4Terms.Agreements
