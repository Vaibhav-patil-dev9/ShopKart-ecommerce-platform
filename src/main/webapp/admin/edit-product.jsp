<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ProductDAO, model.Product" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);
%>

<%@ include file="include/header.jsp"%>
<%@ include file="include/sidebar.jsp"%>

<div class="content-area">

    <h2 class="page-title">Edit Product</h2>

    <form action="${pageContext.request.contextPath}/UpdateProductServlet"
          method="post"
          enctype="multipart/form-data">

        <input type="hidden" name="id" value="<%=p.getId()%>">

        <div class="edit-layout">

            <!-- LEFT : IMAGES -->
            <div class="image-panel">
                <h4>Images</h4>

                <div class="img-row">
                    <img src="../product-images/<%=p.getImage1()%>">
                    <input type="file" name="image1">
                </div>

                <div class="img-row">
                    <img src="../product-images/<%=p.getImage2()%>">
                    <input type="file" name="image2">
                </div>

                <div class="img-row">
                    <img src="../product-images/<%=p.getImage3()%>">
                    <input type="file" name="image3">
                </div>
            </div>

            <!-- RIGHT : FORM -->
            <div class="form-panel">

                <div class="field">
                    <label>Product Name</label>
                    <input type="text" name="name" value="<%=p.getName()%>" required>
                </div>

                <div class="field">
                    <label>Brand</label>
                    <input type="text" name="brand" value="<%=p.getBrand()%>" required>
                </div>

                <div class="row">
                    <div class="field">
                        <label>Category</label>
                        <input type="text" name="category" value="<%=p.getCategory()%>" required>
                    </div>
                    <div class="field">
                        <label>Subcategory</label>
                        <input type="text" name="subcategory" value="<%=p.getSubcategory()%>">
                    </div>
                </div>

                <div class="row">
                    <div class="field">
                        <label>Price (₹)</label>
                        <input type="number" name="price" value="<%=p.getPrice()%>" required>
                    </div>
                    <div class="field">
                        <label>Discount (₹)</label>
                        <input type="number" name="discount_price" value="<%=p.getDiscountPrice()%>">
                    </div>
                    <div class="field">
                        <label>Quantity</label>
                        <input type="number" name="quantity" value="<%=p.getQuantity()%>" required>
                    </div>
                </div>

                <div class="field">
                    <label>Description</label>
                    <textarea name="description"><%=p.getDescription()%></textarea>
                </div>

                <div class="field">
                    <label>Specifications</label>
                    <textarea name="specifications"><%=p.getSpecifications()%></textarea>
                </div>

                <button class="save-btn">Update Product</button>
            </div>

        </div>
    </form>

</div>

<style>
/* PAGE */
.content-area {
    padding: 30px;
    background: #f8fafc;
}

.page-title {
    font-size: 22px;
    margin-bottom: 20px;
}

/* LAYOUT */
.edit-layout {
    display: grid;
    grid-template-columns: 280px 1fr;
    gap: 30px;
}

/* IMAGE PANEL */
.image-panel {
    background: #ffffff;
    border: 1px solid #e2e8f0;
    padding: 16px;
}

.image-panel h4 {
    font-size: 16px;
    margin-bottom: 12px;
}

.img-row {
    margin-bottom: 14px;
}

.img-row img {
    width: 100%;
    height: 120px;
    object-fit: contain;
    background: #f1f5f9;
    border: 1px solid #e2e8f0;
    margin-bottom: 6px;
}

/* FORM */
.form-panel {
    background: #ffffff;
    border: 1px solid #e2e8f0;
    padding: 20px;
}

.field {
    margin-bottom: 14px;
}

label {
    font-size: 13px;
    font-weight: 600;
    display: block;
    margin-bottom: 4px;
}

input, textarea {
    width: 100%;
    padding: 8px 10px;
    font-size: 14px;
    border: 1px solid #cbd5f5;
}

textarea {
    min-height: 70px;
}

/* ROW */
.row {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
    gap: 12px;
}

/* BUTTON */
.save-btn {
    margin-top: 10px;
    padding: 10px;
    width: 100%;
    background: #1e293b;
    color: white;
    border: none;
    font-size: 15px;
    cursor: pointer;
}

.save-btn:hover {
    background: #0f172a;
}

/* MOBILE */
@media(max-width: 900px) {
    .edit-layout {
        grid-template-columns: 1fr;
    }
}
</style>

<%@ include file="include/footer.jsp" %>
