;*********************************************************
; VELIZ PARTIDA DANIEL
; Guardar como: Monitor.asm
; Pantalla: Monitor de zonas (Thermometer y Traffic_Lights). Lee zonas.txt, visitantes.txt,
; mapa.txt, iluminacion.txt y config.txt. Escribe ocupada.txt y temperatura.txt.
; Si hay alerta de temperatura, la agrega a bitacora.txt.
; Programa independiente: se compila a Monitor.exe (emu8086).
; Necesita Biblioteca.txt en la misma carpeta.
; Teclas en MAYUSCULAS.
;*********************************************************
#start=thermometer.exe#
#start=Traffic_Lights.exe#

INCLUDE Biblioteca.txt

.MODEL SMALL
.STACK 100H

.DATA
    ID                DW ?
    RutaRaiz          DB "C:\AutonoLux",0
    RutaDaniel        DB "C:\AutonoLux\Daniel",0
    RutaZonas         DB "C:\AutonoLux\Daniel\zonas.txt",0
    RutaBitacora      DB "C:\AutonoLux\Daniel\bitacora.txt",0
    RutaOcupada       DB "C:\AutonoLux\Daniel\ocupada.txt",0
    RutaTemperatura   DB "C:\AutonoLux\Daniel\temperatura.txt",0
    RutaVisitantes    DB "C:\AutonoLux\Jesus\visitantes.txt",0
    RutaMapa          DB "C:\AutonoLux\Jesus\mapa.txt",0
    RutaIluminacion   DB "C:\AutonoLux\Jesus\iluminacion.txt",0
    RutaConfiguracion DB "C:\AutonoLux\Sergio\config.txt",0

SalaPersonas      DW 0
Aforo             DW 60
PersonasZona      DW 6 DUP(0)
LuzZona           DB 6 DUP(0)
EnZonas           DW 0
ZonasOcupadas     DW 0
OffsetsPersonas   DW 872,896,920,1262,1286,1310
Temperatura       DB 0
AlertaTemp        DB 0
AlertaRegistrada  DB 0
ModoPrueba        DB 0
SegAnterior       DB 0
AhoraHora         DB 0
AhoraMinuto       DB 0
CambioOcupada     DB 0
BytesLeidos       DW 0
MinutosInicio     DW 0
MinutosTemp       DW 0
TextoSala         DB "000"
TextoNum3         DB "000"
BufferVisita      DB 58 DUP(?)
BufferMapa        DB 1872 DUP(0)
BufferIlum        DB 180 DUP(0)
BufferConfig      DB 256 DUP(0)
BufferOcupada     DB 42 DUP(0)
BufferBitacora    DB 1872 DUP(?)
BufferMonitor     DB 1872 DUP(?)

PlantillaOcupada  DB "--:--",13,10,"--:--",13,10,"--:--",13,10,"--:--",13,10,"--:--",13,10,"--:--",13,10
RegistroTemp      DB "Temperatura: 000 C",13,10

TextoOcupada          DB "OCUPADA"
TextoLibre            DB "LIBRE  "
TextoLuzOn            DB "ON "
TextoLuzOff           DB "OFF"
TextoSinTiempo        DB "--     "
TextoSemaforoVerde    DB "VERDE   "
TextoSemaforoAmarillo DB "AMARILLO"
TextoSemaforoRojo     DB "ROJO    "
TextoTermometroNormal DB "NORMAL "
TextoTermometroAlerta DB "ALERTA "
MensajeErrorArchivo DB "No se pudo abrir el archivo. Pulse una tecla.$"

MotivoVerde       DB "Entrada libre: hay lugar y la temperatura es normal.                  "
MotivoAmarillo    DB "Entrada con cuidado: la sala pasa del 50 % del aforo.                 "
MotivoRojoAforo   DB "Entrada cerrada: la sala llego al 80 % del aforo.                     "
MotivoRojoTemp    DB "Entrada cerrada: alerta de temperatura alta en la sala.               "
TeclasNormal      DB "| [R] Refrescar   [A] Probar alerta (calentador)   [ESC] Volver            |"
TeclasPrueba      DB "| [R] Refrescar   [A] Fin de la prueba (calentador)   [ESC] Volver         |"

