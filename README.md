# Numerical Optimization and Genetic Algorithms

A MATLAB-based engineering project exploring numerical optimization, gradient-based algorithms, constrained optimization and evolutionary methods for nonlinear function approximation.

## Project Overview

This repository presents a collection of four academic projects focused on the mathematical foundations, implementation and numerical evaluation of optimization algorithms.

The project progresses from classical one-dimensional search methods to multivariable nonlinear optimization, constrained optimization and genetic algorithms.

Particular emphasis is placed on algorithm implementation, convergence behavior, numerical efficiency, step-size selection and model complexity.

The final project includes a custom genetic algorithm developed from scratch for nonlinear function approximation using Gaussian basis functions.

## Development Environment

- **Programming language:** MATLAB
- **External toolbox:** Symbolic Math Toolbox
- **Optimization:** Custom numerical optimization algorithms
- **Evolutionary optimization:** Custom Genetic Algorithm
- **Mathematical tools:** Gradients, Hessians and projection operators
- **Visualization:** Convergence plots, surface plots, contour plots and residual maps

## Laboratory Projects

| Project | Title | Main Focus |
|---|---|---|
| [Lab 01](lab1-univariate-optimization/) | Univariate Optimization | Dichotomous search, golden section search, Fibonacci search and derivative-based bisection |
| [Lab 02](lab2-unconstrained-optimization/) | Unconstrained Nonlinear Optimization | Steepest descent, Newton's method, Hessian regularization and line search |
| [Lab 03](lab3-constrained-optimization/) | Constrained Optimization | Projected gradient descent, box constraints and convergence analysis |
| [Final Project](final-project-genetic-algorithm/) | Genetic Algorithm for Nonlinear Function Approximation | Evolutionary optimization, Gaussian basis functions, hyperparameter analysis and model evaluation |

## Key Technical Concepts

### One-Dimensional Optimization

- Dichotomous search
- Golden section search
- Fibonacci search
- Derivative-based bisection
- Interval reduction
- Function evaluation efficiency
- Termination tolerance

### Multivariable Optimization

- Steepest descent
- Newton's method
- Regularized Newton methods
- Gradient and Hessian calculations
- Positive definiteness
- Constant step-size selection
- Derivative-based line search
- Armijo backtracking

### Constrained Optimization

- Convex quadratic optimization
- Projected gradient descent
- Box constraints
- Feasible set projection
- Relaxation parameters
- Convergence and oscillation analysis

### Evolutionary Optimization

- Genetic algorithm implementation
- Real-valued chromosomes
- Population-based optimization
- Fitness evaluation
- Roulette wheel selection
- Single-point crossover
- Gaussian mutation
- Elitism
- Hyperparameter selection

### Nonlinear Function Approximation

- Gaussian basis function models
- Model parameter optimization
- Model complexity analysis
- Training and test data generation
- Mean Squared Error
- Residual analysis

## Selected Numerical Results

### Gradient-Based Optimization

For the initial point (-1, -1), the Lab 02 report records the following iteration indices:

| Algorithm | Constant Step | Derivative-Based Search | Armijo |
|---|---:|---:|---:|
| Steepest Descent | 20 | 3 | 14 |
| Regularized Newton (LM-type) | 8 | 5 | 7 |

The successful optimization scenarios approach an objective value of approximately -0.4099.

The results illustrate the influence of step-size selection and local curvature on the number of outer iterations.

### Genetic Algorithm

The final project investigates nonlinear function approximation using an evolutionary optimization algorithm implemented without MATLAB's built-in `ga()` function.

| Model Characteristic | Value |
|---|---:|
| Population size | 100 |
| Generations | 400 |
| Maximum permitted Gaussian functions | 15 |
| Selected Gaussian functions | 9 |
| Optimized model parameters | 45 |
| Training samples | 10,000 |
| Test grid samples | 6,400 |
| Reduction in basis function count relative to the permitted maximum | 40% |

The final configuration is selected following numerical investigations of crossover probability, mutation probability, elitism and model complexity.

The approximation is evaluated using a different sampling grid within the same input domain.

All numerical results are based on MATLAB simulations and are documented in the corresponding technical reports.

## Repository Structure

    .
    ├── lab1-univariate-optimization/
    │   ├── src/
    │   │   ├── run_dichotomy.m
    │   │   ├── run_golden_section.m
    │   │   ├── run_fibonacci.m
    │   │   └── derivative_bisection.m
    │   ├── report.pdf
    │   └── README.md
    │
    ├── lab2-unconstrained-optimization/
    │   ├── src/
    │   │   ├── plot_objective.m
    │   │   ├── run_steepest_descent.m
    │   │   ├── run_newton.m
    │   │   ├── run_lm.m
    │   │   ├── Armijo.m
    │   │   └── deriv.m
    │   ├── report.pdf
    │   └── README.md
    │
    ├── lab3-constrained-optimization/
    │   ├── src/
    │   │   ├── plot_objective.m
    │   │   ├── run_steepest_descent.m
    │   │   ├── projected_case1.m
    │   │   ├── projected_case2.m
    │   │   ├── projected_case3.m
    │   │   └── proj.m
    │   ├── report.pdf
    │   └── README.md
    │
    ├── final-project-genetic-algorithm/
    │   ├── src/
    │   │   ├── main.m
    │   │   ├── GeneticAlgo.m
    │   │   ├── crossover.m
    │   │   ├── mutation.m
    │   │   └── f_pred.m
    │   ├── report.pdf
    │   └── README.md
    │
    ├── .gitignore
    └── README.md

## Running the Projects

### Prerequisites

- MATLAB
- MATLAB Symbolic Math Toolbox for symbolic differentiation and Hessian calculations

### Execution

1. Open MATLAB.
2. Navigate to the `src` directory of the desired project.
3. Execute the corresponding main script.
4. Keep all required auxiliary functions in the same directory.

For the genetic algorithm project, execute `main.m`.

The genetic algorithm is implemented independently of MATLAB's Global Optimization Toolbox genetic algorithm solver.

## Technical Documentation

| Project | Report |
|---|---|
| Univariate Optimization | [Lab 01 Report](lab1-univariate-optimization/report.pdf) |
| Unconstrained Nonlinear Optimization | [Lab 02 Report](lab2-unconstrained-optimization/report.pdf) |
| Constrained Optimization | [Lab 03 Report](lab3-constrained-optimization/report.pdf) |
| Genetic Algorithm | [Final Project Report](final-project-genetic-algorithm/report.pdf) |

The technical reports include mathematical derivations, algorithm descriptions, numerical experiments, convergence plots and comparative analysis.

All reports are written in Greek.

## Reproducibility and Limitations

The MATLAB implementations are preserved in their original academic form, with descriptive filenames introduced for repository organization.

The reported numerical results have not been independently reproduced following repository preparation.

The convergence behavior of the algorithms depends on their initialization, objective function and selected parameters.

The final project README documents a known limitation in the final chromosome selection procedure.

The repository is intended to demonstrate academic algorithm development and numerical optimization techniques rather than provide a production-ready optimization library.

## Academic Context

- **University:** Aristotle University of Thessaloniki (AUTH)
- **Department:** Electrical and Computer Engineering
- **Course:** Optimization Techniques
- **Academic year:** 2025–2026
- **Completion:** February 2026

## Author

**Katerina Almpani**

Developed as part of university coursework in Optimization Techniques.
