// Update waktu server secara real-time
function updateTime() {
    const timeElement = document.getElementById('server-time');
    const now = new Date();

    const options = {
        weekday: 'long',
        year: 'numeric',
        month: 'long',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        timeZoneName: 'short'
    };

    timeElement.textContent = now.toLocaleString('id-ID', options);
}

// Event listener untuk tombol refresh
document.addEventListener('DOMContentLoaded', function () {
    // Update waktu saat halaman dimuat
    updateTime();

    // Update waktu setiap detik
    setInterval(updateTime, 1000);

    // Handler untuk tombol refresh
    const refreshBtn = document.getElementById('refresh-btn');
    refreshBtn.addEventListener('click', function () {
        updateTime();

        // Animasi feedback
        this.textContent = '✅ Updated!';
        setTimeout(() => {
            this.textContent = 'Refresh Time';
        }, 1000);
    });

    // Log ke console untuk debugging
    console.log('🐳 Docker Demo App loaded successfully!');
    console.log('Container is running on Nginx Alpine');
});
