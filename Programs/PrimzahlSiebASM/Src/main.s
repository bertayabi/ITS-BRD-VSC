        EXTERN initITSboard
		AREA MyData, DATA, READWRITE, ALIGN=2
ergebnis SPACE 336
feld     SPACE 1001

        AREA |.text|, CODE, READONLY, ALIGN=3
        EXPORT main
main    PROC
        bl initITSboard


for_01				;feld vorbereiten bzw 1 setzen
					mov r1,#2		      ;i feldindex
					mov r0,#1000
					ldr r2,=feld
					mov r3,#1

until_01
					cmp r1,r0             ; bis i > 1000
					bhi enddo_01
do_01
					strb r3,[r2,r1]       ;r3 (1) an adresse r2+r1 speichcern
step_01
					add r1,#1
					b	until_01          ;nächsten i
enddo_01


for_02              ;kandidaten p prüfen
					mov r1,#2			  ;p
					mov r5,#0
until_02
					mul r4,r1,r1		  ;r4 = p*p startwert m
					cmp r4,r0             ; =< 1000 
					bhi enddo_02
do_02
if_01
					ldrb r7,[r2,r1]       ;feld[p] lesen
					cmp r3,r7
					bne endif_01          ;wenn gestrichen zum nächsten p
then_01
for_03      ;vielfache raus
					mov r6,r4			  ;m
until_03
					cmp r6,r0
					bhi enddo_03          ;m <= 1000
do_03
					strb r5,[r2,r6]       ;feld[p] = 0
step_03
					add r6,r1             ;m += p
					b	until_03
enddo_03

endif_01
step_02
					add r1,#1             ;p++
					b   until_02
enddo_02


for_04              ;übrigen primzahlen ins ergebnisfeld
					mov r1,#2		      ;i
					mov r6,#0		      ;byte offset
					ldr r5,=ergebnis
until_04
					cmp r1,r0             ;<= 1000
					bhi enddo_04
do_04
if_02
					ldrb r7,[r2,r1]       ; feld[i]
					cmp r3,r7
					bne endif_02
then_02
					strh r1,[r5,r6]       ;primzahl i wird am offset ins erg geschr
					add	r6,#2
endif_02
step_04
					add r1,#1
					b until_04
enddo_04
                    mov  r1,#2
                    udiv r6,r6,r1       ; r6 = r6 / 2

forever B    forever
        ENDP
        ALIGN
        END
