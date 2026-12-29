Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565330;
	b=T3X2gV8VaiBjT/VfYUR3/lEApb5zBnXsXb2A7I+98YAaqymLhe/IaMoq4KqgsoX9EWpa
	 lBzI+6Ky+fg3fOA1o6zzsVI9/FTQKpOpag2Oo+0S3MmWFtuj7niOsDzAWiIWEh2OYV4wD
	 miYFfpxAQd5ls4FwQlaUSmS++RihyDJQx2iwARFTdxH4fhPsyDofj6ZYh6m6Mvzzd3ErV
	 yhjjrnK+WtgC4bGPk9462djmbwGuo3i0D6zoV60jb7NQvUs9eJ6tSOlCFcIPdUA/dEvON
	 ktuQgkBVk/FuEBiK/wsEhLqp/YKOyp2MlHOUEBWnui4bFTdj3yg4EHmbyLFXFkqkgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565330;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=+OeeQbwoDQPrUP9nEVNomwxbJne52xvyJGkeNSb7KHg=;
	b=GftPcp6eXUuw/2bjVFmVY6d3aKxwCGvKSt/tt9F3uEBDR/Y3U3Nc3wuv7ht11Kir/SKo
	 iYvU4tD6HgmKiQ858UYjnLXB99ZmL8+NQgo00xaCNSMFZtuz67Yja8QyTSo4zmJtDqcDW
	 Po1OTbBRzfwb/FImic/AibBIBIFuDXjpS+dCzQigkTlM9s2E8Ofgoba/WVYjqF4gB5weQ
	 MICGSi4Tb8nhTHTlx8/itLkOZORHI8HhkNAwm6Eze8Uj7WTzs42itajcRvuxuFbLYMFOV
	 AzD9bRwN8+OxLQZw374SMBXi6Mll0jpENouyVGdEdLBx1CEy5QJwWLRLt8urhToSnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=qX5T+dF0;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="JDl/4SOF";
	arc=none smtp.remote-ip=54.240.11.152
