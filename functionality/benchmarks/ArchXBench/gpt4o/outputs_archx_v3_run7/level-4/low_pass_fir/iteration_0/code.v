module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Internal registers and wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Step 3: Shift register for tap values
    reg [DATA_W+GAIN_W-1:0] accumulator;       // Step 5: Accumulator for MAC operation

    // Coefficient storage (Step 2)
    // Coefficients need to be provided or loaded dynamically as needed
    reg [DATA_W-1:0] coefficients [0:TAP_CNT-1];

    initial begin
        // Placeholder for coefficient initialization, can be replaced with actual coefficients
        coefficients[0] = 16'h1;
        coefficients[1] = 16'h2;
        coefficients[2] = 16'h3;
        // ... Initialize the rest as needed
    end

    integer i;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 8: Reset logic
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
            accumulator <= 0;
            valid_out <= 0;
        end else begin
            if (valid_in) begin
                // Step 3: Shift the new data into the register
                for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                end
                shift_reg[0] <= data_in;

                // Step 5: Perform MAC operation using symmetric FIR
                accumulator <= 0;
                for (i = 0; i < (TAP_CNT+1)/2; i = i + 1) begin
                    accumulator <= accumulator + (shift_reg[i] * coefficients[i]) + (shift_reg[TAP_CNT-1-i] * coefficients[i]);
                end

                // Step 6: Output generation
                // Optional Step 9: Saturation or rounding logic can be added here
                data_out <= accumulator;
                valid_out <= 1;
            end else begin
                valid_out <= 0;
            end
        end
    end

    // Optional features (Step 7)
    // Implement decimation, coefficient reload, and other optional features here if required

endmodule