/*Furniture Catalog*/

document.addEventListener('DOMContentLoaded', function () {

    // ── Category Tab Filtering (client-side) ──────────────
    const tabs = document.querySelectorAll('.category-tab');
    const cards = document.querySelectorAll('.product-card');

    tabs.forEach(function (tab) {
        tab.addEventListener('click', function () {
            // Update active state
            tabs.forEach(function (t) { t.classList.remove('active'); });
            tab.classList.add('active');

            const category = tab.getAttribute('data-category');

            cards.forEach(function (card, index) {
                const cardCategory = card.getAttribute('data-category');
                const match = (category === 'all' || cardCategory === category);

                if (match) {
                    card.style.display = '';
                    card.style.animation = 'none';
                    // Trigger reflow to restart animation
                    card.offsetHeight;
                    card.style.animation = 'fade-up 0.4s ease-out forwards';
                    card.style.animationDelay = (index * 0.05) + 's';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });

    // ── Search (form submission — server-side) ────────────
    var searchInput = document.getElementById('searchInput');
    if (searchInput) {
        // Submit search on Enter key
        searchInput.addEventListener('keypress', function (e) {
            if (e.key === 'Enter') {
                var form = searchInput.closest('form');
                if (form) form.submit();
            }
        });
    }

    // ── Delete Confirmation Modal ─────────────────────────
    var modalOverlay = document.getElementById('deleteModal');
    var confirmDeleteBtn = document.getElementById('confirmDelete');
    var cancelDeleteBtn = document.getElementById('cancelDelete');
    var deleteTarget = null;

    // Attach click handlers to all delete buttons
    document.querySelectorAll('.delete-trigger').forEach(function (btn) {
        btn.addEventListener('click', function (e) {
            e.preventDefault();
            deleteTarget = btn.getAttribute('data-href');
            if (modalOverlay) {
                modalOverlay.classList.add('active');
            }
        });
    });

    if (cancelDeleteBtn) {
        cancelDeleteBtn.addEventListener('click', function () {
            modalOverlay.classList.remove('active');
            deleteTarget = null;
        });
    }

    if (confirmDeleteBtn) {
        confirmDeleteBtn.addEventListener('click', function () {
            if (deleteTarget) {
                window.location.href = deleteTarget;
            }
        });
    }

    // Close modal on overlay click
    if (modalOverlay) {
        modalOverlay.addEventListener('click', function (e) {
            if (e.target === modalOverlay) {
                modalOverlay.classList.remove('active');
                deleteTarget = null;
            }
        });
    }

    // ── Form Validation ───────────────────────────────────
    var productForm = document.getElementById('productForm');
    if (productForm) {
        productForm.addEventListener('submit', function (e) {
            var name = document.getElementById('name');
            var price = document.getElementById('price');
            var category = document.getElementById('category');

            var errors = [];

            if (!name || !name.value.trim()) {
                errors.push('Product name is required.');
                if (name) name.style.borderColor = '#f87171';
            } else {
                if (name) name.style.borderColor = '';
            }

            if (!price || !price.value.trim() || isNaN(parseFloat(price.value)) || parseFloat(price.value) < 0) {
                errors.push('Valid price is required.');
                if (price) price.style.borderColor = '#f87171';
            } else {
                if (price) price.style.borderColor = '';
            }

            if (!category || !category.value) {
                errors.push('Category is required.');
                if (category) category.style.borderColor = '#f87171';
            } else {
                if (category) category.style.borderColor = '';
            }

            if (errors.length > 0) {
                e.preventDefault();
                var errorDiv = document.getElementById('formError');
                if (errorDiv) {
                    errorDiv.textContent = errors.join(' ');
                    errorDiv.style.display = 'block';
                }
            }
        });
    }

    // ── Smooth fade-in for detail page elements ───────────
    document.querySelectorAll('.animate-in').forEach(function (el, i) {
        el.style.animationDelay = (i * 0.1) + 's';
    });
});
