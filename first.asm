    ;
    ; The incredible hello world program
    ;
    org 0x0100 ; Start point for a program COM file
start:
    mov bx, string ; Load register bx with address of string
repeat:
    mov al, [bx] ; Load register al with a byte from bx
    test al, al ; Test AL for zero
    je end ; Jumps to end if al is 0, hence end of string
    push bx ; Save bx register in stack
    mov ah, 0x00e ; Load AH with the code for terminal output
    mov bx, 0x000f ; BH is page zero, BL is color (graphic mode)
    int 0x10 ; Call the bios for diplaying one letter
    pop bx ; Restore BX register from stack
    inc bx ; Increment BX register by one (next letter)
    jmp repeat ; Jump to repeat label
end:
  int 0x20 ; Exit to command-line

string:
 db "Hello", 0 ; null terminated string
