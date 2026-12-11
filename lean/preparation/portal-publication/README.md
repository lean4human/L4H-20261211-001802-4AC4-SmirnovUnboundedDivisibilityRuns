# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Smirnov’s question on unbounded Fibonacci–Tribonacci divisibility runs

## Original statement

    Let $x,y,a,b,c\in\mathbb Z$. Define the generalized Fibonacci sequence $(P_n)_{n\ge1}$ and generalized Tribonacci sequence $(Q_n)_{n\ge1}$ by
    $$P_1=x,\quad P_2=y,\quad P_{n+2}=P_{n+1}+P_n\quad(n\ge1),$$
    $$Q_1=a,\quad Q_2=b,\quad Q_3=c,\quad Q_{n+3}=Q_{n+2}+Q_{n+1}+Q_n\quad(n\ge1).$$
    The initial divisibility run length is
    $$L(x,y;a,b,c)=\sup\{\ell\in\mathbb Z_{\ge0}:\ \forall n\in\mathbb Z,\ 1\le n\le\ell\Rightarrow (P_n\ne0\ \land\ P_n\mid Q_n)\}.$$
    The supremum is taken in the extended nonnegative integers, with length zero allowed and length infinity if all indices satisfy the conditions. A zero denominator ends the run.
    
    For every integer $B\ge1$, define the finite set
    $$C_B=\{(x,y,a,b,c)\in([-B,B]\cap\mathbb Z)^5:\ (x,y)\ne(0,0),\ (a,b,c)\ne(0,0,0)\}$$
    and put
    $$E(B)=\max_{(x,y,a,b,c)\in C_B}L(x,y;a,b,c).$$
    Theorem 1 of Smirnov’s paper ensures that every admissible run is finite.
    
    Section 7 asks whether $E(B)\to\infty$ as $B\to\infty$. Prove the affirmative statement
    $$\forall r\in\mathbb Z_{\ge0},\ \exists B_0\in\mathbb Z_{\ge1},\ \forall B\in\mathbb Z_{\ge1},\quad B\ge B_0\Rightarrow E(B)\ge r.$$

## Source or original work

    Nicholas Smirnov, Finite Divisibility Runs Between Generalized Fibonacci and Tribonacci Sequences, Integers 26 (2026), A122. Section 7, printed page 11, and definitions in equations (1) and (2), printed page 2. Published October 7, 2026. DOI 10.5281/zenodo.23217284.

## Definitions and assumptions

    All seeds are integers. The denominator pair and numerator triple are each nonzero as a tuple. Common factors and individual zero coordinates are permitted. Divisibility is in $\mathbb Z$, and every denominator in the initial run must be nonzero. The radius is a positive integer. For real radii $B\ge1$, the integer seed box equals that for $\lfloor B\rfloor$, giving the same limit question.
