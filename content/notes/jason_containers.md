---
title: Janson's Inequality
---

# Janson's inequality

The task of determining \(\mathbb P( V_p \in \mathcal{I}(\mathcal{H}))\) appears naturally in many applications of the hypergraph containers, and one of the first tools avaiable in order to be able to say something about it is the Jason's Inequality. I will give a proof this inequality in a weaker form mostly as a way to force myself to actually remember how to prove it.

::: theorem
**Theorem 1** (Jason's Inequality). *Let \(\mathcal{H}\) be a hypergraph and \(E(\mathcal H)=\{E_1,\ldots,E_m\}\).

$$
\mathbb P\bigl(\forall i,\ E_i\nsubseteq V_p\bigr)
     \leq\exp\left(-\mu+\frac{\Delta}{2}\right).
$$

where \(\mu = \sum_{E \in E(\mathcal{H})}p^{|E|}\) and \(\delta = \sum_{A, B
    \in E(\mathcal(H)), A \cap B \neq \null} p^{|A \cup B|}\).*
:::

:::: proof
*Proof.* The idea is to decompose the event using the chain rule and bound each individual term using [Harri's Lemma](https://en.wikipedia.org/wiki/FKG_inequality#A_special_case:_the_Harris_inequality).

By the chain rule,

$$
\begin{equation}
\tag{I}\label{eq:product}
 \mathbb P\bigl(\forall i,\ E_i\nsubseteq V_p\bigr)
 =\prod_{i=1}^{m}\mathbb P\left(E_i\nsubseteq V_p\ \middle|\
               \bigcap_{j<i}\{E_j\nsubseteq V_p\}\right).
\end{equation}
$$

For fixed \(i\), define the events

$$
\begin{align*}
 A&=\{E_i\subseteq V_p\},\\
 E&=\bigcap_{\substack{j<i\\E_j\cap E_i=\varnothing}}
       \{E_j\nsubseteq V_p\},\\
 F&=\bigcap_{\substack{j<i\\E_j\cap E_i\neq\varnothing}}
       \{E_j\nsubseteq V_p\}.
\end{align*}
$$

The event \(A\) is increasing, whereas \(E\) and \(F\) are decreasing. To bound \(\mathbb P(A\mid E\cap F)\) from below, observe that

$$
\begin{align*}
 \mathbb P(A\mid E\cap F)
 &=\frac{\mathbb P(A\cap E\cap F)}{\mathbb P(E\cap F)}\\
 &=\frac{\mathbb P(F\mid A)\mathbb P(E\mid F\cap A)}{\mathbb P(E\cap F)}\mathbb P(A)\\
 &\geq \mathbb P(F\mid A)\underbrace{\frac{\mathbb P(E)}{\mathbb P(E\cap F)}}_{\geq 1}\mathbb P(A)\\
 &\geq \mathbb P(F\mid A)\mathbb P(A).
\end{align*}
$$

The first inequality follows from Harris's inequality applied after conditioning on \(A\), and from the independence of \(E\) and \(A\). If \(\mathbb P(F\mid A)=0\), the last inequality holds trivially. Moreover, by the union bound,

$$
\mathbb P(F\mid A)\geq 1-
 \sum_{\substack{j<i\\E_j\cap E_i\neq\varnothing}}
 p^{|E_i\cup E_j|-|E_i|}.
$$

Consequently, (I) is bounded above by \(\exp(-\mu+\Delta/2)\).

::: center
:::

 ◻
::::

In the proof we used the silly bound of \(\frac{P(E)}{P(E \and F)} \ge 1\) which is true by Harris, so it could be a bit surprising that Jason's can give sharp bounds up to constants. This happens as in most applications the local event \(E\) is really small and does not influence the rest of the world to make it lose sharpness.

It is worth noting that the distribution of \(V_p\) could have been arbitrary with the same proof following.

The inequality is more useful when stated in the following forms, obtained by exploting the exponential moment.

For \(0\leq\varepsilon\leq 1\), one has

$$
\mathbb P\bigl(X\leq(1-\varepsilon)\mu\bigr)
 \leq
 \begin{cases}
  \exp\bigl(-\Omega(\varepsilon^2\mu)\bigr), & \mu\geq\Delta,\\[2pt]
  \displaystyle\exp\left(-\Omega\left(\frac{\varepsilon^2\mu^2}{\Delta}\right)\right),
      & \Delta>\mu.
 \end{cases}
$$

This is true in a weighted sense too. TODO

# The container condition

Equipped with Jason's one may reinterpret the condition of classical containers lemmas as saying that the lower bound obtained by Harris Lemma is sharp up to constats in the exponents (with a dependecy on \(r\)). That is, let

$$
\begin{equation}
\label{eq:container}
  \Delta_\ell(\mathcal H)\lesssim p^{\ell-1}\frac{e(\mathcal H)}{v(\mathcal H)},
  \qquad \forall\,\ell\in\{2,\ldots,r\},
\end{equation}
$$

is Janson's inequality. Let \(\mathcal H\) be an \(r\)-uniform hypergraph, let \(n=v(\mathcal H)\) and \(m=e(\mathcal H)\), and let \(V_p\) be obtained by including each vertex independently with probability \(p\). Write \(\mathcal I(\mathcal H)\) for the family of independent sets of \(\mathcal H\) and put

$$
X=\sum_{A\in E(\mathcal H)}\mathbf{1}_{\{A\subseteq V_p\}},
 \qquad \mu=\mathbb EX=mp^r.
$$

Then, provided \(p^r\leq 1/2\),

$$
\mathbb P\bigl(V_p\in\mathcal I(\mathcal H)\bigr)\geq \exp(-2e(\mathcal H)p^r).
$$

Janson's inequality also gives

$$
\begin{equation}
\label{eq:janson}
 \mathbb P\bigl(V_p\in\mathcal I(\mathcal H)\bigr)
 \leq \exp\left(-\frac{\mu^2}{2\Delta^*}\right),
\end{equation}
$$

where the sums below are over ordered pairs of hyperedges, and

$$
\begin{align*}
 \Delta^*
 &=\sum_{\substack{A,B\in E(\mathcal H)\\ A\cap B\neq\varnothing}}
    p^{|A\cup B|}\\
 &=\sum_{A\in E(\mathcal H)}p^{|A|}
    \sum_{\substack{B\in E(\mathcal H)\\B\cap A\neq\varnothing}}
    p^{|B|-|A\cap B|}\\
 &\leq\sum_{A\in E(\mathcal H)}p^{|A|}
    \sum_{i=1}^{r}\binom{r}{i}p^{r-i}\Delta_i(\mathcal H)\\
 &\lesssim \mu\sum_{i=1}^{r}\binom{r}{i}p^{r-1}\frac{m}{n}\\
 &\leq O_r\left(\mu\,2^r p^{r-1}\frac{m}{n}\right).
\end{align*}
$$

The Jason's Inequality gives

$$
\boxed{\mathbb P\bigl(V_p\in\mathcal I(\mathcal H)\bigr)\leq\exp\bigl(-\Omega_r(pn)\bigr).}
$$

Notice that the depedency on \(r\) is exponential. In a more general setting, the Harris lemma lower bound is actually too weak, and one takes a cover instead and try to match that as an upper bound. Then the question is what is the best possible depedency on \(r\)? In the paper, [towards an optimal container lemma](https://arxiv.org/abs/2408.06617), the authors posed this questions, then it was formally stated in the [Containers meet park-pham](https://arxiv.org/abs/2612.07914) with the conjecture depedency being \(O(log(r))\). In december, apparently this was solved alongside [the problem of universality](https://arxiv.org/abs/2612.11595).

::: thebibliography
9 Marcelo Campos and Wojciech Samotij. [*Towards an optimal hypergraph container lemma*](https://arxiv.org/abs/2408.06617). arXiv:2408.06617 (2024).

Marcelo Campos and Xinbu Cheng. [*Containers meets Park--Pham*](https://arxiv.org/abs/2612.07914). arXiv:2612.07914 (2026).

Marcelo Campos, Patrick Morris, Robert Morris and Oliver Riordan. [*Universality in random graphs via containers*](https://arxiv.org/abs/2612.11595). arXiv:2612.11595 (2026).
:::
