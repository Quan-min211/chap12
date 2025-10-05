<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Update User"/>
</jsp:include>

<h2 class="main-title">Update User Information</h2>

<form action="userAdmin" method="post">
    <input type="hidden" name="action" value="update_user">
    <div class="mb-3">
        <label class="form-label">Email</label>
        <input type="email" class="form-control" value="${user.email}" readonly>
        <%-- Thêm một input ẩn để gửi email đi vì trường readonly không được gửi --%>
        <input type="hidden" name="email" value="${user.email}">
    </div>
    <div class="mb-3">
        <label for="firstName" class="form-label">First Name</label>
        <input type="text" id="firstName" name="firstName" class="form-control" value="${user.firstName}" required>
    </div>
    <div class="mb-3">
        <label for="lastName" class="form-label">Last Name</label>
        <input type="text" id="lastName" name="lastName" class="form-control" value="${user.lastName}" required>
    </div>
    <div class="mt-4">
        <button type="submit" class="btn btn-primary">Update User</button>
        <a href="userAdmin" class="btn btn-secondary">Back to List</a>
    </div>
</form>

<jsp:include page="/common/footer.jsp"/>