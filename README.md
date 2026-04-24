# 🚀 Lógica de Programação & Automação Linux

Repositório dedicado aos meus estudos no curso de **Análise e Desenvolvimento de Sistemas (Fatec)** e automações para o meu ambiente de trabalho no **Linux Mint**.

## 🛠️ O que você vai encontrar aqui?

### 1. 📚 Estudos de Lógica (ADS Fatec)
Documentação da minha evolução saindo da base teórica para linguagens de mercado.
* **/portugol**: Exercícios originais em `.alg` (Visualg) das aulas de Algoritmos.
* **/python**: Traduções dos algoritmos para praticar sintaxe e lógica em Python 3.

### 2. 🐧 Automação e Shell Scripting
Scripts que desenvolvi para otimizar meu **Lenovo IdeaPad 3** com processador **Ryzen 5**.
* **/scripts/manutencao.sh**: Script automatizado que:
  - Realiza a limpeza de pacotes desnecessários (`apt-get`).
  - Monitora o status da **zRAM** (essencial para performance em jogos e multitarefa).
  - Monitora a temperatura do processador via sensores **AMD (k10temp)**.
* **/config**: Backups de arquivos de configuração do sistema (como o `.bashrc`).

## 💻 Meu Setup
* **SO:** Linux Mint 22.3 (Zena)
* **Hardware:** Ryzen 5 3500U | Vega 8 Graphics | zRAM Configured
* **Linguagens:** Python, Bash, Portugol

---

## 🚀 Como usar os scripts?

Para usar o script de manutenção de qualquer lugar do terminal:

1. Dê permissão de execução:
   ```bash
   chmod +x scripts/manutencao.sh
