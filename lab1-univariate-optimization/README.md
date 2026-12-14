# Lab 01 — Univariate Optimization

## Objective

Implementation and comparative analysis of numerical methods for one-dimensional function minimization over a bounded search interval.

The laboratory investigates the relationship between search accuracy, computational effort and interval reduction.

## Optimization Methods

### Dichotomous Search

Iterative reduction of the search interval using two closely spaced evaluation points.

### Golden Section Search

Interval reduction based on the golden ratio, allowing the reuse of previously calculated objective function values.

### Fibonacci Search

Interval reduction using the Fibonacci sequence to determine the evaluation points and the required search iterations.

### Derivative-Based Bisection

Localization of a stationary point through successive interval reduction based on the sign of the first derivative.

## Methodology

- Implementation of four numerical optimization algorithms.
- Evaluation using three different objective functions.
- Investigation of the effect of termination tolerance.
- Analysis of objective or derivative evaluation counts.
- Monitoring of the search interval boundaries.
- Comparison of numerical efficiency and convergence behavior.

## Source Code

| File | Description |
|---|---|
| [run_dichotomy.m](src/run_dichotomy.m) | Dichotomous search and sensitivity analysis |
| [run_golden_section.m](src/run_golden_section.m) | Golden section search |
| [run_fibonacci.m](src/run_fibonacci.m) | Fibonacci-based interval reduction |
| [derivative_bisection.m](src/derivative_bisection.m) | First-derivative-based bisection |

## Technical Concepts

- One-dimensional optimization
- Derivative-free optimization
- Interval reduction
- Function evaluation efficiency
- Fibonacci sequence
- Golden ratio
- Termination criteria
- Numerical convergence

## Numerical Evaluation

The algorithms are evaluated using different search tolerances and objective functions.

The generated plots illustrate the evolution of the search interval and the number of evaluations required by each method.

Objective function evaluations and derivative evaluations represent different computational operations and should be distinguished when comparing numerical efficiency.

## Running the Scripts

Open MATLAB and navigate to the `src` directory.

Run each script individually to generate the corresponding numerical results and plots.

MATLAB Symbolic Math Toolbox is required for the derivative-based method.

## Documentation

The theoretical formulation, algorithm comparisons, numerical results and conclusions are available in the [technical report](report.pdf).

The report is written in Greek.
