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
reg z_reg = 0; // Initialize output z to 0
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the asynchronous reset logic
    if (~areset) begin
        // Fix: Reset the state and output when reset is active-high
        // This ensures that the state and output are correctly reset when the reset signal is active-high
        state <= A;
        z_reg <= 0;
    end else begin
        case (state)
            A: begin
                // Step 3: Implement the state transition logic
                if (x == 0) begin
                    state <= A;
                    z_reg <= 0;
                end else begin
                    state <= B;
                    z_reg <= 1;
                end
            end
            B: begin
                // Step 3: Implement the state transition logic
                if (x == 0) begin
                    state <= B;
                    z_reg <= 1;
                end else begin
                    state <= B;
                    z_reg <= 0;
                end
            end
            default: begin
                // Fix: Reset the state and output to default values
                // This ensures that the state and output are correctly reset to their default values when the state is unknown
                state <= A;
                z_reg <= 0;
            end
        endcase
    end
end

// Fix: Assign the output z to the internal signal z_reg
// This ensures that the output z is correctly assigned the value of the internal signal z_reg
assign z = z_reg;

endmodule