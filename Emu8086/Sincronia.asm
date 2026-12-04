
EsperarTecla PROC
    MOV AH,0
    INT 1Ah
    MOV BX,DX
EsperarCiclo:
    MOV AH,1
    INT 16H
    JNE EsperarHayTecla
    MOV AH,0
    INT 1Ah
    SUB DX,BX
    CMP DX,54
    JC EsperarCiclo
    MOV AL,0
    RET
EsperarHayTecla:
    RASTREO
    RET
EsperarTecla ENDP
