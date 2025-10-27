# Keras model with one dense layer
import tensorflow as tf
from tensorflow import keras

# Create a simple model with one dense layer
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(5,))
])

# Display model summary
model.summary()

# Example of how to compile the model
model.compile(optimizer='adam', loss='mse', metrics=['mae'])
