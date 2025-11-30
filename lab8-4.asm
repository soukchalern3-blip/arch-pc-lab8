%include 'in_out.asm'

SECTION .data
msg db "Результат: ",0
func_msg db "Функция: f(x)=x+12",0

SECTION .text
global _start

_start:
    pop ecx        ; จำนวนอาร์กิวเมนต์
    pop edx        ; ชื่อโปรแกรม
    sub ecx, 1     ; ลบชื่อโปรแกรมออก
    mov esi, 0     ; ใช้เก็บผลรวม f(x)

    ; แสดงฟังก์ชันที่ใช้
    mov eax, func_msg
    call sprintLF

next:
    cmp ecx, 0     ; ตรวจสอบอาร์กิวเมนต์
    jz _end
    pop eax        ; ดึงอาร์กิวเมนต์ (x)
    call atoi      ; แปลงเป็นตัวเลข
    
    ; คำนวณ f(x) = x + 12
    add eax, 12    ; eax = x + 12
    
    add esi, eax   ; บวกผลลัพธ์เข้ากับผลรวม
    loop next

_end:
    mov eax, msg
    call sprint
    mov eax, esi
    call iprintLF
    call quit
