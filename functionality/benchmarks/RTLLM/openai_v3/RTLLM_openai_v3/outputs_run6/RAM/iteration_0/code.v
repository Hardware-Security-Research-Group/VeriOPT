module RAM (
    input clk,
    input rst_n,
    input write_en,
    input [2:0] write_addr,
    input [5:0] write_data,
    input read_en,
    input [2:0] read_addr,
    output reg [5:0] read_data
);

    // Parameter Definitions
    parameter WIDTH = 6; // Data width
    parameter DEPTH = 8; // RAM depth

    // Step 2: RAM Array Initialization
    // Declare a register array with DEPTH rows of WIDTH bits
    reg [WIDTH-1:0] RAM [DEPTH-1:0];

    // Step 3: Write Operation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // On reset, initialize all RAM locations to 000000
            integer i;
            for (i = 0; i < DEPTH; i = i + 1) begin
                RAM[i] <= 6'b000000;
            end
        end else if (write_en) begin
            // If write enable is active, write data to specified address
            RAM[write_addr] <= write_data;
        end
    end

    // Step 4: Read Operation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // On reset, clear read_data register
            read_data <= 6'b000000;
        end else if (read_en) begin
            // If read enable is active, read data from specified address
            read_data <= RAM[read_addr];
        end else begin
            // If read enable is not active, clear read_data
            read_data <= 6'b000000;
        end
    end

endmodule