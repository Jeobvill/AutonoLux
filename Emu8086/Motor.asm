
GirarPersianas PROC
MotorSiguientePaso:
    CMP DireccionMotor,0
    JNE MotorHaciaAtras
    ADD PosicionPaso,1
    CMP PosicionPaso,4
    JNE MotorEscribirPaso
    MOV PosicionPaso,0
    JMP MotorEscribirPaso
MotorHaciaAtras:
    CMP PosicionPaso,0
    JNE MotorRestarPaso
    MOV PosicionPaso,4
MotorRestarPaso:
    SUB PosicionPaso,1
MotorEscribirPaso:
    MOV BL,PosicionPaso
    MOV BH,0
    MOV AL,SecuenciaMotor[BX]
    MOV DX,7
    OUT DX,AL
    CALL EsperarMotor
    SUB CX,1
    CMP CX,0
    JNE MotorSiguientePaso
    RET
GirarPersianas ENDP

EsperarMotor PROC
    MOV SI,RetardoMotor
MotorEsperarVuelta:
    SUB SI,1
    CMP SI,0
    JNE MotorEsperarVuelta
    RET
EsperarMotor ENDP
