// Step 1: Module Declaration
module piso_8bit(
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    input load,     // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output reg sout  // Serial output
);

// Step 2: Register Declaration
reg [7:0] shift_reg; // 8-bit register to store the parallel input data
reg load_prev; // Flag to track the previous load state
reg [2:0] counter; // Counter to track the number of clock cycles after load

// Step 3: Load Logic
always @(posedge clk) begin
    // Step 5: Reset Logic
    if (rst) begin
        // Reset the register when rst is active
        shift_reg <= 8'd0;
        load_prev <= 1'b0;
        counter <= 3'd0; // FIX: Reset counter to 0 when rst is active
    end else begin
        load_prev <= load;
        if (load) begin
            // Load the parallel input data into the register when load is active
            shift_reg <= pin;
            counter <= 3'd0; // FIX: Reset counter to 0 when load is active
        end else if (~load && load_prev) begin
            // Do nothing on the first clock cycle after load
            counter <= counter + 1'd1; // FIX: Increment counter on the first clock cycle after load
        end else if (~load && ~load_prev && counter < 3'd8) begin
            // Step 4: Shift Logic
            // Shift the data out serially on subsequent clock cycles when load is inactive
            shift_reg <= {shift_reg[6:0], 1'b0};
            counter <= counter + 1'd1; // FIX: Increment counter on subsequent clock cycles
        end else if (~load && ~load_prev && counter >= 3'd8) begin
            // FIX: Do nothing when all bits have been shifted out
            counter <= 3'd8;
        end
    end
end

// Step 6: Output Logic
// Output the serial data
always @(posedge clk) begin
    if (rst) begin
        sout <= 1'b0; // FIX: Reset sout to 0 when rst is active
    end else if (load) begin
        // Do not output anything on the load cycle
        sout <= 1'b0;
    end else if (~load && load_prev) begin
        // Output the most significant bit of the shift register on the first clock cycle after load
        sout <= shift_reg[7];
    end else if (~load && ~load_prev && counter > 3'd0 && counter < 3'd8) begin
        // Output the most significant bit of the shift register on subsequent clock cycles
        sout <= shift_reg[7];
    end else if (~load && ~load_prev && counter >= 3'd8) begin
        // FIX: Output 0 when all bits have been shifted out
        sout <= 1'b0;
    end
end

// Step 7: Clock Edge Detection
// The clock edge detection is already handled by the posedge clk in the always block

endmodule