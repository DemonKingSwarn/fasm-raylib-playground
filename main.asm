format ELF64

section '.text' executable
public _start

; libc
extrn printf
extrn _exit

; raylib
extrn InitWindow
extrn WindowShouldClose
extrn BeginDrawing
extrn EndDrawing
extrn CloseWindow
extrn ClearBackground
extrn SetTargetFPS
extrn DrawCircleV
extrn GetFrameTime

_start:
  mov rdi, 60
  call SetTargetFPS

  mov rdi, 1280
  mov rsi, 720
  mov rdx, title
  call InitWindow

.again:
  call WindowShouldClose
  test al, al
  jnz .over

  call BeginDrawing
  mov rdi, 0xFF181818
  call ClearBackground

  ; deltatime
  mov dword [time_scale], 1.0
  call GetFrameTime 
  mulss xmm0, dword [time_scale]
  movss dword [delta], xmm0

 ; position.y += velocity * delta
  movss xmm0, dword [velocity]
  mulss xmm0, dword [delta]
  addss xmm0, dword [position+4]
  movss dword [position+4], xmm0

  movq xmm0, qword [position]    ; center (x, y)
  movss xmm1, dword [radius]     ; radius
  mov rdi, 0xFF0000FF            ; color (red)
  call DrawCircleV 
    
  call EndDrawing

  jmp .again
 
.over:
  call CloseWindow
  mov rdi, 0
  call _exit

section 'data' writeable
title: db "Meine Freunde, das ist Raylib aus fasm.", 0

position: dd 640.0, 350.0
radius: dd 100.0
velocity: dd 200.0
time_scale: dd 1.0
delta: dd 0.0

section '.note.GNU-stack'
