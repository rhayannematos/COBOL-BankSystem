# BancoCOBOL

Um sistema bancário simples desenvolvido em **COBOL**, simulando operações básicas como criação de conta, depósito, saque e consulta de saldo.  
Este projeto foi criado para fins de estudo e demonstração de como o COBOL pode manipular arquivos indexados e subprogramas.

---

## Estrutura do Projeto
```
📂 BancoCOBOL/
├── src/              # Códigos fonte (.cob)
│   ├── banco.cob
│   ├── criar_conta.cob
│   ├── deposito.cob
│   ├── saque.cob
│   └── consulta.cob
├── data/             # Arquivo de dados
│   └── contas.dat
├── banco.exe         # Programa principal
├── CRIAR-CONTA.dll   # Subprograma de criação de conta
├── DEPOSITO.dll      # Subprograma de depósito
├── SAQUE.dll         # Subprograma de saque
└── CONSULTA.dll      # Subprograma de consulta
```
---

## Funcionalidades

- **Criar Conta** → cadastra uma nova conta com número, nome e saldo inicial.  
- **Depositar** → adiciona valor ao saldo da conta informada.  
- **Sacar** → retira valor do saldo, se houver fundos suficientes.  
- **Consultar** → mostra nome do cliente e saldo atual.  
- **Sair** → encerra o programa.

---

## Como Compilar

1. Compile os subprogramas como módulos:
   ```bash
   cobc -m src/criar_conta.cob -o CRIAR-CONTA.dll
   cobc -m src/deposito.cob -o DEPOSITO.dll
   cobc -m src/saque.cob -o SAQUE.dll
   cobc -m src/consulta.cob -o CONSULTA.dll

2. Compile o programa principal:
   ```bash
   cobc -x src/banco.cob -o banco.exe

3. Certifique-se de que todos os .dll e o banco.exe estejam juntos na pasta BancoCOBOL.

4. Execute:
   ```bash
   banco.exe

---

## Observações Técnicas

O sistema utiliza arquivos indexados (contas.dat) com chave primária NUMERO-CONTA.

O campo FILE STATUS é usado para tratar erros como:

"00" → operação bem-sucedida

"23" → registro não encontrado

"35" → arquivo não existe (criado automaticamente)

---

### Nota Importante ###
Durante o desenvolvimento, foi necessário remover os acentos dos nomes dos programas e identificadores.
Isso porque, ao adicionar acentos diretamente no código COBOL, algumas letras ficavam corrompidas ou “bugadas” na execução.
Para garantir compatibilidade e evitar problemas de exibição, todos os nomes foram escritos sem acentos.

---

## Explicação Passo a Passo do Código

1. Programa principal (banco.cob)
Exibe o menu com opções de 1 a 9.
Lê a escolha do usuário (ACCEPT OPCAO).
Usa EVALUATE para decidir qual subprograma chamar.
Mantém o loop até o usuário digitar 9 (sair).

2. Criar Conta (criar_conta.cob)
Abre o arquivo contas.dat em modo indexado.
Cria o arquivo se não existir.
Pede número da conta, nome e saldo inicial.
Grava o registro com WRITE.
Se já existir a conta, mostra erro de chave duplicada.

3. Depositar (deposito.cob)
Abre o arquivo em modo leitura/escrita (I-O).
Pede número da conta e valor do depósito.
Lê o registro pelo número da conta.
Se encontrado, soma o valor ao saldo e atualiza com REWRITE.
Se não encontrado, mostra mensagem de erro.

4. Saque (saque.cob)
Abre o arquivo em modo leitura/escrita.
Pede número da conta e valor do saque.
Lê o registro pelo número da conta.
Se encontrado, verifica se há saldo suficiente.
Se sim, subtrai o valor e atualiza com REWRITE.
Se não, mostra “Saldo insuficiente!”.
Se não encontrado, mostra mensagem de erro.

5. Consulta (consulta.cob)
Abre o arquivo em modo leitura (INPUT).
Pede número da conta.
Lê o registro pelo número da conta.
Se encontrado, mostra nome do cliente e saldo.
Se não encontrado, mostra mensagem de erro.

---

## Objetivo
Este projeto serve como exemplo prático de:
Uso de subprogramas em COBOL.
Manipulação de arquivos indexados para simular um banco de dados.
Estrutura modular e organizada para projetos COBOL.

---

## Demonstração
Ao executar banco.exe, o menu principal é exibido:

<img width="187" height="139" alt="image" src="https://github.com/user-attachments/assets/4c061ab8-0a35-449e-a834-284e48f462e5" />


Exemplo de uso:
Criar uma conta → digite 1, informe número, nome e saldo inicial.

Depositar → digite 2, informe número da conta e valor.

Sacar → digite 3, informe número da conta e valor.

Consultar → digite 4, informe número da conta e veja saldo e nome.

---

## Autor
Projeto desenvolvido por Rhayanne Matos como estudo e prática de COBOL.
