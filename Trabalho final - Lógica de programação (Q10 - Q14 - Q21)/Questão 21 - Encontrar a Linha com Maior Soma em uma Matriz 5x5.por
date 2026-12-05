/* Questão 21 - Encontrar a Linha com Maior Soma em uma Matriz 5x5
Descrição: Desenvolva um algoritmo que leia uma matriz 5x5 e encontre a linha
cuja soma dos elementos seja a maior entre todas. */

// ALuno: Christian Cunha

programa
{
	funcao preencher_automatico(inteiro matriz[][])
	{
		para (inteiro linha = 0; linha < 5; linha++)
		{
			para (inteiro coluna = 0; coluna < 5; coluna++)
			{
				matriz[linha][coluna] = (linha * 3 + coluna * 7) % 10 + 1
			}
		}
	}

	funcao inicio()
	{
		inteiro matriz[5][5]
		inteiro maior_soma = 0
		inteiro linha_maior = 0

		preencher_automatico(matriz)

		escreva("Matriz 5x5 gerada:\n\n")
		para (inteiro linha = 0; linha < 5; linha++)
		{
			inteiro soma_atual = 0

			para (inteiro coluna = 0; coluna < 5; coluna++)
			{
				escreva(matriz[linha][coluna], "\t")
				soma_atual = soma_atual + matriz[linha][coluna]
			}

			escreva("| Soma: ", soma_atual, "\n")

			se (linha == 0 ou soma_atual > maior_soma)
			{
				maior_soma = soma_atual
				linha_maior = linha
			}
		}

		escreva("\nA linha com a maior soma é a linha ", linha_maior + 1, " com soma igual a: ", maior_soma, "\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 194; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */