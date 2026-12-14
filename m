Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275273;
	b=ioRde7nDSwNYVvUcuoEOd+MHD5bjeOKqL2PLkrBTg/lEgRLqfNX6G7XW0Q0FNSAQufSt
	 ipa++OJ2zkp0ohKJW/OltRyNCpwgb8jivcsAqar+jmYQvQbrcAtePvX6KbqNoZI56vTXZ
	 i9Ru/R6/H9N4q2OJnTtQuF+U1s8A/mvb8NGO9YXFQU8mNPbm2LJcKqS0oF99gek/8ICq0
	 tY7+M5qYMOxPhj68MTsSmqppM0UwBImnJISb/if5kBGeTfbj2CxsI+fS0QG31TyqvzYdf
	 BBMpP4/dtqrOKwYOv8SUDs/3jmYYOIemMuPmw8fayxrZaoC2s2AdHLOi8qnn7XFGiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
	b=Pk/PlTcqxiQhVbIsW2vpXwwO9THBI03c55YORdgx2EXRT0M0TUO6/Pv5K1QrnQkG3PaG
	 oWd43EpanrEXmN9deEtw40hJxg/tIIJcyUm0xgrKCa2AUexMGoTKLBPgcX5ah60kA25+Q
	 LrDczra74a9aB1lA0mppv3BgyM5nr+35e1AiecUaXKkD10YD/hZhu1imeUWRFZavU5fNx
	 QpROHGgMdD4z0HIKnr2Ga2jXeot/2n5eOPMSSKQfQ9OgATS3P7Hc7g6IYIm5wheuseilo
	 szvEBuVcU2UiK1c7brWbDNe5+yZu2dG/23LV3I8rZW8+Mw4cx2EP7MuCClShvDUbDxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+NQHBJD;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E59606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E59606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+NQHBJD
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db17787a16so923374137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275272; x=1797880072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=Q+NQHBJDmk5x513K5tj6sCC3uwkfr8VM4lavKJ6oR3ez4GX6dUOVcINBC1zGilxag+
         jZ/W7Uym2aYRNDYMblFnRgPpUA23mi10EdDzRoyKljjO9qrRJZRRVgpAomyrObTj5Uul
         9fiqGk5nk4hm8/6N9uyYK+XBGNhK0ZCliUtVVNWjsX7SRPcgrA41QGxPqdEUBItiASbE
         GURW1ZDyxsVJa91Pv3Ozq12jzKjK4ApbYaemRopG/aU2Hn+QImpIkrgLUn9tFCxhJBYL
         rmjL0LuGL3ik6G/UI7VYS/dA7Is5dFIqkX9Ecb7tAHoi9lCV/20BI9TnUo1nTmzDSThv
         nBeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275272; x=1797880072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9flXpxq7VWtSHN7wxF8Z4ZF7HDwKl+s7BqLk9Opq4=;
        b=sKHbnjQBIZR1p1GIhUfca6IRYW2cC5ffGLGupiTmyafKz9SbDXtJAeSKbUgFFB1ZIj
         gnPKe7iJ1ACKCd+btjO3ZJgmygFLRmU1rTE7/XY6YaX2u5shwVNHiVy3OePqwC1e72VS
         yBLMVkTxtctpP51C2Gl7HUw+UD7RkQbbA4R+k5BrL8JuC61CVpX0AHgYsk+AKif0IVXJ
         kNsD8XgTPH29bj+BqoG/RGI9mOfX5/19mIFoLz+Hjya+lDBkbRYJPhC14VeOBo51Ka/x
         L+Y7y3gGANdrI5tk1NcRUwjhJcJAU+UEPIehIes70abZ1qbRN1Y+HxiZfz0Fp1ncz92r
         UHQg==
X-Gm-Message-State: AB4q+uFiMKk4OtTMifKD8Mz2I6M4a879j+Stu3+icECoeCBGSAvCwpcz
	tyd1FIs/7H5Na2lQxI/Q8HrBc29dT1QGNyAwRcOKt1jOLiv4GAZh+cRHyTYxIRDG
X-Gm-Gg: AZFdTZcaCAtOqBOVVyoZNGwlaExkObvXdfT2hpfmj4A/Hl1RNr38LVkzLVAdREt3EH2
	dUZ2Sq2G3pegedDbzB6pEY3XvomVZbUgs1oDBvbv7pydHqi/nC+UW2ZtXB690d51Pq1AGGiKhWO
	vUIeBnEj8gVXSpT+uPquOnBOVLySInHicDTkb3fGlIeuV55gp8mUC0Uz+HT7d0BBzCts88jek21
	HgMhetcYSp6YsD/O/QyvzP4spKxNFbi/IgdJxyjSFgFPO6zxZUl6827Htg/PF9rtzRqyn4kRPbd
	O06nV/GVsHbebBlAn1FyuBm0jGZCWsoOuPQDzSGd51D8sVusrrLIO6Luy8iRpDT495BgJR/Y4ep
	pvseSn/wBB2FPY2qeqhIKIEEWAbw/3voUX985Z0zl3XF88IZEBqiLprkExcXqBAS0nyH9SaYQ4M
	eaiqv6FJJXJaMEZ8dZW9BTl4sWMZqDms1QlNXIT/4oqzCkRjUM9Po0t7jE1qhyrItJnLPADSXZ4
	3wkVUN1r+TD/C8zOn5QlkQdiusYK+zHpp3zYMPRQaYeS7d2XYy4R+89VYdB2EGaKCB/RgnMMNqR
	cgw9cnSEuRw529lw0ohrRIyVrkNWG1tv25k0X1eqnHNU2CsEkat1AQSzA81XSGQVM1IdgOazMbL
	1q327FFlAtIhhWL14uN5KibeFHCSjPWH5wJPFzhdATXWUMa6VJauVycHt
X-Received: by 2002:a05:6102:390b:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7db8dc4b107mr3101919137.5.1797275271492;
        Mon, 14 Dec 2026 11:07:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1477a5fbesm2260597241.1.2026.12.14.11.07.50
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:07:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v14 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Mon, 14 Dec 2026 14:07:39 -0500
Message-ID: <20261214190740.1155224-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214190740.1155224-1-luiz.dentz@gmail.com>
References: <20261214190740.1155224-1-luiz.dentz@gmail.com>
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

