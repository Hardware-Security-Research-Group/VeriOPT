module TopModule(
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Step 1: Define the states of the FSM
parameter A = 2'b00;
parameter B = 2'b01;
parameter B1 = 2'b10;
parameter B2 = 2'b11;

// Step 2: Declare the state register
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Define the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 4: Reset the FSM to state A when reset = 1
    if (reset) begin
        state <= A;
    end else begin
        // Step 5: Transition from state A to state B when s = 1
        case (state)
            A: begin
                if (s) begin
                    state <= B;
                end else begin
                    state <= A;
                end
            end
            B: begin
                state <= B1;
            end
            B1: begin
                state <= B2;
            end
            B2: begin
                state <= B;
            end
        endcase
    end
end

// Step 6: Define the logic to examine w in state B
reg [1:0] count;
always @(posedge clk or posedge reset) begin
    // Step 7: Reset the count when reset = 1
    if (reset) begin
        count <= 0;
    end else begin
        case (state)
            B: begin
                if (w) begin
                    count <= 1;
                end else begin
                    count <= 0;
                end
            end
            B1: begin
                if (w) begin
                    count <= count + 1;
                end
            end
            B2: begin
                if (w) begin
                    count <= count + 1;
                end else begin
                    // Step 8: Set z to 1 if w = 1 in exactly two of these clock cycles
                    if (count == 2) begin
                        z <= 1;
                    end else begin
                        z <= 0;
                    end
                end
            end
        endcase
    end
end

endmodule