{
        inputs,
        lib,
        pkgs,
        config,
        ...
}:
{
        imports = [ inputs.sops-nix.nixosModules.sops ];
        networking.firewall.allowedTCPPorts = [
                3210
                3211
        ];
        services.copyparty = {
                enable = true;
                user = "eggy";
                group = "users";
                settings = {
                        i = "0.0.0.0";
                        p = [
                                3210
                                3211
                        ];
                        no-reload = true;
                        ignored-flag = false;
                        theme = 2;
                };
                accounts = {
                        eggy.passwordFile = config.sops.secrets.framework_copyparty_password.path;
                };
                volumes = {
                        "/" = {
                                path = "/home/eggy/teaching"; # copyparty must be the owner of the folder
                                access = {
                                        A = [ "eggy" ];
                                };
                                flags = {
                                        # enables filekeys
                                        fk = 4;
                                        # scan for new files every 60s
                                        scan = 60;
                                        # enables the uploads database
                                        e2d = true;
                                        # disables multimedia parsers
                                        d2t = true;
                                        # skips hashing the file if it ends in .iso
                                        nohash = "\.iso$";
                                };
                        };
                };
                openFilesLimit = 8192;
        };

}
