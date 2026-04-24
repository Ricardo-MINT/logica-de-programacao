Algoritmo "CALCMEDIA"
// Disciplina   : [Algoritmos e Lógica de Programação]
// Professor   : Vandré Felipe de Oliveira Nicolau
// Descrição   : Calcula a média de duas notas
// Autor(a)    : Ricardo Emanuel de Assis Bispo
// Data atual  : 18/03/2026
Var
// Seção de Declarações das variáveis
notaum: real
notadois: real
media: real

Inicio
// Seção de Comandos, procedimento, funções, operadores, etc...
escreval("Digite a primeira nota")
leia(notaum)
escreval("Digite a segunda nota")
leia(notadois)

se (notaum >= 0 ) e (notaum <= 10)e(notadois >= 0) e (notadois <= 10)entao
 media <- (notaum + notadois)/2
   escreval("Media final: ", media)
 se (media >= 7) entao
 escreval("Aluno APROVADO!")
senao
     escreval("Aluno REPROVADO!")
 fimse
 
 senao
   escreval("Nota não permitida!")
fimse
Fimalgoritmo
