<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Restaurant | FreshFare Admin</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

    <style>
        /* --- 1. CORE THEME & CONTAINER FRAMEWORK --- */
        body {
            background: var(--bg);
            color: var(--text, #ffffff);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            margin: 0;
            padding: 0;
        }

        /* Accounts fluidly for your floating top admin-header layout push */
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 120px 24px 60px;
            box-sizing: border-box;
        }

        /* --- 2. HEADER TYPOGRAPHY --- */
        .header-block {
            text-align: center;
            margin-bottom: 35px;
        }

        .page-title {
            font-size: 36px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin: 0 0 6px 0;
        }

        .subtitle {
            color: var(--text-muted);
            font-size: 14.5px;
            font-weight: 500;
            margin: 0;
        }

        /* --- 3. PREMIUM SURFACE CARD --- */
        .form-card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }

        /* --- 4. FORM FIELD FIELDS CONTROLS --- */
        .form-group {
            margin-bottom: 24px;
            display: flex;
            flex-direction: column;
        }

        label {
            display: block;
            margin-bottom: 10px;
            color: var(--text);
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 0.2px;
        }

        input,
        textarea,
        select {
            width: 100%;
            padding: 14px 16px;
            border: 1px solid var(--border);
            background: rgba(255, 255, 255, 0.02);
            color: var(--text);
            border-radius: 12px;
            font-size: 15px;
            font-weight: 500;
            outline: none;
            box-sizing: border-box;
            transition: border-color 0.2s ease, background-color 0.2s ease;
        }

        input::placeholder,
        textarea::placeholder {
            color: var(--text-muted);
            opacity: 0.6;
        }

        input:focus,
        textarea:focus,
        select:focus {
            border-color: var(--primary);
            background: rgba(255, 255, 255, 0.04);
        }

        textarea {
            resize: vertical;
            min-height: 110px;
            font-family: inherit;
        }

        /* Responsive 2-Column Split Row Layout Engine */
        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        /* --- 5. MODERN SQUIRCLE CHECKBOX ALIGNMENT --- */
        .checkbox-group {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 8px 0 32px 0;
            cursor: pointer;
            user-select: none;
        }

        .checkbox-group input {
            width: 20px;
            height: 20px;
            accent-color: var(--primary); /* Keeps brand-unified tracking colors native */
            cursor: pointer;
            margin: 0;
            border-radius: 6px;
        }

        .checkbox-group label {
            margin: 0;
            cursor: pointer;
            font-weight: 600;
        }

        /* --- 6. UNIFIED DUAL ACTION ACCENTS PANEL --- */
        .btn-group {
            display: flex;
            gap: 16px;
        }

        .btn {
            flex: 1;
            padding: 15px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            border: 1px solid transparent;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .submit-btn {
            background: var(--primary);
            color: #ffffff;
        }

        .submit-btn:hover {
            filter: brightness(1.1);
            transform: translateY(-1px);
        }

        .reset-btn {
            background: rgba(255, 255, 255, 0.04);
            border-color: var(--border);
            color: var(--text-muted);
        }

        .reset-btn:hover {
            background: rgba(255, 255, 255, 0.08);
            color: var(--text);
        }

        /* Button Vector Graphics Scale rules */
        .btn-icon {
            width: 16px;
            height: 16px;
            color: inherit;
        }

        /* --- 7. FLUID SMARTPHONE BREAKPOINTS MAPS --- */
        @media(max-width: 768px){
            .container {
                padding: 100px 16px 40px;
            }
            .row {
                grid-template-columns: 1fr;
                gap: 0;
            }
            .form-card {
                padding: 24px;
                border-radius: 20px;
            }
            .btn-group {
                flex-direction: column;
            }
            .page-title {
                font-size: 30px;
            }
        }
    </style>
</head>

<body>

<jsp:include page="admin-header.jsp"/>

<main class="container">

    <header class="header-block">
        <h1 class="page-title">Add Restaurant</h1>
        <p class="subtitle">Deploy and register a new restaurant profile parameters to the active merchant tracking grid.</p>
    </header>

    <div class="form-card">
        <form action="${pageContext.request.contextPath}/AddRestaurantServlet" method="post">

            <div class="form-group">
                <label for="res-name">Restaurant Name</label>
                <input type="text" id="res-name" name="name" placeholder="e.g., The Gourmet Pavilion" required>
            </div>

            <div class="row">
                <div class="form-group">
                    <label for="cuisine-type">Cuisine Target Classification</label>
                    <input type="text" id="cuisine-type" name="cuisineType" placeholder="e.g., Continental, Italian, Indian" required>
                </div>

                <div class="form-group">
                    <label for="del-time">Expected Delivery Duration (mins)</label>
                    <input type="number" id="del-time" name="deliveryTime" min="1" placeholder="e.g., 30" required>
                </div>
            </div>

            <div class="form-group">
                <label for="res-address">Physical Location Address</label>
                <textarea id="res-address" name="address" placeholder="Enter complete venue streets destination details..." required></textarea>
            </div>

            <div class="row">
                <div class="form-group">
                    <label for="res-rating">Initial Performance Rating</label>
                    <input type="number" id="res-rating" name="rating" step="0.1" min="1" max="5" placeholder="e.g., 4.5" required>
                </div>

                <div class="form-group">
                    <label for="image-url">Brand Display Image Asset URL</label>
                    <input type="url" id="image-url" name="restaurantImageURL" placeholder="https://images.unsplash.com/your-brand-photo">
                </div>
            </div>

            <div class="checkbox-group">
                <input type="checkbox" id="is-active" name="isActive" value="true" checked>
                <label for="is-active">Instantly Broadcast Merchant as Active / Open</label>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn submit-btn">
                    <svg class="btn-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 5v14M5 12h14"></path></svg>
                    <span>Add Restaurant</span>
                </button>

                <button type="reset" class="btn reset-btn">
                    <span>Clear Form</span>
                </button>
            </div>

        </form>
    </div>

</main>

</body>
</html>