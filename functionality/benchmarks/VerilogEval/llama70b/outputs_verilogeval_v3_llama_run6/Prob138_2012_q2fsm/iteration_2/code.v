module TopModule(
    input  clk,
    input  reset,
    input  w,
    output reg z
);

// Step 1: Define the module interface
// (already done in the module declaration)

// Step 2: Define the state machine
// (already defined in the problem statement)

// Step 3: Assign state codes
// Define the states
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 4: Implement the state table
reg [2:0] state; // Changed to 3 bits to accommodate states E and F
reg [2:0] next_state;
always @(*) begin
    // Implement the state table
    case (state)
        A: begin
            // A (0) -> B
            // A (0) -> A
            if (w) begin
                next_state = B;
            end else begin
                next_state = A;
            end
        end
        B: begin
            // B (0) -> C
            // B (0) -> D
            if (w) begin
                next_state = C;
            end else begin
                next_state = D;
            end
        end
        C: begin
            // C (0) -> E
            // C (0) -> D
            if (w) begin
                next_state = E;
            end else begin
                next_state = D;
            end
        end
        D: begin
            // D (0) -> F
            // D (0) -> A
            if (w) begin
                next_state = F;
            end else begin
                next_state = A;
            end
        end
        E: begin
            // E (1) -> E
            // E (1) -> D
            if (w) begin
                next_state = E;
            end else begin
                next_state = D;
            end
        end
        F: begin
            // F (1) -> C
            // F (1) -> D
            if (w) begin
                next_state = C;
            end else begin
                next_state = D;
            end
        end
        default: begin
            next_state = A;
        end
    endcase
end

// Step 5: Implement the state flip-flops
// Fix: Changed reset condition to negedge reset
always @(posedge clk or negedge reset) begin
    if (!reset) begin
        // Reset the state to A on negedge reset
        state <= A;
    end else begin
        state <= next_state;
    end
end

// Step 6: Implement the output logic
always @(*) begin
    // Assign the output signal z based on the current state
    case (state)
        A: z = 0;
        B: z = 0;
        C: z = 0;
        D: z = 0;
        E: z = 1;
        F: z = 1;
        default: z = 0;
    endcase
end

// Step 7: Instantiate the module
// (not applicable, as this is the top-level module)

endmodule