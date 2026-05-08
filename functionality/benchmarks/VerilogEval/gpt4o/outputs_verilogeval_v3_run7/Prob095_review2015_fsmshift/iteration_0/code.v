module TopModule (
    input wire clk,
    input wire reset,
    output reg shift_ena
);

// Step 2: State Declaration
// Define states for the FSM
parameter IDLE        = 3'b000,
          SHIFT_ENA_1 = 3'b001,
          SHIFT_ENA_2 = 3'b010,
          SHIFT_ENA_3 = 3'b011,
          SHIFT_ENA_4 = 3'b100;

// Step 3: Register Declaration
// Registers to hold the current and next state
reg [2:0] state, next_state;

// Step 4: State Transition Logic
// Define the state transition logic
always @(posedge clk) begin
    if (reset) begin
        state <= SHIFT_ENA_1; // On reset, start enabling shift
    end else begin
        state <= next_state;  // Update the state at each clock cycle
    end
end

// Step 5: Output Logic
// Derive shift_ena based on current state
always @(*) begin
    case (state)
        SHIFT_ENA_1, SHIFT_ENA_2, SHIFT_ENA_3, SHIFT_ENA_4: shift_ena = 1; // Enable shift
        default: shift_ena = 0; // Disable shift
    endcase
end

// Step 6: Next State Logic
// Determine the next state based on current state
always @(*) begin
    case (state)
        SHIFT_ENA_1: next_state = SHIFT_ENA_2;
        SHIFT_ENA_2: next_state = SHIFT_ENA_3;
        SHIFT_ENA_3: next_state = SHIFT_ENA_4;
        SHIFT_ENA_4: next_state = IDLE;
        default: next_state = IDLE;
    endcase
end

endmodule