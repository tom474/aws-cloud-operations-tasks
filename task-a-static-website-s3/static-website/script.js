// Cloud Computing Facts
const cloudFacts = [
    "Cloud computing can reduce IT costs by up to 30-40% for many businesses.",
    "The global cloud computing market is expected to reach over $600 billion by 2025.",
    "Major cloud providers operate in 30+ geographic regions with multiple availability zones worldwide.",
    "Static website hosting in the cloud can serve content with extremely low latency.",
    "Cloud services eliminate the need for physical server maintenance and upgrades.",
    "Object storage services can offer 99.999999999% (11 nines) durability for stored data.",
    "Cloud computing enables businesses to scale resources up or down based on demand.",
    "Version control in cloud storage allows you to preserve and restore previous versions of files.",
];

let currentFactIndex = -1;
let clickCount = 0;

// Get DOM elements
const factButton = document.getElementById("factButton");
const factDisplay = document.getElementById("factDisplay");
const factText = document.getElementById("factText");

// Button click event handler
factButton.addEventListener("click", function () {
    clickCount++;

    // Get a random fact
    const randomIndex = Math.floor(Math.random() * cloudFacts.length);
    currentFactIndex = randomIndex;

    // Display the fact
    factText.textContent = cloudFacts[randomIndex];
    factDisplay.classList.remove("hidden");

    // Add animation effect
    factDisplay.style.opacity = "0";
    setTimeout(() => {
        factDisplay.style.opacity = "1";
    }, 10);

    // Update button text after first click
    if (clickCount === 1) {
        factButton.textContent = "Get Another Fact";
    }

    // Add special message every 5 clicks
    if (clickCount % 5 === 0) {
        setTimeout(() => {
            alert(
                `Wow! You've clicked ${clickCount} times! You're really interested in cloud computing! 🚀`
            );
        }, 100);
    }
});

// Add keyboard support (press Enter to get a fact)
document.addEventListener("keypress", function (event) {
    if (event.key === "Enter") {
        factButton.click();
    }
});

// Console message for developers
console.log("Cloud Learning Hub - COSC2825 Cloud Operations");
console.log("Created by Tran Manh Cuong (s3974735)");
console.log("This static website demonstrates cloud hosting capabilities.");
