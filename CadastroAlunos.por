/*
Utilizzando matriz vamos criar o cadastro de alunos, com NOME, NOTA1, NOTA2 e NOTA FINAL

*/

programa
{
	inclua biblioteca Tipos
	inclua biblioteca Util
	inclua biblioteca Texto

	const inteiro LINHAS = 2
	const inteiro COLUNAS = 4

	cadeia turma[LINHAS][COLUNAS]
	
	funcao inicio()
	{
		cadeia nomeAluno
		real notaUm = 0.0
		real notaDois = 0.0
		para(inteiro i = 0; i < LINHAS; i++){
				escreva("Digite o nome do aluno: ")
				leia(nomeAluno)
				turma[i][0] = nomeAluno
				limpa()

				escreva("Digite a primeira nota do aluno: ")
				leia(notaUm)
				turma[i][1] = (""+notaUm)
				limpa()

				escreva("Digite a segunda nota do aluno: ")
				leia(notaDois)
				limpa()
				turma[i][2] = Tipos.real_para_cadeia(notaDois)

				real media = (notaUm+notaDois)/2
				turma[i][3]= (""+media)
		}

		para(inteiro i = 0; i < LINHAS; i++){
			para(inteiro j = 0; j < COLUNAS; j++){
				limpa()
				escreva(turma[i][j], "\t\t")
			
			}
			escreva("\n")
		}

		cadeia nomeAlunoEdit
		escreva("Entre com o nome do aluno a ser editado: ")
		leia(nomeAlunoEdit)
		nomeAlunoEdit = Texto.caixa_alta(nomeAlunoEdit)

		para(inteiro i = 0; i < LINHAS; i++){
			se(Texto.caixa_alta(turma[i][0]) == nomeAlunoEdit){
				escreva("Digite a primeira nota do aluno: ")
				leia(notaUm)
				turma[i][1] = (""+notaUm)
				limpa()

				escreva("Digite a segunda nota do aluno: ")
				leia(notaDois)
				limpa()
				turma[i][2] = Tipos.real_para_cadeia(notaDois)

				real media = (notaUm+notaDois)/2
				turma[i][3]= (""+media)

				escreva("Nova media: ", media)
			}
		}

	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 1556; 
 * @PONTOS-DE-PARADA = 58;
 * @SIMBOLOS-INSPECIONADOS = {turma, 15, 8, 5}-{nomeAluno, 19, 9, 9};
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */