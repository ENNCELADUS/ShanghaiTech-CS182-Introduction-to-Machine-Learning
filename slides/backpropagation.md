<div style="font-size: 1.3em;">

## Preliminary: Chain Rule
Okay, let's break down the chain rule with a concrete example and explain why formula (3.3) involves a summation.

**The Setup (Matching the Notation)**

* **Input variables:** Let's use two inputs, $ \theta_1 $ and $ \theta_2 $ (so $ p=2 $).
* **Intermediate variables:** Let's use two intermediate functions/variables, $ g_1 $ and $ g_2 $ (so $ k=2 $).
* **Output variable:** A single output $ J $.

**Explicit Function Example**

1.  **Define the intermediate variables ($g_j$) as functions of the input variables ($\theta_i$):**
    * Let $ g_1(\theta_1, \theta_2) = \theta_1^2 + \theta_2 $
    * Let $ g_2(\theta_1, \theta_2) = \sin(\theta_1 \theta_2) $
    These correspond to equation (3.1).

2.  **Define the output variable ($J$) as a function of the intermediate variables ($g_j$):**
    * Let $ J(g_1, g_2) = g_1 \cdot g_2 $
    This corresponds to equation (3.2).

**Applying the Chain Rule (Formula 3.3)**

We want to find how the output $ J $ changes when we change one of the inputs, say $ \theta_1 $. Formula (3.3) tells us how to do this:

$ \frac{\partial J}{\partial \theta_1} = \sum_{j=1}^{k} \frac{\partial J}{\partial g_j} \frac{\partial g_j}{\partial \theta_1} $

Since we have $ k=2 $ intermediate variables ($g_1, g_2$), the sum expands to:

$ \frac{\partial J}{\partial \theta_1} = \underbrace{\frac{\partial J}{\partial g_1} \frac{\partial g_1}{\partial \theta_1}}_{\text{Path via } g_1} + \underbrace{\frac{\partial J}{\partial g_2} \frac{\partial g_2}{\partial \theta_1}}_{\text{Path via } g_2} $

**Let's calculate the individual partial derivatives:**

* Derivatives involving $ J $:
    * $ \frac{\partial J}{\partial g_1} = \frac{\partial}{\partial g_1} (g_1 \cdot g_2) = g_2 $
    * $ \frac{\partial J}{\partial g_2} = \frac{\partial}{\partial g_2} (g_1 \cdot g_2) = g_1 $
* Derivatives involving $ g_1 $:
    * $ \frac{\partial g_1}{\partial \theta_1} = \frac{\partial}{\partial \theta_1} (\theta_1^2 + \theta_2) = 2\theta_1 $
* Derivatives involving $ g_2 $:
    * $ \frac{\partial g_2}{\partial \theta_1} = \frac{\partial}{\partial \theta_1} (\sin(\theta_1 \theta_2)) = \cos(\theta_1 \theta_2) \cdot \frac{\partial}{\partial \theta_1}(\theta_1 \theta_2) = \theta_2 \cos(\theta_1 \theta_2) $

**Substitute these back into the chain rule formula:**

$ \frac{\partial J}{\partial \theta_1} = (g_2) \cdot (2\theta_1) + (g_1) \cdot (\theta_2 \cos(\theta_1 \theta_2)) $

**Finally, substitute the original definitions of $g_1$ and $g_2$ back in terms of $\theta_1$ and $\theta_2$ to get the final answer purely in terms of the inputs:**

$ \frac{\partial J}{\partial \theta_1} = (\sin(\theta_1 \theta_2)) \cdot (2\theta_1) + (\theta_1^2 + \theta_2) \cdot (\theta_2 \cos(\theta_1 \theta_2)) $
$ \frac{\partial J}{\partial \theta_1} = 2\theta_1 \sin(\theta_1 \theta_2) + (\theta_1^2 + \theta_2) \theta_2 \cos(\theta_1 \theta_2) $

**Why does Formula (3.3) look like that (The Summation)?**

The key idea is that a change in an input variable (like $ \theta_1 $) can influence the final output ($ J $) through *multiple pathways*, specifically through *each* of the intermediate variables ($ g_1, g_2, ..., g_k $) that depend on $ \theta_1 $.

1.  **Influence Path:** Consider the input $ \theta_i $. A small change in $ \theta_i $ might cause a change in $ g_1 $, which in turn causes a change in $ J $. But the change in $ \theta_i $ might *also* cause a change in $ g_2 $, which *also* causes a change in $ J $, and so on for all intermediate variables $ g_j $ that depend on $ \theta_i $.

2.  **Rate of Change Multiplication:** For a single path through an intermediate variable $ g_j $:
    * $ \frac{\partial g_j}{\partial \theta_i} $ tells us how much $ g_j $ changes per unit change in $ \theta_i $.
    * $ \frac{\partial J}{\partial g_j} $ tells us how much $ J $ changes per unit change in $ g_j $.
    * The product $ \frac{\partial J}{\partial g_j} \frac{\partial g_j}{\partial \theta_i} $ represents the rate of change of $ J $ with respect to $ \theta_i $ *transmitted specifically through the intermediate variable $ g_j $*.

3.  **Summing Contributions:** Since $ J $ is a function of *all* the $ g_j $'s, and multiple $ g_j $'s might depend on the same $ \theta_i $, we need to account for the influence propagated through *every possible path*. The total change in $ J $ resulting from a change in $ \theta_i $ is the *sum* of the changes propagated through each individual intermediate variable $ g_j $.

