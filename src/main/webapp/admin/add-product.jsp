<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="include/header.jsp" %>
<%@ include file="include/sidebar.jsp" %>

<div class="content-area">

    <div class="page-header">
        <h3>Add Product</h3>
    </div>

    <form action="${pageContext.request.contextPath}/AddProductServlet"
          method="post"
          enctype="multipart/form-data"
          class="compact-form">

        
        <div class="row">
            <div>
                <label>Name *</label>
                <input type="text" name="name" required>
            </div>
            <div>
                <label>Brand</label>
                <input type="text" name="brand">
            </div>
        </div>

        
        <div class="row">
            <div>
                <label>Category *</label>
                <select name="category" required>
                    <option disabled selected>Select</option>
                    <option>Mobiles</option>
                    <option>Laptops</option>
                    <option>Tablets</option>
                    <option>Smart Watches</option>
                    <option>Electronics</option>
                </select>
            </div>
            <div>
                <label>Subcategory</label>
                <input type="text" name="subcategory">
            </div>
            <div>
                <label>SKU *</label>
                <input type="text" name="sku" required>
            </div>
        </div>

        
        <div class="row">
            <div>
                <label>Price (₹) *</label>
                <input type="number" step="0.01" name="price" required>
            </div>
            <div>
                <label>Discount (₹)</label>
                <input type="number" step="0.01" name="discount_price">
            </div>
            <div>
                <label>Qty *</label>
                <input type="number" name="quantity" required>
            </div>
        </div>

        
        <div class="row full">
            <div>
                <label>Description *</label>
                <textarea name="description" rows="2" required></textarea>
            </div>
        </div>

        
        <div class="row full">
            <div>
                <label>Specifications</label>
                <textarea name="specifications" rows="2"></textarea>
            </div>
        </div>

        
        <div class="row">
            <div>
                <label>Main Image *</label>
                <input type="file" name="image1" required>
            </div>
            <div>
                <label>Image 2</label>
                <input type="file" name="image2">
            </div>
            <div>
                <label>Image 3</label>
                <input type="file" name="image3">
            </div>
        </div>

        
        <div class="form-action">
            <button type="submit">Save Product</button>
        </div>

    </form>

</div>

<style>
/* ---------- PAGE ---------- */
.content-area {
    padding: 20px;
    background: #f8fafc;
}

.page-header h3 {
    font-weight: 600;
    margin-bottom: 16px;
}

/* ---------- FORM ---------- */
.compact-form {
    background: #ffffff;
    padding: 18px;
    border-radius: 10px;
    box-shadow: 0 6px 18px rgba(15,23,42,0.12);
}

/* ---------- ROWS ---------- */
.row {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 12px;
    margin-bottom: 12px;
}

.row.full {
    grid-template-columns: 1fr;
}

/* ---------- INPUT ---------- */
label {
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 4px;
    display: block;
}

input,
select,
textarea {
    width: 100%;
    padding: 7px 9px;
    font-size: 13px;
    border-radius: 6px;
    border: 1px solid #cbd5f5;
}

textarea {
    resize: none;
}

input:focus,
select:focus,
textarea:focus {
    outline: none;
    border-color: #2563eb;
}

/* ---------- ACTION ---------- */
.form-action {
    text-align: right;
    margin-top: 10px;
}

.form-action button {
    background: #1e293b;
    color: white;
    border: none;
    padding: 8px 18px;
    font-size: 14px;
    border-radius: 8px;
    cursor: pointer;
}

.form-action button:hover {
    background: #0f172a;
}

/* ---------- RESPONSIVE ---------- */
@media (max-width: 900px) {
    .row {
        grid-template-columns: 1fr;
    }
}
</style>

<%@ include file="include/footer.jsp" %>
