class_name Format

const suffixes = ["m", "b", "t", "qa", "qi", "sx", "sp", "oc", "no", "dc"]

static func number(value: float) -> String:
	value = snappedf(value, 0.1)
	if value < 1000:
		if value == floor(value):
			return str(int(value))
		else:
			return "%.1f" % value
			
	if value < 1000000:
		return str(int(value))
		
	value = value / 1000000
	var i: int = 0
	while value >= 1000 and i < suffixes.size() - 1:
		value = value / 1000
		i += 1
	return "%.2f" % value + suffixes[i]
	
