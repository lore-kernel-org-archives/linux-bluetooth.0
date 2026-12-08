Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736510;
	b=J84DHmi439B3u62rU79kR6KfoDsQS+GHAoMIbRA3QtZcXUnvYy7EDBUW1S3pgGwUDFrJ
	 7S6cIXUlTPSZ4lSvaIHh+6U3iZ07VtC6a6a4GbOAyHaln838riK16hW9d/xybqr9pJ7bo
	 AlRq16ZDwyMGrBJGGdnvreziNADpMGLJmxG7ebLkfI27QZD+Wr3nn1IDpLCT522j6jYYM
	 UGBndg/AtH7KqIiHjfYFxXoOlVAhQ3MGIhRohfzyKnFzNvwpb2h1fG6cyJJ4tR/srLbJl
	 wPp0PoGsodGU2o4x4e2QTwwcptrnAlEAgUm2Oegku1O95H7QlU/7htRbHMurU7VzVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jUjhwFg3DTJRbCI6GEbt4pciIZ3YGfCXN16fh8KcBwM=;
	b=C/BODHX6EeKsqwLlSGjEwQ9l5WqDF4/cc6NRp0oi2RpsvDpqbikbNTEbvDJ9z2c5R8hU
	 mo/HOunOfhZM/yYQ+BADDUPAcgZM4+T57hVu+C1sdfos2WRHrChSuXWL8n+4gsFS6j4WI
	 HivrYoZ3cXxBEjRskB6JmtO9ie3fQY/fV405YgNDKs30p9WQp7g0uDqR76xniNAy6jpxn
	 fEfPy5VlnkFnD3eHGQGPPAKACjc7ulZGcopjvzBr12m1aDoGUenh0velfS5BDFOv6TqvW
	 s2z9BNbZ10QSbKkil5s8G80zhWyBK6ntfTSsZZH17v3jMzCH7Z0dPm2qSnBwDED+OIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=H9Ccs185;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479D1606A33B
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479D1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=H9Ccs185
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so46686335e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736509; x=1797341309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUjhwFg3DTJRbCI6GEbt4pciIZ3YGfCXN16fh8KcBwM=;
        b=H9Ccs185wi+3NBQoPEGYNotOt/8bmh0vc5wj9SdeazPX0rxC1Espa4VRQvy8fm19JZ
         Sg9rWFELoUKlHIHE8AxQQQs5kaVTmYtj/ibdQH6v1S1L/aX1+zHZtV/04/KZ6zwNDQe7
         rLqdYPjXBvuJsGv+/FzvJOaNOxYpld1I7QXyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736509; x=1797341309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUjhwFg3DTJRbCI6GEbt4pciIZ3YGfCXN16fh8KcBwM=;
        b=VkSAhRblqnrtZfPRRyYgnnUYYHf3vEV9l8A3WvTZY1cgRQwULjiQldJzXx3J5hzHIT
         x6RAsaHF1fotYu/xXrBK0XLJKDK9iAA/WW7MOyu7J17MSGnRxXm0CgRxGGfAy2gSGM9Y
         gy5Dian/SjTW9P4ViuCZZvIgnvKaoTDyoo0LBQkHiWfMM2CG+EoEan9pdJeFWJFzepDd
         /y90u8tL8eWiPD9+NobpdKczX8h3DNitofY1F86cZE2nc4A0YjFTgfF6Y1QhQ6GC4jaD
         kYfetLVRfCXtq9z5rHroMpWrojRi3ISyuPQco38MzL8EtkRm77YZ98+O/TtkWjoVfQx0
         YdgA==
X-Gm-Message-State: APuU4Z+eUh86oZVKWxauqV25cosberl+ZcDkmvAerqNVP4UFa6EHDNKO
	F0RNENxbHBQVSPiissSk/pJpt6fEEJ77Abuob6XiUj7PT3d5MoKisAnfBaJjCvNIEDsZQKyroVl
	ZYzneM4s=
