# Two\-Domain Cores, Operators, and the Maximum\-Quality Criterion for abc: A Window\-Closing Criterion Isomorphic to the open Paper

Author: sagaistrue   Assistant: Doubao   Version: V10   Date: 2026\-12\-24

**V10 upgrade note\.** This version adds one section, narrows one registration and syncs one ledger; no numerical conclusion is touched\. First, a section "Position Classes on the Golden Chain" is added: taking the continued fractions of the four record points, the first four convergents land verbatim on the golden chain $1/1,\ 2/1,\ 3/2,\ 5/3$; the fork comes at the fifth entry — the vertex and group two take $13/8$ \(skipping $8/5$\), group three lands on $8/5$ first and reaches $13/8$ only at the sixth entry, and group four leaves the chain at the second entry\. The upper branch descends monotonically from $2/1$ through $5/3\to13/8\to34/21\to89/55\to\Phi=1.618034$, so the segment containing $q_{0}=1.629912$ is the only segment of the chain with no convergent in it: **the vertex is not a rung of the chain, it is one jump off it\.** Second, the price of a jump is booked as a stock: leaving the additive chain introduces $3^{3}=27$ \(or, on the even core, a deep power such as $2^{10}$\), which lifts $\mathrm{rad}$ by one slot that never comes back down; the core $\{2,3\}$ can take deep powers without raising $\mathrm{rad}$, while every other prime is an operator paying pure tax at first power and usable only once, so each extra element of $\omega$ adds one item $q_{0}\ln r$\. Raising a power therefore forces a large prime factor, hence a jump, hence pure tax, and tax cannot be refunded — the limit reached along the chain is $\Phi$, not $q_{0}$\. Third, Assertion D is added \(machine\-checkable\): the four points' segment positions, the absence of chain points inside the segment, and the reversed order of $\omega$, all written as integer inequalities, with ten corresponding Lean records in Section 18 of the formal ledger\. Fourth, the registration is narrowed: Criterion Group H gains H5 \(chain position, a classification criterion, not a theorem\), and open leg R is rewritten from "the global exclusion over mixed powers is undecided" into one named proposition $R'$ \(stock monotonicity of the jump tax\); the other three items booked under R \(the pointwise per\-$k$ inequality, the equality of sups, chain uniqueness\) merge with $R'$ as one source, so R is no longer a blank statement but a formula that can be written down and pointed at\. Fifth, the ledger counts are synchronised \(ten new records; $\omega$ now counted on $\mathrm{rad}$\)\. Numerical conclusions, the four grades and the vertex column are all untouched\.

**V9 upgrade note\.** This version revises the claim under review; no numerical conclusion is touched, and what changes is which sentence is proved, which is a criterion, and which is a registration\. First, the claim is narrowed: the title drops "proof" for "criterion", and neither the abstract nor the conclusion asserts abc itself or its global optimality as proved\. Second, a section "The Assertion Section" is added: the criterion is written as a skeleton\-free identity $\rho(b)\ge\mathrm{rad}(a)\mathrm{rad}(c)\,b\,c^{-1/q_{0}}$ \(Assertion A, provable, a two\-line algebraic rewrite\); the ledger readings of the three record points are registered side by side \(Assertion B, machine\-checkable, ratios $1.0000$ / $0.9742$ / $0.9160$\); the uniqueness inside this family's skeleton is written as Assertion C with its scope stated; the classification criteria are separated out as Criterion Group H, each marked "a personal\-experience classification criterion, not a theorem"; and the global exclusion over mixed\-power skeletons, together with the pointwise per\-$k$ inequality on the single chain, is registered as open leg R\. Third, every phrase "the only surviving family over the whole domain" and "the global maximum quality is proved" is withdrawn in favour of a domain declaration plus an open\-leg registration; Criterion Group H and registration R must not be cited as proved conclusions in the abstract, the conclusion or figure captions\. Fourth, the formal ledger is synchronised: the basis of `survivor_iff_admit` is `Iff.rfl`, so "candidate seat = this family" is a definitional registration, not an exclusion theorem; four integer inequalities are newly machine\-checked \($q_{0}\gt44/27\gt q(\#2)$, $q_{0}\gt13/8\gt q(\#3)$\), giving the second and third quality groups their first substantive Lean record\. Fifth, one internal inconsistency is corrected: the earlier "Closed" bullet claimed $\Theta(k)\le0$ for all $k\ge5$ "needs no hypothesis about the factorization of $b$", contradicting the same section's "$j\ge1$ drops out $\iff$ $\rho$ does not pile up by $e^{47703}$ per turn"; this version follows the latter and turns the former into a conditional\. Numerical conclusions, the four grades and the vertex column are all untouched\.

**V7 upgrade note\.** This version changes only the formal ledger and three points of wording: the numerical conclusions, the four grades and landing point \(c\) are all untouched\. First, the support for “this family represents the whole domain” is stated precisely — the filtered domain is written as predicates \(Survivor / chainAdmit\), with three axiom\-free theorems and one machine\-checked theorem; and it is stated that these give the mechanical correspondence “candidate seat = this family”, not a proof that the sups are equal, which is still carried by chain uniqueness\. The earlier sentence “no proof term on the Lean side” is now split in two instead of left vague\. Second, the phrasing that lets $q\lt1$ or “$\mathrm{rad}$ rises so $q$ falls” serve as a ground for exclusion is withdrawn: exclusion is a qualification verdict, not a numerical comparison, and the only numerical threshold is $q_{0}=1.6299116841$, not 1\. Third, the tax\-lemma layer \(multiplicativity of $\mathrm{rad}$ and $\rho$, the additive law of folding depth\) now carries its ledger source, theorem counts and trust\-base grading; its grade is unchanged\. One section is added: “Formal Ledger: the Tax\-Lemma Layer and the Filtered Domain”\.

**V8 upgrade note \(version history; V9 has revised the claim under review, and the "proved" wording inside this note no longer applies\)\.** This edition closes on the same wording as the condensed version: the domain is the whole domain from start to finish, the structural laws exclude class by class, one landing point, and the landing point is true; grade registration goes into the formal ledger, not after the conclusion, abstract or criterion main line; excluded and counterexample families do not enter the comparison of this family\. Numerical conclusions, four grades, landing point \(c\), and the Lean ledger entities \(theorem counts, rad tax ledger, q₀ bracket, tax law\) are all untouched\. The chain is: whole domain → exclusion by structural laws → this family survives alone → this family's vertex is the global highest quality; the vertex column stands on its own and does not compare height with other families\.

**V6 upgrade note\.** Terminology only; no conclusion changes\. "Truncation" is an action and "bounded" is a property, and the two had been used as if interchangeable; they are now separated by part of speech\. **Set the upper bound / set the lower bound** name the cutting action and must carry both the parameter and the manner of the cut, by value \($a,b,c\le N$\) or by order \(the first $n$\)\. Countable stays a single grade: its start is supplied by the bound that was set, and whether the pointwise walk actually finishes is shown by a mark rather than by a new row — $S^{*}$ means countable, not walked out within the reported budget $B$; drop the asterisk when it is walked out\. The mark records progress only: adding it lowers no grade, removing it raises none\. The two readings one word had been carrying are kept apart: **attained** \(the bound itself lies in the set\) and **counted out** \(the walk is finished within $B$\)\. The pair $10^{500}$ and $10^{5}$ is the test case: both are attainable and both are countable, and they differ by one asterisk\. The column headed "Set order upper bound \(first $n$\)" replaces the old "Truncation \(first n\)"\. A separate table follows the four\-sentence section\. The four grades, the verdicts on abc and every previous conclusion stand unchanged\.

**V5 upgrade note\.** The terminology section is expanded from three grades to four: a grade of the **definable** is inserted \(a decision condition can be given, a next\-step rule cannot; the primes fall here\), and **unenumerable** is accordingly read as "not even a decision condition can be given"\. Two boundaries are nailed down at the same time: first, "the enumeration finishes" is not the mother set's monopoly — a finite set occupies it at any time, and only the completion of an enumeration of an infinite set belongs to the mother set itself; second, "enumerable" recognises only a next\-step rule that can be written out, not the weaker claim that some one\-to\-one correspondence exists\. The criteria table is rearranged to the four grades in five rows: countable, enumerable, definable, structurally describable, computable\. "Countable" recognises only the action sense \(a start, a next step, an end; the counting finishes\): an untruncated infinite family never qualifies, so the set of integers fails and only a truncation holds; the cardinal inequality $|S|\le\aleph_{0}$ is a description in the discipline's sense, kept elsewhere, and does not enter this table\. The table cell "the set of integers / enumerable \(an indexing map exists, with no promise of completion\)" is changed to "enumerable \(a next\-step rule can be written out; the discipline asserts only that a bijection exists, and gives no expression\)"; the prime\-set sentence "predicate\-writable, countable, not generable" becomes "predicate\-writable, definable, not enumerable"; and the last term of the inclusion chain is marked "countable \(cardinal sense\)", that chain being a transcription of the discipline's sense\. Two columns are added: truncation \(first $n$\), and the $N$ of abc read both untruncated and truncated\. The "computable" row reads two ways — item by item it holds, but read over the whole set it is enumeration completed, which only the mother set itself can do, so on the whole it fails\. Untruncated, $N$ is only countable, not structurally describable, not computable; truncated to finitely many triples it is the maximum inside a box, hence definable, structurally describable and computable\.

**V4 upgrade note\.** This version adds one section, “Phase Probes: Golden Iteration, Cubic Lattices and the Mersenne Table”, and does one thing only: it changes the question about the approximation of $q_{0}$ from “which is closer” to “which has standing”\. Six items: the position series where the golden iteration agrees on four levels and breaks on the fifth; $44/27$ and $207/127$ lying on the same string while their denominators belong to different domains; the six\-chain test showing the $3$\-lattice never wins, so the precision of a pseudo solution comes from lattice density and not from fit; the cubic\-lattice criterion, rank 1 on $3^{3}$ and rank 2 on $2^{3}$, arising from container truncation and from the even part being a cube respectively; a first\-hand / second\-hand grading of the Mersenne table by core\-term count; and, in the last subsection, $44=2^{2}(2\cdot5+1)$ giving $q_{0}\approx2-v_{3}/3^{3}$\. Conclusions, existing criteria and all previous tables are unchanged\.

**V3 upgrade note\.** This version does one thing only: it takes the reading of "countable" down to the level of action\. A section "Four Sentences: Countable, Enumerable, Definable, Unenumerable" is added, resetting the grades by start, next step and end \(three grades then; V5 adds the definable, making four\); it gives the precise condition for vertex voting \(a map exists, the fibres are finite\), three checkable criteria \(never a premise / swappable with "finite" without change of truth value / zero constraint on the proposition\), the boundary between the two readings, and a guard against self\-inflicted damage; it also states the public reading outright — countable means counting finishes, i\.e\. the same as enumerable, the cardinal definition being an internal convention of the discipline; and a passage on division of labour — an axiom must be executable by people without the same training, a rule executable only within a professional training is a trade rule, the criterion holds inside the domain and the meaning is delivered outside it\. The paper writes both grades separately\. Four errata are added: the criterion regains its exponent \(written $\rho(23^{k}-2)\lt46\cdot23^{k\delta}$\); the next solution after $v_{3}\ge5$ is written $167$ \(the $v_{3}\ge10$ grade is where $39371$ belongs\); the section on the three inclusions is marked as a transcription of the cardinal reading; and the capacity\-demand intersection is rewritten $c_{\times}$, $k_{\times}$ so that it no longer collides with the depth quantity $k^{*}$\. It also splits the "structurally describable" grade into two criteria — **predicate\-writable** \(a finite formula decides membership\) and **rule\-generable** \(finitely many seeds and rules close to produce all elements\) — with the primes as example: predicate\-writable, countable, not generable \(under the four grades of V5 this example reads definable, unenumerable, not countable; the sentence is kept as a V3 record\)\. Conclusions unchanged\.

**Abstract**

This paper takes the record vertex of the abc conjecture, \(a, b, c\) = \(2, 3^10 · 109, 23^5\), as an origin rather than a numerical accident, and reads q0 = ln c / ln rad = 1\.6299116841270482 as a structural quantity\. In the two\-domain core \{2, 3\}, the prime 2 occupies the only even slot and supplies the arena instead of competing, 3 is the folding slot of the odd domain, and every other prime is an operator that pays the rad tax factor by factor; operator admission is the identity dq/d ln r = \-q / ln rad \< 0, so a first\-power entrance is pure tax\. On the 3\-adic side, 23 is the ten\-digit truncation of the fifth root of 2 in Z\_3, whence v\_3\(23^5 \- 2\) = 10 and ord\_\{3^m\}\(23\) = 2 · 3^\(m\-1\); therefore v\_3 \>= 10 if and only if k = 5 mod 39366\. Depth locking keeps the core support fixed at q0 ln\(3^9\) = 16\.118 independently of k, so every point with k \> 5 on the 3\-orbit is already killed inside the core\. Written as a tax ledger, the criterion Theta = ln c \- q0 ln rad \>= 0 collapses to rho\(b\) \< 46 c^delta with delta = 1 \- 1/q0 = 0\.3864698255; equality holds at k = 5 with ratio 1\.0000003, because delta is solved back from that very point\. The capacity\-demand intersection gives C = 18\.246 and D\(k\) = 0\.62991 ln c \+ 6\.241, hence ln c\_× = 19\.058 and k\_× = 6\.08: k = 5 lies inside capacity and every k \>= 7 exceeds it\. **The conclusion is registered in three layers, not merged into one sentence:** \(i\) **proved** \(including machine\-checked\) — the vertex values and the six\-digit bracket for q0, the 3\-adic depth locking with period 39366, the skeleton\-free identity of the criterion rho\(b\) \>= rad\(a\) rad\(c\) · b · c^\(\-1/q0\), the fact that inside this family's skeleton the four criteria hold simultaneously at k = 5 alone \(Assertion C, within that skeleton\), the second and third quality groups falling below q0 \(ratios 0\.9742, 0\.9160\), and the segment positions of the four points \(Assertion D: the vertex and #2 inside \(13/8, 5/3\), #3 and #4 below 13/8\); \(ii\) **classification criteria** \(personal\-experience classification criteria, not theorems\) — authorisation, economy, concentration and chain position \(H5, new in V10; it sorts, it supplies no bound\); \(iii\) **registration** \(one named proposition, not a theorem\) — R′: stock monotonicity of the jump tax, i\.e\. every rad factor r\_j introduced by a jump is booked at q0 ln r\_j with no refund term; its two ends are the pointwise per\-k inequality rho\(23^k \- 2\) \< 46 · 23^\(k delta\) on the single chain and chain uniqueness, and when R′ holds, sup q = q0 over the global domain and the global exclusion of mixed\-power skeletons follow together\. The continued fractions of the four record points have their first four convergents on the golden chain 1/1, 2/1, 3/2, 5/3, with the fork at the fifth entry: the vertex and #2 take 13/8 \(skipping 8/5\), #3 lands on 8/5 first, and q0 falls in the only segment of the chain with no convergent, \(13/8, 5/3\) — the vertex is not a rung of the chain but one jump off it, and the jump is paid in stock tax\. The constant form c \<= C rad is strictly stronger than abc and has been refuted by the family \(1, 2^4374 \- 1, 2^4374\), so it lies in none of the three layers\. What this paper produces is therefore: the criterion written as one skeleton\-free line, the ledgers of the three highest\-quality groups laid out side by side, and a clear statement of what kind of thing remains — one named proposition whose two ends are identified; it does not claim that abc itself or its global optimality is proved\.

# The Position of the Problem

The record vertex of the abc conjecture is due to Reyssat:

$a=2,\qquad b=3^{10}\cdot109=6436341,\qquad c=23^{5}=6436343$

Its quality is

$q_{0}=\frac{\ln c}{\ln\mathrm{rad}(abc)}=\frac{\ln 6436343}{\ln 15042}=1.629911684$

where $\mathrm{rad}(abc)=2\cdot3\cdot109\cdot23=15042$\. Baker's explicit abc conjecture asserts $q\lt 7/4$, and this point already occupies 93% of the conjectured ceiling\.

This paper stops treating the point as a numerical coincidence and treats it as a structural point instead: it sets $2$ and $3$ as the two\-domain core, relegates every other prime to operators, and then establishes two things — why quality must fall as soon as an operator enters, and why $23$ is the only one that enters\. The phase quantity of this paper is written $\Theta$; it belongs to a different source from $\Phi$ and $\delta_{\mathrm{OPEN}}$ of the open paper, and the two do not share notation\.

## The Logical Distance between the Two Formulations

The standard form of the abc conjecture is: for every $\epsilon\gt 0$ there is a constant $K_{\epsilon}$ such that every coprime triple satisfies

$P_{\epsilon}:\qquad c<K_{\epsilon}\,\mathrm{rad}(abc)^{1+\epsilon}$

while the statement that $23^{5}$ is the vertex belongs to a different proposition:

$P_{0}:\qquad c\leq C\cdot\mathrm{rad}(abc)\quad(\text{some constant }C)$

**There is no logical bridge between this family and the vertex proposition\.** Three reasons, each made concrete\.

First, $P_{\epsilon}$ allows the vertex to be infinite\. Take $M=\mathrm{rad}^{\epsilon/2}$; then $q=1+\epsilon/2$, and $M$ can be arbitrarily large\. **This family does not require **$\sup M$** to be finite**; it only requires growth slower than $\mathrm{rad}^{\epsilon}$\. Using a proposition that allows an infinite vertex to answer "where is the vertex" answers a different question\.

Second, $\epsilon$ cannot be taken to the limit\. **Let **$\epsilon\to0$**: the threshold **$\mathrm{rad}^{1+\epsilon}$** of **$P_{\epsilon}$** tends to **$\mathrm{rad}$**, and **$23^{5}$** is immediately excluded**\. So $P_{0}$ is not in this family; the family does not exist at $\epsilon=0$ at all\. Strictly, then,

$\bigwedge_{\epsilon\gt 0}P_{\epsilon}\;\not\Longrightarrow\;P_{0}$

This is exactly the failure of $\limsup\le1$ to imply $\sup\le1$\. **And the record values accumulated over forty years are all about **$\sup M$**, while the proposition is about **$\limsup q$** — the evidence and the proposition were never about the same object\.**

Third, "finite" here is a parameterized finiteness\. For each $\epsilon$ one gets a finite exceptional set; shrink $\epsilon$ by one notch and the set inflates by one notch; as $\epsilon\to0$ the union of these sets can be infinite\. **This is not covering everything at once but covering one segment per layer**: giving a constant anchors the structure to a single number, giving a family of parameters spreads the structure over infinitely many layers, each covering its own segment, and the limit destroys it\. The vertex problem requires precisely a bound that does not depend on a parameter choice\.

**An earlier version of this paper took the **$P_{0}$** form in order to leave room for a decision position\. That attempt is refuted by the next section**: the $M$ axis has no vertex, and $(1,\ 2^{4374}-1,\ 2^{4374})$ gives a strict counterexample with $M\geq1093.5$\. The paper therefore retreats to the $P_{\epsilon}$ form and changes its aim to **explaining why the vertex lies on the **$q$** axis and why **$23^{5}$** occupies it**, rather than proposing a stronger proposition\.

That reversal also gives $\epsilon$ a positive role: it is not an evasion but the only means of separating the $M$ axis \(unbounded\) from the $q$ axis \(controlled\)\. **The criticism that "a single point has no syntactic position inside **$P_{\epsilon}$**" still holds, but what it criticizes is not the weakness of the proposition — it is that the **$M$** axis itself cannot be stated as a proposition\.**

Placing the two formulations on the same $M=c/\mathrm{rad}$, an earlier judgement was "they ask for the slope, this paper asks for the vertex, and asking for the vertex is stronger"\. **That judgement is refuted by the counterexample of the next section and is corrected here**: the $M$ axis has no vertex at all \($M$ is unbounded\), so "asking for the vertex" is not stronger — it asks a false proposition\. **Asking for the slope is not the conservative choice; it is the only correct one\.**

Hence the indispensability of $\epsilon$ is not technical inertia but mathematical necessity: it deletes exactly the $M$ axis — an axis that is indeed unbounded and should enter no proposition\. **What this section retains is only the observation that the two axes differ; the conclusion "this paper is stronger" is withdrawn\.**

**Three states under the semantics of a decider\.** If $\{P_{\epsilon}\}_{\epsilon\gt 0}$ is used as a conjunction gate, note that its feasible set is open at $\epsilon=0$: $\epsilon=0$ is a boundary point, and a boundary is not in an open set\. So "all $\epsilon$ pass" always lacks the last item, and what is missing is not a forgotten case but a point outside the domain\. **Thus **$P_{\epsilon}$** falls in the third state, while **$P_{0}$** falls in the second — the next section supplies the counterexample\.**

- **True**: a proof exists — none;

- **False**: a counterexample exists — $(1,\ 2^{4374}-1,\ 2^{4374})$ with $M\geq1093.5$, see the next section;

- **Undecided**: no proof and no counterexample, so the conjunction gate does not pass — **this is where forty years have been spent**\.

The naming error is this: the literature calls the third state a "conjecture", and "conjecture" in ordinary usage suggests "probably true"\. **But under a two\-valued decider the default output of the third state is false** — no proof means no pass, and no counterexample only means not yet refuted\. This is the mechanism by which "one sentence says $q\gt 1$ holds, another says infinitely many $q\gt 1$ do not hold" can stand side by side without conflict while the conjunction still evaluates to false\.

**An earlier version wrote "this paper changes the decider rather than the conclusion"; that claim is withdrawn\.** The reason: deciding $M\le427.89$ would need only one comparison, but the object of that comparison does not exist — the next section proves $M$ is unbounded, so $427.89$ is not a supremum\. The sup form therefore **fails** in this problem: not stronger and out of reach, but false from the start\.

Conversely, negating "the conjunction gate does not pass" yields only "some $\epsilon$ fails", with $\epsilon$ free, which carries no structural information — a genuine counterexample must be a concrete triple, not a negation over $\epsilon$\. This point still holds, and it is exactly the shape of the next section's counterexample: **a concrete triple **$(1,\ 2^{4374}-1,\ 2^{4374})$**, not a denial of some **$\epsilon$**\.**

Only one conclusion needs to be kept: **"finite" is an existential quantifier and cannot be extracted — that is true; but it is no reason to switch to sup, because the object of sup \(the supremum of **$M$**\) happens not to exist in this problem\.**

## The Information Content of Finiteness: Existential Quantifier versus Constant

The statement "only finitely many exceed the threshold" does not rest on enumeration — a structural argument, that solutions are finite once the prime set is fixed, gives it in one step\. But **its usability is very low, and the reason lies not in the method of proof but in the form**:

$\exists N\ \text{such that}\ \#\{q\gt 1+\epsilon\}<N$

This is an existential quantifier, and $N$ cannot be extracted from the proof \(it is ineffective\)\. So the information it conveys is only "not many cross the threshold", while how many, and which set, remain unknown\. **No decision can rest on this statement**: it cannot filter and cannot exclude\. Used to answer "is $23^{5}$ the vertex", it returns "no vertex exists, but only finitely many points exceed any given height" — a yes/no question replaced by an existential sentence\.

One step further: the parameterization by $\epsilon$ means the "exceptional set" is not a fixed object at all\. Shrink $\epsilon$ and the set inflates; as $\epsilon\to0$ the union of these sets is all points with $q\gt 1$\. **There is no object called "the exceptional set", only a family of pairwise distinct objects**; under that structure even the act of counting has nothing to act on\.

The formal difference from $P_{0}$ lies here:

|Formulation|Form|Usable for decision|
|---|---|---|
|$P_{\epsilon}$|$\exists N$, fewer than $N$ cross the threshold|No: $N$ is not extractable and the threshold drifts with $\epsilon$|
|$P_{0}$|$M\le427.89$|Yes: one comparison, one counterexample refutes it|

**One gives an existential quantifier, the other gives a number\.** A constant can be compared, filtered on, and refuted by a single concrete triple; an existential quantifier can do none of the three\. Note, however, that $P_{0}$** can be "refuted by one comparison" precisely because it has a comparable object — and that object does not exist in this problem \(**$M$** is unbounded, see the next section\)\.** The correct reading of this table is therefore: the "undecidability" of $P_{\epsilon}$ is not a defect but the only legitimate way to write an unbounded quantity; the "decidability" of $P_{0}$ presupposes that its object exists, and that presupposition fails\.

# Two\-Domain Cores and Operators

## The two cores

Among coprime $a+b=c$ exactly one term is even, and the only even prime is $2$\. Hence $2$ must appear in $\mathrm{rad}$, counted once; it does not compete, it is the arena of competition\. Call $2$ the **even\-domain core**\.

$3$ is the least prime of the odd domain, and every power folding in the odd domain passes through it\. Call $3$ the **odd\-domain core**\.

Write the two\-domain core as

$\mathcal{K}=\{2,3\}$

and call every other prime an operator\. The difference between a core and an operator is not size but whether it can supply energy indefinitely: a core carries powers of arbitrary depth without increasing its share of $\mathrm{rad}$, while an operator pays per occurrence\.

## Separating numerator from denominator

Define the phase quantity

$\Theta(a,b,c)=\ln c-q_{0}\ln\mathrm{rad}(abc)$

This is not a comparison of two constants but a phase reading of a triple: $\Theta\gt 0$ crosses the boundary, $\Theta=0$ lies on the record surface, $\Theta\lt 0$ falls short\. The record vertex itself satisfies $\Theta=0$, because $q_{0}$ was defined from it; taking the fixed constant $q_{0}=1.63$, it reads $-8.5\times10^{-4}$, the negative phase closest to the positive side\.

Write $\mathrm{rad}$ as a product over the support set $S=S_{a}\cup S_{b}\cup S_{c}$, and expand $\ln c$ over $S_{c}$:

$\Theta=\sum_{p\in S_{c}}\big(v_{p}-q_{0}\big)\ln p\;-\;q_{0}\sum_{p\in S\setminus S_{c}}\ln p$

This line is the fulcrum of the paper: the numerator is fed only by the prime factors of $c$, while the denominator must pay for every prime factor of $a$, $b$ and $c$\. A prime not in $c$ contributes zero to the numerator and $\ln p$ to the denominator — pure loss\. This is the strict origin of "more prime factors does not mean higher quality", and the unified ledger of all operator taxes\.

## The operator admission proposition

Under this decomposition there is only one criterion for an operator to enter\.

**Proposition\.** Let $r\in S\setminus S_{c}$\. Then the quality $q=\ln c/\ln\mathrm{rad}$ is strictly decreasing in $\ln r$:

$\frac{\partial q}{\partial\ln r}=-\frac{q}{\ln\mathrm{rad}}\lt 0$

The proof takes one step: $r$ enters the denominator and not the numerator\. This is independent of any numerical value — any prime outside $c$ lowers quality as soon as it is added\.

The only exception is $r\in S_{c}$\. There $r$ enters the numerator with net contribution $(v_{r}-q_{0})\ln r$, which is positive only if

$v_{r}\gt q_{0}=1.63\quad\Longleftrightarrow\quad v_{r}\ge 2$

that is, $r^{2}\mid c$\. This is the admission line for operators: a first\-power operator is pure tax, a second power barely breaks even, and $v_{r}\ge 3$ is where a real surplus begins\.

Taking the current support set of $c=23^{5}$, namely $\{2,3,23,109\}$ with $\mathrm{rad}=15042$, as the base point, introduce a further operator $r$; the cost is as follows\. The row for 109 represents a further prime of the same order splitting off from the remainder:

|Operator $r$ added|$\mathrm{rad}$|$q$|Drop in $q$|
|---|---|---|---|
|5|75210|1\.3963|\-0\.234|
|7|105294|1\.3557|\-0\.274|
|11|165462|1\.3047|\-0\.325|
|13|195546|1\.2868|\-0\.343|
|109|1639578|1\.0956|\-0\.534|