Therefore, the summation $ \sum_{j=1}^{k} $ in formula (3.3) represents adding up the contributions to the overall change $ \frac{\partial J}{\partial \theta_i} $ from each distinct pathway $ \theta_i \rightarrow g_j \rightarrow J $. In our example, the change in $ \theta_1 $ affects $ J $ via its effect on $ g_1 $ AND via its effect on $ g_2 $, so we add the two contributions.


## Backpropagation example
**Understanding the Network Structure:**

* **Input Layer:** Units $x_1, x_2$.
* **Hidden Layer:** Units $h_3, h_4$. The activation outputs are $a_3, a_4$.
* **Output Layer:** Unit $h_5$. The activation output is $a_5$.
* **Weights:** $w_{ij}$ is the weight from unit $i$ to unit $j$.
* **Bias:** $w_{0j}$ represents the bias weight for unit $j$. This implies an imaginary input unit $x_0$ which always has a value of 1 ($a_0 = 1$).
* **Input Values:** We are given $x_1 = 1$ and $x_2 = -1$.

**Backpropagation Weight Update Rule:**

The change in a weight $w_{ij}$ during backpropagation (using gradient descent) is calculated as:

$\Delta w_{ij} = -\eta \frac{\partial E}{\partial w_{ij}}$

Where:
* $\eta$ is the learning rate.
* $E$ is the error (loss) function.

Using the chain rule, we can break down the partial derivative:

$\frac{\partial E}{\partial w_{ij}} = \frac{\partial E}{\partial \text{net}_j} \frac{\partial \text{net}_j}{\partial w_{ij}}$

* $\text{net}_j$ is the weighted sum of inputs to unit $j$ *before* the activation function is applied (e.g., $\text{net}_3 = w_{13}x_1 + w_{23}x_2 + w_{03}x_0$).
* The term $\delta_j = \frac{\partial E}{\partial \text{net}_j}$ represents the error signal propagated back to unit $j$ (sometimes this term also includes the derivative of the activation function, but we'll use this form).
* The term $\frac{\partial \text{net}_j}{\partial w_{ij}}$ is simply the activation $a_i$ of the unit $i$ from which the connection originates (e.g., $\frac{\partial \text{net}_3}{\partial w_{13}} = x_1$, $\frac{\partial \text{net}_3}{\partial w_{03}} = x_0 = 1$).

So, the update rule becomes:

$$\boxed{\Delta w_{ij} = -\eta \, \delta_j \, a_i}$$

**Applying the Rule to the Given Information:**

We are given the updates for the bias weights connected to the hidden units:

1.  $\Delta w_{03} = d_3$
    Applying the rule: $\Delta w_{03} = -\eta \, \delta_3 \, a_0$. Since $a_0 = x_0 = 1$ (bias input), we have:
    $d_3 = -\eta \, \delta_3 \, (1) \implies -\eta \, \delta_3 = d_3$

2.  $\Delta w_{04} = d_4$
    Applying the rule: $\Delta w_{04} = -\eta \, \delta_4 \, a_0$. Since $a_0 = x_0 = 1$:
    $d_4 = -\eta \, \delta_4 \, (1) \implies -\eta \, \delta_4 = d_4$

These equations tell us the value of the combined term $-\eta \delta_j$ for the hidden units $h_3$ and $h_4$.

**Calculating the Target Weight Updates:**

Now we can calculate the updates for the weights connecting the inputs ($x_1, x_2$) to the hidden units ($h_3, h_4$):

* **$\Delta w_{13}$:** (Weight from $x_1$ to $h_3$)
    $\Delta w_{13} = -\eta \, \delta_3 \, a_1 = -\eta \, \delta_3 \, x_1$
    We know $-\eta \, \delta_3 = d_3$ and $x_1 = 1$.
    $\Delta w_{13} = (d_3) \, (1) = d_3$

* **$\Delta w_{23}$:** (Weight from $x_2$ to $h_3$)
    $\Delta w_{23} = -\eta \, \delta_3 \, a_2 = -\eta \, \delta_3 \, x_2$
    We know $-\eta \, \delta_3 = d_3$ and $x_2 = -1$.
    $\Delta w_{23} = (d_3) \, (-1) = -d_3$

* **$\Delta w_{14}$:** (Weight from $x_1$ to $h_4$)
    $\Delta w_{14} = -\eta \, \delta_4 \, a_1 = -\eta \, \delta_4 \, x_1$
    We know $-\eta \, \delta_4 = d_4$ and $x_1 = 1$.
    $\Delta w_{14} = (d_4) \, (1) = d_4$

* **$\Delta w_{24}$:** (Weight from $x_2$ to $h_4$)
    $\Delta w_{24} = -\eta \, \delta_4 \, a_2 = -\eta \, \delta_4 \, x_2$
    We know $-\eta \, \delta_4 = d_4$ and $x_2 = -1$.
    $\Delta w_{24} = (d_4) \, (-1) = -d_4$

**Results:**

Based on the backpropagation update rule and the given information ($x_1=1, x_2=-1, \Delta w_{03}=d_3, \Delta w_{04}=d_4$), the weight updates are:

* $\Delta w_{13} = d_3$
* $\Delta w_{23} = -d_3$
* $\Delta w_{14} = d_4$
* $\Delta w_{24} = -d_4$