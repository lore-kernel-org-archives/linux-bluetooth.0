Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591656;
	b=srDckMsM2fMMaYbj+e5cQ8OgkgKXUebEws83b4w9PXeIIkyaUSFr2B+rZ7Osh3IrbKsj
	 7nrYl7ZGIdbGHS4RoRmC3hbh+GaBvuxE/7VfKL9G8sKt6TlthMRGHON2bhly9Ig3pUigg
	 /gGEDSlPc5TXUvDAH4HHC37IE0lLLPUdqMDjhGslsMhQ+YQT/xNauv4BgIdc2trzExES7
	 oGlEj03Tdgf1pdTDhfu94P60JdsSN8ekUDuGuZ2R1G5T8ftt76EL+Z8nuG1PLnNArh35u
	 IFdjigwjl3oxiFqAKygNAQOZW9FcV2U8UH5dvHfC0+TZGasli579g9p9NE0qxBtQZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L+qOIKPAm1GC9ttZe0Ahh8afoJM1A4lKUA8XWz7nHIE=;
	b=rlnrbULqVokh37Ie3c3TliMKqZqq0L28ui6EuoyvgZ4HOKi2V4XPADezlPiOsXS5sjd8
	 TbWJRyBmkndUM35qWOxKx6ONSLO5I3EAIoQVnMtnNdmaHk72d9l8QvIzUn/7PDqhqDWiv
	 tJXqAoe1ZIi7z3BdKhwKGpj8vhfkgsvzt0YQ+aG48aJH3D8gme5luwNSFi5H+R9pdyYnQ
	 BsPrwmzHkHaF4ZBF3BzQIs5L178iMaPxj/fas8/eb9wi+6zOEFjNrMEORgipRrWN9lb/v
	 hg72XGOHVKBIJ4eyCkyzHzkJZ1TpJHDu0cuRrsxcqqInMa5bospZSscl96N0qcdU/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=GltQAkfq;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CA2606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=GltQAkfq
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so1282255e87.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591654; x=1798196454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+qOIKPAm1GC9ttZe0Ahh8afoJM1A4lKUA8XWz7nHIE=;
        b=GltQAkfqgrOKROJR7H15zf1CJDU96iMn6m/SiLwN2xHymdKkcEhO9k4zckD6/ExV9/
         GbyDsjKed0lmoamHCcs6Wvd3V4her8biaJeJHWSl4GhxCqnoQMLcG1rt2+SAftyBheC8
         TNXIzdBXTQWuHiiQOCTzt5ivpXv48nTdwtr9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591654; x=1798196454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+qOIKPAm1GC9ttZe0Ahh8afoJM1A4lKUA8XWz7nHIE=;
        b=LaTikjIjOiFzw2W55i9kv1JIPYuNdoVgqptE9sD+C/5tqAJD0iKyESX/o5gDPWbk7h
         YhSVVta1XRlvivgr6AFsh4NO/Tp5t0CWifhwD0h9Nv6Q6BlCyfdocuzRo4prXW1ZK4M3
         WS8zM+5R7Xj2MVYBMAV5i1ouIw2TqQv/GgmkJyDlwHVYb4PTt4yfaSlmatFxEYJeYshF
         63Q3h7VjzAUICaPAezXNp47wF63FiNKEoZWwiPuEjoYUyUBX1kdmNNpS7J5aITDO/BDO
         OPuIY/4bp4DwueQbLRk7k4l+YsKwk7CNhQGNeGK5mEmNbFG15ZAFhOkMnlxHqTtGirBH
         /0UQ==
X-Gm-Message-State: AB4q+uEPKGKJn+e47382UBgwVYyk6sR8m/buqgDEdedDdjtA7Dbtcjb/
	pJZ0Hol0bCxxcWi6CDwJ9UWeZPp6sCy066BOu0Tvc93HfdRA/UQBwtUdv0akFUVkGuC+dbbh9Sc
	Wm7NYiX0=