Received: from a11-152.smtp-out.amazonses.com (a11-152.smtp-out.amazonses.com [54.240.11.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64912606A686
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 17:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64912606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=qX5T+dF0;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=JDl/4SOF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798565329;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=JbAZP5KxEPeU23pcQWP5zczhba1K5SMxYv3z495qOmU=;
	b=qX5T+dF0pLlg5yKqdV+WRvfXis7PCArelUjW7Uts0S4UCj41Kt+fbBK+OY9ePnBz
	4B5dIrHupvg7PXD548E2NTHcUn6QPckk8WZjo1pHNkzq1RM9g/vlKrfehwI625QGRdo
	mqWtYkZUR5DXGIGXLKiDG49CBaKIUa35Gau5Le70=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798565329;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=JbAZP5KxEPeU23pcQWP5zczhba1K5SMxYv3z495qOmU=;
	b=JDl/4SOFJNS/5gflgoE51x9Lh+N7qoZcIObbYhcdaDjV9krFAQ4+yrpvd1J66MIB
	Wej8kOk9IQobWS2Jyr0XVspw/xKf0Puy1jCISTSrRxSeaqfW9nMkrLgxzHlkotk9ar5
	KNM4eOOOvyk6QQs0snYU4+6egy7BoaYAdwq6pLHs=
In-Reply-To: <20261229172843.3998659-1-bluez@jarrah.ca>
References: <20261229172843.3998659-1-bluez@jarrah.ca>
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com, bluez@jarrah.ca
Subject: [PATCH BlueZ v2 2/2] unit/test-gatt: Add mixed UUID size discovery
 test
Message-ID: <010001a2c2d8f982-8eafcc8e-4d67-4163-a875-59d8251a4e34-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 17:28:49 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.QlEIz1dpwWdVJProZ9oteN00OC4RP4aREVQL5JIpKhreRJ8aLpWI3Q2r0qCOXrPwnNwrJBdLydH72SKd0bSoxT9BYuiPd1Nho6YZlP1oaq0yp06Uk3q7rhcZRmi2vZb2ZyeMBFd3nW/BaTkl5DaXnpLnsdL9E8ECqiylNK5jy2s=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.11.152

Add a client test with a service that has a 128-bit UUID between two
that have 16-bit ones, and check that characteristics are discovered in
one range for each, so that no response can mix records of different
length.

Assisted-by: Claude:claude-opus-5-6
---
 unit/test-gatt.c | 80 =
++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 80 =
insertions(+)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index de6dfe1..ad61508 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -175,6 +175,50 @@ struct context {
 		raw_pdu(0x04, 0x08, 0x00, 0x08, =
0x00),			\
 		raw_pdu(0x05, 0x01, 0x08, 0x00, 0x01, 0x29)
=20
+/*
+ * A service with a 128-bit UUID between two with 16-bit ones: =
characteristic
+ * discovery must use one range for each, so that no =
response can mix records
+ * of different length.
+ */
+#define SERVICE_DATA_MIXED_PDUS						\
+		CLIENT_INIT_PDUS,					\
+		raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x00, 0x28),	\
+		raw_pdu(0x11, 0x06, 0x01, 0x00, 0x03, 0x00, 0x00, 0x18),\
+		raw_pdu(0x10, 0x04, 0x00, 0xff, 0xff, 0x00, 0x28),	\
+		raw_pdu(0x11, 0x14, 0x04, 0x00, 0x06, 0x00, 0x00, 0xc7,	\
+				0xc4, 0x4e, 0xe3, 0x6c, 0x51, 0xa7,	\
+				0x33, 0x4b, 0xe8, 0xed, =
0x5a, 0x0e,	\
+				0xb8, 0x03),				\
+		raw_pdu(0x10, 0x07, 0x00, 0xff, =
0xff, 0x00, 0x28),	\
+		raw_pdu(0x11, 0x06, 0x07, 0x00, 0x09, 0x00, 0x0d, =
0x18),\
+		raw_pdu(0x10, 0x0a, 0x00, 0xff, 0xff, 0x00, 0x28),	\
+		raw_pdu(0x01, 0x10, 0x0a, 0x00, 0x0a),			\
+		raw_pdu(0x10, 0x01, 0x00, =
0xff, 0xff, 0x01, 0x28),	\
+		raw_pdu(0x01, 0x10, 0x01, 0x00, 0x0a),			\
+		raw_pdu(0x08, 0x01, 0x00, 0x03, 0x00, 0x02, 0x28),	\
+		raw_pdu(0x01, 0x08, 0x01, 0x00, 0x0a),			\
+		raw_pdu(0x08, 0x01, 0x00, =
0x03, 0x00, 0x03, 0x28),	\
+		raw_pdu(0x09, 0x07, 0x02, 0x00, 0x02, 0x03, =
0x00, 0x00,	\
+				0x2a),					\
+		raw_pdu(0x08, 0x03, 0x00, 0x03, 0x00, =
0x03, 0x28),	\
+		raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a),			\
+		raw_pdu(0x08, 0x04, 0x00, 0x06, 0x00, 0x02, 0x28),	\
+		raw_pdu(0x01, 0x08, 0x04, 0x00, 0x0a),			\
+		raw_pdu(0x08, 0x04, 0x00, =
0x06, 0x00, 0x03, 0x28),	\
+		raw_pdu(0x09, 0x15, 0x05, 0x00, 0x02, 0x06, =
0x00,	\
+				0xf3, 0x6b, 0x10, 0x9d, 0x66, 0xf2,	\
+				0xa9, 0xa1, 0x12, =
0x41, 0x68, 0x38,	\
+				0xdb, 0xe5, 0x72, 0x77),		\
+		raw_pdu(0x08, 0x06, 0x00, 0x06, 0x00, 0x03, 0x28),	\
+		raw_pdu(0x01, 0x08, 0x06, 0x00, 0x0a),			\
+		raw_pdu(0x08, 0x07, 0x00, =
0x09, 0x00, 0x02, 0x28),	\
+		raw_pdu(0x01, 0x08, 0x07, 0x00, 0x0a),			\
+		raw_pdu(0x08, 0x07, 0x00, 0x09, 0x00, 0x03, 0x28),	\
+		raw_pdu(0x09, 0x07, 0x08, 0x00, 0x02, 0x09, 0x00, 0x29,	\
+				0x2a),					\
+		raw_pdu(0x08, 0x09, 0x00, 0x09, 0x00, 0x03, 0x28),	\
+		raw_pdu(0x01, 0x08, 0x09, 0x00, 0x0a)
+
 #define SERVICE_DATA_2_PDUS				=
		\
 		CLIENT_INIT_PDUS,					\
 		raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, =
0x00, 0x28),	\
@@ -1541,6 +1585,32 @@ static struct gatt_db =
*make_service_data_1_db(void)
 		.len =3D strlen(string),					\
 	}
