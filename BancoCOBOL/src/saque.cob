       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAQUE.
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
           DISPLAY "Entrando em SAQUE..."
           OPEN I-O CONTAS
           DISPLAY "Numero da conta: " ACCEPT WS-NUMERO
           DISPLAY "Valor do saque: " ACCEPT WS-VALOR
           MOVE WS-NUMERO TO NUMERO-CONTA
           READ CONTAS INVALID KEY
               DISPLAY "Conta nao encontrada"
           NOT INVALID KEY
               IF SALDO >= WS-VALOR
                   SUBTRACT WS-VALOR FROM SALDO
                   REWRITE REG-CONTA
                   DISPLAY "Saque realizado!"
               ELSE
                   DISPLAY "Saldo insuficiente!"
               END-IF
           END-READ
           CLOSE CONTAS
           EXIT PROGRAM.
