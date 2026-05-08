module TopModule(
    input clk,
    input reset,
    input w,
    output z
);

// Step 2: Define the state machine states
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;
parameter E = 2'b100;
parameter F = 2'b101;

// Step 1: Define the module interface
// (already defined in the module declaration)

// Step 3: Implement the state machine logic
reg [2:0] state; // register to store the current state
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        // reset the state machine to the initial state A
        state <= A;
    end else begin
        // Step 3: Implement the state machine logic
        case (state)
            A: begin
                // transition from A
                if (w == 0) begin
                    state <= B;
                end else begin
                    state <= A;
                end
            end
            B: begin
                // transition from B
                if (w == 0) begin
                    state <= C;
                end else begin
                    state <= D;
                end
            end
            C: begin
                // transition from C
                if (w == 0) begin
                    state <= E;
                end else begin
                    state <= D;
                end
            end
            D: begin
                // transition from D
                if (w == 0) begin
                    state <= F;
                end else begin
                    state <= A;
                end
            end
            E: begin
                // transition from E
                if (w == 1) begin
                    state <= D;
                end else begin
                    state <= E;
                end
            end
            F: begin
                // transition from F
                if (w == 1) begin
                    state <= D;
                end else begin
                    state <= C;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Implement the output logic
    case (state)
        A: z = 0;
        B: z = 0;
        C: z = 0;
        D: z = 0;
        E: z = 1;
        F: z = 1;
    endcase
end

// Step 6: Implement the clock edge triggered logic
// (already implemented in the always block above)

endmodule