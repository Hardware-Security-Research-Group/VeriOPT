module TopModule (
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Updated Step 2: Combinational Logic Design with ring input consideration
always @(*) begin
    // Check if ring is active
    if (ring) begin
        // If ring is 1, then decide based on vibrate_mode
        if (vibrate_mode == 1) begin
            // Activate motor in vibrate mode
            motor = 1;
            ringer = 0;
        end else begin
            // Activate ringer otherwise
            motor = 0;
            ringer = 1;
        end
    end else begin
        // If ring is 0, deactivate both outputs
        motor = 0;
        ringer = 0;
    end
end

endmodule