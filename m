Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713535;
	b=ych7fweakVejvlG0nFhOT8/8k0BkbhypNfqK77b4+4xX9kpZ4LVgs+wXSJz8xMROSyVB
	 vXS62sIFM5x79Km65CYSr8AzLFnTCKuPWeJbJUJwJW9f8JYWktB7ZIXeoaLObwGlHPkPc
	 1cFvLcej7RQyWwFQ1qy3CuO2ukmVOj7Zb8dp9TJWBtQpGrdztn8uK+167GbKmDUZZTMAU
	 p8hunjW6aA3RMtu+CMOxIFxA2pmSa7mLmnYnjMpmbZHIFJJ4rxCIA4S43TyR+K6MY47gS
	 EI14SEepTO0LxYFGhtTUxdF7YoaxnuLGfPFE/7f5HzUCYm7wQ+0uTX7soUO7BXpSHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=79x9CAopffLjhqRc6X+Vv3PItpjsHQzekdicYZU2viM=;
	b=kWiBs+V6tFhAjMWpTh9AoBgop7H+IiTOUqVXPg6GX4D03USWZxNuYOJsQZU9B2q4SIpT
	 HvsbikrnymO6EjNHdm0ls03QeIcdLfsjMPTelqDlZdA8Gnv+FYMVpUfo85VJtM4eUQdqd
	 JXfw3oZk68/m2Sl1NrDONdCHSXfyjbYJAH0QQZV9Y+jmIk2+aXefYH47N1yuVZbbsw1Y6
	 TL/EvEJ325Aih4kPUykC3t1i/q1Put39lLKT6QvFNSTb0xJpmFx3gvetor0JYZnBmMTdo
	 pxG8tJYvHvbNlQuXu3XjOe9dX9OWRDBc6GCx0/7kU+HTbPvRDKRxX9tkcQ6ugE8er2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAwwLvny;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8C4606A68C
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8C4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAwwLvny
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf3e537fddso2608805e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713534; x=1799318334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79x9CAopffLjhqRc6X+Vv3PItpjsHQzekdicYZU2viM=;
        b=XAwwLvnyNGbA13UNXKs0zVzLmFQhbju7YjGs93vBQwVyMSWEnjc090fn3gFDmznT/C
         Vrl0/B/l8xRrDFKSQeWa6dOTXuCH4VUeJllE377DBNyTaiQ30UM0s3tEszxdEE+YVU9J
         4J33m0D96GgzqEsWYZa+CG0CG7il+l+diU3jxIrYGLHKwiIV2soH4mgoCQ5d/8a1CUqu
         NGtXGVzZgudUY+4LAUl0d9jOzxitefJwTBHdLsH43xNXRjA7I7ujvmpVdoI29rR+hzfx
         hnsTIDShEeJ/6EDtpoEPy4/RC3a3QVKbUeNBO68INMt7Ko0KXS5rOw6dBBBM4NNAcXch
         jPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713534; x=1799318334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79x9CAopffLjhqRc6X+Vv3PItpjsHQzekdicYZU2viM=;
        b=eAXtm4wZyexjIIhShc8grGEyCJ1NNUFkSg60ivpmmZJYXGUhP8xXf9cZ34FGduHsX9
         zNoyybKm5P3DefiP0NngoV4hLxbfdPhR8Gc72dWsB0GtIqI7p4sranPcrN76Ec8EVRen
         vu/uhizLQwk9n6FH0a9mabzeR0yU8DOK8Ye5GpGuYlFF4lf3VewsM9vhPocHucwI/DO/
         gJsDH6wfSunI5pDMM5qyVX5MZz4jJWc8e12B+fMhaNxzofJr5+BF0AXHCny7KHhtoh8S
         Cq2CXuUpSmHm1rH7ovNrvF6OsmT2Z032lKJVnLqWPfGMcvdTOasriF830G0MMAp4CFIN
         FqHg==
X-Gm-Message-State: AB4q+uE6a5+dP+EUUmtrrb735apmwx1JVdCv2d0Lu4MprENMcLbZ15Ob
	zwLOXGwcitkayfEtTRVOMDYrx6cVCOxX9rdX+t7Zx9Px1o0rTh1i1Ikv57OhzOwq
