.PHONY: all
all: hello-world-example hello-world

hello-world-example: hello-world-example.o
	gcc hello-world-example.o -o hello-world-example

hello-world-example.o: hello-world-example.S
	gcc -c hello-world-example.S -o hello-world-example.o

hello-world-example.S: hello-world-example.c
	gcc -S -O0 hello-world-example.c -o hello-world-example.S

hello-world: hello-world.o
	gcc hello-world.o -o hello-world

hello-world.o: hello-world.S
	gcc -c hello-world.S -o hello-world.o
