module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: State Encoding
// 2a. Define parameters for each state using a 3-bit encoding
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 3: State Register
// 3a. Declare a register `state` to hold the current state
reg [2:0] state;

// Step 6: Reset Logic
// 6a. Implement reset logic to initialize the state to `A` and output `z` to `0`
always @(posedge clk or negedge reset) begin
    if (!reset) begin
        state <= A;  // Initialize state to A
        z <= 0;      // Initialize output z to 0
    end else begin
        // Step 4: State Transition Logic
        // 4a. Inside the `always` block, implement state transitions
        case (state)
            A: begin
                if (w) state <= A;  // Transition from A to A on input 1
                else   state <= B;  // Transition from A to B on input 0
            end
            B: begin
                if (w) state <= D;  // Transition from B to D on input 1
                else   state <= C;  // Transition from B to C on input 0
            end
            C: begin
                if (w) state <= D;  // Transition from C to D on input 1
                else   state <= E;  // Transition from C to E on input 0
            end
            D: begin
                if (w) state <= A;  // Transition from D to A on input 1
                else   state <= F;  // Transition from D to F on input 0
            end
            E: begin
                if (w) state <= D;  // Transition from E to D on input 1
                else   state <= E;  // Stay in E on input 0
            end
            F: begin
                if (w) state <= D;  // Transition from F to D on input 1
                else   state <= C;  // Transition from F to C on input 0
            end
            default: state <= A; // Default state
        endcase

        // Step 5: Output Logic
        // 5a. Determine the output `z` based on the current state
        // Fix: Ensure `z` is correctly set for each output condition
        if (state == E || state == F)
            z <= 1;  // Output `z` should be `1` for states `E` and `F`
        else
            z <= 0;  // Output `z` should be `0` otherwise
    end
end

endmodule