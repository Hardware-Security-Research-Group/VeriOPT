module barrel_shifter #(parameter N = 16, parameter M = 4) (
    input [N-1:0] data,       // Input data word
    input [M-1:0] shamt,      // Shift amount control signal
    input dir,                // Direction control: 0 for left, 1 for right
    input arith,              // Arithmetic shift control for right shifts
    output reg [N-1:0] out    // Shifted output data
);

    // Wire to hold the fill bit for right arithmetic shifts
    wire fill_bit;
    assign fill_bit = data[N-1]; // Always take the MSB for arithmetic shifts

    // Intermediate wire arrays to hold shifted data through each stage
    wire [N-1:0] stage [0:M];

    // Initialize the first stage with input data
    assign stage[0] = data;

    // Generate shift stages based on shamt
    generate
        genvar i;
        for (i = 0; i < M; i = i + 1) begin : shift_stages
            assign stage[i+1] = (dir == 0) ? // Left Shift
                                ((shamt[i] ? (stage[i] << (1 << i)) : stage[i])) :
                                ((shamt[i] ? (arith ? { { (1 << i) {fill_bit} }, stage[i][N-1:(1 << i)] } : 
                                                stage[i] >> (1 << i)) : stage[i]));
        end
    endgenerate

    // Final output assignment from the last stage
    always @(*) begin
        out = stage[M];
    end

endmodule