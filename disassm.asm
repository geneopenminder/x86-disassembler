.586p
.model flat,stdcall
option casemap:none
WinMain proto :DWORD,:DWORD,:DWORD,:DWORD
;Disassm proto :
include \masm32\include\windows.inc
include \masm32\include\user32.inc
include \masm32\include\kernel32.inc
include \masm32\include\comdlg32.inc
includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.lib
includelib \masm32\lib\comdlg32.lib
include tables.inc
include names.inc
.const
IDM_OPEN equ 1
IDM_EXIT equ 3
IDM_DISASSM equ 2
MAXSIZE equ 260
MEMSIZE equ 65535
EditID equ 1
.data
prefSize    db "prefSize",0
modreg  db "mod",0
_dat    db "i8",0
OneByte db "OneByeCop",0
_cop    db "cop",0
NotCom  db "NotCom",0
BytePtr db "byte ptr ",0
DwordPtr db "dword ptr ",0 
ClassName db "Win32ASMEditClass",0
AppName  db "Win32 ASM Edit",0
EditClass db "edit",0
MenuName db "FirstMenu",0
ofn   OPENFILENAME <>
FilterString db "Exe Files",0,"*.exe*",0
             db "All Files",0,"*.*",0,0
buffer db MAXSIZE dup(0)
Sizecode    dd 100
errorBuf    db "Error of read",0    ;13=enter
SizeString  db "Size of read: %lu",0
offsetStr    db "offset of TS: %lu",0
FileSize    db "FileSize is: %lu",0
offsetCodeStr   db "offset of code: %lu",0
SizeCodeStr db "Size of code: %lu",0
iOp db "Data %lu",0
align dword 
prefRep db "Rep "
prefLock    db "Lock"
prefRepn    db "Repn"
prefCs  db "cs:"
prefSs  db "ss:"
prefDs  db "ds:"
prefEs  db "es:"
prefFs  db "fs:"
prefGs  db "gs:"
RegTable    db "eax",0
            db "ecx",0
            db "edx",0
            db "ebx",0
            db "esp",0
            db "ebp",0
            db "esi",0
            db "edi",0
ByteRegTable    db "al"
                db "cl"
                db "dl"
                db "bl"
                db "ah"
                db "ch"
                db "dh"
                db "bh"
SregTable   db "es"
            db "cs"
            db "ss"
            db "ds"
            db "fs"
            db "gs"
CrRegTable  db "cr0",0
            db "cr1",0
            db "cr2",0
            db "cr3",0
            db "cr4",0
            db "cr5",0
            db "cr6",0
            db "cr7",0
DrRegTable  db "dr0",0
            db "dr1",0
            db "dr2",0
            db "dr3",0
            db "dr4",0
            db "dr5",0
            db "dr6",0
            db "dr7",0
IndexTable  db "248",0
align dword
ModRegRm    dd offset _00
            dd offset _01
            dd offset _10
            dd offset _11
procTable ProcTable <>  
procCopTable ProcCopTable <>
firstTable FirstTable <>
secondTable SecondTable <>
nameTable NameTable <>
names Names <>
firstTable0fh FirstTable0fh <>
secondTable0fh SecondTable0fh <>
nameTable0fh NameTable0fh <>
.data?
hInstance HINSTANCE ?
CommandLine LPSTR ?
hwndEdit HWND ?
hFile HANDLE ?
hFileMappingObject  dd ?
hMemory HANDLE ?
pMemory DWORD ?
pOutText    dd ?
SizeReadWrite DWORD ?
FileSizeHigh    dd ?
FileSizeLow    dd ?
AdrPE   dd ?
SizeOH  dd ?
offsetTS    dd ?
offsetCode  dd ?
sizeCode    dd ?
iOpData dd ?
prefSizeOpFlag  dd ?
prefSizeAddrFlag    dd ?
WFlag   dd ?
SFlag   dd ?
DFlag   dd ?
SregFlag    dd ?
x dd ?
cop dd ?
ModCop  dd ?
ModCopRmFlag    dd ?
SizeOp  dd ?
First   dd ?
Second  dd ?
seg_offs   dd ?
StAdrCom   dd ?
flagOffs  dd ?
TypeOfCom   dd ?
CrFlag  dd ?
useTable    UseTables <>
FirstOp db 40 dup(?)
SecondOp db 40 dup(?) 
bufferSize db 512 dup(?)
_data   db 512 dup(?)
.code
start:
	invoke GetModuleHandle, NULL
	mov    hInstance,eax
      invoke GetCommandLine
	invoke WinMain, hInstance,NULL,CommandLine, SW_SHOWDEFAULT
	invoke ExitProcess,eax
WinMain proc hInst:HINSTANCE,hPrevInst:HINSTANCE,CmdLine:LPSTR,CmdShow:DWORD
	LOCAL wc:WNDCLASSEX
	LOCAL msg:MSG
	LOCAL hwnd:HWND
	mov   wc.cbSize,SIZEOF WNDCLASSEX
	mov   wc.style, CS_HREDRAW or CS_VREDRAW
	mov   wc.lpfnWndProc, OFFSET WndProc
	mov   wc.cbClsExtra,NULL
	mov   wc.cbWndExtra,NULL
	push  hInst
	pop   wc.hInstance
	mov   wc.hbrBackground,COLOR_WINDOW+1
	mov   wc.lpszMenuName,OFFSET MenuName
	mov   wc.lpszClassName,OFFSET ClassName
	invoke LoadIcon,NULL,IDI_APPLICATION
	mov   wc.hIcon,eax
	mov   wc.hIconSm,eax
	invoke LoadCursor,NULL,IDC_ARROW
	mov   wc.hCursor,eax
	invoke RegisterClassEx, addr wc
	INVOKE CreateWindowEx,WS_EX_CLIENTEDGE,ADDR ClassName,ADDR AppName,\
           WS_OVERLAPPEDWINDOW,CW_USEDEFAULT,\
           CW_USEDEFAULT,300,200,NULL,NULL,\
           hInst,NULL
	mov   hwnd,eax
	INVOKE ShowWindow, hwnd,SW_SHOWNORMAL
	INVOKE UpdateWindow, hwnd
	.WHILE TRUE
                INVOKE GetMessage, ADDR msg,NULL,0,0
                .BREAK .IF (!eax)
                INVOKE TranslateMessage, ADDR msg
                INVOKE DispatchMessage, ADDR msg
	.ENDW
	mov     eax,msg.wParam
	ret
