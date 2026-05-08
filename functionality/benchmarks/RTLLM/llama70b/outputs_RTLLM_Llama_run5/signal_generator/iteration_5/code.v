// Step 1: Declare the module with input and output ports
module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Define the waveform register and direction register
reg [4:0] waveform_register; // register to represent the generated waveform
reg direction; // register to control the direction of the waveform (1 for incrementing, 0 for decrementing)

// Step 3: Implement the waveform update logic
always @(posedge clk or negedge rst_n) begin
    // Implement the reset logic
    if (~rst_n) begin
        // Step 3a: Reset the waveform register and direction register
        waveform_register <= 0; // Reset waveform register to 0
        direction <= 1; // Reset direction to 1 (incrementing)
    end else begin
        // Implement the waveform generation logic
        if (direction == 1) begin
            // Step 3b: If direction is 1, increment the waveform register by 1
            if (waveform_register < 31) begin
                // Fix: Increment waveform_register by 1 if it is less than 31
                waveform_register <= waveform_register + 1;
            end else begin
                // Fix: Change direction to 0 (decrementing) when waveform_register reaches 31
                direction <= 0;
            end
        end else begin
            // Step 3e: If direction is 0, decrement the waveform register by 1
            if (waveform_register > 0) begin
                // Fix: Decrement waveform_register by 1 if it is greater than 0
                waveform_register <= waveform_register - 1;
            end else begin
                // Fix: Change direction to 1 (incrementing) when waveform_register reaches 0
                direction <= 1;
            end
        end
    end
    // Step 4: Assign the output port
    wave <= waveform_register; // Assign the waveform register to the output port
end

endmodule