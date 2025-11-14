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

section .text
    global sort_events
    extern printf

sort_events:
    ;; DO NOT MODIFY
    enter 0, 0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    xor eax,eax
    xor edx,edx ; initializam datele
    xor esi,esi
    xor edi,edi
    mov ecx,0

    mov esi,-1

    ; sortez evenimentele dupa valid/nevalid
    cautare_0: ; imi cauta evenimentele nevalide
    inc esi
    cmp esi, [ebp + 12] ; se verifica daca am ajuns la final (toate au fost valide)
    je resetare_date;
    mov ecx,esi
    imul edi,esi,event_size
    movzx eax, byte [ebx + edi + event.valid] ; verific daca e valid 
    cmp eax,1
    je cautare_0;
    lea eax, [ebx + edi] ; pastrez adresa evenimentului nevalid gasit
    jmp cautare_1;

    cautare_1: 
    ; daca ajung aici inseamna ca am gasit un eveniment nevalid
    ; acum fac acelasi lucru in cautarea unui eveniment valid ulterior
    inc esi
    cmp esi, [ebp + 12]
    je resetare_date;
    imul edi,esi,event_size
    movzx edx, byte [ebx + edi + event.valid]
    cmp edx, 0
    je cautare_1;
    lea edx, [ebx + edi] ; aici retin adresa acelui eveniment
    jmp schimb;

    ; aici fac schimbarea de adrese folosind stiva ca si loc de
    ; stocare temporara a unui event
    schimb:
    ; salvez ce aveam inainte in registrii pe stiva
    push ecx
    push esi
    push edi
    sub esp,36 ; aloc spatiu pe stiva pentru un event
    
    ; repetam de 'ecx' ori mutarea
    ; mutam din 'esi' in 'edi' byte cu byte de 'ecx' ori
    mov ecx,36
    mov esi, eax
    mov edi, esp
    rep movsb

    ; acum practic mut din 'edx' in 'eax' datele
    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    ; acum mut din stiva ('esp') in 'edx' datele
    mov ecx, 36
    mov esi, esp
    mov edi, edx
    rep movsb

    ; curatam stiva
    add esp,36

    ; revenim cu variabilele pe care le aveam inainte de schimbare
    pop edi
    pop esi
    pop ecx
    mov esi,ecx
    ; acest algoritm l am scris de mai multe ori pentru fiecare interschimbare
    ; pe care a trebui sa o fac deci nu voi mai comenta din nou aceleasi lucruri
    ; doar unde am mai adaugat ceva in plus !!!
    jmp cautare_0;

    ; resetez datele la 0
    resetare_date:
    xor eax,eax
    xor edx,edx
    xor esi,esi
    xor edi,edi
    xor ecx,ecx
    mov ecx,0
    ; incep numaratoarea de la 1
    mov esi,-1

    ; acum calculez cate evenimente a valide
    ; pentru a le sorta doar pe acelea in functie de an
    loop_valide:
    inc esi
    imul edi,esi,event_size
    cmp byte [ebx + edi + event.valid], 1
    je loop_valide;
    mov ecx,esi
    mov esi,0
    jmp comparare_year;

    ; in ecx va fi primul element nevalid

    comparare_year: ; de aici incepe alg pentru sortarea anilor
    push ecx ; salvam ecx in stiva
    dec ecx

    ; aici resetez contorul
    reset:
    mov esi,0

    ; in loop fac schimbarile dintre evenimentul pe care sunt
    ; si cel care urmeaza
    loop:
    imul edi,esi,event_size

    movzx eax, word [ebx + edi + event.date + date.year]
    movzx edx, word [ebx + edi + event.date + event_size + date.year]

    ; daca primul an e mai mic sau egal nu schimb
    cmp eax,edx
    jle nu_schimb;

    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi,edx
    mov edi,eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx

    inc esi
    cmp esi,ecx ; verific daca am ajuns la ultimul event de comparat
    jl loop;
    jmp schimbare_ecx;

    ; aici modific numarul de comparatii pe care urmeaza sa le fac
    ; si resetez contorul
    schimbare_ecx:
    dec ecx
    cmp ecx,0
    je sortare_nevalide;
    jmp reset;

    ; aici ajung daca event urile nu trebuie schimbate
    nu_schimb:
    inc esi
    cmp esi,ecx
    jl loop;
    jmp schimbare_ecx;

    ; acum fac acelasi lucru pentru evenimentele nevalide
    sortare_nevalide:
    pop esi
    mov ecx,[ebp + 12]
    sub ecx,esi ; numarul de comparari + 1
    push esi
    
    ; de aici fac acelasi lucru
    comparare_year0:
    dec ecx

    for_nevalide_esi:
    pop esi
    push esi

    loop0:
    imul edi,esi,event_size

    movzx eax, word [ebx + edi + event.date + date.year]
    movzx edx, word [ebx + edi + event.date + event_size + date.year]

    cmp eax,edx
    jle nu_schimb0;

    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx

    inc esi
    ; aici verific daca am terminat de comparat pentru 'ecx' respectiv
    push ecx
    mov ecx,[ebp + 12]
    dec ecx
    cmp esi, ecx
    pop ecx
    jl loop0;
    jmp schimbare_ecx0;

    schimbare_ecx0:
    dec ecx
    cmp ecx,0
    je out;
    jmp for_nevalide_esi;

    ; aici verific daca am terminat de comparat pentru 'ecx' respectiv 
    nu_schimb0:
    inc esi
    push ecx
    mov ecx,[ebp + 12]
    dec ecx
    cmp esi,ecx
    pop ecx
    jl loop0;
    jmp schimbare_ecx0;

    ; aici ajung dupa ce am terminat de sortat (dau reset)
    out:
    pop esi
    xor eax,eax
    xor edx,edx
    xor edi,edi
    xor esi,esi
    xor ecx,ecx
    mov esi,-1

    ; acum aleg iar evenimentele valide
    loop_valide_luna:
    inc esi
    imul edi,esi,event_size
    cmp byte [ebx + edi + event.valid], 1
    je loop_valide_luna;
    mov ecx,esi
    mov esi,-1
    dec ecx
    
    ; de aici incepe compararea datelor pentru valide in functie de luna-zi-nume
    comparam_datele_1:
    inc esi
    imul edi,esi,event_size
    cmp esi,ecx
    je trecem_la_urm;
    
    movzx eax, word [ebx + edi + event.date + date.year]
    movzx edx, word [ebx + edi + event_size + event.date + date.year]

    ; daca anii sunt lf mergem la sortarea lunilor
    ; altfel continuam cautarea
    cmp eax,edx
    je compar_lunile;
    jmp comparam_datele_1;

    ; daca am terminat de comparat pentru parcurgerea respectiva
    trecem_la_urm:
    dec ecx
    xor esi,esi
    mov esi,-1
    cmp ecx,0
    je verificare_data_nevalide;
    jmp comparam_datele_1;

    ; compar lunile
    compar_lunile:
    movzx eax, byte [ebx + edi + event.date + date.month]
    movzx edx, byte [ebx + edi + event_size + event.date + date.month]
    
    ; daca lunile sunt lf mergem la sortarea zilelor
    ; altfel continuam cautarea
    cmp eax,edx
    jl comparam_datele_1;
    cmp eax,edx
    je compar_zilele;

    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx
    jmp comparam_datele_1;

    ; compar zilele
    compar_zilele:
    movzx eax, byte [ebx + edi + event.date + date.day]
    movzx edx, byte [ebx + edi + event_size + event.date + date.day]
    
    ; daca zilele sunt lf atunci mergem la sortarea dupa nume
    ; altfel continuam cautarea
    cmp eax,edx
    jl comparam_datele_1;
    cmp eax,edx
    je compar_numele;

    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx
    jmp comparam_datele_1;

    ; comparam numele
    compar_numele:
    ; imi salvez datele din 'ecx' si 'edi' pe stiva
    push ecx
    xor ecx,ecx
    push edi

    cmp_loop:
    add edi,ecx 
    movzx eax, byte [ebx + edi + event.name]
    movzx edx, byte [ebx + edi + event_size + event.name]
    sub edi,ecx
    cmp eax, 0
    je pop_ecx_edi;     ; s-au terminat ambele șiruri
    cmp edx, 0
    je do_swap;      ; eax are mai multe caractere
    cmp eax, edx    ; compar caracterul
    jl pop_ecx_edi;
    jg do_swap;
    inc ecx
    cmp ecx, 31 ; numarul max de caractere al numelui
    jl cmp_loop;

    ; restituim valorile de pe stiva
    pop_ecx_edi:
    pop edi
    pop ecx
    jmp comparam_datele_1;

    ; schimbam evenimentele
    do_swap:
    pop edi
    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx

    pop ecx
    jmp comparam_datele_1;

    ; acum se face acelasi lucru si pentru cele nevalide
    verificare_data_nevalide:
    xor eax,eax
    xor edi,edi
    xor esi,esi
    xor edx,edx
    xor ecx,ecx
    mov esi,-1
    
    loop_nevalide:
    inc esi
    imul edi,esi,event_size
    cmp byte [ebx + edi + event.valid], 1
    je loop_nevalide;
    dec esi
    push esi
    inc esi
    mov ecx, [ebp + 12]
    sub ecx,esi
    dec ecx

    comparam_datele_0: ; de aici incepe compararea datelor pentru NEvalide!!!
    inc esi
    imul edi,esi,event_size
    cmp esi,[ebp + 12]
    je trecem_la_urm_0;
    
    movzx eax, word [ebx + edi + event.date + date.year]
    movzx edx, word [ebx + edi + event_size + event.date + date.year]

    cmp eax,edx
    je compar_lunile_0;
    jmp comparam_datele_0;

    trecem_la_urm_0:
    dec ecx
    pop esi
    push esi
    cmp ecx,0
    je gata;
    jmp comparam_datele_0;

    compar_lunile_0:
    movzx eax, byte [ebx + edi + event.date + date.month]
    movzx edx, byte [ebx + edi + event_size + event.date + date.month]
    
    cmp eax,edx
    jl comparam_datele_0;
    cmp eax,edx
    je compar_zilele0;

    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx
    jmp comparam_datele_0;

    compar_zilele0:
    movzx eax, byte [ebx + edi + event.date + date.day]
    movzx edx, byte [ebx + edi + event_size + event.date + date.day]
    
    cmp eax,edx
    jl comparam_datele_0;
    cmp eax,edx
    je compar_numele0;

    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx
    jmp comparam_datele_0;

    compar_numele0:
    push ecx
    xor ecx,ecx
    push edi

    cmp_loop0:
    add edi,ecx 
    movzx eax, byte [ebx + edi + event.name]
    movzx edx, byte [ebx + edi + event_size + event.name]
    sub edi,ecx
    cmp eax, 0
    je pop_ecx_edi0;     ; s-au terminat ambele șiruri
    cmp edx, 0
    je do_swap0;      ; eax are mai multe caractere
    cmp eax, edx
    jl pop_ecx_edi0;
    jg do_swap0;
    inc ecx
    cmp ecx, 31
    jl cmp_loop0;

    pop_ecx_edi0:
    pop edi
    pop ecx
    jmp comparam_datele_0;

    do_swap0:
    pop edi
    lea eax, [ebx + edi]
    lea edx, [ebx + edi + event_size]

    push ecx
    push esi
    push edi
    sub esp,36

    mov ecx,36
    mov esi,eax
    mov edi,esp
    rep movsb

    mov ecx,36
    mov esi, edx
    mov edi, eax
    rep movsb

    mov ecx,36
    mov esi,esp
    mov edi,edx
    rep movsb

    add esp,36
    pop edi
    pop esi
    pop ecx

    pop ecx
    jmp comparam_datele_0;

    ; am sortat evenimentele yey
    gata:
    pop esi

    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY