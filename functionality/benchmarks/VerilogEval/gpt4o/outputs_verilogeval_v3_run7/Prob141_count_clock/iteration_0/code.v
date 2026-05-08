module TopModule(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

// Parameters for maximum values
localparam MAX_HOURS = 8'd12;
localparam MAX_MIN_SEC = 8'd59;

// Initial block to set initial values
initial begin
    hh = 8'd12; // Initialize hours to 12
    mm = 8'd0;  // Initialize minutes to 0
    ss = 8'd0;  // Initialize seconds to 0
    pm = 1'b0;  // Initialize to AM
end

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 2: Reset Logic
    if (reset) begin
        // Reset the clock to 12:00 AM
        hh <= 8'd12;
        mm <= 8'd0;
        ss <= 8'd0;
        pm <= 1'b0; // AM
    end else if (ena) begin
        // Step 3: Enable Logic
        // Increment the seconds
        ss <= ss + 1;
        
        // Step 4: Seconds Counter
        if (ss == MAX_MIN_SEC) begin
            ss <= 8'd0; // Reset seconds
            mm <= mm + 1; // Increment minutes
            
            // Step 5: Minutes Counter
            if (mm == MAX_MIN_SEC) begin
                mm <= 8'd0; // Reset minutes
                hh <= hh + 1; // Increment hours
                
                // Step 6: Hours Counter
                if (hh == MAX_HOURS) begin
                    hh <= 8'd1; // Reset hours to 1
                end

                // Toggle AM/PM at 12:00
                if (hh == 8'd11) begin
                    pm <= ~pm; // Toggle AM/PM at 11:59 to 12:00
                end
            end
        end
    end
end

endmodule