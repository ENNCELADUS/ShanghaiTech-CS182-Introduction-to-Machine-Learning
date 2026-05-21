
## 1. Motivation: Margins and Generalization

* **Margin** of a linear separator $w$ on example $x$ is the (signed) distance to the hyperplane $w\cdot x=0$.
* A **large margin** implies better generalization: the sample complexity (and mistake bound for Perceptron) depends on $\frac{R}{\gamma}$ (where $R=\max_i|x_i|$, $\gamma$ is the margin) rather than the ambient dimension.

## 2. Hard-Margin SVM (Linearly Separable Case)

We seek the hyperplane that **maximizes** the minimum margin $\gamma$ over all training examples $S={(x_i,y_i)}_{i=1}^m$ with $y_i\in\{+1,-1\}$.

1. **Primal formulation**
   Introduce $w'$ such that $|w'|=\frac{1}{\gamma}$. Equivalently:

   $$
   \begin{aligned}
   &\min_{w}\;\tfrac12\|w\|^2\\
   &\text{s.t.}\quad y_i\,(w\cdot x_i)\ge1,\quad i=1,\dots,m.
   \end{aligned}
   $$

   This is a **convex quadratic program** (quadratic objective, linear constraints).

2. **Dual formulation**
   Via Lagrangian duality, introduce multipliers $\alpha_i\ge0$:

   $$
   \begin{aligned}
   &\max_{\alpha}\;\sum_{i=1}^m\alpha_i - \tfrac12\sum_{i,j}\alpha_i\alpha_jy_iy_j\,x_i\cdot x_j\\
   &\text{s.t.}\;\sum_{i=1}^m\alpha_i y_i=0,\quad0\le\alpha_i\le C\ (\text{in hard margin, } C\to\infty),
   \end{aligned}
   $$

   and the classifier is $f(x)=\mathrm{sign}\bigl(\sum_i\alpha_i y_i(x_i\cdot x)\bigr)$, where only **support vectors** (those with $\alpha_i>0$) contribute.

## 3. Soft-Margin SVM (Non-Separable Case)

To handle misclassified or noisy data, introduce **slack variables** $\xi_i\ge0$ and trade off margin vs. errors:

$$
\min_{w,\xi}\;\tfrac12\|w\|^2 + C\sum_{i=1}^m \xi_i,
\quad
y_i\,(w\cdot x_i)\ge1-\xi_i,\;\xi_i\ge0.
$$

Here, $C>0$ controls the penalty on **hinge loss** $\max(0, 1 - y_i w\cdot x_i)$.

## 4. Kernelization

* Replace inner products $x_i\cdot x_j$ by a **kernel function** $K(x_i,x_j)=\phi(x_i)\cdot\phi(x_j)$.
* The **dual problem** and classification decision become:

  $$
  f(x)=\mathrm{sign}\Bigl(\sum_i\alpha_i y_i\,K(x_i,x)\Bigr),
  $$

  allowing efficient learning in high- or infinite-dimensional feature spaces without explicit feature maps.

## 5. Key Properties

* SVM finds the **maximum margin** separator, balancing model complexity and training error.
* By solving a convex QP, SVMs have **global optimality** guarantees.
* Kernel methods enable **nonlinear** classification with the same framework.

---

This covers the core ideas: margin maximization, primal & dual formulations, soft margins with hinge loss, and kernels for nonlinear decision boundaries.