TextoRegistroAlerta DB "| 00:00  -- Termometro          Alerta: temperatura alta        AUTO       |",13,10

TextoMonitor      DB "+==========================================================================+",13,10
                  DB "|             _   _   _ _____ ___  _   _  ___  _    _   ___  __            |",13,10
                  DB "|               / \ | | | |_   _/ _ \| \ | |/ _ \| |  | | | \ \/ /         |",13,10
                  DB "|              / _ \| | | | | || | | |  \| | | | | |  | | | |\  /          |",13,10
                  DB "|             / ___ \ |_| | | || |_| | |\  | |_| | |__| |_| |/  \          |",13,10
                  DB "|            /_/   \_\___/  |_| \___/|_| \_|\___/|_____\___//_/\_\         |",13,10
                  DB "+==========================================================================+",13,10
                  DB "| MONITOR DE ZONAS                          Actualiza con [R]              |",13,10
                  DB "|--------------------------------------------------------------------------|",13,10
                  DB "| ZONA                  ESTADO      PERSONAS   LUZ    TIEMPO OCUPADA       |",13,10
                  DB "| 1 Recepcion           LIBRE           0      OFF    --                   |",13,10
                  DB "| 2 Lectura Silenciosa  LIBRE           0      OFF    --                   |",13,10
                  DB "| 3 Sala de Computo     LIBRE           0      OFF    --                   |",13,10
                  DB "| 4 Hemeroteca          LIBRE           0      OFF    --                   |",13,10
                  DB "| 5 Estantes A-F        LIBRE           0      OFF    --                   |",13,10
                  DB "| 6 Sala de Grupos      LIBRE           0      OFF    --                   |",13,10
                  DB "|--------------------------------------------------------------------------|",13,10
                  DB "| Zonas ocupadas: _ de 6        Personas en zonas: ___       Aforo: ___%   |",13,10
                  DB "| En sala (contador): ___ / ___        Semaforo de entrada: ________       |",13,10
                  DB "| Temperatura ambiente: ___ C         Estado del termometro: _______       |",13,10
                  DB "|                                                                          |",13,10
                  DB "| [R] Refrescar      [ESC] Volver                                          |",13,10
                  DB "| Traffic_Lights: aforo en la entrada     Thermometer: temp. ambiente      |",13,10
                  DB "+==========================================================================+",13,10

.CODE
Inicio:
    MOV AX,@DATA
    MOV DS,AX
    MOV ES,AX
    CREAR_CARPETA RutaRaiz
    CREAR_CARPETA RutaDaniel
    CALL ControlMonitor
Fin:
    MOV AX,4C00H
    INT 21H

;==================== MONITOR DE ZONAS ====================

ControlMonitor PROC
    ABRIR_ARCHIVO RutaZonas,0
    JC MonitorNoExiste
    JMP MonitorAbierto
MonitorNoExiste:
    CALL CrearMonitorInicial
    ABRIR_ARCHIVO RutaZonas,0
    JC ErrorAlLeerMonitor
MonitorAbierto:
    LEER_ARCHIVO 1872,BufferMonitor,ID
    JC ErrorAlLeerMonitor
    CERRAR_ARCHIVO ID
    MOV AH,2Ch
    INT 21H
    MOV SegAnterior,DH
    CALL DibujarMonitor
    CALL PintarDatosEnVivo
MonitorEsperar:
    CALL RegularTermometro
    MOV AH,1
    INT 16H
    JNZ MonitorHayTecla
    MOV AH,2Ch
    INT 21H
    CMP DH,SegAnterior
    JE MonitorEsperar
    MOV SegAnterior,DH
    CALL PintarDatosEnVivo
    JMP MonitorEsperar
MonitorHayTecla:
    MOV AH,0
    INT 16H
    CMP AL,27
    JE MonitorSalir
    CMP AL,'R'
    JE MonitorRefrescar
    CMP AL,'A'
    JE MonitorPrueba
    JMP MonitorEsperar
