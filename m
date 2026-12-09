Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816538;
	b=lvEoFoJMtR+1HziJVenBHMPTNFF+3Ofv/FIZeKYKccckCxz01XsciMhz1+E7XXGTGz1A
	 w7PawQ7+tmPDaz54aWRuzW8GqbSL53PoaOISQs0ZN+YJ5kiqJAYF9Rgcdy853Z3vVEKRD
	 8yx/FKghCc+zzJsFVrhT7q5b6YseS61IeRoKv0zFU5ZF6Jl00qVTnO0TLu8/cRq+w8nqV
	 8RMUSPWQjJDHHe8HE56rzU55/77ZLhDzLc379jaD6tK0bI1ugeuT+AeAWHR+OWpv489OO
	 30t55koz2Abcv19a4K98X1C8PuRmM4h7Mc0xGHfl6tV2YQ2rp+cvGSnR5hpISisXZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
	b=mZ2xpBJUEb2dZzn0ctJzeTuDB5w2cpPr+36kkaW4+3DBo3zU0/Z3iwJVAAvC4nlLXwQV
	 kr+rVjgvUPYctmpjNljUKSnAnJ7ME8DMtvck8azJV3lvjUHICVOzVk5FAfl0Va+PnSINT
	 RFhO553+uXrLvx4NCBxCE6kVrtYNQ/ciia8wyv6d9ZMI0p3ladR5rNI+oiUKrxnPtMnWG
	 9If9E1Tf6x6nO1MiukMcdJ1r7GssYBAcaotUDOMue+yDwH0BfgfmjzfKvtegbT1szaD5J
	 M+csgji+5bWzvgYqoxgPUOHal0aX4mlhoO09cvmXU69AR+X4U73L6YWCCsIZKbWah6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh04syv2;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23855606A33E
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23855606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh04syv2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso1880915e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816536; x=1797421336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=Gh04syv2vIKstopwAtq1p16Iq1sFeY5uuo2L+ZhGURNRCs6LX329TQ88P9yH3W9oFf
         SiScxKui8lPCZ7fIaPltcb8i88MFyGDfF+yqpaFjkL8irUXPhEpxlMFh8Vz7lxJ84Bzf
         KRcj51nmdlcGjOB4haiJ2cLufIcJLFj/Fe8SbjANSnyNjXBNgixpyUHiJqDf9zTmLkHJ
         Qsdn7lfnKyIZkkYi4uuUns6WAivFHnKQfONuChvrT2C3Lr0etZwVuK7oZRkFqIrmbCRB
         T8vIVs4zMTGlniddiNGaSjqOkwEpxWedAKaiAMmPmWIZ5JS640elMscqzdk67LDKDoBZ
         kyfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816536; x=1797421336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPk4a7ADfNTKGhXDMS3QTZFyib24sZQxB3/hg3oVjN8=;
        b=n4WR+xUqDIKybIxsMCYQM4fikbfm4boIbrdwx7YomepANClSGfcgeK3Qxueigdv3Ij
         Nxd6L31uyuoHPUFNQCFp2Tf4ymMuIz10+xcSQ//MoTVVsrMVhLTr3nkPFyGUYNEwP8lW
         EiMog2giQVhEed7mxKS+XPnQfjHJpSInvVGiStOBDpWsLIXZ2tQQVFzCpAhkwlfGSE/K
         Ha+MJoR4tVC2+dx77MmbPiRyOrM4M0vQRxDX2TrN8zyoByTSFjNwOLQqp8As4dBpIKCI
         ffMBdVQ3magBvDP3V5V/375HMt0kK/o0KFCxo9Zf0e5R5XSyPhw0IlLBXpUZXG2EDK37
         KQEA==
X-Gm-Message-State: APuU4Z/5/stvIuUbNkDwyUIE5gH6i+ZwWn4tjEjGkl2x4VZB3xRsxoRy
	BQMBg1bF8F1AG2YuBXGxatCfQUSFWCPZR7C9JFWPiBjtj5dhLRzajgxAj9ddiK0J
X-Gm-Gg: AZFdTZdYF7yJcxtSX5krUSIw86J07bDlWH6EMCgQkxewuRHKLTM/WEtC2+QyJa+l+OX
	/bKfi5gLy1GYCs1WJNl/wj6q81fiGJhxkFmS/AmzeCkp3ueLmugIbt9Q5b1lbbB6fAg89EUl4wN
	KE2cMH8AbhuOXwdz17n4lroFJwWi4Vole5OEZEDy7dCAYY+i8IYqn50uj82o9lbRIujc3S4kEi7
	yxRU1QC7YTf+sWViaVMgsKHxgcLAmeazEiWFMatzKoSme21bM+GvB0qMx6B29arfBgF2V8ijlYQ
	uQ3V7DvviH/Y1VToeBuNtD/KpEgLavb3in9NxlepezT8wHHwzlGu1Z0Ewk47lGxhAo+1ERz5T1e
	6bpxk1eRfEv9EHjAo7I/wfjhJdxHCrzD871m/QB5jg9lHwNuKqqIrWpT40DD+MpKL8KhX88R/tu
	5TE38of1CA4ql0ENG3ImfYnvWhAD6/Gf7ZeaaqOvMangJFiC9zefqewUa8R4SWpPXOp3fbaIhsg
	C4m2x+56P65kigOerYVEd0nRhh1QX4/h4ov9aCNompnXe28qPhl4CTUki1kwOp019myXwwlUw74
	sg7zbJVvE5DSCKSXIOMp+eYrAC5jEpFiBr5m7Rp5BESEI389E9AxoQ==
X-Received: by 2002:a05:600d:82c1:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bc11ee141cmr20273665e9.1.1796816536502;
        Wed, 09 Dec 2026 03:42:16 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:16 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 08/14] emulator/btdev: Check the length of PA commands
Date: Wed,  9 Dec 2026 12:41:51 +0100
Message-ID: <20261209114157.419428-9-rolandschober1968@gmail.com>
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

btdev hands a command of any length to its handler. The handlers of
LE Set Periodic Advertising Parameters, Data and Enable and of LE
Remove Advertising Set read their parameters without a look at the
length: a command which is too short makes them read beyond the
packet, and LE Set Periodic Advertising Data copies as many octets as
its length field says, whatever the command holds.

Answer a command of the wrong length with Invalid HCI Command
Parameters. The following patches add to these handlers.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 7c6307180..3987972ac 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5977,6 +5977,9 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 	struct le_ext_adv *ext_adv;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	ext_adv = queue_find(dev->le_ext_adv, match_ext_adv_handle,
 						UINT_TO_PTR(cmd->handle));
 	if (!ext_adv) {
@@ -6034,6 +6037,9 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 	const struct bt_hci_cmd_le_set_pa_params *cmd = data;
 	uint8_t status;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
@@ -6053,7 +6059,12 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
 {
 	const struct bt_hci_cmd_le_set_pa_data *cmd = data;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
-	uint8_t data_len = cmd->data_len;
+	uint8_t data_len;
+
+	if (len < sizeof(*cmd) || cmd->data_len != len - sizeof(*cmd))
+		return -EINVAL;
+
+	data_len = cmd->data_len;
 
 	if (data_len > MAX_PA_DATA_LEN)
 		data_len = MAX_PA_DATA_LEN;
@@ -6267,6 +6278,9 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	uint8_t status;
 	int i;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable == cmd->enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
-- 
2.47.3

