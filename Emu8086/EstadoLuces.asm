
CargarEstadoLuces PROC
    MOV BP,0
EstadoZonaSiguiente:
    MOV AX,30
    MUL BP
    LEA DI,BufferIlum
    ADD DI,AX
    LEA SI,PlantillaLuz
    MOV CX,30
    CALL CopiarTexto
    MOV AX,30
    MUL BP
    MOV SI,AX
    MOV AX,BP
    ADD AL,'1'
    MOV BufferIlum[SI+5],AL
    MOV BX,BP
    ADD BX,BX
    MOV DI,OffsetsPersonas[BX]
    MOV AL,BufferMapa[DI+2]
    CMP AL,'1'
    JC EstadoSinLuz
    CMP AL,':'
    JNC EstadoSinLuz
    MOV BufferIlum[SI+18],'1'
EstadoSinLuz:
    ADD BP,1
    CMP BP,6
    JNE EstadoZonaSiguiente
    MOV BytesLog,0
    ABRIR_ARCHIVO RutaIluminacion,0
    JC FinEstadoLuces
    LEER_ARCHIVO 1800,BufferLogIlum,ID
    MOV BytesLog,0
    JC EstadoCerrarLog
    MOV BytesLog,AX
EstadoCerrarLog:
    CERRAR_ARCHIVO ID
    MOV PosLog,0
EstadoRegistroSiguiente:
    MOV AX,PosLog
    ADD AX,30
    CMP AX,BytesLog
    JC EstadoRegistroLeer
    JE EstadoRegistroLeer
    JMP FinEstadoLuces
EstadoRegistroLeer:
    MOV SI,PosLog
    MOV BL,BufferLogIlum[SI+5]
    SUB BL,'1'
    CMP BL,6
    JNC EstadoRegistroListo
    MOV BH,0
    MOV AX,30
    MUL BX
    LEA DI,BufferIlum
    ADD DI,AX
    LEA SI,BufferLogIlum
    ADD SI,PosLog
    MOV CX,30
    CALL CopiarTexto
EstadoRegistroListo:
    ADD PosLog,30
    JMP EstadoRegistroSiguiente
FinEstadoLuces:
    RET
CargarEstadoLuces ENDP
