.PHONY: all clean

all:
	@echo "Compiling with Icarus Verilog"
	@rm -f simv
	iverilog -g2012 -o simv tb_count_sketch.sv count_sketch.sv hash_int.sv
	vvp simv

clean:
	rm -f simv *.vcd
