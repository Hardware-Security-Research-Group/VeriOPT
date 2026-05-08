// Step 1: Define the module and its ports
module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z // Fix: Declare Z as a reg
);

// Step 2: Implement the 8-bit shift register
reg [7:0] Q = 8'd0; // Initialize Q to 0

// Step 3: Define the D-type flip-flop
// Implement the shift register logic using a D-type flip-flop
always @(posedge clk) begin
    // Step 3: Implement the shift register logic
    if (enable) begin
        Q[7:1] <= Q[6:0];
        Q[0] <= S;
    end else begin
        Q <= Q; // If enable is low, Q remains unchanged
    end
end

// Step 4: Implement the multiplexers
// No need for a separate data wire, use Q directly

// Step 5: Define the multiplexer logic
always @(A, B, C, Q) begin
    // Step 5: Implement the multiplexer logic
    case ({A, B, C})
        3'b000: Z <= Q[0]; // Fix: Use Q directly
        3'b001: Z <= Q[1];
        3'b010: Z <= Q[2];
        3'b011: Z <= Q[3];
        3'b100: Z <= Q[4];
        3'b101: Z <= Q[5];
        3'b110: Z <= Q[6];
        3'b111: Z <= Q[7];
        default: Z <= 1'd0; // Fix: Assign a default value to Z
    endcase
end

endmodule