Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505564;
	b=AjHWfFPezO4HCKlugwIsePcbB+z1ytFIuwLDY9nPbW1OUrzc6SuAWAsZkC3H75bmzemN
	 91fC5YQpMaDxJYxOv2Z/5pnIDDOBcCUlRAJO1KZtBu1CJrRv7pWyl8Ds560xRKaFmoXcW
	 wcdI+sC11EEGVj1GN9j9XFT7ynGuNaJGsOj01ET/2WgppUfCes2Kau8NqvsK/ypHfjw7G
	 iQSMxfgyDbSfS87EomOEDFf38fikupDvohm1mXN7FkVk4HrM7dVIPWEhl9gxnJgJJb96Z
	 udDNfRtMDPWJUuhIu6mqy3zSDnw3tViSm1Jwd641Fo7DiRNXtVbOdN0QtkzAPdM3i4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=foJuoianbT4UReOucTrCpBALnD3af6BgCpTgQfsouL0=;
	b=uR3XcoBAX2pJwEAisURvU369JuR0eTXtzLazVfrM/8pr/n48V4JNWjSQx9/auBG0qVe9
	 2kdinL1JEX/XKRtRZRBVf6ZJNp+KYSGu/mnV7upAlx5MO8pqjapiHnu38QMYFlEpdc+mc
	 KARsQnBjshFKSIh1tVuHOj4XVjsiv1G267BIyZ8gvTdLrdVSR5RAr/lpMgIE1Zjin5WyP
	 7FgtQDKo/ryQ4Oq1lRqfOGMVgOObXDizI7NJEhtbpGdJWR1TTKKSE1VUjwCnH+3wmRSxC
	 8l70uATaB0B0alhKvBauZxwnSpab4iwQVxZJra3270FIe0USlb4HPHGQwgPtC0O+Zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=MKK0ZLE0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AB8606A33C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AB8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=MKK0ZLE0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so4636105e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505562; x=1798110362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=foJuoianbT4UReOucTrCpBALnD3af6BgCpTgQfsouL0=;
        b=MKK0ZLE0tiU48qWve5z0nTaYWGlqSvpzT7KZ0y9Fb3LUQ0eIjpw08wL0BfXWXUekLf
         jUDMAdceeM1YjuWCkmnPBDmiIIh+Su6xvwXU0chHa76SQDV20yMq25k4ScOKhSBLmpq0
         ta7XlYLxFzKv/0VdtSkq7nRVws0vqM1alWSXg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505562; x=1798110362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=foJuoianbT4UReOucTrCpBALnD3af6BgCpTgQfsouL0=;
        b=ZN7umkDA8aQ7GCDXDnVAkGEp4A9M405StoHDxngN3oNQFuldFw5VQGOhfMNDZmjYwQ
         2MoB+44yUcr38oattZ92MZiqSwI8P+qfTvFGvm0lkniSrPyTyuznYYiBZyBZ5L7Otx3u
         LVumJ+M8EnSY+9ELjtysU1gyZ/j0t7EwtmZQ65fw8oBgEszTaT3bN9/xFopVuNhrxEGB
         VMmYuKzB7r+LmVvwCEqQVIViPlkdCyEUp/ehUHNv7xqsIHQ2TgWUqJGg/Vu+xCJjKqos
         4ThP4hrAdcNyCYY6m+krUwb8Jectmg/kK6kDwLEyZ8khXlwOsgzuCFg/ErKT+6xyhppA
         CJPw==
X-Gm-Message-State: AB4q+uHVSmnuH8TRb2X6VdogqIdV+hw8fld78FdHL6UfKr4QNBl53pPl
	3iGs6GkIEDeTroI5P7TE/5phy5Q9s9zqD+Xr4Nc/coIWAqQfhIuP1VLWjtRoGlFz1u3ZTEwJVHB
	wOgf3e7Y=
