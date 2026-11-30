Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024018;
	b=dvEU1Dxw9BIe95WsAg+xHwRlq4vcx36Cd+5WPL2R72C/lmqGE0gYFNPcXHveWnLLHD0V
	 mzifAmLs4eW4NVexbSzsYtdC3hCU4qU8FojeZMiGy0y5LWG9KaRQ7QbEHjCPANMOdn1Pc
	 +7uT4U07g+1ETxV3w+WI41B/Bj3wGo9f3YQWpRkfaALIJMX1hBSWjLd4t2UQg1RSKdZAi
	 tBwY/vzIzbs5DEq1VWoOPdb6unpPHQj75ttOnXbtZ/tDeXsbyt6kgb1ZNYQHdcPtgADs/
	 wrlXjAtlgRB4DiL7otBjDIITxCQJL9AMoHAso8lo3Yuwm8BmjXLWCHm3rbYUelcLhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024018;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=863BW43qxY+3Ltrf6MGcIUWlcD8DP1NRlxWVZSR1ylo=;
	b=HMDTafMvg5+8tFN8IZrYXxkcFbpvY6NG4eNyqh0IZaOb1SSgoq4nYs61adPA6gZrX792
	 UtM+w+cTI77eLvHGXwt6FhUgfBpAabENqA3i1v1qWhNZlnzjMYPNe2tODdH7HZqtteuro
	 k9u8GSsAkIg/PT1qs9tHX6xP2MEskkd+32b7eEWgfpVIR328Rr55KWnPxly4p0ip7faXh
	 58MmvdhTPpIivW2/G85tN8ZdqvrM58FrDq65W3Zd6K/1pWoFkJgHrUEk9OyVLF1BU4HBH
	 8bP5O2NGEZQTA0tVrgzNyI1eQvVEW1ukE6tDd492g7S5xCcsXv+BfN4/Sw0IVGAgP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=srcf.ucam.org;
	spf=pass smtp.mailfrom=codon.org.uk;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB3F606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 07:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB3F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=srcf.ucam.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codon.org.uk
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cdb684859cbso5885151a12.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 23:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024017; x=1796628817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=863BW43qxY+3Ltrf6MGcIUWlcD8DP1NRlxWVZSR1ylo=;
        b=M1ONYJsbvazEkFb5qNP5NfnxYaHRcK2cf9GnVdWmry+By+D0FDjnDRf5K3thTmSvdl
         FCOM3MZRQNpqiiNSHeH6Qt7CluljquChi5eTdEM9YucH/1EDInnyM7SOq4//FWCcXGI/
         DfnGOOujwdVIRCUYnIEl+r767LiZ67P3DB/h12k1s/4kvAPkXHi3mH64zRMpOkTzQBz4
         gavdiDW/gtRt2XROVdpbLqMRYLBlwyi2tIciyNQkckC7t+EOo2LfpGoqvfsVsRuGxrkm
         DmiqwfqKVBrut0OYh8ZUC/7E5he+cIV599uGJn5IPrfFzaQyInNXLP4LVM6XYVwo+FYm
         35Qw==
X-Gm-Message-State: APuU4Z9Q1XHN4gaPWDsBX8wxOXYc0vOmIidkvtGeWveJ+q74jdOlys0w
	wU6RbmYwTb7bwa/cKaECIUr0gQz4hZJKGswlTxmvWHUOszevFLzHKWeOyqiju61yyRB9B+NhPwl
	g/OuZ8zdQFKTCZ41sw7k62uDyZrbHnnRFDMeG
X-Gm-Gg: AZFdTZdoEUIUq+Rzr7i6D83XD/JpYPrecdhEGDOdQZ+9/ukO6/1M6oYWavq1HR5kXTk
	lwZMUL9S9Xf0JFbCrwBnvhNKNO63VVix5JsB8YYwYsWkeeW1gHSipyO5M6+oGiOvQ2DijksdVhk
	1Q4IBqNoiVz4m4mQOt53+hjXa2YH0qPjpwgxaTp3RKadYwZkIB4fbPDyEjhejZwy59+YqjluD7G
	jEyq+KAKZjxLhh+Hb+prdfVzDWhjU74cjx/tLuAK/4MJpzP48n/LkRkmw5Ay3yM7gzojYnJTSEa
	sW8Qrdzv7iVfDGhbGr+JBwCWMXr9hgcDOrGv6WlkCov/K6aJehXWOAYCwIEzBrxl5X/G0UMsBHG
	DNXegsmL16q+dI/TQSowCi6I1ryxw4ZyW
