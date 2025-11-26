import processing.core.PApplet;

public abstract class UIElement {
    protected PApplet p;
    protected float x, y, w, h;

    public UIElement(PApplet p, float x, float y, float w, float h) {
        this.p = p;
        this.x = x;
        this.y = y;
        this.w = w;
        this.h = h;
    }

    public abstract void display();
    public abstract boolean isMouseOver();
}
