#! /usr/bin/perl

use utf8;
use strict;
use warnings;
#use Getopt::Long;
#use Bio::SeqIO;
#use Bio::Seq;
#use List::Util qw/sum min max/;
#use List::MoreUtils qw/uniq/;
use File::Basename qw/basename dirname/;
#use File::Spec::Functions qw/rel2abs/;
#use FindBin qw/$Bin $Script/;
#use lib $Bin;

die "perl $0 <arg1> <arg2>\n" unless(@ARGV eq 1);
my @files = sort (glob "$ARGV[0]/*.testNhoods.results.xls");
open OUT, " > draw.tmp.txt"  or die $!;
print OUT "logFC\tcluster\tud\tpy\n";
open LINE, " > line.txt" or die $!;
print LINE "x1\tx2\ty1\ty2\tcluster\tud\tEnriched\tDepleted\n";
my @tt;
foreach my $file(@files){
	open IN,$file or die $!;
	my ($type) = basename($file) =~ /(.*).testNhoods.results.xls/;
	push @tt,$type;
	#logFC	logCPM	F	PValue	FDR	Nhood	SpatialFDR
	<IN>;
	my %hash;
	while(<IN>){
		chomp;
		my @a = split /\t/,$_;
		my $ud = "none";
		if ($a[3] < 0.05 && $a[0] > 0){
			$ud = "Enriched";
#			print LINE "0\t0.9\t0.5\t0.5\t$type\t$ud\n";
		}elsif($a[3] < 0.05 && $a[0] < 0){
			$ud = "Depleted";
#			print LINE "0.9\t0\t0.5\t0.5\t$type\t$ud\n";
		}else{
			$ud = "none";
#			print LINE "0\t0\t0.5\t0.5\t$type\t$ud\n";
		}
		$hash{$ud} += 1;
		print OUT "$a[0]\t$type\t$ud\tgroup\n";
	}
	close IN;
	my ($ce,$cd) = (0,0);
	if (exists $hash{Enriched}){
		$ce = $hash{Enriched};
	}
	if (exists $hash{Depleted}){
		$cd = $hash{Depleted};
	}
	if ($ce > $cd){
		print LINE "0.05\t0.95\t0.5\t0.5\t$type\tEnriched\t$ce\t$cd\n";
	}elsif($cd > $ce){
		print LINE "0.95\t0.05\t0.5\t0.5\t$type\tDepleted\t$ce\t$cd\n";
	}else{
		print LINE "0\t0\t0.5\t0.5\t$type\tnone\t$ce\t$cd\n";
	}
}
close OUT;
close LINE;
