# Transforma livro.txt (ou livro-en.txt, com o argumento "en") em HTML
use strict; use utf8; binmode STDIN,':utf8'; binmode STDOUT,':utf8';
my $en=(shift(@ARGV)//"") eq "en";my $lang=$en?"en":"pt-BR";
print "<!doctype html><html lang=\"$lang\">";print <<'H';
<meta charset="utf-8"><title>Garden Secrets</title><style>
@page{size:148mm 210mm;margin:15mm 18mm 17mm;@bottom-center{content:counter(page);font:8.5pt Georgia;color:#1f1e1b}}
@page limpa{@bottom-center{content:none}}
@page capa{margin:0;@bottom-center{content:none}}
body{font:10.5pt/1.4 Georgia,serif;color:#1f1e1b;margin:0;-webkit-print-color-adjust:exact;hyphens:auto}
p{margin:0;text-indent:5mm;text-align:justify;orphans:2;widows:2}
h2+p,.q+p,hr+p{text-indent:0}
.capa{page:capa;height:209.8mm;background:#1f1e1b;color:#d2d0c7;display:flex;flex-direction:column;justify-content:center;align-items:center;text-align:center}
.capa h1{font-size:29pt;font-weight:normal;letter-spacing:1px;margin:0}
.solo{page:limpa;break-before:page;height:165mm;display:flex;flex-direction:column;justify-content:center;text-align:center;font-style:italic;font-size:13pt;line-height:1.9}
.ato{page:limpa;break-before:page;height:165mm;display:flex;flex-direction:column;justify-content:center;text-align:center}
.ato span{font-size:10pt;letter-spacing:3px;text-transform:uppercase}.ato h1{font-size:20pt;font-weight:normal;margin:4mm 0 0}
h2{break-before:page;font-weight:normal;font-size:16pt;text-align:center;margin:2mm 0 5mm;line-height:1.25}h2 span{display:block;font-size:10pt;margin-bottom:2mm}
.q{margin:4mm 7mm;font-style:italic;break-inside:avoid}.q p{text-indent:0;text-align:left;margin-bottom:2mm}
hr{border:0;text-align:center;margin:5mm 0}hr:after{content:"*   *   *";white-space:pre}
</style><div class="capa"><h1>Garden Secrets</h1></div>
H
print "<style>body{line-height:1.37}</style>\n" if $en;
local $/=''; my(@solo,@q); my $fim=0;
sub t{my $s=shift;if($en){$s=~s/(^|[\s(])"/$1\x{201C}/g;$s=~s/"/\x{201D}/g;$s=~s/(^|[\s\x{201C}])'/$1\x{2018}/g;$s=~s/'/\x{2019}/g}$s=~s/&/&amp;/g;$s=~s/</&lt;/g;$s=~s/\*([^*]+)\*/<i>$1<\/i>/g;$s=~s/\n/ /g;$s}
my @b=map{s/\s+\z//r}<STDIN>;
for my $i(0..$#b){ $_=$b[$i];
 if(/^\@/){ my @l=map{t(s/^\@//r)}split/\n/; print '<div class="solo">',join('<br>',@l),"</div>\n" }
 elsif(/^# (.+?) \| (.+)/){ print "<div class=\"ato\"><span>$1</span><h1>$2</h1></div>\n" }
 elsif(/^## (\d+) \| (.+)/){ print "<h2><span>$1</span>$2</h2>\n" }
 elsif(/^\*\*\*$/){ print "<hr>\n" unless ($i<$#b&&$b[$i+1]=~/^\@/)||($i&&$b[$i-1]=~/^\@/); print "<div style=\"break-before:page;height:22mm\"></div>\n" if $i&&$b[$i-1]=~/^\@/ }
 elsif(/^>/){ my $s=join("\n",map{s/^> ?//r}split/\n/); print '<div class="q">',(map{'<p>'.t($_).'</p>'}split/\n\n+/,$s),"</div>\n" }
 else{ print '<p>',t($_),"</p>\n" } }
