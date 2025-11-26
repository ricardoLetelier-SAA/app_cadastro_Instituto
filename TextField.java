import processing.core.PApplet;

public class TextField extends UIElement {
    private String text;
    private String hint;
    private boolean focused;
    private int borderColor, fillColor, textColor, hintColor;

    public TextField(PApplet p, float x, float y, float w, float h, String hint) {
        super(p, x, y, w, h);
        this.hint = hint;
        this.text = "";
        this.focused = false;
        this.borderColor = p.color(150);
        this.fillColor = p.color(255);
        this.textColor = p.color(0);
        this.hintColor = p.color(180);
    }

    @Override
    public void display() {
        p.stroke(borderColor);
        p.fill(fillColor);
        p.rect(x, y, w, h);

        p.fill(textColor);
        p.textAlign(p.LEFT, p.CENTER);
        p.textSize(16);

        if (text.isEmpty() && !focused) {
            p.fill(hintColor);
            p.text(hint, x + 5, y + h/2);
        } else {
            p.fill(textColor);
            p.text(text, x + 5, y + h/2);
        }
    }

    @Override
    public boolean isMouseOver() {
        return p.mouseX > x && p.mouseX < x + w && p.mouseY > y && p.mouseY < y + h;
    }

    public void keyPressed(char key) {
        if (focused) {
            if (key == p.BACKSPACE) {
                if (text.length() > 0) {
                    text = text.substring(0, text.length() - 1);
                }
            } else if (p.textWidth(text + key) < w - 10 && key != p.ENTER && key != p.TAB) { // Simple width check
                text += key;
            }
        }
    }

    public void mousePressed() {
        focused = isMouseOver();
        if (focused) {
            borderColor = p.color(0, 100, 200); // Highlight when focused
        } else {
            borderColor = p.color(150);
        }
    }

    public String getText() {
        return text;
    }

    public void setText(String newText) {
        this.text = newText;
    }

    public boolean isFocused() {
        return focused;
    }
}
