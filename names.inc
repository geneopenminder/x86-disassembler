NameTable struct
	dd offset Names._add	;0
	dd offset Names._add
	dd offset Names._add
	dd offset Names._add
	dd offset Names._add 	;4
	dd offset Names._add
	dd offset Names._push
	dd offset Names._pop     ;7
	dd offset Names._or 
	dd offset Names._or
	dd offset Names._or
	dd offset Names._or	;0b
	dd offset Names._or
	dd offset Names._or
	dd 0	;0e
	dd offset Names._pop
	dd offset Names._adc
	dd offset Names._adc
	dd offset Names._adc     ;12
	dd offset Names._adc
	dd offset Names._adc     ;14
	dd offset Names._adc
	dd offset Names._push
	dd offset Names._pop	;17
	dd offset Names._sbb
	dd offset Names._sbb
	dd offset Names._sbb
	dd offset Names._sbb     ;1b
	dd offset Names._sbb
	dd offset Names._sbb
	dd offset Names._push
	dd offset Names._pop     ;1f
	dd offset Names._and 
	dd offset Names._and
	dd offset Names._and
	dd offset Names._and	;23
	dd offset Names._and
	dd offset Names._and
	dd offset Names._and
	dd offset Names._daa   ;27
	dd offset Names._sub
	dd offset Names._sub
	dd offset Names._sub
	dd offset Names._sub
	dd offset Names._sub
	dd offset Names._sub
	dd 0	;2e
	dd offset Names._das
	dd offset Names._xor     ;30
	dd offset Names._xor
	dd offset Names._xor
	dd offset Names._xor	;33
	dd offset Names._xor
	dd offset Names._xor
	dd 0
	dd offset Names._aaa     ;37
	dd offset Names._cmp
	dd offset Names._cmp
	dd offset Names._cmp
	dd offset Names._cmp
	dd offset Names._cmp
	dd offset Names._cmp	;3d
	dd 0
	dd offset Names._aas
	dd offset Names._inc     ;40
	dd offset Names._inc
	dd offset Names._inc
	dd offset Names._inc
	dd offset Names._inc
	dd offset Names._inc
      dd offset Names._inc 
	dd offset Names._inc	;47
	dd offset Names._dec
	dd offset Names._dec
	dd offset Names._dec
	dd offset Names._dec
	dd offset Names._dec
	dd offset Names._dec
	dd offset Names._dec
      dd offset Names._dec        ;4f 
	dd offset Names._push	;50
	dd offset Names._push
	dd offset Names._push
	dd offset Names._push
	dd offset Names._push
	dd offset Names._push     ;55
	dd offset Names._push
	dd offset Names._push
	dd offset Names._pop	;58
	dd offset Names._pop
	dd offset Names._pop
	dd offset Names._pop
	dd offset Names._pop
	dd offset Names._pop
	dd offset Names._pop
	dd offset Names._pop    ;5f
	dd offset Names._pusha	;60
	dd offset Names._popa
	dd offset Names._bound	;62
	dd offset Names._arpl
	dd offset Names._xor	;64	
	dd offset Names._xor
	dd 0
	dd 0
	dd offset Names._push
	dd offset Names._imul	;69
	dd offset Names._push
	dd offset Names._imul
	dd offset Names._ins
	dd offset Names._ins	;6d
	dd offset Names._outs
	dd offset Names._outs
	dd offset Names._jo
	dd offset Names._jna	;71
	dd offset Names._jb
	dd offset Names._jnb
	dd offset Names._je
	dd offset Names._jne
	dd offset Names._jbe
	dd offset Names._jnbe
	dd offset Names._js 	;78
	dd offset Names._jns
	dd offset Names._jp
	dd offset Names._jnp
	dd offset Names._jl
	dd offset Names._jnl
	dd offset Names._jle
	dd offset Names._jnle
	dd offset Names._80    ;80
	dd offset Names._80
	dd offset Names._80
	dd offset Names._80
	dd offset Names._test	;84
	dd offset Names._test
	dd offset Names._xchg
	dd offset Names._xchg
	dd offset Names._mov	;88
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov     ;8c
	dd offset Names._lea
	dd offset Names._mov
	dd offset Names._8f
	dd offset Names._nop     ;90
	dd offset Names._xchg	;91
	dd offset Names._xchg
	dd offset Names._xchg
	dd offset Names._xchg
	dd offset Names._xchg
	dd offset Names._xchg
	dd offset Names._xchg	;97
	dd offset Names._cbw
	dd offset Names._cwde
	dd offset Names._call
	dd offset Names._wait	;9b
	dd offset Names._pushf
	dd offset Names._popf
	dd offset Names._sahf
	dd offset Names._lahf	;9f
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._movs
	dd offset Names._movs	;a5
	dd offset Names._cmps
	dd offset Names._cmps
	dd offset Names._test
	dd offset Names._test
	dd offset Names._stos	;aa
	dd offset Names._stos
	dd offset Names._lods 
	dd offset Names._lods
	dd offset Names._scas	;ae
	dd offset Names._scas
	dd offset Names._mov 	;b0
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov	;bf
	dd offset Names._d0
	dd offset Names._d0
	dd offset Names._ret_n
	dd offset Names._ret_n
	dd offset Names._les
	dd offset Names._lds	;c5
	dd offset Names._c6
	dd offset Names._c6
	dd offset Names._enter
	dd offset Names._leave 
	dd offset Names._ret_f
	dd offset Names._ret_f	;cb
	dd offset Names._int3
	dd offset Names._int
	dd offset Names._into
	dd offset Names._iret	;cf
	dd offset Names._d0
	dd offset Names._d0
	dd offset Names._d2
	dd offset Names._d2	;d3
	dd offset Names._aam
	dd offset Names._aad
	dd 0
	dd offset Names._xlat	;d7
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0     ;;dd
	dd 0
	dd 0	;df
	dd offset Names._loopnz 
	dd offset Names._loopz
	dd offset Names._loop
	dd 0
	dd offset Names._in	;e4
	dd offset Names._in
	dd offset Names._out
	dd offset Names._out
	dd offset Names._call 	;e8
	dd offset Names._jmp
	dd offset Names._jmp     ;ea
	dd offset Names._jmp
	dd offset Names._in_dx
	dd offset Names._in_dx	;ed
	dd offset Names._out
	dd offset Names._out
	dd offset Names._lock
	dd 0
	dd offset Names._repe
	dd offset Names._repne	;f3
	dd offset Names._hlt
	dd offset Names._cmc
	dd offset Names._f6     ;f6
	dd offset Names._f6
	dd offset Names._clc
	dd offset Names._stc
	dd offset Names._cli	;fa
	dd offset Names._sti
	dd offset Names._cld
	dd offset Names._std
	dd offset Names._ff
	dd offset Names._ff     ;ff