X-Received: by 2002:a17:90b:2651:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b4dd2defcbmr12928858a91.20.1796024016698;
        Sun, 29 Nov 2026 23:33:36 -0800 (PST)
Received: from cavan.codon.org.uk (207-53-253-74.PUBLIC.monkeybrains.net. [207.53.253.74])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae12863sm21629838a91.6.2026.11.29.23.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:33:36 -0800 (PST)
X-Relaying-Domain: codon.org.uk
Received: from fedora (207-53-253-74.PUBLIC.monkeybrains.net [207.53.253.74])
	by cavan.codon.org.uk (Postfix) with ESMTPSA id 988741066DED;
	Sun, 29 Nov 2026 23:33:35 -0800 (PST)
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: linux-bluetooth@vger.kernel.org
Cc: Matthew Garrett <mjg59@srcf.ucam.org>
Subject: [PATCH] shared/gatt-client: Do not assume single descriptor is CCC
Date: Sun, 29 Nov 2026 23:33:18 -0800
Message-ID: <20261130073318.152100-1-mjg59@srcf.ucam.org>
X-Mailer: git-send-email 2.55.0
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

3.3.1.1 of the spec notes that notify and indicate properties require
that a CCC descriptor must be present, which implies that if a
characteristic only has a single descriptor it must be a CCC.
e8b9e6e33087 implements this logic, and assigns the descriptor to the
characteristic's CCC role.

Unfortunately, reality disagrees. We already handle notification
characteristics that lack a CCC - we allow notifications to be enabled
and assume that something else will happen to enable them, and then
deliver them. But because of e8b9e6e33087, if a notification
characteristic has a single descriptor following it, we will assume that
it's a CCC and so will assume that we can write to it in order to enable
notifications, and will error out if we can't.

The GE Cync bulbs that I have here have make use of the Telink BLE mesh
protocol. They provide a service with the following characteristics:

  Service 00010203-0405-0607-0809-0a0b0c0d1910 (handle 0x0010)
    Characteristic 00010203-0405-0607-0809-0a0b0c0d1911
      decl 0x0011, value 0x0012, props 0x1e (read/write-no-resp/write/notify)
      Descriptor 0x0013: 0x2901 (User Description), value "Status"
    Characteristic 00010203-0405-0607-0809-0a0b0c0d1912
      decl 0x0014, value 0x0015, props 0x0e (read/write-no-resp/write)
      Descriptor 0x0016: 0x2901 (User Description), value "Command"
    Characteristic 00010203-0405-0607-0809-0a0b0c0d1913
      decl 0x0017, value 0x0018, props 0x06 (read/write-no-resp)
      Descriptor 0x0019: 0x2901 (User Description), value "OTA"
    Characteristic 00010203-0405-0607-0809-0a0b0c0d1914
      decl 0x001a, value 0x001b, props 0x0e (read/write-no-resp/write)
      Descriptor 0x001c: 0x2901 (User Description), value "Pair"

Note that ...1911 has notify support, but the following descriptor is
User Description rather than CCC. e8b9e6e33087 means we assume that it's
a CCC anyway, and as a result attempting to enable notifications results
in a write to 0x13 which is read-only and gets an error and we're all
sad. We do not get any notifications today, or any other day. What the
hardware actually expects is that we write 0x01 to 0x0012, at which
point notifications are enabled, but if we've already errored out on
notification enabled then they'll never be delivered even if the
hardware is sending them.

This patch reverts most of e8b9e6e33087 and adds additional test cases
that correspond to the behaviour seen in this device, and now I get
notifications.

Fixes: e8b9e6e33087 ("shared/gatt-client: Automatically add CCC when discovering")
---
 src/shared/gatt-client.c | 19 -------------------
 unit/test-gatt.c         | 31 ++++++++++++++++++++++++++++++-
 2 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
