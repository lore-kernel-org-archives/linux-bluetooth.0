Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921416;
	b=azI9ar1hMm/ivBhsW5mhAba/2n2wjlcsoYkcCy0T4cDKnSAB+c+P2lm+GrAVTvlWjg6U
	 mpfds/XgbGpPcJQhtJOlcXJciWBkmSPi7UGLT9LY0epn9e24QTdWm2bW84F/Yw1TwuaZy
	 0goLGSrfqDCvfQDOjDiMHFv/LO7u6yLkwRiHJyLC1FidYIoeMldsh8eIRAsq79z441U/W
	 Au1ClphvBiD3t816QDyc0wDjI2XQYatocCzjRcBXu2uQRse/XvIcViO6tQIgmoQUguCNy
	 hXMNMAFR0hoWdiVYWyVqIzUaVIG+gbVVJVdYy2DeAtFE7HKuBsgUOerbf2JMYc+FxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=CV/eu6koL4pD8NykbUJJbFJ0ghM8jY4yx+xWKAT1sjVVYML+jnqH43s/+SHIvkxXR27q
	 cfI10AYZvSnJO03tDiBM1Dv42eCr3VXijJOm1aNgFehmame6eOjWVSvwdlsMBB6WTC18N
	 uPxhxqAfqRKU1l7M3xTUvQ5cNZqrR5+TB7Wia8HgCS18tlqM8uBixajD+izO4QnKJwcTK
	 pK3yq7BSJd6L7ZbzZpqw+LrTZqDiJbzIBuqbrV/0/0E8C5afWmPH9NWPlIsOqcs9J4+68
	 fQ1lE8F8wtTSOsQAc9P/+51cL1J56IiEMau82JpWlMrQIaYjGvJ5Gvgv4y7jgJCPWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VadBdUKg;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD53606A33C
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD53606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VadBdUKg
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f046d57d99so744771e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921415; x=1797526215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=VadBdUKgSwAAEgyV+LWYXzKFCx+nidLMNST5azAOMIr1E85REMOEA7cAR9uY5+lqXG
         Tt4MSfc8nDe1zR9j2PpZ122kMit81Hw9q5gTB9qKbqLm+c/IcoEopVN36+OaU4cgTqrM
         UYDCDFzq1gFIs8chwB3Rsl9BKspZBm+RDx/8FBd8vKZ5Tk2R+83317v20h0ZAGacU9JQ
         Dh7DR9uR5oMgmjt72HLydrPK5MCSb+FIqahzD+jSxEbF3aq27K3cL+CIiCMb5h6kBc3x
         g6bRF/Gr2XKTyJEh7CdTFzymc0k2Pw6g5Z7ZH6jALkgYx8N+BdEuCHLL4cdIbCVLjggD
         Jl8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921415; x=1797526215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=vP33CgEKeVWJYcfOxbv92KJytjHzwL5BQ0+xzQcBAsIRQCMWsM9Isyvmuom5OH5gb8
         42ygzwsnwq0gqMNhWe4MDSJ6lj+GldI3Xpw7zZ6BEb3q9asXvktPeRhQb9X4t+48gdWY
         7DTjS6HSFVOBaxLKG5FEQIYvq4pn8b5Kq7SJZl0ucMVLdrmYSa8VNyO6fLN3UIxtAgt4
         owAnJe+ipZtDteRRwGpivkGKzhu2qpMZDO0pkGgYFLVp6Lgrh0UdeDOphsjMQiC7DVbf
         Bg1s0IpKarBY9UZQrF5nMhZj4kUV8HnV7AbjZvCYG5q74CZhzv6NYzZFE1m81Xte4WXh
         uT0Q==
X-Gm-Message-State: AB4q+uGC5a76Emg1zoagecP4B3PEiVeiV3rtIoj6VcUtxNsi1gsa7fZl
	l2kcET7k3eZcNXjTKk+p9QExZEGJeQ5MVBYlZ44LCkH91dJiKljhxD+fDvnf3gDu
X-Gm-Gg: AZFdTZfTsbdpa2BESlufxUPSk17u/ZRMvti8p3TLkhomC697muh8MkNFF6t9v6Lg1EO
	x+Wxxi8JhADfH3E+lxHg/dfYLJXQhUwu4t/5xz9wSaEXfPtp3pSAWTKJS3dUGDinOtfy6aC+UJg
	GUBcIWWAmJ/OZf1EHFQH+8EhSeV+dglDY4Bw8xDm5ztUjD6/tYffYT7hajw367WU/s/r1j6HPlR
	lpMW9pLbf401sL+yNTY9YFaMsvJptdQS/Z6IFwnkoQrPdv5iqO7HvkjiN0uCGXOELa/erDcFfUZ
	xvAnkG9LugxLtgKJbXTQspwzDI018lNK32VddjKyN3dkwMxRmMpcI/4WH71b3uWje4WNeXwYB3V
	MZ3WQwAOykePIog+CnzEhMurSFAOVdhjZMnLbLHidiHOOhLZnELtnnYSVDenuhcX9QxFrPW5j9N
	d8sS+OI9lGxn9rXdToKKD/rtP4CFTUqFCLQo5ObjDP8G147k9W8gy5EmuTcPA9jEBQiKBUoytkE
	WD8KF3agAt7BlyEBwTfAKrqhUfwj6seU3v6oJ3bSEu2NhOQY6Zln+UIcXAgIwZ98vupncW2H/3R
	v9yXTBKJ1v5Yh4yEB5F1YEBh7gTGmrq5KOJH2hPQil7UR1S9KXjZ/SLI36XgYV9picyWu6VR+3y
	Jhqu+M3yxgvRLh5RhaIjeJbc5OHc/NwMGgIz+G60xGkAIOuqrj5933CY=
X-Received: by 2002:a05:6122:d1d:b0:5f0:5036:2fe8 with SMTP id 71dfb90a1353d-5f05326fe57mr3727460e0c.9.1796921415432;
        Thu, 10 Dec 2026 08:50:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05306e933sm2179761e0c.11.2026.12.10.08.50.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Thu, 10 Dec 2026 11:50:05 -0500
Message-ID: <20261210165006.3579332-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165006.3579332-1-luiz.dentz@gmail.com>
References: <20261210165006.3579332-1-luiz.dentz@gmail.com>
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

