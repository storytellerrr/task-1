; representation.asm
; Demonstrates decimal, ASCII, binary, hexadecimal,
; two's complement, and little-endian representation.

section .data
    title db "DIGITAL REPRESENTATION TOOLKIT", 10
          db "==============================", 10
    title_len equ $ - title

    output db 10
           db "1. Byte value in decimal: 65", 10
           db "2. Word value in hexadecimal: 0x1234", 10
           db "3. Doubleword in hexadecimal: 0x12345678", 10
           db "4. ASCII characters: ABC123", 10
           db "5. Binary representation of 13: 00001101", 10
           db "6. Signed byte -5 as two's complement: 11111011", 10
           db "7. 0x12345678 in little-endian order: 78 56 34 12", 10
    output_len equ $ - output

    byte_value db 65
    word_value dw 0x1234
    dword_value dd 0x12345678
    signed_value db -5

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, title
    mov rdx, title_len
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, output
    mov rdx, output_len
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall
