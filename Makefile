all: bin/main

RoboticArm.o: RoboticArm.cpp RoboticArm.h
	g++ -c RoboticArm.cpp

main.o: main.cpp RoboticArm.h
	g++ -c main.cpp

bin/main: main.o RoboticArm.o
	mkdir -p bin
	g++ -o bin/main main.o RoboticArm.o

test: all
	./bin/main

clean:
	rm -rf *.o bin
