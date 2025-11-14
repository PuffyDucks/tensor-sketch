`timescale 1ns/1ps

module tb_perceptron;
    parameter N = 2;
    parameter DATA_WIDTH = 8;

    logic clk, rst_n, train_en;
    logic signed [DATA_WIDTH-1:0] x [N+1];
    logic target, inference;

    perceptron #(
        .N(N+1),
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .train_en(train_en),
        .x(x),
        .target(target),
        .inference(inference)
    );

    logic signed [DATA_WIDTH-1:0] inputs [4][N];
    logic targets [4];

    // AND training
    initial begin
        inputs[0][0] = 0;  inputs[0][1] = 0;
        inputs[1][0] = 0;  inputs[1][1] = 1;
        inputs[2][0] = 1;  inputs[2][1] = 0;
        inputs[3][0] = 1;  inputs[3][1] = 1;

        targets[0] = 0;
        targets[1] = 0;
        targets[2] = 0;
        targets[3] = 1;
    end

    // clock
    always #5 clk = ~clk;

    // train for 10 epochs
    initial begin
        clk = 0; rst_n = 0; train_en = 0;
        #10 rst_n = 1;
        for (int epoch = 0; epoch < 10; epoch++) begin
            for (int s = 0; s < 4; s++) begin
                for (int i = 0; i < N; i++) begin
                    x[i] = inputs[s][i];
                end
                x[2] = 1;
                target = targets[s];
                train_en = 1;
                #10 train_en = 0;
                #10;
            end
        end

        // display final output
        for (int s = 0; s < 4; s++) begin
            for (int i = 0; i < N; i++) begin
                x[i] = inputs[s][i];
            end
            #5 $display("Input=%d,%d, Output=%0d", x[0], x[1], inference);
        end

        $finish;
    end
endmodule
