
CopiarTexto PROC
    MOV AL,[SI]
    MOV [DI],AL
    ADD SI,1
    ADD DI,1
    SUB CX,1
    CMP CX,0
    JNE CopiarTexto
    RET
CopiarTexto ENDP