WinMain endp
WndProc proc uses ebx hWnd:HWND, uMsg:UINT, wParam:WPARAM, lParam:LPARAM
	.IF uMsg==WM_CREATE
		INVOKE CreateWindowEx,NULL,ADDR EditClass,NULL,\
                   WS_VISIBLE or WS_CHILD or ES_LEFT or ES_MULTILINE or\
                   ES_AUTOHSCROLL or ES_AUTOVSCROLL,0,\
                   0,0,0,hWnd,EditID,\
                   hInstance,NULL
		mov hwndEdit,eax
		invoke SetFocus,hwndEdit
		mov ofn.lStructSize,SIZEOF ofn
		push hWnd
		pop  ofn.hWndOwner
		push hInstance
		pop  ofn.hInstance
		mov  ofn.lpstrFilter, OFFSET FilterString
		mov  ofn.lpstrFile, OFFSET buffer
		mov  ofn.nMaxFile,MAXSIZE
	.ELSEIF uMsg==WM_SIZE
		mov eax,lParam
		mov edx,eax
		shr edx,16
		and eax,0ffffh
		invoke MoveWindow,hwndEdit,0,0,eax,edx,TRUE
	.ELSEIF uMsg==WM_DESTROY
		invoke PostQuitMessage,NULL
	.ELSEIF uMsg==WM_COMMAND
		mov eax,wParam
		.if lParam==0
			.if ax==IDM_OPEN
				mov  ofn.Flags, OFN_FILEMUSTEXIST or \
                                OFN_PATHMUSTEXIST or OFN_LONGNAMES or\
                                OFN_EXPLORER or OFN_HIDEREADONLY
				invoke GetOpenFileName, ADDR ofn
				.if eax==TRUE
					invoke CreateFile,ADDR buffer,\
                                       GENERIC_READ or GENERIC_WRITE,\
                                       FILE_SHARE_READ or FILE_SHARE_WRITE,\
                                       NULL,OPEN_ALWAYS,FILE_ATTRIBUTE_ARCHIVE,\
                                       NULL
                    			mov hFile,eax
                              invoke GetFileSize,hFile,addr FileSizeHigh
                              mov FileSizeLow,eax
					invoke GlobalAlloc,GMEM_MOVEABLE or GMEM_ZEROINIT,10000
					mov  hMemory,eax
					invoke GlobalLock,hMemory
					mov  pMemory,eax
                              invoke wsprintf, addr bufferSize, addr FileSize,FileSizeLow
                              invoke SendMessage,hwndEdit,WM_SETTEXT,NULL,addr bufferSize 
                              invoke ReadFile,hFile,pMemory,9000,ADDR SizeReadWrite,NULL
                        .if eax==0
                              invoke MessageBox,0,addr errorBuf,addr AppName,MB_OK
                        .endif
                              ;invoke wsprintf, addr bufferSize, addr SizeString,SizeReadWrite
                              ;invoke MessageBox, 0, addr bufferSize, addr AppName, MB_OK 
                              ;invoke SendMessage,hwndEdit,WM_SETTEXT,NULL,addr bufferSize 
                                                mov esi,pMemory
                                                mov eax,0003ch
                                                mov ax,word ptr [esi+eax]
                                                add ax,4
                                                mov AdrPE,eax
                                                add ax,10h
                                                mov ax,word ptr [esi+eax] ;size of OH
                                                mov SizeOH,eax
                                                add eax,AdrPE
                                                add eax,014h
                                                mov offsetTS,eax
                              ;invoke wsprintf, addr bufferSize, addr offsetStr,offsetTS 
                              ;invoke MessageBox, 0, addr bufferSize, addr AppName, MB_OK
                              push eax  
                              add eax,014h
                              mov eax,dword ptr [esi+eax]
                              mov offsetCode,eax
                              pop eax
                              add eax,08h
                              mov eax,dword ptr [esi+eax]
                              mov sizeCode,eax
                              invoke wsprintf, addr bufferSize, addr offsetCodeStr,offsetCode 


                              invoke MessageBox, 0, addr bufferSize, addr AppName, MB_OK
                              invoke wsprintf, addr bufferSize, addr SizeCodeStr,sizeCode 
                              invoke MessageBox, 0, addr bufferSize, addr AppName, MB_OK
					;invoke CloseHandle,hFile
					invoke GlobalUnlock,pMemory
					invoke GlobalFree,hMemory
                     call Disassm
                           .endif
                     invoke SetFocus,hwndEdit
                    .elseif ax==IDM_DISASSM
                    call Disassm 
                     .elseif ax==IDM_EXIT
                    invoke DestroyWindow,hWnd
			.endif
		.endif
	.ELSE
		invoke DefWindowProc,hWnd,uMsg,wParam,lParam
		ret
	.ENDIF
	xor    eax,eax
	ret
WndProc endp
        Disassm proc
                mov eax,sizeCode
                shl eax,4
                invoke GlobalAlloc,GMEM_MOVEABLE or GMEM_ZEROINIT,eax
		    mov  hMemory,eax
	          invoke GlobalLock,hMemory
		    mov pOutText,eax      ;the OutText for code of programm in asm syntaxsys
                mov edi,eax
                invoke CreateFileMapping,hFile,NULL,PAGE_READWRITE,0,0,NULL
                .if eax==0
                invoke MessageBox,0,addr errorBuf,addr AppName,MB_OK
                .endif 
                mov hFileMappingObject,eax
                invoke MapViewOfFile,hFileMappingObject,FILE_MAP_ALL_ACCESS,0,0,0
                .if eax==0
                invoke MessageBox,0,addr errorBuf,addr AppName,MB_OK
                .endif
                mov pMemory,eax
                add eax,offsetCode 
                mov esi,eax             ;esi=address of code
                mov StAdrCom,eax
                mov useTable.FirstOffs,offset firstTable    ;table of type of command
                mov useTable.SecondOffs,offset secondTable  ;table of place of operands
                mov useTable.NamesOffs,offset nameTable ;table with offsets of names commands
                mov flagOffs,TRUE
                mov prefSizeOpFlag,FALSE
                mov prefSizeAddrFlag,FALSE
Next:
                mov ebx,useTable.FirstOffs 
                xor eax,eax
                mov al,byte ptr [esi]   ;al=new first byte of code of operation (later cop)
                mov cop,eax
                xor ecx,ecx
                mov cl,byte ptr [ebx+eax]
                mov TypeOfCom,ecx   
                bsr edx,ecx
                mov ecx,offset procTable
                call dword ptr [ecx+edx*4]  ;al=cop
                invoke MessageBox,0,pOutText,addr AppName,MB_OK
                ;invoke SendMessage,hwndEdit,WM_SETTEXT,NULL,pOutText 
                cmp cop,0c3h
                je _ret
                jmp Next
_ret:           ret
        Disassm endp
NotCommand proc             ;if cop is not command
                pop eax
                invoke UnmapViewOfFile,pMemory
                invoke CloseHandle,hFileMappingObject
                invoke CloseHandle,hFile 
		invoke GlobalUnlock,pOutText
		invoke GlobalFree,hMemory
ret
NotCommand endp
OneByteCommand proc             ;command is one byte ;al=cop
                .if flagOffs==TRUE
                call vEip
                .endif
                mov flagOffs,TRUE           ;need to write the eip
                call _Name
                mov word ptr [edi],000dh
                inc edi
                inc esi
                mov eax,TypeOfCom
                and al,07h
                jz _end
                and al,04h
                jnz _dSym
                mov eax,TypeOfCom
                and al,02h
                jz _bwdSym
                dec edi
                call DefaultReg
                mov word ptr [edi],00dh
                inc edi
                jmp _end