index 31982bd29..6b177ebc0 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -787,25 +787,6 @@ static bool discover_descs(struct discovery_op *op, bool *discovering)
 
 		desc_start = chrc_data->value_handle + 1;
 
-		if (desc_start == chrc_data->end_handle &&
-			(chrc_data->properties & BT_GATT_CHRC_PROP_NOTIFY ||
-			 chrc_data->properties & BT_GATT_CHRC_PROP_INDICATE)) {
-			bt_uuid_t ccc_uuid;
-
-			/* If there is only one descriptor that must be the CCC
-			 * in case either notify or indicate are supported.
-			 */
-			bt_uuid16_create(&ccc_uuid,
-					GATT_CLIENT_CHARAC_CFG_UUID);
-			attr = gatt_db_insert_descriptor(client->db, desc_start,
-							&ccc_uuid, 0, NULL,
-							NULL, NULL);
-			if (attr) {
-				free(chrc_data);
-				continue;
-			}
-		}
-
 		/* Check if the start range is within characteristic range */
 		if (desc_start > chrc_data->end_handle) {
 			free(chrc_data);
diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index 3a35ccbc1..e25991639 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -321,7 +321,9 @@ struct context {
 		raw_pdu(0x09, 0x07, 0x02, 0x00, props, 0x03, 0x00, 0x05,\
 				0x2a),					\
 		raw_pdu(0x08, 0x03, 0x00, 0x04, 0x00, 0x03, 0x28),	\
-		raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a)
+		raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a),			\
+		raw_pdu(0x04, 0x04, 0x00, 0x04, 0x00),			\
+		raw_pdu(0x05, 0x01, 0x04, 0x00, 0x02, 0x29)
 
 #define SERVER_MTU_EXCHANGE_PDU raw_pdu(0x02, 0x17, 0x00)
 
@@ -3922,6 +3924,33 @@ int main(int argc, char *argv[])
 			raw_pdu(),
 			raw_pdu(0x1B, 0x03, 0x00, 0x01, 0x02, 0x03));
 
+	/*
+	 * Characteristic declaring Notify with a single non-CCC descriptor
+	 * (0x2901 User Description): descriptor discovery must not assume
+	 * 0x2902, and notification registration must succeed without writing
+	 * to the non-CCC descriptor.
+	 */
+	define_test_client("/robustness/notify-single-non-ccc-desc",
+			test_client, NULL, &test_notification_1,
+			CLIENT_INIT_PDUS,
+			raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x00, 0x28),
+			raw_pdu(0x11, 0x06, 0x01, 0x00, 0x04, 0x00, 0x10, 0x19),
+			raw_pdu(0x10, 0x05, 0x00, 0xff, 0xff, 0x00, 0x28),
+			raw_pdu(0x01, 0x10, 0x05, 0x00, 0x0a),
+			raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x01, 0x28),
+			raw_pdu(0x01, 0x10, 0x01, 0x00, 0x0a),
+			raw_pdu(0x08, 0x01, 0x00, 0x04, 0x00, 0x02, 0x28),
+			raw_pdu(0x01, 0x08, 0x01, 0x00, 0x0a),
+			raw_pdu(0x08, 0x01, 0x00, 0x04, 0x00, 0x03, 0x28),
+			raw_pdu(0x09, 0x07, 0x02, 0x00, 0x10, 0x03, 0x00, 0x11,
+					0x19),
+			raw_pdu(0x08, 0x03, 0x00, 0x04, 0x00, 0x03, 0x28),
+			raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a),
+			raw_pdu(0x04, 0x04, 0x00, 0x04, 0x00),
+			raw_pdu(0x05, 0x01, 0x04, 0x00, 0x01, 0x29),
+			raw_pdu(),
+			raw_pdu(0x1B, 0x03, 0x00, 0x01, 0x02, 0x03));
+
 	/* Service Changed with Indicate: indications are enabled */
 	define_test_client("/robustness/svc-chngd-indicate", test_client,
 			NULL, &test_svc_chngd_register_1,
-- 
2.55.0

