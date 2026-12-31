Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713535;
	b=er95cVOsNHCvaQE6QukyLpN9IZMYA01NlDh8/aMdI9dDncy1zY2pTgFKBg8nWpQ/1nTv
	 1C7aZj8TEicb4O810m9TphaKiM/nC6VsJ3tjPgtwJ3H9eQa2ANeNGlLKco1idJ59MkD9A
	 7JGhyfAzf8CDlKq5NuA7VlP6dwL1CZyH0ZcsHY4V8seWAXLTo8b0jCtjD1Ve3e6io+GS7
	 T+gi/bI3xBKK+Z7kumu5VHit/E1SUxguOuOJT88z0R58pfZYkaokuw2glSCR69FpVLo40
	 nxR/YiSfRES4Xls6yTzrreHgVWm4Zn4vMAo2mSu5K226MZGhA0wVJKxx6S0wj/lh19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dd0XHD7W93HK9s6s0KO+XJ56GG0yPQ/w9jDKzmVZ6+8=;
	b=FkAzNlzauCAXCVHZMfxJBDkb5nK6LR3rxeyc9B+WNXd8JwJvD6ku3bgnIrdZhEEfKlDM
	 y5fCXuSkFZzdEuwPdsGySYvz+C+vk4Bq+dTKJgW5Ctjpf7/8yifaxEhwRjFAJ7j1AUWex
	 E4T2SDDXs1xVPvkM83ewAElwCpSzlkXXSEvUHOiXM+Gc2f5nFgzeRYRTPoiYx3Xt4fB+m
	 0/hUT4uxLC9YBdoKxIN019tEZlDhg/qUwSXa6brOKJi6Rq/vYM88G8Gmfn0fJc30HZ+b0
	 IOHwwzBApw33hZoK0uTSgnUMPbQZqzcfqd/Rf4KNbR3iPo6xo1MD5TewFntf+YjaWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6rbu6Ob;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4B0606A688
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB4B0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6rbu6Ob
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso903575f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713533; x=1799318333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dd0XHD7W93HK9s6s0KO+XJ56GG0yPQ/w9jDKzmVZ6+8=;
        b=r6rbu6ObrJVTVqnJGbFshgQjjitPWP0MHdo8kAgCh9T301FZbEmNMTZQuXLlgi9n6n
         xdKdXKvo2CRvJg9qXUvywnXeEP163DQOrUFn9AEWPqPno9bssBP6NlamYPatixqIYKjp
         RrgU8VST6IOgG3kXcNo0y0Zbfkr6m355UzHEW/hNLSeAHUddhoJx1yORizYiT+y1zdZW
         ouDddQTzkXnxRuYDIO/fJ67gCnaPFwNO7uiqlClf/kXrlGdPHp4MKuREjf0LN9l5Acea
         paj6eDSxNGY1qFdnsxHCchzV6PYdjSxIVlAYTs3OnBQ+LY1kZ8r91p5e24yvuuzMjsJH
         z0rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713533; x=1799318333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dd0XHD7W93HK9s6s0KO+XJ56GG0yPQ/w9jDKzmVZ6+8=;
        b=CBXnzaRNmLQwLO6IslvxhwqzC/0mZuEpxsXSgmSMkogyUTpuZQ6YS/Rmki9+gV33KC
         xt5ReFBlCxFSbzHNFO0vYoGXCn9v/1d3Y/KQ2MaZ8uOG3mW0xOhNu2GfLDXQsS5CEl2p
         bgEnH/oKWr1KyftGRbjTWCnigJXXeE7wZJkwCSK6DfZvJvJgV9AoozLdIBwbVuh5+L3c
         xo5ZZ93cLUsNJl5RYRP/PI8P5R4jSVmPGCrZHecbNFxrBJLR7o3+hVqze0q6cDONOPjV
         Yp2NzqLMSxTwrxPh4TnbXhpRXzhux8y2Ov1sbc95qbLD1XHyb2bShKjxFMslHkdTUL4r
         PeMQ==
