<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<!-- Success Message Alert -->
<c:if test="${checkoutSuccess != null}">
    <div class="alert alert-success alert-dismissible fade show" role="alert" 
         style="background-color: #2C2C2C; border: 2px solid #4CAF50; color: #4CAF50; margin: 20px auto; max-width: 1200px; border-radius: 10px;">
        <strong>✓ Thành công!</strong> ${checkoutSuccess}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close" 
                style="filter: brightness(0) invert(1);"></button>
    </div>
    <%
        // Remove message from session after displaying
        session.removeAttribute("checkoutSuccess");
    %>
</c:if>

<c:import url="../inc/jumbotron.jsp" />
<c:import url="../inc/body.jsp" />
<c:import url="../inc/footer.jsp" />
<!-- Chat Box - Direct include for testing -->
<c:import url="/inc/_chatbox.jsp" />


