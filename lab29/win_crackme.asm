bits 64
default rel

section .data
    caption_ok   db "System Programming Lab 29", 0
    text_ok      db "ACCESS GRANTED! License key verified successfully.", 0

    caption_fail db "Security Alert", 0
    text_fail    db "ACCESS DENIED! Invalid license key.", 0

section .text
    global Start
    extern MessageBoxA
    extern ExitProcess

check_license:
    push rbp
    mov rbp, rsp
    sub rsp, 32

    cmp ecx, 0x1337
    jne .invalid_key

.valid_key:
    xor rcx, rcx
    lea rdx, [text_ok]
    lea r8, [caption_ok]
    mov r9d, 0x40
    call MessageBoxA
    jmp .done

.invalid_key:
    xor rcx, rcx
    lea rdx, [text_fail]
    lea r8, [caption_fail]
    mov r9d, 0x10
    call MessageBoxA

.done:
    add rsp, 32
    pop rbp
    ret

Start:
    sub rsp, 40
    mov ecx, 0x0001
    call check_license
    xor ecx, ecx
    call ExitProcess