X-Gm-Message-State: AB4q+uFOl/Mt5BBPrx8WtwSL8Mwfu8U9HvgqNDFMk8kCijjuSwMdfmvs
	4uWef7RkZAVOKII3uiDzbSY5S8GQOTRBwHmfsZbmlTZmA4V5ITw5/9OxIayCPk6t
X-Gm-Gg: AZFdTZcyiH8oQmSqM5hqLmm04I9tY7sCsm45az699MVdJfZuAF6gRXyS16DkOyegnWc
	Zj9bzYWBRT9FFYJKQi1R85CUXpWjt1eJtHuXoPa77j0X75jByRtGq+cHRCHo+61pMcjqb0YS8vo
	h6SG/b9FvpPhaYGFLDCO/ZQvqpPYd6mRFiZFsytuD9EpR+R37XJG8VAF8i7KdwenUd++P3zXYlB
	iFP3UN4reVP57ZT8yicUqQec5BT6iMsHlgP7YnA6XfPL478BriJd6HvUq8WV2hkR3loutIY7wC2
	AJpsuox7layYIsW8I4L84my2o6cGneMDN5mli9Hlxray+lswSdKeMMSaKo0a0QpZNpjrm8t71/N
	iDczQ+Dv7on326dY0CPFiG8DZcJnNLG4joiR9vvTR07DddxYjgZsRi2M+aACnK6lden/Vvd3jkQ
	TuDtH7vPK/g4LczhAPPZqYTrWckWLtskTZhvUoRi/E4QcN3x4qsrANhPrpB7IR6ubqCmvAYGG+Q
	8FmIWydBQ1tiLVSB2p1YxCKG/jntikdzHru/aWq7n7Rw3l5A0g7Qv0I4UOsQ2tckl2VRCjkACUM
	vBJFOvr5iLi/I/MF4nIgAE7gOArUqYDep17I1xI4rdbGKH10SqNsMmJTJMUYidjfc9fE2POu+CI
	=
X-Received: by 2002:a05:600d:650f:10b0:4bf:4757:759e with SMTP id 5b1f17b1804b1-4bf475776abmr21098325e9.2.1798713532980;
        Thu, 31 Dec 2026 02:38:52 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:52 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 04/10] emulator/btdev: Keep advertising sets with PA enabled
Date: Thu, 31 Dec 2026 11:38:33 +0100
Message-ID: <20261231103839.1924720-5-rolandschober1968@gmail.com>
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

LE Remove Advertising Set is answered with Command Disallowed while
periodic advertising is enabled on the set, as the specification says.

The set is the one named in LE Set Periodic Advertising Parameters.
LE Set Periodic Advertising Enable took any handle so far: it is now
answered with Unknown Advertising Identifier for a set which does not
exist, and with Command Disallowed for a set other than the one with
the parameters.

A controller refuses LE Clear Advertising Sets in that state too. The
emulator still accepts it: the kernel sends it at power off while the
periodic advertising of a BIG is enabled, so the power off would fail,
and with it the BAP cases of test-functional.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index e2f848954..e9db28168 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -269,6 +269,7 @@ struct btdev {
 	uint16_t le_pa_max_interval;
 	uint8_t  le_pa_data_len;
 	uint8_t  le_pa_data[MAX_PA_DATA_LEN];
+	uint8_t  le_pa_handle;
 	uint8_t  le_ltk[16];
 	uint8_t  hdt_def_mic_len;
 	uint8_t  hdt_def_format;
@@ -6023,7 +6024,8 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 		return 0;
 	}
 
-	if (ext_adv->enable) {
+	if (ext_adv->enable || (dev->le_pa_enable &&
+				dev->le_pa_handle == cmd->handle)) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 		cmd_complete(dev, BT_HCI_CMD_LE_REMOVE_ADV_SET, &status,
 						sizeof(status));
@@ -6081,6 +6083,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_properties = le16_to_cpu(cmd->properties);
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
+		dev->le_pa_handle = cmd->handle;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
@@ -6315,7 +6318,12 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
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

