CXX      ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wextra -pthread

HDRS := $(wildcard src/*.hpp)

.PHONY: all test clean

all: build/scheduler.o

build/%.o: src/%.cpp $(HDRS) | build
	$(CXX) $(CXXFLAGS) -c -o $@ $<

build:
	mkdir -p build

test: build/test_scheduler
	./build/test_scheduler

build/test_scheduler: tests/test_scheduler.cpp build/scheduler.o $(HDRS) | build
	$(CXX) $(CXXFLAGS) -Isrc -o $@ tests/test_scheduler.cpp build/scheduler.o

clean:
	rm -rf build
