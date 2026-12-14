# Lab 03 — Constrained Optimization

## Objective

Implementation and numerical investigation of steepest descent and projected gradient descent for the minimization of a convex quadratic objective function.

The laboratory examines the effect of step-size selection and feasibility constraints on convergence and oscillatory behavior.

## Objective Function

$$
f(x_1,x_2)=\frac{1}{3}x_1^2+3x_2^2
$$

The objective function has a unique global minimum at (0, 0), with an objective value of zero.

## Part 1 — Unconstrained Steepest Descent

The steepest descent algorithm is evaluated using four different constant step sizes.

| Step Size | Recorded Behavior |
|---|---|
| 0.1 | Convergence |
| 0.3 | Convergence with oscillatory transients |
| 3 | Divergence |
| 5 | Divergence |

For this quadratic objective function, the theoretical convergence condition for a positive constant step size is:

$$
0<\gamma<\frac{1}{3}
$$

The numerical results illustrate the importance of selecting an appropriate step size.

## Part 2 — Projected Gradient Descent

Box constraints are introduced through the following feasible set:

$$
-10\leq x_1\leq5
$$

$$
-8\leq x_2\leq12
$$

The projected gradient algorithm computes a projected descent point and subsequently applies a relaxation step:

$$
\bar{x}_k=P_X(x_k-s_k\nabla f(x_k))
$$

$$
x_{k+1}=x_k+\gamma_k(\bar{x}_k-x_k)
$$

## Numerical Experiments

| Case | Projection Step | Relaxation Factor | Recorded Behavior |
|---|---:|---:|---|
| Case 1 | 5 | 0.5 | Persistent oscillations |
| Case 2 | 15 | 0.1 | Oscillatory behavior near the minimum |
| Case 3 | 0.1 | 0.2 | Convergence toward the minimum |

The experiments illustrate how the projection step and relaxation factor influence the optimization trajectory.

The third configuration reaches the stopping criterion at approximately iteration 277, as recorded in the technical report.

The convergence condition of unconstrained gradient descent cannot be directly generalized to every projected configuration when the projection is active.

## Source Code

| File | Description |
|---|---|
| [plot_objective.m](src/plot_objective.m) | Surface and contour visualization |
| [run_steepest_descent.m](src/run_steepest_descent.m) | Unconstrained optimization for different step sizes |
| [projected_case1.m](src/projected_case1.m) | Projected gradient descent with the first parameter configuration |
| [projected_case2.m](src/projected_case2.m) | Projected gradient descent with the second parameter configuration |
| [projected_case3.m](src/projected_case3.m) | Projected gradient descent with the third parameter configuration |
| [proj.m](src/proj.m) | Component-wise projection onto the box constraints |

## Technical Concepts

- Convex quadratic optimization
- Gradient descent
- Projected gradient descent
- Box constraints
- Feasible set projection
- Step-size selection
- Relaxation parameters
- Convergence and divergence
- Optimization trajectory visualization

## Running the Scripts

Open MATLAB and navigate to the `src` directory.

Run the main scripts individually to generate objective function histories and optimization trajectory plots.

Keep `proj.m` in the same directory.

MATLAB Symbolic Math Toolbox is required.

## Documentation

The theoretical formulation, convergence analysis and numerical experiments are available in the [technical report](report.pdf).

The report is written in Greek.
