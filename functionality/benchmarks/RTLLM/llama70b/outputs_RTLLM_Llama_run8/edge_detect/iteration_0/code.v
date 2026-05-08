// Step 1: Module Declaration
module edge_detect (
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 2: Variable Declaration
reg a_prev;

// Step 3: Edge Detection Logic and Step 4: Output Signal Generation
//         and Step 5: Reset Logic
always @(posedge clk or negedge rst_n) begin
    // Step 5: Reset Logic
    if (!rst_n) begin
        // Reset output signals to 0
        rise <= 0;
        down <= 0;
        // Reset previous value of a
        a_prev <= 0;
    end else begin
        // Store previous value of a
        a_prev <= a;
        
        // Step 3: Edge Detection Logic
        if (a && !a_prev) begin
            // Rising edge detected, set rise to 1
            rise <= 1;
            // Set down to 0
            down <= 0;
        end else if (!a && a_prev) begin
            // Falling edge detected, set down to 1
            rise <= 0;
            down <= 1;
        end else begin
            // No edge detected, set both rise and down to 0
            rise <= 0;
            down <= 0;
        end
    end
end

endmodule