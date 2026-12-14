Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269317;
	b=U7vzxegIpqO31Y9MKNaKvcmwBL+amw1e8cXjXZxUHHorZ+ZEy85B6cjUU4agSxOI7Xx/
	 wUQxN6dfBsg6n5/9pWByPlaPJop43Io+TJrEekOLBUZsxlSNi95KvcOCWpMgMwKu31cLP
	 VbsPTySm2Xji7YEIY/eyDnu8nekcXQrbitAcOSLpocLxF57ErQASgHih71S3twl4oRvP2
	 S2yNqXtBunClYacJyR5+m9oR+RI/lCF4OHO8/Kx2Czpar7NpMf7ss4vFeWKliDPje41Dm
	 EW8YUAVmS+wdQff2T4V+VXrtQC52lTA64relfoDjjYS/jpHEKd5peX6KMvgTNtMmQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hNvM+NTW5BHKL5+4tPDJCvgEBCMDJAvC+9S4aqMxkAQ=;
	b=v39AjtjEaimx5QJ8W0z3rY02elM9Y9KW2XA5XfJZAUpwIZBToBLg0ENyRgUg/ak48EDJ
	 kPN46OYgjUxlEHcFzVCHceoEU72tU2b/c+ayrjP5Ezgh/bbFjj2hRbBQqcscuIBjk/9sP
	 9McN+Ii6X/O3AHvGEdGOa0FpdqaENmVz1PqDeCPn89WZgHMJQOYuO/w4trrrreohtLNFe
	 LTakHBTEOzpUczEkb+d52ptscZtNLbnIXyZezFosaz/L7MRjkJPk64Bk0Q7a+SOtVIDk1
	 0z9Y3PrpoU1NU4hvFw7o10ISMVdFKpmpv+/69jYnuQ7Q4zHbxJQYbcvLmuQ/bdzQ7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfH4TDrA;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FA6606A329
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FA6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfH4TDrA
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so1232276e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269316; x=1797874116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hNvM+NTW5BHKL5+4tPDJCvgEBCMDJAvC+9S4aqMxkAQ=;
        b=dfH4TDrAMCXLK/YR1iW8n8x62GcX0H2BAPZ7nNzuHvpiskXb6b8xA5qk740MSOvOXl
         2SuLq3wiCsS/Ky5LzoqwJXJrNazfPY3vH0c8/hP8Wh2tgZLBGYK4LFqnjeWdWCKG+gE5
         6+JkrI0qTdsDK5R1Vvf6uAdWNR1tSgQlt/m9vowniVQaqf0kETNlvMci1eRoTuI/CAvk
         i9Vts1gwPXvJCSu+07m6NFvDs1rNvJALdOHy66qD4ZGnK/MGWNxWFXr2StiU/c7dz/uP
         +1asYOyjaH7Z/4A/K2EUA93QuBy3n9Pi394LYidg5qRFROREz6mER4o7wQ8fpATZ9vmP
         LtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269316; x=1797874116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hNvM+NTW5BHKL5+4tPDJCvgEBCMDJAvC+9S4aqMxkAQ=;
        b=IapXMMjSesPdM1GMmViz7strEgKwBpggk0sqo8CaG/9BAMSKmEd/M2efBmlACJ+9PT
         gcXJJxHMV7s6MD9yb6+HSLZx1KFGZ2xVsQLkILzGz1J8v7COkFH1uxotymRCVVahI/gS
         SImu8DiO/wbPY6TYsO+W7sHJ/uwAoHkHxK+68vJbhUrC0tUL0Hctx8SJd80ACI0hoBad
         Wu/YT2g3E/QtXCNqAIltNMfcNoCDZCdtijTjttCpyQjECIbcF3QETWZBva7eZYl7X9I7
         UKRhazx5j+7Qv1NcQRH55GopHfebmHKb988fHWBAqutCS6H+IlmJ6+ssqcB9U6456udu
         uBfw==
X-Gm-Message-State: AB4q+uGTIUn1d2cJeQ9DYUhiOVVuTGeIpWgky/Sx6OdxfTV52wrNHWIz
	+O6l0phltXnZ6eI4jyVbunLvCbix0BuuHJSVsVMkctPD5hJBPjuWP6rOgwsaSEuL
X-Gm-Gg: AZFdTZevrXCiVaagv2oNIMmdb6ZZR2HKDHZSMzuxx9S4NTDPiXi2XXjJbOrPlwFtwF+
	LVqcMhHldVx4YtSu268GHYwhH9nWB6Npl24SaEqVPvfvKdLAzUOSv79rAlcMBpvkrWueMHsJ2Es
	XmiTkFVQKGI0EVSUtMUiINTP/Wqz93XlkfL3jzZJO8zBCTKzsCQnD2kG16SlFBG/POodyCsVjnD
	oF0B+Of1JjtaEESLfKejf/CgiI3f0Smjmqyw1701BUqCEZACbd0FhCQpmzSgrI3ERgncH6JV0vY
	izz1p9iggQqzDqn71rmLc1ufkfdOJ0DztvFgHG5HtMxdOQbnXlI7wRf23XeAL0zKxkbFZmKE9Vh
	xgZHkVTA6P9R3c9o9FTwSa8jRypqotTRfqDEd2fev0KoADikr1AqgyY57eXkXOzFfJ/UL6NAprn
	XwSWbdgMSFoTS9L/vbZ9fzxhLzPLrhzgJp7cHkhdlQDhnygSBQqVzEjNNUfRN1+jcwsW+zol8aK
	mPudqEwsijyaTdKLuFrHmwtElrNBe7mKXc6ETS6BccORjkjWyfknCP8pcCFHQFasU5UK8Wg8E2m
	RmEhrIRUQTzRgvUQC0/S6SDi7vKXDCn2+2thWAn1GyovaKyy1MBUm773L+zMeU1u7jYS9PTCdIi
	jRk/21AknETJBLaTzPhrKSJVBVuaf3hjRkGmmAxEwvFI5fDV5PwNOT/0=
