; -----------------------------------------------------------------------------
;   File: wordle.s
;   Description: Your very first SNES game!
; -----------------------------------------------------------------------------

; ----- Assembler Directives --------------------------------------------------
.p816                            ; Enable native mode
.i16                             ; Set index registers to 16-bit
.a8                              ; Set accumulator register to 8-bit
; -----------------------------------------------------------------------------

; -----------------------------------------------------------------------------
;   This is where the magic happens
; -----------------------------------------------------------------------------
.CODE
.proc   ResetHandler             ; The program entry point
        sei                      ; Disable interrupts
        clc                      ; Clear the carry flag and...
        xce                      ;    switch to native mode

        lda #$81                 ; Enable...
        sta $4200                ;    non-maskable interrupts

        jmp GameLoop             ; Jump to the game loop
.endproc

.proc   GameLoop                 ; The game loop
        wai                      ; Wait for an NMI interrupt
        brk $34 ; Meow
        jmp GameLoop             ; Restart the game loop
.endproc

.proc   NMIHandler               ; The NMI interrupt handler, called every frame
        lda $4210                ; Read the NMI status
        rti                      ; Return to the game loop
.endproc

.proc   BRKHandler               ; The BRK interrupt handler
        rti                      ; Return to the game loop
.endproc

; -----------------------------------------------------------------------------
;   Native interrupt and reset vectors
; -----------------------------------------------------------------------------
.segment "VECTOR_NATIVE"
;       COP,        BRK,          ABORT
.addr   $0000,      BRKHandler,   $0000
;       NMI,        UNUSED,       IRQ
.addr   NMIHandler, $0000,        $0000

; -----------------------------------------------------------------------------
;   Emulated interrupt and reset vectors
; -----------------------------------------------------------------------------
.segment "VECTOR_EMULATED"
;       COP,        UNUSED,       ABORT,
.addr   $0000,      $0000,        $0000
;       NMI,        RESET,        IRQ/BRK
.addr   $0000,      ResetHandler, $0000
