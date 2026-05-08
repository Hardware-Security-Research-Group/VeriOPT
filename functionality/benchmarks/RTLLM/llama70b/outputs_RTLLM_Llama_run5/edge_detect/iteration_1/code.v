module edge_detect(
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 2: Declare internal signals and registers
reg prev_a; // internal signal to store the previous value of a
reg rise_d; // internal signal to delay the rise signal
reg down_d; // internal signal to delay the down signal

// Step 1: Declare the module and its ports (already done above)

// Step 3: Detect rising and falling edges, Step 4: Synchronize the output signals with the clock, and Step 5: Handle the reset condition
always @(posedge clk or negedge rst_n) begin
    // Step 5: Handle the reset condition
    if (!rst_n) begin
        // Step 2: Initialize internal signals and registers
        prev_a <= 1'b0; // initialize prev_a to 0
        rise <= 1'b0; // initialize rise to 0
        down <= 1'b0; // initialize down to 0
        rise_d <= 1'b0; // initialize rise_d to 0
        down_d <= 1'b0; // initialize down_d to 0
    end else begin
        // Step 3: Detect rising and falling edges
        if (a && !prev_a) begin // rising edge detected
            // Set rise_d to 1 and down_d to 0
            rise_d <= 1'b1;
            down_d <= 1'b0;
        end else if (!a && prev_a) begin // falling edge detected
            // Set rise_d to 0 and down_d to 1
            rise_d <= 1'b0;
            down_d <= 1'b1;
        end else begin // no edge detected
            // Set rise_d and down_d to 0
            rise_d <= 1'b0;
            down_d <= 1'b0;
        end
        // Step 4: Synchronize the output signals with the clock
        // Assign the delayed signals to the output signals
        rise <= rise_d; // assign rise_d to rise
        down <= down_d; // assign down_d to down
        // Update internal signals and registers
        prev_a <= a; // update prev_a with the current value of a
    end
end

endmodule