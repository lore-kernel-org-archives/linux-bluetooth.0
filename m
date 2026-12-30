Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632474;
	b=nUxiDwYvhazCcwg4Xh09Djg81gm5uCO245JHj3yB/HLG4osVWFj2AjMkZBcKYftQSi5W
	 ESIoTQyCwNHqbjG4h+rSsQkGXS4DhCqE8ZQat6W8OdKG9PkZeV05lFnDdJ2hAmf0hBrQx
	 aLE1hCs9ePEXhxSog0rGg94T0ttWZ1D0wnodBVxrlcSeyHY2EvIrI7SaIHhWh0FTWCKWu
	 c1llvYbfSeDXjWRHYdlTmYOuEZR3eOfBdLhCIIp62AKawrNOW8Aovr72q/nKzJ+F/XMuS
	 ia9FNpBdlKzcWR4c92V7OhKulv/f9Y5/L/aGvuLJs41mwdL/95DIi+38nJ33ay0iDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvN5mJGQHnaqUzxvoqxgqu1wEDlY2bQN1b5Ey+NwYw8=;
	b=3hX3CADsTUK9zTkkXVdr5cnHKWbcJ95Z1joHbqOD5wXF6tiL9ub3MXiQsQnhM/WL+l5Y
	 NLmVPKnLVyZpicvCUDqlowOmN8xslDVev7XlOYac0hazvNk3RLDVq4sSClVtbUHiiWhjl
	 sTQmjBUb/HU4ubaUDB61qLP76hr1c/lcORuh9lGGa7zIeM1283u6iSupt1evviqPY63u7
	 EWCsEu0OnhXTHrRExCtB1dbDFmLegmu9zGDc7P9AbjN4ER2g48WICnpqAWalXmMvzmZi0
	 Km+A+G7wF63zbaJj6cUU3eYa8dgLwP1hSoeIZhJIAZPhQCUrXcq6YDjR4vCtMyl4DYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZ4NutmY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD70606A68A
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD70606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZ4NutmY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef47a892afso801570f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632472; x=1799237272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvN5mJGQHnaqUzxvoqxgqu1wEDlY2bQN1b5Ey+NwYw8=;
        b=pZ4NutmYsChX5woKQB62LUjPDZMdwofZsvFrmU12n0jyVCk262kco6mQqyXD+YcbF7
         BbvWuy1ezjNI9lrf+3itofgKDZt80cxj2V6c4ADQ5IZ0WUN86yoK9ppON7YrCySonvio
         evxw5zBsgTr+hu/DN43JO6F9BVTtjpFfDSMgZwFw+cGpsxlXG7B/wj/H4vtvHzxFLxzV
         BgM4TtCugethvlgTsgcCsT3GMtHs7IBHP9eIK0sdNCXE/CF7LVAZmYQaxmNouEqxHugM
         gUGhcNnIrsn5S9SOzgPAr+LE0+4i6BZhr5ZnefkzlBFrTZiD5F+k60Cq0MU1hiWuBN5m
         +1Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632472; x=1799237272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvN5mJGQHnaqUzxvoqxgqu1wEDlY2bQN1b5Ey+NwYw8=;
        b=oJT6No0xYpWS/Hil1IQt36nAQdrLIXMtZjWx9uyUY5FT9bAaXN0yRh8LIpswchzs/U
         dNjusU26ms+BT/ioRh6S82+qjyDR0eOE/LhHrU1U2Yp6tKezgvL3tp7fpYAeNyscVV4W
         9ggWZTjcLUZbxx6FdjX9IeBBQLXMrBb9vGGvUC4VONX0lTJBJZ5IdmlhvwUE83aAs8LA
         czMl+LHLOqjDyI5iQrKV6tbEvos1Rd6nQ8v/ewWtxExsEJGwtKH6nz3LNNdzZhWf47fY
         j6kt0wwUt85P/OO57wTkUQZCT8kO1UlzImV3Dw2ltJnMgS4FqeJK+B2d4rBp/wwPirfy
         dXNw==
X-Gm-Message-State: AB4q+uEjNO4KP8GO1tnf11cJK2dzbkd+n1KU/uzk6h718opKgQJCavfU
	xJ0h+KCXqRjSr9EEvvA+0TyRsfgg54czw8rD+nW8RinQARs7GOehgNm3AuWaqw==
