%include 'in_out.asm'

SECTION .data
msg1 db 'Введите N: ',0h

SECTION .bss
N: resb 10

SECTION .text
global _start
_start:

; แสดงข้อความ "Введите N: "
mov eax, msg1
call sprint

; รับค่า N
mov ecx, N
mov edx, 10
call sread

; แปลง N จาก string เป็น number
mov eax, N
call atoi
mov [N], eax

; องค์กรวงจร
mov ecx, [N]    ; ตัวนับวงจร
label:
    mov [N], ecx
    mov eax, [N]
    call iprintLF  ; แสดงค่าของ N
    loop label     ; ecx=ecx-1 และถ้า ecx != 0 กระโดดไป label

call quit