_bwdSym:        dec edi
                mov eax,cop
                and al,01h
                jz _b
                .if prefSizeOpFlag==TRUE
                mov byte ptr [edi],"w"
                .else
                mov byte ptr [edi],"d"
                .endif
                inc edi
                mov word ptr [edi],00dh
                inc edi
                jmp _end
_b:             mov byte ptr [edi],"b"
                inc edi
                mov word ptr [edi],00dh
                inc edi
                jmp _end
_dSym:
                .if prefSizeOpFlag==FALSE
                dec edi
                mov byte ptr [edi],"d"
                inc edi
                mov word ptr [edi],00dh
                inc edi
                .endif
                jmp _end
_end:
                mov prefSizeOpFlag,FALSE
                mov prefSizeAddrFlag,FALSE
                ret
OneByteCommand endp
TwoBytesCop proc            ;cop is two bytes
                .if al==0fh
                mov useTable.FirstOffs,offset firstTable0fh
                mov useTable.SecondOffs,offset secondTable0fh
                mov useTable.NamesOffs,offset nameTable0fh
                .endif
                .if flagOffs==TRUE
                call vEip
                .endif
                mov flagOffs,FALSE
                mov ebx,useTable.FirstOffs 
                xor eax,eax
                inc esi
                mov al,byte ptr [esi]   ;al=new first byte of code of operation (later cop)



                mov cop,eax

                xor ecx,ecx
                mov cl,byte ptr [ebx+eax]   
                mov TypeOfCom,ecx   
                bsr edx,ecx
                mov ecx,offset procTable
                call dword ptr [ecx+edx*4]  ;al=cop
                mov useTable.FirstOffs,offset firstTable
                mov useTable.SecondOffs,offset secondTable
                mov useTable.NamesOffs,offset nameTable
ret
TwoBytesCop endp
FpuCommand proc
ret
FpuCommand endp 
Specific proc
                .if flagOffs==TRUE
                call vEip
                .endif
                mov flagOffs,TRUE
                .if al==09ah
                call _Name
                inc esi
                mov eax,prefSizeAddrFlag
                .if eax==TRUE
                xor eax,eax
                mov ax,word ptr [esi]
                add esi,2
                .else
                xor eax,eax
                mov eax,dword ptr [esi]
                add esi,4
                .endif
                add esi,2
                mov seg_offs,eax
                xor eax,eax
                mov ax,word ptr [esi]
                mov x,eax
                call Binary
                mov byte ptr [edi],"["
                inc edi 
                mov ebx,offset bufferSize
_rep:           mov al,byte ptr [ebx]
                inc ebx 
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _rep
                dec edi
                mov word ptr [edi],":]"
                add edi,2
                mov eax,seg_offs
                mov x,eax
                call Binary
                mov byte ptr [edi],"["
                inc edi
                mov ebx,offset bufferSize


_rep2:          mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _rep2
                dec edi
                mov byte ptr [edi],"]"
                inc edi
                mov word ptr [edi],000dh
                inc edi
                ret

; -------------------------------------------------------------------------
                .elseif al==0eah
                call _Name
                inc esi
                mov eax,prefSizeAddrFlag
                .if eax==TRUE
                xor eax,eax
                mov ax,word ptr [esi]
                add esi,2
                .else
                xor eax,eax
                mov eax,dword ptr [esi]
                add esi,4
                .endif
                add esi,2
                mov seg_offs,eax
                xor eax,eax
                mov ax,word ptr [esi]
                mov x,eax
                call Binary
                mov byte ptr [edi],"["
                inc edi 
                mov ebx,offset bufferSize
_repj:          mov al,byte ptr [ebx]
                inc ebx 
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _repj
                dec edi
                mov word ptr [edi],":]"
                add edi,2
                mov eax,seg_offs
                mov x,eax
                call Binary
                mov byte ptr [edi],"["
                inc edi
                mov ebx,offset bufferSize
_rep2j:         mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al

                inc edi
                cmp al,0

                jne _rep2j
                dec edi
                mov byte ptr [edi],"]"
                inc edi
                mov word ptr [edi],000dh
                inc edi
                ret
; -------------------------------------------------------------------------
                .elseif al==0f6h    ;test
                mov flagOffs,FALSE
                mov al,byte ptr [esi+1]
                and al,38h
                jnz _NoTestf6
                mov eax,cop
                mov ebx,useTable.SecondOffs
                mov byte ptr [ebx+eax],0b9h
                
_NoTestf6:      mov eax,cop
                call OneByteCop
                mov eax,cop
                mov ebx,useTable.SecondOffs
                mov byte ptr [ebx+eax],81h
                mov flagOffs,TRUE
                ret
; -------------------------------------------------------------------------
                .elseif al==0f7h    ;test
                mov flagOffs,FALSE
                mov al,byte ptr [esi+1]
                and al,38h
                jnz _NoTestf7
                mov eax,cop
                mov ebx,useTable.SecondOffs
                mov byte ptr [ebx+eax],0b9h
_NoTestf7:      
                mov eax,cop
                call OneByteCop
                mov eax,cop
                mov ebx,useTable.SecondOffs
                mov byte ptr [ebx+eax],81h
                mov flagOffs,TRUE
                ret
; -------------------------------------------------------------------------

                .elseif al==20h    ;mov cr,dr
                mov DFlag,TRUE
                mov CrFlag,TRUE
                inc esi
                call _Name
                call _SysReg
                ret
                .elseif al==21h
                mov DFlag,TRUE
                mov CrFlag,FALSE
                inc esi
                call _Name
                call _SysReg
                ret
                .elseif al==22h
                mov DFlag,FALSE
                mov CrFlag,TRUE
                inc esi
                call _Name
                call _SysReg
                ret
                .elseif al==23h
                mov DFlag,FALSE
                mov CrFlag,FALSE
                inc esi
                call _Name
                call _SysReg
                ret
                .elseif al==0c8h
                call _Name
                inc esi
                mov ax,word ptr [esi]
                and eax,0ffffh
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
_nextSym5:      mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _nextSym5
                dec edi
                mov byte ptr [edi],","
                inc edi
                add esi,2
                mov al,byte ptr [esi]
                inc esi
                and eax,0ffh
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
_nextSym6:      mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _nextSym6
                dec edi
                mov word ptr [edi],00dh
                inc edi
                ret

; -------------------------------------------------------------------------
                .elseif al==0d5h
                inc esi
                mov cl,byte ptr [esi]
                cmp cl,0ah
                jne _end
                call _Name
                mov word ptr [edi],00dh
                inc esi
                inc edi
                ret
