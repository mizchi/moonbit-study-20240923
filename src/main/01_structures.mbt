// data structure

///|
enum MyEnum {
  A
  B
}

///|
struct Point {
  x : Int32
  y : Int32
}

///|
fn Point::distance(self : Point, other : Point) -> Double {
  (self.x * other.x + self.y * other.y).to_double().sqrt()
}

// Generics and derived trait

///|
#derive(Debug)
struct Point3d[T] {
  x : T
  y : T
  z : T
}

///|
fn _structure_example() -> Unit {
  // structure
  let p = Point::{ x: 1, y: 2, }
  println(p.distance(Point::{ x: 3, y: 4, }))
  let list = [1, p.x, p.y]
  let mapped = list.map(fn(x) -> Int32 { return x + 1 })
  println(repr(mapped))
  let point3d : Point3d[Int32] = { x: p.x, y: p.y, z: 3, }
  let choice : MyEnum = if point3d.z > 0 { A } else { B }
  match choice {
    A => println(repr(point3d))
    B => ()
  }
}
