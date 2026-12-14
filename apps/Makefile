TARGET = libmikanos.a
KERNEL = ../kernel/kernel.elf

CPPFLAGS += -I.
CFLAGS   += -O2 -Wall -g --target=x86_64-elf -ffreestanding -fPIE
CXXFLAGS += -O2 -Wall -g --target=x86_64-elf -ffreestanding -fPIE\
            -fno-exceptions -fno-rtti -std=c++17
LDFLAGS += --entry main -z norelro --image-base 0 --static -pie

.PHONY: all
all: $(TARGET)

libmikanos.a: libmikanos.o
	ar rcs $@ $<

%.o: %.cpp Makefile
	clang++ $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@

libmikanos.o: libmikanos.cpp Makefile

libmikanos.cpp: $(KERNEL)
	./genlibmikanos.sh $<

.PHONY: clean distclean
clean distclean:
	-rm -f $(TARGET) *.o libmikanos.cpp mikanos_symbols.* mikanos_calls.cpp
