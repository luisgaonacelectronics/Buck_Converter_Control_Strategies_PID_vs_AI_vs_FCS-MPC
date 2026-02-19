clc; clear; close all;

%% ============================================================
% 1) DATOS DESDE SIMULINK
% e         -> error (V)          Nx1
% duty_pid -> duty del PID       Nx1   (0..1)
% ============================================================

N = length(e);

%% ============================================================
% 2) INTEGRADOR DEL ERROR (DISCRETO)
% ============================================================

e_int = zeros(N,1);
for k = 2:N
    e_int(k) = e_int(k-1) + e(k);
end

%% ============================================================
% 3) ENTRADAS A LA NN
% input = [ e(k), e(k-1), e_int(k) ]
% ============================================================

ek   = e(3:end);
ek1  = e(2:end-1);
eint = e_int(3:end);

input  = [ek, ek1, eint];
output = duty_pid(3:end);

%% ============================================================
% 4) FILTRAR DUTY FÍSICO
% ============================================================

idx = (output >= 0) & (output <= 1);
input_f  = input(idx,:);
output_f = output(idx);

fprintf('Datos usados: %d muestras\n', length(output_f));

%% ============================================================
% 5) FORMATO PARA LA RED
% ============================================================

I = input_f';        % 3 x N
T = output_f';       % 1 x N

%% ============================================================
% 6) NORMALIZACIÓN FÍSICA (CLAVE)
% ============================================================

e_max    = 5;        % V
eint_max = 50;       % limite integrador

I(1,:) = max(min(I(1,:)/e_max,    1), -1);
I(2,:) = max(min(I(2,:)/e_max,    1), -1);
I(3,:) = max(min(I(3,:)/eint_max, 1), -1);

% Duty -> [-1,1]
T = 2*(T - 0.5);

%% ============================================================
% 7) RED NEURONAL
% ============================================================

net = fitnet(5,'trainlm');

net.layers{1}.transferFcn = 'tansig';
net.layers{2}.transferFcn = 'tansig';

net.divideFcn = 'dividetrain';

net.trainParam.epochs   = 3000;
net.trainParam.goal     = 1e-6;
net.trainParam.min_grad = 1e-10;

net = init(net);

%% ============================================================
% 8) ENTRENAMIENTO
% ============================================================

[net, tr] = train(net, I, T);

%% ============================================================
% 9) VALIDACIÓN
% ============================================================

Y = net(I);

% volver a duty
Y_duty = 0.5*(Y + 1);

T_duty = 0.5*(T + 1);

fprintf('MSE final = %.3e\n', mse(T - Y));

figure;
plotregression(T, Y, 'NN vs PID');

figure;
plot(T_duty,'b'); hold on;
plot(Y_duty,'r--');
grid on;
legend('PID','NN');
title('Duty PID vs NN');

%% ============================================================
% 10) GUARDAR RED
% ============================================================

save('NN_Buck_Direct.mat','net','e_max','eint_max');

disp('Red entrenada correctamente');