X-Gm-Gg: AZFdTZcJawu/sFlgUTnu98wHwzoiDYWvN7anHOt9XNkFHZo7pvUqd0vPXTS+hHl+bRu
	EHin9R4yhkfvGSvLyscnzGe6WANpks+Yo++dCKYKqlRMkOmOgiPoU0sUh0QRLQDW42GmEUM+Czp
	mVdjMDpZ6G3kLM0TEJ1Br+dJdCVVN5OrrN9Mwfum6Zq1hntqAFCd2zZ+u4sjuELGdoTITLLVuth
	Vx7R5cNfRcyWnIEGnfdv1JFk9VoZYyfbaoePFzQRVUzbH/zpHzte+ZIzghy3SDL37Oo2M2fKVfj
	IAaDETAI0j7wtmh1fbBFKH1aNSPDxjU+rpxN/1+4egzOTf+uoAoQMZ9DNC+QyvnIHJ9K71CCi/5
	ayUXpCbXTWiA/zDUXLAOG0qt53470zuIb66zltUFQm7Nguu7efAjee+KDP9xkS56Y4V4KupDLPs
	gWPMb5OLIsiD6RGyYezjKWYaD6YwIJwOyGHEDLZ9cO0XcbGA0C8sIyXl53ISZJ8Bu47sCiVjP17
	S1iywN9gEMZE5Xx1glhyrnjQ9PWqqpttrZR0843/JUTHF6ohgJDqFxb8pbVpqAcRNkb8HXj2OUj
	o23RcctoNIzuydXx/sDZMn5w1Va6G2pqsSzK+wlMTK1nIk40e8WykJz1FpW1E0pA4+/6MrZAvOD
	2Y3Jcdx+Vklc=
X-Received: by 2002:a05:600c:698d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd9df451f0mr80004455e9.1.1797591643759;
        Fri, 18 Dec 2026 03:00:43 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm41561045e9.1.2026.12.18.03.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:43 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 4/4] gatt-database: Fix abort when the link drops during a request
