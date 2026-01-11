capture {
	reg y x
	predict e, res
	estat hettest
	
	***	Breusch-pagan types
	reg y x
	predict yhat, xb
	gen yhat2=yhat^2
	estat hettest yhat yhat2
	estat hettest yhat yhat2, iid
	estat hettest yhat yhat2, fstat 
	
	***	Lm test on auxiliary reg
	reg y x 
	gen e2=e^2
	reg e2 yhat yhat2
	display e(N)*e(r2)
	***	F test on auxiliary reg
	reg e2 yhat yhat2
	test yhat yhat2 
	di q*e(F) 

	***	Robust SE
	reg y x, vce(robust)
	***	Correct for underestimation
	display (_se[x]*100)/(n-k)
	
	*** GLS
	gen psi=1/sqrt(x)
	gen ys=y*psi
	gen xs=x*psi
	gen cs=1*psi
	reg ys xs cs, noconstant
	reg ys xs cs, noconstant, vce(robust)
	*** WLS for 02=02x
	gen w=1/x
	reg y x [aweight=w]
	reg y x [aw=w], vce(robust)
	*** FGLS for 02=02x
	reg y x
	predict yhat, xb
	predict yhat2=yhat^2
	predict e, res
	gen le2=log(e^2)
	reg le2 yhat yhat2
	predict le2_hat, xb
	gen s2=exp(le2_hat)
	gen w1=1/s2
	reg y x [aw=w1] 
	reg y x [aw=w1], vce(robust)
	}






