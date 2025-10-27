import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate random filename
def generate_random_filename():
    # Create a random name using numbers and letters
    import string
    name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{name}.py"

# Generate some sample data for linear regression
# y = 2x + 1 + noise
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
print("\nFinal loss:", history.history['loss'][-1])

# Save the model weights (optional)
model.save_weights('linear_regression_weights.h5')

print("\nModel created and trained successfully!")

# Create a separate file with the model code
random_filename = generate_random_filename()

model_code = '''
import tensorflow as tf
import numpy as np

# Simple linear regression model definition
def create_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    return model

# Example usage:
# model = create_linear_model()
# model.compile(optimizer='adam', loss='mean_squared_error')
'''

with open(random_filename, 'w') as f:
    f.write(model_code)

print(f"TensorFlow script saved to: {random_filename}")