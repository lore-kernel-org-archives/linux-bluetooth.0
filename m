Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336163;
	b=FPX47EuR2UHMU5IG5IRnfKeRZufrs1tfUbtFiUvjI2BZMqbVn36gHczBsEnVAZitHG4U
	 pr2E0ZSmKt6ybAASOWmiUpM3iuvhVIqkH8iE32sSWp577srQYgoZhhLw/yDCx/MO9I0ZF
	 oVpuvkwYAnL4JPCF78GL3RKnFE3hXWKaFHoAT1iYYw+8ISJZMbBrqlh1hOKlTruokPv4T
	 ST8iDDdTBwZSIgF4OhFu+RQVLhK2NstRhnsePwLdRL80J0kQt+souD/QM3PT3Bij2kFg1
	 bNyDyR5Tw/+85e9ACei+3L67qtfi1J4TrzgpslMm3MhFVCbQXCk90YEgw9ADuGMMiZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
	b=vruaFScW13tUoOzXhCDA6o+XH3KhqDzlyq2/wFvJu2M4SnB2gJ7RYOtZ4y91wBuvnVon
	 X56tcUD1UUCPMZdvgoJ0/uFZznjx29l2E59a+FuGli1QydxmkrJdjEFKawI3ajCrZyViP
	 2NeXp/OA091moSSbInpStZQpxjAd3Go2gxWtMIj68G5hdLSrw9PpewYOdvCRd2FjEAyBR
	 eG7e8eZ1un+JtPu+5xr6wrnsDGaAxUUzr1eVoS/wjPBVi/28QJdyD4dqiIaZ5Sp+Zdp+1
	 z6nhqpRi7wINjXraFj6ilbApJxXzcMKw1FvlDyeDmJH2rktU3YGhOv62MNNdPGjfVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIMSg5UF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C30606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C30606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIMSg5UF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49083b985d2so27107f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336162; x=1796940962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=HIMSg5UFBxaYv1uXAVoN4uRVEW8YFjLWkPNm8OdUyD62JVWIlitF5DqALTRobzSb2E
         cA2QYwc6cDAMN22MXBDLq+1kyqb8jsZ7DifKv0a7E0y5jEYUDOcm6OZmYMtQfh37ZNWK
         Ps/7HXycmzYictRQQZvGJgTkJIH04MJ8n8w/6uHbGIQMcepaBA6EC70BucZXyLBSmmIV
         lG1ztqq2imhWJxDJmkbJvaDFlKQwzp0I7g9YPU8ZS7+MrlO1HbivkfATjeGKsv4pChpW
         3jeBvU9ul0h5CjbL4slxV6PFsWmcP3SA34d97nVmpord4T6E781rWiDZ1o8TZYb9gYfZ
         RQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336162; x=1796940962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=X9DxEXn+WD6t25+aGw76cXK2+jFGMlc4G4bqjS1uSE7BKbcyBZxsPtEQ9s3oLdBrFI
         bPaWkw78rI74u1MxT6uoU81v5gYflTx2qLP57xVI2iJNZdE7It3DTBuOG+KvLB0oljfk
         fxP5LKZ3/Pd+XkOsYq+L5XYHulqJTWgZ87mXIGenNrhj7uc0Yx/nNeUuEgjPdHizqgi1
         jurTeQ18/C5l0fjHkW9NhbDfQgLeUmQp/zQ0fFbzJZv7nWOZegFKe+/R7PTrLwaDsby2
         chX2rJJ6pYe44nPznhe6jwZvsLXDB3Popma12x5WnfAGPsrYtKI1+9mStdC7ZfFWEBWT
         N20A==
X-Gm-Message-State: APuU4Z++GCFw6elKreoTpQY2CxLPv/b3zZWsLRDIvkoDgbYB1QB1pUu4
	0zU2KqJrDg4LTsJPSK3jHLeinrTh8M1q3Y5P9XouUtVFrhunLDmRhZ+kR/iUzqLd
