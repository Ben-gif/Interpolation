function matrix = create_zero_matrix(rows,columns)
    row = [];
    for i=1:columns
        row = [row 0];
    end

    matrix = row;

    for j=2:rows
        matrix = [matrix ; row];
    end
    
end

