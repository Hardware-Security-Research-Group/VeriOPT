module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,     // Input data word
    input [M-1:0] shamt,    // Shift amount control signal
    input dir,              // Direction control signal: 0 for left, 1 for right
    input arith,            // Optional: used for arithmetic right shifts
    output reg [N-1:0] out  // Shifted output data
);

    // Intermediate signals to hold shifted values
    reg [N-1:0] shift_left;
    reg [N-1:0] shift_right;

    // Left Shift Logic (dir = 0)
    always @(*) begin
        case (shamt)
            3'b000: shift_left = data;
            3'b001: shift_left = {data[N-2:0], 1'b0};  // Shift left by 1
            3'b010: shift_left = {data[N-3:0], 2'b00}; // Shift left by 2
            3'b011: shift_left = {data[N-4:0], 3'b000};// Shift left by 3
            3'b100: shift_left = {data[N-5:0], 4'b0000};// Shift left by 4
            3'b101: shift_left = {data[N-6:0], 5'b00000};// Shift left by 5
            3'b110: shift_left = {data[N-7:0], 6'b000000};// Shift left by 6
            3'b111: shift_left = {data[N-8:0], 7'b0000000};// Shift left by 7
            default: shift_left = data;
        endcase
    end

    // Right Shift Logic (dir = 1)
    always @(*) begin
        if (arith) begin
            // Arithmetic Right Shift
            case (shamt)
                3'b000: shift_right = data;
                3'b001: shift_right = {{1{data[N-1]}}, data[N-1:1]}; // Shift right by 1
                3'b010: shift_right = {{2{data[N-1]}}, data[N-1:2]}; // Shift right by 2
                3'b011: shift_right = {{3{data[N-1]}}, data[N-1:3]}; // Shift right by 3
                3'b100: shift_right = {{4{data[N-1]}}, data[N-1:4]}; // Shift right by 4
                3'b101: shift_right = {{5{data[N-1]}}, data[N-1:5]}; // Shift right by 5
                3'b110: shift_right = {{6{data[N-1]}}, data[N-1:6]}; // Shift right by 6
                3'b111: shift_right = {{7{data[N-1]}}, data[N-1:7]}; // Shift right by 7
                default: shift_right = data;
            endcase
        end else begin
            // Logical Right Shift
            case (shamt)
                3'b000: shift_right = data;
                3'b001: shift_right = {1'b0, data[N-1:1]};   // Shift right by 1
                3'b010: shift_right = {2'b00, data[N-1:2]};  // Shift right by 2
                3'b011: shift_right = {3'b000, data[N-1:3]}; // Shift right by 3
                3'b100: shift_right = {4'b0000, data[N-1:4]}; // Shift right by 4
                3'b101: shift_right = {5'b00000, data[N-1:5]}; // Shift right by 5
                3'b110: shift_right = {6'b000000, data[N-1:6]}; // Shift right by 6
                3'b111: shift_right = {7'b0000000, data[N-1:7]}; // Shift right by 7
                default: shift_right = data;
            endcase
        end
    end

    // Combine Results Based on Direction
    always @(*) begin
        if (dir == 0) begin
            // Perform left shift
            out = shift_left;
        end else begin
            // Perform right shift
            out = shift_right;
        end
    end

endmodule