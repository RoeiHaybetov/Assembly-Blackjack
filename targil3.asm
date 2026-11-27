IDEAL
MODEL small
STACK 100h

DATASEG
; --------------------------
; Player hand
phand db 12 dup(0)
pcount dw 0
ptotal dw 0
; Dealer hand
dhand db 12 dup(0)
dcount dw 0
dtotal dw 0
; RNG
rndseed dw 0
; Chips / Betting
chips dw 10000
bet dw 0
; Strings (shortened to fit 40 cols)
msgTitle  db '= BLACKJACK =', 0
msgPlayer db 'YOU', 0
msgDealer db 'DEALER', 0
msgTot    db 'TOTAL:', 0
msgHit    db '[H]Hit [S]Stand [Q]Quit', 0
msgPWin   db 'YOU WIN! +$', 0
msgDWin   db 'DEALER WINS -$', 0
msgTie    db 'PUSH - BET RETURNED', 0
msgBust   db 'BUST! -$', 0
msgDBust  db 'DEALER BUSTS +$', 0
msg21     db 'BLACKJACK! +$', 0
msgAgain  db '[R]Again [Q]Quit', 0
msgHidden db '[?]', 0
msgChips  db '$', 0
msgBetLbl db 'BET:$', 0
msgPlace  db 'PLACE YOUR BET', 0
msgBroke  db 'YOU ARE BROKE!', 0
msgRestart db '[R]Restart [Q]Quit', 0
msgKeys   db '1=$100 2=$500 3=$1K', 0
msgKeys2  db '4=$5K 5=ALL C=CLR', 0
msgEnter  db '[ENTER] Deal', 0
; Card names
cardA  db 'A', 0
card2  db '2', 0
card3  db '3', 0
card4  db '4', 0
card5  db '5', 0
card6  db '6', 0
card7  db '7', 0
card8  db '8', 0
card9  db '9', 0
card10 db '10', 0
cardJ  db 'J', 0
cardQ  db 'Q', 0
cardK  db 'K', 0
cardnames dw offset cardA, offset card2, offset card3, offset card4
          dw offset card5, offset card6, offset card7, offset card8
          dw offset card9, offset card10, offset cardJ, offset cardQ
          dw offset cardK
; BMP file data
filename db 'bjbg.bmp',0
filename2 db 'broke.bmp',0
filehandle dw ?
Header db 54 dup (0)
Palette db 256*4 dup (0)
ScrLine db 320 dup (0)
ErrorMsg db 'Error', 13, 10 ,'$'
thinfont db 256 dup(0)
; char 32 = space
 db 00h,00h,00h,00h,00h,00h,00h,00h
; char 33 = !
 db 10h,10h,10h,10h,10h,00h,10h,00h
; char 34 = "
 db 28h,28h,00h,00h,00h,00h,00h,00h
; char 35 = #
 db 28h,7Ch,28h,28h,7Ch,28h,00h,00h
; char 36 = $
 db 10h,3Ch,50h,38h,14h,78h,10h,00h
; char 37 = %
 db 44h,08h,08h,10h,20h,20h,44h,00h
; char 38 = &
 db 30h,48h,30h,32h,4Ch,44h,3Ah,00h
; char 39 = '
 db 10h,10h,00h,00h,00h,00h,00h,00h
; char 40 = (
 db 08h,10h,20h,20h,20h,10h,08h,00h
; char 41 = )
 db 20h,10h,08h,08h,08h,10h,20h,00h
; char 42 = *
 db 00h,28h,10h,7Ch,10h,28h,00h,00h
; char 43 = +
 db 00h,10h,10h,7Ch,10h,10h,00h,00h
; char 44 = ,
 db 00h,00h,00h,00h,00h,10h,10h,20h
; char 45 = -
 db 00h,00h,00h,7Ch,00h,00h,00h,00h
; char 46 = .
 db 00h,00h,00h,00h,00h,00h,10h,00h
; char 47 = /
 db 04h,08h,08h,10h,20h,20h,40h,00h
; char 48 = 0
 db 38h,44h,4Ch,54h,64h,44h,38h,00h
; char 49 = 1
 db 10h,30h,10h,10h,10h,10h,38h,00h
; char 50 = 2
 db 38h,44h,04h,08h,10h,20h,7Ch,00h
; char 51 = 3
 db 38h,44h,04h,18h,04h,44h,38h,00h
; char 52 = 4
 db 08h,18h,28h,48h,7Ch,08h,08h,00h
; char 53 = 5
 db 7Ch,40h,78h,04h,04h,44h,38h,00h
; char 54 = 6
 db 18h,20h,40h,78h,44h,44h,38h,00h
