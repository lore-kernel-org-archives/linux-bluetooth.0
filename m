Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591615;
	b=u+AUkalfyUbNDmznMFZQdg/zUu6jN4yvNqzltpRsNrcYEAMz7p7MoHuy2gjHM3Vjuj6H
	 hymDDZYVFj+YsQBwHta2UyiSR86IwSTOe0Wj13f5K9bspm7n+fMMJCaREkVN4OBIAmkyJ
	 HfoRtei6yDIK5s0P3YytzDEN9EdTC7COmFNILnepEQImxzXzvPn0f/seCLdsfg6GsC+5B
	 1a55RvBMfYvRLGu6/LcZRrVX4L8jdEQE6ug0+ivnifIfAuaOHXwN7OLjthDzNZyGhu3DL
	 jVRHR38lIUMatRj12Iz3x9ATQvV3NeBpISwtvtfKrR+n/i8nHzgRwIfdMkvYoEtnrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7f+dP8XAPuAyj0HFh7Xh2TvHPnbPTzxJl3ypwhvg8zQ=;
	b=pLicmoxqwy6R6VBQ2BNGYyNfJ7EBQeiEci3U0EqyX5ypvMUq9TDznb9i8atHkOYWz3T4
	 te2LRb7H27KNYd3UuDHAQeoYnFB8BELIm7fv2xrwXVF3N7LH/EzVi6URB3KKsC9WPahAI
	 iJyIwrqLDrBZQMZoVnPtgQXzYV8iQTpC4XniNxbBlIKN1kx8DQ0um9c3xOCVR4BhX0D0n
	 f6kmBasVkfNeBi2ueERY2hNkIO+Jh6wlFFTn9X6kZesajjc6MJYL0b9fsWwyg3hH3qewc
	 aqFCOfKAerkD2brcb73Qqw/GyylxVU2Ls29R2Vx6iEvomWOACnpGCZYQiB6+KbHBIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=eJZiSwIl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE415606A337
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE415606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=eJZiSwIl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so4466905e9.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 03:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797591613; x=1798196413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7f+dP8XAPuAyj0HFh7Xh2TvHPnbPTzxJl3ypwhvg8zQ=;
        b=eJZiSwIlFIzVZCBZ1zrz5I4gXnQvHtY1XXf1qoJmX9Y5jcnCeYhldUlKtYU4daqSMN
         6xvVSivMtQxx3CEGs3Ef2ETo9330iMoGMKLNux9BJtsK7hYw0Dk4ZF1P4buCoyl+D8SZ
         4JAjGr5j8TD2HpdVYFUKjho3MefJtwS99Pe3g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591613; x=1798196413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7f+dP8XAPuAyj0HFh7Xh2TvHPnbPTzxJl3ypwhvg8zQ=;
        b=huayEZrlMZUCDRZ0woJVDyMhVfjVdHyE8UWLdBasev1COvueTbbB12gljBxrUAiaBP
         WdBrIhCde0j0NT4M35QzE+t8hbsEhovoNiF6ChpOpnPif3numvzntm3I0VOHCsTeTkts
         rzz3WTnqtzQ5/fxOA0TwmXYaL+e8qLeQws2m/F3uJtlIsskWFcFdKuH3EUSSF6ISYl7W
         WYG9MiBFpvdaAY4nSGskIOK2rskidb1k/rP0/JyWOXWfVyXtKKPbpM4v2LTYEx50RMel
         EnwI3iGq5ewyi0owDCkHV3Ta98BLf0XdfVJoVy6/r06xQBBKyed49xhr2tIeMnF8ZN3P
         mwDA==
X-Gm-Message-State: AB4q+uH6jEt7EGJal1GG4H1/j3Pk77EFFlklLYMHPb17OHmmP0we1q7/
	O5Yg2sYnkQdgPBTg5D9T05vn4MpLSqZUKZZpaFl7lLrq2LMaCtR43pLZNaZrbPwtPAl8gEf75gw
	j78BocAU=
