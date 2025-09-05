package railfood;

import java.util.*;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class BuyNowServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Simulate a purchase processing and clear the cart after buying
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException,  IOException {
        // Get item details from form submission
        String item = request.getParameter("item");
        String price = request.getParameter("price");

        HttpSession session = request.getSession();

        // Create a new "cart" list with only this item for the buy now purchase
        List<Map<String, String>> buyNowList = new ArrayList<>();

        Map<String, String> purchaseItem = new HashMap<>();
        purchaseItem.put("item", item);
        purchaseItem.put("price", price);

        buyNowList.add(purchaseItem);

        // Here, you can add real purchase logic: payment, order persistence, etc.
        // For now, simulate purchase success and clear the main cart:
        session.removeAttribute("cart");  // Clear the regular cart

        // Optionally, store the last purchase or pass it to confirmation page:
        session.setAttribute("lastPurchase", buyNowList);

        // Redirect to a purchase confirmation page or orders page
        response.sendRedirect("purchasepage.jsp");
    }
}