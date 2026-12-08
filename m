Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746850;
	b=bQm20JmQTsBRjt2CCLSu6ozDlAUEyfsvfp+prIkt/tEChEvUw99OG/h5wlrFM7fwh3Sn
	 wLpfKEGje0hWeJI1o0iT22Mi+m13+8e48SciIUpShO+o6NHM5oJLIpFrmmwcNXGvy4NWF
	 aDW49iRXTedUtcfg3SgvAAlru449wpHzQPPdVEdRRzAFKXXVmj6kZb4JjEkjKYCfHsjNm
	 YfsyCU6swageEyXHPUbDcBhGkFh+HRTOmS+25Io3Fs8wle84Ea6mmGhY0XlsrLqVQ8j32
	 zZxCJbd0jxe1r+QsHtExnr1+hNnfPCbm68q8J2p01/QEPw7xBpQULQ50UOTWCWQcl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NLGXqxRpGORe972VEx7/bVeJjQHOFB1OPMd+qmXzoTM=;
	b=Fnzmh4XjqFVEPNLrvOVksyh9ekOZEvjbaMH9+1WOCl9P+RUU1sFeiWOfaads4MOqnh2o
	 xWQRyRC41cpwxcYsOmWUXOQEz3CkOOeGp9F/6zdgFOjV5WDuqkNk7Hd8ZY0SPW/JTZV93
	 DIBX1PjY9crF3qv/dDhm+0lYftzzCjq872QTER7cclXUMNIpIBbFnfOHpdH5FSWynQ2tt
	 nL5EbzlL0hIu2vzZLQSO8wTT0DTHZvaM7Ny/MuznaUr2pF9qyWrz2Q1mxMlGNcvrD+Bbu
	 YXZHZ/RtNJRNLyqG8aplfvKGahWehzYQ/Z5f/uC7IWXBqg6akgx6+kuHECG8yyBEM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=vOndPT8L;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDB3606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=vOndPT8L
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso9614525e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796746848; x=1797351648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLGXqxRpGORe972VEx7/bVeJjQHOFB1OPMd+qmXzoTM=;
        b=vOndPT8LCaZk7F85oFnyPo2b6AZl6Ok4VLLJ5ZxnVlm7GPn0wUCHjsi8L7qTP41Wdy
         WQN1WdeFPla37l+cRiwHZkWAcnGxfrSaYij8McXca51Gu8hj0JXNJ1r5F9Gi69edDvYt
         tW3ua3Q3qbW70w5NexjAi1ahXCrEn/6MpjyQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746848; x=1797351648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NLGXqxRpGORe972VEx7/bVeJjQHOFB1OPMd+qmXzoTM=;
        b=t4qjxQGcR1V7nyORPryIF0A7iu/43tv05M4EmVPrLA+Wc5r0SZMrr/tpI2f/bJVtLK
         P2+HXGX45QCxUq+XNM+jbyni65n1Q4bzxnq62jsnfEnTikgUk+5kF+pCO16dNXrP7kMN
         SOybPV7jZGCE6Ro9u9WMm64aY75GobGgsShLZGKtTZEMcClvVwUVEt5c0+zvMLG7Y0Zi
         PrbNyCeSQBBVeBhg9f4uCR6Qtx3QNVbeQvrKyDlwpjJpbnHNQuxRimhVk3GOp9yLm+bY
         hOWOlgOfscY8ZfMIWo41BfIBYmHmMqz65cujhYtT/FSTLeCI7wVE4yCRpnl5UUdy6Tqw
         keYg==
X-Gm-Message-State: APuU4Z9X6wUUxvf9b3y00aXQuHXr1gBbGOLEtjAdktl3j03CTXD2zjZR
	xmIXfkTNqN/VJfGJGzqZNBFpbLlGeVtZZ9p+m7zjSZ66J1svRF0iVifftscT5vJHlCUW2PFZYmK
	2ReAEJ2I=
