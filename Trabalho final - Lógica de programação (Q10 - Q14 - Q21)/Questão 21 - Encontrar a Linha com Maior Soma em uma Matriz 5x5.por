/* Questão 21 - Encontrar a Linha com Maior Soma em uma Matriz 5x5
Descrição: Desenvolva um algoritmo que leia uma matriz 5x5 e encontre a linha
cuja soma dos elementos seja a maior entre todas. */

// ALuno: Christian Cunha
programa
{
	funcao ler_matriz(inteiro matriz[][])
	{
		para (inteiro linha = 0; linha < 5; linha++)
		{
			para (inteiro coluna = 0; coluna < 5; coluna++)
			{
				escreva("Elemento [", linha, "][", coluna, "]: ")
				leia(matriz[linha][coluna])
			}
		}
	}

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

	funcao inteiro somar_linha(inteiro matriz[][], inteiro linha)
	{
		inteiro soma = 0

		para (inteiro coluna = 0; coluna < 5; coluna++)
		{
			soma = soma + matriz[linha][coluna]
		}

		retorne soma
	}

	funcao exibir_matriz(inteiro matriz[][])
	{
		escreva("Matriz 5x5:\n\n")

		para (inteiro linha = 0; linha < 5; linha++)
		{
			para (inteiro coluna = 0; coluna < 5; coluna++)
			{
				escreva(matriz[linha][coluna], "\t")
			}
			escreva("| Soma: ", somar_linha(matriz, linha), "\n")
		}
	}

	funcao inteiro encontrar_linha_maior_soma(inteiro matriz[][])
	{
		inteiro linha_maior = 0
		inteiro maior_soma = somar_linha(matriz, 0)

		para (inteiro linha = 1; linha < 5; linha++)
		{
			inteiro soma_atual = somar_linha(matriz, linha)

			se (soma_atual > maior_soma)
			{
				maior_soma = soma_atual
				linha_maior = linha
			}
		}

		retorne linha_maior
	}

	funcao inicio()
	{
		inteiro matriz[5][5]

		preencher_automatico(matriz) // Caso necessário, trocar para ler_matriz(matriz) - primeira sub-rotina do código
		exibir_matriz(matriz)

		inteiro linha_maior = encontrar_linha_maior_soma(matriz)
		inteiro maior_soma = somar_linha(matriz, linha_maior)

		escreva("\nA linha com a maior soma é a linha ", linha_maior + 1,
		        " com soma igual a: ", maior_soma, "\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 2003; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */