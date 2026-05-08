// Module for high-pass FIR filter
module highpass_fir #(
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

// Step 1: Define the module and its parameters
// Already implemented in the module definition

// Step 2: Implement the coefficient generation or storage
reg [DATA_W-1:0] coefficients[TAP_CNT-1:0]; // coefficient storage
reg [DATA_W-1:0] coefficient_rom[TAP_CNT-1:0]; // ROM coefficient storage
reg [DATA_W-1:0] coefficient_ram[TAP_CNT-1:0]; // RAM coefficient storage
reg [DATA_W-1:0] coefficient_gen[TAP_CNT-1:0]; // coefficient generator
reg coefficient_source; // 0: ROM, 1: RAM, 2: generator
initial begin
    // Initialize coefficients (spectral inversion FIR)
    for (int i = 0; i < TAP_CNT; i++) begin
        if (i == TAP_CNT/2) coefficient_gen[i] = -1;
        else coefficient_gen[i] = 0;
    end
    // Initialize coefficient ROM
    for (int i = 0; i < TAP_CNT; i++) begin
        if (i == TAP_CNT/2) coefficient_rom[i] = -1;
        else coefficient_rom[i] = 0;
    end
    // Initialize coefficient RAM
    for (int i = 0; i < TAP_CNT; i++) begin
        if (i == TAP_CNT/2) coefficient_ram[i] = -1;
        else coefficient_ram[i] = 0;
    end
end
always @(posedge clk) begin
    // Update coefficients based on source // FIX: Added this always block to update coefficients based on source
    if (coefficient_source == 0) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficient_rom[i];
        end
    end else if (coefficient_source == 1) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficient_ram[i];
        end
    end else begin
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficient_gen[i];
        end
    end
end

// Step 3: Design the shift-register and MAC pipeline
reg [DATA_W-1:0] data_shift[TAP_CNT-1:0]; // shift-register
reg [DATA_W+GAIN_W-1:0] mac_out; // MAC output
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset shift-register and MAC output
        for (int i = 0; i < TAP_CNT; i++) begin
            data_shift[i] <= 0;
        end
        mac_out <= 0;
    end else if (valid_in) begin
        // Shift data into shift-register
        for (int i = TAP_CNT-1; i > 0; i--) begin
            data_shift[i] <= data_shift[i-1];
        end
        data_shift[0] <= data_in;
        
        // Perform MAC operation
        mac_out <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            mac_out <= mac_out + data_shift[i] * coefficients[i];
        end
    end else begin
        // Do not update shift-register or MAC output when valid_in is low
        for (int i = 0; i < TAP_CNT; i++) begin
            data_shift[i] <= data_shift[i];
        end
        mac_out <= mac_out;
    end
end

// Step 4: Implement the DC-blocking mode (optional)
reg dc_blocking_mode; // 0: disabled, 1: enabled
reg [DATA_W-1:0] dc_blocking_coefficients[TAP_CNT-1:0]; // DC-blocking coefficients
initial begin
    // Initialize DC-blocking coefficients
    for (int i = 0; i < TAP_CNT; i++) begin
        if (i == TAP_CNT/2) dc_blocking_coefficients[i] = -1;
        else dc_blocking_coefficients[i] = 0;
    end
end
always @(posedge clk) begin
    if (dc_blocking_mode) begin
        // Update coefficients with DC-blocking coefficients // FIX: Added this always block to update coefficients with DC-blocking coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= dc_blocking_coefficients[i];
        end
    end
end

// Step 5: Implement the dynamic reconfiguration feature (optional)
reg reconfigure; // 0: disabled, 1: enabled
reg [DATA_W-1:0] reconfiguration_coefficients[TAP_CNT-1:0]; // reconfiguration coefficients
initial begin
    // Initialize reconfiguration coefficients
    for (int i = 0; i < TAP_CNT; i++) begin
        if (i == TAP_CNT/2) reconfiguration_coefficients[i] = -1;
        else reconfiguration_coefficients[i] = 0;
    end
end
always @(posedge clk) begin
    if (reconfigure) begin
        // Update coefficients with reconfiguration coefficients // FIX: Added this always block to update coefficients with reconfiguration coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= reconfiguration_coefficients[i];
        end
    end
end

// Step 6: Implement the test-pulse injection port (optional)
reg test_pulse; // 0: disabled, 1: enabled
reg [DATA_W-1:0] test_pulse_value; // test pulse value
always @(posedge clk) begin
    if (test_pulse) begin
        // Inject test pulse into shift-register // FIX: Added this always block to inject test pulse into shift-register
        data_shift[0] <= test_pulse_value;
    end
end

// Step 7: Implement the saturation and rounding logic
reg [DATA_W+GAIN_W-1:0] data_out_sat; // saturated output
reg [DATA_W+GAIN_W-1:0] data_out_round; // rounded output
always @(posedge clk) begin
    // Saturate output to avoid overflow
    if (mac_out >= (1 << (DATA_W+GAIN_W-1))) begin
        data_out_sat <= (1 << (DATA_W+GAIN_W-1)) - 1;
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        data_out_sat <= -(1 << (DATA_W+GAIN_W-1));
    end else begin
        data_out_sat <= mac_out;
    end
    
    // Round output to avoid truncation errors // FIX: Added rounding logic to avoid truncation errors
    data_out_round <= data_out_sat + (1 << (GAIN_W-1));
end

// Step 8: Implement the output logic
always @(posedge clk) begin
    // Output valid signal // FIX: Added this always block to output valid signal
    if (valid_in) begin
        valid_out <= 1;
    end else begin
        valid_out <= 0;
    end
    
    // Output data // FIX: Added this always block to output data
    data_out <= data_out_round;
end

// Step 9: Implement the reset and clock logic
// FIX: Added clock glitch handling logic
reg [1:0] clk_glitch; // clock glitch counter
always @(posedge clk) begin
    if (rst) begin
        clk_glitch <= 0;
    end else begin
        if (clk_glitch == 2'b11) begin
            // Clock glitch detected, reset design
            for (int i = 0; i < TAP_CNT; i++) begin
                data_shift[i] <= 0;
            end
            mac_out <= 0;
        end else begin
            clk_glitch <= clk_glitch + 1;
        end
    end
end

// FIX: Added logic to handle the case where the input valid_in is low for multiple clock cycles
reg [TAP_CNT-1:0] valid_in_history; // history of valid_in signal
always @(posedge clk) begin
    for (int i = TAP_CNT-2; i >= 0; i--) begin
        valid_in_history[i+1] <= valid_in_history[i];
    end
    valid_in_history[0] <= valid_in;
end
always @(posedge clk) begin
    if (~valid_in && ~valid_in_history[0]) begin
        // Do not update shift-register or MAC output when valid_in is low for multiple clock cycles
        for (int i = 0; i < TAP_CNT; i++) begin
            data_shift[i] <= data_shift[i];
        end
        mac_out <= mac_out;
    end
end

// FIX: Added logic to handle the case where the input valid_in is high for multiple clock cycles and the output valid_out is not asserted
reg [TAP_CNT-1:0] valid_in_asserted; // asserted valid_in signal
always @(posedge clk) begin
    if (valid_in && !valid_out) begin
        valid_in_asserted[TAP_CNT-1] <= 1;
    end else begin
        valid_in_asserted[TAP_CNT-1] <= 0;
    end
    for (int i = TAP_CNT-2; i >= 0; i--) begin
        valid_in_asserted[i] <= valid_in_asserted[i+1];
    end
end
// No need to assign valid_out here, it's already handled in the output logic

// FIX: Added logic to handle the case where the input valid_in is low and the output valid_out is asserted
reg [TAP_CNT-1:0] valid_out_asserted; // asserted valid_out signal
always @(posedge clk) begin
    if (!valid_in && valid_out) begin
        valid_out_asserted[TAP_CNT-1] <= 1;
    end else begin
        valid_out_asserted[TAP_CNT-1] <= 0;
    end
    for (int i = TAP_CNT-2; i >= 0; i--) begin
        valid_out_asserted[i] <= valid_out_asserted[i+1];
    end
end
// No need to assign valid_out here, it's already handled in the output logic

// FIX: Added logic to handle invalid input data_in
always @(posedge clk) begin
    if (data_in == 'bx || data_in == 'z) begin
        // Handle invalid input data_in
        for (int i = 0; i < TAP_CNT; i++) begin
            data_shift[i] <= 0;
        end
        mac_out <= 0;
    end
end

endmodule