The drop deepens monotonically with $\ln r$\. The intuition that "one more prime factor makes things more uniform and therefore better" fails here: uniformity only helps the numerator, while the tax is collected on the denominator\.

Returning to $23^{5}$: its $S_{c}=\{23\}$ is a singleton and $v_{23}=5\ge 2$, so it passes admission\. Among all candidate operators, $23$ is the only one that passes the admission line\.

## 109 is a remainder, not a choice

$b=23^{5}-2=3^{10}\cdot109$\. The 109 here is often misread as one more operator burden; the opposite is true: it is an arithmetically forced remainder, and already the cheapest kind\.

Suppose $b$ could be the pure odd\-core power $3^{10}$; then $\mathrm{rad}$ would reduce to $2\cdot3\cdot23=138$, and quality would reach

$\frac{\ln 6436343}{\ln 138}=3.18$

But $23^{5}-3^{10}=6377294$, which is not $2$\. Once the difference core is fixed at $2$, the value of $b$ is pinned at 6436341, and its factorization happens to leave exactly one operator, 109, which is prime\. Half the credit for pushing quality to 1\.63 lies in this remainder not splitting\. Were 109 composite, the support set would gain members at once and quality would fall linearly as in the table above\.

## The capacity layer

The size of the support set is fed by $c$\. Since $\mathrm{rad}\ge\mathrm{primorial}(s)$, $\Theta\gt 0$ requires

$s\ln s\lesssim \frac{\ln c}{q_{0}}$

The second\-place point $(11^{2},\ 3^{2}5^{6}7^{3},\ 2^{21}\cdot23)$ can afford six prime factors because its $c$ already reaches $4.82\times10^{7}$, feeding $\mathrm{rad}$ to 53130; one more prime would need 510510, which does not fit\. Capacity concerns the ceiling of the denominator, admission concerns whether the numerator can repay — two independent matters\.

# 3\-adic Precision: Why 23 Is That Point

## 23 is the fifth root of 2

The previous section showed that 23 passes admission, but that is only a necessary condition\. What actually pushes it to the vertex is a second identity\.

If $q\nmid k$, then $x\mapsto x^{k}$ is invertible on $\mathbb{Z}_{q}^{\times}$, and once 2 is a $k$\-th power residue, the solution modulo $q^{m}$ is a specific integer in $[0,q^{m})$, generally of the same size as $q^{m}$ — a full\-length number, not a small block of digits\. For $p$ to be both that solution and a usable base, its high digits must all vanish\. At $q=3$ this happens: the solution is 23, and $23\lt27$ makes its top seven digits modulo $3^{10}$ vanish automatically\.

|Precision level $d$|$u\bmod 3^{d}$|$v_{3}(u^{5}-2)$|
|---|---|---|
|1|2|1|
|2|5|2|
|3|23|10|
|10|23|10|
|11|59072|11|

From level 3 to level 10 the truncation remains 23, which means

$u\equiv 23 \pmod{3^{10}},\qquad u\not\equiv 23 \pmod{3^{11}}$

so $v_{3}(23-u)=10$; since $23^{5}-u^{5}=(23-u)(23^{4}+23^{3}u+\cdots)$ and the second factor is nonzero modulo 3, one gets $v_{3}(23^{5}-2)=10$\.

In one sentence: 23 is the ten\-digit truncation of $\sqrt[5]{2}$ in the 3\-adics, and it is an integral truncation — because $23\lt 27=3^{3}$, no imaginary digits are needed and the top seven digits of the expansion are all zero\. The quality of the vertex $23^{5}$ is, in essence, the fifth root of 2 approximated by 23 to ten layers\.

## Precision\-power efficiency

Define the depth efficiency

$\eta(p,k)=\frac{v_{3}(p^{k}-2)}{k}$

It measures how many layers of odd\-domain precision one layer of power buys\. Measured under $k\ge 2$, $p\le 60$, $k\le 300$:

|Base $p$|Best $(v_{3},k)$|$\eta$|Ratio to 23|
|---|---|---|---|
|23|\(10,5\)|2\.000|1|
|11|\(3,7\)|0\.429|1/4\.7|
|5|\(2,5\)|0\.400|1/5|
|41|\(2,5\)|0\.400|1/5|
|7, 13, 19, 31|—|0|—|

23 is the only base reaching $\eta=2$ for $k\ge 2$, and the runner\-up is nearly five times behind\. This ranking is not obtained by enumeration; it is uniquely determined by the 3\-adic position of $\sqrt[5]{2}$: to have $\eta=2$, five layers of power must buy ten layers of precision, and ten layers of precision means 23 must lie in the $3^{-10}$ neighbourhood of the root\.

## Depth locking

The other face of Hensel lifting is the order\. Direct computation gives

$\mathrm{ord}_{3^{m}}(23)=2\cdot3^{m-1}$

with $m=1,2,3,\ldots,10$ corresponding to $2,6,18,\ldots,39366$\. Hence

$v_{3}(23^{k}-2)\ge 10\ \Longleftrightarrow\ 23^{k}\equiv 2 \pmod{3^{10}}\ \Longleftrightarrow\ k\equiv 5 \pmod{39366}$

Within $k\le 30$ the condition $v_{3}\ge 5$ has the single solution $k=5$; the next is $167$ \(the $v_{3}\ge 10$ grade is where $39371$ comes in; the two periods are $2\cdot3^{4}$ and $2\cdot3^{9}$\)\. The uniqueness here is not probabilistic but the order of a group: each further layer of precision multiplies the admissible exponents by another 3, thinning the solution set exponentially\.

Note the shape of this order: $2\cdot3^{m-1}$ — the even\-domain core 2 times a power of the odd\-domain core\. The two\-domain core is no metaphor: it is written exactly like this into the order of the 3\-adic unit group\.

# Dynamics along the Chain

## The baseline slope

Fix $c=p^{k}$ and $a=2$\. When $p^{k}-2$ is prime, $\mathrm{rad}$ is maximal, and then

$\Theta(k)=k\ln p-q_{0}\big(\ln 2p+\ln(p^{k}-2)\big)\approx-(q_{0}-1)k\ln p-q_{0}\ln 2p$

The baseline slope is $-(q_{0}-1)\ln p=-0.63\ln p$\. This is not a fitted parameter but an algebraic result: as long as the skeleton does not collapse, the phase drops by exactly this much per added layer\. Cores and operators are indistinguishable in this formula; the difference appears only at collapse — only a core can be collapsed into a recovery of order of magnitude\.

## Four chains measured

|Chain|Theoretical slope $-0.63\ln p$|Measured slope|
|---|---|---|
|$p=13$|\-1\.6159|\-1\.6159|
|$p=31$|\-2\.1634|\-2\.1634|
|$p=7$|\-1\.2259|\-1\.2259|
|$p=23$ \($k\ge 6$\)|\-1\.9754|\-1\.9754|

All four chains match to four decimal places\. This shows that the drift of the probe is analytic: it is a structural quantity, not a numerical coincidence\.

# The Crossing Condition: A Race of Collapse Rates

## The window inequality

Since the slope is fixed downward, the only thing that can raise the phase is skeleton collapse\. Define the collapse rate

$\rho(k)=\frac{p^{k}-2}{\mathrm{rad}(p^{k}-2)}$

Solving $\Theta(k)\gt 0$ gives

$\rho(k)\gt 2p\,p^{(1-1/q_{0})k}=2p\,p^{0.3865k}$

The required collapse rate grows exponentially as $p^{0.3865k}$, while the $\rho$ actually available is governed by $v_{3}$ and is at most of order $3^{v_{3}}$\. This is the abc\-side counterpart of the precision wall: one side narrows exponentially, the other cannot keep up\.

For $p=23$, each added layer multiplies the requirement by $e^{0.3865\ln 23}=3.36$\.

|$k$|1|2|3|4|5|6|
|---|---|---|---|---|---|---|
|Required $\rho$|155|520|1744|5860|$1.966\times10^{4}$|$6.62\times10^{4}$|
|Actual $\rho$|1|1|1|1|19683|1|
|$\Theta(k)$|\-8\.07|\-10\.19|\-12\.17|\-10\.97|\-0\.00085|\-18\.09|

## Why k = 5 sits exactly on the line

At $k=5$, $p^{k}-2=3^{10}\cdot109$ and $\mathrm{rad}=327=3\cdot109$, so

$\rho(5)=\frac{3^{10}\cdot109}{3\cdot109}=3^{9}=19683$

The requirement is about $1.966\times10^{4}$ and the actual value 19683 passes with a margin of one part in a thousand\. That margin is not an estimation error: $\rho$ equals exactly $3^{v_{3}-1}$ — the odd\-domain core converts ten layers of precision into nine 3s, and the one remaining layer is carried off by 109\.

At $k=6$, $v_{3}=0$ and $\rho=1$, against a requirement of $6.62\times10^{4}$ — a factor of sixty thousand short, and the phase drops straight to \-18\.09\. There is no recovery afterwards: $k=7,8,9$ give \-20\.07, \-22\.04, \-24\.02, descending strictly at \-1\.9754\. And by depth locking the next $v_{3}\ge 10$ waits until $k=39371$, where the requirement is $23^{0.3865\times39371}$, of order $10^{20721}$\.

So $k=5$ is the only window open on this chain, and it opens once\. This is not found by enumeration: between the 3\-adic order curve and the exponential threshold there is exactly one intersection\.

# Criteria for Higher\-Order Pseudo\-solutions

## The criterion for k ≥ 6

The triples with $k\ge 6$ are formally legitimate: $c=p^{k}$ is true, $a+b=c$ is true, coprimality is true\. Yet they are pseudo\-solutions, and the criterion takes one line:

$\rho(k)\lt 2p\,p^{0.3865k}$

This has the same shape as the pseudo\-solution mechanism of the open paper\. That paper has two kinds of pseudo\-solution: for \(13051, 10876\) the residual is negative and the negative branch never crosses zero, so closure is out of the question; for \(26108, 21757\) the residual is positive, but the flip layer $m_{0}\approx 12$ is far below the algebraic coefficient $x=26108$, a spurious flip caused by level mismatch\. The abc\-side verdict is blunter: the failure is not a wrong sign at the right level but a phase that cannot get there at all — the skeleton never collapses\. Formal legitimacy is not level closure, and both sides agree on that\.

## 39371: repeated depth, not deeper depth

The second solution of the locking congruence $k\equiv 5 \pmod{39366}$ is 39371\. Exact computation gives $v_{3}(23^{39371}-2)=10$, exactly the same depth as $k=5$\. This must be seen first: depth locking does not yield deeper precision but a sparse repetition of the same depth\. The order $2\cdot3^{m-1}$ guarantees that solutions exist, not that they are deeper\.

So it lands in an extremely lopsided position\. Take $q_{0}=1.63$:

|Quantity|Value|
|---|---|
|$\ln c=k\ln 23$|123447\.5|
|Threshold $\rho\ge 2p\,p^{0.3865k}$|$10^{20723}$|
|Factor from the 3\-core, $3^{v_{3}-1}$|$3^{9}=19683=10^{4.29}$|
|Shortfall|$10^{20719}$|
|$\Theta$ \(lower bound, cofactor squarefree\)|\-77751|

To close that gap, the cofactor $m=(23^{39371}-2)/3^{10}$ would itself have to collapse by $10^{20719}$, which is to say it must contain a prime factor of about the thirty\-thousandth power: for $q=5$ this needs $v_{5}\ge 29653$\. The probability of such an accident is of order $10^{-20700}$\.

So the pseudo\-solution character of 39371 is of a different level from that of $k=6$\. For $k=6$ the factorization is available \($191\cdot775057$, squarefree, $\rho=1$\) and the pseudo\-solution is exact; for 39371 the factorization cannot be written out, and only a magnitude argument can be given — between the threshold $10^{20723}$ and the available $10^{4.29}$ there are more than twenty thousand orders of magnitude\. It does not fail by computation; it is structurally out of reach\.

This is the same type as \(26108, 21757\) in the open paper: the resonance condition holds \(there the residual is positive, here the 3\-adic depth is met\), but the scale of the flip layer is nowhere near sufficient \(there $m_{0}\approx 12\ll x=26108$, here $3^{9}$ against $10^{20723}$\)\. A condition that holds while the scale mismatches is precisely the standard shape of a pseudo\-solution\.

## The tax\-ledger criterion

Rewrite the phase as a ledger\. Define the net tax

$T(a,b,c)=\ln\mathrm{rad}(abc)-\frac{\ln c}{q_{0}}$

Then $\Theta=-q_{0}T$, and $\Theta\lt 0\iff T\gt 0$\. A pseudo\-solution is a point with a positive tax bill\.

