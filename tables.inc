Dasm struc
OffsOfCode  dd ?
SizeOfCode  dd ?
OffsText    dd ?
SizeText    dd ?
Reserve dd ?
Dasm ends 
ProcCopTable struc
		dd offset COP
		dd offset COPW
		dd offset COPDW
		dd offset COPSW
		dd offset COPREG
		dd offset COPWREG
		dd offset COPSREGCOP
		dd ?
ProcCopTable ends  	
ProcTable struc
                dd offset NotCommand
                dd offset SizePref
                dd offset SegPref
                dd offset OneByteCop
                dd offset Specific
                dd offset FpuCommand
                dd offset TwoBytesCop
                dd offset OneByteCommand
ProcTable ends
UseTables STRUCT
FirstOffs   dd ?
SecondOffs  dd ?
NamesOffs   dd ?
UseTables ENDS
; �=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�
;Firsttable - the type of command:
;80h:one byte command
;40h:two bytes code of operation
;20h:FPU command
;10h:Specifc command
;08h:one byte Code of operation
;04h:pref cs:,ds:... and others,lock
;02h:pref modification of size adress and data
;01h:not command
;Exceptions:
;   for one byte command:
;       81h:size of operand (example cmpsb, cmpsw, cmpsd)
;       83h:need write the default register (example in al,12;in eax,12)
;       84h:size the operand (example popa,popad)
;   for one byte code of operation
;       09h:reverse the direction
;       0bh:need write the default register     
; �=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�=�

FirstTable struct
	db 08h	;0
	db 08h
	db 08h
	db 08h
	db 08h	;4
	db 08h
	db 08h
	db 08h     ;7
	db 08h
	db 08h
	db 08h
	db 08h	;0b
	db 0bh	;
	db 0bh
	db 40h	;0e
	db 40h
	db 08h
	db 08h
	db 08h     ;;12
	db 08h
	db 08h
	db 08h
	db 01h
	db 08h	;17
	db 08h
	db 08h
	db 08h
	db 08h
	db 0bh
	db 0bh
	db 08h
	db 08h     ;1f
	db 08h
	db 08h
	db 08h
	db 08h	;23
	db 0bh
	db 0bh
	db 04h
	db 80h     ;27
	db 08h
	db 08h
	db 08h
	db 08h
	db 0bh
	db 0bh
	db 04h	;2e
	db 80h
	db 08h
	db 08h
	db 08h
	db 08h	;33
	db 0bh
	db 0bh
	db 04h
	db 80h     ;37
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;3d
	db 04h
	db 80h
	db 08h     ;40
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
      db 08h  
	db 08h	;47
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
      db 08h        ;4f 
	db 08h	;50
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h     ;;55
	db 08h
	db 08h
	db 08h	;58
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h     ;5f
	db 84h	;60
	db 84h
	db 08h	;62
	db 08h
	db 04h	;64	
	db 04h
	db 02h
	db 02h
	db 08h
	db 09h	;69
	db 08h
	db 09h
	db 81h
	db 81h	;6d
	db 81h
	db 81h
	db 80h
	db 08h	;71
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;78
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 08h	;80
	db 08h
	db 08h
	db 08h
	db 08h	;84
	db 08h
	db 08h
	db 08h
	db 08h	;88
	db 08h
	db 08h
	db 08h     ;8b
	db 08h
	db 09h
	db 08h
	db 08h
	db 80h     ;90
	db 08h	;91
      db 08h

      db 08h

	db 08h
	db 08h
	db 08h
	db 08h	;97
	db 80h
	db 80h
	db 10h
	db 80h	;9b
	db 84h
	db 84h
	db 80h
	db 80h	;9f
	db 0bh
	db 0bh
	db 08h
	db 08h
	db 81h
	db 81h	;a5
	db 81h
	db 81h
	db 0bh
	db 0bh
	db 81h	;aa
	db 81h
	db 81h
	db 81h
	db 81h	;ae
	db 81h
	db 08h	;b0
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h     ;b6
	db 08h
	db 08h
	db 08h
	db 08h     ;ba
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;bf
	db 08h
	db 08h
	db 08h
	db 80h
	db 09h
	db 09h	;c5
	db 08h
	db 08h
	db 10h
	db 80h
	db 08h
	db 80h	;cb
	db 80h
	db 08h
	db 80h
	db 84h	;cf
	db 08h
	db 08h
	db 08h
	db 08h	;d3
	db 10h
	db 10h
	db 10h
	db 80h	;d7
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h     ;;dd
	db 01h
	db 01h	;df
	db 08h
	db 08h
	db 08h
	db 01h
	db 09h	;e4
	db 0bh
	db 0bh
	db 09h
	db 08h	;e8
	db 08h
	db 10h
	db 08h
	db 83h
	db 83h	;ed
	db 83h
	db 83h
	db 04h
	db 01h
	db 04h
	db 04h	;f3
	db 80h
	db 80h
	db 10h
	db 10h
	db 80h
	db 80h
	db 80h	;fa
	db 80h
	db 80h
	db 80h
	db 08h
	db 08h     ;ff

