<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<footer class="main-footer">

    <div class="footer-container">
        <div class="footer-copyright">
            &copy; 2026 <span class="brand-text">FreshFare</span>. All Rights Reserved.
        </div>

        <nav class="footer-links" aria-label="Footer Navigation">
            <a href="#" class="footer-anchor">About Us</a>
            <a href="#" class="footer-anchor">Contact</a>
            <a href="#" class="footer-anchor">Privacy Policy</a>
        </nav>
    </div>
</footer>

<style>
.main-footer {
    flex-shrink: 0; /* Critical: Prevents the footer from shrinking when the page has lots of content */
    background: #0f172a; /* Match your header header context background color */
    border-top: 1px solid rgba(255, 255, 255, 0.05);
    padding: 24px 40px;
    width: 100%;
    box-sizing: border-box;
    margin-top: 56px; /* Fallback baseline gap spacing */
}

.footer-container {
    max-width: 1280px;
    margin: 0 auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
}

.footer-copyright {
    color: #94a3b8;
    font-size: 14px;
    font-weight: 500;
}

.brand-text {
    color: #ffffff;
    font-weight: 700;
}

.footer-links {
    display: flex;
    gap: 24px;
}

.footer-anchor {
    color: #94a3b8;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: color 0.2s ease;
}

.footer-anchor:hover {
    color: #22c55e;
}

@media (max-width: 640px) {
    .footer-container {
        flex-direction: column;
        text-align: center;
        gap: 12px;
    }
}
</style>