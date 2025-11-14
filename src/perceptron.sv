module perceptron #(
    parameter N = 4,               // dimention of input vector
    parameter DATA_WIDTH = 8       // bit width
)(
    input  logic clk,
    input  logic rst_n,
    input  logic train_en,             
    input  logic signed [DATA_WIDTH-1:0] x [N],  // input vector
    input  logic target,   // label for training
    output logic inference
);

    integer i;
    logic signed [DATA_WIDTH-1:0] w [N];   // weight registers
    logic signed [DATA_WIDTH+N-1:0] sum;

    // forward pass
    always_comb begin
        sum = 0;
        for (i = 0; i < N; i++)
            sum += x[i] * w[i];

        inference = (sum >= 0);
    end

    // training
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < N; i++)
                w[i] <= 0;
        end else if (train_en) begin
            for (i = 0; i < N; i++)
                w[i] <= w[i] + (target - inference) * x[i];
        end
    end
    
endmodule