X-Gm-Gg: AZFdTZftLsJLqZHJUFCLeao8z6tR6Q85c8AZTrLOQNyCV5gAcYQK9ltFjYdI7rWOReb
	i7ZnqAxWhQq2KWk2hXIU/IgU3LYbLqtb8NiOQbYmLj+AVRWfYmQjiu3m1lD2zPynzY9HV5krryW
	3qVwv/KzddFtwL7LY2MfJC9vyh68KV6qFEF5iEMMECMOjd1zVaDebjZYNYTKTVR07hHZWB8XBYW
	Sb0ua9hkDn7IqVayYi8/KPpP166sHfPEHymECkvZ9h2yDTGakVo8wo7D91pDQkPjLshu5OPHo1E
	wm8NjBK4PBxKUHhbOb8Np05tuouLn1zQve5enoWJ2MM8x8nDfTo4f8cZH1FncZ9+CHgFHh+W6dJ
	Ipz2EAvwB2PBBgx58KeC4v1nxmNXQzUdySuPTpjT5OiXVGzcE3JJmQHNZ9EwLuFZEmIzdOscEH0
	lOEHUhd52KlvUcANP/1y4+M55/q5cqp/M4x4gYIjrZJhQvvQb6gaAshFQY8iGsECnnU3Aju9vAA
	t1C+y5ustHo8cMliwyK2t56u1wP5jd4kmA2AOyqNi34HEtzpUKns+AJs8Rb20NW3kwHFWVGlT/t
	15ZnFi0RWPIIvcHcXzBl97UCpn5WdT2+PcYcAsg1o/empuiznhkAqNBttcVaYcPD+B8p2YRRjOv
	cmQELQYmDHJYEDr0DiEfKbZ2yVkRMCpSz
X-Received: by 2002:a05:600c:4e8a:b0:4bd:95ad:c44a with SMTP id 5b1f17b1804b1-4bd9e0f30a4mr82857765e9.5.1797591611896;
        Fri, 18 Dec 2026 03:00:11 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:bd00:e501:55a0:c064])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm281581245e9.13.2026.12.18.03.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:00:11 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 2/3] shared/gatt-server: Fix use-after-free of disconnected channel
Date: Fri, 18 Dec 2026 11:59:51 +0100
Message-ID: <20261218105952.1392663-2-simon.mikuda@streamunlimited.com>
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

A request that waits for a D-Bus application is still pending when the
device disconnects, but its channel is freed. When gatt-db times out,
the error response is sent on the freed channel.
bluetoothd built with --enable-asan reports:

  ERROR: AddressSanitizer: heap-use-after-free
    #0 bt_att_chan_send_error_rsp src/shared/att.c:2026
    #1 read_complete_cb src/shared/gatt-server.c:979
    #2 pending_read_result src/shared/gatt-db.c:154
    #3 read_timeout src/shared/gatt-db.c:2243
  freed by thread T0 here:
    #0 free
    #1 disconnect_cb src/shared/att.c:712

To reproduce, leave a read unanswered and disconnect.

On the server, in bluetoothctl:

  gatt.register-service 0x1234
  yes
  gatt.register-characteristic 0x2a3d read,authorize
  0x01
  gatt.register-application
  advertise on

On the client, in bluetoothctl:

  connect <server>
  gatt.select-attribute 2a3d
  gatt.read
  disconnect

The report comes 5 seconds after the read.

Keep a reference to the channel in the pending operations. Read
Multiple, Prepare Write and Execute Write didn't hold one to the server
either.

Fixes: 76d63c91b27a ("shared/gatt-client: Add support for EATT features")
Assisted-by: Claude:claude-opus-5-5
---
 src/shared/gatt-server.c | 47 ++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 23 deletions(-)