; -------------------------------------------------------------------------
                .elseif al==0d4h
                inc esi
                mov cl,byte ptr [esi]

                cmp cl,0ah
                jne _end
                call _Name
                mov word ptr [edi],00dh
                inc esi
                inc edi
                ret
                .elseif al==63h
                mov prefSizeOpFlag,TRUE
                mov ebx,useTable.FirstOffs
                mov byte ptr [ebx+eax],08h
                mov flagOffs,FALSE
                ret
                .endif  
_end:                             
ret
Specific endp
OneByteCop proc     ;cop is one byte ,enter al=cop
                .if flagOffs==TRUE
                call vEip
                .endif
               mov flagOffs,TRUE
               ;xor ecx,ecx
               xor edx,edx 
               mov ebx,useTable.SecondOffs
               mov al,byte ptr [ebx+eax]
               mov ebx,offset procCopTable
               mov dl,al 
               and dl,07h
               call dword ptr [ebx+edx*4]   ;call individual proc for each type of cop 
               mov eax,FALSE
               mov prefSizeOpFlag,eax
               mov prefSizeAddrFlag,eax
ret
OneByteCop endp
SegPref proc        ;prerfics procs only write in OutText the name of prefics
                mov flagOffs,TRUE

                call vEip
    .if al==0f3h ;rep
        inc esi
        mov edx,dword ptr prefRep



        mov dword ptr [edi],edx
        add edi,4
        mov word ptr [edi],00dh
        inc edi
    .elseif al==0f0h    ;lock
        inc esi
        mov edx,dword ptr prefLock
        mov dword ptr [edi],edx
        add edi,4
        mov word ptr [edi],00dh
        inc edi
    .elseif al==0f2h    ;repn
        inc esi




        mov edx,dword ptr prefRepn
        mov dword ptr [edi],edx
        add edi,4
        mov word ptr [edi],00dh
        inc edi
    .elseif al==02eh   ;cs
        inc esi
        mov edx,dword ptr prefCs
        and edx,00ffffffh
        mov dword ptr [edi],edx
        add edi,3

        mov word ptr [edi],00dh
        inc edi
    .elseif al==036h   ;ss
        inc esi
        mov edx,dword ptr prefSs
        and edx,00ffffffh
        mov dword ptr [edi],edx
        add edi,3
        mov word ptr [edi],00dh
        inc edi


    .elseif al==03eh   ;ds
        inc esi
        mov edx,dword ptr prefDs
        and edx,00ffffffh
        mov dword ptr [edi],edx
        add edi,3
        mov word ptr [edi],00dh
        inc edi
    .elseif al==026h   ;es
        inc esi
        mov edx,dword ptr prefEs
        and edx,00ffffffh
        mov dword ptr [edi],edx
        add edi,3
        mov word ptr [edi],00dh
        inc edi
    .elseif al==064h   ;fs
        inc esi
        mov edx,dword ptr prefFs
        and edx,00ffffffh
        mov dword ptr [edi],edx
        add edi,3
        mov word ptr [edi],00dh
        inc edi
    .elseif al==065h   ;Gs
        inc esi
        mov edx,dword ptr prefSs
        and edx,00ffffffh
        mov dword ptr [edi],edx
        add edi,3
        mov word ptr [edi],00dh
        inc edi
    .endif           
ret
SegPref endp
SizePref proc       ;prefics change of size operabd or address
                mov flagOffs,FALSE
                call vEip
    .if al==066h   ;size op
        mov edx,TRUE
        inc esi
        mov prefSizeOpFlag,edx
    .elseif al==067h   ;size addr
        mov edx,TRUE
        inc esi
        mov prefSizeAddrFlag,edx
     .endif      
ret
SizePref endp
; -------------------------------------------------------------------------
;ComStr proc is the proc for writing the code of one instruction in asm
;syntax.For this proc needs init the all flags.In enter teh AL register

;contain the flags,which discribe the type of cop and operands.The proc is increment
;the pointers to OutText(edi) and code(esi).
;The format of flagsword(in text of code named ModCop):
;0-2 bytes are contain the flags in cop W,S,D,REG:
;000: cop ;001: copW ;010: copDW ;011: copSW ;100: copREG;101: copWREG;110 and 111 is reserve;
;type of flags: 
;W - size of operands (0-byte;1-word/dword);

;S - extension of direct byte operand to word/dword(0-no;1-yes);
;D - direction of moving data (0-default;1-reverse);
;reg - the code of register in cop
;3 bit :the type of direct operand in command (if this there is in command ) :0-offset ;1-integer;

;4-5 bits are describe the size of operand in command:
;00- there are no direct operands in command
;01-byte ,10-word ,11-dword.
;6-7 bits show the type of byte ModReg/CopRm:
;00-no ModReg/CopRm ;01-ModRegRm ;10-ModCopRm ;11-ModSRegRm
;enter - esi first byte cop
; -------------------------------------------------------------------------
ComStr proc
                mov ModCop,eax
                and al,0c0h
                cmp al,80h
                je ModCopRm     ;jump is ModCopRm
                inc esi
                xor eax,eax
                xor ecx,ecx
                call _Name
                mov eax,ModCop
                mov ah,al
                and al,0f8h
                mov al,ah
                jz _NotOp
                and al,0c0h
                jnz _Mod        ;jump if there is a byte ModReg/SRegRm
                mov al,ah
                xor ah,ah

                mov ah,al
                and al,08h
                jz _offs
                push eax
                mov eax,TypeOfCom

                and al,03h
                jz _NoDefReg2
                call DefaultReg
                mov byte ptr [edi],","
                inc edi

_NoDefReg2: 
                pop eax
                and ah,30h
                cmp ah,10h
                je i8
                cmp ah,20h
                je i16

i32:            xor edx,edx
                mov edx,WFlag
                cmp edx,FALSE
                je _Wff
                mov edx,prefSizeOpFlag
                .if edx==TRUE
                mov dx,word ptr [esi]
                add esi,2
                .else
                mov edx,dword ptr [esi]
                add esi,4
                .endif
                jmp _E
_Wff:           mov dl,byte ptr [esi]
                and edx,00ffh
                inc esi
_E:             mov x,edx 
                call Binary
                mov ebx,offset bufferSize
StartOfi:       mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne StartOfi

                dec edi 
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],00h
_NotOp:         ret
i16:
                xor edx,edx
                mov dx,word ptr [esi]
                add esi,2
                mov x,edx
                call Binary
                mov ebx,offset bufferSize
nextChi16:      mov dl,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],dl
                inc edi
                cmp dl,0
                jne nextChi16
                dec edi
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0h
                mov eax,FALSE
                mov ModCopRmFlag,eax
                ret
i8:             
                xor edx,edx
                mov dl,byte ptr [esi]
                inc esi
                mov x,edx
                call Binary
                mov ebx,offset bufferSize
nextChi8:       mov dl,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],dl
                inc edi
                cmp dl,0
                jne nextChi8
                dec edi
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0h
                mov eax,FALSE
                mov ModCopRmFlag,eax
                ret