; char 55 = 7
 db 7Ch,04h,08h,10h,10h,10h,10h,00h
; char 56 = 8
 db 38h,44h,44h,38h,44h,44h,38h,00h
; char 57 = 9
 db 38h,44h,44h,3Ch,04h,08h,30h,00h
; char 58 = :
 db 00h,00h,10h,00h,00h,10h,00h,00h
; char 59 = ;
 db 00h,00h,10h,00h,00h,10h,10h,20h
; char 60 = <
 db 04h,08h,10h,20h,10h,08h,04h,00h
; char 61 = =
 db 00h,00h,7Ch,00h,7Ch,00h,00h,00h
; char 62 = >
 db 40h,20h,10h,08h,10h,20h,40h,00h
; char 63 = ?
 db 38h,44h,04h,08h,10h,00h,10h,00h
; char 64 = @
 db 38h,44h,5Ch,54h,5Ch,40h,38h,00h
; char 65 = A
 db 10h,28h,44h,44h,7Ch,44h,44h,00h
; char 66 = B
 db 78h,44h,44h,78h,44h,44h,78h,00h
; char 67 = C
 db 38h,44h,40h,40h,40h,44h,38h,00h
; char 68 = D
 db 78h,44h,44h,44h,44h,44h,78h,00h
; char 69 = E
 db 7Ch,40h,40h,78h,40h,40h,7Ch,00h
; char 70 = F
 db 7Ch,40h,40h,78h,40h,40h,40h,00h
; char 71 = G
 db 38h,44h,40h,5Ch,44h,44h,3Ch,00h
; char 72 = H
 db 44h,44h,44h,7Ch,44h,44h,44h,00h
; char 73 = I
 db 38h,10h,10h,10h,10h,10h,38h,00h
; char 74 = J
 db 1Ch,08h,08h,08h,08h,48h,30h,00h
; char 75 = K
 db 44h,48h,50h,60h,50h,48h,44h,00h
; char 76 = L
 db 40h,40h,40h,40h,40h,40h,7Ch,00h
; char 77 = M
 db 44h,6Ch,54h,44h,44h,44h,44h,00h
; char 78 = N
 db 44h,64h,54h,4Ch,44h,44h,44h,00h
; char 79 = O
 db 38h,44h,44h,44h,44h,44h,38h,00h
; char 80 = P
 db 78h,44h,44h,78h,40h,40h,40h,00h
; char 81 = Q
 db 38h,44h,44h,44h,54h,48h,34h,00h
; char 82 = R
 db 78h,44h,44h,78h,50h,48h,44h,00h
; char 83 = S
 db 38h,44h,40h,38h,04h,44h,38h,00h
; char 84 = T
 db 7Ch,10h,10h,10h,10h,10h,10h,00h
; char 85 = U
 db 44h,44h,44h,44h,44h,44h,38h,00h
; char 86 = V
 db 44h,44h,44h,44h,28h,28h,10h,00h
; char 87 = W
 db 44h,44h,44h,44h,54h,6Ch,44h,00h
; char 88 = X
 db 44h,44h,28h,10h,28h,44h,44h,00h
; char 89 = Y
 db 44h,44h,28h,10h,10h,10h,10h,00h
; char 90 = Z
 db 7Ch,04h,08h,10h,20h,40h,7Ch,00h
; char 91 = [
 db 38h,20h,20h,20h,20h,20h,38h,00h
; char 92 = backslash
 db 40h,20h,20h,10h,08h,08h,04h,00h
; char 93 = ]
 db 38h,08h,08h,08h,08h,08h,38h,00h
; char 94 = ^
 db 10h,28h,44h,00h,00h,00h,00h,00h
; char 95 = _
 db 00h,00h,00h,00h,00h,00h,7Ch,00h
