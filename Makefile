.PHONY: all clean

all:
	@echo "Compiling count_sketch with Icarus Verilog"
	@rm -f simv
	iverilog -g2012 -o simv src/tb_perceptron.sv src/perceptron.sv testbenches/tb_count_sketch.sv 
	vvp simv

cs:
	@echo "Compiling count_sketch with Icarus Verilog"
	@rm -f simv
	iverilog -g2012 -o simv src/count_sketch.sv src/hash_int.sv testbenches/tb_count_sketch.sv 
	vvp simv

perceptron:
	@echo "Compiling perceptron with Icarus Verilog"
	@rm -f simv
	iverilog -g2012 -o simv src/perceptron.sv testbenches/tb_perceptron.sv 
	vvp simv

clean:
	rm -f simv *.vcd
