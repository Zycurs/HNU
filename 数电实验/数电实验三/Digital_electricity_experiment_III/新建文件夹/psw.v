module psw (
    input  wire clk,    // 时钟信号
    input  wire g_en,   // 使能信号
    input  wire g,      // 1位输入 (标志位输入)
    output reg  gf      // 1位输出 (标志位寄存)
);

    // 根据表6备注：gf 初始值为 0
    initial begin
        gf = 1'b0;
    end

    // 逻辑功能描述
    // 触发条件：时钟下降沿 (negedge)
    always @(negedge clk) begin
        // 当使能信号有效时
        if (g_en == 1'b1) begin
            gf <= g; // 将输入 g 存入寄存器 gf
        end
        // 如果 g_en 为 0，保持原值 (隐含逻辑)
    end

endmodule