local ABBREVIATIONS = {
	"K",
	"M",
	"B",
	"T",
	"Q",
	"Qi",
	"Sx",
	"Sp",
	"Oc",
	"No",
	"Dc",
	"Ud",
	"Dd",
	"Td",
	"Qd",
	"Qid",
	"Sxd",
	"Spd",
	"Od",
	"Nd",
	"V",
}

local NumsFormating = {}

function NumsFormating.abbreviate(number: string | number): string
	local isMinus = number < 0
	number = math.abs(tonumber(number))
	if number < 1000 then
		return `{if isMinus then "-" else ""}{math.floor(number * 10) / 10}`
	end
	local index = math.floor(math.log10(number) / 3)
	local postfix = ABBREVIATIONS[index]
	if not postfix then
		return `{if isMinus then "-" else ""}~∞`
	end
	local forward = number / (1000 ^ index)
	if #tostring(forward) > 3 then
		forward = tostring(forward):sub(1, 4):gsub(`%.$`, "")
	end
	return `{if isMinus then "-" else ""}{forward}{postfix}`
end

function NumsFormating.toTime(seconds: number): string
	local hours = math.floor(seconds / 3600)
	local minutes = math.floor(seconds / 60)
	local remainingSeconds = seconds - ((hours * 3600) + (minutes * 60))

	if hours > 0 then
		return string.format("%02d:%02d:%02d", hours, minutes, remainingSeconds)
	else
		if minutes > 0 then
			return string.format("%02d:%02d", minutes, remainingSeconds)
		else
			return tostring(math.round(remainingSeconds))
		end
	end
end

return NumsFormating
