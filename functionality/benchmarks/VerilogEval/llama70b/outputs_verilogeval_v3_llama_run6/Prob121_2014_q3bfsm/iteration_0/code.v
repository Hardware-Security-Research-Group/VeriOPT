module TopModule(
    input clk,
    input reset,
    input x,
    output z
);

// Step 1: Define the module interface
// Define the state machine with 5 states: 000, 001, 010, 011, and 100
// Define the state register y with 3 bits (y[2:0])
reg [2:0] y;

// Step 2: Implement the state transition logic
// Handle the reset condition by setting the state to 000 when reset is high
always @(posedge clk) begin
    if (reset) begin
        // Reset the state to 000 when reset is high
        y <= 3'd0;
    end else begin
        // Step 3: Implement the state transition logic using a case statement
        case (y)
            3'd0: begin
                // Next state logic for state 000
                if (~x) begin
                    y <= 3'd0;
                end else begin
                    y <= 3'd1;
                end
            end
            3'd1: begin
                // Next state logic for state 001
                if (~x) begin
                    y <= 3'd1;
                end else begin
                    y <= 3'd4;
                end
            end
            3'd2: begin
                // Next state logic for state 010
                if (~x) begin
                    y <= 3'd2;
                end else begin
                    y <= 3'd1;
                end
            end
            3'd3: begin
                // Next state logic for state 011
                if (~x) begin
                    y <= 3'd1;
                end else begin
                    y <= 3'd2;
                end
            end
            3'd4: begin
                // Next state logic for state 100
                if (~x) begin
                    y <= 3'd3;
                end else begin
                    y <= 3'd4;
                end
            end
            default: begin
                y <= 3'd0;
            end
        endcase
    end
end

// Step 4: Implement the output logic
// Use a case statement to determine the output value
assign z = (y == 3'd3 || y == 3'd4) ? 1'b1 : 1'b0;

endmodule