_offs:          
                mov eax,TypeOfCom
                and al,03h
                jz _NoDefReg1
                call DefaultReg
                mov byte ptr [edi],","
                inc edi

_NoDefReg1: 
                xor edx,edx
                ;inc esi
                mov eax,prefSizeAddrFlag
                .if eax==TRUE
                mov dx,word ptr [esi]
                add esi,2
                .else
                mov edx,dword ptr [esi]
                add esi,4
                .endif
                mov x,edx
                call Binary
                mov ebx,offset bufferSize
                mov byte ptr [edi],"["
                inc edi
_nextBf:        mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi

                cmp al,0

                jne _nextBf
                dec edi
                mov byte ptr [edi],"]"



                inc edi 
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0
                mov eax,DFlag
                cmp eax,FALSE
                je _ret
                mov eax,WFlag
                cmp eax,FALSE
                je _al
                mov eax,prefSizeOpFlag
                .if eax==FALSE
                dec edi
                xor eax,eax

                mov eax,"xae"
                shl eax,8
                mov al,","
                mov dword ptr [edi],eax
                add edi,4
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0
                .else
                dec edi
                xor eax,eax
                mov ax,"xa"
                shl eax,8
                mov al,","
                mov dword ptr [edi],eax
                add edi,3
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0
                .endif
                ret  


_al:
                dec edi
                mov byte ptr [edi],","
                inc edi
                mov ax,"la"
                mov word ptr [edi],ax
                add edi,2
                mov word ptr [edi],000dh
                inc edi               
_ret:           ret
_Mod:
                .if al==0c0h
                mov eax,TRUE
                mov SregFlag,eax
                mov WFlag,TRUE
                .endif
                xor eax,eax
                mov al,byte ptr [esi]
                and al,0c0h
                shr al,6
                mov ebx,offset ModRegRm
                call dword ptr [ebx+eax*4]  ;call the proc depended at Type of Mod 
                mov eax,DFlag
                .if DFlag==TRUE
                mov eax,offset FirstOp
                mov Second,eax
                mov eax,offset SecondOp
                mov First,eax
                .else
                mov eax,offset FirstOp
                mov First,eax
                mov eax,offset SecondOp
                mov Second,eax
                .endif  
                mov ebx,First
_L2:            mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al

                inc edi

                cmp al,00h
                jne _L2
                dec edi
                mov byte ptr [edi],","
                inc edi
                mov ebx,Second
_L3:            mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _L3
                dec edi
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0h
                mov eax,FALSE
                mov SregFlag,eax
                mov eax,ModCop
                and al,38h
                jz _not3i
                cmp al,18h
                je _3i8
                mov eax,prefSizeOpFlag
                .if eax==TRUE
                mov ax,word ptr [esi]
                add esi,2
                and eax,00ffffh
                .else
                mov eax,dword ptr [esi]
                add esi,4
                .endif
                mov x,eax
                call Binary

                mov ebx,offset bufferSize
                dec edi
                mov byte ptr [edi],","
                inc edi
_ns3i:          mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _ns3i
                dec edi
                mov word ptr [edi],00dh
                inc edi
                ret          
_3i8:           
                mov al,byte ptr [esi]
                and eax,00ffh
                mov x,eax
                inc esi
                call Binary
                dec edi
                mov byte ptr [edi],","
                inc edi
                mov ebx,offset bufferSize
_ns3i8:         mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _ns3i8
                dec edi
                mov word ptr [edi],00dh
                inc edi 
_not3i:         ret               
ModCopRm:
                mov ebx,useTable.NamesOffs
                mov eax,cop
                mov ebx,dword ptr [ebx+eax*4]
                add ebx,offset names

                inc esi
                xor eax,eax
                mov al,byte ptr [esi]

                and al,38h
                ;shl al,1
                add ebx,eax
_N:             mov al,byte ptr [ebx]


                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _N
                dec edi
                mov eax,TRUE
                mov ModCopRmFlag,eax
                xor eax,eax             ;
                mov al,byte ptr [esi]
                and al,0c0h
                shr al,6
                mov ebx,offset ModRegRm
                call dword ptr [ebx+eax*4]
                mov eax,DFlag
                .if DFlag==TRUE
                mov eax,offset FirstOp
                mov Second,eax
                mov eax,offset SecondOp
                mov First,eax
                .else
                mov eax,offset FirstOp
                mov First,eax
                mov eax,offset SecondOp
                mov Second,eax
                .endif  
                mov ebx,First
_L52:           mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,00h
                jne _L52
                dec edi
                mov byte ptr [edi],","
                inc edi
                mov eax,ModCop
                mov ah,al
                and al,30h
                jz Noti
                mov al,ah
                and al,38h
                cmp al,18h
                je  i8

si32:
                xor eax,eax

                cmp SFlag,TRUE
                je i8 ;SFT
                cmp WFlag,FALSE
                je _wff
                mov eax,prefSizeOpFlag
                .if eax==TRUE


                mov dx,word ptr [esi]
                add esi,2
                .else
                mov edx,dword ptr [esi]
                add esi,4
                .endif
                jmp _E2
_wff:           mov dl,byte ptr [esi]
                and edx,00ffh
                inc esi
_E2:            mov x,edx 
                call Binary
_text:          mov ebx,offset bufferSize
StartOfi32:     mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne StartOfi32
                dec edi 

                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],00h
                mov eax,FALSE
                mov ModCopRmFlag,eax
                ret
SFT:            xor eax,eax
                mov al,byte ptr [esi]
                inc esi
                mov x,eax
                call Binary
                jmp _text
Noti:           dec edi
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0
                mov ModCopRmFlag,FALSE
                   
ret
ComStr endp
COP proc
mov edx,FALSE
mov ecx,TypeOfCom
and cl,01h


jz _NoReverse
mov edx,TRUE
_NoReverse:
mov DFlag,edx
mov edx,FALSE
mov SFlag,edx
mov edx,TRUE
mov WFlag,edx
call ComStr
ret
COP endp
COPW proc
mov dl,byte ptr [esi]
and dl,01h
mov WFlag,edx
mov edx,FALSE
mov DFlag,edx
mov SFlag,edx
call ComStr 

ret
COPW endp
COPDW proc
xor edx,edx
mov dl,byte ptr [esi]
and dl,01h
mov WFlag,edx
mov dl,byte ptr [esi]

and dl,02h
shr dl,1
mov DFlag,edx
mov edx,FALSE
mov SFlag,edx
call ComStr
ret
COPDW endp
COPSW proc
xor edx,edx
mov dl,byte ptr [esi]
and dl,01h

mov WFlag,edx
mov dl,byte ptr [esi]
and dl,02h
shr dl,1
mov SFlag,edx
mov edx,FALSE


