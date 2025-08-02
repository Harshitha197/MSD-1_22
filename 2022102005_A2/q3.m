lengths=input('Input the link lengths in the form [11:fixed l2:crank l3:coupler l4:rocker]: ');
sorted = sort(lengths);
disp(sorted);

if sorted(1)+sorted(4)< sorted(2)+sorted(3)
    disp('Grashof')
    if sorted(1)==lengths(2)
        disp('Crank-rocker')
    elseif sorted(1)==lengths(4)
        disp('Crank-rocker')
    elseif sorted(1)==lengths(3)
        disp('Double rocker')
    elseif sorted(1)==lengths(1)
        disp('Double crank')
    end
elseif sorted(1)+sorted(4)== sorted(2)+sorted(3)
    disp('Special grashof or parallelogram linkage')
else
    disp('Non grashof condition')
end