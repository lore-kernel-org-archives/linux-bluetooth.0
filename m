Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263296;
	b=4mdCBcNPob1ibB+IIa/BmL1/bq17OAloRoZba/i6JQ559wQkaX4BlkkszT9+NhENGUP/
	 /CdtqhWZp5mWcDXbL+VM+B4l1Wmup6eSUBIkAPYHe2yYGpb0v64GG4vsskkWzQ8e065AY
	 GzU/KMfMINafZNsphKNOvdTSwu0qXw7fTQVDeb6Yua/gKOE6pkJTh36NWkz+yimszocxY
	 5seBd3vFR+GcZ/bTUc5cQm37FNvyoBQeqL481SKvNtFAnSITvA5sOb1Q6WYffnIIddyCX
	 UuFcoDMA4r++KD3vlLkSO91kztKlAD7VEG6+v81gSd62ioJ+RHtLL4D/YSGDmLUVi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=BZCnWEmt60q1jobB2wJT6Nk6UjrVJMfhitgMluQlJxRqBPi1hv8IgI29jDg/+tw5leeg
	 Ytl/5NH/H3UZzSZQ8VJ9WiKZYd++xMn7zYvkV2zgKqYm6BDrg7p7nqf0ZymOcRwh1lEEP
	 sNhCXMcv8IB3UGgWt+qqI1naKd914wkiByk2q7baNoOXLtIzLMLfd02c1sogqpzqhyGcS
	 NEIswLf/+srSV0dbAbtb9fjw2D4jIEQR6jWFUiIAW/kuczB8r1odba883B1az9lJ+fD05
	 AK76bAYTmj9p1D7adQAvtOfmU/1as49al7+NoO2bm8qqeX4bcVHHyJsZUhlUI0a9qtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WC0SDSvm;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155ED606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WC0SDSvm
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db1113ab5eso1888136137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263295; x=1797868095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=WC0SDSvmwCLPDZ7/AhVdBY9Qb/p+aOpZoWhEXFKzR72kATpHpeZI/tTSo4jTy1U+ag
         7KUA+IEIVKUofI+OJ5aIGkFGXeiFSRk1G/+zYvpm0QQ+b/Lvb2Oe3DJzU+qVnrUmBoWf
         r7UBIetRJDsg+bu9fTVMBAtdPh2GnFRc49r4rg6vH7D3ketA1GRBqu7SBe28Z0KfSKhn
         3kGzzXjnKOjzEv0CLq3fU6L3n9V3wIjbnTnMbOLh1ybL+0yy9I8LgLNpoGDSkWTzzOWw
         zWzM+FlPQWpIXQGoiMeF39ZYQCCB6pgUkpMNgokCbHIoSpiv0eZ9t+NDZ6vt6xQQ8V/S
         sJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263295; x=1797868095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=p4X0+IayjX0VRGtDUS0nA5cr4u1n7Mlp+coptWOLODppzzyfdDbNLWiaz6136rBU/V
         vlOoRsZtYCn42Q2D1u3wS8aJKLmccd/ntSwy1SkyhoPVTV/7rNqpQ+ycYd4JzQwrdof2
         RZXWOVj2prTd1711j9rAnJu+CZeaqQRWnimF8/AasnNiipMu4btZVGBrcoRQ5+pZXVNZ
         w2geFxT7FshG9iULO2ExFqCCGyBuIMWXnS4M38sshwxhLPq6R9sL4e0KmKzUy2JNS5pO
         mPHHi97kupDvLRbC7z+x+/iexoyLbmHbnw/65JYnQw8Pb7G3X+IEwpsCtfUBXlQY1oAi
         ZWug==
X-Gm-Message-State: AB4q+uGvLBagXJA42RQ/MUzgBsMDhAN5nI5gssvnHZkGYg4UkvpiVa9p
	OzzceEzHVV83EkVn8DI54Rtt0MT6sdy2MmzUSuUQJ7kNSWpwEXrRW101amvCoq83
X-Gm-Gg: AZFdTZeFjBkuYeyKshU1VpJlN9RxFwji7vsjg9+6B8tXlufAQQYX6eSjphA0M90XTzj
	j3yT5VFKX5Jll/xgTnMF+gGsljVOVy2jePM0VgtT5oqWXLcOvYpH/UGIkbO5jepgld4smRmlS3M
	gs69g4+kX3N11Ed8389lm75ce7PnEGHMo/kNJH735Bv4sSBPvEsB601ce6CjpGi7yYLmgXCWMLZ
	Xjk9LXYKzM9XqeBYu7qR04cYylehGrRYWE4uRS0jBwsHxN8IoQqWwQjrK7IZNxgHLUWaPCwvgdO
	6K7zTcgqD+QLCjN7fDibCBZNv3W9F+DU7tA/m8nwBcHwKyl2JpSVSM6iW7l6rKLqJ3BkRTlEKTN
	zHtOIaFKTdUT5oQ8SEoQjvJk6fGDPJ1cR69iLeytyjQIgnfPtN4elTjPpA6z4d6+B94C6KmqZEI
	XEBfLDIhsLrqDx43JsksIJbWMOinNn8B+W5FJQ2Gn1v6tgW2X1NxLSSoVhkft+323MuNDzqxo5n
	mbjjnhoGKmD+lq5/FwNbhX7ZNc0KrhwJ8gdqWS4t4a13/Dt1mIOCA/CczqYCmBvZgG0L6OYbArg
	FwYs9Xgwd7EC2u8XIL6DaR0bUiNCb0yCu51EGxYA89K7dJ6VRfJQ98wCmhu1wxHfB3a82t8K601
	Ab8c8BNeUaxR1PNzEaidxgZOA+uK4wJph73154bGr+MLGFg7ek0ph4bSi
X-Received: by 2002:a05:6102:5094:b0:7c3:2f13:d905 with SMTP id ada2fe7eead31-7db8dcdaaaamr3199423137.3.1797263294965;
        Mon, 14 Dec 2026 07:48:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91b47281sm1404575137.11.2026.12.14.07.48.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:48:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Mon, 14 Dec 2026 10:48:03 -0500
Message-ID: <20261214154804.910407-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214154804.910407-1-luiz.dentz@gmail.com>
References: <20261214154804.910407-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

When a BIS of a synchronized BIG is accepted, iso_conn_ready() copies the
QoS of the listening socket over the one of the hci_conn, discarding the
receive parameters set from the LE BIG Sync Established event. The socket
then reports the SDU the listener was configured with, or 0, rather than
the Max_PDU of the BIS, e.g. 0 instead of 120 for a 48_4_2 broadcast, so
userspace sizes its reads wrongly.

Keep the receive QoS of the BIS once synchronized to the BIG.

Fixes: 0a766a0affb5 ("Bluetooth: ISO: Fix getpeername not returning sockaddr_iso_bc fields")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/iso.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1ce321c9afa7 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2605,7 +2605,16 @@ static void iso_conn_ready(struct iso_conn *conn)
 		}
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
+			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
+
+			/* Keep the parameters of the BIS reported by the
+			 * controller once synchronized to the BIG.
+			 */
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+				iso_pi(sk)->qos.bcast.in = in;
+
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
 			iso_pi(sk)->bc_num_bis = iso_pi(parent)->bc_num_bis;
-- 
2.56.1

