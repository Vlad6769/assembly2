%include "../include/io.mac"

extern printf
global base64

section .data
	alphabet db 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'
	fmt db "%d", 10, 0

section .bss
	biti resb 1200
	hexa resb 1024

section .text

base64:
	;; DO NOT MODIFY

    push ebp
    mov ebp, esp
	pusha

	mov esi, [ebp + 8] ; source array
	mov ebx, [ebp + 12] ; n
	mov edi, [ebp + 16] ; dest array
	mov edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY


	; -- Your code starts here --
	
	; prima treime din sir!
	
	xor eax,eax
	xor ecx,ecx
	xor edx,edx
	
	mov eax,ebx
	mov ecx,3
	div ecx
	mov ecx,eax ; in 'ecx' am sir/3
	dec ecx ; poz ultimului caracter din prima treime

; acum transform fiecare caracter in hexa si l pun in vectorul 'hexa'
; pe pozitia corespunzatoare
convert_part1:
	cmp ecx,-1
	je out1;
	movzx eax, byte [esi + ecx]
	push ecx
	mov ecx,16 ; aici fac transformarea
	div ecx
	pop ecx
	shl eax, 4
	or eax,edx
	mov [hexa + ecx],al
	dec ecx
	jmp convert_part1;

; push edi fac ca sa salvez adresa
; acum schimb din hexadecimal in biti si ii pun in vectorul de biti
out1:
	push edi
	xor eax,eax
	xor ecx,ecx
	xor edi,edi
	xor edx,edx

	mov eax,ebx
	mov ecx,3
	div ecx
	mov ecx,eax
	mov edi,0

; parcurg vectorul 'hexa' de la 0 la n/3-1
; si pun cate 8 biti in 'biti' pentru fiecare grup hexazecimal
first_to_binary:
	cmp edi,ecx
	je out1.2;
	mov al, [hexa + edi]
	mov ebx,edi
	push ecx
	push edi
	mov ecx,8

; loop pentru cei 8 biti
; fac shiftare la stanga si verific daca flag-ul carry este 1
loop1:
	cmp ecx,0
	je out_loop1;
	mov edi,8
	sub edi,ecx
	shl al, 1
	jc bit1
	mov byte [biti + edi + ebx * 8], 0 ; flag-ul e 0
	dec ecx
	cmp ecx,0
	jge loop1;

; flag-ul e 1
bit1:
	mov byte [biti + edi + ebx * 8], 1
	dec ecx
	cmp ecx,0
	jge loop1;

; dupa ce termin toti bitii pentru primul hexa, trec la urmatorul
out_loop1:
	pop edi
	pop ecx
	inc edi
	jmp first_to_binary;

	; a 2 a treime din sir!
	; aici fac acelasi lucru doar ca ajung la pozitiile
	; corespunzatoare din vectori pentru fiecare litera/grupare hexa/8-biti
out1.2:
	pop edi
	xor eax,eax
	xor ecx,ecx
	xor edx,edx
	
	mov eax,[ebp + 12]
	mov ecx,3
	div ecx
	mov ecx,eax
	add ecx,ecx
	dec ecx
	dec eax
	push eax

convert_part2:
	pop eax
	cmp ecx,eax
	je out2;
	push eax
	movzx eax, byte [esi + ecx]
	push ecx
	mov ecx,16
	div ecx
	pop ecx
	shl eax, 4
	or eax,edx
	mov [hexa + ecx],al
	dec ecx
	jmp convert_part2;

out2:
	push edi
	xor eax,eax
	xor ecx,ecx
	xor edi,edi
	xor edx,edx

	mov eax,[ebp + 12]
	mov ecx,3
	div ecx
	mov ecx,eax
	mov edi,eax
	add ecx,ecx
	mov edx,eax

; la fel fac si aici doar ca pozitiile din vectori sunt diferite
second_to_binary:
	cmp edi,ecx
	je out2.2;
	mov al, [hexa + edi]
	mov ebx,edi
	push ecx
	push edi
	mov ecx,8

