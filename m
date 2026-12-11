Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005884;
	b=PqzmtmmMLjop9MsNw5V/d3Wxg9WwwW26KOTHcgAV/w934BVLnKdadgTszFRd6m/rhXM/
	 W/Jg1AD+aMsQaI+lswpzyfXjPoBJufUa/+yt4RajaUQqR0Dl2kV02VpNxhwXzcH+pKH48
	 nnVirUeh/rixlG9XB87Pk9mHmuw9atyFuhmA6kHl0jE/OO5xkc+EUTpk9LrxgOauN58Fm
	 FvUSnvQk9fnGII4ggq1yowuu8nGLhRJ+U4RtCVdyTB5ZYCPyInqMhhhTPHUiRLYEVT3DV
	 qvmFqFzzthmIykw8NPfy0V6uQoBUQJJ6NOeTy+EJe8W2MDP2QhG24cDHL3YYdzdgDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
	b=j+iZ9FbmUKyFdGph2ANcuLXgZtYlRntZ585GgFpak+M2c5h/g/nukRqvbsyor6FFudoy
	 CUJ6wTzVlgibvDrexke2GpjEA/ZSCkuw+j+PJkftipNEov17cC8WKaj2rr0kmhl7uQeA+
	 EqcQoDHwyxUARQk2hwUQo5rpR6ii6wCm/yZ2+AQT1OWxvGXmlE8ILbADKSlCdze/lhgGo
	 3MBl3tJLKYyWeKkt6+DKkiumJOB7qNrwoVaW9zoude+FxgjRIB3h4a412aVPiWS7e451q
	 O04LewqwJn7YZbtkQZam1jL96Mn7aqNUbfZGtF1DhssAuhebJNnpKtNurQc6Qo07ioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edIsgziP;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA74606A6AB
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA74606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edIsgziP
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso322830241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005883; x=1797610683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=edIsgziPFVGJBw66SPr+e+bFPh+0Gp+6KRDOI++KEBWlrxjdVhyLouZnn8J+ZlpYDU
         pXAXhVQ6iLBZBQPP09pyn6jYaIRIHpnEHtFCeRIceiwRUJNSm6MtGOg6zE3Qu+FvB/IZ
         5Ydkys8XhVDuSsEGf4czgcZ+Gp2UAzqN6JIKowfM+yR2T5Y2tlr2/JJRx1SCpCcPNgNs
         43tIPAcRkyVr60m2NibPVMx4JpFkuC2vZVyn2fNG4PfjvStF40jnak3g56SFYlj7tLmZ
         p3mI/okyAjtLRuubHO2r5JVA/XBQ8yj1/oeizZwf/eNgrYLI3/t8WkXYIBH8kEDGy28x
         HO1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005883; x=1797610683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+9tG44hZtjqTxWBQpUqvMBfd4/vhHSQlUeoGdCRVh3M=;
        b=AaGK9KqLkoZ3x+ukzP9EcKTv/SOSPBbs3zDkPs2cM1O3XqVtiQ8goQoZeOF8o4Ybkt
         0Adri2NB6xCfK2Jgs7IuAET4E3swuuVPUt42xHMpnKaZho+p+DpWkwjiAFSAkn/uqPoD
         H7hgMC79NJSKXjNGCtpIJb/R0wFWJr1zW/bbdLl7apxCGMmWRPWNC/XcZoFmfbMGSGT7
         cZZVdL8+Aez9v07CGQk4HonIRwDgaqTItxnjEl2EdyupV0N7YlUWJEkqhoUY4ms9MwsY
         n/dynd1osZXAR6dCy+dr92EI1O0u4I2zhgOuJq9hG8DByvMIRYHZTx7OVcyFwfsrGVSK
         2+Lw==
X-Gm-Message-State: AB4q+uHzMQRJUCnUdU/ZMt3DDU0797z1w0dedArv06bRmXRQUebLP9PF
	TNCTH+4MoHyIDpULNz69IUCA43Gl10Ex5+am2VX8mIAF8hntrm3SMUIsfDGvqKvH
X-Gm-Gg: AZFdTZf8ldWqHeiUZYlnfgcfZzPMrAe7mHuAitoJahNDAaAk7qhE84TBV6h+VVFHryo
	iFJRQpvjwrllfwbnuJmjzP3u6SkMO1QF6arXAP9Q8SZafPcqXUstqU78HbOvFyxRnGpClFY9niA
	Py7ynExCkWVJXYkaMvaBCOURlvoOiIg1TLzqzw3ugbTUALMcEeU4oT/RRbxLqw/axtB57F/673A
	ZkCwp0z5mz4RrD4jWJNK5KP3fCOAYvYYgHvYo0KUbfW9ELoDzOeqhurk+1UyQKo+mbHzMivQ33H
	ZoeFohKIw5LA7xc2FHYaaeJv7YIRHaHgZLAaVwb31f2UTnRbBqbRCimM9E5PhLy+Gbqcpa3Y7SV
	rG4kHLiwFAH0Z2sZECM4U9gK7/3o050gn71WpDNfhcDHMmGtLCaBGhz/NsffEWD61xTZN5wvxSj
	lqvRgm3ibuSET/m7qWXa0pTsnuijY07xykWUf6bRwQUZ5yMi9b5ckrSzDJf2OMlJRjCKoVbGQyI
	C2d3hRvuz3YBZl/HQo63bVyg+3QYsW25toVYNlp/LRMkDLr0h5vYBEP1TrdnTd2pWbw3yBA9JM4
	i409G7u8X/Ci2IpSa4+N8BS5iwkXsORIhf67X5dlkeJDub7rqAne8mKHOH8jf2pSOxHA9hXymgY
	GQRX8QIztSlOFMQpCYMeOqqE39UbMUKzsTkBwXnTG7QTLmKcI9W6n2es=
X-Received: by 2002:a05:6102:f07:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7db731ef878mr2620120137.10.1797005883007;
        Fri, 11 Dec 2026 08:18:03 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:02 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 13/39] emulator: Synchronize to PA once the receiver scans
Date: Fri, 11 Dec 2026 11:17:17 -0500
Message-ID: <20261211161743.4125097-14-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

When a broadcaster enabled its periodic advertising while a receiver had
a PA sync pending, the sync was only established if the broadcaster was
scanning, rather than the receiver, so the receiver only synchronized
once it scanned again later, by which time the kernel could have given
up on the pending sync.

Fixes: 306bc0ca7620 ("btdev: Send BT_HCI_EVT_LE_PER_SYNC_ESTABLISHED if remote start pa")
Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 58c4eb722fa2..ad9f68e21daa 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -6283,7 +6283,8 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 		if (!remote || remote == dev)
 			continue;
 
-		if (dev->le_scan_enable &&
+		/* The receiver has to be scanning to synchronize */
+		if (dev->le_pa_enable && remote->le_scan_enable &&
 			queue_find(remote->le_per_adv, match_sync_handle,
 			UINT_TO_PTR(INV_HANDLE)))
 			le_pa_sync_estabilished(remote, dev,
-- 
2.56.1

