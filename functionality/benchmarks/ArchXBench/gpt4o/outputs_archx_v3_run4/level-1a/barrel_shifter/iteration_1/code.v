module barrel_shifter #(parameter N = 16, parameter M = 4) (
    input [N-1:0] data,     // Input data
    input [M-1:0] shamt,    // Shift amount
    input dir,              // Direction control signal
    input arith,            // Arithmetic control signal for right shifts
    output reg [N-1:0] out  // Output data
);

    // Intermediate storage for shifted data
    reg [N-1:0] shiftedData;
    wire fillBit;

    // Determine the fill bit based on direction and arithmetic control
    // Fix: Correct handling of fillBit for arithmetic right shifts
    assign fillBit = (dir && arith) ? data[N-1] : 1'b0;

    // Shift Logic Implementation
    always @(*) begin
        shiftedData = data; // Initialize shiftedData with input data
        if (dir) begin // Right Shift
            // Fix: Extend shifting logic to cover up to 15 positions for a 16-bit width
            if (shamt[0]) shiftedData = {fillBit, shiftedData[N-1:1]};
            if (shamt[1]) shiftedData = {{2{fillBit}}, shiftedData[N-1:2]};
            if (shamt[2]) shiftedData = {{4{fillBit}}, shiftedData[N-1:4]};
            if (shamt[3]) shiftedData = {{8{fillBit}}, shiftedData[N-1:8]};
        end else begin // Left Shift
            // Fix: Extend shifting logic to cover up to 15 positions for a 16-bit width
            if (shamt[0]) shiftedData = {shiftedData[N-2:0], 1'b0};
            if (shamt[1]) shiftedData = {shiftedData[N-3:0], 2'b00};
            if (shamt[2]) shiftedData = {shiftedData[N-5:0], 4'b0000};
            if (shamt[3]) shiftedData = {shiftedData[N-9:0], 8'b00000000};
        end
    end

    // Assign the final shifted data to the output
    assign out = shiftedData;

endmodule