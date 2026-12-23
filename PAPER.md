# Cameron–Liebler line classes of PG(3,7) with parameter 25 and a non-trivial stabiliser, with a Lean 4 core

*Final version, 2026-12-23. House format of the author's manuscript of 22 December 2026. Prior-art gate, supplement reproduction with the proof check split over two machines, Lean battery (layers 1–9), independent full-remit review (layer 12), blind restatement (layer 13) and layers 14–15 applied. The Lean core is pinned at commit `4dc41c5`, at which the battery ran (with layer-8b non-vacuity witnesses); the deposit is pinned by its SHA256SUMS.*

## Abstract

A Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with parameter $25$ is a set of $1425$ lines that meets every line spread in $25$ lines. Three such classes are known up to collineations and dualities: the class of Bruen and Drudge, its derived class, and a class of Cossidente and Pavese. We show, with computer assistance, that these are the only ones with a non-trivial stabiliser: a class with parameter $25$ that is fixed by a collineation other than the identity is equivalent to one of the three or to the dual of one. The proof goes through the twelve conjugacy classes of subgroups of prime order of $\mathrm{PGL}(4,7)$. For the orders $5$, $7$ and $19$ the invariant classes are found by complete lattice enumerations with certified pruning. For the six types of elements of order $2$ and $3$ the unrestricted lattice enumerations are out of reach: the three order-$3$ types and the involution fixing two skew lines are settled by an argument on the fixed lines, the involution without fixed points by the value $d_H=2$ of a Smith normal form, and the homologies of order $2$ by counting arguments with exact certificates reducing to thirteen satisfiability problems; the main tools are the identities of Gavrilyuk and Mogilnykh for the pattern of a line and the modular equality of Gavrilyuk and Metsch; a second route through $403$ smaller problems gives the same answer for the homologies of order $2$ (partly uncertified, §7). In every case the number of invariant copies of each known class equals the number predicted from its stabiliser. Whether there is a class with parameter $25$ and trivial stabiliser is not decided, and neither are the parameters $21$ and $24$.

## 1. Introduction

A *Cameron–Liebler line class* with parameter $x$ of $\mathrm{PG}(3,q)$ is a set $X$ of lines that meets every line
spread in exactly $x$ lines; equivalently, its characteristic vector lies in the rational row space of the
point-line incidence matrix [CL82; Pe91]. It has $x(q^2+q+1)$ lines, its complement is a class with parameter
$q^2+1-x$, and its image under a duality of the space is a class with the same parameter. The nonempty classes with
$x\le2$ are the *trivial* ones: a star, a plane, and the union of a star and a plane that are not incident (the empty
class has $x=0$).
For $q\le5$ all classes are known [GMa18]. For $q=7$, Gavrilyuk and Matkin [GMa18] left the parameters
$18$, $21$, $24$ and $25$ (up to complements); there is no class with $x=18$ [Ba26b], and classes are known
only for $x=25=(q^2+1)/2$: the class of Bruen and Drudge [BD99], the class obtained from it by derivation
[GMP18; CP17], and a class of Cossidente and Pavese [CP17, Theorem 3.9] (attribution by its numbers, §2). We call them $\mathsf{BD}$, $\mathsf{D}$ and
$\mathsf{CP}$; their stabilisers in $\mathrm{PGL}(4,7)$ have orders $117600$, $2352$ and $784$. None of them is equivalent to its
dual under collineations, so up to collineations there are six classes (Table 1). Since $7$ is prime,
$\mathrm{PGL}(4,7)$ is the full collineation group of $\mathrm{PG}(3,7)$.

**Theorem 1.1 (computer-assisted).** Let $X$ be a Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with parameter $25$ whose stabiliser in $\mathrm{PGL}(4,7)$ is not
trivial. Then $X$ is equivalent under $\mathrm{PGL}(4,7)$ to one of the six classes $\mathsf{BD}$, $\mathsf{D}$, $\mathsf{CP}$, $\mathsf{BD}^*$, $\mathsf{D}^*$,
$\mathsf{CP}^*$ of Table 1.

So a further class with parameter $25$, if there is one, cannot be found by prescribing a group of collineations.
The theorem says nothing about classes with trivial stabiliser, and nothing about the parameters $21$ and $24$, for
which a class has trivial stabiliser by [Ba26a] (see Section 6 for what the present computations
confirm there).

**The proof.** A non-trivial stabiliser contains an element of prime order, and the order of $\mathrm{PGL}(4,7)$
is $2^{10} 3^4 5^2 7^6 19$. Up to conjugacy and powers there are twelve elements of prime order
(Table 2). For each of them, $g$ say, we determine all classes with $x=25$ that are fixed by $g$, and all
of them turn out to be copies of the six. The twelve cases are of very different difficulty.

- *Orders $5$, $7$, $19$* (Section 3). The classes fixed by $g$ are the $0/1$ points of a coset of a lattice [partD], and they are enumerated completely; the floating-point pruning of the enumeration is certified by interval arithmetic for each lattice.
- *Order $3$* (Section 4). The search trees are estimated at $10^{10}$ to $10^{14}$ nodes or more. Each of the three types is settled by restricting the fixed lines that a class can contain: by a lemma on pencils, by a search in the axis of a homology, and by the identities for the pattern of a line [GMo14] with the modular equality [GMe14].
- *Order $2$* (Section 5). An involution without fixed points fixes no class with odd parameter. For an involution that fixes two skew lines pointwise, the patterns of these two lines leave $40$ possibilities for the numbers of lines of the class on the $16$ fixed points and in the $16$ fixed planes, and an exact search over the fixed planes does the rest. For a homology of order $2$ the fixed lines are described by a set of lines of the axis; counting arguments, with exact certificates, leave thirteen possibilities for the numbers of points and lines with each label, and each of them is a satisfiability problem.

For every type and every known class $Y$, the number of copies of $Y$ fixed by $g$ must be
$t |C_G(g)|/|\mathrm{Stab}(Y)|$, where $t$ is the number of elements of $\mathrm{Stab}(Y)$ conjugate to $g$. In all
twelve cases the computation returns exactly these numbers and nothing else (Table 2).

**What kind of result this is.** The theorem is a computation, and Section 7 says what was
checked and what was not. The lemmas are proved by hand, and selected arithmetic consequences have an abstract Lean 4 counterpart (Section 8). The lattice enumerations use floating point with
certificates; the combinatorial filters and the searches for the elements of order $2$ use integer arithmetic, while the restricted order-3 enumerations use the certified floating-point enumeration. The satisfiability
problems were solved with CaDiCaL [cadical]; for all thirteen problems the solver's refutation of every case (after blocking the models found) was verified by a separate proof checker, and all thirteen are confirmed by the second route; the models and blocking clauses themselves are not certified by that checker (Section 7). The programs, the results and a script that checks
them are in the supplement. Apart from the automated verification recorded in §8 (machine runs and model reviews), the paper has been checked by the author only; no independent human referee has read it.

## 2. Preliminaries


**Notation.** $\mathrm{PG}(3,7)$ has $400$ points, $400$ planes and $2850$ lines; $G=\mathrm{PGL}(4,7)$. For a class $X$
with parameter $x$, $n_P$ is the number of lines of $X$ on the point $P$ and $m_\pi$ the number of lines of $X$ in
the plane $\pi$. For an incident pair $(P,\pi)$ let $p(P,\pi)$ be the number of lines of $X$ in the pencil of
$P$ and $\pi$. Then [GMo14]

$$
n_P+m_\pi=x+(q+1)\,p(P,\pi)\qquad\text{for every incident pair }(P,\pi).\tag{1}
$$

The *dual* $X^*$ of a class is its image under a polarity; it is determined up to equivalence. Brackets
denote truth values: $[l\in X]$ is $1$ if $l\in X$ and $0$ otherwise.

**Lemma 2.1.** For a Cameron–Liebler line class $X$ with parameter $x$ of $\mathrm{PG}(3,q)$ and every line $l$,
$\sum_{P\in l}n_P=(q+1)x+q(q+1) [l\in X]$. Conversely, if $w$ is an integer function on the points whose sum over
each line is $(q+1)x$ or $(q+1)x+q(q+1)$, then the lines of the larger sum form a Cameron–Liebler line class.


*Proof.* A line $l$ meets $(q+1)x+(q^2-1)[l\in X]$ lines of $X$ other than itself [GMo14], and $l$ is counted at each of
its $q+1$ points if it is in $X$. Conversely, if $N$ is the point-line incidence matrix and $Y$ the set of lines of
the larger sum, then $\mathbf 1_Y=(N^{\mathsf T}w-(q+1)x \mathbf 1)/(q(q+1))$ is in the rational row space of $N$,
which contains $\mathbf 1$. The converse does not fix the parameter: for $w\equiv x$ the larger sum is empty; the computations below check the size condition $|X|=57x$ as well. *q.e.d.*

So a class with parameter $x$ fixed by a collineation $g$ is the same thing as a $g$-invariant integer function on the points with all
line sums in $\{8x, 8x+56\}$ and with exactly $57x$ lines of the larger sum (equivalently $\sum_P w_P=456x$). Indeed $NN^{\mathsf T}=q(q+1)I+J$ is invertible over $\mathbb{Q}$, so the weights are unique; and $57\sum_Pw_P=2850\cdot8x+56|Y|$ shows that $|Y|=57x$ is equivalent to $\sum_Pw_P=456x$. In Sections 4 and 5 this is the test that every candidate has
to pass at the end; all other steps only remove candidates.

**The pattern of a line.** For a line $l$, a point $Q$ of $l$ and a plane $\sigma$ on $l$ let $t(Q,\sigma)$
be the number of lines of $X$ other than $l$ in the pencil of $(Q,\sigma)$, and let $\chi=[l\in X]$.

**Lemma 2.2 (Gavrilyuk and Mogilnykh [GMo14, Lemma 4]).**
For a Cameron–Liebler line class with parameter $x$ of $\mathrm{PG}(3,q)$ and every line $l$:
(i) $0\le t(Q,\sigma)\le q$;
(ii) $\sum t(Q,\sigma)=(q+1)x+(q^2-1)\chi$;
(iii) $t(Q,\sigma)=r_Q+c_\sigma$ for suitable numbers $r_Q$, $c_\sigma$;
(iv) $\sum t(Q,\sigma)^2=(x-\chi)^2+q(x-\chi)+\chi q^2(q+1)$.
The sums are over the $(q+1)^2$ pairs $(Q,\sigma)$.

Here Lemma 2.2(iii) is a form of equation (1), and Lemma 2.2(iv) is quadratic in the class. The second tool is the modular equality of
Gavrilyuk and Metsch [GMe14, Theorem 1.1]: the number $n$ of lines of $X$ on a point, or in a plane, satisfies
$\binom x2+n(n-x)\equiv0\pmod{q+1}$. For $q=7$ and $x=25$ it says that $n\equiv4$ or $5\pmod 8$. Both statements
were tested on the six classes and on three trivial classes, for all $2850$ lines and all points
(`pattern_identity.py`).

| class | $\vert{}\mathrm{Stab}\vert{}$ | $n_P$ (value$^{\text{number of points}}$) | $m_\pi$ (value$^{\text{number of planes}}$) | sets |
|---|---|---|---|---|
| $\mathsf{BD}$ | 117600 | $4^{50}$, $28^{175}$, $36^{175}$ | $21^{175}$, $29^{175}$, $53^{50}$ | 39 414 816 |
| $\mathsf{BD}^*$ | 117600 | $21^{175}$, $29^{175}$, $53^{50}$ | $4^{50}$, $28^{175}$, $36^{175}$ | 39 414 816 |
| $\mathsf{D}$ | 2352 | $4^{1}$, $20^{147}$, $28^{175}$, $36^{28}$, $52^{49}$ | $5^{49}$, $21^{28}$, $29^{175}$, $37^{147}$, $53^{1}$ | 1 970 740 800 |
| $\mathsf{D}^*$ | 2352 | $5^{49}$, $21^{28}$, $29^{175}$, $37^{147}$, $53^{1}$ | $4^{1}$, $20^{147}$, $28^{175}$, $36^{28}$, $52^{49}$ | 1 970 740 800 |
| $\mathsf{CP}$ | 784 | $4^{1}$, $12^{49}$, $20^{98}$, $28^{77}$, $36^{126}$, $44^{49}$ | $13^{49}$, $21^{126}$, $29^{77}$, $37^{98}$, $45^{49}$, $53^{1}$ | 5 912 222 400 |
| $\mathsf{CP}^*$ | 784 | $13^{49}$, $21^{126}$, $29^{77}$, $37^{98}$, $45^{49}$, $53^{1}$ | $4^{1}$, $12^{49}$, $20^{98}$, $28^{77}$, $36^{126}$, $44^{49}$ | 5 912 222 400 |


*Table 1.* The six classes with $x=25$. The last column is $|G|/|\mathrm{Stab}|$, the number of classes as sets in the
equivalence class.


**The known classes.** Table 1 lists the six classes with their numbers $n_P$ and $m_\pi$.
$\mathsf{BD}$ has $n_P=4$ at $50$ points, which form an elliptic quadric, and its stabiliser has order
$117600=7^2(7^4-1)$: it is the Bruen–Drudge class, whose stabiliser is a subgroup of index $2$ of the group of the
quadric [GMP18]. $\mathsf{D}$ has a stabiliser of order $2352=7^2(7^2-1)$, the order given in [GMP18] for the
derived class of the Bruen–Drudge class [GMP18]; its numbers $n_P$ and $m_\pi$ are in Table 1 (attribution by invariants; a canonical-form comparison with a construction from [GMP18] is not recorded, as for $\mathsf{CP}$). $\mathsf{CP}$ has the numbers $n_P$ and $m_\pi$ listed in
[CP17, Remark 3.16] for the class obtained for $q=7$ from the Bruen–Drudge class by the derivation of
[CP17, Theorem 3.9]; the identification is by these numbers and by the group, which contains the group of
order $q^2(q+1)=392$ of [CP17, Proposition 3.10] with index $2$ (no canonical-form comparison with a representative constructed independently from [CP17] is recorded in the supplement). In each of the three pairs the dual of a class
is equivalent under $G$ to its complement. Representatives of the six classes as sets of lines are in the supplement
(`known_classes_x25.json`); classes are compared by canonical forms of the point-line incidence graph
with the lines of the class marked, computed with nauty [nauty].

