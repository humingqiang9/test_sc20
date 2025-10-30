// Order Management System Thrift service
namespace py order_service
namespace java order.management
namespace js OrderMgmt

// Data structures
struct Product {
  1: i64 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

struct OrderItem {
  1: i64 productId,
  2: i32 quantity,
  3: double unitPrice
}

struct Order {
  1: i64 id,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Exceptions
exception OrderNotFound {
  1: string message
}

exception InsufficientStock {
  1: string message
}

exception InvalidOrder {
  1: string message
}

// Order management service
service OrderService {
  // Create a new order
  Order createOrder(1: string customerId, 2: list<OrderItem> items) 
    throws (1: InsufficientStock is, 2: InvalidOrder io),
  
  // Get order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFound onf),
  
  // Update order status
  Order updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFound onf),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderNotFound onf),
  
  // Get orders for a customer
  list<Order> getCustomerOrders(1: string customerId),
  
  // Add item to existing order
  Order addItemToOrder(1: i64 orderId, 2: OrderItem item) throws (1: OrderNotFound onf, 2: InsufficientStock is),
  
  // Calculate order total
  double calculateOrderTotal(1: list<OrderItem> items),
  
  // Process payment for order
  bool processPayment(1: i64 orderId) throws (1: OrderNotFound onf),
  
  // Get system health
  map<string, string> getHealthStatus()
}