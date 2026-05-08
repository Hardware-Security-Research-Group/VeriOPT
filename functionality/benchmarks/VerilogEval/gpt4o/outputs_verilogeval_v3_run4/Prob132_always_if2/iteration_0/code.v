module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 2: Initialize Output Registers
    initial begin
        shut_off_computer = 0;  // Default value for shut_off_computer
        keep_driving = 0;       // Default value for keep_driving
    end

    // Step 3a: Implement the Combinational Logic for shut_off_computer
    always @(*) begin
        if (cpu_overheated)
            shut_off_computer = 1;  // Set shut_off_computer to 1 if cpu_overheated is true
        else
            shut_off_computer = 0;  // Default value when cpu_overheated is false
    end

    // Step 3b: Implement the Combinational Logic for keep_driving
    always @(*) begin
        if (~arrived)
            keep_driving = ~gas_tank_empty;  // Set keep_driving based on gas_tank_empty if not arrived
        else
            keep_driving = 0;  // Default value when arrived is true
    end

endmodule