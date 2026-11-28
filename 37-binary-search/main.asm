;MUHAMMAD  MIKRAN SANDHU
;BSCS III F

.386
include irvine32.inc
.model small
.stack 100h

.data

msg db "Enter the number to search: ",0
msg2 db "Number found at index: ",0
msg3 db "Number not found",0

arr dd 1,2,3,4,5,6,7,8,9 

mid dd ?
loww dd 0
highh dd 8
twoo dd 2

srch dd 1

.code
     main proc

    mov edx, offset msg
    call writestring
    call readint

    mov srch,eax     ; srch = eax

    start:          
    
    mov eax,loww     ; eax = low

    cmp eax,highh

    jg not_found

    mov eax,loww     ; eax = low

    add eax,highh    ; eax = low + high

    mov edx,0        ; clear edx before div
    DIV twoo         ; eax = eax / 2 

    mov mid,eax      ; mid = eax

    mov ecx,mid      ; ecx = mid


    mov ebx , offset arr        ; ebx = offset arr 


    l1:              
        add ebx,4 	 ; ebx = ebx + 4
    loop l1

    mov eax,[ebx]    ; eax = [ebx] 


    cmp eax,srch     ; compare middle value with the number

    je found         ; if equal, jump to found

    jg adjusthigh    ; if eax > srch then jump to adjusthigh

    jl adjustlow     ; if eax < srch then jump to adjustlow


    adjusthigh:

    mov eax,mid      ; eax = mid
   
    mov highh, eax   ; high = eax

    sub highh, 1     ; high = high - 1

    jmp start

    adjustlow:

    mov eax,mid      ; eax = mid

    mov loww, eax    ; low = eax

    add loww, 1      ; low = low + 1

    jmp start


    found:

    mov eax,mid      ; eax = mid 

    mov edx, offset msg2    
    call writestring

    call writeint

    exit

    not_found:

    mov edx, offset msg3
    call writestring
           
 invoke exitprocess,0

 main endp
 end main