// program 1
import java.awt.*;
import java.awt.event.*;

	public class MouseAdapterExample extends Frame {
	Label label;
	
		MouseAdapterExample(){
			
			setTitle("Mouse Event with Adqapter class");
			setSize(400,300);
			setLayout(null);
			
			label = new label("Perfrom Mouse Action");
			label.setBounds(100, 100, 250, 30);
			add(label);
			
			
		addMouseListener(new MouseAdapter() {
			public void mousePressed(MouseEvent e) {
				label.setText("Mouse Pressed at("+e.getX()+","+e.getY()+")");
			}
			
			public void mouseReleased(MouseEvent e) {
				label.setText("Mouse Release at("+e.getX()+","+e.getY()+")");
			}
			
		});
		
		addMouseMotionListener(new MouseMotionAdapter() {
			public void mouseMoved(MouseEvent e) {
				label.setText("Mouse Moved at("+e.getX()+","+e.getY()+")");
			}
		});
		
		addWindowListener(new WindowAdapter() {
			public void windowclosing(WindowEvent e) {
				dispose();
			}
		});
			
		}
		public static void main(String args[]) {
			new MouseAdapterExample();
		}
	}