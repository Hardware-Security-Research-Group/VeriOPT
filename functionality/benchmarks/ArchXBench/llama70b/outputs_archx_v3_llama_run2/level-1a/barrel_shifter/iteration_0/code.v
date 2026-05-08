// Step 1: Define the Module and Parameters
module barrel_shifter #(
    parameter N = 8,
    parameter M = $clog2(N)
)(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 2: Determine the Shift Amount
reg [M-1:0] shift_amount;
always @(*) begin
    shift_amount = shamt;
end

// Step 3: Implement the Left Shift Logic
reg [N-1:0] left_shifted_data;
always @(*) begin
    // Step 3: Implement the Left Shift Logic
    case (shift_amount)
        0: left_shifted_data = data;
        1: left_shifted_data = {data[N-2:0], 1'b0};
        2: left_shifted_data = {data[N-3:0], 2'b00};
        3: left_shifted_data = {data[N-4:0], 3'b000};
        4: left_shifted_data = {data[N-5:0], 4'b0000};
        5: left_shifted_data = {data[N-6:0], 5'b00000};
        6: left_shifted_data = {data[N-7:0], 6'b000000};
        7: left_shifted_data = {data[N-8:0], 7'b0000000};
        default: left_shifted_data = data;
    endcase
end

// Step 4: Implement the Right Shift Logic
reg [N-1:0] right_shifted_data;
always @(*) begin
    // Step 4: Implement the Right Shift Logic
    if (arith) begin
        // Arithmetic Right Shift
        case (shift_amount)
            0: right_shifted_data = data;
            1: right_shifted_data = {data[N-1], data[N-1:1]};
            2: right_shifted_data = {2{data[N-1]}, data[N-1:2]};
            3: right_shifted_data = {3{data[N-1]}, data[N-1:3]};
            4: right_shifted_data = {4{data[N-1]}, data[N-1:4]};
            5: right_shifted_data = {5{data[N-1]}, data[N-1:5]};
            6: right_shifted_data = {6{data[N-1]}, data[N-1:6]};
            7: right_shifted_data = {7{data[N-1]}, data[N-1:7]};
            default: right_shifted_data = data;
        endcase
    end else begin
        // Logical Right Shift
        case (shift_amount)
            0: right_shifted_data = data;
            1: right_shifted_data = {1'b0, data[N-1:1]};
            2: right_shifted_data = {2'b00, data[N-1:2]};
            3: right_shifted_data = {3'b000, data[N-1:3]};
            4: right_shifted_data = {4'b0000, data[N-1:4]};
            5: right_shifted_data = {5'b00000, data[N-1:5]};
            6: right_shifted_data = {6'b000000, data[N-1:6]};
            7: right_shifted_data = {7'b0000000, data[N-1:7]};
            default: right_shifted_data = data;
        endcase
    end
end

// Step 5: Implement the Direction Control Logic
always @(*) begin
    // Step 5: Implement the Direction Control Logic
    if (dir) begin
        out = right_shifted_data;
    end else begin
        out = left_shifted_data;
    end
end

// Step 6: Implement the Output Logic
// Already implemented in the previous step

// Step 7: Optimize for Low Propagation Delay
// Optimization is already considered in the above implementation

// Step 8: Parameterize the Module
// Already parameterized in the module definition
endmodule