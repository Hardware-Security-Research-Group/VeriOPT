module TopModule(
    input  clk,
    input  reset,
    input  x,
    output reg z
);

// Step 1: Define the module and its ports
// (already defined above)

// Step 2: Determine the state encoding
// Using a 3-bit binary encoding for the states
reg [2:0] y; // state register

// Step 3: Define the state register and its initialization
// Initialize the state register to 000 (state 0) when the reset signal is high
always @(posedge clk or posedge reset) begin
    // Step 7: Add reset logic
    if (reset) begin
        // Reset the state register to 000 (state 0)
        y <= 3'd0;
    end else begin
        // Step 4: Implement the next-state logic
        case (y)
            3'd0: begin // state 000
                // Step 4a: Implement the next-state logic for state 000
                if (~x) begin
                    y <= 3'd0;
                end else begin
                    y <= 3'd1;
                end
            end
            3'd1: begin // state 001
                // Step 4b: Implement the next-state logic for state 001
                if (~x) begin
                    y <= 3'd1;
                end else begin
                    y <= 3'd4;
                end
            end
            3'd2: begin // state 010
                // Step 4c: Implement the next-state logic for state 010
                if (~x) begin
                    y <= 3'd2;
                end else begin
                    y <= 3'd1;
                end
            end
            3'd3: begin // state 011
                // Step 4d: Implement the next-state logic for state 011
                if (~x) begin
                    y <= 3'd1;
                end else begin
                    y <= 3'd2;
                end
            end
            3'd4: begin // state 100
                // Step 4e: Implement the next-state logic for state 100
                if (~x) begin
                    y <= 3'd3;
                end else begin
                    y <= 3'd4;
                end
            end
            default: begin
                // Fix: Add a default case to handle unexpected values
                y <= 3'd0;
            end
        endcase
        // Fix: Check the reset signal again after the case statement
        if (reset) begin
            y <= 3'd0;
        end
    end
end

// Step 5: Implement the output logic
always @(*) begin
    case (y)
        3'd0: begin // state 000
            // Step 5a: Implement the output logic for state 000
            z = 1'd0;
        end
        3'd1: begin // state 001
            // Step 5b: Implement the output logic for state 001
            z = 1'd0;
        end
        3'd2: begin // state 010
            // Step 5c: Implement the output logic for state 010
            z = 1'd0;
        end
        3'd3: begin // state 011
            // Step 5d: Implement the output logic for state 011
            z = 1'd1;
        end
        3'd4: begin // state 100
            // Step 5e: Implement the output logic for state 100
            z = 1'd1;
        end
        default: begin
            // Fix: Add a default case to handle unexpected values
            z = 1'd0;
        end
    endcase
end

// Step 6: Implement the sequential logic
// (already implemented in the always block above)

endmodule