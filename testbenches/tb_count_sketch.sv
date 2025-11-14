`timescale 1ns/1ps

module tb_count_sketch;
    localparam int D = 8;
    localparam int M = 4;
    localparam int W = 16;

    logic                 clk;
    logic                 rst_n;
    logic [W-1:0]         x_in [D];
    logic                 valid_in;
    logic signed [W-1:0]  sketch_out [M];
    logic                 valid_out;

    // dut
    count_sketch #(
        .D(D),
        .M(M),
        .W(W)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .x_in(x_in),
        .valid_in(valid_in),
        .sketch_out(sketch_out),
        .valid_out(valid_out)
    );

    // clock 
    always #5 clk = ~clk;

    // reset
    initial begin
        clk = 0;
        rst_n = 0;
        valid_in = 0;
        #20;
        rst_n = 1;
    end

    // stimulus
    initial begin
        @(posedge rst_n);
        @(posedge clk);

        // initialize input vector
        for (int i = 0; i < D; i++) begin
            x_in[i] = i + 1;
        end

        // assert valid_in
        valid_in = 1;
        @(posedge clk);
        wait (dut.state == dut.RUN);
        @(posedge clk);
        valid_in = 0;

        // wait until valid_out asserted (after D cycles)
        wait (valid_out);
        @(posedge clk);

        // display results
        for (int i = 0; i < M; i++) begin
            $display("sketch_out[%0d] = %0d", i, dut.sketch_out[i]);
        end
        $display("Finished\n");
        #20;
        $finish;
    end
    
    initial begin
        $display("time\tstate\tval_in\tval_out\tidx\tout[0]\tout[1]\tout[2]\tout[3]");
        $monitor("%0t\t%0d\t%b\t%b\t%d\t%d\t%d\t%d\t%d", $time, 
                  dut.state, valid_in, valid_out, dut.idx, 
                  dut.sketch_out[0], dut.sketch_out[1], 
                  dut.sketch_out[2], dut.sketch_out[3]);
    end 

endmodule