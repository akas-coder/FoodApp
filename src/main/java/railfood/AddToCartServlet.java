package railfood;
import java.io.IOException;
import java.util.*;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class AddToCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String item = request.getParameter("item");
        String price = request.getParameter("price");

        HttpSession session = request.getSession();
        List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        Map<String, String> cartItem = new HashMap<>();
        cartItem.put("item", item);
        cartItem.put("price", price);
        cart.add(cartItem);

        session.setAttribute("cart", cart);
        response.sendRedirect("myOrders.jsp");
    }
}
