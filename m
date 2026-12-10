Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921429;
	b=sqBf7aTl9Q3zLySwspdtILRXrXE4dhr0FffGKFJawtiKFBCO630wsu2NRZx2EDLAd9CP
	 SgpAZKSmJQa81DNFqA/aEUE7PTclXGSi7vT3T2IMYlxvPa24i3r/9XR/gezoUvhy6xVFU
	 wVaJpo9z0gXo13Mhqzv/f/ke75ll9uE1l/Ih5uJY/XeqdsSILIaIvkGQFr8Mqk4Du0BhR
	 vgTkkS6wkz84km3ksTNqLkHH1ScHa+jKNkOnYXCzuJG5MeWBAR/hVTpXD/+s735TQmg/A
	 TxY1uwGp7qny4KvibF7KDa2xpTz3bCSEawmjqDyhaRHlM+bXtA0wUx6qMm3oSRJyVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
	b=pYUFad0z33bU9+gLeQcmUw/ohmafOtymktKYWa7iLFrg2IwQylsknSy/lQyK7I1XpPEt
	 PgiKYwoiD6nEyqGU4ilZzWm8LCbzhjRs5MAoILlKpfptLVX+Z6Jax1xwBpw85Koakjw8/
	 QhJmifv7lc0dekX5DhY4ZvyjvwSNm6UnGhCA1XqnSCFFKmQrI/X9UNzfH34DElRnzaMAF
	 k1S/LZSQTVgI2zmKnSvM8Yu10qJzIhgBulc9PNp2KAmOhOaiwY5KrzxmM0yZW6q+0Fe4H
	 UI4qZADvB7hdXmSgWBSzGEo8ZFtJUBC05l3CbmvM3ieFYdPRKoU/HhZsg19sxensPwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdXTwp+e;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA7F606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdXTwp+e
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7d65662077cso38923137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921427; x=1797526227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=GdXTwp+eHrzSyNcy3iAh9HzrCPrYHpvThlOqDgmY4Z3TkB5VTXBx9Hl41dG1gCqisV
         unKcFQ0b82bFK/lw6oTiH5sOBnk8ZDAqREP9Hba1BxRimxlmhZAD5jXALWS7JGPXTm56
         mUNmqBAMuAU71DUrkV0VBJ1MGHAiW6BpibM//Xm1GYB2CP34+RUO4SA2VCBN97ahuZrU
         tBnvYtlMjkEUllMzDneosNnc57jUiFYB7UaQm9e+FFRO5VAeVu+QeTPO5vW9w7tEbteX
         WkNrT2TBmizhiiwAU25o0SBuoyK5Xk9iAtNLl6ZHWbpPGEbQeVUk7WyEWWqfnJDjdz3P
         sq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921427; x=1797526227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=t75PYAj2h0V6CUOl1IRYJFT648bRqAHw68/ZLN6jaPRkFvZ8uLhfBiEq8NAgoHo9IG
         p7gEh0qhNDBkC6Lh03BGj5Lz/GHjKhy83oT6vWct9B+qxKr/9BOdYESfwU45a+FdgUyp
         XD8MlkT8TGCxX3S2RTHt9CCS3ufjlcJTVyAiFDXfWtXLfiHFLrX8en73OG2pvukLUg17
         1jWDPQSx8DkO2K3qQnK6YBao9/0s1DELUNYcOZGD1FUgljRF2fmWcC4rklGM/N9drV49
         4r6ZvEdSoFX9MIJzHeF7BY7uVe0Swkbbw8el4WcxFse+habULxiEjt54p5T+Qf/N2kW8
         W3kw==
X-Gm-Message-State: AB4q+uGWJNYeIEZk46pXWjx9pOLa4PARlXL9V8LvuGuwEQACVj6KIt23
	AZSJ1T/j3RkMtoi1jWiYTr6TvCaGDPnlJyl4lETJjCnjK0BZKfU0hat3DPYFSfw/
