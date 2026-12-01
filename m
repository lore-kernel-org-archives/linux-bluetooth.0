Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154788;
	b=r9SafHptySQ2bHja6a98vCupOrWTJu+a3JbT+03+8hT4CSJVEFcgw7Fne1hIKaC9kmW/
	 k4omh9rVIrzLxSNs5veUskM+EbUIVeGcClC6LlqXLtnLCCKjgTbriTuW/Y21xaR2g1bFP
	 ggMLLVuZnbHKzUcpT+WXoUZOCM1qyGgbz3z6CIC0DsoY7mGNuMJFAPuBBa1cZ3OF49Aa3
	 /vaAqUVI5WTJe3EN6ZITqazV495WIjk8+lXBjSxwpHlXbJJ+Vy/I6uJqhWbsdkj/f8MQM
	 XvcYtVsGDe+9oMVO6OS4sUaxe5nFTpuRNVTMwEtUfEJZ7GHFoEidOczFhT+/a31wJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LIPwpq9Q370zg5un4vbkRXdrLLbKwJMPk3zWxjPoXIk=;
	b=AG4Eo6v25fwESax5A7i/T2LZ5UfNvT3jfD2Cc+1tdSayo4JQWh3XxFLqyt7uLzDX2Z1Q
	 6T4whMbWqbng/8RVGO+YQUG/7tHW9yedClG6Ui1Ja3dyn5V2GDcZu66YSIuwOSJpeKrWr
	 hwVmzupRt/bISBZ4ZbQBN0oRPKx88ZByOHtDZsEcFAsfQ/73gq/BXZNpR/Bey2Gq8AjjH
	 hLXUVgJiBFrngVAaE0wBTFqYZ6eNqvWmLe+i4m6KwKbbbgD+rtUJjXWya+yN7HXzvQ+Ly
	 qxkZndeQGh7eIOWWgk0NkmwZkUTpqKv6BMUK9hEGtJVh5ij4HZ8nF0QX5wTkXrcWMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=JgFRNw96;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B89606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=JgFRNw96
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso123541495e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154786; x=1796759586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LIPwpq9Q370zg5un4vbkRXdrLLbKwJMPk3zWxjPoXIk=;
        b=JgFRNw96epjvtiTJcOtsis8gpOks6BzlX524ZM7BtWs1J+vDtTHPOKleYkDJcX3ZO5
         jC/zB/NGMoncubVmDXQ7MN4cIvKc9X/M5jq5pDbuWu0Tb1Sa0ERRg5yS1nrX15cQcd1O
         3VNtUh2eahi6vLolma55vYhG0nCs9tgAv7slY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154786; x=1796759586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LIPwpq9Q370zg5un4vbkRXdrLLbKwJMPk3zWxjPoXIk=;
        b=ZLnS/IMC1bbMEkChDmdeDZACG+3vuNpOj6mOGAvYJMdTTkAQHFPp1hkhBit8wvLdPO
         s1ziWwiyYTQFG2TP+M/pLsehM/1dTnnHayX4S9xRTcbizSoqagZchQmzZBI6pGqRx7ZT
         GEKzAoHhMhS65UgAShFJXDg3EqFS3LT/Q4HdnQ0XYcIcdQE0QthjWLlrDg1/llsKWwyL
         HRdBcHBYYqAUgIRBx6qwEIWdk7T7YyKDLgOQX831spl6gfLZzswuKEKN+Ho/+ptJgUmb
         DxfRbWaBMk+/yfuci5xtYUEi5EK43aSr9+zgf0KWiw5QUBrXfrgwXWGxChs47EMc2sw7
         bPjw==
X-Gm-Message-State: APuU4Z/oaKdj02avAhtalcYXltCDgUnv9VZCnBvRhhRgv9PbKLmEnJhH
	HF2/GWzoFTl5z+jdDdrWKTB5GKjS1XBzP3YVR4iYBxX3XMCXWmhhmcyhGjeNZ0347U/o+UxQ7iM
	9H7M0
X-Gm-Gg: AZFdTZc9ESo+BDtdtHEnZg1yymd5B5JckxBb3qG6bko41Hd8W8gVIwprpnot6PjBFwR
	FQvmp2S1GhnIuqCx0aQ50Mx1/afMyptGYeFI7qhBJo/gmRd/Hm+vcFK0LueJWN8Tw48uypgu0xg
	dJP5d7xdOXbTxhO5XSI9X2/KC2goNP8bWbBRYHO9720z6I3NAk+IoU8PaVRmy1dKY2PDFdXwT5d
	vZLGCpQamFjh/aaJAz3rb8of78eXJADuRrgryXW4QV2J0e48etjw6udqpweSLU7P8KAzCNe8aDM
	gJGlK++E9uZsQrHX+8MqCWw/fPJmlN5tYaG1KiQc3opbuleHhSEuG/ERGYh56EWcO0ltR4q9lSh
	HoHmO2qIGHlsHa3lZ4QMNEkTQOCFZ3BPPwXFn2MBOc226+6t5E/CaMA8bhE8KfjG18lPoW2k90k
	RpoRR3Lh8rck9NPSFF0GPKLaBWAsLCgtD6l+r4dGjNK0q6Ne0fo/86WAcanGCPhcAUU486Cs6br
	U9gW/EOCK8BfSN3zDxhyyjxHZlqBFtXeaip6YjDo55OuwXTY7HR/p4wtoRT+69RVcLtIg/tXjWO
	BUGzMQJZbRaSiWA6wruQXgbwSpxE5thOIVKIkkJw3JWU+wYAPAuDOBwZ+wOunLfa1Q==
X-Received: by 2002:a05:600c:848d:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bb88812026mr713429225e9.15.1796154786414;
        Tue, 01 Dec 2026 11:53:06 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm982977105e9.15.2026.12.01.11.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:05 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 4/4] client/player: Add transport.mute command
Date: Tue,  1 Dec 2026 20:53:01 +0100
Message-ID: <20261201195301.3564236-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
References: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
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

