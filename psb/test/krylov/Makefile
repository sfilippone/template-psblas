TOP=../../..
include $(TOP)/Make.inc

FSRC=psb_slyapunov_sample.f90 psb_dlyapunov_sample.f90 psb_clyapunov_sample.f90 psb_zlyapunov_sample.f90

.PHONY: src cpy clean
src: $(FSRC)

cpy: src
	$(TOP)/cpy.sh $(TOP) $(TARGET)/test/krylov $(FSRC)

$(FSRC): psb_%lyapunov_sample.f90: Xlyapunov_sample.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

clean:
	$(RM) $(FSRC)