X-Gm-Gg: AZFdTZfsB2FWR18gjG7cCV9CX+OYPOgmOUGJQtb+z63aPN9Fs/NSZN0odwMudXws+6v
	PQ1BhNQ69hpm9kSv+DXpwRgC7MskyYMN8xGoAQ8Kw3U543VzcasyOul936jM2MEl9togFHuh150
	BAco9m/rQKCbaQdOMcKvCweFvRSqVYsDGw8U6C8Du98yV7G6fzEMdbgL5uUvU2hwENg9l8Y99Dk
	epAGzKCtmdqEpuNP1muEIfHnmNy0VCH2bvCRCaT8Y+MwFfpMfE/Ygp0TS17a+NvemLczbdJzAnh
	qYxP9GAGZp+KFqdU1EWW14niY+gilf40YQQT5pGuultFbnTvQ/kEMX6JogrBs64StuXE6DfvcOO
	HWtgpKlDrUY42ost63MeqSuXFQOmDwhL9/JdIzSE+mJab4LvEVtFnNiQYWbDixcljIB8SeVhA03
	fuw4QK8xtajlKB3shJYaqo8smlfQzYBbWVnqwRYOMu6z06nVAiXVXmnvJXQ9mEnx0LhdfKZdENu
	WrNu4Wl5CTSJTxNkhJSzdenak9/vbNIz4jAB6cd3FYcvEBSAvRfHYHNLu3PBXCc+2pM7lHsCwfK
	yOWa67dYT4KidwAYVZttvn9tfATEJNEuoYjECtuPZPTOrb7E
X-Received: by 2002:a05:6000:2311:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4d1e77ae510mr365541f8f.4.1796336162139;
        Thu, 03 Dec 2026 14:16:02 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:16:01 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 10/12] emulator/btdev: Keep advertising sets with PA enabled
Date: Thu,  3 Dec 2026 23:15:30 +0100
Message-ID: <20261203221532.682750-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221532.682750-1-rolandschober1968@gmail.com>
References: <20261203221532.682750-1-rolandschober1968@gmail.com>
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
set, as the specification says.

The set is the one named in LE Set Periodic Advertising Parameters.
LE Set Periodic Advertising Enable took any handle so far: it is now
answered with Unknown Advertising Identifier for a set which does not
exist, and with Command Disallowed for a set other than the one with
the parameters.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index fc5cfb1ba..5ea22acbf 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -268,6 +268,7 @@ struct btdev {
 	uint16_t le_pa_max_interval;
 	uint8_t  le_pa_data_len;
 	uint8_t  le_pa_data[MAX_PA_DATA_LEN];
+	uint8_t  le_pa_handle;
 	uint8_t  le_ltk[16];
 	uint8_t  hdt_def_mic_len;
 	uint8_t  hdt_def_format;
@@ -5990,7 +5991,8 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 		return 0;
 	}
 
-	if (ext_adv->enable) {
+	if (ext_adv->enable || (dev->le_pa_enable &&
+				dev->le_pa_handle == cmd->handle)) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 		cmd_complete(dev, BT_HCI_CMD_LE_REMOVE_ADV_SET, &status,
 						sizeof(status));
@@ -6012,6 +6014,13 @@ static int cmd_clear_adv_sets(struct btdev *dev, const void *data,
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
@@ -6048,6 +6057,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_properties = le16_to_cpu(cmd->properties);
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
+		dev->le_pa_handle = cmd->handle;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
@@ -6282,7 +6292,12 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	if (len != sizeof(*cmd))
 		return -EINVAL;
 
-	if (dev->le_pa_enable == cmd->enable) {
+	if (!queue_find(dev->le_ext_adv, match_ext_adv_handle,
+					UINT_TO_PTR(cmd->handle))) {
+		status = BT_HCI_ERR_UNKNOWN_ADVERTISING_ID;
+	} else if (cmd->handle != dev->le_pa_handle ||
+					dev->le_pa_enable == cmd->enable) {
+		/* There is one train, on the set which has the parameters */
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
 		dev->le_pa_enable = cmd->enable;
-- 
2.47.3

