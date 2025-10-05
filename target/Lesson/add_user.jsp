<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Add New User"/>
</jsp:include>

<h2 class="main-title">Add New User</h2>

<form action="userAdmin" method="post">
    <input type="hidden" name="action" value="add_user">
    <div class="mb-3">
        <label for="email" class="form-label">Email</label>
        <input type="email" id="email" name="email" class="form-control" required>
    </div>
    <div class="mb-3">
        <label for="firstName" class="form-label">First Name</label>
        <input type="text" id="firstName" name="firstName" class="form-control" required>
    </div>
    <div class="mb-3">
        <label for="lastName" class="form-label">Last Name</label>
        <input type="text" id="lastName" name="lastName" class="form-control" required>
    </div>
    <div class="mt-4">
        <button type="submit" class="btn btn-success">Add User</button>
        <a href="userAdmin" class="btn btn-secondary">Back to List</a>
    </div>
</form>

<jsp:include page="/common/footer.jsp"/>