MonitorPrueba:
    XOR ModoPrueba,1
MonitorRefrescar:
    CALL DibujarMonitor
    CALL PintarDatosEnVivo
    JMP MonitorEsperar
MonitorSalir:
    MOV AL,0
    MOV DX,127
    OUT DX,AL
    RET
ErrorAlLeerMonitor:
    CURSOR 22,3,0
    IMP_SINCOLOR MensajeErrorArchivo
    RASTREO
    RET
ControlMonitor ENDP

CrearMonitorInicial PROC
    CREAR_ARCHIVO RutaZonas,32
    MOV ID,AX
    ESCRIBIR_ARCHIVO ID,1872,TextoMonitor
    CERRAR_ARCHIVO ID
    RET
CrearMonitorInicial ENDP

DibujarMonitor PROC
    SCROLL_ARRIBA 0,0,0,24,79,1Fh
    IMPCAD_COLOR BufferMonitor,76,0,0,0,0,1Bh
    IMPCAD_COLOR BufferMonitor+78,76,1,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+156,76,2,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+234,76,3,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+312,76,4,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+390,76,5,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+468,76,6,0,0,0,1Bh
    IMPCAD_COLOR BufferMonitor+546,76,7,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+624,76,8,0,0,0,17h
    IMPCAD_COLOR BufferMonitor+702,76,9,0,0,0,1Eh
    IMPCAD_COLOR BufferMonitor+780,76,10,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+858,76,11,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+936,76,12,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1014,76,13,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1092,76,14,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1170,76,15,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1248,76,16,0,0,0,17h
    IMPCAD_COLOR BufferMonitor+1326,76,17,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1404,76,18,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1482,76,19,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1560,76,20,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1716,76,22,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1794,76,23,0,0,0,1Bh
    CMP ModoPrueba,1
    JE DibujarTeclasPrueba
    IMPCAD_COLOR TeclasNormal,76,21,0,0,0,1Eh
    RET
DibujarTeclasPrueba:
    IMPCAD_COLOR TeclasPrueba,76,21,0,0,0,1Ch
    RET
DibujarMonitor ENDP

PintarDatosEnVivo PROC
    CALL LeerConfiguracion
    CALL LeerPersonasEnSala
    CALL LeerMapa
    CALL LeerLuces
    CALL ActualizarOcupacion
    CALL ConstruirFilas
    CALL RegularTermometro
    CALL ActualizarSemaforo
    IMPCAD_COLOR BufferMonitor+780,76,10,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+858,76,11,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+936,76,12,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1014,76,13,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1092,76,14,0,0,0,1Fh
    IMPCAD_COLOR BufferMonitor+1170,76,15,0,0,0,1Fh
    MOV AX,ZonasOcupadas
    LEA DI,TextoNum3
    MOV CX,3
    CALL PonerNum
    IMPCAD_COLOR TextoNum3+2,1,17,18,0,0,1Fh
    MOV AX,EnZonas
    LEA DI,TextoNum3
    MOV CX,3
    CALL PonerNum
    IMPCAD_COLOR TextoNum3,3,17,51,0,0,1Fh
    MOV AX,SalaPersonas
    MOV BX,100
    MUL BX
    MOV BX,Aforo
    DIV BX
    LEA DI,TextoNum3
    MOV CX,3
    CALL PonerNum
    IMPCAD_COLOR TextoNum3,3,17,68,0,0,1Fh
    MOV AX,SalaPersonas
    LEA DI,TextoNum3
    MOV CX,3
    CALL PonerNum
    IMPCAD_COLOR TextoNum3,3,18,22,0,0,1Fh
    MOV AX,Aforo
    LEA DI,TextoNum3
    MOV CX,3
    CALL PonerNum
    IMPCAD_COLOR TextoNum3,3,18,28,0,0,1Fh
    CALL PintarTermometro
    RET
PintarDatosEnVivo ENDP

;==================== DATOS REALES ====================

