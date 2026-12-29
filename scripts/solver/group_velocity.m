function c_g = group_velocity(Omega, Delta)
% Group velocity c_g = sqrt(1 - Delta^2)/|Delta'|, see (2.15).

c_g = sqrt(max(1 - Delta.^2, 0))./abs(gradient(Delta, Omega));

% No value inside the stop bands. The value 0 at their edges is kept.
stop = abs(Delta) > 1;
c_g(stop & [true, stop(1:end-1)] & [stop(2:end), true]) = NaN;
end
