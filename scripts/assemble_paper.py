#!/usr/bin/env python3
"""Assemble AFM/PaperPG37X25/PAPER.md from the converted body, the verification text, the references."""
import json, re, sys

base = sys.argv[1] if len(sys.argv) > 1 else 'work/pg37x25/paper'
body = open(base + '/body.md', encoding='utf-8').read()
ver = open(base + '/verification.md', encoding='utf-8').read()
refs = open(base + '/references.md', encoding='utf-8').read().strip()
meta = json.load(open(base + '/body.md.meta.json', encoding='utf-8'))
abstract = meta['abstract']
# abstract clean-up
abstract = re.sub(r'\s+', ' ', abstract)
abstract = abstract.replace('---', '—').replace('--', '–')
abstract = re.sub(r'\\emph\{([^{}]*)\}', r'*\1*', abstract)
abstract = re.sub(r'\\label\{[^}]*\}', '', abstract)
abstract = abstract.replace(
    "For the six types of elements of order $2$ and $3$ the enumerations are out of reach, and each type is settled by an argument on its fixed lines; the main tools are the identities of Gavrilyuk and Mogilnykh for the pattern of a line and the modular equality of Gavrilyuk and Metsch. The last case, the homologies of order $2$, is reduced by counting arguments with exact certificates to thirteen satisfiability problems, and a second route through $403$ smaller problems gives the same answer.",
    "For the six types of elements of order $2$ and $3$ the unrestricted lattice enumerations are out of reach: the three order-$3$ types and the involution fixing two skew lines are settled by an argument on the fixed lines, the involution without fixed points by the value $d_H=2$ of a Smith normal form, and the homologies of order $2$ by counting arguments with exact certificates reducing to thirteen satisfiability problems; the main tools are the identities of Gavrilyuk and Mogilnykh for the pattern of a line and the modular equality of Gavrilyuk and Metsch; a second route through $403$ smaller problems gives the same answer for the homologies of order $2$ (partly uncertified, §7).")


# ---- edits on the body ----
body = body.replace('`README_F.md`', '`README.md`')
# equation tags
body = body.replace("n_P+m_\\pi=x+(q+1)\\,p(P,\\pi)\\qquad\\text{for every incident pair }(P,\\pi).\n$$",
                    "n_P+m_\\pi=x+(q+1)\\,p(P,\\pi)\\qquad\\text{for every incident pair }(P,\\pi).\\tag{1}\n$$")
body = body.replace("\\qquad t=\\text{the number of elements of }\\mathrm{Stab}(Y)\\text{ conjugate to }g\\text{ in }G.\n$$",
                    "\\qquad t=\\text{the number of elements of }\\mathrm{Stab}(Y)\\text{ conjugate to }g\\text{ in }G.\\tag{2}\n$$")
body = body.replace("p(P,\\pi)=\\nu_P+\\mu_\\pi+c_0\\qquad\\text{for every incident pair }(P,\\pi).\n$$",
                    "p(P,\\pi)=\\nu_P+\\mu_\\pi+c_0\\qquad\\text{for every incident pair }(P,\\pi).\\tag{3}\n$$")
body = body.replace("\\end{gathered}\n$$\n\nFor $x=25$ these relations",
                    "\\end{gathered}\n\\tag{4}\n$$\n\nFor $x=25$ these relations")
# Lemma 4.5 bounds q^2 -> q^2 - 1
body = body.replace("between $0$ and $q^2$, for every line $m$ of $A$;", "between $0$ and $q^2-1$, for every line $m$ of $A$;")
body = body.replace("between $0$ and $q^2$, for every point $P$ of $A$.", "between $0$ and $q^2-1$, for every point $P$ of $A$.")
body = body.replace("and the other $q^2$ fall into orbits of length $r$; so $n_P-s_P-[P\\in U]$ is a multiple of $r$ between\n$0$ and $q^2$, which is (c).",
                    "and the other $q^2-1$ fall into orbits of length $r$; so $n_P-s_P-[P\\in U]$ is a multiple of $r$ between\n$0$ and $q^2-1$, which is (c).")
body = body.replace("and the $q^2$ lines of $\\sigma$ other than $m$ and the lines on $C$ fall into orbits of\nlength $r$: this is (b).",
                    "and the $q^2-1$ lines of $\\sigma$ other than $m$ and the lines on $C$ fall into orbits of\nlength $r$: this is (b).")
# consistency fixes
body = body.replace("The enumerations for three of the four types of order $7$ were made with two programs",
                    "The enumerations for two of the four types of order $7$ were made with two programs")
