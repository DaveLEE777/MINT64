[ORG 0x00]
[BITS 16]

SECTION .text
jmp 0x1000:START

SECTORCOUNT: dw 0x0000
TOTALSECTORCOUNT equ 1024

START:
    mov ax, cs
    mov ds, ax
    mov ax, 0xB800
    mov es, ax

    %assign i 0
    %rep TOTALSECTORCOUNT
        %assign i i + 1
        mov ax, 2
        mul word [SECTORCOUNT]
        mov si, ax

        ; i mod 10 계산을 따로
        %assign digit (i - ((i / 10) * 10))
        mov al, '0' + digit
        mov [es:si + 320], al

        add word [SECTORCOUNT], 1

        %if i = TOTALSECTORCOUNT
            jmp $
        %else
            db 0xEA          ; far jmp opcode
            dw 0x0000        ; offset
            dw 0x1000 + (i * 0x20)
        %endif

        ; padding 계산도 단순화
        %assign pad (512 - (($ - $$) - ((($ - $$) / 512) * 512)))
        times pad db 0
    %endrep
