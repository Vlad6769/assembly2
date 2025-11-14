%include "../include/io.mac"

extern printf
global check_row
global check_column
global check_box
; you can declare any helper variables in .data or .bss

section .bss
    array_verificare resb 10

section .text


; int check_row(char* sudoku, int row);
check_row:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int row 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor eax,eax
    xor ebx,ebx
    xor ecx,ecx

; aici verific randul 'edx' punand intr-un vector de frecventa 1 | 0
verificare_rand:
    cmp ecx,9
    je out_goodl;
    push ecx
    imul ebx,edx,9
    add ecx,ebx
    movzx eax, byte [esi + ecx]; iau val de pe poz 'ecx'
    pop ecx
    ; verific corectitudinea
    cmp eax,9
    jg out_badl;
    cmp eax,1
    jl out_badl;
    cmp byte [array_verificare+eax],1 ; verific daca deja am avut valoarea
                                      ; deja pe rand
    je out_badl;
    mov byte [array_verificare+eax],1 ; pun 1 daca n-a mai fost
    inc ecx
    jmp verificare_rand;

; ajung aici daca conditiile sudoku penru linii sunt indeplinite
; si resetez vectorul de aparitii la 0
out_goodl:
    mov eax,1
    mov ecx,9
loop_1l:
    mov byte [array_verificare + ecx], 0
    dec ecx
    cmp ecx,0
    jg loop_1l;
    xor ecx,ecx
    jmp done_l;

; ajung aici daca nu se respecta regulile + resetare vect frecv
out_badl:
    mov eax,2
    mov ecx,9
loop_2l:
    mov byte [array_verificare + ecx], 0
    dec ecx
    cmp ecx,0
    jg loop_2l;
    xor ecx,ecx
done_l:

    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this row is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_row:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY

; int check_column(char* sudoku, int column);
check_column:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int column 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    
    xor eax,eax
    xor ebx,ebx
    xor ecx,ecx

; aici verific coloana 'edx' punand intr-un vector de frecventa 1 | 0
verificare_coloane:
    cmp ecx,9
    je out_goodc;
    imul ebx,ecx,9
    add ebx,edx
    movzx eax, byte [esi + ebx]; iau val de pe poz 'ecx'
    ; verific corectitudinea
    cmp eax,9
    jg out_badc;
    cmp eax,1
    jl out_badc;
    cmp byte [array_verificare+eax],1 ; verific daca deja am avut valoarea
                                      ; deja pe coloana
    je out_badc;
    mov byte [array_verificare+eax],1 ; pun 1 daca n-a mai fost
    inc ecx
    jmp verificare_coloane;

; ajung aici daca conditiile sudoku penru coloane sunt indeplinite
; si resetez vectorul de aparitii la 0
out_goodc:
    mov eax,1
    mov ecx,9
loop_1c:
    mov byte [array_verificare + ecx], 0
    dec ecx
    cmp ecx,0
    jg loop_1c;
    xor ecx,ecx
    jmp done_c;

; ajung aici daca nu se respecta regulile + resetare vect frecv
out_badc:
    mov eax,2
    mov ecx,9
loop_2c:
    mov byte [array_verificare + ecx], 0
    dec ecx
    cmp ecx,0
    jg loop_2c;
    xor ecx,ecx
done_c:

    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this column is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_column:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY


; int check_box(char* sudoku, int box);
check_box:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int box 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor eax,eax
    xor ebx,ebx
    xor ecx,ecx
    xor edi,edi

; verific in ce box ma aflu 
cmp edx,0
je patrat_0;
cmp edx,1
je patrat_0;
cmp edx,2
je patrat_0;
cmp edx,3
je pt_mijloc;
cmp edx,4
je pt_mijloc;
cmp edx,5
je pt_mijloc;
cmp edx,6
je pt_final;
cmp edx,7
je pt_final;
cmp edx,8
je pt_final;

; aici iau poz pentru cele 3 boxuri din mijloc
pt_mijloc:
    mov ecx,3
    jmp patrat_3;

; aici iau poz pentru ultimele 3 boxuri
pt_final:
    mov ecx,6
    jmp patrat_6;

; aici fac parcurgerea pentru boxurile 0,1,2
patrat_0:
    cmp ecx,3
    je out_good;
    push ecx
    imul ebx,ecx,9 ; calculez poz inceputului liniei 'ecx'
    imul ecx,edx,3 ; calculez poz inceputului coloanei respective
    imul edi,edx,3 ; pana la ce coloana merge
    add edi,3

; parcurgerea boxului
parcurgere0:
    cmp ecx,edi
    je next_line0;
    push ebx
    add ebx,ecx
    movzx eax, byte [esi + ebx]
    pop ebx
    ; verific corectitudinea
    cmp eax,9
    jg out_bad;
    cmp eax,1
    jl out_bad;
    cmp byte [array_verificare+eax],1 ; verific daca e val unica
    je out_bad;
    mov byte [array_verificare+eax],1 ; pun 1 daca e
    inc ecx
    jmp parcurgere0;

; trec la urm linie din box
next_line0:
    pop ecx
    inc ecx
    jmp patrat_0;

; fac lf ca la primele 3, dar cu alte pozitii
; pentru boxurile 3,4,5
patrat_3:
    cmp ecx,6
    je out_good;
    push ecx
    imul ebx,ecx,9
    ;push ebx
    sub edx,3
    imul ecx,edx,3
    imul edi,edx,3
    add edx,3
    add edi,3

parcurgere3:
    cmp ecx,edi
    je next_line3;
    push ebx
    add ebx,ecx
    movzx eax, byte [esi + ebx]
    pop ebx
    cmp eax,9
    jg out_bad;
    cmp eax,1
    jl out_bad;
    cmp byte [array_verificare+eax],1
    je out_bad;
    mov byte [array_verificare+eax],1
    inc ecx
    jmp parcurgere3;

next_line3:
    pop ecx
    inc ecx
    jmp patrat_3;

patrat_6:
    cmp ecx,9
    je out_good;
    push ecx
    imul ebx,ecx,9
    ;push ebx
    sub edx,6
    imul ecx,edx,3
    imul edi,edx,3
    add edx,6
    add edi,3

; lf cu alte poz pentru boxurile 6,7,8
parcurgere6:
    cmp ecx,edi
    je next_line6;
    push ebx
    add ebx,ecx
    movzx eax, byte [esi + ebx]
    pop ebx
    cmp eax,9
    jg out_bad;
    cmp eax,1
    jl out_bad;
    cmp byte [array_verificare+eax],1
    je out_bad;
    mov byte [array_verificare+eax],1
    inc ecx
    jmp parcurgere6;

next_line6:
    pop ecx
    inc ecx
    jmp patrat_6;

; aici ajung daca boxul e corect + resetez vectorul de frecv
out_good:
    mov eax,1
    mov ecx,9
loop_1:
    mov byte [array_verificare + ecx], 0
    dec ecx
    cmp ecx,0
    jg loop_1;
    xor ecx,ecx
    jmp done;

; aici ajung daca boxul e gresit + resetez vectorul de frecv
out_bad:
    pop ecx
    mov eax,2
    mov ecx,9
loop_2:
    mov byte [array_verificare + ecx], 0
    dec ecx
    cmp ecx,0
    jg loop_2;
    xor ecx,ecx

done:
    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this box is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_box:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY
