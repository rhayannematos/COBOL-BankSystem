       IDENTIFICATION DIVISION.
       PROGRAM-ID. DEPOSITO.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT CONTAS ASSIGN TO "data/contas.dat"
               ORGANIZATION IS INDEXED
               ACCESS MODE IS DYNAMIC
               RECORD KEY IS NUMERO-CONTA
               FILE STATUS IS WS-FILE-STATUS.

       DATA DIVISION.
       FILE SECTION.
       FD CONTAS.
       01 REG-CONTA.
           05 NUMERO-CONTA PIC 9(5).
           05 NOME-CLIENTE PIC X(30).
           05 SALDO PIC 9(7)V99.

       WORKING-STORAGE SECTION.
       01 WS-NUMERO PIC 9(5).
       01 WS-VALOR PIC 9(7)V99.
       01 WS-FILE-STATUS PIC XX.

       PROCEDURE DIVISION.
           DISPLAY "Entrando em DEPOSITO..."
           OPEN I-O CONTAS
           DISPLAY "Numero da conta: " ACCEPT WS-NUMERO
           DISPLAY "Valor do deposito: " ACCEPT WS-VALOR
           MOVE WS-NUMERO TO NUMERO-CONTA
           READ CONTAS INVALID KEY
               DISPLAY "Conta nao encontrada"
           NOT INVALID KEY
               ADD WS-VALOR TO SALDO
               REWRITE REG-CONTA
               DISPLAY "Deposito realizado!"
           END-READ
           CLOSE CONTAS
           EXIT PROGRAM.
