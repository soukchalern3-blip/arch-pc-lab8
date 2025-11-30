%include 'in_out.asm'

SECTION .text
global _start

_start:
    pop ecx        ; จำนวนอาร์กิวเมนต์
    pop edx        ; ชื่อโปรแกรม
    sub ecx, 1     ; ลบชื่อโปรแกรมออก

next:
    cmp ecx, 0     ; ตรวจสอบว่ายังมีอาร์กิวเมนต์เหลืออยู่ไหม
    jz _end        ; ถ้าไม่มีแล้วให้ออกจากวงจร
    pop eax        ; ดึงอาร์กิวเมนต์ออกจาก stack
    call sprintLF  ; พิมพ์อาร์กิวเมนต์
    loop next      ; ไปยังอาร์กิวเมนต์ถัดไป

_end:
    call quit
