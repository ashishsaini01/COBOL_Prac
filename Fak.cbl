       IDENTIFICATION DIVISION.
       PROGRAM-ID. FACTORIAL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01  N         PIC 9(4).
       01  I         PIC 9(4).
       01  RESULT    PIC 9(18) VALUE 1.

       PROCEDURE DIVISION.
       MAIN-PARA.

           DISPLAY "Enter a number: "
           ACCEPT N

           IF N = 0
               MOVE 1 TO RESULT
           ELSE
               MOVE 1 TO RESULT
               PERFORM VARYING I FROM 1 BY 1 UNTIL I > N
                   COMPUTE RESULT = RESULT * I
               END-PERFORM
           END-IF

           DISPLAY "Factorial of " N " is " RESULT

           STOP RUN.
