Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215980;
	b=dz1InzytHEmuZ6kcpQnK7kA7V//5zFkGmqqvnM+i52o4Qg/Xa6c0WCHGFeuOJ3Gib78H
	 e0wwPME8vYh6Whjpq9HsksKOOx8y0EO6ycdHGZzRlWxuD13GplApJiD0rqpv9oxwlPj8r
	 D8Sw44Kv8ZqZVlWZYG8q95aC/fU3nxbDJP4zc4bYgJNaCqaBBX+k2OHY2wH9sbMUiQcS3
	 He1NOaG6t4Y5IFMnOhr+xa/dQBpi/5A/BJS/UHd6AamIpD7kju+N2pjczBzlsLY+dXu9b
	 ybmD+hH+/DyAHa6TO3wXJNbvt2Gu1VfSK0QJUx4FZYf84eyKuiRUX0aIVESSOizzzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wkmASdNojnE/dFdJzl488IUck3iPOOUDgyjv66vYn00=;
	b=rBFsz7ktybbvUsqbQjhQxIbTLMUu07q8/8ZrWgfS6rGhbL1Sjxv6nxT1tmJgQ7u0phcv
	 EGMlcq4quSn/mA3sdWQJuQi+zBukVlhue50r7IglmCFTW0KpwX/r2o9McLr3jkDAHgDhG
	 YJqgGPajjNyAF3zP/4demjPECoXb2j/rvJgZon9VhSDscZRCWhtrDvnz0sUXrl1ZINkK3
	 Fpjacf7T1yzo7gH2pJ/9bcA+mwa21NlNt8DRXo39EISbZnMjY+LaJysVtZz0WJPnGUBKN
	 ERLy7prDYsT9jYXTxG11dJxyyhrWi5hVgSRQZxMUcKJ4OBqzUh6SDnq712mEMNcN/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3PlYPjn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78296606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 12:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78296606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3PlYPjn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso29657935e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 04:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215979; x=1796820779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkmASdNojnE/dFdJzl488IUck3iPOOUDgyjv66vYn00=;
        b=F3PlYPjnFEEyciCyjDWBOujUraR0j+UyMK+7OHQSxTC6XMsaDdIYjEoBDvjhyBKWrV
         z7MoGvTCs/4USB4xI5CqR/jmwLaFVJ3B12HtcgZfZKvHqBUQNXuBpSpUT6ga+KdOdATO
         2KVXFIacYlD47aKxU9jvu2oXqBlw7/GjaMLbMeWQADiB/BK1lb9PfJkCA4wKgwbsROux
         s/y7KCL77lKsY71BixmaExIC0XJIeXovsQNnqLOEud8s8mnT5Oerg5bhG4ln6dHy319h
         y7DDhEzXc/LwXQfrBQxOzm0ZjGKuI4YWdSwIAL1b2Mh3+6rSonbWtvlSIh/M7BDgAlWE
         EkZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215979; x=1796820779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkmASdNojnE/dFdJzl488IUck3iPOOUDgyjv66vYn00=;
        b=Bg5DpZBGs4c8RvPkpTSOE4LvK02T0OU0lhOxYj5EvFoBnZrmEeD6YuKH44XpdHVvRz
         YP5Zg04ibIiA8/OQXoI6uWaj3LjutmhV0q5fgQTDbdyhcFaxlE35KnPouBf9wvyv9v3u
         9N9nlVC4Z3lcxuXPcDiANA24lJ8mRUT90kxZqN4adjJO73aX1fiyEHBQMNnH1Yw6yHLM
         cIUhXDFZCvkfBMc1ZUe9WzY5pZ+9VghOxjPLdCIJOYH/UfYchVt5grRSJGsAvpvNBoV8
         PQMdO4yRi34NccDt3A+hQu0UBOf0vHRrQsm5EGUUtDEE2nwBrhJA9Jk/3lwHpguLXqO2
         6TrA==
X-Gm-Message-State: APuU4Z8ANZTjzh+l21gpLQd9Dv0bt3ppoQu1f18UyXGiJHFNUoi+gqaI
	LcuWf3POOJDfKile5IKBF1+W0YGkecDfLtiAlX9tWCAALa9jLQcevcXHVBeXVs8Z
