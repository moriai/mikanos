TARGET = libmikanos.a
KERNEL = ../kernel/kernel.elf

CPPFLAGS += -I.
CFLAGS   += -O2 -Wall -g --target=x86_64-elf -ffreestanding -fPIE
CXXFLAGS += -O2 -Wall -g --target=x86_64-elf -ffreestanding -fPIE\
            -fno-exceptions -fno-rtti -std=c++17
LDFLAGS += --entry main -z norelro --image-base 0 --static -pie

.PHONY: all
all: $(TARGET)

libmikanos.a: funcall.o
	ar rcs $@ $<

%.o: %.cpp Makefile
	clang++ $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@

%.o: %.asm Makefile
	nasm -f elf64 -o $@ $<

funcall.asm: $(KERNEL) mikanos.h
	./genfuncall.sh $<

.PHONY: clean distclean
clean distclean:
	-rm -f $(TARGET) *.o funcall.asm mikanos_symbols.txt
