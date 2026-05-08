module TopModule (
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 2: Combinational Logic Design
always @(*) begin
    // Step 2a: If vibrate_mode is 1, set motor to 1 and ringer to 0
    if (vibrate_mode == 1) begin
        motor = 1;
        ringer = 0;
    end
    // Step 2b: Otherwise, if vibrate_mode is 0, set ringer to 1 and motor to 0
    else begin
        motor = 0;
        ringer = 1;
    end
end

endmodule