TOP=../../..
include $(TOP)/Make.inc

RANK1_SRC=psb_slyapunov_sample.F90 psb_dlyapunov_sample.F90 psb_clyapunov_sample.F90 psb_zlyapunov_sample.F90
BLOCK_SRC=$(RANK1_SRC:%lyapunov_sample.F90=%lyapunov_block_sample.F90)
SYLVESTER_SRC=$(RANK1_SRC:%lyapunov_sample.F90=%sylvester_sample.F90)
SYLVESTER_BLOCK_SRC=$(SYLVESTER_SRC:%sylvester_sample.F90=%sylvester_block_sample.F90)
FSRC=$(RANK1_SRC) $(BLOCK_SRC) $(SYLVESTER_SRC) $(SYLVESTER_BLOCK_SRC)

.PHONY: src cpy clean
src: $(FSRC)

cpy: src
	$(TOP)/cpy.sh $(TOP) $(TARGET)/test/krylov $(FSRC)

$(RANK1_SRC): psb_%lyapunov_sample.F90: Xlyapunov_sample.P90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(BLOCK_SRC): psb_%lyapunov_block_sample.F90: Xlyapunov_block_sample.P90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(SYLVESTER_SRC): psb_%sylvester_sample.F90: Xsylvester_sample.P90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(SYLVESTER_BLOCK_SRC): psb_%sylvester_block_sample.F90: Xsylvester_block_sample.P90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

clean:
	$(RM) $(FSRC)
