   org 0x0100
   in al, (0x40) ; Read CPU time
   and al, 0x07 ; Mask the bits to be between (0-7)
   add al, 0x30 ; Convert to ascii
   mov cl, al ; Convert to ascii
gameloop:
   mov al, '?'
   CALL display_letter
   CALL read_keyboard
   cmp al, cl
   jne gameloop
   CALL display_letter
   mov al, ':'
   CALL display_letter
   mov al, ')'
   CALL display_letter
 display_letter:
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   mov ah,0x0e ; Load AH with code for terminal output
   mov bx,0x000f ; Load BH page zero and BL color (graphic mode)
   int 0x10 ; Call the BIOS for displaying one letter
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   ret ; Returns to caller
   ; Read keyboard into AL (ASCII code, see appendix B)
 read_keyboard:
   push bx
   push cx
   push dx
   push si
   push di
   mov ah,0x00 ; Load AH with code for keyboard read
   int 0x16 ; Call the BIOS for reading keyboard
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   ret ; Returns to caller 