Date: Fri, 18 Dec 2026 12:00:25 +0100
Message-ID: <20261218110025.1393196-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
References: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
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
index 37a963c2e..d829be45b 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -151,6 +151,7 @@ struct external_desc {
 
 struct pending_op {
 	struct bt_att *att;
+	char *path;
 	unsigned int id;
 	unsigned int disconn_id;
 	uint16_t offset;
@@ -996,6 +997,7 @@ static void pending_op_free(void *data)
 
 	bt_att_unregister_disconnect(op->att, op->disconn_id);
 	bt_att_unref(op->att);
+	g_free(op->path);
 	free(op);
 }
 
@@ -1033,6 +1035,7 @@ static struct pending_op *pending_ccc_new(struct bt_att *att,
 	op->data.iov_len = sizeof(value);
 
 	op->att = bt_att_ref(att);
+	op->path = g_strdup(device_get_path(device));
 	op->attrib = attrib;
 	op->link_type = link_type;
 
@@ -2373,6 +2376,7 @@ done:
 
 
 static struct pending_op *pending_read_new(struct bt_att *att,
+					struct btd_device *device,
 					struct queue *owner_queue,
 					struct gatt_db_attribute *attrib,
 					unsigned int id, uint16_t offset)
@@ -2383,6 +2387,7 @@ static struct pending_op *pending_read_new(struct bt_att *att,
 
 	op->owner_queue = owner_queue;
 	op->att = bt_att_ref(att);
+	op->path = g_strdup(device_get_path(device));
 	op->attrib = attrib;
 	op->id = id;
 	op->offset = offset;
@@ -2398,11 +2403,8 @@ static struct pending_op *pending_read_new(struct bt_att *att,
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
@@ -2416,7 +2418,7 @@ static void append_options(DBusMessageIter *iter, void *user_data)
 		break;
 	}
 
-	dict_append_entry(iter, "device", DBUS_TYPE_OBJECT_PATH, &path);
+	dict_append_entry(iter, "device", DBUS_TYPE_OBJECT_PATH, &op->path);
 	if (op->offset)
 		dict_append_entry(iter, "offset", DBUS_TYPE_UINT16,
 							&op->offset);
@@ -2426,9 +2428,6 @@ static void append_options(DBusMessageIter *iter, void *user_data)
 		dict_append_entry(iter, "prepare-authorize", DBUS_TYPE_BOOLEAN,
 							&op->prep_authorize);
 
-	server = btd_device_get_gatt_server(device);
-	mtu = bt_gatt_server_get_mtu(server);
-
 	dict_append_entry(iter, "mtu", DBUS_TYPE_UINT16, &mtu);
 }
 
@@ -2450,6 +2449,7 @@ static void read_setup_cb(DBusMessageIter *iter, void *user_data)
 }
 
 static struct pending_op *send_read(struct bt_att *att,
+					struct btd_device *device,
 					struct gatt_db_attribute *attrib,
 					GDBusProxy *proxy,
 					struct queue *owner_queue,
@@ -2458,7 +2458,7 @@ static struct pending_op *send_read(struct bt_att *att,
 {
 	struct pending_op *op;
 
-	op = pending_read_new(att, owner_queue, attrib, id, offset);
+	op = pending_read_new(att, device, owner_queue, attrib, id, offset);
 
 	if (g_dbus_proxy_method_call(proxy, "ReadValue", read_setup_cb,
 				read_reply_cb, op, pending_op_free) == TRUE)
@@ -2545,6 +2545,7 @@ done:
 }
 
 static struct pending_op *pending_write_new(struct bt_att *att,
+					struct btd_device *device,
 					struct queue *owner_queue,
 					struct gatt_db_attribute *attrib,
 					unsigned int id,
@@ -2561,6 +2562,7 @@ static struct pending_op *pending_write_new(struct bt_att *att,
 	op->data.iov_len = len;
 
 	op->att = bt_att_ref(att);
+	op->path = g_strdup(device_get_path(device));
 	op->owner_queue = owner_queue;
 	op->attrib = attrib;
 	op->id = id;
@@ -2578,6 +2580,7 @@ static struct pending_op *pending_write_new(struct bt_att *att,
 }
 
 static struct pending_op *send_write(struct bt_att *att,
+					struct btd_device *device,
 					struct gatt_db_attribute *attrib,
 					GDBusProxy *proxy,
 					struct queue *owner_queue,
@@ -2589,8 +2592,8 @@ static struct pending_op *send_write(struct bt_att *att,
 {
 	struct pending_op *op;
 
-	op = pending_write_new(att, owner_queue, attrib, id, value, len,
-					offset, is_characteristic,
+	op = pending_write_new(att, device, owner_queue, attrib, id, value,
+					len, offset, is_characteristic,
 					prep_authorize);
 
 	if (g_dbus_proxy_method_call(proxy, "WriteValue", write_setup_cb,
@@ -2887,6 +2890,7 @@ static void acquire_write_setup(DBusMessageIter *iter, void *user_data)
 
 static struct pending_op *acquire_write(struct external_chrc *chrc,
 					struct bt_att *att,
+					struct btd_device *device,
 					struct gatt_db_attribute *attrib,
 					unsigned int id,
 					const uint8_t *value, size_t len)
@@ -2894,8 +2898,8 @@ static struct pending_op *acquire_write(struct external_chrc *chrc,
 	struct pending_op *op;
 	bool acquiring = !queue_isempty(chrc->pending_writes);
 
-	op = pending_write_new(att, chrc->pending_writes, attrib, id, value,
-				len, 0, false, false);
+	op = pending_write_new(att, device, chrc->pending_writes, attrib, id,
+				value, len, 0, false, false);
 
 	if (acquiring) {
 		op->queued = true;
@@ -3220,8 +3224,8 @@ static void desc_read_cb(struct gatt_db_attribute *attrib,
 		goto fail;
 	}
 
-	if (send_read(att, attrib, desc->proxy, desc->pending_reads, id,
-					offset))
+	if (send_read(att, device, attrib, desc->proxy, desc->pending_reads,
+					id, offset))
 		return;
 
 fail:
@@ -3252,7 +3256,7 @@ static void desc_write_cb(struct gatt_db_attribute *attrib,
 	if (opcode == BT_ATT_OP_PREP_WRITE_REQ) {
 		if (!btd_device_is_trusted(device) && !desc->prep_authorized &&
 						desc->req_prep_authorization)
-			send_write(att, attrib, desc->proxy,
+			send_write(att, device, attrib, desc->proxy,
 					desc->pending_writes, id, value, len,
 					offset, false, true);
 		else
@@ -3264,8 +3268,8 @@ static void desc_write_cb(struct gatt_db_attribute *attrib,
 	if (opcode == BT_ATT_OP_EXEC_WRITE_REQ)
 		desc->prep_authorized = false;
 
-	if (send_write(att, attrib, desc->proxy, desc->pending_writes, id,
-			value, len, offset, false, false))
+	if (send_write(att, device, attrib, desc->proxy, desc->pending_writes,
+			id, value, len, offset, false, false))
 		return;
 
 fail:
@@ -3344,8 +3348,8 @@ static void chrc_read_cb(struct gatt_db_attribute *attrib,
 		goto fail;
 	}
 
-	if (send_read(att, attrib, chrc->proxy, chrc->pending_reads, id,
-	       offset))
+	if (send_read(att, device, attrib, chrc->proxy, chrc->pending_reads,
+					id, offset))
 		return;
 
 fail:
@@ -3384,7 +3388,7 @@ static void chrc_write_cb(struct gatt_db_attribute *attrib,
 	if (opcode == BT_ATT_OP_PREP_WRITE_REQ) {
 		if (!btd_device_is_trusted(device) && !chrc->prep_authorized &&
 						chrc->req_prep_authorization)
-			send_write(att, attrib, chrc->proxy, queue,
+			send_write(att, device, attrib, chrc->proxy, queue,
 					id, value, len, offset,
 					true, true);
 		else
@@ -3408,11 +3412,11 @@ static void chrc_write_cb(struct gatt_db_attribute *attrib,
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

