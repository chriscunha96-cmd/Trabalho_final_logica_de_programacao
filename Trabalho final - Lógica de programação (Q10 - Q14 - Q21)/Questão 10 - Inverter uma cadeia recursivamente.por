/* Questão 10 - Inverter uma cadeia recursivamente
Descrição: Escreva uma função recursiva que inverta uma cadeia. Use a biblioteca
Texto para contar e pegar os caracteres. */

// ALuno: Christian Cunha

programa
{
	inclua biblioteca Texto

	funcao cadeia inverter_palavra(cadeia palavra)
	{
		inteiro tamanho = Texto.numero_caracteres(palavra)

		se (tamanho <= 1)
		{
			retorne palavra
		}

		caracter ultima_letra = Texto.obter_caracter(palavra, tamanho - 1)
		cadeia restante = Texto.extrair_subtexto(palavra, 0, tamanho - 1)

		retorne ultima_letra + inverter_palavra(restante)
	}

	funcao inicio()
	{
		cadeia palavra
		cadeia palavra_invertida

		escreva("Insira uma palavra: ")
		leia(palavra) // No Portugol, leia() já captura a linha inteira (incluindo espaços)

		palavra_invertida = inverter_palavra(palavra)

		escreva("\nA palavra original é: ", palavra, "\n")
		escreva("\nA palavra invertida é: ", palavra_invertida, "\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 944; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */