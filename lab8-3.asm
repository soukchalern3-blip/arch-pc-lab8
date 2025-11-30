%include 'in_out.asm'

SECTION .data
msg db "Результат: ",0

SECTION .text
global _start

_start:
    pop ecx        ; จำนวนอาร์กิวเมนต์
    pop edx        ; ชื่อโปรแกรม  
    sub ecx, 1     ; ลบชื่อโปรแกรมออก
    mov esi, 0     ; ใช้เก็บผลรวม

next:
    cmp ecx, 0     ; ตรวจสอบอาร์กิวเมนต์
    jz _end
    pop eax        ; ดึงอาร์กิวเมนต์
    call atoi      ; แปลงเป็นตัวเลข
    add esi, eax   ; บวกเข้ากับผลรวม
    loop next

_end:
    mov eax, msg
    call sprint
    mov eax, esi
    call iprintLF
    call quit
