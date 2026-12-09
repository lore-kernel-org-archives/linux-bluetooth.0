Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807109;
	b=iQCBzC69tXSkv/NtniDQp6aRQS7l3M6RsLtgncOTinbW1NqvkU34EUvjkghpuIwo+Cfx
	 MyETzGQaQ+46XhPeXNqleP3jldfgocYHZYx/hZDIcw3Bki8CudnQLQEovOFoFpIxjC9cQ
	 eE9xYfxVAiTLeRtDwrjbmov9fc2BjmZx1faFIgSt951wln1+0jVkZwCeBAH6xhdOxtWkw
	 c9+xGGSIOO1a/bueeBs2L4i/lIGcAOugvFw1p7RtiX52m9GYOQsC/AcLONvx7xoVOJ1+p
	 Sdjkb42nXZtvZenYkVFPU05XjR6qx/I/2Q2Ar6QljDeoM+Sw+Fi1LhuApy1xi+4/tBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
	b=FNXZlNTRdIiP+T/CQO/HVkZ5t0trSjSnrmrlJXH3m5v3aHN/2U4gHi4bO/EBLnOC4qBx
	 YaKC58BrkaWapepzluMiPtUNmX3Hi3+SMKAXWUMR9yYgDzmQNhSk9nehn4oLHt758Wc79
	 5vKbl+wzuHdjsL67VffnAF6IeZVtBZLodsFkbGKjYlWq+/H1CWE9Fkz5v8wVWuPirBogX
	 Sf922t9TbXhzwCI3uzsWLhmiu1XgdI0bs+ZHXxh3g0o44Nar1yEELRTp/t+WWUWrXb6OD
	 lKwtxGLnZnpQyKH4yfJ0H1DmBMsOA9pz9jw0oMGF7ErFyIeEj0kE5lyUs4NbTwXwv6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFcDsIMJ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AD2606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1AD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFcDsIMJ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so31104f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807107; x=1797411907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=uFcDsIMJtxxrHhcgteSfXGbLUmp6ukmwqlpdi4zpV2J4gqm2HtGYHLR8zWagyy6kc/
         l3iy/8sF/rcJyk6YJEttdZ0G2KH9INBYEDrsBDtAMmonesACpf449Ql3EZGWbiUE6zKy
         VfHgyMzmD6VURPexVN9L1E5aN5YoGVnJqUeGP0qnFo3zpFNb4z/GmRFj9jPRvAyvQhJs
         eAJpYfDGbJmPpOFlqowwUQc9dpQXdpBmtYSObADAzCopR4+3wb5yoKlqBeeqFtFQ4Hdy
         wXYF3mmH+evU9NIfl3wdFn2YbwnRk3s19qwm+8c0DaSLlFqyWUaJynDK61oaEVa6k5QB
         73Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807107; x=1797411907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6Du3nZGIwO/caC3UD53XmBftHS8TmOa6KjQIfF/jZ4=;
        b=xJNas8BgNcmFLPjeSffQqwvSai7iaY/x2xal4m8JZIt4qFBKHBOY2+Ftyqc+6oJwds
         hmuZAg+a36QSec2o5bsytm+tewLbXiKxqxwXSjzy2kjLNU8Gg2MG46jkY2zBVNj5E+VF
         O7SIRt8xr63wxxbpgmyzywovlpcRptYsGL0wE7TBFdRhCHRRQaOwkHCnBF3cxu/cbQ/E
         qALU/SK26DdxVrax9Q6Xm4eeOiQlwILns0/grPlKz96JkH+DGiMyPgqeWjlqk7WwH+Cg
         M1oOmJzO2/Kg+Lc16qfBpx37SO3LHmOzXvYBXVQvFwzLMMjXB7UgX+5Ud4OADvwf3Sjf
         x63w==
X-Gm-Message-State: AB4q+uHaWL3LLdYA9R30ZPfg97ob1QRuwvhkjNgBc57d87/4G3KRTFJm
	//JjHzF5qSRrmndNG2q77ChH4IynD5MK6DbTExWUHRdky74aJN7877/JFpVUhCIu8TU=
X-Gm-Gg: AZFdTZfrN7n+HtJEqDIX1p375/675qXpmzcuvo0qJ7rOirZtepOaCMc5q4XxTE01wv6
	8hluwJnPJPOQbppEdqry5C2YXZGW2ljHmU9cD+YPjcy5EJkRBGYjkyK4/d8ajN541pVvSZbv+wP
	GheI+Cdqct7Kwn8C3ATJoCERTH4eVtjiFKUPXLEHTWReKOP7iIp0CFAzwZvNvvcJNnjxVOVSNir
	xivedoL+UDpfwad9Xxc796sGBOYyFSpacV1gkCa1c9LMkcYOknoHCz4St70GSFIUDJqaLQSCOyZ
	lWJ+f823aRBEqRUS4AMlDtnTdek2WAbkadbOlM1AaBWxQdrv+FpPQwjlOiBPF3ifiVx+o/JOYhP
	jxaZ4yS9Hnax7JqtE4AcHrQm/tg+eNaBKu+HAUBnfNCNS8XZ2T84R6thJoCu0ufQlfSxExlAh5l
	PmQzsN2O0GvPivtfjDCVwg5W0mb3yuSSGMF1kN/a7S5lctt9PvNluHVO38vReMnXp2lnjTTgENy
	4otfQBKBee5AKX9V9LJk0eNJqVurFK7LWl1Trly8VAvM124MIMHkhXYQam0s7nrUrqH2+F8ROR+
	HYk2gPdzcbwcPH2IqX3dhxrZxsJoT4kxS55AnuQ4FdtcdEIPhiaFoPZ8
X-Received: by 2002:a05:6000:2513:b0:4dc:87ee:3565 with SMTP id ffacd0b85a97d-4e0f84239a5mr1214279f8f.6.1796807107042;
        Wed, 09 Dec 2026 01:05:07 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:06 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 10/14] emulator/btdev: Keep advertising sets with PA enabled
Date: Wed,  9 Dec 2026 10:04:45 +0100
Message-ID: <20261209090449.175073-11-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

