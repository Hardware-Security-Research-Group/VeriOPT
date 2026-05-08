// Step 1: Define the module and its ports
module TopModule(
    // Step 1a: Define the module and its ports
    input clk,
    input reset,
    input j,
    input k,
    output out
);

// Step 2: Define the states and state machine
// Step 2a: Define the states
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 2b: Define the state transition logic
reg current_state;
reg next_state;

// Step 3: Implement the state transition logic
// Step 3a: Implement the state transition logic using a case statement or if-else statements
always @(posedge clk or posedge reset) begin
    // Step 3b: Handle the reset condition
    if (reset) begin
        current_state <= OFF;
    end else begin
        current_state <= next_state;
    end
end

// Step 3c: Implement the next state logic
always @(*) begin
    case (current_state)
        OFF: begin
            if (j) begin
                next_state <= ON;
            end else begin
                next_state <= OFF;
            end
        end
        ON: begin
            if (k) begin
                next_state <= OFF;
            end else begin
                next_state <= ON;
            end
        end
    endcase
end

// Step 4: Implement the output logic
// Step 4a: Implement the output logic to assign the value of out based on the current state
assign out = current_state;

endmodule