body = body.replace("obtained from $\\mathsf{BD}^*$ by exchanging", "obtained from $\\mathsf{BD}$ by exchanging")
# --- second review round fixes (Astra / Opus / Argon r1) ---
reps = [
("So a class fixed by a collineation $g$ is the same thing as a $g$-invariant integer function on the points with all\nline sums in $\\{8x, 8x+56\\}$. In Sections 4 and 5 this is the test that every candidate has\nto pass at the end, with the number of lines of the larger sum equal to $57x$; all other steps only remove\ncandidates.",
 "So a class with parameter $x$ fixed by a collineation $g$ is the same thing as a $g$-invariant integer function on the points with all\nline sums in $\\{8x, 8x+56\\}$ and with exactly $57x$ lines of the larger sum (equivalently $\\sum_P w_P=456x$). In Sections 4 and 5 this is the test that every candidate has\nto pass at the end; all other steps only remove candidates."),
("$\\sum_iC_{ij}k_i=x-c+7b_j$) is solved with CP-SAT [ortools] in exact integer arithmetic.",
 "$\\sum_iC_{ij}k_i=x-c+7b_j$ and $\\sum_i|A_i|\\,n_i=x(q+1)(q^2+q+1)$, i.e. $|X|=57x$) is solved with CP-SAT [ortools] in exact integer arithmetic."),
("they are exactly the vectors of that coset nearest to $(\\tfrac12,\\dots,\\tfrac12)$\n[partD, Proposition 2.3].",
 "they are exactly the vectors of that coset at squared distance $k/4$ from $(\\tfrac12,\\dots,\\tfrac12)$, the universal minimum for integer vectors (a coset can have no such vector; [partD, Proposition 2.3])."),
("their characteristic polynomials differ by a substitution\n$t\\mapsto\\lambda t$; going through the monic polynomials of degree $4$ gives",
 "their monic characteristic polynomials are related by $f(t)\\mapsto\\lambda^{-4}f(\\lambda t)$ for some $\\lambda\\in\\mathbb{F}_7^\\times$; going through the monic polynomials of degree $4$ gives"),
("The lemmas are proved by hand. The lattice enumerations use floating point with\ncertificates. The searches for the elements of order $2$ and $3$ are in integer arithmetic.",
 "The lemmas are proved by hand, and selected arithmetic consequences have an abstract Lean 4 counterpart (Section 8). The lattice enumerations use floating point with\ncertificates; the combinatorial filters and the searches for the elements of order $2$ use integer arithmetic, while the restricted order-3 enumerations use the certified floating-point enumeration."),
("Nothing here has been checked by another person outside the automated verification recorded in §8.",
 "Nothing here has been checked by another person (outside the automated verification recorded in §8, which consists of machine runs and model reviews, not a human referee)."),
("the identification is by these numbers and by the group,",
 "the identification is by these numbers and by the group (no canonical-form comparison with a representative constructed independently from [CP17] is recorded in the supplement),"),
("with counters for the numbers of lines and points of each type in place of the histograms,",
 "with counters for the numbers of lines and points of each type in place of the histograms (the line-type counters are fixed to the distribution; the point-type counts remain variables),"),
("Theorem 4.7 were made with one program and one basis each.",
 "Theorem 4.7 were made with one program; 52 of them were repeated on a second basis (§4.4(vi))."),
("element of order $7$ with $8$ fixed points the three levels", "element of order $7$ of Jordan type $(3,1)$ (8 fixed points; the type $(2,2)$ also has 8 fixed points) the three levels"),
]
for a,b in reps:
    if a in body:
        body = body.replace(a,b)

body = body.replace("Nothing here has been checked by another person.", "Nothing here has been checked by another person outside the automated verification recorded in §8.")
body = body.replace("the hand lemmas of Sections 2, 4 and 5 have a Lean counterpart in the abstract form described in §8, and no computational result is formalised.",
                    "some arithmetic steps of the hand lemmas of Sections 4 and 5 and the abstract lemmas of Section 2 and Lemma 5.5 appear as Lean statements in the abstract form described in §8; the geometric reductions, several clauses and every computational result are not formalised.")
body = body.replace("run was repeated with every answer of the solver verified by the proof checker. Last column: the number of distributions of the second route.",
                    "run was repeated with every answer of the solver verified by the proof checker in the initial run (the 8 pairs marked ${}^{p}$); the completing run recorded in §8 extended the checked proofs to all 13 pairs (10 685 cases). Last column: the number of distributions of the second route.")

body = body.replace('is $2^9 3^4 5^2 7^6 19$', 'is $2^{10} 3^4 5^2 7^6 19$')
body = body.replace(
    "for $8$ of the thirteen problems every answer of the solver was verified by a separate proof checker, for the others the answer of the solver is used as it is, and all thirteen are confirmed by the second route.",
    "for all thirteen problems every answer of the solver was verified by a separate proof checker, and all thirteen are confirmed by the second route.")
body = body.replace(
    "was verified with a checker written for this purpose (`rupcheck.c`, a forward check by unit\npropagation, tested on valid and invalid proofs): $288$ calls, with the same results.",
    "was verified with a checker written for this purpose (`rupcheck.c`, a forward check by unit\npropagation, tested on valid and invalid proofs): $288$ calls, with the same results. In the completing run\nrecorded in §8 the remaining five pairs were proof-checked the same way; all $10\\,685$ cases of the thirteen\nproblems now have a verified proof.")
body = body.replace(
    "Step 2 was repeated for $8$ of the $13$ pairs with every answer of the solver verified by a proof checker ($288$ solver calls).",
    "Step 2 was repeated for $8$ of the $13$ pairs with every answer of the solver verified by a proof checker ($288$ solver calls), and after the completing run of §8 for all $13$ pairs ($10\\,685$ cases).")
body = body.replace(
    "In Section 5.2, step 2 rests on the answer “no further solution” of the SAT solver for the $5$ pairs without checked proofs (numbers 4, 5, 6, 7, 11 of Table 6), and on one\nencoding of the types,",
    "In Section 5.2, step 2 rested on the answer “no further solution” of the SAT solver for the $5$ pairs without checked proofs (numbers 4, 5, 6, 7, 11 of Table 6); these were proof-checked in the completing run of §8, so every solver answer now has a verified proof. Step 2 still rests on one encoding of the types,")
body = body.replace(
    "No part of the paper has been read or rerun by another person, and none of it is formalised.",
    "No part of the paper has been read or rerun by another person; the hand lemmas of Sections 2, 4 and 5 have a Lean counterpart in the abstract form described in §8, and no computational result is formalised.")