**Invariant copies.** If $g\in G$ and $Y$ is a class, the number of classes equivalent to $Y$ that are
fixed by $g$ is

$$
t\,|C_G(g)|\,/\,|\mathrm{Stab}(Y)|,\qquad t=\text{the number of elements of }\mathrm{Stab}(Y)\text{ conjugate to }g\text{ in }G.\tag{2}
$$

The numbers $t$ are obtained by listing the elements of the three stabilisers (`copycount.py`). This gives,
for every type, the numbers of copies of the six classes that a complete search must return. It is the main check
of the computations below: it detects a search that loses known classes, though not one that loses an unknown
class only.

**Elements of prime order.** An element of order $2$, $3$, $5$ or $19$ of $G$ is semisimple, and two
semisimple elements are conjugate in $G$ if and only if their monic characteristic polynomials are related by $f(t)\mapsto\lambda^{-4}f(\lambda t)$ for some $\lambda\in\mathbb{F}_7^\times$; going through the monic polynomials of degree $4$ gives the conjugacy classes of cyclic
subgroups of these orders. An element of order $7$ is unipotent, with Jordan type $(4)$, $(3,1)$, $(2,2)$ or
$(2,1,1)$. Table 2 lists the twelve types by their numbers of fixed points and fixed lines
(`conjclasses.py`).

| order | fixed points, fixed lines | copies of $\mathsf{BD}$, $\mathsf{D}$, $\mathsf{CP}$ | classes |  |
|---|---|---|---|---|
| 19 | $1$, $0$ | – | $0$ | Theorem 3.1 |
| 7 | $1$, $1$ (Jordan type $(4)$) | – | $0$ | Theorem 3.1 |
| 7 | $8$, $8$ (type $(3,1)$) | $294$, $294$, $882$ | $2940$ | Theorem 3.1 |
| 7 | $8$, $57$ (type $(2,2)$) | – | $0$ | Theorem 3.1 |
| 7 | $57$, $106$ (elations) | – | $0$ | Theorem 3.1 |
| 5 | $0$, $0$ | $16$, $0$, $0$ | $32$ | Theorem 3.1 |
| 3 | $16$, $66$ (two skew lines) | – | $0$ | Theorem 4.4 |
| 3 | $58$, $114$ (homologies) | – | $0$ | Theorem 4.6 |
| 3 | $10$, $18$ | $252$, $504$, $0$ | $1512$ | Theorem 4.7 |
| 2 | $0$, $50$ | – | $0$ | Proposition 3.2 |
| 2 | $16$, $66$ (two skew lines) | $14 112$, $28 224$, $84 672$ | $254 016$ | Theorem 5.2 |
| 2 | $58$, $114$ (homologies) | $100 548$, $804 384$, $2 413 152$ | $6 636 168$ | Theorem 5.6 |


*Table 2.* The twelve types of elements of prime order of $\mathrm{PGL}(4,7)$, up to conjugacy and powers, and the classes with $x=25$ fixed by an element of
each type: the numbers of copies of $\mathsf{BD}$, $\mathsf{D}$, $\mathsf{CP}$ (the same numbers again for their duals) and the total. In every row the numbers found are
the numbers (2).


## 3. Elements of order 5, 7 and 19: lattice enumerations

The method is that of [partD]. For a cyclic group $H=\langle g\rangle$ with point orbits $A_1,\dots,A_s$ and
line orbits $O_1,\dots,O_k$, the $H$-invariant classes with parameter $x$, when $d_H\mid x$ (otherwise the parameter fibre is empty), are the $0/1$ vectors $y\in\mathbb{Z}^k$ in one
coset of a lattice of rank $s-1$, and they are exactly the vectors of that coset at squared distance $k/4$ from $(\tfrac12,\dots,\tfrac12)$, the universal minimum for integer vectors (a coset can have no such vector; [partD, Proposition 2.3]). Written in the numbers $n_P$ this is the complete orbit model of
[Ba26a, Section 2.2]. The following additions are used here.

**The lattice from generators.** For $q=p$ prime, [partD, Theorem 3.5] describes the lattice of all
integer vectors in the rational row space of the point-line incidence matrix: it is generated by the rows, the
all-ones vector and the vectors $\frac1p\sum_{P\in\ell}\tilde f(P)$, $f$ a form of degree $p-1$ and $\tilde f$ an
integer lift (for $p=7$, the representative in $\{0,\dots,6\}$ of each value; for an invariant form this lift is orbit-constant). The orbit rows already span the
rational space; for the invariant vectors we take the rows of the orbit matrix $C_{ij}=|\ell\cap A_i|$ ($\ell\in O_j$),
the all-ones vector, and the vectors of the third kind for a basis of the $H$-invariant forms of degree $6$. The lattice they generate consists of invariant integer vectors
of the row space, and it is all of them as soon as it is saturated in $\mathbb{Z}^k$ (the orbit rows already give the
rational space). This is checked for every type by a
Smith normal form (all invariant factors $1$; computed with FLINT [flint]). So the lattice does not depend on a rational nullspace computation,
and each one comes with a certificate. The number $d_H$ of Table 3 is the positive generator of the
parameters of its vectors [partD, Lemma 2.4].

**Enumeration with box pruning.** All $0/1$ vectors of the coset are found by a Fincke–Pohst
enumeration [FP85] of $z=y-\tfrac12\mathbf 1$, which has $z_j=\pm\tfrac12$ and $\|z\|^2=k/4$. At a node of the
search tree the top coefficients are fixed, and the orthogonal projection $w$ of every completion $z$ is known. Three
necessary conditions are tested: $\|w\|^2\le k/4$; $\|w\|^2\le\tfrac12\|w\|_1$ (because $\langle z,w\rangle=\|w\|^2$
and $\|z\|_\infty=\tfrac12$); and, for every coordinate $j$, $\bigl||w_j|-\tfrac12\bigr|\le\rho p_j$, where
$\rho^2=k/4-\|w\|^2$ and $p_j$ is the length of the projection of the $j$th unit vector on the span of the basis
vectors still free. The second and third are the box conditions used for $0/1$ problems by
Wassermann [Wa25] (after Ritter); the program `boxenum.c` is a plain implementation of about $150$ lines. On the
element of order $7$ of Jordan type $(3,1)$ (8 fixed points; the type $(2,2)$ also has 8 fixed points) the three levels of pruning need $9.6\cdot10^8$, $1.7\cdot10^7$ and
$7.5\cdot10^6$ nodes and return the same $2940$ vectors ($7.6\cdot10^6$ on the basis used later). The order $5$, which fplll would have needed about
$10^{11.3}$ nodes for, takes $9.7\cdot10^7$. The speed is about $10^6$ nodes per second for $k\approx1000$.

**Certified pruning.** The three tests are evaluated in double precision. In the build used for the final
runs every tolerance is explicit ($10^{-5}$ on squared norms, entering the range of a coefficient and the radius
$\rho$ under the square root; $10^{-4}$ in the second test; $10^{-5}$ in the third; $10^{-7}$ on the range), and a
solution can only be lost if a rounding error exceeds one of them. The program `certify.py` excludes this for a
given lattice file. It recomputes the Gram–Schmidt vectors, their norms, the coefficients, the orthogonal part, the
radius and the projection lengths in ball arithmetic (Arb [flint], $400$ bits; every result is an interval that
contains the exact value) and measures how far the numbers used by the search are from them; the deviations found are
below $10^{-15}$. The integer coefficients of any solution are bounded through the dual basis. With these inputs an
explicit error budget (stated in the program) bounds the error of every quantity that a test compares, along the path
of any solution, and the certificate is that the four bounds are below the four tolerances; in the cases here the
margins are between one and five orders of magnitude. What this does not cover is the arithmetic of the processor
and the compiler, which is assumed to follow IEEE 754, and the logic of the program itself.

**Complements, prefixes, tree size.** For $x=25=(q^2+1)/2$ the complement of a class has the same parameter,
so the set of solutions is closed under $z\mapsto-z$; the program then enumerates only the vectors whose first
non-zero Gram–Schmidt coefficient is positive, and the complements are added afterwards (runs marked ${}^h$ in
Table 3). A run can be restricted to the subtree with given top coefficients, which splits a computation
over several cores. The size of a tree is estimated before it is searched by Knuth's method [Kn75]: random descents, each
weighted by the product of the numbers of surviving children. On the trees that were then searched completely the
estimate was between the true size and about a hundredth of it, so it is a rough lower indication
only.

**Normaliser.** The invariant classes come in orbits of the normaliser $N$ of $\langle g\rangle$ in $G$.
Generators of $N$ are obtained as random invertible solutions $Z$ of the linear equations $Zg=\lambda g^eZ$ over $\mathbb{F}_7$ (for a scalar $\lambda\in\mathbb{F}_7^\times$), and
the action on the line orbits gives the orbits of the subgroup generated by the solutions found (the class counts are checked against eq. (2) for the full normaliser or centraliser). Only one class from each orbit is passed to nauty
[nauty] for the canonical form, the stabiliser, the dual and the complement.