mov DFlag,edx
call ComStr 
ret
COPSW endp
COPREG proc
                xor eax,eax
                xor ecx,ecx
                call _Name
                mov al,byte ptr [esi]
                inc esi

                and al,07h
                mov ebx,offset RegTable
                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag
                cmp ecx,TRUE
                jne _L1
                shr edx,8
                mov word ptr [edi],dx
                add edi,2
                mov byte ptr [edi],0dh
                inc edi
                ret
_L1:            mov dword ptr [edi],edx
                add edi,3
                mov byte ptr [edi],0dh
                inc edi
                ret                
COPREG endp

COPWREG proc
                xor eax,eax
                xor ecx,ecx
                mov al,byte ptr [esi]
                mov ebx,useTable.SecondOffs
                mov al,byte ptr [ebx+eax]
                mov ModCop,eax
                call _Name
                mov al,byte ptr [esi]
                and al,08h
                jz _Reg8
                mov al,byte ptr [esi]
                inc esi
                and al,07h
                mov ebx,offset RegTable
                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag
                cmp ecx,TRUE
                jne _L1
                shr edx,8
                mov word ptr [edi],dx

                add edi,2
                mov byte ptr [edi],0dh
                mov eax,ModCop
                and al,30h
                jnz _i
                inc edi
                mov byte ptr [edi],0
                ret
_L1:            mov dword ptr [edi],edx
                add edi,3
                mov byte ptr [edi],0dh
                mov eax,ModCop

                and al,30h
                jnz _i


                inc edi
                mov byte ptr [edi],0
                ret
_Reg8:
                mov al,byte ptr [esi]
                inc esi
                and al,07h
                mov ebx,offset ByteRegTable
                mov ax,word ptr [ebx+eax*2]
                mov word ptr [edi],ax
                add edi,2
                mov byte ptr [edi],0dh
                mov eax,ModCop
                and al,30h
                jnz _i
                inc edi
                mov byte ptr [edi],0
                ret
_i:             mov byte ptr [edi],","
                inc edi
                dec esi
                mov al,byte ptr [esi]
                inc esi
                and al,08h
                jz _i8
                mov edx,prefSizeOpFlag
                .if edx==FALSE
                mov eax,dword ptr [esi]
                add esi,4
                .else
                mov ax,word ptr [esi]
                and eax,00ffffh
                add esi,2
                .endif
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
_rep:           mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _rep

                dec edi
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0
                ret
_i8:            

                mov al,byte ptr [esi]
                and eax,000ffh
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
_rep2:          mov al,byte ptr [ebx]

                inc ebx
                mov byte ptr [edi],al

                inc edi
                cmp al,0
                jne _rep2
                dec edi
                mov byte ptr [edi],0dh
                inc edi
                mov byte ptr [edi],0
                inc esi                                  
ret                                              
COPWREG endp

COPSREGCOP proc
                call _Name
                mov ebx,offset SregTable
                mov eax,cop
                and al,38h
                shr al,3
                mov dx,word ptr [ebx+eax*2]
                mov word ptr [edi],dx
                add edi,2
                mov word ptr [edi],00dh
                inc edi
                inc esi
                ret 
COPSREGCOP endp
Binary proc     ;the x is operand sanding for proc 
            push ebx
            push esi
            push ecx
            push eax
            mov ebx,offset bufferSize   ;buffer for pchar string of integer value in x


            mov esi,offset x
            add ebx,7
            mov ecx,4
            xor eax,eax
nextChar:   mov al,byte ptr [esi]
            shl ax,4
            shr al,4
            and al,0fh
            and ah,0fh
            .if al<=9
            or al,30h
            mov byte ptr [ebx],al
            .else

            add al,57h
            mov byte ptr [ebx],al
            .endif

            
            dec ebx
            .if ah<=9
            or ah,30h
            mov byte ptr [ebx],ah
            .else   


            add ah,57h
            mov byte ptr [ebx],ah
            .endif
            dec ebx
            inc esi
            dec ecx
            jnz nextChar
            mov byte ptr [ebx+9],0




            pop eax                         
            pop ecx 
            pop esi 
            pop ebx
            
ret
Binary endp
BWDPtr proc     ;the proc which write the words "byte ptr ... " or "word/dword ptr ..."
                ;in dependense of type operands;
                ;enter:ecx-addr Text one of the operands  (or edi-addr of outtext)
            push eax
            push ebx
            mov eax,WFlag
            cmp WFlag,FALSE
            je _Byte
            mov ebx,offset DwordPtr  
            mov eax,prefSizeOpFlag
            .if eax==TRUE
            inc ebx
            .endif
_nextDw:    mov al,byte ptr [ebx]
            inc ebx
            mov byte ptr [ecx],al
            inc ecx

            cmp al,0
            jne _nextDw
            dec ecx
            pop ebx
            pop eax
            ret 
_Byte:      mov ebx,offset BytePtr
_nextB:     mov al,byte ptr [ebx]
            inc ebx
            mov byte ptr [ecx],al
            inc ecx


            cmp al,0
            jne _nextB
            dec ecx
            pop ebx      
            pop eax
            ret


BWDPtr endp
vEip proc
                push eax
                mov eax,esi
                sub eax,StAdrCom
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
_nso:           mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                cmp al,0
                jne _nso
                dec edi
                mov word ptr [edi]," :"
                add edi,2
                pop eax
                ret
vEip endp
DefaultReg proc
                mov byte ptr [edi]," "
                inc edi
                mov eax,cop
                and al,01h
                jz _al
                .if prefSizeOpFlag==TRUE
                mov word ptr [edi],"xa"
                add edi,2
                .else
                mov dword ptr [edi],"xae"
                add edi,3
                .endif

                ret 
_al:            mov word ptr [edi],"la"
                add edi,2
                ret
DefaultReg endp
_00 proc
                xor eax,eax
                mov al,byte ptr [esi]
                mov ecx,ModCopRmFlag
                cmp ecx,FALSE
                jne NotReg 
                mov edx,SregFlag
                .if edx==TRUE
                mov ebx,offset SregTable
                and al,38h

                shr al,3
                mov edx,dword ptr [ebx+eax*2]
                and edx,00ffffh
                .else
                mov edx,WFlag

                cmp edx,FALSE

                je _WFT
                mov ebx,offset RegTable
                and al,38h

                shr al,3
                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag
                .if  ecx==TRUE
                shr edx,8


                and edx,0ffffh
                .endif
                jmp _end
_WFT:               


                mov ebx,offset ByteRegTable
                and al,38h
                shr al,3
                mov dx,word ptr [ebx+eax*2]
                and edx,00ffffh
                .endif
_end:           mov dword ptr SecondOp,edx
NotReg:         
                mov al,byte ptr [esi]
                and al,07h
                cmp al,05h
                je _offs_32


                cmp al,04h
                je _sib
                mov ebx,offset RegTable
                mov ecx,offset FirstOp
                call BWDPtr

                mov byte ptr [ecx],"["
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx+1],edx
                mov byte ptr [ecx+4],"]"


                mov byte ptr [ecx+5],0h
                inc esi
                ret
