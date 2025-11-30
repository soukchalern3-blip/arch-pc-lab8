; =======================================================
; Файл in_out.asm
; =======================================================
%ifndef IN_OUT_ASM
%define IN_OUT_ASM

; ---------------------------------------
; Системные вызовы
SYS_WRITE   equ 4
SYS_READ    equ 3
SYS_EXIT    equ 1
STDOUT      equ 1
STDIN       equ 0

; ---------------------------------------
; Вывод строки
; вход: eax = адрес строки
sprint:
    push edx
    push ecx
    push ebx
    push eax

    mov ecx, eax    ; адрес строки
    call slen       ; получаем длину строки

    mov edx, eax    ; длина строки
    mov eax, SYS_WRITE
    mov ebx, STDOUT
    int 0x80

    pop eax
    pop ebx
    pop ecx
    pop edx
    ret

; ---------------------------------------
; Вывод строки с переводом строки
; вход: eax = адрес строки
sprintLF:
    call sprint

    push eax
    mov eax, 0Ah    ; символ перевода строки
    push eax
    mov eax, esp    ; адрес символа в стеке
    call sprint
    pop eax
    pop eax
    ret

; ---------------------------------------
; Длина строки
; вход: eax = адрес строки
; выход: eax = длина строки
slen:
    push ebx
    mov ebx, eax

.next:
    cmp byte [ebx], 0
    jz .finished
    inc ebx
    jmp .next

.finished:
    sub ebx, eax
    mov eax, ebx
    pop ebx
    ret

; ---------------------------------------
; Ввод строки
; вход: ecx = адрес буфера, edx = длина буфера
sread:
    push eax
    push ebx

    mov eax, SYS_READ
    mov ebx, STDIN
    int 0x80

    pop ebx
    pop eax
    ret

; ---------------------------------------
; Преобразование строки в число
; вход: eax = адрес строки
; выход: eax = число
atoi:
    push ebx
    push ecx
    push edx
    push esi

    mov esi, eax    ; адрес строки
    mov eax, 0      ; итоговое число
    mov ecx, 0      ; счётчик

.multiplyLoop:
    xor ebx, ebx
    mov bl, [esi+ecx]   ; текущий символ
    
    cmp bl, '0'
    jl .finished
    cmp bl, '9'
    jg .finished
    cmp bl, 0Ah     ; конец строки
    je .finished
    cmp bl, 0       ; конец строки
    jz .finished

    sub bl, '0'     ; преобразуем символ в число
    add eax, eax    ; eax * 2
    mov edx, eax    ; сохраняем eax*2
    add eax, eax    ; eax * 4
    add eax, eax    ; eax * 8
    add eax, edx    ; eax * 10 (8+2)

    add eax, ebx    ; добавляем текущую цифру
    inc ecx
    jmp .multiplyLoop

.finished:
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret

; ---------------------------------------
; Вывод числа
; вход: eax = число
iprint:
    push eax
    push ecx
    push edx
    push esi

    mov ecx, 0      ; счётчик цифр

.divideLoop:
    inc ecx
    mov edx, 0
    mov esi, 10
    idiv esi        ; eax = eax/10, edx = остаток
    add edx, '0'    ; преобразуем в символ
    push edx        ; сохраняем в стек
    cmp eax, 0
    jnz .divideLoop

.printLoop:
    dec ecx
    mov eax, esp    ; адрес символа в стеке
    call sprint
    pop eax         ; убираем символ из стека
    cmp ecx, 0
    jnz .printLoop

    pop esi
    pop edx
    pop ecx
    pop eax
    ret

; ---------------------------------------
; Вывод числа с переводом строки
; вход: eax = число
iprintLF:
    call iprint

    push eax
    mov eax, 0Ah    ; символ перевода строки
    push eax
    mov eax, esp    ; адрес символа в стеке
    call sprint
    pop eax
    pop eax
    ret

; ---------------------------------------
; Завершение программы
quit:
    mov eax, SYS_EXIT
    mov ebx, 0
    int 0x80
    ret

%endif

