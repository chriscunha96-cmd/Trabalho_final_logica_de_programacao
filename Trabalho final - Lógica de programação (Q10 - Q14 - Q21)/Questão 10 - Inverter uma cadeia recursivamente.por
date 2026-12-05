/* Questão 10 - Inverter uma cadeia recursivamente
Descrição: Escreva uma função recursiva que inverta uma cadeia. Use a biblioteca
Texto para contar e pegar os caracteres. */

// ALuno: Christian Cunha

programa
{
	inclua biblioteca Texto

	funcao cadeia inverter_palavra(cadeia palavra)
	{
		cadeia inversao = ""
		inteiro tamanho = Texto.numero_caracteres(palavra)

		para (inteiro i = tamanho - 1; i >= 0; i--)
		{
			inversao = inversao + Texto.obter_caracter(palavra, i)
		}

		retorne inversao
	}

	funcao inicio()
	{
		cadeia palavra
		cadeia palavra_invertida

		escreva("Insira uma palavra: ")
		leia(palavra)

		palavra_invertida = inverter_palavra(palavra)

		escreva("\nA palavra original é: ", palavra)
		escreva("\n\nA palavra invertida é: ", palavra_invertida, "\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 172; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */