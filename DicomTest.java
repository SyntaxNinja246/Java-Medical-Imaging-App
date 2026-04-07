import org.dcm4che3.io.DicomInputStream;
import org.dcm4che3.data.Attributes;
import org.dcm4che3.data.Tag;

import java.io.File;

public class DicomTest {

    public static void main(String[] args) throws Exception {
        // Checking for sample1.dcm which exists in the directory
        File file = new File("sample1.dcm");
        if (!file.exists()) {
            file = new File("sample.dcm");
        }

        if (!file.exists()) {
            System.err.println("Error: DICOM file (sample1.dcm or sample.dcm) not found!");
            return;
        }

        try (DicomInputStream dis = new DicomInputStream(file)) {
            Attributes data = dis.readDataset(-1, -1);
            System.out.println("Patient Name: " + data.getString(Tag.PatientName, "N/A"));
            System.out.println("Modality: " + data.getString(Tag.Modality, "N/A"));
        }
    }
}
