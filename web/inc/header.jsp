<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta charset="UTF-8">
        <title>Home Page</title>
        <link rel="stylesheet" href="assets/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <script src="assets/js/bootstrap.bundle.min.js"></script>
        <script>
            // Function to encode image URLs
            function encodeImageUrl(url) {
                return url.split('/').map(part => encodeURIComponent(part)).join('/');
            }
            
            // Fix image URLs on page load
            document.addEventListener('DOMContentLoaded', function() {
                const images = document.querySelectorAll('img[src*="assets/images"]');
                images.forEach(img => {
                    const originalSrc = img.getAttribute('src');
                    if (originalSrc && originalSrc.includes(' ')) {
                        img.src = originalSrc.replace(/ /g, '%20');
                    }
                });
            });
        </script>
    </head>

    <body>