X-Gm-Gg: AZFdTZfQSEWQQWSuX7T3lHv0wBwDtwhYGIEXfCfJc9nXqcKx+LDLI+nVHoCHL2qFDzh
	i+NpnlLs3WPUHB+W/EYSsaqwVxi9Y7KRR9bn5SqJQIHf+TDRikugQ9YOCx3/hXY3+RRGJPOTHYH
	ga0phHQWiJMkkOyNQLC9XGrUk20f0oQhndn44XmECSG65im+WlSyBLqfbqYzcY5taMvFapL9kSZ
	MsDebRY/XWChJka+yas0kZ7bOH+W9a8E2vD33E7YVZf/ZAqPitaXOYUkXqW5eUig0zpzZZhTJfp
	xxkpbPiGGsIpwjAAuak2YzymU6+0UlU+dIDlYCYLH6KOkw8L+vdIDJcYrnGXJRQQb5R5hwY8VFs
	DBTX5h09gR91eFUoYZG+sJ429m46vIM8hzOtTI1G87wsplfFNKGoncTNhG6pwgUyaOaW9hlGeh/
	7Ui5I+E28VwIUhq9li9JNxZqQFqhmye0QoO2YNxa5dsJLGc3CFS+laE6I6OkHpEustNrDcODkpq
	Hc2VjGE6PQhaNiqcQygs4ZswzRDfuUSbFCcnzGyoIGVChPDvhbA+/B1p+lg/aTvNF7aGuG0S5n+
	ERuDb+V5lpE4CvvqT1nhF70PQZ7dh4uZUzxksm1vFq4enk9cmNcRicxYMEsCIBBb6A==
X-Received: by 2002:a05:600c:4f0f:b0:4bc:dc5:2d53 with SMTP id 5b1f17b1804b1-4bc0dc52dabmr9611695e9.13.1796736508677;
        Tue, 08 Dec 2026 05:28:28 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:28 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 9/9] device: Connect GATT over BR/EDR with ConnectProfile
Date: Tue,  8 Dec 2026 14:28:04 +0100
Message-ID: <20261208132804.1892773-10-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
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
 src/device.c | 142 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/src/device.c b/src/device.c
index 0d6f2a4ce..5eef1260f 100644
--- a/src/device.c
+++ b/src/device.c
@@ -395,6 +395,16 @@ static GSList *find_service_with_uuid(GSList *list, char *uuid)
 	return NULL;
 }
 
+static struct btd_profile gatt_bredr_profile;
+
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
@@ -5879,6 +5889,11 @@ static struct btd_service *probe_service(struct btd_device *device,
 		return NULL;
 	}
 
+	/* The remote opened ATT over BR/EDR before the service was probed */
+	if (profile == &gatt_bredr_profile && device->att &&
+			bt_att_get_link_type(device->att) == BT_ATT_BREDR)
+		btd_service_connecting_complete(service, 0);
+
 	/* Only set auto connect if profile has set the flag and can really
 	 * accept connections.
 	 */
@@ -6380,6 +6395,7 @@ static void disconnect_gatt_service(gpointer data, gpointer user_data)
 static void att_disconnected_cb(int err, void *user_data)
 {
 	struct btd_device *device = user_data;
+	struct btd_service *service;
 
 	DBG("");
 
@@ -6406,6 +6422,10 @@ static void att_disconnected_cb(int err, void *user_data)
 		adapter_connect_list_add(device->adapter, device);
 
 done:
+	service = gatt_bredr_service(device);
+	if (service)
+		btd_service_disconnecting_complete(service, 0);
+
 	attio_cleanup(device);
 }
 
@@ -6781,6 +6801,14 @@ bool device_attach_att(struct btd_device *dev, GIOChannel *io)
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
@@ -6868,6 +6896,116 @@ done:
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
+	/* Don't claim the GATT service found over LE */
+	.external	= true,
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
@@ -8511,11 +8649,15 @@ void btd_device_init(void)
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

