// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// Step 2: Define the State Codes
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the State Flip-Flops
reg [1:0] state;
reg [1:0] next_state;

// Step 4: Implement the State Table
always @(*) begin
    // Step 4: Determine the next state based on the current state and input values
    case (state)
        A: begin
            // Priority system: device 0 has highest priority
            if (r[0] == 1) begin
                next_state = B;
            end else if (r[1] == 1) begin
                next_state = C;
            end else if (r[2] == 1) begin
                next_state = D;
            end else begin
                next_state = A;
            end
        end
        B: begin
            if (r[0] == 1) begin
                next_state = B;
            end else begin
                next_state = A;
            end
        end
        C: begin
            if (r[1] == 1) begin
                next_state = C;
            end else begin
                next_state = A;
            end
        end
        D: begin
            // Not used in this implementation
            next_state = A;
        end
        default: begin
            next_state = A;
        end
    endcase
end

// Step 5: Implement the Output Logic
always @(*) begin
    // Step 5: Determine the output values based on the current state
    case (state)
        A: begin
            g = 3'b000;
        end
        B: begin
            g = 3'b100;
        end
        C: begin
            g = 3'b010;
        end
        D: begin
            g = 3'b001;
        end
        default: begin
            g = 3'b000;
        end
    endcase
end

// Step 6: Implement the Reset Logic
always @(posedge clk or negedge resetn) begin
    // Step 6: Reset the state flip-flops to the initial state A
    if (~resetn) begin
        state <= A;
    end else begin
        state <= next_state;
    end
end

endmodule