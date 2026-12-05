# VerGL/utils/JsonParser
back to package **[utils](../utils.md)**

## **Method Overview:**
- **[JsonParser:getValue](#jsonparsergetvaluekey)**<br>
- **[JsonParser:new](#jsonparsernew)**<br>
- **[JsonParser:putNewValue](#jsonparserputnewvaluekeyvalue)**<br>
- **[JsonParser:putValue](#jsonparserputvaluekeyvalue)**<br>
- **[JsonParser:toJson](#jsonparsertojsoniscompactindents)**<br>

## JsonParser:new()

### Description:
creates a new JsonParser<br>

### Returns:
- **(JsonParser)** parser: an empty Json parser<br>


## JsonParser:putValue(key,value)

### Description:
puts a value into the JsonParser<br>

### Parameters:
- **(string)** key: the name under which you want to put the given value<br>
- **(any)** value: the value you want to have under the given key<br>

<p style=color:red;>
    <b>WARNINGS:</b><br>
    can override values if given the same key<br>
</p>

### See Also:
- **[JsonArray](JsonArray)**: a class to make arrays/tables more coordinated for the JsonParser<br>


## JsonParser:putNewValue(key,value)

### Description:
puts a value into the JsonParser if it doesn't exist yet<br>

### Parameters:
- **(string)** key: the name under which you want to put the given value<br>
- **(any)** value: the value you want to have under the given key<br>

### See Also:
- **[JsonArray](JsonArray)**: a class to make arrays/tables more coordinated for the JsonParser<br>


## JsonParser:getValue(key)

### Description:
retrieves the value under a given key from this JsonParser<br>

### Parameters:
- **(string)** key: the key whose value to look for<br>

### Returns:
- **(any)** value: the value under that key<br>


## JsonParser:toJson(isCompact,indents)

### Description:
turns this JsonParser's content into a string<br>

### Parameters:
- **(boolean)** isCompact: if `true` will compact the result into one line<br>
- **(number)** indents: the amount of tabs used for formatting (only used if not set to compact)<br>

### Returns:
- **(string)** jsonStr: the formatted json version of this JsonParser's content<br>

---
back to package **[utils](../utils.md)**