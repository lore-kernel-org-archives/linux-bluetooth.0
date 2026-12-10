Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931086;
	b=nM8l2sSoJ/9VM6Z95II4nH1rTawl3i0Jc4S6vsfkdcL0C5nLhQKB0xugqFr8i2NZ6mw1
	 b9b8832s6DbOtMopqkH4cT1tPSWJdzBJjFnZjFDv57xBHguAb4SXfk1Wd1SdF6xyi1bVO
	 hhBM1Cdo3X1fNvwWxtBAQURI8NhQXvWbJfJckMhx5dfjGKD4SxTWYMk5mYPx/wVYnMJVC
	 Dy1xUW/4BXko6Oq+w55HRX8hHRhGQ/zPTGwe9U6HgvRnX3vrLSpavPK8dNjvUw41Fq68d
	 xW2X+PzWNfyAnaK9bygZg82wnEWzDnrgY/RhZsVGR+U1buXsB7KEdPhXwvEPc+QyVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=yeMb0SUEu9ckcSEE7G+DLxQJz9ftlVsYnbyyT3lf+45MIdD7UVK479HDoPt/j8g+3H/o
	 ubduMzu9p5RNiKGX5/UFN0zjCHvyN4+iOOcYjNhusB0NyfXRgL5aP9nrcLbpwIk8G/VUv
	 OVSrKaB36FE0Grge/PyCtPMzWhnyPp8WH574OOKws6W8D0dd6zXvxk5fsd7xwaoyv+rKY
	 rbvELqhyxX0XHbLykeSZpA+QQ4PBTYu8iAh4WMcALSHYIDKEsh9zWGN+fUr/KW5QCBhgW
	 EzDxT6D1a68lRvn70CVo5SzEcyY3sclKY4TLOjBZKIYK5G4Z3r90D2HOInZpYuZtIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug+c6Z4V;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E41606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E41606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug+c6Z4V
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f0339ec561so51070e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931085; x=1797535885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=Ug+c6Z4V3GqhRnrRCiV04It7Ru6p9saMQT+gfH2y4JAv+x5n6R3AgJzIolTBJlJyB5
         aCM4hRqVBgWnpuYiXHFdkl/GrfOhMK0aolew/VVC6XRP2ojqyn0ViEWRc/zHC1R/nf23
         YSM+wULalDXwuFx5AlaHAvx24TjcMNpen/722pZYkWkxz8CgmV6Hu8nUGeTgALuHU9iY
         2gziqOVgO/rZ22rBapTAnv3+Py6eNuZP1h8HhmuRbwDJTEMqG/nKMnpyOexdbo3+Bvrx
         +Psf7EUchPEMVyiPk1aPjUy/v8DRUQkPjI7fgAbAubF73xtR4jb2q4J+kbsQY+/Vex1L
         VKrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931085; x=1797535885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=mWhUGxieVzIRQCugBYLmiMKob306jdJNUBl6JURct9EzFB0O5nLcm61/vN30mNnKfV
         mG+M6wWCCV2KTmqJRSSTRWLx4liXL9zIBwbWqA5mhmuoE/52loJOWVBA+cDArDx/eutC
         8jB2w9+u6QTJQfHimWtBxZZxxCiC1QsmpTx9ZNu/DPCHPBhP9SIkSmDltgjBay3IIqOY
         sA+sXt7BebwVXpCRatRRwFlZhQYPE6MB+/ulNmGAevXQNVapLNrK1GhG2Hb/MBbGep2q
         Or628EW1O2W+xf0wNLb9NGSCdmsZSuewdT5hSMTDM9L/592ZbnNzQVnhEAUQfwI1eVyW
         vnGA==
X-Gm-Message-State: AB4q+uG346/kIFJpCrmBJKpRoUNnQWQ6gDYE24/f9RbZD92Z7BU6EBuF
	shKy8RYitr/PTB4QblZ2f+hloQZOqy3dpzLDoxl4xzcRZ912ck7kj3vXDaI337hH
X-Gm-Gg: AZFdTZcwZBRwcDn7snAR/qiWDQQkMi10TTf6avQz8u3NJEoZ2KG9HLPhYQYeKUK5jFj
	ooGDE/Ze1LypZnz0uktEWCRIx1gygv9RgVnZ+vkCmTxDhRqo2ivM2vMwSrkg7Td0ClhUfJDPUqV
	b3m6fAN5+Fe5xTs+rmfnBoxJ2VmItUc0EOqMnGM0CWfA0bX3w9eTXIKEdkB5D26vqq9eJwTUfNn
	2sEn3EwHoZtH9O0ISgUwwfQRxVcrZubqxFQ4QYfskcnteL6qzgZ4HFcg8a+7TSzJAa7Vt24JlNk
	NMfhWbsZjcT4kunWgbwaXZoUOoxbDY8x72xINJ74tgwR7QUHk0899dZjym1uWBTGxgCB2b8NYPW
	DLADtZrR9hNrl/mO4LePDdT+2H7zlnuJXJV4GT4E2stK/Gm1xy/CeFyksI0elQyn0E6i8oZbUgb
	ntYZel5ZNC2SH+MhUKElkffdXLdOA1t3Q/OPosma/qwpClzgwTlPHmuWccNGAS6spOn6Ew5UfX2
	1vM4ufPlRI5bxTWqd40e5tx2xOeGfw+7GydWmF9OZfCAjOWGmBfY4jq0K1V73TqlvaoiDeYfPrC
	kee3E18YizN7o1xDFMpsGrPSTvQ7GcICIpVDp3pAJ9A5qbXrhwLQLwUW0nFSesWr4vcpFjJOYrg
	VNaXaVCI9cjfvjYK2Hxs3DG3S1FWzfmgzJfY0qjZTZd5dfRFW7jnIUH0=
X-Received: by 2002:a05:6122:553:b0:5ea:e196:272b with SMTP id 71dfb90a1353d-5f0676cf703mr380060e0c.19.1796931084924;
        Thu, 10 Dec 2026 11:31:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a95a38sm125786e0c.11.2026.12.10.11.31.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:31:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Thu, 10 Dec 2026 14:31:15 -0500
Message-ID: <20261210193116.3763378-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193116.3763378-1-luiz.dentz@gmail.com>
References: <20261210193116.3763378-1-luiz.dentz@gmail.com>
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

