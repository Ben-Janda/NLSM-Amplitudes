*
* This program computes the alpha' expansion of disk integrals
* using the method described in 1609.07078. The procedures that
* do all the work are in the file BGap.h
*
        Format 250;
        Off statistics;

        #include- BGap/BGap.h

* left/right are the integration domain/integrand
* modify accordingly
        L [Z(1234|1234)] = Zint(1,2,3,4,[p],1,2,3,4);
        L [Z(1234|1243)] = Zint(1,2,3,4,[p],1,2,4,3);
        L [Z(1234|1423)] = Zint(1,2,3,4,[p],1,4,2,3);
        L [Z(1234|1432)] = Zint(1,2,3,4,[p],1,4,3,2);
        L [Z(1234|1342)] = Zint(1,2,3,4,[p],1,3,4,2);
        L [Z(1234|1324)] = Zint(1,2,3,4,[p],1,3,2,4);

* the number here is the alpha' order (allowed range 1,...,7)
* If you want the field theory limit, set it to 1
        #call BGexpand(2)

        bracket zeta2,zeta3,zeta5,zeta7;
        print +s -f;
	.end