; char 96 = `
 db 20h,10h,00h,00h,00h,00h,00h,00h
; char 97 = a
 db 00h,00h,38h,04h,3Ch,44h,3Ch,00h
; char 98 = b
 db 40h,40h,78h,44h,44h,44h,78h,00h
; char 99 = c
 db 00h,00h,38h,44h,40h,44h,38h,00h
; char 100 = d
 db 04h,04h,3Ch,44h,44h,44h,3Ch,00h
; char 101 = e
 db 00h,00h,38h,44h,7Ch,40h,38h,00h
; char 102 = f
 db 18h,24h,20h,78h,20h,20h,20h,00h
; char 103 = g
 db 00h,00h,3Ch,44h,44h,3Ch,04h,38h
; char 104 = h
 db 40h,40h,78h,44h,44h,44h,44h,00h
; char 105 = i
 db 10h,00h,30h,10h,10h,10h,38h,00h
; char 106 = j
 db 08h,00h,18h,08h,08h,08h,48h,30h
; char 107 = k
 db 40h,40h,48h,50h,60h,50h,48h,00h
; char 108 = l
 db 30h,10h,10h,10h,10h,10h,38h,00h
; char 109 = m
 db 00h,00h,68h,54h,54h,44h,44h,00h
; char 110 = n
 db 00h,00h,78h,44h,44h,44h,44h,00h
; char 111 = o
 db 00h,00h,38h,44h,44h,44h,38h,00h
; char 112 = p
 db 00h,00h,78h,44h,44h,78h,40h,40h
; char 113 = q
 db 00h,00h,3Ch,44h,44h,3Ch,04h,04h
; char 114 = r
 db 00h,00h,58h,24h,20h,20h,20h,00h
; char 115 = s
 db 00h,00h,3Ch,40h,38h,04h,78h,00h
; char 116 = t
 db 20h,20h,78h,20h,20h,24h,18h,00h
; char 117 = u
 db 00h,00h,44h,44h,44h,44h,3Ch,00h
; char 118 = v
 db 00h,00h,44h,44h,44h,28h,10h,00h
; char 119 = w
 db 00h,00h,44h,44h,54h,6Ch,44h,00h
; char 120 = x
 db 00h,00h,44h,28h,10h,28h,44h,00h
; char 121 = y
 db 00h,00h,44h,44h,44h,3Ch,04h,38h
; char 122 = z
 db 00h,00h,7Ch,08h,10h,20h,7Ch,00h
; char 123 = {
 db 0Ch,10h,10h,20h,10h,10h,0Ch,00h
; char 124 = |
 db 10h,10h,10h,10h,10h,10h,10h,00h
; char 125 = }
 db 60h,10h,10h,08h,10h,10h,60h,00h
; char 126 = ~
 db 00h,00h,24h,58h,00h,00h,00h,00h
; char 127 = del
 db 00h,10h,28h,44h,44h,7Ch,00h,00h
; chars 128-255 (zeroed)
 db 1024 dup(0)
stdcolors db  0, 0, 0    ; 0  black
          db  0, 0,42    ; 1  blue
          db  0,42, 0    ; 2  green
          db  0,42,42    ; 3  cyan
          db 42, 0, 0    ; 4  red
          db 42, 0,42    ; 5  magenta
          db 42,21, 0    ; 6  brown
          db 42,42,42    ; 7  light grey
          db 21,21,21    ; 8  dark grey
          db 21,21,63    ; 9  light blue
          db 21,63,21    ; 10 light green
          db 21,63,63    ; 11 light cyan
          db 63,21,21    ; 12 light red
          db 63,21,63    ; 13 light magenta
          db 63,63,21    ; 14 yellow
          db 63,63,63    ; 15 white
; --------------------------

CODESEG

;============================================================
; BMP FILE PROCS
;============================================================

proc screencover
 push bp
 mov bp, sp
 push ax
 push cx
 push di
 push es

 mov ax, 0B800h
 mov es, ax
 xor di, di
 mov cx, 2000
 mov ax, 0720h

cls_loop:
 mov [es:di], ax
 add di, 2
 loop cls_loop

 pop es
 pop di
 pop cx
 pop ax
 pop bp
 ret
endp screencover

proc OpenFile
    mov ah, 3Dh
    xor al, al
    mov dx, offset filename
    int 21h
    jc openerror
    mov [filehandle], ax
    ret
openerror:
    mov dx, offset ErrorMsg
    mov ah, 9h
    int 21h
    ret
endp OpenFile

proc OpenFilebroke
    mov ah, 3Dh
    xor al, al
    mov dx, offset filename2
    int 21h
    jc openerror2
    mov [filehandle], ax
    ret
openerror2:
    mov dx, offset ErrorMsg
    mov ah, 9h
    int 21h
    ret
endp OpenFilebroke

proc ReadHeader
    mov ah, 3fh
    mov bx, [filehandle]
    mov cx, 54
    mov dx, offset Header
    int 21h
    ret
endp ReadHeader

proc ReadPalette
    mov ah, 3fh
    mov cx, 400h
    mov dx, offset Palette
    int 21h
    ret
endp ReadPalette

proc CopyPal
    mov si, offset Palette
    mov cx, 256
    mov dx, 3C8h
    mov al, 0
    out dx, al
    inc dx
PalLoop:
    mov al, [si+2]
    shr al, 2
    out dx, al
    mov al, [si+1]
    shr al, 2
    out dx, al
    mov al, [si]
    shr al, 2
    out dx, al
    add si, 4
    loop PalLoop
    ret
endp CopyPal

proc CopyBitmap
    mov ax, 0A000h
    mov es, ax
    mov cx, 200
PrintBMPLoop:
    push cx
    mov di, cx
    shl cx, 6
    shl di, 8
    add di, cx
    mov ah, 3fh
    mov cx, 320
    mov dx, offset ScrLine
    int 21h
    cld
    mov cx, 320
    mov si, offset ScrLine
    rep movsb
    pop cx
    loop PrintBMPLoop
    ret
endp CopyBitmap

proc close_bmp_file
    mov ah, 3eh
    mov bx, [filehandle]
    int 21h
    ret
endp close_bmp_file

;============================================================
; proc FixTextColors
; Description : Restores palette 0-15 to standard VGA text colors
;============================================================
proc FixTextColors
    push ax
    push cx
    push dx
    push si

    mov si, offset stdcolors
    mov dx, 3C8h
    mov al, 0
    out dx, al
    inc dx
    mov cx, 16
ftc_loop:
    mov al, [si]
    out dx, al
    mov al, [si+1]
    out dx, al
    mov al, [si+2]
    out dx, al
    add si, 3
    loop ftc_loop

    pop si
    pop dx
    pop cx
    pop ax
    ret
endp FixTextColors

;============================================================
; proc LoadFont
; Description : Points BIOS font vector (int 43h) to custom font
;               Works in mode 13h without resetting anything
;============================================================
proc LoadFont
    push ax
    push bx
    push dx
    push es

    ; int 43h vector at 0000:010C points to current 8x8 font
    ; overwrite it to point to our font data
    xor ax, ax
    mov es, ax                 ; ES = 0000 (IVT segment)

    mov ax, offset thinfont
    mov [es:010Ch], ax         ; offset
    mov ax, @data
    mov [es:010Eh], ax         ; segment

    pop es
    pop dx
    pop bx
    pop ax
    ret
endp LoadFont

;============================================================
; proc print_bmp_background
;============================================================
proc print_bmp_background
    push bp
    mov bp, sp
    push ax

    mov ax, 13h
    int 10h
    call OpenFile
    call ReadHeader
    call ReadPalette
    call CopyPal
    call CopyBitmap
    call close_bmp_file
    call FixTextColors
    call LoadFont

    pop ax
    pop bp
    ret
endp print_bmp_background

;============================================================
; proc redraw_bmp
; Description : Redraws BMP without resetting video mode
;============================================================
proc redraw_bmp
    push bp
    mov bp, sp
    push ax

    call OpenFile
    call ReadHeader
    call ReadPalette
    call CopyPal
    call CopyBitmap
    call close_bmp_file
    call FixTextColors

    pop ax
    pop bp
    ret
endp redraw_bmp

;============================================================
; proc redraw_bmp
; Description : Redraws BMP without resetting video mode
;============================================================
proc redraw_bmpbroke
    push bp
    mov bp, sp
    push ax

    call OpenFilebroke
    call ReadHeader
    call ReadPalette
    call CopyPal
    call CopyBitmap
    call close_bmp_file

    pop ax
    pop bp
    ret
endp redraw_bmpbroke

;============================================================
; proc printstr
; Description : Prints string using int 10h (works in mode 13h)
;               Stack params: [bp+4]=col, [bp+6]=row, [bp+8]=offset str,
;                             [bp+10]=color
;============================================================
proc printstr
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si

    mov si, [bp+8]
    mov dh, [byte bp+6]
    mov dl, [byte bp+4]

ps_loop:
    mov al, [si]
    cmp al, 0
    je ps_done

    ; set cursor
    push ax
    push dx
    mov ah, 02h
    mov bh, 0
    int 10h
    pop dx
    pop ax

    ; write char with color
    mov ah, 09h
    mov bl, [byte bp+10]
    mov bh, 0
    mov cx, 1
    int 10h

    inc dl
    inc si
    jmp ps_loop

ps_done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret
endp printstr

;============================================================
; proc printnumber
; Description : Prints number using int 10h (works in mode 13h)
;               Stack params: [bp+4]=col, [bp+6]=row, [bp+8]=number,
;                             [bp+10]=color
;============================================================
proc printnumber
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si

    mov ax, [bp+8]
    mov bx, 10
    xor cx, cx

pn_divloop:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne pn_divloop

    mov dh, [byte bp+6]
    mov dl, [byte bp+4]
    mov si, cx

pn_printloop:
    ; set cursor
    push dx
    mov ah, 02h
    mov bh, 0
    int 10h
    pop dx

    ; get digit
    pop ax
    add al, '0'

    ; write char
    push dx
    mov ah, 09h
    mov bl, [byte bp+10]
    mov bh, 0
    mov cx, 1
    int 10h
    pop dx

    inc dl
    dec si
    cmp si, 0
    jg pn_printloop

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret
endp printnumber

;============================================================
; proc randcard
;============================================================
proc randcard
    push bp
    mov bp, sp
    push ax
    push bx
    push dx
    push si
    push es

    mov si, [bp+4]
    mov ax, 40h
    mov es, ax
    mov bx, [es:6Ch]
    add bx, [si]
    mov ax, bx
    mov bx, 25173
    mul bx
    add ax, 13849
    mov si, [bp+4]
    mov [si], ax
    xor dx, dx
    mov bx, 13
    div bx
    inc dx
    mov [bp+6], dx

    pop es
    pop si
    pop dx
    pop bx
    pop ax
    pop bp
    ret
endp randcard

;============================================================
; proc cardvalue
;============================================================
proc cardvalue
    push bp
    mov bp, sp
    push ax
    mov ax, [bp+4]
    cmp ax, 10
    jle cv_ok
    mov ax, 10
cv_ok:
    mov [bp+6], ax
    pop ax
    pop bp
    ret
endp cardvalue

;============================================================
; proc calchand
;============================================================
proc calchand
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si

    mov si, [bp+4]
    mov cx, [bp+6]
    xor dx, dx
    xor bx, bx

ch_loop:
    cmp cx, 0
    jle ch_aces
    mov al, [si]
    xor ah, ah
    push 0
    push ax
    call cardvalue
    pop ax
    pop ax
    add dx, ax
    mov al, [si]
    cmp al, 1
    jne ch_notace
    inc bx
ch_notace:
    inc si
    dec cx
    jmp ch_loop

ch_aces:
    cmp bx, 0
    jle ch_done
    cmp dx, 11
    jg ch_done
    add dx, 10
    dec bx
    jmp ch_aces

ch_done:
    mov [bp+8], dx
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret
endp calchand

;============================================================
; proc dealcard
;============================================================
proc dealcard
    push bp
    mov bp, sp
    push ax
    push bx
    push si

    push 0
    mov ax, [bp+8]
    push ax
    call randcard
    pop ax
    pop ax

    mov si, [bp+4]
    mov bx, [bp+6]
    mov bx, [bx]
    mov [si + bx], al
    mov si, [bp+6]
    inc [word si]

    pop si
    pop bx
    pop ax
    pop bp
    ret
endp dealcard

;============================================================
; proc printcards
; Description : Prints cards starting at col 15, 3 apart (40-col mode)
;============================================================
proc printcards
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si

    mov cx, [bp+8]
    mov si, [bp+6]
    mov dx, 15                 ; starting col for 40-col mode
    xor bx, bx

pc_loop:
    cmp bx, cx
    jge pc_done

    mov al, [si + bx]
    xor ah, ah
    dec ax

    push bx
    push cx
    mov bx, [bp+10]
    add ax, ax
    add bx, ax
    mov ax, [bx]
    pop cx
    pop bx

    push 0Fh
    push ax
    mov ax, [bp+4]
    push ax
    push dx
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    add dx, 3
    inc bx
    jmp pc_loop

pc_done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret
endp printcards

;============================================================
; proc showtotal
; Description : Prints "TOTAL: xx" (40-col positions)
;============================================================
proc showtotal
    push bp
    mov bp, sp
    push ax
    push cx
    push dx

    mov ax, 0Bh
    push ax
    mov ax, offset msgTot
    push ax
    mov ax, [bp+4]
    push ax
    mov ax, 15
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    push 0
    mov ax, [bp+8]
    push ax
    mov ax, [bp+6]
    push ax
    call calchand
    pop ax
    pop ax
    pop ax

    push 0Eh
    push ax
    mov ax, [bp+4]
    push ax
    mov ax, 22
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax

    pop dx
    pop cx
    pop ax
    pop bp
    ret
endp showtotal

;============================================================
; proc drawchipbar
; Description : Draws chips/bet at row 0 (40-col positions)
;============================================================
proc drawchipbar
    push bp
    mov bp, sp
    push ax

    ; "$" at col 1
    mov ax, 0Ah
    push ax
    mov ax, offset msgChips
    push ax
    mov ax, 0
    push ax
    mov ax, 1
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; chips number at col 2
    mov ax, 0Eh
    push ax
    mov ax, [bp+4]
    push ax
    mov ax, 0
    push ax
    mov ax, 2
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax

    ; "BET:$" at col 25
    mov ax, 0Ah
    push ax
    mov ax, offset msgBetLbl
    push ax
    mov ax, 0
    push ax
    mov ax, 25
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; bet number at col 30
    mov ax, 0Eh
    push ax
    mov ax, [bp+6]
    push ax
    mov ax, 0
    push ax
    mov ax, 30
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax

    pop ax
    pop bp
    ret
endp drawchipbar


;============================================================
;   MAIN PROGRAM
;============================================================
;
; MODE 13h LAYOUT (40 cols x 25 rows):
;   Row 0  : $xxxxx         BET:$xxxxx
;   Row 2  : = BLACKJACK =
;   Row 4  : DEALER
;   Row 5  : cards / [?]
;   Row 6  : TOTAL: xx (reveal)
;   Row 8  : keybinds / bet keys
;   Row 10 : bet keys row 2 / enter
;   Row 12 : result message
;   Row 16 : YOU
;   Row 17 : cards
;   Row 18 : TOTAL: xx
;   Row 21 : [R]Again [Q]Quit
;
;============================================================
start:
    mov ax, @data
    mov ds, ax

    ; one-time graphics init: mode 13h + BMP + palette + font
    call print_bmp_background

restart_game:
    mov [chips], 10000

newgame:
    mov [pcount], 0
    mov [dcount], 0
    mov [ptotal], 0
    mov [dtotal], 0
    mov [bet], 0

    cmp [chips], 0
    jg bet_screen
    jmp broke_screen

; ========================
; BETTING SCREEN
; ========================
bet_screen:
    call redraw_bmp

    mov ax, [bet]
    push ax
    mov ax, [chips]
    push ax
    call drawchipbar
    pop ax
    pop ax

    ; title row 2
    mov ax, 0Eh
    push ax
    mov ax, offset msgTitle
    push ax
    mov ax, 2
    push ax
    mov ax, 13
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; "PLACE YOUR BET" row 5
    mov ax, 0Fh
    push ax
    mov ax, offset msgPlace
    push ax
    mov ax, 5
    push ax
    mov ax, 12
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; key guide row 8
    mov ax, 0Bh
    push ax
    mov ax, offset msgKeys
    push ax
    mov ax, 8
    push ax
    mov ax, 10
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; key guide row 10
    mov ax, 0Bh
    push ax
    mov ax, offset msgKeys2
    push ax
    mov ax, 10
    push ax
    mov ax, 11
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; [ENTER] Deal row 12
    mov ax, 0Eh
    push ax
    mov ax, offset msgEnter
    push ax
    mov ax, 12
    push ax
    mov ax, 14
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

; --- bet input loop ---
bet_loop:
    mov ah, 0
    int 16h

    cmp al, '1'
    je add_100
    cmp al, '2'
    je add_500
    cmp al, '3'
    je add_1000
    cmp al, '4'
    je add_5000
    cmp al, '5'
    je do_allin
    cmp al, 'c'
    je do_clear
    cmp al, 13
    je try_deal
    cmp al, 'q'
    jne bet_loop
    jmp exitgame

add_100:
    mov ax, [bet]
    add ax, 100
    cmp ax, [chips]
    jg bet_loop
    mov [bet], ax
    jmp bet_screen

add_500:
    mov ax, [bet]
    add ax, 500
    cmp ax, [chips]
    jg bet_loop
    mov [bet], ax
    jmp bet_screen

add_1000:
    mov ax, [bet]
    add ax, 1000
    cmp ax, [chips]
    jg bet_loop
    mov [bet], ax
    jmp bet_screen

add_5000:
    mov ax, [bet]
    add ax, 5000
    cmp ax, [chips]
    jg bet_loop
    mov [bet], ax
    jmp bet_screen

do_allin:
    mov ax, [chips]
    mov [bet], ax
    jmp bet_screen

do_clear:
    mov [bet], 0
    jmp bet_screen

try_deal:
    cmp [bet], 0
    jne try_deal_ok
    jmp bet_loop
try_deal_ok:
    jmp start_dealing

; ========================
; DEAL CARDS
; ========================
start_dealing:
    mov ax, [chips]
    sub ax, [bet]
    mov [chips], ax

    mov ax, offset rndseed
    push ax
    mov ax, offset pcount
    push ax
    mov ax, offset phand
    push ax
    call dealcard
    pop ax
    pop ax
    pop ax

    mov ax, offset rndseed
    push ax
    mov ax, offset dcount
    push ax
    mov ax, offset dhand
    push ax
    call dealcard
    pop ax
    pop ax
    pop ax

    mov ax, offset rndseed
    push ax
    mov ax, offset pcount
    push ax
    mov ax, offset phand
    push ax
    call dealcard
    pop ax
    pop ax
    pop ax

    mov ax, offset rndseed
    push ax
    mov ax, offset dcount
    push ax
    mov ax, offset dhand
    push ax
    call dealcard
    pop ax
    pop ax
    pop ax

; ========================
; DISPLAY (player turn)
; ========================
display_state:
    call redraw_bmp

    mov ax, [bet]
    push ax
    mov ax, [chips]
    push ax
    call drawchipbar
    pop ax
    pop ax

    ; title row 2
    mov ax, 0Eh
    push ax
    mov ax, offset msgTitle
    push ax
    mov ax, 2
    push ax
    mov ax, 13
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; "DEALER" row 4
    mov ax, 0Bh
    push ax
    mov ax, offset msgDealer
    push ax
    mov ax, 4
    push ax
    mov ax, 17
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; dealer first card at col 17
    mov bx, offset dhand
    mov al, [bx]
    xor ah, ah
    dec ax
    mov bx, offset cardnames
    add ax, ax
    add bx, ax
    mov ax, [bx]

    push 0Fh
    push ax
    mov ax, 5
    push ax
    mov ax, 17
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; [?] at col 20
    mov ax, 0Ch
    push ax
    mov ax, offset msgHidden
    push ax
    mov ax, 5
    push ax
    mov ax, 20
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; keybinds row 9
    mov ax, 07h
    push ax
    mov ax, offset msgHit
    push ax
    mov ax, 9
    push ax
    mov ax, 8
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; "YOU" row 16
    mov ax, 0Bh
    push ax
    mov ax, offset msgPlayer
    push ax
    mov ax, 16
    push ax
    mov ax, 18
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; player cards row 17
    mov ax, offset cardnames
    push ax
    mov ax, [pcount]
    push ax
    mov ax, offset phand
    push ax
    mov ax, 17
    push ax
    call printcards
    pop ax
    pop ax
    pop ax
    pop ax

    ; player total row 18
    mov ax, [pcount]
    push ax
    mov ax, offset phand
    push ax
    mov ax, 18
    push ax
    call showtotal
    pop ax
    pop ax
    pop ax

    ; calc player total
    push 0
    mov ax, [pcount]
    push ax
    mov ax, offset phand
    push ax
    call calchand
    pop ax
    pop ax
    pop ax
    mov [ptotal], ax

    ; check blackjack
    cmp ax, 21
    jne not_blackjack
    mov ax, [pcount]
    cmp ax, 2
    jne check_bust

    ; BLACKJACK!
    mov ax, [bet]
    mov bx, ax
    shr bx, 1
    add ax, ax
    add ax, bx
    add [chips], ax

    mov ax, 0Eh
    push ax
    mov ax, offset msg21
    push ax
    mov ax, 12
    push ax
    mov ax, 10
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    mov ax, [bet]
    mov bx, ax
    shr bx, 1
    add ax, bx
    push 0Eh
    push ax
    mov ax, 12
    push ax
    mov ax, 24
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax

    jmp show_again

not_blackjack:
check_bust:
    mov ax, [ptotal]
    cmp ax, 21
    jle no_bust

    mov ax, 04h
    push ax
    mov ax, offset msgBust
    push ax
    mov ax, 12
    push ax
    mov ax, 12
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    push 04h
    mov ax, [bet]
    push ax
    mov ax, 12
    push ax
    mov ax, 21
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax

    jmp show_again

no_bust:
    mov ah, 0
    int 16h

    cmp al, 'h'
    je player_hit
    cmp al, 's'
    je player_stand
    cmp al, 'q'
    jne no_bust
    jmp exitgame

player_hit:
    mov ax, offset rndseed
    push ax
    mov ax, offset pcount
    push ax
    mov ax, offset phand
    push ax
    call dealcard
    pop ax
    pop ax
    pop ax
    jmp display_state

player_stand:
dealer_loop:
    push 0
    mov ax, [dcount]
    push ax
    mov ax, offset dhand
    push ax
    call calchand
    pop ax
    pop ax
    pop ax
    mov [dtotal], ax

    cmp ax, 17
    jge dealer_done

    mov ax, offset rndseed
    push ax
    mov ax, offset dcount
    push ax
    mov ax, offset dhand
    push ax
    call dealcard
    pop ax
    pop ax
    pop ax
    jmp dealer_loop

dealer_done:
    ; ========================
    ; FINAL REVEAL
    ; ========================
    call redraw_bmp

    mov ax, [bet]
    push ax
    mov ax, [chips]
    push ax
    call drawchipbar
    pop ax
    pop ax

    ; title
    mov ax, 0Eh
    push ax
    mov ax, offset msgTitle
    push ax
    mov ax, 2
    push ax
    mov ax, 13
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; "DEALER" row 4
    mov ax, 0Bh
    push ax
    mov ax, offset msgDealer
    push ax
    mov ax, 4
    push ax
    mov ax, 17
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; dealer cards revealed row 5
    mov ax, offset cardnames
    push ax
    mov ax, [dcount]
    push ax
    mov ax, offset dhand
    push ax
    mov ax, 5
    push ax
    call printcards
    pop ax
    pop ax
    pop ax
    pop ax

    ; dealer total row 6
    mov ax, [dcount]
    push ax
    mov ax, offset dhand
    push ax
    mov ax, 6
    push ax
    call showtotal
    pop ax
    pop ax
    pop ax

    ; "YOU" row 16
    mov ax, 0Bh
    push ax
    mov ax, offset msgPlayer
    push ax
    mov ax, 16
    push ax
    mov ax, 18
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

    ; player cards row 17
    mov ax, offset cardnames
    push ax
    mov ax, [pcount]
    push ax
    mov ax, offset phand
    push ax
    mov ax, 17
    push ax
    call printcards
    pop ax
    pop ax
    pop ax
    pop ax

    ; player total row 18
    mov ax, [pcount]
    push ax
    mov ax, offset phand
    push ax
    mov ax, 18
    push ax
    call showtotal
    pop ax
    pop ax
    pop ax

    ; --- determine winner ---
    mov ax, [dtotal]
    cmp ax, 21
    jle no_dbust_jmp
    jmp dealer_busts
no_dbust_jmp:
    mov ax, [ptotal]
    mov bx, [dtotal]
    cmp ax, bx
    jle no_pwin_jmp
    jmp player_wins
no_pwin_jmp:
    cmp ax, bx
    jge no_dwin_jmp
    jmp dealer_wins
no_dwin_jmp:

    ; TIE
    mov ax, [bet]
    add [chips], ax
    mov ax, 0Bh
    push ax
    mov ax, offset msgTie
    push ax
    mov ax, 12
    push ax
    mov ax, 10
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax
    jmp update_chipbar

dealer_busts:
    mov ax, [bet]
    add ax, ax
    add [chips], ax
    mov ax, 0Ah
    push ax
    mov ax, offset msgDBust
    push ax
    mov ax, 12
    push ax
    mov ax, 10
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax
    push 0Ah
    mov ax, [bet]
    push ax
    mov ax, 12
    push ax
    mov ax, 26
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax
    jmp update_chipbar

player_wins:
    mov ax, [bet]
    add ax, ax
    add [chips], ax
    mov ax, 0Ah
    push ax
    mov ax, offset msgPWin
    push ax
    mov ax, 12
    push ax
    mov ax, 12
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax
    push 0Ah
    mov ax, [bet]
    push ax
    mov ax, 12
    push ax
    mov ax, 24
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax
    jmp update_chipbar

dealer_wins:
    mov ax, 04h
    push ax
    mov ax, offset msgDWin
    push ax
    mov ax, 12
    push ax
    mov ax, 10
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax
    push 04h
    mov ax, [bet]
    push ax
    mov ax, 12
    push ax
    mov ax, 25
    push ax
    call printnumber
    pop ax
    pop ax
    pop ax
    pop ax

update_chipbar:
    mov ax, [bet]
    push ax
    mov ax, [chips]
    push ax
    call drawchipbar
    pop ax
    pop ax

show_again:
    mov ax, [bet]
    push ax
    mov ax, [chips]
    push ax
    call drawchipbar
    pop ax
    pop ax

    mov ax, 07h
    push ax
    mov ax, offset msgAgain
    push ax
    mov ax, 21
    push ax
    mov ax, 12
    push ax
    call printstr
    pop ax
    pop ax
    pop ax
    pop ax

wait_again:
    mov ah, 0
    int 16h
    cmp al, 'r'
    jne wait_cont
    jmp newgame
wait_cont:
    cmp al, 'q'
    jne wait_again
    jmp exitgame

; ========================
; BROKE SCREEN
; ========================
broke_screen:
call redraw_bmpbroke

broke_wait:
    mov ah, 0
    int 16h
    cmp al, 'r'
    jne broke_cont
    jmp restart_game
broke_cont:
    cmp al, 'q'
    jne broke_wait

exitgame:
    ; back to text mode
    mov ax, 03h
    int 10h
    mov ax, 4C00h
    int 21h
END start