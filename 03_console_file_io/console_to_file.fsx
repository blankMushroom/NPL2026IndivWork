open System
open System.IO
open System.Globalization

let writeInt32 (path: string) (value: int) =
    use stream = new FileStream(path, FileMode.Create, FileAccess.Write)
    use writer = new BinaryWriter(stream)
    writer.Write(value)

let readInt32 (path: string) =
    use stream = new FileStream(path, FileMode.Open, FileAccess.Read)
    use reader = new BinaryReader(stream)
    reader.ReadInt32()

[<EntryPoint>]
let main argv =
    if argv.Length <> 1 then
        eprintfn "Использование: program <путь_к_файлу>"
        1
    else
        let path = argv.[0]

        printf "Введите целое число: "
        let input = Console.ReadLine()

        match Int32.TryParse(input, NumberStyles.Integer, CultureInfo.InvariantCulture) with
        | false, _ ->
            eprintfn "Ошибка: введено некорректное целое число."
            1

        | true, number ->
            try
                writeInt32 path number

                let result = readInt32 path

                printfn "Число, прочитанное из файла: %d" result
                0

            with ex ->
                eprintfn "Ошибка при работе с файлом: %s" ex.Message
                1