X-Received: by 2002:a05:6122:d29:b0:5f1:9db1:19e0 with SMTP id 71dfb90a1353d-5f19db11c0fmr587152e0c.4.1797269315657;
        Mon, 14 Dec 2026 09:28:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17de72651sm1869484e0c.1.2026.12.14.09.28.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:35 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 3/3] iso-tester: Add broadcast receiver static address tests
Date: Mon, 14 Dec 2026 12:28:22 -0500
Message-ID: <20261214172822.1053639-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214172822.1053639-1-luiz.dentz@gmail.com>
References: <20261214172822.1053639-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Add tests of a broadcast receiver, with and without deferred setup, on
an LE only controller using a static address as identity address, which
the listening socket is bound to:

ISO Broadcaster Receiver Static Address - Success
ISO Broadcaster Receiver Defer Static Address - Success

Assisted-by: OpenCode:claude-opus-5.5
---
 tools/iso-tester.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/tools/iso-tester.c b/tools/iso-tester.c
index bfc905643117..a72ee583cd3e 100644
--- a/tools/iso-tester.c
+++ b/tools/iso-tester.c
@@ -684,6 +684,7 @@ struct iso_client_data {
 	bool bcast;
 	bool past;
 	bool rpa;
+	bool static_addr;
 	bool defer;
 	bool disconnect;
 	bool ts;
@@ -2285,6 +2286,28 @@ static const struct iso_client_data bcast_enc_16_2_1_recv = {
 	.big = true,
 };
 
+static const struct iso_client_data bcast_enc_16_2_1_recv_static = {
+	.qos = QOS_IN_ENC_16_2_1,
+	.expect_err = 0,
+	.recv = &send_16_2_1,
+	.bcast = true,
+	.server = true,
+	.big = true,
+	.static_addr = true,
+};
+
+static const struct iso_client_data bcast_enc_16_2_1_recv_defer_static = {
+	.qos = QOS_IN_ENC_16_2_1,
+	.expect_err = 0,
+	.defer = true,
+	.recv = &send_16_2_1,
+	.bcast = true,
+	.server = true,
+	.listen_bind = true,
+	.big = true,
+	.static_addr = true,
+};
+
 static const struct iso_client_data bcast_16_2_1_recv_defer = {
 	.qos = QOS_IN_16_2_1,
 	.expect_err = 0,
@@ -2741,6 +2764,9 @@ static void setup_mic_len(struct test_data *data, uint8_t mic_len)
 				hook_big_mic_len, data);
 }
 
+/* Static random address, most significant bits set, little endian */
+static const uint8_t static_addr[] = { 0x55, 0x44, 0x33, 0x22, 0x11, 0xc0 };
+
 static void setup_powered(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
@@ -2763,6 +2789,17 @@ static void setup_powered(const void *test_data)
 	mgmt_send(data->mgmt, MGMT_OP_SET_LE, data->mgmt_index,
 				sizeof(param), param, NULL, NULL, NULL);
 
+	/* An LE only controller uses its static address as identity */
+	if (isodata && isodata->static_addr) {
+		unsigned char off[] = { 0x00 };
+
+		mgmt_send(data->mgmt, MGMT_OP_SET_BREDR, data->mgmt_index,
+				sizeof(off), off, NULL, NULL, NULL);
+		mgmt_send(data->mgmt, MGMT_OP_SET_STATIC_ADDRESS,
+				data->mgmt_index, sizeof(static_addr),
+				static_addr, NULL, NULL, NULL);
+	}
+
 	if (isodata && isodata->rpa) {
 		const uint8_t params[] = { 0x01,
 			0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
@@ -4358,6 +4395,12 @@ static int listen_iso_sock(struct test_data *data, uint8_t num)
 	bacpy(&addr->iso_bdaddr, (void *) src);
 	addr->iso_bdaddr_type = BDADDR_LE_PUBLIC;
 
+	/* The identity address of the controller is its static address */
+	if (isodata->static_addr) {
+		bacpy(&addr->iso_bdaddr, (void *) static_addr);
+		addr->iso_bdaddr_type = BDADDR_LE_RANDOM;
+	}
+
 	if (isodata->bcast) {
 		struct hciemu_client *client;
 
@@ -5762,6 +5805,16 @@ int main(int argc, char *argv[])
 							&bcast_enc_16_2_1_recv,
 							setup_powered,
 							test_bcast_recv);
+
+	test_iso("ISO Broadcaster Receiver Static Address - Success",
+					&bcast_enc_16_2_1_recv_static,
+					setup_powered,
+					test_bcast_recv);
+
+	test_iso("ISO Broadcaster Receiver Defer Static Address - Success",
+					&bcast_enc_16_2_1_recv_defer_static,
+					setup_powered,
+					test_bcast_recv_defer);
 	test_iso("ISO Broadcaster Receiver Defer - Success",
 						&bcast_16_2_1_recv_defer,
 						setup_powered,
-- 
2.56.1

