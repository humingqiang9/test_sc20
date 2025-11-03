import tensorflow as tf
import numpy as np

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model using Input layer as recommended
model = tf.keras.Sequential([
    tf.keras.Input(shape=(1,)),
    tf.keras.layers.Dense(units=1)
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("Model Summary:")
model.summary()

# Train the model with fewer epochs for efficiency
print("\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=1)

# Get the learned parameters
weights, bias = model.layers[1].get_weights()  # Dense layer is at index 1
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.3f}")
print(f"Bias: {bias[0]:.3f}")
print(f"Expected: Weight=2.0, Bias=1.0")

# Make predictions
predictions = model.predict(X[:5])  # Predict on first 5 samples
print(f"\nFirst 5 predictions: {predictions.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

print("\nModel training completed successfully!")