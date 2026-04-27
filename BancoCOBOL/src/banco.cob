       IDENTIFICATION DIVISION.
       PROGRAM-ID. BANCO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 OPCAO PIC 9.

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           PERFORM UNTIL OPCAO = 9
               DISPLAY "===== MENU BANCO ====="
               DISPLAY "1 - Criar Conta"
               DISPLAY "2 - Depositar"
               DISPLAY "3 - Sacar"
               DISPLAY "4 - Consultar"
               DISPLAY "9 - Sair"
               ACCEPT OPCAO
               EVALUATE OPCAO
                   WHEN 1 CALL "CRIAR-CONTA"
                   WHEN 2 CALL "DEPOSITO"
                   WHEN 3 CALL "SAQUE"
                   WHEN 4 CALL "CONSULTA"
                   WHEN 9 DISPLAY "Saindo..."
                   WHEN OTHER DISPLAY "Opcao invalida!"
               END-EVALUATE
           END-PERFORM
           STOP RUN.
