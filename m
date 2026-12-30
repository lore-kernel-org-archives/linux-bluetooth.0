Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632473;
	b=1j1SXmMGSwsG7D+FW5Ah0XObQBxXuHK03UFruqXRmx26x9huriLG+88bQouC/J6NV6sS
	 4XHfQwBqkShKzdcq7iz7sOp1+2RVHZZ+VlGGsYFrHwQfVr/42NcOqMfzZvRHSHJzQSJ1h
	 Whm8yj1zchyNG/DOOjF5ayuNTNpXW7HZT7+Cha/TNMcJovcuWzLd5TGS/A/mJZavFis7h
	 S7UXjxTSG2aWX73iEYLKEdd6/9UOF/UKpHdwTvNPNkSQC+KSeF3cxAHyHJ5FsyuAOzajc
	 dogwgAx7LEqd/ZErtEIySquK2ev/8MUq1wsQ/wuNmSpJ01Z26Kt5pY41BCJ137eOkZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cG7gTpbhuEtKlxXafZ0yfqn4tmv42XLM/nDkjogoKAw=;
	b=VlPWGRfNl/fX+aBqKaqLqJoL/K3u/rH2M/VMiR+6ta2utZi3q7rizwdRKSbYxAA1mLkE
	 7I8LBm5pA9nyaxksa8mIZGVz0cBnhfjrfPyNu4wfcJ3xt0XZuTAanUS7uf0UKd79FR/s8
	 tRey+2BckFgilds0wdcnSWAyGjckJ/YRzyFNNrzjNOOXsiNQPNjgo73K1AbQ7aNzpJQt7
	 Va8/Rb8m9yY4geslqVI5qsLDqyNW+MQFywH8qM2dFtJK3SN84OSz4lEYDj2iPHB5NPzhM
	 XplIJW4FAnqOoSWM3CpEFhQubtnU2pX6rBg0J7P1PPfeCp1lIEVxQhlpG6cc8xhtGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTfLtOij;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D815606A693
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D815606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTfLtOij
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf3a71ad5aso1668585e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632472; x=1799237272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cG7gTpbhuEtKlxXafZ0yfqn4tmv42XLM/nDkjogoKAw=;
        b=LTfLtOijB1m276w8hEmbVKH05HvyAXEuAAzQAYoCZNOX3nxWo36SJ3tcYOWIjxa2tL
         YE/+6pBI6aPOqF4h3FXjPA22MQ6iVWj5Bp15TCckRB9k1g4RfR77TRm6mn96g4go1fJy
         IG+4L57iFJWDaGxBaVoP8PypsJ0cjrw2D3Tv/Nkk6rOTv/3Wzsp564b4DUAlEdpOL3ES
         a7GMddJuLmle44LE6JwugWMDBFPIJQ/Vm0wFU91dxcDrypnKAaArp3ljbH/gaT3Ch1Pi
         9zY/nVmwwcwAfWmo6dc+CezdNt9CyLXQZVumb9yKKFFHLuc2Elphx/TiCq51hUP7ytZr
         e2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632472; x=1799237272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cG7gTpbhuEtKlxXafZ0yfqn4tmv42XLM/nDkjogoKAw=;
        b=Y79zP3XsqMD8bXnj6HjnEAt6xKONa25YEDUqIaqUkIQTSv/ytesgqgsUstOzqA+OqM
         Dc0/ZThX95WHs4IE/a9k1xMzU7NLHqobLbE++UexorB0qSYZQlRUpmoxIgZfskyRm69D
         R59VDnNDal5RSEXqZsuQfUlf7cwQxGzwUpKrl5Bvo2HSfy5I1pByBIpDlGfNWjs0NOee
         vIUsxdNgxTEEXBJv/M6K+yNeWnnfpxBF3r1G+VWzDt3Gxg/jqlUGinXifB9kXQ5Z/lYQ
         gbSSTLJ81BICBG1tZZnlDisTmoLjgAjKwGOvyCk9VpjwH/5FOaXOXbJM0cCZwhFKBuf+
         nhWg==
X-Gm-Message-State: AB4q+uGO6Axco3SmBwyeuyr3366fPX9vuomZueMT75f7f/2DmHwqv9RE
	xh1Lnr4WZCMzbzklZ+ir/q5+sgWLTSqknqfeSM+8B1wSQtYE6TuipPLU4fkc4Q==
X-Gm-Gg: AZFdTZcg5LYg+posIk+YON17w0kkXfLzUjkx2qWppBIpn+5NDemROY4bNFeeEDbcofv
	4gayoBDpIHZV1J/vFvABL8WFcDvfZQqi0ZsZuT5ylCC+E59BFbUoB9hQlVrfgTM+Hy+WpOEB6n6
	kCEtOvQkZ2fFa0k/56/axYbQo+JFYvsxGEZ2asujyxYQbhKUohbZGRiQS4sJZB9Oz21N/j3jvKQ
	yvh/TyN//9MyUptoPshwnUIs0nB+jDVLSU61T6uIpU6IqcLYdKeeuuXFKBWatpNo/oqBFOsetD4
	PcBUWe4+Np3/55gv9Fk8czVfd6GASTkzIddK7J5yos+EUe3LpdF7k0CTnZOLaQBgoX/RaRX3qoP
	EI0M/V5gWa31/uG9jkuim3rTcQTNZYtzyxEr2HZ64VB9GcVETTdqk7M8cZ010z62wie5y+ZNXyu
	O5AYcdAPhipZakexbv00tRnpD89c19/r7bNj5qKS1qbipZ7bk74xrsXNrFilGFFsMVUA1exieGl
	7nFgFwDH2grEAG48qxolUwMMlUYp2E7LX9QwT6rXZ4K6dGkRFvcMnLIV3zptkLMpk+POW8ktQiN
	Df76lFi90i3p1dxWJxw71RgZvVckiiLH0V7nRkuPSPGXZ8BNH09igbfG3kbLl0Jxb0kULgFz7zg
	a
X-Received: by 2002:a05:6000:4914:b0:4f1:51d6:9389 with SMTP id ffacd0b85a97d-4f151d69701mr31271613f8f.2.1798632471600;
        Wed, 30 Dec 2026 04:07:51 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:51 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 04/10] emulator/btdev: Keep advertising sets with PA enabled
Date: Wed, 30 Dec 2026 13:07:31 +0100
Message-ID: <20261230120737.1566024-5-rolandschober1968@gmail.com>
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
index e2f848954..5d2e0c886 100644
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
@@ -6045,6 +6047,13 @@ static int cmd_clear_adv_sets(struct btdev *dev, const void *data,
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
@@ -6081,6 +6090,7 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 		dev->le_pa_properties = le16_to_cpu(cmd->properties);
 		dev->le_pa_min_interval = cmd->min_interval;
 		dev->le_pa_max_interval = cmd->max_interval;
+		dev->le_pa_handle = cmd->handle;
 	}
 
 	cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_PARAMS, &status,
@@ -6315,7 +6325,12 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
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