body = body.replace("In Section 5.2, step 2 rests on the answer “no further solution” of the SAT solver for the $5$ pairs without checked proofs (numbers 4, 5, 6, 7, 11 of Table 6), and on one\nencoding of the types, which was written once and is shared by all routes;",
                    "In Section 5.2, step 2 was proof-checked for all thirteen pairs in the completing run of §8 ($10\\,685$ cases); it rests on one\nencoding of the types, which was written once and is shared by all routes;")
body = body.replace("In Section 5.2, step 2 rested on the answer “no further solution” of the SAT solver for the $5$ pairs without checked proofs (numbers 4, 5, 6, 7, 11 of Table 6); these were proof-checked in the completing run of §8, so every solver answer now has a verified proof. Step 2 still rests on one\nencoding of the types,",
                    "In Section 5.2, step 2 was proof-checked for all thirteen pairs in the completing run of §8 ($10\\,685$ cases); it rests on one\nencoding of the types,")
body = body.replace("The enumerations of\nTheorem 4.7 were made with one program and one basis each.",
                    "The enumerations of\nTheorem 4.7 were made with one program; 52 of them were repeated on a second basis (§4.4(vi)).")
body = body.replace('## 7. What was checked, and what was not', '## 7. What was checked, what was not, and limits')
# split at Literature searched
marker = '## 8. Literature searched'
i = body.index(marker)
head = body[:i]
tail = body[i:]
tail = tail.replace('## 8. Literature searched', '## 9. Prior art: literature searched', 1)
tail = tail.replace('### 8.1 Supplement\n\nThe supplement', '**Supplement.** The supplement', 1)
# drop the draft acknowledgement subsection
j = tail.find('### 8.2 Acknowledgement')
if j >= 0:
    tail = tail[:j]
# remove duplicate 'Supplement' block paragraph? keep it; it's evidence
tail = tail.strip()

# ---- acknowledgements (verbatim canonical) ----
ack = """## 10. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts, to run the prior-art searches, the numerical checks and the verification battery, and to draft this paper. The research idea, the choice of problem and the direction of the work were the author's, and the assistant worked under the author's direction throughout. The author reviewed the paper, checked each numbered statement against its informal counterpart by hand, and takes responsibility for all content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean formalisation, the paper says so in its verification section.
"""

title = "# Cameron–Liebler line classes of PG(3,7) with parameter 25 and a non-trivial stabiliser, with a Lean 4 core"
block = "*Final version, 2026-12-23. House format of the author's manuscript of 22 December 2026. Prior-art gate, supplement reproduction with the proof check split over two machines, Lean battery (layers 1–9), independent full-remit review (layer 12), blind restatement (layer 13) and layers 14–15 applied. The Lean core is pinned at commit `4dc41c5`, at which the battery ran (with layer-8b non-vacuity witnesses); the deposit is pinned by its SHA256SUMS.*"

doc = title + '\n\n' + block + '\n\n## Abstract\n\n' + abstract + '\n\n' + head.strip() + '\n\n' + ver.strip() + '\n\n' + tail + '\n\n' + ack + '\n## References\n\n' + refs + '\n'
# unicode fixes for text produced by the converter
doc = doc.replace(' \\u25a1', ' *q.e.d.*').replace('\u25a1', '*q.e.d.*')
doc = doc.replace('–', '–')
doc = doc.replace("Nothing here has been checked by another person outside the automated verification recorded in §8.",
    "Nothing here has been checked by another person outside the automated verification recorded in §8 (which consists of machine runs and model reviews, not a human referee).")
doc = doc.replace("No part of the paper has been read or rerun by another person; the hand lemmas of Sections 2, 4 and 5 have a Lean counterpart in the abstract form described in §8, and no computational result is formalised.",
    "No part of the paper has been read or rerun by another human referee; outside the automated verification of §8 (machine runs and model reviews), the only Lean statements are the abstract arithmetic and combinatorial ones listed there, and no computational result is formalised.")
doc = doc.replace("In Section 5.2, step 2 rested on the answer “no further solution” of the SAT solver for the $5$ pairs without checked proofs (numbers 4, 5, 6, 7, 11 of Table 6); these were proof-checked in the completing run of §8, so every solver answer now has a verified proof. Step 2 still rests on one encoding of the types,",
    "In Section 5.2, step 2 was proof-checked for all thirteen pairs in the completing run of §8 ($10\\,685$ cases); it rests on one encoding of the types,")
doc = doc.replace("(between $14$ and $50$ of them for the types here). The lattice they generate", ". The lattice they generate")
doc = doc.replace("subsets, so there are $72$ different patterns up to the normaliser.",
    "subsets, so there are $72$ different patterns up to the subgroup of the normaliser that fixes each of the two lines (the full normaliser also interchanges the lines and would identify some of them, leaving $38$; searching all $72$ is a harmless over-count).")
doc = doc.replace("$[EE'\\in X]$ this gives $48$ patterns on the fixed lines up to the normaliser of $\\langle g\\rangle$, which induces\n$\\mathrm{PGL}(2,7)$ on $L$, with $10$ orbits on subsets.",
    "$[EE'\\in X]$ this gives $48$ patterns on the fixed lines up to the subgroup of the normaliser of $\\langle g\\rangle$ fixing $E$ and $E'$, which induces $\\mathrm{PGL}(2,7)$ on $L$ with $10$ orbits on subsets (the full normaliser also interchanges $E$ and $E'$, identifying the two unequal constant patterns and leaving $44$ patterns, $10$ feasible for $x=25$; searching all $48$ is a harmless over-count).")