NameTable ends
NameTable0fh struct
	dd offset Names._000fh               	;0
	dd offset Names._010fh
	dd offset Names._lar
	dd offset Names._lsl
	dd 0                	;4
	dd 0
	dd offset Names._clts
	dd 0     ;7
	dd offset Names._invd 
	dd offset Names._wbinvd
	dd 0
	dd offset Names._ud2	;0b
	dd 0
	dd 0
	dd 0	;0e
	dd 0
	dd 0
	dd 0
	dd 0     ;12
	dd 0
	dd 0     ;14
	dd 0
	dd 0
	dd 0	;17
	dd 0
	dd 0
	dd 0
	dd 0     ;1b
	dd 0
	dd 0
	dd 0
	dd 0     ;1f
	dd offset Names._mov 
	dd offset Names._mov
	dd offset Names._mov
	dd offset Names._mov	;23
	dd 0
	dd 0
	dd 0
	dd 0   ;27
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0	;2e
	dd 0
	dd offset Names._wrmsr     ;30
	dd offset Names._rdtsc
	dd offset Names._rdmsr
	dd offset Names._rdpmc	;33
	dd 0
	dd 0
	dd 0
	dd 0     ;37
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0   ;3d
	dd 0
	dd 0
	dd offset Names._cmovo     ;40
	dd offset Names._cmovno
	dd offset Names._cmovc
	dd offset Names._cmovnc
	dd offset Names._cmove
	dd offset Names._cmovne
      dd offset Names._cmovbe 
	dd offset Names._cmovnbe	;47
	dd offset Names._cmovs
	dd offset Names._cmovns
	dd offset Names._cmovp
	dd offset Names._cmovne
	dd offset Names._cmovl
	dd offset Names._cmovnl
	dd offset Names._cmovle
      dd offset Names._cmovnle       ;4f 
	dd 0	;50
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0     ;55
	dd 0
	dd 0
	dd 0	;58
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0    ;5f
	dd 0	;60
	dd 0
	dd 0	;62
	dd 0
	dd 0	;64	
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0	;69
	dd 0
	dd 0
	dd 0
	dd 0	;6d
	dd 0
	dd 0
	dd 0
	dd 0	;71
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0 	;78
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0      ;7f
	dd offset Names._jo
	dd offset Names._jna	;81
	dd offset Names._jb
	dd offset Names._jnb
	dd offset Names._je
	dd offset Names._jne
	dd offset Names._jbe
	dd offset Names._jnbe
	dd offset Names._js 	;88
	dd offset Names._jns
	dd offset Names._jp
	dd offset Names._jnp
	dd offset Names._jl
	dd offset Names._jnl
	dd offset Names._jle
	dd offset Names._jnle
	dd offset names._seto     ;90
	dd offset Names._setna	;91
	dd offset Names._setb
	dd offset Names._setnb
	dd offset Names._sete
	dd offset Names._setne
	dd offset Names._setbe
	dd offset Names._setnbe	;97
	dd offset Names._sets
	dd offset Names._setns
	dd offset Names._setp
	dd offset Names._setnp	;9b
	dd offset Names._setl
	dd offset Names._setnl
	dd offset Names._setle
	dd offset Names._setnle	;9f
	dd 0 
      dd offset Names._pop
	dd offset Names._cpuid
	dd offset Names._bt
	dd offset Names._shld
	dd offset Names._shld_cl     	;a5
	dd 0
	dd 0
	dd 0
	dd offset Names._pop
	dd 0               	;aa
	dd offset Names._bts 
	dd offset Names._shrd 
	dd offset Names._shrd_cl
	dd 0               	;ae
	dd offset Names._imul
	dd offset Names._cmpxchg 	;b0
	dd offset Names._cmpxchg
	dd offset Names._lss
	dd offset Names._btr
	dd offset Names._lfs
	dd offset Names._lgs           ;b5
	dd offset Names._movzx
	dd offset Names._movzx
	dd 0
	dd 0
	dd offset Names._ba0fh         ;ba
	dd offset Names._btc
	dd offset Names._bsf
	dd offset Names._bsr
	dd offset Names._movsx
	dd offset Names._movsx       	;bf
	dd offset Names._xadd
	dd offset Names._xadd
	dd 0
	dd 0
	dd 0
	dd 0               	;c5
	dd 0
	dd 0
	dd offset Names._bswap
	dd offset Names._bswap 
	dd offset Names._bswap
	dd offset Names._bswap	;cb
	dd offset Names._bswap
	dd offset Names._bswap
	dd offset Names._bswap
	dd offset Names._bswap	;cf
	dd 0
	dd 0
	dd 0
	dd 0               	;d3
	dd 0
	dd 0
	dd 0
	dd offset Names._xlat	;d7
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0     ;;dd
	dd 0
	dd 0	;df
	dd 0 
	dd 0
	dd 0
	dd 0
	dd 0	;e4
	dd 0
	dd 0
	dd 0
	dd 0 	;e8
	dd 0
	dd 0    ;ea
	dd 0
	dd 0
	dd 0	;ed
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0	;f3
	dd 0
	dd 0
	dd 0     ;f6
	dd 0
	dd 0
	dd 0
	dd 0	;fa
	dd 0
	dd 0
	dd 0
	dd 0
	dd 0     ;ff
