package codepourmoi.servlet;


import codepourmoi.classe.Utilisateur;
import codepourmoi.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


@WebServlet(name = "AuthServlet", urlPatterns = {"/connexion"})
public class AuthServlet extends HttpServlet {
  
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/connexion.jsp")
       .forward(request, response);
    }
    
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("inscription".equals(action)) {
            String nom = request.getParameter("nom");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (nom == null || nom.isBlank()
                    || email == null || email.isBlank()
                    || password == null || password.isEmpty()) {
                request.setAttribute("erreur", "Veuillez remplir tous les champs d'inscription.");
                request.getRequestDispatcher("/WEB-INF/identification.jsp").forward(request, response);
                return;
            }

            Utilisateur utilisateur = new Utilisateur();
            utilisateur.setNom(nom.trim());
            utilisateur.setMail(email.trim());
            utilisateur.setMotDePasse(PasswordUtil.crypter(password));
            utilisateur.setRole("Visiteur");

            identificationService.ajouter(utilisateur);

            HttpSession ancienneSession = request.getSession(false);
            if (ancienneSession != null) {
                ancienneSession.invalidate();
            }

            HttpSession session = request.getSession(true);
            session.setAttribute("utilisateurId", utilisateur.getId());
            session.setAttribute("nom", utilisateur.getNom());
            session.setAttribute("email", utilisateur.getMail());
            session.setAttribute("role", utilisateur.getRole());

            request.setAttribute("livres", livreService.listerTous());
            request.getRequestDispatcher("/WEB-INF/livres.jsp").forward(request, response);
            return;
        }

        // Connexion par défaut (quand action == "connexion" ou null depuis le formulaire)
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Identifiant utilisateur = authService.authentifier(email, password);
        if (utilisateur == null) {
            request.setAttribute("erreur", "Email ou mot de passe incorrect.");
            request.getRequestDispatcher("/WEB-INF/identification.jsp").forward(request, response);
            return;
        }

        HttpSession ancienneSession = request.getSession(false);
        if (ancienneSession != null) {
            ancienneSession.invalidate();
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("utilisateurId", utilisateur.getId());
        session.setAttribute("nom", utilisateur.getNom());
        session.setAttribute("email", utilisateur.getMail());
        session.setAttribute("role", utilisateur.getRole());

        request.setAttribute("livres", livreService.listerTous());
        request.getRequestDispatcher("/WEB-INF/livres.jsp").forward(request, response);
    }
}
    
}
