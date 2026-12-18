TOP=../../..
include $(TOP)/Make.inc

KRYLOV_SRC=psb_skrylov_impl.f90 psb_dkrylov_impl.f90 psb_ckrylov_impl.f90 psb_zkrylov_impl.f90
MEX_SRC=$(KRYLOV_SRC:%krylov_impl.f90=%mex_impl.f90)
FSRC=$(KRYLOV_SRC) $(MEX_SRC)

.PHONY: src cpy clean
src: $(FSRC)

cpy: src
	$(TOP)/cpy.sh $(TOP) $(TARGET)/krylov/impl $(FSRC)

$(KRYLOV_SRC): psb_%krylov_impl.f90: Xkrylov_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(MEX_SRC): psb_%mex_impl.f90: Xmex_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

clean:
	$(RM) $(FSRC)
