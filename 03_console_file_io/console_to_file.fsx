open System
open System.IO

printf "Enter a line of text: "
let text = Console.ReadLine()
let outputPath = "output.txt"
File.WriteAllText(outputPath, text)
printfn "Text has been written to %s" (Path.GetFullPath(outputPath))
