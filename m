Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336160;
	b=tVmceUdhhk3Od1Q2AD5R8rtF72qWpuF5MNio8HAadTTl2SUVT4wWtX8zeHD6w+DIKeqr
	 Tzc+7I6SMGDVEL1EZQeSNB5MiCK9SlbojQKE0eOy1LmtavXYo8BpP44ECnqNvnZ0ZCooJ
	 V1BkGYk2jcl0b3PHYzBl4cpzmXq3b34Xq51Txm+1HDBeaWq0srdNwSW0fXnOLDtgrb5JJ
	 ZF4qA9H77FmwYJyyJM5YPjuXGhQFtzCubmMXeTFLyZQyrYqNdreNV/aHLBFuPQ3Z1XNeb
	 +X5sVuoa9oXusNWeN+zRZt08IFxsnvd8l6QET1AT/YxOCZ+4CzppsJm/8+eH3HN76cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=qVRTGBbucw8Nl1Zo/gjdIAP+AVULa7236oXxdZJsS4g3cnZw9+3jkOP6qjFNHH3yAhG7
	 dQ13C5wALB6Aqqtc8Xz+qakwpZpWmvslxTfXd3n8FuTGlVf8F4VJh3M2n+x9KttGtxAVo
	 kbVAPFVbBAiIsW0qeCVJaWmncXogduzxYkr6H2Zda31r2fcXBfDDQaMBrEeaP4NL6ZtwE
	 DleHJJYG8taasdNNryLvmXcxwqtEkJKK8cJGmDk0vhk2iU9fv3AFT27/LirYiFyy9zw0X
	 00jTxup1FZ9puUoz38lEkUFZpcHBZc1kE7mJhxD0uhDO0YlT5QPII5CLJN+JRtYauVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbTXSJN+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00795606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00795606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbTXSJN+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so175325e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336158; x=1796940958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=rbTXSJN+Ro3DtLCDcuUd3Wqi/TBuZicIKgGcjMAItMRp7fZAh2jPz6C+ApdNcUP98q
         I3OVvpBDVOO9w/qSQMr3+Mol2Z2yTOjVELRXvuVx1TpksfH3D9X3OmLCZKi7r5lsjuhA
         EiAn6jPQ/IgJys7xiTxBvxi/O/W2dtkMKh67om0/loiqfPo7CmctiI0gWw59HzUEAQTe
         cJ5H3op+dRe+Yu82+cBexvmgf+rpJmzEsfzeew09uJPcnCq9rOViksVCQ4T6j+8Cv2e8
         xdwAkWcSrhtR+GbjKBSY19/bJHgw8JSwURdmbU3O+CzIR3/ojeO1lrujbjTsbMztUrMf
         3WGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336158; x=1796940958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=kgWdCdUohtUxp0w0acJBLiz0oa1cHYfGNOOSEFys3ZbXZ0ETAtg1QdCmTpkJw/5UvM
         bCoZmZNeI/rxYfCDLnkQj1BfNAa1SGN7HT+0+Jyy4a1OY2tkhiNOyKCbJS/9Ay1hdMlP
         d37I6S55F9yKb9uA9gTEpjC8H+UFW+u6MS99R9IMKRzfbVLlvTwUCzrpPf9a/VCKY+5y
         OEYO5uxzu5ODXrJ43SPzC7OKDclzGZeV2qcQOCp7KSHUs4ExywegEUHoBTjV81i9Ynqe
         lJcv3ZiGqdmRhoyVsHS/DT/WvIMgMODtpZ7shqj3rhs40xF/5Vw2Tf8wvY50OtUWi9Ik
         xFFQ==
X-Gm-Message-State: APuU4Z+bNeVP3YxazZktGymCqkv6XluEod58RB2irQkhT9AdwVdijM5x
	XxxwqQAks45hIISS8xOOnnDO7b1CUDl5Iqyh8za1hcOZcIXpTPU6vPjbyi79QiC+
X-Gm-Gg: AZFdTZfunlOcAbhakLcybSYZ0kacOO4awmkqh0dnDHFgRx/0DtM0gu48tBAEgCbx+5j
	kqAQSGY6/Q1vYIkFpsn4zeR9ae74giP70eeKkU1b+wOg/ApJwoZ6/+kP2U5wVkGuhd5MTY5J31E
	VPLo7haIHjqGmM7Qn/A91+JAhJKuyBH+lLjVLVkPMu5Faux8oAhIwsvAEmasVJGItw5AlpC9ncv
	oL7k9vCzYQa94NDTtOOWkjdXHtT0Zbd8OrkbZKVkyrU6sz/JZijWzj79lqO0nyaveY4jmBfaE3S
	RSDaHJOyhspKw1HpHg8ToJFsdZnLjCJNurRxrZE/yrV5N4Ugd8tFGkEXAxEKSiml+gidOUQl7zF
	PgCkPTLC4lxJfgcBnhQaXR8Zt8qgvv+wfqHM32IoCtlcP5i9oLtDNu2GOZU/6oypmCvztfJDPde
	o8EuUKFa0crQBjpg3rfZksVXmN/+5F4bxDjxcxtrqrVCRsDwxNiwG+AXAynMTEyXiX/k/++qY2G
	cksgtpRSjj6xfqMWiliLFC78pfdvGyp2GVbKAwsLz8wLv/XFd5uRXS2wmAbjxowUGd2HNrKVBi1
	pPmTG4AuASiJ6NUQwToTjQDNIpONlsNW4zLaIW6XJz4oC9R3
X-Received: by 2002:a05:6000:210a:b0:48e:eb:56a5 with SMTP id ffacd0b85a97d-4d1ec81e426mr281869f8f.4.1796336158286;
        Thu, 03 Dec 2026 14:15:58 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:15:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 04/12] client/mgmt: Fix length of byte arrays with empty entries
Date: Thu,  3 Dec 2026 23:15:24 +0100
Message-ID: <20261203221532.682750-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221532.682750-1-rolandschober1968@gmail.com>
References: <20261203221532.682750-1-rolandschober1968@gmail.com>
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

str2bytearray() counts the empty entries which two separators in a row
or one at the end of the argument leave, although it stores nothing for
them. The length it returns is then larger than the number of octets
given, and with enough empty entries larger than the buffer: hci-cmd
sends octets it was not given, and octets beyond its packet.

Count the octets which are stored.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index a7069e5bb..bdf1bbfec 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2398,9 +2398,9 @@ static void cmd_set_flags(int argc, char **argv)
 static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 {
 	char *entry;
-	long i;
+	long i = 0;
 
-	for (i = 0; (entry = strsep(&arg, " \t")) != NULL; i++) {
+	while ((entry = strsep(&arg, " \t")) != NULL) {
 		long v;
 		char *endptr = NULL;
 
@@ -2418,7 +2418,7 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 			return NULL;
 		}
 
-		val[i] = v;
+		val[i++] = v;
 	}
 
 	*val_len = i;
-- 
2.47.3

