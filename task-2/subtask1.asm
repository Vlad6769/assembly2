%include "../include/io.mac"

; declare your structs here

    ;struct date {
    ;    uint8_t day;
    ;    uint8_t month;
    ;    uint16_t year;
    ;};

struc date
    .day: resb 1
    .month: resb 1
    .year: resw 1
endstruc

    ;struct event {
    ;    char name[31];
    ;    uint8_t valid;
    ;    struct date date;
    ;};

struc event
    .name: resb 31
    .valid: resb 1
    ;.ceva: resb 1
    .date: resb date_size
endstruc

section .data
    ; vector pentru max de zile ale fiecarei luni
    day_each_month db 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31
    fmt db "%d", 10, 0

section .text
    global check_events
    extern printf

check_events:
    ;; DO NOT MODIFY
    enter 0,0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    ; initializam registrii
    xor eax,eax
    xor edx,edx
    mov edx,0
    mov eax,0
    xor esi,esi
    xor edi,edi
    mov esi,0

    ; incepem verificarea pentru validare
    verificare:
    cmp esi,ecx
    je out;

    imul edi,esi,event_size

    ; verificam anii
    movzx eax, word [ebx + edi + event.date + date.year]
    cmp eax,2030
    jg invalid;
    cmp eax,1990
    jl invalid;

    ; verificam lunile
    movzx eax, byte [ebx + edi + event.date + date.month]
    cmp eax,1
    jl invalid;
    cmp eax,12
    jg invalid;

    ; aici identific ziua in care e eventu
    ; si identific in vectorul de zile
    ; max de zile din luna in care e eventu
    movzx eax, byte [ebx + edi + event.date + date.day]
    movzx edx, byte [ebx + edi + event.date + date.month]
    dec edx
    push esi
    movzx esi, byte [day_each_month + edx]
    cmp eax,esi
    pop esi
    jg invalid;
    cmp eax,1
    jl invalid;
    ; daca e valid
    mov byte [ebx + edi + event.valid],1
    inc esi
    jmp verificare;

    ; daca e invalid
    invalid:
    mov byte [ebx + edi + event.valid],0
    inc esi
    jmp verificare;

    ; aici am terminat yey
    out:
    ;push ecx
    ;push ebx
    ;add esp,8

    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY