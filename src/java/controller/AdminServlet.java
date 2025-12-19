/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.UUID;
import model.User;

/**
 *
 * @author HP
 */
@WebServlet(name = "AdminServlet", urlPatterns = {"/admin"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,   // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class AdminServlet extends HttpServlet {
    
    private static final String UPLOAD_DIR = "assets/images/";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra quyền admin
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !user.getRole().equals("admin")) {
            response.sendRedirect("login");
            return;
        }

        // Lấy danh sách sản phẩm và categories
        request.setAttribute("listProduct", Database.getProductsDao().findAll());
        request.setAttribute("listCategory", Database.getCategoryDao().findAll());

        // Nếu có id_product, lấy thông tin sản phẩm để sửa
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                request.setAttribute("editProduct", Database.getProductsDao().findProduct(id));
            } catch (NumberFormatException e) {
                // Ignore
            }
        }

        request.getRequestDispatcher("./views/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra quyền admin
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !user.getRole().equals("admin")) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addProduct(request);
        } else if ("update".equals(action)) {
            updateProduct(request);
        } else if ("delete".equals(action)) {
            deleteProduct(request);
        }

        response.sendRedirect("admin");
    }

    private void addProduct(HttpServletRequest request) {
        try {
            int id_category = Integer.parseInt(request.getParameter("id_category"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            boolean status = request.getParameter("status") != null;

            // Validate input
            if (name == null || name.trim().isEmpty()) {
                request.getSession().setAttribute("error", "Tên sản phẩm không được để trống!");
                return;
            }
            if (price < 0) {
                request.getSession().setAttribute("error", "Giá sản phẩm phải lớn hơn hoặc bằng 0!");
                return;
            }

            // Xử lý upload ảnh
            String imagePath = handleImageUpload(request, null);
            if (imagePath == null) {
                request.getSession().setAttribute("error", "Vui lòng chọn ảnh sản phẩm!");
                return;
            }

            Database.getProductsDao().insertProduct(id_category, quantity, imagePath, name, price, status);
            request.getSession().setAttribute("message", "Thêm sản phẩm thành công!");
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "Lỗi định dạng số: " + e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Lỗi khi thêm sản phẩm: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void updateProduct(HttpServletRequest request) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int id_category = Integer.parseInt(request.getParameter("id_category"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            boolean status = request.getParameter("status") != null;

            // Lấy sản phẩm cũ để giữ ảnh nếu không upload ảnh mới
            String oldImagePath = null;
            try {
                var oldProduct = Database.getProductsDao().findProduct(id);
                if (oldProduct != null) {
                    oldImagePath = oldProduct.getImage();
                }
            } catch (Exception e) {
                // Ignore
            }

            // Xử lý upload ảnh (nếu có upload ảnh mới)
            String imagePath = handleImageUpload(request, oldImagePath);
            if (imagePath == null) {
                imagePath = oldImagePath; // Giữ ảnh cũ nếu không upload ảnh mới
            }

            Database.getProductsDao().updateProduct(id, id_category, quantity, imagePath, name, price, status);
            request.getSession().setAttribute("message", "Cập nhật sản phẩm thành công!");
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Lỗi khi cập nhật sản phẩm: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void deleteProduct(HttpServletRequest request) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Database.getProductsDao().deleteProduct(id);
            request.getSession().setAttribute("message", "Xóa sản phẩm thành công!");
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Lỗi khi xóa sản phẩm: " + e.getMessage());
        }
    }

    /**
     * Xử lý upload ảnh
     * @param request HttpServletRequest
     * @param oldImagePath Đường dẫn ảnh cũ (nếu có, để xóa khi upload ảnh mới)
     * @return Đường dẫn ảnh đã lưu, hoặc null nếu không có file upload
     */
    private String handleImageUpload(HttpServletRequest request, String oldImagePath) throws IOException, ServletException {
        Part filePart = request.getPart("imageFile");
        
        // Kiểm tra xem có file được upload không
        if (filePart == null || filePart.getSize() == 0) {
            return null;
        }

        String fileName = filePart.getSubmittedFileName();
        if (fileName == null || fileName.isEmpty()) {
            return null;
        }

        // Kiểm tra định dạng file
        String contentType = filePart.getContentType();
        if (contentType == null || !contentType.startsWith("image/")) {
            request.getSession().setAttribute("error", "File phải là định dạng ảnh (jpg, png, gif, etc.)!");
            return null;
        }

        // Tạo tên file duy nhất để tránh trùng lặp
        String fileExtension = "";
        int lastDotIndex = fileName.lastIndexOf('.');
        if (lastDotIndex > 0) {
            fileExtension = fileName.substring(lastDotIndex);
        }
        String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

        // Lấy đường dẫn thực tế của thư mục web
        String appPath = request.getServletContext().getRealPath("");
        if (appPath == null) {
            // Nếu getRealPath trả về null, dùng đường dẫn tương đối
            appPath = request.getServletContext().getResource("/").getPath();
        }
        String uploadPath = appPath + UPLOAD_DIR.replace("/", File.separator);
        
        // Tạo thư mục nếu chưa tồn tại
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // Lưu file
        File file = new File(uploadDir, uniqueFileName);
        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }

        // Xóa ảnh cũ nếu có
        if (oldImagePath != null && !oldImagePath.isEmpty()) {
            try {
                // Xử lý cả đường dẫn có subfolder và không có subfolder
                String oldPath = oldImagePath;
                if (!oldPath.startsWith("assets/images/") && !oldPath.startsWith(UPLOAD_DIR)) {
                    oldPath = UPLOAD_DIR + oldPath;
                }
                File oldFile = new File(appPath + oldPath.replace("/", File.separator));
                if (oldFile.exists() && oldFile.isFile()) {
                    oldFile.delete();
                }
            } catch (Exception e) {
                // Ignore nếu không xóa được ảnh cũ
            }
        }

        // Trả về tên file để lưu vào database (lưu trực tiếp trong thư mục images/)
        return uniqueFileName;
    }
}


