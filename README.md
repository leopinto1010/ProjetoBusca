# Road Route Optimization with A* and Depth-First Search

A classical artificial intelligence project that models a road network in São Paulo, Brazil, as a weighted graph and applies search algorithms to find routes based on travel costs rather than distance alone.

Developed as a group project for **SSC0630 — Artificial Intelligence** at the **University of São Paulo (USP)**, 2026.

## Overview

The project explores how uninformed and informed search strategies behave in a real-world route planning problem. Given an origin, a destination and an estimated operating cost per kilometer, the system returns a route, its total road distance, toll expenses and estimated monetary cost.

- **24 cities** in the region between São José do Rio Preto and Ribeirão Preto.
- **48 selected road connections**, with reverse-direction data also available in the knowledge base.
- Geographic and toll data collected using the Google Maps Routes API and Google Sheets, as described in the project report.
- Search algorithms implemented in **Prolog** using facts, recursive predicates and backtracking.

![Road network used in the project](docs/Imagens%20-%20Casos%20Teste/mapa.jpeg)

## Problem formulation

Cities represent vertices, while road segments represent weighted edges. Each segment has a road distance and a toll cost. Straight-line distances between cities provide heuristic information.

For a route with total distance D, total toll expenses T and operating cost per kilometer c, the objective is to minimize:

**Total cost = D × c + T**

All distances are measured in kilometers and monetary values are expressed in Brazilian reais (BRL). The cost per kilometer is supplied by the user, allowing the same graph to be evaluated under different travel-cost assumptions.

## Search algorithms

| | Backward DFS | A* |
| --- | --- | --- |
| Strategy | Uninformed search | Informed search |
| Starting point | Destination | Origin |
| Expansion order | Depth-first, following predecessor facts | Lowest estimated total cost |
| Heuristic | None | Straight-line distance × cost per kilometer |
| Cycle prevention | Current path membership | Visited nodes and current path |
| Cost optimality | Not guaranteed for the first solution | Conditional on a consistent heuristic and nonnegative edge costs |

### Backward Depth-First Search

The algorithm starts at the destination and recursively explores predecessor cities until it reaches the origin. Prolog's backtracking allows the exploration of alternative paths.

The implementation accumulates distance and toll costs while reconstructing the route. Its first solution depends on the order of the road facts and is not necessarily the cheapest.

Source: [src/buscacega.pl](src/buscacega.pl).

### A* Search

A* prioritizes candidate routes using the evaluation function:

**f(n) = g(n) + h(n)**

- **g(n):** accumulated road travel and toll costs from the origin to the current city.
- **h(n):** straight-line distance from the current city to the destination multiplied by the cost per kilometer.

Candidate states are stored in an ordered frontier. The algorithm expands the state with the lowest evaluation score and reconstructs the route when the destination is reached.

The heuristic is designed to be a lower bound by ignoring tolls and using straight-line instead of road distance. Because this implementation closes visited nodes without reopening them, optimality depends on heuristic consistency and valid nonnegative costs.

Source: [src/buscaheuristica.pl](src/buscaheuristica.pl).

## Getting started

Install [SWI-Prolog](https://www.swi-prolog.org/Download.html) and clone the repository:

```bash
git clone https://github.com/leopinto1010/ProjetoBusca.git
cd ProjetoBusca
```

### Run backward DFS

Open a terminal in the repository root:

```bash
swipl -s src/buscacega.pl
```

Enter the following query in the Prolog console:

```prolog
?- busca_em_profundidade(
    "São José do Rio Preto", "Ribeirão Preto", 1.20,
    Path, Distance, Tolls, TotalCost).
```

### Run A*

Start a separate Prolog session:

```bash
swipl -s src/buscaheuristica.pl
```

```prolog
?- a_estrela(
    "São José do Rio Preto", "Ribeirão Preto", 1.20,
    Path, Distance, Tolls, TotalCost).
```

Both queries return the city sequence, distance in kilometers, toll expenses and total cost in BRL. Use a nonnegative cost per kilometer and city names exactly as defined in the source files.

Alternatively, paste either standalone source file into [SWISH](https://swish.swi-prolog.org/) and execute the corresponding query online. No live Google Maps API key is required to run the supplied algorithms.

## Validation

The original academic report documents three origin–destination pairs, evaluated with both algorithms:

| Origin | Destination |
| --- | --- |
| São José do Rio Preto | Ribeirão Preto |
| São José do Rio Preto | Matão |
| Uchoa | Araraquara |

The report describes cases in which both approaches return similar routes and cases in which heuristic search finds a lower-cost route.

| Backward DFS | A* |
| --- | --- |
| ![Backward DFS example](docs/Imagens%20-%20Casos%20Teste/BuscaCega1.png) | ![A* example](docs/Imagens%20-%20Casos%20Teste/BuscaHeu1.png) |

See the [full academic report (Portuguese)](docs/main.pdf) for methodology and all six original test screenshots.

### Limitations and future work

- The road graph is a static, simplified representation, not a live navigation service.
- The standalone DFS source contains 48 directed road facts, while the standalone A* source contains 96, including reverse directions. A controlled comparison should use the same graph for both algorithms.
- The project documents manual test cases rather than an automated benchmark of runtime, memory usage or optimality.
- Potential improvements include a shared graph module, automated tests against a uniform-cost search baseline, and a priority queue optimized for larger road networks.

## Repository structure

```text
ProjetoBusca/
├── src/
│   ├── buscacega.pl          # Backward depth-first search
│   ├── buscaheuristica.pl    # A* heuristic search
│   └── regras.pl             # Road and straight-line distance facts
├── docs/
│   ├── main.pdf              # Full academic report
│   ├── main.tex              # LaTeX report source
│   └── Imagens - Casos Teste/ # Road map and test screenshots
├── LICENSE
└── README.md
```

## Technologies

**Prolog · SWI-Prolog · Graph Search · Heuristic Optimization · Knowledge Representation · Google Maps Routes API (data collection) · LaTeX**

## Authors

- Alexandre Minoru Ishi Junior
- Felipe de Oliveira Gomes
- Gabriel dos Santos Alves
- Leonardo Codeceira Gonçalves Pinto
- Leonardo Silva Cardoso
- Thiago de Castro Valverde

Academic group project supervised by Professor Solange Oliveira Rezende. Original contributions are preserved in the [commit history](https://github.com/leopinto1010/ProjetoBusca/commits/main/).

## License

This project is distributed under the [GNU General Public License v3.0](LICENSE).
