# CONTINUIDADE: confere se uma tela continua de onde a outra parou.
# Uso (Git Bash): perl tools/robo/continuidade.pl [pasta do projeto]
#   ERRO  = quebrou a continuidade (caminho, trilha, cerca ou mato que muda ao trocar de tela, ou porta/saída sem volta)
#   PONTA = caminho que sai pela borda pra uma tela que ainda não existe. Quando ela existir, tem que começar ali.
use strict; use warnings;
my $P = shift // do { (my $d = $0) =~ s{[^/\\]+$}{}; "${d}../../gardensecrets" };
my $T = 12; my ($W, $H) = (240, 120);
my %nome = (obj_trail => 'trilha', obj_path => 'pedrinhas', obj_fence => 'cerca', obj_bush => 'mato', obj_bush_hard => 'mato');
my @lado = ('direita', 'cima', 'esquerda', 'baixo'); my @dx = (1, 0, -1, 0); my @dy = (0, -1, 0, 1);
my (%tile, %exit, %door, %indoor); my $erros = 0; my $certos = 0; my @pontas;
sub erro { print "ERRO  $_[0]\n"; $erros++ }

for my $f (glob "\"$P\"/rooms/rm_*/rm_*.yy") {
	my ($r) = $f =~ m{/(rm_\w+)\.yy$}; open my $h, '<', $f or die "$f: $!"; my $t = do { local $/; <$h> }; $tile{$r} = {};
	while ($t =~ /"\$GMRInstance":"","%Name":"(\w+)"(.*?)"scaleX":([\d.-]+),"scaleY":([\d.-]+),"x":([\d.-]+),"y":([\d.-]+)/sg) {
		my ($n, $b, $sx, $sy, $x, $y) = ($1, $2, $3, $4, $5 + 0, $6 + 0); my ($o) = $b =~ /"objectId":\{"name":"(\w+)"/;
		my ($to) = $b =~ /"resource":\{"name":"(rm_\w+)"/;
		$indoor{$r} = 1 if $o eq 'obj_floor';
		push @{ $tile{$r}{"$x,$y"} }, $nome{$o} if $nome{$o};
		push @{ $door{$r} }, { x => $x, y => $y, to => $to } if $o eq 'obj_door';
		push @{ $exit{$r} }, { x => $x, y => $y, w => $T * $sx, h => $T * $sy, to => $to } if $o eq 'obj_exit';
	}
}
sub tem { my ($r, $x, $y) = @_; my %s = map { $_ => 1 } @{ $tile{$r}{"$x,$y"} // [] }; join('+', sort keys %s) || 'nada' }

# A saída deste bloquinho pra este lado (mesma regra do exit_at do jogo)
sub saida { my ($r, $x, $y, $d) = @_; my $side = ($d == 0 || $d == 2);
	for my $e (@{ $exit{$r} // [] }) {
		next if $e->{w} != $e->{h} && $side != ($e->{h} > $e->{w});
		return $e->{to} if $x >= $e->{x} && $x < $e->{x} + $e->{w} && $y >= $e->{y} && $y < $e->{y} + $e->{h};
	} undef }
sub borda { my $d = shift; $d == 0 ? map { [$W - $T, $_ * $T] } 0 .. 9 : $d == 2 ? map { [0, $_ * $T] } 0 .. 9 : $d == 1 ? map { [$_ * $T, 0] } 0 .. 19 : map { [$_ * $T, $H - $T] } 0 .. 19 }

for my $r (sort keys %tile) {
	# 1. Bordas: o que está na beirada tem que continuar igual do outro lado
	for my $d (0 .. 3) { for my $b (borda($d)) {
		my ($x, $y) = @$b; my $to = saida($r, $x, $y, $d);
		if ($to) {
			if (!$tile{$to}) { erro("$r: a saída em $x,$y leva pra $to, que não existe"); next }
			my ($x2, $y2) = $d == 0 ? (0, $y) : $d == 2 ? ($W - $T, $y) : $d == 1 ? ($x, $H - $T) : ($x, 0);
			if ((saida($to, $x2, $y2, ($d + 2) % 4) // '') ne $r) { erro("$r sai por $lado[$d] em $x,$y pra $to, mas de lá não dá pra voltar por $x2,$y2") }
			my ($a, $c) = (tem($r, $x, $y), tem($to, $x2, $y2));
			if ($a ne $c) { erro("$r $x,$y tem $a, e do outro lado $to $x2,$y2 tem $c") if $d < 2 || (saida($to, $x2, $y2, ($d + 2) % 4) // '') ne $r } else { $certos++ }
		} elsif (!$indoor{$r}) {
			# 2. Caminho que aponta pra fora, mas a tela de lá ainda não existe
			for my $k ('trilha', 'pedrinhas') {
				next unless tem($r, $x, $y) =~ /$k/; my ($lx, $ly) = ($d % 2) ? ($T, 0) : (0, $T);
				next if tem($r, $x + $lx, $y + $ly) =~ /$k/ || tem($r, $x - $lx, $y - $ly) =~ /$k/; # corre junto da borda
				my $vem = 0; for my $n (1 .. 2) { for my $s (-1 .. 1) { $vem = 1 if tem($r, $x - $dx[$d] * $n * $T + $s * $lx, $y - $dy[$d] * $n * $T + $s * $ly) =~ /$k/ } }
				next unless $vem; my ($x2, $y2) = $d == 0 ? (0, $y) : $d == 2 ? ($W - $T, $y) : $d == 1 ? ($x, $H - $T) : ($x, 0);
				push @pontas, "$k de $r sai por $lado[$d] em $x,$y: a próxima tela tem que começar com $k em $x2,$y2";
			}
		}
	} }
	# 3. Portas: têm volta, e o que se vê por dentro é o que tem lá fora
	for my $p (@{ $door{$r} // [] }) {
		my $to = $p->{to}; if (!$to || !$tile{$to}) { erro("$r: porta em $p->{x},$p->{y} sem destino"); next }
		my ($q) = grep { ($_->{to} // '') eq $r } @{ $door{$to} // [] }; if (!$q) { erro("$r: a porta pra $to não tem volta"); next }
		next unless $indoor{$r}; my $s = $p->{y} < $H / 2 ? -$T : $T;
		my ($a, $c) = (tem($r, $p->{x}, $p->{y} + $s), tem($to, $q->{x}, $q->{y} + $s));
		if ($a ne $c) { erro("porta de $r pra $to: por dentro se vê $a do lado de fora, mas lá tem $c") } else { $certos++ }
	}
}
print "PONTA $_\n" for @pontas;
print "continuidade: $certos passagens conferidas, $erros erro(s), " . scalar(@pontas) . " ponta(s) pra continuar\n";
exit($erros ? 1 : 0);
