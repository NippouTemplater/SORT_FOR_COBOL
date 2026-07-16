IDENTIFICATION DIVISION.
          PROGRAM-ID. hello.
          
          *> PROCEDURE DIVISIONで使用するデータの置き場
          DATA DIVISION.
              WORKING-STORAGE SECTION.
              01  USER-INPUT-STR  PIC X(20).  *> 実際にユーザから受け取る値
              01  USER-INPUT-NUM PIC 9(2)V99. *> 他の言語でいう String→int(double)の型変換用
          
          *> このプログラムが行う実際の処理
          PROCEDURE DIVISION.
              DISPLAY "こんにちは！".
              
              DISPLAY "初めてのCOBOLプログラムを書いたよ".
              
              ACCEPT USER-INPUT-STR.
              
              *> コイツが型変換してます！(COMPUTE文っていうらしいぞ)
              COMPUTE USER-INPUT-NUM = FUNCTION NUMVAL(USER-INPUT-STR).
              
              IF USER-INPUT-NUM > 2 THEN
                DISPLAY USER-INPUT-STR "は2よりも大きい数だよ"
              ELSE
                DISPLAY USER-INPUT-STR "は2よりも小さい数だよ"
              END-IF.
              
              STOP RUN.