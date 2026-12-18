Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594876;
	b=mfWB1KRarDbklYuR3d3Nd8tuw1M8p4skJ6nN9SFQvtMRka3gw64GjnYKuV26budGLH77
	 Rj3LU8hJr6Egzw3JiDH/6OtKGYZb3xG9uXIklPHDD4kNfLq5KeimShtA3Tud2P8EUZ6Qn
	 43oyBBnMbbGqCEH+3Gtn9Q9g+topYSo1QB05zUboPQNQuZblucfazFf4EZ3C2OZfaZIii
	 19bhtYpLvLwXPaaFdUghb9IAJh/AW+1suDobD5Dx29YAMgK4GHRg0QH2H4JGcyFei6G5t
	 v+WruaPR1qbWlwg3GArKwAfdKR5PAw8Z2TpDZfw+8KeCeH6G5aS5yUznr6mYzwRBr2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wSHAFGLo8xmfxVPhJ+10tXRd2yjuj1uTkHzot282uW8=;
	b=HVkV/qlz7WTRCA1TljomLbUrcqwBcNV5JoP5xGJNP8Jc8WgS1BLxaOF0FL3bgu93hEfy
	 nqAJevP18RfRkMxs7SUwVFjaeShT/Ny+OOG+IfZFia1Yg5RTTufqXYYNXkh0FeRY5Bww6
	 VT2ql2aHVs6JTgEdNTTj0TdgAmlDyOYevdTpRrbruA3BbzVcQAQApd68buE4DRbb5i4eD
	 U1SMgn3dk+5k+IKSKz6c/nDApmFAGajDtB8Y+XcqIk3lwJQGkCk8tJ1KfGWOYnytDHHQn
	 o1IpYezjjz9NGkit0+3GLQAAexA9nHvx6SiJ6h9HwidOZg/st5whTmkDA8q2cp7Qp+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR2y3RxR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B37B606A336
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR2y3RxR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797594876;
	b=PXcmIjhdCKDhHBr6M296I6Go+kywXO7maXDJOUReJAPLic2bmlM/FySiM+00IECdUIN9
	 q51JDY6gng/va7OziaWgqCJemeITA1OCE4p92l3Olhqlynkho+RA8O27K4ynfXz5gzdae
	 /mof/gBmFWq1rxC42OM9l5PSYHGFl7WktORE9mzsOD1B3OZtUsvnFH9U6iE7/Lvnmee3w
	 bWgLuai/IKQVAftoENYg8oSsI374/e5D55Uz3Tggr/HLTKHapElJvV27gGgifDAoAlh7G
	 J3npXK14bHqbDtxd2HfYKqsYF3Cpwf4KBTLdoxhboHPTsGee4nzk1DuZJVZ4omTMUqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=wSHAFGLo8xmfxVPhJ+10tXRd2yjuj1uTkHzot282uW8=;
	b=jraglzvzWIVdcDf4GQ75Lk2uX3dnnVlqT9qGerCuNz2vQwbocHKZ/cmI3yj+e/rQxWTr
	 E1DBzaUVRtb8TEkcmJjCbRElsgCMIjJP/NmCnNSI0bPnahESP5XCnyuhwIPgb4Cu6+ahQ
	 giFJndkRYDDeyXWFRcDS0H4Gd4Gwhdxu74nTw9QCvETlMFpc5mmazq3F/vSNHoPa3CqZW
	 Zem+P5gU/oWc0zwNq9qcodXbZPAa7rJm58oL5bxjUxNw3NiUwAPo8CZkwko4ycijt9Gxh
	 nSLg3r5Adedm7kfyVZL3trz9IXeh3PZ9qiD9kNUYlTovMGiFPRInLUCpaDIPi63gTYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C64A51F000DC
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594876;
	bh=wSHAFGLo8xmfxVPhJ+10tXRd2yjuj1uTkHzot282uW8=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=gR2y3RxRCcSbN92agANBUibvWYLDAlC1LIRKIvQP5J5TkN8BV/avJK/pM8h+JNMyl
	 ZyeYaH742PSQnVqJJKZXU0zbXftTCjV4EexFCtsQtho/KONJmreUaR7JeN+2442X6U
	 eA22wmg1iWj5xpfagmIXpQWfVyav+MeRnLs/Qn5X8FS6LO5abCdYF3Z5H7Gngbh/yR
	 Lwp7EdCe/Fjr/ZsknQ2BEO8REAyn1FhMCsk49yT9S2gj9MXElovJLLS9oqjeYnfwAt
	 v6qKz1frCbgBhoqEMKjGudZujmq78hDNwQO3V6dmYBIilTbGHEvV744r1MlS8LUjRR
	 BXd1kpiPYGgLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5241F552A6
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
From: Samuel Herdman via B4 Relay <devnull+lk.gzpc0.passmail.com@kernel.org>
Date: Fri, 18 Dec 2026 22:54:16 +1100
Subject: [PATCH BlueZ 3/3] device: Skip client features on broken devices
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-client-features-v1-v1-3-0d4348f4151c@passmail.com>
References: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
In-Reply-To: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
To: linux-bluetooth@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594873; l=3237;
 i=lk.gzpc0@passmail.com; s=linux-kernel-email; h=from:subject:message-id;
 bh=SB2xuOy1YF4Yyu2nyq6zQLdYEGQw/Pk5Bzvd4H4R5Qk=;
 b=zI0ZnV99Vi1VLjj8t1ushjVm2C+eI2eAKM2csY8VA0EksmJXTUz2N6oYifnEV2kaEdJk7gpBt
 Kw67VU9ZQgsD4dINEa4gziCVItHMYBhrBnAALSll/EdgkfaCXNQBKj/
