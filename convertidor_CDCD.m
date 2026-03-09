function der_x = convertidor_CDCD(t, x)

    L = 2e-3;        
    R = 10;      
    C = 10e-6;   
    U_in = 32;  
    f = 100000;
    D = 0.4;
    
    T = 1 / f;
    if mod(t, T) < (D * T)
        d = 1;
    else
        d = 0;
    end

    der_x = zeros(2,1);
    
    der_x(1) = -(1/L)*x(2) + (U_in/L)*d;
    der_x(2) = (1/C)*x(1) - (1/(R*C))*x(2);
end