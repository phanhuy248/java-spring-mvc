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
            <h1 class="mt-4">Manage Users</h1>
            <ol class="breadcrumb mb-4">
              <li class="breadcrumb-item"><a href="/admin">Dashboard</a></li>
              <li class="breadcrumb-item "><a href="/admin/user">User</a></li>
              <li class="breadcrumb-item active">Update</li>
            </ol>
          <div class=" mt-5">

    <!-- Header -->
    <div class="container mt-5">
      <div class="row">
        <div class="col-md-6 col-12 mx-auto">
          <h3>Update a User</h3>
          <hr />
          <form:form
            method="post"
            action="/admin/user/update"
            modelAttribute="updateUser"
            class="row"
            enctype="multipart/form-data"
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
              <c:set var="emailHasBindError"> 
<form:errors path="email" /> 
</c:set> 
              <label class="form-label">Email:</label>
              <form:input type="email" class="form-control ${not empty emailHasBindError ? 'is-invalid' : ''}" path="email" readonly = "true" />
              <form:errors path="email" class="invalid-feedback" />
            </div>
            
            <div class="mb-3 col-12 col-md-6">
              <c:set var="phoneHasBindError"> 
<form:errors path="phone" /> 
</c:set> 
              <label class="form-label">Phone Number: </label>
              <form:input type="text" class="form-control ${not empty phoneHasBindError ? 'is-invalid' : ''}" path="phone" />
              <form:errors path="phone" class="invalid-feedback" />
            </div>
            <div class="mb-3 col-12 col-md-6">
              <c:set var="fullNameHasBindError"> 
<form:errors path="fullName" /> 
</c:set> 
              <label class="form-label">Full Name: </label>
              <form:input type="text" class="form-control ${not empty fullNameHasBindError ? 'is-invalid' : ''}" path="fullName" />
              <form:errors path="fullName" class="invalid-feedback" />
            </div>
            <div class="mb-3 col-12 col-md-6">
              <c:set var="addressHasBindError"> 
<form:errors path="address" /> 
</c:set> 
              <label class="form-label">Address: </label>
              <form:input type="text" class="form-control ${not empty addressHasBindError ? 'is-invalid' : ''}" path="address" />
              <form:errors path="address" class="invalid-feedback" />
            </div>
            <div class="mb-3 col-12 col-md-6">
              <label for="formFile" class="form-label">Role: </label>
              <form:select class="form-select" path="role.name">
                <form:option value="ADMIN">ADMIN</form:option>
                <form:option value="USER">USER</form:option>
            </form:select>
            </div>
            
            <div class="mb-3 col-12 col-md-6">
              <label for="formFile" class="form-label">Avatar: </label>
              <input class="form-control" type="file" id="avatarFile" accept=".png, .jpg, .jpeg" name="huyphanFile"/>
            </div>
            <div class="col-12 mb-3">
    <div class="col-12 mb-3">
    <img 
        id="avatarPreview"
        src="/images/avatar/${updateUser.avatar}"
        style="max-height:250px;"
        class="img-thumbnail"
        alt="avatar preview">
</div>
</div>
            <div class="d-flex gap-2">
              <button type="submit" class="btn btn-warning">Update</button>
              <a href="/admin/user" class="btn btn-secondary">Cancel</a>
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
document.getElementById("avatarFile").addEventListener("change", function(e) {
    if (e.target.files.length > 0) {
        const imgURL = URL.createObjectURL(e.target.files[0]);
        document.getElementById("avatarPreview").src = imgURL;
    }
});
</script>
  </body>
</html>
