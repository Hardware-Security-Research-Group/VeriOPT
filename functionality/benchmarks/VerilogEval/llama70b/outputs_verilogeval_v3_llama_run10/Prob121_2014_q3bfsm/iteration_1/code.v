`timescale 1ns/1ns

// Step 1: Define the module interface
module TopModule(
    input clk,
    input reset,
    input x,
    // Fix 1: Change the output port z from wire to reg
    output reg z
);

// Step 2: Define the state machine
parameter s000 = 3'b000;
parameter s001 = 3'b001;
parameter s010 = 3'b010;
parameter s011 = 3'b011;
parameter s100 = 3'b100;

reg [2:0] y; // Register to hold the current state

// Step 3: Implement the state transition logic
always @(posedge clk) begin
    // Step 3a: Handle the reset condition
    if (reset) begin
        y <= s000; // Reset the state to s000
        // Fix 2: Initialize z to 0 when reset is high
        z <= 0; 
    end else begin
        // Step 3b: Implement the state transitions
        case (y)
            s000: begin
                if (!x) begin
                    y <= s000; // Next state for x = 0
                end else begin
                    y <= s001; // Next state for x = 1
                end
            end
            s001: begin
                if (!x) begin
                    y <= s001; // Next state for x = 0
                end else begin
                    y <= s100; // Next state for x = 1
                end
            end
            s010: begin
                if (!x) begin
                    y <= s010; // Next state for x = 0
                end else begin
                    y <= s001; // Next state for x = 1
                end
            end
            s011: begin
                if (!x) begin
                    y <= s001; // Next state for x = 0
                end else begin
                    y <= s010; // Next state for x = 1
                end
            end
            s100: begin
                if (!x) begin
                    y <= s011; // Next state for x = 0
                end else begin
                    y <= s100; // Next state for x = 1
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(y) begin
    // Step 4a: Define the output z based on the current state y
    case (y)
        s000, s001, s010: begin
            z <= 0; // Output z for states s000, s001, s010
        end
        s011, s100: begin
            z <= 1; // Output z for states s011, s100
        end
    endcase
end

endmodule