function vector = my_linespace(lower, upper, size)
    vector = zeros(1, size);
    vector(1) = lower;
    vector(size) = upper;

    pool = upper-lower;
    pool = pool/(size-1);
    for i=2:size-1
        vector(i) = round(vector(i-1)+pool);
    end
end

