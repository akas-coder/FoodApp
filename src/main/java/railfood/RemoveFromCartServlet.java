package railfood;
import java.io.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.util.*;
@WebServlet("/RemoveFromCartServlet")
public class RemoveFromCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String itemNameToRemove = request.getParameter("itemName");

        HttpSession session = request.getSession();
        List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");

        if (cart != null) {
            Iterator<Map<String, String>> iterator = cart.iterator();
            while (iterator.hasNext()) {
                Map<String, String> item = iterator.next();
                if (item.get("item").equals(itemNameToRemove)) {
                    iterator.remove();
                    break; // remove only one occurrence
                }
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("myOrders.jsp");
    }
}