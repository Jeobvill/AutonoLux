
Dividir PROC
    MOV DX,0
    CMP BX,0
    JE DividirFin
DividirCiclo:
    CMP AX,BX
    JC DividirResto
    SUB AX,BX
    ADD DX,1
    JMP DividirCiclo
DividirResto:
    MOV ResiduoDiv,AX
    MOV AX,DX
    MOV DX,ResiduoDiv
    RET
DividirFin:
    MOV AX,0
    RET
Dividir ENDP
