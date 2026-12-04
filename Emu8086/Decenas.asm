
SepararDecenas PROC
    MOV AH,0
DecenasCiclo:
    CMP AL,10
    JC DecenasFin
    SUB AL,10
    ADD AH,1
    JMP DecenasCiclo
DecenasFin:
    RET
SepararDecenas ENDP
