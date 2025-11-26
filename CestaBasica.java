public class CestaBasica {
    public int id;
    public int moradorId;
    public String dataRetirada;

    public CestaBasica(int moradorId, String dataRetirada) {
        this.moradorId = moradorId;
        this.dataRetirada = dataRetirada;
    }

    public CestaBasica(int id, int moradorId, String dataRetirada) {
        this.id = id;
        this.moradorId = moradorId;
        this.dataRetirada = dataRetirada;
    }
}
