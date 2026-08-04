.model small
.stack 100h

.data						; Variables and Strings declared here
	message db 'Enter a number (0-9): ', 10, '$'
	message0 db 10,'Wrong input', 10, 'Please enter number between 0 and 9: ',10,'$'
	message1 db 10,'Press any key to start the clock',10,10, '$'
	message2 db 10,'Thank you for using my clock program. BYE! ', 10,'$'
	message3 db 10,'Current Time: ','$'
	in1 db 'Enter the hours', 10,'$'
	in2 db 10,'Enter the minutes', 10,'$'
	in3 db 10,'Enter the seconds', 10,'$'
	user_input db 0
	start_hour db 0
	start_minute db 0
	start_second db 0
	hours db 0
	minutes db 0
	seconds db 0
	display_helping_var db 0
	temp_var db 0
	
.code						; Code Segment
jmp start					; Start to the main Function

print_double_digits proc	; Procedure that displays double digit numbers
	push bp
	mov bp, sp				; Setting up stack and base pointers
	
	mov dx, 0
	mov ax, 0
	mov al, display_helping_var
	mov bl, 10				; Divide the value in display_helping_var by 10
	div bl
    
	mov bh, al				
	mov bl, ah
	
	mov ah, 02h
	mov dl, bh				; Display the first digit 
	add dl, 48
	int 21h
	
	mov ah, 02h
	mov dl, bl				; Display the second digit
	add dl, 48
	int 21h
	
	pop bp					; Reset the base pointer
ret
print_double_digits endp

Mili_Seconds proc			; Procedure that delays the program by one second

	push bp
	mov bp, sp
	
	mov cx, 2			; loop 10000 times to add delay to the clock
	lop:
	loop lop
	
	pop bp
ret
Mili_Seconds endp

run_clock proc				; This Procedure runs the clock loop 
	push bp
	mov bp, sp

	lopp:					; Loop that increments the seconds in the clock and displays the new time
	
	cmp temp_var, 0
	je noend
	
	mov al, hours
	cmp al, start_hour
	jne noend
	
	mov al, minutes
	cmp al, start_minute
	jne noend
	
	mov al, seconds
	cmp al, start_second
	jne noend
	pop bp 
	ret

	noend:
	mov temp_var, 1
	mov ah, 02h
	mov dl, 10   			; Displaying new line
	int 21h
	
	mov al, hours  
	cmp al, 9 				; Condition to check the hours if they are less than 10 
	jg noprint
		mov ah, 02h
		mov dl, 48
		int 21h

		mov ah, 02h
		mov dl, hours		; Displaying the hours 
		add dl, '0'
		int 21h
	noprint:
	
	mov al, hours
	cmp al, 9
	jle nprint
		mov display_helping_var, al
		call print_double_digits
	nprint:
	
	mov ah, 02h
	mov dl, ':'
	int 21h

	mov al, minutes
	cmp al, 9
	jg print
		mov ah, 02h
		mov dl, 48
		int 21h
		
		mov ah, 02h
		mov dl, minutes	 	; Displaying the minutes
		add dl, '0'
		int 21h
	print:
	
	mov al, minutes
	cmp al, 9   			; Displaying minutes if they are greater than 9
	jle print1
		mov display_helping_var, al
		call print_double_digits
	print1:
	
	mov ah, 02h
	mov dl, ':'
	int 21h
	
	mov al, seconds
	cmp al, 9
	jg pr1
		mov ah, 02h
		mov dl, 48
		int 21h
		mov ah, 02h
		mov dl, seconds		; Displaying the seconds
		add dl, '0'
		int 21h	
	pr1:
	
	mov al, seconds
	cmp al, 9   			; Displaying seconds if they are greater than 9
	jle pr2
		mov display_helping_var, al
		call print_double_digits
	pr2:

	add seconds, 1
	mov al, seconds  
	cmp al, 59
	jle noreset
	
	mov seconds, 0   		; Reseting the seconds after total seconds reach 59
	add minutes, 1
	
	mov al, minutes
	cmp al, 59
	jle noreset
	
	mov minutes, 0    		; Reseting the minutes after total minutes reach 59
	add hours, 1
	
	cmp hours, 11
	jle noreset  			; Reseting the hours after total hours reach 11 and time is 11:59:59
	mov hours, 0
	mov minutes, 0
	mov seconds, 0
	
	noreset:
	call Mili_Seconds
	jmp lopp
	
	pop bp
ret
run_clock endp


start:
main proc					; Main procedure 
	mov ax, @data
	mov ds, ax

	lea dx, message  		; Prompt the user with message to take input
	mov ah, 09h	   				
	int 21h

	take_input_hours:
	lea dx, in1
	mov ah, 09h
	int 21h
	mov ah, 01h  	 		; Taking user_input 
	int 21h		  			; This will take only single digit user_input from user between 0 and 9
	sub al, 48
	
	cmp al, 0
	jl wrong
	cmp al, 9
	jg wrong
	jmp nwrong
	wrong:
		lea dx, message0	; Prompt the user if the input is not between (0-9)
		mov al, 09h
		int 21h
		jmp take_input_hours
	nwrong:
		mov hours, al
		mov start_hour, al

	
	take_input_minutes:
	lea dx, in2
	mov ah, 09h
	int 21h
	mov ah, 01h  	 		; Taking user_input 
	int 21h		  			; This will take only single digit user_input from user between 0 and 9
	sub al, 48
	
	cmp al, 0
	jl wrong1
	cmp al, 9
	jg wrong1
	jmp nwrong1
	wrong1:	
		lea dx, message0		; Prompt the user if the input is not between (0-9)
		mov al, 09h
		int 21h
		jmp take_input_minutes
	nwrong1:
		mov minutes, al
		mov start_minute, al

	
	take_input_seconds:
	lea dx, in3
	mov ah, 09h
	int 21h
	mov ah, 01h  	 		; Taking user_input 
	int 21h		  			; This will take only single digit user_input from user between 0 and 9
	sub al, 48
	
	cmp al, 0
	jl wrong2
	cmp al, 9
	jg wrong2
	jmp nwrong2
	wrong2:
		lea dx, message0    ; Prompt the user if the input is not between (0-9)
		mov al, 09h
		int 21h
		jmp take_input_seconds
	nwrong2:
		mov seconds, al
		mov start_second, al
	

	lea dx, message3		; Display Current Time
	mov ah, 09h
	int 21h

	mov ah, 02h
	mov dl, '0'
	int 21h

	mov dx, 0
	mov ah, 02h
	mov dl, start_hour		
	add dl, 48				; Ascii for '0'
	int 21h

	mov ah, 02h
	mov dl, ':'
	int 21h

	mov ah, 02h
	mov dl, '0'
	int 21h
	
	mov ah, 02h
	mov dl, start_minute
	add dl, 48
	int 21h

	mov ah, 02h
	mov dl, ':'
	int 21h

	mov ah, 02h
	mov dl, '0'
	int 21h
	
	mov ah, 02h
	mov dl, start_second
	add dl, 48
	int 21h

	lea dx, message1
	mov ah, 09h
	int 21h
	
	;Wait until the user pressed a key to start the clock
	mov ah, 01h
	int 21h
	
	call run_clock
	mov ah, 02h
	mov dx, 10
	int 21h
	
	lea dx, message2
	mov ah, 9
	int 21h	

main endp

; ending the program
ending:
mov ah, 4ch
int 21h
end