X-Gm-Gg: AZFdTZeIXufkLTmttcz+rd+R8iQe+aokQb1BcL8nWPiqIApyMyYtKrwpOfkNfiSCO5w
	T8wOBYuXXmvnQcckRgf7sQe0ycMNgZ9opWM8RCM1bZSVrtQDdLyAdUICyGdRkYIKo7QCsM1LuOX
	BOHb4Kr20QQaUvQAxR2LAo+qUU1XH7tI/w2DTy6ERWv9UGz/HIUcyaWOHXv7t8L/cCM72UsuA4X
	jvfQI0TQ9ZgNBmoIOkCMhPrMD0eW5SGh8ehrYQUKw5qgTabVkVYyrwxvSTkxfYvAU+eneCHJlNM
	md0nd9/vP7U/KIURB+HQBK8rhZr4jW+PeRsArxldPeVdo1hcSFqoVKNi31fX4Sjq1XJQukpZdje
	or9m9v9eaU7qCjBSUOP75ZGUE5+wC9QEHlv80AfIMU4mtfq828MlcdjR1BW5c8y8tO73xCm3zUP
	yIwpgPpVp91WBnqSNXRGk5qF6QqMeNrttDmqIpOwnrHCIWqSKVZle7v7URRRfQgh/op7UQd8vs8
	jD1U5ePG6Xd20nogSW/YE8wkTG0VYGpi9inm3rGPRS5528p5tbBWsMi2a8/rDDxBhIkM5IKXzmR
	FKnNxqbtl/T7/+WCUyAP7TgL5/oLrCXluqJmrDgUr0no238HfgShAOTRz+uHb0Ic3VEuQOFza86
	iXDyZQMlyQjk=
X-Received: by 2002:a05:600c:6209:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bd9e0dea24mr24323195e9.29.1797505562047;
        Thu, 17 Dec 2026 03:06:02 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14453388f8f.29.2026.12.17.03.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:01 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 4/4] gatt-database: Fix abort when the link drops during a request
Date: Thu, 17 Dec 2026 12:05:59 +0100
Message-ID: <20261217110559.1053724-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
References: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com>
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

The device is looked up from the ATT socket when the attribute is
accessed, and again to fill in the options of the D-Bus call. When the
link drops in between the second lookup fails, and bluetoothd aborts on
the NULL object path:

  arguments to dbus_message_iter_append_basic() were incorrect,
  assertion "_dbus_check_is_valid_path (*string_p)" failed
    #7 dbus_message_iter_append_basic
    #8 append_variant gdbus/client.c:127
    #9 dict_append_basic gdbus/client.c:178
    #10 g_dbus_dict_append_entry gdbus/client.c:186
    #11 dict_append_entry src/dbus-common.c:34
    #12 append_options src/gatt-database.c:2408
    #13 read_setup_cb src/gatt-database.c:2436

To reproduce, widen the window with a sleep(5) at the top of
send_read().

On the server, in bluetoothctl:

  gatt.register-service 0x1234
  yes
  gatt.register-characteristic 0x2a3d read
  0x01
  gatt.register-application
  advertise on

On the client, in bluetoothctl:

  connect <server>
  gatt.select-attribute 2a3d
  gatt.read
  disconnect

Keep the path of the device found by the first lookup in the operation.