X-Gm-Gg: AZFdTZecj/q2aNLFeqIbYhX6eWIoxfknW0NfrpyNQZzVQb+nbFCUdqxf4D34naqE/Nk
	SAvUbmrstV2VvjRimEtpQjoNgu2msgjJAy4Xx7Yl6AdGZkprPOPHWOA8QJ21jh+WsH49qell0f6
	TjQV2qq9rZtH5SabU0BxwcRflpePNRzNDB343zuvBFCzSE5GmkmrEOs28Vctd3KpN88Vg5T8cNw
	JAJjYH0v9VMj30wfxgALUEyN7a+L7ydroZnYI2GujKGhpew4Of76FL/Zxp6Su3A0ymXu0wYNDhE
	H+foKRbrBwYnf2Usd2fExmVLafQdhrzJQ34QGgd17xleUU+4nv+AMTm9fHs0bZ682bcCxU03z2n
	i4cmhJp5IzRkCJ57FEcwts6OAxY2cCaqFlft4V6P7S1q+ZELI2ZADcIVx3dDy1i63L0cuyVoC5E
	EwbP1OB9g3bl2lFuuREyBwcIJfD1/4ihtwocm00UzKOLIT5A8J0yGLcoT3UcY63qwFBqQ7aJnXJ
	D0Ql/VcP6XRsVGZiBMyrtGI7pMcs1O96Ugru/7XKrpKkspjUJ1sOx1lmRNzG3BbU03XeX8YuET3
	7zI8PoI8bm0zcGsz/fjqDPvPvGtxBxTf8HQ9BRFvlA501qvz0iKb3/D7hZIIzk2o+2dblxpj7mk
	=
X-Received: by 2002:a05:600c:e558:10b0:4bd:b4f2:264 with SMTP id 5b1f17b1804b1-4bdcf895a63mr296671225e9.2.1798713533637;
        Thu, 31 Dec 2026 02:38:53 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:53 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 05/10] emulator/btdev: Add PAwR advertiser
Date: Thu, 31 Dec 2026 11:38:34 +0100
Message-ID: <20261231103839.1924720-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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

Add the advertiser side of Periodic Advertising with Responses to
controllers of version 6.0 and later:

 - the PAwR Advertiser feature;
 - LE Set Periodic Advertising Parameters [v2], which checks the
   subevent parameters against each other and against the interval;
 - LE Periodic Advertising Subevent Data Request, sent once per
   periodic advertising interval for all subevents while the train is
   enabled;
 - LE Set Periodic Advertising Subevent Data, which takes the data of
   a subevent once per request. Data which was not asked for is
   refused with Command Disallowed: before the first request, a second
   time for one subevent, and for a subevent the train does not have.

LE Set Periodic Advertising Data is refused for a set with subevents.
Nothing is transmitted and no responses are reported, so the command
never answers Too Late or Too Early.

Assisted-by: Claude:claude-opus-5-5
---
 emulator/btdev.c | 299 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 298 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index e9db28168..ddf1502c9 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -270,6 +270,11 @@ struct btdev {
 	uint8_t  le_pa_data_len;
 	uint8_t  le_pa_data[MAX_PA_DATA_LEN];
 	uint8_t  le_pa_handle;
+	uint8_t  le_pa_num_subevents;
+	uint8_t  le_pa_num_rsp_slots;
+	bool     le_pa_data_requested;
+	uint8_t  le_pa_subevents[16];	/* Subevents which wait for data */
+	unsigned int le_pa_subevent_id;
 	uint8_t  le_ltk[16];
 	uint8_t  hdt_def_mic_len;
 	uint8_t  hdt_def_format;
@@ -712,6 +717,11 @@ static void btdev_reset(struct btdev *btdev)
 		btdev->inquiry_id = 0;
 	}
 
+	if (btdev->le_pa_subevent_id > 0) {
+		timeout_remove(btdev->le_pa_subevent_id);
+		btdev->le_pa_subevent_id = 0;
+	}
+
 	/* The receivers synchronized to a BIG of the broadcaster lose it */
 	while ((big = queue_find(btdev->le_big, match_big_broadcaster, NULL)))
 		le_big_terminate(btdev, big, BT_HCI_ERR_CONN_TIMEOUT);
@@ -6035,6 +6045,10 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 	queue_remove(dev->le_ext_adv, ext_adv);
 	free(ext_adv);
 
+	/* The subevents go with their set */
+	if (dev->le_pa_handle == cmd->handle)
+		dev->le_pa_num_subevents = 0;
+
 	cmd_complete(dev, BT_HCI_CMD_LE_REMOVE_ADV_SET, &status,
 							sizeof(status));
 
