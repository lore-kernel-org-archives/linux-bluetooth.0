Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005885;
	b=FQVaRHtI5LTq957B05ruUT7vcs2DG1PlGj0xGDrJF4IaXqHTIUqeAJsoGcEh2kui9h7g
	 2R7Izs468zFhjAlbsnJ++LoIUiDx93TyX1sl0HhYd3A1NvALRIfBngKNfXH39y67Q3hXp
	 S5KK383tLCRM8trAhKz3W8UAda+F+9XatIMi0ZieOf/BSZ2BvmBtglrc9p92XbLw9Dexq
	 Q5eBgRDPU58iZgdesqT+LKTKUSZH5EBvCugYWESMgjiXmny4LuEcYdWDKrAj72S+HpLdP
	 vxE/1XGChwTHUlT4KrZkzyGtMeLxi0psS5ez2MoDo32zVEhHhHRaf8/wsxh3ZIVrU8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
	b=fjqu3CoO/+jZSaXDrRxsKLl/NRqyuiVDJ/VHJiWErR9Q1Gz0uScCEAqBMtUhEax+BqHj
	 g0551Z/nMwFVkk7gO0n0YOpHBwJWXIGdHvi8a+aQ6/GjuIHnAyKDljxHxt3FczyQhmBXF
	 20jkt4x7JfxtIXNiGRhEsBJLKHviKC3FiIaLw8rIimEKn+dV6gFSucOC7+jqYCvRy2m0k
	 wzuyn4//AqfLU2Lf5HcoZH/T8ZMMKryt7e6vA+/agmXzvE7TtvpT0uHOYMfJzY3hUMdvd
	 QW5UAks5bB0qh0cR9mibeSOQfZX2GT5Q5RekBZdz7EqSQ6LXHTuwV6idIRZRFfk6XLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6zva7JC;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31904606A69A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31904606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6zva7JC
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99075306daaso610349241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005884; x=1797610684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=t6zva7JCMPQbH3hQmKIVwJkPQUFVTtqjYB43VFQMwv5M2oZsrJ9aU+4tlsTPlMsCIN
         eRxd0VL2H0Cp373DwJkpLdZFj7OnT3EX0tKSFulRWC6BwCPHZrjcTuNUlQmPpMIWeEQ7
         k67LEZcP6Xa6v6XW+RLdNvgebtyxFl6ioj0oFQaRm0AUFMkNIpp/1E4cA4jwvBFJu4S2
         94kuVW3+elNPHC0drqP7FJfNUrT2egMgcn8SEWGQwh7ktAh+0GLUsSoiRH1RcLNUfOWb
         ln6U9VKXLSywfoOChYAaLWzgiZCG2NvehjhnNjsRjMSKxDL490dx/CYUp03zimzxazf8
         JZuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005884; x=1797610684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=fD73bBzzsvYWaLr/HqKwOwjMGpkHGPnS2P2jjBrhjWBr1S8OzNABqpura7TNhPQfnG
         at4KktaxKVtT18rjNCumwmMnVZ9QX+wcyvsYKlMsh91pInXXxvcCOxCLQiIA89ZrcHno
         iJYITb97p9f2Sg9kpllmNo3zktY4ELVeRCk0f6RP0J45sYWA/xvvH+XD3cM2O6Z4nqJn
         oBk3oFbp3lz/9Kjh11g9ftvFw5bVnqCV9jJXH/NPxRy/DQUvUodnVU0EbwgLdrPBWLUX
         5VWvsUDc0u+/R7tfTy7PeLIsqtNcr1JrAjNuuCbay+Ty3q8BhEanmXWsjgl4AzaTDw+P
         NJ4A==
X-Gm-Message-State: AB4q+uHF1UKXjYThWrHmO/MGgMeQihGH6es1Ds6PwqRBvnLR+c85l+Md
	omF27eIPebevFhLaGHI4un5CuJgQktWj7xOr4U0cjiQOcuk2r/pIJRCsW1TvrVzp
X-Gm-Gg: AZFdTZdsvz5DFE30lF/Bqn9/zVFKMHYihifwWjtA7y8+SCU9E1ShzLX1T64ms8TBfKS
	cNBFtc0GhUFA5ul20tqEgQz9WdgwOmQTIvp/bhZ8VuZx38E2cG8FZboZQW+Q41EJNw15p9blBiX
	wKVxqtY3FHG+EsPQFqxzW9oPNu/Z33d+EgbMiCUbKVEbrWY2jPslc3RRXH/GuOL4algVRaQtFaz
	vZ5DdOZFTgfJezC8lmRsIgwAqWgqeHCOlXVvtOvQx+Qx7B05NTYnLzrdOs0lgqjgfD4WMWhhFZV
	2vTJGMxpmBWtYRhSNpYBOV1OxSpTmQX5ypNx7F6OOPberoBU7aFmn6glVzVV4rcQHieu2aFVcBn
	0rO0iKrvna53aDC1cRX1noKpgzGKxAn6jaWpaAAcSWm/Bz4eV06MAEEG7AtJjzTHogvD6ZUa2Iv
	MuZfzsdJmLrXT6G9aVwZ+YBQGrMhTpllatfKpparHiFxkGFCM3UHqJVC2ghUj2i4QmO+HwXwpjf
	MrfQzWMqjP0uEFb12gGsk1EZmXpHwcb0edPz3sH+nD28BsztatW17hFNcHkBUUwzWMrk47kCj4S
	Z103fi8H2IwtKn5YrwJb5PMohb8nwqfeQJUBxTOjJJ5DERDYA8VPPjV5SZJDofwaEweLvdeJiBV
	JK3pY21D17UrOUWwSgjuTJ5duzx4T8rZvONTRQCdu8ZgpRW4hCqzYVcI=
X-Received: by 2002:a05:6102:6a8a:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7db73297423mr2537568137.15.1797005883891;
        Fri, 11 Dec 2026 08:18:03 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.03
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:03 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers
Date: Fri, 11 Dec 2026 11:17:18 -0500
Message-ID: <20261211161743.4125097-15-luiz.dentz@gmail.com>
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

