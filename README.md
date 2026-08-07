# About
A collection of utility programs and procedures for Delphi. These utility programs were aimed at utilities required for my school projects.

# Includes
- **Nson**: A class for reading simplified Json type formatted files

# Nson
## Methods:
|Method|Description|
|------|-----------|
|`LoadFromFile`|Imports data from a text file using the NSON format.|
|`SaveToFile`|Exports the data to a text file with the NSON format|
|`GetValue`|Returns the string value of the item with a given key.|
|`AddItem`|Adds a new item to the data with a provided key and value.|

## NSON File Format
Single level file thus no nested data structures are allowed. Each line is a seperate item. Each item consists of a key and a value. Any line starting with a "#" is ignored (comments). File format is as follows:
```
(textfile.nson)

#Key:Value  
Name:John  
Age:21  
Date of birth: 2000/04/02  
```
