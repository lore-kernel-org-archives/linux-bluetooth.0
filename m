Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508661;
	b=CBY/c/x1FYNJh737rciViwzflgnxCnjAowRIwzD/Ok+Q8bxbfNWa4Pdp8/hmgXBw8k5E
	 kIhESrK5ui6ahHkhJXqIY8IUxZ0yR3VCX4DmRxacS6qCXeSJ6CIYkAe5Dn74AxLrm8PvJ
	 Zsb3t3GC5s/Mtn6ojXwFpjdnDgA1Uonf07Mxin4CqTCHwTjY3tW5H3aw/G11CqxkGGtpp
	 INX+RPwzDpBt4HcafmsqOFgGY4BowkPg3lWgmE6gnvznB7whZo5v+1hiBATaR8ONqewXO
	 wMvR1HOsmq7huR0dISJMz9kegH9cXEglRKNr5jKXSei8yiNex1d6YRSrTwIYitLBuhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508661;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=L9FWwCKjExBuYUrLGmsCrRCqL/tYdDBQ1rPfRs7SXBE=;
	b=ytD5E0d2kEYTbFuwUfa/7gmedB9fWNv9rlcFA41ayybojbb4xmBfufEX+afxTadfqnZb
	 p9BAV+vgayrshUL7t/97lfICR7e9b55mvRCEGwmV6NJ6rFZ64benqjM+TPvggGd4gFjvx
	 tDaqYi6TSBzV8/XwvmNE4ph8OKvmr76PRhYHk3p/OmqJ8xJoN7bej3PKmJH6TzuIyQw/s
	 DnXSgNo3UtFM5F0yHi9Y2dmuV7P1IKr+sMW0wmBu0lJthTHi4dlB8q01eI/QBpQ5izM3W
	 w0eH5MLvAj1YMpkEzmA/Na9XNY3MYy4ecFYxJIaV8VUPl6vAU4meNMW0exRKIAPcQoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=OzcaPU+D;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=G4KDgYQY;
	arc=none smtp.remote-ip=54.240.48.54
