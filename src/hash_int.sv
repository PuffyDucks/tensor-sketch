module hash_int #(
    parameter int P = 2147483647, // large prime number
    parameter int A = 17, // rand int in [1, P-1]
    parameter int B = 29, // rand int in [0, P-1]
    parameter int M = 64, // output size
    parameter int W = 32  // data width
)(
    input  logic [W-1:0] x_in,
    output logic [$clog2(M)-1:0] hash_out                                                   
);
    always_comb begin
        hash_out = ((A * x_in + B) % P) % M;
    end
endmodule
