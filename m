Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673268;
	b=JgHBgBp/yrkDvoNk2W46zU9mctA4vXo53MDOribVuBm1GW59+X1b2g1JallbEuY34c1a
	 E/SpYuLzzRSDKrvfWI3vJnlE3G7D5KX5Y7rMTg1NRgv7yB6w7e8CkKgQ0jWWfsl7opQGZ
	 50QpwabMCtHYv6x2f0zovUnUsg/ZJHH5Fkq0M8k2bY46wPbLHz38RSW+Y0Z//bd8pgR2x
	 qHDgPfymkIaSoHbVoQ26k9r+omckIBN/w38/1GHCSUWqPIF0L0UqA4FaTCQDxa5gA3F4P
	 e4S1o3TXTOjt0vIN1q5ztP+h10ltU2s/EeNkL5o13o+9PknEo2NHsvkokQAXDo+U7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/ptgaHsyuRDEFpZ4PfWnBnGrFzr/dwbOW5DtqJicd/g=;
	b=pTN/o9cKSV2ssw9K7HFC5MFdhQS5whG/le1cLR1Cl++jRgbKi6skci4wk6u3h7omo8jY
	 ku9U66mMLqxm+DpOJcBGbtXfstJe/nV94mNb6ohJ7NmLPfCFdZ5kS7lL5ertbiYt1oo76
	 xbd80E+fujwF1QIJnP8xXr0qZtPHPVVFw7MXM6Sx5l0tnICdzm1BpLFq/8GvBY8BI0Urd
	 fnHVVpkDvLqFezx3Wj4baoAhwAptuuAKzgCBB2VKzFzyRa0PmcVUX8UAEN/D+Ld66AWer
	 Du2XcAD8Mr0etdGcTKm6v+3WNxGV6h5W63uDou4SzWADJwW3dRpVqUdAMt5HrCDdo3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2IkFEeg;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131F8606A32F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 19:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2IkFEeg
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so412172e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 11:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673267; x=1797278067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ptgaHsyuRDEFpZ4PfWnBnGrFzr/dwbOW5DtqJicd/g=;
        b=t2IkFEegoeWc85MhkvCHjP/DYRKralzHj8jGAwOKbA/tFxZMjCCT8cobIJsDOk+r2n
         f0dbbYjwOsD1jXOMi47Es6zBAM1sez5kVyhmI4xjwZuz9epCznZzgGPh3tS7v3EUGMXV
         ZBZfSQebMvo+/4UMi2t+KC4RH6WS5eoYqvjREix4Lv0rS0j7O/b+BvHnLGnANAB9TRL6
         W0/VgU3w3nBuAQzDpibFQNtbq3BqAyvy7Zmt+Ap89e6kczH+XY44htLcrLaCuwmyL05D
         OVlUi0MmI+5v/AxPtegL8K6mmz5x5hoKuNsb2EPXv3iY4+OJC9ZD4NPbong/tAkLyqzm
         NMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673267; x=1797278067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ptgaHsyuRDEFpZ4PfWnBnGrFzr/dwbOW5DtqJicd/g=;
        b=QzjcyatNFCBdbh1gL3pXgDL0jtvbBqyaNpF1iQzXtngzSU9b+qEccu0AqA5BzJ5+82
         84c/6yraH2h1bs+WpW3H6UYNYPP0oxXOo5CgkrbsJXceHIPAEq7ETbKA5ZWDAunAapLb
         XERKkagcoTC7flRKhsjRn71Zcu+vowtcOgbZ2fUo/scwtdLdYCDc65bX1WaLLZyDW99p
         nWyHiAt9+jWbOl5kobItFEcqAtbW5PI8TNDMVNh2Jh7frGhqTDjMXZmAxLzHyzZw5+OF
         2+36JamxqI7O3X+Rix9jBz8uAXH408nUuJxSV0+vaXG+SZsjeNUOVjQJWf1jk0cs8DFW
         e7mg==
X-Gm-Message-State: AB4q+uFyTDzL99SLOQozubCIcSN5+QSbv07ablBc6jqWkawrlHLQxne2
	u2nL0klQp65bqndW2srV5R92dBA3RH/tm8FYUGD+hw4O2vxhvYfur/LOQAaNSbbeYzo=
X-Gm-Gg: AZFdTZcH/yLQwmKTGr8JW0DJGcOWTSW6R+4JVzHFneJlczAzbonZM+s7toyGHJzpmTb
	+JoqAcAUPdjg0h3O78XeIv+adlBzPPx4st6G9nv9of4T9Fj951f/rvIzC7p/GBc2z2bTxcDE+nu
	A96xGljcB4DEENeeIrJv7a+VIeZMGzcYCcttuXADVKzpRMbibn5slivut6lsdkZBRaGS7+aSHrQ
	5oem5hn6u2pALeUJSIgEVzRBZPMFL1BtSFbETbjTohJngZFJKOIG+6muiElB2ugYrYtq6+YhurD
	/RtOAkvQRgRztoMtrJemSRmaMFK/nS99y9SdJZ3b8Ns3lPbcqSTSsKUccVxDzNN/9zAZLxROsJ0
	Of+kIJH5M2zZVN2fjfLahVRRZ+/AO8NDU5Am4Upysi4+/+zU45DpFEZahLIpZxNatFx8DAqg6jX
	8FkPFhCpIgiV1XKV8Mv94gkdoeNAZQROZH9OaZMUVUqp98vOa9UpJM53LhR6j98Val9LCbhAXII
	gUGUfr0rihKFpKwTxDVne6WgCSfgDjnx0wSScoiYOvAQy6knJhSmIx37zO+ocjiJyErOCgwZZoG
	A/9Cc7wEIqL7ZxqNQNPE3M/zcp0YZ+EksQtlk2BvDkhJiJV3tjmqKmLvOpAFTHHik77nBpmb668
	i4eQ1+naa/r7d+nkTILsZe1ye0x+Yn3aVETKHC5tW0vRSaSwmPlxz+t8=
X-Received: by 2002:a05:6122:218a:b0:5ec:d751:a18e with SMTP id 71dfb90a1353d-5f01d0e0e90mr10279419e0c.19.1796673266957;
        Mon, 07 Dec 2026 11:54:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03fbbaf79sm1352057e0c.7.2026.12.07.11.54.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/5] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
Date: Mon,  7 Dec 2026 14:54:13 -0500
Message-ID: <20261207195417.2245741-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Enable the Intel PCIe driver so the kernel CI build tests, including
CheckKernelLLVM with context analysis, cover drivers/bluetooth/btintel_pcie.c.
---
 doc/ci.config | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/ci.config b/doc/ci.config
index 99d59c5d35e2..8bdb216ece34 100644
--- a/doc/ci.config
+++ b/doc/ci.config
@@ -114,6 +114,8 @@ CONFIG_BT_QCOMSMD=y
 
 CONFIG_BT_VIRTIO=y
 
+CONFIG_BT_INTEL_PCIE=y
+
 CONFIG_CRYPTO_AES=y
 CONFIG_CRYPTO_CMAC=y
 CONFIG_CRYPTO_USER_API=y
-- 
2.56.1

