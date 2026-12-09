s/@X@/d/g
s/@SX@/d/g
s/@IX@/d/g
s/@LX@/ld/g
s/@S@//g
s/@CONJG@//g
s/@TYPE@/real/g
s/@RTYPE@/real/g
s/@FKIND@/psb_dpk_/g
s/@XKIND@/dpk/g
s/@IXKIND@/psb_ipk_/g
s/@LXKIND@/psb_lpk_/g	
s/@RT@/d/g

s/@SIZET@/psb_sizeof_dp/g 

s/@XZERO@/dzero/g
s/@XONE@/done/g

s/@RZERO@/dzero/g
s/@RONE@/done/g

s/@DOT@/ddot/g
s/@NRM2@/dnrm2/g
s/@GER@/dger/g
s/@SCAL@/dscal/g
/^ *@INTS@ *$/,/^ *@INTE@ *$/d
/^ *@I2INTS@ *$/,/^ *@I2INTE@ *$/d
/^ *@LINTS@ *$/,/^ *@LINTE@ *$/d
/^ *@NOTINTS@ *$/d
/^ *@NOTINTE@ *$/d
/^ *@CPLXS@ *$/,/^ *@CPLXE@ *$/d
/^ *@NOTCPLXS@ *$/d
/^ *@NOTCPLXE@ *$/d
/^ *@REALS@ *$/d
/^ *@REALE@ *$/d
/^ *@DPKS@ *$/d
/^ *@DPKE@ *$/d
/^ *@SPKS@ *$/,/^ *@SPKE@ *$/d


s/@MPI_TYPE@/psb_mpi_r_dpk_/g
s/@RMPI_TYPE@/psb_mpi_r_dpk_/g
s/@PSB_TAG@/psb_double_tag/g
s/@PSB_SWAP_TAG@/psb_double_swap_tag/g	

s/@SPGPU_TYPE@/spgpu_type_double/g


s/@CTYPE@/Double/g
s/@FLAG_COMPLEX@//g
s/@FCKIND@/c_double/g
s/@FRCKIND@/c_double/g


s/@PSB_C_T@/PSB_C_D/g
s/@psb_c_t_t@/psb_c_d_t/g
s/@psb_rt_t@/psb_c_d_t/g
s/@psb_c_t@/psb_c_d/g
s/@tvector@/dvector/gi
s/@tspmat@/dspmat/gi