LeerConfiguracion PROC
    ABRIR_ARCHIVO RutaConfiguracion,0
    JC FinLeerConfiguracion
    LEER_ARCHIVO 255,BufferConfig,ID
    CERRAR_ARCHIVO ID
    MOV AL,'2'
    CALL BuscarOpcion
    JC FinLeerConfiguracion
    CALL LeerNumeroConfig
    CMP AX,0
    JE FinLeerConfiguracion
    MOV Aforo,AX
FinLeerConfiguracion:
    RET
LeerConfiguracion ENDP

BuscarOpcion PROC
    MOV SI,0
BuscarSiguiente:
    CMP SI,240
    JNC OpcionNoEsta
    CMP BufferConfig[SI],'O'
    JNE AvanzarBusqueda
    CMP BufferConfig[SI+7],AL
    JNE AvanzarBusqueda
    ADD SI,10
    CLC
    RET
AvanzarBusqueda:
    ADD SI,1
    JMP BuscarSiguiente
OpcionNoEsta:
    STC
    RET
BuscarOpcion ENDP

LeerNumeroConfig PROC
    XOR AX,AX
NumeroSiguiente:
    MOV BL,BufferConfig[SI]
    CMP BL,'0'
    JC FinNumeroConfig
    CMP BL,':'
    JNC FinNumeroConfig
    MOV DX,10
    MUL DX
    SUB BL,'0'
    MOV BH,0
    ADD AX,BX
    ADD SI,1
    JMP NumeroSiguiente
FinNumeroConfig:
    RET
LeerNumeroConfig ENDP

LeerPersonasEnSala PROC
    MOV TextoSala,'0'
    MOV TextoSala+1,'0'
    MOV TextoSala+2,'0'
    ABRIR_ARCHIVO RutaVisitantes,0
    JC FinLeerPersonas
LeerSiguienteRegistroVisita:
    LEER_ARCHIVO 58,BufferVisita,ID
    JC TerminarLecturaVisitas
    CMP AX,58
    JC TerminarLecturaVisitas
    MOV AL,BufferVisita+19
    MOV TextoSala,AL
    MOV AL,BufferVisita+20
    MOV TextoSala+1,AL
    MOV AL,BufferVisita+21
    MOV TextoSala+2,AL
    JMP LeerSiguienteRegistroVisita
TerminarLecturaVisitas:
    CERRAR_ARCHIVO ID
FinLeerPersonas:
    LEA DI,TextoSala
    MOV CX,3
    CALL ParseDigitos
    MOV SalaPersonas,AX
    RET
LeerPersonasEnSala ENDP

LeerMapa PROC
    MOV BP,0
LimpiarZonaMapa:
    MOV BX,BP
    ADD BX,BX
    MOV PersonasZona[BX],0
    ADD BP,1
    CMP BP,6
    JNE LimpiarZonaMapa
    ABRIR_ARCHIVO RutaMapa,0
    JC FinLeerMapa
    LEER_ARCHIVO 1872,BufferMapa,ID
    CERRAR_ARCHIVO ID
    MOV BP,0
ZonaMapaSiguiente:
    MOV BX,BP
    ADD BX,BX
    MOV DI,OFFSET BufferMapa
    ADD DI,OffsetsPersonas[BX]
    MOV CX,3
    CALL ParseDigitos
    MOV BX,BP
    ADD BX,BX
    MOV PersonasZona[BX],AX
    ADD BP,1
    CMP BP,6
    JNE ZonaMapaSiguiente
FinLeerMapa:
    RET
LeerMapa ENDP

LeerLuces PROC
    MOV BP,0
ApagarLuzZona:
    MOV BX,BP
    MOV LuzZona[BX],0
    ADD BP,1
    CMP BP,6
    JNE ApagarLuzZona
    ABRIR_ARCHIVO RutaIluminacion,0
    JC FinLeerLuces
    LEER_ARCHIVO 180,BufferIlum,ID
    CERRAR_ARCHIVO ID
    MOV BP,0
LuzZonaSiguiente:
    MOV AX,30
    MUL BP
    MOV SI,AX
    CMP BufferIlum[SI+18],'1'
    JNE LuzZonaApagada
    MOV BX,BP
    MOV LuzZona[BX],1
