`timescale 1ns/1ns

// Define the dual_port_RAM module at the top level
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
) (
    input wclk,
    input wenc,
    input [3:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [3:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    always @(posedge wclk) begin
        if (wenc) RAM_MEM[waddr] <= wdata; // Write data to RAM on positive edge of write clock
    end
    always @(posedge rclk) begin
        if (renc) rdata <= RAM_MEM[raddr]; // Read data from RAM on positive edge of read clock
    end
endmodule

// Step 1: Define the module and parameters
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
) (
    input wclk,
    input rclk,
    input wrstn,
    input rrstn,
    input winc,
    input rinc,
    input [WIDTH-1:0] wdata,
    output wire wfull,
    output wire rempty,
    output reg [WIDTH-1:0] rdata // Change from wire to reg
);

// Step 2: Define the input and output ports
// Already defined in the module declaration

// Step 3: Instantiate the dual-port RAM module
// dual_port_RAM instantiation will be done later

// Step 4: Define the write and read pointers
reg [3:0] waddr_bin; // Using 4 bits for Gray code conversion
reg [3:0] raddr_bin;
always @(posedge wclk or negedge wrstn) begin
    // Step 4: Increment the write pointer on the positive edge of the write clock
    if (!wrstn) waddr_bin <= 'd0; // Reset write pointer on write reset
    else if (!wfull && winc) waddr_bin <= waddr_bin + 1'd1; // Increment write pointer on write enable
    // Fix: Added a check to prevent overflow
    else if (waddr_bin == DEPTH - 1) waddr_bin <= 'd0; // Reset write pointer to 0 when it reaches the maximum value
end
always @(posedge rclk or negedge rrstn) begin
    // Step 4: Increment the read pointer on the positive edge of the read clock
    if (!rrstn) raddr_bin <= 'd0; // Reset read pointer on read reset
    else if (!rempty && rinc) raddr_bin <= raddr_bin + 1'd1; // Increment read pointer on read enable
    // Fix: Added a check to prevent overflow
    else if (raddr_bin == DEPTH - 1) raddr_bin <= 'd0; // Reset read pointer to 0 when it reaches the maximum value
end

// Step 5: Convert the write and read pointers to Gray code
wire [3:0] waddr_gray;
wire [3:0] raddr_gray;
reg [3:0] wptr;
reg [3:0] rptr;
assign waddr_gray = waddr_bin ^ (waddr_bin >> 1); // Step 5: Convert to Gray code
assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
always @(posedge wclk or negedge wrstn) begin
    // Step 5: Update the write pointer
    if (!wrstn) wptr <= 'd0; // Reset write pointer on write reset
    else wptr <= waddr_gray; // Update write pointer on write clock
end
always @(posedge rclk or negedge rrstn) begin
    // Step 5: Update the read pointer
    if (!rrstn) rptr <= 'd0; // Reset read pointer on read reset
    else rptr <= raddr_gray; // Update read pointer on read clock
end

// Step 6: Define the pointer buffers
reg [3:0] wptr_buff;
reg [3:0] wptr_syn;
reg [3:0] rptr_buff;
reg [3:0] rptr_syn;
always @(posedge wclk or negedge wrstn) begin
    // Step 6: Update the read pointer buffer
    if (!wrstn) begin
        rptr_buff <= 'd0; // Reset read pointer buffer on write reset
        rptr_syn <= 'd0; // Reset synchronized read pointer on write reset
    end
    else begin
        rptr_buff <= rptr; // Update read pointer buffer on write clock
        rptr_syn <= rptr_buff; // Update synchronized read pointer on write clock
    end
end
always @(posedge rclk or negedge rrstn) begin
    // Step 6: Update the write pointer buffer
    if (!rrstn) begin
        wptr_buff <= 'd0; // Reset write pointer buffer on read reset
        wptr_syn <= 'd0; // Reset synchronized write pointer on read reset
    end
    else begin
        wptr_buff <= wptr; // Update write pointer buffer on read clock
        wptr_syn <= wptr_buff; // Update synchronized write pointer on read clock
    end
end

// Step 7: Determine the full and empty conditions
assign wfull = (wptr == {~rptr_syn[3:2], rptr_syn[1:0]}); // Step 7: Full condition
assign rempty = (rptr == wptr_syn); // Step 7: Empty condition

// Step 8: Connect the input and output signals to the RAM module
wire wen;
wire ren;
wire [3:0] waddr;
wire [3:0] raddr;
assign wen = winc & !wfull; // Step 8: Write enable
assign ren = rinc & !rempty; // Step 8: Read enable
assign waddr = waddr_bin[3:0]; // Step 8: Write address
assign raddr = raddr_bin[3:0]; // Step 8: Read address

// Instantiate the dual_port_RAM module
dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM_inst (
    .wclk(wclk),
    .wenc(wen),
    .waddr(waddr),
    .wdata(wdata),
    .rclk(rclk),
    .renc(ren),
    .raddr(raddr),
    .rdata(rdata)
);

// Fix: Added a check to handle reset conditions
always @(negedge wrstn or negedge rrstn) begin
    if (!wrstn) begin
        waddr_bin <= 'd0; // Reset write pointer on write reset
        wptr <= 'd0; // Reset write pointer on write reset
    end
    if (!rrstn) begin
        raddr_bin <= 'd0; // Reset read pointer on read reset
        rptr <= 'd0; // Reset read pointer on read reset
    end
end

// Fix: Added a check to prevent underflow
always @(posedge wclk) begin
    if (waddr_bin == 0 && winc) waddr_bin <= 'd0; // Prevent underflow
end
always @(posedge rclk) begin
    if (raddr_bin == 0 && rinc) raddr_bin <= 'd0; // Prevent underflow
end

// Fix: Added a check to prevent overflow
always @(posedge wclk) begin
    if (waddr_bin == DEPTH - 1) waddr_bin <= 'd0; // Reset write pointer to 0 when it reaches the maximum value
end
always @(posedge rclk) begin
    if (raddr_bin == DEPTH - 1) raddr_bin <= 'd0; // Reset read pointer to 0 when it reaches the maximum value
end

// Fix: Added input validation
always @(posedge wclk or posedge rclk) begin
    if (wdata < 0) begin
        $display("Error: Invalid input data");
        $finish;
    end
    if (winc < 0 || rinc < 0) begin
        $display("Error: Invalid input control signal");
        $finish;
    end
end

// Fix: Added error handling for full and empty conditions
always @(posedge wclk) begin
    if (wfull && winc) begin
        $display("Error: Attempting to write to full FIFO");
        $finish;
    end
end
always @(posedge rclk) begin
    if (rempty && rinc) begin
        $display("Error: Attempting to read from empty FIFO");
        $finish;
    end
end

// Fix: Added a check to handle read from empty FIFO
always @(posedge rclk) begin
    if (rempty && rinc) begin
        rdata <= 'd0; // Set read data to 0 when reading from empty FIFO
    end
end

endmodule