X-Developer-Key: i=lk.gzpc0@passmail.com; a=ed25519;
 pk=tqivbAq+N5SMZTlmU8VfcD5yzezM4r5J8zXeFSl+KIE=
X-Endpoint-Received: by B4 Relay for
 lk.gzpc0@passmail.com/linux-kernel-email with auth_id=1519
X-Original-From: Samuel Herdman <lk.gzpc0@passmail.com>
Reply-To: lk.gzpc0@passmail.com
Content-Transfer-Encoding: 7bit

From: Samuel Herdman <lk.gzpc0@passmail.com>

Some audio devices open an ATT channel over BR/EDR when they reconnect
and stop responding once Client Supported Features is written on it. No
Write Response is sent, AVDTP Discover times out and the link is lost
to the supervision timeout, so there is no audio:

  < ACL Data TX: Handle 50 flags 0x00 dlen 8
        Channel: 67 len 4 [PSM 31 mode Basic (0x00)] {chan 2}
        ATT: Write Request (0x12) len 3
          Handle: 0x0017
            Data[1]: 05
  < ACL Data TX: Handle 50 flags 0x00 dlen 6
        Channel: 66 len 2 [PSM 25 mode Basic (0x00)] {chan 1}
        AVDTP: Discover (0x01) Command (0x00) type 0x00 label 15 nosp 0
  = bluetoothd: cancel_request() Discover: Connection timed out (110)
  > HCI Event: Disconnect Complete (0x05) plen 4
          Reason: Connection Timeout (0x08)

This happens with the Sony ULT FIELD 1 and, as reported in the first
link, the Marshall Motif II A.N.C.

Skip the write for these devices when connected over BR/EDR.

Link: https://github.com/bluez/bluez/issues/2800
Link: https://github.com/bluez/bluez/issues/1092
Fixes: 55b0d66add69 ("shared/gatt-client: Write Client Features")
Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/src/device.c b/src/device.c
index 2d385ed04..be3553226 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6501,6 +6501,46 @@ static void gatt_debug(const char *str, void *user_data)
 	DBG_IDX(0xffff, "%s", str);
 }
 
+/* Devices that stop responding, until the link is lost, when Client Supported
+ * Features is written over BR/EDR.
+ */
+static const struct {
+	uint16_t source;
+	uint16_t vendor;
+	uint16_t product;
+	const char *name;
+} no_client_features[] = {
+	/* Sony ULT FIELD 1, PnP ID from SDP */
+	{ 0x0001, 0x054c, 0x0f20 },
+	/* Sony ULT FIELD 1, PnP ID from Device Information Service which is not
+	 * specific to it so match the name as well.
+	 */
+	{ 0x0002, 0x1915, 0xeeee, "ULT FIELD 1" },
+	/* Marshall Motif II A.N.C. */
+	{ 0x0001, 0x0094, 0x0004 },
+};
+
+static bool device_skip_client_features(struct btd_device *device)
+{
+	size_t i;
+
+	if (bt_att_get_link_type(device->att) != BT_ATT_BREDR)
+		return false;
+
+	for (i = 0; i < G_N_ELEMENTS(no_client_features); i++) {
+		if (device->vendor_src != no_client_features[i].source ||
+			device->vendor != no_client_features[i].vendor ||
+			device->product != no_client_features[i].product)
+			continue;
+
+		if (!no_client_features[i].name ||
+			strstr(device->name, no_client_features[i].name))
+			return true;
+	}
+
+	return false;
+}
+
 static void gatt_client_init(struct btd_device *device)
 {
 	uint8_t features;
@@ -6536,6 +6576,11 @@ static void gatt_client_init(struct btd_device *device)
 
 	bt_gatt_client_set_debug(device->client, gatt_debug, NULL, NULL);
 
+	if (device_skip_client_features(device)) {
+		DBG("Skipping Client Supported Features");
+		bt_gatt_client_skip_features(device->client);
+	}
+
 	/*
 	 * If we have cache, notify existing service about the new connection
 	 * so they can react to notifications while discovering services

-- 
2.54.0


