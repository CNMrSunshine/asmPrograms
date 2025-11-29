global  _start
extern printf, scanf

section .data
    MSG1 db "Welcome to number guess game!", 0x0a, "Please enter the max num can be generated: "
    LenMSG1 equ $-MSG1
    MSG2 db 0x0a, "Guess a number: "
    LenMSG2 equ $-MSG2
    MSG3 db "Try guess a greater number!", 0x0a
    LenMSG3 equ $-MSG3
    MSG4 db "Try guess a less number!", 0x0a
    LenMSG4 equ $-MSG4
    MSG5 db 0x0a, "Congrats, YOU WON!", 0x0a, "Total attempts: "
    LenMSG5 equ $-MSG5
    RandNum: times 8 db 0x00
    Attempts: times 8 db 0x00
    inFormat db "%d", 0x00
    outFormat db "%d", 0x0a, 0x00 ; %d\n
section .text
_start:
    mov rsi, MSG1
    mov rdx, LenMSG1
    call print
    mov rdi, inFormat
    mov rsi, rsp
    sub rsp, 16 ; 影子空间
    call scanf
    add rsp, 16
rand:
    rdtsc ; 用CPU时钟做伪随机
    xor rdx, rdx
    mov rbx, [rsp] ; 取模随机最大值
    div rbx ; rdx不用清零因为LenMSG1很小
    mov [RandNum], rdx
game:
    mov rsi, MSG2
    mov rdx, LenMSG2
    call print
    mov rdi, inFormat
    mov rsi, rsp
    sub rsp, 16 ; 影子空间
    call scanf
    add rsp, 16
judge:
    inc [Attempts]
    pop rax
    sub rsp, 8 ; 对齐栈
    cmp rax, [RandNum]
    je win ; 等于目标数 获胜
    jl less ; 小于目标数
greater:
    mov rsi, MSG4
    mov rdx, LenMSG4
    call print
    jmp game
less:
    mov rsi, MSG3
    mov rdx, LenMSG3
    call print
    jmp game
win:
    mov rsi, MSG5
    mov rdx, LenMSG5
    call print
    mov rdi, outFormat
    mov rsi, [Attempts]
    call printf
exit:
    mov rax, 60
    mov rdi, 0
    syscall

print:
    mov rax, 1 ; write
    mov rdi, 1 ; stdout
    syscall
    ret