LuzZonaApagada:
    ADD BP,1
    CMP BP,6
    JNE LuzZonaSiguiente
FinLeerLuces:
    RET
LeerLuces ENDP

ParseDigitos PROC
    XOR AX,AX
ParseSiguiente:
    CMP CX,0
    JE FinParse
    MOV BL,[DI]
    CMP BL,'0'
    JC ParseSalta
    CMP BL,':'
    JNC ParseSalta
    MOV DX,10
    MUL DX
    SUB BL,'0'
    MOV BH,0
    ADD AX,BX
ParseSalta:
    ADD DI,1
    SUB CX,1
    JMP ParseSiguiente
FinParse:
    RET
ParseDigitos ENDP

PonerNum PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    PUSH BP
    MOV BP,CX
    MOV SI,DI
    ADD DI,CX
    SUB DI,1
    MOV BX,10
NumSiguiente:
    XOR DX,DX
    DIV BX
    ADD DL,'0'
    MOV [DI],DL
    SUB DI,1
    SUB CX,1
    CMP CX,0
    JNE NumSiguiente
    MOV CX,BP
    SUB CX,1
NumBlanco:
    CMP BYTE PTR [SI],'0'
    JNE FinNum
    MOV BYTE PTR [SI],' '
    ADD SI,1
    SUB CX,1
    CMP CX,0
    JNE NumBlanco
FinNum:
    POP BP
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PonerNum ENDP

;==================== TIEMPO OCUPADA (ocupada.txt) ====================

ActualizarOcupacion PROC
    MOV AH,2Ch
    INT 21H
    MOV AhoraHora,CH
    MOV AhoraMinuto,CL
    MOV CambioOcupada,0
    MOV BytesLeidos,0
    ABRIR_ARCHIVO RutaOcupada,0
    JC OcupadaPlantilla
    LEER_ARCHIVO 42,BufferOcupada,ID
    MOV BytesLeidos,AX
    CERRAR_ARCHIVO ID
    CMP BytesLeidos,42
    JNC OcupadaProcesar
OcupadaPlantilla:
    LEA SI,PlantillaOcupada
    LEA DI,BufferOcupada
    MOV CX,42
    CLD
    REP MOVSB
    MOV CambioOcupada,1
OcupadaProcesar:
    MOV BP,0
OcupadaSiguiente:
    MOV AX,7
    MUL BP
    LEA DI,BufferOcupada
    ADD DI,AX
    MOV BX,BP
    ADD BX,BX
    CMP PersonasZona[BX],0
    JE OcupadaZonaLibre
    CMP BYTE PTR [DI],'-'
    JNE OcupadaSigue
    CALL HoraEnTexto
    MOV CambioOcupada,1
    JMP OcupadaSigue
OcupadaZonaLibre:
    CMP BYTE PTR [DI],'-'
    JE OcupadaSigue
    MOV BYTE PTR [DI],'-'
    MOV BYTE PTR [DI+1],'-'
    MOV BYTE PTR [DI+2],':'
    MOV BYTE PTR [DI+3],'-'
    MOV BYTE PTR [DI+4],'-'
    MOV CambioOcupada,1
OcupadaSigue:
    ADD BP,1
    CMP BP,6
    JNE OcupadaSiguiente
    CMP CambioOcupada,0
    JE FinOcupacion
    CREAR_ARCHIVO RutaOcupada,32
    MOV ID,AX
    ESCRIBIR_ARCHIVO ID,42,BufferOcupada
    CERRAR_ARCHIVO ID
FinOcupacion:
    RET
ActualizarOcupacion ENDP

MinutosOcupada PROC
    PUSH DI
    MOV DI,SI
    MOV CX,2
    CALL ParseDigitos
    MOV BX,60
    MUL BX
    MOV MinutosInicio,AX
    ADD DI,1
    MOV CX,2
    CALL ParseDigitos
    ADD AX,MinutosInicio
    MOV MinutosInicio,AX
    MOV AL,AhoraHora
    MOV AH,0
    MOV BX,60
    MUL BX
    MOV BL,AhoraMinuto
    MOV BH,0
    ADD AX,BX
    SUB AX,MinutosInicio
    JNC FinMinutosOcupada
    ADD AX,1440
