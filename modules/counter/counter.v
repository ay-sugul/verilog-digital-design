module counter (
    input clk,
    input reset,        // Synchronous active-high reset
    output [3:0] q);

    reg [3:0] count_r;
    assign q=count_r;
    always @(posedge clk)begin 
        if(reset)begin 
            count_r<=0;
        end
        else begin 
            if(count_r==9) begin 
                count_r<=0;
            end
            else begin 
                count_r<=count_r+1;
            end
        end
    end
endmodule