NameTable0fh ends
Names struc
_call   db "call ",0
_bound  db "bound ",0
_and    db "and ",0
_mov    db "mov ",0
_aaa    db "aaa",0
_aas    db "aas",0
_aad    db "aad",0
_aam    db "aam",0
_add    db "add ",0
_adc    db "adc ",0
_arpl   db "arpl ",0
_cbw    db "cbw",0
_cwde   db "cwde",0
_clc    db "clc",0
_cld    db "cld",0
_cli    db "cli",0
_cmp    db "cmp ",0
_cmc    db "cmc",0
_cmps  db "cmps",0
_dec    db "dec ",0
_daa    db "daa",0
_das    db "das",0
_enter  db "enter ",0
_hlt    db "hlt",0
_imul   db "imul ",0
_inc    db "inc ",0
_in     db "in ",0
_in_dx  db "in_dx ",0
_ins    db "ins",0
_int    db "int ",0
_into   db "into",0
_int3   db "int3",0
_iret   db "iret",0
_jo     db "jo ",0
_jna    db "jna ",0
_jb     db "jb ",0
_jnb    db "jnb ",0
_je     db "je ",0
_jne    db "jne ",0
_jbe    db "jbe ",0
_jnbe   db "jnbe ",0
_js     db "js ",0
_jns    db "jns ",0
_jp     db "jp ",0
_jnp    db "jnp ",0
_jl     db "jl ",0
_jnl    db "jnl ",0
_jle    db "jle ",0
_jnle   db "jnle ",0
_jmp    db "jmp ",0
_lahf   db "lahf",0
_les    db "les ",0
_lds    db "lds ",0
_lea    db "lea ",0
_leave  db "leave",0
_lock   db "lock",0
_lods   db "lods",0
_loop   db "loop ",0
_loopnz db "loopnz ",0
_loopz  db "loopz ",0
_movs   db "movs",0
_nop    db "nop",0
_or     db "or ",0
_out    db "out ",0
_outs   db "outs",0
_pop    db "pop ",0
_popa   db "popa",0
_popf   db "popf",0
_push   db "push ",0
_pusha  db "pusha",0
_pushf  db "pushf",0
_repe   db "repe",0
_repne  db "repne",0
_ret_n  db "ret near ",0
_ret_f  db "ret far ",0
_sahf   db "sahf",0
_sbb    db "sbb ",0
_sub    db "sub ",0
_scas   db "scas",0
_stc    db "stc",0
_std    db "std",0
_sti    db "sti",0
_stos   db "stos",0
_test   db "test ",0,0,0
_wait   db "wait",0
_xlat   db "xlat",0
_xor    db "xor ",0
_xchg   db "xchg ",0
_cmpxchg    db "cmpxchg ",0
_bsf    db "bsf ",0
_bsr    db "bsr ",0
_bswap  db "bwswap ",0
_bt     db "bt ",0
_btc    db "btc ",0
_btr    db "btr ",0
_bts    db "bts ",0
_cpuid  db "cpuid",0
_invd   db "invd",0
_lar    db "lar ",0
_lgs    db "lgs ",0
_lfs    db "lfs ",0
_lss    db "lss ",0
_lsl    db "lsl ",0
_movsx  db "movsx ",0
_movzx  db "movzx ",0
_rdmsr  db "rdmsr",0
_rdtsc  db "rdtsc",0
_rdpmc  db "rdpmc",0
_seto   db "seto ",0
_setna  db "setna ",0
_setb   db "setb ",0
_setnb  db "setnb ",0
_sete   db "sete ",0
_setne  db "setne ",0
_setbe  db "setbe ",0
_setnbe db "senbe ",0
_sets   db "sets ",0
_setns  db "setns ",0
_setp   db "setp ",0
_setnp  db "setnp ",0
_setl   db "setl ",0
_setnl  db "setnl ",0
_setle  db "setle ",0
_setnle db "setnle ",0
_shld   db "shld ",0
_shld_cl    db "shld_cl ",0
_shrd   db "shrd ",0
_shrd_cl    db "shrd_cl ",0
_ud2    db "ud2",0
_wbinvd db "wbinvd",0
_wrmsr  db "wrmsr",0
_xadd   db "xadd ",0
_cmovo  db "cmovo ",0
_cmovno db "cmovno ",0
_cmovc  db "cmovc ",0
_cmovnc db "cmovnc ",0
_cmove  db "cmove ",0
_cmovne db "cmovne ",0
_cmovbe db "cmovbe ",0
_cmovnbe    db "cmovnbe ",0
_cmovs  db "cmovs ",0
_cmovns db "cmovns ",0
_cmovp  db "cmovp ",0
_cmovnp db "cmovnp ",0
_cmovl  db "cmovl ",0
_cmovnl db "cmovnl ",0
_cmovle db "cmovle ",0
_cmovnle    db "cmovnle ",0
_clts   db "clts",0       
_80     db "add ",0,0,0,0
        db "or ",0,0,0,0,0
        db "adc ",0,0,0,0
        db "sbb ",0,0,0,0
        db "and ",0,0,0,0
        db "sub ",0,0,0,0
        db "xor ",0,0,0,0
        db "cmp ",0,0,0,0