@@ -6060,6 +6074,7 @@ static int cmd_clear_adv_sets(struct btdev *dev, const void *data,
 	}
 
 	queue_remove_all(dev->le_ext_adv, NULL, NULL, le_ext_adv_free);
+	dev->le_pa_num_subevents = 0;
 
 	cmd_complete(dev, BT_HCI_CMD_LE_CLEAR_ADV_SETS, &status,
 							sizeof(status));
@@ -6084,6 +6099,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
 		dev->le_pa_handle = cmd->handle;
+		dev->le_pa_num_subevents = 0;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
@@ -6091,6 +6107,244 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 	return 0;
 }
 
+/*
+ * The intervals and the response slot delay are in units of 1.25 ms, the
+ * response slot spacing in units of 0.125 ms.
+ */
+static bool pa_params_v2_valid(const struct bt_hci_cmd_le_set_pa_params_v2 *cmd)
+{
+	uint16_t min_interval = le16_to_cpu(cmd->min_interval);
+	uint16_t max_interval = le16_to_cpu(cmd->max_interval);
+	uint16_t subevent_interval = cmd->subevent_interval;
+
+	if (min_interval < 0x0006 || min_interval > max_interval ||
+						cmd->num_subevents > 0x80)
+		return false;
+
+	/* Without subevents the other parameters are ignored */
+	if (!cmd->num_subevents)
+		return true;
+
+	/* With a single subevent the response slots are checked against
+	 * Periodic_Advertising_Interval_Max in place of Subevent_Interval,
+	 * whichever interval the controller selects (Core Specification,
+	 * Vol 4, Part E, 7.8.61). Nothing is sent in the slots here.
+	 */
+	if (cmd->num_subevents == 1)
+		subevent_interval = max_interval;
+	else if (subevent_interval < 0x06 ||
+			cmd->num_subevents * subevent_interval > min_interval)
+		return false;
+
+	if (!cmd->num_response_slots)
+		return true;
+
+	/* The response slots follow the packet and end with the subevent */
+	if (!cmd->response_slot_delay ||
+			cmd->response_slot_delay >= subevent_interval)
+		return false;
+
+	if (cmd->num_response_slots > 1 &&
+			(cmd->response_slot_spacing < 0x02 ||
+			cmd->response_slot_spacing * cmd->num_response_slots >
+			10 * (subevent_interval - cmd->response_slot_delay)))
+		return false;
+
+	return true;
+}
+
+static int cmd_set_pa_params_v2(struct btdev *dev, const void *data,
+							uint8_t len)
+{
+	const struct bt_hci_cmd_le_set_pa_params_v2 *cmd = data;
+	struct bt_hci_rsp_le_set_pa_params_v2 rsp;
+
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
+	memset(&rsp, 0, sizeof(rsp));
+	rsp.handle = cmd->handle;
+
+	if (!queue_find(dev->le_ext_adv, match_ext_adv_handle,
+					UINT_TO_PTR(cmd->handle))) {
+		rsp.status = BT_HCI_ERR_UNKNOWN_ADVERTISING_ID;
+		goto done;
+	}
+
+	if (dev->le_pa_enable) {
+		rsp.status = BT_HCI_ERR_COMMAND_DISALLOWED;
+		goto done;
+	}
+
+	if (!pa_params_v2_valid(cmd)) {
+		rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+		goto done;
+	}
+
+	dev->le_pa_properties = le16_to_cpu(cmd->properties);
+	dev->le_pa_min_interval = cmd->min_interval;
+	dev->le_pa_max_interval = cmd->max_interval;
+	dev->le_pa_handle = cmd->handle;
+	dev->le_pa_num_subevents = cmd->num_subevents;
+	dev->le_pa_num_rsp_slots = cmd->num_response_slots;
+
+done:
+	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS_V2, &rsp, sizeof(rsp));
+
+	return 0;
+}
+
+static int cmd_set_pa_subevent_data(struct btdev *dev, const void *data,
+							uint8_t len)
+{
+	struct iovec iov = { .iov_base = (void *) data, .iov_len = len };
+	const struct bt_hci_cmd_le_set_pa_subevent_data *cmd;
+	const struct bt_hci_le_pa_subevent_data *se;
+	struct bt_hci_rsp_le_set_pa_subevent_data rsp;
+	uint8_t seen[sizeof(dev->le_pa_subevents)] = {};
+	uint8_t i;
+
+	memset(&rsp, 0, sizeof(rsp));
+
+	cmd = util_iov_pull_mem(&iov, sizeof(*cmd));
+	if (!cmd)
+		return -EINVAL;
+
+	rsp.handle = cmd->handle;
+
+	if (!queue_find(dev->le_ext_adv, match_ext_adv_handle,
+					UINT_TO_PTR(cmd->handle))) {
+		rsp.status = BT_HCI_ERR_UNKNOWN_ADVERTISING_ID;
+		goto done;
+	}
+
+	/* Only a running train with subevents asks for data */
+	if (!dev->le_pa_enable || dev->le_pa_handle != cmd->handle ||
+						!dev->le_pa_num_subevents) {
+		rsp.status = BT_HCI_ERR_COMMAND_DISALLOWED;
+		goto done;
+	}
+
+	if (!cmd->num_subevents || cmd->num_subevents > 0x0f) {
+		rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+		goto done;
+	}
+
+	for (i = 0; i < cmd->num_subevents; i++) {
+		se = util_iov_pull_mem(&iov, sizeof(*se));
+		if (!se || !util_iov_pull(&iov, se->data_len)) {
+			rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+			goto done;
+		}
+
+		/* Outside of the subevents which are asked for */
+		if (se->subevent >= dev->le_pa_num_subevents) {
+			rsp.status = BT_HCI_ERR_COMMAND_DISALLOWED;
+			goto done;
+		}
+
+		if (se->response_slot_start + se->response_slot_count >
+						dev->le_pa_num_rsp_slots) {
+			rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+			goto done;
+		}
+
+		/* A subevent is named once */
+		if (seen[se->subevent / 8] & BIT(se->subevent % 8)) {
+			rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+			goto done;
+		}
+
+		seen[se->subevent / 8] |= BIT(se->subevent % 8);
+	}
+
+	if (iov.iov_len) {
+		rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+		goto done;
+	}
+
+	/* Data is taken once for each subevent asked for: not before the
+	 * first request, and not a second time in one periodic advertising
+	 * event.
+	 */
+	iov.iov_base = (void *) cmd->subevents;
+	iov.iov_len = len - sizeof(*cmd);
+
+	for (i = 0; i < cmd->num_subevents; i++) {
+		se = util_iov_pull_mem(&iov, sizeof(*se));
+		util_iov_pull(&iov, se->data_len);
+
+		if (!dev->le_pa_data_requested ||
+				!(dev->le_pa_subevents[se->subevent / 8] &
+						BIT(se->subevent % 8))) {
+			rsp.status = BT_HCI_ERR_COMMAND_DISALLOWED;
+			goto done;
+		}
+	}
+
+	iov.iov_base = (void *) cmd->subevents;
+	iov.iov_len = len - sizeof(*cmd);
+
+	for (i = 0; i < cmd->num_subevents; i++) {
+		se = util_iov_pull_mem(&iov, sizeof(*se));
+		util_iov_pull(&iov, se->data_len);
+
+		dev->le_pa_subevents[se->subevent / 8] &=
+						~BIT(se->subevent % 8);
+	}
+
+done:
+	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA, &rsp,
+							sizeof(rsp));
+
+	return 0;
+}
+
+/* Ask the host for the data of all subevents, once per periodic advertising
+ * interval. A subevent which got no data in the last interval is asked for
+ * again like the others: no data is too late here.
+ */
+static bool pa_subevent_data_request(void *user_data)
+{
+	struct btdev *dev = user_data;
+	struct bt_hci_evt_le_pa_subevent_data_request ev;
+	uint8_t start = 0;
+
+	if (!dev->le_pa_enable || !dev->le_pa_num_subevents) {
+		dev->le_pa_subevent_id = 0;
+		return false;
+	}
+
+	/* LE Periodic Advertising Subevent Data Request event */
+	if (!(dev->le_event_mask[4] & 0x40))
+		return true;
+
+	/* Ask for no more than one command can answer, 15 subevents */
+	while (start < dev->le_pa_num_subevents) {
+		uint8_t count = dev->le_pa_num_subevents - start;
+		uint8_t i;
+
+		if (count > 0x0f)
+			count = 0x0f;
+
+		for (i = start; i < start + count; i++)
+			dev->le_pa_subevents[i / 8] |= BIT(i % 8);
+
+		dev->le_pa_data_requested = true;
+
+		ev.handle = dev->le_pa_handle;
+		ev.subevent_start = start;
+		ev.subevent_data_count = count;
+
+		le_meta_event(dev, BT_HCI_EVT_LE_PA_SUBEVENT_DATA_REQUEST,
+							&ev, sizeof(ev));
+
+		start += count;
+	}
+
+	return true;
+}
+
 static int cmd_set_pa_data(struct btdev *dev, const void *data,
 							uint8_t len)
 {
@@ -6103,6 +6357,14 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
 
 	data_len = cmd->data_len;
 
+	/* A train with subevents carries its data in the subevents */
+	if (dev->le_pa_num_subevents && dev->le_pa_handle == cmd->handle) {
+		status = BT_HCI_ERR_COMMAND_DISALLOWED;
+		cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_DATA, &status,
+							sizeof(status));
+		return 0;
+	}
+
 	if (data_len > MAX_PA_DATA_LEN)
 		data_len = MAX_PA_DATA_LEN;
 
