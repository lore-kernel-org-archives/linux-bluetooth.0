Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816540;
	b=KrMhq63ovWeNZpUfMBoqhR+leCA9GV2aTO0ItRwN2/pMgXC/0w65Hcxvf44b3pGGugWs
	 G3mSYGZPkXLq6unfCDj3hUb09WQ+eB3mGJquQnp5JCDyLDC0TyQT1Ywz2IyXbaXqlPY70
	 A2dArkooT5M/ZBBhAhWUTnKU733nrVFTMCQlB1++hqixIpMX2Vn5GFpe0yH6FbvW5YIaY
	 4LupI88upWhyCoFIVDrYCDD3liKffu5xOLKNW4wVj5+Nxvewfu/aHOfHTkj3R7r8QXBLs
	 FL2xNAtiQfUQxDjwoSUavPyVu6tAW1s2T9TtAGvi2D8+XzMPu9WqSLgZmyzmGGw3svA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
	b=Jhex7gRHomnWW3vgUT83EqXbQSJ2NgGWbpwx9OGHA6bWw1f4UN/q3+Zytqv3K01jO8OV
	 6xF7GYCWUSVWUhcJfrBm2mXRsKzqqezOyHg9Wx2P4sczZlZAfQmgxNtj7WLzs827xo0N4
	 MkLmM8oBQMdKStp/O+y6R3EM3bnFHP6wPkxbcGvhaT4r73Rq1ZJpCt3Ay5Cg78bLWyh1p
	 gN0Zzzqi7YuTbt7YiC4eI9VpB77EwMqdYEnXkUblAcsqYG8603V0RvI/nv4B6dEi6iUCe
	 ksuAuyVk6OPEVvG0lphf9b9vZa8USNgBzqusmDzDlHP2EfZF5edrK3Py2i4vejhtSfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WS+TM6pS;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89AC606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WS+TM6pS
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso894275e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816538; x=1797421338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=WS+TM6pS1zWC/uASqHkeyHQb+YtFatuyusq6kxXyQBrAvgFROBAQj6R8LXAEG/Ouln
         whtuxNa0LGwQO1W+hl+20nk1RTMC2P6GVc4RvmmaAJ9sN5u7Tvr7i5lFWGYj6fr05ygA
         PkzjlSgRV6GdXpY+lZqRcOT1TpmOMmkQenyc8P6H6A1haN6y/mEj0h+0IeK3JgC2lT2I
         sk4v1u5iH9AngPQX5STPTAforcPsOuzEwYtGxpz+hvV0dkXEJPrPwK6tBneF9nBFAwYq
         nfP2GPW9SprDLoXrMe80tDq/m4fF9tKqVOJhtW/ipmGctyN5foJ6g6XCZ85WAYi+gyO+
         IpNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816538; x=1797421338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=dCm5d7x60qZxddZ2ywK14uNGunqdt4qE+TetrqmLnhmEu12R0yT/vpdEoz3EHla1uM
         UYkwai9mrIVniEYrcT6XALo+FRTK9LnU1uxhoHH4cXbD6rbY6mSSj5wVsxGaWonHkvnO
         VZMb9bwSN/u+JPT9YGtgmDmvx6bth+JMBmG0M0l8spLbx0/qHBLK1pO8um14GfUYV990
         SsrPUazGJc3jrycRzlRyjVyjEONFTMTVSRedyQ1UOBMRw3s2enmzFpSEyMABIvyyk9wQ
         /CmI57MPE0Md4DeRvFQpvgTsSUcwgQd3rjLcm4PK3VVLGP+JiCyLOvU+dBrSKxYRXKwU
         U1pg==
X-Gm-Message-State: APuU4Z+WoPjoRBE08fe1B82mLaMdnYvsPyQv746baQBAeCprbfJ9wSzm
	o6d1U7VVIqPG+wQGd8rc9XY/yqFdQifFC6mwcMlk3yJWJJ+7FhV9QKw8W0G1vHSM
X-Gm-Gg: AZFdTZeoqr6kBJ8qsJiOQ6p/2lyjgsvXFasKynYBlxRlw6g6Ja/es+X3eCu22h+7HHW
	Kb1EDr/7vQ5sCvsR2qM3438730pYbaSQKa8uwa3hfAgSeU5+lHfoae7uUz924ob+ggM2tSLYKvc
	I872ZpY+AJLN9E0GE/DBoPydP20Fcf2pf0ksv44dqKn1aPvWhbo80lNzNoK+gQ28gR4Iw5Xqkid
	NDMIqMOuTjXE3pt61QDqKiaQAO9yhfXeSVP+fvBevTWw+AiTurVB8U0JXGVvdgdBSUve6e9YrcZ
	XwsA3ji9T+eBm33UZUL6wy0AbS9VGdDQdW8eVF+jjNpafKmLKN91dR+UPA6rXD2KhB1f1+KqJLa
	gf09PvOYv0auOmOamODE5sc90i7LYWT2hL4JdReeJ4RJg3/dbQ+xR2494cfgSTFGpLQ0YGDzTY2
	Ph6HIjvD64MTbds8JZPbcJCKyLUtW8T7RlYo4ijr6K6msWb8HAyv4IfzWinS7uCXta67HAkBg2D
	Cv1rdW0nmdbixGE4b9IRDVbE+vjUDv1DEx7fbFCFqUk4kyx/oCUq4GpAlr2AV4y4xYNUq09rwND
	0AtFKFvRiYBSEIiT42GodSoJDpMtOz9P5dJE+e6Yv8rdAx0Ok9TLsw==
X-Received: by 2002:a05:600d:10:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc11ede5a4mr13497295e9.1.1796816538287;
        Wed, 09 Dec 2026 03:42:18 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:17 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 10/14] emulator/btdev: Keep advertising sets with PA enabled
Date: Wed,  9 Dec 2026 12:41:53 +0100
Message-ID: <20261209114157.419428-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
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

