// Create Collections & Insert Records
// Users
db.users.insertMany([
  { _id: ObjectId(), name: "Ash", email: "ash@example.com", created_at: new Date() },
  { _id: ObjectId(), name: "Taiwo", email: "taiwo@example.com", created_at: new Date() }
]);

// Admins
db.admins.insertMany([
  { _id: ObjectId(), name: "Ada", email: "ada@example.com", created_at: new Date() },
  { _id: ObjectId(), name: "Chidi", email: "chidi@example.com", created_at: new Date() }
]);

// Categories
db.categories.insertMany([
  { _id: ObjectId(), category_name: "Electronics", description: "Devices and gadgets" },
  { _id: ObjectId(), category_name: "Furniture", description: "Office and home furniture" }
]);

// Products
db.products.insertMany([
  {
    _id: ObjectId(),
    product_name: "Wireless Mouse",
    price: 9500.00,
    size: "small",
    availability_status: "in_stock",
    category_id: ObjectId("..."),   // reference to Electronics category
    created_by: ObjectId("...")     // reference to Ada (admin)
  },
  {
    _id: ObjectId(),
    product_name: "Office Chair",
    price: 85000.00,
    size: "large",
    availability_status: "in_stock",
    category_id: ObjectId("..."),   // reference to Furniture category
    created_by: ObjectId("...")     // reference to Chidi (admin)
  }
]);

// Orders
db.orders.insertMany([
  {
    _id: ObjectId(),
    user_id: ObjectId("..."),       // reference to Ash
    status: "pending",
    approved_by: null,
    created_at: new Date()
  },
  {
    _id: ObjectId(),
    user_id: ObjectId("..."),       // reference to Taiwo
    status: "approved",
    approved_by: ObjectId("..."),   // reference to Ada (admin)
    created_at: new Date()
  }
]);

// Order Lines
db.order_lines.insertMany([
  {
    _id: ObjectId(),
    order_id: ObjectId("..."),      // reference to first order
    product_id: ObjectId("..."),    // reference to Wireless Mouse
    quantity: 2,
    unit_price: 9500.00
  },
  {
    _id: ObjectId(),
    order_id: ObjectId("..."),      // reference to second order
    product_id: ObjectId("..."),    // reference to Office Chair
    quantity: 1,
    unit_price: 85000.00
  }
]);


// Query examples
// Get all products with their category (manual join style)
db.products.aggregate([
  {
    $lookup: {
      from: "categories",
      localField: "category_id",
      foreignField: "_id",
      as: "category_info"
    }
  }
]);

// Get orders with user info
db.orders.aggregate([
  {
    $lookup: {
      from: "users",
      localField: "user_id",
      foreignField: "_id",
      as: "user_info"
    }
  }
]);

// Get orders with products and admin who approved
db.orders.aggregate([
  {
    $lookup: {
      from: "order_lines",
      localField: "_id",
      foreignField: "order_id",
      as: "order_items"
    }
  },
  {
    $lookup: {
      from: "products",
      localField: "order_items.product_id",
      foreignField: "_id",
      as: "products_info"
    }
  },
  {
    $lookup: {
      from: "admins",
      localField: "approved_by",
      foreignField: "_id",
      as: "admin_info"
    }
  }
]);


// UPDATE EXAMPLES

// Update product availability
db.products.updateOne(
  { product_name: "Wireless Mouse" },
  { $set: { availability_status: "out_of_stock" } }
);

// Approve an order
db.orders.updateOne(
  { status: "pending" },
  { $set: { status: "approved", approved_by: ObjectId("...") } }
);


 //Delete Examples

// Delete an order line
db.order_lines.deleteOne({ quantity: 2 });

// Delete a product
db.products.deleteOne({ product_name: "Office Chair" });