doc = doc.replace("The centraliser of $j$ induces\n$\\mathrm{PGL}(2,7)\\times\\mathrm{PGL}(2,7)$ on $L_1\\cup L_2$, so each pair of multisets is placed on the points of\n$L_1$ and $L_2$ in all ways up to this group.",
    "The subgroup of the centraliser of $j$ preserving $L_1$ and $L_2$ induces\n$\\mathrm{PGL}(2,7)\\times\\mathrm{PGL}(2,7)$ on $L_1\\cup L_2$, so each pair of multisets is placed on the points of\n$L_1$ and $L_2$ in all ways up to this group (the full centraliser in $\\mathrm{PGL}(4,7)$ also contains the interchange of the two eigenlines and is larger; the final expansion of the classes uses the full centraliser, so searching the larger list is a harmless over-count).")
doc = doc.replace("the box conditions used for $0/1$ problems by Ritter and by\nWassermann [Wa25]", "the box conditions used for $0/1$ problems by\nWassermann [Wa25] (after Ritter)")
doc = doc.replace("Every one of the six classes is fixed by a homology of order $2$\n(Table 2). So a seventh class with $x=25$ would have no collineation at all,",
    "Every one of the six classes is fixed by a homology of order $2$\n(Table 2). Thus, by Theorem 1.1, a seventh class with $x=25$ would have no collineation at all,")
doc = doc.replace("The abstract\nstatements", "The abstract statements")
doc = doc.replace("the other kind provides, and this is repeated.",
    "the other kind provides, and this is repeated. The lists and the reduction are computed by `hom2.py`; the pair counts and the certificates are checked by `hom2_farkas.py`.")
doc = doc.replace("## 7. What was checked, what was not, and limits\n",
    "## 7. What was checked, what was not, and limits\n\nThroughout, a theorem marked (computation) or (computer-assisted) is a checked computation; the lemmas and corollaries without the mark are proved in prose, with the selected Lean arithmetic steps listed in §8. Citations are in brackets.\n")
doc = doc.replace("derived class, and it is obtained from $\\mathsf{BD}$ by exchanging the $49$ lines on a point outside a plane on it with the $49$ lines of the plane off the point.",
    "derived class of the Bruen–Drudge class [GMP18]; its numbers $n_P$ and $m_\\pi$ are in Table 1.")
doc = doc.replace("(between $14$ and $50$ of them for the types here). The lattice they generate", ". The lattice they generate")
doc = doc.replace("$f$ a form of degree $p-1$ and $\\tilde f$ an\ninteger lift. For the invariant vectors",
    "$f$ a form of degree $p-1$ and $\\tilde f$ an\norbit-constant integer lift (the representative in $\\{0,\\dots,6\\}$ of each value). The orbit rows already span the\nrational space; for the invariant vectors")
doc = doc.replace("The lattice they generate consists of invariant integer vectors\nof the row space, and it is all of them as soon as it is saturated in $\\mathbb{Z}^k$.",
    "The lattice they generate consists of invariant integer vectors\nof the row space, and it is all of them as soon as it is saturated in $\\mathbb{Z}^k$ (the orbit rows already give the\nrational space).")
doc = doc.replace("Generators of $N$ are obtained as random invertible solutions $Z$ of the linear equations $Zg=g^eZ$ over $\\mathbb{F}_7$, and\nthe action on the line orbits gives the orbits of $N$ on the list.",
    "Generators of $N$ are obtained as random invertible solutions $Z$ of the linear equations $Zg=\\lambda g^eZ$ over $\\mathbb{F}_7$ (for a scalar $\\lambda\\in\\mathbb{F}_7^\\times$), and\nthe action on the line orbits gives the orbits of the subgroup generated by the solutions found (the class counts are checked against eq. (2) for the full normaliser or centraliser).")
doc = doc.replace("is solved with CP-SAT [ortools] in exact integer arithmetic. It is much slower than",
    "is solved with CP-SAT [ortools] on the integer model (an exact integer formulation; the solver's internal arithmetic is not a certificate). It is much slower than")
doc = doc.replace("It is much slower than\nthe lattice enumeration, but where it finishes it certifies the count.",
    "It is much slower than\nthe lattice enumeration, but where it finishes it gives an independent complete count for the model.")
doc = doc.replace("the counting system of step 1 were listed with CP-SAT [ortools], which works in exact integer arithmetic:",
    "the counting system of step 1 were listed with CP-SAT [ortools] on an exact integer model:")
doc = doc.replace("(the line-type counters are fixed to the distribution; the point-type counts remain variables)",
    "(the line-type counters are fixed to the distribution; the point-type counts remain free variables, quantified existentially by the formula)")
doc = doc.replace("The theorem can be read from the other side. Every one of the six classes is fixed by a homology of order $2$\n(Table 2). Thus, by Theorem 1.1, a seventh class with $x=25$ would have no collineation at all, and it could not be found by\nany search that prescribes a group.",
    "The theorem can be read from the other side. By Theorem 1.1, a seventh class with $x=25$ would have a trivial stabiliser\nand could not be found by any search that prescribes a group (every one of the six classes is fixed by a homology of\norder $2$, Table 2).")
doc = doc.replace("The classes with\n$x\\le2$ are the *trivial* ones: a star, a plane, and the union of a star and a plane that are not incident.",
    "The nonempty classes with\n$x\\le2$ are the *trivial* ones: a star, a plane, and the union of a star and a plane that are not incident (the empty\nclass has $x=0$).")
doc = doc.replace("hence a conic by Segre's theorem","hence a conic by Segre's theorem [Seg55]")
doc = doc.replace("All thirteen problems were decided (Table 6; CaDiCaL [cadical],","All thirteen problems were decided (Table 6; CaDiCaL [cadical] through PySAT [pysat],")
doc = doc.replace("for all thirteen problems every answer of the solver was verified by a separate proof checker, and all thirteen are confirmed by the second route.",
    "for all thirteen problems the solver's refutation of every case (after blocking the models found) was verified by a separate proof checker, and all thirteen are confirmed by the second route; the models and blocking clauses themselves are not certified by that checker (Section 7).")
