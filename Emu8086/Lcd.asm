
LimpiarLcd PROC
    MOV DX,2040h
    MOV CX,48
LcdLimpiarSiguiente:
    MOV AL,' '
    OUT DX,AL
    ADD DX,1
    SUB CX,1
    CMP CX,0
    JNE LcdLimpiarSiguiente
    RET
LimpiarLcd ENDP

EscribirLcd PROC
LcdSiguienteLetra:
    MOV AL,[SI]
    CMP AL,0
    JE LcdFinTexto
    OUT DX,AL
    ADD DX,1
    ADD SI,1
    JMP LcdSiguienteLetra
LcdFinTexto:
    RET
EscribirLcd ENDP
