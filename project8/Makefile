CXX     = mpicxx
CXXFLAGS = -O3 -Wall
LDLIBS  = -lm
NP     ?= 4

proj08: proj08.cpp
	$(CXX) $(CXXFLAGS) -o $@ $< $(LDLIBS)

run: proj08
	mpiexec -np $(NP) ./proj08

clean:
	rm -f proj08

.PHONY: run clean
