module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,     // Step 1: Declare input data port
    input [M-1:0] shamt,    // Step 1: Declare shift amount port
    input dir,              // Step 1: Declare direction control signal
    input arith,            // Step 1: Declare arithmetic control signal (optional for arithmetic right shifts)
    output [N-1:0] out      // Step 1: Declare output data port
);

    // Step 3: Control Signal Setup
    wire fillBit;
    assign fillBit = (dir && arith) ? data[N-1] : 1'b0; // Determine fill bit for right arithmetic shifts

    // Step 2: Initializing shiftedData for intermediate storage
    reg [N-1:0] shiftedData;

    // Step 4: Shift Logic Implementation
    always @(*) begin
        // Start with the original data
        shiftedData = data;
        
        if (dir) begin // Right Shift
            // Apply shifts for each bit in shamt using a series of multiplexers
            if (shamt[0]) shiftedData = {fillBit, shiftedData[N-1:1]};
            if (shamt[1]) shiftedData = {{2{fillBit}}, shiftedData[N-1:2]};
            if (shamt[2]) shiftedData = {{4{fillBit}}, shiftedData[N-1:4]};
            // Extend this pattern for other bits if N > 8
        end else begin // Left Shift
            // Apply shifts for each bit in shamt using a series of multiplexers
            if (shamt[0]) shiftedData = {shiftedData[N-2:0], 1'b0};
            if (shamt[1]) shiftedData = {shiftedData[N-3:0], 2'b00};
            if (shamt[2]) shiftedData = {shiftedData[N-5:0], 4'b0000};
            // Extend this pattern for other bits if N > 8
        end
    end

    // Step 5: Output Assignment
    assign out = shiftedData;

endmodule