X-Gm-Gg: AZFdTZeU+7dpJce6Y6+igi7tFvtzQboaqmRK9JuJLBeDLbLAUypJH5A27xsV7UY+jRC
	0Sg7dLahGfDZl1PRcZQqs+bVfKkYrMcZQbE4NwdRLVIiMg66QVjjumtyogN3tL0zq0bEvIIF+tT
	lb6xP3Xr4euCg7/dc/IE+mxrfpN3dlFqvnNbJH1g0696uJyXikw+OA4MLWu2FE0kTlHtLqQQBIJ
	gWABEw+mll+E+NMOEFzazNGdRE1Y0zZipXiqjQaj+4mXoiknlxpDWuKzwtWspZ3Si6UAjyOGAk2
	RI9j6OB8OOSKzwmLu1FuJs7D83SB7OBDhjHXujGeySZzEIJV0KHyuDjIFP1vgjmOk0X8m7Mec2t
	CpNKHVTKs/xGIfCGvDuSKN8vbUPE0GRQPPPlWSjJ9tS62IDsUAPQMNRRZkPIm8txV+HrW++L6PY
	61Ad3Dt+ErLhbrAm6AlFcw31Xc6gFcZvIYtKn3f01sGLwBCNO8BlWTSc3hdV7M7fnhbH721PxYI
	upoXz0hbGLzHpXphrtZvw7AShrJe9IQfgPZSwW1GoRMZY5qm6u2hHw0YCtJU+XHw4aIiWQyIdSr
	sY4P6i2UB/Ql5POIZgYIHi6N75VY/FNdghjfXv3jD3v012wAYw==
X-Received: by 2002:a05:600c:3b07:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc06bae0b7mr71143985e9.6.1796746847881;
        Tue, 08 Dec 2026 08:20:47 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:924f:33dc:c6ff:1792])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c01020sm77613095e9.15.2026.12.08.08.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:20:47 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 2/4] shared/vcp: Add bt_vcp_get_mute and bt_vcp_set_mute
Date: Tue,  8 Dec 2026 17:20:36 +0100
Message-ID: <20261208162039.2591293-2-simon.mikuda@streamunlimited.com>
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

As a client, keep the Mute field of the remote Volume State next to the
volume, and setting it writes Mute or Unmute to the remote Volume
Control Point. As a server, both read and update the local Volume
State, which all server sessions share: a change is notified to every
subscribed client and reported to every server session.

The volume callback now also runs when only the mute state changes, so
its user sees a remote client muting or unmuting the server.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/vcp.c | 133 +++++++++++++++++++++++++++++++++++++++++++++++
 src/shared/vcp.h |   3 ++
 2 files changed, 136 insertions(+)

