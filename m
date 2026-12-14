Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277253;
	b=y3CgDlQZNcW9XLxk6pAnv+kefEviiZEyzz1WV/YWZH6D+ePlDv/qIDeeaXrP1KilHbVC
	 +P4XZECuHxdiK2+1YjICG0Ohi3dn79N9pkgCdyo1E71jiP7tp25H702ZtkSne7cs2K5rx
	 xSZvW+YUv3uHBt25wA/1duJM4DZ9qIIFglvZV2R0X0pY73OhF1GREPYNsl1E0NlJTRJjJ
	 H3UacNbt7f64dsU5SyLbM7jIIRVTKygaWlN6i+6GrY9/ObzvsNYlY3VNfphckhnM3RkjC
	 ZbCAHuTyO2I0y+ZYksZnAdpAVfRa2GgeWA8DIuqqF0yAF9D2YB5SfXgtK53LgvlVzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=h85EWDJGiwBMspFLDLpr0u4kxC77BWo2zXxlT5rHknUeCftHXbe2BEDsMO9WVo2HiPFd
	 HRD0kSQWmFT23VAc6ebEN0B/cAl7oCp3jwC9xRSEEMNj6nZzGRQ0Unt0RAQKUKpI4JGZW
	 kINdGQrS+6WKGOC65Fjg1N9PlnUg5uiVfeqlfZWlo99I1l33ILGGNd+oXpxstFege3MWq
	 KcmYGUtqBNfaPbusi2zNhZbDLqntWaQzA+4BpsfloOc3GHHr0GtGuQwEZ1AaEulwYz828
	 2cG83wffYMENxUMjdJlwV4PgPsD+T1tqItfF/vFCdDF1UZ3G4EIFmr8R/1FUj/o16Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0lkcta2;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8DF606A332
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8DF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0lkcta2
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc81984fceso1218781137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277252; x=1797882052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=A0lkcta2tVyQaJL7BguIyV8xOBFXK/r9CU29rbSOqDbFgFmRCR3zKrpuYuQOHWC59F
         buEkfbFsA/DLT8myr7swCHwebNB56NGiBBSRuC7ODOsZ1eCefmQ1hQcgZB3QscCIQRo+
         o9nbL+R4cwotVKD/oVn3vlrec/4tzZ6USq05mkpY/BG+NnvnHXZsdJJewY1OEOqLOZTh
         oBrnB6SlaEL/R8VdiCvsDJTPzKNgfgGc2kfDdG/QdrPmPY2heopM3FwRHRpFqW4dTX+h
         SIHq8y5rDBAUvKWH+yc0vv6L6DeKSyIA0MLoreq0edSgb/aqI6sjd106gTy+IN3A5ThX
         Nwng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277252; x=1797882052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=g26xmP287Zr/wTnx3pILbYGEi2n4y3Qq9A00GLW+aRUeEYX1IfTLdhMeZzVOaH5fd8
         4Vnwzx9LZ2DQbkFj67NfuNFApOjaae5natqLYlUVYm+bpUtyPlSfvEgnKvbbgYGzaJg1
         colYI3bN5O6G6cmd+GRuKcIdS7Fiovj0lh4eFJoi0IJCDuvcVMPH1f+xLetU+8ptH9+D
         XGPBmYC5oqzwJa3cuVva9oqJYYaYEIqfdVsl/oI8IHpe027AtJXRr7PlUt5WBAbTwlrN
         z8q5iuOH0HSk44R9Ulb6mwEdU1TVS2RasAf2TK8KAICCSVc+EV6IGJAXNkP3EpqKaSVF
         iyuw==
X-Gm-Message-State: AB4q+uHDt7Zej2x5LzqlOxE6ThzHttbN0KoSlCbLF6iPZsVYFt6Hx1TQ
	wYEXiCmZlmffYrnOOO9XklU5+qo52deuO/VqnkDvh3rlyQPAXqccONKc1NIG42/f
X-Gm-Gg: AZFdTZf6RD2T8lS/+ucANiTreAekjVF425QzVYR32OspVt2Zx4k4lAKMcq6w9iXVDDA
	HFpJDXHqBCZOprNS1DKHhqoLXl0m2hS6PPLR+VM3VlR1GTgg+Enx+l/p/cGUHSGyoBPz+g3PP3i
	NYLl+j1t33Xj3MKOuXG4JOHvSaTi+cSEeftLjFeYD0Z4b67sdmO3iP7eJR/DoEnU1MXM0CZf9mE
	JmaKD9Uo1A4YYq46yWmEICKkFVMJbu3wXMuycfIFLhedGzsJ6ignRVlTxxWecBPDZbqR2fjIjTt
	VvKu0glColYYD8WA6TA5Rq7y7g+m1PRn2eveGgXtYXlP9ehR7soeUUf7IHuKTacTjpoYwVhXjTL
	KtRjGNTTqxmV1qhXK1xILInIiaIwYQJfCgk4Q3sJFKPbTL73/lkLZsl0RMY8IhPQa1DBVnc6Jl0
	0LEMvS9o0sd8c4ywE8U+H/goCENrvovJ/xLP7HqW6DNY8wSuvm/6WsW/JdThWPxQ2xUkLC6J8mM
	pA7s5Ah4uY81SU9uPXa0vBGAcdd4/UUpBJXenlICG2sj6WenJc+ifTRsJi20PPDWHtRvjuzfDLO
	2CXAP6uD9dTv1QLOPrutI56hlvfVq9RNSIdxlv6PG9uoWZ5NroI99Ygh5SaeIoKgzCeV5HdDWlW
	gfL13T4VZr7hi5eVCSGNgqZ1VWjPe72ZXNPN+93A+TZAeuncvXj0WCb0=
X-Received: by 2002:a05:6102:5cc2:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7db8e197f28mr3377551137.37.1797277251624;
        Mon, 14 Dec 2026 11:40:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d8112sm2408098241.10.2026.12.14.11.40.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v15 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Mon, 14 Dec 2026 14:40:38 -0500
Message-ID: <20261214194039.1187754-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214194039.1187754-1-luiz.dentz@gmail.com>
References: <20261214194039.1187754-1-luiz.dentz@gmail.com>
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

