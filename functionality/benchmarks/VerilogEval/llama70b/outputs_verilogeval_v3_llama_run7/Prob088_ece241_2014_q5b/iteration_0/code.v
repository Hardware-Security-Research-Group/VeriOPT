// Step 1: Define the module and its ports
module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Step 2: Determine the states and their encoding
parameter A = 2'b01;
parameter B = 2'b10;

// Step 3: Implement the state transition logic
reg [1:0] current_state; // current state
reg [1:0] next_state; // next state

// Step 4: Implement the reset logic
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the reset logic
    if (areset) begin
        // Reset to state A
        current_state <= A;
    end else begin
        // Step 5: Implement the sequential logic
        current_state <= next_state;
    end
end

// Step 3: Implement the state transition logic
always @(*) begin
    case (current_state)
        A: begin
            // Step 3: Implement the state transition logic for state A
            if (x == 0) begin
                next_state <= A;
                z <= 0;
            end else begin
                next_state <= B;
                z <= 1;
            end
        end
        B: begin
            // Step 3: Implement the state transition logic for state B
            if (x == 0) begin
                next_state <= B;
                z <= 1;
            end else begin
                next_state <= B;
                z <= 0;
            end
        end
        default: begin
            next_state <= A;
            z <= 0;
        end
    endcase
end

endmodule