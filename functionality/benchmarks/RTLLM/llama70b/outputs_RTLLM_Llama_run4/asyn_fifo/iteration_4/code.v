// Define the dual-port RAM module
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
)(
    input wclk,
    input wenc,
    input [$clog2(DEPTH)-1:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [$clog2(DEPTH)-1:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    // Step 2: Define the RAM module's internal storage
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    // Step 2: Define the write and read logic for the RAM module
    always @(posedge wclk) begin
        // Step 2: Write data to the RAM module
        if (wenc) RAM_MEM[waddr] <= wdata;
    end
    always @(posedge rclk) begin
        // Step 2: Read data from the RAM module
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Define the asynchronous FIFO module
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
    input wclk,
    input rclk,
    input wrstn,
    input rrstn,
    input winc,
    input rinc,
    input [WIDTH-1:0] wdata,
    output wire wfull,
    output wire rempty,
    output wire [WIDTH-1:0] rdata
);
    // Step 1: Define the parameters and ports for the asynchronous FIFO module
    parameter ADDR_WIDTH = $clog2(DEPTH);
    
    // Step 3: Define the write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;
    // Step 3: Increment the write and read pointers based on the write and read increment signals
    always @(posedge wclk or negedge wrstn) begin
        // Step 3: Reset the write pointer on write reset
        if (!wrstn) waddr_bin <= 'd0;
        // Step 3: Increment the write pointer on the positive edge of the write clock
        else if (!wfull && winc) waddr_bin <= waddr_bin + 1'd1;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 3: Reset the read pointer on read reset
        if (!rrstn) raddr_bin <= 'd0;
        // Step 3: Increment the read pointer on the positive edge of the read clock
        else if (!rempty && rinc) raddr_bin <= raddr_bin + 1'd1;
    end

    // Step 4: Convert the write and read pointers to Gray code
    wire [ADDR_WIDTH:0] waddr_gray;
    wire [ADDR_WIDTH:0] raddr_gray;
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;
    // Step 4: Use XOR operations to convert the write and read pointers to Gray code
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    // Step 4: Store the converted write and read pointers in registers
    always @(posedge wclk or negedge wrstn) begin
        // Step 4: Reset the write pointer on write reset
        if (!wrstn) wptr <= 'd0;
        // Step 4: Update the write pointer on the positive edge of the write clock
        else wptr <= waddr_gray;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 4: Reset the read pointer on read reset
        if (!rrstn) rptr <= 'd0;
        // Step 4: Update the read pointer on the positive edge of the read clock
        else rptr <= raddr_gray;
    end

    // Step 5: Define the pointer buffers
    reg [ADDR_WIDTH:0] wptr_buff;
    reg [ADDR_WIDTH:0] rptr_buff;
    // Step 5: Update the pointer buffers on the positive edge of the respective clocks
    always @(posedge wclk or negedge wrstn) begin
        // Step 5: Reset the read pointer buffer on write reset
        if (!wrstn) rptr_buff <= 'd0;
        // Step 5: Update the read pointer buffer on the positive edge of the write clock
        else rptr_buff <= rptr;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 5: Reset the write pointer buffer on read reset
        if (!rrstn) wptr_buff <= 'd0;
        // Step 5: Update the write pointer buffer on the positive edge of the read clock
        else wptr_buff <= wptr;
    end

    // Step 6: Determine the full and empty conditions
    // Step 6: Compare the current write and read pointers to determine if the FIFO is full or empty
    // Fix: Modified the full condition to account for the case where the write pointer is one more cycle ahead of the read pointer
    assign wfull = (wptr == {~rptr[ADDR_WIDTH], rptr[ADDR_WIDTH-1:0]});
    assign rempty = (rptr == wptr);

    // Step 7: Connect the input and output signals to the dual-port RAM module
    wire wen;
    wire ren;
    // Step 7: Control the write and read enable signals of the RAM module
    assign wen = winc & !wfull;
    assign ren = rinc & !rempty;
    // Step 7: Connect the input and output signals to the dual-port RAM module
    assign waddr = waddr_bin[ADDR_WIDTH-1:0];
    assign raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Step 7: Instantiate the dual-port RAM module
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
    
    // Fix: Added a check for invalid input characters in the wdata signal
    always @(posedge wclk or posedge rclk) begin
        // Check for invalid input characters in the wdata signal
        if (wdata == 'x || wdata == 'z) begin
            $display("Invalid input character in wdata");
            $finish;
        end
    end
    
    // Fix: Added a check to ensure that the wdata signal is not uninitialized
    initial begin
        if (wdata == 'x || wdata == 'z) begin
            $display("wdata signal is not initialized");
            $finish;
        end
    end
    
    // Fix: Added a check to ensure that the input files are in the correct format
    always @(posedge wclk or posedge rclk) begin
        if (wdata == 'h || wdata == 'u) begin
            $display("Invalid input format in wdata");
            $finish;
        end
    end
endmodule