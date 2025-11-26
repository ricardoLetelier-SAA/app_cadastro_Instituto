import processing.core.PApplet;

public class Button extends UIElement {
    private String label;
    private int fillColor, textColor;

    public Button(PApplet p, float x, float y, float w, float h, String label) {
        super(p, x, y, w, h);
        this.label = label;
        this.fillColor = p.color(100, 150, 200);
        this.textColor = p.color(255);
    }

    @Override
    public void display() {
        p.fill(fillColor);
        p.rect(x, y, w, h);
        p.fill(textColor);
        p.textAlign(p.CENTER, p.CENTER);
        p.textSize(16);
        p.text(label, x + w/2, y + h/2);
    }

    @Override
    public boolean isMouseOver() {
        return p.mouseX > x && p.mouseX < x + w && p.mouseY > y && p.mouseY < y + h;
    }
}
