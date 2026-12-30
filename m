Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675140;
	b=pxReVpoSH72JFFj41vna3XHOn4kFGWHL9kdRFX+d6nsBJ1zsBi5pyTRDojfGqVkCHCNQ
	 KeLKQOo0dE4xGr2y0uUn26hG+FI965+jPZOPZF0WY5wrS2JxBq2S2DlDs1u0saEMBoTxe
	 vXei7fLiog7a3LVdMyUVGcQm5079EyjucdMk0PRd0Bd5oVtGUQKXhkzK9cg9kS2L2tXTJ
	 kNFyZDb1J8Atp2d2F3s59az+Aie4BuZjmqDrfGH+vmmBmKNQZmLLz2F7nw2njvkFRCNiB
	 vSUeAh5GYcPQ4u40SzXFnSiwE4foYgmqjC3DOtAWhDbb8Q03q8N3tkjtPkVejXnK7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tz6L1/kmYsHUwGvvn0GHngZDRRu3RdVjPPofa4Npka8=;
	b=ANe+1JFK11gdbzDH5bZdCVkyZqoyyyPO9hW2WqeXmdzTPo2/Z5fr4GFFrtBNURqU9Ri7
	 4C/b0Y0QD2pAdowyTxrp4CFzqfgUTxS1oUkx4kJyToJWbzglYHeCSU9ZbSC+uxxn8k/Dv
	 +4QOa55aFRhcqToiGqblVyDcFWShn23acbJqJJQ6bSUBGfgXiYMl5geLX0vsiNf8Is6Y3
	 RPqiPu6EGEMvy1YRsPTB82GLiikCRlXWcg5XhRJ3ZWCXv7CzzKGgT1XTTc26+pa5vBEqh
	 F7s3z/F0ybCSXVGmGUiQIdwX/jMlUYqLpxLdfXk1KvM1TyUVmxDRDWBIFc3YpKIca/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCj7dAMN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDF6606A688
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EDF6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCj7dAMN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so67115275e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675138; x=1799279938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tz6L1/kmYsHUwGvvn0GHngZDRRu3RdVjPPofa4Npka8=;
        b=aCj7dAMN8Hd83skqVu9QWeM+SJsW8VhxwGfodY96YYvkbR+0fbroU2bKw3n40EK1Tx
         A4pAEMoYT5OJRnurSK50beXhIEfdu1b1LbXjbJoeN7DAflwm9hStghlkEd3bMLbMQkih
         IsHcMkLVLEOK4JYsjqExhDSfcyEkvnDxCvkKLJ4O0Wro0ku4uGMeqOktxvV00mXQWyZL
         psziS9NPhUtaL1H6LlvadiN7nevK+KL7a9p10TM0O/XtiVu7WPJyIZOjklhgE33jNMH3
         ZKCUaT9P5unElZuO0Ti68KJu2Ir2j483E5nsZfCJKumGGW7GCzyc8FAX0G4NThkup6Bq
         wzIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675138; x=1799279938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tz6L1/kmYsHUwGvvn0GHngZDRRu3RdVjPPofa4Npka8=;
        b=AXjh9mj3bkXWuFLC86deC4KIkJeIM/SbaFp19MdkKmljgURUPUgA6QhsiqBhLQT85u
         pvxHHZtf3zG8FaTdikB6XpMFN9UYv3vAocMf8HypzAT5dl3O8H6Ull/nwYUhJ7zjjYBJ
         v4tet3bNL8JJPrnPWN7tW2gSg5B6v4oeCLkbFsG52l3a8WLVP4WefC4xUwXGkcA8mdHu
         NoRUUqbB+a5Ai6jLtfKvYMStgoPVONs1C7VngTZ6gFGRM4tTN3+1eml48ZFXuBin+bks
         BzV5CfcFKfF4xbwldxgMDbCH3NxymV7zlJZTDTo2WH48SvhErHnoH6YvY29/zw8B7WR6
         Dhmw==
X-Gm-Message-State: AB4q+uFZ3ZfmcZuOMWtCT2QANk+jpP631+Q8UENl+EbFrfcOn9V32EFe
	DP6CQfPQ1s7ZKqMEBxp2/1aH/z0aLFau8cBELPZf9x2Rtbj1gAsJeB9hqOhTG6CLi6Q=
