start_server {tags {"echoblue"}} {
    test {ECHOBLUE returns the given string} {
        r echoblue "hello"
    } {hello}

    test {ECHOBLUE returns an empty string} {
        r echoblue ""
    } {}

    test {ECHOBLUE returns string with spaces} {
        r echoblue "hello world"
    } {hello world}

    test {ECHOBLUE returns string with special characters} {
        r echoblue "foo\nbar"
    } "foo\nbar"

    test {ECHOBLUE arity: wrong number of arguments} {
        catch {r echoblue} err
        set _ $err
    } {*wrong number*}

    test {ECHOBLUE arity: too many arguments} {
        catch {r echoblue a b} err
        set _ $err
    } {*wrong number*}
}
