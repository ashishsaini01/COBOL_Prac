       IDENTIFICATION DIVISION.
       PROGRAM-ID. PRIMELIST.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01  N           PIC 9(4).
       01  I           PIC 9(4).
       01  J           PIC 9(4).
       01  IS-PRIME    PIC X VALUE 'Y'.

       PROCEDURE DIVISION.
       MAIN-PARA.

           DISPLAY "Enter a number: "
           ACCEPT N

           DISPLAY "Prime numbers up to " N ":"

           PERFORM VARYING I FROM 2 BY 1 UNTIL I > N
               MOVE 'Y' TO IS-PRIME

               PERFORM VARYING J FROM 2 BY 1 UNTIL J >= I
                   IF FUNCTION MOD(I J) = 0
                       MOVE 'N' TO IS-PRIME
                       EXIT PERFORM
                   END-IF
               END-PERFORM

               IF IS-PRIME = 'Y'
                   DISPLAY I
               END-IF
           END-PERFORM

           STOP RUN.
