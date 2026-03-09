# benchmark-ordenacao-c
![C](https://img.shields.io/badge/C-00599C?style=for-the-badge&logo=c&logoColor=white)

Repositório acadêmico focado no benchmarking empírico e análise de complexidade estrutural (Big-O) de algoritmos de ordenação em C. Implementação projetada para aferição de ciclos de CPU utilizando a biblioteca `<time.h>`. 

Este projeto é parte da avaliação da 2ª VA da disciplina de Algoritmos e Estruturas de Dados I.

## 🔬 Metodologia de Aferição
O tempo de execução é capturado isolando os ciclos de CPU (*CPU Ticks*) gastos exclusivamente pelas funções de ordenação, utilizando `clock_t` e contornando interferências de concorrência do Sistema Operacional.

## 🚀 Como Compilar e Executar
O projeto utiliza `make` para orquestração da compilação.
```bash
# Compilar o projeto
make

# Executar o benchmark
./bin/benchmark

# Limpar binários e arquivos objeto
make clean
```

## 📊 Resultados e Discussão (Em Breve)
* [ ] Selection Sort ($O(n^2)$)
* [ ] Bubble Sort ($O(n^2)$)
* [ ] Insertion Sort ($O(n^2)$)
* [ ] Merge Sort ($O(n \log n)$)
* [ ] Heap Sort ($O(n \log n)$)
* [ ] Quick Sort ($O(n \log n)$)