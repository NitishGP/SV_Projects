vlog list.svh
vopt work.top +cover=fcbest -o test_full_coverage
vsim -coverage test_full_coverage +testcase=test_full_coverage_wr_rd -assertdebug
coverage save -onexit full_cov.ucdb
add wave -position insertpoint sim:/top/pif/*
#add wave -position insertpoint sim:/top/pif/*
run -all
