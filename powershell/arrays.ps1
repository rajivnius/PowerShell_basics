# # arrays and hashtables in powershell
# Write-Host = "arrays in powershell"
# $products = @("shampoo","cap","saop")
# # add new array 
# $products += "shoes"

# $products[0]
# $products[1]
# $products[2]
# $products[3]

# #same output but work diffrently
# $products.Count 
# $products.Length 

## hash tables in powershell 
Write-Host "hash tables in powershell"
$product = @{
    name = "allah ji"
    age = "don't know"
    class = "human hacking"
    bestsubject = "beef"
}
$product.name
$product.age
$product.class
$product.bestsubject

#ye ek new array create karega phir  out put dega ??
# $product.Remove("bestSubject") | Out-Null
# $product