Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154805;
	b=Tbxl8QzOmP1u/aJ8W2LsGQ5HgPlIujIrnEhinz1JpXmicYPMp6YMCMy6RXPq32cSYOAA
	 nOa1doy3wqwwNgIRt1qQrQHmtv9/Tbvj8UjUh01b18FaduykAxpS4O2Ofxu+4P5Nfnv/h
	 mt9Ag7DvAjoqb9pnnGCynAUTIwd5Yut7nxhtcENJAvL0lMUlDOOuf0gJeyvXP/rljT3V/
	 1ANvCbyH9NeDw7GEZorG+x8NWa3EOxHubXTHT+m0mKCzJHCJu1PFlh2a5mL4XpXM47gar
	 r6ebeICLknPLdWZZmKW6228HJyBQNEj4XuW0+s1vBjJv4jB9UcsGmAix3D3JVREsKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zCgbUwIa8+04kszzyeFgqjF+CKLR8Ueqzek3SKpQBBE=;
	b=cCHSBdma5zh+QfiZVyBcCHw3Y3Saohnz53BDKJMn0aCM2CNVXFCCMU4UadLpE/PciFYZ
	 mBUJklHK/tt8mSkV6i1RmxW7yoCF/OrEUe8RgAfjnb69rNkCj9xQb2s31v7Lg8FPfletL
	 2GNj3U8t8V3pTrFG2kwT11v75XszGrbx9gyb/Dvm9+/PjADN9Z2ijmenjgdoEBZ+zkzQl
	 URBrOt4aCdbT4LWgN8TLJ6gbKzhUM9nylbzd39T+HSmDqbjK3EpB7Yj+H4v7aosApzFm2
	 dW53il9FH8T8hBAtiq9w1YTMQixWWHZAk/GM6ahpYinNSBbGffPDv9VJXYgmgCW3M/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=TODOJ1R+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489BB606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=TODOJ1R+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7263195e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154804; x=1796759604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCgbUwIa8+04kszzyeFgqjF+CKLR8Ueqzek3SKpQBBE=;
        b=TODOJ1R+4DjWAIki97EZmWgC75DUC9N38ZLQjn59L4GjK9PjWSpQlD4cLzWMnDumYJ
         qaGQH0tsR9OldTQE4YfMsWKDz2IJaU8fG5A7ZrklYUMdm3g8WHw1o8rCaIrodp3eHb+Z
         3hZmNf4SWJKxePBthjHyX8hMapt90PS6xXeLQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154804; x=1796759604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCgbUwIa8+04kszzyeFgqjF+CKLR8Ueqzek3SKpQBBE=;
        b=G5dZbKISyIWJqXn9EEMOA4RAJveGb5h7CODIlOl9dTXaldJPfhTaYKkP9QgaBPNp+U
         HiO0oLMd6ySyAJhPnwSZFXVu0KaGTS3OUfrGQOhTKacuSQ1S/BbhgszFtEl2TI3P7O30
         ExH9SMN1sQ7fvGQKqZwfoSWwrSNkS6zXWoqQZR8E59p9g6yXA+lnV/PAWo7tMFlYGaVl
         CgAmgPavZoCcCRRjc+hF6SKIJ9AHFcgA94bz3S7Rzg8vCCSznyha/P/J06mT4DQIsrR8
         mebXNwfAtYfFT5uNs1XlofS6ge4jg8wtUESUeEo5YfbnhKBETki6VTIvkqQ9a4rA2VkC
         55Ew==
X-Gm-Message-State: APuU4Z/7LTKUTzV9KE4Vowjz7iGPDDKGH2yT1I717GhU//YC1+wP22gZ
	284eMIdIQpOvFbCpTRlz6C+GAU5Hu4PNTVA8VWbVKAAE1J10C3Nd1WJO7INd454gs8YheqTMqG5
	xAgGo
