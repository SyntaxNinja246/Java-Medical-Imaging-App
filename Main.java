import dao.SchemaInitializer;
import gui.MainFrame;

import javax.imageio.ImageIO;
import javax.swing.SwingUtilities;

public class Main {
    static {
        // Attempt to load native OpenCV for DICOM decoding
        try {
            String projectRoot = System.getProperty("user.dir");
            String archPath = System.getProperty("sun.arch.data.model").contains("64") ? "windows-x86-64"
                    : "windows-x86";
            java.io.File libFolder = new java.io.File(projectRoot, "lib/" + archPath);
            java.io.File libFile = new java.io.File(libFolder, "opencv_java.dll");

            if (libFile.exists()) {
                System.out.println("Loading native DICOM library: " + libFile.getAbsolutePath());
                System.load(libFile.getAbsolutePath());
            } else {
                System.err.println("Native DICOM library (opencv_java.dll) not found in: " + libFile.getAbsolutePath());
            }
        } catch (Throwable t) {
            System.err.println("Warning: Failed to load native library early. Compressed DICOMs may fail.");
            System.err.println("Error: " + t.getMessage());
        }

        // Now register plugins
        try {
            ImageIO.scanForPlugins();
            System.out.println("ImageIO Plugins registered.");
        } catch (Throwable t) {
            System.err.println("Warning: Could not register ImageIO plugins. Error: " + t.getMessage());
        }
    }

    public static void main(String[] args) {
        // Initialize Database
        SchemaInitializer.initialize();

        // Launch GUI
        SwingUtilities.invokeLater(() -> {
            new MainFrame();
        });
    }
}
