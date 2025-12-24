// Code your design here
// WR_EN_CP : coverpoint wr_en{
// 			bins WRITE={1'b1};
// 			ignore_bins NO_WR = {1'b0};
// 		}
// 		RD_EN_CP : coverpoint rd_en{
// 			bins READ={1'b1};
// 			ignore_bins NO_RD = {1'b0};
// 		}
// 		FULL_CP : coverpoint full{
// 			bins FULL={1'b1};
// 			ignore_bins NOT_FULL={1'b0};
// 		}
// 		EMPTY_CP : coverpoint empty{
// 			bins EMPTY={1'b1};
// 			ignore_bins NOT_EMPTY={1'b0};
// 		}
// 		OVERFLOW_CP: coverpoint overflow{
// 			bins OVERFLOW={1'b1};
// 			ignore_bins NOT_OVERFLOW={1'b0};
// 		}
// 		UNDERFLOW_CP : coverpoint underflow{
// 			bins UNDERFLOW={1'b1};
// 			ignore_bins NOT_UNDERFLOW={1'b0};
// 		}
// 		WDATA_CP : coverpoint wdata;
// 		RDATA_CP : coverpoint rdata;

// 		WDATA_WR_EN_CCP : cross WDATA_CP,WR_EN_CP;
// 		RDATA_RD_EN_CCP : cross RDATA_CP,RD_EN_CP