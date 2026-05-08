// Define the bandpass_fir module
module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 1: Define the module parameters and ports
// (Already defined in the module declaration)

// Step 2: Implement the coefficient storage
// Define an array to store the coefficients
reg [DATA_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 3: Design the FIR filter datapath
// Define arrays to store the input samples and the results of the convolution operation
reg [DATA_W-1:0] data_reg [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] mac_reg [0:TAP_CNT-1];

// Step 4: Handle edge cases and zero-extension
// Zero-extension is handled by padding the input samples with zeros when the input is not valid

// Step 5: Implement the pipeline and latency management
// Define a counter to count the number of cycles it takes for the input sample to propagate through the pipeline
reg [TAP_CNT-1:0] latency_counter;
reg valid_out_reg;

// Step 6: Implement the output stage
// Define a register to store the result of the convolution operation
reg [DATA_W+GAIN_W-1:0] output_reg;

// Step 7: Add synchronization and reset logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the filter to its initial state
        // Fix: Reset all registers to their initial values
        data_reg <= '{default: 0};
        mac_reg <= '{default: 0};
        latency_counter <= 0;
        valid_out_reg <= 0;
        output_reg <= 0;
    end else begin
        // Step 3: Perform the convolution operation
        // Fix: Use a loop to perform the convolution operation
        for (int i = 0; i < TAP_CNT; i++) begin
            if (i == 0) begin
                // Step 3: Multiply the input sample with the first coefficient
                // Fix: Use the correct indexing for the data_reg and COEFFS arrays
                mac_reg[i] <= data_in * COEFFS[i];
            end else begin
                // Step 3: Multiply the delayed input sample with the current coefficient and add to the previous result
                // Fix: Use the correct indexing for the data_reg and COEFFS arrays
                mac_reg[i] <= mac_reg[i-1] + data_reg[i-1] * COEFFS[i];
            end
        end
        
        // Step 4: Handle edge cases and zero-extension
        if (valid_in) begin
            // Fix: Shift the input samples to the right to make room for the new input sample
            data_reg[TAP_CNT-1] <= data_in;
            for (int i = TAP_CNT-2; i >= 0; i--) begin
                data_reg[i] <= data_reg[i+1];
            end
        end else begin
            // Fix: Pad the input samples with zeros when the input is not valid
            data_reg[TAP_CNT-1] <= 0;
            for (int i = TAP_CNT-2; i >= 0; i--) begin
                data_reg[i] <= 0;
            end
        end
        
        // Step 5: Implement the pipeline and latency management
        if (valid_in) begin
            // Fix: Increment the latency counter when the input is valid
            latency_counter <= latency_counter + 1;
        end
        if (latency_counter == TAP_CNT-1) begin
            // Fix: Set the valid_out_reg to 1 when the latency counter reaches the tap count
            valid_out_reg <= 1;
        end else begin
            valid_out_reg <= 0;
        end
        
        // Step 6: Implement the output stage
        // Fix: Store the result of the convolution operation in the output register
        output_reg <= mac_reg[TAP_CNT-1];
    end
end

// Step 7: Add synchronization and reset logic
always @(posedge clk) begin
    // Fix: Assign the valid_out_reg to the valid_out output
    valid_out <= valid_out_reg;
    // Fix: Assign the output_reg to the data_out output
    data_out <= output_reg;
end

// Generate the coefficients
// Fix: Use a loop to generate the coefficients
for (genvar i = 0; i < TAP_CNT; i++) begin
    // Fix: Use the correct formula to generate the coefficients
    assign COEFFS[i] = (i % 2 == 0) ? 16'd1 : 16'd-1;
end

endmodule