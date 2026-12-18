Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591616;
	b=M/Y2aDQW5ZopCe+YYyN15SH9qr1tqLX9Nv+wzp9trfgMdqwsht1vvM3E9Sax/zSJp7w/
	 g+QYUWmvGk01iS+Kn8xoYiFDWkh6R4Wg0PBzj7B+B+msQmQXp/2tFslgVoxwfGHJ+x9Ta
	 k0UIZF6Iq3UJSqXZ8eHuEyjlMqc6APL9lKCBK0W+k73+AeALoPcOktIjOdIiaOvi8N9N9
	 3MoDmqgJOnsp56GtUqkHfoclYFQI9M/5rVAiYTcWFS81wLpnTbmt70EwJZOunUeRrErAe
	 GEQ3X/0TPE708HdOF7ndPRfcsXO/I+TcR+F7w2U7Oav1GOd/Tq+vgRHj7F8/mGoYi0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G5zaRbHdKAFO4Toz6KrfGRFLnQ7CGo42bmfVDWKa1h4=;
	b=HLM7pfmPExxh/AmuDebbfIP+/AKcTQUZHJ3H3KJ1oFgc/lCWOJefETGzBwsIDccqYgLM
	 LQuJml2cThepakV0D1YZhlZUHBbo8+/tMEGTRnot+cOPm4d+JUemB6tUGkGFRZj/zkOJq
	 gi6Nv47lmfxzjqstMq66mXBW8qLVB65CDTp32t70Oxg+1yA6vX/IePWgywVwdbqy3XXiB
	 Lvc66dXl6WZ6zxfGj/zW69eI6nZCyv6me3c2Eu/XTcRwYRPkez57pE7Xy7IMcJFCJNMXy
	 Uo0ykMpZ3xAYtvL0NiLN+3KVkQ50068G+pFgbBnBHY8gDmx2RLcizkA9Qk6ttbC2WdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=zQRrOJze;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5217F606A336
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5217F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=zQRrOJze
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4460645e9.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591614; x=1798196414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5zaRbHdKAFO4Toz6KrfGRFLnQ7CGo42bmfVDWKa1h4=;
        b=zQRrOJzeK/t2/WhiihnU8zucd8z4IhYEYizp+KoXBcHzxSmCSrVAtuRAssOtqYiGGY
         P0YP6W8Dy1uFJUV1ip211L9qHDzzNwngR0scqzE1iqcfXKDeDtHlmSFZXyvDdN0I6GaF
         uackqTYv5LPhR9iFWcFQnRUwFoLofaNo4ynac=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591614; x=1798196414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5zaRbHdKAFO4Toz6KrfGRFLnQ7CGo42bmfVDWKa1h4=;
        b=g+6oOM1VJNJfuLxesj9juPMyih7rSjtVGp9Xx5ek9N8daRJsiXDJ7uMe925IhJK6tO
         pME8Zv5BKI6k2S0080NIlEl0NBzthG8fLhqsU0v2EWupmWr00pBXAnGYA5g1v98y0vpv
         MTWagYQbj4Z0MM8VAaAXHVTP6wksDbK/7QJ61cBxAsNWNsgIJKwKVxgJOfxV9aftGpU0
         bes1wrD2Kz1be51TgnIpsgYRc1G81O6Ziqar4Pkq1ptnlXlbfb2C3dX2go4jQJ6ME8Vq
         gA5UyMDNH734riSTpbtEXto3k3nuw/8C1fViIPnGbrLGCmz+dhIU6mCmv4SAkvVTWYIs
         2lOA==
X-Gm-Message-State: AB4q+uGThhFrEB2f5E+0vynugbki15zvR6y+2sGIEzOENAcLyVe7Telp
	IeQ7PJnOynHVxhXuDSMfj1RFWMdpbe5luTzFjEwGMAjLevr+MAeCvNSmm6l7h6M/SNe4nIhN2r0
	V8RPKxTQ=
