1 AMBA = 0
5 PRINT CHR$ (4);"BLOAD ЗВУК2"
20 DIM DR(8,8,3),KL(4,3),D$(5),D(5),BR$(24,24)
30 D$(1) = "ДВИГАТЕЛЬ":D$(2) = "ДАЛЬНИЙ РАДАР":D$(3) = "ФАЗОР":D$(4) = "ЛАЗЕР":D$(5) = "ПРИБОРНЫЙ ЩИТ"
40 HOME : VTAB 10: HTAB 6: HCOLOR= 3: PRINT "**КОСМИЧЕСКИЕ ВОЙНЫ**": GOSUB 10055
50 HOME : VTAB 10: HCOLOR= 6: INPUT "ВАША ФАМИЛИЯ - ";Y$
60 PRINT : INPUT "НУЖНА ИНСТРУКЦИЯ? (Д/Н) ";Q$
70 FOR I = 1 TO 24: FOR J = 1 TO 24:BR$(I,J) = " ": NEXT : NEXT : FOR I = 1 TO 5:D(I) = 0: NEXT
80 T = 100 * ( INT ( RND (1) * 20 + 1) + 20):T0 = T:E = 3000:P = 10:D = INT ( RND (1) * 8 + 1):F = INT ( RND (1) * 8 + 1):Q = 0:S = 0
90 IF Q$ < > "Д" AND Q$ < > "D" THEN GOTO 160
100 HOME : HCOLOR= 3: HTAB 5: PRINT "ИНСТРУКЦИЯ ПО УПРАВЛЕНИЮ": HTAB 11: PRINT "ЗВЕЗДОЛЕТОМ": PRINT : PRINT : PRINT "КОМАНДЫ:": HCOLOR= 6: FOR I = 1 TO 5: PRINT : HTAB 9: PRINT I;". ";D$(I): NEXT : PRINT
105 HTAB 9: PRINT "6. ОКОНЧАНИЕ ИГРЫ": PRINT : PRINT
110 PRINT "  ДЛЯ ПОДАЧИ КОМАНД ИСПОЛЬЗУЙТЕ ЦИФРОВЫЕ КЛАВИШИ": PRINT : PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
120 HOME : HCOLOR= 3: HTAB 9: PRINT "КУРС-НАПРАВЛЕНИЕ": HCOLOR= 6
130 VTAB 4: FOR I = 1 TO 15: HTAB 17: PRINT "*": NEXT : VTAB 11: HTAB 10: PRINT "***************": VTAB 6: FOR I = 0 TO 10: HTAB 12 + I: PRINT "*": NEXT : VTAB 6: FOR I = 0 TO 10: HTAB 22 - I: PRINT "*": NEXT
140 HCOLOR= 3: VTAB 4: HTAB 18: PRINT 1: VTAB 6: HTAB 23: PRINT 2: VTAB 12: HTAB 24: PRINT 3: VTAB 16: HTAB 23: PRINT 4: VTAB 18: HTAB 16: PRINT 5: VTAB 12: HTAB 10: PRINT 7: VTAB 16: HTAB 11: PRINT 6: VTAB 6: HTAB 11: PRINT 8
150 HCOLOR= 6: VTAB 21: PRINT "  ВЫ НЕ ОГРАНИЧЕНЫ ЦЕЛЫМИ НАПРА-ВЛЕНИЯМИ, НАПРИМЕР: KУРС=1.5 СО-ОТВЕТСВУЕТ 22.5 ГРАД К НАПРАВЛЕ-НИЮ 1": PRINT : PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
160 FOR I = 1 TO 8: FOR J = 1 TO 8:K = 0: IF RND (1) < 0.7 THEN GOTO 180
170 K = INT ( RND (1) * 4 + 1) - 1:Q = Q + K
180 B = 0: IF RND (1) > = 0.95 THEN B = 1:S = 1
200 DR(I,J,1) = K:DR(I,J,2) = B:DR(I,J,3) = INT ( RND (1) * 9 + 1): NEXT : NEXT
210 IF Q = 0 THEN I = INT ( RND (1) * 8 + 1):J = INT ( RND (1) * 8 + 1):DR(I,J,1) = 1:Q = 1
220 IF S = 0 THEN I = INT ( RND (1) * 8 + 1):J = INT ( RND (1) * 8 + 1):DR(I,J,2) = 1
230 IF Q$ < > "D" AND Q$ < > "Д" THEN GOTO 400
240 HOME : HCOLOR= 3: HTAB 8: PRINT "ОПИСАНИЕ ГАЛАКТИКИ": PRINT : PRINT : HCOLOR= 6: PRINT "  ВСЯ ГАЛАКТИКА РАЗБИТА НА СЕК- ТОРА": PRINT : PRINT "  КАЖДОМУ СЕКТОРУ СООТВЕТСТВУЕТ КВАДРАТ НА ЭКРАНЕ ДАЛЬНЕГО РАДА-";
241 PRINT "РА, В КОТОРОМ УКАЗАНО ЧИСЛО БАЗ,ЗВЕЗД И КЛИНГОВ": PRINT
245 PRINT "  РАЗМЕРЫ СЕКТОРА: 1 X 1 ГАЛАК- ТИЧЕСКИХ ЕДИНИЦ ДЛИНЫ": PRINT
250 PRINT "  ОБЗОР СЕКТОРА, В КОТОРОМ ВЫ   НАХОДИТЕСЬ, МОЖЕТ БЫТЬ ПРОИЗВЕ- ДЕН БЛИЖНИМ РАДАРОМ": PRINT
260 PRINT "  НА ЭКРАНЕ БЛИЖНЕГО РАДАРА ПРИ-НЯТЫ СЛЕДУЮЩИЕ ОБОЗНАЧЕНИЯ:": HTAB 8: HCOLOR= 2: PRINT "@ ";: HCOLOR= 6: PRINT "- KЛИНГ": HTAB 8: HCOLOR= 1: PRINT "# ";: HCOLOR= 6: PRINT "- ВАШ КОРАБЛЬ": HTAB 8: HCOLOR= 5: PRINT "$ ";: HCOLOR= 6: PRINT "- ВАША БАЗА"
270 HTAB 8: HCOLOR= 3: PRINT "* ";: HCOLOR= 6: PRINT "- ЗВЕЗДА": PRINT : PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
279 HOME : VTAB 7
280 HCOLOR= 3: HTAB 15: PRINT "БАЗА": PRINT : PRINT : HCOLOR= 6: PRINT "  ПРИ СТЫКОВКЕ ВАШЕГО КОРАБЛЯ С БАЗОЙ ВЫ ПОПОЛНЯЕТЕ ЗАПАСЫ ЭНЕР-ГИИ ДО НОМИНАЛЬНОЙ И ВОССТАНАВ- ЛИВАЕТЕ ДО НОМИНАЛЬНОГО ЧИСЛО   ЛАЗЕРНЫХ ИМПУЛЬСОВ": PRINT
290 PRINT "  НОМИНАЛЬНАЯ ЭНЕРГИЯ КОРАБЛЯ   РАВНА 3000 EДИНИЦ": PRINT : PRINT "  НОМИНАЛЬНОЕ ЧИСЛО ЛАЗЕРНЫХ ИМ-ПУЛЬСОВ РАВНО 10": PRINT
291 PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
300 HOME : VTAB 7: HTAB 14: HCOLOR= 3: PRINT "ФАЗОР": PRINT : PRINT : HCOLOR= 6: PRINT "  ФАЗОР ПОЗВОЛЯЕТ ПОРАЗИТЬ ВСЕ, НАХОДЯЩЕЕСЯ В КВАДРАТЕ": PRINT : PRINT "  ЭНЕРГИЯ ФАЗОРА УБЫВАЕТ ПРОПОР-ЦИОНАЛЬНО КВАДРАТУ РАССТОЯНИЯ":
301 PRINT : PRINT "  НОМИНАЛЬНАЯ ЭНЕРГИЯ КЛИНГА    РАВНА 350 ЕДИНИЦ": PRINT
302 PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
310 HOME : VTAB 5: HTAB 12: HCOLOR= 3: PRINT "ДВИГАТЕЛЬ": PRINT : PRINT : HCOLOR= 6: PRINT "  НА ОДНО ВКЛЮЧЕНИЕ ДВИГАТЕЛЯ   РАСХОДУЕТСЯ 5 ЕДИНИЦ ЭНЕРГИИ": PRINT : PRINT "  ДВИГАТЕЛЬ СЧИТАЕТСЯ ВКЛЮЧЕН-  НЫМ, ЕСЛИ УКАЗАНЫ ДАЛЬНОСТЬ ПО- ЛЕТА И НАПРАВЛЕНИЕ": PRINT
320 PRINT "  ЕСЛИ УКАЗАНО НУЛЕВОЕ НАПРАВЛЕ-НИЕ ПОЛЕТА ИЛИ НУЛЕВАЯ ДАЛЬ-    НОСТЬ, TO ДВИГАТЕЛЬ НЕ ВКЛЮЧАЕТ-СЯ И НИКАКИХ ДЕЙСТВИЙ НЕ ПРОИЗ- ВОДИТСЯ": PRINT : PRINT "  НА ЕДИНИЦУ ДАЛЬНОСТИ РАСХОДУ- ЕТСЯ 2 ЕДИНИЦЫ ЭНЕРГИИ": PRINT
321 PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
400 HOME : VTAB 4
401 HTAB 10: HCOLOR= 1: PRINT "П Р И К А З": PRINT : PRINT : HCOLOR= 5: HTAB 3: PRINT Y$;"!!!": PRINT : HCOLOR= 3: PRINT "  ВЫ НАЗНАЧАЕТЕСЬ КОМАНДИРОМ БО-ЕВОГО ЗВЕЗДОЛЕТА."
402 PRINT "  ВАША ЗАДАЧА СПАСТИ ГАЛАКТИКУ  ОТ УНИЧТОЖЕНИЯ. СМЕРТЕЛЬНАЯ УГ- РОЗА ИСХОДИТ ОТ ВТОРГНУВШИХСЯ   КЛИНГОВ."
410 PRINT "  ЧИСЛО КЛИНГОВ - ";Q: PRINT "  ЛИКВИДИРОВАТЬ ВСЕХ. ПРИСТУПИТЬНЕМЕДЛЕННО."
420 PRINT "  ВАШЕ ЗВЕЗДНОЕ ВРЕМЯ ДО ";T + 40: PRINT "НА ВСЮ ОПЕРАЦИЮ.": PRINT : HTAB 15: PRINT "ЖЕЛАЕМ УДАЧИ!": PRINT : HCOLOR= 6: HTAB 25: PRINT "OOH": PRINT
430 PRINT : HTAB 5: INVERSE : HCOLOR= 2: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET QQ$: NORMAL
500 U = INT ( RND (1) * 24 + 1):V = INT ( RND (1) * 24 + 1):B = DR(D,F,2):K = DR(D,F,1):BR$(U,V) = "#": IF K = 0 THEN GOTO 535
510 FOR I = 1 TO K:KL(I,3) = 350
520 JX = INT ( RND (1) * 24 + 1):JY = INT ( RND (1) * 24 + 1): IF BR$(JX,JY) < > " " THEN GOTO 520
530 BR$(JX,JY) = "@":KL(I,1) = JX:KL(I,2) = JY: NEXT
535 IF B = 0 THEN 555
540 JX = INT ( RND (1) * 24 + 1):JY = INT ( RND (1) * 24 + 1): IF BR$(JX,JY) < > " " THEN GOTO 540
550 BR$(JX,JY) = "$"
555 S = DR(D,F,3): FOR I = 1 TO S
560 JX = INT ( RND (1) * 24 + 1):JY = INT ( RND (1) * 24 + 1): IF BR$(JX,JY) < > " " THEN GOTO 560
570 BR$(JX,JY) = "*": NEXT
580 FOR I = U + SGN (1 - U) TO U + SGN (24 - U): FOR J = V + SGN (1 - V) TO V + SGN (24 - V): IF BR$(I,J) < > "$" THEN GOTO 600
590 E = 3000:P = 10: FOR N = 1 TO 5:D(N) = 0: NEXT
595 POKE 34,29: HOME : HCOLOR= 6: PRINT "НА БАЗЕ ПРОВЕДЕНЫ ДОЗАПРАВКА И  РЕМОНТ": FOR III = 1 TO 4000: NEXT
600 NEXT : NEXT
610 IF K < 1 THEN GOTO 800
620 IF AMBA = 0 THEN GOSUB 630
625 GOTO 690
630 POKE 34,0: HOME : VTAB 1: HCOLOR= 4: FOR I = 1 TO 26: HTAB 4: PRINT "I": NEXT : VTAB 1: FOR I = 1 TO 26: HTAB 29: PRINT "I": NEXT : VTAB 1: HTAB 4: FOR I = 1 TO 26: PRINT "=";: NEXT : PRINT : VTAB 26: HTAB 4: FOR I = 1 TO 26
631 PRINT "=";: NEXT : PRINT
634 AMBA = 1
635 HCOLOR= 3: VTAB 27: HTAB 11: PRINT "СЕКТОР ";D;" X ";F
640 VTAB 2: FOR I = 1 TO 24: HTAB 5: FOR J = 1 TO 24: IF BR$(J,I) = " " THEN 680
645 IF BR$(J,I) = "@" THEN HCOLOR= 2
650 IF BR$(J,I) = "$" THEN HCOLOR= 5
660 IF BR$(J,I) = "*" THEN HCOLOR= 3
670 IF BR$(J,I) = "#" THEN HCOLOR= 1
680 PRINT BR$(J,I);: NEXT : PRINT : NEXT : RETURN
690 HCOLOR= 6: FOR I = 1 TO K: POKE 34,29: HOME : PRINT "КЛИНГ АТАКУЕТ": POKE 34,0: VTAB 1 + KL(I,2): HTAB 4 + KL(I,1): FLASH : HCOLOR= 2: PRINT "@": FOR J = 1 TO 1000:XX = PEEK ($C030): NEXT
700 NORMAL : VTAB 1 + KL(I,2): HTAB 4 + KL(I,1):G = KL(I,3) / ((U - KL(I,1)) ^ 2 + (V - KL(I,2)) ^ 2) * (3 + RND (1)) * 9: HCOLOR= 2: PRINT "@": POKE 34,29: HOME : HCOLOR= 6: IF G < 200 THEN GOTO 715
710 G = 200 + (G - 200) / 4:J = INT ( RND (1) * 5 + 1): POKE 34,29: HOME : HCOLOR= 6: PRINT D$(J);" ПОВРЕЖДЕН":D(J) = D(J) - INT ((G - 200) / 20 + 1): GOSUB 10070
715 E = E - G: IF E < 0 THEN E = 0
720 PRINT "ОСТАЛОСЬ ЭНЕРГИИ - ";E:K(I,3) = K(I,3) - 10: IF K(I,3) < 0 THEN K(I,3) = 0
725 FOR JJ = 1 TO 4000: NEXT
730 NEXT : IF E > 0 THEN GOTO 800
740 POKE 34,0: HOME : HCOLOR= 4: VTAB 15: PRINT "ООН ПРИНОСИТ CВОИ СОБОЛЕЗНОВАНИЯСЕМЬЯМ ПОГИБШЕГО ЭКИПАЖА": GOSUB 10040: END
800 IF AMBA = 0 THEN GOSUB 630
805 POKE 34,29: HOME : HCOLOR= 3: HTAB 10: PRINT "ЧТО ПРИКАЖЕТЕ?": GET Q$: IF INT ( VAL (Q$)) < 1 OR INT ( VAL (Q$)) > 6 THEN GOTO 800
810 ON INT ( VAL (Q$)) GOTO 820,1000,1200,1400,1600,1800
820 HOME : HTAB 11: HCOLOR= 3: PRINT "ДВИГАТЕЛЬ": HCOLOR= 6: PRINT : INPUT "КУРС (1-9) - ";C: IF C < = 0 THEN GOTO 800
830 IF C > 9 THEN GOTO 820
840 PRINT : PRINT : INPUT "ДАЛЬНОСТЬ (0-12) - ";G: IF G < = 0 THEN GOTO 800
850 IF G > 12 THEN GOTO 840
860 IF D(1) > = 0 THEN GOTO 880
870 HOME : PRINT "ДВИГАТЕЛЬ НЕИСПРАВЕН": FOR III = 1 TO 3000: NEXT : PRINT "ВЫ ПЕРЕMEЩАЕТЕСЬ В ЗАДАННОМ НА- ПРАВЛЕНИИ ПО ИНЕРЦИИ НА 0.2": FOR III = 1 TO 4000: NEXT
875 G = 0.2: GOTO 905
880 E = E - G * 2 - 5: IF E < = 0 THEN E = 0: POKE 34,0: HOME : VTAB 10: HCOLOR= 3: PRINT "  ЭНЕРГИЯ ПОЛНОСТЬЮ  ИЗРАСХОДО- ВАНА": GOSUB 890: END
885 GOTO 905
890 PRINT : HCOLOR= 6: PRINT "  ВЫ НЕ ВЫПОЛНИЛИ БОЕВУЮ ЗАДАЧУ": PRINT : PRINT : HCOLOR= 2: PRINT "  КОМАНДИР ЗВЕЗДОЛЕТА": PRINT : FLASH : HCOLOR= 5: HTAB 15: PRINT Y$: NORMAL : PRINT : HCOLOR= 2
900 PRINT "ВОЕННЫМ ТРИБУНАЛОМ ОРГАНИЗАЦИИ  ОБЪЕДИНЕННЫХ НАЦИЙ ПРИЗНАН ВИ-  НОВНЫМ В НАРУШЕНИИ БОЕВОГО УС-  ТАВА КОСМИЧЕСКОЙ СЛУЖБЫ И ПРИГО-ВАРИВАЕТСЯ К ВЫСШЕЙ МЕРЕ НАКАЗА-НИЯ": GOSUB 24015: RETURN
905 FOR I = 1 TO 5: IF D(I) > = 0 THEN GOTO 915
910 D(I) = D(I) + 1
915 NEXT :T = T + 1: IF T > T0 + 40 THEN HCOLOR= 3: POKE 34,0: HOME : VTAB 10: PRINT "  ОТВЕДЕННОЕ ВАМ ВРЕМЯ ИСТЕКЛО": GOSUB 890: END
920 IF RND (1) > 0.3 THEN GOTO 930
925 I = INT ( RND (1) * 5 + 1):D(I) = D(I) - INT ( RND (1) * 3 + 1): HOME : PRINT "МЕТЕОРИТ ПОВРЕДИЛ -": HTAB 16: PRINT D$(I): GOSUB 10070: IF RND (1) < 0.5 THEN GOTO 955
930 J = 0: FOR I = 1 TO 5: IF D(I) > = 0 THEN GOTO 940
935 J = I:I = 5
940 NEXT : IF J = 0 THEN GOTO 955
945 D(J) = D(J) + INT ( RND (1) * 3 + 1): IF D(J) < 0 THEN GOTO 955
950 D(J) = 0: PRINT : PRINT : PRINT D$(J);" -  ": HTAB 10: PRINT "  ИСПРАВЛЕН ДОСРОЧНО"
955 FOR I = 1 TO 3000: NEXT :X = U:Y = V:U = U + 0.5:V = V + 0.5: GOSUB 960: GOTO 965
960 L = - COS ((C - 1) * 3.14159 / 4):M = SIN ((C - 1) * 3.14159 / 4): RETURN
965 N = INT (24 * G):I = 0
970 I = I + 1: IF I > N THEN GOTO 980
972 VTAB 1 + INT (V): HTAB 4 + INT (U): PRINT " ":V = V + L:U = U + M: IF (V - 1) * (V - 25) > 0 OR (U - 1) * (U - 25) > 0 THEN GOTO 982
974 IF BR$( INT (U), INT (V)) = " " OR BR$( INT (U), INT (V)) = "#" THEN GOTO 978
976 U = INT (U - M):V = INT (V - L): VTAB 1 + V: HTAB 4 + U: HCOLOR= 1: PRINT "#":BR$(X,Y) = " ":BR$(U,V) = "#": POKE 34,29: HOME : HCOLOR= 6: PRINT "ПУТЬ ЗАБЛОКИРОВАН": FOR J = 1 TO 3000: NEXT : GOTO 580
978 VTAB 1 + INT (V): HTAB 4 + INT (U): HCOLOR= 1: PRINT "#": POKE 768,255: POKE 769,1: CALL 770: GOTO 970
980 BR$(X,Y) = " ":V = INT (V):U = INT (U):BR$(U,V) = "#": VTAB 1 + V: HTAB 4 + U: HCOLOR= 1: PRINT "#": GOTO 580
982 XD = INT (24 * (D - 1) + X + 0.5 + G * M * 24):YD = INT (24 * (F - 1) + Y + 0.5 + G * L * 24): IF (XD - 1) * (XD - 192) > 0 OR (YD - 1) * (YD - 192) > 0 THEN POKE 34,29: HOME : HCOLOR= 6: PRINT "ВЫХОД ЗА ПРЕДЕЛЫ ГАЛАКТИКИ ЗА-  БЛОКИРОВАН": FOR III = 1 TO 3000: NEXT
984 IF XD < 1 THEN XD = 1
986 IF XD > 192 THEN XD = 192
988 IF YD < 1 THEN YD = 1
990 IF YD > 192 THEN YD = 192
992 D = INT ((XD - 1) / 24) + 1:F = INT ((YD - 1) / 24) + 1:U = XD - (D - 1) * 24:V = YD - (F - 1) * 24: FOR I = 1 TO 24: FOR J = 1 TO 24:BR$(I,J) = " ": NEXT : NEXT
994 K = DR(D,F,1):B = DR(D,F,2):AMBA = 0:BR$(U,V) = "#": IF K = 0 THEN GOTO 535
996 GOTO 510
1000 IF D(2) < 0 THEN HOME : HCOLOR= 6: PRINT D$(2);" ПОВРЕЖДЕН": FOR III = 1 TO 4000: NEXT : GOTO 800
1005 AMBA = 0: POKE 34,0: HOME : HTAB 10: HCOLOR= 3: PRINT "ДАЛЬНИЙ РАДАР": FOR I = 1 TO 8: VTAB 3: HTAB 3 * I + 3: PRINT I: NEXT : FOR I = 1 TO 8: VTAB 2 + I * 3: HTAB 4: PRINT I: NEXT : INVERSE : VTAB 4:C = 4
1006 FY = 2: HCOLOR= C
1007 FOR I = 1 TO 8: HTAB 5: FOR J = 1 TO 8: IF DR(J,I,1) > 0 THEN HCOLOR= FY: PRINT "@=";DR(J,I,1);: IF C = 4 THEN C = 6: GOTO 1030
1008 IF DR(J,I,1) = 0 THEN HCOLOR= C: PRINT "@=";DR(J,I,1);: IF C = 4 THEN C = 6: GOTO 1030
1020 C = 4
1030 FJ = 5: HCOLOR= C
1032 NEXT : PRINT : HTAB 5: FOR J = 1 TO 8: IF DR(J,I,2) > 0 THEN HCOLOR= FJ: PRINT "$=";DR(J,I,2);: IF C = 4 THEN C = 6: GOTO 1050
1033 IF DR(J,I,2) = 0 THEN HCOLOR= C: PRINT "$=";DR(J,I,2);: IF C = 4 THEN C = 6: GOTO 1050
1040 C = 4
1050 NEXT : PRINT : HTAB 5: FOR J = 1 TO 8: HCOLOR= C: PRINT "*=";DR(J,I,3);: IF C = 4 THEN C = 6: GOTO 1070
1060 C = 4
1070 NEXT : PRINT : IF C = 4 THEN C = 6: GOTO 1075
1072 C = 4
1075 NEXT : NORMAL
1078 HCOLOR= 3: VTAB 29: HTAB 11: PRINT "СЕКТОР ";D;" X ";F
1090 VTAB 30: INVERSE : HCOLOR= 2: HTAB 5: PRINT "НАЖМИТЕ НА ЛЮБУЮ КЛАВИШУ": GET Q$: NORMAL : GOTO 800
1200 IF D(3) < 0 THEN POKE 34,29: HOME : HCOLOR= 6: PRINT "ФАЗОР ПОВРЕЖДЕН": FOR III = 1 TO 4000: NEXT : GOTO 800
1210 POKE 34,29: HCOLOR= 3: HOME : HTAB 14: PRINT "ФАЗОР": HCOLOR= 6: PRINT "ПОЛНАЯ ЭНЕРГИЯ - ";E: FOR III = 1 TO 4000: NEXT
1220 HOME : INPUT "МОЩНОСТЬ УДАРА - ";G: IF G > E THEN G = E
1230 IF G < = 0 THEN GOTO 800
1240 E = E - G: IF K = 0 THEN GOTO 1350
1250 FOR I = 1 TO K: POKE 34,0: VTAB 1 + V: HTAB 4 + U: FLASH : HCOLOR= 1: PRINT "#": VTAB 1 + KL(I,2): HTAB 4 + KL(I,1): HCOLOR= 6: PRINT "@": NORMAL : POKE 34,29: HOME : HCOLOR= 6: PRINT "УДАР ПОРАЗИЛ КЛИНГА"
1260 FOR III = 1 TO 1000:XX = PEEK ($C030): NEXT :GK = G / ((U - KL(I,1)) ^ 2 + (V - KL(I,2)) ^ 2) * (3 + RND (1)) * 9:KL(I,3) = KL(I,3) - GK: IF KL(I,3) < 0 THEN KL(I,3) = 0
1270 IF KL(I,3) = 0 THEN HOME : PRINT "КЛИНГ УНИЧТОЖЕН": GOSUB 11000: POKE 34,0: HCOLOR= 1: VTAB 1 + KL(I,2): HTAB 4 + KL(I,1): PRINT " ":BR$(KL(I,1),KL(I,2)) = " ": GOTO 1290
1280 HOME : HCOLOR= 6: PRINT "ЭНЕРГИЯ КЛИНГА - ";KL(I,3): POKE 34,0: VTAB 1 + KL(I,2): HTAB 4 + KL(I,1): HCOLOR= 2: PRINT "@": HCOLOR= 1
1290 VTAB 1 + V: HTAB 4 + U: PRINT "#": FOR II = 1 TO 4000: NEXT : NEXT
1300 J = 0: FOR I = 1 TO K: IF KL(I,3) = 0 THEN J = I
1310 NEXT : IF J = 0 THEN GOTO 1350
1320 K = K - 1:Q = Q - 1:DR(D,F,1) = DR(D,F,1) - 1: IF J = K + 1 THEN GOTO 1340
1330 FOR I = J + 1 TO K + 1:KL(I - 1,1) = KL(I,1):KL(I - 1,2) = KL(I,2):KL(I - 1,3) = KL(I,3): NEXT
1340 IF J = 1 THEN GOTO 1350
1345 GOTO 1300
1350 IF Q < > 0 THEN GOTO 1370
1360 POKE 34,0: HOME : VTAB 12: HCOLOR= 3: HTAB 6: PRINT "ПОЗДРАВЛЯЕМ С ПОБЕДОЙ!": GOSUB 24115: END
1370 IF E = 0 THEN POKE 34,0: HOME : VTAB 10: HCOLOR= 3: PRINT "ЭНЕРГИЯ ПОЛНОСТЬЮ ИЗРАСХОДОВАНА": GOSUB 890: END
1380 IF K = 0 THEN GOTO 800
1390 GOTO 580
1400 POKE 34,29: IF D(4) < 0 THEN HOME : HCOLOR= 6: PRINT "ЛАЗЕР ПОВРЕЖДЕН": FOR III = 1 TO 4000: NEXT : GOTO 800
1410 HOME : HCOLOR= 3: HTAB 14: PRINT D$(4): IF P = 0 THEN HCOLOR= 6: PRINT "ЛАЗЕРНЫХ ИМПУЛЬСОВ НЕТ": FOR III = 1 TO 4000: NEXT : GOTO 800
1415 P = P - 1
1420 HCOLOR= 6: INPUT "КУРС (1-9) - ";C: IF C < = 0 THEN GOTO 800
1430 IF C > 9 THEN GOTO 1410
1440 POKE 34,0:X = U:Y = V:X = X + 0.5:Y = Y + 0.5: GOSUB 960:I = 0
1450 VTAB 1 + INT (Y): HTAB 4 + INT (X): PRINT " ":X = X + M:Y = Y + L: IF I = 0 THEN HCOLOR= 1: VTAB 1 + V: HTAB 4 + U: PRINT "#":I = 1
1460 XX = PEEK ($C030) + PEEK ($C030) + PEEK ($C030) + PEEK ($C030): IF (Y - 1) * (Y - 25) < 0 AND (X - 1) * (X - 25) < 0 THEN GOTO 1490
1470 IF K = 0 THEN GOTO 800
1480 GOTO 580
1490 IF BR$( INT (X), INT (Y)) = " " OR BR$( INT (X), INT (Y)) = "#" THEN VTAB 1 + INT (Y): HTAB 4 + INT (X): INVERSE : HCOLOR= 6: PRINT " ": NORMAL : GOTO 1450
1500 FLASH : HCOLOR= 6: VTAB 1 + INT (Y): HTAB 4 + INT (X): PRINT BR$( INT (X), INT (Y)): NORMAL : IF BR$( INT (X), INT (Y)) = "*" THEN POKE 34,29: HOME : HCOLOR= 6: PRINT "ЗВЕЗДА ВЗОРВАНА": GOSUB 11000:S = S - 1:DR(D,F,3) = DR(D,F,3) - 1: GOSUB 1520: GOTO 1470
1510 GOTO 1530
1520 POKE 34,0: VTAB 1 + INT (Y): HTAB 4 + INT (X):BR$( INT (X), INT (Y)) = " ": PRINT " ": RETURN
1530 IF BR$( INT (X), INT (Y)) = "$" THEN POKE 34,29: HOME : HCOLOR= 6: PRINT "ПОЗДРАВЛЯЕМ! ВЫ ВЗОРВАЛИ СВОЮ   БАЗУ": GOSUB 11000:DR(D,F,2) = DR(D,F,2) - 1: GOSUB 1520: GOTO 1470
1540 POKE 34,29: HOME : HCOLOR= 6: PRINT "КЛИНГ УНИЧТОЖЕН": GOSUB 11000: HCOLOR= 2: GOSUB 1520: FOR I = 1 TO K: IF KL(I,1) = INT (X) AND KL(I,2) = INT (Y) THEN KL(I,3) = 0
1550 NEXT : GOTO 1300
1600 IF D(5) < 0 THEN POKE 34,29: HCOLOR= 6: HOME : PRINT D$(5);" ПОВРЕЖДЕН": FOR III = 1 TO 4000: NEXT : GOTO 800
1610 POKE 34,0: HOME : HCOLOR= 3: HTAB 10: PRINT D$(5): PRINT : PRINT : HCOLOR= 6: PRINT "ЗВЕЗДНОЕ ВРЕМЯ - ";T: PRINT "ОСТАЛОСЬ - ";T0 + 40 - T: PRINT : PRINT "ЭНЕРГИЯ - ";E: PRINT : PRINT "ЛАЗЕРНЫЕ ИМПУЛЬСЫ - ";P: PRINT :AMBA = 0
1620 N = 0: FOR I = 1 TO 5: IF D(I) > = 0 THEN GOTO 1640
1630 PRINT D$(I): HTAB 10: PRINT "ПОВРЕЖДЕН ДО ";T + ABS (D(I)):N = 1: PRINT
1640 NEXT : IF N > 0 THEN GOTO 1090
1650 PRINT "ВСЕ ИСПРАВНО": PRINT : GOTO 1090
1800 POKE 34,0: HOME : VTAB 10: HCOLOR= 3: PRINT "ВЫ БЕЖАЛИ С ПОЛЯ БОЯ": GOSUB 890: END
5590 DATA 125,18 ,140,6 ,148,6 ,125,6 ,93,6 ,83,6 ,74,24 ,93,24 ,111,18 ,99,6 ,93,6 ,99,6 ,93,6 ,111,6 ,125,24 ,148,24
6000 DATA 125,18 ,140,6 ,148,6 ,125,6 ,93,6 ,83,6 ,74,24 ,93,12 ,99,6 ,93,6 ,83,12 ,83,12 ,93,12 ,99,12 ,93,12
10000 DATA 187,24 ,187,18 ,187,6 ,187,24 ,157,18 ,167, 5,157,2 ,167,18 ,187,6 ,187,18 ,187,6 ,187,24 ,1,12 ,187,24 ,187,18 ,187,6 ,187,24 ,157,18 ,167,5 ,157,2 ,167,18 ,187,6 ,187,18 ,187,6 ,187,24 ,1,12 ,93,18 ,105,4 ,93,1 ,105,1
10010 DATA 118,18
10020 DATA 125,6 ,125,24 ,157,24 ,93,18 ,105,4 ,93,1 ,105,1 ,118,18 ,125,6 ,125,24 ,157,24 , 187,24 ,187,18 ,187,6 ,187,24 ,157,18 ,167, 5,157,2 ,167,18 ,187,6 ,187,18 ,187,6 ,187,24
10040 FOR IG = 1 TO 54: READ PA,LA
10050 POKE 768,PA: POKE 769,LA: CALL 770: NEXT : RETURN
10055 FOR IG = 1 TO 31: READ PA,LA
10060 POKE 768,PA: POKE 769,LA: CALL 770: NEXT : RETURN
10070 LLL = 40: FOR IG = 1 TO 2: IF LLL = 80 THEN LLL = 40:LLK = 80:SSS = 1: GOTO 10090
10080 LLL = 80:LLK = 40:SSS = - 1
10090 FOR LKL = LLL TO LLK STEP SSS: POKE 768,LKL: POKE 769,1: CALL 770: NEXT : NEXT : RETURN
11000 LL = 80:DLL = - 30: FOR QQQ = 1 TO 10:DLL = - DLL:LL = LL + DLL: POKE 768,LL: POKE 769,10: CALL 770: NEXT : RETURN
24000 DATA 187,4 ,187,4 ,187,4,235,28,1,8 ,210,4 ,210,4 ,210,4 ,249,28
24015 FOR IG = 1 TO 54: READ PP,LL: NEXT
24017 FOR IIG = 1 TO 9: READ PP,LL: POKE 768,PP: POKE 769,LL: CALL 770: NEXT
24020 RETURN
24100 DATA 140,4,166,19,166,4,157,4,140,4,83,8,83,8,105,17,140,4,166,19,166,4,157,4,166,4,140,8,140,8,157,17
24110 DATA 157,4,187,17,125,4,111,4,125,4,105,4,140,17,140,4,157,4,166,4,187,4,125,8,210,4,222,4,140,8,140,4,210,20
24115 FOR IG = 1 TO 63: READ PP,LL: NEXT
24120 FOR IIG = 1 TO 33: READ PP,LL: POKE 768,PP: POKE 769,LL: CALL 770: NEXT
24130 RETURN
