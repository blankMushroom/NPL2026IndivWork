use std::env;
use std::fs;
use std::process;
use std::sync::Arc;
use std::thread;

fn main() {
    let path = env::args().nth(1).unwrap_or_else(|| {
        eprintln!("Использование: program <путь_к_файлу>");
        process::exit(1);
    });
    
    let text = match fs::read_to_string(&path) {
        Ok(text) => Arc::new(text),
        Err(err) => {
            eprintln!("Ошибка чтения файла: {}", err);
            process::exit(1);
        }
    };

    let text_for_letters = Arc::clone(&text);
    let letters_thread = thread::spawn(move || {
        text_for_letters
            .chars()
            .filter(|c| c.is_alphabetic())
            .count()
    });

    let text_for_words = Arc::clone(&text);
    let words_thread = thread::spawn(move || {
        text_for_words.split_whitespace().count()
    });

    let text_for_lines = Arc::clone(&text);
    let lines_thread = thread::spawn(move || {
        text_for_lines.lines().count()
    });

    let letters = letters_thread.join().expect("Ошибка потока подсчёта букв");
    let words = words_thread.join().expect("Ошибка потока подсчёта слов");
    let lines = lines_thread.join().expect("Ошибка потока подсчёта строк");

    println!("Количество букв: {}", letters);
    println!("Количество слов: {}", words);
    println!("Количество строк: {}", lines);
}
