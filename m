Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005788;
	b=hOsEhb5RZX6WkjgGiQ35CeqWg9NcRUTUjZANObKXMb+km+Ke2s0OILNJ4hNGpDCzfHDJ
	 8n6/S5EHX8ztRQe6w1w6VVntfoTzZ9DmYkSU/TwodIbI9KeOpsF4cJOaWNuyY/+23WVHS
	 vIvVJXGq/KQV07cEQlXg+fue3uRZbjQYdYgTLz6JpTbtmhpJJHznGoMgMgMcs91x7ENRR
	 jvGp9ilI/n/GqHQVghyskQjbTrEmTuJcFkcH+ZfxVtdNpdfLdwH0eVFck+DQy20NYtDZq
	 6yOLCZ+kwGmWylbIWH6mH5BHUmjGfBQJzEUeffnkLyUJGilCD17JpsKxXRE/8aosckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=NQgYdj7DG8P9OxeHyW10756FpYHitC+tRiw8s0oFue7BDuq7cHAOnLWQloq2e0CVxauF
	 3YG9Kpx4gu3nshsasgbPccIDyOWW9S3TtLvIE6X1cP9TnMdZAdZ/fr4CRVMoo1ckrJm4Q
	 2T4lNxRxicGdAsvbacY0zy5Ki5yBi25CnS1fGCX509RSIy98jPpOpmYgGM5ppLp0Om5Ec
	 9UwYq5uon27FRjevvx8lvBdPHVr7LKJyKW4qCgbwnhZ5iH6B29RCIrxJmjxQ1ZHCDWPht
	 8CfhGfZV/ActwX1yOeLeFJayrDyhNjNz+YkEfq+aK5/CK2YuG3iKrsiBlknJix6cAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckRH3ig8;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A203606A334
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A203606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckRH3ig8
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso674769241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005786; x=1797610586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=ckRH3ig84er+A8oIhKiIS2Lp4rCp9wgnhnAHmzBuMghsAC9XodRiHQAsbwERD2tcPO
         PiTQN5X8XOh6Jr8dC6ApNs1Yk7WzTZwIiMvYq1Llvr+5aduhrpHze1aowzu78fNs+wxX
         kyZLxGO81bSR3lT7THt2lzU/58u93WboMVdhpM6yC27ZOI3YYVYK/YeHNax/CLJkV2HX
         irXJu9ch+3OY3nO8ChU7qJrxAmifL1OEZVBbppGNfyuUKp2q15bbHrXQFKn6kcfqBB28
         UGBR9nbsfKMFZ6mrNrrTwTru05AbT3UeGpiCO4d1Wj/zeH1SxPUjsStCq7mxRY32yJ7H
         nI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005786; x=1797610586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=SvDAsdXg6PA2pbTH2pfNoHd3zMVXgeCBi1dmoW2K+gIW65KBDwR5ZjndlYLc7r9ypO
         qUkiQ5TC8Vj1TcAv7IwRA8zrcfpKl4+SiJ++fi1vkXbyzlTlIiNtdo9Kwvnr+u/y2sao
         xNB8IMQXUS8H7HTvtuvPtov+4G4ETkXiu0V2kiUSiikJtIdmxmYa8rfn6xdlzpEu2iS7
         t4EyP1M3Fywk2Ids7Gb2cxHyuL2zN8Kvg9rMOJUUAJZZTqHcXUPRUQadGg5J6PcNdk+o
         aeiV66dgV9HiB3CbUiol5by7Ic7skO4C6JAHV+oU5+qvrKcd+J1YOf+Oly2j21KDH7eD
         cUuA==
X-Gm-Message-State: AB4q+uFwlIGjfNuWfzkFC6AnJb5UoGBB6mujBBpDYJN09vcrjpRj5alm
	DdsY3tTno7YuyXd++iXr5VwzMvZJdhsW7ChCgmFdMd0W9MtTDzQLTRXxoMGGkSa4
X-Gm-Gg: AZFdTZe0vX5DKIJ2SikZxkghFOYaWgWJlMhYYQU7TRV1DH3AZn+PATQBJ6BwHEG2cik
	jJLa2l2FBjTeJnebhN5eUc3VfwfuKVrw9PrFfidYcfqAi2KEoFYyzEPjyRjGGdef8eVwIq3ljyk
	ScD/1KbQoGiMHRfUBHN/SyhAPrFmiwEMY6dENodlRDyXxloUTVT7vawWWOyOfGxKGQ7fGkHbavK
	DrrekWO6xHKGEyXTGP2cmNhmbVnw6rmEQSC8+BY+149tU/TiWfWxVm4Gy+SzwFO57fLM4UniPYH
	Rnvb2PLSlsFFbBySzm9+P6h3fQafEeJolkKJLDs+tB0f5hokiOrElETvyrUYbZgZKWaW5NSwAwc
	qdCx1wPWl5y32KuzuEo5CEs+OQgc/U4104BIUM/BboP+UTnE3PHkWSu0Nj2YJ83t9AN5Op+WwO5
	jcu1PVV1r++uQIyCi5bxShRIF8RRKDYhwBXBVRe8cZCdE7pTd8w9kegAfqIjfM9BTGWk/S/WiZ/
	4LrJO8YihBmFWN77DP/qXkLUiyIHNI65tUDiqVZP6JgzjtV2FrgdQNPVkQ0gUpX57a570Fyk4nb
	Bf88M4BmQNXNtF8yb2dUBm92pedmtUrJSKHtCa9ElPnQcqw6x9ymMNC5676NYdVgAhCiVqYSW8E
	GzxWKER996d/Y5VaE9meyKE1K94y/m/Fi1S2hgtoP680fX5CRifXonRc=
X-Received: by 2002:a05:6102:2921:b0:7d5:c1e0:2482 with SMTP id ada2fe7eead31-7db731716e7mr2616552137.11.1797005786605;
        Fri, 11 Dec 2026 08:16:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4f2f7sm1162267137.2.2026.12.11.08.16.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v7 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Fri, 11 Dec 2026 11:16:14 -0500
Message-ID: <20261211161615.4124096-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161615.4124096-1-luiz.dentz@gmail.com>
References: <20261211161615.4124096-1-luiz.dentz@gmail.com>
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

