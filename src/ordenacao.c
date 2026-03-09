#include "ordenacao.h"



void selection_sort(int *vetor, int tamanho) {
    /*
        1. Vetor dividido em 'Ordenado' e 'NaoOrdenado' atraves de 2 loop for;
        2. Varrer vetor 'NaoOrdenado' a partir de indice_primeiro e salvar indice_menor;
        3. Verifica se indice_primeiro eh igual a indice_menor para evitar escritas inuteis;
        4. temp -> (recebe) vetor[indice_primeiro];
        5. vetor[indice_primeiro] -> (recebe) vetor[indice_menor];
        6. vetor[indice_menor] -> (recebe) temp;
    */

   
   // For (Ordenado) - Ultimo valor ja eh o maior
   for (int i = 0; i < tamanho - 1; i++) {
        // Pre-definicao do indice_menor
        int indice_menor = i;
        
        // For (NaoOrdenado) - Inicia apos a parte Ordenada (i + 1)
        for (int j = i + 1; j < tamanho; j++) {

            // varre a partir do inicio de NaoOrdenado
            if (vetor[j] < vetor[indice_menor]) {
                indice_menor = j;
            }

        }

        // SWAP com GuardClause para evitar escritas inuteis na memoria
        if (i == indice_menor) {  // 3.
            continue;
        }

        int temp = vetor[i];  // 4.
        vetor[i] = vetor[indice_menor];  // 5.
        vetor[indice_menor] = temp;  // 6.

    }
}