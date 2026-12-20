use std::thread;

fn sum_range(first: u64, last: u64) -> u64 {
    (first..=last).sum()
}

fn main() {
    let ranges = [(1, 250), (251, 500), (501, 750), (751, 1000)];
    let mut workers = Vec::new();

    for &(first, last) in ranges.iter() {
        workers.push(thread::spawn(move || sum_range(first, last)));
    }

    let total: u64 = workers
        .into_iter()
        .map(|worker| worker.join().expect("Worker thread failed"))
        .sum();

    println!("Sum from 1 to 1000 = {}", total);
}
