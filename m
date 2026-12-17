Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505595;
	b=j35tIEn2Xb34ZkqAvAsw9uzh4CBzBxDKeWHvPDwJi8NKBqQX6Fa74kMbG89GVFRi0Lbp
	 91D13HnhOUOvXbai28NKgR6dSGQDHe5FEE/9qSx7oD4l2rRqEmJKpwNtpbice206bzue/
	 kWbmroolDrW13PvPi++ZrrL7XJsM6a4MWlV9bnIvZ2zvfEZfymtGX+taCLKyGyJG/KCPd
	 r166rucOWa6KPqJSz4Ha2Ri6HY/nQgFh5QOyqt8w+mf/vpY1lsloQtqUYaUb7QphvwAtv
	 M0yr6lIY1myDXpDMcA7k1x/ZaWJJoZ8AaYscFHXkKZtJqgJTjWrhMM4RqxdhjcEZgVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7f+dP8XAPuAyj0HFh7Xh2TvHPnbPTzxJl3ypwhvg8zQ=;
	b=NN9wunhK/Q54YJXb7NwWVuCUQvCUvVsEFYc0CqM2VYlwIW8mL4vsfG9xQCjQA3Tamd4W
	 cnv3coq1QkU4OSiMwt6hg98H9vMTxELFGN0f2QtcOmj2DJjyZWtf8B0YTnKTw6tM+QUjh
	 tZzg5KRO2YpaDwzk2mnIKtk/r9Mm6KL88ERDDQfqssOE6Xkdm0l44OSxOMQDkeG+4u407
	 iu3FyyGNj4jGTAO9BttEIgpWhVkmF1NodJm0m5E7AGoCAEJXkO6HRp/LAhpAVp2O8Tn6r
	 /71acUN3Q10qlkhTPdAzOkUqEFfbz70MVXszk+xGTXOzUIrW85ZI0jtEDNJMZcuPTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=iyrIqvrm;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B479B606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B479B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=iyrIqvrm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso421384f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797505593; x=1798110393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7f+dP8XAPuAyj0HFh7Xh2TvHPnbPTzxJl3ypwhvg8zQ=;
        b=iyrIqvrmbGaGOGFazPAWl+kYnztpEjMufMkXhHM4uGmT1FlaRfcbIyGM2nK4m+pJcM
         3HRReBw97CZkyOJy6Pqr7o2eqM0XR75AHmrT4D51sJJOB0nW28Q2KeKH+IShrJBkxrmd
         /QtcDQAwFjKcUqXDWEbH54w/H3xdqgJqq4B0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505593; x=1798110393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7f+dP8XAPuAyj0HFh7Xh2TvHPnbPTzxJl3ypwhvg8zQ=;
        b=MWcE0TBVzbDJ07IlCAJgU2Kp0nsmZ7YJQvO9ZQgE3PcaHyndUEicS3bT36Mga1tapF
         cwPDfnRZ62MO4cF+MPQIFsl3GO5eIxUL1zdJcflDR+yWdW1RHZ46HVYQmJA74d/SBZgT
         wJDKjVvebKnaO4zaM4qmcMRKgYyZcKiZUll7IkizAkJjIDqvz/sUD0WAT5jh5j5aajUA
         PgP6oUE4+7mPihyE9N/YeAb9o84VAgapiyPsgMtmNQDisDIdU7JyxbtTRr4O2ymnE8Ts
         NQS9z0AtgdUBAdJlFRWSK8vDjRKon4L56121Z48Q0PKOhlNoSL6/0QYkI/1143k2UvFF
         w0hw==
X-Gm-Message-State: AB4q+uEgTYxJAo0uGOyRcogfHoMRUDrLPuZu0mX/9TXYfQNOtnWZ/aH0
	FfRMREg3aYjkNRS3+0fXX76CzbXTm1Ni1We/uvN2BLyDCdFMzd+MDoSr7ewX95JJO1bnoP8qPLO
	0xBS8qxc=
X-Gm-Gg: AZFdTZfubBmi7i1LOx3gHg6xOJik4YOy2annR7REBi8pjEdt5ZwIG9w6CX+cMxYymC6
	aoH5xgHaL1y6+TfzVAnmhwJZNBxdcSoC5/ztXgNLNXs3z/fo25bIcidX/C6/khXpvZwLgZ1hiKD
	oyh9iU/UeuXdfT4lQFXhn8wlo9ewqv1QYZUcxDoOuJ9An7/uI02mXNwCAhmztV3zJzyDSH2tWDT
	mSJmIF9ckCr7p38dSLagZ/6B9VVpjvci45bTWiB9OhrsajftQiEp2rQGTCRsmEo/uHo13GmXEUa
	ydNmZo2Xyw5h8zSBVq5zhPOy8wW05mHbLhA6RZIbXo28w8IJNYUkuNHvypwBUHf+yKRCX1hbRIM
	ilEehQ8VVSqDXOETIRfjBFO/q/0KlY7FsNTK0O3zWuTE3OxiPA9l+iNvKYQga7LEWxLKICqORdh
	J+aKt7YBITu93uuwkLVUld9hf/5wiM73E/+Ylvba81xDnmPTIaqfyBdVVwpg5iq3iJeqbQlw1bw
	hI+YiQyz+aRfR/56grVXW7IwQEayaHjDDM3yMrsv7Ax9hmL++aSVJt/sYE5IrQyc26rvxc8Xul2
	hEu+sf3gi6QOsqwY24UwbpXbXQWTxa7P/AKpqvm3MJJrDJqEZBJNYFOB7dxLruZgI59dGEodn3N
	6JKSVrIQOuYQ=
X-Received: by 2002:a05:6000:290f:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4ec1e238417mr2287033f8f.33.1797505593050;
        Thu, 17 Dec 2026 03:06:33 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:8158:78e4:5a52:9a2c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm6484394f8f.16.2026.12.17.03.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:06:32 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ 2/3] shared/gatt-server: Fix use-after-free of disconnected channel
Date: Thu, 17 Dec 2026 12:06:27 +0100
Message-ID: <20261217110628.1056411-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
References: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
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

