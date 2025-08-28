import 'package:googleapis_auth/auth_io.dart';

/// get key api tocken the firebase message
class GetServerKey {
  Future<String> getServerKeyToken() async {
    final scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];
    final client = await clientViaServiceAccount(
      ServiceAccountCredentials.fromJson({
        "type": "service_account",
        "project_id": "adenreview-ebf99",
        "private_key_id": "df657bf754344bf1d0f5c637b9d901d141a5f0e3",
        "private_key":
            "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDiomLaIp5ALpj/\nLYtLh1jXfg/hzlrB4f33vb41OmbT+Y51edjVrrcODsLxIesUt4B9NvW2jOKRZEci\nsnD3yBRvvV+mPyydrj1yGDusQggH9LEKWeIIzmHNoxA8ngoDiN8h96Ck7m6xGRp0\nn6aIA+LCfGMdfAYZQGxs3fXhmAkMUC7ECh7EggQf+VRuhZpDBFIZMDGjwdjKC0q0\nMG5Omi61cwemiyZIjI/dLa8XHq6uGC5kulU4Gpmck52pJaAc4lLQ4H8MbmRL3sHF\nH2wT62dVRfszIhAr3S9qHl+mY2yq8KCFov524UpOeBl+oVup54fl6hlE5ItSUbgk\n3LUDhUTfAgMBAAECggEAUze+ZYu9oSKbImQWWGr/98y9xzPvBm9VwqDlFYV22ZIy\nubc+pCPt6pcIBOPn/qjs4M2MBvaPgUSZjEeKjKlmu6sFUrWyy8l9nYYBb1ylt0ol\nsf/ULFif+BLOtPtxAOBC0qWrUrSMZ7IokTdIPnxyyOhEusBeOup5hbYxAZ/CfsbH\nnxzWreSdE/qOkaXUX8UTcgJVSeZEcn6tqArjDvzqRu44Y4LWy4BbmSm1enA1FKwt\na6m3R4s8PBVgMXD5LRUSG35EGidw12zcHp163NsyRaDBJ3a8KJp+h1QqJCcI5Bk4\nqNIGHkhZ3w62Pedc/wH1aB6W6BQvLaI0X9Tbjx5OpQKBgQD15kaLkAeuvwCI2m1I\n0m0rU3ryhQds61KRlB6+JWdh8z4Re1DzuaOg+PuEEnyeC3o2b11TgD/bX4ZS8vPV\nve9NE105/sqy/KyPNEliBMcvia1zw7ceiVsx4XD5TkmEoZfHV/k0mF9oZYDfCfGE\nEatBF9TMB80YnyYyFIlmTuvzEwKBgQDr8Yep4KmkL0ertb/no0P0Pu/CFTpRvBqb\nmNDtgbk1iODZJqqfbLkKG9MT/YvPVwk98Vc1poe7MqsA8v/+D4tIf7T26YG5rBy6\numSGo1m8m7VOryADZvAwVST6NyHF1Wvh6A5s57LwNWTkocO9454KmnIut1lGEzjy\n6CitMBOUhQKBgBi47yzG7U7PW0FnHIeuyFULzpelckqsGiAS0UhywEMjzoC5cjke\n1+muPrNXnHnTU5U3ex2TDliC8SFT1doOf4mzQbM7/6shJkQ7kIkvS8tmvy6dZcLH\nMokATnhyO4f/KyBaou57x1PaqKtD96k8kYg42ictPZyVG6T7VZkYpDZLAoGBAOYl\nsHaFfhR4Rgn5fJr/x85dAdQojr2hpba3Jr02N6o/vUw0imR+UjTJFWk/ffwe4xX3\n72CW83knoGSJpCl3kh6C68uZ1H9/onqGTH6Eooj2vbFl4+1NoOcUdsBXvOrUFqrC\niCe1Dvd+rc7S+DOm7sdbBhwJntxa7ccLrHnbFo5dAoGAJF4YIL7wRAd6LS+zrhDc\n4ZXhquWL04HZa8roUV+IDlFrEd+/3FZbERA2HU6TATtdbNVKX74rSdMdmtJFhBWp\nAP1+/Sk7SLtPhcnzHY37o6ofBRDRRA5fM2eUWDx4TvFMINSi5korL+uzJX88Q5cc\nsgQcx1RqxtBTnQvQVNueDSg=\n-----END PRIVATE KEY-----\n",
        "client_email":
            "firebase-adminsdk-d9a14@adenreview-ebf99.iam.gserviceaccount.com",
        "client_id": "118438142904758084248",
        "auth_uri": "https://accounts.google.com/o/oauth2/auth",
        "token_uri": "https://oauth2.googleapis.com/token",
        "auth_provider_x509_cert_url":
            "https://www.googleapis.com/oauth2/v1/certs",
        "client_x509_cert_url":
            "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-d9a14%40adenreview-ebf99.iam.gserviceaccount.com",
        "universe_domain": "googleapis.com"
      }),
      scopes,
    );

    return client.credentials.accessToken.data;
  }
}