_offs_32:
                xor edx,edx
                inc esi
                mov edx,dword ptr [esi]
                add esi,4
                mov x,edx
                call Binary
                mov ebx,offset bufferSize
                mov ecx,offset FirstOp
                call BWDPtr
                mov byte ptr [ecx],"["
                inc ecx
_nextBoffs:     mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [ecx],al
                inc ecx
                cmp al,0
                jne _nextBoffs
                xor edx,edx
                dec ecx
                mov dl,"]"

                mov word ptr [ecx],dx
                ret 
                



_sib:           inc esi
                xor eax,eax
                mov ecx,offset FirstOp
                call BWDPtr
                mov al,byte ptr [esi]
                mov byte ptr [ecx],"["
                push eax
                inc ecx
                and al,07h
                cmp al,05h
                je _L5  ;no base
                mov ebx,offset RegTable

                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                pop eax
                add ecx,3
                push eax
                
                shr al,3
                and al,07h
                cmp al,04h
                je _L6      ;no indexreg
                mov byte ptr [ecx],"+"
                inc ecx
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                pop eax
                add ecx,3
                shr al,6
                and al,03h
                jz _L6  ;index=0
                dec al
                and eax,00ffh
                mov ebx,offset IndexTable
                xor edx,edx
                mov dh,byte ptr [ebx+eax]
                mov dl,"*"
                mov dword ptr [ecx],edx
                add ecx,2

_L6:            mov byte ptr  [ecx],"]"
                inc ecx
                mov byte ptr [ecx],0
                inc esi               

                ret
_L5:            


                dec ecx
                pop eax


                push eax
                inc esi
                mov eax,dword ptr [esi]

                mov x,eax
                call Binary
                mov ebx,offset bufferSize
                mov edx,8
_L8:            mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [ecx],al
                inc ecx
                dec edx
                jnz _L8
                mov byte ptr [ecx],"["
                inc ecx
                pop eax
                push eax
                mov ebx,offset RegTable
                shr al,3
                and al,07h
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                add ecx,3
                pop eax    
                shr al,6
                and al,03h
                jz _L9  ;index=0
                dec al
                mov ebx,offset IndexTable
                xor edx,edx
                mov dh,byte ptr [ebx+eax]

                mov dl,"*"
                mov dword ptr [ecx],edx

                add ecx,2
_L9:            mov byte ptr  [ecx],"]"
                inc ecx
                mov byte ptr [ecx],0 
                add esi,4                
ret

_00 endp
_01 proc
                xor eax,eax
                mov al,byte ptr [esi]
                mov ecx,ModCopRmFlag
                cmp ecx,FALSE
                jne NotReg 

                mov edx,SregFlag
                .if edx==TRUE
                mov ebx,offset SregTable
                and al,38h
                shr al,3
                mov edx,dword ptr [ebx+eax*2]
                and edx,00ffffh
                .else
                mov edx,WFlag
                cmp edx,FALSE
                je _WFT
                mov ebx,offset RegTable

                and al,38h
                shr al,3
                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag


                .if  ecx==TRUE
                shr edx,8

                and edx,0ffffh
                .endif
                jmp _end
_WFT:              
                mov ebx,offset ByteRegTable
                and al,38h
                shr al,3
                mov dx,word ptr [ebx+eax*2]
                and edx,00ffffh
                .endif
_end:           mov dword ptr SecondOp,edx
NotReg:         mov ax,word ptr [esi]
                and al,07h
                cmp al,04h
                je _sib
                shr ax,8
                and eax,00ffh
                mov x,eax
                call Binary
                mov ecx,offset FirstOp
                call BWDPtr
                mov byte ptr [ecx],"["
                inc ecx
                mov ebx,offset bufferSize
_nextBo8:       mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [ecx],al
                inc ecx
                cmp al,0
                jne _nextBo8
                dec ecx
                mov word ptr [ecx],"[]"
                add ecx,2
                mov al,byte ptr [esi]
                mov ebx,offset RegTable
                and al,07h
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                add ecx,3
                mov al,"]"
                and eax,00ffh
                mov dword ptr [ecx],eax
                add esi,2
                ret  
_sib:           xor eax,eax
                inc esi
                mov ax,word ptr [esi]
                shr ax,8
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
                mov ecx,offset FirstOp
                call BWDPtr
                mov byte ptr [ecx],"["
                inc ecx
_nextbs8:       mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [ecx],al
                inc ecx
                cmp al,0
                jne _nextbs8
                dec ecx
                mov byte ptr [ecx],"]"
                inc ecx 
                xor eax,eax

                mov al,byte ptr [esi]
                mov byte ptr [ecx],"["
                inc ecx
                and al,07h
                cmp al,05h
                je _L015  ;no base
                mov ebx,offset RegTable
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                xor eax,eax
                mov al,byte ptr [esi]
                add ecx,3
                shr al,3


                and al,07h
                cmp al,04h
                je _L016      ;no indexreg
                mov byte ptr [ecx],"+"
                inc ecx
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                xor eax,eax
                mov al,byte ptr [esi]
                add ecx,3
                shr al,6
                and al,03h

                jz _L016  ;index=0
                dec al
                mov ebx,offset IndexTable
                xor edx,edx
                mov dh,byte ptr [ebx+eax]
                mov dl,"*"
                mov dword ptr [ecx],edx
                add ecx,2
_L016:          mov byte ptr  [ecx],"]"
                inc ecx
                mov byte ptr [ecx],0
                add esi,2               
                ret
_L015:            

                xor eax,eax
                dec ecx
                mov eax,"pbe["
                mov dword ptr [ecx],eax
                add ecx,4
                mov ax,"[]"
                mov word ptr [ecx],ax
                add ecx,2
                xor eax,eax
                mov al,byte ptr [esi]
                shr al,3
                and al,07h
                cmp al,04h
                je _L019
                mov ebx,offset RegTable
                mov edx,dword ptr [ebx+eax*4]

                mov dword ptr [ecx],edx
                add ecx,3
                mov al,byte ptr [esi]    

                shr al,6

                and al,03h
                jz _L019  ;index=0
                dec al

                mov ebx,offset IndexTable
                xor edx,edx
                mov dh,byte ptr [ebx+eax]
                mov dl,"*"
                mov dword ptr [ecx],edx
                add ecx,2
_L019:          mov byte ptr  [ecx],"]"
                inc ecx
                mov byte ptr [ecx],0
                add esi,2                
ret

_01 endp
_10 proc
                xor eax,eax
                mov al,byte ptr [esi]
                mov ecx,ModCopRmFlag
                cmp ecx,FALSE
                jne NotReg 
                mov edx,SregFlag
                .if edx==TRUE
                mov ebx,offset SregTable
                and al,38h
                shr al,3
                mov edx,dword ptr [ebx+eax*2]



                and edx,00ffffh
                .else
                mov edx,WFlag

                cmp edx,FALSE
                je _WFT
                mov ebx,offset RegTable
                and al,38h
                shr al,3
                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag
                .if  ecx==TRUE
                shr edx,8
                and edx,0ffffh
                .endif
                jmp _end
