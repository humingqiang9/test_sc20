import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model file."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"binary_classifier_{random_string}.py"

# Example usage:
if __name__ == "__main__":
    # Example: Create a model for a dataset with 10 features
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    print(f"Model architecture:\n{model}")
    
    # Test the model with a random input tensor
    test_input = torch.randn(5, input_size)  # 5 samples, input_size features each
    output = model(test_input)
    print(f"Input shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
    
    # Save the model's state dict
    torch.save(model.state_dict(), "binary_classifier_model.pth")
    print("Model saved as 'binary_classifier_model.pth'")
    
    # Generate random filename and save model code to it
    random_filename = create_random_filename()
    import shutil
    shutil.copyfile(__file__, f"/workspace/{random_filename}")
    print(f"Model code saved to '{random_filename}'")