FirstTable ends
SecondTable struct
	db 42h	;0
	db 42h
	db 42h
	db 42h
	db 19h	;4
	db 39h
	db 06h
	db 06h     ;7
	db 42h
	db 42h
	db 42h
	db 42h	;0b
	db 39h
	db 39h
	db 00h	;0e
	db 00h
	db 42h
	db 42h
	db 42h     ;12
	db 42h
	db 19h     ;14
	db 39h
	db 06h
	db 06h	;17
	db 42h
	db 42h
	db 42h
	db 42h     ;1b
	db 19h
	db 39h
	db 06h
	db 06h     ;1f
	db 42h
	db 42h
	db 42h
	db 42h	;23
	db 39h
	db 39h
	db 31h
	db 31h   ;27
	db 42h
	db 42h
	db 42h     ;2a
	db 42h
	db 19h
	db 39h
	db 04h	;2e
	db 80h
	db 42h     ;30
	db 42h
	db 42h
	db 42h	;33
	db 19h
	db 39h
	db 04h
	db 80h     ;37
	db 42h
	db 42h
	db 42h
	db 42h
	db 19h
	db 39h	;3d
	db 04h
	db 80h
	db 04h     ;40
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
      db 04h  
	db 04h	;47
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
      db 04h        ;4f 
	db 04h	;50
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h     ;55
	db 04h
	db 04h

	db 04h	;58
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h     ;5f
	db 08h	;60
	db 80h
	db 40h	;62
	db 40h
	db 08h	;64	
	db 04h
	db 04h
	db 02h
	db 38h
	db 78h	;69
	db 18h
	db 58h
	db 08h
	db 08h	;6d
	db 01h
	db 01h
	db 18h
	db 18h	;71
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h 	;78
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 0bbh    ;80
	db 0bbh
	db 0bbh
	db 0bbh
	db 41h	;84
	db 41h
	db 42h
	db 42h
	db 42h	;88
	db 42h
	db 42h
	db 42h
	db 0c2h     ;8c
	db 40h
	db 0c2h
	db 80h
	db 00h     ;90
	db 04h	;91
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h	;97
	db 80h
	db 80h
	db 00h
	db 80h	;9b
	db 80h
	db 80h
	db 80h
	db 80h	;9f
	db 32h
	db 32h
	db 32h
	db 32h
	db 80h
	db 80h	;a5
	db 80h
	db 80h
	db 1ah
	db 3ah
	db 01h	;aa
	db 01h
	db 80h
	db 80h
	db 01h	;ae
	db 01h
	db 3dh	;b0
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3dh	;bf
	db 99h
	db 99h
	db 28h
	db 28h
	db 40h
	db 40h	;c5
	db 0b9h
	db 0b9h
	db 06h
	db 80h
	db 28h
	db 80h	;cb
	db 18h
	db 28h
	db 80h
	db 80h	;cf
	db 81h
	db 81h
	db 81h
	db 81h	;d3
	db 80h
	db 80h
	db 00h
	db 10h	;d7
	db 00h
	db 00h
	db 00h
	db 00h
	db 00h
	db 00h     ;;dd
	db 00h
	db 00h	;df
	db 18h
	db 18h
	db 18h
	db 00h
	db 19h	;e4
	db 19h
	db 19h
	db 19h
	db 38h	;e8
	db 38h
	db 00h     ;ea
	db 18h
	db 80h
	db 80h	;ed
	db 80h
	db 80h
	db 04h
	db 00h
	db 04h
	db 04h	;f3
	db 80h
	db 80h
	db 81h     ;f6
	db 81h
	db 80h
	db 80h
	db 80h	;fa
	db 80h
	db 80h
	db 80h
	db 81h
	db 81h     ;ff
