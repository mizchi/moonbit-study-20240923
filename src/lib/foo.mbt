///|
pub fn foo() -> Int32 {
  42
  // println!("Hello, world!")
}

///|
test "foo" {
  inspect(foo(), content="42")
}
