
MostrarEnLedDisplay PROC
    MOV DigitosLed,0
    MOV DigitosLed+1,0
    MOV DigitosLed+2,0
    MOV DigitosLed+3,0
LedMillares:
    CMP AX,1000
    JC LedCentenas
    SUB AX,1000
    ADD DigitosLed,1
    JMP LedMillares
LedCentenas:
    CMP AX,100
    JC LedDecenas
    SUB AX,100
    ADD DigitosLed+1,1
    JMP LedCentenas
LedDecenas:
    CMP AX,10
    JC LedUnidades
    SUB AX,10
    ADD DigitosLed+2,1
    JMP LedDecenas
LedUnidades:
    ADD DigitosLed+3,AL
    MOV DX,PuertoLedDisplay
    MOV SI,0
LedSiguienteDigito:
    MOV BL,DigitosLed[SI]
    MOV BH,0
    MOV AL,SegmentosLed[BX]
    OUT DX,AL
    ADD DX,1
    ADD SI,1
    CMP SI,4
    JNE LedSiguienteDigito
    RET
MostrarEnLedDisplay ENDP
