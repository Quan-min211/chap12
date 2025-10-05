<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="User Management"/>
</jsp:include>

<h2 class="main-title">User List</h2>

<c:if test="${not empty message}">
    <div class="alert alert-info">${message}</div>
</c:if>

<div class="mb-3 text-end">
    <a href="add_user.jsp" class="btn btn-success">Add New User</a>
</div>

<table class="table table-bordered table-striped table-hover">
    <thead class="table-dark">
    <tr>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th colspan="2" class="text-center">Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="user" items="${users}">
        <tr>
            <td>${user.firstName}</td>
            <td>${user.lastName}</td>
            <td>${user.email}</td>
            <td class="text-center"><a href="userAdmin?action=display_user&email=${user.email}" class="btn btn-info btn-sm">Update</a></td>
            <td class="text-center"><a href="userAdmin?action=delete_user&email=${user.email}" class="btn btn-danger btn-sm"
                   onclick="return confirm('Are you sure you want to delete this user?')">Delete</a></td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<jsp:include page="/common/footer.jsp"/>