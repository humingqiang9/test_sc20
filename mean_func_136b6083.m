function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean value of the input data
% Input: data - a vector or array of numeric values
% Output: result - the mean value of the input data

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end