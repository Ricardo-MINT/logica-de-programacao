# gradu.py
nome = input("Escreva seu nome: ")
print("1 - Graduado\n2 - Especialista\n3 - MBA\n4 - Mestre\n5 - Doutor\n6 - PosDoc\n7 - Livre Docente")
grad = int(input("Digite sua graduação (1-7): "))

# Dicionários em Python tornariam isso ainda mais curto, 
# mas vamos manter a lógica de decisão para você comparar:
if grad < 1 or grad > 7:
    print("Graduação Inválida!")
elif grad == 1:
    titulacao = "Graduado"
elif grad == 2:
    titulacao = "Especialista"
elif grad == 3:
    titulacao = "MBA"
elif grad == 4:
    titulacao = "Mestre"
elif grad == 5:
    titulacao = "Doutor"
elif grad == 6:
    titulacao = "PosDoc"
else:
    titulacao = "Livre Docente"

if 1 <= grad <= 7:
    print(f"Professor: {nome} | Graduação: {titulacao}")
