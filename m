Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902631;
	b=AUN3mBzWwdxBvFhBvCwYQCchvrM+ZyqG3PLv3Fd84QYrjNECSK1RFq0PKkK0KIBDY63Z
	 f9CijFESB4Ia8KUneUFXB63GkJ6KX3ytgUm2hDEhW3AQoOGONUxX3bkLV2dG/UHA/2T3t
	 C5kTTYNn8SgrJF/J1LdRxJOBqj/EYwS5XRYQ1CpIM1Kudyn4QTCgbQC8o8tOLLPHk0oG2
	 eeqNpJM7UH9vJ2K4136NfRritacAfCcLU/dDn4mDSrJfZRRVnMzOex6u8iWGxnBM5D8Kh
	 XtwWclmXKfQ4Vd6aRDIZ2npsxr5ZaOfHTMDelp8lzbJOsjq9aswq5F/dTN3ocxE8fJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZJFPTPJLe5Fec0GUaTrcnGm/gZsYxzTbT0I6A4odbnE=;
	b=ea/9piT2wRYLpV6zOrVWWZ8eAPTFd44igYE7t4NRvtO+OeVcWdYjCC7hvjYeJk/z2xD9
	 eoOFDKjYJjl0IBSH//8Z39gfk20fP0zzCrrwMwnCCxuswqmGmRVDiFKcHYLfI50UoNDFk
	 WGygkXs024XEPrYgFD3KDEg7GSAK7Js0ZCE95W4YPjv0HacPzVJ2rMTJCIXnaiH/p/b0d
	 CBorbqqOgHmTRW11C2U0oxquOuXz6PR+wAO401lmD/TtuLNgHpQgEe6wfJgPdYfC73OBk
	 qwzjFKb2txAGYesg50WrgkXAI7MQnI74hbCYMOGvyu/T+loyWgYoIbNT7rRpIKj7NUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=D3qI4dTo;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23779606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23779606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=D3qI4dTo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so15759825e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796902629; x=1797507429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZJFPTPJLe5Fec0GUaTrcnGm/gZsYxzTbT0I6A4odbnE=;
        b=D3qI4dTo61tkSGkru28NMzWC+12s9ihEbvxt8PeR0lJuScEI7AmJQ/XQlA6HNYEWm1
         pN79lF3ftxrI5KIA++sVgWD0DcIZ7la9MDuaVqzKQphLinMXM4du/dMjEFMnD072DTwH
         htM2z5S1e+imIyGo7jSMNpvwwYZInGy9AamC4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902629; x=1797507429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJFPTPJLe5Fec0GUaTrcnGm/gZsYxzTbT0I6A4odbnE=;
        b=aqNfjMTsk9pKsMH1mKXEFF/Rr08/gj7ydG+tBtdJJcF8CMDOcLs7j+fZbKL4uJ+/ac
         a+RpidAMtpgl2WWyCq/wSLR2+gMhlmmemSaqSkldos/6fhSI1dtxeWgjFbgMOxLbwYjR
         TdMrLY0K5y7j/Pka5+EMSVnRIvUE3pRn6YKl8zFbTUSif5f8jn6BCjVMTdlTntpeuA4g
         p+rArz/JVuHrkxWGZKSLwhrLojieuLUrSp8gmyO18UG78E6b5C6JRMdqp/GWSbNwr9XQ
         o9ywhpMhgJmrU2noM0Th62St2CSZMoY37PQ3aT0+jPbaltXkLbCjEoFS9qHYlx8NZ8Gg
         w5lw==
X-Gm-Message-State: APuU4Z+bVZsml74XY8TkQ708s1fF2rzxl8mzuqhpJ/2x32s2cG0qHY1T
	Qj3u5c8+67rPF81Tpcy8L9HZOworWH55sUZoJSYRcRy7yfVdDVGE5sbgA0+lwTy0hPnUfBljoa8
	wwfW0hPs=