_8f     db "pop ",0,0,0,0
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
_c6     db "mov ",0,0,0,0
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
        db "00000000"
_d0     db "rol ",0,0,0,0
        db "ror ",0,0,0,0        
        db "rcl ",0,0,0,0        
        db "rcr ",0,0,0,0        
        db "sal ",0,0,0,0        
        db "shr ",0,0,0,0        
        db "00000000"        
        db "sar ",0,0,0,0        
_d2     db "rol_cl ",0
        db "ror_cl ",0        
        db "rcl_cl ",0        
        db "rcr_cl ",0        
        db "sal_cl ",0        
        db "shr_cl ",0        
        db "00000000"        
        db "sar_cl ",0        
_f6     db "test ",0,0,0
        db "00000000"        
        db "not ",0,0,0,0        
        db "neg ",0,0,0,0        
        db "mul ",0,0,0,0        
        db "imul ",0,0,0        
        db "div ",0,0,0,0        
        db "idiv ",0,0,0        
_ff     db "inc ",0,0,0,0
        db "dec ",0,0,0,0
        db "call ",0,0,0
        db "call_p ",0
        db "jmp ",0,0,0,0
        db "jmp_p ",0,0
        db "push ",0,0,0
        db "00000000"
_ba0fh  db "00000000"
        db "00000000"        
        db "00000000"        
        db "00000000"        
        db "bt ",0,0,0,0,0        
        db "bts ",0,0,0,0        
        db "btr ",0,0,0,0        
        db "btc ",0,0,0,0
_c70fh  db "00000000"
        db "cmpxchg "        
        db 0,"0000000"        
        db "00000000"        
        db "00000000"        
        db "00000000"        
        db "00000000"        
        db "00000000"
_000fh  db "sldt ",0,0,0
        db "str ",0,0,0,0
        db "lldt ",0,0,0
        db "ltr ",0,0,0,0
        db "verr ",0,0,0
        db "verw ",0,0,0
        db "00000000"
        db "0000000"        
_010fh  db "sgdt ",0,0,0
        db "sidt ",0,0,0
        db "lgdt ",0,0,0
        db "lidt ",0,0,0
        db "smsw ",0,0,0
        db "00000000"
        db "lmsw ",0,0,0
        db "invlpg ",0
Names ends 