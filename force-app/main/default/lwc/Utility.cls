public with sharing class Utility {

    public static Boolean isValidPhone(String phone) {

        if (String.isBlank(phone)) {
            return false;
        }

        Pattern pattern =
            Pattern.compile('^[0-9]{10}$');

        Matcher matcher =
            pattern.matcher(phone);

        return matcher.matches();
    }


    public static Boolean isValidEmail(String email) {

        if (String.isBlank(email)) {
            return false;
        }

        Pattern pattern =
            Pattern.compile(
                '^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$'
            );

        Matcher matcher =
            pattern.matcher(email);

        return matcher.matches();
    }
}