X-Gm-Gg: AZFdTZcUOQqDnnFVgCAGVzH4JqmI2NE6XomZaExVCXWqNJJcTpLEbSrx1xZAlbT2O0c
	mc1PVNKq3yNb3mMVtwqZcky5S4EgO/FKwO8nc8D+1dLSd4FhykgRZj8GS3LfirWHUZA0RMm3iXn
	MgdAkDOzlR8vc2GKwxry0F9qP6DxpMhdFeKtKp4tOVCq7imH6rKmrRxaDOiZR7iABXeN2/QsxiO
	fwjKG7hMYffMayFw90ySfHoavsiK0mZrJrxieBfKGWYBcOdmUbjNdZsFHRZh+WleHSToNlv2f/C
	FAGDMJnPz2Zon2ry0K0U+0T6WrQMhyr9uSSEkNe3gaMmC829NbICwhGDgzk8zRCxMm2ZLpUWxHt
	XNkGQiS0HspvrTa7Efpg6gQR0PEBa5xtiBi0ldFgZCRrxcJnWJFK0qHusi5WlH8K1c7w9ZnGt58
	g79IKcmp92eMI9ye/Aq6LZ87DBo1dCkgzyj9kZJ7XcsePu1Qp/6bX67HnkKer7M6wv5Mgo0J+kT
	+Vq2qBDG2yvF0CVKjkj6XEtGw5b60s8tmqv4h2fqoo/r32yPIECm6SsdP7f788gSxk9v/P9w4Ah
	Drj/FUscscRReIwgIJy4r8ReIu1YnuqpPPpib5WlA5WcGJXs7iilbuNgsfuZE+R3sPGIT7aQfmb
	3wYk8QuoDifRs+tN9dYnuS4Hl42SznzoV7T4MfwCEbausSUkVXHIAGKJY9KD9I1VyOL480Mz66X
	w=
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr414100485e9.24.1798675138509;
        Wed, 30 Dec 2026 15:58:58 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:58:57 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 3/6] shared/gatt-client: Use Write Long in bt_gatt_client_write_value
Date: Thu, 31 Dec 2026 00:56:45 +0100
Message-ID: <20261230235648.13741-4-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230235648.13741-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
 <20261230235648.13741-1-jgallegohijo@gmail.com>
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

A Write Request carries at most ATT_MTU - 3 octets of value, so a longer
value given to bt_gatt_client_write_value is not written: the request
is not sent and the write fails. Users such as hog then need to check
the MTU and switch to bt_gatt_client_write_long_value themselves.

Write values longer than ATT_MTU - 3 octets with Prepare Write and
Execute Write in bt_gatt_client_write_value.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/gatt-client.c | 63 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 61 insertions(+), 2 deletions(-)

diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
index 557a99ba0..2e61d8474 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -3350,6 +3350,56 @@ done:
 		op->callback(success, att_ecode, op->user_data);
 }
 
+struct write_long_value_op {
+	bt_gatt_client_callback_t callback;
+	void *user_data;
+	bt_gatt_client_destroy_func_t destroy;
+};
+
+static void write_long_value_cb(bool success, bool reliable_error,
+					uint8_t att_ecode, void *user_data)
+{
+	struct write_long_value_op *op = user_data;
+
+	if (op->callback)
+		op->callback(success, att_ecode, op->user_data);
+}
+
+static void write_long_value_op_free(void *data)
+{
+	struct write_long_value_op *op = data;
+
+	if (op->destroy)
+		op->destroy(op->user_data);
+
+	free(op);
+}
+
+static unsigned int write_long_value(struct bt_gatt_client *client,
+					uint16_t value_handle,
+					const uint8_t *value, uint16_t length,
+					bt_gatt_client_callback_t callback,
+					void *user_data,
+					bt_gatt_client_destroy_func_t destroy)
+{
+	struct write_long_value_op *op;
+	unsigned int id;
+
+	op = new0(struct write_long_value_op, 1);
+	op->callback = callback;
+	op->user_data = user_data;
+	op->destroy = destroy;
+
+	id = bt_gatt_client_write_long_value(client, false, value_handle, 0,
+						value, length,
+						write_long_value_cb, op,
+						write_long_value_op_free);
+	if (!id)
+		free(op);
+
+	return id;
+}
+
 unsigned int bt_gatt_client_write_value(struct bt_gatt_client *client,
 					uint16_t value_handle,
 					const uint8_t *value, uint16_t length,
@@ -3359,12 +3409,21 @@ unsigned int bt_gatt_client_write_value(struct bt_gatt_client *client,
 {
 	struct request *req;
 	struct write_op *op;
-	uint8_t *pdu = newa(uint8_t, 2 + length);
-	struct iovec iov = { pdu, 0 };
+	struct iovec iov = { };
 
 	if (!client)
 		return 0;
 
+	/*
+	 * A Write Request carries at most ATT_MTU - 3 octets of value, write
+	 * longer values with Prepare Write and Execute Write.
+	 */
+	if (length > bt_gatt_client_get_mtu(client) - 3)
+		return write_long_value(client, value_handle, value, length,
+						callback, user_data, destroy);
+
+	iov.iov_base = newa(uint8_t, 2 + length);
+
 	op = new0(struct write_op, 1);
 
 	req = request_create(client);
-- 
2.43.0

