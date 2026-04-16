module Test_Chay_Thang (
    input clk,          // Xung nhịp hệ thống 27MHz của Tang Nano 9K
    output stby,
    output ain1,
    output ain2,
    output pwma,
    output bin1,
    output bin2,
    output pwmb,
    input enc_l_c1,
    input enc_l_c2,
    input enc_r_c1,
    input enc_r_c2
);

    // 27MHz / 10kHz = 2700
    localparam MAX_COUNT = 2700;
    
    // 100% Duty Cycle (Boosted for hardware debugging)
    localparam DUTY_CYCLE = 2700;

    reg [11:0] counter = 0;
    reg pwm_sig = 0;

    // 1. Đánh thức mạch TB6612FNG
    assign stby = 1'b1;

    // 2. Đặt chiều quay tiến cho 2 động cơ
    assign ain1 = 1'b1;
    assign ain2 = 1'b0;
    
    assign bin1 = 1'b1;
    assign bin2 = 1'b0;

    // 3. Khối tạo xung PWM
    always @(posedge clk) begin
        if (counter < MAX_COUNT)
            counter <= counter + 1;
        else
            counter <= 0;

        if (counter < DUTY_CYCLE)
            pwm_sig <= 1'b1;
        else
            pwm_sig <= 1'b0;
    end

    // 4. Xuất xung PWM 
    assign pwma = pwm_sig;
    assign pwmb = pwm_sig;

endmodule
