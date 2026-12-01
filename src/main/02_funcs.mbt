// function

///|
fn add(a : Int32, b : Int32) -> Int32 {
  return a + b
}

///|
test "add" {
  let a = 1
  let b = 2
  let c = add(a, b)
  assert_eq(c, 3)
}

// generics

///|
fn[T] self(v : T) -> T {
  return v
}

///|
test "self" {
  let a = 1
  let b : Int32 = self(a)
  assert_eq(a, b)
}

// generics trait

///|
fn[X : Compare] lge(a : X, b : X) -> Bool {
  return a >= b
}

///|
test "lge" {
  let a = 1
  let b = 2
  let c = lge(a, b)
  assert_eq(c, false)
  let a = 1.1
  let b = 2.2
  let c = lge(a, b)
  assert_eq(c, false)
}

// trait

///|
priv trait Animal {
  fn speak(Self) -> String
}

///|
priv struct Duck {
  name : String
}

///|
impl Animal for Duck with fn speak(self) {
  "\{self.name} Quack!"
}

///|
test "Duck" {
  let duck = Duck::{ name: "Donald", } as &Animal
  inspect(duck.speak(), content="Donald Quack!")
}
