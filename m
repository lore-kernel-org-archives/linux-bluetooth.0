Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746850;
	b=WnCJgdTIz3Im9YzanYItQGZCGjj60oJWOMTxmUMeZKoP/RPIXcR9u8DOKq2IL8vQ92V+
	 o+RTyne+yRPza8BohKiZqJH+LqwP/0x4WSea5KR3pOVMhhA48jcHgFgipsMysGTCEFISo
	 RRC56t31Vrw2J5rXdyxwwQ96dYcWCe80U43WMJE8laqGoxZTOCZrHWX7c1jTicPPwJxAl
	 iMKT4M+8fnYsJCui3WACoxy17oU0hpQ1OjrO/bNx7BAicbZ3uUDXXNGuatCRb5vAmwPRd
	 h7Cz4Ot/sjVQb8nfPhH5ePMC9639qDSEn/uVM1DWd7wQhhUCuJLDyWqgjl7dcCZVrXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LIPwpq9Q370zg5un4vbkRXdrLLbKwJMPk3zWxjPoXIk=;
	b=EYWHGlFyg/LwMwwXZvc8fKDpZ5imGSBjWaeMgCixsLLVLbotCLPdqjITokq1WNKJ40lK
	 bKoiwu6cwNUx7mXDZGh6tQ5MmNANt7VqqGptc44uoDAFRey4Lw14Zk66GsvFoc00cvPNE
	 P+u4P3mwBnQYr4/OAYvZAV3GLbo/0/jYvfQocjl1vfo7fMaCQt1lkKXQwyvnkPZO+zV3r
	 9IccV39FKX2U17LFBUS8uRHK3qzP1ayOUnxDXLQMC1b/HFQUtKMNbmZs3NceOmkkwjQMj
	 OVgFTIFg422eUCBjJV50I1bZJv8q0HIxVBVEER1Nr3lgisy+Kl7r8/PnUNaymZvjrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=KBMrc59D;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C04606A336
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C04606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=KBMrc59D
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so33769f8f.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796746849; x=1797351649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LIPwpq9Q370zg5un4vbkRXdrLLbKwJMPk3zWxjPoXIk=;
        b=KBMrc59Dcg/ofDuMu10MR93EoEwPn8GBnpOwjm7n0+I6uvfXxPxVJzgZVAOftmfyyy
         vJXpvXa4JzCg6+hZ/GHCeifi+M2puz0FbWaxllv4sTGMxR9WhI80Qdmr73rwam4k/B3j
         AKM3NSTETNrTE2Idpq/bzQCGNFY0Q0MXnMak8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746849; x=1797351649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LIPwpq9Q370zg5un4vbkRXdrLLbKwJMPk3zWxjPoXIk=;
        b=MVykZJC1ox1Op83pJNC0R4p6PjB4zh4DFK2CF4leOw7rvT/KDwGvW5bzQ8e+xMkFsH
         aBouPZdn8Ko/0xH8Gyu7+J/Nj4CDBsvloFmzaiz8hn1xpYnGBfBz+jijow5SqW9FN2DZ
         arJh/h11noYqSWJlj/BLINkzvXdxxo79ZRaZljb7lWfsUL4oXFgLze6y17Dm8XKbEuEN
         rkTwmbqNGddCXbVtwRDATL2oe2UOrc4lGjVQ1R8V4HZcP2dAgvL5zK40gEh1wt2bxHFZ
         /WGi1f8C/A4GsJf7+XhFex6QtdndSiR33AAgt4Xmzxjr0/CjOSHeLxnt4ZtcybmL34aQ
         EnfA==
X-Gm-Message-State: APuU4Z9UuV8heKS8hWxBfCMoBX2Cwjtc8aXpZqJ4UFbaYu5b3xtEKDgO
	NP0OccAD1Sx7Ksev14IXQ3MxzZpbKR3WYvwcRpu7gJ7aJz7SNaRishSzE9hs9hdEvdajTZ+5oTN
	e3fRei8A=
