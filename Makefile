.PHONY: all clean

all:
	@echo "Compiling with Icarus Verilog"
	@rm -f simv
	iverilog -g2012 -o simv src/*.sv
	vvp simv

clean:
	rm -f simv *.vcd