X-Gm-Gg: AZFdTZdWdI7+EOuuJfi53oN01ZzKseSkPzf1Eh0ywla3Y/amPOVO5DEUqhzrkAJMg40
	GURcjKjcdZbFrCyWCPQZRDhkS4ORSIMs5eSSwp1k4PHDwLBpnuTb05S5ruXUXZcuxbGOwW5G8iM
	g8vYr+ajfLaf0OXOvgxmt8tjuH2d/L3y1cILI+C9OH62xLTS0V0wuxquRhDPHeR7+oTOOS0Dtym
	YtJE9d5bpW3TgbTQ0soQbZBZIfQiOmGVoO6j28PWewENQ2fUB0TfFMArZRUWg0liF1BFNFinFnE
	+al/uSo6YipvVLCG+Ds/yjcOU/n6XkbZUKFGNitTh9eOxnCRXAssdggDfgdFiNpW5wIqoM9Z+Hv
	GnaENSaHuahl2ugTx/Yu5U6CMDlur//+tJRNGyymxBkJFOIqjE8rWLYXqKkLSFZocGeAZdIQTZc
	HSuH3ZGwQ2Cym3pjX/PphyZvOl4BQrFe7oaWIJ30z3BLNiOco+jMdWiPEsSWdYbzumnHQCvR+mg
	frJ3l9bWSTlhRVHOoRpMMkKs9oKJe+cDgvUFf3ekq8ZzXtKtr0s4KHfRt5PhRnVWU67Tm8PNuTi
	dHNDuG+tuyxndEpyNfWYfm9V4iKhjb9pfsMn5WOhKT4oA+LHSw==
X-Received: by 2002:a05:600c:3f1a:b0:4bb:e377:77c1 with SMTP id 5b1f17b1804b1-4bc0ecd64e5mr109303735e9.1.1796902629281;
        Thu, 10 Dec 2026 03:37:09 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm57996615e9.4.2026.12.10.03.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:37:09 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ RESEND v3 1/2] shared/att: Confirm indications without a registered handler
Date: Thu, 10 Dec 2026 12:37:01 +0100
Message-ID: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

When no GATT client is attached to the bearer nothing registers for
Handle Value Indication, so handle_notify() answers it with an Error
Response. That is not a valid reply to an indication (Core Vol 3,
Part F, 3.4.7.2 allows only a Handle Value Confirmation): the peer
keeps waiting for the confirmation and drops the link when its 30
second ATT transaction timeout expires.

This happens on incoming connections when ReverseServiceDiscovery or
[GATT] Client is disabled in main.conf. iOS sends Service Changed as
the first PDU on every bonded reconnect:

> ACL Data RX: Handle 64 flags 0x02 dlen 11
      ATT: Handle Value Indication (0x1d) len 6
        Handle: 0x0008
          Data: 0a00ffff
< ACL Data TX: Handle 64 flags 0x00 dlen 9
      ATT: Error Response (0x01) len 4
        Handle Value Indication (0x1d)
        Handle: 0x0000
        Error: Request Not Supported (0x06)
...
> HCI Event: Disconnect Complete (0x05) plen 4      #113 34.912832
        Status: Success (0x00)
        Handle: 64
        Reason: Remote User Terminated Connection (0x13)

bt_att never confirms an indication itself: the GATT client's
indication handler does. When no handler is registered, send the
confirmation from bt_att on the channel the indication arrived on.
With a GATT client attached nothing changes, its handler still sends
the confirmation.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/att.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/src/shared/att.c b/src/shared/att.c
index 366ee83d8..10ac4a3c4 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -1086,12 +1086,19 @@ static void handle_notify(struct bt_att_chan *chan, uint8_t *pdu,
 	}
 
 not_supported:
-	/*
-	 * If this was not a command and no handler was registered for it,
-	 * respond with "Not Supported"
-	 */
-	if (!found && get_op_type(opcode) != ATT_OP_TYPE_CMD)
-		respond_not_supported(att, opcode);
+	if (!found) {
+		/*
+		 * An indication can only be answered with a confirmation, an
+		 * Error Response leaves the peer waiting until its ATT
+		 * transaction times out. If this was not a command and no
+		 * handler was registered for it, respond with "Not Supported".
+		 */
+		if (opcode == BT_ATT_OP_HANDLE_IND)
+			bt_att_chan_send(chan, BT_ATT_OP_HANDLE_CONF, NULL, 0,
+						NULL, NULL, NULL);
+		else if (get_op_type(opcode) != ATT_OP_TYPE_CMD)
+			respond_not_supported(att, opcode);
+	}
 
 	bt_att_unref(att);
 }

base-commit: 7059c22db485a2586c274a810df6489b011264b6
-- 
2.43.0

