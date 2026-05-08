// Step 1: Define the module and its ports
module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output Z
);

// Step 2: Implement the 8-bit shift register
reg [7:0] Q;

// Step 3: Define the D-type flip-flop
always @(posedge clk) begin
    // Step 3: Implement the shift register logic
    if (enable) begin
        Q[7:1] <= Q[6:0];
        Q[0] <= S;
    end
end

// Step 4: Implement the multiplexers
wire [7:0] data;
assign data = Q;

// Step 5: Define the multiplexer logic
always @(A, B, C, data) begin
    // Step 5: Implement the multiplexer logic
    case ({A, B, C})
        3'b000: Z <= data[0];
        3'b001: Z <= data[1];
        3'b010: Z <= data[2];
        3'b011: Z <= data[3];
        3'b100: Z <= data[4];
        3'b101: Z <= data[5];
        3'b110: Z <= data[6];
        3'b111: Z <= data[7];
        default: Z <= 1'bx;
    endcase
end

endmodule