SecondTable ends
FirstTable0fh struct
	db 08h	;0
	db 08h
	db 09h
	db 09h
	db 08h	;4
	db 08h
	db 80h
	db 00h     ;7
	db 80h
	db 80h
	db 08h
	db 80h	;0b
	db 01h	;
	db 01h
	db 01h	;0e
	db 08h
	db 08h
	db 08h
	db 08h     ;;12


	db 08h
	db 08h
	db 08h
	db 01h
	db 01h	;17
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 00h
	db 01h     ;1f
	db 10h
	db 10h
	db 10h
	db 10h	;23
	db 08h
	db 08h
	db 04h
	db 80h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 04h	;2e
	db 80h
	db 80h
	db 80h
	db 80h
	db 80h	;33
	db 08h
	db 08h
	db 04h
	db 80h     ;37
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;3d
	db 04h
	db 80h
	db 08h     ;40
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
      db 08h  
	db 08h	;47
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
      db 08h        ;4f 
	db 08h	;50
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h     ;;55
	db 01h
	db 01h
	db 08h	;58
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h     ;5f
	db 08h	;60
	db 80h
	db 08h	;62
	db 08h
	db 08h	;64	
	db 04h
	db 02h
	db 02h
	db 01h
	db 08h	;69
	db 08h
	db 08h
	db 08h
	db 08h	;6d
	db 08h
	db 80h
	db 80h
	db 08h	;71
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;78
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 01h
	db 08h	;80
	db 08h
	db 08h
	db 08h
	db 08h	;84
	db 08h
	db 08h
	db 08h
	db 08h	;88
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h     ;90
	db 08h	;91
      db 08h

      db 08h

	db 08h
	db 08h
	db 08h
	db 08h	;97
	db 08h
	db 08h
	db 08h
	db 08h	;9b
	db 08h
	db 08h
	db 08h
	db 08h	;9f
	db 08h
	db 08h
	db 80h
	db 08h
	db 08h
	db 08h	;a5
	db 80h
	db 80h
	db 08h
	db 08h
	db 08h	;aa
	db 08h
	db 08h
	db 08h
	db 00h	;ae
	db 09h
	db 08h	;b0
	db 08h
	db 09h
	db 08h
	db 09h
	db 09h     ;b5
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h     ;ba
	db 08h
	db 09h
	db 09h
	db 08h
	db 08h	;bf
	db 08h
	db 08h
	db 08h
	db 80h
	db 08h
	db 08h	;c5
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;cb
	db 08h
	db 08h
	db 08h
	db 08h	;cf
	db 08h
	db 08h
	db 08h
	db 08h	;d3
	db 80h
	db 80h
	db 00h
	db 80h	;d7
	db 01h
	db 01h
	db 01h


	db 01h
	db 01h
	db 01h     ;;dd
	db 01h
	db 01h	;df
	db 08h
	db 08h
	db 08h
	db 01h
	db 08h	;e4
	db 00h
	db 08h
	db 08h
	db 08h	;e8
	db 08h
	db 08h
	db 08h
	db 08h
	db 08h	;ed
	db 01h
	db 01h
	db 04h
	db 01h
	db 04h
	db 04h	;f3
	db 80h
	db 80h
	db 08h
	db 08h
	db 80h
	db 80h
	db 80h	;fa
	db 80h
	db 80h
	db 80h
	db 08h
	db 08h     ;ff
