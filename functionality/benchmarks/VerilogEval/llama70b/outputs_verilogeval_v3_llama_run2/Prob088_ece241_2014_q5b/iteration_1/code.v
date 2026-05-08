// Step 1: Define the module and its interface
module TopModule(
    input  clk, 
    input  areset, 
    input  x, 
    output reg z
);

// Step 2: Define the one-hot encoding states
parameter A = 2'b01;
parameter B = 2'b10;

// Step 3: Implement the state transition logic and Step 4: Implement the output logic
reg [1:0] state = A; // Initialize state to A
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the asynchronous reset logic, changed from posedge areset to negedge areset
    // Fix: Changed the sensitivity list to negedge areset to correctly implement asynchronous reset
    if (~areset) begin
        // Fix: Reset the state to A and output z to 0 when reset is active-high
        state <= A;
        z <= 0;
    end else begin
        case (state)
            A: begin
                // Step 3: Implement the state transition logic
                if (x == 0) begin
                    state <= A;
                    z <= 0;
                end else begin
                    state <= B;
                    z <= 1;
                end
            end
            B: begin
                // Step 3: Implement the state transition logic
                if (x == 0) begin
                    state <= B;
                    z <= 1;
                end else begin
                    state <= B;
                    z <= 0;
                end
            end
            default: begin
                // Fix: Reset the state to A and output z to 0 in case of invalid state
                state <= A;
                z <= 0;
            end
        endcase
    end
end

endmodule