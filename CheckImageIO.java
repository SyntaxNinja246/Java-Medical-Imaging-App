import javax.imageio.ImageIO;
import java.util.Arrays;

public class CheckImageIO {
    public static void main(String[] args) {
        ImageIO.scanForPlugins();
        String[] formats = ImageIO.getReaderFormatNames();
        System.out.println("Available ImageIO Formats: " + Arrays.toString(formats));

        boolean hasDicom = false;
        for (String f : formats) {
            if (f.equalsIgnoreCase("DICOM")) {
                hasDicom = true;
                break;
            }
        }

        if (hasDicom) {
            System.out.println("DICOM reader is AVAILABLE.");
        } else {
            System.out.println("DICOM reader is NOT available.");
        }
    }
}
