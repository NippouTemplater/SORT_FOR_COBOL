      * 
      * 
      *                             Online Cobol Lang Compiler.
      *                 Code, Compile, Run and Debug Cobol Lang program online.
      * Write your code in this editor and press "Run" button to execute it.
      * 
      * 


       IDENTIFICATION DIVISION.
          PROGRAM-ID. occurs.
          
          *> PROCEDURE DIVISIONで使用するデータの置き場
          DATA DIVISION.
              WORKING-STORAGE SECTION.
              01 NUMBER_TABLE.
              *> 3つ数字を入れてみるよ
              03 INT_VAL    PIC 9(1) COMP OCCURS 3 TIMES.
              01 I          PIC 9(1) COMP.
          
          *> このプログラムが行う実際の処理
          PROCEDURE DIVISION.
              
              *> 配列にデータ投入だよ 変数名(インデックス)でいける
              MOVE 8 TO INT_VAL (1).
              MOVE 4 TO INT_VAL (2).
              MOVE 1 TO INT_VAL (3).
              
              *> 各変数にデータ投入
              MOVE 1 TO          I.
              
              *> =============================
              *>
              *> ループ！
              *>
              *> =============================
              
              *> ループなんだけど回数決まってるんでFor文に似てる
              PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
                
                DISPLAY "INDEX: " I
                DISPLAY "VALUE: " INT_VAL (I)
                
              END-PERFORM
              
              *>==============================
              
              
              
              STOP RUN.
  