X-Gm-Gg: AZFdTZeikIZtSd7zy9d8V5In1p7L+RTp8T22qGOms1e+HE4unfpNJ2NJRUPjnMq4Jf+
	GWlz2SyyIQWuU92NuwtOP6EdZ1FqdqBvFgiNgjISwbpYyBzFpQa6fVCunH3xBEJrfpKAvFoHIrV
	BmeiEQCjoe7AueCfxrGRbtrT4ZUyPg4fALWj+OUKF1m8xUWX6WKStA8VQqe0Kh+gNEZVcTRXj28
	GDmwe51wIvDkHVoiaccquwQKTcMKWTIg92nDAUy4YoLrfjcnQkWQKFERxUwdbK83pVf3is0O5py
	ZWW6L17nv8QDAXZ/c4Vs+QSqBsFt/qLn5SoT27s1P9V12WzPFR8siThyjwpufICjq0+9msUdYiP
	KeGUnt3Ne+DNWa4bOWxr8JzuSzF9Df2H77cxry5RKhN3cM1tAsC1Moh2L8BYFITbPCSsR/Ned0c
	YAVLMbijftHdPLSfrqILoQkpgJTFMIj5ddHtxa+6wZ7UxiuA67Sp53jP02z2B5NGFNlzRFJOoUr
	RtsFksJAYk93lrcJFSuB1/jvyLNO1fP2XlAqdFxDECKIyPqizLhvlsxu+EC+PgWCDnFeAHf2TFF
	A975/p/iL/rRdtvtIYbKpBzzDOpz+wcU+pSjrqeIdOElD9YplGndrjlamK3JJr116uy+yvNNUGz
	1gF9rv7RaRZ/HbpIFkjQ4j/SvLRzt4KTkBK/JQtltbzlEdUAP0tksKP4=
X-Received: by 2002:a05:6102:4415:b0:7c3:7286:c291 with SMTP id ada2fe7eead31-7db48ee8f59mr4559133137.19.1796921427525;
        Thu, 10 Dec 2026 08:50:27 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers
Date: Thu, 10 Dec 2026 11:49:38 -0500
Message-ID: <20261210165003.3579200-15-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

The BIGInfo was only reported along with the periodic advertising report
sent once a receiver synchronized, so a receiver synchronizing to the
periodic advertising of a broadcaster before it created its BIG, e.g.
once the broadcaster restarted, never learned about the BIG.

Report the periodic advertising, with the BIGInfo, to the receivers
already synchronized once a BIG is created.

Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index ad9f68e21daa..fdcbc1a0cab4 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -7664,6 +7664,26 @@ static struct le_big *le_big_new(struct btdev *btdev, uint8_t handle)
 	return big;
 }
 
+/* Receivers already synchronized to the periodic advertising get the
+ * BIGInfo of a new BIG with the next periodic advertising report.
+ */
+static void send_big_info(struct btdev *dev)
+{
+	int i;
+
+	for (i = 0; i < MAX_BTDEV_ENTRIES; i++) {
+		struct btdev *remote = btdev_list[i];
+		struct le_per_adv *pa;
+
+		if (!remote || remote == dev)
+			continue;
+
+		pa = queue_find(remote->le_per_adv, match_remote, dev);
+		if (pa)
+			send_pa(remote, dev, 0, pa->sync_handle);
+	}
+}
+
 static int cmd_create_big_complete(struct btdev *dev, const void *data,
 							uint8_t len)
 {
@@ -7728,8 +7748,13 @@ done:
 
 	free(pdu);
 
+	if (!evt.status)
+		send_big_info(dev);
+
 	return 0;
 }
+
+
 static int cmd_create_big_test(struct btdev *dev, const void *data, uint8_t len)
 {
 	/* TODO */
@@ -8782,6 +8807,9 @@ done:
 
 	free(pdu);
 
+	if (!evt.status)
+		send_big_info(dev);
+
 	return 0;
 }
 
-- 
2.56.1

