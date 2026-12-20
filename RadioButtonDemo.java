// program 5 
import javax.swing.*;
import java.awt.*; 
import java.awt.event.*; 

public class RadioButtonDemo extends JFrame implements ActionListener { 

	JRadioButton summer, rainy, spring, winter;
	JButton submit;
	JLabel result;
	ButtonGroup group; 

	public RadioButtonDemo() { 
		
		setTitle("Season Selector");
		setSize(350, 250);
		setLayout(new FlowLayout());
		setDefaultCloseOperation(EXIT_ON_CLOSE); 
		
		JLabel label = new JLabel(
				"Choose your favorite season:"         
		); 
		add(label);
		
		 summer = new JRadioButton("Summer");
		 rainy = new JRadioButton("Rainy");    
		 spring = new JRadioButton("Spring");
		 winter = new JRadioButton("Winter"); 
		
		 group = new ButtonGroup();
		 group.add(summer); 
		 group.add(rainy);
		 group.add(spring);     
		 group.add(winter);  
		 
		 add(summer);
		 add(rainy);
		 add(spring); 
		 add(winter);
		 
		 submit = new JButton("Submit");
		 result = new JLabel(""); 
		 
		 add(submit); 
		 add(result); 
		 
		 submit.addActionListener(this); 
		 
		 setVisible(true);
		 }    
	public void actionPerformed(ActionEvent e) { 
		
		if (summer.isSelected()) 
			result.setText("You selected Summer."); 
		
		else if (rainy.isSelected())     
			result.setText("You selected Rainy."); 
		
		else if (spring.isSelected())         
			result.setText("You selected Spring.");
		
		else if (winter.isSelected())         
			result.setText("You selected Winter."); 
	}
		 
	 public static void main(String[] args) { 
		 new RadioButtonDemo();
		 }
	 } 
		 