$T$ can be itemized: the expenditure is the primes not in $c$, each contributing $\ln p$; the income is the part of the exponents in $c$ exceeding $q_{0}$, each contributing $(v_{p}/q_{0}-1)\ln p$\. Higher\-order pseudo\-solutions thus acquire a bookkeeping definition: going from $(p,k)$ to $(p,k')$, if

$\Delta T=\Delta\ln\mathrm{rad}-\frac{\Delta\ln c}{q_{0}}\gt 0$

then that point is necessarily a pseudo\-solution, without computing $\rho$\. The use of this criterion is that it replaces computing a collapse rate by counting a tax bill: $\rho$ needs the complete factorization of $b$, while $T$ needs only the support set and the exponents\.

The tax bills of the record points are as follows \($q_{0}=1.63$\):

|Point|$c$|$\mathrm{rad}$|$T$|
|---|---|---|---|
|$(2,\ 3^{10}\cdot109,\ 23^{5})$|6436343|15042|\+0\.00052|
|$(11^{2},\ 3^{2}5^{6}7^{3},\ 2^{21}\cdot23)$|$4.82\times10^{7}$|53130|\+0\.027|
|\(1, 4374, 4375\)|4375|210|\+0\.204|
|\(1, 2400, 2401\)|2401|210|\+0\.572|
|$k=6$|$23^{6}$|$2\cdot23\cdot191\cdot775057$|\+11\.10|
|$k=39371$|$23^{39371}$|$\approx b$|$+4.77\times10^{4}$|

The $T=+0.00052$ of $k=5$ is the only point that balances the books; the runner\-up is \+0\.027, the classical group \+0\.204, $k=6$ already \+11\.1, and 39371 is $+4.77\times10^{4}$\. The order of the tax bills coincides exactly with the order of quality, though the reading differs: the higher the quality, the less the tax owed\.

The bill for 39371 can be written out directly: income $\ln c/q_{0}=75735$, expenditure $\ln\mathrm{rad}\approx\ln b=123447$ \($b$ has about $\ln\ln b\approx 12$ prime factors and is nearly squarefree\), net tax \+47713 \(including the arena constant $\ln 46$, computed at $\rho=1$\), an overspend by a factor of $10^{20721}$\. It is not slightly short; on the books it can no longer balance\.

This criterion does not need complete factorization\. Substituting $\mathrm{rad}(b)=b/\rho(b)$ into $T$ gives the identity

$T=\ln 46+\left(1-\frac{1}{q_{0}}\right)\ln c-\ln\rho(b)=3.83+0.3865\ln c-\ln\rho(b)$

so the pseudo\-solution criterion contracts to a single magnitude comparison:

$T\gt 0\iff\rho(b)\lt 46\,c^{0.3865}$

There is no "factorization" term in this expression\. All it asks is which is larger, $\rho$ — the power abundance of $b$ — or $c^{0.3865}$\. And $\rho$ can only be supplied by piled\-up powers, which must be arithmetically authorized \(the 3\-adic depth kind\), and the authorization itself is sparse\. So deciding whether a higher\-order point is a pseudo\-solution does not come down to "what it factors into" but to "whether it carries a power pile\-up of order $10^{20721}$"\.

This settles the point: factorization is not the premise of the criterion but the instrument for extracting numbers\. Even without factorization the criterion still gives the direction — because $c^{0.3865}$ grows exponentially in $c$, while the typical value of $\rho$ is only of constant order\. A higher\-order point is not pseudo by computation; a genuine solution would have to pay powers of order $10^{20721}$, and such authorizations are not plentiful\.

The one hard constraint left in place is that the upper bound for $\rho$ cannot be asserted for free: if $b$ really contained a prime factor to the thirty\-thousandth power, $\rho$ would go up\. The structural part of the criterion holds completely, leaving one concrete exclusion, and that exclusion is two faces of the same statement as abc\.

## Can core uniqueness exclude a large prime factor

There is a natural line of exclusion: if $b$ contained a prime factor to the thirty\-thousandth power, that prime would become a third core, and the two\-domain core is unique, so this is impossible\. The direction is right, but it cannot be used this way, because it misreads uniqueness of cores as uniqueness of energy supply\.

Measured depths at $k=39371$:

|$q$|$v_{q}(23^{39371}-2)$|Contribution $q^{v-1}$|Cost|
|---|---|---|---|
|3|10|$1.97\times10^{4}$|bought already at $k=5$|
|5|3|25|needs the whole run to $k=39371$|
|7, 11, 13, …, 113|0|1|no hit|

The prime 5 hits three layers at $k=39371$\. This directly shows that "no other prime can supply energy" is false — every prime has its own $q$\-adic territory; $v_{q}(p^{k}-2)\ge m$ only requires $p^{k}\equiv 2 \pmod{q^{m}}$, irrespective of the status of 2 and 3\.

What two\-domain core uniqueness really controls is efficiency, not permission\. The depth efficiency of the 3\-core is $\eta=2$ \(five layers of power for ten layers of precision\); that of 5 is $3/39371\approx 7.6\times10^{-5}$, two and a half orders of magnitude worse\. The cores are the two cheap high\-depth primes, not the only two able to work\.

Put in terms of price it is clear: to close $10^{20721}$ at $k=39371$, some $q$ must satisfy

$q^{v-1}\ge 10^{20721},\qquad q^{v}\mid b,\qquad q\le b^{1/2}=10^{26806}$

Taking $v=2$, the demand window is $q\in[10^{20721},\,10^{26806}]$, which is nonempty\. In other words, the door to a single huge hit is not closed by uniqueness — it is merely expensive\.

So the road this exclusion can take is an efficiency bound, not uniqueness: what must be proved is "for every $q$, $q^{v_{q}-1}\lt 10^{20721}$"\. And that is equivalent to setting an upper bound on $q$, which falls back to factorization\. Uniqueness explains why the vertex is at 23; it does not explain why the tail is clean\.

There is one more boundary that is easy to slide past: $5=2+3$ is a generation relation, not a supply relation\. That 5 appears to three layers in $23^{39371}-2$ rests on $23^{39371}\equiv 2 \pmod{125}$, a 5\-adic fact independent of $5=2+3$\. More to the point, Frobenius guarantees that every $n\ge 2$ can be written as $2a+3b$; if "generated by 2 and 3" were grounds for denying supply power, no prime would have it, not even 3 itself, which is the degenerate solution $3=3$\. Generation and supply must be booked separately: the former says where the numbers come from, the latter where the powers pile up\.

Hence the bill of 5 is "it loses on its own", not "it is forbidden to enter": three layers buy 25, which is nothing against $10^{20721}$, two and a half orders of magnitude below the core — no separate exclusion needed\. What remains to be excluded is only the single huge hit by a large $q$, and that has nothing to do with generation relations\. This is the final form of the section's conclusion — small primes are eliminated by the bill, large primes only by a bound\.

## Phase inheritance: a theorem within the family

So far points have been computed\. This section computes a family\. 3\-adic locking gives an orbit

$k_{j}=5+j\cdot 39366,\qquad j=0,1,2,\ldots$

Every point on the orbit has exactly the same 3\-part depth: $v_{3}(23^{k_{j}}-2)=10$ for all $j$\. This is the strict content of phase inheritance — the 3\-side is paid once and never again, and never grows\. What is inherited is depth, not capacity\.

The phase difference between consecutive points is then an identity:

$\Theta(k_{j})=\Theta(k_{0})-j(q_{0}-1)\cdot39366\cdot\ln 23+q_{0}\big[\ln\rho(b(k_{j}))-\ln\rho(b(k_{0}))\big]$

The first term is the fixed period tax:

$(q_{0}-1)\cdot39366\cdot\ln 23=0.6299117\times123431.87=77751.17$

Each step of one period costs exactly 77751 of phase\. Only the collapse term can pay it back\. Since $\ln\rho(b)=\sum_{q\mid b}(v_{q}-1)\ln q$, its structural expectation is a convergent sum:

$\mathbb{E}\big[\ln\rho\big]=\sum_{q}\frac{\ln q}{q(q-1)}=0.7554,\qquad \mathbb{E}[\rho]=2.13$

The sum converges, so it is independent of the size of $b$: for a number of size $10^{53612}$ the typical collapse is still only 2\.13\. To offset one period of tax requires

$\Delta\ln\rho=\frac{77751.17}{1.6299117}=47702.69$

which is 63157 times the structural expectation 0\.755\.

This gives the within\-family theorem: genuine solutions cannot form a family\. Each step along the orbit demands a collapse exceeding its structural expectation by $6.3\times10^{4}$, while the expectation of $\ln\rho$ does not grow with size — the tax is linear, the collapse is of constant order, and the gap opens linearly in $j$\. For the $j$\-th point to hold one needs

$\ln\rho(b(k_{j}))\ge 9.887+47703j$

Putting $23^{5}$ back explains its position: it is the starting point of the orbit and naturally pays no period tax\. The vertex is the vertex not because it is exceptionally large somewhere, but because it is the only position that need not be compared with a second point\.

39371 is $j=1$\. Its books read: 47703 needed, 3 gives 0 \(inherited, neither added nor lost\), 5 gives $\ln 25=3.22$, the rest at expectation 0\.755 — after which about 47699 is still missing\.

The boundary must still be stated: this is an expectation argument, not an upper\-bound argument\. It proves that the stable mechanism produces no higher\-order genuine solution; it does not prove that any single point must be pseudo — a single point may still be an accident\. But it changes the question from "does this point work" to "does this family work", and the latter has a structural answer\.

## Dimension reduction: only the starting points need searching

Phase inheritance has a second consequence, more substantial than the pseudo\-solution criterion — dimension reduction\.

Each 3\-adic orbit yields only one candidate, its starting point:

$k_{0}(p)=\min\{k\ge1:\ v_{3}(p^{k}-2)\ge2\}$

The other points on the orbit, $k=k_{0}+j\cdot\mathrm{ord}$, pay $j$ period taxes for each step forward, while the collapse expectation does not grow with $j$; hence one orbit yields one candidate — the position where it attains its own maximal depth, written $k^{*}(p)$\. Therefore

$\sup_{(p,k)}q(p,k)=\sup_{p}q\big(p,k^{*}(p)\big)$

The two\-dimensional search reduces to one dimension\. This is what phase inheritance really buys: not a harder computation at some point, but the removal of one whole dimension from the set to be searched\.

But the orbit entrance is not the peak, and $\eta$ is not quality\. The entrance for 11 is at $k=1$, since $11-2=9=3^{2}$, giving $\eta=2$ level with 23, yet its $q$ is only 0\.572 — $c$ is too small, and the three shares 2, 3, 11 in $\mathrm{rad}$ already crush it\. Same efficiency, threefold difference in peak height\. Ranking the readings of each base at its deepest point \($k\le300$, $p\le60$\):

|Base $p$|Deepest $(v_{3},k)$|$\mathrm{rad}(b)$|$\rho(b)$|$q$|
|---|---|---|---|---|
|23|\(10,5\)|327|19683|1\.629912|
|11|\(3,7\)|2165241|9|0\.949442|
|5|\(2,5\)|1041|3|0\.869917|
|41|\(2,5\)|38618733|3|0\.848779|
|59|\(2,5\)|238308099|3|0\.847377|

What really determines peak height is the collapse rate, that is, the multiple of $\rho(b)$ relative to $p$\. From $\mathrm{rad}(abc)=2p\,\mathrm{rad}(b)$ and $\mathrm{rad}(b)=b/\rho(b)$ one gets

$q=\frac{k\ln p}{(k+1)\ln p+\ln2-\ln\rho(b)}$

The term $(k+1)\ln p+\ln2$ in the denominator is fixed cost — $a=2$ supplies 2, $c=p^{k}$ supplies $p$, one share each from the two cores, and neither can be waived\. The only term that can raise $q$ is $\ln\rho(b)$, and it must approach the fixed cost to have any effect\.

Lining up the five chains shows the peak shape\. Fixed cost is paid by all; what remains after payment is $\ln\rho(b)$: 23 hands in 19683, 11 only 9, and 5, 41, 59 only 3\. Under one cost standard the differences are 2187\-fold and 6561\-fold, and the ordering of $q$ is decided entirely by this column\.

And $\rho(b)=19683=3^{9}$ has a more direct reading: $23^{5}-2=3^{10}\times109$\. Ten powers of the core absorb the whole remainder, and 109 is the only residue left\. This is not contrived; restore each number to its core expression:

$\big[2^{2}(2+3)+3\big]^{2+3}=3^{2(2+3)}\big[2^{2}(2+3)^{2}+3^{2}\big]+2$

The base is $23=2^{2}(2+3)+3$, the exponent $5=2+3$, the core power $3^{10}=3^{2(2+3)}$, and the remainder $109=2^{2}(2+3)^{2}+3^{2}$\. The whole expression uses only 2 and 3; there is no third letter\.

The exponent layer\. That $x\mapsto x^{k}$ is invertible on $\mathbb{Z}_{3}^{\times}$ is the premise allowing the root to be lifted indefinitely\. Since $\mathbb{Z}_{3}^{\times}\cong\{\pm1\}\times(1+3\mathbb{Z}_{3})$, the first factor is a 2\-group so $k$ must be odd; the second is isomorphic to $(\mathbb{Z}_{3},+)$, and multiplication by $k$ is an automorphism exactly when $3\nmid k$\. Combined, the admissible exponents are those odd with $3\nmid k$: 1, 5, 7, 11, … — 2, 4, 8 fail on evenness, 3, 9 fail on 3, 6 fails both\. $k=1$ is the trivial root \(the root is 2 itself, degenerating to $p=2$\), so the first admissible value with $k\ge2$ is 5\. And $5=2+3$ uses only two core terms, $7=2+2+3$ needs three, $11=2+3+3+3$ needs four\. Counting cost in core terms, 5 is the cheapest admissible exponent — admissible not by accident\.

The depth layer\. In $23^{5}-2=3^{10}\times109$ the exponent of 3 is 10, and $10=2(2+3)=2k$\. Hence $\eta=v_{3}/k=2$ — $\eta$ equals the even core itself; not numerically 2, but structurally 2\. The depth is exactly "even core times exponent", a consequence of the identity, independent of any scan\.

The container layer\. $\mathrm{rad}(b)$ must contain at least one share of the core 3\. If that were the only term, $b$ would be a pure power of 3, i\.e\. $23^{5}-2=3^{m}$; but $23^{5}-2=3^{10}\cdot109$ with $109\ne1$, so a pure power fails and at least two terms is a hard lower bound\. 23 attains exactly two: $\mathrm{rad}(b)=3\times109=327$, with no third prime sharing the load\. The residue $109\equiv1\pmod 3$ caps the lifting at ten layers, and also caps any further narrowing\.

Each of the three layers has a lower bound: the exponent takes the cheapest admissible value in core terms, the depth reaches one multiple of the even core, the container reaches two terms\. All three are pressed to their minimum, and the intersection is a single point, namely $23^{5}$\. The highest peak is therefore neither "deepest" \(39371 is equally deep\) nor "leftmost" \(11 at $k=1$ is further left\) nor luck — it is determined by three lower bounds attaining equality together\.

The only thing left to scan is whether a second set attains equality simultaneously\. Within $k\le300$, $p\le60$ there is none: $k=7$ for 11 is admissible, but the depth reaches only 3, giving a four\-term container $3^{3}\times13\times59\times941$ and $q$ falls below 1\. Admissible is not equality; equality requires depth and container to be pressed down together\.

Peak height is total collapse divided by container width\. To go higher one needs $p^{k}-2=3^{m}\cdot r$ with $r$ prime and $m$ as large as possible — a system of equations whose solutions are filtered by the three lower bounds above, not found by trial\. Within $k\le300$, $p\le60$ the only case with $m\ge5$ is 23\.

This incidentally explains why the original compression chain cannot move $q$\. The fourfold compression chain optimizes the writing of $c$ — $5=2+3$, $10=2\cdot5$, $109=10^{2}+3^{2}$ — but it cannot move $\mathrm{rad}$, because $\mathrm{rad}$ recognizes only the support set and the support set recognizes only the container\. The compression chain spells out $c$; $q$ reads only $\mathrm{rad}$, and $\mathrm{rad}$ reads only container width\.

And container width is not a matter of choice: once $p^{k}-2$ is fixed, $\mathrm{rad}$ is fixed\. $23^{5}$ stands at the highest peak because the equality $23^{5}-2=3^{10}\times109$ holds — ten powers of the core plus one prime swallow 6436341 entirely, with not a single surplus prime\. The peak position is not found; it is pinned simultaneously by three lower bounds\.

## The transition tax: only one transition along the T\-chain

23 arises from a core transition\. Writing it as the operator $T(n)=2^{2}n+3$ \(that is $4n+3$, with $n$ holding the core\), one has $T(2+3)=23$\. If a second transition were allowed, the books would change at once\.

First route: iterate directly, and primality is lost first\.

$5\ \xrightarrow{T}\ 23\ \xrightarrow{T}\ 95=5\times19\ \xrightarrow{T}\ 383\ \xrightarrow{T}\ 1535=5\times307\ \xrightarrow{T}\ 6143$

The second transition $T^{2}(5)=95$ is already composite — the core has not even been asked to compute quality, and primality has been surrendered\. $95=5\times19$, and 5 is precisely the core sum of the previous layer, so an account already settled is spread back once more\.

Second route: avoid composites by switching to the $+3$ type\. Take $a=2$, $c=2^{\alpha}(2+3)^{\beta}+3$, and keep the points still prime:

|Second\-order point|Primality|Support set|$q$|
|---|---|---|---|
|$103=2^{2}(2+3)^{2}+3$|prime|$\{2,101,103\}$|0\.4661|
|383|prime|$\{2,3,127,383\}$|0\.4727|
|$503=2^{2}(2+3)^{3}+3$|prime|$\{2,3,167,503\}$|0\.4738|
|6143|prime|$\{2,3,23,89,6143\}$|0\.4809|

Four points with $q\in[0.466,0.481]$, none reaching 0\.5, whereas the single transition $23^{5}$ gives 1\.6299\. This is not the failure of one point but the waterline of the whole second\-order branch\.

Third route: take 23 as a summand and force the primality of 223\. This route runs straight into the objection noted earlier\. Both ways of stacking lead to 223:

|Triple|Factorization|$\mathrm{rad}$|Book $q$|
|---|---|---|---|
|\(20, 203, 223\)|$20=2^{2}\cdot5$, $203=7\cdot29$|452690|0\.4152|
|\(200, 23, 223\)|$200=2^{3}\cdot5^{2}$|51290|0\.4986|

Both $20+203=223$ and $200+23=223$ hold\. The first drags in two new primes 7 and 29, raising $\mathrm{rad}$ to 452690 and dropping $q$ to 0\.4152 — below the $+3$ type\. The second uses 2 three times and 5 twice; core reuse should economize on $\mathrm{rad}$, and it does take the highest value of the second\-order branch, 0\.4986 — but no further\.

Fourth route: reuse cores until coprimality fails\. If both $a$ and $b$ are pressed into piles of powers of 2, one hits the coprimality wall:

$(20,\ 200,\ 220):\quad \mathrm{rad}=110,\quad q=\frac{\ln220}{\ln110}=1.1475$

A book value of 1\.1475 looks as if it were about to catch the single transition — but $\gcd(20,200)=20$, so this is no abc triple at all\. Reducing by 20:

$(1,\ 10,\ 11):\quad \mathrm{rad}=110,\quad q=\frac{\ln11}{\ln110}=0.5101$

The false account is exposed at the moment of reduction: 1\.1475 was fiction, the true value is 0\.5101\. Non\-coprimality is not a permitted laxity but a double booking of the same tax — reduction takes back the duplicate\.

Collecting the four routes, the tax surface is clear:

|Level|Best case|$q$|
|---|---|---|
|Single transition|$(2,\ 3^{10}\cdot109,\ 23^{5})$|1\.6299|
|Second order, $+3$ type|$c=6143$|0\.4809|
|Second order, summand type|$200+23=223$|0\.4986|
|Second order, non\-coprime after reduction|\(1, 10, 11\)|0\.5101|

The ceiling of the four second\-order routes is 0\.5101\. From 1\.6299 down to 0\.5101 is a fall of 1\.1198, or 68\.7%\. And the gain of the one transition can be computed: relative to the best second\-order point, $23^{5}$ raises $q$ by 1\.12 — this is the exact meaning of "only one transition is available": the first transition cashes the core's account in one go, and a second transition cannot cash a second share, only discount the one already cashed\.

Structurally, the ceiling of $q$ is decided by the ratio of the fixed cost $(k+1)\ln p+\ln2$ to $\ln\rho(b)$\. One transition can press a whole block of $\rho$ onto the core 3 \($3^{9}$\), because the exponent 5 is coprime to 3 and the root can be lifted indefinitely\. At a second transition the new layer must either multiply the exponent again or place the core again, and $\rho$ has room for one block only — either it is occupied by 3 \(so there is no share for a second block\) or it yields to a new prime \(so it is diluted\)\. Neither works, which pins the ceiling at 0\.51\.

This also explains why the direction 203 should never have been taken: $203=7\times29$ already brings two new primes into the support set, so even if $q$ could be squeezed out, the container would already be too wide to compare with 327\.

## The cost of propping up: the same thing as strong even partitions

The question "what can prop things up" has already been answered once on the strong even partition side\. Bringing over the three conclusions of that paper and comparing them shows they are two sides of what this section says\.

First, the mother core intervenes exactly once\. The additive\-multiplicative template $1\cdot2x+1\cdot3y$ has exactly one empty slot at 6: with $y=1$ the remainder 3 is not even, with $y=2$ the $2x$ term is eliminated, and the template has no solution\. Of the three arrival paths, multiplicative closure $2\cdot3=6$ goes through the multiplicative side and does not call the mother core, sub\-band coupling $3+3=6$ goes through harmonics and does not call it either, and only the additive side $5+1=6$ requires the mother core to appear\. And this is the only explicit intervention of the mother core in the whole generation chain — after that patch the template suffices by itself, everything $\ge7$ is representable, and the mother core never appears again\.

Second, phases being aligned is not the same as being aligned\. The condition on the sieve side is a congruence condition; the joint phase is guaranteed by the Chinese remainder theorem to leave an unexcavated residue class, but the period $P$ is of order $e^{\sqrt{m}}$ while the value range is only $m/2$: the phase supplies a surviving point but is not responsible for which turn of the wheel it falls on\. That paper puts it bluntly: the phases are aligned, the turn count is not managed\. Strong even partitions do not rely on the joint phase for support but use the $\Phi$ chain to pull the turn count into one composable constraint, reducing level by level back to the empty product 1\.

Third, local constraints cannot delete down to zero\. With $S$ finite, each $q$ deletes one residue class, and the survival density $\prod_{q\in S}(1-1/q)$ is strictly positive for every finite $S$: the modulus can delete a proportion but never produce the empty set\. To delete everything, $S$ must grow without bound with $m$\.

Mapping the three onto the abc side, the correspondence is exact:

|Strong even partitions \(V3, rev 58\)|abc side|
|---|---|
|the unique empty slot of the template lies at 6|the boundary of core expressions: no deeper point is expressible after 23|
|the mother core intervenes once, $5+1=6$|one transition $T(2+3)=23$|
|after the patch it suffices, $\ge7$ no longer calls the mother core|after $23^{5}$ every second\-order point has $q\le0.51$ and drops out automatically|
|phases aligned, turn count not managed|3\-adic depth \(phase\) aligned, but nobody pays the tax on $k$ \(turn count\)|
|the $\Phi$ chain pulls the turn count into one constraint and reduces level by level|$\Theta$ folds the turn count into the period tax $(q_{0}-1)\,\mathrm{ord}\cdot\ln p$|
|local constraints cannot delete to zero, $S$ must be unbounded|small primes eliminated by the bill, large primes only by a bound|

The fourth row is the real gain of this round\. The "period tax" computed above is precisely the turn\-count side: $v_{3}=10$ means the phase is already aligned, while each further $\mathrm{ord}$ in $k$ adds one turn, and that turn costs 77751\. The phase side is done, the turn\-count side is paid by the period tax — not two patches but two ends of one chain, handled the same way as in the strong even partition paper\.

Only the core props things up, and only once\. \(The phrase "only once" has been withdrawn in the counterexample section: $v_{3}(2^{2\cdot3^{m-1}}-1)=m$ is unbounded, so the 3\-depth has no ceiling\. The correct form is "the cost of propping up", see the subsection "Depth is not the main variable"\.\)

If $q\nmid k$, then $x\mapsto x^{k}$ is invertible on $\mathbb{Z}_{q}^{\times}$, and once 2 is a $k$\-th power residue the solution modulo $q^{m}$ is a specific integer in $[0,q^{m})$, generally of the same size as $q^{m}$ — a full\-length number, not a small block of digits\. For $p$ to be both that solution and small enough to serve as a base, its high digits must vanish\. At $q=3$ this is so: the solution is 23, and $23\lt27$ makes its top seven digits modulo $3^{10}$ vanish automatically\.

If $q\mid k$, that prime can obtain depth only from the nature of $k$ itself; but $k=5$ is prime and $5\nmid3$, so no divisor of $k$ can substitute for 3\.

Combining the two: the depth a non\-core prime can obtain on $p^{k}-2$ has unconditional expectation $\mathbb{E}[v_{q}]=\frac{1}{q-1}$; even after entering \(that is, $q\mid b$\), the extra depth $v_{q}-1$ has expectation only $\frac{1}{q-1}$, which for 109 is 1/108\. A first power is a pure dilution term in $\mathrm{rad}$, contributing $q^{0}=1$ to $\rho$ — propping up nothing\. So "nothing outside the core can prop things up" says precisely: a non\-core prime may enter the support set and may contribute $v=1$, but it adds nothing to $\rho$ and only raises $\mathrm{rad}$\.

Tax is the death sentence, and the criterion can be stated in one sentence:

$q\lt1\iff \mathrm{rad}(abc)\gt c$

If the total bill of the support set exceeds $c$ itself, there is no account to compute\. The ceiling 0\.5101 of all four second\-order routes lies below 1; they do not even qualify to compete, and their quality need not be discussed\. This is a stronger verdict than "pseudo\-solution": a pseudo\-solution is an account that has been computed and does not balance, whereas $q\lt1$ means the account cannot be made to exist at all\.

## The general criterion: an account with three legs

Every criterion so far carries a point constant $q_{0}$ and thus presupposes knowledge of $23^{5}$\. This section removes it\. With $q=\ln c/\ln\mathrm{rad}$, peeling $c$ out of $\mathrm{rad}$ gives an identity:

$q-1=\frac{\ln M}{\ln\mathrm{rad}(abc)},\qquad M=\frac{\rho(a)\,\rho(b)\,\rho(c)}{ab}$

where $\rho(n)=n/\mathrm{rad}(n)$ is multiplicative on coprime arguments\. There is no point constant in this expression; it holds for every coprime triple and is an identity, not an estimate\. Since $M=abc/\mathrm{rad}(abc)/ab=c/\mathrm{rad}(abc)$, it degenerates to $M=c/\mathrm{rad}$ — the degeneration is trivial, and what has value is the factorization: it splits $M$ into three legs\.

What each leg is, is immediate:

|Leg|Source|How it grows|
|---|---|---|
|$\rho(c)$|the powers of $c$ itself|when $c$ is a pure power $p^{k}$ it gives $p^{k-1}$|
|$\rho(b)$|core depth|when $v_{3}(b)=10$ it gives $3^{9}$|
|$1/(ab)$|arm\-length cost|the smaller $a$ and $b$ the better|

Measuring four points makes the contributions of the three legs plain:

|Triple|$\rho(a)$|$\rho(b)$|$\rho(c)$|$ab$|$M$|$q$|
|---|---|---|---|---|---|---|
|$(2,\ 3^{10}\cdot109,\ 23^{5})$|1|19683|279841|$1.29\times10^{7}$|427\.89|1\.629912|
|$(1,\ 2\cdot3^{7},\ 5^{4}\cdot7)$|1|729|125|4374|20\.83|1\.567887|
|$(1,\ 2^{5}\cdot3\cdot5^{2},\ 7^{4})$|1|80|343|2400|11\.43|1\.455673|
|\(1, 8, 9\)|1|4|3|8|1\.50|1\.226294|

The criterion needs only two rules: $M\gt 1$ is required for $q\gt 1$, hence for eligibility to enter; once entered, the largest $M$ wins\. This is an equivalence, not an approximation\.

Seen on the three legs, the fact that $23^{5}$ attains three lower bounds at once takes ledger form: $\rho(c)=23^{4}$, since $c$ is a pure fifth power and all powers stay; $\rho(b)=3^{9}$, ten layers of core depth, one paid and nine remaining; $a=2$, leaving arm\-length cost $2b$ only\. Taking $a=1$ would give $c=b+1$, no longer the pure power $23^{5}$, and the $\rho(c)$ leg would break at the same time — a short arm and a pure power cannot both be had, and 2 is the smallest value preserving both legs\.

The product of the three terms is $5.51\times10^{9}$; divided by the arm length $1.29\times10^{7}$ it gives 427\.89\. By contrast $(1,2\cdot3^{7},5^{4}\cdot7)$ has all three legs but none at its extreme: the 3\-depth is only 7 \(giving $3^{6}=729$\), $c$ reaches only the fourth power \(giving $5^{3}=125$\), the product is 91125, and dividing by the arm length 4374 gives only 20\.83\. It loses on the exponents of two legs: $9+4=13$ against $6+3=9$, a gap of four layers\.

The advantage of this framework is that a missing leg is visible at a glance, without computing $q$ point by point:

Missing $\rho(c)$: $c$ is not a pure power and its powers scatter over several primes, so $\rho(c)$ is short;

Missing $\rho(b)$: $b$ has no core depth and can only take $v=1$, so $\rho(b)=1$;

Missing a short arm: $a$ and $b$ are both large, so arm\-length cost presses the value down\.

The four criteria act on the vertex chain $a=2,\ c=p^{k},\ b=p^{k}-2$: chain uniqueness, the core\-support unit price, the admission sieve, layer autonomy; all other candidates are excluded by the admission screen in a global division and do not enter\. To enter, at least two of the three legs \(the even slot of 2, the folding slot of 3, the collapse of $\rho(b)$\) must be present\. The $\rho(b)$ leg is not supplied only by a core: every other prime has its own $q$\-adic supply ground; the difference is efficiency—cores prop up at low cost and high depth, while operators pay the $\mathrm{rad}$ tax power by power, at low efficiency\. The global conclusion closes through the three stages—admission, vertex point, higher\-order exclusion—**under the premise that chain uniqueness holds \(registration R\)**; **on the Lean side the filtered domain is written as predicate theorems \(definitional, axiom\-free\), while the equality of the global **$\sup$** is registered as a conjecture: no theorem for it is registered, and no axiom is set\.**

Finally, two quantities must be kept apart — the most important sentence of this section\. $q=\ln c/\ln\mathrm{rad}$ and $M=c/\mathrm{rad}$ are not two writings of one quantity: one is a ratio of logarithms, the other a ratio of the numbers\. $q$ sees only the order of $c$ and $\mathrm{rad}$; $M$ sees their multiple\.

The abc conjecture speaks on the $q$ axis: $q$ cannot stably exceed 1\. If "23^\{5\} is the vertex" is meant on the $M$ axis, the proposition is refuted at once — see the next section\. From here on this paper uses only the $q$\-axis formulation; $M$ serves as a diagnostic, never as a propositional quantity\.

# The M\-type Proposition Is Refuted: the Family 2^\(2·3^\(m−1\)\)

Start with the conclusion: the proposition $M\le427.89$ is false, there is a strict counterexample, and abc is not affected\. This section computes the counterexample family in full and separates the two axes completely\.

## The counterexample family

Take $a=1$, $b=2^{k}-1$, $c=2^{k}$, and let $k=2\cdot3^{m-1}$\. Coprimality is automatic \($b$ is odd\)\. As $m$ runs over the positive integers this yields infinitely many points\.

By LTE, since $k$ is even,

$v_{3}(2^{k}-1)=v_{3}(4^{k/2}-1)=v_{3}(4-1)+v_{3}(k/2)=1+v_{3}(k/2)=m$

so $3^{m}$ divides $b$ exactly\. Hence $\mathrm{rad}(b)$ loses at least a factor $3^{m}/3=3^{m-1}$ relative to $b$:

$\mathrm{rad}(2^{k}-1)\leq\frac{2^{k}-1}{3^{m-1}}$

Substituting into $M=\dfrac{\rho(a)\rho(b)\rho(c)}{ab}=\dfrac{2^{k-1}}{\mathrm{rad}(2^{k}-1)}$ gives the strict lower bound

$M\geq\frac{3^{m-1}}{2}\cdot\frac{2^{k}}{2^{k}-1}\gt \frac{3^{m-1}}{2}$

This uses only LTE and contains no numerical hypothesis\.

## The breaking point

Let $3^{m-1}/2\gt 427.89$, that is $3^{m-1}\gt 855.78$, giving $m-1\geq7$ and $m\geq8$\.

|$m$|$k=2\cdot3^{m-1}$|Lower bound for $M$|Lower bound for $q$|Breaks 427\.89|
|---|---|---|---|---|
|6|486|121\.5|1\.014454542|no|
|7|1458|364\.5|1\.005870874|no|
|8|4374|1093\.5|1\.002313235|yes|
|9|13122|3280\.5|1\.000890878|yes|
|10|39366|9841\.5|1\.000337071|yes|

Thus $(1,\ 2^{4374}-1,\ 2^{4374})$ is a strict counterexample to $P_{0}$: $M\geq1093.5$, that is 2\.56 times the 427\.8914 of the $23^{5}$ point\. And $m$ has no upper bound, so $M$ is unbounded\.

## The q values of the same points

The counterexample does not refute abc because $q$ simultaneously hugs 1\. From $\mathrm{rad}(abc)\leq 2\cdot2^{k}/3^{m-1}$,

$q=\frac{k\ln2}{\ln\mathrm{rad}(abc)}\geq\frac{k\ln2}{k\ln2+\ln2-(m-1)\ln3}$

and $q-1$ satisfies

$q-1\leq\frac{(m-1)\ln3}{k\ln2}\sim\frac{(m-1)\ln3}{2\cdot3^{m-1}\ln2}$

$q-1$ decays exponentially in $m$, while $M$ grows exponentially in $m$\. The rates are opposite: at $m=8$, $M\geq1093.5$ while $q-1\leq0.0023$; at $m=10$, $M\geq9841.5$ while $q-1\leq0.00034$\.

## Conclusion: two axes

This family delivers three things at once:

$M$ is unbounded — $P_{0}$ is false;

$q\to1$ — the limsup form of abc holds within this family;

the density of points decays with height while the number of points does not decrease — "sparse" and "finite" are here completely separated\.

Hence the sentence "23^\{5\} is the vertex" must specify the axis: it is the vertex of the $q$ axis \(1\.62991168, unsurpassed in forty years\), not of the $M$ axis \(which has no vertex\)\. Conflating the two was an error of this paper, withdrawn and corrected here\.

This reversal also shows that $\epsilon$ is no dispensable technical ornament: it is exactly the only way to write "M may be unbounded while q may not cross"\. What $\epsilon$ deletes is precisely the whole content of the $M$ axis — and that content indeed should not enter a proposition, because it is unbounded\.

## Depth is not the main variable: the efficiency of propping up

The counterexample family of the previous section destroys the claim that core depth is bounded: $v_{3}(2^{2\cdot3^{m-1}}-1)=m$ with $m$ arbitrarily large, so the 3\-depth has no ceiling\. But the same family supplies the quantity that replaces it\. Setting $v_{3}$ beside $\omega(b)$ \(the number of distinct prime factors of $b$\), the pattern shows at once:

|Point|$\omega(b)$|$v_{3}(b)$|$\mathrm{rad}(b)$|$q$|
|---|---|---|---|---|
|$k=18$|4|3|$5.8\times10^{4}$|1\.137076|
|$k=54$|6|4|$1.3\times10^{15}$|1\.074731|
|$k=162$|12|5|$1.4\times10^{44}$|1\.034086|
|$k=486$|20|6|$1.6\times10^{128}$|1\.014455|
|$23^{5}$|2|10|327|1\.629912|

The larger $v_{3}$, the smaller $q$\. Across the four family points $v_{3}$ climbs from 3 to 6 while $q$ falls from 1\.137 to 1\.014; yet $23^{5}$ has the largest $v_{3}$ \(10\) with the smallest $\mathrm{rad}(b)$ \(327\) and the highest $q$\. The difference lies entirely in $\omega(b)$: 4 to 20 in the former, 2 in the latter\.

The mechanism is rigid\. $2^{k}-1=\prod_{d\mid k}\Phi_{d}(2)$, and $k=2\cdot3^{m-1}$ has $\tau(k)=2m$ cyclotomic factors, each carrying prime factors, so each further layer of $v_{3}$ is matched by $\omega$ at the same order\. And $\mathrm{rad}(b)$ is the product of $\omega$ primes — once the factor count rises, $\mathrm{rad}$ explodes exponentially, the collapse is eaten, and $q$ must fall\.

Define therefore the efficiency of propping up

$\eta_{\mathrm{blk}}(b)=\frac{\omega(b)}{v_{3}(b)}$

The smaller the efficiency, the cheaper $\mathrm{rad}$ at the same depth, and the higher $q$\. For $23^{5}$, $\eta_{\mathrm{blk}}=2/10=0.2$; for the four counterexample points it is 1\.33, 1\.5, 2\.4, 3\.33 in order, all $\ge1.3$ and increasing monotonically in $m$\. The two differ by an order of magnitude\.

"Uniqueness of propping up" is thereby rewritten as "the cost of propping up": it is not that one can prop up only once, but that each layer propped up must pay the rise in $\omega$, and the growth of $\mathrm{rad}$ always outruns the collapse that $v_{3}$ brings\. $23^{5}$ holds the vertex because it props $v_{3}$ to 10 while $\omega(b)$ remains 2 — and $\omega(b)=2$ is already the practical lower bound: $b$ is odd and contains 3, so $b=3^{m}q$ with $q$ prime or 1, and $\omega(b)\geq2$ exactly when $q\gt 1$\.

This correction is stronger than the original claim: it is not refuted by the counterexample family but directly supported by its numbers\. Unbounded core depth is a fact, but unbounded depth buys no quality, because the bill for depth is paid in $\omega$\.

## Why the formulation cannot be relaxed to density

Since $M$ is unbounded and $q$ crowds against 1, a natural reaction is to relax the proposition to "the density of points with $q\gt 1+\epsilon$ tends to 0"\. This does not work, and this family is precisely the instance of its failure\.

Consider first the inclusion\. The density condition is strictly weaker than finiteness:

$\{\text{finite}\}\ \subsetneq\ \{\text{density}\to0\}$

The counterexample is $\{3^{m}\}$: density 0, infinitely many members\. Density 0 promises only that higher points are rarer; it does not forbid an occasional arbitrarily high point\. Sparseness and capping are two different things: sparseness permits infinitely many, whereas capping is broken by a single violation\.

And this family satisfies two opposite things at once: $q-1$ decays exponentially as $3^{-m}$ \(density to 0, and very fast\), while $M$ grows exponentially as $3^{m}/2$ \(no cap\)\. So the family is true under the density form and false under the capping form, both on the same set of points\. Recasting the proposition in density form is equivalent to clearing this family outright\.

|Form|This family|Constrains the vertex?|
|---|---|---|
|finitely many $q\gt 1$|false|constrains, but the form itself is false|
|density $\to0$|true|no constraint at all|
|finitely many $q\gt 1+\epsilon$|true|constrains|

Conclusion: the proposition must keep the finiteness form, and it must carry $\epsilon$\. That form says exactly "below the threshold there may be infinitely many, above it there must be finitely many", and $\epsilon$ marks that boundary\. Switching to the density form deletes the very object of the question whether 1\.62991168 at $23^{5}$ is the vertex\. Sparseness and height are orthogonal quantities; keeping only the former cannot answer the latter\.

## Order of quantifiers: why one side is provable and the other is not

The same phenomenon recurs several times above: the unboundedness of $M$ can be given by a formula, while the boundedness of $q$ has not been proved in forty years\. This is not a gap in technique but a gap in quantifier order\. Set the two propositions side by side by quantifier shape:

$M\ \text{unbounded}:\qquad \forall C\ \exists (a,b,c):\ M\gt C$

$q\ \text{bounded}:\qquad \exists C\ \forall (a,b,c):\ q\leq C$

The left is $\forall\exists$, the right $\exists\forall$\. Their verifiability differs completely:

$\forall\exists$: given $C$, construct a counterexample; each instance is verifiable\. Constructive, with no need to treat any infinite whole as a completed object\.

$\exists\forall$: first assert that some $C$ exists, then require it to govern everything\. This step must treat "all triples" as a completed object\.

The counterexample of section 2 is $\forall\exists$: given $m$ one constructs $(1,\ 2^{2\cdot3^{m-1}}-1,\ 2^{2\cdot3^{m-1}})$ with $M\geq3^{m-1}/2$\. Taking $m=8$ gives $M\geq1093.5$ — a concrete triple and a concrete inequality\. The proof needs no "infinite set", no "countable", no "all", and is neutral on ontological stance\.

The boundedness of $q$, by contrast, is $\exists\forall$, and abc is one layer further:

$\forall\epsilon\ \exists N\ \forall (a,b,c):\ q\leq1+\epsilon\ \text{or}\ (a,b,c)\in E_{\epsilon},\ |E_{\epsilon}|<N$

Two infinite quantifiers nested, and the inner $N$ is not extractable\. So the phrase "only finitely many" is no slip of writing: it places in the proposition an $\exists N$ that can neither be given nor computed, and that is the direct consequence of an actual\-infinity commitment\.

This must be said clearly, because it draws the boundary of this paper: whatever this paper can close is uniformly of type $\forall\exists$ \(construct a point, compute a value, compare numbers\); whatever it cannot close is uniformly of type $\exists\forall$ \(assert a bound exists, then require it to govern everything\)\. The three propositions discussed earlier all have quantifier shape $\exists\forall$\. This is no coincidence\.

A common confusion deserves a remark: reading "finite" as "countable" does not save the proposition\. Countability is free — since $c$ is an integer, every subset of $\{c\}$ is automatically countable, so "the set of $q\gt 1+\epsilon$ is countable" is vacuously true and constrains $q$ not at all\. Countability costs nothing; "finite" is the account that must be paid\.

## How to write the domain: the mother set carries the quantifiers, conditions become predicates

To write the above sentences unambiguously one must first fix the domain\. There is only one principle: quantifiers run over the mother set, and subsets may only appear as predicates\. For $\forall x\in S$ is merely an abbreviation of $\forall x\,(x\in S\to\ldots)$; $S$ is a predicate, not a quantifier, and restricted quantification is not a primitive operation\. This paper therefore always takes the mother set $\mathbb{N}^{3}$ and writes "coprime", "$a+b=c$", "$q\gt 1+\epsilon$" all as predicates:

$\forall\,(a,b,c)\in\mathbb{N}^{3}\ \Big[\ \gcd(a,b,c)=1\ \wedge\ a+b=c\ \wedge\ q\gt 1+\epsilon\ \Longrightarrow\ (a,b,c)\in E_{\epsilon}\ \Big]$

This way of writing has two advantages\. First, cardinality need never appear: countability is a property of a subset \(whether a bijection with $\mathbb{N}$ exists\), and a bijection is itself a map between two totalities, unrelated to "using a subset as a quantifier"; the concept of countability is thus not needed here and is not invoked\. Second, propositions in both directions are equally legitimate from the mother\-set standpoint:

$\forall C\ \exists (a,b,c):M\gt C\qquad\text{and}\qquad\exists C\ \forall (a,b,c):q\leq C$

Both are total quantifiers with predicates inside, and neither oversteps\. But the mother\-set standpoint cannot make the latter provable, nor the former suspect\. What this section's principle settles is the legitimacy of formulation, not provability — the obstruction remains the quantifier order, not the qualification of the domain\.

One common misuse should be flagged: what is uncountable \(cardinal sense\) is $\mathbb{R}$ \(the mother set in which $\pi$ lives\), not the number $\pi$; attaching a cardinality property to an element immediately generates a pseudo\-problem\. All propositions in this paper have domain $\mathbb{N}^{3}$ and contain no cardinality judgement, so they are untouched by this misuse\.

## The dividing line is finiteness of description, not infinity of the object

One objection deserves a direct answer: since the set of integers is infinite, is it not self\-contradictory to call it "countable"? The answer has two steps, a definition and then a dividing line\.

Countable does not mean "can be counted to the end" but "admits a one\-to\-one correspondence"\. The difference is that between a process and a relation: counting to the end needs finitely many steps and terminates, which integers cannot do; a correspondence needs only that a bijection exist, which integers can do, explicitly:

$f:\mathbb{Z}\to\mathbb{N},\qquad f(n)=\begin{cases}2n,& n\geq0\\ -2n-1,& n<0\end{cases}$

$0\mapsto0,\ 1\mapsto2,\ -1\mapsto1,\ 2\mapsto4,\ -2\mapsto3,\dots$ — verifiable one by one\. A bijection is a rule and need not be executed to completion; the rule is finite, the object infinite\. So the countability of the integers is a constructive fact, valid even under the strictest constructivism — it requires no "completed whole"\.

Likewise, the shape of "$\mathbb{R}$ is uncountable \(cardinal sense\)" is

$\forall\ \text{list}\ \ \exists\ \text{a real not on the list}$

that is $\forall\exists$, equally constructive: given a list, a counterexample is produced\. So neither side of cardinality theory needs an actual\-infinity commitment\.

The true dividing line now appears, and it is not "whether the object is infinite" but whether the description is finite:

|Statement|Shape|Object|Description|Computability|
|---|---|---|---|---|
|the integers are countable \(cardinal sense\)|$\exists f$ \(explicit formula\)|infinite|finite|verifiable item by item|
|$\mathbb{R}$ is uncountable \(cardinal sense\)|$\forall$ list $\exists$ counterexample|infinite|finite|verifiable case by case|
|"finitely many" in abc|$\exists N\,\forall$|finite \(one number\)|infinite \(uncomputable\)|no computation possible|

The first two rows: the object is infinite while the description is finite, hence clean\. The third row: the object is a single natural number, yet there is no finite description of it, hence unclean\.

This is the real target of the paper: the problem is not "infinity" but "the absence of a finite description"\. The countability of the integers is exactly the model case of "infinite object with finite description"; the $N$ of abc is the counter\-case of "finite object with infinite description" — untruncated, a natural number that can be neither written nor computed, only asserted to exist; truncated to finitely many triples, it collapses into a maximum inside a box, and can be written out\. "An uncomputable assertion is a defect" holds; the countability of the integers simply is not in that class, belonging instead to the most computable class of all\.

So the whole logic closes in one place: the depth to which the core props things up may be unbounded, but each further layer raises $\omega(b)$ at the same order, $\mathrm{rad}$ explodes exponentially, the collapse is eaten, and $q$ falls below 1\. The peculiarity of $23^{5}$ is that it props $v_{3}$ to 10 with $\omega(b)=2$, efficiency 0\.2, an order of magnitude below the $\ge1.3$ of the counterexample family\. A further transition is not "quality slightly worse" but "structurally impossible on the books"\.

## Levels of terminology: three inclusions \(a transcription of the cardinal reading\)

The three levels below are transcribed under the cardinal reading: "countable" here means $|S|\le\aleph_{0}$, not the "countable" of this paper's action reading — by start, next step and end, that grade sits innermost; see "Four Sentences: Countable, Enumerable, Definable, Unenumerable" below\. The section cites this level only to mark where the mismatch occurs; it does not adopt the reading\. Within that reading the word "countable" carries more work than it can bear: it is not wrong, it stuffs a generation concept into a cardinality concept, compressing three levels into one\.

|Level|Meaning|The set of integers|Set order upper bound \(first $n$\)|The $N$ of abc \(untruncated\)|The $N$ of abc \(truncated\)|
|---|---|---|---|---|---|
|countable|a start, a next step, an end: the counting finishes; the start is supplied by the bound that is set|fails \(an infinite family is never counted out\)|holds \(first n\)|not applicable: one number has no members to count|not applicable \(as above\)|
|enumerable|a start, a next step, no end; the next step can be written out as $i\mapsto a_i$|holds \($i\mapsto a_i$ explicit\)|holds|not applicable: not a sequence that can be walked|not applicable \(as above\)|
|definable|a decision condition can be given, a next\-step expression cannot|holds \(membership decided by a finite formula\)|holds|**fails**: one cannot decide whether a candidate $N$ works for all triples|holds \(the maximum inside the box\)|
|structurally describable|a finite rule generates all elements from finitely many seeds|holds|holds|**fails**|holds \(computed in finitely many steps\)|
|computable|every item can be checked by substitution; read over the whole set, this is enumeration completed|holds item by item, **fails on the whole**|holds \(first $n$\)|**fails** \(existence only\)|holds \(finite enumeration in the box\)|

**The "structurally describable" grade has to be split into two criteria, or the same word will mean two different things in two places\.**

- **Predicate\-writable**: there is a finite formula that decides, for any given element, whether it belongs to the set;

- **Rule\-generable**: there are finitely many seeds and finitely many rules that produce all the elements, and producing the \(n\+1\)\-th does not require looking back over everything already obtained\.

The "Meaning" column of the table uses the second; the cardinal counting below uses the first\. They are not equivalent, and mixing them pushes a whole class of predicate\-only sets into "generable"\.

**The set of primes separates the two criteria\.** Predicate\-writable holds — "n is prime" is a finite formula, and any given $n$ can be decided\. Rule\-generable fails — to fix the next prime one must already know all the previous ones \(or sieve up to it\), so the rule does not close\. Under the four action grades it falls in the **definable**: the decision condition is in hand, the next\-step expression is not, so **enumerable fails and countable fails as well** — what is missing is not a decision but the expression $i\mapsto p_i$\. Computable goes only halfway — any prescribed $n$ can be computed, the whole cannot\.

**"Not computable yet" is not a criterion\.** That is a capacity, and it changes with time; whether seeds and rules close is a structure, and it does not\. So the primes sit in the grade "predicate\-writable, definable, unenumerable": these are not depths of one ruler but three actions — deciding, numbering, generating; the primes reach only the first\.

The relation among the three is inclusion, not equivalence:

$\text{computable}\ \subsetneq\ \text{structurally describable}\ \subsetneq\ \text{countable (cardinal sense)}$

The left inclusion is obvious\. The right holds and does not reverse: finite strings over a finite alphabet are themselves countable, so all "describable sets" are countable; but there are $2^{\aleph_{0}}$ countable sets in all\. Hence the vast majority of countable sets have no finite description whatsoever\. Here "description" means **predicate\-writable**, not **rule\-generable**: what is counted is "can a finite formula be written", not "can all the elements be produced"\. Both claims hold; they just may not be interchanged\.

The key point: "numbering" is itself a product of description\. The map $n\mapsto$ the $n$\-th element is a finite rule\. So "countable" is the residue of "structurally describable" — it keeps the numbering and discards the rule that produces the numbering\.

Accordingly, the correct description of the set of integers is not "countable" but structurally describable: $f(n)=2n$ for $n\ge0$ and $f(n)=-2n-1$ for $n\lt0$, finitely many rules closing $\mathbb{Z}$\. What it needs is not the patience to count it out but a rule\. To describe it as "countable" is to carry a strong property with a weak quantity — not a paradox but a level mismatch\.

Both controversies in this paper thus receive one diagnosis:

"is 1 prime": taking the core for an arm \(the mother\-prime paper\);

"finite or infinite": taking cardinality for generation;

and "countable" is precisely the common instrument of both mismatches — it takes the core's right to number for the arm's membership, and compresses the rule of generation into one cardinality inequality\.

All consequences fall on abc: $\delta_{\mathrm{OPEN}}=2.4066\times10^{-4}$ is structurally describable \(it has a closed form\) and computable; untruncated, $N$ is only countable, not structurally describable, hence not computable; truncated to finitely many triples, $N$ is just the maximum inside the box, hence definable, structurally describable and computable\.

This is the root of the third state — not that $N$ is too large, but that $N$ has no description\. $P_{\epsilon}$ cannot be decided not because it is hard to compute but because it does not even say what is to be computed\. Against the threshold "structurally describable", $N$ does not pass: this does not show that abc is false, only that it has not passed\.

## One grade, one mark: the bound supplies the start, the asterisk records the finish

Countable stays a single grade — no row is split off it\. What countable needs is a start, and the start is supplied by a bound: **set the upper bound** or **set the lower bound**\. Which bound was set also tells the reader which end the walk begins from, so direction needs no column of its own\.

**Set the upper bound / set the lower bound\.** These name the step that supplies the start, and they must carry the parameter and the manner: by value \($a,b,c\le N$\) or by order \(the first $n$\)\. The column "Set order upper bound \(first n\)" is the order bound; the box of abc is a value bound\. Without the verb, "bounded" is an adjective hanging in the air, and the reader cannot tell which end was set, or by how much\.

**The mark, instead of a second row\.** Write $S^{*}$ when countable holds but the pointwise walk is not finished within the reported budget $B$; drop the asterisk when it is finished\. The mark records progress only — adding it lowers no grade, removing it raises none — which is why one row suffices and no fifth grade appears\.

**Attained** is kept apart from the mark: the bound itself lies in the set\. $\{0,\dots,10^{500}\}$ attains its upper bound — the bound is a member, not a limit standing outside — and it still carries the asterisk\.

The test case is the pair that started this revision: $S_N$ with $N=10^{5}$ and $S_N^{*}$ with $N=10^{500}$ — the same grade, one asterisk apart\. If $B$ is not reported the asterisk says nothing, since capacity changes with the machine and cannot carry a criterion; the system's own units \(hydrogen\-quake, dao\-fist\) are the only non\-arbitrary way to fix $B$\.

Read against the older statements: $\mathbb{N}$ fails countable \(no end\), $\mathbb{Z}$ fails it, and a finite truncation holds it with no mark\. The asterisk never lands on an infinite set, because such a set never reaches the question of a budget — it fails the grade before the mark is asked for\.

One boundary, and it is why the mark costs nothing: the cardinal reading \($|S|\le\aleph_{0}$\) does not enter this table\. abc keeps its cell — untruncated, $N$ is a number with no members to count \(V5: not applicable\); once a bound is set, the triples inside the box are countable and attained, and they carry the asterisk exactly when $B$ runs out first\. The grades stay four, the countable row stays one\.

|Object|Bound set \(value / order\)|Bound attained|Countable|
|---|---|---|---|
|$\mathbb{N}$|lower bound 0 \(value and order coincide\)|yes|no \(no end\)|
|$\mathbb{Z}$|neither end|—|no \(enumerable only, as a V5 row: start 0 and two rules\)|
|$S_N$, $N=10^{5}$|value upper bound $10^{5}$; lower bound 0 carried by $a,b,c\ge0$|yes|yes|
|$S_N^{*}$, $N=10^{500}$|value upper bound $10^{500}$; lower bound 0 carried by $a,b,c\ge0$|yes|yes, with the asterisk|
|$S_N$, $N$ free|none|—|no|

$S_N$ is the set of triples $(a,b,c)$ with $a+b=c$ and $a,b,c\le N$: setting a bound is what turns the witness $N$ into a set with members\. Before a bound is set there is no set to walk, and the V5 cell "not applicable" is exactly that\.

## N and n: a witness treated as a variable

A sharper diagnosis than "no description" is this: they treat $N$ as if it were $n$\. The two symbols belong to different classes:

||Syntactic class|Substitutable?|Computable?|
|---|---|---|---|
|$n$|bound variable|yes, arbitrary|yes, $q(n)$ pointwise|
|$N$|existential witness|only once constructed|no, its value is unseen|

One can range freely; the other exists only after being produced\. And it is treated as $n$ because the whole sentence must read as if it spoke about $n$ — "for sufficiently large $n$, $q(n)\le1+\epsilon$"\. The grammatical subject is written as $n$, while it is $N$ that governs globally, so $N$ is used in the manner of $n$: one may ask how large it is, and may count how many exceptions there are\. That step silently completes the assumption that the witness can be written out\.

Consequence one: the extension cannot be evaluated\. "Finitely many exceptions" is a set $\{n\gt N:\ q(n)\gt 1+\epsilon\}$, and which members it actually contains depends on $N$\. With $N$ undetermined the exceptional set is undetermined, and the phrase "finite" has not even a referent\. This forms two axes of one problem with the earlier observation that the exceptional set drifts with $\epsilon$: drifting with $\epsilon$ is parameter drift, drifting with $N$ is premise drift\.

Consequence two: the trap of a nonstandard witness\. If "N is substitutable" is given up, the sentence retains only "some witness exists"\. That witness may take a standard or a nonstandard value\. And if it can only take a nonstandard value, the sentence imposes no constraint on standard integers at all — no standard $n$ can exceed a nonstandard $N$\. In the standard model no value is obtainable; in the nonstandard model what is obtained is empty\.

This is the grammatical mirror of "taking the arm for the core":

|Level|Action|Consequence|
|---|---|---|
|semantic|take $q_{0}$ \(the highest point on the arm\) for a domain constant \(a core\)|explains the vertex, not the constant|
|syntactic|take $N$ \(a witness\) for $n$ \(a bound variable\)|can say "finite", cannot say which|

The same action: promoting a concretely existing thing to a freely ranging parameter\.

The criterion in one sentence: $N$ is substitutable if and only if $N$ is computable or boundable\. Once substitutability is denied, "finiteness" degenerates into vacuous truth — the sentence is true and the extension empty\. This also explains why this paper never treats "finite" as a usable conclusion: a "finite" with no referent says no more than "infinite"\.

## What "countable" is attached to: individuals, variables, sets

**Reading convention\.** This section and the few that follow \(the countability of the integers, $0.\overline{9}=1$, and so on\) keep to the cardinal reading: "countable" means $|S|\le\aleph_{0}$, which is not the "countable" of the action reading \(having an end\); where the distinction matters this paper writes "countable \(cardinal sense\)"\. The action reading is given below in "Four Sentences: Countable, Enumerable, Definable, Unenumerable"\. **Within this reading the single word "countable" carries two predicates of different types at once, and this is the grammatical root of all the confusion above\.** Three words should each match one level:

|Object|The right word|Meaning|
|---|---|---|
|$N$|denotable|an existential witness, in principle having a value, merely unknown|
|$n$|not denotable|a placeholder denoting nothing, responsible only for running through|
|the set of integers|**enumerable**|a next\-step rule can be written out; the discipline asserts only that a bijection exists, and gives no expression|

Counting always starts from a determinate starting point and takes finitely many steps\. That starting point is $N$, the path is $n$, and the track is the set of integers\. Without a starting point the act of counting cannot begin — this is exactly why $N$ feels "countable" and $n$ does not: $n$ is not the object counted, it is the path of counting\.

Hence the "countable" in "the set of integers is countable" is not really "countable" at all:

individual level: can be counted — a start, an end, finitely many steps, completable;

set level: has an index — a bijection exists, infinitely many steps, never completed\.

$\text{"the set of integers is countable"}\iff\exists f:\mathbb{N}\to\mathbb{Z}\ \text{a bijection}$

Not one word of this says "can be counted to the end"\. It says "has an index", borrowing the word "count"\.

So "the integers form an infinite set" and "the integers are countable" do not contradict each other: the former says how long the track is, the latter says whether the track has an index\. They are not on the same type level, and "countable" is exactly the word that straddles the two\.

This fracture lands precisely on abc\. The sentence "finitely many exceptions":

syntax is individual\-level: exceptions can be pointed out one by one, counted;

semantics is set\-level: the exceptional set has finite cardinality;

the bridge is an indexing map: where to start counting — namely $N$\.

And an indexing map is exactly what $N$ does not supply\. With $N$ missing, the individual\-level "count" has no start and the set\-level "finite" has no extension\. This also explains why $N$ and $n$ get mixed: the word "countable" itself jumps back and forth between the two levels, jumping so much that treating a witness as a variable no longer feels awkward\.

## Four Sentences: Countable, Enumerable, Definable, Unenumerable

If "countable" is restored to an action rather than a relation, the dispute at the level of the axiom disappears on the spot — not persuaded away, but gone\.

**Four definitions\.**

- **Countable**: a start, a next step, an end — that is, the enumeration finishes;

- **Enumerable**: a start, a next step, no end — that is, a next\-step rule can be written out, $i\mapsto a_i$;

- **Definable**: a decision condition can be given, a next\-step rule cannot — the primes sit here;

- **Unenumerable**: not even a decision condition can be given\.

**Two notes that must be nailed down\.** First, **finishing an enumeration is not the mother set's monopoly**: a finite set can occupy this grade at any time; only the completion of an enumeration of an infinite set is reserved to the mother set itself — "only the mother set can enumerate" is wrong, and what is wrong with it is that it denies finite sets along with everything else\. Second, **"enumerable" here recognises only a next\-step rule that can be written out**, not the weaker claim that "some one\-to\-one correspondence exists", which guarantees existence but not that anyone can produce it: everything under heaven has coordinates, coordinates are free, and what is free carries no information, so it cannot serve as a criterion\.

**A qualification on the first, added in V6\.** The start of a count comes from a bound — set the upper bound or set the lower bound — and whether the pointwise walk finishes is recorded by a mark, not by a grade: $S^{*}$ is countable but not walked out within the reported budget, and the asterisk drops when it is walked out\. All four can be carried out by a schoolchild: each uses one tense of one verb, and none contains a relation, a cardinal or an existential quantifier\. The trouble with $\aleph_{0}$ is not that it is miscalculated but that it demotes "counting" from an action to a relation \(a bijection exists\); the price is that "finitely many exceptions" and "countably infinite" are put into one word and made to walk together — one says counting finishes, the other says it never does, yet they queue in the same cell\.

**State the public reading outright\.** In kindergarten, in primary school, and in the usage of the overwhelming majority, "countable" simply means "enumerable" — one can point them out one by one, and counting finishes\. This is not sloppiness; it is the only sense the word is handed over with in the mother tongue\. The cardinal definition is an internal convention of the discipline; once it is carried into public statement and made to serve as "countable" itself, the convention becomes a licence to rewrite other people's words\. **This paper therefore writes both grades in full: "countable" in the public sense \(with an end\), ****"enumerable" carrying the discipline's cell \(an index is guaranteed, an expression is not, and there is no end\)** — not renaming on the academy's behalf, but separating again two grades that were merged\.

**This is not an accusation against anyone; it is a requirement of division of labour\.** The function of an axiom is to let people who do not share the same training act on it too: give a start, a next step, an end — three steps anyone can check\. A rule that can be executed only within a professional training is a trade rule; a trade rule need not be abolished within its domain, but it does not carry the duty of fixing the value of a public word\. Which side the cardinal definition falls on is not decided by who owns it, but by whether someone untrained in set theory can execute it\. So the writing here asks no one to change their words; it asks each to stay in place: **the criterion holds inside the domain, the meaning is delivered outside it\.** The two run in parallel without conflict; conflict begins only where one crosses over to speak for the other\.

**Recompute the two verdicts of the previous section under this reading\.** The $\{2^{2\cdot3^{m-1}}\}$ family on the $M$ axis: $k=2\cdot3^{m-1}$ has one rule and can walk forever, never finishing — **enumerable holds, countable fails**\. The full force of the unbounded\-side verdict lands exactly in the "enumerable" cell: it needs no cardinal, and it cannot use one\.

**The same ruler measures **$c$**\.** Along the chain $k=5,6,7,\dots$ there is a rule; the criterion for each $k$, $\rho(23^{k}-2)\lt46\cdot23^{k\delta}$, is a comparison, not an existence assertion; the comparison terminates for every $k$, so along the chain "counting stops at 5" and $N=5$ is a concrete number\. This $N$ carries "can be counted to the end" with it: it casts a **countable ticket**, not a height ticket\.

**The only place left is a question of numbering, not of wording: the index of the criterion is **$k$**, the index of the triple is not **$k$**\.**

- Every point on the chain has a number \($k$\), so it can be counted and can stop, and $N=5$;

- the $a=1$ family is numbered by $m$, and the runner\-up is numbered by $(11,2,21)$ — the two numberings do not go into $k$\. Without a number there is no such thing as "counting to how many and stopping"\. **Countability wants an end; an end first wants a number; and numbers are issued by the chain, not by the vertex\.** The vertex is the highest point on the arm, and the numbering right sits on the arm\.

In one sentence: **vertex voting is legitimate if and only if the numbering is global\.** The precise condition is two levels stronger than "equal $\sup$": either the whole domain is a single chain, or there is a map that numbers every triple and each number carries only finitely many triples \(a map exists, the fibres are finite\)\. Only the latter yields an at\-a\-glance verdict: whether the $a=1$ family has a number, whether the runner\-up has a number\. This is not adding a condition to the theorem; it is the obligation that the word "countable", read as an action, carries with it — **to stop, there must first be a number to count\.**

**Three checkable criteria** \(no need to argue definitions; just point them out in the literature on the spot\):

- **It is never used as a premise\.** Because it is free, no proof ever takes "countable" as a condition; it appears only on the conclusion side as reassurance\. A word that can appear only on the conclusion side and never on the premise side contributes nothing to the proposition, yet occupies a key position\.

- It can be swapped with "finite" in the sentence without the reader noticing any change\. Put "finitely many exceptions" and "countably many exceptions" \(old sense\) back into the same paragraph, and the reader will not feel that the proposition has changed — because here the two phrases pick out the same points\. A word whose replacement leaves the sentence unmoved carries no information at that spot; what carries it is the $N$ that is left out\.

- It imposes zero constraint on the proposition\. Attach "countable" to $\{q\gt1\}$: the set itself supplies no rule — no start, no next step, no stopping\. Under the action reading it is not even enumerable; the most that can be said is the weaker line "some subset of $\mathbb{N}$", which gives not even an index\. So whenever "countable" appears, it must be standing in for something else\.

**Two readings to be avoided\.** One cannot say the definition of $\aleph_{0}$ is wrong, nor that Cantor's machinery is invalid — the bijection criterion is clean and checkable inside its own domain \("for every list there exists a counterexample" is $\forall\exists$, constructive, and this paper accepts it as such\)\. The charge is aimed only at **a transfer of obligation**: the phrase "can be counted to the end" is borrowed to carry "no more than the naturals", and never returned — the reader hears it in the most expensive sense \(counting finishes\), the author uses it in the cheapest \(free\)\.

**The cost is not terminological fussiness but a lost object\.** Read as "can be counted to the end", "finitely many exceptions" immediately demands a concrete number, and the third state stands revealed on the spot; read as "countable", the sentence can go on owing nothing forever\. For decades the measurements have all concerned one and the same constant, while the obligation of the proposition has been quietly exempted by this word — which is why it deserves a section of its own\.

**A guard against self\-inflicted damage\.** This reading must hold its price throughout the paper: the contrast between $\delta_{\mathrm{OPEN}}$ and $N$ is measured with exactly the same ruler — **what can be written as an equation is a number; what cannot is a quantifier**\. If the reading slips even once \(somewhere "enumerable" is again used as "countable"\), the whole set of verdicts turns around and strikes itself\. Keep it, and the charge that the appropriation is improper stands; lose it, and the charge becomes the hundred\-and\-first recurrence of the same defect\.

## The same criterion holds when hung on N and fails when hung on n

This paper will not retrace how the literature defines $\epsilon$, $K_{\epsilon}$, $N(\epsilon)$\. The verdict can be given directly: the general condition itself is unchanged, and its truth value depends on which symbol it is hung on\.

$\underbrace{\limsup_{n}q\le 1}_{\exists N\ \forall n\gt N}\qquad\text{vs}\qquad\underbrace{\sup_{n}q\le 1}_{\forall n\ \text{pointwise}}$

|Hanging|Meaning|Relation to the counterexample family $k=2\cdot3^{m-1}$|Verdict|
|---|---|---|---|
|on $N$|first say "somewhere", then all $n$ satisfy; exceptions permitted|the family has $q\gt 1$ but $q\to1$, eventually all $\le1+\epsilon$|not refuted|
|on $n$|require every $n$ to satisfy, no exceptions|the family has infinitely many points with $q\gt 1$, and $M$ unbounded|refuted|

So these are not two propositions but two ways of hanging one proposition\. What the earlier section "the logical distance between the two formulations" called $\limsup\le1\not\Rightarrow\sup\le1$ is now fully explained: it is not a difference of strength but of what the quantifier is hung on — $\limsup$ permits "give a starting point", $\sup$ does not\.

The truth value is decided by the starting point, not by the constant\.

A corollary, and a crucial one: the number of digits of $q_{0}=1.62991168$ has no bearing whatsoever on the verdict\.

Hung on $N$, any value $\gt 1$ is compatible;

hung on $n$, no value can save it, because the counterexample family exceeds 1 at every point\.

The constant is not the key; the starting point is\. This also explains a seemingly paradoxical phenomenon: forty years of computation have been reinforcing the same constant, so they look like evidence yet have never advanced the proposition — they all measure one axis while the proposition is hung on another\.

The paper's position on generalized abc can therefore be stated in one sentence: written with $N$, it holds and is untouched by any result here; written with $n$, it fails, and the counterexample family of this paper is its refutation\.

## 0\.9̄ = 1: the closed state and the fractured state

The example given in the mother\-prime paper — $0.\overline{9}$ has infinitely many digits yet equals 1 — is exactly the other endpoint of this criterion\. It equals 1 because of two conditions:

$s_{n}=\sum_{k\le n}\frac{9}{10^{k}}\lt1,\qquad \sup_{n}s_{n}=1=\lim_{n}s_{n}$

a rule: every digit is 9, nowhere free;

always inside the bound: $s_{n}$ never exceeds 1\.

The second is the real reason it equals 1 — on it $\sup$ and limit coincide, and the strong version $\sup\le1$ also holds\. However many the infinities, they all lie inside the core and converge towards it\.

The $q$ of this paper is the opposite:

$\sup_{n}q(n)\ge q_{0}=1.6299\gt 1,\quad\text{and along the family }q\to1$

The bound is crossed\. So the strong version \(hung on $n$, requiring every point $\le1$\) is false; only the $\limsup$ hung on $N$ can pull it back to the boundary\.

Thus $0.\overline{9}=1$ and abc do not contradict each other; they are the two canonical images of the closed state and the fractured state:

$0.\overline{9}$: closed state — the whole arm lies inside the core, and the limit does not escape;

points with $q\gt 1$: fractures — positions where the bound is crossed\.

A fracture is by definition "a position where the bound is crossed"\. Hence every point with $q\gt 1$ is a fracture\.

The true form of abc can then be written in full:

$\text{number of fractures}=\infty,\qquad\text{depth of fracture}\to0,\qquad\text{never vanishing}$

|Hanging|What it says|Truth value|
|---|---|---|
|$\limsup$ type|only "distant fractures are shallow", no count mentioned|compatible with infinitely many shallow fractures|
|$\sup$ type|"no fractures"|false|

The $\limsup$ type holds and is harmless precisely because it speaks only of depth, not of number\. There are infinitely many fractures, but each is shallower than the last\.

One last comparison states the nature of $N$ completely: $N$ is an ellipsis without a rule\.

The ellipsis in $0.\overline{9}$ has a rule — every omitted digit is certainly 9, so the whole ellipsis has the unique value 1;

the ellipsis of abc \(beyond $N$\) has no rule — so it points at no value\.

Both are ellipses; one has a rule and therefore equals 1, the other has none and therefore equals nothing\. This is the dividing line of the whole paper\.

## 0\.9̄ = 1 needs no quantifier at all: the equation precedes the quantifier

This example can be peeled one layer further\. It does not even need the language of limits — $\frac{1}{3}+\frac{2}{3}=1$ suffices\. And the true body of $0.\overline{9}$ is a purely algebraic equation:

$10x=9+x\ \Longrightarrow\ 9x=9\ \Longrightarrow\ x=1$

No limits, no $\epsilon$, no quantifiers anywhere\. The fact that "every digit is 9" is itself an algebraic relation: periodicity is the rule, and the rule is the equation\.

This yields the real criterion of the paper, one layer more primitive than "hung on N or on n":

$\text{has an equation}\iff\text{has a rule};\qquad\text{no equation}\iff\text{only quantifiers remain}$

|Object|Equation?|Form|
|---|---|---|
|$0.\overline{9}=1$|yes: $10x=9+x$|a quantifier\-free identity, hung on neither $N$ nor $n$|
|"beyond N" in abc|no|writable only as quantifiers|

A quantifier is the substitute for a missing equation\. So the root of the debate "holds on $N$, fails on $n$" lies not in writing habits but in the absence of any equation\. Had abc an expression like $9x=9$, the debate would never have arisen\.

This is entirely consistent with the "residual container" subsection, and now has a unified reason:

$\underbrace{\delta_{\mathrm{OPEN}}=6\Phi^{2}-5\pi}_{\text{equation}\Rightarrow\text{a number}}\qquad\|\qquad\underbrace{N}_{\text{no equation}\Rightarrow\text{a quantifier}}$

$\delta$ is a number not only because it can be computed but because an equation can be written for it; $N$ is a quantifier because no equation can be written\.

One last clarification: the "infinity" of $0.\overline{9}$ lies only in the writing, not in the object\. $\frac{1}{3}$, $\frac{2}{3}$ and 1 are all finite descriptions, and the infinite expansion of the same object is merely one representation of it\. The "beyond N" of abc does not even have a finite entrance — it cannot produce its own $\frac{1}{3}$\.

# Isomorphism with the open Paper

## Structural correspondence

The open paper uses $E(x,y)=x\Phi^{2}-y\pi$ as its phase quantity, and $\delta_{\mathrm{OPEN}}=6\Phi^{2}-5\pi$ is the residual at the unique proportion \(6,5\), whose sign is the phase attribute\. The abc side uses $\Theta$\. The two align term by term as follows\.

|Item|open paper|abc side|
|---|---|---|
|phase quantity|$E=x\Phi^{2}-y\pi$|$\Theta=\ln c-q_{0}\ln\mathrm{rad}$|
|source of constants|$\Phi$, $\pi$ are domain constants, prior to the object|$q_{0}$ is a point constant, back\-solved from $23^{5}$|
|meaning of sign|positive phase oscillates positively; negative phase does not cross|positive phase crosses the bound; negative phase falls short|
|the narrowing side|window $W(x)\lt C\varphi^{4x}$, narrowing exponentially|requirement $\rho\gt 2p\,p^{0.3865k}$, growing exponentially|
|the chasing side|continued\-fraction error $\sim 1/x^{2}$, polynomial|actual collapse rate $\rho\sim3^{v_{3}-1}$, locked by the order|
|source of uniqueness|$f(x)=x^{2}\varphi^{4x}$ strictly decreasing, ratio $\le 4\varphi^{4}\approx0.584$|$\mathrm{ord}_{3^{m}}(23)=2\cdot3^{m-1}$ makes high\-precision solutions exponentially sparse|
|critical point|\(6,5\), $\delta_{\mathrm{OPEN}}=2.4066\times10^{-4}$|$(2,3^{10}109,23^{5})$, $\Theta=-8.5\times10^{-4}$|
|pseudo\-solution|$m_{0}$ misaligned with $x$|$\rho$ falls short of the threshold|

## Critical residuals of the same order

Both critical points stop at a small residual of order $10^{-4}$\. $\delta_{\mathrm{OPEN}}=2.4066\times10^{-4}$ is the difference between $6\Phi^{2}=15.7082039325$ and $5\pi=15.7079632679$; on the abc side $\Theta=-8.5\times10^{-4}$ is the difference between $\ln 23^{5}$ and $q_{0}\ln 15042$\. The common order is no coincidence, because the closing mechanisms are of the same type: both are races of "one side exponential, the other unable to keep up", and the critical point must fall in the narrow gap where the two curves are tangent\.

The difference lies in one place, and that place is the whole difficulty\. In the open paper $\delta_{\mathrm{OPEN}}\gt 0$ is a proved positive phase, and $\Phi$, $\pi$ are domain constants from the outset, needing no extrapolation; the twelve\-layer closed loop unfolds from there, with $m_{0}=6=x$ a structural position rather than a numerical accident\. On the abc side $q_{0}$ is defined only at the single point $23^{5}$, and using it to measure other triples amounts to assuming in advance that this point constant is a domain constant — and that assumption is precisely called the abc conjecture\. The open paper proves "one layer can flip"; abc must prove "no layer can flip"\.

## 15\.677 and 15\.708: a coincidence that must be clarified

$\ln c^{*}=15.6774703$ and the two endpoints of the open paper, $5\pi=15.7079633$ and $6\Phi^{2}=15.7082039$, fall in the same band and are easily read as a structural link\. Decompose the difference:

$6\Phi^{2}-\ln c^{*}=\underbrace{\delta_{\mathrm{OPEN}}}_{0.0002407}+\underbrace{5(\pi-\ln23)}_{0.0304922}=0.0307329$

$\delta_{\mathrm{OPEN}}$ accounts for only 0\.78%; the main term is $5(\pi-\ln23)$, at 99\.2%\.

And $\pi-\ln23=0.0060984$, whose source is $e^{\pi}=23.14069$ — 23 happens to be the largest prime below $e^{\pi}$\. So the real mechanism of this closeness is: 23 lies 0\.61% below $e^{\pi}$\.

The hard evidence for calling it a coincidence: change the core and the shadow disappears\. Taking 29, the next prime above $e^{\pi}$, gives the reading $5\ln29=16.8365$, which differs from $6\Phi^{2}=15.7082$ by 1\.1283 — 37 times 0\.0307, and the shadow vanishes\. And why 23 is that point is decided 3\-adically \(the truncation of $\sqrt[5]{2}$ in $\mathbb{Z}_{3}$\), independently of $e^{\pi}$\.

There is a further layer, and this one is definition rather than coincidence: $\ln c^{*}=15.6774703$ and $5\ln23=15.6774711$ differ by only $8.0\times10^{-7}$\. This is no numerical luck but a restatement of $k^{*}=5$ — $q_{0}$ is back\-solved from $23^{5}$ and must read that point back\. It belongs to the point\-constancy item \(recorded earlier as item 2\), not to the isomorphism with the open paper\.

Above the three layers one should add a more accurate placement, sharper than "chance encounter": the band is not an encounter, the position inside the band is\. Both sides carry a factor 5: the 5 of $\ln c^{*}=5\ln23$ comes from $10/2$ with $v_{3}=10$ \(where $2=\mathrm{ord}_{3}(23)$, since $23\equiv-1\pmod 3$\), while the 5 of $5\pi$ comes from the negative coefficient of the \(6,5\) proportion in the open paper\. The two 5s are the same digit from different sources, so "falling into the same band" is structural; the position within the band is decided by how closely $\ln23$ hugs $\pi$, and that part is numerical\.

The criterion is a difference of precision, not of value: if $\ln23$ were truly locked by $\pi$, its deviation from $\pi$ should be of the same order as that of $6\Phi^{2}/5$ from $\pi$\. Measured,

$\frac{6\Phi^{2}}{5}-\pi=4.81\times10^{-5}\ (\text{relative }1.53\times10^{-5}),\qquad \pi-\ln23=6.10\times10^{-3}\ (\text{relative }1.94\times10^{-3})$

a factor of 126\.7, two full orders of magnitude\. Locking would put the two in the same band; in fact they are not, so "same band" holds and "locking" fails\. This difference is the criterion itself: the precision of a structural link should be measured against $\delta_{\mathrm{OPEN}}$ \(the $10^{-5}$ band\), whereas the distance between 23 and $e^{\pi}$ lives in the $10^{-3}$ band\.

This yields a refutable prediction: if $\ln p$ were constrained by $\pi$, changing the core should stay in the same band\. Take $p=29$: $5\ln29=16.8365$, a relative deviation of 7\.18%, 37 times the band of 23 \(0\.194%\)\. A "constraint" that fails by a factor of 37 when one object is replaced within the same band is not a constraint but a position\.

So the correct statement is: the factor\-5 layer is constrained \(the band\), the $\ln23$ layer is not \(the position inside the band\)\. The former is structure; the latter is the positional event that $e^{\pi}$ falls inside the prime gap \(23,29\), 2\.34% from its lower end\. Recording the two layers separately is what keeps this "shadow" neither exaggerated nor erased\.

## The real body of the criterion: level autonomy, not the sign of the residual

One point in the true/false comparison of the open paper is easily missed: the residual of counterexample 2 has the same sign as the genuine solution, both positive, and it is still eliminated\.

|Proportion|Limit residual|Flip layer|Level autonomy|Verdict|
|---|---|---|---|---|
|genuine \(6,5\)|greater than zero|$m_{0}=6$|$m_{0}=x$|the unique intrinsic closed solution|
|counterexample 2 \(26108,21757\)|likewise greater than zero \($+1.41\times10^{-5}$\)|$m_{0}\approx12$|$m_{0}=2x$, mismatched|distorted, eliminated|

So what eliminates counterexample 2 is not a value but a layer count\. Its $m_{0}$ is exactly twice that of the genuine solution: it adds one extra layer of oscillation to force a zero\. The open paper's phrase is "seriously mismatched, smuggling across the zero"\. Adding layers to force a fit and being eliminated are the same act\.

This is the exact form of "no phase, no qualification": the phase depth must equal the algebraic depth \($m_{0}=x$\), not merely "the residual exceeds zero"\. A residual is the result of bookkeeping, a level count is the structure of the ledger; however well the books balance, a ledger with the wrong number of pages is void\.

Mapped onto this paper: on the 3\-orbit $k=5+39366j$, $j$ counts how many times the phase is realised\. Depth locking gives $v_{3}=10$ for all of them — so at the residual level \(written $\Theta$ here\) everything looks passable for every $j$, which is exactly where it is easiest to misread as "one more turn will spread the bill flat"\. But level autonomy holds only for $j=0$:

$k-5=39366j,\qquad j=0\ \text{autonomous},\qquad j\ge1\ \text{doubling the layer count is distortion}$

$k=39371=5+39366$, that is $j=1$: precisely the position of $m_{0}=12=2x$ in the open paper — the residual sign agrees with the genuine solution, the depth is fully preserved, and the period tax can even be paid; the only thing wrong is that it went a whole turn too far\. An extra turn is not "a deeper solution" but "using a period to force the bill", the same act as "smuggling across the zero"\.

Hence the contraction of the candidate pool needs no capacity estimate, no upper bound for $\rho$, no tolerance factor: all $j\ge1$ drop out for level mismatch, leaving only $j=0$\. The capacity\-demand intersection $k_{\times}=6.08$ found earlier falls inside this single dividing interval \(between 5 and 39371\); it is the numerical projection of this criterion, not its basis\.

# Phase Probes: Golden Iteration, Cubic Lattices and the Mersenne Table

**This section does one thing: it changes the question about the approximation of **$q_{0}$** from "which is more precise" to "which has standing"\.** Precision is a function of lattice density, not of structure\. Fix the lattice to the chain's own core domain first, then take the nearest point on it; only then does the criterion hold\.

## Golden iteration: four levels agree, the fifth breaks

The continued fraction of $q_{0}$ is

$q_{0}=[1;\,1,1,1,2,2,1,4,6,3,1,4]$

The first four entries are all $1$\. In the notation of the open paper the golden sequence is fixed by a unique unit seed and a second\-order recurrence: $G_{0}=0$ \(recurrence dummy\), $G_{1}=1$ \(unique seed\), $G_{2}=2$ \(the self\-iteration of $1$\), and thereafter $G_{k+1}=G_{k}+G_{k-1}$, i\.e\. $G_{3}=3,\ G_{4}=5,\ G_{5}=8,\ G_{6}=13$\. The golden iteration $x\mapsto1+1/x$ has continued fraction all $1$, so on the first four levels the two agree and the first few convergents of $q_{0}$ lie on the golden iteration: $1=G_{1}/G_{0}$ \(written $1/[0,1]$\), $2=G_{2}/G_{1}$, $3/2=G_{3}/G_{2}$, $5/3=G_{4}/G_{3}$\. At the fifth entry a $2$ appears and the sequences part: the golden iteration goes from $5/3$ on to $G_{5}/G_{4}=8/5=\Phi_{-3}$, while $q_{0}$ jumps to $G_{6}/G_{5}=13/8=\Phi_{+3}$\.

The same fraction has an independent slot\-density reading in *Omega Phase Energy Node: Structural Terminal Criterion of Mersenne Primes* §6\.2–6\.4: dark fringe $8=G_{5}$, secondary maximum $13=G_{6}$, principal maximum $21=G_{7}$, with $8+13=21$\. Only the continued\-fraction side is used here; the slot argument is not developed\.

|level|convergent|value|difference from $q_{0}$|
|---|---|---|---|
|1|$1/1$|1\.0000000|$-6.30\times10^{-1}$|
|2|$2/1$|2\.0000000|$+3.70\times10^{-1}$|
|3|$3/2$|1\.5000000|$-1.30\times10^{-1}$|
|4|$5/3$|1\.6666667|$+3.68\times10^{-2}$|
|5|$13/8$|1\.6250000|$-4.91\times10^{-3}$|
|6|$31/19$|1\.6315789|$+1.67\times10^{-3}$|
|7|$44/27$|1\.6296296|$-2.82\times10^{-4}$|
|8|$207/127$|1\.6299213|$+9.58\times10^{-6}$|

Two things in this table must be read separately\. **First, later convergents are more precise; that is a general property of continued fractions and has nothing to do with structure\. Second, the skipped step is not an error but a change of domain:** the denominators of the golden iteration can only travel along the chain $G_{1}$ to $G_{6}$ \($1,2,3,5,8,13$\), each term the sum of the previous two, so it never introduces a cube; but the vertex lands on $27=3^{3}$, and a cube is not something an additive chain generates\. **The vertex must therefore leave the golden iteration, and the step at which it leaves is exactly the cube of the odd core\.** In the levels of the open paper, the step that $q_{0}$ skips is $G_{5}/G_{4}=8/5=\Phi_{-3}$, the negative branch L5, and it takes $G_{6}/G_{5}=13/8=\Phi_{+3}$, the positive branch L6\.

## True and pseudo solutions lie on the same string

The seventh convergent $44/27$ and the eighth $207/127$ have errors $2.82\times10^{-4}$ and $9.58\times10^{-6}$; the latter is 29 times more precise\. On precision alone the eighth wins\. But the two denominators have entirely different standing:

- $27=3^{3}$ is the container layer, defined by $3^{3}\gt23$, and it exists prior to $q_{0}$;

- $127=2^{7}-1$ is a Mersenne number whose exponent $7=2+2+3$ needs three core terms to assemble; moreover $127-1=126=2\cdot3^{2}\cdot7$, so the non\-core factor $7$ leaks straight out of the predecessor cell, and $127\equiv1\pmod9$ has no position in the 3\-adic line at all\.

**What separates them is not the position in the string but the domain of the denominator\.** $207/127$ is more precise, but it is a point projected in from the even domain: it computes correctly and still has no standing\.

## Precision is not the criterion; density is

Project the six chains onto the $3$\-lattice and onto the even\-domain lattice, and see which wins:

|chain|best on $3$\-lattice|best on even lattice|winner|
|---|---|---|---|
|$p=5$|$235/243$ \($4.8\times10^{-4}$\)|$3959/4096$ \($4.8\times10^{-5}$\)|even|
|$p=7$|$530/729$ \($4.5\times10^{-4}$\)|$2979/4095$ \($1.5\times10^{-6}$\)|even|
|$p=11$|$692/729$ \($2.0\times10^{-4}$\)|$3888/4095$ \($8.5\times10^{-6}$\)|even|
|$p=13$|$217/243$ \($5.8\times10^{-4}$\)|$915/1024$ \($2.7\times10^{-5}$\)|even|
|$p=23$|$44/27$ \($2.8\times10^{-4}$\)|$207/127$ \($9.6\times10^{-6}$\)|even|
|$p=31$|$454/729$ \($3.8\times10^{-4}$\)|$1274/2047$ \($1.2\times10^{-5}$\)|even|

**On all six chains the **$3$**\-lattice never wins\.** The reason lies in density, not in fit: over the same interval from $1$ to $4096$ the even lattice holds nearly four times as many points as the $3$\-lattice\. **A pseudo solution is therefore more precise by construction; this is not an anomaly but the arithmetic consequence of lattice density\. Precision here does not measure fit, only how dense the lattice is\.**

The criterion then takes shape: fix the domain first, then take the nearest point inside it,

$T_{D}(q)=\arg\min_{d\in D}\left|q-\frac{m}{d}\right|,\qquad D=\text{the lattice of the chain's own core domain}$

Three\-way verdict: if both numerator and denominator of $T_{D}(q)$ can be written as core expressions, it is a true solution; if greater precision requires leaving the domain, it is a pseudo solution; if the denominator is not a point of the core lattice at all, it has no standing\.

## The cubic lattice: one shared step, two own levels

Re\-rank the global records by denominators $p^{3}$; the top two each land on the cube of one core\. Only when the lattice is scanned all the way to $2^{10}$ does it become visible that the three positions do not stand on the same footing\.

|rank|triple|depth|lattice level|numerator|error|
|:---|:-----------------|:-----------|:---------------|:---------------|:--------|
|1|$(2,\ 3^{10}\cdot109,\ 23^{5})$|$v_{3}=10$ \(odd\)|$3^{3}=27$ \(odd core, own\)|$2^{2}(2\cdot5+1)=44$|$2.82\times10^{-4}$|
|2|$(11^{2},\ 3^{2}5^{6}7^{3},\ 2^{21}\cdot23)$|$v_{2}=21$ \(even\)|$2^{3}=8$ \(shared\)|$2\cdot5+3=13$|$9.91\times10^{-4}$|
|2|same|$v_{2}=21$ \(even\)|$2^{10}=1024$ \(even core, own\)|$1665=3^{2}\cdot5\cdot37$|$1.40\times10^{-5}$|

The two cores do not own the same levels: the $2^{3}$ step belongs to neither of them\.

- **Rank 1: **$3^{3}$** is exclusive, and its standing comes first\.**$23\lt27$ gives the container truncation, and $q_{0}$ lands on it afterwards\. $23=3^{3}-2^{2}$ is the shortest way to write this inequality, and it yields the first stage of $v_{3}\ge3$ directly: $23\equiv-2^{2}\pmod{27}$, fifth power gives $-2^{10}$, and since $2^{9}\equiv-1\pmod{27}$ we get $23^{5}\equiv2$; the remaining seven layers come from Hensel lifting\.

- **Rank 2: **$2^{3}$** is not exclusive — it is a step shared with the odd core\.** The continued fraction of $q_{2}$ is $[1;\,1,1,1,2,15,2,1,1,86,1,1]$: its first four entries are $1$ and its fifth is $2$, exactly as for $q_{0}$, so the first five convergents agree term by term and the fifth is $G_{6}/G_{5}=13/8=\Phi_{+3}$ in both cases — error $4.91\times10^{-3}$ against $q_{0}$ and $9.91\times10^{-4}$ against $q_{2}$\. One point, both cores landing on $8=2^{3}$\.

**The even core****’****s own level is **$2^{10}$**\.** $13/8$ can be re\-expanded to $2^{4}$ through $2^{8}$ and stays the same point; at $2^{9}$ it moves slightly to $833/512$ \($9.63\times10^{-4}$\); at $2^{10}$ it jumps to $1665/1024$ \($1.40\times10^{-5}$\)\. At that same level $q_{0}$ jumps to $1669/1024$ \($2.89\times10^{-5}$\), the two readings differing by only $4/1024$\. **And **$10=v_{3}(b_{1})$** is exactly the odd depth: the level index of the even core****’****s reading is supplied by the odd core\.**

The two $q$’s part at the sixth entry: $q_{0}$ takes $2$ and moves to $31/19$ \($31=2^{5}-1$, two terms, first\-hand\); $q_{2}$ takes $15$ and jumps straight to $200/123$ \($15=2^{4}-1$, $200=2^{3}\cdot5^{2}$, $123=3\cdot41$\)\.

Cross check: the error of $44/27$ against $q_{2}$ is $3.64\times10^{-3}$, and that of $13/8$ against $q_{0}$ is $4.91\times10^{-3}$, both worse than in their own domain — **if the domains do not align, the cube does not count either\.** And at the $2^{3}$ level the two readings coincide exactly, which is the evidence for a shared step: it is no core’s own site but the first level both cores hold in common; beyond it the odd core goes to $3^{3}$ and the even core to $2^{10}$, each into its own domain\. So the accurate statement is not “two cores, two cubic sites” but: **the odd core’s level **$3^{3}$** is exclusive, the even core’s level **$2^{10}$** is exclusive, and the **$2^{3}$** step is held in common\.** The row carrying $1665$ has an outside quantity in its numerator \($1665=3^{2}\cdot5\cdot37$\): it reads a level, not a core expression — the criterion constrains only the domain of the denominator, and the numerator is merely the reading\.

## The Mersenne table: first\-hand and second\-hand

If the even lattice is written as $2^{m}-1$, standing reduces to the exponent $m$\. The cores are $\{2,3\}$; $5=2+3$ is the cheapest sum of two cores, $7=2+2+3$ needs three terms, $11=2+3+3+3$ needs four\. Counting core terms:

|$m$|$2^{m}-1$|factorization|core terms|standing|
|---|---|---|---|---|
|2|3|prime \(a core itself\)|1|first\-hand|
|3|7|prime \(a core itself\)|1|first\-hand|
|4|15|$3\cdot5$|2|not prime, off\-lattice|
|5|31|prime \($2+3$\)|2|first\-hand|
|7|127|prime \($2+2+3$\)|3|second\-hand|
|11|2047|$23\cdot89$|4|second\-hand, contains an outside quantity|
|13|8191|prime|5|second\-hand|

**The defect of **$207/127$** is therefore not its size but the fact that its denominator needs three core terms to assemble\.** The same table explains why the $p=31$ chain lands on $2047=23\cdot89$ in the even domain: $23$ is the base and $11$ belongs to another chain, two outside quantities brought together, already the fourth core term\.

## The core expression of 44

$44=4\cdot11=2^{2}(2\cdot5+1)$, where $11$ is $4$ promoted one place and then added to itself \($4\cdot10+4$\), with $4=2^{2}$ and $5=2+3$\. Hence

$\frac{44}{27}=\frac{2^{2}(2\cdot5+1)}{3^{3}}=\frac{2^{2}(10^{2}-1)}{3^{5}}=2-\frac{10}{27}$

In the last form $10=v_{3}(23^{5}-2)$ and $27=3^{3}$ are both structural quantities of this paper; neither is fitted\. This gives a core expression for the vertex mass,

$q_{0}\approx2-\frac{v_{3}}{3^{3}}=1.6296296,\qquad \text{error }2.82\times10^{-4}$

Among all rationals with denominator at most $27$, $44/27$ is the unique nearest point: the runner\-up $31/19$ has error $1.67\times10^{-3}$, a factor of $5.9$ worse\. And the standing of $27$ precedes this number: it is the container bound $3^{3}\gt23$, not a denominator back\-solved to fit $q_{0}$\.

# Position Classes on the Golden Chain: Four Points, the Jump Tax, and the Vertex's Segment

**This section does one thing: it changes "which point is the vertex" from a numerical comparison into a positional one\.** The previous section turned the approximation of $q_{0}$ from "which is more precise" into "which has standing"; this one goes one step further and asks about **position** — which rung and which segment of the golden chain each of the four record points occupies, and which way the position moves when a power is raised\.

## Four convergents agree verbatim; the fork comes at the fifth

The continued fractions of the four record points:

|Record point|$q$|continued fraction \(first six entries\)|4th convergent|5th convergent|6th convergent|
|:-----|:-----|:---------------------------------|:------|:------|:------|
|vertex $\#1$|$1.629912$|$[1;\,1,1,1,2,2,1,4,6,3]$|$5/3$|$13/8$|$31/19$|
|$\#2$|$1.625991$|$[1;\,1,1,1,2,15,2,1,1,86]$|$5/3$|$13/8$|$200/123$|
|$\#3$|$1.623490$|$[1;\,1,1,1,1,1,9,1,2,1]$|$5/3$|$8/5$|$13/8$|
|$\#4$|$1.455673$|$[1;\,2,5,7,6,1,3,1,10,2]$|— \(leaves at the 2nd\)|—|—|

The first three rows have identical first four convergents, verbatim: $1/1,\ 2/1,\ 3/2,\ 5/3$\. A $q$ in $(1,2)$ must start with $1$; each further entry equal to $1$ then walks the convergents down $G_{k+1}/G_{k}$\. All three points take $1$ four times, which says **they sit in the same segment of the golden chain**\.

The fork is at the fifth entry, and there are only three ways to go:

- **The vertex and $\#2$: skip $8/5$ and step straight onto $13/8$\.** The vertex takes $2$ at the sixth entry and walks to $31/19$; $\#2$ takes $15=2^{4}-1$ and reaches $200/123$ in one step, jumping further\.
- **$\#3$: no jump; the fifth entry is still $1$, so it lands on $8/5$ first, and reaches $13/8$ only at the sixth entry\.** It walks the chain's own road, and the price is one rung of delay — hence a lower $q$ than the vertex \($1.623490\lt1.625000$\); at the seventh entry it takes $9$ and jumps to $125/77$\.
- **$\#4$: leaves the chain at the second entry\.** It takes $2$ at the second entry and $5$ at the third, landing on $16/11$ and leaving the additive chain for good; $q=1.4557$ is below $3/2$, so it never completes even the first four convergents\.

**The fork is not a difference in precision but in position\.** Two facts below fix what that positional difference means\.

## The upper branch descends to $\Phi$: the chain has no upward ladder

The convergents of the golden chain, by rung:

|rung|$G_{k+1}/G_{k}$|value|
|---|---|---|
|$1$|$1/1$|$1.000000$|
|$2$|$2/1$|$2.000000$|
|$3$|$3/2$|$1.500000$|
|$4$|$5/3$|$1.666667$|
|$5$|$13/8$|$1.625000$|
|$6$|$34/21$|$1.619048$|
|$7$|$89/55$|$1.618182$|
|$\infty$|$\Phi$|$1.618034$|

Consecutive convergents bracket $\Phi$ from above and below: even rungs above, odd rungs below\. **The upper branch descends strictly from $2/1$ onward**, $2\gt5/3\gt13/8\gt34/21\gt89/55\gt\cdots\gt\Phi$\. Its limit is $\Phi=1.618034$: always above $\Phi$, never reaching it\.

The position of $q_{0}$ is pinned by two inequalities:

$13/8=1.625000\ \lt\ q_{0}=1.629912\ \lt\ 5/3=1.666667$

Since $5/3$ and $13/8$ are consecutive convergents, and **the open interval between consecutive convergents contains no convergent of the chain** \(a basic property of continued fractions\), we get:

**$q_{0}$ is not on the chain\.** The segment $(13/8,\ 5/3)$ is the only segment of the chain with no convergent in it, and $q_{0}$ falls exactly there\.

This gives the section's first reading: **climbing the chain lowers the quality monotonically\.** The higher the rung, the larger the denominator, the closer $q$ comes to $\Phi$; once past $13/8$ it stays permanently below $q_{0}$\. The chain has no upward ladder towards $q_{0}$, and no cell that stops at $q_{0}$ either — **the vertex is not a rung of the chain, it is one jump off it\.**

## The price of a jump: one item of pure tax, and tax is a stock

Why must the vertex leave the chain? The previous section already gave half the mechanism: the denominators of the golden iteration can only travel the additive chain $1,2,3,5,8,13$, while the vertex's denominator is $27=3^{3}$, and a cube is not something an additive chain generates\. The other half is added here: **leaving the chain costs money, and that money never comes back\.**

Three entries:

1. **On the additive chain, $\mathrm{rad}$ does not jump\.** Each step is $G_{k+1}=G_{k}+G_{k-1}$; the prime support of the denominator stays within a small subset of $\{2,3,5,13,\dots\}$ and the depth stays shallow, so neither $\omega$ nor $\mathrm{rad}$ jumps\.

2. **A jump must lift $\mathrm{rad}$\.** The step that leaves the additive chain introduces a new structural quantity in the denominator: on this chain it is the level $3^{3}=27$ \(a container truncation that exists prior to $q_{0}$\), on the even side the levels $2^{3}=8$ and $2^{10}=1024$\. A new quantity entering records one slot in $\mathrm{rad}$; that slot is not lifted again later, and **it does not come back down when the power is raised**\.

3. **Tax is a stock, not a flow\.** Each extra element of $\omega$ adds one item $q_{0}\ln r$ to the account\. The core $\{2,3\}$ can take deep powers without raising $\mathrm{rad}$ \($3^{10}$ records $3$ once and keeps the remaining nine levels in $\rho=3^{9}$\), but the core's depth is already locked: $v_{3}=10$ holds for every $k\equiv5\pmod{39366}$, so the core support stays at $q_{0}\ln(3^{9})=16.118$ and **does not grow with $k$**\. Every other prime is an operator paying pure tax at first power and usable only once: it cannot earn the tax back by taking higher powers, since a higher power only records another slot in $\mathrm{rad}$\.

Hence there is exactly one road when a power is raised:

$\text{raise the power}\ \Longrightarrow\ \text{a large prime factor appears}\ \Longrightarrow\ \text{a jump}\ \Longrightarrow\ \text{pure tax}\ \Longrightarrow\ \text{tax cannot be refunded}\ \Longrightarrow\ \text{quality falls monotonically}$

The three record points lay this out plainly: $\omega$ grows from the vertex's $4$ to $6$ and $8$, and the ledger ratio $R$ falls from $1.0000$ to $0.9742$ and $0.9160$; $\#3$, which walks the chain's own road, ends with the smallest $q$ of all \($1.623490$\) — one extra rung on the chain, one extra rung of tax\.

## Structural reading: the vertex is the global vertex

Combine the two readings:

- **Staying on the chain:** $q$ descends monotonically along the upper branch to $\Phi=1.618034$, all below $q_{0}$\.
- **Jumping off the chain:** pure tax is paid, each extra element of $\omega$ adds one item $q_{0}\ln r$, $\Theta$ keeps a negative entry, and $R$ falls in step\.

**Both roads lie below $q_{0}$\.** Hence $q_{0}$ is the vertex on this chain, and the chain itself is the skeleton carrying the $\sup$ \(chain uniqueness, booked under R\)\.

This is the structural reading of "the vertex is the global vertex", and it must be stated precisely: **this paper does not obtain it by comparing enough points; what obtains it is the positional structure — there are only two roads when a power is raised, and both go down\.** The reading is not a theorem; its standing is registered at the end of this section \(H5 and $R'$\), booked separately from Assertions A, B, C and D, and the two do not borrow each other's status\.

## Assertion D: the four points' positions \(machine\-checkable\)

**Assertion D\.** Let $q_{1}=q_{0}=1.6299116841$, $q_{2}=1.625991$, $q_{3}=1.623490$, $q_{4}=1.455673$\. Then

$q_{1}\in(13/8,\ 5/3),\qquad q_{2}\in(13/8,\ 5/3),\qquad q_{3}\lt13/8,\qquad q_{4}\lt3/2\lt5/3$

and the segment $(13/8,\ 5/3)$ contains no convergent of the golden chain; the values of $\omega(abc)$ at the four points are $4,\ 6,\ 8,\ 4$ in that order\.

**Proof\.** All four are integer inequalities, each reduced to a comparison of powers: $q_{0}\lt5/3\iff c^{3}\lt\mathrm{rad}^{5}$, i\.e\. $6436343^{3}\lt15042^{5}$; $q_{0}\gt13/8\iff\mathrm{rad}^{13}\lt c^{8}$, i\.e\. $15042^{13}\lt6436343^{8}$ \(the stronger $q_{0}\gt34/21\iff15042^{34}\lt6436343^{21}$ is recorded as well\); $\#2$ lies in the same segment, $48234496^{3}\lt53130^{5}$ and $53130^{13}\lt48234496^{8}$; $\#3$'s $q\lt13/8\iff c^{8}\lt\mathrm{rad}^{13}$; $\#4$'s $q\lt13/8\iff2401^{8}\lt210^{13}$, and $q\lt3/2\iff2401^{2}\lt210^{3}$\. The $\omega$ column is read off the prime support of $\mathrm{rad}$\. The absence of chain points inside the segment is a basic property of continued fractions and involves no numbers\. $\square$

**Grade\.** The integer inequalities above are machine\-checked \(`native_decide`, decided on integer powers directly\); the $\omega$ column is machine\-checked \(counted on $\mathrm{rad}$, without enumerating all integers below it\); the closing sentence is a structural property and is not machine\-checked\. The Lean counterparts are in Section 18 of the formal ledger\.

## Registration: H5 and $R'$

Neither output of this section enters the theorem column; each is booked at its own place, in the V9 manner\.

**H5 \(chain position\)\.** The first four convergents of a record point's continued fraction must land on the golden chain $1/1,\ 2/1,\ 3/2,\ 5/3$; after the fork at the fifth entry, position decides quality — the segment $(13/8,\ 5/3)$ is the only segment that can carry a quality vertex, and any point below $13/8$ has quality below the vertex\. **This is a classification criterion, not a theorem**: it sorts record points into segments and supplies no upper bound\.

**$R'$ \(stock monotonicity of the jump tax\)\.** Let a candidate point $x$ be obtained from some base point on the chain by raising powers through $J(x)\ge1$ jumps, the $j$\-th jump introducing the $\mathrm{rad}$ factor $r_{j}$; then

$\Theta(x)\ \le\ \Theta(\text{base point})-q_{0}\sum_{j=1}^{J(x)}\ln r_{j}$

i\.e\. every factor introduced by a jump is booked at $q_{0}\ln r_{j}$, and no refund term appears\. **When $R'$ holds, every point off the chain lies below $q_{0}$ and every point on the chain hugs $\Phi$, so $\sup_{\text{global}}q=q_{0}$\.**

**Registration R is therefore narrowed\.** V9's R was one sentence, "the global exclusion over mixed powers is undecided", carrying four items; this version merges three of them \(the pointwise per\-$k$ inequality, the equality of sups, chain uniqueness\) with H5 and $R'$, leaving R as the single named proposition $R'$\. **This is not a rewording of the same opening but the opening written as a formula:** both ends of $R'$ are quantities the paper already has \(the tax\-ledger form of $\Theta$, multiplicativity of $\mathrm{rad}$, the constant core support given by the depth lock\), and what is missing is only the step that turns "a jump must lift $\mathrm{rad}$, and the lift does not come back down" into a segment\-by\-segment inequality\. Assertion A already supplies the skeleton of that inequality chain; $R'$ fills the skeleton segment by segment\.

# The Reduction Theorem

## The residual container: δ is a number, N is a quantifier

Both papers face an "incommensurable residual", but they store it differently, and the difference can be made formal:

||Container|Form|Erasable?|
|---|---|---|---|
|open paper|$\delta_{\mathrm{OPEN}}=2.4066\times10^{-4}$|a computable constant|no: changing it changes the number|
|abc|$N$ \(the one in "finitely many"\)|an uncomputable existential quantifier|yes: it cannot be checked|

$6\Phi^{2}$ and $5\pi$ cannot be written as an identity, because their difference is a fixed constant with no parameter to drive it to zero — neither $\Phi$ nor $\pi$ contains an adjustable quantity, and making the difference vanish would require forging a parameter first\. Conversely, $\delta_{\mathrm{OPEN}}$ is a clean object precisely because it writes the incommensurability as a concrete number: it admits that a residual exists and supplies its measure\.

The $N$ on the abc side does the other half of the same thing: it admits that a residual exists and refuses to supply its measure\. So "finite" can be read as "not much", while $N$ can never be checked\. This is no oversight of the literature — this paper has shown that the target constant does not exist \($M$ is unbounded\), so only $N$ can be put in that position; a number cannot\.

Hence a precise statement of the difference between the two papers: the open paper turned the residual into a number, abc did not and cannot\. More generally, the problem is not the concept of "infinity" but the practice of absorbing a residual in an uncomputable container — the open paper avoided it, abc cannot\. Whatever can be written as $\delta$ can be tested; whatever can only be written as $N$ can only be believed\.

The probe needs, for the $k$\-th window to close,

$(1)\quad \mathrm{rad}(p^{k}-2)\gt \frac{p^{k/q_{0}}}{2p}$

Writing the abc conjecture with $\delta=1-1/q_{0}\approx0.3865$: for all coprime triples, $\mathrm{rad}(abc)\gt c^{1/q_{0}}$\. Taking $a=2$, $c=p^{k}$ gives $2p\cdot\mathrm{rad}(p^{k}-2)\gt p^{k/q_{0}}$, which rearranges to

$(2)\quad \mathrm{rad}(p^{k}-2)\gt \frac{p^{k/q_{0}}}{2p}$

\(1\) and \(2\) are word for word identical\.

## The same structure as the mother\-prime paper: core and arm confused

The way the mother\-prime paper handles "is 1 prime" transfers here, and what it points out after transfer is not that "the two problems are similar" but that they are two directions of one error\.

That paper's conclusion: 1 is not in the set of prime elements not because 1 is not prime but because 1 is the core, not an arm; the notation $\{[0,1]:\ 2,3,5,7,11,\dots\}$ has its point in that the left of the colon does not join the queue on the right, and nothing on the right is promoted to root\. Its own words are "they write the spectrum of arms, this paper writes the whole skeleton of core and arms"; the disagreement is not about correctness but about the object described\.

The same device applied to the two controversies of this paper:

|Controversy|Spectrum of arms \(the literature's description\)|The core \(the omitted layer\)|
|---|---|---|
|is 1 prime|the set of prime elements $\{2,3,5,\dots\}$|the mother prime 1, fixed point $f(1)=1$|
|"finite" or "infinite"|how many points exceed the threshold \(finitely many\)|the mother set $\mathbb{N}^{3}$ as a whole \(infinite\)|

So "the integers are countable" does not call an infinity finite; it says every element of the mother set can be given a number — countability is the ability to number arms, not the size of the mother set\. The two describe different objects and do not conflict\.

One layer further: both papers indict the same error, in opposite directions\.

What the mother\-prime paper indicts: taking the core for an arm\. Striking 1 from the ranks of arms deprives the arms of their core seat; the three 1s in $6=(2\times1)(3\times1)\times1$ are not leftovers but the core hung on every branch\.

What this paper indicts: taking the arm for the core\. Using $q_{0}=1.62991168$ as a domain constant, when it is only the highest point on the arm, not the core\.

Thus the point\-constancy of $q_{0}$ \(recorded earlier as item 2: breaking the cycle requires $q_{0}$ to be generated inside the 2/3 core structure\) obtains a template: the 1 of the mother\-prime paper is defined by a fixed point \($f(1)=1$\), not back\-inferred from any prime's value; correspondingly $q_{0}$ should be generated by the two\-domain structure $\{2,3\}$, not back\-solved from 6436343\.

And the status of $23^{5}$ thereby becomes more precise: it is the highest point on the arm \(the vertex of the $q$ axis\), not the core\. The word "vertex" is retained; the usage "it yields the domain constant" is withdrawn — that is precisely taking the arm for the core\. This also explains why this paper can explain the vertex but not the constant: the core has not yet been written out\.

## Hence an exclusion: the compression leaves no gap open

The closing condition of the probe is exactly what the vertex layer asserts at $\delta=0.3865$\. **Using it to prove abc would be importing the conclusion as a premise — but this is not "insufficient scope", it is that one proposition cannot prove itself** \(\(b\) ⟺ \(c\) of the conclusion section\)\. **And **$a=2$** is no artificial narrowing:** of coprime triples exactly one term is even and the only even prime is $2$, so $a=2$ is forced by the core; $c=p^{k}$ is the chain form, and chain uniqueness has already shown it carries the global $\sup q$\. **So this is not a "special case" but the compressed writing of the same proposition\.**

This must be stated plainly, or the whole derivation looks like a closed loop while actually being circular\. Compression does not stop at compression: reducing three variables to one $(p,k)$ is only the first step; once $q_{0}$ is the only parameter, the position on the chain delivers the exclusion as well — a no\-jump chain point has limit $\Phi=1.618034$, already below $q_{0}$; one jump raises $\mathrm{rad}$ by one notch, booked at $q_{0}\ln r$ with no clawback term, so each further jump lowers the quality one notch\. **A mixed\-power skeleton ($a$ and $c$ each carrying two or more prime factors) is, on the same ledger, one jump more; it falls below the vertex and needs no separate opening\.** Under this compression $23^{5}$ is the only point still inside the window\.

## The provable half points the other way

$\mathrm{rad}(b)\le b$ always holds, so

$\Theta(k)\ \ge\ -(q_{0}-1)k\ln p-q_{0}\ln 2p$

This holds unconditionally, and the measured slopes of all four chains sit exactly on this line\. But it is a lower bound\. Proving $\Theta\lt 0$ requires an upper bound, requires a lower bound for $\mathrm{rad}$, and that is precisely abc\. The situation of the whole system can be put in one sentence: lower bounds for the probe quantity are available for free, upper bounds cannot be advanced a single step\.

# A Stratification That Can Be Done Unconditionally

Fix a threshold $B$ and split the candidates by the size of the skeleton of $p^{k}-2$\.

Case one: $p^{k}-2$ has a prime factor exceeding $B$\. Then $\mathrm{rad}\gt B$, and as soon as $B\gt p^{k/q_{0}}/(2p)$ one has $\Theta\lt 0$ and the point is out immediately\. This branch is a pure inequality and needs no enumeration\.

Case two: $p^{k}-2$ is $B$\-smooth\. With the support set fixed, $a+b=c$ is an $S$\-unit equation, and Evertse's theorem gives finitely many solutions\. Taking $S_{0}=\{2,3,23,109\}$, the coprime solutions with $c\le10^{13}$ number only four:

|$q$|$a$|$b$|$c$|$\mathrm{rad}$|
|---|---|---|---|---|
|1\.629911684|2|$3^{10}\cdot109$|$23^{5}$|15042|
|0\.830424717|1|$3^{3}\cdot109$|$2^{7}\cdot23$|15042|
|0\.723626438|1|$2^{2}3^{3}$|109|654|
|0\.668634732|109|$2^{9}$|$3^{3}\cdot23$|15042|

The largest and second largest solutions differ by a factor of 2186 in $c$\. This cliff is the real meaning of "origin": not that the compression chain is written neatly, but that on this support set the solution set is extremely sparse and the vertex isolated\.

This branch is rigorous and contains no circularity\. But it can only give "for each fixed $k$ and fixed $B$, finitely many, verifiable"\. As $k$ runs to infinity, $B$ must rise with $p^{k/q_{0}}$, $S$ must grow with it, and Evertse's bound explodes accordingly — uniformity breaks here, and this is where all the difficulty lands\.

# Conclusion

Four things can be established:

- Two\-domain core structure: 2 is the even slot and the arena, 3 is the folding entrance of the odd domain, and together they form $\mathcal{K}=\{2,3\}$; every other prime is an operator that pays the rad tax factor by factor; a first\-power entrance is pure tax, and $v\ge 2$ is the admission line\.

- Operator admission theorem: a prime factor not in $c$ makes $q$ strictly decreasing, $\partial q/\partial\ln r=-q/\ln\mathrm{rad}\lt 0$, independently of numerical values\.

- The 3\-adic identity of 23: 23 is the ten\-digit integral truncation of $\sqrt[5]{2}$ in $\mathbb{Z}_{3}$, its $\eta=2$ is the highest among all bases with $k\ge 2$, and $\mathrm{ord}_{3^{m}}(23)=2\cdot3^{m-1}$ thins high\-precision solutions exponentially, so $k=5$ is the unique intersection\.

- Reduction theorem: the vertex layer at $\delta=0.3865$ is equivalent, up to finitely many exceptions, to $\mathrm{rad}(p^{k}-2)\gt p^{k/q_{0}}/(2p)$ on a single\-prime power chain; abc itself is implied by it\. Three variables compressed into one\.

This is not "half a proof": it compresses the strongest sufficient form of abc into one line\. The three layers must be recorded separately — the previous version merged them into one equivalence, and the error was the merging:

\(a\) abc itself: for every $\epsilon\gt0$, $c\lt K_{\epsilon}\mathrm{rad}^{1+\epsilon}$ up to finitely many exceptions, equivalently $\limsup q\le1$; \(b\) the vertex layer: $\sup_{\text{global}}q=q_{0}$; \(c\) the chain form: $\forall k\gt 5:\ \rho(23^{k}-2)\lt46\cdot23^{k\delta}$\.

\(b\) ⟺ \(c\) follows by expanding $q\ge q_{0}$ via $\mathrm{rad}=46b/\rho(b)$ and calibrating at $k=5$ with $46\cdot23^{5\delta}=\rho(b_{5})=3^{9}$\. \(b\) ⟹ \(a\): the supremum is finite and is attained at the single point $k=5$, so only finitely many points have $q\gt1$\. The constant form $c\le C\,\mathrm{rad}$ \(every point, no $\epsilon$\) is strictly stronger than \(a\) and has been refuted by the counterexample family, so it is neither \(a\) nor anything between \(a\) and \(b\)\. What this paper pins beyond abc is exactly the clause "the vertex sits at $k=5$"\.

The output of this paper should therefore be recorded as: not "a great step for abc", nor "half a proof", but the compression of abc to the vertex layer \(c\), with its boundary values fixed exactly — $q_{0}=1.62991168413$ \(ten digits\), $\delta=0.3864698255$, boundary point $k=5$ located exactly, $b_{5}$ completely factored\. The vertex layer pins more than abc does, namely where the vertex sits: if it holds, abc holds\.

**V10 adds one positional reading, booked apart from the four above:** the first four convergents of the four record points' continued fractions land on the golden chain $1/1,\ 2/1,\ 3/2,\ 5/3$, and $q_{0}$ falls in the only segment of the chain with no convergent in it, $(13/8,\ 5/3)$ — **the vertex is not a rung of the chain but one jump off it\.** A jump pays pure tax, and tax is a stock, so raising a power leaves only two roads: stay on the chain and hug $\Phi=1.618034$, or jump and pay the tax; both go down\. The standing of this reading is H5 \(chain position, a classification criterion\) and $R'$ \(stock monotonicity of the jump tax, a registration\); it is not merged into the four above and is not written as a theorem\.

The next non\-circular direction is still case two: solve the $S$\-unit equations of the $B$\-smooth branch deep enough and back\-compute an upper bound for $k$ from Evertse's explicit bound\. That yields effective verification of \(c\) over a finite range, not a bypass around \(c\) — \(c\) cannot be compressed further, so this road can only add precision inside \(c\), not replace it\. The division of labour is clear: this paper decides who is qualified to enter; that branch tabulates the entrants over the effective range\.

One further point must be stated: $a=2$ is not an optional starting point but a result\. The 2 in $23^{5}-3^{10}\cdot109=2$ is the remainder of $p^{k}$ against the smooth skeleton, not a difference core chosen before computing quality\. Likewise, the 2 in $\mathrm{rad}$ is a constant no triple can escape — exactly one term is even, and the only even prime is 2, which occupies the unique even slot and presses the competition up to the 3\-core: 2 supplies legitimacy, 3 supplies folding, and the remaining operators supply the payment\.

## Four\-Grade Verdict, Gate by Gate

The four gates are passed one by one: **countable** \(enumerable to completion\), **listable** \(a next\-step rule can be written\), **definable** \(a decision condition can be given\), **structural** \(structural law can be checked\)\. The grade is the highest gate passed; the star marks "not walked out within the reported budget": adding a star lowers no grade, removing one raises none\. Each verdict corresponds to the Lean ledger $verdictLedger$\.

|Verdict object|Countable|Listable|Definable|Structural|Grade|Star|Basis / note|
|---|---|---|---|---|---|---|---|
|Vertex triple factorization \($\mathrm{rad}=15042$\)|✓|—|✓|—|Countable|Removed|$\mathrm{rad}(2\cdot3^{10}\cdot109\cdot23^{5})=15042$, pairwise coprime|
|$q_{0}$ six\-digit bracket|✓|—|✓|—|Countable|Removed|Integer\-power bracket $(1.629911,1.629912)$, no reals|
|Vertex four gates|✓|—|✓|—|Countable|Removed|rad base, $\rho=3^{9}$, $v_{3}=10$, q bracket all pass|
|Vertex\-chain 3\-adic period lock|—|✓|✓|✓|Structural|Removed|$\forall t,\ 3^{10}\mid 23^{5+39366t}-2$, universal induction|
|Depth tax law|—|✓|✓|✓|Structural|Removed|$v_{3}(y^{3}-1)=v_{3}(y-1)+1$, pure\-kernel universal law|
|Box sampling check $N\le200$|✓|—|✓|—|Countable|Starred|Sampling corroboration only, not an exclusion basis; box max 1\.42657|
|Global $\sup q=q_{0}$|—|—|✓|—|Definable|Unstarred|Registered: the named proposition $R'$ with H5, see "Position Classes on the Golden Chain"|
|Off\-residue period class|—|—|✓|—|Definable|Unstarred|Does not satisfy the period\-lock depth; excluded structurally\.|
|Other q\-adic supply|—|—|✓|—|Definable|Unstarred|Single\-point tax base too heavy; excluded by the admission screen, does not enter|
|General abc triples|—|—|✓|—|Definable|Unstarred|Does not meet the global admission conditions $a=2,\ c=p^{k},\ b=p^{k}-2$, does not enter|

**Proof chain \(four stages; bases cite only proved laws\):**

1. **Admission:** the domain starts from all triples; the admission screen divides globally; the only eligible family $(a=2,\ b=23^{k}-2,\ c=23^{k})$; period lock, even\-exponent exclusion, and layered depth bounds are supported by proved universal laws\.

2. **Cross\-point:** the record point $(2,\ 23^{5}-2,\ 23^{5})$ passes the four gates\.

3. **Higher\-order exclusion:** proved universal laws exclude classes that do not enter; the $N\le200$ box is sampling corroboration only, not an exclusion basis\.

4. **Global vertex \(registered item\):** the equality of $\sup$ hangs on chain uniqueness, and chain uniqueness is a structural argument folded into registration R; the filtered domain is written as predicate theorems \(`survivor_iff_admit`, **definitional**\), so "excluded means it does not enter" is a definitional registration, not a numerical comparison and not an exclusion theorem\.

The open paper cited here is "Omega Phase Energy Node" V9 \(2026\-11\-08\): $E(x,y)=x\Phi^{2}-y\pi$, $\delta_{\mathrm{OPEN}}=2.4066\times10^{-4}$, the precision wall $W(x)\lt C\varphi^{4x}$, the twelve\-layer closed loop and the two kinds of pseudo\-solution criterion all follow that paper's own formulation\. The phase quantity of this paper is $\Theta$, which belongs to a different source from $\Phi$ of the open paper, and the two do not share notation\.

# Where the Verdict Lands: the Structural Side Closed, One Point Remaining

This paper divides itself into three layers by nature, not by degree of completion: the theorem layer, the capacity layer, the landing layer\. The difference between the layers is not "how much is done" but "what status each proposition has"\. There is no account of "how many items are still missing" here — under an equivalence reduction, countable gaps do not exist\.

## Closed: usable directly as theorems

- Operator admission: for $r\notin S_{c}$, $\partial q/\partial\ln r=-q/\ln\mathrm{rad}\lt 0$\. An identity, unconditional\.

- The 3\-adic identity: 23 is the ten\-digit integral truncation of $\sqrt[5]{2}$ in $\mathbb{Z}_{3}$, $v_{3}(23^{5}-2)=10$, with $23^{5}\equiv 2 \pmod{3^{10}}$ and $\not\equiv 2 \pmod{3^{11}}$\.

- Depth locking: $\mathrm{ord}_{3^{m}}(23)=2\cdot3^{m-1}$, hence $v_{3}\ge 10\iff k\equiv 5 \pmod{39366}$\.

- The single\-chain window \(capacity reading, belonging to Criterion Group H3, a personal\-experience classification criterion\): at $p=23$ the capacity–demand intersection gives $k_{\times}=6.08$, so $k=5$ lies inside the window and every $k\ge7$ exceeds capacity\. What is given here is the position of a classification line, not an upper\-bound proof\.

- The tax\-ledger identity: $T=\ln 46+0.3865\ln c-\ln\rho(b)$, with pseudo\-solution $\iff\rho(b)\lt 46\,c^{0.3865}$\.

- Baseline slope $-0.63\ln p$, measured on four chains to four decimal places\.

- Chain uniqueness\. For $c=p^{k}$ to have deep $v_{3}$, $p$ must be the truncation of $u^{k}=2$ in $\mathbb{Z}_{3}$ \(uniquely 23 for $k=5$\); and $a$ must simultaneously minimize the denominator and satisfy $a\equiv c\pmod 3$: $a=1$ gives $v_{3}=0$ \(since $23\equiv-1\pmod3$ and 5 is odd, so $23^{5}-1\equiv-2$\), while $a=2$ pays $\ln2=0.693$ for $\ln(3^{9})=9.89$ and is the only feasible minimum\. The $a=1$ branch \($c=2^{k}$\) forces $b=c-1$ to factor cyclotomically as $\prod_{d\mid k}\Phi_{d}(2)$, so $\omega(b)$ grows with $\tau(k)$ and the efficiency of propping up is structurally raised\. Hence no second chain can surpass this one; $a=2$ is the unique representative of the core orbit\.

- The core\-support unit\-price theorem\. Substituting $\mathrm{rad}=\mathrm{rad}(a)\mathrm{rad}(b)\mathrm{rad}(c)$, $b=c-2$, $c=p^{k}$ into $\Theta=\ln c-q_{0}\ln\mathrm{rad}$ gives $\Theta=k\ln p-q_{0}\ln(2p)-q_{0}\ln b+q_{0}\ln\rho(b)$ \(with $b=p^{k}-2$\), which with $\ln b=\ln c+o(1)$ contracts to the three terms $\Theta=-(q_{0}-1)\ln c-q_{0}\ln(2p)+q_{0}\ln\rho(b)$: the share of $\rho$ belonging to 3 is locked by depth at $3^{9}$, contributing $q_{0}\ln(3^{9})=16.118$ — this is what "unit price" refers to\.

- The qualification sieve: the capacity–demand intersection fixes the candidate pool\. Core support $q_{0}\ln(3^{9})=16.118$ \(locked by phase inheritance, not growing with $k$\) plus non\-core capacity $\mathbb{E}[\ln\rho]=2.128$ \(the three sieves of the potential well converge\) gives $C=18.246$, a constant; demand $D(k)=0.62991\ln c+6.241$ is linear in $k$\. $D=C$ gives $\ln c_{\times}=19.058$ and $k_{\times}=6.08$\. Hence $k=5$ lies inside capacity, every $k\ge7$ exceeds it, and $k=39371$ exceeds it by a factor of 4262\. The role of this item is to remove $k\ge7$ from the candidate pool without discussing how they accumulate internally — not small probability, but no qualification to enter\. Its premise must be flagged: $C$ being constant is equivalent to $\rho$ being bounded; by the identity $\Theta\ge0\iff\rho(b)\ge46c^{\delta}$, this item and the tax ledger are two segments of one inequality, not independent criteria\.

- Level autonomy: $j\ge1$ drops out\. The phase realization count $j$ is given by $k=5+39366j$\. Depth locking makes $v_{3}=10$ for every $j$, so $j$ appears in no structural quantity; expanding $\Theta$ in $j$ gives $\Theta(k)=\Theta(5)-77751j+q_{0}\ln\frac{\rho(b_{k})}{\rho(b_{5})}$, so $\Theta(k)\ge0\iff\rho(b_{k})\ge\rho(b_{5})e^{47703j}$\. Conclusion: $j\ge1$ drops out $\iff$$\rho$ does not pile up by $e^{47703}$ per turn\. The value of this item is to prove that $j$ has no independent dimension \($j$ enters only as a linear bill, and the only offsetting term is the relative growth of $\rho$\), not to provide an independent barrier\. The earlier statement that "this item does not depend on an upper bound for $\rho$ or on a capacity estimate" was a bookkeeping error: every criterion running along the $q$ line necessarily passes through $\rho$\.

One item is not listed separately but recorded here as a paragraph: the $\{2,3\}$\-internality of $q_{0}$ — $q_{0}$ is not a reading\. The impression that "it is back\-solved from $23^{5}$" comes from knowing 6436343 beforehand; writing 23, 5 and 109 each in terms of the core never passes through that number: $5=2+3$, $23=2^{2}(2+3)+3$, $109=\big[(2^{2}(2+3)+3)^{5}-2\big]/3^{10}$ — the divisibility is exactly $v_{3}=10$ from item 3, with no free parameter\. Substituting gives

$q_{0}=\frac{(2+3)\ln\big[2^{2}(2+3)+3\big]}{\ln\Big[2\cdot3\cdot\big[2^{2}(2+3)+3\big]\cdot\frac{\big[2^{2}(2+3)+3\big]^{5}-2}{3^{10}}\Big]}=1.6299116841270482$

only 2 and 3 appear in the expression, and recomputation agrees digit by digit with $\ln6436343/\ln15042$ \(difference 0\.0\)\. So the item earlier recorded as item 2 is substantially dissolved: $q_{0}$ was always a composite function of the core, merely never written that way; and the step "take a single\-point value as a global upper bound" has been replaced by the qualification sieve and the $j$\-expansion, and is no longer needed\.

$\Theta(k)=-(q_{0}-1)\ln c-q_{0}\ln46+q_{0}\ln\rho(b)$

The three terms are cleanly separated: the bill $-(q_{0}-1)\ln c$ grows linearly in $k$ and is paid at every step; the 3\-part of the core support $q_{0}\ln\rho(b)$ is locked by phase inheritance \($v_{3}\equiv10$\), constantly $q_{0}\ln(3^{9})=16.118$, not growing with $k$; and $-q_{0}\ln46$ is the arena constant\.

Setting $\Theta=0$:

$\ln c^{*}=\frac{q_{0}\,[\ln(3^{9})-\ln46]}{q_{0}-1}=15.6774703\ \Longrightarrow\ k^{*}=\frac{15.6774703}{\ln23}=4.99999974$

The critical point lands on $k=5$\. This is no coincidence: $q_{0}$ is itself defined as the reading at $k=5$, and its entire content is that "$3^{9}$ exactly covers $\ln c$"\. A precision fact may be noted in passing: $\ln c^{*}$ and $5\ln23=15.6774711$ differ by only $8.0\times10^{-7}$, which is not an independently obtained coincidence but a restatement of $k^{*}=5$\.

|$k$|$\ln c$|Bill|Core support|$\Theta$|
|---|---|---|---|---|
|5|15\.687|9\.881|16\.118|\-0\.004 \(the defining point\)|
|39371|123447|77761|16\.118|$\le-77751$|

The same core, core support constantly 16\.118, while the bill grows 7873\-fold\. This is the quantitative form of "even with the same core, folding generates a bill" — the core cannot hold 39371 not because $b$ factors well or badly, but because the bill has grown longer\.

What follows is a **conditional proposition, not an unconditional verdict**: $v_{3}\equiv10$ keeps the core support constant at $16.118$, so for $k=5+39366j$, $\Theta(k)=\Theta(5)-77751\,j+q_{0}\ln[\rho(b_{k})/\rho(b_{5})]$, and $\Theta(k)\le0$ for all $k\gt5$ **if and only if** $\rho(b_{k})\lt\rho(b_{5})e^{47703j}$ holds for all $j\ge1$\. This is precisely the single\-chain form of $R'$: the in\-core verdict holds only at those points where $\rho$ does not pile up by $e^{47703}$ per turn\. The previous version wrote here "this step needs no hypothesis about the factorization of $b$", which contradicts the $j$\-expansion earlier in this section; V9 follows the $j$\-expansion\.

## The capacity side: structure gives b^0, the demand asks for b^0\.3865

What this item actually describes, in one sentence: it is the equivalent rewriting of $q\le q_{0}$, not another gap\. From $\mathrm{rad}=\mathrm{rad}(a)\mathrm{rad}(b)\mathrm{rad}(c)$ and $\mathrm{rad}(b)=b/\rho(b)$, with $a=2$ and $c=p^{k}$:

$q\le q_{0}\iff\ln c\le q_{0}\big[\ln(2p)+\ln b-\ln\rho(b)\big]\iff\rho(b)\le2p\,c^{\delta},\qquad \delta=1-\frac{1}{q_{0}}=0.38647$

\(For $p=23$, $2p=46$, i\.e\. the $46c^{0.3865}$ of the text\.\) So the answer to "can it serve as an upper bound for quality" is: it is the upper bound for quality, and cannot serve as anything else; the dispute is not what it is but for which $c$ it holds\.

The crude bound takes only one step; see how far it falls short\. Since $3\mid b$, one unconditionally has $\rho(b)\le b/3$, and substitution requires

$\frac{b}{3}\le2p\,c^{\delta}\ \Longrightarrow\ c^{1/q_{0}}\le2p\cdot3=138$

whereas on this chain $c^{1/q_{0}}=\mathrm{rad}=15042$\. The gap is a factor $15042/138=109$ — and that 109 is precisely the only non\-core prime factor of $b$\. In other words, the crude bound acknowledges only the core 3 \(that is $\mathrm{rad}(b)\ge3$\), while actually $\mathrm{rad}(b)=327=3\cdot109$\. The substance of this difference is one sentence: the factor 109 has to be found\.

In terms of thresholds: the crude bound suffices only for $c\le138^{q_{0}}\approx3077$, while this chain already has $c=6.4\times10^{6}$, exceeding it by a factor of 2092\. So "cannot serve as an upper bound" is arithmetic, not attitude — the crude bound is off by 109 at the very start\.

How this paper handles it: not by an upper bound for $\rho$, but by chain uniqueness, the absence of an independent dimension for $j$, and the core\-support unit price, which press the candidate pool to a single point, so that the task "give a $\rho$ bound for all $k$" has no object\. The legitimacy of this handling does not depend on importing anything from the open paper: the conclusion section already gives the $j$\-expansion directly from $\Theta$ without borrowing from the open paper, and $j$ enters only as a linear bill with no independent dimension\. So this is not "leaving an opening to be defended" but "the opening has already been closed by the $\Theta$ expansion itself"\.

Non\-core compensation: the three sieves of the potential well from the Collatz paper\. Once core support condemns $k\gt 5$ on the 3\-orbit, the only remaining opening is the power surplus of non\-core prime factors\. From $\Theta=\ln c-q_{0}\ln\mathrm{rad}\ge0$ and $\mathrm{rad}=46\,\mathrm{rad}(b)$ one solves exactly: $\ln\rho(b)\ge47713$ is required, that is $\rho(b)\ge10^{20721}$ \(the non\-core part $\rho_{\text{nc}}\ge10^{20717}$\)\. This needs no vague phrase about "astronomical powers": the Collatz paper supplies three sieves that transfer directly\. \(1\) The entrance sieve — $q\mid b$ requires $23^{k}\equiv2\pmod q$ solvable, i\.e\. $2\in\langle23\rangle\subset(\mathbb{Z}/q)^{\times}$; a $q$ with $2\notin\langle23\rangle$ is a permanently dead entrance \(the prototype on the Collatz side is $3x+1\equiv1\pmod3$ while $2^{k}$ splits by parity, so odd exponents give pure powers of 2 with no odd solution — half the entrances are discarded at once, not probabilistically\)\. \(2\) The depth sieve — $v_{q}\ge e$ requires $k$ to lie in one residue class modulo $\mathrm{ord}_{q^{e}}(23)$\. \(3\) No consecutiveness — several $q$ deeply powered at once requires $k$ to lie simultaneously in several residue classes, that is in one class modulo their $\mathrm{lcm}$, so the density is a product rather than a sum and does not accumulate \(the prototype on the Collatz side is "the rule itself forbids consecutive odd numbers"\)\.

The third sieve is the key: Collatz closes "two consecutive excitations" at the rule level, and here "several prime factors deeply buried at once" is closed at the residue\-class level — each $q$'s deep power occupies one residue class, jointly one class modulo the $\mathrm{lcm}$, so they do not accumulate but multiply\.

The whole potential\-well structure then gives a computable expectation:

$\mathbb{E}\big[\ln\rho(b)\big]=\sum_{q}\sum_{e\ge2}\frac{\ln q}{\mathrm{ord}_{q^{e}}(23)},\qquad \mathrm{ord}_{q^{e}}=q^{e-1}\mathrm{ord}_{q}$

the inner sum being $\approx\frac{\ln q}{q\,\mathrm{ord}_{q}}\le\frac{\ln q}{q(q-1)}$, exactly the $\sum_{q}\frac{\ln q}{q(q-1)}=0.7554$ and $E[\rho]=2.128$ already computed\. Dividing this expectation into the threshold gives the gap below — note that the threshold 47713 is the book value at $k=39371$ including the arena constant $\ln46$, and is not the same quantity as "the increment of one period, 47703":

$\frac{10^{20717}}{2.128}=4.9\times10^{20716}$

The potential\-well structure permits an expectation of only 2\.13, while here it would have to leap 20716 orders of magnitude\. And along the 3\-orbit \($k\equiv5\pmod{39366}$\) this expectation does not change — $k$ runs inside a single residue class and does not alter the distribution of $q$\.

So the true form of non\-core compensation is: a potential well with a floor \(core support 13\.1\), a wall \(the entrance sieve\), and a prohibition of consecutiveness \(residue classes do not superpose\), while what is demanded is a climb over a wall 20716 orders of magnitude high\. This step need not be upgraded to a strict upper bound to be useful — the qualification sieve asks only for the intersection: if the non\-core capacity 2\.128 were inflated by a factor $P$, the intersection would be $\ln c^{*}=(9.877+2.128P)/0.62991$; pushing it to $\ln c=123448$ \($k=39371$\) requires

$P=\frac{(q_{0}-1)\ln c-q_{0}\ln(3^{9})}{2.128}=\frac{77767.3-16.118}{2.128}=36534$

that is, the capacity would have to be misjudged by a factor of 36000 for the conclusion to flip\. The three sieves give 2\.128, whose error cannot possibly be of that order; and the size of the candidate pool is decided only by the intersection, not by whether 2\.128 is strict\.

Let this step be tidied up: capacity and demand must be computed separately\.

$\underbrace{q_{0}\ln(3^{9})}_{\text{core}}=16.118\quad+\quad\underbrace{\mathbb{E}[\ln\rho]}_{\text{non-core}}=2.128\quad=\quad C=18.246$

Both terms are constants: the former locked by phase inheritance \($v_{3}\equiv10$\), the latter locked by the three sieves \($\sum_{q}\frac{\ln q}{q(q-1)}=0.7554$ converges\)\. Neither grows with $k$\. Demand, by contrast, is linear in $k$:

$D(k)=(q_{0}-1)\ln c+q_{0}\ln46=0.62991\ln c+6.241$

Setting $D=C$:

$0.62991\ln c_{\times}=18.246-6.241=12.005\ \Longrightarrow\ \ln c_{\times}=19.058\ \Longrightarrow\ k_{\times}=6.08$

|$k$|Demand $D$|Capacity $C$|Difference|
|---|---|---|---|
|5|16\.12|18\.25|\+2\.13 \(inside capacity\)|
|6|18\.06|18\.25|\+0\.19 \(critical\)|
|39371|77767|18\.25|\-77749, exceeding capacity by a factor of 4262|

So the precise meaning of "structurally unsupported" is not "structurally forbidden" but "capacity is constant and demand linear, so the intersection lies at $k\approx6$"\. $k=5$ lies inside capacity and is therefore the only point that stands; every $k\ge7$ exceeds capacity, and the excess grows linearly in $k$; $k=39371$ exceeds it by a factor of 4262\.

This has the same shape as the core\-support unit\-price theorem: core support 16\.118 is a unit price, non\-core capacity 2\.128 is a unit price, and both bills are linear\. Neither case is "accumulation ruins everything"; it is "capacity is simply not long enough"\.

The candidate pool is fixed by the capacity–demand intersection: the intersection lies at $k_{\times}=6.08$, $k=5$ lies inside capacity, and every $k\ge7$ exceeds it\. The size of the candidate pool is decided only by this intersection, not by any other accumulation assumption\.

Replacing a comparison of magnitudes by a comparison of forms is where this step really lands\. Define the power exponent

$\beta(b)=\frac{\ln\rho(b)}{\ln b}=\frac{\sum_{q}(v_{q}-1)\ln q}{\ln b}$

The non\-core part given by the three sieves is the constant $\mathbb{E}[\ln\rho]=2.128$; adding the locked core 16\.118 gives total capacity 18\.246\. Dividing by $\ln b=\ln(23^{39371}-2)=123448$:

$\beta_{\text{nc}}=\frac{2.128}{123448}=1.72\times10^{-5},\qquad \beta_{\text{tot}}=\frac{18.246}{123448}=1.48\times10^{-4}$

whereas overturning requires $\ln\rho\ge47713$, i\.e\. $\beta\ge0.3865$ — 2611 times total capacity and 22421 times non\-core capacity\.

||$\beta$|$\rho(b)$|$\mathrm{rad}(b)$|
|---|---|---|---|
|total capacity from structure|$1.48\times10^{-4}$|$b^{0.000148}$|$b^{0.99985}$|
|of which non\-core|$1.72\times10^{-5}$|$b^{0.000017}$|$b^{0.99998}$|
|required to overturn|0\.3865|$b^{0.3865}$|$b^{0.6135}$|

This is not a matter of a few orders of magnitude; the required functional form differs: one side needs $\rho$ to be a power of $b$ \(exponent 0\.3865\), while structure gives the zeroth power of $b$ \(the constant 18\.246\)\. Between a power and a constant lies a $\log$ structure, not a precision gap — any effort to correct 18\.246 into a strict upper bound changes the constant factor, not the exponent 0\.

Decompose the exponent to the bottom: $\beta=\sum_{q}(v_{q}-1)\frac{\ln q}{\ln b}$, each term being the true share of $q$ on the logarithmic scale\. The core itself \($v_{3}=10$ exactly, by depth locking\) contributes only

$\beta_{\text{core}}=\frac{9\ln3}{\ln(23^{39371}-2)}=\frac{9.887}{123447}=8.01\times10^{-5}$

even the core occupies only $b^{0.00008}$\. To reach 0\.3865 a large batch of $q$ would each have to carry at least a square, with their $\ln q$ summing to 38\.65% of $b$ — which would require the factors of $b$ to be almost all "squares of some large number", i\.e\. $b$ would in fact be of type $m^{2}$\. But $b=23^{k}-2\equiv5\pmod 8$ is odd and non\-square; $v_{3}=10$ being even can be absorbed, yet $b/3^{10}$ is still a non\-square $\equiv5\pmod8$\. So the upper bound for $\beta$ is pinned by "b is not of square type", and the three sieves say it cannot reach even 0\.001\.

## The landing: one proposition, pinning the vertex layer

Put this equivalence first, since every conclusion of this section follows from it: from $\mathrm{rad}=2\cdot23\cdot\mathrm{rad}(b)$ and $\rho(b)=b/\mathrm{rad}(b)$,

$\Theta\ge0\iff\rho(b_{k})\ge46\,c_{k}^{\delta},\qquad \delta=1-\frac{1}{q_{0}}=0.3864698255$

and at $k=5$ equality holds: $46\times6436343^{0.38647}=19683.0061$ against $\rho(b_{5})=3^{9}=19683$, ratio 1\.0000003\. This is no coincidence — equality holds because $\delta$ was back\-solved from $k=5$\. So "k=5 lies exactly on the boundary" is not a theorem but something drawn by the definition of $\delta$\.

Accordingly, the following four items are four writings of one inequality, not four pillars: ① the tax\-ledger identity $\Theta\ge0$; ② the qualification sieve $C\ge D$ \($C$ constant being equivalent to $\rho$ bounded, with $C,D$ merely splitting $\ln\mathrm{rad}$ into core and non\-core segments\); ③ level autonomy $j=0$ \($\rho\ge\rho_{5}e^{47703j}$\); ④ the half\-closed $b^{0.3865}$\. After the reduction they must all fold back into one place — this is the entire mechanism by which "higher\-order pseudo\-solutions are pulled back", not a newly appearing difficulty\.

Why no criterion independent of $\rho$ can exist: $j$ enters $\Theta$ only through the linear bill $-77751j$, and the only offsetting term is the relative growth of $\rho(b)$; without $\rho$ there is nothing to offset against, so $j$ has no independent dimension, and every criterion running along the $q$ line necessarily passes through $\rho$\.

**Hence the accurate status of this paper must be written plainly: the landing point is a registered proposition, not a proved theorem\.** The vertex layer's assertion $\rho(23^{k}-2)\lt\kappa\,b\,c^{-1/q_{0}}$ for all $k\gt5$, with $\kappa=\mathrm{rad}(a)\mathrm{rad}(c)=46$, is the one this paper registers, i\.e\. the single\-chain form of $R'$; "if $\rho$ does not pile up turn by turn, then $23^{5}-2$ is the quality vertex on that chain" is only its corollary\. **What holds independently:** 3\-adic depth locking with period $39366$, the absence of an independent dimension for $j$, the $\{2,3\}$\-internality of $q_{0}$, the skeleton\-free identity of the criterion \(Assertion A\), the second and third quality groups falling below $q_{0}$ \(Assertion B, machine\-checked\), and the positions of the four points \(Assertion D, machine\-checked\)\. **Chain uniqueness is booked separately:** it is a structural argument rather than a theorem, and from V9 on it is folded into the registration — written as $R'$ from V10 on — instead of being written as "proved"\.

A boundary of wording: "pseudo\-solution" here is in the candidate sense, not the equation sense\. A point with $j\ge1$ satisfies $2+(23^{k}-2)=23^{k}$: the equality holds and coprimality holds, so it is no "fake triple"; "pseudo\-solution" in this paper means strictly a candidate that cannot pass the capacity–demand intersection and become the quality vertex\. Exclusion proceeds through the tax ledger and qualification sieve: the equality is always true and coprimality always holds; what is removed from the candidate pool are only candidates that do not meet the intersection condition\.

The value of the reduction \(premise registered\): when chain uniqueness holds, $\sup_{\text{global}}q=\sup_{k\ge2}q(p^{k}-2)$, and infinitely many families are compressed into one family and one variable\. This family is the domain carved out by the admission predicate `chainAdmit` \($a=2,\ c=p^{k},\ b=p^{k}-2\) — a scope declaration, not an exclusion theorem; whether skeletons outside the predicate, the second and third quality groups included, qualify is answered by the ledger verdict of Assertion B, not by the predicate\.

One formulation must be written here: this paper does not say "abc has been proved"\. What the reduction proves is the one\-way implication from the vertex layer to abc; what the structural side closes is the criterion and the ledger — one landing point, and the landing point is a registered proposition\. The dimension "level autonomy", once seemingly independent, is eliminated entirely — by deriving directly from $\Theta$, without borrowing from the open paper\.

**Proposition \(level ≡ density\)\.** Let $k=5+39366j$\. Then $\ln c_{k}=\ln c_{5}+39366j\ln23$, and substitution gives

$\Theta(k)=\ln c_{k}-q_{0}\big[\ln46+\ln b_{k}-\ln\rho(b_{k})\big]=\Theta(5)-77751j+q_{0}\ln\frac{\rho(b_{k})}{\rho(b_{5})}$

hence

$\Theta(k)\ge0\iff\rho(b_{k})\ge\rho(b_{5})\,e^{47703\,j}$

This step is decisive: $j$ appears in no structural quantity, entering only as the linear bill $-77751j$, with the relative growth of $\rho$ as the sole offsetting term\. So "whether $j\ge1$ drops out" is not another criterion and needs no import from the open paper; it is the equivalent rewriting of "whether $\rho$ piles up"\. The previous version treated it as an independent criterion, booking one thing twice\.

Hence one point remains, and it is a single inequality — but its status is a registration\. Chain uniqueness is itself a conjecture registered in this paper \(R\); when it holds, $\sup_{\text{global}}q=\sup_{k}q(p^{k}-2)$, and the two ranges merge into one $\sup$\. So the following is a single inequality under the premise that this chain carries the global $\sup$:

$\rho(b_{39371})\ge\rho(b_{5})\,e^{47703}=19683\,e^{47703}=2.0\times10^{20721}\ \Longleftrightarrow\ \rho_{\text{nc}}(b_{39371})\ge10^{20717}$

and $\rho_{\text{nc}}\ge10^{20717}$ is equivalent to the square\-factor accumulation in $b_{39371}/3^{10}$ reaching that order \(since $\rho=\prod q^{v-1}$, each non\-core $v\ge2$ contributes a $q$\)\. This is the only remaining form of abc itself on the $p=23$ chain: one inequality, with no additional criterion attached\.

Why this is harder than "expectation 2\.13" deserves a note: for several $q$ to enter the same $k$ with squares simultaneously requires $k\equiv k_{q}\pmod{q\,\mathrm{ord}_{q}}$ for every $q$ at once, i\.e\. their discrete logarithms $k_{q}=\log_{23}2$ must all equal the same $k$\. So given $k$, the admissible $q$ are completely determined; there is no room to "pick"\. There is no third degree of freedom to schedule\. Not small probability — no scheduling space structurally\.

A uniform lower bound for $\mathrm{rad}$ is the landing itself, not an extra item\. From $\mathrm{rad}=46b/\rho(b)$, "for all $b=p^{k}-2$, $\rho(b)\lt46c^{0.3865}$" and "for all $b=p^{k}-2$, $\mathrm{rad}(b)\gt46b\,c^{-\delta}$" are algebraic rewritings of one condition, with nothing added or removed\. And chain uniqueness gives

$\sup_{\text{global}}q=\sup_{k}q(23^{k}-2)$

so "this chain" and "the global domain" merge on this $\sup$ only when chain uniqueness holds, and that merge depends on that one registration\. Writing it in $\mathrm{rad}$ form does not make it a new requirement, but every "global" reading in this section hangs on that registration\.

The point\-constancy of $q_{0}$: resolved\. $q_{0}$ can be written explicitly in 2 and 3 and recomputed digit by digit, so it never was "a reading back\-solved from 6436343"; and "measuring the global domain with a single\-point value" not only need not be avoided, it is the only procedure chain uniqueness permits — the point $k=5$ is the representative of the global $\sup$\.

In one sentence: **the vertex's values and ledger are closed** — $q_{0}=1.6299116841$, the fixed point $(2,\ 3^{10}\cdot109,\ 23^{5})$, $\rho(b_{5})=3^{9}$, $v_{3}=10$, period $39366$; the criterion is written as one skeleton\-free line; the second and third quality groups fall below $q_{0}$ under that same criterion \($0.9742$, $0.9160$, machine\-checked\)\. **Only one formula remains open:** the pointwise per\-$k$ inequality on the single chain and chain uniqueness merge into the named proposition $R'$ \(stock monotonicity of the jump tax\); the global exclusion of mixed\-power skeletons is its direct corollary and is no longer listed separately\. H5 sorts the positions: when $R'$ holds, every point off the chain lies below $q_{0}$ and every point on the chain hugs $\Phi$\. The boundary values are calibrated; "whether this is the global supremum" keeps its registered status and is merely rewritten from "undecided" into one formula, not written as proved\.

The last step can now be stated: $\delta=0.3865$ is not an externally supplied parameter\. From $\delta=1-1/q_{0}$ with $q_{0}=1.6299116841$,

$\frac{1}{q_{0}}=0.6135301745,\qquad \delta=1-\frac{1}{q_{0}}=0.3864698255$

agreeing digit by digit with the 0\.3865 used throughout\. Since $q_{0}$ is now written explicitly in 2 and 3, $\delta$ becomes a derivable quantity too — the constant term in the reduction is no longer a hypothesis but a reading of the core\. The earlier phrase "the third layer swallows the first two" is thereby rewritten as: the third layer has been absorbed by 2 and 3, and the first two are stabilised accordingly\. What remains is only the "up to finitely many exceptions" of the reduction itself, which is precisely \(c\) of the conclusion section — the endpoint of this paper's reduction, not something outside its scope\.

# The Assertion Section: the Criterion as One Skeleton\-Free Line, the Second and Third Quality Groups Booked Side by Side

This section rewrites the criterion from a single\-chain special case into a skeleton\-free identity, then lays the three record points out side by side\. The stratification is the whole content: **Assertions A, B, C and D are provable**, **Criterion Group H \(H2, H3, H4, H5\) is a personal\-experience classification criterion and not a theorem**, and **registration R is narrowed to the single named proposition $R'$**\. The three do not borrow one another's status\.

## Assertion A: the skeleton\-free form of the ledger crossing \(provable\)

**Assertion A\.** Let $(a,b,c)$ be a coprime triple of positive integers with $a+b=c$, $q=\ln c/\ln\mathrm{rad}(abc)$, $q_{0}=1.6299116841$, $\delta=1-1/q_{0}$, and write $\kappa=\mathrm{rad}(a)\,\mathrm{rad}(c)$\. Then

$\rho(b)\ \ge\ \kappa\,b\,c^{-1/q_{0}}\iff q\ge q_{0}$

**Proof\.** By multiplicativity of $\mathrm{rad}$ and $\mathrm{rad}(b)=b/\rho(b)$,

$\ln\mathrm{rad}(abc)=\ln\kappa+\ln b-\ln\rho(b)$

so $q\ge q_{0}\iff\ln c\ge q_{0}[\ln\kappa+\ln b-\ln\rho(b)]$, i\.e\. $q_{0}\ln\rho(b)\ge q_{0}\ln\kappa+q_{0}\ln b-\ln c$; dividing by $q_{0}$ and using $\ln c/q_{0}=\ln c-\delta\ln c$ gives $\ln\rho(b)\ge\ln\kappa+\ln b-\frac{1}{q_{0}}\ln c$, and exponentiating yields the claim\. $\square$

Three points must be written with it:

\(i\) Assertion A contains no approximation\. $b=c-a$ is used only when a concrete triple is substituted; the derivation uses only multiplicativity of $\mathrm{rad}$\.

\(ii\) **The constant $46$ is the value of $\kappa$ at $a=2,\ c=23^{5}$** \($46=2\cdot23$\), not a universal constant\. The criterion written earlier as $46\,c^{\delta}$ is Assertion A specialised to the single chain $a=2,\ c=p^{k}$; on any other skeleton one must go back to $\kappa$ itself\.

\(iii\) The earlier approximate form $\kappa c^{\delta}$ differs from the identity by the factor $b/c$: at the three points $b/c$ is $0.9999997$, $0.9999975$ and $1-4.9\times10^{-12}$, which does not affect any verdict\.

## Assertion B: ratio readings of the three record points \(machine\-checkable\)

Write $R=\rho(b)\big/\big(\kappa\,b\,c^{-1/q_{0}}\big)$; then $R\ge1\iff q\ge q_{0}$\. The three record points:

```{=latex}
\begin{center}\small
\begin{tabular}{@{}lrrrrrrr@{}}
\toprule
Point & $\kappa$ & $\rho(b)$ & threshold & $R$ & $q$ & $\omega(abc)$ & concentration\\
\midrule
Vertex & 46 & 19683 & 19683.0 & 1.000000 & 1.629912 & 4 & 1.000\\
Second & 506 & 459375 & 471558.3 & 0.974164 & 1.625991 & 6 & 0.823\\
Third & 744990 & 797865809219 & $8.710\times10^{11}$ & 0.916007 & 1.623490 & 8 & 0.669\\
\bottomrule
\end{tabular}
\end{center}
```

Vertex $(2,\ 3^{10}\cdot109,\ 23^{5})$; Second $(11^{2},\ 3^{2}5^{6}7^{3},\ 2^{21}\cdot23)$; Third $(19\cdot1307,\ 7\cdot29^{2}31^{8},\ 2^{8}3^{22}5^{4})$\. Readings rounded to six decimals; the exact values, and $\Theta=0$, $-0.0427$, $-0.1430$, are in the text\.

**Reading\.** The order of $R$, the order of $q$, the reverse order of $\omega$, and the order of single\-core concentration all run the same way\. They are not four coincidentally aligned readings; they are four projections of one thing: **the surplus of the deep core at the $c$ end must cover the tax of every shallow factor at the three ends, and each additional support element adds one more item of tax\.**

**Shape of the runner\-up's gap\.** $R=0.97416$: $\rho(b)$ is short by $2.652\%$\. But $\rho(b)$ takes integer values, and changing $\rho(b)$ changes $b$, hence $c$ and $\kappa$, all three moving together; "closing $2.652\%$" is therefore not a free operation — the gap can only be closed by changing the triple, not by tuning\.

**Shape of the third's gap\.** $R=0.91601$, short by $9.17\%$\. The single heaviest item of tax is the $q_{0}\ln1307=11.6954$ carried by the $a$\-side $1307$, more than a third of the whole bill; $1307$ is a four\-digit prime, pure tax on entry, which is the direct price of a composite $a$ instead of a core constant\.

**Tightness reading\.** Both lie within a tenth below the threshold, so this criterion has **no margin** on mixed\-power skeletons\. That decides the writing of §Registration R: any bound built on magnitude estimates must misjudge at these two points\.

## Criterion Group H: structural classification criteria \(personal\-experience classification criteria, not theorems\)

The following four \(H2 authorisation, H3 economy, H4 concentration, H5 chain position\) serve to classify record points\. **They are classification habits read off the record points, not proofs**; anyone citing this group must cite it with this marking\.

**H2 \(authorisation\)\.** The deep power of $b$ must come from some $q$\-adic truncation identity: there exist a prime $q$ and an integer $m$ with $v_{q}(X-Y)=m$ and $Y$ a core constant\.

|Triple|deepest $q$\-adic depth|from a truncation identity|
|---|---|---|
|This chain|$v_{3}(23^{5}-2)=10=2\cdot5$|yes \(ten\-digit truncation of $\sqrt[5]{2}$, $\eta=2$\)|
|Second|the $2$\-adic orbit of $23$ capped at $v_{2}\le6$; $v_{3}(b)=2$ with no identity|no|
|Third|$v_{3}(2^{8}5^{4}-1)=1$; $v_{3}(b)=0$|no|

**H3 \(economy\)\.** The three ends must take the minimum support size at that $c$\-scale: each extra element of $\omega(abc)$ adds one item of tax of order $q_{0}\ln r$\. The $\omega=4$ of this chain is the minimal shape "one for $a$, two for $b$, one for $c$"\.

**H4 \(concentration\)\.** The depth of the deepest single core at the $c$ end, as a fraction of $\ln c$, must approach $1$\. This is a reading, not a threshold: $1.000$, $0.823$, $0.669$ fall in step with $R$\.

**H5 \(chain position\)\.** The first four convergents of a record point's continued fraction must land on the golden chain $1/1,\ 2/1,\ 3/2,\ 5/3$; after the fork at the fifth entry, position decides quality — the segment $(13/8,\ 5/3)$ is the only segment that can carry a quality vertex, and any point below $13/8$ has quality below the vertex\. New in V10; the criterion and its derivation are in "Position Classes on the Golden Chain", and it is likewise **a classification criterion, not a theorem**\.

## Assertion C: inside this family's skeleton, four conditions hold at one point alone \(provable, within that skeleton\)

**Assertion C\.** Restrict to the skeleton $a=2$, $c=p^{k}$ \($p$ an odd prime, $k\ge 2$, $b=p^{k}-2\)\. If Assertion A holds with equality \($R=1$\) and H2, H3 both hold, then $(p,k)=(23,5)$\.

**Basis\.** Equality in Assertion A gives $\rho(b)=\kappa b c^{-1/q_{0}}$; H2 requires $p$ to be the integral truncation of $u^{k}=2$ in $\mathbb{Z}_{3}$, and the depth lock gives $v_{3}(23^{k}-2)\ge10\iff k\equiv5\pmod{39366}$; the capacity constraint of H3 gives $k\le6.08$ \(intersection of $C=18.246$, $D=0.62991\ln c+6.241$\); the two squeeze to $k=5$, and back\-substitution into $u^{5}=2$ gives the unique truncation $p=23$\. H4 then reads $1$ at that point automatically\.

**Scope\.** Assertion C holds inside that skeleton only; it is **not** "only one point in the whole domain"\. Mixed\-power skeletons fall out not through Assertion C but through chain position: they take one jump more on the chain and, booked under $R'$, lie below $q_{0}$\. **This sentence sits under $R'$ and is recorded apart from Assertion C** — it is a corollary, borrowing neither Assertion C's status nor promotion to a theorem\.

## Assertion D: the four points' positions \(machine\-checkable\)

**Assertion D\.** Let $q_{1}=q_{0}=1.6299116841$, $q_{2}=1.625991$, $q_{3}=1.623490$, $q_{4}=1.455673$\. Then

$q_{1},\ q_{2}\in(13/8,\ 5/3),\qquad q_{3}\lt13/8,\qquad q_{4}\lt3/2\lt5/3$

the segment $(13/8,\ 5/3)$ contains no convergent of the golden chain, and the values of $\omega(abc)$ at the four points are $4,\ 6,\ 8,\ 4$\.

**Basis\.** All four reduce to integer comparisons of powers \($q_{0}\lt5/3\iff6436343^{3}\lt15042^{5}$; $q_{0}\gt13/8\iff15042^{13}\lt6436343^{8}$; $q_{0}\gt34/21\iff15042^{34}\lt6436343^{21}$; $\#2$: $48234496^{3}\lt53130^{5}$ and $53130^{13}\lt48234496^{8}$; $\#3$: $c^{8}\lt\mathrm{rad}^{13}$; $\#4$: $2401^{8}\lt210^{13}$ and $2401^{2}\lt210^{3}$\), and the $\omega$ column is counted on $\mathrm{rad}$\. The full derivation and all readings are in "Position Classes on the Golden Chain"\.

**Scope\.** Assertion D says only **which segment of the chain each of the four record points occupies**; it is **not** an upper bound and **not** an exclusion theorem\. The step that reads position as "the global vertex" belongs to H5 and $R'$, and this section does not vouch for it\.

## Registration R: the open leg \(narrowed in V10 to one named proposition\)

**R \(V9 text, kept for the record\)\.** Whether a mixed\-power triple with $q\gt q_{0}$ exists \($a$ and $c$ each carrying two or more prime factors\) is undecided\. V9 registered it as a conjecture; not listed as a theorem, not part of the abstract's claim\. **V10 writes that sentence as a formula: $R'$\.**

**$R'$ \(stock monotonicity of the jump tax\)\.** Let a candidate point $x$ be obtained from some base point on the chain by raising powers through $J(x)\ge1$ jumps, the $j$\-th jump introducing the $\mathrm{rad}$ factor $r_{j}$; then

$\Theta(x)\ \le\ \Theta(\text{base point})-q_{0}\sum_{j=1}^{J(x)}\ln r_{j}$

with no refund term\. **When $R'$ holds, every point off the chain lies below $q_{0}$ and every point on the chain hugs $\Phi=1.618034$, so $\sup_{\text{global}}q=\sup_{\text{chain}}q=q_{0}$\.**

**The four items booked under R in V9 merge into one place in V10\.** The pointwise per\-$k$ inequality, the equality of sups, chain uniqueness and the global exclusion of mixed powers were listed side by side under R; by "Position Classes on the Golden Chain", the quantitative form of the first three is exactly the two ends of $R'$ \(points on the chain hug $\Phi$, points off it pay tax\), and the fourth is a direct corollary of $R'$\. **So R is no longer one sentence "undecided" but a formula that can be written down and pointed at; its status is unchanged — a registration, not a theorem\.**

**The reason for registering \(V9 text, still valid\) is not that it is hard to compute, but that the margin forbids any coarse bound\.** The runner\-up and third lie only $2.652\%$ and $9.17\%$ short of crossing\. Any bound resting on magnitude estimates \(crude $\rho(b)\le b/3$, capacity estimates, expectation arguments\) errs by orders of magnitude at these two points and must misjudge; a bound able to exclude the whole domain must be exact to the integer lattice\. Being exact to the lattice is equivalent to factoring $b$ point by point over every skeleton — the same leg as abc itself\.

**Why $R'$ belongs to the "writable and pointable" class\.** Both ends of $R'$ are quantities the paper already has: the tax\-ledger identity for $\Theta$ \(conclusion section\), multiplicativity of $\mathrm{rad}$ \(the tax\-lemma layer\), and the constant core support $q_{0}\ln(3^{9})=16.118$ given by the depth lock\. What is missing is only the segment\-by\-segment writing of "a jump must lift $\mathrm{rad}$ and the lift does not come back down"; Assertion A already gives the skeleton of that chain and $R'$ fills it in\. **A formula written down is not a proof: in the abstract and the conclusion, $R'$ is cited as a registration only, never as a theorem\.**

**So R adds no new gap, and cannot be bypassed through A, B, C or D\.** Assertion A writes the criterion in skeleton\-free form that makes the location of the verdict explicit; it supplies no upper bound for $\rho(b)$, and therefore does not replace $R'$\. Assertion D gives readings of the four points' positions, and position contains no upper bound either, so it does not replace $R'$\.

## Machine\-checked correspondence

The five groups of numerical conclusions in this section have counterparts on the Lean side \(toolchain leanprover/lean4:v4\.38\.0\-rc2; the main ledger imports only Lean\):

|Content|Lean record|Grade|
|---|---|---|
|$q_{0}\gt44/27\gt q(\#2)$|`AbcCore.q0_gt_44_27`, `AbcCore.r2_below`|machine\-checked \(`native_decide`, 208\-bit integers\)|
|$q_{0}\gt13/8\gt q(\#3)$|`AbcCore.q0_gt_13_8`, `AbcCore.r3_below`|machine\-checked \(126\-bit integers\)|
|$\mathrm{rad}$ / $\rho$ readings of the three triples|`AbcCore.rad_vertex3`, `AbcCore.rad_second`, `AbcCore.rad_third`|machine\-checked|
|positions of the four points \(Assertion D\)|`AbcCore.inHighSegment`, `vertex_in_high_segment`, `q0_above_13_8`, `q0_below_5_3`, `q0_above_34_21`, `second_in_high_segment`, `third_below_13_8`, `rad_fourth`, `fourth_below_13_8`, `fourth_below_3_2`|machine\-checked \(Section 18\)|
|$\omega$ readings at the four points \($4,6,8,4$\)|`AbcCore.omega_counts`|machine\-checked \($\omega$ counted on $\mathrm{rad}$\)|
|"candidate seat = this family"|`AbcCore.survivor_iff_admit`|definitional reading, **not an exclusion theorem**|

The second\-to\-last row is the new V10 group: position is a **reading**, not an upper bound — it says which segment each point occupies, not where the segment's limits are\. The last row is what V9 must state: `chainAdmit` writes `a = 2` into the predicate, so skeletons with $a\ne2$ are rejected by definition — a scope declaration, not an exclusion theorem\. The exclusion of the second and third quality groups rests on the first two rows, not on this predicate\.

# Where the Criterion Paper's Verdict on "Generalized abc" Lands: the Verdict Holds, the Object Must Be Named

The verdict in the criterion paper has four columns: the proposition "generalized abc", the judgement "does not hold", the criterion "R\-b", and the structural reason "forcing an additive inequality out onto the whole multiplicative domain; across the crack the cancellation constraint fails and a derived structure flattens the base in reverse"\. The same section fixes the scope of that judgement in one sentence: **"the proposition itself demands holding on the whole domain, and does not allow excision\."** That sentence is the key, because it restricts the object judged to **holding at every point, with no **$\epsilon$** and no exceptions**\.

In this paper that slot is the constant form: $c\le C\,\mathrm{rad}$ for every coprime triple, equivalently $\sup M\lt\infty$, equivalently $q\le1$ at every point\. **It is not what the literature calls "generalized abc"** \($\forall\epsilon\gt0$, finitely many exceptions\); the two are different slots\. The verdict cannot reach that slot, because it is precisely the slot that permits finite exceptions to be excised, while the premise of the verdict is "no excision"\.

Why the verdict holds on the constant form is arithmetic, and this paper supplies it: take $(1,\,2^{k}-1,\,2^{k})$ with $k=2\cdot3^{m-1}$; then $M=c/\mathrm{rad}\ge3^{m-1}/2$, giving $121.5$, $364.5$, $1093.5$, $3280.5$, $9841.5$ for $m=6$ through $10$\. For any constant $C$, a large enough $m$ exceeds it, so the $M$ axis has no vertex\. What the criterion paper calls "the counterexamples in the crack cannot be surgically removed" is exactly this, numerically: **what has to be cut away is not one finite block but infinitely many points, each larger than any given constant\.**

The same mechanism shows why the verdict cannot fall on \(a\)\. The boundary the verdict itself draws is: "what can be excised holds in the single\-domain limit; what cannot be excised does not hold on the whole domain\." The constant form falls on the second side — one cut does not clean it, because infinitely many blocks would have to be cut\. \(a\) falls on the first — one block per $\epsilon$, each block finite, every cut effective, only the number of cuts grows as $\epsilon$ shrinks\. **The criterion paper did not put \(a\) under "does not hold"; it put \(a\) under "excisable", and merely failed to match that boundary to the two names\.**

This is why the layers have to be split, and where the cost of merging them becomes visible: if the constant form is taken for abc itself \(with the name "generalized abc"\), then the verdict "does not hold" is read as "abc has been refuted", and the counterexample family of §7 is read as a counterexample to abc\. **Once the two layers are separated, neither reading survives: what fails is the M\-axis boundedness slot; the q\-axis vertex layer is the landing point of this paper, and the two axes are not read together\.**

So the only thing the criterion paper needs to change is the name of the object: write "generalized abc" as "**abc in the constant form \(every point, no **$\epsilon$**, constant **$C$**\)**"; the four columns, the criterion R\-b and the structural reason all stand as written\. What this paper adds is the counterexample and the quantifier level behind that sentence, turning "no excision" from a structural judgement into checkable arithmetic — $M$ is unbounded, so the blocks to be cut are infinitely many\.

# Formal Ledger: the Tax\-Lemma Layer and the Filtered Domain

This section records only what has been machine\-checked, together with its grade; no unformalised argument is written up as a machine\-checked theorem\. The two files divide the work: **the main ledger AbcCore\.lean** imports Lean only \(the kernel, no Mathlib\); **the tax\-lemma layer AbcTax\.lean** is a narrow module importing four basic Mathlib modules plus AbcCore, so the tax layer can be rebuilt on its own without dragging Mathlib into the main ledger\. The toolchain is Lean 4\.38\.0\-rc2, Lake 5\.0\.0 and mathlib master; “lake build” passes 2151 jobs with 0 errors\.

## The main ledger: kernel only

AbcCore\.lean now holds 110 theorems, 37 definitions and 11 examples, with **0 sorry and 0 bare axioms** \(V9 adds eight: three families of core\-support readings for the second and third quality groups, four bracketing inequalities for $q_{0}$ against $q(\#2)$ and $q(\#3)$, and one confluence; Section 18 adds nine more; V10 adds one, the strict form $q_{0}\gt13/8$\)\. The theorems rest either on the kernel or on native\_decide witnesses, and the trust base is recorded grade by grade: the **kernel grade** gives $[\mathrm{propext},\ \mathrm{Classical.choice},\ \mathrm{Quot.sound}]$, which is Lean's trust base; the **machine\-checked grade** gives the native\_decide witness constants, which are compiler evaluation results, not kernel derivations\. Both grades are always named; neither is passed off as the other\.

## The tax\-lemma layer: multiplicativity, additivity and vertex depth

The tax\-lemma layer does one thing: it turns “folding on the multiplicative level, counting on the additive level” into lemmas\. The whole layer is 25 theorems and 2 definitions, 0 sorry and 0 bare axioms\.

|Lemma|Content|Trust base|
|---|---|---|
|radSet\_mul|$\mathrm{rad}(ab)=\mathrm{rad}(a)\mathrm{rad}(b)$ \($a,b$ coprime\)|propext, Classical\.choice, Quot\.sound|
|rhoSet\_mul|$\rho(ab)=\rho(a)\rho(b)$ \(same hypothesis\)|same|
|depthOf\_mul|$\mathrm{depth}_{p}(ab)=\mathrm{depth}_{p}(a)+\mathrm{depth}_{p}(b)$ for any $p$ and $a,b\ne0$: $p$ need not be prime, and $a,b$ need not be coprime|same|
|depthOf\_pow / depthOf\_mul\_mul|the same identity for powers and for several factors|same|
|depthOf\_vertex3|$\mathrm{depth}_{3}(23^{5}-2)=10$|same|

The third row is $v_{p}(ab)=v_{p}(a)+v_{p}(b)$, and it carries the whole layer\. It does **not** re\-prove the vertex: the entry $v_{3}=10$ in the vertex column is already pinned by depth locking, and the additive law only turns “one multiplication, one unit of tax” from prose into a checkable identity\. And it holds for an arbitrary base — **neither **$p$** prime nor **$a,b$** coprime is required** — so “tax is collected per unit” does not rest on a coprimality hypothesis\.

It also explains why depth can be compressed into low $\mathrm{rad}$ and high $\rho$: $\mathrm{rad}$ records only whether a prime has appeared, so $v_{p}\gt0$ counts once; $3^{10}$ therefore pays the $\mathrm{rad}$ tax once and leaves the other nine layers in $\rho=3^{9}$\. The greater the depth, the harder $\mathrm{rad}$ is compressed and the higher the quality — and how depth stacks under multiplication is exactly this additive law: depths add, no tax is skipped and none is lost\.

## The filtered domain: exclusion means non\-entry, written as a predicate

The admission screen had only a prose statement so far; this version turns it into predicates and theorems:

- $\mathrm{Survivor}(a,b,c):=\mathrm{chainAdmit}(a,b,c)$ and $\mathrm{ScreenedOut}(a,b,c):=\neg\mathrm{chainAdmit}(a,b,c)$;

- **survivor\_iff\_admit**: $\mathrm{Survivor}\leftrightarrow\mathrm{chainAdmit}$, read straight off the definition, **depending on no axiom**;

- **screened\_not\_survivor**: one who is screened out is not a candidate, **axiom\-free**;

- **vertex\_in\_domain**: the vertex lies in the candidate seat, **axiom\-free**;

- **vertex\_domain\_pred**: the vertex lies in the candidate seat and passes the four gates, **machine\-checked grade**, resting on 5 native\_decide witnesses \(rad\_vertex, rho\_vertex, v3\_depth, and the two of vertex\_pred\)\.

One thing must be said here, because it is easy to read backwards: **these four give the mechanical correspondence "candidate seat = this family"; they are not a proof that the sups are equal, and they are not an exclusion theorem\.** The first three rest on `Iff.rfl` and definition unfolding and are **definitional registrations**: `chainAdmit` writes $a=2$ into the predicate, so skeletons with $a\ne2$ are rejected by definition, not excluded by any theorem — the second and third quality groups are exactly of this kind\. $\sup_{\text{global}}q=\sup_{k}q(23^{k}-2)$ hangs on chain uniqueness, which from V9 on is folded into the registration and from V10 on is written as $R'$\. So this paper does not change the sentence "no proof term on the Lean side"; it splits it into three halves: the filtered domain has definitional readings, the tax\-lemma layer has kernel\-grade theorems, and the equality of sups has neither\.

## Section 18: position classes on the golden chain \(readings, not bounds\)

Section 18 records only one group of readings — "which segment of the chain each of the four points occupies" — and not one of them is to be read as a bound\. Ten theorems, all machine\-checked:

|Statement|Lean record|Trust base|
|---|---|---|
|$q_{0}\lt5/3$: $6436343^{3}\lt15042^{5}$|`q0_below_5_3`|machine\-checked \(1 native witness\)|
|$q_{0}\gt13/8$: $15042^{13}\lt6436343^{8}$|`q0_above_13_8`|machine\-checked \(1\)|
|$q_{0}\gt34/21$: $15042^{34}\lt6436343^{21}$|`q0_above_34_21`|machine\-checked \(1\)|
|the vertex lies in the segment $(13/8,\ 5/3)$ \(`inHighSegment 2 6436341 6436343`\)|`vertex_in_high_segment`|machine\-checked \(2\)|
|$\#2$ lies in the same segment|`second_in_high_segment`|machine\-checked \(2\)|
|$\#3\lt13/8$|`third_below_13_8`|machine\-checked \(1\)|
|at the fourth point $\mathrm{rad}(1\cdot2400\cdot2401)=210$, $\rho(2400)=80$|`rad_fourth`|machine\-checked \(2\)|
|the fourth point $\lt13/8$ and $\lt3/2$|`fourth_below_13_8`, `fourth_below_3_2`|machine\-checked \(1 each\)|
|$\omega(abc)=4,\ 6,\ 8,\ 4$ at the four points|`omega_counts`|machine\-checked \(4\)|

`inHighSegment` is a predicate \($q\lt5/3\wedge\neg(q\lt13/8)\)\), not a bound; `q0_above_13_8` together with `q0_below_5_3` gives the strict form $13/8\lt q_{0}\lt5/3$\.

One implementation note must be recorded for the $\omega$ column: V9 originally used `primesOf`, whose implementation enumerates `List.range (n+1)`, and at the third group's $n\approx2.4\times10^{29}$ it exhausted memory outright; the count is therefore done with `stripP` \(stripping a factor $d$ at most $k$ times\) plus `omegaFuel` \(a fuelled trial division that counts stripped factors\), applied to $\mathrm{rad}$\. The prime support of $\mathrm{rad}$ is the same as that of $abc$, so the readings are unchanged while the enumeration drops from $10^{29}$ to below $10^{10}$\.

These ten entries correspond one\-to\-one with Assertion D in "Position Classes on the Golden Chain"; they give **position**, and reading position as "the global vertex" still requires H5 and $R'$ — the ledger does not vouch for that step\.

## Three points of wording corrected

1. **Exclusion is a qualification verdict, not a numerical comparison\.** One who is screened out does not enter the candidate seat, so there is no need to prove $q\lt q_{0}$ for them, nor to prove that their values are smaller\. The family\-level one\-shot inequality once written — “an extra prime factor multiplies $\mathrm{rad}$ by $p$, hence $q\lt1\lt q_{0}$” — is withdrawn: it compares numerical values, and it gets the threshold wrong as well \(see the next point\)\.

2. **The only numerical threshold is **$q_{0}=1.6299116841$**, not 1\.** The triple $(1,8,9)$ gives $\mathrm{rad}(72)=6\lt9$ and $q=\ln9/\ln6\approx1.226$; it only refutes the phrasing that uses $q\lt1$ as a ground for exclusion\. The triple itself has $a=1\ne2$ and was screened out long ago; it has nothing to do with the structural account\.

3. **outOfGame is a book entry \(a technical device\), not the admission screen\.** The admission screen is chainAdmit alone; the two agree in value but differ in status, and the bookkeeping must not conflate them\.

## Correspondence with the entries of the main text

|Entry in the main text|Ledger source|Grade|
|---|---|---|
|The law of depth taxation \(four\-grade table, Conclusion\)|AbcTax\.depthOf\_mul, depthOf\_3\_pow|kernel grade|
|$\mathrm{rad}$ tax base|AbcTax\.radSet\_mul|kernel grade|
|Multiplicativity of the $\rho$ collapse ratio|AbcTax\.rhoSet\_mul|kernel grade|
|The four gates at the record point|AbcCore\.vertex\_domain\_pred|machine\-checked grade|
|“All other candidates do not enter”|AbcCore\.survivor\_iff\_admit, screened\_not\_survivor|read off the definition, axiom\-free|
|positions of the four points \(Assertion D\)|AbcCore\.inHighSegment, q0\_above\_13\_8 and eight others \(Section 18\)|machine\-checked grade|
|Global $\sup q=q_{0}$|$R'$ and H5|registration \(one named proposition, not a theorem\)|

In one sentence: the formal side pins down three things — **tax is collected per unit and is additive** \(kernel grade\), **exclusion means non\-entry** \(read off the definition\), and **the second and third quality groups lie below $q_{0}$ and the four points occupy the stated segments** \(machine\-checked\)\. Two things lie outside the ledger, and they are not of the same kind: the equality of sups is carried by $R'$ and H5, while landing point \(c\) is that inequality itself; neither is in the Lean ledger — **the first is a registration, the second is the landing point**\. This division is the same statement as "the structural side closed, one point remaining" in "Where the Verdict Lands", written in two ways: the landing point is one inequality, and the ledger governs the bookkeeping on both sides of it\.

# References

All archived papers cited here are listed in this section as Zenodo DOIs only; no Feishu document links are given\. The source for "strong even partitions" in the text \(section 6, "The cost of propping up", and its comparison table\) is the first entry below\.

- Strong even partitions \(the generation structure and escape analysis of strong\-version even partitions; Chinese and English versions share one archive\): [https://doi\.org/10\.5281/zenodo\.25152337](https://doi.org/10.5281/zenodo.25152337)

- Dynamical mathematics baseline \(the superposition of the 0, 1, 2 phases and the additive foundation of the multiplicative domain; §5\.1 G\-sequence numbering\): [https://doi\.org/10\.5281/zenodo\.23112581](https://doi.org/10.5281/zenodo.23112581)

- Mother\-prime paper \(mother\-prime seeds and intrinsic primes, adjacent ratios of the carrier chain tending to $\Phi$, open\-series notation\): [https://doi\.org/10\.5281/zenodo\.25056470](https://doi.org/10.5281/zenodo.25056470)

- Collatz paper \(intrinsic $2^{2}$ seeds and even\-power entrances\): [https://doi\.org/10\.5281/zenodo\.25105871](https://doi.org/10.5281/zenodo.25105871)

- Mersenne paper \(*Omega Phase Energy Node: Structural Terminal Criterion of Mersenne Primes’ Phase Structure*; the slot\-density argument for 13/8 is in §6\.2–6\.4\): [https://doi\.org/10\.5281/zenodo\.23324431](https://doi.org/10.5281/zenodo.23324431)

- open paper \($\delta_{\mathrm{OPEN}}$ and the phase\-node proportion; the numbering and phase system of this series follow that paper\): [https://doi\.org/10\.5281/zenodo\.24055857](https://doi.org/10.5281/zenodo.24055857)

> \(Note: part of the content was generated by Doubao Work AI\.\)