Fixes: 838c0dc7641e ("gatt: Fix not cleaning up when disconnected")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-database.c | 50 ++++++++++++++++++++++++---------------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index c7a924cd7..a09a012ca 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -151,6 +151,7 @@ struct external_desc {
 
 struct pending_op {
 	struct bt_att *att;
+	char *path;
 	unsigned int id;
 	unsigned int disconn_id;
 	uint16_t offset;
@@ -995,6 +996,7 @@ static void pending_op_free(void *data)
 
 	bt_att_unregister_disconnect(op->att, op->disconn_id);
 	bt_att_unref(op->att);
+	g_free(op->path);
 	free(op);
 }
 
@@ -1026,6 +1028,7 @@ static struct pending_op *pending_ccc_new(struct bt_att *att,
 	op->data.iov_len = sizeof(value);
 
 	op->att = bt_att_ref(att);
+	op->path = g_strdup(device_get_path(device));
 	op->attrib = attrib;
 	op->link_type = link_type;
 
@@ -2366,6 +2369,7 @@ done:
 
 
 static struct pending_op *pending_read_new(struct bt_att *att,
+					struct btd_device *device,
 					struct queue *owner_queue,
 					struct gatt_db_attribute *attrib,
 					unsigned int id, uint16_t offset)
@@ -2376,6 +2380,7 @@ static struct pending_op *pending_read_new(struct bt_att *att,
 
 	op->owner_queue = owner_queue;
 	op->att = bt_att_ref(att);
+	op->path = g_strdup(device_get_path(device));
 	op->attrib = attrib;
 	op->id = id;
 	op->offset = offset;
@@ -2391,11 +2396,8 @@ static struct pending_op *pending_read_new(struct bt_att *att,
 static void append_options(DBusMessageIter *iter, void *user_data)
 {
 	struct pending_op *op = user_data;
-	struct btd_device *device = att_get_device(op->att);
-	const char *path = device_get_path(device);
-	struct bt_gatt_server *server;
+	uint16_t mtu = bt_att_get_mtu(op->att);
 	const char *link;
-	uint16_t mtu;
 
 	switch (op->link_type) {
 	case BT_ATT_BREDR:
@@ -2409,7 +2411,7 @@ static void append_options(DBusMessageIter *iter, void *user_data)
 		break;
 	}
 
-	dict_append_entry(iter, "device", DBUS_TYPE_OBJECT_PATH, &path);
+	dict_append_entry(iter, "device", DBUS_TYPE_OBJECT_PATH, &op->path);
 	if (op->offset)
 		dict_append_entry(iter, "offset", DBUS_TYPE_UINT16,
 							&op->offset);
@@ -2419,9 +2421,6 @@ static void append_options(DBusMessageIter *iter, void *user_data)
 		dict_append_entry(iter, "prepare-authorize", DBUS_TYPE_BOOLEAN,
 							&op->prep_authorize);
 
-	server = btd_device_get_gatt_server(device);
-	mtu = bt_gatt_server_get_mtu(server);
-
 	dict_append_entry(iter, "mtu", DBUS_TYPE_UINT16, &mtu);
 }
 
@@ -2443,6 +2442,7 @@ static void read_setup_cb(DBusMessageIter *iter, void *user_data)
 }
 
 static struct pending_op *send_read(struct bt_att *att,
+					struct btd_device *device,
 					struct gatt_db_attribute *attrib,
 					GDBusProxy *proxy,
 					struct queue *owner_queue,
@@ -2451,7 +2451,7 @@ static struct pending_op *send_read(struct bt_att *att,
 {
 	struct pending_op *op;
 
-	op = pending_read_new(att, owner_queue, attrib, id, offset);
+	op = pending_read_new(att, device, owner_queue, attrib, id, offset);
 
 	if (g_dbus_proxy_method_call(proxy, "ReadValue", read_setup_cb,
 				read_reply_cb, op, pending_op_free) == TRUE)
@@ -2538,6 +2538,7 @@ done:
 }
 
 static struct pending_op *pending_write_new(struct bt_att *att,
+					struct btd_device *device,
 					struct queue *owner_queue,
 					struct gatt_db_attribute *attrib,
 					unsigned int id,
@@ -2554,6 +2555,7 @@ static struct pending_op *pending_write_new(struct bt_att *att,
 	op->data.iov_len = len;
 
 	op->att = bt_att_ref(att);
+	op->path = g_strdup(device_get_path(device));
 	op->owner_queue = owner_queue;
 	op->attrib = attrib;
 	op->id = id;
@@ -2571,6 +2573,7 @@ static struct pending_op *pending_write_new(struct bt_att *att,
 }
 
 static struct pending_op *send_write(struct bt_att *att,
+					struct btd_device *device,
 					struct gatt_db_attribute *attrib,
 					GDBusProxy *proxy,
 					struct queue *owner_queue,
@@ -2582,8 +2585,8 @@ static struct pending_op *send_write(struct bt_att *att,
 {
 	struct pending_op *op;
 
-	op = pending_write_new(att, owner_queue, attrib, id, value, len,
-					offset, is_characteristic,
+	op = pending_write_new(att, device, owner_queue, attrib, id, value,
+					len, offset, is_characteristic,
 					prep_authorize);
 
 	if (g_dbus_proxy_method_call(proxy, "WriteValue", write_setup_cb,
@@ -2879,6 +2882,7 @@ static void acquire_write_setup(DBusMessageIter *iter, void *user_data)
 
 static struct pending_op *acquire_write(struct external_chrc *chrc,
 					struct bt_att *att,
+					struct btd_device *device,
 					struct gatt_db_attribute *attrib,
 					unsigned int id,
 					const uint8_t *value, size_t len)
@@ -2886,8 +2890,8 @@ static struct pending_op *acquire_write(struct external_chrc *chrc,
 	struct pending_op *op;
 	bool acquiring = !queue_isempty(chrc->pending_writes);
 
-	op = pending_write_new(att, chrc->pending_writes, attrib, id, value,
-				len, 0, false, false);
+	op = pending_write_new(att, device, chrc->pending_writes, attrib, id,
+				value, len, 0, false, false);
 
 	if (acquiring)
 		return op;
@@ -3210,8 +3214,8 @@ static void desc_read_cb(struct gatt_db_attribute *attrib,
 		goto fail;
 	}
 
-	if (send_read(att, attrib, desc->proxy, desc->pending_reads, id,
-					offset))
+	if (send_read(att, device, attrib, desc->proxy, desc->pending_reads,
+					id, offset))
 		return;
 
 fail:
@@ -3242,7 +3246,7 @@ static void desc_write_cb(struct gatt_db_attribute *attrib,
 	if (opcode == BT_ATT_OP_PREP_WRITE_REQ) {
 		if (!btd_device_is_trusted(device) && !desc->prep_authorized &&
 						desc->req_prep_authorization)
-			send_write(att, attrib, desc->proxy,
+			send_write(att, device, attrib, desc->proxy,
 					desc->pending_writes, id, value, len,
 					offset, false, true);
 		else
@@ -3254,8 +3258,8 @@ static void desc_write_cb(struct gatt_db_attribute *attrib,
 	if (opcode == BT_ATT_OP_EXEC_WRITE_REQ)
 		desc->prep_authorized = false;
 
-	if (send_write(att, attrib, desc->proxy, desc->pending_writes, id,
-			value, len, offset, false, false))
+	if (send_write(att, device, attrib, desc->proxy, desc->pending_writes,
+			id, value, len, offset, false, false))
 		return;
 
 fail:
@@ -3334,8 +3338,8 @@ static void chrc_read_cb(struct gatt_db_attribute *attrib,
 		goto fail;
 	}
 
-	if (send_read(att, attrib, chrc->proxy, chrc->pending_reads, id,
-	       offset))
+	if (send_read(att, device, attrib, chrc->proxy, chrc->pending_reads,
+					id, offset))
 		return;
 
 fail:
@@ -3374,7 +3378,7 @@ static void chrc_write_cb(struct gatt_db_attribute *attrib,
 	if (opcode == BT_ATT_OP_PREP_WRITE_REQ) {
 		if (!btd_device_is_trusted(device) && !chrc->prep_authorized &&
 						chrc->req_prep_authorization)
-			send_write(att, attrib, chrc->proxy, queue,
+			send_write(att, device, attrib, chrc->proxy, queue,
 					id, value, len, offset,
 					true, true);
 		else
@@ -3398,11 +3402,11 @@ static void chrc_write_cb(struct gatt_db_attribute *attrib,
 	}
 
 	if (g_dbus_proxy_get_property(chrc->proxy, "WriteAcquired", &iter)) {
-		if (acquire_write(chrc, att, attrib, id, value, len))
+		if (acquire_write(chrc, att, device, attrib, id, value, len))
 			return;
 	}
 
-	if (send_write(att, attrib, chrc->proxy, queue, id, value, len,
+	if (send_write(att, device, attrib, chrc->proxy, queue, id, value, len,
 			offset, false, false))
 		return;
 
-- 
2.43.0

