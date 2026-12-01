Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154787;
	b=e7wsxatCY1H5HDNUIzg7o+t9abf7YcZmK7MvBv/ohL1eFnCV43Z0j2y52md7aVrPDMMt
	 zJkNTUv8m/Ze20bpBjaB2SQu9/QOla2M+//UGHwwbVSFsVdxaWXv3htNX0Y3sua5pPhts
	 p7em/n0VBgZFg4NpBbelsyr90JICUmvrsK4Z7o2gFAs2c5L1eQ2kAtGI6SIr102ZBlfFi
	 7ArI/V5HMSeEmlrNLvg9st8ec0+qDubRkTF/jzr4F5w/+kziMxfNpHU3Zhz9c4RhqY0Rv
	 ihYBLuYSSZQAux6JiFOV6gORuQJ8gO68bOd6tLFXRWlL6ShIARvP1o8RDmFBzTbyMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I5uvFAo1F6mp3N632bst9GAVVTR6BUrdf90l2kB6Qh8=;
	b=yGfXgUWWo4BNeLOtZ8npmOJEw76f+eNPRKMbja3b7i+oH2ZSQ/MvV4mbwglIvgmhhcxm
	 wzzftNh+aYs2l7teP3uVgR2yFe0w7rH3IDWEtoqmOktRFRtQ0oRX3MtWa00jsh7ndZtA7
	 uy9oWfl5fdieBrNSWQB1Vrj49NNQqZF6xNkyEXMsRiryNe7ljVN6lhlTosex9ioO469e4
	 BOcJFrFsNpTyfX5GBK7AKTTQs02QhXMGUD7rykqTn7KaBlTi2YNoXLP39wnIRYmqVzq3W
	 SfuqYQxdaO/Q+GsXUtRvQRUHC3FT3jSfoSvlOhOYca2WCvV+sfbZur6wKxJipUw/wVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=XkPidps0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2610606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2610606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=XkPidps0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so117494835e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154785; x=1796759585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5uvFAo1F6mp3N632bst9GAVVTR6BUrdf90l2kB6Qh8=;
        b=XkPidps0IHBVDzQoFeAy1oJmW7mWrTgQDHoMOiQHS59jneARXIcb/+CtbtH4+VxefK
         hedUfL/cU2ZGcruWPgLvF6tjIOYIiSP03mjLxGiqDSgcJKevQ2fQjFAb0dzb1+kzJPyI
         FVgzYpuU7rENolxY+qTxdBpjNn8sUlfP/vu1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154785; x=1796759585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5uvFAo1F6mp3N632bst9GAVVTR6BUrdf90l2kB6Qh8=;
        b=C9VwhVeIg4MgxggIJDetyikNBdhgO3HI5xr1/MkcowxMDhz48B9FA//XCfPaMSdVzA
         lQPDbUemG4cvuIHKRUN5gstj5mHHRyShRcSZi3WfNIjzh2+O4toMMwbwzQIamOBD1Hix
         j3FdRy1z7OWuBQ7cvNm/SCIsSa3ku5k/BYl20Zy+vmoB/5OSFs4LdkZC9EhsQihD0epS
         OK0i8T8tqIpge0+Al4Kj0H6gGroZeWrluulQ4e2DWnOhpMNLxefrgAr3b00NY9IvyRg1
         XulMFZW7aV9BMfJI7jOMOIKrpz1ysQmlQvanqKbFYAlXDcLSVKqvFuP1otfhRXjtg+o1
         R8Sg==
X-Gm-Message-State: APuU4Z+TMxA7uTj+B/xNEMIqw/Iawdg0iuhmIDvtg53k1OX28BpbvYsi
	NZyinUlihtDZ/qal90IsCNEcI004RQHiIOqPV1gaSERg/6XauUcSLN/3892jU5+qwo0VuxgVj8a
	Xrza8
