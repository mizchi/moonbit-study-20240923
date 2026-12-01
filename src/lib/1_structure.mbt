// data structure

///|
#derive(Debug, Eq)
enum Choice {
  A
  B
}

///|
#derive(Debug, Eq)
enum Tree {
  Leaf
  Node(Int32, Tree, Tree)
}

///|
#derive(Debug, Eq)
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
test {
  // structure
  let p = Point::{ x: 1, y: 2, }
  assert_eq(p, { x: 1, y: 2, })
  inspect(p.distance(Point::{ x: 4, y: 6, }), content="4")
  let point3d : Point3d[Int32] = { x: p.x, y: p.y, z: 3, }
  assert_eq(point3d.z, 3)
  let choice : Choice = A
  assert_not_eq(choice, B)
  let tree : Tree = Node(42, Leaf, Leaf)
  assert_true(tree is Node(42, Leaf, Leaf))
}

// JSON serialization

///|
#derive(Debug, Eq, ToJson, FromJson)
struct MyRecord {
  field1 : Int32
  field2 : MyEnum
}

///|
#derive(Debug, Eq, ToJson, FromJson)
enum MyEnum {
  Constr1(Int32, Bool?)
  Constr2
}

///|
test "json" {
  let record = { field1: 20, field2: Constr1(5, Some(true)), }
  let json = ToJson::to_json(record)
  println(json.stringify())
  let restored : MyRecord = @json.from_json(json)
  assert_eq(restored, record)
}

// error handling

///|
priv suberror MyErr {
  MyErr(String)
}

///|
fn f() -> Unit raise MyErr {
  raise MyErr("err")
}

///|
test "error handling" {
  f() catch {
    MyErr(e) => inspect(e, content="err")
  }
}

///|
test "Option" {
  let t : Int32? = Some(5)
  // equal to Option[Int]
  assert_eq(t, Some(5))
  let a = Some(5)
  assert_eq(a.map_or(3, fn(x) { x * 2 }), 10)
}