diff --git a/src/shared/gatt-server.c b/src/shared/gatt-server.c
index ba1609a33..40efad143 100644
--- a/src/shared/gatt-server.c
+++ b/src/shared/gatt-server.c
@@ -383,6 +383,7 @@ error:
 
 static void async_read_op_destroy(struct async_read_op *op)
 {
+	bt_att_chan_unref(op->chan);
 	bt_gatt_server_unref(op->server);
 	queue_destroy(op->db_data, NULL);
 	free(op->rsp.iov_base);
@@ -598,7 +599,7 @@ static void read_by_type_cb(struct bt_att_chan *chan, uint16_t mtu,
 		goto error;
 	}
 
-	op->chan = chan;
+	op->chan = bt_att_chan_ref(chan);
 	op->opcode = opcode;
 	op->server = bt_gatt_server_ref(server);
 	op->db_data = q;
@@ -828,6 +829,7 @@ error:
 
 static void async_write_op_destroy(struct async_write_op *op)
 {
+	bt_att_chan_unref(op->chan);
 	bt_gatt_server_unref(op->server);
 	free(op);
 }
@@ -918,7 +920,7 @@ static void write_cb(struct bt_att_chan *chan, uint16_t mtu, uint8_t opcode,
 		goto error;
 
 	op = new0(struct async_write_op, 1);
-	op->chan = chan;
+	op->chan = bt_att_chan_ref(chan);
 	op->server = bt_gatt_server_ref(server);
 	op->opcode = opcode;
 
@@ -1015,7 +1017,7 @@ static void handle_read_req(struct bt_att_chan *chan,
 		goto error;
 
 	op = new0(struct async_read_op, 1);
-	op->chan = chan;
+	op->chan = bt_att_chan_ref(chan);
 	op->opcode = opcode;
 	op->server = bt_gatt_server_ref(server);
 	op->mtu = mtu;
@@ -1080,6 +1082,8 @@ struct read_mult_data {
 
 static void read_mult_data_free(struct read_mult_data *data)
 {
+	bt_att_chan_unref(data->chan);
+	bt_gatt_server_unref(data->server);
 	free(data->handles);
 	free(data->rsp.iov_base);
 	free(data);
@@ -1170,10 +1174,10 @@ static struct read_mult_data *read_mult_data_new(struct bt_gatt_server *server,
 	struct read_mult_data *data;
 
 	data = new0(struct read_mult_data, 1);
-	data->chan = chan;
+	data->chan = bt_att_chan_ref(chan);
 	data->opcode = opcode;
 	data->handles = new0(uint16_t, num_handles);
-	data->server = server;
+	data->server = bt_gatt_server_ref(server);
 	data->num_handles = num_handles;
 	data->cur_handle = 0;
 	data->mtu = mtu;
@@ -1347,19 +1351,13 @@ static void prep_write_complete_cb(struct gatt_db_attribute *attr, int err,
 			!util_iov_pull_le16(&iov, &offset)) {
 		bt_att_chan_send_error_rsp(pwcd->chan, BT_ATT_OP_PREP_WRITE_REQ,
 					handle, BT_ATT_ERROR_INVALID_PDU);
-		free(pwcd->pdu);
-		free(pwcd);
-
-		return;
+		goto done;
 	}
 
 	if (err) {
 		bt_att_chan_send_error_rsp(pwcd->chan, BT_ATT_OP_PREP_WRITE_REQ,
 								handle, err);
-		free(pwcd->pdu);
-		free(pwcd);
-
-		return;
+		goto done;
 	}
 
 	if (!store_prep_data(pwcd->server, handle, offset, iov.iov_len,
@@ -1367,15 +1365,15 @@ static void prep_write_complete_cb(struct gatt_db_attribute *attr, int err,
 		bt_att_chan_send_error_rsp(pwcd->chan, BT_ATT_OP_PREP_WRITE_REQ,
 					handle,
 					BT_ATT_ERROR_INSUFFICIENT_RESOURCES);
-		free(pwcd->pdu);
-		free(pwcd);
-
-		return;
+		goto done;
 	}
 
 	bt_att_chan_send_rsp(pwcd->chan, BT_ATT_OP_PREP_WRITE_RSP, pwcd->pdu,
 								pwcd->length);
 
+done:
+	bt_att_chan_unref(pwcd->chan);
+	bt_gatt_server_unref(pwcd->server);
 	free(pwcd->pdu);
 	free(pwcd);
 }
@@ -1422,10 +1420,10 @@ static void prep_write_cb(struct bt_att_chan *chan, uint16_t mtu,
 		goto error;
 
 	pwcd = new0(struct prep_write_complete_data, 1);
-	pwcd->chan = chan;
+	pwcd->chan = bt_att_chan_ref(chan);
 	pwcd->pdu = util_memdup(pdu, length);
 	pwcd->length = length;
-	pwcd->server = server;
+	pwcd->server = bt_gatt_server_ref(server);
 
 	status = gatt_db_attribute_write(attr, offset, NULL, 0,
 						BT_ATT_OP_PREP_WRITE_REQ,
@@ -1472,8 +1470,7 @@ static void exec_next_prep_write(struct exec_data *data, uint16_t ehandle,
 	if (!next) {
 		bt_att_chan_send_rsp(data->chan, BT_ATT_OP_EXEC_WRITE_RSP,
 								NULL, 0);
-		free(data);
-		return;
+		goto done;
 	}
 
 	attr = gatt_db_get_attribute(data->server->db, next->handle);
@@ -1501,6 +1498,10 @@ error:
 
 	bt_att_chan_send_error_rsp(data->chan, BT_ATT_OP_EXEC_WRITE_REQ,
 								ehandle, err);
+
+done:
+	bt_att_chan_unref(data->chan);
+	bt_gatt_server_unref(data->server);
 	free(data);
 }
 
@@ -1561,8 +1562,8 @@ static void exec_write_cb(struct bt_att_chan *chan, uint16_t mtu,
 	}
 
 	data = new0(struct exec_data, 1);
-	data->chan = chan;
-	data->server = server;
+	data->chan = bt_att_chan_ref(chan);
+	data->server = bt_gatt_server_ref(server);
 
 	exec_next_prep_write(data, 0, 0);
 
-- 
2.43.0

