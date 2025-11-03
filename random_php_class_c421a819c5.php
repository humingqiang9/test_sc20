<?php

class MagicClassExample {
    private $properties = [];

    // Magic method to set property value
    public function __set($name, $value) {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }

    // Magic method to get property value
    public function __get($name) {
        if (array_key_exists($name, $this->properties)) {
            echo "Getting property '$name': {$this->properties[$name]}\n";
            return $this->properties[$name];
        } else {
            echo "Property '$name' does not exist\n";
            return null;
        }
    }

    // Magic method to check if property exists
    public function __isset($name) {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }

    // Magic method to unset property
    public function __unset($name) {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }

    // Magic method called when object is treated as string
    public function __toString() {
        return "MagicClassExample instance with properties: " . implode(', ', array_keys($this->properties));
    }

    // Magic method called when object is invoked as function
    public function __invoke($param) {
        echo "Object invoked with parameter: $param\n";
        return "Result of invocation with $param";
    }

    // Magic method for method calls that don't exist
    public function __call($name, $arguments) {
        echo "Calling method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Result from __call for method $name";
    }

    // Magic method for static method calls that don't exist
    public static function __callStatic($name, $arguments) {
        echo "Calling static method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Result from __callStatic for method $name";
    }

    // Magic method called during serialization
    public function __sleep() {
        echo "Object is being serialized\n";
        return array_keys($this->properties); // Return property names to be serialized
    }

    // Magic method called after unserialization
    public function __wakeup() {
        echo "Object has been unserialized\n";
        if (!isset($this->properties)) {
            $this->properties = [];
        }
    }

    // Magic method called when object is cloned
    public function __clone() {
        echo "Object is being cloned\n";
        // Clone the properties array
        $this->properties = unserialize(serialize($this->properties));
    }
}

// Example usage:
$magicObj = new MagicClassExample();

// Using __set and __get
$magicObj->dynamicProperty = "Hello World";
echo $magicObj->dynamicProperty . "\n";

// Using __isset
var_dump(isset($magicObj->dynamicProperty));

// Using __unset
unset($magicObj->dynamicProperty);
var_dump(isset($magicObj->dynamicProperty));

// Using __toString
echo $magicObj . "\n";

// Using __invoke (if the object is treated as a function)
$result = $magicObj("test parameter");
echo $result . "\n";

// Using __call for non-existent method
$result2 = $magicObj->someMethod("arg1", "arg2");
echo $result2 . "\n";

// Using __callStatic for non-existent static method
$result3 = MagicClassExample::someStaticMethod("staticArg1", "staticArg2");
echo $result3 . "\n";

// Testing serialization
$serialized = serialize($magicObj);
echo "Serialized: $serialized\n";

// Testing unserialization
$unserialized = unserialize($serialized);
echo "Unserialized object: " . $unserialized . "\n";

// Testing cloning
$clonedObj = clone $magicObj;
echo "Cloned object: " . $clonedObj . "\n";
?>