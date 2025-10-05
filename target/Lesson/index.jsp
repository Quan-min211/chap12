<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="SQL Gateway"/>
</jsp:include>

<h2 class="main-title">SQL Gateway</h2>

<form action="sqlGateway" method="post">
    <div class="mb-3">
        <label for="sqlStatement" class="form-label">SQL Statement</label>
        <textarea id="sqlStatement" name="sqlStatement" class="form-control" rows="6"
                  placeholder="SELECT * FROM users;">${sqlStatement}</textarea>
    </div>
    <button type="submit" class="btn btn-primary">Thực thi</button>
</form>

<c:if test="${not empty sqlResult}">
    <div class="mt-4">
        <h5>Kết quả:</h5>
        <div class="table-responsive border p-3 bg-light" style="font-family: monospace; white-space: pre;">${sqlResult}</div>
    </div>
</c:if>

<jsp:include page="/common/footer.jsp"/>