module frame_generator (
    input wire clock_wizard_100MHz,
    input wire system_reset_n,

    output wire [5:0] mipi_video_if_mipi_vid_di, // 6'h2A
    output wire mipi_video_if_mipi_vid_enable,  // enable
    output wire [15:0] mipi_video_if_mipi_vid_framenum,  // frame number
    output wire mipi_video_if_mipi_vid_hsync, // horizontal sync
    output wire [15:0] mipi_video_if_mipi_vid_linenum, // line number
    output wire [31:0] mipi_video_if_mipi_vid_pixel,  // pixel data
    output wire [1:0] mipi_video_if_mipi_vid_vc,  // virtual channel
    output wire mipi_video_if_mipi_vid_vsync,  // vertical sync
    output wire [15:0] mipi_video_if_mipi_vid_wc // word count
);


localparam CYCLE_PER_LINE = 'd2000;
localparam HORIZONTAL_BLANK = 'd777;
localparam HORIZONTAL_BLANK_FRONT = 'd50;
localparam POSITION_START_TRANSFER_PIXEL_DATA = 'd1144;
localparam CYCLE_FOR_DATA_TRANSFERING = 'd487;
localparam NUMBER_OF_LINES = 'd599;
localparam NUMBER_OF_VALID_LINES = 'd561;


wire enable;
wire enable_before;
reg [15:0] frame_number;
reg horizontal_sync;
reg [15:0] line_number;
reg [31:0] pixel_data;
reg vertical_sync;

reg [7:0] pixel_data_generated;
reg [11:0] number_elements_per_line;

reg vertical_sync_latch;


assign mipi_video_if_mipi_vid_di = 6'h2A;
assign mipi_video_if_mipi_vid_enable = enable;
assign mipi_video_if_mipi_vid_framenum = frame_number;
assign mipi_video_if_mipi_vid_hsync = horizontal_sync;
assign mipi_video_if_mipi_vid_linenum = line_number;
assign mipi_video_if_mipi_vid_pixel = pixel_data;
assign mipi_video_if_mipi_vid_vc = 2'd0;
assign mipi_video_if_mipi_vid_vsync = vertical_sync;
assign mipi_video_if_mipi_vid_wc = enable ? 16'd0 : 16'bz;

assign enable = (number_elements_per_line <= CYCLE_FOR_DATA_TRANSFERING + POSITION_START_TRANSFER_PIXEL_DATA 
            && number_elements_per_line >= POSITION_START_TRANSFER_PIXEL_DATA 
            && line_number <= NUMBER_OF_VALID_LINES) ? 1'b1 : 1'b0;

assign enable_before = (number_elements_per_line <= CYCLE_FOR_DATA_TRANSFERING + POSITION_START_TRANSFER_PIXEL_DATA - 1
            && number_elements_per_line >= POSITION_START_TRANSFER_PIXEL_DATA - 2
            && line_number <= NUMBER_OF_VALID_LINES) ? 1'b1 : 1'b0;


always @(posedge clock_wizard_100MHz or negedge system_reset_n) begin
    if (system_reset_n == 1'b0) begin
        number_elements_per_line <= 12'd0;
    end
    else begin
        if (number_elements_per_line == CYCLE_PER_LINE + HORIZONTAL_BLANK) begin
            number_elements_per_line <= 12'd0;
        end
        else begin
            number_elements_per_line <= number_elements_per_line + 1;
        end
    end
end


always @(posedge clock_wizard_100MHz or negedge system_reset_n) begin
    if (system_reset_n == 1'b0) begin
        frame_number <= 16'd0;
        horizontal_sync <= 1'b0;
        line_number <= 16'd0;
        pixel_data <= 32'd0;
        vertical_sync <= 1'b0;
        pixel_data_generated <= 8'd0;
    end
    else begin
        // if (number_elements_per_line <= CYCLE_FOR_DATA_TRANSFERING + POSITION_START_TRANSFER_PIXEL_DATA 
        //     && number_elements_per_line >= POSITION_START_TRANSFER_PIXEL_DATA 
        //     && line_number <= NUMBER_OF_VALID_LINES) begin
        //     enable <= 1'b1;
        // end
        // else begin
        //     enable <= 1'b0;
        // end

        if (vertical_sync == 1'b1) begin
            frame_number <= frame_number + 1;
        end
        
        if (number_elements_per_line >= HORIZONTAL_BLANK_FRONT && number_elements_per_line <= CYCLE_PER_LINE) begin
            horizontal_sync <= 1'b1;
        end
        else begin
            horizontal_sync <= 1'b0;
        end

        if (number_elements_per_line == 12'd0) begin
            line_number <= line_number + 1;
        end
        else if (line_number == NUMBER_OF_LINES && number_elements_per_line == CYCLE_PER_LINE + HORIZONTAL_BLANK) begin
            line_number <= 16'd0;
        end

        if (enable_before == 1'b1) begin
            pixel_data <= {pixel_data_generated, pixel_data_generated, pixel_data_generated, pixel_data_generated};
        end
        else begin
            pixel_data <= 32'd0;
        end

        if (number_elements_per_line == 12'd0 && (line_number == 16'd0)) begin
            vertical_sync <= 1'b1;
        end
        else begin
            vertical_sync <= 1'b0;
        end

        if (enable_before == 1'b1) begin
            pixel_data_generated <= pixel_data_generated + 1;
        end
    end
end

endmodule