X-Gm-Gg: AZFdTZelh60b59Hk3lpyv5HY5+JpFDeFAScgDUXdvPjfs7hg7fYrjp5uEz86C+9rd+l
	0NcI9NAYWTbsIn3Mi5/8XsRKorTBDJTOyWex6F99MbQW4UfQoU+YOGqtWyyTTE6Qli3apntwf0Z
	6Sx0mTyqrQZF5LYJvvotJhierw263lEGZ3J9qRJ2aFfMv9jYM3gcHYQjP52PcdaT79V0G96i4nP
	qZ1kq6lIJPaulr56fvzxQPh4le6fFUGF7i8f7hPMIwQbr9FcZXMTKc8Mq0WZckaVFvEpzhVF15S
	5rSXzoEw80nZaVOMc/vPrmAgbzcy5cnqddKxPtsaqRTDpNYUqxmwm+w7xeCnGB9v9pWDwEUH5NT
	SV/7taKVaHEK0jyZBdCeLt1II2KQAw6p/4lhMSX9qYfcxd5JVW91IhFWjznavWZCxQbZ1tz0CJP
	YSHe+jIEFBNIGEyiPJFkVXUPBMfUhZBFtNi2hU9/SYue0fPgpca2ikD7DA8ibO40x56KS22pbPn
	ecXFJUIRzQaSxcLyGXpQ7HTOMkNtC/wThIsd/vMjUQgIXHbV4XWMZE9/Ezr5ajDcQhZ5vVPNQ2S
	JfRu8w/JyARhhXU5Irkv6jkQDCPNhNxomEoWpbJYZgb6LnYuC+lIYKZ8Uj08H9f/KaU=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr895258335e9.6.1796154785101;
        Tue, 01 Dec 2026 11:53:05 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm982977105e9.15.2026.12.01.11.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:04 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 2/4] shared/vcp: Add bt_vcp_get_mute and bt_vcp_set_mute
Date: Tue,  1 Dec 2026 20:52:59 +0100
Message-ID: <20261201195301.3564236-2-simon.mikuda@streamunlimited.com>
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

As a client, keep the Mute field of the remote Volume State next to the
volume, and setting it writes Mute or Unmute to the remote Volume
Control Point. As a server, both read and update the local Volume
State, which all server sessions share, and a change is notified.

The volume callback now also runs when only the mute state changes, so
its user sees a remote client muting or unmuting the server.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/vcp.c | 121 +++++++++++++++++++++++++++++++++++++++++++++++
 src/shared/vcp.h |   3 ++
 2 files changed, 124 insertions(+)

diff --git a/src/shared/vcp.c b/src/shared/vcp.c
index 197084f50..1c836c86c 100644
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
 
@@ -1027,6 +1030,13 @@ struct vocs_op_handler {
 	{}
 };
 
+static void vcp_mute_changed(struct bt_vcp *vcp)
+{
+	/* The volume callback reports any Volume State change */
+	if (vcp->volume_changed)
+		vcp->volume_changed(vcp, vcp->volume);
+}
+
 static void vcs_cp_write(struct gatt_db_attribute *attrib,
 				unsigned int id, uint16_t offset,
 				const uint8_t *value, size_t len,
@@ -1041,6 +1051,8 @@ static void vcs_cp_write(struct gatt_db_attribute *attrib,
 	};
 	uint8_t	*vcp_op;
 	struct vcs_op_handler *handler;
+	struct vol_state *vstate;
+	uint8_t mute;
 	uint8_t ret = BT_ATT_ERROR_REQUEST_NOT_SUPPORTED;
 
 	DBG(vcp, "VCP Control Point Write");
@@ -1081,7 +1093,13 @@ static void vcs_cp_write(struct gatt_db_attribute *attrib,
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
@@ -2095,6 +2113,8 @@ static void vcp_set_volume_complete(struct bt_vcp *vcp)
 {
 	bool resend = vcp->pending_op.resend;
 	uint8_t volume = vcp->pending_op.volume;
+	bool resend_mute = vcp->pending_op.resend_mute;
+	uint8_t mute = vcp->pending_op.mute;
 
 	vcp_client_op_clear(&vcp->pending_op);
 
@@ -2105,6 +2125,12 @@ static void vcp_set_volume_complete(struct bt_vcp *vcp)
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
@@ -2126,6 +2152,7 @@ static void vcp_vstate_notify(struct bt_vcp *vcp, uint16_t value_handle,
 
 	vcp->volume = vstate->vol_set;
 	vcp->volume_counter = vstate->counter;
+	vcp->mute = vstate->mute;
 
 	if (vcp->volume_changed)
 		vcp->volume_changed(vcp, vcp->volume);
@@ -2257,6 +2284,99 @@ uint8_t bt_vcp_get_volume(struct bt_vcp *vcp)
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
+	vstate->mute = mute;
+	vstate->counter = -~vstate->counter; /*Increment Change Counter*/
+	gatt_db_attribute_notify(vdb->vcs->vs, (void *) vstate,
+			sizeof(struct vol_state), bt_vcp_get_att(vcp));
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
@@ -2370,6 +2490,7 @@ static void read_vol_state(struct bt_vcp *vcp, bool success, uint8_t att_ecode,
 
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