doc = doc.replace("In Section 5.2, step 2 was proof-checked","In Section 5.2, step 2 was proof-checked")
doc = doc.replace("derived class, and it is obtained from $\\mathsf{BD}$ by exchanging the $49$ lines on a point outside a plane on it with\nthe $49$ lines of the plane off the point.",
    "derived class of the Bruen–Drudge class [GMP18]; its numbers $n_P$ and $m_\\pi$ are in Table 1.")
doc = doc.replace("the identification is by these numbers and by the group (no canonical-form comparison with a representative constructed independently from [CP17] is recorded in the supplement), which contains the group of\norder $q^2(q+1)=392$ of [CP17, Proposition 3.10] with index $2$.",
    "the identification is by these numbers and by the group, which contains the group of\norder $q^2(q+1)=392$ of [CP17, Proposition 3.10] with index $2$ (no canonical-form comparison with a representative constructed independently from [CP17] is recorded in the supplement).")
doc = doc.replace("the $H$-invariant forms of degree $6$\n. The lattice", "the $H$-invariant forms of degree $6$. The lattice")
for a,b in (("$\\mathsf{BD}$$^*$","$\\mathsf{BD}^*$"),("$\\mathsf{D}$$^*$","$\\mathsf{D}^*$"),("$\\mathsf{CP}$$^*$","$\\mathsf{CP}^*$")):
    doc = doc.replace(a,b)
doc = doc.replace("$3.8\\cdot10^{6 h}$", "$3.8\\cdot10^{6}$ (half tree)")
doc = doc.replace("$10^{6 h}$", "$10^{6}$ (half tree)")
# Proposition 3.2: number the fixed-point-free involution statement
doc = doc.replace("**Involutions without fixed points.** The last row of Table 3 belongs to Section 5: for",
    "**Proposition 3.2 (computation).** The last row of Table 3 belongs to Section 5: for")
doc = doc.replace("an involution without fixed points the lattice has $d_H=2$, so it fixes no class with an odd parameter.",
    "an involution without fixed points the lattice has $d_H=2$, so it fixes no class with an odd parameter (in particular none with $x=25$).")
doc = doc.replace("2 & $0$, $50$ & -- & $0$ & Section 3 \\\\", "2 & $0$, $50$ & -- & $0$ & Proposition 3.2 \\\\")
doc = doc.replace("If the order is $2$, then $g$ has fixed points because $25$ is odd (Section 3),", "If the order is $2$, then $g$ has fixed points because $25$ is odd (Proposition 3.2),")
# Corollary 4.8 label
doc = doc.replace("**Corollary 4.8.**", "**Corollary 4.8 (deduction from the computations of Theorems 4.4, 4.6 and 4.7).**")
# §6 order-5 wording
doc = doc.replace("no class with $x\\in\\{18,21,24\\}$ is fixed by an element of\norder $5$, $7$ or $19$ (lattice enumerations),",
    "no class with $x\\in\\{18,21,24\\}$ is fixed by an element of\norder $5$, $7$ or $19$ (lattice enumerations; for order $5$ the value $d_H=5$ already excludes these $x$),")
# reviewer names without versions
doc = doc.replace("four automated reviewer models (Astra 6.3, Opus 5.5, Fable 5.2, Argon)", "four automated reviewer models (Astra, Opus, Fable, Argon)")
doc = doc.replace("| 2 | $0$, $50$ | – | $0$ | Section 3 |", "| 2 | $0$, $50$ | – | $0$ | Proposition 3.2 |")
doc = doc.replace("because $25$ is odd (Section 3)", "because $25$ is odd (Proposition 3.2)")
# --- round 2 review fixes ---
doc = doc.replace("**Lemma 2.2 (Gavrilyuk and Mogilnykh [GMo14, Lemma 4]).**", "**Lemma 2.2 (Gavrilyuk and Mogilnykh [GMo14, Lemma 4]).**")
doc = doc.replace("(4) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.",
    "(4) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.\nWe refer to these four clauses as Lemma 2.2(i)–(iv).")
doc = doc.replace("(1), (2), (4) of Lemma 2.2, the pattern $t'$ of $L_2$ obtained from (c) satisfies (1), (2), (4) and the parity",
    "Lemma 2.2(i), (ii), (iv), the pattern $t'$ of $L_2$ obtained from (c) satisfies Lemma 2.2(i), (ii), (iv) and the parity")
doc = doc.replace("Conditions (1), (2) and (4) must have a solution $(\\gamma,\\gamma')$.",
    "Conditions Lemma 2.2(i), (ii) and (iv) must have a solution $(\\gamma,\\gamma')$.")
doc = doc.replace("and (1), (2), (4) must have a solution in these four integers.",
    "and Lemma 2.2(i), (ii), (iv) must have a solution in these four integers.")
