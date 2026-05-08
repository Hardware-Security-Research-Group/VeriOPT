module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// Step 1: Define the module and its ports
// We have already defined the module and its ports above

// Step 2: Determine the state codes and their corresponding outputs
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 3: Implement the state table
reg [1:0] current_state; // Current state register
reg [1:0] next_state; // Next state register

// Step 3: Implement the state table
always @(*) begin
    // Step 3: Implement the state table
    case (current_state)
        A: begin
            // If r0 = 1, go to state B
            if (r[0] == 1) begin
                next_state = B;
            // If r0 = 0 and r1 = 1, go to state C
            end else if (r[0] == 0 && r[1] == 1) begin
                next_state = C;
            // If r0 = 0, r1 = 0, and r2 = 1, go to state D
            end else if (r[0] == 0 && r[1] == 0 && r[2] == 1) begin
                next_state = D;
            // Otherwise, stay in state A
            end else begin
                next_state = A;
            end
        end
        B: begin
            // If r0 = 1, stay in state B
            if (r[0] == 1) begin
                next_state = B;
            // If r0 = 0, go to state A
            end else begin
                next_state = A;
            end
        end
        C: begin
            // If r1 = 1, stay in state C
            if (r[1] == 1) begin
                next_state = C;
            // If r1 = 0, go to state A
            end else begin
                next_state = A;
            end
        end
        D: begin
            // If r2 = 1, stay in state D
            if (r[2] == 1) begin
                next_state = D;
            // If r2 = 0, go to state A
            end else begin
                next_state = A;
            end
        end
    endcase
end

// Step 4: Implement the state flip-flops
// Fix: Changed to use asynchronous reset
always @(posedge clk or negedge resetn) begin
    // Step 4: Implement the state flip-flops
    if (!resetn) begin
        // Fix: Reset current_state to A when resetn is low
        current_state <= A;
    end else begin
        current_state <= next_state;
    end
end

// Step 5: Implement the output logic
// Fix: Prioritize inputs and handle case where r changes from 7 to 0
always @(*) begin
    // Step 5: Implement the output logic
    case (current_state)
        A: begin
            // Fix: Prioritize inputs
            if (r[0] == 1) begin
                g <= 3'b100;
            end else if (r[1] == 1) begin
                g <= 3'b010;
            end else if (r[2] == 1) begin
                g <= 3'b001;
            end else begin
                // Fix: Handle case where r changes from 7 to 0
                g <= 3'b000;
            end
        end
        B: begin
            g <= 3'b100;
        end
        C: begin
            g <= 3'b010;
        end
        D: begin
            g <= 3'b001;
        end
    endcase
end

// Step 6: Handle the reset condition
// Fix: Already handled in the state flip-flops

endmodule