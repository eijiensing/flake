{ pkgs, ... }: {
	programs.vesktop = {
		package = pkgs.unstable.vesktop;
		enable = true;
	};
}
