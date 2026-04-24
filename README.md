# 🚀 Lógica de Programação & Automação Linux

Repositório dedicado aos meus estudos no curso de **Análise e Desenvolvimento de Sistemas (Fatec)** e ao desenvolvimento de ferramentas de automação para otimização do ambiente de trabalho no **Linux Mint**.

O objetivo deste projeto é documentar a transição da lógica pura (pseudocódigo) para implementações em linguagens de mercado, além de centralizar scripts de administração de sistema (SysAdmin).

---

## 🛠️ Organização do Repositório

O projeto está estruturado para refletir diferentes níveis de aprendizado e ferramentas:

* **/portugol**: Exercícios em pseudocódigo (`.alg`) desenvolvidos para a disciplina de Algoritmos e Lógica de Programação.
* **/python**: Implementações e traduções dos algoritmos de lógica para Python 3, focando em sintaxe e eficiência.
* **/scripts**: Utilitários em Shell Script (Bash) para automação de tarefas e monitoramento de hardware.
* **/config**: Backups de arquivos de configuração (dotfiles), como o `.bashrc`, garantindo a portabilidade do setup.

---

## 🐧 Automação e Shell Scripting

O destaque técnico deste repositório é o script de **manutenção proativa**, desenvolvido para manter a saúde do sistema e monitorar o hardware durante sessões de uso intenso (estudos e jogos).

### `manutencao.sh`

Um utilitário "all-in-one" que executa as seguintes tarefas:

1. **Gerenciamento de Pacotes:** Utiliza o `apt-get` (preferível em scripts por sua interface estável e previsível) para realizar `autoremove` e `autoclean`. Erros e avisos de CLI são redirecionados para `/dev/null` para manter o output limpo no terminal.
2. **Monitoramento de zRAM:** Exibe estatísticas em tempo real da swap comprimida (`zramctl`), permitindo validar se o algoritmo de compressão (`zstd`) está otimizando o uso da memória RAM.
3. **Telemetria Térmica (AMD):** Realiza o parsing dos sensores `Tctl` e `edge` específicos da arquitetura Zen (Ryzen 5) através do driver `k10temp`, monitorando a estabilidade térmica do chip.

---

## 💻 Meu Setup (Contexto de Desenvolvimento)

Para fins de compatibilidade e replicação do ambiente de testes:

* **SO:** Linux Mint 22.3 (Zena)
* **Kernel:** 6.x+ (Otimizado para hardware moderno)
* **Hardware:** Lenovo IdeaPad 3 | Ryzen 5 3500U | Vega 8 Graphics
* **Recursos:** zRAM configurada para 7.1GB com prioridade de swap.

---

## ⚙️ Configuração e Instalação (Detalhes Técnicos)

### 1. Dependências de Monitoramento

Para que a telemetria térmica funcione, é necessário o pacote `lm-sensors` devidamente configurado para detectar os barramentos da placa-mãe:

```bash
sudo apt install lm-sensors -y && sudo sensors-detect
```

> **Nota:** Durante o `sensors-detect`, aceite os valores padrão (YES) para carregar os módulos no kernel.

### 2. Implementação do Comando Global

Para executar o utilitário `manutencao` de qualquer ponto do sistema sem a necessidade de invocar o caminho relativo (`./`), o script deve ser movido para o diretório de binários do usuário e o PATH deve ser atualizado:

```bash
# Criar diretório de binários local
mkdir -p ~/.local/bin

# Adicionar o diretório ao PATH no seu arquivo de configuração do Shell
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

# Aplicar as mudanças imediatamente na sessão atual
source ~/.bashrc
```

### 3. Permissões de Sistema e Uso

Certifique-se de atribuir permissões de execução ao script antes de tentar rodá-lo:

```bash
# Concede permissão de execução
chmod +x scripts/manutencao.sh

# Para rodar manualmente pela primeira vez:
./scripts/manutencao.sh
```
