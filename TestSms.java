import java.net.HttpURLConnection;
import java.net.URL;
import java.io.BufferedReader;
import java.io.InputStreamReader;

public class TestSms {
    public static void main(String[] args) {
        String apiKey = "27uSFhsWUfly0KdiEjVJx5j5Csf5KlIAwgdrrOKMOtO2ipb4Z1dJkN75McUC";
        String phone = "9910157611";
        String otp = "123456";

        try {
            String urlString = "https://www.fast2sms.com/dev/bulkV2?authorization=" + apiKey +
                    "&variables_values=" + otp +
                    "&route=otp&numbers=" + phone;

            System.out.println("Sending SMS to: " + phone);
            System.out.println("URL: " + urlString);

            URL url = new URL(urlString);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code: " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            StringBuilder response = new StringBuilder();

            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

            System.out.println("Response: " + response.toString());

        } catch (Exception e) {
            System.err.println("Error running TestSms: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
