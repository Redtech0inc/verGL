# VerGL/utils/JsonArray
back to package **[utils](../utils.md)**

## **Method Overview:**
- **[JsonArray:clear](#jsonarrayclear)**<br>
- **[JsonArray:new](#jsonarraynewtablelen)**<br>
- **[JsonArray:pop](#jsonarraypop)**<br>
- **[JsonArray:push](#jsonarraypushvalue)**<br>
- **[JsonArray:toJson](#jsonarraytojsoniscompactindents)**<br>

## JsonArray:new(table,len)

### Description:
creates a new JsonArray object<br>

### Parameters:
- **(table|nil)** table: values you want to be in the array, empty by default<br>
- **(number|nil)** len: the length of the array must be equal or greater than the length of the given table, `#table` by default<br>

### Returns:
- **(JsonArray)** array: a new JsonArray object with the given values already inside<br>

### See Also:
- **[JsonParser](JsonParser)**: a class to manage turning values into a valid json format<br>


## JsonArray:push(value)

### Description:
adds a value to the top of the array<br>

### Parameters:
- **(any)** value: the value you want to add<br>


## JsonArray:pop()

### Description:
retrieves the last value from the array and clears its position<br>

### Returns:
- **(any)** value: the top value in the array<br>


## JsonArray:clear()

### Description:
resets the array<br>


## JsonArray:toJson(isCompact,indents)

### Description:
turns this JsonArray's content into a formatted json string<br>

### Parameters:
- **(boolean)** isCompact: if `true` will compact the json string into 1 line<br>
- **(number)** indents: the amount of tabs used for formatting (only used if not set to compact)<br>

### Returns:
- **(string)** jsonStr: the formatted json version of this JsonArray's content<br>

### See Also:
- **[JsonParser](JsonParser)**: a class to manage turning values into a valid json format<br>

---
back to package **[utils](../utils.md)**