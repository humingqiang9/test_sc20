import tensorflow as tf
import numpy as np

# Simple linear regression model
def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow.
    The model has one input and one output, representing y = wx + b
    """
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mean_absolute_error']
    )
    
    return model

# Example usage:
if __name__ == "__main__":
    # Create the model
    model = create_linear_regression_model()
    
    # Print model summary
    print("Model Architecture:")
    model.summary()
    
    # Example: Generate some dummy data for demonstration
    # In practice, you would load your own dataset
    X_train = np.random.randn(100, 1).astype(np.float32)
    y_train = 2 * X_train + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
    
    print(f"\nTraining on {len(X_train)} samples...")
    
    # Train the model (for demonstration purposes, using few epochs)
    history = model.fit(X_train, y_train, epochs=10, verbose=1)
    
    print("\nModel training completed!")
    
    # Example prediction
    sample_input = np.array([[1.0], [2.0]], dtype=np.float32)
    predictions = model.predict(sample_input)
    print(f"\nSample predictions for inputs {sample_input.flatten()}: {predictions.flatten()}")
