main: object
    ld -o main main.o -dynamic-linker /lib64/ld-linux-x86-64.so.2  -lc -L. -lraylib -lm -lX11

object:
    fasm main.asm
