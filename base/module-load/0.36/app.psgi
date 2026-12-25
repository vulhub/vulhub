use strict;
use warnings;
use Module::Load ();
use Plack::Request;

# A tiny "plugin loader" service. It takes a module name chosen by the
# client and loads it into the App::Plugin namespace using the remote
# loading helper from Module::Load.
my $app = sub {
    my $env = shift;
    my $req = Plack::Request->new($env);

    if ($req->path_info eq '/load') {
        my $module = $req->parameters->{module};
        unless (defined $module && length $module) {
            return [400, ['Content-Type' => 'text/plain'], ["missing 'module' parameter\n"]];
        }

        my $result = eval {
            Module::Load::load_remote('App::Plugin', $module);
            "Module '$module' loaded into App::Plugin\n";
        };
        if ($@) {
            return [500, ['Content-Type' => 'text/plain'], ["load_remote failed: $@"]];
        }
        return [200, ['Content-Type' => 'text/plain'], [$result]];
    }

    return [200, ['Content-Type' => 'text/plain'],
        ["Module::Load remote plugin loader\nUsage: GET /load?module=<name>\n"]];
};