=20
+static struct gatt_db *make_service_data_mixed_db(void)
+{
+	const struct att_handle_spec specs[] =3D {
+		PRIMARY_SERVICE(0x0001, =
GAP_UUID, 3),
+		CHARACTERISTIC_STR(GATT_CHARAC_DEVICE_NAME, =
BT_ATT_PERM_READ,
+					BT_GATT_CHRC_PROP_READ, "BlueZ"),
+		PRIMARY_SERVICE(0x0004, "03b80e5a-ede8-4b33-a751-6ce34ec4c700",
+					3),
+		{
+			.valid =3D true,
+			.type =3D CHARACTERISTIC,
+			.uuid =3D "7772e5db-3868-4112-a1a9-f2669d106bf3",
+			.att_permissions =3D BT_ATT_PERM_READ,
+			.char_properties =3D =
BT_GATT_CHRC_PROP_READ,
+			.value =3D (uint8_t *) "",
+		},
+		PRIMARY_SERVICE(0x0007, HEART_RATE_UUID, 3),
+		CHARACTERISTIC_STR(GATT_=
CHARAC_MANUFACTURER_NAME_STRING,
+					BT_ATT_PERM_READ,
+					BT_GATT_CHRC_PROP_READ, ""),
+		{ }
+	};
+
+	return make_db(specs);
+}
+
 static struct gatt_db *make_service_data_2_db(void)
 {
 	const struct att_handle_spec specs[] =3D {
@@ -2948,6 +3018,7 @@ int =
main(int argc, char *argv[])
 {
 	struct gatt_db *mic_len_64_db;
 	struct gatt_db *service_db_1, *service_db_2, *service_db_3;
+	struct gatt_db *service_db_mixed;
 	struct gatt_db *ts_small_db, =
*ts_large_db_1, *ts_tail_db;
 	struct gatt_db *mic_len_db;
 	struct gatt_db *hash_db;
@@ -2980,6 +3051,7 @@ int main(int argc, char =
*argv[])
=20
 	service_db_1 =3D make_service_data_1_db();
 	service_db_2 =3D make_service_data_2_db();
+	service_db_mixed =3D =
make_service_data_mixed_db();
 	service_db_3 =3D make_service_data_3_db();
 	ts_small_db =3D make_test_spec_small_db();
 	ts_large_db_1 =3D =
make_test_spec_large_db_1();
@@ -3326,6 +3398,14 @@ int main(int argc, char=
 *argv[])
 			service_db_3, NULL,
 			SERVICE_DATA_3_PDUS);
=20
+	/*
+	 * Not a qualification test: services whose UUIDs differ in size are
+	 * discovered one range at a time.
+	 */
+	define_test_client("/gatt/clie=
nt/discover-chrcs/mixed-uuid-size",
+			test_client, service_db_mixed, NULL=
,
+			SERVICE_DATA_MIXED_PDUS);
+
 	define_test_server("/TP/GAD/SR/BV-06-C/=
small", test_server,
 			ts_small_db, NULL,
 			raw_pdu(0x03, 0x00, 0x02),
--=20
2.43.0

