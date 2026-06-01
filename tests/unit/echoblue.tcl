start_server {tags {"echoblue"}} {
    test {ECHOBLUE returns string with echo2_ prefix} {
        r echoblue "hello"
    } {echo2_hello}

    test {ECHOBLUE returns prefix only for empty string} {
        r echoblue ""
    } {echo2_}

    test {ECHOBLUE returns string with spaces with prefix} {
        r echoblue "hello world"
    } {echo2_hello world}

    test {ECHOBLUE returns string with special characters with prefix} {
        r echoblue "foo\nbar"
    } "echo2_foo\nbar"

    test {ECHOBLUE arity: wrong number of arguments} {
        catch {r echoblue} err
        set _ $err
    } {*wrong number*}

    test {ECHOBLUE arity: too many arguments} {
        catch {r echoblue a b} err
        set _ $err
    } {*wrong number*}
}