_WFT:              
                mov ebx,offset ByteRegTable
                and al,38h
                shr al,3
                mov dx,word ptr [ebx+eax*2]
                and edx,00ffffh
                .endif
_end:           mov dword ptr SecondOp,edx
NotReg:         mov al,byte ptr [esi]

                and al,07h
                cmp al,04h
                je _sib
                inc esi
                mov eax,dword ptr [esi]
                dec esi
                mov x,eax
                call Binary
                mov ecx,offset FirstOp
                call BWDPtr
                mov byte ptr [ecx],"["
                inc ecx
                mov ebx,offset bufferSize
_nextBo8:       mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [ecx],al
                inc ecx

                cmp al,0
                jne _nextBo8
                dec ecx
                mov word ptr [ecx],"[]"
                add ecx,2
                mov al,byte ptr [esi]
                mov ebx,offset RegTable
                and al,07h

                and eax,00ffh

                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                add ecx,3
                mov al,"]"
                and eax,00ffh
                mov dword ptr [ecx],eax
                add esi,5
                ret  
_sib:           xor eax,eax
                inc esi

                inc esi
                mov eax,dword ptr [esi]
                dec esi
                mov x,eax
                call Binary
                mov ebx,offset bufferSize
                mov ecx,offset FirstOp
                call BWDPtr
                mov byte ptr [ecx],"["
                inc ecx
_nextbs8:       mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [ecx],al

                inc ecx
                cmp al,0
                jne _nextbs8
                dec ecx
                mov byte ptr [ecx],"]"
                inc ecx 
                xor eax,eax
                mov al,byte ptr [esi]
                mov byte ptr [ecx],"["
                inc ecx
                and al,07h
                cmp al,05h
                je _L015  ;no base
                mov ebx,offset RegTable
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                xor eax,eax

                mov al,byte ptr [esi]
                add ecx,3
                shr al,3
                and al,07h
                cmp al,04h
                je _L016      ;no indexreg
                mov byte ptr [ecx],"+"

                inc ecx
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                xor eax,eax
                mov al,byte ptr [esi]
                add ecx,3
                shr al,6
                and al,03h
                jz _L016  ;index=0
                dec al
                mov ebx,offset IndexTable
                xor edx,edx
                mov dh,byte ptr [ebx+eax]
                mov dl,"*"
                mov dword ptr [ecx],edx

                add ecx,2
_L016:          mov byte ptr  [ecx],"]"

                inc ecx
                add esi,5
                mov byte ptr [ecx],0               
                ret
_L015:            
                xor eax,eax
                dec ecx
                mov eax,"pbe["
                mov dword ptr [ecx],eax
                add ecx,4
                mov ax,"[]"
                mov word ptr [ecx],ax
                add ecx,2
                xor eax,eax
                mov al,byte ptr [esi]
                shr al,3

                and al,07h
                cmp al,04h
                je _L019
                mov ebx,offset RegTable
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [ecx],edx
                add ecx,3
                mov al,byte ptr [esi]    
                shr al,6
                and al,03h
                jz _L019  ;index=0
                dec al
                mov ebx,offset IndexTable
                xor edx,edx
                mov dh,byte ptr [ebx+eax]
                mov dl,"*"
                mov dword ptr [ecx],edx
                add ecx,2
_L019:          mov byte ptr  [ecx],"]"
                inc ecx

                add esi,5
                mov byte ptr [ecx],0                
                ret
_10 endp
_11 proc

                xor eax,eax
                mov ecx,ModCopRmFlag
                cmp ecx,FALSE
                jne NotReg
                mov eax,SregFlag
                .if eax==FALSE 
                mov al,byte ptr [esi]
                mov edx,WFlag
                cmp WFlag,FALSE
                je _WFF1

                mov ebx,offset RegTable
                and al,38h
                shr al,3

                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag
                cmp ecx,TRUE
                jne _L1
                shr edx,8
                jmp _L1
                .else
                xor eax,eax
                mov al,byte ptr [esi]
                and al,38h
                mov ebx,offset SregTable
                shr al,3
                mov dx,word ptr [ebx+eax*2]
                and edx,00ffffh
                jmp _L1 
                .endif
_WFF1:          mov ebx,offset ByteRegTable
                and al,38h

                shr al,3
                mov dx,word ptr [ebx+eax*2]
                and edx,00ffffh                 
_L1:            mov dword ptr SecondOp,edx
NotReg:         mov edx,WFlag
                cmp edx,FALSE
                je _WFF2
                mov al,byte ptr [esi]
                and al,7h
                mov ebx,offset RegTable


                mov edx,dword ptr [ebx+eax*4]
                mov ecx,prefSizeOpFlag

                .if ecx==TRUE
                shr edx,8
                .endif
                jmp _end
_WFF2:          mov ebx,offset ByteRegTable
                mov al,byte ptr [esi]
                and al,7h
                mov dx,word ptr [ebx+eax*2]
                and edx,00ffffh                
_end:           mov dword ptr FirstOp,edx  
                inc esi
                ret
_11 endp
_SysReg proc        ;enter esi-ModReg/CopRm

                xor eax,eax
                .if DFlag==FALSE
                xor eax,eax
                mov al,byte ptr [esi]
                and al,38h
                .if CrFlag==TRUE
                mov ebx,offset CrRegTable
                .else
                mov ebx,offset DrRegTable
                .endif
                shr al,3
                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [edi],edx
                add edi,3
                mov byte ptr [edi],","
                inc edi
                mov al,byte ptr [esi]
                and al,7h
                mov ebx,offset RegTable

                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [edi],edx
                add edi,3
                mov word ptr [edi],00dh
                inc edi  
                inc esi
                ret
                .else
                xor eax,eax
                mov al,byte ptr [esi]
                and al,7h
                mov ebx,offset RegTable

                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [edi],edx
                add edi,3
                mov byte ptr [edi],","
                inc edi
                xor eax,eax
                mov al,byte ptr [esi]
                and al,38h
                .if CrFlag==TRUE
                mov ebx,offset CrRegTable
                .else
                mov ebx,offset DrRegTable
                .endif
                shr al,3

                mov edx,dword ptr [ebx+eax*4]
                mov dword ptr [edi],edx

                add edi,3
                mov word ptr [edi],00dh
                inc edi  

                inc esi
                ret
                .endif
_SysReg endp
_Name proc
                mov eax,cop
                mov ebx,useTable.NamesOffs
                mov ebx,dword ptr [ebx+eax*4]
                mov edx,offset names
                add ebx,edx
_nextSymj:      mov al,byte ptr [ebx]
                inc ebx
                mov byte ptr [edi],al
                inc edi
                test al,al
                jne _nextSymj
                dec edi
                ret
_Name endp
end start