X-Gm-Gg: AZFdTZcvsT0VtxaXGGMyOSV2v0EltG6+QOYB6D8lVk8X/30Wh5dpD2ttXbSi/hDapTF
	MU87ahIJ6QPVj3bHz1joV0ktMvFJAkM55QH+/sGb6TSpT32AdBp0acEZSpOIgG0/H3u3BQKAK1c
	eHGcQ3YgzOAbje91abMoFLPfTVmYWl9oOZjVuPoGs0RDM1r/ZYDccCdq/LDxk898OuYln7cXvsI
	9BYAy30fdRl/G5vv7qxv6vTkUKwCWbbb0jMAcmCFTcgHzxpqflUssKRbPuXUS60MAPuI+1e85re
	xuMSV5dhj9O+jOqGn+jirbUwik64DwV47Gltz/bbVTrb2LIe3ODOcqaB9LFh8nweN74NfgVcUJp
	s4ZXGnwMQ5GSwEJ31wY7yeskB/qvNxJxGn4Eap9R7+WPQhIvkJSza9RGfX1Xnn1BC+OgvcRUMbf
	sf6nt6lyXnbSVXnJ2PUbPEkd3WKrcWgrdJHc74RCZKTpTZWiCMjKjE/R6VbbMpK+RUfafSfQW+G
	4a033YxhydJdl2uV2BzFoJhlX3BnUapyWtaC+wlgZNJkNz6VhWjxk0hC1dHFDUi83mqe5JMCGty
	2nYCVv63FRiWWhG5XhVIkJGKxh4LmdMM5W/sOZX+zhIEWsfF+pNqjsUhQ4rluPo4NJU5wVW889l
	rz+nDinIRqACiB40nGg==
X-Received: by 2002:a05:600c:524f:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bd9e10c444mr80288135e9.8.1797591612702;
        Fri, 18 Dec 2026 03:00:12 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm281581245e9.13.2026.12.18.03.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:12 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 3/3] unit/test-gatt: Add test for disconnecting with a pending read
Date: Fri, 18 Dec 2026 11:59:52 +0100
Message-ID: <20261218105952.1392663-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
References: <20261218105952.1392663-1-simon.mikuda@streamunlimited.com>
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

Cancel a read after its bearer is disconnected. Without the previous fix
the error response is sent on the freed channel.

The test ends with a hang up, so don't take the next PDU for it in
test_handler.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-gatt.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index abb0de9cc..de6dfe1ad 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -485,14 +485,14 @@ static gboolean test_handler(GIOChannel *channel, GIOCondition cond,
 	ssize_t len;
 	int fd;
 
-	pdu = &context->data->pdu_list[context->pdu_offset++];
-
 	if (cond & (G_IO_NVAL | G_IO_ERR | G_IO_HUP)) {
 		context->source = 0;
 		g_print("%s: cond %x\n", __func__, cond);
 		return FALSE;
 	}
 
+	pdu = &context->data->pdu_list[context->pdu_offset++];
+
 	fd = g_io_channel_unix_get_fd(channel);
 
 	len = read(fd, buf, sizeof(buf));
@@ -2082,6 +2082,42 @@ static void test_server(gconstpointer data)
 	create_server_context(data);
 }
 
+static void pending_read_cb(struct gatt_db_attribute *attrib, unsigned int id,
+				uint16_t offset, uint8_t opcode,
+				struct bt_att *att, void *user_data)
+{
+	/* Never completes */
+}
+
+static void pending_disconnect_cb(int err, void *user_data)
+{
+	struct context *context = user_data;
+
+	/* Cancels the pending read */
+	gatt_db_clear(context->server_db);
+
+	context_quit(context);
+}
+
+static void test_server_disconnect_pending(gconstpointer data)
+{
+	struct context *context = create_server_context(data);
+	struct gatt_db_attribute *service;
+	bt_uuid_t uuid;
+
+	bt_uuid16_create(&uuid, 0x1800);
+	service = gatt_db_add_service(context->server_db, &uuid, true, 3);
+
+	bt_uuid16_create(&uuid, GATT_CHARAC_DEVICE_NAME);
+	gatt_db_service_add_characteristic(service, &uuid, BT_ATT_PERM_READ,
+						BT_GATT_CHRC_PROP_READ,
+						pending_read_cb, NULL, NULL);
+	gatt_db_service_set_active(service, true);
+
+	bt_att_register_disconnect(context->att, pending_disconnect_cb,
+							context, NULL);
+}
+
 static uint8_t server_authorize_cb(struct bt_att *att, uint8_t opcode,
 					uint16_t handle, void *user_data)
 {
@@ -5612,5 +5648,13 @@ int main(int argc, char *argv[])
 			raw_pdu(0x12, 0x03, 0x00, 0x01),
 			raw_pdu(0x01, 0x12, 0x03, 0x00, 0x0f));
 
+	/* A second request while one is pending disconnects the bearer */
+	define_test_server("/robustness/disconnect-pending-read",
+			test_server_disconnect_pending, gatt_db_new(), NULL,
+			raw_pdu(0x03, 0x00, 0x02),
+			raw_pdu(0x0a, 0x03, 0x00),
+			raw_pdu(),
+			raw_pdu(0x0a, 0x03, 0x00));
+
 	return tester_run();
 }
-- 
2.43.0