loop2:
	cmp ecx,0
	je out_loop2;
	mov edi,8
	sub edi,ecx
	shl al, 1
	jc bit2;
	mov byte [biti + edi + ebx * 8], 0
	dec ecx
	cmp ecx,0
	jge loop2;

bit2:
	mov byte [biti + edi + ebx * 8], 1
	dec ecx
	cmp ecx,0
	jge loop2;

out_loop2:
	pop edi
	pop ecx
	inc edi
	jmp second_to_binary;

	; a 3 a treime
; aici fac acelasi lucru doar ca ajung la pozitiile
; corespunzatoare din vectori pentru fiecare litera/grupare hexa/8-biti
out2.2:
	;pop edx
	pop edi
	xor eax,eax
	xor ecx,ecx
	xor edx,edx
	
	mov eax,[ebp + 12]
	mov ecx,3
	div ecx
	mov ecx,eax
	add ecx,ecx
	add ecx,ecx
	dec ecx
	add eax,eax
	dec eax
	push eax

convert_part3:
	pop eax
	cmp ecx,eax
	je out3;
	push eax
	movzx eax, byte [esi + ecx]
	push ecx
	mov ecx,16
	div ecx
	pop ecx
	shl eax, 4
	or eax,edx
	mov [hexa + ecx],al
	dec ecx
	jmp convert_part3;

out3:
	push edi
	xor eax,eax
	xor ecx,ecx
	xor edi,edi
	xor edx,edx

	mov eax,[ebp + 12]
	mov ecx,3
	div ecx
	mov ecx,eax
	add ecx,ecx
	add ecx,ecx
	dec ecx
	add eax,eax
	mov edi,eax
	mov edx,eax

last_to_binary:
	cmp edi,ecx
	je out3.2;
	mov al, [hexa + edi]
	mov ebx,edi
	push ecx
	push edi
	mov ecx,8

loop3:
	cmp ecx,0
	je out_loop3;
	mov edi,8
	sub edi,ecx
	shl al, 1
	jc bit3;
	mov byte [biti + edi + ebx * 8], 0
	dec ecx
	cmp ecx,0
	jge loop3;

bit3:
	mov byte [biti + edi + ebx * 8], 1
	dec ecx
	cmp ecx,0
	jge loop3;

out_loop3:
	pop edi
	pop ecx
	inc edi
	jmp last_to_binary;

; resetam registrii + salvam iar n/3
out3.2:
	mov ebx, [ebp + 12]
	xor eax,eax
	xor ecx,ecx
	pop edi
	xor edx,edx

	mov eax,ebx
	imul eax,8
	mov ecx,6
	div ecx
	mov ecx,eax ; numarul de caractere nou format
	xor edx,edx
	xor ebx,ebx
	xor eax,eax

new_string:
	cmp edx,ecx
	je done;
	push ecx
	xor ecx,ecx

; acum luam cate 6 biti din 'biti'
mutare_6biti:
	cmp ecx,6
	je punere_litera_vector;
	shl eax,1
	push edx
	; aici calculez practic pozitia din vector
	imul edx,6
	add edx,ecx
	mov bl,[biti + edx]
	pop edx
	or eax,ebx
	inc ecx
	jmp mutare_6biti;

; aici iau pozitia formata din cei 6 biti si cu ea
; iau litera de la pozitia gasita din vectorul 'alphabet'
; si o pun in vectorul pe care trebuie sa-l obtin
punere_litera_vector:
	mov bl, [alphabet + eax]
	mov [edi], bl
	inc edi
	pop ecx
	inc edx
	xor eax,eax
	xor ebx,ebx
	jmp new_string;

done:
	mov edx,[ebp + 20] ; new_n
	mov [edx],ecx
	mov ebx, [ebp + 12] ; n
	; -- Your code ends here --


	;; DO NOT MODIFY

	popa
	leave
	ret

	;; DO NOT MODIFY