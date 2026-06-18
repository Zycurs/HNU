module ir (
    input  wire       clk,    // 时钟信号
    input  wire       ld_ir,  // 装载使能信号
    input  wire [7:0] a,      // 8位输入数据 (来自总线)
    output reg  [7:0] x       // 8位输出数据 (指令)
);

    // 根据表4备注：x 初始值为 00000000
    initial begin
        x = 8'b00000000;
    end

    // 逻辑功能描述
    // 触发条件：时钟下降沿 (negedge)
    always @(negedge clk) begin
        // 当装载使能信号有效时
        if (ld_ir == 1'b1) begin
            x <= a; // 将输入 a 写入寄存器 x
        end
        // 如果 ld_ir 为 0，寄存器保持原值 (隐含逻辑)
    end

endmodule