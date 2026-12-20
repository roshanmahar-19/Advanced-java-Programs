// program 2
import java.awt.*;
import java.awt.event.*;

	public class KeyboardEventExample extends Frame  implements KeyListener{
		
		String msg = "";
		int x = 50,y = 100;
		
		public KeyboardEventExample() {
			
			addKeyListener(this);
			setTitle("Keyboard Event Example");
			setSize(400,300);
			setVisible(true);
			
			addWindowListener(new WindowAdapter() {
				public void windowClosiing(WindowEvent we) {
					dispose();
				}
			});
		}
		public void KeyPessed(KeyEvent e) {
			msg = "Key Pessed : "+e.getKeyText(e.getKeyCode());
			repaint();
		}
		public void KeyReleased(KeyEvent e) {
			msg = "Key Released: "+e.getKeyText(e.getKeyCode());
			repaint();
		}
		public void KeyTyped(KeyEvent e) {
			msg = "Key Typed : "+e.getKeyChar();
			repaint();
		}
		public void paint(Graphics g) {
			g.drawString(msg,x,y);
		}
		public static void main(String args[]) {
			new KeyboardEventExample();
		}
	}