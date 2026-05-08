// Step 1: Declare the module and its ports
module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Step 2: Define the states and one-hot encoding
parameter A = 2'b01;
parameter B = 2'b10;

// Step 3: Implement the state transition logic
reg [1:0] current_state;
reg [1:0] next_state;

// Step 4: Implement the output logic
always @(*) begin
    // Implement the output logic for z based on the current state and the input x
    case (current_state)
        A: z = (x == 1) ? 1'b1 : 1'b0;
        B: z = (x == 1) ? 1'b0 : 1'b1;
        default: z = 1'b0;
    endcase
end

// Step 5: Implement the asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the module to state A when the areset signal is high
        current_state <= A;
    end else begin
        // Implement the state transitions based on the given Mealy finite-state machine
        current_state <= next_state;
    end
end

// Step 6: Use sequential logic
always @(*) begin
    // Determine the next state based on the current state and the input x
    case (current_state)
        A: begin
            if (x == 1) begin
                next_state = B;
            end else begin
                next_state = A;
            end
        end
        B: begin
            if (x == 1) begin
                next_state = B;
            end else begin
                next_state = B;
            end
        end
        default: next_state = A;
    endcase
end

endmodule