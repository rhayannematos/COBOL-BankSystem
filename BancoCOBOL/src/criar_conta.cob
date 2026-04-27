       IDENTIFICATION DIVISION.
       PROGRAM-ID. CRIAR-CONTA.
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
       01 WS-NOME PIC X(30).
       01 WS-SALDO PIC 9(7)V99.
       01 WS-FILE-STATUS PIC XX.

       PROCEDURE DIVISION.
           DISPLAY "Entrando em CRIAR-CONTA..."
           OPEN I-O CONTAS
           IF WS-FILE-STATUS = "35"
               OPEN OUTPUT CONTAS
               CLOSE CONTAS
               OPEN I-O CONTAS
           END-IF
           DISPLAY "Numero da conta: " ACCEPT WS-NUMERO
           DISPLAY "Nome do cliente: " ACCEPT WS-NOME
           DISPLAY "Saldo inicial: " ACCEPT WS-SALDO
           MOVE WS-NUMERO TO NUMERO-CONTA
           MOVE WS-NOME TO NOME-CLIENTE
           MOVE WS-SALDO TO SALDO
           WRITE REG-CONTA INVALID KEY
               DISPLAY "Conta ja existe!"
           END-WRITE
           CLOSE CONTAS
           DISPLAY "Conta criada com sucesso!"
           EXIT PROGRAM.
