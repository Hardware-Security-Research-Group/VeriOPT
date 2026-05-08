// Step 1: Declare the module and its ports
module TopModule(
    input clk, // Step 1.2: Define the input ports
    input rst_n, // Step 1.3: Add a reset signal
    input x, 
    input [2:0] y, 
    output reg Y0, // Step 1.4: Declare Y0 as output reg
    output reg z // Step 1.5: Declare z as output reg
);

// Step 2.1: Determine the encoding for the states
// Step 2.2: Assign a binary value to each state
// Define state encodings as parameters
parameter STATE_0 = 3'b000; // Step 2.2: State 0 encoding
parameter STATE_1 = 3'b001; // Step 2.2: State 1 encoding
parameter STATE_2 = 3'b010; // Step 2.2: State 2 encoding
parameter STATE_3 = 3'b011; // Step 2.2: State 3 encoding
parameter STATE_4 = 3'b100; // Step 2.2: State 4 encoding

reg [2:0] present_state; // Initialize present state as 3-bit register
reg [2:0] next_state; // Initialize next state as 3-bit register

// Step 2.3: Implement the next state logic
always @(posedge clk or negedge rst_n) begin // Step 4.1: Use an always block sensitive to the positive edge of the clock signal and reset
    if (!rst_n) begin // Step 1.3: Add reset logic to initialize present_state
        present_state <= STATE_0; // Reset present_state to STATE_0
    end else begin
        // Implement next state logic based on the current state and input x
        case (present_state) // Step 4.2: Use a case statement to implement the next state logic
            STATE_0: begin // State 0
                if (!x) next_state <= STATE_0; // Next state when x=0
                else next_state <= STATE_1; // Next state when x=1
            end
            STATE_1: begin // State 1
                if (!x) next_state <= STATE_1; // Next state when x=0
                else next_state <= STATE_4; // Next state when x=1
            end
            STATE_2: begin // State 2
                if (!x) next_state <= STATE_2; // Next state when x=0
                else next_state <= STATE_1; // Next state when x=1
            end
            STATE_3: begin // State 3
                if (!x) next_state <= STATE_1; // Next state when x=0
                else next_state <= STATE_2; // Next state when x=1
            end
            STATE_4: begin // State 4
                if (!x) next_state <= STATE_3; // Next state when x=0
                else next_state <= STATE_4; // Next state when x=1
            end
            default: begin // Default case
                // Step 5: Handle unexpected states
                $display("Error: Unexpected state %b", present_state); // Print an error message
                next_state <= STATE_0; // Default to STATE_0
            end
        endcase
        present_state <= next_state; // Update present state // Fix: Update present_state based on next_state
    end
end

// Step 3.1: Determine the output z based on the current state
// Step 3.2: Implement Y0 as the least significant bit of the next state Y[2:0]
always @(*) begin // Step 4.3: Use a combinational logic block to implement the output logic
    // Input validation for y
    if (y != 3'b000 && y != 3'b001 && y != 3'b010 && y != 3'b011 && y != 3'b100) begin
        // Handle invalid y values // Fix: Handle invalid y values
        $display("Error: Invalid y value %b", y); // Print an error message
        Y0 = 1'b0; // Fix: Set Y0 to 0 for invalid y values
        z = 1'b0; // Fix: Set z to 0 for invalid y values
    end else begin
        // Output z is 1 for states 3 and 4
        if (present_state == STATE_3 || present_state == STATE_4) begin
            z = 1'b1; // Fix: Set z to 1 for states 3 and 4
        end else begin
            z = 1'b0; // Fix: Set z to 0 for other states
        end
    
        // Y0 is the least significant bit of the present state
        Y0 = present_state[0]; // Step 3.2: Assign Y0 from present_state[0]
    end
end

endmodule