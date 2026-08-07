# About
A collection of utility programs and procedures for Delphi. These utility programs were aimed at utilities required for my school projects.

# Includes
- **TNson**: A class for reading simplified Json type formatted files

# Nson
## TNson Methods:
|Method|Description|
|------|-----------|
|`LoadFromFile`|Imports data from a text file using the NSON format. Returns false if the file doen not exsist.|
|`SaveToFile`|Exports the data to a text file with the NSON format|
|`GetValue`|Returns the string value of the item with a given key.|
|`SetValue`|Sets the value for the spesiefied key to the spesefied value. If the key is not yet inside the data the key will be added|
|`KeyInData`|Returns true if the given key matched a key the data.|
|`PrintData`|Outputs the data in the NSON format to the terminal.|

## NSON File Format
Single level file thus no nested data structures are allowed. Each line is a seperate item. Each item consists of a key and a value. Any line starting with a "#" is ignored (comments). File format is as follows:
```
(textfile.nson)

#Key:Value  
Name:John  
Age:21  
Date of birth: 2000/04/02  
```
