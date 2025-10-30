// Function to filter even numbers from an array and save to a random named file
const fs = require('fs');
const path = require('path');

function filterEvenNumbersAndSave(arr) {
    // Filter even numbers from the array
    const evenNumbers = arr.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = Math.random().toString(36).substring(2, 15) + '.json';
    
    // Convert the even numbers array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Write the JSON string to the random named file
    fs.writeFileSync(randomFileName, jsonString);
    
    console.log(`Even numbers filtered and saved to: ${randomFileName}`);
    console.log('Filtered even numbers:', evenNumbers);
    
    return { evenNumbers, fileName: randomFileName };
}

// Example usage
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };