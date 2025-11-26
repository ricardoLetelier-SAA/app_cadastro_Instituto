import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.List;

public class DBManager {

    private static final String URL = "jdbc:sqlite:/home/ubuntu/processing_app/data/database.db";

    public static void init() {
        try (Connection conn = DriverManager.getConnection(URL);
             Statement stmt = conn.createStatement()) {
            // Tabela de Moradores
            String sqlMoradores = "CREATE TABLE IF NOT EXISTS moradores (" +
                                " id INTEGER PRIMARY KEY AUTOINCREMENT," +
                                " nome TEXT NOT NULL," +
                                " endereco TEXT NOT NULL," +
                                " cidade TEXT NOT NULL" +
                                ");";
            stmt.execute(sqlMoradores);

            // Tabela de Cestas Básicas
            String sqlCestas = "CREATE TABLE IF NOT EXISTS cestas (" +
                             " id INTEGER PRIMARY KEY AUTOINCREMENT," +
                             " morador_id INTEGER," +
                             " data_retirada TEXT NOT NULL," +
                             " FOREIGN KEY(morador_id) REFERENCES moradores(id)" +
                             ");";
            stmt.execute(sqlCestas);

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    public static void addMorador(Morador morador) {
        String sql = "INSERT INTO moradores(nome, endereco, cidade) VALUES(?,?,?)";
        try (Connection conn = DriverManager.getConnection(URL);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, morador.nome);
            pstmt.setString(2, morador.endereco);
            pstmt.setString(3, morador.cidade);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    public static List<Morador> getAllMoradores() {
        List<Morador> moradores = new ArrayList<>();
        String sql = "SELECT id, nome, endereco, cidade FROM moradores";

        try (Connection conn = DriverManager.getConnection(URL);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                moradores.add(new Morador(
                        rs.getInt("id"),
                        rs.getString("nome"),
                        rs.getString("endereco"),
                        rs.getString("cidade")));
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return moradores;
    }

    public static Morador getMoradorById(int id) {
        String sql = "SELECT id, nome, endereco, cidade FROM moradores WHERE id = ?";
        try (Connection conn = DriverManager.getConnection(URL);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return new Morador(
                        rs.getInt("id"),
                        rs.getString("nome"),
                        rs.getString("endereco"),
                        rs.getString("cidade"));
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return null;
    }

    public static boolean moradorExists(int id) {
        String sql = "SELECT COUNT(*) FROM moradores WHERE id = ?";
        try (Connection conn = DriverManager.getConnection(URL);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return false;
    }

    public static void addCestaBasica(CestaBasica cesta) {
        String sql = "INSERT INTO cestas(morador_id, data_retirada) VALUES(?,?)";
        try (Connection conn = DriverManager.getConnection(URL);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, cesta.moradorId);
            pstmt.setString(2, cesta.dataRetirada);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    public static List<CestaBasica> getCestasBasicasByMoradorId(int moradorId) {
        List<CestaBasica> cestas = new ArrayList<>();
        String sql = "SELECT id, morador_id, data_retirada FROM cestas WHERE morador_id = ?";

        try (Connection conn = DriverManager.getConnection(URL);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, moradorId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                cestas.add(new CestaBasica(
                        rs.getInt("id"),
                        rs.getInt("morador_id"),
                        rs.getString("data_retirada")));
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return cestas;
    }

    public static List<CestaBasica> getAllCestasBasicas() {
        List<CestaBasica> cestas = new ArrayList<>();
        String sql = "SELECT id, morador_id, data_retirada FROM cestas";

        try (Connection conn = DriverManager.getConnection(URL);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                cestas.add(new CestaBasica(
                        rs.getInt("id"),
                        rs.getInt("morador_id"),
                        rs.getString("data_retirada")));
            }
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return cestas;
    }
}
