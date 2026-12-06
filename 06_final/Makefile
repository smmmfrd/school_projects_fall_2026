#Makefile
OBJECT_FILES	= mersenne_driver.o mersenne.o
SOURCE_FILES	= mersenne_driver.cpp mersenne.s
BINARY_OUTPUT	= mersenne_driver.out

all: mersenne_driver.out

mersenne_driver.out: $(OBJECT_FILES)
	$(CC) -o $@ $^

%.o: %.s
	as -c -o $@ $<
%.o: %.c
	$(CC) -c -o $@ $<

clean:
	rm -f $(OBJECT_FILES) $(BINARY_OUTPUT)

run: $(BINARY_OUTPUT)
	./$(BINARY_OUTPUT)