diff --git a/src/shared/vcp.c b/src/shared/vcp.c
index 197084f50..073b016f7 100644
--- a/src/shared/vcp.c
+++ b/src/shared/vcp.c
@@ -181,6 +181,8 @@ struct bt_vcp_notify {
 struct bt_vcp_client_op {
 	uint8_t volume;
 	bool resend;
+	uint8_t mute;
+	bool resend_mute;
 	bool wait_reply;
 	bool wait_notify;
 	unsigned int timeout_id;
@@ -216,6 +218,7 @@ struct bt_vcp {
 
 	uint8_t volume;
 	uint8_t volume_counter;
+	uint8_t mute;
 
 	struct bt_vcp_client_op pending_op;
 
@@ -1027,6 +1030,24 @@ struct vocs_op_handler {
 	{}
 };
 
+static void vcp_mute_changed(struct bt_vcp *vcp)
+{
+	const struct queue_entry *entry;
+
+	/* The volume callback reports any Volume State change */
+	if (vcp->volume_changed)
+		vcp->volume_changed(vcp, vcp->volume);
+
+	/* The other server sessions share the local Volume State */
+	for (entry = queue_get_entries(sessions); entry; entry = entry->next) {
+		struct bt_vcp *other = entry->data;
+
+		if (other != vcp && !other->client && other->ldb == vcp->ldb &&
+						other->volume_changed)
+			other->volume_changed(other, other->volume);
+	}
+}
+
 static void vcs_cp_write(struct gatt_db_attribute *attrib,
 				unsigned int id, uint16_t offset,
 				const uint8_t *value, size_t len,
@@ -1041,6 +1062,8 @@ static void vcs_cp_write(struct gatt_db_attribute *attrib,
 	};
 	uint8_t	*vcp_op;
 	struct vcs_op_handler *handler;
+	struct vol_state *vstate;
+	uint8_t mute;
 	uint8_t ret = BT_ATT_ERROR_REQUEST_NOT_SUPPORTED;
 
 	DBG(vcp, "VCP Control Point Write");
@@ -1081,7 +1104,13 @@ static void vcs_cp_write(struct gatt_db_attribute *attrib,
 	if (handler && handler->str) {
 		DBG(vcp, "%s", handler->str);
 
+		vstate = vdb_get_vstate(vcs->vdb);
+		mute = vstate ? vstate->mute : 0;
+
 		ret = handler->func(vcs, vcp, &iov);
+
+		if (!ret && vstate && vstate->mute != mute)
+			vcp_mute_changed(vcp);
 	} else {
 		DBG(vcp, "Unknown opcode 0x%02x", *vcp_op);
 		ret = BT_ATT_ERROR_OPCODE_NOT_SUPPORTED;
@@ -2095,6 +2124,8 @@ static void vcp_set_volume_complete(struct bt_vcp *vcp)
 {
 	bool resend = vcp->pending_op.resend;
 	uint8_t volume = vcp->pending_op.volume;
+	bool resend_mute = vcp->pending_op.resend_mute;
+	uint8_t mute = vcp->pending_op.mute;
 
 	vcp_client_op_clear(&vcp->pending_op);
 
@@ -2105,6 +2136,12 @@ static void vcp_set_volume_complete(struct bt_vcp *vcp)
 		DBG(vcp, "set pending volume 0x%x", volume);
 		bt_vcp_set_volume(vcp, volume);
 	}
+
+	/* If the volume request above is in flight, this one waits for it */
+	if (resend_mute) {
+		DBG(vcp, "set pending mute 0x%x", mute);
+		bt_vcp_set_mute(vcp, mute);
+	}
 }
 
 static void vcp_vstate_notify(struct bt_vcp *vcp, uint16_t value_handle,
@@ -2126,6 +2163,7 @@ static void vcp_vstate_notify(struct bt_vcp *vcp, uint16_t value_handle,
 
 	vcp->volume = vstate->vol_set;
 	vcp->volume_counter = vstate->counter;
+	vcp->mute = vstate->mute;
 
 	if (vcp->volume_changed)
 		vcp->volume_changed(vcp, vcp->volume);
@@ -2257,6 +2295,100 @@ uint8_t bt_vcp_get_volume(struct bt_vcp *vcp)
 	return vcp->volume;
 }
 
+static bool vcp_set_mute_client(struct bt_vcp *vcp, uint8_t mute)
+{
+	struct bt_vcs_param req;
+	uint16_t value_handle;
+	struct bt_vcs *vcs = vcp_get_vcs(vcp);
+
+	if (!vcs || !vcs->vol_cp) {
+		DBG(vcp, "error: vol_cp characteristic not available");
+		return false;
+	}
+
+	if (!gatt_db_attribute_get_char_data(vcs->vol_cp, NULL, &value_handle,
+							NULL, NULL, NULL)) {
+		DBG(vcp, "error: vol_cp characteristic not available");
+		return false;
+	}
+
+	/* Like volume, wait for the op in flight: it changes the counter */
+	if (vcp->pending_op.timeout_id) {
+		vcp->pending_op.mute = mute;
+		vcp->pending_op.resend_mute = true;
+		return true;
+	} else if (vcp->mute == mute) {
+		return true;
+	}
+
+	req.op = mute ? BT_VCS_MUTE : BT_VCS_UNMUTE;
+	req.change_counter = vcp->volume_counter;
+
+	if (!bt_gatt_client_write_value(vcp->client, value_handle, (void *)&req,
+					sizeof(req), vcp_volume_cp_sent, vcp,
+					NULL)) {
+		DBG(vcp, "error writing mute");
+		return false;
+	}
+
+	vcp->pending_op.timeout_id = timeout_add(VCP_CLIENT_OP_TIMEOUT,
+					vcp_set_volume_timeout, vcp, NULL);
+	vcp->pending_op.wait_notify = true;
+	vcp->pending_op.wait_reply = true;
+	return true;
+}
+
+static bool vcp_set_mute_server(struct bt_vcp *vcp, uint8_t mute)
+{
+	struct bt_vcp_db *vdb = vcp_get_vdb(vcp);
+	struct vol_state *vstate;
+
+	if (!vdb) {
+		DBG(vcp, "error: VDB not available");
+		return false;
+	}
+
+	vstate = vdb_get_vstate(vdb);
+	if (!vstate) {
+		DBG(vcp, "error: VSTATE not available");
+		return false;
+	}
+
+	if (vstate->mute == mute)
+		return true;
+
+	/* Every client of the local VCS sees the state and counter change */
+	vstate->mute = mute;
+	vstate->counter = -~vstate->counter; /*Increment Change Counter*/
+	gatt_db_attribute_notify(vdb->vcs->vs, (void *) vstate,
+			sizeof(struct vol_state), NULL);
+	vcp_mute_changed(vcp);
+	return true;
+}
+
+bool bt_vcp_set_mute(struct bt_vcp *vcp, uint8_t mute)
+{
+	if (vcp->client)
+		return vcp_set_mute_client(vcp, mute);
+	else
+		return vcp_set_mute_server(vcp, mute);
+}
+
+uint8_t bt_vcp_get_mute(struct bt_vcp *vcp)
+{
+	struct bt_vcp_db *vdb;
+	struct vol_state *vstate;
+
+	if (vcp->client)
+		return vcp->mute;
+
+	/* Server sessions share the local Volume State */
+	vdb = vcp_get_vdb(vcp);
+	vstate = vdb ? vdb_get_vstate(vdb) : NULL;
+
+	return vstate ? vstate->mute : 0;
+}
+
 static void vcp_voffset_state_notify(struct bt_vcp *vcp, uint16_t value_handle,
 				const uint8_t *value, uint16_t length,
 				void *user_data)
@@ -2370,6 +2502,7 @@ static void read_vol_state(struct bt_vcp *vcp, bool success, uint8_t att_ecode,
 
 	vcp->volume = vs->vol_set;
 	vcp->volume_counter = vs->counter;
+	vcp->mute = vs->mute;
 }
 
 static void read_vol_offset_state(struct bt_vcp *vcp, bool success,
diff --git a/src/shared/vcp.h b/src/shared/vcp.h
index e031beafd..807d2bdbe 100644
--- a/src/shared/vcp.h
+++ b/src/shared/vcp.h
@@ -42,6 +42,9 @@ void bt_vcp_detach(struct bt_vcp *vcp);
 uint8_t bt_vcp_get_volume(struct bt_vcp *vcp);
 bool bt_vcp_set_volume(struct bt_vcp *vcp, uint8_t volume);
 
+uint8_t bt_vcp_get_mute(struct bt_vcp *vcp);
+bool bt_vcp_set_mute(struct bt_vcp *vcp, uint8_t mute);
+
 bool bt_vcp_set_debug(struct bt_vcp *vcp, bt_vcp_debug_func_t cb,
 			void *user_data, bt_vcp_destroy_func_t destroy);
 
-- 
2.43.0

