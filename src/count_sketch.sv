module count_sketch #(
    parameter int D = 256,    // input vector dimension
    parameter int M = 64,     // output sketch dimension
    parameter int W = 16      // data width
)(
    input  logic                 clk,
    input  logic                 rst_n,
    input  logic [W-1:0]         x_in [D],
    input  logic                 valid_in,
    output logic signed [W-1:0]  sketch_out [M],
    output logic                 valid_out
);
    integer i;

    // hashing
    logic sign;
    logic [$clog2(M)-1:0] bin;
    logic [$clog2(D)-1:0] idx;

    // hashing constants (make random?)
    localparam longint unsigned P = 2**61 - 1; // large prime
    localparam int A_bin  = 123412341234;
    localparam int B_bin  = 8756875687568756;
    localparam int A_sign = 129812981298;
    localparam int B_sign = 48723192837;

    //////// hashing modules ////////
    // hash bin
    hash_int #(
        .P (P),
        .A (A_bin),
        .B (B_bin),
        .M (M),
        .W ($clog2(D))
    ) hash_bin (
        .x_in     (idx),
        .hash_out (bin)
    );

    // hash to {0,1}
    hash_int #(
        .P (P),
        .A (A_sign),
        .B (B_sign),
        .M (2),
        .W ($clog2(D))
    ) hash_sign (
        .x_in     (idx),
        .hash_out (sign)
    );

    ////////  control ////////

    typedef enum logic [1:0] {
        IDLE,
        RUN,
        DONE
    } state_t;

    state_t state, next_state;

    // 
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            idx <= 0;
            valid_out <= 0;
            for (i = 0; i < M; i++) begin
                sketch_out[i] <= '0;
            end
        end else begin
            state <= next_state;

            case (state)
                IDLE: begin
                    valid_out <= 0;
                    if (valid_in) begin
                        idx <= '0;
                    end
                end

                RUN: begin
                    // acc sign*x[i] to bins
                    if (idx < D) begin
                        if (sign)
                            sketch_out[bin] <= sketch_out[bin] + x_in[idx];
                        else
                            sketch_out[bin] <= sketch_out[bin] - x_in[idx];
                        idx <= idx + 1;
                    end
                end

                DONE: begin
                    valid_out <= 1;
                end
            endcase
        end
    end

    // next-state
    always_comb begin
        next_state = state;
        case (state)
            IDLE: if (valid_in) next_state = RUN;
            RUN:  if (idx == D-1) next_state = DONE;
            DONE: if (!valid_in) next_state = IDLE;
        endcase
    end

endmodule
