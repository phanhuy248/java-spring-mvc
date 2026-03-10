<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta
      name="viewport"
      content="width=device-width, initial-scale=1, shrink-to-fit=no"
    />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>Dashboard - SB Admin</title>
    <link href="/css/styles.css" rel="stylesheet" />
    <script
      src="https://use.fontawesome.com/releases/v6.3.0/js/all.js"
      crossorigin="anonymous"
    ></script>
  </head>
  <body class="sb-nav-fixed">
    <jsp:include page="../layout/header.jsp" />
    <div id="layoutSidenav">
      <jsp:include page="../layout/sidebar.jsp" />
      <div id="layoutSidenav_content">
        <main>
          <div class="container-fluid px-4">
            <h1 class="mt-4">Manage Products</h1>
            <ol class="breadcrumb mb-4">
              <li class="breadcrumb-item"><a href="/admin">Dashboard</a></li>
              <li class="breadcrumb-item "><a href="/admin/product">Product</a></li>
              <li class="breadcrumb-item active">Update</li>
            </ol>
          <div class=" mt-5">

    <!-- Header -->
    <div class="container mt-5">
      <div class="row">
        <div class="col-md-6 col-12 mx-auto">
          <h3>Update a Product</h3>
          <hr />
          <form:form
            method="post"
            action="/admin/product/update"
            modelAttribute="updateProduct"
            enctype="multipart/form-data"
            class="row"
          >
            <div class="mb-3 col-12 col-md-6" style="display: none">
              <label class="form-label">Id: </label>
              <form:input
                type="text"
                class="form-control"
                path="id"
                readonly="true"
              />
            </div>
            <div class="mb-3 col-12 col-md-6">
              <c:set var="nameHasBindError"> 
<form:errors path="name" /> 
</c:set> 
              <label class="form-label" for="name">Name:</label>
              <form:input type="text" class="form-control ${not empty nameHasBindError ? 'is-invalid' : ''}" path="name" />
                <form:errors path="name" class="invalid-feedback" />
            </div>
            <div class=" mb-3 col-12 col-md-6">
                <c:set var="priceHasBindError"> 
<form:errors path="price" /> 
</c:set> 
              <label class="form-label" for="price">Price: </label>
              <form:input
                type="number"
                class="form-control ${not empty priceHasBindError ? 'is-invalid' : ''}"
                path="price"
              />
                <form:errors path="price" class="invalid-feedback" />
            </div>
            <div class=" mb-3 col-12 col-md-6">
                <c:set var="detailDescHasBindError"> 
<form:errors path="detailDesc" /> 
</c:set> 
              <label class="form-label" for="detailDesc">Detail description: </label>
              <form:textarea class="form-control ${not empty detailDescHasBindError ? 'is-invalid' : ''}" path="detailDesc" rows="3" />
                <form:errors path="detailDesc" class="invalid-feedback" />
            </div>
            <div class=" mb-3 col-12 col-md-6">
                <c:set var="shortDescHasBindError"> 
<form:errors path="shortDesc" /> 
</c:set> 
              <label class="form-label" for="shortDesc">Short description: </label>
              <form:input type="text" class="form-control ${not empty shortDescHasBindError ? 'is-invalid' : ''}" path="shortDesc" />
                <form:errors path="shortDesc" class="invalid-feedback" />
            </div>
            <div class=" mb-3 col-12 col-md-6">
                <c:set var="quantityHasBindError"> 
<form:errors path="quantity" /> 
</c:set> 
              <label class="form-label" for="quantity">Quantity: </label>
              <form:input type="number" class="form-control ${not empty quantityHasBindError ? 'is-invalid' : ''}" path="quantity" />
                <form:errors path="quantity" class="invalid-feedback" />
            </div>
            <div class=" mb-3 col-12 col-md-6">
              <label for="formFile" class="form-label">Factory: </label>
              <form:select class="form-select" path="factory">
                <form:option value="Apple">Apple</form:option>
                <form:option value="LG">LG</form:option>
                <form:option value="Lenovo">Lenovo</form:option>
                <form:option value="Dell">Dell</form:option>
            </form:select>
            </div>
            <div class=" mb-3 col-12 col-md-6">
              <label for="formFile" class="form-label">Target: </label>
              <form:select class="form-select" path="target">
                <form:option value="Gaming">Gaming</form:option>
                <form:option value="Business">Business</form:option>
                <form:option value="Student">Student</form:option>
                <form:option value="Other">Other</form:option>
            </form:select>
            </div>
            
            <div class=" col-md-6">
              <label for="formFile" class="form-label">Image: </label>
              <input class="form-control" type="file" id="productFile" accept=".png, .jpg, .jpeg" name="productFile"/>
            </div>
            <div class="col-12 mb-3">
    <img 
        id="productPreview"
        src="/images/product/${updateProduct.image}"
        style="max-height:250px;"
        class="img-thumbnail"
        alt="product preview">
</div>
            <div class="d-flex gap-2">
              <button type="submit" class="btn btn-warning">Update</button>
              <a href="/admin/product" class="btn btn-secondary">Cancel</a>
            </div>
          </form:form>
        </div>
      </div>
    </div>

</div>
          
        </main>
        <jsp:include page="../layout/footer.jsp" />
      </div>
    </div>
    <script
      src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
      crossorigin="anonymous"
    ></script>
    <script src="/js/scripts.js"></script>
    <script>
document.getElementById("productFile").addEventListener("change", function(e) {
    if (e.target.files.length > 0) {
        const imgURL = URL.createObjectURL(e.target.files[0]);
        document.getElementById("productPreview").src = imgURL;
    }
});
</script>
  </body>
</html>
