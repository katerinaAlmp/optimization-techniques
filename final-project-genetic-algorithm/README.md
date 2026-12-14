# Final Project — Genetic Algorithm for Nonlinear Function Approximation

## Objective

Design and implementation of a custom Genetic Algorithm (GA) for approximating an unknown continuous nonlinear function of two input variables using a weighted combination of Gaussian basis functions.

The objective is to achieve accurate function approximation while maintaining relatively low model complexity.

The genetic algorithm is implemented from scratch in MATLAB without using the built-in `ga()` optimization function.

## Problem Formulation

The reference function used for synthetic data generation and model evaluation is:

$$
f(u_1,u_2)=\sin(u_1+u_2)\sin(u_2^2)
$$

The input domain is:

$$
u_1\in[-1,2],\qquad u_2\in[-2,1]
$$

The approximation model consists of a weighted sum of Gaussian basis functions:

$$
\hat{f}(u_1,u_2)=\sum_{i=1}^{N}A_iG_i(u_1,u_2)
$$

Each Gaussian basis function is defined by five adjustable parameters:

- Amplitude
- Center along the first input dimension
- Center along the second input dimension
- Width along the first input dimension
- Width along the second input dimension

## Genetic Algorithm Architecture

The implemented evolutionary optimization process includes:

1. Random population initialization.
2. Mean Squared Error (MSE) evaluation.
3. Inverse-MSE fitness calculation.
4. Roulette wheel parent selection.
5. Single-point crossover.
6. Gaussian mutation.
7. Elitism.
8. Iterative population evolution.

Each chromosome represents a candidate nonlinear approximation model.

## Hyperparameter Analysis

The project investigates the influence of:

- Crossover probability
- Mutation probability
- Number of generations
- Elitism
- Number of Gaussian basis functions

The effect of these parameters is evaluated through convergence plots and approximation error analysis.

## Final Configuration

| Parameter | Selected Value |
|---|---:|
| Population size | 100 |
| Number of generations | 400 |
| Gaussian basis functions | 9 |
| Parameters per chromosome | 45 |
| Crossover probability | 0.7 |
| Mutation probability per gene | 0.01 |
| Training samples | 10,000 |
| Test grid samples | 6,400 |
| Random seed | 42 |

The selected model uses nine Gaussian basis functions instead of the maximum permitted number of fifteen, corresponding to 40% fewer basis functions.

## Model Evaluation

The approximation model is evaluated using a different sampling grid within the original input domain.

The generated results include:

- Reference function surface
- Predicted function surface
- Best training MSE across generations
- Absolute prediction error map
- Predicted function contour plot
- Test-set Mean Squared Error

The technical report records an absolute approximation error of approximately 0.25 or less, with the largest deviations appearing near the boundaries of the input domain.

These results represent synthetic numerical experiments rather than measurements from a physical system.

## Source Code

| File | Description |
|---|---|
| [main.m](src/main.m) | Data generation, algorithm execution, model evaluation and visualization |
| [GeneticAlgo.m](src/GeneticAlgo.m) | Population initialization, fitness evaluation and evolutionary optimization |
| [crossover.m](src/crossover.m) | Roulette wheel selection and single-point crossover |
| [mutation.m](src/mutation.m) | Random Gaussian perturbations of chromosome parameters |
| [f_pred.m](src/f_pred.m) | Gaussian basis function model evaluation |

## Technical Concepts

- Evolutionary optimization
- Genetic algorithms
- Real-valued chromosome representation
- Roulette wheel selection
- Single-point crossover
- Gaussian mutation
- Elitism
- Nonlinear function approximation
- Gaussian basis functions
- Hyperparameter selection
- Model complexity
- Mean Squared Error
- Residual analysis

## Running the Project

Open MATLAB and navigate to the `src` directory.

Execute:

    main

All auxiliary functions must remain in the same directory.

The implementation does not require MATLAB's built-in genetic algorithm solver.

## Implementation Notes

The original academic implementation is preserved.

The final chromosome selection currently uses fitness evaluation indices from the population before its last evolutionary update. Consequently, the returned chromosome may not correspond to the best candidate recorded in the convergence history.

The archived numerical results have not been independently reproduced following repository preparation.

## Documentation

The theoretical background, algorithm design, hyperparameter analysis, approximation results and final model parameters are available in the [technical report](report.pdf).

The report is written in Greek.
