if ($^O eq 'MSWin32') {
    $ENV{'PATH'} = join ';',
        grep { !m{[\\/]git-(?:bash|cmd)\.exe[\\/]?$}i }
        split /;/, $ENV{'PATH'};
}
# Glossaries / list of abbreviations
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
add_cus_dep('syc', 'syb', 0, 'makeglossaries');
sub makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    my @args = ($base_name);
    unshift @args, '-d', $path if $path ne '' && $path ne './';
    return system('makeglossaries', @args);
}
push @generated_exts, 'glo', 'gls', 'glg', 'acn', 'acr', 'alg', 'sya', 'syb', 'syc', 'ist';