X-Gm-Gg: AZFdTZfvnGgS2o+i8ew1JkMx+TvkSu/FJAcS6KZl51BCjNVpVDM043X0IANQAyqq7mq
	pESQdQHNJNXfULz8SFf6JCAYiBOhwOA/ADXW09Xt/QqxNN7MhOhde7KN5+gzBiYGD4mI9vWllaB
	T9Lol8ROLUIKLO4o1zZ0DcLhG6iThOKLgf7T3vS0GBtZTd1qFp7EDiNE2y1g6q6Z/LvNUQ/l6rm
	JJxn0l874lW4OaTkuqYh5su5yXiUKt+gUz0+0wZFr95t4a/8+EXr4DJGP20DZyB8YWUyZyO8Zdq
	HRvABKZmrHRtipBx0iq7TUR5vojSOoa+EB4lzeVInbdqKdNswV4BKiiW2wpluJKxT0oSZNe5oST
	G+Jh2aZzmOkQwVR7keDf9YP0pHsCUrFkC65p08eZaZXNu21cB2KuOTMlHSezZYM5CMEKDpCJfhq
	m2ZdGuNdlL/f97/H7gpG4nwvhVG8kto0jRNtyvygeXd+dRha6JhPlIKpoxCxzASN9u3VI5XdBkx
	4mKuBE0NqY9qDWGkP6snc4E8kr/HfCN18Z+mYtT1ckPcviNC0jjtFpnuenW6SAHQBRCFFLcrSdv
	I90ChkRNvveylpvM3N8f18RpJYNc5nu6TaWqh7jLVbYb+4j5lLT+Kd5/Sn/en6P3FFuV1mcnQp8
	=
X-Received: by 2002:a05:6000:26d2:b0:4f1:6b07:f95d with SMTP id ffacd0b85a97d-4f17889e428mr5681983f8f.3.1798632472395;
        Wed, 30 Dec 2026 04:07:52 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:51 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 05/10] emulator/btdev: Add PAwR advertiser
Date: Wed, 30 Dec 2026 13:07:32 +0100
Message-ID: <20261230120737.1566024-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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
index 5d2e0c886..ad0f1bd4f 100644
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
 
@@ -6067,6 +6081,7 @@ static int cmd_clear_adv_sets(struct btdev *dev, const void *data,
 	}
 
 	queue_remove_all(dev->le_ext_adv, NULL, NULL, le_ext_adv_free);
+	dev->le_pa_num_subevents = 0;
 
 	cmd_complete(dev, BT_HCI_CMD_LE_CLEAR_ADV_SETS, &status,
 							sizeof(status));
@@ -6091,6 +6106,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
 		dev->le_pa_handle = cmd->handle;
+		dev->le_pa_num_subevents = 0;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
@@ -6098,6 +6114,244 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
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
@@ -6110,6 +6364,14 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
 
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
 
@@ -6316,6 +6578,28 @@ static bool match_remote(const void *data, const void *match_data)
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
@@ -6340,6 +6624,10 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_ENABLE, &status,
 							sizeof(status));
 
+	/* A command which is refused leaves the train as it is */
+	if (status == BT_HCI_ERR_SUCCESS)
+		pa_subevent_restart(dev);
+
 	for (i = 0; i < MAX_BTDEV_ENTRIES; i++) {
 		struct btdev *remote = btdev_list[i];
 
@@ -8471,7 +8759,10 @@ done:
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
@@ -8491,6 +8782,8 @@ static void set_le_60_commands(struct btdev *btdev)
 	btdev->commands[47] |= BIT(2);	/* LE Read All Local Features */
 	btdev->commands[47] |= BIT(3);	/* LE Read All Remote Features */
 	btdev->commands[47] |= BIT(4);	/* LE Set Host Feature V2 */
+	btdev->commands[46] |= BIT(5);	/* LE Set PA Subevent Data */
+	btdev->commands[47] |= BIT(1);	/* LE Set PA Parameters v2 */
 	btdev->cmds = cmd_le_6_0;
 }
 
@@ -9271,6 +9564,7 @@ static void set_bredrle_features(struct btdev *btdev)
 
 	if (btdev->type >= BTDEV_TYPE_BREDRLE60) {
 		btdev->version = 0x0e;
+		btdev->le_features[5] |= BIT(3); /* PAwR Advertiser */
 		btdev->le_features[7] |= BIT(7); /* LL Extended Features */
 	}
 
@@ -9493,6 +9787,9 @@ void btdev_destroy(struct btdev *btdev)
 	if (btdev->inquiry_id > 0)
 		timeout_remove(btdev->inquiry_id);
 
+	if (btdev->le_pa_subevent_id > 0)
+		timeout_remove(btdev->le_pa_subevent_id);
+
 	bt_crypto_unref(btdev->crypto);
 	del_btdev(btdev);
 
-- 
2.47.3

