module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Step 1: Define the Module Interface
// The module interface has been defined above

// Step 2: Implement the Pattern Detection
reg [3:0] shift_reg; // Shift register to store last 4 input bits
reg [3:0] delay; // Register to store delay bits
reg [11:0] counter; // Counter to count down from (delay + 1) * 1000
reg detect; // Flag to indicate pattern detection

always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the shift register and detect flag
        shift_reg <= 4'd0;
        detect <= 1'b0;
    end else begin
        // Shift in the input data
        shift_reg <= {shift_reg[2:0], data};
        
        // Check for pattern detection
        if (shift_reg == 4'd13) begin // 1101 in binary is 13
            detect <= 1'b1;
        end
    end
end

// Step 3: Shift in Delay Bits
reg [3:0] delay_shift_reg; // Shift register to store delay bits
reg delay_load; // Flag to load delay bits

always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the delay shift register and load flag
        delay_shift_reg <= 4'd0;
        delay_load <= 1'b0;
    end else if (detect) begin
        // Shift in delay bits
        delay_shift_reg <= {delay_shift_reg[2:0], data};
        delay_load <= 1'b1;
        
        // Load delay bits after 4 clock cycles
        if (delay_load && &delay_shift_reg[3:0]) begin
            delay <= delay_shift_reg;
            detect <= 1'b0;
        end
    end
end

// Step 4: Start Counting
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the counting flag and counter
        counting <= 1'b0;
        counter <= 12'd0;
    end else if (!detect && !counting && delay_load) begin
        // Start counting
        counting <= 1'b1;
        // Initialize counter with (delay + 1) * 1000 // Fix: Initialize counter correctly
        // This is the fix for the counter initialization issue
        counter <= (delay + 1) * 1000;
    end
end

// Step 5: Counting Logic
reg [11:0] temp_counter; // Temporary counter to count down from (delay + 1) * 1000
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the temporary counter
        temp_counter <= 12'd0;
    end else if (counting) begin
        // Decrement the temporary counter
        if (temp_counter > 12'd0) begin
            temp_counter <= temp_counter - 1;
        end else begin
            // Reset the counting flag
            counting <= 1'b0;
            // Assert the done signal
            // This is the fix for the done signal assertion issue
            done <= 1'b1;
        end
    end
end

// Step 6: Update Counter
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the counter
        counter <= 12'd0;
    end else if (counting) begin
        // Update the counter
        counter <= temp_counter;
    end
end

// Step 7: Count Output Update
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the count output
        count <= 4'd0;
    end else if (counting) begin
        // Update the count output
        // This is the fix for the count output update issue
        count <= counter[11:8];
    end
end

// Step 8: Timeout Detection
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the done signal
        // This is the fix for the reset logic issue
        done <= 1'b0;
    end else if (done && ack) begin
        // Reset the done signal when ack is asserted
        // This is the fix for the reset logic issue
        done <= 1'b0;
    end
end

endmodule