doc = doc.replace("without the identities (2) and (4) for $L_2$", "without the identities Lemma 2.2(ii) and (iv) for $L_2$")
doc = doc.replace("With (d), the identities (2) and (4) of Lemma 2.2 for the line $CP$", "With (d), the identities Lemma 2.2(ii) and (iv) for the line $CP$")
doc = doc.replace("Lemma 2.2(3)", "Lemma 2.2(iii)")
doc = doc.replace("**Theorem 4.7 (Lemma 2.2, the modular equality and computation).**", "**Theorem 4.7 (Lemmas 4.3, 2.2, 2.1, the modular equality and computation).**")
doc = doc.replace("**Proposition 5.4 (computation).**", "**Proposition 5.4 (computation; uses the modular equality).**")
doc = doc.replace("**Theorem 5.6 (computation; Lemmas 2.2, 2.1, 5.3 and 5.5).**", "**Theorem 5.6 (computation; Lemmas 2.2, 2.1, 5.3, 5.5, Proposition 5.4 and the modular equality).**")
doc = doc.replace("**Corollary 4.8 (deduction from the computations of Theorems 4.4, 4.6 and 4.7).**", "**Corollary 4.8 (computer-assisted; deduction from the computations of Theorems 4.4, 4.6 and 4.7).**")
doc = doc.replace("For the other two types no lattice and no floating\npoint is used: everything is integer arithmetic on the numbers $n_P$, and the last test is that of\nLemma 2.1.",
    "For the other two types no result depends on floating\npoint: the search is in integer arithmetic on the numbers $n_P$ (the Farkas vectors of §5.2 are found in floating point and\nverified exactly), and the last test is that of Lemma 2.1.")
doc = doc.replace("would have a trivial stabiliser\nand could not be found by any search that prescribes a group", "would have a trivial stabiliser\nand could not be found by any search that prescribes a group of collineations")
doc = doc.replace("if no line $l$ contains three points $a$, $b$, $c$ of the set", "if no line $l$ contains three points $a$, $b$, $c$ of the set")
doc = doc.replace("$d$, $e$ are collinear. *q.e.d.*\n\nLet $v$ be a label", "$d$, $e$ are collinear. If no line contains three points of the set, any four points of it form a quadrangle. *q.e.d.*\n\nLet $v$ be a label")
doc = doc.replace("run was repeated with every answer of the solver verified by the proof checker in the initial run (the 8 pairs marked ${}^{p}$); the completing run recorded in §8 extended the checked proofs to all 13 pairs (10 685 cases).",
    "run was repeated with every answer of the solver verified by the proof checker (in the initial run for the 8 pairs marked ${}^{p}$; the completing run recorded in §8 extended the checked proofs to all 13 pairs, 10 685 cases).")
doc = doc.replace("*Proof (How it is obtained).*", "*Proof.*")
doc = doc.replace("*Proof (Proof of Theorem 1.1).*", "*Proof.*")
doc = doc.replace("the $H$-invariant forms of degree $6$\n. The lattice", "the $H$-invariant forms of degree $6$. The lattice")
doc = doc.replace("No part of the paper has been read or rerun by another human referee; outside the automated verification of §8 (machine runs and model reviews), the only Lean statements are the abstract arithmetic and combinatorial ones listed there, and no computational result is formalised.",
    "No part of the paper has been read or rerun by another human referee. Outside the automated verification of §8 (machine runs and model reviews), the only Lean statements are the abstract arithmetic and combinatorial ones listed there, and no computational result is formalised.")
doc = doc.replace("The exactness of the certificates rests on Python's rational arithmetic.", "The exactness of the certificates rests on Python's rational arithmetic; the correctness of `rupcheck.c` and of nauty's canonical forms is trusted.")
doc = doc.replace("any search that prescribes a group.", "any search that prescribes a group of collineations.")
doc = doc.replace("no class with $x\\in\\{18,21,24\\}$ is fixed by an element of\norder $5$, $7$ or $19$ (lattice enumerations; for order $5$ the value $d_H=5$ already excludes these $x$),",
    "no class with $x\\in\\{18,21,24\\}$ is fixed by an element of\norder $5$, $7$ or $19$ (the same lattice files with $x=18,21,24$ in the supplement; for order $5$ the value $d_H=5$ already excludes these $x$),")
doc = doc.replace("the bridge module supplies the three named restatements and the 15 aliases",
    "the bridge module supplies the three definitional restatements and the 15 aliases; five of the eight inventory notions (`Setup`, `Inc`, `lnPts`, `ptLines`, `IsQuad`) have no separate bridge")
doc = doc.replace("The frozen revision was dispatched concurrently to four independent reviewer families with the same full remit;",
    "The frozen revision was dispatched concurrently to four reviewer models with the same full remit and, after the round-1 corrections, the revised text was re-reviewed (round 2);")
doc = doc.replace("(1) $0\\le t(Q,\\sigma)\\le q$;", "(i) $0\\le t(Q,\\sigma)\\le q$;")
doc = doc.replace("(2) $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;", "(ii) $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;")
doc = doc.replace("(3) $t(Q,\\sigma)=r_Q+c_\\sigma$ for suitable numbers $r_Q$, $c_\\sigma$;", "(iii) $t(Q,\\sigma)=r_Q+c_\\sigma$ for suitable numbers $r_Q$, $c_\\sigma$;")
doc = doc.replace("(4) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.", "(iv) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.")
doc = doc.replace("\\textup{(1)} $0\\le t(Q,\\sigma)\\le q$;", "\\textup{(i)} $0\\le t(Q,\\sigma)\\le q$;")
doc = doc.replace("\\textup{(2)} $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;", "\\textup{(ii)} $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;")
doc = doc.replace("\\textup{(3)} $t(Q,\\sigma)=r_Q+c_\\sigma$", "\\textup{(iii)} $t(Q,\\sigma)=r_Q+c_\\sigma$")
doc = doc.replace("\\textup{(4)} $\\sum t(Q,\\sigma)^2=", "\\textup{(iv)} $\\sum t(Q,\\sigma)^2=")
doc = doc.replace("The sums are over the $(q+1)^2$ pairs $(Q,\\sigma)$.", "The sums are over the $(q+1)^2$ pairs $(Q,\\sigma)$.")
doc = doc.replace("\\textup{(1)} $0\\le t(Q,\\sigma)\\le q$;", "\\textup{(i)} $0\\le t(Q,\\sigma)\\le q$;")
doc = doc.replace("\\textup{(2)} $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;", "\\textup{(ii)} $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;")
doc = doc.replace("\\textup{(3)} $t(Q,\\sigma)=r_Q+c_\\sigma$", "\\textup{(iii)} $t(Q,\\sigma)=r_Q+c_\\sigma$")
doc = doc.replace("\\textup{(4)} $\\sum t(Q,\\sigma)^2=", "\\textup{(iv)} $\\sum t(Q,\\sigma)^2=")
doc = doc.replace("The sums are over the $(q+1)^2$ pairs $(Q,\\sigma)$.",
    "The sums are over the $(q+1)^2$ pairs $(Q,\\sigma)$. We refer to these four clauses as Lemma 2.2(i)–(iv).")
