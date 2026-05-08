// Step 1: Define the module and its interface
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output logic [2:0] g
);

// Step 2: Define the states and state codes
parameter STATE_A = 2'b00;
parameter STATE_B = 2'b01;
parameter STATE_C = 2'b10;
parameter STATE_D = 2'b11;

// Step 3: Define the state table
reg [1:0] current_state;
reg [1:0] next_state;

// Step 4: Implement the state flip-flops
always @(posedge clk or negedge resetn) begin
    // Step 6: Implement the reset logic
    if (~resetn) begin
        current_state <= STATE_A;
    end else begin
        current_state <= next_state;
    end
end

// Step 4: Implement the state table
always @(*) begin
    case (current_state)
        STATE_A: begin
            // If r0 = 1, go to State B
            if (r[0] == 1'b1) begin
                next_state <= STATE_B;
            // If r0 = 0 and r1 = 1 and r2 = 0, go to State C
            end else if (r[0] == 1'b0 && r[1] == 1'b1 && r[2] == 1'b0) begin
                next_state <= STATE_C;
            // If r0 = 0 and r1 = 0 and r2 = 1, go to State D
            end else if (r[0] == 1'b0 && r[1] == 1'b0 && r[2] == 1'b1) begin
                next_state <= STATE_D;
            // Otherwise, stay in State A
            end else begin
                next_state <= STATE_A;
            end
        end
        STATE_B: begin
            // If r0 = 1, stay in State B
            if (r[0] == 1'b1) begin
                next_state <= STATE_B;
            // If r0 = 0, go to State A
            end else begin
                next_state <= STATE_A;
            end
        end
        STATE_C: begin
            // If r1 = 1, stay in State C
            if (r[1] == 1'b1) begin
                next_state <= STATE_C;
            // If r1 = 0, go to State A
            end else begin
                next_state <= STATE_A;
            end
        end
        STATE_D: begin
            // If r2 = 1, stay in State D
            if (r[2] == 1'b1) begin
                next_state <= STATE_D;
            // If r2 = 0, go to State A
            end else begin
                next_state <= STATE_A;
            end
        end
    endcase
end

// Step 5: Implement the output logic
always @(*) begin
    case (current_state)
        STATE_A: begin
            g <= 3'b000;
        end
        STATE_B: begin
            g <= 3'b100;
        end
        STATE_C: begin
            g <= 3'b010;
        end
        STATE_D: begin
            // Fix: Changed the output for State D to 001
            g <= 3'b001;
        end
    endcase
end

endmodule