FinMinutosOcupada:
    POP DI
    RET
MinutosOcupada ENDP

;==================== RENGLONES DE ZONA ====================

ConstruirFilas PROC
    MOV ZonasOcupadas,0
    MOV EnZonas,0
    MOV BP,0
FilaMonitorSiguiente:
    MOV AX,78
    MUL BP
    MOV DI,OFFSET BufferMonitor+780
    ADD DI,AX
    MOV BX,BP
    ADD BX,BX
    MOV AX,PersonasZona[BX]
    ADD EnZonas,AX
    PUSH DI
    ADD DI,24
    LEA SI,TextoLibre
    CMP AX,0
    JE FilaEstadoListo
    ADD ZonasOcupadas,1
    LEA SI,TextoOcupada
FilaEstadoListo:
    MOV CX,7
    CLD
    REP MOVSB
    POP DI
    MOV BX,BP
    ADD BX,BX
    MOV AX,PersonasZona[BX]
    PUSH DI
    ADD DI,38
    MOV CX,3
    CALL PonerNum
    POP DI
    PUSH DI
    ADD DI,47
    LEA SI,TextoLuzOff
    MOV BX,BP
    CMP LuzZona[BX],0
    JE FilaLuzListo
    LEA SI,TextoLuzOn
FilaLuzListo:
    MOV CX,3
    REP MOVSB
    POP DI
    PUSH DI
    ADD DI,54
    MOV BX,BP
    ADD BX,BX
    CMP PersonasZona[BX],0
    JNE FilaConTiempo
    LEA SI,TextoSinTiempo
    MOV CX,7
    REP MOVSB
    JMP FilaTiempoListo
FilaConTiempo:
    MOV AX,7
    MUL BP
    LEA SI,BufferOcupada
    ADD SI,AX
    CMP BYTE PTR [SI],'-'
    JE FilaTiempoCero
    CALL MinutosOcupada
    JMP FilaTiempoFormato
FilaTiempoCero:
    MOV AX,0
FilaTiempoFormato:
    MOV BX,60
    XOR DX,DX
    DIV BX
    MOV MinutosTemp,DX
    MOV CX,2
    CALL PonerNum
    MOV BYTE PTR [DI+2],'h'
    MOV BYTE PTR [DI+3],' '
    MOV BYTE PTR [DI+6],'m'
    ADD DI,4
    MOV AX,MinutosTemp
    MOV CX,2
    CALL PonerNum
    CMP BYTE PTR [DI],' '
    JNE FilaTiempoListo
    MOV BYTE PTR [DI],'0'
FilaTiempoListo:
    POP DI
    ADD BP,1
    CMP BP,6
    JE FinConstruirFilas
    JMP FilaMonitorSiguiente
FinConstruirFilas:
    RET
ConstruirFilas ENDP

;==================== TRAFFIC_LIGHTS (puerto 4, palabra) ====================

ActualizarSemaforo PROC
    CMP AlertaTemp,1
    JE SemaforoRojoTemperatura
    MOV AX,SalaPersonas
    MOV BX,100
    MUL BX
    MOV BX,Aforo
    DIV BX
    CMP AX,50
    JC SemaforoEnVerde
    CMP AX,80
    JC SemaforoEnAmarillo
    JMP SemaforoEnRojo
SemaforoRojoTemperatura:
    MOV DX,4
    MOV AX,0249h
    OUT DX,AX
    IMPCAD_COLOR TextoSemaforoRojo,8,18,60,0,0,1Ch
    IMPCAD_COLOR MotivoRojoTemp,70,20,3,0,0,1Ch
    RET
SemaforoEnRojo:
    MOV DX,4
    MOV AX,0249h
    OUT DX,AX
    IMPCAD_COLOR TextoSemaforoRojo,8,18,60,0,0,1Ch
    IMPCAD_COLOR MotivoRojoAforo,70,20,3,0,0,1Ch
    RET
