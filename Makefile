NASM=nasm
LD=ld
FLAGS=-f elf64

all: hello representation

hello: hello.o
	$(LD) hello.o -o hello

hello.o: hello.asm
	$(NASM) $(FLAGS) hello.asm -o hello.o

representation: representation.o
	$(LD) representation.o -o representation

representation.o: representation.asm
	$(NASM) $(FLAGS) representation.asm -o representation.o

run:
	./representation

clean:
	rm -f *.o hello representation
