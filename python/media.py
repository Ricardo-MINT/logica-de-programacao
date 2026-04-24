# calc_media.py
nota_um = float(input("Digite a primeira nota: "))
nota_dois = float(input("Digite a segunda nota: "))

# Verificação de intervalo (mais simples de escrever)
if 0 <= nota_um <= 10 and 0 <= nota_dois <= 10:
    media = (nota_um + nota_dois) / 2
    print(f"Média final: {media}")
    
    if media >= 7:
        print("Aluno APROVADO!")
    else:
        print("Aluno REPROVADO!")
else:
    print("Nota não permitida!")