X-Gm-Gg: AZFdTZclHisWR63oeLPSVE9OPBWtWo1xCY/ykAP4eea7vBvsJlgS7bbbe+VbEmqCnde
	y4xfO7cYivXoRv34WxB6B8u0Cu4qsYBVvbO4cka3b+MI5cG5vk4rB33L8W/P2znBVMLx33+p5RR
	wC/pCR/y/BjIhqz6eRIU9e0J9X2PHfkISfyYfJt90XX6pb2Md3vVwRJc5exuhS3iZYNlzXAd3Xw
	GXuUmZcwggyvBJEEsQTtgVq3oLGA5f8zFvgtLU/4ly7fiJQ64D+ssHZYYSxqVCKcDHtFcYi3E88
	bGWNGgax6l/6zj4Q60cB1MI//w/nJtVzz/rmhgnl1/cNhSa/fcnsgIxnsiZvj1jXLoLOvqeJYEm
	EGwwwVoIMaIG8poDrTuOJ7TTWXh29nmQUwgVpf0lq7hxmroHG4nU+6n9PxRvYHXmWHKTTG3kmZZ
	QUY1+rL4HfLTuZE4mvUk1l4JySky1webgkVKt1sLCIAKSn98WbLbCqVM6YTGQQ3wIeqppQxDaOg
	3ahhgnfcz6o7wYmd1PFUUaYk9mH7Ff+pl31ddjwmcWVNbrCOk4H+IqxzYqrM2xYJakIl1tiJjyF
	F/iKfD8aeYL3QA9Nw7PtGmyBRNwKg5Tot3uTCOAq1eAqBTUHuEq8RnW7STVbr08IUw==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr810690225e9.28.1796154803679;
        Tue, 01 Dec 2026 11:53:23 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:23 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 9/9] device: Connect GATT over BR/EDR with ConnectProfile
Date: Tue,  1 Dec 2026 20:53:13 +0100
Message-ID: <20261201195313.3564498-10-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

bluetoothd runs GATT over BR/EDR only when the remote opens the ATT
channel, so the GATT services a BR/EDR device lists in SDP can't be
discovered from our side, as the TODO in search_cb() says.

Add a gatt-bredr profile for a device whose SDP has the GATT service:
ConnectProfile and DisconnectProfile with the GATT UUID open and close
ATT over BR/EDR, and its state follows an ATT channel the remote opens.
It isn't connected automatically, so Connect() works as before.

  bluetoothctl connect <address> 00001801-0000-1000-8000-00805f9b34fb

Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 135 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 135 insertions(+)

diff --git a/src/device.c b/src/device.c
index 0d6f2a4ce..c35d3af39 100644
--- a/src/device.c
+++ b/src/device.c
@@ -395,6 +395,14 @@ static GSList *find_service_with_uuid(GSList *list, char *uuid)
 	return NULL;
 }
 
