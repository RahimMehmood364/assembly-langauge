section .data
    A db 2, 4, 6, 8, 10, 12, 14, 16, 18, 20     
    C db 4, 6, 8, 10, 12, 14, 16, 18, 20, 22    
section .bss
    B resb 10                   
section .text
    global _main
_main:
    
    lea r8,  [rel A]            ; r8  = address of A
    lea r9,  [rel C]            ; r9  = address of C
    lea r10, [rel B]            ; r10 = address of B
    xor esi, esi                
loop_start:
    cmp esi, 10                 
    jae loop_end                
    ; A[i] * 3 + 1
    movzx eax, byte [r8 + rsi]  
    mov ebx, 3
    mul ebx                     
    add eax, 1                  
    mov edi, eax                
    ; C[i] * 2 + 1
    movzx eax, byte [r9 + rsi]  
    mov ebx, 2
    mul ebx                     
    add eax, 1                  
    add edi, eax                
    
    movzx eax, byte [r8 + rsi]  
    movzx ecx, byte [r9 + rsi]  
    add eax, ecx                
    xor edx, edx                
    mov ebx, 2
    div ebx                     
    add edi, eax                
    
    mov [r10 + rsi], dil        
    inc esi                     ; i++
    jmp loop_start              ; repeat
loop_end:
    
    mov eax, 0x2000001          
    xor edi, edi                
    syscall
