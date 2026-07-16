      * 
      * 
      *                             Online Cobol Lang Compiler.
      *                 Code, Compile, Run and Debug Cobol Lang program online.
      * Write your code in this editor and press "Run" button to execute it.
      * 
      * 


       IDENTIFICATION DIVISION.
          PROGRAM-ID. occurs.
          
          *> ===================================================================
          *>
          *> DATA DIVISION
          *>
          *> ===================================================================
          
          DATA DIVISION.
              WORKING-STORAGE SECTION.
              01 NUMBER_TABLE.
              *> 3つ数字を入れてみるよ
              03 INT_VAL    PIC 9(1) COMP OCCURS 3 TIMES.
              01 I          PIC 9(1) COMP.
              01 N          PIC 9(1) COMP.
              01 TEMP       PIC 9(1) COMP.
          
          *> ===================================================================
          *>
          *> PROCEDURE DIVISION
          *>
          *> ===================================================================
          
          PROCEDURE DIVISION.
              
              *> 配列にデータ投入だよ 変数名(インデックス)でいける
              MOVE 8 TO INT_VAL (1).
              MOVE 4 TO INT_VAL (2).
              MOVE 1 TO INT_VAL (3).
              
              *> ===============================================================
              *>
              *> 選択ソート風のソートです
              *>
              *>　　・PERFORMはFOR文みたいなことができる！！！
              *>
              *>        ・VARYINGが何を変化させながらループを回していくか
              *>        ・FROM   が初期値代入
              *>        ・BY     が1ループ終わるごとに何回インクリメントするか
              *>        ・UNTIL  がこの条件を迎えるまでループを回す
              *>
              *> ===============================================================
              
              
              PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
                
                PERFORM VARYING N FROM 1 BY 1 UNTIL N > 3
                
                *> 入れ替え処理だよん
                IF I < N AND INT_VAL (I) > INT_VAL (N) THEN
                
                  MOVE INT_VAL (I) TO TEMP
                  MOVE INT_VAL (N) TO INT_VAL (I)
                  MOVE TEMP        TO INT_VAL (N)
                  
                END-IF
                
                END-PERFORM
                
              END-PERFORM
              
              *> ===================バブルソートおわり==========================
              
              PERFORM VARYING I FROM 1 BY 1 UNTIL I > 3
                
                DISPLAY INT_VAL (I) ","
                
              END-PERFORM
              
              STOP RUN.
  