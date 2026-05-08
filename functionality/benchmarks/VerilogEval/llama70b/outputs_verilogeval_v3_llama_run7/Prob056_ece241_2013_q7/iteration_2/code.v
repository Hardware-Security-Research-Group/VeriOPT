// Step 1: Declare the module and its ports
module TopModule(
    input clk, 
    input j, 
    input k, 
    output reg Q
);

// Step 2: Define the internal signals and registers
reg Qold; // Register to hold the previous state of the flip-flop

// Step 3: Implement the clock edge detection
// Step 4: Implement the JK flip-flop logic
always @(posedge clk) begin
    // Step 3: Implement the clock edge detection
    // We are already at the positive edge of the clock
    
    // Fix: Calculate the next state of Q
    // This is necessary to ensure that the next state of Q is calculated based on the current state of Q
    reg Q_next; // Temporary register to hold the next state of Q
    case ({j, k})
        2'b00: Q_next = Q; // Qold
        2'b01: Q_next = 1'b0; // 0
        2'b10: Q_next = 1'b1; // 1
        2'b11: Q_next = ~Q; // ~Qold
    endcase
    
    // Fix: Update Qold before updating Q
    // This is necessary to ensure that Qold holds the previous state of Q
    Qold <= Q; // Update Qold with the current state of Q
    
    // Update Q with the next state
    Q <= Q_next; // Update Q with the next state
end

// Step 5: Assign the output Q
// Q is already a reg, so no need for a separate assignment

// Step 6: Handle the asynchronous reset (if any)
// No asynchronous reset required in this problem

// Initialize Qold and Q at the beginning
initial begin
    // Initialize Qold and Q to 0
    // This ensures that the flip-flop starts in a known state
    Qold = 1'b0;
    Q = 1'b0;
end

endmodule