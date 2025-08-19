// Simple JavaScript for dynamic content
document.addEventListener('DOMContentLoaded', function() {
    // Update server time
    function updateServerTime() {
        const now = new Date();
        const timeString = now.toLocaleString();
        const serverTimeElement = document.getElementById('serverTime');
        if (serverTimeElement) {
            serverTimeElement.textContent = timeString;
        }
    }
    
    // Update time immediately and then every second
    updateServerTime();
    setInterval(updateServerTime, 1000);
    
    // Add some interactive effects
    const featureItems = document.querySelectorAll('.features li');
    featureItems.forEach((item, index) => {
        item.style.animationDelay = `${index * 0.1}s`;
        item.classList.add('fade-in-item');
    });
    
    // Add click effect to code blocks
    const codeBlocks = document.querySelectorAll('.code-block');
    codeBlocks.forEach(block => {
        block.addEventListener('click', function() {
            // Copy to clipboard if available
            if (navigator.clipboard) {
                const text = this.textContent.trim();
                navigator.clipboard.writeText(text).then(() => {
                    // Visual feedback
                    const originalBg = this.style.backgroundColor;
                    this.style.backgroundColor = '#27ae60';
                    setTimeout(() => {
                        this.style.backgroundColor = originalBg;
                    }, 200);
                });
            }
        });
        
        // Add cursor pointer to indicate it's clickable
        block.style.cursor = 'pointer';
        block.title = 'Click to copy';
    });
    
    console.log('🐍 Python Web Server Template loaded successfully!');
    console.log('Server running at:', window.location.origin);
});
