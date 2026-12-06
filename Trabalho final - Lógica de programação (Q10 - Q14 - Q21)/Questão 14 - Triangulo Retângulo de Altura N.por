/* Questão 14 - Triangulo Retângulo de Altura N
Descrição: Desenvolva um algoritmo que solicite um valor inteiro N e imprima 
uma pirâmide numérica de altura N. */

// ALuno: Christian Cunha

programa
{
	funcao inicio()
	{
		inteiro N

		escreva("Insira o valor de N: ")
		leia(N)
		escreva("\n\n")

		para (inteiro linha = 1; linha <= N; linha++)
		{
			para (inteiro coluna = 1; coluna <= linha; coluna++)
			{
				escreva(coluna, " ")
			}
			escreva("\n")
		}
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 468; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */