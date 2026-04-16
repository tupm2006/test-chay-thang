library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Test_Chay_Thang is
    Port (
        clk      : in  STD_LOGIC; -- Xung nhịp hệ thống 27MHz của Tang Nano 9K
        
        -- Các chân điều khiển Mạch TB6612FNG
        stby     : out STD_LOGIC;
        ain1     : out STD_LOGIC;
        ain2     : out STD_LOGIC;
        pwma     : out STD_LOGIC;
        
        bin1     : out STD_LOGIC;
        bin2     : out STD_LOGIC;
        pwmb     : out STD_LOGIC;
        
        -- Các chân Encoder
        enc_l_c1 : in  STD_LOGIC; -- Chân 39
        enc_l_c2 : in  STD_LOGIC; -- Chân 25
        enc_r_c1 : in  STD_LOGIC; -- Chân 26
        enc_r_c2 : in  STD_LOGIC  -- Chân 27
    );
end Test_Chay_Thang;

architecture Behavioral of Test_Chay_Thang is

    -- 27MHz / 10kHz = 2700
    constant MAX_COUNT : integer := 2700;
    
    -- 50% Duty Cycle 
    constant DUTY_CYCLE : integer := 1350; 
    
    signal counter : integer range 0 to MAX_COUNT := 0;
    signal pwm_sig : std_logic := '0';

begin

    -- 1. Đánh thức mạch TB6612FNG
    stby <= '1'; 

    -- 2. Đặt chiều quay tiến cho 2 động cơ
    ain1 <= '1'; 
    ain2 <= '0'; 
    
    bin1 <= '1'; 
    bin2 <= '0'; 

    -- 3. Khối tạo xung PWM
    process(clk)
    begin
        if rising_edge(clk) then
            if counter < MAX_COUNT then
                counter <= counter + 1;
            else
                counter <= 0;
            end if;
            
            if counter < DUTY_CYCLE then
                pwm_sig <= '1';
            else
                pwm_sig <= '0';
            end if;
        end if;
    end process;

    -- 4. Xuất xung PWM 
    pwma <= pwm_sig;
    pwmb <= pwm_sig;

end Behavioral;
