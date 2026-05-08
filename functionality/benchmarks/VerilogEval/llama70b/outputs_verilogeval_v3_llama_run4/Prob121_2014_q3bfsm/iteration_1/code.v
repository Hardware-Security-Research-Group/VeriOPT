module TopModule(
    input  clk,
    input  reset,
    input  x,
    output reg z
);

// Step 1: Define the parameters and registers
reg [2:0] y; // state register
reg [2:0] y_next; // next state register

// Initialize the state register (y) to 000 at the beginning of the simulation
initial begin
    // Fix: Initialize y to 000 to avoid undefined behavior
    y = 3'b000;
end

// Step 2: Implement the state transition logic
always @(*) begin
    // Case statement to describe the state transition logic
    case (y)
        3'b000: begin
            // State 000: next state is 000 if x=0, next state is 001 if x=1
            if (~x) y_next = 3'b000;
            else y_next = 3'b001;
        end
        3'b001: begin
            // State 001: next state is 001 if x=0, next state is 100 if x=1
            if (~x) y_next = 3'b001;
            else y_next = 3'b100;
        end
        3'b010: begin
            // State 010: next state is 010 if x=0, next state is 001 if x=1
            if (~x) y_next = 3'b010;
            else y_next = 3'b001;
        end
        3'b011: begin
            // State 011: next state is 001 if x=0, next state is 010 if x=1
            if (~x) y_next = 3'b001;
            else y_next = 3'b010;
        end
        3'b100: begin
            // State 100: next state is 011 if x=0, next state is 100 if x=1
            if (~x) y_next = 3'b011;
            else y_next = 3'b100;
        end
        default: y_next = 3'b000; // default state
    endcase
end

// Step 3: Implement the output logic
always @(*) begin
    // Case statement to describe the output logic
    case (y)
        3'b000, 3'b001, 3'b010: z = 1'b0; // States 000, 001, 010: z = 0
        3'b011, 3'b100: z = 1'b1; // States 011, 100: z = 1
        default: z = 1'b0; // default output
    endcase
end

// Step 4: Implement the synchronous reset logic
always @(posedge clk) begin
    // Fix: Synchronize the reset signal with the clock
    if (reset) begin
        // Reset the state register (y) to 000 when reset is high
        y <= 3'b000;
    end else begin
        // Update the state register (y) with the next state register (y_next)
        y <= y_next;
    end
end

endmodule