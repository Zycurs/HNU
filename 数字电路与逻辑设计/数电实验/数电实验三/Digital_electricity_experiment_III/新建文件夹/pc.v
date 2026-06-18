module pc (
    input  wire       clk,    // 时钟信号
    input  wire       ld_pc,  // 装载控制信号 (用于跳转)
    input  wire       in_pc,  // 自加1控制信号 (用于顺序执行)
    input  wire [7:0] a,      // 8位输入地址 (跳转目标地址)
    output reg  [7:0] c       // 8位输出 (当前指令地址)
);

    // 根据表8备注：PC 初始值为 00000000
    initial begin
        c = 8'b00000000;
    end

    // 逻辑功能描述
    // 触发条件：时钟下降沿 (negedge)
    always @(negedge clk) begin
        // 情况1：装载模式 (Jump)
        // 对应表8第二行：ld_pc=1 (通常此时 in_pc=0)
        if (ld_pc == 1'b1) begin
            c <= a;   // 将输入地址 a 装入 PC
        end
        // 情况2：自增模式 (Next Instruction)
        // 对应表8第一行：in_pc=1, ld_pc=0
        else if (in_pc == 1'b1) begin
            c <= c + 1'b1; // PC 自加 1
        end
        // 情况3：保持模式 (Hold)
        // 如果 ld_pc=0 且 in_pc=0，保持原值 (隐含逻辑)
    end

endmodule