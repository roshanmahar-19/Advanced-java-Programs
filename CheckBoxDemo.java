// program 6 
import javax.swing.*;
import java.awt.*;
import java.awt.event.*; 


public class CheckBoxDemo extends JFrame implements ActionListener 
{      JCheckBox lion, tiger, elephant, deer; 
JButton submit;
JLabel result;  

public CheckBoxDemo() { 
	setTitle("Animal Selector"); 
	setSize(350, 300);    
	setLayout(new FlowLayout());  
	setDefaultCloseOperation(EXIT_ON_CLOSE);  
	
	JLabel title = new JLabel(  
			"Select your favorite animals:"  
			);      
	add(title);    
			
			lion = new JCheckBox("Lion"); 
			tiger = new JCheckBox("Tiger");      
			elephant = new JCheckBox("Elephant"); 
			deer = new JCheckBox("Deer");  
			
			add(lion);
			add(tiger); 
			add(elephant);   
			add(deer); 
			
			submit = new JButton("Submit"); 
			submit.addActionListener(this);   
		
			add(submit);
			result = new JLabel("");
			add(result);  
			
			setVisible(true); 
			}   

public void actionPerformed(ActionEvent e) {    
	StringBuilder sb = new StringBuilder(  
			"You selected: "   
			);  
	boolean anySelected = false;    
	if (lion.isSelected()) {  
		sb.append("Lion, ");   
		anySelected = true;  
		}      
	if (tiger.isSelected()) {    
		sb.append("Tiger, ");    
		anySelected = true;  
		}        
	if (elephant.isSelected()) {    
		sb.append("Elephant, ");       
		anySelected = true;    
		}      
	if (deer.isSelected()) {  
		sb.append("Deer. ");   
		anySelected = true;
		}       
	if (!anySelected) { 
		result.setText("No animal selected!");   
		} 
	else {       
		result.setText(sb.toString()); 
		}  
	}      public static void main(String[] args) {  
		new CheckBoxDemo();   
		} 
	}
