// Step 1: Define the parameters and signals
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output [2:0] g
);

// Define the state codes for the FSM
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Define the signals for the current state and next state
reg [1:0] current_state;
reg [1:0] next_state;

// Step 3: Implement the state flip-flops
always @(posedge clk or negedge resetn) begin
    // Step 3: Reset the current state to state A if resetn is low
    if (!resetn) begin
        current_state <= A;
    end
    // Step 3: Update the current state to the next state on the positive edge of the clock
    else begin
        current_state <= next_state;
    end
end

// Step 4: Implement the state table logic
always @(*) begin
    // Step 4: Determine the next state based on the current state and input signals r
    case (current_state)
        A: begin
            // Step 4: If r0=0, r1=0, and r2=0, stay in state A
            if (r == 3'b000) begin
                next_state = A;
            end
            // Step 4: If r0=1, go to state B
            else if (r[0] == 1'b1) begin
                next_state = B;
            end
            // Step 4: If r0=0 and r1=1, go to state C
            else if (r[1] == 1'b1 && r[0] == 1'b0) begin
                next_state = C;
            end
            // Step 4: If r0=0, r1=0, and r2=1, go to state D
            else if (r[2] == 1'b1 && r[0] == 1'b0 && r[1] == 1'b0) begin
                next_state = D;
            end
        end
        B: begin
            // Step 4: If r0=1, stay in state B
            if (r[0] == 1'b1) begin
                next_state = B;
            end
            // Step 4: If r0=0, go to state A
            else begin
                next_state = A;
            end
        end
        C: begin
            // Step 4: If r1=1, stay in state C
            if (r[1] == 1'b1) begin
                next_state = C;
            end
            // Step 4: If r1=0, go to state A
            else begin
                next_state = A;
            end
        end
        D: begin
            // Step 4: Since state D is not defined in the state diagram, assume it will not be used
            next_state = A;
        end
    endcase
end

// Step 5: Implement the output logic
always @(*) begin
    // Step 5: Define the output signals g based on the current state
    case (current_state)
        B: begin
            // Step 5: In state B, set g0 to 1
            g = 3'b001;
        end
        C: begin
            // Step 5: In state C, set g1 to 1
            g = 3'b010;
        end
        default: begin
            // Step 5: In other states, set the corresponding g signals to 0
            g = 3'b000;
        end
    endcase
end

endmodule