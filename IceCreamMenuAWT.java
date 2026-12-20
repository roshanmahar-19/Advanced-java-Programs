// prigram 4
import java.awt.*;
import java.awt.event.*;

public class IceCreamMenuAWT extends Frame implements ActionListener {

    Checkbox vanilla, chocolate, strawberry, mango;
    Button submit;
    TextArea result;

    // Constructor
    public IceCreamMenuAWT() {

        // Frame Settings
        setTitle("Ice Cream Menu Form");
        setSize(400, 300);
        setLayout(new FlowLayout());

        // Create Title
        Label title = new Label("Select your Favorite Ice Cream Flavors:");
        title.setFont(new Font("Arial", Font.BOLD, 14));
        add(title);

        // Create Checkboxes
        vanilla = new Checkbox("Vanilla");
        chocolate = new Checkbox("Chocolate");
        strawberry = new Checkbox("Strawberry");
        mango = new Checkbox("Mango");

        add(vanilla);
        add(chocolate);
        add(strawberry);
        add(mango);

        // Create Submit Button
        submit = new Button("Submit");
        submit.addActionListener(this);
        add(submit);

        // Create Result TextArea
        result = new TextArea(5, 30);
        result.setEditable(false);
        add(result);

        // Display Frame
        setVisible(true);

        // Close Window
        addWindowListener(new WindowAdapter() {
            public void windowClosing(WindowEvent we) {
                dispose();
                System.exit(0);
            }
        });
    }

    // Handle Button Click
    public void actionPerformed(ActionEvent e) {

        String selected = "Selected Flavors:\n";

        if (vanilla.getState())
            selected += "Vanilla\n";

        if (chocolate.getState())
            selected += "Chocolate\n";

        if (strawberry.getState())
            selected += "Strawberry\n";

        if (mango.getState())
            selected += "Mango\n";

        if (!vanilla.getState() && !chocolate.getState()
                && !strawberry.getState() && !mango.getState()) {

            selected += "No Flavor Selected";
        }

        result.setText(selected);
    }

    // Main Method
    public static void main(String[] args) {
        new IceCreamMenuAWT();
    }
}