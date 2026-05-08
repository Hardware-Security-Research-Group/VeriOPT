module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2: State Declaration
// Define the states for the Moore state machine
localparam IDLE = 1'b0;
localparam COMPLEMENTING = 1'b1;

// Step 3: State Register and Carry Bit
// Register to hold the current state of the state machine
reg state;
// Carry bit for 2's complement operation
reg carry; 

// Step 4: State Transition Logic
// Always block for state transitions based on clock and asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset logic to initialize state and carry
        state <= IDLE;
        carry <= 1'b1; // Start with carry set to 1 for 2's complement
    end else begin
        // State transitions
        case (state)
            IDLE: begin
                // Transition from IDLE to COMPLEMENTING when reset is de-asserted
                state <= COMPLEMENTING;
            end
            COMPLEMENTING: begin
                // Remain in COMPLEMENTING state as long as reset is not asserted
                state <= COMPLEMENTING;
            end
        endcase
    end
end

// Step 5: Output Logic
// Always block for output logic based on the current state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Output reset to 0 when asynchronous reset is asserted
        z <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                // Output logic for IDLE state
                z <= 1'b0;
            end
            COMPLEMENTING: begin
                // Output logic for COMPLEMENTING state
                // Compute 2's complement: invert input and add carry
                z <= (x ^ 1'b1) ^ carry;
                // Update carry: set carry when x is 0
                carry <= (x == 0) ? 1'b1 : 1'b0;
            end
        endcase
    end
end

endmodule