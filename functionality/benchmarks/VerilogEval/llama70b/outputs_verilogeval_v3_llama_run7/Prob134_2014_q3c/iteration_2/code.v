// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  x,
    input  [2:0] y,
    output Y0,
    output reg z
);

// Step 2: Define the state machine
reg [2:0] Y; // present state
reg [2:0] next_Y; // next state

// Step 3: Implement the next state logic
always @(*) begin
    // Use a case statement to determine the next state based on the present state and input y
    case (Y)
        3'b000: begin
            // For x=0, next state is 000
            // For x=1, next state is 001
            if (~x) next_Y = 3'b000;
            else next_Y = 3'b001;
        end
        3'b001: begin
            // For x=0, next state is 001
            // For x=1, next state is 100
            if (~x) next_Y = 3'b001;
            else next_Y = 3'b100;
        end
        3'b010: begin
            // For x=0, next state is 010
            // For x=1, next state is 001
            if (~x) next_Y = 3'b010;
            else next_Y = 3'b001;
        end
        3'b011: begin
            // For x=0, next state is 001
            // For x=1, next state is 010
            if (~x) next_Y = 3'b001;
            else next_Y = 3'b010;
        end
        3'b100: begin
            // For x=0, next state is 011
            // For x=1, next state is 100
            if (~x) next_Y = 3'b011;
            else next_Y = 3'b100;
        end
        default: next_Y = 3'b000; // default next state
    endcase
end

// Step 4: Implement the output logic
always @(*) begin
    // Define the output z as a function of the present state and input x
    case (Y)
        3'b000: z = 1'b0;
        3'b001: z = 1'b0;
        3'b010: z = 1'b0;
        3'b011: z = 1'b1;
        3'b100: z = 1'b1;
        default: z = 1'b0; // default output
    endcase
end

// Step 5: Implement the state machine
always @(posedge clk) begin
    // Update the present state Y based on the next state next_Y
    Y <= next_Y;
end

// Step 6: Assign the output Y0
assign Y0 = next_Y[0]; // least significant bit of the next state

// Additional step: Add reset mechanism
// We will use the asynchronous reset
reg rst_n;
initial begin
    rst_n = 1'b1;
end

always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Reset the state machine to the default state
        Y <= 3'b000;
    end else begin
        // Update the present state Y based on the next state next_Y
        Y <= next_Y;
    end
end

// Additional step: Handle invalid input values
always @(*) begin
    if (y > 7) begin
        // Handle invalid input value
        $display("Error: Invalid input value for y");
    end
end

endmodule