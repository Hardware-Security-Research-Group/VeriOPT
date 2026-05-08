// Step 1: Declare the module and its ports
module TopModule(
    input clk, 
    input j, 
    input k, 
    output reg Q
);

// Step 2: Define the internal signals and registers
reg Qold; // Register to hold the current state of the flip-flop

// Step 3: Implement the clock edge detection
// Step 4: Implement the JK flip-flop logic
always @(posedge clk) begin
    // Step 3: Implement the clock edge detection
    // We are already at the positive edge of the clock
    
    // Step 4: Implement the JK flip-flop logic
    case ({j, k})
        2'b00: Q <= Qold; // Qold
        2'b01: Q <= 1'b0; // 0
        2'b10: Q <= 1'b1; // 1
        2'b11: Q <= ~Qold; // ~Qold
    endcase
end

// Step 5: Assign the output Q
// Q is already a reg, so no need for a separate assignment

// Step 6: Handle the asynchronous reset (if any)
// No asynchronous reset required in this problem

// Initialize Qold and Q at the beginning
initial begin
    Qold = 1'b0;
    Q = 1'b0;
end

endmodule