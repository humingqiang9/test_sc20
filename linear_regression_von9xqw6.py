import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate sample data for linear regression
num_samples = 100
X = np.random.randn(num_samples, 1).astype(np.float32)
# True relationship: y = 2*x + 1 + noise
y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

print(f"Generated {num_samples} samples for linear regression")
print(f"Input shape: {X.shape}, Output shape: {y.shape}")

# Create a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
print("\nModel Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.4f}")
print(f"Bias: {bias[0]:.4f}")
print(f"True parameters: Weight=2.0, Bias=1.0")

# Make predictions on the training data
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.6, label='Actual data')
plt.plot(X, predictions, color='red', linewidth=2, label='Predicted line')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression: Actual vs Predicted')
plt.legend()
plt.grid(True, alpha=0.3)
plt.show()

# Plot training history
plt.figure(figsize=(12, 4))

plt.subplot(1, 2, 1)
plt.plot(history.history['loss'], label='Training Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')
plt.title('Model Loss')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.legend()

plt.subplot(1, 2, 2)
plt.plot(history.history['mae'], label='Training MAE')
plt.plot(history.history['val_mae'], label='Validation MAE')
plt.title('Model MAE')
plt.xlabel('Epoch')
plt.ylabel('Mean Absolute Error')
plt.legend()

plt.tight_layout()
plt.show()

# Test the model with new data
print("\nTesting with new data:")
test_X = np.array([[0.0], [1.0], [-1.0], [2.0]], dtype=np.float32)
test_predictions = model.predict(test_X)
for i in range(len(test_X)):
    print(f"Input: {test_X[i][0]:.2f}, Predicted: {test_predictions[i][0]:.2f}, Expected (true): {2*test_X[i][0]+1:.2f}")

print("\nLinear regression model created and trained successfully!")