doc = doc.replace("Here (3) is a form of (1), and (4) is quadratic in the class.",
    "Here Lemma 2.2(iii) is a form of equation (1), and Lemma 2.2(iv) is quadratic in the class.")
doc = doc.replace("The last pass, for Theorem 1.1 as it is stated here", "The author's last pass, for Theorem 1.1 as it is stated here")
doc = doc.replace("which contains $\\mathbf 1$. *q.e.d.*\n\nSo a class with parameter $x$ fixed",
    "which contains $\\mathbf 1$. The converse does not fix the parameter: for $w\\equiv x$ the larger sum is empty; the computations below check the size condition $|X|=57x$ as well. *q.e.d.*\n\nSo a class with parameter $x$ fixed")
doc = doc.replace("taken from the run for the elements of order $6$", "taken from the run for the elements of order $6$ (the order-$6$ run is in the supplement, `sym_q7_r6_*` files)")
doc = doc.replace("and a class of Cossidente and Pavese [CP17, Theorem 3.9]","and a class of Cossidente and Pavese [CP17, Theorem 3.9] (attribution by its numbers, §2)")
doc = doc.replace("For each of the three labellings the second stage finds exactly three classes, and they are copies of $\\mathsf{BD}$, of $\\mathsf{D}$ and of $\\mathsf{CP}$, respectively.",
    "Over the labelling of $\\mathsf{BD}$ (respectively $\\mathsf{D}$, $\\mathsf{CP}$) the second stage finds exactly three classes, all copies of $\\mathsf{BD}$ (respectively $\\mathsf{D}$, $\\mathsf{CP}$).")
doc = doc.replace("four automated reviewer models (Astra 6.3, Opus 5.5, Fable 5.2, Argon)","four reviewer models")
doc = doc.replace("Nothing here has been checked by another person outside the automated verification recorded in §8 (which consists of machine runs and model reviews, not a human referee).",
    "Apart from the automated verification recorded in §8 (machine runs and model reviews), the paper has been checked by the author only; no independent human referee has read it.")
doc = doc.replace("with exactly $57x$ lines of the larger sum (equivalently $\\sum_P w_P=456x$).",
    "with exactly $57x$ lines of the larger sum (equivalently $\\sum_P w_P=456x$). Indeed $NN^{\\mathsf T}=q(q+1)I+J$ is invertible over $\\mathbb{Q}$, so the weights are unique; and $57\\sum_Pw_P=2850\\cdot8x+56|Y|$ shows that $|Y|=57x$ is equivalent to $\\sum_Pw_P=456x$.")
doc = doc.replace("with\n$\\omega\\ne\\omega'$ of order $r$;", "with\n$\\omega,\\omega'$ both of order $r$ and $\\omega\\ne\\omega'$;")
doc = doc.replace("orbit-constant integer lift (the representative in $\\{0,\\dots,6\\}$ of each value).",
    "integer lift (for $p=7$, the representative in $\\{0,\\dots,6\\}$ of each value; for an invariant form this lift is orbit-constant).")
doc = doc.replace("the $H$-invariant classes with parameter $x$ are the $0/1$ vectors $y\\in\\mathbb{Z}^k$ in one\ncoset of a lattice of rank $s-1$,",
    "the $H$-invariant classes with parameter $x$, when $d_H\\mid x$ (otherwise the parameter fibre is empty), are the $0/1$ vectors $y\\in\\mathbb{Z}^k$ in one\ncoset of a lattice of rank $s-1$,")
doc = doc.replace("in the projected coset (an exact rational solve), and then", "in the projected coset (an exact rational solve with integral coordinates in a lattice basis), and then")
doc = doc.replace("decided in two ways", "decided in at least two ways")
doc = doc.replace("run was repeated with every answer of the solver verified by the proof checker (in the initial run for the 8 pairs marked ${}^{p}$; the completing run recorded in §8 extended the checked proofs to all 13 pairs, 10 685 cases).",
    "residual unsatisfiability proof of every encoded case was checked (in the initial run for the 8 pairs marked ${}^{p}$; the completing run recorded in §8 extended the checked proofs to all 13 pairs, 10 685 cases).")
doc = doc.replace("Step 2 was repeated for $8$ of the $13$ pairs with every answer of the solver verified by a proof checker ($288$ solver calls), and after the completing run of §8 for all $13$ pairs ($10\\,685$ cases).",
    "Step 2 was repeated for $8$ of the $13$ pairs with the residual unsatisfiability proof of every encoded case  checked by a proof checker ($288$ solver calls), and after the completing run of §8 for all $13$ pairs ($10\\,685$ cases).")
