include std/sequence.e
include std/text.e

public function acronym(sequence s)
    sequence result = ""
    sequence upper_s = upper(s)
    integer previous_was_letter = 0

    for i = 1 to length(s) do
        atom chr = s[i]
        integer current_is_letter = (chr >= 'a' and chr <= 'z') or
                                   (chr >= 'A' and chr <= 'Z')

        if current_is_letter then
            if not previous_was_letter then
                result = append(result, upper_s[i])
            end if
            previous_was_letter = 1
        elsif chr != '\'' then
            previous_was_letter = 0
        end if
    end for

    return result
end function 