**An exact cross-check.** The orbit model in the unknowns $n_i=c+8k_i$ (one residue $c$, one index
$k_i\in\{0,\dots,7\}$ for each point orbit, one $0/1$ unknown $b_j$ for each line orbit, and the equations
$\sum_iC_{ij}k_i=x-c+7b_j$ and $\sum_i|A_i|\,n_i=x(q+1)(q^2+q+1)$, i.e. $|X|=57x$) is solved with CP-SAT [ortools] on the integer model (an exact integer formulation; the solver's internal arithmetic is not a certificate). It is much slower than
the lattice enumeration, but where it finishes it gives an independent complete count for the model.

**Theorem 3.1 (computation).** For Cameron–Liebler line classes of $\mathrm{PG}(3,7)$ with parameter $25$:
- (i)  an element of order $19$ fixes no class;
- (ii)  an element of order $7$ of Jordan type $(3,1)$ fixes exactly $2940$ classes, namely $294$ copies of
each of $\mathsf{BD}$, $\mathsf{BD}^*$, $\mathsf{D}$, $\mathsf{D}^*$ and $882$ copies of each of $\mathsf{CP}$, $\mathsf{CP}^*$; an element of order $7$ of Jordan type
$(4)$, $(2,2)$ or $(2,1,1)$ fixes no class;
- (iii)  an element of order $5$ fixes exactly $32$ classes, $16$ copies of $\mathsf{BD}$ and $16$ of $\mathsf{BD}^*$.



*Proof.* For each of the six types the lattice is built and certified as described, all $0/1$ vectors of the coset are
enumerated, and the classes found are identified with nauty. The ranks of the lattices and the sizes of the search
trees are in Table 3. All six enumerations were run a second time with the certified build of the
program, with the same results, and the certificate of Section 3 was computed for each lattice. *q.e.d.*


| order | type | $s$ | $k$ | rank | $d_H$ | classes with $x=25$ | nodes |
|---|---|---|---|---|---|---|---|
| $19$ | $(1,0)$ | $22$ | $150$ | $21$ | $1$ | none | $17^{h}$ |
| $7$ | $(1,1)$, Jordan type $(4)$ | $58$ | $408$ | $57$ | $1$ | none | (fplll) |
| $7$ | $(8,8)$, Jordan type $(3,1)$ | $64$ | $414$ | $63$ | $1$ | $2940$ | $3.8\cdot10^{6}$ (half tree) |
| $7$ | $(8,57)$, Jordan type $(2,2)$ | $64$ | $456$ | $63$ | $1$ | none | (fplll) |
| $7$ | $(57,106)$, Jordan type $(2,1,1)$ | $106$ | $498$ | $105$ | $1$ | none | $1.1\cdot10^{7}$ |
| $5$ | $(0,0)$ | $80$ | $570$ | $79$ | $5$ | $32$ | $9.7\cdot10^{7}$ |
| $2$ | $(0,50)$ | $200$ | $1450$ | $199$ | $2$ | none ($d_H$) | – |


*Table 3.* The lattice enumerations. Type: numbers of fixed points and fixed lines. $s$, $k$: numbers of point and
line orbits; rank: of the lattice; $d_H$: the parameters of the invariant integer vectors of the row space are the
multiples of $d_H$. Nodes: size of the search tree of the box-pruned enumeration (${}^h$: half tree); two types were
done with fplll [fplll] first and then with the certified build.

Parts of this are known by hand: elations fix only trivial classes, and so do elements of order $7$ of the types
$(4)$ and $(2,2)$ and elements of order $19$ for the parameters considered here [Ba26e; Ba26g]. The enumerations
confirm these statements for $q=7$ and add the list for the type $(3,1)$ and for the order $5$.
For the type $(3,1)$ of order $7$, $|C_G(g)|=14406$, and the $294$, $294$, $882$ copies of $\mathsf{BD}$, $\mathsf{D}$, $\mathsf{CP}$
correspond in (2) to $t=2400$, $48$, $48$: the elements of order $7$ of $\mathrm{PSL}(2,49)$, and the
non-identity elements of a group of order $49$. For the order $5$, $|C_G(g)|=400$ and the $16$ copies of $\mathsf{BD}$ give
$t=4704$, the number of elements of order $5$ of $\mathrm{PSL}(2,49)$.

**Proposition 3.2 (computation).** Let $g$ be an involution of $\mathrm{PGL}(4,7)$ without fixed points. For the lattice of $g$-invariant integer vectors the last row of Table 3 gives $d_H=2$, so $g$ fixes no class with an odd parameter (in particular none with $x=25$). This is the
exact part of the computation (a Smith normal form), and no enumeration is needed. It is also a case of the theorem
of [Ba26e] that such involutions fix only trivial classes.

## 4. Elements of order 3

For the three types of elements of order $3$ the search trees of Section 3 are estimated at $10^{9.9}$,
$10^{12.3}$ and $10^{13.8}$ nodes, and such estimates tend to be too low. Each of the types
is settled here by an argument on the fixed lines that leaves only small cases: a lemma on pencils for the elements
that fix two skew lines, a search for the patterns in the axis for the homologies, and the identities for the pattern
of a line for the elements with ten fixed points.

### 4.1 Pencils and fixed lines

By the pencil identity (1), all $n_P$ are congruent modulo $q+1$, and so
are all $m_\pi$; hence there are integers $\nu_P$, $\mu_\pi$ and a constant $c_0$ with

$$
p(P,\pi)=\nu_P+\mu_\pi+c_0\qquad\text{for every incident pair }(P,\pi).\tag{3}
$$


**Lemma 4.1.** Let $r\ge3$ divide $q-1$ and let $g\in\mathrm{PGL}(4,q)$ have order $r$ and fix two skew lines $L_1$, $L_2$ pointwise. Let $X$
be a $g$-invariant Cameron–Liebler line class. Then the transversals of $L_1$ and $L_2$ that belong to $X$ form a
union of full pencils $\{PQ:Q\in L_2\}$ with $P$ in a subset of $L_1$, or a union of full pencils $\{PQ:P\in L_1\}$
with $Q$ in a subset of $L_2$.


*Proof.* For $P\in L_1$ and $Q\in L_2$ let $T_{PQ}\in\{0,1\}$ say whether $PQ\in X$, and let $\pi_Q=\langle L_1,Q\rangle$. On
$\pi_Q$ the element $g$ is a homology with axis $L_1$ and centre $Q$, so of the $q+1$ lines of the pencil of $P$ in
$\pi_Q$ it fixes $L_1$ and $PQ$ and permutes the others in orbits of length $r$. As $X$ is invariant,
$p(P,\pi_Q)\equiv[L_1\in X]+T_{PQ}\pmod r$, and by (3) $T_{PQ}\equiv\alpha_P+\beta_Q\pmod r$ with
$\alpha_P$ depending only on $P$ and $\beta_Q$ only on $Q$. Suppose $\alpha$ takes two values $a\ne a'$ and $\beta$
two values $b\ne b'$ modulo $r$. The residues $a+b$, $a'+b$ are distinct and both in $\{0,1\}$, so $a'-a=\pm1$, and
likewise $b'-b=\pm1$, with the same sign in both cases ($+$ if $a+b=0$, $-$ if $a+b=1$). Then $a'+b'$ is $2$ or $-1$
modulo $r$, which is not in $\{0,1\}$ because $r\ge3$. So $\alpha$ or $\beta$ is constant, which is the claim. *q.e.d.*


**Corollary 4.2.** In the situation of Lemma 4.1 let $S$ be the set of centres of the pencils. Then
$(q+1) |S|=x+q ([L_1\in X]+[L_2\in X])$. In particular $x\equiv[L_1\in X]+[L_2\in X]\pmod{q+1}$, so
$x\equiv0$, $1$ or $2\pmod{q+1}$.


*Proof.* For two skew lines $l$, $m$ the number of lines of $X\setminus\{l,m\}$ that meet both is
$x+q(\chi_X(l)+\chi_X(m))$ [GMo14, Lemma 1]. For $L_1$, $L_2$ this number is $(q+1)|S|$. *q.e.d.*

For $q=7$ this excludes $x=21$ without any computation, and it says that for $x=25$ exactly one of the two lines
is in $X$ and $|S|=4$, for $x=24$ neither is and $|S|=3$, and for $x=18$ both are and $|S|=4$. For affine classes
the statement that such elements force $x\equiv0,1\pmod{q+1}$ is in [Ba26f].

**Lemma 4.3.** Let $r\ge3$ divide $q-1$ and let $g\in\mathrm{PGL}(4,q)$ of order $r$ be conjugate to $\mathrm{diag}(1,1,\omega,\omega')$ with
$\omega,\omega'$ both of order $r$ and $\omega\ne\omega'$; it fixes a line $L$ pointwise and two further points $E$, $E'$. For a $g$-invariant
class $X$ and $P\in L$ let $a_P$, $b_P\in\{0,1\}$ say whether $PE$, $PE'$ belong to $X$. Then $a_P-b_P$ does not
depend on $P$: either $a=b$, or $a\equiv1$, $b\equiv0$, or $a\equiv0$, $b\equiv1$.


*Proof.* In the plane $\langle L,E\rangle$, $g$ is a homology with axis $L$ and centre $E$; as before
$a_P\equiv\nu_P+c\pmod r$ with $c$ independent of $P$, and in the same way $b_P\equiv\nu_P+c'$. So
$a_P-b_P\in\{-1,0,1\}$ is constant modulo $r$, hence constant. *q.e.d.*


### 4.2 The case split

Fixing the coordinates of a set $F$ of line orbits to a $0/1$ pattern $t$ leaves the $0/1$ points of a coset of the
sublattice of the vectors that vanish on $F$. This is exact integer linear algebra: an LLL transformation gives a
basis of the projection of the lattice to $F$ and of the sublattice; the pattern is possible at all only if $t$ lies
in the projected coset (an exact rational solve with integral coordinates in a lattice basis), and then the remaining coordinates are enumerated as before, in a
lattice of smaller rank. The program `casesplit.py` was tested on the type $(3,1)$ of order $7$: over the $256$
patterns on its $8$ fixed lines it returns the $2940$ classes ($250$ patterns are not in the projected coset).

**Theorem 4.4 (Lemma 4.1 and computation).** No Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with $x\in\{18,21,24,25\}$ is fixed by an element of order $3$ that
fixes two skew lines pointwise.


*Proof.* Such an element $g$ has $66$ fixed lines: $L_1$, $L_2$ and the $64$ transversals; the lattice has rank $143$, the
projection to the $66$ coordinates has rank $65$, and the sublattice rank $78$. By Lemma 4.1 the pattern on
the fixed lines is given by $[L_1\in X]$, $[L_2\in X]$, a side and a subset $S$ of the $8$ points of that side. The
normaliser of $\langle g\rangle$ induces $\mathrm{PGL}(2,7)$ on each of the two lines, which has $10$ orbits on
subsets, so there are $72$ different patterns up to the subgroup of the normaliser that fixes each of the two lines (the full normaliser also interchanges the lines and would identify some of them, leaving $38$; searching all $72$ is a harmless over-count). For $x=25$, $64$ of them are not in the projected coset; the other $8$ are exactly those allowed by Corollary 4.2 (one of the two lines in $X$ and $|S|=4$); they were enumerated completely, $1.1\cdot10^{9}$ nodes in all, and contain no class. For $x=24$ the numbers are $70$ and $2$ (neither line in $X$, $|S|=3$; $3.2\cdot10^{8}$ nodes, no class). For $x=21$ and for $x=18$ none of the $72$ patterns is in the projected coset; for $x=21$ this is Corollary 4.2, for $x=18$ the lattice excludes the four patterns that the corollary allows. *q.e.d.*

The $8$ cases for $x=25$ and the $2$ cases for $x=24$ that had to be enumerated were also given to the exact solver
CP-SAT (the orbit model of Section 3 with the $66$ fixed lines set to the pattern): it reports each of
them infeasible, in $37$ to $112$ seconds.
As a test of the lemma and of the program together, the same computation was made for the parameters $1$ and $2$
with all $2040$ patterns allowed by the lemma and no reduction by the normaliser. It returns $32$ and $112$ classes,
which are the numbers of invariant trivial classes: a star or a plane at one of the $16$ fixed points or planes,
and a fixed point with a fixed plane not on it.

### 4.3 Homologies of order 3

Let $h$ be a homology of order $r\ge3$, $r\mid q-1$, with centre $C$ and axis $A$ (a plane not on $C$). Its fixed
lines are the $q^2+q+1$ lines on $C$ and the $q^2+q+1$ lines of $A$, and every other line lies in an orbit of length
$r$, because the powers of $h$ other than the identity are homologies with the same centre and axis. For an
$h$-invariant class $X$ let $V$ be the set of lines of $A$ in $X$ and $U$ the set of points $P$ of $A$ with $CP\in X$;
for a point $P$ of $A$ let $s_P$ be the number of lines of $V$ on $P$, and for a line $m$ of $A$ let $t_m=|U\cap m|$.

**Lemma 4.5.** In this situation $N=(|U|+|V|-x)/(q+1)$ is an integer, and
- (a)  $s_P-[P\in U]+t_m-[m\in V]-N$ is a multiple of $r$ between $0$ and $q-1$, for every flag $(P,m)$ of $A$;
- (b)  $x-|U|+q t_m-[m\in V]$ is a multiple of $r$ between $0$ and $q^2-1$, for every line $m$ of $A$;
- (c)  $x-|V|+q s_P-[P\in U]$ is a multiple of $r$ between $0$ and $q^2-1$, for every point $P$ of $A$.



*Proof.* The pencil identity for $(P,A)$ gives $n_P=x-|V|+(q+1)s_P$. Of the lines on $P$, the $q+1$ lines of $A$ and the line
$CP$ are fixed, and the other $q^2-1$ fall into orbits of length $r$; so $n_P-s_P-[P\in U]$ is a multiple of $r$ between
$0$ and $q^2-1$, which is (c). Let $\sigma=\langle C,m\rangle$. The pencil identity for $(C,\sigma)$ gives
$m_\sigma=x-|U|+(q+1)t_m$, and the $q^2-1$ lines of $\sigma$ other than $m$ and the lines on $C$ fall into orbits of
length $r$: this is (b). The pencil of $(P,\sigma)$ consists of $m$, $CP$ and $q-1$ lines in orbits of length $r$, so
$p(P,\sigma)=[m\in V]+[P\in U]+rk$ with $0\le rk\le q-1$, and $n_P+m_\sigma=x+(q+1) p(P,\sigma)$ becomes
$(q+1) (s_P+t_m-[m\in V]-[P\in U]-rk)=|U|+|V|-x$. *q.e.d.*

Modulo $r$, (c) says that $s_P-[P\in U]\equiv\varphi$ for all $P$, with $\varphi=|V|-x$; as $r\ge3$, this determines
$U$ from $V$ and $\varphi$, or shows that there is no $U$. For $q=7$, $r=3$ the projection of the lattice to the $114$ fixed lines has full rank and
index $3^{57}\cdot 8$ in $\mathbb Z^{114}$, so the condition that a pattern lies in the projected coset is no more than
(c) modulo $3$ and $|U|+|V|\equiv x \pmod 8$; conditions (a), (b), (c) are much stronger. The sublattice of the vectors
that vanish on the fixed lines has rank $57$.

**The search for the pairs.** The program `uvenum2.c` decides the lines of $A$ one by one. When all
lines on a point $P$ are decided, (c) modulo $3$ gives $[P\in U]$ or fails. By (a) the numbers $s_P-[P\in U]$ of two
points differ by at most $6$, since two points lie on a line; this is tested as well. When $V$ is complete, (a), (b)
and (c) are tested in full. The centraliser of $h$ induces on $A$ the group $\mathrm{PGL}(3,7)$ of order $5 630 688$,
and part of it is used in the search: fix a conic of $A$ and order the lines as its $8$ tangents, its $28$ secants and
its $21$ external lines. The stabiliser of the conic, of order $336$, has $10$ orbits on sets of tangents; for each
representative $T$ the tangents of $V$ are set to $T$, and the set of secants of $V$ is required to be the smallest
one, as a binary number, among its images under the stabiliser of $T$. (The program checks that the orbits of the
sets it keeps contain together as many sets as there were before this reduction.) The search itself depends on $x$
only through $\varphi$. A polarity that exchanges $C$ and $A$ normalises $\langle h\rangle$ and exchanges the roles of
$U$ and $V$; it replaces $\varphi$ by $x-\varphi$ modulo $3$ (summing (c) over the points gives
$|U|+|V|\equiv0\pmod 3$). For $x\equiv1$ this exchanges $\varphi=0$ and $\varphi=1$, for $x\equiv0$ it exchanges
$\varphi=1$ and $\varphi=2$, so the searches with $\varphi=0$ and $\varphi=2$ are enough for $x\in\{1,18,21,24,25\}$.
The pairs found are then sorted into orbits of $\mathrm{PGL}(3,7)$ by canonical forms of the incidence graph of $A$
coloured by $U$ and $V$ (nauty), and for one pair of each orbit the remaining coordinates are enumerated in the
sublattice of rank $57$ (`hom3.py`).

**Result.** The $30$ searches ($\varphi=0,1,2$ and the $10$ sets $T$; $\varphi=1$ is not needed, but was run as a check) took
$4.2\cdot10^{10}$ nodes; $1298288$ times a set $V$ was completed with (c) modulo $3$ satisfied. Table 4 shows what satisfies (a), (b), (c) in full.
For $x=25$ there are $34$ pairs $(U,V)$ up to $\mathrm{PGL}(3,7)$; their stabilisers have orders from $3$ to $5630688$
(the largest belongs to a pair with $U$ or $V$ empty), and the largest of the $34$ sublattice enumerations has $2.7\cdot10^{6}$ nodes.

| $x$ | pairs found | up to the conic group | orbits | with $\varphi=0,1,2$ | nodes (sublattices) | classes |
|---|---|---|---|---|---|---|
| $25$ | $63800$ | $62806$ | $34$ | $9$, $9$, $16$ | $6.1\cdot10^{6}$ | $0$ |
| $24$ | $9691$ | $9387$ | $7$ | $7$, $0$, $0$ | $2.9\cdot10^{6}$ | $0$ |
| $21$ | $2168$ | $2148$ | $4$ | $4$, $0$, $0$ | $2.8\cdot10^{4}$ | $0$ |
| $18$ | $11682$ | $11632$ | $6$ | $6$, $0$, $0$ | $1.9\cdot10^{4}$ | $0$ |
| $1$ | $28$ | $8$ | $4$ | $1$, $1$, $2$ | $2.3\cdot10^{2}$ | $116$ |


*Table 4.* Homologies of order $3$: the pairs $(U,V)$ that satisfy Lemma 4.5. “Pairs found” are the pairs returned by the search, which is
reduced by the group of the conic only in part; the next column counts them up to that group; “orbits” are their orbits under $\mathrm{PGL}(3,7)$; the nodes are those of the enumerations in the
sublattice of rank $57$, one for each orbit (certified build); the last column counts the invariant classes, each orbit with its length.


**Theorem 4.6 (Lemma 4.5 and computation).** No Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with $x\in\{18,21,24,25\}$ is fixed by a homology of order $3$.


**Checks of this computation.**

(i) *The reduction.* The pairs of one orbit of $\mathrm{PGL}(3,7)$ that the search can return form as many classes under the group of the
conic as the stabiliser of the pair has orbits on the $16 758$ conics of $A$. This number was computed for every orbit and equals the number
found, in every case (the sums are the third column of Table 4); so within each orbit nothing was lost.
(ii) *The duality.* For $x=25$ and $x=1$ the orbits found with $\varphi=1$ correspond to those with $\varphi=0$: the same number, with
$|U|$ and $|V|$ exchanged and the same orders of stabilisers. For $x=18,21,24$ there is no pair with $\varphi=1$ and none with $\varphi=2$.
(iii) *The trivial classes.* For $x=1$ the computation returns $4$ orbits of pairs and $116$ classes, which are the
invariant trivial classes: the star of $C$, the plane $A$, the $57$ stars of points of $A$ and the $57$ planes on $C$. For $x=2$, where all
invariant trivial classes have $\varphi=1$ and only this value was searched, it returns $2$ orbits and $2794=1+57\cdot49$ classes, again all of them.
(iv) *The lemma.* Conditions (a), (b), (c) were written a second time in Python (`hom_lemma.py`); they hold for the patterns
of these $116+2794$ classes, and every pair returned by the C program was tested with the Python version.
(v) The search for the pairs is integer arithmetic throughout, and the program checks its own reduction (the orbits of the sets of secants it keeps
have as many elements as there were sets). The enumerations in the sublattices are certified as in Section 3.
(vi) *The test on the differences.* For three of the ten sets $T$ (no tangent, one tangent, all tangents) and all three values of $\varphi$
the search was repeated without the test that the numbers $s_P-[P\in U]$ differ by at most $6$: the same pairs, and the same numbers of nodes, so this
test never removes anything there and the result does not depend on it.

### 4.4 Elements of order 3 with ten fixed points

Let $g$ be as in Lemma 4.3 with $q=7$, $r=3$. It fixes $L$ pointwise and the points $E$, $E'$; its $18$ fixed
lines are $L$, $EE'$ and the lines $PE$, $PE'$ with $P\in L$, and its fixed planes are $\pi=\langle L,E\rangle$,
$\pi'=\langle L,E'\rangle$ and the eight planes $\tau_P=\langle P,E,E'\rangle$. By Lemma 4.3, for a $g$-invariant
class either $a=b$ is the indicator of a set $S\subseteq L$, or $a\ne b$ are constant. Together with $[L\in X]$ and
$[EE'\in X]$ this gives $48$ patterns on the fixed lines up to the subgroup of the normaliser of $\langle g\rangle$ fixing $E$ and $E'$, which induces $\mathrm{PGL}(2,7)$ on $L$ with $10$ orbits on subsets (the full normaliser also interchanges $E$ and $E'$, identifying the two unequal constant patterns and leaving $44$ patterns, $10$ feasible for $x=25$; searching all $48$ is a harmless over-count).

**The forty special pencils.** The pencil of a fixed point $Q$ in a fixed plane $\sigma$ consists of two fixed
lines and two orbits of length $3$, except for $(E,\pi)$ and $(E',\pi')$, whose lines are all fixed. There are $40$
such pencils, five for each $P\in L$: $(P,\pi)$, $(P,\pi')$, $(P,\tau_P)$, $(E,\tau_P)$, $(E',\tau_P)$. Let
$s^1_P,s^2_P,s^\tau_P,s^E_P,s^{E'}_P\in\{0,1,2\}$ be the numbers of the two orbits of these pencils that lie in $X$.
Counting the lines on $E$ and in $\pi$ gives $n_E=[EE'\in X]+\sum_Pa_P+3\sum_Ps^E_P$ and
$m_\pi=[L\in X]+\sum_Pa_P+3\sum_Ps^1_P$, and likewise for $E'$ and $\pi'$. With these, the pencil identity for the
$42$ incident pairs of a fixed point and a fixed plane gives the numbers $n_P$ and $m_{\tau_P}$ for all $P\in L$, and
the relations

$$
\begin{gathered}
3\Bigl(\sum_Ps^1_P+\sum_Ps^E_P\Bigr)=x+6\sum_Pa_P-[L\in X]-[EE'\in X],\quad\text{and the same with }s^2,\ s^{E'},\ b,\notag\\
s^1_P-s^2_P\ \text{ and }\ s^E_P-s^{E'}_P\ \text{ do not depend on }P,\\
3\,s^\tau_P=3\,(s^1_P+s^E_P)+[L\in X]+[EE'\in X]+a_P-b_P-\sum_{Q\in L}a_Q.\notag
\end{gathered}
\tag{4}
$$

For $x=25$ these relations have solutions for $12$ of the $48$ patterns on the fixed lines: exactly one of $L$, $EE'$
is in $X$, and either $a\ne b$, or $a=b$ and $|S|\in\{1,4,7\}$ (four sets up to $\mathrm{PGL}(2,7)$, two of them of
size $4$). Complementation exchanges the six patterns with $EE'\in X$ and the six with $L\in X$. The function
`sums_by_hand` lists all solutions of (4) in $\{0,1,2\}^{40}$ for a given pattern on the fixed lines.
The ternary enumeration on the projected coset of the lattice, with which these patterns were first found, gives
exactly the same lists, for every pattern on the fixed lines; so the lattice adds nothing at this level.

**The tests.** If $l$ is a fixed line, $g$ permutes its points and the planes on it, and the pattern $t$ of $l$
(Lemma 2.2) is constant on orbits. A solution of (4) is discarded if one of the following fails. All of this is integer arithmetic.

- (i) *Range.* The numbers $n_E$, $n_{E'}$, $m_\pi$, $m_{\pi'}$, $n_P$, $m_{\tau_P}$ that it determines lie between $0$ and $57$.
- (ii) *Modular equality* for $n_E$ and $m_\pi$ (then it holds for the other numbers of (i)).
- (iii) *The pattern of $L$.* Its rows are the eight points $P$; its columns are $\pi$, $\pi'$ and two orbits of three planes. The columns of $\pi$ and $\pi'$ are known, $t(P,\pi)=a_P+3s^1_P$ and $t(P,\pi')=b_P+3s^2_P$, and by (3) the other two kinds of columns are $t(P,\pi)+\gamma$ and $t(P,\pi)+\gamma'$ with integers $\gamma$, $\gamma'$. Conditions Lemma 2.2(i), (ii) and (iv) must have a solution $(\gamma,\gamma')$.
- (iv) *The pattern of $EE'$*, in the same way: the rows are $E$, $E'$ and two orbits of three points, the columns are the planes $\tau_P$, and $t(E,\tau_P)=a_P+3s^E_P$, $t(E',\tau_P)=b_P+3s^{E'}_P$.
- (v) *The patterns of the $16$ lines $PE$, $PE'$.* For $PE$ the rows are $P$, $E$ and two orbits of points, the columns $\pi$, $\tau_P$ and two orbits of planes. Four entries are known: $t(P,\pi)=[L\in X]+3s^1_P$, $t(P,\tau_P)=b_P+3s^\tau_P$, $t(E,\pi)=\sum_{Q\ne P}a_Q$ and $t(E,\tau_P)=[EE'\in X]+3s^E_P$. By (3) the matrix is then given by two row offsets and two column offsets, and Lemma 2.2(i), (ii), (iv) must have a solution in these four integers.


**The enumeration.** The solutions that pass the tests are reduced by the stabiliser of the pattern on the
fixed lines in the normaliser of $\langle g\rangle$. For each representative, a pencil with $s=0$ or $2$ has both
orbits fixed; for a pencil with $s=1$ one of the two orbits is in $X$; the elements of the normaliser that fix every
special pencil and exchange the two orbits of some of them are used to fix this choice in up to two pencils. The
rest of the class is enumerated in the sublattice, with the certified build (`cs4_r3_10_18.py`).

| pattern on the fixed lines | solutions of (4) | pass the tests | representatives | nodes | classes |
|---|---|---|---|---|---|
| $a=b$, $\vert{}S\vert{}=1$ | $287000$ | $994$ | $28$ | $4.1\cdot10^{8}$ | $0$ |
| $a=b$, $\vert{}S\vert{}=4$, harmonic | $1080399$ | $2869$ | $371$ | $1.0\cdot10^{9}$ | $9$ |
| $a=b$, $\vert{}S\vert{}=4$, equianharmonic | $1080399$ | $2869$ | $245$ | $7.4\cdot10^{8}$ | $0$ |
| $a=b$, $\vert{}S\vert{}=7$ | $287000$ | $994$ | $28$ | $3.8\cdot10^{8}$ | $0$ |
| $a\equiv1$, $b\equiv0$ | $15084$ | $64$ | $2$ | $1.6\cdot10^{8}$ | $0$ |
| $a\equiv0$, $b\equiv1$ | $15084$ | $64$ | $2$ | $8.1\cdot10^{7}$ | $0$ |
| total | $2764966$ | $7854$ | $676$ | $2.8\cdot10^{9}$ | $9$ |


*Table 5.* Elements of order $3$ with ten fixed points, $x=25$, patterns with $L\notin X$ and $EE'\in X$. A set of four points of $L$ is
harmonic or equianharmonic; its stabiliser in $\mathrm{PGL}(2,7)$ has order $8$ or $12$. For each pattern on the fixed lines: the solutions of (4), those that
pass the tests (i)–(v), their representatives under the stabiliser of the pattern, the nodes of the enumerations in the sublattices (certified
build, ranks up to $91$), and the classes found.

Table 5 gives the result for $x=25$. For a set $S$ of four points, for example, of the $1080399$ solutions of
(4) the range test removes $779836$, the modular equality $282764$, the pattern of $L$ $10758$ and
the pattern of $EE'$ $4172$. The $9$ classes found all belong to the pattern in which $S$ is one of the $42$
harmonic quadruples of points of $L$. Their images under the normaliser of
$\langle g\rangle$, and the complements of these, are $1512$ classes: $252$ copies of each of $\mathsf{BD}$ and $\mathsf{BD}^*$ and $504$ of each of $\mathsf{D}$ and
$\mathsf{D}^*$, which are exactly the numbers of invariant copies that the stabilisers of these classes predict (Table 2).

**Theorem 4.7 (Lemmas 4.3, 2.2, 2.1, the modular equality and computation).** Let $X$ be a Cameron–Liebler line class of $\mathrm{PG}(3,7)$ that is fixed by an element of order $3$ with exactly ten fixed
points. If $x=25$, then $X$ is equivalent to $\mathsf{BD}$, $\mathsf{BD}^*$, $\mathsf{D}$ or $\mathsf{D}^*$. If $x\in\{18,21,24\}$, there is no such
class.

For $x=18,21,24$ the relations (4) have solutions for three patterns on the fixed lines: $L$ and $EE'$ are not
in $X$, and $a=b$ is the indicator of a set of $0$, $3$ or $6$ points. For $x=24$ they have $137640$, $716800$ and $276668$ solutions, of which $0$, $0$ and $60$ pass the tests ($12$ representatives, $3.6\cdot10^{7}$ nodes, no class); for $x=21$ they have $72592$, $424032$ and $194096$ solutions, of which none passes the tests; for $x=18$ they have $31864$, $198296$ and $102728$ solutions, of which $0$, $200$ and $2$ pass the tests ($39$ representatives, $3.1\cdot10^{7}$ nodes, no class).

**Checks of this computation.**

(i) *The known classes.* The count of $1512$ is a complete positive control: had the tests removed the pattern of one invariant copy
of a known class, copies would be missing. One invariant copy of each of $\mathsf{BD}$, $\mathsf{BD}^*$, $\mathsf{D}$, $\mathsf{D}^*$ was also taken from the run for the elements of order $6$ (the order-$6$ run is in the supplement, `sym_q7_r6_*` files) and passed through the tests directly (`filter_known.py`).
(ii) *The complements.* The six patterns with $L\in X$ and $EE'\notin X$ follow from Table 5 by complementation. They were
run as well: the same numbers of solutions, of solutions that pass and of representatives (with $S$ replaced by its complement),
$2.7\cdot10^{9}$ nodes, and $9$ classes, whose images under the normaliser alone, together with those of
Table 5, are again the $1512$ classes.
(iii) *The trivial classes.* For $x=1$ and $x=2$ the same program, over all $48$ patterns, returns $20$ and $58$ classes, the numbers of
invariant trivial classes (a star or a plane at one of the $10$ fixed points or planes; a fixed point with a fixed plane not on it). For $x=49$ and
$x=48$ it returns $20$ and $58$ again, the complements of these.
(iv) *Without the tests.* The two patterns with $a\ne b$ had been enumerated before without the tests ($85$ representatives each,
$4.7\cdot10^{9}$ nodes): no class, as now.
(v) The list of the solutions of (4) is produced twice, by direct enumeration and by the lattice, with the same result for all $48$
patterns and each of $x=1,2,18,21,24,25$ (where the pattern on the fixed lines is not in the projected coset, (4) has no solution). The enumerations in the sublattices are certified as in Section 3.
(vi) *A second basis.* $52$ of the enumerations ($38$ representatives of the harmonic pattern, among them the three with classes, $2$ of a
pattern with $a\ne b$, and the $12$ for $x=24$) were repeated on a basis reduced with block size $30$ instead of $20$: the same classes.

### 4.5 Summary for the order 3


**Corollary 4.8 (computer-assisted; deduction from the computations of Theorems 4.4, 4.6 and 4.7).** A Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with $x=25$ that is fixed by an element $g$ of order $3$ is equivalent to
$\mathsf{BD}$, $\mathsf{BD}^*$, $\mathsf{D}$ or $\mathsf{D}^*$. The element $g$ then has exactly ten fixed points, and it fixes exactly $1512$
classes with $x=25$: $252$ copies of each of $\mathsf{BD}$, $\mathsf{BD}^*$ and $504$ copies of each of $\mathsf{D}$, $\mathsf{D}^*$.


*Proof.* Theorems 4.4, 4.6 and 4.7; the numbers are those found in the enumeration for
Theorem 4.7, and they are the numbers (2). *q.e.d.*


## 5. Elements of order 2

$\mathrm{PGL}(4,7)$ has three types of involutions: those without fixed points, those that fix two skew lines pointwise
($16$ fixed points, $66$ fixed lines), and the homologies ($58$ fixed points, $114$ fixed lines). The first type
fixes no class with an odd parameter (Section 3). For the other two types no result depends on floating
point: the search is in integer arithmetic on the numbers $n_P$ (the Farkas vectors of §5.2 are found in floating point and
verified exactly), and the last test is that of Lemma 2.1.

### 5.1 Involutions that fix two skew lines pointwise

Let $j$ be induced by $\mathrm{diag}(1,1,-1,-1)$. It fixes the lines $L_1$ and $L_2$ pointwise; let $P_0,\dots,P_7$
be the points of $L_1$ and $Q_0,\dots,Q_7$ those of $L_2$. The fixed lines are $L_1$, $L_2$ and the $64$ transversals
$P_aQ_b$, and the fixed planes are $\alpha_b=\langle L_1,Q_b\rangle$ and $\beta_a=\langle L_2,P_a\rangle$. In
$\alpha_b$, $j$ is a homology with axis $L_1$ and centre $Q_b$: the six lines on $P_a$ in $\alpha_b$ other than $L_1$
and $P_aQ_b$ form three orbits of length $2$, and so do the six points of $P_aQ_b$ other than $P_a$, $Q_b$. The same
holds in $\beta_a$.
For a $j$-invariant class $X$ let $e_i=[L_i\in X]$, $T_{ab}=[P_aQ_b\in X]$, and let $t_{ab}$ and $t'_{ab}$ be the
entries of the patterns of $L_1$ and $L_2$ in the sense of Lemma 2.2: $t_{ab}$ is the number of lines of $X$
other than $L_1$ on $P_a$ in $\alpha_b$, and $t'_{ab}$ the number of lines of $X$ other than $L_2$ on $Q_b$ in
$\beta_a$.

**Lemma 5.1.** (a) $t_{ab}=r_a+c_b$ for integers $r_a$, $c_b$, which are unique if $\min_ar_a=0$.
(b) $T_{ab}\equiv t_{ab}\pmod 2$, and $s_{ab}=(t_{ab}-T_{ab})/2$ is the number of the three orbits of lines on
$P_a$ in $\alpha_b$ that lie in $X$.
(c) $t'_{ab}=R_a+C_b-t_{ab}-e_1-e_2$, where $R_a=\sum_bT_{ab}$ and $C_b=\sum_aT_{ab}$, and
$t'_{ab}\equiv T_{ab}\pmod 2$.
(d) $n_{P_a}=e_1+\sum_bt_{ab}$, $m_{\alpha_b}=e_1+\sum_at_{ab}$, $n_{Q_b}=e_2+\sum_at'_{ab}$,
$m_{\beta_a}=e_2+\sum_bt'_{ab}$.


*Proof.* (a) is Lemma 2.2(iii), (b) holds because the other lines of the pencil come in pairs, and (d) counts the lines on
a point of $L_i$, or in a plane on $L_i$, by the pencils. For (c), the pencil identity (1) for the four
pairs $(P_a,\alpha_b)$, $(Q_b,\alpha_b)$, $(P_a,\beta_a)$, $(Q_b,\beta_a)$ reads
$n_{P_a}+m_{\alpha_b}=x+8(e_1+t_{ab})$, $n_{Q_b}+m_{\alpha_b}=x+8C_b$, $n_{P_a}+m_{\beta_a}=x+8R_a$ and
$n_{Q_b}+m_{\beta_a}=x+8(e_2+t'_{ab})$; the alternating sum gives (c). *q.e.d.*

So the class determines $e_1$, $e_2$ and sixteen integers $r_a$, $c_b$, and these determine all the numbers of the
lemma.

**Level A.** The pairs $(r,c)$ with $\min r=0$ are listed for which the pattern $t$ of $L_1$ satisfies
Lemma 2.2(i), (ii), (iv), the pattern $t'$ of $L_2$ obtained from (c) satisfies Lemma 2.2(i), (ii), (iv) and the parity
condition, and the $32$ numbers of (d) lie between $0$ and $57$ and satisfy the modular equality [GMe14]. All of
this depends only on the multisets of the $r_a$ and of the $c_b$. The subgroup of the centraliser of $j$ preserving $L_1$ and $L_2$ induces
$\mathrm{PGL}(2,7)\times\mathrm{PGL}(2,7)$ on $L_1\cup L_2$, so each pair of multisets is placed on the points of
$L_1$ and $L_2$ in all ways up to this group (the full centraliser in $\mathrm{PGL}(4,7)$ also contains the interchange of the two eigenlines and is larger; the final expansion of the classes uses the full centraliser, so searching the larger list is a harmless over-count).

**Level B.** For a labelled pattern, the lines of $X$ in $\alpha_b$ are $L_1$ (if $e_1=1$), the transversals
with $T_{ab}=1$ and, for every $a$, $s_{ab}$ of the three orbits on $P_a$: at most $3^8$ *options*. An option
determines the number $n_R=x-m_{\alpha_b}+8 |\{\text{lines of the option on }R\}|$ for the $24$ orbits of
moving points $R$ of $\alpha_b$, again by (1). Options with a number outside $[0,57]$, or with the wrong
sum on a transversal (Lemma 2.1), are dropped. The same is done for the planes $\beta_a$. A class gives one
option for each of the $16$ planes, and the options of $\alpha_b$ and $\beta_a$ give the same three numbers on
$P_aQ_b$. The options are first reduced until every option of a plane has a partner in each plane that meets it in a
transversal; then all families of options for $\alpha_0,\dots,\alpha_7$ are listed for which every $\beta_a$ keeps
an agreeing option (depth-first search).

**Level C.** A family of options for the eight planes $\alpha_b$ gives $n_R$ for all $400$ points, and it is
tested with Lemma 2.1.

**Theorem 5.2 (computation; Lemmas 2.2, 5.1 and 2.1).** Let $j$ be an involution of $\mathrm{PGL}(4,7)$ that fixes two skew lines pointwise.
*(i)* Exactly $254 016$ Cameron–Liebler line classes with $x=25$ are fixed by $j$: $14 112$ copies of $\mathsf{BD}$,
$28 224$ of $\mathsf{D}$, $84 672$ of $\mathsf{CP}$, and the same numbers of copies of their duals. So a class with $x=25$ that is
fixed by such an involution is equivalent under $G$ to one of the six representatives of Table 1.
*(ii)* No class with $x\in\{18,21,24\}$ is fixed by $j$.

For $x=25$, level A leaves $40$ pairs of multisets, all with $e_1\ne e_2$, and they give $720$ labelled
patterns. Level B passes $36$ families to level C, and all of them are classes; with their images under the centraliser these are
the classes of (i). The computing time is eight minutes on two cores, and no plane has more than $6201$ options. For $x=21$
there are $4$ pairs and $36$ labelled patterns, for $x=18$ there are $11$ and $248$, and no family reaches level C;
for $x=24$ no pair passes level A.

**Checks of this computation.**

(i) *Numbers of copies.* The numbers in (i) are the numbers $t |C_G(j)|/|\mathrm{Stab}|$ of (2), with
$|C_G(j)|=1 354 752$ and $t=1225$, $49$, $49$ involutions of this type in the stabilisers of $\mathsf{BD}$, $\mathsf{D}$, $\mathsf{CP}$ (Table 2).
So levels A and B lose no copy of a known class.
(ii) *Trivial classes.* For $x=1$ the program returns the $32$ stars and planes of the fixed points and planes, for $x=2$ the
$112$ unions of a fixed star and a fixed plane, and for $x=49$ and $48$ their complements.
(iii) *Without two of the tests.* The search was repeated without the modular equality and without the identities Lemma 2.2(ii) and (iv) for $L_2$,
so that level A uses only Lemma 2.2 for $L_1$ and the ranges. Then $64$ pairs and $952$ labelled patterns remain for $x=25$,
$28$ and $242$ for $x=24$, $38$ and $734$ for $x=21$, $11$ and $248$ for $x=18$. The result is the same: the same
$36$ classes for $x=25$ and none for the other parameters. So Theorem 5.2 does not depend on [GMe14], and for $x=24$ it does not rest
on level A alone.
(iv) Every class found was identified by a canonical form (nauty), and level C is an exact test that does not use the steps before it.
What was not done: the program was written once, and Lemma 2.2 for $L_1$ is used in every run.

### 5.2 Homologies of order 2

Let $h$ be the homology of order $2$ with centre $C$ and axis the plane $A$. Its fixed lines are the $57$ lines $CP$,
$P\in A$, and the $57$ lines of $A$; its fixed planes are $A$ and the planes $\langle C,m\rangle$, $m$ a line of $A$.
On $CP$ the six points other than $C$, $P$ form three orbits. For an $h$-invariant class $X$ let, as in
Section 4.3, $U$ be the set of points $P$ of $A$ with $CP\in X$ and $V$ the set of lines of $A$ in $X$;
let $a_P$ be the number of lines of $V$ on $P$ and $b_m$ the number of points of $U$ on $m$.

**Lemma 5.3.** Let $N=(|U|+|V|-x)/8$. Then:
(a) $n_C=|U|$, $m_A=|V|$, $n_P=x+8a_P-|V|$ and $m_{\langle C,m\rangle}=x+8b_m-|U|$.
(b) For every flag $(P,m)$ of $A$, the number of orbits $\{l,l^h\}$ of lines of $X$ on $P$ in
$\langle C,m\rangle$, other than $m$ and $CP$, is
$s_{P,m}=\tfrac12\bigl(a_P+b_m-[P\in U]-[m\in V]-N\bigr)\in\{0,1,2,3\}$.
(c) $N$ is an integer, $N\equiv|U|+|V|\pmod 2$, and $P\in U$ if and only if $a_P\not\equiv|U|\pmod2$,
$m\in V$ if and only if $b_m\not\equiv|V|\pmod 2$. So $V$ and the parity of $|U|$ determine $U$.
(d) The two points of an orbit on $CP$ have $n=|U|+8\rho$ with integers $\rho_1,\rho_2,\rho_3$ (one for each
orbit), and the pattern of the line $CP$ is $r+c$ with rows
$r=(0,\ a_P-N,\ \rho_1,\rho_1,\rho_2,\rho_2,\rho_3,\rho_3)$ for the points $C$, $P$ and the six others, and columns
$c_m=b_m-[P\in U]$ for the eight lines $m$ of $A$ on $P$.


*Proof.* (a) and (b) are the pencil identity (1) for the pairs $(C,\langle C,m\rangle)$, $(P,A)$ and
$(P,\langle C,m\rangle)$, whose pencils contain $b_m$, $a_P$ and $[m\in V]+[P\in U]+2s_{P,m}$ lines of $X$. In (c),
the parity of $a_P-[P\in U]+b_m-[m\in V]$ is that of $N$ for every flag; since any two points are on a line, the
first difference has the same parity for all points and the second for all lines; summing over the $57$ points, and
over the $57$ lines, and using $\sum_Pa_P=8|V|$ and $\sum_mb_m=8|U|$, shows that these parities are those of $|U|$ and
$|V|$. (d) is
(1) for a moving point and Lemma 2.2(iii). *q.e.d.*

The lemma was tested on the $924$ homologies of order $2$ in the stabilisers of the six classes: $350$ each for
$\mathsf{BD}$ and its dual and $56$ each for the other four (`hom2_known.py`). Each class has two kinds of them,
with $(|U|,|V|)=(28,21)$ and $(36,29)$ for $\mathsf{BD}$, $\mathsf{D}$, $\mathsf{CP}$, and $(21,28)$ and $(29,36)$ for the duals.

**Local types.** With (d), the identities Lemma 2.2(ii) and (iv) for the line $CP$, the ranges and the
modular equality leave, for given $|U|$ and $|V|$, a finite list of *point types*: the label $a_P$, the multiset
of the labels $b_m$ on the eight lines on $P$, and the multiset $\{\rho_1,\rho_2,\rho_3\}$. Dually there is a list of
*line types*: $b_m$ and the multiset of the $a_P$ on $m$. A type is removed if it needs a label that no type of
the other kind provides, and this is repeated. The lists and the reduction are computed by `hom2.py`; the pair counts and the certificates are checked by `hom2_farkas.py`.

**The pairs $(|U|,|V|)$.** By the modular equality and Lemma 5.3(c), $|U|$ and $|V|$ are congruent
to $4$ and $5$ modulo $8$ in some order and $|U|+|V|\equiv1\pmod{16}$: $48$ pairs. For $36$ of them no local
types remain. The other $12$ form three families under duality (which exchanges $U$ and $V$) and complementation:

$$
\begin{gathered}F_1=\{(28,21),(21,28),(36,29),(29,36)\},\qquad F_2=\{(20,13),(13,20),(37,44),(44,37)\},\\
F_3=\{(12,37),(37,12),(20,45),(45,20)\}.\end{gathered}
$$

$F_1$ consists of the pairs of the known classes.
*$F_2$.* Let $p_T$ be the number of points of a point type $T$ and $l_S$ the number of lines of a line type $S$.
Counting the flags $(P,m)$ with given labels $(a_P,b_m)$ from the points and from the lines, the points, the lines,
and the elements of $U$ and $V$, gives $32$ linear equations in non-negative unknowns. For each pair of $F_2$ they
have no solution, not even a rational one: a rational vector $y$ with $A^{\mathsf T}y\ge0$ and $b\cdot y<0$ is stored
and verified in exact arithmetic (`hom2_farkas.py`; the vector is found in floating point, the verification
does not use it).
*$F_3$.* A depth-first search (`abenum3.c`) lists all labellings $P\mapsto a_P$ of the $57$ points of $A$
for which every pencil has a point type and every line a line type, up to $\mathrm{PGL}(3,7)$: the line types are
ordered; a fixed line $m_0$ gets the first type that occurs, in one arrangement out of each orbit of
$\mathrm{PGL}(2,7)$, and a second line through its first point is prescribed up to the group that fixes $m_0$
pointwise. For each of the four pairs of $F_3$ the search is complete ($252$, $1038$, $1257$, $1266$ jobs and $5.7\cdot10^{6}$, $3.6\cdot10^{7}$, $7.7\cdot10^{7}$, $1.2\cdot10^{7}$ nodes for $(20,45)$, $(45,20)$, $(12,37)$, $(37,12)$) and finds exactly one labelling,
with a stabiliser of order $24$. In a second stage (`hom2_stage2.py`) the numbers $|U|+8\rho$ are assigned to
the three orbits on every line $CP$ in all ways allowed by the point types, and a line of $\mathrm{PG}(3,7)$ is tested with
Lemma 2.1 as soon as its points have numbers. No assignment survives for any of the four labellings. (One
pair would be enough, since duality and complementation map classes to classes; the four runs are independent.)

**Proposition 5.4 (computation; uses the modular equality).** If a Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with $x=25$ is fixed by a homology of order $2$ with centre $C$ and
axis $A$, then $(n_C,m_A)$ is one of $(28,21)$, $(21,28)$, $(36,29)$, $(29,36)$, the pairs that occur for the six
known classes.


**Reduction to the pair $(28,21)$.** The complement of an $h$-invariant class is $h$-invariant, with $U$ and
$V$ replaced by their complements in the sets of points and lines of $A$; this exchanges $(28,21)$ and $(29,36)$. A
polarity that exchanges $C$ and $A$ normalises $\langle h\rangle$ and exchanges the roles of $U$ and $V$; it
exchanges $(28,21)$ and $(21,28)$. So the classes of the four pairs correspond to each other, and it is enough to
find all classes with $(|U|,|V|)=(28,21)$. From here on this is assumed; then $N=3$, $U$ is the set of points with
$a_P$ odd, $V$ is the set of lines with $b_m$ even, and after the reduction of the local types the labels are
$a_P\in\{0,\dots,6\}$ and $b_m\in\{1,\dots,7\}$, with $43$ multisets of labels on a line and $48$ pairs
$(a_P,\{b_m\})$ for a point.
A *labelling* is a function $P\mapsto a_P$ on the $57$ points of $A$ for which every line has a line type and
every pencil a point type. The first stage of the search lists all labellings up to $\mathrm{PGL}(3,7)$, which is
the group induced on $A$ by the centraliser of $h$; the second stage finds the classes over each labelling as for
$F_3$. A direct search for the labellings, as for $F_3$, is too long here (at least $3\cdot10^{10}$ nodes in a sample,
and no bound). The first stage was therefore split in two steps, and it was made a second time
in another way.

**Step 1: histograms.** Let $h_v$ be the number of points with $a_P=v$ and $g_w$ the number of lines with
$b_m=w$. Counting the points, the incident pairs of a point and a line of $V$, and the pairs of lines of $V$ on a
point, gives

$$
\sum_vh_v=57,\qquad\sum_vv\,h_v=8\,|V|,\qquad\sum_vv^2h_v=|V|^2+7\,|V|,\qquad\sum_{v\text{ odd}}h_v=|U|,
$$

and the same holds for $g$ with $U$ and $V$ exchanged (and even $w$ in the last sum). There are $268$ such
histograms $h$ and $285$ histograms $g$. For a pair $(h,g)$ the numbers $p_T$ and $l_S$ satisfy the equations used
for $F_2$ and, in addition, for every two labels $v\le w$: the lines of type $S$ contain together as many pairs of
points with labels $v$ and $w$ as there are such pairs, since two points lie on exactly one line; and dually for the
pairs of lines on a point. If this system has no non-negative rational solution, the pair is excluded by a rational
vector as above, verified in exact arithmetic (`hom2_histcert.py`). Result: $255$ of the histograms $h$ are excluded already without $g$ (the system with the equations for the points only), and of the $13\cdot285=3705$ remaining pairs $3 692$ are excluded. Thirteen pairs are left (Table 6): the three pairs of the known classes and ten others. All stored vectors were verified again by a separate run that does not use the linear programming solver.

|  | labels $a_P$ (value$^{\text{points}}$) | labels $b_m$ (value$^{\text{lines}}$) | $v$ | cases | seconds | labellings | distr. |
|---|---|---|---|---|---|---|---|
| 0 | $1^{5}$, $2^{22}$, $3^{12}$, $4^{7}$, $5^{11}$ | $1^{1}$, $2^{4}$, $3^{24}$, $4^{7}$, $5^{11}$, $6^{10}$ | $1$ | $6$ | $19$ | none$^{ p}$ | $1$ |
| 1 | $1^{6}$, $2^{20}$, $3^{12}$, $4^{9}$, $5^{10}$ | $2^{6}$, $3^{24}$, $4^{5}$, $5^{12}$, $6^{10}$ | $1$ | $68$ | $25$ | none$^{ p}$ | $132$ |
| 2 | $1^{6}$, $2^{20}$, $3^{12}$, $4^{9}$, $5^{10}$ | $1^{1}$, $2^{5}$, $3^{22}$, $4^{7}$, $5^{13}$, $6^{9}$ | $1$ | $68$ | $29$ | none$^{ p}$ | $128$ |
| 3 | $1^{6}$, $2^{20}$, $3^{12}$, $4^{9}$, $5^{10}$ | $1^{2}$, $2^{4}$, $3^{20}$, $4^{9}$, $5^{14}$, $6^{8}$ | $1$ | $68$ | $28$ | none$^{ p}$ | $10$ |
| 4 | $1^{7}$, $2^{18}$, $3^{12}$, $4^{11}$, $5^{9}$ | $2^{6}$, $3^{23}$, $4^{7}$, $5^{12}$, $6^{8}$, $7^{1}$ | $1$ | $837$ | $267$ | none | $4$ |
| 5 | $1^{7}$, $2^{18}$, $3^{12}$, $4^{11}$, $5^{9}$ | $1^{1}$, $2^{5}$, $3^{21}$, $4^{9}$, $5^{13}$, $6^{7}$, $7^{1}$ | $1$ | $837$ | $372$ | none | $14$ |
| 6 | $1^{7}$, $2^{18}$, $3^{12}$, $4^{11}$, $5^{9}$ | $1^{1}$, $2^{6}$, $3^{20}$, $4^{7}$, $5^{15}$, $6^{8}$ | $1$ | $837$ | $90$ | none | $78$ |
| 7 | $1^{8}$, $2^{16}$, $3^{12}$, $4^{13}$, $5^{8}$ | $2^{7}$, $3^{21}$, $4^{7}$, $5^{14}$, $6^{7}$, $7^{1}$ | $1$ | $7 049$ | $464$ | none | $14$ |
| 8 | $0^{1}$, $2^{21}$, $3^{28}$, $6^{7}$ | $1^{7}$, $3^{7}$, $4^{21}$, $5^{21}$, $7^{1}$ | $6$ | $2$ | $0$ | $\mathsf{D}$$^{ p}$ | $1$ |
| 9 | $0^{1}$, $1^{5}$, $2^{18}$, $3^{14}$, $4^{10}$, $5^{9}$ | $2^{5}$, $3^{25}$, $4^{7}$, $5^{10}$, $6^{9}$, $7^{1}$ | $1$ | $6$ | $13$ | none$^{ p}$ | $2$ |
| 10 | $0^{1}$, $1^{6}$, $2^{16}$, $3^{14}$, $4^{12}$, $5^{8}$ | $2^{6}$, $3^{23}$, $4^{7}$, $5^{12}$, $6^{8}$, $7^{1}$ | $1$ | $68$ | $62$ | none$^{ p}$ | $6$ |
| 11 | $0^{1}$, $1^{7}$, $2^{14}$, $3^{14}$, $4^{14}$, $5^{7}$ | $2^{7}$, $3^{21}$, $4^{7}$, $5^{14}$, $6^{7}$, $7^{1}$ | $1$ | $837$ | $112$ | $\mathsf{CP}$ | $12$ |
| 12 | $0^{8}$, $3^{28}$, $4^{21}$ | $3^{28}$, $4^{21}$, $7^{8}$ | $0$ | $2$ | $1$ | $\mathsf{BD}$$^{ p}$ | $1$ |


*Table 6.* The thirteen pairs of histograms for $(|U|,|V|)=(28,21)$ that are not excluded by counting. Step 2: the label $v$ of the frame, the number
of cases, the time of the run, and the labellings found (one labelling up to $\mathrm{PGL}(3,7)$ for the pairs of the known classes); ${}^{p}$: the
residual unsatisfiability proof of every encoded case was checked (in the initial run for the 8 pairs marked ${}^{p}$; the completing run recorded in §8 extended the checked proofs to all 13 pairs, 10 685 cases). Last column: the number of distributions of the second route.


**Step 2: the labellings for a pair of histograms.** For a pair $(h,g)$ the labellings are the solutions
of a propositional formula (`hom2_sat.py`): a variable for each point and label; for each line a variable
for each line type, with clauses that tie it to the labels of the eight points; the same for the pencils; and
counters which say that exactly $h_v$ points have the label $v$ and exactly $g_w$ lines have $b_m=w$. All solutions
are listed (each one is excluded by a clause after it is found), so the result is a list of labellings together with
the statement that there is no other. The group $\mathrm{PGL}(3,7)$ is used through a quadrangle.

**Lemma 5.5.** A set of at least five points of a projective plane with no four collinear points contains four points no three of
which are collinear. So does a set of at least four points with no three collinear points.


*Proof.* If a line $l$ contains three points $a$, $b$, $c$ of the set, let $d$, $e$ be two points of the set off $l$. The line
$de$ meets $l$ in one point, so two of $a$, $b$, $c$, say $a$ and $b$, are not on $de$, and no three of $a$, $b$,
$d$, $e$ are collinear. If no line contains three points of the set, any four points of it form a quadrangle. *q.e.d.*

Let $v$ be a label with $h_v\ge5$ such that no line type has more than three points with label $v$, or with
$h_v\ge4$ and no line type with more than two; among these the one with the smallest $h_v$ is taken ($v=1$ for eleven of the thirteen pairs, $v=6$ for the pair of $\mathsf{D}$ and $v=0$ for the pair of $\mathsf{BD}$). By
Lemma 5.5 the points with label $v$ contain a quadrangle, and since $\mathrm{PGL}(3,7)$ is transitive on
ordered quadrangles, the four points of a fixed frame get the label $v$. The set of the other $h_v-4$ points with
label $v$ is then prescribed, in all ways up to the $24$ collineations that permute the frame and with no more of
these points on a line than the line types allow: between $2$ and $7 049$ cases (Table 6). The cases are passed to one
solver one after the other, as assumptions, so that what the solver learns in one case is used in the others.

**Result.** All thirteen problems were decided (Table 6; CaDiCaL [cadical] through PySAT [pysat], $25$ minutes in all). Ten pairs have no
labelling. The pairs of $\mathsf{BD}$, $\mathsf{D}$ and $\mathsf{CP}$ have exactly one labelling each up to $\mathrm{PGL}(3,7)$, and the stabilisers of these labellings in $\mathrm{PGL}(3,7)$ have orders $336$,
$42$ and $14$. For $\mathsf{BD}$ the $8$ points with $a_P=0$ form an arc, hence a conic by Segre's theorem [Seg55], and $V$ is the set of the $21$ lines that miss it. For $8$ of the pairs (marked in Table 6) the computation was made a second time with one solver call for each case, and the proof of the
solver that the call has no further solution (in the DRUP format) was verified with a checker written for this purpose (`rupcheck.c`, a forward check by unit
propagation, tested on valid and invalid proofs): $288$ calls, with the same results. In the completing run
recorded in §8 the remaining five pairs were proof-checked the same way; all $10\,685$ cases of the thirteen
problems now have a verified proof.

**The same by another route: distributions.** Before step 2 was found in this form, the labellings had been
determined in a longer way, which is kept as a check. For each of the $13$ pairs the integer solutions $(p,l)$ of
the counting system of step 1 were listed with CP-SAT [ortools] on an exact integer model:
$1 920$ solutions, with $403$ different vectors $l$. Such a vector is a *distribution*: it says how
many lines of each type a labelling has. For $5$ of the $13$ pairs (numbers 0, 3, 8, 9, 12 of Table 6) the list was computed a second time by an exhaustive search written for this purpose (`intsol.c`), with the same result; for the other pairs that search did not finish within the limits of a few minutes that were set, and the list rests on CP-SAT alone. For each distribution the formula of step 2 was solved with
counters for the numbers of lines and points of each type in place of the histograms, and with the group used in
one of three ways: (a) a line of a type with few lines is moved to a fixed line $m_0$, in one arrangement out of
each orbit of $\mathrm{PGL}(2,7)$, and for up to $600$ elements $\gamma$ of the stabiliser of the arrangement the
condition is added that the labelling is not larger than its image under $\gamma$ in the lexicographic order; (b) a
quadrangle as in step 2, with the lexicographic condition for the $24$ collineations that permute the frame; (c) as
in step 2. All $403$ distributions were decided in the way (c), in a median time of $2$ seconds (at most $143$). Before that,
$169$ distributions had been decided in the way (a) and $76$ in the way (b), which are much slower on part of them (minutes, and for (a) not at all within the
limits that were set); for the $240$ distributions that were decided in at least two ways the results are the same, and for $22$ distributions the proof of the solver was checked.
Exactly three distributions have labellings, and they are the three labellings of step 2.

**The second stage.** Over the labelling of $\mathsf{BD}$ (respectively $\mathsf{D}$, $\mathsf{CP}$) the second stage finds exactly three classes, all copies of $\mathsf{BD}$ (respectively $\mathsf{D}$, $\mathsf{CP}$). (The three classes over
a labelling are permuted by the homologies of order $3$ with centre $C$ and axis $A$, which commute with $h$ and fix every point of $A$.) A labelling with a stabiliser of order $s$ has
$5 630 688/s$ images under $\mathrm{PGL}(3,7)$, so there are

$$
3\cdot\frac{5\,630\,688}{336}+3\cdot\frac{5\,630\,688}{42}+3\cdot\frac{5\,630\,688}{14}=50\,274+402\,192+1\,206\,576=1\,659\,042
$$

classes with $(|U|,|V|)=(28,21)$. These are exactly the numbers (2) for the $t=175$, $28$ and $28$ homologies with $(|U|,|V|)=(28,21)$ in the stabilisers of $\mathsf{BD}$, $\mathsf{D}$ and
$\mathsf{CP}$, with $|C_G(h)|=33 784 128$.

**Theorem 5.6 (computation; Lemmas 2.2, 2.1, 5.3, 5.5, Proposition 5.4 and the modular equality).** Let $h$ be a homology of order $2$ of $\mathrm{PGL}(4,7)$. Exactly $6 636 168$ Cameron–Liebler line classes with $x=25$ are fixed by $h$: $100 548$ copies of $\mathsf{BD}$,
$804 384$ of $\mathsf{D}$, $2 413 152$ of $\mathsf{CP}$, and the same numbers of copies of their duals. So a class with $x=25$ that is fixed by a homology of order $2$ is equivalent under $G$ to one
of the six representatives of Table 1.


*Proof.* By Proposition 5.4 the pair $(|U|,|V|)$ is one of four, and the classes with $(|U|,|V|)=(28,21)$ are the $1 659 042$ classes just found. The complement
of each of them has the pair $(29,36)$, and it is a copy of the dual class, since for the six classes the dual is the complement. The images under a polarity that exchanges
$C$ and $A$ have the pair $(21,28)$ and are copies of the duals as well, and their complements have the pair $(36,29)$. This gives $4\cdot1 659 042$ classes. *q.e.d.*


**Checks of this computation.**

*(1)* The second stage and the depth-first search for labellings return, for $x=1$, the $116$ stars and planes of the fixed points and planes, and for $x=2$ the
$2 794$ unions of a fixed star and a fixed plane. (The run for $x=2$ exposed an error in the first version of the list of types, a parity rule that was right only for odd $x$;
the lists for $x=25$ were not changed by the correction.)
*(2)* Step 2 and the route through the distributions use the same formula for the types, but they use the counting conditions and the group in different ways, and they give
the same three labellings.
*(3)* Two earlier searches, which were complete only in part, agree as far as they go: the depth-first search for $(28,21)$ on the $195$ jobs of its first line type
($1.8\cdot10^{8}$ nodes) gives the labelling of $\mathsf{BD}$ and no other; and a search with the formula of step 2 but without histograms, organised by a family of six line types of which
every labelling has a line (an exact certificate of the same kind as in step 1, `hom2_family.py`), was completed for three of the six types and returns the labellings of
$\mathsf{D}$, $\mathsf{CP}$ and $\mathsf{BD}$ and no other.

## 6. Proof of Theorem 1.1, and the other parameters


*Proof.* Let $X$ be a class with $x=25$ and let $g\ne1$ be in its stabiliser. A power of $g$ has prime order, so we may
assume that $g$ has order $2$, $3$, $5$, $7$ or $19$, and up to conjugacy and powers $g$ is one of the twelve
elements of Table 2. If the order is $5$, $7$ or $19$, then $X$ is equivalent to one of the six classes by
Theorem 3.1. If the order is $3$, then $g$ has ten fixed points by Theorems 4.4 and 4.6, and
$X$ is equivalent to $\mathsf{BD}$, $\mathsf{BD}^*$, $\mathsf{D}$ or $\mathsf{D}^*$ by Theorem 4.7. If the order is $2$, then $g$ has fixed
points because $25$ is odd (Proposition 3.2), and $X$ is equivalent to one of the six classes by Theorem 5.2 or by
Theorem 5.6. *q.e.d.*

The theorem can be read from the other side. By Theorem 1.1, a seventh class with $x=25$ would have a trivial stabiliser
and could not be found by any search that prescribes a group of collineations (every one of the six classes is fixed by a homology of
order $2$, Table 2).

**The parameters $18$, $21$ and $24$.** There is no class with $x=18$ [Ba26b], and a
class with $x=21$ or $24$ has trivial stabiliser by [Ba26a]; that theorem is computer-assisted and was obtained
by other means. The computations of this paper were made for these parameters as well, where the method allows it,
and they agree with it: no class with $x\in\{18,21,24\}$ is fixed by an element of order $5$, $7$ or $19$ (the same lattice files with $x=18,21,24$ in the supplement; for order $5$ the value $d_H=5$ excludes these $x$), by an element of order $3$ (Theorems 4.4, 4.6, 4.7) or by an involution that
fixes two skew lines pointwise (Theorem 5.2). For the homologies of order $2$ the first two stages of
Section 5.2 are complete for $x=18$ and for some of the pairs $(|U|,|V|)$ for $x=21$ and $x=24$, with no
class; the remaining pairs were not treated with the method of steps 1 and 2. So for $x=21$ and $24$ this paper gives
an independent confirmation of the theorem of [Ba26a] except for the homologies of order $2$ (and, for $x=24$,
the involutions without fixed points).

## 7. What was checked, what was not, and limits

Throughout, a theorem marked (computation) or (computer-assisted) is a checked computation; the lemmas and corollaries without the mark are proved in prose, with the selected Lean arithmetic steps listed in §8. Citations are in brackets.


(1) *Every class found is verified exactly.* In the lattice enumerations each vector is recomputed from its integer coefficients and tested to be $0/1$, and the numbers $n_P$ are tested against the orbit equations in integer arithmetic. In Sections 4 and 5 every candidate passes the test of Lemma 2.1 on all $2850$ lines. Classes are identified by canonical forms.
(2) *Numbers of copies.* For each of the twelve types and each of the six classes, the number of invariant copies found equals the number (2) computed from the stabiliser of the class (Table 2). This is a strong test that a search loses none of the known classes. It cannot detect a search that loses only an unknown class.
(3) *The lattices* are certified by Smith normal forms, and the floating-point pruning by interval arithmetic (Section 3). The enumerations for two of the four types of order $7$ were made with two programs (fplll and the box-pruned enumerator) on two differently constructed lattices, with the same results. An exact solver (CP-SAT on the orbit model) confirms the cases where it finishes: order $19$, and the Jordan types $(4)$ and $(2,2)$ of order $7$.
(4) *The trivial classes.* Each search of Sections 4 and 5 was also run for the parameters $1$ and $2$, where the answer is known: the stars, the planes and the unions of a star and a plane that are fixed by the element. The numbers agree in all cases (for the homologies of order $2$ this test was made with the depth-first search of the first stage, not with steps 1 and 2).
(5) *The identities.* Lemma 2.2 and the modular equality were tested on nine classes, for all lines and points; Lemma 5.3 on the $924$ homologies of order $2$ in the stabilisers of the six classes.
(6) *Redundant tests.* The search of Theorem 5.2 gives the same result without the modular equality and without the identities for the second line.
(7) *The homologies of order $2$.* The certificates of step 1 are verified in exact rational arithmetic, and were verified a second time by a run that does not use the linear programming solver. Step 2 was repeated for $8$ of the $13$ pairs with the residual unsatisfiability proof of every encoded case  checked by a proof checker ($288$ solver calls), and after the completing run of §8 for all $13$ pairs ($10\,685$ cases). The labellings were determined a second time by the route through the $403$ distributions, in which $240$ distributions were decided in at least two ways and $22$ with a checked proof; the result is the same. The three labellings had also been found by two earlier searches, which were complete only in part (the checks after Theorem 5.6).


**What is not checked.**

The certificates of the lattice enumerations bound rounding errors; they do not prove the programs correct.
Lemmas 4.1, 4.3, 4.5, 5.1, 5.3 and 5.5 are proved by hand in a few lines
each. [GMo14, Lemma 4] and [GMe14, Theorem 1.1] are used as published; they were tested, not proved
again. Each search of Sections 4 and 5 was programmed once; only the labellings of
Section 5.2 were found by two routes. The enumerations of
Theorem 4.7 were made with one program; 52 of them were repeated on a second basis (§4.4(vi)). In Section 5.2, step 2 was proof-checked for all thirteen pairs in the completing run of §8 ($10\,685$ cases); it rests on one encoding of the types, which was written once and is shared by all routes; an encoding that loses labellings would pass a proof check, and the tests against this are that the three
known labellings are found and that the counts of copies come out right. The list of distributions of the second route rests on CP-SAT for the $8$ pairs that
were not recomputed; step 2 does not use this list. The exactness of the certificates rests on Python's rational arithmetic; the correctness of `rupcheck.c` and of nauty's canonical forms is trusted.
No part of the paper has been read or rerun by another human referee. Outside the automated verification of §8 (machine runs and model reviews), the only Lean statements are the abstract arithmetic and combinatorial ones listed there, and no computational result is formalised. The supplement
contains a script that reruns the last step on any machine.

## 8. Verification

The paper was put through the following checks; the records are in the deposit (`records/`).

*Prior-art gate.* A frozen claim sheet of 25 rows was searched on 23 December 2026: arXiv (33 entries for
`Cameron-Liebler`), zbMATH Open (51 records), OpenAlex (21 works since 1 November 2026), Zenodo (12 relevant
records), GitHub code search, together with the author's search of 21–22 December recorded in §9. The two
published inputs, the pattern identities [GMo14, Lemma 4] and the modular equality [GMe14, Theorem 1.1], are
cited, not claimed; the classification of Theorem 1.1 and the hand lemmas of Sections 4–5 were not found in those
sources (records `GATE.md`, `SCOUT.md`). Coverage limits: paywalled issues were reached through zbMATH indexing
only, and a private or unindexed manuscript cannot be excluded.

*Supplement.* The supplement (3373 files, of which 3372 are listed in `SHA256SUMS`) was checked from a fresh
unpack. `sha256sum -c SHA256SUMS` passes on all 3372 entries. `checks_F.py --hom2` ends in `ALL CHECKS PASSED`
(17 checks: checksums; 268 and 285 histograms with 255 and 3692 certificates verified in exact rational arithmetic;
1920 integer solutions and 403 distributions; the second route; the three labellings with stabilisers 336, 42 and
14; agreement of step 2 with the stored runs; the second stage's 1 659 042 classes; and the `rupcheck.c` control).
The original supplement manifest (3372 entries) and the final deposit `SHA256SUMS` are separate manifests; the `prf` records added by the completing run are listed in the deposit manifest. The full `checks_F.py` (the checks of the author's working report `reportE.pdf` in the supplement as well as of the last step) was also run on a fresh unpack of the supplement: it reports 95 checks passed, none failed, and ends with `ALL CHECKS PASSED` (log `records/proofcheck/checks_F_full.log`). The code, certificates and logs are in the supplement. Re-executed in this verification: the proof check of step 2 (completing workload and optional rerun) and the `checks_F.py` scripts, which re-run small enumerations and certificate checks; only cross-checked from the stored records (not re-enumerated from scratch): the large lattice enumerations, the order-3 searches, the §5.1 search, the F3 search, the step-1 linear programs and the second stage.

*The proof check of step 2.* Following the instruction file that accompanies the supplement, the proof check of
step 2 was completed for the remaining five profiles (pairs of histograms) 4, 5, 6, 7 and 11 (the other eight were already proof-checked).
The completing workload was split over two machines: profile 7 on one and profiles 4, 5, 6, 11 on the other (the eight earlier profiles were checked earlier, on one machine; this is partitioned execution on two machines, not two complete reproductions); the new
`hom2_framesat_x25_28_21_prf_p*.jsonl` files were then combined in one folder. Step 2 there ends with exit code 0
and the line

`PROOF CHECK COMPLETE: every solver answer of step 2 is verified for 13 of 13 profiles; three labellings (stabilisers 14, 42, 336), the same as in the stored runs`

and `checks_F.py --hom2` then ends with `ALL CHECKS PASSED`. All 10 685 cases of the thirteen profiles now carry a
verified proof (the 288 cases of the earlier run among them). The optional rerun of step 2 without proofs gives
`RERUN COMPLETE AND IN AGREEMENT: 13 of 13 profiles give the same labellings as the stored runs`. The proof checker verifies the unsatisfiable proof of each encoded case (after blocking earlier solutions in the trial); the encoding of a case, the frame reduction and the blocking clauses are not certified by it, and the shared-encoding disclaimer of §7 applies. The records are `proofcheck_result.txt`, the `prf` files (177 files) and the printed logs of steps 4 and 5 (steps 4 and 5 are the numbered steps of the instruction file; 'docx' in the records is that instruction file); the supplement zip and its `SHA256SUMS` are in the deposit.

*The Lean core.* Selected abstract statements and arithmetic consequences of Sections 2, 4, 5 and equation (2) are formalised in Lean 4 (several as the arithmetic step only, as listed)
(Lean 4.25.0, Mathlib v4.25.0), in the project `PG25`: modules `PG25/Basic.lean`, `PG25/Lemmas.lean`,
`PG25/Geometry.lean`, `PG25/Copies.lean`, the layer-10 bridge module `PG25/Bridge.lean` and the layer-8b witness module
`PG25/SatWitness.lean`, pinned at commit `4dc41c5`. No projective space over $\mathbb{F}_7$, field or collineation group is constructed: every lemma is stated for an abstract
incidence structure, with the classical incidence numbers as hypotheses; the one concrete incidence structure is the point–line geometry of $\mathrm{PG}(3,2)$ used as a witness in `PG25/SatWitness.lean`.

- Lemma 2.1: `pencil_sum_identity` (`PG25/Basic.lean:166`) and `converse_point_sums` (`PG25/Basic.lean:187`): the
  point-sum formula, and the converse giving a rational weight function whose line sums are the indicator of the
  set `X` of larger-sum lines (the indicator condition only; the parameter `∑ u` is not derived by the Lean
  statement). The structure has unique line through two points, `q+1` points on a line, `q²+q+1` lines through a
  point and two distinct lines meeting in at most one point; a class is taken in its row-space form.
- Lemma 4.1: `residue_lemma` (`PG25/Lemmas.lean:79`): the combinatorial core, α(a) + β(b) ∈ {0, 1} in `ZMod r`
  with `r ≥ 3` forces α or β constant; the reduction of the geometric case to this statement is prose.
- Corollary 4.2: `transversal_corollary` (`PG25/Lemmas.lean:156`, arithmetic step only, a rearrangement): the consequence
  `x = (q+1)s − q(e₁+e₂)` ⇒ `(q+1)  divides  x − (e₁+e₂)`; the incidence count is prose.
- Lemma 4.3: `diag_constant` (`PG25/Lemmas.lean:136`): two {0,1}-valued functions whose difference is constant
  modulo `r ≥ 3` have constant difference.
- Lemma 4.5: `homology_r_point` and `homology_r_flag` (`PG25/Lemmas.lean:166`, `PG25/Lemmas.lean:173`, arithmetic
  steps only): the divisibility identities `x − |V| + q s − u = r k` and `s + t − u − v − N = r k`; the range
  bounds and the integrality of `N` are prose.
- Lemma 5.1: `involution_two_lines` and `involution_parity` (`PG25/Lemmas.lean:189`, `PG25/Lemmas.lean:202`,
  arithmetic steps only; `involution_parity` is a rearrangement): the alternating-sum identity `t′ = R_a + C_b − t − e₁ − e₂` and the parity
  `t − T = 2s`; parts (a), (d) and the pattern identity are prose.
- Lemma 5.3: `homology_two_s` (`PG25/Lemmas.lean:185`, trivial rearrangement only: it is `h.symm`, the hypothesis
  `a + b − u − v − N = 2s` restated): the orbit-number identity `2s = a + b − u − v − N`; parts (a), (c), (d) and
  the derivation from the pencil identities are prose.
- Lemma 5.5: `quadrangle_of_five` and `quadrangle_of_four` (`PG25/Geometry.lean:28`, `PG25/Geometry.lean:164`): five
  points with no four collinear contain a quadrangle (and the four-point form), stated for the abstract `Setup`
  (a PG(3,q)-type linear space without planes; the proof uses only the unique-line and at-most-one-point axioms,
  so the plane argument carries over, but the projective-plane instantiation is not itself formalised).
- Equation (2): `conj_fiber_card`, `orbit_fiber_card` and `invariant_copy_count` (`PG25/Copies.lean:36`, `PG25/Copies.lean:113`,
  `PG25/Copies.lean:181`): the cleared-denominator form `t |C_G(g)| = |Stab(Y)|·|{Z ∈ orbit(Y) : g·Z = Z}|` for a finite group
  acting on a finite set.

The kernel reports only standard axioms for the 33 required declarations of the gate (15 mathematical statements
and 18 bridge statements; `PG25/Bridge.lean` restates the three local definitions and the 15 statements under
their prose names): 28 depend on `propext`, `Classical.choice` and `Quot.sound`, 3 on `propext` and `Quot.sound`
only, and 2 on no axioms. The gate script prints `PASS (33 declarations, standard axioms only)` and
sweeps 153 `PG25` constants with none non-standard; the six planted defects of `tests/tamper.sh` are all rejected. The battery layers 1–9 at the pin: Gate `PASS (33 declarations, standard axioms only)`; tamper 6/6 planted defects rejected; conclusion mutations 55/55 rejected (0 survived); contradiction probe 0 contradictory (20 probed ok, 4 hypothesis-free, of the 24 theorem/lemma declarations audited (21 in the four non-bridge modules plus the three definition lemmas of `PG25/Bridge.lean`)); hypothesis ablation 42 needed, 0 unused, 0 skipped, 0 timeout (the tool does not delete instance arguments; the `[Nonempty A]`, `[Nonempty B]` assumptions of `residue_lemma` are logically unnecessary — the statement is trivial for empty types); linter 0 warnings in 6 files (library) and 0 in scratch; satisfiability (layer 8) 3 of 24 certified by the automated witness search (all hypothesis-free binders) and 21 unresolved, then layer 8b credits the 21 remaining statements as SAT-BY-WITNESS through the hand-written witnesses of `PG25/SatWitness.lean` (each a closed full application of the statement at concrete data; 0 rejected claims), reported separately from the 3 automated certificates: the 11 statements with a `Setup` binder are witnessed by the point–line geometry of $\mathrm{PG}(3,2)$ (`q = 2`, 15 points, 35 lines, which satisfies all `Setup` axioms) and the 10 arithmetic statements at small integer values; thus all 24 audited theorem/lemma declarations have Lean-checked jointly satisfiable hypotheses, and no statement is refuted or invalid; bridge inventory 8 notions, heuristic 1 has-bridge and 7 NO-BRIDGE (the layer-10 bridge module supplies three definitional restatements and 15 aliases; five of the eight inventory notions `Setup`, `Inc`, `lnPts`, `ptLines`, `IsQuad` have no separate bridge). The report and records are `records/lean_battery/`. What is
*not* formalised: anything at PG(3,7) itself; the equivalence of the row-space definition of a class with the spread definition ([CL82; Pe91]); the geometric reductions behind Lemmas 4.1, 4.3, 4.5, 5.1 and 5.3;
Lemma 5.1(a), (d) and the second clause of 5.1(c); Lemma 5.3(a), (c), (d) and the range of 5.3(b); the range bounds and the integrality of `N` in Lemma 4.5; the parameter
in the converse of Lemma 2.1; the $\mathrm{PG}(3,7)$ instantiation of Lemma 5.5 (the witness uses $\mathrm{PG}(3,2)$); Lemma 2.2 (Lemma 4 of [GMo14]) and
the modular equality (Theorem 1.1 of [GMe14]), used as published; Corollary 4.2's incidence count; and the
computational Theorems 3.1, 4.4, 4.6, 4.7, 5.2, 5.6, Proposition 5.4 and all numbers of Tables 1–6. No part of
Theorem 1.1 is formalised in full.

*Review and the later layers.* The definition bridges (layer 10) are the three lemmas and 15 aliases of `PG25/Bridge.lean`; the name and line anchors (layer 11) were checked by script (15 anchors resolve to declaration lines at the pin) and the prose-versus-code review is the independent review by four reviewer models to which the frozen revision was dispatched concurrently with the same full remit (layers 12–15 were first run on the frozen r1 text, `records/frozen_revision_r1.txt`; the revised r2 text was re-reviewed, `records/frozen_revision_r2.txt`; the final r3 text was checked in round 3, `records/frozen_revision_r3.txt`, and the few editorial corrections then applied are listed in `REVIEW_TRIAGE.md`); the reports and the disposition of every finding are in `REVIEW_TRIAGE.md` and `reviews/`. The layer numbers are the verification levels of the pipeline: 10 definition bridges, 11 name/line anchors, 12 independent review, 13 blind restatement, 14 restatement audit, 15 claim table. Layer 13: a blind restatement of the nine formalised mathematical items by a model that wrote neither the Lean nor the paper (`LAYER13_BLIND.md`, `layer13/`), compared by inspection with the Lean statements, no difference of content. The layer-8b witness module `PG25/SatWitness.lean` was added after the three review rounds; it adds no audited statement and changes no existing declaration. Layers 14 and 15: `LAYER14.md` (statement-by-statement restatement audit; it recomputed the arithmetic and corrected the order of PGL(4,7) from 2⁹ to 2¹⁰ in §1) and `LAYER15_CLAIMS.md` (claim-by-claim table from the signed gate).

## 9. Prior art: literature searched

On 21 and 22 December 2026 the following were searched for a classification of the Cameron–Liebler line classes of $\mathrm{PG}(3,7)$ with parameter $25$,
with or without a prescribed group, and for further examples with $q=7$: arXiv, OpenAlex (the $40$ records since 2018 with the name in title or abstract, and the $19$ papers
citing [CP17]), GitHub, Mathlib, and Zenodo.
*Found*: the three classes, in [BD99], [GMP18] and [CP17]; the statement in the survey [Ih24] that derivation gives $1$, $3$, $5$ additional examples for
$q=7,9,11$; the author's own notes [Ba26a; Ba26b; Ba26e; Ba26g]. *Not found*: any list of the classes with $x=25$ of $\mathrm{PG}(3,7)$ under a symmetry assumption, any statement
on the number of such classes, a bound on the stabiliser of a further class, or the stabiliser order $784$ of the class of [CP17].
The author's last pass, for Theorem 1.1 as it is stated here, was made on 22 December 2026: arXiv (two searches; the papers returned are constructions and general theory, none
on $q=7$), OpenAlex (the $11$ records since 15 November with the name in title or abstract, all of them the author's Zenodo records), GitHub (web search only; the repositories
found are the author's), Mathlib (commit `e533319` of 22 December, no file with the name), and Zenodo ($11$ records for the name, all of them the author's).
*Relation to earlier work.* The pattern of a line and its identities are from [GMo14] and were used in [GMa18] for all lines at once; no use of them on the fixed
lines of a collineation was found. The modular equality is from [GMe14]. For $x=18,21,24$ the statements proved here on the way are contained in [Ba26a; Ba26b]. The
hand proofs of [Ba26e; Ba26g] cover elations, the order-$19$ case, the order-$7$ types $(4)$ and $(2,2)$ and the involutions without fixed points (the list for the type $(3,1)$ is added here); for affine classes a statement like
Corollary 4.2 is in [Ba26f], of which only the abstract was read.
*Not checked*: talks and unpublished computer classifications; the full texts of [Ba26e; Ba26f; Ba26g] for a statement like Lemma 4.1 or Lemma 4.5; of the
papers citing [CP17] only the titles were read, apart from the survey; [CP17] and [GMP18] were read in their arXiv versions. A search of this kind can only
report what it did not find.

**Supplement.** The supplement contains the programs (Python and C), the lattices with their certificates, the results of all
searches as text files, the labellings, the certificates of step 1, and a script `checks_F.py` that tests
the stored results against each other and against the numbers stated in this paper. The file `README.md`
lists the files and says how to rerun each part.

## 10. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts, to run the prior-art searches, the numerical checks and the verification battery, and to draft this paper. The research idea, the choice of problem and the direction of the work were the author's, and the assistant worked under the author's direction throughout. The author reviewed the paper, checked each numbered statement against its informal counterpart by hand, and takes responsibility for all content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean formalisation, the paper says so in its verification section.

## References

* J. Bald, Cameron–Liebler line classes in $\mathrm{PG}(3,7)$ at $x=18,21,24$, Zenodo, 2026, doi:10.5281/zenodo.24810797. [Ba26a]
* J. Bald, Cameron–Liebler line classes in $\mathrm{PG}(3,7)$: there is no class with parameter $18$, Zenodo, 2026, doi:10.5281/zenodo.25297490. [Ba26b]
* J. Bald, Collineations of Cameron–Liebler line classes of $\mathrm{PG}(3,q)$, with a Lean 4 arithmetic core, Zenodo, 2026, doi:10.5281/zenodo.25496741. [Ba26e]
* J. Bald, Collineations of affine Cameron–Liebler line classes, with a Lean 4 arithmetic core, Zenodo, 2026, doi:10.5281/zenodo.25464396. [Ba26f]
* J. Bald, Defect identities and collineations of order $p$ of Cameron–Liebler line classes of $\mathrm{PG}(3,p^h)$, with a Lean 4 arithmetic core, Zenodo, 2026, doi:10.5281/zenodo.25502936. [Ba26g]
* J. Bald, Cameron–Liebler line classes of $\mathrm{PG}(3,q)$ as lattice points, with a Lean 4 core, Zenodo, 2026, doi:10.5281/zenodo.25546305. [partD]
* A. Biere, K. Fazekas, M. Fleury, M. Heisinger, CaDiCaL, Kissat, Paracooba, Plingeling and Treengeling entering the SAT Competition 2020, in: Proc. SAT Competition 2020, Univ. of Helsinki, 2020, 51–53; version 1.5.3, used through PySAT [pysat]. [cadical]
* A. A. Bruen, K. Drudge, The construction of Cameron–Liebler line classes in $\mathrm{PG}(3,q)$, Finite Fields Appl. 5 (1999) 35–45. [BD99]
* P. J. Cameron, R. A. Liebler, Tactical decompositions and orbits of projective groups, Linear Algebra Appl. 46 (1982) 91–102. [CL82]
* A. Cossidente, F. Pavese, New Cameron–Liebler line classes with parameter $\frac{q^2+1}{2}$, J. Algebraic Combin. 49 (2019) 193–208; arXiv:1707.01878. [CP17]
* U. Fincke, M. Pohst, Improved methods for calculating vectors of short length in a lattice, including a complexity analysis, Math. Comp. 44 (1985) 463–471. [FP85]
* The FLINT team, FLINT: Fast Library for Number Theory, https://flintlib.org; used through python-flint. [flint]
* The FPLLL development team, fplll, a lattice reduction library, https://github.com/fplll/fplll; used through fpylll. [fplll]
* A. L. Gavrilyuk, I. Matkin, Cameron–Liebler line classes in $\mathrm{PG}(3,5)$, J. Combin. Des. 26 (2018) 563–580; arXiv:1803.10442. [GMa18]
* A. L. Gavrilyuk, K. Metsch, A modular equality for Cameron–Liebler line classes, J. Combin. Theory Ser. A 127 (2014) 224–242. [GMe14]
* A. L. Gavrilyuk, I. Yu. Mogilnykh, Cameron–Liebler line classes in $\mathrm{PG}(n,4)$, Des. Codes Cryptogr. 73 (2014) 969–982; arXiv:1205.2351. [GMo14]
* A. L. Gavrilyuk, I. Matkin, T. Penttila, Derivation of Cameron–Liebler line classes, Des. Codes Cryptogr. 86 (2018) 231–236; arXiv:1609.03774. [GMP18]
* A. Ignatiev, A. Morgado, J. Marques-Silva, PySAT: a Python toolkit for prototyping with SAT oracles, in: SAT 2018, Lecture Notes in Comput. Sci. 10929, Springer, 2018, 428–437. [pysat]
* F. Ihringer, A survey of Cameron–Liebler sets and low degree Boolean functions in Grassmann graphs, arXiv:2411.16288. [Ih24]
* D. E. Knuth, Estimating the efficiency of backtrack programs, Math. Comp. 29 (1975) 121–136. [Kn75]
* B. D. McKay, A. Piperno, Practical graph isomorphism, II, J. Symbolic Comput. 60 (2014) 94–112; used through pynauty. [nauty]
* T. Penttila, Cameron–Liebler line classes in $\mathrm{PG}(3,q)$, Geom. Dedicata 37 (1991) 245–252. [Pe91]
* L. Perron, F. Didier, CP-SAT, Google OR-Tools, https://developers.google.com/optimization/cp/cp_solver. [ortools]
* A. Wassermann, Solving the market split problem with lattice enumeration, arXiv:2508.08702, 2025. [Wa25]
* B. Segre, Ovals in a finite projective plane, Canad. J. Math. 7 (1955) 414–416. [Seg55]