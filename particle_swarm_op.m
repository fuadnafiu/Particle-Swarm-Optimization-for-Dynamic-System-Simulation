clc;
clear all;
close all;
% Particle Swarm Optimization (PSO) for Time Constant Optimization (R,C)
% Define the desired time constant (tau)
desired_tau = 1;
% Objective function for PSO (fitness function)
objective_function = @(x) RC_timeConstant_fitness(x(1), x(2), desired_tau);
% PSO parameters
nvars = 2; % We are optimizing R and C
lb = [100, 1e-3]; % Lower bounds for R and C
ub = [10000, 1]; % Upper bounds for R and C
SwarmSize = 20; % Number of particles
MaxIterations = 50; % Max number of iterations
w = 0.5; % Inertia weight
c1 = 1.5; % Cognitive parameter
c2 = 1.5; % Social parameter
% Initialize particles (random positions and velocities)
positions = lb + (ub - lb) .* rand(SwarmSize, nvars); % Random positions
velocities = zeros(SwarmSize, nvars); % Initial velocities are zero
pbest = positions; % Best position of each particle
gbest = positions(1, :); % Global best position
% Fitness of each particle
pbest_score = arrayfun(@(i) objective_function(positions(i, :)), 1:SwarmSize);
[gbest_score, best_idx] = min(pbest_score); % Find global best
% PSO loop
for iter = 1:MaxIterations
for i = 1:SwarmSize %Update velocities and positions
% Update particle velocity
velocities(i, :) = w * velocities(i, :) + c1 * rand * (pbest(i, :) - positions(i, :)) + c2 * rand * (gbest -positions(i, :));
% Update particle position
positions(i, :) = positions(i, :) + velocities(i, :);

% Ensure particles stay within bounds
positions(i, :) = max(min(positions(i, :), ub), lb);
% Calculate fitness of the current position
fitness = objective_function(positions(i, :));
% Update personal best if necessary
if fitness < pbest_score(i)
pbest_score(i) = fitness;
pbest(i, :) = positions(i, :);
end
end
% Update global best
[current_best_score, best_idx] = min(pbest_score);
if current_best_score < gbest_score
gbest_score = current_best_score;
gbest = pbest(best_idx, :);
end
% Display progress
disp(['Iteration: ', num2str(iter), ' Best Fitness: ', ...
    num2str(gbest_score)]);
end
% Output the optimal filter parameters
R_opt = gbest(1);
C_opt = gbest(2);
disp(['Optimal R: ', num2str(R_opt)]);
disp(['Optimal C: ', num2str(C_opt)]);
disp(['Final fitness (error in time constant): ', num2str(gbest_score)]);


function error = RC_timeConstant_fitness(R, C, desired_tau)
% Calculate the damping factor for the given R, L, C values
tau = R * C;
% Debug print to monitor intermediate values
disp(['R: ', num2str(R),' C: ', num2str(C)]);
disp(['Calculated tau : ', num2str(tau)]);
% Calculate the error in damping factor
error = abs(tau - desired_tau); % Minimize this error
end
