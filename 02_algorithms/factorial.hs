factorial :: Integer -> Integer
factorial n
    | n < 0     = error "The number must be non-negative."
    | n <= 1    = 1
    | otherwise = n * factorial (n - 1)

main :: IO ()
main = do
    line <- getLine
    case reads line of
        [(n, "")] | n >= (0 :: Integer) && n <= 1000 ->
            putStrLn (show n ++ "! = " ++ show (factorial n))
        _ -> putStrLn "Invalid input. Enter an integer from 0 to 1000."
