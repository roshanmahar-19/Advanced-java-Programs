//program 3
import java.awt.*;
import java.awt.event.*; 

public class BasicCalculator extends Frame implements ActionListener {
	
	TextField num1, num2, result;
	Button add, sub, mul, div, clear;
	
	public BasicCalculator() {
		
		setTitle("Basic Calculator");
		setSize(300, 200);
		setLayout(new GridLayout(6, 2)); // Fixed layout to fit all 11 components neatly
		
		Label label1 = new Label("Number 1:");    
		Label label2 = new Label("Number 2:");      
		Label label3 = new Label("Result:"); 
		
		num1 = new TextField();  
		num2 = new TextField();       
		result = new TextField();     
		result.setEditable(false); 
		 
		add = new Button("+");   
		sub = new Button("-");       
		mul = new Button("*");     
		div = new Button("/");   
		clear = new Button("Clear"); 
		 
		// Register ActionListeners so the buttons actually work
		add.addActionListener(this);
		sub.addActionListener(this);
		mul.addActionListener(this);
		div.addActionListener(this);
		clear.addActionListener(this);
		 
		add(label1);        
		add(num1);        
		 
		add(label2);      
		add(num2);        
		 
		add(label3); 
		add(result);     
		 
		add(add);     
		add(sub);     
		 
		add(mul);      
		add(div);     
		add(clear);     
		 
		setVisible(true); 
		 
		addWindowListener(new WindowAdapter() {     
			public void windowClosing(WindowEvent we) {         
				dispose();      
				System.exit(0);         
			}    
		}); 
	}
	
	public void actionPerformed(ActionEvent e) {
		// Clear bypasses the number validation check
		if (e.getSource() == clear) {    
			num1.setText("");        
			num2.setText("");      
			result.setText(""); 
			return;
		}

		try {
			double a = Double.parseDouble(num1.getText());   
			double b = Double.parseDouble(num2.getText()); 
			 
			if (e.getSource() == add) {         
				result.setText(String.valueOf(a + b));   
			} 
			else if (e.getSource() == sub) {  
				result.setText(String.valueOf(a - b));      
			} 
			else if (e.getSource() == mul) {  
				result.setText(String.valueOf(a * b));   
			} 
			else if (e.getSource() == div) {    
				if (b != 0)                
					result.setText(String.valueOf(a / b));  
				else              
					result.setText("Cannot divide by zero");       
			} 
		}
		catch (NumberFormatException ex) {  
			result.setText("Invalid Input"); 
		}
	}
	
	public static void main(String[] args) {   
		new BasicCalculator(); 
	}
}