+/* The GATT service of a BR/EDR device, connected while ATT runs over BR/EDR */
+static struct btd_service *gatt_bredr_service(struct btd_device *dev)
+{
+	GSList *l = find_service_with_uuid(dev->services, GATT_UUID);
+
+	return l ? l->data : NULL;
+}
+
 static const char *device_prefer_bearer_str(struct btd_device *device)
 {
 	/* Check if both BR/EDR and LE bearer are supported */
@@ -6380,6 +6388,7 @@ static void disconnect_gatt_service(gpointer data, gpointer user_data)
 static void att_disconnected_cb(int err, void *user_data)
 {
 	struct btd_device *device = user_data;
+	struct btd_service *service;
 
 	DBG("");
 
@@ -6406,6 +6415,10 @@ static void att_disconnected_cb(int err, void *user_data)
 		adapter_connect_list_add(device->adapter, device);
 
 done:
+	service = gatt_bredr_service(device);
+	if (service)
+		btd_service_disconnecting_complete(service, 0);
+
 	attio_cleanup(device);
 }
 
@@ -6781,6 +6794,14 @@ bool device_attach_att(struct btd_device *dev, GIOChannel *io)
 	gatt_client_init(dev);
 	gatt_server_init(dev, database);
 
+	/* ATT over BR/EDR, opened by either side, is the GATT service */
+	if (bt_att_get_link_type(dev->att) == BT_ATT_BREDR) {
+		struct btd_service *service = gatt_bredr_service(dev);
+
+		if (service)
+			btd_service_connecting_complete(service, 0);
+	}
+
 	/*
 	 * Remove the device from the connect_list and give the passive
 	 * scanning another chance to be restarted in case there are
@@ -6868,6 +6889,116 @@ done:
 	}
 }
 
+static void gatt_bredr_connect_cb(GIOChannel *io, GError *gerr,
+							gpointer user_data)
+{
+	struct btd_device *dev = user_data;
+	struct btd_service *service = gatt_bredr_service(dev);
+
+	g_io_channel_unref(dev->att_io);
+	dev->att_io = NULL;
+
+	if (gerr) {
+		DBG("%s", gerr->message);
+		if (service)
+			btd_service_connecting_complete(service, -EIO);
+		return;
+	}
+
+	if (!device_attach_att(dev, io) && service)
+		btd_service_connecting_complete(service, -EIO);
+}
+
+static struct btd_profile gatt_bredr_profile;
+
+/* The SDP record is checked on connect: the UUID can come from EIR first, and
+ * a service is not probed again when SDP lists it too.
+ */
+static int gatt_bredr_probe(struct btd_service *service)
+{
+	return 0;
+}
+
+static void gatt_bredr_remove(struct btd_service *service)
+{
+}
+
+static int gatt_bredr_connect(struct btd_service *service)
+{
+	struct btd_device *dev = btd_service_get_device(service);
+	GError *gerr = NULL;
+	char addr[18];
+
+	/* The remote opened it before this service was probed */
+	if (dev->att && bt_att_get_link_type(dev->att) == BT_ATT_BREDR) {
+		btd_service_connecting_complete(service, 0);
+		return -EALREADY;
+	}
+
+	/* A device has one ATT bearer, over LE or BR/EDR */
+	if (dev->att || dev->att_io)
+		return -EBUSY;
+
+	/* Only a device that lists the GATT service in SDP */
+	if (!btd_device_get_record(dev, GATT_UUID))
+		return -ENOTSUP;
+
+	ba2str(&dev->bdaddr, addr);
+	DBG("Connection attempt to: %s", addr);
+
+	dev->att_io = bt_io_connect(gatt_bredr_connect_cb, dev, NULL, &gerr,
+				BT_IO_OPT_SOURCE_BDADDR,
+				btd_adapter_get_address(dev->adapter),
+				BT_IO_OPT_DEST_BDADDR, &dev->bdaddr,
+				BT_IO_OPT_PSM, BT_ATT_PSM,
+				BT_IO_OPT_SEC_LEVEL, BT_IO_SEC_MEDIUM,
+				BT_IO_OPT_MTU, btd_opts.gatt_mtu,
+				BT_IO_OPT_INVALID);
+	if (!dev->att_io) {
+		error("ATT bt_io_connect(%s): %s", addr, gerr->message);
+		g_error_free(gerr);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int gatt_bredr_disconnect(struct btd_service *service)
+{
+	struct btd_device *dev = btd_service_get_device(service);
+
+	/* Cancel a pending connect, its callback isn't called then, so
+	 * ConnectProfile is answered here.
+	 */
+	if (dev->att_io) {
+		g_io_channel_shutdown(dev->att_io, FALSE, NULL);
+		g_io_channel_unref(dev->att_io);
+		dev->att_io = NULL;
+		device_profile_connected(dev, &gatt_bredr_profile,
+							-ECONNABORTED);
+	}
+
+	if (!dev->att || bt_att_get_link_type(dev->att) != BT_ATT_BREDR)
+		return -ENOTCONN;
+
+	/* att_disconnected_cb() cleans up, as on a remote disconnection */
+	if (!bt_att_shutdown(dev->att))
+		return -ENOTCONN;
+
+	return 0;
+}
+
+/* GATT over BR/EDR is only connected on request, with ConnectProfile */
+static struct btd_profile gatt_bredr_profile = {
+	.name		= "gatt-bredr",
+	.bearer		= BTD_PROFILE_BEARER_BREDR,
+	.remote_uuid	= GATT_UUID,
+	.device_probe	= gatt_bredr_probe,
+	.device_remove	= gatt_bredr_remove,
+	.connect	= gatt_bredr_connect,
+	.disconnect	= gatt_bredr_disconnect,
+};
+
 int device_connect_le(struct btd_device *dev)
 {
 	struct btd_adapter *adapter = dev->adapter;
@@ -8511,11 +8642,15 @@ void btd_device_init(void)
 	dbus_conn = btd_get_dbus_connection();
 	service_state_cb_id = btd_service_add_state_cb(
 						service_state_changed, NULL);
+
+	btd_profile_register(&gatt_bredr_profile);
 }
 
 void btd_device_cleanup(void)
 {
 	btd_service_remove_state_cb(service_state_cb_id);
+
+	btd_profile_unregister(&gatt_bredr_profile);
 }
 
 void btd_device_set_volume(struct btd_device *device, int8_t volume)
-- 
2.43.0

