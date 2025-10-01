# Ask for the file name
print "Enter the path to the text file: ";
my $file = <STDIN>;
chomp $file;  # Remove newline character from input

# Open the file for reading
open(my $fh, '<', $file) or die "Could not open file '$file' $!";

my $line_count = 0;
my $word_count = 0;
my %word_freq;

# Read the file line by line
while (my $line = <$fh>) {
    $line_count++;
    
    # Split the line into words
    my @words = split(/\s+/, $line);
    $word_count += scalar @words;
    
    # Update the word frequency hash
    foreach my $word (@words) {
        $word = lc($word);  # Convert to lowercase to count 'Word' and 'word' the same
        $word_freq{$word}++;
    }
}

# Close the file
close($fh);

# Find the most frequent word
my $most_frequent_word = (sort { $word_freq{$b} <=> $word_freq{$a} } keys %word_freq)[0];

# Print the analysis
print "Total lines: $line_count\n";
print "Total words: $word_count\n";
print "Most frequent word: '$most_frequent_word' appears $word_freq{$most_frequent_word} times\n";
