import core.thread : Thread;
import std.stdio : writeln;

shared(long)[4] partialSums;

long sumRange(int first, int last)
{
    long sum = 0;
    foreach (value; first .. last + 1)
        sum += value;
    return sum;
}

void main()
{
    auto workers = [
        new Thread(() { partialSums[0] = sumRange(1, 250); }),
        new Thread(() { partialSums[1] = sumRange(251, 500); }),
        new Thread(() { partialSums[2] = sumRange(501, 750); }),
        new Thread(() { partialSums[3] = sumRange(751, 1000); })
    ];

    foreach (worker; workers)
        worker.start();
    foreach (worker; workers)
        worker.join();

    long total = 0;
    foreach (part; partialSums)
        total += part;

    writeln("Sum from 1 to 1000 = ", total);
}
