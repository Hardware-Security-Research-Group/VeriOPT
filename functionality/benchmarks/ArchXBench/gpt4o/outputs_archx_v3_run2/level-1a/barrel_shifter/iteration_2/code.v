module barrel_shifter #(parameter N = 8, M = $clog2(N)) (
    input [N-1:0] data,           // Input data word
    input [M-1:0] shamt,          // Shift amount control
    input dir,                    // Direction control: 0 for left, 1 for right
    input arith,                  // Arithmetic control for right shifts
    output reg [N-1:0] out        // Shifted output data
);

    // Step 2: Intermediate Signals
    // Declare 'stage' as reg to allow assignment in always block
    reg [N-1:0] stage[N:0];      // Array to hold intermediate results for each stage

    // Step 3: Multiplexer Logic
    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin: shift_stages
            always @(*) begin
                // Fix: Initialize stage[0] with input data inside the always block
                stage[0] = data;

                if (dir == 0) begin
                    // Left shift
                    if (shamt[i]) begin
                        stage[i + 1] = stage[i] << (1 << i);
                    end else begin
                        stage[i + 1] = stage[i];
                    end
                end else begin
                    // Right shift
                    if (shamt[i]) begin
                        if (arith) begin
                            // Arithmetic right shift
                            stage[i + 1] = (stage[i] >> (1 << i)) | 
                                           ({N{stage[i][N-1]}} << (N - (1 << i)));
                        end else begin
                            // Logical right shift
                            stage[i + 1] = stage[i] >> (1 << i);
                        end
                    end else begin
                        stage[i + 1] = stage[i];
                    end
                end
            end
        end
    endgenerate

    // Step 5: Output Assignment
    always @(*) begin
        out = stage[N];
    end

endmodule