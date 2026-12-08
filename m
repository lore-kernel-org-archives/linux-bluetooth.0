Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735684;
	b=tHwWVo7DzoE/SPaI6zmY+2NOJvLjlX685sWdLjBAuHAPKvdg1cgUtCgGS+0btF8t+a70
	 E8BC0ZTackuK9UxDRBxdM7rlZXWLsgo9ONl2e/SgUCLc5pDZxNNEZ1sm9reZL2g27OR4J
	 2lvNBGe6ETEJ0R1wZhNlzdyNuzzaye8JDRCjgQffjswXxxERuV7qEnmtc17BVhQtWEa1z
	 xcsVIc6YucHN6PeFfwyu3/xLprCZWHXrjtvoEsZNRelzP9FJpCOd2+qigP05gQIKvHG/S
	 PVSnP3DwwmNXziouQV8WtrdJ4+btonhIwGxEDLvRpg1ZXfL9xTkzPHRu56d1Yi/JvLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
	b=RwJdWc7jHGiFrvWr2t/XEC6sR8WDnPhdZDt+QwEvfHK3b4Z/Kkwnd3xQV4YzhIyMfR8W
	 5tYprhVsNV7ONgEac7uNUTysXGEgFn/7fxnjjq6IKsj3OTwcWGuasDv7VjqWvDzZELu3V
	 8a1oaqsXw0eO4MvVRaEVDcgqwXMBtJbnuvaA+69YOQnD7Ky++tRKLxyQ9+CaVbmruVeJw
	 o8KKDPyqYGGRUVanAVds8+PE3MMg67EXm8hAMXz/53+uCxu1k78JqQ862+0G7VYdGKgDf
	 m4Pal0XN563jzBgiIAxF9kMMYM5W7xffzfFd4xTWTc7zZJCqdLNGeVCut4VWcIb6SOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIq7GO84;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26F7606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIq7GO84
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so2038205e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735682; x=1797340482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=VIq7GO8435guCDCqIiYt9C3YsVc41MsauLO1Q49Z35lCF1ND0RUF7q5AIVdGWEsbSM
         o3oHbId8ssDxDJuhwiywlit7FCMb834Pck+SuLgMVcFcNrsRGZGsEfHbjNk3lvAtL5Mc
         1mFVGIS2b1RoIHH3VZy51h7ePPKN5CVfkFXcHg/Ct6WxMX/EYUP9ll+g/yjhus3DPKVL
         k8ebpI4CVczYEQupIhTWiUAYRuqfU6VdevjOw+7pDPIT+6VYeWI4SgDFcPp7JlWA1k3e
         i+sovl9muX3xK5iFqhuS0GjEj78F+S6UB3o4m0yR1AT9ElLFcMRzs+8+rOmbxp4Y81kH
         KCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735682; x=1797340482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=acgtHRsi35LkGr6VS2Ftis1gUNHa5vO7e+ttkA8ywRU4GS3QzbfLb5vhymcz8M+ZHk
         AMVV0rZ9Bo+15SacVvvxeml/Sq64VkXVz5as83CfkTTVfo9dho8HEwp0SflIdv6MIist
         Kfe8gh16+9dyMn8BU8BCy4rYsobsN7UpWBQjzb1dbX4QUIH/lhaw3mubrg9EHKjMOmO/
         t2aqOD7jxL0n6IAm9m7yB4myB1szEdsVtacgA5mntUZyD1wX7bLMp67wPaaJk6T6+n07
         tn3dh4h30w09RB6SVF17Ldgm9dETUXYpjsQKVzonhpp4VnWfquiGt1cWcNFEj5Bm8/jQ
         TAag==
X-Gm-Message-State: APuU4Z/ypwfDc2e+5tFciGfgZbrEzsIu//LklZ2JIb1lmnEfOJidbPAM
	VIJ5OEES7sEynrqxpZVGIgnqBSmWzrPYc+eqRH6uhfmHICVIVK519QbW5aUtUnDy
X-Gm-Gg: AZFdTZeDrlA64vj2IdssD/mP5cnRR1CT/kthHZcnk/JwZ+6bAhcD3SLlGgyj+OJoYdp
	cLZ8lskDOFOLqgRYjCfoIstV3r1dV9HIc7hGFvRy/OjhiLAjDYXy3GOdjSRQYYn4CzhGSCMGuHV
	GJG8Z5LfqRwAerXI4AZ2oHposavg1edH9vbcarBM8a7bORl3y36ui1Bis6Xo/xG4vXEZMgXkRuB
	5avNdExvrPmfTaa9GQtXnHybvnm5chqZV88fEkKdaURQjC7ruReDBhdZ5OWnB/45KPv0z6Lfr/m
	co+uHeZCG3HTpDVrmXbbG5oW6GdwBO7IebkT07OklL6T8Jlv3O2VTD2Iz4DBUEbE9/UNYikcEhF
	tjQB2SnGMpH0Eb4jmARsLrKHPgyUPjHxtJN1nSRUxQ4H05NlfgxLMbSArquylXCZm551UoY8c90
	8Su5FcVc/KsSNK2bQma8mPi69xjkFIukn7rKRI5v1k9aLLCfh9n8WaG2w2pziVaBo4Wt+YhQtM3
	aOnzrNESYsSMljV3L+paNj3yHTd39uA2shc+ZA4I0An8QepDt6s5c8sgS8P7WXLZfdze37eZOUZ
	zbx3FxrAq16/rdwFkIo86bgQj3GfglLqvYbOPOA50Aofvh9K2A==
X-Received: by 2002:a05:600c:4754:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bbf10aa453mr225083885e9.2.1796735682282;
        Tue, 08 Dec 2026 05:14:42 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:42 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 10/13] emulator/btdev: Keep advertising sets with PA enabled
Date: Tue,  8 Dec 2026 14:14:18 +0100
Message-ID: <20261208131421.363040-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

