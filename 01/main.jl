const DIAL_START = 50

function read_rotation_input_file(file::AbstractString)
    rotations = Int[]

    for line in eachline(file)
        if startswith(line, 'L')
            sign = -1
        elseif startswith(line, 'R')
            sign = +1
        else
            return false
        end
        rotation_value = sign * parse(Int, line[2:end])
        push!(rotations, rotation_value)
    end

    return rotations
end

"""
    count_dial_crossing_zero(start::Int, rotation::Int)

Count the number of times that zero is being passed when rotating the dial ∈ [0, 99] from `start` by `rotation`.

count = ⌊b/100⌋     - ⌊a/100⌋,     rotation > 0
count = ⌊(a-1)/100⌋ - ⌊(b-1)/100⌋, rotation < 0
count = 0,                         rotation = 0
"""
function count_dial_crossing_zero(start::Int, rotation::Int)
    finish = start + rotation

    if rotation > 0
        # ⌊start / 100⌋ = 0, ∀ 0 ≤ start < 100
        return fld(finish, 100) - fld(start, 100)
    elseif rotation < 0
        # ⌊start / 100⌋ =
        # =  0, a > 0
        # = -1, a = 0
        return fld(start - 1, 100) - fld(finish - 1, 100)
    else
        return 0
    end
end

function main()
    current_dial = DIAL_START
    rotations = read_rotation_input_file(first(ARGS))
    zeros_after_rotation  = 0 # Part I
    zeros_during_rotation = 0 # Part II

    for rotation in rotations
        # Part II - count ALL zeros while dialing
        zeros_during_rotation += count_dial_crossing_zero(current_dial, rotation)

        # Update dial
        current_dial = mod(current_dial + rotation, 100)

        # Part I - only count zeros that landed on a zero AFTER dialing
        if current_dial == 0
            zeros_after_rotation += 1
        end
    end

    return "Part I : $(zeros_after_rotation)\n\
            Part II: $(zeros_during_rotation)"
end

println(main())
# Solution:
# Part I:  1195
# Part II: 6770