X-Gm-Gg: AZFdTZcklk/W76MRf/HLr8AA2BrQe4vdiFTSt3+b51ee7n7CArtSRfcuPyVx0foJI/X
	Zw7uvqq/p9OlLvX8hQpjjJv6BAMJwhcwTRZHO2NlLjRgMdCPA4av5SJf7dqsbNpuO9J624laa7n
	V2gZCcxNkmZvCmSnmkjp846sLRXM8cdp7fULRb6yf48ATIMnkXfWm8V89zGk++gwJ1pb7eQw3aR
	ihv2w7rNS8Y8Dh5AmDT0O26mBHKRivlrz0Ce9yOTBV9VD4HzHDIX7HwSRIeQtsB78wRSoFTjbBL
	6cLYZQW+kf7nMGEwF025UerE4t+HmGRcr2Np9Z1q98y587FmGT4NVddA5F7ype1XHvmxLUOI5mm
	o62kwRuLpuPIfurrrrEAtWpHDIFtO5Oa8M0VxcAsV10cs7fJmvgWvpXbNe9g1B6ZqcBVW1UZlsl
	Fvpo5Hce1Uina6UtRtPIFyRVb3b2itg0M+ZGZiK50qxTcysN8nN3j9QBKL0GEFiWt6As7YO1nrD
	Sfcax0AYl9t6rDgwDYy8zI63VwgO4ucf4AZku9+BH/SpHJzh1i8VnIMLSdKMNYjywJ+ukXzNT65
	umUgUMD74bFjN3uq5tSaf1e7SwZ6ElVovcxt+osaOs0nyCGFDD8FP+iy
X-Received: by 2002:a05:600c:34c5:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbbf7ee3c5mr252676835e9.2.1796215978792;
        Wed, 02 Dec 2026 04:52:58 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm441538475e9.4.2026.12.02.04.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:52:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 7/9] emulator/btdev: Keep advertising sets with PA enabled
Date: Wed,  2 Dec 2026 13:52:39 +0100
Message-ID: <20261202125241.348452-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202125241.348452-1-rolandschober1968@gmail.com>
References: <20261202125241.348452-1-rolandschober1968@gmail.com>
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

LE Remove Advertising Set and LE Clear Advertising Sets are answered
with Command Disallowed while periodic advertising is enabled on the
set, as the specification says. A reset disables periodic advertising.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 1140acd90..c4ade031e 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -266,6 +266,7 @@ struct btdev {
 	uint16_t le_pa_max_interval;
 	uint8_t  le_pa_data_len;
 	uint8_t  le_pa_data[MAX_PA_DATA_LEN];
+	uint8_t  le_pa_handle;
 	uint8_t  le_ltk[16];
 	uint8_t  hdt_def_mic_len;
 	uint8_t  hdt_def_format;
@@ -693,6 +694,8 @@ static void btdev_reset(struct btdev *btdev)
 		btdev->inquiry_id = 0;
 	}
 
+	btdev->le_pa_enable = 0x00;
+
 	queue_remove_all(btdev->conns, NULL, NULL, conn_remove);
 	queue_remove_all(btdev->le_ext_adv, NULL, NULL, le_ext_adv_free);
 	queue_remove_all(btdev->le_per_adv, NULL, NULL, free);
@@ -5981,7 +5984,8 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 		return 0;
 	}
 
-	if (ext_adv->enable) {
+	if (ext_adv->enable || (dev->le_pa_enable &&
+				dev->le_pa_handle == cmd->handle)) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 		cmd_complete(dev, BT_HCI_CMD_LE_REMOVE_ADV_SET, &status,
 						sizeof(status));
@@ -6003,6 +6007,13 @@ static int cmd_clear_adv_sets(struct btdev *dev, const void *data,
 	const struct queue_entry *entry;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (dev->le_pa_enable) {
+		status = BT_HCI_ERR_COMMAND_DISALLOWED;
+		cmd_complete(dev, BT_HCI_CMD_LE_CLEAR_ADV_SETS, &status,
+							sizeof(status));
+		return 0;
+	}
+
 	for (entry = queue_get_entries(dev->le_ext_adv); entry;
 							entry = entry->next) {
 		struct le_ext_adv *ext_adv = entry->data;
@@ -6036,6 +6047,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_properties = le16_to_cpu(cmd->properties);
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
+		dev->le_pa_handle = cmd->handle;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
-- 
2.47.3

