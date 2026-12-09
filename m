Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821015;
	b=KAaX4Xsq2O8Xsi4wafrftzy19AyGdQdklUE0plcxjdw+jqoat+/iget5ve7T8bHFACpL
	 /CNrlZjjfVzvK1yHq5wv+UwyG3ffR0g6pipnPI5LTw0spv5Ek3Hsskb2yB9P3/+N3GwD1
	 FUc30ubN5bBev4Io1m3hv81o3vUPqxJGu0FSNjws0nlvzUqmBh5N79R3vo32NAy9Ol5Ob
	 sGc6wTI3YLVZgU8pADbu3SznBN4zU6LDhTvXkaZCBOfjNuFMG8v4VqvvSv7mG++ODDaYE
	 DWIJVCT0SIEzjkZN+AM34qZtTGd0Ej18ASAzE0yIOy/sv9WC84JW72Oq+vmCxPYeTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
	b=H5wQyAqkvQUWgTpjK3kbx2CUajRKok9vua1sFIYsxaC6bx1Ssx4G6lXsaWsugdFnH/Oz
	 lbDaxw19/m9T1gUDEMva53XIYkKzRKNhxqhdKenGu/NMP3nwDFFv6FANFiTMGcs+12niK
	 erdL3pySA3sGgtFKcY2aZZgWQDjl0MKZO6/dERCaE/AwB5+USRkphtv7/yYRdAa9RF+Xg
	 nP0kuBCEbwlLLLQaX3154dFdkpP2H9KdHHWg4aigzO3zEouFWCFGnh1+eQUxQSH4tYw71
	 9BECSCLnI6IfVWd+y0FwmRKfo1o1WRAY5NwsTfMiSJmeqjp0bDx2+c/uEOJ/JUt8pGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3dUZS4J;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1170606A335
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1170606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3dUZS4J
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso2038695e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821013; x=1797425813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=a3dUZS4Jn3NTNy0MrDWeK/cIAy8WOA4+WGaBj8s85C5YY41lhn0Y5AB8BwtcNIJBlc
         XaShq/JBRQ6rrBNpZWL6QWVOxgwFKX9E9kjW4+wSAzdgRVWc5pxbRHJ+/r4eAlDF9/QJ
         5u34+POfdHvT7ggRg/0YhG+o6FaYCLTPs+Iu0WRkkrU6AgNInpQ3OQRxxV5Uq8BcA60v
         i3n/GO7Hdb4eMG2kYB4exjZb18+yW19bABb5hdAVB5KThvgREFW4CG3BgyjvHb7ZDC9m
         kN2OjuIPh3Dx1Huu8L/9aPzSaUHyke/977RM9jZPxCttsOy9xJayAu/FB1wOCsJbxqBj
         LIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821013; x=1797425813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=uQ0Pu9cGmOztA70cMnT8GrbEMYG5UM/9drTl71tz3548RvpYRY68bd8WXgVXBP+BKc
         k6dOgv0v1wn9DNmsbfJ4VRjs20QmUB7ePR8Wp4TIqGRZZmINr6e0bDdkIkjsmCxtgMSg
         X0Tck7UUB5yGdT2DZhc5WAHcn0i61cUQio7p+viXcaXEQkoEH8/Vr+cgSevRTjbPtzjn
         HWaj+GIWwJyUaFHPxhInC/BnXDyI9iRtgxWJHPj+aaKQ32dDg11z+iYDBTcOy1Ihqi+1
         g+rlrub6FR2CU3jRtQgN0M6ufnfhpD5X81AOMUuiHImCUg8gPVbpMjSKMXBvoHmhvabB
         ACbw==
X-Gm-Message-State: APuU4Z+kCiwsWf5i8nxTlmLGQyMNo8XqxDJJPlOtAgmP4tuFqUJhUeAb
	q80j4oTh44ZyfKp+UX3b3WWIRAc7xDJhObJJTpgjhg9EtitcuI2JgVeAaSNRgWpBze+dhg==
X-Gm-Gg: AZFdTZcTtheouEQN+nW0tFBiEyzlJu7z5wH3qzP2HF8HuyrGDNBJvmOdOcuEJ/8y/SE
	v8KE0ElcY/jjtwTyJ9PhmRaAjKbWbuX57lhp89G8OnpB6xvcgArTlWFkPLnlteeQdosqpI7s/RP
	7XxuCh/L/oA0FAk9rN/GPRyRlds3v9QeENzka5uzGb66OVxk5jwz41VBTYEdr9I0snOcW0pS/1m
	wHnRNIDGxe82RxbeK6uYES/pbgo1FBJ01YcLkGulqciGkrLXEg0YN5Acah+cYh/H9MJ4GhRYmDN
	pj0LEgwD+xxGpsxMSd6HRogae1h2NHZQuy3i5pP4kk0CbaRUublh1RDlnYXkhZSjWFxOFdwOMOk
	VY7+2fU7891MHSm2mcehNwz3Eb9jwQjMu1QPSIAiGxduIU5hrEv40SOM6pvu7pfiWzZAmZhr6w7
	o7ibQvJyv2chLwo2cNFSvOwMkDUIiOZux0kkN6YpdrtzMWpH/X731vQW9n217DEavXYjoDBX1lu
	TpO1Uww+Gl/mFzfT117l1P6HEv8Urq/6/j3sm4lpUMTyBYTQiHuCrPJrnaDZStTctS4Mo/PzcKb
	ZkYte4bnPWZd2hUiEbSijMi2EvcRFC0ZbkPxsESDw9nofxo7oc87
X-Received: by 2002:a05:600c:620f:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc11e2c97cmr22070225e9.0.1796821013270;
        Wed, 09 Dec 2026 04:56:53 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:53 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 10/14] emulator/btdev: Keep advertising sets with PA enabled
Date: Wed,  9 Dec 2026 13:56:27 +0100
Message-ID: <20261209125631.602766-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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

