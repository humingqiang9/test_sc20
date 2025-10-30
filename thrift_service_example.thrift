// Thrift service definition example
namespace py thrift_example
namespace java thrift.example
namespace js ThriftExample

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

// Exception definition
exception UserNotFound {
  1: string message
}

exception InvalidOperation {
  1: string message
}

// The main service interface
service UserService {
  // Create a new user
  User createUser(1: string name, 2: string email) throws (1: InvalidOperation io),
  
  // Get a user by ID
  User getUser(1: i32 userId) throws (1: UserNotFound unf),
  
  // Update an existing user
  User updateUser(1: User user) throws (1: UserNotFound unf, 2: InvalidOperation io),
  
  // Delete a user
  bool deleteUser(1: i32 userId) throws (1: UserNotFound unf),
  
  // Get all users
  list<User> getAllUsers(),
  
  // Check if service is alive
  bool ping(),
  
  // Batch create users
  list<User> batchCreateUsers(1: list<User> users) throws (1: InvalidOperation io)
}