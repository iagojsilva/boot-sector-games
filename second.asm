   org 0x0100
start:
  mov ah, 0x00 ; Keyboard read
  int 0x16 ; Call the BIOS to read it

  cmp al, 0x1b ; Check if pressed key is ESC
  je exit_to_command_line ; Quit to CMD if pressed key is ESC
  mov ah, 0x0e ; Load AH with code for terminal output
  mov bx, 0x000f ; BH is page zero, BL is color (graphic mode)
  int 0x10 ; Call the BIOS to print one letter
  jmp start ; Jump to start again

exit_to_command_line:
  int 0x20
    
