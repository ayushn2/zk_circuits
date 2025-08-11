fn main(x: Field, y: pub Field) {// by default inputs are private
    assert(y == x*x*x + x + 5, "Test failed");
}

#[test]
fn test_main() {
    main(3, 35);

    // Uncomment to make test fail
    // main(1, 1);
}
