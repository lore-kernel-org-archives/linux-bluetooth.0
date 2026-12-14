Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260787;
	b=qG43Y7Mzg9+j6EBlK8j7W+mt0Jm/DxtdB/F++i8uqSKV/ynKl0S+OUIEsYzzBJVnpRgD
	 w3P9YD7LmU8O9vi/60Xwqk2hfKVcU1tJuBTysyzIeCMyFhk2CRWtV5jV5u5UCRHRI1o0S
	 Yx13WHjnpfZn5XQj5BeVOpN6Cl1pDjRQ7D5+RrjbRcCGO2HnXDCZQKsT0mp7yDRAPmg2n
	 KNNUTpUd8rgrPC0VyFNqqwcPVpi/cAzMFAhUBzBtaECEIkNq8vdqFphcvcM26odZvXyNT
	 +K39h0koMUdSlJ7x5vOWWiTdXCe4nMbRL6/xhKt/mW7PrP46pVz4p9PI/lgWQRT3e7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=QOdxhIxwxvubHylnyaTT7yw8aCOr8VM62EkYXeotCrfqwu+5npARytftbEdc7VF193TL
	 uYVgJvS55NOgFmCZr1z5wnfiqCIPieT33vUGcfCxx865XXpy/gjWpct1jTutOtWw2gkc9
	 KWrMOzYG6qB3HFMKHB4RSopZnH7O3XhW/BTRmHswiU0EH5/H73o5qpWjep/T2f9x+X5gD
	 v11slYiDXtqbWlo2qzc4p4yz32JHfpxWkYR27OEgJ+S9muPKihmjF8PiG8IwfoSwerONz
	 QIiIKpvTx+UTZ+CWAM2TvgvzNS7L45ZL88uEGT3/MU2M3thPA3x1NixMb3IAjESgRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/rHzAjT";
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FFE606A329
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FFE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/rHzAjT
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so2085364241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260786; x=1797865586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=M/rHzAjTsz/6d+ncI//mxKcXzEDtrUihFufebYkof/wMGc2h3O8NBOcdQOsQwRYCpV
         8od7j4JToiWHZVnpzDFKq6bgR/mZH1FE64uuT46JhsoR5w0puym/S4F/K6DhcZOEB4ss
         oyWNr8/nA9hYQEpUFGEQkFxzZhtUAQdQphY5nvV075OjcjX/4HWH/Xb/rLIoGn0+Vy3m
         DP3Nw0JuC0eejm0FcBSVWYWYgZVxyX1wZTq1PAtBWIs7sBviJwqvNorwSpX1NiEdlVq5
         dilptz8Q1UGX20SYvb70iSn9VkJ7K17aPRoMz7no1bmW0Xbz3whurYncyOOdnPQ0rndP
         VJUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260786; x=1797865586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=VwtEENQHbnzdr1b5Q9ddv9i8Ac+RjLeFGCfthHxMdENpxD6tr8Z1wSVNO7Vwf4lyLv
         YdHx30iYVPTaIhLPLR6vPYFp+QOrXs9XPCPE0/JR0UgU3R3B+4ToZc8xbnfUKY4p53kV
         ldrPAqDxELXo/dn17z0t/beorHWWudEXg21lB1fsnxnvr7wktjFY+ruTNVTLjbIfqhhJ
         zM6yOgh8IKx1dLnWVaEoFVDX4mLKOX+SnzvjAyaZUjpwsSsXkNw1Fa5NKSUrkmJMQ81G
         FZqPAxZhLpU3pN23NnD0EPZuVMK3fMVQ+LbQZJ9qi8vNozQOLr/bwL3si/lof9/0H4xg
         1++Q==
X-Gm-Message-State: AB4q+uEJIxIYKoNbS3Ho0A1JIGwFS8E1fVHzvaKNepi04UeD9nCeKNIE
	HgZOtqPsBhZoY0e48vxoo3JqNckVQprL9oThQGbK6YlF0HfjUxQPo1xyL2MZgMVa
X-Gm-Gg: AZFdTZdXwBE8r9cUFJ+ZRVHH6y5pu1PO/oQn0TPEHHrTUfXwy0W/lbIGCqHmz2NkT+6
	pdiT9/MQVz4EfVjuaNqbzlxtwq7Jj2fIRNZQwyDuuRvmySF/JN+Af9U+rT9fvDw9hPSGxO+3YlK
	U+YPES7e6rz/v7RPiYAkdUBhEf7D9/rgBf55Ma4/HW/SUO66ee1MlNbNB/8ocoD2wt1HXALyJgR
	q0r+hnoClSQLFgQkNKK/Y/VUjTZ8lanoefiHu9LrTTZe4/N65v8Qrt3KynbSshJw9Igtg4XezNg
	dSI8NZihSyvjrbHY5i17lNdmTB8eNVnTLBLgRqgX+3PvVEYeiCkkMTNNWubYOoZIhNkO7mTJGv1
	iXX7Yz4YoaMSuk/3ZpvPqLe0ROj4Bo+PT/37ZPF+3HhmC/lvz2T/xsDWeDhJwbA9xSp0TW2zRCn
	0HOFee4/kTi8Lg42o2TtDcS5S6f57kT6rwBSoiSzzG6q+qSNknDF3Ty4KFloSYz0kQedXm765JA
	yRibjNpCR/wqdWSyrBxTohMfjWeA4a6egMUwmERp5/qqxXipeDOt4+NzgWd538CdFCdJKokvlxs
	c2tMBaLuJBSLCU5hC5e/QBfqvx02YLOys62GukdjO2JQ6YzexVam/QX25UXhcjwEpD4BR9/P8ne
	FBs+U+W3cwnZ50JmsI2aQy5t8SeUCPvsOgZck3Cvr+V+l5loENiEisLA=
X-Received: by 2002:a05:6102:4485:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db8e14511bmr3804340137.16.1797260785939;
        Mon, 14 Dec 2026 07:06:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad1c20sm1363929137.6.2026.12.14.07.06.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Mon, 14 Dec 2026 10:06:17 -0500
Message-ID: <20261214150618.881285-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214150618.881285-1-luiz.dentz@gmail.com>
References: <20261214150618.881285-1-luiz.dentz@gmail.com>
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