doc = doc.replace("fixed by such an involution is one of the six classes of Table 1.", "fixed by such an involution is equivalent under $G$ to one of the six representatives of Table 1.")
doc = doc.replace("So a class with $x=25$ that is fixed by a homology of order $2$ is one\nof the six classes.", "So a class with $x=25$ that is fixed by a homology of order $2$ is equivalent under $G$ to one of the six representatives.")
doc = doc.replace("then $X$ is one of the six classes by", "then $X$ is equivalent to one of the six classes by")
doc = doc.replace("and $X$ is one of the six classes by Theorem 5.2 or by", "and $X$ is equivalent to one of the six classes by Theorem 5.2 or by")
doc = doc.replace("is also its complement.", "is equivalent under $G$ to its complement.")
doc = doc.replace("statements on elations, on the orders $7$ and $19$ and on the involutions without fixed points are proved by hand in [Ba26e; Ba26g];",
    "hand proofs of [Ba26e; Ba26g] cover elations, the order-$19$ case, the order-$7$ types $(4)$ and $(2,2)$ and the involutions without fixed points (the list for the type $(3,1)$ is added here);")
doc = doc.replace("is one\nof the six classes of Table 1.", "is equivalent under $G$ to one\nof the six representatives of Table 1.")
doc = doc.replace("${}^{p}$: the\nresidual unsatisfiability proof", "${}^{p}$: the\nresidual unsatisfiability proof").replace("; ${}^{p}$: the\nresidual unsatisfiability proof of every encoded case was checked", "; ${}^{p}$: the\nresidual unsatisfiability proof of every encoded case was checked")
doc = doc.replace("${}^{p}$: the", "${}^{p}$: the")
doc = doc.replace("run was repeated with the residual unsatisfiability proof", "run was repeated with the residual unsatisfiability proof")
doc = doc.replace("(1) $0\\le t(Q,\\sigma)\\le q$;\n(2) $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;\n(3) $t(Q,\\sigma)=r_Q+c_\\sigma$ for suitable numbers $r_Q$, $c_\\sigma$;\n(4) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.\nThe sums are over the $(q+1)^2$ pairs $(Q,\\sigma)$. We refer to these four clauses as Lemma 2.2(i)–(iv).",
    "(i) $0\\le t(Q,\\sigma)\\le q$;\n(ii) $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;\n(iii) $t(Q,\\sigma)=r_Q+c_\\sigma$ for suitable numbers $r_Q$, $c_\\sigma$;\n(iv) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.\nThe sums are over the $(q+1)^2$ pairs $(Q,\\sigma)$.")
doc = doc.replace("The last row of Table 3 belongs to Section 5: for\nan involution without fixed points the lattice has $d_H=2$, so it fixes no class with an odd parameter (in particular none with $x=25$).",
    "Let $g$ be an involution of $\\mathrm{PGL}(4,7)$ without fixed points. For the lattice of $g$-invariant integer vectors the last row of Table 3 gives $d_H=2$, so $g$ fixes no class with an odd parameter (in particular none with $x=25$).")
doc = doc.replace("was also taken from the run for the\nelements of order $6$ and passed through the tests directly (`filter_known.py`).",
    "was also taken from the run for the elements of order $6$ (the order-$6$ run is in the supplement, `sym_q7_r6_*` files) and passed through the tests directly (`filter_known.py`).")
doc = doc.replace("no class with $x\\in\\{18,21,24\\}$ is fixed by an element of order $5$, $7$ or $19$ (lattice\nenumerations),",
    "no class with $x\\in\\{18,21,24\\}$ is fixed by an element of order $5$, $7$ or $19$ (the same lattice files with $x=18,21,24$ in the supplement; for order $5$ the value $d_H=5$ excludes these $x$),")
doc = doc.replace("derived class of the Bruen–Drudge class [GMP18]; its numbers $n_P$ and $m_\\pi$ are in Table 1.",
    "derived class of the Bruen–Drudge class [GMP18]; its numbers $n_P$ and $m_\\pi$ are in Table 1 (attribution by invariants; a canonical-form comparison with a construction from [GMP18] is not recorded, as for $\\mathsf{CP}$).")
doc = doc.replace("(1) $0\\le t(Q,\\sigma)\\le q$;", "(i) $0\\le t(Q,\\sigma)\\le q$;")
doc = doc.replace("(2) $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;", "(ii) $\\sum t(Q,\\sigma)=(q+1)x+(q^2-1)\\chi$;")
doc = doc.replace("(3) $t(Q,\\sigma)=r_Q+c_\\sigma$ for suitable numbers $r_Q$, $c_\\sigma$;", "(iii) $t(Q,\\sigma)=r_Q+c_\\sigma$ for suitable numbers $r_Q$, $c_\\sigma$;")
doc = doc.replace("(4) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.", "(iv) $\\sum t(Q,\\sigma)^2=(x-\\chi)^2+q(x-\\chi)+\\chi q^2(q+1)$.")
doc = doc.replace(" We refer to these four clauses as Lemma 2.2(i)–(iv).", "")
doc = doc.replace('**Lemma 2.2 (Gavrilyuk and Mogilnykh {[GMo14, Lemma 4).** }]', '**Lemma 2.2 (Gavrilyuk and Mogilnykh [GMo14, Lemma 4]).**')
doc = re.sub(r'\\textup\{([^}]*)\}', r'\1', doc)
def _headclean(line):
    if not line.startswith('#'): return line
    h = line.replace('$', '')
    h = re.sub(r'\\(?:mathrm|mathsf|mathbb|mathcal)\{([^}]*)\}', r'\1', h)
    return h
doc = '\n'.join(_headclean(l) for l in doc.splitlines())
open(sys.argv[2] if len(sys.argv) > 2 else 'AFM/PaperPG37X25/PAPER.md', 'w', encoding='utf-8').write(doc)
print('wrote PAPER.md', len(doc), 'chars')
