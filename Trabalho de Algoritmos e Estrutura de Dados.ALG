algoritmo "ProcessadorDeNotas"

funcao calcularMedia(vet: vetor[1..50] de real; qtd: inteiro): real
var
   i: inteiro
   soma: real
inicio
   soma <- 0
   para i de 1 ate qtd faca
      soma <- soma + vet[i]
   fimpara
   retorne soma / qtd
fimfuncao

var
   notas: vetor[1..50] de real
   i, quantidade: inteiro
   media: real

inicio
   escreval("=== CALCULADORA DE MEDIA DA TURMA ===")
   escreval("Informe quantos valores voce deseja cadastrar (1 a 50):")
   leia(quantidade)

   enquanto (quantidade < 1) ou (quantidade > 50) faca
      escreval("Valor invalido! Digite um numero entre 1 e 50:")
      leia(quantidade)
   fimquanto

   para i de 1 ate quantidade faca
      escreval("Digite o ", i, "o valor (ex: nota de 0 a 10):")
      leia(notas[i])
   fimpara

   media <- calcularMedia(notas, quantidade)

   escreval("")
   escreval("=== RESULTADO ===")
   escreval("Quantidade de valores analisados: ", quantidade)
   escreval("Media calculada: ", media:4:2)

   se media >= 6.0 entao
      escreval("Situacao: Acima ou na media (>= 6.0)")
   senao
      escreval("Situacao: Abaixo da media (< 6.0)")
   fimse
fimalgoritmo