SemaforoEnAmarillo:
    MOV DX,4
    MOV AX,0492h
    OUT DX,AX
    IMPCAD_COLOR TextoSemaforoAmarillo,8,18,60,0,0,1Eh
    IMPCAD_COLOR MotivoAmarillo,70,20,3,0,0,1Eh
    RET
SemaforoEnVerde:
    MOV DX,4
    MOV AX,0924h
    OUT DX,AX
    IMPCAD_COLOR TextoSemaforoVerde,8,18,60,0,0,1Ah
    IMPCAD_COLOR MotivoVerde,70,20,3,0,0,1Ah
    RET
ActualizarSemaforo ENDP

;==================== THERMOMETER (puertos 127 y 125) ====================

RegularTermometro PROC
    MOV DX,125
    IN AL,DX
    MOV Temperatura,AL
    MOV AlertaTemp,0
    CMP AL,35
    JC TemperaturaSinAlerta
    MOV AlertaTemp,1
TemperaturaSinAlerta:
    CMP ModoPrueba,1
    JE CalentadorEncender
    CMP AL,22
    JC CalentadorEncender
    CMP AL,24
    JC FinRegularTermometro
    MOV AL,0
    MOV DX,127
    OUT DX,AL
    RET
CalentadorEncender:
    MOV AL,1
    MOV DX,127
    OUT DX,AL
FinRegularTermometro:
    RET
RegularTermometro ENDP

PintarTermometro PROC
    MOV AL,Temperatura
    MOV AH,0
    LEA DI,TextoNum3
    MOV CX,3
    CALL PonerNum
    IMPCAD_COLOR TextoNum3,3,19,24,0,0,1Fh
    CMP AlertaTemp,1
    JE TermometroEnAlerta
    IMPCAD_COLOR TextoTermometroNormal,7,19,61,0,0,1Ah
    MOV AlertaRegistrada,0
    JMP GuardarTemperatura
TermometroEnAlerta:
    IMPCAD_COLOR TextoTermometroAlerta,7,19,61,0,0,1Ch
    CMP AlertaRegistrada,1
    JE GuardarTemperatura
    MOV AlertaRegistrada,1
    CALL RegistrarAlertaEnBitacora
GuardarTemperatura:
    MOV AL,Temperatura
    MOV AH,0
    LEA DI,RegistroTemp+13
    MOV CX,3
    CALL PonerNum
    CREAR_ARCHIVO RutaTemperatura,32
    JC FinPintarTermometro
    MOV ID,AX
    ESCRIBIR_ARCHIVO ID,20,RegistroTemp
    CERRAR_ARCHIVO ID
FinPintarTermometro:
    RET
PintarTermometro ENDP

RegistrarAlertaEnBitacora PROC
    ABRIR_ARCHIVO RutaBitacora,2
    JC AlertaCrearBitacora
    LEER_ARCHIVO 1872,BufferBitacora,ID
    JC FinRegistrarAlerta
    CMP AX,1872
    JC AlertaEscribirRegistro
    CERRAR_ARCHIVO ID
    RET
AlertaCrearBitacora:
    CREAR_ARCHIVO RutaBitacora,32
    MOV ID,AX
    JC FinRegistrarAlerta
AlertaEscribirRegistro:
    MOV DI,OFFSET TextoRegistroAlerta+2
    CALL HoraEnTexto
    ESCRIBIR_ARCHIVO ID,78,TextoRegistroAlerta
    CERRAR_ARCHIVO ID
FinRegistrarAlerta:
    RET
RegistrarAlertaEnBitacora ENDP

HoraEnTexto PROC
    MOV AH,2Ch
    INT 21H
    PUSH CX
    MOV AL,CH
    AAM
    ADD AX,3030H
    MOV [DI],AH
    MOV [DI+1],AL
    MOV BYTE PTR [DI+2],':'
    POP CX
    MOV AL,CL
    AAM
    ADD AX,3030H
    MOV [DI+3],AH
    MOV [DI+4],AL
    RET
HoraEnTexto ENDP

END Inicio
