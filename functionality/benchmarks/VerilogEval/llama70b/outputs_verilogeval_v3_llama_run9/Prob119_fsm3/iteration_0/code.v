`timescale 1ns/1ns

// Step 1: Define the states and their corresponding binary representations
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Step 2: Declare the state register and output signal
module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);
reg [1:0] state; // Declare the state register

// Step 3: Implement the state transition logic
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the reset logic
    if (!areset) begin // Check for asynchronous reset
        state <= A; // Reset the state to A
    end else begin
        case (state)
            A: begin
                if (!in) begin // in = 0
                    state <= A;
                end else begin // in = 1
                    state <= B;
                end
            end
            B: begin
                if (!in) begin // in = 0
                    state <= C;
                end else begin // in = 1
                    state <= B;
                end
            end
            C: begin
                if (!in) begin // in = 0
                    state <= A;
                end else begin // in = 1
                    state <= D;
                end
            end
            D: begin
                if (!in) begin // in = 0
                    state <= C;
                end else begin // in = 1
                    state <= B;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    case (state)
        A: out <= 0;
        B: out <= 0;
        C: out <= 0;
        D: out <= 1;
    endcase
end

endmodule