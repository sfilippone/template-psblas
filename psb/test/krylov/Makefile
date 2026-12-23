TOP=../../..
include $(TOP)/Make.inc

RANK1_SRC=psb_slyapunov_sample.f90 psb_dlyapunov_sample.f90 psb_clyapunov_sample.f90 psb_zlyapunov_sample.f90
BLOCK_SRC=$(RANK1_SRC:%lyapunov_sample.f90=%lyapunov_block_sample.f90)
FSRC=$(RANK1_SRC) $(BLOCK_SRC)

.PHONY: src cpy clean
src: $(FSRC)

cpy: src
	$(TOP)/cpy.sh $(TOP) $(TARGET)/test/krylov $(FSRC)

$(RANK1_SRC): psb_%lyapunov_sample.f90: Xlyapunov_sample.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(BLOCK_SRC): psb_%lyapunov_block_sample.f90: Xlyapunov_block_sample.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

clean:
	$(RM) $(FSRC)