@@ -6309,6 +6571,28 @@ static bool match_remote(const void *data, const void *match_data)
 	return pa->remote == remote;
 }
 
+/* Start, or stop, asking the host for subevent data */
+static void pa_subevent_restart(struct btdev *dev)
+{
+	if (dev->le_pa_subevent_id > 0) {
+		timeout_remove(dev->le_pa_subevent_id);
+		dev->le_pa_subevent_id = 0;
+	}
+
+	dev->le_pa_data_requested = false;
+	memset(dev->le_pa_subevents, 0, sizeof(dev->le_pa_subevents));
+
+	if (dev->le_pa_enable && dev->le_pa_num_subevents) {
+		/* The interval is in units of 1.25 ms */
+		unsigned int msec = le16_to_cpu(dev->le_pa_min_interval) *
+								5 / 4;
+
+		dev->le_pa_subevent_id = timeout_add(msec,
+						pa_subevent_data_request,
+						dev, NULL);
+	}
+}
+
 static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 {
 	const struct bt_hci_cmd_le_set_pa_enable *cmd = data;
@@ -6333,6 +6617,10 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_ENABLE, &status,
 							sizeof(status));
 
+	/* A command which is refused leaves the train as it is */
+	if (status == BT_HCI_ERR_SUCCESS)
+		pa_subevent_restart(dev);
+
 	for (i = 0; i < MAX_BTDEV_ENTRIES; i++) {
 		struct btdev *remote = btdev_list[i];
 
@@ -8464,7 +8752,10 @@ done:
 	CMD(BT_HCI_CMD_LE_READ_ALL_REMOTE_FEATURES, \
 			cmd_le_read_all_remote_features, NULL), \
 	CMD(BT_HCI_CMD_LE_SET_HOST_FEATURE_V2, \
-			cmd_set_host_feature_v2, NULL)
+			cmd_set_host_feature_v2, NULL), \
+	CMD(BT_HCI_CMD_LE_SET_PA_PARAMS_V2, cmd_set_pa_params_v2, NULL), \
+	CMD(BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA, cmd_set_pa_subevent_data, \
+			NULL)
 
 static const struct btdev_cmd cmd_le_6_0[] = {
 	CMD_COMMON_ALL,
@@ -8484,6 +8775,8 @@ static void set_le_60_commands(struct btdev *btdev)
 	btdev->commands[47] |= BIT(2);	/* LE Read All Local Features */
 	btdev->commands[47] |= BIT(3);	/* LE Read All Remote Features */
 	btdev->commands[47] |= BIT(4);	/* LE Set Host Feature V2 */
+	btdev->commands[46] |= BIT(5);	/* LE Set PA Subevent Data */
+	btdev->commands[47] |= BIT(1);	/* LE Set PA Parameters v2 */
 	btdev->cmds = cmd_le_6_0;
 }
 
@@ -9264,6 +9557,7 @@ static void set_bredrle_features(struct btdev *btdev)
 
 	if (btdev->type >= BTDEV_TYPE_BREDRLE60) {
 		btdev->version = 0x0e;
+		btdev->le_features[5] |= BIT(3); /* PAwR Advertiser */
 		btdev->le_features[7] |= BIT(7); /* LL Extended Features */
 	}
 
@@ -9486,6 +9780,9 @@ void btdev_destroy(struct btdev *btdev)
 	if (btdev->inquiry_id > 0)
 		timeout_remove(btdev->inquiry_id);
 
+	if (btdev->le_pa_subevent_id > 0)
+		timeout_remove(btdev->le_pa_subevent_id);
+
 	bt_crypto_unref(btdev->crypto);
 	del_btdev(btdev);
 
-- 
2.47.3

