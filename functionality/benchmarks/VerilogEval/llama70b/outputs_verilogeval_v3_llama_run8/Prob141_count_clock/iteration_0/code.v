// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss
);

// Step 2: Design the Counter Logic
reg [3:0] hours; // 4 bits for BCD hours (01-12)
reg [5:0] minutes; // 6 bits for BCD minutes (00-59)
reg [5:0] seconds; // 6 bits for BCD seconds (00-59)

// Step 3: Implement the Increment Logic
always @(posedge clk) begin
    // Check if reset is high, if so, reset counters
    if (reset) begin
        // Step 4: Implement the Reset Logic
        hours <= 1; // 12:00:00 AM
        minutes <= 0;
        seconds <= 0;
    end else if (ena) begin
        // Increment seconds
        if (seconds == 59) begin
            seconds <= 0;
            // Increment minutes
            if (minutes == 59) begin
                minutes <= 0;
                // Increment hours
                if (hours == 12) begin
                    hours <= 1; // 12:00:00 AM
                end else begin
                    hours <= hours + 1;
                end
            end else begin
                minutes <= minutes + 1;
            end
        end else begin
            seconds <= seconds + 1;
        end
    end
end

// Step 5: Implement the PM/AM Logic
always @(*) begin
    if (hours > 11) begin
        pm <= 1; // PM
    end else begin
        pm <= 0; // AM
    end
end

// Step 6: Implement the BCD Output Logic
always @(*) begin
    // Convert binary to BCD for hours, minutes, and seconds
    hh <= {4'b0000, hours};
    mm <= {2'b00, minutes};
    ss <= {2'b00, seconds};
end

endmodule