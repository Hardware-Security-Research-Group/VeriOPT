module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Fix: Ensure default value for shut_off_computer is set to prevent latches
    always @(*) begin
        shut_off_computer = 0; // Default value
        if (cpu_overheated) begin
            shut_off_computer = 1; // Set to 1 when CPU is overheated
        end
    end

    // Fix: Ensure default value for keep_driving is set to prevent latches
    always @(*) begin
        keep_driving = 0; // Default value
        if (~arrived) begin
            keep_driving = ~gas_tank_empty; // Set based on not arrived and gas_tank_empty
        end
    end

endmodule