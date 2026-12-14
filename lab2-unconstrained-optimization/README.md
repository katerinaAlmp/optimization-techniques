# Lab 02 — Unconstrained Nonlinear Optimization

## Objective

Implementation and comparative evaluation of gradient-based and Hessian-based numerical optimization algorithms for unconstrained nonlinear minimization.

The laboratory investigates the influence of initialization, step-size selection and local curvature on algorithm convergence.

## Objective Function

The nonlinear objective function is defined as:

$$
f(x,y)=x^3e^{-x^2-y^4}
$$

The algorithms are evaluated using three initial points:

- (0, 0)
- (-1, -1)
- (1, 1)

## Optimization Methods

### Steepest Descent

First-order optimization using the negative gradient as the search direction.

### Newton's Method

Second-order optimization using gradient and Hessian information.

The implementation checks the positive definiteness of the Hessian before computing the Newton search direction.

### Levenberg-Marquardt-Type Method

A modified Newton approach that introduces a regularization term into the Hessian to obtain a positive-definite matrix and an appropriate descent direction.

## Step-Size Selection

Three step-size strategies are investigated:

- Constant step size
- Derivative-based line search
- Armijo backtracking line search

## Recorded Results

For the initial point (-1, -1), the report records the following iteration indices:

| Method | Constant Step | Derivative-Based Search | Armijo |
|---|---:|---:|---:|
| Steepest Descent | 20 | 3 | 14 |
| Regularized Newton (LM-type) | 8 | 5 | 7 |

The objective function approaches approximately -0.4099 in the successful minimization scenarios.

The derivative-based line search produces fewer outer iterations in these particular experiments. This does not necessarily imply a lower total computational cost.

The implemented Newton method does not perform successful optimization updates from the tested initial points because of the stopping criterion or the Hessian definiteness condition.

The origin is a stationary point where a gradient-based stopping criterion is immediately satisfied, despite not being a local minimum.

## Source Code

| File | Description |
|---|---|
| [plot_objective.m](src/plot_objective.m) | Objective function visualization |
| [run_steepest_descent.m](src/run_steepest_descent.m) | Steepest descent with three step-size strategies |
| [run_newton.m](src/run_newton.m) | Newton optimization with Hessian definiteness checks |
| [run_lm.m](src/run_lm.m) | Regularized Newton optimization |
| [Armijo.m](src/Armijo.m) | Armijo backtracking line search |
| [deriv.m](src/deriv.m) | Derivative-based line search |

## Technical Concepts

- Unconstrained nonlinear optimization
- Gradient-based optimization
- Hessian matrix
- Newton's method
- Hessian regularization
- Positive definiteness
- Armijo condition
- Line search
- Stationary points
- Initialization sensitivity

## Running the Scripts

Open MATLAB and navigate to the `src` directory.

Run the main scripts individually.

Keep `Armijo.m` and `deriv.m` in the same directory.

MATLAB Symbolic Math Toolbox is required for symbolic gradient, Hessian and derivative calculations.

## Documentation

The mathematical derivations, numerical comparisons and convergence plots are available in the [technical report](report.pdf).

The report is written in Greek.