Received: from a48-54.smtp-out.amazonses.com (a48-54.smtp-out.amazonses.com [54.240.48.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C6B606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 01:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C6B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=OzcaPU+D;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=G4KDgYQY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798508660;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=A04GWTiz+1Pb7tdNkwkCdkMlGbLvktvDFw0dzOrLV4E=;
	b=OzcaPU+DoF0+L7pStjzkBIG4OpcoL5vQwN+F5AwS+EMFj0LgGroMtn8yFTI9pjLe
	dJkXvC1i6TSPtV0TZcI5aY56WggphPPM6AMKjhiaKQOBaPyGddK9A6uEtmD48gVYHEg
	e/bEQwm1ABfmTbNdq9za1RgZCx2HX2ZjD0Swhq3M=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798508660;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=A04GWTiz+1Pb7tdNkwkCdkMlGbLvktvDFw0dzOrLV4E=;
	b=G4KDgYQYvKhOI3Kwl+L+7x227PCzfOsITwKQAAzVS0Wmo/He3m2ejwknDkddtewh
	8oFzNYvrr/nhPk4Dy+NwkwvAsfEEsCc52QkAFW9ntp9WB9kfgvgwBGLm/Y19rYUO2NY
	EniID5RI7eNbvAuvY7mK6GKo9zx8/SnoPgMU0bhc=
In-Reply-To: <20261229014256.2668139-1-bluez@jarrah.ca>
References: <20261229014256.2668139-1-bluez@jarrah.ca>
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Jarrah Bloomfield <bluez@jarrah.ca>
Subject: [PATCH BlueZ 2/3] unit/test-gatt: Add mixed-length characteristic
 discovery test
Message-ID: <010001a2bf78444a-35eb6c2f-5335-4bb3-b2a3-8814a1009ec1-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 29 Dec 2026 01:44:19 +0000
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
X-SES-Outgoing: 2026.12.29-54.240.48.54

Add a client test whose Read By Type Response carries a 7-octet and a
21-octet record under a declared length of 7, as some Roland BLE-MIDI
devices send, and check that both characteristics are returned with the
right handles and the 128-bit BLE-MIDI I/O UUID, and that discovery
continues from the right handle.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-gatt.c | 69 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index de6dfe1..d4621a8 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -2203,6 +2203,57 @@ static void test_search_chars(gconstpointer data)
 	g_assert(context->req);
 }
 
+/* 7772e5db-3868-4112-a1a9-f2669d106bf3, the BLE-MIDI I/O characteristic */
+static const uint8_t midi_io_uuid[16] = {
+	0x77, 0x72, 0xe5, 0xdb, 0x38, 0x68, 0x41, 0x12,
+	0xa1, 0xa9, 0xf2, 0x66, 0x9d, 0x10, 0x6b, 0xf3
+};
+
+static void search_chars_mixed_cb(bool success, uint8_t att_ecode,
+						struct bt_gatt_result *result,
+						void *user_data)
+{
+	struct context *context = user_data;
+	struct bt_gatt_iter iter;
+	uint16_t start, end, value;
+	uint8_t props, uuid[16];
+
+	g_assert(success);
+	g_assert(bt_gatt_iter_init(&iter, result));
+
+	g_assert(bt_gatt_iter_next_characteristic(&iter, &start, &end, &value,
+							&props, uuid));
+	g_assert_cmpint(start, ==, 0x0011);
+	g_assert_cmpint(value, ==, 0x0012);
+	g_assert_cmpint(props, ==, 0x02);
+
+	g_assert(bt_gatt_iter_next_characteristic(&iter, &start, &end, &value,
+							&props, uuid));
+	g_assert_cmpint(start, ==, 0x0013);
+	g_assert_cmpint(value, ==, 0x0014);
+	g_assert_cmpint(props, ==, 0x1e);
+	g_assert(memcmp(uuid, midi_io_uuid, 16) == 0);
+
+	g_assert(!bt_gatt_iter_next_characteristic(&iter, &start, &end, &value,
+							&props, uuid));
+
+	bt_gatt_request_unref(context->req);
+	context->req = NULL;
+
+	context_quit(context);
+}
+
+static void test_search_chars_mixed(gconstpointer data)
+{
+	struct context *context = create_context(512, data);
+
+	context->req = bt_gatt_discover_characteristics(context->att,
+							0x0010, 0x0020,
+							search_chars_mixed_cb,
+							context, NULL);
+	g_assert(context->req);
+}
+
 static void test_search_descs(gconstpointer data)
 {
 	struct context *context = create_context(512, data);
@@ -3211,6 +3262,24 @@ int main(int argc, char *argv[])
 			raw_pdu(0x08, 0x14, 0x00, 0x20, 0x00, 0x03, 0x28),
 			raw_pdu(0x01, 0x08, 0x12, 0x00, 0x0a));
 
+	/*
+	 * Not a qualification test: a response that mixes a 7-octet and a
+	 * 21-octet record under a declared length of 7, as some Roland
+	 * BLE-MIDI devices send. 28 octets divide by 7, so it must be split
+	 * by record, not sliced every 7 octets.
+	 */
+	define_test_att("/gatt/client/discover-chrcs/mixed-length",
+			test_search_chars_mixed, NULL, NULL,
+			MTU_EXCHANGE_CLIENT_PDUS,
+			raw_pdu(0x08, 0x10, 0x00, 0x20, 0x00, 0x03, 0x28),
+			raw_pdu(0x09, 0x07, 0x11, 0x00, 0x02, 0x12, 0x00, 0x25,
+					0x2a, 0x13, 0x00, 0x1e, 0x14, 0x00,
+					0xf3, 0x6b, 0x10, 0x9d, 0x66, 0xf2,
+					0xa9, 0xa1, 0x12, 0x41, 0x68, 0x38,
+					0xdb, 0xe5, 0x72, 0x77),
+			raw_pdu(0x08, 0x14, 0x00, 0x20, 0x00, 0x03, 0x28),
+			raw_pdu(0x01, 0x08, 0x14, 0x00, 0x0a));
+
 	define_test_server("/TP/GAD/SR/BV-04-C/small/1", test_server,
 			ts_small_db, NULL,
 			raw_pdu(0x03, 0x00, 0x02),
-- 
2.43.0

