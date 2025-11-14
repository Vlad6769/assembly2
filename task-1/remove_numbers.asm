%include "../include/io.mac"

extern printf
global remove_numbers

section .data
	fmt db "%d", 10, 0

section .text

; function signature: 
; void remove_numbers(int *a, int n, int *target, int *ptr_len);

remove_numbers:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     esi, [ebp + 8] ; source array
	mov     ebx, [ebp + 12] ; n
	mov     edi, [ebp + 16] ; dest array
	mov     edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY
   

	;; Your code starts here

	xor eax,eax ; pastrez valorile din array ul initial
	xor ecx,ecx ; contor pt elem
	mov ecx,-1
	mov ebx,0
	push ecx

	; test -> testam bitii
	eliminare_impare_si_putere2:
	pop ecx ; o sa folosesc ecx si pt verificare daca e 
			; putere de 2 deci il salvez in stiva
	inc ecx
	cmp ecx,[ebp + 12] ; am folosit ebx ca contor pt
					   ; valorile bune deci aici folosesc
					   ; direct stiva pt n
	je functie; ; daca am terminat de parc vectorul
	mov eax,[esi+4*ecx]
	push ecx
	test eax,1
	jnz eliminare_impare_si_putere2; ; daca e impar sar peste
	mov ecx,eax
	dec ecx
	test eax,ecx
	jz eliminare_impare_si_putere2; ; daca e putere2 sar peste
	mov [edi+4*ebx],eax ; daca ajunge aici inseamna ca e bun
	inc ebx 
	jmp eliminare_impare_si_putere2

	functie:
	mov [edx],ebx ; pointer to dest length
	mov ebx,[ebp+12] ; n
	push edx
	push edi
	push ebx
	push esi
	add esp,16

	;; Your code ends here
	

	;; DO NOT MODIFY

	popa
	leave
	ret
	
	;; DO NOT MODIFY
