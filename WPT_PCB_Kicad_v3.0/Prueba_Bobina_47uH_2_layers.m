% pcb_spiral_R_skin
% ---
% Calcula:
%   - Longitud total del trazo
%   - Resistencia DC
%   - Resistencia AC incluyendo skin effect
%
% ENTRADAS:
   w     = 0.115 % ancho de pista (cm)
   s     = 0.0254% separación entre pistas (cm)
   Dout  = 7 % diámetro exterior (cm)
   N     = 20 % número de vueltas
   cu_oz = 1 % peso del cobre (oz) -> 1, 2 o 3
   f     = 130000 % frecuencia (Hz)
%
% SALIDAS:
   L_total_m = 0 % longitud total (m)
   Rdc       = 0 % resistencia DC (ohm)
   Rac       = 0 % resistencia AC (ohm) con efecto skin
%
% Ejemplo:
%   [L, Rdc, Rac] = pcb_spiral_R_skin(0.19, 0.0254, 7, 11, 1, 130e3)

    %% Parámetros materiales
    rho = 1.68e-6;     % ohm·cm (cobre a 20°C)
    mu0 = 4*pi*1e-7;   % H/m

    % Espesor según oz (micras)
    thickness_um = cu_oz * 35;
    t_cm = thickness_um * 1e-4;   % cm

    %% Geometría
    R0 = Dout/2;            % cm
    r0 = R0 - w/2;          % cm
    p  = w + s;             % cm

    % radio última vuelta
    r_in = r0 - (N-1)*p;

    % suma de radios
    r_sum = N*(r0 + r_in)/2;

    % longitud total
    L_total_cm = 2*2*pi*r_sum;
    L_total_m  = L_total_cm / 100;

    % área transversal
    A = w * t_cm;   % cm^2

    %% Resistencia DC
    Rdc = rho * (L_total_cm / A);

    %% Skin depth (profundidad de penetración)
    % en metros
    sigma = 1/rho * 1e2;    % convertir Ω·cm → Ω·m
    delta = sqrt(1/(pi*f*mu0*sigma));   % m

    % Geometría para evaluar skin
    w_m = w / 100;        % cm → m
    t_m = t_cm / 100;     % cm → m

    % Sección efectiva según skin (caso t > δ)
    if t_m >= 2*delta
        % Aproximación: corriente se desplaza a superficie (rectangular)
        A_eff = w_m * (2*delta);
    else
        % No alcanza espesor suficiente: usar sección real
        A_eff = w_m * t_m;
    end

    % Resistencia AC
    Rac = 1 / (sigma * A_eff) * L_total_m;

    %% Factor de calidad Q tiene que ser mayor o igual a 10
    %se necesita la frecuencia de resonancia, la inductancia de la bobina y
    %la resistencia serie de nuestra rama inductora
    L=47.0159e-6; % (H)
    Q=(2*pi()*f*L)/Rac;
    R_eq=Q^2*Rac;

    %% Mostrar resultados
    fprintf("Longitud total: %.4f m\n", L_total_m);
    fprintf("Resistencia DC: %.4f ohm\n", Rdc);
    fprintf("Resistencia AC (skin, %.2fkHz): %.4f ohm\n", f/1e3, Rac);
    fprintf("Factor de calidad: %.4f \n", Q);
    fprintf("Resistencia equivalente en paralelo a la bobina: %.4f", R_eq);