FirstTable0fh ends
SecondTable0fh struct
	db 80h	;0
	db 80h
	db 40h
	db 40h
	db 19h	;4
	db 39h
	db 00h
	db 00h     ;7
	db 00h
	db 42h
	db 42h
	db 42h	;0b
	db 18h
	db 18h
	db 00h	;0e
	db 00h
	db 42h
	db 42h
	db 42h     ;12
	db 42h
	db 19h     ;14
	db 39h
	db 00h
	db 00h	;17
	db 42h
	db 42h
	db 42h
	db 42h     ;1b
	db 19h
	db 39h
	db 00h
	db 00h     ;1f
	db 42h
	db 42h
	db 42h
	db 42h	;23
	db 39h
	db 39h
	db 31h
	db 31h   ;27
	db 42h
	db 42h
	db 42h     ;2a
	db 42h
	db 19h
	db 39h
	db 04h	;2e
	db 80h
	db 42h     ;30
	db 42h
	db 42h
	db 42h	;33
	db 19h
	db 39h
	db 04h
	db 80h     ;37
	db 42h
	db 42h
	db 42h
	db 42h
	db 19h
	db 39h	;3d
	db 04h
	db 80h
	db 40h     ;40
	db 40h
	db 40h
	db 40h

	db 40h
	db 40h
      db 40h  
	db 40h	;47
	db 40h
	db 40h
	db 40h
	db 40h
	db 40h
	db 40h
	db 40h

      db 40h        ;4f 
	db 08h	;50
	db 00h
	db 00h
	db 00h
	db 00h
	db 00h     ;55
	db 00h
	db 00h

	db 04h	;58
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h
	db 04h     ;5f
	db 08h	;60
	db 80h
	db 40h	;62
	db 40h
	db 08h	;64	
	db 04h
	db 04h
	db 02h
	db 38h
	db 78h	;69
	db 18h
	db 58h
	db 08h
	db 08h	;6d
	db 01h
	db 01h
	db 18h
	db 18h	;71
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h 	;78
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 18h
	db 06h    ;80
	db 38h
	db 38h
	db 38h
	db 38h	;84
	db 38h
	db 38h
	db 38h
	db 38h	;88
	db 38h
	db 38h
	db 38h
	db 38h     ;8c
	db 38h
	db 38h
	db 38h
	db 06h     ;90
	db 80h	;91
	db 80h
	db 80h
	db 80h
	db 80h
	db 80h
	db 80h	;97
	db 06h
	db 80h
	db 80h
	db 80h	;9b
	db 80h
	db 80h
	db 80h
	db 80h	;9f
	db 06h
	db 06h
	db 98h
	db 40h
	db 58h
	db 40h	;a5
	db 80h
	db 80h
	db 06h
	db 08h
	db 98h	;aa
	db 40h
	db 58h
	db 40h
	db 01h	;ae
	db 40h
	db 41h	;b0
	db 41h
	db 40h
	db 40h
	db 40h
	db 40h     ;b5
	db 42h
	db 42h
	db 3dh
	db 3dh
	db 98h     ;ba
	db 40h
	db 40h
	db 40h
	db 42h
	db 42h	;bf
	db 41h
	db 41h
	db 28h
	db 28h
	db 40h
	db 40h	;c5
	db 0b9h
	db 80h ;
	db 04h
	db 04h
	db 04h
	db 04h	;cb
	db 04h
	db 04h
	db 04h
	db 04h	;cf
	db 04h
	db 04h
	db 04h
	db 81h	;d3
	db 80h
	db 80h
	db 00h
	db 10h	;d7
	db 00h
	db 00h
	db 00h
	db 00h
	db 00h
	db 00h     ;;dd
	db 00h
	db 00h	;df
	db 18h
	db 18h
	db 18h
	db 00h
	db 19h	;e4
	db 19h
	db 19h
	db 19h
	db 38h	;e8
	db 38h
	db 00h     ;ea
	db 18h
	db 01h
	db 01h	;ed
	db 00h
	db 00h
	db 04h
	db 00h
	db 04h
	db 04h	;f3
	db 80h
	db 80h
	db 81h     ;f6
	db 81h
	db 80h
	db 80h
	db 80h	;fa
	db 80h
	db 80h
	db 80h
	db 81h
	db 81h     ;ff
SecondTable0fh ends
