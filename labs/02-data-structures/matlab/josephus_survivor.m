function survivor = josephus_survivor(count, step)
% JOSEPHUS_SURVIVOR Return the 1-based survivor of the Josephus problem.
validateattributes(count, {'numeric'}, {'scalar', 'integer', 'positive'});
validateattributes(step, {'numeric'}, {'scalar', 'integer', 'positive'});
survivor = 0;
for size = 2:count
    survivor = mod(survivor + step, size);
end
survivor = survivor + 1;
end