X-Gm-Gg: AZFdTZcoF3CFSajKoyGNefi3u9ARHxcwPiWu+8L9oDlBeWvKH8vibAF9Htp+yU3N0DV
	HS0u1CgG5HWAodyxSlG7OISqnBfqQ7KFxXOPxsb+Zjn2MEp25bv5tTnkeUQEAM9ImMNYOITqJii
	HxxkkAfXcIDTNNb4ccPOMrd2A2e52btzq6KsLqMfKvU3G64Cu+bwJdxYZTklH5fr3ebcMQXy0/z
	BFnhrPkVI+VqRH10xiITmqmOI4iFU9XNlz5qedW5qHztkVo/XdCav7Puy/Dnn7S80vmawY6+kj4
	jrt+d1opvrFmnnMWKV1Hsjg4OIUfchoxoONZa2knbKi1bO8bHorwqckQvc8CsSQtXi2+Dmz5bGL
	pm1x/KVKRiLAEgivI4Wug3P4o62YBVGrLWI2F7sh2CYIZpK+8bTyJTNVC9qpq/cqDxW8bRs7aG/
	M1sZA0+hO/MqX6hU8P7WM/DuFnt1zi2Kn/QO1ar6br8OYXwJybumrq75NkY2qDf2Fz2sw3dayCF
	vsyZHGytajlvYAkuccP6Zp1vKgkQnZgtvv0QljsiJ9nwhVRCpPzK7tO9jSCSrNo4+DMr0Age9Y6
	YWUgdwiawDMshijLQIHuk99Z5UVC98oTWD2t5QYdJfShM9BFPg==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr293965825e9.20.1796746848828;
        Tue, 08 Dec 2026 08:20:48 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:924f:33dc:c6ff:1792])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c01020sm77613095e9.15.2026.12.08.08.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:20:48 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 4/4] client/player: Add transport.mute command
Date: Tue,  8 Dec 2026 17:20:38 +0100
Message-ID: <20261208162039.2591293-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
References: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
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

Get or set the Mute property of a transport, like transport.volume.

Assisted-by: Claude:claude-opus-5-5
---
 client/player.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/client/player.c b/client/player.c
index 932338ef5..71d2ee20b 100644
--- a/client/player.c
+++ b/client/player.c
@@ -6160,6 +6160,54 @@ static void cmd_volume_transport(int argc, char *argv[])
 	}
 }
 
+static void mute_callback(const DBusError *error, void *user_data)
+{
+	if (dbus_error_is_set(error)) {
+		bt_shell_printf("Failed to set Mute: %s\n", error->name);
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	bt_shell_printf("Changing Mute succeeded\n");
+
+	return bt_shell_noninteractive_quit(EXIT_SUCCESS);
+}
+
+static void cmd_mute_transport(int argc, char *argv[])
+{
+	GDBusProxy *proxy;
+	dbus_bool_t mute;
+
+	proxy = g_dbus_proxy_lookup(transports, NULL, argv[1],
+					BLUEZ_MEDIA_TRANSPORT_INTERFACE);
+	if (!proxy) {
+		bt_shell_printf("Transport %s not found\n", argv[1]);
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	if (argc == 2) {
+		print_property(proxy, "Mute");
+		return bt_shell_noninteractive_quit(EXIT_SUCCESS);
+	}
+
+	if (!strcasecmp(argv[2], "on") || !strcasecmp(argv[2], "yes") ||
+				!strcmp(argv[2], "1"))
+		mute = TRUE;
+	else if (!strcasecmp(argv[2], "off") || !strcasecmp(argv[2], "no") ||
+				!strcmp(argv[2], "0"))
+		mute = FALSE;
+	else {
+		bt_shell_printf("Invalid argument: %s\n", argv[2]);
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+
+	if (!g_dbus_proxy_set_property_basic(proxy, "Mute", DBUS_TYPE_BOOLEAN,
+						&mute, mute_callback,
+						NULL, NULL)) {
+		bt_shell_printf("Failed to set mute\n");
+		return bt_shell_noninteractive_quit(EXIT_FAILURE);
+	}
+}
+
 static void set_metadata_cb(const DBusError *error, void *user_data)
 {
 	if (dbus_error_is_set(error)) {
@@ -6278,6 +6326,9 @@ static const struct bt_shell_menu transport_menu = {
 	{ "volume",      "<transport> [value]",	cmd_volume_transport,
 						"Get/Set transport volume",
 						transport_generator },
+	{ "mute",        "<transport> [on/off]", cmd_mute_transport,
+						"Get/Set transport mute",
+						transport_generator },
 	{ "select",      "<transport> [transport1...]", cmd_select_transport,
 						"Select Transport",
 						transport_generator },
-- 
2.43.0

