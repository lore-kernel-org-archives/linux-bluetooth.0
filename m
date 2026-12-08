Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743888;
	b=yDA/HB4xcLRN5I/2Nu/WuQ8VJlKDmSXER9sR/onRDGgs/y52yP6tSj59oLBsFhjC8hc0
	 UqYw343MaxVAMEx5RUDqtd+86bjNX805+iKDoq1M7ut0ViNKqONPQPlEzrBB+VrR9tyUz
	 5vHf7Uq4VOhT8fISJWgQ+IZoltiH4peK5P1kqkdVF1n6chKTlGhxtjaXkrAUK1co4tBuK
	 uDRE+lPiDaFrD4R2QexCFA5nYal1DToyoaRQp8bwc+3wga/iGUP4AzOjMYNsyzTvJZ6iA
	 j6sDC/uPUu00vgieR5S6eROA+aPR1vwfgrCrOyNmZXAA1+lTOS9gzqklrB/qBlJHtAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743888;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=rpFZI8Ko39rI4Xm/JypnJmh6FWuWzI2MQ7wzkk218ps=;
	b=a2cNYKXpVpjEWIct9Et6BZz+fX7Q5ZDRIfARb7QFUbxERotSfCiv/szjLSu/18+/Tw2H
	 rEMAcsS7N5BevQwY98PNzx1Eka8QBLet5n6SkfvsI0rgrIgv2ta/5lx49FrCe+sXHhCai
	 fwbwc5fnSlBcph4mBdP7vPHHVTP31cMrIMt9ik9POLrM8CkeeHSqcAW8sCFsmj2KFgZ66
	 JX6VUl+zS48WzY8bSwjoxfNhUub/X0C9jHqsbYrSrBeXillDRZZtwRH2shiWg/eWXELw+
	 5WxAcF3s+8ZT3Km/19LQyVZVFRbCEpF595FrogcM8ja0I6w51pfXWszkcv5Z3ng9TLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=Du1DX9X4;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEFA606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=Du1DX9X4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796743885;
	bh=3v45eayNBQd1JNt5BgATCfjXrkT9f95N/HwJW66wyis=;
	h=From:To:Subject:Date:From;
	b=Du1DX9X4aIjDVshjfEPDHpwf6YWXRHNM19XBM+PW12Y/t3zGdhWir9EF17y4uGX6v
	 y/b5NijhFf+03BoPCZ7YsMPwc9PcIJRZM414+Dlo7g2pSB1+Z4KCNJg4QzY+w9K0zi
	 5GWRjW0yLEPiMbcB3070drmrqdXlcFMJQbJ5SLCBw9n/AcJAmGeWKOnMgjjCknFv0k
	 M2h1P/DZcWWdL7ZQEiKG0E8FV7f7hmtojG6bWvhHNTrsqYYwYU3PXgjQDrrHpD8n0v
	 +EMf8uD4cJx9vJ4yEz2bpFrS9qv0TRdPwxmVU07y37gYBbdjUHagFfNV0/65ajk1VA
	 FuWgxASKG3/AQ==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 6FC9125040
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:31:25 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:31:25 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jkNH05YRgzpcf
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 18:31:24 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 2/2] unit/test-gobex-header: Add non-BMP name test
Date: Tue,  8 Dec 2026 15:31:19 +0000
Message-Id: <20261208153119.203251-1-akolesnik@astralinux.ru>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: akolesnik@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;astralinux.ru:7.1.1;127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208265 [Dec 08 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/08 14:00:00 #29059452
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

Add a test encoding a name header with a character outside the Basic
Multilingual Plane, which is encoded as a UTF-16 surrogate pair, and
check both the header length and the encoded data.
---
 unit/test-gobex-header.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/unit/test-gobex-header.c b/unit/test-gobex-header.c
index 941e18d47..4026d0a2b 100644
--- a/unit/test-gobex-header.c
+++ b/unit/test-gobex-header.c
@@ -27,6 +27,9 @@ static uint8_t hdr_name_ascii[] = { G_OBEX_HDR_NAME, 0x00, 0x0b,
 static uint8_t hdr_name_umlaut[] = { G_OBEX_HDR_NAME, 0x00, 0x0b,
 				0x00, 0xe5, 0x00, 0xe4, 0x00, 0xf6,
 				0x00, 0x00 };
+static uint8_t hdr_name_non_bmp[] = { G_OBEX_HDR_NAME, 0x00, 0x09,
+				0xd8, 0x3d, 0xde, 0x00,
+				0x00, 0x00 };
 static uint8_t hdr_body[] = { G_OBEX_HDR_BODY, 0x00, 0x07, 1, 2, 3, 4 };
 static uint8_t hdr_actionid[] = { G_OBEX_HDR_ACTION, 0xab };
 
@@ -94,6 +97,26 @@ static void test_header_name_umlaut(void)
 	g_obex_header_free(header);
 }
 
+static void test_header_name_non_bmp(void)
+{
+	GObexHeader *header;
+	uint8_t buf[1024];
+	size_t len;
+
+	/* U+1F600 is encoded as a UTF-16 surrogate pair */
+	header = g_obex_header_new_unicode(G_OBEX_HDR_NAME, "\xf0\x9f\x98\x80");
+
+	g_assert(header != NULL);
+	g_assert_cmpuint(g_obex_header_get_length(header), ==,
+						sizeof(hdr_name_non_bmp));
+
+	len = g_obex_header_encode(header, buf, sizeof(buf));
+
+	assert_memequal(hdr_name_non_bmp, sizeof(hdr_name_non_bmp), buf, len);
+
+	g_obex_header_free(header);
+}
+
 static void test_header_bytes(void)
 {
 	GObexHeader *header;
@@ -552,6 +575,8 @@ int main(int argc, char *argv[])
 						test_header_name_ascii);
 	g_test_add_func("/gobex/test_header_name_umlaut",
 						test_header_name_umlaut);
+	g_test_add_func("/gobex/test_header_name_non_bmp",
+						test_header_name_non_bmp);
 	g_test_add_func("/gobex/test_header_bytes", test_header_bytes);
 	g_test_add_func("/gobex/test_header_uint8", test_header_uint8);
 	g_test_add_func("/gobex/test_header_uint32", test_header_uint32);
-- 
2.47.3

