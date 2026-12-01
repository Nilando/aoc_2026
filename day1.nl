// cat day1.txt | nilang day1.nl

ids = read.split('\n')
  .map(fn(line) { int(line.trim()); })
  .filter(fn(id) { id != null; });

id_occurences = {};

for id in ids {
  occurences = id_occurences[id];
  if occurences != null {
    id_occurences[id] = occurences + 1;
  } else {
    id_occurences[id] = 1;
  }
}

id_occurences = list(id_occurences)
  .sort(fn(a, b) { a[1] < b[1]; })
  .map(fn(kv_pair) { kv_pair[0]; });

part1 = 1;
part2 = 1;
for i in [0, 1, 2] {
  part1 = part1 * id_occurences[i];
  part2 = part2 * id_occurences[-(i + 1)];
}

print(part1);
print(part2);
