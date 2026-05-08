module TopModule(
    input clk,          // clock signal
    input enable,       // enable signal for shifting
    input S,            // input for shift register
    input A,            // multiplexer select input
    input B,            // multiplexer select input
    input C,            // multiplexer select input
    output reg Z        // output from multiplexer
);

    // Step 2: Declare an 8-bit register for the shift register
    reg [7:0] Q;

    // Fix: Proper initialization of the shift register with a reset condition
    initial begin
        Q = 8'b0; // Initialize shift register to zero
    end

    // Step 3: Shift Register Logic
    always @(posedge clk) begin
        // Ensure the enable signal is high before shifting
        if (enable) begin
            // Shift right and load S into Q[0]
            Q <= {S, Q[7:1]};
        end
    end

    // Step 4: Multiplexer Logic
    // Combinational logic to assign Z based on inputs A, B, C
    always @(*) begin
        case ({A, B, C})
            3'b000: Z = Q[0];
            3'b001: Z = Q[1];
            3'b010: Z = Q[2];
            3'b011: Z = Q[3];
            3'b100: Z = Q[4];
            3'b101: Z = Q[5];
            3'b110: Z = Q[6];
            3'b111: Z = Q[7];
            default: Z = 1'b0; // Default case for safety
        endcase
    end

endmodule